-- Supabase 数据库表创建脚本
-- 请在 Supabase Dashboard 的 SQL 编辑器中执行此脚本

-- 创建用户表
CREATE TABLE IF NOT EXISTS users (
    id BIGSERIAL PRIMARY KEY,
    username VARCHAR(80) UNIQUE NOT NULL,
    password_hash VARCHAR(120) NOT NULL,
    created_at TIMESTAMPTZ DEFAULT NOW()
);

-- 创建订单表
CREATE TABLE IF NOT EXISTS orders (
    id BIGSERIAL PRIMARY KEY,
    order_number VARCHAR(50) UNIQUE NOT NULL,
    customer_name VARCHAR(100) NOT NULL,
    product_name VARCHAR(200) NOT NULL,
    quantity INTEGER NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    total_amount DECIMAL(10,2) NOT NULL,
    status VARCHAR(20) DEFAULT 'pending',
    created_at TIMESTAMPTZ DEFAULT NOW(),
    updated_at TIMESTAMPTZ DEFAULT NOW(),
    user_id BIGINT NOT NULL REFERENCES users(id) ON DELETE CASCADE
);

-- 创建索引以提高查询性能
CREATE INDEX IF NOT EXISTS idx_orders_user_id ON orders(user_id);
CREATE INDEX IF NOT EXISTS idx_orders_created_at ON orders(created_at);
CREATE INDEX IF NOT EXISTS idx_orders_status ON orders(status);

-- 启用行级安全性 (RLS)
ALTER TABLE users ENABLE ROW LEVEL SECURITY;
ALTER TABLE orders ENABLE ROW LEVEL SECURITY;

-- 创建用户表的RLS政策
CREATE POLICY "用户只能查看自己的信息" ON users
    FOR SELECT USING (auth.uid()::text = id::text);

CREATE POLICY "用户可以插入自己的记录" ON users
    FOR INSERT WITH CHECK (true);

-- 创建订单表的RLS政策
CREATE POLICY "用户只能查看自己的订单" ON orders
    FOR SELECT USING (auth.uid()::text = user_id::text);

CREATE POLICY "用户可以创建订单" ON orders
    FOR INSERT WITH CHECK (auth.uid()::text = user_id::text);

CREATE POLICY "用户可以更新自己的订单" ON orders
    FOR UPDATE USING (auth.uid()::text = user_id::text);

CREATE POLICY "用户可以删除自己的订单" ON orders
    FOR DELETE USING (auth.uid()::text = user_id::text);

-- 创建更新时间的触发器函数
CREATE OR REPLACE FUNCTION update_updated_at_column()
RETURNS TRIGGER AS $$
BEGIN
    NEW.updated_at = NOW();
    RETURN NEW;
END;
$$ language 'plpgsql';

-- 为订单表创建更新时间触发器
CREATE TRIGGER update_orders_updated_at
    BEFORE UPDATE ON orders
    FOR EACH ROW
    EXECUTE FUNCTION update_updated_at_column();