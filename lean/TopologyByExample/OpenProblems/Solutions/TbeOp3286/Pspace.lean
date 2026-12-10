/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module
public import TopologyByExample.OpenProblems.RecentProgress2
public import Mathlib.Analysis.Real.Hyperreal
public import Mathlib.Topology.Algebra.Order.Field

/-!
# The order topology of the hyperreal field is a P-space

This file was written by Codex (OpenAI's AI model, GPT-6.2 Astra) and checked and edited by
Claude (Anthropic's AI model), working under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3286

/-- The hyperreal field carries its order topology. -/
instance instTopologicalSpaceHyperreal : TopologicalSpace Hyperreal := Preorder.topology _
/-- Intervals generate the chosen topology. -/
instance instOrderTopologyHyperreal : OrderTopology Hyperreal := ⟨rfl⟩

private theorem upper (x : ℕ → Hyperreal) : ∃ b : Hyperreal, ∀ n, x n < b := by
  choose f hf using fun n ↦ Hyperreal.ofSeq_surjective (x n)
  let b (j : ℕ) := (∑ k ∈ Finset.range (j + 1), |f k j|) + 1
  refine ⟨Hyperreal.ofSeq b, fun n ↦ ?_⟩
  rw [← hf n]
  apply Hyperreal.ofSeq_lt_ofSeq.mpr
  apply Filter.Eventually.filter_mono Nat.hyperfilter_le_atTop
  filter_upwards [eventually_ge_atTop n] with j hj
  have h := Finset.single_le_sum (f := fun k ↦ |f k j|)
    (fun k _ ↦ abs_nonneg (f k j)) (Finset.mem_range.mpr (by omega : n < j + 1))
  exact (le_abs_self (f n j)).trans h |>.trans_lt (lt_add_one _)

/-- A countable family of positive hyperreals has a strictly positive common lower bound. -/
theorem common_radius (r : ℕ → Hyperreal) (hr : ∀ n, 0 < r n) :
    ∃ δ : Hyperreal, 0 < δ ∧ ∀ n, δ < r n := by
  obtain ⟨b, hb⟩ := upper (fun n ↦ (r n)⁻¹)
  have bp := (inv_pos.mpr (hr 0)).trans (hb 0)
  exact ⟨b⁻¹, inv_pos.mpr bp, fun n ↦ (inv_lt_comm₀ bp (hr n)).mpr (hb n)⟩

/-- The hyperreal field with its order topology is a P-space. -/
theorem hyperreal_p : IsPSpace Hyperreal := by
  intro U hU
  apply isOpen_iff_mem_nhds.mpr
  intro x hx
  choose r hr hsub using fun n ↦ (nhds_basis_abs_sub_lt x).mem_iff.mp
    ((hU n).mem_nhds (mem_iInter.mp hx n))
  obtain ⟨δ, hδ, small⟩ := common_radius r hr
  apply (nhds_basis_abs_sub_lt x).mem_iff.mpr
  exact ⟨δ, hδ, fun y hy ↦ mem_iInter.mpr fun n ↦ hsub n (lt_trans hy (small n))⟩

/-- The P-space property passes to subspaces. -/
theorem induced_p {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y}
    (hf : IsInducing f) (hp : IsPSpace Y) : IsPSpace X := by
  intro U hU
  choose V ho he using fun n ↦ hf.isOpen_iff.mp (hU n)
  rw [show (⋂ n, U n) = f ⁻¹' (⋂ n, V n) by simp [preimage_iInter, he]]
  exact (hp V ho).preimage hf.continuous

/-- A product of two P-spaces is a P-space. -/
theorem prod_p {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    (hX : IsPSpace X) (hY : IsPSpace Y) : IsPSpace (X × Y) := by
  intro U hU
  apply isOpen_prod_iff.mpr
  intro x y h
  choose A B ha hb hx hy hs using fun n ↦
    isOpen_prod_iff.mp (hU n) x y (mem_iInter.mp h n)
  refine ⟨⋂ n, A n, ⋂ n, B n, hX A ha, hY B hb, mem_iInter.mpr hx, mem_iInter.mpr hy, ?_⟩
  exact fun z hz ↦ mem_iInter.mpr fun n ↦ hs n ⟨mem_iInter.mp hz.1 n, mem_iInter.mp hz.2 n⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp3286
