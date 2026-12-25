/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.WideRecursionTheta
public import TopologyByExample.Forcing.CaptureWideModels.IndExtThreads
public import TopologyByExample.Forcing.CaptureWideModels.IndExtBase
public import TopologyByExample.Forcing.Examples.CardinalInjectionHelpers
public import TopologyByExample.Forcing.Tools.HThetaFormula

/-!
# `GoodCutModel` providers discharging `hgm_of` from `WideThetaChoice`

Connects `GoodCutModel.exists_good_cut_model_with_params`,
`Iteration.CountableSupport.exists_name_mem_heredCardLtIn`, and
`WideThetaChoice` to provide countable elementary submodels `gm : GoodCutModel s T.θ`
whose generic extension `gm.middleSubmodel` absorbs any prescribed countable
subset `extra ⊆ H(T.θ)^{s.middle}`:

1. `isCountable_mem_heredCardLtIn`: any countable `extra ∈ M` with
   `extra ⊆ H(θ)^M` belongs to `H(θ)^M` (for regular uncountable `θ`).
2. `mem_heredCardLtIn_ground_of_middle`: cardinal preservation above
   `aleph2In s.ground` reflects `H(T.θ)^{s.middle} ∩ s.ground ⊆ H(T.θ)^{s.ground}`.
3. `WideThetaChoice.prep_P_mem_H`, `prep_le_mem_H`, `assignments_mem_H`,
   `distinguished_P_mem_H`, `distinguished_le_mem_H`, `cX_mem_H_ground`,
   `cJ_mem_H_ground`: all ground-level parameters lie in `H(T.θ)^{s.ground}`
   automatically from `WideThetaChoice`.
4. `exists_goodCutModel_containing_middle`: builds `gm : GoodCutModel s T.θ`
   whose `M₀` contains any countable `groundParams ⊆ H(T.θ)^{s.ground}` (plus
   `prep.P`, `prep.le`) and whose `middleSubmodel` contains every member of
   any countable `extra ⊆ H(T.θ)^{s.middle}`.
5. `threadsFilter_hu'_in_M₀_auto`: discharges `IndExtThreads.threadsFilter_meets_dense`'s
   `hu'_in_M₀` hypothesis unconditionally via `elemSubmodel_subset_of_isCountableIn`.
6. `hgm_of_of_ground_params`: exact `hgm_of` provider matching
   `IndExtState.limit_cf_omega_done` (`IndExtLimitCfOmegaDone.lean`).
7. `exists_goodCutModel_of_middle_stage`: the honest middle-stage variant
   putting `δ, S.kinds, S.books n, params` directly into `gm.middleSubmodel`
   (matching every downstream consumer in `CaptureWideModels`, without the
   over-strong `∈ gm.M₀` typing on non-ground fields of `ModelParams`).

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CaptureVertices CapturePatterns CaptureWide
open CaptureIteration CaptureIteration.Plan CaptureTheta

/-! ### 1. `H(θ)` closure for countable sets and ground reflection -/

/-- Any countable set `extra ∈ M` with `extra ⊆ H(θ)^M` belongs to `H(θ)^M`
when `θ ∈ M` is a regular uncountable cardinal (`ω ∈ θ`). -/
theorem isCountable_mem_heredCardLtIn {M : Set ZFSet.{u}} [TransitiveModel M]
    {θ extra : ZFSet.{u}} (hθM : θ ∈ M) (hθReg : IsRegularCardinalIn M θ)
    (hωθ : ZFSet.omega.{u} ∈ θ) (hexM : extra ∈ M)
    (hexH : extra ⊆ heredCardLtIn M θ) (hexC : IsCountableIn M extra) :
    extra ∈ heredCardLtIn M θ :=
  mem_heredCardLtIn_of_subset hθM hθReg hωθ hexM hexH ⟨ZFSet.omega.{u}, hωθ, hexC⟩

/-- If `x ∈ s.ground.carrier` belongs to `H(T.θ)^{s.middle}`, then
`x ∈ H(T.θ)^{s.ground}` (since `T.θ` remains a cardinal in `s.middle`). -/
theorem mem_heredCardLtIn_ground_of_middle {s : WideSource.{u}}
    {c : Construction s.ground.carrier} (T : WideThetaChoice s c)
    {x : ZFSet.{u}} (hxG : x ∈ s.ground.carrier)
    (hxH : x ∈ heredCardLtIn s.middle.carrier T.θ) :
    x ∈ heredCardLtIn s.ground.carrier T.θ := by
  have htcG : tc x ∈ s.ground.carrier := tc_mem hxG
  obtain ⟨μ, hμG, hμOrd, hbij⟩ := exists_hasBijectionIn_ordinal htcG
  have hμ_lt : μ ∈ T.θ := by
    by_contra hnot
    have hθ_sub_μ : T.θ ⊆ μ := by
      rcases ZFSet.IsOrdinal.mem_trichotomous T.reg_ground.1.1 hμOrd with hlt | heq | hgt
      · exact hμOrd.isTransitive _ hlt
      · exact heq ▸ fun _ h ↦ h
      · exact (hnot hgt).elim
    have hθ_inj_tc_G : HasInjectionIn s.ground.carrier T.θ (tc x) :=
      let ⟨f, hf, hfb⟩ := hbij
      hasInjectionIn_trans T.mem_ground hμG htcG
        (hasInjectionIn_of_subset T.mem_ground hθ_sub_μ) ⟨f, hf, hfb.1⟩
    have hsub_gm := subset_genericExtension _ s.generic.one_mem
    have hθ_inj_tc_M : HasInjectionIn s.middle.carrier T.θ (tc x) := by
      obtain ⟨g, hgG, hgI⟩ := hθ_inj_tc_G
      exact ⟨g, hsub_gm hgG, hgI⟩
    obtain ⟨_, α, hαθ, htc_inj_α⟩ := (mem_heredCardLtIn T.mem_middle T.reg_middle.1).mp hxH
    have hθ_inj_α : HasInjectionIn s.middle.carrier T.θ α :=
      hasInjectionIn_trans T.mem_middle (hsub_gm htcG)
        (TransitiveModel.trans T.mem_middle hαθ) hθ_inj_tc_M htc_inj_α
    exact T.reg_middle.1.2 α hαθ hθ_inj_α
  have htc_inj_μ : HasInjectionIn s.ground.carrier (tc x) μ :=
    let ⟨f, hf, hfb⟩ := hasBijectionIn_symm hμG htcG hbij
    ⟨f, hf, hfb.1⟩
  exact (mem_heredCardLtIn T.mem_ground T.reg_ground.1).mpr ⟨hxG, μ, hμ_lt, htc_inj_μ⟩

