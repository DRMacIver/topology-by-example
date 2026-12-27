/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CountablyClosed.AddSubsets
public import TopologyByExample.Forcing.CountablyClosed.AddSubsetsChain
public import TopologyByExample.Forcing.CountablyClosed.Basic
public import TopologyByExample.Forcing.CountablyClosed.NewSubsets
public import TopologyByExample.Forcing.CountablyClosed.SouslinTrees
public import TopologyByExample.Forcing.HighSplitting.Absolute
public import TopologyByExample.Forcing.HighSplitting.Sentence
public import TopologyByExample.Forcing.PowerFunction.CohenAlephNat
public import TopologyByExample.Forcing.Preservation.Aleph2CC
import TopologyByExample.Crosswalk.AssertDecl

/-!
# High splits after adding Cohen reals

If uncountable families of tuples with labels from Cohen forcing contain two matching tuples with
compatible labels, then the family has the splitting property in the extension by Cohen reals.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Singular

open ZFFormula

private def badF : ZFFormula :=
  .all (ball 4 ((pairMemF 1 0 9).imp (.all (ball 6 ((pairMemF 1 0 11).imp
    ((bex 7 (.and (pairMemF 0 3 9) (pairMemF 0 1 9))).imp
      ((matchF 4 5 6 9 10 3 1).imp (.eq 3 1))))))))

