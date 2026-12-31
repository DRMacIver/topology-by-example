/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlanarLipschitz.Layers
import Mathlib.Tactic.Linarith

/-!
# Detecting the first positive test on an enclosing frontier

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Metric Function
open TopologyByExample.PlaneFixed

namespace TopologyByExample.PlanarLipschitz

variable {K U : Set ℂ} {C : Carrier K} {δ a t ρ : ℝ}
  {r : ℕ → ℝ} {p : ℕ → ℂ} {g : ℕ → ℂ → ℝ} {j : ℕ}

/-- The exterior of a thickening stays outside any bounded open set whose
frontier is contained in that thickening. -/
theorem exterior_outside (C : Carrier K) (ht : t ≤ 1) (ho : IsOpen U)
    (hu : Bornology.IsBounded U) (hf : frontier U ⊆ thickening t K) :
    C.exterior (thickening t K) ⊆ Uᶜ := by
  intro z hz hzu
  have hs : C.exterior (thickening t K) ⊆ U := by
    refine C.preconnected.subset_of_closure_inter_subset ho ⟨z, hz, hzu⟩ ?_
    rintro w ⟨hw, hw'⟩
    by_contra hn
    exact C.sub hw' (hf ⟨hw, fun h ↦ hn (interior_subset h)⟩)
  apply NormedSpace.unbounded_univ ℝ ℂ
  have h := (hu.subset hs).union (C.cobounded (thickening_mono ht K))
  rwa [union_compl_self] at h

/-- Follow a circle from outside the open set up to the first point on
its frontier. The initial connected portion stays outside the open set. -/
private theorem circle_to_frontier {p w : ℂ} (ho : IsOpen U) (hρ : 0 ≤ ρ)
    (hw : w ∈ sphere p ρ) (hu : w ∉ U) (hx : ∃ z ∈ sphere p ρ, z ∈ U) :
    ∃ v ∈ sphere p ρ, v ∈ frontier U ∧
      ∃ T ⊆ sphere p ρ, IsPreconnected T ∧ w ∈ T ∧ v ∈ T ∧ T ⊆ Uᶜ := by
  obtain ⟨x, hx, hx'⟩ := hx
  obtain ⟨γ, hγ⟩ := (isPathConnected_sphere plane_rank p hρ).joinedIn _ hw _ hx
  let f (z : ℂ) := infDist z U - infDist z Uᶜ
  have hf : Continuous f := (continuous_infDist_pt _).sub (continuous_infDist_pt _)
  have hwf : 0 ≤ f w := sub_nonneg.mpr (by
    rw [infDist_zero_of_mem (show w ∈ Uᶜ from hu)]
    exact infDist_nonneg)
  have hxf (z : ℂ) (hz : z ∈ U) : f z < 0 := by
    have hne : Uᶜ.Nonempty := ⟨w, hu⟩
    unfold f
    rw [infDist_zero_of_mem hz]
    exact sub_neg.mpr ((ho.isClosed_compl.notMem_iff_infDist_pos hne).mp
      (show z ∉ Uᶜ from not_not.mpr hz))
  obtain ⟨v, hv, he, T, ht, hc, hw', hv', hfar⟩ := initial_part γ _ hf hwf (hxf x hx').le
  have hs : T ⊆ Uᶜ := fun z hz h ↦ (hfar _ hz).not_gt (hxf z h)
  have hm : range γ ⊆ sphere p ρ := range_subset_iff.mpr hγ
  refine ⟨v, hm hv, ⟨?_, fun h ↦ hs hv' (interior_subset h)⟩,
    T, ht.trans hm, hc, hw', hv', hs⟩
  unfold f at he
  rw [infDist_zero_of_mem (hs hv'), sub_zero] at he
  exact (mem_closure_iff_infDist_zero ⟨x, hx'⟩).mpr he

/-- Each nonexcluded radius in a layer occurs on the enclosing frontier.
The enclosing region need not be simply connected. -/
theorem layer_frontier (ho : IsOpen U) (hu : Bornology.IsBounded U) (hk : K ⊆ U)
    (hs : thickening δ K ⊆ U) (hf : frontier U ⊆ thickening (r 0) K)
    (hδ : 0 < δ) (ha : δ ≤ a) (hm : Monotone r) (h₀ : 2 * δ ≤ r 0) (hr : r j ≤ 1)
    (hb : ∀ i ≤ j, Barrier C δ a (r i) (r (i + 1)) (p i) (g i))
    (hρ : ρ ∈ Icc (2 * a) (3 * a) \ excluded p r j) :
    ∃ v ∈ sphere (p j) ρ, v ∈ layer (frontier U) g j := by
  have hj := hb _ le_rfl
  obtain ⟨w, hw, he, hp⟩ := hj.radial _ hρ.1
  have hw' := exterior_outside C hr ho hu
    (hf.trans (thickening_mono (hm (Nat.zero_le j)) K)) he
  obtain ⟨x, hx, hx'⟩ := hj.contact _ hρ.1
  obtain ⟨v, hv, he', T, hT, ht, hwT, hvT, hsub⟩ :=
    circle_to_frontier ho (by linarith [hρ.1.1]) hw hw' ⟨x, hx, hk hx'⟩
  refine ⟨v, hv, layer_mem hδ ha hm h₀ hr hb hρ he hp ht hwT ?_ hvT he'⟩
  intro z hz
  exact ⟨le_of_not_gt fun h ↦ hsub hz
    (hs ((mem_thickening_iff_infDist_lt C.conn.nonempty).mpr h)),
    z, hT hz, by rwa [dist_self]⟩

end TopologyByExample.PlanarLipschitz
