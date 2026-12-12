/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Solutions.CpDimensionQuotients.CoordinateImage
public import Mathlib.Topology.ContinuousMap.StoneWeierstrass

/-!
# Pointwise closure of a family of coordinates

Suppose a coordinate family contains the rational constants and is closed under sums
and products. Stone–Weierstrass and continuity of evaluation identify its pointwise
closure with the full pullback from the coordinate image.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Function Topology TopologicalSpace TopologyByExample.OpenProblems

namespace TopologyByExample.OpenProblems.Solutions.CpDimensionQuotients
variable {X : Type} [TopologicalSpace X]

/-- The constant real function as a point of the pointwise function space. -/
def cpConst (a : ℝ) : CpSpace X := ⟨fun _ ↦ a, continuous_const⟩
/-- Pointwise addition of two continuous real functions. -/
def cpAdd (f g : CpSpace X) : CpSpace X := ⟨fun x ↦ f.val x + g.val x, f.prop.add g.prop⟩
/-- Pointwise multiplication of two continuous real functions. -/
def cpMul (f g : CpSpace X) : CpSpace X := ⟨fun x ↦ f.val x * g.val x, f.prop.mul g.prop⟩

private theorem ev (x : X) : Continuous (fun f : CpSpace X ↦ f.val x) :=
  (continuous_apply x).comp continuous_subtypeVal

/-- The pointwise closure of a coordinate algebra is the full pullback from its image. -/
theorem closed_hull_eq [CompactSpace X] (A : Set (CpSpace X))
    (hr : ∀ q : ℚ, cpConst (q : ℝ) ∈ A)
    (ha : ∀ f ∈ A, ∀ g ∈ A, cpAdd f g ∈ A)
    (hm : ∀ f ∈ A, ∀ g ∈ A, cpMul f g ∈ A) :
    closure A = range (pull (project A)) := by
  refine Subset.antisymm (closure_minimal (fun f hf ↦ coord_factors A hf)
    (closed_pull _ (quotient_project A))) ?_
  have cc (a : ℝ) : cpConst a ∈ closure A :=
    map_mem_closure (f := cpConst) ((continuous_pi fun _ ↦ continuous_id).subtype_mk _)
      (Rat.denseRange_cast a) (by rintro _ ⟨q, rfl⟩; exact hr q)
  have ca : Continuous (uncurry (cpAdd (X := X))) :=
    (continuous_pi fun x ↦ ((ev x).comp continuous_fst).add
      ((ev x).comp continuous_snd)).subtype_mk _
  have cm : Continuous (uncurry (cpMul (X := X))) :=
    (continuous_pi fun x ↦ ((ev x).comp continuous_fst).mul
      ((ev x).comp continuous_snd)).subtype_mk _
  let P (f : C(Image A, ℝ)) : CpSpace X := pull (project A) ⟨f, f.continuous⟩
  have hp : Continuous P := (continuous_pi fun x ↦ continuous_eval_const (project A x)).subtype_mk _
  let alg : Subalgebra ℝ C(Image A, ℝ) :=
    { carrier := P ⁻¹' closure A
      zero_mem' := cc 0
      one_mem' := cc 1
      add_mem' := fun hf hg ↦ map_mem_closure₂ ca hf hg ha
      mul_mem' := fun hf hg ↦ map_mem_closure₂ cm hf hg hm
      algebraMap_mem' := fun a ↦ cc a }
  have sep : alg.SeparatesPoints := by
    intro x y hxy
    have h : ∃ f : A, x.val f ≠ y.val f := by
      by_contra! hn; exact hxy (Subtype.ext (funext hn))
    obtain ⟨f, hf⟩ := h
    let t : C(Image A, ℝ) := ⟨fun p ↦ p.val f, (continuous_apply f).comp continuous_subtypeVal⟩
    exact ⟨t, ⟨t, subset_closure f.prop, rfl⟩, hf⟩
  rintro _ ⟨g, rfl⟩
  let t : C(Image A, ℝ) := ⟨g.val, g.prop⟩
  have h := ContinuousMap.continuousMap_mem_subalgebra_closure_of_separatesPoints alg sep t
  change t ∈ closure (P ⁻¹' closure A) at h
  rw [(isClosed_closure.preimage hp).closure_eq] at h
  exact h

end TopologyByExample.OpenProblems.Solutions.CpDimensionQuotients
