/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

import Mathlib.Order.Filter.Ultrafilter.Cardinality
public import TopologyByExample.Theorems.CantorCopies
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.NoInfiniteDiscreteSubspace
public import TopologyByExample.Theorems.NodecCompactSets

/-!
# Copies of Cantor space and the Stone–Čech compactification of the naturals

Use only properties of the subspace, so that the surrounding space need
not be Hausdorff and the copy need not be closed.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Topology TopologicalSpace Filter

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

namespace ContainsCantorSet

/-- An injective convergent sequence in the Cantor set remains one in any larger space. -/
public theorem hasSequence (h : ContainsCantorSet X) : HasNontrivialConvergentSequence X := by
  obtain ⟨f, hf⟩ := h
  let e := Infinite.natEmbedding (ℕ → Bool)
  obtain ⟨x, -, g, hg, hx⟩ := SeqCompactSpace.isSeqCompact_univ (x := e) (fun _ ↦ mem_univ _)
  exact ⟨f ∘ e ∘ g, f x, hf.injective.comp (e.injective.comp hg.injective),
    (hf.continuous.tendsto x).comp hx⟩

/-- A Cantor set contains an infinite discrete subspace. -/
public theorem infiniteDiscrete (h : ContainsCantorSet X) : ¬ NoInfiniteDiscreteSubspace X := by
  obtain ⟨f, hf⟩ := h
  intro _
  have := NoInfiniteDiscreteSubspace.of_embedding hf
  have : NoetherianSpace (ℕ → Bool) := NoInfiniteDiscreteSubspace.noetherian
  have : Finite (ℕ → Bool) := NoetherianSpace.finite
  exact _root_.not_finite (ℕ → Bool)

/-- The nodec property passes to subspaces, and a compact Hausdorff nodec space is scattered. -/
public theorem not_nodec (h : ContainsCantorSet X) : ¬ NodecSpace X := by
  obtain ⟨f, hf⟩ := h
  intro hn
  have := (NodecSpace.of_isEmbedding hf hn).finiteRank_of_k1
  exact not_scattered_cantor scatteredSpace_of_finiteCantorBendixsonRankSpace

end ContainsCantorSet

open Cardinal in
/-- A copy of the Stone–Čech compactification of the naturals is uncountable and compact. -/
public theorem ContainsBetaNat.not_compactSetsCountable (h : ContainsBetaNat X) :
    ¬ CompactSetsCountable X := by
  obtain ⟨f, hf⟩ := h.out
  intro hc
  have hs := countable_univ_iff.mp (hc.of_injective hf.continuous hf.injective _ isCompact_univ)
  have ht := mk_le_aleph0_iff.mpr hs
  rw [mk_ultrafilter_of_infinite, mk_nat, two_power_aleph0] at ht
  exact (Cardinal.cantor 𝔠).not_ge (ht.trans aleph0_lt_continuum.le)

end TopologyByExample
