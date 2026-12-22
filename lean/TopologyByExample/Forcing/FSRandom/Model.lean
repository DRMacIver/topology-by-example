/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FSRandom.Cichon
public import TopologyByExample.Forcing.FSRandom.Splitting
public import TopologyByExample.Forcing.Constructible.Axioms
import all TopologyByExample.Forcing.Examples.SigmaCentredPart2Base
import all TopologyByExample.Forcing.FSRandom.TreeSpec
import all TopologyByExample.Forcing.FSRandom.Spec
import all TopologyByExample.Forcing.FSRandom.Real
import all TopologyByExample.Forcing.FSRandom.Cichon
import all TopologyByExample.Forcing.FSRandom.Bounding

/-!
# Model A: Finite-Support Iteration of Single-Real Random Forcing over `L`

This module proves productive ccc and binary Souslin-tree preservation for the length-`ω₂`
finite-support iteration of single-real random forcing, and assembles the complete **Model A**
existence theorem (`exists_ctm_modelA_fsRandom`):

1. `fsRandom_prod_hasCCC`: for any ccc forcing poset `Tpos` in `M`, the product
   `P_α × Tpos` is ccc in `M` for every `α ≤ ω₂^M` (base `0` via `σ`-centredness, limits via
   `b3_fsIter_prod_hasCCC_limit`, successors via `fsRnd_tree_antichain_countable`).
2. `fsRandom_preserves_binarySouslinTree`: every ground-model normal binary Souslin tree remains
   a normal binary Souslin tree in `M[G]`.
3. `exists_ctm_modelA_fsRandom`: over `L`, the length-`ω₂` FS iteration of single-real random
   forcing produces a CTM `M` realizing the upper-right / high-meagre diagonal corner
   `(cov(ℳ) > ℵ₁, non(ℳ) > ℵ₁)` while retaining the shared Cohen+Random core:
   * `¬ CH`, `𝔠 = 2^{ℵ₁} = ℵ₂`, `¬ (ℵ_ω ≤ 2^𝔠)`,
   * `¬ (cov(ℳ) = ℵ₁)`, `¬ (𝔡 = ℵ₁)`, `¬ ExistsSierpinskiSet`,
   * `¬ (non(ℳ) = ℵ₁)`, `¬ ExistsLuzinSet`,
   * `𝔟 = 𝔰 = 𝔱 = ℵ₁`,
   * `ExistsBinarySouslinTree`.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver.
