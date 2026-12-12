/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RationalAffinePlaneCoLineSpace
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
import all TopologyByExample.Spaces.RationalAffinePlaneCoLineSpace

/-!
# Countably many homeomorphisms of the rational co-line plane

A homeomorphism fixing the vertices of the unit square preserves the three families of
parallel lines given by the two coordinates and their difference. Its coordinate functions
therefore come from a single additive map on the rationals fixing one.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5701

open TopologyByExample.Spaces.RationalAffinePlaneCoLineSpace Set

attribute [local instance] planeTopology

private theorem exists_outside (p q : Plane) : ∃ r, r ∉ spanLine p q := by
  by_contra! h
  have h₁ := affineSpan_pair_eq_of_mem_of_mem_of_ne (h (0, 0)) (h (1, 0))
    (show ((0, 0) : Plane) ≠ (1, 0) by simp)
  have h₂ : (0, 1) ∈ spanLine 0 (1, 0) := by
    change ((0, 1) : Plane) ∈ line[ℚ, ((0, 0) : Plane), (1, 0)]
    rw [h₁]
    exact h _
  rw [← horizontal_line] at h₂
  simp [horizontal] at h₂

private theorem map_line (e : Plane ≃ₜ Plane) {p q r : Plane}
    (hne : p ≠ q) (hr : r ∈ spanLine p q) : e r ∈ spanLine (e p) (e q) := by
  obtain ⟨s, hs⟩ := exists_outside p q
  have hi : (spanLine p q).Infinite := by
    apply (Set.infinite_range_of_injective (AffineMap.lineMap_injective ℚ hne)).mono
    rintro _ ⟨t, rfl⟩
    exact AffineMap.lineMap_mem_affineSpan_pair t p q
  obtain ⟨_, ⟨a, b, rfl⟩, he⟩ := image_line_subset e ⟨p, q, rfl⟩ hi hs
  have h₁ := affineSpan_pair_eq_of_mem_of_mem_of_ne
    (he (mem_image_of_mem e (left_mem_affineSpan_pair ℚ p q)))
    (he (mem_image_of_mem e (right_mem_affineSpan_pair ℚ p q))) (e.injective.ne hne)
  change e r ∈ line[ℚ, e p, e q]
  rw [h₁]
  exact he (mem_image_of_mem e hr)

