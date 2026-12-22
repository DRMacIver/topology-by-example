/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Spaces.ColumnRefinement
public import TopologyByExample.Theorems.AntiSequential
public import TopologyByExample.Theorems.Connectedness
public import TopologyByExample.Theorems.ConnectednessExtremes
public import TopologyByExample.Theorems.SubmetrizableRadial
public import Mathlib.Topology.Separation.AlexandrovDiscrete

/-!
# Column refinement examples

Extracts the column refinements of the rigid dendrite and the Cantor set into concrete spaces
in `TopologyByExample.Spaces`. Both are submetrizable, pseudocompact, anticompact, sequentially
discrete, meagre spaces of cardinality `𝔠` with weight strictly greater than `𝔠` that fail
semiregularity, countable tightness, Lindelöf, countable metacompactness, and the countable
chain condition.

Extracted from `TopologyByExample.OpenProblems.Solutions.ColumnProperties` (written by Codex
under the direction of Evgenii Pavlov) by Gemini (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

open Set TopologicalSpace Cardinal

namespace TopologyByExample.ColumnRefinementExamples

open ColumnRefinement

/-- Properties common to the column refinements of compact metrizable perfect spaces. -/
public structure Properties (X : Type) [TopologicalSpace X] : Prop where
  /-- The space has cardinality `𝔠`. -/
  card : #X = 𝔠
  /-- The space is submetrizable. -/
  submetric : SubmetrizableSpace X
  /-- The space is pseudocompact. -/
  pseudo : PseudocompactSpace X
  /-- The space is anticompact. -/
  anti : AnticompactSpace X
  /-- The space is meagre. -/
  meagre : IsMeagre (univ : Set X)
  /-- The space is not countably tight. -/
  tight : ¬CountablyTightSpace X
  /-- The space is not semiregular. -/
  semi : ¬SemiregularSpace X
  /-- The space does not have weight at most `𝔠`. -/
  weight : ¬WeightAtMostContinuum X
  /-- The space is not Lindelöf. -/
  lindelof : ¬LindelofSpace X
  /-- The space is not countably metacompact. -/
  countMeta : ¬CountablyMetacompactSpace X
  /-- The space does not satisfy the countable chain condition. -/
  ccc : ¬∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable

private theorem properties {X : Type} [TopologicalSpace X] [CompactSpace X]
    [MetrizableSpace X] [SecondCountableTopology X] [PerfectSpace X] (p : Frame X) :
    @Properties X p.topology :=
  @Properties.mk X p.topology p.cardinal_eq_continuum p.submetrizableSpace p.pseudocompactSpace
    p.anticompact p.meagre p.not_countablyTight p.not_semiregular p.not_weightAtMostContinuum
    p.not_lindelof p.not_countablyMetacompact p.not_ccc

/-- Existence of the column refinement of the Cantor set. -/
public theorem cantor_exists :
    ∃ (X : Type) (_ : TopologicalSpace X), Properties X ∧ TotallySeparatedSpace X := by
  obtain ⟨p⟩ := Frame.cantor_frame
  have hid : @Continuous C C p.topology _ id := continuous_id_of_le p.finer
  exact ⟨_, p.topology, properties p,
    @totallySeparatedSpace_of_injective C C p.topology _ _ _ hid Function.injective_id⟩

noncomputable section
public section

/-- The column refinement of the Cantor set. -/
abbrev CantorColumn : Type := cantor_exists.choose

/-- Topology on `CantorColumn`. -/
instance instTopologicalSpaceCantorColumn : TopologicalSpace CantorColumn :=
  cantor_exists.choose_spec.choose

private theorem cantorProps : Properties CantorColumn :=
  cantor_exists.choose_spec.choose_spec.1

/-- `CantorColumn` is totally separated. -/
instance instTotallySeparatedCantorColumn : TotallySeparatedSpace CantorColumn :=
  cantor_exists.choose_spec.choose_spec.2

/-- `CantorColumn` has cardinality `𝔠`. -/
theorem cardinal_cantorColumn : #CantorColumn = 𝔠 := cantorProps.card

/-- `CantorColumn` is submetrizable. -/
instance instSubmetrizableCantorColumn : SubmetrizableSpace CantorColumn := cantorProps.submetric

/-- `CantorColumn` is pseudocompact. -/
instance instPseudocompactCantorColumn : PseudocompactSpace CantorColumn := cantorProps.pseudo

/-- `CantorColumn` is anticompact. -/
instance instAnticompactCantorColumn : AnticompactSpace CantorColumn := cantorProps.anti

/-- `CantorColumn` is not of second category. -/
theorem not_secondCategory_cantorColumn : ¬ ¬ IsMeagre (univ : Set CantorColumn) :=
  not_not.mpr cantorProps.meagre

/-- `CantorColumn` is not countably tight. -/
theorem not_countablyTight_cantorColumn : ¬CountablyTightSpace CantorColumn := cantorProps.tight

/-- `CantorColumn` is not semiregular. -/
theorem not_semiregular_cantorColumn : ¬SemiregularSpace CantorColumn := cantorProps.semi

/-- `CantorColumn` does not have weight at most `𝔠`. -/
theorem not_weightAtMostContinuum_cantorColumn : ¬WeightAtMostContinuum CantorColumn :=
  cantorProps.weight

/-- `CantorColumn` is not Lindelöf. -/
theorem not_lindelof_cantorColumn : ¬LindelofSpace CantorColumn := cantorProps.lindelof

/-- `CantorColumn` is not countably metacompact. -/
theorem not_countablyMetacompact_cantorColumn : ¬CountablyMetacompactSpace CantorColumn :=
  cantorProps.countMeta

/-- `CantorColumn` does not satisfy the countable chain condition. -/
theorem not_ccc_cantorColumn :
    ¬∀ S : Set (Set CantorColumn), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable := cantorProps.ccc

end
end

end TopologyByExample.ColumnRefinementExamples
