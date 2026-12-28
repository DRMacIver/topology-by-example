/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SplitPowerWeight
import TopologyByExample.Cardinals.Inequalities

/-!
# Spread of split Cantor powers

Two factors suffice to recover the entire size of the split locus
inside a discrete subspace. The factors themselves also index a
discrete subspace.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.SplitPower

open Cardinal Cardinals OpenProblems.Solutions.TbeOp0149

namespace SplitSet

variable (A : SplitSet) (I : Type)

theorem split_pairs (h : Two I) :
    ∃ D : Set (I → A.Point), IsDiscrete D ∧ #D = #A.Y := by
  classical
  obtain ⟨i, j, hij⟩ := h
  let x (v : A.Y) (l : I) := twin v (decide (l = j))
  refine isolated_image x (fun v ↦ testCut i v false ∩ testCut j v true)
    (fun v ↦ (open_cut i v false).inter (open_cut j v true)) ?_ ?_
  · intro v
    change coord (x v i) v = false ∧ coord (x v j) v = true
    simp [x, twin_self, hij]
  intro v w hw
  by_contra hne
  have hl : coord (x v i) w = false := hw.1
  have hr : coord (x v j) w = true := hw.2
  simp only [x, twin_other (Ne.symm hne)] at hl
  simp only [x, twin_other (Ne.symm hne)] at hr
  exact Bool.false_ne_true (hl.symm.trans hr)

theorem pair_spread (h : Two I) : #A.Y ≤ spread (I → A.Point) :=
  spread_bound (A.split_pairs I h)

theorem invariants (h : Two I) :
    spread (I → A.Point) = max #I #A.Y ∧
    hereditaryDensity (I → A.Point) = max #I #A.Y ∧
    hereditaryLindelof (I → A.Point) = max #I #A.Y := by
  have : Nonempty I := ⟨h.choose⟩
  have hl := max_le (A.factors_spread I) (A.pair_spread I h)
  have hd := (hereditaryDensity_le_weight _).trans_eq (A.weight_eq I)
  have hc := (hereditaryLindelof_le_weight _).trans_eq (A.weight_eq I)
  exact ⟨le_antisymm ((spread_le_hereditaryDensity _).trans hd) hl,
    le_antisymm hd (hl.trans (spread_le_hereditaryDensity _)),
    le_antisymm hc (hl.trans (spread_le_hereditaryLindelof _))⟩

theorem not_hs (h : Two I) : ¬HereditarilySeparableSpace (I → A.Point) := by
  intro hh
  have hc := hereditaryDensity_eq_aleph0_iff.mpr hh.out
  exact A.many.not_ge ((le_max_right _ _).trans_eq ((A.invariants I h).2.1.symm.trans hc))

theorem not_hl (h : Two I) : ¬HereditarilyLindelofSpace (I → A.Point) := by
  intro _
  have hc : hereditaryLindelof (I → A.Point) = ℵ₀ :=
    hereditaryLindelof_eq_aleph0_iff.mpr fun _ ↦ inferInstance
  exact A.many.not_ge ((le_max_right _ _).trans_eq ((A.invariants I h).2.2.symm.trans hc))

end SplitSet

end TopologyByExample.SplitPower
