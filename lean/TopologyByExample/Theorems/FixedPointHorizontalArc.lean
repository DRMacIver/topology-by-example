/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointArcContacts
public import TopologyByExample.Theorems.FixedPointTrimArc
import TopologyByExample.Theorems.FixedPointCommonChart

/-!
# A horizontal segment containing all the fixed points

Arrange a chart in which the fixed points lie on the horizontal
unit segment. The whole segment is mapped into the same chart.
If there are two or more fixed points, both ends are fixed and
the image meets the original segment only at fixed points.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Metric Topology
open scoped unitInterval

namespace TopologyByExample.FixedPointIndex.ChartStrip

variable {n : ℕ} {X : Type} [MetricSpace X] [CompactSpace X] [ConnectedSpace X]
local notation "V" => (Fin (2 + n) → ℝ)

private theorem initial_horizontal (hm : 4 ≤ 2 + n)
    (hc : ∀ x : X, ∃ e : V → X, IsOpenEmbedding e ∧ e 0 = x) :
    ∃ (F : Isotopy X) (e : Space n → X), IsOpenEmbedding e ∧
      (∀ x, F.map 1 x = x → x ∈ range (bottom e)) ∧
      (∀ x ∈ range (bottom e), F.map 1 x ∈ range e) ∧
      ∀ x ∈ range (bottom e), F.map 1 x ∈ range (bottom e) → F.map 1 x = x := by
  let r := ‖horizontal n‖ + 1
  have hr : 0 < r := add_pos_of_nonneg_of_pos (norm_nonneg _) one_pos
  let v := r⁻¹ • horizontal n
  have hv : v ≠ 0 := smul_ne_zero (inv_ne_zero hr.ne') (horizontal_ne_zero n)
  have hn : ‖v‖ < 1 := by
    unfold v
    rw [norm_smul, Real.norm_of_nonneg (inv_pos.mpr hr).le, inv_mul_lt_iff₀ hr, mul_one]
    exact lt_add_one _
  obtain ⟨i, hi⟩ := horizontal_zero n
  have hi' : v i = 0 := by simp [v, hi]
  obtain ⟨H, e, he, hf, hsub⟩ := isotopy_common_arc hm hc hv hi' hn
  obtain ⟨G, hg, hfix, hmiss⟩ := remove_arc_contacts hm he hv hn (H.map 1)
  let g : Space n ≃ₜ V := (splitAxes n).symm.toHomeomorph.trans
    (Homeomorph.smulOfNeZero r⁻¹ (inv_ne_zero hr.ne'))
  have heq : bottom (e ∘ g) = chartArc e v := by
    ext s
    change e (r⁻¹ • (splitAxes n).symm (s.val, 0, 0)) = e (s.val • r⁻¹ • horizontal n)
    rw [← horizontal_apply, ContinuousLinearEquiv.symm_apply_apply, smul_comm]
  refine ⟨H.trans G, e ∘ g, he.comp g.isOpenEmbedding, ?_⟩
  rw [heq, range_comp e g, g.surjective.range_eq, image_univ]
  refine ⟨fun x hx ↦ hf x ((hfix x).mp hx), ?_, ?_⟩
  · rintro _ ⟨s, rfl⟩
    exact Isotopy.mapsTo_supportedIn (H := G)
      (fun t y hy ↦ hg t y fun h ↦ hy h.1) _ (hsub s)
  · rintro _ ⟨s, rfl⟩ hs
    exact (hfix _).mpr (hmiss s hs)

/-- An arc containing all fixed points, with both ends fixed, whose
image stays in the same chart and meets the arc only at fixed points. -/
structure Trimmed (h : X → X) (e : Space n → X) : Prop where
  chart : IsOpenEmbedding e
  fixed : ∀ x, h x = x → x ∈ range (bottom e)
  left : h (bottom e 0) = bottom e 0
  right : h (bottom e 1) = bottom e 1
  inside : ∀ s, h (bottom e s) ∈ range e
  contacts : ∀ s, h (bottom e s) ∈ range (bottom e) → h (bottom e s) = bottom e s

/-- Put all fixed points on a segment satisfying the relative contact
condition, unless there is already at most one fixed point. -/
theorem horizontal_arc (hm : 4 ≤ 2 + n)
    (hc : ∀ x : X, ∃ e : V → X, IsOpenEmbedding e ∧ e 0 = x) :
    ∃ F : Isotopy X, {x | F.map 1 x = x}.Subsingleton ∨
      ∃ e : Space n → X, Trimmed (F.map 1) e := by
  obtain ⟨F, e, he, hf, hs, hmiss⟩ := initial_horizontal hm hc
  refine ⟨F, or_iff_not_imp_left.mpr fun hn ↦ ?_⟩
  obtain ⟨g, hg, hg', h₀, h₁, hsub, hfix⟩ := trim_chart he (F.map 1).continuous hf hn
  refine ⟨g, hg, hfix, h₀, h₁, fun s ↦ ?_, fun s h ↦ ?_⟩
  · rw [hg']
    exact hs _ (hsub (mem_range_self s))
  exact hmiss _ (hsub (mem_range_self s)) (hsub h)

end TopologyByExample.FixedPointIndex.ChartStrip
