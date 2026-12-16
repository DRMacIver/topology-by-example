/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.BundlePart02
public import TopologyByExample.Slices.FiniteT0.Pi1CertificatesPart01
public import TopologyByExample.Wip.FiniteT0FullHigmanAsphericalPieces
public import TopologyByExample.Wip.FiniteT0ReductionAsphericalHomology

/-!
# The fundamental group of pending sample 2e5e1768

A checked Tietze certificate identifies the fundamental group with a free group on two
generators. The Euler number then obstructs asphericity on the exact finite space.

The space is the exact 27-point code `sample2e5e1768Code`. Its fundamental group
is computed from the edge-path presentation `sample2e5e1768Edge` (`Pi1Cert.edgePres`, 103 generators
and 110 relators) with the BFS spanning tree `sample2e5e1768Tree`; a derivation
`sample2e5e1768Deriv` (211 lemmas) and a Tietze certificate `sample2e5e1768Tietze` identify it with
`free2` (an existing certificate presentation), all checked by `decide +kernel`. The four
fundamental-group coordinates are recorded in `sample2e5e1768_pi1Values`: simply connected: false,
abelian π₁: false, finite π₁: false, torsion-free π₁: true.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.Pi1Cert.Examples

open TopologyByExample.GroupCert TopologyByExample.GroupCert.Examples

/-- The space: pending sample 2e5e1768. -/
def sample2e5e1768Code : Code :=
  ⟨[
    1, 2, 4, 8, 16, 56, 73, 145, 274, 532, 1048, 2057, 4113, 8198, 16396, 32786, 65548, 148189,
    332381, 604447, 1161247, 2156735, 4259854, 8421398, 29458462, 37815582, 75547678],
      by decide +kernel⟩

/-- A BFS spanning tree of the comparability graph of `sample2e5e1768Code`. -/
def sample2e5e1768Tree : TreeData :=
  ⟨0,
  [
    0, 19, 17, 6, 7, 21, 0, 0, 19, 17, 3, 0, 0, 19, 17, 20, 18, 0, 0, 0, 0, 0, 3, 4, 3, 3, 3],
  [
    0, 2, 2, 2, 2, 2, 1, 1, 2, 2, 3, 1, 1, 2, 2, 2, 2, 1, 1, 1, 1, 1, 3, 3, 3, 3, 3]⟩

theorem sample2e5e1768Tree_check : sample2e5e1768Tree.check sample2e5e1768Code = true := by
    decide +kernel

/-- The strictly comparable pairs of `sample2e5e1768Code`. -/
def sample2e5e1768Pairs : List (ℕ × ℕ) :=
  [
    (3, 5), (4, 5), (0, 6), (3, 6), (0, 7), (4, 7), (1, 8), (4, 8), (2, 9), (4, 9), (3, 10),
    (4, 10), (0, 11), (3, 11), (0, 12), (4, 12), (1, 13), (2, 13), (2, 14), (3, 14), (1, 15),
    (4, 15), (2, 16), (3, 16), (0, 17), (2, 17), (3, 17), (4, 17), (6, 17), (7, 17), (9, 17),
    (14, 17), (0, 18), (2, 18), (3, 18), (4, 18), (6, 18), (9, 18), (12, 18), (16, 18), (0, 19),
    (1, 19), (2, 19), (3, 19), (4, 19), (8, 19), (11, 19), (12, 19), (13, 19), (16, 19), (0, 20),
    (1, 20), (2, 20), (3, 20), (4, 20), (11, 20), (12, 20), (13, 20), (15, 20), (16, 20), (0, 21),
    (1, 21), (2, 21), (3, 21), (4, 21), (5, 21), (7, 21), (11, 21), (13, 21), (14, 21), (15, 21),
    (1, 22), (2, 22), (3, 22), (16, 22), (1, 23), (2, 23), (4, 23), (15, 23), (1, 24), (2, 24),
    (3, 24), (4, 24), (15, 24), (16, 24), (22, 24), (23, 24), (1, 25), (2, 25), (3, 25), (4, 25),
    (8, 25), (10, 25), (16, 25), (22, 25), (1, 26), (2, 26), (3, 26), (4, 26), (10, 26), (14, 26),
    (15, 26), (23, 26)]

theorem sample2e5e1768Pairs_eq : edgeList sample2e5e1768Code = sample2e5e1768Pairs := by
    decide +kernel

