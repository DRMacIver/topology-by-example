/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianOrdinalFibresModels
import Mathlib.Data.Set.Finite.Lattice

/-!
# Ordinals with finitely many prescribed levels

A constant size away from finitely many prescribed fibres reduces all size
tests to finitely many comparisons. The alternative of unbounded finite
sizes produces a homeomorphism of infinite order without an infinite fibre.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set
open Cardinal hiding univ

namespace TopologyByExample.OrdinalFibres

universe u

variable {a : Ordinal.{u}} {b : LowerOrdinal a} {S : Set (LowerOrdinal a)}
  {m : LowerOrdinal a → Cardinal.{u}} {X : Type u} [TopologicalSpace X]

/-- Over an infinite ordinal the size test works for all cardinals, since
neither the ordinal nor the space can be finite. -/
theorem RealizesSizes.bound_of_infinite (h : RealizesSizes m b X) (ha : ℵ₀ ≤ a.card)
    (κ : Cardinal.{u}) : #X ≤ κ ↔ a.card ≤ κ ∧ ∀ i, m i ≤ κ := by
  by_cases hk : ℵ₀ ≤ κ
  · exact h.bound κ hk
  exact iff_of_false (fun hX ↦ ha.not_gt
    (h.finite.mp (mk_lt_aleph0_iff.mp (hX.trans_lt (lt_of_not_ge hk)))).1)
    (fun h ↦ hk (ha.trans h.1))

/-- A finite set of finite cardinalities has a common finite bound. -/
private theorem bounded_iff (hf : (range m).Finite) :
    (∃ n : ℕ, ∀ i, m i ≤ n) ↔ ∀ i, m i < ℵ₀ := by
  constructor
  · rintro ⟨n, hn⟩ i
    exact (hn i).trans_lt natCast_lt_aleph0
  intro h
  obtain ⟨n, hn⟩ := (hf.image Cardinal.toNat).bddAbove
  exact ⟨n, fun i ↦ (cast_toNat_of_lt_aleph0 (h i)).symm.trans_le
    (Nat.cast_le.mpr (hn (mem_image_of_mem _ (mem_range_self i))))⟩

private theorem stabilizers_off_finite (ha : ℵ₀ ≤ a.card) (hS : S.Finite)
    {d : Cardinal.{u}} (hd : ∀ i ∉ S, m i = d) (h : RealizesSizes m b X) :
    (∀ x : X, ∃ e : X ≃ₜ X, e x = x ∧ e ≠ Homeomorph.refl _) ↔
      1 < d ∨ (∃ i ∈ S, 2 < m i) ∨ ∃ i ∈ S, ∃ j ∈ S, i ≠ j ∧ 1 < m i ∧ 1 < m j := by
  rw [h.stabilizers]
  constructor
  · intro hs
    by_cases he : 1 < d
    · exact Or.inl he
    have hmem (i) (hi : 1 < m i) : i ∈ S := by
      by_contra hn
      exact he (hi.trans_eq (hd i hn))
    rcases hs with ⟨i, hi⟩ | ⟨i, j, hij, hi, hj⟩
    · exact Or.inr (Or.inl ⟨i, hmem i (Cardinal.one_lt_two.trans hi), hi⟩)
    exact Or.inr (Or.inr ⟨i, hmem i hi, j, hmem j hj, hij, hi, hj⟩)
  rintro (he | ⟨i, -, hi⟩ | ⟨i, -, j, -, hij, hi, hj⟩)
  · have : Infinite (LowerOrdinal a) := aleph0_le_mk_iff.mp (by rwa [LowerOrdinal.cardinality])
    obtain ⟨i, hi, j, hj, hij⟩ := hS.infinite_compl.nontrivial
    exact Or.inr ⟨i, j, hij, he.trans_eq (hd i hi).symm, he.trans_eq (hd j hj).symm⟩
  · exact Or.inl ⟨i, hi⟩
  exact Or.inr ⟨i, j, hij, hi, hj⟩

