/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ThinDeletionNowhere
public import TopologyByExample.Spaces.ThinDeletionThreshold
public import TopologyByExample.Theorems.DenseSets

/-!
# Nodec and countable tightness

A large nowhere dense set with one well-chosen point removed
fails to be closed even in the refined topology.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.ThinDeletion

open Cardinal IdealRefinement

variable {X : Type} [TopologicalSpace X] {κ : Cardinal.{0}}

theorem nodec (h : ∀ N : Set X, IsNowhereDense N → #N ≤ max ℵ₀ κ) :
    NodecSpace (Space X κ) := by
  intro A ha
  let E := toBase '' A
  have he : toBase ⁻¹' E = A := preimage_image_eq _ toBase.injective
  rw [← he] at ha ⊢
  have hn := nowhere_iff.mp ha
  exact isClosed_of_mem (J := ideal X κ) ⟨hn, h _ hn⟩

theorem nodec_iff [HereditarilyLindelofSpace X] :
    NodecSpace (Space X κ) ↔ ∀ N : Set X, IsNowhereDense N → #N ≤ max ℵ₀ κ := by
  refine ⟨fun h N hn ↦ ?_, nodec⟩
  by_contra! hs
  obtain ⟨p, -, hp⟩ := condensation (le_max_left _ _) hs
  have hc := h _ (nowhere_iff.mpr (hn.mono (sdiff_subset (t := {p}))))
  let q : Space X κ := toBase.symm p
  have hq : q ∈ closure (toBase ⁻¹' (N \ {p})) := closure_iff.mpr
    (.inr fun V hv hx he ↦ (hp V hv hx).not_ge (mem_ideal.mp he).2)
  exact (closure_minimal Subset.rfl hc hq).2 rfl

theorem nodec_tight [SecondCountableTopology X] :
    NodecSpace (Space X κ) ↔ CountablyTightSpace (Space X κ) :=
  nodec_iff.trans tight_iff.symm

theorem nodec_bound [PolishSpace X] [Uncountable X] : NodecSpace (Space X κ) ↔ 𝔠 ≤ κ :=
  nodec_tight.trans tightness_bound

end TopologyByExample.ThinDeletion
