/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Sequence.FilterCp
public import TopologyByExample.OpenProblems.Opit1GeneralContinuaAlgCp
public import TopologyByExample.OpenProblems.RecentProgress2
public import TopologyByExample.OpenProblems.CpTheoryAndFunctionSpaces

/-!
# The two filter space questions about countable powers

The countable-power question for filter null subspaces of real sequences
(TBE-OP-1422) is equivalent to the one for continuous functions on the
corresponding filter spaces (TBE-OP-2296). Both are consequences of the
countable-space version (TBE-OP-3107).

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Filter Topology

namespace TopologyByExample.OpenProblems

open Banach Opit1GeneralContinuaAlgCp RecentProgress2 CpTheoryAndFunctionSpaces

/-- The two formulations of freeness on the natural numbers agree. -/
theorem le_cofinite_iff_mem_tails {ℱ : Filter ℕ} :
    ℱ ≤ cofinite ↔ ∀ n : ℕ, {k : ℕ | n ≤ k} ∈ ℱ := by
  rw [Nat.cofinite_eq_atTop, ← tendsto_id', tendsto_atTop]
  rfl

/-- On each free filter separately, the spaces in the two questions
are homeomorphic. -/
def cpFilterSpaceHomeomorph {ℱ : Filter ℕ} (h : ℱ ≤ cofinite) :
    letI : TopologicalSpace (Option ℕ) := filterSpaceTop ℱ
    CpSpace (Option ℕ) ≃ₜ ↥(filterSubspaceCF ℱ) := by
  letI : TopologicalSpace (Option ℕ) := filterSpaceTop ℱ
  have htop : IsFilterExtension ℱ := fun _ ↦ Iff.rfl
  let e : filterNull ℱ ℝ ≃ₜ ↥(filterSubspaceCF ℱ) :=
    (Homeomorph.refl (ℕ → ℝ)).subtype fun x ↦ by
      change Tendsto x ℱ (𝓝 0) ↔ ∀ ε : ℝ, 0 < ε → {n : ℕ | |x n| < ε} ∈ ℱ
      simp only [Metric.tendsto_nhds, Real.dist_eq, sub_zero, Filter.Eventually]
  exact (htop.cp h).trans e

/-- TBE-OP-1422 and TBE-OP-2296 are equivalent. -/
theorem dobrowolskiMogilskiFilterSpaceHomeoCountablePower_iff :
    DobrowolskiMogilskiFilterSpaceHomeoCountablePower ↔
      MarciszewskiCpFilterSpaceHomeoCountablePower := by
  constructor
  · intro h ℱ hne ht
    let : TopologicalSpace (Option ℕ) := filterSpaceTop ℱ
    have hf := le_cofinite_iff_mem_tails.mpr ht
    exact (homeomorphic_power_iff (cpFilterSpaceHomeomorph hf) ℕ).mpr (h ℱ hne hf)
  intro h ℱ hne hf
  let : TopologicalSpace (Option ℕ) := filterSpaceTop ℱ
  exact (homeomorphic_power_iff (cpFilterSpaceHomeomorph hf) ℕ).mp
    (h ℱ hne (le_cofinite_iff_mem_tails.mp hf))

/-- The countable-space question TBE-OP-3107 implies TBE-OP-2296. -/
theorem marciszewskiCpFilterSpaceHomeoCountablePower_of_countableSpace
    (h : CpCountablePowerHomeoCountableSpace) :
    MarciszewskiCpFilterSpaceHomeoCountablePower := by
  intro ℱ _ ht
  let : TopologicalSpace (Option ℕ) := filterSpaceTop ℱ
  have htop : IsFilterExtension ℱ := fun _ ↦ Iff.rfl
  exact h (Option ℕ) (htop.t35Space (le_cofinite_iff_mem_tails.mpr ht))
    inferInstance inferInstance

/-- The countable-space question TBE-OP-3107 also implies TBE-OP-1422. -/
theorem dobrowolskiMogilskiFilterSpaceHomeoCountablePower_of_countableSpace
    (h : CpCountablePowerHomeoCountableSpace) :
    DobrowolskiMogilskiFilterSpaceHomeoCountablePower :=
  dobrowolskiMogilskiFilterSpaceHomeoCountablePower_iff.mpr
    (marciszewskiCpFilterSpaceHomeoCountablePower_of_countableSpace h)

end TopologyByExample.OpenProblems
