"""Exact checks for the two-ended Delaunay example. No external packages."""

from itertools import combinations

# The two half annuli have terminals 012 and 789 in their local numbering.
FACES = [
    "965",
    "954",
    "943",
    "938",
    "836",
    "867",
    "769",
    "321",
    "316",
    "615",
    "514",
    "410",
    "403",
    "302",
]
# Vertex 17 is at infinity. Vertex 18 is the one replaced at each step.
SIX = ("836", "769", "316", "615", "410", "302")
SEVEN = ("954", *SIX)

ORIGINAL = {
    0: (0, 0),
    1: (10000000000, 0),
    2: (56428274009, 45319625717),
    3: (12945352346, 3146704851),
    4: (2021428989, 156152400),
    5: (9822512529, 34026432),
    6: (10012443881, 16268997),
    7: (12217407399, 2760012415),
    8: (12671831345, 2996844551),
    9: (12207593527, 2779567206),
    10: (12208542498, 2779865719),
    11: (12208547772, 2779867394),
    12: (12208585658, 2779924054),
    13: (12208584963, 2779929252),
    14: (12208547042, 2779867196),
    15: (12208545663, 2779866991),
    16: (12208545838, 2779866983),
    18: (12208545756, 2779866990),
    19: (8117408204, 1081453137),
    20: (12806420409, 3064158553),
    21: (12214578433, 2758525110),
    22: (10009946747, 11785228),
    23: (9884357562, 24346695),
    24: (1127398946, 48372869),
    25: (39836521354, 31047780668),
    26: (12208564511, 2779873598),
    27: (12208246516, 2779793332),
    28: (12295958360, 2809507700),
    29: (12208542755, 2779865979),
    30: (12208585258, 2779926573),
    31: (12208547326, 2779867284),
    32: (12208546123, 2779866969),
}

COMPACT = {
    0: (-6685, -6435),
    1: (1819, -4718),
    2: (6685, 6436),
    3: (4230, 921),
    4: (-6405, -6374),
    5: (1453, -4784),
    6: (1840, -4651),
    7: (2316, -2648),
    8: (3895, 438),
    9: (1566, -2191),
    10: (1729, -2093),
    11: (1873, -2068),
    12: (2036, -1879),
    13: (2023, -1756),
    14: (1841, -2069),
    15: (2008, -1807),
    16: (1805, -2071),
    18: (1812, -2068),
    19: (184, -5017),
    20: (3949, 513),
    21: (2299, -2698),
    22: (1833, -4684),
    23: (1500, -4775),
    24: (-6599, -6417),
    25: (6683, 6433),
    26: (2024, -1973),
    27: (1586, -2173),
    28: (3837, 357),
    29: (2012, -1778),
    30: (2034, -1866),
    31: (1860, -2068),
    32: (1798, -2074),
}

ILLUSTRATED = {
    0: (-6453, -6187),
    1: (1743, -4550),
    2: (6453, 6187),
    3: (4078, 879),
    4: (-6184, -6129),
    5: (1391, -4612),
    6: (1763, -4485),
    7: (2227, -2555),
    8: (3754, 414),
    9: (1505, -2114),
    10: (1662, -2020),
    11: (1801, -1996),
    12: (1958, -1814),
    13: (1946, -1695),
    14: (1770, -1997),
    15: (1931, -1745),
    16: (1735, -1999),
    18: (1742, -1996),
    19: (3806, 486),
    20: (2210, -2604),
    21: (1757, -4516),
    22: (1436, -4604),
    23: (-6371, -6170),
    24: (6452, 6185),
    25: (1524, -2097),
    26: (3698, 336),
    27: (1935, -1717),
    28: (1956, -1802),
    29: (1788, -1996),
    30: (1728, -2002),
}


def facets(marks):
    """Every proposed planar triangular face, without a choice of orientation."""
    result = []
    k = 19
    for labels in (list(range(10)), [14, 15, 16, 10, 11, 12, 13, 8, 9, 7]):
        for name in FACES:
            triangle = [labels[int(s)] for s in name]
            if name in marks:
                result.extend((a, b, k) for a, b in combinations(triangle, 2))
                k += 1
            else:
                result.append(tuple(triangle))
    result.extend((a, b, 18) for a, b in combinations((14, 15, 16), 2))
    return result


def det(u, v):
    return u[0] * v[1] - u[1] * v[0]


def sub(u, v):
    return u[0] - v[0], u[1] - v[1]


def norm2(u):
    return u[0] ** 2 + u[1] ** 2


def check_coordinates(points, marks):
    n = 19 + 2 * len(marks)
    assert set(points) == set(range(n)) - {17}
    assert len(set(points.values())) == n - 1
    for i in range(3):
        j = (i + 1) % 3
        s = sub(points[j], points[i])
        for k, p in points.items():
            if k not in (i, j):
                assert det(s, sub(p, points[i])) > 0
    triangles = facets(marks)
    assert (
        len(triangles) == len({tuple(sorted(f)) for f in triangles}) == 2 * (n - 1) - 5
    )
    tests = 0
    for f in triangles:
        a, b, c = [points[i] for i in f]
        orientation = det(sub(b, a), sub(c, a))
        assert orientation
        for k, p in points.items():
            if k in f:
                continue
            u, v, w = sub(a, p), sub(b, p), sub(c, p)
            check = norm2(u) * det(v, w) + norm2(v) * det(w, u) + norm2(w) * det(u, v)
            assert orientation * check < 0
            tests += 1
    print(f"Three strict hull edges and {tests} strict empty-circle tests.")


def pairs(name):
    return set(combinations(sorted(map(int, name)), 2))


def possible(x, y, middle, marks):
    # Colour x, y and 'middle' red. Only monochromatic edges can carry weight.
    red = {x, y} | set(middle)
    edges = set.union(*(pairs(f) for f in FACES))
    live = {(a, b) for a, b in edges if (a in red) == (b in red)}
    fixed = set()
    while True:
        old = live.copy(), fixed.copy()
        for v in range(10):
            limit = 1 if v in (x, y) else 2
            incident = {e for e in live if v in e}
            used = incident & fixed
            if len(used) > limit:
                return False
            if len(used) == limit:
                live -= incident - fixed
            if v in (x, y, 3, 4, 5, 6):
                if len(incident) < limit:
                    return False
                if len(incident) == limit:
                    fixed |= incident
        # Each marked face must place one unit on its edges, sharing capacity.
        needs = [pairs(t) & live for t in marks]
        for s in range(1, len(needs) + 1):
            for demand in combinations(needs, s):
                if len(set.union(*demand)) < s:
                    return False
        for choices in needs:
            if len(choices) == 1:
                fixed |= choices
        if (live, fixed) == old:
            return True


def check_constraints(marks):
    middle = [m for k in range(5) for m in combinations((3, 4, 5, 6), k)]
    totals = [
        [sum(possible(x, y, m, marks) for m in middle) for y in (7, 8, 9)]
        for x in (0, 1, 2)
    ]
    print("Assignments remaining in rows 0, 1, 2 and columns 7, 8, 9")
    for row in totals:
        print(*row)
    assert all(a == c == 0 for a, b, c in totals)


if __name__ == "__main__":
    if not __debug__:
        raise RuntimeError("Run without optimization to enable assertions.")
    for title, points, marks in (
        ("Original, 33 vertices", ORIGINAL, SEVEN),
        ("Smaller coordinates, 33 vertices", COMPACT, SEVEN),
        ("Illustrated, 31 vertices", ILLUSTRATED, SIX),
    ):
        print(title)
        check_coordinates(points, marks)
        check_constraints(marks)
