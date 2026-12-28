/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PrueferFunctionWeight
public import TopologyByExample.Spaces.PrueferFunctionDimension
public import TopologyByExample.Spaces.PrueferFunctionTopology
public import TopologyByExample.Spaces.PrueferFunctionInvariants
import TopologyByExample.Theorems.OrbitCoverBounds
import TopologyByExample.Theorems.PolishSpacesExamples

/-!
# Function groups on small and large families of boundary lines

An uncountable compact family of peaks of size continuum obstructs
normality and countable paracompactness. For ℵ₁ centres the π-base
threshold is precisely the continuum hypothesis.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.PrueferFunction

open Cardinal

theorem exists_first : ∃ A : Set ℝ, #A = ℵ₁ := by
  obtain ⟨e⟩ : #(ℵ₁ : Cardinal.{0}).out ≤ #ℝ := by
    rw [mk_out, mk_real]
    exact aleph_one_le_continuum
  exact ⟨_, (mk_range_eq _ e.injective).trans (mk_out _)⟩

/-- A choice of ℵ₁ centres. -/
def first : Set ℝ := exists_first.choose

theorem first_size : #first = ℵ₁ := exists_first.choose_spec

theorem rationals_countable : (range ((↑) : ℚ → ℝ)).Countable := countable_range _

variable (A : Set ℝ)

theorem first_iff (h : #A = ℵ₁) : PointCountablePiBase (Space A) ↔ continuum.{0} = ℵ₁ := by
  rw [piBase_iff, h]
  exact eq_comm

theorem first_uncountable (h : #A = ℵ₁) : ¬ A.Countable :=
  fun hc ↦ aleph0_lt_aleph_one.not_ge (h.symm.trans_le hc.le_aleph0)

theorem continuum_uncountable (h : #A = 𝔠) : ¬ A.Countable :=
  fun hc ↦ aleph0_lt_continuum.not_ge (h.symm.trans_le hc.le_aleph0)

theorem nonempty : Nonempty (Space A) := ⟨⟨ContinuousMap.const _ 0⟩⟩

theorem nontrivial : Nontrivial (Space A) := by
  have : Infinite (Space A) :=
    aleph0_le_mk_iff.mp (aleph0_le_continuum.trans_eq (cardinality A).symm)
  infer_instance

theorem group : AdmitsTopologicalGroupStructure (Space A) :=
  PointwiseFunctionSpace.admitsGroup PolishSpaces.admitsTopologicalGroupStructure_of_addGroup

theorem not_normal (h : Large A) : ¬ NormalSpace (Space A) := by
  have := WeaklyLindelofSpace.of_ccc (ccc A)
  have := weight_continuum A
  intro hn
  exact WeaklyLindelofSpace.no_large_discrete (large_discrete A h)

theorem not_countably_paracompact (h : Large A) : ¬ CountablyParacompactSpace (Space A) := by
  have := WeaklyLindelofSpace.of_ccc (ccc A)
  have := weight_continuum A
  intro hn
  exact WeaklyLindelofSpace.no_large_discrete_of_countablyParacompact (large_discrete A h)

end TopologyByExample.PrueferFunction
