/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.FiniteT0ReductionPendingFPPWtw02dState

/-!
# Fixed-point certificate for sample 02d4159672, part13

These blocks check consecutive segments of the failed-image trace.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.FinitePoset.PendingFPP.Case02d4159672.Part13

open MapSearch

/-- Allowed images at the start of this segment. -/
@[expose] def first : ℕ :=
  checkpoint156

private def state157 : ℕ :=
  applyDelta first
    [(824, 4323455642275676160), (853, 3458817290378674176), (858, 824647348224)]

private def state158 : ℕ :=
  applyDelta state157
    [(825, 1030842482688), (829, 4499201580859392), (834, 4026531840)]

private def state159 : ℕ :=
  applyDelta state158
    [(834, 4222137535561728), (839, 15793152), (843, 16106127360)]

private def state160 : ℕ :=
  applyDelta state159
    [(843, 864691128455135232), (844, 3840), (847, 17870283321406652470), (848, 3), (849,
    524544)]

private def state161 : ℕ :=
  applyDelta state160
    [(0, 2), (1, 68719476736), (2, 281474976710656), (4, 1099511627776), (6, 34816), (9,
    524288), (10, 162129586585337856), (13, 288230376151711744), (15, 4831838208), (18,
    150323855360), (20, 12440), (457, 144115188075855872), (462, 4294967296), (467, 2048),
    (471, 1125899906842624), (476, 33554432), (481, 8), (485, 4398046511104), (490,
    2293760), (494, 2522015791327477760), (814, 1), (823, 196608), (1082, 196608), (1086,
    216172782113783808)]

private def state162 : ℕ :=
  applyDelta state161
    [(21, 8585216), (22, 768), (23, 4864), (24, 3544825487949824), (25,
    9439544818968559616), (26, 844424930131968), (27, 3377699720527872), (499,
    81604378624), (504, 4864), (508, 3377699720527872), (513, 201326592), (841,
    3377699720527872), (1119, 786432), (1123, 864691128455135232)]

private def state163 : ℕ :=
  applyDelta state162
    [(27, 108086391056891904), (29, 864691141396660224), (30, 549755813888), (31,
    50331648), (32, 5570035712), (33, 6917529027641081856), (34, 1), (508,
    108086391056891904), (513, 6442450944), (518, 332), (642, 5476377146882523136), (643,
    1)]

private def state164 : ℕ :=
  applyDelta state163
    [(34, 17179869890), (35, 32768), (36, 3), (37, 204), (38, 496292060987392), (39,
    2048), (522, 224300372066304), (638, 13369344)]

private def state165 : ℕ :=
  applyDelta state164
    [(39, 36028797018963968), (40, 3298534883328), (41, 10133099161583616), (43,
    55968792576), (46, 570425344), (48, 3588), (51, 16), (52, 175921860444160), (55,
    8796093022208), (57, 1048576), (527, 603979776), (532, 34), (536, 17592186044416),
    (541, 524288), (545, 1152921504606846976), (550, 34359738368), (555, 8704), (559,
    10133099161583616)]

private def state166 : ℕ :=
  applyDelta state165
    [(57, 4194304), (60, 393216), (61, 864691128455135232), (62, 3), (64,
    9223372036854775808), (65, 1), (66, 1055531162664960), (69, 1374389534720), (71,
    28311552), (74, 16384), (564, 100663296), (569, 6), (573, 422212465065984), (578,
    25165824), (582, 4611686018427387904), (583, 1), (587, 274877906944), (592, 16384),
    (596, 90071992547409920)]

private def state167 : ℕ :=
  applyDelta state166
    [(74, 32768), (75, 8070450532247928832), (76, 2), (78, 288230376151711744), (80,
    43980465111040), (83, 8589934592), (85, 1310720), (88, 36864), (89,
    9223372036854775808), (90, 208), (92, 38280596832649216), (94, 274877906944), (587,
    549755813888), (592, 32768), (601, 17179869184), (606, 512), (610, 1125899906842624),
    (615, 33554432), (620, 144), (624, 149533581377536), (647, 38280596832649216), (652,
    2415919104)]

/-- Allowed images at the end of this segment. -/
@[expose] def last : ℕ :=
  checkpoint168

private def block156 : List (ℕ × ℕ) :=
  [(184, 172), (184, 173), (184, 188), (184, 189), (185, 164), (185, 165), (185, 166), (185,
    167), (185, 168), (185, 169), (185, 170), (185, 171), (185, 174), (185, 175), (185,
    190), (185, 191), (178, 106), (178, 107), (178, 108), (178, 109)]

