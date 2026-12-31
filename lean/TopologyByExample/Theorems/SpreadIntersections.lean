/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.Basic
public import TopologyByExample.Theorems.CountableSpread
public import TopologyByExample.Theorems.Refinements
public import Mathlib.Topology.Sober
import TopologyByExample.Theorems.Consolidated.GeneralLayer013

/-!
# Density from countable intersections of relatively open sets

In a space of countable spread, a bound on the subsets admitting no
countable family of nonempty relatively open sets with empty intersection
gives a bound on density. The same argument applies to quasi-sober spaces
and to subparacompact R₀ spaces.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology
open Cardinal hiding univ

namespace TopologyByExample.SpreadDensity

open Cardinals CardinalFunctions.CountableSpread

variable {X : Type*} [TopologicalSpace X]

private def Intersections (S : Set X) : Prop :=
  ∀ U : ℕ → Set X, (∀ n, IsOpen (U n)) → (∀ n, (S ∩ U n).Nonempty) →
    ∃ p ∈ S, ∀ n, p ∈ U n

private theorem choose_pairs
    (h : ∀ S : Set X, S.Nonempty → Intersections S → ∃ x, S ⊆ closure {x}) (S : Set X) :
    ∃ E : Set (X × Set X), E.Countable ∧ ∀ p ∈ S,
      (∃ e ∈ E, p ∈ closure {e.1}) ∨
      ∃ e ∈ E, e.1 ∈ S ∧ IsOpen e.2 ∧ e.1 ∈ e.2 ∧ p ∉ e.2 := by
  rcases S.eq_empty_or_nonempty with rfl | hn
  · exact ⟨∅, countable_empty, fun _ hp ↦ hp.elim⟩
  by_cases hi : Intersections S
  · obtain ⟨x, hx⟩ := h S hn hi
    exact ⟨{(x, ∅)}, countable_singleton _, fun _ hp ↦ Or.inl ⟨_, mem_singleton _, hx hp⟩⟩
  unfold Intersections at hi
  push Not at hi
  obtain ⟨U, ho, hm, he⟩ := hi
  choose x hx using hm
  let f (n : ℕ) := (x n, U n)
  refine ⟨range f, countable_range _, fun p hp ↦ Or.inr ?_⟩
  obtain ⟨n, hn⟩ := he p hp
  exact ⟨f n, mem_range_self n, (hx n).1, ho n, (hx n).2, hn⟩

private def rest (s : ℕ → X × Set X) : Set X :=
  (closure (range (Prod.fst ∘ s)) ∪ ⋃ n, (s n).2)ᶜ

variable [CountableSpread X]

/-- A density bound from countable spread and common generalisations of sets with
the countable intersection property for nonempty relatively open sets. -/
theorem of_countable_intersections
    (h : ∀ S : Set X, S.Nonempty →
      (∀ U : ℕ → Set X, (∀ n, IsOpen (U n)) → (∀ n, (S ∩ U n).Nonempty) →
        ∃ p ∈ S, ∀ n, p ∈ U n) → ∃ x, S ⊆ closure {x}) :
    density X ≤ 𝔠 := by
  classical
  apply (density_le_iff aleph0_le_continuum).mpr
  rcases isEmpty_or_nonempty X with he | ⟨⟨x₀⟩⟩
  · exact ⟨∅, fun x ↦ isEmptyElim x, by simp⟩
  choose E he hw using choose_pairs h
  let F (s : ℕ → X × Set X) := E (rest s)
  have hF (s : ℕ → X × Set X) : #(F s) ≤ 𝔠 :=
    (le_aleph0_iff_set_countable.mpr (he _)).trans aleph0_le_continuum
  obtain ⟨H, h₀, hsize, hclosed⟩ :=
    exists_closed_under aleph0_le_continuum continuum_power_aleph0 F hF (x₀, ∅)
  let D := Prod.fst '' H
  refine ⟨D, fun p ↦ ?_, (mk_image_le.trans hsize)⟩
  by_contra hp
  let Y := {x | ∃ U : Set X, (x, U) ∈ H ∧ IsOpen U ∧ x ∈ U ∧ p ∉ U}
  choose! U hU ho hu hpU using fun x (hx : x ∈ Y) ↦ hx
  obtain ⟨C, hc, hcount, hcov⟩ := exists_countable_cover CountableSpread.out Y U
    fun x hx ↦ ⟨ho x hx, hu x hx⟩
  let f (x : X) := (x, U x)
  obtain ⟨s, hs⟩ := ((hcount.image f).insert (x₀, ∅)).exists_eq_range (insert_nonempty _ _)
  have hsh : range s ⊆ H :=
    hs ▸ insert_subset h₀ (image_subset_iff.mpr fun x hx ↦ hU x (hc hx))
  have hpR : p ∈ rest s := by
    rintro (hr | hr)
    · exact hp (closure_mono (range_subset_iff.mpr fun n ↦
        mem_image_of_mem Prod.fst (hsh (mem_range_self n))) hr)
    obtain ⟨n, hn⟩ := mem_iUnion.mp hr
    have hsn : s n ∈ insert (x₀, ∅) (f '' C) := hs ▸ mem_range_self n
    rcases hsn with hsn | ⟨x, hx, heq⟩
    · rw [hsn] at hn
      exact hn.elim
    rw [← heq] at hn
    exact hpU x (hc hx) hn
  have hinside : E (rest s) ⊆ H := hclosed s fun n ↦ hsh (mem_range_self n)
  rcases hw _ p hpR with ⟨e, hE, hpe⟩ | ⟨e, hE, hr, hop, hm, hpm⟩
  · exact hp (closure_mono (singleton_subset_iff.mpr (mem_image_of_mem Prod.fst
      (hinside hE))) hpe)
  have hey : e.1 ∈ Y := ⟨e.2, hinside hE, hop, hm, hpm⟩
  have hf (x : X) (hx : x ∈ C) : f x ∈ range s := hs ▸ mem_insert_of_mem _ (mem_image_of_mem f hx)
  apply hr
  rcases hcov hey with hcl | hmem
  · refine Or.inl (closure_mono ?_ hcl)
    intro x hx
    obtain ⟨n, hn⟩ := hf x hx
    exact ⟨n, congrArg Prod.fst hn⟩
  obtain ⟨x, hx, he⟩ := mem_iUnion₂.mp hmem
  obtain ⟨n, hn⟩ := hf x hx
  exact Or.inr (mem_iUnion.mpr ⟨n, hn.symm ▸ he⟩)

