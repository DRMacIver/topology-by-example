/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CpTightness

/-!
# Small bases for spaces of pointwise convergence

Use finitely many evaluations with values prescribed in basic open sets
of the target. The relevant bounds are on the cardinality of the domain
and the weight of the target.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set TopologicalSpace Cardinal

namespace TopologyByExample.PointwiseFunctionSpace

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A domain of size at most continuum and a target of weight at most continuum
give a pointwise function space of weight at most continuum. -/
theorem weightAtMostContinuum (hx : #X ≤ 𝔠) (hy : WeightAtMostContinuum Y) :
    WeightAtMostContinuum (PointwiseFunctionSpace X Y) := by
  classical
  obtain ⟨B, hb, hc⟩ := hy.out
  let W (s : Finset (X × B)) : Set (PointwiseFunctionSpace X Y) :=
    ⋂ p ∈ s, (fun f : PointwiseFunctionSpace X Y ↦ f.toFun p.1) ⁻¹' p.2.val
  refine ⟨range W, isTopologicalBasis_of_isOpen_of_nhds ?_ ?_, mk_range_le.trans ?_⟩
  · rintro _ ⟨s, rfl⟩
    exact isOpen_biInter_finset fun p _ ↦
      (hb.isOpen p.2.property).preimage (continuous_eval p.1)
  · intro f U hf hu
    obtain ⟨s, V, hv, hsub⟩ := exists_finset_nhds (hu.mem_nhds hf)
    choose T ht hm htv using fun x ↦ hb.mem_nhds_iff.mp (hv x)
    let p (x : X) : X × B := (x, ⟨T x, ht x⟩)
    refine ⟨_, mem_range_self (s.image p), mem_iInter₂.mpr ?_, fun g hg ↦ hsub g ?_⟩
    · intro q hq
      obtain ⟨x, _, rfl⟩ := Finset.mem_image.mp hq
      exact hm x
    intro x hxs
    exact htv x (mem_iInter₂.mp hg (p x) (Finset.mem_image_of_mem p hxs))
  cases finite_or_infinite (X × B)
  · exact mk_le_aleph0.trans aleph0_le_continuum
  rw [mk_finset_of_infinite, mk_prod]
  exact (mul_le_mul' ((Cardinal.lift_le.mpr hx).trans_eq lift_continuum)
    ((Cardinal.lift_le.mpr hc).trans_eq lift_continuum)).trans_eq continuum_mul_self

end TopologyByExample.PointwiseFunctionSpace