/-! ### 2. Ground parameter `H(T.θ)^{s.ground}` memberships from `WideThetaChoice` -/

namespace WideThetaChoice

variable {s : WideSource.{u}} {c : Construction s.ground.carrier}

/-- `(prep aleph2In_mem true).P ∈ H(T.θ)^{s.ground}`. -/
theorem prep_P_mem_H (T : WideThetaChoice s c) :
    (prep (aleph2In_mem (M := s.ground.carrier)) true).P ∈
      heredCardLtIn s.ground.carrier T.θ := by
  let P_prep := prep (aleph2In_mem (M := s.ground.carrier)) true
  have hPP_in_pow : P_prep.P ∈ TransitiveModel.powersetIn s.ground.carrier P_prep.P :=
    (mem_powersetIn P_prep.P_mem).mpr ⟨P_prep.P_mem, fun _ h ↦ h⟩
  exact heredCardLtIn_isTransitive T.mem_ground T.reg_ground.1 _ T.pow_prep_H hPP_in_pow

/-- `(prep aleph2In_mem true).le ∈ H(T.θ)^{s.ground}`. -/
theorem prep_le_mem_H (T : WideThetaChoice s c) :
    (prep (aleph2In_mem (M := s.ground.carrier)) true).le ∈
      heredCardLtIn s.ground.carrier T.θ :=
  subset_mem_heredCardLtIn_of_mem T.mem_ground T.reg_ground.1
    (prep (aleph2In_mem (M := s.ground.carrier)) true).le_mem
    (prod_mem_heredCardLtIn T.mem_ground T.reg_ground T.omega_lt T.prep_P_mem_H T.prep_P_mem_H)
    (prep (aleph2In_mem (M := s.ground.carrier)) true).le_subset

/-- `assignments s.ground (aleph2In s.ground) true ∈ H(T.θ)^{s.ground}`
(via the injection `t ↦ {t}` into `prep.P`). -/
theorem assignments_mem_H (T : WideThetaChoice s c) :
    assignments s.ground.carrier (aleph2In s.ground.carrier) true ∈
      heredCardLtIn s.ground.carrier T.θ := by
  have hκ := aleph2In_mem (M := s.ground.carrier)
  let A := assignments s.ground.carrier (aleph2In s.ground.carrier) true
  let P_prep := prep hκ true
  have hsng_mem : ∀ {t : ZFSet.{u}}, t ∈ A → ({t} : ZFSet.{u}) ∈ P_prep.P :=
    fun {t} ht ↦ by
    have htm : t ∈ s.ground.carrier := ((mem_assignments hκ).mp ht).1
    refine mem_prep.mpr ⟨singleton_mem htm, fun _ h ↦ (ZFSet.mem_singleton.mp h) ▸ ht,
      isCountableIn_singleton htm, fun s₁ h₁ s₂ h₂ ↦ ?_⟩
    rw [ZFSet.mem_singleton.mp h₁, ZFSet.mem_singleton.mp h₂]
    exact coherent_self ((mem_assignments hκ).mp ht).2.2.1
  have hAm : A ∈ s.ground.carrier := assignments_mem (wide := true) hκ
  have hSub : A ⊆ heredCardLtIn s.ground.carrier T.θ := fun t ht ↦ by
    have hsngH : ({t} : ZFSet.{u}) ∈ heredCardLtIn s.ground.carrier T.θ :=
      heredCardLtIn_isTransitive T.mem_ground T.reg_ground.1 _ T.prep_P_mem_H (hsng_mem ht)
    exact heredCardLtIn_isTransitive T.mem_ground T.reg_ground.1 _ hsngH
      (ZFSet.mem_singleton.mpr rfl)
  obtain ⟨_, α, hαθ, hP_inj⟩ :=
    (mem_heredCardLtIn T.mem_ground T.reg_ground.1).mp T.prep_P_mem_H
  have hA_inj_P : HasInjectionIn s.ground.carrier A P_prep.P := by
    let g := ZFSet.pairSep (fun t s₀ ↦ s₀ = {t}) A P_prep.P
    have hgm : g ∈ s.ground.carrier := by
      have hd : Definable2 s.ground.carrier fun t s₀ ↦
          ∀ w ∈ s.ground.carrier, w ∈ s₀ ↔ w = t := by zfdef
      exact pairSep_mem (hd.of_iff fun ρ hρ ↦ by
        constructor
        · intro hall; ext w
          by_cases hw : w ∈ s.ground.carrier
          · rw [hall w hw, ZFSet.mem_singleton]
          · exact ⟨fun h ↦ (hw (TransitiveModel.trans (hρ 1) h)).elim,
              fun h ↦ (hw ((ZFSet.mem_singleton.mp h) ▸ hρ 0)).elim⟩
        · intro he w _; rw [he, ZFSet.mem_singleton]) hAm P_prep.P_mem
    refine ⟨g, hgm, ⟨Filling.pairSep_subset, fun t ht ↦ ?_⟩,
      fun t₁ _ t₂ _ s₀ _ h1 h2 ↦ ?_⟩
    · exact ⟨{t}, Filling.pair_mem_pairSep.mpr ⟨ht, hsng_mem ht, rfl⟩,
        fun _ hy ↦ (Filling.pair_mem_pairSep.mp hy).2.2⟩
    · have e1 := (Filling.pair_mem_pairSep.mp h1).2.2
      have e2 := (Filling.pair_mem_pairSep.mp h2).2.2
      have hs := e1.symm.trans e2
      exact ZFSet.mem_singleton.mp (hs ▸ ZFSet.mem_singleton.mpr rfl)
  have hA_inj_tc : HasInjectionIn s.ground.carrier A (tc P_prep.P) :=
    hasInjectionIn_trans hAm P_prep.P_mem (tc_mem P_prep.P_mem) hA_inj_P
      (hasInjectionIn_of_subset P_prep.P_mem fun _ h ↦ subset_tc _ h)
  have hA_lt : ∃ γ ∈ T.θ, HasInjectionIn s.ground.carrier A γ :=
    ⟨α, hαθ, hasInjectionIn_trans hAm (tc_mem P_prep.P_mem)
      (TransitiveModel.trans T.mem_ground hαθ) hA_inj_tc hP_inj⟩
  exact mem_heredCardLtIn_of_subset T.mem_ground T.reg_ground T.omega_lt hAm hSub hA_lt

