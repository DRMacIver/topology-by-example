/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.AlephOne
public import TopologyByExample.Forcing.Cardinals.CountableUnions
public import TopologyByExample.Forcing.Cardinals.LimitPlusFinite
public import TopologyByExample.Forcing.Extension.Model
public import TopologyByExample.Forcing.Forces.Semantic

/-!
# The countable chain condition

Forcing posets with the countable chain condition. A function of the extension with values in the
ground model is covered by a function of the ground model with countable values. Hence such a poset
preserves all cardinals, in particular `ω₁` and `ω₂`.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

/-- A forcing poset `poset` in `M` has the **countable chain condition (ccc)** if every
antichain `A ∈ M` of `poset` is countable in `M`. -/
def HasCCC (M : Set ZFSet.{u}) [TransitiveModel M] (poset : ForcingPoset M) : Prop :=
  ∀ A ∈ M, poset.IsAntichain A → IsCountableIn M A

private theorem ccc_approx_countable (M : CTM.{u}) (poset : ForcingPoset M.carrier)
    (hccc : HasCCC M.carrier poset)
    {a b τ p₀ x : ZFSet.{u}} (ha : a ∈ M.carrier) (hb : b ∈ M.carrier)
    (hτM : τ ∈ M.carrier) (hτName : IsName poset.P τ)
    (hp₀P : p₀ ∈ poset.P) (hx : x ∈ a)
    (hp₀F : Forces poset (ZFFormula.isFunc 0 1 2) p₀
      (envCons (check poset.one a) (envCons (check poset.one b) (envCons τ (fun _ => ∅))))) :
    IsCountableIn M.carrier (ZFSet.sep (fun y => ∃ q ∈ poset.P, poset.Le q p₀ ∧
      ForcesMem poset q (opairName poset.one (check poset.one x) (check poset.one y)) τ) b) := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have hNe := TransitiveModel.nonempty (M := M.carrier)
  have hxM : x ∈ M.carrier := hTrans ha hx
  have hp₀M : p₀ ∈ M.carrier := hTrans poset.P_mem hp₀P
  have hFPM := definable3_forcesPairMem poset hτM
  let Ax := ZFSet.sep (fun y => ∃ q ∈ poset.P, poset.Le q p₀ ∧
    ForcesMem poset q (opairName poset.one (check poset.one x) (check poset.one y)) τ) b
  have hFMx : Definable2 M.carrier (fun q y =>
      ForcesMem poset q (opairName poset.one (check poset.one x) (check poset.one y)) τ) :=
    ((hFPM.reindex (fun | 0 => 1 | 1 => 0 | 2 => 2 | n => n)).spec hxM).of_iff fun _ _ => by
      simp only [Function.comp_apply, envCons_zero, envCons_succ]
  have hAxM : Ax ∈ M.carrier := by
    have hP : Definable1 M.carrier (fun y => ∃ q ∈ poset.P, poset.Le q p₀ ∧
        ForcesMem poset q (opairName poset.one (check poset.one x) (check poset.one y)) τ) :=
      (DefinablePred.bex_const hTrans poset.P_mem
        (((poset.delta0_le 1 0).spec hp₀M).toDefinable.and hFMx)).of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ]
    exact TransitiveModel.sep_mem_of_definable hP hb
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
    intro y q
    simp only [g, ZFSet.mem_sep, ZFSet.pair_mem_prod]
    exact ⟨fun ⟨⟨hy, hq⟩, y', _, q', _, hp, hr⟩ => by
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
    have hp₀H : p₀ ∈ H := hH.upward hrH hp₀P (hrq₁.trans hq₁p)
    have hq₁H : q₁ ∈ H := hH.upward hrH hq₁p.mem_left hrq₁
    have hq₂H : q₂ ∈ H := hH.upward hrH hq₂p.mem_left hrq₂
    have hRealH := (truth_lemma hH (ZFFormula.isFunc 0 1 2) hρM hρN).mpr ⟨p₀, hp₀H, hp₀F⟩
    have hTransMH := isTransitiveClass_genericExtension hTrans poset.P H
    rw [ZFFormula.realize_isFunc hTransMH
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
    · obtain ⟨hyb, q', hq'P, hq'p, hq'F⟩ := ZFSet.mem_sep.mp hy
      let S : Set Ordinal.{u} :=
        { α | ∃ ξ ∈ γ, α = ξ.rank ∧ ∃ q ∈ poset.P, ZFSet.pair ξ q ∈ e ∧ poset.Le q p₀ ∧
          ForcesMem poset q (opairName poset.one (check poset.one x) (check poset.one y)) τ }
      have hSne : S.Nonempty := by
        obtain ⟨ξ, hξγ, hξq⟩ := heSurj q' hq'P
        exact ⟨ξ.rank, ξ, hξγ, rfl, q', hq'P, hξq, hq'p, hq'F⟩
      obtain ⟨ξ₀, hξ₀γ, hξ₀r, q₀, hq₀P, hξ₀q₀, hq₀p, hq₀F⟩ :=
        WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S hSne
      have hmin : ∀ η ∈ ξ₀, ∀ q₁ ∈ poset.P, ZFSet.pair η q₁ ∈ e → poset.Le q₁ p₀ →
          ¬ ForcesMem poset q₁ (opairName poset.one (check poset.one x) (check poset.one y)) τ := by
        intro η hη q₁ hq₁P hηq₁ hq₁p hq₁F
        exact WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) S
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
  have hgInj : IsInjection Ax (ran g) g := by
    refine ⟨hgFunc, fun y₁ hy₁ y₂ hy₂ q _ h₁ h₂ => ?_⟩
    obtain ⟨_, hqP, _, _, _, hqp₁, hF₁, _⟩ := (hgmem y₁ q).mp h₁
    obtain ⟨_, _, _, _, _, hqp₂, hF₂, _⟩ := (hgmem y₂ q).mp h₂
    exact hCompatEq y₁ (ZFSet.mem_sep.mp hy₁).1 y₂ (ZFSet.mem_sep.mp hy₂).1 q q
      hqp₁ hqp₂ hF₁ hF₂ (ForcingPoset.Compat.refl hqP)
  have hAnti : poset.IsAntichain (ran g) := by
    refine ⟨fun q hq => ?_, fun q₁ hq₁ q₂ hq₂ hne hcomp => ?_⟩
    · obtain ⟨y, hyq⟩ := mem_ran.mp hq
      exact (hgmem y q).mp hyq |>.2.1
    · obtain ⟨y₁, hy₁q⟩ := mem_ran.mp hq₁
      obtain ⟨y₂, hy₂q⟩ := mem_ran.mp hq₂
      obtain ⟨hy₁A, _, _, _, _, hqp₁, hF₁, _⟩ := (hgmem y₁ q₁).mp hy₁q
      obtain ⟨hy₂A, _, _, _, _, hqp₂, hF₂, _⟩ := (hgmem y₂ q₂).mp hy₂q
      have hyeq := hCompatEq y₁ (ZFSet.mem_sep.mp hy₁A).1 y₂ (ZFSet.mem_sep.mp hy₂A).1
        q₁ q₂ hqp₁ hqp₂ hF₁ hF₂ hcomp
      subst hyeq
      exact hne ((isFunction_of_isFunc hgFunc).2 y₁ q₁ q₂ hy₁q hy₂q)
  exact isCountableIn_of_hasInjectionIn hAxM (ran_mem hgM) ⟨g, hgM, hgInj⟩
    (hccc (ran g) (ran_mem hgM) hAnti)

