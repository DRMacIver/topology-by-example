/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.AttachmentCopies
import TopologyByExample.Theorems.WeakCover
import TopologyByExample.Spaces.RemainderGap

/-!
# A weak Hausdorff space with compact open neighbourhoods and a nonclosed retract

Choose an open continuous surjection onto the Stone–Čech remainder of the
naturals with no section over any nonempty clopen subset. Attach countably
many copies of the domain to the same set of isolated naturals.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.WeakHausdorffCopies

open UltrafilterAttachment

/-- A compact space mapping openly onto the remainder with no local sections. -/
structure Presentation where
  /-- The domain of the map. -/
  F : Type
  /-- Its topology. -/
  [topology : TopologicalSpace F]
  /-- The domain is compact. -/
  [compact : CompactSpace F]
  /-- The domain is Hausdorff. -/
  [hausdorff : T2Space F]
  /-- The domain is totally disconnected. -/
  [disconnected : TotallyDisconnectedSpace F]
  /-- The map to the free ultrafilters. -/
  map : F → StoneCechRemainder
  /-- The map is continuous. -/
  continuous : Continuous map
  /-- Every open set has open image. -/
  isOpenMap : IsOpenMap map
  /-- Each ultrafilter has a preimage. -/
  surjective : Function.Surjective map
  /-- No nonempty clopen subset admits a section. -/
  noSection : NoLocalSection map

attribute [local instance] Presentation.topology Presentation.compact Presentation.hausdorff
  Presentation.disconnected

/-- There is such a surjection over the remainder of the natural numbers. -/
theorem nonempty_presentation : Nonempty Presentation := by
  obtain ⟨F, t, hc, ht, hd, π, hπ, ho, hs, hn⟩ :=
    WeakCover.exists_open_surjection StoneCechRemainder StoneCechRemainder.exists_clopen_gap
  exact ⟨⟨F, π, hπ, ho, hs, hn⟩⟩

noncomputable section

/-- Fix one presentation. All the properties below hold for any choice. -/
def chosen : Presentation := Classical.choice nonempty_presentation

/-- Countably many copies of the domain attached to one set of isolated points. -/
def Space := Copies chosen.map

instance : TopologicalSpace Space := inferInstanceAs (TopologicalSpace (Copies chosen.map))
instance : Nonempty Space := ⟨Point.nat 0⟩

/-- The inclusion of the isolated natural numbers. -/
def natural : ℕ → Space := Point.nat

private theorem nonempty_domain : Nonempty chosen.F :=
  chosen.surjective.nonempty

/-- Compact open sets form a basis. -/
theorem prespectral : PrespectralSpace Space :=
  prespectralSpace_copies chosen.continuous chosen.isOpenMap

/-- A continuous map from a compact Hausdorff space hits only finitely many naturals. -/
theorem finite_naturals {K : Type*} [TopologicalSpace K] [CompactSpace K] [T2Space K]
    {f : K → Space} (hf : Continuous f) : (natural ⁻¹' range f).Finite :=
  finite_trace (chosen.continuous.comp continuous_snd) chosen.noSection.copies hf

/-- Each image of a compact Hausdorff space is closed. -/
theorem weakHausdorff : WeakHausdorffSpace Space :=
  weakHausdorffSpace (chosen.continuous.comp continuous_snd) chosen.noSection.copies

/-- The dense naturals pass all tests by maps from compact Hausdorff spaces. -/
theorem not_kTwo : ¬ CompactlyGeneratedSpace Space := by
  have := nonempty_domain
  exact UltrafilterAttachment.not_kTwo (chosen.continuous.comp continuous_snd)
    chosen.noSection.copies

/-- Compact Hausdorff subspaces fail to detect the nonclosed set of naturals. -/
theorem not_kThree : ¬ CompactTests.KThree Space := by
  have := nonempty_domain
  exact UltrafilterAttachment.not_kThree (chosen.continuous.comp continuous_snd)
    chosen.noSection.copies

/-- Folding the copies onto one of them gives a nonclosed retract. -/
theorem not_closedRetracts : ¬ ClosedRetracts Space := by
  have := nonempty_domain
  exact UltrafilterAttachment.not_closedRetracts

/-- No attached point has a neighbourhood with compact closure. -/
theorem not_locallyRelativelyCompact : ¬ LocallyRelativelyCompactSpace Space := by
  have := nonempty_domain
  exact not_locallyRelativelyCompactSpace

/-- The naturals form a countable dense set. -/
theorem separableSpace : SeparableSpace Space :=
  ⟨⟨range Point.nat, countable_range _, denseRange_nat⟩⟩

/-- Both the isolated points and the attached copies are countable unions of compacta. -/
theorem sigmaCompactSpace : SigmaCompactSpace Space := by
  have he : (univ : Set Space) = range natural ∪ range Point.tip := by
    symm
    refine eq_univ_of_forall ?_
    rintro (n | z)
    · exact Or.inl (mem_range_self n)
    · exact Or.inr (mem_range_self z)
  have h₁ := isSigmaCompact_range (f := natural) continuous_of_discreteTopology
  have h₂ := isSigmaCompact_range
    (isClosedEmbedding_tip (q := chosen.map ∘ @Prod.snd ℕ chosen.F)).continuous
  rw [← isSigmaCompact_univ_iff, he, union_eq_iUnion]
  exact isSigmaCompact_iUnion _ fun b ↦ by cases b <;> assumption

end

end TopologyByExample.WeakHausdorffCopies
