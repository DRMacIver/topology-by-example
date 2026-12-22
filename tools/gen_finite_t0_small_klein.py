"""Compare a rigid 23-point fixed-point space to the 16-point Klein bottle."""


import gen_finite_t0_compact as compact
import gen_finite_t0_finite_pi as finite
import gen_finite_t0_witnesses as projected
from finite_poset_constructions import add_maximal_points
from gen_finite_t0_klein import KLEIN
from gen_finite_t0_split_rows import fibres


CORE = (1, 2, 4, 8, 16, 35, 73, 140, 276, 524, 1044, 2058, 4114, 8210, 16408, 32793,
 98393, 148636, 279324, 561211, 1091611, 2103710, 4204159)
REFINED = (1, 2, 4, 8, 16, 35, 73, 140, 276, 524, 1044, 2058, 4114, 8210, 16408, 32777,
 65553, 131096, 491545, 557129, 1066140, 2114332, 4263987, 8529946, 16783774,
 33564287)
COMMON = (1, 2, 4, 8, 16, 35, 76, 148, 268, 532, 1034, 2066, 4114, 8216, 16401, 32792,
 65545, 245785, 270940, 532892, 1067059, 2135066, 4197598, 8459071)
TRIANGULATED = (1, 2, 4, 8, 16, 35, 76, 148, 268, 532, 1034, 2066, 4114, 8216, 16401, 32792,
 65545, 131078, 262161, 524293, 1163289, 2105948, 4202908, 8407091, 16815130,
 33686606, 67242134, 134484019, 269025549, 537657877)
LEFT = (0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 22, 23, 23, 17, 18, 19,
 20, 21, 22, 22, 23, 23, 23)
RIGHT = (1, 1, 0, 2, 3, 1, 8, 15, 10, 13, 12, 11, 9, 7, 11, 6, 14, 4, 9, 5, 14, 13, 15,
 11, 12, 12, 15, 9, 14, 13)
TIPS = (5, 6, 7, 8, 9, 10, 11, 12, 13, 14)
COLLAPSE = [0, 1, 2, 3, 4, 5, 16, 6, 7, 8, 9, 10, 11, 12, 13, 16, 14, 15, 17, 16, 18, 19, 20, 21, 22, 23]


def rows():
    return {2224562368: CORE, 2224563392: add_maximal_points(CORE, TIPS)}


def comparisons():
    yield "Resolve", "refined", "core00", list(range(15)) + [15] * 4 + list(range(16, 23))
    yield "Fold", "refined", "common", COLLAPSE
    yield "Left", "subdivision", "common", LEFT
    yield "Right", "subdivision", "kleinQuotientCode", RIGHT