/-- **CCC Countable Approximation Lemma:** if `poset` has the ccc in `M : CTM`, `G` is
`M`-generic, `a, b ∈ M`, and `f ∈ M[G]` is a function `a → b`, then there exists `F ∈ M`
with `dom F = a` assigning to each `x ∈ a` a set `apply F x ⊆ b` countable in `M` with
`apply f x ∈ apply F x`. -/
theorem ccc_countable_approx (M : CTM.{u}) (poset : ForcingPoset M.carrier)
    (hccc : HasCCC M.carrier poset) {G : Set ZFSet.{u}} (hG : IsGeneric poset G)
    {a b f : ZFSet.{u}} (ha : a ∈ M.carrier) (hb : b ∈ M.carrier)
    (hfMG : f ∈ genericExtension M.carrier poset.P G) (hfFunc : ZFSet.IsFunc a b f) :
    ∃ F ∈ M.carrier, IsFunction F ∧ dom F = a ∧
      (∀ x ∈ a, apply F x ⊆ b ∧ IsCountableIn M.carrier (apply F x)) ∧
      (∀ x ∈ a, apply f x ∈ apply F x) := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have hNe := TransitiveModel.nonempty (M := M.carrier)
  obtain ⟨τ, hτM, hτName, rfl⟩ := hfMG
  let ρFunc : ℕ → ZFSet.{u} :=
    envCons (check poset.one a) (envCons (check poset.one b) (envCons τ (fun _ => ∅)))
  have hρM : ∀ i, ρFunc i ∈ M.carrier := fun
    | 0 => check_mem poset.one_mem ha
    | 1 => check_mem poset.one_mem hb
    | 2 => hτM
    | _ + 3 => TransitiveModel.empty_mem M.carrier
  have hρN : ∀ i, IsName poset.P (ρFunc i) := fun
    | 0 => isName_check poset.one_mem_P a
    | 1 => isName_check poset.one_mem_P b
    | 2 => hτName
    | _ + 3 => isName_empty poset.P
  have hRealG : Realize (genericExtension M.carrier poset.P G)
      (ZFFormula.isFunc 0 1 2) (val G ∘ ρFunc) := by
    have hTransMG := isTransitiveClass_genericExtension hTrans poset.P G
    rw [ZFFormula.realize_isFunc hTransMG
      ⟨_, hρM 0, hρN 0, rfl⟩ ⟨_, hρM 1, hρN 1, rfl⟩ ⟨_, hρM 2, hρN 2, rfl⟩]
    simp only [Function.comp_apply, ρFunc, envCons_zero, envCons_succ, val_check hG.one_mem]
    exact hfFunc
  obtain ⟨p₀, hp₀G, hp₀F⟩ := (truth_lemma hG (ZFFormula.isFunc 0 1 2) hρM hρN).mp hRealG
  have hp₀P : p₀ ∈ poset.P := hG.subset hp₀G
  have hp₀M : p₀ ∈ M.carrier := hTrans poset.P_mem hp₀P
  let R : ZFSet.{u} → ZFSet.{u} → Prop := fun x y =>
    ∃ q ∈ poset.P, poset.Le q p₀ ∧
      ForcesMem poset q (opairName poset.one (check poset.one x) (check poset.one y)) τ
  have hFPM := definable3_forcesPairMem poset hτM
  have hRDef : Definable2 M.carrier R :=
    (DefinablePred.bex_const hTrans poset.P_mem
      (((poset.delta0_le 1 0).spec hp₀M).toDefinable.and hFPM)).of_iff fun _ _ => by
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
    refine h1.of_iff fun ρ _ => ?_
    constructor
    · rintro ⟨hf, hb'⟩; ext y; rw [ZFSet.mem_sep]
      exact ⟨hf y, fun ⟨hyb, hR⟩ => hb' y hyb hR⟩
    · intro heq; rw [heq]
      exact ⟨fun y hy => ZFSet.mem_sep.mp hy, fun y hyb hR => ZFSet.mem_sep.mpr ⟨hyb, hR⟩⟩
  obtain ⟨F, hFM, hFFn, hFdom, hFapp⟩ := mkFuncIn_mem ha hApproxMem hApproxDef
  refine ⟨F, hFM, hFFn, hFdom, fun x hx => ?_, fun x hx => ?_⟩
  · rw [hFapp x hx]
    exact ⟨ZFSet.sep_subset, ccc_approx_countable M poset hccc ha hb hτM hτName hp₀P hx hp₀F⟩
  · rw [hFapp x hx]
    have hyb : apply (val G τ) x ∈ b := apply_mem_codomain hfFunc hx
    have hpair : ZFSet.pair x (apply (val G τ) x) ∈ val G τ :=
      pair_apply_mem (isFunction_of_isFunc hfFunc) ((dom_eq_of_isFunc hfFunc).symm ▸ hx)
    have hval : val G (opairName poset.one (check poset.one x)
        (check poset.one (apply (val G τ) x))) ∈ val G τ := by
      rwa [val_opairName hG.one_mem, val_check hG.one_mem, val_check hG.one_mem]
    have hxM := hTrans ha hx
    have hyM := hTrans hb hyb
    obtain ⟨q₁, hq₁G, hq₁F⟩ := (truth_mem hG
      (opairName_mem poset.one_mem (check_mem poset.one_mem hxM) (check_mem poset.one_mem hyM)) hτM
      (isName_opairName poset.one_mem_P (isName_check poset.one_mem_P x)
        (isName_check poset.one_mem_P (apply (val G τ) x))) hτName).mp hval
    obtain ⟨q, hqG, hqp₀, hqq₁⟩ := hG.directed hp₀G hq₁G
    exact ZFSet.mem_sep.mpr ⟨hyb, q, hG.subset hqG, hqp₀, ForcesMem.mono hq₁F hqq₁⟩

