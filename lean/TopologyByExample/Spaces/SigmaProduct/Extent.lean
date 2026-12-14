/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Spaces.SigmaProduct.FiniteDiscrete
public import TopologyByExample.Theorems.CardinalInvariantDefinitions
public import TopologyByExample.Theorems.TopologicalGroupDefinitions

/-!
# Extent and `ℝ`-factorizability of Σ-products

* `topExtent_le`: the Σ-product of a compact group has countable extent, since it is countably
  compact and so every closed discrete subset is finite;
* `rFactorizableGroup`: the Σ-product of a finite discrete group is `ℝ`-factorizable, since every
  continuous real function factors through the restriction to a countable set of coordinates.

The arguments were proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked by the
agents and by Lean. Not claimed as new; not checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Function
open TopologyByExample.OpenProblems (topExtent)
open scoped Cardinal

namespace TopologyByExample.SigmaProduct

variable {I M : Type} [Group M] [TopologicalSpace M]

/-- The extent of the Σ-product of a compact group (for instance a finite one) is countable: it is
countably compact, so every closed discrete subset is finite. -/
theorem topExtent_le [CompactSpace M] : topExtent (sigmaProduct I M) ≤ ℵ₀ := by
  refine csSup_le' ?_
  rintro κ ⟨D, hDc, hDd, rfl⟩
  by_contra h
  have hinf : D.Infinite := fun hf => h hf.countable.le_aleph0
  obtain ⟨a, -, ha⟩ := CountablyCompactSpace.isCountablyCompact_univ.exists_accPt_of_infinite
    (subset_univ D) hinf
  have haD : a ∈ D := hDc.closure_eq ▸ mem_closure_iff_clusterPt.2 ha.clusterPt
  have hbot := discreteTopology_subtype_iff.1 (isDiscrete_iff_discreteTopology.1 hDd) a haD
  exact ha.ne hbot

/-- The Σ-product of a finite discrete group is `ℝ`-factorizable: every continuous real function
factors through the restriction to a countable set of coordinates. -/
theorem rFactorizableGroup [DiscreteTopology M] [Finite M] [IsTopologicalGroup M] :
    RFactorizableGroup (sigmaProduct I M) := by
  intro f hf
  obtain ⟨J, hJ, h⟩ := exists_countable_factorization hf
  have : Countable J := hJ.to_subtype
  exact ⟨J → M, inferInstance, inferInstance, restrictHom J, f ∘ pad J hJ, inferInstance,
    inferInstance, inferInstance, continuous_restrictHom J,
    fun y => ⟨pad J hJ y, restrictHom_pad hJ y⟩, hf.comp (continuous_pad J hJ),
    fun x => (h x).symm⟩

end TopologyByExample.SigmaProduct
