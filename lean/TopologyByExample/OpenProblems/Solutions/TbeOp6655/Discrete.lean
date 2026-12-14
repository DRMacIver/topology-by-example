/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.DiscreteSupportExtension
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard01
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard02
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
import TopologyByExample.Theorems.AntiSequential
import TopologyByExample.Theorems.ChartCardinality
import TopologyByExample.Theorems.CompactBiconnectedAndIndiscreteTransfers
import TopologyByExample.Theorems.CompactHausdorffCore
import TopologyByExample.Theorems.CompactnessVariants
import TopologyByExample.Theorems.CountableChainCondition
import TopologyByExample.Theorems.DomainTheoryCore
import TopologyByExample.Theorems.SizeThreeGapResolutions

/-!
# Further properties of the finite support extension of a large discrete space

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp6655.Discrete

open FrontierMined FiniteSupportExtension Cardinal

private abbrev Labels := WithDiscreteTopology (Set (Set ℝ))

private abbrev Space := FiniteSupportExtension Labels

private theorem large_labels : 2 ^ 𝔠 < #Labels := by
  rw [mk_congr (WithTopology.equiv (Set (Set ℝ)) ⊥), mk_set, mk_set, mk_real]
  exact cantor _

private theorem many_labels : Uncountable Labels :=
  aleph0_lt_mk_iff.mp ((aleph0_le_continuum.trans_lt (cantor _)).trans large_labels)

attribute [local instance] many_labels

private theorem large : ¬ #Space ≤ 2 ^ 𝔠 := by
  rw [mk_eq]
  exact large_labels.not_ge

private theorem noWeight : ¬ WeightAtMostContinuum Space :=
  not_weight_of_discrete ((cantor _).trans large_labels)

private theorem anti : AnticompactSpace Space := anticompact_of_discrete

private theorem has_ultraconnected : UltraconnectedSpace Space := inferInstance

private theorem no_secondCountable : ¬(SecondCountableTopology Space) := by
  intro h
  apply not_lindelof (Y := Labels)
  exact inferInstance

private theorem no_nontrivialConvergentSequence : ¬(HasNontrivialConvergentSequence Space) := by
  have := anti
  exact not_hasNontrivialConvergentSequence_of_anticompactSpace

private theorem no_sigmaCompact : ¬(SigmaCompactSpace Space) := by
  intro h
  apply not_lindelof (Y := Labels)
  exact inferInstance

private theorem no_sigmaLocallyCompact : ¬(SigmaCompactSpace Space ∧ WeaklyLocallyCompactSpace
    Space) := by
  intro h
  apply no_sigmaCompact
  exact sigmaCompactSpace_of_sigmaLocallyCompact h

private theorem no_countable : ¬(Countable Space) := by
  intro h
  apply not_lindelof (Y := Labels)
  exact inferInstance

private theorem no_separable : ¬(SeparableSpace Space) := by
  intro h
  apply not_ccc_of_discrete (Y := Labels)
  exact countableChainCondition_of_separableSpace

private theorem no_cardinalityLessThanC : ¬(Cardinal.mk Space < Cardinal.continuum) := by
  intro h
  apply large
  exact cardinalityLessThanContinuum_atMost h

private theorem no_sequentiallyCompact : ¬(SeqCompactSpace Space) := by
  intro h
  apply not_countablyCompact_of_discrete (Y := Labels)
  exact inferInstance

private theorem no_hereditarilySeparable : ¬(HereditarilySeparableSpace Space) := by
  intro h
  apply no_separable
  exact CompactHausdorff.hereditarilySeparable_separable

private theorem no_hereditarilyLindelof : ¬(HereditarilyLindelofSpace Space) := by
  intro h
  apply not_lindelof (Y := Labels)
  exact inferInstance

private theorem has_pathConnected : PathPreconnectedSpace Space :=
  inferInstance

