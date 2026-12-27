/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.PowersUnderCH
public import TopologyByExample.Forcing.Combinatorics.ClosingChain
public import TopologyByExample.Forcing.Definability.PureToDefinable
public import TopologyByExample.Forcing.Iteration.CS.Aleph2CC
public import TopologyByExample.Forcing.Iteration.CS.Cofinal
public import TopologyByExample.Forcing.Iteration.CS.ExtensionProperty
public import TopologyByExample.Forcing.Iteration.CS.KappaCC
public import TopologyByExample.Forcing.Iteration.CS.LimitStep
public import TopologyByExample.Forcing.Iteration.CS.Poset
public import TopologyByExample.Forcing.Iteration.CS.Proper
public import TopologyByExample.Forcing.Iteration.CS.Recursion
public import TopologyByExample.Forcing.Iteration.CS.Reflect
public import TopologyByExample.Forcing.Iteration.CS.Restrict
public import TopologyByExample.Forcing.Iteration.CS.SubmodelNames
public import TopologyByExample.Forcing.Iteration.CS.Successor
public import TopologyByExample.Forcing.Iteration.MixNames
public import TopologyByExample.Forcing.Iteration.TwoStep.CanonicalNames
public import TopologyByExample.Forcing.Iteration.TwoStep.Generic
public import TopologyByExample.Forcing.Iteration.TwoStep.Poset
public import TopologyByExample.Forcing.Iteration.TwoStep.Proper
public import TopologyByExample.Forcing.Preservation.KappaCC
public import TopologyByExample.Forcing.Proper.GenericSubmodel
public import TopologyByExample.Forcing.Proper.GenericSubmodelIso
public import TopologyByExample.Forcing.Proper.HThetaExtension
public import TopologyByExample.Forcing.Proper.HThetaTruth
public import TopologyByExample.Forcing.Proper.IsomorphicSubmodels
public import TopologyByExample.Forcing.Proper.SkolemHullFamily

/-!
# Posets with the `κ`-chain condition preserve large cardinals

If a poset has the `κ`-chain condition for a regular cardinal `κ`, then every function of the
extension is covered by a function of the ground model with small values. So the cardinals from `κ`
on are preserved.

