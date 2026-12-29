/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointSweep.Grid
public import TopologyByExample.Theorems.FixedPointSweep.Projection
public import TopologyByExample.Theorems.FixedPointSweep.RuleLipschitz
import Mathlib.Topology.Baire.Lemmas
import Mathlib.Topology.Baire.CompleteMetrizable
import Mathlib.Tactic.Abel

/-!
# Generic fibres avoid seams in finite affine selections

Distinct affine rules agree only on a proper affine subspace.
Its image lies in another proper affine subspace. Avoiding all
these images ensures that even locally only one rule can occur
at a prescribed value.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology Module

namespace TopologyByExample.FixedPointIndex.Sweep

variable {X : Type*} [NormedAddCommGroup X] [NormedSpace ℝ X] [FiniteDimensional ℝ X]

theorem miss_equality (a b : (X →ₗ[ℝ] X) × X) :
    ∃ U : Set X, IsOpen U ∧ Dense U ∧ ∀ x, a.1 x + a.2 ∈ U →
      a.1 x + a.2 = b.1 x + b.2 → a = b := by
  by_cases he : a.1 = b.1
  · refine ⟨univ, isOpen_univ, dense_univ, fun x _ e ↦ Prod.ext he ?_⟩
    rw [he] at e
    exact add_left_cancel e
  by_cases h : ∃ x, a.1 x + a.2 = b.1 x + b.2
  · obtain ⟨x, hx⟩ := h
    let M := LinearMap.ker (a.1 - b.1)
    have hl : finrank ℝ M < finrank ℝ X := by
      apply M.finrank_le.lt_of_ne
      intro h
      have ht : M = ⊤ := Submodule.eq_top_of_finrank_eq h
      apply he
      exact sub_eq_zero.mp (LinearMap.ker_eq_top.mp ht)
    obtain ⟨ho, hd⟩ := generic_miss (a.1 x + a.2) ((Submodule.finrank_map_le a.1 M).trans_lt hl)
    refine ⟨_, ho, hd, fun y hy e ↦ (hy ?_).elim⟩
    refine ⟨y - x, ?_, ?_⟩
    · change (a.1 - b.1) (y - x) = 0
      rw [LinearMap.sub_apply, sub_eq_zero, map_sub, map_sub]
      have eq := congrArg₂ (· - ·) e hx
      simpa only [add_sub_add_right_eq_sub] using eq
    · rw [map_sub, add_sub_add_right_eq_sub]
  exact ⟨univ, isOpen_univ, dense_univ, fun x _ e ↦ (h ⟨_, e⟩).elim⟩

variable {m : ℕ} {f : E m → E m} {U : Set (E m)}

theorem Rules.seams (h : Rules U f) (hc : Continuous f) :
    ∃ G : Set (E m), IsOpen G ∧ Dense G ∧
      ∀ x ∈ interior U, f x ∈ G → AffineAt f x := by
  obtain ⟨F, hF, h⟩ := h
  let := hF.to_subtype
  choose V ho hd hv using (fun ab : F × F ↦ miss_equality ab.1.val ab.2.val)
  refine ⟨_, isOpen_iInter_of_finite ho, dense_iInter_of_isOpen ho hd, ?_⟩
  intro x hx hg
  obtain ⟨a, ha, he⟩ := h x (interior_subset hx)
  refine ⟨a.1, a.2, ?_⟩
  filter_upwards [mem_interior_iff_mem_nhds.mp hx, Rules.eventually_same hF hc x] with y hy h'
  obtain ⟨b, hb, e⟩ := h y hy
  have hba : a = b := hv (⟨a, ha⟩, ⟨b, hb⟩) x
    (he ▸ mem_iInter.mp hg _) (he.symm.trans (h' b hb e))
  exact hba.symm ▸ e

theorem Rules.generic_fibre (h : Rules U f) (hc : Continuous f) :
    ∃ G : Set (E m), IsOpen G ∧ Dense G ∧ ∀ y ∈ G,
      {x ∈ U | f x = y}.Finite ∧ ∀ x ∈ interior U, f x = y → AffineAt f x := by
  obtain ⟨V, ho, hd, hv⟩ := h.seams hc
  obtain ⟨W, hw, hw', hf⟩ := projection_finite (h.graph (flats_all U))
    (LinearMap.snd ℝ (E m) (E m)) le_rfl
  refine ⟨V ∩ W, ho.inter hw, hd.inter_of_isOpen_left hw' ho, fun y hy ↦ ⟨?_, ?_⟩⟩
  · apply ((hf y hy.2).image Prod.fst).subset
    rintro x ⟨hx, e⟩
    exact ⟨(x, f x), ⟨mem_image_of_mem _ hx, e⟩, rfl⟩
  · rintro x hx rfl
    exact hv x hx hy.1

end TopologyByExample.FixedPointIndex.Sweep
