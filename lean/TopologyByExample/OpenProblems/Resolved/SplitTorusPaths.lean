/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.SplitTorus
public import Mathlib.Topology.Covering.AddCircle
public import Mathlib.Topology.Homotopy.Lifting
public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.Analysis.Convex.Contractible
public import Mathlib.Topology.LocallyConstant.Basic

/-!
# Paths in the split torus

The vertical coordinate of a path in the split torus has a local extremum at every parameter,
because near one side of a point, all points are on one side of the leaf or on the leaf. A
continuous function whose values are all attained as local extrema has only countably many values,
and so it is constant. Hence each path runs in one leaf and stays on the same side.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public noncomputable section

open Set Topology Filter

namespace TopologyByExample.OpenProblems.Resolved.SplitTorus

/-- Continuous real functions with countably many values are constant on connected sets. -/
theorem constant_of_countable {X : Type*} [TopologicalSpace X] {S : Set X} (hS : IsPreconnected S)
    {φ : X → ℝ} (hφ : ContinuousOn φ S) {C : Set ℝ} (hC : C.Countable) (h : ∀ x ∈ S, φ x ∈ C)
    {x y : X} (hx : x ∈ S) (hy : y ∈ S) : φ x = φ y := by
  by_contra hne
  wlog hlt : φ x < φ y generalizing x y
  · exact this hy hx (Ne.symm hne) (lt_of_le_of_ne (not_lt.mp hlt) (Ne.symm hne))
  have h1 : Icc (φ x) (φ y) ⊆ C := by
    refine (hS.intermediate_value hx hy hφ).trans ?_
    rintro _ ⟨z, hz, rfl⟩
    exact h z hz
  have h2 := Cardinal.mk_le_aleph0_iff.mpr (hC.mono h1).to_subtype
  rw [Cardinal.mk_Icc_real hlt] at h2
  exact h2.not_gt Cardinal.aleph0_lt_continuum

/-- A continuous function with a local extremum at each point is constant. -/
theorem constant_of_extrema {φ : ℝ → ℝ} (hφ : Continuous φ)
    (h : ∀ r, (∀ᶠ r' in 𝓝 r, φ r ≤ φ r') ∨ ∀ᶠ r' in 𝓝 r, φ r' ≤ φ r) (x y : ℝ) : φ x = φ y := by
  refine constant_of_countable isPreconnected_univ hφ.continuousOn
    (C := (range fun q : ℚ × ℚ ↦ sInf (φ '' Ioo (q.1 : ℝ) q.2)) ∪
      range fun q : ℚ × ℚ ↦ sSup (φ '' Ioo (q.1 : ℝ) q.2))
    ((countable_range _).union (countable_range _)) (fun r _ ↦ ?_) (mem_univ x) (mem_univ y)
  have key {p : ℝ → Prop} (hp : ∀ᶠ r' in 𝓝 r, p r') :
      ∃ a b : ℚ, r ∈ Ioo (a : ℝ) b ∧ ∀ r' ∈ Ioo (a : ℝ) b, p r' := by
    obtain ⟨a, b, hr, hab⟩ := mem_nhds_iff_exists_Ioo_subset.mp hp
    obtain ⟨a', h1, h2⟩ := exists_rat_btwn hr.1
    obtain ⟨b', h3, h4⟩ := exists_rat_btwn hr.2
    exact ⟨a', b', ⟨h2, h3⟩, fun r' hr' ↦ hab ⟨h1.trans hr'.1, hr'.2.trans h4⟩⟩
  rcases h r with h | h
  · obtain ⟨a, b, hr, hab⟩ := key h
    refine Or.inl ⟨(a, b), IsLeast.csInf_eq ⟨mem_image_of_mem φ hr, ?_⟩⟩
    rintro _ ⟨r', hr', rfl⟩
    exact hab r' hr'
  · obtain ⟨a, b, hr, hab⟩ := key h
    refine Or.inr ⟨(a, b), IsGreatest.csSup_eq ⟨mem_image_of_mem φ hr, ?_⟩⟩
    rintro _ ⟨r', hr', rfl⟩
    exact hab r' hr'

/-- Lifts of real functions with values in the circle. -/
theorem exists_lift {φ : ℝ → UnitAddCircle} (hφ : Continuous φ) (h0 : φ 0 = 0) :
    ∃ ψ : ℝ → ℝ, Continuous ψ ∧ ψ 0 = 0 ∧ ∀ r, (ψ r : UnitAddCircle) = φ r := by
  obtain ⟨F, ⟨h1, h2⟩, -⟩ := (AddCircle.isCoveringMap_coe (1 : ℝ)).existsUnique_continuousMap_lifts
    ⟨φ, hφ⟩ 0 0 (by rw [ContinuousMap.coe_mk, h0, AddCircle.coe_zero])
  exact ⟨F, F.continuous, h1, fun r ↦ congrFun h2 r⟩

