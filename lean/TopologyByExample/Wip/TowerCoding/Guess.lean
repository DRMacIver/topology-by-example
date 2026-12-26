/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomGuess.Supply
import TopologyByExample.Forcing.RandomGuess.Names
import TopologyByExample.Forcing.RandomGuess.System
import TopologyByExample.Forcing.RandomGuess.TablesInModel
import TopologyByExample.Forcing.PartitionTight.Closure
import TopologyByExample.Forcing.PartitionForcing.Definability
import all TopologyByExample.Forcing.RandomGuess.TotallyProperParam

/-!
# Guessing the next number and its colour

Let `x` be a sequence of pairs `(z, c)` of a number and a colour, and let `U` be the set of the
codes of its finite initial segments. A countable elementary submodel `N` is guessed by `U` if the
following holds. Let a relation in `N` give at least one pair `(m, c)` for each finite sequence `s`
of pairs, where the colours `c` belong to a given set `C`. Then for infinitely many initial segments
`s` of `x` and some pair `(m, c)` given for `s`, the next pair `(z, c')` of `x` satisfies `m < z`
and `c' = c`. With one colour this says that `N` contains no function which dominates the
function giving the next number of the sequence.

A poset keeps the guess if below each condition in a guessed submodel `N` there is a generic
condition which forces that `N[G]` is guessed. This is formulated with tables of names. It gives the
one-step property for a system of tests, in which nothing has to be avoided.

* `KeepsGuess`: the poset keeps the guess.
* `oneStep_of_keepsGuess`: then it has the one-step property.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.ColouredGuess

open TransitiveModel PPointLimit PartitionTight RandomGuess Encodable

/-- The finite sequence with the code `n` has in `U` a continuation by a pair `(z, c)` such that `a`
codes a pair `(m, c)` with `m < z`. -/
def CaughtAt (U : Set ℕ) (n a : ℕ) : Prop :=
  ∃ (s : List (ℕ × ℕ)) (z : ℕ), encode s = n ∧ a.unpair.1 < z ∧
    encode (s ++ [(z, a.unpair.2)]) ∈ U

/-- The set `U` guesses the submodel `N` for the colours in `C`: each total relation in `N` between
codes of finite sequences and codes of pairs with colours in `C` is caught infinitely often. -/
def Guesses (C U : Set ℕ) (N : ZFSet.{u}) : Prop :=
  ∀ S ∈ N, S ⊆ grid → (∀ n a : ℕ, ZFSet.pair (zfNat n) (zfNat a) ∈ S → a.unpair.2 ∈ C) →
    (∀ n : ℕ, ∃ a : ℕ, ZFSet.pair (zfNat n) (zfNat a) ∈ S) →
      ∀ k : ℕ, ∃ n ≥ k, ∃ a : ℕ, ZFSet.pair (zfNat n) (zfNat a) ∈ S ∧ CaughtAt U n a

/-- The pairs of a number and a code of a pair with colour in `C`. -/
noncomputable def coloured (C : Set ℕ) : ZFSet.{u} :=
  ZFSet.pairSep (fun _ a ↦ ∃ b : ℕ, a = zfNat b ∧ b.unpair.2 ∈ C) ZFSet.omega ZFSet.omega

/-- Elements of this set. -/
theorem mem_coloured {C : Set ℕ} {n a : ℕ} :
    ZFSet.pair (zfNat n) (zfNat a) ∈ coloured C ↔ a.unpair.2 ∈ C := by
  rw [coloured, pair_mem_pairSep]
  refine ⟨fun ⟨_, _, b, hb, h⟩ ↦ zfNat_injective hb ▸ h, fun h ↦
    ⟨zfNat_mem_omega _, zfNat_mem_omega _, a, rfl, h⟩⟩

