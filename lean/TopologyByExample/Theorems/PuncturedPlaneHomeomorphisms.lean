/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.PuncturedPlane

/-!
# Homeomorphism-group values of the integer-punctured plane

The translation by `(1, 0)` is a fixed-point-free autohomeomorphism of the integer-punctured
plane, and the space is not compact (it is not closed in the plane).

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample

namespace IntegerPuncturedPlane

theorem add_one_mem {z : ℝ × ℝ} (hz : z ∈ region) : (z.1 + 1, z.2) ∈ region := by
  rcases hz with h | ⟨n, h1, h2⟩
  · exact Or.inl h
  · exact Or.inr ⟨n + 1, by push_cast; linarith, by push_cast; linarith⟩

theorem sub_one_mem {z : ℝ × ℝ} (hz : z ∈ region) : (z.1 - 1, z.2) ∈ region := by
  rcases hz with h | ⟨n, h1, h2⟩
  · exact Or.inl h
  · exact Or.inr ⟨n - 1, by push_cast; linarith, by push_cast; linarith⟩

/-- The translation by `(1, 0)` of the integer-punctured plane. -/
def shift : Space ≃ₜ Space where
  toFun z := ⟨(z.val.1 + 1, z.val.2), add_one_mem z.property⟩
  invFun z := ⟨(z.val.1 - 1, z.val.2), sub_one_mem z.property⟩
  left_inv z := by ext <;> simp
  right_inv z := by ext <;> simp
  continuous_toFun := by fun_prop
  continuous_invFun := by fun_prop

/-- The integer-punctured plane does not have the homeomorphism fixed-point property. -/
theorem not_homeomorphismFixedPointProperty : ¬HomeomorphismFixedPointProperty Space :=
  fun ⟨h⟩ ↦ by
  obtain ⟨z, hz⟩ := h shift
  have := congrArg (fun w : Space ↦ w.val.1) hz
  simp only [shift, Homeomorph.homeomorph_mk_coe, Equiv.coe_fn_mk] at this
  linarith

/-- The origin is not in the integer-punctured plane. -/
theorem zero_notMem_region : ((0 : ℝ), (0 : ℝ)) ∉ region := by
  rintro (h | ⟨n, h1, h2⟩)
  · exact h rfl
  · have h1' : (n : ℝ) < 0 := h1
    have h2' : (0 : ℝ) < n + 1 := h2
    have h3 : n < 0 := by exact_mod_cast h1'
    have h4 : (0 : ℤ) < n + 1 := by exact_mod_cast h2'
    omega

/-- The integer-punctured plane is not compact. -/
theorem not_compactSpace : ¬CompactSpace Space := fun hc ↦ by
  have hcl : IsClosed region := (isCompact_iff_compactSpace.2 hc).isClosed
  refine zero_notMem_region (hcl.mem_of_tendsto (f := fun k : ℕ ↦ ((0 : ℝ), 1 / ((k : ℝ) + 1)))
    (tendsto_const_nhds.prodMk_nhds tendsto_one_div_add_atTop_nhds_zero_nat)
    (Eventually.of_forall fun k ↦ Or.inl ?_))
  positivity

end IntegerPuncturedPlane

end TopologyByExample