set_option maxRecDepth 30000 in
set_option maxHeartbeats 6000000 in
-- Replay a block of domain pruning in the kernel.
private theorem step156 :
    FixedPointLRAT.Problem.pruneFrom problem first block156 = state157 := by
  decide +kernel

private def block157 : List (ℕ × ℕ) :=
  [(178, 136), (178, 137), (178, 148), (178, 149), (178, 150), (178, 151), (179, 114), (179,
    115), (179, 116), (179, 117), (179, 118), (179, 119), (179, 120), (179, 121), (179,
    122), (179, 123), (180, 124), (180, 125), (180, 126), (180, 127)]

set_option maxRecDepth 30000 in
set_option maxHeartbeats 6000000 in
-- Replay a block of domain pruning in the kernel.
private theorem step157 :
    FixedPointLRAT.Problem.pruneFrom problem state157 block157 = state158 := by
  decide +kernel

private def block158 : List (ℕ × ℕ) :=
  [(180, 128), (180, 129), (180, 144), (180, 145), (180, 146), (180, 147), (181, 130), (181,
    131), (181, 132), (181, 133), (181, 134), (181, 135), (181, 140), (181, 141), (181,
    142), (181, 143), (182, 110), (182, 111), (182, 112), (182, 113)]

set_option maxRecDepth 30000 in
set_option maxHeartbeats 6000000 in
-- Replay a block of domain pruning in the kernel.
private theorem step158 :
    FixedPointLRAT.Problem.pruneFrom problem state158 block158 = state159 := by
  decide +kernel

private def block159 : List (ℕ × ℕ) :=
  [(182, 138), (182, 139), (182, 152), (182, 153), (182, 154), (182, 155), (183, 41), (183,
    42), (183, 44), (183, 45), (183, 59), (183, 99), (183, 100), (183, 101), (183, 102),
    (183, 103), (183, 104), (183, 105), (183, 176), (183, 187)]

set_option maxRecDepth 30000 in
set_option maxHeartbeats 6000000 in
-- Replay a block of domain pruning in the kernel.
private theorem step159 :
    FixedPointLRAT.Problem.pruneFrom problem state159 block159 = state160 := by
  decide +kernel

private def block160 : List (ℕ × ℕ) :=
  [(0, 1), (0, 100), (0, 176), (1, 0), (1, 99), (1, 103), (2, 3), (2, 102), (2, 105), (3,
    2), (3, 101), (3, 104), (4, 0), (4, 1), (4, 5), (4, 99), (4, 100), (4, 103), (4, 108),
    (4, 109)]

set_option maxRecDepth 30000 in
set_option maxHeartbeats 6000000 in
-- Replay a block of domain pruning in the kernel.
private theorem step160 :
    FixedPointLRAT.Problem.pruneFrom problem state160 block160 = state161 := by
  decide +kernel

private def block161 : List (ℕ × ℕ) :=
  [(4, 176), (4, 177), (4, 183), (4, 232), (4, 233), (5, 0), (5, 1), (5, 4), (5, 99), (5,
    100), (5, 103), (5, 106), (5, 107), (5, 176), (5, 177), (5, 183), (5, 232), (5, 233),
    (6, 2), (6, 3)]

set_option maxRecDepth 30000 in
set_option maxHeartbeats 6000000 in
-- Replay a block of domain pruning in the kernel.
private theorem step161 :
    FixedPointLRAT.Problem.pruneFrom problem state161 block161 = state162 := by
  decide +kernel

private def block162 : List (ℕ × ℕ) :=
  [(6, 7), (6, 8), (6, 101), (6, 102), (6, 104), (6, 105), (6, 112), (6, 113), (6, 138), (6,
    139), (6, 183), (6, 232), (6, 233), (7, 2), (7, 3), (7, 6), (7, 8), (7, 101), (7, 102),
    (7, 104)]

set_option maxRecDepth 30000 in
set_option maxHeartbeats 6000000 in
-- Replay a block of domain pruning in the kernel.
private theorem step162 :
    FixedPointLRAT.Problem.pruneFrom problem state162 block162 = state163 := by
  decide +kernel

private def block163 : List (ℕ × ℕ) :=
  [(7, 105), (7, 110), (7, 111), (7, 113), (7, 138), (7, 183), (7, 232), (7, 233), (8, 2),
    (8, 3), (8, 6), (8, 7), (8, 101), (8, 102), (8, 104), (8, 105), (8, 110), (8, 111), (8,
    112), (8, 139)]

