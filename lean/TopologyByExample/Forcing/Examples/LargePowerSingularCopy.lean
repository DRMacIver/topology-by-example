/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Examples.LargePowerSingularAligned
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Copying prescribed bits between aligned tuples

Keep all prescribed ones and copy each one at a level below δ to the
corresponding vertex in the opposite tuple. At level δ give value one to
the right tuple alone. The alignment conditions ensure that no prescribed
zero becomes one, that the corresponding vertices agree below δ, and that
distinct corresponding vertices split at δ.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Singular

variable {n x y p q s δ : ZFSet.{u}}

/-- A prescribed one on the right gives a one on the left. -/
def CopyBit (n x y s δ z : ZFSet.{u}) : Prop :=
  ∃ i ∈ n, ∃ γ ∈ δ, z = ZFSet.pair (apply x i) γ ∧
    ZFSet.pair (ZFSet.pair (apply y i) γ) (zfNat 1) ∈ s

/-- The new assignment of ones, with special treatment at δ. -/
def MarkBit (n x y s δ z : ZFSet.{u}) : Prop :=
  ZFSet.pair z (zfNat 1) ∈ s ∨ z ∈ ZFSet.prod (ran y) {δ} ∨
    CopyBit n x y s δ z ∨ CopyBit n y x s δ z

theorem definable_copyBit {M : Set ZFSet.{u}} [TransitiveModel M] {A : ZFSet.{u}}
    (hn : n ∈ M) (hx : x ∈ M) (hy : y ∈ M) (hs : s ∈ M) (hd : δ ∈ M)
    (fx : ZFSet.IsFunc n A x) (fy : ZFSet.IsFunc n A y) : Definable1 M (CopyBit n x y s δ) := by
  have ht := TransitiveModel.trans (M := M)
  have he := TransitiveModel.nonempty (M := M)
  have hw := ht TransitiveModel.omega_mem (zfNat_mem_omega 1)
  have heq : DefinablePred M (fun ρ ↦ ∃ i ∈ n, ∃ γ ∈ δ, ∃ a ∈ M, ∃ b ∈ M, ∃ t ∈ M,
      ZFSet.pair i a ∈ x ∧ ZFSet.pair i b ∈ y ∧ ρ 0 = ZFSet.pair a γ ∧
      t = ZFSet.pair b γ ∧ ZFSet.pair t (zfNat 1) ∈ s) :=
    DefinablePred.bex_const ht hn (DefinablePred.bex_const ht hd
      (DefinablePred.ex (DefinablePred.ex (DefinablePred.ex
        ((Delta0Pred.pair_mem_const ht he hx 4 2).toDefinable.and
          ((Delta0Pred.pair_mem_const ht he hy 4 1).toDefinable.and
            ((Delta0Pred.isPair ht he 2 3 5).toDefinable.and
              ((Delta0Pred.isPair ht he 1 3 0).toDefinable.and
                ((Delta0Pred.pair_mem_const ht he hs 1 0).spec hw).toDefinable))))))))
  refine heq.of_iff fun ρ _ ↦ ?_
  constructor
  · rintro ⟨i, hi, γ, hγ, a, _, b, _, t, _, ha, hb, h, rfl, hm⟩
    refine ⟨i, hi, γ, hγ, ?_⟩
    rw [apply_eq_of_mem (isFunction_of_isFunc fx) ha, apply_eq_of_mem (isFunction_of_isFunc fy) hb]
    exact ⟨h, hm⟩
  · rintro ⟨i, hi, γ, hγ, h, hm⟩
    have hix : i ∈ dom x := (dom_eq_of_isFunc fx).symm ▸ hi
    have hiy : i ∈ dom y := (dom_eq_of_isFunc fy).symm ▸ hi
    have hxm := apply_mem hx (ht hn hi)
    have hym := apply_mem hy (ht hn hi)
    exact ⟨i, hi, γ, hγ, _, hxm, _, hym, _, TransitiveModel.pair_mem hym (ht hd hγ),
      pair_apply_mem (isFunction_of_isFunc fx) hix, pair_apply_mem (isFunction_of_isFunc fy) hiy,
      h, rfl, hm⟩

