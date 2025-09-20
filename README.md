# Next.js 订单管理系统

一个现代化的订单管理系统，基于Next.js 14、TypeScript、Tailwind CSS和Supabase构建，支持一键部署到Vercel等现代云平台。

## ✨ 功能特性

### 🔐 用户认证
- 用户注册和登录
- JWT token认证
- 安全的密码加密存储
- 自动创建管理员账户 (admin/123456)

### 📋 订单管理
- **创建订单**: 添加新订单，自动生成订单号和计算总金额
- **查看订单**: 详细查看订单信息
- **编辑订单**: 修改订单信息和状态
- **删除订单**: 删除不需要的订单
- **订单列表**: 分页显示，支持状态筛选

### 💡 技术特性
- **现代化UI**: 基于Tailwind CSS的响应式设计
- **类型安全**: 完整的TypeScript支持
- **API路由**: Next.js App Router API
- **云数据库**: Supabase PostgreSQL
- **部署友好**: 支持Vercel、Netlify等多种部署方式

## 🚀 快速开始

### 1. 配置Supabase数据库

#### 创建Supabase项目
1. 访问 [Supabase](https://supabase.com) 并创建新项目
2. 等待项目初始化完成
3. 在项目Dashboard中获取以下信息：
   - Project URL
   - API Key (anon/public)

#### 创建数据库表
1. 在Supabase Dashboard中打开"SQL Editor"
2. 复制 `supabase-schema.sql` 文件的内容
3. 粘贴并执行SQL脚本创建表和安全策略

#### 配置环境变量
创建或更新 `.env.local` 文件：

```env
# JWT配置
JWT_SECRET=your-super-secret-jwt-key-change-in-production
NODE_ENV=development

# Supabase配置
NEXT_PUBLIC_SUPABASE_URL=your-supabase-project-url
NEXT_PUBLIC_SUPABASE_ANON_KEY=your-supabase-anon-key
```

### 2. 安装依赖

```bash
npm install
```

### 3. 启动开发服务器

```bash
npm run dev
```

### 4. 访问应用

打开浏览器访问: http://localhost:3000

### 5. 登录系统

**管理员账户:**
- 用户名: `admin`
- 密码: `123456`

## 🛠 技术栈

- **前端框架**: Next.js 14 (App Router)
- **语言**: TypeScript
- **样式**: Tailwind CSS
- **状态管理**: React Context
- **认证**: JWT + Cookies
- **数据库**: Supabase (PostgreSQL)
- **部署**: Vercel / Netlify

## 📁 项目结构

```
order-management-nextjs/
├── app/                    # Next.js App Router
│   ├── api/               # API路由
│   │   ├── auth/          # 认证API
│   │   └── orders/        # 订单API
│   ├── login/             # 登录页面
│   ├── register/          # 注册页面
│   ├── orders/            # 订单管理页面
│   ├── globals.css        # 全局样式
│   ├── layout.tsx         # 根布局
│   └── page.tsx           # 首页
├── components/            # React组件
│   ├── AuthProvider.tsx   # 认证上下文
│   ├── Navbar.tsx         # 导航栏
│   └── UI.tsx             # UI组件
├── lib/                   # 工具库
│   ├── database.ts        # 数据库操作
│   └── auth.ts            # 认证工具
├── utils/                 # 工具函数
│   └── api.ts             # API工具
├── package.json           # 依赖配置
├── tailwind.config.ts     # Tailwind配置
├── tsconfig.json          # TypeScript配置
├── next.config.js         # Next.js配置
├── vercel.json            # Vercel部署配置
└── Dockerfile             # Docker配置
```

## 🔧 环境变量

创建 `.env.local` 文件：

```env
JWT_SECRET=your-super-secret-jwt-key-change-in-production
NODE_ENV=development
```

## 📦 部署

### Vercel部署 (推荐)

1. 推送代码到GitHub
2. 连接Vercel账户到GitHub仓库
3. 在Vercel设置环境变量 `JWT_SECRET`
4. 自动部署完成

### Docker部署

```bash
# 构建镜像
docker build -t order-management .

# 运行容器
docker run -p 3000:3000 -e JWT_SECRET=your-secret-key order-management
```

### 本地构建

```bash
# 构建生产版本
npm run build

# 启动生产服务器
npm start
```

## 🔍 API文档

### 认证API

- `POST /api/auth/login` - 用户登录
- `POST /api/auth/register` - 用户注册

### 订单API

- `GET /api/orders` - 获取订单列表
- `POST /api/orders` - 创建新订单
- `GET /api/orders/[id]` - 获取单个订单
- `PUT /api/orders/[id]` - 更新订单
- `DELETE /api/orders/[id]` - 删除订单

## 🔒 安全特性

- JWT Token认证
- 密码bcrypt加密
- API路由权限验证
- 环境变量配置
- CORS安全策略

## 📈 性能优化

- Next.js自动代码分割
- 图片优化
- 静态资源缓存
- API路由缓存
- TypeScript类型检查

## 🎯 部署优势

相比Flask版本，Next.js版本具有以下部署优势：

1. **无服务器部署**: 支持Vercel、Netlify等现代云平台
2. **自动扩缩容**: 根据流量自动调整资源
3. **CDN加速**: 全球内容分发网络
4. **零配置**: 无需服务器配置和维护
5. **成本效益**: 按需付费，小流量免费

## 🤝 开发指南

### 添加新功能

1. 在 `app/api/` 中添加API路由
2. 在 `components/` 中创建React组件
3. 在 `app/` 中添加页面路由
4. 更新TypeScript类型定义

### 数据库迁移

修改 `lib/database.ts` 中的表结构，重启应用自动应用更改。

## 📄 许可证

MIT License

## 🆘 故障排除

**常见问题:**

1. **数据库连接错误**: 确保SQLite文件权限正确
2. **JWT错误**: 检查环境变量 `JWT_SECRET` 设置
3. **构建失败**: 运行 `npm ci` 重新安装依赖
4. **端口占用**: 修改端口或终止占用进程

**获取帮助:**

- 查看浏览器控制台错误信息
- 检查服务器日志
- 确认环境变量配置正确