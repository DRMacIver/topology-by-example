/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.CompactHausdorff
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.OpenProblems.Resolved.FrontierMinedCompactHausdorff
public import TopologyByExample.Spaces.CompactHausdorffBatch8Fedorchuk77
import TopologyByExample.Spaces.SlalomCompactum
import TopologyByExample.Theorems.AlephOneSequences
import TopologyByExample.Theorems.CompactHausdorffClasses
import TopologyByExample.Theorems.CompactHausdorffCore

/-!
# Compactness questions from the frontier comparison

The slalom compactum gives an unconditional example for 4946. The connected
Fedorchuk compactum supplies the missing direction of 4944. For 8948 the
cardinality under CH is exactly ℵ₁, where compactness suffices for sequential
compactness even without a separation axiom. We also expose the two components
of the existing split for 4844 separately.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

open Cardinal

namespace TopologyByExample.OpenProblems.Solutions.CompactFrontierRecheck

open FrontierMined

/-- The diamond direction of TBE-OP-4844. -/
public theorem op4844 : OrdinalCombinatorics.Diamond → ChFrontier43NotCardLeCAndSeqCompactAndHsep :=
  LargeSequentialProfiles.split.1

/-- The MA(ℵ₁) direction of TBE-OP-4844. -/
public theorem not_op4844 : SetTheory.MartinsAxiomKappa (aleph 1) →
    ¬ ChFrontier43NotCardLeCAndSeqCompactAndHsep :=
  LargeSequentialProfiles.split.2

/-- For TBE-OP-4944 the connected Fedorchuk space is infinite and has no
nontrivial convergent sequences. -/
public theorem op4944 (h : CardinalCharacteristics.splittingNumber = aleph 1 ∧
    (2 : Cardinal.{0}) ^ aleph 1 = continuum) :
    CompactHausdorffFrontierCardAtMostCNotSeqCompact := by
  obtain ⟨hs, hp⟩ := h
  refine ⟨Fedorchuk77Conn.Space hs hp, inferInstance, inferInstance, inferInstance,
    Fedorchuk77Conn.cardinalityAtMostContinuum hs hp, ?_⟩
  intro hseq
  have : Finite (Fedorchuk77Conn.Space hs hp) :=
    CompactHausdorff.finite_of_seqCompact_not_hasNontrivialConvergentSequence
      (Fedorchuk77Conn.not_hasNontrivialConvergentSequence hs hp)
  exact Fedorchuk77Conn.not_ccc hs hp fun S _ _ ↦ Set.to_countable S

/-- The slalom compactum witnesses TBE-OP-4946 in ZFC. -/
public theorem op4946 : CompactHausdorffFrontierNotSeparableCccNotContainsBetaNat := by
  refine ⟨SlalomChain.Space, inferInstance, inferInstance, inferInstance,
    SlalomChain.not_separable, SlalomChain.ccc, ?_⟩
  intro h
  exact CompactHausdorff.containsBetaNat_t2_not_seqCompact SlalomChain.seqCompactSpace

/-- TBE-OP-8948 has a negative answer under CH, without assuming Hausdorffness. -/
public theorem not_op8948 (h : continuum.{0} = aleph 1) : ¬ Curated100Frontier8948 := by
  rintro ⟨X, t, hsize, hc, hn⟩
  exact hn (SequenceLimits.seqCompact_of_alephOne (hsize.trans h))

end TopologyByExample.OpenProblems.Solutions.CompactFrontierRecheck
