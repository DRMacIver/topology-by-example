/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BernsteinGroupClosure

/-!
# Unions of increasing systems of analytic functions and subgroups

Closedness under the algebraic and analytic operations survives
a union since every operation uses only finitely many inputs.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.BernsteinGroup

variable {I : Type} [LinearOrder I] [Nonempty I]
  {X Y : I → Set ℝ} {G : I → Set (ℝ → ℝ)}

theorem Stable.union (h : ∀ i, Stable (X i) (G i)) (mx : Monotone X) (mg : Monotone G) :
    Stable (⋃ i, X i) (⋃ i, G i) where
  zero := mem_iUnion.mpr ⟨Classical.arbitrary I, (h _).zero⟩
  sub := by
    intro x hx y hy
    obtain ⟨i, hi⟩ := mem_iUnion.mp hx
    obtain ⟨j, hj⟩ := mem_iUnion.mp hy
    exact mem_iUnion.mpr ⟨max i j, (h _).sub _ (mx (le_max_left _ _) hi) _
      (mx (le_max_right _ _) hj)⟩
  analytic := by
    intro g hg
    obtain ⟨i, hi⟩ := mem_iUnion.mp hg
    exact (h i).analytic g hi
  maps := by
    intro g hg x hx
    obtain ⟨i, hi⟩ := mem_iUnion.mp hg
    obtain ⟨j, hj⟩ := mem_iUnion.mp hx
    exact mem_iUnion.mpr ⟨max i j,
      (h _).maps g (mg (le_max_left _ _) hi) (mx (le_max_right _ _) hj)⟩

omit [Nonempty I] in
theorem disjoint_union (h : ∀ i, Disjoint (X i) (Y i)) (mx : Monotone X)
    (my : Monotone Y) : Disjoint (⋃ i, X i) (⋃ i, Y i) := by
  refine disjoint_left.mpr fun x hx hy ↦ ?_
  obtain ⟨i, hi⟩ := mem_iUnion.mp hx
  obtain ⟨j, hj⟩ := mem_iUnion.mp hy
  exact disjoint_left.mp (h (max i j)) (mx (le_max_left _ _) hi) (my (le_max_right _ _) hj)

theorem Stable.register {Z : Set ℝ} {H : Set (ℝ → ℝ)} (h : Stable Z H)
    {f : ℝ ≃ₜ ℝ} (ha : AnalyticOnNhd ℝ f univ)
    (hi : AnalyticOnNhd ℝ f.symm univ) (hs : f '' Z = Z) :
    Stable Z (insert (f : ℝ → ℝ) (insert (f.symm : ℝ → ℝ) H)) where
  zero := h.zero
  sub := h.sub
  analytic := by
    intro g hg
    rcases hg with rfl | rfl | hg
    · exact ha
    · exact hi
    · exact h.analytic _ hg
  maps := by
    intro g hg
    rcases hg with rfl | rfl | hg
    · exact fun _ hx ↦ hs ▸ mem_image_of_mem f hx
    · intro x hx
      obtain ⟨y, hy, rfl⟩ := show x ∈ f '' Z from hs.symm ▸ hx
      rwa [f.symm_apply_apply]
    · exact h.maps _ hg

end TopologyByExample.BernsteinGroup
