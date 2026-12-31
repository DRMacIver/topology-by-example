/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaCrossedPsi
public import TopologyByExample.Theorems.AlphaProductsCompactCore
public import TopologyByExample.Theorems.AlphaProductsPowers
public import TopologyByExample.Operators.AlphaTransfers
public import TopologyByExample.Theorems.CompactHausdorffOperatorTransfers
public import TopologyByExample.Theorems.FrechetCompact

/-!
# Sharpness of the third α-property in compact powers

Take the disjoint sum of the two compactified Ψ-spaces. Its square
and countable power stay sequential, but cannot be Fréchet since
compact Hausdorff Fréchet spaces have the fourth α-property.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Topology TopologicalSpace

namespace TopologyByExample.Alpha.Crossed.Labels


/-- The finite sum of the two compactifications. -/
abbrev SumSpace := CompactSide false ⊕ CompactSide true

theorem sum_frechet : FrechetUrysohnSpace SumSpace :=
  CompactHausdorff.sum_frechetUrysohn_iff.mpr ⟨frechet false, frechet true⟩

theorem sum_four : Space .four SumSpace := sum_iff.mpr ⟨four false, four true⟩

theorem sum_not_three : ¬Space .three SumSpace := by
  intro h
  have h' := (sum_iff.mp h).1
  exact Orthogonal.not_three (pair false) ((Psi.space_iff (ad false)).mp h')

theorem sum_square : ¬Space .four (SumSpace × SumSpace) := by
  intro h
  exact product_failure (of_embedding
    ((IsEmbedding.inl (Y := CompactSide true)).prodMap (IsEmbedding.inr (X := CompactSide false))))

theorem sum_power : ¬Space .four (ℕ → SumSpace) := not_four_power_of_square sum_square

/-- A separable compact Hausdorff Fréchet space in the last gap whose square
and countable power are sequential but neither Fréchet nor α₄. -/
theorem compact_square :
    ∃ (X : Type) (_ : TopologicalSpace X), CompactSpace X ∧ T2Space X ∧ SeparableSpace X ∧
      FrechetUrysohnSpace X ∧ Space .four X ∧ ¬Space .three X ∧
      SequentialSpace (X × X) ∧ SequentialSpace (ℕ → X) ∧
      ¬FrechetUrysohnSpace (X × X) ∧ ¬FrechetUrysohnSpace (ℕ → X) ∧
      ¬Space .four (X × X) ∧ ¬Space .four (ℕ → X) := by
  have := t2 false
  have := t2 true
  have := separable false
  have := separable true
  have := sum_frechet
  have : CoreCompactSpace SumSpace := coreCompactSpace_of_locallyCompactSpace
  exact ⟨SumSpace, inferInstance, inferInstance, inferInstance, inferInstance, sum_frechet,
    sum_four, sum_not_three, CompactProducts.sequential, CompactProducts.sequential_core_pi,
    fun _ ↦ sum_square StronglyFrechetUrysohn.of_countablyCompact.alphaFour,
    fun _ ↦ sum_power StronglyFrechetUrysohn.of_countablyCompact.alphaFour, sum_square, sum_power⟩

end TopologyByExample.Alpha.Crossed.Labels
