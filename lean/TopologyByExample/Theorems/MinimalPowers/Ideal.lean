/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BelowMeasurable

/-!
# Ideals meeting every sequence of pointwise vanishing sets

Outside finitely many exceptional singletons the ideal contains every subset, provided that
all countably complete ultrafilters on the index set are principal.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.MinimalPowers

open Set

open Filter

variable {J : Type}

/-- A pointwise test for countable completeness of an ultrafilter. -/
theorem countably_complete (u : Ultrafilter J)
    (h : ∀ S : ℕ → Set J, (∀ j, ∀ᶠ n in atTop, j ∉ S n) → ∃ n, S n ∉ u) :
    CountableInterFilter (u : Filter J) := by
  classical
  constructor
  intro s hs hu
  rcases s.eq_empty_or_nonempty with rfl | he
  · rw [sInter_empty]
    exact univ_mem
  have : Countable s := hs
  have : Nonempty s := he.to_subtype
  obtain ⟨f, hf⟩ := exists_surjective_nat s
  by_contra hn
  let S (n : ℕ) := (⋂ r ∈ Finset.range n, (f r).val) ∩ (⋂₀ s)ᶜ
  have ha (j : J) : ∀ᶠ n in atTop, j ∉ S n := by
    by_cases hj : j ∈ ⋂₀ s
    · exact Eventually.of_forall fun n hj' ↦ hj'.2 hj
    rw [mem_sInter] at hj
    push Not at hj
    obtain ⟨t, ht, h⟩ := hj
    obtain ⟨r, hr⟩ := hf ⟨t, ht⟩
    filter_upwards [eventually_gt_atTop r] with n hnr hn'
    have := mem_iInter₂.mp hn'.1 r (Finset.mem_range.mpr hnr)
    rw [hr] at this
    exact h this
  obtain ⟨n, nh⟩ := h S ha
  exact nh (inter_mem ((biInter_finset_mem _).mpr fun r _ ↦ hu _ (f r).property)
    (Ultrafilter.compl_mem_iff_notMem.mpr hn))

theorem finite_exceptions (hj : BelowMeasurable J) (P : Set J → Prop)
    (hm : ∀ {s t}, s ⊆ t → P t → P s) (hu : ∀ {s t}, P s → P t → P (s ∪ t))
    (hv : ∀ S : ℕ → Set J, (∀ j, ∀ᶠ n in atTop, j ∉ S n) → ∃ n, P (S n)) :
    ∃ E : Set J, E.Finite ∧ P Eᶜ := by
  classical
  let E := {j | ¬P {j}}
  refine ⟨E, ?_, ?_⟩
  · by_contra h
    let e := Set.Infinite.natEmbedding E h
    have he (j : J) : ∀ᶠ n in atTop, j ∉ ({(e n).val} : Set J) := by
      by_cases hx : ∃ i, j = (e i).val
      · obtain ⟨i, rfl⟩ := hx
        filter_upwards [eventually_gt_atTop i] with n hn hi
        exact hn.ne (e.injective (Subtype.ext hi))
      exact Eventually.of_forall fun i hi ↦ hx ⟨i, hi⟩
    obtain ⟨i, hi⟩ := hv _ he
    exact (e i).property hi
  by_contra hn
  obtain ⟨_, hz⟩ := hv (fun _ ↦ ∅) (fun _ ↦ Eventually.of_forall fun _ ↦ notMem_empty _)
  let f : Filter J :=
    { sets := {s | P (Eᶜ \ s)}
      univ_sets := by simpa using (show P ∅ from hz)
      sets_of_superset := fun hs h ↦ hm (sdiff_subset_sdiff_right h) hs
      inter_sets := fun {s t} hs ht ↦ hm (show Eᶜ \ (s ∩ t) ⊆ (Eᶜ \ s) ∪ (Eᶜ \ t)
        from fun _ h ↦ (not_and_or.mp h.2).imp (And.intro h.1) (And.intro h.1)) (hu hs ht) }
  have : NeBot f := ⟨fun h ↦ hn (by
    have he : ∅ ∈ f := empty_mem_iff_bot.mpr h
    simpa using (show P (Eᶜ \ ∅) from he))⟩
  let u := Ultrafilter.of f
  have hfree (s : Set J) (hs : P s) : s ∉ u :=
    Ultrafilter.compl_mem_iff_notMem.mp (Ultrafilter.of_le f
      (show P (Eᶜ \ sᶜ) from hm (fun _ h ↦ not_not.mp h.2) hs))
  have hc : CountableInterFilter (u : Filter J) := by
    apply countably_complete
    intro S hS
    obtain ⟨n, hh⟩ := hv _ hS
    exact ⟨n, hfree _ hh⟩
  obtain ⟨j, hj'⟩ := hj.out u hc
  have he : Eᶜ ∈ u := Ultrafilter.of_le f (show P (Eᶜ \ Eᶜ) by simpa using (show P ∅ from hz))
  obtain ⟨i, rfl, hi⟩ := Filter.nonempty_of_mem (inter_mem hj' he)
  exact hfree _ (not_not.mp hi) hj'

end TopologyByExample.MinimalPowers
