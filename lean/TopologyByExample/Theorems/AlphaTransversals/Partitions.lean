/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaSums.Positive
public import TopologyByExample.Theorems.AlphaTiming.Powers

/-!
# Weak P-ideals and the square of Fin

If each cell of a partition is small, can a positive set meet each
cell finitely? Failure of this weak P property is precisely a Katětov
reduction from the square of Fin.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set TallIdeal

namespace TopologyByExample.Alpha.Timing

/-- A partition into small sets admits a positive set meeting each
cell finitely. -/
def WeakP (I : Set (Set ℕ)) : Prop :=
  ∀ f : ℕ → ℕ, (∀ i, {n | f n = i} ∈ I) →
    ∃ H ∉ I, ∀ i, {n ∈ H | f n = i}.Finite

variable {I : Set (Set ℕ)} {f : ℕ → ℕ} {K : Set ℕ}

/-- Finite unions of small partition cells are small. -/
theorem finite_cells (hi : Law I) (hf : ∀ i, {n | f n = i} ∈ I) (hk : K.Finite) :
    f ⁻¹' K ∈ I := by
  induction K, hk using Set.Finite.induction_on with
  | empty => exact hi.finite (by rw [preimage_empty]; exact finite_empty)
  | @insert a S _ _ ih =>
    rw [← singleton_union, preimage_union]
    exact hi.union (hf a) ih

/-- A positive pseudointersection of the tails has finite intersections
with every cell. -/
theorem PPlus.weakP (h : PPlus I) (hi : Law I) : WeakP I := by
  intro f hf
  let U n := (f ⁻¹' Iio n)ᶜ
  have hu : Antitone U := fun _ _ h ↦ compl_subset_compl.mpr (preimage_mono (Iio_subset_Iio h))
  have hn (n) : U n ∉ I := by
    intro hm
    exact hi.proper (hi.lower (union_compl_self (f ⁻¹' Iio n)).symm.subset
      (hi.union (finite_cells hi hf (finite_Iio n)) hm))
  obtain ⟨A, ha, he⟩ := h U hu hn
  exact ⟨A, ha, fun i ↦ (he (i + 1)).subset fun n h ↦ ⟨h.1, fun hn ↦
    hn (show f n < i + 1 by rw [h.2]; exact Nat.lt_succ_self _)⟩⟩

/-- The weak P property is exactly omission of one Katětov upper set. -/
theorem weakP_iff (hi : Law I) : WeakP I ↔ ¬ Below (fubini fin) I := by
  rw [not_below_iff (law_fubini law_fin) hi]
  constructor
  · intro h g
    let p := index ∘ g
    by_cases hp : ∀ i, {n | p n = i} ∈ I
    · obtain ⟨H, hh, hs⟩ := h p hp
      refine ⟨H, hh, ?_⟩
      change (labels index (g '' H)).Finite
      exact finite_empty.subset fun i hm ↦ (labels_image index g H hm (hs i)).elim
    obtain ⟨i, hi⟩ := not_forall.mp hp
    refine ⟨_, hi, ?_⟩
    change (labels index (g '' {n | p n = i})).Finite
    apply (finite_singleton i).subset
    intro j hj
    obtain ⟨_, ⟨n, hn, rfl⟩, he⟩ := (show {x ∈ g '' {n | p n = i} | index x = j}.Infinite
      from hj).nonempty
    exact he.symm.trans hn
  intro h g hg
  let u n := Nat.pair (g n) n
  obtain ⟨H, hn, hu⟩ := h u
  rw [mem_fubini] at hu
  let S := {i | {j | Nat.pair i j ∈ u '' H}.Infinite}
  have hs : g ⁻¹' S ∈ I := finite_cells hi hg hu
  refine ⟨H \ g ⁻¹' S, fun h ↦ hn (hi.lower ?_ (hi.union h hs)), fun i ↦ ?_⟩
  · intro n hm
    exact or_iff_not_imp_right.mpr fun h ↦ ⟨hm, h⟩
  by_cases hm : i ∈ S
  · exact finite_empty.subset fun n h ↦ (h.1.2 (show g n ∈ S from h.2.symm ▸ hm)).elim
  refine (not_infinite.mp hm).subset fun n h ↦ ?_
  exact ⟨n, h.1.1, congrArg (fun k ↦ Nat.pair k n) h.2⟩

end TopologyByExample.Alpha.Timing
