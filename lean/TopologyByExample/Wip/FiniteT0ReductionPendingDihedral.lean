/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.FiniteT0FullPi1CertBridge
public import TopologyByExample.Wip.FiniteT0ReductionCyclicCosetTable
public import TopologyByExample.Wip.FiniteT0ReductionGroupCover
public import TopologyByExample.Wip.FiniteT0FullAsphericalTorsionMain
public import TopologyByExample.Crosswalk.AssertDecl

/-!
# The fundamental group of pending sample 6d1493be

The edge-path and Tietze certificates were produced with
`tools/finite_t0_pi1_certificates.py`.

The space is the code `sample6d1493beCode` (37 points), the core of the model. Its fundamental group
is computed from the edge-path presentation `sample6d1493beEdge` (`Pi1Cert.edgePres`, 134 generators
and 134 relators) with the BFS spanning tree `sample6d1493beTree`; a derivation
`sample6d1493beDeriv` (258 lemmas) and a Tietze certificate `sample6d1493beTietze` identify it with
`sample6d1493beGroup` (defined below), all checked by `decide +kernel`. The
four fundamental-group coordinates are recorded in `sample6d1493be_pi1Values`: simply connected:
false, abelian π₁: false, finite π₁: false, torsion-free π₁: false.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.Pi1Cert.Examples

open TopologyByExample.GroupCert TopologyByExample.GroupCert.Examples

/-- A two-generator presentation of the infinite dihedral group. -/
def sample6d1493beGroup : Pres := ⟨2, [[0, 0], [0, 0, 2, 2]]⟩

private def dihedralDerivation : Derivation :=
  ⟨[
    [
      [0, 0], [0, 0, 2, 2], [1, 1], [2, 2], [3, 3]]],
  [
    [⟨[], 0, true⟩], [⟨[], 0, true⟩, ⟨[], 1, false⟩], [⟨[], 3, true⟩]]⟩

private theorem dihedralDerivation_check :
    dihedralDerivation.check sample6d1493beGroup = true := by decide +kernel

private def dihedralCosets : CyclicCosetTable :=
  ⟨[[], [0]], [
    [(1, 0, [⟨[0], 2, false⟩, ⟨[], 0, false⟩]),
      (1, 0, [⟨[], 2, false⟩, ⟨[0], 2, false⟩, ⟨[], 0, false⟩]),
      (1, -1, [⟨[2], 2, false⟩, ⟨[2], 0, false⟩, ⟨[], 3, false⟩]),
      (1, -1, [⟨[], 4, false⟩, ⟨[2], 2, false⟩, ⟨[2], 0, false⟩, ⟨[], 3, false⟩])],
    [(0, 0, [⟨[], 0, false⟩]),
      (0, 0, [⟨[0], 2, false⟩, ⟨[], 0, false⟩]),
      (0, 1, [⟨[0, 2], 4, false⟩, ⟨[0], 3, false⟩, ⟨[0], 2, false⟩, ⟨[], 0, false⟩]),
      (0, 1, [⟨[0], 4, false⟩, ⟨[0, 2], 4, false⟩, ⟨[0], 3, false⟩, ⟨[0], 2, false⟩,
        ⟨[], 0, false⟩])]]⟩

private theorem dihedralCosets_check :
    dihedralCosets.check sample6d1493beGroup dihedralDerivation [0, 2] = true := by
  decide +kernel

private def dihedralQuotient : PermRep := ⟨2, 1, [1, 1], [1, 1]⟩

/-- The product of the two generators spans a subgroup of index two. -/
theorem sample6d1493be_index :
    (Subgroup.zpowers (sample6d1493beGroup.elem [0, 2])).index = 2 :=
  CyclicCosetTable.index_eq dihedralDerivation_check dihedralCosets_check
    (R := dihedralQuotient) (tree := [(0, 0)]) (by decide +kernel)
    (by decide +kernel) (by decide +kernel) rfl

private def dihedralCover : CoverWeight := ⟨dihedralQuotient, [[0, 0], [-1, 1]]⟩

/-- The cyclic generator translates on the integer cover. -/
theorem sample6d1493be_infinite : Infinite sample6d1493beGroup.Group :=
  CoverWeight.infinite_of_checkInfinite
    (C := dihedralCover) (i := 0) (w := [0, 2]) (by decide +kernel)

private def dihedralThree : PermRep := ⟨3, 2, [33, 24], [33, 24]⟩

/-- The two generator images in the three-point action fail to commute. -/
theorem sample6d1493be_noncommutative :
    ¬ (∀ x y : sample6d1493beGroup.Group, x * y = y * x) :=
  fun h => PermRep.not_commute (R := dihedralThree) (P := sample6d1493beGroup)
    (by decide +kernel) (u := [0]) (v := [2]) (i := 0)
    (by decide +kernel) (by decide +kernel) (h _ _)

/-- The finite-index cyclic subgroup and noncommutativity imply torsion. -/
theorem sample6d1493be_hasTorsion : ¬ TorsionFree sample6d1493beGroup.Group := by
  let : Group.IsVirtuallyCyclic sample6d1493beGroup.Group :=
    dihedralCosets.isVirtuallyCyclic dihedralDerivation_check dihedralCosets_check
  refine not_torsionFree_of_virtuallyCyclic fun h => sample6d1493be_noncommutative ?_
  exact h.isMulCommutative.is_comm.comm

/-- The space: pending sample 6d1493be. -/
def sample6d1493beCode : Code :=
  ⟨[
    1, 2, 4, 8, 16, 32, 64, 128, 256, 512, 1024, 2048, 4096, 8192, 16387, 33040, 66080, 131600,
    262432, 525316, 1049608, 2099208, 4198404, 8390720, 16781440, 33562626, 67117120, 134226048,
    268435470, 536871152, 1073757953, 2147975984, 5639798543, 9970925327, 18933202929, 36054646769,
    68987419855], by decide +kernel⟩

