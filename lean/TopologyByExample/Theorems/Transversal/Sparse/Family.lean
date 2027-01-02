/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Sparse.Schedule
import all TopologyByExample.Spaces.LeafBundle013
import all TopologyByExample.Theorems.SparseTwin009

/-!
# The resulting family and its protected thinnings

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function

namespace TopologyByExample.Alpha.Transversal.Sparse

open TopologyByExample.Alpha.Matrix

open Filter
open Cardinal hiding univ
open CardinalCharacteristics

variable {f : BoundingIndex → Step}

/-- The family includes the original rows as well as all generators
from the recursion. -/
@[expose] def family (f : BoundingIndex → Step) := range (generators f)

theorem mem_of_earlier (a : BoundingIndex) (j : ℕ ⊕ Iio a) :
    generators (before f a) j ∈ family f := by
  cases j with
  | inl n => exact ⟨.inl n, rfl⟩
  | inr i => exact ⟨.inr i.val, rfl⟩

theorem Valid.ad (h : Valid f) :
    ∀ A ∈ family f, ∀ B ∈ family f, A ≠ B → (A ∩ B).Finite := by
  have hs (a : BoundingIndex) := (h a).choose_spec.1
  rintro _ ⟨n | a, rfl⟩ _ ⟨m | b, rfl⟩ hn
  · apply finite_empty.subset
    intro x hx
    exact (hn (congrArg row ((show x.1 = n from hx.1).symm.trans hx.2))).elim
  · rw [inter_comm]
    exact hs b (.inl n)
  · exact hs a (.inl m)
  rcases lt_trichotomy a b with hlt | rfl | hlt
  · rw [inter_comm]
    exact hs b (.inr ⟨a, hlt⟩)
  · exact (hn rfl).elim
  exact hs a (.inr ⟨b, hlt⟩)

private theorem nonempty_index : Nonempty BoundingIndex := by
  rw [← mk_ne_zero_iff, cardinal_boundingIndex]
  exact ne_of_gt (aleph0_pos.trans aleph0_lt_boundingNumber)

theorem Complete.tall (h : Complete f) (Y : Set D) (hy : Y.Infinite) :
    ∃ B ∈ family f, (Y ∩ B).Infinite := by
  obtain ⟨i⟩ := nonempty_index
  obtain ⟨a, -, ht⟩ := h (.inl Y) (fun _ ↦ i)
  by_contra! hn
  exact ht.2.2 hy (fun j ↦ hn _ (mem_of_earlier a j)) (hn _ ⟨.inr a, rfl⟩)

/-- A thinning with cells inside old generators at stage `a` is
protected also against all later generators. -/
theorem Valid.protect (h : Valid f) (a : BoundingIndex)
    (hc : Covered (before f a) (f a).cells)
    (hp : ∀ j, Few (f a).cells (generators (before f a) j)) :
    ∀ A ∈ family f, Few (f a).cells A := by
  rintro _ ⟨n | b, rfl⟩
  · exact hp (.inl n)
  rcases lt_trichotomy b a with hlt | rfl | hlt
  · exact hp (.inr ⟨b, hlt⟩)
  · exact (f b).compatible
  apply (h b).choose_spec.2.1 ⟨a, hlt⟩
  intro n
  obtain ⟨k | i, hi⟩ := hc n
  · exact ⟨.inl k, hi⟩
  exact ⟨.inr ⟨i.val, lt_trans i.property hlt⟩, hi⟩

/-- Every countable list of generators has appeared by some stage.
The array task can be scheduled beyond that stage. -/
theorem Complete.after (h : Complete f) {b : ℕ → Set D} (hb : ∀ n, b n ∈ family f)
    (s : ℕ → Set D) :
    ∃ a, Covered (before f a) b ∧ Works (before f a) (.inr s) (f a) := by
  obtain ⟨i⟩ := nonempty_index
  choose j hj using show ∀ n, ∃ j, generators f j = b n from hb
  obtain ⟨a, hc, hw⟩ := h (.inr s) fun n ↦ Sum.elim (fun _ ↦ i) id (j n)
  refine ⟨a, fun n ↦ ?_, hw⟩
  rw [← hj]
  have hn := hc n
  generalize j n = l at hn ⊢
  cases l with
  | inl k => exact ⟨.inl k, Subset.rfl⟩
  | inr k =>
    have hkn : k < a := by simpa using hn
    exact ⟨.inr ⟨k, hkn⟩, Subset.rfl⟩

/-- Under 𝔟 = 𝔠 the initial rows can be extended to a family
satisfying the thinning obstruction on all its distinct generators. -/
theorem exists_thin_family (h : boundingNumber = 𝔠) :
    ∃ F : Set (Set D), ThinFamily F := by
  obtain ⟨f, hv, hc⟩ := schedule h
  refine ⟨family f, fun n ↦ ⟨.inl n, rfl⟩, hv.ad, hc.tall, ?_⟩
  intro b hi hb s hs
  obtain ⟨a, ha, hw⟩ := hc.after hb s
  let G := generators (before f a)
  have hf (j) : ∀ᶠ n in atTop, (s n ∩ G j).Finite := by
    obtain ⟨N, hN⟩ := ((finite_singleton (G j)).preimage hi.injOn).bddAbove
    filter_upwards [eventually_gt_atTop N] with n hn
    have hne : b n ≠ G j := fun he ↦ hn.not_ge (hN he)
    exact (hv.ad _ (hb n) _ (mem_of_earlier a j) hne).subset
      (inter_subset_inter (hs n).1 Subset.rfl)
  obtain ⟨ht, hp⟩ := hw.2.2 (fun n ↦ (hs n).2) hf
  have hcov : Covered (before f a) (f a).cells := by
    intro n
    obtain ⟨j, hj⟩ := ha n
    exact ⟨j, (ht n).1.trans ((hs n).1.trans hj)⟩
  exact ⟨_, ht, fun C hC hsub ↦ misses_row hC fun B hB ↦
    hv.protect a hcov hp B (hsub hB)⟩

/-- One can take a genuine MAD family, with every member infinite. -/
theorem exists_mad (h : boundingNumber = 𝔠) :
    ∃ F : Set (Set D), ThinFamily F ∧ ∀ A ∈ F, A.Infinite := by
  obtain ⟨F, hf⟩ := exists_thin_family h
  let G := {A ∈ F | A.Infinite}
  have hg : G ⊆ F := fun _ ha ↦ ha.1
  refine ⟨G, ⟨fun n ↦ ⟨hf.rows n, row_infinite n⟩,
    fun A ha B hb ↦ hf.ad A (hg ha) B (hg hb), ?_, ?_⟩, fun _ ha ↦ ha.2⟩
  · intro Y hy
    obtain ⟨B, hb, he⟩ := hf.tall Y hy
    exact ⟨B, ⟨hb, he.mono inter_subset_right⟩, he⟩
  intro b hi hb s hs
  obtain ⟨t, ht, hc⟩ := hf.escape b hi (fun n ↦ hg (hb n)) s hs
  exact ⟨t, ht, fun C hC hc' ↦ hc C hC (hc'.trans hg)⟩

end TopologyByExample.Alpha.Transversal.Sparse
