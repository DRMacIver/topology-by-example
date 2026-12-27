/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FiniteLevelsFiniteDim
public import TopologyByExample.Spaces.FiniteLevelsSize

/-!
# Order two for singletons and pairs

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function

namespace TopologyByExample.FiniteLevels

namespace Point

variable {D : Type}

/-- At each singleton use one member of the given cover. Add uncovered
isolated points one at a time to their chosen members. -/
theorem dim_pair : DimAtMostOneSpace (Point D 1 2) := by
  classical
  constructor
  intro m U ho hc
  choose i hi using fun x : Point D 1 2 ↦ mem_iUnion.mp
    (show x ∈ ⋃ j, U j by rw [hc]; trivial)
  let v (d : D) : Point D 1 2 := ⟨{d}, by simp, by simp⟩
  let V (j : Fin m) := U j ∩ ⋃ d : {d // i (v d) = j}, star {d.val}
  let A := (⋃ j, V j)ᶜ
  have ht (x : Point D 1 2) (hx : x ∈ A) : x.val.card = 2 := by
    have hl := x.lower
    have hu := x.upper
    by_contra he
    obtain ⟨d, hd⟩ := Finset.card_eq_one.mp (show x.val.card = 1 by omega)
    have hxd : x = v d := Point.ext hd
    apply hx
    exact mem_iUnion.mpr ⟨i x, hi x, mem_iUnion.mpr
      ⟨⟨d, by rw [hxd]⟩, Finset.singleton_subset_iff.mpr (by simp [hd])⟩⟩
  let W (j : Fin m) := V j ∪ {x ∈ A | i x = j}
  refine ⟨W, fun j ↦ ?_, fun j ↦ ?_, eq_univ_of_forall ?_, fun x ↦ ?_⟩
  · apply ((ho j).inter (isOpen_iUnion fun d ↦ (clopen _).isOpen)).union
    rw [isOpen_iff_forall_mem_open]
    exact fun x hx ↦ ⟨_, singleton_subset_iff.mpr hx, top_open x (ht x hx.1), mem_singleton _⟩
  · rintro x (hx | ⟨_, rfl⟩)
    · exact hx.1
    exact hi x
  · intro x
    by_cases h : x ∈ A
    · exact mem_iUnion.mpr ⟨i x, .inr ⟨h, rfl⟩⟩
    obtain ⟨j, hj⟩ := mem_iUnion.mp (not_not.mp h)
    exact mem_iUnion.mpr ⟨j, .inl hj⟩
  by_cases h : x ∈ A
  · have hs : {j | x ∈ W j} ⊆ {i x} := by
      rintro j (hj | ⟨_, he⟩)
      · exact (h (mem_iUnion.mpr ⟨j, hj⟩)).elim
      exact he.symm
    exact (ncard_le_ncard hs).trans (by simp)
  have hs : {j | x ∈ W j} ⊆ (fun d ↦ i (v d)) '' (↑x.val : Set D) := by
    rintro j (hj | ⟨hx, _⟩)
    · obtain ⟨d, hd⟩ := mem_iUnion.mp hj.2
      exact ⟨_, Finset.singleton_subset_iff.mp hd, d.property⟩
    exact (h hx).elim
  exact (ncard_le_ncard hs).trans (by
    apply (ncard_image_le x.val.finite_toSet).trans
    rw [ncard_coe_finset]
    exact x.upper)

end Point

end TopologyByExample.FiniteLevels
