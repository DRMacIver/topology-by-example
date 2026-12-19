/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.PearlTopologyProceedings1
public import TopologyByExample.OpenProblems.Opit1SetTheoretic
import TopologyByExample.Theorems.WatsonTopology
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Watson's questions on T₁-complementary topologies

The construction for arbitrary ground sets absorbing countable powers is in the
main library. Here we specialise it to the real line and pass to a subfamily
of successor size.

Written by OpenAI Codex (GPT-6) under the direction of Evgenii Pavlov.
Adapted by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

open Set Cardinal

namespace TopologyByExample.OpenProblems.Resolved.Watson

private theorem successor_of_continuum
    (h : PearlTopologyProceedings1.PearlNewClassicWatsonMoreThanCT1Complementary) :
    Opit1SetTheoretic.WatsonMutuallyT1ComplementarySuccCard := by
  obtain ⟨ι, t, ht, h₁, h₂⟩ := h
  have hi : Function.Injective t := by
    intro i j he
    by_contra hn
    obtain ⟨hbot, hcom⟩ := h₂ i j hn
    rw [he, inf_idem] at hbot
    have ho := hcom {0}
    rw [he, sup_idem, hbot] at ho
    exact (finite_singleton (0 : ℝ)).infinite_compl
      ((ho.mp trivial).resolve_left (singleton_nonempty _).ne_empty)
  have hm : #ℝ < #(range t) := by rwa [mk_range_eq _ hi, mk_real]
  obtain ⟨s, hs, hc⟩ := le_mk_iff_exists_subset.mp (Order.succ_le_of_lt hm)
  refine ⟨ℝ, s, inferInstance, hc, ?_, ?_⟩
  · intro τ hτ
    obtain ⟨i, rfl⟩ := hs hτ
    exact h₁ i
  · intro τ hτ σ hσ hn
    obtain ⟨i, rfl⟩ := hs hτ
    obtain ⟨j, rfl⟩ := hs hσ
    obtain ⟨hbot, ho⟩ := h₂ i j (fun e ↦ hn (congrArg t e))
    exact ⟨@DiscreteTopology.mk ℝ (t i ⊓ t j) hbot, ho⟩

/-- There are 2^𝔠 pairwise T₁-complementary topologies on the reals. -/
public theorem complementary_family :
    ∃ t : Set ℝ → TopologicalSpace ℝ, (∀ i, @T1Space ℝ (t i)) ∧
      ∀ i j : Set ℝ, i ≠ j → t i ⊓ t j = ⊥ ∧
        ∀ U : Set ℝ, (@IsOpen ℝ (t i ⊔ t j) U ↔ U = ∅ ∨ Uᶜ.Finite) := by
  exact TopologyByExample.Watson.complementary_family

/-- Watson's New Classic Problem 1(1), TBE-OP-0623. -/
public theorem more_than_continuum :
    PearlTopologyProceedings1.PearlNewClassicWatsonMoreThanCT1Complementary := by
  obtain ⟨t, ht⟩ := complementary_family
  exact ⟨Set ℝ, t, by rw [mk_set, mk_real]; exact cantor _, ht⟩

/-- Watson's Problem 95, TBE-OP-2124. -/
public theorem successor_width : Opit1SetTheoretic.WatsonMutuallyT1ComplementarySuccCard :=
  successor_of_continuum more_than_continuum

assert_standard_axioms more_than_continuum
assert_standard_axioms successor_width

end TopologyByExample.OpenProblems.Resolved.Watson
