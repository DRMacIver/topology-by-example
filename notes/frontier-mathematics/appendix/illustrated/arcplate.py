"""Oscillation of a graph before and after iteration."""

from linework import Plate, gray, ink, mint, pool, rust


def draw(tmp):
    fig = Plate(tmp, "stretch", 146)
    for j in range(2):
        s = 243 * j + 4
        y = 32
        fig.rect(s, 109, 190, 16, fill=mint, c=None)
        fig.line(s, y, s + 190, y, ink, 0.9)
        fig.line(s, 109, s + 190, 109, pool, 0.7)
        for i in range(7):
            ht = 77 / (1 if j else 14)
            x = s + 7 + 25.5 * i
            fig.path([(x, y), (x + 9.6, y + ht), (x + 19.2, y)], pool, 1.25)
            fig.disk(x + 9.6, y + ht, 2, rust)
        fig.label(s + 95, 7, ["Starting graph", "After iteration"][j], ink, 10.5, True)
    fig.path([(203, 69), (238, 69)], gray, 1.2, arrow=True)
    fig.done()