/-- A BFS spanning tree of the comparability graph of `sample6d1493beCode`. -/
def sample6d1493beTree : TreeData :=
  ⟨0,
  [
    0, 14, 32, 32, 34, 34, 34, 34, 30, 30, 30, 30, 30, 30, 0, 34, 34, 35, 35, 32, 33, 32, 33, 34,
    35, 33, 35, 34, 32, 34, 0, 8, 0, 0, 0, 0, 0],
  [
    0, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 1, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 2, 1, 3,
    1, 1, 1, 1, 1]⟩

theorem sample6d1493beTree_check : sample6d1493beTree.check sample6d1493beCode = true := by
    decide +kernel

/-- The strictly comparable pairs of `sample6d1493beCode`. -/
def sample6d1493bePairs : List (ℕ × ℕ) :=
  [
    (0, 14), (1, 14), (4, 15), (8, 15), (5, 16), (9, 16), (4, 17), (9, 17), (5, 18), (8, 18),
    (2, 19), (10, 19), (3, 20), (10, 20), (3, 21), (11, 21), (2, 22), (12, 22), (6, 23), (11, 23),
    (7, 24), (12, 24), (1, 25), (13, 25), (6, 26), (13, 26), (7, 27), (13, 27), (1, 28), (2, 28),
    (3, 28), (4, 29), (5, 29), (6, 29), (7, 29), (0, 30), (8, 30), (9, 30), (10, 30), (11, 30),
    (12, 30), (13, 30), (4, 31), (5, 31), (8, 31), (9, 31), (15, 31), (16, 31), (17, 31), (18, 31),
    (0, 32), (1, 32), (2, 32), (3, 32), (8, 32), (9, 32), (10, 32), (11, 32), (12, 32), (13, 32),
    (14, 32), (19, 32), (21, 32), (28, 32), (30, 32), (0, 33), (1, 33), (2, 33), (3, 33), (8, 33),
    (9, 33), (10, 33), (11, 33), (12, 33), (13, 33), (20, 33), (22, 33), (25, 33), (28, 33),
    (30, 33), (0, 34), (4, 34), (5, 34), (6, 34), (7, 34), (8, 34), (9, 34), (10, 34), (11, 34),
    (12, 34), (13, 34), (15, 34), (16, 34), (23, 34), (27, 34), (29, 34), (30, 34), (0, 35),
    (4, 35), (5, 35), (6, 35), (7, 35), (8, 35), (9, 35), (10, 35), (11, 35), (12, 35), (13, 35),
    (17, 35), (18, 35), (24, 35), (26, 35), (29, 35), (30, 35), (0, 36), (1, 36), (2, 36), (3, 36),
    (6, 36), (7, 36), (10, 36), (11, 36), (12, 36), (13, 36), (14, 36), (19, 36), (20, 36),
    (21, 36), (22, 36), (23, 36), (24, 36), (25, 36), (26, 36), (27, 36)]

theorem sample6d1493bePairs_eq : edgeList sample6d1493beCode = sample6d1493bePairs := by
    decide +kernel

/-- The generator indices of `sample6d1493bePairs`, packed. -/
def sample6d1493beIndex : IdxTable :=
  ⟨8, ofChunks [
      0, 0, 0, 9851624184872960, 491258921266, 0, 16777216, 6192449487634432, 18633423555927040,
      29440, 0, 10995116277760, 8162774324609040, 32651098425917440, 0, 0, 60330868736,
      3819052484513497088, 1962934340, 0, 6597103321088, 0, 7084443689535151872, 0, 0, 134218752,
      9007199254740992, 426577494059, 0, 0, 19791209299968, 553648152, 7758931, 0, 0,
      7318349730021376, 8603375022137933858, 0, 216172782113783808, 589824, 3180667236830412800,
      1716864310, 0, 1975822395113472, 0, 6216717002665361408, 103, 0, 3671269325144064, 0,
      33891721271574566, 0, 0, 5348088982011904, 4107325741115375616, 2036947016, 0, 0,
      90195427328, 7663236754407161856, 122, 0, 0, 2954361471940100096, 135701006531328, 0, 0, 0,
      16888498602639360, 8126464, 0, 0, 0, 100055561142272, 0, 0, 0, 3386706919782612992, 6029312,
      0, 0, 0, 206158430208, 108, 0, 0, 0, 119846767440128, 0, 0, 0, 4395513236313604096,
      2097152000, 0, 0, 0, 82463372083200, 126, 0, 0, 0, 139637976743424, 0, 0, 0,
      5476377146882523136, 8388608, 0, 0, 0, 9295531885474086912, 0, 0, 0, 0, 560191242240, 0, 0,
      0, 21673573206720512, 33536, 0, 0, 0, 37276742716489728, 0, 0, 0, 0, 2231393792, 0, 0, 0,
      86032489906176, 0, 0, 0, 0, 482630172672, 0, 0, 0, 5710564327505788928, 29024]⟩

theorem sample6d1493beIndex_check : sample6d1493beIndex.checkFrom sample6d1493beCode.n 0
    sample6d1493bePairs = true := by
  decide +kernel

