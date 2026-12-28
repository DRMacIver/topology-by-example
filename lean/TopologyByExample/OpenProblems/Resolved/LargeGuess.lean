/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.SetTheory.Cardinal.Continuum
public import Mathlib.SetTheory.Cardinal.Arithmetic
public import Mathlib.SetTheory.Cardinal.Aleph

/-!
# Guessing on ladders

Let Λ be a set of size λ with λ^ω = λ and 2^λ = λ⁺, and let Ω be a well-ordered set of the order
type of the cardinal λ⁺. We attach to the elements α of Ω of countable cofinality a strictly
increasing cofinal sequence and a function Gₐ on Ω with values in a given set E of size at most λ⁺,
such that every function W on Ω agrees with Gₐ below α for some such α which is, moreover, closed
under a given function. This is a theorem of Gregory: there are at most λ candidates for the
restriction of W below α, namely the unions along the sequence of functions which are listed before
α, and by an argument of Kunen one of the candidates suffices.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Cardinal

namespace TopologyByExample.OpenProblems.Resolved.LargeIndecomposable

/-- Recursive choice along a well-founded relation. -/
theorem exists_rec {ι α : Type} {r : ι → ι → Prop} (hr : WellFounded r)
    (R : ∀ i, (∀ j, r j i → α) → α → Prop) (h : ∀ i f, ∃ y, R i f y) :
    ∃ g : ι → α, ∀ i, R i (fun j _ => g j) (g i) := by
  choose y hy using h
  refine ⟨hr.fix fun i f => y i f, fun i => ?_⟩
  rw [WellFounded.fix_eq]
  exact hy i _

/-- The order Ω is long with respect to the size of Λ: functions from Λ to Ω are bounded, and
initial segments are images of Λ. The cardinal arithmetic is that of 2^λ = λ⁺ and λ^ω = λ. -/
structure LongOrder (Ω Λ : Type) [LinearOrder Ω] : Prop where
  nontrivial : Nontrivial Ω
  bounded : ∀ u : Λ → Ω, ∃ b, ∀ i, u i < b
  small : ∀ a : Ω, ∃ u : Λ → Ω, Iic a ⊆ range u
  power : #(Λ → Ω) ≤ #Ω
  countable_power : #(ℕ → Λ) ≤ #Λ
  continuum_le : 𝔠 ≤ #Λ

variable {Ω Λ : Type} [LinearOrder Ω]

namespace LongOrder

theorem aleph0_le (hΩ : LongOrder Ω Λ) : ℵ₀ ≤ #Λ := aleph0_le_continuum.trans hΩ.continuum_le

theorem nonempty (hΩ : LongOrder Ω Λ) : Nonempty Λ :=
  mk_ne_zero_iff.mp (aleph0_pos.trans_le hΩ.aleph0_le).ne'

theorem aleph0_le_mk (hΩ : LongOrder Ω Λ) : ℵ₀ ≤ #Ω := by
  have := hΩ.nontrivial
  refine hΩ.aleph0_le.trans ((cantor _).le.trans (le_trans ?_ hΩ.power))
  rw [← power_def]
  exact power_le_power_right (two_le_iff_one_lt.mpr (one_lt_iff_nontrivial.mpr this))

