/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PathAmenability.PathComparison
import TopologyByExample.Theorems.PathAmenability.Average
import TopologyByExample.Theorems.PathAmenability.Sampling
import TopologyByExample.Theorems.PathAmenability.WalkLaw
import TopologyByExample.Theorems.PathAmenability.Limits

/-!
# Approximate invariance for a fixed spatial tolerance

The law of the walk depends on the spatial tolerance but not on the requested
translation or observable. For each such test the interpolated averages become
approximately invariant as the time mesh goes to zero.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Filter Set Topology unitInterval
open scoped NNReal

namespace TopologyByExample.PathAmenability

variable {K : Type} [Group K] [MetricSpace K] [IsTopologicalGroup K]
  [IsIsometricSMul K K] [IsIsometricSMul Kᵐᵒᵖ K]

open MeasureTheory

variable [CompactSpace K]

/-- For each spatial tolerance a single sequence of averages suffices to test every
translate. The bound on the error only involves the oscillation of the unshifted
test function at this scale. -/
theorem SmallArcs.fixed_scale (ha : SmallArcs K) {d : ℝ} (hd : 0 < d) :
    ∃ A : ℕ → Average C(I, K), ∀ (g : C(I, K)) (f h : Test C(I, K)),
      (∀ x, h.val x = f.val (g * x)) → ∀ ε : ℝ, 0 < ε →
      (∀ p q, dist p q ≤ 6 * d → |f.val p - f.val q| ≤ ε) →
      ∀ᶠ n in atTop, |(A n).app h - (A n).app f| < 2 * ε := by
  let _ : MeasurableSpace K := borel K
  have : BorelSpace K := ⟨rfl⟩
  obtain ⟨r₀, h0, h₀⟩ := ha _ hd
  let r := min d (r₀ / 4)
  have hr : 0 < r := lt_min hd (by positivity)
  have hr' : r ≤ d := min_le_left _ _
  have ha' : Arcs K d (4 * r) := by
    have h : r ≤ r₀ / 4 := min_le_right _ _
    exact fun x y hxy ↦ h₀ x y (hxy.trans_le (by linarith))
  obtain ⟨μ, hp, ho, hl, hright⟩ := exists_haar K
  obtain ⟨u⟩ := exists_steps μ hr
  choose s hs hsel using select hr hr' ha'
  refine ⟨fun n ↦ (u.law n).average (s n) (hs n), ?_⟩
  intro g f h hgf ε hε hf
  obtain ⟨a, ⟨L, haL⟩, hag⟩ := ha.approx g hd
  obtain ⟨M, hb⟩ := f.property.2
  have hb' (x) : |f.val x| ≤ max M 1 := (hb x).trans (le_max_left _ _)
  have hM : (0 : ℝ) < max M 1 := lt_of_lt_of_le one_pos (le_max_right _ _)
  obtain ⟨t, ht, hmesh⟩ := eventual_error u.C L hM hr hε
  filter_upwards [hmesh] with n hn
  obtain ⟨hn, hL, he⟩ := hn
  let b (i : ℕ) := a (grid n i)
  have hu := u.change_bound b (by positivity : 0 ≤ (L : ℝ) / n) (slow haL n)
  refine ((u.law n).compare (s n) (hs n) (continuous_shift b n) (StepLaw.preserve μ b n)
    f h hM.le ht hb' (fun x ↦ by rw [hgf]; exact hb' _) (d := ε) ?_ hu).trans_lt ?_
  · intro w hw
    rw [hgf]
    exact hf _ _ (path_comparison hn hr hr' (s n) (hsel n) g a haL hL hag w (u.short w hw))
  · rw [two_mul ε]
    exact add_lt_add_right he _

end TopologyByExample.PathAmenability
