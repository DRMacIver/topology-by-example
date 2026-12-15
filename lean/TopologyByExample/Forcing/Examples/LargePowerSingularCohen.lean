/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Examples.LargePowerSingularWith
public import TopologyByExample.Forcing.Examples.LargePowerSingularSentence
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Preservation of high splitting by auxiliary forcing

Label the possible members of a name by conditions forcing membership.
Two compatible labels allow both tuples to be read in a single extension.
Thus a bound for labelled families in the ground model gives the required
bound for ordinary families in the extension.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Singular

open ZFFormula

theorem labelled_definable {M : Set ZFSet.{u}} [TransitiveModel M]
    (Q : ForcingPoset M) {τ : ZFSet.{u}} (hτ : τ ∈ M) :
    Definable2 M (fun q x ↦ ForcesMem Q q (check Q.one x) τ) := by
  have hC := definable2_check (M := M) Q.one_mem
  have hF := definable3_forcesMem Q
  have hFτ : Definable2 M (fun q c ↦ ForcesMem Q q c τ) :=
    ((hF.reindex (fun | 0 => 1 | 1 => 2 | 2 => 0 | n => n)).spec hτ).of_iff fun _ _ => by
      simp only [Function.comp_apply, envCons_zero, envCons_succ]
  have hEx : Definable2 M (fun q x ↦
      ∃ c ∈ M, c = check Q.one x ∧ ForcesMem Q q c τ) :=
    (DefinablePred.ex ((hC.reindex (fun | 0 => 2 | 1 => 0 | n => n)).and
      (hFτ.reindex (fun | 0 => 1 | 1 => 0 | n => n)))).of_iff fun _ _ => by
      simp only [Function.comp_apply, envCons_zero, envCons_succ]
  refine hEx.of_iff fun ρ hρ ↦ ⟨?_, fun hf ↦ ⟨_, check_mem Q.one_mem (hρ 1), rfl, hf⟩⟩
  rintro ⟨_, _, h1, hf⟩
  rw [← h1]
  exact hf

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
          (hl.and (labelled_definable Q hτM))))).of_iff fun _ _ ↦ by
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
