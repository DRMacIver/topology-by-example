import Engelking.Glossary.Ch1
import Engelking.Ch1.S1_4.I1_4_1
open Set Topology
namespace Engelking

universe u

/-- Engelking 1.4.D.real-valued-continuity-criterion. A real-valued function on a space `X` is
continuous exactly when, at every point and for every positive tolerance, some neighbourhood of the
point keeps the values within that tolerance of the value at the point. -/
theorem continuous_real_iff_forall_isNbhd_abs_sub_lt {X : Type u} [TopologicalSpace X]
    {f : X → ℝ} :
    Continuous f ↔
      ∀ x : X, ∀ ε : ℝ, 0 < ε → ∃ U : Set X, IsNbhd x U ∧ ∀ x' ∈ U, |f x - f x'| < ε := by
  constructor
  · intro hf x ε hε
    -- the preimage of the open ball of radius `ε` about `f x` is a neighbourhood of `x`
    refine ⟨f ⁻¹' Metric.ball (f x) ε, ⟨hf.isOpen_preimage _ Metric.isOpen_ball,
      (Metric.mem_ball_self hε : f x ∈ Metric.ball (f x) ε)⟩, fun x' hx' => ?_⟩
    have h := Metric.mem_ball.1 (show f x' ∈ Metric.ball (f x) ε from hx')
    rw [Real.dist_eq, abs_sub_comm] at h
    exact h
  · intro h
    refine continuous_def.2 fun V hV => ?_
    rw [isOpen_iff_forall_mem_open]
    intro x hx
    obtain ⟨δ, hδ, hδV⟩ := Metric.isOpen_iff.1 hV (f x) hx
    obtain ⟨U, ⟨hUo, hxU⟩, hU⟩ := h x δ hδ
    refine ⟨U, fun x' hx' => hδV ?_, hUo, hxU⟩
    rw [Metric.mem_ball, Real.dist_eq, abs_sub_comm]
    exact hU x' hx'

/-- Engelking 1.4.D.real-valued-continuity-criterion. The same criterion for a function from a
space `X` into the closed unit interval `I`, with the distance measured in `ℝ`. -/
theorem continuous_unitInterval_iff_forall_isNbhd_abs_sub_lt {X : Type u} [TopologicalSpace X]
    {f : X → unitInterval} :
    Continuous f ↔
      ∀ x : X, ∀ ε : ℝ, 0 < ε →
        ∃ U : Set X, IsNbhd x U ∧ ∀ x' ∈ U, |(f x : ℝ) - (f x' : ℝ)| < ε := by
  -- continuity into `I` is the same as continuity of the composite with the inclusion into `ℝ`
  have key : Continuous f ↔ Continuous (fun x => ((f x : unitInterval) : ℝ)) :=
    ⟨fun hf => continuous_subtype_val.comp hf,
      fun hf => hf.subtype_mk fun x => (f x).2⟩
  rw [key]
  exact continuous_real_iff_forall_isNbhd_abs_sub_lt

/-- Engelking 1.4.D.real-valued-continuity-criterion. A sufficient condition for a function
`ℝ → ℝ` to be continuous: the usual `ε`-`δ` estimate at every real point. -/
theorem continuous_of_forall_exists_pos_delta_abs_sub_lt {f : ℝ → ℝ}
    (h : ∀ x : ℝ, ∀ ε : ℝ, 0 < ε →
      ∃ δ : ℝ, 0 < δ ∧ ∀ x' : ℝ, |x - x'| < δ → |f x - f x'| < ε) :
    Continuous f := by
  -- the open ball of radius `δ` about `x` is a neighbourhood on which `f` stays within `ε`
  refine continuous_real_iff_forall_isNbhd_abs_sub_lt.2 fun x ε hε => ?_
  obtain ⟨δ, hδ, hxδ⟩ := h x ε hε
  refine ⟨Metric.ball x δ, ⟨Metric.isOpen_ball, Metric.mem_ball_self hδ⟩, fun x' hx' => ?_⟩
  have h' := Metric.mem_ball.1 hx'
  rw [Real.dist_eq, abs_sub_comm] at h'
  exact hxδ x' h'

end Engelking