theorem exists_bound (hΩ : LongOrder Ω Λ) {I : Type} (hI : #I ≤ #Λ) (u : I → Ω) (a : Ω) :
    ∃ b, a < b ∧ ∀ i, u i < b := by
  classical
  obtain ⟨f⟩ : Nonempty (I ↪ Λ) := hI
  have := hΩ.nonempty
  obtain ⟨b, hb⟩ := hΩ.bounded fun j => if h : ∃ i, f i = j then u h.choose else a
  obtain ⟨b', hb'⟩ := hΩ.bounded fun _ => max a b
  refine ⟨b', (le_max_left _ _).trans_lt (hb' (Classical.arbitrary Λ)), fun i => ?_⟩
  have h1 := hb (f i)
  have h2 : ∃ i', f i' = f i := ⟨i, rfl⟩
  rw [dite_eq_left h2, f.injective h2.choose_spec] at h1
  exact h1.trans ((le_max_right _ _).trans_lt (hb' (Classical.arbitrary Λ)))

theorem lift_omega_one_le (hΩ : LongOrder Ω Λ) : (ℵ₁ : Cardinal.{0}) ≤ #Λ :=
  aleph_one_le_continuum.trans hΩ.continuum_le

theorem mk_Iic_le (hΩ : LongOrder Ω Λ) (a : Ω) : #(Iic a) ≤ #Λ := by
  obtain ⟨u, hu⟩ := hΩ.small a
  exact (mk_le_mk_of_subset hu).trans mk_range_le

end LongOrder

/-- A strictly increasing cofinal sequence in the set of elements below α. -/
structure Ladder (α : Ω) (η : ℕ → Ω) : Prop where
  strictMono : StrictMono η
  lt : ∀ n, η n < α
  cofinal : ∀ ξ < α, ∃ n, ξ < η n

variable [WellFoundedLT Ω]

theorem exists_lub {I : Type} {u : I → Ω} (hu : ∃ b, ∀ i, u i < b) :
    ∃ α, (∀ i, u i < α) ∧ ∀ ξ < α, ∃ i, ξ ≤ u i := by
  obtain ⟨α, h1, h2⟩ := exists_minimal_of_wellFoundedLT (fun b => ∀ i, u i < b) hu
  refine ⟨α, h1, fun ξ hξ => ?_⟩
  by_contra! h
  exact not_le.mpr hξ (h2 h hξ.le)

/-- Elements of countable cofinality closed under a function. -/
theorem LongOrder.exists_ladder (hΩ : LongOrder Ω Λ) (h : Ω → Ω) (a : Ω) :
    ∃ α, a < α ∧ (∀ ξ < α, h ξ < α) ∧ ∃ η, Ladder α η := by
  have h1 (x : Ω) : ∃ b, x < b ∧ ∀ ξ ≤ x, h ξ < b := by
    obtain ⟨b, hb, hb'⟩ := hΩ.exists_bound (hΩ.mk_Iic_le x) (fun ξ : Iic x => h ξ) x
    exact ⟨b, hb, fun ξ hξ => hb' ⟨ξ, hξ⟩⟩
  choose s hs hs' using h1
  let x : ℕ → Ω := fun n => s^[n + 1] a
  have hx (n : ℕ) : x (n + 1) = s (x n) := Function.iterate_succ_apply' _ _ _
  have hxm : StrictMono x := strictMono_nat_of_lt_succ fun n => (hs (x n)).trans_eq (hx n).symm
  obtain ⟨b, -, hb⟩ := hΩ.exists_bound (I := ℕ) (by simpa using hΩ.aleph0_le) x a
  obtain ⟨α, h2, h3⟩ := exists_lub ⟨b, hb⟩
  refine ⟨α, (hs a).trans (h2 0), fun ξ hξ => ?_, x, hxm, h2, fun ξ hξ => ?_⟩
  · obtain ⟨n, hn⟩ := h3 ξ hξ
    exact (hs' (x n) ξ hn).trans_eq (hx n).symm |>.trans (h2 (n + 1))
  · obtain ⟨n, hn⟩ := h3 ξ hξ
    exact ⟨n + 1, hn.trans_lt (hxm n.lt_succ_self)⟩

/-- Elements of uncountable cofinality closed under a function. -/
theorem LongOrder.exists_no_ladder (hΩ : LongOrder Ω Λ) (h : Ω → Ω) (a : Ω) :
    ∃ α, a < α ∧ (∀ ξ < α, h ξ < α) ∧ ∀ η, ¬ Ladder α η := by
  let W : Type := (ℵ₁ : Cardinal.{0}).ord.ToType
  have hW : #W = ℵ₁ := mk_ord_toType _
  have hWi (i : W) : #(Iio i) ≤ ℵ₀ := by
    rw [← Order.lt_succ_iff, succ_aleph0]
    have h1 : Ordinal.typein (α := W) (· < ·) i < (ℵ₁ : Cardinal.{0}).ord :=
      Ordinal.typein_lt_self i
    rwa [lt_ord, Ordinal.card_typein] at h1
  have h1 (x : Ω) : ∃ b, x < b ∧ ∀ ξ ≤ x, h ξ < b := by
    obtain ⟨b, hb, hb'⟩ := hΩ.exists_bound (hΩ.mk_Iic_le x) (fun ξ : Iic x => h ξ) x
    exact ⟨b, hb, fun ξ hξ => hb' ⟨ξ, hξ⟩⟩
  choose s hs hs' using h1
  obtain ⟨x, hx⟩ := exists_rec (wellFounded_lt (α := W))
    (fun i f y => a < y ∧ ∀ j hj, s (f j hj) < y) fun i f => by
      obtain ⟨b, hb, hb'⟩ := hΩ.exists_bound ((hWi i).trans hΩ.aleph0_le)
        (fun j : Iio i => s (f j j.property)) a
      exact ⟨b, hb, fun j hj => hb' ⟨j, hj⟩⟩
  have hWn : Nonempty W := mk_ne_zero_iff.mp (by rw [hW]; exact (aleph_pos 1).ne')
  have : NoMaxOrder W := Cardinal.noMaxOrder (aleph0_le_aleph 1)
  obtain ⟨b, -, hb⟩ := hΩ.exists_bound (hW.trans_le hΩ.lift_omega_one_le) x a
  obtain ⟨α, h2, h3⟩ := exists_lub ⟨b, hb⟩
  refine ⟨α, (hx (Classical.arbitrary W)).1.trans (h2 _), fun ξ hξ => ?_, fun η hη => ?_⟩
  · obtain ⟨i, hi⟩ := h3 ξ hξ
    obtain ⟨j, hj⟩ := exists_gt i
    exact ((hs' (x i) ξ hi).trans ((hx j).2 i hj)).trans (h2 j)
  · choose i hi using fun n => h3 (η n) (hη.lt n)
    have hbd : ∃ j : W, ∀ n, i n < j := by
      by_contra! H
      have h4 : (univ : Set W) ⊆ ⋃ n, Iic (i n) := fun j _ => mem_iUnion.mpr (H j)
      have h5 : (univ : Set W).Countable := by
        refine (countable_iUnion fun n => ?_).mono h4
        rw [← insert_Iio]
        exact ((le_aleph0_iff_set_countable).mp (hWi _)).insert _
      rw [← le_aleph0_iff_set_countable, mk_univ, hW] at h5
      exact absurd h5 (not_le.mpr (by simp))
    obtain ⟨j, hj⟩ := hbd
    obtain ⟨n, hn⟩ := hη.cofinal (x j) (h2 j)
    exact lt_irrefl _ (hn.trans_le ((hi n).trans ((hs _).trans ((hx j).2 _ (hj n))).le))

omit [WellFoundedLT Ω] in
/-- A list of functions which contains every function up to its values above a given element. -/
theorem LongOrder.exists_list (hΩ : LongOrder Ω Λ) {E : Type} [Nonempty E] (hE : #E ≤ #Ω) :
    ∃ e : Ω → Ω → E, ∀ (W : Ω → E) (β : Ω), ∃ γ, ∀ ξ ≤ β, e γ ξ = W ξ := by
  classical
  choose u hu using hΩ.small
  have := hΩ.nonempty
  have := hΩ.nontrivial
  let dec (c : Ω × (Λ → E)) (ξ : Ω) : E :=
    if h : ∃ i, u c.1 i = ξ then c.2 h.choose else Classical.arbitrary E
  have hcard : #(Ω × (Λ → E)) ≤ #Ω := by
    obtain ⟨f⟩ : Nonempty (E ↪ Ω) := hE
    have h1 : #(Λ → E) ≤ #Ω := (mk_le_of_injective f.injective.comp_left).trans hΩ.power
    rw [mk_prod, lift_id, lift_id]
    exact (mul_le_mul_right h1 _).trans (mul_eq_self hΩ.aleph0_le_mk).le
  obtain ⟨c⟩ : Nonempty (Ω × (Λ → E) ↪ Ω) := hcard
  refine ⟨fun γ => dec (Function.invFun c γ), fun W β =>
    ⟨c (β, fun i => W (u β i)), fun ξ hξ => ?_⟩⟩
  have h1 : ∃ i, u β i = ξ := hu β hξ
  simp only [Function.leftInverse_invFun c.injective _, dec, dite_eq_left h1]
  exact congrArg W h1.choose_spec

/-- Guessing on ladders. -/
theorem LongOrder.exists_guess (hΩ : LongOrder Ω Λ) {E : Type} [Nonempty E] (hE : #E ≤ #Ω) :
    ∃ (η : Ω → ℕ → Ω) (G : Ω → Ω → E), ∀ (W : Ω → E) (h : Ω → Ω) (a : Ω), ∃ α, a < α ∧
      (∀ ξ < α, h ξ < α) ∧ Ladder α (η α) ∧ ∀ ξ < α, G α ξ = W ξ := by
  classical
  have := hΩ.nonempty
  let η : Ω → ℕ → Ω := fun α => if h : ∃ η, Ladder α η then h.choose else fun _ => α
  have hη (α : Ω) (h : ∃ η, Ladder α η) : Ladder α (η α) := by
    simp only [η, dite_eq_left h]
    exact h.choose_spec
  have hE' : #(Λ → E) ≤ #Ω := by
    obtain ⟨f⟩ : Nonempty (E ↪ Ω) := hE
    exact (mk_le_of_injective f.injective.comp_left).trans hΩ.power
  obtain ⟨e, he⟩ := hΩ.exists_list hE'
  have hσ (α : Ω) : ∃ σ : Λ → ℕ → Iic α, Function.Surjective σ := by
    obtain ⟨f⟩ : Nonempty (Iic α ↪ Λ) := hΩ.mk_Iic_le α
    obtain ⟨g⟩ : Nonempty ((ℕ → Iic α) ↪ Λ) :=
      (mk_le_of_injective f.injective.comp_left).trans hΩ.countable_power
    exact ⟨Function.invFun g, Function.invFun_surjective g.injective⟩
  choose σ hσ using hσ
  let S : Λ → Ω → Ω → Λ → E := fun i α ξ =>
    if h : ∃ n, ξ < η α n then e (σ α i (Nat.find h)) ξ else fun _ => Classical.arbitrary E
  by_contra! H
  have H' (i : Λ) := H η fun α ξ => S i α ξ i
  choose W h a hW using H'
  choose c hc using he fun ξ i => W i ξ
  have hb (ξ : Ω) : ∃ b, c ξ < b ∧ ∀ i, h i ξ < b := hΩ.exists_bound le_rfl (fun i => h i ξ) (c ξ)
  choose h' hh' hh'' using hb
  obtain ⟨a', ha'⟩ := hΩ.bounded a
  obtain ⟨α, h1, h2, h3⟩ := hΩ.exists_ladder h' a'
  have hL := hη α h3
  obtain ⟨i, hi⟩ := hσ α fun n => ⟨c (η α n), ((hh' _).trans (h2 _ (hL.lt n))).le⟩
  obtain ⟨ξ, hξ, hξ'⟩ := hW i α ((ha' i).trans h1) (fun ξ hξ => (hh'' ξ i).trans (h2 ξ hξ)) hL
  refine hξ' ?_
  have h4 := hL.cofinal ξ hξ
  have h5 : S i α ξ = fun i => W i ξ := by
    simp only [S, dite_eq_left h4, hi]
    exact hc (η α (Nat.find h4)) ξ (Nat.find_spec h4).le
  exact congrFun h5 i

/-- The initial ordinal of a successor cardinal is long. -/
theorem exists_longOrder {c : Cardinal.{0}} (h1 : c ^ (ℵ₀ : Cardinal.{0}) = c)
    (h2 : 2 ^ c = Order.succ c) (h3 : 𝔠 ≤ c) :
    LongOrder (Order.succ c).ord.ToType c.out := by
  have hc : ℵ₀ ≤ c := aleph0_le_continuum.trans h3
  have hmk : #(Order.succ c).ord.ToType = Order.succ c := mk_ord_toType _
  have hinf : ℵ₀ < #(Order.succ c).ord.ToType := by
    rw [hmk]
    exact hc.trans_lt (Order.lt_succ c)
  have hne : Nontrivial (Order.succ c).ord.ToType :=
    one_lt_iff_nontrivial.mp (one_lt_aleph0.trans hinf)
  have hIic (a : (Order.succ c).ord.ToType) : #(Iic a) ≤ c := by
    have h4 : Ordinal.typein (α := (Order.succ c).ord.ToType) (· < ·) a < (Order.succ c).ord :=
      Ordinal.typein_lt_self a
    rw [lt_ord, Ordinal.card_typein, Order.lt_succ_iff] at h4
    rw [← insert_Iio]
    refine (mk_insert_le).trans ((add_le_add_left (show #(Iio a) ≤ c from h4) 1).trans ?_)
    exact (add_one_eq hc).le
  have hout : #c.out = c := mk_out c
  refine ⟨hne, fun u => ?_, fun a => ?_, ?_, ?_, h3.trans_eq hout.symm⟩
  · by_contra! H
    have h4 : (univ : Set (Order.succ c).ord.ToType) ⊆ ⋃ i, Iic (u i) := fun b _ =>
      mem_iUnion.mpr (H b)
    have h5 := (mk_le_mk_of_subset h4).trans (mk_iUnion_le_sum_mk.trans
      (sum_le_sum _ _ fun i => hIic (u i)))
    rw [mk_univ, hmk, sum_const, lift_id, lift_id, hout, mul_eq_self hc] at h5
    exact absurd h5 (not_le.mpr (Order.lt_succ c))
  · obtain ⟨f⟩ : Nonempty (Iic a ↪ c.out) := (hIic a).trans_eq hout.symm
    have : Nonempty (Iic a) := nonempty_Iic.to_subtype
    refine ⟨fun i => (Function.invFun f i).val, fun b hb => ?_⟩
    exact ⟨f ⟨b, hb⟩, congrArg Subtype.val (Function.leftInverse_invFun f.injective ⟨b, hb⟩)⟩
  · rw [← power_def, hmk, hout, ← h2, ← power_mul, mul_eq_self hc]
  · rw [← power_def, hout, mk_nat, h1]

end TopologyByExample.OpenProblems.Resolved.LargeIndecomposable
