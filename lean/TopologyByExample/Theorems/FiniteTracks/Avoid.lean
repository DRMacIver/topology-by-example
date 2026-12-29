/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FiniteTracks.Square
import TopologyByExample.Theorems.FixedPointChart
import Mathlib.Topology.MetricSpace.Thickening
import Mathlib.Topology.UrysohnsLemma
import Mathlib.Tactic.Abel

/-!
# Avoiding a moving point at equal square parameters

Keep a closed part of the square fixed where the comparison already
succeeds. On the rest of the square compare chart coordinates against an
extension of the inverse coordinates. A possible coincidence necessarily
lies where the extension is a genuine inverse.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Metric Topology Filter
open scoped unitInterval

namespace TopologyByExample.FixedPointIndex.Tracks

local notation "V" => Fin 3 → ℝ
local notation "D" => I × I

variable {X : Type} [MetricSpace X] {e : V → X} {F : C(D, V)} {H : C(D, X)}
    {C : Set (D)}

theorem safe_near (he : IsOpenEmbedding e) (hC : IsCompact C)
    (h : ∀ p ∈ C, e (F p) ≠ H p) :
    ∀ᶠ v in 𝓝 (0 : V), ∀ p ∈ C, e (F p + v) ≠ H p := by
  apply hC.eventually_forall_of_forall_eventually
  intro p hp
  have ho : IsOpen {q : V × D | e (F q.2 + q.1) ≠ H q.2} := isOpen_ne_fun
    (he.continuous.comp ((F.continuous.comp continuous_snd).add continuous_fst))
    (H.continuous.comp continuous_snd)
  apply ho.mem_nhds
  simpa only [mem_ofPred_eq, add_zero] using h p hp

/-- Avoid a prescribed comparison square without changing the coordinates on
a closed subset where the original square already avoids it. -/
theorem avoid_one (he : IsOpenEmbedding e) (hC : IsClosed C)
    (h : ∀ p ∈ C, e (F p) ≠ H p) {ε : ℝ} (hε : 0 < ε) :
    ∃ G : C(D, V), EqOn G F C ∧ (∀ p, dist (G p) (F p) < ε) ∧ ∀ p, e (G p) ≠ H p := by
  have ho : IsOpen {p : D | e (F p) ≠ H p} :=
    isOpen_ne_fun (he.continuous.comp F.continuous) H.continuous
  obtain ⟨U, hu, hc, hs⟩ := hC.isCompact.exists_isOpen_closure_subset
    (ho.mem_nhdsSet.mpr (fun _ hp ↦ h _ hp))
  obtain ⟨δ, hδ, hd⟩ := Metric.mem_nhds_iff.mp
    (safe_near (F := F) (H := H) he isClosed_closure.isCompact (fun _ hp ↦ hs hp))
  obtain ⟨φ, h₀, h₁, hφ⟩ := exists_continuous_zero_one_of_isClosed hC hu.isClosed_compl
    (disjoint_compl_right.mono_left hc)
  obtain ⟨w, hw⟩ := inverse_on_compact he ((isCompact_range F.continuous).cthickening (r := 1))
  let d := F - w.comp H
  obtain ⟨b, hb, ht⟩ := square_nonzero d (lt_min hε (lt_min hδ one_pos))
  let g (p : D) := φ p • (b p - d p)
  have hg : Continuous g := φ.continuous.smul (b.continuous.sub d.continuous)
  have hn (p : D) : ‖g p‖ < min ε (min δ 1) := by
    unfold g
    rw [norm_smul, Real.norm_of_nonneg (hφ p).1]
    apply lt_of_le_of_lt (mul_le_of_le_one_left (norm_nonneg _) (hφ p).2)
    rw [← dist_eq_norm]
    exact ht p
  let G : C(D, V) := ⟨fun p ↦ F p + g p, F.continuous.add hg⟩
  have hdist (p : D) : dist (G p) (F p) = ‖g p‖ := by
    change dist (F p + g p) (F p) = _
    rw [dist_eq_norm, add_sub_cancel_left]
  refine ⟨G, fun p hp ↦ ?_, fun p ↦ (hdist p).trans_lt (lt_min_iff.mp (hn p)).1,
    fun p hp ↦ ?_⟩
  · have hz : φ p = 0 := h₀ hp
    change F p + φ p • (b p - d p) = F p
    rw [hz, zero_smul, add_zero]
  obtain ⟨ha, hm⟩ := lt_min_iff.mp (lt_min_iff.mp (hn p)).2
  by_cases hu' : p ∈ U
  · exact hd (mem_ball_zero_iff.mpr ha) p (subset_closure hu') hp
  have hw' : w (H p) = G p := hp ▸ hw (G p)
    (mem_cthickening_of_dist_le _ _ _ _ (mem_range_self p) ((hdist p).trans_le hm.le))
  have ho' : φ p = 1 := h₁ hu'
  apply hb p
  change w (H p) = F p + φ p • (b p - (F p - w (H p))) at hw'
  rw [ho', one_smul] at hw'
  calc
    b p = F p + (b p - (F p - w (H p))) - w (H p) := by abel
    _ = 0 := sub_eq_zero.mpr hw'.symm

end TopologyByExample.FixedPointIndex.Tracks
