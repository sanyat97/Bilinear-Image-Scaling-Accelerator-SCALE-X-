from PIL import Image
import numpy as np

WIDTH = 1920
HEIGHT = 1080

pixels = []

with open("D:\\scale-x\\mem\\output.hex", "r") as f:
    for line in f:
        line = line.strip()

        # Ignore empty lines
        if line == "":
            continue

        # Ignore comments added by Icarus
        if line.startswith("//"):
            continue

        pixels.append(int(line, 16))

print("Total pixels read:", len(pixels))

img = np.array(pixels, dtype=np.uint8).reshape((HEIGHT, WIDTH))

Image.fromarray(img).save(r"D:\scale-x\image\output.png")

print("Image Saved Successfully!")