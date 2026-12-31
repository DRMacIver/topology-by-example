/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LocalIsolation.Scale
public import TopologyByExample.Theorems.LocalIsolation.Patch
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Isolating in a cube centred on an axis

Choose the core after taking the maximum distance of a fixed point
from the centre. An open cube meeting the fixed set has a fixed germ
to use for extension. Translate and scale to put that core in standard
position.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology Metric Filter

namespace TopologyByExample.FixedPointIndex.Sweep.LocalIsolation
variable {m : ℕ} {X : Type} [MetricSpace X] {e : E m → X}
  {h : X ≃ₜ X} {r : ℝ} {c : E m}

private theorem inner_radius (he : IsOpenEmbedding e)
    (hn : ∃ x ∈ ball c r, h (e x) = e x)
    (hf : ∀ x ∈ closedBall c r, h (e x) = e x → x ∈ ball c r) :
    ∃ s ∈ Ioo (0 : ℝ) r, ∀ x ∈ closedBall c r, h (e x) = e x → dist x c < s := by
  let F := closedBall c r ∩ {x | h (e x) = e x}
  have hk : IsCompact F := (isCompact_closedBall _ _).inter_right
    (isClosed_eq (h.continuous.comp he.continuous) he.continuous)
  obtain ⟨o, ho, heq⟩ := hn
  obtain ⟨x, hx, hmax⟩ := hk.exists_isMaxOn
    ⟨o, ball_subset_closedBall ho, heq⟩ (continuous_id.dist continuous_const).continuousOn
  obtain ⟨s, hs, hs'⟩ := exists_between (mem_ball.mp (hf x hx.1 hx.2))
  exact ⟨s, ⟨dist_nonneg.trans_lt hs, hs'⟩, fun y hy hy' ↦
    (hmax (show y ∈ F from ⟨hy, hy'⟩)).trans_lt hs⟩

theorem at_center [NeZero m] (hw : Available m) (he : IsOpenEmbedding e)
    (hc : c.1 = 0) (hn : ∃ x ∈ ball c r, h (e x) = e x)
    (hl : ∀ x, h x = x → CanLocalize h x)
    (hs : ∀ x ∈ closedBall c r, h (e x) ∈ range e)
    (hf : ∀ x ∈ closedBall c r, h (e x) = e x → x ∈ ball c r ∧ x.1 = 0) :
    ∃ P ∈ Isotopy.supportedIn (e '' ball c r), ∃ Q ∈ Isotopy.supportedIn (e '' ball c r),
      Regular (((P.map 1).trans h).trans (Q.map 1)) e (e '' ball c r) := by
  obtain ⟨s, ⟨h₀, h₁⟩, hfix⟩ := inner_radius he hn (fun x hx h' ↦ (hf x hx h').1)
  let T := scale c h₀
  let a := e ∘ T
  have ha : IsOpenEmbedding a := he.comp T.isOpenEmbedding
  have hR : 1 < r / s := (lt_div_iff₀ h₀).mpr ((one_mul _).trans_lt h₁)
  have ht (x : E m) (hx : x ∈ closedBall 0 (r / s)) : T x ∈ closedBall c r := by
    rw [mem_closedBall, scale_dist, mul_comm]
    exact (le_div_iff₀ h₀).mp (mem_closedBall_zero_iff.mp hx)
  have hr : range a = range e := T.surjective.range_comp e
  have hs' (x : E m) (hx : x ∈ closedBall 0 (r / s)) : h (a x) ∈ range a :=
    hr.ge (hs _ (ht x hx))
  have hf' (x : E m) (hx : x ∈ closedBall 0 (r / s)) (h' : h (a x) = a x) :
      ‖x‖ < 1 ∧ x.1 = 0 := by
    have hm := hfix (T x) (ht _ hx) h'
    rw [scale_dist] at hm
    have haxis := (hf (T x) (ht _ hx) h').2
    change s • x.1 + c.1 = 0 at haxis
    rw [hc, add_zero] at haxis
    exact ⟨lt_of_mul_lt_mul_left (hm.trans_eq (mul_one _).symm) h₀.le,
      (smul_eq_zero.mp haxis).resolve_left h₀.ne'⟩
  obtain ⟨o, ho, heq⟩ := hn
  obtain ⟨u, hu, rfl⟩ := (scale_image c h₀ r).ge ho
  obtain ⟨P, hp, Q, hq, hreg⟩ := patch hw ha hR hu (hl (a u) heq) hs' hf'
  have him : a '' ball 0 (r / s) = e '' ball c r := by
    rw [show a = e ∘ T from rfl, image_comp, scale_image]
  rw [him] at hp hq hreg
  exact ⟨P, hp, Q, hq, hreg.scale_back⟩

end TopologyByExample.FixedPointIndex.Sweep.LocalIsolation