/-- The generator indices of `sample2e5e1768Pairs`, packed. -/
def sample2e5e1768Index : IdxTable :=
  ⟨7, ofChunks [
      2260595906707456, 864691128469913600, 31663368, 54043195528445952, 5497826574336,
      215462441293538980, 1152921504606846976, 2392071113977888768, 27216496476802325,
      4611686044197191680, 12990223557706383569, 3437522182143402, 3190924168497463296,
      6380712277863042816, 434123107737654, 0, 0, 1040, 0, 637166988296192, 0, 0,
      9223372535070982144, 16, 0, 1583296743997440, 763363328, 0, 1279363383296, 0, 0, 0,
      1673003008, 0, 75922239970607104, 0, 0, 61978928218112, 0, 0, 1204154210975744, 0, 0,
      151732604887040, 409600, 0, 11304054430707482624, 51714, 0, 15276535407423635456, 46, 0, 0,
      0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 3330695598440448, 0, 0, 57423850186473472]⟩

theorem sample2e5e1768Index_check : sample2e5e1768Index.checkFrom sample2e5e1768Code.n 0
    sample2e5e1768Pairs = true := by
  decide +kernel

/-- The edge-path presentation of `sample2e5e1768Code`. -/
def sample2e5e1768Edge : Pres :=
  ⟨103, [
    [0, 130, 127], [2, 130, 129], [4, 56, 49], [4, 72, 65], [6, 56, 53], [6, 72, 69], [8, 58, 49],
    [8, 132, 121], [10, 58, 55], [10, 132, 129], [12, 90, 83], [12, 182, 175], [14, 90, 89],
    [14, 182, 181], [16, 60, 51], [16, 74, 67], [18, 60, 55], [18, 74, 71], [20, 184, 179],
    [20, 198, 195], [22, 184, 181], [22, 198, 197], [24, 92, 81], [24, 110, 101], [24, 134, 121],
    [26, 92, 87], [26, 110, 107], [26, 134, 127], [28, 76, 65], [28, 94, 81], [28, 112, 101],
    [30, 76, 71], [30, 94, 89], [30, 112, 109], [32, 96, 83], [32, 114, 103], [32, 136, 123],
    [34, 96, 85], [34, 114, 105], [34, 136, 125], [36, 62, 51], [36, 138, 125], [36, 200, 193],
    [38, 62, 53], [38, 138, 127], [38, 200, 195], [40, 116, 103], [40, 140, 123], [40, 156, 151],
    [40, 166, 159], [40, 202, 191], [42, 116, 109], [42, 140, 129], [42, 156, 155], [42, 166, 165],
    [42, 202, 197], [44, 78, 67], [44, 98, 85], [44, 118, 105], [44, 148, 145], [44, 168, 161],
    [44, 186, 177], [46, 78, 69], [46, 98, 87], [46, 118, 107], [46, 148, 147], [46, 168, 163],
    [46, 186, 179], [142, 170, 159], [142, 188, 175], [144, 170, 161], [144, 188, 177],
    [146, 170, 163], [146, 188, 179], [148, 170, 169], [148, 188, 187], [150, 172, 159],
    [150, 204, 191], [152, 172, 161], [152, 204, 193], [154, 172, 165], [154, 204, 197],
    [156, 172, 167], [156, 204, 203], [82], [50], [6], [10], [130], [4], [8], [90], [60], [20],
    [24], [28], [96], [62], [116], [78], [48], [64], [80], [100], [120], [146], [154], [162],
    [178], [194]]⟩

theorem sample2e5e1768Edge_eq : edgePres sample2e5e1768Code sample2e5e1768Tree = sample2e5e1768Edge
    := by
  rw [edgePres_eq_edgePresT sample2e5e1768Pairs_eq sample2e5e1768Index_check
    sample2e5e1768Tree_check]
  exact Pres.eq_of_gens_rels (by decide +kernel) (by decide +kernel)

