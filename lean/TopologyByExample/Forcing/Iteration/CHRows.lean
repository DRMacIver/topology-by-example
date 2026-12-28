/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.Injection
public import TopologyByExample.Forcing.Extension.Model

/-!
# Names for distinct rows of a relation

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CSIterCH

open TransitiveModel PureDelta0

/-- The rows of the relation indexed by κ distinguish its indices. -/
@[expose] def DistinctRows (κ R : ZFSet.{u}) : Prop :=
  ∀ i ∈ κ, ∀ j ∈ κ, i ∈ j →
    ¬ ∀ n ∈ ZFSet.omega, (ZFSet.pair i n ∈ R ↔ ZFSet.pair j n ∈ R)

/-- Encode a family of distinct subsets of ω by one binary relation. -/
theorem exists_distinct_rows {N : Set ZFSet.{u}} [TransitiveModel N] {κ : ZFSet.{u}}
    (hκ : κ ∈ N) (hinj : HasInjectionIn N κ (powersetIn N ZFSet.omega)) :
    ∃ R ∈ N, DistinctRows κ R := by
  obtain ⟨e, he, hi⟩ := hinj
  have hw : ZFSet.omega.{u} ∈ N := omega_mem
  have hp := powersetIn_mem hw
  let P (i n) := ∃ a ∈ powersetIn N ZFSet.omega, ZFSet.pair i a ∈ e ∧ n ∈ a
  have hd : Definable2 N P :=
    DefinablePred.bex_const trans hp
      ((Delta0Pred.pair_mem_const trans nonempty he 1 0).toDefinable.and
        (Delta0Pred.mem nonempty 2 0).toDefinable)
  let R := ZFSet.pairSep P κ ZFSet.omega
  have hh {i n} (h : i ∈ κ) (hn : n ∈ ZFSet.omega) :
      ZFSet.pair i n ∈ R ↔ n ∈ apply e i := by
    have hf := isFunction_of_isFunc hi.1
    unfold R
    rw [ZFSet.mem_pairSep]
    constructor
    · rintro ⟨j, _, m, _, heq, a, _, ha, hm⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
      rwa [apply_eq_of_mem hf ha]
    exact fun hmem ↦ ⟨i, h, n, hn, rfl, _, apply_mem_codomain hi.1 h,
      pair_apply_mem hf ((dom_eq_of_isFunc hi.1).symm ▸ h), hmem⟩
  refine ⟨R, pairSep_mem hd hκ hw, fun i h j hj hij ha ↦ ?_⟩
  have heq : apply e i = apply e j := by
    ext n
    have hs (l) (hl : l ∈ κ) := ((mem_powersetIn hw).mp (apply_mem_codomain hi.1 hl)).2
    exact ⟨fun hn ↦ (hh hj (hs i h hn)).mp
      ((ha n (hs i h hn)).mp ((hh h (hs i h hn)).mpr hn)), fun hn ↦
        (hh h (hs j hj hn)).mp ((ha n (hs j hj hn)).mpr ((hh hj (hs j hj hn)).mpr hn))⟩
  exact ZFSet.mem_irrefl j (hi.apply_inj h hj heq ▸ hij)


/-- Distinctness holds throughout the cone below one condition of the generic. -/
theorem distinct_rows_name (M : CTM.{u}) (P : ForcingPoset M.carrier) {G : Set ZFSet.{u}}
    (hG : IsGeneric P G) {κ : ZFSet.{u}} (hκ : κ ∈ M.carrier)
    (hinj : HasInjectionIn (M.extend P hG).carrier κ
      (powersetIn (M.extend P hG).carrier ZFSet.omega)) :
    ∃ σ ∈ M.carrier, IsName P.P σ ∧ ∃ p ∈ P.P,
      ∀ K : Set ZFSet.{u}, IsGeneric P K → p ∈ K → DistinctRows κ (val K σ) := by
  obtain ⟨_, ⟨σ, hs, hn, rfl⟩, hrows⟩ :=
    exists_distinct_rows (N := (M.extend P hG).carrier)
      (subset_genericExtension P hG.one_mem hκ) hinj
  let ρ : ℕ → ZFSet.{u} := fun | 0 => σ | 1 => check P.one κ | _ => check P.one ZFSet.omega
  have hm : ∀ i, ρ i ∈ M.carrier
    | 0 => hs
    | 1 => check_mem P.one_mem hκ
    | _ + 2 => check_mem P.one_mem omega_mem
  have hname : ∀ i, IsName P.P (ρ i)
    | 0 => hn
    | 1 => isName_check P.one_mem_P _
    | _ + 2 => isName_check P.one_mem_P _
  obtain ⟨φ, -, hφ⟩ := (ball 1 (ball 2 ((mem 1 0).imp
      (ball 4 ((pair_mem 2 0 3).iff (pair_mem 1 0 3))).not))).exists_formula
  have hsatisfies (K) (hK : IsGeneric P K) :
      Realize (M.extend P hK).carrier φ (val K ∘ ρ) ↔ DistinctRows κ (val K σ) := by
    rw [hφ _ (M.extend P hK).model.trans (val K ∘ ρ) fun i ↦
      ⟨ρ i, hm i, hname i, rfl⟩]
    simp only [envCons_zero, envCons_succ, Function.comp_apply, ρ, val_check hK.one_mem,
      DistinctRows]
  obtain ⟨p, hp, hforce⟩ := (truth_lemma hG φ hm hname).mp ((hsatisfies _ hG).mpr hrows)
  exact ⟨σ, hs, hn, p, hG.subset hp, fun K hK hpk ↦
    (hsatisfies K hK).mp ((truth_lemma hK φ hm hname).mpr ⟨p, hpk, hforce⟩)⟩

end TopologyByExample.Forcing.CSIterCH
