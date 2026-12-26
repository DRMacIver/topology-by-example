/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.SetTheory.Cardinal.Regular
public import Mathlib.GroupTheory.Coset.Basic
import Mathlib.SetTheory.Cardinal.Free

/-!
# Ordinal-valued lengths on groups and normal forms

An ordinal-valued length `rk` on a group satisfies `rk (x * y) ≤ max (rk x) (rk y)`, and it is zero
only at the identity. The elements of length less than a given ordinal form a subgroup. Removing a
representative of the coset of `x` modulo the subgroup of all elements that are shorter than `x`
gives the shorter element `tail x`, and iteration gives a normal form. Multiplication on the right
by an element shorter than `x` changes only the tail of `x`.

Every group has a length `rk` with values below the initial ordinal of its cardinality, such that
the elements of length less than `α` are at most `max |α| ℵ₀` in number.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Function Cardinal

namespace TopologyByExample.OpenProblems.Resolved.UltrametricLength

/-- An ordinal-valued ultrametric length on a group. -/
structure Length (G : Type) [Group G] where
  /-- The length. -/
  rk : G → Ordinal.{0}
  /-- Only the identity has length zero. -/
  rk_eq_zero : ∀ x, rk x = 0 ↔ x = 1
  /-- The ultrametric inequality. -/
  rk_mul : ∀ x y, rk (x * y) ≤ max (rk x) (rk y)
  /-- Inverses have the same length. -/
  rk_inv : ∀ x, rk x⁻¹ = rk x

namespace Length

variable {G : Type} [Group G] (L : Length G)

theorem rk_mul_of_lt {x v : G} (h : L.rk v < L.rk x) : L.rk (x * v) = L.rk x := by
  refine le_antisymm ((L.rk_mul x v).trans (max_le le_rfl h.le)) ?_
  by_contra! hlt
  have h1 := L.rk_mul (x * v) v⁻¹
  rw [mul_inv_cancel_right, L.rk_inv] at h1
  exact (max_lt hlt h).not_ge h1

theorem rk_mul_of_lt' {x v : G} (h : L.rk v < L.rk x) : L.rk (v * x) = L.rk x := by
  rw [← L.rk_inv, mul_inv_rev, L.rk_mul_of_lt (by rwa [L.rk_inv, L.rk_inv]), L.rk_inv]

/-- The subgroup of all elements shorter than `x`, together with the identity. -/
@[expose] def ball (α : Ordinal.{0}) : Subgroup G where
  carrier := {x | x = 1 ∨ L.rk x < α}
  one_mem' := Or.inl rfl
  mul_mem' := by
    rintro x y (rfl | hx) (rfl | hy)
    · exact Or.inl (one_mul 1)
    · exact Or.inr (by rwa [one_mul])
    · exact Or.inr (by rwa [mul_one])
    · exact Or.inr ((L.rk_mul x y).trans_lt (max_lt hx hy))
  inv_mem' := by
    rintro x (rfl | hx)
    · exact Or.inl inv_one
    · exact Or.inr (by rwa [L.rk_inv])

theorem mem_ball {α : Ordinal.{0}} {x : G} : x ∈ L.ball α ↔ x = 1 ∨ L.rk x < α := Iff.rfl

/-- The element that remains when the leading factor of the normal form is removed. -/
noncomputable def tail (x : G) : G := (x : G ⧸ L.ball (L.rk x)).out⁻¹ * x

theorem rk_tail {x : G} (hx : x ≠ 1) : L.rk (L.tail x) < L.rk x := by
  have h : L.tail x ∈ L.ball (L.rk x) := QuotientGroup.eq.1 (QuotientGroup.out_eq' _)
  rcases L.mem_ball.1 h with h | h
  · rw [h, (L.rk_eq_zero 1).2 rfl]
    exact pos_iff_ne_zero.2 fun h' ↦ hx ((L.rk_eq_zero x).1 h')
  · exact h

theorem tail_mul {x v : G} (h : L.rk v < L.rk x) : L.tail (x * v) = L.tail x * v := by
  have h1 : ((x * v : G) : G ⧸ L.ball (L.rk x)) = (x : G ⧸ L.ball (L.rk x)) := by
    refine (QuotientGroup.eq.2 ?_).symm
    rw [inv_mul_cancel_left]
    exact Or.inr h
  unfold tail
  rw [L.rk_mul_of_lt h, h1, mul_assoc]