Codex (OpenAI's AI model) added the splitting number under the same direction.
-/

@[expose] public section

namespace TopologyByExample.Forcing

open ZFSet

universe u

section FSRandomModel

/-! ## Section 1: Productive CCC and Souslin Tree Preservation -/

/-- Subhelper: in a generic extension `M[H]` of `P_β × Tpos`, two distinct elements of the
projected antichain cannot have random trees whose intersection has positive measure. -/
private theorem fsRandom_prod_succ_no_posMeas (M : CTM.{u}) {book β A A₁ e f eβ : ZFSet.{u}}
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
    (hβ2 : β ∈ aleph2In M.carrier)
    (hβIns : insert β β ∈ insert (aleph2In M.carrier) (aleph2In M.carrier))
    (Tpos : ForcingPoset M.carrier)
    (heβFunc : ZFSet.IsFunc (aleph1In M.carrier) (fsRndTreeNames M.carrier β) eβ)
    (hAnti : (b3ProdPoset (fsIterPoset M.carrier book hBookM hBookFunc (insert β β) hβIns)
      Tpos).IsAntichain A)
    (hA₁Def : A₁ = ZFSet.sep (fun x =>
      ∃ p ∈ (fsIterPoset M.carrier book hBookM hBookFunc (insert β β) hβIns).P,
      ∃ t ∈ Tpos.P, x = ZFSet.pair p t ∧ β ∈ dom p) A)
    (heInj : IsInjection (aleph1In M.carrier) A₁ e)
    (hfSpec : ∀ ξ ∈ aleph1In M.carrier,
      ∃ p ∈ (fsIterPoset M.carrier book hBookM hBookFunc (insert β β) hβIns).P,
      ∃ t ∈ Tpos.P, apply e ξ = ZFSet.pair p t ∧ ZFSet.pair p t ∈ A₁ ∧
        ∀ y, ZFSet.pair ξ y ∈ f ↔ y = ZFSet.pair (restrict p β) t)
    {H : Set ZFSet.{u}}
    (hH : IsGeneric (b3ProdPoset (fsIterPoset M.carrier book hBookM hBookFunc β
      (ZFSet.mem_insert_of_mem _ hβ2)) Tpos) H)
    (hEvalAt :
      (∀ ξ ∈ aleph1In M.carrier, ∀ η ∈ aleph1In M.carrier,
        ZFSet.pair ξ η ∈ fsEvalRel M.carrier (apply book β)
            (genericSet (fsIterPoset M.carrier book hBookM hBookFunc β
              (ZFSet.mem_insert_of_mem _ hβ2)) { p | ∃ q ∈ Tpos.P, ZFSet.pair p q ∈ H }) ↔
          fsRndEffTree eβ (genericSet (fsIterPoset M.carrier book hBookM hBookFunc β
            (ZFSet.mem_insert_of_mem _ hβ2)) { p | ∃ q ∈ Tpos.P, ZFSet.pair p q ∈ H }) ξ ⊆
          fsRndEffTree eβ (genericSet (fsIterPoset M.carrier book hBookM hBookFunc β
            (ZFSet.mem_insert_of_mem _ hβ2)) { p | ∃ q ∈ Tpos.P, ZFSet.pair p q ∈ H }) η) ∧
      (∀ Q ∈ (M.extend (fsIterPoset M.carrier book hBookM hBookFunc β
            (ZFSet.mem_insert_of_mem _ hβ2)) (b3ProdPoset_fst_generic hH).1).carrier,
        rndIsPrunedTree Q → 0 < fsRndMeas Q →
        ∃ ξ ∈ aleph1In M.carrier,
          fsRndEffTree eβ (genericSet (fsIterPoset M.carrier book hBookM hBookFunc β
            (ZFSet.mem_insert_of_mem _ hβ2)) { p | ∃ q ∈ Tpos.P, ZFSet.pair p q ∈ H }) ξ = Q))
    {ξ₁ ξ₂ η₁ η₂ p₁ p₂ t₁ t₂ y₁ y₂ : ZFSet.{u}}
    (hξ₁1 : ξ₁ ∈ aleph1In M.carrier) (hξ₂1 : ξ₂ ∈ aleph1In M.carrier) (hne : ξ₁ ≠ ξ₂)
    (hη₁1 : η₁ ∈ aleph1In M.carrier) (hη₂1 : η₂ ∈ aleph1In M.carrier)
    (hp₁P : p₁ ∈ (fsIterPoset M.carrier book hBookM hBookFunc (insert β β) hβIns).P)
    (hp₂P : p₂ ∈ (fsIterPoset M.carrier book hBookM hBookFunc (insert β β) hβIns).P)
    (ht₁T : t₁ ∈ Tpos.P) (ht₂T : t₂ ∈ Tpos.P)
    (hξ₁e : ZFSet.pair ξ₁ (ZFSet.pair p₁ t₁) ∈ e) (hξ₂e : ZFSet.pair ξ₂ (ZFSet.pair p₂ t₂) ∈ e)
    (hβη₁ : ZFSet.pair β η₁ ∈ p₁) (hβη₂ : ZFSet.pair β η₂ ∈ p₂)
    (hy₁H : y₁ ∈ H) (hξ₁y₁ : ZFSet.pair ξ₁ y₁ ∈ f)
    (hy₂H : y₂ ∈ H) (hξ₂y₂ : ZFSet.pair ξ₂ y₂ ∈ f) :
    let Pβ := fsIterPoset M.carrier book hBookM hBookFunc β (ZFSet.mem_insert_of_mem _ hβ2)
    let GSet := genericSet Pβ { p | ∃ q ∈ Tpos.P, ZFSet.pair p q ∈ H }
    fsRndMeas (fsRndEffTree eβ GSet η₁ ∩ fsRndEffTree eβ GSet η₂) = 0 := by
  let Pβ := fsIterPoset M.carrier book hBookM hBookFunc β (ZFSet.mem_insert_of_mem _ hβ2)
  let Prodβ := b3ProdPoset Pβ Tpos
  have : TransitiveModel M.carrier := M.model
  have hβM : β ∈ M.carrier := TransitiveModel.trans aleph2In_mem hβ2
  have hInsM : insert β β ∈ M.carrier := TransitiveModel.insert_mem hβM hβM
  let Gβ : Set ZFSet.{u} := { p | ∃ q ∈ Tpos.P, ZFSet.pair p q ∈ H }
  have hGβ : IsGeneric Pβ Gβ := (b3ProdPoset_fst_generic hH).1
  let GSet := genericSet Pβ Gβ
  by_contra hne0
  let MK := (M.extend Pβ hGβ).carrier
  have : TransitiveModel MK := (M.extend Pβ hGβ).model
  have hSubK : M.carrier ⊆ MK := subset_genericExtension Pβ hGβ.toIsFilter.one_mem
  have hGSetMK : GSet ∈ MK := genericSet_mem_genericExtension Pβ hGβ.toIsFilter
  have hPos : 0 < fsRndMeas (fsRndEffTree eβ GSet η₁ ∩ fsRndEffTree eβ GSet η₂) :=
    lt_of_le_of_ne (fsRndMeas_eq_rndMeas _ ▸ rndMeas_nonneg _) (Ne.symm hne0)
  have hITree : rndIsTree (fsRndEffTree eβ GSet η₁ ∩ fsRndEffTree eβ GSet η₂) :=
    rndIsTree_inter (fsRndEffTree_isPrunedTree eβ GSet η₁).1
      (fsRndEffTree_isPrunedTree eβ GSet η₂).1
  let Q := rndPrune (fsRndEffTree eβ GSet η₁ ∩ fsRndEffTree eβ GSet η₂)
  have hQMK : Q ∈ MK := rndPrune_mem (TransitiveModel.inter_mem
    (fsRndEffTree_mem_ext hSubK hβM heβFunc hη₁1 hGSetMK)
    (fsRndEffTree_mem_ext hSubK hβM heβFunc hη₂1 hGSetMK))
  have hQPr : rndIsPrunedTree Q := rndPrune_isPrunedTree_of_pos hITree
    (fsRndMeas_eq_rndMeas _ ▸ hPos)
  have hQPos : 0 < fsRndMeas Q := by
    rw [fsRndMeas_eq_rndMeas, rndMeas_rndPrune hITree]; exact fsRndMeas_eq_rndMeas _ ▸ hPos
  obtain ⟨hRel, hSurj⟩ := hEvalAt
  obtain ⟨ζ, hζ1, hζEq⟩ := hSurj Q hQMK hQPr hQPos
  have hζ1' := (hRel ζ hζ1 η₁ hη₁1).mpr
    (hζEq ▸ fun s hs => (ZFSet.mem_inter.mp (ZFSet.sep_subset hs)).1)
  have hζ2' := (hRel ζ hζ1 η₂ hη₂1).mpr
    (hζEq ▸ fun s hs => (ZFSet.mem_inter.mp (ZFSet.sep_subset hs)).2)
  obtain ⟨_, _, u₁, hu₁F, hu₁G⟩ := mem_fsEvalRel.mp hζ1'
  obtain ⟨_, _, u₂, hu₂F, hu₂G⟩ := mem_fsEvalRel.mp hζ2'
  obtain ⟨s₁, _, hU1H⟩ := (mem_genericSet hGβ.subset).mp hu₁G
  obtain ⟨s₂, _, hU2H⟩ := (mem_genericSet hGβ.subset).mp hu₂G
  obtain ⟨p₁', _, t₁', _, hE1', hA1', hF1⟩ := hfSpec ξ₁ hξ₁1
  obtain ⟨p₂', _, t₂', _, hE2', hA2', hF2⟩ := hfSpec ξ₂ hξ₂1
  have hE1Eq := (isFunction_of_isFunc heInj.1).2 ξ₁ _ _ hξ₁e
    (hE1' ▸ pair_apply_mem (isFunction_of_isFunc heInj.1)
      ((dom_eq_of_isFunc heInj.1).symm ▸ hξ₁1))
  have hE2Eq := (isFunction_of_isFunc heInj.1).2 ξ₂ _ _ hξ₂e
    (hE2' ▸ pair_apply_mem (isFunction_of_isFunc heInj.1)
      ((dom_eq_of_isFunc heInj.1).symm ▸ hξ₂1))
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE1Eq; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE2Eq
  have hy₁Eq := (hF1 y₁).mp hξ₁y₁; have hy₂Eq := (hF2 y₂).mp hξ₂y₂
  obtain ⟨w₁, hw₁H, hw₁y₁, hw₁y₂⟩ := hH.directed hy₁H hy₂H
  obtain ⟨w₂, hw₂H, hw₂u₁, hw₂u₂⟩ := hH.directed hU1H hU2H
  obtain ⟨w, hwH, hww₁, hww₂⟩ := hH.directed hw₁H hw₂H
  obtain ⟨u, huPβ, s, hsT, rfl⟩ := ZFSet.mem_prod.mp (hH.subset hwH)
  have hwy₁ := Prodβ.le_trans hww₁ hw₁y₁; rw [hy₁Eq] at hwy₁
  have hwy₂ := Prodβ.le_trans hww₁ hw₁y₂; rw [hy₂Eq] at hwy₂
  have hwu₁ := Prodβ.le_trans hww₂ hw₂u₁; have hwu₂ := Prodβ.le_trans hww₂ hw₂u₂
  have hup₁ := (b3ProdPoset_le_iff.mp hwy₁).2.2.2.2.1
  have hup₂ := (b3ProdPoset_le_iff.mp hwy₂).2.2.2.2.1
  have hst₁ := (b3ProdPoset_le_iff.mp hwy₁).2.2.2.2.2
  have hst₂ := (b3ProdPoset_le_iff.mp hwy₂).2.2.2.2.2
  have huu₁ := (b3ProdPoset_le_iff.mp hwu₁).2.2.2.2.1
  have huu₂ := (b3ProdPoset_le_iff.mp hwu₂).2.2.2.2.1
  have hApp1 : apply p₁ β = η₁ := apply_eq_of_mem ((mem_fsDomain hInsM).mp hp₁P).2.2.1 hβη₁
  have hApp2 : apply p₂ β = η₂ := apply_eq_of_mem ((mem_fsDomain hInsM).mp hp₂P).2.2.1 hβη₂
  have hF1Mem : FSNameMem (fsDomain M.carrier β) (fsIterLe M.carrier book β) (apply book β)
      u ζ (apply p₁ β) := by
    rw [hApp1]; intro q hq hqu
    exact ⟨q, hq, Pβ.le_refl q hq, u₁, hu₁F,
      hGβ.subset ⟨s₁, (ZFSet.pair_mem_prod.mp (hH.subset hU1H)).2, hU1H⟩, Pβ.le_trans hqu huu₁⟩
  have hF2Mem : FSNameMem (fsDomain M.carrier β) (fsIterLe M.carrier book β) (apply book β)
      u ζ (apply p₂ β) := by
    rw [hApp2]; intro q hq hqu
    exact ⟨q, hq, Pβ.le_refl q hq, u₂, hu₂F,
      hGβ.subset ⟨s₂, (ZFSet.pair_mem_prod.mp (hH.subset hU2H)).2, hU2H⟩, Pβ.le_trans hqu huu₂⟩
  have hP1Comp := b3_fsIter_succ_amalgamate hBookM hBookFunc hβ2 hβIns hp₁P hp₂P huPβ
    hup₁ hup₂ hζ1 (fun _ => ⟨fun _ => hF1Mem, fun _ => hF2Mem⟩)
  have hnePt : ZFSet.pair p₁ t₁ ≠ ZFSet.pair p₂ t₂ := fun h =>
    hne (heInj.2 ξ₁ hξ₁1 ξ₂ hξ₂1 (ZFSet.pair p₁ t₁) hA1' hξ₁e (h ▸ hξ₂e))
  exact hAnti.2 _ (ZFSet.mem_sep.mp (hA₁Def ▸ hA1')).1 _ (ZFSet.mem_sep.mp (hA₁Def ▸
    hA2')).1 hnePt
    ((b3ProdPoset_compat_iff hp₁P ht₁T hp₂P ht₂T).mpr ⟨hP1Comp, ⟨s, hsT, hst₁, hst₂⟩⟩)

/-- Successor-step generic boundedness for productive ccc of FS-iterated random forcing:
in any generic extension `M[H]` for `P_β × Tpos`, the set of indices `ξ < ω₁^M` with `f(ξ) ∈ H`
injects into a family of random trees with pairwise zero-measure intersections, hence is countable
by `fsRnd_tree_antichain_countable` and therefore bounded below `ω₁^M`. -/
private theorem fsRandom_prod_succ_bounded (M : CTM.{u}) {book β A A₁ e f : ZFSet.{u}}
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
    (hβ2 : β ∈ aleph2In M.carrier)
    (hβIns : insert β β ∈ insert (aleph2In M.carrier) (aleph2In M.carrier))
    (Tpos : ForcingPoset M.carrier)
    (hStage : FSRandomStage M.carrier β (fsIterLe M.carrier book β) (apply book β))
    (hIH : HasCCC M.carrier
      (b3ProdPoset (fsIterPoset M.carrier book hBookM hBookFunc β
        (ZFSet.mem_insert_of_mem _ hβ2)) Tpos))
    (hAnti : (b3ProdPoset (fsIterPoset M.carrier book hBookM hBookFunc (insert β β) hβIns)
      Tpos).IsAntichain A)
    (hA₁M : A₁ ∈ M.carrier)
    (hA₁Def : A₁ = ZFSet.sep (fun x =>
      ∃ p ∈ (fsIterPoset M.carrier book hBookM hBookFunc (insert β β) hβIns).P,
      ∃ t ∈ Tpos.P, x = ZFSet.pair p t ∧ β ∈ dom p) A)
    (heM : e ∈ M.carrier) (heInj : IsInjection (aleph1In M.carrier) A₁ e)
    (hfM : f ∈ M.carrier)
    (hfSpec : ∀ ξ ∈ aleph1In M.carrier,
      ∃ p ∈ (fsIterPoset M.carrier book hBookM hBookFunc (insert β β) hβIns).P,
      ∃ t ∈ Tpos.P, apply e ξ = ZFSet.pair p t ∧ ZFSet.pair p t ∈ A₁ ∧
        ∀ y, ZFSet.pair ξ y ∈ f ↔ y = ZFSet.pair (restrict p β) t)
    {H : Set ZFSet.{u}}
    (hH : IsGeneric (b3ProdPoset (fsIterPoset M.carrier book hBookM hBookFunc β
      (ZFSet.mem_insert_of_mem _ hβ2)) Tpos) H) :
    ∃ γ ∈ aleph1In M.carrier, ∀ ξ ∈ aleph1In M.carrier, γ ∈ ξ →
      ∀ y ∈ (b3ProdPoset (fsIterPoset M.carrier book hBookM hBookFunc β
        (ZFSet.mem_insert_of_mem _ hβ2)) Tpos).P, ZFSet.pair ξ y ∈ f → y ∉ H := by
  let Pβ := fsIterPoset M.carrier book hBookM hBookFunc β (ZFSet.mem_insert_of_mem _ hβ2)
  let Pβ1 := fsIterPoset M.carrier book hBookM hBookFunc (insert β β) hβIns
  let Prodβ := b3ProdPoset Pβ Tpos
  have : TransitiveModel M.carrier := M.model
  have h1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hW : ZFSet.omega.{u} ∈ M.carrier := TransitiveModel.omega_mem
  have hβM : β ∈ M.carrier := TransitiveModel.trans aleph2In_mem hβ2
  have hInsM : insert β β ∈ M.carrier := TransitiveModel.insert_mem hβM hβM
  let MH := (M.extend Prodβ hH).carrier
  have : TransitiveModel MH := (M.extend Prodβ hH).model
  have hSubH : M.carrier ⊆ MH := subset_genericExtension Prodβ hH.one_mem
  have h1EqH : aleph1In MH = aleph1In M.carrier := ccc_aleph1In_eq M Prodβ hIH hH
  have hHSetMH : genericSet Prodβ H ∈ MH := genericSet_mem_genericExtension Prodβ hH.toIsFilter
  let Gβ : Set ZFSet.{u} := { p | ∃ q ∈ Tpos.P, ZFSet.pair p q ∈ H }
  have hGβ : IsGeneric Pβ Gβ := (b3ProdPoset_fst_generic hH).1
  let GSet := genericSet Pβ Gβ
  have hGSetEq : GSet = ZFSet.sep (fun p => ∃ q ∈ Tpos.P, ZFSet.pair p q ∈ genericSet Prodβ H)
      Pβ.P := by
    ext p; simp only [GSet, ZFSet.mem_sep]
    constructor
    · intro hp
      have hpG := (mem_genericSet hGβ.subset).mp hp
      have hpP := hGβ.subset hpG
      obtain ⟨q, hqT, hpqH⟩ := hpG
      exact ⟨hpP, q, hqT, (mem_genericSet hH.subset).mpr hpqH⟩
    · rintro ⟨_, q, hqT, hpqH⟩
      exact (mem_genericSet hGβ.subset).mpr ⟨q, hqT, (mem_genericSet hH.subset).mp hpqH⟩
  have hGSetMH : GSet ∈ MH := by
    rw [hGSetEq]
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ∃ q ∈ ρ 1, ZFSet.pair (ρ 0) q ∈ ρ 2) :=
      PureDelta0.bex 1 (PureDelta0.pair_mem 1 0 3)
    have hD1 := hRaw.toDefinable1 (M := MH) [Tpos.P, genericSet Prodβ H] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl
      · exact hSubH Tpos.P_mem
      · exact hHSetMH)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      (hSubH Pβ.P_mem)
  obtain ⟨eβ, heβM, heβFunc, _, hEvalSpec⟩ := fsRandomStage_eval_spec M hBookM hBookFunc hβ2 hStage
  let SH := ZFSet.sep (fun ξ => ∃ y ∈ genericSet Prodβ H, ZFSet.pair ξ y ∈ f) (aleph1In M.carrier)
  have hSHMH : SH ∈ MH := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ∃ y ∈ ρ 1, ZFSet.pair (ρ 0) y ∈ ρ 2) :=
      PureDelta0.bex 1 (PureDelta0.pair_mem 1 0 3)
    have hD1 := hRaw.toDefinable1 (M := MH) [genericSet Prodβ H, f] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl
      · exact hHSetMH
      · exact hSubH hfM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      (hSubH h1M)
  let mapEta := ZFSet.sep (fun z => ∃ ξ ∈ SH, ∃ η ∈ aleph1In M.carrier, z = ZFSet.pair ξ η ∧
      ∃ p ∈ Pβ1.P, ∃ t ∈ Tpos.P, ZFSet.pair ξ (ZFSet.pair p t) ∈ e ∧ ZFSet.pair β η ∈ p)
    (ZFSet.prod SH (aleph1In M.carrier))
  have hMapMH : mapEta ∈ MH := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ ξ ∈ ρ 1, ∃ η ∈ ρ 2, ρ 0 = ZFSet.pair ξ η ∧
          ∃ p ∈ ρ 3, ∃ t ∈ ρ 4, ∃ pt ∈ ρ 5, pt = ZFSet.pair p t ∧
            ZFSet.pair ξ pt ∈ ρ 6 ∧ ZFSet.pair (ρ 7) η ∈ p) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex 5 (PureDelta0.bex 7 (PureDelta0.bex 9 ((PureDelta0.isPair 2 1 0).and
          ((PureDelta0.pair_mem 4 0 11).and (PureDelta0.pair_mem 12 3 2))))))))
    have hD1 := hRaw.toDefinable1 (M := MH)
      [SH, aleph1In M.carrier, Pβ1.P, Tpos.P, A₁, e, β] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl
        · exact hSHMH
        · exact hSubH h1M
        · exact hSubH Pβ1.P_mem
        · exact hSubH Tpos.P_mem
        · exact hSubH hA₁M
        · exact hSubH heM
        · exact hSubH hβM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
      refine exists_congr fun ξ => and_congr_right fun _ => exists_congr fun η =>
        and_congr_right fun _ => and_congr_right fun _ => exists_congr fun p =>
        and_congr_right fun _ => exists_congr fun t => and_congr_right fun _ => ?_
      exact ⟨fun ⟨_, _, hE, hM, hR⟩ => ⟨hE ▸ hM, hR⟩, fun ⟨hM, hR⟩ =>
        ⟨ZFSet.pair p t, (ZFSet.pair_mem_prod.mp (heInj.1.1 hM)).2, rfl, hM, hR⟩⟩)
      (TransitiveModel.prod_mem hSHMH (hSubH h1M))
  have hNoPosMeas : ∀ ξ₁ ∈ SH, ∀ ξ₂ ∈ SH, ξ₁ ≠ ξ₂ → ∀ η₁ η₂,
      ZFSet.pair ξ₁ η₁ ∈ mapEta → ZFSet.pair ξ₂ η₂ ∈ mapEta →
      fsRndMeas (fsRndEffTree eβ GSet η₁ ∩ fsRndEffTree eβ GSet η₂) = 0 := by
    intro ξ₁ hξ₁SH ξ₂ hξ₂SH hne η₁ η₂ h1 h2
    obtain ⟨_, _, _, _, hη₁1, hp1, p₁, hp₁P, t₁, ht₁T, hξ₁e, hβη₁⟩ := ZFSet.mem_sep.mp h1
    obtain ⟨_, _, _, _, hη₂1, hp2, p₂, hp₂P, t₂, ht₂T, hξ₂e, hβη₂⟩ := ZFSet.mem_sep.mp h2
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2
    obtain ⟨hξ₁1, y₁, hy₁H, hξ₁y₁⟩ := ZFSet.mem_sep.mp hξ₁SH
    obtain ⟨hξ₂1, y₂, hy₂H, hξ₂y₂⟩ := ZFSet.mem_sep.mp hξ₂SH
    exact fsRandom_prod_succ_no_posMeas M hBookM hBookFunc hβ2 hβIns Tpos heβFunc hAnti hA₁Def
      heInj hfSpec hH (hEvalSpec Gβ hGβ) hξ₁1 hξ₂1 hne hη₁1 hη₂1 hp₁P hp₂P ht₁T ht₂T hξ₁e hξ₂e
      hβη₁ hβη₂ ((mem_genericSet hH.subset).mp hy₁H) hξ₁y₁ ((mem_genericSet hH.subset).mp hy₂H)
      hξ₂y₂
  let Img := ran mapEta
  have hImgMH : Img ∈ MH := ran_mem hMapMH
  have hImgSub : Img ⊆ aleph1In M.carrier := fun η hη => by
    obtain ⟨ξ, hξη⟩ := mem_ran.mp hη
    exact (ZFSet.pair_mem_prod.mp (ZFSet.sep_subset hξη)).2
  have hMapInj : IsInjection SH Img mapEta := by
    refine ⟨⟨fun z hz => by
      obtain ⟨ξ, hξ, η, _, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.sep_subset hz)
      exact ZFSet.pair_mem_prod.mpr ⟨hξ, mem_ran.mpr ⟨ξ, hz⟩⟩, fun ξ hξSH => ?_⟩,
      fun ξ₁ hξ₁SH ξ₂ hξ₂SH η _ h1 h2 => ?_⟩
    · have hξ1 := (ZFSet.mem_sep.mp hξSH).1
      obtain ⟨p, hpP, t, htT, hEq, hptA₁, _⟩ := hfSpec ξ hξ1
      have hβDom : β ∈ dom p := by
        obtain ⟨_, p', _, t', _, hE, hD⟩ := ZFSet.mem_sep.mp (hA₁Def ▸ hptA₁)
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE; exact hD
      obtain ⟨η, hβη⟩ := mem_dom.mp hβDom
      have hη1 : η ∈ aleph1In M.carrier :=
        (ZFSet.pair_mem_prod.mp (((mem_fsDomain hInsM).mp hpP).2.1 hβη)).2
      have hξpt : ZFSet.pair ξ (ZFSet.pair p t) ∈ e :=
        hEq ▸ pair_apply_mem (isFunction_of_isFunc heInj.1)
          ((dom_eq_of_isFunc heInj.1).symm ▸ hξ1)
      refine ⟨η, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξSH, hη1⟩, ξ, hξSH, η, hη1, rfl,
        p, hpP, t, htT, hξpt, hβη⟩, fun η' hη' => ?_⟩
      obtain ⟨_, _, _, _, _, hp, p', _, t', _, hξpt', hβη'⟩ := ZFSet.mem_sep.mp hη'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp ((isFunction_of_isFunc heInj.1).2 ξ _ _ hξpt' hξpt)
      exact ((mem_fsDomain hInsM).mp hpP).2.2.1.2 β η' η hβη' hβη
    · by_contra hne
      have hZ := hNoPosMeas ξ₁ hξ₁SH ξ₂ hξ₂SH hne η η h1 h2
      have hSelf : fsRndEffTree eβ GSet η ∩ fsRndEffTree eβ GSet η = fsRndEffTree eβ GSet η :=
        ZFSet.ext fun x => by simp only [ZFSet.mem_inter, and_self]
      rw [hSelf] at hZ
      exact ne_of_gt (fsRndEffTree_posMeas eβ GSet η) hZ
  have hImgCnt : IsCountableIn MH Img :=
    fsRnd_tree_antichain_countable hSubH hβM heβM heβFunc hGSetMH hImgMH hImgSub
      fun η₁ hη₁ η₂ hη₂ hne => by
        obtain ⟨ξ₁, h1⟩ := mem_ran.mp hη₁; obtain ⟨ξ₂, h2⟩ := mem_ran.mp hη₂
        have hξ₁ := (ZFSet.pair_mem_prod.mp (ZFSet.sep_subset h1)).1
        have hξ₂ := (ZFSet.pair_mem_prod.mp (ZFSet.sep_subset h2)).1
        have hξne : ξ₁ ≠ ξ₂ := fun h =>
          hne ((isFunction_of_isFunc hMapInj.1).2 ξ₁ η₁ η₂ h1 (h ▸ h2))
        exact hNoPosMeas ξ₁ hξ₁ ξ₂ hξ₂ hξne η₁ η₂ h1 h2
  have hSHCnt : IsCountableIn MH SH :=
    hasInjectionIn_trans hSHMH hImgMH (hSubH hW) ⟨mapEta, hMapMH, hMapInj⟩ hImgCnt
  obtain ⟨γ, hγ1, hγBound⟩ := exists_bound_of_isCountableIn_aleph1 (M := MH) hSHMH
    (h1EqH.symm ▸ ZFSet.sep_subset) hSHCnt
  refine ⟨γ, h1EqH ▸ hγ1, fun ξ hξ1 hγξ y _ hξy hyH => ?_⟩
  have hξSH : ξ ∈ SH := ZFSet.mem_sep.mpr ⟨hξ1, y, (mem_genericSet hH.subset).mpr hyH, hξy⟩
  exact ZFSet.mem_asymm hγξ (hγBound ξ hξSH)

