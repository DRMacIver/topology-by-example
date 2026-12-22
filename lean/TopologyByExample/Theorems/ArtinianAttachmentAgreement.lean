/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianAttachmentPointed
public import TopologyByExample.Theorems.ArtinianAttachmentFixed
public import TopologyByExample.Theorems.ArtinianHomotopyAgreement
public import TopologyByExample.Theorems.ArtinianAttachmentModels
public import TopologyByExample.Theorems.ArtinianActionEquiv
import TopologyByExample.Theorems.ArtinianModelPi

/-!
# Simultaneous invariants of a chain attachment

A homotopy equivalent retract gives the algebraic comparisons, and the
action on the attached chains gives all the group comparisons. The
properties recorded here can be retained while changing cut points or
the separation of closed sets.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set ContinuousMap Cardinal
open CategoryTheory

namespace TopologyByExample

universe u

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]

/-- An Artinian space and a deformation retract agree on the algebraic properties. -/
theorem AlgebraicAgreement.of_deformation [ArtinianSpace X] [ArtinianSpace Y] (r : C(X, Y))
    (i : C(Y, X)) (hr : ∀ y, r (i y) = y)
    (h : (ContinuousMap.id X).Homotopic (i.comp r)) : AlgebraicAgreement X Y := by
  have := ArtinianSpace.alexandrov (X := X)
  have := ArtinianSpace.alexandrov (X := Y)
  have hj (x : X) : Joined x (i (r x)) := ⟨h.some.evalAt x⟩
  refine of_retraction r i hr hj
    (ArtinianSpace.test_bijective r i hr (fun g ↦ h.comp (.refl g))) ?_
  intro R _ n
  refine ⟨singularHomologyMap R i n, ?_, ?_⟩
  · rw [← singularHomologyMap_comp, singularHomologyMap_congr_homotopic R h.symm,
      singularHomologyMap_id]
  rw [← singularHomologyMap_comp, show r.comp i = ContinuousMap.id Y from ContinuousMap.ext hr,
    singularHomologyMap_id]

namespace ChainAttachment

/-- Properties retained by an attachment with invariant marks. -/
structure Agreement (E X : Type u) [TopologicalSpace E] [TopologicalSpace X] : Prop where
  /-- The extension is Artinian. -/
  artinian : ArtinianSpace E
  /-- The extension is T₀. -/
  t0 : T0Space E
  /-- Cardinality. -/
  size : #E = #X
  /-- Local finiteness. -/
  locallyFinite : LocallyFiniteSpace E ↔ LocallyFiniteSpace X
  /-- Local countability. -/
  locallyCountable : LocallyCountableSpace E ↔ LocallyCountableSpace X
  /-- Coherence. -/
  coherent : CoherentSpace E ↔ CoherentSpace X
  /-- Compactness. -/
  compact : CompactSpace E ↔ CompactSpace X
  /-- Countable compactness. -/
  countablyCompact : CountablyCompactSpace E ↔ CountablyCompactSpace X
  /-- Lindelöfness. -/
  lindelof : LindelofSpace E ↔ LindelofSpace X
  /-- Agreement of connectedness, homotopy group and homology properties. -/
  algebraic : AlgebraicAgreement E X
  /-- The original space is a retract by a homotopy equivalence. -/
  deformation : ∃ e : E ≃ₕ X, ∀ x, e (e.symm x) = x
  /-- Contractibility. -/
  contractible : ContractibleSpace E ↔ ContractibleSpace X
  /-- Pointed contractions at every point. -/
  pointed : (∀ z : E, HomotopicRel (ContinuousMap.id _) (ContinuousMap.const _ z) {z}) ↔
    ∀ x : X, HomotopicRel (ContinuousMap.id _) (ContinuousMap.const _ x) {x}
  /-- Existence of a homotopy unit. -/
  unit : AdmitsHSpaceStructure E ↔ AdmitsHSpaceStructure X
  /-- The fixed-point property. -/
  fixed : FixedPointProperty E ↔ FixedPointProperty X
  /-- Isomorphic groups. -/
  groups : Nonempty ((X ≃ₜ X) ≃* (E ≃ₜ E))
  /-- Rigidity. -/
  rigid : RigidSpace E ↔ RigidSpace X
  /-- Nontriviality of all stabilisers. -/
  stabilizers : Stabilizers E ↔ Stabilizers X
  /-- The homeomorphism fixed-point property. -/
  homeoFixed : HomeomorphismFixedPointProperty E ↔ HomeomorphismFixedPointProperty X
  /-- Finiteness of the homeomorphism group. -/
  finite : FiniteHomeomorphismGroup E ↔ FiniteHomeomorphismGroup X
  /-- Countability of the homeomorphism group. -/
  countable : CountableHomeomorphismGroup E ↔ CountableHomeomorphismGroup X
  /-- Commutativity of the homeomorphism group. -/
  abelian : AbelianHomeomorphismGroup E ↔ AbelianHomeomorphismGroup X
  /-- Periodicity of all homeomorphisms. -/
  torsion : TorsionHomeomorphismGroup E ↔ TorsionHomeomorphismGroup X

