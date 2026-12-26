/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWConnectedSumDecomposition

/-!
# Three cells for the coordinate spheres in a product

Use one vertex at the pair of south poles and the two complementary open
cells in the coordinate spheres. The all-ones corner of the characteristic
disk for the product maps to the vertex.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Metric Topology

namespace TopologyByExample.CWConnectedSum

open CWComplexes CWManifolds

section

variable (m n : ℕ)

/-- The common vertex of the two axes. -/
@[expose] def poles : axes m n := ⟨(euclSphereSouthPole m, euclSphereSouthPole n), Or.inl rfl⟩

/-- The copy of the first sphere in the axes. -/
@[expose] def firstAxis : C(EuclSphere m, axes m n) :=
  ⟨fun x ↦ ⟨(x, euclSphereSouthPole n), Or.inr rfl⟩,
    (continuous_id.prodMk continuous_const).subtype_mk _⟩

/-- The copy of the second sphere in the axes. -/
@[expose] def secondAxis : C(EuclSphere n, axes m n) :=
  ⟨fun y ↦ ⟨(euclSphereSouthPole m, y), Or.inl rfl⟩,
    (continuous_const.prodMk continuous_id).subtype_mk _⟩

private abbrev axisDim : Option Bool → ℕ
  | none => 0
  | some false => m
  | some true => n

open Classical in
private def axisLabel (z : axes m n) : Option Bool :=
  if z.val.1 = euclSphereSouthPole m then
    if z.val.2 = euclSphereSouthPole n then none else some true
  else some false

private def axisParam : (i : Option Bool) → (Fin (axisDim m n i) → ℝ) → axes m n
  | none => fun _ ↦ poles m n
  | some false => firstAxis m n ∘ (standardCell m).param
  | some true => secondAxis m n ∘ (standardCell n).param

private theorem label_poles : axisLabel m n (poles m n) = none := by
  simp [axisLabel, poles]

end

variable {m n : ℕ} (hm : 0 < m) (hn : 0 < n)

/-- Decompose the axes into a vertex and the two punctured coordinate spheres. -/
def axisCells : Decomposition (axes m n) (Option Bool) := by
  refine ⟨axisDim m n, axisLabel m n, axisParam m n, ?_, ?_, ?_, ?_, ?_⟩
  · rintro (_ | (_ | _))
    · exact continuousOn_const
    · exact (firstAxis m n).continuous.comp_continuousOn (standardCell m).cont
    · exact (secondAxis m n).continuous.comp_continuousOn (standardCell n).cont
  · rintro (_ | (_ | _)) v hv w hw he
    · exact Subsingleton.elim _ _
    · exact (standardCell m).bij.injOn hv hw (congrArg (fun z : axes m n ↦ z.val.1) he)
    · exact (standardCell n).bij.injOn hv hw (congrArg (fun z : axes m n ↦ z.val.2) he)
  · rintro ⟨⟨x, y⟩, h⟩
    change x = euclSphereSouthPole m ∨ y = euclSphereSouthPole n at h
    by_cases hx : x = euclSphereSouthPole m
    · subst x
      by_cases hy : y = euclSphereSouthPole n
      · subst y
        exact ⟨none, 0, mem_ball_self zero_lt_one, rfl⟩
      obtain ⟨v, hv, rfl⟩ := (standardCell n).bij.surjOn hy
      exact ⟨some true, v, hv, rfl⟩
    obtain rfl := h.resolve_left hx
    obtain ⟨v, hv, rfl⟩ := (standardCell m).bij.surjOn hx
    exact ⟨some false, v, hv, rfl⟩
  · rintro (_ | (_ | _)) v hv
    · exact label_poles m n
    · exact ite_eq_right (show (standardCell m).param v ≠ _ from (standardCell m).bij.mapsTo hv)
    · have h : (axisParam m n (some true) v).val.1 = euclSphereSouthPole m := rfl
      rw [axisLabel, ite_eq_left h]
      exact ite_eq_right (show (standardCell n).param v ≠ _ from (standardCell n).bij.mapsTo hv)
  · rintro (_ | (_ | _)) v hv
    · exact (Decomposition.empty_boundary hv).elim
    · have h : axisParam m n (some false) v = poles m n :=
        congrArg (firstAxis m n) ((standardCell m).bdry hv)
      rw [h, label_poles]
      exact hm
    · have h : axisParam m n (some true) v = poles m n :=
        congrArg (secondAxis m n) ((standardCell n).bdry hv)
      rw [h, label_poles]
      exact hn

theorem axisCells_vertex :
    (axisCells hm hn).dim ((axisCells hm hn).label (poles m n)) = 0 := by
  change axisDim m n (axisLabel m n (poles m n)) = 0
  rw [label_poles]

theorem axisCells_bound (i : Option Bool) : (axisCells hm hn).dim i < m + n := by
  rcases i with _ | (_ | _)
  · exact Nat.add_pos_left hm _
  · exact Nat.lt_add_of_pos_right hn
  · exact Nat.lt_add_of_pos_left hm

/-- A point where both coordinates of the product disk are on the boundary. -/
def diskCorner (m n : ℕ) [NeZero m] [NeZero n] : Boundary (m + n) :=
  ⟨(splitDisk m n).symm (fun _ ↦ 1, fun _ ↦ 1), by
    rw [mem_sphere, split_dist m n, IsometryEquiv.apply_symm_apply]
    simp⟩

/-- The all-ones corner maps to the vertex of the axes. -/
theorem ray_diskCorner (m n : ℕ) [NeZero m] [NeZero n] :
    ray (productAttach m n) (diskCorner m n) 1 = (poles m n).val := by
  change productMap m n ((1 : ℝ) • (diskCorner m n).val) = _
  rw [one_smul, productMap]
  have hc : splitDisk m n (diskCorner m n).val = (fun _ ↦ 1, fun _ ↦ 1) :=
    (splitDisk m n).apply_symm_apply _
  rw [hc]
  exact Prod.ext (euclSphereCellMap_eq_southPole_of_mem_sphere (by simp))
    (euclSphereCellMap_eq_southPole_of_mem_sphere (by simp))

end TopologyByExample.CWConnectedSum
