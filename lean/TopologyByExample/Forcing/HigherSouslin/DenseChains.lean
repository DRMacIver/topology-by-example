/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Crosswalk.AssertDecl
public import TopologyByExample.Forcing.HigherSouslin.CofinalChains
public import TopologyByExample.Forcing.HigherSouslin.Iterate
public import TopologyByExample.Forcing.LeftSeparated.Amalgamation
public import TopologyByExample.Forcing.LeftSeparated.Blocks
public import TopologyByExample.Forcing.LeftSeparated.Cellularity
public import TopologyByExample.Forcing.LeftSeparated.ChainCondition
public import TopologyByExample.Forcing.LeftSeparated.Closed
public import TopologyByExample.Forcing.LeftSeparated.CodeDefinable
public import TopologyByExample.Forcing.LeftSeparated.Codes
public import TopologyByExample.Forcing.LeftSeparated.FreshPoints
public import TopologyByExample.Forcing.LeftSeparated.GenericBase
public import TopologyByExample.Forcing.LeftSeparated.Isomorphism
public import TopologyByExample.Forcing.LeftSeparated.Limits
public import TopologyByExample.Forcing.LeftSeparated.Lindelof
public import TopologyByExample.Forcing.LeftSeparated.Model
public import TopologyByExample.Forcing.LeftSeparated.Poset
public import TopologyByExample.Forcing.LeftSeparated.Principles
public import TopologyByExample.Forcing.LeftSeparated.Reflection
public import TopologyByExample.Forcing.LeftSeparated.Sentences
public import TopologyByExample.Forcing.Preservation.GCHAleph2CC

/-!
# A chain meeting ω₂ many dense requirements

Take a bound for all preceding conditions, raise its height by one,
then meet the next requirement. Strictly increasing heights ensure the
lower-bound lemma applies at every stage. No condition bounding the
entire chain is needed.

The recursion adapts the one for `exists_strict_kappa_chain` in
`HigherSouslin.Distributive`, written by Gemini (Google's AI model).

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

/-- Under GCH, for every uncountable regular `κ`, a definable sequence of ω₂ dense requirements
below `r` is met by a descending sequence of length ω₂ in the model. -/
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
