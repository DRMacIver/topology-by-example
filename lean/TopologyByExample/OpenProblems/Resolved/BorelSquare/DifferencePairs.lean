/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.BorelSquare.DifferenceTests
public import TopologyByExample.OpenProblems.Resolved.BorelSquare.Tubes

/-!
# Choosing pairs with prescribed differences

Choose pairs one at a time. The forbidden differences with earlier
points impose only countably many exclusions, which can all be met
by placing the next pair sufficiently late.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/


@[expose] public noncomputable section

open Set Filter Topology Function
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Resolved.TranslatedGamma

open TopologicalSpace

private def excluded (S : Set ℝ) : Set ℝ :=
  ⋃ y ∈ S, ((fun t ↦ t + y) '' forbidden ∪ (fun t ↦ y - t) '' forbidden)

private theorem countable_excluded {S : Set ℝ} (h : S.Countable) : (excluded S).Countable :=
  h.biUnion fun _ _ ↦ (countable_forbidden.image _).union (countable_forbidden.image _)

private theorem avoids {S : Set ℝ} {z y : ℝ} (hz : z ∉ excluded S) (hy : y ∈ S) :
    z - y ∉ forbidden ∧ y - z ∉ forbidden := by
  constructor
  · exact fun h ↦ hz (mem_iUnion₂.mpr ⟨y, hy, Or.inl ⟨z - y, h, sub_add_cancel _ _⟩⟩)
  exact fun h ↦ hz (mem_iUnion₂.mpr ⟨y, hy, Or.inr ⟨y - z, h, sub_sub_cancel _ _⟩⟩)

private theorem safe_pair {r : ℝ} (hr : 0 < r) (hr' : r ∉ forbidden)
    (x : ℝ) : ∀ z ∈ ({x, x + r} : Set ℝ), ∀ y ∈ ({x, x + r} : Set ℝ),
      z - y ∉ forbidden := by
  have nonpos {y : ℝ} (hy : y ≤ 0) : y ∉ forbidden := by
    rintro ⟨b, -, rfl⟩
    exact (mark_pos b).not_ge hy
  rintro z (rfl | (rfl : z = _)) y (rfl | (rfl : y = _))
  · exact nonpos (sub_self _).le
  · exact nonpos (sub_nonpos.mpr (le_add_of_nonneg_right hr.le))
  · simpa using hr'
  · exact nonpos (sub_self _).le

variable {R : Set ℝ} (A : Arrangement R)

private theorem pair_choice (hz : (0 : ℝ) ∈ R) {r : ℝ} (hr : r ∈ R)
    {S : Set ℝ} (hS : S.Countable) :
    ∃ x : ℝ, ({x, x + r} : Set ℝ) ⊆ A.points ∩ (excluded S)ᶜ := by
  classical
  obtain ⟨a, ha⟩ := A.translated _ (LuzinCH.isMeagre_of_countable (countable_excluded hS))
  let z : R := ⟨0, hz⟩
  let d : R := ⟨r, hr⟩
  obtain ⟨b, hb, he, -⟩ := A.placement {z, d} univ isOpen_univ univ_nonempty a
  have hm (y : R) (hy : y ∈ A.D b) : A.x b + y.val ∈ A.points ∩ (excluded S)ᶜ :=
    ⟨A.block_subset b (mem_image_of_mem _ hy), ha b hb y hy⟩
  exact ⟨A.x b, insert_subset (by simpa [z] using hm z (by simp [he]))
    (singleton_subset_iff.mpr (hm d (by simp [he])))⟩

/-- Any family of positive parameters indexed by the countable ordinals and avoiding the
forbidden set may be realized as differences of a single subset, with all its differences
outside that set. -/
theorem Arrangement.realize_pairs (hz : (0 : ℝ) ∈ R) (r : OmegaOne → ℝ)
    (hr : ∀ i, r i ∈ R) (hpos : ∀ i, 0 < r i) (hs : ∀ i, r i ∉ forbidden) :
    ∃ Y ⊆ A.points, (∀ z ∈ Y, ∀ y ∈ Y, z - y ∉ forbidden) ∧
      ∀ i, ∃ z ∈ Y, ∃ y ∈ Y, z - y = r i := by
  let pair (i : OmegaOne) (x : ℝ) : Set ℝ := {x, x + r i}
  let old (i : OmegaOne) (g : ∀ j, j < i → ℝ) :=
    ⋃ j : Iio i, pair j (g j j.property)
  have hc (i) (g) : (old i g).Countable := by
    let := (OmegaOne.countable_Iio i).to_subtype
    exact countable_iUnion fun _ ↦ (countable_singleton _).insert _
  let x : OmegaOne → ℝ :=
    wellFounded_lt.fix fun i g ↦ (pair_choice A hz (hr i) (hc i g)).choose
  let T (i : OmegaOne) := pair i (x i)
  have ht (i) : T i ⊆ A.points ∩ (excluded (old i fun j _ ↦ x j))ᶜ := by
    have h : x i = (pair_choice A hz (hr i) (hc i fun j _ ↦ x j)).choose := by
      unfold x
      rw [WellFounded.fix_eq]
    unfold T
    rw [h]
    exact (pair_choice A hz (hr i) (hc i fun j _ ↦ x j)).choose_spec
  have earlier {i j : OmegaOne} (hij : i < j) {y : ℝ} (hy : y ∈ T i) :
      y ∈ old j (fun a _ ↦ x a) := mem_iUnion.mpr ⟨⟨i, hij⟩, hy⟩
  refine ⟨⋃ i, T i, iUnion_subset fun i ↦ (ht i).trans inter_subset_left, ?_, ?_⟩
  · intro z hz' y hy'
    obtain ⟨i, hi⟩ := mem_iUnion.mp hz'
    obtain ⟨j, hj⟩ := mem_iUnion.mp hy'
    rcases lt_trichotomy i j with hij | rfl | hji
    · exact (avoids (ht j hj).2 (earlier hij hi)).2
    · exact safe_pair (hpos i) (hs i) (x i) _ hi _ hj
    exact (avoids (ht i hi).2 (earlier hji hj)).1
  exact fun i ↦ ⟨_, mem_iUnion.mpr ⟨i, Or.inr rfl⟩, _,
    mem_iUnion.mpr ⟨i, Or.inl rfl⟩, add_sub_cancel_left _ _⟩

end TopologyByExample.OpenProblems.Resolved.TranslatedGamma
