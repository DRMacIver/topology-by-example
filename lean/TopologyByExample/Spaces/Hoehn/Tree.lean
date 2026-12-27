/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Hoehn.Limit
public import TopologyByExample.Theorems.Consolidated.TreeLike
public import Mathlib.Combinatorics.SimpleGraph.Star
import Mathlib.Tactic.Linarith

/-!
# Tree refinements for coordinate stars

A coordinate star is homeomorphic to the geometric realization of the
corresponding finite tree. We drop the barycentric coordinate of the hub,
which is determined by the other coordinates.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.Hoehn

open OdSpace TreeLike SimpleGraph

namespace CoordinateStar

variable {m : ℕ}

/-- Forget the coordinate of the hub. -/
def forgetHub (x : Realization (starGraph (none : Option (Fin m)))) : Star m :=
  ⟨fun i ↦ ⟨x.val (some i), nonneg_of_mem_realization x.property _,
      le_one_of_mem_realization x.property _⟩, by
    intro i j hi hj
    obtain ⟨a, b, hab, hs⟩ := x.property.2.2
    have h₁ : some i = a ∨ some i = b := by
      by_contra! hn
      exact hi (Subtype.ext (hs _ hn.1 hn.2))
    have h₂ : some j = a ∨ some j = b := by
      by_contra! hn
      exact hj (Subtype.ext (hs _ hn.1 hn.2))
    rw [starGraph_adj] at hab
    rcases hab with rfl | ⟨_, rfl | rfl⟩ <;> simp at h₁ h₂ <;>
      exact Option.some.inj (h₁.trans h₂.symm)⟩

@[fun_prop] theorem continuous_forgetHub : Continuous (forgetHub (m := m)) := by
  exact (continuous_pi fun i ↦
    ((continuous_apply (some i)).comp continuous_subtypeVal).subtype_mk _).subtype_mk _

theorem injective_forgetHub : Injective (forgetHub (m := m)) := by
  intro x y he
  have h (i : Fin m) : x.val (some i) = y.val (some i) :=
    congrArg (fun z : Star m ↦ (z.val i).val) he
  apply Subtype.ext
  funext v
  cases v with
  | some i => exact h i
  | none =>
    have hx := sum_eq_one_of_mem_realization x.property
    have hy := sum_eq_one_of_mem_realization y.property
    rw [Fintype.sum_option] at hx hy
    simp only [h] at hx
    exact add_right_cancel (hx.trans hy.symm)

theorem surjective_forgetHub [NeZero m] : Surjective (forgetHub (m := m)) := by
  intro x
  obtain ⟨i, r, hr, rfl⟩ := exists_leg x
  have h : (starGraph (none : Option (Fin m))).Adj none (some i) :=
    starGraph_center_adj (by simp)
  refine ⟨⟨_, segPoint_mem_realization h (t := r / 2) (by linarith [hr.1])
    (by linarith [hr.2])⟩, ?_⟩
  apply Subtype.ext
  funext j
  apply Subtype.ext
  rw [leg_apply _ _ hr]
  change segPoint none (some i) (r / 2) (some j) = _
  split_ifs with he
  · rw [he, segPoint_apply_right (by simp)]
  · exact segPoint_apply_of_ne (by simp) (by simpa) _

/-- Identification of the geometric star with the coordinate model. -/
def homeomorph (m : ℕ) [NeZero m] :
    Realization (starGraph (none : Option (Fin m))) ≃ₜ Star m :=
  Continuous.homeoOfEquivCompactToT2
    (f := Equiv.ofBijective forgetHub ⟨injective_forgetHub, surjective_forgetHub⟩)
    continuous_forgetHub

/-- The coordinate star has finite tree covers refining any finite open cover. -/
theorem tree_covers (m : ℕ) [NeZero m] : HasTreeCovers (Star m) :=
  hasTreeCovers_of_homeomorph (homeomorph m) (hasTreeCovers_realization (isTree_starGraph _))

end CoordinateStar

/-- The inverse-limit example has finite tree refinements. -/
theorem tree_refinements : HasTreeRefinements Space :=
  hasTreeRefinements_limit (X := fun _ ↦ T) system fold_surjective
    (fun _ ↦ CoordinateStar.tree_covers _)

end TopologyByExample.Hoehn
