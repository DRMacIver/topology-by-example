"""Certify the five summands used in the symmetric wedge orders."""

from dataclasses import replace

import finite_t0_homology_certificates as hom
import finite_t0_pi1_certificates as pi
import gen_finite_t0_compact as compact
import gen_finite_t0_finite_pi as finite
import gen_finite_t0_regular as regular
import gen_finite_t0_witnesses as projected


BLOCKS = {6: (1, 2, 7, 11, 31, 47),
 8: (1, 2, 7, 11, 31, 47, 127, 191),
 15: (1, 2, 7, 11, 19, 35, 87, 155, 271, 555, 1063, 3839, 4147, 13183, 21951),
 32: (1, 2, 4, 8, 16, 35, 67, 131, 274, 530, 1044, 2068, 4116, 8216, 16408, 32778,
      65546, 131084, 262156, 524309, 1048597, 2097177, 4334620, 8685854, 17109278,
      33753630, 67797567, 136610911, 269271199, 539168831, 1075126367, 2148745375),
 45: (1, 2, 4, 8, 16, 32, 64, 128, 256, 580, 1029, 2336, 4232, 8260, 16672, 32778,
      65808, 131105, 262273, 524291, 1048596, 2097424, 4194313, 8388865, 16777221,
      33554452, 67109024, 134217857, 268435466, 536871184, 1073741892, 2147483808,
      4294967362, 8589934611, 17179869505, 34359738442, 68719476904, 154690947563,
      360929493501, 652894609919, 1144772379647, 2285863708159, 4425378714111,
      8870226038271, 17607764121599)}


def opposite(order):
    return projected.restrict(projected.ups_of(order), list(reversed(range(len(order)))))
