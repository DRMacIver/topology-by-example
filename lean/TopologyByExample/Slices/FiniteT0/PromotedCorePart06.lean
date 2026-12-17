/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.BundlePart09
public import TopologyByExample.Slices.FiniteT0.BundlePart12
public import TopologyByExample.Slices.FiniteT0.PromotedCorePart06a
public import TopologyByExample.Slices.FiniteT0.PromotedCorePart06b
public import TopologyByExample.Slices.FiniteT0.Witnesses.Batch17
import Mathlib.Tactic.TypeStar

/-!
# `TopologyByExample.Slices.FiniteT0.PromotedCorePart06`

Reduced point/circle component witnesses and re-exports of `PromotedCorePart06a`/`06b`.

This file was refactored by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.ReducedPointComponents

open MapSearch

/-- Clopen components of `Witnesses.w083` and their dismantlings. -/
def row1739589632Pieces : List Piece :=
  [⟨23, [(0, 4), (1, 4), (2, 4)], 16, pointCode, [4], pointData⟩,
   ⟨8, [], 8, pointCode, [3], pointData⟩]

theorem row1739589632_partition : Witnesses.w083.piecesOK Witnesses.w083Ups
    row1739589632Pieces = true := by decide +kernel

theorem row1739589632 : Witnesses.w083.RealisesWord32 1739589632 :=
  Witnesses.w083.realisesWord32_of_realisesWord Witnesses.w083_realises
    (by decide +kernel) (by decide +kernel)
    (Code.agrees_of_piecesOK row1739589632_partition) (by decide +kernel)

/-- Clopen components of `Witnesses.w084` and their dismantlings. -/
def row1739589760Pieces : List Piece :=
  [⟨55, [(0, 4), (1, 5), (2, 5), (4, 5)], 32, pointCode, [5], pointData⟩,
   ⟨8, [], 8, pointCode, [3], pointData⟩]

theorem row1739589760_partition : Witnesses.w084.piecesOK Witnesses.w084Ups
    row1739589760Pieces = true := by decide +kernel

theorem row1739589760 : Witnesses.w084.RealisesWord32 1739589760 :=
  Witnesses.w084.realisesWord32_of_realisesWord Witnesses.w084_realises
    (by decide +kernel) (by decide +kernel)
    (Code.agrees_of_piecesOK row1739589760_partition) (by decide +kernel)

/-- Clopen components of `Witnesses.w085` and their dismantlings. -/
def row1739589824Pieces : List Piece :=
  [⟨119, [(1, 5), (2, 6), (4, 0), (0, 5), (5, 6)], 64, pointCode, [6], pointData⟩,
   ⟨8, [], 8, pointCode, [3], pointData⟩]

theorem row1739589824_partition : Witnesses.w085.piecesOK Witnesses.w085Ups
    row1739589824Pieces = true := by decide +kernel

theorem row1739589824 : Witnesses.w085.RealisesWord32 1739589824 :=
  Witnesses.w085.realisesWord32_of_realisesWord Witnesses.w085_realises
    (by decide +kernel) (by decide +kernel)
    (Code.agrees_of_piecesOK row1739589824_partition) (by decide +kernel)

/-- Clopen components of `Witnesses.w092` and their dismantlings. -/
def row1739592448Pieces : List Piece :=
  [⟨29, [(2, 0), (3, 0), (0, 4)], 16, pointCode, [4], pointData⟩,
   ⟨34, [(1, 5)], 32, pointCode, [5], pointData⟩]

theorem row1739592448_partition : Witnesses.w092.piecesOK Witnesses.w092Ups
    row1739592448Pieces = true := by decide +kernel

theorem row1739592448 : Witnesses.w092.RealisesWord32 1739592448 :=
  Witnesses.w092.realisesWord32_of_realisesWord Witnesses.w092_realises
    (by decide +kernel) (by decide +kernel)
    (Code.agrees_of_piecesOK row1739592448_partition) (by decide +kernel)

