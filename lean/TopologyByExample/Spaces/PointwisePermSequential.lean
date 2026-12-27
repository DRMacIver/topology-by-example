/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PointwisePermTight
public import TopologyByExample.Theorems.SigmaGroupGame
import TopologyByExample.Theorems.CompactHausdorffCore

/-!
# Exactly which groups are sequential

The finitary subgroup detects uncountable tightness as soon as one
permutation has uncountable support. With countable supports, the
coordinate embedding gives a winning neighbourhood strategy.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.PointwisePerm

open OrdinalFunction

namespace Data

variable (d : Data)

theorem sigma (h : d.Supported) : SigmaEmbedding d.Space := by
  refine ⟨d.I, fun _ ↦ WithDiscreteTopology d.I, fun _ ↦ inferInstance,
    WithTopology.toTopology ⊥, d.code, fun _ ↦ inferInstance, d.embedding, ?_⟩
  intro g
  have hc : (moved (d.act g)).Countable := h g
  apply hc.mono
  intro i hi
  change d.act g i ≠ i
  exact fun he ↦ hi (congrArg (WithTopology.toTopology ⊥) he)

theorem game (h : d.Supported) : WSpace d.Space :=
  SigmaGroup.wSpace (d.sigma h)

theorem supported_of_sequential [SequentialSpace d.Space] : d.Supported :=
  d.countable_iff.mp CompactHausdorff.sequential_countablyTight

theorem sequential_iff : SequentialSpace d.Space ↔ d.Supported := by
  refine ⟨fun _ ↦ d.supported_of_sequential, ?_⟩
  intro h
  have := d.game h
  have : FrechetUrysohnSpace d.Space := WSpace.frechet
  infer_instance

theorem sigma_iff : SigmaEmbedding d.Space ↔ d.Supported := by
  refine ⟨fun h ↦ ?_, d.sigma⟩
  have := SigmaGroup.wSpace h
  have : FrechetUrysohnSpace d.Space := WSpace.frechet
  exact d.supported_of_sequential

theorem game_iff : WSpace d.Space ↔ d.Supported := by
  refine ⟨fun _ ↦ ?_, d.game⟩
  have : FrechetUrysohnSpace d.Space := WSpace.frechet
  exact d.supported_of_sequential

theorem frechet_iff : FrechetUrysohnSpace d.Space ↔ d.Supported := by
  refine ⟨fun _ ↦ d.supported_of_sequential, ?_⟩
  intro h
  have := d.game h
  exact WSpace.frechet

end Data

end TopologyByExample.PointwisePerm
