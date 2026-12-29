/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TriangleGroups.Dual.Twisted.Block
public import TopologyByExample.Theorems.TriangleGroups.Dual.Twisted.Project

/-!
# Eliminating the middle component

When the vertex component is zero the edge coefficients are cycles.
An averaged projection to surface homology supplies a horizontal
boundary for a nonzero multiple of their classes. Saturation then
gives a lift, leaving only boundaries inside the surface.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

namespace TopologyByExample.TriangleGroups.Dual.Twisted

open OrbitLefschetz Dual.Extension

variable {G : Type} [Group G] {t : Signature} (R : Resolution G) (r : G →* t.D)
  (L : Surface t) [∀ n, Finite (Orbits G (H R n))]

theorem edge_cycles (n) {m : ℤ} (hm : m ≠ 0) {x y}
    (he : border R r L (n + 1) y = m • x) (h₀ : x.1 = 0) :
    ∃ z, across R (n + 2) L.inc z = x.2.1 := by
  have hc := congrArg Prod.fst (block_cycle R r L n hm he)
  rw [border_v, h₀, map_zero, zero_add, Prod.fst_zero] at hc
  exact vertical_exact (p := L.inc) (fun w hw ↦ ⟨⟨w, hw⟩, rfl⟩) _ hc

theorem edge_primitive (n) (h : Saturated (along R r L.action (n + 2)))
    {m : ℤ} (hm : m ≠ 0) {x y} (he : border R r L (n + 1) y = m • x)
    {z} (hz : across R (n + 2) L.inc z = x.2.1) :
    ∃ u w, across R (n + 2) L.bound w = z - along R r L.zAct (n + 2) u := by
  obtain ⟨k, f, hk, hf, hπ, hb⟩ := L.edge_projection
  have hv := congrArg (fun a : Block R L (n + 1) ↦ across R (n + 2) f a.2.1) he
  rw [border_e, map_sub, vertical_zero hb, zero_sub, interchange R r _ hf, Prod.smul_snd,
    Prod.smul_fst, map_smul, ← hz, across_multiple R _ hπ, ← mul_smul, ← map_neg] at hv
  obtain ⟨b, he⟩ := h _ (mul_ne_zero hm hk.ne') _ _ hv
  obtain ⟨u, hu⟩ := vertical_surjective L.onto b
  have hπ' : across R (n + 2) L.π (z - along R r L.zAct (n + 2) u) = 0 := by
    rw [map_sub, interchange R r _ L.π_equivariant]
    unfold across
    rw [hu, he, sub_self]
  exact ⟨u, vertical_exact (fun v ↦ (L.π_zero v).mp) _ hπ'⟩

theorem eliminate_edges (n) (h : Saturated (along R r L.action (n + 2)))
    {m : ℤ} (hm : m ≠ 0) {x y} (he : border R r L (n + 1) y = m • x)
    (h₀ : x.1 = 0) : ∃ u, (border R r L (n + 1) u).1 = 0 ∧
      (border R r L (n + 1) u).2.1 = x.2.1 := by
  obtain ⟨z, hz⟩ := edge_cycles R r L n hm he h₀
  obtain ⟨u, w, hw⟩ := edge_primitive R r L n h hm he hz
  refine ⟨(0, -across R (n + 3) L.inc u, w), ?_, ?_⟩
  · rw [border_v]
    simp only [map_zero, zero_add, map_neg]
    rw [vertical_zero L.ends_inc, neg_zero]
  rw [border_e]
  simp only [map_neg, sub_neg_eq_add]
  rw [← interchange R r _ L.inc_equivariant, ← across_comp R _ L.inc_bound, hw,
    map_sub, sub_add_cancel, hz]

end TopologyByExample.TriangleGroups.Dual.Twisted