/-- **The poset `Q` keeps the guess** given by `U`, for the colours in `C` and submodels which
contain `z` and whose trace on `X` is `K`. Below each condition in a guessed submodel there is a
generic condition `q` such that each table in the submodel, which names a function from codes of
finite sequences to codes of pairs with colours in `C`, is caught at arbitrarily large places by
extensions of all conditions below `q`. -/
def KeepsGuess (M : CTM.{u}) (C U : Set ℕ) (X K : ZFSet.{u}) (Q : ForcingPoset M.carrier)
    (z : ZFSet.{u}) : Prop :=
  ∀ θ N, Model M.carrier θ N → powersetIn M.carrier Q.P ∈ heredCardLtIn M.carrier θ →
    Q.P ∈ N → Q.le ∈ N → z ∈ N → (∀ x ∈ X, x ∈ N ↔ x ∈ K) → Guesses C U N →
      ∀ p ∈ Q.P, p ∈ N → ∃ q, Q.Le q p ∧ IsNGenericIn M.carrier Q N q ∧
        ∀ D ∈ N, Table Q ZFSet.omega ZFSet.omega (coloured C) D → ∀ u, Q.Le u q → ∀ k : ℕ,
          ∃ v, Q.Le v u ∧ ∃ n ≥ k, ∃ a : ℕ,
            ZFSet.pair v (ZFSet.pair (zfNat n) (zfNat a)) ∈ D ∧ CaughtAt U n a

/-! ### The system of tests -/

/-- The system of tests in which nothing has to be avoided, and in which the pairs `(n, a)` with
`CaughtAt U n a` are caught. -/
noncomputable def guess (C U : Set ℕ) (X K : ZFSet.{u}) : TestSystem.{u} where
  A := {∅}
  W := ZFSet.prod ZFSet.omega {∅}
  bad := ∅
  B := grid
  U := ZFSet.pairSep (fun n b ↦ ∃ i a : ℕ, n = zfNat i ∧ b = ZFSet.pair (zfNat i) (zfNat a) ∧
    a.unpair.2 ∈ C) ZFSet.omega grid
  hit := ZFSet.pairSep (fun n a ↦ ∃ i b : ℕ, n = zfNat i ∧ a = zfNat b ∧ CaughtAt U i b)
    ZFSet.omega ZFSet.omega
  X := X
  K := K

variable {C U : Set ℕ} {X K : ZFSet.{u}}

theorem guess_U : (guess C U X K).U = ZFSet.pairSep (fun n b ↦ ∃ i a : ℕ, n = zfNat i ∧
    b = ZFSet.pair (zfNat i) (zfNat a) ∧ a.unpair.2 ∈ C) ZFSet.omega grid := rfl

theorem guess_hit : (guess C U X K).hit = ZFSet.pairSep (fun n a ↦ ∃ i b : ℕ, n = zfNat i ∧
    a = zfNat b ∧ CaughtAt U i b) ZFSet.omega ZFSet.omega := rfl

theorem mem_guessU {n : ℕ} {b : ZFSet.{u}} : ZFSet.pair (zfNat n) b ∈ (guess C U X K).U ↔
    ∃ a : ℕ, b = ZFSet.pair (zfNat n) (zfNat a) ∧ a.unpair.2 ∈ C := by
  rw [guess_U, pair_mem_pairSep]
  refine ⟨?_, ?_⟩
  · rintro ⟨-, -, i, a, hi, rfl, h⟩
    obtain rfl := zfNat_injective hi
    exact ⟨a, rfl, h⟩
  · rintro ⟨a, rfl, h⟩
    exact ⟨zfNat_mem_omega _, ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega _, zfNat_mem_omega _⟩,
      n, a, rfl, rfl, h⟩

theorem mem_guessHit {n a : ℕ} :
    ZFSet.pair (zfNat.{u} n) (zfNat a) ∈ (guess C U X K).hit ↔ CaughtAt U n a := by
  rw [guess_hit, pair_mem_pairSep]
  refine ⟨?_, fun h ↦ ⟨zfNat_mem_omega _, zfNat_mem_omega _, n, a, rfl, rfl, h⟩⟩
  rintro ⟨-, -, i, b, hi, hb, h⟩
  rwa [zfNat_injective hi, zfNat_injective hb]