/-- Countable spread bounds the density of any quasi-sober space by the continuum. -/
theorem quasiSober [QuasiSober X] : density X ≤ 𝔠 := by
  refine of_countable_intersections fun S hn hi ↦ ?_
  have hirr : IsIrreducible S := by
    refine ⟨hn, fun U V hu hv hsu hsv ↦ ?_⟩
    obtain ⟨p, hp, hm⟩ := hi (fun n ↦ if n = 0 then U else V)
      (fun _ ↦ by split <;> assumption) (fun _ ↦ by split <;> assumption)
    exact ⟨p, hp, hm 0, hm 1⟩
  exact ⟨hirr.genericPoint, hirr.genericPoint_closure_eq.symm ▸ subset_closure⟩

/-- Countable spread bounds the density of any subparacompact R₀ space by the continuum. -/
theorem subparacompact [R0Space X] [h : SubparacompactSpace X] : density X ≤ 𝔠 := by
  refine of_countable_intersections fun S hn hi ↦ ?_
  obtain ⟨x, hx⟩ := hn
  refine ⟨x, fun y hy ↦ ?_⟩
  by_contra hxy
  let U : Set (Set X) := {(closure {x})ᶜ, (closure {y})ᶜ}
  have ho : ∀ u ∈ U, IsOpen u := by
    rintro u (rfl | rfl) <;> exact isClosed_closure.isOpen_compl
  have hc : ⋃₀ U = univ := by
    refine eq_univ_of_forall fun t ↦ mem_sUnion.mpr ?_
    by_cases ht : t ∈ closure ({x} : Set X)
    · refine ⟨_, Or.inr rfl, fun ht' ↦ hxy ?_⟩
      exact ((specializes_iff_mem_closure.mpr ht).trans
        (specializes_iff_mem_closure.mpr ht').symm).mem_closure
    exact ⟨_, Or.inl rfl, ht⟩
  obtain ⟨V, hv, hs⟩ := h.refineCover U ho hc
  choose A ha hxa using fun n ↦ Refinements.member (hv n).cover x
  choose B hb hyb using fun n ↦ Refinements.member (hv n).cover y
  let W (n : ℕ) := if n % 2 = 0 then A (n / 2) else B (n / 2)
  have hw (n : ℕ) : IsOpen (W n) := by
    unfold W
    split
    · exact (hv _).isOpen _ (ha _)
    · exact (hv _).isOpen _ (hb _)
  have hm (n : ℕ) : (S ∩ W n).Nonempty := by
    unfold W
    split
    · exact ⟨x, hx, hxa _⟩
    · exact ⟨y, hy, hyb _⟩
  obtain ⟨p, _, hp⟩ := hi W hw hm
  obtain ⟨n, hn⟩ := hs p
  have hpa : p ∈ A n := by simpa [W] using hp (2 * n)
  have hpb : p ∈ B n := by simpa [W, Nat.add_mod, Nat.mul_add_div] using hp (2 * n + 1)
  have he : A n = B n := hn ⟨ha n, hpa⟩ ⟨hb n, hpb⟩
  obtain ⟨u, (rfl | rfl), hsub⟩ := (hv n).refines _ (ha n)
  · exact hsub (hxa n) (subset_closure rfl)
  · exact hsub (he.symm ▸ hyb n) (subset_closure rfl)

end TopologyByExample.SpreadDensity
