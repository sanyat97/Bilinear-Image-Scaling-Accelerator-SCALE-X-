from PIL import Image

# Load image
img = Image.open(r"D:\scale-x\image\input.jpg").convert("L")   # Convert to grayscale

# Resize to 64x64
img = img.resize((1280, 720), Image.Resampling.BILINEAR)

width, height = img.size
pixels = list(img.getdata())

# Write pixel values as hexadecimal
with open(r"D:\scale-x\mem\input.hex", "w") as f:
    for pixel in pixels:
        f.write(f"{pixel:02X}\n")

print("Conversion Complete!")
print(f"Image Size : {width} x {height}")
print(f"Total Pixels : {width*height}")
print("Output : D:\\scale-x\\mem\\input.hex")