/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.TinyBundle003
public import TopologyByExample.Slices.FiniteT0.HomologyCertificatesPart03

/-!
# Finite cardinal invariants of the acyclic Higman order

The 25 minimal points are exactly the closed points. The 8 maximal points
form the least dense set. The labels 25 through 61 form an antichain, and
a partition into chains each meeting this antichain proves that its size
is the spread.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

namespace TopologyByExample.FinitePoset.Pi1Cert.Examples

open Cardinals.Unfloored

/-- The labels of the Higman order run from 0 through 83. -/
public theorem acyclic84_fintypeCard : Fintype.card acyclic84Code.Space = 84 :=
  Code.card_space

/-- The cardinality of the Higman order as a cardinal number. -/
public theorem acyclic84_size : Cardinal.mk acyclic84Code.Space = 84 := by
  rw [Cardinal.mk_fintype, acyclic84_fintypeCard]
  norm_num

private def higmanTable : Table (Fin 84) acyclic84Code.Space where
  point := (Code.equivFin (c := acyclic84Code)).symm
  rel i j := (acyclic84Code.row i).testBit j
  spec i j := Topology.IsUpperSet.specializes_iff_le (a := ⟨i, i.isLt⟩)
    (b := (⟨j, j.isLt⟩ : acyclic84Code.Space))

private def maxima : Fin 8 → Fin 84 := ![73, 74, 75, 76, 77, 81, 82, 83]

private def minima (i : Fin 25) : Fin 84 := ⟨i, by omega⟩

private def middle (i : Fin 37) : Fin 84 := ⟨25 + i.val, by omega⟩

-- Chain j contains the middle point 25 + j. The other labels below and above
-- the antichain are assigned to chains by the first and last rows.
private def chain (i : Fin 84) : Fin 37 :=
  if h : i.val < 25 then
    ![12, 14, 1, 16, 13, 17, 20, 21, 3, 15, 18, 8, 9, 7, 5, 6, 2, 4, 24, 25, 29, 31, 28, 23, 0]
      ⟨i.val, h⟩
  else if h' : i.val < 62 then ⟨i.val - 25, by omega⟩
  else
    ![30, 27, 26, 32, 25, 23, 34, 28, 24, 36, 35, 32, 30, 0, 4, 1, 33, 29, 31, 10, 2, 3]
      ⟨i.val - 62, by omega⟩

/-- Size, weight, density, Lindelöf degree, spread and extent of the Higman order. -/
public theorem acyclic84_finiteProfile :
    Cardinals.Unfloored.Profile acyclic84Code.Space 84 84 8 25 37 25 :=
  higmanTable.profile_t0 maxima minima middle chain (by decide +kernel)

end TopologyByExample.FinitePoset.Pi1Cert.Examples
