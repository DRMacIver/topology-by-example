/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.AlephOneUnions
public import TopologyByExample.Forcing.Cardinals.CountableSubsets
public import TopologyByExample.Forcing.Cardinals.FunctionsGCH
public import TopologyByExample.Forcing.Cohen.Inclusion
public import TopologyByExample.Forcing.Cohen.Power
public import TopologyByExample.Forcing.Cohen.Size
public import TopologyByExample.Forcing.Combinatorics.Club
public import TopologyByExample.Forcing.CountablyClosed.Basic
public import TopologyByExample.Forcing.Definability.Choice
public import TopologyByExample.Forcing.MartinAxiom.Statement
public import TopologyByExample.Forcing.Model.ChoiceRecursion
public import TopologyByExample.Forcing.Preservation.CountablyClosed
public import TopologyByExample.Forcing.Preservation.NiceNames

/-!
# The `ℵ₂`-chain condition

A forcing with the `ℵ₂`-chain condition preserves the cardinals from `ℵ₂` on. If it is also
countably closed, then it preserves all cardinals. If the elements of a set are determined up to
compatibility by conditions, then the set has size at most `ℵ₁`.

This file was written by Gemini (Google's AI model) and Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

section

section

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- A forcing poset `poset` in `M` has the `ℵ₂`-chain condition (`ℵ₂`-cc) if every antichain `A ∈
M` of `poset` has size `≤ ℵ₁^M` (`HasInjectionIn M A (aleph1In M)`). -/
def HasAleph2CC (M : Set ZFSet.{u}) [TransitiveModel M] (poset : ForcingPoset M) : Prop :=
  ∀ A ∈ M, poset.IsAntichain A → HasInjectionIn M A (aleph1In M)

end

/-! ### `ℵ₂`-cc Approximations and Preservation of Cardinals `≥ ℵ₂` -/

section Aleph2CCPreservation

private theorem aleph2CC_approx_point (M : CTM.{u}) (poset : ForcingPoset M.carrier)
    (hcc : HasAleph2CC M.carrier poset)
    {a b τ p₀ x : ZFSet.{u}} (ha : a ∈ M.carrier) (hb : b ∈ M.carrier)
    (hτM : τ ∈ M.carrier) (hτName : IsName poset.P τ)
    (hp₀P : p₀ ∈ poset.P) (hx : x ∈ a)
    (hp₀F : Forces poset (ZFFormula.isFunc 0 1 2) p₀
      (envCons (check poset.one a) (envCons (check poset.one b) (envCons τ (fun _ => ∅))))) :
    HasInjectionIn M.carrier
      (ZFSet.sep (fun y => ∃ q ∈ poset.P, poset.Le q p₀ ∧
        ForcesMem poset q (opairName poset.one (check poset.one x) (check poset.one y)) τ) b)
      (aleph1In M.carrier) := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have hNe := TransitiveModel.nonempty (M := M.carrier)
  have hxM := hTrans ha hx
  have hp₀M := hTrans poset.P_mem hp₀P
  have hFPM := definable3_forcesPairMem poset hτM
  let S := ZFSet.sep (fun y => ∃ q ∈ poset.P, poset.Le q p₀ ∧
    ForcesMem poset q (opairName poset.one (check poset.one x) (check poset.one y)) τ) b
  have hFPMx : Definable2 M.carrier (fun q y =>
      ForcesMem poset q (opairName poset.one (check poset.one x) (check poset.one y)) τ) :=
    ((hFPM.reindex (fun | 0 => 1 | 1 => 0 | 2 => 2 | n => n)).spec hxM).of_iff fun _ _ => by
      simp only [Function.comp_apply, envCons_zero, envCons_succ]
  have hSM : S ∈ M.carrier := TransitiveModel.sep_mem_of_definable
    ((DefinablePred.bex_const hTrans poset.P_mem
      (((poset.delta0_le 1 0).spec hp₀M).toDefinable.and hFPMx)).of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ]) hb
  obtain ⟨γ, hγM, hγOrd, e, heM, heFunc, heSurj⟩ := TransitiveModel.choice poset.P_mem
  let MinQ (y q : ZFSet.{u}) : Prop :=
    ∃ ξ ∈ γ, ZFSet.pair ξ q ∈ e ∧ q ∈ poset.P ∧ poset.Le q p₀ ∧
      ForcesMem poset q (opairName poset.one (check poset.one x) (check poset.one y)) τ ∧
      ∀ η ∈ ξ, ∀ q' ∈ poset.P, ZFSet.pair η q' ∈ e → poset.Le q' p₀ →
        ¬ ForcesMem poset q' (opairName poset.one (check poset.one x) (check poset.one y)) τ
  have hMinQDef : Definable2 M.carrier MinQ :=
    (DefinablePred.bex_const hTrans hγM
      ((Delta0Pred.pair_mem_const hTrans hNe heM 0 2).toDefinable.and
        ((Delta0Pred.mem_const poset.P_mem 2).toDefinable.and
          ((((poset.delta0_le 3 0).spec hp₀M).toDefinable).and
            ((hFPMx.reindex (fun | 0 => 2 | 1 => 1 | n => n)).and
              (DefinablePred.ball hTrans 0
                (DefinablePred.ball_const hTrans poset.P_mem
                  ((Delta0Pred.pair_mem_const hTrans hNe heM 1 0).toDefinable.imp
                    ((((poset.delta0_le 1 0).spec hp₀M).toDefinable).imp
                      (hFPMx.reindex (fun | 0 => 0 | 1 => 3 | n => n)).not))))))))).of_iff
      fun _ _ => by simp only [MinQ, Function.comp_apply, envCons_zero, envCons_succ]
  let g := ZFSet.sep (fun pr => ∃ y ∈ S, ∃ q ∈ poset.P, pr = ZFSet.pair y q ∧ MinQ y q)
    (ZFSet.prod S poset.P)
  have hgM : g ∈ M.carrier := TransitiveModel.sep_mem_of_definable
    ((DefinablePred.bex_const hTrans hSM (DefinablePred.bex_const hTrans poset.P_mem
      ((Delta0Pred.isPair hTrans hNe 1 0 2).toDefinable.and
        (hMinQDef.reindex (fun | 0 => 1 | 1 => 0 | n => n))))).of_iff fun _ _ => by
      simp only [Function.comp_apply, envCons_zero, envCons_succ])
    (TransitiveModel.prod_mem hSM poset.P_mem)
  have hDisj : ∀ y₁ ∈ b, ∀ y₂ ∈ b, ∀ q₁ ∈ poset.P, ∀ q₂ ∈ poset.P,
      poset.Le q₁ p₀ → poset.Le q₂ p₀ →
      ForcesMem poset q₁ (opairName poset.one (check poset.one x) (check poset.one y₁)) τ →
      ForcesMem poset q₂ (opairName poset.one (check poset.one x) (check poset.one y₂)) τ →
      poset.Compat q₁ q₂ → y₁ = y₂ := by
    intro y₁ hy₁ y₂ hy₂ q₁ _ q₂ _ hq₁p₀ _ hF₁ hF₂ ⟨r, hrP, hrq₁, hrq₂⟩
    obtain ⟨H, hH, hrH⟩ := exists_generic M poset hrP
    have hp₀H := hH.upward hrH hp₀P (poset.le_trans hrq₁ hq₁p₀)
    have hq₁H := hH.upward hrH (hF₁.mem_P) hrq₁
    have hq₂H := hH.upward hrH (hF₂.mem_P) hrq₂
    let ρF := envCons (check poset.one a) (envCons (check poset.one b) (envCons τ (fun _ => ∅)))
    have hρM : ∀ i, ρF i ∈ M.carrier := fun
      | 0 => check_mem poset.one_mem ha | 1 => check_mem poset.one_mem hb
      | 2 => hτM | _ + 3 => TransitiveModel.empty_mem M.carrier
    have hρN : ∀ i, IsName poset.P (ρF i) := fun
      | 0 => isName_check poset.one_mem_P a | 1 => isName_check poset.one_mem_P b
      | 2 => hτName | _ + 3 => isName_empty poset.P
    have hRealH := (truth_lemma hH (ZFFormula.isFunc 0 1 2) hρM hρN).mpr ⟨p₀, hp₀H, hp₀F⟩
    have hTransH := isTransitiveClass_genericExtension hTrans poset.P H
    rw [ZFFormula.realize_isFunc hTransH ⟨_, hρM 0, hρN 0, rfl⟩ ⟨_, hρM 1, hρN 1, rfl⟩
      ⟨_, hρM 2, hρN 2, rfl⟩] at hRealH
    simp only [Function.comp_apply, ρF, envCons_zero, envCons_succ, val_check hH.one_mem] at hRealH
    have hm₁ : ZFSet.pair x y₁ ∈ val H τ := by
      have hm := (truth_mem hH (opairName_mem poset.one_mem (check_mem poset.one_mem hxM)
        (check_mem poset.one_mem (hTrans hb hy₁))) hτM
        (isName_opairName poset.one_mem_P (isName_check poset.one_mem_P x)
          (isName_check poset.one_mem_P y₁)) hτName).mpr ⟨q₁, hq₁H, hF₁⟩
      rwa [val_opairName hH.one_mem, val_check hH.one_mem, val_check hH.one_mem] at hm
    have hm₂ : ZFSet.pair x y₂ ∈ val H τ := by
      have hm := (truth_mem hH (opairName_mem poset.one_mem (check_mem poset.one_mem hxM)
        (check_mem poset.one_mem (hTrans hb hy₂))) hτM
        (isName_opairName poset.one_mem_P (isName_check poset.one_mem_P x)
          (isName_check poset.one_mem_P y₂)) hτName).mpr ⟨q₂, hq₂H, hF₂⟩
      rwa [val_opairName hH.one_mem, val_check hH.one_mem, val_check hH.one_mem] at hm
    exact (isFunction_of_isFunc hRealH).2 x y₁ y₂ hm₁ hm₂
  have hgInj : IsInjection S (ran g) g := by
    refine ⟨⟨fun pr hpr => by
        obtain ⟨_, y, hyS, q, _, rfl, _⟩ := ZFSet.mem_sep.mp hpr
        exact ZFSet.pair_mem_prod.mpr ⟨hyS, mem_ran.mpr ⟨y, hpr⟩⟩,
      fun y hyS => ?_⟩, fun y₁ hy₁ y₂ hy₂ q _ h1 h2 => ?_⟩
    · obtain ⟨hyb, q₁, hq₁P, hq₁p₀, hq₁F⟩ := ZFSet.mem_sep.mp hyS
      let T : Set Ordinal.{u} :=
        { α | ∃ ξ ∈ γ, α = ξ.rank ∧ ∃ q ∈ poset.P, ZFSet.pair ξ q ∈ e ∧ poset.Le q p₀ ∧
          ForcesMem poset q (opairName poset.one (check poset.one x) (check poset.one y)) τ }
      have hTne : T.Nonempty := by
        obtain ⟨ξ, hξ, hξq₁⟩ := heSurj q₁ hq₁P
        exact ⟨ξ.rank, ξ, hξ, rfl, q₁, hq₁P, hξq₁, hq₁p₀, hq₁F⟩
      obtain ⟨ξ₀, hξ₀, hξ₀r, q₀, hq₀P, hξ₀q₀, hq₀p₀, hq₀F⟩ :=
        WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) T hTne
      have hMin₀Spec : ∀ η ∈ ξ₀, ∀ q' ∈ poset.P, ZFSet.pair η q' ∈ e → poset.Le q' p₀ →
          ¬ ForcesMem poset q'
            (opairName poset.one (check poset.one x) (check poset.one y)) τ :=
        fun η hη q' hq'P hηq' hq'p₀ hq'F =>
          WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) T
            ⟨η, hγOrd.isTransitive _ hξ₀ hη, rfl, q', hq'P, hηq', hq'p₀, hq'F⟩
            (hξ₀r ▸ ZFSet.rank_lt_of_mem hη)
      have hMin₀ : MinQ y q₀ := ⟨ξ₀, hξ₀, hξ₀q₀, hq₀P, hq₀p₀, hq₀F, hMin₀Spec⟩
      refine ⟨q₀, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hyS, hq₀P⟩, y, hyS, q₀, hq₀P, rfl,
        hMin₀⟩, fun q' hq' => ?_⟩
      obtain ⟨_, _, _, _, hq'P, hEq, ξ', hξ', hξ'q', _, hq'p₀, hq'F, hMin'⟩ := ZFSet.mem_sep.mp hq'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
      rcases ZFSet.IsOrdinal.mem_trichotomous (hγOrd.mem hξ') (hγOrd.mem hξ₀) with hlt | rfl | hgt
      · exact (hMin₀Spec ξ' hlt q' hq'P hξ'q' hq'p₀ hq'F).elim
      · exact (isFunction_of_isFunc heFunc).2 ξ' q' q₀ hξ'q' hξ₀q₀
      · exact (hMin' ξ₀ hgt q₀ hq₀P hξ₀q₀ hq₀p₀ hq₀F).elim
    · obtain ⟨_, _, hy₁S, _, hqP, hEq1, _, _, _, _, hqp₀, hF₁, _⟩ := ZFSet.mem_sep.mp h1
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq1
      obtain ⟨_, _, hy₂S, _, _, hEq2, _, _, _, _, _, hF₂, _⟩ := ZFSet.mem_sep.mp h2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq2
      exact hDisj y₁ (ZFSet.sep_subset hy₁S) y₂ (ZFSet.sep_subset hy₂S) q hqP q hqP hqp₀ hqp₀
        hF₁ hF₂ ⟨q, hqP, poset.le_refl q hqP, poset.le_refl q hqP⟩
  have hRanAnti : poset.IsAntichain (ran g) := by
    refine ⟨fun q hq =>
        let ⟨y, hyq⟩ := mem_ran.mp hq; (ZFSet.pair_mem_prod.mp (ZFSet.sep_subset hyq)).2,
      fun q₁ hq₁ q₂ hq₂ hne hComp => hne ?_⟩
    obtain ⟨y₁, hy₁q₁⟩ := mem_ran.mp hq₁
    obtain ⟨y₂, hy₂q₂⟩ := mem_ran.mp hq₂
    obtain ⟨_, _, hy₁S, _, hq₁P, hEq1, _, _, _, _, hq₁p₀, hF₁, _⟩ := ZFSet.mem_sep.mp hy₁q₁
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq1
    obtain ⟨_, _, hy₂S, _, hq₂P, hEq2, _, _, _, _, hq₂p₀, hF₂, _⟩ := ZFSet.mem_sep.mp hy₂q₂
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq2
    have hyEq : y₁ = y₂ := hDisj y₁ (ZFSet.sep_subset hy₁S) y₂ (ZFSet.sep_subset hy₂S)
      q₁ hq₁P q₂ hq₂P hq₁p₀ hq₂p₀ hF₁ hF₂ hComp
    subst hyEq
    exact (isFunction_of_isFunc hgInj.1).2 y₁ q₁ q₂ hy₁q₁ hy₂q₂
  exact hasInjectionIn_trans hSM (ran_mem hgM) aleph1In_mem ⟨g, hgM, hgInj⟩
    (hcc (ran g) (ran_mem hgM) hRanAnti)

private theorem aleph2CC_approx (M : CTM.{u}) (poset : ForcingPoset M.carrier)
    (hcc : HasAleph2CC M.carrier poset) {G : Set ZFSet.{u}} (hG : IsGeneric poset G)
    {a b f : ZFSet.{u}} (ha : a ∈ M.carrier) (hb : b ∈ M.carrier)
    (hfMG : f ∈ (M.extend poset hG).carrier) (hfFunc : ZFSet.IsFunc a b f) :
    ∃ F ∈ M.carrier, IsFunction F ∧ dom F = a ∧
      (∀ x ∈ a, apply F x ⊆ b ∧ HasInjectionIn M.carrier (apply F x) (aleph1In M.carrier)) ∧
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
    have hTransMG := isTransitiveClass_genericExtension hTrans poset.P G
    rw [ZFFormula.realize_isFunc hTransMG ⟨_, hρM 0, hρN 0, rfl⟩ ⟨_, hρM 1, hρN 1, rfl⟩
      ⟨_, hρM 2, hρN 2, rfl⟩]
    simp only [Function.comp_apply, ρFunc, envCons_zero, envCons_succ, val_check hG.one_mem]
    exact hfFunc
  obtain ⟨p₀, hp₀G, hp₀F⟩ := (truth_lemma hG (ZFFormula.isFunc 0 1 2) hρM hρN).mp hRealG
  have hp₀P : p₀ ∈ poset.P := hG.subset hp₀G
  have hp₀M : p₀ ∈ M.carrier := hTrans poset.P_mem hp₀P
  let R (x y : ZFSet.{u}) : Prop := ∃ q ∈ poset.P, poset.Le q p₀ ∧
    ForcesMem poset q (opairName poset.one (check poset.one x) (check poset.one y)) τ
  have hFPM := definable3_forcesPairMem poset hτM
  have hRDef : Definable2 M.carrier R :=
    (DefinablePred.bex_const hTrans poset.P_mem
      (((poset.delta0_le 1 0).spec hp₀M).toDefinable.and hFPM)).of_iff fun _ _ => by
      simp only [R, envCons_zero, envCons_succ]
  let Approx : ZFSet.{u} → ZFSet.{u} := fun x => ZFSet.sep (R x) b
  have hApproxMem : ∀ x ∈ a, Approx x ∈ M.carrier := fun x hx =>
    TransitiveModel.sep_mem_of_definable
      ((hRDef.spec (hTrans ha hx)).of_iff fun _ _ => by simp only [envCons_zero, envCons_succ]) hb
  have hApproxDef : Definable2 M.carrier (fun x S => S = Approx x) := by
    have h1 : DefinablePred M.carrier (fun ρ =>
        (∀ y ∈ ρ 1, y ∈ b ∧ R (ρ 0) y) ∧ (∀ y ∈ b, R (ρ 0) y → y ∈ ρ 1)) :=
      (DefinablePred.ball hTrans 1 ((Delta0Pred.mem_const hb 0).toDefinable.and
        (hRDef.reindex (fun | 0 => 1 | 1 => 0 | n => n)))).and
        (DefinablePred.ball_const hTrans hb
          ((hRDef.reindex (fun | 0 => 1 | 1 => 0 | n => n)).imp
            (Delta0Pred.mem hNe 0 2).toDefinable))
    refine h1.of_iff fun ρ _ => ⟨fun ⟨hf, hb'⟩ => by
        ext y; rw [ZFSet.mem_sep]; exact ⟨hf y, fun ⟨hyb, hR⟩ => hb' y hyb hR⟩,
      fun heq => by
        rw [heq]; exact ⟨fun y hy => ZFSet.mem_sep.mp hy,
          fun y hyb hR => ZFSet.mem_sep.mpr ⟨hyb, hR⟩⟩⟩
  obtain ⟨F, hFM, hFFn, hFdom, hFapp⟩ := mkFuncIn_mem ha hApproxMem hApproxDef
  refine ⟨F, hFM, hFFn, hFdom, fun x hx => ?_, fun x hx => ?_⟩
  · rw [hFapp x hx]
    exact ⟨ZFSet.sep_subset, aleph2CC_approx_point M poset hcc ha hb hτM hτName hp₀P hx hp₀F⟩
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

/-- If `F` is a function on `I` whose values have size at most `ℵ₁`, then the union of the values
injects into `I × ω₁` inside `M`. -/
theorem hasInjectionIn_sUnion_of_indexed_aleph1 {M : Set ZFSet.{u}} [TransitiveModel M]
    {I F : ZFSet.{u}} (hIM : I ∈ M) (hFM : F ∈ M) (hFFn : IsFunction F) (hFdom : dom F = I)
    (hEach : ∀ i ∈ I, HasInjectionIn M (apply F i) (aleph1In M)) :
    HasInjectionIn M (ZFSet.sUnion (ran F)) (ZFSet.prod I (aleph1In M)) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have h1M : aleph1In M ∈ M := aleph1In_mem
  let U := ZFSet.sUnion (ran F)
  have hUM : U ∈ M := TransitiveModel.sUnion_mem (ran_mem hFM)
  let AllInjs := TransitiveModel.powersetIn M (ZFSet.prod U (aleph1In M))
  have hAIM : AllInjs ∈ M := TransitiveModel.powersetIn_mem (TransitiveModel.prod_mem hUM h1M)
  obtain ⟨γ, hγM, hγOrd, e, heM, heFunc, heSurj⟩ := TransitiveModel.choice hAIM
  obtain ⟨γI, hγIM, hγIOrd, eI, heIM, heIFunc, heISurj⟩ := TransitiveModel.choice hIM
  -- For each `i ∈ I`, let `BestInj i f` pick the `e`-least injection `apply F i ↪ ω₁`.
  let IsInjAt (i f : ZFSet.{u}) : Prop :=
    ∃ S ∈ ran F, ZFSet.pair i S ∈ F ∧ IsInjection S (aleph1In M) f
  have hIsInjDef : Definable2 M IsInjAt := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        -- `0=i, 1=f, 2=F, 3=ω₁`
        ∃ S ∈ ran (ρ 2), ZFSet.pair (ρ 0) S ∈ ρ 2 ∧
          (∀ z ∈ ρ 1, ∃ a ∈ S, ∃ b ∈ ρ 3, z = ZFSet.pair a b) ∧
          (∀ a ∈ S, ∃ b ∈ ρ 3, ZFSet.pair a b ∈ ρ 1 ∧
            ∀ b' ∈ ρ 3, ZFSet.pair a b' ∈ ρ 1 → b' = b) ∧
          (∀ a₁ ∈ S, ∀ a₂ ∈ S, ∀ b ∈ ρ 3,
            ZFSet.pair a₁ b ∈ ρ 1 → ZFSet.pair a₂ b ∈ ρ 1 → a₁ = a₂)) :=
      PureDelta0.bex_ran 2 ((PureDelta0.pair_mem 1 0 3).and
        ((PureDelta0.ball 2 (PureDelta0.bex 1 (PureDelta0.bex 6 (PureDelta0.isPair 1 0 2)))).and
        ((PureDelta0.ball 0 (PureDelta0.bex 5 ((PureDelta0.pair_mem 1 0 4).and
          (PureDelta0.ball 6 ((PureDelta0.pair_mem 2 0 5).imp (PureDelta0.eq 0 1)))))).and
        (PureDelta0.ball 0 (PureDelta0.ball 1 (PureDelta0.ball 6
          ((PureDelta0.pair_mem 2 0 5).imp
            ((PureDelta0.pair_mem 1 0 5).imp (PureDelta0.eq 2 1)))))))))
    have hD2 := hRaw.toDefinable2 (M := M) [F, aleph1In M] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl <;> assumption)
    refine hD2.of_iff fun ρ _ => ?_
    simp only [IsInjAt, IsInjection, ZFSet.IsFunc, envCons_zero, envCons_succ, envOfList,
      List.getD_cons_zero, List.getD_cons_succ]
    refine exists_congr fun S => and_congr_right fun _ => and_congr_right fun _ => ?_
    have hSubIff : (∀ z ∈ ρ 1, ∃ a ∈ S, ∃ b ∈ aleph1In M, z = ZFSet.pair a b) ↔
        ρ 1 ⊆ ZFSet.prod S (aleph1In M) :=
      ⟨fun h z hz => ZFSet.mem_prod.mpr (h z hz), fun h z hz => ZFSet.mem_prod.mp (h hz)⟩
    constructor
    · rintro ⟨hSub, hTot, hInj⟩
      have hSub' := hSubIff.mp hSub
      refine ⟨⟨hSub', fun a ha => ?_⟩, hInj⟩
      obtain ⟨b, _, hab, hu⟩ := hTot a ha
      exact ⟨b, hab, fun b' hab' => hu b' (ZFSet.pair_mem_prod.mp (hSub' hab')).2 hab'⟩
    · rintro ⟨⟨hSub', hTot⟩, hInj⟩
      refine ⟨hSubIff.mpr hSub', fun a ha => ?_, hInj⟩
      obtain ⟨b, hab, hu⟩ := hTot a ha
      exact ⟨b, (ZFSet.pair_mem_prod.mp (hSub' hab)).2, hab, fun b' _ hab' => hu b' hab'⟩
  let BestInj (i f : ZFSet.{u}) : Prop :=
    ∃ ξ ∈ γ, ZFSet.pair ξ f ∈ e ∧ f ∈ AllInjs ∧ IsInjAt i f ∧
      ∀ η ∈ ξ, ∀ f' ∈ AllInjs, ZFSet.pair η f' ∈ e → ¬ IsInjAt i f'
  have hBestInjDef : Definable2 M BestInj :=
    (DefinablePred.bex_const hTrans hγM
      ((Delta0Pred.pair_mem_const hTrans hNe heM 0 2).toDefinable.and
        ((Delta0Pred.mem_const hAIM 2).toDefinable.and
          ((hIsInjDef.reindex (fun | 0 => 1 | 1 => 2 | n => n)).and
            (DefinablePred.ball hTrans 0
              (DefinablePred.ball_const hTrans hAIM
                ((Delta0Pred.pair_mem_const hTrans hNe heM 1 0).toDefinable.imp
                  (hIsInjDef.reindex (fun | 0 => 3 | 1 => 0 | n => n)).not))))))).of_iff
      fun _ _ => by simp only [BestInj, Function.comp_apply, envCons_zero, envCons_succ]
  -- For each `x ∈ U`, pick the `eI`-least `i ∈ I` with `x ∈ apply F i`, then pair `(i, f_i(x))`.
  let FirstI (x i : ZFSet.{u}) : Prop :=
    ∃ ξ ∈ γI, ZFSet.pair ξ i ∈ eI ∧ i ∈ I ∧ (∃ S ∈ ran F, ZFSet.pair i S ∈ F ∧ x ∈ S) ∧
      ∀ η ∈ ξ, ∀ i' ∈ I, ZFSet.pair η i' ∈ eI → ¬ ∃ S ∈ ran F, ZFSet.pair i' S ∈ F ∧ x ∈ S
  have hFirstIDef : Definable2 M FirstI := by
    have hHit : Definable2 M (fun x i => ∃ S ∈ ran F, ZFSet.pair i S ∈ F ∧ x ∈ S) :=
      (Delta0Pred.bex_const hTrans (ran_mem hFM)
        ((Delta0Pred.pair_mem_const hTrans hNe hFM 2 0).and
          (Delta0Pred.mem hNe 1 0))).toDefinable.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ]
    exact (DefinablePred.bex_const hTrans hγIM
      ((Delta0Pred.pair_mem_const hTrans hNe heIM 0 2).toDefinable.and
        ((Delta0Pred.mem_const hIM 2).toDefinable.and
          ((hHit.reindex (fun | 0 => 1 | 1 => 2 | n => n)).and
            (DefinablePred.ball hTrans 0
              (DefinablePred.ball_const hTrans hIM
                ((Delta0Pred.pair_mem_const hTrans hNe heIM 1 0).toDefinable.imp
                  (hHit.reindex (fun | 0 => 3 | 1 => 0 | n => n)).not))))))).of_iff fun _ _ => by
      simp only [FirstI, Function.comp_apply, envCons_zero, envCons_succ]
  let g := ZFSet.sep (fun pr => ∃ x ∈ U, ∃ i ∈ I, ∃ β ∈ aleph1In M,
    pr = ZFSet.pair x (ZFSet.pair i β) ∧ FirstI x i ∧
      ∃ f ∈ AllInjs, BestInj i f ∧ ZFSet.pair x β ∈ f) (ZFSet.prod U (ZFSet.prod I (aleph1In M)))
  have hgM : g ∈ M := by
    have hD : Definable1 M (fun pr => ∃ x ∈ U, ∃ i ∈ I, ∃ β ∈ aleph1In M,
        (∃ u ∈ ZFSet.prod I (aleph1In M), pr = ZFSet.pair x u ∧ u = ZFSet.pair i β) ∧
        FirstI x i ∧ ∃ f ∈ AllInjs, BestInj i f ∧ ZFSet.pair x β ∈ f) :=
      (DefinablePred.bex_const hTrans hUM (DefinablePred.bex_const hTrans hIM
        (DefinablePred.bex_const hTrans h1M
          ((DefinablePred.bex_const hTrans (TransitiveModel.prod_mem hIM h1M)
            ((Delta0Pred.isPair hTrans hNe 3 0 4).and
              (Delta0Pred.isPair hTrans hNe 2 1 0)).toDefinable).and
            ((hFirstIDef.reindex (fun | 0 => 2 | 1 => 1 | n => n)).and
              (DefinablePred.bex_const hTrans hAIM
                ((hBestInjDef.reindex (fun | 0 => 2 | 1 => 0 | n => n)).and
                  (Delta0Pred.pair_mem hTrans hNe 3 1 0).toDefinable))))))).of_iff fun _ _ => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ]
    refine TransitiveModel.sep_mem_of_definable (hD.of_iff fun ρ _ => ?_)
      (TransitiveModel.prod_mem hUM (TransitiveModel.prod_mem hIM h1M))
    refine exists_congr fun x => and_congr_right fun _ => exists_congr fun i =>
      and_congr_right fun hi => exists_congr fun β => and_congr_right fun hβ =>
      and_congr ⟨fun ⟨u, _, h1, h2⟩ => h2 ▸ h1,
        fun h => ⟨ZFSet.pair i β, ZFSet.pair_mem_prod.mpr ⟨hi, hβ⟩, h, rfl⟩⟩ Iff.rfl
  refine ⟨g, hgM, ⟨ZFSet.sep_subset, fun x hxU => ?_⟩, fun x₁ _ x₂ _ y _ h1 h2 => ?_⟩
  · -- Existence & uniqueness of `(i₀, β₀)` for `x ∈ U`.
    obtain ⟨S₁, hS₁Ran, hxS₁⟩ := ZFSet.mem_sUnion.mp hxU
    obtain ⟨i₁, hi₁S₁⟩ := mem_ran.mp hS₁Ran
    have hi₁I : i₁ ∈ I := hFdom ▸ mem_dom.mpr ⟨S₁, hi₁S₁⟩
    let TI : Set Ordinal.{u} :=
      { α | ∃ ξ ∈ γI, α = ξ.rank ∧ ∃ i ∈ I, ZFSet.pair ξ i ∈ eI ∧
          ∃ S ∈ ran F, ZFSet.pair i S ∈ F ∧ x ∈ S }
    have hTIne : TI.Nonempty := by
      obtain ⟨ξ, hξ, hξi₁⟩ := heISurj i₁ hi₁I
      exact ⟨ξ.rank, ξ, hξ, rfl, i₁, hi₁I, hξi₁, S₁, hS₁Ran, hi₁S₁, hxS₁⟩
    obtain ⟨ξ₀, hξ₀, hξ₀r, i₀, hi₀I, hξ₀i₀, S₀, hS₀Ran, hi₀S₀, hxS₀⟩ :=
      WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) TI hTIne
    have hFirstMin₀ : ∀ η ∈ ξ₀, ∀ i' ∈ I, ZFSet.pair η i' ∈ eI →
        ¬ ∃ S ∈ ran F, ZFSet.pair i' S ∈ F ∧ x ∈ S :=
      fun η hη i' hi'I hηi' hHit' => WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) TI
        ⟨η, hγIOrd.isTransitive _ hξ₀ hη, rfl, i', hi'I, hηi', hHit'⟩
        (hξ₀r ▸ ZFSet.rank_lt_of_mem hη)
    have hFirst₀ : FirstI x i₀ := ⟨ξ₀, hξ₀, hξ₀i₀, hi₀I, ⟨S₀, hS₀Ran, hi₀S₀, hxS₀⟩, hFirstMin₀⟩
    have hS₀Eq : S₀ = apply F i₀ := (apply_eq_of_mem hFFn hi₀S₀).symm
    obtain ⟨f₁, hf₁M, hf₁Inj⟩ := hEach i₀ hi₀I
    have hf₁All : f₁ ∈ AllInjs := (TransitiveModel.mem_powersetIn
      (TransitiveModel.prod_mem hUM h1M)).mpr ⟨hf₁M, fun z hz => by
        obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hf₁Inj.1.1 hz)
        exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_sUnion.mpr ⟨S₀, hS₀Ran, hS₀Eq ▸ ha⟩, hb⟩⟩
    let TF : Set Ordinal.{u} :=
      { α | ∃ ξ ∈ γ, α = ξ.rank ∧ ∃ f ∈ AllInjs, ZFSet.pair ξ f ∈ e ∧ IsInjAt i₀ f }
    have hTFne : TF.Nonempty := by
      obtain ⟨ξ, hξ, hξf₁⟩ := heSurj f₁ hf₁All
      exact ⟨ξ.rank, ξ, hξ, rfl, f₁, hf₁All, hξf₁, S₀, hS₀Ran, hi₀S₀, hS₀Eq ▸ hf₁Inj⟩
    obtain ⟨ζ₀, hζ₀, hζ₀r, f₀, hf₀All, hζ₀f₀, hInj₀⟩ :=
      WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) TF hTFne
    have hBestMin₀ : ∀ η ∈ ζ₀, ∀ f' ∈ AllInjs, ZFSet.pair η f' ∈ e → ¬ IsInjAt i₀ f' :=
      fun η hη f' hf'All hηf' hI' => WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) TF
        ⟨η, hγOrd.isTransitive _ hζ₀ hη, rfl, f', hf'All, hηf', hI'⟩
        (hζ₀r ▸ ZFSet.rank_lt_of_mem hη)
    have hBest₀ : BestInj i₀ f₀ := ⟨ζ₀, hζ₀, hζ₀f₀, hf₀All, hInj₀, hBestMin₀⟩
    obtain ⟨S₀', _, hi₀S₀', hf₀Inj⟩ := hInj₀
    have hS₀'Eq : S₀' = S₀ := hFFn.2 i₀ S₀' S₀ hi₀S₀' hi₀S₀
    subst hS₀'Eq
    obtain ⟨β₀, hxβ₀, _⟩ := hf₀Inj.1.2 x hxS₀
    have hβ₀1 : β₀ ∈ aleph1In M := (ZFSet.pair_mem_prod.mp (hf₀Inj.1.1 hxβ₀)).2
    refine ⟨ZFSet.pair i₀ β₀, ZFSet.mem_sep.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨hxU, ZFSet.pair_mem_prod.mpr ⟨hi₀I, hβ₀1⟩⟩,
        x, hxU, i₀, hi₀I, β₀, hβ₀1, rfl, hFirst₀, f₀, hf₀All, hBest₀, hxβ₀⟩, fun y hy => ?_⟩
    obtain ⟨_, _, _, i', hi'I, β', hβ'1, hEq, ⟨ξ', hξ', hξ'i', _, hHit', hMinI'⟩,
      f', hf'All, ⟨ζ', hζ', hζ'f', _, hInj', hMinF'⟩, hxβ'⟩ := ZFSet.mem_sep.mp hy
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
    have hiEq : i' = i₀ := by
      rcases ZFSet.IsOrdinal.mem_trichotomous (hγIOrd.mem hξ') (hγIOrd.mem hξ₀) with hlt | rfl | hgt
      · exact (hFirstMin₀ ξ' hlt i' hi'I hξ'i' hHit').elim
      · exact (isFunction_of_isFunc heIFunc).2 ξ' i' i₀ hξ'i' hξ₀i₀
      · exact (hMinI' ξ₀ hgt i₀ hi₀I hξ₀i₀ ⟨S₀', hS₀Ran, hi₀S₀, hxS₀⟩).elim
    subst hiEq
    have hfEq : f' = f₀ := by
      rcases ZFSet.IsOrdinal.mem_trichotomous (hγOrd.mem hζ') (hγOrd.mem hζ₀) with hlt | rfl | hgt
      · exact (hBestMin₀ ζ' hlt f' hf'All hζ'f' hInj').elim
      · exact (isFunction_of_isFunc heFunc).2 ζ' f' f₀ hζ'f' hζ₀f₀
      · exact (hMinF' ζ₀ hgt f₀ hf₀All hζ₀f₀ ⟨S₀', hS₀Ran, hi₀S₀, hf₀Inj⟩).elim
    subst hfEq
    rw [(isFunction_of_isFunc hf₀Inj.1).2 x β' β₀ hxβ' hxβ₀]
  · obtain ⟨_, _, _, i₁, hi₁I, β₁, hβ₁1, hEq1, _, f₁, hf₁All,
      ⟨ζ₁, hζ₁, hζ₁f₁, _, hInj₁, hMin₁⟩, hx₁β₁⟩ := ZFSet.mem_sep.mp h1
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq1
    obtain ⟨_, _, _, i₂, hi₂I, β₂, hβ₂1, hEq2, _, f₂, hf₂All,
      ⟨ζ₂, hζ₂, hζ₂f₂, _, hInj₂, hMin₂⟩, hx₂β₂⟩ := ZFSet.mem_sep.mp h2
    obtain ⟨rfl, hP2⟩ := ZFSet.pair_inj.mp hEq2
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hP2
    have hfEq : f₁ = f₂ := by
      rcases ZFSet.IsOrdinal.mem_trichotomous (hγOrd.mem hζ₁) (hγOrd.mem hζ₂) with hlt | rfl | hgt
      · exact (hMin₂ ζ₁ hlt f₁ hf₁All hζ₁f₁ hInj₁).elim
      · exact (isFunction_of_isFunc heFunc).2 ζ₁ f₁ f₂ hζ₁f₁ hζ₂f₂
      · exact (hMin₁ ζ₂ hgt f₂ hf₂All hζ₂f₂ hInj₂).elim
    subst hfEq
    obtain ⟨S₁, _, hiS₁, hfInj⟩ := hInj₁
    exact hfInj.2 x₁ (ZFSet.pair_mem_prod.mp (hfInj.1.1 hx₁β₁)).1
      x₂ (ZFSet.pair_mem_prod.mp (hfInj.1.1 hx₂β₂)).1 β₁ hβ₁1 hx₁β₁ hx₂β₂

/-- If `poset` has the `ℵ₂`-cc in `M : CTM`, then every cardinal `κ ∈ M` with `ℵ₂^M ⊆ κ` remains a
cardinal in `M[G]`. -/
theorem aleph2CC_preserves_cardinals_ge_aleph2 (M : CTM.{u}) (poset : ForcingPoset M.carrier)
    (hcc : HasAleph2CC M.carrier poset) {G : Set ZFSet.{u}} (hG : IsGeneric poset G)
    {κ : ZFSet.{u}} (hκM : κ ∈ M.carrier) (hκCard : IsCardinalIn M.carrier κ)
    (h2Sub : aleph2In M.carrier ⊆ κ) :
    IsCardinalIn (M.extend poset hG).carrier κ := by
  let MG := (M.extend poset hG).carrier
  have : TransitiveModel M.carrier := M.model
  have : TransitiveModel MG := (M.extend poset hG).model
  have hκMG : κ ∈ MG := subset_genericExtension poset hG.one_mem hκM
  have h1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have h1MG : aleph1In M.carrier ∈ MG := subset_genericExtension poset hG.one_mem h1M
  refine ⟨hκCard.1, fun α hακ hinj => ?_⟩
  have hαM : α ∈ M.carrier := TransitiveModel.trans hκM hακ
  have hαOrd : ZFSet.IsOrdinal α := hκCard.1.mem hακ
  -- Replace `α` by `α' = max(α, ℵ₁^M) ∈ κ`.
  obtain ⟨α', hα'κ, hα'M, hα'Ord, h1Subα', hinj'⟩ :
      ∃ α' ∈ κ, α' ∈ M.carrier ∧ ZFSet.IsOrdinal α' ∧ aleph1In M.carrier ⊆ α' ∧
        HasInjectionIn MG κ α' := by
    rcases ZFSet.IsOrdinal.mem_trichotomous hαOrd (isOrdinal_aleph1In (M := M.carrier)) with
      hlt | rfl | hgt
    · have hSub : α ⊆ aleph1In M.carrier := (isOrdinal_aleph1In (M := M.carrier)).isTransitive _ hlt
      exact ⟨aleph1In M.carrier,
        h2Sub (mem_cardSuccIn_of_isOrdinal h1M (isOrdinal_aleph1In (M := M.carrier))),
        h1M, isOrdinal_aleph1In (M := M.carrier), fun _ h => h,
        hasInjectionIn_trans hκMG (subset_genericExtension poset hG.one_mem hαM) h1MG hinj
          (hasInjectionIn_of_subset (subset_genericExtension poset hG.one_mem hαM) hSub)⟩
    · exact ⟨aleph1In M.carrier,
        h2Sub (mem_cardSuccIn_of_isOrdinal h1M (isOrdinal_aleph1In (M := M.carrier))),
        h1M, isOrdinal_aleph1In (M := M.carrier), fun _ h => h, hinj⟩
    · exact ⟨α, hακ, hαM, hαOrd, hαOrd.isTransitive _ hgt, hinj⟩
  -- Pick the least ordinal `μ ≤ α'` with `HasInjectionIn M α' μ`; `μ` is a cardinal `≥ ℵ₁^M`.
  let S : Set Ordinal.{u} :=
    { γ | ∃ μ ∈ M.carrier, γ = μ.rank ∧ ZFSet.IsOrdinal μ ∧ μ ⊆ α' ∧
        HasInjectionIn M.carrier α' μ }
  have hSne : S.Nonempty := ⟨α'.rank, α', hα'M, rfl, hα'Ord, fun _ h => h, hasInjectionIn_refl hα'M⟩
  obtain ⟨μ, hμM, hμr, hμOrd, hμSub, hα'Toμ⟩ :=
    WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S hSne
  have hμCard : IsCardinalIn M.carrier μ := ⟨hμOrd, fun β hβμ hμToβ =>
    WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) S
      ⟨β, TransitiveModel.trans hμM hβμ, rfl, hμOrd.mem hβμ,
        fun z hz => hμSub (hμOrd.isTransitive _ hβμ hz),
        hasInjectionIn_trans hα'M hμM (TransitiveModel.trans hμM hβμ) hα'Toμ hμToβ⟩
      (hμr ▸ ZFSet.rank_lt_of_mem hβμ)⟩
  have hμκ : μ ∈ κ := by
    rcases ZFSet.IsOrdinal.mem_trichotomous hμOrd hα'Ord with hlt | rfl | hgt
    · exact hκCard.1.isTransitive _ hα'κ hlt
    · exact hα'κ
    · exact (ZFSet.mem_irrefl _ (hμSub hgt)).elim
  have h1Subμ : aleph1In M.carrier ⊆ μ := by
    rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph1In (M := M.carrier)) hμOrd with
      hlt | heq | hgt
    · exact hμOrd.isTransitive _ hlt
    · rw [heq]
    · exfalso
      exact (isCardinalIn_aleph1In (M := M.carrier)).2 μ hgt
        (hasInjectionIn_trans h1M hα'M hμM (hasInjectionIn_of_subset h1M h1Subα') hα'Toμ)
  have hμMG : μ ∈ MG := subset_genericExtension poset hG.one_mem hμM
  have hκToμ : HasInjectionIn MG κ μ :=
    hasInjectionIn_trans hκMG (subset_genericExtension poset hG.one_mem hα'M) hμMG hinj'
      (let ⟨f, hfM, hfI⟩ := hα'Toμ; ⟨f, subset_genericExtension poset hG.one_mem hfM, hfI⟩)
  obtain ⟨g, hgMG, hgFunc, hgSurj⟩ := hasSurjectionIn_of_hasInjectionIn hκMG hμMG hμκ hκToμ
  obtain ⟨F, hFM, hFFn, hFdom, hF1, hFcov⟩ :=
    aleph2CC_approx M poset hcc hG hμM hκM hgMG hgFunc
  have hκSub : κ ⊆ ZFSet.sUnion (ran F) := fun β hβ => by
    obtain ⟨ξ, hξμ, hξβ⟩ := hgSurj β hβ
    have hβEq : β = apply g ξ := (apply_eq_of_mem (isFunction_of_isFunc hgFunc) hξβ).symm
    exact ZFSet.mem_sUnion.mpr ⟨apply F ξ,
      mem_ran.mpr ⟨ξ, pair_apply_mem hFFn (hFdom ▸ hξμ)⟩, hβEq ▸ hFcov ξ hξμ⟩
  have hUProd :
      HasInjectionIn M.carrier (ZFSet.sUnion (ran F)) (ZFSet.prod μ (aleph1In M.carrier)) :=
    hasInjectionIn_sUnion_of_indexed_aleph1 hμM hFM hFFn hFdom fun ξ hξ => (hF1 ξ hξ).2
  have hProdμ : HasInjectionIn M.carrier (ZFSet.prod μ (aleph1In M.carrier)) μ :=
    hasInjectionIn_trans (TransitiveModel.prod_mem hμM h1M) (TransitiveModel.prod_mem hμM hμM) hμM
      (hasInjectionIn_prod_map hμM h1M hμM hμM (hasInjectionIn_refl hμM)
        (hasInjectionIn_of_subset h1M h1Subμ))
      (hasInjectionIn_card_prod_self hμM hμCard
        (fun z hz => h1Subμ (omega_subset_alephNatIn (M := M.carrier) 1 hz)))
  exact hκCard.2 μ hμκ (hasInjectionIn_trans hκM (TransitiveModel.sUnion_mem (ran_mem hFM)) hμM
    (hasInjectionIn_of_subset hκM hκSub)
    (hasInjectionIn_trans (TransitiveModel.sUnion_mem (ran_mem hFM))
      (TransitiveModel.prod_mem hμM h1M) hμM hUProd hProdμ))

/-- Countably closed + `ℵ₂`-cc forcing preserves `cardSuccIn M κ` for any cardinal `κ ≥ ℵ₁^M`. -/
theorem aleph2CC_and_countablyClosed_preserves_cardSuccIn (M : CTM.{u})
    (poset : ForcingPoset M.carrier) (_hClosed : IsCountablyClosedIn M.carrier poset)
    (hcc : HasAleph2CC M.carrier poset) {G : Set ZFSet.{u}} (hG : IsGeneric poset G)
    {κ : ZFSet.{u}} (hκM : κ ∈ M.carrier) (hκCard : IsCardinalIn M.carrier κ)
    (h1Sub : aleph1In M.carrier ⊆ κ) :
    cardSuccIn (M.extend poset hG).carrier κ = cardSuccIn M.carrier κ := by
  let MG := (M.extend poset hG).carrier
  have : TransitiveModel M.carrier := M.model
  have : TransitiveModel MG := (M.extend poset hG).model
  have hκMG : κ ∈ MG := subset_genericExtension poset hG.one_mem hκM
  have h2Sub : aleph2In M.carrier ⊆ cardSuccIn M.carrier κ := by
    rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_cardSuccIn (M := M.carrier) aleph1In_mem)
        (isOrdinal_cardSuccIn (M := M.carrier) hκM) with hlt | heq | hgt
    · exact (isOrdinal_cardSuccIn hκM).isTransitive _ hlt
    · change cardSuccIn M.carrier (aleph1In M.carrier) ⊆ cardSuccIn M.carrier κ; rw [heq]
    · exfalso
      have hInj := hasInjectionIn_of_mem_cardSuccIn (M := M.carrier) aleph1In_mem hgt
      exact not_hasInjectionIn_cardSuccIn (M := M.carrier) hκM
        (hasInjectionIn_trans (cardSuccIn_mem hκM) aleph1In_mem hκM hInj
          (hasInjectionIn_of_subset aleph1In_mem h1Sub))
  have hSuccCard := aleph2CC_preserves_cardinals_ge_aleph2 M poset hcc hG (cardSuccIn_mem hκM)
    (isCardinalIn_cardSuccIn hκM) h2Sub
  rcases ZFSet.IsOrdinal.mem_trichotomous
      (isOrdinal_cardSuccIn (M := MG) hκMG) (isOrdinal_cardSuccIn (M := M.carrier) hκM) with
    hlt | heq | hgt
  · exfalso
    obtain ⟨f, hfM, hfI⟩ := hasInjectionIn_of_mem_cardSuccIn (M := M.carrier) hκM hlt
    exact not_hasInjectionIn_cardSuccIn (M := MG) hκMG
      ⟨f, subset_genericExtension poset hG.one_mem hfM, hfI⟩
  · exact heq
  · exfalso
    exact hSuccCard.2 κ (mem_cardSuccIn_of_isOrdinal hκM hκCard.1)
      (hasInjectionIn_of_mem_cardSuccIn (M := MG) hκMG hgt)

/-- Countably closed + `ℵ₂`-cc forcing preserves `alephNatIn M n` for all `n : ℕ`. -/
theorem aleph2CC_and_countablyClosed_preserves_alephNat (M : CTM.{u})
    (poset : ForcingPoset M.carrier) (hClosed : IsCountablyClosedIn M.carrier poset)
    (hcc : HasAleph2CC M.carrier poset) {G : Set ZFSet.{u}} (hG : IsGeneric poset G) (n : ℕ) :
    alephNatIn (M.extend poset hG).carrier n = alephNatIn M.carrier n := by
  induction n with
  | zero => rfl
  | succ k ih =>
    cases k with
    | zero => exact countablyClosed_aleph1In_eq M poset hClosed hG
    | succ m =>
      have : TransitiveModel M.carrier := M.model
      change cardSuccIn (M.extend poset hG).carrier
          (alephNatIn (M.extend poset hG).carrier (m + 1)) =
        cardSuccIn M.carrier (alephNatIn M.carrier (m + 1))
      rw [ih]
      have h1Sub : aleph1In M.carrier ⊆ alephNatIn M.carrier (m + 1) := by
        clear ih
        induction m with
        | zero => exact fun _ h => h
        | succ r ihr =>
          exact fun z hz => (isOrdinal_alephNatIn (M := M.carrier) (r + 2)).isTransitive _
            (mem_cardSuccIn_of_isOrdinal (alephNatIn_mem (M := M.carrier) (r + 1))
              (isOrdinal_alephNatIn (M := M.carrier) (r + 1))) (ihr hz)
      exact aleph2CC_and_countablyClosed_preserves_cardSuccIn M poset hClosed hcc hG
        (alephNatIn_mem (m + 1)) (isCardinalIn_alephNatIn (m + 1)) h1Sub

/-- Countably closed + `ℵ₂`-cc forcing preserves `alephOmegaIn M`. -/
theorem aleph2CC_and_countablyClosed_preserves_alephOmega (M : CTM.{u})
    (poset : ForcingPoset M.carrier) (hClosed : IsCountablyClosedIn M.carrier poset)
    (hcc : HasAleph2CC M.carrier poset) {G : Set ZFSet.{u}} (hG : IsGeneric poset G) :
    alephOmegaIn (M.extend poset hG).carrier = alephOmegaIn M.carrier := by
  have : TransitiveModel M.carrier := M.model
  have : TransitiveModel (M.extend poset hG).carrier := (M.extend poset hG).model
  ext x; rw [mem_alephOmegaIn_iff, mem_alephOmegaIn_iff]
  exact exists_congr fun n => by
    rw [aleph2CC_and_countablyClosed_preserves_alephNat M poset hClosed hcc hG n]

end Aleph2CCPreservation

section Labels

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- Let each member of `X` be related to some condition, and let members of `X` related to
compatible conditions be equal. If the poset has the `ℵ₂`-chain condition, then `X` has size at most
`ℵ₁`. -/
theorem Singular.bound_by_cc (poset : ForcingPoset M) (cc : HasAleph2CC M poset)
    {X : ZFSet.{u}} (hx : X ∈ M) {R : ZFSet.{u} → ZFSet.{u} → Prop}
    (hr : Definable2 M R) (hex : ∀ x ∈ X, ∃ p ∈ poset.P, R x p)
    (uniq : ∀ x ∈ X, ∀ y ∈ X, ∀ p ∈ poset.P, ∀ q ∈ poset.P,
      R x p → R y q → poset.Compat p q → x = y) :
    HasInjectionIn M X (aleph1In M) := by
  obtain ⟨g, hg, hf, hs⟩ := Singular.select_rel hx poset.P_mem hr hex
  have fn := isFunction_of_isFunc hf
  have hcomp {x y p q} (h : ZFSet.pair x p ∈ g) (h' : ZFSet.pair y q ∈ g) :
      poset.Compat p q → x = y := by
    obtain ⟨hx, hp⟩ := ZFSet.pair_mem_prod.mp (hf.1 h)
    obtain ⟨hy, hq⟩ := ZFSet.pair_mem_prod.mp (hf.1 h')
    exact uniq x hx y hy p hp q hq (hs _ _ h) (hs _ _ h')
  have hi : IsInjection X (ran g) g := by
    refine ⟨?_, fun x _ y _ p _ h h' ↦ hcomp h h' ?_⟩
    · rw [← dom_eq_of_isFunc hf]
      exact fn.isFunc_dom_ran
    · have hp := (ZFSet.pair_mem_prod.mp (hf.1 h)).2
      exact ⟨p, hp, poset.le_refl _ hp, poset.le_refl _ hp⟩
  have ha : poset.IsAntichain (ran g) := by
    constructor
    · intro p hp
      obtain ⟨x, h⟩ := mem_ran.mp hp
      exact (ZFSet.pair_mem_prod.mp (hf.1 h)).2
    intro p hp q hq hne hc
    obtain ⟨x, h⟩ := mem_ran.mp hp
    obtain ⟨y, h'⟩ := mem_ran.mp hq
    rw [← hcomp h h' hc] at h'
    exact hne (fn.2 x p q h h')
  exact hasInjectionIn_trans hx (ran_mem hg) aleph1In_mem ⟨g, hg, hi⟩
    (cc (ran g) (ran_mem hg) ha)

end Labels

end

end TopologyByExample.Forcing
