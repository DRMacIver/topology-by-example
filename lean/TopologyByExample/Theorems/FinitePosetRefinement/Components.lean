/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.FinitePosetRefinement.Classification
public import Mathlib.Topology.Connected.LocallyConnected

/-!
# Passing connected splittings through components

A connected direct factor splits off every component. Conversely a common direct factor
of all components of a finite space splits off their clopen sum.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.Refinement

open Set

variable {I A B : Type}

/-- Rearranging a product of binary products. -/
def distribute (X Y : I → Type) [∀ i, TopologicalSpace (X i)] [∀ i, TopologicalSpace (Y i)] :
    (∀ i, X i × Y i) ≃ₜ (∀ i, X i) × (∀ i, Y i) where
  toEquiv := Equiv.arrowProdEquivProdArrow I X Y
  continuous_toFun := (continuous_pi fun i ↦ (continuous_apply i).fst).prodMk
    (continuous_pi fun i ↦ (continuous_apply i).snd)
  continuous_invFun := continuous_pi fun i ↦
    ((continuous_apply i).comp continuous_fst).prodMk ((continuous_apply i).comp continuous_snd)

variable [TopologicalSpace A] [TopologicalSpace B]

/-- A topological product factor with arbitrary complementary space. -/
def Factor (A B : Type) [TopologicalSpace A] [TopologicalSpace B] : Prop :=
  ∃ (R : Type) (_ : TopologicalSpace R), Nonempty (A ≃ₜ B × R)

/-- The direct-factor test over all nonempty finite T₀ spaces. -/
def AllFactors (A : Type) [TopologicalSpace A] : Prop :=
  ∀ (F : Type) [TopologicalSpace F] [Finite F] [Nonempty F] [T0Space F], Factor A F

private noncomputable def componentPi (X : I → Type) [∀ i, TopologicalSpace (X i)] (x : ∀ i, X i) :
    connectedComponent x ≃ₜ ∀ i, connectedComponent (x i) where
  toFun := fun p i ↦ ⟨p.val i, (continuous_apply i).image_connectedComponent_subset x
    (mem_image_of_mem _ p.property)⟩
  invFun := fun p ↦ ⟨fun i ↦ (p i).val, (connectedComponent_pi x).ge (fun i _ ↦ (p i).property)⟩
  left_inv _ := rfl
  right_inv _ := rfl
  continuous_toFun := continuous_pi fun i ↦
    ((continuous_apply i).comp continuous_subtypeVal).subtype_mk _
  continuous_invFun := (continuous_pi fun i ↦
    continuous_subtypeVal.comp (continuous_apply i)).subtype_mk _

theorem component_splitting (X : I → Type) [∀ i, TopologicalSpace (X i)]
    (h : AllFactors (∀ i, X i)) (x : ∀ i, X i) :
    UniversalFactors (∀ i, connectedComponent (x i)) := by
  intro F _ _ _ _
  obtain ⟨R, _, ⟨e⟩⟩ := h F
  have eq : e '' connectedComponent x = univ ×ˢ connectedComponent (e x).2 := by
    rw [← PreconnectedSpace.connectedComponent_eq_univ (e x).1, ← connectedComponent_prod]
    apply le_antisymm (e.continuous.image_connectedComponent_subset x)
    intro z hz
    have t := e.symm.continuous.image_connectedComponent_subset (e x)
    rw [e.symm_apply_apply] at t
    exact ⟨e.symm z, t (mem_image_of_mem _ hz), e.apply_symm_apply _⟩
  exact ⟨connectedComponent (e x).2, inferInstance, ⟨(componentPi X x).symm.trans
    ((e.image _).trans ((Homeomorph.setCongr eq).trans ((Homeomorph.Set.prod _ _).trans
      ((Homeomorph.Set.univ F).prodCongr (Homeomorph.refl _)))))⟩⟩

/-- Mapping homeomorphic summands gives homeomorphic topological sums. -/
def mapSum {X Y : I → Type} [∀ i, TopologicalSpace (X i)] [∀ i, TopologicalSpace (Y i)]
    (e : ∀ i, X i ≃ₜ Y i) : (Σ i, X i) ≃ₜ Σ i, Y i where
  toEquiv := Equiv.sigmaCongrRight fun i ↦ (e i).toEquiv
  continuous_toFun := continuous_sigma fun i ↦ continuous_sigmaMk.comp (e i).continuous
  continuous_invFun := continuous_sigma fun i ↦ continuous_sigmaMk.comp (e i).symm.continuous

variable [Finite A]

/-- A finite space is the topological sum of its components. -/
theorem sum_components (A : Type) [TopologicalSpace A] [Finite A] :
    ∃ f : ConnectedComponents A → A,
      Nonempty (A ≃ₜ Σ i, connectedComponent (f i)) := by
  have : Finite (ConnectedComponents A) := Finite.of_surjective _ ConnectedComponents.surjective_coe
  choose f hf using (ConnectedComponents.surjective_coe (α := A))
  let s := fun i : ConnectedComponents A ↦ (ConnectedComponents.mk : A → ConnectedComponents A)
    ⁻¹' {i}
  have eq (i) : s i = connectedComponent (f i) := by
    rw [← connectedComponents_preimage_singleton]
    exact congrArg (fun j ↦ s j) (hf i).symm
  let g : (Σ i, s i) ≃ₜ A :=
    Equiv.toHomeomorphOfContinuousOpen
      (Equiv.sigmaFiberEquiv (ConnectedComponents.mk : A → ConnectedComponents A))
      (continuous_sigma fun _ ↦ continuous_subtypeVal)
      (isOpenMap_sigma.mpr fun i ↦ (IsOpen.isOpenMap_subtypeVal
        ((isOpen_discrete ({i} : Set (ConnectedComponents A))).preimage
          ConnectedComponents.continuous_coe)))
  exact ⟨f, ⟨g.symm.trans (mapSum fun i ↦ Homeomorph.setCongr (eq i))⟩⟩

