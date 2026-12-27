/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.UltrafilterScaleRows
public import TopologyByExample.Axioms.SetTheoryFoundation

/-!
# Pseudointersections of countable descending sequences modulo finite sets

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter

namespace TopologyByExample.MichaelScale

open CardinalCharacteristics

/-- Every countable descending chain of infinite sets modulo finite
has an infinite lower bound in the same order. -/
theorem lower {ι : Type} [LinearOrder ι] [Countable ι] (T : ι → Set ℕ)
    (hi : ∀ a, (T a).Infinite) (hd : ∀ a b, a ≤ b → T b ⊆* T a) :
    ∃ s : Set ℕ, s.Infinite ∧ ∀ a, s ⊆* T a := by
  classical
  have h : HasSFIP (range T) := by
    intro G hG
    rcases G.eq_empty_or_nonempty with rfl | hne
    · simpa only [Finset.notMem_empty, iInter_of_empty, iInter_univ] using infinite_univ
    have hex : ∀ x : G, ∃ i, T i = x.val := fun x ↦ hG x.property
    choose idx hidx using hex
    let S := G.attach.image idx
    have hs : S.Nonempty := by
      obtain ⟨x, hx⟩ := hne
      exact ⟨idx ⟨x, hx⟩, Finset.mem_image_of_mem _ (Finset.mem_attach _ _)⟩
    refine AlmostSubset.infinite (s := T (S.max' hs)) ?_ (hi _)
    refine almostSubset_biInter G.finite_toSet fun x hx ↦ ?_
    have hxG : x ∈ G := hx
    have hm : idx ⟨x, hxG⟩ ≤ S.max' hs :=
      Finset.le_max' S _ (Finset.mem_image_of_mem _ (Finset.mem_attach _ ⟨x, hxG⟩))
    have he : T (idx ⟨x, hxG⟩) = x := hidx _
    rw [← he]
    exact hd _ _ hm
  obtain ⟨s, hs, hp⟩ := hasPseudoIntersection_of_countable h (countable_range T)
  exact ⟨s, hs, fun a ↦ hp _ (mem_range_self a)⟩

end TopologyByExample.MichaelScale
