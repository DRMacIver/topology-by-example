/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AnnularExtension.Parametric.Simultaneous
import TopologyByExample.Theorems.AnnularExtension.Compression
import TopologyByExample.Crosswalk.AssertDecl
import Mathlib.Tactic.Linarith

/-!
# Parametric filling of arbitrary separated holes

First shrink all holes to a common scale, preserving the prescribed
exterior and a neighbourhood of it. The compact family then extends
simultaneously over every hole.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Metric

namespace TopologyByExample.FixedPointIndex

open CollarFill

variable {T : Type*} [TopologicalSpace T] [T2Space T] [CompactSpace T]
    {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V] [ProperSpace V]

/-- Continuously fill separated holes in a compact family of small exterior
embeddings. The displacement bound on the output is prescribed in advance. -/
theorem fill_holes_family (C : Set V) {a b : ℝ} (ha : 0 < a) (hab : a < b)
    (hC : C.Pairwise fun c d ↦ 2 * b ≤ dist c d) {ε : ℝ} (hε : 0 < ε) :
    ∃ δ : ℝ, 0 < δ ∧ ∀ h : T → OpenPartialHomeomorph V V,
      (∀ t x, (∀ c ∈ C, a < dist x c) → x ∈ (h t).source ∧ dist (h t x) x < δ) →
      Varies h {x | ∀ c ∈ C, a < dist x c} →
      ∃ H : T → V ≃ₜ V, (Continuous fun p : T × V ↦ H p.1 p.2) ∧
        (∀ t c, c ∈ C → H t c = c) ∧
        (∀ t x, (∀ c ∈ C, b ≤ dist x c) → H t x = h t x) ∧
        ∀ t x, dist (H t x) x < ε := by
  let R := (a + b) / 2
  let r := min b ε / 20
  have ha' : a < R := by dsimp [R]; linarith
  have hR : R < b := by dsimp [R]; linarith
  have hr : 0 < r := div_pos (lt_min (ha.trans hab) hε) (by norm_num)
  have hb : 10 * r < b := by dsimp [r]; linarith [min_le_left b ε]
  have he : 15 * r < ε := by dsimp [r]; linarith [min_le_right b ε]
  have hr' : r < R := by dsimp [R]; linarith
  obtain ⟨P, hu, _, _, hfix, hm⟩ := compress C ha ha' hr hr' hR hC
  obtain ⟨η, hη, hd⟩ := Metric.uniformContinuous_iff.mp hu (r / 40) (by linarith)
  refine ⟨min η (b - R), lt_min hη (sub_pos.mpr hR), ?_⟩
  intro h hh hv
  have hs : MapsTo P.symm {x | ∀ c ∈ C, r < dist x c} {x | ∀ c ∈ C, a < dist x c} := by
    intro x hx c hc
    by_contra! hn
    have ht := hm c hc (mem_closedBall.mpr hn)
    rw [P.apply_symm_apply] at ht
    exact (hx c hc).not_ge (mem_closedBall.mp ht)
  have hf (t : T) (x : V) (hx : ∀ c ∈ C, r < dist x c) :
      x ∈ (transfer P.symm h t).source ∧ dist (transfer P.symm h t x) x < r / 40 := by
    obtain ⟨hx', hs'⟩ := hh t _ (hs hx)
    have hh' := hd (lt_min_iff.mp hs').1
    rw [P.apply_symm_apply] at hh'
    exact ⟨hx', hh'⟩
  have hC' : C.Pairwise fun c d ↦ 20 * r ≤ dist c d :=
    fun _ hc _ hd hne ↦ le_trans (by linarith) (hC hc hd hne)
  obtain ⟨H, hc, hz, hg, hbound⟩ := fill_many hr hC' hf (hv.transfer P.symm hs)
  refine ⟨H, hc, hz, ?_, fun t x ↦ (hbound t x).trans he⟩
  intro t x hx
  have h₁ : P.symm x = x := P.symm_apply_eq.mpr (hfix x (fun c hc ↦ hR.le.trans (hx c hc))).symm
  have h₂ : dist (h t x) x < b - R :=
    (lt_min_iff.mp (hh t x (fun c hc ↦ hab.trans_le (hx c hc))).2).2
  have h₃ : P (h t x) = h t x := hfix _ (fun c hc ↦ by
    linarith [hx c hc, dist_triangle_left x c (h t x)])
  rw [hg t x (fun c hc ↦ by linarith [hx c hc]), transfer_apply, h₁,
    Homeomorph.symm_symm, h₃]

assert_standard_axioms fill_holes_family

end TopologyByExample.FixedPointIndex
