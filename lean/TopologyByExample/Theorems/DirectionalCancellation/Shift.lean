/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DirectionalCancellation.Tube
public import TopologyByExample.Theorems.FixedPointSupportedSpace
public import TopologyByExample.Theorems.FixedPointDropBlend
import Mathlib.Tactic.Linarith
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Longitudinal shift along the invariant arc

The shift preserves each line parallel to the axis and moves the
entire central segment strictly to its left. Its transverse support
is narrower than the support of the radial expansion.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Metric Topology Filter

namespace TopologyByExample.FixedPointIndex.DirectionalCancellation

open ChartStrip
open scoped unitInterval

variable {R : ℝ}

/-- A shift backwards along the axis inside a narrow cylinder. -/
theorem backwards (E : Type) [NormedAddCommGroup E] [ProperSpace E] (hR : 0 < R) :
    ∃ H ∈ Isotopy.supportedIn (tube E R),
      (∀ p, (H.map 1 p).2 = p.2 ∧ (H.map 1 p).1 ≤ p.1 ∧
        ((H.map 1 p).1 < p.1 → ‖p.2‖ < R / 2)) ∧
      ∀ u ∈ Icc (0 : ℝ) 1, (H.map 1 (u, 0)).1 < 0 := by
  let θ (v : E) := max 0 (1 - ‖v‖ / (R / 2))
  have ht (v) : θ v ∈ Icc (0 : ℝ) 1 :=
    ⟨le_max_left _ _, max_le zero_le_one
      (sub_le_self _ (div_nonneg (norm_nonneg v) (half_pos hR).le))⟩
  have hs (v) (hv : 0 < θ v) : ‖v‖ < R / 2 := by
    have h := (lt_max_iff.mp hv).resolve_left (lt_irrefl _)
    exact (div_lt_one (half_pos hR)).mp (by linarith)
  obtain ⟨H, hH, hd, hf⟩ := drop_blend (A := fun _ : E ↦ 1) (M := 1) (θ := θ)
    continuous_const (fun _ ↦ ⟨zero_le_one, le_rfl⟩) (by unfold θ; fun_prop) ht hR
  have ho : H ∈ Isotopy.supportedIn (tube E R) := by
    intro t p hp
    by_contra hn
    obtain ⟨hv, hl, hr⟩ := hf t p hn
    exact hp ⟨⟨hl.le, hr.le⟩, mem_closedBall_zero_iff.mpr ((hs _ hv).le.trans (half_le_self hR.le))⟩
  refine ⟨H, ho, fun p ↦ ?_, fun u hu ↦ ?_⟩
  · obtain ⟨z, hz, he⟩ := hH p
    refine ⟨by rw [he], (congrArg Prod.fst he).trans_le hz, fun h ↦ ?_⟩
    exact hs _ (hf 1 p (fun h' ↦ h.ne (congrArg Prod.fst h'))).1
  have h₁ := hd 0 (by simp [θ])
  by_contra! h
  let b (s : ℝ) := (H.map 1 (s, 0)).1
  have hc : Continuous b :=
    ((H.map 1).continuous.comp (continuous_id.prodMk continuous_const)).fst
  have hr : H.map 1 (1 + R, 0) = (1 + R, 0) := by
    by_contra hh
    exact (lt_irrefl _) (hf 1 _ hh).2.2
  obtain ⟨v, hv, he⟩ := hH (u, 0)
  have hm : b u ∈ Icc (b 1) (b (1 + R)) := by
    refine ⟨le_trans h₁.le h, ?_⟩
    have hb : b u ≤ u := (congrArg Prod.fst he).trans_le hv
    exact (hb.trans (hu.2.trans (le_add_of_nonneg_right hR.le))).trans_eq
      (congrArg Prod.fst hr).symm
  obtain ⟨s, hs, he'⟩ := intermediate_value_Icc (le_add_of_nonneg_right hR.le) hc.continuousOn hm
  obtain ⟨w, -, hw⟩ := hH (s, 0)
  have heq : H.map 1 (s, 0) = H.map 1 (u, 0) :=
    Prod.ext he' ((congrArg Prod.snd hw).trans (congrArg Prod.snd he).symm)
  have hs' : s = u := congrArg Prod.fst ((H.map 1).injective heq)
  have hu' : u = 1 := le_antisymm hu.2 (hs.1.trans_eq hs')
  rw [hu'] at h
  exact h₁.not_ge h

end TopologyByExample.FixedPointIndex.DirectionalCancellation
