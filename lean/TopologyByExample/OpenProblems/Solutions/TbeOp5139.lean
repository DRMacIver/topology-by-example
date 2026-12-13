/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Theorems.CountableScottBasis
public import TopologyByExample.OpenProblems.FrontierMined.Domains
import TopologyByExample.Theorems.DomainTheoryProperties

/-!
# TBE-OP-5139: every countable core-compact Scott space is second countable (hence first countable)

We prove `disproved :`
`¬NonHausdorffDomainTheoryRowMUA4x021ScottAndCoreCompactAndCountableAndNotFHB176F0`
by showing `secondCountableTopology_of_countable_of_coreCompact_of_scott`: every countable
core-compact space carrying the Scott topology of its specialisation preorder has a countable basis
of sets `interior (saturation (F : Set X))` indexed by finite subsets `F : Finset X` (hence is
second countable, first countable, and locally compact).

The key lemma `exists_finset_saturation_of_wayBelowOpen` proves that whenever `V ≪ U` are open
sets in a countable Scott space, there is a finite subset `F ⊆ U` with `V ⊆ saturation F`:
1. If not, enumerate the countable nonempty open set `U = {u₀, u₁, …}` and pick
   `yₙ ∈ V \ saturation {u₀, …, uₙ}` for each `n`.
2. Let `Eₙ = {z | ∃ k ≥ n, SpecLE z yₖ}` and `Wₙ = U \ Eₙ`.
3. Each `Wₙ` is Scott-open: it is clearly saturated, and if a nonempty directed set `D` has
   specialisation least upper bound `s ∈ Wₙ` while missing `Wₙ`, then `D` meets `U` at some `uⱼ`,
   every `d ∈ D` above `uⱼ` lies in `Eₙ` and can only lie below `yₖ` with `n ≤ k < j`, so
   directedness gives a single `k₀ ∈ [n, j)` with `y_{k₀}` an upper bound of `D`, forcing
   `s ≤ y_{k₀}` and `s ∈ Eₙ`, contradiction.
4. The increasing Scott-open sets `Wₙ` cover `U` (since `uₘ ∉ E_{m+1}`), so `V ≪ U` gives `V ⊆ Wₙ`
   for some `N`, contradicting `y_N ∈ V ∩ E_N`.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5139

open TopologyByExample TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-5139: no countable core-compact Scott space fails to be first countable. -/
public theorem disproved :
    ¬NonHausdorffDomainTheoryRowMUA4x021ScottAndCoreCompactAndCountableAndNotFHB176F0 := by
  rintro ⟨X, t, hcc, hcnt, hnotfc, hscott, _⟩
  have : SecondCountableTopology X := secondCountableTopology_of_countable_of_coreCompact_of_scott
  exact hnotfc inferInstance

end TopologyByExample.OpenProblems.Solutions.TbeOp5139
