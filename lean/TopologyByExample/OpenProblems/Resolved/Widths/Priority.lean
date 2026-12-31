/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.MixedGroups.Criterion
public import Mathlib.Order.Prod.Lex.Basic

/-!
# Ordering countably many families of equations

Enumerate each family in its initial ordinal and merge the enumerations
by ordinal index, breaking ties by family number. An equation in a family
of size κ has fewer than max(κ,𝔠) predecessors, regardless of the other
family sizes.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Cardinal Topology

namespace TopologyByExample.OpenProblems.Resolved.Widths

open MixedGroups

variable {E G : Type} [AddCommGroup G]

/-- The number of available choices required at a given equation. -/
def width (m : E → ℕ) (e : E) := max 𝔠 #{x : E | m x = m e}

theorem priority (m : E → ℕ) :
    ∃ (_ : LinearOrder E) (_ : WellFoundedLT E), ∀ x : E, #(Iio x) < width m x := by
  classical
  let F n := {x : E | m x = n}
  let U n := (#(F n)).ord.ToType
  have h (n) : #(F n) = #(U n) := (mk_ord_toType _).symm
  let f (n) := Classical.choice (Cardinal.eq.mp (h n))
  let r (n) (x : F n) := Ordinal.typein (α := U n) (· < ·) (f n x)
  let c (x : E) := r (m x) ⟨x, rfl⟩
  let g (x : E) : Ordinal.{0} ×ₗ ℕ := toLex (c x, m x)
  have hi : Injective (fun z : Σ n, F n ↦ (toLex (r z.1 z.2, z.1) : Ordinal.{0} ×ₗ ℕ)) := by
    rintro ⟨n, x⟩ ⟨k, y⟩ he
    have hnk : n = k := congrArg (fun z ↦ (ofLex z).2) he
    subst k
    have hxy : x = y := (f n).injective
      (Ordinal.typein_injective (α := U n) (· < ·) (congrArg (fun z ↦ (ofLex z).1) he))
    rw [hxy]
  have hg : Injective g := fun x y he ↦ congrArg (fun z : Σ n, F n ↦ z.2.val)
    (hi (a₁ := ⟨m x, x, rfl⟩) (a₂ := ⟨m y, y, rfl⟩) he)
  let : LinearOrder E := LinearOrder.lift' g hg
  have : WellFoundedLT E :=
    ⟨(InvImage.wf g (wellFounded_lt (α := Ordinal.{0} ×ₗ ℕ))).apply⟩
  refine ⟨inferInstance, inferInstance, fun x ↦ ?_⟩
  let I := (c x + 1).ToType
  have hex (y : Iio x) : ∃ z : I, Ordinal.typein (α := I) (· < ·) z = c y.val := by
    apply Ordinal.typein_surj
    rw [show Ordinal.type (α := I) (· < ·) = c x + 1 from Ordinal.type_toType _]
    refine lt_of_le_of_lt ?_ (lt_add_of_pos_right _ zero_lt_one)
    rcases Prod.Lex.lt_iff.mp (show g y.val < g x from y.property) with h | ⟨h, _⟩
    · exact le_of_lt h
    exact le_of_eq h
  choose a ha using hex
  have he : #(Iio x) ≤ #(I × ℕ) := by
    refine mk_le_of_injective (f := fun y : Iio x ↦ (a y, m y.val)) ?_
    intro y z hy
    apply Subtype.ext
    apply hg
    have hv : c y.val = c z.val := by
      rw [← ha, ← ha, show a y = a z from congrArg Prod.fst hy]
    have hm : m y.val = m z.val := congrArg Prod.snd hy
    exact congrArg toLex (Prod.ext hv hm)
  have hr : (c x).card < #(F (m x)) := Cardinal.lt_ord.mp (Ordinal.typein_lt_self _)
  have hw : ℵ₀ < width m x := aleph0_lt_continuum.trans_le (le_max_left _ _)
  apply he.trans_lt
  rw [mk_prod, lift_id, lift_id, mk_nat, show #I = (c x + 1).card from mk_toType _,
    Ordinal.card_add_one]
  exact Cardinal.mul_lt_of_lt hw.le
    (Cardinal.add_lt_of_lt hw.le (hr.trans_le (le_max_right _ _))
      (one_le_aleph0.trans_lt hw)) hw

theorem prior_width [LinearOrder E] {m : E → ℕ}
    (h : ∀ e : E, #(Iio e) < width m e) {C : E → Set G}
    (hc : ∀ e, (C e).Countable) (e : E) (f : ∀ i, i < e → G) :
    #(prior C e f) < width m e := by
  have hω : ℵ₀ < width m e := aleph0_lt_continuum.trans_le (le_max_left _ _)
  refine (mk_closure _).trans_lt (max_lt ((mk_union_le _ _).trans_lt
    (Cardinal.add_lt_of_lt hω.le ?_ (mk_range_le.trans_lt (h e)))) hω)
  have hle : #(Iic e) < width m e := by
    rw [← insert_Iio]
    exact mk_insert_le.trans_lt (Cardinal.add_lt_of_lt hω.le (h e) (one_le_aleph0.trans_lt hω))
  exact (mk_iUnion_le _).trans_lt (Cardinal.mul_lt_of_lt hω.le hle
    ((ciSup_le' fun i : Iic e ↦ le_aleph0_iff_set_countable.mpr (hc i.val)).trans_lt hω))

theorem assign [LinearOrder E] [WellFoundedLT E]
    {m : E → ℕ} (h : ∀ e : E, #(Iio e) < width m e)
    (s : E → ℕ → G) (hk : ∀ i n, m i • s i n = 0)
    (hsup : ∀ i, Supply G (width m i) (m i)) :
    ∃ A : System E G, A.s = s ∧ A.m = m := by
  let C i := range (s i)
  let P (i : E) (f : ∀ j, j < i → G) (x : G) :=
    x ∉ prior C i f ∧ m i • x = 0 ∧ ∀ q : ℤ, q • x ∈ prior C i f → (m i : ℤ) ∣ q
  obtain ⟨e, he⟩ := recursive_choice P fun i f _ ↦
    hsup i _ (prior_width h (fun _ ↦ countable_range _) i f)
  exact ⟨{
    m := m
    s := s
    e := e
    H := fun i ↦ prior C i (fun j _ ↦ e j)
    mem := fun i n ↦ prior_mem (mem_range_self n)
    monotone := fun _ _ h ↦ prior_mono C e h
    free := fun i ↦ (he i).2.2
    fresh := fun i ↦ (he i).1
    kill := fun i ↦ (he i).2.1
    kill_seq := hk }, rfl, rfl⟩

end TopologyByExample.OpenProblems.Resolved.Widths
