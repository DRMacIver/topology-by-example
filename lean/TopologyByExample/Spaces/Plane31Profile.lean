/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.TinyBundle003
public import TopologyByExample.Slices.FiniteT0.BundlePart11

/-!
# Cardinal invariants of the face space of the six-vertex projective plane

The six vertices are the closed points, and the ten triangles are the least
dense set. The fifteen edges form a largest antichain, as witnessed by a
chain partition with one edge in each chain.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

namespace TopologyByExample.FinitePoset.HomologyCert.Examples

open Cardinals.Unfloored

/-- Six vertices, fifteen edges and ten triangles. -/
public theorem projectivePlane_fintypeCard : Fintype.card ProjectivePlane.code.Space = 31 :=
  Code.card_space

/-- The cardinality of the face space as a cardinal number. -/
public theorem projectivePlane_size : Cardinal.mk ProjectivePlane.code.Space = 31 := by
  rw [Cardinal.mk_fintype, projectivePlane_fintypeCard]
  norm_num

private def planeTable : Table (Fin 31) ProjectivePlane.code.Space where
  point := (Code.equivFin (c := ProjectivePlane.code)).symm
  rel i j := (ProjectivePlane.code.row i).testBit j
  spec i j := Topology.IsUpperSet.specializes_iff_le (a := ⟨i, i.isLt⟩)
    (b := (⟨j, j.isLt⟩ : ProjectivePlane.code.Space))

private def vertex (i : Fin 6) : Fin 31 := ⟨i, by omega⟩

private def edge (i : Fin 15) : Fin 31 := ⟨6 + i.val, by omega⟩

private def triangle (i : Fin 10) : Fin 31 := ⟨21 + i.val, by omega⟩

-- Chain j contains edge 6 + j. Match vertices and triangles to incident
-- edges, using a different edge for each face of a given dimension.
private def chain (i : Fin 31) : Fin 15 :=
  if h : i.val < 6 then ![0, 2, 1, 3, 6, 10] ⟨i.val, h⟩
  else if h' : i.val < 21 then ⟨i.val - 6, by omega⟩
  else ![0, 3, 1, 4, 5, 2, 10, 12, 6, 7] ⟨i.val - 21, by omega⟩

/-- Size, weight, density, Lindelöf degree, spread and extent of the face space. -/
public theorem projectivePlane_finiteProfile :
    Cardinals.Unfloored.Profile ProjectivePlane.code.Space 31 31 10 6 15 6 :=
  planeTable.profile_t0 triangle vertex edge chain (by decide +kernel)

/-- The rational acyclicity certificate includes path connectedness. -/
public theorem projectivePlane_pathConnectedSpace : PathConnectedSpace ProjectivePlane.code.Space :=
  projectivePlane_rationallyAcyclic.pathConnected

/-- The face space is nonempty. -/
public theorem projectivePlane_nonempty : Nonempty ProjectivePlane.code.Space :=
  projectivePlane_pathConnectedSpace.nonempty

/-- The integral first homology of the face space is nontrivial. -/
public theorem projectivePlane_not_trivialFirstHomology :
    ¬TrivialFirstHomologySpace ProjectivePlane.code.Space :=
  fun h ↦ projectivePlane_not_subsingleton_H₁ h.out

end TopologyByExample.FinitePoset.HomologyCert.Examples
