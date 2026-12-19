/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.ArclessAttachmentDimension
public import TopologyByExample.Operators.ArclessAttachmentRigid
public import TopologyByExample.Operators.ArclessAttachmentTopology
public import TopologyByExample.Spaces.PseudoTreeLabels
import TopologyByExample.Spaces.PseudoTreeDimension
import TopologyByExample.Spaces.PseudoTreeFixed

/-!
# Rigid attachments to a separable space

Repeat each term of a dense sequence infinitely often and use a distinct noncut point
of the same rigid tree of pseudo-arcs for each attachment. This gives rigidity while
preserving total path disconnectedness and the fixed point property.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function

namespace TopologyByExample
namespace ArclessAttachmentOp

universe u

open ArclessAttachment RigidPseudoArcTree.Schedule

/-- Repeat a dense sequence along the fibres of the first coordinate. -/
def repeatSeq {X : Type u} (d : ℕ → X) (n : ℕ) : X := d (Nat.unpair n).1

/-- Distinct noncut points used to label the copies. -/
def roots : ℕ → RigidPseudoArcTree.Schedule.Space := exists_roots.choose

open Classical in
/-- Leave the space unchanged if it has no dense sequence. -/
def bundle (X : Type u) [TopologicalSpace X] : Σ Y : Type u, TopologicalSpace Y :=
  if h : ∃ d : ℕ → X, DenseRange d then
    ⟨ArclessAttachment.Space (repeatSeq h.choose) roots, inferInstance⟩
  else ⟨X, inferInstance⟩

end ArclessAttachmentOp

universe u

/-- Attach a rigid tree of pseudo-arcs at each term of a repeated dense sequence. -/
def ArclessAttachmentOp (X : Type u) [TopologicalSpace X] : Type u :=
  (ArclessAttachmentOp.bundle X).1

namespace ArclessAttachmentOp

instance (X : Type u) [TopologicalSpace X] : TopologicalSpace (ArclessAttachmentOp X) :=
  (bundle X).2

open ArclessAttachment RigidPseudoArcTree.Schedule

attribute [local instance] compact polish RigidPseudoArcTree.Schedule.nontrivial
  totallyPathDisconnected
  RigidPseudoArcTree.Schedule.rigid fixedPoint dimAtMostOne

local instance : ConnectedSpace RigidPseudoArcTree.Schedule.Space :=
  { toPreconnectedSpace := connected, toNonempty := inferInstance }

variable {X : Type u} [TopologicalSpace X] [PolishSpace X]

/-- It suffices to prove the property for every choice of dense sequence. -/
theorem transfer (P : ∀ Y : Type u, [TopologicalSpace Y] → Prop) (hn : ¬Subsingleton X)
    (h : ∀ d : ℕ → X, DenseRange d → P (ArclessAttachment.Space (repeatSeq d) roots)) :
    P (ArclessAttachmentOp X) := by
  let : Nontrivial X := not_subsingleton_iff_nontrivial.mp hn
  have he := exists_dense_seq X
  change @P (bundle X).1 (bundle X).2
  rw [bundle, dite_eq_left he]
  exact h _ he.choose_spec

/-- The attachment is Polish. -/
theorem polish_of_polish (hn : ¬Subsingleton X) : PolishSpace (ArclessAttachmentOp X) :=
  transfer PolishSpace hn fun _ _ ↦ polishSpace _ _

/-- Infinite repetition distinguishes the core and the roots distinguish the leaves. -/
theorem rigid_of_polish (hn : ¬Subsingleton X) : RigidSpace (ArclessAttachmentOp X) := by
  refine transfer RigidSpace hn fun d hd ↦ rigid_attachment finite_puncture ?_ ?_
    exists_roots.choose_spec.1 exists_roots.choose_spec.2
  · apply hd.mono
    rintro _ ⟨n, rfl⟩
    exact ⟨Nat.pair n 0, by simp [repeatSeq]⟩
  · intro n
    refine ⟨fun k ↦ Nat.pair (Nat.unpair n).1 k, ?_, fun k ↦ by simp [repeatSeq]⟩
    intro i j h
    simpa using congrArg (fun k ↦ (Nat.unpair k).2) h

/-- Any leaf is a nondegenerate continuum. -/
theorem not_punctiform (hn : ¬Subsingleton X) : ¬PunctiformSpace (ArclessAttachmentOp X) := by
  refine transfer (fun Y ↦ ¬PunctiformSpace Y) hn fun d _ h ↦ ?_
  let f := leaf (repeatSeq d) roots 0
  have hf : Continuous f := continuous_leaf _ _ _
  have hs := PunctiformSpace.out (range f) (isCompact_range hf) (isPreconnected_range hf)
  obtain ⟨a, b, hab⟩ := exists_pair_ne RigidPseudoArcTree.Schedule.Space
  exact hab ((isClosedEmbedding_leaf (repeatSeq d) roots 0).injective
    (hs (mem_range_self a) (mem_range_self b)))

