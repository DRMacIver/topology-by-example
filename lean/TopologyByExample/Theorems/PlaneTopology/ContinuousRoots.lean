/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Complex.BranchLogRoot
public import Mathlib.Topology.UnitInterval
import Mathlib.Analysis.Convex.Topology
import Mathlib.Topology.Algebra.Module.LocallyConvex
import TauCetiPlane.Analysis.Convex.SimplyConnected

/-!
# Continuous roots of complex paths through zero

Away from zero the root choices are made separately on components.
The modulus identity gives continuity at every zero without any
condition on how the components accumulate. The path lifting result
allows a prescribed initial value even when zeros occur repeatedly.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology
open scoped unitInterval

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X] {g : X → ℂ} {n : ℕ}

/-- At a zero of a continuous function every pointwise choice of
its complex roots is continuous. -/
theorem continuousAt_root_of_eq_zero {a : X} {f : X → ℂ}
    (hg : ContinuousAt g a) (ha : g a = 0) (he : ∀ x, f x ^ n = g x) :
    ContinuousAt f a := by
  have hf : f a = 0 := eq_zero_of_pow_eq_zero ((he a).trans ha)
  rw [Metric.continuousAt_iff']
  intro ε hε
  have h : ‖g a‖ < ε ^ n := by rw [ha, norm_zero]; exact pow_pos hε _
  filter_upwards [hg.norm.eventually (gt_mem_nhds h)] with x hx
  rw [hf, dist_zero_right]
  by_contra! hle
  exact hx.not_ge ((pow_le_pow_left₀ hε.le hle n).trans_eq (by rw [← norm_pow, he]))

/-- Continuous roots exist when the components of the nonzero
locus are simply connected. The zero set can be arbitrary. -/
theorem exists_continuous_root_of_simplyConnected_components [LocallyPathConnectedSpace X]
    (hg : Continuous g) (hn : n ≠ 0)
    (hs : ∀ a, g a ≠ 0 → IsSimplyConnected (connectedComponentIn {x | g x ≠ 0} a)) :
    ∃ f : X → ℂ, Continuous f ∧ ∀ x, f x ^ n = g x := by
  classical
  let U := {x | g x ≠ 0}
  have ho : IsOpen U := isOpen_ne_fun hg continuous_const
  let P (V : Set X) (f : X → ℂ) := ContinuousOn f V ∧ ∀ x, f x ^ n = g x
  let F (V : Set X) : X → ℂ := if h : ∃ f, P V f then h.choose else fun _ ↦ 0
  have hc (a : X) (ha : a ∈ U) : P (connectedComponentIn U a) (F (connectedComponentIn U a)) := by
    have hp : ∃ f, P (connectedComponentIn U a) f := by
      refine Complex.exists_continuousOn_pow_eq (hs a ha) ho.connectedComponentIn
        hg.continuousOn ?_ hn
      rintro ⟨x, hx, he⟩
      exact (show g x ≠ 0 from connectedComponentIn_subset U a hx) he
    unfold F
    rw [dite_eq_left hp]
    exact hp.choose_spec
  let f (x : X) := if x ∈ U then F (connectedComponentIn U x) x else 0
  have he (x) : f x ^ n = g x := by
    by_cases h : x ∈ U
    · rw [show f x = F (connectedComponentIn U x) x from ite_eq_left h, (hc x h).2]
    · rw [show f x = 0 from ite_eq_right h, zero_pow hn]
      exact (not_not.mp h).symm
  refine ⟨f, continuous_iff_continuousAt.mpr (fun a ↦ ?_), he⟩
  by_cases ha : a ∈ U
  · have hv : connectedComponentIn U a ∈ 𝓝 a :=
      ho.connectedComponentIn.mem_nhds (mem_connectedComponentIn ha)
    refine ((hc a ha).1.continuousAt hv).congr ?_
    filter_upwards [hv] with y hy
    unfold f
    rw [ite_eq_left (connectedComponentIn_subset U a hy), ← connectedComponentIn_eq hy]
  · exact continuousAt_root_of_eq_zero hg.continuousAt (not_not.mp ha) he

/-- A continuous root can be multiplied by a constant root of unity
to attain a specified value over one point. -/
theorem exists_continuous_root_through {a : X} {z : ℂ}
    (hn : n ≠ 0) (hf : ∃ f : X → ℂ, Continuous f ∧ ∀ x, f x ^ n = g x) (hz : z ^ n = g a) :
    ∃ f : X → ℂ, Continuous f ∧ f a = z ∧ ∀ x, f x ^ n = g x := by
  obtain ⟨f, hc, he⟩ := hf
  by_cases ha : g a = 0
  · exact ⟨f, hc, (eq_zero_of_pow_eq_zero ((he a).trans ha)).trans
      (eq_zero_of_pow_eq_zero (hz.trans ha)).symm, he⟩
  have hn : f a ≠ 0 := fun h ↦ ha (by rw [← he, h, zero_pow hn])
  exact ⟨fun x ↦ z / f a * f x, continuous_const.mul hc, div_mul_cancel₀ _ hn,
    fun x ↦ by rw [mul_pow, div_pow, he, hz, div_self ha, one_mul, he]⟩

/-- Every complex path has a continuous nth root with prescribed
initial value. This includes paths crossing zero infinitely often. -/
theorem exists_continuous_path_root {g : I → ℂ} {z : ℂ}
    (hg : Continuous g) (hn : n ≠ 0) (hz : z ^ n = g 0) :
    ∃ f : I → ℂ, Continuous f ∧ f 0 = z ∧ ∀ t, f t ^ n = g t := by
  have : LocallyPathConnectedSpace I := (convex_Icc (0 : ℝ) 1).locallyPathConnectedSpace
  apply exists_continuous_root_through hn _ hz
  refine exists_continuous_root_of_simplyConnected_components hg hn (fun a ha ↦ ?_)
  have he : IsEmbedding (Subtype.val : I → ℝ) := IsEmbedding.subtypeVal
  rw [← he.isSimplyConnected_image]
  apply (Real.convex_iff_isPreconnected.mpr
    (isPreconnected_connectedComponentIn.image _ continuous_subtypeVal.continuousOn))
    |>.isSimplyConnected
  exact ⟨_, mem_image_of_mem _ (mem_connectedComponentIn ha)⟩

end TopologyByExample
