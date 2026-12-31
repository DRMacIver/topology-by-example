/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlanarLipschitz.Neighbourhoods
public import TopologyByExample.Theorems.PlanarLipschitz.Chains
public import Mathlib.LinearAlgebra.Complex.FiniteDimensional
public import Mathlib.Topology.MetricSpace.HausdorffDistance
import Mathlib.Tactic.Linarith

/-!
# Retaining finitely many paths in a compact connected subset

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Metric Function

namespace TopologyByExample.PlanarLipschitz

variable {K U H : Set ℂ} {a : ℝ}

/-- Choose one path for every requested pair that can be joined as
indicated. Keep the original compact connected set and these path images. -/
theorem finite_paths (hk : IsCompact H) (hc : IsConnected H) (hs : H ⊆ U)
    (a : ℝ) (F : Finset (ℂ × ℂ)) :
    ∃ T, H ⊆ T ∧ T ⊆ U ∧ IsCompact T ∧ IsConnected T ∧
      ∀ z ∈ F, z.1 ∈ H → JoinedIn (U ∩ ball z.1 a) z.1 z.2 →
        JoinedIn (T ∩ ball z.1 a) z.1 z.2 := by
  classical
  induction F using Finset.induction_on with
  | empty =>
    exact ⟨H, Subset.refl _, hs, hk, hc, fun _ h ↦ (Finset.notMem_empty _ h).elim⟩
  | @insert z F _ ih =>
    obtain ⟨T, ht, hu, hk', hc', h⟩ := ih
    by_cases hz : z.1 ∈ H ∧ JoinedIn (U ∩ ball z.1 a) z.1 z.2
    · obtain ⟨hx, γ, hγ⟩ := hz
      have h₁ : range γ ⊆ U := range_subset_iff.mpr fun t ↦ (hγ t).1
      have h₂ : IsConnected (T ∪ range γ) :=
        ⟨hc'.nonempty.mono subset_union_left, hc'.isPreconnected.union _ (ht hx)
          ⟨0, γ.source⟩ (isPreconnected_range γ.continuous)⟩
      refine ⟨T ∪ range γ, ht.trans subset_union_left, union_subset hu h₁,
        hk'.union (isCompact_range γ.continuous), h₂, ?_⟩
      intro w hw hw' hj
      rcases Finset.mem_insert.mp hw with rfl | hmem
      · exact ⟨γ, fun t ↦ ⟨Or.inr (mem_range_self t), (hγ t).2⟩⟩
      exact (h _ hmem hw' hj).mono (fun _ hw ↦ ⟨Or.inl hw.1, hw.2⟩)
    refine ⟨T, ht, hu, hk', hc', ?_⟩
    intro w hw hw' hj
    rcases Finset.mem_insert.mp hw with rfl | hmem
    · exact (hz ⟨hw', hj⟩).elim
    exact h _ hmem hw' hj

/-- A sufficiently thin closed neighbourhood of a continuum stays inside
the prescribed open set and is still a continuum. -/
theorem inner_continuum (hk : IsCompact K) (hc : IsConnected K) (hu : IsOpen U)
    (hs : K ⊆ U) (ha : 0 < a) :
    ∃ c > 0, 16 * c ≤ a ∧ ∃ H, thickening c K ⊆ H ∧ H ⊆ U ∧ IsCompact H ∧
      IsConnected H := by
  obtain ⟨ε, he, h⟩ := hk.exists_thickening_subset_open hu hs
  let c := min (a / 16) (ε / 2)
  have h₁ : 0 < c := lt_min (by linarith) (by linarith)
  have h₂ : c < ε := lt_of_le_of_lt (min_le_right _ _) (by linarith)
  have h₃ : IsConnected (thickening c K) :=
    ⟨hc.nonempty.mono (self_subset_thickening h₁ K), preconnected_thickening hc h₁⟩
  refine ⟨c, h₁, by linarith [show c ≤ a / 16 from min_le_left _ _],
    closure (thickening c K), subset_closure, ?_,
    hk.isBounded.thickening.isCompact_closure, h₃.closure⟩
  exact (closure_thickening_subset_cthickening _ _).trans
    ((cthickening_subset_thickening' he h₂ K).trans h)

end TopologyByExample.PlanarLipschitz