private theorem no_countablyMetacompact : ¬(CountablyMetacompactSpace Space) := by
  intro h
  apply not_countablyCompact_of_discrete (Y := Labels)
  exact countablyCompactSpace_of_ultraconnectedSpace_of_countablyMetacompactSpace

private theorem has_locallyCompact : LocallyCompactSpace Space := by
  have := alexandrov_of_discrete (Y := Labels)
  exact inferInstance

private theorem has_weaklyLocallyCompact : WeaklyLocallyCompactSpace Space := by
  have := has_locallyCompact
  exact weaklyLocallyCompactSpace_of_locallyCompactSpace

private theorem no_compact : ¬(CompactSpace Space) := by
  intro h
  apply not_countablyCompact_of_discrete (Y := Labels)
  exact inferInstance

private theorem no_locallyRelativelyCompact : ¬(LocallyRelativelyCompactSpace Space) := by
  intro h
  apply no_compact
  exact SizeThreeGapResolutions.compactSpace_of_locallyRelativelyCompact_ultraconnected

private theorem no_countablyParacompact : ¬(CountablyParacompactSpace Space) := by
  intro h
  apply no_countablyMetacompact
  exact inferInstance

private theorem no_paracompact : ¬(ParacompactSpace Space) := by
  intro h
  apply no_countablyParacompact
  exact inferInstance

private theorem no_hereditarilyParacompact : ¬(HereditarilyParacompactSpace Space) := by
  intro h
  apply no_paracompact
  exact CompactHausdorff.hereditarilyParacompact_paracompact

private theorem has_coreCompact : CoreCompactSpace Space := by
  have := has_locallyCompact
  exact coreCompactSpace_of_locallyCompactSpace

private theorem no_metacompact : ¬(MetacompactSpace Space) := by
  intro h
  apply no_countablyMetacompact
  exact inferInstance

/-- TBE-OP-7202 follows from the finite support extension of a large discrete space. -/
theorem op7202 : Curated100Frontier7202 :=
  ⟨Space, inferInstance, anti, has_ultraconnected, no_secondCountable⟩

/-- TBE-OP-7349 follows from the finite support extension of a large discrete space. -/
theorem op7349 : Curated100Frontier7349 :=
  ⟨Space, inferInstance, has_ultraconnected, no_nontrivialConvergentSequence,
    no_secondCountable⟩

/-- TBE-OP-7409 follows from the finite support extension of a large discrete space. -/
theorem op7409 : Curated100Frontier7409 :=
  ⟨Space, inferInstance, anti, has_ultraconnected, no_sigmaLocallyCompact⟩

/-- TBE-OP-7451 follows from the finite support extension of a large discrete space. -/
theorem op7451 : Curated100Frontier7451 :=
  ⟨Space, inferInstance, anti, has_ultraconnected, no_countable⟩

/-- TBE-OP-7689 follows from the finite support extension of a large discrete space. -/
theorem op7689 : Curated100Frontier7689 :=
  ⟨Space, inferInstance, anti, has_ultraconnected, not_ccc_of_discrete⟩

/-- TBE-OP-7722 follows from the finite support extension of a large discrete space. -/
theorem op7722 : Curated100Frontier7722 :=
  ⟨Space, inferInstance, anti, has_ultraconnected, no_separable⟩

/-- TBE-OP-7824 follows from the finite support extension of a large discrete space. -/
theorem op7824 : Curated100Frontier7824 :=
  ⟨Space, inferInstance, has_ultraconnected, no_countable, no_nontrivialConvergentSequence⟩

/-- TBE-OP-7886 follows from the finite support extension of a large discrete space. -/
theorem op7886 : Curated100Frontier7886 :=
  ⟨Space, inferInstance, anti, has_ultraconnected, no_cardinalityLessThanC⟩

/-- TBE-OP-8069 follows from the finite support extension of a large discrete space. -/
theorem op8069 : Curated100Frontier8069 :=
  ⟨Space, inferInstance, semiregular_of_discrete, has_ultraconnected,
    not_countablyCompact_of_discrete⟩