/-- Clopen components of `Witnesses.w098` and their dismantlings. -/
def row1739592960Pieces : List Piece :=
  [⟨253, [(2, 0), (3, 0), (4, 0), (5, 0), (6, 0), (0, 7)], 128, pointCode, [7], pointData⟩,
   ⟨2, [], 2, pointCode, [1], pointData⟩]

theorem row1739592960_partition : Witnesses.w098.piecesOK Witnesses.w098Ups
    row1739592960Pieces = true := by decide +kernel

theorem row1739592960 : Witnesses.w098.RealisesWord32 1739592960 :=
  Witnesses.w098.realisesWord32_of_realisesWord Witnesses.w098_realises
    (by decide +kernel) (by decide +kernel)
    (Code.agrees_of_piecesOK row1739592960_partition) (by decide +kernel)

/-- Clopen components of `Witnesses.w100` and their dismantlings. -/
def row1739593152Pieces : List Piece :=
  [⟨509, [(2, 0), (3, 0), (4, 0), (5, 0), (6, 0), (7, 0), (0, 8)], 256, pointCode, [8], pointData⟩,
   ⟨2, [], 2, pointCode, [1], pointData⟩]

theorem row1739593152_partition : Witnesses.w100.piecesOK Witnesses.w100Ups
    row1739593152Pieces = true := by decide +kernel

theorem row1739593152 : Witnesses.w100.RealisesWord32 1739593152 :=
  Witnesses.w100.realisesWord32_of_realisesWord Witnesses.w100_realises
    (by decide +kernel) (by decide +kernel)
    (Code.agrees_of_piecesOK row1739593152_partition) (by decide +kernel)

/-- Clopen components of `Witnesses.w105` and their dismantlings. -/
def row1739593728Pieces : List Piece :=
  [⟨35, [(0, 5), (1, 5)], 32, pointCode, [5], pointData⟩,
   ⟨4, [], 4, pointCode, [2], pointData⟩,
   ⟨8, [], 8, pointCode, [3], pointData⟩,
   ⟨16, [], 16, pointCode, [4], pointData⟩]

theorem row1739593728_partition : Witnesses.w105.piecesOK Witnesses.w105Ups
    row1739593728Pieces = true := by decide +kernel

theorem row1739593728 : Witnesses.w105.RealisesWord32 1739593728 :=
  Witnesses.w105.realisesWord32_of_realisesWord Witnesses.w105_realises
    (by decide +kernel) (by decide +kernel)
    (Code.agrees_of_piecesOK row1739593728_partition) (by decide +kernel)

/-- Clopen components of `Witnesses.w106` and their dismantlings. -/
def row1739593856Pieces : List Piece :=
  [⟨11, [(0, 3), (1, 3)], 8, pointCode, [3], pointData⟩,
   ⟨4, [], 4, pointCode, [2], pointData⟩]

theorem row1739593856_partition : Witnesses.w106.piecesOK Witnesses.w106Ups
    row1739593856Pieces = true := by decide +kernel

theorem row1739593856 : Witnesses.w106.RealisesWord32 1739593856 :=
  Witnesses.w106.realisesWord32_of_realisesWord Witnesses.w106_realises
    (by decide +kernel) (by decide +kernel)
    (Code.agrees_of_piecesOK row1739593856_partition) (by decide +kernel)

/-- Clopen components of `Witnesses.w111` and their dismantlings. -/
def row1739594496Pieces : List Piece :=
  [⟨49, [(0, 4), (4, 5)], 32, pointCode, [5], pointData⟩,
   ⟨2, [], 2, pointCode, [1], pointData⟩,
   ⟨4, [], 4, pointCode, [2], pointData⟩,
   ⟨8, [], 8, pointCode, [3], pointData⟩]

theorem row1739594496_partition : Witnesses.w111.piecesOK Witnesses.w111Ups
    row1739594496Pieces = true := by decide +kernel