/-- On an infinite ordinal, prescribe finitely many fibre sizes and use the
same positive cardinal everywhere else. The bounds on the size of the space
and the group properties require only the finitely many specified values
and the common value. -/
theorem exists_constant_off_finite (ha : ℵ₀ ≤ a.card) (hb : IsBot b) (hS : S.Finite)
    (r : LowerOrdinal a → Cardinal.{u}) (hr : ∀ i ∈ S, 0 < r i)
    (d : Cardinal.{u}) (hd : 0 < d) (hn : 1 < d ∨ ∃ i ∈ S, 1 < r i) :
    ∃ (s : LowerOrdinal a → Cardinal.{u}) (Y : Type u) (_ : TopologicalSpace Y),
      RealizesSizes s b Y ∧
      (∀ i ∈ S, s i = r i) ∧ (∀ i ∉ S, s i = d) ∧
      (∀ κ : Cardinal.{u}, #Y ≤ κ ↔ a.card ≤ κ ∧ d ≤ κ ∧ ∀ i ∈ S, r i ≤ κ) ∧
      (TorsionHomeomorphismGroup Y ↔ d < ℵ₀ ∧ ∀ i ∈ S, r i < ℵ₀) ∧
      (FiniteHomeomorphismGroup Y ↔ d = 1 ∧ ∀ i ∈ S, r i < ℵ₀) ∧
      (AbelianHomeomorphismGroup Y ↔ d ≤ 2 ∧ ∀ i ∈ S, r i ≤ 2) ∧
      (HomeomorphismFixedPointProperty Y ↔ d = 1 ∨ ∃ i ∈ S, r i = 1) ∧
      ((∀ x : Y, ∃ e : Y ≃ₜ Y, e x = x ∧ e ≠ Homeomorph.refl _) ↔
        1 < d ∨ (∃ i ∈ S, 2 < r i) ∨ ∃ i ∈ S, ∃ j ∈ S, i ≠ j ∧ 1 < r i ∧ 1 < r j) := by
  classical
  have : Infinite (LowerOrdinal a) := aleph0_le_mk_iff.mp (by rwa [LowerOrdinal.cardinality])
  let s (i) := if i ∈ S then r i else d
  have hs (i) (hi : i ∈ S) : s i = r i := ite_eq_left hi
  have ho (i) (hi : i ∉ S) : s i = d := ite_eq_right hi
  obtain ⟨k, hk⟩ := hS.infinite_compl.nonempty
  have hall (P : Cardinal.{u} → Prop) :
      (∀ i, P (s i)) ↔ P d ∧ ∀ i ∈ S, P (r i) := by
    constructor
    · intro h
      exact ⟨ho k hk ▸ h k, fun i hi ↦ hs i hi ▸ h i⟩
    rintro ⟨h, hf⟩ i
    by_cases hi : i ∈ S
    · exact (hs i hi).symm ▸ hf i hi
    exact (ho i hi).symm ▸ h
  have hex (P : Cardinal.{u} → Prop) :
      (∃ i, P (s i)) ↔ P d ∨ ∃ i ∈ S, P (r i) := by
    constructor
    · rintro ⟨i, hi⟩
      by_cases h : i ∈ S
      · exact Or.inr ⟨i, h, hs i h ▸ hi⟩
      exact Or.inl (ho i h ▸ hi)
    rintro (h | ⟨i, hi, h⟩)
    · exact ⟨k, (ho k hk).symm ▸ h⟩
    exact ⟨i, (hs i hi).symm ▸ h⟩
  have hF : (range s).Finite := by
    refine ((hS.image r).insert d).subset ?_
    rintro _ ⟨i, rfl⟩
    by_cases hi : i ∈ S
    · exact Or.inr ⟨i, hi, (hs i hi).symm⟩
    exact Or.inl (ho i hi)
  have hD : {i | 1 < s i}.Finite ↔ d = 1 := by
    constructor
    · intro h
      refine le_antisymm (le_of_not_gt fun he ↦ ?_) (Cardinal.one_le_iff_pos.mpr hd)
      exact hS.infinite_compl (h.subset fun i hi ↦ he.trans_eq (ho i hi).symm)
    intro h
    exact hS.subset fun i hi ↦ by
      by_contra hi'
      exact (show 1 < s i from hi).ne' ((ho i hi').trans h)
  obtain ⟨Y, t, h⟩ := exists_with_sizes s ((hall (0 < ·)).mpr ⟨hd, hr⟩)
    ((hex (1 < ·)).mpr hn) hb
  refine ⟨s, Y, t, h, hs, ho, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · intro κ
    rw [h.bound_of_infinite ha, hall (· ≤ κ)]
  · rw [h.torsion, bounded_iff hF, hall (· < ℵ₀)]
  · rw [h.finiteGroup, hall (· < ℵ₀), hD]
    exact ⟨fun h ↦ ⟨h.2, h.1.2⟩, fun h ↦ ⟨⟨h.1.trans_lt one_lt_aleph0, h.2⟩, h.1⟩⟩
  · rw [h.abelian, hall (· ≤ 2)]
  · rw [h.fixed, hex (· = 1)]
  rw [stabilizers_off_finite ha hS ho h]
  refine or_congr Iff.rfl (or_congr ?_ ?_)
  · exact exists_congr fun i ↦ and_congr_right fun hi ↦ by rw [hs i hi]
  refine exists_congr fun i ↦ and_congr_right fun hi ↦
    exists_congr fun j ↦ and_congr_right fun hj ↦ ?_
  rw [hs i hi, hs j hj]

