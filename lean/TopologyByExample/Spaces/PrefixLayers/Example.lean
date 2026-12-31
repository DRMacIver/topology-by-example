/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PrefixLayers.Line
public import TopologyByExample.Theorems.PrefixLayers.Clopen
public import TopologyByExample.Theorems.PrefixLayers.Complete
public import TopologyByExample.Theorems.PrefixLayers.Separate
public import TopologyByExample.Spaces.CompactHausdorffBatch4Independence
public import TopologyByExample.Theorems.SeparationMore

/-!
# Point-countable regions of the Suslin double arrow

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.PrefixLayers

noncomputable section

open Function

variable {I K : Type} [TopologicalSpace K]

open SuslinDoubleArrow MrowkaQSetConstruction

namespace Example

variable (ht : SuslinLine.ExistsBinarySouslinTree)

theorem choose_diagram :
    ∃ d : Diagram Stage (ConditionalSpace ht), d.PointCountable ∧
      (NormalSpace (MrowkaQSet cantorQ) → d.Coding) := by
  have := Conditional.zeroDimensionalSpace (h := ht)
  have := Conditional.compactSpace (h := ht)
  have := Conditional.perfectlyNormalSpace (h := ht)
  exact line_diagram cantorQ_card Conditional.exists_linearOrder_orderTopology
    Conditional.not_separableSpace

/-- Binary layers of the Suslin double arrow with point-countable regions. -/
def data := (choose_diagram ht).choose

/-- The space of binary layers of the Suslin double arrow. -/
abbrev Space := (data ht).Space

theorem nontrivial : Nontrivial (Space ht) := by
  have := stage_uncountable
  obtain ⟨i, j, h⟩ := exists_pair_ne Stage
  exact ⟨Diagram.Space.tip i, Diagram.Space.tip j, fun he ↦ h (Diagram.Space.tip.inj he)⟩

theorem nonempty : Nonempty (Space ht) := @Nontrivial.to_nonempty _ (nontrivial ht)

theorem compact_neighbourhoods : WeaklyLocallyCompactSpace (Space ht) := by
  have := Conditional.compactSpace (h := ht)
  exact (data ht).compact_neighbourhoods

theorem clopen_basis : ZeroDimensionalSpace (Space ht) := by
  have := Conditional.zeroDimensionalSpace (h := ht)
  exact (data ht).zero

theorem points_closed : T1Space (Space ht) := by
  have := Conditional.t2Space (h := ht)
  exact inferInstanceAs (T1Space (data ht).Space)

theorem hausdorff : T2Space (Space ht) := by
  have := points_closed ht
  have := clopen_basis ht
  infer_instance

theorem cech : CechCompleteSpace (Space ht) := by
  have := hausdorff ht
  have := compact_neighbourhoods ht
  exact CechCompleteSpace.of_weaklyLocallyCompact

theorem gdelta : GDeltaSpace (Space ht) := by
  have := Conditional.perfectlyNormalSpace (h := ht)
  exact ⟨fun _ hf ↦ (data ht).closed_gdelta hf⟩

theorem ccc : ∀ S : Set (Set (Space ht)), (∀ U ∈ S, IsOpen U ∧ U.Nonempty) →
    S.PairwiseDisjoint id → S.Countable :=
  (data ht).ccc Conditional.countableChainCondition

theorem not_star : ¬StarCover.StronglyStarLindelof (Space ht) := by
  have := stage_uncountable
  exact (data ht).not_strongly_star (choose_diagram ht).choose_spec.1

end Example

end

end TopologyByExample.PrefixLayers
