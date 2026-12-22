/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianCrownTests
public import TopologyByExample.Theorems.ArtinianMinSuppression
import all TopologyByExample.Theorems.ArtinianAttachmentAgreement
import TopologyByExample.Theorems.UltraconnectedFixedPoints
import TopologyByExample.Theorems.PointedContractionLaws
import Mathlib.Tactic.TypeStar

/-!
# Compact incoherent spaces admitting arbitrary initial chain lengths

Pair each isolated point with a closed point and then extend each
minimal point by the same finite chain. Both operations preserve
the homeomorphism group and the tests on point stabilisers.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology ContinuousMap
open Cardinal hiding univ

namespace TopologyByExample.TipPair

open ChainAttachment (Stabilizers)
open MinChains (Marks)

universe u

/-- Pair the endpoints, then add an initial chain at each minimum. -/
abbrev Model (X : Type u) [TopologicalSpace X] (k : ℕ) := MinChains.Extension (TipPair X) k

/-- The simultaneous conclusions for models with arbitrary initial chain lengths. -/
structure Properties (X : Type u) [TopologicalSpace X] (k : ℕ) : Prop where
  /-- The space is Artinian. -/
  artinian : ArtinianSpace (Model X k)
  /-- The space is T₀. -/
  t0 : T0Space (Model X k)
  /-- Every minimum starts a chain of length $k+2$. -/
  initial : InitialChains (Model X k) k
  /-- Cardinality is unchanged. -/
  size : #(Model X k) = #X
  /-- The new space is compact. -/
  compact : CompactSpace (Model X k)
  /-- Local countability requires countability. -/
  localCount : LocallyCountableSpace (Model X k) ↔ Countable X
  /-- The new space is incoherent. -/
  notCoherent : ¬CoherentSpace (Model X k)
  /-- Closed points exist. -/
  closed : HasClosedPoint (Model X k)
  /-- There are no cut points. -/
  notCut : ¬HasCutPoint (Model X k)
  /-- Two closed points cannot be separated. -/
  notCollectionwise : ¬CollectionwiseHausdorffSpace (Model X k)
  /-- Two isolated points have intersecting closures. -/
  notExtremal : ¬ExtremallyDisconnected (Model X k)
  /-- All covering dimension bounds. -/
  dim : ∀ d, CoveringDimLe (Model X k) d ↔ Nat.card (Marks X) ≤ d + 1
  /-- Dimension at most one is determined by the number of tips. -/
  dimOne : DimAtMostOneSpace (Model X k) ↔ Nat.card (Marks X) ≤ 2
  /-- Pointed contractions exist at all points. -/
  pointed : ∀ z : Model X k, HomotopicRel (ContinuousMap.id _) (ContinuousMap.const _ z) {z}
  /-- There exists a continuous fixed-point-free map. -/
  notFixed : ¬FixedPointProperty (Model X k)
  /-- The group is unchanged. -/
  groups : Nonempty ((X ≃ₜ X) ≃* (Model X k ≃ₜ Model X k))
  /-- The homeomorphism fixed-point property is unchanged. -/
  homeoFixed : HomeomorphismFixedPointProperty (Model X k) ↔ HomeomorphismFixedPointProperty X
  /-- Nontriviality of every point stabiliser is unchanged. -/
  stabilizers : Stabilizers (Model X k) ↔ Stabilizers X
  /-- Rigidity is unchanged. -/
  rigid : RigidSpace (Model X k) ↔ RigidSpace X
  /-- Finiteness of the group is unchanged. -/
  finite : FiniteHomeomorphismGroup (Model X k) ↔ FiniteHomeomorphismGroup X
  /-- Commutativity of the group is unchanged. -/
  abelian : AbelianHomeomorphismGroup (Model X k) ↔ AbelianHomeomorphismGroup X
  /-- Periodicity of the group is unchanged. -/
  torsion : TorsionHomeomorphismGroup (Model X k) ↔ TorsionHomeomorphismGroup X

open HomeoGroups

variable {X : Type u} [TopologicalSpace X] [ArtinianSpace X] [T0Space X]

/-- A fixed-point-free homeomorphism guarantees at least two isolated points. -/
theorem two_marks [Nonempty X] (h : ¬HomeomorphismFixedPointProperty X) :
    Nontrivial (Marks X) := by
  obtain ⟨i, j, hij, he⟩ := MultiMarks.pair (F := Unit) h
  exact ⟨i.2, j.2, fun h ↦ hij (Prod.ext he h)⟩

/-- Compact incoherent models retaining the group action of a noncompact
ultraconnected Artinian T₀ space. -/
theorem properties [Infinite X] [UltraconnectedSpace X] [Nontrivial (Marks X)]
    (hn : ¬CompactSpace X) (k : ℕ) : Properties X k := by
  have : ContractibleSpace (TipPair X) := PointedContractions.contractible all_pointed
  obtain ⟨H, hInit, hclosed, hcuts, _, _, _, _, hcw, hed, hd, _, _, _⟩ :=
    MinChains.suppression (X := TipPair X) k
  obtain ⟨E, -, -⟩ := actions (X := X)
  obtain ⟨hh, hs⟩ := action_tests (X := X)
  have hsize : #(Model X k) = #X := H.size.trans cardinality
  have hc : CompactSpace (Model X k) := H.compact.mpr compact
  have hCt : Countable (Model X k) ↔ Countable X := by
    rw [← mk_le_aleph0_iff, ← mk_le_aleph0_iff, hsize]
  have hdim (d : ℕ) : CoveringDimLe (Model X k) d ↔ Nat.card (Marks X) ≤ d + 1 :=
    (hd d).trans (dimension d)
  have hf : ¬FixedPointProperty X := fun _ ↦ hn UltraconnectedSpace.compact_of_fixedPointProperty
  refine ⟨H.artinian, H.t0, hInit, hsize, hc,
    ⟨fun _ ↦ hCt.mp LocallyCountableSpace.countable,
      fun h ↦ @LocallyCountableSpace.of_countable _ _ (hCt.mpr h)⟩,
    mt H.coherent.mp (not_coherent hn),
    hclosed.mpr ⟨_, closed_tip (Classical.arbitrary (Marks X))⟩, ?_,
    mt hcw.mp not_collectionwise, mt hed.mp not_extremal, hdim,
    ⟨fun h ↦ (hdim 1).mp h.out, fun h ↦ ⟨(hdim 1).mpr h⟩⟩,
    H.pointed.mpr all_pointed, mt H.fixed.mp (not_fixed hf),
    ⟨E.trans H.groups.some⟩, H.homeoFixed.trans hh, H.stabilizers.trans hs,
    H.rigid.trans ⟨fun _ ↦ ChainAttachment.rigid_of_iso E.symm,
      fun _ ↦ ChainAttachment.rigid_of_iso E⟩,
    H.finite.trans ⟨ChainAttachment.finite_of_iso E.symm, ChainAttachment.finite_of_iso E⟩,
    H.abelian.trans ⟨abelian_of_iso E.symm, abelian_of_iso E⟩,
    H.torsion.trans ⟨torsion_of_iso E.symm, torsion_of_iso E⟩⟩
  intro hc'
  obtain ⟨p, _, hp⟩ := hcuts.mp hc'
  exact no_cut ⟨p, hp⟩

end TopologyByExample.TipPair
