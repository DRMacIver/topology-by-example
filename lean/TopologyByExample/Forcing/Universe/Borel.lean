/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Bridge.BorelIn
public import TopologyByExample.Forcing.Examples.CichonInternal
import TopologyByExample.Forcing.Examples.CardinalInjectionHelpers
import TopologyByExample.Forcing.Internal.HTheta
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.Layer011
import TopologyByExample.Forcing.Layer028
import TopologyByExample.Forcing.Proper.Laver
import all TopologyByExample.Forcing.Examples.RandomModel
import Mathlib.Data.Set.Finite.Lattice
import Mathlib.Order.Interval.Set.Infinite
import Mathlib.Order.Interval.Finset.Nat

/-!
# Counterexamples to Borel's conjecture inside a transitive model

Borel's conjecture is used in the form `BorelIn`, about nested families of functions `x` with
`x i ≤ i`. It fails when `cov(ℳ) > ℵ₁`, and it fails when `𝔟 = ℵ₁`.

Any function `a : ω → ω` has a slowly growing code. Number the finite sequences of natural
numbers, and let `x i` be the number of the longest initial segment of `a` such that it and all
shorter ones have numbers at most `i`. Codes of different functions form a nested family.

If `cov(ℳ) > ℵ₁`, then for every family of `ℵ₁` functions there is a function which agrees
infinitely often with each of them, so every family of `ℵ₁` codes satisfies the hypothesis of
`BorelIn`.

Suppose `𝔟 = ℵ₁`. There is a sequence of length `ω₁` which is unbounded on every uncountable set
of indices. Let `v` take every value infinitely often. If the code of `a` never agrees with `v`
along `f` beyond `N`, then `a` lies in a compact set which depends only on `f`, `v` and `N`: once
`v` guesses the number of an initial segment, the next segment must have a small number. So one
function eventually dominates all functions whose codes are missed by `v`, and there are only
countably many of them in the sequence. A second function predicts their codes.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.BorelIn

open TransitiveModel

/-! ### Functions on the natural numbers -/

private theorem forall_omega {P : ZFSet.{u} → Prop} :
    (∀ n ∈ ZFSet.omega, P n) ↔ ∀ n : ℕ, P (zfNat n) :=
  ⟨fun h n ↦ h _ (zfNat_mem_omega n), fun h _ hn ↦ by
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hn
    exact h k⟩

private theorem exists_omega {P : ZFSet.{u} → Prop} :
    (∃ n ∈ ZFSet.omega, P n) ↔ ∃ n : ℕ, P (zfNat n) :=
  ⟨fun ⟨_, hn, h⟩ ↦ by
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hn
    exact ⟨k, h⟩, fun ⟨n, h⟩ ↦ ⟨_, zfNat_mem_omega n, h⟩⟩

/-- The graph of a function on the natural numbers. -/
private noncomputable def code (a : ℕ → ℕ) : ZFSet.{u} :=
  funGraph ZFSet.omega (fun n ↦ zfNat (a (Function.invFun zfNat n.val)))

private theorem isFunc_code (a : ℕ → ℕ) : ZFSet.IsFunc ZFSet.omega ZFSet.omega (code.{u} a) :=
  isFunc_funGraph (fun _ ↦ zfNat_mem_omega _)

private theorem apply_code (a : ℕ → ℕ) (n : ℕ) : apply (code.{u} a) (zfNat n) = zfNat (a n) := by
  unfold code
  rw [apply_funGraph _ (zfNat_mem_omega n)]
  exact congrArg (fun i ↦ zfNat (a i)) (Function.leftInverse_invFun zfNat_injective n)

private theorem pair_code {a : ℕ → ℕ} {i n : ℕ} :
    ZFSet.pair (zfNat.{u} i) (zfNat n) ∈ code a ↔ a i = n := by
  have hf := isFunc_code.{u} a
  rw [← zfNat_injective.{u}.eq_iff, ← apply_code]
  refine ⟨apply_eq_of_mem (isFunction_of_isFunc hf), fun he ↦ ?_⟩
  rw [← he]
  exact pair_apply_mem (isFunction_of_isFunc hf) ((dom_eq_of_isFunc hf).symm ▸ zfNat_mem_omega i)

private theorem code_injective : Function.Injective code.{u} := fun a b h ↦ by
  funext n
  apply zfNat_injective.{u}
  rw [← apply_code, ← apply_code, h]

private theorem exists_code {f : ZFSet.{u}} (hf : ZFSet.IsFunc ZFSet.omega ZFSet.omega f) :
    ∃ a : ℕ → ℕ, f = code a := by
  choose a ha using fun n ↦ mem_omega_iff.mp (apply_mem_codomain hf (zfNat_mem_omega n))
  refine ⟨a, (funGraph_apply_eq hf).symm.trans (.trans ?_ (funGraph_apply_eq (isFunc_code a)))⟩
  apply congrArg (funGraph ZFSet.omega)
  funext n
  obtain ⟨k, hk⟩ := mem_omega_iff.mp n.property
  rw [hk, apply_code, ha]

variable {M : Set ZFSet.{u}} [TransitiveModel M]

private theorem code_mem_iff {a : ℕ → ℕ} : code a ∈ omegaFunsIn M ↔ code a ∈ M :=
  mem_omegaFunsIn.trans (and_iff_left (isFunc_code a))

private theorem exists_code_in {f : ZFSet.{u}} (hf : f ∈ omegaFunsIn M) :
    ∃ a : ℕ → ℕ, f = code a ∧ code.{u} a ∈ M := by
  obtain ⟨h, h'⟩ := mem_omegaFunsIn.mp hf
  obtain ⟨a, rfl⟩ := exists_code h'
  exact ⟨a, rfl, h⟩

/-- A definable total relation on the natural numbers contains a function of the model. -/
private theorem choose_fun {P : ZFSet.{u} → ZFSet.{u} → Prop} (hP : Definable2 M P)
    (h : ∀ i : ℕ, ∃ n : ℕ, P (zfNat i) (zfNat n)) :
    ∃ a : ℕ → ℕ, code.{u} a ∈ M ∧ ∀ i, P (zfNat i) (zfNat (a i)) := by
  obtain ⟨F, hF, hf, hs⟩ := exists_selector_of_definable (omega_mem (M := M)) omega_mem hP
    (forall_omega.mpr fun i ↦ exists_omega.mpr (h i))
  obtain ⟨a, rfl⟩ := exists_code hf
  exact ⟨a, hF, fun i ↦ apply_code a i ▸ hs _ (zfNat_mem_omega i)⟩

/-- An injection of a set into `ω`, as a function with values in `ℕ`. -/
private theorem exists_index {A e : ZFSet.{u}} (he : IsInjection A ZFSet.omega e) :
    ∃ r : ZFSet.{u} → ℕ, (∀ x ∈ A, ∀ n : ℕ, ZFSet.pair x (zfNat n) ∈ e ↔ r x = n) ∧
      ∀ x ∈ A, ∀ y ∈ A, r x = r y → x = y := by
  have h (x) (hx : x ∈ A) : ∃ n : ℕ, ZFSet.pair x (zfNat n) ∈ e := by
    obtain ⟨n, hn, -⟩ := he.1.2 x hx
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (he.1.1 hn)).2
    exact ⟨k, hn⟩
  classical
  let r (x : ZFSet.{u}) := if hx : x ∈ A then (h x hx).choose else 0
  have hr (x) (hx : x ∈ A) : ZFSet.pair x (zfNat (r x)) ∈ e := by
    simp only [r, hx, dite_true]
    exact (h x hx).choose_spec
  refine ⟨r, fun x hx n ↦ ⟨fun hn ↦ ?_, fun hn ↦ hn ▸ hr x hx⟩, fun x hx y hy hxy ↦ ?_⟩
  · exact zfNat_injective ((isFunction_of_isFunc he.1).2 _ _ _ (hr x hx) hn)
  · exact he.2 x hx y hy _ (zfNat_mem_omega _) (hr x hx) (hxy ▸ hr y hy)

/-- A pairing function in the model. -/
private theorem exists_pairing (M : Set ZFSet.{u}) [TransitiveModel M] :
    ∃ e ∈ M, ∃ p : ℕ → ℕ → ℕ, (∀ i j n : ℕ,
      ZFSet.pair (ZFSet.pair (zfNat i) (zfNat j)) (zfNat n) ∈ e ↔ p i j = n) ∧
      ∀ i j k l, p i j = p k l → i = k ∧ j = l := by
  obtain ⟨e, he, hi⟩ := hasInjectionIn_omega_prod_omega (M := M)
  obtain ⟨r, hr, hri⟩ := exists_index hi
  have hm (i j : ℕ) : ZFSet.pair (zfNat.{u} i) (zfNat j) ∈ ZFSet.prod ZFSet.omega ZFSet.omega :=
    ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega i, zfNat_mem_omega j⟩
  refine ⟨e, he, fun i j ↦ r (ZFSet.pair (zfNat i) (zfNat j)), fun i j n ↦ hr _ (hm i j) n,
    fun i j k l h ↦ ?_⟩
  have := ZFSet.pair_inj.mp (hri _ (hm i j) _ (hm k l) h)
  exact ⟨zfNat_injective this.1, zfNat_injective this.2⟩

/-- Some function of the model takes every value infinitely often. -/
private theorem exists_repeating (M : Set ZFSet.{u}) [TransitiveModel M] :
    ∃ v : ℕ → ℕ, code.{u} v ∈ M ∧ ∀ k N, ∃ n, N ≤ n ∧ v n = k := by
  obtain ⟨e, he, p, hp, hpi⟩ := exists_pairing M
  have hW : ZFSet.omega.{u} ∈ M := omega_mem
  let P (m k : ZFSet.{u}) := ∀ i ∈ ZFSet.omega, ∀ j ∈ ZFSet.omega,
    ∀ q ∈ ZFSet.prod ZFSet.omega ZFSet.omega, q = ZFSet.pair i j → ZFSet.pair q m ∈ e → i = k
  have hP : Definable2 M P := by
    have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∀ i ∈ ρ 2, ∀ j ∈ ρ 2, ∀ q ∈ ρ 3,
        q = ZFSet.pair i j → ZFSet.pair q (ρ 0) ∈ ρ 4 → i = ρ 1) :=
      PureDelta0.ball 2 (PureDelta0.ball 3 (PureDelta0.ball 5 ((PureDelta0.isPair 2 1 0).imp
        ((PureDelta0.pair_mem 0 3 7).imp (PureDelta0.eq 2 4)))))
    exact (h.toDefinable2 (M := M) [ZFSet.omega, ZFSet.prod ZFSet.omega ZFSet.omega, e]
      (by simp [hW, he, prod_mem hW hW])).of_iff fun _ _ ↦ Iff.rfl
  have hPn (m k : ℕ) : P (zfNat m) (zfNat k) ↔ ∀ i j, p i j = m → i = k := by
    simp only [P, forall_omega, zfNat_injective.eq_iff]
    refine forall_congr' fun i ↦ forall_congr' fun j ↦ ⟨fun h hm ↦ ?_, fun h q _ hq hm ↦ ?_⟩
    · exact h _ (ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega i, zfNat_mem_omega j⟩) rfl
        ((hp i j m).mpr hm)
    · subst hq
      exact h ((hp i j m).mp hm)
  obtain ⟨v, hv, hvs⟩ := choose_fun hP fun m ↦ by
    simp only [hPn]
    by_cases h : ∃ i j, p i j = m
    · obtain ⟨i, j, rfl⟩ := h
      exact ⟨i, fun _ _ h ↦ (hpi _ _ _ _ h).1⟩
    · exact ⟨0, fun i j hm ↦ (h ⟨i, j, hm⟩).elim⟩
  refine ⟨v, hv, fun k N ↦ ?_⟩
  have hinj : Function.Injective (p k) := fun i j h ↦ (hpi _ _ _ _ h).2
  obtain ⟨_, ⟨j, rfl⟩, hj⟩ := (Set.infinite_range_of_injective hinj).exists_gt N
  exact ⟨p k j, hj.le, ((hPn _ _).mp (hvs (p k j)) k j rfl).symm⟩

