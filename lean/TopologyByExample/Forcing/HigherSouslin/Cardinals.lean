/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.RegularPowers
public import TopologyByExample.Forcing.Constructible.Consequences
public import TopologyByExample.Forcing.HigherSouslin.Chains
public import TopologyByExample.Forcing.HigherSouslin.Distributive
public import TopologyByExample.Forcing.HigherSouslin.LowerBounds
public import TopologyByExample.Forcing.HigherSouslin.Poset
public import TopologyByExample.Forcing.HigherSouslin.PosetSize
public import TopologyByExample.Forcing.HigherSouslin.Sequences
public import TopologyByExample.Forcing.HigherSouslin.SmallForcing
public import TopologyByExample.Forcing.Preservation.Cardinals
public import TopologyByExample.Forcing.Preservation.GCH
public import TopologyByExample.Forcing.Sentences.BlocksReals
public import TopologyByExample.Forcing.Sentences.Cardinals
import Mathlib.Tactic.Lemma

/-!
# Cardinals after forcing with trees

Let GCH hold in the ground model and let `κ` be regular and uncountable. The poset of trees
preserves all cardinals and GCH. For every `β` in `κ⁺` the conditions whose top level is at `β` or
above are dense.

This file was written by Gemini (Google's AI model) and Claude (Anthropic's AI model) working under
the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

section HigherSouslinPoset

section Extension

variable (M : CTM.{u}) (hGCH : GCHIn M.carrier) {κ : ZFSet.{u}} (hκM : κ ∈ M.carrier)
  (hκReg : IsRegularCardinalIn M.carrier κ) (hWκLt : ZFSet.omega.{u} ∈ κ) {G : Set ZFSet.{u}}
  (hG : IsGeneric (higherSouslinPoset M.carrier hκM hκReg.1 (hκReg.1.1.isTransitive _ hWκLt)) G)
include hGCH hκReg hWκLt

omit hWκLt hκReg in
/-- The poset of trees has the `κ⁺⁺`-chain condition, since it has size at most `κ⁺`. -/
theorem higherSouslinPoset_hasKappaCC (hκ : IsCardinalIn M.carrier κ) (hWκ : ZFSet.omega ⊆ κ) :
    HasKappaCC M.carrier (higherSouslinPoset M.carrier hκM hκ hWκ)
      (cardSuccIn M.carrier (cardSuccIn M.carrier κ)) :=
  hasKappaCC_of_size _ (cardSuccIn_mem hκM) (isOrdinal_cardSuccIn hκM)
    (hasInjectionIn_higherSouslinPoset hGCH hκM hκ hWκ)

/-- `higherSouslinPoset M κ` preserves every cardinal of `M` (hence preserves `cardSuccIn`). -/
theorem higherSouslinPoset_preserves_cardinals {lam : ZFSet.{u}} (hlamM : lam ∈ M.carrier)
    (hlamCard : IsCardinalIn M.carrier lam) :
    IsCardinalIn (M.extend
      (higherSouslinPoset M.carrier hκM hκReg.1
        (hκReg.1.1.isTransitive _ hWκLt)) hG).carrier lam := by
  obtain ⟨hr, hω⟩ := isRegularCardinalIn_cardSuccIn hκM hκReg.1 (hκReg.1.1.isTransitive _ hWκLt)
  exact kappaCC_shortSequences_preserves_cardinals M _ (cardSuccIn_mem hκM) hr.1
    (hr.1.1.isTransitive _ hω) (higherSouslinPoset_hasKappaCC M hGCH hκM _ _) hG
    (higherSouslinPoset_shortSequences M hGCH hκM hκReg hWκLt hG) hlamM hlamCard

