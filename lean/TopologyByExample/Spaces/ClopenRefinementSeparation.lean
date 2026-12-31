/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ClopenRefinementIteration
public import TopologyByExample.Spaces.ClopenRefinementSchedule

/-!
# Every separated pair is eventually served

The final closure of any set is already closed from some bounded stage onwards.
A sufficiently late occurrence of the pair then supplies the required clopen.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.ClopenRefinement

variable {I J X : Type*} [LinearOrder J] [Nonempty J] {a : I → X → Bool} {f : J → X → Bool}

/-- Bound the supports of basic neighborhoods, one for each point of a final open set. -/
theorem BoundedStages.open_earlier (hb : BoundedStages X J) {U : Set X}
    (ho : IsOpen[stage a f univ] U) :
    ∃ k : J, ∀ j ≥ k, IsOpen[stage a f (Iio j)] U := by
  have atPoint (x : X) : ∃ i : J, x ∈ U →
      ∃ (F : Finset I) (G : Finset J), ↑G ⊆ Iic i ∧ basic a f F G x ⊆ U := by
    by_cases hx : x ∈ U
    · obtain ⟨F, G, _, hs⟩ := exists_basic ho hx
      obtain ⟨i, hi⟩ := G.finite_toSet.bddAbove
      exact ⟨i, fun _ ↦ ⟨F, G, hi, hs⟩⟩
    · exact ⟨Classical.arbitrary J, fun h ↦ (hx h).elim⟩
  choose i hi using atPoint
  obtain ⟨k, hk⟩ := hb i
  refine ⟨k, fun j hj x hx ↦ ?_⟩
  obtain ⟨F, G, hg, hs⟩ := hi x hx
  exact ⟨F, G, fun _ h ↦ lt_of_le_of_lt (hg h) ((hk x).trans_le hj), hs⟩

private theorem closure_earlier (a : I → X → Bool) (f : J → X → Bool)
    (hb : BoundedStages X J) (A : Set X) :
    ∃ k : J, ∀ j ≥ k, closure[stage a f (Iio j)] A ⊆ closure[stage a f univ] A := by
  let := stage a f univ
  obtain ⟨k, hk⟩ := hb.open_earlier (a := a) (f := f) (isClosed_closure (s := A)).isOpen_compl
  refine ⟨k, fun j hj ↦ ?_⟩
  exact @closure_minimal X (stage a f (Iio j)) _ _ subset_closure
    ((@isOpen_compl_iff X _ (stage a f (Iio j))).mp (hk j hj))

omit [Nonempty J] in
private theorem nowhereDense_earlier {A : Set X} {j : J}
    (ha : @IsNowhereDense X (stage a f univ) A)
    (hc : closure[stage a f (Iio j)] A ⊆ closure[stage a f univ] A) :
    @IsNowhereDense X (stage a f (Iio j)) A := by
  let := stage a f univ
  let V := @interior X (stage a f (Iio j)) (closure[stage a f (Iio j)] A)
  have hv : IsOpen V :=
    stage_mono (subset_univ _) (@isOpen_interior X (stage a f (Iio j)) _)
  have hs : V ⊆ closure A := (@interior_subset X (stage a f (Iio j)) _).trans hc
  have h := interior_maximal hs hv
  rw [show interior (closure A) = ∅ from ha] at h
  exact subset_empty_iff.mp h

/-- Cofinal repetition turns eligibility in the final topology into clopen separation. -/
theorem hasSeparators_activate [WellFoundedLT J] (a : I → X → Bool) (t : J → X → Bool)
    {request : J → Set X × Set X} (hb : BoundedStages X J) (hr : Repeats request) :
    @HasSeparators X (stage a (activate a t request) univ) := by
  let f := activate a t request
  intro A B hel
  obtain ⟨k, hk⟩ := closure_earlier a f hb A
  obtain ⟨l, hl⟩ := closure_earlier a f hb B
  obtain ⟨j, hj, he⟩ := hr A B (max k l)
  obtain ⟨hkj, hlj⟩ := max_le_iff.mp hj
  refine ⟨{x | f j x = true}, activated_clopen a f (mem_univ j), ?_⟩
  have hcut : f j = @cut X (stage a f (Iio j)) A B (t j) := by
    simpa only [he] using activate_eq a t request j
  rw [hcut]
  apply @cut_separates X (stage a f (Iio j)) A B (t j)
  rcases hel with ⟨ha, hb'⟩ | ⟨hd, ha, hb'⟩
  · exact .inl ⟨ha.mono_left (hk j hkj), hb'.mono_right (hl j hlj)⟩
  · exact .inr ⟨hd, nowhereDense_earlier ha (hk j hkj), nowhereDense_earlier hb' (hl j hlj)⟩

end TopologyByExample.ClopenRefinement
