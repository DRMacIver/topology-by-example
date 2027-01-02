/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SparseTwin009
public import TopologyByExample.Theorems.SparseTwin010
import TopologyByExample.Theorems.AlphaRigidity.Scales
import TopologyByExample.Theorems.AlphaRigidity.Tower

/-!
# An unbounded family admitting eventually different choices

Given infinite sets of possible values in each coordinate, choose one value per
coordinate so as to disagree eventually with every member of an unbounded family.
When 𝔟 = 𝔡 we take a dominating scale and find a cut through which to pass the
choice function. When 𝔟 < 𝔡 we use the increasing enumerations of an unbounded
tower and choose outside one of its members.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Cardinal

namespace TopologyByExample.Alpha.TransversalScale

open CardinalCharacteristics

/-- Choose the last available value below a bound whenever there is one. -/
private theorem last_below {S : Set ℕ} (hs : S.Nonempty) (b : ℕ) :
    ∃ m ∈ S, ∀ p ∈ S, p < b → p ≤ m ∧ m < b := by
  by_cases h : (S ∩ Iio b).Nonempty
  · have hm := h.isGreatest_csSup ((finite_Iio b).subset inter_subset_right)
    exact ⟨_, hm.1.1, fun _ hp hl ↦ ⟨hm.2 ⟨hp, hl⟩, hm.1.2⟩⟩
  obtain ⟨m, hm⟩ := hs
  exact ⟨m, hm, fun p hp hl ↦ (h ⟨p, hp, hl⟩).elim⟩

/-- Every sequence of stages of a dominating scale has a least upper bound. -/
private theorem exists_lub {I : Type} [LinearOrder I] [WellFoundedLT I] {f : I → ℕ → ℕ}
    (hi : ∀ i j, i < j → ∀ᶠ n in atTop, f i n < f j n) (hd : IsDominating (range f))
    (a : ℕ → I) : ∃ δ, (∀ k, a k ≤ δ) ∧ ∀ i < δ, ∃ k, i < a k := by
  obtain ⟨g, hg⟩ := exists_bound_sequence (fun k ↦ f (a k))
  obtain ⟨_, ⟨j, rfl⟩, hj⟩ := hd g
  have h : {i | ∀ k, a k ≤ i}.Nonempty := by
    refine ⟨j, fun k ↦ le_of_not_gt fun hlt ↦ ?_⟩
    obtain ⟨n, hn, hn'⟩ := ((hi j _ hlt).and ((hg k).trans hj)).exists
    exact hn.not_ge hn'
  refine ⟨wellFounded_lt.min _ h, wellFounded_lt.min_mem _ h, fun i hi' ↦ ?_⟩
  by_contra! hn
  exact wellFounded_lt.not_lt_min _ (x := i) hn hi'

