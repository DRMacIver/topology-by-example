/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Crosswalk.AssertDecl
public import TopologyByExample.Forcing.HigherSouslin.CofinalChains
public import TopologyByExample.Forcing.HigherSouslin.DenseChains
public import TopologyByExample.Forcing.HigherSouslin.Iterate
public import TopologyByExample.Forcing.LeftSeparated.Amalgamation
public import TopologyByExample.Forcing.LeftSeparated.Blocks
public import TopologyByExample.Forcing.LeftSeparated.Cellularity
public import TopologyByExample.Forcing.LeftSeparated.ChainCondition
public import TopologyByExample.Forcing.LeftSeparated.Closed
public import TopologyByExample.Forcing.LeftSeparated.CodeDefinable
public import TopologyByExample.Forcing.LeftSeparated.Codes
public import TopologyByExample.Forcing.LeftSeparated.FreshPoints
public import TopologyByExample.Forcing.LeftSeparated.GenericBase
public import TopologyByExample.Forcing.LeftSeparated.Isomorphism
public import TopologyByExample.Forcing.LeftSeparated.Limits
public import TopologyByExample.Forcing.LeftSeparated.Lindelof
public import TopologyByExample.Forcing.LeftSeparated.Model
public import TopologyByExample.Forcing.LeftSeparated.Poset
public import TopologyByExample.Forcing.LeftSeparated.Principles
public import TopologyByExample.Forcing.LeftSeparated.Reflection
public import TopologyByExample.Forcing.LeftSeparated.Sentences
public import TopologyByExample.Forcing.Preservation.GCHAleph2CC

/-!
# Approximating an ω₂-sequence along the higher Souslin forcing

Let GCH hold in the ground model and let `κ` be regular and uncountable. For a name for a function
on `ω₂` there is a ground-model function which agrees with the name on every bounded prefix, where
the generic filter may depend on the prefix. We do not claim a condition which decides the whole
sequence.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

