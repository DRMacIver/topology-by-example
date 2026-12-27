/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LeftExtraFirstHit

/-!
# Shrinking intervals while preserving two colours

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function Filter

namespace TopologyByExample.LeftDeletion.Line

variable {I : Rule} {f : Line I → ℕ} {a b : Line I}

theorem shrink_colour (hf : ∀ k, IsClosed {x | f x = k}) (hab : a.val ≤ b.val)
    (he : f a ≠ f b) (n : ℕ) :
    ∃ x y : Line I, x.val ≤ y.val ∧ f x ≠ f y ∧ Icc x.val y.val ⊆ Icc a.val b.val ∧
      ∀ z : Line I, z.val ∈ Icc x.val y.val → f z ≠ n := by
  let S : Set (Line I) := val ⁻¹' Icc a.val b.val
  have hx : ∃ x ∈ S, f x ≠ n ∧ f x ≠ f b := by
    by_cases h : f a = n
    · subst n
      have hc : IsPreconnected S := interval ordConnected_Icc
      obtain ⟨x, hs, hx, hx'⟩ := hc _ _ (hf (f a)).isOpen_compl (hf (f b)).isOpen_compl
        (fun t _ ↦ or_iff_not_imp_left.mpr fun h' e ↦ he
          ((not_not.mp (show ¬f t ≠ f a from h')).symm.trans e))
        ⟨b, right_mem_Icc.mpr hab, he.symm⟩ ⟨a, left_mem_Icc.mpr hab, he⟩
      exact ⟨x, hs, hx, hx'⟩
    exact ⟨a, left_mem_Icc.mpr hab, h, he⟩
  obtain ⟨x, hxs, hx, hx'⟩ := hx
  by_cases hn : ∃ z : Line I, z.val ∈ Icc x.val b.val ∧ f z = n
  · obtain ⟨z, hzs, hz⟩ := hn
    obtain ⟨y, hy, hy', ht⟩ := first_hit hf hx hzs.1 hz
    exact ⟨x, y, hy.1, hy', Icc_subset_Icc hxs.1 (hy.2.trans hzs.2), ht⟩
  exact ⟨x, b, hxs.2, hx', Icc_subset_Icc_left hxs.1, fun z h e ↦ hn ⟨z, h, e⟩⟩

end TopologyByExample.LeftDeletion.Line
