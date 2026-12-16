/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.Examples.CountablyClosedAndCardinals
public import TopologyByExample.Forcing.Examples.PFAModel
public import TopologyByExample.Forcing.Layer021
public import TopologyByExample.Forcing.Layer022
public import TopologyByExample.Forcing.Layer023

/-!
# `TopologyByExample.Forcing.Layer024`

Sparse DAG bundle of 5 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Forcing.Examples.JointChain
section _Consolidated_001

/-!
# A chain meeting ω₂ many dense requirements

Take a bound for all preceding conditions, raise its height by one,
then meet the next requirement. Strictly increasing heights ensure the
lower-bound lemma applies at every stage. No condition bounding the
entire chain is needed.

The recursion adapts the one for `exists_strict_kappa_chain` in
`HigherSouslinGCH`, written by Gemini (Google's AI model).

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

/-- Inside the model, meet a definable sequence of dense requirements
below `r` by a descending sequence of length ω₂. -/
theorem exists_aleph2_chain {M : Set ZFSet.{u}} [TransitiveModel M]
    (hGCH : GCHIn M) {κ r : ZFSet.{u}} (hκM : κ ∈ M) (hκReg : IsRegularCardinalIn M κ)
    (hWκLt : ZFSet.omega.{u} ∈ κ)
    (hr : r ∈ (higherSouslinPoset M hκM hκReg.1 (hκReg.1.1.isTransitive _ hWκLt)).P)
    {Good : ZFSet.{u} → ZFSet.{u} → Prop} (hGoodDef : Definable2 M Good)
    (hGoodEx : let P := higherSouslinPoset M hκM hκReg.1 (hκReg.1.1.isTransitive _ hWκLt)
      ∀ ξ ∈ aleph2In M, ∀ p ∈ P.P, P.Le p r → ∃ q ∈ P.P, P.Le q p ∧ Good ξ q) :
    let P := higherSouslinPoset M hκM hκReg.1 (hκReg.1.1.isTransitive _ hWκLt)
    ∃ c, IsDecreasingChain hκM hκReg.1 (hκReg.1.1.isTransitive _ hWκLt) (aleph2In M) c ∧
      ∀ ξ ∈ aleph2In M, P.Le (apply c ξ) r ∧ Good ξ (apply c ξ) := by
  have hT := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hWκ : ZFSet.omega.{u} ⊆ κ := hκReg.1.1.isTransitive _ hWκLt
  let P := higherSouslinPoset M hκM hκReg.1 hWκ
  let κp := cardSuccIn M κ
  let trees := TransitiveModel.powersetIn M (binSeqsLtIn M κp)
  have hκpM : κp ∈ M := cardSuccIn_mem hκM
  have hBinM := binSeqsLtIn_mem hκpM
  have hTrees : trees ∈ M := TransitiveModel.powersetIn_mem hBinM
  have hrM : r ∈ M := hT P.P_mem hr
  let Step : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop := fun ξ c q =>
    P.Le q r ∧
    (∀ η ∈ ξ, ∀ p ∈ P.P, ZFSet.pair η p ∈ c → P.Le q p) ∧
    (∀ η ∈ ξ, ∀ p ∈ P.P, ZFSet.pair η p ∈ c →
      ∃ α ∈ κp, ∃ t ∈ trees, ∃ β ∈ κp, ∃ u ∈ trees,
        p = ZFSet.pair α t ∧ q = ZFSet.pair β u ∧ α ∈ β) ∧
    Good ξ q
  have hStepDef : Definable3 M Step := by
    have hP1 : DefinablePred M (fun ρ => P.Le (ρ 2) r) :=
      (((Delta0Pred.pair_mem_const hT hNe P.le_mem 1 0).spec hrM).reindex
        (fun | 0 => 2 | n => n)).toDefinable.of_iff fun _ _ => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ, ForcingPoset.Le]
    have hP2 : DefinablePred M (fun ρ =>
        ∀ η ∈ ρ 0, ∀ p ∈ P.P, ZFSet.pair η p ∈ ρ 1 → P.Le (ρ 2) p) :=
      (Delta0Pred.ball hT 0 (Delta0Pred.ball_const hT P.P_mem
        ((Delta0Pred.pair_mem hT hNe 1 0 3).imp
          (Delta0Pred.pair_mem_const hT hNe P.le_mem 4 0)))).toDefinable.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, ForcingPoset.Le]
    have hP3 : DefinablePred M (fun ρ =>
        ∀ η ∈ ρ 0, ∀ p ∈ P.P, ZFSet.pair η p ∈ ρ 1 →
          ∃ α ∈ κp, ∃ t ∈ trees, ∃ β ∈ κp, ∃ u ∈ trees,
            p = ZFSet.pair α t ∧ ρ 2 = ZFSet.pair β u ∧ α ∈ β) :=
      (Delta0Pred.ball hT 0 (Delta0Pred.ball_const hT P.P_mem
        ((Delta0Pred.pair_mem hT hNe 1 0 3).imp
          (Delta0Pred.bex_const hT hκpM (Delta0Pred.bex_const hT hTrees
            (Delta0Pred.bex_const hT hκpM (Delta0Pred.bex_const hT hTrees
              ((Delta0Pred.isPair hT hNe 3 2 4).and
                ((Delta0Pred.isPair hT hNe 1 0 8).and
                  (Delta0Pred.mem hNe 3 1)))))))))).toDefinable.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ]
    have hP4 : DefinablePred M (fun ρ => Good (ρ 0) (ρ 2)) :=
      (hGoodDef.reindex (fun | 1 => 2 | n => n)).of_iff fun _ _ => Iff.rfl
    exact (hP1.and (hP2.and (hP3.and hP4))).of_iff fun _ _ => Iff.rfl
  have hStepEx : ∀ ξ ∈ aleph2In M, ∀ c ∈ M, ZFSet.IsFunc ξ P.P c →
      (∀ η ∈ ξ, Step η (restrict c η) (apply c η)) → ∃ q ∈ P.P, Step ξ c q := by
    intro ξ hξ c hcM hcFunc hcPrev
    have hprev (a) (ha : a ∈ ξ) (b) (hab : a ∈ b) :
        ZFSet.pair a (apply c a) ∈ restrict c b :=
      pair_mem_restrict.mpr ⟨pair_apply_mem (isFunction_of_isFunc hcFunc)
        ((dom_eq_of_isFunc hcFunc).symm ▸ ha), hab⟩
    have hcDec : IsDecreasingChain hκM hκReg.1 hWκ ξ c :=
      ⟨hcM, hcFunc, fun a ha b hb hab => (hcPrev b hb).2.1 a hab _
        (apply_mem_codomain hcFunc ha) (hprev a ha b hab)⟩
    have hStrict : ∀ a ∈ ξ, ∀ b ∈ ξ, a ∈ b → ∀ α t β u,
        apply c a = ZFSet.pair α t → apply c b = ZFSet.pair β u → α ∈ β := by
      intro a ha b hb hab α t β u hat hbu
      obtain ⟨_, _, _, _, _, _, _, _, h1, h2, hlt⟩ := (hcPrev b hb).2.2.1 a hab _
        (apply_mem_codomain hcFunc ha) (hprev a ha b hab)
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hat.symm.trans h1)
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hbu.symm.trans h2)
      exact hlt
    have hbound : ∃ p ∈ P.P, P.Le p r ∧ ∀ a ∈ ξ, P.Le p (apply c a) := by
      by_cases hne : ∃ a, a ∈ ξ
      · obtain ⟨a, ha⟩ := hne
        obtain ⟨p, hp, hle⟩ := exists_lt_aleph2_lower_bound hGCH hκM hκReg hWκLt hξ hcDec hStrict
        exact ⟨p, hp, P.le_trans (hle a ha) (hcPrev a ha).1, hle⟩
      · exact ⟨r, hr, P.le_refl _ hr, fun a ha => (hne ⟨a, ha⟩).elim⟩
    obtain ⟨p, hp, hpr, hle⟩ := hbound
    obtain ⟨α, t, rfl, hC⟩ := (mem_higherSouslinPoset_iff hκM hκReg.1 hWκ).mp hp
    obtain ⟨t', _, hC', hstep⟩ := exists_step_ext hκM hκReg.1 hWκ hC
    have hnew : ZFSet.pair (zfSucc α) t' ∈ P.P :=
      (mem_higherSouslinPoset_iff hκM hκReg.1 hWκ).mpr ⟨_, _, rfl, hC'⟩
    obtain ⟨q, hq, hqle, hGood⟩ := hGoodEx ξ hξ _ hnew (P.le_trans hstep hpr)
    refine ⟨q, hq, P.le_trans hqle (P.le_trans hstep hpr), ?_, ?_, hGood⟩
    · intro a ha p _ hap
      rw [← apply_eq_of_mem (isFunction_of_isFunc hcFunc) hap]
      exact P.le_trans hqle (P.le_trans hstep (hle a ha))
    · intro a ha p hp hap
      obtain ⟨γ, v, rfl, hCp⟩ := (mem_higherSouslinPoset_iff hκM hκReg.1 hWκ).mp hp
      obtain ⟨β, u, rfl, hCq⟩ := (mem_higherSouslinPoset_iff hκM hκReg.1 hWκ).mp hq
      have hle' := hle a ha
      rw [apply_eq_of_mem (isFunction_of_isFunc hcFunc) hap, le_higherSouslinPoset_iff] at hle'
      rw [le_higherSouslinPoset_iff] at hqle
      have hγα : γ ⊆ α := hle'.2.2.1
      have hγ : γ ∈ zfSucc α := by
        rcases ZFSet.IsOrdinal.mem_trichotomous
            ((isOrdinal_cardSuccIn hκM).mem hCp.1) ((isOrdinal_cardSuccIn hκM).mem hC.1)
            with hlt | heq | hgt
        · exact mem_zfSucc.mpr (Or.inr hlt)
        · exact mem_zfSucc.mpr (Or.inl heq)
        · exact (ZFSet.mem_irrefl _ (hγα hgt)).elim
      exact ⟨γ, hCp.1, v, (TransitiveModel.mem_powersetIn hBinM).mpr ⟨hCp.2.1, hCp.2.2.1⟩,
        β, hCq.1, u, (TransitiveModel.mem_powersetIn hBinM).mpr ⟨hCq.2.1, hCq.2.2.1⟩,
        rfl, rfl, hqle.2.2.1 hγ⟩
  obtain ⟨c, hcIn, hcStep⟩ := exists_ord_seq_of_step aleph2In_mem isOrdinal_aleph2In
    P.P_mem hr hStepDef hStepEx
  obtain ⟨hcM, hcFunc⟩ := (TransitiveModel.mem_funsIn aleph2In_mem P.P_mem).mp hcIn
  refine ⟨c, ⟨hcM, hcFunc, fun a ha b hb hab => ?_⟩,
    fun ξ hξ => ⟨(hcStep ξ hξ).1, (hcStep ξ hξ).2.2.2⟩⟩
  exact (hcStep b hb).2.1 a hab _ (apply_mem_codomain hcFunc ha)
    (pair_mem_restrict.mpr ⟨pair_apply_mem (isFunction_of_isFunc hcFunc)
      ((dom_eq_of_isFunc hcFunc).symm ▸ ha), hab⟩)

assert_standard_axioms exists_aleph2_chain

end TopologyByExample.Forcing

end
end _Consolidated_001

-- Source: TopologyByExample.Forcing.Examples.LargePowerCertificate
section _Consolidated_002

/-!
# Two simultaneous gaps

Start with CH and a large power set of the continuum. Add ℵ₇ Cohen reals.
The previous injection from ℵ_ω into the second power set of ω remains
an injection, and ccc preserves its domain. Thus the final model has
continuum ℵ₇ and at least ℵ_ω subsets of the reals.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open scoped Cardinal Ordinal

universe u

namespace TopologyByExample.Forcing

open ZFFormula

private theorem powers_mono {M N : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel N]
    (h : M ⊆ N) {x y : ZFSet.{u}} (hx : x ∈ M) (hy : y ∈ N) (he : x ⊆ y) :
    TransitiveModel.powersetIn M x ⊆ TransitiveModel.powersetIn N y := by
  intro a ha
  obtain ⟨hm, hs⟩ := (TransitiveModel.mem_powersetIn hx).mp ha
  exact (TransitiveModel.mem_powersetIn hy).mpr ⟨h hm, fun _ he' ↦ he (hs he')⟩

