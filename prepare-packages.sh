#!/bin/sh
# 准备自定义包目录
# 将 extra-packages/ 下的 .run 文件解压到 packages/ 目录

mkdir -p packages

if [ -d "extra-packages" ]; then
    for f in extra-packages/*.run; do
        [ -f "$f" ] || continue
        echo "Extracting: $f"
        mkdir -p extra-packages/temp-unpack
        # .run 文件是自解压脚本
        sh "$f" --target extra-packages/temp-unpack/ 2>/dev/null || true
    done
    # 将解压出的 .ipk 文件复制到 packages/
    cp -f extra-packages/temp-unpack/*.ipk packages/ 2>/dev/null || true
    rm -rf extra-packages/temp-unpack
fi

echo "✅ packages/ 目录准备完成: $(ls packages/*.ipk 2>/dev/null | wc -l) 个包"