This file was written by Gemini (Google's AI model) and refactored by
Antigravity (Google's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

private theorem hasKappaCC_approx_small (M : CTM.{u}) (poset : ForcingPoset M.carrier)
    {κ a b τ p₀ x : ZFSet.{u}} (hκM : κ ∈ M.carrier) (hKcc : HasKappaCC M.carrier poset κ)
    (ha : a ∈ M.carrier) (hb : b ∈ M.carrier) (hτM : τ ∈ M.carrier) (hτName : IsName poset.P τ)
    (hp₀P : p₀ ∈ poset.P) (hx : x ∈ a)
    (hp₀F : Forces poset (ZFFormula.isFunc 0 1 2) p₀
      (envCons (check poset.one a) (envCons (check poset.one b) (envCons τ (fun _ => ∅))))) :
    ∃ δ ∈ κ, HasInjectionIn M.carrier
      (ZFSet.sep (fun y => ∃ q ∈ poset.P, poset.Le q p₀ ∧
        ForcesMem poset q (opairName poset.one (check poset.one x) (check poset.one y)) τ) b)
      δ := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have hNe := TransitiveModel.nonempty (M := M.carrier)
  have hxM := hTrans ha hx
  have hp₀M := hTrans poset.P_mem hp₀P
  have hFPM := definable3_forcesPairMem poset hτM
  have hFMx : Definable2 M.carrier (fun q y =>
      ForcesMem poset q (opairName poset.one (check poset.one x) (check poset.one y)) τ) :=
    ((hFPM.reindex (fun | 0 => 1 | 1 => 0 | 2 => 2 | n => n)).spec hxM).of_iff fun _ _ => by
      simp only [Function.comp_apply, envCons_zero, envCons_succ]
  let Ax := ZFSet.sep (fun y => ∃ q ∈ poset.P, poset.Le q p₀ ∧
    ForcesMem poset q (opairName poset.one (check poset.one x) (check poset.one y)) τ) b
  have hAxM : Ax ∈ M.carrier := TransitiveModel.sep_mem_of_definable
    ((DefinablePred.bex_const hTrans poset.P_mem
      (((poset.delta0_le 1 0).spec hp₀M).toDefinable.and hFMx)).of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ]) hb
  obtain ⟨γ, hγM, hγOrd, e, heM, heFunc, heSurj⟩ := TransitiveModel.choice poset.P_mem
  let g := ZFSet.sep (fun p => ∃ y ∈ Ax, ∃ q ∈ poset.P, p = ZFSet.pair y q ∧
      ∃ ξ ∈ γ, ZFSet.pair ξ q ∈ e ∧ poset.Le q p₀ ∧
        ForcesMem poset q (opairName poset.one (check poset.one x) (check poset.one y)) τ ∧
        ∀ η ∈ ξ, ∀ q' ∈ poset.P, ZFSet.pair η q' ∈ e → poset.Le q' p₀ →
          ¬ ForcesMem poset q' (opairName poset.one (check poset.one x) (check poset.one y)) τ)
    (ZFSet.prod Ax poset.P)
  have hgM : g ∈ M.carrier := by
    have hMin : DefinablePred M.carrier (fun ρ =>
        ∀ η ∈ ρ 0, ∀ q' ∈ poset.P, ZFSet.pair η q' ∈ e → poset.Le q' p₀ →
          ¬ ForcesMem poset q'
              (opairName poset.one (check poset.one x) (check poset.one (ρ 2))) τ) :=
      (DefinablePred.ball hTrans 0
        (DefinablePred.ball_const hTrans poset.P_mem
          ((Delta0Pred.pair_mem_const hTrans hNe heM 1 0).toDefinable.imp
            (((poset.delta0_le 1 0).spec hp₀M).toDefinable.imp
              (hFMx.reindex (fun | 0 => 0 | 1 => 4 | n => n)).not)))).of_iff fun _ _ => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ]
    have hP : Definable1 M.carrier (fun p => ∃ y ∈ Ax, ∃ q ∈ poset.P, p = ZFSet.pair y q ∧
        ∃ ξ ∈ γ, ZFSet.pair ξ q ∈ e ∧ poset.Le q p₀ ∧
          ForcesMem poset q (opairName poset.one (check poset.one x) (check poset.one y)) τ ∧
          ∀ η ∈ ξ, ∀ q' ∈ poset.P, ZFSet.pair η q' ∈ e → poset.Le q' p₀ →
            ¬ ForcesMem poset q'
                (opairName poset.one (check poset.one x) (check poset.one y)) τ) :=
      (DefinablePred.bex_const hTrans hAxM
        (DefinablePred.bex_const hTrans poset.P_mem
          ((Delta0Pred.isPair hTrans hNe 1 0 2).toDefinable.and
            (DefinablePred.bex_const hTrans hγM
              ((Delta0Pred.pair_mem_const hTrans hNe heM 0 1).toDefinable.and
                (((poset.delta0_le 2 0).spec hp₀M).toDefinable.and
                  ((hFMx.reindex (fun | 0 => 1 | 1 => 2 | n => n)).and hMin))))))).of_iff
        fun _ _ => by simp only [Function.comp_apply, envCons_zero, envCons_succ]
    exact TransitiveModel.sep_mem_of_definable hP (TransitiveModel.prod_mem hAxM poset.P_mem)
  have hgmem : ∀ y q, ZFSet.pair y q ∈ g ↔ y ∈ Ax ∧ q ∈ poset.P ∧
      ∃ ξ ∈ γ, ZFSet.pair ξ q ∈ e ∧ poset.Le q p₀ ∧
        ForcesMem poset q (opairName poset.one (check poset.one x) (check poset.one y)) τ ∧
        ∀ η ∈ ξ, ∀ q' ∈ poset.P, ZFSet.pair η q' ∈ e → poset.Le q' p₀ →
          ¬ ForcesMem poset q' (opairName poset.one (check poset.one x) (check poset.one y)) τ := by
    intro y q; simp only [g, ZFSet.mem_sep, ZFSet.pair_mem_prod]
    exact ⟨fun ⟨⟨hy, hq⟩, _, _, _, _, hp, hr⟩ => by
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; exact ⟨hy, hq, hr⟩,
      fun ⟨hy, hq, hr⟩ => ⟨⟨hy, hq⟩, y, hy, q, hq, rfl, hr⟩⟩
  let ρFunc : ℕ → ZFSet.{u} :=
    envCons (check poset.one a) (envCons (check poset.one b) (envCons τ (fun _ => ∅)))
  have hρM : ∀ i, ρFunc i ∈ M.carrier := fun
    | 0 => check_mem poset.one_mem ha | 1 => check_mem poset.one_mem hb
    | 2 => hτM | _ + 3 => TransitiveModel.empty_mem M.carrier
  have hρN : ∀ i, IsName poset.P (ρFunc i) := fun
    | 0 => isName_check poset.one_mem_P a | 1 => isName_check poset.one_mem_P b
    | 2 => hτName | _ + 3 => isName_empty poset.P
  have hCompatEq : ∀ y₁ ∈ b, ∀ y₂ ∈ b, ∀ q₁ q₂,
      poset.Le q₁ p₀ → poset.Le q₂ p₀ →
      ForcesMem poset q₁ (opairName poset.one (check poset.one x) (check poset.one y₁)) τ →
      ForcesMem poset q₂ (opairName poset.one (check poset.one x) (check poset.one y₂)) τ →
      poset.Compat q₁ q₂ → y₁ = y₂ := by
    intro y₁ hy₁ y₂ hy₂ q₁ q₂ hq₁p hq₂p hF₁ hF₂ ⟨r, hrP, hrq₁, hrq₂⟩
    obtain ⟨H, hH, hrH⟩ := exists_generic M poset hrP
    have hp₀H := hH.upward hrH hp₀P (hrq₁.trans hq₁p)
    have hq₁H := hH.upward hrH hq₁p.mem_left hrq₁
    have hq₂H := hH.upward hrH hq₂p.mem_left hrq₂
    have hRealH := (truth_lemma hH (ZFFormula.isFunc 0 1 2) hρM hρN).mpr ⟨p₀, hp₀H, hp₀F⟩
    rw [ZFFormula.realize_isFunc (isTransitiveClass_genericExtension hTrans poset.P H)
      ⟨_, hρM 0, hρN 0, rfl⟩ ⟨_, hρM 1, hρN 1, rfl⟩ ⟨_, hρM 2, hρN 2, rfl⟩] at hRealH
    simp only [Function.comp_apply, ρFunc, envCons_zero, envCons_succ,
      val_check hH.one_mem] at hRealH
    have hm₁ : ZFSet.pair x y₁ ∈ val H τ := by
      have h := (truth_mem hH (opairName_mem poset.one_mem (check_mem poset.one_mem hxM)
          (check_mem poset.one_mem (hTrans hb hy₁))) hτM
        (isName_opairName poset.one_mem_P (isName_check poset.one_mem_P x)
          (isName_check poset.one_mem_P y₁)) hτName).mpr ⟨q₁, hq₁H, hF₁⟩
      rwa [val_opairName hH.one_mem, val_check hH.one_mem, val_check hH.one_mem] at h
    have hm₂ : ZFSet.pair x y₂ ∈ val H τ := by
      have h := (truth_mem hH (opairName_mem poset.one_mem (check_mem poset.one_mem hxM)
          (check_mem poset.one_mem (hTrans hb hy₂))) hτM
        (isName_opairName poset.one_mem_P (isName_check poset.one_mem_P x)
          (isName_check poset.one_mem_P y₂)) hτName).mpr ⟨q₂, hq₂H, hF₂⟩
      rwa [val_opairName hH.one_mem, val_check hH.one_mem, val_check hH.one_mem] at h
    exact (isFunction_of_isFunc hRealH).2 x y₁ y₂ hm₁ hm₂
  have hgFunc : ZFSet.IsFunc Ax (ran g) g := by
    refine ⟨fun p hp => ?_, fun y hy => ?_⟩
    · obtain ⟨y, hy, q, _, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.sep_subset hp)
      exact ZFSet.pair_mem_prod.mpr ⟨hy, mem_ran.mpr ⟨y, hp⟩⟩
    · obtain ⟨_, q', hq'P, hq'p, hq'F⟩ := ZFSet.mem_sep.mp hy
      let S : Set Ordinal.{u} :=
        { α | ∃ ξ ∈ γ, α = ξ.rank ∧ ∃ q ∈ poset.P, ZFSet.pair ξ q ∈ e ∧ poset.Le q p₀ ∧
          ForcesMem poset q (opairName poset.one (check poset.one x) (check poset.one y)) τ }
      obtain ⟨ξ', hξ'γ, hξ'q⟩ := heSurj q' hq'P
      obtain ⟨ξ₀, hξ₀γ, hξ₀r, q₀, hq₀P, hξ₀q₀, hq₀p, hq₀F⟩ :=
        WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S
          ⟨ξ'.rank, ξ', hξ'γ, rfl, q', hq'P, hξ'q, hq'p, hq'F⟩
      have hmin : ∀ η ∈ ξ₀, ∀ q₁ ∈ poset.P, ZFSet.pair η q₁ ∈ e → poset.Le q₁ p₀ →
          ¬ ForcesMem poset q₁ (opairName poset.one (check poset.one x) (check poset.one y)) τ :=
        fun η hη q₁ hq₁P hηq₁ hq₁p hq₁F =>
          WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) S
            ⟨η, hγOrd.isTransitive.mem_trans hη hξ₀γ, rfl, q₁, hq₁P, hηq₁, hq₁p, hq₁F⟩
            (hξ₀r ▸ ZFSet.rank_lt_of_mem hη)
      refine ⟨q₀, (hgmem y q₀).mpr ⟨hy, hq₀P, ξ₀, hξ₀γ, hξ₀q₀, hq₀p, hq₀F, hmin⟩, fun q₁ hq₁ => ?_⟩
      obtain ⟨_, hq₁P, ξ₁, hξ₁γ, hξ₁q₁, hq₁p, hq₁F, hmin₁⟩ := (hgmem y q₁).mp hq₁
      have hξeq : ξ₁ = ξ₀ := by
        rcases ZFSet.IsOrdinal.mem_trichotomous (hγOrd.mem hξ₁γ) (hγOrd.mem hξ₀γ) with
          hlt | heq | hgt
        · exact (hmin ξ₁ hlt q₁ hq₁P hξ₁q₁ hq₁p hq₁F).elim
        · exact heq
        · exact (hmin₁ ξ₀ hgt q₀ hq₀P hξ₀q₀ hq₀p hq₀F).elim
      exact (isFunction_of_isFunc heFunc).2 ξ₀ q₁ q₀ (hξeq ▸ hξ₁q₁) hξ₀q₀
  have hgInj : IsInjection Ax (ran g) g := ⟨hgFunc, fun y₁ hy₁ y₂ hy₂ q _ h₁ h₂ => by
    obtain ⟨_, hqP, _, _, _, hqp₁, hF₁, _⟩ := (hgmem y₁ q).mp h₁
    obtain ⟨_, _, _, _, _, hqp₂, hF₂, _⟩ := (hgmem y₂ q).mp h₂
    exact hCompatEq y₁ (ZFSet.mem_sep.mp hy₁).1 y₂ (ZFSet.mem_sep.mp hy₂).1 q q
      hqp₁ hqp₂ hF₁ hF₂ (ForcingPoset.Compat.refl hqP)⟩
  have hAnti : poset.IsAntichain (ran g) :=
    ⟨fun q hq => let ⟨y, hyq⟩ := mem_ran.mp hq; ((hgmem y q).mp hyq).2.1,
     fun q₁ hq₁ q₂ hq₂ hne hcomp => by
       obtain ⟨y₁, hy₁q⟩ := mem_ran.mp hq₁; obtain ⟨y₂, hy₂q⟩ := mem_ran.mp hq₂
       obtain ⟨hy₁A, _, _, _, _, hqp₁, hF₁, _⟩ := (hgmem y₁ q₁).mp hy₁q
       obtain ⟨hy₂A, _, _, _, _, hqp₂, hF₂, _⟩ := (hgmem y₂ q₂).mp hy₂q
       have hyeq := hCompatEq y₁ (ZFSet.mem_sep.mp hy₁A).1 y₂ (ZFSet.mem_sep.mp hy₂A).1
         q₁ q₂ hqp₁ hqp₂ hF₁ hF₂ hcomp
       subst hyeq; exact hne ((isFunction_of_isFunc hgFunc).2 y₁ q₁ q₂ hy₁q hy₂q)⟩
  obtain ⟨δ, hδκ, hRanδ⟩ := hKcc (ran g) (ran_mem hgM) hAnti
  exact ⟨δ, hδκ, hasInjectionIn_trans hAxM (ran_mem hgM) (hTrans hκM hδκ) ⟨g, hgM, hgInj⟩ hRanδ⟩

