/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.McCord
public import TopologyByExample.Slices.FiniteT0.DimensionGroup
public import TopologyByExample.Theorems.CWComplexOperators
public import TopologyByExample.Theorems.SingularHomologyMayerVietoris
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Acyclic finite products

Over a principal open set the first projection has acyclic source and target
whenever the second factor is acyclic. McCord's gluing argument makes the
projection a homology isomorphism in all degrees.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set CategoryTheory

namespace TopologyByExample.FinitePoset

open McCord CWComplexes

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

private theorem acyclicMap (a : AcyclicSpace X) (b : AcyclicSpace Y) (f : C(X, Y)) :
    QuasiIso (concreteSingularChainMap ℤ f) := by
  rw [quasiIso_concreteSingularChainMap_iff]
  intro n
  apply (ConcreteCategory.isIso_iff_bijective _).mpr
  cases n with
  | zero =>
    have := a.pathConnected
    have := b.pathConnected
    let e := pathConnectedSingularHomologyZeroEquiv ℤ (X := X)
    let d := pathConnectedSingularHomologyZeroEquiv ℤ (X := Y)
    have eq : (fun x ↦ singularHomologyMap ℤ f 0 x) = fun x ↦ d.symm (e x) := by
      funext x
      apply d.injective
      rw [LinearEquiv.apply_symm_apply]
      exact singularHomologyZeroAug_naturality ℤ f x
    exact (congrArg Function.Bijective eq).mpr (d.symm.bijective.comp e.bijective)
  | succ n =>
    have := a.vanish (n + 1) (by omega)
    have := b.vanish (n + 1) (by omega)
    exact ⟨fun _ _ _ ↦ Subsingleton.elim _ _, fun y ↦ ⟨0, Subsingleton.elim _ y⟩⟩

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
    exact acyclicMap ((Homeomorph.acyclicSpace_iff e).mpr
      (prod_acyclic_iff_of_contractible_left.mpr b)) contractible_acyclic _
  refine ⟨inferInstance, fun n hn ↦ ?_⟩
  have iso := (quasiIso_concreteSingularChainMap_iff ℤ p).mp h n
  have := a.vanish n hn
  exact (ConcreteCategory.isIso_iff_bijective _).mp iso |>.1.subsingleton

assert_standard_axioms acyclicProduct

end TopologyByExample.FinitePoset
