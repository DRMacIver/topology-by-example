/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointSweep.Late
public import TopologyByExample.Theorems.FixedPointSweep.Persistence
import Mathlib.Tactic.Linarith

/-!
# Affine neighbourhoods of actual comparisons

Encode a coincidence by the two grid incidence pairs and their
common time. The open condition obtained at zero width then
gives a neighbourhood on which the original map is affine.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.FixedPointIndex.Sweep

variable {m : ℕ} {δ : ℝ} {P Q : Tiling m} {R S : Route m δ}
  {A B C D : Panel m} {x y : V m} {z w : E m}
variable {H : E m → E m} {a : ℝ} {t : Weight}

/-- The persistence condition at a chosen width. -/
def Ready (P Q : Tiling m) (R : Route m δ) (H : E m → E m) (t : Weight) : Prop :=
  ∀ p ∈ P.incidence ×ˢ Q.incidence ×ˢ Icc (0 : ℝ) 1, Good H R t.val p

theorem choose_width {F : Cuts} (ha : 0 < a) (hc : Continuous H)
    (h : P.grid.Prepared (F.tiling m).grid H)
    (hp : Positioned R P (F.tiling m)) (hv : Avoid R P (middle P (F.tiling m) H)) :
    ∃ t : Weight, t.val ≤ a ∧ Ready P (F.tiling m) R H t := by
  have he := (good_near hc h hp hv).and
    ((gt_mem_nhds ha : ∀ᶠ s in 𝓝 (0 : ℝ), s < a).and (gt_mem_nhds zero_lt_one))
  obtain ⟨s, ⟨hd, hs, ht⟩, hu⟩ := ((he.filter_mono nhdsWithin_le_nhds).and
    (self_mem_nhdsWithin : ∀ᶠ s : ℝ in 𝓝[>] 0, 0 < s)).exists
  exact ⟨⟨s, hu, ht⟩, hs.le, hd⟩

theorem Tiling.extend_pair (P : Tiling m) (t : Weight) (hx : ‖x‖ < 1 / 100) :
    ∃ p ∈ P.incidence, x = mix (1 - t.val) p.1 p.2 ∧ P.extend t x = mix t.val p.1 p.2 := by
  have h : x ∈ cube m := hx.le.trans (by norm_num)
  obtain ⟨y, v, hi, he, hf⟩ := P.compress_pair t ⟨x, h⟩
  exact ⟨_, hi, he, (P.extend_cube t h).trans hf⟩

theorem Route.Launch.match_affine (J : R.Launch) (hr : Ready P Q R H t)
    (hz : z ∈ tiny m) (hw : w ∈ tiny m) (hp : phase t z.2 ∈ Ioo (0 : ℝ) 1)
    (he : H z = w) (hf : J.motion P Q t z = w) : AffineAt H z := by
  obtain ⟨p, h₁, ep, fp⟩ := P.extend_pair t hz.1
  obtain ⟨q, h₂, eq, fq⟩ := Q.extend_pair t hw.1
  have ht := level_eq t hz.2 hp.2.le
  have hu : w.2 = z.2 := (congrArg Prod.snd hf).symm
  have e₁ : primal t.val p (phase t z.2) = z := Prod.ext ep.symm ht.symm
  have e₂ : primal t.val q (phase t z.2) = w := Prod.ext eq.symm (hu.trans ht).symm
  have es := J.match_eq hp.1.le hf
  rw [fp, fq] at es
  have h := hr (p, q, phase t z.2) ⟨h₁, h₂, hp.1.le, hp.2.le⟩
  have hg := h ((congrArg H e₁).trans (he.trans e₂.symm)) es
  exact (congrArg (AffineAt H) e₁).mp hg

end TopologyByExample.FixedPointIndex.Sweep
