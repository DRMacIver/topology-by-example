/-
Copyright (c) 2026 Juliane Trianon Fraga, Vinicius de Oliveira Rodrigues, Lucas Wiman.
All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Juliane Trianon Fraga, Vinicius de Oliveira Rodrigues, Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.Wallace.BlockFilters

/-!
# Disjointizing a countable almost-disjoint family

The block fusion uses a countable subfamily of the fixed almost-disjoint family.  This module
orders any countable index type by an injection into `ℕ` and applies the standard predecessor
deletion.  Each label loses only finitely many points.

## Provenance

Adapted from the Lean companion of J. T. Fraga and V. de O. Rodrigues, *The Wallace problem and
countably compact torsion-free Abelian groups in ZFC* (arXiv:2608.17317, preprint), repository
https://github.com/vo-rodrigues/wallace-problem-zfc-paper,
commit `23756864de1f14e272dafb070b97fcdc7cbc75c5`,
file `lean/Wallace/CountableDisjointization.lean`, released under the Apache License 2.0.
Changes: ported from Lean 4.30 and Mathlib `v4.30.0` to this repository's pinned Lean and
Mathlib and to the module system; namespace `Wallace` moved to `TopologyByExample.Wallace`;
`letI` replaced by `let` in a proof; no statement changed.

The upstream file was generated with assistance from OpenAI Codex (powered by the GPT-5.6 Sol
model) under the direction of J. T. Fraga and V. de O. Rodrigues. This port was made by Claude
(Anthropic's AI model) working under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set

namespace TopologyByExample.Wallace

noncomputable section

open AlmostDisjoint

universe u v

/-- Every countable almost-disjoint family has a pairwise disjoint refinement modulo finite
sets.  Unlike an enumeration by a surjection, this statement also handles finite and empty
index types without duplicate indices. -/
theorem exists_disjoint_refinement_countable
    {ι : Type u} {α : Type v} [Countable ι]
    (family : ι → Set α)
    (had : Pairwise fun i j ↦ (family i ∩ family j).Finite) :
    ∃ refined : ι → Set α,
      (Pairwise fun i j ↦ Disjoint (refined i) (refined j)) ∧
        ∀ i, refined i ⊆ family i ∧ (family i \ refined i).Finite := by
  let rank : ι → ℕ := Classical.choose (exists_injective_nat ι)
  have hrank : Function.Injective rank := Classical.choose_spec (exists_injective_nat ι)
  let : LinearOrder ι := LinearOrder.lift' rank hrank
  have hpred (i : ι) : (Set.Iio i).Finite := by
    have heq : Set.Iio i = rank ⁻¹' Set.Iio (rank i) := by
      ext j
      rfl
    rw [heq]
    exact (Set.finite_Iio (rank i)).preimage hrank.injOn
  refine ⟨disjointize family, pairwise_disjoint_disjointize family, ?_⟩
  intro i
  exact ⟨disjointize_subset family i, disjointize_loss_finite family had i (hpred i)⟩

end

end TopologyByExample.Wallace