/-- Induction along the normal form. -/
theorem induction {P : G → Prop} (one : P 1) (step : ∀ x, x ≠ 1 → P (L.tail x) → P x) (x : G) :
    P x := by
  induction h : L.rk x using WellFoundedLT.induction generalizing x with
  | ind α ih =>
    by_cases hx : x = 1
    · exact hx ▸ one
    · exact step x hx (ih _ (h ▸ L.rk_tail hx) _ rfl)

/-- A quantity that is computed along the normal form. -/
theorem exists_rec {Y : Type} (a : Y) (f : G → Y → Y) :
    ∃ c : G → Y, c 1 = a ∧ ∀ x, x ≠ 1 → c x = f x (c (L.tail x)) := by
  classical
  let r : G → G → Prop := fun y x ↦ L.rk y < L.rk x
  have hr : WellFounded r := InvImage.wf L.rk wellFounded_lt
  let c : G → Y := hr.fix fun x ih ↦ if hx : x = 1 then a else f x (ih _ (L.rk_tail hx))
  refine ⟨c, ?_, fun x hx ↦ ?_⟩
  · rw [show c 1 = _ from hr.fix_eq _ _]
    simp
  · conv_lhs => rw [show c x = _ from hr.fix_eq _ _]
    simp only [hx, dite_false]
    rfl

