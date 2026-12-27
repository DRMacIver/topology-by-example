/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BanachCK.Rows
import TopologyByExample.Theorems.Banach.Sequence.C0Map

/-!
# The exponential law for C₀

On arbitrary topological spaces X and Y, the supremum-norm space
C₀(X × Y,E) is linearly isometric to C₀(X,C₀(Y,E)). The key to
uncurrying is that a compact family of functions vanishing at infinity
vanishes uniformly at infinity.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Metric Topology
open scoped ZeroAtInfty

namespace TopologyByExample.BanachCK.C0

open Banach

variable {X Y E : Type*} [TopologicalSpace X] [TopologicalSpace Y] [NormedAddCommGroup E]

/-- Compact families of functions vanish uniformly at infinity. -/
theorem exists_compact_uniform_norm_lt {s : Set C₀(Y, E)} (hs : IsCompact s)
    {ε : ℝ} (hε : 0 < ε) : ∃ k : Set Y, IsCompact k ∧ ∀ g ∈ s, ∀ y ∉ k, ‖g y‖ < ε := by
  obtain ⟨t, ht⟩ := hs.elim_finite_subcover (fun g ↦ ball g (ε / 2)) (fun _ ↦ isOpen_ball)
    (fun g _ ↦ mem_iUnion.mpr ⟨g, mem_ball_self (half_pos hε)⟩)
  choose k hk hm using fun g : C₀(Y, E) ↦ exists_compact_norm_lt g (half_pos hε)
  refine ⟨_, t.isCompact_biUnion (fun i _ ↦ hk i), fun g hg y hy ↦ ?_⟩
  obtain ⟨a, ha, hd⟩ := mem_iUnion₂.mp (ht hg)
  have hw := hm a y (fun h ↦ hy (mem_iUnion₂.mpr ⟨a, ha, h⟩))
  have hd' : ‖a y - g y‖ < ε / 2 := by
    rw [← dist_eq_norm]
    exact (dist_c0_apply_le a g y).trans_lt ((dist_comm _ _).trans_lt (mem_ball.mp hd))
  exact (norm_le_norm_add_norm_sub (a y) (g y)).trans_lt
    ((add_lt_add hw hd').trans_eq (add_halves _))

/-- Joint continuity of evaluation with the supremum norm. -/
theorem continuous_uncurry (g : C₀(X, C₀(Y, E))) : Continuous (fun p : X × Y ↦ g p.1 p.2) := by
  refine continuous_iff_continuousAt.mpr fun p ↦ Metric.tendsto_nhds.mpr fun ε hε ↦ ?_
  have hx := ((map_continuous g).comp (continuous_fst (Y := Y))).tendsto p
  have hy := ((map_continuous (g p.1)).comp continuous_snd).tendsto p
  filter_upwards [Metric.tendsto_nhds.mp hx _ (half_pos hε),
    Metric.tendsto_nhds.mp hy _ (half_pos hε)] with q hq hq'
  exact (dist_triangle _ (g p.1 q.2) _).trans_lt
    ((add_lt_add ((dist_c0_apply_le _ _ _).trans_lt hq) hq').trans_eq (add_halves _))

/-- Uncurry a function vanishing at infinity. -/
def uncurry (g : C₀(X, C₀(Y, E))) : C₀(X × Y, E) where
  toFun p := g p.1 p.2
  continuous_toFun := continuous_uncurry g
  zero_at_infty' := by
    refine Metric.tendsto_nhds.mpr fun ε hε ↦ ?_
    obtain ⟨s, hs, h⟩ := exists_compact_norm_lt g hε
    obtain ⟨t, ht, h'⟩ := exists_compact_uniform_norm_lt
      ((zero_at_infty g).isCompact_insert_range_of_cocompact (map_continuous g)) hε
    refine mem_cocompact.mpr ⟨_, hs.prod ht, fun p hp ↦ ?_⟩
    change dist (g p.1 p.2) 0 < ε
    rw [dist_zero_right]
    by_cases hx : p.1 ∈ s
    · exact h' _ (Or.inr (mem_range_self _)) _ (fun hy ↦ hp ⟨hx, hy⟩)
    exact (norm_apply_le _ _).trans_lt (h p.1 hx)

/-- Currying is a linear isometry, with no local compactness assumptions. -/
def curryIsometry {𝕜 : Type*} [NontriviallyNormedField 𝕜] [NormedSpace 𝕜 E] :
    C₀(X × Y, E) ≃ₗᵢ[𝕜] C₀(X, C₀(Y, E)) where
  toFun := curry
  invFun := uncurry
  left_inv _ := rfl
  right_inv _ := rfl
  map_add' _ _ := rfl
  map_smul' _ _ := rfl
  norm_map' f := by
    refine le_antisymm ((norm_le (norm_nonneg _)).mpr fun x ↦
      (norm_le (norm_nonneg _)).mpr fun y ↦ norm_apply_le f (x, y)) ?_
    exact (norm_le (norm_nonneg _)).mpr fun p ↦
      (norm_apply_le (curry f p.1) p.2).trans (norm_apply_le (curry f) p.1)

end TopologyByExample.BanachCK.C0
