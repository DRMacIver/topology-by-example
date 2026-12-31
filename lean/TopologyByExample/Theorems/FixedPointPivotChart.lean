/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointPivotArc
public import TopologyByExample.Theorems.FixedPointAxisBox
public import TopologyByExample.Theorems.FixedPointGermExtension
import TopologyByExample.Crosswalk.AssertDecl
import Mathlib.Tactic.NormNum

/-!
# Realising a common chart expression on the entire closed cube

Choose a fixed point with a locally realisable germ. All fixed
points lie on a coordinate axis inside a single unit chart box
and the closed box maps into that same chart. Its coordinate
expression then extends to a homeomorphism with compact support.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Metric Topology

namespace TopologyByExample.FixedPointIndex

variable {m : ℕ} {X : Type} [MetricSpace X] [CompactSpace X] [ConnectedSpace X]
local notation "V" => (Fin m → ℝ)

/-- Put all fixed points on the chosen axis in the open unit box
of a chart mapping the closed box back into the chart. The germ
at the prescribed fixed point can be realised with small support. -/
theorem isotopy_chart_pivot_at (hm : 4 ≤ m)
    (hc : ∀ x : X, ∃ e : V → X, IsOpenEmbedding e ∧ e 0 = x) (o : X) (k : Fin m) :
    ∃ (H : Isotopy X) (e : V → X), IsOpenEmbedding e ∧
      (∀ x, H.map 1 x = x → x ∈ e '' ball 0 1) ∧
      MapsTo (H.map 1) (e '' closedBall 0 1) (range e) ∧
      (∀ z, H.map 1 (e z) = e z → ∀ j, j ≠ k → z j = 0) ∧ CanLocalize (H.map 1) o := by
  obtain ⟨i, hi⟩ : ∃ i : Fin m, i ≠ k := by
    by_cases h : k.val = 0
    · exact ⟨⟨1, by omega⟩, fun he ↦ one_ne_zero ((congrArg Fin.val he).trans h)⟩
    exact ⟨⟨0, by omega⟩, fun he ↦ h (congrArg Fin.val he.symm)⟩
  let v (j : Fin m) : ℝ := if j = k then 1 / 2 else 0
  have hz (j) (hj : j ≠ k) : v j = 0 := by simp [v, hj]
  have hv : v ≠ 0 := by
    intro h
    have h' := congrFun h k
    norm_num [v] at h'
  have hnn (j) : 0 ≤ v j := by unfold v; split <;> norm_num
  have hn : ‖v‖ < 1 := by
    rw [pi_norm_lt_iff one_pos]
    intro j
    rw [Real.norm_of_nonneg (hnn _)]
    unfold v
    split <;> norm_num
  obtain ⟨H, e, he, hf, him, hp⟩ := isotopy_common_arc_at_pivot hm hc hv (hz i hi) hn o
  have ho := he.isOpen_range.preimage ((H.map 1).continuous.comp he.continuous)
  obtain ⟨D, hd, hsub⟩ := coordinate_axis_box k hnn hz ho him
  refine ⟨H, e ∘ D, he.comp D.isOpenEmbedding, fun x hx ↦ ?_, ?_, fun z hz ↦ ?_, hp⟩
  · obtain ⟨s, rfl⟩ := hf x hx
    obtain ⟨w, hw, heq, -⟩ := hd s
    exact ⟨w, hw, congrArg e heq⟩
  · rintro _ ⟨z, hz, rfl⟩
    obtain ⟨w, hw⟩ := hsub hz
    exact ⟨D.symm w, (congrArg e (D.apply_symm_apply w)).trans hw⟩
  obtain ⟨s, hs⟩ := hf _ hz
  obtain ⟨w, -, heq, hw⟩ := hd s
  have hwz : w = z := D.injective (he.injective ((congrArg e heq).trans hs))
  exact hwz ▸ hw

/-- A common chart with its closed unit box mapping into the chart,
its fixed set on a coordinate hyperplane in the open box, and a
fixed point with arbitrarily local realisations. -/
theorem isotopy_chart_pivot (hm : 4 ≤ m)
    (hc : ∀ x : X, ∃ e : V → X, IsOpenEmbedding e ∧ e 0 = x) :
    ∃ (H : Isotopy X) (e : V → X), IsOpenEmbedding e ∧
      (∀ x, H.map 1 x = x → x ∈ e '' ball 0 1) ∧
      MapsTo (H.map 1) (e '' closedBall 0 1) (range e) ∧
      (∃ i : Fin m, ∀ z ∈ ball 0 1, H.map 1 (e z) = e z → z i = 0) ∧
      ∃ o ∈ e '' ball 0 1, H.map 1 o = o ∧ CanLocalize (H.map 1) o := by
  obtain ⟨o⟩ := ‹ConnectedSpace X›.toNonempty
  let k : Fin m := ⟨0, by omega⟩
  let i : Fin m := ⟨1, by omega⟩
  obtain ⟨H, e, he, hf, him, ha, hp⟩ := isotopy_chart_pivot_at hm hc o k
  exact ⟨H, e, he, hf, him, ⟨i, fun z _ hz ↦ ha z hz i (by unfold i k; simp)⟩,
    o, hf _ hp.fixed, hp.fixed, hp⟩

/-- The chart expression on the entire closed unit box extends to
a compactly supported homeomorphism of the full coordinate space. -/
theorem isotopy_chart_extension (hm : 4 ≤ m)
    (hc : ∀ x : X, ∃ e : V → X, IsOpenEmbedding e ∧ e 0 = x) (o : X) (k : Fin m) :
    ∃ (H : Isotopy X) (e : V → X), IsOpenEmbedding e ∧ H.map 1 o = o ∧
      CanLocalize (H.map 1) o ∧ (∀ x, H.map 1 x = x → x ∈ e '' ball 0 1) ∧
      (∀ z, H.map 1 (e z) = e z → ∀ j, j ≠ k → z j = 0) ∧
      ∃ g : V ≃ₜ V, (∃ L, IsCompact L ∧ ∀ z ∉ L, g z = z) ∧
        ∀ z ∈ closedBall 0 1, e (g z) = H.map 1 (e z) := by
  obtain ⟨H, e, he, hf, him, ha, hp⟩ := isotopy_chart_pivot_at hm hc o k
  refine ⟨H, e, he, hp.fixed, hp, hf, ha, ?_⟩
  obtain ⟨p, hbp, hpo⟩ := hf _ hp.fixed
  rw [← hpo] at hp
  exact CanLocalize.extend_closedBall he hp hbp
    (fun z hz ↦ him (mem_image_of_mem _ hz))

assert_standard_axioms isotopy_common_arc_pivot
assert_standard_axioms isotopy_chart_pivot
assert_standard_axioms isotopy_chart_extension

end TopologyByExample.FixedPointIndex
