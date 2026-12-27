/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CountablyClosed.AddSubsets
public import TopologyByExample.Forcing.CountablyClosed.AddSubsetsChain
public import TopologyByExample.Forcing.CountablyClosed.Basic
public import TopologyByExample.Forcing.CountablyClosed.NewSubsets
public import TopologyByExample.Forcing.CountablyClosed.SouslinTrees
public import TopologyByExample.Forcing.HigherSouslin.Cardinals
public import TopologyByExample.Forcing.HigherSouslin.Chains
public import TopologyByExample.Forcing.HigherSouslin.Distributive
public import TopologyByExample.Forcing.HigherSouslin.GenericTree
public import TopologyByExample.Forcing.HigherSouslin.LowerBounds
public import TopologyByExample.Forcing.HigherSouslin.Model
public import TopologyByExample.Forcing.HigherSouslin.Poset
public import TopologyByExample.Forcing.HigherSouslin.PosetSize
public import TopologyByExample.Forcing.HigherSouslin.Sealing
public import TopologyByExample.Forcing.HigherSouslin.Sentence
public import TopologyByExample.Forcing.HigherSouslin.Sequences
public import TopologyByExample.Forcing.HigherSouslin.SmallForcing
public import TopologyByExample.Forcing.HigherSouslin.Souslin
public import TopologyByExample.Forcing.LeftSeparated.Cellularity
public import TopologyByExample.Forcing.LeftSeparated.ChainCondition
public import TopologyByExample.Forcing.LeftSeparated.Closed
public import TopologyByExample.Forcing.LeftSeparated.GenericBase
public import TopologyByExample.Forcing.LeftSeparated.Lindelof
public import TopologyByExample.Forcing.LeftSeparated.Poset
public import TopologyByExample.Forcing.LeftSeparated.Principles
public import TopologyByExample.Forcing.LeftSeparated.Sentences
public import TopologyByExample.Forcing.PowerFunction.CohenAlephNat
public import TopologyByExample.Forcing.Preservation.Aleph2CC
public import TopologyByExample.Forcing.Preservation.GCHAleph2CC
public import TopologyByExample.Forcing.Sequence.Binary
import Mathlib.Tactic.Lemma

/-!
# A model of GCH with small neighbourhood bases

Some countable transitive model of GCH has two systems of countable clopen neighbourhood bases on
`ω₂` in which disjoint families of basic sets have size at most `ℵ₁`. In the first every basic cover
has a subcover of size at most `ℵ₁`; in the second some closed discrete set has size `ℵ₂`. The model
is a forcing extension of a model of GCH.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

/-!
## A model of GCH with both principles
-/

section

/-- There is a countable transitive model of GCH with two first-countable clopen bases on `ω₂` in
which disjoint families of basic sets have size at most `ℵ₁`: in the first every basic cover has a
subcover of size at most `ℵ₁`, in the second some closed discrete set has size `ℵ₂`. -/
theorem exists_ctm_gch_leftSepBase :
    ∃ M : CTM.{u}, GCHIn M.carrier ∧ ExistsSmallLindelofBaseIn M.carrier ∧
      ExistsClosedDiscreteBaseIn M.carrier := by
  obtain ⟨M₀, _, hGCH₀, _, _⟩ := exists_ctm_constructible.{u}
  have : TransitiveModel M₀.carrier := M₀.model
  let poset := leftSepBasePoset M₀.carrier
  obtain ⟨G, hG, _⟩ := exists_generic M₀ poset poset.one_mem_P
  let M₁ := M₀.extend poset hG
  have : TransitiveModel M₁.carrier := M₁.model
  have hClosed := leftSepBasePoset_countablyClosed (M := M₀.carrier)
  have hCC := leftSepBasePoset_aleph2_cc (M := M₀.carrier) hGCH₀
  have hSize := leftSepBasePoset_P_size (M := M₀.carrier) hGCH₀
  have hGCH₁ : GCHIn M₁.carrier :=
    countablyClosed_aleph2CC_small_preserves_gchIn M₀ poset hGCH₀ hClosed hCC hSize hG
  obtain ⟨B1G, hB1M, hB1Base, hB1Inc, _, _⟩ := genericLeftSepBase_spec M₀ hGCH₀ hG true
  obtain ⟨B2G, hB2M, hB2Base, hB2Inc, _, hB2CD⟩ := genericLeftSepBase_spec M₀ hGCH₀ hG false
  have hB1Cell : HasBasicCellularityAleph1In M₁.carrier B1G :=
    genericLeftSepBase_cellularity M₀ hGCH₀ hG true hB1Inc
  have hB2Cell : HasBasicCellularityAleph1In M₁.carrier B2G :=
    genericLeftSepBase_cellularity M₀ hGCH₀ hG false hB2Inc
  have hB1Lind : HasBasicLindelofAleph1In M₁.carrier B1G :=
    genericLeftSepBase_lindelof M₀ hGCH₀ hG hB1Base.2.1 hB1Inc
  exact ⟨M₁, hGCH₁, ⟨B1G, hB1M, hB1Base, hB1Cell, hB1Lind⟩,
    ⟨B2G, hB2M, hB2Base, hB2Cell, hB2CD rfl⟩⟩

/-- The same with sentences: some countable transitive model satisfies the sentence
`gchSentence ∧ (existsSmallLindelofBaseSentence ∧ existsClosedDiscreteBaseSentence)`. -/
theorem exists_ctm_satisfies_gch_and_leftSepBase :
    ∃ M : CTM.{u}, Satisfies M.carrier
      (gchSentence.and (existsSmallLindelofBaseSentence.and existsClosedDiscreteBaseSentence)) := by
  obtain ⟨M, hGCH, hD1, hD2⟩ := exists_ctm_gch_leftSepBase.{u}
  have : TransitiveModel M.carrier := M.model
  refine ⟨M, ?_⟩
  simp only [Satisfies, Realize]
  exact ⟨(satisfies_gchSentence_iff (M := M.carrier)).mpr hGCH,
    (satisfies_existsSmallLindelofBaseSentence_iff (M := M.carrier)).mpr hD1,
    (satisfies_existsClosedDiscreteBaseSentence_iff (M := M.carrier)).mpr hD2⟩

end

end TopologyByExample.Forcing