theorem definable_markBit {M : Set ZFSet.{u}} [TransitiveModel M] {A : ZFSet.{u}}
    (hn : n ∈ M) (hx : x ∈ M) (hy : y ∈ M) (hs : s ∈ M) (hd : δ ∈ M)
    (fx : ZFSet.IsFunc n A x) (fy : ZFSet.IsFunc n A y) : Definable1 M (MarkBit n x y s δ) := by
  have ht := TransitiveModel.trans (M := M)
  have he := TransitiveModel.nonempty (M := M)
  have hw := ht TransitiveModel.omega_mem (zfNat_mem_omega 1)
  have hp := TransitiveModel.prod_mem (ran_mem hy) (TransitiveModel.singleton_mem hd)
  exact ((Delta0Pred.pair_mem_const ht he hs 1 0).spec hw).toDefinable.or
    ((Delta0Pred.mem_const hp 0).toDefinable.or
      ((definable_copyBit hn hx hy hs hd fx fy).or (definable_copyBit hn hy hx hs hd fy fx)))

/-- The prescribed values at corresponding slots are consistent. -/
def AgreesOnSlots (n x y s : ZFSet.{u}) : Prop :=
  ∀ i ∈ n, ∀ γ b c, ZFSet.pair (ZFSet.pair (apply x i) γ) b ∈ s →
    ZFSet.pair (ZFSet.pair (apply y i) γ) c ∈ s → b = c

theorem Aligned.agreesOnSlots (h : Aligned n x y p q) (hf : IsFunction (p ∪ q)) :
    AgreesOnSlots n x y (p ∪ q) := by
  intro i hi γ b c hb hc
  by_cases he : apply x i = apply y i
  · rw [he] at hb
    exact hf.2 _ _ _ hb hc
  have hx : ZFSet.pair (ZFSet.pair (apply x i) γ) b ∈ p := by
    rcases ZFSet.mem_union.mp hb with hb | hb
    · exact hb
    exact (h.left i hi he (ZFSet.mem_union.mpr (Or.inr
      (mem_dom.mpr ⟨γ, mem_dom.mpr ⟨b, hb⟩⟩)))).elim
  have hy : ZFSet.pair (ZFSet.pair (apply y i) γ) c ∈ q := by
    rcases ZFSet.mem_union.mp hc with hc | hc
    · exact (h.right i hi he (ZFSet.mem_union.mpr (Or.inr
        (mem_dom.mpr ⟨γ, mem_dom.mpr ⟨c, hc⟩⟩)))).elim
    exact hc
  exact h.bits _ hi _ _ _ hx hy

theorem markBit_preserves (hf : IsFunction s) (ha : AgreesOnSlots n x y s)
    (hd : δ ∉ ran (dom s)) {z b : ZFSet.{u}} (hb : ZFSet.pair z b ∈ s) :
    b = zfNat 1 ↔ MarkBit n x y s δ z := by
  constructor
  · exact fun he ↦ Or.inl (he ▸ hb)
  rintro (h | h | h | h)
  · exact hf.2 _ _ _ hb h
  · obtain ⟨a, _, γ, hγ, rfl⟩ := ZFSet.mem_prod.mp h
    obtain rfl := ZFSet.mem_singleton.mp hγ
    exact (hd (mem_ran.mpr ⟨a, mem_dom.mpr ⟨b, hb⟩⟩)).elim
  · obtain ⟨i, hi, γ, _, rfl, h⟩ := h
    exact ha i hi γ _ _ hb h
  · obtain ⟨i, hi, γ, _, rfl, h⟩ := h
    exact (ha i hi γ _ _ h hb).symm

theorem tuple_mem_ran {A i : ZFSet.{u}} (fx : ZFSet.IsFunc n A x) (hi : i ∈ n) :
    apply x i ∈ ran x :=
  mem_ran.mpr ⟨i, pair_apply_mem (isFunction_of_isFunc fx) ((dom_eq_of_isFunc fx).symm ▸ hi)⟩