/-- `higherSouslinPoset M κ` preserves `cardSuccIn` for every ordinal `α ∈ M`. -/
theorem higherSouslinPoset_preserves_cardSuccIn {α : ZFSet.{u}} (hαM : α ∈ M.carrier)
    (hαOrd : ZFSet.IsOrdinal α) :
    cardSuccIn (M.extend
      (higherSouslinPoset M.carrier hκM hκReg.1 (hκReg.1.1.isTransitive _ hWκLt)) hG).carrier α =
    cardSuccIn M.carrier α := by
  obtain ⟨hr, hω⟩ := isRegularCardinalIn_cardSuccIn hκM hκReg.1 (hκReg.1.1.isTransitive _ hWκLt)
  exact kappaCC_shortSequences_cardSuccIn_eq M _ (cardSuccIn_mem hκM) hr.1
    (hr.1.1.isTransitive _ hω) (higherSouslinPoset_hasKappaCC M hGCH hκM _ _) hG
    (higherSouslinPoset_shortSequences M hGCH hκM hκReg hWκLt hG) hαM hαOrd

/-- `higherSouslinPoset M κ` preserves `alephNatIn` for every `n : ℕ`. -/
theorem higherSouslinPoset_preserves_alephNatIn (n : ℕ) :
    alephNatIn (M.extend
      (higherSouslinPoset M.carrier hκM hκReg.1 (hκReg.1.1.isTransitive _ hWκLt)) hG).carrier n =
    alephNatIn M.carrier n := by
  obtain ⟨hr, hω⟩ := isRegularCardinalIn_cardSuccIn hκM hκReg.1 (hκReg.1.1.isTransitive _ hWκLt)
  exact kappaCC_shortSequences_alephNatIn_eq M _ (cardSuccIn_mem hκM) hr.1
    (hr.1.1.isTransitive _ hω) (higherSouslinPoset_hasKappaCC M hGCH hκM _ _) hG
    (higherSouslinPoset_shortSequences M hGCH hκM hκReg hWκLt hG) n

/-- `higherSouslinPoset M κ` preserves `GCHIn`. -/
theorem higherSouslinPoset_preserves_gchIn :
    GCHIn (M.extend
      (higherSouslinPoset M.carrier hκM hκReg.1 (hκReg.1.1.isTransitive _ hWκLt)) hG).carrier := by
  have hS := cardSuccIn_mem hκM
  obtain ⟨hr, hω⟩ := isRegularCardinalIn_cardSuccIn hκM hκReg.1 (hκReg.1.1.isTransitive _ hWκLt)
  obtain ⟨hr', hω'⟩ := isRegularCardinalIn_cardSuccIn hS hr.1 (hr.1.1.isTransitive _ hω)
  exact kappaCC_small_preserves_gchIn M _ (cardSuccIn_mem hS) hr' hω'
    (higherSouslinPoset_hasKappaCC M hGCH hκM _ _) (hasInjectionIn_trans (ForcingPoset.P_mem _) hS
      (cardSuccIn_mem hS) (hasInjectionIn_higherSouslinPoset hGCH hκM hκReg.1 _)
      (hasInjectionIn_of_subset hS (hr'.1.1.isTransitive _
        (mem_cardSuccIn_of_isOrdinal hS hr.1.1)))) hGCH hG fun l hl _ _ hlt ↦
    (higherSouslinPoset_shortSequences M hGCH hκM hκReg hWκLt hG).lower (cardSuccIn_mem hl)
      ((isCardinalIn_cardSuccIn hl).subset_of_mem_cardSuccIn hS hr.1.1 hlt)

end Extension

