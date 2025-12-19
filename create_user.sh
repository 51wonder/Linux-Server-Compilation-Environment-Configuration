#!/bin/bash

# 检查脚本是否以 root 权限运行（创建用户必须root，这是系统规则）
if [ "$(id -u)" -ne 0 ]; then
    echo "错误：创建系统用户必须以 root 权限运行，请执行 sudo ./create_normal_user.sh" >&2
    exit 1
fi

# 提示输入要创建的普通用户名
read -p "请输入要创建的普通用户名: " USERNAME

# 校验用户名是否为空
if [ -z "$USERNAME" ]; then
    echo "错误：用户名不能为空！" >&2
    exit 1
fi

# 检查用户是否已存在
if id "$USERNAME" &>/dev/null; then
    echo "错误：用户 $USERNAME 已存在！" >&2
    exit 1
fi

# 创建普通用户（-m 自动创建家目录，-s 指定bash shell，默认无sudo权限）
# 关键：不添加任何管理员组，仅创建基础普通用户
useradd -m -s /bin/bash "$USERNAME"

# 检查用户创建是否成功
if [ $? -ne 0 ]; then
    echo "错误：用户 $USERNAME 创建失败！" >&2
    exit 1
fi

# 设置用户密码
echo "请为普通用户 $USERNAME 设置密码："
passwd "$USERNAME"

# 验证新用户权限（确认无sudo权限）
echo "====================================="
echo "普通用户 $USERNAME 创建成功！"
echo "用户家目录：/home/$USERNAME"
echo "用户UID：$(id -u "$USERNAME")"
echo "用户所属组：$(id -nG "$USERNAME")"
echo "====================================="

exit 0
