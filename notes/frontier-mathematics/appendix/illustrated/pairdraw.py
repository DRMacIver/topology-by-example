"""Diagrams of the incidence and return arguments in the symmetric square note."""

from linework import Plate, gray, ink, line, mint, pale, pool, rust, warm
from reportlab.lib.colors import white


def figures(tmp):
    p = Plate(tmp, "pr-main", 166)
    for i in range(3):
        for j in range(i, 3):
            x = 25 + 45 * j
            y = 108 - 40 * i
            c = pool if i == j else ink
            p.rect(x, y - 17, 41, 34, mint if i == j else pale, None, r=4)
            p.text(x + 20.5, y - 3.5, f"{'xyz'[i]} , {'xyz'[j]}", c, 12)
    p.text(89.5, 147, "One class of three", ink, 11)
    p.text(293 + 64, 147, "Two classes of two and three", ink, 11)
    p.line(181, 69, 255, 69, pool, 1.65, arrow=8)
    p.text(218, 82, "Could they", pool, 10)
    p.text(218, 50, "correspond?", pool, 10)
    for j in range(3):
        for i in range(2):
            x, y = 282 + 49 * j, 87 - 40 * i
            p.rect(x, y - 17, 45, 34, warm, None, r=4)
            p.text(x + 22.5, y - 3.5, f"{'ab'[i]} , {'cde'[j]}", rust, 12)
    p.done()

    p = Plate(tmp, "pr-move", 128)
    p.text(78, 115, "Start with two classes")
    p.text(228, 115, "Move the first")
    p.text(375, 115, "Pass to a limit")
    for x in (74, 228, 375):
        for i in range(4):
            for j in range(3):
                p.disk(x + 27 * j - 27, 18 + 22 * i, 3, white, line, 0.7)
    for i in range(4):
        for j in range(3):
            p.disk(74 + 27 * j - 27, 18 + 22 * i, 4, rust)
            p.disk(228 + 27 * j - 27, 18 + 2 * i + 1.25 * i * i, 3, rust)
    for j in range(3):
        p.disk(375 + 27 * j - 27, 18, 4, pool)
    for x in (149, 301):
        p.line(x - 18, 48, x + 18, 48, pool, 1.5, arrow=8)
    p.done()

    p = Plate(tmp, "pr-two", 128)
    for x, y, t in [(60, 89, "x , x"), (151, 32, "y , y")]:
        p.rect(x - 34, y - 17, 68, 34, mint, pool, 1, 4)
        p.text(x, y - 4, t, pool, 12)
    for x, y in [(151, 89), (60, 32)]:
        p.rect(x - 34, y - 17, 68, 34, warm, rust, 1, 4)
        p.text(x, y - 4, "x , y", rust, 12)
    p.line(95, 89, 116, 89, pool, 1.6, arrow=True)
    p.line(151, 50, 151, 71, pool, 1.6, arrow=True)
    p.line(116, 32, 95, 32, pool, 1.6, arrow=True)
    p.line(60, 71, 60, 50, pool, 1.6, arrow=True)
    p.line(214, 8, 214, 113, line, 1)
    p.label(238, 90, "The horizontal arrow fixes one entry.", ink, 10, True, "left")
    p.label(238, 66, "The vertical arrow fixes the other.", ink, 10, True, "left")
    p.label(238, 30, "Both opposite corners are forced.", rust, 10, True, "left")
    p.done()

    p = Plate(tmp, "pr-five", 156)
    p.text(62, 142, "Two columns")
    for i in range(5):
        for j in range(2):
            x, y = 19 + 45 * j, 108 - i * 22
            k = 2 * i + j
            c = pool if j == i % 2 else gray
            p.rect(x, y - 10, 42, 19, mint if c == pool else pale, None, r=3)
            p.text(x + 21, y - 3, "z , " + "abcdefghij"[k], c, 10)
    p.text(166, 142, "Elsewhere")
    for i in range(5):
        x, y = 146, 108 - i * 22
        k = 2 * i + (i % 2)
        p.line(109, y, x - 2, y, pool, 0.9, dash=True, arrow=4.2)
        p.rect(x, y - 10, 42, 19, warm, None, r=3)
        l = "abcdefghij"[k]
        p.text(x + 21, y - 3, l + " , " + l, rust, 10)
    p.line(216, 6, 216, 152, line, 1)
    p.label(238, 118, "Pick one green pair in each row.", pool, 10, True, "left")
    p.label(238, 96, "The loop on its second entry must", ink, 10, False, "left")
    p.label(238, 81, "occur somewhere else in that row.", ink, 10, False, "left")
    p.label(238, 47, "At least one column loses three", rust, 10, True, "left")
    p.label(238, 32, "loops. It can lose at most two.", rust, 10, True, "left")
    p.done()

    p = Plate(tmp, "pr-tree", 140)
    p.text(117, 127, "Three right tails with one common future")
    for x in (144, 182, 220):
        p.disk(x, 67, 3, pool)
    p.line(112, 67, 229, 67, pool, 1.4)
    for x0, y0, x, y in [
        (144, 67, 101, 26),
        (113, 67, 75, 101),
        (101, 26, 67, 26),
        (75, 101, 36, 89),
        (75, 101, 36, 113),
        (112, 67, 75, 67),
        (75, 67, 36, 67),
        (67, 26, 36, 26),
    ]:
        p.line(x0, y0, x, y, ink, 1.5)
        p.disk(x, y, 3, ink)
    for x, y in [(113, 67), (75, 101), (144, 67)]:
        p.disk(x, y, 4, rust)
    p.text(119, 4, "Time increases to the right.", gray, 9, False)
    p.line(253, 10, 253, 130, line, 1)
    p.label(273, 109, "Each split uses a tail.", rust, 10, True, "left")
    for i, t in enumerate(
        [
            "In this example, three binary",
            "splits give four possible pasts.",
            "A split cannot recur farther back",
            "in the same class. It would force",
            "an eventually periodic future.",
        ]
    ):
        p.label(273, 87 - i * 15, t, ink, 10, False, "left")
    p.done()
