/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DirectionalCancellation.Expansion
public import TopologyByExample.Theorems.DirectionalCancellation.Shift
import Mathlib.Tactic.Linarith
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Comparing a shifted map to a radial expansion

On the axis the shift puts the image strictly behind the input.
Away from the axis a coincidence would require the shift to be
active. There the transverse image radius would be too small.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Metric Topology Filter

namespace TopologyByExample.FixedPointIndex.DirectionalCancellation

open Cancellation

variable {E X : Type} [NormedAddCommGroup E] {e : ℝ × E → X} {f : X → X}
  {R : ℝ} {ν : ℝ → ℝ} {p : ℝ × E}

/-- Inside the thin tube the only possible fixed points are the two tips. -/
theorem Control.fixed (hc : Control f e ν p) (h : Forward f e) [MetricSpace X]
    (he : IsOpenEmbedding e) (hf : f (e p) = e p) :
    p = (0, 0) ∨ p = (1, 0) := by
  rcases hc with hc | hc
  · obtain ⟨hv, ha⟩ := hc p hf
    have h₀ : p.2 = 0 := by_contradiction fun hh ↦ (lt_irrefl _) (hv hh)
    have hi : p.1 ∈ Icc (0 : ℝ) 1 := by_contradiction fun hh ↦ (lt_irrefl _) (ha h₀ hh)
    rcases hi.1.eq_or_lt with hs | hs
    · exact Or.inl (Prod.ext hs.symm h₀)
    rcases hi.2.eq_or_lt with ht | ht
    · exact Or.inr (Prod.ext ht h₀)
    obtain ⟨u, -, hu, hu'⟩ := h.axis p.1 hi
    have heq : e p = e (u, 0) := by rw [← hu, ← h₀, ← Prod.eta p, hf]
    exact ((hu' ⟨hs, ht⟩).ne (congrArg Prod.fst (he.injective heq))).elim
  exact (lt_irrefl _ (hc.2 p hf).1).elim

private theorem axis_compare [MetricSpace X] (he : IsOpenEmbedding e)
    (h : Forward f e) (hc : Control f e ν p) (hp : p.2 = 0) {q}
    (hq : f (e p) = e q) {H : Isotopy (ℝ × E)}
    (hb : (H.map 1 q).1 ≤ q.1)
    (hd : ∀ u ∈ Icc (0 : ℝ) 1, (H.map 1 (u, 0)).1 < 0) :
    (H.map 1 q).1 < p.1 := by
  by_cases hi : p.1 ∈ Icc (0 : ℝ) 1
  · obtain ⟨u, hu, hfu, -⟩ := h.axis _ hi
    have heq : q = (u, 0) := he.injective (hq.symm.trans (by simpa [← hp] using hfu))
    rw [heq]
    exact (hd _ hu).trans_le hi.1
  exact hb.trans_lt (((hc.resolve_right fun hh ↦ hi hh.1) q hq).2 hp hi)

/-- The return after the shift cannot equal the radially expanded point. -/
theorem Control.compare [MetricSpace X] (hc : Control f e ν p)
    (he : IsOpenEmbedding e) (h : Forward f e) {q} (hq : f (e p) = e q)
    {A H : Isotopy (ℝ × E)}
    (ha : (A.map 1 p).1 = p.1 ∧ ‖(A.map 1 p).2‖ = radius ν (cap R p.1) ‖p.2‖)
    (hb : (H.map 1 q).2 = q.2 ∧ (H.map 1 q).1 ≤ q.1 ∧
      ((H.map 1 q).1 < q.1 → ‖q.2‖ < R / 2))
    (hd : ∀ u ∈ Icc (0 : ℝ) 1, (H.map 1 (u, 0)).1 < 0) :
    H.map 1 q ≠ A.map 1 p := by
  intro hh
  have h₁ : (H.map 1 q).1 = p.1 := (congrArg Prod.fst hh).trans ha.1
  by_cases hp : p.2 = 0
  · exact (axis_compare he h hc hp hq hb.2.1 hd).ne h₁
  have h₂ : ‖q.2‖ = radius ν (cap R p.1) ‖p.2‖ := by rw [← hb.1, hh, ha.2]
  rcases hc with hl | ⟨hi, hg⟩
  · exact ((hl q hq).1 hp).not_ge ((radius_le _ _ _).trans_eq h₂.symm)
  obtain ⟨hu, hw⟩ := hg q hq
  have hlt := hb.2.2 (h₁.trans_lt hu)
  have hlt' : ‖q.2‖ < (‖p.2‖ + R) / 2 := by linarith [norm_nonneg p.2]
  rw [cap_eq hi] at h₂
  exact (lt_max_of_lt_right (lt_min (hw hp) hlt')).ne h₂

end TopologyByExample.FixedPointIndex.DirectionalCancellation
