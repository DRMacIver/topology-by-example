/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArcAvoidance.Disk
import Mathlib.Analysis.Real.Cardinality
import Mathlib.Tactic.LinearCombination
import TopologyByExample.Crosswalk.AssertDecl

/-!
# A transverse coordinate for a planar family of slices

Shear the first coordinate in a product chart to distinguish the
rational points of a second embedded line. Every new plane then
meets that line in a totally disconnected set.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology Metric

namespace TopologyByExample.FixedPointIndex.ArcAvoidance

private theorem split_coordinate {D : Set (ℝ × ℂ)} (hd : D.Countable) (f g : ℝ × ℂ → ℝ) :
    ∃ a : ℝ, ∀ x ∈ D, ∀ y ∈ D, f x + a * g x = f y + a * g y →
      f x = f y ∧ g x = g y := by
  let b (p : (ℝ × ℂ) × (ℝ × ℂ)) := (f p.2 - f p.1) / (g p.1 - g p.2)
  have hne : b '' (D ×ˢ D) ≠ univ :=
    fun h ↦ not_countable_univ (h ▸ (hd.prod hd).image b)
  obtain ⟨a, ha⟩ := (ne_univ_iff_exists_notMem _).mp hne
  refine ⟨a,fun x hx y hy he ↦ ?_⟩
  by_cases h : g x = g y
  · rw [h] at he
    exact ⟨add_right_cancel he,h⟩
  refine (ha ⟨(x,y),⟨hx,hy⟩,?_⟩).elim
  apply (div_eq_iff (sub_ne_zero.mpr h)).mpr
  dsimp only
  linear_combination -he

private theorem distinguish {D : Set (ℝ × ℂ)} (hd : D.Countable) :
    ∃ e : (ℝ × ℂ) ≃ₜ (ℝ × ℂ), (∀ t, e (t,0) = (t,0)) ∧ InjOn (Prod.fst ∘ e) D := by
  obtain ⟨a,ha⟩ := split_coordinate hd Prod.fst (fun p ↦ p.2.re)
  obtain ⟨b,hb⟩ := split_coordinate hd (fun p ↦ p.1 + a * p.2.re) (fun p ↦ p.2.im)
  let e : (ℝ × ℂ) ≃ₜ (ℝ × ℂ) := {
    toFun p := (p.1 + a * p.2.re + b * p.2.im,p.2)
    invFun p := (p.1 - b * p.2.im - a * p.2.re,p.2)
    left_inv p := by simp
    right_inv p := by simp
    continuous_toFun := by fun_prop
    continuous_invFun := by fun_prop }
  refine ⟨e, fun t ↦ ?_, fun x hx y hy he ↦ ?_⟩
  · change (t + a * (0 : ℂ).re + b * (0 : ℂ).im, (0 : ℂ)) = _
    simp
  obtain ⟨h₁,h₂⟩ := hb x hx y hy he
  obtain ⟨h₃,h₄⟩ := ha x hx y hy h₁
  exact Prod.ext h₃ (Complex.ext h₄ h₂)

private theorem tiny {U : Set ℝ} (h : IsPreconnected U)
    (hs : ∀ a b : ℚ, (a : ℝ) ∈ U → (b : ℝ) ∈ U → (a : ℝ) = b) : U.Subsingleton := by
  have step (x y : ℝ) (hx : x ∈ U) (hy : y ∈ U) (hxy : x < y) : False := by
    obtain ⟨a,hxa,hay⟩ := exists_rat_btwn hxy
    obtain ⟨b,hab,hby⟩ := exists_rat_btwn hay
    exact hab.ne (hs a b (h.ordConnected.out hx hy ⟨hxa.le,hay.le⟩)
      (h.ordConnected.out hx hy ⟨hxa.le.trans hab.le,hby.le⟩))
  exact fun x hx y hy ↦ le_antisymm (le_of_not_gt (step y x hy hx)) (le_of_not_gt (step x y hx hy))

variable {X : Type} [TopologicalSpace X] {e : ℝ × ℂ → X} {b : ℝ → X}

/-- There is a chart with unchanged axis cutting the second embedded line
in totally disconnected sets. -/
theorem direction (he : IsOpenEmbedding e) (hb : IsEmbedding b) :
    ∃ f : ℝ × ℂ → X, IsOpenEmbedding f ∧ (∀ t, f (t,0) = e (t,0)) ∧
      ∀ t, IsTotallyDisconnected {z | f (t,z) ∈ range b} := by
  let D := e ⁻¹' range (fun q : ℚ ↦ b (q : ℝ))
  have hd : D.Countable := (countable_range _).preimage he.injective
  obtain ⟨d,h₀,h⟩ := distinguish hd
  let f := e ∘ d.symm
  have hf := he.comp d.symm.isOpenEmbedding
  refine ⟨f, hf, fun t ↦ congrArg e (d.symm_apply_eq.mpr (h₀ t).symm), ?_⟩
  intro t S hs hpc
  let j (z : ℂ) := f (t,z)
  let U := b ⁻¹' j '' S
  have hi : b '' U = j '' S := image_preimage_eq_of_subset (image_subset_iff.mpr hs)
  have hu : IsPreconnected U := by
    rw [← hb.isInducing.isPreconnected_image, hi]
    exact hpc.image j (hf.continuous.comp (continuous_const.prodMk continuous_id)).continuousOn
  have hv : U.Subsingleton := by
    refine tiny hu (fun q r hq hr ↦ ?_)
    obtain ⟨z,-,hz⟩ := hq
    obtain ⟨w,-,hw⟩ := hr
    have hd' : d.symm (t,z) = d.symm (t,w) :=
      h ⟨q,hz.symm⟩ ⟨r,hw.symm⟩ (by simp)
    exact hb.injective (hz.symm.trans ((congrArg e hd').trans hw))
  have hj : (j '' S).Subsingleton := hi ▸ hv.image b
  intro z hz w hw
  exact congrArg Prod.snd (hf.injective (hj (mem_image_of_mem j hz) (mem_image_of_mem j hw)))

assert_standard_axioms direction

end TopologyByExample.FixedPointIndex.ArcAvoidance