theorem row1739594496 : Witnesses.w111.RealisesWord32 1739594496 :=
  Witnesses.w111.realisesWord32_of_realisesWord Witnesses.w111_realises
    (by decide +kernel) (by decide +kernel)
    (Code.agrees_of_piecesOK row1739594496_partition) (by decide +kernel)

/-- Clopen components of `Witnesses.w112` and their dismantlings. -/
def row1739594512Pieces : List Piece :=
  [⟨17, [(0, 4)], 16, pointCode, [4], pointData⟩,
   ⟨2, [], 2, pointCode, [1], pointData⟩,
   ⟨4, [], 4, pointCode, [2], pointData⟩,
   ⟨8, [], 8, pointCode, [3], pointData⟩]

theorem row1739594512_partition : Witnesses.w112.piecesOK Witnesses.w112Ups
    row1739594512Pieces = true := by decide +kernel

theorem row1739594512 : Witnesses.w112.RealisesWord32 1739594512 :=
  Witnesses.w112.realisesWord32_of_realisesWord Witnesses.w112_realises
    (by decide +kernel) (by decide +kernel)
    (Code.agrees_of_piecesOK row1739594512_partition) (by decide +kernel)

/-- Clopen components of `Witnesses.w142` and their dismantlings. -/
def row2147038592Pieces : List Piece :=
  [⟨63, [(1, 0), (2, 0), (3, 0), (4, 0), (0, 5)], 32, pointCode, [5], pointData⟩]

theorem row2147038592_partition : Witnesses.w142.piecesOK Witnesses.w142Ups
    row2147038592Pieces = true := by decide +kernel

theorem row2147038592 : Witnesses.w142.RealisesWord32 2147038592 :=
  Witnesses.w142.realisesWord32_of_realisesWord Witnesses.w142_realises
    (by decide +kernel) (by decide +kernel)
    (Code.agrees_of_piecesOK row2147038592_partition) (by decide +kernel)

/-- Clopen components of `Witnesses.w148` and their dismantlings. -/
def row2147072448Pieces : List Piece :=
  [⟨31, [(1, 0), (2, 0), (0, 3), (3, 4)], 16, pointCode, [4], pointData⟩]

theorem row2147072448_partition : Witnesses.w148.piecesOK Witnesses.w148Ups
    row2147072448Pieces = true := by decide +kernel

theorem row2147072448 : Witnesses.w148.RealisesWord32 2147072448 :=
  Witnesses.w148.realisesWord32_of_realisesWord Witnesses.w148_realises
    (by decide +kernel) (by decide +kernel)
    (Code.agrees_of_piecesOK row2147072448_partition) (by decide +kernel)

/-- Clopen components of `Witnesses.w152` and their dismantlings. -/
def row2147399808Pieces : List Piece :=
  [⟨7, [(0, 2), (1, 2)], 4, pointCode, [2], pointData⟩]

theorem row2147399808_partition : Witnesses.w152.piecesOK Witnesses.w152Ups
    row2147399808Pieces = true := by decide +kernel

theorem row2147399808 : Witnesses.w152.RealisesWord32 2147399808 :=
  Witnesses.w152.realisesWord32_of_realisesWord Witnesses.w152_realises
    (by decide +kernel) (by decide +kernel)
    (Code.agrees_of_piecesOK row2147399808_partition) (by decide +kernel)

end TopologyByExample.FinitePoset.ReducedPointComponents
namespace TopologyByExample.FinitePoset.ReducedCircleComponents

open MapSearch Pi1Cert.Examples HomologyCert.Examples

/-- The witness `reduced 2777691328`, with 7 points. -/
def w046 : Code := ⟨[1, 2, 5, 11, 18, 50, 83], by decide +kernel⟩

/-- The up masks of the points of `w046`. -/
def w046Ups : List ℕ := [77, 122, 4, 8, 112, 32, 64]

