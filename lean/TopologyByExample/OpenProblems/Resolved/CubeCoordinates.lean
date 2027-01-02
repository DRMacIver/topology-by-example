/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.SetTheory.Cardinal.Aleph
import Mathlib.SetTheory.Cardinal.Arithmetic
import TopologyByExample.Theorems.CubeRecursion

/-!
# Splitting an uncountable set into sequences

Suppose that outside every subset of an uncountable set `τ` of smaller cardinality there is a finite
nonempty set with a given property. We show that `τ` can be split into sequences such that every
tail of each of the sequences contains a set with this property.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Cardinal Function

namespace TopologyByExample.OpenProblems.Resolved.CubeFaces

open TopologyByExample.CubeFaces

/-- The set is split into sequences such that every tail of each sequence contains a set with the
given property. -/
public theorem exists_coordinates {τ : Type} (hτ : ℵ₀ < #τ) (P : Finset τ → Prop) (hP : ¬P ∅)
    (h : ∀ S : Set τ, #S < #τ → ∃ F, P F ∧ Disjoint (F : Set τ) S) :
    ∃ e : τ ≃ τ × ℕ, ∀ l n, ∃ F, P F ∧ ∀ a ∈ F, (e a).1 = l ∧ n ≤ (e a).2 := by
  classical
  let ι := (#τ).ord.ToType
  have hι : #ι = #τ := mk_ord_toType _
  obtain ⟨F, hF, hd⟩ := exists_disjoint (ι := ι) hτ (fun ξ ↦
    (mk_Iio_lt ξ (by rw [hι, Ordinal.type_toType])).trans_eq hι) P h
  obtain ⟨c⟩ : Nonempty (ι ≃ τ × ℕ) := Cardinal.eq.1 (by
    rw [mk_prod, lift_id, lift_id, mk_nat, hι, mul_aleph0_eq hτ.le])
  have hu {a : τ} {ξ η : ι} (h1 : a ∈ F ξ) (h2 : a ∈ F η) : ξ = η := by
    by_contra hne
    exact Finset.disjoint_left.1 (hd ξ η hne) h1 h2
  let ρ (a : τ) : τ := if h : ∃ ξ, a ∈ F ξ then (c h.choose).1 else a
  have hρ {a : τ} {ξ : ι} (ha : a ∈ F ξ) : ρ a = (c ξ).1 := by
    have h : ∃ ξ, a ∈ F ξ := ⟨ξ, ha⟩
    have h1 : ρ a = (c h.choose).1 := dite_eq_left h
    rw [h1, hu h.choose_spec ha]
  have hne (ξ : ι) : (F ξ).Nonempty := Finset.ne_empty_iff_nonempty.1 fun h ↦ hP (h ▸ hF ξ)
  have hinf (l : τ) : Infinite {a // ρ a = l} := by
    choose a ha using fun n ↦ hne (c.symm (l, n))
    refine .of_injective (fun n ↦ (⟨a n, by rw [hρ (ha n), c.apply_symm_apply]⟩ :
      {a // ρ a = l})) fun n m hnm ↦ ?_
    have h1 : a n = a m := congrArg Subtype.val hnm
    have h2 := c.symm.injective (hu (ha n) (h1 ▸ ha m))
    exact congrArg Prod.snd h2
  have hcount (l : τ) : Countable {a // ρ a = l} := by
    have h1 : {a | ρ a = l} ⊆ (⋃ n, (F (c.symm (l, n)) : Set τ)) ∪ {l} := by
      intro a (ha : ρ a = l)
      by_cases h : ∃ ξ, a ∈ F ξ
      · obtain ⟨ξ, hξ⟩ := h
        refine .inl (mem_iUnion.2 ⟨(c ξ).2, ?_⟩)
        rw [← ha, hρ hξ, Prod.mk.eta, c.symm_apply_apply]
        exact hξ
      · have h2 : ρ a = a := dite_eq_right h
        exact .inr (h2.symm.trans ha)
    exact (((countable_iUnion fun n ↦ (F _).countable_toSet).union (countable_singleton l)).mono
      h1).to_subtype
  let g (l : τ) : {a // ρ a = l} ≃ ℕ := Classical.choice nonempty_equiv_of_countable
  let e : τ ≃ τ × ℕ := (Equiv.sigmaFiberEquiv ρ).symm.trans
    ((Equiv.sigmaCongrRight g).trans (Equiv.sigmaEquivProd τ ℕ))
  have he (a : τ) : (e a).1 = ρ a := rfl
  refine ⟨e, fun l n ↦ ?_⟩
  by_contra! hno
  choose b hb hbn using fun k ↦ hno (F (c.symm (l, k))) (hF _)
  have h1 (k : ℕ) : (e (b k)).1 = l := by
    rw [he, hρ (hb k), c.apply_symm_apply]
  refine not_injective_infinite_finite (fun k ↦ (⟨(e (b k)).2, hbn k (h1 k)⟩ : Fin n))
    fun k m hkm ↦ ?_
  have h2 : b k = b m := e.injective (Prod.ext ((h1 k).trans (h1 m).symm)
    (congrArg Fin.val hkm))
  exact congrArg Prod.snd (c.symm.injective (hu (hb k) (h2 ▸ hb m)))

end TopologyByExample.OpenProblems.Resolved.CubeFaces