/-- A choice from arbitrary infinite rows fits strictly between the two parts of
a dominating scale, with the cut depending on the rows. -/
theorem exists_cut_of_dominating {I : Type} [LinearOrder I] [WellFoundedLT I]
    {f : I → ℕ → ℕ} (hi : ∀ i j, i < j → ∀ᶠ n in atTop, f i n < f j n)
    (hd : IsDominating (range f)) {M : ℕ → Set ℕ} (hM : ∀ n, (M n).Infinite) :
    ∃ (δ : I) (m : ℕ → ℕ), (∀ n, m n ∈ M n) ∧
      (∀ i < δ, ∀ᶠ n in atTop, f i n < m n) ∧ ∀ i ≥ δ, ∀ᶠ n in atTop, m n < f i n := by
  have hle {i j} (h : i ≤ j) : f i ≤ᶠ[atTop] f j := by
    rcases h.eq_or_lt with rfl | hlt
    · exact Eventually.of_forall fun _ ↦ le_rfl
    exact (hi _ _ hlt).mono fun _ hn ↦ hn.le
  choose p hp hp' using fun i n ↦ (hM n).exists_gt (f i n)
  have step (i) : ∃ j, ∀ᶠ n in atTop, p i n < f j n := by
    obtain ⟨_, ⟨j, rfl⟩, hj⟩ := hd (fun n ↦ p i n + 1)
    exact ⟨j, hj⟩
  choose c hc using step
  obtain ⟨_, ⟨i₀, rfl⟩, -⟩ := hd (fun _ ↦ 0)
  let a : ℕ → I := Nat.rec i₀ (fun _ i ↦ c i)
  obtain ⟨δ, hδ, hcof⟩ := exists_lub hi hd a
  choose m hm hmax using fun n ↦ last_below (hM n).nonempty (f δ n)
  have between (k) : ∀ᶠ n in atTop, f (a k) n < m n ∧ m n < f δ n := by
    filter_upwards [hc (a k), hle (hδ (k + 1))] with n hn hn'
    obtain ⟨hl, hu⟩ := hmax n _ (hp (a k) n) (hn.trans_le hn')
    exact ⟨(hp' (a k) n).trans_le hl, hu⟩
  refine ⟨δ, m, hm, fun i h ↦ ?_, fun i h ↦ ?_⟩
  · obtain ⟨k, hk⟩ := hcof i h
    filter_upwards [hi _ _ hk, between k] with n hn hn'
    exact hn.trans hn'.1
  filter_upwards [between 0, hle h] with n hn hn'
  exact hn.2.trans_le hn'

/-- The increasing enumerations of an unbounded tower admit an eventually
different choice whenever all proper initial segments have size below 𝔟. -/
theorem exists_choice_of_tower {I : Type} [LinearOrder I] {f : I → ℕ → ℕ}
    (hf : ∀ i, StrictMono (f i)) (hu : IsUnbounded (range f))
    (hd : ∀ i j, i < j → range (f j) ⊆* range (f i))
    (hs : ∀ i : I, #(Iio i) < boundingNumber) {M : ℕ → Set ℕ} (hM : ∀ n, (M n).Infinite) :
    ∃ m : ℕ → ℕ, (∀ n, m n ∈ M n) ∧ ∀ i, ∀ᶠ n in atTop, m n ≠ f i n := by
  have hpoint (p : ℕ) : {k : ℕ | p ∈ ({k} : Set ℕ)}.Finite :=
    (finite_singleton p).subset fun _ h ↦ Eq.symm h
  obtain ⟨i, hi⟩ := Orthogonal.simultaneous_gaps hf hu
    (F := fun k ↦ {k}) finite_singleton hpoint hM
  rw [biUnion_of_singleton] at hi
  obtain ⟨g, hg⟩ := isEventuallyBounded_of_cardinal_lt (F := f '' Iio i)
    (mk_image_le.trans_lt (hs i))
  choose m hm hgt using fun n ↦ (hi n).exists_gt (g n)
  refine ⟨m, fun n ↦ (hm n).1, fun j ↦ ?_⟩
  rcases lt_or_ge j i with h | h
  · filter_upwards [hg _ (mem_image_of_mem f h)] with n hn
    exact (hn.trans_lt (hgt n)).ne'
  have hji : range (f j) ⊆* range (f i) := by
    rcases h.eq_or_lt with rfl | hlt
    · exact AlmostSubset.rfl
    exact hd _ _ hlt
  obtain ⟨N, hN⟩ := (almostSubset_iff.mp hji).bddAbove
  filter_upwards [eventually_gt_atTop N] with n hn he
  exact (hn.trans_le ((hf j).id_le n)).not_ge
    (hN ⟨mem_range_self n, fun h' ↦ (hm n).2 (he.symm ▸ h')⟩)

/-- An unbounded family of size at most 𝔟 suffices for eventually different
choices from arbitrary infinite rows. -/
theorem exists_small_family :
    ∃ S : Set (ℕ → ℕ), #S ≤ boundingNumber ∧ (∀ f ∈ S, StrictMono f) ∧
      (∀ g : ℕ → ℕ, ∃ f ∈ S, ¬ (∀ᶠ n in atTop, f n ≤ g n)) ∧
      ∀ M : ℕ → Set ℕ, (∀ n, (M n).Infinite) →
        ∃ m : ℕ → ℕ, (∀ n, m n ∈ M n) ∧ ∀ f ∈ S, ∀ᶠ n in atTop, m n ≠ f n := by
  have escape {S : Set (ℕ → ℕ)} (h : IsUnbounded S) (g : ℕ → ℕ) :
      ∃ f ∈ S, ¬ (∀ᶠ n in atTop, f n ≤ g n) := by
    by_contra! hn
    exact h ⟨g, hn⟩
  have size (f : BoundingIndex → ℕ → ℕ) (h : IsUnbounded (range f)) :
      #(range f) = boundingNumber :=
    (mk_range_le.trans cardinal_boundingIndex.le).antisymm h.boundingNumber_le
  rcases boundingNumber_le_dominatingNumber.eq_or_lt with he | hl
  · obtain ⟨f, hf, hi, hd⟩ := exists_increasing_dominating_scale he
    refine ⟨range f, (size f hd.isUnbounded).le, forall_mem_range.mpr hf,
      escape hd.isUnbounded, fun M hM ↦ ?_⟩
    obtain ⟨δ, m, hm, hlt, hge⟩ := exists_cut_of_dominating hi hd hM
    refine ⟨m, hm, forall_mem_range.mpr fun i ↦ ?_⟩
    rcases lt_or_ge i δ with h | h
    · exact (hlt i h).mono fun _ hn ↦ hn.ne'
    exact (hge i h).mono fun _ hn ↦ hn.ne
  obtain ⟨f, hf, hu, hd⟩ := ScaleSets.exists_unbounded_tower_of_lt hl
  refine ⟨range f, (size f hu).le, forall_mem_range.mpr hf, escape hu, fun M hM ↦ ?_⟩
  obtain ⟨m, hm, h⟩ := exists_choice_of_tower hf hu hd cardinal_initial_boundingIndex hM
  exact ⟨m, hm, forall_mem_range.mpr h⟩

/-- There is an unbounded family of strictly increasing functions such that
every sequence of infinite sets has a choice function eventually different
from each member of the family. -/
theorem exists_family :
    ∃ S : Set (ℕ → ℕ), (∀ f ∈ S, StrictMono f) ∧
      (∀ g : ℕ → ℕ, ∃ f ∈ S, ¬ (∀ᶠ n in atTop, f n ≤ g n)) ∧
      ∀ M : ℕ → Set ℕ, (∀ n, (M n).Infinite) →
        ∃ m : ℕ → ℕ, (∀ n, m n ∈ M n) ∧ ∀ f ∈ S, ∀ᶠ n in atTop, m n ≠ f n := by
  obtain ⟨S, -, h⟩ := exists_small_family
  exact ⟨S, h⟩

end TopologyByExample.Alpha.TransversalScale
