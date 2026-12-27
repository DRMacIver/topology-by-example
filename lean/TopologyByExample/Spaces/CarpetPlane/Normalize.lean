/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CarpetPlane.Localize
public import TopologyByExample.Spaces.CarpetPlane.Push
public import TopologyByExample.Spaces.CarpetPlane.Contraction

/-!
# Matching a prescribed open square at an elementary germ

Move the centre to the chosen point, straighten the resulting germ, and contract the
original square into that germ. The entire adjustment has support in an arbitrarily
small enlargement of the original square.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.CarpetPlane

open Metric

variable {f : P → P} {c x : P} {r d : ℝ}

/-- Normalize the image of a square to an arbitrarily small square centred at
the image of the chosen point. -/
theorem SimpleAt.normalize (hf : SimpleAt f x) (hx : x ∈ ball c r) (hd : 0 < d) :
    ∃ η > 0, ∀ b : ℝ, 0 < b → b < η →
      ∃ g : P ≃ₜ P, Regular g ∧ Supported (ball c (r + d)) g ∧
        (f ∘ g) '' ball c r = ball (f x) b := by
  have hr := dist_nonneg.trans_lt (mem_ball.mp hx)
  obtain ⟨l, hl, hls, he⟩ := move (mem_ball_self hr) hx
  have h : SimpleAt (f ∘ l) c := by
    rw [← he] at hf
    exact hf.comp ⟨l, hl, EventuallyEq.rfl⟩
  obtain ⟨k, e, hk, hks, hxk, hi, hke⟩ := h.straighten (ball_mem_nhds _ hr)
  have he' : e c = f x := by
    rw [← hke.eq_of_nhds, comp_apply, comp_apply, hxk, he]
  obtain ⟨η, hη, hv⟩ := Metric.mem_nhds_iff.mp hke
  refine ⟨min r η, lt_min hr hη, ?_⟩
  intro b hb hb'
  obtain ⟨m, hm, hms, hem, _⟩ := contract c hb (lt_min_iff.mp hb').1
    (lt_min hd (half_pos hr)) ((min_le_right _ _).trans_lt (half_lt_self hr)) zero_lt_one
  have hms' : Supported (ball c (r + d)) m :=
    hms.mono (ball_subset_ball (add_le_add_right (min_le_left _ _) _))
  have hkl := (hks.trans hls).mono (ball_subset_ball (le_add_of_nonneg_right hd.le))
  refine ⟨m.trans (k.trans l), hm.trans (hk.trans hl).regular, hms'.trans hkl, ?_⟩
  have heq : EqOn ((f ∘ l) ∘ k) e (ball c b) :=
    fun _ hz ↦ hv (ball_subset_ball (lt_min_iff.mp hb').2.le hz)
  change (((f ∘ l) ∘ k) ∘ m) '' ball c r = _
  rw [image_comp, hem, heq.image_eq, ← he']
  ext z
  obtain ⟨z, rfl⟩ := e.surjective z
  rw [e.injective.mem_set_image, mem_ball, mem_ball, hi.dist_eq]

end TopologyByExample.CarpetPlane
