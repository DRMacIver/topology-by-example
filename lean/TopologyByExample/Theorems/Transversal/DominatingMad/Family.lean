/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.DominatingMad.Protect
import all TopologyByExample.Spaces.LeafBundle013

/-!
# The maximal almost disjoint family on the grid

A countable list of generators appears before a later array request.
The resulting obstruction persists against every finite union.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter

namespace TopologyByExample.Alpha.Transversal.DominatingMad

open TopologyByExample.Alpha.Matrix
open CardinalCharacteristics
open Cardinal hiding univ
open Sparse (Request Step generators)

variable {f : Index → Step}

theorem Valid.ad (h : Valid f) :
    ∀ A ∈ family f, ∀ B ∈ family f, A ≠ B → (A ∩ B).Finite := by
  have hs (a : Index) := (h a).choose_spec.1
  rintro _ ⟨n | a, rfl⟩ _ ⟨m | b, rfl⟩ hn
  · apply finite_empty.subset
    intro x hx
    exact (hn (congrArg row ((show x.1 = n from hx.1).symm.trans hx.2))).elim
  · rw [inter_comm]
    exact hs b _ (rows_before f b (mem_range_self n))
  · exact hs a _ (rows_before f a (mem_range_self m))
  rcases lt_trichotomy a b with hlt | rfl | hlt
  · rw [inter_comm]
    exact hs b _ (member_before f hlt)
  · exact (hn rfl).elim
  exact hs a _ (member_before f hlt)

private theorem nonempty_index : Nonempty Index := by
  rw [← mk_ne_zero_iff, cardinal_index]
  exact ne_of_gt (aleph0_pos.trans_le aleph0_le_continuum)

theorem Complete.tall (h : Complete f) (Y : Set D) (hy : Y.Infinite) :
    ∃ B ∈ family f, (Y ∩ B).Infinite := by
  obtain ⟨i⟩ := nonempty_index
  obtain ⟨a, -, ht⟩ := h (.inl Y) (fun _ ↦ i)
  by_contra! hn
  exact ht.2.2 hy (fun B hb ↦ hn B (before_subset f a hb)) (hn _ ⟨.inr a, rfl⟩)

/-- Schedule an array once all the listed generators are present. -/
theorem Complete.after (h : Complete f) {b : ℕ → Set D}
    (hb : ∀ n, b n ∈ family f) (s : ℕ → Set D) :
    ∃ a, (∀ n, b n ∈ family (before f a)) ∧ Works (before f a) (.inr s) (f a) := by
  obtain ⟨i⟩ := nonempty_index
  choose j hj using show ∀ n, ∃ j, generators f j = b n from hb
  obtain ⟨a, hc, hw⟩ := h (.inr s) fun n ↦ Sum.elim (fun _ ↦ i) id (j n)
  refine ⟨a, fun n ↦ ?_, hw⟩
  rw [← hj]
  have hn := hc n
  generalize j n = l at hn ⊢
  cases l with
  | inl k => exact ⟨.inl k, rfl⟩
  | inr k => exact member_before f (show k < a from hn)

/-- The resulting family on the grid has the thinning property. -/
theorem thin_family (hv : Valid f) (hc : Complete f) : Sparse.ThinFamily (family f) := by
  refine ⟨fun n ↦ ⟨.inl n, rfl⟩, hv.ad, hc.tall, ?_⟩
  intro b hi hb s hs
  obtain ⟨a, ha, hw⟩ := hc.after hb s
  have hf (B) (hB : B ∈ family (before f a)) : ∀ᶠ n in atTop, (s n ∩ B).Finite := by
    obtain ⟨N, hN⟩ := ((finite_singleton B).preimage hi.injOn).bddAbove
    filter_upwards [eventually_gt_atTop N] with n hn
    have hne : b n ≠ B := fun he ↦ hn.not_ge (hN he)
    exact (hv.ad _ (hb n) _ (before_subset f a hB) hne).subset
      (inter_subset_inter (hs n).1 Subset.rfl)
  obtain ⟨he, ht, hp⟩ := hw.2.2 (fun n ↦ (hs n).2) hf
  have hcov (n) : ∃ B ∈ family (before f a), (f a).cells n ⊆ B :=
    ⟨b n, ha n, (ht n).1.trans (hs n).1⟩
  exact ⟨_, ht, fun C hC hsub ↦ (hv.protect hcov he hp C hC hsub).nonempty⟩

/-- If the dominating number equals the continuum, a maximal almost disjoint
family on the grid can contain all standard rows and admit thinnings
escaping every finite union of generators. -/
theorem exists_mad (h : dominatingNumber = 𝔠) :
    ∃ F : Set (Set D), Sparse.ThinFamily F ∧ ∀ A ∈ F, A.Infinite := by
  obtain ⟨f, hv, hc⟩ := schedule h
  have hf := thin_family hv hc
  let G := {A ∈ family f | A.Infinite}
  have hg : G ⊆ family f := fun _ ha ↦ ha.1
  refine ⟨G, ⟨fun n ↦ ⟨hf.rows n, row_infinite n⟩,
    fun A ha B hb ↦ hf.ad A (hg ha) B (hg hb), ?_, ?_⟩, fun _ ha ↦ ha.2⟩
  · intro Y hy
    obtain ⟨B, hb, he⟩ := hf.tall Y hy
    exact ⟨B, ⟨hb, he.mono inter_subset_right⟩, he⟩
  intro b hi hb s hs
  obtain ⟨t, ht, hmiss⟩ := hf.escape b hi (fun n ↦ hg (hb n)) s hs
  exact ⟨t, ht, fun C hC hc' ↦ hmiss C hC (hc'.trans hg)⟩

end TopologyByExample.Alpha.Transversal.DominatingMad
