
#!/bin/bash

# Cau 12: Hien thi tieu de chuong trinh
echo "======================================"
echo "       CHUONG TRINH THONG KE SINH VIEN"
echo "======================================"

# Duong dan tep du lieu va tep bao cao
FILE="data/sinhvien.txt"
REPORT="result/baocao.txt"

# Cau 13: Kiem tra su ton tai cua tep
if [ -f "$FILE" ]; then

    echo "Kiem tra: Tep sinhvien.txt ton tai."

    # Cau 14: Dem so luong sinh vien
    COUNT=$(wc -l < "$FILE")

    # Cau 15: Hien thi danh sach sinh vien
    echo ""
    echo "DANH SACH SINH VIEN:"
    cat "$FILE"

    echo ""
    echo "Tong so sinh vien: $COUNT"

    # Cau 16: Ghi ket qua thong ke vao tep bao cao
    {
        echo "BAO CAO THONG KE SINH VIEN"
        echo "======================================"
        echo "Tong so sinh vien: $COUNT"
        echo ""
        echo "DANH SACH SINH VIEN:"
        cat "$FILE"
    } > "$REPORT"

    # Cau 17: Hien thi thong bao hoan thanh
    echo ""
    echo "Da ghi ket qua vao $REPORT"
    echo "CHUONG TRINH DA HOAN THANH!"

else
    echo "Loi: Khong tim thay tep $FILE"
fi

echo "======================================"

