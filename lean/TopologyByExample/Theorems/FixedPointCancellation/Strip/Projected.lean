/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCancellation.Strip.Shelter
public import TopologyByExample.Theorems.FixedPointCancellation.Strip.Control
public import TopologyByExample.Theorems.FixedPointCancellation.Strip.Signed
import Mathlib.Tactic.Linarith

/-!
# Rigidity of projected coincidences near the horizontal edge

On the endpoint collars use the signs and contraction. On the open
middle interval the strict error bound is inconsistent with the full
magnitude of the correction, unless the input already lies on the line.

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
  {ν : ℝ → ℝ} {r R s : ℝ} {K : Space n ≃ₜ Space n}

/-- A vertical coincidence above the corrected point q forces q onto
the axis and the output below it beyond the two ends. -/
def Projected (f : X ≃ₜ X) (e : Space n → X) (p q : Space n) : Prop :=
  ∀ u, f (e p) = e (q.1, u, q.2.2) →
    q.2.1 = 0 ∧ q.2.2 = 0 ∧ (q.1 ∉ Icc (0 : ℝ) 1 → u < 0)

theorem EdgeLaw.projected {p : Space n} (h : EdgeLaw f e p)
    (he : IsOpenEmbedding e) (a : Adjusts ν r R K) : Projected f e p (K p) := by
  intro u hu
  obtain ⟨z, w, hg, hz, hw⟩ := h
  have eq := he.injective (hg.symm.trans hu)
  have hz₀ := a.opposing p (congrArg Prod.fst eq)
  have hew : w = (K p).2.2 := congrArg (fun q : Space n ↦ q.2.2) eq
  have hw₀ : p.2.2 = 0 := by
    rw [hew] at hw
    exact norm_le_zero_iff.mp (by linarith [a.gain p])
  have hu' : u = tent p.1 :=
    (congrArg (fun q : Space n ↦ q.2.1) eq).symm.trans (hz hz₀)
  have ha : K p = (p.1, 0, 0) := by
    have hp : p = (p.1, 0, 0) := Prod.ext rfl (Prod.ext hz₀ hw₀)
    exact (congrArg K hp).trans (a.axis _)
  rw [ha, hu']
  exact ⟨rfl, rfl, tent_neg⟩

theorem Controls.projected (hc : Controls f e ν) (a : Adjusts ν r R K)
    (hr : 0 < r) (hs : s ∈ Ioo r (1 - r)) :
    ∀ᶠ p in 𝓝 (s, 0, 0), Projected f e p (K p) := by
  have hi : s ∈ Ioo (0 : ℝ) 1 := ⟨hr.trans hs.1, by linarith [hs.2]⟩
  filter_upwards [a.full s hs, hc s hi, (isOpen_Ioo.preimage continuous_fst).mem_nhds hi]
    with p hp he hi'
  intro u hu
  have h₀ : p.2 = 0 := by
    by_contra hn
    exact hp.not_gt (he hn ((K p).1, u, (K p).2.2) hu)
  have ha : K p = (p.1, 0, 0) :=
    (congrArg K (show p = (p.1, 0, 0) from Prod.ext rfl h₀)).trans (a.axis _)
  rw [ha]
  exact ⟨rfl, rfl, fun hn ↦ (hn (Ioo_subset_Icc_self hi')).elim⟩

theorem Shelter.projected (a : Shelter f e F r R)
    (he : IsOpenEmbedding e) (hc : Controls f e ν) (hk : Adjusts ν r R K)
    (hs : s ∈ Icc (0 : ℝ) 1) :
    ∀ᶠ p in 𝓝 (s, 0, 0), Projected f e p (K p) := by
  by_cases hi : s ∈ Ioo r (1 - r)
  · exact hc.projected hk a.pos hi
  have hcol : s ∈ collars r := by
    rw [mem_collars hs]
    exact or_iff_not_imp_left.mpr fun h' ↦
      le_of_not_gt fun h'' ↦ hi ⟨lt_of_not_ge h', h''⟩
  exact (a.edge s hcol).mono fun _ hp ↦ hp.projected he hk

end TopologyByExample.FixedPointIndex.Cancellation