/-- TBE-OP-8076 follows from the finite support extension of a large discrete space. -/
theorem op8076 : Curated100Frontier8076 :=
  ⟨Space, inferInstance, semiregular_of_discrete, has_ultraconnected, no_sequentiallyCompact⟩

/-- TBE-OP-8105 follows from the finite support extension of a large discrete space. -/
theorem op8105 : Curated100Frontier8105 :=
  ⟨Space, inferInstance, has_ultraconnected, no_nontrivialConvergentSequence,
    no_sigmaLocallyCompact⟩

/-- TBE-OP-8195 follows from the finite support extension of a large discrete space. -/
theorem op8195 : Curated100Frontier8195 :=
  ⟨Space, inferInstance, anti, has_ultraconnected, large⟩

/-- TBE-OP-8196 follows from the finite support extension of a large discrete space. -/
theorem op8196 : Curated100Frontier8196 :=
  ⟨Space, inferInstance, anti, has_ultraconnected, not_lindelof⟩

/-- TBE-OP-8222 follows from the finite support extension of a large discrete space. -/
theorem op8222 : Curated100Frontier8222 :=
  ⟨Space, inferInstance, has_ultraconnected, no_nontrivialConvergentSequence,
    no_sigmaCompact⟩

/-- TBE-OP-8402 follows from the finite support extension of a large discrete space. -/
theorem op8402 : Curated100Frontier8402 :=
  ⟨Space, inferInstance, anti, has_ultraconnected, no_hereditarilySeparable⟩

/-- TBE-OP-8568 follows from the finite support extension of a large discrete space. -/
theorem op8568 : Curated100Frontier8568 :=
  ⟨Space, inferInstance, anti, has_ultraconnected, no_hereditarilyLindelof⟩

/-- TBE-OP-8664 follows from the finite support extension of a large discrete space. -/
theorem op8664 : Curated100Frontier8664 :=
  ⟨Space, inferInstance, anti, has_pathConnected, no_separable⟩

/-- TBE-OP-8896 follows from the finite support extension of a large discrete space. -/
theorem op8896 : Curated100Frontier8896 :=
  ⟨Space, inferInstance, has_ultraconnected, no_nontrivialConvergentSequence,
    no_hereditarilySeparable⟩

/-- TBE-OP-8897 follows from the finite support extension of a large discrete space. -/
theorem op8897 : Curated100Frontier8897 :=
  ⟨Space, inferInstance, semiregular_of_discrete, has_ultraconnected, not_lindelof⟩

/-- TBE-OP-8990 follows from the finite support extension of a large discrete space. -/
theorem op8990 : Curated100Frontier8990 :=
  ⟨Space, inferInstance, has_pathConnected, no_nontrivialConvergentSequence, no_separable⟩

/-- TBE-OP-9012 follows from the finite support extension of a large discrete space. -/
theorem op9012 : Curated100Frontier9012 :=
  ⟨Space, inferInstance, anti, has_ultraconnected, noWeight⟩

/-- TBE-OP-9084 follows from the finite support extension of a large discrete space. -/
theorem op9084 : Curated100Frontier9084 :=
  ⟨Space, inferInstance, has_ultraconnected, not_ccc_of_discrete,
    no_nontrivialConvergentSequence⟩

/-- TBE-OP-9161 follows from the finite support extension of a large discrete space. -/
theorem op9161 : Curated100Frontier9161 :=
  ⟨Space, inferInstance, has_ultraconnected, no_cardinalityLessThanC,
    no_nontrivialConvergentSequence⟩

/-- TBE-OP-9168 follows from the finite support extension of a large discrete space. -/
theorem op9168 : Curated100Frontier9168 :=
  ⟨Space, inferInstance, has_ultraconnected, no_nontrivialConvergentSequence,
    no_hereditarilyLindelof⟩

