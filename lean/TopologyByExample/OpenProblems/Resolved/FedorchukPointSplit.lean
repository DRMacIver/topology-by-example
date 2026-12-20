/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
public import TopologyByExample.Spaces.CompactHausdorffFedorchuk
import all TopologyByExample.OpenProblems.Resolved.SequentialPushout

/-!
# Fedorchuk's compactum with a point split in two

Apply the gluing lemmas of SequentialPushout along the complement of a nonisolated point.
The two compact sheets then have noncompact intersection.

This file was written by Codex (OpenAI's GPT-6.3 Astra model) working under the direction
of Deklan Webster.
-/

open Set TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.FedorchukPointSplit

open Solutions.SequentialPushout FrontierMined CompactHausdorff

/-- TBE-OP-7970. Under diamond a split of Fedorchuk's compactum is hereditarily separable
and sequentially discrete, but not coherent. -/
public theorem op7970 (d : OrdinalCombinatorics.Diamond) : Curated100Frontier7970 := by
  have h : ∃ x : Fedorchuk.Space d, ¬ IsOpen ({x} : Set (Fedorchuk.Space d)) := by
    by_contra! he
    have : DiscreteTopology (Fedorchuk.Space d) := discreteTopology_iff_isOpen_singleton.mpr he
    exact Fedorchuk.not_firstCountableTopology d inferInstance
  obtain ⟨x, hx⟩ := h
  let U := ({x} : Set (Fedorchuk.Space d))ᶜ
  have : HereditarilySeparableSpace (Fedorchuk.Space d) := Fedorchuk.hereditarilySeparableSpace
  have : SequentiallyDiscreteSpace (Fedorchuk.Space d) :=
    not_hasNontrivialConvergentSequence_t1_sequentiallyDiscrete
      Fedorchuk.not_hasNontrivialConvergentSequence
  exact ⟨Double U, inferInstance, hs U, seq U,
    noncoherent U isCompact_univ (subset_univ _) fun hc => hx (isClosed_compl_iff.mp hc.isClosed)⟩

/-- TBE-OP-8182. Sequential discreteness excludes injective convergent sequences. -/
public theorem op8182 (d : OrdinalCombinatorics.Diamond) : Curated100Frontier8182 := by
  obtain ⟨X, t, h, hd, hn⟩ := op7970 d
  exact ⟨X, t, h, hn, sequentiallyDiscrete_not_hasNontrivialConvergentSequence⟩

end TopologyByExample.OpenProblems.Resolved.FedorchukPointSplit