section Model

variable {V : Set ZFSet.{u}} [TransitiveModel V] {θ N : ZFSet.{u}}

/-- A guessed submodel is good for the system of tests. -/
theorem good_of_guesses (hm : Model V θ N) (hω : ZFSet.omega ∈ N) (h : Guesses C U N)
    (ht : ∀ x ∈ X, x ∈ N ↔ x ∈ K) : (guess C U X K).Good N := by
  refine ⟨fun _ _ _ ↦ ⟨0, fun _ _ _ _ ↦ ZFSet.notMem_empty _⟩, fun t htN hs k ↦ ?_, ht⟩
  have hne : ∃ a, a ∈ N := ⟨_, hω⟩
  have hf := isFunction_of_isFunc hs.func
  have hp (n : ℕ) : ZFSet.pair (zfNat n) (apply t (zfNat n)) ∈ t :=
    pair_apply_mem hf ((dom_eq_of_isFunc hs.func).symm ▸ zfNat_mem_omega n)
  have hS : ZFSet.sep (fun b ↦ ∃ n ∈ ZFSet.omega, ZFSet.pair n b ∈ t) grid ∈ N :=
    sep_mem_model hm (prod_in hm hω hω) (by bdef hne)
  have hv {n a : ℕ} (hb : ZFSet.pair (zfNat n) (zfNat a) ∈
      ZFSet.sep (fun b ↦ ∃ n ∈ ZFSet.omega, ZFSet.pair n b ∈ t) grid) :
      apply t (zfNat n) = ZFSet.pair (zfNat n) (zfNat a) ∧ a.unpair.2 ∈ C := by
    obtain ⟨-, i, hi, hit⟩ := ZFSet.mem_sep.mp hb
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
    have he := apply_eq_of_mem hf hit
    obtain ⟨b, hb, hc⟩ := mem_guessU.mp (hs.small i)
    obtain ⟨hn, ha⟩ := ZFSet.pair_inj.mp (he.symm.trans hb)
    obtain rfl := zfNat_injective hn
    obtain rfl := zfNat_injective ha
    exact ⟨he, hc⟩
  obtain ⟨n, hn, a, ha, hc⟩ := h _ hS ZFSet.sep_subset (fun n a ha ↦ (hv ha).2) (fun n ↦ by
    obtain ⟨a, ha, -⟩ := mem_guessU.mp (hs.small n)
    exact ⟨a, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega _, zfNat_mem_omega _⟩, _,
      zfNat_mem_omega n, ha ▸ hp n⟩⟩) k
  exact ⟨n, hn, (hv ha).1 ▸ mem_guessHit.mpr hc⟩