/-- A countable family of functions has an eventual bound. -/
private theorem exists_bound_of_countable {D : ZFSet.{u}} (hD : D ∈ M) (hc : IsCountableIn M D)
    (hs : D ⊆ omegaFunsIn M) :
    ∃ b : ℕ → ℕ, code.{u} b ∈ M ∧ ∀ a, code a ∈ D → ∃ N, ∀ n, N ≤ n → a n ≤ b n := by
  obtain ⟨e, he, hei⟩ := hc
  obtain ⟨r, hr, hri⟩ := exists_index hei
  let P (n k : ZFSet.{u}) := ∀ x ∈ D, ∀ m ∈ ZFSet.omega, m ⊆ n → ZFSet.pair x m ∈ e →
    ∀ l ∈ ZFSet.omega, ZFSet.pair n l ∈ x → l ⊆ k
  have hP : Definable2 M P := by
    have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∀ x ∈ ρ 2, ∀ m ∈ ρ 3, m ⊆ ρ 0 →
        ZFSet.pair x m ∈ ρ 4 → ∀ l ∈ ρ 3, ZFSet.pair (ρ 0) l ∈ x → l ⊆ ρ 1) :=
      PureDelta0.ball 2 (PureDelta0.ball 4 ((PureDelta0.subset 0 2).imp
        ((PureDelta0.pair_mem 1 0 6).imp (PureDelta0.ball 5
          ((PureDelta0.pair_mem 3 0 2).imp (PureDelta0.subset 0 4))))))
    exact (h.toDefinable2 (M := M) [D, ZFSet.omega, e]
      (by simp [omega_mem (M := M), he, hD])).of_iff fun _ _ ↦ Iff.rfl
  have hPn (n k : ℕ) : P (zfNat n) (zfNat k) ↔
      ∀ a, code a ∈ D → r (code a) ≤ n → a n ≤ k := by
    simp only [P, forall_omega, zfNat_subset_iff]
    constructor
    · exact fun h a ha hn ↦ h _ ha _ hn ((hr _ ha _).mpr rfl) _ (pair_code.mpr rfl)
    · intro h x hx m hm hxm l hl
      obtain ⟨a, rfl, -⟩ := exists_code_in (hs hx)
      rw [← pair_code.mp hl]
      exact h a hx (((hr _ hx _).mp hxm).trans_le hm)
  obtain ⟨b, hb, hbs⟩ := choose_fun hP fun n ↦ by
    simp only [hPn]
    have hf : {a : ℕ → ℕ | code a ∈ D ∧ r (code a) ≤ n}.Finite := by
      refine Set.Finite.of_finite_image ((Set.finite_Iic n).subset
        (Set.image_subset_iff.mpr fun a ha ↦ ha.2)) (f := fun a ↦ r (code a)) ?_
      exact fun a ha b hb hab ↦ code_injective (hri _ ha.1 _ hb.1 hab)
    obtain ⟨k, hk⟩ := (hf.image fun a ↦ a n).bddAbove
    exact ⟨k, fun a ha hn ↦ hk ⟨a, ⟨ha, hn⟩, rfl⟩⟩
  exact ⟨b, hb, fun a ha ↦ ⟨r (code a), fun n hn ↦ (hPn _ _).mp (hbs n) a ha hn⟩⟩

/-! ### Predictions at a slower function -/

/-- The nested families of `BorelIn`: the value at one coordinate determines the earlier ones. -/
private def Nested (X : ZFSet.{u}) : Prop :=
  ∀ x ∈ X, ∀ y ∈ X, ∀ i ∈ ZFSet.omega, ∀ j ∈ ZFSet.omega, i ⊆ j →
    apply x j = apply y j → apply x i = apply y i

/-- Every member of `X` agrees infinitely often with `g` along `f`. -/
private def Predicts (X : ZFSet.{u}) (f g : ℕ → ℕ) : Prop :=
  ∀ a : ℕ → ℕ, code a ∈ X → ∀ N, ∃ n, N ≤ n ∧ a (f n) = g n

