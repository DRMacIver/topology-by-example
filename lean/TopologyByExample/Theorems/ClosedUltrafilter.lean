/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FreeUltrafilterTopology
public import TopologyByExample.Spaces.UniformAttachment
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.CoverGames
import Mathlib.Tactic.TypeStar

/-!
# Dispersion, compacta and games on ultrafilter attachments

The core of the attachment is countable. The marked set is arbitrary.

This file was written by Codex (OpenAI's AI model) and Claude (Anthropic's AI model) working
under the direction of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.UltrafilterAttachment

noncomputable section

open CoverGames

variable {A : Type*} {D : Type*} [TopologicalSpace D] {F : Ultrafilter A} {K : Set D}

/-- Deleting a countable core leaves a copy of the original space. -/
theorem countable_dispersion [Countable A] [TotallyDisconnectedSpace D] :
    HasCountableDispersionSet (UltrafilterAttachment F K) := by
  have he : (range (core (F := F) (K := K)))ᶜ = range (base (F := F) (K := K)) :=
    Set.compl_range_inl
  refine ⟨range (core (F := F) (K := K)), countable_range _, ?_⟩
  rw [he]
  exact isClosedEmbedding_base.isEmbedding.isTotallyDisconnected_range.mpr inferInstance

/-- Collapse the original space to the first core point. -/
def collapse (u : Ultrafilter ℕ) (K : Set D) :
    UltrafilterAttachment u K → UltrafilterTopology u :=
  Sum.elim (fun n ↦ (UltrafilterTopology.equivNat u).symm n)
    (fun _ ↦ (UltrafilterTopology.equivNat u).symm 0)

theorem continuous_collapse (u : Ultrafilter ℕ) (K : Set D) : Continuous (collapse u K) := by
  refine continuous_def.mpr fun s hs ↦ isOpen_iff.mpr ⟨?_, fun x hx _ ↦ ?_⟩
  · exact hs.preimage
      (continuous_const (X := D) (y := (UltrafilterTopology.equivNat u).symm 0))
  · exact UltrafilterTopology.mem_filter.mp
      (UltrafilterTopology.mem_filter_of_isOpen hs ⟨collapse u K x, hx⟩)

/-- Compact subsets have finite traces in both parts. -/
theorem anticompact [AnticompactSpace D] (u : Ultrafilter ℕ) (K : Set D) :
    AnticompactSpace (UltrafilterAttachment u K) := by
  refine ⟨fun S hS ↦ ?_⟩
  have a := AnticompactSpace.finite_of_isCompact _
    ((isClosedEmbedding_base (F := u) (K := K)).isCompact_preimage hS)
  have b := UltrafilterTopology.anticompactSpace.finite_of_isCompact _
    (hS.image (continuous_collapse u K))
  refine ((a.image (base (F := u) (K := K))).union
    ((b.preimage (UltrafilterTopology.equivNat u).symm.injective.injOn).image
      (core (F := u) (K := K)))).subset ?_
  rintro (n | d) hx
  · exact Or.inr ⟨n, mem_image_of_mem (collapse u K) hx, rfl⟩
  · exact Or.inl ⟨d, hx, rfl⟩

/-- A point with cocountable neighbourhoods retains this property. -/
theorem cocountable [Countable A] (p : D)
    (hp : ∀ s : Set D, IsOpen s → p ∈ s → sᶜ.Countable) :
    ∀ s : Set (UltrafilterAttachment F K), IsOpen s → base p ∈ s → sᶜ.Countable := by
  intro s hs hx
  have hc := hp _ (isOpen_iff.mp hs).1 hx
  refine ((hc.image (base (F := F) (K := K))).union
    (countable_range (core (F := F) (K := K)))).mono ?_
  rintro (a | d) h
  · exact Or.inr ⟨a, rfl⟩
  · exact Or.inl ⟨d, h, rfl⟩

/-- The distinguished point can be played in the first inning. -/
theorem strategic [Countable A] (p : D)
    (hp : ∀ s : Set D, IsOpen s → p ∈ s → sᶜ.Countable) :
    Wins .point .one .history (UltrafilterAttachment F K) :=
  strategic_of_cocountable (base p) (cocountable p hp)

end

end TopologyByExample.UltrafilterAttachment
