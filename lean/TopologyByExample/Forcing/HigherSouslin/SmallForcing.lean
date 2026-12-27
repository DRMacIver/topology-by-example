/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.RegularPowers
public import TopologyByExample.Forcing.Constructible.Consequences
public import TopologyByExample.Forcing.HigherSouslin.Sentence
public import TopologyByExample.Forcing.Preservation.PowerSetNames
public import TopologyByExample.Forcing.Sentences.BlocksReals
public import TopologyByExample.Forcing.Sentences.Cardinals
import Mathlib.Tactic.Lemma

/-!
# Small forcings and higher Souslin trees

A forcing of size at most `λ` preserves the cardinals above `λ` and the `κ⁺`-Souslin trees for
`κ ≥ λ`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

section

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- Given a name `τ` whose evaluation `val G τ` is a function `A → B` (with `A, B ∈ M`) and a
condition `p₀ ∈ G`, construct in `M` a function `h : A → P × B` choosing for each `ξ ∈ A` a pair
`(p, y) ∈ P × B` with `p ≤ p₀` and `ForcesMem poset p (check (ξ, y)) τ`. -/
private lemma exists_forced_pair_selector (M : CTM.{u}) (poset : ForcingPoset M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric poset G)
    {A B τ p₀ : ZFSet.{u}} (hAM : A ∈ M.carrier) (hBM : B ∈ M.carrier)
    (hτM : τ ∈ M.carrier) (hτName : IsName poset.P τ)
    (hp₀G : p₀ ∈ G) (hfFunc : ZFSet.IsFunc A B (val G τ)) :
    ∃ h ∈ M.carrier, ZFSet.IsFunc A (ZFSet.prod poset.P B) h ∧
      ∀ ξ ∈ A, ∀ pr ∈ ZFSet.prod poset.P B, ZFSet.pair ξ pr ∈ h →
        ∃ p ∈ poset.P, ∃ y ∈ B, pr = ZFSet.pair p y ∧ poset.Le p p₀ ∧
          ForcesMem poset p (check poset.one (ZFSet.pair ξ y)) τ := by
  have : TransitiveModel M.carrier := M.model
  have hT := TransitiveModel.trans (M := M.carrier)
  have hNe := TransitiveModel.nonempty (M := M.carrier)
  have hp₀P : p₀ ∈ poset.P := hG.subset hp₀G
  have hp₀M : p₀ ∈ M.carrier := hT poset.P_mem hp₀P
  let PB := ZFSet.prod poset.P B
  have hPBM : PB ∈ M.carrier := TransitiveModel.prod_mem poset.P_mem hBM
  obtain ⟨θ, hθM, hθOrd, W, hWM, hWFunc, hWSurj⟩ := TransitiveModel.choice hPBM
  have hFPM := definable3_forcesCheckPairMem poset hτM
  have hLe : DefinablePred M.carrier (fun ρ => poset.Le (ρ 0) p₀) :=
    ((Delta0Pred.pair_mem_const hT hNe poset.le_mem 0 1).toDefinable.reindex
      (fun | 0 => 1 | 1 => 0 | n => n)).spec hp₀M |>.of_iff fun _ _ => by
      simp only [Function.comp_apply, envCons_zero, envCons_succ, ForcingPoset.Le]
  have hG2 : Definable2 M.carrier (fun ξ pr =>
      ∃ p ∈ poset.P, ∃ y ∈ B, pr = ZFSet.pair p y ∧ poset.Le p p₀ ∧
        ForcesMem poset p (check poset.one (ZFSet.pair ξ y)) τ) :=
    (DefinablePred.bex_const hT poset.P_mem
      (DefinablePred.bex_const hT hBM
        ((Delta0Pred.isPair hT hNe 1 0 3).toDefinable.and
          ((hLe.reindex (fun | 0 => 1 | n => n)).and
            (hFPM.reindex (fun | 0 => 1 | 1 => 2 | 2 => 0 | n => n)))))).of_iff fun _ _ => by
      simp only [Function.comp_apply, envCons_zero, envCons_succ]
  let h := ZFSet.sep (fun z =>
      ∃ ξ ∈ A, ∃ pr ∈ PB, z = ZFSet.pair ξ pr ∧
        ∃ ι ∈ θ, ZFSet.pair ι pr ∈ W ∧
          (∃ p ∈ poset.P, ∃ y ∈ B, pr = ZFSet.pair p y ∧ poset.Le p p₀ ∧
            ForcesMem poset p (check poset.one (ZFSet.pair ξ y)) τ) ∧
          ∀ ι' ∈ ι, ∀ pr' ∈ PB, ZFSet.pair ι' pr' ∈ W →
            ¬ (∃ p ∈ poset.P, ∃ y ∈ B, pr' = ZFSet.pair p y ∧ poset.Le p p₀ ∧
              ForcesMem poset p (check poset.one (ZFSet.pair ξ y)) τ))
    (ZFSet.prod A PB)
  have hhM : h ∈ M.carrier := by
    have hD1 : Definable1 M.carrier (fun z =>
        ∃ ξ ∈ A, ∃ pr ∈ PB, z = ZFSet.pair ξ pr ∧
          ∃ ι ∈ θ, ZFSet.pair ι pr ∈ W ∧
            (∃ p ∈ poset.P, ∃ y ∈ B, pr = ZFSet.pair p y ∧ poset.Le p p₀ ∧
              ForcesMem poset p (check poset.one (ZFSet.pair ξ y)) τ) ∧
            ∀ ι' ∈ ι, ∀ pr' ∈ PB, ZFSet.pair ι' pr' ∈ W →
              ¬ (∃ p ∈ poset.P, ∃ y ∈ B, pr' = ZFSet.pair p y ∧ poset.Le p p₀ ∧
                ForcesMem poset p (check poset.one (ZFSet.pair ξ y)) τ)) :=
      (DefinablePred.bex_const hT hAM
        (DefinablePred.bex_const hT hPBM
          ((Delta0Pred.isPair hT hNe 1 0 2).toDefinable.and
            (DefinablePred.bex_const hT hθM
              ((Delta0Pred.pair_mem_const hT hNe hWM 0 1).toDefinable.and
                ((hG2.reindex (fun | 0 => 2 | 1 => 1 | n => n)).and
                  (DefinablePred.ball hT 0
                    (DefinablePred.ball_const hT hPBM
                      ((Delta0Pred.pair_mem_const hT hNe hWM 1 0).toDefinable.imp
                        (hG2.reindex (fun | 0 => 4 | 1 => 0 | n => n)).not))))))))).of_iff
        fun _ _ => by simp only [Function.comp_apply, envCons_zero, envCons_succ]
    exact TransitiveModel.sep_mem_of_definable hD1 (TransitiveModel.prod_mem hAM hPBM)
  have hExGood : ∀ ξ ∈ A, ∃ pr ∈ PB, ∃ p ∈ poset.P, ∃ y ∈ B, pr = ZFSet.pair p y ∧
      poset.Le p p₀ ∧ ForcesMem poset p (check poset.one (ZFSet.pair ξ y)) τ := by
    intro ξ hξ
    obtain ⟨y, hξy, _⟩ := hfFunc.2 ξ hξ
    have hyB : y ∈ B := (ZFSet.pair_mem_prod.mp (hfFunc.1 hξy)).2
    have hprM : ZFSet.pair ξ y ∈ M.carrier :=
      TransitiveModel.pair_mem (hT hAM hξ) (hT hBM hyB)
    have hValMem : val G (check poset.one (ZFSet.pair ξ y)) ∈ val G τ := by
      rw [val_check hG.one_mem]; exact hξy
    obtain ⟨q, hqG, hqF⟩ := (truth_mem hG (check_mem poset.one_mem hprM) hτM
      (isName_check poset.one_mem_P _) hτName).mp hValMem
    obtain ⟨p, hpP, hpq, hpp₀⟩ := hG.compat hqG hp₀G
    exact ⟨ZFSet.pair p y, ZFSet.pair_mem_prod.mpr ⟨hpP, hyB⟩, p, hpP, y, hyB, rfl, hpp₀,
      hqF.mono hpq⟩
  refine ⟨h, hhM, ⟨ZFSet.sep_subset, fun ξ hξ => ?_⟩, fun ξ _ pr _ hmem => ?_⟩
  · obtain ⟨pr₀, hpr₀PB, hGood₀⟩ := hExGood ξ hξ
    obtain ⟨ι₀, hι₀θ, hι₀pr₀⟩ := hWSurj pr₀ hpr₀PB
    let S : Set ZFSet.{u} := {ι | ι ∈ θ ∧ ∃ pr ∈ PB, ZFSet.pair ι pr ∈ W ∧
      ∃ p ∈ poset.P, ∃ y ∈ B, pr = ZFSet.pair p y ∧ poset.Le p p₀ ∧
        ForcesMem poset p (check poset.one (ZFSet.pair ξ y)) τ}
    have hSne : S.Nonempty := ⟨ι₀, hι₀θ, pr₀, hpr₀PB, hι₀pr₀, hGood₀⟩
    let ι := ZFSet.mem_wf.min S hSne
    obtain ⟨hιθ, pr, hprPB, hιpr, hGood⟩ := ZFSet.mem_wf.min_mem S hSne
    have hMin : ∀ ι' ∈ ι, ∀ pr' ∈ PB, ZFSet.pair ι' pr' ∈ W →
        ¬ (∃ p ∈ poset.P, ∃ y ∈ B, pr' = ZFSet.pair p y ∧ poset.Le p p₀ ∧
          ForcesMem poset p (check poset.one (ZFSet.pair ξ y)) τ) :=
      fun ι' hι' pr' hpr' hW' hG' =>
        ZFSet.mem_wf.not_lt_min S ⟨hθOrd.isTransitive _ hιθ hι', pr', hpr', hW', hG'⟩ hι'
    refine ⟨pr, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, hprPB⟩,
      ξ, hξ, pr, hprPB, rfl, ι, hιθ, hιpr, hGood, hMin⟩, fun pr' hpr' => ?_⟩
    obtain ⟨_, _, _, _, _, hp', ι', hι'θ, hι'pr', hGood', hMin'⟩ := ZFSet.mem_sep.mp hpr'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
    have hιEq : ι' = ι := by
      rcases ZFSet.IsOrdinal.mem_trichotomous (hθOrd.mem hι'θ) (hθOrd.mem hιθ) with
        hlt | heq | hgt
      · exact (hMin ι' hlt pr'
          (ZFSet.pair_mem_prod.mp (ZFSet.sep_subset hpr')).2 hι'pr' hGood').elim
      · exact heq
      · exact (hMin' ι hgt pr hprPB hιpr hGood).elim
    exact (isFunction_of_isFunc hWFunc).2 ι pr' pr (hιEq ▸ hι'pr') hιpr
  · obtain ⟨_, _, _, _, _, hp', _, _, _, hGood, _⟩ := ZFSet.mem_sep.mp hmem
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
    exact hGood

/-- Any forcing poset `poset` in `M` with `|poset.P| ≤ μ` (for an infinite cardinal `μ` in `M`)
preserves every cardinal `lam > μ` of `M`. -/
theorem small_poset_preserves_cardinals_gt (M : CTM.{u}) (poset : ForcingPoset M.carrier)
    {μ : ZFSet.{u}} (hμM : μ ∈ M.carrier) (hμCard : IsCardinalIn M.carrier μ)
    (hWμ : ZFSet.omega.{u} ⊆ μ) (hPμ : HasInjectionIn M.carrier poset.P μ)
    {G : Set ZFSet.{u}} (hG : IsGeneric poset G)
    {lam : ZFSet.{u}} (hlamM : lam ∈ M.carrier) (hlamCard : IsCardinalIn M.carrier lam)
    (hμlt : μ ∈ lam) :
    IsCardinalIn (M.extend poset hG).carrier lam := by
  let MG := (M.extend poset hG).carrier
  have : TransitiveModel M.carrier := M.model
  have : TransitiveModel MG := (M.extend poset hG).model
  have hSub : M.carrier ⊆ MG := subset_genericExtension poset hG.one_mem
  have hT := TransitiveModel.trans (M := M.carrier)
  refine ⟨hlamCard.1, fun α hαlam ⟨f, hfMG, hfInj⟩ => ?_⟩
  have hαM : α ∈ M.carrier := hT hlamM hαlam
  have hfMG' : f ∈ MG := hfMG
  obtain ⟨τ, hτM, hτName, hvalτ⟩ := hfMG
  have hInjForm : ∃ p₀ ∈ G, ∀ {G' : Set ZFSet.{u}}, IsGeneric poset G' → p₀ ∈ G' →
      IsInjection lam α (val G' τ) := by
    let φ : ZFFormula :=
      ZFFormula.and (isFunc 0 1 2)
        (ball 0 (ball 1 (ball 3
          ((ZFFormula.and (pairMemF 2 0 5) (pairMemF 1 0 5)).imp (.eq 2 1)))))
    have hReal : ∀ {N : Set ZFSet.{u}} [TransitiveModel N] {ρ : ℕ → ZFSet.{u}},
        ρ 0 ∈ N → ρ 1 ∈ N → ρ 2 ∈ N → (Realize N φ ρ ↔ IsInjection (ρ 0) (ρ 1) (ρ 2)) := by
      intro N _ ρ h0 h1 h2
      have hTN := TransitiveModel.trans (M := N)
      dsimp only [φ]
      rw [realize_and, realize_isFunc hTN h0 h1 h2,
        realize_ball_of_transitive hTN h0, IsInjection]
      refine and_congr_right fun _ => forall_congr' fun x₁ => imp_congr_right fun _ => ?_
      rw [realize_ball_of_transitive hTN (by simpa only [envCons_succ] using h0)]
      refine forall_congr' fun x₂ => imp_congr_right fun _ => ?_
      rw [realize_ball_of_transitive hTN (by simpa only [envCons_succ] using h1)]
      refine forall_congr' fun y => imp_congr_right fun _ => ?_
      rw [realize_imp, realize_and, realize_pairMemF (by simpa only [envCons_succ] using h2),
        realize_pairMemF (by simpa only [envCons_succ] using h2), realize_eq]
      simp only [envCons_zero, envCons_succ, and_imp]
    let σ : ℕ → ZFSet.{u} := fun
      | 0 => check poset.one lam
      | 1 => check poset.one α
      | 2 => τ
      | _ => ∅
    have hσM : ∀ i, σ i ∈ M.carrier := fun i => by
      rcases i with _ | _ | _ | _ <;>
        first | exact check_mem poset.one_mem hlamM | exact check_mem poset.one_mem hαM
              | exact hτM | exact TransitiveModel.empty_mem M.carrier
    have hσName : ∀ i, IsName poset.P (σ i) := fun i => by
      rcases i with _ | _ | _ | _ <;>
        first | exact isName_check poset.one_mem_P _ | exact hτName
              | exact isName_empty poset.P
    have hEval : Realize MG φ (val G ∘ σ) := by
      rw [hReal (by simp [σ, val_check hG.one_mem, hSub hlamM])
        (by simp [σ, val_check hG.one_mem, hSub hαM]) (by simpa [σ, hvalτ] using hfMG')]
      simpa [σ, val_check hG.one_mem, hvalτ] using hfInj
    obtain ⟨p₀, hp₀G, hp₀F⟩ := (truth_lemma hG φ hσM hσName).mp hEval
    refine ⟨p₀, hp₀G, fun {G'} hG' hp₀G' => ?_⟩
    have hEval' : Realize (M.extend poset hG').carrier φ (val G' ∘ σ) :=
      (truth_lemma hG' φ hσM hσName).mpr ⟨p₀, hp₀G', hp₀F⟩
    have : TransitiveModel (M.extend poset hG').carrier := (M.extend poset hG').model
    have hSub' : M.carrier ⊆ (M.extend poset hG').carrier :=
      subset_genericExtension poset hG'.one_mem
    have hτG' : val G' τ ∈ (M.extend poset hG').carrier := ⟨τ, hτM, hτName, rfl⟩
    rw [hReal (by simp [σ, val_check hG'.one_mem, hSub' hlamM])
      (by simp [σ, val_check hG'.one_mem, hSub' hαM]) (by simpa [σ] using hτG')] at hEval'
    simpa [σ, val_check hG'.one_mem] using hEval'
  obtain ⟨p₀, hp₀G, hp₀Inj⟩ := hInjForm
  have hp₀P : p₀ ∈ poset.P := hG.subset hp₀G
  let PA := ZFSet.prod poset.P α
  have hPAM : PA ∈ M.carrier := TransitiveModel.prod_mem poset.P_mem hαM
  obtain ⟨h, hhM, hhFunc, hhSpec⟩ := exists_forced_pair_selector M poset hG hlamM hαM
    hτM hτName hp₀G (hvalτ ▸ hfInj.1)
  have hhInj : IsInjection lam PA h := by
    refine ⟨hhFunc, fun ξ₁ hξ₁ ξ₂ hξ₂ pr hpr h1 h2 => ?_⟩
    obtain ⟨p, hpP, y, hyα, rfl, hpp₀, hpF1⟩ := hhSpec ξ₁ hξ₁ pr hpr h1
    obtain ⟨p', _, y', _, hpeq, _, hpF2⟩ := hhSpec ξ₂ hξ₂ (ZFSet.pair p y) hpr h2
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpeq
    obtain ⟨G', hG', hpG'⟩ := exists_generic M poset hpP
    have hInjG' := hp₀Inj hG' (hG'.upward hpG' hp₀P hpp₀)
    have hpr1M := TransitiveModel.pair_mem (hT hlamM hξ₁) (hT hαM hyα)
    have hpr2M := TransitiveModel.pair_mem (hT hlamM hξ₂) (hT hαM hyα)
    have hm1 : ZFSet.pair ξ₁ y ∈ val G' τ := by
      rw [← val_check hG'.one_mem (x := ZFSet.pair ξ₁ y)]
      exact (truth_mem hG' (check_mem poset.one_mem hpr1M) hτM
        (isName_check poset.one_mem_P _) hτName).mpr ⟨p, hpG', hpF1⟩
    have hm2 : ZFSet.pair ξ₂ y ∈ val G' τ := by
      rw [← val_check hG'.one_mem (x := ZFSet.pair ξ₂ y)]
      exact (truth_mem hG' (check_mem poset.one_mem hpr2M) hτM
        (isName_check poset.one_mem_P _) hτName).mpr ⟨p, hpG', hpF2⟩
    exact hInjG'.2 ξ₁ hξ₁ ξ₂ hξ₂ y hyα hm1 hm2
  let γ := μ ∪ α
  have hγM : γ ∈ M.carrier := TransitiveModel.union_mem hμM hαM
  have hγlam : γ ∈ lam := union_mem_of_isOrdinal hlamCard.1 hμlt hαlam
  let ν := cardIn M.carrier γ
  have hνM : ν ∈ M.carrier := cardIn_mem hγM
  have hνCard : IsCardinalIn M.carrier ν := isCardinalIn_cardIn hγM
  have hνlam : ν ∈ lam :=
    (cardIn_mem_iff hγM hlamM hlamCard.1).mpr ⟨γ, hγlam, hasInjectionIn_refl hγM⟩
  have hWν : ZFSet.omega.{u} ⊆ ν := by
    have hμSubγ : μ ⊆ γ := fun z hz => ZFSet.mem_union.mpr (Or.inl hz)
    have hμν : HasInjectionIn M.carrier μ ν :=
      hasInjectionIn_trans hμM hγM hνM (hasInjectionIn_of_subset hμM hμSubγ)
        (hasInjectionIn_cardIn hγM)
    rcases ZFSet.IsOrdinal.mem_trichotomous hμCard.1 hνCard.1 with hlt | heq | hgt
    · exact fun z hz => hνCard.1.isTransitive _ hlt (hWμ hz)
    · exact heq ▸ hWμ
    · exact (hμCard.2 ν hgt hμν).elim
  have hPAν : HasInjectionIn M.carrier PA ν :=
    hasInjectionIn_trans hPAM (TransitiveModel.prod_mem hνM hνM) hνM
      (hasInjectionIn_prod_map poset.P_mem hαM hνM hνM
        (hasInjectionIn_trans poset.P_mem hμM hνM hPμ
          (hasInjectionIn_trans hμM hγM hνM
            (hasInjectionIn_of_subset hμM fun z hz => ZFSet.mem_union.mpr (Or.inl hz))
            (hasInjectionIn_cardIn hγM)))
        (hasInjectionIn_trans hαM hγM hνM
          (hasInjectionIn_of_subset hαM fun z hz => ZFSet.mem_union.mpr (Or.inr hz))
          (hasInjectionIn_cardIn hγM)))
      (hasInjectionIn_card_prod_self hνM hνCard hWν)
  exact hlamCard.2 ν hνlam (hasInjectionIn_trans hlamM hPAM hνM ⟨h, hhM, hhInj⟩ hPAν)

/-- Extract a condition `p₀ ∈ G` forcing that `val G' τ` is an injection `lamp → S` with pairwise
incomparable range. -/
private lemma exists_p0_forces_antichain_inj (M : CTM.{u}) (poset : ForcingPoset M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric poset G)
    {lamp S τ : ZFSet.{u}} (hlampM : lamp ∈ M.carrier) (hSM : S ∈ M.carrier)
    (hτM : τ ∈ M.carrier) (hτName : IsName poset.P τ)
    (hfS : IsInjection lamp S (val G τ) ∧
      ∀ ξ₁ ∈ lamp, ∀ ξ₂ ∈ lamp, ξ₁ ≠ ξ₂ →
        ∀ s₁ ∈ S, ∀ s₂ ∈ S, ZFSet.pair ξ₁ s₁ ∈ val G τ → ZFSet.pair ξ₂ s₂ ∈ val G τ →
          ¬ s₁ ⊆ s₂) :
    ∃ p₀ ∈ G, ∀ {G' : Set ZFSet.{u}}, IsGeneric poset G' → p₀ ∈ G' →
      IsInjection lamp S (val G' τ) ∧
      ∀ ξ₁ ∈ lamp, ∀ ξ₂ ∈ lamp, ξ₁ ≠ ξ₂ →
        ∀ s₁ ∈ S, ∀ s₂ ∈ S, ZFSet.pair ξ₁ s₁ ∈ val G' τ → ZFSet.pair ξ₂ s₂ ∈ val G' τ →
          ¬ s₁ ⊆ s₂ := by
  let MG := (M.extend poset hG).carrier
  have : TransitiveModel M.carrier := M.model
  have : TransitiveModel MG := (M.extend poset hG).model
  have hSub : M.carrier ⊆ MG := subset_genericExtension poset hG.one_mem
  let φ : ZFFormula :=
    ZFFormula.and (ZFFormula.and (isFunc 0 1 2)
      (ball 0 (ball 1 (ball 3
        ((ZFFormula.and (pairMemF 2 0 5) (pairMemF 1 0 5)).imp (.eq 2 1))))))
      (ball 0 (ball 1 ((ZFFormula.not (.eq 1 0)).imp
        (ball 3 (ball 4 ((ZFFormula.and (pairMemF 3 1 6) (pairMemF 2 0 6)).imp
          (ZFFormula.not (subset 1 0))))))))
  have hReal : ∀ {N : Set ZFSet.{u}} [TransitiveModel N] {ρ : ℕ → ZFSet.{u}},
      ρ 0 ∈ N → ρ 1 ∈ N → ρ 2 ∈ N →
      (Realize N φ ρ ↔ IsInjection (ρ 0) (ρ 1) (ρ 2) ∧
        ∀ ξ₁ ∈ ρ 0, ∀ ξ₂ ∈ ρ 0, ξ₁ ≠ ξ₂ →
          ∀ s₁ ∈ ρ 1, ∀ s₂ ∈ ρ 1, ZFSet.pair ξ₁ s₁ ∈ ρ 2 → ZFSet.pair ξ₂ s₂ ∈ ρ 2 →
            ¬ s₁ ⊆ s₂) := by
    intro N _ ρ h0 h1 h2
    have hTN := TransitiveModel.trans (M := N)
    dsimp only [φ]
    rw [realize_and, realize_and, realize_isFunc hTN h0 h1 h2,
      realize_ball_of_transitive hTN h0, realize_ball_of_transitive hTN h0, IsInjection]
    refine and_congr (and_congr_right fun _ => ?_) ?_
    · refine forall_congr' fun x₁ => imp_congr_right fun _ => ?_
      rw [realize_ball_of_transitive hTN (by simpa only [envCons_succ] using h0)]
      refine forall_congr' fun x₂ => imp_congr_right fun _ => ?_
      rw [realize_ball_of_transitive hTN (by simpa only [envCons_succ] using h1)]
      refine forall_congr' fun y => imp_congr_right fun _ => ?_
      rw [realize_imp, realize_and, realize_pairMemF (by simpa only [envCons_succ] using h2),
        realize_pairMemF (by simpa only [envCons_succ] using h2), realize_eq]
      simp only [envCons_zero, envCons_succ, and_imp]
    · refine forall_congr' fun ξ₁ => imp_congr_right fun _ => ?_
      rw [realize_ball_of_transitive hTN (by simpa only [envCons_succ] using h0)]
      refine forall_congr' fun ξ₂ => imp_congr_right fun _ => ?_
      rw [realize_imp, realize_not, realize_eq, realize_ball_of_transitive hTN (by simpa using h1)]
      refine imp_congr_right fun _ => forall_congr' fun s₁ => imp_congr_right fun hs₁ => ?_
      rw [realize_ball_of_transitive hTN (by simpa only [envCons_succ] using h1)]
      refine forall_congr' fun s₂ => imp_congr_right fun _ => ?_
      rw [realize_imp, realize_and, realize_pairMemF (by simpa only [envCons_succ] using h2),
        realize_pairMemF (by simpa only [envCons_succ] using h2), realize_not,
        realize_subset hTN (by simpa only [envCons_succ, envCons_zero] using hTN h1 hs₁)]
      simp only [envCons_zero, envCons_succ, and_imp]
  let σ : ℕ → ZFSet.{u} := fun
    | 0 => check poset.one lamp
    | 1 => check poset.one S
    | 2 => τ
    | _ => ∅
  have hσM : ∀ i, σ i ∈ M.carrier := fun i => by
    rcases i with _ | _ | _ | _ <;>
      first | exact check_mem poset.one_mem hlampM | exact check_mem poset.one_mem hSM
            | exact hτM | exact TransitiveModel.empty_mem M.carrier
  have hσName : ∀ i, IsName poset.P (σ i) := fun i => by
    rcases i with _ | _ | _ | _ <;>
      first | exact isName_check poset.one_mem_P _ | exact hτName | exact isName_empty poset.P
  have hτG : val G τ ∈ MG := ⟨τ, hτM, hτName, rfl⟩
  have hEval : Realize MG φ (val G ∘ σ) := by
    rw [hReal (by simp [σ, val_check hG.one_mem, hSub hlampM])
      (by simp [σ, val_check hG.one_mem, hSub hSM]) (by simpa [σ] using hτG)]
    simpa [σ, val_check hG.one_mem] using hfS
  obtain ⟨p₀, hp₀G, hp₀F⟩ := (truth_lemma hG φ hσM hσName).mp hEval
  refine ⟨p₀, hp₀G, fun {G'} hG' hp₀G' => ?_⟩
  have hEval' : Realize (M.extend poset hG').carrier φ (val G' ∘ σ) :=
    (truth_lemma hG' φ hσM hσName).mpr ⟨p₀, hp₀G', hp₀F⟩
  have : TransitiveModel (M.extend poset hG').carrier := (M.extend poset hG').model
  have hSub' : M.carrier ⊆ (M.extend poset hG').carrier :=
    subset_genericExtension poset hG'.one_mem
  have hτG' : val G' τ ∈ (M.extend poset hG').carrier := ⟨τ, hτM, hτName, rfl⟩
  rw [hReal (by simp [σ, val_check hG'.one_mem, hSub' hlampM])
    (by simp [σ, val_check hG'.one_mem, hSub' hSM]) (by simpa [σ] using hτG')] at hEval'
  simpa [σ, val_check hG'.one_mem] using hEval'

/-- Second-coordinate projection of a fiber `B ⊆ {p} × S` into `Sp = {s ∈ S | (p, s) ∈ B}`. -/
private lemma hasInjectionIn_pair_fiber {M : Set ZFSet.{u}} [TransitiveModel M]
    {p S B Sp : ZFSet.{u}} (hpM : p ∈ M) (hBM : B ∈ M) (hSpM : Sp ∈ M)
    (hBSub : ∀ pr ∈ B, ∃ s ∈ S, pr = ZFSet.pair p s)
    (hSpMem : ∀ s, s ∈ Sp ↔ s ∈ S ∧ ZFSet.pair p s ∈ B) :
    HasInjectionIn M B Sp := by
  let proj := ZFSet.sep (fun z => ∃ s ∈ Sp, z = ZFSet.pair (ZFSet.pair p s) s) (ZFSet.prod B Sp)
  have hProjM : proj ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ s ∈ ρ 1, ∃ ps ∈ ρ 2, ps = ZFSet.pair (ρ 3) s ∧ ρ 0 = ZFSet.pair ps s) :=
      PureDelta0.bex 1 (PureDelta0.bex 3
        ((PureDelta0.isPair 5 1 0).and (PureDelta0.isPair 0 1 2)))
    have hD := hRaw.toDefinable1 (M := M) [Sp, B, p] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl
      · exact hSpM
      · exact hBM
      · exact hpM)
    refine TransitiveModel.sep_mem_of_definable (hD.of_iff fun z _ => ?_)
      (TransitiveModel.prod_mem hBM hSpM)
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
    constructor
    · rintro ⟨s, hs, _, _, rfl, hz⟩; exact ⟨s, hs, hz⟩
    · rintro ⟨s, hs, hz⟩; exact ⟨s, hs, ZFSet.pair p s, (hSpMem s).mp hs |>.2, rfl, hz⟩
  refine ⟨proj, hProjM, ⟨ZFSet.sep_subset, fun pr hpr => ?_⟩, fun pr₁ _ pr₂ _ s _ h1 h2 => ?_⟩
  · obtain ⟨s, hsS, rfl⟩ := hBSub pr hpr
    have hsSp : s ∈ Sp := (hSpMem s).mpr ⟨hsS, hpr⟩
    refine ⟨s, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hpr, hsSp⟩, s, hsSp, rfl⟩,
      fun s' hs' => ?_⟩
    obtain ⟨_, _, _, hp''⟩ := ZFSet.mem_sep.mp hs'
    obtain ⟨hp1, hp2⟩ := ZFSet.pair_inj.mp hp''
    exact hp2.trans (ZFSet.pair_inj.mp hp1).2.symm
  · obtain ⟨_, s₁, _, hp1⟩ := ZFSet.mem_sep.mp h1
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1
    obtain ⟨_, s₂, _, hp2⟩ := ZFSet.mem_sep.mp h2
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2
    rfl

/-- Any forcing poset `poset` in `M` with `|poset.P| ≤ lam` (where `lam` is an infinite cardinal in
`M` and `cardSuccIn M[G] lam = cardSuccIn M lam`) preserves any normal binary `lam⁺`-Souslin tree
`S ∈ M`. -/
theorem small_poset_preserves_higherSouslinTree (M : CTM.{u}) (poset : ForcingPoset M.carrier)
    {lam S : ZFSet.{u}} (hlamM : lam ∈ M.carrier) (hlamCard : IsCardinalIn M.carrier lam)
    (hWlam : ZFSet.omega.{u} ⊆ lam) (hPlam : HasInjectionIn M.carrier poset.P lam)
    {G : Set ZFSet.{u}} (hG : IsGeneric poset G)
    (hSuccEq : cardSuccIn (M.extend poset hG).carrier lam = cardSuccIn M.carrier lam)
    (hSM : S ∈ M.carrier) (hS : IsHigherBinarySouslinTreeIn M.carrier lam S) :
    IsHigherBinarySouslinTreeIn (M.extend poset hG).carrier lam S := by
  let MG := (M.extend poset hG).carrier
  have : TransitiveModel M.carrier := M.model
  have : TransitiveModel MG := (M.extend poset hG).model
  have hSub : M.carrier ⊆ MG := subset_genericExtension poset hG.one_mem
  have hT := TransitiveModel.trans (M := M.carrier)
  let lamp := cardSuccIn M.carrier lam
  have hlampM : lamp ∈ M.carrier := cardSuccIn_mem hlamM
  obtain ⟨hNodes, hNeS, hInit, hSplit, hNorm, hAnti⟩ := hS
  refine ⟨hSuccEq ▸ hNodes, hNeS, hInit, hSplit, hSuccEq ▸ hNorm, ?_⟩
  intro A hAMG hASub hAAnti
  by_contra hNotInj
  have hLampInjA : HasInjectionIn MG lamp A := by
    have h := hasInjectionIn_cardSuccIn_of_not_hasInjectionIn (M := MG) hAMG (hSub hlamM) hNotInj
    rwa [hSuccEq] at h
  obtain ⟨f, hfMG, hfInj⟩ := hLampInjA
  have hfS : IsInjection lamp S f ∧ ∀ ξ₁ ∈ lamp, ∀ ξ₂ ∈ lamp, ξ₁ ≠ ξ₂ →
      ∀ s₁ ∈ S, ∀ s₂ ∈ S, ZFSet.pair ξ₁ s₁ ∈ f → ZFSet.pair ξ₂ s₂ ∈ f → ¬ s₁ ⊆ s₂ := by
    refine ⟨⟨⟨fun pr hpr => by
      obtain ⟨ξ, hξ, s, hs, rfl⟩ := ZFSet.mem_prod.mp (hfInj.1.1 hpr)
      exact ZFSet.pair_mem_prod.mpr ⟨hξ, hASub hs⟩, hfInj.1.2⟩,
      fun x₁ hx₁ x₂ hx₂ y _ h1 h2 =>
        hfInj.2 x₁ hx₁ x₂ hx₂ y (ZFSet.pair_mem_prod.mp (hfInj.1.1 h1)).2 h1 h2⟩,
      fun ξ₁ hξ₁ ξ₂ hξ₂ hne s₁ _ s₂ _ h1 h2 => by
        have hs₁A := (ZFSet.pair_mem_prod.mp (hfInj.1.1 h1)).2
        have hs₂A := (ZFSet.pair_mem_prod.mp (hfInj.1.1 h2)).2
        refine hAAnti s₁ hs₁A s₂ hs₂A (fun heq => hne ?_)
        exact hfInj.2 ξ₁ hξ₁ ξ₂ hξ₂ s₁ hs₁A h1 (heq ▸ h2)⟩
  obtain ⟨τ, hτM, hτName, hvalτ⟩ := hfMG
  obtain ⟨p₀, hp₀G, hp₀Spec⟩ := exists_p0_forces_antichain_inj M poset hG hlampM hSM hτM hτName
    (hvalτ ▸ hfS)
  have hp₀P : p₀ ∈ poset.P := hG.subset hp₀G
  obtain ⟨h, hhM, hhFunc, hhSpec⟩ := exists_forced_pair_selector M poset hG hlampM hSM
    hτM hτName hp₀G (hvalτ ▸ hfS.1.1)
  have hhInj : IsInjection lamp (ran h) h := by
    refine ⟨⟨fun z hz => by
      obtain ⟨ξ, hξ, pr, _, rfl⟩ := ZFSet.mem_prod.mp (hhFunc.1 hz)
      exact ZFSet.pair_mem_prod.mpr ⟨hξ, mem_ran.mpr ⟨ξ, hz⟩⟩, hhFunc.2⟩,
      fun ξ₁ hξ₁ ξ₂ hξ₂ pr _ h1 h2 => ?_⟩
    have hprPS : pr ∈ ZFSet.prod poset.P S := (ZFSet.pair_mem_prod.mp (hhFunc.1 h1)).2
    obtain ⟨p, hpP, s, hsS, rfl, hpp₀, hpF1⟩ := hhSpec ξ₁ hξ₁ pr hprPS h1
    obtain ⟨p', _, s', _, hpeq, _, hpF2⟩ := hhSpec ξ₂ hξ₂ (ZFSet.pair p s) hprPS h2
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpeq
    obtain ⟨G', hG', hpG'⟩ := exists_generic M poset hpP
    have hSpecG' := hp₀Spec hG' (hG'.upward hpG' hp₀P hpp₀)
    have hpr1M := TransitiveModel.pair_mem (hT hlampM hξ₁) (hT hSM hsS)
    have hpr2M := TransitiveModel.pair_mem (hT hlampM hξ₂) (hT hSM hsS)
    have hm1 : ZFSet.pair ξ₁ s ∈ val G' τ := by
      rw [← val_check hG'.one_mem (x := ZFSet.pair ξ₁ s)]
      exact (truth_mem hG' (check_mem poset.one_mem hpr1M) hτM
        (isName_check poset.one_mem_P _) hτName).mpr ⟨p, hpG', hpF1⟩
    have hm2 : ZFSet.pair ξ₂ s ∈ val G' τ := by
      rw [← val_check hG'.one_mem (x := ZFSet.pair ξ₂ s)]
      exact (truth_mem hG' (check_mem poset.one_mem hpr2M) hτM
        (isName_check poset.one_mem_P _) hτName).mpr ⟨p, hpG', hpF2⟩
    exact hSpecG'.1.2 ξ₁ hξ₁ ξ₂ hξ₂ s hsS hm1 hm2
  let F := ZFSet.sep (fun z =>
      ∃ p ∈ poset.P, ∃ B ∈ TransitiveModel.powersetIn M.carrier (ran h), z = ZFSet.pair p B ∧
        ∀ pr ∈ ran h, (pr ∈ B ↔ ∃ s ∈ S, pr = ZFSet.pair p s))
    (ZFSet.prod poset.P (TransitiveModel.powersetIn M.carrier (ran h)))
  have hRanM : ran h ∈ M.carrier := ran_mem hhM
  have hPowRanM : TransitiveModel.powersetIn M.carrier (ran h) ∈ M.carrier :=
    TransitiveModel.powersetIn_mem hRanM
  have hFM : F ∈ M.carrier := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ p ∈ ρ 1, ∃ B ∈ ρ 2, ρ 0 = ZFSet.pair p B ∧
          ∀ pr ∈ ρ 3, (pr ∈ B ↔ ∃ s ∈ ρ 4, pr = ZFSet.pair p s)) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.ball 5 ((PureDelta0.mem 0 1).iff
          (PureDelta0.bex 7 (PureDelta0.isPair 3 0 1))))))
    have hD := hRaw.toDefinable1 (M := M.carrier)
      [poset.P, TransitiveModel.powersetIn M.carrier (ran h), ran h, S] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl
      · exact poset.P_mem
      · exact hPowRanM
      · exact hRanM
      · exact hSM)
    exact TransitiveModel.sep_mem_of_definable (hD.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.prod_mem poset.P_mem hPowRanM)
  have hFFunc : ZFSet.IsFunc poset.P (TransitiveModel.powersetIn M.carrier (ran h)) F := by
    refine ⟨ZFSet.sep_subset, fun p hp => ?_⟩
    let B := ZFSet.sep (fun pr => ∃ s ∈ S, pr = ZFSet.pair p s) (ran h)
    have hBM : B ∈ M.carrier := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ∃ s ∈ ρ 1, ρ 0 = ZFSet.pair (ρ 2) s) :=
        PureDelta0.bex 1 (PureDelta0.isPair 3 0 1)
      have hD := hRaw.toDefinable1 (M := M.carrier) [S, p] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl
        · exact hSM
        · exact hT poset.P_mem hp)
      exact TransitiveModel.sep_mem_of_definable (hD.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList,
          List.getD_cons_zero, List.getD_cons_succ]) hRanM
    have hBIn : B ∈ TransitiveModel.powersetIn M.carrier (ran h) :=
      (TransitiveModel.mem_powersetIn hRanM).mpr ⟨hBM, ZFSet.sep_subset⟩
    refine ⟨B, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp, hBIn⟩,
      p, hp, B, hBIn, rfl, fun pr hpr => by simp [B, ZFSet.mem_sep, hpr]⟩, fun B' hB' => ?_⟩
    obtain ⟨_, _, _, _, hB'In, hp', hiff⟩ := ZFSet.mem_sep.mp hB'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
    have hB'Sub := ((TransitiveModel.mem_powersetIn hRanM).mp hB'In).2
    ext pr; constructor
    · intro hpr
      exact ZFSet.mem_sep.mpr ⟨hB'Sub hpr, (hiff pr (hB'Sub hpr)).mp hpr⟩
    · intro hpr
      obtain ⟨hprRan, hex⟩ := ZFSet.mem_sep.mp hpr
      exact (hiff pr hprRan).mpr hex
  have hRanSub : ran h ⊆ ZFSet.sUnion (ran F) := fun pr hpr => by
    obtain ⟨ξ, hξpr⟩ := mem_ran.mp hpr
    have hξL := (ZFSet.pair_mem_prod.mp (hhFunc.1 hξpr)).1
    have hprPS := (ZFSet.pair_mem_prod.mp (hhFunc.1 hξpr)).2
    obtain ⟨p, hpP, s, hsS, rfl, _, _⟩ := hhSpec ξ hξL pr hprPS hξpr
    obtain ⟨B, hpB, _⟩ := hFFunc.2 p hpP
    obtain ⟨_, _, _, _, _, hp'', hiff⟩ := ZFSet.mem_sep.mp hpB
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp''
    exact ZFSet.mem_sUnion.mpr ⟨B, mem_ran.mpr ⟨p, hpB⟩, (hiff _ hpr).mpr ⟨s, hsS, rfl⟩⟩
  have hEachLam : ∀ p ∈ poset.P, HasInjectionIn M.carrier (apply F p) lam := by
    intro p hpP
    have hpB : ZFSet.pair p (apply F p) ∈ F :=
      pair_apply_mem (isFunction_of_isFunc hFFunc) ((dom_eq_of_isFunc hFFunc).symm ▸ hpP)
    obtain ⟨_, _, _, _, hBIn, hp', hiff⟩ := ZFSet.mem_sep.mp hpB
    obtain ⟨rfl, hBEq⟩ := ZFSet.pair_inj.mp hp'
    have hBM : apply F p ∈ M.carrier :=
      ((TransitiveModel.mem_powersetIn hRanM).mp (hBEq ▸ hBIn)).1
    have hBSub : apply F p ⊆ ran h :=
      ((TransitiveModel.mem_powersetIn hRanM).mp (hBEq ▸ hBIn)).2
    let Sp := ZFSet.sep (fun s => ZFSet.pair p s ∈ apply F p) S
    have hSpM : Sp ∈ M.carrier := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ZFSet.pair (ρ 1) (ρ 0) ∈ ρ 2) :=
        PureDelta0.pair_mem 1 0 2
      have hD := hRaw.toDefinable1 (M := M.carrier) [p, apply F p] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl
        · exact hT poset.P_mem hpP
        · exact hBM)
      exact TransitiveModel.sep_mem_of_definable (hD.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList,
          List.getD_cons_zero, List.getD_cons_succ]) hSM
    have hSpAnti : ∀ s₁ ∈ Sp, ∀ s₂ ∈ Sp, s₁ ≠ s₂ → ¬ s₁ ⊆ s₂ := by
      intro s₁ hs₁ s₂ hs₂ hne
      obtain ⟨hs₁S, hps₁⟩ := ZFSet.mem_sep.mp hs₁
      obtain ⟨hs₂S, hps₂⟩ := ZFSet.mem_sep.mp hs₂
      obtain ⟨ξ₁, hξ₁⟩ := mem_ran.mp (hBSub hps₁)
      obtain ⟨ξ₂, hξ₂⟩ := mem_ran.mp (hBSub hps₂)
      have hξ₁L := (ZFSet.pair_mem_prod.mp (hhFunc.1 hξ₁)).1
      have hξ₂L := (ZFSet.pair_mem_prod.mp (hhFunc.1 hξ₂)).1
      obtain ⟨p1, _, s1', _, hpeq1, hpp₀, hpF1⟩ :=
        hhSpec ξ₁ hξ₁L _ (ZFSet.pair_mem_prod.mpr ⟨hpP, hs₁S⟩) hξ₁
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpeq1
      obtain ⟨p2, _, s2', _, hpeq2, _, hpF2⟩ :=
        hhSpec ξ₂ hξ₂L _ (ZFSet.pair_mem_prod.mpr ⟨hpP, hs₂S⟩) hξ₂
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpeq2
      obtain ⟨G', hG', hpG'⟩ := exists_generic M poset hpP
      have hSpecG' := hp₀Spec hG' (hG'.upward hpG' hp₀P hpp₀)
      have hm1 : ZFSet.pair ξ₁ s₁ ∈ val G' τ := by
        rw [← val_check hG'.one_mem (x := ZFSet.pair ξ₁ s₁)]
        exact (truth_mem hG'
          (check_mem poset.one_mem (TransitiveModel.pair_mem (hT hlampM hξ₁L) (hT hSM hs₁S)))
          hτM (isName_check poset.one_mem_P _) hτName).mpr ⟨p, hpG', hpF1⟩
      have hm2 : ZFSet.pair ξ₂ s₂ ∈ val G' τ := by
        rw [← val_check hG'.one_mem (x := ZFSet.pair ξ₂ s₂)]
        exact (truth_mem hG'
          (check_mem poset.one_mem (TransitiveModel.pair_mem (hT hlampM hξ₂L) (hT hSM hs₂S)))
          hτM (isName_check poset.one_mem_P _) hτName).mpr ⟨p, hpG', hpF2⟩
      have hξne : ξ₁ ≠ ξ₂ := fun hEq =>
        hne ((isFunction_of_isFunc hSpecG'.1.1).2 ξ₁ s₁ s₂ hm1 (hEq ▸ hm2))
      exact hSpecG'.2 ξ₁ hξ₁L ξ₂ hξ₂L hξne s₁ hs₁S s₂ hs₂S hm1 hm2
    have hSpLam : HasInjectionIn M.carrier Sp lam := hAnti Sp hSpM ZFSet.sep_subset hSpAnti
    have hProj : HasInjectionIn M.carrier (apply F p) Sp :=
      hasInjectionIn_pair_fiber (hT poset.P_mem hpP) hBM hSpM
        (fun pr hpr => (hiff pr (hBSub hpr)).mp (hBEq ▸ hpr))
        (fun s => ZFSet.mem_sep)
    exact hasInjectionIn_trans hBM hSpM hlamM hProj hSpLam
  have hRanLam : HasInjectionIn M.carrier (ran h) lam :=
    hasInjectionIn_trans hRanM (TransitiveModel.sUnion_mem (ran_mem hFM)) hlamM
      (hasInjectionIn_of_subset hRanM hRanSub)
      (hasInjectionIn_sUnion_of_indexed_card hlamM hlamCard hWlam poset.P_mem hPlam
        hFM (isFunction_of_isFunc hFFunc) (dom_eq_of_isFunc hFFunc) hEachLam)
  exact not_hasInjectionIn_cardSuccIn hlamM
    (hasInjectionIn_trans hlampM hRanM hlamM ⟨h, hhM, hhInj⟩ hRanLam)

end

end TopologyByExample.Forcing
