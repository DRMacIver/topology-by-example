/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SparseTwin023

/-!
# A Bernstein set including prescribed countably many points

During the paired Bernstein construction avoid the prescribed points.
Add those points back at the end. Every uncountable closed set has a
witness on each side which is outside the prescribed set.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.MichaelMaps.Restriction

open Cardinal BernsteinUncountableClosed

/-- Split all uncountable closed subsets of the real line after removing
the prescribed countable set. -/
theorem bernstein_extension {D : Set ℝ} (hd : D.Countable) :
    ∃ B : Set ℝ, D ⊆ B ∧ ∀ C : Set ℝ, IsClosed C → ¬C.Countable →
      (C ∩ (B \ D)).Nonempty ∧ (C ∩ Bᶜ).Nonempty := by
  let G (i : BernsteinRecursion.Index) := (enumeration i).val \ D
  have hg (i) : #(G i) = continuum := by
    have hi := cardinal_member (enumeration i)
    exact (mk_sdiff_eq_left (show (enumeration i).val.Infinite from fun hf ↦
      (enumeration i).property.2 hf.countable)
      (hd.le_aleph0.trans_lt (aleph0_lt_continuum.trans_eq hi.symm))).trans hi
  let p := BernsteinRecursion.pairs G hg
  let B := D ∪ range fun i ↦ (p i).1
  refine ⟨B, subset_union_left, fun C hc hu ↦ ?_⟩
  obtain ⟨i, hi⟩ := enumeration.surjective ⟨C, hc, hu⟩
  have he : G i = C \ D := by unfold G; rw [hi]
  have h₁ : (p i).1 ∈ C \ D := he.subset (BernsteinRecursion.pairs_spec G hg i).1
  have h₂ : (p i).2 ∈ C \ D := he.subset (BernsteinRecursion.pairs_spec G hg i).2.1
  refine ⟨⟨(p i).1, h₁.1, Or.inr (mem_range_self i), h₁.2⟩,
    ⟨(p i).2, h₂.1, fun hx ↦ ?_⟩⟩
  rcases hx with hx | hx
  · exact h₂.2 hx
  · exact (BernsteinRecursion.disjoint_ranges G hg).le_bot ⟨hx, mem_range_self i⟩

end TopologyByExample.MichaelMaps.Restriction
