/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompleteProperties
public import TopologyByExample.Theorems.PseudocompactCovers
import Mathlib.Topology.UniformSpace.Uniformizable

/-!
# Completeness and pseudocompactness

A uniformity failing total boundedness would provide infinitely many nonempty
locally finite open sets around a separated sequence.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology Filter

namespace TopologyByExample.ForbiddenTriples

universe u

private theorem total (X : Type u) [UniformSpace X] [PseudocompactSpace X] :
    TotallyBounded (univ : Set X) := by
  intro V hV
  by_contra h
  have hex (t : Finset X) (_ht : ∀ x ∈ t, True) :
      ∃ y : X, True ∧ ∀ x ∈ t, (y, x) ∉ V := by
    by_contra! h'
    exact h ⟨t, t.finite_toSet, fun y _ ↦ by
      obtain ⟨x, hx, hxy⟩ := h' y trivial
      exact mem_iUnion₂.mpr ⟨x, hx, hxy⟩⟩
  obtain ⟨f, _, hf⟩ := exists_seq_of_forall_finset_exists (fun _ : X ↦ True)
    (fun x y ↦ (y, x) ∉ V) hex
  obtain ⟨W, hw, hww⟩ := comp_mem_uniformity_sets hV
  obtain ⟨U, hu, ho, hs, huu⟩ := comp_open_symm_mem_uniformity_sets hw
  let B := fun n ↦ SetRel.ball U (f n)
  have hloc : LocallyFinite B := by
    intro x
    refine ⟨SetRel.ball U x, SetRel.ball_mem_nhds x hu, ?_⟩
    have hle (m n : ℕ) (hm : (B m ∩ SetRel.ball U x).Nonempty)
        (hn : (B n ∩ SetRel.ball U x).Nonempty) : n ≤ m := by
      obtain ⟨a, ha, hxa⟩ := hm
      obtain ⟨b, hb, hxb⟩ := hn
      exact le_of_not_gt fun hlt ↦ hf m n hlt (hww
        ⟨x, huu ⟨b, SetRel.symm U hb, hxb⟩, huu ⟨a, SetRel.symm U hxa, ha⟩⟩)
    exact Set.Subsingleton.finite fun _ hm _ hn ↦ le_antisymm (hle _ _ hn hm) (hle _ _ hm hn)
  have hfin := finite_nonempty_locallyFinite_open hloc fun n ↦ UniformSpace.isOpen_ball _ ho
  apply infinite_univ (α := ℕ)
  exact hfin.subset fun n _ ↦ ⟨f n, mem_of_mem_nhds (SetRel.ball_mem_nhds _ hu)⟩

/-- A complete compatible uniformity on a pseudocompact space gives compactness. -/
theorem f9_1 (X : Type u) [TopologicalSpace X] (h : DieudonneCompleteSpace X)
    (hp : PseudocompactSpace X) (hn : ¬CompactSpace X) : False := by
  obtain ⟨u, ht, hc⟩ := h.out
  cases ht
  let := u
  exact hn (isCompact_univ_iff.mp ((total X).isCompact_of_isClosed isClosed_univ))

end TopologyByExample.ForbiddenTriples
