/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.StarUltrafilters.Star
public import TopologyByExample.Theorems.CountableChainCondition
public import TopologyByExample.Operators.OnePoint
public import TopologyByExample.Operators.Product
public import TopologyByExample.Theorems.Connectedness

/-!
# A star-compact space with closed countable sets and uncountably many disjoint open sets

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.StarUltrafilters

noncomputable section

open Cardinal hiding univ
open Function WeakPPoints LinkedFilters

/-- Use the least uncountable cardinal. -/
def firstScale : Scale := ⟨ℵ₁, isRegular_aleph_one, aleph0_lt_aleph_one⟩

/-- The labels carry the discrete topology. -/
def Labels := firstScale.Stage

instance : TopologicalSpace Labels := ⊥
instance : DiscreteTopology Labels := ⟨rfl⟩
instance : Uncountable Labels := inferInstanceAs (Uncountable firstScale.Stage)

/-- The one-point compactification of the labels, used as the compact factor. -/
abbrev Target := OnePoint Labels

theorem mk_target : #Target = ℵ₁ := by
  change #(Option firstScale.Stage) = _
  rw [mk_option, firstScale.mk_stage, show firstScale.κ = ℵ₁ from rfl,
    add_eq_max aleph0_lt_aleph_one.le,
    max_eq_left (one_le_aleph0.trans aleph0_lt_aleph_one.le)]

/-- The compact coordinate is the one-point compactification of
the discrete space of size ℵ₁. -/
def code : Matrix firstScale Target :=
  Classical.choice (matrix firstScale
    (mk_target.le.trans (firstScale.stage_le_bound.trans firstScale.many_atoms.le)))

/-- The space of good ultrafilters with the topology from this matrix. -/
abbrev Example := Space code

theorem zero_dimensional : ZeroDimensionalSpace Example :=
  zeroDimensionalSpace_of_isInducing (inducing code)

theorem completely_regular : CompletelyRegularSpace Example := (tychonoff code).1

theorem hausdorff : T2Space Example := (tychonoff code).2

theorem countable_sets_closed : CountableSetsClosed Example := closed_countable code

theorem star : StarCover.StarCompact Example := star_compact code mk_target.le

theorem nontrivial : Nontrivial Example := (onto code).nontrivial

theorem nonempty : Nonempty Example := @Nontrivial.to_nonempty _ nontrivial

theorem not_ccc : ¬ ∀ S : Set (Set Example), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
    S.PairwiseDisjoint id → S.Countable := by
  apply not_countableChainCondition_of_surjective (eval_continuous code).fst (onto code)
  apply not_countableChainCondition_of_isOpenEmbedding
    (OnePoint.isOpenEmbedding_coe (X := Labels))
  intro h
  let f : Labels → Set Labels := fun x ↦ {x}
  have hc : (range f).Countable := by
    refine h _ ?_ ?_
    · rintro _ ⟨x, rfl⟩
      exact ⟨isOpen_discrete _, singleton_nonempty _⟩
    rintro _ ⟨x, rfl⟩ _ ⟨y, rfl⟩ hn
    exact disjoint_singleton.mpr (ne_of_apply_ne f hn)
  have : Countable (range f) := hc.to_subtype
  exact not_countable (Function.Injective.countable
    (show Injective (rangeFactorization f) from fun _ _ he ↦
      singleton_injective (congrArg Subtype.val he)))

end

end TopologyByExample.StarUltrafilters
