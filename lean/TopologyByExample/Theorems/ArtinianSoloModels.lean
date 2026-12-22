/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianTwinCovers
public import TopologyByExample.Theorems.ArtinianTwinDimension
public import TopologyByExample.Theorems.ArtinianSoloMotion
public import TopologyByExample.Theorems.ArtinianBranchPointed
public import TopologyByExample.Theorems.ArtinianAttachmentAgreement

/-!
# Unbounded motions without marked endpoints

The finite rigid part contributes the algebraic invariants. The single unbounded
branch supplies the cardinal, covering and group properties.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Function
open Cardinal hiding univ

namespace TopologyByExample.Branches

universe u

open MarkedFibres.Moving ContinuousMap

variable {X T : Type u} [TopologicalSpace X] [TopologicalSpace T]

/-- Join the branch to a finite rigid compact part, using an automorphism of
the branch that moves every point movable by any homeomorphism. -/
theorem solo_tests [Finite X] [PreconnectedSpace X] [T0Space X] [RigidSpace X]
    [ArtinianSpace T] [T0Space T] [UltraconnectedSpace T] [Infinite T]
    [AbelianHomeomorphismGroup T] (ht : ¬HasClosedPoint T)
    {g : T ≃ₜ T} (hg : FixedByAll g) (hne : g ≠ Homeomorph.refl T)
    {x : X} (hx : IsClosed ({x} : Set X)) :
    let E := Solo x T
    ArtinianSpace E ∧ T0Space E ∧ #E = #T ∧
    (LocallyFiniteSpace E ↔ LocallyFiniteSpace T) ∧
    (LocallyCountableSpace E ↔ LocallyCountableSpace T) ∧
    (CoherentSpace E ↔ CoherentSpace T) ∧ (CompactSpace E ↔ CompactSpace T) ∧
    (CountablyCompactSpace E ↔ CountablyCompactSpace T) ∧
    (LindelofSpace E ↔ LindelofSpace T) ∧
    AlgebraicAgreement E X ∧ (ContractibleSpace E ↔ ContractibleSpace X) ∧
    ((∀ z : E, HomotopicRel (ContinuousMap.id _) (ContinuousMap.const _ z) {z}) ↔
      ∀ y : X, HomotopicRel (ContinuousMap.id _) (ContinuousMap.const _ y) {y}) ∧
    (AdmitsHSpaceStructure E ↔ AdmitsHSpaceStructure X) ∧
    (DimAtMostOneSpace E ↔ DimAtMostOneSpace X) ∧
    ¬PseudonormalSpace E ∧ (Subsingleton X → HasGenericPoint E) ∧
    (ExtremallyDisconnected E → Subsingleton X) ∧ HasClosedPoint E ∧
    (FiniteHomeomorphismGroup T → FiniteHomeomorphismGroup E) ∧
    (TorsionHomeomorphismGroup T → TorsionHomeomorphismGroup E) ∧
    ∃ P : E → Prop, Marks P False False True False False ∧
      MarkedFibres.Controlled P ∧ ({t | g t = t}.Finite → {z | ¬P z}.Finite) ∧
      (¬TorsionHomeomorphismGroup T → Nonperiodic P) := by
  have : ArtinianSpace X := inferInstanceAs (WellFoundedLT (Opens X))
  have : AlexandrovDiscrete X := ArtinianSpace.alexandrov
  have : CompactSpace X := ⟨(toFinite _).isCompact⟩
  have : CoherentSpace X := ⟨fun _ _ _ _ _ _ ↦ (toFinite _).isCompact⟩
  have hlf : LocallyFiniteSpace X := ⟨fun _ ↦ ⟨univ, Filter.univ_mem, finite_univ⟩⟩
  let i := PUnit.unit.{u + 1}
  have hsize := (mk_le_aleph0 (α := X)).trans (aleph0_le_mk T)
  have hdim := one_mark_dimension (a := fun _ : PUnit.{u + 1} ↦ x) (T := T)
    (fun _ ↦ rfl) hx (le_refl 1)
  let e : Solo x T ≃ₕ X := ⟨retraction, inclusion, homotopic.symm,
    by rw [show retraction.comp inclusion = ContinuousMap.id X from ContinuousMap.ext fun _ ↦ rfl]⟩
  refine ⟨inferInstance, inferInstance, cardinality_right hsize,
    local_right.1.trans (and_iff_right hlf), local_right.2, coherent_right,
    covers_right.1, covers_right.2.1, covers_right.2.2,
    AlgebraicAgreement.of_deformation retraction inclusion (fun _ ↦ rfl) homotopic,
    e.contractibleSpace_iff, pointed_iff, ArtinianSpace.unit_iff_of_equiv e,
    ⟨fun h ↦ ⟨hdim.mp h.out⟩, fun h ↦ ⟨hdim.mpr h.out⟩⟩,
    not_pseudo_closed i hx, ?_, ?_, ?_, solo_marks ht hg hne hx⟩
  · intro hs
    refine ⟨joint i, ?_⟩
    rintro (y | ⟨⟩ | ⟨⟨⟩, t⟩)
    · rw [hs.elim y x]
      exact to_mark _
    · exact specializes_rfl
    exact to_tip _ _
  · intro h
    have ho := isolated_mark (a := fun _ : PUnit.{u + 1} ↦ x) (T := T) i
    have hall := IsClopen.eq_univ ⟨hx, ho⟩ (singleton_nonempty _)
    have he (y : X) : y = x := show y ∈ ({x} : Set X) from hall.symm ▸ mem_univ _
    exact ⟨fun y z ↦ (he y).trans (he z).symm⟩
  refine ⟨old x, ?_⟩
  rw [← image_singleton]
  exact old_closed.isClosedMap _ hx

end TopologyByExample.Branches
