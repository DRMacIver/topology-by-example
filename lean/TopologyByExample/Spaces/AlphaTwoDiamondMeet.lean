/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.AlphaTwoDiamondState
public import TopologyByExample.Spaces.AlphaTwoDiamondTables
public import TopologyByExample.Spaces.AlphaTwoDiamondFusion

/-!
# Reading a guessed selection problem

The table supplies one old point for each finite vanishing requirement.
Inactive coordinates are automatically zero, so these choices meet
every ambient basic neighbourhood.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Topology

namespace TopologyByExample.Alpha.DiamondGroup

open OrdinalCombinatorics

/-- The guessed witnesses use old rows and vanish on the prescribed coordinates. -/
def ValidPoint (s : State) (T : PointTable) : Prop :=
  ∀ n, ∀ d : Finset J, ↑d ⊆ s.cols →
    Lives (T n d) s.rows ∧ EqOn (val s.M (T n d)) 0 ↑d

/-- Every choice is represented by the guessed witness on some old support. -/
def Realizes (s : State) (T : PointTable) (A : ℕ → Set X) : Prop :=
  ∀ n, ∀ x ∈ A n, ∃ d : Finset J, ↑d ⊆ s.cols ∧ val s.M (T n d) = x

theorem choose_sets {s : State} (g : Good s) (T : PointTable) :
    ∃ A, Meets (block s.M s.rows) A ∧ (ValidPoint s T → Realizes s T A) := by
  classical
  by_cases ht : ValidPoint s T
  · let A (n : ℕ) := {x : X | ∃ d : Finset J, ↑d ⊆ s.cols ∧ val s.M (T n d) = x}
    refine ⟨A,?_,fun _ _ _ hx ↦ hx⟩
    intro n e
    let d := e.filter (· ∈ s.cols)
    have hd : ↑d ⊆ s.cols := fun _ hj ↦ (Finset.mem_filter.mp hj).2
    obtain ⟨hc,hz⟩ := ht n d hd
    refine ⟨_,val_mem _ hc,⟨d,hd,rfl⟩,?_⟩
    intro j hj
    by_cases hm : j ∈ s.cols
    · exact hz (Finset.mem_filter.mpr ⟨hj,hm⟩)
    · exact g.zero hc hm
  · exact ⟨fun _ ↦ {0},fun _ _ ↦ ⟨0,(block _ _).zero_mem,rfl,fun _ _ ↦ rfl⟩,
      fun h ↦ (ht h).elim⟩

end TopologyByExample.Alpha.DiamondGroup