/-- `(distinguished aleph2In_mem).P ∈ H(T.θ)^{s.ground}`. -/
theorem distinguished_P_mem_H (T : WideThetaChoice s c) :
    (distinguished (aleph2In_mem (M := s.ground.carrier))).P ∈
      heredCardLtIn s.ground.carrier T.θ :=
  subset_mem_heredCardLtIn_of_mem T.mem_ground T.reg_ground.1
    (distinguished (aleph2In_mem (M := s.ground.carrier))).P_mem
    (prod_mem_heredCardLtIn T.mem_ground T.reg_ground T.omega_lt
      T.prep_P_mem_H T.assignments_mem_H)
    (marked_sub (aleph2In_mem (M := s.ground.carrier)) true)

/-- `(distinguished aleph2In_mem).le ∈ H(T.θ)^{s.ground}`. -/
theorem distinguished_le_mem_H (T : WideThetaChoice s c) :
    (distinguished (aleph2In_mem (M := s.ground.carrier))).le ∈
      heredCardLtIn s.ground.carrier T.θ :=
  subset_mem_heredCardLtIn_of_mem T.mem_ground T.reg_ground.1
    (distinguished (aleph2In_mem (M := s.ground.carrier))).le_mem
    (prod_mem_heredCardLtIn T.mem_ground T.reg_ground T.omega_lt
      T.distinguished_P_mem_H T.distinguished_P_mem_H)
    (distinguished (aleph2In_mem (M := s.ground.carrier))).le_subset

/-- `c.X ∈ H(T.θ)^{s.ground}`. -/
theorem cX_mem_H_ground (T : WideThetaChoice s c) :
    c.X ∈ heredCardLtIn s.ground.carrier T.θ := by
  have hXm : c.X ∈ s.middle.carrier := s.ground_sub c.mem_X
  have hX_in_pow : c.X ∈ TransitiveModel.powersetIn s.middle.carrier c.X :=
    (mem_powersetIn hXm).mpr ⟨hXm, fun _ h ↦ h⟩
  have hX_H_mid : c.X ∈ heredCardLtIn s.middle.carrier T.θ :=
    heredCardLtIn_isTransitive T.mem_middle T.reg_middle.1 _ T.pow_X_H hX_in_pow
  exact mem_heredCardLtIn_ground_of_middle T c.mem_X hX_H_mid