/-- **`κ`-cc Approximation Lemma**: every function `f : a → b` in `M[G]` (for `a, b ∈ M`) is
covered by a function `F ∈ M` assigning to each `x ∈ a` a subset `apply F x ⊆ b` of size `< κ` in
`M` containing `apply f x`. -/
theorem hasKappaCC_approx (M : CTM.{u}) (poset : ForcingPoset M.carrier)
    {κ : ZFSet.{u}} (hκM : κ ∈ M.carrier) (hKcc : HasKappaCC M.carrier poset κ)
    {G : Set ZFSet.{u}} (hG : IsGeneric poset G)
    {a b f : ZFSet.{u}} (ha : a ∈ M.carrier) (hb : b ∈ M.carrier)
    (hfMG : f ∈ genericExtension M.carrier poset.P G) (hfFunc : ZFSet.IsFunc a b f) :
    ∃ F ∈ M.carrier, IsFunction F ∧ dom F = a ∧
      (∀ x ∈ a, apply F x ⊆ b ∧ ∃ δ ∈ κ, HasInjectionIn M.carrier (apply F x) δ) ∧
      (∀ x ∈ a, apply f x ∈ apply F x) := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have hNe := TransitiveModel.nonempty (M := M.carrier)
  obtain ⟨τ, hτM, hτName, rfl⟩ := hfMG
  let ρFunc : ℕ → ZFSet.{u} :=
    envCons (check poset.one a) (envCons (check poset.one b) (envCons τ (fun _ => ∅)))
  have hρM : ∀ i, ρFunc i ∈ M.carrier := fun
    | 0 => check_mem poset.one_mem ha | 1 => check_mem poset.one_mem hb
    | 2 => hτM | _ + 3 => TransitiveModel.empty_mem M.carrier
  have hρN : ∀ i, IsName poset.P (ρFunc i) := fun
    | 0 => isName_check poset.one_mem_P a | 1 => isName_check poset.one_mem_P b
    | 2 => hτName | _ + 3 => isName_empty poset.P
  have hRealG : Realize (genericExtension M.carrier poset.P G)
      (ZFFormula.isFunc 0 1 2) (val G ∘ ρFunc) := by
    rw [ZFFormula.realize_isFunc (isTransitiveClass_genericExtension hTrans poset.P G)
      ⟨_, hρM 0, hρN 0, rfl⟩ ⟨_, hρM 1, hρN 1, rfl⟩ ⟨_, hρM 2, hρN 2, rfl⟩]
    simp only [Function.comp_apply, ρFunc, envCons_zero, envCons_succ, val_check hG.one_mem]
    exact hfFunc
  obtain ⟨p₀, hp₀G, hp₀F⟩ := (truth_lemma hG (ZFFormula.isFunc 0 1 2) hρM hρN).mp hRealG
  have hp₀P : p₀ ∈ poset.P := hG.subset hp₀G
  have hp₀M : p₀ ∈ M.carrier := hTrans poset.P_mem hp₀P
  let R : ZFSet.{u} → ZFSet.{u} → Prop := fun x y =>
    ∃ q ∈ poset.P, poset.Le q p₀ ∧
      ForcesMem poset q (opairName poset.one (check poset.one x) (check poset.one y)) τ
  have hRDef : Definable2 M.carrier R :=
    (DefinablePred.bex_const hTrans poset.P_mem
      (((poset.delta0_le 1 0).spec hp₀M).toDefinable.and
        (definable3_forcesPairMem poset hτM))).of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ]; exact Iff.rfl
  let Approx : ZFSet.{u} → ZFSet.{u} := fun x => ZFSet.sep (R x) b
  have hApproxMem : ∀ x ∈ a, Approx x ∈ M.carrier := fun x hx =>
    TransitiveModel.sep_mem_of_definable
      ((hRDef.spec (hTrans ha hx)).of_iff fun _ _ => by simp only [envCons_zero, envCons_succ]) hb
  have hApproxDef : Definable2 M.carrier (fun x S => S = Approx x) := by
    have h1 : DefinablePred M.carrier (fun ρ =>
        (∀ y ∈ ρ 1, y ∈ b ∧ R (ρ 0) y) ∧ (∀ y ∈ b, R (ρ 0) y → y ∈ ρ 1)) :=
      (DefinablePred.ball hTrans 1
        ((Delta0Pred.mem_const hb 0).toDefinable.and
          (hRDef.reindex (fun | 0 => 1 | 1 => 0 | n => n)))).and
        (DefinablePred.ball_const hTrans hb
          ((hRDef.reindex (fun | 0 => 1 | 1 => 0 | n => n)).imp
            (Delta0Pred.mem hNe 0 2).toDefinable))
    refine h1.of_iff fun ρ _ =>
      ⟨fun ⟨hf, hb'⟩ => by ext y; rw [ZFSet.mem_sep]; exact ⟨hf y, fun ⟨hyb, hR⟩ => hb' y hyb hR⟩,
       fun heq => by rw [heq]; exact ⟨fun y hy => ZFSet.mem_sep.mp hy,
         fun y hyb hR => ZFSet.mem_sep.mpr ⟨hyb, hR⟩⟩⟩
  obtain ⟨F, hFM, hFFn, hFdom, hFapp⟩ := mkFuncIn_mem ha hApproxMem hApproxDef
  refine ⟨F, hFM, hFFn, hFdom, fun x hx => ?_, fun x hx => ?_⟩
  · rw [hFapp x hx]
    exact ⟨ZFSet.sep_subset,
      hasKappaCC_approx_small M poset hκM hKcc ha hb hτM hτName hp₀P hx hp₀F⟩
  · rw [hFapp x hx]
    have hyb : apply (val G τ) x ∈ b := apply_mem_codomain hfFunc hx
    have hpair : ZFSet.pair x (apply (val G τ) x) ∈ val G τ :=
      pair_apply_mem (isFunction_of_isFunc hfFunc) ((dom_eq_of_isFunc hfFunc).symm ▸ hx)
    have hval : val G (opairName poset.one (check poset.one x)
        (check poset.one (apply (val G τ) x))) ∈ val G τ := by
      rwa [val_opairName hG.one_mem, val_check hG.one_mem, val_check hG.one_mem]
    obtain ⟨q₁, hq₁G, hq₁F⟩ := (truth_mem hG
      (opairName_mem poset.one_mem (check_mem poset.one_mem (hTrans ha hx))
        (check_mem poset.one_mem (hTrans hb hyb))) hτM
      (isName_opairName poset.one_mem_P (isName_check poset.one_mem_P x)
        (isName_check poset.one_mem_P (apply (val G τ) x))) hτName).mp hval
    obtain ⟨q, hqG, hqp₀, hqq₁⟩ := hG.directed hp₀G hq₁G
    exact ZFSet.mem_sep.mpr ⟨hyb, q, hG.subset hqG, hqp₀, ForcesMem.mono hq₁F hqq₁⟩

