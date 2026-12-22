/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianMarkedSupport
public import TopologyByExample.Theorems.ArtinianMarkedMotionComponents
import TopologyByExample.Theorems.ProjectionGroupCrossing
import TopologyByExample.Theorems.ProjectionGroupConnectedOperations

/-!
# The exchange of two copies of a connected rigid space

Taking two copies supplies a fixed-point-free motion without
changing the existence of a nonempty countable closed set.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Function
open Cardinal hiding univ

namespace TopologyByExample.MarkedFibres.Moving

open InfiniteBase

universe u

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
  {P : X → Prop} {A B H D C : Prop}


open IndependentProjection

/-- The exchange has no fixed points and the sum retains the test for
a countable closed subset. -/
theorem doubled [PreconnectedSpace X] [RigidSpace X] (hn : ¬HasClosedPoint X) :
    FiniteHomeomorphismGroup (X ⊕ X) ∧ AbelianHomeomorphismGroup (X ⊕ X) ∧
    ¬HomeomorphismFixedPointProperty (X ⊕ X) ∧ ¬HasClosedPoint (X ⊕ X) ∧
    ((∀ S : Set (X ⊕ X), IsClosed S → S.Nonempty → ¬S.Countable) ↔
      ∀ S : Set X, IsClosed S → S.Nonempty → ¬S.Countable) := by
  have : Subsingleton (X ≃ₜ X) := ⟨fun e d ↦ (RigidSpace.out e).trans (RigidSpace.out d).symm⟩
  have hf : FiniteHomeomorphismGroup X := ⟨inferInstance⟩
  refine ⟨(finiteHomeomorphismGroup_sum_iff_of_connected (Or.inl inferInstance)).mpr ⟨hf, hf⟩,
    abelianHomeomorphismGroup_sum_of_rigid, ?_, ?_, ?_⟩
  · intro h
    obtain ⟨x | x, hx⟩ := h.out (Homeomorph.sumComm X X)
    · exact absurd hx (by simp)
    exact absurd hx (by simp)
  · intro h
    obtain ⟨x | x, hx⟩ := h.exists_isClosed
    · apply hn
      refine ⟨x, ?_⟩
      have ho := hx.preimage continuous_inl
      rw [show (Sum.inl : X → X ⊕ X) ⁻¹' {Sum.inl x} = {x} by ext; simp] at ho
      exact ho
    apply hn
    refine ⟨x, ?_⟩
    have ho := hx.preimage continuous_inr
    rw [show (Sum.inr : X → X ⊕ X) ⁻¹' {Sum.inr x} = {x} by ext; simp] at ho
    exact ho
  constructor
  · intro h S hs hu hc
    exact h _ (IsClosedEmbedding.inl.isClosedMap S hs) (hu.image Sum.inl) (hc.image _)
  rintro h S hs ⟨x | x, hx⟩ hc
  · exact h _ (hs.preimage continuous_inl) ⟨x, hx⟩ (hc.preimage Sum.inl_injective)
  exact h _ (hs.preimage continuous_inr) ⟨x, hx⟩ (hc.preimage Sum.inr_injective)

end TopologyByExample.MarkedFibres.Moving
