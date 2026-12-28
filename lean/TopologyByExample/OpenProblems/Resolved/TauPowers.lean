/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TauSolutions
import all TopologyByExample.Theorems.GammaPairReal
import TopologyByExample.Theorems.HurewiczSelection

/-!
# Selections of τ-covers and finite powers

Under the continuum hypothesis there are γ-sets of reals whose product is not a Menger space.
The disjoint union of two such sets satisfies `S₁(Τ, Τ)`, since this property is additive, but its
square contains the product as a closed subspace and so does not have the Hurewicz property.

The pair of γ-sets and the conclusion are due to A. W. Miller, B. Tsaban and L. Zdomskyy, *Selective
covering properties of product spaces, II: γ spaces*, Trans. Amer. Math. Soc. 368 (2016), 2865–2889.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Resolved.TauSelections

open SelectionPrinciples

/-- In second countable Hausdorff spaces `S₁(Τ, Τ)` implies the Hurewicz property. -/
theorem hurewicz_of_tauTau {X : Type} [TopologicalSpace X] [T2Space X] [SecondCountableTopology X]
    (h : SelectionS1 (tauCovers X) (tauCovers X)) : Hurewicz X :=
  hurewicz_of_sOne_gamma_gamma (gammaTau_iff_gammaGamma.mp
    (selectionS1_mono h gammaCovers_subset_tauCovers subset_rfl))

/-- Under the continuum hypothesis the class `S₁(Τ, Τ)` of sets of reals is not preserved by finite
powers. -/
theorem op3431 (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ¬ Opit2Ch01To17.TsabanS1TauTauFinitePowers := by
  intro h
  obtain ⟨X, Y, hx, hy, d, hd, he⟩ := GammaPair.exists_dominating_pair hCH
  obtain ⟨A, B, ⟨a⟩, ⟨b⟩, ⟨e⟩⟩ := GammaPair.embed_sum X Y
  have hA : SelectionS1 (tauCovers A) (tauCovers A) :=
    selectionS1_mono (hx.of_continuous_surjective a a.continuous a.surjective)
      tauCovers_subset_omegaCovers gammaCovers_subset_tauCovers
  have hB : SelectionS1 (tauCovers B) (tauCovers B) :=
    selectionS1_mono (hy.of_continuous_surjective b b.continuous b.surjective)
      tauCovers_subset_omegaCovers gammaCovers_subset_tauCovers
  have hH : Hurewicz (Fin 2 → ↥(A ∪ B)) :=
    hurewicz_of_tauTau (h _ 2 (op4804 A B hA hB))
  have hc : IsClosedEmbedding fun p : X × Y ↦
      (Homeomorph.finTwoArrow (X := ↥(A ∪ B))).symm (e (Sum.inl p.1), e (Sum.inr p.2)) :=
    Homeomorph.finTwoArrow.symm.isClosedEmbedding.comp
      ((e.isClosedEmbedding.comp .inl).prodMap (e.isClosedEmbedding.comp .inr))
  exact (hH.of_closedEmbedding hc).menger.not_isDominating_range hd he

end TopologyByExample.OpenProblems.Resolved.TauSelections