/-- TBE-OP-9181 follows from the finite support extension of a large discrete space. -/
theorem op9181 : Curated100Frontier9181 :=
  ⟨Space, inferInstance, anti, has_pathConnected, not_ccc_of_discrete⟩

/-- TBE-OP-9358 follows from the finite support extension of a large discrete space. -/
theorem op9358 : Curated100Frontier9358 :=
  ⟨Space, inferInstance, has_ultraconnected, no_nontrivialConvergentSequence, no_separable⟩

/-- TBE-OP-9582 follows from the finite support extension of a large discrete space. -/
theorem op9582 : Curated100Frontier9582 :=
  ⟨Space, inferInstance, has_pathConnected, not_ccc_of_discrete,
    no_nontrivialConvergentSequence⟩

/-- TBE-OP-9590 follows from the finite support extension of a large discrete space. -/
theorem op9590 : Curated100Frontier9590 :=
  ⟨Space, inferInstance, has_ultraconnected, no_nontrivialConvergentSequence, not_lindelof⟩

/-- TBE-OP-9781 follows from the finite support extension of a large discrete space. -/
theorem op9781 : Curated100Frontier9781 :=
  ⟨Space, inferInstance, alexandrov_of_discrete, semiregular_of_discrete,
    no_countablyMetacompact⟩

/-- TBE-OP-9880 follows from the finite support extension of a large discrete space. -/
theorem op9880 : Curated100Frontier9880 :=
  ⟨Space, inferInstance, has_ultraconnected, large, no_nontrivialConvergentSequence⟩

/-- TBE-OP-9941 follows from the finite support extension of a large discrete space. -/
theorem op9941 : Curated100Frontier9941 :=
  ⟨Space, inferInstance, semiregular_of_discrete, has_weaklyLocallyCompact,
    no_locallyRelativelyCompact⟩

/-- TBE-OP-9954 follows from the finite support extension of a large discrete space. -/
theorem op9954 : Curated100Frontier9954 :=
  ⟨Space, inferInstance, has_locallyCompact, semiregular_of_discrete,
    no_locallyRelativelyCompact⟩

/-- TBE-OP-10049 follows from the finite support extension of a large discrete space. -/
theorem op10049 : Curated100Frontier10049 :=
  ⟨Space, inferInstance, has_ultraconnected, no_nontrivialConvergentSequence, noWeight⟩

/-- TBE-OP-10278 follows from the finite support extension of a large discrete space. -/
theorem op10278 : Curated100Frontier10278 :=
  ⟨Space, inferInstance, alexandrov_of_discrete, semiregular_of_discrete, no_paracompact⟩

/-- TBE-OP-10422 follows from the finite support extension of a large discrete space. -/
theorem op10422 : Curated100Frontier10422 :=
  ⟨Space, inferInstance, alexandrov_of_discrete, semiregular_of_discrete,
    no_hereditarilyParacompact⟩

/-- TBE-OP-10544 follows from the finite support extension of a large discrete space. -/
theorem op10544 : Curated100Frontier10544 :=
  ⟨Space, inferInstance, alexandrov_of_discrete, semiregular_of_discrete,
    no_locallyRelativelyCompact⟩

/-- TBE-OP-10579 follows from the finite support extension of a large discrete space. -/
theorem op10579 : Curated100Frontier10579 :=
  ⟨Space, inferInstance, has_coreCompact, semiregular_of_discrete, no_locallyRelativelyCompact⟩

/-- TBE-OP-10650 follows from the finite support extension of a large discrete space. -/
theorem op10650 : Curated100Frontier10650 :=
  ⟨Space, inferInstance, alexandrov_of_discrete, semiregular_of_discrete,
    no_countablyParacompact⟩

/-- TBE-OP-10651 follows from the finite support extension of a large discrete space. -/
theorem op10651 : Curated100Frontier10651 :=
  ⟨Space, inferInstance, alexandrov_of_discrete, semiregular_of_discrete, no_metacompact⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp6655.Discrete