/-- The edge-path presentation of `sample6d1493beCode`. -/
def sample6d1493beEdge : Pres :=
  ⟨134, [
    [0, 120, 101], [0, 248, 229], [2, 120, 103], [2, 248, 231], [4, 92, 85], [4, 182, 163],
    [6, 92, 89], [6, 182, 171], [8, 94, 87], [8, 184, 165], [10, 94, 91], [10, 184, 173],
    [12, 96, 85], [12, 216, 197], [14, 96, 91], [14, 216, 207], [16, 98, 87], [16, 218, 199],
    [18, 98, 89], [18, 218, 205], [20, 122, 105], [20, 250, 233], [22, 122, 113], [22, 250, 241],
    [24, 150, 137], [24, 252, 235], [26, 150, 143], [26, 252, 241], [28, 124, 107], [28, 254, 235],
    [30, 124, 115], [30, 254, 243], [32, 152, 135], [32, 256, 233], [34, 152, 147], [34, 256, 245],
    [36, 186, 167], [36, 258, 237], [38, 186, 177], [38, 258, 243], [40, 220, 203], [40, 260, 239],
    [42, 220, 213], [42, 260, 245], [44, 154, 133], [44, 262, 231], [46, 154, 149], [46, 262, 247],
    [48, 222, 201], [48, 264, 237], [50, 222, 215], [50, 264, 247], [52, 188, 169], [52, 266, 239],
    [54, 188, 181], [54, 266, 247], [56, 126, 103], [56, 156, 133], [58, 126, 105], [58, 156, 135],
    [60, 126, 107], [60, 156, 137], [62, 190, 163], [62, 224, 197], [64, 190, 165], [64, 224, 199],
    [66, 190, 167], [66, 224, 201], [68, 190, 169], [68, 224, 203], [70, 128, 101], [70, 158, 131],
    [70, 192, 161], [70, 226, 195], [72, 128, 109], [72, 158, 139], [72, 192, 171], [72, 226, 205],
    [74, 128, 111], [74, 158, 141], [74, 192, 173], [74, 226, 207], [76, 128, 113], [76, 158, 143],
    [76, 192, 175], [76, 226, 209], [78, 128, 115], [78, 158, 145], [78, 192, 177], [78, 226, 211],
    [80, 128, 117], [80, 158, 147], [80, 192, 179], [80, 226, 213], [82, 128, 119], [82, 158, 149],
    [82, 192, 181], [82, 226, 215], [2], [104], [106], [162], [164], [166], [168], [72], [74],
    [76], [78], [80], [82], [0], [182], [184], [216], [218], [122], [150], [124], [152], [186],
    [220], [154], [222], [188], [126], [190], [70], [88], [100], [130], [160], [194], [228]]⟩

theorem sample6d1493beEdge_eq : edgePres sample6d1493beCode sample6d1493beTree = sample6d1493beEdge
    := by
  rw [edgePres_eq_edgePresT sample6d1493bePairs_eq sample6d1493beIndex_check
    sample6d1493beTree_check]
  exact Pres.eq_of_gens_rels (by decide +kernel) (by decide +kernel)

