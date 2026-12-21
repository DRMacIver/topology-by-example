/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MarkedSize
public import TopologyByExample.Spaces.SheetProfile
import TopologyByExample.Cardinals.HigmanProfile

/-!
# Unfloored cardinal functions of the marked Higman order

The opposite four-block order has 17 maximal and 32 minimal elements.
The labels from 32 to 103 form an antichain meeting every chain in a
partition. Repeating the points preserves the spread, while making every
inseparability class nontrivial reduces the extent to zero.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Cardinal

namespace TopologyByExample.Cardinals.Unfloored.Examples

open FinitePoset FinitePoset.HigmanAspherical

private def hopTable : Table (Fin 161) hopCode.Space where
  point := (Code.equivFin (c := hopCode)).symm
  rel i j := (hopCode.row i).testBit j
  spec i j := Topology.IsUpperSet.specializes_iff_le (a := ⟨i, i.isLt⟩)
    (b := (⟨j, j.isLt⟩ : hopCode.Space))

private def maxima : Fin 17 → Fin 161 :=
  ![129, 130, 131, 134, 135, 136, 139, 140, 141, 144, 145, 146, 156, 157, 158, 159, 160]

private def minima (i : Fin 32) : Fin 161 := ⟨i, by omega⟩

private def middle (i : Fin 72) : Fin 161 := ⟨32 + i.val, by omega⟩

-- Chain j contains the middle point 32 + j. The first 32 chains also
-- contain j itself. The table assigns the remaining points to chains.
private def chain (i : Fin 161) : Fin 72 :=
  if h : i.val < 32 then ⟨i, by omega⟩
  else if h' : i.val < 104 then ⟨i.val - 32, by omega⟩
  else
    ![0, 2, 34, 39, 40, 41, 42, 43, 10, 13, 14, 15, 52, 53, 18, 21, 22, 23, 25, 26, 27,
      28, 29, 30, 8, 36, 37, 38, 9, 16, 46, 47, 44, 17, 24, 56, 57, 54, 31, 6, 62, 63,
      64, 1, 3, 7, 11, 12, 19, 20, 4, 5, 35, 45, 55, 32, 33] ⟨i.val - 104, by omega⟩

private theorem hop_profile : Profile hopCode.Space 161 161 17 32 72 32 :=
  hopTable.profile_t0 maxima minima middle chain (by decide +kernel)

/-- Marking the 161 points preserves weight, density, Lindelöf degree and spread. -/
public theorem markedHigman : Profile MarkedHigman.Space 13202 161 17 32 72 0 := by
  have := MarkedHigman.finite
  refine profile_of_inducing MarkedHigman.inducing (fun y ↦ ⟨MarkedHigman.pick y, rfl⟩)
    hop_profile (by simpa using MarkedHigman.size) ?_
  rw [extent_eq_mk_closed, Nat.cast_zero, mk_eq_zero_iff]
  exact ⟨fun x ↦ MarkedHigman.not_hasClosedPoint ⟨x.val, x.property⟩⟩

end TopologyByExample.Cardinals.Unfloored.Examples