/-- For every `β ∈ κ⁺` and every condition `r ∈ P`, there is an extension `q = (α, t) ≤ r`
with `β ⊆ α`. -/
lemma higherSouslinPoset_height_dense {M : Set ZFSet.{u}} [TransitiveModel M]
    (hGCH : GCHIn M) {κ : ZFSet.{u}} (hκM : κ ∈ M) (hκReg : IsRegularCardinalIn M κ)
    (hWκLt : ZFSet.omega.{u} ∈ κ) :
    let poset := higherSouslinPoset M hκM hκReg.1 (hκReg.1.1.isTransitive _ hWκLt)
    ∀ β ∈ cardSuccIn M κ, ∀ r ∈ poset.P,
      ∃ α t, ZFSet.pair α t ∈ poset.P ∧ poset.Le (ZFSet.pair α t) r ∧ β ⊆ α := by
  have hT := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hWκ : ZFSet.omega.{u} ⊆ κ := hκReg.1.1.isTransitive _ hWκLt
  let poset := higherSouslinPoset M hκM hκReg.1 hWκ
  let κp := cardSuccIn M κ
  have hκpM : κp ∈ M := cardSuccIn_mem hκM
  have hκpCard : IsCardinalIn M κp := isCardinalIn_cardSuccIn hκM
  have hBinM := binSeqsLtIn_mem hκpM
  have hPowBinM := TransitiveModel.powersetIn_mem hBinM
  dsimp only
  intro β
  induction hr : β.rank using WellFoundedLT.induction generalizing β with
  | ind rk ih =>
    intro hβκp r hrP
    have hβOrd : ZFSet.IsOrdinal β := hκpCard.1.mem hβκp
    by_cases hβ0 : β = ∅
    · obtain ⟨α, t, rfl, _⟩ := (mem_higherSouslinPoset_iff hκM hκReg.1 hWκ).mp hrP
      exact ⟨α, t, hrP, poset.le_refl _ hrP, fun z hz => (ZFSet.notMem_empty z (hβ0 ▸ hz)).elim⟩
    by_cases hSucc : ∃ γ ∈ β, β = zfSucc γ
    · obtain ⟨γ, hγβ, hβEq⟩ := hSucc
      have hγRank : γ.rank < rk := hr ▸ ZFSet.rank_lt_of_mem hγβ
      obtain ⟨α₁, t₁, hp₁P, hp₁r, hγα₁⟩ := ih γ.rank hγRank γ rfl
        (hκpCard.1.isTransitive _ hβκp hγβ) r hrP
      obtain ⟨_, _, hpEq, hC₁⟩ := (mem_higherSouslinPoset_iff hκM hκReg.1 hWκ).mp hp₁P
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpEq
      obtain ⟨t₂, _, hC₂, hLe21⟩ := exists_step_ext hκM hκReg.1 hWκ hC₁
      refine ⟨zfSucc α₁, t₂,
        (mem_higherSouslinPoset_iff hκM hκReg.1 hWκ).mpr ⟨zfSucc α₁, t₂, rfl, hC₂⟩,
        poset.le_trans hLe21 hp₁r, fun z hz => ?_⟩
      rw [hβEq] at hz
      rcases mem_zfSucc.mp hz with rfl | hzγ
      · rcases ZFSet.IsOrdinal.mem_trichotomous (hβOrd.mem hγβ) (hκpCard.1.mem hC₁.1) with
          hlt | rfl | hgt
        · exact mem_zfSucc.mpr (Or.inr hlt)
        · exact mem_zfSucc_self z
        · exact (ZFSet.mem_irrefl α₁ (hγα₁ hgt)).elim
      · exact mem_zfSucc.mpr (Or.inr (hγα₁ hzγ))
    · -- Limit ordinal `β ∈ κp`: since `β ↪ κ` and `β ≠ ∅`, pick a surjection `g : κ ↠ β` in `M`!
      have hβM : β ∈ M := hT hκpM hβκp
      have h0β : (∅ : ZFSet.{u}) ∈ β := by
        by_contra h0
        rcases ZFSet.IsOrdinal.mem_trichotomous ZFSet.isOrdinal_empty hβOrd with hlt | heq | hgt
        · exact h0 hlt
        · exact hβ0 heq.symm
        · exact ZFSet.notMem_empty _ hgt
      obtain ⟨e, heM, heInj⟩ := hasInjectionIn_of_mem_cardSuccIn hκM hβκp
      have h0M : (∅ : ZFSet.{u}) ∈ M := TransitiveModel.empty_mem M
      let g := ZFSet.sep (fun z =>
          ∃ ξ ∈ κ, ∃ γ ∈ β, z = ZFSet.pair ξ γ ∧
            (ZFSet.pair γ ξ ∈ e ∨ (γ = ∅ ∧ ∀ γ' ∈ β, ZFSet.pair γ' ξ ∉ e))) (ZFSet.prod κ β)
      have hgM : g ∈ M := by
        have hD : Definable1 M (fun z =>
            ∃ ξ ∈ κ, ∃ γ ∈ β, z = ZFSet.pair ξ γ ∧
              (ZFSet.pair γ ξ ∈ e ∨ (γ = ∅ ∧ ∀ γ' ∈ β, ZFSet.pair γ' ξ ∉ e))) :=
          (Delta0Pred.bex_const hT hκM (Delta0Pred.bex_const hT hβM
            ((Delta0Pred.isPair hT hNe 1 0 2).and
              ((Delta0Pred.pair_mem_const hT hNe heM 0 1).or
               (((Delta0Pred.eq hNe 1 0).spec h0M).and
                 (Delta0Pred.ball_const hT hβM
                   (Delta0Pred.pair_mem_const hT hNe heM 0 2).not)))))).toDefinable.of_iff
            fun _ _ => by simp only [envCons_zero, envCons_succ]
        exact TransitiveModel.sep_mem_of_definable hD (TransitiveModel.prod_mem hκM hβM)
      have hgFunc : ZFSet.IsFunc κ β g := by
        refine ⟨ZFSet.sep_subset, fun ξ hξ => ?_⟩
        by_cases hex : ∃ γ ∈ β, ZFSet.pair γ ξ ∈ e
        · obtain ⟨γ, hγβ, hγe⟩ := hex
          refine ⟨γ, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, hγβ⟩,
            ξ, hξ, γ, hγβ, rfl, Or.inl hγe⟩, fun γ' hγ' => ?_⟩
          obtain ⟨_, _, _, _, hγ'β, hp', hc⟩ := ZFSet.mem_sep.mp hγ'
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
          rcases hc with hγ'e | ⟨_, hno⟩
          · exact heInj.2 γ' hγ'β γ hγβ ξ hξ hγ'e hγe
          · exact (hno γ hγβ hγe).elim
        · push Not at hex
          refine ⟨∅, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, h0β⟩,
            ξ, hξ, ∅, h0β, rfl, Or.inr ⟨rfl, hex⟩⟩, fun γ' hγ' => ?_⟩
          obtain ⟨_, _, _, _, hγ'β, hp', hc⟩ := ZFSet.mem_sep.mp hγ'
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
          rcases hc with hγ'e | ⟨rfl, _⟩
          · exact (hex γ' hγ'β hγ'e).elim
          · rfl
      have hgSurj : ∀ γ ∈ β, ∃ ξ ∈ κ, apply g ξ = γ := by
        intro γ hγβ
        obtain ⟨ξ, hγξ, _⟩ := heInj.1.2 γ hγβ
        have hξκ : ξ ∈ κ := (ZFSet.pair_mem_prod.mp (heInj.1.1 hγξ)).2
        refine ⟨ξ, hξκ, apply_eq_of_mem (isFunction_of_isFunc hgFunc) (ZFSet.mem_sep.mpr
          ⟨ZFSet.pair_mem_prod.mpr ⟨hξκ, hγβ⟩, ξ, hξκ, γ, hγβ, rfl, Or.inl hγξ⟩)⟩
      -- Run `exists_strict_kappa_chain` requiring `apply g ξ ⊆ height(q)` at every `ξ ∈ κ`!
      let Good : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop := fun ξ _ q =>
        ∃ γ ∈ β, ZFSet.pair ξ γ ∈ g ∧ ∃ αq ∈ κp,
          ∃ tq ∈ TransitiveModel.powersetIn M (binSeqsLtIn M κp),
            q = ZFSet.pair αq tq ∧ γ ⊆ αq
      have hGoodDef : Definable3 M Good :=
        (Delta0Pred.bex_const hT hβM
          ((Delta0Pred.pair_mem_const hT hNe hgM 1 0).and
            (Delta0Pred.bex_const hT hκpM (Delta0Pred.bex_const hT hPowBinM
              ((Delta0Pred.isPair hT hNe 1 0 5).and
                (Delta0Pred.ball hT 2 (Delta0Pred.mem hNe 0 2))))))).toDefinable.of_iff
          fun _ _ => by simp only [envCons_zero, envCons_succ, ZFSet.subset_def, Good]
      have hGoodEx : ∀ ξ ∈ κ, ∀ c ∈ M, IsDecreasingChain hκM hκReg.1 hWκ ξ c →
          (∀ η ∈ ξ, poset.Le (apply c η) r) → ∀ p ∈ poset.P, poset.Le p r →
          (∀ η ∈ ξ, poset.Le p (apply c η)) → ∃ q ∈ poset.P, poset.Le q p ∧ Good ξ c q := by
        intro ξ hξ _ _ _ _ p hpP _ _
        have hγβ : apply g ξ ∈ β := apply_mem_codomain hgFunc hξ
        have hγRank : (apply g ξ).rank < rk := hr ▸ ZFSet.rank_lt_of_mem hγβ
        obtain ⟨αq, tq, hqP, hqp, hγSub⟩ := ih (apply g ξ).rank hγRank (apply g ξ) rfl
          (hκpCard.1.isTransitive _ hβκp hγβ) p hpP
        obtain ⟨_, _, hpEq, hCq⟩ := (mem_higherSouslinPoset_iff hκM hκReg.1 hWκ).mp hqP
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpEq
        have htqIn : tq ∈ TransitiveModel.powersetIn M (binSeqsLtIn M κp) :=
          (TransitiveModel.mem_powersetIn hBinM).mpr ⟨hCq.2.1, hCq.2.2.1⟩
        exact ⟨ZFSet.pair αq tq, hqP, hqp, apply g ξ, hγβ,
          pair_apply_mem (isFunction_of_isFunc hgFunc) ((dom_eq_of_isFunc hgFunc).symm ▸ hξ),
          αq, hCq.1, tq, htqIn, rfl, hγSub⟩
      obtain ⟨c, hcDec, hcLeR, hcStrict, hcGood⟩ :=
        exists_strict_kappa_chain hGCH hκM hκReg hWκLt hrP hGoodDef hGoodEx
      obtain ⟨q, hqP, hqLe⟩ := exists_kappa_lower_bound hκM hκReg hWκ hcDec hcStrict
      obtain ⟨α, t, rfl, hCq⟩ := (mem_higherSouslinPoset_iff hκM hκReg.1 hWκ).mp hqP
      have h0κ : (∅ : ZFSet.{u}) ∈ κ := hWκ (zfNat_mem_omega 0)
      refine ⟨α, t, hqP, poset.le_trans (hqLe ∅ h0κ) (hcLeR ∅ h0κ), fun ζ hζβ => ?_⟩
      -- Since `β` is a limit ordinal, `zfSucc ζ ∈ β`!
      have hSuccζ : zfSucc ζ ∈ β := by
        rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_zfSucc (hβOrd.mem hζβ)) hβOrd with
          hlt | heq | hgt
        · exact hlt
        · exact (hSucc ⟨ζ, hζβ, heq.symm⟩).elim
        · exact (ZFSet.mem_irrefl β (by
            rcases mem_zfSucc.mp hgt with rfl | hIn
            · exact hζβ
            · exact hβOrd.isTransitive _ hζβ hIn)).elim
      obtain ⟨ξ, hξκ, hgξ⟩ := hgSurj (zfSucc ζ) hSuccζ
      obtain ⟨γ, _, hξγ, αq, _, tq, _, hEqc, hγSub⟩ := hcGood ξ hξκ
      have hγEq : γ = zfSucc ζ :=
        (apply_eq_of_mem (isFunction_of_isFunc hgFunc) hξγ).symm.trans hgξ
      have hLeq := hqLe ξ hξκ
      rw [hEqc, le_higherSouslinPoset_iff] at hLeq
      exact hLeq.2.2.1 (hγSub (hγEq ▸ mem_zfSucc_self ζ))

end HigherSouslinPoset

end TopologyByExample.Forcing
