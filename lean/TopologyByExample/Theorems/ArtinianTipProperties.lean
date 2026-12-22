/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianTipHomotopy
public import TopologyByExample.Theorems.ArtinianTipTests
public import TopologyByExample.Theorems.ArtinianTipMotion
public import TopologyByExample.Theorems.ArtinianAttachmentAgreement
public import TopologyByExample.Theorems.ArtinianFiniteUnit
public import TopologyByExample.Theorems.ArtinianExtensions
public import Mathlib.Topology.ExtremallyDisconnected

/-!
# Compact models obtained by thickening nonclosed points

The product action and the two-pole homotopy type coexist in a
compact space with two closed points. The original space is a
retract, retaining the desired obstructions to separation and
the fixed-point property.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.TipProduct

universe u

variable {F Y : Type u} [TopologicalSpace F] [TopologicalSpace Y]

open ContinuousMap
open ChainAttachment (Stabilizers)
open Cardinal hiding univ

/-- The properties of the collapsed product. -/
structure Properties (F Y : Type u) [TopologicalSpace F] [TopologicalSpace Y] : Prop where
  /-- Descending chain condition on open sets. -/
  artinian : ArtinianSpace (TipProduct F Y)
  /-- Separation of distinct points by open sets. -/
  t0 : T0Space (TipProduct F Y)
  /-- The cardinality agrees with the original space. -/
  size : #(TipProduct F Y) = #Y
  /-- Compactness. -/
  compact : CompactSpace (TipProduct F Y)
  /-- Connectedness. -/
  connected : PreconnectedSpace (TipProduct F Y)
  /-- The space is incoherent. -/
  notCoherent : ¬CoherentSpace (TipProduct F Y)
  /-- Presence of a closed point. -/
  closed : HasClosedPoint (TipProduct F Y)
  /-- No cut point. -/
  notCut : ¬HasCutPoint (TipProduct F Y)
  /-- The two tips cannot be separated. -/
  notCollectionwise : ¬CollectionwiseHausdorffSpace (TipProduct F Y)
  /-- Failure of extremal disconnectedness. -/
  notExtremal : ¬ExtremallyDisconnected (TipProduct F Y)
  /-- Covering dimension at most one. -/
  dimOne : DimAtMostOneSpace (TipProduct F Y)
  /-- There is a fixed-point-free continuous map. -/
  notFixed : ¬FixedPointProperty (TipProduct F Y)
  /-- A retraction inducing a homotopy equivalence. -/
  deformation : ∃ e : TipProduct F Y ≃ₕ TwoPoleExtension F, ∀ z, e (e.symm z) = z
  /-- All homotopy group and homology tests agree with the two-pole model. -/
  algebraic : AlgebraicAgreement (TipProduct F Y) (TwoPoleExtension F)
  /-- Contractibility. -/
  contractible : ContractibleSpace (TipProduct F Y) ↔ ContractibleSpace (TwoPoleExtension F)
  /-- Existence of a homotopy unit. -/
  unit : AdmitsHSpaceStructure (TipProduct F Y) ↔ AdmitsHSpaceStructure (TwoPoleExtension F)
  /-- Pointed contractions pass to the finite model. -/
  pointed :
    (∀ z : TipProduct F Y, HomotopicRel (ContinuousMap.id _) (ContinuousMap.const _ z) {z}) →
    ∀ z : TwoPoleExtension F, HomotopicRel (ContinuousMap.id _) (ContinuousMap.const _ z) {z}
  /-- The two groups act independently. -/
  groups : ∃ e : (F ≃ₜ F) × (Y ≃ₜ Y) ≃* (TipProduct F Y ≃ₜ TipProduct F Y),
    ∀ p, e p = action p
  /-- Fixed-point property for homeomorphisms. -/
  homeoFixed : HomeomorphismFixedPointProperty (TipProduct F Y) ↔ HomeomorphismFixedPointProperty Y
  /-- Nontriviality of every point stabiliser. -/
  stabilizers : Stabilizers (TipProduct F Y) ↔ Stabilizers F ∨ Stabilizers Y
  /-- Every isolated point has a distinct nonclosed specialisation. -/
  successor : ∀ x : TipProduct F Y, IsOpen {x} → ∃ z, x ⤳ z ∧ x ≠ z ∧ ¬IsClosed {z}

