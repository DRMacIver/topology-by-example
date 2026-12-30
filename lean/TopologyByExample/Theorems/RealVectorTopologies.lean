/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OrderExtra
public import TopologyByExample.Spaces.RealDirectSum
public import TopologyByExample.Theorems.FeebleDenseSets
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Topology.Algebra.IsUniformGroup.Basic
import Mathlib.Topology.UniformSpace.Uniformizable

/-!
# Scaling in real topological vector spaces

In a pseudocompact vector space every neighbourhood of zero is the whole space.
For a nonmetrizable example of a real vector topology we use the countable direct sum.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample

/-- The direct-limit topology on finitely supported sequences is a vector topology. -/
theorem RealDirectSum.vectorTopology : RealVectorTopologySpace RealDirectSum :=
  ⟨inferInstance, inferInstance, inferInstance, ⟨continuous_smul⟩⟩

variable {X : Type*} [TopologicalSpace X]

/-- Small scalar multiples of a neighbourhood of any point are eventually inside
any prescribed neighbourhood of zero. Thus a proper closed neighbourhood of zero
would give a sequence of open sets witnessing failure of feeble compactness. -/
private theorem nhds_zero_eq_top [AddCommGroup X] [IsTopologicalAddGroup X] [Module ℝ X]
    [ContinuousSMul ℝ X] [RegularSpace X] (h : FeeblyCompactSpace X) :
    𝓝 (0 : X) = ⊤ := by
  refine top_unique fun S hs x ↦ ?_
  obtain ⟨C, hc, hc', hcs⟩ := exists_mem_nhds_isClosed_subset hs
  apply hcs
  by_contra hx
  let c (n : ℕ) : ℝ := 1 / (n + 1 : ℝ)
  let U (n : ℕ) := (fun y : X ↦ c n • y) ⁻¹' Cᶜ
  have ho (n) : IsOpen (U n) := hc'.isOpen_compl.preimage (continuous_const.smul continuous_id)
  have hn (n) : (U n).Nonempty := by
    have hne : c n ≠ 0 := by unfold c; positivity
    exact ⟨(c n)⁻¹ • x, by simpa only [U, mem_preimage, mem_compl_iff, smul_inv_smul₀ hne] using hx⟩
  obtain ⟨y, hy⟩ := h U ho hn
  have hv : (fun p : ℝ × X ↦ p.1 • p.2) ⁻¹' C ∈ 𝓝 ((0 : ℝ), y) :=
    continuous_smul.continuousAt.preimage_mem_nhds (by simpa using hc)
  rw [nhds_prod_eq] at hv
  obtain ⟨A, ha, B, hb, hm⟩ := mem_prod_iff.mp hv
  have ht : Tendsto c atTop (𝓝 0) := tendsto_one_div_add_atTop_nhds_zero_nat
  obtain ⟨n, ⟨z, hz, hz'⟩, hna⟩ := ((hy B hb).and_eventually (ht.eventually ha)).exists
  exact hz' (hm (show (c n, z) ∈ A ×ˢ B from ⟨hna, hz⟩))

/-- A pseudocompact real topological vector space is indiscrete, without
any separation hypothesis. -/
theorem RealVectorTopologySpace.indiscrete_of_pseudocompact
    [PseudocompactSpace X] [RealVectorTopologySpace X] : IndiscreteTopology X := by
  obtain ⟨g, m, hg, hm⟩ := RealVectorTopologySpace.out (X := X)
  let := IsTopologicalAddGroup.rightUniformSpace X
  have hz := nhds_zero_eq_top (X := X) FeeblyCompactSpace.of_completelyRegular
  have hall (x : X) : 𝓝 x = ⊤ := by
    refine top_unique fun S hs y ↦ ?_
    have h : (fun z ↦ x + z) ⁻¹' S ∈ 𝓝 (0 : X) :=
      (continuous_const.add continuous_id).continuousAt.preimage_mem_nhds (by simpa using hs)
    rw [hz] at h
    simpa using (show x + (-x + y) ∈ S from h (-x + y))
  exact IndiscreteTopology.of_forall_inseparable fun x y ↦ (hall x).trans (hall y).symm

end TopologyByExample
