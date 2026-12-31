/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWFixedPoints.Local.Concentrate
public import TopologyByExample.Theorems.FixedPointRemoval

/-!
# Changes supported inside an open region

When two maps agree near every point outside an open region and both send it
into one chart, join them by a straight homotopy fixing every point where the
values coincide. Choose a smaller ball in that chart by a coordinate change
that leaves its entire range available for homotopies.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Metric Topology Filter
open scoped unitInterval

namespace TopologyByExample.FixedPointIndex

variable {X : Type} [TopologicalSpace X] {m : ℕ}
  {e : (Fin m → ℝ) → X} {W : Set X} {f g : C(X, X)}

local notation "V" => Fin m → ℝ

/-- Interpolate in a chart relative to all points of agreement. -/
theorem region_homotopy (he : IsOpenEmbedding e) (ho : IsOpen W)
    (hf : MapsTo f W (range e)) (hg : MapsTo g W (range e))
    (ha : ∀ x ∉ W, g =ᶠ[𝓝 x] f) :
    ∃ H : f.Homotopy g, ∀ x, f x = g x → ∀ t, H (t, x) = f x := by
  classical
  let a := Function.invFun e
  have h (x : X) (hx : x ∈ range e) : e (a x) = x :=
    Function.invFun_eq hx
  have hc : ContinuousOn a (range e) := he.isEmbedding.continuousOn_iff.mpr
    (continuousOn_id.congr h)
  let H (p : I × X) := if p.2 ∈ W then
    e (a (f p.2) + (p.1 : ℝ) • (a (g p.2) - a (f p.2))) else f p.2
  have hfix (x : X) (hx : f x = g x) (t : I) : H (t, x) = f x := by
    by_cases h' : x ∈ W
    · simp only [H, ite_eq_left h', ← hx, sub_self, smul_zero, add_zero, h _ (hf h')]
    exact ite_eq_right h'
  have hH : Continuous H := by
    rw [continuous_iff_continuousAt]
    rintro ⟨t, x⟩
    by_cases hx : x ∈ W
    · have h₁' : ContinuousOn (a ∘ f) W := hc.comp f.continuous.continuousOn hf
      have h₂' : ContinuousOn (a ∘ g) W := hc.comp g.continuous.continuousOn hg
      have h₁ : ContinuousAt (fun p : I × X ↦ a (f p.2)) (t, x) :=
        (h₁'.continuousAt (ho.mem_nhds hx)).comp_of_eq (continuousAt_snd (p := (t, x))) rfl
      have h₂ : ContinuousAt (fun p : I × X ↦ a (g p.2)) (t, x) :=
        (h₂'.continuousAt (ho.mem_nhds hx)).comp_of_eq (continuousAt_snd (p := (t, x))) rfl
      apply (he.continuous.continuousAt.comp (h₁.add
        ((continuous_subtypeVal.comp continuous_fst).continuousAt.smul (h₂.sub h₁)))).congr
      filter_upwards [continuousAt_snd (p := (t, x)) (ho.mem_nhds hx)] with p hp
      exact (ite_eq_left hp).symm
    apply (f.continuous.comp continuous_snd).continuousAt.congr
    filter_upwards [(continuousAt_snd (p := (t, x))).eventually (ha x hx)] with p hp
    exact (hfix p.2 hp.symm p.1).symm
  refine ⟨⟨⟨H, hH⟩, ?_, ?_⟩, hfix⟩
  · intro x
    change H (0, x) = f x
    by_cases hx : x ∈ W
    · simp only [H, ite_eq_left hx, show ((0 : I) : ℝ) = 0 from rfl,
        zero_smul, add_zero, h _ (hf hx)]
    exact ite_eq_right hx
  · intro x
    change H (1, x) = g x
    by_cases hx : x ∈ W
    · simp only [H, ite_eq_left hx, show ((1 : I) : ℝ) = 1 from rfl,
        one_smul, add_sub_cancel, h _ (hg hx)]
    exact (ite_eq_right hx).trans (ha x hx).self_of_nhds.symm

/-- Re-centre and rescale a chart so that its closed unit ball lies in a
given open region, keeping its full image unchanged. -/
theorem shrink_chart (he : IsOpenEmbedding e) (ho : IsOpen W)
    (h : (W ∩ range e).Nonempty) :
    ∃ a : V → X, IsOpenEmbedding a ∧ range a = range e ∧ a '' closedBall 0 1 ⊆ W := by
  obtain ⟨_, hw, x, rfl⟩ := h
  obtain ⟨r, hr, hs⟩ := Metric.nhds_basis_closedBall.mem_iff.mp
    ((ho.preimage he.continuous).mem_nhds (show x ∈ e ⁻¹' W from hw))
  let b : V ≃ₜ V := (Homeomorph.smulOfNeZero r hr.ne').trans (Homeomorph.addRight x)
  refine ⟨e ∘ b, he.comp b.isOpenEmbedding, ?_, ?_⟩
  · rw [range_comp, b.surjective.range_eq, image_univ]
  rintro _ ⟨y, hy, rfl⟩
  apply hs
  change r • y + x ∈ closedBall x r
  rw [mem_closedBall, dist_eq_norm, add_sub_cancel_right, norm_smul, Real.norm_of_nonneg hr.le]
  exact mul_le_of_le_one_right hr.le (mem_closedBall_zero_iff.mp hy)

/-- Extend the coordinates of the chart restriction to the entire model space. -/
theorem coordinates_ball (he : IsOpenEmbedding e)
    (hf : MapsTo f (e '' closedBall 0 1) (range e)) :
    ∃ F : C(V, V), ∀ x, ‖x‖ ≤ 1 → f (e x) = e (F x) := by
  let K := closedBall (0 : V) 1
  obtain ⟨G, hG⟩ := in_chart (Y := K) he
    (f.continuous.comp (he.continuous.comp continuous_subtypeVal))
    (fun x ↦ hf ⟨x.val, x.property, rfl⟩)
  obtain ⟨F, hF⟩ := G.exists_extension' isClosed_closedBall.isClosedEmbedding_subtypeVal
  refine ⟨F, fun x hx ↦ ?_⟩
  let y : K := ⟨x, mem_closedBall_zero_iff.mpr hx⟩
  exact (hG y).trans (congrArg e (congrFun hF y).symm)

end TopologyByExample.FixedPointIndex
