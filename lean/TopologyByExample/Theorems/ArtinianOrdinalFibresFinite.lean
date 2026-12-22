/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianOrdinalFibresModels
import Mathlib.Data.Finset.Sort
import Mathlib.Data.Set.Finite.Lattice

/-!
# Finite chains of indiscrete fibres

A finite list of nonzero cardinalities specifies a hereditarily connected
space with finitely many open sets, even when the fibres are infinite.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.OrdinalFibres

universe u

/-- A nonempty finite list of positive cardinals with a value greater than
one gives a non-T₀ Artinian chain. All the tests concern only the listed
values and the positions of the two ends. -/
theorem exists_finite_levels {n : ℕ} (m : Fin (n + 1) → Cardinal.{u}) (hp : ∀ i, 0 < m i)
    (hn : ∃ i, 1 < m i) :
    ∃ (Y : Type u) (_ : TopologicalSpace Y),
      ArtinianSpace Y ∧ HereditarilyConnectedSpace Y ∧ ¬T0Space Y ∧ Finite (Opens Y) ∧
      (IndiscreteTopology Y ↔ n = 0) ∧ #Y = Cardinal.sum m ∧
      (∀ κ : Cardinal.{u}, ℵ₀ ≤ κ → (#Y ≤ κ ↔ ∀ i, m i ≤ κ)) ∧
      (Finite Y ↔ ∀ i, m i < ℵ₀) ∧
      (HasIsolatedPoint Y ↔ m 0 = 1) ∧ (HasClosedPoint Y ↔ m (Fin.last n) = 1) ∧
      (InjectivelyPathConnectedSpace Y ↔ 𝔠 ≤ m 0) ∧
      (LocallyInjectivelyPathConnectedSpace Y ↔ 𝔠 ≤ m 0) ∧
      (HomeomorphismFixedPointProperty Y ↔ ∃ i, m i = 1) ∧
      ((∀ x : Y, ∃ e : Y ≃ₜ Y, e x = x ∧ e ≠ Homeomorph.refl _) ↔
        (∃ i, 2 < m i) ∨ ∃ i j, i ≠ j ∧ 1 < m i ∧ 1 < m j) ∧
      (AbelianHomeomorphismGroup Y ↔ ∀ i, m i ≤ 2) ∧
      (TorsionHomeomorphismGroup Y ↔ Finite Y) ∧
      (CountableHomeomorphismGroup Y ↔ Finite Y) ∧
      (FiniteHomeomorphismGroup Y ↔ Finite Y) := by
  classical
  let a : Ordinal.{u} := (n + 1 : ℕ)
  have ha : a.card = ((n + 1 : ℕ) : Cardinal) := Ordinal.card_nat _
  have hf : a.card < ℵ₀ := ha.trans_lt natCast_lt_aleph0
  have : Finite (LowerOrdinal a) := mk_lt_aleph0_iff.mp
    ((LowerOrdinal.cardinality _).trans_lt hf)
  let _ := Fintype.ofFinite (LowerOrdinal a)
  have hc : Fintype.card (LowerOrdinal a) = n + 1 := by
    rw [← Nat.cast_inj (R := Cardinal.{u}), ← mk_fintype, LowerOrdinal.cardinality, ha]
  let e := Fintype.orderIsoFinOfCardEq (LowerOrdinal a) hc
  let s (i : LowerOrdinal a) := m (e.symm i)
  have hs (i) : s (e i) = m i := congrArg m (e.symm_apply_apply i)
  have hall (P : Cardinal.{u} → Prop) : (∀ i, P (s i)) ↔ ∀ i, P (m i) :=
    ⟨fun h i ↦ hs i ▸ h (e i), fun h i ↦ h (e.symm i)⟩
  have hex (P : Cardinal.{u} → Prop) : (∃ i, P (s i)) ↔ ∃ i, P (m i) :=
    ⟨fun ⟨i, hi⟩ ↦ ⟨e.symm i, hi⟩, fun ⟨i, hi⟩ ↦ ⟨e i, (hs i).symm ▸ hi⟩⟩
  have hb : IsBot (e 0) := by
    intro i
    obtain ⟨j, rfl⟩ := e.surjective i
    exact e.monotone (Fin.zero_le j)
  have ht : IsTop (e (Fin.last n)) := by
    intro i
    obtain ⟨j, rfl⟩ := e.surjective i
    exact e.monotone (Fin.le_last j)
  obtain ⟨Y, t, h⟩ := exists_with_sizes s ((hall (0 < ·)).mpr hp) ((hex (1 < ·)).mpr hn) hb
  refine ⟨Y, t, h.artinian, h.hereditarilyConnected, h.not_t0, h.finiteOpens.mpr hf,
    ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · rw [h.indiscrete, ha]
    norm_cast
    omega
  · rw [h.cardinality]
    exact mk_congr (Equiv.sigmaCongrLeft (β := fun i ↦ (m i).out) e.symm.toEquiv)
  · intro κ hk
    rw [h.bound κ hk, and_iff_right (hf.le.trans hk), hall (· ≤ κ)]
  · rw [h.finite, and_iff_right hf, hall (· < ℵ₀)]
  · rw [h.isolated, hs]
  · rw [h.closed]
    constructor
    · rintro ⟨i, hi, he⟩
      have hi' : i = e (Fin.last n) := le_antisymm (ht i) (hi _)
      exact (hs _).symm.trans (hi' ▸ he)
    intro he
    exact ⟨_, ht, (hs _).trans he⟩
  · rw [h.injectivePaths, hs]
  · rw [h.localInjectivePaths, hs]
  · rw [h.fixed, hex (· = 1)]
  · rw [h.stabilizers, hex (2 < ·)]
    refine or_congr Iff.rfl ⟨?_, ?_⟩
    · rintro ⟨i, j, hij, hi, hj⟩
      exact ⟨e.symm i, e.symm j, e.symm.injective.ne hij, hi, hj⟩
    rintro ⟨i, j, hij, hi, hj⟩
    exact ⟨e i, e j, e.injective.ne hij, hi.trans_eq (hs i).symm, hj.trans_eq (hs j).symm⟩
  · rw [h.abelian, hall (· ≤ 2)]
  · rw [h.torsion, h.finite, and_iff_right hf]
    constructor
    · rintro ⟨k, hk⟩ i
      exact (hk i).trans_lt natCast_lt_aleph0
    intro hfin
    obtain ⟨k, hk⟩ := (finite_range fun i ↦ (s i).toNat).bddAbove
    exact ⟨k, fun i ↦ (cast_toNat_of_lt_aleph0 (hfin i)).symm.trans_le
      (Nat.cast_le.mpr (hk (mem_range_self i)))⟩
  · rw [h.countableGroup, h.finite, and_iff_right hf, and_iff_left (Set.toFinite _)]
  rw [h.finiteGroup, h.finite, and_iff_right hf, and_iff_left (Set.toFinite _)]

/-- In a finite list of positive sizes with some nonsingleton, at most four
entries suffice to retain the two ends, every common upper bound, the existence
of a singleton and the existence of two distinct nonsingleton levels. -/
theorem four_levels_suffice {I : Type*} [Finite I] (m : I → Cardinal.{u})
    (hp : ∀ i, 0 < m i) (hn : ∃ i, 1 < m i) {p q : I} (hpq : p ≠ q) :
    ∃ S : Finset I, p ∈ S ∧ q ∈ S ∧ S.card ≤ 4 ∧
      (∀ κ, (∀ i, m i ≤ κ) ↔ ∀ i ∈ S, m i ≤ κ) ∧
      ((∃ i, m i = 1) ↔ ∃ i ∈ S, m i = 1) ∧
      ((∃ i j, i ≠ j ∧ 1 < m i ∧ 1 < m j) ↔
        ∃ i ∈ S, ∃ j ∈ S, i ≠ j ∧ 1 < m i ∧ 1 < m j) := by
  classical
  let _ := Fintype.ofFinite I
  obtain ⟨r, -, hr⟩ := Finset.univ.exists_max_image m ⟨p, Finset.mem_univ p⟩
  have hmax (i) := hr i (Finset.mem_univ i)
  obtain ⟨k, hk⟩ := hn
  have hr' := hk.trans_le (hmax k)
  have select : ∃ t,
      ((∃ i, m i = 1) → m p = 1 ∨ m q = 1 ∨ m t = 1) ∧
      ((∃ i j, i ≠ j ∧ 1 < m i ∧ 1 < m j) →
        (1 < m p ∧ 1 < m q) ∨ t ≠ r ∧ 1 < m t) := by
    by_cases he : m p = 1 ∨ m q = 1
    · have he' (t : I) : m p = 1 ∨ m q = 1 ∨ m t = 1 := he.imp_right Or.inl
      by_cases h : ∃ i j, i ≠ j ∧ 1 < m i ∧ 1 < m j
      · obtain ⟨i, j, hij, hi, hj⟩ := h
        by_cases hri : i = r
        · exact ⟨j, fun _ ↦ he' _, fun _ ↦ Or.inr ⟨hri ▸ hij.symm, hj⟩⟩
        exact ⟨i, fun _ ↦ he' _, fun _ ↦ Or.inr ⟨hri, hi⟩⟩
      exact ⟨p, fun _ ↦ he' _, fun h' ↦ (h h').elim⟩
    have hf : 1 < m p ∧ 1 < m q :=
      ⟨lt_of_le_of_ne (Cardinal.one_le_iff_pos.mpr (hp p)) (fun h ↦ he (Or.inl h.symm)),
       lt_of_le_of_ne (Cardinal.one_le_iff_pos.mpr (hp q)) (fun h ↦ he (Or.inr h.symm))⟩
    by_cases h : ∃ i, m i = 1
    · obtain ⟨i, hi⟩ := h
      exact ⟨i, fun _ ↦ Or.inr (Or.inr hi), fun _ ↦ Or.inl hf⟩
    exact ⟨p, fun h' ↦ (h h').elim, fun _ ↦ Or.inl hf⟩
  obtain ⟨t, ht, he⟩ := select
  refine ⟨{p, q, r, t}, by simp, by simp, Finset.card_le_four, ?_, ?_, ?_⟩
  · exact fun _ ↦ ⟨fun h i _ ↦ h i, fun h i ↦ (hmax i).trans (h r (by simp))⟩
  · refine ⟨fun h ↦ ?_, fun ⟨i, _, hi⟩ ↦ ⟨i, hi⟩⟩
    rcases ht h with h | h | h
    · exact ⟨p, by simp, h⟩
    · exact ⟨q, by simp, h⟩
    exact ⟨t, by simp, h⟩
  refine ⟨fun h ↦ ?_, fun ⟨i, _, j, _, hij⟩ ↦ ⟨i, j, hij⟩⟩
  rcases he h with h | h
  · exact ⟨p, by simp, q, by simp, hpq, h⟩
  exact ⟨t, by simp, r, by simp, h.1, h.2, hr'⟩

end TopologyByExample.OrdinalFibres
