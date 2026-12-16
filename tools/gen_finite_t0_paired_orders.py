"""Attach pairs of marked orders at the two minima of a finite sphere."""


import gen_finite_t0_compact as compact
import gen_finite_t0_finite_pi as finite
import gen_finite_t0_witnesses as projected
from gen_finite_t0_paired_seeds import BLOCKS, opposite
from finite_poset_constructions import add_maximal_points


# First word, central sphere, group summand, optional Moore summands.
FAMILIES = [
    (1610620928, 6, 32, False),
    (1677729792, 6, 45, False),
    (3825213440, 8, 45, False),
    (1073750016, 6, 32, True),
    (1140858880, 6, 45, True),
    (3221233664, 8, 32, True),
    (3288342528, 8, 45, True),
]


def steps(sphere, group, moore):
    """Yield each new order, joint and embedding of the new piece."""
    order = BLOCKS[sphere]
    anchors = {32: (0, 3), 45: (4, 0)}
    root, branch = anchors[group]
    attachments = [(group, root if moore else branch, i) for i in range(2)]
    for n, source, joint in attachments:
        labels = list(range(len(order), len(order) + n - 1))
        labels.insert(source, joint)
        assert BLOCKS[n][source] == 1 << source and order[joint] == 1 << joint
        order += tuple(sum(1 << labels[j] for j in projected.bits(mask))
                       for i, mask in enumerate(BLOCKS[n]) if i != source)
        yield order, joint, labels
        if moore and n == group:
            attachments.append((15, 1, labels[branch]))


def mark(order):
    """Distinguish a vertex and an edge in both Moore summands by beat points."""
    n = len(order)
    rows = list(order)
    for start in (n - 28, n - 14):
        for source, above in [(0, [14]), (5, [12, 13, 14])]:
            leaf = len(rows)
            rows.append(rows[start + source - (source > 1)] | (1 << leaf))
            for i in above:
                rows[start + i - 1] |= 1 << leaf
    labels = sorted(range(len(rows)), key=lambda i: rows[i].bit_count())
    return projected.restrict(tuple(rows), labels)


def models(family, ab):
    word, s, g, m = family
    x = list(steps(s, g, m))[-1][0]
    if m and ab:
        return mark(x)
    if not m and not ab:
        return add_maximal_points(x, [0, 1, 0, 1])
    return x


def separate(order):
    """Add a leaf when the strict upper bounds fail to determine a nonmaximum.

    Working downwards, every strict upper bound is already determined by
    its maximal upper bounds, so intersecting their ideals suffices.
    """
    up = projected.ups_of(order)
    tips = []
    for i, mask in enumerate(up):
        meet = (1 << len(order)) - 1
        if mask == 1 << i:
            continue
        for j in projected.bits(mask ^ (1 << i)):
            meet &= order[j]
        if meet != order[i]:
            tips.append(i)
    return add_maximal_points(order, tips)


def rows(index):
    family = FAMILIES[index]
    word = family[0]
    orders = {}
    for ab in (False, True):
        order = models(family, ab)
        w = word | (128 if ab else 0)
        orders[w] = order
        orders[w | 1024] = separate(order)
    return orders