set_option linter.longDeclaration false in
/-- A derivation over `sample6d1493beEdge`. -/
def sample6d1493beDeriv : Derivation :=
  ⟨[
    [
      [0, 120, 101], [0, 248, 229], [2, 120, 103], [2, 248, 231], [4, 92, 85], [4, 182, 163],
      [6, 92, 89], [6, 182, 171], [8, 94, 87], [8, 184, 165], [10, 94, 91], [10, 184, 173],
      [12, 96, 85], [12, 216, 197], [14, 96, 91], [14, 216, 207]],
    [
      [16, 98, 87], [16, 218, 199], [18, 98, 89], [18, 218, 205], [20, 122, 105], [20, 250, 233],
      [22, 122, 113], [22, 250, 241], [24, 150, 137], [24, 252, 235], [26, 150, 143],
      [26, 252, 241], [28, 124, 107], [28, 254, 235], [30, 124, 115], [30, 254, 243]],
    [
      [32, 152, 135], [32, 256, 233], [34, 152, 147], [34, 256, 245], [36, 186, 167],
      [36, 258, 237], [38, 186, 177], [38, 258, 243], [40, 220, 203], [40, 260, 239],
      [42, 220, 213], [42, 260, 245], [44, 154, 133], [44, 262, 231], [46, 154, 149],
      [46, 262, 247]],
    [
      [48, 222, 201], [48, 264, 237], [50, 222, 215], [50, 264, 247], [52, 188, 169],
      [52, 266, 239], [54, 188, 181], [54, 266, 247], [56, 126, 103], [56, 156, 133],
      [58, 126, 105], [58, 156, 135], [60, 126, 107], [60, 156, 137], [62, 190, 163],
      [62, 224, 197]],
    [
      [64, 190, 165], [64, 224, 199], [66, 190, 167], [66, 224, 201], [68, 190, 169],
      [68, 224, 203], [70, 128, 101], [70, 158, 131], [70, 192, 161], [70, 226, 195],
      [72, 128, 109], [72, 158, 139], [72, 192, 171], [72, 226, 205], [74, 128, 111],
      [74, 158, 141]],
    [
      [74, 192, 173], [74, 226, 207], [76, 128, 113], [76, 158, 143], [76, 192, 175],
      [76, 226, 209], [78, 128, 115], [78, 158, 145], [78, 192, 177], [78, 226, 211],
      [80, 128, 117], [80, 158, 147], [80, 192, 179], [80, 226, 213], [82, 128, 119],
      [82, 158, 149]],
    [
      [82, 192, 181], [82, 226, 215], [2], [104], [106], [162], [164], [166], [168], [72], [74],
      [76], [78], [80], [82], [0]],
    [
      [182], [184], [216], [218], [122], [150], [124], [152], [186], [220], [154], [222], [188],
      [126], [190], [70]],
    [
      [88], [100], [130], [160], [194], [228], [120, 103], [248, 231], [20, 122], [58, 126],
      [28, 124], [60, 126], [4, 182], [62, 190], [8, 184], [64, 190]],
    [
      [36, 186], [66, 190], [52, 188], [68, 190], [128, 109], [158, 139], [192, 171], [226, 205],
      [128, 111], [158, 141], [192, 173], [226, 207], [128, 113], [158, 143], [192, 175],
      [226, 209]],
    [
      [128, 115], [158, 145], [192, 177], [226, 211], [128, 117], [158, 147], [192, 179],
      [226, 213], [128, 119], [158, 149], [192, 181], [226, 215], [120, 101], [248, 229], [4],
      [6, 171]],
    [
      [92, 85], [8], [10, 173], [94, 87], [12, 197], [14, 207], [16, 199], [18, 205], [20],
      [22, 113], [250, 233], [24, 137], [26, 143], [28], [30, 115], [254, 235]],
    [
      [32, 135], [34, 147], [36], [38, 177], [258, 237], [40, 203], [42, 213], [44, 133],
      [46, 149], [48, 201], [50, 215], [52], [54, 181], [266, 239], [56, 103], [58]],
    [
      [60], [156, 135], [156, 137], [62], [64], [66], [68], [224, 197], [224, 201], [224, 203],
      [128, 101], [158, 131], [192, 161], [226, 195], [6, 92], [18, 98]],
    [
      [120], [128], [103], [102], [56], [156, 133], [109], [111], [113], [115], [117], [119],
      [108], [110], [112], [22]],
    [
      [250, 241], [114], [30], [254, 243], [116], [118], [158], [139], [141], [143], [145], [147],
      [149], [138], [140], [142]],
    [
      [26], [252, 241], [144], [146], [34], [256, 245], [148], [46], [262, 247], [192], [171],
      [173], [175], [177], [179], [181]],
    [
      [170], [6], [92], [85], [84], [12, 96], [172], [10], [94, 91], [174], [176], [38],
      [258, 243], [178], [180], [54]],
    [
      [266, 247], [226], [205], [207], [209], [211], [213], [215], [204], [18], [98], [16, 87],
      [206], [14], [96, 91], [208]],
    [
      [210], [212], [42], [260, 245], [214], [50], [264, 247], [248], [231], [230], [44, 262],
      [86, 91], [90, 87], [96, 87], [96, 12], [13, 87]],
    [
      [196, 13], [224, 13], [86, 12], [16, 12], [13, 199], [198, 12], [232, 241], [240, 233],
      [252, 233], [136, 25], [156, 25], [24, 232, 235], [234, 243], [242, 235], [258, 235],
      [134, 33]],
    [
      [156, 33], [32, 244, 233], [236, 235], [202, 41], [224, 41], [40, 244, 239], [132, 45],
      [156, 45], [262, 44], [45, 247], [246, 44], [264, 44], [266, 44], [200, 49], [224, 49],
      [238, 44]],
    [
      [40, 244, 44], [44, 33], [44, 25], [40, 244, 32], [32, 25], [24, 244, 233], [40, 244, 24],
      [12, 49], [12, 41], [48, 13], [40, 13], [12, 244, 24], [234, 233, 25], [244, 233, 24],
      [12, 25, 232, 24], [232, 24, 12, 25]],
    [
      [244, 24, 12], [234, 24, 12, 25, 25], [44, 25], [156, 25], [238, 24], [266, 24], [264, 24],
      [200, 13], [246, 24], [262, 24], [132, 25], [260, 24, 12], [202, 13], [236, 24, 12, 25, 25],
      [258, 24, 12, 25, 25], [256, 24, 12]],
    [
      [134, 25], [242, 24, 12, 25, 25], [254, 24, 12, 25, 25], [252, 24, 12, 25],
      [240, 24, 12, 25], [250, 24, 12, 25], [90, 12], [94, 12]]],
  [
    [⟨[], 98, true⟩, ⟨[], 2, false⟩], [⟨[], 98, true⟩, ⟨[], 3, false⟩],
    [⟨[20, 122, 105], 99, false⟩, ⟨[], 20, false⟩], [⟨[58, 126, 105], 99, false⟩, ⟨[], 58, false⟩],
    [⟨[28, 124, 107], 100, false⟩, ⟨[], 28, false⟩],
    [⟨[60, 126, 107], 100, false⟩, ⟨[], 60, false⟩], [⟨[4, 182, 163], 101, false⟩, ⟨[], 5, false⟩],
    [⟨[62, 190, 163], 101, false⟩, ⟨[], 62, false⟩], [⟨[8, 184, 165], 102, false⟩, ⟨[], 9, false⟩],
    [⟨[64, 190, 165], 102, false⟩, ⟨[], 64, false⟩],
    [⟨[36, 186, 167], 103, false⟩, ⟨[], 36, false⟩],
    [⟨[66, 190, 167], 103, false⟩, ⟨[], 66, false⟩],
    [⟨[52, 188, 169], 104, false⟩, ⟨[], 52, false⟩],
    [⟨[68, 190, 169], 104, false⟩, ⟨[], 68, false⟩], [⟨[], 105, true⟩, ⟨[], 74, false⟩],
    [⟨[], 105, true⟩, ⟨[], 75, false⟩], [⟨[], 105, true⟩, ⟨[], 76, false⟩],
    [⟨[], 105, true⟩, ⟨[], 77, false⟩], [⟨[], 106, true⟩, ⟨[], 78, false⟩],
    [⟨[], 106, true⟩, ⟨[], 79, false⟩], [⟨[], 106, true⟩, ⟨[], 80, false⟩],
    [⟨[], 106, true⟩, ⟨[], 81, false⟩], [⟨[], 107, true⟩, ⟨[], 82, false⟩],
    [⟨[], 107, true⟩, ⟨[], 83, false⟩], [⟨[], 107, true⟩, ⟨[], 84, false⟩],
    [⟨[], 107, true⟩, ⟨[], 85, false⟩], [⟨[], 108, true⟩, ⟨[], 86, false⟩],
    [⟨[], 108, true⟩, ⟨[], 87, false⟩], [⟨[], 108, true⟩, ⟨[], 88, false⟩],
    [⟨[], 108, true⟩, ⟨[], 89, false⟩], [⟨[], 109, true⟩, ⟨[], 90, false⟩],
    [⟨[], 109, true⟩, ⟨[], 91, false⟩], [⟨[], 109, true⟩, ⟨[], 92, false⟩],
    [⟨[], 109, true⟩, ⟨[], 93, false⟩], [⟨[], 110, true⟩, ⟨[], 94, false⟩],
    [⟨[], 110, true⟩, ⟨[], 95, false⟩], [⟨[], 110, true⟩, ⟨[], 96, false⟩],
    [⟨[], 110, true⟩, ⟨[], 97, false⟩], [⟨[], 111, true⟩, ⟨[], 0, false⟩],
    [⟨[], 111, true⟩, ⟨[], 1, false⟩], [⟨[4], 112, true⟩, ⟨[], 140, false⟩],
    [⟨[6], 112, true⟩, ⟨[], 7, false⟩], [⟨[], 174, true⟩, ⟨[], 4, false⟩],
    [⟨[8], 113, true⟩, ⟨[], 142, false⟩], [⟨[10], 113, true⟩, ⟨[], 11, false⟩],
    [⟨[], 177, true⟩, ⟨[], 8, false⟩], [⟨[12], 114, true⟩, ⟨[], 13, false⟩],
    [⟨[14], 114, true⟩, ⟨[], 15, false⟩], [⟨[16], 115, true⟩, ⟨[], 17, false⟩],
    [⟨[18], 115, true⟩, ⟨[], 19, false⟩], [⟨[20], 116, true⟩, ⟨[], 136, false⟩],
    [⟨[22], 116, true⟩, ⟨[], 22, false⟩], [⟨[], 184, true⟩, ⟨[], 21, false⟩],
    [⟨[24], 117, true⟩, ⟨[], 24, false⟩], [⟨[26], 117, true⟩, ⟨[], 26, false⟩],
    [⟨[28], 118, true⟩, ⟨[], 138, false⟩], [⟨[30], 118, true⟩, ⟨[], 30, false⟩],
    [⟨[], 189, true⟩, ⟨[], 29, false⟩], [⟨[32], 119, true⟩, ⟨[], 32, false⟩],
    [⟨[34], 119, true⟩, ⟨[], 34, false⟩], [⟨[36], 120, true⟩, ⟨[], 144, false⟩],
    [⟨[38], 120, true⟩, ⟨[], 38, false⟩], [⟨[], 194, true⟩, ⟨[], 37, false⟩],
    [⟨[40], 121, true⟩, ⟨[], 40, false⟩], [⟨[42], 121, true⟩, ⟨[], 42, false⟩],
    [⟨[44], 122, true⟩, ⟨[], 44, false⟩], [⟨[46], 122, true⟩, ⟨[], 46, false⟩],
    [⟨[48], 123, true⟩, ⟨[], 48, false⟩], [⟨[50], 123, true⟩, ⟨[], 50, false⟩],
    [⟨[52], 124, true⟩, ⟨[], 146, false⟩], [⟨[54], 124, true⟩, ⟨[], 54, false⟩],
    [⟨[], 203, true⟩, ⟨[], 53, false⟩], [⟨[56], 125, true⟩, ⟨[], 56, false⟩],
    [⟨[58], 125, true⟩, ⟨[], 137, false⟩], [⟨[60], 125, true⟩, ⟨[], 139, false⟩],
    [⟨[], 207, true⟩, ⟨[], 59, false⟩], [⟨[], 208, true⟩, ⟨[], 61, false⟩],
    [⟨[62], 126, true⟩, ⟨[], 141, false⟩], [⟨[64], 126, true⟩, ⟨[], 143, false⟩],
    [⟨[66], 126, true⟩, ⟨[], 145, false⟩], [⟨[68], 126, true⟩, ⟨[], 147, false⟩],
    [⟨[], 211, true⟩, ⟨[], 63, false⟩], [⟨[], 213, true⟩, ⟨[], 67, false⟩],
    [⟨[], 214, true⟩, ⟨[], 69, false⟩], [⟨[], 127, true⟩, ⟨[], 70, false⟩],
    [⟨[], 127, true⟩, ⟨[], 71, false⟩], [⟨[], 127, true⟩, ⟨[], 72, false⟩],
    [⟨[], 127, true⟩, ⟨[], 73, false⟩], [⟨[6, 92, 89], 128, false⟩, ⟨[], 6, false⟩],
    [⟨[18, 98, 89], 128, false⟩, ⟨[], 18, false⟩], [⟨[120, 101], 129, false⟩, ⟨[], 172, false⟩],
    [⟨[128, 101], 129, false⟩, ⟨[], 218, false⟩], [⟨[], 224, true⟩, ⟨[], 134, false⟩],
    [⟨[], 226, true⟩], [⟨[56, 103], 227, false⟩, ⟨[], 206, false⟩],
    [⟨[], 228, true⟩, ⟨[], 57, false⟩], [⟨[], 225, true⟩, ⟨[], 148, false⟩],
    [⟨[], 225, true⟩, ⟨[], 152, false⟩], [⟨[], 225, true⟩, ⟨[], 156, false⟩],
    [⟨[], 225, true⟩, ⟨[], 160, false⟩], [⟨[], 225, true⟩, ⟨[], 164, false⟩],
    [⟨[], 225, true⟩, ⟨[], 168, false⟩], [⟨[], 230, true⟩], [⟨[], 231, true⟩], [⟨[], 232, true⟩],
    [⟨[22, 113], 238, false⟩, ⟨[], 185, false⟩], [⟨[], 239, true⟩, ⟨[], 23, false⟩],
    [⟨[], 233, true⟩], [⟨[30, 115], 241, false⟩, ⟨[], 190, false⟩],
    [⟨[], 242, true⟩, ⟨[], 31, false⟩], [⟨[], 234, true⟩], [⟨[], 235, true⟩],
    [⟨[158, 131], 130, false⟩, ⟨[], 219, false⟩], [⟨[], 246, true⟩, ⟨[], 149, false⟩],
    [⟨[], 246, true⟩, ⟨[], 153, false⟩], [⟨[], 246, true⟩, ⟨[], 157, false⟩],
    [⟨[], 246, true⟩, ⟨[], 161, false⟩], [⟨[], 246, true⟩, ⟨[], 165, false⟩],
    [⟨[], 246, true⟩, ⟨[], 169, false⟩], [⟨[], 247, true⟩], [⟨[], 248, true⟩], [⟨[], 249, true⟩],
    [⟨[26, 143], 255, false⟩, ⟨[], 188, false⟩], [⟨[], 256, true⟩, ⟨[], 27, false⟩],
    [⟨[], 250, true⟩], [⟨[], 251, true⟩], [⟨[34, 147], 259, false⟩, ⟨[], 193, false⟩],
    [⟨[], 260, true⟩, ⟨[], 35, false⟩], [⟨[], 252, true⟩],
    [⟨[46, 149], 262, false⟩, ⟨[], 200, false⟩], [⟨[], 263, true⟩, ⟨[], 47, false⟩],
    [⟨[192, 161], 131, false⟩, ⟨[], 220, false⟩], [⟨[], 265, true⟩, ⟨[], 150, false⟩],
    [⟨[], 265, true⟩, ⟨[], 154, false⟩], [⟨[], 265, true⟩, ⟨[], 158, false⟩],
    [⟨[], 265, true⟩, ⟨[], 162, false⟩], [⟨[], 265, true⟩, ⟨[], 166, false⟩],
    [⟨[], 265, true⟩, ⟨[], 170, false⟩], [⟨[], 266, true⟩],
    [⟨[6, 171], 272, false⟩, ⟨[], 175, false⟩], [⟨[], 273, true⟩, ⟨[], 222, false⟩],
    [⟨[], 274, true⟩, ⟨[], 176, false⟩], [⟨[], 275, true⟩],
    [⟨[12, 96, 85], 276, false⟩, ⟨[], 12, false⟩], [⟨[], 267, true⟩],
    [⟨[10, 173], 278, false⟩, ⟨[], 178, false⟩], [⟨[], 279, true⟩, ⟨[], 10, false⟩],
    [⟨[], 268, true⟩], [⟨[], 269, true⟩], [⟨[38, 177], 282, false⟩, ⟨[], 195, false⟩],
    [⟨[], 283, true⟩, ⟨[], 39, false⟩], [⟨[], 270, true⟩], [⟨[], 271, true⟩],
    [⟨[54, 181], 286, false⟩, ⟨[], 204, false⟩], [⟨[], 287, true⟩, ⟨[], 55, false⟩],
    [⟨[226, 195], 132, false⟩, ⟨[], 221, false⟩], [⟨[], 289, true⟩, ⟨[], 151, false⟩],
    [⟨[], 289, true⟩, ⟨[], 155, false⟩], [⟨[], 289, true⟩, ⟨[], 159, false⟩],
    [⟨[], 289, true⟩, ⟨[], 163, false⟩], [⟨[], 289, true⟩, ⟨[], 167, false⟩],
    [⟨[], 289, true⟩, ⟨[], 171, false⟩], [⟨[], 290, true⟩],
    [⟨[18, 205], 296, false⟩, ⟨[], 183, false⟩], [⟨[], 297, true⟩, ⟨[], 223, false⟩],
    [⟨[16], 298, true⟩, ⟨[], 16, false⟩], [⟨[], 291, true⟩],
    [⟨[14, 207], 300, false⟩, ⟨[], 181, false⟩], [⟨[], 301, true⟩, ⟨[], 14, false⟩],
    [⟨[], 292, true⟩], [⟨[], 293, true⟩], [⟨[], 294, true⟩],
    [⟨[42, 213], 305, false⟩, ⟨[], 198, false⟩], [⟨[], 306, true⟩, ⟨[], 43, false⟩],
    [⟨[], 295, true⟩], [⟨[50, 215], 308, false⟩, ⟨[], 202, false⟩],
    [⟨[], 309, true⟩, ⟨[], 51, false⟩], [⟨[248, 229], 133, false⟩, ⟨[], 173, false⟩],
    [⟨[], 311, true⟩, ⟨[], 135, false⟩], [⟨[], 312, true⟩],
    [⟨[44, 262, 231], 313, false⟩, ⟨[], 45, false⟩], [⟨[], 179, true⟩, ⟨[], 280, false⟩],
    [⟨[], 315, true⟩], [⟨[96, 91], 316, false⟩, ⟨[], 302, false⟩], [⟨[13], 277, false⟩],
    [⟨[], 318, true⟩, ⟨[], 317, false⟩], [⟨[], 180, true⟩],
    [⟨[224, 197], 320, false⟩, ⟨[], 215, false⟩], [⟨[], 319, true⟩],
    [⟨[16, 87], 322, false⟩, ⟨[], 299, false⟩], [⟨[], 323, true⟩, ⟨[], 182, false⟩],
    [⟨[], 324, true⟩], [⟨[], 186, true⟩, ⟨[], 240, false⟩], [⟨[], 326, true⟩],
    [⟨[252, 241], 327, false⟩, ⟨[], 257, false⟩], [⟨[], 187, true⟩],
    [⟨[156, 137], 329, false⟩, ⟨[], 210, false⟩], [⟨[24], 328, true⟩, ⟨[], 25, false⟩],
    [⟨[], 191, true⟩, ⟨[], 243, false⟩], [⟨[], 332, true⟩],
    [⟨[258, 243], 333, false⟩, ⟨[], 284, false⟩], [⟨[], 192, true⟩],
    [⟨[156, 135], 335, false⟩, ⟨[], 209, false⟩], [⟨[32], 261, true⟩, ⟨[], 33, false⟩],
    [⟨[], 196, true⟩, ⟨[], 334, false⟩], [⟨[], 197, true⟩],
    [⟨[224, 203], 339, false⟩, ⟨[], 217, false⟩], [⟨[40], 307, true⟩, ⟨[], 41, false⟩],
    [⟨[], 199, true⟩], [⟨[156, 133], 342, false⟩, ⟨[], 229, false⟩], [⟨[45], 314, false⟩],
    [⟨[], 344, true⟩, ⟨[], 264, false⟩], [⟨[], 345, true⟩],
    [⟨[264, 247], 346, false⟩, ⟨[], 310, false⟩], [⟨[266, 247], 346, false⟩, ⟨[], 288, false⟩],
    [⟨[], 201, true⟩], [⟨[224, 201], 349, false⟩, ⟨[], 216, false⟩],
    [⟨[], 205, true⟩, ⟨[], 348, false⟩], [⟨[40, 244, 239], 351, false⟩, ⟨[], 341, false⟩],
    [⟨[], 343, true⟩, ⟨[], 336, false⟩], [⟨[], 343, true⟩, ⟨[], 330, false⟩],
    [⟨[40, 244], 353, true⟩, ⟨[], 352, false⟩], [⟨[], 353, true⟩, ⟨[], 354, false⟩],
    [⟨[], 356, true⟩, ⟨[], 337, false⟩], [⟨[40, 244], 356, true⟩, ⟨[], 355, false⟩],
    [⟨[], 321, true⟩, ⟨[], 350, false⟩], [⟨[], 321, true⟩, ⟨[], 340, false⟩], [⟨[], 359, true⟩],
    [⟨[], 360, true⟩], [⟨[], 362, true⟩, ⟨[], 358, false⟩], [⟨[], 331, true⟩],
    [⟨[25], 357, false⟩], [⟨[12], 365, true⟩, ⟨[], 363, false⟩], [⟨[24, 13], 366, false⟩],
    [⟨[], 365, false⟩, ⟨[25], 367, false⟩], [⟨[], 364, false⟩, ⟨[24], 367, false⟩],
    [⟨[], 353, false⟩, ⟨[], 356, false⟩], [⟨[], 343, false⟩, ⟨[], 370, false⟩],
    [⟨[], 351, false⟩, ⟨[45], 370, true⟩], [⟨[], 205, false⟩, ⟨[], 372, false⟩],
    [⟨[], 347, false⟩, ⟨[45], 370, true⟩], [⟨[], 349, false⟩, ⟨[], 361, false⟩],
    [⟨[], 346, false⟩, ⟨[45], 370, true⟩], [⟨[], 344, false⟩, ⟨[45], 370, true⟩],
    [⟨[], 342, false⟩, ⟨[], 370, false⟩], [⟨[], 307, false⟩, ⟨[], 368, false⟩],
    [⟨[], 339, false⟩, ⟨[], 362, false⟩], [⟨[], 338, false⟩, ⟨[], 369, false⟩],
    [⟨[], 196, false⟩, ⟨[], 381, false⟩], [⟨[], 261, false⟩, ⟨[], 368, false⟩],
    [⟨[], 335, false⟩, ⟨[], 356, false⟩], [⟨[], 333, false⟩, ⟨[], 369, false⟩],
    [⟨[], 191, false⟩, ⟨[], 369, false⟩], [⟨[], 328, false⟩, ⟨[], 367, false⟩],
    [⟨[], 327, false⟩, ⟨[], 367, false⟩], [⟨[], 186, false⟩, ⟨[], 367, false⟩],
    [⟨[], 316, false⟩, ⟨[], 322, false⟩], [⟨[], 179, false⟩, ⟨[], 322, false⟩]]⟩

