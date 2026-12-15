#!/bin/sh
# 校验 packages/ 目录下的 ipk 包名，生成 packages_names.txt

mkdir -p packages
: > packages_names.txt

if [ -d "packages" ]; then
    for ipk in packages/*.ipk; do
        [ -f "$ipk" ] || continue
        # 提取包名（ipk 文件名格式: 包名_版本_架构.ipk）
        name=$(basename "$ipk" | sed 's/_[0-9].*//;s/\.ipk$//')
        echo "$name" >> packages_names.txt
    done
fi

echo "✅ 共 $(wc -l < packages_names.txt) 个包已校验"
cat packages_names.txt
