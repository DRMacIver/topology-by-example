/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.PSpaces
public import TopologyByExample.Theorems.SmallClasses
import Mathlib.Tactic.TypeStar

/-!
# Anticompact radial spaces are P-spaces

A radial anticompact space is a P-space; no separation axiom is needed. Let `x` lie in a
countable intersection `s` of open sets and in the closure of its complement. A well-ordered
subset `S` of the complement converges to `x`, so each of the open sets contains a final segment
of `S`. If the final segments have a common point, that point lies in `s`. Otherwise their
starting points are cofinal in `S`, and a sequence of them tends to infinity in `S` and to `x` in
the space. Its range together with `x` is compact, hence finite, so the sequence is bounded in
`S`, which contradicts its tending to infinity.

## Main results

* `TopologyByExample.AnticompactSpace.pSpace_of_radialSpace`

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- A radial anticompact space is a P-space. -/
theorem AnticompactSpace.pSpace_of_radialSpace [AnticompactSpace X] [RadialSpace X] :
    PSpace X where
  isOpen_of_isGδ s hs := by
    obtain ⟨T, hTo, hTc, rfl⟩ := hs
    rw [← isClosed_compl_iff, ← closure_subset_iff_isClosed]
    intro x hx
    by_contra hxs
    rw [mem_compl_iff, not_not] at hxs
    obtain ⟨S, _, _, _, hSA, hS⟩ := RadialSpace.out _ x hx
    have h1 : ∀ U ∈ T, ∃ a : S, ∀ b ≥ a, (b : X) ∈ U := fun U hU ↦
      eventually_atTop.1 (hS.eventually ((hTo U hU).mem_nhds (hxs U hU)))
    choose! a ha using h1
    by_cases hb : ∃ b : S, ∀ U ∈ T, a U ≤ b
    · obtain ⟨b, hb⟩ := hb
      exact hSA b.property fun U hU ↦ ha U hU b (hb U hU)
    · push Not at hb
      let C : Set S := a '' T
      have : Countable C := (hTc.image a).to_subtype
      have : Nonempty C := by
        obtain ⟨U, hU, -⟩ := hb (Classical.arbitrary S)
        exact ⟨⟨a U, mem_image_of_mem a hU⟩⟩
      have hincl : Tendsto (Subtype.val : C → S) atTop atTop :=
        tendsto_atTop_atTop_of_monotone (fun _ _ h ↦ h) fun b ↦ by
          obtain ⟨U, hU, hbU⟩ := hb b
          exact ⟨⟨a U, mem_image_of_mem a hU⟩, hbU.le⟩
      obtain ⟨u, hu⟩ := (atTop : Filter C).exists_seq_tendsto
      let v : ℕ → S := fun n ↦ (u n : S)
      have hv : Tendsto v atTop atTop := hincl.comp hu
      have hfin : (range fun n ↦ (v n : X)).Finite :=
        (AnticompactSpace.finite_of_isCompact _ (hS.comp hv).isCompact_insert_range).subset
          (subset_insert x _)
      have hfin' : (range v).Finite := by
        refine Set.Finite.of_finite_image ?_ Subtype.val_injective.injOn
        rwa [← range_comp]
      obtain ⟨b, hb'⟩ := hfin'.bddAbove
      obtain ⟨U, hU, hbU⟩ := hb b
      obtain ⟨n, hn⟩ := (hv.eventually (eventually_ge_atTop (a U))).exists
      exact (hn.trans (hb' (mem_range_self n))).not_gt hbU

end TopologyByExample
