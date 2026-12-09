/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Definitions
public import TopologyByExample.Theorems.CompactHausdorffProperties

/-!
# A Lindelöf consequence of countable tightness in a pointwise function space

Given an open cover, choose for each point a function vanishing there and equal to one
outside its covering open set. Finite products converge pointwise to zero. A countable
subfamily with zero in its closure determines a countable subcover.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

public section

open Set Topology Filter
open scoped BigOperators

namespace TopologyByExample.OpenProblems.Solutions

/-- Countable tightness of the real pointwise function space of a completely regular space
implies the Lindelöf property of the domain. -/
theorem lindelofSpace_of_countablyTight_cp {X : Type*} [TopologicalSpace X]
    [CompletelyRegularSpace X] (h : CountablyTightSpace (CpSpace X)) : LindelofSpace X := by
  classical
  refine ⟨isLindelof_iff_countable_subcover.mpr ?_⟩
  intro ι U hU hcover
  choose i hi using fun x : X ↦ mem_iUnion.mp (hcover (mem_univ x))
  choose g hg hzero hone using fun x : X ↦
    CompletelyRegularSpace.completely_regular_isOpen x (U (i x)) (hU _) (hi x)
  let F (s : Finset X) : CpSpace X :=
    ⟨fun y ↦ ∏ x ∈ s, (g x y : ℝ), by fun_prop (disch := aesop)⟩
  let z : CpSpace X := ⟨fun _ ↦ 0, continuous_const⟩
  have hz : Tendsto F atTop (𝓝 z) := by
    apply tendsto_subtype_rng.mpr
    refine tendsto_pi_nhds.mpr fun x ↦ ?_
    apply tendsto_const_nhds.congr'
    filter_upwards [eventually_ge_atTop ({x} : Finset X)] with s hs
    change (0 : ℝ) = ∏ y ∈ s, (g y x : ℝ)
    exact (Finset.prod_eq_zero (hs (Finset.mem_singleton_self x)) (by simp [hzero x])).symm
  obtain ⟨C, hC, hCc, hzC⟩ := h.out (range F) z
    (mem_closure_of_tendsto hz (Eventually.of_forall mem_range_self))
  choose s hs using fun c : C ↦ hC c.property
  have : Countable C := hCc.to_subtype
  let J : Set ι := ⋃ c : C, i '' (s c : Set X)
  refine ⟨J, countable_iUnion (fun c ↦ (s c).finite_toSet.countable.image _), ?_⟩
  intro y _
  by_contra hn
  have hout (c : C) (x : X) (hx : x ∈ s c) : y ∉ U (i x) := fun hy ↦
    hn (mem_iUnion₂.mpr ⟨i x, mem_iUnion.mpr ⟨c, mem_image_of_mem _ hx⟩, hy⟩)
  have he : Continuous (fun f : CpSpace X ↦ f.val y) :=
    (continuous_apply y).comp continuous_subtypeVal
  have hc : C ⊆ {f : CpSpace X | f.val y = 1} := by
    intro c hmem
    let a : C := ⟨c, hmem⟩
    rw [← show F (s a) = c from hs a]
    change (∏ x ∈ s a, (g x y : ℝ)) = 1
    apply Finset.prod_eq_one
    intro x hx
    exact congrArg Subtype.val (hone x (hout a x hx))
  exact zero_ne_one ((closure_minimal hc (isClosed_eq he continuous_const)) hzC)
end TopologyByExample.OpenProblems.Solutions
