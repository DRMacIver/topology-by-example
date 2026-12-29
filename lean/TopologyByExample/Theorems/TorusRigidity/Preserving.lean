/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArgumentSubgroup
public import Mathlib.Topology.Algebra.MulAction

/-!
# The subgroup preserving a family of circle maps up to homotopy

An element preserves the homotopy class of a circle map precisely when the ratio of the
translate to the original has a continuous argument. For compact source this condition
is open. We apply it simultaneously to the coordinates of a map into a finite torus.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Function Set

namespace TopologyByExample.TorusRigidity

variable (G : Type*) [Group G] [TopologicalSpace G] {X : Type*} [TopologicalSpace X]
    [MulAction G X] [ContinuousSMul G X]

/-- The elements whose translates of a circle map differ from it by an exponential. -/
def preserving (f : C(X, Circle)) : Subgroup G where
  carrier := {g | ∃ u : C(X, ℝ), ∀ x, Circle.exp (u x) = f (g • x) / f x}
  one_mem' := ⟨0, fun x ↦ by simp⟩
  mul_mem' := by
    rintro g h ⟨u, hu⟩ ⟨v, hv⟩
    refine ⟨⟨fun x ↦ u (h • x) + v x, by fun_prop⟩, fun x ↦ ?_⟩
    change Circle.exp (u (h • x) + v x) = _
    rw [Circle.exp_add, hu, hv, div_mul_div_cancel, mul_smul]
  inv_mem' := by
    rintro g ⟨u, hu⟩
    refine ⟨⟨fun x ↦ -u (g⁻¹ • x), by fun_prop⟩, fun x ↦ ?_⟩
    change Circle.exp (-u (g⁻¹ • x)) = _
    rw [Circle.exp_neg, hu, smul_inv_smul, inv_div]

/-- The subgroup preserving a circle map up to homotopy is open for compact source. -/
theorem isOpen_preserving [CompactSpace X] (f : C(X, Circle)) :
    IsOpen (preserving G f : Set G) := by
  let r : C(G × X, Circle) := ⟨fun p ↦ f (p.1 • p.2) / f p.2,
    (f.continuous.comp continuous_smul).div' (f.continuous.comp continuous_snd)⟩
  exact (isClopen_argumentSubgroup X).2.preimage r.curry.continuous

/-- For any finite family of coordinates there is one open subgroup preserving all of them. -/
theorem exists_open_preserving [CompactSpace X] {ι : Type*} [Finite ι]
    (f : ι → C(X, Circle)) :
    ∃ K : Subgroup G, IsOpen (K : Set G) ∧
      ∀ i, ∀ g : K, ∃ u : C(X, ℝ), ∀ x, Circle.exp (u x) = f i (g • x) / f i x := by
  refine ⟨⨅ i, preserving G (f i), ?_, fun i g ↦ Subgroup.mem_iInf.mp g.property i⟩
  rw [Subgroup.coe_iInf]
  exact isOpen_iInter_of_finite fun i ↦ isOpen_preserving G (f i)

end TopologyByExample.TorusRigidity