/-- Successor step of productive ccc for FS-iterated random forcing. -/
private theorem fsRandom_prod_hasCCC_succ (M : CTM.{u}) {book β : ZFSet.{u}}
    (Tpos : ForcingPoset M.carrier)
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
    (hβ2 : β ∈ aleph2In M.carrier)
    (hβIns : insert β β ∈ insert (aleph2In M.carrier) (aleph2In M.carrier))
    (hStage : FSRandomStage M.carrier β (fsIterLe M.carrier book β) (apply book β))
    (hIH : HasCCC M.carrier
      (b3ProdPoset (fsIterPoset M.carrier book hBookM hBookFunc β
        (ZFSet.mem_insert_of_mem _ hβ2)) Tpos)) :
    HasCCC M.carrier
      (b3ProdPoset (fsIterPoset M.carrier book hBookM hBookFunc (insert β β) hβIns) Tpos) := by
  let Pβ := fsIterPoset M.carrier book hBookM hBookFunc β (ZFSet.mem_insert_of_mem _ hβ2)
  let Pβ1 := fsIterPoset M.carrier book hBookM hBookFunc (insert β β) hβIns
  let Prodβ := b3ProdPoset Pβ Tpos
  have : TransitiveModel M.carrier := M.model
  have h1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hβM : β ∈ M.carrier := TransitiveModel.trans aleph2In_mem hβ2
  have hInsM : insert β β ∈ M.carrier := TransitiveModel.insert_mem hβM hβM
  have hβSubIns : β ⊆ insert β β := fun γ hγ => ZFSet.mem_insert_of_mem _ hγ
  intro A hAM hAnti
  by_contra hUnc
  let A₀ := ZFSet.sep (fun x => ∃ p ∈ Pβ1.P, ∃ t ∈ Tpos.P, x = ZFSet.pair p t ∧ β ∉ dom p) A
  let A₁ := ZFSet.sep (fun x => ∃ p ∈ Pβ1.P, ∃ t ∈ Tpos.P, x = ZFSet.pair p t ∧ β ∈ dom p) A
  have hA₀M : A₀ ∈ M.carrier := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ p ∈ ρ 1, ∃ t ∈ ρ 2, ρ 0 = ZFSet.pair p t ∧ ρ 3 ∉ dom p) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.mem_dom 5 1).not))
    have hD1 := hRaw.toDefinable1 (M := M.carrier) [Pβ1.P, Tpos.P, β] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl
      · exact Pβ1.P_mem
      · exact Tpos.P_mem
      · exact hβM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
        List.getD_cons_succ]) hAM
  have hA₁M : A₁ ∈ M.carrier := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ p ∈ ρ 1, ∃ t ∈ ρ 2, ρ 0 = ZFSet.pair p t ∧ ρ 3 ∈ dom p) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and (PureDelta0.mem_dom 5 1)))
    have hD1 := hRaw.toDefinable1 (M := M.carrier) [Pβ1.P, Tpos.P, β] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl
      · exact Pβ1.P_mem
      · exact Tpos.P_mem
      · exact hβM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
        List.getD_cons_succ]) hAM
  have hA₀Cnt : IsCountableIn M.carrier A₀ := by
    refine hIH A₀ hA₀M ⟨fun x hx => ?_, fun x₁ hx₁ x₂ hx₂ hne hComp => ?_⟩
    · obtain ⟨_, p, hpP, t, htT, rfl, hβNot⟩ := ZFSet.mem_sep.mp hx
      have hDomSub : dom p ⊆ β := fun γ hγ => by
        have hγIns := (ZFSet.pair_mem_prod.mp (((mem_fsDomain hInsM).mp hpP).2.1
          (mem_dom.mp hγ).choose_spec)).1
        rcases ZFSet.mem_insert_iff.mp hγIns with rfl | hγβ
        · exact (hβNot hγ).elim
        · exact hγβ
      exact ZFSet.pair_mem_prod.mpr ⟨(mem_fsDomain_iff_dom_subset hβM hInsM hβSubIns).mpr ⟨hpP,
        hDomSub⟩, htT⟩
    · obtain ⟨hx₁A, p₁, hp₁, t₁, ht₁, rfl, h1Not⟩ := ZFSet.mem_sep.mp hx₁
      obtain ⟨hx₂A, p₂, hp₂, t₂, ht₂, rfl, h2Not⟩ := ZFSet.mem_sep.mp hx₂
      have hp₁β : p₁ ∈ Pβ.P := (mem_fsDomain_iff_dom_subset hβM hInsM hβSubIns).mpr ⟨hp₁,
        fun γ hγ => by
        rcases ZFSet.mem_insert_iff.mp (ZFSet.pair_mem_prod.mp (((mem_fsDomain hInsM).mp hp₁).2.1
          (mem_dom.mp hγ).choose_spec)).1 with rfl | h
        · exact (h1Not hγ).elim
        · exact h⟩
      have hp₂β : p₂ ∈ Pβ.P := (mem_fsDomain_iff_dom_subset hβM hInsM hβSubIns).mpr ⟨hp₂,
        fun γ hγ => by
        rcases ZFSet.mem_insert_iff.mp (ZFSet.pair_mem_prod.mp (((mem_fsDomain hInsM).mp hp₂).2.1
          (mem_dom.mp hγ).choose_spec)).1 with rfl | h
        · exact (h2Not hγ).elim
        · exact h⟩
      obtain ⟨⟨u, huβ, hu1, hu2⟩, hTComp⟩ := (b3ProdPoset_compat_iff hp₁β ht₁ hp₂β ht₂).mp hComp
      exact hAnti.2 _ hx₁A _ hx₂A hne ((b3ProdPoset_compat_iff hp₁ ht₁ hp₂ ht₂).mpr
        ⟨⟨u, fsDomain_mono hβM hInsM hβSubIns huβ,
          (fsIter_le_iff_of_mem hβIns (ZFSet.mem_insert_of_mem _ hβ2) hβSubIns huβ hp₁β).mpr hu1,
          (fsIter_le_iff_of_mem hβIns (ZFSet.mem_insert_of_mem _ hβ2) hβSubIns huβ hp₂β).mpr hu2⟩,
            hTComp⟩)
  have hA₁Unc : ¬ IsCountableIn M.carrier A₁ := by
    intro hA₁Cnt
    have hSub : A ⊆ A₀ ∪ A₁ := fun x hx => by
      obtain ⟨p, hpP, t, htT, rfl⟩ := ZFSet.mem_prod.mp (hAnti.1 hx)
      by_cases hβIn : β ∈ dom p
      · exact ZFSet.mem_union.mpr (Or.inr (ZFSet.mem_sep.mpr ⟨hx, p, hpP, t, htT, rfl, hβIn⟩))
      · exact ZFSet.mem_union.mpr (Or.inl (ZFSet.mem_sep.mpr ⟨hx, p, hpP, t, htT, rfl, hβIn⟩))
    exact hUnc (isCountableIn_of_subset hAM (TransitiveModel.union_mem hA₀M hA₁M) hSub
      (isCountableIn_union hA₀M hA₁M hA₀Cnt hA₁Cnt))
  obtain ⟨e, heM, heInj⟩ := hasInjectionIn_aleph1_of_not_isCountableIn hA₁M hA₁Unc
  let f := ZFSet.sep (fun z => ∃ ξ ∈ aleph1In M.carrier, ∃ y ∈ Prodβ.P, z = ZFSet.pair ξ y ∧
      ∃ p ∈ Pβ1.P, ∃ t ∈ Tpos.P, ZFSet.pair ξ (ZFSet.pair p t) ∈ e ∧
        ∃ q ∈ Pβ.P, y = ZFSet.pair q t ∧
          (∀ w ∈ q, w ∈ p ∧ ∃ γ ∈ β, ∃ η ∈ aleph1In M.carrier, w = ZFSet.pair γ η) ∧
          (∀ w ∈ p, (∃ γ ∈ β, ∃ η ∈ aleph1In M.carrier, w = ZFSet.pair γ η) → w ∈ q))
    (ZFSet.prod (aleph1In M.carrier) Prodβ.P)
  have hfM : f ∈ M.carrier := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ ξ ∈ ρ 1, ∃ y ∈ ρ 2, ρ 0 = ZFSet.pair ξ y ∧
          ∃ p ∈ ρ 3, ∃ t ∈ ρ 4, ∃ pt ∈ ρ 5, pt = ZFSet.pair p t ∧ ZFSet.pair ξ pt ∈ ρ 6 ∧
            ∃ q ∈ ρ 7, y = ZFSet.pair q t ∧
              (∀ w ∈ q, w ∈ p ∧ ∃ γ ∈ ρ 8, ∃ η ∈ ρ 1, w = ZFSet.pair γ η) ∧
              (∀ w ∈ p, (∃ γ ∈ ρ 8, ∃ η ∈ ρ 1, w = ZFSet.pair γ η) → w ∈ q)) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex 5 (PureDelta0.bex 7 (PureDelta0.bex 9 ((PureDelta0.isPair 2 1 0).and
          ((PureDelta0.pair_mem 4 0 11).and (PureDelta0.bex 12 ((PureDelta0.isPair 0 2 4).and
            ((PureDelta0.ball 0 ((PureDelta0.mem 0 4).and
              (PureDelta0.bex 15 (PureDelta0.bex 9 (PureDelta0.isPair 1 0 2))))).and
             (PureDelta0.ball 3 ((PureDelta0.bex 15 (PureDelta0.bex 9
               (PureDelta0.isPair 1 0 2))).imp (PureDelta0.mem 0 1)))))))))))))
    have hD1 := hRaw.toDefinable1 (M := M.carrier)
      [aleph1In M.carrier, Prodβ.P, Pβ1.P, Tpos.P, A₁, e, Pβ.P, β] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
        · exact h1M
        · exact Prodβ.P_mem
        · exact Pβ1.P_mem
        · exact Tpos.P_mem
        · exact hA₁M
        · exact heM
        · exact Pβ.P_mem
        · exact hβM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
      refine exists_congr fun ξ => and_congr_right fun _ =>
        exists_congr fun y => and_congr_right fun _ => and_congr_right fun _ =>
        exists_congr fun p => and_congr_right fun _ => exists_congr fun t =>
          and_congr_right fun _ =>
        ⟨fun ⟨_, _, hE, hM, hR⟩ => ⟨hE ▸ hM, hR⟩, fun ⟨hM, hR⟩ =>
          ⟨ZFSet.pair p t, (ZFSet.pair_mem_prod.mp (heInj.1.1 hM)).2, rfl, hM, hR⟩⟩)
      (TransitiveModel.prod_mem h1M Prodβ.P_mem)
  have hfSpec : ∀ ξ ∈ aleph1In M.carrier, ∃ p ∈ Pβ1.P, ∃ t ∈ Tpos.P,
      apply e ξ = ZFSet.pair p t ∧ ZFSet.pair p t ∈ A₁ ∧
      ∀ y, ZFSet.pair ξ y ∈ f ↔ y = ZFSet.pair (restrict p β) t := fun ξ hξ => by
    have hξe :=
      pair_apply_mem (isFunction_of_isFunc heInj.1) ((dom_eq_of_isFunc heInj.1).symm ▸ hξ)
    have heA₁ : apply e ξ ∈ A₁ := (ZFSet.pair_mem_prod.mp (heInj.1.1 hξe)).2
    obtain ⟨_, p, hpP, t, htT, hEq, _⟩ := ZFSet.mem_sep.mp heA₁
    refine ⟨p, hpP, t, htT, hEq, hEq ▸ heA₁, fun y => ?_⟩
    simp only [f, ZFSet.mem_sep, ZFSet.pair_mem_prod]
    constructor
    · rintro ⟨_, _, _, _, _, hpq, p', _, t', _, hξpt, q, _, rfl, h1, h2⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq
      have hptEq := (isFunction_of_isFunc heInj.1).2 ξ (ZFSet.pair p' t') (apply e ξ) hξpt hξe
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hptEq.trans hEq)
      congr 1; ext w; constructor
      · intro hw; obtain ⟨hwp, γ, hγβ, η, _, rfl⟩ := h1 w hw
        exact mem_restrict.mpr ⟨hwp, γ, hγβ, η, rfl⟩
      · intro hw; obtain ⟨hwp, γ, hγβ, η, rfl⟩ := mem_restrict.mp hw
        exact h2 _ hwp ⟨γ, hγβ, η,
          (ZFSet.pair_mem_prod.mp (((mem_fsDomain hInsM).mp hpP).2.1 hwp)).2, rfl⟩
    · rintro rfl
      have hqP := restrict_mem_fsDomain hInsM hβM hβSubIns hpP
      refine ⟨⟨hξ, ZFSet.pair_mem_prod.mpr ⟨hqP, htT⟩⟩, ξ, hξ, ZFSet.pair (restrict p β) t,
        ZFSet.pair_mem_prod.mpr ⟨hqP, htT⟩, rfl, p, hpP, t, htT, hEq ▸ hξe, restrict p β, hqP,
        rfl, fun w hw => let ⟨hwp, γ, hγβ, η, hE⟩ := mem_restrict.mp hw
          ⟨hwp, γ, hγβ, η,
            (ZFSet.pair_mem_prod.mp (((mem_fsDomain hInsM).mp hpP).2.1 (hE ▸ hwp))).2, hE⟩,
        fun w hwp ⟨γ, hγβ, η, _, hE⟩ => mem_restrict.mpr ⟨hwp, γ, hγβ, η, hE⟩⟩
  exact b3_fsIter_prod_succ_contra M Prodβ hIH hfM
    (fun ξ hξ1 => by
      obtain ⟨p, hpP, t, htT, _, _, hfγ⟩ := hfSpec ξ hξ1
      exact ⟨ZFSet.pair (restrict p β) t,
        ZFSet.pair_mem_prod.mpr ⟨restrict_mem_fsDomain hInsM hβM hβSubIns hpP, htT⟩,
        (hfγ _).mpr rfl⟩)
    (fun H hH => fsRandom_prod_succ_bounded M hBookM hBookFunc hβ2 hβIns Tpos hStage hIH hAnti
      hA₁M rfl heM heInj hfM hfSpec hH)

