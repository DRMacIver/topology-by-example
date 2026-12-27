/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Bridge.Basic
public import TopologyByExample.Forcing.Cardinals.Injection
public import TopologyByExample.Theorems.UniverseProperties.MonotoneFreeInjection
import Mathlib.Analysis.Real.Cardinality
import TopologyByExample.Forcing.InternalForms.Alephs
import TopologyByExample.Forcing.InternalForms.Codes

/-!
# Injections without uncountable monotone restrictions in a transitive model

We replace the real numbers by the sets of natural numbers with the lexicographic order. An
injection from an uncountable set of reals to the reals all of whose monotone restrictions are
countable exists if and only if there is an uncountable set of pairs of sets of natural numbers,
the graph of an injection, each of whose monotone subsets is countable. We state this for a
transitive model of ZFC and express it by a closed sentence of set theory.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

open Set

namespace TopologyByExample

/-! ### The lexicographic order -/

namespace MonotoneFree

/-- The set `x` precedes `y` lexicographically: the least number in which they differ belongs to
`y`. -/
@[expose] def Precedes (x y : Set ℕ) : Prop := ∃ n, n ∈ y ∧ n ∉ x ∧ ∀ i < n, i ∈ x ↔ i ∈ y

/-- The set `E` of pairs is an uncountable injection whose monotone subsets are countable. -/
@[expose] def IsMonotoneFree (E : Set (Set ℕ × Set ℕ)) : Prop :=
  ¬ E.Countable ∧ (∀ p ∈ E, ∀ q ∈ E, p.1 = q.1 ↔ p.2 = q.2) ∧ ∀ H ⊆ E,
    (∀ p ∈ H, ∀ q ∈ H, Precedes p.1 q.1 → Precedes p.2 q.2) ∨
      (∀ p ∈ H, ∀ q ∈ H, Precedes p.1 q.1 → Precedes q.2 p.2) → H.Countable

private theorem precedes_total {x y : Set ℕ} (h : x ≠ y) : Precedes x y ∨ Precedes y x := by
  classical
  have he : ∃ n, ¬(n ∈ x ↔ n ∈ y) := by
    by_contra! H
    exact h (Set.ext H)
  have h₁ := Nat.find_spec he
  have h₂ (i : ℕ) (hi : i < Nat.find he) : i ∈ x ↔ i ∈ y := not_not.mp (Nat.find_min he hi)
  by_cases hx : Nat.find he ∈ x
  · exact .inr ⟨_, hx, fun hy ↦ h₁ (iff_of_true hx hy), fun i hi ↦ (h₂ i hi).symm⟩
  · exact .inl ⟨_, not_not.mp fun hy ↦ h₁ (iff_of_false hx hy), hx, h₂⟩

/-- An embedding of the lexicographic order into the real numbers. -/
private noncomputable def toReal (x : Set ℕ) : ℝ :=
  Cardinal.cantorFunction (1 / 3) fun n ↦ @decide (n ∈ x) (Classical.dec _)

private theorem toReal_lt {x y : Set ℕ} (h : Precedes x y) : toReal x < toReal y := by
  obtain ⟨n, hy, hx, h⟩ := h
  refine Cardinal.increasing_cantorFunction (n := n) (by norm_num) (by norm_num)
    (fun k hk ↦ ?_) (by simpa using hx) (by simpa using hy)
  simpa using h k hk

private theorem toReal_lt_iff {x y : Set ℕ} : toReal x < toReal y ↔ Precedes x y := by
  refine ⟨fun h ↦ ?_, toReal_lt⟩
  rcases eq_or_ne x y with rfl | hne
  · exact (lt_irrefl _ h).elim
  · exact (precedes_total hne).resolve_right fun h' ↦ h.not_gt (toReal_lt h')

