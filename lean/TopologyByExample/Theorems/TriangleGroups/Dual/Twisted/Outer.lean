/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TriangleGroups.Dual.Twisted.Block
public import TopologyByExample.Theorems.TriangleGroups.Dual.Twisted.Weight

/-!
# Eliminating the outer two components

The augmentation and the signed chamber count reduce the first
and last components to untwisted horizontal chains.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

namespace TopologyByExample.TriangleGroups.Dual.Twisted

open OrbitLefschetz Dual.Extension

attribute [local instance] vertexAction edgeAction

variable {G : Type} [Group G] {t : Signature} (R : Resolution G) (r : G →* t.D)
  (L : Surface t) [∀ n, Finite (Orbits G (H R n))]

theorem Surface.sum_onto : Function.Surjective L.sum := by
  intro m
  refine ⟨m • atom (orbitOf L.K (origin t)), ?_⟩
  rw [map_smul, Surface.sum, aug_atom, smul_eq_mul, mul_one]

theorem eliminate_vertices (n)
    (h : Saturated (along R r (1 : Rep t.D ℤ) (n + 2)))
    {m : ℤ} (hm : m ≠ 0) {x y} (he : border R r L n y = m • x) :
    ∃ z, (border R r L n z).1 = x.1 := by
  have hv := congrArg (fun z : Block R L n ↦ across R (n + 2) L.sum z.1) he
  rw [border_v, map_add, vertical_zero L.sum_ends,
    interchange R r _ L.sum_equivariant, add_zero, Prod.smul_fst, map_smul] at hv
  obtain ⟨w, hw⟩ := h m hm _ _ hv
  obtain ⟨z, hz⟩ := vertical_surjective L.sum_onto w
  have hc : across R (n + 2) L.sum (x.1 - along R r L.a₀ (n + 2) z) = 0 := by
    rw [map_sub, interchange R r _ L.sum_equivariant]
    unfold across
    rw [hz, hw, sub_self]
  obtain ⟨b, hb⟩ := vertical_exact L.fill _ hc
  refine ⟨(z, b, 0), ?_⟩
  rw [border_v]
  exact add_eq_of_eq_sub' hb

theorem eliminate_chambers (n)
    (h : Saturated (along R r (1 : Rep t.D ℤ) (n + 1)))
    {m : ℤ} (hm : m ≠ 0) {x y} (he : border R r L (n + 1) y = m • x)
    (h₀ : x.1 = 0) (h₁ : x.2.1 = 0) : ∃ z, border R r L (n + 1) z = x := by
  have hc := congrArg (fun z : Block R L n ↦ z.2.1) (block_cycle R r L n hm he)
  rw [border_e, h₁, map_zero, sub_zero] at hc
  obtain ⟨b, hb⟩ := vertical_exact L.top_cycle x.2.2 hc
  have hv := congrArg (fun z : Block R L (n + 1) ↦ across R (n + 1) L.weight z.2.2) he
  rw [border_c, interchange R r _ L.weight_equivariant, Prod.smul_snd, Prod.smul_snd,
    map_smul, ← hb] at hv
  have hh : across R (n + 1) L.weight (vertical G _ L.top b) = L.size • b :=
    funext fun i ↦ L.weight_top (b i)
  rw [hh, ← mul_smul] at hv
  obtain ⟨w, hw⟩ := h _ (mul_ne_zero hm L.size_pos.ne') b _ hv
  refine ⟨(0, 0, across R (n + 2) L.top w), Prod.ext ?_ (Prod.ext ?_ ?_)⟩
  · rw [border_v, h₀]
    simp
  · rw [border_e, h₁]
    simp only [map_zero, sub_zero]
    exact vertical_zero L.sides_top w
  rw [border_c, ← hb]
  exact (interchange R r _ L.top_equivariant w).symm.trans (congrArg _ hw)

end TopologyByExample.TriangleGroups.Dual.Twisted
