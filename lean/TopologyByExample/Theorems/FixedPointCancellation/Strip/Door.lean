/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCancellation.Strip.Room
public import Mathlib.Analysis.Normed.Module.Convex
import Mathlib.Tactic.Linarith

/-!
# Convex neighbourhoods at the two box faces

Near each exit from a protected box the patch agrees with an open
slab. This local convexity is enough for exact ambient matching.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Metric Topology Filter
open scoped unitInterval

namespace TopologyByExample.FixedPointIndex.Cancellation

open ChartStrip

variable {n : ℕ} {X : Type} [MetricSpace X]
  {e : Space n → X} {f g : X ≃ₜ X} {F : Set (Space n)}

variable {r d : ℝ}

/-- The region where both box tests reduce to first-coordinate tests. -/
def slabRegion (F : Set (Space n)) (r : ℝ) : Set (Space n) :=
  (axisSegment n ∪ F)ᶜ ∩ Prod.fst ⁻¹' Ioo (0 : ℝ) 1 ∩ Prod.snd ⁻¹' ball 0 r

theorem open_slabRegion (hF : F.Finite) (r : ℝ) : IsOpen (slabRegion F r) :=
  (((axisSegment_compact n).isClosed.union hF.isClosed).isOpen_compl.inter
    (isOpen_Ioo.preimage continuous_fst)).inter (isOpen_ball.preimage continuous_snd)

theorem allowed_on_slab {p : Space n} (hp : p ∈ slabRegion F r) :
    p ∈ boxPatch F r ↔ p.1 ∈ Ioo r (1 - r) := by
  have hs : p.1 ∈ Ioo (0 : ℝ) 1 := hp.1.2
  have he : ¬r < dist p.2 (0, 0) := not_lt.mpr (mem_ball.mp hp.2).le
  rw [mem_boxPatch, and_iff_right (fun h ↦ hp.1.1 (.inl h)),
    and_iff_right (fun h ↦ hp.1.1 (.inr h))]
  have hmax (t : ℝ) : r < dist p (t, 0, 0) ↔ r < dist p.1 t := by
    rw [Prod.dist_eq, lt_max_iff, or_iff_left he]
  rw [hmax, hmax, Real.dist_eq, Real.dist_eq, sub_zero,
    abs_of_pos hs.1, abs_of_neg (sub_neg.mpr hs.2), neg_sub, mem_Ioo]
  constructor <;> intro h <;> exact ⟨h.1, by linarith [h.2]⟩

theorem Room.exit (a : Room f e F r d) (h : Ready f e F) {s : ℝ}
    (hs : s = r ∨ s = 1 - r) : (s, tent s, 0) ∈ slabRegion F r := by
  have hr := a.pos
  have hr' := a.lt.trans a.small
  have hi : s ∈ Ioo (0 : ℝ) 1 := by
    rcases hs with rfl | rfl <;> constructor <;> linarith
  have hc := h.top_clear hi
  refine ⟨⟨fun h' ↦ h'.elim hc.1 hc.2, hi⟩, ?_⟩
  have h₀ : tent s < r := by
    rcases hs with h' | h'
    · exact (min_le_left _ _).trans_lt (by linarith)
    exact (min_le_right _ _).trans_lt (by linarith)
  change (tent s, (0 : Fin n → ℝ)) ∈ ball 0 r
  rw [mem_ball, Prod.dist_eq, max_lt_iff]
  exact ⟨by
    change dist (tent s) 0 < r
    rwa [Real.dist_eq, sub_zero, abs_of_nonneg (tent_nonneg (Ioo_subset_Icc_self hi))],
    (dist_self _).trans_lt hr⟩

theorem convex_departure {p : Space n} (hF : F.Finite) (hp : p ∈ slabRegion F r) :
    ∃ T, IsOpen T ∧ p ∈ T ∧ Convex ℝ (T ∩ boxPatch F r) := by
  obtain ⟨δ, hδ, hs⟩ := Metric.isOpen_iff.mp (open_slabRegion hF r) p hp
  refine ⟨ball p δ, isOpen_ball, mem_ball_self hδ, ?_⟩
  let L := LinearMap.fst ℝ ℝ (ℝ × (Fin n → ℝ))
  have he : ball p δ ∩ boxPatch F r = ball p δ ∩ L ⁻¹' Ioo r (1 - r) := by
    ext x
    exact and_congr_right fun h ↦ allowed_on_slab (hs h)
  rw [he]
  exact (convex_ball _ _).inter ((convex_Ioo _ _).linear_preimage L)

end TopologyByExample.FixedPointIndex.Cancellation