/-- `c.J ∈ H(T.θ)^{s.ground}` (via the injection `t ↦ {⟨0, t⟩}` into
`(extraZeroLift s c 1).P`). -/
theorem cJ_mem_H_ground (T : WideThetaChoice s c) :
    c.J ∈ heredCardLtIn s.ground.carrier T.θ := by
  let P1 := (extraZeroLift s c 1).P
  have hP1_in_pow : P1 ∈ TransitiveModel.powersetIn s.middle.carrier
      (ZFSet.prod P1 s.base.reservoir) ∨
      P1 ∈ heredCardLtIn s.middle.carrier T.θ := .inr <| by
    have hProdH : ZFSet.prod P1 s.base.reservoir ∈ heredCardLtIn s.middle.carrier T.θ :=
      heredCardLtIn_isTransitive T.mem_middle T.reg_middle.1 _ (T.pow_base_prod_H 1)
        ((mem_powersetIn (prod_mem (extraZeroLift s c 1).P_mem s.base.reservoir_mem)).mpr
          ⟨prod_mem (extraZeroLift s c 1).P_mem s.base.reservoir_mem, fun _ h ↦ h⟩)
    have h0r : (∅ : ZFSet.{u}) ∈ s.base.reservoir :=
      (ZFSet.mem_sep.mp (mem_pool.mpr (s.base.empty_valid ∅))).1
    have hP1_sub : P1 ⊆ heredCardLtIn s.middle.carrier T.θ := fun a ha ↦ by
      have hpH := heredCardLtIn_isTransitive T.mem_middle T.reg_middle.1 _ hProdH
        (ZFSet.pair_mem_prod.mpr ⟨ha, h0r⟩)
      exact heredCardLtIn_isTransitive T.mem_middle T.reg_middle.1 _
        (heredCardLtIn_isTransitive T.mem_middle T.reg_middle.1 _ hpH
          (ZFSet.mem_pair.mpr (.inl rfl)))
        (ZFSet.mem_singleton.mpr rfl)
    obtain ⟨_, α, hαθ, hProd_inj⟩ :=
      (mem_heredCardLtIn T.mem_middle T.reg_middle.1).mp hProdH
    have hP1_inj : HasInjectionIn s.middle.carrier P1 (ZFSet.prod P1 s.base.reservoir) := by
      let g := ZFSet.pairSep (fun a p ↦ p = ZFSet.pair a ∅) P1 (ZFSet.prod P1 s.base.reservoir)
      have hgm : g ∈ s.middle.carrier := by
        have _ : (∅ : ZFSet.{u}) ∈ s.middle.carrier := empty_mem _
        exact pairSep_mem (by zfdef) (extraZeroLift s c 1).P_mem
          (prod_mem (extraZeroLift s c 1).P_mem s.base.reservoir_mem)
      refine ⟨g, hgm, ⟨Filling.pairSep_subset, fun a ha ↦ ?_⟩,
        fun a₁ _ a₂ _ p _ h1 h2 ↦ ?_⟩
      · exact ⟨ZFSet.pair a ∅, Filling.pair_mem_pairSep.mpr
          ⟨ha, ZFSet.pair_mem_prod.mpr ⟨ha, h0r⟩, rfl⟩,
          fun _ hy ↦ (Filling.pair_mem_pairSep.mp hy).2.2⟩
      · exact (ZFSet.pair_inj.mp ((Filling.pair_mem_pairSep.mp h1).2.2.symm.trans
          (Filling.pair_mem_pairSep.mp h2).2.2)).1
    have hP1_tc := hasInjectionIn_trans (extraZeroLift s c 1).P_mem
      (prod_mem (extraZeroLift s c 1).P_mem s.base.reservoir_mem)
      (tc_mem (prod_mem (extraZeroLift s c 1).P_mem s.base.reservoir_mem)) hP1_inj
      (hasInjectionIn_of_subset (prod_mem (extraZeroLift s c 1).P_mem s.base.reservoir_mem)
        fun _ h ↦ subset_tc _ h)
    exact mem_heredCardLtIn_of_subset T.mem_middle T.reg_middle T.omega_lt
      (extraZeroLift s c 1).P_mem hP1_sub
      ⟨α, hαθ, hasInjectionIn_trans (extraZeroLift s c 1).P_mem
        (tc_mem (prod_mem (extraZeroLift s c 1).P_mem s.base.reservoir_mem))
        (TransitiveModel.trans T.mem_middle hαθ) hP1_tc hProd_inj⟩
  have hP1_H : P1 ∈ heredCardLtIn s.middle.carrier T.θ := by
    rcases hP1_in_pow with h | h
    · exact heredCardLtIn_isTransitive T.mem_middle T.reg_middle.1 _ (T.pow_base_prod_H 1) h
    · exact h
  have hJ_m : c.J ∈ s.middle.carrier := s.ground_sub c.forest.mem
  have hsng_in : ∀ t ∈ c.J, ({ZFSet.pair (zfNat 0) t} : ZFSet.{u}) ∈ P1 := fun t ht ↦ by
    refine c.forest.mem_power.mpr ⟨?_, fun a ha ↦ ?_⟩
    · intro z hz
      rw [ZFSet.mem_singleton.mp hz]
      exact ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_iff.mpr (by omega), ht⟩
    · have ha0 : a = zfNat 0 := by
        rcases mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega 1) ha) with
          ⟨k, rfl⟩
        have hk : k < 1 := (zfNat_mem_zfNat_iff k 1).mp ha
        have : k = 0 := by omega
        subst this; rfl
      rw [ha0]
      exact ⟨t, ZFSet.mem_singleton.mpr rfl, fun y hy ↦
        (ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp hy)).2⟩
  have hJ_sub : c.J ⊆ heredCardLtIn s.middle.carrier T.θ := fun t ht ↦ by
    have hsH := heredCardLtIn_isTransitive T.mem_middle T.reg_middle.1 _ hP1_H (hsng_in t ht)
    have hpH := heredCardLtIn_isTransitive T.mem_middle T.reg_middle.1 _ hsH
      (ZFSet.mem_singleton.mpr rfl)
    exact heredCardLtIn_isTransitive T.mem_middle T.reg_middle.1 _
      (heredCardLtIn_isTransitive T.mem_middle T.reg_middle.1 _ hpH
        (ZFSet.mem_pair.mpr (.inr rfl)))
      (ZFSet.mem_pair.mpr (.inr rfl))
  have hJ_inj : HasInjectionIn s.middle.carrier c.J P1 := by
    let g := ZFSet.pairSep (fun t a ↦ a = {ZFSet.pair (zfNat 0) t}) c.J P1
    have hgm : g ∈ s.middle.carrier := by
      have _ : zfNat.{u} 0 ∈ s.middle.carrier := empty_mem _
      have hd : Definable2 s.middle.carrier fun t a ↦
          ∀ w ∈ s.middle.carrier, w ∈ a ↔ w = ZFSet.pair (zfNat 0) t := by zfdef
      exact pairSep_mem (hd.of_iff fun ρ hρ ↦ by
        constructor
        · intro hall; ext w
          by_cases hw : w ∈ s.middle.carrier
          · rw [hall w hw, ZFSet.mem_singleton]
          · exact ⟨fun h ↦ (hw (TransitiveModel.trans (hρ 1) h)).elim,
              fun h ↦ (hw ((ZFSet.mem_singleton.mp h) ▸ pair_mem (empty_mem _) (hρ 0))).elim⟩
        · intro he w _; rw [he, ZFSet.mem_singleton]) hJ_m (extraZeroLift s c 1).P_mem
    refine ⟨g, hgm, ⟨Filling.pairSep_subset, fun t ht ↦ ?_⟩,
      fun t₁ _ t₂ _ a _ h1 h2 ↦ ?_⟩
    · exact ⟨{ZFSet.pair (zfNat 0) t}, Filling.pair_mem_pairSep.mpr ⟨ht, hsng_in t ht, rfl⟩,
        fun _ hy ↦ (Filling.pair_mem_pairSep.mp hy).2.2⟩
    · have hs := (Filling.pair_mem_pairSep.mp h1).2.2.symm.trans
        (Filling.pair_mem_pairSep.mp h2).2.2
      exact (ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp
        (hs ▸ ZFSet.mem_singleton.mpr rfl))).2
  obtain ⟨_, α, hαθ, hP1_tc_inj⟩ :=
    (mem_heredCardLtIn T.mem_middle T.reg_middle.1).mp hP1_H
  have hJ_H_mid : c.J ∈ heredCardLtIn s.middle.carrier T.θ :=
    mem_heredCardLtIn_of_subset T.mem_middle T.reg_middle T.omega_lt hJ_m hJ_sub
      ⟨α, hαθ, hasInjectionIn_trans hJ_m (tc_mem (extraZeroLift s c 1).P_mem)
        (TransitiveModel.trans T.mem_middle hαθ)
        (hasInjectionIn_trans hJ_m (extraZeroLift s c 1).P_mem
          (tc_mem (extraZeroLift s c 1).P_mem) hJ_inj
          (hasInjectionIn_of_subset (extraZeroLift s c 1).P_mem fun _ h ↦ subset_tc _ h))
        hP1_tc_inj⟩
  exact mem_heredCardLtIn_ground_of_middle T c.forest.mem hJ_H_mid

