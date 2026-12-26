/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MetricExtension.Graph
import Mathlib.Algebra.Order.Archimedean.Real.Basic
import Mathlib.Data.Set.Finite.Lemmas

/-!
# The bounded path metric

Taking the infimum of all walk lengths together with the constant one avoids any connectedness
assumption. For a finite spectrum it suffices to have checked the edge bounds on walks with a
bounded number of steps.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.MetricExtension.Graph

variable {A V : Type} [MetricSpace A] {G : Graph A V} {x y z : V} {r s : ℝ} {n : ℕ}

/-- Walk lengths, with a fallback value of one. -/
def costs (G : Graph A V) (x y : V) : Set ℝ := {s | s = 1 ∨ ∃ n, G.Walk x y n s}

/-- The path distance truncated at one. -/
def travel (G : Graph A V) (x y : V) : ℝ := sInf (G.costs x y)

private theorem costs_bdd (G : Graph A V) (x y : V) : BddBelow (G.costs x y) := by
  refine ⟨0, ?_⟩
  rintro _ (rfl | ⟨_, p⟩)
  · exact zero_le_one
  exact p.nonneg

/-- A bound from below for all walk lengths and for one is a bound on the distance. -/
theorem le_travel (hr : r ≤ 1) (hw : ∀ ⦃n s⦄, G.Walk x y n s → r ≤ s) :
    r ≤ G.travel x y := by
  apply le_csInf (s := G.costs x y) ⟨1, Or.inl rfl⟩
  rintro _ (rfl | ⟨_, p⟩)
  · exact hr
  exact hw p

/-- Distances in the completion are nonnegative. -/
theorem travel_nonneg (G : Graph A V) (x y : V) : 0 ≤ G.travel x y :=
  le_travel zero_le_one fun _ _ p ↦ p.nonneg

/-- Distances in the completion are at most one. -/
theorem travel_le_one (G : Graph A V) (x y : V) : G.travel x y ≤ 1 :=
  csInf_le (G.costs_bdd x y) (Or.inl rfl)

/-- Each walk gives an upper bound for the distance. -/
theorem travel_le (p : G.Walk x y n s) : G.travel x y ≤ s :=
  csInf_le (G.costs_bdd x y) (Or.inr ⟨n, p⟩)

/-- Reversing walks preserves distance. -/
theorem travel_symm (G : Graph A V) (x y : V) : G.travel x y = G.travel y x :=
  le_antisymm (le_travel (G.travel_le_one _ _) fun _ _ p ↦ travel_le p.reverse)
    (le_travel (G.travel_le_one _ _) fun _ _ p ↦ travel_le p.reverse)

/-- The path distance satisfies the triangle inequality, including between components. -/
theorem travel_triangle (G : Graph A V) (x y z : V) :
    G.travel x z ≤ G.travel x y + G.travel y z := by
  apply sub_le_iff_le_add.mp
  apply le_travel ((sub_le_self _ (G.travel_nonneg y z)).trans (G.travel_le_one x z))
  intro m r p
  rw [sub_le_iff_le_add, add_comm, ← sub_le_iff_le_add]
  apply le_travel ((sub_le_self _ p.nonneg).trans (G.travel_le_one x z))
  exact fun _ _ q ↦ sub_le_iff_le_add'.mpr (travel_le (p.append q))

/-- A uniform separation valid also for spaces with at most one point. -/
theorem exists_separation (A : Type) [MetricSpace A] [Finite A] :
    ∃ δ : ℝ, 0 < δ ∧ δ ≤ 1 ∧ ∀ a b : A, a ≠ b → δ ≤ dist a b := by
  classical
  let f : A × A → ℝ := fun p ↦ dist p.1 p.2
  let s := insert 1 ((Set.range f) ∩ Set.Ioi 0)
  have hs : s.Finite := ((Set.finite_range f).inter_of_left (Set.Ioi 0)).insert 1
  obtain ⟨δ, hδ, hm⟩ := Set.exists_min_image s id hs ⟨1, Or.inl rfl⟩
  refine ⟨δ, ?_, hm 1 (Or.inl rfl), fun a b h ↦ hm _ (Or.inr ⟨⟨(a, b), rfl⟩, dist_pos.mpr h⟩)⟩
  rcases hδ with rfl | h
  · exact zero_lt_one
  exact h.2

/-- A stationary walk is the only way to achieve distance zero. -/
theorem eq_of_travel_eq_zero [Finite A] (h : G.travel x y = 0) : x = y := by
  by_contra hne
  obtain ⟨δ, hδ, h1, hd⟩ := exists_separation A
  apply hδ.not_ge
  rw [← h]
  apply le_travel h1
  intro n s p
  cases p with
  | nil => exact (hne rfl).elim
  | cons he q =>
    obtain ⟨a, b, hab, rfl⟩ := G.spectrum he
    exact (hd a b hab).trans (le_add_of_nonneg_right q.nonneg)

/-- The shortest path metric with distances truncated at one. -/
@[instance_reducible] def metric [Finite A] (G : Graph A V) : MetricSpace V where
  dist := G.travel
  dist_self x := (travel_le (.nil x)).antisymm (G.travel_nonneg x x)
  dist_comm := G.travel_symm
  dist_triangle := G.travel_triangle
  eq_of_dist_eq_zero := eq_of_travel_eq_zero

/-- Graph symmetries preserve the path distance. -/
theorem Aut.travel_eq {σ : Equiv.Perm V} (h : G.Aut σ) (x y : V) :
    G.travel (σ x) (σ y) = G.travel x y := by
  apply le_antisymm
  · apply le_travel (G.travel_le_one _ _)
    exact fun _ _ p ↦ travel_le (p.map σ fun e ↦ (h _ _ _).mpr e)
  apply le_travel (G.travel_le_one _ _)
  intro n s p
  have hinv {x y : V} {r : ℝ} (e : G.Edge x y r) : G.Edge (σ.symm x) (σ.symm y) r := by
    rw [← h, σ.apply_symm_apply, σ.apply_symm_apply]
    exact e
  have p' := p.map σ.symm hinv
  rw [σ.symm_apply_apply, σ.symm_apply_apply] at p'
  exact travel_le p'

/-- A bound depending only on the spectrum suffices for the full edge bound. -/
theorem exists_bound (A : Type) [MetricSpace A] [Finite A] (hd : ∀ a b : A, dist a b ≤ 1) :
    ∃ n : ℕ, ∀ {V : Type} {G : Graph A V}, G.SoundTo n → ∀ ⦃x y r⦄,
      G.Edge x y r → G.travel x y = r := by
  obtain ⟨δ, hδ, _, hmin⟩ := exists_separation A
  obtain ⟨n, hn⟩ := exists_nat_gt (1 / δ)
  refine ⟨n, ?_⟩
  intro V G h x y r he
  obtain ⟨a, b, _, rfl⟩ := G.spectrum he
  apply (travel_le (single he)).antisymm
  apply le_travel (hd a b)
  intro m s p
  by_cases hm : m ≤ n
  · exact h he p hm
  have hmn : (n : ℝ) ≤ m := Nat.cast_le.mpr (not_le.mp hm).le
  exact (hd a b).trans (((div_lt_iff₀ hδ).mp hn).le.trans
    ((mul_le_mul_of_nonneg_right hmn hδ.le).trans (p.lower hmin)))

end TopologyByExample.MetricExtension.Graph
