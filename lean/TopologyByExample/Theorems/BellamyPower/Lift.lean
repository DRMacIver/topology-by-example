/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BellamyPower.Approximation
import Mathlib.Topology.Homotopy.Lifting

/-!
# Real lifts and the spiral obstruction

Correct an interval path lift by a continuous principal argument.
A lifted angle cannot follow a reciprocal winding all the way to a
zero of its denominator.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.BellamyPower

open unitInterval MeanChainable Filter

/-- Every continuous circle-valued function admits a continuous real argument. -/
def Lifts (X : Type*) [TopologicalSpace X] : Prop :=
  ∀ f : X → Circle, Continuous f → ∃ g : C(X, ℝ), ∀ x, Circle.exp (g x) = f x

theorem lifts_of_charts {X : Type*} [MetricSpace X] [CompactSpace X] (h : IntervalCharts X) :
    Lifts X := by
  intro f hf
  obtain ⟨p, γ, hp, hc⟩ := circle_approximation h hf
  obtain ⟨a, ha⟩ := Circle.exp_surjective (γ 0)
  obtain ⟨g, hg, _⟩ := Circle.isCoveringMap_exp.exists_path_lifts γ a ha.symm
  let q (x : X) := f x / γ (p x)
  have hq : Continuous (fun x ↦ (q x).val) :=
    continuous_subtypeVal.comp (hf.div' (γ.continuous.comp hp))
  have hs (x : X) : (q x).val ∈ Complex.slitPlane := by
    apply Complex.ball_one_subset_slitPlane
    rw [Metric.mem_ball, dist_eq_norm, show q x = _ from rfl, Circle.coe_div,
      div_sub_one (Circle.coe_ne_zero _), norm_div, Circle.norm_coe, div_one, ← dist_eq_norm]
    exact hc x
  have ha' : Continuous (fun x ↦ (q x).val.arg) :=
    continuous_iff_continuousAt.mpr fun x ↦ (Complex.continuousAt_arg (hs x)).comp
      (f := fun y ↦ (q y).val) hq.continuousAt
  refine ⟨⟨fun x ↦ (q x).val.arg + g (p x), ha'.add (g.continuous.comp hp)⟩, fun x ↦ ?_⟩
  have hγ : Circle.exp (g (p x)) = γ (p x) := congrFun hg _
  change Circle.exp ((q x).val.arg + g (p x)) = f x
  rw [Circle.exp_add, Circle.exp_arg, hγ]
  exact div_mul_cancel _ _

theorem Lifts.spiral {X : Type*} [TopologicalSpace X] [PreconnectedSpace X] (h : Lifts X)
    {d : X → ℝ} {f : X → Circle} (hd : Continuous d) (hf : Continuous f)
    (he : ∀ x, d x ≠ 0 → f x = Circle.exp (d x)⁻¹)
    {a : X} (ha : d a = 0) : ∀ x, d x = 0 := by
  intro x
  by_contra hx
  obtain ⟨g, hg⟩ := h f hf
  let k := (d x)⁻¹ - g x
  have hk : Circle.exp k = 1 := by rw [show k = _ from rfl, Circle.exp_sub, hg, he x hx, div_self']
  let u (y) := g y + k
  have hu : Continuous u := g.continuous.add continuous_const
  have hv (y) : Circle.exp (u y) = f y := by
    rw [show u y = _ from rfl, Circle.exp_add, hg, hk, mul_one]
  let S := {y | u y * d y = 1}
  have hc : IsClopen S := by
    refine ⟨isClosed_eq (hu.mul hd) continuous_const, isOpen_iff_mem_nhds.mpr ?_⟩
    intro y hy
    change u y * d y = 1 at hy
    have hdy : d y ≠ 0 := right_ne_zero_of_mul_eq_one hy
    have hye : (d y)⁻¹ = u y := (eq_inv_of_mul_eq_one_left hy).symm
    obtain ⟨U, ho, hyU, hi⟩ := isLocalHomeomorph_circleExp.isLocallyInjective (u y)
    have h₁ := hu.continuousAt (ho.mem_nhds hyU)
    have h₂ := (hd.continuousAt.inv₀ hdy)
      (ho.mem_nhds (show (d y)⁻¹ ∈ U by rwa [hye]))
    have h₃ : ∀ᶠ z in 𝓝 y, d z ≠ 0 := hd.continuousAt.eventually_ne hdy
    filter_upwards [h₁, h₂, h₃] with z hz₁ hz₂ hz₃
    have heq : u z = (d z)⁻¹ := hi hz₁ hz₂ ((hv z).trans (he z hz₃))
    change u z * d z = 1
    rw [heq, inv_mul_cancel₀ hz₃]
  have hxS : x ∈ S := by
    change (g x + ((d x)⁻¹ - g x)) * d x = 1
    rw [add_sub_cancel, inv_mul_cancel₀ hx]
  have haS : u a * d a = 1 := eq_univ_iff_forall.mp (hc.eq_univ ⟨x, hxS⟩) a
  simp [ha] at haS

end TopologyByExample.BellamyPower
