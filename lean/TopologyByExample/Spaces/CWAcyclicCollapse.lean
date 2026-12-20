/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.BundlePart03
public import TopologyByExample.Theorems.SparseTwin031
public import TopologyByExample.Theorems.SingularHomologyMayerVietoris
public import TopologyByExample.Spaces.CWSeamBase

/-!
# Replacing an acyclic end of a double mapping cylinder by a point

Only one principal open set changes its homotopy type. Its inverse image
retracts onto the acyclic end, so McCord's gluing argument applies.

The comparison arguments are adapted from `FiniteT0FastAcyclicProduct`
and `FiniteT0FastAcyclicCollapse`.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set CategoryTheory

namespace TopologyByExample.FinitePoset

open McCord CWComplexes

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

/-- Maps between path connected spaces with vanishing positive homology are quasi-isomorphisms. -/
theorem quasiIso_of_vanishing (R : Type) [CommRing R] [PathConnectedSpace X]
    [PathConnectedSpace Y] (a : ∀ n, 1 ≤ n → Subsingleton (SingularHomology R X n))
    (b : ∀ n, 1 ≤ n → Subsingleton (SingularHomology R Y n)) (f : C(X, Y)) :
    QuasiIso (concreteSingularChainMap R f) := by
  rw [quasiIso_concreteSingularChainMap_iff]
  intro n
  apply (ConcreteCategory.isIso_iff_bijective _).mpr
  cases n with
  | zero =>
    let e := pathConnectedSingularHomologyZeroEquiv R (X := X)
    let d := pathConnectedSingularHomologyZeroEquiv R (X := Y)
    have eq : (fun x ↦ singularHomologyMap R f 0 x) = fun x ↦ d.symm (e x) := by
      funext x
      apply d.injective
      rw [LinearEquiv.apply_symm_apply]
      exact singularHomologyZeroAug_naturality R f x
    exact (congrArg Function.Bijective eq).mpr (d.symm.bijective.comp e.bijective)
  | succ n =>
    have := a (n + 1) (by omega)
    have := b (n + 1) (by omega)
    exact ⟨fun _ _ _ ↦ Subsingleton.elim _ _, fun y ↦ ⟨0, Subsingleton.elim _ y⟩⟩

/-- Products with a finite acyclic order preserve acyclicity. -/
theorem acyclicProduct [PartialOrder X] [Topology.IsUpperSet X] [Finite X]
    (a : AcyclicSpace X) (b : AcyclicSpace Y) : AcyclicSpace (X × Y) := by
  have := a.pathConnected
  have := b.pathConnected
  let p : C(X × Y, X) := ContinuousMap.fst
  have h : QuasiIso (concreteSingularChainMap ℤ p) := by
    apply quasiIso_of_principalOpen
    intro x
    have := contractibleSpace_Ici x
    let e : (p ⁻¹' Ici x) ≃ₜ (Ici x × Y) := {
      toFun z := (⟨z.val.1, z.property⟩, z.val.2)
      invFun z := ⟨(z.1.val, z.2), z.1.property⟩
      left_inv _ := rfl
      right_inv _ := rfl
      continuous_toFun := (continuous_subtypeVal.fst.subtype_mk _).prodMk continuous_subtypeVal.snd
      continuous_invFun := (continuous_fst.subtypeVal.prodMk continuous_snd).subtype_mk _ }
    have ha := (Homeomorph.acyclicSpace_iff e).mpr
      (prod_acyclic_iff_of_contractible_left.mpr b)
    have := ha.pathConnected
    exact quasiIso_of_vanishing ℤ ha.vanish contractible_acyclic.vanish _
  refine ⟨inferInstance, fun n hn ↦ ?_⟩
  have iso := (quasiIso_concreteSingularChainMap_iff ℤ p).mp h n
  have := a.vanish n hn
  exact (ConcreteCategory.isIso_iff_bijective _).mp iso |>.1.subsingleton


end TopologyByExample.FinitePoset

namespace TopologyByExample.FinitePoset.DoubleCylinder

open McCord Set CWComplexes CategoryTheory

variable {A X Y : Type} [PartialOrder A] [PartialOrder X] [PartialOrder Y]
    (f : A →o X) (g : A →o Y)

/-- The mapping cone, obtained by replacing the second target by a point. -/
abbrev Cone := DoubleCylinder f (OrderHom.const A (PUnit.unit : PUnit))

/-- Collapse the second target and retain the shared domain. -/
def collapse : C(DoubleCylinder f g, Cone f) where
  toFun
    | left x => left x
    | mid a => mid a
    | right _ => right PUnit.unit
  continuous_toFun := by
    apply Topology.IsUpperSet.monotone_iff_continuous.mp
    rintro (x | y | a) (u | v | b) h <;>
      first | exact h | exact True.intro

variable [Finite A] [Finite X] [TopologicalSpace Y] [Topology.IsUpperSet Y]

/-- Collapsing an acyclic end induces isomorphisms on homology in all degrees. -/
theorem collapse_iso (R : Type) [CommRing R] [PathConnectedSpace Y]
    (hy : ∀ n, 1 ≤ n → Subsingleton (SingularHomology R Y n)) :
    QuasiIso (concreteSingularChainMap R (collapse f g)) := by
  apply quasiIso_of_principalOpen
  intro p
  have := contractibleSpace_Ici p
  cases p with
  | left x =>
    have e : collapse f g ⁻¹' Ici (left x) = Ici (left x) := by
      ext q
      cases q <;> rfl
    have : ContractibleSpace (collapse f g ⁻¹' Ici (left x)) := e.symm ▸ contractibleSpace_Ici _
    exact quasiIso_concreteSingularChainMap_of_contractible R _
  | mid a =>
    have e : collapse f g ⁻¹' Ici (mid a) = Ici (mid a) := by
      ext q
      cases q <;> rfl
    have : ContractibleSpace (collapse f g ⁻¹' Ici (mid a)) := e.symm ▸ contractibleSpace_Ici _
    exact quasiIso_concreteSingularChainMap_of_contractible R _
  | right y =>
    have e : collapse f g ⁻¹' Ici (right y) = V f g := by
      ext q
      cases q <;> rfl
    have hv : PathConnectedSpace (V f g) := pathConnectedSpace_of_homotopyEquiv (second f g).equiv
    have : PathConnectedSpace (collapse f g ⁻¹' Ici (right y)) := e.symm ▸ hv
    apply quasiIso_of_vanishing
    · rw [e]
      intro n hn
      have := hy n hn
      exact (homotopyEquivSingularHomologyEquiv R (second f g).equiv n).injective.subsingleton
    · intro n hn
      exact contractible_singularHomology_subsingleton R hn


end TopologyByExample.FinitePoset.DoubleCylinder
