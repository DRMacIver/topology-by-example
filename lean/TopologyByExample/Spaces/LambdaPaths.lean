/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.RealStoneCechSequences
public import TopologyByExample.Spaces.LambdaRemainder
public import TopologyByExample.Spaces.LambdaLargeSubspace
public import TopologyByExample.Theorems.ArcConnectedness

/-!
# Paths cannot leave the real subspace of Λ

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Topology
namespace TopologyByExample.GillmanJerisonLambda

/-- The real subspace of Λ is sequentially closed. -/
theorem isSeqClosed_range_real : IsSeqClosed (range real) := by
  rw [← preimage_range_real_unit]
  exact isSeqClosed_real_stoneCech.preimage isEmbedding_inclusion.continuous.seqContinuous

/-- A map from a connected sequential space that meets the real subspace stays in it. -/
theorem map_mem_real_of_connected_sequential {X : Type*} [TopologicalSpace X]
    [PreconnectedSpace X] [SequentialSpace X] {f : X → GillmanJerisonLambda}
    (hf : Continuous f) {x : X} (hx : f x ∈ range real) (y : X) : f y ∈ range real := by
  have hc : IsClopen (f ⁻¹' range real) :=
    ⟨(isSeqClosed_range_real.preimage hf.seqContinuous).isClosed,
      isOpen_range_real.preimage hf⟩
  have he := hc.eq_univ ⟨x, hx⟩
  change y ∈ f ⁻¹' range real
  rw [he]
  trivial

/-- Any point joined by a path to a real point is itself real. -/
theorem joined_real_mem {x : ℝ} {p : GillmanJerisonLambda} (h : Joined (real x) p) :
    p ∈ range real := by
  obtain ⟨γ⟩ := h
  have hzero : γ 0 ∈ range real := by simp
  have hone := map_mem_real_of_connected_sequential γ.continuous hzero 1
  simpa using hone

/-- The retained nonreal points prevent path connectedness of Λ. -/
theorem not_pathPreconnectedSpace : ¬PathPreconnectedSpace GillmanJerisonLambda := by
  intro h
  have hs : Function.Surjective real := fun p ↦
    joined_real_mem (h.joined (real 0) p)
  apply not_cardinalityContinuum
  exact (Cardinal.mk_congr (Equiv.ofBijective real ⟨isEmbedding_real.injective, hs⟩)).symm.trans
    Cardinal.mk_real

/-- Λ is not injectively path connected. -/
theorem not_injectivelyPathConnectedSpace : ¬InjectivelyPathConnectedSpace GillmanJerisonLambda
    := by
  intro h
  let := h
  exact not_pathPreconnectedSpace inferInstance

/-- Λ is not locally path connected. -/
theorem not_locallyPathConnectedSpace : ¬LocallyPathConnectedSpace GillmanJerisonLambda := by
  intro h
  let := h
  exact not_pathPreconnectedSpace pathPreconnectedSpace_of_locallyPathConnectedSpace

/-- Λ is not locally injectively path connected. -/
theorem not_locallyInjectivelyPathConnectedSpace : ¬LocallyInjectivelyPathConnectedSpace
    GillmanJerisonLambda := by
  intro h
  let := h
  exact not_locallyPathConnectedSpace inferInstance

end TopologyByExample.GillmanJerisonLambda