/-- A dismantling of `w046` onto its core. -/
def w046Steps : List (ℕ × ℕ) := [(2, 0), (4, 1), (5, 1)]

theorem w046_ups : w046.upsOK w046Ups = true :=
  Code.upsOK_of_transposeOK (by decide +kernel)

theorem w046_dismantle : w046.checkDismantle w046Ups (2 ^ w046.n - 1) w046Steps
    75 = true := by
  decide +kernel

/-- A monotone self-map of `w046` without fixed points. -/
def w046Free : List ℕ := [1, 0, 1, 6, 0, 0, 3]

/-- The search problem `w046Aut`. -/
def w046Aut : Problem where
  n := 7
  downs := 366760702329089
  ups := 282604569967949
  edges := [(0, 2), (0, 3), (1, 3), (1, 4), (4, 5), (0, 6), (4, 6)]
  strict := true
  accepted := [[0, 1, 2, 3, 4, 5, 6]]
  fuel := 64

theorem w046_autMatches : w046Aut.Matches w046 = true := by decide +kernel

/-- The search tree for the automorphisms of `w046`. -/
def w046AutTokens : List ℕ := [1, 0]

theorem w046_autRun : w046Aut.run w046Aut.degreeState w046AutTokens = true :=
  by decide +kernel

theorem w046_hspace : ¬AdmitsHSpaceStructure w046.Space :=
  Code.not_admitsHSpaceStructure_of_check w046_ups w046_dismantle (by decide +kernel)
    (by decide +kernel)

theorem w046_fpp : ¬FixedPointProperty w046.Space :=
  Code.not_fpp_of_not_orderFixedPointProperty
    (Code.not_orderFixedPointProperty_of_columns (g := w046Free)
      (by decide +kernel) (by decide +kernel) (by decide +kernel))

theorem w046_rigid : RigidSpace w046.Space :=
  Code.rigidSpace_of_orderRigid
    (MapSearch.Code.orderRigid_of_run w046_autMatches w046_autRun rfl (by decide +kernel))

theorem w046_abel : AbelianHomeomorphismGroup w046.Space :=
  Code.abelian_of_orderAutomorphismsCommute
    (MapSearch.Code.orderAutomorphismsCommute_of_run w046_autMatches w046_autRun
      rfl (by decide +kernel))

theorem w046_hfpp : HomeomorphismFixedPointProperty w046.Space :=
  Code.hfpp_of_orderAutomorphismFixedPointProperty
    (MapSearch.Code.orderAutomorphismFixedPointProperty_of_run_accepted
      w046_autMatches w046_autRun rfl (by decide +kernel))

/-- The witness `reduced 2777691328` realises the row `5256384`. -/
theorem w046_realises : w046.RealisesWord 5256384 :=
  w046.realisesWord_of 5256384 (by decide +kernel)
    (Code.iff_bit_of_true w046_rigid rfl)
    (Code.iff_bit_of_true w046_abel rfl)
    (Code.iff_bit_of_false w046_fpp rfl)
    (Code.iff_bit_of_true w046_hfpp rfl)
    (Code.iff_bit_of_false w046_hspace rfl)
    (by decide +kernel)

/-- Clopen components of `w046` and their dismantlings. -/
def row2777691328Pieces : List Piece :=
  [⟨127, [(2, 0), (4, 1), (5, 1)], 75, circle4Code, [0, 1, 3, 6], circleData⟩]

theorem row2777691328_partition : w046.piecesOK w046Ups
    row2777691328Pieces = true :=
  Code.piecesOK_of_packed w046_ups (by decide +kernel)

theorem row2777691328 : w046.RealisesWord32 2777691328 :=
  w046.realisesWord32_of_realisesWord w046_realises
    (by decide +kernel) (by decide +kernel)
    (Code.agrees_of_piecesOK row2777691328_partition) (by decide +kernel)

end TopologyByExample.FinitePoset.ReducedCircleComponents
