/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.UltranormalQCovers
public import TopologyByExample.Theorems.WeaklySigmaDiscreteNormal
public import Mathlib.SetTheory.Cardinal.Cofinality.Ordinal
import Mathlib.Tactic.TypeStar

/-!
# Cofinality and the ultranormality of Q-spaces

Countable cofinality gives a countable cover by subspaces of strictly
smaller cardinality. Apply the countable cover criterion.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Cardinal

namespace TopologyByExample.EverySubsetGDelta
variable {X : Type*} [TopologicalSpace X] [NormalSpace X]

/-- If all subspaces of smaller cardinality are ultranormal, failure of
ultranormality forces the cardinality of the space to have uncountable cofinality. -/
theorem aleph0_lt_cof (h : EverySubsetGDelta X) (hn : ¬ UltranormalSpace X)
    (hmin : ∀ A : Set X, #A < #X → UltranormalSpace A) : ℵ₀ < (#X).ord.cof := by
  rcases finite_or_infinite X with _ | hX
  · have := h.t1
    have : SigmaClosedDiscreteSpace X := SigmaClosedDiscreteSpace.of_countable
    have : WeaklySigmaDiscreteSpace X := SigmaClosedDiscreteSpace.weaklySigmaDiscrete
    exact (hn WeaklySigmaDiscreteSpace.ultranormal).elim
  by_contra! hc
  let I := (#X).ord.ToType
  have : NoMaxOrder I := Cardinal.noMaxOrder (aleph0_le_mk X)
  obtain ⟨e⟩ := Cardinal.eq.mp (show #X = #I by simp [I])
  have : Nonempty I := Nonempty.map e inferInstance
  obtain ⟨D, hd, he⟩ := Order.exists_cof_eq I
  have hc' : D.Countable := le_aleph0_iff_set_countable.mp
    (he.trans_le (by simpa only [I, Ordinal.cof_toType] using hc))
  obtain ⟨g, hg⟩ := hc'.exists_eq_range (hd.nonempty (α := I))
  refine hn (h.ultranormal_of_iUnion (fun n ↦ e ⁻¹' Iio (g n)) (fun n ↦ hmin _ ?_) ?_)
  · refine (mk_preimage_of_injective e _ e.injective).trans_lt ?_
    simpa only [I, mk_toType, card_ord] using mk_Iio_lt (g n) (by simp [I])
  refine eq_univ_of_forall fun x ↦ ?_
  obtain ⟨y, hy⟩ := exists_gt (e x)
  obtain ⟨z, hz, hyz⟩ := hd y
  obtain ⟨n, rfl⟩ := hg.subset hz
  exact mem_iUnion.mpr ⟨n, lt_of_lt_of_le hy hyz⟩

end TopologyByExample.EverySubsetGDelta