/-- Finite pigeonhole principle: for `k : ℕ`, there is no injection `zfNat (k + 1) ↪ zfNat k`. -/
private theorem not_isInjection_zfNat_succ (k : ℕ) (f : ZFSet.{u}) :
    ¬ IsInjection (zfNat.{u} (k + 1)) (zfNat.{u} k) f := by
  intro hInj
  -- Map `Fin (k + 1) → Fin k` using `apply f (zfNat i)`!
  have hmap : ∀ i : Fin (k + 1), ∃ j : Fin k, apply f (zfNat.{u} i.val) = zfNat.{u} j.val := by
    intro i
    have hi : zfNat.{u} i.val ∈ zfNat.{u} (k + 1) := zfNat_mem_iff.mpr i.isLt
    have hmem : apply f (zfNat.{u} i.val) ∈ zfNat.{u} k := apply_mem_codomain hInj.1 hi
    have hw : apply f (zfNat.{u} i.val) ∈ ZFSet.omega :=
      isOrdinal_omega.isTransitive.mem_trans hmem (zfNat_mem_omega k)
    obtain ⟨m, hm⟩ := mem_omega_iff.mp hw
    have hmk : m < k := zfNat_mem_iff.mp (hm ▸ hmem)
    exact ⟨⟨m, hmk⟩, hm⟩
  let φ : Fin (k + 1) → Fin k := fun i => Classical.choose (hmap i)
  have hφ : Function.Injective φ := by
    intro i₁ i₂ heq
    have h1 := Classical.choose_spec (hmap i₁)
    have h2 := Classical.choose_spec (hmap i₂)
    have happ : apply f (zfNat.{u} i₁.val) = apply f (zfNat.{u} i₂.val) := by
      rw [h1, h2]
      change zfNat.{u} (φ i₁).val = zfNat.{u} (φ i₂).val
      rw [heq]
    have hz := hInj.apply_inj (zfNat_mem_iff.mpr i₁.isLt) (zfNat_mem_iff.mpr i₂.isLt) happ
    exact Fin.ext (zfNat_injective hz)
  have hcard := Fintype.card_le_of_injective φ hφ
  simp only [Fintype.card_fin] at hcard
  omega

