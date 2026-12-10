/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp1672.Geometry
public import TopologyByExample.OpenProblems.Solutions.TbeOp1672.Boundary
import Mathlib.Tactic

/-!
# The bottom circle of the winding space

The small-panel neighborhood theorem supplies connected neighborhoods on the limiting
circle. All seam circles and panels lie in one component, whose closure contains the
bottom circle as well.

The proof was written by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked by Claude
agents and by Lean.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

public section

open Set Filter Topology
open scoped unitInterval

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1672

private theorem hits_upper (n : ℕ) (a : Angle) : ∃ i, (seam n, a) ∈ panel n i := by
  obtain ⟨i, z, hz⟩ := seam_coverage n 0 (Or.inl rfl) a
  exact ⟨i, (0, z), Prod.ext rfl hz⟩

private theorem hits_lower (n : ℕ) (i : Fin (n + 1)) : ∃ a, (seam (n + 1), a) ∈ panel n i :=
  ⟨_, (1, 0), Prod.ext (height_one n) rfl⟩

private theorem low_points (N : ℕ) : ∃ δ > 0, ∀ z ∈ spaceSet, dist z.1 (0 : I) < δ →
    z.1 = 0 ∨ ∃ n ≥ N, ∃ i, z ∈ panel n i := by
  refine ⟨(seam N : ℝ), ?_, ?_⟩
  · change 0 < 1 / ((N : ℝ) + 1 + 0)
    positivity
  · intro z hz ht
    rcases hz with hz | ⟨n, i, hzi⟩
    · exact Or.inl hz
    · refine Or.inr ⟨n, ?_, i, hzi⟩
      change |(z.1 : ℝ) - 0| < (seam N : ℝ) at ht
      rw [sub_zero, abs_of_nonneg z.1.property.1] at ht
      by_contra! hn
      have hl : seam N ≤ z.1 :=
        (strictAnti_seam.antitone (Nat.succ_le_of_lt hn)).trans (panel_height hzi).1
      exact ht.not_ge hl

/-- A boundary point in the limiting circle has connected neighborhoods of arbitrarily
small radius in the winding space. -/
theorem bottom_nhds (z : spaceSet) (hz : z.val.1 = 0) (U : Set spaceSet) (hU : U ∈ 𝓝 z) :
    ∃ V ∈ 𝓝 z, IsPreconnected V ∧ V ⊆ U := by
  let : LocallyConnectedSpace Angle :=
    (QuotientAddGroup.isOpenQuotientMap_mk (N := AddSubgroup.zmultiples (1 : ℝ))).isQuotientMap
      |>.isCoinducing.locallyConnectedSpace
  exact bottom_connected_nhds tendsto_seam panel panel_subset (fun n i ↦ (connected_panel n i).2)
    hits_upper hits_lower (fun r hr ↦ panels_small hr) low_points z hz U hU

/-- The entire winding space is connected. -/
theorem connected_spaceSet : IsConnected spaceSet := by
  let C := connectedComponentIn spaceSet (seam 0, 0)
  have hCX : C ⊆ spaceSet := connectedComponentIn_subset _ _
  have hattach {H : Set (I × Angle)} (hH : IsPreconnected H) (hHX : H ⊆ spaceSet)
      {a : I × Angle} (ha : a ∈ H) (hc : a ∈ C) : H ⊆ C := by
    change H ⊆ connectedComponentIn spaceSet _
    rw [connectedComponentIn_eq hc]
    exact hH.subset_connectedComponentIn ha hHX
  let arc (n : ℕ) := range (Prod.mk (seam n) : Angle → I × Angle)
  have hseamX (n : ℕ) : arc n ⊆ spaceSet := by
    rintro _ ⟨a, rfl⟩
    obtain ⟨i, hi⟩ := hits_upper n a
    exact panel_subset n i hi
  have harc (n : ℕ) : IsPreconnected (arc n) :=
    isPreconnected_range (continuous_const.prodMk continuous_id)
  have hseams (n : ℕ) : arc n ⊆ C := by
    induction n with
    | zero =>
      exact hattach (harc 0) (hseamX 0) (mem_range_self (0 : Angle))
        (mem_connectedComponentIn (hseamX 0 (mem_range_self (0 : Angle))))
    | succ n ih =>
      obtain ⟨i, hi⟩ := hits_upper n 0
      have hP := hattach (connected_panel n i).2 (panel_subset n i) hi 
        (ih (mem_range_self (0 : Angle)))
      obtain ⟨a, ha⟩ := hits_lower n i
      exact hattach (harc _) (hseamX _) (mem_range_self a) (hP ha)
  refine ⟨⟨(0, 0), Or.inl rfl⟩, isPreconnected_connectedComponentIn.subset_closure hCX ?_⟩
  rintro ⟨t, a⟩ (hzero | ⟨n, i, hi⟩)
  · change t = 0 at hzero
    subst t
    exact mem_closure_of_tendsto (tendsto_seam.prodMk_nhds (tendsto_const_nhds (x := a)))
      (Eventually.of_forall fun n ↦ hseams n (mem_range_self a))
  · obtain ⟨b, hb⟩ := hits_lower n i
    exact subset_closure (hattach (connected_panel n i).2 (panel_subset n i) hb
      (hseams (n + 1) (mem_range_self b)) hi)

end TopologyByExample.OpenProblems.Solutions.TbeOp1672