end WideThetaChoice

/-! ### 3. Unconditional `hu'_in_M₀` for `IndExtThreads.threadsFilter_meets_dense` -/

/-- Unconditional discharge of `IndExtThreads.threadsFilter_meets_dense`'s
`hu'_in_M₀` hypothesis: every member `u' ∈ a` of a condition `a ∈ gm.M₀` of
`prep aleph2In_mem true` lies in `gm.M₀` by countability. -/
theorem threadsFilter_hu'_in_M₀_auto {s : WideSource.{u}} {θ : ZFSet.{u}}
    (gm : GoodCutModel s θ)
    {a u τ : ZFSet.{u}} (haM₀ : a ∈ gm.M₀)
    (h1θ : aleph1In s.ground.carrier ∈ θ)
    (haP : a ∈ (prep (aleph2In_mem (M := s.ground.carrier)) true).P)
    (h : ∃ u' ∈ assignments s.ground.carrier (aleph2In s.ground.carrier) true,
      u' ⊆ u ∧ u' ∈ a ∧
      ForcesMem (prep (aleph2In_mem (M := s.ground.carrier)) true) a
        (check (prep (aleph2In_mem (M := s.ground.carrier)) true).one u') τ) :
    ∃ u' ∈ gm.M₀, u' ∈ assignments s.ground.carrier (aleph2In s.ground.carrier) true ∧
      u' ⊆ u ∧ u' ∈ a ∧
      ForcesMem (prep (aleph2In_mem (M := s.ground.carrier)) true) a
        (check (prep (aleph2In_mem (M := s.ground.carrier)) true).one u') τ := by
  obtain ⟨u', hu'a, hu'u, hu'in, hfm⟩ := h
  have hωθ := omega_mem_of_aleph1_mem gm.theta_reg h1θ
  have hu'M₀ : u' ∈ gm.M₀ :=
    elemSubmodel_subset_of_isCountableIn gm.theta_mem gm.theta_reg hωθ gm.M₀_elem.2.2
      haM₀ (mem_prep.mp haP).2.2.1 hu'in
  exact ⟨u', hu'M₀, hu'a, hu'u, hu'in, hfm⟩

/-! ### 4. `GoodCutModel` containing arbitrary countable `extra ⊆ H(T.θ)^{s.middle}` -/

/-- Every countable subset `extra ∈ s.middle.carrier` of `H(T.θ)^{s.middle}`
can be absorbed into `gm.middleSubmodel` of a `GoodCutModel s T.θ`, while
simultaneously placing any countable `groundParams ⊆ H(T.θ)^{s.ground}` (plus
`prep.P`, `prep.le`, `c.X`, `c.J`) into `gm.M₀`. -/
theorem exists_goodCutModel_containing_middle {s : WideSource.{u}}
    {c : Construction s.ground.carrier} (T : WideThetaChoice s c)
    {groundParams : ZFSet.{u}} (hgpM : groundParams ∈ s.ground.carrier)
    (hgpH : groundParams ⊆ heredCardLtIn s.ground.carrier T.θ)
    (hgpC : IsCountableIn s.ground.carrier groundParams)
    {extra : ZFSet.{u}} (hexM : extra ∈ s.middle.carrier)
    (hexH : extra ⊆ heredCardLtIn s.middle.carrier T.θ)
    (hexC : IsCountableIn s.middle.carrier extra) :
    ∃ gm : GoodCutModel s T.θ,
      (prep (aleph2In_mem (M := s.ground.carrier)) true).P ∈ gm.M₀ ∧
      (prep (aleph2In_mem (M := s.ground.carrier)) true).le ∈ gm.M₀ ∧
      c.X ∈ gm.M₀ ∧ c.J ∈ gm.M₀ ∧
      groundParams ⊆ gm.M₀ ∧
      extra ⊆ gm.middleSubmodel := by
  let hκ := aleph2In_mem (M := s.ground.carrier)
  let P_prep := prep hκ true
  have hex_in_H : extra ∈ heredCardLtIn s.middle.carrier T.θ :=
    isCountable_mem_heredCardLtIn T.mem_middle T.reg_middle T.omega_lt hexM hexH hexC
  obtain ⟨σ, hσH, hσName, hσVal⟩ :=
    exists_name_mem_heredCardLtIn s.ground P_prep T.mem_ground T.reg_ground T.omega_lt
      T.prep_P_mem_H s.generic hex_in_H
  have hσM : σ ∈ s.ground.carrier :=
    ((mem_heredCardLtIn T.mem_ground T.reg_ground.1).mp hσH).1
  let fixed : ZFSet.{u} := {P_prep.P, P_prep.le, c.X, c.J, σ}
  have h1m : ({σ} : ZFSet.{u}) ∈ s.ground.carrier := singleton_mem hσM
  have h2m : ({c.J, σ} : ZFSet.{u}) ∈ s.ground.carrier := insert_mem c.forest.mem h1m
  have h3m : ({c.X, c.J, σ} : ZFSet.{u}) ∈ s.ground.carrier := insert_mem c.mem_X h2m
  have h4m : ({P_prep.le, c.X, c.J, σ} : ZFSet.{u}) ∈ s.ground.carrier :=
    insert_mem P_prep.le_mem h3m
  have h5m : fixed ∈ s.ground.carrier := insert_mem P_prep.P_mem h4m
  have hallM : groundParams ∪ fixed ∈ s.ground.carrier := union_mem hgpM h5m
  have hallH : groundParams ∪ fixed ⊆ heredCardLtIn s.ground.carrier T.θ := fun z hz ↦ by
    rcases ZFSet.mem_union.mp hz with h | h
    · exact hgpH h
    · rcases ZFSet.mem_insert_iff.mp h with rfl | h
      · exact T.prep_P_mem_H
      · rcases ZFSet.mem_insert_iff.mp h with rfl | h
        · exact T.prep_le_mem_H
        · rcases ZFSet.mem_insert_iff.mp h with rfl | h
          · exact T.cX_mem_H_ground
          · rcases ZFSet.mem_insert_iff.mp h with rfl | h
            · exact T.cJ_mem_H_ground
            · rw [ZFSet.mem_singleton.mp h]; exact hσH
  have hallC : IsCountableIn s.ground.carrier (groundParams ∪ fixed) :=
    isCountableIn_union hgpM h5m hgpC
      (isCountableIn_insert P_prep.P_mem h4m
        (isCountableIn_insert P_prep.le_mem h3m
          (isCountableIn_insert c.mem_X h2m
            (isCountableIn_insert c.forest.mem h1m (isCountableIn_singleton hσM)))))
  obtain ⟨gm, hsub⟩ := exists_good_cut_model_with_params s T.mem_ground T.reg_ground
    T.omega_lt T.distinguished_P_mem_H T.distinguished_le_mem_H hallM hallH hallC
  have hPN : P_prep.P ∈ gm.M₀ := hsub (ZFSet.mem_union.mpr (.inr (ZFSet.mem_insert _ _)))
  have hLN : P_prep.le ∈ gm.M₀ :=
    hsub (ZFSet.mem_union.mpr (.inr (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert _ _))))
  have hXN : c.X ∈ gm.M₀ :=
    hsub (ZFSet.mem_union.mpr (.inr (ZFSet.mem_insert_of_mem _
      (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert _ _)))))
  have hJN : c.J ∈ gm.M₀ :=
    hsub (ZFSet.mem_union.mpr (.inr (ZFSet.mem_insert_of_mem _
      (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert _ _))))))
  have hσN : σ ∈ gm.M₀ :=
    hsub (ZFSet.mem_union.mpr (.inr (ZFSet.mem_insert_of_mem _
      (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _
        (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)))))))
  have hex_in_N : extra ∈ gm.middleSubmodel :=
    (mem_genericSubmodel_iff P_prep s.generic.one_mem).mpr ⟨σ, hσN, hσName, hσVal⟩
  have hEl := gm.middleSubmodel_elem T.pow_prep_H hPN hLN
  have hex_sub_N : extra ⊆ gm.middleSubmodel :=
    elemSubmodel_subset_of_isCountableIn T.mem_middle T.reg_middle T.omega_lt hEl.2.2
      hex_in_N hexC
  exact ⟨gm, hPN, hLN, hXN, hJN, fun z hz ↦ hsub (ZFSet.mem_union.mpr (.inl hz)), hex_sub_N⟩

