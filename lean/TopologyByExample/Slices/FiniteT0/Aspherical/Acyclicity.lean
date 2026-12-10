/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Crosswalk.AssertDecl
public import TopologyByExample.Slices.FiniteT0.Aspherical.Cone
public import TopologyByExample.Slices.FiniteT0.Aspherical.SimplexGeometry
public import TopologyByExample.Slices.FiniteT0.Aspherical.UniversalCover
public import TopologyByExample.Slices.FiniteT0.Components

/-!
# Acyclicity of simply connected aspherical spaces

Trivial cubical homotopy groups give boundary extensions on standard
simplices. The resulting coherent cone contracts the augmented singular
chain complex.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

open Set Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- The simplex boundary-extension property holds in a simply connected
aspherical space. -/
theorem simplexBoundaryExtension_of_simplyConnected_aspherical
    [SimplyConnectedSpace X] (h : AsphericalSpace X) : SimplexBoundaryExtension X := by
  apply SimplexGeometry.simplexBoundaryExtension_of_subsingleton_homotopyGroup
  intro x n hn
  cases n with
  | zero => exact False.elim (Nat.not_lt_zero _ hn)
  | succ n =>
    cases n with
    | zero => exact (HomotopyGroup.pi1EquivFundamentalGroup (x := x)).injective.subsingleton
    | succ n => exact h.out x (n + 2) (by omega)

/-- A simply connected aspherical space has no positive-degree singular homology. -/
theorem singularHomology_isZero_succ_of_simplyConnected_aspherical
    [SimplyConnectedSpace X] (h : AsphericalSpace X) (R : Type) [CommRing R] (n : ℕ) :
    CategoryTheory.Limits.IsZero (SingularHomology R X (n + 1)) :=
  singularHomology_isZero_succ_of_simplexBoundaryExtension R
    (simplexBoundaryExtension_of_simplyConnected_aspherical h)
    (Classical.choice (inferInstance : Nonempty X)) n

/-- Every simply connected aspherical space is acyclic. -/
theorem acyclic_of_simplyConnected_aspherical
    [SimplyConnectedSpace X] (h : AsphericalSpace X) : AcyclicSpace X := by
  refine ⟨inferInstance, fun n hn ↦ ?_⟩
  obtain ⟨k, rfl⟩ := Nat.exists_eq_succ_of_ne_zero (Nat.ne_of_gt hn)
  exact ModuleCat.isZero_iff_subsingleton.mp
    (singularHomology_isZero_succ_of_simplyConnected_aspherical h ℤ k)

/-- A clopen subspace of an aspherical space is aspherical. -/
theorem asphericalSpace_of_isClopen {S : Set X} (hS : IsClopen S) (h : AsphericalSpace X) :
    AsphericalSpace S := by
  refine ⟨fun s n hn ↦ ⟨?_⟩⟩
  intro a b
  obtain ⟨p, rfl⟩ := Quotient.exists_rep a
  obtain ⟨q, rfl⟩ := Quotient.exists_rep b
  let i : C(S, X) := ⟨Subtype.val, continuous_subtypeVal⟩
  let r := FiniteT0.clopenRetraction hS s
  let p' : GenLoop (Fin n) X s.val := ⟨i.comp p.val, fun t ht ↦ congrArg i (p.property t ht)⟩
  let q' : GenLoop (Fin n) X s.val := ⟨i.comp q.val, fun t ht ↦ congrArg i (q.property t ht)⟩
  obtain ⟨H⟩ := Quotient.exact
    ((h.out s.val n hn).elim (Quotient.mk _ p') (Quotient.mk _ q'))
  apply Quotient.sound
  have hp : r.comp p'.val = p.val := by
    apply ContinuousMap.ext
    intro t
    change r (p t).val = p t
    exact FiniteT0.clopenRetraction_apply_subtype hS s _
  have hq : r.comp q'.val = q.val := by
    apply ContinuousMap.ext
    intro t
    change r (q t).val = q t
    exact FiniteT0.clopenRetraction_apply_subtype hS s _
  exact ⟨(H.compContinuousMap r).cast hp hq⟩

assert_standard_axioms acyclic_of_simplyConnected_aspherical
assert_standard_axioms asphericalSpace_of_isClopen

end TopologyByExample
