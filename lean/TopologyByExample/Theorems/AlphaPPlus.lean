/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaDisjoint
public import TopologyByExample.Theorems.AlphaTests
import all TopologyByExample.Theorems.AlphaBreaks
import all TopologyByExample.Theorems.AlphaTests
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaReflection

/-!
# The fourth α-property and P⁺ ideals

A set is positive for the ideal of tests if it contains a converging row
on the support. Then α₄ is precisely the existence of a positive almost
lower bound for every decreasing sequence of positive sets. That bound
may itself be taken to be a converging row.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function

namespace TopologyByExample.Alpha

open Tests

variable {X : Type*} [TopologicalSpace X] {x : X} {D : Set X}

/-- Being positive for the orthogonal ideal is witnessed by a single row. -/
theorem Tests.not_mem_iff {U : Set X} :
    U ∉ testFamily x D ↔ ∃ A ⊆ D ∩ U, A.Countable ∧ A.Infinite ∧ Converges x A := by
  constructor
  · intro h
    change ¬ ∀ A ⊆ D, Converges x A → (A ∩ U).Finite at h
    push Not at h
    obtain ⟨A, ha, hl, hi⟩ := h
    obtain ⟨C, hc, he, hin⟩ := hi.exists_subset_countable_infinite
    exact ⟨C, hc.trans (inter_subset_inter ha Subset.rfl), he, hin, fun V hv ↦
      (hl V hv).subset (sdiff_subset_sdiff (hc.trans inter_subset_left) Subset.rfl)⟩
  rintro ⟨A, ha, -, hi, hl⟩ h
  exact hi ((h A (ha.trans inter_subset_left) hl).subset fun _ hm ↦ ⟨hm, (ha hm).2⟩)

/-- A decreasing sequence of positive sets has an almost lower bound
which is itself a row. -/
theorem SelectsOn.diagonal (h : SelectsOn .four x D)
    {U : ℕ → Set X} (hd : Antitone U) (hu : ∀ n, U n ∉ testFamily x D) :
    ∃ A ⊆ D, A.Countable ∧ A.Infinite ∧ Converges x A ∧ ∀ n, (A \ U n).Finite := by
  choose S hs hc hi hl using fun n ↦ Tests.not_mem_iff.mp (hu n)
  have hr : Rows x S := fun n ↦ ⟨hc n, hi n, hl n⟩
  obtain ⟨T, ht, hp, he⟩ := hr.split
  have hs' (n) : T n ⊆ D ∩ U n := (he n).trans (hs n)
  obtain ⟨A, -, hA, -, ha, hh⟩ := h T ht (fun n ↦ (hs' n).trans inter_subset_left)
    (by intro e; cases e)
  let I := {n | (T n ∩ A).Nonempty}
  have hI : I.Infinite := hh
  have : Infinite I := hI.to_subtype
  choose a hb using fun n : I ↦ (show (T n ∩ A).Nonempty from n.property)
  have hin : Injective a := by
    intro i j hij
    refine Subtype.ext (by_contra fun h ↦ ?_)
    exact disjoint_left.mp (hp h) (hb i).1 (hij.symm ▸ (hb j).1)
  have hsub : range a ⊆ A := range_subset_iff.mpr fun i ↦ (hb i).2
  refine ⟨range a, range_subset_iff.mpr fun i ↦ (hs' i (hb i).1).1, hA.mono hsub,
    infinite_range_of_injective hin, fun V hv ↦
      (ha _ hv).subset (sdiff_subset_sdiff hsub Subset.rfl), fun n ↦ ?_⟩
  refine (((finite_Iio n).preimage (Subtype.val_injective (p := (· ∈ I))).injOn).image a).subset ?_
  rintro _ ⟨⟨i, rfl⟩, hn⟩
  exact ⟨i, lt_of_not_ge fun hni ↦ hn (hd hni (hs' i (hb i).1).2), rfl⟩

/-- The P⁺ property of the test ideal exactly detects α₄ on the support. -/
theorem four_iff_pPlus :
    SelectsOn .four x D ↔ ∀ U : ℕ → Set X, Antitone U → (∀ n, U n ∉ testFamily x D) →
      ∃ A ∉ testFamily x D, ∀ n, (A \ U n).Finite := by
  constructor
  · intro h U hd hu
    obtain ⟨A, ha, hc, hi, hl, he⟩ := h.diagonal hd hu
    exact ⟨A, Tests.not_mem_iff.mpr ⟨A, subset_inter ha Subset.rfl, hc, hi, hl⟩, he⟩
  intro h S hs hd _
  let U (n : ℕ) := ⋃ i ≥ n, S i
  have ha : Antitone U :=
    fun _ _ h ↦ iUnion₂_subset fun i hi _ hz ↦ mem_iUnion₂.mpr ⟨i, h.trans hi, hz⟩
  have hp (n) : U n ∉ testFamily x D := Tests.not_mem_iff.mpr
    ⟨S n, subset_inter (hd n) (fun _ hz ↦ mem_iUnion₂.mpr ⟨n, le_rfl, hz⟩), hs n⟩
  obtain ⟨A, hA, he⟩ := h U ha hp
  obtain ⟨B, hb, hc, hi, hl⟩ := Tests.not_mem_iff.mp hA
  have hu (n) : (B ∩ U n).Infinite := by
    rw [← _root_.sdiff_sdiff_right_self]
    exact hi.sdiff ((he n).subset (sdiff_subset_sdiff (hb.trans inter_subset_right) Subset.rfl))
  refine ⟨B ∩ U 0, inter_subset_right.trans (iUnion₂_subset fun i _ ↦ subset_iUnion S i),
    hc.mono inter_subset_left, hu 0, fun V hv ↦
      (hl V hv).subset (sdiff_subset_sdiff inter_subset_left Subset.rfl), ?_⟩
  intro hf
  obtain ⟨m, hm⟩ := Set.Finite.bddAbove hf
  obtain ⟨y, hy, hu'⟩ := (hu (m + 1)).nonempty
  obtain ⟨i, hi, hi'⟩ := mem_iUnion₂.mp hu'
  exact Nat.not_succ_le_self m (hi.trans (hm ⟨y, hi', hy, ha (Nat.zero_le _) hu'⟩))

end TopologyByExample.Alpha
