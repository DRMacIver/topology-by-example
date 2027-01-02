/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaRowSpectrum.Basic
public import Mathlib.Data.Set.Card

/-!
# Grouping finitely many labels into each visible row

The labels are natural numbers coding pairs. The maximum of a pair
is its group. An ideal on groups gives a tall ideal on labels by
allowing bounded multiplicity outside an exceptional set of groups.
A union of whole groups is accepted exactly for an exceptional set.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function

namespace TopologyByExample.Alpha.RowSpectrum

open Triple TallIdeal

/-- Finitely many labels in each group, with sizes tending to infinity. -/
def group (n : ℕ) := max n.unpair.1 n.unpair.2

/-- The labels in group i. -/
def part (i : ℕ) := {n | group n = i}

/-- The distinguished label in group i. -/
def primary (i : ℕ) := Nat.pair 0 i

theorem group_pair (n i : ℕ) : group (Nat.pair n i) = max n i := by
  rw [group, Nat.unpair_pair]

theorem group_primary (i : ℕ) : group (primary i) = i := by
  rw [primary, group_pair, max_eq_right (Nat.zero_le _)]

theorem primary_injective : Injective primary :=
  LeftInverse.injective (g := group) group_primary

theorem finite_part (i : ℕ) : (part i).Finite := by
  apply (((finite_Iic i).prod (finite_Iic i)).image fun p ↦ Nat.pair p.1 p.2).subset
  intro n hn
  have he : max n.unpair.1 n.unpair.2 = i := hn
  exact ⟨n.unpair, max_le_iff.mp he.le, Nat.pair_unpair _⟩

/-- The multiplicities of a member are uniformly bounded outside
a set in the original ideal. -/
def bounded (I : Set (Set ℕ)) : Set (Set ℕ) :=
  {S | ∃ L ∈ I, ∃ b : ℕ, ∀ i ∉ L, (part i ∩ S).ncard ≤ b}

variable {I J : Set (Set ℕ)} {L S : Set ℕ}

theorem bounded_mono (h : I ⊆ J) : bounded I ⊆ bounded J := by
  rintro _ ⟨A, ha, ht⟩
  exact ⟨A, h ha, ht⟩

theorem weak_bounded (hi : WeakLaw I) : WeakLaw (bounded I) := by
  constructor
  · rintro A B h ⟨L, hl, b, hb⟩
    exact ⟨L, hl, b, fun i he ↦ (ncard_le_ncard (inter_subset_inter Subset.rfl h)
      ((finite_part i).subset inter_subset_left)).trans (hb i he)⟩
  · rintro A B ⟨L, hl, a, ha⟩ ⟨M, hm, b, hb⟩
    refine ⟨L ∪ M, hi.union hl hm, a + b, fun i h ↦ ?_⟩
    rw [inter_union_distrib_left]
    exact (ncard_union_le _ _).trans
      (Nat.add_le_add (ha i fun e ↦ h (.inl e)) (hb i fun e ↦ h (.inr e)))
  exact fun {A} hf ↦ ⟨∅, hi.finite finite_empty, A.ncard, fun _ _ ↦
    ncard_le_ncard inter_subset_right hf⟩

/-- Partial transversals of the finite groups always pass. -/
theorem bounded_of_injOn (hi : WeakLaw I) (h : InjOn group S) : S ∈ bounded I := by
  refine ⟨∅, hi.finite finite_empty, 1, fun i _ ↦ ?_⟩
  exact (ncard_le_one_iff ((finite_part i).subset inter_subset_left)).mpr fun ha hb ↦
    h ha.2 hb.2 ((show group _ = i from ha.1).trans (Eq.symm hb.1))

/-- Every infinite set of labels has an infinite partial transversal. -/
theorem thin_groups (h : S.Infinite) : ∃ T ⊆ S, T.Infinite ∧ InjOn group T := by
  have hi : (group '' S).Infinite := by
    intro hf
    exact h ((hf.biUnion fun i _ ↦ finite_part i).subset fun n hn ↦
      mem_iUnion₂.mpr ⟨_, mem_image_of_mem _ hn, rfl⟩)
  choose f hf he using fun i : group '' S ↦ i.property
  refine ⟨range f, range_subset_iff.mpr hf, ?_, ?_⟩
  · have := hi.to_subtype
    exact infinite_range_of_injective fun i j h ↦ Subtype.ext
      ((he i).symm.trans ((congrArg group h).trans (he j)))
  rintro _ ⟨i, rfl⟩ _ ⟨j, rfl⟩ h
  exact congrArg f (Subtype.ext ((he i).symm.trans (h.trans (he j))))

theorem whole (h : L ∈ I) : group ⁻¹' L ∈ bounded I := by
  refine ⟨L, h, 0, fun i hi ↦ ?_⟩
  have he : part i ∩ group ⁻¹' L = ∅ := eq_empty_iff_forall_notMem.mpr fun n hn ↦
    hi ((show group n = i from hn.1) ▸ (show group n ∈ L from hn.2))
  rw [he, ncard_empty]

end TopologyByExample.Alpha.RowSpectrum
