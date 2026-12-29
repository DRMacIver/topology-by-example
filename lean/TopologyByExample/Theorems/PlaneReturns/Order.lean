/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.UrysohnsLemma
import Mathlib.Tactic.Linarith
import TopologyByExample.Crosswalk.AssertDecl

/-!
# A continuous order for a compact relation of height two

A compact relation without three consecutive arrows admits a
bounded continuous function increasing along all its arrows.
Two applications of Urysohn separation suffice, with prescribed
values on compact sets of initial and terminal points.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.FixedPointIndex.PlaneReturns

variable {X : Type*} [TopologicalSpace X] [T4Space X]

/-- An order function with a uniform gap and optional low and high
values, for a compact relation without three successive arrows. -/
theorem order_of_no_three {R : Set (X × X)} {L H : Set X} (hc : IsCompact R)
    (ht : ∀ x y z w, (x, y) ∈ R → (y, z) ∈ R → (z, w) ∉ R)
    (hl : IsCompact L) (hh : IsCompact H) (hd : Disjoint L H)
    (hL : ∀ x y, (x, y) ∈ R → y ∉ L) (hH : ∀ x y, (x, y) ∈ R → x ∉ H) :
    ∃ r : C(X, ℝ), (∀ x, r x ∈ Icc (0 : ℝ) 2) ∧ (∀ x ∈ L, r x = 0) ∧
      (∀ x ∈ H, r x = 2) ∧ ∀ x y, (x, y) ∈ R → r x + 1 ≤ r y := by
  let A := Prod.fst '' R
  let B := Prod.snd '' R
  let E := Prod.snd '' (R ∩ Prod.fst ⁻¹' B)
  have ha : IsCompact A := hc.image continuous_fst
  have hb : IsCompact B := hc.image continuous_snd
  have he : IsCompact E :=
    (hc.inter_right (hb.isClosed.preimage continuous_fst)).image continuous_snd
  have hd₁ : Disjoint (A ∪ L) (E ∪ H) := by
    apply disjoint_left.mpr
    rintro _ (⟨⟨z, w⟩, hzw, rfl⟩ | hz) hy
    · rcases hy with ⟨⟨y, z'⟩, ⟨hyz, hy⟩, heq⟩ | h
      · change z' = z at heq
        subst z'
        obtain ⟨⟨x, y'⟩, hxy, heq⟩ := (show y ∈ B from hy)
        change y' = y at heq
        subst y'
        exact ht x y z w hxy hyz hzw
      exact hH _ _ hzw h
    rcases hy with ⟨⟨y, z⟩, ⟨hyz, _⟩, rfl⟩ | h
    · exact hL _ _ hyz hz
    exact disjoint_left.mp hd hz h
  obtain ⟨u, hu₀, hu₁, hu⟩ :=
    exists_continuous_zero_one_of_isClosed (ha.union hl).isClosed (he.union hh).isClosed hd₁
  let K := Prod.fst '' (R ∩ {p | u p.2 ≤ 1 / 2})
  have hk : IsCompact K :=
    (hc.inter_right (isClosed_le (u.continuous.comp continuous_snd) continuous_const)).image
      continuous_fst
  have hd₂ : Disjoint (K ∪ L) (B ∪ H) := by
    apply disjoint_left.mpr
    rintro _ (⟨⟨x, y⟩, ⟨hxy, hy⟩, rfl⟩ | hx) hz
    · rcases hz with hx | hx
      · have hy' : u y = 1 := hu₁ (Or.inl ⟨(x, y), ⟨hxy, hx⟩, rfl⟩)
        change u y ≤ 1 / 2 at hy
        linarith
      exact hH _ _ hxy hx
    rcases hz with ⟨⟨w, z⟩, hwz, rfl⟩ | hz
    · exact hL _ _ hwz hx
    exact disjoint_left.mp hd hx hz
  obtain ⟨v, hv₀, hv₁, hv⟩ :=
    exists_continuous_zero_one_of_isClosed (hk.union hl).isClosed (hb.union hh).isClosed hd₂
  refine ⟨⟨fun x ↦ v x + min 1 (2 * u x),
    v.continuous.add (continuous_const.min (continuous_const.mul u.continuous))⟩,
    fun x ↦ ?_, fun x hx ↦ ?_, fun x hx ↦ ?_, fun x y hxy ↦ ?_⟩
  · change v x + min 1 (2 * u x) ∈ Icc (0 : ℝ) 2
    constructor
    · exact add_nonneg (hv x).1 (le_min zero_le_one (mul_nonneg (by norm_num) (hu x).1))
    · linarith [(hv x).2, min_le_left (1 : ℝ) (2 * u x)]
  · change v x + min 1 (2 * u x) = 0
    rw [hv₀ (Or.inr hx), hu₀ (Or.inr hx)]
    norm_num
  · change v x + min 1 (2 * u x) = 2
    rw [hv₁ (Or.inr hx), hu₁ (Or.inr hx)]
    norm_num
  change v x + min 1 (2 * u x) + 1 ≤ v y + min 1 (2 * u y)
  have hx : u x = 0 := hu₀ (Or.inl ⟨(x, y), hxy, rfl⟩)
  have hy : v y = 1 := hv₁ (Or.inl ⟨(x, y), hxy, rfl⟩)
  rw [hx, hy, mul_zero, min_eq_right zero_le_one, add_zero]
  by_cases h : u y ≤ 1 / 2
  · have hvx : v x = 0 := hv₀ (Or.inl ⟨(x, y), ⟨hxy, h⟩, rfl⟩)
    rw [hvx, zero_add]
    exact le_add_of_nonneg_right (le_min zero_le_one (mul_nonneg (by norm_num) (hu y).1))
  rw [min_eq_left (show 1 ≤ 2 * u y by linarith)]
  exact add_le_add_left (hv x).2 1

assert_standard_axioms order_of_no_three

end TopologyByExample.FixedPointIndex.PlaneReturns
