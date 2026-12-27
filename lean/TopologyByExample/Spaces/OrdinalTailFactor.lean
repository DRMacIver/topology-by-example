/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrdinalTailPattern
public import TopologyByExample.Spaces.NarrowPFactor

/-!
# Real factorisation and countably many translates

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.OrdinalTail

open RankedP ThinBranch
open scoped symmDiff

variable {I : Type} [LinearOrder I]

theorem tested_of_factor (h : RFactorizableGroup (Space I)) {f : Space I → ℝ}
    (hf : Continuous f) : Tested f := by
  obtain ⟨H, _, _, p, g, _, _, _, hp, _, _, he⟩ := h f hf
  obtain ⟨K, hk, hs⟩ := basic ((PSpace.isOpen_fiber hp (p 1)).mem_nhds
    (show 1 ∈ p ⁻¹' {p 1} from rfl))
  refine ⟨K, hk, fun x y hxy ↦ ?_⟩
  have h1 : x⁻¹ * y ∈ box 1 K := by
    change Agree (x.val ∆ y.val) ∅ K
    intro i hi
    simp only [mem_symmDiff, hxy i hi, notMem_empty]
    tauto
  have heq : p (x⁻¹ * y) = p 1 := hs h1
  rw [map_mul, map_inv, map_one, inv_mul_eq_one] at heq
  rw [he, he y, heq]

variable [Nonempty I] [WellFoundedLT I]

theorem factor (h : Short I ∨ Long I) : RFactorizableGroup (Space I) := by
  intro f hf
  obtain ⟨K, hk, he⟩ := tested h hf
  have := countable_pattern hk
  have : DiscreteTopology (Pattern K) := PSpace.discreteTopology_of_countable
  choose s hs using onto K
  refine ⟨Pattern K, inferInstance, inferInstance, pattern K, f ∘ s, inferInstance,
    inferInstance, inferInstance, continuous_pattern hk, onto K, continuous_of_discreteTopology,
    fun x ↦ ?_⟩
  exact he _ _ (pattern_eq.mp (hs _).symm)

theorem narrow (I : Type) [LinearOrder I] [Nonempty I] [WellFoundedLT I] :
    NarrowP.IsNarrow (Space I) := by
  intro U ho h1
  obtain ⟨K, hk, hs⟩ := basic (ho.mem_nhds h1)
  obtain ⟨D, hd, ht⟩ := representatives hk
  refine ⟨D, hd, fun x ↦ ?_⟩
  obtain ⟨y, hy, he⟩ := ht x
  refine ⟨y, hy, hs ?_⟩
  change Agree (y.val ∆ x.val) ∅ K
  intro i hi
  simp only [mem_symmDiff, he i hi, notMem_empty]
  tauto

end TopologyByExample.OrdinalTail
