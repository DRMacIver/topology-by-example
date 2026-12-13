/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.FiniteT0FastAcyclicProduct
public import TopologyByExample.Wip.FiniteT0FastDoubleCylinder
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Replacing an acyclic end of a double mapping cylinder by a point

Only one principal open set changes its homotopy type. Its inverse image
retracts onto the acyclic end, so McCord's gluing argument applies.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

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

assert_standard_axioms collapse_iso

end TopologyByExample.FinitePoset.DoubleCylinder
