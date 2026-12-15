/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Examples.LargePowerSingularModel -- family certificate
public import TopologyByExample.Forcing.LargeCardinals.Supercompact

/-!
# Lower bounds on the countable power of ℵ_ω

A single family of sentences compares the set of ω-sequences in ℵ_ω with any
finite iterate of its cardinal successor. The ambient interpretation uses the
bijection between functions and their graphs.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Singular

open scoped Cardinal Ordinal

open ZFFormula

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- In the model, there are at least ℵ_(ω+n) sequences in ℵ_ω. -/
def CountablePowerIn (M : Set ZFSet.{u}) [TransitiveModel M] (n : ℕ) : Prop :=
  HasInjectionIn M ((cardSuccIn M)^[n] (alephOmegaIn M))
    (TransitiveModel.funsIn M ZFSet.omega (alephOmegaIn M))

theorem iter_cardSuccIn_mem {a : ZFSet.{u}} (ha : a ∈ M) (n : ℕ) :
    (cardSuccIn M)^[n] a ∈ M := by
  induction n with
  | zero => exact ha
  | succ n ih =>
    rw [Function.iterate_succ_apply']
    exact cardSuccIn_mem ih

/-- The zeroth variable is the nth cardinal successor of the ith. -/
def iterSuccF : ℕ → ℕ → ZFFormula
  | 0, i => .eq 0 i
  | n + 1, i => .ex (.and (iterSuccF n (i + 1)) (isCardSuccF 0 1))

theorem iterSuccF_freeBound (n i : ℕ) : (iterSuccF n i).freeBound = i + 1 := by
  induction n generalizing i with
  | zero =>
    rw [iterSuccF, freeBound]
    omega
  | succ n ih =>
    rw [iterSuccF, freeBound, freeBound, ih, show (isCardSuccF 0 1).freeBound = 2 from rfl]
    omega

theorem realize_iterSuccF (n : ℕ) {i : ℕ} {ρ : ℕ → ZFSet.{u}}
    (hi : ρ i ∈ M) (h : ρ 0 ∈ M) :
    Realize M (iterSuccF n i) ρ ↔ ρ 0 = (cardSuccIn M)^[n] (ρ i) := by
  induction n generalizing i ρ with
  | zero => rfl
  | succ n ih =>
    rw [iterSuccF, realize_ex, Function.iterate_succ_apply']
    constructor
    · rintro ⟨k, hk, he, hs⟩
      rw [ih (by simpa using hi) hk] at he
      rw [realize_isCardSuccF hk (by simpa using h)] at hs
      simp only [envCons_zero, envCons_succ] at he hs
      exact hs.trans (congrArg (cardSuccIn M) he)
    · intro he
      have hk := iter_cardSuccIn_mem hi n
      refine ⟨_, hk, (ih (by simpa using hi) hk).mpr rfl, ?_⟩
      exact (realize_isCardSuccF hk (by simpa using h)).mpr he

/-- A sentence comparing the countable power of ℵ_ω with ℵ_(ω+n). -/
def countablePowerSentence (n : ℕ) : ZFFormula :=
  .ex (.and (isOmega 0)
    (.ex (.and (isAlephOmegaF 1 0)
      (.ex (.and (isFunsInF 2 1 0)
        (.ex (.and (iterSuccF n 2) (hasInjectionF 0 1))))))))

theorem isSentence_countablePowerSentence (n : ℕ) :
    (countablePowerSentence n).IsSentence := by
  simp only [IsSentence, countablePowerSentence, freeBound, iterSuccF_freeBound]
  rfl

theorem satisfies_countablePowerSentence_iff (n : ℕ) :
    Satisfies M (countablePowerSentence n) ↔ CountablePowerIn M n := by
  have hT := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hA : alephOmegaIn M ∈ M := alephOmegaIn_mem
  have hF := TransitiveModel.funsIn_mem hW hA
  have hK := iter_cardSuccIn_mem hA n
  unfold Satisfies countablePowerSentence CountablePowerIn
  constructor
  · rintro ⟨w, hwM, hw, a, haM, ha, f, hfM, hf, k, hkM, hk, hinj⟩
    rw [realize_isOmega_iff hT hwM] at hw
    simp only [envCons_zero] at hw
    subst w
    rw [realize_isAlephOmegaF rfl haM] at ha
    simp only [envCons_zero] at ha
    subst a
    rw [realize_isFunsInF (by simpa using hW) (by simpa using hA) hfM] at hf
    simp only [envCons_zero, envCons_succ] at hf
    subst f
    rw [realize_iterSuccF n (by simpa using hA) hkM] at hk
    simp only [envCons_zero, envCons_succ] at hk
    subst k
    rw [realize_hasInjectionF hT hK (by simpa using hF)] at hinj
    exact hinj
  · intro hinj
    refine ⟨_, hW, (realize_isOmega_iff hT hW).mpr rfl,
      _, hA, (realize_isAlephOmegaF rfl hA).mpr rfl,
      _, hF, (realize_isFunsInF (by simpa using hW) (by simpa using hA) hF).mpr rfl,
      _, hK, (realize_iterSuccF n (by simpa using hA) hK).mpr rfl, ?_⟩
    exact (realize_hasInjectionF hT hK (by simpa using hF)).mpr hinj

/-- The full universe contains the graph of every function between two sets. -/
theorem card_funsIn_univ (a b : ZFSet.{u}) :
    (TransitiveModel.funsIn Set.univ a b).card = b.card ^ a.card := by
  have h {f : ZFSet.{u}} : f ∈ TransitiveModel.funsIn Set.univ a b ↔ ZFSet.IsFunc a b f :=
    (TransitiveModel.mem_funsIn (Set.mem_univ a) (Set.mem_univ b)).trans
      (and_iff_right (Set.mem_univ _))
  let e : TransitiveModel.funsIn Set.univ a b ≃ (a → b) :=
    { toFun := fun f x ↦ ⟨apply f.val x.val, apply_mem_codomain
        (h.mp f.property) x.property⟩
      invFun := fun g ↦ ⟨funGraph a (fun x ↦ (g x).val),
        h.mpr (isFunc_funGraph fun x ↦ (g x).property)⟩
      left_inv := fun f ↦ Subtype.ext (funGraph_apply_eq (h.mp f.property))
      right_inv := fun g ↦ funext fun x ↦ Subtype.ext (apply_funGraph _ x.property) }
  rw [← Cardinal.lift_inj.{u, u + 1}, ← ZFSet.cardinalMk_coe_sort,
    Cardinal.mk_congr e, ← Cardinal.power_def, ZFSet.cardinalMk_coe_sort,
    ZFSet.cardinalMk_coe_sort, Cardinal.lift_power]

theorem card_iter_cardSuccIn_univ (n : ℕ) (a : ZFSet.{u}) :
    ((cardSuccIn Set.univ)^[n] a).card = Order.succ^[n] a.card := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [Function.iterate_succ_apply', Function.iterate_succ_apply',
      cardSuccIn_univ, Ordinal.card_toZFSet, Cardinal.card_ord, ih]

theorem satisfies_countablePowerSentence_univ_iff (n : ℕ) :
    Satisfies (Set.univ : Set ZFSet.{u}) (countablePowerSentence (n + 1)) ↔
      Order.succ^[n] (Cardinal.aleph.{u} ω) < (Cardinal.aleph.{u} ω) ^ ℵ₀ := by
  rw [satisfies_countablePowerSentence_iff, CountablePowerIn, hasInjectionIn_univ_iff,
    card_funsIn_univ, card_iter_cardSuccIn_univ, card_alephOmegaIn_univ,
    card_omega, Function.iterate_succ_apply', Order.succ_le_iff]

end TopologyByExample.Forcing.Singular