/-- A name forced to be a function on ω₂ has a ground-model approximation
on each bounded prefix, with the generic filter allowed to vary. -/
theorem exists_ground_func_approx (M : CTM.{u}) (hGCH : GCHIn M.carrier) {κ : ZFSet.{u}}
    (hκM : κ ∈ M.carrier) (hκReg : IsRegularCardinalIn M.carrier κ)
    (hWκLt : ZFSet.omega.{u} ∈ κ) {A τ p₀ : ZFSet.{u}}
    (hAM : A ∈ M.carrier) (hτM : τ ∈ M.carrier)
    (hτName : IsName (higherSouslinPoset M.carrier hκM hκReg.1
      (hκReg.1.1.isTransitive _ hWκLt)).P τ)
    (hp₀P : p₀ ∈ (higherSouslinPoset M.carrier hκM hκReg.1
      (hκReg.1.1.isTransitive _ hWκLt)).P)
    (hf : ∀ {G : Set ZFSet.{u}}, IsGeneric (higherSouslinPoset M.carrier hκM hκReg.1
      (hκReg.1.1.isTransitive _ hWκLt)) G → p₀ ∈ G →
      ZFSet.IsFunc (aleph2In M.carrier) A (val G τ)) :
    ∃ g ∈ M.carrier, ZFSet.IsFunc (aleph2In M.carrier) A g ∧
      ∀ δ ∈ aleph2In M.carrier, ∃ G : Set ZFSet.{u},
        IsGeneric (higherSouslinPoset M.carrier hκM hκReg.1
          (hκReg.1.1.isTransitive _ hWκLt)) G ∧ p₀ ∈ G ∧
          ∀ ξ ∈ δ, apply (val G τ) ξ = apply g ξ := by
  have hT := TransitiveModel.trans (M := M.carrier)
  have hNe := TransitiveModel.nonempty (M := M.carrier)
  let P := higherSouslinPoset M.carrier hκM hκReg.1 (hκReg.1.1.isTransitive _ hWκLt)
  let Ω := aleph2In M.carrier
  have hΩ : Ω ∈ M.carrier := aleph2In_mem
  let Decides (q ξ y : ZFSet.{u}) := ForcesMem P q (check P.one (ZFSet.pair ξ y)) τ
  have hDec : Definable3 M.carrier Decides := definable3_forcesCheckPairMem P hτM
  let Good (ξ q : ZFSet.{u}) := ∃ y ∈ A, Decides q ξ y
  have hGood : Definable2 M.carrier Good :=
    (DefinablePred.bex_const hT hAM
      (hDec.reindex (fun | 0 => 2 | 1 => 1 | 2 => 0 | n => n))).of_iff fun _ _ => by
      simp only [Function.comp_apply, envCons_zero, envCons_succ, Good]
  have hdense : ∀ ξ ∈ Ω, ∀ p ∈ P.P, P.Le p p₀ → ∃ q ∈ P.P, P.Le q p ∧ Good ξ q := by
    intro ξ hξ p hp hle
    obtain ⟨G, hG, hpG⟩ := exists_generic M P hp
    have hval := hf hG (hG.upward hpG hp₀P hle)
    obtain ⟨y, hξy, _⟩ := hval.2 ξ hξ
    have hy := (ZFSet.pair_mem_prod.mp (hval.1 hξy)).2
    have hpair := TransitiveModel.pair_mem (hT hΩ hξ) (hT hAM hy)
    have hev : val G (check P.one (ZFSet.pair ξ y)) ∈ val G τ := by
      rw [val_check hG.one_mem]
      exact hξy
    obtain ⟨r, hrG, hr⟩ := (truth_mem hG (check_mem P.one_mem hpair) hτM
      (isName_check P.one_mem_P _) hτName).mp hev
    obtain ⟨q, hq, hqr, hqp⟩ := hG.compat hrG hpG
    exact ⟨q, hq, hqp, y, hy, hr.mono hqr⟩
  obtain ⟨c, hc, hcGood⟩ := exists_aleph2_chain hGCH hκM hκReg hWκLt hp₀P hGood hdense
  -- Read the values decided along the chain as a graph in the ground model.
  let g := ZFSet.sep (fun z =>
    ∃ ξ ∈ Ω, ∃ y ∈ A, z = ZFSet.pair ξ y ∧
      ∃ q ∈ P.P, ZFSet.pair ξ q ∈ c ∧ Decides q ξ y) (ZFSet.prod Ω A)
  have hgM : g ∈ M.carrier := by
    have hD : Definable1 M.carrier (fun z =>
        ∃ ξ ∈ Ω, ∃ y ∈ A, z = ZFSet.pair ξ y ∧
          ∃ q ∈ P.P, ZFSet.pair ξ q ∈ c ∧ Decides q ξ y) :=
      (DefinablePred.bex_const hT hΩ (DefinablePred.bex_const hT hAM
        ((Delta0Pred.isPair hT hNe 1 0 2).toDefinable.and
          (DefinablePred.bex_const hT P.P_mem
            ((Delta0Pred.pair_mem_const hT hNe hc.1 2 0).toDefinable.and
              (hDec.reindex (fun | 0 => 0 | 1 => 2 | 2 => 1 | n => n))))))).of_iff
        fun _ _ => by simp only [Function.comp_apply, envCons_zero, envCons_succ]
    exact TransitiveModel.sep_mem_of_definable hD (TransitiveModel.prod_mem hΩ hAM)
  have hmem {ξ y} (h : ZFSet.pair ξ y ∈ g) {G : Set ZFSet.{u}}
      (hG : IsGeneric P G) (hξG : apply c ξ ∈ G) : ZFSet.pair ξ y ∈ val G τ := by
    obtain ⟨_, x, hx, z, hz, he, q, _, hxq, hdec⟩ := ZFSet.mem_sep.mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    have hqG := apply_eq_of_mem (isFunction_of_isFunc hc.2.1) hxq ▸ hξG
    have hpair := TransitiveModel.pair_mem (hT hΩ hx) (hT hAM hz)
    rw [← val_check hG.one_mem (x := ZFSet.pair ξ y)]
    exact (truth_mem hG (check_mem P.one_mem hpair) hτM
      (isName_check P.one_mem_P _) hτName).mpr ⟨q, hqG, hdec⟩
  have hg : ZFSet.IsFunc Ω A g := by
    refine ⟨ZFSet.sep_subset, fun ξ hξ => ?_⟩
    obtain ⟨hle, y, hy, hdec⟩ := hcGood ξ hξ
    have hq := apply_mem_codomain hc.2.1 hξ
    have hξy : ZFSet.pair ξ y ∈ g := ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, hy⟩,
      ξ, hξ, y, hy, rfl, _, hq, pair_apply_mem (isFunction_of_isFunc hc.2.1)
        ((dom_eq_of_isFunc hc.2.1).symm ▸ hξ), hdec⟩
    obtain ⟨G, hG, hqG⟩ := exists_generic M P hq
    have hfun := isFunction_of_isFunc (hf hG (hG.upward hqG hp₀P hle))
    exact ⟨y, hξy, fun y' hy' => hfun.2 ξ y' y (hmem hy' hG hqG) (hmem hξy hG hqG)⟩
  refine ⟨g, hgM, hg, fun δ hδ => ?_⟩
  obtain ⟨G, hG, hδG⟩ := exists_generic M P (apply_mem_codomain hc.2.1 hδ)
  have hp₀G := hG.upward hδG hp₀P (hcGood δ hδ).1
  refine ⟨G, hG, hp₀G, fun ξ hξ => ?_⟩
  have hξΩ := isOrdinal_aleph2In.isTransitive.mem_trans hξ hδ
  have hξG := hG.upward hδG (apply_mem_codomain hc.2.1 hξΩ) (hc.2.2 _ hξΩ _ hδ hξ)
  exact apply_eq_of_mem (isFunction_of_isFunc (hf hG hp₀G))
    (hmem (pair_apply_mem (isFunction_of_isFunc hg) ((dom_eq_of_isFunc hg).symm ▸ hξΩ)) hG hξG)

assert_standard_axioms exists_ground_func_approx

end TopologyByExample.Forcing