/-- **Productive CCC for FS-Iterated Random Forcing**: for any ccc poset `Tpos` in `M` and every
`α ≤ ω₂^M`, `b3ProdPoset (fsIterPoset M book α) Tpos` is ccc in `M`. -/
theorem fsRandom_prod_hasCCC (M : CTM.{u}) {book : ZFSet.{u}}
    (Tpos : ForcingPoset M.carrier) (hTCCC : HasCCC M.carrier Tpos)
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
    (hAllStage : ∀ β ∈ aleph2In M.carrier,
      FSRandomStage M.carrier β (fsIterLe M.carrier book β) (apply book β)) :
    ∀ (α : ZFSet.{u}) (hα : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier)),
      HasCCC M.carrier (b3ProdPoset (fsIterPoset M.carrier book hBookM hBookFunc α hα) Tpos) := by
  intro α hα
  refine ZFSet.mem_wf.induction
    (C := fun γ => ∀ hγ : γ ∈ insert (aleph2In M.carrier) (aleph2In M.carrier),
      HasCCC M.carrier (b3ProdPoset (fsIterPoset M.carrier book hBookM hBookFunc γ hγ) Tpos))
    α (fun γ ih hγ => ?_) hα
  have hω2Ord := isOrdinal_aleph2In (M := M.carrier)
  have hγOrd : ZFSet.IsOrdinal γ := by
    rcases ZFSet.mem_insert_iff.mp hγ with rfl | h
    · exact hω2Ord
    · exact hω2Ord.mem h
  by_cases hZero : γ = ∅
  · subst hZero
    have : TransitiveModel M.carrier := M.model
    let P0 := fsIterPoset M.carrier book hBookM hBookFunc ∅ hγ
    have hP0SC : IsSigmaCentredIn M.carrier P0 := by
      refine ⟨{P0.P}, TransitiveModel.singleton_mem P0.P_mem,
        isCountableIn_of_isFiniteIn (TransitiveModel.singleton_mem P0.P_mem)
          (isFiniteIn_insert P0.P_mem (TransitiveModel.empty_mem M.carrier) isFiniteIn_empty),
        fun C hC => ?_, fun p hp => ⟨P0.P, ZFSet.mem_singleton.mpr rfl, hp⟩⟩
      rw [ZFSet.mem_singleton.mp hC]
      refine ⟨fun _ h => h, fun F _ hFSub _ => ⟨∅, P0.one_mem_P, fun p hpF => ?_⟩⟩
      have hp0 : p = ∅ := by
        obtain ⟨_, hpSub, _, _⟩ :=
          (mem_fsDomain (TransitiveModel.empty_mem M.carrier)).mp (hFSub hpF)
        exact ZFSet.ext fun z => ⟨fun hz => by
          obtain ⟨γ', hγ', _, _, rfl⟩ := ZFSet.mem_prod.mp (hpSub hz)
          exact (ZFSet.notMem_empty _ hγ').elim, fun h => (ZFSet.notMem_empty _ h).elim⟩
      exact hp0 ▸ P0.le_refl ∅ P0.one_mem_P
    exact b3_prod_hasCCC_of_sigmaCentred P0 Tpos hP0SC hTCCC
  · by_cases hLim : ∀ β ∈ γ, insert β β ∈ γ
    · exact b3_fsIter_prod_hasCCC_limit Tpos hBookM hBookFunc hγ hZero hLim fun β hβ => ih β hβ _
    · push Not at hLim
      obtain ⟨β, hβγ, hInsNot⟩ := hLim
      have hγEq : γ = insert β β := by
        have hβOrd := hγOrd.mem hβγ
        have hInsOrd : ZFSet.IsOrdinal (insert β β) :=
          ZFSet.isOrdinal_iff_forall_mem_isOrdinal.mpr
            ⟨fun x hx y hy => by
              rcases ZFSet.mem_insert_iff.mp hx with rfl | h
              · exact ZFSet.mem_insert_of_mem _ hy
              · exact ZFSet.mem_insert_of_mem _ (hβOrd.isTransitive _ h hy),
             fun x hx => (ZFSet.mem_insert_iff.mp hx).elim (· ▸ hβOrd) (fun h => hβOrd.mem h)⟩
        rcases ZFSet.IsOrdinal.mem_trichotomous hInsOrd hγOrd with hlt | heq | hgt
        · exact (hInsNot hlt).elim
        · exact heq.symm
        · rcases ZFSet.mem_insert_iff.mp hgt with hE | hL
          · exact (ZFSet.mem_irrefl β (hE ▸ hβγ)).elim
          · exact (ZFSet.mem_irrefl γ (hγOrd.isTransitive _ hβγ hL)).elim
      have hβ2 : β ∈ aleph2In M.carrier := by
        rcases ZFSet.mem_insert_iff.mp hγ with rfl | h
        · exact hβγ
        · exact hω2Ord.isTransitive _ h hβγ
      subst hγEq
      exact fsRandom_prod_hasCCC_succ M Tpos hBookM hBookFunc hβ2 hγ (hAllStage β hβ2)
        (ih β (ZFSet.mem_insert _ _) (ZFSet.mem_insert_of_mem _ hβ2))

/-- **Souslin Tree Preservation for FS-Iterated Random Forcing**: every ground-model normal binary
Souslin tree remains a normal binary Souslin tree in `M[G]`. -/
theorem fsRandom_preserves_binarySouslinTree (M : CTM.{u}) {book T : ZFSet.{u}}
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
    (hAllStage : ∀ β ∈ aleph2In M.carrier,
      FSRandomStage M.carrier β (fsIterLe M.carrier book β) (apply book β))
    {α : ZFSet.{u}} (hα : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier))
    {G : Set ZFSet.{u}} (hG : IsGeneric (fsIterPoset M.carrier book hBookM hBookFunc α hα) G)
    (hTM : T ∈ M.carrier) (hST : IsBinarySouslinTreeIn M.carrier T) :
    IsBinarySouslinTreeIn (M.extend
      (fsIterPoset M.carrier book hBookM hBookFunc α hα) hG).carrier T :=
  b3_prod_souslinTreePoset_hasCCC_preserves_binarySouslinTree M
    (fsIterPoset M.carrier book hBookM hBookFunc α hα) hTM hST
    (fsRandom_prod_hasCCC M (b3SouslinTreePoset T hTM hST) (b3SouslinTreePoset_hasCCC T hTM hST)
      hBookM hBookFunc hAllStage α hα) hG