private theorem bad_iff {M : Set ZFSet.{u}} [TransitiveModel M] {ρ : ℕ → ZFSet.{u}}
    (hρ : ∀ i, ρ i ∈ M) :
    Realize M badF ρ ↔ Bad (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) (ρ 5) (ρ 6) (ρ 7) := by
  have ht := TransitiveModel.trans (M := M)
  have hex : Realize M badF ρ ↔
      ∀ x ∈ M, ∀ q ∈ ρ 3, ZFSet.pair x q ∈ ρ 7 →
      ∀ y ∈ M, ∀ r ∈ ρ 3, ZFSet.pair y r ∈ ρ 7 →
      (∃ t ∈ ρ 3, ZFSet.pair t q ∈ ρ 4 ∧ ZFSet.pair t r ∈ ρ 4) →
      Match (ρ 0) (ρ 1) (ρ 2) (ρ 5) (ρ 6) x y → x = y := by
    rw [badF, realize_all]
    refine forall_congr' fun x ↦ imp_congr_right fun hx ↦ ?_
    rw [realize_ball_of_transitive ht (by simpa using hρ 3), envCons_succ]
    refine forall_congr' fun q ↦ imp_congr_right fun _ ↦ ?_
    rw [realize_imp, realize_pairMemF (by simpa using hρ 7), realize_all]
    refine imp_congr Iff.rfl (forall_congr' fun y ↦ imp_congr_right fun hy ↦ ?_)
    rw [realize_ball_of_transitive ht (by simpa using hρ 3)]
    simp only [envCons_succ]
    refine forall_congr' fun r ↦ imp_congr_right fun _ ↦ ?_
    rw [realize_imp, realize_pairMemF (by simpa using hρ 7), realize_imp, realize_imp, realize_eq,
      match_iff (by simpa using hρ 0) (by simpa using hρ 1) (by simpa using hρ 2)
        (by simpa using hρ 6) (by simpa using hx) (by simpa using hy),
      realize_bex_of_transitive ht (by simpa using hρ 3)]
    refine imp_congr Iff.rfl (imp_congr
      (exists_congr fun t ↦ and_congr_right fun _ ↦ ?_) Iff.rfl)
    rw [realize_and, realize_pairMemF (by simpa using hρ 4), realize_pairMemF (by simpa using hρ 4)]
    rfl
  rw [hex]
  constructor
  · intro h x q hq hx y r hr hy
    exact h x (ht (dom_mem (hρ 7)) (mem_dom.mpr ⟨q, hx⟩)) q hq hx y
      (ht (dom_mem (hρ 7)) (mem_dom.mpr ⟨r, hy⟩)) r hr hy
  · exact fun h x _ q hq hx y _ ↦ h x q hq hx y

theorem force_bad (M : CTM.{u}) (D : ForcingPoset M.carrier)
    {G : Set ZFSet.{u}} (hg : IsGeneric D G)
    {H σ C P L N n τ : ZFSet.{u}} (hh : H ∈ M.carrier)
    (hσ : σ ∈ M.carrier) (hσn : IsName D.P σ) (hc : C ∈ M.carrier)
    (hp : P ∈ M.carrier) (hl : L ∈ M.carrier) (hN : N ∈ M.carrier)
    (hn : n ∈ M.carrier) (hτ : τ ∈ M.carrier) (hτn : IsName D.P τ)
    (hb : Bad H (val G σ) C P L N n (val G τ)) :
    ∃ p ∈ G, ∀ J : Set ZFSet.{u}, IsGeneric D J → p ∈ J →
      Bad H (val J σ) C P L N n (val J τ) := by
  let ρ := envCons (check D.one H) (envCons σ (envCons (check D.one C)
    (envCons (check D.one P) (envCons (check D.one L) (envCons (check D.one N)
      (envCons (check D.one n) (envCons τ (fun _ ↦ ∅))))))))
  have hm : ∀ i, ρ i ∈ M.carrier := fun
    | 0 => check_mem D.one_mem hh
    | 1 => hσ
    | 2 => check_mem D.one_mem hc
    | 3 => check_mem D.one_mem hp
    | 4 => check_mem D.one_mem hl
    | 5 => check_mem D.one_mem hN
    | 6 => check_mem D.one_mem hn
    | 7 => hτ
    | _ + 8 => TransitiveModel.empty_mem M.carrier
  have hname : ∀ i, IsName D.P (ρ i) := fun
    | 0 => isName_check D.one_mem_P _
    | 1 => hσn
    | 2 => isName_check D.one_mem_P _
    | 3 => isName_check D.one_mem_P _
    | 4 => isName_check D.one_mem_P _
    | 5 => isName_check D.one_mem_P _
    | 6 => isName_check D.one_mem_P _
    | 7 => hτn
    | _ + 8 => isName_empty D.P
  have hReal : ∀ J : Set ZFSet.{u}, IsGeneric D J →
      (Realize (genericExtension M.carrier D.P J) badF (val J ∘ ρ) ↔
        Bad H (val J σ) C P L N n (val J τ)) := by
    intro J hj
    have : TransitiveModel (genericExtension M.carrier D.P J) := (M.extend D hj).model
    rw [bad_iff (M := genericExtension M.carrier D.P J) (ρ := val J ∘ ρ)
      (fun i ↦ ⟨_, hm i, hname i, rfl⟩)]
    simp only [Function.comp_apply, ρ, envCons_zero, envCons_succ, val_check hj.one_mem]
  obtain ⟨p, hpg, hf⟩ := (truth_lemma hg badF hm hname).mp ((hReal G hg).mpr hb)
  exact ⟨p, hpg, fun J hj h ↦ (hReal J hj).mp
    ((truth_lemma hj badF hm hname).mpr ⟨p, h, hf⟩)⟩

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- A name for the set of indices carrying value one. -/
def bitsName (P : ForcingPoset M) (Z : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun w ↦ ∃ z ∈ Z, ∃ p ∈ P.P, ZFSet.pair z (zfNat 1) ∈ p ∧
    w = ZFSet.pair (check P.one z) p) (ZFSet.prod (dom (check P.one Z)) P.P)

theorem bitsName_mem (P : ForcingPoset M) {Z : ZFSet.{u}} (hz : Z ∈ M) :
    bitsName P Z ∈ M := by
  have ht := TransitiveModel.trans (M := M)
  have he := TransitiveModel.nonempty (M := M)
  have h1 : zfNat.{u} 1 ∈ M := ht TransitiveModel.omega_mem (zfNat_mem_omega 1)
  have hD : DefinablePred M (fun ρ ↦ ∃ z ∈ Z, ∃ p ∈ P.P, ZFSet.pair z (zfNat 1) ∈ p ∧
      ∃ c ∈ M, c = check P.one z ∧ ρ 0 = ZFSet.pair c p) :=
    DefinablePred.bex_const ht hz (DefinablePred.bex_const ht P.P_mem
      (((Delta0Pred.pair_mem ht he 2 0 1).spec h1).toDefinable.and
        (DefinablePred.ex (((definable2_check P.one_mem).reindex
          (fun | 0 => 2 | 1 => 0 | i => i)).and (Delta0Pred.isPair ht he 0 1 3).toDefinable))))
  refine TransitiveModel.sep_mem_of_definable (hD.of_iff fun ρ _ ↦ ?_)
    (TransitiveModel.prod_mem (dom_mem (check_mem P.one_mem hz)) P.P_mem)
  constructor
  · rintro ⟨z, h, p, hp, hzp, _, _, rfl, hw⟩
    exact ⟨z, h, p, hp, hzp, hw⟩
  · rintro ⟨z, h, p, hp, hzp, hw⟩
    exact ⟨z, h, p, hp, hzp, _, check_mem P.one_mem (ht hz h), rfl, hw⟩

theorem isName_bitsName (P : ForcingPoset M) (Z : ZFSet.{u}) :
    IsName P.P (bitsName P Z) := by
  rw [isName_iff]
  intro w hw
  obtain ⟨_, z, _, p, hp, _, rfl⟩ := ZFSet.mem_sep.mp hw
  exact ⟨_, p, rfl, hp, isName_check P.one_mem_P z⟩

theorem mem_bitsName {P : ForcingPoset M} {G : Set ZFSet.{u}} (hg : IsGeneric P G)
    {Z z : ZFSet.{u}} (hz : z ∈ Z) :
    z ∈ val G (bitsName P Z) ↔ ∃ p ∈ G, ZFSet.pair z (zfNat 1) ∈ p := by
  rw [mem_val]
  constructor
  · rintro ⟨τ, p, h, hp, rfl⟩
    obtain ⟨_, x, _, q, _, hq, he⟩ := ZFSet.mem_sep.mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    rw [val_check hg.one_mem]
    exact ⟨_, hp, hq⟩
  · rintro ⟨p, hp, h⟩
    have hd : check P.one z ∈ dom (check P.one Z) :=
      mem_dom.mpr ⟨P.one, mem_check.mpr ⟨z, hz, rfl⟩⟩
    exact ⟨_, p, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hd, hg.subset hp⟩, z, hz,
      p, hg.subset hp, h, rfl⟩, hp, val_check hg.one_mem z⟩

theorem mem_bitsName_iff {A : ZFSet.{u}} {ha : A ∈ M} {G : Set ZFSet.{u}}
    (hg : IsGeneric (addOmega1Poset M A ha) G) {p z b : ZFSet.{u}}
    (hp : p ∈ G) (h : ZFSet.pair z b ∈ p) :
    z ∈ val G (bitsName (addOmega1Poset M A ha) (ZFSet.prod A (aleph1In M))) ↔
    b = zfNat 1 := by
  have hz := (ZFSet.pair_mem_prod.mp
    (((mem_addOmega1Poset_P ha).mp (hg.subset hp)).2.1 h)).1
  rw [mem_bitsName hg hz]
  constructor
  · rintro ⟨q, hq, hq1⟩
    obtain ⟨t, ht, htp, htq⟩ := hg.directed hp hq
    exact ((mem_addOmega1Poset_P ha).mp (hg.subset ht)).2.2.1.2 _ _ _
      (((addOmega1Poset_le_iff ha).mp htp).2.2 h)
      (((addOmega1Poset_le_iff ha).mp htq).2.2 hq1)
  · rintro rfl
    exact ⟨_, hp, h⟩

/-- A bound on compatible labelled tuples gives a bound on tuples after forcing. -/
theorem rich_of_richWith (M : CTM.{u}) (Q : ForcingPoset M.carrier)
    {G : Set ZFSet.{u}} (hg : IsGeneric Q G) {A H R C : ZFSet.{u}}
    (ha : A ∈ M.carrier) (hh : H ∈ M.carrier) (hr : R ∈ M.carrier) (hc : C ∈ M.carrier)
    (h : RichWith M.carrier A H R C Q.P Q.le) :
    Rich (M.extend Q hg).carrier A H R C := by
  intro n hn N hN S hS hfun hgood
  have ht := TransitiveModel.trans (M := M.carrier)
  have hne := TransitiveModel.nonempty (M := M.carrier)
  have hnM := ht TransitiveModel.omega_mem hn
  have hNM := ht TransitiveModel.omega_mem hN
  have hSE := hS
  obtain ⟨τ, hτM, hτName, rfl⟩ := hS
  let ψ := ball 0 (ball 1 ((matchF 3 4 5 6 7 1 0).imp (.eq 1 0)))
  let σ : ℕ → ZFSet.{u} := fun
    | 0 => τ
    | 1 => check Q.one H
    | 2 => check Q.one R
    | 3 => check Q.one C
    | 4 => check Q.one N
    | _ => check Q.one n
  have hσM : ∀ i, σ i ∈ M.carrier := by
    rintro (_ | _ | _ | _ | _ | _)
    · exact hτM
    · exact check_mem Q.one_mem hh
    · exact check_mem Q.one_mem hr
    · exact check_mem Q.one_mem hc
    · exact check_mem Q.one_mem hNM
    · exact check_mem Q.one_mem hnM
  have hσName : ∀ i, IsName Q.P (σ i) := by
    rintro (_ | _ | _ | _ | _ | _) <;> first | exact isName_check Q.one_mem_P _ | exact hτName
  have hEval {D : Set ZFSet.{u}} (hd : IsGeneric Q D) :
      Realize (M.extend Q hd).carrier ψ (val D ∘ σ) ↔
        ∀ x ∈ val D τ, ∀ y ∈ val D τ, Match H R C N n x y → x = y := by
    let E := (M.extend Q hd).carrier
    have : TransitiveModel E := (M.extend Q hd).model
    have hρ (i : ℕ) : (val D ∘ σ) i ∈ E := ⟨σ i, hσM i, hσName i, rfl⟩
    have hu := TransitiveModel.trans (M := E)
    dsimp only [ψ]
    rw [realize_ball_of_transitive hu (hρ 0)]
    refine forall_congr' fun x ↦ forall_congr' fun hx ↦ ?_
    rw [realize_ball_of_transitive hu (by simpa using hρ 0)]
    refine forall_congr' fun y ↦ forall_congr' fun hy ↦ ?_
    rw [realize_imp, realize_eq, match_iff (by simpa using hρ 1) (by simpa using hρ 2)
      (by simpa using hρ 3) (by simpa using hρ 5)
      (hu (hρ 0) hx) (hu (hρ 0) hy)]
    simp only [envCons_zero, envCons_succ, Function.comp_apply, σ, val_check hd.one_mem]
  obtain ⟨p, hpG, hp⟩ := (truth_lemma hg ψ hσM hσName).mp ((hEval hg).mpr hgood)
  have hpP := hg.subset hpG
  let U := TransitiveModel.funsIn M.carrier n A
  have huM : U ∈ M.carrier := TransitiveModel.funsIn_mem hnM ha
  let T := ZFSet.sep (fun z ↦ ∃ x ∈ U, ∃ q ∈ Q.P, z = ZFSet.pair x q ∧
    Q.Le q p ∧ ForcesMem Q q (check Q.one x) τ) (ZFSet.prod U Q.P)
  have hTM : T ∈ M.carrier := by
    have hl : DefinablePred M.carrier (fun ρ ↦ Q.Le (ρ 0) p) :=
      ((Delta0Pred.pair_mem_const ht hne Q.le_mem 1 0).spec
        (ht Q.P_mem hpP)).toDefinable.of_iff fun _ _ ↦ by
          simp only [envCons_zero, envCons_succ, ForcingPoset.Le]
    have hd : Definable1 M.carrier (fun z ↦ ∃ x ∈ U, ∃ q ∈ Q.P, z = ZFSet.pair x q ∧
        Q.Le q p ∧ ForcesMem Q q (check Q.one x) τ) :=
      (DefinablePred.bex_const ht huM (DefinablePred.bex_const ht Q.P_mem
        ((Delta0Pred.isPair ht hne 1 0 2).toDefinable.and
          (hl.and (definable2_forcesCheckMem Q hτM))))).of_iff fun _ _ ↦ by
            simp only [envCons_succ, envCons_zero]
    exact TransitiveModel.sep_mem_of_definable hd (TransitiveModel.prod_mem huM Q.P_mem)
  have hread {x q : ZFSet.{u}} (hx : ZFSet.pair x q ∈ T)
      {D : Set ZFSet.{u}} (hd : IsGeneric Q D) (hq : q ∈ D) :
      p ∈ D ∧ x ∈ val D τ := by
    obtain ⟨_, _, hxu, _, _, he, hl, hf⟩ := ZFSet.mem_sep.mp hx
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    refine ⟨hd.upward hq hpP hl, ?_⟩
    have hm := (truth_mem hd (check_mem Q.one_mem (ht huM hxu)) hτM
      (isName_check Q.one_mem_P _) hτName).mpr ⟨_, hq, hf⟩
    rwa [val_check hd.one_mem] at hm
  have hb : Bad H R C Q.P Q.le N n T := by
    rintro x q hq hx y r hr' hy ⟨t, htP, htq, htr⟩ hm
    obtain ⟨D, hd, htd⟩ := exists_generic M Q htP
    obtain ⟨hpd, hxd⟩ := hread hx hd (hd.upward htd hq htq)
    have hyd := (hread hy hd (hd.upward htd hr' htr)).2
    exact (hEval hd).mp ((truth_lemma hd ψ hσM hσName).mpr ⟨p, hpd, hp⟩) x hxd y hyd hm
  obtain ⟨j, hjM, hj⟩ := h n hn N hN T hTM (fun _ hz ↦ (ZFSet.mem_sep.mp hz).1) hb
  have hi : M.carrier ⊆ (M.extend Q hg).carrier := subset_genericExtension Q hg.one_mem
  refine hasInjectionIn_trans hSE (hi (dom_mem hTM)) (hi hh)
    (hasInjectionIn_of_subset hSE ?_) ⟨j, hi hjM, hj⟩
  intro x hx
  have hxM := tuple_ground hn ha (TransitiveModel.trans hSE hx) (hfun x hx)
  have hxu := (TransitiveModel.mem_funsIn hnM ha).mpr ⟨hxM, hfun x hx⟩
  have hv : val G (check Q.one x) ∈ val G τ := by rwa [val_check hg.one_mem]
  obtain ⟨r, hrG, hf⟩ := (truth_mem hg (check_mem Q.one_mem hxM) hτM
    (isName_check Q.one_mem_P _) hτName).mp hv
  obtain ⟨q, hq, hqr, hqp⟩ := hg.compat hrG hpG
  exact mem_dom.mpr ⟨q, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hxu, hq⟩,
    x, hxu, q, hq, rfl, hqp, hf.mono hqr⟩⟩

assert_standard_axioms rich_of_richWith

end TopologyByExample.Forcing.Singular
