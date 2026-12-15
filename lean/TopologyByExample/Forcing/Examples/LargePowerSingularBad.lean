/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Examples.LargePowerSingularWith
public import TopologyByExample.Forcing.Examples.LargePowerSingularSentence

/-!
# Forcing the absence of matching tuples

A ground condition in the generic filter already guarantees that a
given name has no distinct matching tuples with compatible labels.
Both the set of labelled tuples and the bits can vary over generics.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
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

end TopologyByExample.Forcing.Singular