set_option linter.longDeclaration false in
/-- A derivation over `sample2e5e1768Edge`. -/
def sample2e5e1768Deriv : Derivation :=
  ⟨[
    [
      [0, 130, 127], [2, 130, 129], [4, 56, 49], [4, 72, 65], [6, 56, 53], [6, 72, 69],
      [8, 58, 49], [8, 132, 121], [10, 58, 55], [10, 132, 129], [12, 90, 83], [12, 182, 175],
      [14, 90, 89], [14, 182, 181], [16, 60, 51], [16, 74, 67]],
    [
      [18, 60, 55], [18, 74, 71], [20, 184, 179], [20, 198, 195], [22, 184, 181], [22, 198, 197],
      [24, 92, 81], [24, 110, 101], [24, 134, 121], [26, 92, 87], [26, 110, 107], [26, 134, 127],
      [28, 76, 65], [28, 94, 81], [28, 112, 101], [30, 76, 71]],
    [
      [30, 94, 89], [30, 112, 109], [32, 96, 83], [32, 114, 103], [32, 136, 123], [34, 96, 85],
      [34, 114, 105], [34, 136, 125], [36, 62, 51], [36, 138, 125], [36, 200, 193], [38, 62, 53],
      [38, 138, 127], [38, 200, 195], [40, 116, 103], [40, 140, 123]],
    [
      [40, 156, 151], [40, 166, 159], [40, 202, 191], [42, 116, 109], [42, 140, 129],
      [42, 156, 155], [42, 166, 165], [42, 202, 197], [44, 78, 67], [44, 98, 85], [44, 118, 105],
      [44, 148, 145], [44, 168, 161], [44, 186, 177], [46, 78, 69], [46, 98, 87]],
    [
      [46, 118, 107], [46, 148, 147], [46, 168, 163], [46, 186, 179], [142, 170, 159],
      [142, 188, 175], [144, 170, 161], [144, 188, 177], [146, 170, 163], [146, 188, 179],
      [148, 170, 169], [148, 188, 187], [150, 172, 159], [150, 204, 191], [152, 172, 161],
      [152, 204, 193]],
    [
      [154, 172, 165], [154, 204, 197], [156, 172, 167], [156, 204, 203], [82], [50], [6], [10],
      [130], [4], [8], [90], [60], [20], [24], [28]],
    [
      [96], [62], [116], [78], [48], [64], [80], [100], [120], [146], [154], [162], [178], [194],
      [12, 90], [32, 96]],
    [
      [16, 60], [36, 62], [56, 53], [72, 69], [58, 55], [132, 129], [0, 127], [2, 129], [56, 49],
      [72, 65], [58, 49], [132, 121], [12], [14, 89], [182, 175], [16]],
    [
      [18, 55], [74, 67], [184, 179], [198, 195], [92, 81], [110, 101], [134, 121], [76, 65],
      [94, 81], [112, 101], [32], [34, 85], [114, 103], [136, 123], [36], [38, 53]],
    [
      [138, 125], [200, 193], [40, 103], [42, 109], [44, 67], [46, 69], [56], [58], [53], [52],
      [38], [55], [54], [18], [74, 71], [138, 127]],
    [
      [200, 195], [72], [76], [69], [68], [46], [30, 71], [98, 87], [118, 107], [148, 147],
      [168, 163], [186, 179], [92], [94], [26, 87], [30, 89]],
    [
      [110], [112], [26, 107], [30, 109], [132], [134], [129], [128], [2], [42, 140], [26, 127],
      [148], [170, 163], [188, 179], [44, 145], [42, 156]],
    [
      [172, 165], [204, 197], [168], [170], [44, 161], [142, 159], [184], [186], [188], [22, 181],
      [44, 177], [142, 175], [198], [200], [22, 197], [193]],
    [
      [192], [152, 204], [126, 1], [26, 1], [138, 1], [14, 174, 181], [88, 15], [30, 15], [66, 71],
      [70, 67], [30, 67], [180, 23], [14, 174, 23], [196, 23], [42, 202, 23], [204, 23]],
    [
      [86, 27], [98, 27], [106, 27], [118, 27], [98, 1], [118, 1], [66, 31], [44, 31], [14, 109],
      [44, 15], [108, 15], [42, 15], [34, 102, 105], [34, 122, 125], [84, 35], [44, 98, 35]],
    [
      [124, 1], [34, 122, 1], [102, 41], [34, 40, 105], [14, 140], [14, 156], [14, 166, 165],
      [14, 202, 23], [140, 14], [156, 14], [40, 15, 151], [14, 98, 35], [14, 118, 105], [14, 145],
      [14, 161], [14, 177]],
    [
      [144, 15], [160, 15], [152, 172, 15], [176, 15], [14, 0, 35], [14, 0, 105], [158, 143],
      [40, 166, 143], [174, 143], [14, 142, 23], [204, 152], [153, 23], [152, 164, 15], [152, 22],
      [23, 164, 15], [142, 23, 14]],
    [
      [40, 166, 23, 14], [104, 41, 35], [14, 0, 41, 35], [122, 1, 34], [150, 14, 41],
      [202, 191, 40], [14, 41, 190, 23], [166, 165, 14], [40, 15, 164, 23, 14], [34, 1, 15], [41],
      [40], [164, 23], [14, 190, 23], [15], [14]],
    [
      [190, 23], [34, 1], [166, 23], [202, 23], [150], [122], [104, 1], [142, 23], [172, 23],
      [204, 23], [174, 23], [158, 23], [176], [160], [144], [44]],
    [
      [156], [140], [42], [102], [138, 1], [84, 1], [136], [114], [108], [30], [66], [106, 1],
      [86, 1], [70], [74], [88]],
    [
      [182, 23]]],
  [
    [⟨[12, 90, 83], 84, false⟩, ⟨[], 10, false⟩], [⟨[32, 96, 83], 84, false⟩, ⟨[], 34, false⟩],
    [⟨[16, 60, 51], 85, false⟩, ⟨[], 14, false⟩], [⟨[36, 62, 51], 85, false⟩, ⟨[], 40, false⟩],
    [⟨[], 86, true⟩, ⟨[], 4, false⟩], [⟨[], 86, true⟩, ⟨[], 5, false⟩],
    [⟨[], 87, true⟩, ⟨[], 8, false⟩], [⟨[], 87, true⟩, ⟨[], 9, false⟩],
    [⟨[0], 88, true⟩, ⟨[], 0, false⟩], [⟨[2], 88, true⟩, ⟨[], 1, false⟩],
    [⟨[], 89, true⟩, ⟨[], 2, false⟩], [⟨[], 89, true⟩, ⟨[], 3, false⟩],
    [⟨[], 90, true⟩, ⟨[], 6, false⟩], [⟨[], 90, true⟩, ⟨[], 7, false⟩],
    [⟨[12], 91, true⟩, ⟨[], 110, false⟩], [⟨[14], 91, true⟩, ⟨[], 12, false⟩],
    [⟨[], 124, true⟩, ⟨[], 11, false⟩], [⟨[16], 92, true⟩, ⟨[], 112, false⟩],
    [⟨[18], 92, true⟩, ⟨[], 16, false⟩], [⟨[], 127, true⟩, ⟨[], 15, false⟩],
    [⟨[], 93, true⟩, ⟨[], 18, false⟩], [⟨[], 93, true⟩, ⟨[], 19, false⟩],
    [⟨[], 94, true⟩, ⟨[], 22, false⟩], [⟨[], 94, true⟩, ⟨[], 23, false⟩],
    [⟨[], 94, true⟩, ⟨[], 24, false⟩], [⟨[], 95, true⟩, ⟨[], 28, false⟩],
    [⟨[], 95, true⟩, ⟨[], 29, false⟩], [⟨[], 95, true⟩, ⟨[], 30, false⟩],
    [⟨[32], 96, true⟩, ⟨[], 111, false⟩], [⟨[34], 96, true⟩, ⟨[], 37, false⟩],
    [⟨[], 138, true⟩, ⟨[], 35, false⟩], [⟨[], 138, true⟩, ⟨[], 36, false⟩],
    [⟨[36], 97, true⟩, ⟨[], 113, false⟩], [⟨[38], 97, true⟩, ⟨[], 43, false⟩],
    [⟨[], 142, true⟩, ⟨[], 41, false⟩], [⟨[], 142, true⟩, ⟨[], 42, false⟩],
    [⟨[40], 98, true⟩, ⟨[], 46, false⟩], [⟨[42], 98, true⟩, ⟨[], 51, false⟩],
    [⟨[44], 99, true⟩, ⟨[], 56, false⟩], [⟨[46], 99, true⟩, ⟨[], 62, false⟩],
    [⟨[56, 49], 100, false⟩, ⟨[], 120, false⟩], [⟨[58, 49], 100, false⟩, ⟨[], 122, false⟩],
    [⟨[], 150, true⟩, ⟨[], 114, false⟩], [⟨[], 152, true⟩],
    [⟨[38, 53], 153, false⟩, ⟨[], 143, false⟩], [⟨[], 151, true⟩, ⟨[], 116, false⟩],
    [⟨[], 155, true⟩], [⟨[18, 55], 156, false⟩, ⟨[], 128, false⟩],
    [⟨[], 157, true⟩, ⟨[], 17, false⟩], [⟨[], 154, true⟩, ⟨[], 44, false⟩],
    [⟨[], 154, true⟩, ⟨[], 45, false⟩], [⟨[72, 65], 101, false⟩, ⟨[], 121, false⟩],
    [⟨[76, 65], 101, false⟩, ⟨[], 135, false⟩], [⟨[], 161, true⟩, ⟨[], 115, false⟩],
    [⟨[], 163, true⟩], [⟨[46, 69], 164, false⟩, ⟨[], 149, false⟩],
    [⟨[30], 162, true⟩, ⟨[], 31, false⟩], [⟨[], 165, true⟩, ⟨[], 63, false⟩],
    [⟨[], 165, true⟩, ⟨[], 64, false⟩], [⟨[], 165, true⟩, ⟨[], 65, false⟩],
    [⟨[], 165, true⟩, ⟨[], 66, false⟩], [⟨[], 165, true⟩, ⟨[], 67, false⟩],
    [⟨[92, 81], 102, false⟩, ⟨[], 132, false⟩], [⟨[94, 81], 102, false⟩, ⟨[], 136, false⟩],
    [⟨[26], 172, true⟩, ⟨[], 25, false⟩], [⟨[30], 173, true⟩, ⟨[], 32, false⟩],
    [⟨[110, 101], 103, false⟩, ⟨[], 133, false⟩], [⟨[112, 101], 103, false⟩, ⟨[], 137, false⟩],
    [⟨[26], 176, true⟩, ⟨[], 26, false⟩], [⟨[30], 177, true⟩, ⟨[], 33, false⟩],
    [⟨[132, 121], 104, false⟩, ⟨[], 123, false⟩], [⟨[134, 121], 104, false⟩, ⟨[], 134, false⟩],
    [⟨[], 180, true⟩, ⟨[], 117, false⟩], [⟨[], 182, true⟩],
    [⟨[2, 129], 183, false⟩, ⟨[], 119, false⟩], [⟨[42, 140, 129], 183, false⟩, ⟨[], 52, false⟩],
    [⟨[26], 181, true⟩, ⟨[], 27, false⟩], [⟨[148, 147], 105, false⟩, ⟨[], 169, false⟩],
    [⟨[], 105, true⟩, ⟨[], 72, false⟩], [⟨[], 105, true⟩, ⟨[], 73, false⟩],
    [⟨[44], 187, true⟩, ⟨[], 59, false⟩], [⟨[42, 156, 155], 106, false⟩, ⟨[], 53, false⟩],
    [⟨[], 106, true⟩, ⟨[], 80, false⟩], [⟨[], 106, true⟩, ⟨[], 81, false⟩],
    [⟨[168, 163], 107, false⟩, ⟨[], 170, false⟩], [⟨[170, 163], 107, false⟩, ⟨[], 188, false⟩],
    [⟨[44], 194, true⟩, ⟨[], 60, false⟩], [⟨[142], 195, true⟩, ⟨[], 68, false⟩],
    [⟨[184, 179], 108, false⟩, ⟨[], 130, false⟩], [⟨[186, 179], 108, false⟩, ⟨[], 171, false⟩],
    [⟨[188, 179], 108, false⟩, ⟨[], 189, false⟩], [⟨[22], 198, true⟩, ⟨[], 20, false⟩],
    [⟨[44], 199, true⟩, ⟨[], 61, false⟩], [⟨[142], 200, true⟩, ⟨[], 69, false⟩],
    [⟨[198, 195], 109, false⟩, ⟨[], 131, false⟩], [⟨[200, 195], 109, false⟩, ⟨[], 160, false⟩],
    [⟨[22], 204, true⟩, ⟨[], 21, false⟩], [⟨[], 205, true⟩, ⟨[], 145, false⟩], [⟨[], 207, true⟩],
    [⟨[152, 204, 193], 208, false⟩, ⟨[], 79, false⟩], [⟨[], 118, true⟩],
    [⟨[26, 127], 210, false⟩, ⟨[], 186, false⟩], [⟨[138, 127], 210, false⟩, ⟨[], 159, false⟩],
    [⟨[14], 126, true⟩, ⟨[], 13, false⟩], [⟨[], 125, true⟩],
    [⟨[30, 89], 214, false⟩, ⟨[], 175, false⟩], [⟨[], 129, true⟩, ⟨[], 158, false⟩],
    [⟨[], 216, true⟩], [⟨[30, 71], 217, false⟩, ⟨[], 166, false⟩], [⟨[], 201, true⟩],
    [⟨[14, 174, 181], 219, false⟩, ⟨[], 213, false⟩], [⟨[], 206, true⟩],
    [⟨[42, 202, 197], 221, false⟩, ⟨[], 55, false⟩], [⟨[204, 197], 221, false⟩, ⟨[], 193, false⟩],
    [⟨[], 174, true⟩], [⟨[98, 87], 224, false⟩, ⟨[], 167, false⟩], [⟨[], 178, true⟩],
    [⟨[118, 107], 226, false⟩, ⟨[], 168, false⟩], [⟨[98, 27], 211, false⟩, ⟨[], 225, false⟩],
    [⟨[118, 27], 211, false⟩, ⟨[], 227, false⟩], [⟨[], 218, true⟩],
    [⟨[44, 67], 230, false⟩, ⟨[], 148, false⟩], [⟨[], 215, true⟩, ⟨[], 179, false⟩],
    [⟨[44, 31], 215, false⟩, ⟨[], 231, false⟩], [⟨[], 232, true⟩],
    [⟨[42, 109], 234, false⟩, ⟨[], 147, false⟩], [⟨[34], 140, true⟩, ⟨[], 38, false⟩],
    [⟨[34], 141, true⟩, ⟨[], 39, false⟩], [⟨[], 139, true⟩],
    [⟨[44, 98, 85], 238, false⟩, ⟨[], 57, false⟩], [⟨[], 144, true⟩, ⟨[], 212, false⟩],
    [⟨[34, 122, 125], 240, false⟩, ⟨[], 237, false⟩], [⟨[], 146, true⟩],
    [⟨[34], 242, true⟩, ⟨[], 236, false⟩], [⟨[], 235, true⟩, ⟨[], 185, false⟩],
    [⟨[], 235, true⟩, ⟨[], 191, false⟩], [⟨[], 235, true⟩, ⟨[], 54, false⟩],
    [⟨[], 235, true⟩, ⟨[], 222, false⟩], [⟨[15], 244, false⟩], [⟨[15], 245, false⟩],
    [⟨[40], 249, true⟩, ⟨[], 48, false⟩], [⟨[], 233, true⟩, ⟨[], 239, false⟩],
    [⟨[], 233, true⟩, ⟨[], 58, false⟩], [⟨[], 233, true⟩, ⟨[], 190, false⟩],
    [⟨[], 233, true⟩, ⟨[], 196, false⟩], [⟨[], 233, true⟩, ⟨[], 202, false⟩], [⟨[], 253, true⟩],
    [⟨[], 254, true⟩], [⟨[152, 172, 161], 257, false⟩, ⟨[], 78, false⟩], [⟨[], 255, true⟩],
    [⟨[14], 228, true⟩, ⟨[], 251, false⟩], [⟨[14], 229, true⟩, ⟨[], 252, false⟩],
    [⟨[], 197, true⟩], [⟨[40, 166, 159], 262, false⟩, ⟨[], 49, false⟩], [⟨[], 203, true⟩],
    [⟨[14], 264, true⟩, ⟨[], 220, false⟩], [⟨[153], 209, false⟩],
    [⟨[], 266, true⟩, ⟨[], 223, false⟩], [⟨[152], 192, true⟩, ⟨[], 258, false⟩],
    [⟨[23], 267, true⟩], [⟨[], 269, true⟩, ⟨[], 268, false⟩], [⟨[15], 265, false⟩],
    [⟨[40, 166, 143], 271, false⟩, ⟨[], 263, false⟩], [⟨[], 243, true⟩],
    [⟨[14, 0, 105], 273, false⟩, ⟨[], 261, false⟩], [⟨[35], 241, false⟩], [⟨[], 250, true⟩],
    [⟨[41], 50, false⟩], [⟨[14], 277, true⟩, ⟨[], 247, false⟩], [⟨[15], 246, false⟩],
    [⟨[40], 279, true⟩, ⟨[], 272, false⟩], [⟨[], 260, true⟩],
    [⟨[41, 35], 281, false⟩, ⟨[1, 15], 274, false⟩], [⟨[], 282, true⟩],
    [⟨[14], 283, true⟩, ⟨[14], 280, false⟩], [⟨[14, 41], 283, false⟩, ⟨[], 278, false⟩],
    [⟨[23], 284, true⟩, ⟨[], 270, false⟩], [⟨[], 286, true⟩], [⟨[], 287, true⟩, ⟨[], 285, false⟩],
    [⟨[], 281, false⟩, ⟨[], 287, false⟩], [⟨[], 279, false⟩, ⟨[15], 287, true⟩, ⟨[], 284, false⟩],
    [⟨[], 277, false⟩, ⟨[41], 283, true⟩, ⟨[], 288, false⟩],
    [⟨[], 276, false⟩, ⟨[], 283, false⟩, ⟨[15], 287, true⟩], [⟨[], 275, false⟩, ⟨[35], 289, true⟩],
    [⟨[], 273, false⟩, ⟨[], 289, false⟩, ⟨[0], 283, false⟩], [⟨[], 271, false⟩, ⟨[15], 287, true⟩],
    [⟨[], 192, false⟩, ⟨[], 284, false⟩], [⟨[], 266, false⟩, ⟨[153], 269, true⟩],
    [⟨[], 264, false⟩, ⟨[], 295, false⟩], [⟨[], 262, false⟩, ⟨[], 295, false⟩],
    [⟨[], 259, false⟩, ⟨[], 287, false⟩], [⟨[], 257, false⟩, ⟨[], 287, false⟩],
    [⟨[], 256, false⟩, ⟨[], 287, false⟩], [⟨[], 233, false⟩, ⟨[], 287, false⟩],
    [⟨[], 249, false⟩, ⟨[15], 287, true⟩], [⟨[], 248, false⟩, ⟨[15], 287, true⟩],
    [⟨[], 235, false⟩, ⟨[], 287, false⟩], [⟨[], 242, false⟩, ⟨[], 283, false⟩],
    [⟨[], 144, false⟩, ⟨[], 240, false⟩], [⟨[], 238, false⟩, ⟨[], 289, false⟩],
    [⟨[], 141, false⟩, ⟨[], 293, false⟩], [⟨[], 140, false⟩, ⟨[], 307, false⟩],
    [⟨[], 234, false⟩, ⟨[], 287, false⟩], [⟨[], 215, false⟩, ⟨[], 287, false⟩],
    [⟨[], 230, false⟩, ⟨[], 313, false⟩], [⟨[], 226, false⟩, ⟨[], 211, false⟩],
    [⟨[], 224, false⟩, ⟨[], 211, false⟩], [⟨[], 217, false⟩, ⟨[], 314, false⟩],
    [⟨[], 129, false⟩, ⟨[], 314, false⟩], [⟨[], 214, false⟩, ⟨[], 287, false⟩],
    [⟨[], 126, false⟩, ⟨[], 298, false⟩]]⟩