/-- Extremal disconnectedness passes to the second factor. -/
theorem extremal [Nonempty F] [ArtinianSpace F] [ArtinianSpace Y]
    [h : ExtremallyDisconnected (TipProduct F Y)] : ExtremallyDisconnected Y := by
  let f := Classical.arbitrary F
  refine ⟨fun U hu ↦ ?_⟩
  have he : closure U = line f ⁻¹' closure (proj ⁻¹' U) := by
    refine Subset.antisymm (closure_minimal (fun y hy ↦ subset_closure ?_)
      (isClosed_closure.preimage (continuous_line f))) ?_
    · simpa using hy
    intro y hy
    have hk : closure (proj ⁻¹' U) ⊆ (proj : TipProduct F Y → Y) ⁻¹' closure U :=
      closure_minimal (preimage_mono subset_closure) (isClosed_closure.preimage continuous_proj)
    simpa using hk hy
  rw [he]
  exact (h.open_closure _ (hu.preimage continuous_proj)).preimage (continuous_line f)


/-- The simultaneous conclusions for a finite thickening. -/
theorem properties [Finite F] [T0Space F] [ConnectedSpace F]
    [HomeomorphismFixedPointProperty F] [ArtinianSpace Y] [Infinite Y] [CompactSpace Y]
    [T0Space Y] [PreconnectedSpace Y] [UltraconnectedSpace (common Y)]
    (b : Bool ≃ closedPoints Y) (c : common Y) (hp : HasProjection Y) (hl : Linked Y)
    (hs : InitialChains Y (Nat.card F + 1)) (hco : ¬CoherentSpace Y)
    (hed : ¬ExtremallyDisconnected Y) (hf : ¬FixedPointProperty Y) (hc : ¬HasCutPoint Y) :
    Properties F Y := by
  have : ArtinianSpace F := inferInstanceAs (WellFoundedLT (TopologicalSpace.Opens F))
  have : ArtinianSpace (TwoPoleExtension F) := ArtinianSpace.twoPoleExtension_iff.mpr
    inferInstance
  have : AlexandrovDiscrete F := ArtinianSpace.alexandrov
  have : AlexandrovDiscrete Y := ArtinianSpace.alexandrov
  have : CompactSpace F := ⟨(toFinite _).isCompact⟩
  have : ConnectedSpace (Base Y) := connected c hp
  have : Nontrivial (closedPoints Y) := ⟨b false, b true, fun h ↦ Bool.false_ne_true
    (b.injective h)⟩
  have hd := initial hs
  obtain ⟨e, hr⟩ := homotopy (F := F) b c hp
  refine ⟨inferInstance, inferInstance, cardinality, compact, ?_, fun h ↦ hco (coherent (F := F)),
    ⟨_, closed_tip (b false)⟩, no_cut hc, not_collectionwise c.val c.property,
    fun h ↦ hed (extremal (F := F)), dimension b, not_fixed hf, ⟨e, hr⟩,
    AlgebraicAgreement.of_deformation e.toFun e.invFun hr e.left_inv.symm,
    e.contractibleSpace_iff, ArtinianSpace.unit_iff_of_equiv e,
    PointedContractions.all_of_retract e.invFun e.toFun hr, actions hd, homeoFixed_iff hd,
    stabilizers_iff hd hl, fun x hx ↦ successor hd x hx fun t ↦ ⟨c.val, c.property t⟩⟩
  apply preconnectedSpace_iff_univ.mpr
  rw [← Set.range_eq_univ.mpr (surjective (F := F) (Y := Y))]
  exact isPreconnected_range continuous_pack

end TopologyByExample.TipProduct
