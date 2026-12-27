/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.WeakProductOperators

/-!
# Building an increasing operator from finite selections

At a nonempty set take the union of the families supplied by all
its finite subsets. A finite witness always appears at a single
stage of an increasing union.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.WeakProduct

open Cardinal

variable {Y : Type} {κ : Cardinal.{0}}
variable (N : Set Y → Set (Set Y))

/-- Collect the network pieces from all finite subsets. -/
def collect (A : Set Y) : Set (Set Y) :=
  {P | A.Nonempty ∧ ∃ F ⊆ A, F.Finite ∧ P ∈ N F}

theorem collect_mono : Monotone (collect N) := by
  rintro A B hab P ⟨ha, F, hf, hff, hp⟩
  exact ⟨ha.mono hab, F, hf.trans hab, hff, hp⟩

theorem collect_chains : PreservesChains κ (collect N) := by
  intro μ _ B hb _
  refine le_antisymm ?_ (iUnion_subset fun i ↦ collect_mono N (subset_iUnion B i))
  rintro P ⟨⟨x, hx⟩, F, hf, hff, hp⟩
  obtain ⟨i, hi⟩ := mem_iUnion.mp hx
  obtain ⟨J, hj, hJ⟩ := finite_subset_iUnion hff hf
  let : Nonempty μ.ord.ToType := ⟨i⟩
  obtain ⟨j, h⟩ := (hj.insert i).bddAbove
  exact mem_iUnion.mpr ⟨j, ⟨x, hb (h (mem_insert _ _)) hi⟩, F, hJ.trans
    (iUnion₂_subset fun k hk ↦ hb (h (mem_insert_of_mem i hk))), hff, hp⟩

theorem collect_bound (h : ∀ F : Set Y, F.Finite → (N F).Countable) (A : Set Y) :
    #(collect N A) ≤ #A * ℵ₀ := by
  rcases A.eq_empty_or_nonempty with rfl | ha
  · have he : collect N ∅ = ∅ :=
      eq_empty_of_forall_notMem fun _ hp ↦ not_nonempty_empty hp.1
    simp [he]
  let T (F : Finset A) := N (Subtype.val '' (F : Set A))
  have hs : collect N A ⊆ ⋃ F, T F := by
    rintro P ⟨-, F, hf, hff, hp⟩
    obtain ⟨S, -, hsf, he⟩ := hff.exists_subset_finite_image_eq
      (show F ⊆ (Subtype.val : A → Y) '' univ by simpa)
    exact mem_iUnion.mpr ⟨hsf.toFinset, by simpa [T, he]⟩
  refine (mk_le_mk_of_subset hs).trans ((mk_iUnion_le T).trans
    ((mul_le_mul' le_rfl (ciSup_le' fun F ↦
      (h _ (F.finite_toSet.image Subtype.val)).le_aleph0)).trans ?_))
  rcases _root_.finite_or_infinite A with h | h
  · let := Fintype.ofFinite A
    have ho : 1 ≤ #A := Cardinal.one_le_iff_ne_zero.mpr
      (mk_ne_zero_iff.mpr ha.to_subtype)
    exact (mul_le_mul_left mk_lt_aleph0.le ℵ₀).trans
      (by simpa using mul_le_mul_left ho ℵ₀)
  rw [mk_finset_of_infinite]

end TopologyByExample.WeakProduct
