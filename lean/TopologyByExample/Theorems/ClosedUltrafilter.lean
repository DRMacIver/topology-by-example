/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.UltrafilterRudinDowker
public import TopologyByExample.Spaces.FreeUltrafilterTopology
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.CoverGames

/-!
# Dispersion, compacta and games on closed ultrafilter extensions

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.UltrafilterClosedExtension

noncomputable section

open CoverGames

variable {R : Type} [TopologicalSpace R] {u : Ultrafilter ℕ}

/-- Deleting the countable open part leaves a copy of the original space. -/
theorem countable_dispersion [TotallyDisconnectedSpace R] :
    HasCountableDispersionSet (UltrafilterClosedExtension R u) := by
  refine ⟨(range (inl (R := R) (F := u)))ᶜ, ?_, ?_⟩
  · rw [compl_range_inl]
    exact countable_range _
  · rw [compl_compl]
    exact isClosedEmbedding_inl.isEmbedding.isTotallyDisconnected_range.mpr inferInstance

/-- Collapsing the closed copy to the first added point gives a retraction
onto the open ultrafilter part. -/
def collapse (u : Ultrafilter ℕ) :
    UltrafilterClosedExtension R u → UltrafilterTopology u
  | inl _ => (UltrafilterTopology.equivNat u).symm 0
  | inr n => (UltrafilterTopology.equivNat u).symm n

theorem continuous_collapse : Continuous (collapse (R := R) u) := by
  apply continuous_def.mpr
  intro s hs
  rcases s.eq_empty_or_nonempty with rfl | h
  · simp
  refine isOpen_iff.mpr (Or.inr ⟨?_, ?_⟩)
  · exact (show Continuous (fun _ : R ↦ (UltrafilterTopology.equivNat u).symm 0) from
      continuous_const).isOpen_preimage s hs
  · exact UltrafilterTopology.mem_filter.mp (UltrafilterTopology.mem_filter_of_isOpen hs h)

/-- Compact subsets have finite traces in both parts. -/
theorem anticompact [AnticompactSpace R] :
    AnticompactSpace (UltrafilterClosedExtension R u) := by
  refine ⟨fun K hK ↦ ?_⟩
  have a := AnticompactSpace.finite_of_isCompact _ (isClosedEmbedding_inl.isCompact_preimage hK)
  have b := UltrafilterTopology.anticompactSpace.finite_of_isCompact _
    (hK.image continuous_collapse)
  let v := (UltrafilterTopology.equivNat u).symm
  refine ((a.image inl).union ((b.preimage v.injective.injOn).image inr)).subset ?_
  intro x hx
  cases x with
  | inl r => exact Or.inl ⟨r, hx, rfl⟩
  | inr n => exact Or.inr ⟨n, mem_image_of_mem (collapse u) hx, rfl⟩

/-- A point with cocountable neighbourhoods retains this property. -/
theorem cocountable (p : R) (hp : ∀ s : Set R, IsOpen s → p ∈ s → sᶜ.Countable) :
    ∀ s : Set (UltrafilterClosedExtension R u), IsOpen s → inl p ∈ s → sᶜ.Countable := by
  intro s hs hx
  have hc := hp _ (isOpen_preimage_inl hs) hx
  refine ((hc.image inl).union (countable_range inr)).mono ?_
  intro x h
  cases x with
  | inl r => exact Or.inl ⟨r, h, rfl⟩
  | inr n => exact Or.inr (mem_range_self n)

/-- The distinguished point can be played in the first inning. -/
theorem strategic (p : R) (hp : ∀ s : Set R, IsOpen s → p ∈ s → sᶜ.Countable) :
    Wins .point .one .history (UltrafilterClosedExtension R u) :=
  strategic_of_cocountable (inl p) (cocountable p hp)

end

end TopologyByExample.UltrafilterClosedExtension
