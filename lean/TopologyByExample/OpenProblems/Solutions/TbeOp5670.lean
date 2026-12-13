/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.NamedJKLM

/-!
# TBE-OP-5670: the modified telophase space is not bihomogeneous

We disprove `FrontierMined.PartialMatchModifiedTelophaseHasBihomogeneous`; in fact the modified
telophase space is not even homogeneous. The two points at infinity cannot be separated by
disjoint neighbourhoods. A point `x` of `[0, ∞)`, on the other hand, can be separated from every
other point, since any other point has a different coordinate and the coordinate map to
`[0, ∞]` is continuous. A homeomorphism preserves the property of having a point from which one
cannot be separated, so it cannot send a point at infinity to `0`. A short argument; not claimed
as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5670

open TopologyByExample TopologyByExample.OpenProblems Topology Filter Set ModifiedTelophase

/-- TBE-OP-5670 fails: no homeomorphism of the modified telophase space sends the point at
infinity `∞_E` to `0`, since `∞_E` cannot be separated from `∞_D` while `0` can be separated from
every other point. -/
theorem disproved : ¬FrontierMined.PartialMatchModifiedTelophaseHasBihomogeneous := by
  intro hb
  obtain ⟨k, hk, -⟩ := hb.out (top false) (emb 0)
  have hne : (𝓝 (top false) ⊓ 𝓝 (top true)).NeBot := inf_neBot_iff.2 fun U hU V hV ↦ by
    have : top true ∈ closure U := mem_of_mem_nhds (closure_mem_nhds_top U hU)
    obtain ⟨q, hqV, hqU⟩ := mem_closure_iff_nhds.1 this V hV
    exact ⟨q, hqU, hqV⟩
  have hne' : (𝓝 (emb 0) ⊓ 𝓝 (k (top true))).NeBot := by
    rw [← hk, ← k.map_nhds_eq, ← k.map_nhds_eq, ← map_inf k.injective]
    exact hne.map _
  have hcoord : coord (k (top true)) ≠ coord (emb 0) := by
    intro h
    have hr : k (top true) ≠ emb 0 := hk ▸ k.injective.ne (top_injective.ne (by decide))
    rcases eq_top_or_eq_emb (k (top true)) with ⟨j, hj⟩ | ⟨x, hx⟩
    · rw [hj] at h
      simp at h
    · rw [hx] at h hr
      simp only [coord_emb, ENNReal.coe_inj] at h
      exact hr (h ▸ rfl)
  have hmap : (map coord (𝓝 (emb 0) ⊓ 𝓝 (k (top true)))).NeBot := hne'.map _
  have hle : map coord (𝓝 (emb 0) ⊓ 𝓝 (k (top true))) ≤
      𝓝 (coord (emb 0)) ⊓ 𝓝 (coord (k (top true))) :=
    le_inf (map_mono inf_le_left |>.trans (continuous_coord.tendsto _))
      (map_mono inf_le_right |>.trans (continuous_coord.tendsto _))
  exact hmap.ne (le_bot_iff.1 (hle.trans (disjoint_nhds_nhds.2 hcoord.symm).le_bot))

end TopologyByExample.OpenProblems.Solutions.TbeOp5670
