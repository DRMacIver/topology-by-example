/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LeafBundle012
public import TopologyByExample.Theorems.DomainProducts
public import TopologyByExample.Theorems.DomainTheoryOperatorTransfers
import Mathlib.Tactic.TypeStar

/-!
# Sobriety of the double of the evaluation power

An irreducible subset projects to a singleton in a sober T₁ space. Apply this to
the projection from the double, whose fibres have at most two points.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample

/-- A T₁ space mapping continuously with discrete fibres into a sober T₁ space is sober. -/
theorem soberSpace_of_discrete_fibres {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    [T1Space X] [T1Space Y] [SoberSpace Y] {f : X → Y} (hf : Continuous f)
    (hd : ∀ y, IsDiscrete (f ⁻¹' {y})) : SoberSpace X where
  sober {F} hi _ := by
    obtain ⟨y, hy⟩ := QuasiSober.sober (hi.image f hf.continuousOn).closure isClosed_closure
    rw [IsGenericPoint, closure_singleton] at hy
    have hsub : F ⊆ f ⁻¹' {y} := by
      rw [hy]
      exact fun x hx ↦ subset_closure (mem_image_of_mem f hx)
    have hsing := ((hd y).mono hsub).subsingleton_of_isPreirreducible hi.isPreirreducible
    obtain ⟨x, hx⟩ := hi.nonempty
    refine ⟨x, ?_⟩
    rw [IsGenericPoint, closure_singleton, hsing.eq_singleton_of_mem hx]

namespace EvaluationGlue

/-- Identifying two copies of any subset of a sober T₁ space preserves sobriety. -/
theorem sober_double {B : Type} [TopologicalSpace B] [T1Space B] [SoberSpace B]
    (S : Set B) : SoberSpace (Double S) := by
  have : T1Space (Double S) := by
    constructor
    intro x
    rw [← isOpen_compl_iff]
    intro i
    rw [preimage_compl, isOpen_compl_iff]
    have hinj : Function.Injective (copy S i) := fun _ _ h ↦ congrArg Double.base h
    exact ((finite_singleton x).preimage hinj.injOn).isClosed
  have h : Continuous (Double.base (S := S)) := continuous_def.mpr fun _ ho _ ↦ ho
  apply soberSpace_of_discrete_fibres h
  intro y
  have hf : (Double.base (S := S) ⁻¹' {y}).Finite := by
    refine Set.Finite.of_injOn (f := Double.side) (fun _ _ ↦ mem_univ _) ?_ finite_univ
    intro x hx z hz he
    exact Double.ext ((show x.base = y from hx).trans (show z.base = y from hz).symm) he
  exact hf.isDiscrete

/-- The evaluation power of the compactified rationals is sober. -/
theorem ambient_sober : SoberSpace Ambient := by
  have : SoberSpace (OnePoint ℚ) := OnePoint.soberSpace_of_t2
  exact soberSpace_pi

/-- The double of the evaluation power is sober. -/
theorem sober : SoberSpace Space := by
  have := ambient_sober
  exact sober_double _

end EvaluationGlue

end TopologyByExample