theorem sample6d1493beDeriv_check : sample6d1493beDeriv.check sample6d1493beEdge = true := by
    decide +kernel

theorem sample6d1493beTargetDeriv_check : (Derivation.ofRels sample6d1493beGroup).check
    sample6d1493beGroup = true := by
  decide +kernel

/-- A Tietze isomorphism from `sample6d1493beEdge` to `sample6d1493beGroup`. -/
def sample6d1493beTietze : Tietze :=
  ⟨[
    [], [], [], [], [], [], [0], [], [1], [], [], [], [3], [], [], [], [3], [], [], [], [0], [],
    [3], [], [0], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [1], [],
    [1], [], [1], [1], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [3],
    [3], [3], [], [], [], [], [], [], [], [], [], [3], [], [], [], [], [], [], [], [], [], [], [],
    [], [], [], [], [], [], [], [], [0], [1], [0], [0], [], [], [], [], [], [], [], [], [], [],
    [0], [], [], [], [3, 1, 2], [3, 3, 1, 2], [3, 3, 1, 2], [2], [3, 1, 2], [3, 3, 1, 2], [1, 2],
    [2], [], [3, 1, 2], [3, 1, 2], [3, 3, 1, 2], [1, 2], [3, 3, 1, 2], [1, 2], [2], [2], [2]],
  [
    [12], [25]],
  [
    [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [],
    [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [],
    [], [⟨[], 1, false⟩], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [],
    [⟨[], 0, false⟩], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [],
    [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [],
    [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [],
    []],
  [
    [⟨[12, 199], 325, false⟩, ⟨[], 321, true⟩, ⟨[], 212, true⟩, ⟨[], 65, false⟩],
    [⟨[12, 25, 237], 381, false⟩, ⟨[12], 374, true⟩, ⟨[], 361, true⟩, ⟨[], 49, false⟩]],
  [
    [⟨[], 111, true⟩], [⟨[], 98, true⟩], [⟨[], 174, true⟩], [⟨[], 273, true⟩], [⟨[], 177, true⟩],
    [⟨[], 279, true⟩], [], [⟨[], 301, true⟩], [⟨[], 323, true⟩], [⟨[], 297, true⟩],
    [⟨[], 184, true⟩], [⟨[], 239, true⟩], [], [⟨[], 256, true⟩], [⟨[], 189, true⟩],
    [⟨[], 242, true⟩], [⟨[], 356, true⟩], [⟨[], 260, true⟩], [⟨[], 194, true⟩], [⟨[], 283, true⟩],
    [⟨[], 362, true⟩], [⟨[], 306, true⟩], [⟨[], 370, true⟩], [⟨[], 263, true⟩], [⟨[], 361, true⟩],
    [⟨[], 309, true⟩], [⟨[], 203, true⟩], [⟨[], 287, true⟩], [⟨[], 228, true⟩], [⟨[], 207, true⟩],
    [⟨[], 208, true⟩], [⟨[], 211, true⟩], [⟨[], 212, true⟩], [⟨[], 213, true⟩], [⟨[], 214, true⟩],
    [⟨[], 127, true⟩], [⟨[], 105, true⟩], [⟨[], 106, true⟩], [⟨[], 107, true⟩], [⟨[], 108, true⟩],
    [⟨[], 109, true⟩], [⟨[], 110, true⟩], [⟨[], 276, true⟩], [⟨[], 322, true⟩], [⟨[], 128, true⟩],
    [⟨[], 390, true⟩], [⟨[], 274, true⟩], [⟨[], 391, true⟩], [⟨[], 318, true⟩], [⟨[], 298, true⟩],
    [⟨[], 129, true⟩], [⟨[], 227, true⟩], [⟨[], 99, true⟩], [⟨[], 100, true⟩], [⟨[], 236, true⟩],
    [⟨[], 237, true⟩], [⟨[], 238, true⟩], [⟨[], 241, true⟩], [⟨[], 244, true⟩], [⟨[], 245, true⟩],
    [⟨[], 224, true⟩], [⟨[], 116, true⟩], [⟨[], 118, true⟩], [⟨[], 125, true⟩], [⟨[], 225, true⟩],
    [⟨[], 130, true⟩], [⟨[], 378, true⟩], [⟨[], 384, true⟩], [⟨[], 329, true⟩], [⟨[], 253, true⟩],
    [⟨[], 254, true⟩], [⟨[], 255, true⟩], [⟨[], 258, true⟩], [⟨[], 259, true⟩], [⟨[], 262, true⟩],
    [⟨[], 117, true⟩], [⟨[], 119, true⟩], [⟨[], 122, true⟩], [⟨[], 371, true⟩], [⟨[], 246, true⟩],
    [⟨[], 131, true⟩], [⟨[], 101, true⟩], [⟨[], 102, true⟩], [⟨[], 103, true⟩], [⟨[], 104, true⟩],
    [⟨[], 272, true⟩], [⟨[], 278, true⟩], [⟨[], 281, true⟩], [⟨[], 282, true⟩], [⟨[], 285, true⟩],
    [⟨[], 286, true⟩], [⟨[], 112, true⟩], [⟨[], 113, true⟩], [⟨[], 120, true⟩], [⟨[], 124, true⟩],
    [⟨[], 126, true⟩], [⟨[], 265, true⟩], [⟨[], 132, true⟩], [⟨[], 320, true⟩], [⟨[], 325, true⟩],
    [⟨[], 375, true⟩], [⟨[], 380, true⟩], [⟨[], 296, true⟩], [⟨[], 300, true⟩], [⟨[], 303, true⟩],
    [⟨[], 304, true⟩], [⟨[], 305, true⟩], [⟨[], 308, true⟩], [⟨[], 114, true⟩], [⟨[], 115, true⟩],
    [⟨[], 121, true⟩], [⟨[], 123, true⟩], [⟨[], 321, true⟩], [⟨[], 289, true⟩], [⟨[], 133, true⟩],
    [⟨[], 313, true⟩], [⟨[], 367, true⟩], [⟨[], 369, true⟩], [⟨[], 381, true⟩], [⟨[], 372, true⟩],
    [⟨[], 388, true⟩], [⟨[], 385, true⟩], [⟨[], 368, true⟩], [⟨[], 376, true⟩], [⟨[], 311, true⟩],
    [⟨[], 389, true⟩], [⟨[], 387, true⟩], [⟨[], 386, true⟩], [⟨[], 383, true⟩], [⟨[], 382, true⟩],
    [⟨[], 379, true⟩], [⟨[], 377, true⟩], [⟨[], 374, true⟩], [⟨[], 373, true⟩]],
  [
    [], []]⟩

theorem sample6d1493beTietze_check :
    sample6d1493beTietze.check sample6d1493beEdge sample6d1493beGroup sample6d1493beDeriv
      (Derivation.ofRels sample6d1493beGroup) = true := by
  decide +kernel

/-- The space of `sample6d1493beCode` is path-connected. -/
theorem sample6d1493be_pathConnectedSpace : PathConnectedSpace sample6d1493beCode.Space :=
  pathConnectedSpace sample6d1493beTree sample6d1493beTree_check

/-- The fundamental group of `sample6d1493beCode` is presented by `sample6d1493beGroup`. -/
noncomputable def sample6d1493bePi1 :
    FundamentalGroup sample6d1493beCode.Space (sample6d1493beTree.rootPoint
      sample6d1493beTree_check) ≃* sample6d1493beGroup.Group :=
  (fundamentalGroupMulEquiv sample6d1493beTree sample6d1493beTree_check).trans <|
    (Pres.congrMulEquiv sample6d1493beEdge_eq).trans <|
      Tietze.mulEquiv sample6d1493beDeriv_check sample6d1493beTargetDeriv_check
        sample6d1493beTietze_check

/-- The four fundamental-group coordinates of `sample6d1493beCode`. -/
theorem sample6d1493be_pi1Values : (⟨false, false, false,
    false⟩ : Pi1Values).Agrees sample6d1493beCode.Space :=
  haveI := sample6d1493be_pathConnectedSpace
  Pi1Values.agrees_of_mulEquiv sample6d1493bePi1 _
    (iff_of_false (not_subsingleton_of_infinite sample6d1493be_infinite) Bool.false_ne_true)
    (iff_of_false (sample6d1493be_noncommutative) Bool.false_ne_true)
    (iff_of_false (not_finite_of_infinite sample6d1493be_infinite) Bool.false_ne_true)
    (iff_of_false (sample6d1493be_hasTorsion) Bool.false_ne_true)

/-- The fundamental group has torsion, so the sample is not aspherical. -/
theorem sample6d1493be_not_aspherical : ¬ AsphericalSpace sample6d1493beCode.Space := by
  intro h
  let _ := h
  let _ := sample6d1493be_pathConnectedSpace
  apply sample6d1493be_hasTorsion
  exact (torsionFreeFundamentalGroupSpace_iff_of_mulEquiv sample6d1493bePi1).mp
    torsionFreeFundamentalGroupSpace_of_aspherical

assert_standard_axioms sample6d1493be_index
assert_standard_axioms sample6d1493be_pi1Values
assert_standard_axioms sample6d1493be_not_aspherical

end TopologyByExample.FinitePoset.Pi1Cert.Examples
