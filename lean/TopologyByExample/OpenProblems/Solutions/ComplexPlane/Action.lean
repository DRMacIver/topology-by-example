/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.ComplexPlane.Square
public import Mathlib.LinearAlgebra.Trace

/-!
# Self-maps and cycles in a one-dimensional homology group

An endomorphism of a one-dimensional vector space acts by multiplication by
its trace. For a homogeneous cycle, the same scaling law holds after pairing
the pushed-forward cycle with any cocycle.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample.ComplexPlane

open OpenProblems.Solutions.HSpaceObstruction

variable {X : Type} [TopologicalSpace X]

/-- Trace of the map induced in degree n on rational singular homology. -/
def tr (f : C(X, X)) (n : ℕ) : ℚ :=
  LinearMap.trace ℚ (SingularHomology ℚ X n) (singularHomologyMap ℚ f n).hom

private theorem trace_action {V : Type} [AddCommGroup V] [Module ℚ V]
    (hd : Module.finrank ℚ V = 1) (g : V →ₗ[ℚ] V) (x : V) :
    g x = LinearMap.trace ℚ V g • x := by
  have := Module.finite_of_finrank_pos (show 0 < Module.finrank ℚ V by omega)
  obtain ⟨v, _, h⟩ := finrank_eq_one_iff'.mp hd
  obtain ⟨a, ha⟩ := h (g v)
  have he : g = a • LinearMap.id := by
    ext y
    obtain ⟨b, rfl⟩ := h y
    rw [map_smul, ← ha, smul_comm]
    rfl
  rw [he, map_smul, LinearMap.trace_id, hd]
  simp

/-- Pairing a cocycle with the image of a cycle in a degree of rank one. -/
theorem eval_push {n : ℕ} (hd : Module.finrank ℚ (SingularHomology ℚ X n) = 1)
    (f : C(X, X)) (b : Total ℚ X →ₗ[ℚ] ℚ) (hb : ∀ c, b (bd c) = 0)
    (z : Total ℚ X) (hz : bd z = 0) (hn : part n z = z) :
    b (push f z) = tr f n * b z := by
  let c := push f z - tr f n • z
  have hcyc : bd c = 0 := by simp [c, hz]
  have hpart : part n c = c := by simp [c, part_push, hn]
  have hzero : hc n c = 0 := by
    rw [show c = push f z - tr f n • z from rfl, map_sub, hc_push n f z hz, map_smul, sub_eq_zero]
    exact trace_action hd (singularHomologyMap ℚ f n).hom _
  obtain ⟨w, hw⟩ := rep_hc n c hcyc hpart
  rw [hzero, map_zero, sub_zero] at hw
  have he := congrArg b hw
  simpa only [c, hb, map_sub, map_smul, smul_eq_mul, sub_eq_zero] using he

/-- An even-degree homology functional is unchanged by the chain parity involution. -/
theorem parity_two (x : Total ℚ X) : hc 2 (parity x) = hc 2 x := by
  induction x using total_induction with
  | zero => simp
  | add a b ha hb => simp [ha, hb]
  | smul r a ha => simp [ha]
  | single m p =>
    by_cases h : m = 2
    · subst m
      simp [parity_gen]
    · have hw : hc 2 (gen p : Total ℚ X) = 0 := by
        rw [← hc_inc_proj 2, proj_gen_of_ne h, map_zero, map_zero]
      simp [parity_gen, hw]

end TopologyByExample.ComplexPlane