/-- Every ccc extension preserves this lower bound on the size of the
power set of the continuum. -/
theorem ccc_preserves_powerContinuumGeAlephOmega (M : CTM.{u})
    (P : ForcingPoset M.carrier) (hccc : HasCCC M.carrier P)
    {G : Set ZFSet.{u}} (hG : IsGeneric P G) (hp : PowerContinuumGeAlephOmegaIn M.carrier) :
    PowerContinuumGeAlephOmegaIn (M.extend P hG).carrier := by
  let N := (M.extend P hG).carrier
  have : TransitiveModel M.carrier := M.model
  have : TransitiveModel N := (M.extend P hG).model
  have hMN : M.carrier ⊆ N := subset_genericExtension P hG.one_mem
  have hw := TransitiveModel.omega_mem (M := M.carrier)
  have hw' := TransitiveModel.omega_mem (M := N)
  have hpw := TransitiveModel.powersetIn_mem hw
  have hpw' := TransitiveModel.powersetIn_mem hw'
  have hsub := powers_mono hMN hpw hpw' (powers_mono hMN hw hw' (fun _ ha ↦ ha))
  obtain ⟨f, hfM, hf⟩ := hp
  unfold PowerContinuumGeAlephOmegaIn
  rw [ccc_alephOmegaIn_eq M P hccc hG]
  exact hasInjectionIn_trans (hMN alephOmegaIn_mem) (hMN (TransitiveModel.powersetIn_mem hpw))
    (TransitiveModel.powersetIn_mem hpw') ⟨f, hMN hfM, hf⟩
    (hasInjectionIn_of_subset (hMN (TransitiveModel.powersetIn_mem hpw)) hsub)

/-- Both statements hold in a single countable transitive model. -/
theorem exists_ctm_two_gaps :
    ∃ N : CTM.{u}, Satisfies N.carrier (continuumAtSentence 7) ∧
      Satisfies N.carrier powerContinuumGeAlephOmegaSentence := by
  obtain ⟨M, hCH, _, hp, _⟩ := exists_ctm_model5a_ch_large_power.{u}
  let P := cohenPoset M.carrier (alephNatIn M.carrier 7) (alephNatIn_mem 7)
  have hc : HasCCC M.carrier P := cohenPoset_hasCCC (M := M.carrier) (alephNatIn_mem 7)
  obtain ⟨G, hG, _⟩ := exists_generic M P P.one_mem_P
  exact ⟨M.extend P hG, (satisfies_continuumAtSentence_iff 7).mpr
    (cohenPoset_aleph7_continuumEqAleph7_of_ch M hCH hG),
    satisfies_powerContinuumGeAlephOmegaSentence_iff.mpr
      (ccc_preserves_powerContinuumGeAlephOmega M P hc hG hp)⟩

/-- Faithful certificate for two simultaneous gaps in the power function. -/
def twoGapsConsistentWithZFC :
    ConsistentWithZFC ((𝔠 : Cardinal.{0}) = Cardinal.aleph 7 ∧
      Cardinal.aleph.{0} ω ≤ 2 ^ (𝔠 : Cardinal.{0})) where
  sentence := (continuumAtSentence 7).and powerContinuumGeAlephOmegaSentence
  isSentence := rfl
  faithful := and_congr (satisfies_continuumAtSentence_univ_iff 7)
    satisfies_powerContinuumGeAlephOmegaSentence_univ_iff
  model := exists_ctm_two_gaps.{0}

assert_standard_axioms ccc_preserves_powerContinuumGeAlephOmega
assert_standard_axioms twoGapsConsistentWithZFC

end TopologyByExample.Forcing

end
end _Consolidated_002

-- Source: TopologyByExample.Forcing.Examples.LargePowerPlateauModel
section _Consolidated_003

/-!
# A large power set of ℵ₁ with continuum ℵ₇

Start in a model of CH with at least ℵ_ω subsets of the reals. By CH,
this gives at least ℵ_ω subsets of ℵ₁. Adding ℵ₇ Cohen reals preserves
both ℵ₁ and ℵ_ω, so the old subsets still give the lower bound.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open scoped Cardinal Ordinal

universe u

namespace TopologyByExample.Forcing

open ZFFormula

/-- In the model there are at least ℵ_ω subsets of ℵ₁. -/
def PowerAleph1GeAlephOmegaIn (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  HasInjectionIn M (alephOmegaIn M) (TransitiveModel.powersetIn M (aleph1In M))

/-- The sentence comparing ℵ_ω with the power set of ℵ₁. -/
def powerAleph1GeAlephOmegaSentence : ZFFormula :=
  .ex (.and (isOmega 0)
    (.ex (.and (isCardSuccF 1 0)
      (.ex (.and (isPowersetF 1 0)
        (.ex (.and (isAlephOmegaF 3 0) (hasInjectionF 0 1))))))))

theorem isSentence_powerAleph1GeAlephOmegaSentence :
    powerAleph1GeAlephOmegaSentence.IsSentence := rfl

theorem satisfies_powerAleph1GeAlephOmegaSentence_iff {M : Set ZFSet.{u}}
    [TransitiveModel M] :
    Satisfies M powerAleph1GeAlephOmegaSentence ↔ PowerAleph1GeAlephOmegaIn M := by
  have hT := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h1 : aleph1In M ∈ M := aleph1In_mem
  have hP := TransitiveModel.powersetIn_mem h1
  unfold Satisfies powerAleph1GeAlephOmegaSentence PowerAleph1GeAlephOmegaIn
  constructor
  · rintro ⟨w, hwM, hw, a, haM, ha, P, hPM, hpow, b, hbM, hb, hinj⟩
    rw [realize_isOmega_iff hT hwM] at hw
    simp only [envCons_zero] at hw
    subst w
    rw [realize_isCardSuccF_omega rfl haM] at ha
    simp only [envCons_zero] at ha
    subst a
    rw [realize_isPowersetF (by simpa using h1) hPM] at hpow
    simp only [envCons_zero, envCons_succ] at hpow
    subst P
    rw [realize_isAlephOmegaF rfl hbM] at hb
    simp only [envCons_zero] at hb
    subst b
    rw [realize_hasInjectionF hT hbM (by simpa using hP)] at hinj
    exact hinj
  · intro hinj
    refine ⟨ZFSet.omega, hW, (realize_isOmega_iff hT hW).mpr rfl,
      aleph1In M, h1, (realize_isCardSuccF_omega rfl h1).mpr rfl,
      TransitiveModel.powersetIn M (aleph1In M), hP,
      (realize_isPowersetF (by simpa using h1) hP).mpr rfl,
      alephOmegaIn M, alephOmegaIn_mem, (realize_isAlephOmegaF rfl alephOmegaIn_mem).mpr rfl, ?_⟩
    exact (realize_hasInjectionF hT alephOmegaIn_mem (by simpa using hP)).mpr hinj

theorem satisfies_powerAleph1GeAlephOmegaSentence_univ_iff :
    Satisfies (Set.univ : Set ZFSet.{0}) powerAleph1GeAlephOmegaSentence ↔
      Cardinal.aleph.{0} ω ≤ 2 ^ (ℵ₁ : Cardinal.{0}) := by
  rw [satisfies_powerAleph1GeAlephOmegaSentence_iff, PowerAleph1GeAlephOmegaIn,
    hasInjectionIn_univ_iff, powersetIn_univ, ZFSet.card_powerset, card_aleph1In_univ,
    card_alephOmegaIn_univ]

/-- Injections between old sets remain injections in larger transitive models. -/
theorem HasInjectionIn.in_larger_model {M N : Set ZFSet.{u}} {a b : ZFSet.{u}}
    (h : HasInjectionIn M a b) (hMN : M ⊆ N) : HasInjectionIn N a b := by
  obtain ⟨f, hf, hinj⟩ := h
  exact ⟨f, hMN hf, hinj⟩

/-- An old power set injects into the power set computed in a larger model. -/
theorem hasInjectionIn_old_powerset {M N : Set ZFSet.{u}} [TransitiveModel M]
    [TransitiveModel N] (hMN : M ⊆ N) {a : ZFSet.{u}} (ha : a ∈ M) :
    HasInjectionIn N (TransitiveModel.powersetIn M a) (TransitiveModel.powersetIn N a) := by
  refine hasInjectionIn_of_subset (hMN (TransitiveModel.powersetIn_mem ha)) fun b hb ↦ ?_
  obtain ⟨hbM, hba⟩ := (TransitiveModel.mem_powersetIn ha).mp hb
  exact (TransitiveModel.mem_powersetIn (hMN ha)).mpr ⟨hMN hbM, hba⟩

/-- The lower bound at ℵ₁ persists under ccc forcing. -/
theorem ccc_preserves_powerAleph1GeAlephOmega (M : CTM.{u}) (P : ForcingPoset M.carrier)
    (hccc : HasCCC M.carrier P) {G : Set ZFSet.{u}} (hG : IsGeneric P G)
    (hp : PowerAleph1GeAlephOmegaIn M.carrier) :
    PowerAleph1GeAlephOmegaIn (M.extend P hG).carrier := by
  have hMN : M.carrier ⊆ (M.extend P hG).carrier := subset_genericExtension P hG.one_mem
  unfold PowerAleph1GeAlephOmegaIn at *
  rw [ccc_alephOmegaIn_eq M P hccc hG, ccc_aleph1In_eq M P hccc hG]
  exact hasInjectionIn_trans (hMN alephOmegaIn_mem)
    (hMN (TransitiveModel.powersetIn_mem aleph1In_mem))
    (TransitiveModel.powersetIn_mem (hMN aleph1In_mem)) (hp.in_larger_model hMN)
    (hasInjectionIn_old_powerset hMN aleph1In_mem)

/-- A single model with continuum ℵ₇ and at least ℵ_ω subsets of ℵ₁. -/
theorem exists_ctm_two_gaps_at_aleph_one :
    ∃ N : CTM.{u}, Satisfies N.carrier (continuumAtSentence 7) ∧
      Satisfies N.carrier powerAleph1GeAlephOmegaSentence := by
  obtain ⟨M, hCH, _, hp, _⟩ := exists_ctm_model5a_ch_large_power.{u}
  have hw := TransitiveModel.omega_mem (M := M.carrier)
  have hP := TransitiveModel.powersetIn_mem hw
  have hp₁ : PowerAleph1GeAlephOmegaIn M.carrier :=
    hasInjectionIn_trans alephOmegaIn_mem (TransitiveModel.powersetIn_mem hP)
      (TransitiveModel.powersetIn_mem aleph1In_mem) hp
      (hasInjectionIn_powersetIn_of_hasInjectionIn hP aleph1In_mem hCH)
  let P := cohenPoset M.carrier (alephNatIn M.carrier 7) (alephNatIn_mem 7)
  have hc : HasCCC M.carrier P := cohenPoset_hasCCC (M := M.carrier) (alephNatIn_mem 7)
  obtain ⟨G, hG, _⟩ := exists_generic M P P.one_mem_P
  exact ⟨M.extend P hG, (satisfies_continuumAtSentence_iff 7).mpr
    (cohenPoset_aleph7_continuumEqAleph7_of_ch M hCH hG),
    satisfies_powerAleph1GeAlephOmegaSentence_iff.mpr
      (ccc_preserves_powerAleph1GeAlephOmega M P hc hG hp₁)⟩

/-- Faithful consistency certificate for the lower bound at ℵ₁. -/
def twoGapsAtAlephOneConsistentWithZFC :
    ConsistentWithZFC ((𝔠 : Cardinal.{0}) = Cardinal.aleph 7 ∧
      Cardinal.aleph.{0} ω ≤ 2 ^ (ℵ₁ : Cardinal.{0})) where
  sentence := (continuumAtSentence 7).and powerAleph1GeAlephOmegaSentence
  isSentence := rfl
  faithful := and_congr (satisfies_continuumAtSentence_univ_iff 7)
    satisfies_powerAleph1GeAlephOmegaSentence_univ_iff
  model := exists_ctm_two_gaps_at_aleph_one.{0}

assert_standard_axioms twoGapsAtAlephOneConsistentWithZFC

end TopologyByExample.Forcing

end
end _Consolidated_003

-- Source: TopologyByExample.Forcing.Examples.PFAImpliesOCA
section _Consolidated_004

/-!
# `PFA` implies the full Open Coloring Axiom inside a countable transitive model

`pfaIn_implies_ocaAleph1In` (in `PFAModel`) proves Todorčević's theorem `PFA → OCA` inside a
countable transitive model `M` for sets `X ⊆ ω^ω` of size at most `ℵ₁`: it collapses `𝒫(ω)` to
`ω₁` by the `σ`-closed poset `collapsePoset`, builds in the extension (where `CH` holds) a ccc poset
of finite `K₀`-homogeneous subsets of `X`, and applies `PFA` in `M` to the two-step iteration. The
size restriction enters only through a ground-model injection `X → ω₁` used to index the
`ℵ₁` dense sets.

This file removes the restriction. After the collapse, `X ⊆ ω^ω` has size at most `ℵ₁` in every
generic extension, because `CH` holds there; a name `Ė` for an injection `X → ω₁` in the extension
replaces the ground injection. The ccc poset, its density property and the name `Ė` are mixed
along one maximal antichain into a single `ForcedPosetData`. The dense sets ask a condition to
decide that some point of the generic homogeneous set has `Ė`-value at least `γ`, and the
extracted homogeneous set is uncountable because two compatible conditions cannot force different
values of `Ė` at the same point.

## Main results

* `ZFFormula.ocaInjF`, `ZFFormula.ocaGoodPosetNamedF`: the first-order description of the forced
  poset together with the named function `X → ω₁`.
* `collapsePoset_oca_namedForcedPosetData`: the forced poset over `collapsePoset` and the name `Ė`.
* `oca_twoStep_named_dense_family`: the `ℵ₁` dense subsets of the two-step iteration.
* `pfaIn_implies_ocaIn`: `PFAIn M → OCAIn M` for every countable transitive model `M`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

section PFAImpliesOCA

/-! ### Auxiliary facts -/

/-- Every countable subset of `aleph1In M` is bounded below `aleph1In M`. -/
theorem exists_mem_aleph1In_forall_mem_of_isCountableIn {M : Set ZFSet.{u}} [TransitiveModel M]
    {S : ZFSet.{u}} (hSM : S ∈ M) (hSSub : S ⊆ aleph1In M) (hSCnt : IsCountableIn M S) :
    ∃ γ ∈ aleph1In M, ∀ α ∈ S, α ∈ γ := by
  have h1M : aleph1In M ∈ M := aleph1In_mem
  let u := ZFSet.sUnion S
  have huM : u ∈ M := TransitiveModel.sUnion_mem hSM
  have huOrd : ZFSet.IsOrdinal u :=
    isOrdinal_sUnion fun α hα => isOrdinal_aleph1In.mem (hSSub hα)
  have huCnt : IsCountableIn M u :=
    isCountableIn_sUnion_of_isCountableIn hSM hSCnt
      fun α hα => isCountableIn_of_mem_aleph1In (hSSub hα)
  have hu1 : u ∈ aleph1In M := by
    rcases ZFSet.IsOrdinal.mem_trichotomous huOrd (isOrdinal_aleph1In (M := M)) with
        hlt | hEq | hgt
    · exact hlt
    · exact (not_isCountableIn_aleph1In (hEq ▸ huCnt)).elim
    · exact (not_isCountableIn_aleph1In (isCountableIn_of_subset h1M huM
        (fun _ hz => huOrd.isTransitive.mem_trans hz hgt) huCnt)).elim
  have hSucc : insert u u ∈ aleph1In M := (isLimitOrdinal_aleph1In (M := M)).2.2 u hu1
  refine ⟨insert u u, hSucc, fun α hαS => ?_⟩
  have hαLe : α ⊆ u := fun z hz => ZFSet.mem_sUnion.mpr ⟨α, hαS, hz⟩
  rcases ZFSet.IsOrdinal.mem_trichotomous
      ((isOrdinal_aleph1In (M := M)).mem (hSSub hαS)) huOrd with hlt | rfl | hgt
  · exact ZFSet.mem_insert_of_mem _ hlt
  · exact ZFSet.mem_insert _ _
  · exact (ZFSet.mem_irrefl u (hαLe hgt)).elim

/-- Under `CH`, every subset of `ω^ω` in `M` injects into `ω₁` inside `M`. -/
theorem hasInjectionIn_aleph1In_of_chIn {M : Set ZFSet.{u}} [TransitiveModel M] (hCH : CHIn M)
    {X : ZFSet.{u}} (hXM : X ∈ M)
    (hXSub : X ⊆ TransitiveModel.funsIn M ZFSet.omega.{u} ZFSet.omega.{u}) :
    HasInjectionIn M X (aleph1In M) := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have hSub : X ⊆ TransitiveModel.funsIn M ZFSet.omega.{u} (aleph1In M) := fun f hf => by
    obtain ⟨hfM, hfF⟩ := (TransitiveModel.mem_funsIn hW hW).mp (hXSub hf)
    refine (TransitiveModel.mem_funsIn hW h1M).mpr ⟨hfM, fun z hz => ?_, hfF.2⟩
    obtain ⟨n, hn, m, hm, rfl⟩ := ZFSet.mem_prod.mp (hfF.1 hz)
    exact ZFSet.pair_mem_prod.mpr ⟨hn, omega_subset_aleph1In hm⟩
  exact hasInjectionIn_trans hXM (TransitiveModel.funsIn_mem hW h1M) h1M
    (hasInjectionIn_of_subset hXM hSub) (hasInjectionIn_funsIn_omega_aleph1_of_ch hCH)

/-- The singleton of a point of `X` is a finite subset of `X`. -/
theorem singleton_mem_ocaFinSubsetsIn {M : Set ZFSet.{u}} [TransitiveModel M] {X x : ZFSet.{u}}
    (hXM : X ∈ M) (hx : x ∈ X) : ({x} : ZFSet.{u}) ∈ ocaFinSubsetsIn M X := by
  have hxM : x ∈ M := TransitiveModel.trans hXM hx
  refine (mem_ocaFinSubsetsIn hXM).mpr ⟨TransitiveModel.singleton_mem hxM,
    fun _ hz => (ZFSet.mem_singleton.mp hz) ▸ hx, ?_⟩
  have : ({x} : ZFSet.{u}) = insert x ∅ := by ext z; simp
  rw [this]
  exact isFiniteIn_insert hxM (TransitiveModel.empty_mem M) isFiniteIn_empty

/-- Split a function `f : A → D₁ × D₂` in `M` into its two coordinate functions in `M`. -/
theorem exists_isFunc_fst_snd {M : Set ZFSet.{u}} [TransitiveModel M]
    {A D₁ D₂ f : ZFSet.{u}} (hAM : A ∈ M) (h1M : D₁ ∈ M) (h2M : D₂ ∈ M) (hfM : f ∈ M)
    (hfF : ZFSet.IsFunc A (ZFSet.prod D₁ D₂) f) :
    ∃ f₁ f₂ : ZFSet.{u}, f₁ ∈ M ∧ f₂ ∈ M ∧ ZFSet.IsFunc A D₁ f₁ ∧ ZFSet.IsFunc A D₂ f₂ ∧
      ∀ a ∈ A, ZFSet.pair a (ZFSet.pair (apply f₁ a) (apply f₂ a)) ∈ f := by
  have h12M : ZFSet.prod D₁ D₂ ∈ M := TransitiveModel.prod_mem h1M h2M
  let f₁ := ZFSet.sep (fun pr => ∃ a ∈ A, ∃ x ∈ D₁, pr = ZFSet.pair a x ∧
    ∃ y ∈ D₂, ∃ t ∈ ZFSet.prod D₁ D₂, t = ZFSet.pair x y ∧ ZFSet.pair a t ∈ f) (ZFSet.prod A D₁)
  let f₂ := ZFSet.sep (fun pr => ∃ a ∈ A, ∃ y ∈ D₂, pr = ZFSet.pair a y ∧
    ∃ x ∈ D₁, ∃ t ∈ ZFSet.prod D₁ D₂, t = ZFSet.pair x y ∧ ZFSet.pair a t ∈ f) (ZFSet.prod A D₂)
  have hf₁M : f₁ ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ a ∈ ρ 1, ∃ x ∈ ρ 2, ρ 0 = ZFSet.pair a x ∧
          ∃ y ∈ ρ 3, ∃ t ∈ ρ 4, t = ZFSet.pair x y ∧ ZFSet.pair a t ∈ ρ 5) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex 5 (PureDelta0.bex 7 ((PureDelta0.isPair 2 1 0).and
          (PureDelta0.pair_mem 3 0 9))))))
    have hD := hRaw.toDefinable1 (M := M) [A, D₁, D₂, ZFSet.prod D₁ D₂, f] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl
      · exact hAM
      · exact h1M
      · exact h2M
      · exact h12M
      · exact hfM)
    exact TransitiveModel.sep_mem_of_definable (hD.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.prod_mem hAM h1M)
  have hf₂M : f₂ ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ a ∈ ρ 1, ∃ y ∈ ρ 3, ρ 0 = ZFSet.pair a y ∧
          ∃ x ∈ ρ 2, ∃ t ∈ ρ 4, t = ZFSet.pair x y ∧ ZFSet.pair a t ∈ ρ 5) :=
      PureDelta0.bex 1 (PureDelta0.bex 4 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex 4 (PureDelta0.bex 7 ((PureDelta0.isPair 1 2 0).and
          (PureDelta0.pair_mem 3 0 9))))))
    have hD := hRaw.toDefinable1 (M := M) [A, D₁, D₂, ZFSet.prod D₁ D₂, f] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl
      · exact hAM
      · exact h1M
      · exact h2M
      · exact h12M
      · exact hfM)
    exact TransitiveModel.sep_mem_of_definable (hD.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.prod_mem hAM h2M)
  have hAt : ∀ a ∈ A, ∃ x ∈ D₁, ∃ y ∈ D₂, ZFSet.pair a (ZFSet.pair x y) ∈ f := fun a haA => by
    obtain ⟨t, hat, _⟩ := hfF.2 a haA
    obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.pair_mem_prod.mp (hfF.1 hat)).2
    exact ⟨x, hx, y, hy, hat⟩
  have hf₁F : ZFSet.IsFunc A D₁ f₁ := ⟨ZFSet.sep_subset, fun a haA => by
    obtain ⟨x, hx, y, hy, hat⟩ := hAt a haA
    refine ⟨x, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨haA, hx⟩, a, haA, x, hx, rfl,
      y, hy, ZFSet.pair x y, ZFSet.pair_mem_prod.mpr ⟨hx, hy⟩, rfl, hat⟩, fun x' h' => ?_⟩
    obtain ⟨_, _, _, _, _, hEq, _, _, _, _, rfl, hat'⟩ := ZFSet.mem_sep.mp h'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
    exact (ZFSet.pair_inj.mp ((isFunction_of_isFunc hfF).2 a _ _ hat' hat)).1⟩
  have hf₂F : ZFSet.IsFunc A D₂ f₂ := ⟨ZFSet.sep_subset, fun a haA => by
    obtain ⟨x, hx, y, hy, hat⟩ := hAt a haA
    refine ⟨y, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨haA, hy⟩, a, haA, y, hy, rfl,
      x, hx, ZFSet.pair x y, ZFSet.pair_mem_prod.mpr ⟨hx, hy⟩, rfl, hat⟩, fun y' h' => ?_⟩
    obtain ⟨_, _, _, _, _, hEq, _, _, _, _, rfl, hat'⟩ := ZFSet.mem_sep.mp h'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
    exact (ZFSet.pair_inj.mp ((isFunction_of_isFunc hfF).2 a _ _ hat' hat)).2⟩
  refine ⟨f₁, f₂, hf₁M, hf₂M, hf₁F, hf₂F, fun a haA => ?_⟩
  obtain ⟨x, hx, y, hy, hat⟩ := hAt a haA
  have h1 : apply f₁ a = x := apply_eq_of_mem (isFunction_of_isFunc hf₁F)
    (ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨haA, hx⟩, a, haA, x, hx, rfl,
      y, hy, ZFSet.pair x y, ZFSet.pair_mem_prod.mpr ⟨hx, hy⟩, rfl, hat⟩)
  have h2 : apply f₂ a = y := apply_eq_of_mem (isFunction_of_isFunc hf₂F)
    (ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨haA, hy⟩, a, haA, y, hy, rfl,
      x, hx, ZFSet.pair x y, ZFSet.pair_mem_prod.mpr ⟨hx, hy⟩, rfl, hat⟩)
  rwa [h1, h2]

/-- If `σ^G ⊆ A` for a generic `G`, some condition of `G` forces `σ ⊆ Ǎ`. -/
theorem exists_mem_forces_subset_check (M : CTM.{u}) (P : ForcingPoset M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric P G) {σ A : ZFSet.{u}} (hσM : σ ∈ M.carrier)
    (hσN : IsName P.P σ) (hAM : A ∈ M.carrier) (h : val G σ ⊆ A) :
    ∃ r ∈ G, Forces P (ZFFormula.subset 0 1) r
      (envCons σ (envCons (check P.one A) (fun _ => ∅))) := by
  have : TransitiveModel M.carrier := M.model
  have : TransitiveModel (M.extend P hG).carrier := (M.extend P hG).model
  let ρ := envCons σ (envCons (check P.one A) (fun _ => ∅))
  have hρM : ∀ i, ρ i ∈ M.carrier := fun
    | 0 => hσM | 1 => check_mem P.one_mem hAM | _ + 2 => TransitiveModel.empty_mem M.carrier
  have hρN : ∀ i, IsName P.P (ρ i) := fun
    | 0 => hσN | 1 => isName_check P.one_mem_P A | _ + 2 => isName_empty P.P
  refine (truth_lemma hG (ZFFormula.subset 0 1) hρM hρN).mp ?_
  change Realize (M.extend P hG).carrier _ _
  rw [realize_subset (TransitiveModel.trans (M := (M.extend P hG).carrier))
    (show (val G ∘ ρ) 0 ∈ (M.extend P hG).carrier from ⟨σ, hσM, hσN, rfl⟩)]
  simpa [ρ, val_check hG.one_mem] using h

/-- A condition forcing `σ ⊆ Ǎ` forces `σ` to equal a nice name for a subset of `A`. -/
theorem exists_subCheckPool_forcesEq_of_forces_subset (M : CTM.{u}) (P : ForcingPoset M.carrier)
    {A r σ : ZFSet.{u}} (hAM : A ∈ M.carrier) (hrP : r ∈ P.P) (hσM : σ ∈ M.carrier)
    (hσN : IsName P.P σ)
    (hF : Forces P (ZFFormula.subset 0 1) r (envCons σ (envCons (check P.one A) (fun _ => ∅)))) :
    ∃ τ ∈ subCheckPool P A, ForcesEq P r τ σ := by
  have : TransitiveModel M.carrier := M.model
  let ρ := envCons σ (envCons (check P.one A) (fun _ => ∅))
  have hρM : ∀ i, ρ i ∈ M.carrier := fun
    | 0 => hσM | 1 => check_mem P.one_mem hAM | _ + 2 => TransitiveModel.empty_mem M.carrier
  have hρN : ∀ i, IsName P.P (ρ i) := fun
    | 0 => hσN | 1 => isName_check P.one_mem_P A | _ + 2 => isName_empty P.P
  refine exists_subCheckPool_eq M P hAM hrP hσM hσN fun G' hG' hrG' => ?_
  have hR : Realize (M.extend P hG').carrier (ZFFormula.subset 0 1) (val G' ∘ ρ) :=
    (truth_lemma hG' (ZFFormula.subset 0 1) hρM hρN).mpr ⟨r, hrG', hF⟩
  have : TransitiveModel (M.extend P hG').carrier := (M.extend P hG').model
  rw [realize_subset (TransitiveModel.trans (M := (M.extend P hG').carrier))
    (show (val G' ∘ ρ) 0 ∈ (M.extend P hG').carrier from ⟨σ, hσM, hσN, rfl⟩)] at hR
  simpa [ρ, val_check hG'.one_mem] using hR

/-! ### The formula for the named function -/

/-- First-order formula, in the variables of `ocaGoodPosetF`, saying that `ρ 5 = e` is defined
and single-valued with values in `ρ 6 = ω₁` at every point of every member of `ρ 3 = S`. -/
def ZFFormula.ocaInjF : ZFFormula :=
  .and (ball 3 (ball 0 (bex 8 (pairMemF 1 0 8))))
    (ball 3 (ball 0 (ball 8 (ball 9 ((pairMemF 2 1 9).imp ((pairMemF 2 0 9).imp (.eq 1 0)))))))

theorem realize_ocaInjF {M : Set ZFSet.{u}} [TransitiveModel M] {ρ : ℕ → ZFSet.{u}}
    (hSM : ρ 3 ∈ M) (heM : ρ 5 ∈ M) (hw1M : ρ 6 ∈ M) :
    Realize M ZFFormula.ocaInjF ρ ↔
      (∀ q ∈ ρ 3, ∀ x ∈ q, ∃ δ ∈ ρ 6, ZFSet.pair x δ ∈ ρ 5) ∧
      (∀ q ∈ ρ 3, ∀ x ∈ q, ∀ δ₁ ∈ ρ 6, ∀ δ₂ ∈ ρ 6,
        ZFSet.pair x δ₁ ∈ ρ 5 → ZFSet.pair x δ₂ ∈ ρ 5 → δ₁ = δ₂) := by
  have hT := TransitiveModel.trans (M := M)
  unfold ZFFormula.ocaInjF
  rw [realize_and]
  refine and_congr ?_ ?_
  · rw [realize_ball_of_transitive hT hSM]
    refine forall_congr' fun q => imp_congr_right fun hq => ?_
    rw [realize_ball_of_transitive hT (hT hSM hq)]
    refine forall_congr' fun x => imp_congr_right fun _ => ?_
    rw [realize_bex_of_transitive hT (by simpa using hw1M)]
    refine exists_congr fun δ => and_congr_right fun _ => ?_
    rw [realize_pairMemF (by simpa using heM)]
    rfl
  · rw [realize_ball_of_transitive hT hSM]
    refine forall_congr' fun q => imp_congr_right fun hq => ?_
    rw [realize_ball_of_transitive hT (hT hSM hq)]
    refine forall_congr' fun x => imp_congr_right fun _ => ?_
    rw [realize_ball_of_transitive hT (by simpa using hw1M)]
    refine forall_congr' fun δ₁ => imp_congr_right fun _ => ?_
    rw [realize_ball_of_transitive hT (by simpa using hw1M)]
    refine forall_congr' fun δ₂ => imp_congr_right fun _ => ?_
    rw [realize_imp, realize_imp, realize_pairMemF (by simpa using heM),
      realize_pairMemF (by simpa using heM), realize_eq]
    rfl

/-- `ocaGoodPosetF` together with `ocaInjF`: a proper poset of finite `K₀`-homogeneous subsets
of `X`, ordered by `⊇`, dense sets avoiding initial segments of `ρ 5 = e`, and `e` a function
from `X` into `ω₁`. -/
def ZFFormula.ocaGoodPosetNamedF : ZFFormula :=
  .and ZFFormula.ocaGoodPosetF ZFFormula.ocaInjF

/-! ### The forced poset with a named injection -/

/-- For every `r ∈ collapsePoset M`, some `r' ≤ r` and nice names `τP, τLe, τOne, τe` satisfy:
`r'` forces `ocaGoodPosetNamedF` of these names, where `τe` names a function `X → ω₁`. -/
theorem collapsePoset_oca_named_good_dense (M : CTM.{u})
    {X B r : ZFSet.{u}} (hXM : X ∈ M.carrier)
    (hXSub : X ⊆ TransitiveModel.funsIn M.carrier ZFSet.omega.{u} ZFSet.omega.{u})
    (hBM : B ∈ M.carrier) (hBSymm : OCABasisSymm B)
    (hNot : ¬ OCASigmaK1HomIn M.carrier X B)
    (hrP : r ∈ (collapsePoset M.carrier).P) :
    ∃ r' ∈ (collapsePoset M.carrier).P, (collapsePoset M.carrier).Le r' r ∧
      ∃ τP ∈ subCheckPool (collapsePoset M.carrier) (ocaFinSubsetsIn M.carrier X),
      ∃ τLe ∈ subCheckPool (collapsePoset M.carrier)
        (ZFSet.prod (ocaFinSubsetsIn M.carrier X) (ocaFinSubsetsIn M.carrier X)),
      ∃ τOne ∈ dom (check (collapsePoset M.carrier).one (ocaFinSubsetsIn M.carrier X)),
      ∃ τe ∈ subCheckPool (collapsePoset M.carrier) (ZFSet.prod X (aleph1In M.carrier)),
        Forces (collapsePoset M.carrier) ZFFormula.ocaGoodPosetNamedF r'
          (envCons τP (envCons τLe (envCons τOne
            (envCons (check (collapsePoset M.carrier).one (ocaFinSubsetsIn M.carrier X))
              (envCons (check (collapsePoset M.carrier).one B) (envCons τe
                (envCons (check (collapsePoset M.carrier).one (aleph1In M.carrier))
                  (envCons (check (collapsePoset M.carrier).one (finSeqs ZFSet.omega.{u}))
                    (fun _ => ∅))))))))) := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  let P := collapsePoset M.carrier
  let S := ocaFinSubsetsIn M.carrier X
  have hSM : S ∈ M.carrier := ocaFinSubsetsIn_mem hXM
  have h1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hFM : finSeqs ZFSet.omega.{u} ∈ M.carrier := finSeqs_mem_of_mem TransitiveModel.omega_mem
  have hX1M : ZFSet.prod X (aleph1In M.carrier) ∈ M.carrier := TransitiveModel.prod_mem hXM h1M
  obtain ⟨G, hG, hrG⟩ := exists_generic M P hrP
  let MG := (M.extend P hG).carrier
  have : TransitiveModel MG := (M.extend P hG).model
  have hSubM : M.carrier ⊆ MG := subset_genericExtension P hG.one_mem
  have hCH : CHIn MG := collapsePoset_CH M hG
  have h1Eq : aleph1In MG = aleph1In M.carrier :=
    sigmaClosed_aleph1In_eq M P collapsePoset_isSigmaClosed hG
  have hNotMG : ¬ OCASigmaK1HomIn MG X B :=
    sigmaClosed_preserves_not_ocaSigmaK1HomIn M P collapsePoset_isSigmaClosed hG hXM hXSub hNot
  have hSEq : ocaFinSubsetsIn MG X = S := ocaFinSubsetsIn_eq_of_extension M P hG hXM
  have hXSubMG : X ⊆ TransitiveModel.funsIn MG ZFSet.omega.{u} ZFSet.omega.{u} := fun x hx =>
    (TransitiveModel.mem_funsIn TransitiveModel.omega_mem TransitiveModel.omega_mem).mpr
      ⟨hSubM (hTrans hXM hx),
       ((TransitiveModel.mem_funsIn TransitiveModel.omega_mem TransitiveModel.omega_mem).mp
         (hXSub hx)).2⟩
  obtain ⟨e', he'MG, he'Inj⟩ := hasInjectionIn_aleph1In_of_chIn hCH (hSubM hXM) hXSubMG
  rw [h1Eq] at he'Inj
  obtain ⟨Q, hQCCC, hQPSubS, hQOpen, hQLe, hQDense⟩ :=
    oca_exists_ccc_poset_of_ch hCH (hSubM hXM) hXSubMG he'MG (h1Eq.symm ▸ he'Inj)
      (hSubM hBM) hBSymm hNotMG
  have hQProp : IsProperIn MG Q := isProperIn_of_hasCCC Q hQCCC
  have hQRaw : IsRawForcingPoset Q.P Q.le Q.one :=
    ⟨Q.one_mem_P, Q.le_subset, Q.le_refl, fun _ _ _ _ _ _ h1 h2 => Q.le_trans h1 h2,
      Q.le_one⟩
  have hQPSub : Q.P ⊆ S := hSEq ▸ hQPSubS
  have hQLeSub : Q.le ⊆ ZFSet.prod S S := fun pr hpr => by
    obtain ⟨q₁, hq₁, q₂, hq₂, rfl⟩ := ZFSet.mem_prod.mp (Q.le_subset hpr)
    exact ZFSet.pair_mem_prod.mpr ⟨hQPSub hq₁, hQPSub hq₂⟩
  have hQOneS : Q.one ∈ S := hQPSub Q.one_mem_P
  obtain ⟨σP, hσPM, hσPN, hσPV⟩ := Q.P_mem
  obtain ⟨σLe, hσLeM, hσLeN, hσLeV⟩ := Q.le_mem
  obtain ⟨σe, hσeM, hσeN, hσeV⟩ := he'MG
  let τOne := check P.one Q.one
  have hτOneM : τOne ∈ M.carrier := check_mem P.one_mem (hTrans hSM hQOneS)
  have hτOneN : IsName P.P τOne := isName_check P.one_mem_P Q.one
  have hτOneDom : τOne ∈ dom (check P.one S) := mem_dom_check_iff.mpr ⟨Q.one, hQOneS, rfl⟩
  -- Conditions in `G` forcing `σP ⊆ Š`, `σLe ⊆ (S × S)ˇ`, `σe ⊆ (X × ω₁)ˇ`.
  obtain ⟨r₁, hr₁G, hr₁F⟩ := exists_mem_forces_subset_check M P hG hσPM hσPN hSM
    (by rw [hσPV]; exact hQPSub)
  obtain ⟨r₂, hr₂G, hr₂F⟩ := exists_mem_forces_subset_check M P hG hσLeM hσLeN
    (TransitiveModel.prod_mem hSM hSM) (by rw [hσLeV]; exact hQLeSub)
  obtain ⟨r₄, hr₄G, hr₄F⟩ := exists_mem_forces_subset_check M P hG hσeM hσeN hX1M
    (by rw [hσeV]; exact he'Inj.1.1)
  let ρGood := envCons σP (envCons σLe (envCons τOne (envCons (check P.one S)
    (envCons (check P.one B) (envCons σe
      (envCons (check P.one (aleph1In M.carrier))
        (envCons (check P.one (finSeqs ZFSet.omega.{u})) (fun _ => ∅))))))))
  have hρGoodM : ∀ i, ρGood i ∈ M.carrier := fun
    | 0 => hσPM | 1 => hσLeM | 2 => hτOneM | 3 => check_mem P.one_mem hSM
    | 4 => check_mem P.one_mem hBM | 5 => hσeM
    | 6 => check_mem P.one_mem h1M | 7 => check_mem P.one_mem hFM
    | _ + 8 => TransitiveModel.empty_mem M.carrier
  have hρGoodN : ∀ i, IsName P.P (ρGood i) := fun
    | 0 => hσPN | 1 => hσLeN | 2 => hτOneN | 3 => isName_check P.one_mem_P S
    | 4 => isName_check P.one_mem_P B | 5 => hσeN
    | 6 => isName_check P.one_mem_P (aleph1In M.carrier)
    | 7 => isName_check P.one_mem_P (finSeqs ZFSet.omega.{u}) | _ + 8 => isName_empty P.P
  have hRealGood : Realize MG ZFFormula.ocaGoodPosetNamedF (fun i => val G (ρGood i)) := by
    have hEnvEq : (fun i => val G (ρGood i)) =
        envCons Q.P (envCons Q.le (envCons Q.one (envCons S (envCons B (envCons e'
          (envCons (aleph1In M.carrier) (envCons (finSeqs ZFSet.omega.{u}) (fun _ => ∅)))))))) := by
      funext i; rcases i with _ | _ | _ | _ | _ | _ | _ | _ | i
      · exact hσPV
      · exact hσLeV
      · exact val_check hG.one_mem _
      · exact val_check hG.one_mem _
      · exact val_check hG.one_mem _
      · exact hσeV
      · exact val_check hG.one_mem _
      · exact val_check hG.one_mem _
      · exact val_empty G
    have he'MG : e' ∈ MG := ⟨σe, hσeM, hσeN, hσeV⟩
    rw [hEnvEq, ZFFormula.ocaGoodPosetNamedF, realize_and,
      realize_ocaGoodPosetF Q.P_mem Q.le_mem Q.one_mem (hSubM hBM) he'MG (hSubM h1M),
      realize_ocaInjF (by simpa using hSubM hSM) (by simpa using he'MG)
        (by simpa using hSubM h1M)]
    refine ⟨⟨⟨hQRaw, ?_⟩, hQPSub, hQOpen, hQLe, fun γ hγ => hQDense γ (h1Eq.symm ▸ hγ)⟩, ?_, ?_⟩
    · have hQEq : mkForcingPosetOfRaw Q.P_mem Q.le_mem Q.one_mem hQRaw = Q := by
        cases Q; rfl
      rwa [hQEq]
    · intro q hq x hx
      have hxX : x ∈ X := ((mem_ocaFinSubsetsIn hXM).mp hq).2.1 hx
      obtain ⟨δ, hxδ, _⟩ := he'Inj.1.2 x hxX
      exact ⟨δ, (ZFSet.pair_mem_prod.mp (he'Inj.1.1 hxδ)).2, hxδ⟩
    · intro q hq x hx δ₁ _ δ₂ _ h₁ h₂
      have hxX : x ∈ X := ((mem_ocaFinSubsetsIn hXM).mp hq).2.1 hx
      obtain ⟨δ, _, hUniq⟩ := he'Inj.1.2 x hxX
      exact (hUniq δ₁ h₁).trans (hUniq δ₂ h₂).symm
  obtain ⟨r₃, hr₃G, hr₃F⟩ :=
    (truth_lemma hG ZFFormula.ocaGoodPosetNamedF hρGoodM hρGoodN).mp hRealGood
  -- Combine `r, r₁, r₂, r₃, r₄ ∈ G` into a single `r' ∈ G`.
  obtain ⟨r12, hr12G, hr12_1, hr12_2⟩ := hG.directed hr₁G hr₂G
  obtain ⟨r3r, hr3rG, hr3r_3, hr3r_r⟩ := hG.directed hr₃G hrG
  obtain ⟨r124, hr124G, hr124_12, hr124_4⟩ := hG.directed hr12G hr₄G
  obtain ⟨r', hr'G, hr'124, hr'3r⟩ := hG.directed hr124G hr3rG
  have hr'P : r' ∈ P.P := hG.subset hr'G
  have hr'r : P.Le r' r := hr'3r.trans hr3r_r
  have hr'1 : P.Le r' r₁ := hr'124.trans (hr124_12.trans hr12_1)
  have hr'2 : P.Le r' r₂ := hr'124.trans (hr124_12.trans hr12_2)
  have hr'3 : P.Le r' r₃ := hr'3r.trans hr3r_3
  have hr'4 : P.Le r' r₄ := hr'124.trans hr124_4
  obtain ⟨τP, hτPPool, hτPEq⟩ :=
    exists_subCheckPool_forcesEq_of_forces_subset M P hSM hr'P hσPM hσPN (hr₁F.mono hr'1)
  obtain ⟨τLe, hτLePool, hτLeEq⟩ := exists_subCheckPool_forcesEq_of_forces_subset M P
    (TransitiveModel.prod_mem hSM hSM) hr'P hσLeM hσLeN (hr₂F.mono hr'2)
  obtain ⟨τe, hτePool, hτeEq⟩ :=
    exists_subCheckPool_forcesEq_of_forces_subset M P hX1M hr'P hσeM hσeN (hr₄F.mono hr'4)
  have hτPM : τP ∈ M.carrier := hTrans (subCheckPool_mem P hSM) hτPPool
  have hτPN : IsName P.P τP := isName_of_mem_subCheckPool P hSM hτPPool
  have hτLeM : τLe ∈ M.carrier :=
    hTrans (subCheckPool_mem P (TransitiveModel.prod_mem hSM hSM)) hτLePool
  have hτLeN : IsName P.P τLe :=
    isName_of_mem_subCheckPool P (TransitiveModel.prod_mem hSM hSM) hτLePool
  have hτeM : τe ∈ M.carrier := hTrans (subCheckPool_mem P hX1M) hτePool
  have hτeN : IsName P.P τe := isName_of_mem_subCheckPool P hX1M hτePool
  let ρNice := envCons τP (envCons τLe (envCons τOne (envCons (check P.one S)
    (envCons (check P.one B) (envCons τe
      (envCons (check P.one (aleph1In M.carrier))
        (envCons (check P.one (finSeqs ZFSet.omega.{u})) (fun _ => ∅))))))))
  have hρNiceM : ∀ i, ρNice i ∈ M.carrier := fun
    | 0 => hτPM | 1 => hτLeM | 2 => hτOneM | 3 => check_mem P.one_mem hSM
    | 4 => check_mem P.one_mem hBM | 5 => hτeM
    | 6 => check_mem P.one_mem h1M | 7 => check_mem P.one_mem hFM
    | _ + 8 => TransitiveModel.empty_mem M.carrier
  have hρNiceN : ∀ i, IsName P.P (ρNice i) := fun
    | 0 => hτPN | 1 => hτLeN | 2 => hτOneN | 3 => isName_check P.one_mem_P S
    | 4 => isName_check P.one_mem_P B | 5 => hτeN
    | 6 => isName_check P.one_mem_P (aleph1In M.carrier)
    | 7 => isName_check P.one_mem_P (finSeqs ZFSet.omega.{u}) | _ + 8 => isName_empty P.P
  refine ⟨r', hr'P, hr'r, τP, hτPPool, τLe, hτLePool, τOne, hτOneDom, τe, hτePool, ?_⟩
  rw [forces_iff_forall_generic M P ZFFormula.ocaGoodPosetNamedF hr'P hρNiceM hρNiceN]
  intro G' hG' hr'G'
  have hEqP : val G' τP = val G' σP :=
    (truth_eq hG' hτPM hσPM hτPN hσPN).mpr ⟨r', hr'G', hτPEq⟩
  have hEqLe : val G' τLe = val G' σLe :=
    (truth_eq hG' hτLeM hσLeM hτLeN hσLeN).mpr ⟨r', hr'G', hτLeEq⟩
  have hEqE : val G' τe = val G' σe :=
    (truth_eq hG' hτeM hσeM hτeN hσeN).mpr ⟨r', hr'G', hτeEq⟩
  have hEnv' : (val G' ∘ ρNice) = (val G' ∘ ρGood) := by
    funext i
    rcases i with _ | _ | _ | _ | _ | _ | i
    · exact hEqP
    · exact hEqLe
    · rfl
    · rfl
    · rfl
    · exact hEqE
    · rfl
  rw [hEnv']
  exact (truth_lemma hG' ZFFormula.ocaGoodPosetNamedF hρGoodM hρGoodN).mpr
    ⟨r', hr'G', hr₃F.mono hr'3⟩

/-- Definability of "`t` is a quadruple `(((τP, τLe), τOne), τe)` of names from `D₁, …, D₄`
and `p` forces `φ` at the environment `τP, τLe, τOne, cS, cB, τe, c1, cF`". -/
theorem definable2_exists_quadruple_forces {M : Set ZFSet.{u}} [TransitiveModel M]
    (P : ForcingPoset M) (φ : ZFFormula) {D₁ D₂ D₃ D₄ cS cB c1 cF : ZFSet.{u}}
    (hD₁M : D₁ ∈ M) (hD₂M : D₂ ∈ M) (hD₃M : D₃ ∈ M) (hD₄M : D₄ ∈ M)
    (hcSM : cS ∈ M) (hcBM : cB ∈ M) (hc1M : c1 ∈ M) (hcFM : cF ∈ M) :
    Definable2 M (fun p t =>
      ∃ τP ∈ D₁, ∃ τLe ∈ D₂, ∃ τOne ∈ D₃, ∃ τe ∈ D₄,
        t = ZFSet.pair (ZFSet.pair (ZFSet.pair τP τLe) τOne) τe ∧
        Forces P φ p
          (envCons τP (envCons τLe (envCons τOne (envCons cS (envCons cB (envCons τe
            (envCons c1 (envCons cF (fun _ => ∅)))))))))) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hP12M : ZFSet.prod D₁ D₂ ∈ M := TransitiveModel.prod_mem hD₁M hD₂M
  have hP123M : ZFSet.prod (ZFSet.prod D₁ D₂) D₃ ∈ M := TransitiveModel.prod_mem hP12M hD₃M
  let params : ℕ → ZFSet.{u} := fun
    | 0 => P.P | 1 => P.le | 2 => cS | 3 => cB | 4 => c1 | 5 => cF | _ => ∅
  have hFDef : DefinablePred M (fun ρ =>
      Forces P φ (ρ 0)
        (envCons (ρ 1) (envCons (ρ 2) (envCons (ρ 3) (envCons cS (envCons cB (envCons (ρ 4)
          (envCons c1 (envCons cF (fun _ => ∅)))))))))) := by
    refine ⟨(ZFFormula.forcesF φ).reindex
        (fun | 0 => 1 | 1 => 3 | 2 => 0 | 3 => 2 | 4 => 4 | 5 => 6
             | 6 => 5 | 7 => 7 | 8 => 8 | 9 => 9 | 10 => 11 | _ => 13),
      params, fun i => by
        rcases i with _ | _ | _ | _ | _ | _ | i
        · exact P.P_mem
        · exact P.le_mem
        · exact hcSM
        · exact hcBM
        · exact hc1M
        · exact hcFM
        · exact TransitiveModel.empty_mem M,
      fun ρ hρ => ?_⟩
    rw [realize_reindex]
    have hEnv : (interleave ρ params ∘
        fun | 0 => 1 | 1 => 3 | 2 => 0 | 3 => 2 | 4 => 4 | 5 => 6
            | 6 => 5 | 7 => 7 | 8 => 8 | 9 => 9 | 10 => 11 | _ => 13) =
        envCons P.P (envCons P.le (envCons (ρ 0)
          (envCons (ρ 1) (envCons (ρ 2) (envCons (ρ 3) (envCons cS (envCons cB
            (envCons (ρ 4) (envCons c1 (envCons cF (fun _ => ∅))))))))))) := by
      funext n; rcases n with _ | _ | _ | _ | _ | _ | _ | _ | _ | _ | _ | n <;>
        simp [interleave, params, envCons]
    rw [hEnv]
    exact (realize_forcesF P φ (fun i => by
      rcases i with _ | _ | _ | _ | _ | _ | _ | _ | i
      · exact hρ 1
      · exact hρ 2
      · exact hρ 3
      · exact hcSM
      · exact hcBM
      · exact hρ 4
      · exact hc1M
      · exact hcFM
      · exact TransitiveModel.empty_mem M)).symm
  have hGood' : Definable2 M (fun p t =>
      ∃ τP ∈ D₁, ∃ τLe ∈ D₂, ∃ τOne ∈ D₃, ∃ τe ∈ D₄,
        (∃ w ∈ ZFSet.prod D₁ D₂, w = ZFSet.pair τP τLe ∧
          ∃ v ∈ ZFSet.prod (ZFSet.prod D₁ D₂) D₃, v = ZFSet.pair w τOne ∧
            t = ZFSet.pair v τe) ∧
        Forces P φ p
          (envCons τP (envCons τLe (envCons τOne (envCons cS (envCons cB (envCons τe
            (envCons c1 (envCons cF (fun _ => ∅)))))))))) :=
    (DefinablePred.bex_const hTrans hD₁M
      (DefinablePred.bex_const hTrans hD₂M
        (DefinablePred.bex_const hTrans hD₃M
          (DefinablePred.bex_const hTrans hD₄M
            ((Delta0Pred.bex_const hTrans hP12M
                ((Delta0Pred.isPair hTrans hNe 4 3 0).and
                  (Delta0Pred.bex_const hTrans hP123M
                    ((Delta0Pred.isPair hTrans hNe 1 3 0).and
                      (Delta0Pred.isPair hTrans hNe 0 2 7))))).toDefinable.and
              (hFDef.reindex
              (fun | 0 => 4 | 1 => 3 | 2 => 2 | 3 => 1 | 4 => 0 | n => n))))))).of_iff
      fun _ _ => by simp only [Function.comp_apply, envCons_zero, envCons_succ]
  refine hGood'.of_iff fun ρ _ => ?_
  refine exists_congr fun τP => and_congr_right fun h1 =>
    exists_congr fun τLe => and_congr_right fun h2 =>
    exists_congr fun τOne => and_congr_right fun h3 =>
    exists_congr fun τe => and_congr_right fun _ => and_congr_left fun _ => ?_
  exact ⟨fun ⟨_, _, hW, _, _, hV, hT⟩ => hW ▸ hV ▸ hT,
    fun hT => ⟨ZFSet.pair τP τLe, ZFSet.pair_mem_prod.mpr ⟨h1, h2⟩, rfl,
      ZFSet.pair (ZFSet.pair τP τLe) τOne,
      ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨h1, h2⟩, h3⟩, rfl, hT⟩⟩

/-- A maximal antichain `A` of `collapsePoset M` and four functions in `M` assigning to each
`a ∈ A` nice names `(τP, τLe, τOne, τe)` such that `a` forces `ocaGoodPosetNamedF` of them. -/
theorem collapsePoset_oca_named_antichain_choice (M : CTM.{u})
    {X B : ZFSet.{u}} (hXM : X ∈ M.carrier)
    (hXSub : X ⊆ TransitiveModel.funsIn M.carrier ZFSet.omega.{u} ZFSet.omega.{u})
    (hBM : B ∈ M.carrier) (hBSymm : OCABasisSymm B)
    (hNot : ¬ OCASigmaK1HomIn M.carrier X B) :
    ∃ A fP fLe fOne fE : ZFSet.{u},
      A ∈ M.carrier ∧ (collapsePoset M.carrier).IsAntichain A ∧
      (∀ r ∈ (collapsePoset M.carrier).P, ∃ a ∈ A, ∃ w ∈ (collapsePoset M.carrier).P,
        (collapsePoset M.carrier).Le w r ∧ (collapsePoset M.carrier).Le w a) ∧
      fP ∈ M.carrier ∧ fLe ∈ M.carrier ∧ fOne ∈ M.carrier ∧ fE ∈ M.carrier ∧
      ZFSet.IsFunc A
        (subCheckPool (collapsePoset M.carrier) (ocaFinSubsetsIn M.carrier X)) fP ∧
      ZFSet.IsFunc A (subCheckPool (collapsePoset M.carrier)
        (ZFSet.prod (ocaFinSubsetsIn M.carrier X) (ocaFinSubsetsIn M.carrier X))) fLe ∧
      ZFSet.IsFunc A
        (dom (check (collapsePoset M.carrier).one (ocaFinSubsetsIn M.carrier X))) fOne ∧
      ZFSet.IsFunc A (subCheckPool (collapsePoset M.carrier)
        (ZFSet.prod X (aleph1In M.carrier))) fE ∧
      ∀ a ∈ A, Forces (collapsePoset M.carrier) ZFFormula.ocaGoodPosetNamedF a
        (envCons (apply fP a) (envCons (apply fLe a) (envCons (apply fOne a)
          (envCons (check (collapsePoset M.carrier).one (ocaFinSubsetsIn M.carrier X))
            (envCons (check (collapsePoset M.carrier).one B) (envCons (apply fE a)
              (envCons (check (collapsePoset M.carrier).one (aleph1In M.carrier))
                (envCons (check (collapsePoset M.carrier).one (finSeqs ZFSet.omega.{u}))
                  (fun _ => ∅))))))))) := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have hNe := TransitiveModel.nonempty (M := M.carrier)
  let P := collapsePoset M.carrier
  let S := ocaFinSubsetsIn M.carrier X
  have hSM : S ∈ M.carrier := ocaFinSubsetsIn_mem hXM
  have h1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hFM : finSeqs ZFSet.omega.{u} ∈ M.carrier := finSeqs_mem_of_mem TransitiveModel.omega_mem
  have hX1M : ZFSet.prod X (aleph1In M.carrier) ∈ M.carrier := TransitiveModel.prod_mem hXM h1M
  let PoolP := subCheckPool P S
  let PoolLe := subCheckPool P (ZFSet.prod S S)
  let PoolOne := dom (check P.one S)
  let PoolE := subCheckPool P (ZFSet.prod X (aleph1In M.carrier))
  have hPoolPM : PoolP ∈ M.carrier := subCheckPool_mem P hSM
  have hPoolLeM : PoolLe ∈ M.carrier := subCheckPool_mem P (TransitiveModel.prod_mem hSM hSM)
  have hPoolOneM : PoolOne ∈ M.carrier := dom_mem (check_mem P.one_mem hSM)
  have hPoolEM : PoolE ∈ M.carrier := subCheckPool_mem P hX1M
  have hP12M : ZFSet.prod PoolP PoolLe ∈ M.carrier := TransitiveModel.prod_mem hPoolPM hPoolLeM
  have hP123M : ZFSet.prod (ZFSet.prod PoolP PoolLe) PoolOne ∈ M.carrier :=
    TransitiveModel.prod_mem hP12M hPoolOneM
  let Pool := ZFSet.prod (ZFSet.prod (ZFSet.prod PoolP PoolLe) PoolOne) PoolE
  have hPoolM : Pool ∈ M.carrier := TransitiveModel.prod_mem hP123M hPoolEM
  let cS := check P.one S
  let cB := check P.one B
  let c1 := check P.one (aleph1In M.carrier)
  let cF := check P.one (finSeqs ZFSet.omega.{u})
  have hcSM : cS ∈ M.carrier := check_mem P.one_mem hSM
  have hcBM : cB ∈ M.carrier := check_mem P.one_mem hBM
  have hc1M : c1 ∈ M.carrier := check_mem P.one_mem h1M
  have hcFM : cF ∈ M.carrier := check_mem P.one_mem hFM
  let Good (p t : ZFSet.{u}) : Prop :=
    ∃ τP ∈ PoolP, ∃ τLe ∈ PoolLe, ∃ τOne ∈ PoolOne, ∃ τe ∈ PoolE,
      t = ZFSet.pair (ZFSet.pair (ZFSet.pair τP τLe) τOne) τe ∧
      Forces P ZFFormula.ocaGoodPosetNamedF p
        (envCons τP (envCons τLe (envCons τOne (envCons cS (envCons cB (envCons τe
          (envCons c1 (envCons cF (fun _ => ∅)))))))))
  have hGoodDef : Definable2 M.carrier Good :=
    definable2_exists_quadruple_forces P ZFFormula.ocaGoodPosetNamedF hPoolPM hPoolLeM hPoolOneM
      hPoolEM hcSM hcBM hc1M hcFM
  -- A maximal antichain `A` of conditions admitting some `t ∈ Pool` with `Good p t`.
  let W := ZFSet.sep (fun p => ∃ t ∈ Pool, Good p t) P.P
  have hWM : W ∈ M.carrier := TransitiveModel.sep_mem_of_definable
    ((DefinablePred.bex_const hTrans hPoolM
      (hGoodDef.reindex (fun | 0 => 1 | _ => 0))).of_iff fun _ _ => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ]) P.P_mem
  obtain ⟨A, hAIn, hASubW, hAMaxW⟩ := exists_max_antichain_in_subset P hWM ZFSet.sep_subset
  obtain ⟨hAM, hAAnti⟩ := (mem_antichainsIn P).mp hAIn
  have hADense : ∀ r ∈ P.P, ∃ a ∈ A, ∃ w ∈ P.P, P.Le w r ∧ P.Le w a := fun r hrP => by
    obtain ⟨r', hr'P, hr'r, τP, h1, τLe, h2, τOne, h3, τe, h4, hr'F⟩ :=
      collapsePoset_oca_named_good_dense M hXM hXSub hBM hBSymm hNot hrP
    have hr'W : r' ∈ W := ZFSet.mem_sep.mpr ⟨hr'P,
      ZFSet.pair (ZFSet.pair (ZFSet.pair τP τLe) τOne) τe,
      ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨h1, h2⟩, h3⟩, h4⟩,
      τP, h1, τLe, h2, τOne, h3, τe, h4, rfl, hr'F⟩
    obtain ⟨a, haA, w, hwP, hwr', hwa⟩ := hAMaxW r' hr'W
    exact ⟨a, haA, w, hwP, hwr'.trans hr'r, hwa⟩
  -- Well-order `Pool` to pick a canonical tuple for each `a ∈ A`.
  obtain ⟨γ, hγM, hγOrd, e, heM, heFunc, heSurj⟩ := TransitiveModel.choice hPoolM
  let Pick (a t : ZFSet.{u}) : Prop :=
    ∃ ξ ∈ γ, ZFSet.pair ξ t ∈ e ∧ Good a t ∧
      ∀ η ∈ ξ, ∀ t' ∈ Pool, ZFSet.pair η t' ∈ e → ¬ Good a t'
  have hPickDef : Definable2 M.carrier Pick :=
    (DefinablePred.bex_const hTrans hγM
      ((Delta0Pred.pair_mem_const hTrans hNe heM 0 2).toDefinable.and
        ((hGoodDef.reindex (fun | 0 => 1 | 1 => 2 | n => n)).and
          (DefinablePred.ball hTrans 0 (DefinablePred.ball_const hTrans hPoolM
            ((Delta0Pred.pair_mem_const hTrans hNe heM 1 0).toDefinable.imp
              (hGoodDef.reindex (fun | 0 => 3 | 1 => 0 | n => n)).not)))))).of_iff fun _ _ => by
      simp only [Pick, Function.comp_apply, envCons_zero, envCons_succ]
  let fT := ZFSet.sep (fun pr => ∃ a ∈ A, ∃ t ∈ Pool, pr = ZFSet.pair a t ∧ Pick a t)
    (ZFSet.prod A Pool)
  have hfTM : fT ∈ M.carrier := TransitiveModel.sep_mem_of_definable
    ((DefinablePred.bex_const hTrans hAM (DefinablePred.bex_const hTrans hPoolM
      ((Delta0Pred.isPair hTrans hNe 1 0 2).toDefinable.and
        (hPickDef.reindex (fun | 0 => 1 | 1 => 0 | n => n))))).of_iff fun _ _ => by
      simp only [Function.comp_apply, envCons_zero, envCons_succ])
    (TransitiveModel.prod_mem hAM hPoolM)
  have hPickUniq : ∀ a ∈ A, ∃! t, t ∈ Pool ∧ Pick a t := fun a haA => by
    obtain ⟨_, t₁, ht₁P, hG₁⟩ := ZFSet.mem_sep.mp (hASubW haA)
    obtain ⟨ξ₁, hξ₁γ, hξ₁t₁⟩ := heSurj t₁ ht₁P
    let T : Set Ordinal.{u} :=
      { rk | ∃ ξ ∈ γ, rk = ξ.rank ∧ ∃ t ∈ Pool, ZFSet.pair ξ t ∈ e ∧ Good a t }
    obtain ⟨ξ₀, hξ₀γ, hξ₀rk, t₀, ht₀P, hξ₀t₀, hG₀⟩ :=
      WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) T
        ⟨ξ₁.rank, ξ₁, hξ₁γ, rfl, t₁, ht₁P, hξ₁t₁, hG₁⟩
    have hMin₀ : ∀ η ∈ ξ₀, ∀ t' ∈ Pool, ZFSet.pair η t' ∈ e → ¬ Good a t' :=
      fun η hη t' ht' hηt' hGt' =>
        WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) T
          ⟨η, hγOrd.isTransitive _ hξ₀γ hη, rfl, t', ht', hηt', hGt'⟩
          (hξ₀rk ▸ ZFSet.rank_lt_of_mem hη)
    refine ⟨t₀, ⟨ht₀P, ξ₀, hξ₀γ, hξ₀t₀, hG₀, hMin₀⟩,
      fun t' ⟨ht'P, ξ', hξ'γ, hξ't', hGt', hMin'⟩ => ?_⟩
    have hξEq : ξ' = ξ₀ := by
      rcases ZFSet.IsOrdinal.mem_trichotomous (hγOrd.mem hξ'γ) (hγOrd.mem hξ₀γ) with
        hlt | heq | hgt
      · exact (hMin₀ ξ' hlt t' ht'P hξ't' hGt').elim
      · exact heq
      · exact (hMin' ξ₀ hgt t₀ ht₀P hξ₀t₀ hG₀).elim
    exact (isFunction_of_isFunc heFunc).2 ξ₀ t' t₀ (hξEq ▸ hξ't') hξ₀t₀
  have hfTFunc : ZFSet.IsFunc A Pool fT := by
    refine ⟨ZFSet.sep_subset, fun a haA => ?_⟩
    obtain ⟨t₀, ⟨ht₀P, hP₀⟩, hUniq⟩ := hPickUniq a haA
    refine ⟨t₀, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨haA, ht₀P⟩, a, haA, t₀, ht₀P, rfl,
      hP₀⟩, fun t' ht' => ?_⟩
    obtain ⟨_, _, _, _, ht'P, hEq, hP'⟩ := ZFSet.mem_sep.mp ht'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
    exact hUniq t' ⟨ht'P, hP'⟩
  -- Split `fT` into its four coordinate functions.
  obtain ⟨f123, fE, hf123M, hfEM, hf123F, hfEF, hSplit1⟩ :=
    exists_isFunc_fst_snd hAM hP123M hPoolEM hfTM hfTFunc
  obtain ⟨f12, fOne, hf12M, hfOneM, hf12F, hfOneF, hSplit2⟩ :=
    exists_isFunc_fst_snd hAM hP12M hPoolOneM hf123M hf123F
  obtain ⟨fP, fLe, hfPM, hfLeM, hfPF, hfLeF, hSplit3⟩ :=
    exists_isFunc_fst_snd hAM hPoolPM hPoolLeM hf12M hf12F
  refine ⟨A, fP, fLe, fOne, fE, hAM, hAAnti, hADense, hfPM, hfLeM, hfOneM, hfEM,
    hfPF, hfLeF, hfOneF, hfEF, fun a haA => ?_⟩
  obtain ⟨t, hat, _⟩ := hfTFunc.2 a haA
  obtain ⟨_, _, _, _, _, hEq, _, _, _, ⟨τP, _, τLe, _, τOne, _, τe, _, rfl, hF⟩, _⟩ :=
    ZFSet.mem_sep.mp hat
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
  have h1 := (isFunction_of_isFunc hfTFunc).2 a _ _ (hSplit1 a haA) hat
  obtain ⟨h123, hE⟩ := ZFSet.pair_inj.mp h1
  have h2 := apply_eq_of_mem (isFunction_of_isFunc hf123F) (hSplit2 a haA)
  rw [h123] at h2
  obtain ⟨h12, hOne⟩ := ZFSet.pair_inj.mp h2.symm
  have h3 := apply_eq_of_mem (isFunction_of_isFunc hf12F) (hSplit3 a haA)
  rw [h12] at h3
  obtain ⟨hP, hLe⟩ := ZFSet.pair_inj.mp h3.symm
  rwa [hP, hLe, hOne, hE]

/-- **The forced OCA poset with a named injection.** Over `collapsePoset M` there are a
`ForcedPosetData` `Q` and a name `Ė ∈ M` such that in every generic extension `M[G]`: `Q^G` is a
proper poset of finite `K₀`-homogeneous subsets of `X` ordered by `⊇`; `Ė^G` is defined and
single-valued with values in `ω₁` at every point of `X`; and below every condition there is one
containing a point whose `Ė^G`-value is at least any given `γ < ω₁`. -/
theorem collapsePoset_oca_namedForcedPosetData (M : CTM.{u})
    {X B : ZFSet.{u}} (hXM : X ∈ M.carrier)
    (hXSub : X ⊆ TransitiveModel.funsIn M.carrier ZFSet.omega.{u} ZFSet.omega.{u})
    (hBM : B ∈ M.carrier) (hBSymm : OCABasisSymm B)
    (hNot : ¬ OCASigmaK1HomIn M.carrier X B) :
    ∃ Q : ForcedPosetData M (collapsePoset M.carrier), ∃ E ∈ M.carrier,
      IsName (collapsePoset M.carrier).P E ∧
      ∀ (G : Set ZFSet.{u}) (hG : IsGeneric (collapsePoset M.carrier) G),
        IsProperIn (M.extend (collapsePoset M.carrier) hG).carrier (Q.eval hG) ∧
        (Q.eval hG).P ⊆ ocaFinSubsetsIn M.carrier X ∧
        (∀ q ∈ (Q.eval hG).P, ∀ x ∈ q, ∀ y ∈ q, x ≠ y → OCAOpenPair B x y) ∧
        (∀ q₁ ∈ (Q.eval hG).P, ∀ q₂ ∈ (Q.eval hG).P, (Q.eval hG).Le q₁ q₂ ↔ q₂ ⊆ q₁) ∧
        (∀ γ ∈ aleph1In M.carrier, ∀ p ∈ (Q.eval hG).P,
          ∃ q ∈ (Q.eval hG).P, (Q.eval hG).Le q p ∧
            ∃ x ∈ q, ∀ β ∈ γ, ZFSet.pair x β ∉ val G E) ∧
        (∀ q ∈ ocaFinSubsetsIn M.carrier X, ∀ x ∈ q,
          ∃ δ ∈ aleph1In M.carrier, ZFSet.pair x δ ∈ val G E) ∧
        (∀ q ∈ ocaFinSubsetsIn M.carrier X, ∀ x ∈ q, ∀ δ₁ ∈ aleph1In M.carrier,
          ∀ δ₂ ∈ aleph1In M.carrier,
            ZFSet.pair x δ₁ ∈ val G E → ZFSet.pair x δ₂ ∈ val G E → δ₁ = δ₂) := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  let P := collapsePoset M.carrier
  let S := ocaFinSubsetsIn M.carrier X
  have hSM : S ∈ M.carrier := ocaFinSubsetsIn_mem hXM
  have h1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hFM : finSeqs ZFSet.omega.{u} ∈ M.carrier := finSeqs_mem_of_mem TransitiveModel.omega_mem
  have hX1M : ZFSet.prod X (aleph1In M.carrier) ∈ M.carrier := TransitiveModel.prod_mem hXM h1M
  have hPoolPM : subCheckPool P S ∈ M.carrier := subCheckPool_mem P hSM
  have hPoolLeM : subCheckPool P (ZFSet.prod S S) ∈ M.carrier :=
    subCheckPool_mem P (TransitiveModel.prod_mem hSM hSM)
  have hPoolOneM : dom (check P.one S) ∈ M.carrier := dom_mem (check_mem P.one_mem hSM)
  have hPoolEM : subCheckPool P (ZFSet.prod X (aleph1In M.carrier)) ∈ M.carrier :=
    subCheckPool_mem P hX1M
  obtain ⟨A, fP, fLe, fOne, fE, hAM, hAAnti, hADense, hfPM, hfLeM, hfOneM, hfEM,
    hfPF, hfLeF, hfOneF, hfEF, hForceA⟩ :=
    collapsePoset_oca_named_antichain_choice M hXM hXSub hBM hBSymm hNot
  have hRanPNames : ∀ τ ∈ ran fP, IsName P.P τ := fun τ hτ => by
    obtain ⟨a, haτ⟩ := mem_ran.mp hτ
    exact isName_of_mem_subCheckPool P hSM (ZFSet.pair_mem_prod.mp (hfPF.1 haτ)).2
  have hRanLeNames : ∀ τ ∈ ran fLe, IsName P.P τ := fun τ hτ => by
    obtain ⟨a, haτ⟩ := mem_ran.mp hτ
    exact isName_of_mem_subCheckPool P (TransitiveModel.prod_mem hSM hSM)
      (ZFSet.pair_mem_prod.mp (hfLeF.1 haτ)).2
  have hRanOneNames : ∀ τ ∈ ran fOne, IsName P.P τ := fun τ hτ => by
    obtain ⟨a, haτ⟩ := mem_ran.mp hτ
    obtain ⟨q, _, rfl⟩ := mem_dom_check_iff.mp (ZFSet.pair_mem_prod.mp (hfOneF.1 haτ)).2
    exact isName_check P.one_mem_P q
  have hRanENames : ∀ τ ∈ ran fE, IsName P.P τ := fun τ hτ => by
    obtain ⟨a, haτ⟩ := mem_ran.mp hτ
    exact isName_of_mem_subCheckPool P hX1M (ZFSet.pair_mem_prod.mp (hfEF.1 haτ)).2
  let QP := mixOverAntichain P A fP
  let QLe := mixOverAntichain P A fLe
  let QOne := mixOverAntichain P A fOne
  let QE := mixOverAntichain P A fE
  have hQPM : QP ∈ M.carrier := mixOverAntichain_mem P hAM hfPM
  have hQLeM : QLe ∈ M.carrier := mixOverAntichain_mem P hAM hfLeM
  have hQOneM : QOne ∈ M.carrier := mixOverAntichain_mem P hAM hfOneM
  have hQEM : QE ∈ M.carrier := mixOverAntichain_mem P hAM hfEM
  have hQPN : IsName P.P QP := isName_mixOverAntichain P hRanPNames
  have hQLeN : IsName P.P QLe := isName_mixOverAntichain P hRanLeNames
  have hQOneN : IsName P.P QOne := isName_mixOverAntichain P hRanOneNames
  have hQEN : IsName P.P QE := isName_mixOverAntichain P hRanENames
  -- In every generic extension, `G` meets `A`, and the mixed names satisfy the formula.
  have hEvalGood : ∀ (G : Set ZFSet.{u}) (hG : IsGeneric P G),
      let MG := (M.extend P hG).carrier
      haveI : TransitiveModel MG := (M.extend P hG).model
      ((∃ hRaw : IsRawForcingPoset (val G QP) (val G QLe) (val G QOne),
        IsProperIn MG (mkForcingPosetOfRaw ⟨QP, hQPM, hQPN, rfl⟩ ⟨QLe, hQLeM, hQLeN, rfl⟩
          ⟨QOne, hQOneM, hQOneN, rfl⟩ hRaw)) ∧
      val G QP ⊆ S ∧
      (∀ q ∈ val G QP, ∀ x ∈ q, ∀ y ∈ q, x ≠ y → OCAOpenPair B x y) ∧
      (∀ q₁ ∈ val G QP, ∀ q₂ ∈ val G QP, ZFSet.pair q₁ q₂ ∈ val G QLe ↔ q₂ ⊆ q₁) ∧
      (∀ γ ∈ aleph1In M.carrier, ∀ p ∈ val G QP,
        ∃ q ∈ val G QP, ZFSet.pair q p ∈ val G QLe ∧
          ∃ x ∈ q, ∀ β ∈ γ, ZFSet.pair x β ∉ val G QE)) ∧
      (∀ q ∈ S, ∀ x ∈ q, ∃ δ ∈ aleph1In M.carrier, ZFSet.pair x δ ∈ val G QE) ∧
      (∀ q ∈ S, ∀ x ∈ q, ∀ δ₁ ∈ aleph1In M.carrier, ∀ δ₂ ∈ aleph1In M.carrier,
        ZFSet.pair x δ₁ ∈ val G QE → ZFSet.pair x δ₂ ∈ val G QE → δ₁ = δ₂) := by
    intro G hG
    let MG := (M.extend P hG).carrier
    have : TransitiveModel MG := (M.extend P hG).model
    have hSubM := subset_genericExtension P hG.one_mem
    let DA := ZFSet.sep (fun p => ∃ a ∈ A, P.Le p a) P.P
    have hDAM : DA ∈ M.carrier := TransitiveModel.sep_mem_of_definable
      ((Delta0Pred.bex_const hTrans hAM (P.delta0_le 1 0)).toDefinable.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ]) P.P_mem
    have hDADense : P.IsDense DA := fun p hp => by
      obtain ⟨a, haA, w, hwP, hwp, hwa⟩ := hADense p hp
      exact ⟨w, ZFSet.mem_sep.mpr ⟨hwP, a, haA, hwa⟩, hwp⟩
    obtain ⟨p, hpG, hpDA⟩ := hG.meets_dense DA hDAM hDADense
    obtain ⟨_, a, haA, hpa⟩ := ZFSet.mem_sep.mp hpDA
    have haG : a ∈ G := hG.upward hpG (hAAnti.1 haA) hpa
    have hVP : val G QP = val G (apply fP a) := val_mixOverAntichain P hG hAAnti
      (isFunction_of_isFunc hfPF) haA ((dom_eq_of_isFunc hfPF).symm ▸ haA) haG
    have hVLe : val G QLe = val G (apply fLe a) := val_mixOverAntichain P hG hAAnti
      (isFunction_of_isFunc hfLeF) haA ((dom_eq_of_isFunc hfLeF).symm ▸ haA) haG
    have hVOne : val G QOne = val G (apply fOne a) := val_mixOverAntichain P hG hAAnti
      (isFunction_of_isFunc hfOneF) haA ((dom_eq_of_isFunc hfOneF).symm ▸ haA) haG
    have hVE : val G QE = val G (apply fE a) := val_mixOverAntichain P hG hAAnti
      (isFunction_of_isFunc hfEF) haA ((dom_eq_of_isFunc hfEF).symm ▸ haA) haG
    let ρA := envCons (apply fP a) (envCons (apply fLe a) (envCons (apply fOne a)
      (envCons (check P.one S) (envCons (check P.one B) (envCons (apply fE a)
        (envCons (check P.one (aleph1In M.carrier))
          (envCons (check P.one (finSeqs ZFSet.omega.{u})) (fun _ => ∅))))))))
    have hρAM : ∀ i, ρA i ∈ M.carrier := fun
      | 0 => hTrans hPoolPM (apply_mem_codomain hfPF haA)
      | 1 => hTrans hPoolLeM (apply_mem_codomain hfLeF haA)
      | 2 => hTrans hPoolOneM (apply_mem_codomain hfOneF haA)
      | 3 => check_mem P.one_mem hSM | 4 => check_mem P.one_mem hBM
      | 5 => hTrans hPoolEM (apply_mem_codomain hfEF haA)
      | 6 => check_mem P.one_mem h1M | 7 => check_mem P.one_mem hFM
      | _ + 8 => TransitiveModel.empty_mem M.carrier
    have hρAN : ∀ i, IsName P.P (ρA i) := fun
      | 0 => isName_of_mem_subCheckPool P hSM (apply_mem_codomain hfPF haA)
      | 1 => isName_of_mem_subCheckPool P (TransitiveModel.prod_mem hSM hSM)
          (apply_mem_codomain hfLeF haA)
      | 2 => by
          dsimp only [ρA, envCons]
          obtain ⟨q, _, hEq⟩ := mem_dom_check_iff.mp (apply_mem_codomain hfOneF haA)
          exact hEq ▸ isName_check P.one_mem_P q
      | 3 => isName_check P.one_mem_P S | 4 => isName_check P.one_mem_P B
      | 5 => isName_of_mem_subCheckPool P hX1M (apply_mem_codomain hfEF haA)
      | 6 => isName_check P.one_mem_P (aleph1In M.carrier)
      | 7 => isName_check P.one_mem_P (finSeqs ZFSet.omega.{u}) | _ + 8 => isName_empty P.P
    have hReal : Realize MG ZFFormula.ocaGoodPosetNamedF (val G ∘ ρA) :=
      (truth_lemma hG ZFFormula.ocaGoodPosetNamedF hρAM hρAN).mpr ⟨a, haG, hForceA a haA⟩
    have hEnvEq : (val G ∘ ρA) =
        envCons (val G QP) (envCons (val G QLe) (envCons (val G QOne)
          (envCons S (envCons B (envCons (val G QE) (envCons (aleph1In M.carrier)
            (envCons (finSeqs ZFSet.omega.{u}) (fun _ => ∅)))))))) := by
      funext i; rcases i with _ | _ | _ | _ | _ | _ | _ | _ | i
      · exact hVP.symm
      · exact hVLe.symm
      · exact hVOne.symm
      · exact val_check hG.one_mem _
      · exact val_check hG.one_mem _
      · exact hVE.symm
      · exact val_check hG.one_mem _
      · exact val_check hG.one_mem _
      · exact val_empty G
    have hVPM : val G QP ∈ MG := ⟨QP, hQPM, hQPN, rfl⟩
    have hVLeM : val G QLe ∈ MG := ⟨QLe, hQLeM, hQLeN, rfl⟩
    have hVOneM : val G QOne ∈ MG := ⟨QOne, hQOneM, hQOneN, rfl⟩
    have hVEM : val G QE ∈ MG := ⟨QE, hQEM, hQEN, rfl⟩
    rw [hEnvEq, ZFFormula.ocaGoodPosetNamedF, realize_and,
      realize_ocaGoodPosetF hVPM hVLeM hVOneM (hSubM hBM) hVEM (hSubM h1M),
      realize_ocaInjF (M := MG) (show S ∈ MG from hSubM hSM) hVEM
        (show aleph1In M.carrier ∈ MG from hSubM h1M)] at hReal
    exact ⟨hReal.1, hReal.2.1, hReal.2.2⟩
  let QData : ForcedPosetData M P := {
    B := insert QOne (niceNamePool M.carrier P.P QP)
    qP := QP
    qLe := QLe
    qOne := QOne
    B_mem := TransitiveModel.insert_mem hQOneM (niceNamePool_mem P.P_mem hQPM)
    Q_P_mem := hQPM
    Q_le_mem := hQLeM
    Q_one_mem := hQOneM
    B_names := fun τ hτ => (ZFSet.mem_insert_iff.mp hτ).elim (fun h => h ▸ hQOneN)
      (fun h => ((mem_niceNamePool P.P_mem hQPM).mp h).2.2)
    Q_P_name := hQPN
    Q_le_name := hQLeN
    Q_one_name := hQOneN
    Q_one_mem_B := ZFSet.mem_insert_iff.mpr (Or.inl rfl)
    evalPoset := fun {G} hG => by
      let MG := (M.extend P hG).carrier
      have : TransitiveModel MG := (M.extend P hG).model
      have hVPM : val G QP ∈ MG := ⟨QP, hQPM, hQPN, rfl⟩
      have hVLeM : val G QLe ∈ MG := ⟨QLe, hQLeM, hQLeN, rfl⟩
      have hVOneM : val G QOne ∈ MG := ⟨QOne, hQOneM, hQOneN, rfl⟩
      obtain ⟨⟨⟨hRaw, _⟩, _⟩, _⟩ := hEvalGood G hG
      exact ⟨mkForcingPosetOfRaw hVPM hVLeM hVOneM hRaw, rfl, rfl, rfl⟩
    B_full := fun r hrP σ hσM hσN hrMem => by
      obtain ⟨τ, hτPool, hEq⟩ := niceNamePool_full M P hQPM hQPN r hrP σ hσM hσN hrMem
      exact ⟨τ, ZFSet.mem_insert_iff.mpr (Or.inr hτPool), hEq⟩
  }
  refine ⟨QData, QE, hQEM, hQEN, fun G hG => ?_⟩
  let MG := (M.extend P hG).carrier
  have : TransitiveModel MG := (M.extend P hG).model
  have hVPM : val G QP ∈ MG := ⟨QP, hQPM, hQPN, rfl⟩
  have hVLeM : val G QLe ∈ MG := ⟨QLe, hQLeM, hQLeN, rfl⟩
  have hVOneM : val G QOne ∈ MG := ⟨QOne, hQOneM, hQOneN, rfl⟩
  obtain ⟨⟨⟨hRaw, hProp⟩, hSubS, hOpen, hLe, hDense⟩, hTot, hFun⟩ := hEvalGood G hG
  have hQEq : QData.eval hG = mkForcingPosetOfRaw hVPM hVLeM hVOneM hRaw := by
    have h1 := QData.eval_P hG
    have h2 := QData.eval_le hG
    have h3 := QData.eval_one hG
    cases hQ : QData.eval hG
    simp only [hQ] at h1 h2 h3
    congr
  rw [hQEq]
  exact ⟨hProp, hSubS, hOpen, hLe, hDense, hTot, hFun⟩

/-! ### The dense sets and the application of `PFA` -/

/-- Definability of "`p` forces `(x, δ)ˇ ∈ E`" for `x ∈ X` and `δ < ω₁`. -/
theorem definable3_forcesMem_check_pair (M : CTM.{u}) (P : ForcingPoset M.carrier)
    {X E : ZFSet.{u}} (hXM : X ∈ M.carrier) (hEM : E ∈ M.carrier) :
    Definable3 M.carrier (fun p x δ => x ∈ X ∧ δ ∈ aleph1In M.carrier ∧
      ForcesMem P p (check P.one (ZFSet.pair x δ)) E) := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have hNe := TransitiveModel.nonempty (M := M.carrier)
  have h1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hX1M : ZFSet.prod X (aleph1In M.carrier) ∈ M.carrier := TransitiveModel.prod_mem hXM h1M
  have hDomM : dom (check P.one (ZFSet.prod X (aleph1In M.carrier))) ∈ M.carrier :=
    dom_mem (check_mem P.one_mem hX1M)
  have hFM : Definable2 M.carrier (fun p π => ForcesMem P p π E) := by
    let params : ℕ → ZFSet.{u} := fun | 0 => P.P | 1 => P.le | _ => E
    refine ⟨(ZFFormula.forcesMemF 1 3 0 2 5), params, fun i => by
        rcases i with _ | _ | i <;> [exact P.P_mem; exact P.le_mem; exact hEM],
      fun ρ hρ => ?_⟩
    exact (realize_forcesMemF (ρ := interleave ρ params) (iP := 1) (iLe := 3) (ip := 0)
      (iσ := 2) (iτ := 5) P
      (by change interleave ρ params (2 * 0 + 1) = _; rw [interleave_odd]; rfl)
      (by change interleave ρ params (2 * 1 + 1) = _; rw [interleave_odd]; rfl)
      (by change interleave ρ params (2 * 1) ∈ _; rw [interleave_even]; exact hρ 1)
      (by change interleave ρ params (2 * 2 + 1) ∈ _; rw [interleave_odd]; exact hEM)).symm
  refine ((Delta0Pred.mem_const hXM 1).toDefinable.and
    ((Delta0Pred.mem_const h1M 2).toDefinable.and
      (DefinablePred.bex_const hTrans hX1M
        ((Delta0Pred.isPair hTrans hNe 2 3 0).toDefinable.and
          (DefinablePred.bex_const hTrans hDomM
            (((definable2_check P.one_mem).reindex (fun | 0 => 1 | 1 => 0 | n => n)).and
              (hFM.reindex (fun | 0 => 2 | 1 => 0 | n => n)))))))).of_iff fun ρ _ => ?_
  simp only [Function.comp_apply, envCons_zero, envCons_succ]
  refine and_congr_right fun hxX => and_congr_right fun hδ => ?_
  constructor
  · rintro ⟨_, _, rfl, _, _, rfl, hF⟩
    exact hF
  · intro hF
    exact ⟨ZFSet.pair (ρ 1) (ρ 2), ZFSet.pair_mem_prod.mpr ⟨hxX, hδ⟩, rfl,
      check P.one (ZFSet.pair (ρ 1) (ρ 2)),
      mem_dom_check_iff.mpr ⟨_, ZFSet.pair_mem_prod.mpr ⟨hxX, hδ⟩, rfl⟩, rfl, hF⟩

/-- Definability of "`x ∈ X` and `p` forces `x̌ ∈ τ`". -/
theorem definable3_forcesMem_check (M : CTM.{u}) (P : ForcingPoset M.carrier)
    {X : ZFSet.{u}} (hXM : X ∈ M.carrier) :
    Definable3 M.carrier (fun p τ x => x ∈ X ∧ ForcesMem P p (check P.one x) τ) := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have hFM3 : Definable3 M.carrier (fun p c τ => ForcesMem P p c τ) := by
    let params : ℕ → ZFSet.{u} := fun | 0 => P.P | _ => P.le
    refine ⟨ZFFormula.forcesMemF 1 3 0 2 4, params, fun i => by
        cases i <;> [exact P.P_mem; exact P.le_mem], fun ρ hρ => ?_⟩
    exact (realize_forcesMemF (ρ := interleave ρ params) (iP := 1) (iLe := 3) (ip := 0)
      (iσ := 2) (iτ := 4) P
      (by change interleave ρ params (2 * 0 + 1) = _; rw [interleave_odd]; rfl)
      (by change interleave ρ params (2 * 1 + 1) = _; rw [interleave_odd]; rfl)
      (by change interleave ρ params (2 * 1) ∈ _; rw [interleave_even]; exact hρ 1)
      (by change interleave ρ params (2 * 2) ∈ _; rw [interleave_even]; exact hρ 2)).symm
  refine ((Delta0Pred.mem_const hXM 2).toDefinable.and
    (DefinablePred.bex_const hTrans (dom_mem (check_mem P.one_mem hXM))
      (((definable2_check P.one_mem).reindex (fun | 0 => 3 | 1 => 0 | n => n)).and
        (hFM3.reindex (fun | 0 => 1 | 1 => 0 | 2 => 2 | n => n))))).of_iff fun ρ _ => ?_
  simp only [Function.comp_apply, envCons_zero, envCons_succ]
  refine and_congr_right fun hxX => ?_
  exact ⟨fun ⟨_, _, hEq, hF⟩ => hEq ▸ hF,
    fun hF => ⟨check P.one (ρ 2), mem_dom_check_iff.mpr ⟨ρ 2, hxX, rfl⟩, rfl, hF⟩⟩

/-- The `ℵ₁` dense subsets `E γ` of `collapsePoset M * Q` used in `pfaIn_implies_ocaIn`: a
condition `(p, τ)` is in `E γ` if `p` forces some `x̌ ∈ τ` and `(x, δ)ˇ ∈ Ė` with `δ ≥ γ`. -/
theorem oca_twoStep_named_dense_family (M : CTM.{u})
    {X E : ZFSet.{u}} (hXM : X ∈ M.carrier) (hEM : E ∈ M.carrier)
    (hEN : IsName (collapsePoset M.carrier).P E)
    (Q : ForcedPosetData M (collapsePoset M.carrier))
    (hQDense : ∀ (G : Set ZFSet.{u}) (hG : IsGeneric (collapsePoset M.carrier) G),
      (Q.eval hG).P ⊆ ocaFinSubsetsIn M.carrier X ∧
      (∀ γ ∈ aleph1In M.carrier, ∀ p ∈ (Q.eval hG).P,
        ∃ q ∈ (Q.eval hG).P, (Q.eval hG).Le q p ∧ ∃ x ∈ q, ∀ β ∈ γ, ZFSet.pair x β ∉ val G E) ∧
      ∀ q ∈ ocaFinSubsetsIn M.carrier X, ∀ x ∈ q,
        ∃ δ ∈ aleph1In M.carrier, ZFSet.pair x δ ∈ val G E) :
    ∃ 𝒟 ∈ M.carrier, HasInjectionIn M.carrier 𝒟 (aleph1In M.carrier) ∧
      (∀ γ ∈ aleph1In M.carrier,
        ZFSet.sep (fun pr => ∃ p ∈ (collapsePoset M.carrier).P, ∃ τ ∈ Q.B,
          pr = ZFSet.pair p τ ∧
          ∃ x ∈ X, ForcesMem (collapsePoset M.carrier) p
            (check (collapsePoset M.carrier).one x) τ ∧
          ∃ δ ∈ aleph1In M.carrier, δ ∉ γ ∧ ForcesMem (collapsePoset M.carrier) p
            (check (collapsePoset M.carrier).one (ZFSet.pair x δ)) E)
          (twoStepPoset M (collapsePoset M.carrier) Q).P ∈ 𝒟) ∧
      (∀ D ∈ 𝒟, (twoStepPoset M (collapsePoset M.carrier) Q).IsDense D) := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have hNe := TransitiveModel.nonempty (M := M.carrier)
  let P := collapsePoset M.carrier
  let S := ocaFinSubsetsIn M.carrier X
  have hSM : S ∈ M.carrier := ocaFinSubsetsIn_mem hXM
  have h1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  let R := twoStepPoset M P Q
  have hFMemCheckDef := definable3_forcesMem_check M P hXM
  have hFPairDef := definable3_forcesMem_check_pair M P hXM hEM
  let Body (γ pr : ZFSet.{u}) : Prop := ∃ p ∈ P.P, ∃ τ ∈ Q.B, pr = ZFSet.pair p τ ∧
    ∃ x ∈ X, ForcesMem P p (check P.one x) τ ∧
      ∃ δ ∈ aleph1In M.carrier, δ ∉ γ ∧ ForcesMem P p (check P.one (ZFSet.pair x δ)) E
  let E' (γ : ZFSet.{u}) : ZFSet.{u} := ZFSet.sep (Body γ) R.P
  have hEDef : Definable2 M.carrier Body :=
    (DefinablePred.bex_const hTrans P.P_mem (DefinablePred.bex_const hTrans Q.B_mem
      ((Delta0Pred.isPair hTrans hNe 1 0 3).toDefinable.and
        (DefinablePred.bex_const hTrans hXM
          ((hFMemCheckDef.reindex (fun | 0 => 2 | 1 => 1 | 2 => 0 | n => n)).and
            (DefinablePred.bex_const hTrans h1M
              ((Delta0Pred.mem hNe 0 4).toDefinable.not.and
                (hFPairDef.reindex (fun | 0 => 3 | 1 => 1 | 2 => 0 | n => n))))))))).of_iff
      fun ρ _ => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ, Body]
        refine exists_congr fun p => and_congr_right fun _ =>
          exists_congr fun τ => and_congr_right fun _ => and_congr_right fun _ =>
          exists_congr fun x => and_congr_right fun hx => ?_
        refine and_congr (and_iff_right hx) (exists_congr fun δ => and_congr_right fun hδ => ?_)
        exact and_congr_right fun _ => ⟨fun ⟨_, _, hF⟩ => hF, fun hF => ⟨hx, hδ, hF⟩⟩
  have hEMem : ∀ γ ∈ aleph1In M.carrier, E' γ ∈ M.carrier := fun γ hγ =>
    TransitiveModel.sep_mem_of_definable ((hEDef.spec (hTrans h1M hγ)).of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ]) R.P_mem
  have hEqDef : Definable2 M.carrier (fun γ D => D = E' γ) := by
    have h1 : Definable2 M.carrier (fun γ D => ∀ pr ∈ D, pr ∈ R.P ∧ Body γ pr) :=
      (DefinablePred.ball hTrans 1 ((Delta0Pred.mem_const R.P_mem 0).toDefinable.and
        (hEDef.reindex (fun | 0 => 1 | 1 => 0 | n => n)))).of_iff fun _ _ => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ]
    have h2 : Definable2 M.carrier (fun γ D => ∀ pr ∈ R.P, Body γ pr → pr ∈ D) :=
      (DefinablePred.ball_const hTrans R.P_mem
        ((hEDef.reindex (fun | 0 => 1 | 1 => 0 | n => n)).imp
          (Delta0Pred.mem hNe 0 2).toDefinable)).of_iff fun _ _ => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ]
    refine (h1.and h2).of_iff fun ρ _ => ?_
    constructor
    · rintro ⟨hf, hb⟩; ext pr; rw [ZFSet.mem_sep]
      exact ⟨fun h => hf pr h, fun ⟨hR, hB⟩ => hb pr hR hB⟩
    · intro hEq; dsimp only at hEq; rw [hEq]
      exact ⟨fun pr h => ZFSet.mem_sep.mp h, fun pr hR hB => ZFSet.mem_sep.mpr ⟨hR, hB⟩⟩
  let 𝒟 := ZFSet.sep (fun D => ∃ γ ∈ aleph1In M.carrier, D = E' γ)
    (TransitiveModel.powersetIn M.carrier R.P)
  have h𝒟M : 𝒟 ∈ M.carrier := TransitiveModel.sep_mem_of_definable
    ((DefinablePred.bex_const hTrans h1M hEqDef).of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ]) (TransitiveModel.powersetIn_mem R.P_mem)
  have hEIn : ∀ γ ∈ aleph1In M.carrier, E' γ ∈ 𝒟 := fun γ hγ => ZFSet.mem_sep.mpr
    ⟨(TransitiveModel.mem_powersetIn R.P_mem).mpr ⟨hEMem γ hγ, ZFSet.sep_subset⟩, γ, hγ, rfl⟩
  have h𝒟Inj : HasInjectionIn M.carrier 𝒟 (aleph1In M.carrier) := by
    let g := ZFSet.sep (fun pr => ∃ γ ∈ aleph1In M.carrier, ∃ D ∈ 𝒟,
        pr = ZFSet.pair γ D ∧ D = E' γ) (ZFSet.prod (aleph1In M.carrier) 𝒟)
    have hgM : g ∈ M.carrier := TransitiveModel.sep_mem_of_definable
      ((DefinablePred.bex_const hTrans h1M (DefinablePred.bex_const hTrans h𝒟M
        ((Delta0Pred.isPair hTrans hNe 1 0 2).toDefinable.and
          (hEqDef.reindex (fun | 0 => 1 | 1 => 0 | n => n))))).of_iff fun _ _ => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ])
      (TransitiveModel.prod_mem h1M h𝒟M)
    refine hasInjectionIn_of_hasSurjectionIn h𝒟M h1M ⟨g, hgM, ⟨ZFSet.sep_subset, fun γ hγ => ?_⟩,
      fun D hD => ?_⟩
    · refine ⟨E' γ, ZFSet.mem_sep.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨hγ, hEIn γ hγ⟩, γ, hγ, E' γ, hEIn γ hγ, rfl, rfl⟩,
        fun D' hD' => ?_⟩
      obtain ⟨_, _, _, _, _, hp, hEq⟩ := ZFSet.mem_sep.mp hD'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; exact hEq
    · obtain ⟨_, γ, hγ, rfl⟩ := ZFSet.mem_sep.mp hD
      exact ⟨γ, hγ, ZFSet.mem_sep.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨hγ, hD⟩, γ, hγ, E' γ, hD, rfl, rfl⟩⟩
  refine ⟨𝒟, h𝒟M, h𝒟Inj, hEIn, fun D hD => ?_⟩
  obtain ⟨_, γ, hγ, rfl⟩ := ZFSet.mem_sep.mp hD
  intro pr hpr
  obtain ⟨_, p, hpP, τ, hτB, rfl, hMem⟩ := ZFSet.mem_sep.mp (show pr ∈ twoStepP M P Q from hpr)
  obtain ⟨G, hG, hpG⟩ := exists_generic M P hpP
  have hτVal : val G τ ∈ (Q.eval hG).P := by
    rw [Q.eval_P hG]
    exact (truth_mem hG (hTrans Q.B_mem hτB) Q.Q_P_mem (Q.B_names τ hτB) Q.Q_P_name).mpr
      ⟨p, hpG, hMem⟩
  obtain ⟨hSubS, hDenseQ, hTot⟩ := hQDense G hG
  obtain ⟨q, hqP, hqLe, x, hxq, hxNo⟩ := hDenseQ γ hγ (val G τ) hτVal
  have hqS : q ∈ S := hSubS hqP
  have hqM : q ∈ M.carrier := hTrans hSM hqS
  have hxX : x ∈ X := ((mem_ocaFinSubsetsIn hXM).mp hqS).2.1 hxq
  have hxM : x ∈ M.carrier := hTrans hXM hxX
  obtain ⟨δ, hδ1, hxδ⟩ := hTot q hqS x hxq
  have hδγ : δ ∉ γ := fun h => hxNo δ h hxδ
  have hxδM : ZFSet.pair x δ ∈ M.carrier :=
    TransitiveModel.pair_mem hxM (hTrans h1M hδ1)
  have hqChkP : val G (check P.one q) ∈ val G Q.qP := by
    rwa [val_check hG.one_mem, ← Q.eval_P hG]
  have hqChkLe : val G (opairName P.one (check P.one q) τ) ∈ val G Q.qLe := by
    rw [val_opairName hG.one_mem, val_check hG.one_mem, ← Q.eval_le hG]; exact hqLe
  have hxδChk : val G (check P.one (ZFSet.pair x δ)) ∈ val G E := by
    rwa [val_check hG.one_mem]
  obtain ⟨p₁, hp₁G, hp₁F⟩ := (truth_mem hG (check_mem P.one_mem hqM) Q.Q_P_mem
    (isName_check P.one_mem_P q) Q.Q_P_name).mp hqChkP
  obtain ⟨p₂, hp₂G, hp₂F⟩ := (truth_mem hG
    (opairName_mem P.one_mem (check_mem P.one_mem hqM) (hTrans Q.B_mem hτB)) Q.Q_le_mem
    (isName_opairName P.one_mem_P (isName_check P.one_mem_P q) (Q.B_names τ hτB))
    Q.Q_le_name).mp hqChkLe
  obtain ⟨p₃, hp₃G, hp₃F⟩ := (truth_mem hG (check_mem P.one_mem hxδM) hEM
    (isName_check P.one_mem_P _) hEN).mp hxδChk
  obtain ⟨p12, hp12G, hp12_1, hp12_2⟩ := hG.directed hp₁G hp₂G
  obtain ⟨p123, hp123G, hp123_12, hp123_3⟩ := hG.directed hp12G hp₃G
  obtain ⟨p', hp'G, hp'p, hp'123⟩ := hG.directed hpG hp123G
  have hp'P : p' ∈ P.P := hG.subset hp'G
  have hp'1 : ForcesMem P p' (check P.one q) Q.qP :=
    hp₁F.mono (hp'123.trans (hp123_12.trans hp12_1))
  have hp'2 : ForcesMem P p' (opairName P.one (check P.one q) τ) Q.qLe :=
    hp₂F.mono (hp'123.trans (hp123_12.trans hp12_2))
  have hp'3 : ForcesMem P p' (check P.one (ZFSet.pair x δ)) E := hp₃F.mono (hp'123.trans hp123_3)
  obtain ⟨τ', hτ'B, hτ'Eq⟩ := Q.B_full p' hp'P (check P.one q) (check_mem P.one_mem hqM)
    (isName_check P.one_mem_P q) hp'1
  have hτ'Mem : ForcesMem P p' τ' Q.qP :=
    (forcesMem_iff_forall_generic M P hp'P (hTrans Q.B_mem hτ'B) Q.Q_P_mem
      (Q.B_names τ' hτ'B) Q.Q_P_name).mpr fun G' hG' hp'G' => by
        rw [(truth_eq hG' (hTrans Q.B_mem hτ'B) (check_mem P.one_mem hqM)
          (Q.B_names τ' hτ'B) (isName_check P.one_mem_P q)).mpr ⟨p', hp'G', hτ'Eq⟩]
        exact (truth_mem hG' (check_mem P.one_mem hqM) Q.Q_P_mem
          (isName_check P.one_mem_P q) Q.Q_P_name).mpr ⟨p', hp'G', hp'1⟩
  have hτ'Le : ForcesMem P p' (opairName P.one τ' τ) Q.qLe :=
    (forcesMem_iff_forall_generic M P hp'P
      (opairName_mem P.one_mem (hTrans Q.B_mem hτ'B) (hTrans Q.B_mem hτB)) Q.Q_le_mem
      (isName_opairName P.one_mem_P (Q.B_names τ' hτ'B) (Q.B_names τ hτB))
      Q.Q_le_name).mpr fun G' hG' hp'G' => by
        rw [val_opairName hG'.one_mem,
          (truth_eq hG' (hTrans Q.B_mem hτ'B) (check_mem P.one_mem hqM)
            (Q.B_names τ' hτ'B) (isName_check P.one_mem_P q)).mpr ⟨p', hp'G', hτ'Eq⟩,
          ← val_opairName hG'.one_mem]
        exact (truth_mem hG'
          (opairName_mem P.one_mem (check_mem P.one_mem hqM) (hTrans Q.B_mem hτB))
          Q.Q_le_mem (isName_opairName P.one_mem_P (isName_check P.one_mem_P q)
            (Q.B_names τ hτB)) Q.Q_le_name).mpr ⟨p', hp'G', hp'2⟩
  have hxInτ' : ForcesMem P p' (check P.one x) τ' :=
    (forcesMem_iff_forall_generic M P hp'P (check_mem P.one_mem hxM) (hTrans Q.B_mem hτ'B)
      (isName_check P.one_mem_P x) (Q.B_names τ' hτ'B)).mpr fun G' hG' hp'G' => by
        rw [(truth_eq hG' (hTrans Q.B_mem hτ'B) (check_mem P.one_mem hqM)
          (Q.B_names τ' hτ'B) (isName_check P.one_mem_P q)).mpr ⟨p', hp'G', hτ'Eq⟩,
          val_check hG'.one_mem, val_check hG'.one_mem]
        exact hxq
  have hp'τ'R : ZFSet.pair p' τ' ∈ R.P := mem_twoStepP.mpr ⟨hp'P, hτ'B, hτ'Mem⟩
  exact ⟨ZFSet.pair p' τ', ZFSet.mem_sep.mpr ⟨hp'τ'R, p', hp'P, τ', hτ'B, rfl,
    x, hxX, hxInτ', δ, hδ1, hδγ, hp'3⟩, twoStepPoset_le_iff.mpr ⟨hp'τ'R, hpr, hp'p, hτ'Le⟩⟩

/-- **`PFA` implies the full Open Coloring Axiom** inside any countable transitive model `M`.
If `X ⊆ ω^ω` is not `σ`-`K₁`-homogeneous, the two-step proper iteration of `collapsePoset M`
with the forced ccc poset of `collapsePoset_oca_namedForcedPosetData` adds an uncountable
`K₀`-homogeneous subset of `X`; applying `PFAIn M` to the `ℵ₁` dense sets of
`oca_twoStep_named_dense_family` gives one inside `M`. -/
theorem pfaIn_implies_ocaIn (M : CTM.{u}) (hPFA : PFAIn M.carrier) :
    OCAIn M.carrier := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have hNe := TransitiveModel.nonempty (M := M.carrier)
  intro X hXM hXSub B hBM _ hBSymm
  by_cases hSig : OCASigmaK1HomIn M.carrier X B
  · exact Or.inr hSig
  left
  let P := collapsePoset M.carrier
  have h1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  obtain ⟨Q, E, hEM, hEN, hQProps⟩ :=
    collapsePoset_oca_namedForcedPosetData M hXM hXSub hBM hBSymm hSig
  let R := twoStepPoset M P Q
  have hRProp : IsProperIn M.carrier R :=
    twoStep_isProper M P Q (isProperIn_of_isSigmaClosed P collapsePoset_isSigmaClosed)
      fun G hG => (hQProps G hG).1
  obtain ⟨𝒟, h𝒟M, h𝒟Inj, hEIn𝒟, h𝒟Dense⟩ :=
    oca_twoStep_named_dense_family M hXM hEM hEN Q fun G hG =>
      ⟨(hQProps G hG).2.1, (hQProps G hG).2.2.2.2.1, (hQProps G hG).2.2.2.2.2.1⟩
  have hFMemCheckDef := definable3_forcesMem_check M P hXM
  have hFPairDef := definable3_forcesMem_check_pair M P hXM hEM
  obtain ⟨H, hHM, hHSub, _, _, hHDir, hHMeets⟩ := hPFA R hRProp 𝒟 h𝒟M h𝒟Inj h𝒟Dense
  let HX := ZFSet.sep (fun x => ∃ pr ∈ H, ∃ p ∈ P.P, ∃ τ ∈ Q.B,
      pr = ZFSet.pair p τ ∧ x ∈ X ∧ ForcesMem P p (check P.one x) τ) X
  have hHXM : HX ∈ M.carrier := TransitiveModel.sep_mem_of_definable
    ((DefinablePred.bex_const hTrans hHM (DefinablePred.bex_const hTrans P.P_mem
      (DefinablePred.bex_const hTrans Q.B_mem
        ((Delta0Pred.isPair hTrans hNe 1 0 2).toDefinable.and
          (hFMemCheckDef.reindex (fun | 0 => 1 | 1 => 0 | 2 => 3 | n => n)))))).of_iff
      fun _ _ => by simp only [Function.comp_apply, envCons_zero, envCons_succ]) hXM
  -- Two members of `H` cannot force different values of `Ė` at the same point.
  have hCommon : ∀ pr₁ ∈ H, ∀ pr₂ ∈ H, ∃ r ∈ P.P, ∃ σ ∈ Q.B, ZFSet.pair r σ ∈ H ∧
      ∀ p₁ τ₁ p₂ τ₂, pr₁ = ZFSet.pair p₁ τ₁ → pr₂ = ZFSet.pair p₂ τ₂ →
        P.Le r p₁ ∧ P.Le r p₂ ∧ ForcesMem P r σ Q.qP ∧
        ForcesMem P r (opairName P.one σ τ₁) Q.qLe ∧
        ForcesMem P r (opairName P.one σ τ₂) Q.qLe := by
    intro pr₁ hpr₁H pr₂ hpr₂H
    obtain ⟨pr₃, hpr₃H, h31, h32⟩ := hHDir _ hpr₁H _ hpr₂H
    obtain ⟨_, r, hrP, σ, hσB, rfl, hσMem⟩ :=
      ZFSet.mem_sep.mp (show pr₃ ∈ twoStepP M P Q from hHSub hpr₃H)
    refine ⟨r, hrP, σ, hσB, hpr₃H, fun p₁ τ₁ p₂ τ₂ h₁ h₂ => ?_⟩
    subst h₁ h₂
    obtain ⟨_, _, hrp₁, hσLe₁⟩ := twoStepPoset_le_iff.mp h31
    obtain ⟨_, _, hrp₂, hσLe₂⟩ := twoStepPoset_le_iff.mp h32
    exact ⟨hrp₁, hrp₂, hσMem, hσLe₁, hσLe₂⟩
  refine ⟨HX, hHXM, ZFSet.sep_subset, ?_, ?_⟩
  · intro hHXCnt
    let Wit (x δ : ZFSet.{u}) : Prop := ∃ pr ∈ H, ∃ p ∈ P.P, ∃ τ ∈ Q.B, pr = ZFSet.pair p τ ∧
      (x ∈ X ∧ δ ∈ aleph1In M.carrier ∧ ForcesMem P p (check P.one (ZFSet.pair x δ)) E)
    have hWitDef : Definable2 M.carrier Wit :=
      (DefinablePred.bex_const hTrans hHM (DefinablePred.bex_const hTrans P.P_mem
        (DefinablePred.bex_const hTrans Q.B_mem
          ((Delta0Pred.isPair hTrans hNe 1 0 2).toDefinable.and
            (hFPairDef.reindex (fun | 0 => 1 | 1 => 3 | 2 => 4 | n => n)))))).of_iff
        fun _ _ => by simp only [Wit, Function.comp_apply, envCons_zero, envCons_succ]
    have hWitUniq : ∀ x δ₁ δ₂, Wit x δ₁ → Wit x δ₂ → δ₁ = δ₂ := by
      rintro x δ₁ δ₂ ⟨pr₁, hpr₁H, p₁, hp₁P, τ₁, _, rfl, hxX, hδ₁, hF₁⟩
        ⟨pr₂, hpr₂H, p₂, hp₂P, τ₂, _, rfl, _, hδ₂, hF₂⟩
      obtain ⟨r, hrP, σ, _, _, hr⟩ := hCommon _ hpr₁H _ hpr₂H
      obtain ⟨hrp₁, hrp₂, _⟩ := hr p₁ τ₁ p₂ τ₂ rfl rfl
      obtain ⟨G, hG, hrG⟩ := exists_generic M P hrP
      have hxM := hTrans hXM hxX
      have hMemOf : ∀ {p δ}, p ∈ G → δ ∈ aleph1In M.carrier →
          ForcesMem P p (check P.one (ZFSet.pair x δ)) E → ZFSet.pair x δ ∈ val G E :=
        fun {p δ} hpG hδ hF => by
          have := (truth_mem hG (check_mem P.one_mem
            (TransitiveModel.pair_mem hxM (hTrans h1M hδ))) hEM
            (isName_check P.one_mem_P _) hEN).mpr ⟨p, hpG, hF⟩
          rwa [val_check hG.one_mem] at this
      exact (hQProps G hG).2.2.2.2.2.2 {x} (singleton_mem_ocaFinSubsetsIn hXM hxX) x
        (ZFSet.mem_singleton.mpr rfl) δ₁ hδ₁ δ₂ hδ₂
        (hMemOf (hG.upward hrG hp₁P hrp₁) hδ₁ hF₁) (hMemOf (hG.upward hrG hp₂P hrp₂) hδ₂ hF₂)
    let img := ZFSet.sep (fun δ => ∃ x ∈ HX, Wit x δ) (aleph1In M.carrier)
    have himgM : img ∈ M.carrier := TransitiveModel.sep_mem_of_definable
      ((DefinablePred.bex_const hTrans hHXM hWitDef).of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ]) h1M
    let D := ZFSet.sep (fun x => ∃ δ ∈ img, Wit x δ) HX
    have hDM : D ∈ M.carrier := TransitiveModel.sep_mem_of_definable
      ((DefinablePred.bex_const hTrans himgM
        (hWitDef.reindex (fun | 0 => 1 | 1 => 0 | n => n))).of_iff fun _ _ => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ]) hHXM
    let gE := ZFSet.sep (fun pr => ∃ x ∈ D, ∃ δ ∈ img, pr = ZFSet.pair x δ ∧ Wit x δ)
      (ZFSet.prod D img)
    have hgEM : gE ∈ M.carrier := TransitiveModel.sep_mem_of_definable
      ((DefinablePred.bex_const hTrans hDM (DefinablePred.bex_const hTrans himgM
        ((Delta0Pred.isPair hTrans hNe 1 0 2).toDefinable.and
          (hWitDef.reindex (fun | 0 => 1 | 1 => 0 | n => n))))).of_iff fun _ _ => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ])
      (TransitiveModel.prod_mem hDM himgM)
    have hSurj : HasSurjectionIn M.carrier D img := by
      refine ⟨gE, hgEM, ⟨ZFSet.sep_subset, fun x hxD => ?_⟩, fun δ hδ => ?_⟩
      · obtain ⟨_, δ, hδ, hW⟩ := ZFSet.mem_sep.mp hxD
        refine ⟨δ, ZFSet.mem_sep.mpr
          ⟨ZFSet.pair_mem_prod.mpr ⟨hxD, hδ⟩, x, hxD, δ, hδ, rfl, hW⟩, fun δ' hδ' => ?_⟩
        obtain ⟨_, _, _, _, _, hEq, hW'⟩ := ZFSet.mem_sep.mp hδ'
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
        exact hWitUniq _ _ _ hW' hW
      · obtain ⟨_, x, hxHX, hW⟩ := ZFSet.mem_sep.mp hδ
        have hxD : x ∈ D := ZFSet.mem_sep.mpr ⟨hxHX, δ, hδ, hW⟩
        exact ⟨x, hxD, ZFSet.mem_sep.mpr
          ⟨ZFSet.pair_mem_prod.mpr ⟨hxD, hδ⟩, x, hxD, δ, hδ, rfl, hW⟩⟩
    have himgCnt : IsCountableIn M.carrier img := isCountableIn_of_hasSurjectionIn himgM hDM hSurj
      (isCountableIn_of_subset hDM hHXM ZFSet.sep_subset hHXCnt)
    obtain ⟨γ, hγ1, hγGt⟩ :=
      exists_mem_aleph1In_forall_mem_of_isCountableIn himgM ZFSet.sep_subset himgCnt
    obtain ⟨pr, hprH, hprE⟩ := hHMeets _ (hEIn𝒟 γ hγ1)
    obtain ⟨_, p, hpP, τ, hτB, hEq, x, hxX, hxF, δ, hδ1, hδγ, hpF⟩ := ZFSet.mem_sep.mp hprE
    have hxHX : x ∈ HX := ZFSet.mem_sep.mpr ⟨hxX, pr, hprH, p, hpP, τ, hτB, hEq, hxX, hxF⟩
    exact hδγ (hγGt δ (ZFSet.mem_sep.mpr
      ⟨hδ1, x, hxHX, pr, hprH, p, hpP, τ, hτB, hEq, hxX, hδ1, hpF⟩))
  · intro x hxHX y hyHX hxy
    obtain ⟨hxX, pr₁, hpr₁H, p₁, hp₁P, τ₁, hτ₁B, rfl, _, hxF⟩ := ZFSet.mem_sep.mp hxHX
    obtain ⟨hyX, pr₂, hpr₂H, p₂, hp₂P, τ₂, hτ₂B, rfl, _, hyF⟩ := ZFSet.mem_sep.mp hyHX
    obtain ⟨r, hrP, σ, hσB, _, hr⟩ := hCommon _ hpr₁H _ hpr₂H
    obtain ⟨hrp₁, hrp₂, hσMem, hσLe₁, hσLe₂⟩ := hr p₁ τ₁ p₂ τ₂ rfl rfl
    obtain ⟨G, hG, hrG⟩ := exists_generic M P hrP
    have hp₁G : p₁ ∈ G := hG.upward hrG hp₁P hrp₁
    have hp₂G : p₂ ∈ G := hG.upward hrG hp₂P hrp₂
    obtain ⟨_, _, hOpen, hLeIff, _⟩ := hQProps G hG
    have hValP : ∀ {s τ}, s ∈ G → τ ∈ Q.B → ForcesMem P s τ Q.qP → val G τ ∈ (Q.eval hG).P :=
      fun {s τ} hsG hτB hF => by
        rw [Q.eval_P hG]
        exact (truth_mem hG (hTrans Q.B_mem hτB) Q.Q_P_mem (Q.B_names τ hτB) Q.Q_P_name).mpr
          ⟨s, hsG, hF⟩
    have hσValP := hValP hrG hσB hσMem
    have hSub : ∀ {τ}, τ ∈ Q.B → ForcesMem P r (opairName P.one σ τ) Q.qLe →
        val G τ ∈ (Q.eval hG).P → val G τ ⊆ val G σ := fun {τ} hτB hLe hτP =>
      (hLeIff _ hσValP _ hτP).mp (by
        change ZFSet.pair (val G σ) (val G τ) ∈ (Q.eval hG).le
        rw [Q.eval_le hG, ← val_opairName hG.one_mem]
        exact (truth_mem hG (opairName_mem P.one_mem (hTrans Q.B_mem hσB) (hTrans Q.B_mem hτB))
          Q.Q_le_mem (isName_opairName P.one_mem_P (Q.B_names σ hσB) (Q.B_names τ hτB))
          Q.Q_le_name).mpr ⟨r, hrG, hLe⟩)
    have hSub₁ := hSub hτ₁B hσLe₁ (hValP hp₁G hτ₁B (mem_twoStepP.mp (hHSub hpr₁H)).2.2)
    have hSub₂ := hSub hτ₂B hσLe₂ (hValP hp₂G hτ₂B (mem_twoStepP.mp (hHSub hpr₂H)).2.2)
    have hxτ₁ : x ∈ val G τ₁ := by
      have := (truth_mem hG (check_mem P.one_mem (hTrans hXM hxX)) (hTrans Q.B_mem hτ₁B)
        (isName_check P.one_mem_P x) (Q.B_names τ₁ hτ₁B)).mpr ⟨p₁, hp₁G, hxF⟩
      rwa [val_check hG.one_mem] at this
    have hyτ₂ : y ∈ val G τ₂ := by
      have := (truth_mem hG (check_mem P.one_mem (hTrans hXM hyX)) (hTrans Q.B_mem hτ₂B)
        (isName_check P.one_mem_P y) (Q.B_names τ₂ hτ₂B)).mpr ⟨p₂, hp₂G, hyF⟩
      rwa [val_check hG.one_mem] at this
    exact hOpen (val G σ) hσValP x (hSub₁ hxτ₁) y (hSub₂ hyτ₂) hxy

end PFAImpliesOCA

end TopologyByExample.Forcing

end
end _Consolidated_004

-- Source: TopologyByExample.Forcing.Examples.SquareOmegaOne.Poset
section _Consolidated_005

/-!
# The forcing poset of initial segments of a closure-free square sequence on `ω₂`

Inside a countable transitive model `M`, the conditions are the functions `p` whose domain is a
successor ordinal `δ + 1 < ω₂^M` and such that every `β ∈ dom p` satisfies the clause of the
closure-free square principle (`SqClause M p β`). A condition `q` extends `p` when `p ⊆ q`. The
poset is `sqPoset M`.

The file proves that the conditions form a set in `M` (definability follows from the formula
`sqClauseF` of `Sentence.lean`), that this is a forcing poset, and the basic lemmas about
conditions: the top `δ` of a condition, agreement of extensions, comparability of conditions with
a common extension, and the one-point extension `p⁺`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

section Cond

variable {M : Set ZFSet.{u}} [TransitiveModel M]

theorem omega_subset_aleph2In : ZFSet.omega.{u} ⊆ aleph2In M := fun _ hx =>
  (isOrdinal_aleph2In (M := M)).isTransitive _ aleph1In_mem_aleph2In (omega_subset_aleph1In hx)

theorem zfSucc_mem_aleph2In {δ : ZFSet.{u}} (hδ : δ ∈ aleph2In M) : zfSucc δ ∈ aleph2In M :=
  isLimitOrdinal_aleph2In.2.2 δ hδ

theorem zero_mem_aleph2In : (∅ : ZFSet.{u}) ∈ aleph2In M :=
  omega_subset_aleph2In (zfNat_mem_omega 0)

/-- The conditions of the poset of initial segments: functions on a successor ordinal `δ + 1`
below `ω₂^M` satisfying the clause of the square principle at every point of their domain. -/
def IsSqCond (M : Set ZFSet.{u}) [TransitiveModel M] (p : ZFSet.{u}) : Prop :=
  IsFunction p ∧ (∃ δ ∈ aleph2In M, dom p = zfSucc δ) ∧ ∀ β ∈ dom p, SqClause M p β

/-- The top of a function with ordinal domain: `⋃ dom p`, which is `δ` when `dom p = δ + 1`. -/
def sqTop (p : ZFSet.{u}) : ZFSet.{u} := ZFSet.sUnion (dom p)

theorem sqTop_eq {p δ : ZFSet.{u}} (hδ : ZFSet.IsOrdinal δ) (h : dom p = zfSucc δ) :
    sqTop p = δ := by
  unfold sqTop
  rw [h]
  ext z
  rw [ZFSet.mem_sUnion]
  constructor
  · rintro ⟨y, hy, hzy⟩
    rcases mem_zfSucc.mp hy with rfl | hyδ
    · exact hzy
    · exact hδ.isTransitive _ hyδ hzy
  · intro hz
    exact ⟨δ, mem_zfSucc_self δ, hz⟩

theorem definablePred_sqClause (i j : ℕ) :
    DefinablePred M (fun ρ => SqClause M (ρ i) (ρ j)) := by
  have hW := TransitiveModel.omega_mem (M := M)
  refine ⟨sqClauseF 1 (2 * i) (2 * j), fun _ => ZFSet.omega, fun _ => hW, fun ρ hρ => ?_⟩
  have h1 : interleave ρ (fun _ => ZFSet.omega) 1 = ZFSet.omega := by
    simpa using interleave_odd ρ (fun _ => ZFSet.omega) 0
  rw [realize_sqClauseF h1 (interleave_mem hρ (fun _ => hW) _) (interleave_mem hρ (fun _ => hW) _)]
  simp only [interleave_even]

theorem mem_of_mem_dom {p β : ZFSet.{u}} (hp : p ∈ M) (hβ : β ∈ dom p) : β ∈ M :=
  TransitiveModel.trans (dom_mem hp) hβ

theorem definable1_isSqCond : Definable1 M (IsSqCond M) := by
  have hT := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hW2 : aleph2In M ∈ M := aleph2In_mem
  have h1 : DefinablePred M (fun ρ => IsFunction (ρ 0)) :=
    (Delta0Pred.isFunction hT hNe 0).toDefinable
  have h2 : DefinablePred M (fun ρ => ∃ δ ∈ aleph2In M, dom (ρ 0) = zfSucc δ) :=
    (Delta0Pred.bex_const hT hW2 (Delta0Pred.bex_const hT hW2
      ((Delta0Pred.isSucc hT hNe 1 0).and (Delta0Pred.isDom hT hNe 2 0)))).toDefinable.of_iff
      fun ρ _ => by
        simp only [envCons_zero, envCons_succ]
        constructor
        · rintro ⟨δ, hδ, s, _, hs, hsd⟩
          exact ⟨δ, hδ, hsd.symm.trans hs⟩
        · rintro ⟨δ, hδ, hd⟩
          exact ⟨δ, hδ, zfSucc δ, zfSucc_mem_aleph2In hδ, rfl, hd.symm⟩
  have h3 : DefinablePred M (fun ρ => ∀ β ∈ dom (ρ 0), SqClause M (ρ 0) β) := by
    refine (DefinablePred.all (((Delta0Pred.mem_dom hT hNe 0 1).toDefinable).imp
      (definablePred_sqClause 1 0))).of_iff fun ρ hρ => ?_
    simp only [envCons_zero, envCons_succ]
    exact ⟨fun h β hβ => h β (mem_of_mem_dom (hρ 0) hβ) hβ, fun h β _ hβ => h β hβ⟩
  exact (h1.and (h2.and h3)).of_iff fun _ _ => Iff.rfl

theorem IsSqCond.subset_prod {p : ZFSet.{u}} (hpM : p ∈ M) (h : IsSqCond M p) :
    p ⊆ ZFSet.prod (aleph2In M) (TransitiveModel.powersetIn M (aleph2In M)) := by
  obtain ⟨hF, ⟨δ, hδ, hd⟩, hcl⟩ := h
  intro z hz
  obtain ⟨a, b, rfl⟩ := hF.1 z hz
  have haD : a ∈ dom p := mem_dom.mpr ⟨b, hz⟩
  have haW : a ∈ aleph2In M := by
    have haD' := haD
    rw [hd] at haD'
    rcases mem_zfSucc.mp haD' with rfl | ha
    · exact hδ
    · exact (isOrdinal_aleph2In (M := M)).isTransitive _ hδ ha
  have hb : apply p a = b := apply_eq_of_mem hF hz
  refine ZFSet.pair_mem_prod.mpr ⟨haW, ?_⟩
  rw [TransitiveModel.mem_powersetIn aleph2In_mem]
  refine ⟨hb ▸ apply_mem hpM (TransitiveModel.trans aleph2In_mem haW), ?_⟩
  have h1 := (hcl a haD).1
  rw [hb] at h1
  exact h1.trans ((isOrdinal_aleph2In (M := M)).isTransitive _ haW)

/-- The ambient set of the conditions. -/
def sqAmbient (M : Set ZFSet.{u}) [TransitiveModel M] : ZFSet.{u} :=
  TransitiveModel.powersetIn M
    (ZFSet.prod (aleph2In M) (TransitiveModel.powersetIn M (aleph2In M)))

theorem sqAmbient_mem : sqAmbient M ∈ M :=
  TransitiveModel.powersetIn_mem
    (TransitiveModel.prod_mem aleph2In_mem (TransitiveModel.powersetIn_mem aleph2In_mem))

/-- The set of conditions. -/
def sqCondSet (M : Set ZFSet.{u}) [TransitiveModel M] : ZFSet.{u} :=
  ZFSet.sep (IsSqCond M) (sqAmbient M)

theorem mem_sqCondSet_iff {p : ZFSet.{u}} : p ∈ sqCondSet M ↔ p ∈ M ∧ IsSqCond M p := by
  unfold sqCondSet
  rw [ZFSet.mem_sep]
  constructor
  · rintro ⟨hamb, h⟩
    exact ⟨((TransitiveModel.mem_powersetIn (TransitiveModel.prod_mem aleph2In_mem
      (TransitiveModel.powersetIn_mem aleph2In_mem))).mp hamb).1, h⟩
  · rintro ⟨hpM, h⟩
    exact ⟨(TransitiveModel.mem_powersetIn (TransitiveModel.prod_mem aleph2In_mem
      (TransitiveModel.powersetIn_mem aleph2In_mem))).mpr ⟨hpM, h.subset_prod hpM⟩, h⟩

theorem sqCondSet_mem : sqCondSet M ∈ M :=
  TransitiveModel.sep_mem_of_definable definable1_isSqCond sqAmbient_mem

/-- The weakest condition: the function `{(∅, ∅)}` on `1`. -/
def sqOne : ZFSet.{u} := {ZFSet.pair ∅ ∅}

theorem sqOne_mem : (sqOne : ZFSet.{u}) ∈ M :=
  TransitiveModel.singleton_mem
    (TransitiveModel.pair_mem (TransitiveModel.empty_mem M) (TransitiveModel.empty_mem M))

theorem isFunction_sqOne : IsFunction (sqOne : ZFSet.{u}) := by
  refine ⟨fun z hz => ⟨∅, ∅, ZFSet.mem_singleton.mp hz⟩, fun a b₁ b₂ h₁ h₂ => ?_⟩
  have e1 := ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp h₁)
  have e2 := ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp h₂)
  rw [e1.2, e2.2]

theorem dom_sqOne : dom (sqOne : ZFSet.{u}) = zfSucc ∅ := by
  ext a
  rw [mem_dom, mem_zfSucc]
  constructor
  · rintro ⟨b, hb⟩
    exact Or.inl (ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp hb)).1
  · rintro (rfl | h)
    · exact ⟨∅, ZFSet.mem_singleton.mpr rfl⟩
    · exact (ZFSet.notMem_empty _ h).elim

theorem apply_sqOne_empty : apply (sqOne : ZFSet.{u}) ∅ = ∅ :=
  apply_eq_of_mem isFunction_sqOne (ZFSet.mem_singleton.mpr rfl)

omit [TransitiveModel M] in
theorem sqClause_empty {C : ZFSet.{u}} (h : apply C ∅ = ∅) : SqClause M C ∅ := by
  unfold SqClause
  rw [h]
  exact ⟨fun _ hx => hx, fun _ hξ => (ZFSet.notMem_empty _ hξ).elim,
    fun _ hc => (ZFSet.notMem_empty _ hc).elim, fun _ hμ => (ZFSet.notMem_empty _ hμ).elim⟩

theorem isSqCond_sqOne : IsSqCond M (sqOne : ZFSet.{u}) := by
  refine ⟨isFunction_sqOne, ⟨∅, zero_mem_aleph2In, dom_sqOne⟩, fun β hβ => ?_⟩
  rw [dom_sqOne, mem_zfSucc] at hβ
  rcases hβ with rfl | h
  · exact sqClause_empty apply_sqOne_empty
  · exact (ZFSet.notMem_empty _ h).elim

/-- For a condition, `apply p ∅ = ∅`. -/
theorem IsSqCond.apply_empty {p : ZFSet.{u}} (h : IsSqCond M p) : apply p ∅ = ∅ := by
  by_cases h0 : (∅ : ZFSet.{u}) ∈ dom p
  · exact (ZFSet.eq_empty _).mpr fun y hy => ZFSet.notMem_empty y ((h.2.2 ∅ h0).1 hy)
  · exact apply_eq_empty_of_notMem_dom h0

theorem IsSqCond.empty_mem_dom {p : ZFSet.{u}} (h : IsSqCond M p) : (∅ : ZFSet.{u}) ∈ dom p := by
  obtain ⟨_, ⟨δ, hδ, hd⟩, _⟩ := h
  rw [hd, mem_zfSucc]
  rcases ZFSet.IsOrdinal.mem_trichotomous ZFSet.isOrdinal_empty
    ((isOrdinal_aleph2In (M := M)).mem hδ) with h1 | h1 | h1
  · exact Or.inr h1
  · exact Or.inl h1
  · exact (ZFSet.notMem_empty _ h1).elim

theorem IsSqCond.pair_empty_mem {p : ZFSet.{u}} (h : IsSqCond M p) :
    ZFSet.pair ∅ ∅ ∈ p := by
  have := pair_apply_mem h.1 h.empty_mem_dom
  rwa [h.apply_empty] at this

/-- The forcing poset of initial segments of a closure-free square sequence on `ω₂^M`: the
conditions are the `IsSqCond` functions, ordered by reverse inclusion. -/
def sqPoset (M : Set ZFSet.{u}) [TransitiveModel M] : ForcingPoset M where
  P := sqCondSet M
  le := ZFSet.sep (fun pr => ∃ q ∈ sqCondSet M, ∃ p ∈ sqCondSet M,
      pr = ZFSet.pair q p ∧ p ⊆ q) (ZFSet.prod (sqCondSet M) (sqCondSet M))
  one := sqOne
  P_mem := sqCondSet_mem
  le_mem := by
    have hT := TransitiveModel.trans (M := M)
    have hNe := TransitiveModel.nonempty (M := M)
    have hD : Definable1 M (fun pr => ∃ q ∈ sqCondSet M, ∃ p ∈ sqCondSet M,
        pr = ZFSet.pair q p ∧ p ⊆ q) :=
      (DefinablePred.bex_const hT sqCondSet_mem (DefinablePred.bex_const hT sqCondSet_mem
        (((Delta0Pred.isPair hT hNe 1 0 2).and (Delta0Pred.subset hT hNe 0 1)).toDefinable))
        ).of_iff fun _ _ => by simp only [envCons_zero, envCons_succ]
    exact TransitiveModel.sep_mem_of_definable hD
      (TransitiveModel.prod_mem sqCondSet_mem sqCondSet_mem)
  one_mem := sqOne_mem
  one_mem_P := mem_sqCondSet_iff.mpr ⟨sqOne_mem, isSqCond_sqOne⟩
  le_subset := fun pr hpr => by
    obtain ⟨_, q, hq, p, hp, rfl, _⟩ := ZFSet.mem_sep.mp hpr
    exact ZFSet.pair_mem_prod.mpr ⟨hq, hp⟩
  le_refl := fun p hp => ZFSet.mem_sep.mpr
    ⟨ZFSet.pair_mem_prod.mpr ⟨hp, hp⟩, p, hp, p, hp, rfl, fun _ h => h⟩
  le_trans := by
    intro p q r hpq hqr
    obtain ⟨h1, p', hp', q', hq', e1, s1⟩ := ZFSet.mem_sep.mp hpq
    obtain ⟨h2, q'', hq'', r', hr', e2, s2⟩ := ZFSet.mem_sep.mp hqr
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e1
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e2
    exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
      ⟨(ZFSet.pair_mem_prod.mp h1).1, (ZFSet.pair_mem_prod.mp h2).2⟩,
      _, hp', _, hr', rfl, fun _ h => s1 (s2 h)⟩
  le_one := by
    intro p hp
    have hpC := mem_sqCondSet_iff.mp hp
    refine ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
      ⟨hp, mem_sqCondSet_iff.mpr ⟨sqOne_mem, isSqCond_sqOne⟩⟩, p, hp, sqOne,
      mem_sqCondSet_iff.mpr ⟨sqOne_mem, isSqCond_sqOne⟩, rfl, fun z hz => ?_⟩
    rw [ZFSet.mem_singleton.mp hz]
    exact hpC.2.pair_empty_mem

theorem le_sqPoset_iff {p q : ZFSet.{u}} :
    (sqPoset M).Le q p ↔ q ∈ sqCondSet M ∧ p ∈ sqCondSet M ∧ p ⊆ q := by
  unfold ForcingPoset.Le
  dsimp only [sqPoset]
  rw [ZFSet.mem_sep]
  constructor
  · rintro ⟨_, q', hq, p', hp, e, s⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e
    exact ⟨hq, hp, s⟩
  · rintro ⟨hq, hp, s⟩
    exact ⟨ZFSet.pair_mem_prod.mpr ⟨hq, hp⟩, q, hq, p, hp, rfl, s⟩

end Cond

end TopologyByExample.Forcing

end
end _Consolidated_005
