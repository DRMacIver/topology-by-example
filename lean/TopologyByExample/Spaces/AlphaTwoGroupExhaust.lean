/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.AlphaTwoGroupPick
public import Mathlib.Data.Set.Countable
public import Mathlib.Data.Finsupp.Basic
public import Mathlib.Order.Interval.Finset.Nat

/-!
# Countable records of vanishing requirements

Exhaust both a countable family of sets to be made convergent and the
underlying group by increasing finite lists. Every finite certificate
for control is captured on one of the lists.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.Alpha.RamseyGroup

variable {X : Type} {A : Set (Set V)} {H : ℕ → Set V}

/-- A countable set as the increasing union of a sequence of finite sets. -/
structure Lists (S : Set X) (L : ℕ → Set X) : Prop where
  sub : ∀ n, L n ⊆ S
  fin : ∀ n, (L n).Finite
  mono : Monotone L
  cover : ∀ x ∈ S, ∃ n, x ∈ L n

theorem lists {S : Set X} (h : S.Countable) : ∃ L, Lists S L := by
  by_cases he : S.Nonempty
  swap
  · exact ⟨fun _ ↦ ∅, fun _ ↦ empty_subset _, fun _ ↦ finite_empty, monotone_const,
      fun x hx ↦ (he ⟨x, hx⟩).elim⟩
  obtain ⟨f, rfl⟩ := h.exists_eq_range he
  exact ⟨fun n ↦ f '' Iic n, fun n ↦ image_subset_range _ _, fun n ↦ (finite_Iic n).image f,
    fun _ _ h ↦ image_mono (Iic_subset_Iic.mpr h), by
      rintro _ ⟨i, rfl⟩
      exact ⟨i, i, mem_Iic.mpr (le_refl i), rfl⟩⟩

theorem Lists.fin_cover {S : Set X} {L : ℕ → Set X} (h : Lists S L)
    {s : Set X} (hs : s.Finite) (he : s ⊆ S) : ∃ n, s ⊆ L n := by
  induction s, hs using Set.Finite.induction_on with
  | empty => exact ⟨0, empty_subset _⟩
  | @insert x s _ _ ih =>
    obtain ⟨n, hn⟩ := ih ((subset_insert _ _).trans he)
    obtain ⟨m, hm⟩ := h.cover x (he (mem_insert _ _))
    exact ⟨max m n, insert_subset (h.mono (le_max_left _ _) hm)
      (hn.trans (h.mono (le_max_right _ _)))⟩

/-- All finite requirements are accounted for by a single increasing
sequence of sets. -/
structure Exhausts (A : Set (Set V)) (H : ℕ → Set V) : Prop where
  mono : Monotone H
  control : ∀ n, Controlled A (H n)
  sets : ∀ P ∈ A, ∃ n, P ⊆ H n
  pts : ∀ v, ∃ n, v ∈ H n
  capture : ∀ T, Controlled A T → ∃ n, ∀ c, Mask c → Kills c (H n) → Kills c T

theorem exhaustion (h : A.Countable) : ∃ H, Exhausts A H := by
  obtain ⟨L, hl⟩ := lists h
  obtain ⟨E, he⟩ := lists (countable_univ (α := V))
  refine ⟨fun n ↦ ⋃₀ L n ∪ E n, fun i j hij ↦ union_subset_union
    (sUnion_mono (hl.mono hij)) (he.mono hij),
    fun n ↦ Controlled.basic (hl.sub n) (hl.fin n) (he.fin n), ?_, ?_, ?_⟩
  · intro P hp
    obtain ⟨n, hn⟩ := hl.cover P hp
    exact ⟨n, fun _ hv ↦ Or.inl (mem_sUnion.mpr ⟨P, hn, hv⟩)⟩
  · intro v
    obtain ⟨n, hn⟩ := he.cover v (mem_univ _)
    exact ⟨n, Or.inr hn⟩
  rintro T ⟨M, hm, hf, F', hf', ht⟩
  obtain ⟨i, hi⟩ := hl.fin_cover hf hm
  obtain ⟨j, hj⟩ := he.fin_cover hf' (subset_univ _)
  exact ⟨max i j, fun c hc hk ↦ ht c hc fun x hx ↦
    hk x (union_subset_union (sUnion_mono (hi.trans (hl.mono (le_max_left _ _))))
      (hj.trans (he.mono (le_max_right _ _))) hx)⟩

