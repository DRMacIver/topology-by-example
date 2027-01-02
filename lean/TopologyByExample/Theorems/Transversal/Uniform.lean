/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Splitting.Uniform
import all TopologyByExample.Theorems.AlphaBreaks
import all TopologyByExample.Theorems.AlphaRowIdeals
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.Transversal.Network
import all TopologyByExample.Theorems.Transversal.Tests
import all TopologyByExample.Theorems.AlphaCsNetwork

/-!
# A single thinning for all partial transversals

Make row i homogeneous in the first i members of a countable
cs*-network. On any set of indices admitting a convergent transversal,
the union of the corresponding thinned rows converges. In particular
all three row ideals agree on this thinning.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter Topology

namespace TopologyByExample.Alpha.Transversal

variable {X : Type*} {s : ℕ → Set X}

private theorem homogeneous {S : Set X} (hs : S.Infinite) (v : ℕ → Set X) (i : ℕ) :
    ∃ T ⊆ S, T.Infinite ∧ ∀ j < i, T ⊆ v j ∨ Disjoint T (v j) := by
  induction i with
  | zero => exact ⟨S, Subset.rfl, hs, by simp⟩
  | succ i ih =>
    obtain ⟨T, ht, hi, hh⟩ := ih
    have ex : ∃ R ⊆ T, R.Infinite ∧ (R ⊆ v i ∨ Disjoint R (v i)) := by
      by_cases hin : (T ∩ v i).Infinite
      · exact ⟨_, inter_subset_left, hin, .inl inter_subset_right⟩
      exact ⟨T \ v i, sdiff_subset, (hi.sdiff (not_infinite.mp hin)).mono
        (fun z (hz : z ∈ T \ (T ∩ v i)) ↦ ⟨hz.1, fun hm ↦ hz.2 ⟨hz.1, hm⟩⟩),
        .inr disjoint_sdiff_left⟩
    obtain ⟨R, hr, hin, he⟩ := ex
    refine ⟨R, hr.trans ht, hin, fun j hj ↦ ?_⟩
    rcases (Nat.le_of_lt_succ hj).eq_or_lt with rfl | hlt
    · exact he
    exact (hh j hlt).imp hr.trans fun hd ↦ hd.mono_left hr

variable [TopologicalSpace X] {x : X} {D : Set X} {L : Set (Set X)}

/-- Simultaneous uniformisation. After thinning once, a convergent
transversal through any subfamily forces convergence of its union. -/
theorem NetworkOn.uniform (hw : NetworkOn x D L) (hl : L.Countable)
    (hs : Rows x s) (hd : Pairwise (Disjoint on s)) (her : ∀ i, s i ⊆ D) :
    ∃ t : ℕ → Set X, (∀ i, t i ⊆ s i) ∧ (∀ i, (t i).Infinite) ∧
      ∀ I ∈ rowIdeal .hit x t, Converges x (⋃ i ∈ I, t i) := by
  obtain ⟨v, he⟩ := (hl.insert ∅).exists_eq_range (insert_nonempty _ _)
  choose t ht hi hh using fun i ↦ homogeneous (hs i).2.1 v i
  refine ⟨t, ht, hi, hw.tests.uniform_of_homogeneous hs hd her ht ?_⟩
  intro W hW
  obtain ⟨j, rfl⟩ := show W ∈ range v from he ▸ mem_insert_of_mem _ hW
  exact (eventually_gt_atTop j).mono fun i hij ↦ hh i j hij

/-- On the same thinning the three row ideals are equal. -/
theorem NetworkOn.coincide (hw : NetworkOn x D L) (hl : L.Countable)
    (hs : Rows x s) (hd : Pairwise (Disjoint on s)) (her : ∀ i, s i ⊆ D) :
    ∃ t : ℕ → Set X, (∀ i, t i ⊆ s i) ∧ (∀ i, (t i).Infinite) ∧
      ∀ q, rowIdeal q x t = rowIdeal .hit x t := by
  obtain ⟨t, ht, hi, hu⟩ := hw.uniform hl hs hd her
  have hr : Rows x t := fun i ↦ ⟨(hs i).1.mono (ht i), hi i, (hs i).2.2.subset (ht i)⟩
  exact ⟨t, ht, hi, coincide_of_uniform hr hu⟩

end TopologyByExample.Alpha.Transversal
