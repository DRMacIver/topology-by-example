/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.GroupTheory.Subgroup.Centralizer
public import Mathlib.Data.Set.Countable
import Mathlib.Algebra.Group.Commute.Basic
import TopologyByExample.Theorems.TinyBundle071

/-!
# Adjoining an element whose powers avoid a subgroup

A countable subgroup disjoint from a kernel can be enlarged if every
nonzero power of the new generator avoids its image. A centralizing
condition keeps this operation available at the next step.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.HereditaryNss

open Set Topology Filter Function

variable {G B : Type} [Group G] [Group B]

/-- Normal form for adjoining one commuting element. -/
theorem adjoin_form (D : Subgroup G) {x : G} (hc : ∀ y ∈ D, Commute x y)
    {g : G} (hg : g ∈ Subgroup.closure (insert x (D : Set G))) :
    ∃ y ∈ D, ∃ k : ℤ, y * x ^ k = g := by
  induction hg using Subgroup.closure_induction with
  | mem g hg =>
    rcases hg with rfl | h
    · exact ⟨1, D.one_mem, 1, by simp⟩
    · exact ⟨g, h, 0, by simp⟩
  | one => exact ⟨1, D.one_mem, 0, by simp⟩
  | mul _ _ _ _ hg hh =>
    obtain ⟨y, hy, i, rfl⟩ := hg
    obtain ⟨z, hz, j, rfl⟩ := hh
    refine ⟨y * z, D.mul_mem hy hz, i + j, ?_⟩
    rw [zpow_add, ((hc z hz).zpow_left i).mul_mul_mul_comm]
  | inv _ _ hg =>
    obtain ⟨y, hy, i, rfl⟩ := hg
    exact ⟨y⁻¹, D.inv_mem hy, -i, by rw [zpow_neg, ((hc y hy).zpow_left i).symm.mul_inv]⟩

/-- Enlarge a countable subgroup while preserving trivial intersection
with the kernel. -/
theorem enlarge (q : G →* B) (D : Subgroup G) {x : G}
    (hd : (D : Set G).Countable) (he : ∀ y ∈ D, q y = 1 → y = 1)
    (hc : ∀ y ∈ D, Commute x y)
    (hx : ∀ k : ℤ, k ≠ 0 → q x ^ k ∉ q '' (D : Set G)) :
    let H := Subgroup.closure (insert x (D : Set G))
    (H : Set G).Countable ∧ ∀ g ∈ H, q g = 1 → g = 1 := by
  refine ⟨SatD.countable_closure_subgroup (hd.insert _), fun g hg h ↦ ?_⟩
  obtain ⟨y, hy, k, rfl⟩ := adjoin_form D hc hg
  rw [map_mul, map_zpow] at h
  have hk : k = 0 := by
    by_contra hn
    exact hx k hn ⟨y⁻¹, D.inv_mem hy, by rw [map_inv, inv_eq_of_mul_eq_one_right h]⟩
  rw [hk, zpow_zero, mul_one] at h ⊢
  exact he y hy h

end TopologyByExample.HereditaryNss
