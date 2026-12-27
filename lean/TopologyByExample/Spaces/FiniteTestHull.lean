/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FiniteTestSamples

/-!
# Closing the countable set of tests

Close under choices for finite sets of tests by countably many steps.
Every finite subset of the union occurs at one stage.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FiniteTests.Data

open Set

variable (D : Data)

open Space

variable {D}

theorem SmallColumns.hull (hc : D.SmallColumns) (h : D.Y → Finset D.I)
    (A : Set D.Y) :
    ∃ L : Set D.I, L.Countable ∧ ∀ J : Set D.I, J.Finite → J ⊆ L → D.Samples h A J L := by
  classical
  choose! B hb he using fun j hj ↦ hc.samples h A (J := j) hj
  let step (L : Set D.I) := L ∪ ⋃ J ∈ {s : Set D.I | s.Finite ∧ s ⊆ L}, B J
  let T (n : ℕ) := Nat.rec (motive := fun _ ↦ Set D.I) ∅ (fun _ L ↦ step L) n
  have hm : Monotone T := monotone_nat_of_le_succ fun _ ↦ subset_union_left
  have ct (n : ℕ) : (T n).Countable := by
    induction n with
    | zero => exact countable_empty
    | succ n ih =>
      exact ih.union ((countable_ofPred_finite_subset ih).biUnion fun J hj ↦ hb _ hj.1)
  refine ⟨⋃ n, T n, countable_iUnion ct, fun J hj hl ↦ ?_⟩
  obtain ⟨I, hi, hs⟩ := finite_subset_iUnion hj hl
  obtain ⟨n, hn⟩ := hi.bddAbove
  have hsub : J ⊆ T n := hs.trans (iUnion₂_subset fun m hh ↦ hm (hn hh))
  intro z x hx hh
  obtain ⟨y, hy, hu, hy'⟩ := he _ hj z x hx hh
  refine ⟨y, hy, hu.trans ?_, hy'⟩
  intro i hi
  exact mem_iUnion.mpr ⟨n + 1, Or.inr (mem_iUnion₂.mpr ⟨J, ⟨hj, hsub⟩, hi⟩)⟩

end TopologyByExample.FiniteTests.Data