/-! ## Section 2: Model A Complete Consistency Theorem -/

/-- **Model A (Length-`ω₂` Finite-Support Iteration of Single-Real Random Forcing over `L`)**:
there exists a countable transitive model `M ⊨ ZFC` realizing the upper-right / high-meagre
diagonal corner `(cov(ℳ) > ℵ₁, non(ℳ) > ℵ₁)` while preserving the full shared Cohen+Random core:

* **Cardinal arithmetic**: `¬ CH`, `𝔠 = ℵ₂`, `2^{ℵ₁} = 𝔠`, `¬ (ℵ_ω ≤ 2^𝔠)`.
* **High meagre / random invariants**: `¬ (cov(ℳ) = ℵ₁)`, `¬ (𝔡 = ℵ₁)`, `¬ ExistsSierpinskiSet`,
  `¬ (non(ℳ) = ℵ₁)`, `¬ ExistsLuzinSet`.
* **Low bounding, splitting and tower invariants**: `𝔟 = 𝔰 = 𝔱 = ℵ₁`.
* **Souslin tree**: `ExistsBinarySouslinTree`. -/
theorem exists_ctm_modelA_fsRandom :
    ∃ M : CTM.{u},
      ¬ CHIn M.carrier ∧
      ContinuumEqAleph2In M.carrier ∧
      PowerAleph1EqContinuumIn M.carrier ∧
      ¬ PowerContinuumGeAlephOmegaIn M.carrier ∧
      ¬ MeagreCoveringEqAleph1In M.carrier ∧
      ¬ DominatingNumberEqAleph1In M.carrier ∧
      ¬ ExistsSierpinskiSetIn M.carrier ∧
      ¬ MeagreUniformityEqAleph1In M.carrier ∧
      ¬ ExistsLuzinSetIn M.carrier ∧
      BoundingNumberEqAleph1In M.carrier ∧
      SplittingNumberEqAleph1In M.carrier ∧
      TowerNumberEqAleph1In M.carrier ∧
      ExistsBinarySouslinTreeIn M.carrier := by
  obtain ⟨M₀, _, hGCH, _, hDiam⟩ := exists_ctm_constructible.{u}
  have : TransitiveModel M₀.carrier := M₀.model
  have hCH : CHIn M₀.carrier := gchIn_implies_chIn hGCH
  obtain ⟨T, hTM, hST⟩ := diamondIn_implies_existsBinarySouslinTreeIn hDiam
  obtain ⟨book, hBookM, hBookFunc, hAllStage, hAllGood⟩ := exists_fsRandomBook_of_ch M₀ hCH
  obtain ⟨eBook, heBookM, heBookFunc, hAllStageWith⟩ :=
    exists_fsRandomEnumBook hBookM hBookFunc hAllStage
  obtain ⟨bitIdx, hBitM, hBitFunc, hBitSpec⟩ :=
    exists_fsRndBitIdx heBookM heBookFunc hAllStageWith
  let hω2Ins : aleph2In M₀.carrier ∈ insert (aleph2In M₀.carrier) (aleph2In M₀.carrier) :=
    ZFSet.mem_insert _ _
  let P₂ := fsIterPoset M₀.carrier book hBookM hBookFunc (aleph2In M₀.carrier) hω2Ins
  obtain ⟨G, hG, _⟩ := exists_generic M₀ P₂ P₂.one_mem_P
  let MG := M₀.extend P₂ hG
  have hSubMG : M₀.carrier ⊆ MG.carrier := subset_genericExtension P₂ hG.one_mem
  obtain ⟨hC2, hP1, hNotCH, hNotPowGe⟩ :=
    fsRandom_cardinals M₀ hGCH hBookM hBookFunc heBookFunc hAllStageWith hAllGood
      hBitM hBitFunc hBitSpec hG
  exact ⟨MG, hNotCH, hC2, hP1, hNotPowGe,
    fsRandom_not_meagreCoveringEqAleph1In M₀ hBookM hBookFunc heBookFunc hAllStageWith hAllGood
      hBitM hBitFunc hBitSpec hG,
    fsRandom_not_dominatingNumberEqAleph1In M₀ hBookM hBookFunc heBookFunc hAllStageWith hAllGood
      hBitM hBitFunc hBitSpec hG,
    fsRandom_not_existsSierpinskiSetIn M₀ hBookM hBookFunc heBookFunc hAllStageWith hAllGood
      hBitM hBitFunc hBitSpec hG,
    fsRandom_not_meagreUniformityEqAleph1In M₀ hBookM hBookFunc heBookFunc hAllStageWith hAllGood
      hBitM hBitFunc hBitSpec hG,
    fsRandom_not_existsLuzinSetIn M₀ hBookM hBookFunc heBookFunc hAllStageWith hAllGood
      hBitM hBitFunc hBitSpec hG,
    fsRandom_boundingNumberEqAleph1In M₀ hCH hBookM hBookFunc heBookM hAllStageWith hG,
    fsRandom_splittingNumberEqAleph1In M₀ hCH hBookM hBookFunc heBookM hAllStageWith hG,
    fsRandom_towerNumberEqAleph1In M₀ hCH hBookM hBookFunc heBookM hAllStageWith hG,
    ⟨T, hSubMG hTM,
      fsRandom_preserves_binarySouslinTree M₀ hBookM hBookFunc hAllStage hω2Ins hG hTM hST⟩⟩

end FSRandomModel

end TopologyByExample.Forcing
