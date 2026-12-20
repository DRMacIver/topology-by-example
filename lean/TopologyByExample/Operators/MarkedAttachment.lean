/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.ArclessAttachmentDimension
public import TopologyByExample.Operators.ArclessAttachmentRigid
public import TopologyByExample.Operators.ArclessAttachmentTopology

/-!
# Repeated dense attachments of a rigid space

Use a distinct noncut root in each copy of a rigid, totally path disconnected
Polish space. Repetition identifies the core and the root labels distinguish
the leaves. The leaves need not be compact
for the rigidity and dimension arguments.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function

namespace TopologyByExample

/-- A rigid connected Polish space with distinct noncut points serving as roots. -/
structure AttachmentModel where
  /-- The space used for each leaf. -/
  carrier : Type
  [topology : TopologicalSpace carrier]
  polish : PolishSpace carrier
  nontrivial : Nontrivial carrier
  connected : ConnectedSpace carrier
  tpd : TotallyPathDisconnectedSpace carrier
  rigid : RigidSpace carrier
  dimension : DimAtMostOneSpace carrier
  finite : ∀ t : carrier, Finite (ConnectedComponents ({t}ᶜ : Set carrier))
  /-- Distinct noncut points used for attachment. -/
  roots : ℕ → carrier
  inj : Injective roots
  puncture : ∀ n, IsPreconnected ({roots n}ᶜ : Set carrier)

attribute [instance] AttachmentModel.topology

universe u

namespace AttachmentModel

open ArclessAttachment

attribute [local instance] polish nontrivial connected tpd rigid dimension

/-- Repeat a dense sequence along the fibres of the first coordinate. -/
def repeatSeq {X : Type u} (d : ℕ → X) (n : ℕ) : X := d (Nat.unpair n).1

variable (M : AttachmentModel)

open Classical in
/-- Leave the space unchanged if it has no dense sequence. -/
def bundle (X : Type u) [TopologicalSpace X] : Σ Y : Type u, TopologicalSpace Y :=
  if h : ∃ d : ℕ → X, DenseRange d then
    ⟨Space (repeatSeq h.choose) M.roots, inferInstance⟩
  else ⟨X, inferInstance⟩

/-- Attach a copy of the model at each term of a repeated dense sequence. -/
def attach (X : Type u) [TopologicalSpace X] : Type u := (M.bundle X).1

instance (X : Type u) [TopologicalSpace X] : TopologicalSpace (M.attach X) :=
  (M.bundle X).2

variable {X : Type u} [TopologicalSpace X] [PolishSpace X]

/-- It suffices to prove the property for every choice of dense sequence. -/
theorem transfer (P : ∀ Y : Type u, [TopologicalSpace Y] → Prop) (hn : ¬Subsingleton X)
    (h : ∀ d : ℕ → X, DenseRange d → P (ArclessAttachment.Space (repeatSeq d) M.roots)) :
    P (M.attach X) := by
  let : Nontrivial X := not_subsingleton_iff_nontrivial.mp hn
  have he := exists_dense_seq X
  change @P (M.bundle X).1 (M.bundle X).2
  rw [bundle, dite_eq_left he]
  exact h _ he.choose_spec

/-- The attachment is Polish. -/
theorem polish_of_polish (hn : ¬Subsingleton X) : PolishSpace (M.attach X) :=
  M.transfer PolishSpace hn fun _ _ ↦ polishSpace _ _

/-- Infinite repetition distinguishes the core and the roots distinguish the leaves. -/
theorem rigid_of_polish (hn : ¬Subsingleton X) : RigidSpace (M.attach X) := by
  refine M.transfer RigidSpace hn fun d hd ↦ rigid_attachment M.finite ?_ ?_
    M.inj M.puncture
  · apply hd.mono
    rintro _ ⟨n, rfl⟩
    exact ⟨Nat.pair n 0, by simp [repeatSeq]⟩
  · intro n
    refine ⟨fun k ↦ Nat.pair (Nat.unpair n).1 k, ?_, fun k ↦ by simp [repeatSeq]⟩
    intro i j h
    simpa using congrArg (fun k ↦ (Nat.unpair k).2) h

/-- Any leaf is a nondegenerate continuum. -/
theorem not_punctiform [CompactSpace M.carrier] (hn : ¬Subsingleton X) :
    ¬PunctiformSpace (M.attach X) := by
  refine M.transfer (fun Y ↦ ¬PunctiformSpace Y) hn fun d _ h ↦ ?_
  let f := leaf (repeatSeq d) M.roots 0
  have hf : Continuous f := continuous_leaf _ _ _
  have hs := PunctiformSpace.out (range f) (isCompact_range hf) (isPreconnected_range hf)
  obtain ⟨a, b, hab⟩ := exists_pair_ne M.carrier
  exact hab ((isClosedEmbedding_leaf (repeatSeq d) M.roots 0).injective
    (hs (mem_range_self a) (mem_range_self b)))

