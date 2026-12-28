/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ComplexDynamics.JuliaGraphs
public import TopologyByExample.Theorems.ComplexDynamics.QuadraticBackwardOrbits
import TopologyByExample.Theorems.ComplexDynamics.QuadraticExpansion
import TopologyByExample.Theorems.ComplexDynamics.HolomorphicBackward
import TopologyByExample.Theorems.ComplexDynamics.PlaneSchottky
import TopologyByExample.Theorems.ComplexDynamics.QuadraticComplements
import Mathlib.Topology.Algebra.Group.Basic

/-!
# The skew product of the quadratic family

The joint map fixing the parameter and advancing the orbit is
continuous and open, including along the critical line. Closures
of completely invariant sets therefore remain completely invariant.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Function Set Topology

namespace TopologyByExample

/-- One step of the quadratic dynamics with the parameter retained. -/
noncomputable def quadraticSkew (p : ℂ × ℂ) : ℂ × ℂ := (p.1, quadraticMap p.1 p.2)

/-- Iteration preserves the parameter and iterates the corresponding map. -/
theorem iterate_quadraticSkew (c z : ℂ) (n : ℕ) :
    quadraticSkew^[n] (c, z) = (c, (quadraticMap c)^[n] z) := by
  induction n with
  | zero => rfl
  | succ n ih => rw [iterate_succ_apply', ih, iterate_succ_apply']; rfl

/-- The quadratic skew product is continuous. -/
theorem continuous_quadraticSkew : Continuous quadraticSkew :=
  continuous_fst.prodMk continuous_uncurry_quadraticMap

/-- Openness follows by factoring through the square map and a shear. -/
theorem isOpenMap_quadraticSkew : IsOpenMap quadraticSkew := by
  have h := (Homeomorph.shearAddRight ℂ).isOpenMap.comp
    ((IsOpenMap.id (X := ℂ)).prodMap (Complex.isOpenQuotientMap_pow 2).isOpenMap)
  have he : quadraticSkew =
      (Homeomorph.shearAddRight ℂ) ∘ Prod.map id (fun z : ℂ ↦ z ^ 2) := by
    ext p
    · rfl
    · exact add_comm _ _
  rw [he]
  exact h

/-- Complete invariance of the graph of Julia sets over any
parameter set. -/
theorem preimage_quadraticSkew_juliaGraph_inter_fst (A : Set ℂ) :
    quadraticSkew ⁻¹' (quadraticJuliaGraph ∩ Prod.fst ⁻¹' A) =
      quadraticJuliaGraph ∩ Prod.fst ⁻¹' A := by
  ext p
  exact and_congr (quadraticMap_mem_juliaSet_iff (c := p.1) (z := p.2)) Iff.rfl

/-- Complete invariance survives passage to the closure. -/
theorem preimage_quadraticSkew_closure {S : Set (ℂ × ℂ)} (hs : quadraticSkew ⁻¹' S = S) :
    quadraticSkew ⁻¹' closure S = closure S := by
  rw [isOpenMap_quadraticSkew.preimage_closure_eq_closure_preimage continuous_quadraticSkew, hs]

/-- In a completely invariant set containing the critical point,
the closure contains the entire Julia fibre, except possibly for
the power map. -/
theorem juliaSet_subset_closure_of_preimage_quadraticSkew {S : Set (ℂ × ℂ)} {c : ℂ}
    (hs : quadraticSkew ⁻¹' S = S) (hc : c ≠ 0) (h : (c, 0) ∈ S) :
    juliaSet c ⊆ Prod.mk c ⁻¹' closure S := by
  have hb : juliaSet c ⊆ closure (backwardSaturation (quadraticMap c) {0}) :=
    frontier_subset_closure_backwardSaturation plane_schottky (differentiable_quadraticMap c)
      (isCompact_filledJuliaSet c).isClosed (nontrivial_backwardSaturation_singleton_iff.mpr
        (Or.inl hc))
  refine hb.trans (closure_minimal ?_ (isClosed_closure.preimage
    (continuous_const.prodMk continuous_id)))
  intro z hz
  obtain ⟨n, hn⟩ := mem_backwardSaturation.mp hz
  have he : quadraticSkew^[n] (c, z) ∈ S := by
    rw [iterate_quadraticSkew, show (quadraticMap c)^[n] z = 0 from hn]
    exact h
  change (c, z) ∈ quadraticSkew^[n] ⁻¹' S at he
  rw [preimage_iterate_eq, iterate_fixed hs] at he
  exact subset_closure he

end TopologyByExample