/-- **`κ`-cc Preserves All Cardinals `≥ κ`**: if `κ` is regular uncountable in `M` and `poset` has
the `κ`-cc in `M`, then every cardinal `θ ≥ κ` of `M` remains a cardinal in `M[G]`. -/
theorem hasKappaCC_preserves_cardinals_ge (M : CTM.{u}) (poset : ForcingPoset M.carrier)
    {κ θ : ZFSet.{u}} (hκM : κ ∈ M.carrier) (hκReg : IsRegularCardinalIn M.carrier κ)
    (hWκ : ZFSet.omega.{u} ∈ κ) (hKcc : HasKappaCC M.carrier poset κ)
    {G : Set ZFSet.{u}} (hG : IsGeneric poset G)
    (hθM : θ ∈ M.carrier) (hθCard : IsCardinalIn M.carrier θ) (hκθ : κ ⊆ θ) :
    IsCardinalIn (M.extend poset hG).carrier θ := by
  have : TransitiveModel M.carrier := M.model
  let MG := (M.extend poset hG).carrier
  have : TransitiveModel MG := (M.extend poset hG).model
  have hSub := subset_genericExtension poset hG.one_mem
  refine ⟨hθCard.1, fun α hα hinj => ?_⟩
  have hαM : α ∈ M.carrier := TransitiveModel.trans hθM hα
  have hαOrd : α.IsOrdinal := hθCard.1.mem hα
  have hαMG : α ∈ MG := hSub hαM
  have hθMG : θ ∈ MG := hSub hθM
  have hθNe : θ.Nonempty := ⟨∅, hκθ (hκReg.1.1.isTransitive.mem_trans (zfNat_mem_omega 0) hWκ)⟩
  rcases ZFSet.eq_empty_or_nonempty α with rfl | hαNe
  · obtain ⟨f, _, hfInj⟩ := hinj
    obtain ⟨x, hxθ⟩ := hθNe
    exact ZFSet.notMem_empty _ (apply_mem_codomain hfInj.1 hxθ)
  · obtain ⟨g, hgMG, hgFunc, hgSurj⟩ := hasSurjectionIn_of_hasInjectionIn hθMG hαMG hα hinj
    obtain ⟨F, hFM, hFFn, hFdom, hFsmall, hFcov⟩ :=
      hasKappaCC_approx M poset hκM hKcc hG hαM hθM hgMG hgFunc
    have hθSub : θ ⊆ ZFSet.sUnion (ran F) := fun β hβ => by
      obtain ⟨ξ, hξα, hξβ⟩ := hgSurj β hβ
      have hβeq : β = apply g ξ := (apply_eq_of_mem (isFunction_of_isFunc hgFunc) hξβ).symm
      exact ZFSet.mem_sUnion.mpr ⟨apply F ξ,
        mem_ran.mpr ⟨ξ, pair_apply_mem hFFn (hFdom ▸ hξα)⟩, hβeq ▸ hFcov ξ hξα⟩
    have hRanM := ran_mem hFM
    have hUM := TransitiveModel.sUnion_mem hRanM
    have hRanInj : HasInjectionIn M.carrier (ran F) α := by
      have hSurj : HasSurjectionIn M.carrier α (ran F) :=
        ⟨F, hFM, ⟨fun pr hpr => let ⟨x, y, hEq⟩ := hFFn.1 pr hpr
            ZFSet.pair_mem_prod.mpr ⟨hFdom ▸ mem_dom.mpr ⟨y, hEq ▸ hpr⟩,
              mem_ran.mpr ⟨x, hEq ▸ hpr⟩⟩ |> (hEq.symm ▸ ·),
          fun x hx => ⟨apply F x, pair_apply_mem hFFn (hFdom ▸ hx),
            fun y hy => (apply_eq_of_mem hFFn hy).symm⟩⟩,
         fun s hs => let ⟨x, hxs⟩ := mem_ran.mp hs; ⟨x, hFdom ▸ mem_dom.mpr ⟨s, hxs⟩, hxs⟩⟩
      exact hasInjectionIn_of_hasSurjectionIn hRanM hαM hSurj
    rcases ZFSet.IsOrdinal.mem_trichotomous hκReg.1.1 hθCard.1 with hκlt | hκeq | hθlt
    · -- Case `κ ∈ θ`: take `μ := cardIn M (α ∪ κ) ∈ θ` (infinite cardinal `< θ`)!
      have hWSub : ZFSet.omega.{u} ⊆ κ := hκReg.1.1.isTransitive _ hWκ
      let β₀ := α ∪ κ
      have hβ₀M : β₀ ∈ M.carrier := TransitiveModel.union_mem hαM hκM
      have hβ₀lt : β₀ ∈ θ := by
        rcases ZFSet.IsOrdinal.mem_trichotomous hαOrd hκReg.1.1 with hlt | hEq | hgt
        · have hE : β₀ = κ := by
            ext z; rw [ZFSet.mem_union]
            exact ⟨fun h => h.elim (fun hz => hκReg.1.1.isTransitive.mem_trans hz hlt) id, Or.inr⟩
          rw [hE]; exact hκlt
        · have hE : β₀ = α := by subst hEq; ext z; simp [β₀]
          rw [hE]; exact hα
        · have hE : β₀ = α := by
            ext z; rw [ZFSet.mem_union]
            exact ⟨fun h => h.elim id (fun hz => hαOrd.isTransitive.mem_trans hz hgt), Or.inl⟩
          rw [hE]; exact hα
      let μ := cardIn M.carrier β₀
      have hμM : μ ∈ M.carrier := cardIn_mem hβ₀M
      have hμCard : IsCardinalIn M.carrier μ := isCardinalIn_cardIn hβ₀M
      have hβ₀Ord : β₀.IsOrdinal := hθCard.1.mem hβ₀lt
      have hμLe : μ ⊆ β₀ := cardIn_le_of_hasInjectionIn hβ₀M hβ₀M hβ₀Ord (hasInjectionIn_refl hβ₀M)
      have hμθ : μ ∈ θ := by
        rcases ZFSet.IsOrdinal.mem_trichotomous hμCard.1 hβ₀Ord with hlt | hEq | hgt
        · exact hθCard.1.isTransitive.mem_trans hlt hβ₀lt
        · exact hEq.symm ▸ hβ₀lt
        · exact (ZFSet.mem_irrefl β₀ (hμLe hgt)).elim
      have hβ₀Injμ : HasInjectionIn M.carrier β₀ μ := hasInjectionIn_cardIn hβ₀M
      have hκInjμ : HasInjectionIn M.carrier κ μ :=
        hasInjectionIn_trans hκM hβ₀M hμM
          (hasInjectionIn_of_subset hκM (fun z hz => ZFSet.mem_union.mpr (Or.inr hz))) hβ₀Injμ
      have hWμ : ZFSet.omega.{u} ⊆ μ := by
        rcases ZFSet.IsOrdinal.mem_trichotomous isOrdinal_omega hμCard.1 with hlt | hEq | hgt
        · exact hμCard.1.isTransitive _ hlt
        · exact hEq ▸ fun _ h => h
        · exact (hκReg.1.2 μ (hκReg.1.1.isTransitive.mem_trans hgt hWκ) hκInjμ).elim
      have hαInjμ : HasInjectionIn M.carrier α μ :=
        hasInjectionIn_trans hαM hβ₀M hμM
          (hasInjectionIn_of_subset hαM (fun z hz => ZFSet.mem_union.mpr (Or.inl hz))) hβ₀Injμ
      have hUInjμ : HasInjectionIn M.carrier (ZFSet.sUnion (ran F)) μ :=
        hasInjectionIn_sUnion_of_indexed_card hμM hμCard hWμ hαM hαInjμ hFM hFFn hFdom
          (fun x hx => let ⟨δ, hδκ, hFxδ⟩ := (hFsmall x hx).2
            hasInjectionIn_trans (apply_mem hFM (TransitiveModel.trans hαM hx))
              (TransitiveModel.trans hκM hδκ) hμM hFxδ
              (hasInjectionIn_trans (TransitiveModel.trans hκM hδκ) hκM hμM
                (hasInjectionIn_of_subset (TransitiveModel.trans hκM hδκ)
                  (hκReg.1.1.isTransitive _ hδκ)) hκInjμ))
      exact hθCard.2 μ hμθ (hasInjectionIn_trans hθM hUM hμM
        (hasInjectionIn_of_subset hθM hθSub) hUInjμ)
    · -- Case `κ = θ`: `ran F` has size `≤ α < κ` and every member has size `< κ`, so by
      -- regularity of `κ`, `⋃₀ (ran F)` has size `< κ`, contradicting `κ ⊆ ⋃₀ (ran F)`!
      subst hκeq
      obtain ⟨δ, hδκ, hUδ⟩ := hasInjectionIn_sUnion_lt_of_regular hκM hκReg hWκ hRanM
        ⟨α, hα, hRanInj⟩ (fun s hs => by
          obtain ⟨x, hxs⟩ := mem_ran.mp hs
          have hxα : x ∈ α := hFdom ▸ mem_dom.mpr ⟨s, hxs⟩
          have hsEq : s = apply F x := (apply_eq_of_mem hFFn hxs).symm
          exact hsEq ▸ (hFsmall x hxα).2)
      exact hθCard.2 δ hδκ (hasInjectionIn_trans hκM hUM (TransitiveModel.trans hκM hδκ)
        (hasInjectionIn_of_subset hκM hθSub) hUδ)
    · exact (ZFSet.mem_irrefl θ (hκθ hθlt)).elim

end TopologyByExample.Forcing
