/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Independence.EnvelopeTopology
import TopologyByExample.Theorems.CompactHausdorffClasses

/-!
# The countable chain condition for the enlargement

Represent each nonempty open set by a product cylinder. A common point
of two representing cylinders prescribes a finite pattern. Realizing
it outside both exceptional sets gives a point in both open sets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.Independence

open Cardinal hiding univ

namespace CccEnvelope

variable {Y : Type} [TopologicalSpace Y] [UltranormalSpace Y] [Uncountable Y]

/-- Every nonempty open set contains the rows with a specified finite
pattern, with fewer than |Y| exceptions. -/
theorem pattern_inside {U : Set (Space Y)} (hu : IsOpen U) (hn : U.Nonempty) :
    ∃ (s : Finset (Column Y)) (p : Column Y → Bool) (H : Set (Row Y)),
      Few H ∧ ∀ d ∉ H, (∀ j ∈ s, label d j = p j) → extra d ∈ U := by
  obtain ⟨x, hx⟩ := hn
  obtain ⟨t, ht, hs⟩ := cell_inside hu hx
  obtain ⟨s, p, H, _, hh, _, he⟩ := good.pattern x t ht
  exact ⟨s, p, H, hh, fun d hd h ↦ hs (he d hd h)⟩

/-- No nonempty open set is countable. -/
theorem uncountable_open {U : Set (Space Y)} (hu : IsOpen U) (hn : U.Nonempty) :
    ¬ U.Countable := by
  intro hc
  obtain ⟨s, p, H, hh, he⟩ := pattern_inside hu hn
  obtain ⟨d, hd, h⟩ := realize s p (hh.union (few_of_countable (hc.preimage extra_injective)))
  exact hd (Or.inr (he d (fun h ↦ hd (Or.inl h)) h))

/-- The enlargement satisfies the countable chain condition. -/
theorem ccc :
    ∀ S : Set (Set (Space Y)), (∀ U ∈ S, IsOpen U ∧ U.Nonempty) →
      S.PairwiseDisjoint id → S.Countable := by
  classical
  intro S hs hd
  choose! s p H hh he using fun U h ↦ pattern_inside (hs U h).1 (hs U h).2
  let W (U : Set (Space Y)) := {q : Column Y → Bool | ∀ i ∈ s U, q i = p U i}
  have ho (U : Set (Space Y)) : IsOpen (W U) := by
    have hw : W U = ⋂ i ∈ s U, (fun q : Column Y → Bool ↦ q i) ⁻¹' {p U i} := by
      ext q
      simp [W]
    rw [hw]
    exact isOpen_biInter_finset fun i _ ↦ (isOpen_discrete _).preimage (continuous_apply i)
  have hpin {U V} (hu : U ∈ S) (hv : V ∈ S) {q : Column Y → Bool}
      (h : q ∈ W U) (h' : q ∈ W V) : U = V := by
    by_contra hn
    obtain ⟨d, hd', hm⟩ := realize (s U ∪ s V) q ((hh U hu).union (hh V hv))
    refine disjoint_left.mp (hd hu hv hn) (he U hu d (fun h ↦ hd' (Or.inl h)) ?_)
      (he V hv d (fun h ↦ hd' (Or.inr h)) ?_)
    · exact fun j hj ↦ (hm j (Finset.mem_union_left _ hj)).trans (h j hj)
    exact fun j hj ↦ (hm j (Finset.mem_union_right _ hj)).trans (h' j hj)
  have wp (U : Set (Space Y)) : p U ∈ W U := fun _ _ ↦ rfl
  have hi : InjOn W S :=
    fun U hu V hv h ↦ hpin hu hv (wp U) (show p U ∈ W V by rw [← h]; exact wp U)
  have : DyadicSpace (Column Y → Bool) :=
    ⟨⟨inferInstance, inferInstance, Or.inr ⟨Column Y, id, continuous_id, surjective_id⟩⟩⟩
  refine (mapsTo_image W S).countable_of_injOn hi (CompactHausdorff.dyadic_ccc _ ?_ ?_)
  · rintro _ ⟨U, _, rfl⟩
    exact ⟨ho U, p U, wp U⟩
  rintro _ ⟨U, hu, rfl⟩ _ ⟨V, hv, rfl⟩ hn
  exact disjoint_left.mpr fun _ h h' ↦ hn (congrArg W (hpin hu hv h h'))

end CccEnvelope

end TopologyByExample.Independence
