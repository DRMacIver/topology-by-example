/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SequentialModels.FarRelationIn
import TopologyByExample.Forcing.CohenSymmetry.Finite

/-!
# A criterion for free sequences

A sequence of pairs of far sets is free if for each `η` some filter of sets of natural numbers
contains the second members of the pairs up to `η` and the first members of the later pairs.

* `finite_of_part`: a set which is finite in some model is finite.
* `isFreeSequenceOn_of_filters`: the criterion.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- A set which is finite in some model is finite. -/
theorem finite_of_part {T : Set ZFSet.{u}} {s o : ZFSet.{u}}
    (h : s ⊆ o ∧ ∃ n ∈ ZFSet.omega.{u}, HasInjectionIn T s n) : Set.Finite {x | x ∈ s} := by
  obtain ⟨-, n, hn, f, -, hf, hi⟩ := h
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
  refine CohenSymmetry.finite_relation ((Set.finite_lt_nat n).image zfNat.{u})
    (fun y x ↦ x ∈ s ∧ ZFSet.pair x y ∈ f) (fun y _ x x' h h' ↦ ?_) fun x hx ↦ ?_
  · exact hi x h.1 x' h'.1 y (ZFSet.pair_mem_prod.mp (hf.1 h.2)).2 h.2 h'.2
  · obtain ⟨y, hy, -⟩ := hf.2 x hx
    have hyn := (ZFSet.pair_mem_prod.mp (hf.1 hy)).2
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ hn hyn)
    exact ⟨_, ⟨k, zfNat_mem_iff.mp hyn, rfl⟩, hx, hy⟩

/-- **A criterion for free sequences.** The filter for `η` consists of the sets with the
property `P`. -/
theorem isFreeSequenceOn_of_filters {T : Set ZFSet.{u}} {o p R A B : ZFSet.{u}}
    (hA : ZFSet.IsFunc o p A) (hB : ZFSet.IsFunc o p B)
    (hR : ∀ ξ ∈ o, ZFSet.pair (apply A ξ) (apply B ξ) ∈ R)
    (h : ∀ η ∈ o, ∃ P : ZFSet.{u} → Prop, P ZFSet.omega ∧
      (∀ {W W'}, P W → P W' → P (W ∩ W')) ∧ (∀ {W}, P W → ∃ n ∈ ZFSet.omega, n ∈ W) ∧
        ∀ ξ ∈ o, (ξ ⊆ η → P (apply B ξ)) ∧ (η ∈ ξ → P (apply A ξ))) :
    IsFreeSequenceOn T o p ZFSet.omega R A B := by
  have hp {F ξ : ZFSet.{u}} (hF : ZFSet.IsFunc o p F) (hξ : ξ ∈ o) :
      ZFSet.pair ξ (apply F ξ) ∈ F :=
    pair_apply_mem (isFunction_of_isFunc hF) ((dom_eq_of_isFunc hF).symm ▸ hξ)
  refine ⟨hA, hB, fun ξ hξ a _ b _ ha hb ↦ ?_, fun η hη s _ t _ hs ht hsη htη ↦ ?_⟩
  · rw [← apply_eq_of_mem (isFunction_of_isFunc hA) ha,
      ← apply_eq_of_mem (isFunction_of_isFunc hB) hb]
    exact hR ξ hξ
  obtain ⟨P, hω, hi, hne, h⟩ := h η hη
  have hmeet {s : Set ZFSet.{u}} (hs : s.Finite) {F : ZFSet.{u} → ZFSet.{u}}
      (hF : ∀ ξ ∈ s, P (F ξ)) : ∃ E, P E ∧ ∀ ξ ∈ s, E ⊆ F ξ := by
    induction s, hs using Set.Finite.induction_on with
    | empty => exact ⟨_, hω, fun _ h ↦ h.elim⟩
    | @insert y s _ _ ih =>
      obtain ⟨E, hE, h⟩ := ih fun ξ hξ ↦ hF ξ (.inr hξ)
      refine ⟨E ∩ F y, hi hE (hF y (.inl rfl)), fun ξ hξ z hz ↦ ?_⟩
      obtain ⟨hz, hz'⟩ := ZFSet.mem_inter.mp hz
      rcases hξ with rfl | hξ
      exacts [hz', h ξ hξ hz]
  obtain ⟨E, hE, hEs⟩ := hmeet (finite_of_part hs) (F := apply B) fun ξ hξ ↦
    (h ξ (hs.1 hξ)).1 (hsη ξ hξ)
  obtain ⟨E', hE', hEt⟩ := hmeet (finite_of_part ht) (F := apply A) fun ξ hξ ↦
    (h ξ (ht.1 hξ)).2 (htη ξ hξ)
  obtain ⟨n, hn, hnE⟩ := hne (hi hE hE')
  obtain ⟨hnE, hnE'⟩ := ZFSet.mem_inter.mp hnE
  exact ⟨n, hn, fun ξ hξ ↦ ⟨_, apply_mem_codomain hB (hs.1 hξ), hp hB (hs.1 hξ), hEs ξ hξ hnE⟩,
    fun ξ hξ ↦ ⟨_, apply_mem_codomain hA (ht.1 hξ), hp hA (ht.1 hξ), hEt ξ hξ hnE'⟩⟩

end TopologyByExample.Forcing