theorem factor_of_components (h : ∀ a : A, Factor (connectedComponent a) B) : Factor A B := by
  obtain ⟨f, ⟨e⟩⟩ := sum_components A
  unfold Factor at h
  choose R t he using h
  let g := mapSum fun i ↦ (he (f i)).some.trans (Homeomorph.prodComm _ _)
  exact ⟨(Σ i, R (f i)), inferInstance, ⟨((e.trans g).trans
    Homeomorph.sigmaProdDistrib.symm).trans (Homeomorph.prodComm _ _)⟩⟩

private theorem finite_decompose (A : Type) [TopologicalSpace A] [Finite A] [T0Space A]
    [ConnectedSpace A] : ∃ (J : Type) (Y : J → PrimeOrder), Finite J ∧
      Nonempty (A ≃ₜ ∀ j, (Y j).carrier) := by
  let : PartialOrder A := specializationOrder A
  have : Topology.IsUpperSet A := by
    constructor
    ext s
    rw [isOpen_iff_forall_specializes]
    change _ ↔ IsUpperSet s
    exact ⟨fun h x y hxy ↦ h y x hxy, fun h y x hyx ↦ h hyx⟩
  obtain ⟨J, Y, hj, ⟨f⟩⟩ := finite_factorization A (zigzagConnected_of_preconnected A)
  have := finiteProductUpper Y
  exact ⟨J, Y, hj, ⟨⟨f.toEquiv, Topology.IsUpperSet.monotone_iff_continuous.mp f.monotone,
    Topology.IsUpperSet.monotone_iff_continuous.mp f.symm.monotone⟩⟩⟩

private theorem many (X : ℕ → Type) [∀ i, TopologicalSpace (X i)] [∀ i, Finite (X i)]
    [∀ i, T0Space (X i)] [∀ i, ConnectedSpace (X i)] (h : UniversalFactors (∀ i, X i))
    (D : PrimeOrder) : {i | Factor (X i) D.carrier}.Infinite := by
  classical
  choose K Y hf he using fun i ↦ finite_decompose (X i)
  let J := Σ i, K i
  let Z : J → PrimeOrder := fun j ↦ Y j.1 j.2
  let g : (∀ j, (Z j).carrier) ≃ₜ ∀ i k, (Y i k).carrier :=
    { toEquiv := Equiv.piCurry (fun i k ↦ (Y i k).carrier)
      continuous_toFun := continuous_pi fun i ↦ continuous_pi fun k ↦ continuous_apply (⟨i, k⟩ : J)
      continuous_invFun := continuous_pi fun j ↦
        (continuous_apply j.2).comp (continuous_apply j.1) }
  let f := Homeomorph.piCongrRight fun i ↦ (he i).some
  have hz := abundant_of_topological_splitting Z (h.transport (f.trans g.symm)).powers
  have hi := hz D
  let s := {i | Factor (X i) D.carrier}
  let T := {j // Nonempty ((Z j).carrier ≃o D.carrier)}
  have factor (j : T) : j.val.1 ∈ s := by
    obtain ⟨⟨i, k⟩, ⟨l⟩⟩ := j
    change (Y i k).carrier ≃o D.carrier at l
    let u : (Y i k).carrier ≃ₜ D.carrier :=
      ⟨l.toEquiv, Topology.IsUpperSet.monotone_iff_continuous.mp l.monotone,
        Topology.IsUpperSet.monotone_iff_continuous.mp l.symm.monotone⟩
    exact ⟨(∀ r : {r // r ≠ k}, (Y i r).carrier), inferInstance,
      ⟨((he i).some.trans (Homeomorph.piSplitAt k _)).trans
        (u.prodCongr (Homeomorph.refl _))⟩⟩
  intro hs
  have : Finite s := hs
  let p : T → Σ i : s, K i.val := fun j ↦ ⟨⟨j.val.1, factor j⟩, j.val.2⟩
  have pinj : Function.Injective p := by
    intro x y t
    have l := congrArg (fun q : Σ i : s, K i.val ↦ (⟨q.1.val, q.2⟩ : J)) t
    exact Subtype.ext l
  have : Finite T := Finite.of_injective p pinj
  exact False.elim (not_finite T)

/-- A connected indecomposable occurs as a factor at infinitely many indices,
even when the finite source spaces may be disconnected. -/
theorem infinitely_many_factors (X : ℕ → Type) [∀ i, TopologicalSpace (X i)]
    [∀ i, Finite (X i)] [∀ i, Nonempty (X i)] [∀ i, T0Space (X i)]
    (h : AllFactors (∀ i, X i)) (D : PrimeOrder) :
    {i | Factor (X i) D.carrier}.Infinite := by
  classical
  have bad (i) : ∃ x : X i, Factor (connectedComponent x) D.carrier → Factor (X i) D.carrier := by
    by_cases t : Factor (X i) D.carrier
    · exact ⟨Classical.arbitrary _, fun _ ↦ t⟩
    have hn : ¬ ∀ x : X i, Factor (connectedComponent x) D.carrier :=
      fun p ↦ t (factor_of_components p)
    push Not at hn
    obtain ⟨x, hx⟩ := hn
    exact ⟨x, fun h ↦ (hx h).elim⟩
  choose x hx using bad
  have : ∀ i, ConnectedSpace (connectedComponent (x i)) :=
    fun _ ↦ isConnected_iff_connectedSpace.mp isConnected_connectedComponent
  exact (many _ (component_splitting X h x) D).mono (fun i ↦ hx i)

end TopologyByExample.FinitePoset.Refinement