private theorem predict_at_slower {X : ZFSet.{u}} (hX : X ∈ M) (hs : X ⊆ omegaFunsIn M)
    (hn : Nested X) {f f' g : ℕ → ℕ} (hf : code.{u} f ∈ M) (hf' : code.{u} f' ∈ M)
    (hg : code.{u} g ∈ M) :
    ∃ g' : ℕ → ℕ, code.{u} g' ∈ M ∧ ∀ a, code.{u} a ∈ X → ∀ n, f n ≤ f' n →
      a (f' n) = g n → a (f n) = g' n := by
  let P (n k : ZFSet.{u}) := ∀ x ∈ X, ∀ i ∈ ZFSet.omega, ∀ j ∈ ZFSet.omega, ∀ l ∈ ZFSet.omega,
    ZFSet.pair n i ∈ code f → ZFSet.pair n j ∈ code f' → ZFSet.pair n l ∈ code g → i ⊆ j →
      ZFSet.pair j l ∈ x → ZFSet.pair i k ∈ x
  have hP : Definable2 M P := by
    have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∀ x ∈ ρ 2, ∀ i ∈ ρ 3, ∀ j ∈ ρ 3, ∀ l ∈ ρ 3,
        ZFSet.pair (ρ 0) i ∈ ρ 4 → ZFSet.pair (ρ 0) j ∈ ρ 5 → ZFSet.pair (ρ 0) l ∈ ρ 6 →
          i ⊆ j → ZFSet.pair j l ∈ x → ZFSet.pair i (ρ 1) ∈ x) :=
      PureDelta0.ball 2 (PureDelta0.ball 4 (PureDelta0.ball 5 (PureDelta0.ball 6
        ((PureDelta0.pair_mem 4 2 8).imp ((PureDelta0.pair_mem 4 1 9).imp
          ((PureDelta0.pair_mem 4 0 10).imp ((PureDelta0.subset 2 1).imp
            ((PureDelta0.pair_mem 1 0 3).imp (PureDelta0.pair_mem 2 5 3)))))))))
    exact (h.toDefinable2 (M := M) [X, ZFSet.omega, code f, code f', code g]
      (by simp [omega_mem (M := M), hX, hf, hf', hg])).of_iff fun _ _ ↦ Iff.rfl
  have hPn (n k : ℕ) : P (zfNat n) (zfNat k) ↔
      ∀ a, code a ∈ X → f n ≤ f' n → a (f' n) = g n → a (f n) = k := by
    simp only [P, forall_omega, zfNat_subset_iff, pair_code]
    constructor
    · exact fun h a ha hle he ↦ pair_code.mp (h _ ha _ _ _ rfl rfl rfl hle (pair_code.mpr he))
    · rintro h x hx _ _ _ rfl rfl rfl hle he
      obtain ⟨a, rfl, -⟩ := exists_code_in (hs hx)
      exact pair_code.mpr (h a hx hle (pair_code.mp he))
  obtain ⟨g', hg', hs'⟩ := choose_fun hP fun n ↦ by
    simp only [hPn]
    by_cases h : ∃ a, code.{u} a ∈ X ∧ f n ≤ f' n ∧ a (f' n) = g n
    · obtain ⟨a, ha, hle, he⟩ := h
      refine ⟨a (f n), fun b hb _ he' ↦ ?_⟩
      have := hn _ hb _ ha _ (zfNat_mem_omega (f n)) _ (zfNat_mem_omega (f' n))
        (zfNat_subset_iff.mpr hle)
      simp only [apply_code, zfNat_injective.eq_iff] at this
      exact this (he'.trans he.symm)
    · exact ⟨0, fun a ha hle he ↦ (h ⟨a, ha, hle, he⟩).elim⟩
  exact ⟨g', hg', fun a ha n ↦ (hPn _ _).mp (hs' n) a ha⟩

/-! ### Slowly growing codes for initial segments

Number the finite sequences of natural numbers. The code of `a` at `i` is the number of the
longest initial segment of `a` such that this segment and all shorter ones have numbers at
most `i`. -/

section Stall

variable {E : (ℕ → ℕ) → ℕ → ℕ}

/-- The initial segments of `a` of length at most `k` have numbers at most `i`. -/
private def Adm (E : (ℕ → ℕ) → ℕ → ℕ) (a : ℕ → ℕ) (i k : ℕ) : Prop := ∀ l ≤ k, E a l ≤ i

/-- The slowly growing code of `a` is `x`. -/
private def IsStall (E : (ℕ → ℕ) → ℕ → ℕ) (a x : ℕ → ℕ) : Prop :=
  ∀ i, (∃ k, Adm E a i k ∧ (∀ l, Adm E a i l → l ≤ k) ∧ x i = E a k) ∨
    ((∀ k, ¬ Adm E a i k) ∧ x i = 0)

/-- The numbers of initial segments determine the segments. -/
private def Numbers (E : (ℕ → ℕ) → ℕ → ℕ) : Prop :=
  ∀ a b k l, E a k = E b l ↔ k = l ∧ ∀ j < k, a j = b j

private theorem Numbers.adm_le (hE : Numbers E) {a : ℕ → ℕ} {i k : ℕ} (h : Adm E a i k) :
    k ≤ i := by
  have := Finset.card_le_card_of_injOn (s := Finset.range (k + 1)) (t := Finset.range (i + 1))
    (E a) (fun l hl ↦ by
      have := h l (by simpa [Nat.lt_succ_iff] using hl)
      simpa [Nat.lt_succ_iff] using this)
    fun l _ m _ hlm ↦ ((hE _ _ _ _).mp hlm).1
  simpa using this

private theorem Numbers.exists_value (hE : Numbers E) (a : ℕ → ℕ) (i : ℕ) :
    ∃ n, (∃ k, Adm E a i k ∧ (∀ l, Adm E a i l → l ≤ k) ∧ n = E a k) ∨
      ((∀ k, ¬ Adm E a i k) ∧ n = 0) := by
  classical
  by_cases h : ∃ k, Adm E a i k
  · obtain ⟨k, hk⟩ := h
    exact ⟨_, Or.inl ⟨Nat.findGreatest (Adm E a i) i, Nat.findGreatest_spec (hE.adm_le hk) hk,
      fun l hl ↦ Nat.le_findGreatest (hE.adm_le hl) hl, rfl⟩⟩
  · push Not at h
    exact ⟨0, Or.inr ⟨h, rfl⟩⟩

private theorem IsStall.le {a x : ℕ → ℕ} (hx : IsStall E a x) (i : ℕ) : x i ≤ i := by
  rcases hx i with ⟨k, hk, -, he⟩ | ⟨-, he⟩
  · exact he ▸ hk k le_rfl
  · exact he ▸ i.zero_le

private theorem Numbers.eq_of_le (hE : Numbers E) {a b : ℕ → ℕ} {k l : ℕ}
    (h : ∀ j < k, a j = b j) (hl : l ≤ k) :
    E a l = E b l :=
  (hE _ _ _ _).mpr ⟨rfl, fun j hj ↦ h j (hj.trans_le hl)⟩

private theorem Numbers.nested (hE : Numbers E) {a b x y : ℕ → ℕ} (hx : IsStall E a x)
    (hy : IsStall E b y) {i j : ℕ} (hij : i ≤ j) (h : x j = y j) : x i = y i := by
  have mono {c k} (hc : Adm E c i k) : Adm E c j k := fun l hl ↦ (hc l hl).trans hij
  have key {a b k} (hab : ∀ m < k, a m = b m) (hm : ∀ l, Adm E a j l → l ≤ k) (l : ℕ)
      (hl : Adm E a i l) : Adm E b i l := fun m hml ↦
    hE.eq_of_le hab (hml.trans (hm l (mono hl))) ▸ hl m hml
  have first {a b k} (ha : Adm E a j k) (hb : ∀ k, ¬ Adm E b j k) : False := by
    refine hb 0 fun l hl ↦ ?_
    obtain rfl := Nat.le_zero.mp hl
    exact hE.eq_of_le (a := a) (k := 0) (fun _ h ↦ (Nat.not_lt_zero _ h).elim) le_rfl ▸
      ha 0 k.zero_le
  rcases hx j with ⟨k, hk, hkm, hxe⟩ | ⟨hn, -⟩ <;> rcases hy j with ⟨l, hl, hlm, hye⟩ | ⟨hn', -⟩
  · obtain ⟨rfl, hab⟩ := (hE _ _ _ _).mp (hxe.symm.trans (h.trans hye))
    rcases hx i with ⟨m, hm, hmm, hxi⟩ | ⟨hm, hxi⟩ <;>
      rcases hy i with ⟨n, hn, hnm, hyi⟩ | ⟨hn, hyi⟩
    · have hmn : m = n := le_antisymm (hnm m (key hab hkm m hm))
        (hmm n (key (fun m hm ↦ (hab m hm).symm) hlm n hn))
      rw [hxi, hyi, ← hmn]
      exact hE.eq_of_le hab (hkm m (mono hm))
    · exact (hn m (key hab hkm m hm)).elim
    · exact (hm n (key (fun m hm ↦ (hab m hm).symm) hlm n hn)).elim
    · rw [hxi, hyi]
  · exact (first hk hn').elim
  · exact (first hl hn).elim
  · rcases hx i with ⟨m, hm, -⟩ | ⟨-, hxi⟩
    · exact (hn m (mono hm)).elim
    rcases hy i with ⟨m, hm, -⟩ | ⟨-, hyi⟩
    · exact (hn' m (mono hm)).elim
    rw [hxi, hyi]

private theorem Numbers.injective (hE : Numbers E) {a b x : ℕ → ℕ} (hx : IsStall E a x)
    (hy : IsStall E b x) : a = b := by
  funext n
  let i := (Finset.range (n + 2)).sup (E a)
  have hi : Adm E a i (n + 1) := fun l hl ↦
    Finset.le_sup (f := E a) (Finset.mem_range.mpr (by omega))
  rcases hx i with ⟨k, -, hk, hxe⟩ | ⟨h, -⟩
  swap
  · exact (h _ hi).elim
  have hnk := hk _ hi
  rcases hy i with ⟨l, -, -, hye⟩ | ⟨h, hye⟩
  · exact ((hE _ _ _ _).mp (hxe.symm.trans hye)).2 n (by omega)
  · refine (h 0 fun l hl ↦ ?_).elim
    obtain rfl := Nat.le_zero.mp hl
    exact hE.eq_of_le (a := a) (k := 0) (fun _ h ↦ (Nat.not_lt_zero _ h).elim) le_rfl ▸
      hi 0 (Nat.zero_le _)

/-- Fix a predictor `v` which takes every value infinitely often, and an `f` above the
identity. The functions whose codes are not predicted along `f` beyond `N` have a common
bound: once `v` guesses the number of an initial segment, the next segment has a small number. -/
private theorem Numbers.compact (hE : Numbers E) {f v : ℕ → ℕ} (hf : ∀ n, n ≤ f n)
    (hv : ∀ k N, ∃ n, N ≤ n ∧ v n = k) (N k : ℕ) :
    ∃ b, ∀ a x, IsStall E a x → (∀ n, N ≤ n → x (f n) ≠ v n) → a k ≤ b := by
  let B (a : ℕ → ℕ) := ∃ x, IsStall E a x ∧ ∀ n, N ≤ n → x (f n) ≠ v n
  have hstep (k) (a) (ha : B a) : ∃ c, ∀ b, (∀ j < k, a j = b j) → B b → E b (k + 1) ≤ c := by
    obtain ⟨n, hn, hvn⟩ := hv (E a k) (N + (Finset.range (k + 1)).sup (E a))
    refine ⟨f n, fun b hab ⟨x, hx, hb⟩ ↦ ?_⟩
    have hk : Adm E b (f n) k := fun l hl ↦ by
      rw [← hE.eq_of_le hab hl]
      have := Finset.le_sup (f := E a) (Finset.mem_range.mpr (Nat.lt_succ_of_le hl))
      exact this.trans (((Nat.le_add_left _ _).trans hn).trans (hf n))
    rcases hx (f n) with ⟨m, hm, hmm, hxe⟩ | ⟨h, -⟩
    · refine hm (k + 1) (lt_of_le_of_ne (hmm k hk) ?_)
      rintro rfl
      exact hb n ((Nat.le_add_right _ _).trans hn)
        (hxe.trans ((hE.eq_of_le hab le_rfl).symm.trans hvn.symm))
    · exact (h k hk).elim
  have hall (k) : ∃ c, ∀ a, B a → E a k ≤ c := by
    induction k with
    | zero => exact ⟨E 0 0, fun a _ ↦ ((hE _ _ _ _).mpr ⟨rfl, fun j hj ↦ by omega⟩).le⟩
    | succ k ih =>
      obtain ⟨c, hc⟩ := ih
      have (m : ℕ) : ∃ d, ∀ a, B a → E a k = m → E a (k + 1) ≤ d := by
        by_cases h : ∃ a, B a ∧ E a k = m
        · obtain ⟨a, ha, rfl⟩ := h
          obtain ⟨d, hd⟩ := hstep k a ha
          exact ⟨d, fun b hb he ↦ hd b ((hE _ _ _ _).mp he.symm).2 hb⟩
        · exact ⟨0, fun a ha hm ↦ (h ⟨a, ha, hm⟩).elim⟩
      choose d hd using this
      exact ⟨(Finset.range (c + 1)).sup d, fun a ha ↦ (hd _ a ha rfl).trans
        (Finset.le_sup (Finset.mem_range.mpr (Nat.lt_succ_of_le (hc a ha))))⟩
  obtain ⟨c, hc⟩ := hall (k + 1)
  have (m : ℕ) : ∃ d, ∀ a, E a (k + 1) = m → a k ≤ d := by
    by_cases h : ∃ a, E a (k + 1) = m
    · obtain ⟨a, rfl⟩ := h
      exact ⟨a k, fun b hb ↦ (((hE _ _ _ _).mp hb).2 k (Nat.lt_succ_self k)).le⟩
    · exact ⟨0, fun a hm ↦ (h ⟨a, hm⟩).elim⟩
  choose d hd using this
  exact ⟨(Finset.range (c + 1)).sup d, fun a x hx hn ↦ (hd _ a rfl).trans
    (Finset.le_sup (Finset.mem_range.mpr (Nat.lt_succ_of_le (hc a ⟨x, hx, hn⟩))))⟩

end Stall

/-! ### The codes belong to the model -/

/-- The initial segment of `a` of length `k`. -/
private noncomputable def seg (a : ℕ → ℕ) (k : ℕ) : ZFSet.{u} := restrict (code a) (zfNat k)

private theorem pair_mem_seg {a : ℕ → ℕ} {k j n : ℕ} :
    ZFSet.pair (zfNat.{u} j) (zfNat n) ∈ seg a k ↔ a j = n ∧ j < k := by
  rw [seg, pair_mem_restrict, pair_code, zfNat_mem_iff]

private theorem seg_subset_code {a : ℕ → ℕ} {k : ℕ} : seg.{u} a k ⊆ code a :=
  fun _ h ↦ (mem_restrict.mp h).1

private theorem isFunc_seg (a : ℕ → ℕ) (k : ℕ) :
    ZFSet.IsFunc (zfNat.{u} k) ZFSet.omega (seg a k) := by
  have hf := isFunc_code.{u} a
  refine ⟨fun p hp ↦ ?_, fun j hj ↦ ?_⟩
  · obtain ⟨h, j, hj, b, rfl⟩ := mem_restrict.mp hp
    exact ZFSet.pair_mem_prod.mpr ⟨hj, (ZFSet.pair_mem_prod.mp (hf.1 h)).2⟩
  · obtain ⟨b, hb, hu⟩ := hf.2 j (isOrdinal_omega.isTransitive _ (zfNat_mem_omega k) hj)
    exact ⟨b, mem_restrict.mpr ⟨hb, j, hj, b, rfl⟩, fun c hc ↦ hu c (seg_subset_code hc)⟩

private theorem seg_mem (a : ℕ → ℕ) (k : ℕ) : seg.{u} a k ∈ finSeqs ZFSet.omega :=
  mem_finSeqs.mpr ⟨_, zfNat_mem_omega k, isFunc_seg a k⟩

private theorem subset_seg {a : ℕ → ℕ} {k l : ℕ} (h : seg.{u} a k ⊆ seg a l) : k ≤ l := by
  by_contra! hlt
  exact (pair_mem_seg.mp (h (pair_mem_seg.mpr ⟨rfl, hlt⟩))).2.false

private theorem seg_mono {a : ℕ → ℕ} {k l : ℕ} (h : k ≤ l) : seg.{u} a k ⊆ seg a l := fun p hp ↦ by
  obtain ⟨hp, j, hj, b, rfl⟩ := mem_restrict.mp hp
  exact mem_restrict.mpr ⟨hp, j, zfNat_subset_iff.mpr h hj, b, rfl⟩

private theorem seg_eq {a b : ℕ → ℕ} {k l : ℕ} :
    seg.{u} a k = seg b l ↔ k = l ∧ ∀ j < k, a j = b j := by
  constructor
  · intro h
    have hd := (dom_eq_of_isFunc (isFunc_seg.{u} a k)).symm.trans
      ((congrArg dom h).trans (dom_eq_of_isFunc (isFunc_seg b l)))
    exact ⟨zfNat_injective hd, fun j hj ↦
      (pair_mem_seg.mp (h ▸ pair_mem_seg.mpr ⟨rfl, hj⟩ : _ ∈ seg.{u} b l)).1.symm⟩
  · rintro ⟨rfl, h⟩
    have key {a b : ℕ → ℕ} (h : ∀ j < k, a j = b j) : seg.{u} a k ⊆ seg b k := fun p hp ↦ by
      obtain ⟨j, hj, n, hn, rfl⟩ := ZFSet.mem_prod.mp ((isFunc_seg a k).1 hp)
      obtain ⟨j, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega k) hj)
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      obtain ⟨rfl, hj⟩ := pair_mem_seg.mp hp
      exact pair_mem_seg.mpr ⟨(h j hj).symm, hj⟩
    exact subset_antisymm (key h) (key fun j hj ↦ (h j hj).symm)

private theorem eq_seg {a : ℕ → ℕ} {s : ZFSet.{u}} (hs : s ∈ finSeqs ZFSet.omega)
    (h : s ⊆ code a) : ∃ k, s = seg a k := by
  obtain ⟨m, hm, hf⟩ := mem_finSeqs.mp hs
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hm
  refine ⟨k, subset_antisymm (fun p hp ↦ ?_) fun p hp ↦ ?_⟩
  · obtain ⟨j, hj, n, -, rfl⟩ := ZFSet.mem_prod.mp (hf.1 hp)
    exact mem_restrict.mpr ⟨h hp, j, hj, n, rfl⟩
  · obtain ⟨hp, j, hj, n, rfl⟩ := mem_restrict.mp hp
    obtain ⟨b, hb, -⟩ := hf.2 j hj
    rwa [(isFunction_of_isFunc (isFunc_code a)).2 _ _ _ hp (h hb)]

/-- The formula for `Adm`. -/
private def SetAdm (e s i : ZFSet.{u}) : Prop :=
  ∀ t ∈ finSeqs ZFSet.omega, t ⊆ s → ∀ n ∈ ZFSet.omega, ZFSet.pair t n ∈ e → n ⊆ i

/-- The formula for the value of a code at `i`. -/
private def SetStall (e a i n : ZFSet.{u}) : Prop :=
  (∃ s ∈ finSeqs ZFSet.omega, s ⊆ a ∧ SetAdm e s i ∧
    (∀ t ∈ finSeqs ZFSet.omega, t ⊆ a → SetAdm e t i → t ⊆ s) ∧ ZFSet.pair s n ∈ e) ∨
  ((∀ s ∈ finSeqs ZFSet.omega, s ⊆ a → ¬ SetAdm e s i) ∧ n = ∅)

private theorem pureDelta0_setAdm (s i S w e : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
    ∀ t ∈ ρ S, t ⊆ ρ s → ∀ n ∈ ρ w, ZFSet.pair t n ∈ ρ e → n ⊆ ρ i) :=
  PureDelta0.ball S ((PureDelta0.subset 0 (s + 1)).imp (PureDelta0.ball (w + 1)
    ((PureDelta0.pair_mem 1 0 (e + 2)).imp (PureDelta0.subset 0 (i + 2)))))

private theorem pureDelta0_setStall (a i n S w e : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
    (∃ s ∈ ρ S, s ⊆ ρ a ∧ (∀ t ∈ ρ S, t ⊆ s → ∀ n ∈ ρ w, ZFSet.pair t n ∈ ρ e → n ⊆ ρ i) ∧
      (∀ t ∈ ρ S, t ⊆ ρ a → (∀ t' ∈ ρ S, t' ⊆ t → ∀ n ∈ ρ w, ZFSet.pair t' n ∈ ρ e → n ⊆ ρ i) →
        t ⊆ s) ∧ ZFSet.pair s (ρ n) ∈ ρ e) ∨
    ((∀ s ∈ ρ S, s ⊆ ρ a → ¬ ∀ t ∈ ρ S, t ⊆ s → ∀ n ∈ ρ w, ZFSet.pair t n ∈ ρ e → n ⊆ ρ i) ∧
      ρ n = ∅)) :=
  (PureDelta0.bex S ((PureDelta0.subset 0 (a + 1)).and
    ((pureDelta0_setAdm 0 (i + 1) (S + 1) (w + 1) (e + 1)).and
      ((PureDelta0.ball (S + 1) ((PureDelta0.subset 0 (a + 2)).imp
        ((pureDelta0_setAdm 0 (i + 2) (S + 2) (w + 2) (e + 2)).imp (PureDelta0.subset 0 1)))).and
          (PureDelta0.pair_mem 0 (n + 1) (e + 1)))))).or
    ((PureDelta0.ball S ((PureDelta0.subset 0 (a + 1)).imp
      (pureDelta0_setAdm 0 (i + 1) (S + 1) (w + 1) (e + 1)).not)).and (PureDelta0.isEmpty n))

/-- An internally definable assignment of nested codes to a family of functions. -/
private theorem exists_coding {F : ZFSet.{u}} (hF : F ∈ M) (hs : F ⊆ omegaFunsIn M) :
    ∃ E : (ℕ → ℕ) → ℕ → ℕ, Numbers E ∧ ∃ C ∈ M, ZFSet.IsFunc F (omegaFunsIn M) C ∧
      ∀ a x : ℕ → ℕ, ZFSet.pair (code a) (code x) ∈ C → IsStall E a x := by
  have hW : ZFSet.omega.{u} ∈ M := omega_mem
  have hS : finSeqs ZFSet.omega.{u} ∈ M := finSeqs_mem_of_mem hW
  obtain ⟨e, he, hei⟩ := isCountableIn_finSeqs_omega (M := M)
  obtain ⟨r, hr, hri⟩ := exists_index hei
  let E (a : ℕ → ℕ) (k : ℕ) := r (seg a k)
  have hEr (a k n) : ZFSet.pair (seg.{u} a k) (zfNat n) ∈ e ↔ E a k = n := hr _ (seg_mem a k) n
  have hE : Numbers E := fun a b k l ↦
    ⟨fun h ↦ seg_eq.mp (hri _ (seg_mem a k) _ (seg_mem b l) h), fun h ↦ congrArg r (seg_eq.mpr h)⟩
  have hadm (a : ℕ → ℕ) (k i : ℕ) : SetAdm e (seg a k) (zfNat i) ↔ Adm E a i k := by
    constructor
    · exact fun h l hl ↦ zfNat_subset_iff.mp
        (h _ (seg_mem a l) (seg_mono hl) _ (zfNat_mem_omega _) ((hEr a l _).mpr rfl))
    · intro h t ht hts
      obtain ⟨l, rfl⟩ := eq_seg ht (fun _ h ↦ seg_subset_code (hts h))
      refine forall_omega.mpr fun n hn ↦ zfNat_subset_iff.mpr ?_
      exact (hEr a l n).mp hn ▸ h l (subset_seg hts)
  have hst (a : ℕ → ℕ) (i n : ℕ) : SetStall e (code a) (zfNat i) (zfNat n) ↔
      (∃ k, Adm E a i k ∧ (∀ l, Adm E a i l → l ≤ k) ∧ n = E a k) ∨
        ((∀ k, ¬ Adm E a i k) ∧ n = 0) := by
    refine or_congr ⟨?_, ?_⟩ (and_congr ⟨?_, ?_⟩ ?_)
    · rintro ⟨s, hs, hsa, h1, h2, h3⟩
      obtain ⟨k, rfl⟩ := eq_seg hs hsa
      exact ⟨k, (hadm a k i).mp h1, fun l hl ↦ subset_seg (h2 _ (seg_mem a l) seg_subset_code
        ((hadm a l i).mpr hl)), ((hEr a k n).mp h3).symm⟩
    · rintro ⟨k, h1, h2, h3⟩
      refine ⟨_, seg_mem a k, seg_subset_code, (hadm a k i).mpr h1, fun t ht hta h ↦ ?_,
        (hEr a k n).mpr h3.symm⟩
      obtain ⟨l, rfl⟩ := eq_seg ht hta
      exact seg_mono (h2 l ((hadm a l i).mp h))
    · exact fun h k hk ↦ h _ (seg_mem a k) seg_subset_code ((hadm a k i).mpr hk)
    · intro h s hs hsa hsi
      obtain ⟨k, rfl⟩ := eq_seg hs hsa
      exact h k ((hadm a k i).mp hsi)
    · exact zfNat_injective.{u}.eq_iff (b := 0)
  let R (a x : ZFSet.{u}) := ∀ i ∈ ZFSet.omega, ∀ n ∈ ZFSet.omega,
    ZFSet.pair i n ∈ x → SetStall e a i n
  have hR : Definable2 M R := by
    have h := PureDelta0.ball 2 (PureDelta0.ball 3 ((PureDelta0.pair_mem.{u} 1 0 3).imp
      (pureDelta0_setStall 2 1 0 5 4 6)))
    exact (h.toDefinable2 (M := M) [ZFSet.omega, finSeqs ZFSet.omega, e]
      (by simp [hW, hS, he])).of_iff fun _ _ ↦ Iff.rfl
  have hRn (a x : ℕ → ℕ) : R (code a) (code x) ↔ IsStall E a x := by
    simp only [R, forall_omega, pair_code, hst, IsStall, forall_eq']
  obtain ⟨C, hC, hf, hCs⟩ := exists_selector_of_definable hF (omegaFunsIn_mem (M := M)) hR
    fun a ha ↦ by
      obtain ⟨a, rfl, haM⟩ := exists_code_in (hs ha)
      have hd : Definable2 M (SetStall e (code a)) :=
        ((pureDelta0_setStall 2 0 1 4 3 5).toDefinable2 (M := M)
          [code a, ZFSet.omega, finSeqs ZFSet.omega, e]
          (by simp [hW, hS, he, haM])).of_iff fun _ _ ↦ Iff.rfl
      obtain ⟨x, hx, hxs⟩ := choose_fun hd fun i ↦ by
        simp only [hst]
        exact hE.exists_value a i
      refine ⟨_, code_mem_iff.mpr hx, (hRn a x).mpr fun i ↦ (hst a i _).mp (hxs i)⟩
  refine ⟨E, hE, C, hC, hf, fun a x h ↦ (hRn a x).mp ?_⟩
  rw [← apply_eq_of_mem (isFunction_of_isFunc hf) h]
  exact hCs _ (ZFSet.pair_mem_prod.mp (hf.1 h)).1

/-! ### Criteria for a counterexample -/

/-- The image of a countable set under a function of the model. -/
private theorem exists_countable_image {A B C K : ZFSet.{u}} (hA : A ∈ M) (hC : C ∈ M)
    (hf : ZFSet.IsFunc A B C) (hK : K ∈ M) (hc : IsCountableIn M K) :
    ∃ L ∈ M, IsCountableIn M L ∧ L ⊆ B ∧ ∀ y ∈ K, ∀ z, ZFSet.pair y z ∈ C → z ∈ L := by
  have hI : K ∩ A ∈ M := inter_mem hK hA
  have hr : ZFSet.IsFunc (K ∩ A) B (restrict C (K ∩ A)) := by
    refine ⟨fun p hp ↦ ?_, fun y hy ↦ ?_⟩
    · obtain ⟨hp, y, hy, z, rfl⟩ := mem_restrict.mp hp
      exact ZFSet.pair_mem_prod.mpr ⟨hy, (ZFSet.pair_mem_prod.mp (hf.1 hp)).2⟩
    · obtain ⟨z, hz, hu⟩ := hf.2 y (ZFSet.mem_inter.mp hy).2
      exact ⟨z, pair_mem_restrict.mpr ⟨hz, hy⟩, fun w hw ↦ hu w (pair_mem_restrict.mp hw).1⟩
  have hM := restrict_mem hC hI
  refine ⟨ran (restrict C (K ∩ A)), ran_mem hM, ?_, fun z hz ↦ ?_, fun y hy z hz ↦ ?_⟩
  · exact isCountableIn_of_hasInjectionIn (ran_mem hM) hK
      (hasInjectionIn_trans (ran_mem hM) hI hK (hasInjectionIn_ran_of_func hI hM hr)
        (hasInjectionIn_of_subset hI fun _ h ↦ (ZFSet.mem_inter.mp h).1)) hc
  · obtain ⟨y, hy⟩ := mem_ran.mp hz
    exact (ZFSet.pair_mem_prod.mp (hr.1 hy)).2
  · exact mem_ran.mpr ⟨y, pair_mem_restrict.mpr
      ⟨hz, ZFSet.mem_inter.mpr ⟨hy, (ZFSet.pair_mem_prod.mp (hf.1 hz)).1⟩⟩⟩

/-- Countably many functions are predicted along `f` by one function. -/
private theorem exists_predicts_of_countable {D : ZFSet.{u}} (hD : D ∈ M)
    (hc : IsCountableIn M D) (hs : D ⊆ omegaFunsIn M) {f : ℕ → ℕ} (hf : code.{u} f ∈ M) :
    ∃ g : ℕ → ℕ, code.{u} g ∈ M ∧ Predicts D f g := by
  rcases (isCountableIn_iff_empty_or_surj hD).mp hc with rfl | ⟨s, hsM, hsf, hss⟩
  · exact ⟨f, hf, fun a ha ↦ (ZFSet.notMem_empty _ ha).elim⟩
  obtain ⟨v, hv, hvs⟩ := exists_repeating M
  let P (n k : ZFSet.{u}) := ∀ m ∈ ZFSet.omega, ∀ j ∈ ZFSet.omega, ∀ x ∈ D,
    ZFSet.pair n m ∈ code v → ZFSet.pair m x ∈ s → ZFSet.pair n j ∈ code f → ZFSet.pair j k ∈ x
  have hP : Definable2 M P := by
    have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∀ m ∈ ρ 2, ∀ j ∈ ρ 2, ∀ x ∈ ρ 3,
        ZFSet.pair (ρ 0) m ∈ ρ 4 → ZFSet.pair m x ∈ ρ 5 → ZFSet.pair (ρ 0) j ∈ ρ 6 →
          ZFSet.pair j (ρ 1) ∈ x) :=
      PureDelta0.ball 2 (PureDelta0.ball 3 (PureDelta0.ball 5
        ((PureDelta0.pair_mem 3 2 7).imp ((PureDelta0.pair_mem 2 0 8).imp
          ((PureDelta0.pair_mem 3 1 9).imp (PureDelta0.pair_mem 1 4 0))))))
    exact (h.toDefinable2 (M := M) [ZFSet.omega, D, code v, s, code f]
      (by simp [omega_mem (M := M), hD, hv, hsM, hf])).of_iff fun _ _ ↦ Iff.rfl
  have hPn (n k : ℕ) : P (zfNat n) (zfNat k) ↔
      ∀ a, code a ∈ D → ZFSet.pair (zfNat (v n)) (code a) ∈ s → a (f n) = k := by
    simp only [P, forall_omega, pair_code]
    constructor
    · exact fun h a ha hp ↦ pair_code.mp (h _ _ _ ha rfl hp rfl)
    · rintro h _ _ x hx rfl hp rfl
      obtain ⟨a, rfl, -⟩ := exists_code_in (hs hx)
      exact pair_code.mpr (h a hx hp)
  obtain ⟨g, hg, hgs⟩ := choose_fun hP fun n ↦ by
    simp only [hPn]
    obtain ⟨x, hx, hu⟩ := hsf.2 _ (zfNat_mem_omega (v n))
    obtain ⟨a, rfl, -⟩ := exists_code_in (hs (ZFSet.pair_mem_prod.mp (hsf.1 hx)).2)
    exact ⟨a (f n), fun b _ hb ↦ by rw [code_injective (hu _ hb)]⟩
  refine ⟨g, hg, fun a ha N ↦ ?_⟩
  obtain ⟨m, hm, hp⟩ := hss _ ha
  obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
  obtain ⟨n, hn, rfl⟩ := hvs m N
  exact ⟨n, hn, (hPn _ _).mp (hgs n) a ha hp⟩

/-- It suffices to predict an uncountable nested family along functions above the identity. -/
private theorem not_borelIn_of_predicts {X : ZFSet.{u}} (hX : X ∈ M) (hs : X ⊆ omegaFunsIn M)
    (hc : HasInjectionIn M X (aleph1In M)) (hu : ¬ IsCountableIn M X)
    (hb : ∀ a, code a ∈ X → ∀ i, a i ≤ i) (hn : Nested X)
    (hp : ∀ f : ℕ → ℕ, code.{u} f ∈ M → (∀ n, n ≤ f n) → ∃ g h : ℕ → ℕ,
      code.{u} g ∈ M ∧ code.{u} h ∈ M ∧ ∀ a, code a ∈ X →
        ∀ N, ∃ n, N ≤ n ∧ (a (f n) = g n ∨ a (f n) = h n)) : ¬ BorelIn M := by
  intro hB
  refine hu (hB X hX hs hc (fun x hx ↦ ?_) hn fun f hf ↦ ?_)
  · obtain ⟨a, rfl, -⟩ := exists_code_in (hs hx)
    refine forall_omega.mpr fun i ↦ ?_
    rw [apply_code]
    exact zfNat_subset_iff.mpr (hb a hx i)
  obtain ⟨f, rfl, hfM⟩ := exists_code_in hf
  have hP : Definable2 M (fun n k ↦ n ⊆ k ∧ ∀ i ∈ ZFSet.omega, ZFSet.pair n i ∈ code f → i ⊆ k) :=
    ((PureDelta0.subset 0 1).and (PureDelta0.ball 2 ((PureDelta0.pair_mem 1 0 4).imp
      (PureDelta0.subset 0 2)))).toDefinable2 (M := M) [ZFSet.omega, code f]
        (by simp [omega_mem (M := M), hfM]) |>.of_iff fun _ _ ↦ Iff.rfl
  obtain ⟨f', hf', hs'⟩ := choose_fun hP fun n ↦ by
    simp only [forall_omega, zfNat_subset_iff, pair_code]
    exact ⟨max n (f n), le_max_left _ _, fun i hi ↦ hi ▸ le_max_right _ _⟩
  simp only [forall_omega, zfNat_subset_iff, pair_code] at hs'
  obtain ⟨g, h, hg, hh, hgh⟩ := hp f' hf' fun n ↦ (hs' n).1
  obtain ⟨g', hg', hgs⟩ := predict_at_slower hX hs hn hfM hf' hg
  obtain ⟨h', hh', hhs⟩ := predict_at_slower hX hs hn hfM hf' hh
  refine ⟨_, code_mem_iff.mpr hg', _, code_mem_iff.mpr hh', fun x hx ↦ ?_⟩
  obtain ⟨a, rfl, -⟩ := exists_code_in (hs hx)
  simp only [forall_omega, exists_omega, apply_code, zfNat_subset_iff, zfNat_injective.eq_iff]
  intro N
  obtain ⟨n, hn', h⟩ := hgh a hx N
  exact ⟨n, hn', h.imp (hgs a hx n ((hs' n).2 _ rfl)) (hhs a hx n ((hs' n).2 _ rfl))⟩

/-- An uncountable family of functions gives an uncountable nested family of codes. -/
private theorem exists_nested_family {F : ZFSet.{u}} (hF : F ∈ M) (hs : F ⊆ omegaFunsIn M)
    (hc : HasInjectionIn M F (aleph1In M)) (hu : ¬ IsCountableIn M F) :
    ∃ E : (ℕ → ℕ) → ℕ → ℕ, Numbers E ∧ ∃ C ∈ M, ZFSet.IsFunc F (omegaFunsIn M) C ∧
      (∀ a x : ℕ → ℕ, ZFSet.pair (code a) (code x) ∈ C → IsStall E a x) ∧
      ran C ∈ M ∧ ran C ⊆ omegaFunsIn M ∧ HasInjectionIn M (ran C) (aleph1In M) ∧
      ¬ IsCountableIn M (ran C) ∧ (∀ a, code a ∈ ran C → ∀ i, a i ≤ i) ∧ Nested (ran C) := by
  obtain ⟨E, hE, C, hC, hf, hst⟩ := exists_coding hF hs
  have hr : ran C ∈ M := ran_mem hC
  have hrs : ran C ⊆ omegaFunsIn M := fun x hx ↦ by
    obtain ⟨a, ha⟩ := mem_ran.mp hx
    exact (ZFSet.pair_mem_prod.mp (hf.1 ha)).2
  have hof (x : ℕ → ℕ) (hx : code x ∈ ran C) : ∃ a, IsStall E a x := by
    obtain ⟨a, ha⟩ := mem_ran.mp hx
    obtain ⟨a, rfl, -⟩ := exists_code_in (hs (ZFSet.pair_mem_prod.mp (hf.1 ha)).1)
    exact ⟨a, hst a x ha⟩
  refine ⟨E, hE, C, hC, hf, hst, hr, hrs,
    hasInjectionIn_trans hr hF aleph1In_mem (hasInjectionIn_ran_of_func hF hC hf) hc,
    fun h ↦ hu (isCountableIn_of_hasInjectionIn hF hr ⟨C, hC, ⟨fun p hp ↦ ?_, hf.2⟩, ?_⟩ h),
    fun x hx ↦ (hof x hx).choose_spec.le, ?_⟩
  · obtain ⟨a, ha, x, -, rfl⟩ := ZFSet.mem_prod.mp (hf.1 hp)
    exact ZFSet.pair_mem_prod.mpr ⟨ha, mem_ran.mpr ⟨a, hp⟩⟩
  · intro a ha b hb x hx hax hbx
    obtain ⟨a, rfl, -⟩ := exists_code_in (hs ha)
    obtain ⟨b, rfl, -⟩ := exists_code_in (hs hb)
    obtain ⟨x, rfl, -⟩ := exists_code_in (hrs hx)
    rw [hE.injective (hst a x hax) (hst b x hbx)]
  · intro x hx y hy
    obtain ⟨x, rfl, -⟩ := exists_code_in (hrs hx)
    obtain ⟨y, rfl, -⟩ := exists_code_in (hrs hy)
    obtain ⟨a, ha⟩ := hof x hx
    obtain ⟨b, hb⟩ := hof y hy
    simp only [forall_omega, apply_code, zfNat_subset_iff, zfNat_injective.eq_iff]
    exact fun i j hij ↦ hE.nested ha hb hij

/-! ### Small bounding number -/

/-- Eventual domination of functions on the natural numbers. -/
private def Dominated (a b : ℕ → ℕ) : Prop := ∃ N, ∀ n, N ≤ n → a n ≤ b n

private theorem Dominated.trans {a b c : ℕ → ℕ} : Dominated a b → Dominated b c → Dominated a c :=
  fun ⟨m, hm⟩ ⟨n, hn⟩ ↦ ⟨max m n, fun k hk ↦
    (hm k ((le_max_left _ _).trans hk)).trans (hn k ((le_max_right _ _).trans hk))⟩

private theorem eventuallyLe_code {a b : ℕ → ℕ} :
    EventuallyLe (code.{u} a) (code b) ↔ Dominated a b := by
  simp only [EventuallyLe, forall_omega, exists_omega, apply_code, zfNat_subset_iff, Dominated]

/-- If `𝔟 = ℵ₁`, some sequence of length `ω₁` is unbounded on every uncountable set of
indices. Bound the first `δ` members of an unbounded family by the function with index `δ`. -/
private theorem exists_unbounded_sequence (hb : BoundingNumberEqAleph1In M) :
    ∃ G ∈ M, ZFSet.IsFunc (aleph1In M) (omegaFunsIn M) G ∧ ∀ b : ℕ → ℕ, code.{u} b ∈ M →
      ∃ ξ ∈ aleph1In M, ∀ δ ∈ aleph1In M, ξ ∈ δ → ∀ a, ZFSet.pair δ (code a) ∈ G →
        ¬ Dominated a b := by
  obtain ⟨F, hF, ⟨e, he, hei⟩, hs, hu⟩ := hb
  have hW : ZFSet.omega.{u} ∈ M := omega_mem
  have h1 : aleph1In M ∈ M := aleph1In_mem
  let P (δ g : ZFSet.{u}) := ∀ x ∈ F, ∀ ξ ∈ δ, ZFSet.pair x ξ ∈ e →
    ∃ N ∈ ZFSet.omega, ∀ n ∈ ZFSet.omega, N ⊆ n → ∀ i ∈ ZFSet.omega, ∀ j ∈ ZFSet.omega,
      ZFSet.pair n i ∈ x → ZFSet.pair n j ∈ g → i ⊆ j
  have hP : Definable2 M P := by
    have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∀ x ∈ ρ 2, ∀ ξ ∈ ρ 0, ZFSet.pair x ξ ∈ ρ 3 →
        ∃ N ∈ ρ 4, ∀ n ∈ ρ 4, N ⊆ n → ∀ i ∈ ρ 4, ∀ j ∈ ρ 4,
          ZFSet.pair n i ∈ x → ZFSet.pair n j ∈ ρ 1 → i ⊆ j) :=
      PureDelta0.ball 2 (PureDelta0.ball 1 ((PureDelta0.pair_mem 1 0 5).imp
        (PureDelta0.bex 6 (PureDelta0.ball 7 ((PureDelta0.subset 1 0).imp
          (PureDelta0.ball 8 (PureDelta0.ball 9 ((PureDelta0.pair_mem 2 1 5).imp
            ((PureDelta0.pair_mem 2 0 7).imp (PureDelta0.subset 1 0))))))))))
    exact (h.toDefinable2 (M := M) [F, e, ZFSet.omega]
      (by simp [hW, hF, he])).of_iff fun _ _ ↦ Iff.rfl
  have hPn (δ) (b : ℕ → ℕ) : P δ (code b) ↔
      ∀ a, code a ∈ F → ∀ ξ ∈ δ, ZFSet.pair (code a) ξ ∈ e → Dominated a b := by
    simp only [P, forall_omega, exists_omega, zfNat_subset_iff, pair_code]
    constructor
    · intro h a ha ξ hξ hp
      obtain ⟨N, hN⟩ := h _ ha ξ hξ hp
      exact ⟨N, fun n hn ↦ hN n hn _ _ (pair_code.mpr rfl) rfl⟩
    · intro h x hx ξ hξ hp
      obtain ⟨a, rfl, -⟩ := exists_code_in (hs hx)
      obtain ⟨N, hN⟩ := h a hx ξ hξ hp
      exact ⟨N, fun n hn i j hi hj ↦ pair_code.mp hi ▸ hj ▸ hN n hn⟩
  obtain ⟨G, hG, hGf, hGs⟩ := exists_selector_of_definable h1 (omegaFunsIn_mem (M := M)) hP
    fun δ hδ ↦ by
      let D := ZFSet.sep (fun x ↦ ∃ ξ ∈ δ, ZFSet.pair x ξ ∈ e) F
      have hδM : δ ∈ M := TransitiveModel.trans h1 hδ
      have hD : D ∈ M := by
        have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∃ ξ ∈ ρ 1, ZFSet.pair (ρ 0) ξ ∈ ρ 2) :=
          PureDelta0.bex 1 (PureDelta0.pair_mem 1 0 3)
        exact sep_mem_of_definable ((h.toDefinable1 (M := M) [δ, e]
          (by simp [he, hδM])).of_iff fun _ _ ↦ Iff.rfl) hF
      have hDc : IsCountableIn M D := by
        refine isCountableIn_of_hasInjectionIn hD hδM ⟨restrict e D, restrict_mem he hD,
          ⟨fun p hp ↦ ?_, fun x hx ↦ ?_⟩, fun x hx y hy z _ hxz hyz ↦ ?_⟩
          (isCountableIn_of_mem_aleph1In hδ)
        · obtain ⟨hp, x, hx, z, rfl⟩ := mem_restrict.mp hp
          obtain ⟨hxF, ξ, hξ, hxξ⟩ := ZFSet.mem_sep.mp hx
          rw [(isFunction_of_isFunc hei.1).2 _ _ _ hp hxξ]
          exact ZFSet.pair_mem_prod.mpr ⟨hx, hξ⟩
        · obtain ⟨hxF, ξ, hξ, hxξ⟩ := ZFSet.mem_sep.mp hx
          exact ⟨ξ, pair_mem_restrict.mpr ⟨hxξ, hx⟩, fun z hz ↦
            (isFunction_of_isFunc hei.1).2 _ _ _ (pair_mem_restrict.mp hz).1 hxξ⟩
        · have hz := (pair_mem_restrict.mp hxz).1
          exact hei.2 x (ZFSet.mem_sep.mp hx).1 y (ZFSet.mem_sep.mp hy).1 z
            (ZFSet.pair_mem_prod.mp (hei.1.1 hz)).2 hz (pair_mem_restrict.mp hyz).1
      obtain ⟨b, hb, hbs⟩ := exists_bound_of_countable hD hDc
        fun _ h ↦ hs (ZFSet.mem_sep.mp h).1
      exact ⟨_, code_mem_iff.mpr hb, (hPn δ b).mpr fun a ha ξ hξ hp ↦
        hbs a (ZFSet.mem_sep.mpr ⟨ha, ξ, hξ, hp⟩)⟩
  refine ⟨G, hG, hGf, fun b hb ↦ ?_⟩
  by_contra! hno
  obtain ⟨x, hx, hxb⟩ := hu _ (code_mem_iff.mpr hb)
  obtain ⟨a, rfl, -⟩ := exists_code_in (hs hx)
  obtain ⟨ξ, hξ, -⟩ := hei.1.2 _ hx
  obtain ⟨δ, hδ, hξδ, c, hc, hcb⟩ := hno ξ (ZFSet.pair_mem_prod.mp (hei.1.1 hξ)).2
  have h := hGs δ hδ
  rw [apply_eq_of_mem (isFunction_of_isFunc hGf) hc] at h
  exact hxb (eventuallyLe_code.mpr (((hPn δ c).mp h a hx ξ hξδ hξ).trans hcb))

/-- If `𝔟 = ℵ₁` then Borel's conjecture fails. An unbounded sequence of length `ω₁` gives a
family of codes such that a function guessing all initial segments infinitely often predicts
all but countably many members. A second function predicts the others. -/
theorem _root_.TopologyByExample.Forcing.not_borelIn_of_boundingNumberEqAleph1In
    (hb : BoundingNumberEqAleph1In M) : ¬ BorelIn M := by
  obtain ⟨G, hG, hGf, hGb⟩ := exists_unbounded_sequence hb
  have hW : ZFSet.omega.{u} ∈ M := omega_mem
  have h1 : aleph1In M ∈ M := aleph1In_mem
  have hO : omegaFunsIn M ∈ M := omegaFunsIn_mem
  have hF : ran G ∈ M := ran_mem hG
  have hFs : ran G ⊆ omegaFunsIn M := fun x hx ↦ by
    obtain ⟨δ, hδ⟩ := mem_ran.mp hx
    exact (ZFSet.pair_mem_prod.mp (hGf.1 hδ)).2
  have hsucc {ξ : ZFSet.{u}} (hξ : ξ ∈ aleph1In M) : insert ξ ξ ∈ aleph1In M :=
    (isLimitOrdinal_aleph1In (M := M)).2.2 _ hξ
  have hFu : ¬ IsCountableIn M (ran G) := fun hc ↦ by
    obtain ⟨b, hbM, hbs⟩ := exists_bound_of_countable hF hc hFs
    obtain ⟨ξ, hξ, hξb⟩ := hGb b hbM
    obtain ⟨x, hx, -⟩ := hGf.2 _ (hsucc hξ)
    obtain ⟨a, rfl, -⟩ := exists_code_in (hFs (mem_ran.mpr ⟨_, hx⟩))
    exact hξb _ (hsucc hξ) (ZFSet.mem_insert _ _) a hx (hbs a (mem_ran.mpr ⟨_, hx⟩))
  obtain ⟨E, hE, C, hC, hCf, hst, hX, hXs, hXc, hXu, hXb, hXn⟩ :=
    exists_nested_family hF hFs (hasInjectionIn_ran_of_func h1 hG hGf) hFu
  refine not_borelIn_of_predicts hX hXs hXc hXu hXb hXn fun f hf hfn ↦ ?_
  obtain ⟨v, hv, hvs⟩ := exists_repeating M
  let P (k b : ZFSet.{u}) := ∀ g ∈ ran G, ∀ x ∈ omegaFunsIn M, ∀ N ∈ ZFSet.omega,
    ZFSet.pair g x ∈ C → N ⊆ k → (∀ n ∈ ZFSet.omega, ∀ m ∈ ZFSet.omega, ∀ j ∈ ZFSet.omega,
      N ⊆ n → ZFSet.pair n m ∈ code f → ZFSet.pair n j ∈ code v → ZFSet.pair m j ∉ x) →
    ∀ l ∈ ZFSet.omega, ZFSet.pair k l ∈ g → l ⊆ b
  have hP : Definable2 M P := by
    have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∀ g ∈ ρ 2, ∀ x ∈ ρ 3, ∀ N ∈ ρ 4,
        ZFSet.pair g x ∈ ρ 5 → N ⊆ ρ 0 → (∀ n ∈ ρ 4, ∀ m ∈ ρ 4, ∀ j ∈ ρ 4,
          N ⊆ n → ZFSet.pair n m ∈ ρ 6 → ZFSet.pair n j ∈ ρ 7 → ZFSet.pair m j ∉ x) →
        ∀ l ∈ ρ 4, ZFSet.pair (ρ 0) l ∈ g → l ⊆ ρ 1) :=
      PureDelta0.ball 2 (PureDelta0.ball 4 (PureDelta0.ball 6
        ((PureDelta0.pair_mem 2 1 8).imp ((PureDelta0.subset 0 3).imp
          ((PureDelta0.ball 7 (PureDelta0.ball 8 (PureDelta0.ball 9 ((PureDelta0.subset 3 2).imp
            ((PureDelta0.pair_mem 2 1 12).imp ((PureDelta0.pair_mem 2 0 13).imp
              (PureDelta0.pair_mem 1 0 4).not)))))).imp
            (PureDelta0.ball 7 ((PureDelta0.pair_mem 4 0 3).imp (PureDelta0.subset 0 5))))))))
    exact (h.toDefinable2 (M := M) [ran G, omegaFunsIn M, ZFSet.omega, C, code f, code v]
      (by simp [hW, hF, hO, hC, hf, hv])).of_iff fun _ _ ↦ Iff.rfl
  have hPn (k b : ℕ) : P (zfNat k) (zfNat b) ↔ ∀ a x, ZFSet.pair (code a) (code x) ∈ C →
      ∀ N, N ≤ k → (∀ n, N ≤ n → x (f n) ≠ v n) → a k ≤ b := by
    simp only [P, forall_omega, zfNat_subset_iff, pair_code]
    constructor
    · intro h a x hax N hN hno
      obtain ⟨ha, hx⟩ := ZFSet.pair_mem_prod.mp (hCf.1 hax)
      refine h _ ha _ hx N hax hN ?_ _ (pair_code.mpr rfl)
      rintro n _ _ hn rfl rfl
      exact fun h ↦ hno n hn (pair_code.mp h)
    · intro h g hg x hx N hgx hN hno l hl
      obtain ⟨a, rfl, -⟩ := exists_code_in (hFs hg)
      obtain ⟨x, rfl, -⟩ := exists_code_in hx
      exact pair_code.mp hl ▸ h a x hgx N hN fun n hn he ↦ hno n _ _ hn rfl rfl (pair_code.mpr he)
  obtain ⟨b, hbM, hbs⟩ := choose_fun hP fun k ↦ by
    simp only [hPn]
    choose B hB using fun N ↦ hE.compact hfn hvs N k
    exact ⟨(Finset.range (k + 1)).sup B, fun a x hax N hN hno ↦ (hB N a x (hst a x hax) hno).trans
      (Finset.le_sup (Finset.mem_range.mpr (Nat.lt_succ_of_le hN)))⟩
  simp only [hPn] at hbs
  obtain ⟨ξ, hξ, hξb⟩ := hGb b hbM
  have hξs := hsucc hξ
  obtain ⟨D, hD, hDc, hDs, hDm⟩ := exists_countable_image h1 hG hGf (TransitiveModel.trans h1 hξs)
    (isCountableIn_of_mem_aleph1In hξs)
  obtain ⟨L, hL, hLc, hLs, hLm⟩ := exists_countable_image hF hC hCf hD hDc
  obtain ⟨h, hh, hhp⟩ := exists_predicts_of_countable hL hLc hLs hf
  refine ⟨v, h, hv, hh, fun x hx N ↦ ?_⟩
  by_cases hxL : code x ∈ L
  · obtain ⟨n, hn, he⟩ := hhp x hxL N
    exact ⟨n, hn, Or.inr he⟩
  by_contra! hno
  obtain ⟨g, hg⟩ := mem_ran.mp hx
  have hgF := (ZFSet.pair_mem_prod.mp (hCf.1 hg)).1
  obtain ⟨a, rfl, -⟩ := exists_code_in (hFs hgF)
  obtain ⟨δ, hδ⟩ := mem_ran.mp hgF
  have hδ1 := (ZFSet.pair_mem_prod.mp (hGf.1 hδ)).1
  have hδξ : δ ∉ insert ξ ξ := fun h ↦ hxL (hLm _ (hDm δ h _ hδ) _ hg)
  rw [ZFSet.mem_insert_iff, not_or] at hδξ
  have ho := isOrdinal_aleph1In (M := M)
  have hlt : ξ ∈ δ := by
    rcases (ho.mem hξ).mem_trichotomous (ho.mem hδ1) with h | h | h
    · exact h
    · exact (hδξ.1 h.symm).elim
    · exact (hδξ.2 h).elim
  exact hξb δ hδ1 hlt a hδ ⟨N, fun k hk ↦ hbs k a x hg N hk fun n hn ↦ (hno n hn).1⟩

/-! ### Large covering number -/

/-- The value `k` at `n` is read off a binary sequence `s` whose bits in the column of `n`
are `0` below `k` and `1` at `k`. -/
private def SetReads (e s n k : ZFSet.{u}) : Prop :=
  ∀ j ∈ ZFSet.omega, ∀ m ∈ ZFSet.omega, ∀ q ∈ ZFSet.prod ZFSet.omega ZFSet.omega,
    q = ZFSet.pair n j → ZFSet.pair q m ∈ e →
      (j ∈ k → ZFSet.pair m (zfNat 0) ∈ s) ∧ (j = k → ZFSet.pair m (zfNat 1) ∈ s)

private theorem pureDelta0_setReads (s n k w q e o l : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
    ∀ j ∈ ρ w, ∀ m ∈ ρ w, ∀ r ∈ ρ q, r = ZFSet.pair (ρ n) j → ZFSet.pair r m ∈ ρ e →
      (j ∈ ρ k → ZFSet.pair m (ρ o) ∈ ρ s) ∧ (j = ρ k → ZFSet.pair m (ρ l) ∈ ρ s)) :=
  PureDelta0.ball w (PureDelta0.ball (w + 1) (PureDelta0.ball (q + 2)
    ((PureDelta0.isPair (n + 3) 2 0).imp ((PureDelta0.pair_mem 0 1 (e + 3)).imp
      (((PureDelta0.mem 2 (k + 3)).imp (PureDelta0.pair_mem 1 (o + 3) (s + 3))).and
        ((PureDelta0.eq 2 (k + 3)).imp (PureDelta0.pair_mem 1 (l + 3) (s + 3))))))))

/-- If `cov(ℳ) > ℵ₁`, one function agrees infinitely often along `f` with every member of a
family of size `ℵ₁`. -/
private theorem exists_predicts_of_covering (hcov : ¬ MeagreCoveringEqAleph1In M)
    {X : ZFSet.{u}} (hX : X ∈ M) (hs : X ⊆ omegaFunsIn M)
    (hc : HasInjectionIn M X (aleph1In M)) {f : ℕ → ℕ} (hf : code.{u} f ∈ M) :
    ∃ g : ℕ → ℕ, code.{u} g ∈ M ∧ Predicts X f g := by
  have hW : ZFSet.omega.{u} ∈ M := omega_mem
  have hWW : ZFSet.prod ZFSet.omega.{u} ZFSet.omega ∈ M := prod_mem hW hW
  have hB : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  have h0 : zfNat.{u} 0 ∈ M := TransitiveModel.trans hW (zfNat_mem_omega 0)
  have h1 : zfNat.{u} 1 ∈ M := TransitiveModel.trans hW (zfNat_mem_omega 1)
  have hI : ZFSet.prod X ZFSet.omega ∈ M := prod_mem hX hW
  obtain ⟨e, he, p, hp, hpi⟩ := exists_pairing M
  have hread (s : ZFSet.{u}) (n k : ℕ) : SetReads e s (zfNat n) (zfNat k) ↔
      (∀ j < k, ZFSet.pair (zfNat (p n j)) (zfNat 0) ∈ s) ∧
        ZFSet.pair (zfNat (p n k)) (zfNat 1) ∈ s := by
    simp only [SetReads, forall_omega, zfNat_mem_iff, zfNat_injective.eq_iff]
    constructor
    · intro h
      have h' (j) := h j _ _ (ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega n, zfNat_mem_omega j⟩) rfl
        ((hp n j _).mpr rfl)
      exact ⟨fun j ↦ (h' j).1, (h' k).2 rfl⟩
    · rintro ⟨h, h'⟩ j m q - rfl hm
      obtain rfl := (hp n j m).mp hm
      exact ⟨h j, fun hj ↦ hj ▸ h'⟩
  let Hit (s x N : ZFSet.{u}) := ∃ n ∈ ZFSet.omega, ∃ m ∈ ZFSet.omega, ∃ k ∈ ZFSet.omega,
    N ⊆ n ∧ ZFSet.pair n m ∈ code f ∧ ZFSet.pair m k ∈ x ∧ SetReads e s n k
  have hHit (s : ZFSet.{u}) (a : ℕ → ℕ) (N : ℕ) : Hit s (code a) (zfNat N) ↔
      ∃ n, N ≤ n ∧ SetReads e s (zfNat n) (zfNat (a (f n))) := by
    simp only [Hit, exists_omega, zfNat_subset_iff, pair_code]
    exact ⟨fun ⟨n, _, _, hn, hm, hk, h⟩ ↦ ⟨n, hn, hm ▸ hk ▸ h⟩,
      fun ⟨n, hn, h⟩ ↦ ⟨n, _, _, hn, rfl, rfl, h⟩⟩
  let P (i T : ZFSet.{u}) := ∀ x ∈ X, ∀ N ∈ ZFSet.omega, i = ZFSet.pair x N →
    ∀ s ∈ rndBinSeqs.{u}, s ∈ T ↔ ¬ Hit s x N
  have hHitD (s x N w q e' o l g : ℕ) := PureDelta0.bex.{u} w (PureDelta0.bex (w + 1)
    (PureDelta0.bex (w + 2) ((PureDelta0.subset (N + 3) 2).and
      ((PureDelta0.pair_mem 2 1 (g + 3)).and ((PureDelta0.pair_mem 1 0 (x + 3)).and
        (pureDelta0_setReads (s + 3) 2 0 (w + 3) (q + 3) (e' + 3) (o + 3) (l + 3)))))))
  have hP : Definable2 M P := by
    have h := PureDelta0.ball.{u} 2 (PureDelta0.ball 4 ((PureDelta0.isPair 1 0 2).imp
      (PureDelta0.ball 6 ((PureDelta0.mem 0 4).iff (hHitD 0 2 1 6 8 9 10 11 12).not))))
    exact (h.toDefinable2 (M := M) [X, ZFSet.omega, rndBinSeqs, ZFSet.prod ZFSet.omega ZFSet.omega,
      e, zfNat 0, zfNat 1, code f] (by simp [hX, hW, hB, hWW, he, h0, h1, hf])).of_iff
        fun _ _ ↦ Iff.rfl
  obtain ⟨S, hS, hSf, hSs⟩ := exists_selector_of_definable hI (powersetIn_mem hB) hP fun i hi ↦ by
    obtain ⟨x, hx, N, hN, rfl⟩ := ZFSet.mem_prod.mp hi
    have hd : Definable1 M (fun s ↦ ¬ Hit s x N) :=
      ((hHitD 0 1 2 3 4 5 6 7 8).not.toDefinable1 (M := M) [x, N, ZFSet.omega,
        ZFSet.prod ZFSet.omega ZFSet.omega, e, zfNat 0, zfNat 1, code f]
        (by simp [TransitiveModel.trans hX hx, TransitiveModel.trans hW hN, hW, hWW, he, h0, h1,
          hf])).of_iff fun _ _ ↦ Iff.rfl
    refine ⟨_, (mem_powersetIn hB).mpr ⟨sep_mem_of_definable hd hB, ZFSet.sep_subset⟩, ?_⟩
    intro y _ K _ hyK s hs
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hyK
    exact ZFSet.mem_sep.trans (and_iff_right hs)
  have hT (a : ℕ → ℕ) (ha : code a ∈ X) (N : ℕ) (s) (hs : s ∈ rndBinSeqs.{u}) :
      s ∈ apply S (ZFSet.pair (code a) (zfNat N)) ↔
        ¬ ∃ n, N ≤ n ∧ SetReads e s (zfNat n) (zfNat (a (f n))) := by
    rw [← hHit]
    exact hSs _ (ZFSet.pair_mem_prod.mpr ⟨ha, zfNat_mem_omega N⟩) _ ha _ (zfNat_mem_omega N) rfl
      s hs
  have hcard : HasInjectionIn M (ran S) (aleph1In M) := by
    refine hasInjectionIn_trans (ran_mem hS) hI aleph1In_mem
      (hasInjectionIn_ran_of_func hI hS hSf) ?_
    exact hasInjectionIn_trans hI (prod_mem aleph1In_mem hW) aleph1In_mem
      (hasInjectionIn_prod_map hX hW aleph1In_mem hW hc (hasInjectionIn_refl hW))
      (hasInjectionIn_infinite_ord_prod_omega aleph1In_mem isOrdinal_aleph1In
        omega_subset_aleph1In)
  have hex : ∃ z ∈ cantorRealsIn M, ∀ T ∈ ran S, ¬ InTreeBody z T := by
    by_contra! hno
    refine hcov ⟨ran S, ran_mem hS, hcard, fun T hTr ↦ ?_, hno⟩
    obtain ⟨i, hi⟩ := mem_ran.mp hTr
    obtain ⟨hiI, hTB⟩ := ZFSet.pair_mem_prod.mp (hSf.1 hi)
    refine ⟨((mem_powersetIn hB).mp hTB).2, fun s hsB ↦ ?_⟩
    obtain ⟨x, hx, N, hN, rfl⟩ := ZFSet.mem_prod.mp hiI
    obtain ⟨a, rfl, -⟩ := exists_code_in (hs hx)
    obtain ⟨N, rfl⟩ := mem_omega_iff.mp hN
    rw [← apply_eq_of_mem (isFunction_of_isFunc hSf) hi]
    obtain ⟨m, hm, hsf⟩ := mem_finSeqs.mp hsB
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
    have hfin : {n | ∃ j, p n j < m}.Finite := by
      have : {q : ℕ × ℕ | p q.1 q.2 < m}.Finite :=
        Set.Finite.of_finite_image ((Set.finite_lt_nat m).subset
          (Set.image_subset_iff.mpr fun _ h ↦ h)) (f := fun q : ℕ × ℕ ↦ p q.1 q.2)
          fun q _ r _ h ↦ Prod.ext (hpi _ _ _ _ h).1 (hpi _ _ _ _ h).2
      exact (this.image Prod.fst).subset fun n ⟨j, hj⟩ ↦ ⟨(n, j), hj, rfl⟩
    obtain ⟨n, hnN, hn⟩ : ∃ n, N ≤ n ∧ ∀ j, m ≤ p n j := by
      obtain ⟨n, hn, hn'⟩ := (hfin.union (Set.finite_lt_nat N)).infinite_compl.nonempty
        |>.imp fun n hn ↦ not_or.mp hn
      exact ⟨n, not_lt.mp hn', fun j ↦ not_lt.mp fun h ↦ hn ⟨j, h⟩⟩
    let k := a (f n)
    let L := m + (Finset.range (k + 1)).sup (p n) + 1
    have hL (j) (hj : j ≤ k) : p n j < L := by
      have : p n j ≤ (Finset.range (k + 1)).sup (p n) :=
        Finset.le_sup (Finset.mem_range.mpr (Nat.lt_succ_of_le hj))
      omega
    classical
    let w (i : Fin L) : Bool :=
      if i.val < m then decide (ZFSet.pair (zfNat.{u} i.val) (zfNat 1) ∈ s) else i.val = p n k
    have hwB : rndOfFinBool.{u} w ∈ rndBinSeqs :=
      mem_finSeqs.mpr ⟨_, zfNat_mem_omega L, rndOfFinBool_isFunc w⟩
    refine ⟨rndOfFinBool w, hwB, fun q hq ↦ ?_, fun hmem ↦ (hT a hx N _ hwB).mp hmem
      ⟨n, hnN, (hread _ n _).mpr ⟨fun j hj ↦ ?_, ?_⟩⟩⟩
    · obtain ⟨i, hi, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hsf.1 hq)
      obtain ⟨i, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega m) hi)
      have him := zfNat_mem_iff.mp hi
      refine (pair_mem_rndOfFinBool_iff _ _ _).mpr ⟨⟨i, by omega⟩, rfl, ?_⟩
      obtain ⟨b, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega 2) hb)
      have hb2 := zfNat_mem_iff.mp hb
      by_cases h : ZFSet.pair (zfNat.{u} i) (zfNat 1) ∈ s
      · simpa [w, him, h] using (isFunction_of_isFunc hsf).2 _ _ _ hq h
      · have : b ≠ 1 := fun h' ↦ h (h' ▸ hq)
        obtain rfl : b = 0 := by omega
        simp [w, him, h]
        rfl
    · refine (pair_mem_rndOfFinBool_iff _ _ _).mpr ⟨⟨_, hL j hj.le⟩, rfl, ?_⟩
      have : p n j ≠ p n k := fun h ↦ hj.ne (hpi _ _ _ _ h).2
      simp [w, (hn j).not_gt, this]
      rfl
    · refine (pair_mem_rndOfFinBool_iff _ _ _).mpr ⟨⟨_, hL k le_rfl⟩, rfl, ?_⟩
      simp [w, (hn k).not_gt]
  obtain ⟨z, hz, hzT⟩ := hex
  obtain ⟨hzM, hzf⟩ := mem_cantorRealsIn.mp hz
  have huniq {n j k : ℕ} (hj : SetReads e z (zfNat n) (zfNat j))
      (hk : SetReads e z (zfNat n) (zfNat k)) : j = k := by
    have key {j k : ℕ} (hj : SetReads e z (zfNat n) (zfNat j))
        (hk : SetReads e z (zfNat n) (zfNat k)) : ¬ j < k := fun h ↦
      Nat.zero_ne_one (zfNat_injective ((isFunction_of_isFunc hzf).2 _ _ _
        (((hread z n k).mp hk).1 j h) ((hread z n j).mp hj).2))
    exact le_antisymm (not_lt.mp (key hk hj)) (not_lt.mp (key hj hk))
  have hG : Definable2 M (fun n k ↦ ∀ j ∈ ZFSet.omega, SetReads e z n j → j = k) := by
    have h := PureDelta0.ball.{u} 2 ((pureDelta0_setReads 8 1 0 3 4 5 6 7).imp (PureDelta0.eq 0 2))
    exact (h.toDefinable2 (M := M) [ZFSet.omega, ZFSet.prod ZFSet.omega ZFSet.omega, e, zfNat 0,
      zfNat 1, z] (by simp [hW, hWW, he, h0, h1, hzM])).of_iff fun _ _ ↦ Iff.rfl
  obtain ⟨g, hg, hgs⟩ := choose_fun hG fun n ↦ by
    simp only [forall_omega, zfNat_injective.eq_iff]
    by_cases h : ∃ k : ℕ, SetReads e z (zfNat n) (zfNat k)
    · obtain ⟨k, hk⟩ := h
      exact ⟨k, fun j hj ↦ huniq hj hk⟩
    · exact ⟨0, fun j hj ↦ (h ⟨j, hj⟩).elim⟩
  simp only [forall_omega, zfNat_injective.eq_iff] at hgs
  refine ⟨g, hg, fun a ha N ↦ ?_⟩
  have hi : ZFSet.pair (code a) (zfNat N) ∈ ZFSet.prod X ZFSet.omega :=
    ZFSet.pair_mem_prod.mpr ⟨ha, zfNat_mem_omega N⟩
  have hno := hzT _ (mem_ran.mpr ⟨_, pair_apply_mem (isFunction_of_isFunc hSf)
    ((dom_eq_of_isFunc hSf).symm ▸ hi)⟩)
  unfold InTreeBody at hno
  push Not at hno
  obtain ⟨s, hsB, hsz, hsT⟩ := hno
  rw [hT a ha N s hsB, not_not] at hsT
  obtain ⟨n, hn, h⟩ := hsT
  refine ⟨n, hn, hgs n _ ((hread z n _).mpr ?_)⟩
  have h := (hread s n _).mp h
  exact ⟨fun j hj ↦ hsz (h.1 j hj), hsz h.2⟩

/-- If every family of `ℵ₁` functions is predicted along every function, then Borel's conjecture
fails, since there are uncountable families of `ℵ₁` codes. -/
private theorem not_borelIn_of_exists_predicts
    (hp : ∀ X ∈ M, X ⊆ omegaFunsIn M → HasInjectionIn M X (aleph1In M) →
      ∀ f : ℕ → ℕ, code.{u} f ∈ M → ∃ g : ℕ → ℕ, code.{u} g ∈ M ∧ Predicts X f g) :
    ¬ BorelIn M := by
  have h1 : aleph1In M ∈ M := aleph1In_mem
  have hO : omegaFunsIn M ∈ M := omegaFunsIn_mem
  have hu : ¬ IsCountableIn M (omegaFunsIn M) := fun hc ↦ by
    obtain ⟨b, hb, hbs⟩ := exists_bound_of_countable hO hc fun _ h ↦ h
    have hP : Definable2 M (fun n k ↦ ∀ i ∈ ZFSet.omega, ZFSet.pair n i ∈ code b → i ∈ k) :=
      ((PureDelta0.ball 2 ((PureDelta0.pair_mem 1 0 4).imp (PureDelta0.mem 0 2))).toDefinable2
        (M := M) [ZFSet.omega, code b] (by simp [omega_mem (M := M), hb])).of_iff fun _ _ ↦ Iff.rfl
    obtain ⟨c, hc, hcs⟩ := choose_fun hP fun n ↦ by
      simp only [forall_omega, zfNat_mem_iff, pair_code]
      exact ⟨b n + 1, fun i hi ↦ hi ▸ Nat.lt_succ_self _⟩
    simp only [forall_omega, zfNat_mem_iff, pair_code] at hcs
    obtain ⟨N, hN⟩ := hbs c (code_mem_iff.mpr hc)
    exact (hcs N _ rfl).not_ge (hN N le_rfl)
  obtain ⟨j, hj, hji⟩ : HasInjectionIn M (aleph1In M) (omegaFunsIn M) :=
    hasInjectionIn_cardSuccIn_of_not_hasInjectionIn hO omega_mem hu
  have hF : ran j ∈ M := ran_mem hj
  have hFu : ¬ IsCountableIn M (ran j) := fun hc ↦ not_isCountableIn_aleph1In (M := M)
    (isCountableIn_of_hasInjectionIn h1 hF ⟨j, hj, ⟨fun q hq ↦ by
      obtain ⟨a, ha, x, -, rfl⟩ := ZFSet.mem_prod.mp (hji.1.1 hq)
      exact ZFSet.pair_mem_prod.mpr ⟨ha, mem_ran.mpr ⟨a, hq⟩⟩, hji.1.2⟩,
      fun x hx y hy z _ hxz hyz ↦ hji.2 x hx y hy z
        (ZFSet.pair_mem_prod.mp (hji.1.1 hxz)).2 hxz hyz⟩ hc)
  obtain ⟨-, -, C, -, -, -, hX, hXs, hXc, hXu, hXb, hXn⟩ := exists_nested_family hF
    (fun x hx ↦ by
      obtain ⟨a, ha⟩ := mem_ran.mp hx
      exact (ZFSet.pair_mem_prod.mp (hji.1.1 ha)).2)
    (hasInjectionIn_ran_of_func h1 hj hji.1) hFu
  refine not_borelIn_of_predicts hX hXs hXc hXu hXb hXn fun f hf _ ↦ ?_
  obtain ⟨g, hg, hgp⟩ := hp _ hX hXs hXc f hf
  refine ⟨g, g, hg, hg, fun a ha N ↦ ?_⟩
  obtain ⟨n, hn, he⟩ := hgp a ha N
  exact ⟨n, hn, Or.inl he⟩

/-- If `cov(ℳ) > ℵ₁` then Borel's conjecture fails. -/
theorem _root_.TopologyByExample.Forcing.not_borelIn_of_not_meagreCoveringEqAleph1In
    (hcov : ¬ MeagreCoveringEqAleph1In M) : ¬ BorelIn M :=
  not_borelIn_of_exists_predicts fun _ hX hs hc _ hf ↦ exists_predicts_of_covering hcov hX hs hc hf

end TopologyByExample.Forcing.BorelIn
