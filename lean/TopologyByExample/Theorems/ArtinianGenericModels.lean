/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianGenericArms
public import TopologyByExample.Theorems.ArtinianGenericDimension
public import TopologyByExample.Theorems.ArtinianGenericFixed

/-!
# Artinian models with a finite rigid lower summand

A finite rigid lower summand with a generic point serves two arms.
It supplies a cut exactly in the one-point case. The upper part
determines cardinality, compactness, coherence and group action.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.GenericRoot

open ArtinianEnds End

universe u

open MarkedFibres.InfiniteBase
open ChainAttachment (Stabilizers)
open Cardinal hiding univ

/-- Simultaneous tests for two arms above a finite rigid lower part with
a generic point. In particular the lower part can be a chain of length
one or two. -/
theorem properties (Z U V : Type u) [TopologicalSpace Z] [TopologicalSpace U]
    [TopologicalSpace V] [Finite Z] [Nonempty Z] [T0Space Z] [RigidSpace Z]
    [HasGenericPoint Z] [Nonempty U] [Nonempty V] [Infinite (U ⊕ V)] [T0Space U]
    [T0Space V] [ArtinianSpace U] [ArtinianSpace V] :
    ArtinianSpace (End Z (U ⊕ V)) ∧ T0Space (End Z (U ⊕ V)) ∧
    #(End Z (U ⊕ V)) = #(U ⊕ V) ∧ HasGenericPoint (End Z (U ⊕ V)) ∧
    ¬NormalSpace (End Z (U ⊕ V)) ∧
    (PseudonormalSpace (End Z (U ⊕ V)) ↔
      (∀ K : Set U, IsClosed K → K.Nonempty → ¬K.Countable) ∧
      (∀ K : Set V, IsClosed K → K.Nonempty → ¬K.Countable)) ∧
    (CollectionwiseHausdorffSpace (End Z (U ⊕ V)) ↔ Subsingleton (closedPoints (U ⊕ V))) ∧
    (DimAtMostOneSpace (End Z (U ⊕ V)) ↔ UltraconnectedSpace U ∧ UltraconnectedSpace V) ∧
    (HasCutPoint (End Z (U ⊕ V)) ↔ Subsingleton Z) ∧ IsolatedCuts (End Z (U ⊕ V)) ∧
    (LocallyFiniteSpace (End Z (U ⊕ V)) ↔ LocallyFiniteSpace (U ⊕ V)) ∧
    (LocallyCountableSpace (End Z (U ⊕ V)) ↔ LocallyCountableSpace (U ⊕ V)) ∧
    (CompactSpace (End Z (U ⊕ V)) ↔ CompactSpace (U ⊕ V)) ∧
    (CountablyCompactSpace (End Z (U ⊕ V)) ↔ CountablyCompactSpace (U ⊕ V)) ∧
    (LindelofSpace (End Z (U ⊕ V)) ↔ LindelofSpace (U ⊕ V)) ∧
    (CoherentSpace (End Z (U ⊕ V)) ↔ CoherentSpace (U ⊕ V)) ∧
    (HasClosedPoint (End Z (U ⊕ V)) ↔ HasClosedPoint (U ⊕ V)) ∧
    HomeomorphismFixedPointProperty (End Z (U ⊕ V)) ∧
    (Stabilizers (End Z (U ⊕ V)) ↔ Stabilizers (U ⊕ V)) ∧
    (ClosedControl (U ⊕ V) → Controlled (univ : Set (End Z (U ⊕ V)))) ∧
    ∃ e : (U ⊕ V ≃ₜ U ⊕ V) ≃* (End Z (U ⊕ V) ≃ₜ End Z (U ⊕ V)),
      (∀ f z, e f (low z) = low z) ∧ ∀ f t, e f (high t) = high (f t) := by
  have : ArtinianSpace Z := inferInstanceAs (WellFoundedLT (TopologicalSpace.Opens Z))
  have : ArtinianSpace (U ⊕ V) := ArtinianSpace.sum_iff.mpr ⟨inferInstance, inferInstance⟩
  have hco : CoherentSpace Z := ⟨fun _ _ _ _ _ _ ↦ (toFinite _).isCompact⟩
  have hc : CompactSpace Z := ⟨(toFinite _).isCompact⟩
  refine ⟨inferInstance, inferInstance, ?_, generic, not_normal, pseudo_iff,
    collectionwise_iff, dimension_iff, cut_iff, isolated_cuts,
    locallyFinite_iff.trans (and_iff_right inferInstance),
    locallyCountable_iff.trans (and_iff_right inferInstance),
    compact_iff, countablyCompact_iff, lindelof_iff,
    coherent_iff.trans ⟨fun h ↦ h.2.1, fun h ↦ ⟨hco, h, Or.inl hc⟩⟩,
    closedPoint_iff, homeoFixed_iff.mpr (Or.inl
      ⟨fun e ↦ ⟨Classical.arbitrary _, by rw [RigidSpace.out e]; rfl⟩⟩),
    stabilizers_iff, controlled, actions⟩
  rw [Cardinal.mk_congr (equivSum (Z := Z) (T := U ⊕ V)), mk_sum, lift_id, lift_id]
  exact add_eq_right (aleph0_le_mk (U ⊕ V))
    ((mk_lt_aleph0_iff.mpr inferInstance).le.trans (aleph0_le_mk (U ⊕ V)))

end TopologyByExample.GenericRoot