/-- A point in an open punctured leaf has a compact neighbourhood. -/
theorem not_nowhere [CompactSpace M.carrier] (hn : ¬Subsingleton X) :
    ¬NowhereLocallyCompactSpace (M.attach X) :=
  M.transfer (fun Y ↦ ¬NowhereLocallyCompactSpace Y) hn fun _ _ ↦
    not_nowhereLocallyCompactSpace _ _

/-- The core is a retract and every leaf meets it. -/
theorem connected_iff (hn : ¬Subsingleton X) :
    PreconnectedSpace (M.attach X) ↔ PreconnectedSpace X :=
  M.transfer (fun Y ↦ PreconnectedSpace Y ↔ PreconnectedSpace X) hn fun _ _ ↦
    preconnectedSpace_iff _ _

/-- Every path is constant in the tree coordinates. -/
theorem tpd_iff (hn : ¬Subsingleton X) :
    TotallyPathDisconnectedSpace (M.attach X) ↔ TotallyPathDisconnectedSpace X :=
  M.transfer (fun Y ↦ TotallyPathDisconnectedSpace Y ↔ TotallyPathDisconnectedSpace X) hn
    fun _ _ ↦ ArclessAttachment.totallyPathDisconnectedSpace_iff _ _

/-- Compactness transfers in both directions. -/
theorem compact_iff [CompactSpace M.carrier] (hn : ¬Subsingleton X) :
    CompactSpace (M.attach X) ↔ CompactSpace X :=
  M.transfer (fun Y ↦ CompactSpace Y ↔ CompactSpace X) hn fun _ _ ↦ compactSpace_iff _ _

/-- Local compactness transfers in both directions. -/
theorem locallyCompact_iff [CompactSpace M.carrier] (hn : ¬Subsingleton X) :
    LocallyCompactSpace (M.attach X) ↔ LocallyCompactSpace X :=
  M.transfer (fun Y ↦ LocallyCompactSpace Y ↔ LocallyCompactSpace X) hn fun _ _ ↦
    locallyCompactSpace_iff _ _

/-- σ-compactness transfers in both directions. -/
theorem sigmaCompact_iff [CompactSpace M.carrier] (hn : ¬Subsingleton X) :
    SigmaCompactSpace (M.attach X) ↔ SigmaCompactSpace X :=
  M.transfer (fun Y ↦ SigmaCompactSpace Y ↔ SigmaCompactSpace X) hn fun _ _ ↦
    sigmaCompactSpace_iff _ _

/-- The leaves have covering dimension at most one. -/
theorem dimension_iff (hn : ¬Subsingleton X) :
    DimAtMostOneSpace (M.attach X) ↔ DimAtMostOneSpace X :=
  M.transfer (fun Y ↦ DimAtMostOneSpace Y ↔ DimAtMostOneSpace X) hn fun _ _ ↦
    dimAtMostOne_iff _ _

/-- Finite dimensionality transfers in both directions. -/
theorem finite_iff (hn : ¬Subsingleton X) :
    FiniteDimensionalSpace (M.attach X) ↔ FiniteDimensionalSpace X :=
  M.transfer (fun Y ↦ FiniteDimensionalSpace Y ↔ FiniteDimensionalSpace X) hn fun _ _ ↦
    finiteDimensional_iff _ _

/-- Countable dimensionality transfers in both directions. -/
theorem countable_iff (hn : ¬Subsingleton X) :
    CountableDimensionalSpace (M.attach X) ↔ CountableDimensionalSpace X :=
  M.transfer (fun Y ↦ CountableDimensionalSpace Y ↔ CountableDimensionalSpace X) hn fun _ _ ↦
    countableDimensional_iff _ _

/-- Weak infinite dimensionality transfers in both directions. -/
theorem weak_iff (hn : ¬Subsingleton X) :
    WeaklyInfiniteDimensionalSpace (M.attach X) ↔ WeaklyInfiniteDimensionalSpace X :=
  M.transfer (fun Y ↦ WeaklyInfiniteDimensionalSpace Y ↔ WeaklyInfiniteDimensionalSpace X) hn
    fun _ _ ↦ weaklyInfiniteDimensional_iff _ _

end AttachmentModel
end TopologyByExample
