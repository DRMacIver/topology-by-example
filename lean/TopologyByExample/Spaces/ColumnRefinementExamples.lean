/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Spaces.ColumnRefinement
public import TopologyByExample.Theorems.SparseTwin016
public import TopologyByExample.Theorems.Connectedness
public import TopologyByExample.Theorems.ConnectednessExtremes
public import TopologyByExample.Theorems.SubmetrizableRadial
public import Mathlib.Topology.Separation.AlexandrovDiscrete

/-!
# The column refinement of the Cantor set

A chosen frame on the Cantor set gives a finer topology on it. The refined space is totally
separated, submetrizable, pseudocompact, anticompact and meagre. It has cardinality `𝔠` and weight
greater than `𝔠`, and it is not semiregular, countably tight, Lindelöf or countably metacompact and
does not satisfy the countable chain condition.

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

noncomputable section
public section

/-- A frame on the Cantor set. -/
def cantorFrame : Frame C := Frame.cantor_frame.some

/-- The Cantor set, to be given the topology refined by the columns of `cantorFrame`. -/
@[expose] def CantorColumn : Type := C

/-- `CantorColumn` carries the topology of the frame. -/
instance instTopologicalSpaceCantorColumn : TopologicalSpace CantorColumn :=
  cantorFrame.topology

private theorem cantorProps : Properties CantorColumn := properties cantorFrame

/-- `CantorColumn` is totally separated. -/
instance instTotallySeparatedCantorColumn : TotallySeparatedSpace CantorColumn :=
  @totallySeparatedSpace_of_injective C C cantorFrame.topology _ _ _
    (continuous_id_of_le cantorFrame.finer) Function.injective_id

/-- Small subsets of `CantorColumn` are closed, and discrete as subspaces. -/
theorem isClosed_and_isDiscrete_of_small {s : Set CantorColumn} (h : cantorFrame.Small s) :
    IsClosed s ∧ IsDiscrete s :=
  ⟨cantorFrame.isClosed_small h, cantorFrame.isDiscrete_small h⟩

/-- Every column meets a nonempty open set of the Cantor set outside any small set. -/
theorem exists_mem_column {U E : Set C} (hU : IsOpen U) (hne : U.Nonempty)
    (hE : cantorFrame.Small E) (b : C) : ∃ y ∈ U, y ∉ E ∧ y ∈ cantorFrame.column b :=
  cantorFrame.exists_column_point hU hne hE b

/-- A point of an open set `V` of `CantorColumn` has a neighbourhood `U` in the Cantor set such
that `V` meets, outside any small set, every open set of the Cantor set that meets `U`. -/
theorem exists_spread {V : Set CantorColumn} (hV : IsOpen V) {x : C} (hx : x ∈ V) :
    ∃ U : Set C, IsOpen U ∧ x ∈ U ∧ ∀ W E : Set C, IsOpen W → (U ∩ W).Nonempty →
      cantorFrame.Small E → ∃ y ∈ V, y ∈ W ∧ y ∉ E :=
  cantorFrame.spread hV hx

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