set_option maxRecDepth 30000 in
set_option maxHeartbeats 6000000 in
-- Replay a block of domain pruning in the kernel.
private theorem step163 :
    FixedPointLRAT.Problem.pruneFrom problem state163 block163 = state164 := by
  decide +kernel

private def block164 : List (ℕ × ℕ) :=
  [(8, 183), (8, 232), (8, 233), (9, 10), (9, 13), (9, 115), (9, 120), (9, 122), (9, 123),
    (10, 9), (10, 13), (10, 114), (10, 121), (10, 122), (10, 123), (11, 12), (11, 117), (11,
    119), (12, 11), (12, 116)]

set_option maxRecDepth 30000 in
set_option maxHeartbeats 6000000 in
-- Replay a block of domain pruning in the kernel.
private theorem step164 :
    FixedPointLRAT.Problem.pruneFrom problem state164 block164 = state165 := by
  decide +kernel

private def block165 : List (ℕ × ℕ) :=
  [(12, 118), (13, 9), (13, 10), (13, 114), (13, 115), (13, 120), (13, 121), (14, 15), (14,
    16), (14, 126), (14, 127), (14, 128), (14, 129), (15, 14), (15, 16), (15, 124), (15,
    125), (15, 127), (15, 128), (16, 14)]

set_option maxRecDepth 30000 in
set_option maxHeartbeats 6000000 in
-- Replay a block of domain pruning in the kernel.
private theorem step165 :
    FixedPointLRAT.Problem.pruneFrom problem state165 block165 = state166 := by
  decide +kernel

private def block166 : List (ℕ × ℕ) :=
  [(16, 15), (16, 124), (16, 125), (16, 126), (16, 129), (17, 18), (17, 131), (17, 133),
    (18, 17), (18, 130), (18, 132), (19, 20), (19, 23), (19, 135), (19, 140), (19, 142),
    (19, 143), (20, 19), (20, 23), (20, 134)]

set_option maxRecDepth 30000 in
set_option maxHeartbeats 6000000 in
-- Replay a block of domain pruning in the kernel.
private theorem step166 :
    FixedPointLRAT.Problem.pruneFrom problem state166 block166 = state167 := by
  decide +kernel

private def block167 : List (ℕ × ℕ) :=
  [(20, 141), (20, 142), (20, 143), (21, 22), (21, 26), (21, 137), (21, 148), (21, 150),
    (21, 151), (21, 183), (21, 232), (21, 233), (22, 21), (22, 26), (22, 136), (22, 149),
    (22, 150), (22, 151), (22, 183), (22, 232)]

set_option maxRecDepth 30000 in
set_option maxHeartbeats 6000000 in
-- Replay a block of domain pruning in the kernel.
private theorem step167 :
    FixedPointLRAT.Problem.pruneFrom problem state167 block167 = last := by
  decide +kernel

/-- The consecutive image probes checked in this segment. -/
def probes : List (ℕ × ℕ) :=
  block156 ++ block157 ++ block158 ++ block159 ++ block160 ++ block161 ++ block162 ++
    block163 ++ block164 ++ block165 ++ block166 ++ block167

set_option maxRecDepth 30000 in
/-- Kernel replay of this segment of the propagation trace. -/
theorem replay : FixedPointLRAT.Problem.pruneFrom problem first probes = last := by
  unfold probes
  simp only [List.append_assoc]
  rw [FixedPointLRAT.Problem.pruneFrom_append, step156]
  rw [FixedPointLRAT.Problem.pruneFrom_append, step157]
  rw [FixedPointLRAT.Problem.pruneFrom_append, step158]
  rw [FixedPointLRAT.Problem.pruneFrom_append, step159]
  rw [FixedPointLRAT.Problem.pruneFrom_append, step160]
  rw [FixedPointLRAT.Problem.pruneFrom_append, step161]
  rw [FixedPointLRAT.Problem.pruneFrom_append, step162]
  rw [FixedPointLRAT.Problem.pruneFrom_append, step163]
  rw [FixedPointLRAT.Problem.pruneFrom_append, step164]
  rw [FixedPointLRAT.Problem.pruneFrom_append, step165]
  rw [FixedPointLRAT.Problem.pruneFrom_append, step166]
  exact step167

end TopologyByExample.FinitePoset.PendingFPP.Case02d4159672.Part13