/-- The part of `b` below a given ordinal. -/
theorem exists_low (b : G) {θ : Ordinal.{0}} (hθ : 0 < θ) (Q : G → G → Prop)
    (refl : ∀ x, Q x x) (step : ∀ x y, x ≠ 1 → Q (L.tail x) y → Q x y) :
    ∃ h, L.rk h < θ ∧ ∀ v, L.rk v < θ → Q (b * v) (h * v) := by
  refine L.induction (P := fun b ↦ ∃ h, L.rk h < θ ∧ ∀ v, L.rk v < θ → Q (b * v) (h * v)) ?_ ?_ b
  · exact ⟨1, by rwa [(L.rk_eq_zero 1).2 rfl], fun v _ ↦ refl _⟩
  · rintro x hx ⟨h, h1, h2⟩
    by_cases hxθ : L.rk x < θ
    · exact ⟨x, hxθ, fun v _ ↦ refl _⟩
    · refine ⟨h, h1, fun v hv ↦ ?_⟩
      have hvx : L.rk v < L.rk x := hv.trans_le (not_lt.1 hxθ)
      refine step _ _ (fun h' ↦ ?_) (by rw [L.tail_mul hvx]; exact h2 v hv)
      have := L.rk_mul_of_lt hvx
      rw [h', (L.rk_eq_zero 1).2 rfl] at this
      exact hx ((L.rk_eq_zero x).1 this.symm)

end Length

/-- The subgroup generated by a set has at most `max #S ℵ₀` elements. -/
theorem mk_closure_le {G : Type} [Group G] (S : Set G) : #(Subgroup.closure S) ≤ max #S ℵ₀ := by
  rcases isEmpty_or_nonempty S with h | h
  · rw [isEmpty_coe_sort.1 h, Subgroup.closure_empty]
    exact (mk_le_one_iff_set_subsingleton.2 subsingleton_singleton).trans
      (one_le_aleph0.trans (le_max_right _ _))
  · rw [← mk_freeGroup, ← Subtype.range_coe (s := S), ← FreeGroup.range_lift_eq_closure,
      Subtype.range_coe]
    exact mk_le_of_surjective (FreeGroup.lift (Subtype.val : S → G)).rangeRestrict_surjective

/-- Every group has a length with small balls. -/
theorem exists_length (G : Type) [Group G] [Infinite G] : ∃ L : Length G, (∀ x, L.rk x < (#G).ord) ∧
    (∀ α, #{x | L.rk x ≤ α} ≤ max α.card ℵ₀) ∧
    ∀ θ : Cardinal.{0}, ℵ₀ < θ → θ ≤ #G → ∀ β < θ.ord, ∃ x, β < L.rk x ∧ L.rk x < θ.ord := by
  classical
  obtain ⟨r, hr, hord⟩ := exists_ord_eq G
  let idx : G → Ordinal.{0} := fun x ↦ Ordinal.typein r x
  have hidx : Injective idx := Ordinal.typein_injective r
  let S : Ordinal.{0} → Set G := fun α ↦ {x | idx x < α}
  have hS : ∀ α, #(S α) ≤ α.card := by
    intro α
    by_cases h : ∃ y, idx y = α
    · obtain ⟨y, rfl⟩ := h
      refine le_of_eq ?_
      have : S (idx y) = {x | r x y} := by
        ext x
        exact Ordinal.typein_lt_typein r
      rw [this]
      rfl
    · have h1 : (#G).ord ≤ α := by
        by_contra! h2
        rw [hord] at h2
        exact h (Ordinal.typein_surj r h2)
      exact (mk_set_le _).trans (by simpa using Ordinal.card_le_card h1)
  let H : Ordinal.{0} → Subgroup G := fun α ↦ Subgroup.closure (S α)
  have hH : ∀ α β, α ≤ β → H α ≤ H β := fun α β h ↦
    Subgroup.closure_mono fun x (hx : idx x < α) ↦ hx.trans_le h
  have hne : ∀ x, ∃ α, x ∈ H α := fun x ↦
    ⟨Order.succ (idx x), Subgroup.subset_closure (Order.lt_succ (idx x))⟩
  let rk : G → Ordinal.{0} := fun x ↦ sInf {α | x ∈ H α}
  have hrk : ∀ x, x ∈ H (rk x) := fun x ↦ csInf_mem (s := {α | x ∈ H α}) (hne x)
  have hle : ∀ x α, x ∈ H α → rk x ≤ α := fun x α h ↦ csInf_le' h
  have hiff : ∀ x α, rk x ≤ α ↔ x ∈ H α := fun x α ↦ ⟨fun h ↦ hH _ _ h (hrk x), hle x α⟩
  have hsucc : ∀ x, rk x ≤ Order.succ (idx x) := fun x ↦
    hle _ _ (Subgroup.subset_closure (Order.lt_succ (idx x)))
  let L : Length G :=
    { rk := rk
      rk_eq_zero := fun x ↦ by
        rw [← nonpos_iff_eq_zero, hiff]
        have : S 0 = ∅ := eq_empty_of_forall_notMem fun x (hx : idx x < 0) ↦
          not_lt_zero hx
        change x ∈ Subgroup.closure (S 0) ↔ _
        rw [this, Subgroup.closure_empty, Subgroup.mem_bot]
      rk_mul := fun x y ↦ (hiff _ _).2 (Subgroup.mul_mem _ (hH _ _ (le_max_left _ _) (hrk x))
        (hH _ _ (le_max_right _ _) (hrk y)))
      rk_inv := fun x ↦ le_antisymm ((hiff _ _).2 (Subgroup.inv_mem _ (hrk x)))
        ((hiff _ _).2 (by simpa using Subgroup.inv_mem _ (hrk x⁻¹))) }
  refine ⟨L, fun x ↦ (hsucc x).trans_lt ?_, fun α ↦ ?_, fun θ hθ hθG β hβ ↦ ?_⟩
  · exact (isSuccLimit_ord (aleph0_le_mk G)).succ_lt (hord ▸ Ordinal.typein_lt_type r x)
  · have : {x | L.rk x ≤ α} = (H α : Set G) := Set.ext fun x ↦ hiff x α
    rw [this]
    exact (mk_closure_le _).trans (max_le_max (hS α) le_rfl)
  · by_contra! hcon
    have h1 : S θ.ord ⊆ (H β : Set G) := fun x hx ↦ by
      refine (hiff x β).1 (not_lt.1 fun h ↦ (hcon x h).not_gt ?_)
      exact (hsucc x).trans_lt ((isSuccLimit_ord hθ.le).succ_lt hx)
    have h2 : θ ≤ #(S θ.ord) := by
      rcases hθG.eq_or_lt with rfl | hlt
      · have : S (#G).ord = Set.univ := eq_univ_of_forall fun x ↦ by
          change idx x < (#G).ord
          rw [hord]
          exact Ordinal.typein_lt_type r x
        rw [this, mk_univ]
      · obtain ⟨y, hy⟩ := Ordinal.typein_surj r (o := θ.ord) (hord ▸ ord_lt_ord.2 hlt)
        have h3 : S θ.ord = {x | r x y} := by
          ext x
          rw [← hy]
          exact Ordinal.typein_lt_typein r
        have h4 : (Ordinal.typein r y).card = θ := by
          rw [show Ordinal.typein r y = θ.ord from hy, card_ord]
        rw [h3, ← h4]
        exact le_of_eq rfl
    have h5 := h2.trans ((mk_le_mk_of_subset h1).trans ((mk_closure_le _).trans
      (max_le_max (hS β) le_rfl)))
    exact h5.not_gt (max_lt (lt_ord.1 hβ) hθ)

end TopologyByExample.OpenProblems.Resolved.UltrametricLength
