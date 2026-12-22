/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianAttachmentAgreement
public import TopologyByExample.Theorems.ArtinianConstructions
import TopologyByExample.Theorems.ArtinianDeformationUnit
import TopologyByExample.Theorems.HomeomorphismGroupOperators
import TopologyByExample.Theorems.PolishSpacesOperators
import Mathlib.Topology.Constructions.SumProd

/-!
# Varying the unit component of a disconnected Artinian H-space

Split off a contractible clopen component. Changing this component
to another contractible space and multiplying the remainder by any
contractible factor leave a common deformation retract, namely the
remainder with one isolated point adjoined.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set ContinuousMap Topology unitInterval

namespace TopologyByExample.ArtinianSpace

universe u

variable {X A B Z : Type u} [TopologicalSpace X] [TopologicalSpace A]
  [TopologicalSpace B] [TopologicalSpace Z]

private theorem sum_continuous {f : I × (A ⊕ B) → X}
    (ha : Continuous fun p : I × A ↦ f (p.1, .inl p.2))
    (hb : Continuous fun p : I × B ↦ f (p.1, .inr p.2)) : Continuous f := by
  let e : I × (A ⊕ B) ≃ₜ (I × A) ⊕ (I × B) := Homeomorph.prodSumDistrib
  have h : Continuous (f ∘ e.symm) := continuous_sum_dom.mpr ⟨ha, hb⟩
  simpa only [Function.comp_def, Homeomorph.symm_apply_apply] using h.comp e.continuous

private theorem collapse [ArtinianSpace A] [ArtinianSpace B] [ArtinianSpace X]
    (r : C(A, X)) (i : C(X, A)) (hr : ∀ x, r (i x) = x)
    (hd : (ContinuousMap.id A).Homotopic (i.comp r)) [ContractibleSpace B] :
    AlgebraicAgreement (A ⊕ B) (X ⊕ PUnit.{u+1}) := by
  have : ArtinianSpace (A ⊕ B) := sum_iff.mpr ⟨inferInstance, inferInstance⟩
  have : ArtinianSpace (PUnit.{u+1}) :=
    inferInstanceAs (WellFoundedLT (TopologicalSpace.Opens PUnit.{u+1}))
  have : ArtinianSpace (X ⊕ PUnit.{u+1}) := sum_iff.mpr ⟨inferInstance, inferInstance⟩
  obtain ⟨a, ⟨H⟩⟩ := (contractible_iff_id_nullhomotopic B).mp inferInstance
  obtain ⟨G⟩ := hd
  let p : C(A ⊕ B, X ⊕ PUnit.{u+1}) :=
    ⟨Sum.elim (Sum.inl ∘ r) (fun _ ↦ Sum.inr PUnit.unit),
      (continuous_inl.comp r.continuous).sumElim continuous_const⟩
  let j : C(X ⊕ PUnit.{u+1}, A ⊕ B) :=
    ⟨Sum.elim (Sum.inl ∘ i) (fun _ ↦ Sum.inr a),
      (continuous_inl.comp i.continuous).sumElim continuous_const⟩
  refine AlgebraicAgreement.of_deformation p j ?_ ?_
  · rintro (x | ⟨⟩)
    · exact congrArg Sum.inl (hr x)
    rfl
  let F (q : I × (A ⊕ B)) : A ⊕ B :=
    Sum.elim (fun b ↦ .inl (G (q.1, b))) (fun b ↦ .inr (H (q.1, b))) q.2
  have hF : Continuous F := sum_continuous (continuous_inl.comp G.continuous)
    (continuous_inr.comp H.continuous)
  refine ⟨⟨⟨F, hF⟩, ?_, ?_⟩⟩
  · rintro (x | y)
    · exact congrArg Sum.inl (G.apply_zero x)
    exact congrArg Sum.inr (H.apply_zero y)
  rintro (x | y)
  · exact congrArg Sum.inl (G.apply_one x)
  exact congrArg Sum.inr (H.apply_one y)

/-- Replace a contractible summand and multiply the other summand by
a contractible factor. Both spaces retract to the same space without
changing any of the algebraic invariants. -/
theorem replace_component [ArtinianSpace X] [ArtinianSpace A] [ArtinianSpace B]
    [ArtinianSpace Z] [ContractibleSpace A] [ContractibleSpace B] [ContractibleSpace Z] :
    AlgebraicAgreement (X ⊕ A) (X ⊕ PUnit.{u+1}) ∧
    AlgebraicAgreement ((X × Z) ⊕ B) (X ⊕ PUnit.{u+1}) := by
  refine ⟨collapse (ContinuousMap.id X) (ContinuousMap.id X) (fun _ ↦ rfl)
    (.refl (ContinuousMap.id X)), ?_⟩
  have : ArtinianSpace (X × Z) := prod
  obtain ⟨z, hz⟩ := (contractible_iff_id_nullhomotopic Z).mp inferInstance
  let j : C(X, X × Z) := (ContinuousMap.id X).prodMk (ContinuousMap.const X z)
  refine collapse .fst j (fun _ ↦ rfl) ?_
  exact (Homotopic.refl (ContinuousMap.id X)).prodMap hz

/-- A finite rigid T₀ H-space with more than one component splits
as a nonempty rigid space and a contractible space. -/
theorem split_rigid_unit [Finite X] [T0Space X] [RigidSpace X] [AdmitsHSpaceStructure X]
    (h : ¬ PreconnectedSpace X) :
    ∃ (S P : Type u) (_ : TopologicalSpace S) (_ : TopologicalSpace P),
      Finite S ∧ Nonempty S ∧ T0Space S ∧ RigidSpace S ∧
      Finite P ∧ T0Space P ∧ ContractibleSpace P ∧ Nonempty (X ≃ₜ (S ⊕ P)) := by
  classical
  have : ArtinianSpace X := inferInstanceAs (WellFoundedLT (TopologicalSpace.Opens X))
  have := alexandrov (X := X)
  obtain ⟨x, hx⟩ := unit_iff_contractible_component.mp (inferInstance : AdmitsHSpaceStructure X)
  let U := pathComponent x
  have hU := IsClopen.pathComponent x
  let split : ↥U ⊕ ↥(Uᶜ) ≃ₜ X := (Equiv.Set.sumCompl U).toHomeomorphOfContinuousOpen
    (continuous_subtypeVal.sumElim continuous_subtypeVal)
    (hU.isOpen.isOpenMap_subtypeVal.sumElim hU.compl.isOpen.isOpenMap_subtypeVal)
  have hne : (Uᶜ : Set X).Nonempty := by
    apply nonempty_compl.mpr
    intro he
    exact h ⟨he ▸ (isPathConnected_pathComponent (x := x)).isConnected.isPreconnected⟩
  have hs := (Homeomorph.rigidSpace_iff split).mpr (inferInstance : RigidSpace X)
  have hr : RigidSpace ↥(Uᶜ) := by
    by_contra hn
    exact PolishSpaces.sum_not_rigid_of_right hn hs
  exact ⟨↥(Uᶜ), ↥U, inferInstance, inferInstance, inferInstance, hne.to_subtype,
    inferInstance, hr, inferInstance, inferInstance, hx,
    ⟨split.symm.trans (Homeomorph.sumComm _ _)⟩⟩

end TopologyByExample.ArtinianSpace
