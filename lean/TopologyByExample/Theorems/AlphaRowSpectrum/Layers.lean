/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaRowSpectrum.Groups

/-!
# Disjoint layers recover the multiplicity ideal

The nth layer takes one secondary label in each sufficiently large
group. Every layer has multiplicity one. On any infinite union of
layers the multiplicities tend to infinity through the selected
groups, so the selected groups have to be exceptional.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function

namespace TopologyByExample.Alpha.RowSpectrum

open Triple

variable {I : Set (Set ℕ)} {L S : Set ℕ}

/-- The nth layer uses the (n + 1)st label in every selected group
whose index is greater than n. -/
def layer (L : Set ℕ) (n : ℕ) := Nat.pair (n + 1) '' (L ∩ Ioi n)

theorem group_layer {i n : ℕ} (h : i ∈ Ioi n) : group (Nat.pair (n + 1) i) = i :=
  (group_pair _ _).trans (max_eq_right h)

theorem layer_subset (L : Set ℕ) (n : ℕ) : layer L n ⊆ group ⁻¹' L := by
  rintro _ ⟨i, ⟨hi, hn⟩, rfl⟩
  rwa [mem_preimage, group_layer hn]

theorem primary_layer (L : Set ℕ) (n : ℕ) : primary ⁻¹' layer L n = ∅ := by
  refine eq_empty_iff_forall_notMem.mpr ?_
  rintro i ⟨j, _, he⟩
  exact Nat.succ_ne_zero _ (Nat.pair_eq_pair.mp he).1

theorem layer_disjoint (L : Set ℕ) : Pairwise (Disjoint on layer L) := by
  intro i j hij
  apply disjoint_left.mpr
  rintro _ ⟨a, -, rfl⟩ ⟨b, -, he⟩
  exact hij (Nat.succ.inj (Nat.pair_eq_pair.mp he).1.symm)

theorem bounded_layer (hi : WeakLaw I) (L : Set ℕ) (n : ℕ) : layer L n ∈ bounded I := by
  apply bounded_of_injOn hi
  rintro _ ⟨i, ⟨-, hi⟩, rfl⟩ _ ⟨j, ⟨-, hj⟩, rfl⟩ h
  exact congrArg _ ((group_layer hi).symm.trans (h.trans (group_layer hj)))

/-- Every infinite subunion has unbounded multiplicity except on
an initial segment of the selected group indices. -/
theorem of_layers (hi : WeakLaw I) (hs : S.Infinite)
    (h : (⋃ n ∈ S, layer L n) ∈ bounded I) : L ∈ I := by
  obtain ⟨U, hu, b, hb⟩ := h
  obtain ⟨T, ht, hf, hc⟩ := hs.exists_subset_ncard_eq (b + 1)
  obtain ⟨N, hn⟩ := hf.bddAbove
  refine hi.lower (t := U ∪ Iic N) (fun i hl ↦ or_iff_not_imp_left.mpr fun hm ↦ ?_)
    (hi.union hu (hi.finite (finite_Iic _)))
  by_contra he
  let f (n : ℕ) := Nat.pair (n + 1) i
  have hsub : f '' T ⊆ part i ∩ ⋃ n ∈ S, layer L n := by
    rintro _ ⟨n, h, rfl⟩
    have ht' : i ∈ Ioi n := (hn h).trans_lt (lt_of_not_ge he)
    exact ⟨group_layer ht', mem_iUnion₂.mpr ⟨n, ht h, i, ⟨hl, ht'⟩, rfl⟩⟩
  have hle := (ncard_le_ncard hsub ((finite_part i).subset inter_subset_left)).trans (hb i hm)
  have hinj : Injective f := fun _ _ h ↦ Nat.succ.inj (Nat.pair_eq_pair.mp h).1
  rw [ncard_image_of_injective _ hinj, hc] at hle
  exact Nat.not_succ_le_self _ hle

theorem whole_iff (hi : WeakLaw I) : group ⁻¹' L ∈ bounded I ↔ L ∈ I :=
  ⟨fun h ↦ of_layers hi infinite_univ ((weak_bounded hi).lower
    (iUnion₂_subset fun n _ ↦ layer_subset L n) h), whole⟩

end TopologyByExample.Alpha.RowSpectrum
