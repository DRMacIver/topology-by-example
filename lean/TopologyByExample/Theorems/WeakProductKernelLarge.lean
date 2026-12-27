/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.WeakProductKernelCountable

/-!
# Solving an uncountable family by cardinal induction

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.WeakProduct

namespace Kernel

open Patrakeev
open Cardinal hiding univ

variable {X : Type} [TopologicalSpace X] {U : X → Set X} {Y : Set X} {κ : Cardinal.{0}}

theorem large (M : Network U) (ho : ∀ x, IsOpen (U x)) (hk : ℵ₀ < κ)
    (ih : ∀ μ < κ, ℵ₀ ≤ μ → CanSolve U μ) : CanSolve U κ := by
  intro Y hy R hr
  let J := κ.ord.ToType
  have hj : #J = κ := mk_ord_toType κ
  obtain ⟨T, ht⟩ := table X J
  let K (i : J) := max ℵ₀ #(Iio i)
  have low (i : J) : ℵ₀ ≤ K i := le_max_left _ _
  have high (i : J) : K i < κ := max_lt hk
    ((mk_Iio_lt i (by simp [J])).trans_eq hj)
  have mono : Monotone K := fun _ _ h ↦ max_le_max le_rfl
    (mk_le_mk_of_subset (Iio_subset_Iio h))
  let work : Tasks J X := fun i d ↦ {T R i} ∪ collect M.net (⋃ j, d j)
  have step (i : J) (d : ↥(Iio i) → Set X) (hd : ∀ j, #(d j) ≤ K j) :
      ∃ E ⊆ Y \ covered U (⋃ j, d j), #E ≤ K i ∧ IsClosedDiscrete E ∧
        solves U (Y \ covered U (⋃ j, d j)) (work i d) E := by
    apply ih _ (high i) (low i) _ (hy.sdiff (open_covered ho _))
    have ht : #({T R i} : Set (Set X)) ≤ K i :=
      (mk_singleton _).le.trans (one_le_aleph0.trans (low i))
    refine request_bound M (low i) ht (total (low i) (le_max_right _ _) fun j ↦ ?_)
    exact (hd j).trans (mono (le_of_lt j.property))
  obtain ⟨D, hd, hs⟩ := build work step
  have hl : Limits U D := by
    apply limits M hy hd
    intro S hS _ _ i hi P hp
    exact solve_on hS hi (hs i) P (Or.inr hp)
  refine ⟨⋃ i, D i, iUnion_subset fun i x hx ↦ (hd.fresh i hx).1,
    total hk.le hj.le (fun i ↦ (hd.small i).trans (high i).le), discrete hd ho hl, ?_⟩
  intro P hp
  obtain ⟨i, rfl⟩ := ht R (hr.trans_eq hj.symm) hp
  exact solve_all (hs i) _ (Or.inl (mem_singleton _))

theorem all_sizes [T1Space X] (M : Network U) (ho : ∀ x, IsOpen (U x)) :
    ∀ μ : Cardinal.{0}, ℵ₀ ≤ μ → CanSolve U μ := by
  intro μ
  induction μ using WellFoundedLT.induction with
  | ind μ ih =>
    intro hm
    rcases hm.eq_or_lt with rfl|hlt
    · exact countable M ho
    exact large M ho hlt ih

end Kernel

end TopologyByExample.WeakProduct
