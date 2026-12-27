/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.NarrowPFactor

/-!
# Countability of uniformly separated families

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.NarrowP

variable {G : Type} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]

/-- No left-uniformly separated family in a narrow group is uncountable. -/
theorem IsNarrow.countable {I : Type} (h : IsNarrow G) (x : I → G) {U : Set G}
    (hu : U ∈ 𝓝 (1 : G)) (hsep : ∀ i j, i ≠ j → (x i)⁻¹ * x j ∉ U) : Countable I := by
  have hc : Continuous (fun p : G × G ↦ p.1⁻¹ * p.2) := continuous_fst.inv.mul continuous_snd
  have hn := hc.tendsto' (1, 1) (1 : G) (inv_mul_cancel _)
  obtain ⟨A, ha, B, hb, ht⟩ := mem_nhds_prod_iff.mp (hn hu)
  obtain ⟨D, hd, hcov⟩ := h _ isOpen_interior (mem_interior_iff_mem_nhds.mpr (inter_mem ha hb))
  choose f hf hv using fun i ↦ hcov (x i)
  have : Countable D := hd.to_subtype
  apply Function.Injective.countable (f := fun i ↦ (⟨f i, hf i⟩ : D))
  intro i j he
  by_contra hij
  have e : f i = f j := congrArg Subtype.val he
  apply hsep i j hij
  have hm := ht (show ((f i)⁻¹ * x i, (f j)⁻¹ * x j) ∈ A ×ˢ B from
    ⟨(interior_subset (hv i)).1, (interior_subset (hv j)).2⟩)
  change ((f i)⁻¹ * x i)⁻¹ * ((f j)⁻¹ * x j) ∈ U at hm
  simpa only [e, mul_inv_rev, inv_inv, mul_assoc, mul_inv_cancel_left] using hm

end TopologyByExample.NarrowP
