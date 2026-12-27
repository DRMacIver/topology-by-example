/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.WideDiscreteCountable

/-!
# Countable dependence of continuous maps on products of separable spaces

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function

namespace TopologyByExample.WideDiscrete

variable {I : Type} {Y : I → Type} [∀ i, TopologicalSpace (Y i)]
  [∀ i, SeparableSpace (Y i)]
  {Z : Type} [TopologicalSpace Z] [SecondCountableTopology Z] [T2Space Z]

/-- Use the closures of inverse images of a countable basis. -/
theorem depends {f : (∀ i, Y i) → Z} (hf : Continuous f) :
    ∃ J : Set I, J.Countable ∧ ∀ x y, (∀ i ∈ J, x i = y i) → f x = f y := by
  obtain ⟨B, hc, _, hb⟩ := exists_countable_basis Z
  have : Countable B := hc.to_subtype
  choose J hj he using fun U : B ↦ closure_support ccc_pi_of_separable
    ((hb.isOpen U.property).preimage hf)
  refine ⟨⋃ U, J U, countable_iUnion hj, ?_⟩
  intro x y h
  by_contra hn
  obtain ⟨V, W, hv, hw, hx, hy, hd⟩ := t2_separation hn
  obtain ⟨U, hu, hxu, hs⟩ := hb.mem_nhds_iff.mp (hv.mem_nhds hx)
  have hcl := he ⟨U, hu⟩ x (subset_closure hxu) y
    (fun i hi ↦ h i (mem_iUnion.mpr ⟨⟨U, hu⟩, hi⟩))
  obtain ⟨z, hz, hz'⟩ := mem_closure_iff.mp hcl (f ⁻¹' W) (hw.preimage hf) hy
  exact disjoint_left.mp hd (hs hz') hz

end TopologyByExample.WideDiscrete
