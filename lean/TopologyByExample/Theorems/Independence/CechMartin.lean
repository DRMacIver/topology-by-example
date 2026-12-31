/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactHausdorffBatch7LitTheorems
public import TopologyByExample.Theorems.CompleteProperties
public import TopologyByExample.Theorems.PointGames
import TopologyByExample.Theorems.TinyBundle071
import TopologyByExample.Theorems.SparseTwin013

/-!
# Čech completeness and separability under Martin's axiom

Complete covers suffice in the sampling proof for countably tight spaces.
For subspaces of topological W-groups this gives second countability.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.Independence

open Cardinal hiding univ

variable {X : Type*} [TopologicalSpace X]

/-- Use countably many complete neighbourhood covers at `ω₁` stages by repetition. -/
theorem covers_omegaOne [CechCompleteSpace X] :
    ∃ A : OmegaOne → X → Set X, (∀ α x, A α x ∈ 𝓝 x) ∧
      ∀ f : Ultrafilter X, (∀ α, ∃ x, A α x ∈ f) → ∃ z, (f : Filter X) ≤ 𝓝 z := by
  obtain ⟨U, hu, hc⟩ := CechCompleteSpace.covers (X := X)
  let e := Infinite.natEmbedding OmegaOne
  refine ⟨fun α ↦ U (invFun e α), fun α ↦ hu _, fun f h ↦ hc f fun n ↦ ?_⟩
  simpa only [leftInverse_invFun e.injective n] using h (e n)

/-- Čech-complete ccc spaces of countable tightness are separable under MA at `ℵ₁`. -/
theorem cech_separable (hma : SetTheory.MartinsAxiomKappa (aleph 1))
    [CechCompleteSpace X] [CountablyTightSpace X]
    (hccc : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable) : SeparableSpace X := by
  have := CechCompleteSpace.t35 (X := X)
  obtain ⟨A, ha, hc⟩ := covers_omegaOne (X := X)
  exact CompactHausdorff.maAlephOne_covers_ccc_countablyTight_separable A ha hc hccc hma

/-- For a subspace of a W-group, the conclusion improves to second countability. -/
theorem cech_secondCountable (hma : SetTheory.MartinsAxiomKappa (aleph 1))
    [CechCompleteSpace X] [EmbedsInWGroup X]
    (hccc : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable) : SecondCountableTopology X := by
  have : WSpace X := EmbedsInWGroup.wSpace
  have : FrechetUrysohnSpace X := WSpace.frechet
  have : CountablyTightSpace X := CompactHausdorff.sequential_countablyTight
  have : SeparableSpace X := cech_separable hma hccc
  have : PseudoMetrizableSpace X := SatD.embedsInWGroup_separable_pseudoMetrizable
  let := pseudoMetrizableSpacePseudoMetric X
  infer_instance

/-- In particular, all closed discrete subsets are countable. -/
theorem cech_countableExtent (hma : SetTheory.MartinsAxiomKappa (aleph 1))
    [CechCompleteSpace X] [EmbedsInWGroup X]
    (hccc : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable) (s : Set X) : ¬s.Countable → ∃ x, AccPt x (𝓟 s) := by
  have : SecondCountableTopology X := cech_secondCountable hma hccc
  exact countableExtent_of_lindelofSpace s

end TopologyByExample.Independence
