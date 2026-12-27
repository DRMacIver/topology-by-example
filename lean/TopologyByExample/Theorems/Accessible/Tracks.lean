/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Accessible.Parameter

/-!
# Ordered continuous tracks

The matching produces two horizontal tracks with a common time
coordinate and independent strictly increasing parametrizations.
The left track never lies to the right of the right track.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.Accessible

/-- One side of the matching. -/
structure Track where
  /-- Time as a function of distance along the domain. -/
  rate : ℝ → ℝ
  /-- Horizontal position as a function of time. -/
  pos : ℝ → ℝ
  /-- Continuous change of parameter. -/
  rate_cont : Continuous rate
  /-- Continuous horizontal position. -/
  pos_cont : Continuous pos
  /-- Successive vertices occur at strictly increasing times. -/
  strict : StrictMono rate
  /-- Initial time. -/
  rate_zero : rate 0 = 0
  /-- Initial position. -/
  pos_zero : pos 0 = 0

/-- The tracking estimate on a four-step neighborhood of every vertex. -/
def Tracks (A : ℕ → ℝ) (m : ℕ) (δ : ℝ) (T : Track) : Prop :=
  ∀ i ≤ m, ∀ x : ℝ, 0 ≤ x → (i : ℝ) ≤ x + 4 → x ≤ (i : ℝ) + 4 →
    |T.pos (T.rate x) - A i| ≤ 10 * δ

theorem Track.rate_nonneg (T : Track) {x : ℝ} (hx : 0 ≤ x) : 0 ≤ T.rate x :=
  T.rate_zero ▸ T.strict.monotone hx

private theorem track_exists {m n : ℕ} {p : ℕ → ℕ} {A f : ℕ → ℝ} {δ : ℝ}
    (hp : Clock p (m + 5 + 1)) (hn : time p (m + 5 + 1) (m + 5 + 1) ≤ n)
    (hf : ∀ k, p k ≤ m + 5 → f k = A (p k))
    (hδ : 0 < δ) (ha : A 0 = 0) (hs : ∀ i, |A (i + 1) - A i| ≤ 2 * δ) :
    ∃ T, Tracks A m δ T ∧ T.pos = polygon n f := by
  have h₀ : polygon n f 0 = 0 := by
    rw [polygon_start _ _ le_rfl, hf 0 (by rw [hp.zero]; omega), hp.zero, ha]
  exact ⟨⟨_, _, elapsed_continuous _ _, polygon_continuous _ _, hp.elapsed_strict,
    hp.elapsed_zero, h₀⟩, fun i hi _ hx hl hr ↦
      hp.track hn hf hδ hs (by omega : i + 5 ≤ m + 5) hx hl hr, rfl⟩

/-- Continuous tracks shadowing two ordered sequences. -/
theorem ordered_tracks {A B : ℕ → ℝ} {δ : ℝ} (hδ : 0 < δ) (ho : Ordered A B)
    (ha : A 0 = 0) (hb : B 0 = 0) (hs : ∀ i, |A (i + 1) - A i| ≤ 2 * δ)
    (ht : ∀ i, |B (i + 1) - B i| ≤ 2 * δ) (m : ℕ) :
    ∃ L R, Tracks A m δ L ∧ Tracks B m δ R ∧ ∀ t, L.pos t ≤ R.pos t := by
  obtain ⟨p, q, hp, hq, hv⟩ := matching ho (ha.trans hb.symm).le (m + 5)
  let f (k : ℕ) := if p k ≤ m + 5 then A (p k) else B (q k)
  let g (k : ℕ) := if q k ≤ m + 5 then B (q k) else f k
  have hle (k : ℕ) : f k ≤ g k := by
    unfold g
    split
    · rename_i hqk
      unfold f
      split
      · exact hv _ ‹_› hqk
      exact le_rfl
    exact le_rfl
  let n := max (time p (m + 5 + 1) (m + 5 + 1)) (time q (m + 5 + 1) (m + 5 + 1))
  obtain ⟨L, hl, hl'⟩ := track_exists (n := n) (f := f) hp (le_max_left _ _)
    (fun k hk ↦ ite_eq_left hk) hδ ha hs
  obtain ⟨R, hr, hr'⟩ := track_exists (n := n) (f := g) hq (le_max_right _ _)
    (fun k hk ↦ ite_eq_left hk) hδ hb ht
  exact ⟨L, R, hl, hr, fun t ↦ by rw [hl', hr']; exact polygon_le _ hle _⟩

end TopologyByExample.Accessible
