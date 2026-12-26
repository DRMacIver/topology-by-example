/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.AttachmentTests

/-!
# Countably many copies attached to the same isolated points

Points in different copies above the same ultrafilter have intersecting
neighbourhoods. Every neighbourhood closure at such a point meets every
copy, while a compact set can meet only finitely many copies. Folding
all copies onto the first one gives a proper dense retract.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.UltrafilterAttachment

open Point

variable {F : Type*} {π : F → StoneCechRemainder}

/-- Countably many copies of F attached along the same map to the remainder. -/
abbrev Copies (π : F → StoneCechRemainder) := Point (π ∘ @Prod.snd ℕ F)

private def fold : Copies π → Copies π
  | nat n => nat n
  | tip (_, z) => tip (0, z)

variable [TopologicalSpace F]

private theorem continuous_fold : Continuous (fold (π := π)) := by
  refine continuous_def.mpr fun U ho ↦ isOpen_iff.mpr ?_
  obtain ⟨ht, hn⟩ := isOpen_iff.mp ho
  exact ⟨ht.preimage (continuous_const.prodMk continuous_snd), fun z hz ↦ hn (0, z.2) hz⟩

/-- The isolated points and the zeroth copy form a nonclosed retract. -/
theorem not_closedRetracts [Nonempty F] : ¬ ClosedRetracts (Copies π) := by
  intro h
  have hc := h.out _ fold continuous_fold (fun x ↦ mem_range_self x)
    (by rintro _ ⟨n | ⟨i, z⟩, rfl⟩ <;> rfl)
  have hs : range nat ⊆ range (fold (π := π)) := by
    rintro _ ⟨n, rfl⟩
    exact ⟨nat n, rfl⟩
  obtain ⟨z⟩ := ‹Nonempty F›
  obtain ⟨x, hx⟩ := closure_minimal hs hc (denseRange_nat (tip (1, z)))
  cases x <;> simp [fold] at hx

/-- A neighbourhood closure at an attached point meets infinitely many copies. -/
theorem not_locallyRelativelyCompactSpace [Nonempty F] :
    ¬ LocallyRelativelyCompactSpace (Copies π) := by
  intro h
  obtain ⟨z⟩ := ‹Nonempty F›
  obtain ⟨U, hu, hz, hc⟩ := h.exists_isOpen_isCompact_closure (tip (0, z))
  have hi (i : ℕ) : tip (i, z) ∈ closure U := by
    refine mem_closure_iff.mpr fun V hv hx ↦ ?_
    have hm : nat ⁻¹' V ∩ nat ⁻¹' U ∈ (π z).val :=
      inter_mem ((isOpen_iff.mp hv).2 _ hx) ((isOpen_iff.mp hu).2 _ hz)
    obtain ⟨n, hnv, hnu⟩ := Filter.nonempty_of_mem hm
    exact ⟨nat n, hnv, hnu⟩
  have hfin := ((isClosedEmbedding_tip.isCompact_preimage hc).image
    continuous_fst).finite_of_discrete
  exact infinite_univ (hfin.subset fun i _ ↦ ⟨(i, z), hi i, rfl⟩)

/-- A section with values in the sum of the copies would project to one in F. -/
theorem NoLocalSection.copies (hn : NoLocalSection π) :
    NoLocalSection (π ∘ @Prod.snd ℕ F) := by
  rintro A ha hne ⟨s, hs, he⟩
  exact hn A ha hne ⟨Prod.snd ∘ s, hs.snd, he⟩

/-- If F is compact, Hausdorff and totally disconnected, compact opens
form a basis after attachment along a continuous open map. -/
theorem prespectralSpace_copies [CompactSpace F] [T2Space F] [TotallyDisconnectedSpace F]
    (hc : Continuous π) (ho : IsOpenMap π) : PrespectralSpace (Copies π) := by
  have : PrespectralSpace (ℕ × F) := by
    refine ⟨isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.1) ?_⟩
    rintro ⟨i, z⟩ U hx hu
    have h : IsOpen ((fun w : F ↦ (i, w)) ⁻¹' U) :=
      hu.preimage (continuous_const.prodMk continuous_id)
    obtain ⟨W, hw, hz, hs⟩ := exists_isClopen_mem_of_isOpen h (show z ∈ _ from hx)
    refine ⟨{i} ×ˢ W, ⟨(isOpen_discrete _).prod hw.isOpen,
      isCompact_singleton.prod hw.isClosed.isCompact⟩, ⟨rfl, hz⟩, ?_⟩
    rintro ⟨j, w⟩ ⟨hj, hW⟩
    change j = i at hj
    subst j
    exact hs hW
  exact prespectralSpace (hc.comp continuous_snd) (ho.comp isOpenMap_snd)

end TopologyByExample.UltrafilterAttachment
