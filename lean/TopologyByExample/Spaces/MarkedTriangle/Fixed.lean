/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MarkedTriangle.FirstTrace
public import TopologyByExample.Spaces.MarkedTriangle.SecondTrace
public import TopologyByExample.Spaces.MarkedTriangle.Lift
public import TopologyByExample.Theorems.TriangleGroups.Dual.SurfaceLefschetz

/-!
# Every homeomorphism of the marked manifold has a fixed point

A lift to the product cover twists one surface factor and leaves
the other unchanged at the level of deck groups. Its Lefschetz
number is the product of two nonzero integral traces.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

namespace TopologyByExample.TriangleGroups.Marked

open Signature TriangleGroups.Dual
open PairedPlanes (Cover)

attribute [local instance] act₀ act₁ act₂

theorem second_ne : surfaceTrace J LinearMap.id LinearMap.id LinearMap.id ≠ 0 := by
  intro h
  have e := second_trace
  rw [h, mul_zero] at e
  exact mul_ne_zero label_order_ne (by decide : (-122 : ℤ) ≠ 0) e.symm

theorem lifted_trace (A : Symmetry) (L : C(Cover, Cover)) (g : C(SurfacePair, SurfacePair))
    (hg : ∀ y, projectPair (L y) = g (projectPair y))
    (he : ∀ (k : K × J) y, L (k • y) = (A.onKernel k.1, k.2) • L y) :
    Lefschetz.number g ≠ 0 := by
  have := first.infinite
  have := second.infinite
  have := PairedPlanes.contractible
  obtain ⟨hc, hw⟩ := finitePair
  obtain ⟨F, hn⟩ := first_trace A
  let R : SurfaceMap A.onKernel := F.restrict inc inc_val (fun x ↦ (A.inc_kernel x).symm)
  have ha : (aug _).comp (push R.vertices) = aug _ := by
    apply on_atoms
    intro x
    rw [LinearMap.comp_apply, push_atom, aug_atom, aug_atom]
  have h₀ (x : K) : (push R.vertices).comp (push (tr₀ x.val)) =
      (push (tr₀ (A.onKernel x).val)).comp (push R.vertices) := by
    apply on_atoms
    intro v
    rw [LinearMap.comp_apply, LinearMap.comp_apply, push_atom, push_atom, push_atom, push_atom]
    exact congrArg atom (R.equiv₀ x v)
  rw [surface_lefschetz K J K_corner J_corner A.onKernel (push R.vertices) R.edges R.chambers
    ha (LinearMap.ext R.sides) (LinearMap.ext R.faces) h₀
    (fun x ↦ LinearMap.ext (R.equiv₁ x)) (fun x ↦ LinearMap.ext (R.equiv₂ x))
    coveringPair g L hg he]
  exact Int.cast_ne_zero.mpr (mul_ne_zero hn second_ne)

/-- Every homeomorphism fixes a point on the marked manifold. -/
theorem homeomorphism_fixed : HomeomorphismFixedPointProperty Space :=
  homeomorphism_fixed_of_lift lifted_trace

assert_standard_axioms homeomorphism_fixed

end TopologyByExample.TriangleGroups.Marked