theorem sample2e5e1768Deriv_check : sample2e5e1768Deriv.check sample2e5e1768Edge = true := by
    decide +kernel

theorem sample2e5e1768TargetDeriv_check : (Derivation.ofRels free2).check free2 = true := by
  decide +kernel

/-- A Tietze isomorphism from `sample2e5e1768Edge` to `free2`. -/
def sample2e5e1768Tietze : Tietze :=
  ⟨[
    [0], [], [], [], [], [], [], [], [], [], [], [2], [], [0], [], [], [], [0], [], [], [], [], [],
    [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [0], [0], [], [],
    [], [], [], [0], [], [], [0], [0], [], [], [], [], [], [0], [], [], [0], [0], [], [], [], [],
    [], [0], [], [2], [], [], [], [], [3], [], [], [2], [], [], [2], [2], [], [], [2], [2], [], [],
    [2], [2], [], [], [], [2], [], [], [2], [], [], [2], [2]],
  [
    [0], [22]],
  [
    [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [],
    [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [],
    [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [],
    [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [], [],
    [], [], [], [], [], [], [], [], [], [], [], [], [], []],
  [],
  [
    [], [⟨[], 184, true⟩], [⟨[], 89, true⟩], [⟨[], 86, true⟩], [⟨[], 90, true⟩], [⟨[], 87, true⟩],
    [⟨[], 124, true⟩], [⟨[], 287, true⟩], [⟨[], 127, true⟩], [⟨[], 157, true⟩], [⟨[], 93, true⟩],
    [], [⟨[], 94, true⟩], [⟨[], 211, true⟩], [⟨[], 95, true⟩], [⟨[], 313, true⟩],
    [⟨[], 138, true⟩], [⟨[], 289, true⟩], [⟨[], 142, true⟩], [⟨[], 154, true⟩], [⟨[], 283, true⟩],
    [⟨[], 306, true⟩], [⟨[], 303, true⟩], [⟨[], 165, true⟩], [⟨[], 100, true⟩], [⟨[], 85, true⟩],
    [⟨[], 153, true⟩], [⟨[], 156, true⟩], [⟨[], 150, true⟩], [⟨[], 151, true⟩], [⟨[], 92, true⟩],
    [⟨[], 97, true⟩], [⟨[], 101, true⟩], [⟨[], 314, true⟩], [⟨[], 164, true⟩], [⟨[], 317, true⟩],
    [⟨[], 161, true⟩], [⟨[], 318, true⟩], [⟨[], 162, true⟩], [⟨[], 99, true⟩], [⟨[], 102, true⟩],
    [⟨[], 84, true⟩], [⟨[], 309, true⟩], [⟨[], 316, true⟩], [⟨[], 319, true⟩], [⟨[], 91, true⟩],
    [⟨[], 172, true⟩], [⟨[], 173, true⟩], [⟨[], 96, true⟩], [⟨[], 228, true⟩], [⟨[], 103, true⟩],
    [⟨[], 307, true⟩], [⟨[], 294, true⟩], [⟨[], 315, true⟩], [⟨[], 312, true⟩], [⟨[], 176, true⟩],
    [⟨[], 177, true⟩], [⟨[], 311, true⟩], [⟨[], 98, true⟩], [⟨[], 229, true⟩], [⟨[], 104, true⟩],
    [⟨[], 293, true⟩], [⟨[], 240, true⟩], [⟨[], 210, true⟩], [⟨[], 183, true⟩], [⟨[], 88, true⟩],
    [⟨[], 180, true⟩], [⟨[], 181, true⟩], [⟨[], 310, true⟩], [⟨[], 308, true⟩], [⟨[], 305, true⟩],
    [⟨[], 295, true⟩], [⟨[], 302, true⟩], [⟨[], 105, true⟩], [⟨[], 187, true⟩], [⟨[], 292, true⟩],
    [⟨[], 269, true⟩], [⟨[], 106, true⟩], [⟨[], 304, true⟩], [⟨[], 299, true⟩], [⟨[], 301, true⟩],
    [⟨[], 107, true⟩], [⟨[], 284, true⟩], [⟨[], 290, true⟩], [⟨[], 194, true⟩], [⟨[], 195, true⟩],
    [⟨[], 296, true⟩], [⟨[], 298, true⟩], [⟨[], 300, true⟩], [⟨[], 108, true⟩], [⟨[], 219, true⟩],
    [⟨[], 320, true⟩], [⟨[], 198, true⟩], [⟨[], 199, true⟩], [⟨[], 200, true⟩], [⟨[], 288, true⟩],
    [⟨[], 208, true⟩], [⟨[], 109, true⟩], [⟨[], 221, true⟩], [⟨[], 204, true⟩], [⟨[], 205, true⟩],
    [⟨[], 291, true⟩], [⟨[], 297, true⟩]],
  [
    [], []]⟩

theorem sample2e5e1768Tietze_check :
    sample2e5e1768Tietze.check sample2e5e1768Edge free2 sample2e5e1768Deriv (Derivation.ofRels
      free2) = true := by
  decide +kernel

/-- The space of `sample2e5e1768Code` is path-connected. -/
theorem sample2e5e1768_pathConnectedSpace : PathConnectedSpace sample2e5e1768Code.Space :=
  pathConnectedSpace sample2e5e1768Tree sample2e5e1768Tree_check

/-- The fundamental group of `sample2e5e1768Code` is presented by `free2`. -/
noncomputable def sample2e5e1768Pi1 :
    FundamentalGroup sample2e5e1768Code.Space (sample2e5e1768Tree.rootPoint
      sample2e5e1768Tree_check) ≃* free2.Group :=
  (fundamentalGroupMulEquiv sample2e5e1768Tree sample2e5e1768Tree_check).trans <|
    (Pres.congrMulEquiv sample2e5e1768Edge_eq).trans <|
      Tietze.mulEquiv sample2e5e1768Deriv_check sample2e5e1768TargetDeriv_check
        sample2e5e1768Tietze_check

/-- The four fundamental-group coordinates of `sample2e5e1768Code`. -/
theorem sample2e5e1768_pi1Values : (⟨false, false, false,
    true⟩ : Pi1Values).Agrees sample2e5e1768Code.Space :=
  haveI := sample2e5e1768_pathConnectedSpace
  Pi1Values.agrees_of_mulEquiv sample2e5e1768Pi1 _
    (iff_of_false (not_subsingleton_of_infinite free2_infinite) Bool.false_ne_true)
    (iff_of_false (not_comm_of_ne free2_not_commute) Bool.false_ne_true)
    (iff_of_false (not_finite_of_infinite free2_infinite) Bool.false_ne_true)
    (iff_of_true (free2_torsionFree) rfl)

/-- An aspherical finite T₀ model for a free group of rank two has Euler number minus one. -/
theorem eulerNumber_eq_neg_one_of_aspherical_of_free2
    {X : Type} [TopologicalSpace X] [Finite X] [T0Space X] [PathConnectedSpace X]
    [AsphericalSpace X] (x : X) (e : FundamentalGroup X x ≃* free2.Group) :
    FiniteT0.eulerNumber X = -1 := by
  open HigmanAspherical in
  have h := eulerNumber_eq_of_aspherical_of_fundamentalGroupMulEquiv
    (regularUniversalCoverOfFiniteT0 x) (regularUniversalCoverOfFiniteT0
      (wedgeTree.rootPoint wedgeTree_check)) (e.trans wedgePi1.symm)
  rw [Code.eulerNumber_space] at h
  exact h.trans (by decide +kernel)

/-- The Euler number of the 27-point candidate differs from that of the wedge of two
circles with the same fundamental group. -/
theorem sample2e5e1768_not_aspherical : ¬ AsphericalSpace sample2e5e1768Code.Space := by
  intro h
  let _ := h
  let _ := sample2e5e1768_pathConnectedSpace
  have he := eulerNumber_eq_neg_one_of_aspherical_of_free2 _ sample2e5e1768Pi1
  rw [Code.eulerNumber_space] at he
  exact (by decide +kernel : sample2e5e1768Code.euler ≠ -1) he

assert_standard_axioms sample2e5e1768_pi1Values
assert_standard_axioms sample2e5e1768_not_aspherical

end TopologyByExample.FinitePoset.Pi1Cert.Examples
