/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BernsteinGroupIndependence

/-!
# Bernstein subgroups which split closed relations

Choose one oriented pair in each eligible relation, independent of
the rational span of all earlier coordinates. Closed squares guarantee
that the subgroup is Bernstein.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.BernsteinGroup

open Cardinal BernsteinRecursion CDHBernstein Submodule

variable {V : Type} [AddCommGroup V] [Module ℚ V] {B : Set V}

/-- Simultaneous splitting for a prescribed list of eligible relations. -/
theorem presplit (hc : B.Countable) (hn : B.Nonempty)
    (R : Index → Set (V × V)) (hr : ∀ i, Splittable (R i)) :
    ∃ H : Submodule ℚ V, B ⊆ H ∧ ∀ i, ∃ p ∈ R i, p.1 ∈ H ∧ p.2 ∉ H := by
  have step (i : Index) (f : ∀ j, j < i → V × V) :
      ∃ p ∈ R i, p.1 ∉ previous B i f ∧ ∀ q : ℚ, p.2 - q • p.1 ∉ previous B i f :=
    hr i _ (previous_small hc hn i f)
  choose choosePair spec using step
  let f := wellFounded_lt.fix (C := fun _ : Index ↦ V × V) choosePair
  let x (i : Index) := (f i).1
  let y (i : Index) := (f i).2
  have hs (i : Index) :
      f i ∈ R i ∧ x i ∉ earlier B x y i ∧ ∀ q : ℚ, y i - q • x i ∉ earlier B x y i := by
    have he : f i = choosePair i (fun j _ ↦ f j) :=
      WellFounded.fix_eq wellFounded_lt (C := fun _ ↦ V × V) choosePair i
    unfold x y
    rw [he]
    exact spec i _
  refine ⟨span ℚ (B ∪ range x), ?_, fun i ↦ ⟨f i, (hs i).1, ?_, ?_⟩⟩
  · exact fun _ h ↦ subset_span (Or.inl h)
  · exact subset_span (Or.inr (mem_range_self i))
  · exact excluded (fun j ↦ (hs j).2) i

variable [TopologicalSpace V] [PolishSpace V] [PerfectSpace V]

/-- An arbitrary nonempty countable starting set can be included in a
Bernstein subgroup splitting all eligible closed relations. -/
theorem splitting (hc : B.Countable) (hn : B.Nonempty) :
    ∃ H : Submodule ℚ V, B ⊆ H ∧ Bernstein (H : Set V) ∧
      ∀ R : Set (V × V), IsClosed R → Splittable R → ∃ p ∈ R, p.1 ∈ H ∧ p.2 ∉ H := by
  classical
  have : Nonempty V := ⟨0⟩
  obtain ⟨K, _, hu, -⟩ := inside (V := V) isOpen_univ univ_nonempty
  have hV := closed_card isClosed_univ (fun h ↦ hu (h.mono (subset_univ K)))
  rw [mk_univ] at hV
  obtain ⟨F, hf⟩ := list_closed (V := V × V)
  let R (i : Index) := if Splittable (F i).val then (F i).val else univ
  have hr (i : Index) : Splittable (R i) := by
    unfold R
    split
    · assumption
    · exact splittable_univ hV
  obtain ⟨H, hb, hs⟩ := presplit hc hn R hr
  have he (T : Set (V × V)) (ht : IsClosed T) (hm : Splittable T) :
      ∃ p ∈ T, p.1 ∈ H ∧ p.2 ∉ H := by
    obtain ⟨i, hi⟩ := hf ⟨T, ht⟩
    simpa [R, hi, hm] using hs i
  refine ⟨H, hb, ?_, he⟩
  intro U ho hU
  obtain ⟨p, hp, hx, hy⟩ := he _ (ho.prod ho) (splittable_square (closed_card ho hU))
  exact ⟨⟨p.1, hp.1, hx⟩, ⟨p.2, hp.2, hy⟩⟩

end TopologyByExample.BernsteinGroup