/-- On an infinite ordinal one may prescribe finitely many positive finite
sizes and realise every size of at least two elsewhere. All levels are
finite, but the product group has an element of infinite order. -/
theorem exists_unbounded_finite (ha : ℵ₀ ≤ a.card) (hb : IsBot b) (hS : S.Finite)
    (r : LowerOrdinal a → Cardinal.{u}) (hr : ∀ i ∈ S, 0 < r i ∧ r i < ℵ₀) :
    ∃ (s : LowerOrdinal a → Cardinal.{u}) (Y : Type u) (_ : TopologicalSpace Y),
      RealizesSizes s b Y ∧ (∀ i ∈ S, s i = r i) ∧ (∀ i ∉ S, 1 < s i) ∧
      (∀ n : ℕ, ∃ i ∉ S, s i = ((n + 2 : ℕ) : Cardinal)) ∧
      (∀ i, s i < ℵ₀) ∧ #Y = a.card ∧ ¬TorsionHomeomorphismGroup Y ∧
      ¬AbelianHomeomorphismGroup Y ∧ ¬CountableHomeomorphismGroup Y ∧
      (HomeomorphismFixedPointProperty Y ↔ ∃ i ∈ S, r i = 1) ∧
      (∀ x : Y, ∃ e : Y ≃ₜ Y, e x = x ∧ e ≠ Homeomorph.refl _) := by
  classical
  have : Infinite (LowerOrdinal a) := aleph0_le_mk_iff.mp (by rwa [LowerOrdinal.cardinality])
  let e := Set.Infinite.natEmbedding _ hS.infinite_compl
  let g (n : ℕ) := (e n).val
  have hg : Function.Injective g := fun _ _ he ↦ e.injective (Subtype.ext he)
  let f := Function.extend g id (fun _ ↦ 0)
  let s (i) := if i ∈ S then r i else ((f i + 2 : ℕ) : Cardinal.{u})
  have hs (i) (hi : i ∈ S) : s i = r i := ite_eq_left hi
  have ho (i) (hi : i ∉ S) : s i = ((f i + 2 : ℕ) : Cardinal) := ite_eq_right hi
  have hu (n : ℕ) : ∃ i ∉ S, s i = ((n + 2 : ℕ) : Cardinal) := by
    refine ⟨g n, (e n).property, ?_⟩
    rw [ho _ (e n).property, show f (g n) = n from hg.extend_apply _ _ _]
  have hd (i) (hi : i ∉ S) : 1 < s i := by
    rw [ho i hi]
    exact_mod_cast Nat.succ_lt_succ (Nat.succ_pos _)
  have hp (i) : 0 < s i := by
    by_cases hi : i ∈ S
    · exact (hr i hi).1.trans_eq (hs i hi).symm
    exact zero_lt_one.trans (hd i hi)
  have hf (i) : s i < ℵ₀ := by
    by_cases hi : i ∈ S
    · exact (hs i hi).trans_lt (hr i hi).2
    exact (ho i hi).trans_lt natCast_lt_aleph0
  have hbig (n : ℕ) : ∃ i, (n : Cardinal) < s i := by
    obtain ⟨i, -, hi⟩ := hu n
    exact ⟨i, (Nat.cast_lt.mpr (Nat.lt_add_of_pos_right (by decide : 0 < 2))).trans_eq hi.symm⟩
  obtain ⟨j, hj⟩ := hbig 2
  rw [Nat.cast_two] at hj
  obtain ⟨Y, t, h⟩ := exists_with_sizes s hp ⟨j, Cardinal.one_lt_two.trans hj⟩ hb
  refine ⟨s, Y, t, h, hs, hd, hu, hf, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · exact le_antisymm ((h.bound a.card ha).mpr ⟨le_rfl, fun i ↦ (hf i).le.trans ha⟩)
      (((h.bound_of_infinite ha _).mp le_rfl).1)
  · rw [h.torsion]
    rintro ⟨n, hn⟩
    obtain ⟨i, hi⟩ := hbig n
    exact hi.not_ge (hn i)
  · exact fun hab ↦ hj.not_ge (h.abelian.mp hab j)
  · exact fun hc ↦ hS.infinite_compl ((h.countableGroup.mp hc).2.subset fun i hi ↦ hd i hi)
  · rw [h.fixed]
    constructor
    · rintro ⟨i, hi⟩
      have hiS : i ∈ S := by
        by_contra hn
        exact (hd i hn).ne' hi
      exact ⟨i, hiS, (hs i hiS).symm.trans hi⟩
    rintro ⟨i, hiS, hi⟩
    exact ⟨i, (hs i hiS).trans hi⟩
  exact h.stabilizers.mpr (Or.inl ⟨j, hj⟩)

end TopologyByExample.OrdinalFibres