theorem Exhausts.insert {Q : Set V} (h : Exhausts A H)
    (hQ : ∀ n, Free (H n ∪ Q)) : Good (insert Q A) := by
  apply Good.insert
  intro T ht
  obtain ⟨n, hn⟩ := h.capture T ht
  obtain ⟨R, hr, L, hm, hk, he⟩ := hQ n
  refine ⟨R, hr, L, hm, ?_, he⟩
  rintro i x (hx | hx)
  · exact hn _ (hm i) (fun y hy ↦ hk i y (Or.inl hy)) x hx
  exact hk i x (Or.inr hx)

theorem Controlled.biUnion {s : Set X} {P : X → Set V} (hs : s.Finite)
    (h : ∀ i ∈ s, Controlled A (P i)) : Controlled A (⋃ i ∈ s, P i) := by
  induction s, hs using Set.Finite.induction_on with
  | empty => simpa using Controlled.finite A (finite_empty (α := V))
  | @insert i s _ _ ih =>
    rw [biUnion_insert]
    exact (h i (mem_insert _ _)).union (ih fun k hk ↦ h k (mem_insert_of_mem _ hk))

theorem coord_null_row (t : D) (n : ℕ) : Null (coord t) (row n) := by
  refine (finite_singleton (e t)).subset ?_
  rintro x ⟨⟨k, rfl⟩, hk⟩
  have ht : (n, k) = t := by_contra fun he ↦ hk (by rw [coord_e, ite_eq_right he])
  exact congrArg e ht

private theorem row_bounds {S : Set (Set V)} (hs : S.Finite) (h : S ⊆ range row) :
    ∃ n : ℕ, ∀ t : D, n < t.1 → Kills (coord t) (⋃₀ S) := by
  induction S, hs using Set.Finite.induction_on with
  | empty => exact ⟨0, by simp [Kills]⟩
  | @insert s S _ _ ih =>
    obtain ⟨n, hn⟩ := ih ((subset_insert _ _).trans h)
    obtain ⟨m, rfl⟩ := h (mem_insert _ _)
    refine ⟨max m n, fun t ht x hx ↦ ?_⟩
    rw [sUnion_insert] at hx
    rcases hx with ⟨k, rfl⟩ | hx
    · exact (coord_e _ _).trans (ite_eq_right fun he ↦
        ((le_max_left _ _).trans_lt ht).ne (congrArg Prod.fst he))
    exact hn _ ((le_max_right _ _).trans_lt ht) x hx

theorem good_rows : Good (range row) := by
  apply Good.of_basic
  intro H hh hf E he
  obtain ⟨n, hn⟩ := row_bounds hf hh
  have hl : (⋃ v ∈ E, (v.support : Set D)).Finite :=
    he.biUnion fun v _ ↦ v.support.finite_toSet
  obtain ⟨m, hm⟩ := (hl.image Prod.fst).bddAbove
  refine ⟨{i | max n m < i}, reserve_large (eventually_gt_atTop _),
    fun t ↦ coord t.val, fun _ ↦ Built.read _ _, ?_, fun _ _ ↦ rfl⟩
  rintro t v (hv | hv)
  · exact hn _ ((le_max_left _ _).trans_lt t.property) v hv
  have ht : t.val ∉ v.support := fun h ↦ ((le_max_right _ _).trans_lt t.property).not_ge
    (hm (mem_image_of_mem _ (mem_iUnion₂.mpr ⟨v, hv, h⟩)))
  exact Finsupp.notMem_support_iff.mp ht

end TopologyByExample.Alpha.RamseyGroup
