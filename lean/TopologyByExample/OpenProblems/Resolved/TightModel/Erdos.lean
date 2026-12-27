/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.Constraints

/-!
# The countable-colour Erdős–Rado theorem for pairs

Points in a countably closed hull approximate a single point outside it.
Choose the least point satisfying the constraints at each step of the recursion.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Cardinal Order Function
open scoped TopologyByExample

namespace TopologyByExample.TightReflection

open CompactHausdorff OrdinalCombinatorics


variable {J L : Type} [LinearOrder J] [WellFoundedLT J] [Countable L]

private theorem end_sequence (c : J → J → L) {B : Set J} (hb : 𝔠 < #B) :
    ∃ (b : J) (f : Idx → J), StrictMono f ∧ (∀ i, f i ∈ B) ∧
      ∀ i j, i < j → c (f i) (f j) = c (f i) b := by
  classical
  have : Nonempty J :=
    mk_ne_zero_iff.mp ((aleph0_pos.trans aleph0_lt_continuum).trans
      (hb.trans_le (mk_set_le B))).ne'
  let C (t : Set (J × L)) := {y ∈ B | ∀ p ∈ t, p.1 < y ∧ c p.1 y = p.2}
  let F (t : Set (J × L)) :=
    if h : (C t).Nonempty then wellFounded_lt.min _ h else Classical.arbitrary J
  obtain ⟨H, hH, hclosed⟩ := constraint_hull F
  obtain ⟨b, hB, hnot⟩ :=
    not_subset.mp (show ¬ B ⊆ H from fun h ↦ hb.not_ge ((mk_le_mk_of_subset h).trans hH))
  let S := {x | x ∈ H ∧ x ∈ B ∧ x < b}
  have hs (a : Idx) (v : ∀ i, i < a → S) :
      ∃ x : S, ∀ i (h : i < a), (v i h).val < x.val ∧ c (v i h) x = c (v i h) b := by
    let p (i : Iio a) : J × L := ((v i i.property).val, c (v i i.property) b)
    let t := range p
    have hc : b ∈ C t := by
      refine ⟨hB, ?_⟩
      rintro _ ⟨i, rfl⟩
      exact ⟨(v i i.property).property.2.2, rfl⟩
    have hn : (C t).Nonempty := ⟨b, hc⟩
    have hh := hclosed t (countable_range p) (by
      rintro _ ⟨i, rfl⟩
      exact (v i i.property).property.1)
    have hx : F t ∈ C t := by
      rw [show F t = wellFounded_lt.min _ hn from dite_eq_left hn]
      exact wellFounded_lt.min_mem _ hn
    have hlt : F t < b := by
      refine lt_of_le_of_ne ?_ (fun h ↦ hnot (h ▸ hh))
      rw [show F t = wellFounded_lt.min _ hn from dite_eq_left hn]
      exact le_of_not_gt (wellFounded_lt.not_lt_min _ hc)
    exact ⟨⟨_, hh, hx.1, hlt⟩, fun i h ↦ hx.2 _ (mem_range_self (⟨i, h⟩ : Iio a))⟩
  choose g hg using hs
  let f := wellFounded_lt.fix (C := fun _ : Idx ↦ S) g
  have he (i j : Idx) (h : i < j) :
      (f i).val < (f j).val ∧ c (f i) (f j) = c (f i) b := by
    rw [show f j = g j (fun i _ ↦ f i) from WellFounded.fix_eq _ _ _]
    exact hg j (fun k _ ↦ f k) i h
  exact ⟨b, fun i ↦ (f i).val, fun i j h ↦ (he i j h).1, fun i ↦ (f i).property.2.1,
    fun i j h ↦ (he i j h).2⟩

/-- Above the continuum, every countable colouring of increasing pairs has
an uncountable homogeneous subset. -/
theorem erdos_rado (c : J → J → L) {B : Set J} (hb : 𝔠 < #B) :
    ∃ A ⊆ B, ¬ A.Countable ∧ ∃ n, ∀ x ∈ A, ∀ y ∈ A, x < y → c x y = n := by
  obtain ⟨b, f, hf, hsub, hc⟩ := end_sequence c hb
  let T (n : L) := {i | c (f i) b = n}
  have h : ∃ n, ¬ (T n).Countable := by
    by_contra! h
    apply not_countable_of_isStationary (IsStationary.univ (α := Idx))
    exact (countable_iUnion h).mono fun i _ ↦ mem_iUnion.mpr ⟨c (f i) b, rfl⟩
  obtain ⟨n, hn⟩ := h
  refine ⟨f '' T n, image_subset_iff.mpr (fun i _ ↦ hsub i),
    fun he ↦ hn ((he.preimage hf.injective).mono (subset_preimage_image _ _)), n, ?_⟩
  rintro _ ⟨i, hi, rfl⟩ _ ⟨j, -, rfl⟩ h
  exact (hc i j (hf.lt_iff_lt.mp h)).trans hi

end TopologyByExample.TightReflection