private theorem toReal_injective : Function.Injective toReal := fun x y h ↦ by
  by_contra hne
  rcases precedes_total hne with h' | h'
  exacts [(toReal_lt h').ne h, (toReal_lt h').ne' h]

/-- An embedding of the real numbers into the lexicographic order. -/
private noncomputable def ofReal (a : ℝ) : Set ℕ :=
  {n | ((exists_surjective_nat ℚ).choose n : ℝ) < a}

private theorem ofReal_precedes {a b : ℝ} (h : a < b) : Precedes (ofReal a) (ofReal b) := by
  obtain ⟨q, haq, hqb⟩ := exists_rat_btwn h
  obtain ⟨n, rfl⟩ := (exists_surjective_nat ℚ).choose_spec q
  have hsub : ofReal a ⊆ ofReal b := fun m hm ↦ lt_trans hm h
  have hne : ofReal a ≠ ofReal b := fun he ↦
    haq.not_gt (show n ∈ ofReal a from he ▸ (show n ∈ ofReal b from hqb))
  exact (precedes_total hne).resolve_right fun ⟨m, hm, hm', _⟩ ↦ hm' (hsub hm)

private theorem ofReal_injective : Function.Injective ofReal := fun a b h ↦ by
  by_contra hne
  rcases lt_or_gt_of_ne hne with h' | h'
  · obtain ⟨n, h₁, h₂, -⟩ := ofReal_precedes h'
    exact h₂ (h ▸ h₁)
  · obtain ⟨n, h₁, h₂, -⟩ := ofReal_precedes h'
    exact h₂ (h ▸ h₁)

private theorem ofReal_precedes_iff {a b : ℝ} : Precedes (ofReal a) (ofReal b) ↔ a < b := by
  refine ⟨fun h ↦ ?_, ofReal_precedes⟩
  by_contra! hba
  rcases hba.eq_or_lt with rfl | hba
  · obtain ⟨n, h₁, h₂, -⟩ := h
    exact h₂ h₁
  · exact lt_asymm (toReal_lt h) (toReal_lt (ofReal_precedes hba))

/-- An injection of an uncountable set of reals without uncountable monotone restrictions exists if
and only if there is one for sets of natural numbers with the lexicographic order. -/
theorem existsMonotoneFreeInjection_iff :
    ExistsMonotoneFreeInjection ↔ ∃ E, IsMonotoneFree E := by
  constructor
  · rintro ⟨X, f, hX, hf, hm⟩
    let g (x : ℝ) : Set ℕ × Set ℕ := (ofReal x, ofReal (f x))
    have hg : Function.Injective g := fun x y h ↦ ofReal_injective (Prod.ext_iff.mp h).1
    refine ⟨g '' X, fun h ↦ hX (countable_of_injective_of_countable_image hg.injOn h), ?_,
      fun H hH h ↦ ?_⟩
    · rintro _ ⟨x, hx, rfl⟩ _ ⟨y, hy, rfl⟩
      exact ofReal_injective.eq_iff.trans
        ((hf.eq_iff hx hy).symm.trans ofReal_injective.eq_iff.symm)
    · obtain ⟨K, hK, rfl⟩ := subset_image_iff.mp hH
      refine (hm K hK (h.imp (fun h x hx y hy hxy ↦ ?_) fun h x hx y hy hxy ↦ ?_)).image g
      all_goals
        rcases hxy.eq_or_lt with rfl | hxy
        · exact le_rfl
        · exact (ofReal_precedes_iff.mp (h _ (mem_image_of_mem g hx) _ (mem_image_of_mem g hy)
            (ofReal_precedes hxy))).le
  · rintro ⟨E, hE, hi, hm⟩
    classical
    let g (p : Set ℕ × Set ℕ) : ℝ := toReal p.1
    have hg : InjOn g E := fun p hp q hq h ↦
      have h := toReal_injective h
      Prod.ext h ((hi p hp q hq).mp h)
    let f (r : ℝ) : ℝ := if h : ∃ p ∈ E, g p = r then toReal h.choose.2 else 0
    have hf {p : Set ℕ × Set ℕ} (hp : p ∈ E) : f (g p) = toReal p.2 := by
      have h : ∃ q ∈ E, g q = g p := ⟨p, hp, rfl⟩
      rw [show f (g p) = toReal h.choose.2 from dite_eq_left h,
        hg h.choose_spec.1 hp h.choose_spec.2]
    refine ⟨g '' E, f, fun h ↦ hE (countable_of_injective_of_countable_image hg h), ?_,
      fun H hH h ↦ ?_⟩
    · rintro _ ⟨p, hp, rfl⟩ _ ⟨q, hq, rfl⟩ h
      rw [hf hp, hf hq] at h
      exact congrArg toReal ((hi p hp q hq).mpr (toReal_injective h))
    · obtain ⟨K, hK, rfl⟩ := subset_image_iff.mp hH
      refine (hm K hK (h.imp (fun h p hp q hq hpq ↦ ?_) fun h p hp q hq hpq ↦ ?_)).image g
      all_goals
        have hlt := toReal_lt hpq
        have hle := h (mem_image_of_mem g hp) (mem_image_of_mem g hq) hlt.le
        rw [hf (hK hp), hf (hK hq)] at hle
        refine toReal_lt_iff.mp (hle.lt_of_ne fun he ↦ hlt.ne (congrArg toReal ?_))
        have he := toReal_injective he
        first
          | exact (hi p (hK hp) q (hK hq)).mpr he
          | exact (hi p (hK hp) q (hK hq)).mpr he.symm

end MonotoneFree

/-! ### The internal form -/

namespace Forcing

open TransitiveModel

/-- The set `x` of natural numbers precedes `y` lexicographically: the least number in which they
differ belongs to `y`. -/
@[expose] def LexPrecedes (x y : ZFSet.{u}) : Prop :=
  ∃ n ∈ y, n ∉ x ∧ ∀ i ∈ n, i ∈ x ↔ i ∈ y

/-- In the model `M` there is an uncountable set `E` of pairs of sets of natural numbers, the graph
of an injection, such that each subset of `E` on which the injection preserves the lexicographic
order, or reverses it, is countable. -/
@[expose] def MonotoneFreeInjectionIn (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  ∃ E ∈ M, E ⊆ ZFSet.prod (powersetIn M ZFSet.omega) (powersetIn M ZFSet.omega) ∧
    ¬ HasInjectionIn M E ZFSet.omega ∧
    (∀ x ∈ powersetIn M ZFSet.omega, ∀ y ∈ powersetIn M ZFSet.omega,
      ∀ x' ∈ powersetIn M ZFSet.omega, ∀ y' ∈ powersetIn M ZFSet.omega,
        ZFSet.pair x y ∈ E → ZFSet.pair x' y' ∈ E → (x = x' ↔ y = y')) ∧
    ∀ H ∈ M, H ⊆ E →
      (∀ x ∈ powersetIn M ZFSet.omega, ∀ y ∈ powersetIn M ZFSet.omega,
        ∀ x' ∈ powersetIn M ZFSet.omega, ∀ y' ∈ powersetIn M ZFSet.omega,
          ZFSet.pair x y ∈ H → ZFSet.pair x' y' ∈ H → LexPrecedes x x' → LexPrecedes y y') ∨
      (∀ x ∈ powersetIn M ZFSet.omega, ∀ y ∈ powersetIn M ZFSet.omega,
        ∀ x' ∈ powersetIn M ZFSet.omega, ∀ y' ∈ powersetIn M ZFSet.omega,
          ZFSet.pair x y ∈ H → ZFSet.pair x' y' ∈ H → LexPrecedes x x' → LexPrecedes y' y) →
      HasInjectionIn M H ZFSet.omega

section Syntax

open PureDelta0

private theorem lex_def (x y : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ LexPrecedes (ρ x) (ρ y)) :=
  bex y ((mem 0 (x + 1)).not.and (ball 0 ((mem 0 (x + 2)).iff (mem 0 (y + 2)))))

private def Statement (T : Set ZFSet.{u}) (_ _ p w : ZFSet.{u}) : Prop :=
  ∃ E ∈ T, E ⊆ ZFSet.prod p p ∧ ¬ HasInjectionIn T E w ∧
    (∀ x ∈ p, ∀ y ∈ p, ∀ x' ∈ p, ∀ y' ∈ p,
      ZFSet.pair x y ∈ E → ZFSet.pair x' y' ∈ E → (x = x' ↔ y = y')) ∧
    ∀ H ∈ T, H ⊆ E →
      (∀ x ∈ p, ∀ y ∈ p, ∀ x' ∈ p, ∀ y' ∈ p,
        ZFSet.pair x y ∈ H → ZFSet.pair x' y' ∈ H → LexPrecedes x x' → LexPrecedes y y') ∨
      (∀ x ∈ p, ∀ y ∈ p, ∀ x' ∈ p, ∀ y' ∈ p,
        ZFSet.pair x y ∈ H → ZFSet.pair x' y' ∈ H → LexPrecedes x x' → LexPrecedes y' y) →
      HasInjectionIn T H w

private theorem statement_def : PureFormula (fun T : Set ZFSet.{u} ↦ fun ρ ↦
    Statement T (ρ 0) (ρ 1) (ρ 2) (ρ 3)) :=
  .ex ((subsetProd 0 3 3).toPureFormula.and ((PureFormula.hasInjectionIn 0 4).not.and
    ((ball 3 (ball 4 (ball 5 (ball 6 ((pair_mem 3 2 4).imp ((pair_mem 1 0 4).imp
      ((eq 3 1).iff (eq 2 0)))))))).toPureFormula.and (.all ((subset 0 1).toPureFormula.imp
        (.imp ((ball 4 (ball 5 (ball 6 (ball 7 ((pair_mem 3 2 4).imp ((pair_mem 1 0 4).imp
          ((lex_def 3 1).imp (lex_def 2 0)))))))).or
        (ball 4 (ball 5 (ball 6 (ball 7 ((pair_mem 3 2 4).imp ((pair_mem 1 0 4).imp
          ((lex_def 3 1).imp (lex_def 0 2))))))))).toPureFormula
          (PureFormula.hasInjectionIn 0 5)))))))

/-- A closed sentence expressing in every transitive model that there is an injection without
uncountable monotone restrictions. -/
theorem MonotoneFreeInjectionIn.exists_sentence : ∃ φ : ZFFormula, φ.IsSentence ∧
    ∀ (M : Set ZFSet.{0}) [TransitiveModel M],
      Satisfies M φ ↔ MonotoneFreeInjectionIn M := by
  obtain ⟨φ, h, hφ⟩ := PureFormula.exists_sentence_aleph2 statement_def
  exact ⟨φ, h, fun M _ ↦ hφ M⟩

end Syntax

section Universe

open UniverseCode MonotoneFree

private noncomputable abbrev R := nat.pow
private noncomputable abbrev C := R.pairs R

private theorem lex_iff {x y : Set ℕ} : LexPrecedes (R.enc x) (R.enc y) ↔ Precedes x y :=
  nat.ex_subset_iff.trans (exists_congr fun _ ↦ and_congr_right fun _ ↦
    and_congr (not_congr nat.enc_mem) (all_mem_nat.trans (forall₂_congr fun _ _ ↦
      iff_congr nat.enc_mem nat.enc_mem)))

private theorem pair_mem_iff {E : Set (Set ℕ × Set ℕ)} {x y : Set ℕ} :
    ZFSet.pair (R.enc x) (R.enc y) ∈ C.subsetCode E ↔ (x, y) ∈ E :=
  C.enc_mem (a := (x, y))

private theorem all_pairs_iff {E : Set (Set ℕ × Set ℕ)}
    {P : ZFSet.{0} → ZFSet.{0} → ZFSet.{0} → ZFSet.{0} → Prop}
    {Q : Set ℕ × Set ℕ → Set ℕ × Set ℕ → Prop}
    (h : ∀ p q, P (R.enc p.1) (R.enc p.2) (R.enc q.1) (R.enc q.2) ↔ Q p q) :
    (∀ x ∈ powersetIn (univ : Set ZFSet.{0}) ZFSet.omega,
      ∀ y ∈ powersetIn (univ : Set ZFSet.{0}) ZFSet.omega,
      ∀ x' ∈ powersetIn (univ : Set ZFSet.{0}) ZFSet.omega,
      ∀ y' ∈ powersetIn (univ : Set ZFSet.{0}) ZFSet.omega,
        ZFSet.pair x y ∈ C.subsetCode E → ZFSet.pair x' y' ∈ C.subsetCode E → P x y x' y') ↔
      ∀ p ∈ E, ∀ q ∈ E, Q p q := by
  simp only [R.all_iff, pair_mem_iff]
  exact ⟨fun H p hp q hq ↦ (h p q).mp (H _ _ _ _ hp hq),
    fun H x y x' y' hp hq ↦ (h (x, y) (x', y')).mpr (H _ hp _ hq)⟩

/-- In the universe of all sets the internal statement says that some injection from an uncountable
set of reals to the reals has only countable monotone restrictions. -/
theorem monotoneFreeInjectionIn_univ_iff :
    MonotoneFreeInjectionIn (Set.univ : Set ZFSet.{0}) ↔ ExistsMonotoneFreeInjection := by
  refine Iff.trans (C.ex_sub_iff.trans (exists_congr fun E ↦ ?_))
    existsMonotoneFreeInjection_iff.symm
  refine and_congr (not_congr C.countable_iff) (and_congr (all_pairs_iff fun p q ↦
    iff_congr R.inj.eq_iff R.inj.eq_iff) ?_)
  have hc {H : Set (Set ℕ × Set ℕ)} := or_congr
    (all_pairs_iff (E := H) (P := fun x y x' y' ↦ LexPrecedes x x' → LexPrecedes y y')
      (Q := fun p q ↦ Precedes p.1 q.1 → Precedes p.2 q.2) fun p q ↦ imp_congr lex_iff lex_iff)
    (all_pairs_iff (E := H) (P := fun x y x' y' ↦ LexPrecedes x x' → LexPrecedes y' y)
      (Q := fun p q ↦ Precedes p.1 q.1 → Precedes q.2 p.2) fun p q ↦ imp_congr lex_iff lex_iff)
  constructor
  · intro h H hH hm
    exact C.countable_iff.mp (h _ (mem_univ _) (C.subsetCode_subset_iff.mpr hH) (hc.mpr hm))
  · intro h H _ hH hm
    obtain ⟨H, rfl⟩ := (C.pow.mem_iff H).mp
      (mem_powersetIn_univ.mpr fun x hx ↦ C.subsetCode_subset E (hH hx))
    exact C.countable_iff.mpr (h H (C.subsetCode_subset_iff.mp hH) (hc.mp hm))

end Universe

end Forcing

end TopologyByExample
