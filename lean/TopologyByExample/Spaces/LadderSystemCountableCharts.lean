/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.StarCountableCovers
public import TopologyByExample.Theorems.TinyBundle004
public import TopologyByExample.Theorems.TinyBundle009

/-!
# Countable local charts and point-countable bases

In a locally countable first countable space, refine a cover by
countable open sets to a point-countable cover. Bases within the
members can be numbered together in each component of the
intersection graph.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.LadderSystems

open Set Topology TopologicalSpace

variable {X : Type*} [TopologicalSpace X]

/-- A basis in which each point belongs to only countably many members. -/
def HasPointCountableBase (X : Type*) [TopologicalSpace X] : Prop :=
  ∃ B : Set (Set X), IsTopologicalBasis B ∧ ∀ p, {U ∈ B | p ∈ U}.Countable

theorem HasPointCountableBase.metaLindelof (h : HasPointCountableBase X) :
    MetaLindelofSpace X := by
  obtain ⟨B, hb, hc⟩ := h
  constructor
  intro U ho hu
  let V := {W ∈ B | ∃ u ∈ U, W ⊆ u}
  have hp (x : X) : {v ∈ V | x ∈ v}.Countable := by
    refine (hc x).mono ?_
    exact fun _ h ↦ ⟨h.1.1, h.2⟩
  refine ⟨fun _ ↦ V, fun _ ↦ ⟨fun _ hv ↦ hb.isOpen hv.1, ?_, fun _ hv ↦ hv.2⟩, hp⟩
  refine eq_univ_of_forall fun x ↦ ?_
  obtain ⟨u, hU, hx⟩ := hu.ge (mem_univ x)
  obtain ⟨b, hB, hxb, hs⟩ := hb.exists_subset_of_mem_open hx (ho u hU)
  exact ⟨b, ⟨hB, u, hU, hs⟩, hxb⟩

theorem pointCountable_of_sigmaLocallyFiniteBase [SigmaLocallyFiniteBase X] :
    HasPointCountableBase X := by
  obtain ⟨B, hb, hf⟩ := SigmaLocallyFiniteBase.exists_basis (X := X)
  refine ⟨_, hb, fun p ↦ ?_⟩
  refine (countable_iUnion fun n ↦ ((hf n).point_finite p).countable.image Subtype.val).mono ?_
  rintro U ⟨hu, hp⟩
  obtain ⟨n, hn⟩ := mem_iUnion.mp hu
  exact mem_iUnion.mpr ⟨n, ⟨U, hn⟩, hp, rfl⟩

theorem pointCountable_of_metric [MetrizableSpace X] : HasPointCountableBase X := by
  have := sigmaLocallyFiniteBase_of_metrizableSpace (X := X)
  exact pointCountable_of_sigmaLocallyFiniteBase

/-- Combine the countable neighbourhood bases of the points of each chart. -/
theorem sigmaLocallyFiniteBase_of_countable_charts [LocallyCountableSpace X]
    [FirstCountableTopology X] [MetaLindelofSpace X] : SigmaLocallyFiniteBase X := by
  have hl (x : X) : ∃ s ∈ 𝓝 x, ∀ v ⊆ s, v.Countable ∧ SeparableSpace v := by
    obtain ⟨s, hs, hc⟩ := LocallyCountableSpace.out x
    refine ⟨s, hs, fun v hv ↦ ?_⟩
    have : Countable v := hc.mono hv
    exact ⟨hc.mono hv, inferInstance⟩
  obtain ⟨V, h, hc⟩ := MetaLindelofSpace.exists_starCountableCover Set.Countable hl
  choose U hu hb using fun x : X ↦ (nhds_basis_opens x).exists_antitone_subbasis
  let B (i : V) := ⋃ x ∈ i.val, range fun n ↦ i.val ∩ U x n
  have count (i : V) : (B i).Countable := (hc i).biUnion fun _ _ ↦ countable_range _
  have sub (i : V) : ∀ b ∈ B i, b ⊆ i.val := by
    intro b hB
    obtain ⟨x, _, n, rfl⟩ := mem_iUnion₂.mp hB
    exact inter_subset_left
  obtain ⟨L, he, hf⟩ := h.locallyFinite_layers B count sub
  refine ⟨L, ?_, hf⟩
  rw [he]
  refine isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
  · intro b hB
    obtain ⟨i, hi⟩ := mem_iUnion.mp hB
    obtain ⟨x, _, n, rfl⟩ := mem_iUnion₂.mp hi
    exact (h.isOpen i).inter (hu x n).2
  intro x W hx hw
  obtain ⟨i, hi⟩ := mem_iUnion.mp (h.cover.ge (mem_univ x))
  obtain ⟨n, _, hn⟩ := (hb x).toHasBasis.mem_iff.mp (hw.mem_nhds hx)
  exact ⟨_, mem_iUnion.mpr ⟨i, mem_iUnion₂.mpr ⟨x, hi, mem_range_self n⟩⟩,
    ⟨hi, (hu x n).1⟩, inter_subset_right.trans hn⟩

theorem metrizable_of_countable_charts [LocallyCountableSpace X]
    [FirstCountableTopology X] [MetaLindelofSpace X] [RegularSpace X] [T0Space X] :
    MetrizableSpace X := by
  have := sigmaLocallyFiniteBase_of_countable_charts (X := X)
  exact metrizableSpace_of_sigmaLocallyFiniteBase

theorem HasPointCountableBase.metrizable [LocallyCountableSpace X]
    [FirstCountableTopology X] [RegularSpace X] [T0Space X] (h : HasPointCountableBase X) :
    MetrizableSpace X := by
  have := h.metaLindelof
  exact metrizable_of_countable_charts

end TopologyByExample.LadderSystems
