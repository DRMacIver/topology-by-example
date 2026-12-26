/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.HeightLines.Covers
public import TopologyByExample.Spaces.SplitBranchSelection
public import TopologyByExample.Theorems.PolishSpacesProperties
public import Mathlib.SetTheory.Cardinal.Continuum

/-!
# The space of rational height lines

Every nonempty open set is uncountable but every compact set is countable.
In particular there are no compact neighbourhoods, despite core compactness
and a winning strategy for the second player in the Rothberger game.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Cardinal

namespace TopologyByExample.HeightLines

open SplitBranch

instance : Nontrivial Point :=
  ⟨⟨Point.base, Point.node 0 0 ⟨1, zero_lt_one⟩, by simp⟩⟩

/-- The cardinality of the space is the continuum. -/
theorem cardinal_space : #Point = 𝔠 := by
  have hc : #Label = 𝔠 := by
    rw [show Label = (ℕ → ℕ) from rfl, ← power_def, mk_nat, aleph0_power_aleph0]
  rw [← hc]
  refine le_antisymm (mk_le_of_injective code_injective) ?_
  exact mk_le_of_injective (f := fun i ↦ Point.node i 0 ⟨1, zero_lt_one⟩)
    fun _ _ h ↦ congrArg tag h

/-- A nonempty open set contains all but countably many points of an
initial segment which meets every label. -/
theorem not_countable_open {U : Set Point} (ho : IsOpen U) (hu : U.Nonempty) :
    ¬U.Countable := by
  intro hc
  obtain ⟨x, hx⟩ := hu
  obtain ⟨_, ⟨a, s, F, rfl⟩, hm, hs⟩ := basis.exists_subset_of_mem_open hx ho
  obtain ⟨y, hy, hpos⟩ := fresh_basic le_rfl ((height_nonneg x).trans_lt hm.1) s F
  have hk : {z | height z ≤ height y}.Countable :=
    ((countable_missed ho (hs hy)).union hc).mono fun z hz ↦
      or_iff_not_imp_right.mpr fun h ↦ ⟨hz, h⟩
  let t : Cut := ⟨0, le_rfl⟩
  obtain ⟨i, hi⟩ := missing_label hk t
  obtain ⟨n, hn⟩ := (eventually_above t (neg_one_lt_zero (R := ℝ)) hpos).exists
  exact hi (show height (above t i n) ≤ height y from (hn i).2.le) (mem_range_self n)

instance : NowhereLocallyCompactSpace Point where
  out := by
    intro K hk
    by_contra hn
    exact not_countable_open isOpen_interior (ne_empty_iff_nonempty.mp hn)
      ((compact_countable hk).mono interior_subset)

theorem not_baireSpace : ¬BaireSpace Point := SplitBranch.not_baireSpace

theorem not_closedRetracts : ¬ClosedRetracts Point := SplitBranch.not_closedRetracts

theorem not_coherentSpace : ¬CoherentSpace Point :=
  SplitBranch.not_coherentSpace not_positive

theorem strategicallyRothberger : CoverGames.Wins .point .one .history Point :=
  SplitBranch.strategicallyRothberger

end TopologyByExample.HeightLines
