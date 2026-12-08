#!/bin/bash
echo "1. List files"

echo "2. Create file"
echo "3. Copy file"
echo "4. Move file"
echo "5. Delete file"
echo "Enter choice:"
read -r ch
case $ch in
1)
ls ;;
2)
echo "Enter file name:"
read -r f
touch "$f"
echo "File created";;
3)
echo "Source file:"
read -r s
echo "Destination:"
read -r d
if [ -f "$s" ]; then
cp "$s" "$d"
echo "File copied"
else
echo "Source file not

found" fi ;;
4)
echo "Source file:"
read -r s
echo "Destination:"
read -r d
if [ -f "$s" ]; then
mv "$s" "$d"
echo "File moved"
else
echo "Source file not found"
fi ;;
5)
echo "Enter file name:"
read -r f
if [ -f "$f" ]; then
rm "$f"
echo "File deleted"
else
echo "File not found"
fi ;;
*)
echo "Invalid choice" ;;
esac