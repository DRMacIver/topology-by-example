/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlanarLipschitz.PathCore
import Mathlib.Tactic.Linarith

/-!
# Retaining all short detours in a smaller neighbourhood

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Metric Function

namespace TopologyByExample.PlanarLipschitz

variable {K U T : Set ℂ} {p q x y z : ℂ} {a c : ℝ}

private theorem join_near (ht : thickening c K ⊆ T) (hp : p ∈ K) (hx : x ∈ K)
    (hd : dist p x < c) (ha : dist p z + c ≤ a) :
    JoinedIn (T ∩ ball z a) p x := by
  have hc := dist_nonneg.trans_lt hd
  exact join_balls (mem_ball.mpr (by linarith))
    (mem_ball.mpr (by linarith [dist_triangle_left x z p]))
    (fun _ h ↦ ht (mem_thickening_iff.mpr ⟨_, hp, mem_ball.mp h⟩))
    (fun _ h ↦ ht (mem_thickening_iff.mpr ⟨_, hx, mem_ball.mp h⟩)) (by linarith)

/-- It is enough to retain paths joining nearby net points, allowing
a small increase of the radius of the ball. -/
private theorem transfer_detour (ht : thickening c K ⊆ T) (hu : T ⊆ U) (ha : 16 * c ≤ a)
    (hp : p ∈ K) (hq : q ∈ K) (hx : x ∈ K) (hy : y ∈ K)
    (hx' : dist p x < c) (hy' : dist q y < c)
    (hj : JoinedIn (U ∩ ball p (a / 2)) p q)
    (h : JoinedIn (U ∩ ball x (3 * a / 4)) x y →
      JoinedIn (T ∩ ball x (3 * a / 4)) x y) :
    JoinedIn (T ∩ ball p a) p q := by
  have hc := dist_nonneg.trans_lt hx'
  have hq' := mem_ball.mp hj.target_mem.2
  have hl := join_near ht hp hx hx' (z := x) (a := 3 * a / 4) (by linarith)
  have hr := join_near ht hq hy hy' (z := x) (a := 3 * a / 4)
    (by linarith [dist_triangle q p x])
  have hs : T ∩ ball x (3 * a / 4) ⊆ U ∩ ball x (3 * a / 4) :=
    fun _ hv ↦ ⟨hu hv.1, hv.2⟩
  have hj' : JoinedIn (U ∩ ball x (3 * a / 4)) p q := by
    refine hj.mono fun z hz ↦ ⟨hz.1, mem_ball.mpr ?_⟩
    linarith [mem_ball.mp hz.2, dist_triangle z p x]
  have hxy := h (((hl.symm.mono hs).trans hj').trans (hr.mono hs))
  refine ((hl.trans hxy).trans hr.symm).mono fun z hz ↦ ⟨hz.1, mem_ball.mpr ?_⟩
  linarith [mem_ball.mp hz.2, dist_triangle_right z p x]

/-- Inside any open neighbourhood there is a smaller one whose closure
stays inside it and in which all sufficiently short detours persist.
Only the radius allowed for the detour is doubled. -/
theorem stable_open (hk : IsCompact K) (hc : IsConnected K) (hu : IsOpen U)
    (hsub : K ⊆ U) (ha : 0 < a) :
    ∃ W, IsOpen W ∧ IsPreconnected W ∧ K ⊆ W ∧ closure W ⊆ U ∧
      ∀ p ∈ K, ∀ q ∈ K, JoinedIn (U ∩ ball p (a / 2)) p q →
        JoinedIn (W ∩ ball p a) p q := by
  classical
  obtain ⟨c, hc', hca, H, hH, hHU, hHk, hHc⟩ := inner_continuum hk hc hu hsub ha
  have hs := (self_subset_thickening hc' K).trans hH
  obtain ⟨F, hf, hfin, hcov⟩ := hk.finite_cover_balls hc'
  obtain ⟨T, ht, ht', htk, htc, h⟩ := finite_paths hHk hHc hHU (3 * a / 4)
    (hfin.prod hfin).toFinset
  obtain ⟨ε, he, hε⟩ := htk.exists_thickening_subset_open hu ht'
  have hw := self_subset_thickening (half_pos he) T
  have hcl := (closure_thickening_subset_cthickening (ε / 2) T).trans
    ((cthickening_subset_thickening' he (half_lt_self he) T).trans hε)
  refine ⟨_, isOpen_thickening, preconnected_thickening htc (half_pos he),
    (hs.trans ht).trans hw, hcl, ?_⟩
  intro p hp q hq hj
  obtain ⟨x, hx, hx'⟩ := mem_iUnion₂.mp (hcov hp)
  obtain ⟨y, hy, hy'⟩ := mem_iUnion₂.mp (hcov hq)
  have hxy := h (x, y) ((hfin.prod hfin).mem_toFinset.mpr ⟨hx, hy⟩) (hs (hf hx))
  have hj' := transfer_detour (hH.trans ht) ht' hca hp hq (hf hx) (hf hy)
    (mem_ball.mp hx') (mem_ball.mp hy') hj hxy
  exact hj'.mono fun _ hz ↦ ⟨hw hz.1, hz.2⟩

end TopologyByExample.PlanarLipschitz