/-- Paths run in the leaves. -/
theorem exists_path {α : ℝ} {c : ℝ → Pt α} (hc : Continuous c) :
    ∃ θ : ℝ → ℝ, Continuous θ ∧ θ 0 = 0 ∧ ∀ r, c r = pt α ((c 0).1 + vec α (θ r)) (c 0).2 := by
  have hp : Continuous fun r ↦ (c r).1 - (c 0).1 :=
    (continuous_proj.comp hc).sub continuous_const
  obtain ⟨s, hs, hs0, hsr⟩ := exists_lift hp.fst (by simp)
  obtain ⟨b, hb, hb0, hbr⟩ := exists_lift hp.snd (by simp)
  let t (r : ℝ) : ℝ := b r - α * s r
  have ht : Continuous t := hb.sub (continuous_const.mul hs)
  have hr (r : ℝ) : (c r).1 = (c 0).1 + vec α (s r) + up (t r) := by
    rw [add_assoc, ← sub_eq_iff_eq_add']
    refine Prod.ext ?_ ?_
    · change _ = (s r : UnitAddCircle) + 0
      rw [add_zero, hsr]
    · change _ = ((α * s r : ℝ) : UnitAddCircle) + ((b r - α * s r : ℝ) : UnitAddCircle)
      rw [← AddCircle.coe_add, add_sub_cancel, hbr]
  have key (r : ℝ) : ∀ᶠ r' in 𝓝 r, ∃ x, 0 ≤ x ∧ t r' - t r = sg (c r).2 * x ∧
      (x = 0 → (c r').2 = (c r).2) := by
    have h1 : ∀ᶠ r' in 𝓝 r, c r' ∈ box α (c r).1 (c r).2 (1 / 8) :=
      hc.continuousAt ((isOpen_box _ _ _).mem_nhds (mem_box _ _ (by norm_num)))
    have h2 : ∀ᶠ r' in 𝓝 r, |s r' - s r| < 1 / 8 := by
      have := Metric.continuousAt_iff'.mp (hs.continuousAt (x := r)) (1 / 8) (by norm_num)
      simpa [Real.dist_eq] using this
    have h3 : ∀ᶠ r' in 𝓝 r, |t r' - t r| < 1 / 8 := by
      have := Metric.continuousAt_iff'.mp (ht.continuousAt (x := r)) (1 / 8) (by norm_num)
      simpa [Real.dist_eq] using this
    filter_upwards [h1, h2, h3] with r' h1 h2 h3
    obtain ⟨s', x, h4, h5, h6, h7, h8⟩ := h1
    refine ⟨x, h5, ?_, h8⟩
    have h9 : vec α (s r' - s r - s') + up (t r' - t r - sg (c r).2 * x) = 0 := by
      rw [hr r', hr r, add_assoc, add_assoc, add_assoc, add_assoc] at h7
      have := add_left_cancel h7
      simp only [map_sub]
      rw [← sub_eq_zero.mpr this]
      abel
    have h10 : |sg (c r).2 * x| < 1 / 8 := by
      rwa [abs_mul, abs_sg, one_mul, abs_of_nonneg h5]
    have h11 := small (by
      linarith [abs_sub (s r' - s r) s', abs_sub (t r' - t r) (sg (c r).2 * x)]) h9
    linarith [h11.2]
  have ht0 (r : ℝ) : t r = 0 := by
    rw [constant_of_extrema ht (fun r ↦ ?_) r 0]
    · change b 0 - α * s 0 = 0
      rw [hs0, hb0]
      ring
    · rcases h : (c r).2 with _ | _
      · refine Or.inr ((key r).mono fun r' ⟨x, h1, h2, _⟩ ↦ ?_)
        rw [h, sg] at h2
        linarith
      · refine Or.inl ((key r).mono fun r' ⟨x, h1, h2, _⟩ ↦ ?_)
        rw [h, sg] at h2
        linarith
  have hi : IsLocallyConstant fun r ↦ (c r).2 := by
    refine (IsLocallyConstant.iff_eventually_eq _).mpr fun r ↦ (key r).mono ?_
    rintro r' ⟨x, -, h2, h3⟩
    refine h3 ?_
    rw [ht0, ht0, sub_self] at h2
    have := congrArg abs h2
    rw [abs_mul, abs_sg, one_mul, abs_zero] at this
    exact abs_eq_zero.mp this.symm
  refine ⟨s, hs, hs0, fun r ↦ Prod.ext ?_ (hi.apply_eq_of_preconnectedSpace r 0)⟩
  rw [hr r, ht0, map_zero, add_zero]
  rfl

/-- Continuous maps carry leaves to leaves. -/
theorem exists_leaf_map {α : ℝ} {f : Pt α → Pt α} (hf : Continuous f) (z : T) (i : Bool) :
    ∃ θ : ℝ → ℝ, Continuous θ ∧ θ 0 = 0 ∧ ∀ s, f (pt α (z + vec α s) i) =
      pt α ((f (pt α z i)).1 + vec α (θ s)) (f (pt α z i)).2 := by
  obtain ⟨θ, h1, h2, h3⟩ := exists_path (hf.comp (continuous_leaf z i))
  refine ⟨θ, h1, h2, fun s ↦ ?_⟩
  have h4 := h3 s
  simp only [Function.comp_apply, map_zero, add_zero] at h4
  exact h4

end TopologyByExample.OpenProblems.Resolved.SplitTorus