/-! ### 5. `hgm_of` adapter for `IndExtState.limit_cf_omega_done` -/

/-- Exact `hgm_of` provider for `IndExtState.limit_cf_omega_done` from
`WideThetaChoice` and `exists_goodCutModel_containing_middle`.

NOTE: `ModelParams` (`IndExtZero.lean`) places `delta_mem`, `kinds_mem`,
`books_mem`, and `params_mem` in `gm.M₀` rather than `gm.middleSubmodel`,
even though downstream consumers in `CaptureWideModels` only use them via
`gm.M₀_subset_middleSubmodel` (while `X_mem` and `forest_mem` truly live in
`s.ground.carrier`). We pass those countable families explicitly (`Bset` in
`H(T.θ)^{s.ground}`, `Mset` in `H(T.θ)^{s.middle}`) and also provide the
unconditional middle-stage version `exists_goodCutModel_of_middle_stage` below. -/
theorem hgm_of_of_ground_params {s : WideSource.{u}}
    {c : Construction s.ground.carrier} {P_tag : TagPartition s.middle}
    {δ : ZFSet.{u}} (T : WideThetaChoice s c)
    (S : RemapStageData s c P_tag δ) (params : ZFSet.{u})
    (hδ_H : δ ∈ heredCardLtIn s.ground.carrier T.θ)
    (hkinds_H : S.kinds ∈ heredCardLtIn s.ground.carrier T.θ)
    (hparams_H : params ∈ heredCardLtIn s.ground.carrier T.θ)
    {Bset : ZFSet.{u}} (hBM : Bset ∈ s.ground.carrier)
    (hBH : Bset ⊆ heredCardLtIn s.ground.carrier T.θ)
    (hBC : IsCountableIn s.ground.carrier Bset)
    (hBin : ∀ n, S.books n ∈ Bset)
    {Mset : ZFSet.{u}} (hMM : Mset ∈ s.middle.carrier)
    (hMH : Mset ⊆ heredCardLtIn s.middle.carrier T.θ)
    (hMC : IsCountableIn s.middle.carrier Mset)
    (hMin : ∀ n, (S.iters n).poset.P ∈ Mset ∧ (S.iters n).poset.le ∈ Mset ∧
      (extraZeroLift s c n).P ∈ Mset ∧ (extraZeroLift s c n).le ∈ Mset)
    (hEmbin : ∀ n k, (S.emb n k).fn ∈ Mset)
    (hthreads : ∀ gm : GoodCutModel s T.θ,
      (prep (aleph2In_mem (M := s.ground.carrier)) true).P ∈ gm.M₀ →
      (prep (aleph2In_mem (M := s.ground.carrier)) true).le ∈ gm.M₀ →
      IsElemGeneric (threads s.generic) gm.middleSubmodel gm.threadsFilter) :
    ∀ (extra : ZFSet.{u}), extra ∈ s.middle.carrier →
      extra ⊆ heredCardLtIn s.middle.carrier T.θ → IsCountableIn s.middle.carrier extra →
      ∃ gm : GoodCutModel s T.θ, ModelParams S params gm ∧
        (∀ n k, (S.emb n k).fn ∈ gm.middleSubmodel) ∧
        extra ⊆ gm.middleSubmodel := by
  intro extra hexM hexH hexC
  have hδm : δ ∈ s.ground.carrier :=
    ((mem_heredCardLtIn T.mem_ground T.reg_ground.1).mp hδ_H).1
  have hkm : S.kinds ∈ s.ground.carrier :=
    ((mem_heredCardLtIn T.mem_ground T.reg_ground.1).mp hkinds_H).1
  have hpm : params ∈ s.ground.carrier :=
    ((mem_heredCardLtIn T.mem_ground T.reg_ground.1).mp hparams_H).1
  let gfix : ZFSet.{u} := {δ, S.kinds, params}
  have hgfixM : gfix ∈ s.ground.carrier := insert_mem hδm (upair_mem hkm hpm)
  have hgfixH : gfix ⊆ heredCardLtIn s.ground.carrier T.θ := fun z hz ↦ by
    rcases ZFSet.mem_insert_iff.mp hz with rfl | hz
    · exact hδ_H
    · rcases ZFSet.mem_insert_iff.mp hz with rfl | hz
      · exact hkinds_H
      · rw [ZFSet.mem_singleton.mp hz]; exact hparams_H
  have hgfixC : IsCountableIn s.ground.carrier gfix :=
    isCountableIn_insert hδm (upair_mem hkm hpm)
      (isCountableIn_insert hkm (singleton_mem hpm) (isCountableIn_singleton hpm))
  let gp := gfix ∪ Bset
  have hgpM : gp ∈ s.ground.carrier := union_mem hgfixM hBM
  have hgpH : gp ⊆ heredCardLtIn s.ground.carrier T.θ := fun z hz ↦
    (ZFSet.mem_union.mp hz).elim (hgfixH ·) (hBH ·)
  have hgpC : IsCountableIn s.ground.carrier gp := isCountableIn_union hgfixM hBM hgfixC hBC
  let extra' := extra ∪ Mset
  have hex'M : extra' ∈ s.middle.carrier := union_mem hexM hMM
  have hex'H : extra' ⊆ heredCardLtIn s.middle.carrier T.θ := fun z hz ↦
    (ZFSet.mem_union.mp hz).elim (hexH ·) (hMH ·)
  have hex'C : IsCountableIn s.middle.carrier extra' := isCountableIn_union hexM hMM hexC hMC
  obtain ⟨gm, hPN, hLN, hXN, hJN, hgpN, hex'N⟩ :=
    exists_goodCutModel_containing_middle T hgpM hgpH hgpC hex'M hex'H hex'C
  have hδ_N : δ ∈ gm.M₀ := hgpN (ZFSet.mem_union.mpr (.inl (ZFSet.mem_insert _ _)))
  have hk_N : S.kinds ∈ gm.M₀ :=
    hgpN (ZFSet.mem_union.mpr (.inl (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert _ _))))
  have hp_N : params ∈ gm.M₀ :=
    hgpN (ZFSet.mem_union.mpr (.inl (ZFSet.mem_insert_of_mem _
      (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)))))
  refine ⟨gm, T.mk_modelParams S gm hPN hLN hδ_N hk_N
    (fun n ↦ hgpN (ZFSet.mem_union.mpr (.inr (hBin n)))) hp_N hXN hJN
    (fun n ↦ hex'N (ZFSet.mem_union.mpr (.inr (hMin n).1)))
    (fun n ↦ hex'N (ZFSet.mem_union.mpr (.inr (hMin n).2.1)))
    (fun n ↦ hex'N (ZFSet.mem_union.mpr (.inr (hMin n).2.2.1)))
    (fun n ↦ hex'N (ZFSet.mem_union.mpr (.inr (hMin n).2.2.2)))
    (hthreads gm hPN hLN),
    fun n k ↦ hex'N (ZFSet.mem_union.mpr (.inr (hEmbin n k))),
    fun z hz ↦ hex'N (ZFSet.mem_union.mpr (.inl hz))⟩

/-- Middle-stage variant of `hgm_of`: requires NO ground membership for
`S.kinds`, `S.books`, or `params` (only `δ ∈ s.ground`, automatic for ordinals),
placing all middle-model stage data directly into `gm.middleSubmodel`. -/
theorem exists_goodCutModel_of_middle_stage {s : WideSource.{u}}
    {c : Construction s.ground.carrier} {P_tag : TagPartition s.middle}
    {δ : ZFSet.{u}} (T : WideThetaChoice s c)
    (S : RemapStageData s c P_tag δ) (params : ZFSet.{u})
    (hδ_ord : δ.IsOrdinal) (hδ_sub : δ ⊆ s.base.κ)
    (hMset : ∃ Mset ∈ s.middle.carrier, Mset ⊆ heredCardLtIn s.middle.carrier T.θ ∧
      IsCountableIn s.middle.carrier Mset ∧
      S.kinds ∈ Mset ∧ params ∈ Mset ∧ (∀ n, S.books n ∈ Mset) ∧
      (∀ n, (S.iters n).poset.P ∈ Mset ∧ (S.iters n).poset.le ∈ Mset ∧
        (extraZeroLift s c n).P ∈ Mset ∧ (extraZeroLift s c n).le ∈ Mset) ∧
      (∀ n k, (S.emb n k).fn ∈ Mset))
    {extra : ZFSet.{u}} (hexM : extra ∈ s.middle.carrier)
    (hexH : extra ⊆ heredCardLtIn s.middle.carrier T.θ)
    (hexC : IsCountableIn s.middle.carrier extra) :
    ∃ gm : GoodCutModel s T.θ,
      IsCountableElemSubmodel s.middle.carrier gm.middleSubmodel
        (heredCardLtIn s.middle.carrier T.θ) ∧
      δ ∈ gm.M₀ ∧ c.X ∈ gm.M₀ ∧ c.J ∈ gm.M₀ ∧
      S.kinds ∈ gm.middleSubmodel ∧ params ∈ gm.middleSubmodel ∧
      (∀ n, S.books n ∈ gm.middleSubmodel) ∧
      (∀ n, (S.iters n).poset.P ∈ gm.middleSubmodel ∧
        (S.iters n).poset.le ∈ gm.middleSubmodel ∧
        (extraZeroLift s c n).P ∈ gm.middleSubmodel ∧
        (extraZeroLift s c n).le ∈ gm.middleSubmodel) ∧
      (∀ n k, (S.emb n k).fn ∈ gm.middleSubmodel) ∧
      extra ⊆ gm.middleSubmodel := by
  have hδM : δ ∈ s.middle.carrier := by
    by_cases hsub : δ = s.base.κ
    · exact hsub ▸ s.base.sys.coords
    · have hκO : s.base.κ.IsOrdinal := s.base.ord
      rcases ZFSet.IsOrdinal.mem_trichotomous hδ_ord hκO with hlt | heq | hgt
      · exact TransitiveModel.trans s.base.sys.coords hlt
      · exact (hsub heq).elim
      · exact (ZFSet.mem_irrefl _ (hδ_sub hgt)).elim
  have hδG : δ ∈ s.ground.carrier :=
    (isOrdinal_mem_genericExtension_iff s.generic hδ_ord).mp hδM
  have hδ_H_mid : δ ∈ heredCardLtIn s.middle.carrier T.θ := by
    have hκ_H : s.base.κ ∈ heredCardLtIn s.middle.carrier T.θ :=
      (mem_heredCardLtIn T.mem_middle T.reg_middle.1).mpr
        ⟨s.base.sys.coords, s.base.κ, s.length.symm ▸ T.aleph2_lt,
          hasInjectionIn_of_subset (tc_mem s.base.sys.coords)
            (tc_subset_of_isTransitive (fun _ h ↦ h) s.base.ord.isTransitive)⟩
    exact subset_mem_heredCardLtIn_of_mem T.mem_middle T.reg_middle.1 hδM hκ_H hδ_sub
  have hδ_H_g : δ ∈ heredCardLtIn s.ground.carrier T.θ :=
    mem_heredCardLtIn_ground_of_middle T hδG hδ_H_mid
  obtain ⟨Mset, hMM, hMH, hMC, hkM, hpM, hbM, hPMin, hEmbin⟩ := hMset
  let extra' := extra ∪ Mset
  obtain ⟨gm, hPN, hLN, hXN, hJN, hgpN, hex'N⟩ :=
    exists_goodCutModel_containing_middle T (groundParams := {δ})
      (singleton_mem hδG) (fun _ h ↦ (ZFSet.mem_singleton.mp h) ▸ hδ_H_g)
      (isCountableIn_singleton hδG)
      (union_mem hexM hMM)
      (fun z hz ↦ (ZFSet.mem_union.mp hz).elim (hexH ·) (hMH ·))
      (isCountableIn_union hexM hMM hexC hMC)
  exact ⟨gm, gm.middleSubmodel_elem T.pow_prep_H hPN hLN,
    hgpN (ZFSet.mem_singleton.mpr rfl), hXN, hJN,
    hex'N (ZFSet.mem_union.mpr (.inr hkM)),
    hex'N (ZFSet.mem_union.mpr (.inr hpM)),
    fun n ↦ hex'N (ZFSet.mem_union.mpr (.inr (hbM n))),
    fun n ↦ ⟨hex'N (ZFSet.mem_union.mpr (.inr (hPMin n).1)),
      hex'N (ZFSet.mem_union.mpr (.inr (hPMin n).2.1)),
      hex'N (ZFSet.mem_union.mpr (.inr (hPMin n).2.2.1)),
      hex'N (ZFSet.mem_union.mpr (.inr (hPMin n).2.2.2))⟩,
    fun n k ↦ hex'N (ZFSet.mem_union.mpr (.inr (hEmbin n k))),
    fun z hz ↦ hex'N (ZFSet.mem_union.mpr (.inl hz))⟩

end TopologyByExample.Forcing.CaptureWideModels
