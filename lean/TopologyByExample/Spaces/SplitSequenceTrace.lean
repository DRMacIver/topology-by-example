/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Refinements
public import Mathlib.Topology.DiscreteSubset

/-!
# Closed discrete traces on separable subspaces

A point-countable refinement of open sets meeting the given closed
discrete set at most once yields the countability assertion.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.SplitSequences

open Set

/-- A closed discrete subset meets the closure of a countable set only
countably often in a meta-Lindelöf space. -/
theorem discrete_trace {Y : Type*} [TopologicalSpace Y] [h : MetaLindelofSpace Y]
    {D T : Set Y} (hc : IsClosed D) (hd : IsDiscrete D) (ht : T.Countable) :
    (D ∩ closure T).Countable := by
  let U := {V : Set Y | IsOpen V ∧ (V ∩ D).Subsingleton}
  have hu : ⋃₀ U = univ := by
    refine eq_univ_of_forall fun p ↦ ?_
    by_cases hp : p ∈ D
    · obtain ⟨V, hv, he⟩ := isDiscrete_iff_forall_mem_exists_isOpen.mp hd p hp
      have hsub : (V ∩ D).Subsingleton := he.symm ▸ subsingleton_singleton
      exact ⟨V, ⟨hv, hsub⟩, (show p ∈ V ∩ D from he.symm ▸ mem_singleton p).1⟩
    exact ⟨Dᶜ, ⟨hc.isOpen_compl, fun _ hx ↦ (hx.1 hx.2).elim⟩, hp⟩
  obtain ⟨V, hv, hf⟩ := h.refineCover U (fun _ h ↦ h.1) hu
  let W := ⋃ t ∈ T, {v ∈ V 0 | t ∈ v}
  have hw : W.Countable := ht.biUnion fun t _ ↦ hf t
  have hs : ∀ v ∈ W, (v ∩ D).Countable := by
    intro v h
    obtain ⟨_, _, hm, _⟩ := mem_iUnion₂.mp h
    obtain ⟨u, ho, hsub⟩ := (hv 0).refines _ hm
    exact (ho.2.anti (inter_subset_inter hsub Subset.rfl)).finite.countable
  refine (hw.biUnion hs).mono ?_
  rintro p ⟨hp, hpt⟩
  obtain ⟨v, hm, hpv⟩ := Refinements.member (hv 0).cover p
  obtain ⟨t, htv, hmt⟩ := mem_closure_iff.mp hpt v ((hv 0).isOpen _ hm) hpv
  exact mem_iUnion₂.mpr ⟨v, mem_iUnion₂.mpr ⟨t, hmt, hm, htv⟩, hpv, hp⟩

end TopologyByExample.SplitSequences