/-- A countable dispersion set would pull back to one on a leaf. -/
theorem no_dispersion (hn : ¬Subsingleton X) :
    ¬HasCountableDispersionSet (ArclessAttachmentOp X) :=
  transfer (fun Y ↦ ¬HasCountableDispersionSet Y) hn fun d _ h ↦
    no_countableDispersion (countableDispersion_of_continuous_injective
      (continuous_leaf (repeatSeq d) roots 0) (isClosedEmbedding_leaf _ _ _).injective h)

/-- A point in an open punctured leaf has a compact neighbourhood. -/
theorem not_nowhere (hn : ¬Subsingleton X) :
    ¬NowhereLocallyCompactSpace (ArclessAttachmentOp X) :=
  transfer (fun Y ↦ ¬NowhereLocallyCompactSpace Y) hn fun _ _ ↦
    not_nowhereLocallyCompactSpace _ _

/-- The core is a retract and every leaf meets it. -/
theorem connected_iff (hn : ¬Subsingleton X) :
    PreconnectedSpace (ArclessAttachmentOp X) ↔ PreconnectedSpace X :=
  transfer (fun Y ↦ PreconnectedSpace Y ↔ PreconnectedSpace X) hn fun _ _ ↦
    preconnectedSpace_iff _ _

/-- Every path is constant in the tree coordinates. -/
theorem tpd_iff (hn : ¬Subsingleton X) :
    TotallyPathDisconnectedSpace (ArclessAttachmentOp X) ↔ TotallyPathDisconnectedSpace X :=
  transfer (fun Y ↦ TotallyPathDisconnectedSpace Y ↔ TotallyPathDisconnectedSpace X) hn
    fun _ _ ↦ ArclessAttachment.totallyPathDisconnectedSpace_iff _ _

/-- Projecting a self-map to the core reduces the remaining case to one leaf. -/
theorem fixed_iff (hn : ¬Subsingleton X) :
    FixedPointProperty (ArclessAttachmentOp X) ↔ FixedPointProperty X :=
  transfer (fun Y ↦ FixedPointProperty Y ↔ FixedPointProperty X) hn fun _ _ ↦
    fixedPointProperty_iff _ _

/-- Compactness transfers in both directions. -/
theorem compact_iff (hn : ¬Subsingleton X) :
    CompactSpace (ArclessAttachmentOp X) ↔ CompactSpace X :=
  transfer (fun Y ↦ CompactSpace Y ↔ CompactSpace X) hn fun _ _ ↦ compactSpace_iff _ _

/-- Local compactness transfers in both directions. -/
theorem locallyCompact_iff (hn : ¬Subsingleton X) :
    LocallyCompactSpace (ArclessAttachmentOp X) ↔ LocallyCompactSpace X :=
  transfer (fun Y ↦ LocallyCompactSpace Y ↔ LocallyCompactSpace X) hn fun _ _ ↦
    locallyCompactSpace_iff _ _

/-- σ-compactness transfers in both directions. -/
theorem sigmaCompact_iff (hn : ¬Subsingleton X) :
    SigmaCompactSpace (ArclessAttachmentOp X) ↔ SigmaCompactSpace X :=
  transfer (fun Y ↦ SigmaCompactSpace Y ↔ SigmaCompactSpace X) hn fun _ _ ↦
    sigmaCompactSpace_iff _ _

/-- The leaves have covering dimension at most one. -/
theorem dimension_iff (hn : ¬Subsingleton X) :
    DimAtMostOneSpace (ArclessAttachmentOp X) ↔ DimAtMostOneSpace X :=
  transfer (fun Y ↦ DimAtMostOneSpace Y ↔ DimAtMostOneSpace X) hn fun _ _ ↦
    dimAtMostOne_iff _ _

/-- Finite dimensionality transfers in both directions. -/
theorem finite_iff (hn : ¬Subsingleton X) :
    FiniteDimensionalSpace (ArclessAttachmentOp X) ↔ FiniteDimensionalSpace X :=
  transfer (fun Y ↦ FiniteDimensionalSpace Y ↔ FiniteDimensionalSpace X) hn fun _ _ ↦
    finiteDimensional_iff _ _

/-- Countable dimensionality transfers in both directions. -/
theorem countable_iff (hn : ¬Subsingleton X) :
    CountableDimensionalSpace (ArclessAttachmentOp X) ↔ CountableDimensionalSpace X :=
  transfer (fun Y ↦ CountableDimensionalSpace Y ↔ CountableDimensionalSpace X) hn fun _ _ ↦
    countableDimensional_iff _ _

/-- Weak infinite dimensionality transfers in both directions. -/
theorem weak_iff (hn : ¬Subsingleton X) :
    WeaklyInfiniteDimensionalSpace (ArclessAttachmentOp X) ↔ WeaklyInfiniteDimensionalSpace X :=
  transfer (fun Y ↦ WeaklyInfiniteDimensionalSpace Y ↔ WeaklyInfiniteDimensionalSpace X) hn
    fun _ _ ↦ weaklyInfiniteDimensional_iff _ _

end ArclessAttachmentOp
end TopologyByExample
