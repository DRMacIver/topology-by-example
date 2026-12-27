/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Model.Basic

/-!
# Ordinals in a transitive model

Limit ordinals, unions of sets of ordinals and successors of von Neumann ordinals, and closure of a
transitive model under these operations.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

/-! ### Ordinals in `TransitiveModel M` -/

/-- A von Neumann ordinal `α` is a limit ordinal if it is nonempty and closed under successor. -/
def IsLimitOrdinal (α : ZFSet.{u}) : Prop :=
  ZFSet.IsOrdinal α ∧ α ≠ ∅ ∧ ∀ β ∈ α, insert β β ∈ α

/-- The union (supremum) of a set of von Neumann ordinals is a von Neumann ordinal. -/
theorem isOrdinal_sUnion {a : ZFSet.{u}} (ha : ∀ x ∈ a, ZFSet.IsOrdinal x) :
    ZFSet.IsOrdinal (ZFSet.sUnion a) := by
  rw [ZFSet.isOrdinal_iff_forall_mem_isOrdinal]
  refine ⟨ZFSet.IsTransitive.sUnion' fun x hx => (ha x hx).isTransitive, fun y hy => ?_⟩
  obtain ⟨x, hxa, hyx⟩ := ZFSet.mem_sUnion.mp hy
  exact (ha x hxa).mem hyx

/-- Every ordinal of a transitive model `M` has its successor in `M`, and every set of ordinals
in `M` has its supremum in `M`. -/
theorem succ_ordinal_mem {M : Set ZFSet.{u}} [TransitiveModel M] {α : ZFSet.{u}} (hα : α ∈ M) :
    insert α α ∈ M :=
  TransitiveModel.insert_mem hα hα

/-- A nonzero ordinal contains `0`. -/
theorem empty_mem_of_isOrdinal {α : ZFSet.{u}} (h : ZFSet.IsOrdinal α) (hne : α ≠ ∅) : ∅ ∈ α := by
  obtain ⟨β, hβ, hm⟩ := ZFSet.regularity α hne
  convert hβ
  refine ((ZFSet.eq_empty β).mpr fun x hx ↦ ZFSet.notMem_empty x (hm ▸ ?_)).symm
  exact ZFSet.mem_inter.mpr ⟨h.isTransitive _ hβ hx, hx⟩

/-- A nonzero ordinal without a largest member is a limit ordinal. -/
theorem isLimitOrdinal_of_unbounded {δ : ZFSet.{u}} (ho : ZFSet.IsOrdinal δ) (h0 : δ ≠ ∅)
    (h : ∀ γ ∈ δ, ∃ β ∈ δ, γ ∈ β) : IsLimitOrdinal δ := by
  refine ⟨ho, h0, fun γ hγ ↦ ?_⟩
  obtain ⟨β, hβ, hγβ⟩ := h γ hγ
  refine (ZFSet.isOrdinal_succ (ho.mem hγ)).mem_of_subset_of_mem ho (fun x hx ↦ ?_) hβ
  rcases ZFSet.mem_insert_iff.mp hx with rfl | hx
  · exact hγβ
  · exact (ho.mem hβ).mem_trans hx hγβ

/-! ### Successors -/

/-- Von Neumann ordinal successor `x + 1 = insert x x`. -/
def zfSucc (x : ZFSet.{u}) : ZFSet.{u} := insert x x

lemma mem_zfSucc {x z : ZFSet.{u}} : z ∈ zfSucc x ↔ z = x ∨ z ∈ x := ZFSet.mem_insert_iff

lemma mem_zfSucc_self (x : ZFSet.{u}) : x ∈ zfSucc x := ZFSet.mem_insert_iff.mpr (Or.inl rfl)

/-- The successor of a natural number is a natural number. -/
theorem zfSucc_mem_omega {n : ZFSet.{u}} (hn : n ∈ ZFSet.omega.{u}) : zfSucc n ∈ ZFSet.omega.{u} :=
  ZFSet.omega_succ hn

lemma isOrdinal_zfSucc {x : ZFSet.{u}} (hx : ZFSet.IsOrdinal x) : ZFSet.IsOrdinal (zfSucc x) :=
  ZFSet.isOrdinal_succ hx

/-- An ordinal that is not closed under successors is a successor. -/
theorem eq_succ_of_notMem {α β : ZFSet.{u}} (hα : ZFSet.IsOrdinal α) (hβ : β ∈ α)
    (hn : insert β β ∉ α) : insert β β = α := by
  rcases (ZFSet.isOrdinal_succ (hα.mem hβ)).mem_trichotomous hα with he | he | he
  · exact (hn he).elim
  · exact he
  rcases ZFSet.mem_insert_iff.mp he with rfl | he
  · exact (ZFSet.mem_irrefl _ hβ).elim
  · exact (ZFSet.mem_irrefl _ (hα.isTransitive _ hβ he)).elim

/-- The union of the successor of an ordinal `α` is `α`. -/
theorem sUnion_insert_self {α : ZFSet.{u}} (hα : α.IsOrdinal) :
    ZFSet.sUnion (insert α α) = α := by
  ext z; rw [ZFSet.mem_sUnion]; constructor
  · rintro ⟨w, hw, hzw⟩
    exact (ZFSet.mem_insert_iff.mp hw).elim (fun h ↦ h ▸ hzw) (fun h ↦ hα.isTransitive _ h hzw)
  · exact fun hz ↦ ⟨α, ZFSet.mem_insert α α, hz⟩

end TopologyByExample.Forcing
