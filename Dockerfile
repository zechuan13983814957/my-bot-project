# 基础镜像：使用官方 Python 3.10 镜像
FROM python:3.10-slim

# 设置工作目录
WORKDIR /app

# 复制 requirements.txt 并安装依赖（如果存在）
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt || echo "requirements.txt not found, skipping pip install"

# 复制项目所有文件（如果有其他配置文件）
COPY . .

# 启动命令：使用 MOLT 一键部署脚本中实际启动的文件名
# 常见默认值：main.py、app.py、bot.py、start.py
# 如果不确定，可先填 main.py，构建失败后根据日志调整
CMD ["python", "main.py"]
