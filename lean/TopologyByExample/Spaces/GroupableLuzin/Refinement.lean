/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.GroupableLuzin.Deletion
public import TopologyByExample.Spaces.GroupableLuzin.Example
public import TopologyByExample.Theorems.RetractGames
public import TopologyByExample.Theorems.ClosedRetracts

/-!
# A groupable Luzin set with countable deletions

Deleting countable sets from the basic open sets preserves the groupable
ω-subcover and Rothberger properties while making every compact set finite.
The full sumset obstruction remains because the identity to the original
Luzin subspace is continuous.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Cardinal

namespace TopologyByExample

open CoverGames SelectionPrinciples

/-- Refine the topology of the enlarged Luzin set by allowing countable deletions. -/
abbrev GroupableLuzinDeletion := CountableDeletion GroupableLuzinSpace

namespace GroupableLuzinDeletion

theorem t2Space : T2Space GroupableLuzinDeletion :=
  .of_injective_continuous (f := CountableDeletion.out) (fun _ _ h ↦ h)
    CountableDeletion.continuousOut

theorem countableSetsClosed : CountableSetsClosed GroupableLuzinDeletion :=
  ⟨fun _ h ↦ CountableDeletion.isClosedOfCountable h⟩

theorem anticompactSpace : AnticompactSpace GroupableLuzinDeletion :=
  CountableDeletion.anticompactSpace

variable (hCH : continuum.{0} = aleph 1)
include hCH

theorem nontrivial : Nontrivial GroupableLuzinDeletion := GroupableLuzinSpace.nontrivial hCH

theorem nonempty : Nonempty GroupableLuzinDeletion := GroupableLuzinSpace.nonempty hCH

theorem cardinalityContinuum : CardinalityContinuum GroupableLuzinDeletion :=
  GroupableLuzinSpace.cardinalityContinuum hCH

theorem rothberger : Wins .point .one .sequence GroupableLuzinDeletion :=
  CountableDeletion.rothberger (GroupableLuzinSpace.rothberger hCH)

theorem omegaChooseGroupable : OmegaChooseGroupable GroupableLuzinDeletion :=
  CountableDeletion.omegaChooseGroupable (GroupableLuzinSpace.omegaChooseGroupable hCH)

theorem not_omegaMenger : ¬ Wins .omega .fin .sequence GroupableLuzinDeletion :=
  fun h ↦ GroupableLuzinSpace.not_omegaMenger hCH
    (h.omega_image CountableDeletion.continuousOut fun x ↦ ⟨CountableDeletion.mk x, rfl⟩)

theorem not_omegaRothberger : ¬ Wins .omega .one .sequence GroupableLuzinDeletion :=
  fun h ↦ not_omegaMenger hCH h.finite

/-- Every nonempty open subset of the enlarged Luzin set is uncountable. -/
theorem uncountable_open (V : Set GroupableLuzinSpace) (ho : IsOpen V) (hne : V.Nonempty) :
    ¬V.Countable := by
  obtain ⟨U, hu, rfl⟩ := isOpen_induced_iff.mp ho
  obtain ⟨x, hx⟩ := hne
  intro hc
  apply (GroupableLuzinSpace.extendsCovers hCH).uncountable_inter hu ⟨x.val, hx⟩
  refine (hc.image Subtype.val).mono ?_
  exact fun y hy ↦ ⟨⟨y, hy.1⟩, hy.2, rfl⟩

theorem baireSpace : BaireSpace GroupableLuzinDeletion :=
  CountableDeletion.baireSpace (uncountable_open hCH)
    fun _ ↦ (GroupableLuzinSpace.isLuzinSet hCH).countable_of_isMeagre

end GroupableLuzinDeletion

end TopologyByExample
