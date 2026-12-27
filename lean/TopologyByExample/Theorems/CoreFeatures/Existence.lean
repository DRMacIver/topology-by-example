/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoreFeatures.Examples
public import TopologyByExample.Theorems.CoreFeatures.Reduction
public import TopologyByExample.Theorems.CoreFeatures.Sums

/-!
# Rigid spaces with four prescribed topological properties

Select the required obstructions in a separable Hausdorff sum and
label a countable dense subset of the sum by distinct finite chains.
The resulting spaces realize every assignment of the four signs.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.CoreFeatures

open SelectionPrinciples CoverGames

/-- All sixteen assignments occur before labelling. -/
theorem model (d k g l : Bool) : Model d k g l := by
  have hd : Model d true true true := by
    cases d
    · exact dimension_model
    · exact singleton_model
  have hk : Model true k true true := by
    cases k
    · exact coherence_model
    · exact singleton_model
  have hg : Model true true g true := by
    cases g
    · exact grouping_model
    · exact singleton_model
  have hl : Model true true true l := by
    cases l
    · exact lindelof_model
    · exact singleton_model
  simpa using (hd.sum hk).sum (hg.sum hl)

/-- Independent truth values of countable dimension, compact coherence, groupable
ω-subcovers and k-Lindelöfness in a rigid T₀ space with no infinite sequence of
proper specializations. The two positive covering signs come with σ-compactness
and a countable k-network, respectively. -/
theorem exists_space (d k g l : Bool) : ∃ (F : Type) (_ : TopologicalSpace F),
    Nonempty F ∧ T0Space F ∧ RigidSpace F ∧
    (¬ ∃ y : ℕ → F, ∀ i, y i ⤳ y (i + 1) ∧ y i ≠ y (i + 1)) ∧
    (CountableDimensionalSpace F ↔ d = true) ∧
    (CompactlyCoherentSpace F ↔ k = true) ∧
    (OmegaChooseGroupable F ↔ g = true) ∧
    (CountableSubcover .compact F ↔ l = true) ∧
    (g = true → SigmaCompactSpace F) ∧
    (l = true → ∃ N : Set (Set F), N.Countable ∧ ∀ K U : Set F,
      IsCompact K → IsOpen U → K ⊆ U → ∃ V ∈ N, K ⊆ V ∧ V ⊆ U) := by
  obtain ⟨F, τ, hn, ht, hr, hy, h⟩ := (model d k g l).rigid
  refine ⟨F, τ, hn, ht, hr, hy, h.dimension, h.coherent, h.groupable_iff, h.lindelof_iff,
    h.sigma, fun hl ↦ ?_⟩
  have := h.network hl
  obtain ⟨N, hc, hb⟩ := CountableKNetwork.pseudobase (X := F)
  exact ⟨N, hc, fun K U hk ↦ hb K hk U⟩

end TopologyByExample.CoreFeatures
