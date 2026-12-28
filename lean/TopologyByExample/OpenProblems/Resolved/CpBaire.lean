/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.CpIdeal
import TopologyByExample.OpenProblems.Resolved.CpBernstein
public import TopologyByExample.Theorems.SparseTwin087
import Mathlib.Topology.Order.Compact

/-!
# Domination by the irrationals without K-analyticity

TBE-OP-1084, Problem 91 in V. V. Tkachuk, *Cp-theory in 2022*,
Questions and Answers in General Topology 41 (2023), p. 126.

Use two topologies on the same set of sequences. As points of the domain
the sequences are isolated, with eventually bounded sets as the exceptions
to neighbourhoods of the extra point. As parameters they have the Baire
space topology. Every compact parameter set admits a pointwise bound, so
its downward closure under eventual domination is small. These downward
closures range cofinally through the ideal, giving the required monotone
compact cover. The function space fails to be Lindelöf.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

open Set Filter Topology
open TopologyByExample.RearrangementNumber
open TopologyByExample.OpenProblems.QagtPartQ3

namespace TopologyByExample.OpenProblems.Resolved.CpIdeal

/-- Transitivity of eventual domination. -/
public theorem transitive {f g h : ℕ → ℕ} (a : RearrangementNumber.EventuallyLE f g)
    (b : RearrangementNumber.EventuallyLE g h) : RearrangementNumber.EventuallyLE f h := by
  filter_upwards [a, b] with n ha hb using ha.trans hb

/-- The σ-ideal of eventually bounded subsets of Baire space. -/
@[expose] public def bounded : Sys (ℕ → ℕ) where
  small A := ∃ h, ∀ f ∈ A, RearrangementNumber.EventuallyLE f h
  count _ := exists_eventually_bounds_of_countable
  mono h := fun ⟨g, hg⟩ ↦ ⟨g, fun f hf ↦ hg f (h hf)⟩
  union := by
    rintro A B ⟨g, hg⟩ ⟨h, hh⟩
    refine ⟨fun n ↦ max (g n) (h n), fun f hf ↦ ?_⟩
    rcases hf with hf | hf
    · exact transitive (hg f hf) (Eventually.of_forall fun _ ↦ le_max_left _ _)
    · exact transitive (hh f hf) (Eventually.of_forall fun _ ↦ le_max_right _ _)
  iunion := by
    intro A h
    choose g hg using h
    obtain ⟨b, hb⟩ := exists_eventually_bounds_of_countable (countable_range g)
    refine ⟨b, fun f hf ↦ ?_⟩
    obtain ⟨i, hi⟩ := mem_iUnion.mp hf
    exact transitive (hg i f hi) (hb _ (mem_range_self i))
  proper := by
    rintro ⟨g, hg⟩
    obtain ⟨n, hn⟩ := (hg (fun i ↦ g i + 1) (mem_univ _)).exists
    exact (Nat.not_succ_le_self (g n)) hn

private def lower (K : Set (ℕ → ℕ)) := {f | ∃ g ∈ K, RearrangementNumber.EventuallyLE f g}

private theorem small_lower (K : Set (ℕ → ℕ)) (hk : IsCompact K) :
    bounded.small (lower K) := by
  rcases K.eq_empty_or_nonempty with rfl | hn
  · exact bounded.count _ (by simp [lower])
  choose a ha hm using fun n : ℕ ↦
    hk.exists_isMaxOn hn ((continuous_apply n).continuousOn)
  refine ⟨fun n ↦ a n n, ?_⟩
  rintro f ⟨g, hg, hfg⟩
  exact transitive hfg (Eventually.of_forall fun n ↦ hm n hg)

/-- Compact sets of parameters index a monotone compact cover of the function space. -/
public theorem dominated : IsDominatedBy (CpUnitInterval (X bounded)) (ℕ → ℕ) := by
  obtain ⟨D, hc, hm, hd⟩ := pieces bounded
  refine ⟨fun K ↦ D (lower K.val), fun K ↦ hc _ (small_lower _ K.property), ?_, ?_⟩
  · apply eq_univ_of_forall
    intro z
    obtain ⟨A, ⟨g, hg⟩, hz⟩ := hd z
    exact mem_iUnion.mpr ⟨⟨{g}, isCompact_singleton⟩,
      hm (show A ⊆ lower {g} from fun f hf ↦ ⟨g, rfl, hg f hf⟩) hz⟩
  · intro K L h
    apply hm
    rintro f ⟨g, hg, he⟩
    exact ⟨g, h hg, he⟩

/-- TBE-OP-1084. Domination by the irrationals does not imply K-analyticity. -/
public theorem op1084 : ¬ TkachukCpIIrrationalsDominatedImpliesKAnalytic :=
  fun h ↦ CpBernstein.not_analytic (not_lindelof bounded) (h (X bounded) inferInstance dominated)

end TopologyByExample.OpenProblems.Resolved.CpIdeal
