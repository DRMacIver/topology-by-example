/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianOrdinalFibresActions
import TopologyByExample.Theorems.HomeomorphismGroupCore
import TopologyByExample.Theorems.InseparableActions
import Mathlib.Data.Finite.Perm
import Mathlib.GroupTheory.Perm.Fin

/-!
# The symmetric groups of the levels of an ordinal

Cardinality, commutativity and torsion in the product of symmetric groups
have exact descriptions in terms of the sizes of the levels.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function
open Cardinal hiding univ

namespace TopologyByExample.OrdinalFibres

universe u

variable {a : Ordinal.{u}} {F : LowerOrdinal a → Type u}

/-- Both countability and finiteness are equivalent to having finite fibres
and only finitely many nonsingleton fibres. -/
theorem size_group :
    (CountableHomeomorphismGroup (OrdinalFibres F) ↔
      (∀ i, Finite (F i)) ∧ {i | Nontrivial (F i)}.Finite) ∧
    (FiniteHomeomorphismGroup (OrdinalFibres F) ↔
      (∀ i, Finite (F i)) ∧ {i | Nontrivial (F i)}.Finite) := by
  have cf : CountableHomeomorphismGroup (OrdinalFibres F) →
      (∀ i, Finite (F i)) ∧ {i | Nontrivial (F i)}.Finite := by
    intro h
    let D := {x : OrdinalFibres F | ∃ y ≠ x, Inseparable x y}
    have hD : D.Finite := HomeoGroups.finite_inseparable_points
    have hm (i : LowerOrdinal a) [Nontrivial (F i)] (v : F i) : point i v ∈ D := by
      obtain ⟨w, hw⟩ := exists_ne v
      exact ⟨point i w, fun he ↦ hw (point_injective i he), inseparable_iff.mpr rfl⟩
    constructor
    · intro i
      cases subsingleton_or_nontrivial (F i) with
      | inl _ => infer_instance
      | inr _ =>
        exact (finite_range_iff (point_injective i)).mp (hD.subset (range_subset_iff.mpr (hm i)))
    refine (hD.image index).subset fun i hi ↦ ?_
    have : Nontrivial (F i) := hi
    obtain ⟨v⟩ := ‹Nontrivial (F i)›.to_nonempty
    exact ⟨point i v, hm i v, rfl⟩
  have fc : (∀ i, Finite (F i)) ∧ {i | Nontrivial (F i)}.Finite →
      FiniteHomeomorphismGroup (OrdinalFibres F) := by
    rintro ⟨hf, hD⟩
    have := hD.to_subtype
    let r (σ : ∀ i, Equiv.Perm (F i)) (i : {i // Nontrivial (F i)}) := σ i.val
    have : Finite (∀ i, Equiv.Perm (F i)) := by
      apply Finite.of_injective r
      intro σ τ he
      funext i
      cases subsingleton_or_nontrivial (F i) with
      | inl _ => exact Subsingleton.elim _ _
      | inr hi => exact congrFun he ⟨i, hi⟩
    exact ⟨Finite.of_surjective _ permEquiv.surjective⟩
  have hf : FiniteHomeomorphismGroup (OrdinalFibres F) →
      CountableHomeomorphismGroup (OrdinalFibres F) := fun h ↦
    ⟨have := h.out; inferInstance⟩
  exact ⟨⟨cf, hf ∘ fc⟩, ⟨cf ∘ hf, fc⟩⟩

private theorem commutative_iff (Y : Type u) :
    IsMulCommutative (Equiv.Perm Y) ↔ #Y ≤ 2 := by
  have aux [Finite Y] : IsMulCommutative (Equiv.Perm Y) ↔ #Y ≤ 2 := by
    rw [Equiv.Perm.isMulCommutative_iff_card_le_two, ← Nat.cast_card]
    norm_cast
  constructor
  · intro h
    let _ : TopologicalSpace Y := ⊥
    have : DiscreteTopology Y := ⟨rfl⟩
    have : AbelianHomeomorphismGroup Y := by
      refine ⟨fun e d ↦ _root_.Homeomorph.ext fun x ↦ ?_⟩
      exact DFunLike.congr_fun (isMulCommutative_iff.mp h d.toEquiv e.toEquiv) x
    have : Finite Y := HomeoGroups.discrete_abelianHomeo_finite
    exact aux.mp h
  intro h
  have : Finite Y := mk_lt_aleph0_iff.mp (h.trans_lt ofNat_lt_aleph0)
  exact aux.mpr h

/-- The group is abelian exactly when every level has at most two points. -/
theorem abelian_iff :
    AbelianHomeomorphismGroup (OrdinalFibres F) ↔ ∀ i, #(F i) ≤ 2 := by
  classical
  have he : AbelianHomeomorphismGroup (OrdinalFibres F) ↔
      IsMulCommutative (OrdinalFibres F ≃ₜ OrdinalFibres F) :=
    ⟨fun h ↦ isMulCommutative_iff.mpr fun e d ↦ h.out d e,
      fun h ↦ ⟨fun e d ↦ isMulCommutative_iff.mp h d e⟩⟩
  rw [he, ← (permEquiv (F := F)).isMulCommutative, isMulCommutative_iff]
  constructor
  · intro h i
    apply (commutative_iff (F i)).mp
    refine isMulCommutative_iff.mpr fun σ τ ↦ ?_
    simpa only [Pi.mul_apply, update_self] using
      congrFun (h (update 1 i σ) (update 1 i τ)) i
  intro h σ τ
  exact funext fun i ↦ isMulCommutative_iff.mp ((commutative_iff _).mpr (h i)) (σ i) (τ i)

private theorem torsion_iff_power :
    TorsionHomeomorphismGroup (OrdinalFibres F) ↔
      ∀ σ : ∀ i, Equiv.Perm (F i), ∃ n : ℕ, 0 < n ∧ ∀ i, (σ i) ^ n = 1 := by
  have iter (σ : ∀ i, Equiv.Perm (F i)) (n : ℕ) (i : LowerOrdinal a) (x : F i) :
      (permEquiv σ : OrdinalFibres F → OrdinalFibres F)^[n] (point i x) =
        point i (((σ i) ^ n) x) := by
    induction n with
    | zero => rfl
    | succ n ih => rw [iterate_succ_apply', ih, permEquiv_apply, pow_succ', Equiv.Perm.mul_apply]
  constructor
  · intro h σ
    obtain ⟨n, hn, he⟩ := h.out (permEquiv σ)
    refine ⟨n, hn, fun i ↦ Equiv.ext fun x ↦ point_injective i ?_⟩
    exact (iter σ n i x).symm.trans (congrFun he (point i x))
  intro h
  constructor
  intro e
  obtain ⟨σ, rfl⟩ := permEquiv.surjective e
  obtain ⟨n, hn, he⟩ := h σ
  refine ⟨n, hn, funext ?_⟩
  rintro ⟨i, x⟩
  exact (iter σ n i x).trans (by rw [he]; rfl)

private theorem finite_of_torsion [h : TorsionHomeomorphismGroup (OrdinalFibres F)]
    (i : LowerOrdinal a) : Finite (F i) := by
  classical
  let _ : TopologicalSpace (F i) := ⊥
  have : DiscreteTopology (F i) := ⟨rfl⟩
  have : TorsionHomeomorphismGroup (F i) := by
    constructor
    intro e
    obtain ⟨n, hn, he⟩ := torsion_iff_power.mp h (update 1 i e.toEquiv)
    have hp := he i
    rw [update_self] at hp
    refine ⟨n, hn, ?_⟩
    change (e.toEquiv : F i → F i)^[n] = _
    rw [← Equiv.Perm.coe_pow, hp]
    rfl
  exact HomeoGroups.discrete_torsionHomeo_finite

private theorem full_cycle (Y : Type u) [Finite Y] :
    ∃ e : Equiv.Perm Y, Nat.card Y ≤ orderOf e := by
  let _ := Fintype.ofFinite Y
  rw [Nat.card_eq_fintype_card]
  by_cases h : 2 ≤ Fintype.card Y
  · refine ⟨(Fintype.equivFin Y).symm.permCongrHom (finRotate _), ?_⟩
    rw [MulEquiv.orderOf_eq, (isCycle_finRotate_of_le h).orderOf, support_finRotate_of_le h,
      Finset.card_univ, Fintype.card_fin]
  exact ⟨1, by rw [orderOf_one]; omega⟩

/-- The group is torsion exactly when a single finite bound works for all levels. -/
theorem torsion_iff :
    TorsionHomeomorphismGroup (OrdinalFibres F) ↔ ∃ n : ℕ, ∀ i, #(F i) ≤ n := by
  constructor
  · intro h
    have (i : LowerOrdinal a) : Finite (F i) := finite_of_torsion i
    choose σ hσ using fun i ↦ full_cycle (F i)
    obtain ⟨n, hn, he⟩ := torsion_iff_power.mp h σ
    refine ⟨n, fun i ↦ ?_⟩
    rw [← Nat.cast_card, Nat.cast_le]
    exact (hσ i).trans (orderOf_le_of_pow_eq_one hn (he i))
  rintro ⟨n, hn⟩
  apply torsion_iff_power.mpr
  intro σ
  refine ⟨n.factorial, Nat.factorial_pos _, fun i ↦ orderOf_dvd_iff_pow_eq_one.mp ?_⟩
  have : Finite (F i) := mk_lt_aleph0_iff.mp ((hn i).trans_lt natCast_lt_aleph0)
  refine (orderOf_dvd_natCard (σ i)).trans ?_
  rw [Nat.card_perm]
  apply Nat.factorial_dvd_factorial
  rw [← Nat.cast_le (α := Cardinal.{u}), Nat.cast_card]
  exact hn i

end TopologyByExample.OrdinalFibres