/-- **CCC Preserves All Cardinals:** if `poset` has the ccc in `M : CTM` and `G` is `M`-generic,
then every cardinal `κ ∈ M` remains a cardinal in `M[G]`. -/
theorem ccc_preserves_cardinals (M : CTM.{u}) (poset : ForcingPoset M.carrier)
    (hccc : HasCCC M.carrier poset) {G : Set ZFSet.{u}} (hG : IsGeneric poset G)
    {κ : ZFSet.{u}} (hκM : κ ∈ M.carrier) (hκ : IsCardinalIn M.carrier κ) :
    IsCardinalIn (M.extend poset hG).carrier κ := by
  have : TransitiveModel M.carrier := M.model
  have : TransitiveModel (M.extend poset hG).carrier := (M.extend poset hG).model
  refine ⟨hκ.1, fun α hα hinj => ?_⟩
  have hαM : α ∈ M.carrier := TransitiveModel.trans hκM hα
  have hαOrd : α.IsOrdinal := hκ.1.mem hα
  by_cases hαw : α ∈ ZFSet.omega
  · -- Finite case: `α = zfNat k` for some `k`, and `zfNat (k + 1) ⊆ κ` injects into `zfNat k`!
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hαw
    have hsub : zfNat.{u} (k + 1) ⊆ κ := by
      intro z hz
      rcases ZFSet.mem_insert_iff.mp hz with rfl | hzk
      · exact hα
      · exact hκ.1.isTransitive.mem_trans hzk hα
    have hk1MG : zfNat.{u} (k + 1) ∈ (M.extend poset hG).carrier :=
      subset_genericExtension poset hG.one_mem
        (TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega (k + 1)))
    have hκMG : κ ∈ (M.extend poset hG).carrier := subset_genericExtension poset hG.one_mem hκM
    have hkMG : zfNat.{u} k ∈ (M.extend poset hG).carrier :=
      subset_genericExtension poset hG.one_mem hαM
    obtain ⟨f, _, hfinj⟩ :=
      hasInjectionIn_trans hk1MG hκMG hkMG (hasInjectionIn_of_subset hk1MG hsub) hinj
    exact not_isInjection_zfNat_succ k f hfinj
  · -- Infinite case: `ω ⊆ α`, get surjection `g : α ↠ κ` in `M[G]`, apply `ccc_countable_approx`!
    have hWsub : ZFSet.omega ⊆ α := by
      rcases ZFSet.IsOrdinal.mem_trichotomous isOrdinal_omega hαOrd with hlt | rfl | hgt
      · exact hαOrd.isTransitive _ hlt
      · exact fun _ h => h
      · exact (hαw hgt).elim
    have hκMG : κ ∈ (M.extend poset hG).carrier := subset_genericExtension poset hG.one_mem hκM
    have hαMG : α ∈ (M.extend poset hG).carrier := subset_genericExtension poset hG.one_mem hαM
    obtain ⟨g, hgMG, hgFunc, hgSurj⟩ := hasSurjectionIn_of_hasInjectionIn hκMG hαMG hα hinj
    obtain ⟨F, hFM, hFFn, hFdom, hFcnt, hFcov⟩ :=
      ccc_countable_approx M poset hccc hG hαM hκM hgMG hgFunc
    have hκsub : κ ⊆ ZFSet.sUnion (ran F) := by
      intro β hβ
      obtain ⟨ξ, hξα, hξβ⟩ := hgSurj β hβ
      have hβeq : β = apply g ξ := (apply_eq_of_mem (isFunction_of_isFunc hgFunc) hξβ).symm
      refine ZFSet.mem_sUnion.mpr ⟨apply F ξ,
        mem_ran.mpr ⟨ξ, pair_apply_mem hFFn (hFdom ▸ hξα)⟩, hβeq ▸ hFcov ξ hξα⟩
    have hUinj : HasInjectionIn M.carrier (ZFSet.sUnion (ran F)) α :=
      hasInjectionIn_sUnion_of_indexed_countable hαM
        (hasInjectionIn_infinite_ord_prod_omega hαM hαOrd hWsub) hFM hFFn hFdom
        fun ξ hξ => (hFcnt ξ hξ).2
    exact hκ.2 α hα (hasInjectionIn_trans hκM (TransitiveModel.sUnion_mem (ran_mem hFM)) hαM
      (hasInjectionIn_of_subset hκM hκsub) hUinj)

