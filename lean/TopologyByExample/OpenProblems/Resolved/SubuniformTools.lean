/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.SetTheory.Cardinal.Regular

/-!
# Small sets for a cardinal of arbitrary cofinality

Let `α` be an infinite cardinal and call a set small if its cardinality is less than `α`. The file
collects elementary facts about unions of small sets which are indexed by the cofinality of `α`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Cardinal

namespace TopologyByExample.OpenProblems.Resolved.Subuniform

variable {α : Cardinal.{0}}

/-- A well-ordered set whose cardinality is the cofinality of `α`. -/
abbrev Idx (α : Cardinal.{0}) : Type := α.ord.cof.ord.ToType

theorem regular_cof (hα : ℵ₀ ≤ α) : (α.ord.cof).IsRegular := isRegular_cof (isSuccLimit_ord hα)

theorem mk_idx : #(Idx α) = α.ord.cof := mk_ord_toType _

theorem mk_union_lt {X : Type} (hα : ℵ₀ ≤ α) {S T : Set X} (hS : #S < α) (hT : #T < α) :
    #(S ∪ T : Set X) < α :=
  (mk_union_le _ _).trans_lt (add_lt_of_lt hα hS hT)

/-- A union of fewer than `cof α` small sets is small. -/
theorem mk_iUnion_lt {I X : Type} (hα : ℵ₀ ≤ α) (hI : #I < α.ord.cof) {C : I → Set X}
    (hC : ∀ i, #(C i) < α) : #(⋃ i, C i) < α :=
  (mk_iUnion_le _).trans_lt (mul_lt_of_lt hα (hI.trans_le (Ordinal.cof_ord_le α))
    (iSup_lt_of_lt_cof_ord hI hC))

/-- The same for a union over a set of indices. -/
theorem mk_biUnion_lt {I X : Type} (hα : ℵ₀ ≤ α) {M : Set I} (hI : #M < α.ord.cof)
    {C : I → Set X} (hC : ∀ i ∈ M, #(C i) < α) : #(⋃ i ∈ M, C i) < α := by
  rw [biUnion_eq_iUnion]
  exact mk_iUnion_lt hα hI fun i ↦ hC i i.property

theorem mk_Iio_idx (i : Idx α) : #(Iio i) < α.ord.cof :=
  (mk_Iio_lt i (by simp)).trans_eq mk_idx

theorem mk_Iic_idx (hα : ℵ₀ ≤ α) (i : Idx α) : #(Iic i) < α.ord.cof := by
  rw [← insert_Iio]
  refine mk_insert_le.trans_lt (add_lt_of_lt (regular_cof hα).aleph0_le (mk_Iio_idx i) ?_)
  exact one_lt_aleph0.trans_le (regular_cof hα).aleph0_le

/-- An unbounded set of indices has full cardinality. -/
theorem mk_of_cofinal (hα : ℵ₀ ≤ α) {M : Set (Idx α)} (hM : ∀ i, ∃ j ∈ M, i ≤ j) :
    #M = α.ord.cof := by
  refine le_antisymm ((mk_set_le M).trans_eq mk_idx) (not_lt.1 fun h ↦ ?_)
  have h1 : (univ : Set (Idx α)) ⊆ ⋃ j ∈ M, Iic j := fun i _ ↦ by
    obtain ⟨j, hj, hij⟩ := hM i
    exact mem_iUnion₂.2 ⟨j, hj, hij⟩
  have h2 : #(⋃ j ∈ M, Iic j : Set (Idx α)) < α.ord.cof :=
    (card_biUnion_lt_iff_forall_of_isRegular (regular_cof hα) h).2 fun j _ ↦ mk_Iic_idx hα j
  have h3 := (mk_le_mk_of_subset h1).trans_lt h2
  rw [mk_univ, mk_idx] at h3
  exact h3.false

/-- A set of size at most `α` has a rank function with values in `Idx α` such that the sets of
points of bounded rank are small. -/
theorem exists_rank {X : Type} (hα : ℵ₀ ≤ α) (hX : #X ≤ α) :
    ∃ r : X → Idx α, ∀ k, #{x | r x ≤ k} < α := by
  classical
  obtain ⟨s, hs, hs'⟩ := Order.exists_cof_eq α.ord.ToType
  rw [Ordinal.cof_toType] at hs'
  obtain ⟨e⟩ : Nonempty (Idx α ≃ s) := Cardinal.eq.1 (mk_idx.trans hs'.symm)
  obtain ⟨j⟩ : Nonempty (X ↪ α.ord.ToType) := by
    rw [← Cardinal.le_def, mk_ord_toType]
    exact hX
  have h1 (x : X) : ∃ k, j x ≤ (e k).val := by
    obtain ⟨y, hy, hxy⟩ := hs (j x)
    exact ⟨e.symm ⟨y, hy⟩, by simpa using hxy⟩
  choose r hr using h1
  refine ⟨r, fun k ↦ ?_⟩
  have h2 : {x | r x ≤ k} ⊆ ⋃ i ∈ Iic k, j ⁻¹' Iic (e i).val := fun x hx ↦
    mem_iUnion₂.2 ⟨r x, hx, hr x⟩
  refine (mk_le_mk_of_subset h2).trans_lt (mk_biUnion_lt hα (mk_Iic_idx hα k) fun i _ ↦ ?_)
  refine (mk_preimage_of_injective _ _ j.injective).trans_lt ?_
  rw [← insert_Iio]
  refine mk_insert_le.trans_lt (add_lt_of_lt hα ?_ (one_lt_aleph0.trans_le hα))
  exact (mk_Iio_lt _ (by simp)).trans_eq (mk_ord_toType α)

/-- Thresholds `ν i < α`, `i ∈ Idx α`, such that a set is not small if it has at least `ν i` points
in the column `i` for cofinally many `i`, and such that an increasing union of length `cof α` which
is not small has a member with at least `ν i` points. -/
theorem exists_thresholds (hα : ℵ₀ ≤ α) : ∃ ν : Idx α → Cardinal.{0}, (∀ i, ν i < α) ∧
    (∀ (X : Type) (π : X → Idx α) (Z : Set X),
      (∀ i, ∃ j, i ≤ j ∧ ν j ≤ #(Z ∩ π ⁻¹' {j} : Set X)) → α ≤ #Z) ∧
    ∀ (X : Type) (S : Set X) (r : X → Idx α), α ≤ #S → ∀ i, ∃ k,
      ν i ≤ #(S ∩ {x | r x ≤ k} : Set X) := by
  classical
  by_cases hreg : α.ord.cof = α
  · refine ⟨fun _ ↦ 1, fun _ ↦ one_lt_aleph0.trans_le hα, fun X π Z hZ ↦ ?_,
      fun X S r hS _ ↦ ?_⟩
    · let M : Set (Idx α) := {j | 1 ≤ #(Z ∩ π ⁻¹' {j} : Set X)}
      have hM : #M = α.ord.cof := mk_of_cofinal hα fun i ↦ by
        obtain ⟨j, hij, hj⟩ := hZ i
        exact ⟨j, hj, hij⟩
      rw [← hreg, ← hM]
      have h1 : M ⊆ π '' Z := fun j hj ↦ by
        obtain ⟨⟨x, hx, hxj⟩⟩ := mk_ne_zero_iff.1 (Cardinal.one_le_iff_ne_zero.1 hj)
        exact ⟨x, hx, hxj⟩
      exact (mk_le_mk_of_subset h1).trans mk_image_le
    · obtain ⟨⟨x, hx⟩⟩ : Nonempty S := mk_ne_zero_iff.1 (aleph0_pos.trans_le (hα.trans hS)).ne'
      exact ⟨r x, Cardinal.one_le_iff_ne_zero.2 (mk_ne_zero_iff.2 ⟨⟨x, hx, le_refl (r x)⟩⟩)⟩
  · have hsing : α.ord.cof < α := lt_of_le_of_ne (Ordinal.cof_ord_le α) hreg
    have hlim (γ : Cardinal.{0}) (h : γ < α) : Order.succ γ < α := by
      refine lt_of_le_of_ne (Order.succ_le_of_lt h) fun h' ↦ ?_
      have h2 : ℵ₀ ≤ γ := by
        by_contra! hγ
        have h3 := isSuccLimit_aleph0.succ_lt hγ
        rw [h'] at h3
        exact absurd h3 (not_lt.2 hα)
      have h1 := (isRegular_succ h2).cof_ord
      rw [h'] at h1
      exact hreg h1
    obtain ⟨r, hr⟩ := exists_rank (X := α.ord.ToType) hα (mk_ord_toType α).le
    have hreach (γ : Cardinal.{0}) (hγ : γ < α) : ∃ i, ∀ j, i ≤ j → γ < #{x | r x ≤ j} := by
      by_contra! hcon
      have h1 : (univ : Set α.ord.ToType) ⊆ ⋃ i : Idx α, {x | r x ≤ i} := fun x _ ↦
        mem_iUnion.2 ⟨r x, le_refl (r x)⟩
      have h2 : #(⋃ i : Idx α, {x | r x ≤ i} : Set α.ord.ToType) ≤ α.ord.cof * γ := by
        refine (mk_iUnion_le _).trans (mul_le_mul' mk_idx.le (ciSup_le' fun i ↦ ?_))
        obtain ⟨j, hij, hj⟩ := hcon i
        exact (mk_le_mk_of_subset fun x hx ↦ le_trans hx hij).trans hj
      have h3 := (mk_le_mk_of_subset h1).trans h2
      rw [mk_univ, mk_ord_toType] at h3
      exact absurd h3 (not_le.2 (mul_lt_of_lt hα hsing hγ))
    refine ⟨fun i ↦ #{x | r x ≤ i}, hr, fun X π Z hZ ↦ ?_, fun X S f hS i ↦ ?_⟩
    · by_contra! hlt
      obtain ⟨i, hi⟩ := hreach _ hlt
      obtain ⟨j, hij, hj⟩ := hZ i
      exact absurd (hj.trans (mk_le_mk_of_subset inter_subset_left)) (not_le.2 (hi j hij))
    · by_contra! hcon
      have h1 : S ⊆ ⋃ k : Idx α, S ∩ {x | f x ≤ k} := fun x hx ↦
        mem_iUnion.2 ⟨f x, hx, le_refl (f x)⟩
      have h2 : #(⋃ k : Idx α, S ∩ {x | f x ≤ k} : Set X) ≤ α.ord.cof * #{x | r x ≤ i} :=
        (mk_iUnion_le _).trans (mul_le_mul' mk_idx.le (ciSup_le' fun k ↦ (hcon k).le))
      exact absurd (hS.trans ((mk_le_mk_of_subset h1).trans h2))
        (not_le.2 (mul_lt_of_lt hα hsing (hr i)))

/-- A set of points of a well-order all of whose initial segments are small has size at most `α`. -/
theorem mk_le_of_segments {K : Type} [LinearOrder K] [WellFoundedLT K] {D : Set K}
    (h : ∀ d ∈ D, #(D ∩ Iio d : Set K) < α) : #D ≤ α := by
  have h1 : Ordinal.type (α := D) (· < ·) ≤ α.ord := by
    refine le_of_forall_lt fun o ho ↦ ?_
    obtain ⟨d, rfl⟩ := Ordinal.typein_surj _ ho
    rw [lt_ord, Ordinal.card_typein]
    refine lt_of_le_of_lt ?_ (h d.val d.property)
    exact mk_le_of_injective (f := fun y ↦ ⟨y.val.val, y.val.property, y.property⟩)
      fun y y' hy ↦ Subtype.ext (Subtype.ext
        (congrArg (fun z : (D ∩ Iio d.val : Set K) ↦ z.val) hy))
  have h2 := Ordinal.card_le_card h1
  rwa [Ordinal.card_type, card_ord] at h2

end TopologyByExample.OpenProblems.Resolved.Subuniform

end