/-- A submodel which is good for the system of tests is guessed. -/
theorem guesses_of_good (hm : Model V θ N) (hω : ZFSet.omega ∈ N) (h : (guess C U X K).Good N) :
    Guesses C U N := by
  intro S hS hSg hSc hSt k
  have hne : ∃ a, a ∈ N := ⟨_, hω⟩
  have hg := prod_in hm hω hω
  obtain ⟨f, hf, hfS, hft, hfu⟩ := exists_uniformization hm hω hω hS
  have htN : ZFSet.sep (fun z ↦ ∃ b ∈ f, ∃ n ∈ ZFSet.omega, ∃ a ∈ ZFSet.omega,
      b = ZFSet.pair n a ∧ z = ZFSet.pair n b) (ZFSet.prod ZFSet.omega grid) ∈ N :=
    sep_mem_model hm (prod_in hm hω hg) (by bdef hne)
  generalize hte : ZFSet.sep (fun z ↦ ∃ b ∈ f, ∃ n ∈ ZFSet.omega, ∃ a ∈ ZFSet.omega,
      b = ZFSet.pair n a ∧ z = ZFSet.pair n b) (ZFSet.prod ZFSet.omega grid) = t at htN
  have hv {n : ℕ} {b : ZFSet.{u}} : ZFSet.pair (zfNat n) b ∈ t ↔ ∃ a : ℕ,
      b = ZFSet.pair (zfNat n) (zfNat a) ∧ b ∈ f := by
    rw [← hte, ZFSet.mem_sep]
    constructor
    · rintro ⟨-, b', hb, i, -, a, ha, rfl, he⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      obtain ⟨a, rfl⟩ := mem_omega_iff.mp ha
      exact ⟨a, rfl, hb⟩
    · rintro ⟨a, rfl, hb⟩
      exact ⟨ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega _, ZFSet.pair_mem_prod.mpr
        ⟨zfNat_mem_omega _, zfNat_mem_omega _⟩⟩, _, hb, _, zfNat_mem_omega _, _, zfNat_mem_omega _,
          rfl, rfl⟩
  have hfun : ZFSet.IsFunc ZFSet.omega grid t := by
    refine ⟨hte ▸ ZFSet.sep_subset, fun n hn ↦ ?_⟩
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    obtain ⟨a, ha⟩ := hSt n
    obtain ⟨y, hy, hyf⟩ := hft _ hn _ (zfNat_mem_omega a) ha
    obtain ⟨y, rfl⟩ := mem_omega_iff.mp hy
    refine ⟨_, hv.mpr ⟨y, rfl, hyf⟩, fun b hb ↦ ?_⟩
    obtain ⟨a', rfl, hb⟩ := hv.mp hb
    rw [hfu _ hn _ (zfNat_mem_omega a') _ hy hb hyf]
  have hap (n : ℕ) : ∃ a : ℕ, apply t (zfNat n) = ZFSet.pair (zfNat n) (zfNat a) ∧
      ZFSet.pair (zfNat n) (zfNat a) ∈ S := by
    obtain ⟨a, ha, hf⟩ := hv.mp (pair_apply_mem (isFunction_of_isFunc hfun)
      ((dom_eq_of_isFunc hfun).symm ▸ zfNat_mem_omega n))
    exact ⟨a, ha, ha ▸ hfS _ hf⟩
  obtain ⟨n, hn, hh⟩ := h.catch_ t htN ⟨hfun, fun n ↦ by
    obtain ⟨a, ha, haS⟩ := hap n
    exact mem_guessU.mpr ⟨a, ha, hSc n a haS⟩⟩ k
  obtain ⟨a, ha, haS⟩ := hap n
  exact ⟨n, hn, a, haS, mem_guessHit.mp (ha ▸ hh)⟩

end Model

/-! ### The one-step property -/

variable {M : CTM.{u}} {Q : ForcingPoset M.carrier} {z : ZFSet.{u}}

/-- Submodels contain a largest condition. -/
private theorem exists_top {θ N : ZFSet.{u}} (hm : Model M.carrier θ N) (hP : Q.P ∈ N)
    (hL : Q.le ∈ N) : ∃ o ∈ N, o ∈ Q.P ∧ ∀ p ∈ Q.P, ZFSet.pair p o ∈ Q.le := by
  have hne : ∃ a, a ∈ N := ⟨_, hP⟩
  obtain ⟨o, h1, h2⟩ := hm.pick (sep_mem_model hm hP
    (R := fun o ↦ ∀ p ∈ Q.P, ZFSet.pair p o ∈ Q.le) (by bdef hne))
      ⟨Q.one, ZFSet.mem_sep.mpr ⟨Q.one_mem_P, Q.le_one⟩⟩
  exact ⟨o, h1, ZFSet.mem_sep.mp h2⟩

/-- **Posets which keep the guess have the one-step property** for the corresponding system of
tests. -/
theorem oneStep_of_keepsGuess (hI : (guess C U X K).IsIn M.carrier)
    (h : KeepsGuess M C U X K Q z) : OneStep M (guess C U X K) Q z := by
  intro θ N D r g c n hθ hθr hθ1 hpow hN hPN hLN hzN hTN hG hDN hD hrN hgN hi hf
  have hm : Model M.carrier θ N := ⟨hθ, hθr, hθ1, hN⟩
  have hω : ZFSet.omega.{u} ∈ N :=
    elemSubmodel_omega_mem hm.mem hm.regular hm.omega hm.elem.2.2 ⟨_, hPN⟩
  have hne : ∃ a, a ∈ N := ⟨_, hω⟩
  have h0 : zfNat.{u} 0 ∈ N := elemSubmodel_omega_subset hm.mem hm.regular hm.omega hm.elem.2.2
    ⟨_, hPN⟩ (zfNat_mem_omega 0)
  have hr0 : apply r (zfNat 0) ∈ Q.P := apply_mem_codomain hi.func (zfNat_mem_omega 0)
  have hr0N : apply r (zfNat 0) ∈ N := by
    have hrf := isFunction_of_isFunc hi.func
    obtain ⟨t, htN, ht⟩ := hm.pick (hm.section_mem hPN hrN h0)
      ⟨_, ZFSet.mem_sep.mpr ⟨hr0, pair_apply_mem hrf
        ((dom_eq_of_isFunc hi.func).symm ▸ zfNat_mem_omega 0)⟩⟩
    rwa [apply_eq_of_mem hrf (ZFSet.mem_sep.mp ht).2]
  obtain ⟨q, hq, hqg, hqc⟩ := h θ N hm hpow hPN hLN hzN hG.trace (guesses_of_good hm hω hG) _ hr0
    hr0N
  obtain ⟨o, hoN, hoP, ho⟩ := exists_top hm hPN hLN
  let Q' := withOne Q o hoP ho
  have hT (t : ZFSet.{u}) (htN : t ∈ N)
      (ht : Table Q ZFSet.omega (guess C U X K).B (guess C U X K).U t) (u : ZFSet.{u})
      (hu : Q.Le u q) (k : ℕ) : ∃ u', Q.Le u' u ∧ ∃ n ≥ k, ∃ b ∈ (guess C U X K).hit,
        ZFSet.pair u' (ZFSet.pair (zfNat n) b) ∈ t := by
    have hEN : ZFSet.sep (fun y ↦ ∃ p ∈ Q.P, ∃ n ∈ ZFSet.omega, ∃ a ∈ ZFSet.omega, ∃ b ∈ grid,
        b = ZFSet.pair n a ∧ y = ZFSet.pair p b ∧ ZFSet.pair p (ZFSet.pair n b) ∈ t)
          (ZFSet.prod Q.P grid) ∈ N :=
      sep_mem_model hm (prod_in hm hPN (prod_in hm hω hω)) (by
        have := prod_in hm hω hω
        bdef hne)
    generalize hEe : ZFSet.sep (fun y ↦ ∃ p ∈ Q.P, ∃ n ∈ ZFSet.omega, ∃ a ∈ ZFSet.omega,
      ∃ b ∈ grid, b = ZFSet.pair n a ∧ y = ZFSet.pair p b ∧ ZFSet.pair p (ZFSet.pair n b) ∈ t)
          (ZFSet.prod Q.P grid) = E at hEN
    have hv {p n a : ZFSet.{u}} : ZFSet.pair p (ZFSet.pair n a) ∈ E ↔
        ZFSet.pair p (ZFSet.pair n (ZFSet.pair n a)) ∈ t := by
      rw [← hEe, ZFSet.mem_sep]
      constructor
      · rintro ⟨-, p', -, n', -, a', -, b, -, hb, he, h⟩
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hb
        exact h
      · intro h
        obtain ⟨h1, h2, h3⟩ := ht.mem h
        obtain ⟨hn, ha⟩ := ZFSet.pair_mem_prod.mp
          (show ZFSet.pair n a ∈ ZFSet.prod ZFSet.omega ZFSet.omega from h3)
        exact ⟨ZFSet.pair_mem_prod.mpr ⟨h1, h3⟩, p, h1, n, hn, a, ha, _, h3, rfl, rfl, h⟩
    have hE : Table Q ZFSet.omega ZFSet.omega (coloured C) E := by
      refine ⟨hEe ▸ ZFSet.sep_subset, fun h h' ↦ ?_, fun h h' ↦ ?_, fun {p x a} h ↦ ?_,
        fun p hp x hx ↦ ?_⟩
      · obtain ⟨n, -, a, -, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.pair_mem_prod.mp
          ((hEe ▸ ZFSet.sep_subset : E ⊆ _) h')).2
        exact hv.mpr (ht.down h (hv.mp h'))
      · exact (ZFSet.pair_inj.mp (ht.unique (hv.mp h) (hv.mp h'))).2
      · have h := ht.small (hv.mp h)
        obtain ⟨hx, -⟩ := pair_mem_pairSep.mp (guess_U ▸ h)
        obtain ⟨x, rfl⟩ := mem_omega_iff.mp hx
        obtain ⟨b, hb, hc⟩ := mem_guessU.mp h
        obtain rfl := (ZFSet.pair_inj.mp hb).2
        exact mem_coloured.mpr hc
      · obtain ⟨v, b, hvp, hvb⟩ := ht.dense p hp x hx
        obtain ⟨x, rfl⟩ := mem_omega_iff.mp hx
        obtain ⟨a, rfl, -⟩ := mem_guessU.mp (ht.small hvb)
        exact ⟨v, _, hvp, hv.mpr hvb⟩
    obtain ⟨v, hvu, n, hn, a, ha, hc⟩ := hqc E hEN hE u hu k
    exact ⟨v, hvu, n, hn, _, mem_guessHit.mpr hc, hv.mp ha⟩
  have hgood : GoodAt (guess C U X K) {(guess C U X K).W} Q' N q :=
    ⟨fun _ _ _ _ _ u hu ↦ ⟨u, .refl hu.mem_left, 0, fun _ _ _ _ _ _ _ _ ↦ ZFSet.notMem_empty _⟩,
      fun t htN ht ↦ hT t htN ⟨ht.sub, ht.down, ht.unique, ht.small, ht.dense⟩⟩
  have hR : ({(guess C U X K).W} : ZFSet.{u}) ∈ N := hm.finite_mem hTN.W
    ((Set.finite_singleton (guess C U X K).W).subset fun x hx ↦ ZFSet.mem_singleton.mp hx)
      fun x hx ↦ ZFSet.mem_singleton.mp hx ▸ hTN.W
  refine ⟨q, hq, hqg, fun G hGg hqG ↦ ⟨?_, fun _ _ _ _ _ _ _ _ ↦ ZFSet.notMem_empty _⟩⟩
  have hG' : IsGeneric Q' G := ⟨⟨hGg.subset, hGg.upward hGg.one_mem hoP (ho _ Q.one_mem_P),
    hGg.upward, hGg.directed⟩, hGg.meets_dense⟩
  have he : genericSubmodel Q' N G = genericSubmodel Q N G := ZFSet.ext fun x ↦
    (mem_genericSubmodel_iff Q' hG'.one_mem).trans (mem_genericSubmodel_iff Q hGg.one_mem).symm
  exact he ▸ goodR_singleton.mp (goodR_of_goodAt (P := Q') hm hpow ⟨hPN, hLN⟩ hoN hTN hI hR
    hG.trace hqg hgood hG' hqG)

end TopologyByExample.Forcing.ColouredGuess