private theorem rigid_of_iso (F : (X ≃ₜ X) ≃* (Y ≃ₜ Y)) [RigidSpace X] : RigidSpace Y := by
  refine ⟨fun e ↦ ?_⟩
  obtain ⟨f, rfl⟩ := F.surjective e
  rw [RigidSpace.out f]
  exact F.map_one

private theorem finite_of_iso (F : (X ≃ₜ X) ≃* (Y ≃ₜ Y)) (h : FiniteHomeomorphismGroup X) :
    FiniteHomeomorphismGroup Y := by
  have := h.out
  exact ⟨Finite.of_surjective _ F.surjective⟩

private theorem countable_of_iso (F : (X ≃ₜ X) ≃* (Y ≃ₜ Y)) (h : CountableHomeomorphismGroup X) :
    CountableHomeomorphismGroup Y := by
  have := h.out
  exact ⟨F.symm.injective.countable⟩

open HomeoGroups

/-- Combining a deformation, a group isomorphism and the remaining direct tests
gives all the shared properties. -/
theorem Agreement.of_deformation [ArtinianSpace X] [ArtinianSpace Y] [T0Space X]
    (r : C(X, Y)) (i : C(Y, X)) (hr : ∀ y, r (i y) = y)
    (h : (ContinuousMap.id X).Homotopic (i.comp r))
    (hs : #X = #Y)
    (hc : (CompactSpace X ↔ CompactSpace Y) ∧
      (CountablyCompactSpace X ↔ CountablyCompactSpace Y) ∧
      (LindelofSpace X ↔ LindelofSpace Y) ∧
      (CoherentSpace X ↔ CoherentSpace Y) ∧
      (LocallyFiniteSpace X ↔ LocallyFiniteSpace Y) ∧
      (LocallyCountableSpace X ↔ LocallyCountableSpace Y))
    (hp : (∀ z : X, HomotopicRel (ContinuousMap.id _) (ContinuousMap.const _ z) {z}) ↔
      ∀ y : Y, HomotopicRel (ContinuousMap.id _) (ContinuousMap.const _ y) {y})
    (hf : FixedPointProperty X ↔ FixedPointProperty Y)
    (F : (Y ≃ₜ Y) ≃* (X ≃ₜ X)) (ht : Stabilizers X ↔ Stabilizers Y)
    (hh : HomeomorphismFixedPointProperty X ↔ HomeomorphismFixedPointProperty Y) :
    Agreement X Y := by
  obtain ⟨hk, hcc, hl, hco, hlf, hlc⟩ := hc
  let e : X ≃ₕ Y := ⟨r, i, h.symm, by
    rw [show r.comp i = ContinuousMap.id Y from ContinuousMap.ext hr]⟩
  exact ⟨inferInstance, inferInstance, hs, hlf, hlc, hco, hk, hcc, hl,
    AlgebraicAgreement.of_deformation r i hr h, ⟨e, hr⟩, e.contractibleSpace_iff, hp,
    ArtinianSpace.unit_iff_of_equiv e, hf, ⟨F⟩, ⟨fun _ ↦ rigid_of_iso F.symm,
      fun _ ↦ rigid_of_iso F⟩, ht, hh, ⟨finite_of_iso F.symm, finite_of_iso F⟩,
    ⟨countable_of_iso F.symm, countable_of_iso F⟩, ⟨abelian_of_iso F.symm, abelian_of_iso F⟩,
    ⟨torsion_of_iso F.symm, torsion_of_iso F⟩⟩

/-- All the invariants of an infinite Artinian space with finite attachments
at incomparable invariant marks, when the old space is invariant. -/
theorem agreement [ArtinianSpace X] [T0Space X] [Infinite X] {ι : Type u} [Finite ι]
    {a : ι → X} {n : ℕ} {m : Fin (n + 1)}
    (h : PreservesOld a m) (ha : ∀ i j, a i ⤳ a j → i = j)
    (hp : ∀ f : X ≃ₜ X, ∃ s : Equiv.Perm ι, ∀ i, f (a i) = a (s i)) :
    Agreement (ChainAttachment a m) X := by
  obtain ⟨⟨F, _, _⟩, hh, ht⟩ := symmetries h ha hp
  exact Agreement.of_deformation retraction inclusion retraction_inclusion homotopic cardinality
    covers pointed_iff fixed_iff F ht hh

end ChainAttachment

end TopologyByExample
