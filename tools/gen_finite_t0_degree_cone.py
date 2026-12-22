"""Certify the homology of a double cylinder followed by a cone."""


from gen_finite_t0_klein import compact, finite


def product(a, b):
    """Principal ideals in lexicographic order."""
    return tuple(sum(y << (len(b) * i) for i in range(len(a)) if x >> i & 1)
                 for x in a for y in b)
