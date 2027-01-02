/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaTimingTests.Dual
import all TopologyByExample.Axioms.SetTheoryFoundation

/-!
# Exact ideal timing at a point of the third gap

A dual ideal has one member meeting every infinite set in a
countable list infinitely. The mixed test then reduces to avoiding
a Katětov reduction. The same criterion works both for ordinary
hits and infinite hits.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set TallIdeal
open Cardinal hiding univ

namespace TopologyByExample.Alpha.Timing.Ultra

open CardinalCharacteristics SetTheory Triple Choice

variable {p q : Ultrafilter ℕ} {J : Set (Set ℕ)} {X : Type*} [TopologicalSpace X] {x : X}

/-- Split all the infinite requests at once and keep whichever side
lies outside the ultrafilter. -/
theorem meet_all (q : Ultrafilter ℕ) (b : ℕ → Set ℕ) :
    ∃ L ∈ dual q, ∀ n, (b n).Infinite → (b n ∩ L).Infinite := by
  let R := {S ∈ range b | S.Infinite}
  have he : ∃ L : Set ℕ, L.Infinite ∧ ∀ S ∈ R, Splits L S := by
    by_contra hn
    have hc : R.Countable := (countable_range b).mono fun _ h ↦ h.1
    have hr := reapingNumber_le_of_witness (R := R) ⟨fun _ h ↦ h.2, hn⟩
    exact aleph0_lt_aleph_one.not_ge (aleph_one_le_reapingNumber.trans
      (hr.trans (mk_le_aleph0_iff.mpr hc.to_subtype)))
  obtain ⟨L, -, hl⟩ := he
  by_cases hm : L ∈ q
  · exact ⟨Lᶜ, Ultrafilter.compl_notMem_iff.mpr hm,
      fun n hn ↦ (hl _ ⟨mem_range_self n, hn⟩).2⟩
  exact ⟨L, hm, fun n hn ↦ (hl _ ⟨mem_range_self n, hn⟩).1⟩

/-- The maximal ideal meets the α₃ requirement for the last coordinate. -/
theorem meets (q : Ultrafilter ℕ) : MeetsInfinitely (dual q) := by
  intro b hb
  obtain ⟨L, hl, he⟩ := meet_all q b
  exact ⟨L, hl, infinite_univ.mono fun n _ ↦ he n (hb n).2⟩

/-- Failure of a Katětov reduction suffices for the mixed test when
the last two ideals are the same maximal ideal. -/
theorem mixed_of_not_below (hq : IsFreeUltrafilter q) (hj : Law J)
    (h : ¬ Below (dual q) J) : Mixed (dual q) (dual q) (· ∉ J) := by
  intro g b _
  obtain ⟨E, he, hm⟩ := (not_below_iff (law hq) hj).mp h g
  obtain ⟨L, hl, ht⟩ := meet_all q b
  refine ⟨_, hm, L, hl, E, he, fun n hn ↦ ?_⟩
  exact (b n).finite_or_infinite.imp (fun hf ↦ ⟨hf, mem_image_of_mem _ hn⟩) (ht n)

/-- In the optimal model with all three ideals equal to dual q, both
point replies and infinite intersections obey the same exact test. -/
theorem third_iff (hq : IsFreeUltrafilter q) (ho : Optimal x (dual q) (dual q) (dual q))
    (hj : Law J) :
    (Static x (· ∉ J) ↔ ¬ Below (dual q) J) ∧
      (InfiniteHits x (· ∉ J) ↔ ¬ Below (dual q) J) := by
  have hf (h : Static x (· ∉ J)) : ¬ Below (dual q) J := by
    obtain ⟨s, hs, -, -, -, he⟩ := ho.displays
    exact he ▸ (Timing.static_iff hj).mp h s hs
  have hi (h : ¬ Below (dual q) J) : InfiniteHits x (· ∉ J) :=
    ho.infinite _ (mixed_of_not_below hq hj h)
  have he (h : InfiniteHits x (· ∉ J)) : Static x (· ∉ J) := by
    refine (Choice.static_iff hj.proper).mpr fun s hs _ ↦ ?_
    obtain ⟨E, he, hn⟩ := h s hs
    exact ⟨E, rowIdeal.infinite_subset he, hn⟩
  exact ⟨⟨hf, he ∘ hi⟩, ⟨hf ∘ he, hi⟩⟩

/-- The failed ultrafilter rules are exactly those above q. -/
theorem third_mem (hq : IsFreeUltrafilter q) (ho : Optimal x (dual q) (dual q) (dual q))
    (hp : IsFreeUltrafilter p) :
    (Static x (· ∈ p) ↔ ¬ RK q p) ∧ (InfiniteHits x (· ∈ p) ↔ ¬ RK q p) := by
  rw [← positive p, ← below_iff]
  exact third_iff hq ho (law hp)

/-- Every free ultrafilter gives a countable space in the third gap
where the same maximal ideal measures all three kinds of intersection. -/
theorem third_model (h : pseudoIntersectionNumber = 𝔠) (hq : IsFreeUltrafilter q) :
    ∃ (Y : Type) (_ : TopologicalSpace Y) (y : Y), Model y ∧ Space .three Y ∧
      ¬ Space .two Y ∧ Optimal y (dual q) (dual q) (dual q) := by
  have hw := weak hq
  have hc : Nested (dual q) (dual q) (dual q) := ⟨hw, hw, hw, Subset.rfl, Subset.rfl⟩
  obtain ⟨Y, t, y, hm, ho⟩ := tall_model h hc (tall q)
  have he (k) := (space_iff_at hm.isolated k).trans (ho.selects_iff k)
  refine ⟨Y, t, y, hm, (he .three).mpr ⟨tall q, meets q⟩, ?_, ho⟩
  intro h₂
  have hu : dual q = univ := (he .two).mp h₂
  exact (law hq).proper (hu.symm ▸ mem_univ _)

end TopologyByExample.Alpha.Timing.Ultra
