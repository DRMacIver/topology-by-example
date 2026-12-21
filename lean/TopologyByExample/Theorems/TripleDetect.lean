/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TripleBasic
import Mathlib.Analysis.Real.Cardinality

/-!
# Detecting open sets by two markers

At three incident endpoints the three neighbourhoods can discard only countably
many of the real parameters. Some copy of the common edge must remain. Choosing
the identity with the empty set as first marker and an open set as second marker
makes this obstruction occur precisely outside the open set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.TripleSpace

open Space

variable {X : Type} [TopologicalSpace X]

/-- Neighbourhoods of three incident endpoints always have a common point. -/
theorem incident_inter {x : X} {p : Mark X} {q : Set X}
    (h : p.1.symm x ∈ p.2 ↔ p.1.symm x ∈ q)
    {A B C : Set (Space X)} (ha : IsOpen A) (hb : IsOpen B) (hc : IsOpen C)
    (hx : old x ∈ A) (hp : left p ∈ B) (hq : right q ∈ C) :
    (A ∩ B ∩ C).Nonempty := by
  obtain ⟨D, hd, hxd, hda⟩ := basis ha hx
  obtain ⟨E, he, hpe, heb⟩ := basis hb hp
  obtain ⟨F, hf, hqf, hfc⟩ := basis hc hq
  have ht := ((hd.2.union he.2).union hf.2).image Edge.t
  obtain ⟨t, htm⟩ := (ne_univ_iff_exists_notMem
    (Edge.t '' (missed D ∪ missed E ∪ missed F))).mp fun e ↦ not_countable_univ (e ▸ ht)
  let a : Edge X := ⟨x, p, q, t, h⟩
  have hm : a ∉ missed D ∪ missed E ∪ missed F := fun ha ↦ htm ⟨a, ha, rfl⟩
  refine ⟨edge a, ⟨hda ?_, heb ?_⟩, hfc ?_⟩
  · by_contra hn
    exact hm (Or.inl (Or.inl ⟨Or.inl hxd, hn⟩))
  · by_contra hn
    exact hm (Or.inl (Or.inr ⟨Or.inr (Or.inl hpe), hn⟩))
  · by_contra hn
    exact hm (Or.inr ⟨Or.inr (Or.inr hqf), hn⟩)

/-- A point belongs to an open set precisely when it and the corresponding two
markers have neighbourhoods with empty common intersection. -/
theorem detect (U : Set X) (ho : IsOpen U) (x : X) :
    x ∈ U ↔ ∃ A B C : Set (Space X), IsOpen A ∧ IsOpen B ∧ IsOpen C ∧ old x ∈ A ∧
      left (Homeomorph.refl X, ∅) ∈ B ∧ right U ∈ C ∧ A ∩ B ∩ C = ∅ := by
  constructor
  · intro hx
    refine ⟨_, _, _, open_old U ho, open_left (Homeomorph.refl X, ∅), open_right U,
      Or.inl (mem_image_of_mem _ hx), Or.inl rfl, Or.inl rfl, ?_⟩
    apply eq_empty_iff_forall_notMem.mpr
    intro z hz
    cases z with
    | old x => simp [mem_image] at hz
    | left p => simp [mem_image] at hz
    | right q => simp [mem_image] at hz
    | edge a =>
      have hz' : (a.x ∈ U ∧ a.p = (Homeomorph.refl X, ∅)) ∧ a.q = U := by
        simpa [mem_image] using hz
      obtain ⟨⟨hx, hp⟩, hq⟩ := hz'
      have h := a.rel
      simp [hp, hq, hx] at h
  · rintro ⟨A, B, C, ha, hb, hc, hx, hp, hq, he⟩
    by_contra hn
    exact (incident_inter (by simp [hn]) ha hb hc hx hp hq).ne_empty he

end TopologyByExample.TripleSpace
