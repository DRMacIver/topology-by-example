/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Theorems.CompactHausdorffBatch3Harvest
public import TopologyByExample.Theorems.CompactHausdorffOperatorTransfers
public import TopologyByExample.OpenProblems.Solutions.ContinuousVisit
public import Mathlib.Topology.DenseEmbedding

/-!
# A nonmetrizable continuous image of the real line in a countably tight compactum

Take the cone on the one-point compactification of the rational sequence space. This is
path connected, separable, compact Hausdorff and countably tight, and fails first countability.
A real curve can visit a countable dense set together with a point of uncountable character.
Its image cannot be first countable there. In a regular space, closures of neighborhoods
from a dense subspace give a neighborhood basis at each of its points.

The rational sequence space is Example 65 in Steen and Seebach. We use the project’s existing
verified results about its compactification and the uniform cone.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace
open TopologyByExample.CompactHausdorff

namespace TopologyByExample.OpenProblems.Solutions.RealImage

private theorem bad_curve {K : Type} [TopologicalSpace K] [RegularSpace K] [Nonempty K]
    [SeparableSpace K] (h : ¬ FirstCountableTopology K)
    (visit : ∀ s : ℕ → K, ∃ f : ℝ → K, Continuous f ∧ ∀ n : ℕ, f n = s n) :
    ∃ f : ℝ → K, Continuous f ∧ ¬ MetrizableSpace (range f) := by
  obtain ⟨p, hp⟩ : ∃ p : K, ¬ (𝓝 p).IsCountablyGenerated := by
    by_contra! hall
    exact h ⟨hall⟩
  obtain ⟨s, hs⟩ := exists_dense_seq K
  let u : ℕ → K := fun n ↦ Nat.casesOn n p s
  obtain ⟨f, hf, hu⟩ := visit u
  refine ⟨f, hf, fun hmet ↦ ?_⟩
  have hd : Dense (range f) := hs.mono (by rintro _ ⟨n, rfl⟩; exact ⟨_, hu (n+1)⟩)
  let q : range f := ⟨p, _, hu 0⟩
  obtain ⟨B, hB⟩ := (𝓝 q).exists_antitone_basis
  exact hp (hB.toHasBasis.hasBasis_of_isDenseInducing hd.isDenseInducing_val).isCountablyGenerated

private abbrev L := OnePoint RationalSequence
private abbrev K := UniformCone L

/-- The cone admits a continuous real curve whose image is not metrizable. -/
theorem exists_counterexample :
    ∃ (Y : Type) (_ : TopologicalSpace Y) (f : ℝ → Y),
      CompactSpace Y ∧ T2Space Y ∧ CountablyTightSpace Y ∧ Continuous f ∧
      ¬ MetrizableSpace (range f) := by
  have hcomp : CompactSpace K := UniformCone.compactSpace_iff.mpr inferInstance
  have hsep : SeparableSpace K := UniformCone.separableSpace_iff.mpr inferInstance
  have hct : CountablyTightSpace K :=
    uniformCone_countablyTight_iff.mpr rationalSequenceCompactification_countablyTight
  have hn : ¬ FirstCountableTopology K := fun h ↦
    RationalSequence.not_firstCountableTopology_onePoint (uniformCone_firstCountable_iff.mp h)
  obtain ⟨f, hf, hbad⟩ := bad_curve hn ContinuousVisit.exists_continuous_interpolant
  exact ⟨K, inferInstance, f, hcomp, inferInstance, hct, hf, hbad⟩

end TopologyByExample.OpenProblems.Solutions.RealImage