theorem Aligned.markBit_below {A i γ : ZFSet.{u}} (h : Aligned n x y p q)
    (fx : ZFSet.IsFunc n A x) (fy : ZFSet.IsFunc n A y)
    (hi : i ∈ n) (hne : apply x i ≠ apply y i) (hγ : γ ∈ δ) :
    MarkBit n x y s δ (ZFSet.pair (apply x i) γ) ↔
      MarkBit n x y s δ (ZFSet.pair (apply y i) γ) := by
  have hx := h.left i hi hne
  have hy := h.right i hi hne
  have hne' : γ ≠ δ := fun he ↦ ZFSet.mem_irrefl δ (he ▸ hγ)
  constructor
  · rintro (h | h | ha | hb)
    · exact Or.inr (Or.inr (Or.inr ⟨i, hi, γ, hγ, rfl, h⟩))
    · exact (hne' (ZFSet.mem_singleton.mp (ZFSet.pair_mem_prod.mp h).2)).elim
    · obtain ⟨j, hj, k, _, he, hb⟩ := ha
      obtain ⟨he', rfl⟩ := ZFSet.pair_inj.mp he
      rw [(h.pattern i hi j hj).mp he']
      exact Or.inl hb
    · obtain ⟨j, hj, k, _, he, _⟩ := hb
      exact (hx (ZFSet.mem_union.mpr (Or.inl
        ((ZFSet.pair_inj.mp he).1.symm ▸ tuple_mem_ran fy hj)))).elim
  · rintro (h | h | ha | hb)
    · exact Or.inr (Or.inr (Or.inl ⟨i, hi, γ, hγ, rfl, h⟩))
    · exact (hne' (ZFSet.mem_singleton.mp (ZFSet.pair_mem_prod.mp h).2)).elim
    · obtain ⟨j, hj, k, _, he, _⟩ := ha
      exact (hy (ZFSet.mem_union.mpr (Or.inl
        ((ZFSet.pair_inj.mp he).1.symm ▸ tuple_mem_ran fx hj)))).elim
    · obtain ⟨j, hj, k, _, he, ha⟩ := hb
      obtain ⟨he', rfl⟩ := ZFSet.pair_inj.mp he
      rw [(h.pattern i hi j hj).mpr he']
      exact Or.inl ha

theorem Aligned.markBit_split {A i : ZFSet.{u}} (h : Aligned n x y p q)
    (fy : ZFSet.IsFunc n A y) (hi : i ∈ n) (hne : apply x i ≠ apply y i)
    (hd : δ ∉ ran (dom s)) :
    ¬ (MarkBit n x y s δ (ZFSet.pair (apply x i) δ) ↔
      MarkBit n x y s δ (ZFSet.pair (apply y i) δ)) := by
  intro he
  have hr : MarkBit n x y s δ (ZFSet.pair (apply y i) δ) :=
    Or.inr (Or.inl (ZFSet.pair_mem_prod.mpr ⟨tuple_mem_ran fy hi, ZFSet.mem_singleton.mpr rfl⟩))
  rcases he.mpr hr with h₁ | h₂ | h₃ | h₄
  · exact hd (mem_ran.mpr ⟨_, mem_dom.mpr ⟨_, h₁⟩⟩)
  · exact h.left i hi hne (ZFSet.mem_union.mpr (Or.inl (ZFSet.pair_mem_prod.mp h₂).1))
  · obtain ⟨_, _, k, hk, he, _⟩ := h₃
    exact ZFSet.mem_irrefl δ ((ZFSet.pair_inj.mp he).2.symm ▸ hk)
  · obtain ⟨_, _, k, hk, he, _⟩ := h₄
    exact ZFSet.mem_irrefl δ ((ZFSet.pair_inj.mp he).2.symm ▸ hk)

assert_standard_axioms Aligned.markBit_below

end TopologyByExample.Forcing.Singular