private theorem preserves_level (e : Plane ≃ₜ Plane) (h0 : e 0 = 0)
    (d : Plane →ₗ[ℚ] ℚ) (a : Plane) (ha : a ≠ 0) (hea : e a = a)
    (hker : ∀ x, d x = 0 ↔ x ∈ spanLine 0 a) {p q : Plane}
    (h : d p = d q) : d (e p) = d (e q) := by
  have zero (f : Plane ≃ₜ Plane) (hf : f 0 = 0) (hf' : f a = a) (x : Plane) (hx : d x = 0) :
      d (f x) = 0 := by
    apply (hker _).2
    simpa only [hf, hf'] using map_line f ha.symm ((hker _).1 hx)
  by_contra hn
  have hne : e p ≠ e q := fun he ↦ hn (congrArg d he)
  let t := -d (e p) / (d (e q) - d (e p))
  let r := AffineMap.lineMap (e p) (e q) t
  have hr : d r = 0 := by
    dsimp [r, t]
    rw [AffineMap.lineMap_apply_module', map_add, map_smul, map_sub, smul_eq_mul,
      div_mul_cancel₀ _ (sub_ne_zero.mpr (Ne.symm hn)), neg_add_cancel]
  have h' := zero e.symm (e.symm_apply_eq.mpr h0.symm) (e.symm_apply_eq.mpr hea.symm) r hr
  have hr' : e.symm r ∈ line[ℚ, p, q] := by
    change e.symm r ∈ spanLine p q
    simpa only [e.symm_apply_apply, r] using
      map_line e.symm hne (AffineMap.lineMap_mem_affineSpan_pair t (e p) (e q))
  obtain ⟨u, hu⟩ := mem_affineSpan_pair_iff_exists_lineMap_eq.1 hr'
  rw [← hu, AffineMap.lineMap_apply_module', map_add, map_smul, map_sub, ← h,
    sub_self, smul_zero, zero_add] at h'
  exact hn ((zero e h0 hea p h').trans (zero e h0 hea q (h.symm.trans h')).symm)

private theorem fixes (e : Plane ≃ₜ Plane) (h0 : e 0 = 0)
    (h1 : e (1, 0) = (1, 0)) (h2 : e (0, 1) = (0, 1)) (h3 : e (1, 1) = (1, 1))
    (p : Plane) : e p = p := by
  let f (x : ℚ) := (e (x, 0)).1
  let g (y : ℚ) := (e (0, y)).2
  have hx (x y : ℚ) : (e (x, y)).1 = f x := by
    apply preserves_level e h0 (LinearMap.fst ℚ ℚ ℚ) (0, 1) (by simp) h2 _ (p := (x, y))
      (q := (x, 0)) rfl
    rintro ⟨a, b⟩
    rw [← vertical_line]
    simp [vertical, eq_comm]
  have hy (x y : ℚ) : (e (x, y)).2 = g y := by
    apply preserves_level e h0 (LinearMap.snd ℚ ℚ ℚ) (1, 0) (by simp) h1 _ (p := (x, y))
      (q := (0, y)) rfl
    rintro ⟨a, b⟩
    rw [← horizontal_line]
    simp [horizontal, eq_comm]
  have hsub (x y : ℚ) : f x - g y = f (x - y) := by
    have hg : g 0 = 0 := congrArg Prod.snd h0
    have hd (z : Plane) : (LinearMap.fst ℚ ℚ ℚ - LinearMap.snd ℚ ℚ ℚ) z = 0 ↔
        z ∈ spanLine 0 (1, 1) := by
      rcases z with ⟨a, b⟩
      change a - b = 0 ↔ ((a, b) : Plane) ∈ line[ℚ, (0 : Plane), (1, 1)]
      rw [mem_affineSpan_pair_iff_exists_lineMap_eq]
      simp [AffineMap.lineMap_apply_module', Prod.smul_mk, sub_eq_zero]
    have h := preserves_level e h0 _ (1, 1) (by simp) h3 hd
      (p := (x, y)) (q := (x - y, 0)) (sub_zero _).symm
    change (e (x, y)).1 - (e (x, y)).2 = (e (x - y, 0)).1 - (e (x - y, 0)).2 at h
    rwa [hx, hy, hx, hy, hg, sub_zero] at h
  have hf : f 0 = 0 := congrArg Prod.fst h0
  have fg (x : ℚ) : f x = g x := sub_eq_zero.mp (by simpa [hf] using hsub x x)
  let F : ℚ →+ ℚ := {
    toFun := f
    map_zero' := hf
    map_add' := fun x y ↦ by
      have h := hsub (x + y) y
      rwa [add_sub_cancel_right, ← fg, sub_eq_iff_eq_add] at h }
  have hF : F 1 = 1 := congrArg Prod.fst h1
  have hf' (x : ℚ) : f x = x := by
    change F x = x
    simpa [smul_eq_mul, hF] using map_rat_smul F x (1 : ℚ)
  rcases p with ⟨x, y⟩
  exact Prod.ext ((hx x y).trans (hf' x)) ((hy x y).trans ((fg y).symm.trans (hf' y)))

/-- The rational co-line plane has countably many homeomorphisms. -/
theorem countableHomeomorphismGroup :
    CountableHomeomorphismGroup Spaces.RationalAffinePlaneCoLineSpace.Space := by
  apply (Homeomorph.countableHomeomorphismGroup_iff equivPlane).2
  let eval (e : Plane ≃ₜ Plane) := (e 0, e (1, 0), e (0, 1), e (1, 1))
  suffices Function.Injective eval from ⟨this.countable⟩
  intro e f he
  obtain ⟨h0, h1, h2, h3⟩ := by simpa only [eval, Prod.mk.injEq] using he
  apply Homeomorph.ext
  intro p
  exact f.symm_apply_eq.mp (fixes (e.trans f.symm)
    (f.symm_apply_eq.mpr h0) (f.symm_apply_eq.mpr h1) (f.symm_apply_eq.mpr h2)
    (f.symm_apply_eq.mpr h3) p)

end TopologyByExample.OpenProblems.Solutions.TbeOp5701