/-- CCC forcing preserves `ω₁^M`. -/
theorem ccc_aleph1In_eq (M : CTM.{u}) (poset : ForcingPoset M.carrier)
    (hccc : HasCCC M.carrier poset) {G : Set ZFSet.{u}} (hG : IsGeneric poset G) :
    aleph1In (M.extend poset hG).carrier = aleph1In M.carrier := by
  have : TransitiveModel M.carrier := M.model
  have : TransitiveModel (M.extend poset hG).carrier := (M.extend poset hG).model
  have h1Card := ccc_preserves_cardinals M poset hccc hG aleph1In_mem isCardinalIn_aleph1In
  refine (eq_aleph1In_of_char (M := (M.extend poset hG).carrier)
    (subset_genericExtension poset hG.one_mem aleph1In_mem) isOrdinal_aleph1In
    (h1Card.2 ZFSet.omega omega_mem_aleph1In) fun α hα => ?_).symm
  obtain ⟨f, hfM, hfinj⟩ := isCountableIn_of_mem_aleph1In (M := M.carrier) hα
  exact ⟨f, subset_genericExtension poset hG.one_mem hfM, hfinj⟩

/-- CCC forcing preserves `ω₂^M`. -/
theorem ccc_aleph2In_eq (M : CTM.{u}) (poset : ForcingPoset M.carrier)
    (hccc : HasCCC M.carrier poset) {G : Set ZFSet.{u}} (hG : IsGeneric poset G) :
    aleph2In (M.extend poset hG).carrier = aleph2In M.carrier := by
  have : TransitiveModel M.carrier := M.model
  have : TransitiveModel (M.extend poset hG).carrier := (M.extend poset hG).model
  have h2Card := ccc_preserves_cardinals M poset hccc hG aleph2In_mem isCardinalIn_aleph2In
  have h1eq := ccc_aleph1In_eq M poset hccc hG
  have h2Ord := isOrdinal_aleph2In (M := (M.extend poset hG).carrier)
  rcases ZFSet.IsOrdinal.mem_trichotomous h2Ord (isOrdinal_aleph2In (M := M.carrier)) with
    hlt | heq | hgt
  · exfalso
    obtain ⟨f, hfM, hfinj⟩ := hasInjectionIn_of_mem_cardSuccIn (M := M.carrier) aleph1In_mem hlt
    have hno := not_hasInjectionIn_aleph2In_aleph1In (M := (M.extend poset hG).carrier)
    rw [h1eq] at hno
    exact hno ⟨f, subset_genericExtension poset hG.one_mem hfM, hfinj⟩
  · exact heq
  · exfalso
    have hinj := hasInjectionIn_of_mem_cardSuccIn (M := (M.extend poset hG).carrier)
      (aleph1In_mem (M := (M.extend poset hG).carrier)) hgt
    rw [h1eq] at hinj
    exact h2Card.2 (aleph1In M.carrier) aleph1In_mem_aleph2In hinj

end TopologyByExample.Forcing
