"""Check the free symmetries of two cylinders with a common circle."""

import gen_finite_t0_seam as seam
from gen_finite_t0_paired_orders import finite, separate, add_maximal_points


BASE_WORDS = (3296731136, 1149247488)


def rows(index):
    neg, semi = divmod(index, 2)
    x = seam.cores()[2 * neg]
    # Duplicate leaves above two exchanged minima.
    pair = [158 * neg, 158 * neg + 150]
    w = BASE_WORDS[neg] | (1024 if semi else 0)
    orders = {w: add_maximal_points(x, pair * 2), w | 128: x}
    return {k: separate(o) for k, o in orders.items()} if semi else orders
