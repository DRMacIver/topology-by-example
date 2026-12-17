/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Examples.DominatingNumberBase
import Mathlib.Tactic.TypeStar

/-!
# Large-Continuum `MA(ℵ₁)` Iteration (Model 10)

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

/-!
## Part 3: Model 10 (`MA(ℵ₁) + ℵ_ω ≤ 𝔠 + ℵ₂ < 𝔠`)

We run a Solovay–Tennenbaum finite-support ccc iteration of length `λ := ℵ_{ω+1} = (ℵ_ω)^+`
over `L ⊨ GCH`. Since `λ` is regular above `ω₁` and satisfies `λ^{ℵ₁} = λ` under `GCH`, the
length-`λ` iteration forces `MartinAxiomAleph1In` while preserving all cardinals (`ccc`). Moreover,
hitting a ground-model Cohen-real preorder at `λ`-many stages adds `λ` distinct reals, giving
`ℵ_ω ≤ 𝔠`, `ℵ_ω ≤ 2^𝔠`, and `ℵ₂ < 𝔠`.
-/

section LargeMAIteration

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- The iteration length `λ := ℵ_{ω+1}^M = (ℵ_ω^M)^+` for the large-continuum `MA(ℵ₁)` model. -/
def lmaLambda (M : Set ZFSet.{u}) [TransitiveModel M] : ZFSet.{u} :=
  cardSuccIn M (alephOmegaIn M)

private theorem lmaLambda_mem : lmaLambda M ∈ M :=
  cardSuccIn_mem alephOmegaIn_mem

private theorem isOrdinal_lmaLambda : ZFSet.IsOrdinal (lmaLambda M) :=
  isOrdinal_cardSuccIn alephOmegaIn_mem

private theorem isCardinalIn_lmaLambda : IsCardinalIn M (lmaLambda M) :=
  isCardinalIn_cardSuccIn alephOmegaIn_mem

private theorem lma_not_hasInjectionIn_lmaLambda_alephOmega :
    ¬ HasInjectionIn M (lmaLambda M) (alephOmegaIn M) :=
  not_hasInjectionIn_cardSuccIn alephOmegaIn_mem

private theorem alephOmegaIn_mem_lmaLambda : alephOmegaIn M ∈ lmaLambda M :=
  mem_cardSuccIn_of_isOrdinal alephOmegaIn_mem isOrdinal_alephOmegaIn

private theorem aleph1In_mem_lmaLambda : aleph1In M ∈ lmaLambda M :=
  isOrdinal_lmaLambda.isTransitive _ alephOmegaIn_mem_lmaLambda (alephNatIn_mem_alephOmegaIn 1)

private theorem omega_subset_lmaLambda : ZFSet.omega.{u} ⊆ lmaLambda M :=
  fun _ hx =>
    isOrdinal_lmaLambda.isTransitive _ alephOmegaIn_mem_lmaLambda
      (alephNatIn_subset_alephOmegaIn 0 hx)

/-- The set of nice names for subsets of `ω₁^M` over `fsDomain M (lmaLambda M)`. -/
def lmaCntFuns (M : Set ZFSet.{u}) [TransitiveModel M] : ZFSet.{u} :=
  TransitiveModel.funsIn M (aleph1In M) (cntSubsetsIn M (fsDomain M (lmaLambda M)))

private theorem lmaCntFuns_mem : lmaCntFuns M ∈ M :=
  TransitiveModel.funsIn_mem aleph1In_mem (cntSubsetsIn_mem (fsDomain_mem lmaLambda_mem))

/-- The set of nice names for binary relations (candidate preorders) on `ω₁^M` over
`fsDomain M (lmaLambda M)`. -/
def lmaNicePreorders (M : Set ZFSet.{u}) [TransitiveModel M] : ZFSet.{u} :=
  TransitiveModel.funsIn M (ZFSet.prod (aleph1In M) (aleph1In M))
    (cntSubsetsIn M (fsDomain M (lmaLambda M)))

private theorem lmaNicePreorders_mem : lmaNicePreorders M ∈ M :=
  TransitiveModel.funsIn_mem (TransitiveModel.prod_mem aleph1In_mem aleph1In_mem)
    (cntSubsetsIn_mem (fsDomain_mem lmaLambda_mem))

/-- Under `GCHIn M`, `funsIn M ω₁^M (lmaLambda M)` injects into `lmaLambda M`
(`ℵ_{ω+1}^{ℵ₁} = (2^{ℵ_ω})^{ℵ₁} = 2^{ℵ_ω} = ℵ_{ω+1}`). -/
private theorem lma_hasInjectionIn_funsIn_aleph1_of_gch (hGCH : GCHIn M) :
    HasInjectionIn M (TransitiveModel.funsIn M (aleph1In M) (lmaLambda M)) (lmaLambda M) := by
  have hω1M : aleph1In M ∈ M := aleph1In_mem
  have hAωM : alephOmegaIn M ∈ M := alephOmegaIn_mem
  have hLM : lmaLambda M ∈ M := lmaLambda_mem
  have hPowAωM : TransitiveModel.powersetIn M (alephOmegaIn M) ∈ M :=
    TransitiveModel.powersetIn_mem hAωM
  have hProd1AωM : ZFSet.prod (aleph1In M) (alephOmegaIn M) ∈ M :=
    TransitiveModel.prod_mem hω1M hAωM
  have hPow1AωM : TransitiveModel.powersetIn M (ZFSet.prod (aleph1In M) (alephOmegaIn M)) ∈ M :=
    TransitiveModel.powersetIn_mem hProd1AωM
  have hF1LM := TransitiveModel.funsIn_mem hω1M hLM
  have hF1PowM := TransitiveModel.funsIn_mem hω1M hPowAωM
  have hLToPow : HasInjectionIn M (lmaLambda M) (TransitiveModel.powersetIn M (alephOmegaIn M)) :=
    hasInjectionIn_cardSuccIn_powersetIn hAωM
  have hStep1 := hasInjectionIn_funsIn_of_codomain hω1M hLM hPowAωM hLToPow
  have hStep2 := hasInjectionIn_funsIn_powersetIn hω1M hAωM
  have hProdInj : HasInjectionIn M (ZFSet.prod (aleph1In M) (alephOmegaIn M)) (alephOmegaIn M) :=
    hasInjectionIn_trans hProd1AωM (TransitiveModel.prod_mem hAωM hAωM) hAωM
      (hasInjectionIn_prod_map hω1M hAωM hAωM hAωM
        (hasInjectionIn_of_subset hω1M (alephNatIn_subset_alephOmegaIn 1))
        (hasInjectionIn_refl hAωM))
      (hasInjectionIn_card_prod_self hAωM isCardinalIn_alephOmegaIn
        (alephNatIn_subset_alephOmegaIn 0))
  have hStep3 := hasInjectionIn_powersetIn_of_hasInjectionIn hProd1AωM hAωM hProdInj
  have hStep4 : HasInjectionIn M (TransitiveModel.powersetIn M (alephOmegaIn M)) (lmaLambda M) :=
    hGCH (alephOmegaIn M) hAωM isCardinalIn_alephOmegaIn (alephNatIn_subset_alephOmegaIn 0)
  exact hasInjectionIn_trans hF1LM hF1PowM hLM hStep1
    (hasInjectionIn_trans hF1PowM hPow1AωM hLM hStep2
      (hasInjectionIn_trans hPow1AωM hPowAωM hLM hStep3 hStep4))

/-- `fsEvalRel M F GSet` belongs to any transitive extension `N ⊇ M` containing `GSet` for
`F ∈ lmaNicePreorders M`. -/
private theorem lmaEvalRel_mem_ext {N : Set ZFSet.{u}} [TransitiveModel N]
    (hSub : M ⊆ N) {F GSet : ZFSet.{u}} (hFN : F ∈ lmaNicePreorders M) (hGM : GSet ∈ N) :
    fsEvalRel M F GSet ∈ N := by
  have hω1M : aleph1In M ∈ M := aleph1In_mem
  have hω1N : aleph1In M ∈ N := hSub hω1M
  have hFM : F ∈ M := TransitiveModel.trans lmaNicePreorders_mem hFN
  have hFFunc := ((TransitiveModel.mem_funsIn (TransitiveModel.prod_mem hω1M hω1M)
    (cntSubsetsIn_mem (fsDomain_mem lmaLambda_mem))).mp hFN).2
  have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ S ∈ ran (ρ 1), ZFSet.pair (ρ 0) S ∈ ρ 1 ∧ ∃ t ∈ S, t ∈ ρ 2) :=
    PureDelta0.bex_ran 1 ((PureDelta0.pair_mem 1 0 2).and
      (PureDelta0.bex 0 (PureDelta0.mem 0 4)))
  have hD1 := hRaw.toDefinable1 (M := N) [F, GSet] (fun z hz => by
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
    rcases hz with rfl | rfl
    · exact hSub hFM
    · exact hGM)
  have hEq : fsEvalRel M F GSet = ZFSet.sep (fun z =>
      ∃ S ∈ ran F, ZFSet.pair z S ∈ F ∧ ∃ t ∈ S, t ∈ GSet)
      (ZFSet.prod (aleph1In M) (aleph1In M)) := by
    ext z; simp only [fsEvalRel, ZFSet.mem_sep]
    refine and_congr_right fun hz => ?_
    have hFapp := pair_apply_mem (isFunction_of_isFunc hFFunc)
      ((dom_eq_of_isFunc hFFunc).symm ▸ hz)
    exact ⟨fun ⟨t, htF, htG⟩ => ⟨apply F z, mem_ran.mpr ⟨_, hFapp⟩, hFapp, t, htF, htG⟩,
      fun ⟨S, _, hzS, t, htS, htG⟩ =>
        ⟨t, ((isFunction_of_isFunc hFFunc).2 z S _ hzS hFapp) ▸ htS, htG⟩⟩
  rw [hEq]
  exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
    simp only [envCons_zero, envCons_succ, envOfList,
      List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem hω1N hω1N)

/-- `fsEvalSet M g GSet` belongs to any transitive extension `N ⊇ M` containing `GSet` for
`g ∈ lmaCntFuns M`. -/
private theorem lmaEvalSet_mem_ext {N : Set ZFSet.{u}} [TransitiveModel N]
    (hSub : M ⊆ N) {g GSet : ZFSet.{u}} (hg : g ∈ lmaCntFuns M) (hGM : GSet ∈ N) :
    fsEvalSet M g GSet ∈ N := by
  have hω1M : aleph1In M ∈ M := aleph1In_mem
  have hω1N : aleph1In M ∈ N := hSub hω1M
  have hgM : g ∈ M := TransitiveModel.trans lmaCntFuns_mem hg
  have hgFunc := ((TransitiveModel.mem_funsIn hω1M
    (cntSubsetsIn_mem (fsDomain_mem lmaLambda_mem))).mp hg).2
  have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ S ∈ ran (ρ 1), ZFSet.pair (ρ 0) S ∈ ρ 1 ∧ ∃ t ∈ S, t ∈ ρ 2) :=
    PureDelta0.bex_ran 1 ((PureDelta0.pair_mem 1 0 2).and
      (PureDelta0.bex 0 (PureDelta0.mem 0 4)))
  have hD1 := hRaw.toDefinable1 (M := N) [g, GSet] (fun z hz => by
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
    rcases hz with rfl | rfl
    · exact hSub hgM
    · exact hGM)
  have hEq : fsEvalSet M g GSet = ZFSet.sep (fun ξ =>
      ∃ S ∈ ran g, ZFSet.pair ξ S ∈ g ∧ ∃ t ∈ S, t ∈ GSet) (aleph1In M) := by
    ext ξ; simp only [fsEvalSet, ZFSet.mem_sep]
    refine and_congr_right fun hξ => ?_
    have hgapp := pair_apply_mem (isFunction_of_isFunc hgFunc)
      ((dom_eq_of_isFunc hgFunc).symm ▸ hξ)
    exact ⟨fun ⟨t, htg, htG⟩ => ⟨apply g ξ, mem_ran.mpr ⟨_, hgapp⟩, hgapp, t, htg, htG⟩,
      fun ⟨S, _, hξS, t, htS, htG⟩ =>
        ⟨t, ((isFunction_of_isFunc hgFunc).2 ξ S _ hξS hgapp) ▸ htS, htG⟩⟩
  rw [hEq]
  exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
    simp only [envCons_zero, envCons_succ, envOfList,
      List.getD_cons_zero, List.getD_cons_succ]) hω1N

/-- Under `GCHIn M`, `funsIn M ω (lmaLambda M)` injects into `lmaLambda M`. -/
private theorem lma_hasInjectionIn_funsIn_omega_of_gch (hGCH : GCHIn M) :
    HasInjectionIn M (TransitiveModel.funsIn M ZFSet.omega.{u} (lmaLambda M)) (lmaLambda M) :=
  hasInjectionIn_trans (TransitiveModel.funsIn_mem TransitiveModel.omega_mem lmaLambda_mem)
    (TransitiveModel.funsIn_mem aleph1In_mem lmaLambda_mem) lmaLambda_mem
    (hasInjectionIn_funsIn_omega_to_aleph1 lmaLambda_mem
      (omega_subset_lmaLambda (zfNat_mem_omega 0)))
    (lma_hasInjectionIn_funsIn_aleph1_of_gch hGCH)

private theorem lma_hasInjectionIn_union_alephOmega {a b : ZFSet.{u}} (ha : a ∈ M) (hb : b ∈ M)
    (h1 : HasInjectionIn M a (alephOmegaIn M)) (h2 : HasInjectionIn M b (alephOmegaIn M)) :
    HasInjectionIn M (a ∪ b) (alephOmegaIn M) := by
  have hω1M : alephOmegaIn M ∈ M := alephOmegaIn_mem
  obtain ⟨f₁, hf₁M, hf₁Inj⟩ := h1
  obtain ⟨f₂, hf₂M, hf₂Inj⟩ := h2
  have h01 : (∅ : ZFSet.{u}) ∈ alephOmegaIn M :=
    alephNatIn_subset_alephOmegaIn 0 (zfNat_mem_omega 0)
  have h11 : ({∅} : ZFSet.{u}) ∈ alephOmegaIn M :=
    alephNatIn_subset_alephOmegaIn 0 (zfNat_mem_omega 1)
  let g := ZFSet.sep (fun pr => ∃ x ∈ a ∪ b,
      ∃ q ∈ ZFSet.prod (alephOmegaIn M) (alephOmegaIn M), pr = ZFSet.pair x q ∧
      ((x ∈ a ∧ ∃ ξ ∈ alephOmegaIn M, ZFSet.pair x ξ ∈ f₁ ∧ q = ZFSet.pair ∅ ξ) ∨
       (x ∉ a ∧ ∃ ξ ∈ alephOmegaIn M, ZFSet.pair x ξ ∈ f₂ ∧ q = ZFSet.pair {∅} ξ)))
    (ZFSet.prod (a ∪ b) (ZFSet.prod (alephOmegaIn M) (alephOmegaIn M)))
  have hgM : g ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ x ∈ ρ 1, ∃ q ∈ ρ 2, ρ 0 = ZFSet.pair x q ∧
          ((x ∈ ρ 3 ∧ ∃ ξ ∈ ρ 4, ZFSet.pair x ξ ∈ ρ 5 ∧ q = ZFSet.pair (ρ 7) ξ) ∨
           (x ∉ ρ 3 ∧ ∃ ξ ∈ ρ 4, ZFSet.pair x ξ ∈ ρ 6 ∧ q = ZFSet.pair (ρ 8) ξ))) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (((PureDelta0.mem 1 5).and (PureDelta0.bex 6
          ((PureDelta0.pair_mem 2 0 8).and (PureDelta0.isPair 10 0 1)))).or
         ((PureDelta0.mem 1 5).not.and (PureDelta0.bex 6
          ((PureDelta0.pair_mem 2 0 9).and (PureDelta0.isPair 11 0 1)))))))
    have hD1 := hRaw.toDefinable1 (M := M)
      [a ∪ b, ZFSet.prod (alephOmegaIn M) (alephOmegaIn M), a, alephOmegaIn M, f₁, f₂, ∅, {∅}]
      (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
        · exact TransitiveModel.union_mem ha hb
        · exact TransitiveModel.prod_mem hω1M hω1M
        · exact ha
        · exact hω1M
        · exact hf₁M
        · exact hf₂M
        · exact TransitiveModel.empty_mem M
        · exact TransitiveModel.singleton_mem (TransitiveModel.empty_mem M))
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.prod_mem (TransitiveModel.union_mem ha hb)
        (TransitiveModel.prod_mem hω1M hω1M))
  refine hasInjectionIn_trans (TransitiveModel.union_mem ha hb)
    (TransitiveModel.prod_mem hω1M hω1M) hω1M ⟨g, hgM, ⟨ZFSet.sep_subset, fun x hx => ?_⟩,
      fun x₁ _ x₂ _ q _ h1 h2 => ?_⟩
    (hasInjectionIn_card_prod_self hω1M isCardinalIn_alephOmegaIn
      (alephNatIn_subset_alephOmegaIn 0))
  · by_cases hxa : x ∈ a
    · obtain ⟨ξ, hxξ, _⟩ := hf₁Inj.1.2 x hxa
      have hξ1 := (ZFSet.pair_mem_prod.mp (hf₁Inj.1.1 hxξ)).2
      have hqP := ZFSet.pair_mem_prod.mpr ⟨h01, hξ1⟩
      refine ⟨ZFSet.pair ∅ ξ, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hx, hqP⟩,
        x, hx, _, hqP, rfl, Or.inl ⟨hxa, ξ, hξ1, hxξ, rfl⟩⟩, fun q' hq' => ?_⟩
      obtain ⟨_, _, _, _, _, hpq, ⟨_, ξ', _, hxξ', rfl⟩ | ⟨hNot, _⟩⟩ := ZFSet.mem_sep.mp hq'
      · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq
        rw [(isFunction_of_isFunc hf₁Inj.1).2 x ξ' ξ hxξ' hxξ]
      · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp hpq; exact (hNot hxa).elim
    · have hxb : x ∈ b := (ZFSet.mem_union.mp hx).elim (fun h => (hxa h).elim) id
      obtain ⟨ξ, hxξ, _⟩ := hf₂Inj.1.2 x hxb
      have hξ1 := (ZFSet.pair_mem_prod.mp (hf₂Inj.1.1 hxξ)).2
      have hqP := ZFSet.pair_mem_prod.mpr ⟨h11, hξ1⟩
      refine ⟨ZFSet.pair {∅} ξ, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hx, hqP⟩,
        x, hx, _, hqP, rfl, Or.inr ⟨hxa, ξ, hξ1, hxξ, rfl⟩⟩, fun q' hq' => ?_⟩
      obtain ⟨_, _, _, _, _, hpq, ⟨ha', _⟩ | ⟨_, ξ', _, hxξ', rfl⟩⟩ := ZFSet.mem_sep.mp hq'
      · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp hpq; exact (hxa ha').elim
      · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq
        rw [(isFunction_of_isFunc hf₂Inj.1).2 x ξ' ξ hxξ' hxξ]
  · obtain ⟨_, _, _, _, _, hpq1, ⟨hx₁a, ξ₁, hξ₁, hx₁ξ₁, hq1⟩ | ⟨hx₁N, ξ₁, hξ₁, hx₁ξ₁, hq1⟩⟩ :=
      ZFSet.mem_sep.mp h1 <;>
      obtain ⟨_, _, _, _, _, hpq2, ⟨hx₂a, ξ₂, hξ₂, hx₂ξ₂, hq2⟩ | ⟨hx₂N, ξ₂, hξ₂, hx₂ξ₂, hq2⟩⟩ :=
      ZFSet.mem_sep.mp h2
    · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq1; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq2
      obtain ⟨_, rfl⟩ := ZFSet.pair_inj.mp (hq1.symm.trans hq2)
      exact hf₁Inj.2 x₁ hx₁a x₂ hx₂a ξ₁ hξ₁ hx₁ξ₁ hx₂ξ₂
    · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq1; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq2
      have h0eq := (ZFSet.pair_inj.mp (hq1.symm.trans hq2)).1
      have hMem : (∅ : ZFSet.{u}) ∈ ({∅} : ZFSet.{u}) := ZFSet.mem_singleton.mpr rfl
      rw [← h0eq] at hMem; exact (ZFSet.notMem_empty _ hMem).elim
    · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq1; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq2
      have h0eq := (ZFSet.pair_inj.mp (hq1.symm.trans hq2)).1
      have hMem : (∅ : ZFSet.{u}) ∈ ({∅} : ZFSet.{u}) := ZFSet.mem_singleton.mpr rfl
      rw [h0eq] at hMem; exact (ZFSet.notMem_empty _ hMem).elim
    · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq1; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq2
      obtain ⟨_, rfl⟩ := ZFSet.pair_inj.mp (hq1.symm.trans hq2)
      have hx₁b : x₁ ∈ b := by
        rcases ZFSet.mem_union.mp (ZFSet.pair_mem_prod.mp (ZFSet.sep_subset h1)).1 with h | h
        · exact (hx₁N h).elim
        · exact h
      have hx₂b : x₂ ∈ b := by
        rcases ZFSet.mem_union.mp (ZFSet.pair_mem_prod.mp (ZFSet.sep_subset h2)).1 with h | h
        · exact (hx₂N h).elim
        · exact h
      exact hf₂Inj.2 x₁ hx₁b x₂ hx₂b ξ₁ hξ₁ hx₁ξ₁ hx₂ξ₂

/-- A union of `≤ ℵ₁^M`-many sets each of size `≤ ℵ₁^M` has size `≤ ℵ₁^M`. -/
private theorem lma_hasInjectionIn_sUnion_of_alephOmega {S : ZFSet.{u}} (hSM : S ∈ M)
    (hSInj : HasInjectionIn M S (alephOmegaIn M))
    (hMemInj : ∀ γ ∈ S, HasInjectionIn M γ (alephOmegaIn M)) :
    HasInjectionIn M (ZFSet.sUnion S) (alephOmegaIn M) := by
  have hω1M : alephOmegaIn M ∈ M := alephOmegaIn_mem
  have hU : ZFSet.sUnion S ∈ M := TransitiveModel.sUnion_mem hSM
  by_cases hEmpty : ZFSet.sUnion S = ∅
  · exact hEmpty ▸ hasInjectionIn_of_subset (TransitiveModel.empty_mem M) (ZFSet.empty_subset _)
  obtain ⟨x₀, hx₀U⟩ : ∃ x₀, x₀ ∈ ZFSet.sUnion S := by
    by_contra hNo; push Not at hNo
    exact hEmpty (ZFSet.ext fun x =>
      ⟨fun hx => (hNo x hx).elim, fun h => (ZFSet.notMem_empty _ h).elim⟩)
  obtain ⟨γ₀, hγ₀S, _⟩ := ZFSet.mem_sUnion.mp hx₀U
  obtain ⟨eS, heSM, heSFunc, heSSurj⟩ := hasSurjectionIn_of_hasInjectionIn hSM hω1M hγ₀S hSInj
  let Funs := TransitiveModel.funsIn M (alephOmegaIn M) (ZFSet.sUnion S)
  have hFunsM : Funs ∈ M := TransitiveModel.funsIn_mem hω1M hU
  obtain ⟨θ, hθM, hθOrd, eF, heFM, heFFunc, heFSurj⟩ := TransitiveModel.choice hFunsM
  have hExistsSurj : ∀ γ ∈ S, ∃ h ∈ Funs, ∀ x ∈ γ, ∃ η ∈ alephOmegaIn M, ZFSet.pair η x ∈ h := by
    intro γ hγS
    by_cases hγ0 : γ = ∅
    · refine ⟨ZFSet.prod (alephOmegaIn M) {x₀}, (TransitiveModel.mem_funsIn hω1M hU).mpr
        ⟨TransitiveModel.prod_mem hω1M
          (TransitiveModel.singleton_mem (TransitiveModel.trans hU hx₀U)),
         fun pr hpr => by
          obtain ⟨η, hη, y, hy, rfl⟩ := ZFSet.mem_prod.mp hpr
          exact ZFSet.pair_mem_prod.mpr ⟨hη, (ZFSet.mem_singleton.mp hy) ▸ hx₀U⟩,
         fun η hη => ⟨x₀, ZFSet.pair_mem_prod.mpr ⟨hη, ZFSet.mem_singleton.mpr rfl⟩,
          fun y hy => ZFSet.mem_singleton.mp (ZFSet.pair_mem_prod.mp hy).2⟩⟩,
        fun x hx => (ZFSet.notMem_empty x (hγ0 ▸ hx)).elim⟩
    · obtain ⟨y₀, hy₀γ⟩ : ∃ y₀, y₀ ∈ γ := by
        by_contra hNo; push Not at hNo
        exact hγ0 (ZFSet.ext fun x =>
          ⟨fun hx => (hNo x hx).elim, fun h => (ZFSet.notMem_empty _ h).elim⟩)
      obtain ⟨h, hhM, hhFunc, hhSurj⟩ :=
        hasSurjectionIn_of_hasInjectionIn (TransitiveModel.trans hSM hγS) hω1M hy₀γ (hMemInj γ hγS)
      refine ⟨h, (TransitiveModel.mem_funsIn hω1M hU).mpr ⟨hhM, fun pr hpr => by
        obtain ⟨η, hη, x, hxγ, rfl⟩ := ZFSet.mem_prod.mp (hhFunc.1 hpr)
        exact ZFSet.pair_mem_prod.mpr ⟨hη, ZFSet.mem_sUnion.mpr ⟨γ, hγS, hxγ⟩⟩, hhFunc.2⟩, hhSurj⟩
  let sur := ZFSet.sep (fun pr => ∃ ξ ∈ alephOmegaIn M, ∃ η ∈ alephOmegaIn M, ∃ x ∈ ZFSet.sUnion S,
      pr = ZFSet.pair (ZFSet.pair ξ η) x ∧
      ∃ γ ∈ S, ZFSet.pair ξ γ ∈ eS ∧
      ∃ ζ ∈ θ, ∃ h ∈ Funs, ZFSet.pair ζ h ∈ eF ∧
        (∀ y ∈ γ, ∃ η' ∈ alephOmegaIn M, ZFSet.pair η' y ∈ h) ∧
        (∀ ζ' ∈ ζ, ∀ h' ∈ Funs, ZFSet.pair ζ' h' ∈ eF →
          ¬ ∀ y ∈ γ, ∃ η' ∈ alephOmegaIn M, ZFSet.pair η' y ∈ h') ∧
        ZFSet.pair η x ∈ h)
    (ZFSet.prod (ZFSet.prod (alephOmegaIn M) (alephOmegaIn M)) (ZFSet.sUnion S))
  have hSurM : sur ∈ M := by
    have hPairPair (a b c d : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ρ d = ZFSet.pair (ZFSet.pair (ρ a) (ρ b)) (ρ c)) :=
      (PureDelta0.bex_pair d ((PureDelta0.isPair (a + 2) (b + 2) 1).and
        (PureDelta0.eq 0 (c + 2)))).of_iff fun ρ =>
          ⟨fun ⟨u, v, huv, hu, hv⟩ => by
            simp only [envCons_zero, envCons_succ] at hu hv; rw [huv, hu, hv],
           fun h => ⟨ZFSet.pair (ρ a) (ρ b), ρ c, h, rfl, rfl⟩⟩
    have hSurjPred (γIdx hIdx ω1Idx : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∀ y ∈ ρ γIdx, ∃ η' ∈ ρ ω1Idx, ZFSet.pair η' y ∈ ρ hIdx) :=
      PureDelta0.ball γIdx (PureDelta0.bex (ω1Idx + 1) (PureDelta0.pair_mem 0 1 (hIdx + 2)))
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ ξ ∈ ρ 1, ∃ η ∈ ρ 1, ∃ x ∈ ρ 2, ρ 0 = ZFSet.pair (ZFSet.pair ξ η) x ∧
          ∃ γ ∈ ρ 3, ZFSet.pair ξ γ ∈ ρ 4 ∧
          ∃ ζ ∈ ρ 5, ∃ h ∈ ρ 6, ZFSet.pair ζ h ∈ ρ 7 ∧
            (∀ y ∈ γ, ∃ η' ∈ ρ 1, ZFSet.pair η' y ∈ h) ∧
            (∀ ζ' ∈ ζ, ∀ h' ∈ ρ 6, ZFSet.pair ζ' h' ∈ ρ 7 →
              ¬ ∀ y ∈ γ, ∃ η' ∈ ρ 1, ZFSet.pair η' y ∈ h') ∧
            ZFSet.pair η x ∈ h) :=
      PureDelta0.bex 1 (PureDelta0.bex 2 (PureDelta0.bex 4 ((hPairPair 2 1 0 3).and
        (PureDelta0.bex 6 ((PureDelta0.pair_mem 3 0 8).and
          (PureDelta0.bex 9 (PureDelta0.bex 11 ((PureDelta0.pair_mem 1 0 13).and
            ((hSurjPred 2 0 7).and
             ((PureDelta0.ball 1 (PureDelta0.ball 13 ((PureDelta0.pair_mem 1 0 15).imp
               (hSurjPred 4 0 9).not))).and (PureDelta0.pair_mem 4 3 0)))))))))))
    have hD1 := hRaw.toDefinable1 (M := M) [alephOmegaIn M, ZFSet.sUnion S, S, eS, θ, Funs, eF]
      (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.prod_mem (TransitiveModel.prod_mem hω1M hω1M) hU)
  have hSur : HasSurjectionIn M (ZFSet.prod (alephOmegaIn M) (alephOmegaIn M))
      (ZFSet.sUnion S) := by
    refine ⟨sur, hSurM, ⟨ZFSet.sep_subset, fun p hp => ?_⟩, fun x hx => ?_⟩
    · obtain ⟨ξ, hξ1, η, hη1, rfl⟩ := ZFSet.mem_prod.mp hp
      obtain ⟨γ, hξγ, _⟩ := heSFunc.2 ξ hξ1
      have hγS : γ ∈ S := (ZFSet.pair_mem_prod.mp (heSFunc.1 hξγ)).2
      let Q : Set Ordinal.{u} := { o | ∃ ζ ∈ θ, o = ζ.rank ∧ ∃ h ∈ Funs, ZFSet.pair ζ h ∈ eF ∧
        ∀ y ∈ γ, ∃ η' ∈ alephOmegaIn M, ZFSet.pair η' y ∈ h }
      have hQne : Q.Nonempty := by
        obtain ⟨h, hhF, hhS⟩ := hExistsSurj γ hγS
        obtain ⟨ζ, hζθ, hζh⟩ := heFSurj h hhF
        exact ⟨ζ.rank, ζ, hζθ, rfl, h, hhF, hζh, hhS⟩
      obtain ⟨ζ₀, hζ₀θ, hζ₀r, h₀, hh₀F, hζ₀h₀, hh₀Surj⟩ :=
        WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) Q hQne
      have hMin : ∀ ζ' ∈ ζ₀, ∀ h' ∈ Funs, ZFSet.pair ζ' h' ∈ eF →
          ¬ ∀ y ∈ γ, ∃ η' ∈ alephOmegaIn M, ZFSet.pair η' y ∈ h' := fun ζ' hζ' h' hh' hζ'h' hS' =>
        WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) Q
          (show ζ'.rank ∈ Q from ⟨ζ', hθOrd.isTransitive _ hζ₀θ hζ', rfl, h', hh', hζ'h', hS'⟩)
          (hζ₀r ▸ ZFSet.rank_lt_of_mem hζ')
      have hh₀Func := ((TransitiveModel.mem_funsIn hω1M hU).mp hh₀F).2
      obtain ⟨x, hηx, _⟩ := hh₀Func.2 η hη1
      have hxU : x ∈ ZFSet.sUnion S := (ZFSet.pair_mem_prod.mp (hh₀Func.1 hηx)).2
      refine ⟨x, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp, hxU⟩,
        ξ, hξ1, η, hη1, x, hxU, rfl, γ, hγS, hξγ, ζ₀, hζ₀θ, h₀, hh₀F, hζ₀h₀,
        hh₀Surj, hMin, hηx⟩, fun x' hx' => ?_⟩
      obtain ⟨_, _, _, _, _, _, _, hpr, γ', _, hξγ', ζ', hζ'θ, h', hh'F, hζ'h', hh'S, hMin',
        hηx'⟩ := ZFSet.mem_sep.mp hx'
      obtain ⟨hpr1, rfl⟩ := ZFSet.pair_inj.mp hpr; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpr1
      have hγEq : γ' = γ := (isFunction_of_isFunc heSFunc).2 ξ γ' γ hξγ' hξγ; subst hγEq
      have hζEq : ζ' = ζ₀ := by
        rcases ZFSet.IsOrdinal.mem_trichotomous (hθOrd.mem hζ'θ) (hθOrd.mem hζ₀θ) with
          hlt | heq | hgt
        · exact (hMin ζ' hlt h' hh'F hζ'h' hh'S).elim
        · exact heq
        · exact (hMin' ζ₀ hgt h₀ hh₀F hζ₀h₀ hh₀Surj).elim
      subst hζEq
      have hhEq : h' = h₀ := (isFunction_of_isFunc heFFunc).2 ζ' h' h₀ hζ'h' hζ₀h₀; subst hhEq
      exact (isFunction_of_isFunc hh₀Func).2 η x' x hηx' hηx
    · obtain ⟨γ, hγS, hxγ⟩ := ZFSet.mem_sUnion.mp hx
      obtain ⟨ξ, hξ1, hξγ⟩ := heSSurj γ hγS
      let Q : Set Ordinal.{u} := { o | ∃ ζ ∈ θ, o = ζ.rank ∧ ∃ h ∈ Funs, ZFSet.pair ζ h ∈ eF ∧
        ∀ y ∈ γ, ∃ η' ∈ alephOmegaIn M, ZFSet.pair η' y ∈ h }
      have hQne : Q.Nonempty := by
        obtain ⟨h, hhF, hhS⟩ := hExistsSurj γ hγS
        obtain ⟨ζ, hζθ, hζh⟩ := heFSurj h hhF
        exact ⟨ζ.rank, ζ, hζθ, rfl, h, hhF, hζh, hhS⟩
      obtain ⟨ζ₀, hζ₀θ, hζ₀r, h₀, hh₀F, hζ₀h₀, hh₀Surj⟩ :=
        WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) Q hQne
      have hMin : ∀ ζ' ∈ ζ₀, ∀ h' ∈ Funs, ZFSet.pair ζ' h' ∈ eF →
          ¬ ∀ y ∈ γ, ∃ η' ∈ alephOmegaIn M, ZFSet.pair η' y ∈ h' := fun ζ' hζ' h' hh' hζ'h' hS' =>
        WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) Q
          (show ζ'.rank ∈ Q from ⟨ζ', hθOrd.isTransitive _ hζ₀θ hζ', rfl, h', hh', hζ'h', hS'⟩)
          (hζ₀r ▸ ZFSet.rank_lt_of_mem hζ')
      obtain ⟨η, hη1, hηx⟩ := hh₀Surj x hxγ
      exact ⟨ZFSet.pair ξ η, ZFSet.pair_mem_prod.mpr ⟨hξ1, hη1⟩,
        ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ1, hη1⟩, hx⟩,
          ξ, hξ1, η, hη1, x, hx, rfl, γ, hγS, hξγ, ζ₀, hζ₀θ, h₀, hh₀F, hζ₀h₀,
          hh₀Surj, hMin, hηx⟩⟩
  exact hasInjectionIn_trans hU (TransitiveModel.prod_mem hω1M hω1M) hω1M
    (hasInjectionIn_of_hasSurjectionIn hU (TransitiveModel.prod_mem hω1M hω1M) hSur)
    (hasInjectionIn_card_prod_self hω1M isCardinalIn_alephOmegaIn
      (alephNatIn_subset_alephOmegaIn 0))

/-- Regularity of `ω₂^M`: every subset `S ⊆ ω₂^M` in `M` of size `≤ ℵ₁^M` is bounded below
`ω₂^M`. -/
private theorem lma_exists_bound_of_hasInjectionIn_aleph1 {S : ZFSet.{u}}
    (hSM : S ∈ M) (hSSub : S ⊆ lmaLambda M) (hSInj1 : HasInjectionIn M S (aleph1In M)) :
    ∃ β ∈ lmaLambda M, S ⊆ β := by
  have hSInj : HasInjectionIn M S (alephOmegaIn M) :=
    hasInjectionIn_trans hSM aleph1In_mem alephOmegaIn_mem hSInj1
      (hasInjectionIn_of_subset aleph1In_mem (alephNatIn_subset_alephOmegaIn 1))
  have hω1M : alephOmegaIn M ∈ M := alephOmegaIn_mem
  have hω2M : lmaLambda M ∈ M := lmaLambda_mem
  have hω2Ord : ZFSet.IsOrdinal (lmaLambda M) := isOrdinal_lmaLambda
  have hSU : ZFSet.sUnion S ∈ M := TransitiveModel.sUnion_mem hSM
  have hUInj : HasInjectionIn M (ZFSet.sUnion S) (alephOmegaIn M) :=
    lma_hasInjectionIn_sUnion_of_alephOmega hSM hSInj fun γ hγS =>
      hasInjectionIn_of_mem_cardSuccIn hω1M (hSSub hγS)
  have hUnionInj : HasInjectionIn M (S ∪ ZFSet.sUnion S) (alephOmegaIn M) :=
    lma_hasInjectionIn_union_alephOmega hSM hSU hSInj hUInj
  have hEx : ∃ β ∈ lmaLambda M, β ∉ S ∪ ZFSet.sUnion S := by
    by_contra hAll; push Not at hAll
    exact lma_not_hasInjectionIn_lmaLambda_alephOmega (M := M)
      (hasInjectionIn_trans hω2M (TransitiveModel.union_mem hSM hSU) hω1M
        (hasInjectionIn_of_subset hω2M hAll) hUnionInj)
  obtain ⟨β, hβ2, hβNot⟩ := hEx
  refine ⟨β, hβ2, fun γ hγS => ?_⟩
  rcases ZFSet.IsOrdinal.mem_trichotomous (hω2Ord.mem (hSSub hγS)) (hω2Ord.mem hβ2) with
    hlt | rfl | hgt
  · exact hlt
  · exact (hβNot (ZFSet.mem_union.mpr (Or.inl hγS))).elim
  · exact (hβNot (ZFSet.mem_union.mpr (Or.inr (ZFSet.mem_sUnion.mpr ⟨γ, hγS, hgt⟩)))).elim

private theorem lma_hasInjectionIn_fsDomain :
    HasInjectionIn M (fsDomain M (lmaLambda M)) (lmaLambda M) := by
  have hω1M : aleph1In M ∈ M := aleph1In_mem
  have hω2M : lmaLambda M ∈ M := lmaLambda_mem
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  let B := ZFSet.prod (lmaLambda M) (aleph1In M)
  have hBM : B ∈ M := TransitiveModel.prod_mem hω2M hω1M
  have hPM := fsDomain_mem (M := M) hω2M
  have hFB := finSeqs_mem_of_mem hBM
  have hF2 := finSeqs_mem_of_mem hω2M
  let Φ := ZFSet.sep (fun pr => ∃ s p, pr = ZFSet.pair s p ∧ s ∈ finSeqs B ∧
      p ∈ fsDomain M (lmaLambda M) ∧
      ((ran s ∈ fsDomain M (lmaLambda M) ∧ p = ran s) ∨
       (ran s ∉ fsDomain M (lmaLambda M) ∧ p = ∅)))
    (ZFSet.prod (finSeqs B) (fsDomain M (lmaLambda M)))
  have hΦM : Φ ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ s p, ρ 0 = ZFSet.pair s p ∧ s ∈ ρ 1 ∧ p ∈ ρ 2 ∧
          ((∃ r ∈ ρ 2, (∀ z ∈ r, z ∈ ran s) ∧ (∀ z ∈ ran s, z ∈ r) ∧ p = r) ∨
           ((∀ r ∈ ρ 2, ¬ ((∀ z ∈ r, z ∈ ran s) ∧ (∀ z ∈ ran s, z ∈ r))) ∧ p = ∅))) :=
      PureDelta0.bex_pair 0 ((PureDelta0.mem 1 3).and ((PureDelta0.mem 0 4).and
        ((PureDelta0.bex 4 ((PureDelta0.ball 0 (PureDelta0.mem_ran 0 3)).and
          ((PureDelta0.ball_ran 2 (PureDelta0.mem 0 1)).and (PureDelta0.eq 1 0)))).or
         ((PureDelta0.ball 4 (((PureDelta0.ball 0 (PureDelta0.mem_ran 0 3)).and
          (PureDelta0.ball_ran 2 (PureDelta0.mem 0 1))).not)).and (PureDelta0.isEmpty 0)))))
    have hD1 := hRaw.toDefinable1 (M := M) [finSeqs B, fsDomain M (lmaLambda M)] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
      refine exists_congr fun s => exists_congr fun p => and_congr_right fun _ =>
        and_congr_right fun _ => and_congr_right fun _ => ?_
      have hEqRan : ∀ r, ((∀ z ∈ r, z ∈ ran s) ∧ (∀ z ∈ ran s, z ∈ r)) ↔ r = ran s := fun r =>
        ⟨fun ⟨h1, h2⟩ => ZFSet.ext fun z => ⟨h1 z, h2 z⟩,
         fun h => h ▸ ⟨fun _ hz => hz, fun _ hz => hz⟩⟩
      exact or_congr
        ⟨fun ⟨r, hrP, h1, h2, hpr⟩ => by rw [hpr, ← (hEqRan r).mp ⟨h1, h2⟩]; exact ⟨hrP, rfl⟩,
         fun ⟨hrP, hpr⟩ => ⟨ran s, hrP, fun _ h => h, fun _ h => h, hpr⟩⟩
        (and_congr_left fun _ =>
          ⟨fun hall hrP => hall (ran s) hrP ⟨fun _ h => h, fun _ h => h⟩,
           fun hnot r hrP hiff => hnot ((hEqRan r).mp hiff ▸ hrP)⟩))
      (TransitiveModel.prod_mem hFB hPM)
  have hSurj : HasSurjectionIn M (finSeqs B) (fsDomain M (lmaLambda M)) := by
    refine ⟨Φ, hΦM, ⟨fun pr hpr => (ZFSet.mem_sep.mp hpr).1, fun s hs => ?_⟩, fun p hp => ?_⟩
    · by_cases hrP : ran s ∈ fsDomain M (lmaLambda M)
      · refine ⟨ran s, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hs, hrP⟩,
          s, ran s, rfl, hs, hrP, Or.inl ⟨hrP, rfl⟩⟩, fun p' hp' => ?_⟩
        obtain ⟨_, _, _, hp, _, _, ⟨_, rfl⟩ | ⟨hno, _⟩⟩ := ZFSet.mem_sep.mp hp'
        · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; rfl
        · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; exact (hno hrP).elim
      · have h0P := empty_mem_fsDomain (M := M) hω2M
        refine ⟨∅, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hs, h0P⟩,
          s, ∅, rfl, hs, h0P, Or.inr ⟨hrP, rfl⟩⟩, fun p' hp' => ?_⟩
        obtain ⟨_, _, _, hp, _, _, ⟨hyes, _⟩ | ⟨_, rfl⟩⟩ := ZFSet.mem_sep.mp hp'
        · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; exact (hrP hyes).elim
        · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; rfl
    · obtain ⟨hpM, hpSub, hpFn, k, f, hfM, hfI, hfS⟩ := (mem_fsDomain hω2M).mp hp
      let eval := ZFSet.sep (fun q => ∃ x y, q = ZFSet.pair x y ∧ ∃ v, y = ZFSet.pair x v ∧ y ∈ p)
        (ZFSet.prod (dom p) B)
      have hEvalFunc : ZFSet.IsFunc (dom p) B eval := by
        refine ⟨fun q hq => (ZFSet.mem_sep.mp hq).1, fun x hx => ?_⟩
        obtain ⟨v, hxv⟩ := mem_dom.mp hx
        refine ⟨ZFSet.pair x v, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hx, hpSub hxv⟩,
          x, ZFSet.pair x v, rfl, v, rfl, hxv⟩, fun y hy => ?_⟩
        obtain ⟨_, _, _, hq, v', rfl, hxv'⟩ := ZFSet.mem_sep.mp hy
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hq
        rw [hpFn.2 x v' v hxv' hxv]
      let s := compFunc (zfNat.{u} k) (dom p) B f eval
      have hsIn : s ∈ finSeqs B := mem_finSeqs.mpr
        ⟨zfNat k, zfNat_mem_omega k, isFunc_compFunc hfI.1 hEvalFunc⟩
      have hRanEq : ran s = p := by
        ext y; rw [mem_ran]; constructor
        · rintro ⟨i, hiy⟩
          obtain ⟨_, _, x, _, _, hxy⟩ := pair_mem_compFunc.mp hiy
          obtain ⟨_, _, _, hq, v, rfl, hxv⟩ := ZFSet.mem_sep.mp hxy
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hq; exact hxv
        · intro hyp
          obtain ⟨x, v, rfl⟩ := hpFn.1 y hyp
          obtain ⟨i, hik, hix⟩ := hfS.2 x (mem_dom.mpr ⟨v, hyp⟩)
          exact ⟨i, pair_mem_compFunc.mpr ⟨hik, hpSub hyp, x, mem_dom.mpr ⟨v, hyp⟩, hix,
            ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨mem_dom.mpr ⟨v, hyp⟩, hpSub hyp⟩,
              x, ZFSet.pair x v, rfl, v, rfl, hyp⟩⟩⟩
      exact ⟨s, hsIn, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hsIn, hp⟩,
        s, p, rfl, hsIn, hp, Or.inl ⟨hRanEq.symm ▸ hp, hRanEq.symm⟩⟩⟩
  have hBInj : HasInjectionIn M B (lmaLambda M) :=
    hasInjectionIn_trans hBM (TransitiveModel.prod_mem hω2M hω2M) hω2M
      (hasInjectionIn_prod_map hω2M hω1M hω2M hω2M (hasInjectionIn_refl hω2M)
        (hasInjectionIn_of_subset hω1M (isOrdinal_lmaLambda.isTransitive _ aleph1In_mem_lmaLambda)))
      (hasInjectionIn_card_prod_self hω2M isCardinalIn_lmaLambda (omega_subset_lmaLambda))
  exact hasInjectionIn_trans hPM hFB hω2M (hasInjectionIn_of_hasSurjectionIn hPM hFB hSurj)
    (hasInjectionIn_trans hFB hF2 hω2M (hasInjectionIn_finSeqs_map hBM hω2M hBInj)
      (hasInjectionIn_finSeqs_card hω2M isCardinalIn_lmaLambda (omega_subset_lmaLambda) hF2))

/-- Under `GCHIn M`, `cntSubsetsIn M P` injects into `ω₂^M` whenever `P ∈ M` injects into `ω₂^M`
and `P` is nonempty (`p₀ ∈ P`). -/
private theorem lma_hasInjectionIn_cntSubsets_of_gch (hGCH : GCHIn M) {P p₀ : ZFSet.{u}}
    (hPM : P ∈ M) (hp₀ : p₀ ∈ P) (hPInj : HasInjectionIn M P (lmaLambda M)) :
    HasInjectionIn M (cntSubsetsIn M P) (lmaLambda M) := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hω2M : lmaLambda M ∈ M := lmaLambda_mem
  have hCntM := cntSubsetsIn_mem hPM
  have hFPM := TransitiveModel.funsIn_mem hW hPM
  have hFunsPTo2 : HasInjectionIn M (TransitiveModel.funsIn M ZFSet.omega.{u} P) (lmaLambda M) :=
    hasInjectionIn_trans hFPM (TransitiveModel.funsIn_mem hW hω2M) hω2M
      (hasInjectionIn_funsIn_of_codomain hW hPM hω2M hPInj)
      (lma_hasInjectionIn_funsIn_omega_of_gch hGCH)
  let NonemptyCnt := cntSubsetsIn M P \ {∅}
  have hNCM : NonemptyCnt ∈ M := TransitiveModel.sdiff_mem hCntM
    (TransitiveModel.singleton_mem (TransitiveModel.empty_mem M))
  have hp₀M := TransitiveModel.trans hPM hp₀
  let s0 : ZFSet.{u} := {p₀}
  have hs0NC : s0 ∈ NonemptyCnt := ZFSet.mem_sdiff.mpr
    ⟨(mem_cntSubsetsIn hPM).mpr ⟨TransitiveModel.singleton_mem hp₀M,
      fun q hq => (ZFSet.mem_singleton.mp hq) ▸ hp₀, isCountableIn_singleton hp₀M⟩,
     fun h => ZFSet.notMem_empty p₀ ((ZFSet.mem_singleton.mp h) ▸ ZFSet.mem_singleton.mpr rfl)⟩
  have hs0M := TransitiveModel.trans hNCM hs0NC
  let Φ := ZFSet.sep (fun pr => ∃ f A, pr = ZFSet.pair f A ∧
      f ∈ TransitiveModel.funsIn M ZFSet.omega.{u} P ∧ A ∈ NonemptyCnt ∧
      ((ran f ∈ NonemptyCnt ∧ A = ran f) ∨ (ran f ∉ NonemptyCnt ∧ A = s0)))
    (ZFSet.prod (TransitiveModel.funsIn M ZFSet.omega.{u} P) NonemptyCnt)
  have hΦM : Φ ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ f A, ρ 0 = ZFSet.pair f A ∧ f ∈ ρ 1 ∧ A ∈ ρ 2 ∧
          ((∃ B ∈ ρ 2, (∀ z ∈ B, z ∈ ran f) ∧ (∀ z ∈ ran f, z ∈ B) ∧ A = B) ∨
           ((∀ B ∈ ρ 2, ¬ ((∀ z ∈ B, z ∈ ran f) ∧ (∀ z ∈ ran f, z ∈ B))) ∧ A = ρ 3))) :=
      PureDelta0.bex_pair 0 ((PureDelta0.mem 1 3).and ((PureDelta0.mem 0 4).and
        ((PureDelta0.bex 4 ((PureDelta0.ball 0 (PureDelta0.mem_ran 0 3)).and
          ((PureDelta0.ball_ran 2 (PureDelta0.mem 0 1)).and (PureDelta0.eq 1 0)))).or
         ((PureDelta0.ball 4 (((PureDelta0.ball 0 (PureDelta0.mem_ran 0 3)).and
          (PureDelta0.ball_ran 2 (PureDelta0.mem 0 1))).not)).and (PureDelta0.eq 0 5)))))
    have hD1 := hRaw.toDefinable1 (M := M)
      [TransitiveModel.funsIn M ZFSet.omega.{u} P, NonemptyCnt, s0] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
      refine exists_congr fun f => exists_congr fun A => and_congr_right fun _ =>
        and_congr_right fun _ => and_congr_right fun _ => ?_
      have hEqRan : ∀ B, ((∀ z ∈ B, z ∈ ran f) ∧ (∀ z ∈ ran f, z ∈ B)) ↔ B = ran f := fun B =>
        ⟨fun ⟨h1, h2⟩ => ZFSet.ext fun z => ⟨h1 z, h2 z⟩,
         fun h => h ▸ ⟨fun _ hz => hz, fun _ hz => hz⟩⟩
      exact or_congr
        ⟨fun ⟨B, hB, h1, h2, hAB⟩ => by rw [hAB, ← (hEqRan B).mp ⟨h1, h2⟩]; exact ⟨hB, rfl⟩,
         fun ⟨hB, hAB⟩ => ⟨ran f, hB, fun _ h => h, fun _ h => h, hAB⟩⟩
        (and_congr_left fun _ =>
          ⟨fun hall hr => hall (ran f) hr ⟨fun _ h => h, fun _ h => h⟩,
           fun hnot B hB hiff => hnot ((hEqRan B).mp hiff ▸ hB)⟩))
      (TransitiveModel.prod_mem hFPM hNCM)
  have hSurj : HasSurjectionIn M (TransitiveModel.funsIn M ZFSet.omega.{u} P) NonemptyCnt := by
    refine ⟨Φ, hΦM, ⟨fun pr hpr => (ZFSet.mem_sep.mp hpr).1, fun f hf => ?_⟩, fun A hA => ?_⟩
    · by_cases hrNC : ran f ∈ NonemptyCnt
      · refine ⟨ran f, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hf, hrNC⟩,
          f, ran f, rfl, hf, hrNC, Or.inl ⟨hrNC, rfl⟩⟩, fun A' hA' => ?_⟩
        obtain ⟨_, _, _, hp, _, _, ⟨_, rfl⟩ | ⟨hno, _⟩⟩ := ZFSet.mem_sep.mp hA'
        · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; rfl
        · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; exact (hno hrNC).elim
      · refine ⟨s0, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hf, hs0NC⟩,
          f, s0, rfl, hf, hs0NC, Or.inr ⟨hrNC, rfl⟩⟩, fun A' hA' => ?_⟩
        obtain ⟨_, _, _, hp, _, _, ⟨hyes, _⟩ | ⟨_, rfl⟩⟩ := ZFSet.mem_sep.mp hA'
        · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; exact (hrNC hyes).elim
        · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; rfl
    · obtain ⟨hACnt, hAne⟩ := ZFSet.mem_sdiff.mp hA
      obtain ⟨hAM, hAP, hCnt⟩ := (mem_cntSubsetsIn hPM).mp hACnt
      rcases ZFSet.eq_empty_or_nonempty A with rfl | ⟨x₀, hx₀⟩
      · exact (hAne (ZFSet.mem_singleton.mpr rfl)).elim
      · obtain ⟨f, hfFP, hran⟩ := exists_funsIn_ran_eq_of_isCountableIn hAM hPM hAP hCnt hx₀
        exact ⟨f, hfFP, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hfFP, hA⟩,
          f, A, rfl, hfFP, hA, Or.inl ⟨hran.symm ▸ hA, hran.symm⟩⟩⟩
  have hNCTo2 : HasInjectionIn M NonemptyCnt (lmaLambda M) :=
    hasInjectionIn_trans hNCM hFPM hω2M
      (hasInjectionIn_of_hasSurjectionIn hNCM hFPM hSurj) hFunsPTo2
  obtain ⟨eNC, heNCM, heNCInj⟩ := hNCTo2
  let eAll := insert (ZFSet.pair ∅ (lmaLambda M)) eNC
  have hIns2M := TransitiveModel.insert_mem hω2M hω2M
  have heAllInj : HasInjectionIn M (insert ∅ NonemptyCnt) (insert (lmaLambda M) (lmaLambda M)) := by
    refine ⟨eAll, TransitiveModel.insert_mem
      (TransitiveModel.pair_mem (TransitiveModel.empty_mem M) hω2M) heNCM,
      ⟨fun p hp => ?_, fun A hA => ?_⟩, fun A₁ _ A₂ _ y _ h1 h2 => ?_⟩
    · rcases ZFSet.mem_insert_iff.mp hp with rfl | h'
      · exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert _ _, ZFSet.mem_insert _ _⟩
      · obtain ⟨A, hA, y, hy, rfl⟩ := ZFSet.mem_prod.mp (heNCInj.1.1 h')
        exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert_of_mem _ hA, ZFSet.mem_insert_of_mem _ hy⟩
    · rcases ZFSet.mem_insert_iff.mp hA with rfl | hA'
      · refine ⟨lmaLambda M, ZFSet.mem_insert _ _, fun y' hy' => ?_⟩
        rcases ZFSet.mem_insert_iff.mp hy' with hp | h'
        · exact (ZFSet.pair_inj.mp hp).2
        · exact ((ZFSet.mem_sdiff.mp (ZFSet.pair_mem_prod.mp (heNCInj.1.1 h')).1).2
            (ZFSet.mem_singleton.mpr rfl)).elim
      · obtain ⟨y, hAy, hU⟩ := heNCInj.1.2 A hA'
        refine ⟨y, ZFSet.mem_insert_of_mem _ hAy, fun y' hy' => ?_⟩
        rcases ZFSet.mem_insert_iff.mp hy' with hp | h'
        · exact ((ZFSet.mem_sdiff.mp hA').2 (ZFSet.mem_singleton.mpr (ZFSet.pair_inj.mp hp).1)).elim
        · exact hU y' h'
    · rcases ZFSet.mem_insert_iff.mp h1 with hp1 | h1' <;>
        rcases ZFSet.mem_insert_iff.mp h2 with hp2 | h2'
      · exact (ZFSet.pair_inj.mp hp1).1.trans (ZFSet.pair_inj.mp hp2).1.symm
      · exact (ZFSet.mem_irrefl (lmaLambda M)
          ((ZFSet.pair_inj.mp hp1).2 ▸ (ZFSet.pair_mem_prod.mp (heNCInj.1.1 h2')).2)).elim
      · exact (ZFSet.mem_irrefl (lmaLambda M)
          ((ZFSet.pair_inj.mp hp2).2 ▸ (ZFSet.pair_mem_prod.mp (heNCInj.1.1 h1')).2)).elim
      · exact heNCInj.2 A₁ (ZFSet.pair_mem_prod.mp (heNCInj.1.1 h1')).1
          A₂ (ZFSet.pair_mem_prod.mp (heNCInj.1.1 h2')).1 y
          (ZFSet.pair_mem_prod.mp (heNCInj.1.1 h1')).2 h1' h2'
  have hSubIns : cntSubsetsIn M P ⊆ insert ∅ NonemptyCnt := fun A hA => by
    by_cases h0 : A = ∅
    · exact h0 ▸ ZFSet.mem_insert _ _
    · exact ZFSet.mem_insert_of_mem _
        (ZFSet.mem_sdiff.mpr ⟨hA, fun h => h0 (ZFSet.mem_singleton.mp h)⟩)
  exact hasInjectionIn_trans hCntM (TransitiveModel.insert_mem (TransitiveModel.empty_mem M) hNCM)
    hω2M (hasInjectionIn_of_subset hCntM hSubIns)
    (hasInjectionIn_trans (TransitiveModel.insert_mem (TransitiveModel.empty_mem M) hNCM)
      hIns2M hω2M heAllInj (hasInjectionIn_insert_card hω2M (omega_subset_lmaLambda) hω2M))


/-- Under `GCHIn M`, `lmaNicePreorders M` injects into `ω₂^M`. -/
private theorem lma_hasInjectionIn_nicePreorders_of_gch (hGCH : GCHIn M) :
    HasInjectionIn M (lmaNicePreorders M) (lmaLambda M) := by
  have hω1M : aleph1In M ∈ M := aleph1In_mem
  have hω2M : lmaLambda M ∈ M := lmaLambda_mem
  have hP11M := TransitiveModel.prod_mem hω1M hω1M
  have hDomM := fsDomain_mem (M := M) hω2M
  have hCntM := cntSubsetsIn_mem hDomM
  have hCntInj : HasInjectionIn M (cntSubsetsIn M (fsDomain M (lmaLambda M))) (lmaLambda M) :=
    lma_hasInjectionIn_cntSubsets_of_gch hGCH hDomM (empty_mem_fsDomain hω2M)
      lma_hasInjectionIn_fsDomain
  have h0ω2 : (∅ : ZFSet.{u}) ∈ lmaLambda M := omega_subset_lmaLambda (zfNat_mem_omega 0)
  have h1 := hasInjectionIn_funsIn_of_codomain hP11M hCntM hω2M hCntInj
  have h2 := hasInjectionIn_funsIn_of_domain_inj hP11M hω1M hω2M h0ω2
    (hasInjectionIn_card_prod_self hω1M isCardinalIn_aleph1In (omega_subset_alephNatIn 1))
  exact hasInjectionIn_trans lmaNicePreorders_mem (TransitiveModel.funsIn_mem hP11M hω2M) hω2M h1
    (hasInjectionIn_trans (TransitiveModel.funsIn_mem hP11M hω2M)
      (TransitiveModel.funsIn_mem hω1M hω2M) hω2M h2
      (lma_hasInjectionIn_funsIn_aleph1_of_gch hGCH))

/-- Under `GCHIn M`, there exists a bookkeeping function `book : ω₂^M → lmaNicePreorders M` in `M`
hitting every `F ∈ lmaNicePreorders M` at arbitrarily large stages below `ω₂^M`. -/
theorem lma_exists_bookkeeping_of_gch (hGCH : GCHIn M) :
    ∃ book ∈ M, ZFSet.IsFunc (lmaLambda M) (lmaNicePreorders M) book ∧
      ∀ F ∈ lmaNicePreorders M, ∀ α₀ ∈ lmaLambda M,
        ∃ α ∈ lmaLambda M, α₀ ∈ α ∧ apply book α = F := by
  have hω1M : aleph1In M ∈ M := aleph1In_mem
  have hω2M : lmaLambda M ∈ M := lmaLambda_mem
  have hω2Ord : ZFSet.IsOrdinal (lmaLambda M) := isOrdinal_lmaLambda
  have hNiceM := lmaNicePreorders_mem (M := M)
  -- `F₀` constant `∅` witnesses nonemptiness of `lmaNicePreorders M`.
  let F₀ := ZFSet.prod (ZFSet.prod (aleph1In M) (aleph1In M)) {∅}
  have hF₀In : F₀ ∈ lmaNicePreorders M := by
    have h0Cnt : (∅ : ZFSet.{u}) ∈ cntSubsetsIn M (fsDomain M (lmaLambda M)) :=
      (mem_cntSubsetsIn (fsDomain_mem hω2M)).mpr
        ⟨TransitiveModel.empty_mem M, ZFSet.empty_subset _, isCountableIn_empty⟩
    refine (TransitiveModel.mem_funsIn (TransitiveModel.prod_mem hω1M hω1M)
      (cntSubsetsIn_mem (fsDomain_mem hω2M))).mpr
      ⟨TransitiveModel.prod_mem (TransitiveModel.prod_mem hω1M hω1M)
        (TransitiveModel.singleton_mem (TransitiveModel.empty_mem M)),
       fun p hp => by
        obtain ⟨u, hu, y, hy, rfl⟩ := ZFSet.mem_prod.mp hp
        exact ZFSet.pair_mem_prod.mpr ⟨hu, (ZFSet.mem_singleton.mp hy) ▸ h0Cnt⟩,
       fun u hu => ⟨∅, ZFSet.pair_mem_prod.mpr ⟨hu, ZFSet.mem_singleton.mpr rfl⟩,
        fun y hy => ZFSet.mem_singleton.mp (ZFSet.pair_mem_prod.mp hy).2⟩⟩
  -- Surjection `s : ω₂^M ↠ lmaNicePreorders M` and surjection `π : ω₂^M ↠ ω₂^M × ω₂^M`.
  obtain ⟨s, hsM, hsFunc, hsSurj⟩ := hasSurjectionIn_of_hasInjectionIn hNiceM hω2M hF₀In
    (lma_hasInjectionIn_nicePreorders_of_gch hGCH)
  have h0ω2 : (∅ : ZFSet.{u}) ∈ lmaLambda M := omega_subset_lmaLambda (zfNat_mem_omega 0)
  obtain ⟨π, hπM, hπFunc, hπSurj⟩ := hasSurjectionIn_of_hasInjectionIn
    (TransitiveModel.prod_mem hω2M hω2M) hω2M (ZFSet.pair_mem_prod.mpr ⟨h0ω2, h0ω2⟩)
    (hasInjectionIn_card_prod_self hω2M isCardinalIn_lmaLambda (omega_subset_lmaLambda))
  -- Compose `α ↦ s(fst(π(α)))`? Wait: we want `∃ α > α₀` with `book(α) = F`!
  -- Since `π : ω₂ ↠ ω₂ × ω₂` is surjective, for any `γ ∈ ω₂` with `s(γ) = F` and any `α₀ ∈ ω₂`,
  -- `{(γ, δ) | δ ∈ ω₂}` has size `ω₂` (cannot map into `insert α₀ α₀` of size `≤ ω₁`),
  -- so some `α ∈ ω₂` with `α₀ ∈ α` has `π(α) = (γ, δ)` for some `δ ∈ ω₂`!!
  let book := ZFSet.sep (fun pr => ∃ α F, pr = ZFSet.pair α F ∧ α ∈ lmaLambda M ∧
      F ∈ lmaNicePreorders M ∧ ∃ γ ∈ lmaLambda M, ∃ δ ∈ lmaLambda M,
        ZFSet.pair α (ZFSet.pair γ δ) ∈ π ∧ ZFSet.pair γ F ∈ s)
    (ZFSet.prod (lmaLambda M) (lmaNicePreorders M))
  have hBookM : book ∈ M := by
    have hPairMem (a b c f : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ZFSet.pair (ρ a) (ZFSet.pair (ρ b) (ρ c)) ∈ ρ f) :=
      (PureDelta0.bex_pair_mem f ((PureDelta0.eq 1 (a + 2)).and
        (PureDelta0.isPair (b + 2) (c + 2) 0))).of_iff fun ρ =>
          ⟨fun ⟨u, v, huv, hu, hv⟩ => by
            simp only [envCons_zero, envCons_succ] at hu hv; rw [hu, hv] at huv; exact huv,
           fun h => ⟨ρ a, ZFSet.pair (ρ b) (ρ c), h, rfl, rfl⟩⟩
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        -- `0=pr, 1=ω₂, 2=Nice, 3=π, 4=s`
        ∃ α F, ρ 0 = ZFSet.pair α F ∧ α ∈ ρ 1 ∧ F ∈ ρ 2 ∧
          ∃ γ ∈ ρ 1, ∃ δ ∈ ρ 1, ZFSet.pair α (ZFSet.pair γ δ) ∈ ρ 3 ∧ ZFSet.pair γ F ∈ ρ 4) :=
      PureDelta0.bex_pair 0 ((PureDelta0.mem 1 3).and ((PureDelta0.mem 0 4).and
        (PureDelta0.bex 3 (PureDelta0.bex 4 ((hPairMem 3 1 0 7).and (PureDelta0.pair_mem 1 2 8))))))
    have hD1 := hRaw.toDefinable1 (M := M) [lmaLambda M, lmaNicePreorders M, π, s] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem hω2M hNiceM)
  have hBookFunc : ZFSet.IsFunc (lmaLambda M) (lmaNicePreorders M) book := by
    refine ⟨fun pr hpr => (ZFSet.mem_sep.mp hpr).1, fun α hα => ?_⟩
    obtain ⟨q, hαq, _⟩ := hπFunc.2 α hα
    obtain ⟨γ, hγ, δ, hδ, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.pair_mem_prod.mp (hπFunc.1 hαq)).2
    obtain ⟨F, hγF, _⟩ := hsFunc.2 γ hγ
    have hFN := (ZFSet.pair_mem_prod.mp (hsFunc.1 hγF)).2
    refine ⟨F, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hα, hFN⟩,
      α, F, rfl, hα, hFN, γ, hγ, δ, hδ, hαq, hγF⟩, fun F' hF' => ?_⟩
    obtain ⟨_, _, _, hp, _, _, γ', _, δ', _, hαq', hγ'F'⟩ := ZFSet.mem_sep.mp hF'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    have hqEq := (isFunction_of_isFunc hπFunc).2 α _ _ hαq' hαq
    obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp hqEq
    exact (isFunction_of_isFunc hsFunc).2 γ' F' F hγ'F' hγF
  refine ⟨book, hBookM, hBookFunc, fun F hFN α₀ hα₀ => ?_⟩
  obtain ⟨γ, hγ, hγF⟩ := hsSurj F hFN
  -- Cannot have every `(γ, δ)` (`δ ∈ ω₂`) hit only by `α ≤ α₀`, since `|insert α₀ α₀| ≤ ω₁ < ω₂`!
  by_contra hNo; push Not at hNo
  -- Build a surjection `insert α₀ α₀ ↠ ω₂` (contradicting `isCardinalIn_lmaLambda`) via `π`!
  have hα₀M := TransitiveModel.trans hω2M hα₀
  have hInsM := TransitiveModel.insert_mem hα₀M hα₀M
  let g := ZFSet.sep (fun pr => ∃ α δ, pr = ZFSet.pair α δ ∧ α ∈ insert α₀ α₀ ∧ δ ∈ lmaLambda M ∧
      (ZFSet.pair α (ZFSet.pair γ δ) ∈ π ∨
       ((∀ δ' ∈ lmaLambda M, ZFSet.pair α (ZFSet.pair γ δ') ∉ π) ∧ δ = ∅)))
    (ZFSet.prod (insert α₀ α₀) (lmaLambda M))
  have hgM : g ∈ M := by
    have hPairMem (a b c f : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ZFSet.pair (ρ a) (ZFSet.pair (ρ b) (ρ c)) ∈ ρ f) :=
      (PureDelta0.bex_pair_mem f ((PureDelta0.eq 1 (a + 2)).and
        (PureDelta0.isPair (b + 2) (c + 2) 0))).of_iff fun ρ =>
          ⟨fun ⟨u, v, huv, hu, hv⟩ => by
            simp only [envCons_zero, envCons_succ] at hu hv; rw [hu, hv] at huv; exact huv,
           fun h => ⟨ρ a, ZFSet.pair (ρ b) (ρ c), h, rfl, rfl⟩⟩
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        -- `0=pr, 1=ins, 2=ω₂, 3=γ, 4=π`
        ∃ α δ, ρ 0 = ZFSet.pair α δ ∧ α ∈ ρ 1 ∧ δ ∈ ρ 2 ∧
          (ZFSet.pair α (ZFSet.pair (ρ 3) δ) ∈ ρ 4 ∨
           ((∀ δ' ∈ ρ 2, ZFSet.pair α (ZFSet.pair (ρ 3) δ') ∉ ρ 4) ∧ δ = ∅))) :=
      PureDelta0.bex_pair 0 ((PureDelta0.mem 1 3).and ((PureDelta0.mem 0 4).and
        ((hPairMem 1 5 0 6).or
          ((PureDelta0.ball 4 (hPairMem 2 6 0 7).not).and (PureDelta0.isEmpty 0)))))
    have hD1 := hRaw.toDefinable1 (M := M)
      [insert α₀ α₀, lmaLambda M, γ, π] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl
        · exact hInsM
        · exact hω2M
        · exact TransitiveModel.trans hω2M hγ
        · exact hπM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem hInsM hω2M)
  have hgSurj : HasSurjectionIn M (insert α₀ α₀) (lmaLambda M) := by
    refine ⟨g, hgM, ⟨fun pr hpr => (ZFSet.mem_sep.mp hpr).1, fun α hα => ?_⟩, fun δ hδ => ?_⟩
    · by_cases hHit : ∃ δ ∈ lmaLambda M, ZFSet.pair α (ZFSet.pair γ δ) ∈ π
      · obtain ⟨δ, hδ, hαπ⟩ := hHit
        refine ⟨δ, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hα, hδ⟩,
          α, δ, rfl, hα, hδ, Or.inl hαπ⟩, fun δ' hδ' => ?_⟩
        obtain ⟨_, _, _, hp, _, _, hαπ' | ⟨hNo, _⟩⟩ := ZFSet.mem_sep.mp hδ'
        · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
          exact (ZFSet.pair_inj.mp ((isFunction_of_isFunc hπFunc).2 α _ _ hαπ' hαπ)).2
        · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; exact (hNo δ hδ hαπ).elim
      · have hNo' : ∀ δ' ∈ lmaLambda M, ZFSet.pair α (ZFSet.pair γ δ') ∉ π :=
          fun δ' hδ' h => hHit ⟨δ', hδ', h⟩
        refine ⟨∅, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hα, h0ω2⟩,
          α, ∅, rfl, hα, h0ω2, Or.inr ⟨hNo', rfl⟩⟩, fun δ' hδ' => ?_⟩
        obtain ⟨_, _, _, hp, _, hδ'2, hαπ' | ⟨_, rfl⟩⟩ := ZFSet.mem_sep.mp hδ'
        · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; exact (hNo' δ' hδ'2 hαπ').elim
        · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; rfl
    · obtain ⟨α, hαω2, hαπ⟩ := hπSurj (ZFSet.pair γ δ) (ZFSet.pair_mem_prod.mpr ⟨hγ, hδ⟩)
      have hAppEq : apply book α = F := apply_eq_of_mem (isFunction_of_isFunc hBookFunc)
        (ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hαω2, hFN⟩,
          α, F, rfl, hαω2, hFN, γ, hγ, δ, hδ, hαπ, hγF⟩)
      have hαIns : α ∈ insert α₀ α₀ := by
        rcases ZFSet.IsOrdinal.mem_trichotomous (hω2Ord.mem hαω2) (hω2Ord.mem hα₀) with
          hlt | heq | hgt
        · exact ZFSet.mem_insert_of_mem _ hlt
        · exact heq ▸ ZFSet.mem_insert _ _
        · exact (hNo α hαω2 hgt hAppEq).elim
      exact ⟨α, hαIns, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hαIns, hδ⟩,
        α, δ, rfl, hαIns, hδ, Or.inl hαπ⟩⟩
  have hInsω2 : insert α₀ α₀ ∈ lmaLambda M := by
    have hLim := isSuccLimit_rank_of_isCardinalIn hω2M isCardinalIn_lmaLambda
      (omega_subset_lmaLambda)
    have hLt : α₀.rank < (lmaLambda M).rank := by
      rw [← Ordinal.toZFSet_mem_toZFSet_iff, (hω2Ord.mem hα₀).toZFSet_rank_eq,
        hω2Ord.toZFSet_rank_eq]; exact hα₀
    rw [← hω2Ord.toZFSet_rank_eq, ← (hω2Ord.mem hα₀).toZFSet_rank_eq, ← toZFSet_succ]
    exact Ordinal.toZFSet_mem_toZFSet_iff.mpr (hLim.succ_lt hLt)
  exact isCardinalIn_lmaLambda.2 (insert α₀ α₀) hInsω2
    (hasInjectionIn_of_hasSurjectionIn hω2M hInsM hgSurj)


/-- `F` is forced by `∅` to name a ccc preorder on `ω₁^M` over `(fsDomain M α, leα)`:
no condition `p ∈ Pα` and nice name `g ∈ lmaCntFuns M` force an unbounded antichain in `ω₁^M`. -/
def LMAIsCCC (M : Set ZFSet.{u}) [TransitiveModel M] (α leα F : ZFSet.{u}) : Prop :=
  ∀ g ∈ lmaCntFuns M, ∀ p ∈ fsDomain M α,
    ¬ ((∀ γ ∈ aleph1In M, ∀ q ∈ fsDomain M α, ZFSet.pair q p ∈ leα →
          ∃ r ∈ fsDomain M α, ZFSet.pair r q ∈ leα ∧
            ∃ ξ ∈ aleph1In M, γ ∈ ξ ∧ FSInA (fsDomain M α) leα g r ξ) ∧
       (∀ ξ ∈ aleph1In M, ∀ η ∈ aleph1In M, ξ ≠ η →
          ∀ q ∈ fsDomain M α, ZFSet.pair q p ∈ leα →
            FSInA (fsDomain M α) leα g q ξ → FSInA (fsDomain M α) leα g q η →
            ∀ r ∈ fsDomain M α, ZFSet.pair r q ∈ leα → ∀ ζ ∈ aleph1In M,
              ¬ (FSNameMem (fsDomain M α) leα F r ζ ξ ∧
                 FSNameMem (fsDomain M α) leα F r ζ η)))

/-- Combined stage validity predicate: `F` is forced to be a ccc preorder on `ω₁^M` with top `∅`. -/
def LMAStageGood (M : Set ZFSet.{u}) [TransitiveModel M] (α leα F : ZFSet.{u}) : Prop :=
  FSIsPreorder M α leα F ∧ LMAIsCCC M α leα F


private theorem pureDelta0_lmaStageGood :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ((∀ ξ ∈ ρ 3, ∀ q ∈ ρ 4, dom q ⊆ ρ 0 → ZFSet.pair q (ρ 6) ∈ ρ 1 →
          ∃ r ∈ ρ 4, dom r ⊆ ρ 0 ∧ ZFSet.pair r q ∈ ρ 1 ∧
            ∃ S ∈ ran (ρ 2), ZFSet.pair (ZFSet.pair ξ ξ) S ∈ ρ 2 ∧
              ∃ t ∈ S, t ∈ ρ 4 ∧ dom t ⊆ ρ 0 ∧ ZFSet.pair r t ∈ ρ 1) ∧
       (∀ ξ ∈ ρ 3, ∀ q ∈ ρ 4, dom q ⊆ ρ 0 → ZFSet.pair q (ρ 6) ∈ ρ 1 →
          ∃ r ∈ ρ 4, dom r ⊆ ρ 0 ∧ ZFSet.pair r q ∈ ρ 1 ∧
            ∃ S ∈ ran (ρ 2), ZFSet.pair (ZFSet.pair ξ (ρ 6)) S ∈ ρ 2 ∧
              ∃ t ∈ S, t ∈ ρ 4 ∧ dom t ⊆ ρ 0 ∧ ZFSet.pair r t ∈ ρ 1) ∧
       (∀ p ∈ ρ 4, dom p ⊆ ρ 0 → ∀ ξ ∈ ρ 3, ∀ η ∈ ρ 3, ∀ ζ ∈ ρ 3,
          (∀ q ∈ ρ 4, dom q ⊆ ρ 0 → ZFSet.pair q p ∈ ρ 1 →
            ∃ r ∈ ρ 4, dom r ⊆ ρ 0 ∧ ZFSet.pair r q ∈ ρ 1 ∧
              ∃ S ∈ ran (ρ 2), ZFSet.pair (ZFSet.pair ξ η) S ∈ ρ 2 ∧
                ∃ t ∈ S, t ∈ ρ 4 ∧ dom t ⊆ ρ 0 ∧ ZFSet.pair r t ∈ ρ 1) →
          (∀ q ∈ ρ 4, dom q ⊆ ρ 0 → ZFSet.pair q p ∈ ρ 1 →
            ∃ r ∈ ρ 4, dom r ⊆ ρ 0 ∧ ZFSet.pair r q ∈ ρ 1 ∧
              ∃ S ∈ ran (ρ 2), ZFSet.pair (ZFSet.pair η ζ) S ∈ ρ 2 ∧
                ∃ t ∈ S, t ∈ ρ 4 ∧ dom t ⊆ ρ 0 ∧ ZFSet.pair r t ∈ ρ 1) →
          (∀ q ∈ ρ 4, dom q ⊆ ρ 0 → ZFSet.pair q p ∈ ρ 1 →
            ∃ r ∈ ρ 4, dom r ⊆ ρ 0 ∧ ZFSet.pair r q ∈ ρ 1 ∧
              ∃ S ∈ ran (ρ 2), ZFSet.pair (ZFSet.pair ξ ζ) S ∈ ρ 2 ∧
                ∃ t ∈ S, t ∈ ρ 4 ∧ dom t ⊆ ρ 0 ∧ ZFSet.pair r t ∈ ρ 1))) ∧
      (∀ g ∈ ρ 5, ∀ p ∈ ρ 4, dom p ⊆ ρ 0 →
        ¬ ((∀ γ ∈ ρ 3, ∀ q ∈ ρ 4, dom q ⊆ ρ 0 → ZFSet.pair q p ∈ ρ 1 →
              ∃ r ∈ ρ 4, dom r ⊆ ρ 0 ∧ ZFSet.pair r q ∈ ρ 1 ∧
                ∃ ξ ∈ ρ 3, γ ∈ ξ ∧
                  ∀ q' ∈ ρ 4, dom q' ⊆ ρ 0 → ZFSet.pair q' r ∈ ρ 1 →
                    ∃ r' ∈ ρ 4, dom r' ⊆ ρ 0 ∧ ZFSet.pair r' q' ∈ ρ 1 ∧
                      ∃ S ∈ ran g, ZFSet.pair ξ S ∈ g ∧
                        ∃ t ∈ S, t ∈ ρ 4 ∧ dom t ⊆ ρ 0 ∧ ZFSet.pair r' t ∈ ρ 1) ∧
           (∀ ξ ∈ ρ 3, ∀ η ∈ ρ 3, ξ ≠ η →
              ∀ q ∈ ρ 4, dom q ⊆ ρ 0 → ZFSet.pair q p ∈ ρ 1 →
                (∀ q' ∈ ρ 4, dom q' ⊆ ρ 0 → ZFSet.pair q' q ∈ ρ 1 →
                  ∃ r' ∈ ρ 4, dom r' ⊆ ρ 0 ∧ ZFSet.pair r' q' ∈ ρ 1 ∧
                    ∃ S ∈ ran g, ZFSet.pair ξ S ∈ g ∧
                      ∃ t ∈ S, t ∈ ρ 4 ∧ dom t ⊆ ρ 0 ∧ ZFSet.pair r' t ∈ ρ 1) →
                (∀ q' ∈ ρ 4, dom q' ⊆ ρ 0 → ZFSet.pair q' q ∈ ρ 1 →
                  ∃ r' ∈ ρ 4, dom r' ⊆ ρ 0 ∧ ZFSet.pair r' q' ∈ ρ 1 ∧
                    ∃ S ∈ ran g, ZFSet.pair η S ∈ g ∧
                      ∃ t ∈ S, t ∈ ρ 4 ∧ dom t ⊆ ρ 0 ∧ ZFSet.pair r' t ∈ ρ 1) →
                ∀ r ∈ ρ 4, dom r ⊆ ρ 0 → ZFSet.pair r q ∈ ρ 1 → ∀ ζ ∈ ρ 3,
                  ¬ ((∀ q' ∈ ρ 4, dom q' ⊆ ρ 0 → ZFSet.pair q' r ∈ ρ 1 →
                        ∃ r' ∈ ρ 4, dom r' ⊆ ρ 0 ∧ ZFSet.pair r' q' ∈ ρ 1 ∧
                          ∃ S ∈ ran (ρ 2), ZFSet.pair (ZFSet.pair ζ ξ) S ∈ ρ 2 ∧
                            ∃ t ∈ S, t ∈ ρ 4 ∧ dom t ⊆ ρ 0 ∧ ZFSet.pair r' t ∈ ρ 1) ∧
                     (∀ q' ∈ ρ 4, dom q' ⊆ ρ 0 → ZFSet.pair q' r ∈ ρ 1 →
                        ∃ r' ∈ ρ 4, dom r' ⊆ ρ 0 ∧ ZFSet.pair r' q' ∈ ρ 1 ∧
                          ∃ S ∈ ran (ρ 2), ZFSet.pair (ZFSet.pair ζ η) S ∈ ρ 2 ∧
                            ∃ t ∈ S, t ∈ ρ 4 ∧ dom t ⊆ ρ 0 ∧ ZFSet.pair r' t ∈ ρ 1)))))) := by
  have hDomSub (a b : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => dom (ρ a) ⊆ ρ b) :=
    PureDelta0.ball_dom a (PureDelta0.mem 0 (b + 1))
  let mRefl : ℕ → ℕ | 0 => 1 | 1 => 2 | 2 => 3 | 3 => 7 | 4 => 0 | 5 => 0 | _ => 5
  let mTop : ℕ → ℕ | 0 => 1 | 1 => 2 | 2 => 3 | 3 => 7 | 4 => 0 | 5 => 7 | _ => 5
  let mTr1 : ℕ → ℕ | 0 => 4 | 1 => 5 | 2 => 6 | 3 => 3 | 4 => 2 | 5 => 1 | _ => 8
  let mTr2 : ℕ → ℕ | 0 => 4 | 1 => 5 | 2 => 6 | 3 => 3 | 4 => 1 | 5 => 0 | _ => 8
  let mTr3 : ℕ → ℕ | 0 => 4 | 1 => 5 | 2 => 6 | 3 => 3 | 4 => 2 | 5 => 0 | _ => 8
  have hPre :=
    (PureDelta0.ball 3 (pureDelta0_fsNameMem.reindex mRefl)).and
    ((PureDelta0.ball 3 (pureDelta0_fsNameMem.reindex mTop)).and
     (PureDelta0.ball 4 ((hDomSub 0 1).imp (PureDelta0.ball 4 (PureDelta0.ball 5 (PureDelta0.ball 6
       ((pureDelta0_fsNameMem.reindex mTr1).imp
        ((pureDelta0_fsNameMem.reindex mTr2).imp (pureDelta0_fsNameMem.reindex mTr3)))))))))
  let inAUnb : ℕ → ℕ | 0 => 6 | 1 => 7 | 2 => 5 | 3 => 1 | 4 => 0 | _ => 10
  have hUnb := PureDelta0.ball 5 (PureDelta0.ball 7 ((hDomSub 0 4).imp
    ((PureDelta0.pair_mem 0 2 5).imp (PureDelta0.bex 8 ((hDomSub 0 5).and
      ((PureDelta0.pair_mem 0 1 6).and (PureDelta0.bex 8 ((PureDelta0.mem 3 0).and
        (pureDelta0_fsInA.reindex inAUnb)))))))))
  let inA1 : ℕ → ℕ | 0 => 5 | 1 => 6 | 2 => 4 | 3 => 0 | 4 => 2 | _ => 9
  let inA2 : ℕ → ℕ | 0 => 5 | 1 => 6 | 2 => 4 | 3 => 0 | 4 => 1 | _ => 9
  let mC1 : ℕ → ℕ | 0 => 7 | 1 => 8 | 2 => 9 | 3 => 1 | 4 => 0 | 5 => 4 | _ => 11
  let mC2 : ℕ → ℕ | 0 => 7 | 1 => 8 | 2 => 9 | 3 => 1 | 4 => 0 | 5 => 3 | _ => 11
  have hAnti := PureDelta0.ball 5 (PureDelta0.ball 6 ((PureDelta0.eq 1 0).not.imp
    (PureDelta0.ball 8 ((hDomSub 0 5).imp ((PureDelta0.pair_mem 0 3 6).imp
      ((pureDelta0_fsInA.reindex inA1).imp ((pureDelta0_fsInA.reindex inA2).imp
        (PureDelta0.ball 9 ((hDomSub 0 6).imp ((PureDelta0.pair_mem 0 1 7).imp
          (PureDelta0.ball 9 (((pureDelta0_fsNameMem.reindex mC1).and
            (pureDelta0_fsNameMem.reindex mC2)).not))))))))))))
  have hCCC := PureDelta0.ball 5 (PureDelta0.ball 5 ((hDomSub 0 2).imp (hUnb.and hAnti).not))
  exact hPre.and hCCC

/-- Equivalence between the raw `PureDelta0` predicate and `LMAStageGood` for `α ⊆ ω₂^M` and
`F ∈ lmaNicePreorders M`. -/
private theorem lmaStageGood_iff_raw {α leα F : ZFSet.{u}} (hαM : α ∈ M) (hαSub : α ⊆ lmaLambda M)
    (hFN : F ∈ lmaNicePreorders M) :
    LMAStageGood M α leα F ↔
      ((∀ ξ ∈ aleph1In M, ∀ q ∈ fsDomain M (lmaLambda M), dom q ⊆ α → ZFSet.pair q ∅ ∈ leα →
          ∃ r ∈ fsDomain M (lmaLambda M), dom r ⊆ α ∧ ZFSet.pair r q ∈ leα ∧
            ∃ S ∈ ran F, ZFSet.pair (ZFSet.pair ξ ξ) S ∈ F ∧
              ∃ t ∈ S, t ∈ fsDomain M (lmaLambda M) ∧ dom t ⊆ α ∧ ZFSet.pair r t ∈ leα) ∧
       (∀ ξ ∈ aleph1In M, ∀ q ∈ fsDomain M (lmaLambda M), dom q ⊆ α → ZFSet.pair q ∅ ∈ leα →
          ∃ r ∈ fsDomain M (lmaLambda M), dom r ⊆ α ∧ ZFSet.pair r q ∈ leα ∧
            ∃ S ∈ ran F, ZFSet.pair (ZFSet.pair ξ ∅) S ∈ F ∧
              ∃ t ∈ S, t ∈ fsDomain M (lmaLambda M) ∧ dom t ⊆ α ∧ ZFSet.pair r t ∈ leα) ∧
       (∀ p ∈ fsDomain M (lmaLambda M), dom p ⊆ α →
          ∀ ξ ∈ aleph1In M, ∀ η ∈ aleph1In M, ∀ ζ ∈ aleph1In M,
          (∀ q ∈ fsDomain M (lmaLambda M), dom q ⊆ α → ZFSet.pair q p ∈ leα →
            ∃ r ∈ fsDomain M (lmaLambda M), dom r ⊆ α ∧ ZFSet.pair r q ∈ leα ∧
              ∃ S ∈ ran F, ZFSet.pair (ZFSet.pair ξ η) S ∈ F ∧
                ∃ t ∈ S, t ∈ fsDomain M (lmaLambda M) ∧ dom t ⊆ α ∧ ZFSet.pair r t ∈ leα) →
          (∀ q ∈ fsDomain M (lmaLambda M), dom q ⊆ α → ZFSet.pair q p ∈ leα →
            ∃ r ∈ fsDomain M (lmaLambda M), dom r ⊆ α ∧ ZFSet.pair r q ∈ leα ∧
              ∃ S ∈ ran F, ZFSet.pair (ZFSet.pair η ζ) S ∈ F ∧
                ∃ t ∈ S, t ∈ fsDomain M (lmaLambda M) ∧ dom t ⊆ α ∧ ZFSet.pair r t ∈ leα) →
          (∀ q ∈ fsDomain M (lmaLambda M), dom q ⊆ α → ZFSet.pair q p ∈ leα →
            ∃ r ∈ fsDomain M (lmaLambda M), dom r ⊆ α ∧ ZFSet.pair r q ∈ leα ∧
              ∃ S ∈ ran F, ZFSet.pair (ZFSet.pair ξ ζ) S ∈ F ∧
                ∃ t ∈ S, t ∈ fsDomain M (lmaLambda M) ∧ dom t ⊆ α ∧ ZFSet.pair r t ∈ leα))) ∧
      (∀ g ∈ lmaCntFuns M, ∀ p ∈ fsDomain M (lmaLambda M), dom p ⊆ α →
        ¬ ((∀ γ ∈ aleph1In M, ∀ q ∈ fsDomain M (lmaLambda M), dom q ⊆ α → ZFSet.pair q p ∈ leα →
              ∃ r ∈ fsDomain M (lmaLambda M), dom r ⊆ α ∧ ZFSet.pair r q ∈ leα ∧
                ∃ ξ ∈ aleph1In M, γ ∈ ξ ∧
                  ∀ q' ∈ fsDomain M (lmaLambda M), dom q' ⊆ α → ZFSet.pair q' r ∈ leα →
                    ∃ r' ∈ fsDomain M (lmaLambda M), dom r' ⊆ α ∧ ZFSet.pair r' q' ∈ leα ∧
                      ∃ S ∈ ran g, ZFSet.pair ξ S ∈ g ∧
                        ∃ t ∈ S, t ∈ fsDomain M (lmaLambda M) ∧ dom t ⊆ α ∧ ZFSet.pair r' t ∈ leα) ∧
           (∀ ξ ∈ aleph1In M, ∀ η ∈ aleph1In M, ξ ≠ η →
              ∀ q ∈ fsDomain M (lmaLambda M), dom q ⊆ α → ZFSet.pair q p ∈ leα →
                (∀ q' ∈ fsDomain M (lmaLambda M), dom q' ⊆ α → ZFSet.pair q' q ∈ leα →
                  ∃ r' ∈ fsDomain M (lmaLambda M), dom r' ⊆ α ∧ ZFSet.pair r' q' ∈ leα ∧
                    ∃ S ∈ ran g, ZFSet.pair ξ S ∈ g ∧
                      ∃ t ∈ S, t ∈ fsDomain M (lmaLambda M) ∧ dom t ⊆ α ∧ ZFSet.pair r' t ∈ leα) →
                (∀ q' ∈ fsDomain M (lmaLambda M), dom q' ⊆ α → ZFSet.pair q' q ∈ leα →
                  ∃ r' ∈ fsDomain M (lmaLambda M), dom r' ⊆ α ∧ ZFSet.pair r' q' ∈ leα ∧
                    ∃ S ∈ ran g, ZFSet.pair η S ∈ g ∧
                      ∃ t ∈ S, t ∈ fsDomain M (lmaLambda M) ∧ dom t ⊆ α ∧ ZFSet.pair r' t ∈ leα) →
                ∀ r ∈ fsDomain M (lmaLambda M), dom r ⊆ α → ZFSet.pair r q ∈ leα → ∀ ζ ∈ aleph1In M,
                  ¬ ((∀ q' ∈ fsDomain M (lmaLambda M), dom q' ⊆ α → ZFSet.pair q' r ∈ leα →
                        ∃ r' ∈ fsDomain M (lmaLambda M), dom r' ⊆ α ∧ ZFSet.pair r' q' ∈ leα ∧
                          ∃ S ∈ ran F, ZFSet.pair (ZFSet.pair ζ ξ) S ∈ F ∧
                            ∃ t ∈ S, t ∈ fsDomain M (lmaLambda M) ∧ dom t ⊆ α ∧
                              ZFSet.pair r' t ∈ leα) ∧
                     (∀ q' ∈ fsDomain M (lmaLambda M), dom q' ⊆ α → ZFSet.pair q' r ∈ leα →
                        ∃ r' ∈ fsDomain M (lmaLambda M), dom r' ⊆ α ∧ ZFSet.pair r' q' ∈ leα ∧
                          ∃ S ∈ ran F, ZFSet.pair (ZFSet.pair ζ η) S ∈ F ∧
                            ∃ t ∈ S, t ∈ fsDomain M (lmaLambda M) ∧ dom t ⊆ α ∧
                              ZFSet.pair r' t ∈ leα))))) := by
  have hω1M : aleph1In M ∈ M := aleph1In_mem
  have hω2M : lmaLambda M ∈ M := lmaLambda_mem
  have hDomIff : ∀ p, p ∈ fsDomain M α ↔ p ∈ fsDomain M (lmaLambda M) ∧ dom p ⊆ α :=
    fun p => mem_fsDomain_iff_dom_subset hαM hω2M hαSub
  have hFFunc := ((TransitiveModel.mem_funsIn (TransitiveModel.prod_mem hω1M hω1M)
    (cntSubsetsIn_mem (fsDomain_mem hω2M))).mp hFN).2
  have hMemIff : ∀ p ξ η, ξ ∈ aleph1In M → η ∈ aleph1In M →
      (FSNameMem (fsDomain M α) leα F p ξ η ↔
        ∀ q ∈ fsDomain M (lmaLambda M), dom q ⊆ α → ZFSet.pair q p ∈ leα →
          ∃ r ∈ fsDomain M (lmaLambda M), dom r ⊆ α ∧ ZFSet.pair r q ∈ leα ∧
            ∃ S ∈ ran F, ZFSet.pair (ZFSet.pair ξ η) S ∈ F ∧
              ∃ t ∈ S, t ∈ fsDomain M (lmaLambda M) ∧ dom t ⊆ α ∧ ZFSet.pair r t ∈ leα) := by
    intro p ξ η hξ hη
    have hFapp := pair_apply_mem (isFunction_of_isFunc hFFunc)
      ((dom_eq_of_isFunc hFFunc).symm ▸ ZFSet.pair_mem_prod.mpr ⟨hξ, hη⟩)
    simp only [FSNameMem, hDomIff, and_imp]
    refine forall_congr' fun q => imp_congr_right fun _ => imp_congr_right fun _ =>
      imp_congr_right fun _ => exists_congr fun r =>
      ⟨fun ⟨⟨hrP, hrD⟩, hrq, t, ht, ⟨htP, htD⟩, hrt⟩ =>
        ⟨hrP, hrD, hrq, apply F (ZFSet.pair ξ η), mem_ran.mpr ⟨_, hFapp⟩, hFapp,
          t, ht, htP, htD, hrt⟩,
       fun ⟨hrP, hrD, hrq, S, _, hFS, t, ht, htP, htD, hrt⟩ =>
        ⟨⟨hrP, hrD⟩, hrq, t, ((isFunction_of_isFunc hFFunc).2 _ S _ hFS hFapp) ▸ ht,
          ⟨htP, htD⟩, hrt⟩⟩
  have hInAIff : ∀ g ∈ lmaCntFuns M, ∀ p ξ, ξ ∈ aleph1In M →
      (FSInA (fsDomain M α) leα g p ξ ↔
        ∀ q ∈ fsDomain M (lmaLambda M), dom q ⊆ α → ZFSet.pair q p ∈ leα →
          ∃ r ∈ fsDomain M (lmaLambda M), dom r ⊆ α ∧ ZFSet.pair r q ∈ leα ∧
            ∃ S ∈ ran g, ZFSet.pair ξ S ∈ g ∧
              ∃ t ∈ S, t ∈ fsDomain M (lmaLambda M) ∧ dom t ⊆ α ∧ ZFSet.pair r t ∈ leα) := by
    intro g hg p ξ hξ
    have hgFunc :=
      ((TransitiveModel.mem_funsIn hω1M (cntSubsetsIn_mem (fsDomain_mem hω2M))).mp hg).2
    have hgapp := pair_apply_mem (isFunction_of_isFunc hgFunc) ((dom_eq_of_isFunc hgFunc).symm ▸ hξ)
    simp only [FSInA, hDomIff, and_imp]
    refine forall_congr' fun q => imp_congr_right fun _ => imp_congr_right fun _ =>
      imp_congr_right fun _ => exists_congr fun r =>
      ⟨fun ⟨⟨hrP, hrD⟩, hrq, t, ht, ⟨htP, htD⟩, hrt⟩ =>
        ⟨hrP, hrD, hrq, apply g ξ, mem_ran.mpr ⟨_, hgapp⟩, hgapp, t, ht, htP, htD, hrt⟩,
       fun ⟨hrP, hrD, hrq, S, _, hgS, t, ht, htP, htD, hrt⟩ =>
        ⟨⟨hrP, hrD⟩, hrq, t, ((isFunction_of_isFunc hgFunc).2 _ S _ hgS hgapp) ▸ ht,
          ⟨htP, htD⟩, hrt⟩⟩
  have h01 : (∅ : ZFSet.{u}) ∈ aleph1In M := omega_subset_alephNatIn 1 (zfNat_mem_omega 0)
  unfold LMAStageGood FSIsPreorder LMAIsCCC
  refine and_congr (and_congr (forall_congr' fun ξ => imp_congr_right fun hξ => hMemIff ∅ ξ ξ hξ hξ)
    (and_congr (forall_congr' fun ξ => imp_congr_right fun hξ => hMemIff ∅ ξ ∅ hξ h01)
      (forall_congr' fun p => by
        rw [hDomIff, and_imp]
        exact imp_congr_right fun _ => imp_congr_right fun _ =>
          forall_congr' fun ξ => imp_congr_right fun hξ =>
          forall_congr' fun η => imp_congr_right fun hη =>
          forall_congr' fun ζ => imp_congr_right fun hζ =>
          imp_congr (hMemIff p ξ η hξ hη)
            (imp_congr (hMemIff p η ζ hη hζ) (hMemIff p ξ ζ hξ hζ))))) ?_
  refine forall_congr' fun g => imp_congr_right fun hg => forall_congr' fun p => by
    rw [hDomIff, and_imp]
    refine imp_congr_right fun _ => imp_congr_right fun _ => not_congr (and_congr ?_ ?_)
    · refine forall_congr' fun γ => imp_congr_right fun _ => forall_congr' fun q => by
        rw [hDomIff, and_imp]
        refine imp_congr_right fun _ => imp_congr_right fun _ => imp_congr_right fun _ =>
          exists_congr fun r => by
          simp only [hDomIff, and_assoc]
          exact and_congr_right fun _ => and_congr_right fun _ => and_congr_right fun _ =>
            exists_congr fun ξ => and_congr_right fun hξ => and_congr_right fun _ =>
            hInAIff g hg r ξ hξ
    · refine forall_congr' fun ξ => imp_congr_right fun hξ =>
        forall_congr' fun η => imp_congr_right fun hη => imp_congr_right fun _ =>
        forall_congr' fun q => by
        rw [hDomIff, and_imp]
        refine imp_congr_right fun _ => imp_congr_right fun _ => imp_congr_right fun _ =>
          imp_congr (hInAIff g hg q ξ hξ) (imp_congr (hInAIff g hg q η hη)
            (forall_congr' fun r => by
              rw [hDomIff, and_imp]
              exact imp_congr_right fun _ => imp_congr_right fun _ => imp_congr_right fun _ =>
                forall_congr' fun ζ => imp_congr_right fun hζ =>
                not_congr (and_congr (hMemIff r ζ ξ hζ hξ) (hMemIff r ζ η hζ hη))))

/-- Step function for defining `lmaIterLe book α` by `wfRec` on `α ∈ insert ω₂^M ω₂^M`. -/
def lmaIterStep (M : Set ZFSet.{u}) [TransitiveModel M] (book α r : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun pr => ∃ p q, pr = ZFSet.pair p q ∧ p ∈ fsDomain M α ∧ q ∈ fsDomain M α ∧
      dom q ⊆ dom p ∧ ∀ β ∈ dom q,
        LMAStageGood M β (apply r β) (apply book β) →
        FSNameMem (fsDomain M β) (apply r β) (apply book β)
          (restrict p β) (apply p β) (apply q β))
    (ZFSet.prod (fsDomain M (lmaLambda M)) (fsDomain M (lmaLambda M)))

/-- The preorder relation `≤_α` of stage `α ≤ ω₂^M` of the finite-support iteration. -/
def lmaIterLe (M : Set ZFSet.{u}) [TransitiveModel M] (book α : ZFSet.{u}) : ZFSet.{u} :=
  wfRec (lmaIterStep M book) α

/-- Raw `PureDelta0` predicate for `lmaIterStep` over `P₂ × P₂` with env
`0=pr, 1=α, 2=r, 3=ω₁, 4=P₂, 5=CntFuns, 6=book, 7=∅`. -/
private theorem pureDelta0_lmaIterStep :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ p q, ρ 0 = ZFSet.pair p q ∧ dom p ⊆ ρ 1 ∧ dom q ⊆ ρ 1 ∧
        (∀ β ∈ dom q, β ∈ dom p) ∧
        ∀ β ∈ dom q, ∀ leβ ∈ ran (ρ 2), ZFSet.pair β leβ ∈ ρ 2 →
          ∀ Fβ ∈ ran (ρ 6), ZFSet.pair β Fβ ∈ ρ 6 →
            ∀ p' ∈ ρ 4,
              ((∀ z ∈ p', z ∈ p ∧ ∃ γ ∈ β, ∃ ξ ∈ ρ 3, z = ZFSet.pair γ ξ) ∧
               (∀ z ∈ p, (∃ γ ∈ β, ∃ ξ ∈ ρ 3, z = ZFSet.pair γ ξ) → z ∈ p')) →
              (((∀ ξ ∈ ρ 3, ∀ q₀ ∈ ρ 4, dom q₀ ⊆ β → ZFSet.pair q₀ (ρ 7) ∈ leβ →
                  ∃ r₀ ∈ ρ 4, dom r₀ ⊆ β ∧ ZFSet.pair r₀ q₀ ∈ leβ ∧
                    ∃ S ∈ ran Fβ, ZFSet.pair (ZFSet.pair ξ ξ) S ∈ Fβ ∧
                      ∃ t ∈ S, t ∈ ρ 4 ∧ dom t ⊆ β ∧ ZFSet.pair r₀ t ∈ leβ) ∧
                (∀ ξ ∈ ρ 3, ∀ q₀ ∈ ρ 4, dom q₀ ⊆ β → ZFSet.pair q₀ (ρ 7) ∈ leβ →
                  ∃ r₀ ∈ ρ 4, dom r₀ ⊆ β ∧ ZFSet.pair r₀ q₀ ∈ leβ ∧
                    ∃ S ∈ ran Fβ, ZFSet.pair (ZFSet.pair ξ (ρ 7)) S ∈ Fβ ∧
                      ∃ t ∈ S, t ∈ ρ 4 ∧ dom t ⊆ β ∧ ZFSet.pair r₀ t ∈ leβ) ∧
                (∀ p₀ ∈ ρ 4, dom p₀ ⊆ β → ∀ ξ ∈ ρ 3, ∀ η ∈ ρ 3, ∀ ζ ∈ ρ 3,
                  (∀ q₀ ∈ ρ 4, dom q₀ ⊆ β → ZFSet.pair q₀ p₀ ∈ leβ →
                    ∃ r₀ ∈ ρ 4, dom r₀ ⊆ β ∧ ZFSet.pair r₀ q₀ ∈ leβ ∧
                      ∃ S ∈ ran Fβ, ZFSet.pair (ZFSet.pair ξ η) S ∈ Fβ ∧
                        ∃ t ∈ S, t ∈ ρ 4 ∧ dom t ⊆ β ∧ ZFSet.pair r₀ t ∈ leβ) →
                  (∀ q₀ ∈ ρ 4, dom q₀ ⊆ β → ZFSet.pair q₀ p₀ ∈ leβ →
                    ∃ r₀ ∈ ρ 4, dom r₀ ⊆ β ∧ ZFSet.pair r₀ q₀ ∈ leβ ∧
                      ∃ S ∈ ran Fβ, ZFSet.pair (ZFSet.pair η ζ) S ∈ Fβ ∧
                        ∃ t ∈ S, t ∈ ρ 4 ∧ dom t ⊆ β ∧ ZFSet.pair r₀ t ∈ leβ) →
                  (∀ q₀ ∈ ρ 4, dom q₀ ⊆ β → ZFSet.pair q₀ p₀ ∈ leβ →
                    ∃ r₀ ∈ ρ 4, dom r₀ ⊆ β ∧ ZFSet.pair r₀ q₀ ∈ leβ ∧
                      ∃ S ∈ ran Fβ, ZFSet.pair (ZFSet.pair ξ ζ) S ∈ Fβ ∧
                        ∃ t ∈ S, t ∈ ρ 4 ∧ dom t ⊆ β ∧ ZFSet.pair r₀ t ∈ leβ))) ∧
               (∀ g ∈ ρ 5, ∀ p₀ ∈ ρ 4, dom p₀ ⊆ β →
                 ¬ ((∀ γ ∈ ρ 3, ∀ q₀ ∈ ρ 4, dom q₀ ⊆ β → ZFSet.pair q₀ p₀ ∈ leβ →
                       ∃ r₀ ∈ ρ 4, dom r₀ ⊆ β ∧ ZFSet.pair r₀ q₀ ∈ leβ ∧
                         ∃ ξ ∈ ρ 3, γ ∈ ξ ∧
                           ∀ q' ∈ ρ 4, dom q' ⊆ β → ZFSet.pair q' r₀ ∈ leβ →
                             ∃ r' ∈ ρ 4, dom r' ⊆ β ∧ ZFSet.pair r' q' ∈ leβ ∧
                               ∃ S ∈ ran g, ZFSet.pair ξ S ∈ g ∧
                                 ∃ t ∈ S, t ∈ ρ 4 ∧ dom t ⊆ β ∧ ZFSet.pair r' t ∈ leβ) ∧
                    (∀ ξ ∈ ρ 3, ∀ η ∈ ρ 3, ξ ≠ η →
                       ∀ q₀ ∈ ρ 4, dom q₀ ⊆ β → ZFSet.pair q₀ p₀ ∈ leβ →
                         (∀ q' ∈ ρ 4, dom q' ⊆ β → ZFSet.pair q' q₀ ∈ leβ →
                           ∃ r' ∈ ρ 4, dom r' ⊆ β ∧ ZFSet.pair r' q' ∈ leβ ∧
                             ∃ S ∈ ran g, ZFSet.pair ξ S ∈ g ∧
                               ∃ t ∈ S, t ∈ ρ 4 ∧ dom t ⊆ β ∧ ZFSet.pair r' t ∈ leβ) →
                         (∀ q' ∈ ρ 4, dom q' ⊆ β → ZFSet.pair q' q₀ ∈ leβ →
                           ∃ r' ∈ ρ 4, dom r' ⊆ β ∧ ZFSet.pair r' q' ∈ leβ ∧
                             ∃ S ∈ ran g, ZFSet.pair η S ∈ g ∧
                               ∃ t ∈ S, t ∈ ρ 4 ∧ dom t ⊆ β ∧ ZFSet.pair r' t ∈ leβ) →
                         ∀ r₀ ∈ ρ 4, dom r₀ ⊆ β → ZFSet.pair r₀ q₀ ∈ leβ → ∀ ζ ∈ ρ 3,
                           ¬ ((∀ q' ∈ ρ 4, dom q' ⊆ β → ZFSet.pair q' r₀ ∈ leβ →
                                 ∃ r' ∈ ρ 4, dom r' ⊆ β ∧ ZFSet.pair r' q' ∈ leβ ∧
                                   ∃ S ∈ ran Fβ, ZFSet.pair (ZFSet.pair ζ ξ) S ∈ Fβ ∧
                                     ∃ t ∈ S, t ∈ ρ 4 ∧ dom t ⊆ β ∧ ZFSet.pair r' t ∈ leβ) ∧
                              (∀ q' ∈ ρ 4, dom q' ⊆ β → ZFSet.pair q' r₀ ∈ leβ →
                                 ∃ r' ∈ ρ 4, dom r' ⊆ β ∧ ZFSet.pair r' q' ∈ leβ ∧
                                   ∃ S ∈ ran Fβ, ZFSet.pair (ZFSet.pair ζ η) S ∈ Fβ ∧
                                     ∃ t ∈ S, t ∈ ρ 4 ∧ dom t ⊆ β ∧ ZFSet.pair r' t ∈ leβ)))))) →
              ∀ ξp ∈ ρ 3, ZFSet.pair β ξp ∈ p → ∀ ξq ∈ ρ 3, ZFSet.pair β ξq ∈ q →
                ∀ q₀ ∈ ρ 4, dom q₀ ⊆ β → ZFSet.pair q₀ p' ∈ leβ →
                  ∃ r₀ ∈ ρ 4, dom r₀ ⊆ β ∧ ZFSet.pair r₀ q₀ ∈ leβ ∧
                    ∃ S ∈ ran Fβ, ZFSet.pair (ZFSet.pair ξp ξq) S ∈ Fβ ∧
                      ∃ t ∈ S, t ∈ ρ 4 ∧ dom t ⊆ β ∧ ZFSet.pair r₀ t ∈ leβ) := by
  have hDomSub (a b : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => dom (ρ a) ⊆ ρ b) :=
    PureDelta0.ball_dom a (PureDelta0.mem 0 (b + 1))
  let shGood' : ℕ → ℕ | 0 => 3 | 1 => 2 | 2 => 1 | 3 => 9 | 4 => 10 | 5 => 11 | _ => 13
  let shMem' : ℕ → ℕ | 0 => 5 | 1 => 4 | 2 => 3 | 3 => 2 | 4 => 1 | 5 => 0 | _ => 12
  have hRestrP : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      (∀ z ∈ ρ 0, z ∈ ρ 5 ∧ ∃ γ ∈ ρ 3, ∃ ξ ∈ ρ 9, z = ZFSet.pair γ ξ) ∧
      (∀ z ∈ ρ 5, (∃ γ ∈ ρ 3, ∃ ξ ∈ ρ 9, z = ZFSet.pair γ ξ) → z ∈ ρ 0)) :=
    (PureDelta0.ball 0 ((PureDelta0.mem 0 6).and
      (PureDelta0.bex 4 (PureDelta0.bex 11 (PureDelta0.isPair 1 0 2))))).and
    (PureDelta0.ball 5 ((PureDelta0.bex 4 (PureDelta0.bex 11 (PureDelta0.isPair 1 0 2))).imp
      (PureDelta0.mem 0 1)))
  exact PureDelta0.bex_pair 0 ((hDomSub 1 3).and ((hDomSub 0 3).and
    ((PureDelta0.ball_dom 0 (PureDelta0.mem_dom 0 2)).and
     (PureDelta0.ball_dom 0 (PureDelta0.ball_ran 5 ((PureDelta0.pair_mem 1 0 6).imp
       (PureDelta0.ball_ran 10 ((PureDelta0.pair_mem 2 0 11).imp
         (PureDelta0.ball 9 (hRestrP.imp ((pureDelta0_lmaStageGood.reindex shGood').imp
           (PureDelta0.ball 9 ((PureDelta0.pair_mem 4 0 6).imp
             (PureDelta0.ball 10 ((PureDelta0.pair_mem 5 0 6).imp
               (pureDelta0_fsNameMem.reindex shMem'))))))))))))))))


private theorem lma_isFunction_wfRecGraph (G : ZFSet.{u} → ZFSet.{u} → ZFSet.{u}) (x : ZFSet.{u}) :
    IsFunction (wfRecGraph G x) :=
  ⟨fun _ hp => let ⟨y, _, hy⟩ := mem_wfRecGraph.mp hp; ⟨y, wfRec G y, hy⟩,
   fun _ _ _ h1 h2 => by
     obtain ⟨_, _, hp1⟩ := mem_wfRecGraph.mp h1; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1
     obtain ⟨_, _, hp2⟩ := mem_wfRecGraph.mp h2; obtain ⟨hEq, rfl⟩ := ZFSet.pair_inj.mp hp2
     exact congrArg (wfRec G) hEq⟩

/-- `wfRecGraph (lmaIterStep M book) (insert ω₂^M ω₂^M) ∈ M` for `book` in `M`. -/
private theorem lmaIterLe_graph_mem {book : ZFSet.{u}} (hBookM : book ∈ M)
    (hBookFunc : ZFSet.IsFunc (lmaLambda M) (lmaNicePreorders M) book) :
    wfRecGraph (lmaIterStep M book) (insert (lmaLambda M) (lmaLambda M)) ∈ M := by
  have hω1M : aleph1In M ∈ M := aleph1In_mem
  have hω2M : lmaLambda M ∈ M := lmaLambda_mem
  have hω2Ord : ZFSet.IsOrdinal (lmaLambda M) := isOrdinal_lmaLambda
  have hP2M := fsDomain_mem (M := M) hω2M
  have hCntFunsM := lmaCntFuns_mem (M := M)
  let l := [aleph1In M, fsDomain M (lmaLambda M), lmaCntFuns M, book, ∅]
  have hl : ∀ x ∈ l, x ∈ M := fun x hx => by
    simp only [l, List.mem_cons, List.not_mem_nil, or_false] at hx
    rcases hx with rfl | rfl | rfl | rfl | rfl <;>
      first | exact hω1M | exact hP2M | exact hCntFunsM | exact hBookM |
        exact TransitiveModel.empty_mem M
  obtain ⟨hGM, hGDef⟩ := sep_wfRec_mem_and_def pureDelta0_lmaIterStep
    (TransitiveModel.prod_mem hP2M hP2M) l hl
  let G_raw : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} := fun x r =>
    ZFSet.sep (fun z =>
      let ρ := envCons z (envCons x (envCons r (envOfList l)))
      ∃ p q, ρ 0 = ZFSet.pair p q ∧ dom p ⊆ ρ 1 ∧ dom q ⊆ ρ 1 ∧
        (∀ β ∈ dom q, β ∈ dom p) ∧
        ∀ β ∈ dom q, ∀ leβ ∈ ran (ρ 2), ZFSet.pair β leβ ∈ ρ 2 →
          ∀ Fβ ∈ ran (ρ 6), ZFSet.pair β Fβ ∈ ρ 6 →
            ∀ p' ∈ ρ 4,
              ((∀ z ∈ p', z ∈ p ∧ ∃ γ ∈ β, ∃ ξ ∈ ρ 3, z = ZFSet.pair γ ξ) ∧
               (∀ z ∈ p, (∃ γ ∈ β, ∃ ξ ∈ ρ 3, z = ZFSet.pair γ ξ) → z ∈ p')) →
              (((∀ ξ ∈ ρ 3, ∀ q₀ ∈ ρ 4, dom q₀ ⊆ β → ZFSet.pair q₀ (ρ 7) ∈ leβ →
                  ∃ r₀ ∈ ρ 4, dom r₀ ⊆ β ∧ ZFSet.pair r₀ q₀ ∈ leβ ∧
                    ∃ S ∈ ran Fβ, ZFSet.pair (ZFSet.pair ξ ξ) S ∈ Fβ ∧
                      ∃ t ∈ S, t ∈ ρ 4 ∧ dom t ⊆ β ∧ ZFSet.pair r₀ t ∈ leβ) ∧
                (∀ ξ ∈ ρ 3, ∀ q₀ ∈ ρ 4, dom q₀ ⊆ β → ZFSet.pair q₀ (ρ 7) ∈ leβ →
                  ∃ r₀ ∈ ρ 4, dom r₀ ⊆ β ∧ ZFSet.pair r₀ q₀ ∈ leβ ∧
                    ∃ S ∈ ran Fβ, ZFSet.pair (ZFSet.pair ξ (ρ 7)) S ∈ Fβ ∧
                      ∃ t ∈ S, t ∈ ρ 4 ∧ dom t ⊆ β ∧ ZFSet.pair r₀ t ∈ leβ) ∧
                (∀ p₀ ∈ ρ 4, dom p₀ ⊆ β → ∀ ξ ∈ ρ 3, ∀ η ∈ ρ 3, ∀ ζ ∈ ρ 3,
                  (∀ q₀ ∈ ρ 4, dom q₀ ⊆ β → ZFSet.pair q₀ p₀ ∈ leβ →
                    ∃ r₀ ∈ ρ 4, dom r₀ ⊆ β ∧ ZFSet.pair r₀ q₀ ∈ leβ ∧
                      ∃ S ∈ ran Fβ, ZFSet.pair (ZFSet.pair ξ η) S ∈ Fβ ∧
                        ∃ t ∈ S, t ∈ ρ 4 ∧ dom t ⊆ β ∧ ZFSet.pair r₀ t ∈ leβ) →
                  (∀ q₀ ∈ ρ 4, dom q₀ ⊆ β → ZFSet.pair q₀ p₀ ∈ leβ →
                    ∃ r₀ ∈ ρ 4, dom r₀ ⊆ β ∧ ZFSet.pair r₀ q₀ ∈ leβ ∧
                      ∃ S ∈ ran Fβ, ZFSet.pair (ZFSet.pair η ζ) S ∈ Fβ ∧
                        ∃ t ∈ S, t ∈ ρ 4 ∧ dom t ⊆ β ∧ ZFSet.pair r₀ t ∈ leβ) →
                  (∀ q₀ ∈ ρ 4, dom q₀ ⊆ β → ZFSet.pair q₀ p₀ ∈ leβ →
                    ∃ r₀ ∈ ρ 4, dom r₀ ⊆ β ∧ ZFSet.pair r₀ q₀ ∈ leβ ∧
                      ∃ S ∈ ran Fβ, ZFSet.pair (ZFSet.pair ξ ζ) S ∈ Fβ ∧
                        ∃ t ∈ S, t ∈ ρ 4 ∧ dom t ⊆ β ∧ ZFSet.pair r₀ t ∈ leβ))) ∧
               (∀ g ∈ ρ 5, ∀ p₀ ∈ ρ 4, dom p₀ ⊆ β →
                 ¬ ((∀ γ ∈ ρ 3, ∀ q₀ ∈ ρ 4, dom q₀ ⊆ β → ZFSet.pair q₀ p₀ ∈ leβ →
                       ∃ r₀ ∈ ρ 4, dom r₀ ⊆ β ∧ ZFSet.pair r₀ q₀ ∈ leβ ∧
                         ∃ ξ ∈ ρ 3, γ ∈ ξ ∧
                           ∀ q' ∈ ρ 4, dom q' ⊆ β → ZFSet.pair q' r₀ ∈ leβ →
                             ∃ r' ∈ ρ 4, dom r' ⊆ β ∧ ZFSet.pair r' q' ∈ leβ ∧
                               ∃ S ∈ ran g, ZFSet.pair ξ S ∈ g ∧
                                 ∃ t ∈ S, t ∈ ρ 4 ∧ dom t ⊆ β ∧ ZFSet.pair r' t ∈ leβ) ∧
                    (∀ ξ ∈ ρ 3, ∀ η ∈ ρ 3, ξ ≠ η →
                       ∀ q₀ ∈ ρ 4, dom q₀ ⊆ β → ZFSet.pair q₀ p₀ ∈ leβ →
                         (∀ q' ∈ ρ 4, dom q' ⊆ β → ZFSet.pair q' q₀ ∈ leβ →
                           ∃ r' ∈ ρ 4, dom r' ⊆ β ∧ ZFSet.pair r' q' ∈ leβ ∧
                             ∃ S ∈ ran g, ZFSet.pair ξ S ∈ g ∧
                               ∃ t ∈ S, t ∈ ρ 4 ∧ dom t ⊆ β ∧ ZFSet.pair r' t ∈ leβ) →
                         (∀ q' ∈ ρ 4, dom q' ⊆ β → ZFSet.pair q' q₀ ∈ leβ →
                           ∃ r' ∈ ρ 4, dom r' ⊆ β ∧ ZFSet.pair r' q' ∈ leβ ∧
                             ∃ S ∈ ran g, ZFSet.pair η S ∈ g ∧
                               ∃ t ∈ S, t ∈ ρ 4 ∧ dom t ⊆ β ∧ ZFSet.pair r' t ∈ leβ) →
                         ∀ r₀ ∈ ρ 4, dom r₀ ⊆ β → ZFSet.pair r₀ q₀ ∈ leβ → ∀ ζ ∈ ρ 3,
                           ¬ ((∀ q' ∈ ρ 4, dom q' ⊆ β → ZFSet.pair q' r₀ ∈ leβ →
                                 ∃ r' ∈ ρ 4, dom r' ⊆ β ∧ ZFSet.pair r' q' ∈ leβ ∧
                                   ∃ S ∈ ran Fβ, ZFSet.pair (ZFSet.pair ζ ξ) S ∈ Fβ ∧
                                     ∃ t ∈ S, t ∈ ρ 4 ∧ dom t ⊆ β ∧ ZFSet.pair r' t ∈ leβ) ∧
                              (∀ q' ∈ ρ 4, dom q' ⊆ β → ZFSet.pair q' r₀ ∈ leβ →
                                 ∃ r' ∈ ρ 4, dom r' ⊆ β ∧ ZFSet.pair r' q' ∈ leβ ∧
                                   ∃ S ∈ ran Fβ, ZFSet.pair (ZFSet.pair ζ η) S ∈ Fβ ∧
                                     ∃ t ∈ S, t ∈ ρ 4 ∧ dom t ⊆ β ∧ ZFSet.pair r' t ∈ leβ)))))) →
              ∀ ξp ∈ ρ 3, ZFSet.pair β ξp ∈ p → ∀ ξq ∈ ρ 3, ZFSet.pair β ξq ∈ q →
                ∀ q₀ ∈ ρ 4, dom q₀ ⊆ β → ZFSet.pair q₀ p' ∈ leβ →
                  ∃ r₀ ∈ ρ 4, dom r₀ ⊆ β ∧ ZFSet.pair r₀ q₀ ∈ leβ ∧
                    ∃ S ∈ ran Fβ, ZFSet.pair (ZFSet.pair ξp ξq) S ∈ Fβ ∧
                      ∃ t ∈ S, t ∈ ρ 4 ∧ dom t ⊆ β ∧ ZFSet.pair r₀ t ∈ leβ)
      (ZFSet.prod (fsDomain M (lmaLambda M)) (fsDomain M (lmaLambda M)))
  have hGraphRawM : wfRecGraph G_raw (insert (lmaLambda M) (lmaLambda M)) ∈ M :=
    wfRecGraph_mem hGM hGDef (TransitiveModel.insert_mem hω2M hω2M)
  have hRecEq : ∀ α ∈ insert (lmaLambda M) (lmaLambda M),
      wfRec (lmaIterStep M book) α = wfRec G_raw α := by
    intro α hα
    refine ZFSet.mem_wf.induction
      (C := fun γ => γ ∈ insert (lmaLambda M) (lmaLambda M) →
        wfRec (lmaIterStep M book) γ = wfRec G_raw γ)
      α (fun α ih hα => ?_) hα
    have hαSub : α ⊆ lmaLambda M := by
      rcases ZFSet.mem_insert_iff.mp hα with rfl | hα2
      · exact fun _ h => h
      · exact fun β hβ => hω2Ord.isTransitive _ hα2 hβ
    have hαM : α ∈ M := by
      rcases ZFSet.mem_insert_iff.mp hα with rfl | hα2
      · exact hω2M
      · exact TransitiveModel.trans hω2M hα2
    rw [wfRec_eq, wfRec_eq]; dsimp only [lmaIterStep, G_raw]
    have hGraphEq : wfRecGraph (lmaIterStep M book) α = wfRecGraph G_raw α := by
      ext pr; simp only [mem_wfRecGraph]
      exact exists_congr fun β => and_congr_right fun hβα => by
        rw [ih β hβα (ZFSet.mem_insert_of_mem _ (hαSub hβα))]
    rw [← hGraphEq]
    ext pr; simp only [ZFSet.mem_sep, envCons_zero, envCons_succ, envOfList, l,
      List.getD_cons_zero, List.getD_cons_succ]
    refine and_congr_right fun hprProd => ?_
    obtain ⟨p, hp0, q, hq0, rfl⟩ := ZFSet.mem_prod.mp hprProd
    constructor
    · rintro ⟨p', q', hpq, hpα, hqα, hdomSub, hCond⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq
      refine ⟨p, q, rfl, (mem_fsDomain_iff_dom_subset hαM hω2M hαSub).mp hpα |>.2,
        (mem_fsDomain_iff_dom_subset hαM hω2M hαSub).mp hqα |>.2,
        fun β hβ => hdomSub hβ, fun β hβq leβ _ hβle Fβ _ hβF p' hp'P2 hRestr hGoodRaw
          ξp hξp hβξp ξq hξq hβξq => ?_⟩
      have hβα : β ∈ α := ((mem_fsDomain_iff_dom_subset hαM hω2M hαSub).mp hqα).2 hβq
      have hβ2 : β ∈ lmaLambda M := hαSub hβα
      have hβM : β ∈ M := TransitiveModel.trans hω2M hβ2
      have hβSub : β ⊆ lmaLambda M := fun γ hγ => hω2Ord.isTransitive _ hβ2 hγ
      have hleEq : leβ = apply (wfRecGraph (lmaIterStep M book) α) β :=
        (apply_eq_of_mem (lma_isFunction_wfRecGraph _ _) hβle).symm
      have hFEq : Fβ = apply book β := (apply_eq_of_mem (isFunction_of_isFunc hBookFunc) hβF).symm
      have hFN : Fβ ∈ lmaNicePreorders M := (ZFSet.pair_mem_prod.mp (hBookFunc.1 hβF)).2
      have hp'Eq : p' = restrict p β := by
        ext z; constructor
        · intro hz
          obtain ⟨hzp, γ, hγβ, ξ, _, rfl⟩ := hRestr.1 z hz
          exact mem_restrict.mpr ⟨hzp, γ, hγβ, ξ, rfl⟩
        · intro hz
          obtain ⟨hzp, γ, hγβ, ξ, rfl⟩ := mem_restrict.mp hz
          have hξ1 := (ZFSet.pair_mem_prod.mp (((mem_fsDomain hω2M).mp hp0).2.1 hzp)).2
          exact hRestr.2 _ hzp ⟨γ, hγβ, ξ, hξ1, rfl⟩
      have hGood : LMAStageGood M β
          (apply (wfRecGraph (lmaIterStep M book) α) β) (apply book β) := by
        rw [← hleEq, ← hFEq]; exact (lmaStageGood_iff_raw hβM hβSub hFN).mpr hGoodRaw
      have hMem := hCond β hβq hGood
      have hξpEq : apply p β = ξp := apply_eq_of_mem ((mem_fsDomain hω2M).mp hp0).2.2.1 hβξp
      have hξqEq : apply q β = ξq := apply_eq_of_mem ((mem_fsDomain hω2M).mp hq0).2.2.1 hβξq
      rw [hξpEq, hξqEq, ← hleEq, ← hFEq, ← hp'Eq] at hMem
      have hFFunc := ((TransitiveModel.mem_funsIn (TransitiveModel.prod_mem hω1M hω1M)
        (cntSubsetsIn_mem hP2M)).mp hFN).2
      have hFapp := pair_apply_mem (isFunction_of_isFunc hFFunc)
        ((dom_eq_of_isFunc hFFunc).symm ▸ ZFSet.pair_mem_prod.mpr ⟨hξp, hξq⟩)
      intro q₀ hq₀P2 hq₀D hq₀le
      obtain ⟨r₀, hr₀β, hr₀q₀, t, htF, htβ, hr₀t⟩ :=
        hMem q₀ ((mem_fsDomain_iff_dom_subset hβM hω2M hβSub).mpr ⟨hq₀P2, hq₀D⟩) hq₀le
      obtain ⟨hr₀P2, hr₀D⟩ := (mem_fsDomain_iff_dom_subset hβM hω2M hβSub).mp hr₀β
      obtain ⟨htP2, htD⟩ := (mem_fsDomain_iff_dom_subset hβM hω2M hβSub).mp htβ
      exact ⟨r₀, hr₀P2, hr₀D, hr₀q₀, apply Fβ (ZFSet.pair ξp ξq), mem_ran.mpr ⟨_, hFapp⟩, hFapp,
        t, htF, htP2, htD, hr₀t⟩
    · rintro ⟨p', q', hpq, hdp, hdq, hdomSub, hCond⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq
      refine ⟨p, q, rfl, (mem_fsDomain_iff_dom_subset hαM hω2M hαSub).mpr ⟨hp0, hdp⟩,
        (mem_fsDomain_iff_dom_subset hαM hω2M hαSub).mpr ⟨hq0, hdq⟩,
        fun β hβ => hdomSub β hβ, fun β hβq hGood => ?_⟩
      have hβα : β ∈ α := hdq hβq
      have hβ2 : β ∈ lmaLambda M := hαSub hβα
      have hβM : β ∈ M := TransitiveModel.trans hω2M hβ2
      have hβSub : β ⊆ lmaLambda M := fun γ hγ => hω2Ord.isTransitive _ hβ2 hγ
      have hβGraph : ZFSet.pair β (wfRec (lmaIterStep M book) β) ∈
          wfRecGraph (lmaIterStep M book) α := mem_wfRecGraph.mpr ⟨β, hβα, rfl⟩
      have hleEq : apply (wfRecGraph (lmaIterStep M book) α) β = wfRec (lmaIterStep M book) β :=
        apply_eq_of_mem (lma_isFunction_wfRecGraph _ _) hβGraph
      have hβBook := pair_apply_mem (isFunction_of_isFunc hBookFunc)
        ((dom_eq_of_isFunc hBookFunc).symm ▸ hβ2)
      have hFN : apply book β ∈ lmaNicePreorders M :=
        (ZFSet.pair_mem_prod.mp (hBookFunc.1 hβBook)).2
      have hFFunc := ((TransitiveModel.mem_funsIn (TransitiveModel.prod_mem hω1M hω1M)
        (cntSubsetsIn_mem hP2M)).mp hFN).2
      have hp'P2 : restrict p β ∈ fsDomain M (lmaLambda M) :=
        fsDomain_mono hβM hω2M hβSub (restrict_mem_fsDomain hω2M hβM hβSub hp0)
      have hRestr : (∀ z ∈ restrict p β, z ∈ p ∧ ∃ γ ∈ β, ∃ ξ ∈ aleph1In M, z = ZFSet.pair γ ξ) ∧
          (∀ z ∈ p, (∃ γ ∈ β, ∃ ξ ∈ aleph1In M, z = ZFSet.pair γ ξ) → z ∈ restrict p β) :=
        ⟨fun z hz => by
          obtain ⟨hzp, γ, hγβ, ξ, rfl⟩ := mem_restrict.mp hz
          exact ⟨hzp, γ, hγβ, ξ, (ZFSet.pair_mem_prod.mp (((mem_fsDomain hω2M).mp hp0).2.1 hzp)).2,
            rfl⟩,
         fun z hzp ⟨γ, hγβ, ξ, _, hzeq⟩ => mem_restrict.mpr ⟨hzp, γ, hγβ, ξ, hzeq⟩⟩
      have hβξp := pair_apply_mem ((mem_fsDomain hω2M).mp hp0).2.2.1 (hdomSub β hβq)
      have hβξq := pair_apply_mem ((mem_fsDomain hω2M).mp hq0).2.2.1 hβq
      have hξp1 := (ZFSet.pair_mem_prod.mp (((mem_fsDomain hω2M).mp hp0).2.1 hβξp)).2
      have hξq1 := (ZFSet.pair_mem_prod.mp (((mem_fsDomain hω2M).mp hq0).2.1 hβξq)).2
      have hGoodRaw := (lmaStageGood_iff_raw hβM hβSub hFN).mp (hleEq ▸ hGood)
      intro q₀ hq₀β hq₀le
      obtain ⟨hq₀P2, hq₀D⟩ := (mem_fsDomain_iff_dom_subset hβM hω2M hβSub).mp hq₀β
      rw [hleEq] at hq₀le ⊢
      obtain ⟨r₀, hr₀P2, hr₀D, hr₀q₀, S, _, hFS, t, htS, htP2, htD, hr₀t⟩ :=
        hCond β hβq (wfRec (lmaIterStep M book) β) (mem_ran.mpr ⟨_, hβGraph⟩) hβGraph
          (apply book β) (mem_ran.mpr ⟨_, hβBook⟩) hβBook (restrict p β) hp'P2 hRestr hGoodRaw
          (apply p β) hξp1 hβξp (apply q β) hξq1 hβξq q₀ hq₀P2 hq₀D hq₀le
      have hSEq : S = apply (apply book β) (ZFSet.pair (apply p β) (apply q β)) :=
        (apply_eq_of_mem (isFunction_of_isFunc hFFunc) hFS).symm
      exact ⟨r₀, (mem_fsDomain_iff_dom_subset hβM hω2M hβSub).mpr ⟨hr₀P2, hr₀D⟩, hr₀q₀,
        t, hSEq ▸ htS, (mem_fsDomain_iff_dom_subset hβM hω2M hβSub).mpr ⟨htP2, htD⟩, hr₀t⟩
  have hGraphEqFull : wfRecGraph (lmaIterStep M book) (insert (lmaLambda M) (lmaLambda M)) =
      wfRecGraph G_raw (insert (lmaLambda M) (lmaLambda M)) := by
    ext pr; simp only [mem_wfRecGraph]
    exact exists_congr fun α => and_congr_right fun hα => by rw [hRecEq α hα]
  rw [hGraphEqFull]; exact hGraphRawM

/-- `lmaIterLe M book α ∈ M` for every stage `α ≤ lmaLambda M`. -/
theorem lmaIterLe_mem {book α : ZFSet.{u}} (hBookM : book ∈ M)
    (hBookFunc : ZFSet.IsFunc (lmaLambda M) (lmaNicePreorders M) book)
    (hα : α ∈ insert (lmaLambda M) (lmaLambda M)) :
    lmaIterLe M book α ∈ M := by
  have hG := lmaIterLe_graph_mem (M := M) hBookM hBookFunc
  have hPr : ZFSet.pair α (lmaIterLe M book α) ∈
      wfRecGraph (lmaIterStep M book) (insert (lmaLambda M) (lmaLambda M)) :=
    mem_wfRecGraph.mpr ⟨α, hα, rfl⟩
  have hPrM : ZFSet.pair α (lmaIterLe M book α) ∈ M := TransitiveModel.trans hG hPr
  have hUpM : ({α, lmaIterLe M book α} : ZFSet.{u}) ∈ M :=
    TransitiveModel.trans hPrM (by unfold ZFSet.pair; simp)
  exact TransitiveModel.trans hUpM (by simp)

/-- Unfolding characterization of `pair p q ∈ lmaIterLe M book α`. -/
private theorem mem_lmaIterLe_iff {book α p q : ZFSet.{u}}
    (hαSub : α ⊆ lmaLambda M) (hαM : α ∈ M) :
    ZFSet.pair p q ∈ lmaIterLe M book α ↔
      p ∈ fsDomain M α ∧ q ∈ fsDomain M α ∧ dom q ⊆ dom p ∧
      ∀ β ∈ dom q,
        LMAStageGood M β (lmaIterLe M book β) (apply book β) →
        FSNameMem (fsDomain M β) (lmaIterLe M book β) (apply book β)
          (restrict p β) (apply p β) (apply q β) := by
  unfold lmaIterLe
  rw [wfRec_eq]; dsimp only [lmaIterStep]
  rw [ZFSet.mem_sep, ZFSet.pair_mem_prod]
  constructor
  · rintro ⟨_, p', q', hpq, hpα, hqα, hdomSub, hCond⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq
    refine ⟨hpα, hqα, hdomSub, fun β hβq hGood => ?_⟩
    have hβα : β ∈ α := ((mem_fsDomain_iff_dom_subset hαM lmaLambda_mem hαSub).mp hqα).2 hβq
    have hApp : apply (wfRecGraph (lmaIterStep M book) α) β = wfRec (lmaIterStep M book) β :=
      apply_eq_of_mem (lma_isFunction_wfRecGraph _ _) (mem_wfRecGraph.mpr ⟨β, hβα, rfl⟩)
    rw [← hApp]; exact hCond β hβq (hApp ▸ hGood)
  · rintro ⟨hpα, hqα, hdomSub, hCond⟩
    refine ⟨⟨fsDomain_mono hαM lmaLambda_mem hαSub hpα,
      fsDomain_mono hαM lmaLambda_mem hαSub hqα⟩,
      p, q, rfl, hpα, hqα, hdomSub, fun β hβq hGood => ?_⟩
    have hβα : β ∈ α := ((mem_fsDomain_iff_dom_subset hαM lmaLambda_mem hαSub).mp hqα).2 hβq
    have hApp : apply (wfRecGraph (lmaIterStep M book) α) β = wfRec (lmaIterStep M book) β :=
      apply_eq_of_mem (lma_isFunction_wfRecGraph _ _) (mem_wfRecGraph.mpr ⟨β, hβα, rfl⟩)
    rw [hApp]; exact hCond β hβq (hApp ▸ hGood)

/-- Preorder and restriction properties of `lmaIterLe M book α` at every stage
`α ≤ lmaLambda M`. -/
theorem lmaIterLe_preorder_and_restrict {book : ZFSet.{u}} :
    ∀ α ∈ insert (lmaLambda M) (lmaLambda M),
      (∀ p ∈ fsDomain M α, ZFSet.pair p p ∈ lmaIterLe M book α) ∧
      (∀ p q r, ZFSet.pair p q ∈ lmaIterLe M book α → ZFSet.pair q r ∈ lmaIterLe M book α →
        ZFSet.pair p r ∈ lmaIterLe M book α) ∧
      (∀ β ∈ α, ∀ p q, ZFSet.pair p q ∈ lmaIterLe M book α →
        ZFSet.pair (restrict p β) (restrict q β) ∈ lmaIterLe M book β) := by
  have hω2M : lmaLambda M ∈ M := lmaLambda_mem
  have hω2Ord : ZFSet.IsOrdinal (lmaLambda M) := isOrdinal_lmaLambda
  intro α hα
  refine ZFSet.mem_wf.induction
    (C := fun γ => γ ∈ insert (lmaLambda M) (lmaLambda M) →
      (∀ p ∈ fsDomain M γ, ZFSet.pair p p ∈ lmaIterLe M book γ) ∧
      (∀ p q r, ZFSet.pair p q ∈ lmaIterLe M book γ → ZFSet.pair q r ∈ lmaIterLe M book γ →
        ZFSet.pair p r ∈ lmaIterLe M book γ) ∧
      (∀ β ∈ γ, ∀ p q, ZFSet.pair p q ∈ lmaIterLe M book γ →
        ZFSet.pair (restrict p β) (restrict q β) ∈ lmaIterLe M book β)) α (fun α ih hα => ?_) hα
  have hαSub : α ⊆ lmaLambda M := by
    rcases ZFSet.mem_insert_iff.mp hα with rfl | hα2
    · exact fun _ h => h
    · exact fun β hβ => hω2Ord.isTransitive _ hα2 hβ
  have hαM : α ∈ M := by
    rcases ZFSet.mem_insert_iff.mp hα with rfl | hα2
    · exact hω2M
    · exact TransitiveModel.trans hω2M hα2
  have hαOrd : ZFSet.IsOrdinal α := by
    rcases ZFSet.mem_insert_iff.mp hα with rfl | hα2
    · exact hω2Ord
    · exact hω2Ord.mem hα2
  have hRestr : ∀ β ∈ α, ∀ p q, ZFSet.pair p q ∈ lmaIterLe M book α →
      ZFSet.pair (restrict p β) (restrict q β) ∈ lmaIterLe M book β := by
    intro β hβα p q hpq
    obtain ⟨hpα, hqα, hdomSub, hCond⟩ := (mem_lmaIterLe_iff hαSub hαM).mp hpq
    have hβ2 : β ∈ lmaLambda M := hαSub hβα
    have hβM : β ∈ M := TransitiveModel.trans hω2M hβ2
    have hβSub : β ⊆ lmaLambda M := fun γ hγ => hω2Ord.isTransitive _ hβ2 hγ
    have hβSubα : β ⊆ α := fun γ hγ => hαOrd.isTransitive _ hβα hγ
    rw [mem_lmaIterLe_iff hβSub hβM]
    refine ⟨restrict_mem_fsDomain hαM hβM hβSubα hpα, restrict_mem_fsDomain hαM hβM hβSubα hqα,
      fun γ hγ => ?_, fun γ hγ hGood => ?_⟩
    · rw [dom_restrict] at hγ ⊢
      exact ZFSet.mem_inter.mpr ⟨hdomSub (ZFSet.mem_inter.mp hγ).1, (ZFSet.mem_inter.mp hγ).2⟩
    · rw [dom_restrict] at hγ
      obtain ⟨hγq, hγβ⟩ := ZFSet.mem_inter.mp hγ
      have hγSubβ : γ ⊆ β := fun δ hδ => (hω2Ord.mem hβ2).isTransitive _ hγβ hδ
      rw [restrict_restrict_of_subset hγSubβ,
        apply_restrict ((mem_fsDomain hαM).mp hpα).2.2.1 (hdomSub hγq) hγβ,
        apply_restrict ((mem_fsDomain hαM).mp hqα).2.2.1 hγq hγβ]
      exact hCond γ hγq hGood
  have hRefl : ∀ p ∈ fsDomain M α, ZFSet.pair p p ∈ lmaIterLe M book α := by
    intro p hpα
    rw [mem_lmaIterLe_iff hαSub hαM]
    refine ⟨hpα, hpα, fun _ h => h, fun β hβp hGood => ?_⟩
    have hβα : β ∈ α := ((mem_fsDomain_iff_dom_subset hαM hω2M hαSub).mp hpα).2 hβp
    have hβ2 : β ∈ lmaLambda M := hαSub hβα
    have hβM : β ∈ M := TransitiveModel.trans hω2M hβ2
    have hβSub : β ⊆ lmaLambda M := fun γ hγ => hω2Ord.isTransitive _ hβ2 hγ
    have hβSubα : β ⊆ α := fun γ hγ => hαOrd.isTransitive _ hβα hγ
    have hpβ : restrict p β ∈ fsDomain M β := restrict_mem_fsDomain hαM hβM hβSubα hpα
    have hξ1 : apply p β ∈ aleph1In M := (ZFSet.pair_mem_prod.mp
      (((mem_fsDomain hαM).mp hpα).2.1
        (pair_apply_mem ((mem_fsDomain hαM).mp hpα).2.2.1 hβp))).2
    have h0le : ZFSet.pair (restrict p β) ∅ ∈ lmaIterLe M book β := by
      rw [mem_lmaIterLe_iff hβSub hβM]
      refine ⟨hpβ, empty_mem_fsDomain hβM, fun _ h => ?_, fun _ h => ?_⟩
      · obtain ⟨_, h0⟩ := mem_dom.mp h; exact (ZFSet.notMem_empty _ h0).elim
      · obtain ⟨_, h0⟩ := mem_dom.mp h; exact (ZFSet.notMem_empty _ h0).elim
    exact fsNameMem_of_le (ih β hβα (ZFSet.mem_insert_of_mem _ hβ2)).2.1 h0le
      (hGood.1.1 (apply p β) hξ1)
  have hTrans : ∀ p q r, ZFSet.pair p q ∈ lmaIterLe M book α →
      ZFSet.pair q r ∈ lmaIterLe M book α → ZFSet.pair p r ∈ lmaIterLe M book α := by
    intro p q r hpq hqr
    obtain ⟨hpα, hqα, hdpq, hCpq⟩ := (mem_lmaIterLe_iff hαSub hαM).mp hpq
    obtain ⟨_, hrα, hdqr, hCqr⟩ := (mem_lmaIterLe_iff hαSub hαM).mp hqr
    rw [mem_lmaIterLe_iff hαSub hαM]
    refine ⟨hpα, hrα, fun γ hγ => hdpq (hdqr hγ), fun β hβr hGood => ?_⟩
    have hβq : β ∈ dom q := hdqr hβr
    have hβp : β ∈ dom p := hdpq hβq
    have hβα : β ∈ α := ((mem_fsDomain_iff_dom_subset hαM hω2M hαSub).mp hrα).2 hβr
    have hβ2 : β ∈ lmaLambda M := hαSub hβα
    have hβM : β ∈ M := TransitiveModel.trans hω2M hβ2
    have hβSubα : β ⊆ α := fun γ hγ => hαOrd.isTransitive _ hβα hγ
    have hpβ : restrict p β ∈ fsDomain M β := restrict_mem_fsDomain hαM hβM hβSubα hpα
    have hξp := (ZFSet.pair_mem_prod.mp (((mem_fsDomain hαM).mp hpα).2.1
      (pair_apply_mem ((mem_fsDomain hαM).mp hpα).2.2.1 hβp))).2
    have hξq := (ZFSet.pair_mem_prod.mp (((mem_fsDomain hαM).mp hqα).2.1
      (pair_apply_mem ((mem_fsDomain hαM).mp hqα).2.2.1 hβq))).2
    have hξr := (ZFSet.pair_mem_prod.mp (((mem_fsDomain hαM).mp hrα).2.1
      (pair_apply_mem ((mem_fsDomain hαM).mp hrα).2.2.1 hβr))).2
    have h1 := hCpq β hβq hGood
    have h2 := fsNameMem_of_le (ih β hβα (ZFSet.mem_insert_of_mem _ hβ2)).2.1
      (hRestr β hβα p q hpq) (hCqr β hβr hGood)
    exact hGood.1.2.2 (restrict p β) hpβ (apply p β) hξp (apply q β) hξq (apply r β) hξr h1 h2
  exact ⟨hRefl, hTrans, hRestr⟩

/-- Stage `α ≤ ω₂^M` of the finite-support iteration as a `ForcingPoset M`. -/
def lmaIterPoset (M : Set ZFSet.{u}) [TransitiveModel M] (book : ZFSet.{u}) (hBookM : book ∈ M)
    (hBookFunc : ZFSet.IsFunc (lmaLambda M) (lmaNicePreorders M) book)
    (α : ZFSet.{u}) (hα : α ∈ insert (lmaLambda M) (lmaLambda M)) : ForcingPoset M where
  P := fsDomain M α
  le := lmaIterLe M book α
  one := ∅
  P_mem := fsDomain_mem (by
    rcases ZFSet.mem_insert_iff.mp hα with rfl | h
    · exact lmaLambda_mem
    · exact TransitiveModel.trans lmaLambda_mem h)
  le_mem := lmaIterLe_mem hBookM hBookFunc hα
  one_mem := TransitiveModel.empty_mem M
  one_mem_P := empty_mem_fsDomain (by
    rcases ZFSet.mem_insert_iff.mp hα with rfl | h
    · exact lmaLambda_mem
    · exact TransitiveModel.trans lmaLambda_mem h)
  le_subset := fun pr hpr => by
    have hαM : α ∈ M := by
      rcases ZFSet.mem_insert_iff.mp hα with rfl | h
      · exact lmaLambda_mem
      · exact TransitiveModel.trans lmaLambda_mem h
    have hαSub : α ⊆ lmaLambda M := by
      rcases ZFSet.mem_insert_iff.mp hα with rfl | h
      · exact fun _ h => h
      · exact fun β hβ => isOrdinal_lmaLambda.isTransitive _ h hβ
    unfold lmaIterLe at hpr; rw [wfRec_eq] at hpr
    obtain ⟨_, p, q, rfl, hp, hq, _⟩ := ZFSet.mem_sep.mp hpr
    exact ZFSet.pair_mem_prod.mpr ⟨hp, hq⟩
  le_refl := (lmaIterLe_preorder_and_restrict (M := M) (book := book) α hα).1
  le_trans := fun p q r => (lmaIterLe_preorder_and_restrict (M := M) (book := book) α hα).2.1 p q r
  le_one := fun p hp => by
    have hαM : α ∈ M := by
      rcases ZFSet.mem_insert_iff.mp hα with rfl | h
      · exact lmaLambda_mem
      · exact TransitiveModel.trans lmaLambda_mem h
    have hαSub : α ⊆ lmaLambda M := by
      rcases ZFSet.mem_insert_iff.mp hα with rfl | h
      · exact fun _ h => h
      · exact fun β hβ => isOrdinal_lmaLambda.isTransitive _ h hβ
    rw [mem_lmaIterLe_iff hαSub hαM]
    refine ⟨hp, empty_mem_fsDomain hαM, fun _ h => ?_, fun _ h => ?_⟩
    · obtain ⟨_, h0⟩ := mem_dom.mp h; exact (ZFSet.notMem_empty _ h0).elim
    · obtain ⟨_, h0⟩ := mem_dom.mp h; exact (ZFSet.notMem_empty _ h0).elim

private theorem lmaIter_le_restrict {book α β p q : ZFSet.{u}}
    (hα : α ∈ insert (lmaLambda M) (lmaLambda M)) (hβ : β ∈ insert (lmaLambda M) (lmaLambda M))
    (hβSubα : β ⊆ α) (hpq : ZFSet.pair p q ∈ lmaIterLe M book α) :
    ZFSet.pair (restrict p β) (restrict q β) ∈ lmaIterLe M book β := by
  have hω2Ord := isOrdinal_lmaLambda (M := M)
  have hαOrd : ZFSet.IsOrdinal α := by
    rcases ZFSet.mem_insert_iff.mp hα with rfl | h
    · exact hω2Ord
    · exact hω2Ord.mem h
  have hβOrd : ZFSet.IsOrdinal β := by
    rcases ZFSet.mem_insert_iff.mp hβ with rfl | h
    · exact hω2Ord
    · exact hω2Ord.mem h
  have hαM : α ∈ M := by
    rcases ZFSet.mem_insert_iff.mp hα with rfl | h
    · exact lmaLambda_mem
    · exact TransitiveModel.trans lmaLambda_mem h
  have hαSub : α ⊆ lmaLambda M := by
    rcases ZFSet.mem_insert_iff.mp hα with rfl | h
    · exact fun _ h => h
    · exact fun γ hγ => hω2Ord.isTransitive _ h hγ
  rcases ZFSet.IsOrdinal.mem_trichotomous hβOrd hαOrd with hlt | rfl | hgt
  · exact (lmaIterLe_preorder_and_restrict (M := M) (book := book) α hα).2.2 β hlt p q hpq
  · obtain ⟨hp, hq, _⟩ := (mem_lmaIterLe_iff hαSub hαM).mp hpq
    rw [restrict_eq_self_of_mem_fsDomain hαM hp, restrict_eq_self_of_mem_fsDomain hαM hq]
    exact hpq
  · exact (ZFSet.mem_irrefl α (hβSubα hgt)).elim

private theorem lmaIter_le_iff_of_mem {book α β p q : ZFSet.{u}}
    (hα : α ∈ insert (lmaLambda M) (lmaLambda M)) (hβ : β ∈ insert (lmaLambda M) (lmaLambda M))
    (hβSubα : β ⊆ α) (hp : p ∈ fsDomain M β) (hq : q ∈ fsDomain M β) :
    ZFSet.pair p q ∈ lmaIterLe M book α ↔ ZFSet.pair p q ∈ lmaIterLe M book β := by
  have hαM : α ∈ M := by
    rcases ZFSet.mem_insert_iff.mp hα with rfl | h
    · exact lmaLambda_mem
    · exact TransitiveModel.trans lmaLambda_mem h
  have hβM : β ∈ M := by
    rcases ZFSet.mem_insert_iff.mp hβ with rfl | h
    · exact lmaLambda_mem
    · exact TransitiveModel.trans lmaLambda_mem h
  have hαSub : α ⊆ lmaLambda M := by
    rcases ZFSet.mem_insert_iff.mp hα with rfl | h
    · exact fun _ h => h
    · exact fun γ hγ => isOrdinal_lmaLambda.isTransitive _ h hγ
  have hβSub : β ⊆ lmaLambda M := fun γ hγ => hαSub (hβSubα hγ)
  rw [mem_lmaIterLe_iff hαSub hαM, mem_lmaIterLe_iff hβSub hβM]
  exact ⟨fun ⟨_, _, h1, h2⟩ => ⟨hp, hq, h1, h2⟩,
    fun ⟨_, _, h1, h2⟩ =>
      ⟨fsDomain_mono hβM hαM hβSubα hp, fsDomain_mono hβM hαM hβSubα hq, h1, h2⟩⟩

/-- Amalgamation / complete-embedding lemma: if `p ∈ P_α`, `q ∈ P_β` (`β ⊆ α`), and
`q ≤_β restrict p β`, then `r := q ∪ (p \ restrict p β) ∈ P_α` satisfies `restrict r β = q`,
`r ≤_α q`, and `r ≤_α p`. -/
private theorem lmaIter_compat_of_le_restrict {book α β p q : ZFSet.{u}}
    (hα : α ∈ insert (lmaLambda M) (lmaLambda M)) (hβ : β ∈ insert (lmaLambda M) (lmaLambda M))
    (hβSubα : β ⊆ α) (hp : p ∈ fsDomain M α) (hq : q ∈ fsDomain M β)
    (hqle : ZFSet.pair q (restrict p β) ∈ lmaIterLe M book β) :
    let r := q ∪ (p \ restrict p β)
    r ∈ fsDomain M α ∧ restrict r β = q ∧
      ZFSet.pair r q ∈ lmaIterLe M book α ∧ ZFSet.pair r p ∈ lmaIterLe M book α := by
  have hω2M : lmaLambda M ∈ M := lmaLambda_mem
  have hω2Ord : ZFSet.IsOrdinal (lmaLambda M) := isOrdinal_lmaLambda
  have hαM : α ∈ M := by
    rcases ZFSet.mem_insert_iff.mp hα with rfl | h
    · exact hω2M
    · exact TransitiveModel.trans hω2M h
  have hβM : β ∈ M := by
    rcases ZFSet.mem_insert_iff.mp hβ with rfl | h
    · exact hω2M
    · exact TransitiveModel.trans hω2M h
  have hαSub : α ⊆ lmaLambda M := by
    rcases ZFSet.mem_insert_iff.mp hα with rfl | h
    · exact fun _ h => h
    · exact fun γ hγ => hω2Ord.isTransitive _ h hγ
  have hβSub : β ⊆ lmaLambda M := fun γ hγ => hαSub (hβSubα hγ)
  have hβOrd : ZFSet.IsOrdinal β := by
    rcases ZFSet.mem_insert_iff.mp hβ with rfl | h
    · exact hω2Ord
    · exact hω2Ord.mem h
  obtain ⟨hpM, hpSub, hpFn, hpFin⟩ := (mem_fsDomain hαM).mp hp
  obtain ⟨hqM, hqSub, hqFn, hqFin⟩ := (mem_fsDomain hβM).mp hq
  let r := q ∪ (p \ restrict p β)
  have hrM : r ∈ M :=
    TransitiveModel.union_mem hqM (TransitiveModel.sdiff_mem hpM (restrict_mem hpM hβM))
  have hrSub : r ⊆ ZFSet.prod α (aleph1In M) := fun z hz => by
    rcases ZFSet.mem_union.mp hz with hzq | hzs
    · obtain ⟨γ, hγ, ξ, hξ, rfl⟩ := ZFSet.mem_prod.mp (hqSub hzq)
      exact ZFSet.pair_mem_prod.mpr ⟨hβSubα hγ, hξ⟩
    · exact hpSub (ZFSet.mem_sdiff.mp hzs).1
  have hrFn : IsFunction r := by
    refine ⟨fun z hz => by
      obtain ⟨γ, _, ξ, _, rfl⟩ := ZFSet.mem_prod.mp (hrSub hz); exact ⟨γ, ξ, rfl⟩,
      fun γ ξ₁ ξ₂ h1 h2 => ?_⟩
    rcases ZFSet.mem_union.mp h1 with h1q | h1s <;> rcases ZFSet.mem_union.mp h2 with h2q | h2s
    · exact hqFn.2 γ ξ₁ ξ₂ h1q h2q
    · have hγβ := (ZFSet.pair_mem_prod.mp (hqSub h1q)).1
      exact ((ZFSet.mem_sdiff.mp h2s).2
        (mem_restrict.mpr ⟨(ZFSet.mem_sdiff.mp h2s).1, γ, hγβ, ξ₂, rfl⟩)).elim
    · have hγβ := (ZFSet.pair_mem_prod.mp (hqSub h2q)).1
      exact ((ZFSet.mem_sdiff.mp h1s).2
        (mem_restrict.mpr ⟨(ZFSet.mem_sdiff.mp h1s).1, γ, hγβ, ξ₁, rfl⟩)).elim
    · exact hpFn.2 γ ξ₁ ξ₂ (ZFSet.mem_sdiff.mp h1s).1 (ZFSet.mem_sdiff.mp h2s).1
  have hrDomSub : dom r ⊆ dom q ∪ dom p := fun γ hγ => by
    obtain ⟨ξ, hγξ⟩ := mem_dom.mp hγ
    rcases ZFSet.mem_union.mp hγξ with h | h
    · exact ZFSet.mem_union.mpr (Or.inl (mem_dom.mpr ⟨ξ, h⟩))
    · exact ZFSet.mem_union.mpr (Or.inr (mem_dom.mpr ⟨ξ, (ZFSet.mem_sdiff.mp h).1⟩))
  have hrDom : r ∈ fsDomain M α :=
    (mem_fsDomain hαM).mpr ⟨hrM, hrSub, hrFn,
      isFiniteIn_of_subset (dom_mem hrM) (TransitiveModel.union_mem (dom_mem hqM) (dom_mem hpM))
        hrDomSub (isFiniteIn_union (dom_mem hqM) (dom_mem hpM) hqFin hpFin)⟩
  have hRestrR : restrict r β = q := by
    ext z; constructor
    · intro hz
      obtain ⟨hzr, γ, hγβ, ξ, rfl⟩ := mem_restrict.mp hz
      rcases ZFSet.mem_union.mp hzr with hzq | hzs
      · exact hzq
      · exact ((ZFSet.mem_sdiff.mp hzs).2
          (mem_restrict.mpr ⟨(ZFSet.mem_sdiff.mp hzs).1, γ, hγβ, ξ, rfl⟩)).elim
    · intro hzq
      obtain ⟨γ, hγβ, ξ, _, rfl⟩ := ZFSet.mem_prod.mp (hqSub hzq)
      exact mem_restrict.mpr ⟨ZFSet.mem_union.mpr (Or.inl hzq), γ, hγβ, ξ, rfl⟩
  have hrq : ZFSet.pair r q ∈ lmaIterLe M book α := by
    rw [mem_lmaIterLe_iff hαSub hαM]
    refine ⟨hrDom, fsDomain_mono hβM hαM hβSubα hq, fun γ hγ => ?_, fun γ hγ hGood => ?_⟩
    · obtain ⟨ξ, hγξ⟩ := mem_dom.mp hγ
      exact mem_dom.mpr ⟨ξ, ZFSet.mem_union.mpr (Or.inl hγξ)⟩
    · have hγβ : γ ∈ β := ((mem_fsDomain_iff_dom_subset hβM hω2M hβSub).mp hq).2 hγ
      have hγSubβ : γ ⊆ β := fun δ hδ => hβOrd.isTransitive _ hγβ hδ
      have hrEq : restrict r γ = restrict q γ := by
        rw [← restrict_restrict_of_subset hγSubβ, hRestrR]
      have hAppEq : apply r γ = apply q γ := by
        rw [← apply_restrict hrFn (by
          obtain ⟨ξ, hγξ⟩ := mem_dom.mp hγ
          exact mem_dom.mpr ⟨ξ, ZFSet.mem_union.mpr (Or.inl hγξ)⟩) hγβ, hRestrR]
      rw [hrEq, hAppEq]
      have hqq := (lmaIterLe_preorder_and_restrict (M := M) (book := book) β hβ).1 q hq
      exact ((mem_lmaIterLe_iff hβSub hβM).mp hqq).2.2.2 γ hγ hGood
  have hrp : ZFSet.pair r p ∈ lmaIterLe M book α := by
    rw [mem_lmaIterLe_iff hαSub hαM]
    have hdomq : dom (restrict p β) ⊆ dom q := ((mem_lmaIterLe_iff hβSub hβM).mp hqle).2.2.1
    refine ⟨hrDom, hp, fun γ hγ => ?_, fun γ hγ hGood => ?_⟩
    · by_cases hγβ : γ ∈ β
      · have hγq : γ ∈ dom q := hdomq (dom_restrict ▸ ZFSet.mem_inter.mpr ⟨hγ, hγβ⟩)
        obtain ⟨ξ, hγξ⟩ := mem_dom.mp hγq
        exact mem_dom.mpr ⟨ξ, ZFSet.mem_union.mpr (Or.inl hγξ)⟩
      · obtain ⟨ξ, hγξ⟩ := mem_dom.mp hγ
        refine mem_dom.mpr
          ⟨ξ, ZFSet.mem_union.mpr (Or.inr (ZFSet.mem_sdiff.mpr ⟨hγξ, fun h => ?_⟩))⟩
        obtain ⟨_, γ', hγ'β, ξ', hEq⟩ := mem_restrict.mp h
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq; exact hγβ hγ'β
    · by_cases hγβ : γ ∈ β
      · have hγSubβ : γ ⊆ β := fun δ hδ => hβOrd.isTransitive _ hγβ hδ
        have hγrp : γ ∈ dom (restrict p β) := dom_restrict ▸ ZFSet.mem_inter.mpr ⟨hγ, hγβ⟩
        have hγq : γ ∈ dom q := hdomq hγrp
        have hrEq : restrict r γ = restrict q γ := by
          rw [← restrict_restrict_of_subset hγSubβ, hRestrR]
        have hAppR : apply r γ = apply q γ := by
          rw [← apply_restrict hrFn (by
            obtain ⟨ξ, hγξ⟩ := mem_dom.mp hγq
            exact mem_dom.mpr ⟨ξ, ZFSet.mem_union.mpr (Or.inl hγξ)⟩) hγβ, hRestrR]
        have hAppP : apply p γ = apply (restrict p β) γ :=
          (apply_restrict hpFn hγ hγβ).symm
        rw [hrEq, hAppR, hAppP]
        exact ((mem_lmaIterLe_iff hβSub hβM).mp hqle).2.2.2 γ hγrp hGood
      · have hγα : γ ∈ α := ((mem_fsDomain_iff_dom_subset hαM hω2M hαSub).mp hp).2 hγ
        have hγ2 : γ ∈ lmaLambda M := hαSub hγα
        have hγOrd : ZFSet.IsOrdinal γ := hω2Ord.mem hγ2
        have hβSubγ : β ⊆ γ := by
          rcases ZFSet.IsOrdinal.mem_trichotomous hβOrd hγOrd with hlt | rfl | hgt
          · exact fun δ hδ => hγOrd.isTransitive _ hlt hδ
          · exact fun _ h => h
          · exact (hγβ hgt).elim
        have hγM : γ ∈ M := TransitiveModel.trans hω2M hγ2
        have hγSub : γ ⊆ lmaLambda M := fun δ hδ => hω2Ord.isTransitive _ hγ2 hδ
        have hγSubα : γ ⊆ α := fun δ hδ =>
          (by
            rcases ZFSet.mem_insert_iff.mp hα with rfl | h
            · exact hω2Ord
            · exact hω2Ord.mem h : ZFSet.IsOrdinal α).isTransitive _ hγα hδ
        have hAppEq : apply r γ = apply p γ := by
          have hγξ := pair_apply_mem hpFn hγ
          have hMemR : ZFSet.pair γ (apply p γ) ∈ r :=
            ZFSet.mem_union.mpr (Or.inr (ZFSet.mem_sdiff.mpr ⟨hγξ, fun h => by
              obtain ⟨_, γ', hγ'β, _, hEq⟩ := mem_restrict.mp h
              obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp hEq; exact hγβ hγ'β⟩))
          exact apply_eq_of_mem hrFn hMemR
        rw [hAppEq]
        have hξ1 := (ZFSet.pair_mem_prod.mp (hpSub (pair_apply_mem hpFn hγ))).2
        have hrγ : restrict r γ ∈ fsDomain M γ := restrict_mem_fsDomain hαM hγM hγSubα hrDom
        have h0le : ZFSet.pair (restrict r γ) ∅ ∈ lmaIterLe M book γ := by
          rw [mem_lmaIterLe_iff hγSub hγM]
          refine ⟨hrγ, empty_mem_fsDomain hγM, fun _ h => ?_, fun _ h => ?_⟩
          · obtain ⟨_, h0⟩ := mem_dom.mp h; exact (ZFSet.notMem_empty _ h0).elim
          · obtain ⟨_, h0⟩ := mem_dom.mp h; exact (ZFSet.notMem_empty _ h0).elim
        exact fsNameMem_of_le
          (lmaIterLe_preorder_and_restrict (M := M) (book := book) γ
            (ZFSet.mem_insert_of_mem _ hγ2)).2.1 h0le (hGood.1.1 (apply p γ) hξ1)
  exact ⟨hrDom, hRestrR, hrq, hrp⟩

/-- Restricting an `M`-generic filter `G` on `P_α` to `P_β` (`β ⊆ α`) yields an `M`-generic filter
`G ∩ P_β` on `P_β`. -/
private theorem lmaIter_generic_restrict {book α β : ZFSet.{u}} (hBookM : book ∈ M)
    (hBookFunc : ZFSet.IsFunc (lmaLambda M) (lmaNicePreorders M) book)
    (hα : α ∈ insert (lmaLambda M) (lmaLambda M)) (hβ : β ∈ insert (lmaLambda M) (lmaLambda M))
    (hβSubα : β ⊆ α) {G : Set ZFSet.{u}}
    (hG : IsGeneric (lmaIterPoset M book hBookM hBookFunc α hα) G) :
    IsGeneric (lmaIterPoset M book hBookM hBookFunc β hβ)
      { p | p ∈ G ∧ p ∈ fsDomain M β } := by
  have hβM : β ∈ M := by
    rcases ZFSet.mem_insert_iff.mp hβ with rfl | h
    · exact lmaLambda_mem
    · exact TransitiveModel.trans lmaLambda_mem h
  have hαM : α ∈ M := by
    rcases ZFSet.mem_insert_iff.mp hα with rfl | h
    · exact lmaLambda_mem
    · exact TransitiveModel.trans lmaLambda_mem h
  let Pα := lmaIterPoset M book hBookM hBookFunc α hα
  let Pβ := lmaIterPoset M book hBookM hBookFunc β hβ
  refine ⟨⟨fun p hp => hp.2, ⟨hG.toIsFilter.one_mem, Pβ.one_mem_P⟩, ?_, ?_⟩, ?_⟩
  · intro p q hp hqP hle
    refine ⟨hG.toIsFilter.upward hp.1 (fsDomain_mono hβM hαM hβSubα hqP)
      ((lmaIter_le_iff_of_mem hα hβ hβSubα hp.2 hqP).mpr hle), hqP⟩
  · intro p q hp hq
    obtain ⟨r, hrG, hrp, hrq⟩ := hG.toIsFilter.directed hp.1 hq.1
    have hrα : r ∈ fsDomain M α := hG.toIsFilter.subset hrG
    have hαSub : α ⊆ lmaLambda M := by
      rcases ZFSet.mem_insert_iff.mp hα with rfl | h
      · exact fun _ h => h
      · exact fun γ hγ => isOrdinal_lmaLambda.isTransitive _ h hγ
    have hrβ : restrict r β ∈ fsDomain M β := restrict_mem_fsDomain hαM hβM hβSubα hrα
    have hrrβ : Pα.Le r (restrict r β) := by
      rw [ForcingPoset.Le]; change ZFSet.pair r (restrict r β) ∈ lmaIterLe M book α
      rw [mem_lmaIterLe_iff hαSub hαM]
      refine ⟨hrα, fsDomain_mono hβM hαM hβSubα hrβ,
        fun γ hγ => (ZFSet.mem_inter.mp (dom_restrict ▸ hγ)).1, fun γ hγ hGood => ?_⟩
      obtain ⟨hγr, hγβ⟩ := ZFSet.mem_inter.mp (dom_restrict ▸ hγ)
      rw [apply_restrict ((mem_fsDomain hαM).mp hrα).2.2.1 hγr hγβ]
      exact ((mem_lmaIterLe_iff hαSub hαM).mp (Pα.le_refl r hrα)).2.2.2 γ hγr hGood
    refine ⟨restrict r β,
      ⟨hG.toIsFilter.upward hrG (fsDomain_mono hβM hαM hβSubα hrβ) hrrβ, hrβ⟩, ?_, ?_⟩
    · have h1 := lmaIter_le_restrict hα hβ hβSubα hrp
      rwa [restrict_eq_self_of_mem_fsDomain hβM hp.2] at h1
    · have h2 := lmaIter_le_restrict hα hβ hβSubα hrq
      rwa [restrict_eq_self_of_mem_fsDomain hβM hq.2] at h2
  · intro D hDM hDDense
    -- Lift `D ⊆ P_β` to `D' := { p ∈ P_α | restrict p β ∈ D } ∈ M`, dense in `P_α`.
    let D' := ZFSet.sep (fun p => restrict p β ∈ D) (fsDomain M α)
    have hD'M : D' ∈ M := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          -- `0=p, 1=D, 2=β, 3=ω₁`
          ∃ q ∈ ρ 1,
            (∀ z ∈ q, z ∈ ρ 0 ∧ ∃ γ ∈ ρ 2, ∃ ξ ∈ ρ 3, z = ZFSet.pair γ ξ) ∧
            (∀ z ∈ ρ 0, (∃ γ ∈ ρ 2, ∃ ξ ∈ ρ 3, z = ZFSet.pair γ ξ) → z ∈ q)) :=
        PureDelta0.bex 1 ((PureDelta0.ball 0 ((PureDelta0.mem 0 2).and
          (PureDelta0.bex 4 (PureDelta0.bex 6 (PureDelta0.isPair 1 0 2))))).and
          (PureDelta0.ball 1 ((PureDelta0.bex 4 (PureDelta0.bex 6 (PureDelta0.isPair 1 0 2))).imp
            (PureDelta0.mem 0 1))))
      have hD1 := hRaw.toDefinable1 (M := M) [D, β, aleph1In M] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl
        · exact hDM
        · exact hβM
        · exact aleph1In_mem)
      have hEq : D' = ZFSet.sep (fun p => ∃ q ∈ D,
          (∀ z ∈ q, z ∈ p ∧ ∃ γ ∈ β, ∃ ξ ∈ aleph1In M, z = ZFSet.pair γ ξ) ∧
          (∀ z ∈ p, (∃ γ ∈ β, ∃ ξ ∈ aleph1In M, z = ZFSet.pair γ ξ) → z ∈ q)) (fsDomain M α) := by
        ext p; simp only [D', ZFSet.mem_sep]
        refine and_congr_right fun hpα => ⟨fun h => ⟨restrict p β, h,
          fun z hz => by
            obtain ⟨hzp, γ, hγβ, ξ, rfl⟩ := mem_restrict.mp hz
            exact ⟨hzp, γ, hγβ, ξ,
              (ZFSet.pair_mem_prod.mp (((mem_fsDomain hαM).mp hpα).2.1 hzp)).2, rfl⟩,
          fun z hzp ⟨γ, hγβ, ξ, _, hzeq⟩ => mem_restrict.mpr ⟨hzp, γ, hγβ, ξ, hzeq⟩⟩,
          fun ⟨q, hqD, h1, h2⟩ => ?_⟩
        have hqEq : q = restrict p β := by
          ext z; constructor
          · intro hz; obtain ⟨hzp, γ, hγβ, ξ, _, rfl⟩ := h1 z hz
            exact mem_restrict.mpr ⟨hzp, γ, hγβ, ξ, rfl⟩
          · intro hz; obtain ⟨hzp, γ, hγβ, ξ, rfl⟩ := mem_restrict.mp hz
            exact h2 _ hzp ⟨γ, hγβ, ξ,
              (ZFSet.pair_mem_prod.mp (((mem_fsDomain hαM).mp hpα).2.1 hzp)).2, rfl⟩
        exact hqEq ▸ hqD
      rw [hEq]
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList,
          List.getD_cons_zero, List.getD_cons_succ]) (fsDomain_mem hαM)
    have hD'Dense : Pα.IsDense D' := by
      intro p hp
      obtain ⟨q, hqD, hqle⟩ := hDDense (restrict p β) (restrict_mem_fsDomain hαM hβM hβSubα hp)
      have hqβ : q ∈ fsDomain M β := hqle.mem_left
      obtain ⟨hrα, hRestrR, _, hrp⟩ := lmaIter_compat_of_le_restrict hα hβ hβSubα hp hqβ hqle
      exact ⟨q ∪ (p \ restrict p β), ZFSet.mem_sep.mpr ⟨hrα, by rw [hRestrR]; exact hqD⟩, hrp⟩
    obtain ⟨p, hpG, hpD'⟩ := hG.meets_dense D' hD'M hD'Dense
    obtain ⟨hpα, hRestrD⟩ := ZFSet.mem_sep.mp hpD'
    have hrβ : restrict p β ∈ fsDomain M β := restrict_mem_fsDomain hαM hβM hβSubα hpα
    have hαSub : α ⊆ lmaLambda M := by
      rcases ZFSet.mem_insert_iff.mp hα with rfl | h
      · exact fun _ h => h
      · exact fun γ hγ => isOrdinal_lmaLambda.isTransitive _ h hγ
    have hprβ : Pα.Le p (restrict p β) := by
      rw [ForcingPoset.Le]; change ZFSet.pair p (restrict p β) ∈ lmaIterLe M book α
      rw [mem_lmaIterLe_iff hαSub hαM]
      refine ⟨hpα, fsDomain_mono hβM hαM hβSubα hrβ,
        fun γ hγ => (ZFSet.mem_inter.mp (dom_restrict ▸ hγ)).1, fun γ hγ hGood => ?_⟩
      obtain ⟨hγp, hγβ⟩ := ZFSet.mem_inter.mp (dom_restrict ▸ hγ)
      rw [apply_restrict ((mem_fsDomain hαM).mp hpα).2.2.1 hγp hγβ]
      exact ((mem_lmaIterLe_iff hαSub hαM).mp (Pα.le_refl p hpα)).2.2.2 γ hγp hGood
    exact ⟨restrict p β,
      ⟨hG.toIsFilter.upward hpG (fsDomain_mono hβM hαM hβSubα hrβ) hprβ, hrβ⟩, hRestrD⟩

/-- Single density step for `lmaIter_generic_extend`: given `q ∈ P_α` with `restrict q β ∈ K`
and `D ∈ M` dense in `P_α`, find `r ∈ D` with `r ≤_α q` and `restrict r β ∈ K`. -/
private theorem lmaIter_extend_step_dense {book α β : ZFSet.{u}}
    (hBookM : book ∈ M) (hBookFunc : ZFSet.IsFunc (lmaLambda M) (lmaNicePreorders M) book)
    (hα : α ∈ insert (lmaLambda M) (lmaLambda M)) (hβ : β ∈ insert (lmaLambda M) (lmaLambda M))
    (hβSubα : β ⊆ α) {K : Set ZFSet.{u}}
    (hK : IsGeneric (lmaIterPoset M book hBookM hBookFunc β hβ) K)
    {q D : ZFSet.{u}} (hq : q ∈ fsDomain M α) (hqK : restrict q β ∈ K)
    (hDM : D ∈ M) (hDDense : (lmaIterPoset M book hBookM hBookFunc α hα).IsDense D) :
    ∃ r ∈ D, (lmaIterPoset M book hBookM hBookFunc α hα).Le r q ∧ restrict r β ∈ K := by
  let Pα := lmaIterPoset M book hBookM hBookFunc α hα
  let Pβ := lmaIterPoset M book hBookM hBookFunc β hβ
  have hαM : α ∈ M := by
    rcases ZFSet.mem_insert_iff.mp hα with rfl | h
    · exact lmaLambda_mem
    · exact TransitiveModel.trans lmaLambda_mem h
  have hβM : β ∈ M := by
    rcases ZFSet.mem_insert_iff.mp hβ with rfl | h
    · exact lmaLambda_mem
    · exact TransitiveModel.trans lmaLambda_mem h
  let E := ZFSet.sep (fun u =>
      (∃ r ∈ D, ZFSet.pair r q ∈ lmaIterLe M book α ∧
        ZFSet.pair u (restrict r β) ∈ lmaIterLe M book β) ∨
      (∀ v ∈ fsDomain M β,
        ¬ (ZFSet.pair v u ∈ lmaIterLe M book β ∧
           ZFSet.pair v (restrict q β) ∈ lmaIterLe M book β)))
    (fsDomain M β)
  have hEM : E ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        (∃ r ∈ ρ 1, ZFSet.pair r (ρ 2) ∈ ρ 3 ∧
          ∃ rb ∈ ρ 5,
            ((∀ z ∈ rb, z ∈ r ∧ ∃ γ ∈ ρ 7, ∃ ξ ∈ ρ 8, z = ZFSet.pair γ ξ) ∧
             (∀ z ∈ r, (∃ γ ∈ ρ 7, ∃ ξ ∈ ρ 8, z = ZFSet.pair γ ξ) → z ∈ rb)) ∧
            ZFSet.pair (ρ 0) rb ∈ ρ 4) ∨
        (∀ v ∈ ρ 5, ¬ (ZFSet.pair v (ρ 0) ∈ ρ 4 ∧ ZFSet.pair v (ρ 6) ∈ ρ 4))) :=
      (PureDelta0.bex 1 ((PureDelta0.pair_mem 0 3 4).and
        (PureDelta0.bex 6 (((PureDelta0.ball 0 ((PureDelta0.mem 0 2).and
          (PureDelta0.bex 10 (PureDelta0.bex 12 (PureDelta0.isPair 1 0 2))))).and
          (PureDelta0.ball 1 ((PureDelta0.bex 10 (PureDelta0.bex 12 (PureDelta0.isPair 1 0 2))).imp
            (PureDelta0.mem 0 1)))).and (PureDelta0.pair_mem 2 0 6))))).or
      (PureDelta0.ball 5 (((PureDelta0.pair_mem 0 1 5).and (PureDelta0.pair_mem 0 7 5)).not))
    have hD1 := hRaw.toDefinable1 (M := M)
      [D, q, lmaIterLe M book α, lmaIterLe M book β,
       fsDomain M β, restrict q β, β, aleph1In M]
      (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
        · exact hDM
        · exact TransitiveModel.trans (fsDomain_mem hαM) hq
        · exact Pα.le_mem
        · exact Pβ.le_mem
        · exact Pβ.P_mem
        · exact restrict_mem (TransitiveModel.trans (fsDomain_mem hαM) hq) hβM
        · exact hβM
        · exact aleph1In_mem)
    have hEq : E = ZFSet.sep (fun u =>
        (∃ r ∈ D, ZFSet.pair r q ∈ lmaIterLe M book α ∧
          ∃ rb ∈ fsDomain M β,
            ((∀ z ∈ rb, z ∈ r ∧ ∃ γ ∈ β, ∃ ξ ∈ aleph1In M, z = ZFSet.pair γ ξ) ∧
             (∀ z ∈ r, (∃ γ ∈ β, ∃ ξ ∈ aleph1In M, z = ZFSet.pair γ ξ) → z ∈ rb)) ∧
            ZFSet.pair u rb ∈ lmaIterLe M book β) ∨
        (∀ v ∈ fsDomain M β,
          ¬ (ZFSet.pair v u ∈ lmaIterLe M book β ∧
             ZFSet.pair v (restrict q β) ∈ lmaIterLe M book β)))
        (fsDomain M β) := by
      ext u; simp only [E, ZFSet.mem_sep]
      refine and_congr_right fun _ => or_congr_left (exists_congr fun r =>
        and_congr_right fun _ => and_congr_right fun hrq => ?_)
      have hrα : r ∈ fsDomain M α := (ZFSet.pair_mem_prod.mp (Pα.le_subset hrq)).1
      constructor
      · intro hule
        refine ⟨restrict r β, restrict_mem_fsDomain hαM hβM hβSubα hrα,
          ⟨fun z hz => by
            obtain ⟨hzr, γ, hγβ, ξ, rfl⟩ := mem_restrict.mp hz
            exact ⟨hzr, γ, hγβ, ξ,
              (ZFSet.pair_mem_prod.mp (((mem_fsDomain hαM).mp hrα).2.1 hzr)).2, rfl⟩,
           fun z hzr ⟨γ, hγβ, ξ, _, hzeq⟩ => mem_restrict.mpr ⟨hzr, γ, hγβ, ξ, hzeq⟩⟩, hule⟩
      · rintro ⟨rb, _, ⟨h1, h2⟩, hule⟩
        have hrbEq : rb = restrict r β := by
          ext z; constructor
          · intro hz; obtain ⟨hzr, γ, hγβ, ξ, _, rfl⟩ := h1 z hz
            exact mem_restrict.mpr ⟨hzr, γ, hγβ, ξ, rfl⟩
          · intro hz; obtain ⟨hzr, γ, hγβ, ξ, rfl⟩ := mem_restrict.mp hz
            exact h2 _ hzr ⟨γ, hγβ, ξ,
              (ZFSet.pair_mem_prod.mp (((mem_fsDomain hαM).mp hrα).2.1 hzr)).2, rfl⟩
        exact hrbEq ▸ hule
    rw [hEq]
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) Pβ.P_mem
  have hEDense : Pβ.IsDense E := by
    intro w hw
    by_cases hComp : ∃ v ∈ fsDomain M β,
        ZFSet.pair v w ∈ lmaIterLe M book β ∧
        ZFSet.pair v (restrict q β) ∈ lmaIterLe M book β
    · obtain ⟨v, hvβ, hvw, hvq⟩ := hComp
      obtain ⟨hq'α, hRestrQ', _, hq'q⟩ := lmaIter_compat_of_le_restrict hα hβ hβSubα hq hvβ hvq
      obtain ⟨r, hrD, hrq'⟩ := hDDense (v ∪ (q \ restrict q β)) hq'α
      have hrq : Pα.Le r q := Pα.le_trans hrq' hq'q
      have hrβ : restrict r β ∈ fsDomain M β :=
        restrict_mem_fsDomain hαM hβM hβSubα hrq.mem_left
      have hrrβ : ZFSet.pair (restrict r β) v ∈ lmaIterLe M book β := by
        have h1 := lmaIter_le_restrict hα hβ hβSubα hrq'
        rwa [hRestrQ'] at h1
      exact ⟨restrict r β, ZFSet.mem_sep.mpr ⟨hrβ, Or.inl ⟨r, hrD, hrq, Pβ.le_refl _ hrβ⟩⟩,
        Pβ.le_trans hrrβ hvw⟩
    · exact ⟨w, ZFSet.mem_sep.mpr ⟨hw, Or.inr fun v hv ⟨h1, h2⟩ => hComp ⟨v, hv, h1, h2⟩⟩,
        Pβ.le_refl w hw⟩
  obtain ⟨u, huK, huE⟩ := hK.meets_dense E hEM hEDense
  rcases (ZFSet.mem_sep.mp huE).2 with ⟨r, hrD, hrq, hule⟩ | hIncomp
  · have hrβ : restrict r β ∈ fsDomain M β :=
      restrict_mem_fsDomain hαM hβM hβSubα (ZFSet.pair_mem_prod.mp (Pα.le_subset hrq)).1
    exact ⟨r, hrD, hrq, hK.toIsFilter.upward huK hrβ hule⟩
  · obtain ⟨v, hvK, hvu, hvq⟩ := hK.toIsFilter.directed huK hqK
    exact (hIncomp v (hK.toIsFilter.subset hvK) ⟨hvu, hvq⟩).elim

/-- Every `M`-generic filter `K` on `P_β` (`β ⊆ α`) extends to an `M`-generic filter `K'` on `P_α`
containing any given `p₀ ∈ P_α` with `restrict p₀ β ∈ K`, such that `K' ∩ P_β = K`. -/
private theorem lmaIter_generic_extend (M : CTM.{u}) {book α β p₀ : ZFSet.{u}}
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (lmaLambda M.carrier) (lmaNicePreorders M.carrier) book)
    (hα : α ∈ insert (lmaLambda M.carrier) (lmaLambda M.carrier))
    (hβ : β ∈ insert (lmaLambda M.carrier) (lmaLambda M.carrier))
    (hβSubα : β ⊆ α) {K : Set ZFSet.{u}}
    (hK : IsGeneric (lmaIterPoset M.carrier book hBookM hBookFunc β hβ) K)
    (hp₀ : p₀ ∈ fsDomain M.carrier α) (hp₀K : restrict p₀ β ∈ K) :
    ∃ K' : Set ZFSet.{u},
      IsGeneric (lmaIterPoset M.carrier book hBookM hBookFunc α hα) K' ∧
      p₀ ∈ K' ∧ { p | p ∈ K' ∧ p ∈ fsDomain M.carrier β } = K := by
  let Pα := lmaIterPoset M.carrier book hBookM hBookFunc α hα
  let Pβ := lmaIterPoset M.carrier book hBookM hBookFunc β hβ
  have hαM : α ∈ M.carrier := by
    rcases ZFSet.mem_insert_iff.mp hα with rfl | h
    · exact lmaLambda_mem
    · exact TransitiveModel.trans lmaLambda_mem h
  have hβM : β ∈ M.carrier := by
    rcases ZFSet.mem_insert_iff.mp hβ with rfl | h
    · exact lmaLambda_mem
    · exact TransitiveModel.trans lmaLambda_mem h
  classical
  have : Nonempty M.carrier := ⟨⟨∅, TransitiveModel.empty_mem M.carrier⟩⟩
  have : Countable M.carrier := M.countable.to_subtype
  obtain ⟨enum, henum⟩ := exists_surjective_nat M.carrier
  let step1 : ℕ → ZFSet.{u} → ZFSet.{u} := fun n q =>
    if h : (enum n).val ∈ K ∧ q ∈ fsDomain M.carrier α ∧ restrict q β ∈ K then
      Classical.choose (hK.toIsFilter.directed h.1 h.2.2) ∪ (q \ restrict q β)
    else q
  let step : ℕ → ZFSet.{u} → ZFSet.{u} := fun n q =>
    let q₁ := step1 n q
    if h : Pα.IsDense (enum n).val ∧ q₁ ∈ fsDomain M.carrier α ∧ restrict q₁ β ∈ K then
      Classical.choose (lmaIter_extend_step_dense hBookM hBookFunc hα hβ hβSubα hK
        h.2.1 h.2.2 (enum n).prop h.1)
    else q₁
  let seq : ℕ → ZFSet.{u} := Nat.rec p₀ step
  have hStep1Inv : ∀ n q, q ∈ fsDomain M.carrier α → restrict q β ∈ K →
      step1 n q ∈ fsDomain M.carrier α ∧ restrict (step1 n q) β ∈ K ∧ Pα.Le (step1 n q) q := by
    intro n q hq hqK; dsimp only [step1]
    split_ifs with h
    · have hu := Classical.choose_spec (hK.toIsFilter.directed h.1 h.2.2)
      obtain ⟨hrα, hRestrR, _, hrq⟩ := lmaIter_compat_of_le_restrict hα hβ hβSubα
        h.2.1 (hK.toIsFilter.subset hu.1) hu.2.2
      exact ⟨hrα, by rw [hRestrR]; exact hu.1, hrq⟩
    · exact ⟨hq, hqK, Pα.le_refl q hq⟩
  have hInv : ∀ n, seq n ∈ fsDomain M.carrier α ∧ restrict (seq n) β ∈ K := by
    intro n; induction n with
    | zero => exact ⟨hp₀, hp₀K⟩
    | succ n ih =>
      change step n (seq n) ∈ fsDomain M.carrier α ∧ restrict (step n (seq n)) β ∈ K
      dsimp only [step]
      have h1 := hStep1Inv n (seq n) ih.1 ih.2
      split_ifs with hd
      · have hr := Classical.choose_spec
          (lmaIter_extend_step_dense hBookM hBookFunc hα hβ hβSubα hK
            hd.2.1 hd.2.2 (enum n).prop hd.1)
        exact ⟨hr.2.1.mem_left, hr.2.2⟩
      · exact ⟨h1.1, h1.2.1⟩
  have hStepLe : ∀ n, Pα.Le (seq (n + 1)) (seq n) := by
    intro n; change Pα.Le (step n (seq n)) (seq n); dsimp only [step]
    have h1 := hStep1Inv n (seq n) (hInv n).1 (hInv n).2
    split_ifs with hd
    · exact Pα.le_trans
        (Classical.choose_spec (lmaIter_extend_step_dense hBookM hBookFunc hα hβ hβSubα hK
          hd.2.1 hd.2.2 (enum n).prop hd.1)).2.1 h1.2.2
    · exact h1.2.2
  have hMono : ∀ {m n}, m ≤ n → Pα.Le (seq n) (seq m) := by
    intro m n hmn; induction hmn with
    | refl => exact Pα.le_refl (seq m) (hInv m).1
    | @step k _ ih => exact Pα.le_trans (hStepLe k) ih
  let K' : Set ZFSet.{u} := { t | t ∈ fsDomain M.carrier α ∧ ∃ n, Pα.Le (seq n) t }
  refine ⟨K', ⟨⟨fun t ht => ht.1, ⟨Pα.one_mem_P, 0, Pα.le_one p₀ hp₀⟩,
    fun p q hp hqP hpq => ⟨hqP, let ⟨n, hn⟩ := hp.2; ⟨n, Pα.le_trans hn hpq⟩⟩,
    fun p q hp hq => by
      obtain ⟨m, hm⟩ := hp.2; obtain ⟨n, hn⟩ := hq.2
      exact ⟨seq (max m n), ⟨(hInv (max m n)).1, max m n, Pα.le_refl _ (hInv _).1⟩,
        Pα.le_trans (hMono (le_max_left m n)) hm,
        Pα.le_trans (hMono (le_max_right m n)) hn⟩⟩,
    fun D hDM hDDense => by
      obtain ⟨n, hn⟩ := henum ⟨D, hDM⟩
      have hVal : (enum n).val = D := congrArg Subtype.val hn
      have h1 := hStep1Inv n (seq n) (hInv n).1 (hInv n).2
      refine ⟨seq (n + 1), ⟨(hInv (n + 1)).1, n + 1, Pα.le_refl _ (hInv (n + 1)).1⟩, ?_⟩
      change step n (seq n) ∈ D; dsimp only [step]
      split_ifs with hd
      · exact hVal ▸ (Classical.choose_spec
          (lmaIter_extend_step_dense hBookM hBookFunc hα hβ hβSubα hK
            hd.2.1 hd.2.2 (enum n).prop hd.1)).1
      · exact (hd ⟨hVal.symm ▸ hDDense, h1.1, h1.2.1⟩).elim⟩,
    ⟨hp₀, 0, Pα.le_refl p₀ hp₀⟩, ?_⟩
  ext k; simp only [Set.mem_ofPred_eq]
  constructor
  · rintro ⟨⟨_, n, hn⟩, hkβ⟩
    have h1 := lmaIter_le_restrict hα hβ hβSubα hn
    rw [restrict_eq_self_of_mem_fsDomain hβM hkβ] at h1
    exact hK.toIsFilter.upward (hInv n).2 hkβ h1
  · intro hkK
    have hkβ : k ∈ fsDomain M.carrier β := hK.toIsFilter.subset hkK
    have hkM : k ∈ M.carrier := TransitiveModel.trans Pβ.P_mem hkβ
    obtain ⟨n, hn⟩ := henum ⟨k, hkM⟩
    have hVal : (enum n).val = k := congrArg Subtype.val hn
    refine ⟨⟨fsDomain_mono hβM hαM hβSubα hkβ, n + 1, ?_⟩, hkβ⟩
    change Pα.Le (step n (seq n)) k; dsimp only [step]
    have hq1k : Pα.Le (step1 n (seq n)) k := by
      dsimp only [step1]
      split_ifs with h
      · have hu := Classical.choose_spec (hK.toIsFilter.directed h.1 h.2.2)
        obtain ⟨_, _, hru, _⟩ := lmaIter_compat_of_le_restrict hα hβ hβSubα
          h.2.1 (hK.toIsFilter.subset hu.1) hu.2.2
        exact Pα.le_trans hru
          ((lmaIter_le_iff_of_mem hα hβ hβSubα (hK.toIsFilter.subset hu.1) hkβ).mpr (hVal ▸ hu.2.1))
      · exact (h ⟨hVal.symm ▸ hkK, (hInv n).1, (hInv n).2⟩).elim
    split_ifs with hd
    · exact Pα.le_trans
        (Classical.choose_spec (lmaIter_extend_step_dense hBookM hBookFunc hα hβ hβSubα hK
          hd.2.1 hd.2.2 (enum n).prop hd.1)).2.1 hq1k
    · exact hq1k


private theorem lmaNameMem_iff_forall_generic (M : CTM.{u}) {book α F p ξ η : ZFSet.{u}}
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (lmaLambda M.carrier) (lmaNicePreorders M.carrier) book)
    (hα : α ∈ insert (lmaLambda M.carrier) (lmaLambda M.carrier))
    (hFN : F ∈ lmaNicePreorders M.carrier) (hp : p ∈ fsDomain M.carrier α)
    (hξ : ξ ∈ aleph1In M.carrier) (hη : η ∈ aleph1In M.carrier) :
    FSNameMem (fsDomain M.carrier α) (lmaIterLe M.carrier book α) F p ξ η ↔
      ∀ K : Set ZFSet.{u}, IsGeneric (lmaIterPoset M.carrier book hBookM hBookFunc α hα) K →
        p ∈ K →
        ZFSet.pair ξ η ∈ fsEvalRel M.carrier F
          (genericSet (lmaIterPoset M.carrier book hBookM hBookFunc α hα) K) := by
  let Pα := lmaIterPoset M.carrier book hBookM hBookFunc α hα
  have hFM : F ∈ M.carrier := TransitiveModel.trans lmaNicePreorders_mem hFN
  have hFFunc := ((TransitiveModel.mem_funsIn
    (TransitiveModel.prod_mem aleph1In_mem aleph1In_mem)
    (cntSubsetsIn_mem (fsDomain_mem lmaLambda_mem))).mp hFN).2
  have hSM : apply F (ZFSet.pair ξ η) ∈ M.carrier :=
    TransitiveModel.trans (cntSubsetsIn_mem (fsDomain_mem lmaLambda_mem))
      (ZFSet.pair_mem_prod.mp (hFFunc.1 (pair_apply_mem (isFunction_of_isFunc hFFunc)
        ((dom_eq_of_isFunc hFFunc).symm ▸ ZFSet.pair_mem_prod.mpr ⟨hξ, hη⟩)))).2
  constructor
  · intro hMem K hK hpK
    let S := apply F (ZFSet.pair ξ η)
    let D := ZFSet.sep (fun r =>
        (∃ t ∈ S, t ∈ Pα.P ∧ ZFSet.pair r t ∈ Pα.le) ∨
        (∀ u ∈ Pα.P, ¬ (ZFSet.pair u r ∈ Pα.le ∧ ZFSet.pair u p ∈ Pα.le))) Pα.P
    have hDM : D ∈ M.carrier := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          (∃ t ∈ ρ 1, t ∈ ρ 2 ∧ ZFSet.pair (ρ 0) t ∈ ρ 3) ∨
          (∀ u ∈ ρ 2, ¬ (ZFSet.pair u (ρ 0) ∈ ρ 3 ∧ ZFSet.pair u (ρ 4) ∈ ρ 3))) :=
        (PureDelta0.bex 1 ((PureDelta0.mem 0 3).and (PureDelta0.pair_mem 1 0 4))).or
        (PureDelta0.ball 2 (((PureDelta0.pair_mem 0 1 4).and (PureDelta0.pair_mem 0 5 4)).not))
      have hD1 := hRaw.toDefinable1 (M := M.carrier) [S, Pα.P, Pα.le, p] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl
        · exact hSM
        · exact Pα.P_mem
        · exact Pα.le_mem
        · exact TransitiveModel.trans Pα.P_mem hp)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList,
          List.getD_cons_zero, List.getD_cons_succ]) Pα.P_mem
    have hDDense : Pα.IsDense D := by
      intro w hw
      by_cases hComp : ∃ u ∈ Pα.P, ZFSet.pair u w ∈ Pα.le ∧ ZFSet.pair u p ∈ Pα.le
      · obtain ⟨u, huP, huw, hup⟩ := hComp
        obtain ⟨r, hrP, hru, t, htS, htP, hrt⟩ := hMem u huP hup
        exact ⟨r, ZFSet.mem_sep.mpr ⟨hrP, Or.inl ⟨t, htS, htP, hrt⟩⟩, Pα.le_trans hru huw⟩
      · exact ⟨w, ZFSet.mem_sep.mpr ⟨hw, Or.inr fun u hu ⟨h1, h2⟩ => hComp ⟨u, hu, h1, h2⟩⟩,
          Pα.le_refl w hw⟩
    obtain ⟨r, hrK, hrD⟩ := hK.meets_dense D hDM hDDense
    rcases (ZFSet.mem_sep.mp hrD).2 with ⟨t, htS, htP, hrt⟩ | hIncomp
    · exact mem_fsEvalRel.mpr ⟨hξ, hη, t, htS,
        (mem_genericSet hK.toIsFilter.subset).mpr (hK.toIsFilter.upward hrK htP hrt)⟩
    · obtain ⟨u, huK, hur, hup⟩ := hK.toIsFilter.directed hrK hpK
      exact (hIncomp u (hK.toIsFilter.subset huK) ⟨hur, hup⟩).elim
  · intro hAll q hqP hqp
    obtain ⟨K, hK, hqK⟩ := exists_generic M Pα hqP
    have hpK : p ∈ K := hK.toIsFilter.upward hqK hp hqp
    obtain ⟨_, _, t, htS, htG⟩ := mem_fsEvalRel.mp (hAll K hK hpK)
    have htK : t ∈ K := (mem_genericSet hK.toIsFilter.subset).mp htG
    obtain ⟨r, hrK, hrq, hrt⟩ := hK.toIsFilter.directed hqK htK
    exact ⟨r, hK.toIsFilter.subset hrK, hrq, t, htS, hK.toIsFilter.subset htK, hrt⟩

/-- Semantic characterization of `FSInA` over a CTM `M` at stage `α ≤ ω₂^M`. -/
private theorem lmaInA_iff_forall_generic (M : CTM.{u}) {book α g p ξ : ZFSet.{u}}
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (lmaLambda M.carrier) (lmaNicePreorders M.carrier) book)
    (hα : α ∈ insert (lmaLambda M.carrier) (lmaLambda M.carrier))
    (hg : g ∈ lmaCntFuns M.carrier) (hp : p ∈ fsDomain M.carrier α)
    (hξ : ξ ∈ aleph1In M.carrier) :
    FSInA (fsDomain M.carrier α) (lmaIterLe M.carrier book α) g p ξ ↔
      ∀ K : Set ZFSet.{u}, IsGeneric (lmaIterPoset M.carrier book hBookM hBookFunc α hα) K →
        p ∈ K →
        ξ ∈ fsEvalSet M.carrier g
          (genericSet (lmaIterPoset M.carrier book hBookM hBookFunc α hα) K) := by
  let Pα := lmaIterPoset M.carrier book hBookM hBookFunc α hα
  have hgFunc := ((TransitiveModel.mem_funsIn aleph1In_mem
    (cntSubsetsIn_mem (fsDomain_mem lmaLambda_mem))).mp hg).2
  have hSM : apply g ξ ∈ M.carrier :=
    TransitiveModel.trans (cntSubsetsIn_mem (fsDomain_mem lmaLambda_mem))
      (ZFSet.pair_mem_prod.mp (hgFunc.1 (pair_apply_mem (isFunction_of_isFunc hgFunc)
        ((dom_eq_of_isFunc hgFunc).symm ▸ hξ)))).2
  constructor
  · intro hMem K hK hpK
    let S := apply g ξ
    let D := ZFSet.sep (fun r =>
        (∃ t ∈ S, t ∈ Pα.P ∧ ZFSet.pair r t ∈ Pα.le) ∨
        (∀ u ∈ Pα.P, ¬ (ZFSet.pair u r ∈ Pα.le ∧ ZFSet.pair u p ∈ Pα.le))) Pα.P
    have hDM : D ∈ M.carrier := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          (∃ t ∈ ρ 1, t ∈ ρ 2 ∧ ZFSet.pair (ρ 0) t ∈ ρ 3) ∨
          (∀ u ∈ ρ 2, ¬ (ZFSet.pair u (ρ 0) ∈ ρ 3 ∧ ZFSet.pair u (ρ 4) ∈ ρ 3))) :=
        (PureDelta0.bex 1 ((PureDelta0.mem 0 3).and (PureDelta0.pair_mem 1 0 4))).or
        (PureDelta0.ball 2 (((PureDelta0.pair_mem 0 1 4).and (PureDelta0.pair_mem 0 5 4)).not))
      have hD1 := hRaw.toDefinable1 (M := M.carrier) [S, Pα.P, Pα.le, p] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl
        · exact hSM
        · exact Pα.P_mem
        · exact Pα.le_mem
        · exact TransitiveModel.trans Pα.P_mem hp)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList,
          List.getD_cons_zero, List.getD_cons_succ]) Pα.P_mem
    have hDDense : Pα.IsDense D := by
      intro w hw
      by_cases hComp : ∃ u ∈ Pα.P, ZFSet.pair u w ∈ Pα.le ∧ ZFSet.pair u p ∈ Pα.le
      · obtain ⟨u, huP, huw, hup⟩ := hComp
        obtain ⟨r, hrP, hru, t, htS, htP, hrt⟩ := hMem u huP hup
        exact ⟨r, ZFSet.mem_sep.mpr ⟨hrP, Or.inl ⟨t, htS, htP, hrt⟩⟩, Pα.le_trans hru huw⟩
      · exact ⟨w, ZFSet.mem_sep.mpr ⟨hw, Or.inr fun u hu ⟨h1, h2⟩ => hComp ⟨u, hu, h1, h2⟩⟩,
          Pα.le_refl w hw⟩
    obtain ⟨r, hrK, hrD⟩ := hK.meets_dense D hDM hDDense
    rcases (ZFSet.mem_sep.mp hrD).2 with ⟨t, htS, htP, hrt⟩ | hIncomp
    · exact mem_fsEvalSet.mpr ⟨hξ, t, htS,
        (mem_genericSet hK.toIsFilter.subset).mpr (hK.toIsFilter.upward hrK htP hrt)⟩
    · obtain ⟨u, huK, hur, hup⟩ := hK.toIsFilter.directed hrK hpK
      exact (hIncomp u (hK.toIsFilter.subset huK) ⟨hur, hup⟩).elim
  · intro hAll q hqP hqp
    obtain ⟨K, hK, hqK⟩ := exists_generic M Pα hqP
    have hpK : p ∈ K := hK.toIsFilter.upward hqK hp hqp
    obtain ⟨_, t, htS, htG⟩ := mem_fsEvalSet.mp (hAll K hK hpK)
    have htK : t ∈ K := (mem_genericSet hK.toIsFilter.subset).mp htG
    obtain ⟨r, hrK, hrq, hrt⟩ := hK.toIsFilter.directed hqK htK
    exact ⟨r, hK.toIsFilter.subset hrK, hrq, t, htS, hK.toIsFilter.subset htK, hrt⟩

/-- When `FSIsPreorder` holds for `F` at stage `α`, evaluating `F` by any `M`-generic filter `K`
on `P_α` produces a `ForcingPoset (M.extend P_α hK).carrier` on `(ω₁^M, fsEvalRel, ∅)`. -/
private def lmaStagePoset (M : CTM.{u}) {book α F : ZFSet.{u}} (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (lmaLambda M.carrier) (lmaNicePreorders M.carrier) book)
    (hα : α ∈ insert (lmaLambda M.carrier) (lmaLambda M.carrier))
    (hFN : F ∈ lmaNicePreorders M.carrier)
    (hPre : FSIsPreorder M.carrier α (lmaIterLe M.carrier book α) F)
    {K : Set ZFSet.{u}} (hK : IsGeneric (lmaIterPoset M.carrier book hBookM hBookFunc α hα) K) :
    ForcingPoset (M.extend (lmaIterPoset M.carrier book hBookM hBookFunc α hα) hK).carrier where
  P := aleph1In M.carrier
  le := fsEvalRel M.carrier F
    (genericSet (lmaIterPoset M.carrier book hBookM hBookFunc α hα) K)
  one := ∅
  P_mem := subset_genericExtension _ hK.toIsFilter.one_mem aleph1In_mem
  le_mem := lmaEvalRel_mem_ext
    (N := (M.extend (lmaIterPoset M.carrier book hBookM hBookFunc α hα) hK).carrier)
    (fun _ hx => subset_genericExtension _ hK.toIsFilter.one_mem hx) hFN
    (genericSet_mem_genericExtension _ hK.toIsFilter)
  one_mem := TransitiveModel.empty_mem _
  one_mem_P := omega_subset_alephNatIn 1 (zfNat_mem_omega 0)
  le_subset := ZFSet.sep_subset
  le_refl := fun ξ hξ =>
    (lmaNameMem_iff_forall_generic M hBookM hBookFunc hα hFN
      (lmaIterPoset M.carrier book hBookM hBookFunc α hα).one_mem_P hξ hξ).mp
      (hPre.1 ξ hξ) K hK hK.toIsFilter.one_mem
  le_trans := fun ξ η ζ h1 h2 => by
    let Pα := lmaIterPoset M.carrier book hBookM hBookFunc α hα
    obtain ⟨hξ, hη, t₁, ht₁F, ht₁G⟩ := mem_fsEvalRel.mp h1
    obtain ⟨_, hζ, t₂, ht₂F, ht₂G⟩ := mem_fsEvalRel.mp h2
    have ht₁K : t₁ ∈ K := (mem_genericSet hK.toIsFilter.subset).mp ht₁G
    have ht₂K : t₂ ∈ K := (mem_genericSet hK.toIsFilter.subset).mp ht₂G
    obtain ⟨p, hpK, hpt₁, hpt₂⟩ := hK.toIsFilter.directed ht₁K ht₂K
    have hpP : p ∈ fsDomain M.carrier α := hK.toIsFilter.subset hpK
    have hMem1 : FSNameMem (fsDomain M.carrier α) (lmaIterLe M.carrier book α) F p ξ η :=
      fun q hqP hqp => ⟨q, hqP, Pα.le_refl q hqP, t₁, ht₁F, hK.toIsFilter.subset ht₁K,
        Pα.le_trans hqp hpt₁⟩
    have hMem2 : FSNameMem (fsDomain M.carrier α) (lmaIterLe M.carrier book α) F p η ζ :=
      fun q hqP hqp => ⟨q, hqP, Pα.le_refl q hqP, t₂, ht₂F, hK.toIsFilter.subset ht₂K,
        Pα.le_trans hqp hpt₂⟩
    exact (lmaNameMem_iff_forall_generic M hBookM hBookFunc hα hFN hpP hξ hζ).mp
      (hPre.2.2 p hpP ξ hξ η hη ζ hζ hMem1 hMem2) K hK hpK
  le_one := fun ξ hξ =>
    (lmaNameMem_iff_forall_generic M hBookM hBookFunc hα hFN
      (lmaIterPoset M.carrier book hBookM hBookFunc α hα).one_mem_P hξ
      (omega_subset_alephNatIn 1 (zfNat_mem_omega 0))).mp
      (hPre.2.1 ξ hξ) K hK hK.toIsFilter.one_mem

/-- Characterization of `FSIsPreorder`: holds iff every generic evaluation `fsEvalRel F K` is a
preorder on `ω₁^M` with top element `∅`. -/
private theorem lmaIter_isPreorder_iff (M : CTM.{u}) {book α F : ZFSet.{u}}
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (lmaLambda M.carrier) (lmaNicePreorders M.carrier) book)
    (hα : α ∈ insert (lmaLambda M.carrier) (lmaLambda M.carrier))
    (hFN : F ∈ lmaNicePreorders M.carrier) :
    FSIsPreorder M.carrier α (lmaIterLe M.carrier book α) F ↔
      ∀ K : Set ZFSet.{u}, IsGeneric (lmaIterPoset M.carrier book hBookM hBookFunc α hα) K →
        let R := fsEvalRel M.carrier F
          (genericSet (lmaIterPoset M.carrier book hBookM hBookFunc α hα) K)
        (∀ ξ ∈ aleph1In M.carrier, ZFSet.pair ξ ξ ∈ R) ∧
        (∀ ξ ∈ aleph1In M.carrier, ZFSet.pair ξ ∅ ∈ R) ∧
        (∀ ξ η ζ, ZFSet.pair ξ η ∈ R → ZFSet.pair η ζ ∈ R → ZFSet.pair ξ ζ ∈ R) := by
  let Pα := lmaIterPoset M.carrier book hBookM hBookFunc α hα
  have h01 : (∅ : ZFSet.{u}) ∈ aleph1In M.carrier := omega_subset_alephNatIn 1 (zfNat_mem_omega 0)
  constructor
  · intro hPre K hK
    let Q := lmaStagePoset M hBookM hBookFunc hα hFN hPre hK
    exact ⟨Q.le_refl, Q.le_one, fun _ _ _ h1 h2 => Q.le_trans h1 h2⟩
  · intro hAll
    refine ⟨fun ξ hξ => (lmaNameMem_iff_forall_generic M hBookM hBookFunc hα hFN Pα.one_mem_P
        hξ hξ).mpr fun K hK _ => (hAll K hK).1 ξ hξ,
      fun ξ hξ => (lmaNameMem_iff_forall_generic M hBookM hBookFunc hα hFN Pα.one_mem_P
        hξ h01).mpr fun K hK _ => (hAll K hK).2.1 ξ hξ,
      fun p hpP ξ hξ η hη ζ hζ h1 h2 =>
        (lmaNameMem_iff_forall_generic M hBookM hBookFunc hα hFN hpP hξ hζ).mpr fun K hK hpK =>
          (hAll K hK).2.2 ξ η ζ
            ((lmaNameMem_iff_forall_generic M hBookM hBookFunc hα hFN hpP hξ hη).mp h1 K hK hpK)
            ((lmaNameMem_iff_forall_generic M hBookM hBookFunc hα hFN hpP hη hζ).mp h2 K hK hpK)⟩

private theorem lmaIter_isCCC_decide_mem {book α F g : ZFSet.{u}}
    (hBookM : book ∈ M) (hBookFunc : ZFSet.IsFunc (lmaLambda M) (lmaNicePreorders M) book)
    (hα : α ∈ insert (lmaLambda M) (lmaLambda M))
    (hFN : F ∈ lmaNicePreorders M) (hg : g ∈ lmaCntFuns M) :
    let Pα := lmaIterPoset M book hBookM hBookFunc α hα
    ZFSet.sep (fun p =>
      ((∀ γ ∈ aleph1In M, ∀ q ∈ Pα.P, Pα.Le q p →
          ∃ r ∈ Pα.P, Pα.Le r q ∧ ∃ ξ ∈ aleph1In M, γ ∈ ξ ∧ FSInA Pα.P Pα.le g r ξ) ∧
       (∀ ξ ∈ aleph1In M, ∀ η ∈ aleph1In M, ξ ≠ η →
          ∀ q ∈ Pα.P, Pα.Le q p → FSInA Pα.P Pα.le g q ξ → FSInA Pα.P Pα.le g q η →
            ∀ r ∈ Pα.P, Pα.Le r q → ∀ ζ ∈ aleph1In M,
              ¬ (FSNameMem Pα.P Pα.le F r ζ ξ ∧ FSNameMem Pα.P Pα.le F r ζ η))) ∨
      (∃ γ ∈ aleph1In M, ∀ r ∈ Pα.P, Pα.Le r p →
        ∀ ξ ∈ aleph1In M, γ ∈ ξ → ¬ FSInA Pα.P Pα.le g r ξ) ∨
      (∃ ξ ∈ aleph1In M, ∃ η ∈ aleph1In M, ξ ≠ η ∧
        FSInA Pα.P Pα.le g p ξ ∧ FSInA Pα.P Pα.le g p η ∧
        ∃ ζ ∈ aleph1In M, FSNameMem Pα.P Pα.le F p ζ ξ ∧ FSNameMem Pα.P Pα.le F p ζ η))
      Pα.P ∈ M := by
  let Pα := lmaIterPoset M book hBookM hBookFunc α hα
  change ZFSet.sep (fun p =>
      ((∀ γ ∈ aleph1In M, ∀ q ∈ Pα.P, Pα.Le q p →
          ∃ r ∈ Pα.P, Pα.Le r q ∧ ∃ ξ ∈ aleph1In M, γ ∈ ξ ∧ FSInA Pα.P Pα.le g r ξ) ∧
       (∀ ξ ∈ aleph1In M, ∀ η ∈ aleph1In M, ξ ≠ η →
          ∀ q ∈ Pα.P, Pα.Le q p → FSInA Pα.P Pα.le g q ξ → FSInA Pα.P Pα.le g q η →
            ∀ r ∈ Pα.P, Pα.Le r q → ∀ ζ ∈ aleph1In M,
              ¬ (FSNameMem Pα.P Pα.le F r ζ ξ ∧ FSNameMem Pα.P Pα.le F r ζ η))) ∨
      (∃ γ ∈ aleph1In M, ∀ r ∈ Pα.P, Pα.Le r p →
        ∀ ξ ∈ aleph1In M, γ ∈ ξ → ¬ FSInA Pα.P Pα.le g r ξ) ∨
      (∃ ξ ∈ aleph1In M, ∃ η ∈ aleph1In M, ξ ≠ η ∧
        FSInA Pα.P Pα.le g p ξ ∧ FSInA Pα.P Pα.le g p η ∧
        ∃ ζ ∈ aleph1In M, FSNameMem Pα.P Pα.le F p ζ ξ ∧ FSNameMem Pα.P Pα.le F p ζ η))
      Pα.P ∈ M
  have hαM : α ∈ M := by
    rcases ZFSet.mem_insert_iff.mp hα with rfl | h
    · exact lmaLambda_mem
    · exact TransitiveModel.trans lmaLambda_mem h
  have hαSub : α ⊆ lmaLambda M := by
    rcases ZFSet.mem_insert_iff.mp hα with rfl | h
    · exact fun _ h => h
    · exact fun γ hγ => isOrdinal_lmaLambda.isTransitive _ h hγ
  have hω1M : aleph1In M ∈ M := aleph1In_mem
  have hP2M : fsDomain M (lmaLambda M) ∈ M := fsDomain_mem lmaLambda_mem
  have hgM : g ∈ M := TransitiveModel.trans lmaCntFuns_mem hg
  have hDomSub (a b : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => dom (ρ a) ⊆ ρ b) :=
    PureDelta0.ball_dom a (PureDelta0.mem 0 (b + 1))
  let inA (pIdx ξIdx : ℕ) (d : ℕ) : ℕ → ℕ
    | 0 => 1 + d | 1 => 2 + d | 2 => 4 + d | 3 => pIdx | 4 => ξIdx | _ => 6 + d
  let memF (pIdx ξIdx ηIdx : ℕ) (d : ℕ) : ℕ → ℕ
    | 0 => 1 + d | 1 => 2 + d | 2 => 3 + d | 3 => pIdx | 4 => ξIdx | 5 => ηIdx | _ => 6 + d
  have hC1 : PureDelta0 _ :=
    PureDelta0.ball 5 (PureDelta0.ball 7 ((hDomSub 0 3).imp ((PureDelta0.pair_mem 0 2 4).imp
      (PureDelta0.bex 8 ((hDomSub 0 4).and ((PureDelta0.pair_mem 0 1 5).and
        (PureDelta0.bex 8 ((PureDelta0.mem 3 0).and
          (pureDelta0_fsInA.reindex (inA 1 0 4))))))))))
  have hC2 : PureDelta0 _ :=
    PureDelta0.ball 5 (PureDelta0.ball 6 ((PureDelta0.eq 1 0).not.imp
      (PureDelta0.ball 8 ((hDomSub 0 4).imp ((PureDelta0.pair_mem 0 3 5).imp
        ((pureDelta0_fsInA.reindex (inA 0 2 3)).imp
         ((pureDelta0_fsInA.reindex (inA 0 1 3)).imp
          (PureDelta0.ball 9 ((hDomSub 0 5).imp ((PureDelta0.pair_mem 0 1 6).imp
            (PureDelta0.ball 9 (((pureDelta0_fsNameMem.reindex (memF 1 0 4 5)).and
              (pureDelta0_fsNameMem.reindex (memF 1 0 3 5))).not))))))))))))
  have hF1 : PureDelta0 _ :=
    PureDelta0.bex 5 (PureDelta0.ball 7 ((hDomSub 0 3).imp ((PureDelta0.pair_mem 0 2 4).imp
      (PureDelta0.ball 7 ((PureDelta0.mem 2 0).imp
        (pureDelta0_fsInA.reindex (inA 1 0 3)).not)))))
  have hF2 : PureDelta0 _ :=
    PureDelta0.bex 5 (PureDelta0.bex 6 ((PureDelta0.eq 1 0).not.and
      ((pureDelta0_fsInA.reindex (inA 2 1 2)).and ((pureDelta0_fsInA.reindex (inA 2 0 2)).and
        (PureDelta0.bex 7 ((pureDelta0_fsNameMem.reindex (memF 3 0 2 3)).and
          (pureDelta0_fsNameMem.reindex (memF 3 0 1 3))))))))
  have hRaw := (hC1.and hC2).or (hF1.or hF2)
  have hD1 := hRaw.toDefinable1 (M := M)
    [α, Pα.le, F, g, aleph1In M, fsDomain M (lmaLambda M)] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl | rfl
      · exact hαM
      · exact Pα.le_mem
      · exact TransitiveModel.trans lmaNicePreorders_mem hFN
      · exact hgM
      · exact hω1M
      · exact hP2M)
  have hFFunc := ((TransitiveModel.mem_funsIn
    (TransitiveModel.prod_mem hω1M hω1M) (cntSubsetsIn_mem hP2M)).mp hFN).2
  have hgFunc' := ((TransitiveModel.mem_funsIn hω1M (cntSubsetsIn_mem hP2M)).mp hg).2
  have hDomIff : ∀ p, p ∈ Pα.P ↔ p ∈ fsDomain M (lmaLambda M) ∧ dom p ⊆ α :=
    fun p => mem_fsDomain_iff_dom_subset hαM lmaLambda_mem hαSub
  have hMemIff : ∀ p ξ η, ξ ∈ aleph1In M → η ∈ aleph1In M →
      (FSNameMem Pα.P Pα.le F p ξ η ↔
        ∀ q ∈ fsDomain M (lmaLambda M), dom q ⊆ α → ZFSet.pair q p ∈ Pα.le →
          ∃ r ∈ fsDomain M (lmaLambda M), dom r ⊆ α ∧ ZFSet.pair r q ∈ Pα.le ∧
            ∃ S ∈ ran F, ZFSet.pair (ZFSet.pair ξ η) S ∈ F ∧
              ∃ t ∈ S, t ∈ fsDomain M (lmaLambda M) ∧ dom t ⊆ α ∧
                ZFSet.pair r t ∈ Pα.le) := by
    intro p ξ η hξ hη
    have hFapp := pair_apply_mem (isFunction_of_isFunc hFFunc)
      ((dom_eq_of_isFunc hFFunc).symm ▸ ZFSet.pair_mem_prod.mpr ⟨hξ, hη⟩)
    simp only [FSNameMem, hDomIff, and_imp]
    refine forall_congr' fun q => imp_congr_right fun _ => imp_congr_right fun _ =>
      imp_congr_right fun _ => exists_congr fun r =>
      ⟨fun ⟨⟨hrP, hrD⟩, hrq, t, ht, ⟨htP, htD⟩, hrt⟩ =>
        ⟨hrP, hrD, hrq, apply F (ZFSet.pair ξ η), mem_ran.mpr ⟨_, hFapp⟩, hFapp,
          t, ht, htP, htD, hrt⟩,
       fun ⟨hrP, hrD, hrq, S, _, hFS, t, ht, htP, htD, hrt⟩ =>
        ⟨⟨hrP, hrD⟩, hrq, t, ((isFunction_of_isFunc hFFunc).2 _ S _ hFS hFapp) ▸ ht,
          ⟨htP, htD⟩, hrt⟩⟩
  have hInAIff : ∀ p ξ, ξ ∈ aleph1In M →
      (FSInA Pα.P Pα.le g p ξ ↔
        ∀ q ∈ fsDomain M (lmaLambda M), dom q ⊆ α → ZFSet.pair q p ∈ Pα.le →
          ∃ r ∈ fsDomain M (lmaLambda M), dom r ⊆ α ∧ ZFSet.pair r q ∈ Pα.le ∧
            ∃ S ∈ ran g, ZFSet.pair ξ S ∈ g ∧
              ∃ t ∈ S, t ∈ fsDomain M (lmaLambda M) ∧ dom t ⊆ α ∧
                ZFSet.pair r t ∈ Pα.le) := by
    intro p ξ hξ
    have hgapp := pair_apply_mem (isFunction_of_isFunc hgFunc')
      ((dom_eq_of_isFunc hgFunc').symm ▸ hξ)
    simp only [FSInA, hDomIff, and_imp]
    refine forall_congr' fun q => imp_congr_right fun _ => imp_congr_right fun _ =>
      imp_congr_right fun _ => exists_congr fun r =>
      ⟨fun ⟨⟨hrP, hrD⟩, hrq, t, ht, ⟨htP, htD⟩, hrt⟩ =>
        ⟨hrP, hrD, hrq, apply g ξ, mem_ran.mpr ⟨_, hgapp⟩, hgapp, t, ht, htP, htD, hrt⟩,
       fun ⟨hrP, hrD, hrq, S, _, hgS, t, ht, htP, htD, hrt⟩ =>
        ⟨⟨hrP, hrD⟩, hrq, t, ((isFunction_of_isFunc hgFunc').2 _ S _ hgS hgapp) ▸ ht,
          ⟨htP, htD⟩, hrt⟩⟩
  exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
    simp only [envCons_zero, envCons_succ, envOfList,
      List.getD_cons_zero, List.getD_cons_succ, ForcingPoset.Le]
    refine or_congr (and_congr ?_ ?_) (or_congr ?_ ?_)
    · refine forall_congr' fun γ => imp_congr_right fun _ => forall_congr' fun q => by
        rw [hDomIff, and_imp]
        refine imp_congr_right fun _ => imp_congr_right fun _ => imp_congr_right fun _ =>
          exists_congr fun r => by
          simp only [hDomIff, and_assoc]
          exact and_congr_right fun _ => and_congr_right fun _ => and_congr_right fun _ =>
            exists_congr fun ξ => and_congr_right fun hξ => and_congr_right fun _ =>
            (hInAIff r ξ hξ).symm
    · refine forall_congr' fun ξ => imp_congr_right fun hξ =>
        forall_congr' fun η => imp_congr_right fun hη => imp_congr_right fun _ =>
        forall_congr' fun q => by
        rw [hDomIff, and_imp]
        refine imp_congr_right fun _ => imp_congr_right fun _ => imp_congr_right fun _ =>
          imp_congr (hInAIff q ξ hξ).symm (imp_congr (hInAIff q η hη).symm
            (forall_congr' fun r => by
              rw [hDomIff, and_imp]
              exact imp_congr_right fun _ => imp_congr_right fun _ => imp_congr_right fun _ =>
                forall_congr' fun ζ => imp_congr_right fun hζ =>
                not_congr (and_congr (hMemIff r ζ ξ hζ hξ).symm (hMemIff r ζ η hζ hη).symm)))
    · refine exists_congr fun γ => and_congr_right fun _ => forall_congr' fun r => by
        rw [hDomIff, and_imp]
        exact imp_congr_right fun _ => imp_congr_right fun _ => imp_congr_right fun _ =>
          forall_congr' fun ξ => imp_congr_right fun hξ => imp_congr_right fun _ =>
          not_congr (hInAIff r ξ hξ).symm
    · refine exists_congr fun ξ => and_congr_right fun hξ =>
        exists_congr fun η => and_congr_right fun hη => and_congr_right fun _ =>
        and_congr (hInAIff (ρ 0) ξ hξ).symm (and_congr (hInAIff (ρ 0) η hη).symm
          (exists_congr fun ζ => and_congr_right fun hζ =>
            and_congr (hMemIff (ρ 0) ζ ξ hζ hξ).symm (hMemIff (ρ 0) ζ η hζ hη).symm))) Pα.P_mem

/-- Forward direction of `lmaIter_isCCC_iff`. -/
private theorem lmaIter_isCCC_mp (M : CTM.{u}) {book α F : ZFSet.{u}} (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (lmaLambda M.carrier) (lmaNicePreorders M.carrier) book)
    (hα : α ∈ insert (lmaLambda M.carrier) (lmaLambda M.carrier))
    (hFN : F ∈ lmaNicePreorders M.carrier)
    (hPre : FSIsPreorder M.carrier α (lmaIterLe M.carrier book α) F)
    (hCCC : HasCCC M.carrier (lmaIterPoset M.carrier book hBookM hBookFunc α hα))
    (hFSCCC : LMAIsCCC M.carrier α (lmaIterLe M.carrier book α) F) :
    ∀ (K : Set ZFSet.{u})
      (hK : IsGeneric (lmaIterPoset M.carrier book hBookM hBookFunc α hα) K),
      HasCCC (M.extend (lmaIterPoset M.carrier book hBookM hBookFunc α hα) hK).carrier
        (lmaStagePoset M hBookM hBookFunc hα hFN hPre hK) := by
  let Pα := lmaIterPoset M.carrier book hBookM hBookFunc α hα
  have hαM : α ∈ M.carrier := by
    rcases ZFSet.mem_insert_iff.mp hα with rfl | h
    · exact lmaLambda_mem
    · exact TransitiveModel.trans lmaLambda_mem h
  have hαSub : α ⊆ lmaLambda M.carrier := by
    rcases ZFSet.mem_insert_iff.mp hα with rfl | h
    · exact fun _ h => h
    · exact fun γ hγ => isOrdinal_lmaLambda.isTransitive _ h hγ
  have hω1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hP2M : fsDomain M.carrier (lmaLambda M.carrier) ∈ M.carrier := fsDomain_mem lmaLambda_mem
  intro K hK A hAM hAnti
  let Q := lmaStagePoset M hBookM hBookFunc hα hFN hPre hK
  by_contra hUnc
  have hUnb : ∀ γ ∈ aleph1In M.carrier, ∃ ξ ∈ A, γ ∈ ξ :=
    (unbounded_aleph1_iff_not_isCountableIn_ext M Pα hCCC hK hAM hAnti.1).mpr hUnc
  obtain ⟨τ, hτM, hτName, hAeq⟩ := hAM
  obtain ⟨g, hgFuns, _, hgIff⟩ := ccc_nice_antichain_map M Pα hω1M hτM hτName
  obtain ⟨hgM, hgFunc⟩ := (TransitiveModel.mem_funsIn hω1M
    (antichainsIn_mem (M := M.carrier) (poset := Pα))).mp hgFuns
  have hgCnt : g ∈ lmaCntFuns M.carrier := by
    refine (TransitiveModel.mem_funsIn hω1M (cntSubsetsIn_mem hP2M)).mpr ⟨hgM, fun pr hpr => ?_,
      hgFunc.2⟩
    obtain ⟨ξ, hξ, S, hSAnt, rfl⟩ := ZFSet.mem_prod.mp (hgFunc.1 hpr)
    obtain ⟨hSM, hSA⟩ := (mem_antichainsIn (M := M.carrier) (poset := Pα)).mp hSAnt
    exact ZFSet.pair_mem_prod.mpr ⟨hξ, (mem_cntSubsetsIn hP2M).mpr
      ⟨hSM, fun t ht => fsDomain_mono hαM lmaLambda_mem hαSub (hSA.1 ht), hCCC S hSM hSA⟩⟩
  have hAeval : A = fsEvalSet M.carrier g (genericSet Pα K) := by
    ext ξ; rw [mem_fsEvalSet]
    constructor
    · intro hξA
      have hξ1 : ξ ∈ aleph1In M.carrier := hAnti.1 hξA
      obtain ⟨t, htg, htK⟩ := (hgIff ξ hξ1 K hK).mp (hAeq ▸ hξA)
      exact ⟨hξ1, t, htg, (mem_genericSet hK.toIsFilter.subset).mpr htK⟩
    · rintro ⟨hξ1, t, htg, htG⟩
      rw [← hAeq]
      exact (hgIff ξ hξ1 K hK).mpr ⟨t, htg, (mem_genericSet hK.toIsFilter.subset).mp htG⟩
  let C1 (p : ZFSet.{u}) : Prop :=
    ∀ γ ∈ aleph1In M.carrier, ∀ q ∈ Pα.P, Pα.Le q p →
      ∃ r ∈ Pα.P, Pα.Le r q ∧ ∃ ξ ∈ aleph1In M.carrier, γ ∈ ξ ∧ FSInA Pα.P Pα.le g r ξ
  let C2 (p : ZFSet.{u}) : Prop :=
    ∀ ξ ∈ aleph1In M.carrier, ∀ η ∈ aleph1In M.carrier, ξ ≠ η →
      ∀ q ∈ Pα.P, Pα.Le q p → FSInA Pα.P Pα.le g q ξ → FSInA Pα.P Pα.le g q η →
        ∀ r ∈ Pα.P, Pα.Le r q → ∀ ζ ∈ aleph1In M.carrier,
          ¬ (FSNameMem Pα.P Pα.le F r ζ ξ ∧ FSNameMem Pα.P Pα.le F r ζ η)
  let D := ZFSet.sep (fun p =>
      (C1 p ∧ C2 p) ∨
      (∃ γ ∈ aleph1In M.carrier, ∀ r ∈ Pα.P, Pα.Le r p →
        ∀ ξ ∈ aleph1In M.carrier, γ ∈ ξ → ¬ FSInA Pα.P Pα.le g r ξ) ∨
      (∃ ξ ∈ aleph1In M.carrier, ∃ η ∈ aleph1In M.carrier, ξ ≠ η ∧
        FSInA Pα.P Pα.le g p ξ ∧ FSInA Pα.P Pα.le g p η ∧
        ∃ ζ ∈ aleph1In M.carrier, FSNameMem Pα.P Pα.le F p ζ ξ ∧ FSNameMem Pα.P Pα.le F p ζ η))
    Pα.P
  have hDM : D ∈ M.carrier := lmaIter_isCCC_decide_mem hBookM hBookFunc hα hFN hgCnt
  have hDDense : Pα.IsDense D := by
    intro w hw
    by_cases h1 : C1 w
    · by_cases h2 : C2 w
      · exact ⟨w, ZFSet.mem_sep.mpr ⟨hw, Or.inl ⟨h1, h2⟩⟩, Pα.le_refl w hw⟩
      · simp only [C2, not_forall, not_not] at h2
        obtain ⟨ξ, hξ, η, hη, hne, q, hqP, hqw, hqξ, hqη, r, hrP, hrq, ζ, hζ, hr1, hr2⟩ := h2
        have hrξ : FSInA Pα.P Pα.le g r ξ := fun u hu hur => hqξ u hu (Pα.le_trans hur hrq)
        have hrη : FSInA Pα.P Pα.le g r η := fun u hu hur => hqη u hu (Pα.le_trans hur hrq)
        exact ⟨r, ZFSet.mem_sep.mpr ⟨hrP, Or.inr (Or.inr ⟨ξ, hξ, η, hη, hne, hrξ, hrη,
          ζ, hζ, hr1, hr2⟩)⟩, Pα.le_trans hrq hqw⟩
    · simp only [C1, not_forall, not_exists, not_and] at h1
      obtain ⟨γ, hγ, q, hqP, hqw, hNo⟩ := h1
      exact ⟨q, ZFSet.mem_sep.mpr ⟨hqP, Or.inr (Or.inl ⟨γ, hγ, fun r hrP hrq ξ hξ hγξ =>
        hNo r hrP hrq ξ hξ hγξ⟩)⟩, hqw⟩
  obtain ⟨p, hpK, hpD⟩ := hK.meets_dense D hDM hDDense
  have hpP : p ∈ Pα.P := hK.toIsFilter.subset hpK
  rcases (ZFSet.mem_sep.mp hpD).2 with ⟨h1, h2⟩ | ⟨γ, hγ, hFail1⟩ |
      ⟨ξ, hξ, η, hη, hne, hpξ, hpη, ζ, hζ, hp1, hp2⟩
  · exact hFSCCC g hgCnt p hpP ⟨h1, h2⟩
  · obtain ⟨ξ, hξA, hγξ⟩ := hUnb γ hγ
    obtain ⟨hξ1, t, htg, htG⟩ := mem_fsEvalSet.mp (hAeval ▸ hξA)
    have htK : t ∈ K := (mem_genericSet hK.toIsFilter.subset).mp htG
    obtain ⟨r, hrK, hrp, hrt⟩ := hK.toIsFilter.directed hpK htK
    exact hFail1 r (hK.toIsFilter.subset hrK) hrp ξ hξ1 hγξ
      (fun u huP hur => ⟨u, huP, Pα.le_refl u huP, t, htg, hK.toIsFilter.subset htK,
        Pα.le_trans hur hrt⟩)
  · have hξA : ξ ∈ A := hAeval.symm ▸
      (lmaInA_iff_forall_generic M hBookM hBookFunc hα hgCnt hpP hξ).mp hpξ K hK hpK
    have hηA : η ∈ A := hAeval.symm ▸
      (lmaInA_iff_forall_generic M hBookM hBookFunc hα hgCnt hpP hη).mp hpη K hK hpK
    have hζξ : Q.Le ζ ξ :=
      (lmaNameMem_iff_forall_generic M hBookM hBookFunc hα hFN hpP hζ hξ).mp hp1 K hK hpK
    have hζη : Q.Le ζ η :=
      (lmaNameMem_iff_forall_generic M hBookM hBookFunc hα hFN hpP hζ hη).mp hp2 K hK hpK
    exact hAnti.2 ξ hξA η hηA hne ⟨ζ, hζ, hζξ, hζη⟩

/-- Backward direction of `lmaIter_isCCC_iff`. -/
private theorem lmaIter_isCCC_mpr (M : CTM.{u}) {book α F : ZFSet.{u}} (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (lmaLambda M.carrier) (lmaNicePreorders M.carrier) book)
    (hα : α ∈ insert (lmaLambda M.carrier) (lmaLambda M.carrier))
    (hFN : F ∈ lmaNicePreorders M.carrier)
    (hPre : FSIsPreorder M.carrier α (lmaIterLe M.carrier book α) F)
    (hCCC : HasCCC M.carrier (lmaIterPoset M.carrier book hBookM hBookFunc α hα))
    (hAllCCC : ∀ (K : Set ZFSet.{u})
      (hK : IsGeneric (lmaIterPoset M.carrier book hBookM hBookFunc α hα) K),
      HasCCC (M.extend (lmaIterPoset M.carrier book hBookM hBookFunc α hα) hK).carrier
        (lmaStagePoset M hBookM hBookFunc hα hFN hPre hK)) :
    LMAIsCCC M.carrier α (lmaIterLe M.carrier book α) F := by
  let Pα := lmaIterPoset M.carrier book hBookM hBookFunc α hα
  have hαM : α ∈ M.carrier := by
    rcases ZFSet.mem_insert_iff.mp hα with rfl | h
    · exact lmaLambda_mem
    · exact TransitiveModel.trans lmaLambda_mem h
  have hαSub : α ⊆ lmaLambda M.carrier := by
    rcases ZFSet.mem_insert_iff.mp hα with rfl | h
    · exact fun _ h => h
    · exact fun γ hγ => isOrdinal_lmaLambda.isTransitive _ h hγ
  have hω1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hP2M : fsDomain M.carrier (lmaLambda M.carrier) ∈ M.carrier := fsDomain_mem lmaLambda_mem
  intro g hg p hpP ⟨hC1, hC2⟩
  obtain ⟨K, hK, hpK⟩ := exists_generic M Pα hpP
  let MK := (M.extend Pα hK).carrier
  let Q := lmaStagePoset M hBookM hBookFunc hα hFN hPre hK
  let A := fsEvalSet M.carrier g (genericSet Pα K)
  have hAM : A ∈ MK := lmaEvalSet_mem_ext (N := (M.extend Pα hK).carrier)
    (fun _ hx => subset_genericExtension Pα hK.toIsFilter.one_mem hx) hg
    (genericSet_mem_genericExtension Pα hK.toIsFilter)
  have hASub : A ⊆ Q.P := fun ξ hξ => (mem_fsEvalSet.mp hξ).1
  have hUnb : ∀ γ ∈ aleph1In M.carrier, ∃ ξ ∈ A, γ ∈ ξ := by
    intro γ hγ1
    let D := ZFSet.sep (fun r =>
        (∃ ξ ∈ aleph1In M.carrier, γ ∈ ξ ∧ FSInA Pα.P Pα.le g r ξ) ∨
        (∀ u ∈ Pα.P, ¬ (ZFSet.pair u r ∈ Pα.le ∧ ZFSet.pair u p ∈ Pα.le))) Pα.P
    have hDM : D ∈ M.carrier := by
      have hDomSub (a b : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => dom (ρ a) ⊆ ρ b) :=
        PureDelta0.ball_dom a (PureDelta0.mem 0 (b + 1))
      let inA : ℕ → ℕ | 0 => 2 | 1 => 3 | 2 => 4 | 3 => 1 | 4 => 0 | _ => 6
      have hRaw : PureDelta0 _ :=
        (PureDelta0.bex 4 ((PureDelta0.mem 7 0).and (pureDelta0_fsInA.reindex inA))).or
        (PureDelta0.ball 5 ((hDomSub 0 2).imp
          (((PureDelta0.pair_mem 0 1 3).and (PureDelta0.pair_mem 0 8 3)).not)))
      have hD1 := hRaw.toDefinable1 (M := M.carrier)
        [α, Pα.le, g, aleph1In M.carrier, fsDomain M.carrier (lmaLambda M.carrier), γ, p]
        (fun z hz => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl
          · exact hαM
          · exact Pα.le_mem
          · exact TransitiveModel.trans lmaCntFuns_mem hg
          · exact hω1M
          · exact hP2M
          · exact TransitiveModel.trans hω1M hγ1
          · exact TransitiveModel.trans Pα.P_mem hpP)
      have hgFunc' := ((TransitiveModel.mem_funsIn hω1M (cntSubsetsIn_mem hP2M)).mp hg).2
      have hDomIff : ∀ x, x ∈ Pα.P ↔ x ∈ fsDomain M.carrier (lmaLambda M.carrier) ∧ dom x ⊆ α :=
        fun x => mem_fsDomain_iff_dom_subset hαM lmaLambda_mem hαSub
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun r _ => by
        simp only [envCons_zero, envCons_succ, envOfList,
          List.getD_cons_zero, List.getD_cons_succ]
        refine or_congr (exists_congr fun ξ => and_congr_right fun hξ =>
          and_congr_right fun _ => ?_) (forall_congr' fun u => by rw [hDomIff, and_imp])
        have hgapp := pair_apply_mem (isFunction_of_isFunc hgFunc')
          ((dom_eq_of_isFunc hgFunc').symm ▸ hξ)
        simp only [FSInA, hDomIff, and_imp]
        exact forall_congr' fun q => imp_congr_right fun _ => imp_congr_right fun _ =>
          imp_congr_right fun _ => exists_congr fun r' =>
          ⟨fun ⟨hrP, hrD, hrq, S, _, hgS, t, ht, htP, htD, hrt⟩ =>
            ⟨⟨hrP, hrD⟩, hrq, t, ((isFunction_of_isFunc hgFunc').2 _ S _ hgS hgapp) ▸ ht,
              ⟨htP, htD⟩, hrt⟩,
           fun ⟨⟨hrP, hrD⟩, hrq, t, ht, ⟨htP, htD⟩, hrt⟩ =>
            ⟨hrP, hrD, hrq, apply g ξ, mem_ran.mpr ⟨_, hgapp⟩, hgapp, t, ht, htP, htD, hrt⟩⟩)
        Pα.P_mem
    have hDDense : Pα.IsDense D := by
      intro w hw
      by_cases hComp : ∃ q ∈ Pα.P, ZFSet.pair q w ∈ Pα.le ∧ ZFSet.pair q p ∈ Pα.le
      · obtain ⟨q, hqP, hqw, hqp⟩ := hComp
        obtain ⟨r, hrP, hrq, ξ, hξ1, hγξ, hInA⟩ := hC1 γ hγ1 q hqP hqp
        exact ⟨r, ZFSet.mem_sep.mpr ⟨hrP, Or.inl ⟨ξ, hξ1, hγξ, hInA⟩⟩, Pα.le_trans hrq hqw⟩
      · exact ⟨w, ZFSet.mem_sep.mpr ⟨hw, Or.inr fun u hu ⟨h1, h2⟩ => hComp ⟨u, hu, h1, h2⟩⟩,
          Pα.le_refl w hw⟩
    obtain ⟨r, hrK, hrD⟩ := hK.meets_dense D hDM hDDense
    rcases (ZFSet.mem_sep.mp hrD).2 with ⟨ξ, hξ1, hγξ, hInA⟩ | hIncomp
    · exact ⟨ξ, (lmaInA_iff_forall_generic M hBookM hBookFunc hα hg
        (hK.toIsFilter.subset hrK) hξ1).mp hInA K hK hrK, hγξ⟩
    · obtain ⟨u, huK, hur, hup⟩ := hK.toIsFilter.directed hrK hpK
      exact (hIncomp u (hK.toIsFilter.subset huK) ⟨hur, hup⟩).elim
  have hAnti : Q.IsAntichain A := by
    refine ⟨hASub, fun ξ hξA η hηA hne ⟨ζ, hζ1, hζξ, hζη⟩ => ?_⟩
    obtain ⟨hξ1, t₁, ht₁g, ht₁G⟩ := mem_fsEvalSet.mp hξA
    obtain ⟨hη1, t₂, ht₂g, ht₂G⟩ := mem_fsEvalSet.mp hηA
    obtain ⟨_, _, t₃, ht₃F, ht₃G⟩ := mem_fsEvalRel.mp hζξ
    obtain ⟨_, _, t₄, ht₄F, ht₄G⟩ := mem_fsEvalRel.mp hζη
    have ht₁K := (mem_genericSet hK.toIsFilter.subset).mp ht₁G
    have ht₂K := (mem_genericSet hK.toIsFilter.subset).mp ht₂G
    have ht₃K := (mem_genericSet hK.toIsFilter.subset).mp ht₃G
    have ht₄K := (mem_genericSet hK.toIsFilter.subset).mp ht₄G
    obtain ⟨u₁, hu₁K, hu₁p, hu₁t₁⟩ := hK.toIsFilter.directed hpK ht₁K
    obtain ⟨u₂, hu₂K, hu₂u₁, hu₂t₂⟩ := hK.toIsFilter.directed hu₁K ht₂K
    obtain ⟨u₃, hu₃K, hu₃u₂, hu₃t₃⟩ := hK.toIsFilter.directed hu₂K ht₃K
    obtain ⟨r, hrK, hru₃, hrt₄⟩ := hK.toIsFilter.directed hu₃K ht₄K
    have hrP := hK.toIsFilter.subset hrK
    have hrp : Pα.Le r p := Pα.le_trans hru₃ (Pα.le_trans hu₃u₂ (Pα.le_trans hu₂u₁ hu₁p))
    have hrt₁ : Pα.Le r t₁ := Pα.le_trans hru₃ (Pα.le_trans hu₃u₂ (Pα.le_trans hu₂u₁ hu₁t₁))
    have hrt₂ : Pα.Le r t₂ := Pα.le_trans hru₃ (Pα.le_trans hu₃u₂ hu₂t₂)
    have hrt₃ : Pα.Le r t₃ := Pα.le_trans hru₃ hu₃t₃
    exact hC2 ξ hξ1 η hη1 hne r hrP hrp
      (fun w hw hwr => ⟨w, hw, Pα.le_refl w hw, t₁, ht₁g, hK.toIsFilter.subset ht₁K,
        Pα.le_trans hwr hrt₁⟩)
      (fun w hw hwr => ⟨w, hw, Pα.le_refl w hw, t₂, ht₂g, hK.toIsFilter.subset ht₂K,
        Pα.le_trans hwr hrt₂⟩)
      r hrP (Pα.le_refl r hrP) ζ hζ1
      ⟨fun w hw hwr => ⟨w, hw, Pα.le_refl w hw, t₃, ht₃F, hK.toIsFilter.subset ht₃K,
         Pα.le_trans hwr hrt₃⟩,
       fun w hw hwr => ⟨w, hw, Pα.le_refl w hw, t₄, ht₄F, hK.toIsFilter.subset ht₄K,
         Pα.le_trans hwr hrt₄⟩⟩
  exact (unbounded_aleph1_iff_not_isCountableIn_ext M Pα hCCC hK hAM hASub).mp hUnb
    (hAllCCC K hK A hAM hAnti)

/-- Semantic characterization of `LMAIsCCC` at a ccc stage `α ≤ ω₂^M` where `FSIsPreorder` holds:
`LMAIsCCC` holds iff every generic evaluation `lmaStagePoset` has the ccc in `M[K]`. -/
private theorem lmaIter_isCCC_iff (M : CTM.{u}) {book α F : ZFSet.{u}} (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (lmaLambda M.carrier) (lmaNicePreorders M.carrier) book)
    (hα : α ∈ insert (lmaLambda M.carrier) (lmaLambda M.carrier))
    (hFN : F ∈ lmaNicePreorders M.carrier)
    (hPre : FSIsPreorder M.carrier α (lmaIterLe M.carrier book α) F)
    (hCCC : HasCCC M.carrier (lmaIterPoset M.carrier book hBookM hBookFunc α hα)) :
    LMAIsCCC M.carrier α (lmaIterLe M.carrier book α) F ↔
      ∀ (K : Set ZFSet.{u})
        (hK : IsGeneric (lmaIterPoset M.carrier book hBookM hBookFunc α hα) K),
        HasCCC (M.extend (lmaIterPoset M.carrier book hBookM hBookFunc α hα) hK).carrier
          (lmaStagePoset M hBookM hBookFunc hα hFN hPre hK) :=
  ⟨lmaIter_isCCC_mp M hBookM hBookFunc hα hFN hPre hCCC,
   lmaIter_isCCC_mpr M hBookM hBookFunc hα hFN hPre hCCC⟩

/-- Base case `α = ∅` of CCC preservation: `P_∅ = {∅}` is countable, hence ccc. -/
private theorem lmaIter_hasCCC_zero {book : ZFSet.{u}} (hBookM : book ∈ M)
    (hBookFunc : ZFSet.IsFunc (lmaLambda M) (lmaNicePreorders M) book) :
    HasCCC M (lmaIterPoset M book hBookM hBookFunc ∅
      (ZFSet.mem_insert_of_mem _ (omega_subset_lmaLambda (zfNat_mem_omega 0)))) := by
  intro A hAM hAnti
  have hSub : A ⊆ {∅} := fun p hp => by
    have hp0 := (mem_fsDomain (TransitiveModel.empty_mem M)).mp (hAnti.1 hp)
    have hEq : p = ∅ := by
      ext z; simp only [ZFSet.notMem_empty, iff_false]
      intro hz; obtain ⟨γ, hγ, _⟩ := ZFSet.mem_prod.mp (hp0.2.1 hz)
      exact ZFSet.notMem_empty γ hγ
    exact ZFSet.mem_singleton.mpr hEq
  exact isCountableIn_of_subset hAM
    (TransitiveModel.singleton_mem (TransitiveModel.empty_mem M)) hSub
    (isCountableIn_singleton (TransitiveModel.empty_mem M))

/-- Amalgamation at a successor stage `insert β β`: given `p₁, p₂ ∈ P_{β+1}` with `β ∈ dom p₁`,
`β ∈ dom p₂`, and `u ∈ P_β` below `restrict p₁ β` and `restrict p₂ β`, `insert (pair β ζ) u`
extends both `p₁` and `p₂` whenever either `¬ LMAStageGood` at `β` (for any `ζ ∈ ω₁^M`) or
`LMAStageGood` holds and `u` forces `ζ ≤ p₁(β)` and `ζ ≤ p₂(β)`. -/
private theorem lmaIter_succ_amalgamate {book β p₁ p₂ u ζ : ZFSet.{u}}
    (hβ2 : β ∈ lmaLambda M)
    (hp₁ : p₁ ∈ fsDomain M (insert β β)) (hp₂ : p₂ ∈ fsDomain M (insert β β))
    (hβp₁ : β ∈ dom p₁) (hβp₂ : β ∈ dom p₂) (hu : u ∈ fsDomain M β) (hζ : ζ ∈ aleph1In M)
    (hu₁ : ZFSet.pair u (restrict p₁ β) ∈ lmaIterLe M book β)
    (hu₂ : ZFSet.pair u (restrict p₂ β) ∈ lmaIterLe M book β)
    (hAtβ : LMAStageGood M β (lmaIterLe M book β) (apply book β) →
      FSNameMem (fsDomain M β) (lmaIterLe M book β) (apply book β) u ζ (apply p₁ β) ∧
      FSNameMem (fsDomain M β) (lmaIterLe M book β) (apply book β) u ζ (apply p₂ β)) :
    let r := insert (ZFSet.pair β ζ) u
    r ∈ fsDomain M (insert β β) ∧
      ZFSet.pair r p₁ ∈ lmaIterLe M book (insert β β) ∧
      ZFSet.pair r p₂ ∈ lmaIterLe M book (insert β β) := by
  have hω2M : lmaLambda M ∈ M := lmaLambda_mem
  have hω2Ord : ZFSet.IsOrdinal (lmaLambda M) := isOrdinal_lmaLambda
  have hβM : β ∈ M := TransitiveModel.trans hω2M hβ2
  have hInsM : insert β β ∈ M := TransitiveModel.insert_mem hβM hβM
  have hβSub : β ⊆ lmaLambda M := fun γ hγ => hω2Ord.isTransitive _ hβ2 hγ
  have hInsSub : insert β β ⊆ lmaLambda M := fun γ hγ => by
    rcases ZFSet.mem_insert_iff.mp hγ with rfl | h
    · exact hβ2
    · exact hβSub h
  have hβSubIns : β ⊆ insert β β := fun γ hγ => ZFSet.mem_insert_of_mem _ hγ
  have hβOrd : ZFSet.IsOrdinal β := hω2Ord.mem hβ2
  obtain ⟨huM, huSub, huFn, huFin⟩ := (mem_fsDomain hβM).mp hu
  let r := insert (ZFSet.pair β ζ) u
  have hrM : r ∈ M := TransitiveModel.insert_mem
    (TransitiveModel.pair_mem hβM (TransitiveModel.trans aleph1In_mem hζ)) huM
  have hrSub : r ⊆ ZFSet.prod (insert β β) (aleph1In M) := fun z hz => by
    rcases ZFSet.mem_insert_iff.mp hz with rfl | hzu
    · exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert _ _, hζ⟩
    · obtain ⟨γ, hγ, ξ, hξ, rfl⟩ := ZFSet.mem_prod.mp (huSub hzu)
      exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert_of_mem _ hγ, hξ⟩
  have hrFn : IsFunction r := by
    refine ⟨fun z hz => by
      obtain ⟨γ, _, ξ, _, rfl⟩ := ZFSet.mem_prod.mp (hrSub hz); exact ⟨γ, ξ, rfl⟩,
      fun γ ξ₁ ξ₂ h1 h2 => ?_⟩
    rcases ZFSet.mem_insert_iff.mp h1 with h1' | h1u <;>
      rcases ZFSet.mem_insert_iff.mp h2 with h2' | h2u
    · exact (ZFSet.pair_inj.mp (h1'.trans h2'.symm)).2
    · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp h1'
      exact (ZFSet.mem_irrefl γ (ZFSet.pair_mem_prod.mp (huSub h2u)).1).elim
    · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp h2'
      exact (ZFSet.mem_irrefl γ (ZFSet.pair_mem_prod.mp (huSub h1u)).1).elim
    · exact huFn.2 γ ξ₁ ξ₂ h1u h2u
  have hdomR : dom r = insert β (dom u) := by
    ext γ; simp only [mem_dom, ZFSet.mem_insert_iff]
    constructor
    · rintro ⟨ξ, hγξ⟩
      rcases ZFSet.mem_insert_iff.mp hγξ with hEq | hzu
      · exact Or.inl (ZFSet.pair_inj.mp hEq).1
      · exact Or.inr ⟨ξ, hzu⟩
    · rintro (rfl | ⟨ξ, hzu⟩)
      · exact ⟨ζ, ZFSet.mem_insert _ _⟩
      · exact ⟨ξ, ZFSet.mem_insert_of_mem _ hzu⟩
  have hrDom : r ∈ fsDomain M (insert β β) :=
    (mem_fsDomain hInsM).mpr ⟨hrM, hrSub, hrFn, hdomR ▸ isFiniteIn_insert hβM (dom_mem huM) huFin⟩
  have hRestrR : restrict r β = u := by
    ext z; constructor
    · intro hz; obtain ⟨hzr, γ, hγβ, ξ, rfl⟩ := mem_restrict.mp hz
      rcases ZFSet.mem_insert_iff.mp hzr with hEq | hzu
      · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp hEq; exact (ZFSet.mem_irrefl γ hγβ).elim
      · exact hzu
    · intro hzu; obtain ⟨γ, hγβ, ξ, _, rfl⟩ := ZFSet.mem_prod.mp (huSub hzu)
      exact mem_restrict.mpr ⟨ZFSet.mem_insert_of_mem _ hzu, γ, hγβ, ξ, rfl⟩
  have hAppRβ : apply r β = ζ := apply_eq_of_mem hrFn (ZFSet.mem_insert _ _)
  have hLe : ∀ p, p ∈ fsDomain M (insert β β) → β ∈ dom p →
      ZFSet.pair u (restrict p β) ∈ lmaIterLe M book β →
      (LMAStageGood M β (lmaIterLe M book β) (apply book β) →
        FSNameMem (fsDomain M β) (lmaIterLe M book β) (apply book β) u ζ (apply p β)) →
      ZFSet.pair r p ∈ lmaIterLe M book (insert β β) := by
    intro p hp _ hup hβMem
    rw [mem_lmaIterLe_iff hInsSub hInsM]
    obtain ⟨_, _, hdomu, hCondu⟩ := (mem_lmaIterLe_iff hβSub hβM).mp hup
    have hpFn := ((mem_fsDomain hInsM).mp hp).2.2.1
    refine ⟨hrDom, hp, fun γ hγ => ?_, fun γ hγ hGood => ?_⟩
    · have hγIns := ((mem_fsDomain_iff_dom_subset hInsM hω2M hInsSub).mp hp).2 hγ
      rw [hdomR, ZFSet.mem_insert_iff]
      rcases ZFSet.mem_insert_iff.mp hγIns with rfl | hγβ
      · exact Or.inl rfl
      · exact Or.inr (hdomu (dom_restrict ▸ ZFSet.mem_inter.mpr ⟨hγ, hγβ⟩))
    · have hγIns := ((mem_fsDomain_iff_dom_subset hInsM hω2M hInsSub).mp hp).2 hγ
      rcases ZFSet.mem_insert_iff.mp hγIns with rfl | hγβ
      · rw [hRestrR, hAppRβ]; exact hβMem hGood
      · have hγSubβ : γ ⊆ β := fun δ hδ => hβOrd.isTransitive _ hγβ hδ
        have hγrp : γ ∈ dom (restrict p β) := dom_restrict ▸ ZFSet.mem_inter.mpr ⟨hγ, hγβ⟩
        have hγu : γ ∈ dom u := hdomu hγrp
        rw [← restrict_restrict_of_subset hγSubβ, hRestrR,
          ← apply_restrict hrFn (hdomR ▸ ZFSet.mem_insert_of_mem _ hγu) hγβ, hRestrR,
          ← apply_restrict hpFn hγ hγβ]
        exact hCondu γ hγrp hGood
  exact ⟨hrDom, hLe p₁ hp₁ hβp₁ hu₁ (fun h => (hAtβ h).1),
    hLe p₂ hp₂ hβp₂ hu₂ (fun h => (hAtβ h).2)⟩

/-- Boundedness of the stage-`β` antichain index set `I_K` in any `M`-generic extension `M[K]`. -/
private theorem lmaIter_succ_good_bounded (M : CTM.{u}) {book β A₁ e f : ZFSet.{u}}
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (lmaLambda M.carrier) (lmaNicePreorders M.carrier) book)
    (hβ2 : β ∈ lmaLambda M.carrier)
    (hβIns : insert β β ∈ insert (lmaLambda M.carrier) (lmaLambda M.carrier))
    (hCCCβ : HasCCC M.carrier (lmaIterPoset M.carrier book hBookM hBookFunc β
      (ZFSet.mem_insert_of_mem _ hβ2)))
    (hGood : LMAStageGood M.carrier β (lmaIterLe M.carrier book β) (apply book β))
    (hA₁M : A₁ ∈ M.carrier)
    (hA₁Anti : (lmaIterPoset M.carrier book hBookM hBookFunc (insert β β) hβIns).IsAntichain A₁)
    (hA₁Dom : ∀ p ∈ A₁, β ∈ dom p)
    (heM : e ∈ M.carrier) (heInj : IsInjection (aleph1In M.carrier) A₁ e)
    (hfM : f ∈ M.carrier)
    (hfPair : ∀ ξ ∈ aleph1In M.carrier, ∀ q, ZFSet.pair ξ q ∈ f ↔ q = restrict (apply e ξ) β)
    (K : Set ZFSet.{u})
    (hK : IsGeneric (lmaIterPoset M.carrier book hBookM hBookFunc β
      (ZFSet.mem_insert_of_mem _ hβ2)) K) :
    ∃ γ ∈ aleph1In M.carrier, ∀ ξ ∈ aleph1In M.carrier, γ ∈ ξ →
      restrict (apply e ξ) β ∉ K := by
  let Pβ := lmaIterPoset M.carrier book hBookM hBookFunc β (ZFSet.mem_insert_of_mem _ hβ2)
  have hω1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hβM : β ∈ M.carrier := TransitiveModel.trans lmaLambda_mem hβ2
  have hInsM : insert β β ∈ M.carrier := TransitiveModel.insert_mem hβM hβM
  have hFβN : apply book β ∈ lmaNicePreorders M.carrier :=
    (ZFSet.pair_mem_prod.mp (hBookFunc.1 (pair_apply_mem (isFunction_of_isFunc hBookFunc)
      ((dom_eq_of_isFunc hBookFunc).symm ▸ hβ2)))).2
  let MK := (M.extend Pβ hK).carrier
  let Q := lmaStagePoset M hBookM hBookFunc (ZFSet.mem_insert_of_mem _ hβ2) hFβN hGood.1 hK
  have hQCCC : HasCCC MK Q := (lmaIter_isCCC_iff M hBookM hBookFunc (ZFSet.mem_insert_of_mem _ hβ2)
    hFβN hGood.1 hCCCβ).mp hGood.2 K hK
  let GSet := genericSet Pβ K
  have hGSetM : GSet ∈ MK := genericSet_mem_genericExtension Pβ hK.toIsFilter
  let IK := ZFSet.sep (fun ξ => ∃ q ∈ GSet, ZFSet.pair ξ q ∈ f) (aleph1In M.carrier)
  have hIKM : IK ∈ MK := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ∃ q ∈ ρ 1, ZFSet.pair (ρ 0) q ∈ ρ 2) :=
      PureDelta0.bex 1 (PureDelta0.pair_mem 1 0 3)
    have hD1 := hRaw.toDefinable1 (M := MK) [GSet, f] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl
      · exact hGSetM
      · exact subset_genericExtension Pβ hK.toIsFilter.one_mem hfM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ])
      (subset_genericExtension Pβ hK.toIsFilter.one_mem hω1M)
  have hMemIK : ∀ ξ, ξ ∈ IK ↔ ξ ∈ aleph1In M.carrier ∧ restrict (apply e ξ) β ∈ K := by
    intro ξ; simp only [IK, ZFSet.mem_sep]
    refine and_congr_right fun hξ => ?_
    exact ⟨fun ⟨q, hqG, hξq⟩ => ((hfPair ξ hξ q).mp hξq) ▸
        (mem_genericSet hK.toIsFilter.subset).mp hqG,
      fun hK' => ⟨restrict (apply e ξ) β, (mem_genericSet hK.toIsFilter.subset).mpr hK',
        (hfPair ξ hξ _).mpr rfl⟩⟩
  let proj := ZFSet.sep (fun pr => ∃ ξ ∈ IK, ∃ η ∈ aleph1In M.carrier, pr = ZFSet.pair ξ η ∧
      ∃ p ∈ A₁, ZFSet.pair ξ p ∈ e ∧ ZFSet.pair β η ∈ p) (ZFSet.prod IK (aleph1In M.carrier))
  have hProjM : proj ∈ MK := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ ξ ∈ ρ 1, ∃ η ∈ ρ 2, ρ 0 = ZFSet.pair ξ η ∧
          ∃ p ∈ ρ 3, ZFSet.pair ξ p ∈ ρ 4 ∧ ZFSet.pair (ρ 5) η ∈ p) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex 5 ((PureDelta0.pair_mem 2 0 7).and (PureDelta0.pair_mem 8 1 0)))))
    have hD1 := hRaw.toDefinable1 (M := MK)
      [IK, aleph1In M.carrier, A₁, e, β] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl
        · exact hIKM
        · exact subset_genericExtension Pβ hK.toIsFilter.one_mem hω1M
        · exact subset_genericExtension Pβ hK.toIsFilter.one_mem hA₁M
        · exact subset_genericExtension Pβ hK.toIsFilter.one_mem heM
        · exact subset_genericExtension Pβ hK.toIsFilter.one_mem hβM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.prod_mem hIKM (subset_genericExtension Pβ hK.toIsFilter.one_mem hω1M))
  have hNoComp : ∀ ξ₁ ∈ IK, ∀ ξ₂ ∈ IK, ξ₁ ≠ ξ₂ →
      ¬ Q.Compat (apply (apply e ξ₁) β) (apply (apply e ξ₂) β) := by
    intro ξ₁ hξ₁ ξ₂ hξ₂ hne ⟨ζ, hζ1, hζ1', hζ2'⟩
    obtain ⟨hξ₁1, hr₁K⟩ := (hMemIK ξ₁).mp hξ₁
    obtain ⟨hξ₂1, hr₂K⟩ := (hMemIK ξ₂).mp hξ₂
    obtain ⟨_, _, t₁, ht₁F, ht₁G⟩ := mem_fsEvalRel.mp hζ1'
    obtain ⟨_, _, t₂, ht₂F, ht₂G⟩ := mem_fsEvalRel.mp hζ2'
    have ht₁K := (mem_genericSet hK.toIsFilter.subset).mp ht₁G
    have ht₂K := (mem_genericSet hK.toIsFilter.subset).mp ht₂G
    obtain ⟨u₁, hu₁K, hu₁r₁, hu₁r₂⟩ := hK.toIsFilter.directed hr₁K hr₂K
    obtain ⟨u₂, hu₂K, hu₂u₁, hu₂t₁⟩ := hK.toIsFilter.directed hu₁K ht₁K
    obtain ⟨u, huK, huu₂, hut₂⟩ := hK.toIsFilter.directed hu₂K ht₂K
    have huP := hK.toIsFilter.subset huK
    have hur₁ := Pβ.le_trans huu₂ (Pβ.le_trans hu₂u₁ hu₁r₁)
    have hur₂ := Pβ.le_trans huu₂ (Pβ.le_trans hu₂u₁ hu₁r₂)
    have hut₁ := Pβ.le_trans huu₂ hu₂t₁
    have hξ₁e := pair_apply_mem (isFunction_of_isFunc heInj.1)
      ((dom_eq_of_isFunc heInj.1).symm ▸ hξ₁1)
    have hξ₂e := pair_apply_mem (isFunction_of_isFunc heInj.1)
      ((dom_eq_of_isFunc heInj.1).symm ▸ hξ₂1)
    have hp₁A : apply e ξ₁ ∈ A₁ := (ZFSet.pair_mem_prod.mp (heInj.1.1 hξ₁e)).2
    have hp₂A : apply e ξ₂ ∈ A₁ := (ZFSet.pair_mem_prod.mp (heInj.1.1 hξ₂e)).2
    obtain ⟨hrDom, hr1, hr2⟩ := lmaIter_succ_amalgamate hβ2 (hA₁Anti.1 hp₁A) (hA₁Anti.1 hp₂A)
      (hA₁Dom _ hp₁A) (hA₁Dom _ hp₂A) huP hζ1 hur₁ hur₂ fun _ =>
      ⟨fun w hw hwu => ⟨w, hw, Pβ.le_refl w hw, t₁, ht₁F, hK.toIsFilter.subset ht₁K,
         Pβ.le_trans hwu hut₁⟩,
       fun w hw hwu => ⟨w, hw, Pβ.le_refl w hw, t₂, ht₂F, hK.toIsFilter.subset ht₂K,
         Pβ.le_trans hwu hut₂⟩⟩
    have hpNe : apply e ξ₁ ≠ apply e ξ₂ := fun hEq =>
      hne (heInj.2 ξ₁ hξ₁1 ξ₂ hξ₂1 (apply e ξ₁) hp₁A hξ₁e (hEq ▸ hξ₂e))
    exact hA₁Anti.2 _ hp₁A _ hp₂A hpNe ⟨_, hrDom, hr1, hr2⟩
  let BK := ran proj
  have hBKM : BK ∈ MK := ran_mem hProjM
  have hProjPair : ∀ ξ η, ZFSet.pair ξ η ∈ proj ↔ ξ ∈ IK ∧ η = apply (apply e ξ) β := by
    intro ξ η; simp only [proj, ZFSet.mem_sep, ZFSet.pair_mem_prod]
    constructor
    · rintro ⟨_, ξ', hξ'IK, η', _, hpq, p, hpA, hξ'p, hβη⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq
      have hξ1 := ((hMemIK ξ).mp hξ'IK).1
      have hpEq : p = apply e ξ := (isFunction_of_isFunc heInj.1).2 ξ p _ hξ'p
        (pair_apply_mem (isFunction_of_isFunc heInj.1) ((dom_eq_of_isFunc heInj.1).symm ▸ hξ1))
      subst hpEq
      exact ⟨hξ'IK, (apply_eq_of_mem ((mem_fsDomain hInsM).mp (hA₁Anti.1 hpA)).2.2.1 hβη).symm⟩
    · rintro ⟨hξIK, rfl⟩
      have hξ1 := ((hMemIK ξ).mp hξIK).1
      have hξp := pair_apply_mem (isFunction_of_isFunc heInj.1)
        ((dom_eq_of_isFunc heInj.1).symm ▸ hξ1)
      have hpA : apply e ξ ∈ A₁ := (ZFSet.pair_mem_prod.mp (heInj.1.1 hξp)).2
      have hβη := pair_apply_mem ((mem_fsDomain hInsM).mp (hA₁Anti.1 hpA)).2.2.1 (hA₁Dom _ hpA)
      have hη1 := (ZFSet.pair_mem_prod.mp
        (((mem_fsDomain hInsM).mp (hA₁Anti.1 hpA)).2.1 hβη)).2
      exact ⟨⟨hξIK, hη1⟩, ξ, hξIK, _, hη1, rfl, apply e ξ, hpA, hξp, hβη⟩
  have hProjInj : IsInjection IK BK proj := by
    refine ⟨⟨fun pr hpr => by
      obtain ⟨ξ, _, η, _, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.sep_subset hpr)
      exact ZFSet.pair_mem_prod.mpr ⟨((hProjPair ξ η).mp hpr).1, mem_ran.mpr ⟨ξ, hpr⟩⟩,
      fun ξ hξIK => ⟨apply (apply e ξ) β, (hProjPair ξ _).mpr ⟨hξIK, rfl⟩,
        fun η' hη' => ((hProjPair ξ η').mp hη').2⟩⟩, fun ξ₁ _ ξ₂ _ η _ h1 h2 => ?_⟩
    obtain ⟨hξ₁IK, rfl⟩ := (hProjPair ξ₁ η).mp h1
    obtain ⟨hξ₂IK, hEq⟩ := (hProjPair ξ₂ _).mp h2
    by_contra hne
    have hη1 : apply (apply e ξ₁) β ∈ aleph1In M.carrier :=
      (ZFSet.pair_mem_prod.mp (ZFSet.sep_subset h1)).2
    exact hNoComp ξ₁ hξ₁IK ξ₂ hξ₂IK hne
      ⟨apply (apply e ξ₁) β, hη1, Q.le_refl _ hη1, hEq ▸ Q.le_refl _ hη1⟩
  have hBKAnti : Q.IsAntichain BK := by
    refine ⟨fun η hη => by
      obtain ⟨ξ, hξη⟩ := mem_ran.mp hη
      exact (ZFSet.pair_mem_prod.mp (ZFSet.sep_subset hξη)).2,
      fun η₁ hη₁ η₂ hη₂ hne => ?_⟩
    obtain ⟨ξ₁, h1⟩ := mem_ran.mp hη₁; obtain ⟨ξ₂, h2⟩ := mem_ran.mp hη₂
    obtain ⟨hξ₁IK, rfl⟩ := (hProjPair ξ₁ η₁).mp h1
    obtain ⟨hξ₂IK, rfl⟩ := (hProjPair ξ₂ η₂).mp h2
    exact hNoComp ξ₁ hξ₁IK ξ₂ hξ₂IK (fun hEq => hne (hEq ▸ rfl))
  have hIKCnt : IsCountableIn MK IK :=
    isCountableIn_of_hasInjectionIn hIKM hBKM ⟨proj, hProjM, hProjInj⟩ (hQCCC BK hBKM hBKAnti)
  have hNotUnb : ¬ ∀ γ ∈ aleph1In M.carrier, ∃ ξ ∈ IK, γ ∈ ξ := fun hU =>
    (unbounded_aleph1_iff_not_isCountableIn_ext M Pβ hCCCβ hK hIKM
      (fun ξ hξ => ((hMemIK ξ).mp hξ).1)).mp hU hIKCnt
  push Not at hNotUnb
  obtain ⟨γ, hγ1, hNo⟩ := hNotUnb
  exact ⟨γ, hγ1, fun ξ hξ1 hγξ hInK => hNo ξ ((hMemIK ξ).mpr ⟨hξ1, hInK⟩) hγξ⟩

/-- Build the witness map `C ↠ B ⊆ ω₁^M` and derive a contradiction from `hEDense` in
`lmaIter_hasCCC_succ_good`. -/
private theorem lmaIter_succ_good_contradict {book β A₁ e f E : ZFSet.{u}}
    (hBookM : book ∈ M) (hBookFunc : ZFSet.IsFunc (lmaLambda M) (lmaNicePreorders M) book)
    (hβ2 : β ∈ lmaLambda M)
    (hβIns : insert β β ∈ insert (lmaLambda M) (lmaLambda M))
    (hCCCβ : HasCCC M (lmaIterPoset M book hBookM hBookFunc β (ZFSet.mem_insert_of_mem _ hβ2)))
    (hA₁Anti : (lmaIterPoset M book hBookM hBookFunc (insert β β) hβIns).IsAntichain A₁)
    (heInj : IsInjection (aleph1In M) A₁ e) (hfM : f ∈ M)
    (hfPair : ∀ ξ ∈ aleph1In M, ∀ q, ZFSet.pair ξ q ∈ f ↔ q = restrict (apply e ξ) β)
    (hEM : E ∈ M)
    (hESub : E ⊆ (lmaIterPoset M book hBookM hBookFunc β (ZFSet.mem_insert_of_mem _ hβ2)).P)
    (hEProp : ∀ q ∈ E, ∃ γ ∈ aleph1In M, ∀ ξ ∈ aleph1In M, γ ∈ ξ →
      ∀ p' ∈ (lmaIterPoset M book hBookM hBookFunc β (ZFSet.mem_insert_of_mem _ hβ2)).P,
        ZFSet.pair ξ p' ∈ f →
        ∀ u ∈ (lmaIterPoset M book hBookM hBookFunc β (ZFSet.mem_insert_of_mem _ hβ2)).P,
          ¬ (ZFSet.pair u q ∈ lmaIterLe M book β ∧ ZFSet.pair u p' ∈ lmaIterLe M book β))
    (hEDense : (lmaIterPoset M book hBookM hBookFunc β (ZFSet.mem_insert_of_mem _ hβ2)).IsDense E) :
    False := by
  let Pβ := lmaIterPoset M book hBookM hBookFunc β (ZFSet.mem_insert_of_mem _ hβ2)
  have hω1M : aleph1In M ∈ M := aleph1In_mem
  have hβM : β ∈ M := TransitiveModel.trans lmaLambda_mem hβ2
  have hInsM : insert β β ∈ M := TransitiveModel.insert_mem hβM hβM
  have hβSubIns : β ⊆ insert β β := fun γ hγ => ZFSet.mem_insert_of_mem _ hγ
  obtain ⟨C, hCAnt, hCSubE, hCMax⟩ := exists_max_antichain_in_subset Pβ hEM hESub
  obtain ⟨hCM, hCAnti⟩ := (mem_antichainsIn (M := M) (poset := Pβ)).mp hCAnt
  have hCCnt : IsCountableIn M C := hCCCβ C hCM hCAnti
  let wit := ZFSet.sep (fun pr => ∃ q ∈ C, ∃ γ ∈ aleph1In M, pr = ZFSet.pair q γ ∧
      (∀ ξ ∈ aleph1In M, γ ∈ ξ → ∀ p' ∈ Pβ.P, ZFSet.pair ξ p' ∈ f →
        ∀ u ∈ Pβ.P, ¬ (ZFSet.pair u q ∈ Pβ.le ∧ ZFSet.pair u p' ∈ Pβ.le)) ∧
      ∀ γ' ∈ γ, ∃ ξ ∈ aleph1In M, γ' ∈ ξ ∧ ∃ p' ∈ Pβ.P, ZFSet.pair ξ p' ∈ f ∧
        ∃ u ∈ Pβ.P, ZFSet.pair u q ∈ Pβ.le ∧ ZFSet.pair u p' ∈ Pβ.le)
    (ZFSet.prod C (aleph1In M))
  have hWitM : wit ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ q ∈ ρ 1, ∃ γ ∈ ρ 2, ρ 0 = ZFSet.pair q γ ∧
          (∀ ξ ∈ ρ 2, γ ∈ ξ → ∀ p' ∈ ρ 3, ZFSet.pair ξ p' ∈ ρ 4 →
            ∀ u ∈ ρ 3, ¬ (ZFSet.pair u q ∈ ρ 5 ∧ ZFSet.pair u p' ∈ ρ 5)) ∧
          ∀ γ' ∈ γ, ∃ ξ ∈ ρ 2, γ' ∈ ξ ∧ ∃ p' ∈ ρ 3, ZFSet.pair ξ p' ∈ ρ 4 ∧
            ∃ u ∈ ρ 3, ZFSet.pair u q ∈ ρ 5 ∧ ZFSet.pair u p' ∈ ρ 5) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        ((PureDelta0.ball 4 ((PureDelta0.mem 1 0).imp (PureDelta0.ball 6
          ((PureDelta0.pair_mem 1 0 8).imp (PureDelta0.ball 7
            (((PureDelta0.pair_mem 0 4 10).and (PureDelta0.pair_mem 0 1 10)).not)))))).and
         (PureDelta0.ball 0 (PureDelta0.bex 5 ((PureDelta0.mem 1 0).and (PureDelta0.bex 7
          ((PureDelta0.pair_mem 1 0 9).and (PureDelta0.bex 8
            ((PureDelta0.pair_mem 0 5 11).and (PureDelta0.pair_mem 0 1 11)))))))))))
    have hD1 := hRaw.toDefinable1 (M := M) [C, aleph1In M, Pβ.P, f, Pβ.le] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl
      · exact hCM
      · exact hω1M
      · exact Pβ.P_mem
      · exact hfM
      · exact Pβ.le_mem)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem hCM hω1M)
  let B := ran wit
  have hBM : B ∈ M := ran_mem hWitM
  have hWitFunc : ZFSet.IsFunc C B wit := by
    refine ⟨fun pr hpr => by
      obtain ⟨q, hq, γ, _, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.sep_subset hpr)
      exact ZFSet.pair_mem_prod.mpr ⟨hq, mem_ran.mpr ⟨q, hpr⟩⟩, fun q hqC => ?_⟩
    obtain ⟨γ₀, hγ₀1, hγ₀⟩ := hEProp q (hCSubE hqC)
    let S : Set Ordinal.{u} := { o | ∃ γ ∈ aleph1In M, o = γ.rank ∧
      ∀ ξ ∈ aleph1In M, γ ∈ ξ → ∀ p' ∈ Pβ.P, ZFSet.pair ξ p' ∈ f →
        ∀ u ∈ Pβ.P, ¬ (ZFSet.pair u q ∈ Pβ.le ∧ ZFSet.pair u p' ∈ Pβ.le) }
    have hSne : S.Nonempty := ⟨γ₀.rank, γ₀, hγ₀1, rfl, hγ₀⟩
    obtain ⟨γ, hγ1, hγr, hγP⟩ := WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S hSne
    have hMin : ∀ γ' ∈ γ, ∃ ξ ∈ aleph1In M, γ' ∈ ξ ∧ ∃ p' ∈ Pβ.P, ZFSet.pair ξ p' ∈ f ∧
        ∃ u ∈ Pβ.P, ZFSet.pair u q ∈ Pβ.le ∧ ZFSet.pair u p' ∈ Pβ.le := by
      intro γ' hγ'
      by_contra hNo; push Not at hNo
      have hγ'1 : γ' ∈ aleph1In M := isOrdinal_aleph1In.isTransitive _ hγ1 hγ'
      have hLt : γ'.rank < γ.rank := ZFSet.rank_lt_of_mem hγ'
      exact WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) S
        (show γ'.rank ∈ S from ⟨γ', hγ'1, rfl, fun ξ hξ1 hγ'ξ p' hp' hξp' u hu ⟨h1, h2⟩ =>
          hNo ξ hξ1 hγ'ξ p' hp' hξp' u hu h1 h2⟩) (hγr ▸ hLt)
    refine ⟨γ, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hqC, hγ1⟩,
      q, hqC, γ, hγ1, rfl, hγP, hMin⟩, fun γ₂ hγ₂ => ?_⟩
    obtain ⟨_, _, _, _, hγ₂1, hp, hγ₂P, hγ₂Min⟩ := ZFSet.mem_sep.mp hγ₂
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph1In.mem hγ₂1)
      (isOrdinal_aleph1In.mem hγ1) with hlt | heq | hgt
    · obtain ⟨ξ, hξ1, hlt', p', hp', hξp', u, hu, h1, h2⟩ := hMin γ₂ hlt
      exact (hγ₂P ξ hξ1 hlt' p' hp' hξp' u hu ⟨h1, h2⟩).elim
    · exact heq
    · obtain ⟨ξ, hξ1, hgt', p', hp', hξp', u, hu, h1, h2⟩ := hγ₂Min γ hgt
      exact (hγP ξ hξ1 hgt' p' hp' hξp' u hu ⟨h1, h2⟩).elim
  have hBCnt : IsCountableIn M B :=
    isCountableIn_of_hasSurjectionIn hBM hCM ⟨wit, hWitM, hWitFunc, fun γ hγB =>
      let ⟨q, hqγ⟩ := mem_ran.mp hγB
      ⟨q, (ZFSet.pair_mem_prod.mp (ZFSet.sep_subset hqγ)).1, hqγ⟩⟩ hCCnt
  have hBSub : B ⊆ aleph1In M := fun γ hγB => by
    obtain ⟨q, hqγ⟩ := mem_ran.mp hγB; exact (ZFSet.pair_mem_prod.mp (ZFSet.sep_subset hqγ)).2
  have hUCM : B ∪ ZFSet.sUnion B ∈ M :=
    TransitiveModel.union_mem hBM (TransitiveModel.sUnion_mem hBM)
  have hUCnt : IsCountableIn M (B ∪ ZFSet.sUnion B) :=
    isCountableIn_union hBM (TransitiveModel.sUnion_mem hBM) hBCnt
      (isCountableIn_sUnion_of_isCountableIn hBM hBCnt fun γ hγ =>
        isCountableIn_of_mem_aleph1In (hBSub hγ))
  have hEx : ∃ ξ ∈ aleph1In M, ξ ∉ B ∪ ZFSet.sUnion B := by
    by_contra hAll; push Not at hAll
    exact not_isCountableIn_aleph1In (M := M) (isCountableIn_of_subset hω1M hUCM hAll hUCnt)
  obtain ⟨ξ, hξ1, hξNot⟩ := hEx
  have hp'P : restrict (apply e ξ) β ∈ Pβ.P := restrict_mem_fsDomain hInsM hβM hβSubIns
    (hA₁Anti.1 (ZFSet.pair_mem_prod.mp (heInj.1.1
      (pair_apply_mem (isFunction_of_isFunc heInj.1) ((dom_eq_of_isFunc heInj.1).symm ▸ hξ1)))).2)
  obtain ⟨w, hwE, hwp'⟩ := hEDense _ hp'P
  obtain ⟨q, hqC, u, huP, huw, huq⟩ := hCMax w hwE
  obtain ⟨γ, hqγ, _⟩ := hWitFunc.2 q hqC
  obtain ⟨_, _, _, _, hγ1, hp, hγP, _⟩ := ZFSet.mem_sep.mp hqγ
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
  have hγB : γ ∈ B := mem_ran.mpr ⟨q, hqγ⟩
  have hγξ : γ ∈ ξ := by
    rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph1In.mem hγ1)
      (isOrdinal_aleph1In.mem hξ1) with hlt | rfl | hgt
    · exact hlt
    · exact (hξNot (ZFSet.mem_union.mpr (Or.inl hγB))).elim
    · exact (hξNot (ZFSet.mem_union.mpr (Or.inr (ZFSet.mem_sUnion.mpr ⟨γ, hγB, hgt⟩)))).elim
  exact hγP ξ hξ1 hγξ _ hp'P ((hfPair ξ hξ1 _).mpr rfl) u huP ⟨huq, Pβ.le_trans huw hwp'⟩

/-- Helper for `lmaIter_hasCCC_succ`: when `LMAStageGood` holds at `β` and `P_β` is ccc, any
uncountable antichain `A₁ ⊆ { p ∈ P_{β+1} | β ∈ dom p }` yields a contradiction. -/
private theorem lmaIter_hasCCC_succ_good (M : CTM.{u}) {book β A₁ : ZFSet.{u}}
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (lmaLambda M.carrier) (lmaNicePreorders M.carrier) book)
    (hβ2 : β ∈ lmaLambda M.carrier)
    (hβIns : insert β β ∈ insert (lmaLambda M.carrier) (lmaLambda M.carrier))
    (hCCCβ : HasCCC M.carrier (lmaIterPoset M.carrier book hBookM hBookFunc β
      (ZFSet.mem_insert_of_mem _ hβ2)))
    (hGood : LMAStageGood M.carrier β (lmaIterLe M.carrier book β) (apply book β))
    (hA₁M : A₁ ∈ M.carrier) (hA₁Unc : ¬ IsCountableIn M.carrier A₁)
    (hA₁Anti : (lmaIterPoset M.carrier book hBookM hBookFunc (insert β β) hβIns).IsAntichain A₁)
    (hA₁Dom : ∀ p ∈ A₁, β ∈ dom p) : False := by
  let Pβ := lmaIterPoset M.carrier book hBookM hBookFunc β (ZFSet.mem_insert_of_mem _ hβ2)
  have hω1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hβM : β ∈ M.carrier := TransitiveModel.trans lmaLambda_mem hβ2
  have hInsM : insert β β ∈ M.carrier := TransitiveModel.insert_mem hβM hβM
  have hβSubIns : β ⊆ insert β β := fun γ hγ => ZFSet.mem_insert_of_mem _ hγ
  obtain ⟨e, heM, heInj⟩ := hasInjectionIn_aleph1_of_not_isCountableIn hA₁M hA₁Unc
  let f := ZFSet.sep (fun pr => ∃ ξ ∈ aleph1In M.carrier, ∃ q ∈ Pβ.P, pr = ZFSet.pair ξ q ∧
      ∃ p ∈ A₁, ZFSet.pair ξ p ∈ e ∧
        (∀ z ∈ q, z ∈ p ∧ ∃ γ ∈ β, ∃ η ∈ aleph1In M.carrier, z = ZFSet.pair γ η) ∧
        (∀ z ∈ p, (∃ γ ∈ β, ∃ η ∈ aleph1In M.carrier, z = ZFSet.pair γ η) → z ∈ q))
    (ZFSet.prod (aleph1In M.carrier) Pβ.P)
  have hfM : f ∈ M.carrier := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ ξ ∈ ρ 1, ∃ q ∈ ρ 2, ρ 0 = ZFSet.pair ξ q ∧
          ∃ p ∈ ρ 3, ZFSet.pair ξ p ∈ ρ 4 ∧
            (∀ z ∈ q, z ∈ p ∧ ∃ γ ∈ ρ 5, ∃ η ∈ ρ 1, z = ZFSet.pair γ η) ∧
            (∀ z ∈ p, (∃ γ ∈ ρ 5, ∃ η ∈ ρ 1, z = ZFSet.pair γ η) → z ∈ q)) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex 5 ((PureDelta0.pair_mem 2 0 7).and
          ((PureDelta0.ball 1 ((PureDelta0.mem 0 1).and
            (PureDelta0.bex 9 (PureDelta0.bex 6 (PureDelta0.isPair 1 0 2))))).and
           (PureDelta0.ball 0 ((PureDelta0.bex 9 (PureDelta0.bex 6
             (PureDelta0.isPair 1 0 2))).imp (PureDelta0.mem 0 2))))))))
    have hD1 := hRaw.toDefinable1 (M := M.carrier)
      [aleph1In M.carrier, Pβ.P, A₁, e, β] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl
        · exact hω1M
        · exact Pβ.P_mem
        · exact hA₁M
        · exact heM
        · exact hβM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem hω1M Pβ.P_mem)
  have hfPair : ∀ ξ ∈ aleph1In M.carrier, ∀ q,
      ZFSet.pair ξ q ∈ f ↔ q = restrict (apply e ξ) β := by
    intro ξ hξ q
    have hξp := pair_apply_mem (isFunction_of_isFunc heInj.1) ((dom_eq_of_isFunc heInj.1).symm ▸ hξ)
    have hpA : apply e ξ ∈ A₁ := (ZFSet.pair_mem_prod.mp (heInj.1.1 hξp)).2
    have hpP : apply e ξ ∈ fsDomain M.carrier (insert β β) := hA₁Anti.1 hpA
    simp only [f, ZFSet.mem_sep, ZFSet.pair_mem_prod]
    constructor
    · rintro ⟨_, ξ', _, q', _, hpq, p, _, hξ'p, h1, h2⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq
      have hpEq : p = apply e ξ := (isFunction_of_isFunc heInj.1).2 ξ p _ hξ'p hξp
      subst hpEq
      ext z; constructor
      · intro hz; obtain ⟨hzp, γ, hγβ, η, _, rfl⟩ := h1 z hz
        exact mem_restrict.mpr ⟨hzp, γ, hγβ, η, rfl⟩
      · intro hz; obtain ⟨hzp, γ, hγβ, η, rfl⟩ := mem_restrict.mp hz
        exact h2 _ hzp ⟨γ, hγβ, η,
          (ZFSet.pair_mem_prod.mp (((mem_fsDomain hInsM).mp hpP).2.1 hzp)).2, rfl⟩
    · rintro rfl
      refine ⟨⟨hξ, restrict_mem_fsDomain hInsM hβM hβSubIns hpP⟩,
        ξ, hξ, restrict (apply e ξ) β, restrict_mem_fsDomain hInsM hβM hβSubIns hpP, rfl,
        apply e ξ, hpA, hξp, fun z hz => by
          obtain ⟨hzp, γ, hγβ, η, rfl⟩ := mem_restrict.mp hz
          exact ⟨hzp, γ, hγβ, η,
            (ZFSet.pair_mem_prod.mp (((mem_fsDomain hInsM).mp hpP).2.1 hzp)).2, rfl⟩,
        fun z hzp ⟨γ, hγβ, η, _, hzeq⟩ => mem_restrict.mpr ⟨hzp, γ, hγβ, η, hzeq⟩⟩
  let E := ZFSet.sep (fun q => ∃ γ ∈ aleph1In M.carrier, ∀ ξ ∈ aleph1In M.carrier, γ ∈ ξ →
      ∀ p' ∈ Pβ.P, ZFSet.pair ξ p' ∈ f → ∀ u ∈ Pβ.P,
        ¬ (ZFSet.pair u q ∈ Pβ.le ∧ ZFSet.pair u p' ∈ Pβ.le)) Pβ.P
  have hEM : E ∈ M.carrier := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ γ ∈ ρ 1, ∀ ξ ∈ ρ 1, γ ∈ ξ → ∀ p' ∈ ρ 2, ZFSet.pair ξ p' ∈ ρ 3 →
          ∀ u ∈ ρ 2, ¬ (ZFSet.pair u (ρ 0) ∈ ρ 4 ∧ ZFSet.pair u p' ∈ ρ 4)) :=
      PureDelta0.bex 1 (PureDelta0.ball 2 ((PureDelta0.mem 1 0).imp
        (PureDelta0.ball 4 ((PureDelta0.pair_mem 1 0 6).imp
          (PureDelta0.ball 5 (((PureDelta0.pair_mem 0 4 8).and
            (PureDelta0.pair_mem 0 1 8)).not))))))
    have hD1 := hRaw.toDefinable1 (M := M.carrier) [aleph1In M.carrier, Pβ.P, f, Pβ.le]
      (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl
        · exact hω1M
        · exact Pβ.P_mem
        · exact hfM
        · exact Pβ.le_mem)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) Pβ.P_mem
  have hEDense : Pβ.IsDense E := by
    intro w hw
    obtain ⟨K, hK, hwK⟩ := exists_generic M Pβ hw
    obtain ⟨γ, hγ1, hγOut⟩ := lmaIter_succ_good_bounded M hBookM hBookFunc hβ2 hβIns hCCCβ hGood
      hA₁M hA₁Anti hA₁Dom heM heInj hfM hfPair K hK
    let Dγ := ZFSet.sep (fun q =>
        (∀ ξ ∈ aleph1In M.carrier, γ ∈ ξ → ∀ p' ∈ Pβ.P, ZFSet.pair ξ p' ∈ f →
          ∀ u ∈ Pβ.P, ¬ (ZFSet.pair u q ∈ Pβ.le ∧ ZFSet.pair u p' ∈ Pβ.le)) ∨
        (∃ ξ ∈ aleph1In M.carrier, γ ∈ ξ ∧ ∃ p' ∈ Pβ.P, ZFSet.pair ξ p' ∈ f ∧
          ZFSet.pair q p' ∈ Pβ.le)) Pβ.P
    have hDγM : Dγ ∈ M.carrier := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          (∀ ξ ∈ ρ 1, ρ 5 ∈ ξ → ∀ p' ∈ ρ 2, ZFSet.pair ξ p' ∈ ρ 3 →
            ∀ u ∈ ρ 2, ¬ (ZFSet.pair u (ρ 0) ∈ ρ 4 ∧ ZFSet.pair u p' ∈ ρ 4)) ∨
          (∃ ξ ∈ ρ 1, ρ 5 ∈ ξ ∧ ∃ p' ∈ ρ 2, ZFSet.pair ξ p' ∈ ρ 3 ∧
            ZFSet.pair (ρ 0) p' ∈ ρ 4)) :=
        (PureDelta0.ball 1 ((PureDelta0.mem 6 0).imp (PureDelta0.ball 3
          ((PureDelta0.pair_mem 1 0 5).imp (PureDelta0.ball 4
            (((PureDelta0.pair_mem 0 3 7).and (PureDelta0.pair_mem 0 1 7)).not)))))).or
        (PureDelta0.bex 1 ((PureDelta0.mem 6 0).and (PureDelta0.bex 3
          ((PureDelta0.pair_mem 1 0 5).and (PureDelta0.pair_mem 2 0 6)))))
      have hD1 := hRaw.toDefinable1 (M := M.carrier) [aleph1In M.carrier, Pβ.P, f, Pβ.le, γ]
        (fun z hz => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl | rfl | rfl | rfl
          · exact hω1M
          · exact Pβ.P_mem
          · exact hfM
          · exact Pβ.le_mem
          · exact TransitiveModel.trans hω1M hγ1)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList,
          List.getD_cons_zero, List.getD_cons_succ]) Pβ.P_mem
    have hDγDense : Pβ.IsDense Dγ := by
      intro v hv
      by_cases hHit : ∃ ξ ∈ aleph1In M.carrier, γ ∈ ξ ∧ ∃ p' ∈ Pβ.P, ZFSet.pair ξ p' ∈ f ∧
          ∃ u ∈ Pβ.P, ZFSet.pair u v ∈ Pβ.le ∧ ZFSet.pair u p' ∈ Pβ.le
      · obtain ⟨ξ, hξ1, hγξ, p', hp'P, hξp', u, huP, huv, hup'⟩ := hHit
        exact ⟨u, ZFSet.mem_sep.mpr ⟨huP, Or.inr ⟨ξ, hξ1, hγξ, p', hp'P, hξp', hup'⟩⟩, huv⟩
      · exact ⟨v, ZFSet.mem_sep.mpr ⟨hv, Or.inl fun ξ hξ1 hγξ p' hp'P hξp' u huP ⟨h1, h2⟩ =>
          hHit ⟨ξ, hξ1, hγξ, p', hp'P, hξp', u, huP, h1, h2⟩⟩, Pβ.le_refl v hv⟩
    obtain ⟨q₀, hq₀K, hq₀D⟩ := hK.meets_dense Dγ hDγM hDγDense
    rcases (ZFSet.mem_sep.mp hq₀D).2 with hIncomp | ⟨ξ, hξ1, hγξ, p', hp'P, hξp', hq₀p'⟩
    · obtain ⟨q, hqK, hqq₀, hqw⟩ := hK.toIsFilter.directed hq₀K hwK
      refine ⟨q, ZFSet.mem_sep.mpr ⟨hK.toIsFilter.subset hqK,
        γ, hγ1, fun ξ hξ1 hγξ p' hp'P hξp' u huP ⟨huq, hup'⟩ =>
          hIncomp ξ hξ1 hγξ p' hp'P hξp' u huP ⟨Pβ.le_trans huq hqq₀, hup'⟩⟩, hqw⟩
    · have hp'Eq := (hfPair ξ hξ1 p').mp hξp'
      exact (hγOut ξ hξ1 hγξ (hp'Eq ▸ hK.toIsFilter.upward hq₀K hp'P hq₀p')).elim
  exact lmaIter_succ_good_contradict hBookM hBookFunc hβ2 hβIns hCCCβ hA₁Anti heInj hfM hfPair hEM
    ZFSet.sep_subset (fun q hq => (ZFSet.mem_sep.mp hq).2) hEDense

/-- Successor step of CCC preservation. -/
private theorem lmaIter_hasCCC_succ (M : CTM.{u}) {book β : ZFSet.{u}}
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (lmaLambda M.carrier) (lmaNicePreorders M.carrier) book)
    (hβ2 : β ∈ lmaLambda M.carrier)
    (hβIns : insert β β ∈ insert (lmaLambda M.carrier) (lmaLambda M.carrier))
    (hCCCβ : HasCCC M.carrier (lmaIterPoset M.carrier book hBookM hBookFunc β
      (ZFSet.mem_insert_of_mem _ hβ2))) :
    HasCCC M.carrier (lmaIterPoset M.carrier book hBookM hBookFunc (insert β β) hβIns) := by
  let Pβ := lmaIterPoset M.carrier book hBookM hBookFunc β (ZFSet.mem_insert_of_mem _ hβ2)
  let Pβ1 := lmaIterPoset M.carrier book hBookM hBookFunc (insert β β) hβIns
  have hβM : β ∈ M.carrier := TransitiveModel.trans lmaLambda_mem hβ2
  have hInsM : insert β β ∈ M.carrier := TransitiveModel.insert_mem hβM hβM
  have hβSubIns : β ⊆ insert β β := fun γ hγ => ZFSet.mem_insert_of_mem _ hγ
  intro A hAM hAnti
  by_contra hUnc
  let A₀ := ZFSet.sep (fun p => β ∉ dom p) A
  let A₁ := ZFSet.sep (fun p => β ∈ dom p) A
  have hA₁M : A₁ ∈ M.carrier := by
    have hD1 := (PureDelta0.mem_dom 1 0).toDefinable1 (M := M.carrier) [β]
      (fun z hz => by simp only [List.mem_singleton] at hz; exact hz ▸ hβM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero]) hAM
  have hA₀M : A₀ ∈ M.carrier := by
    have hD1 := (PureDelta0.mem_dom 1 0).not.toDefinable1 (M := M.carrier) [β]
      (fun z hz => by simp only [List.mem_singleton] at hz; exact hz ▸ hβM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero]) hAM
  have hA₀Cnt : IsCountableIn M.carrier A₀ := by
    refine hCCCβ A₀ hA₀M ⟨fun p hp => ?_, fun p hp q hq hne ⟨u, huP, hup, huq⟩ => ?_⟩
    · obtain ⟨hpA, hβNot⟩ := ZFSet.mem_sep.mp hp
      have hpIns := hAnti.1 hpA
      have hdomSub : dom p ⊆ β := fun γ hγ => by
        have hγIns := ((mem_fsDomain_iff_dom_subset hInsM lmaLambda_mem (fun δ hδ => by
          rcases ZFSet.mem_insert_iff.mp hδ with rfl | h
          · exact hβ2
          · exact isOrdinal_lmaLambda.isTransitive _ hβ2 h)).mp hpIns).2 hγ
        rcases ZFSet.mem_insert_iff.mp hγIns with rfl | hγβ
        · exact (hβNot hγ).elim
        · exact hγβ
      exact (mem_fsDomain_iff_dom_subset hβM hInsM hβSubIns).mpr ⟨hpIns, hdomSub⟩
    · have hpβ : p ∈ Pβ.P := by
        obtain ⟨hpA, hβNot⟩ := ZFSet.mem_sep.mp hp
        refine (mem_fsDomain_iff_dom_subset hβM hInsM hβSubIns).mpr ⟨hAnti.1 hpA, fun γ hγ => ?_⟩
        rcases ZFSet.mem_insert_iff.mp (((mem_fsDomain_iff_dom_subset hInsM lmaLambda_mem
          (fun δ hδ => by
            rcases ZFSet.mem_insert_iff.mp hδ with rfl | h
            · exact hβ2
            · exact isOrdinal_lmaLambda.isTransitive _ hβ2 h)).mp (hAnti.1 hpA)).2 hγ) with
          rfl | hγβ
        · exact (hβNot hγ).elim
        · exact hγβ
      have hqβ : q ∈ Pβ.P := by
        obtain ⟨hqA, hβNot⟩ := ZFSet.mem_sep.mp hq
        refine (mem_fsDomain_iff_dom_subset hβM hInsM hβSubIns).mpr ⟨hAnti.1 hqA, fun γ hγ => ?_⟩
        rcases ZFSet.mem_insert_iff.mp (((mem_fsDomain_iff_dom_subset hInsM lmaLambda_mem
          (fun δ hδ => by
            rcases ZFSet.mem_insert_iff.mp hδ with rfl | h
            · exact hβ2
            · exact isOrdinal_lmaLambda.isTransitive _ hβ2 h)).mp (hAnti.1 hqA)).2 hγ) with
          rfl | hγβ
        · exact (hβNot hγ).elim
        · exact hγβ
      exact hAnti.2 p (ZFSet.mem_sep.mp hp).1 q (ZFSet.mem_sep.mp hq).1 hne
        ⟨u, fsDomain_mono hβM hInsM hβSubIns huP,
         (lmaIter_le_iff_of_mem hβIns (ZFSet.mem_insert_of_mem _ hβ2) hβSubIns huP hpβ).mpr hup,
         (lmaIter_le_iff_of_mem hβIns (ZFSet.mem_insert_of_mem _ hβ2) hβSubIns huP hqβ).mpr huq⟩
  have hA₁Unc : ¬ IsCountableIn M.carrier A₁ := fun hA₁Cnt => by
    have hSub : A ⊆ A₀ ∪ A₁ := fun p hp => by
      by_cases h : β ∈ dom p
      · exact ZFSet.mem_union.mpr (Or.inr (ZFSet.mem_sep.mpr ⟨hp, h⟩))
      · exact ZFSet.mem_union.mpr (Or.inl (ZFSet.mem_sep.mpr ⟨hp, h⟩))
    exact hUnc (isCountableIn_of_subset hAM (TransitiveModel.union_mem hA₀M hA₁M) hSub
      (isCountableIn_union hA₀M hA₁M hA₀Cnt hA₁Cnt))
  have hA₁Anti : Pβ1.IsAntichain A₁ :=
    ⟨fun p hp => hAnti.1 (ZFSet.mem_sep.mp hp).1,
     fun p hp q hq hne => hAnti.2 p (ZFSet.mem_sep.mp hp).1 q (ZFSet.mem_sep.mp hq).1 hne⟩
  by_cases hGood : LMAStageGood M.carrier β (lmaIterLe M.carrier book β) (apply book β)
  · exact lmaIter_hasCCC_succ_good M hBookM hBookFunc hβ2 hβIns hCCCβ hGood hA₁M hA₁Unc hA₁Anti
      fun p hp => (ZFSet.mem_sep.mp hp).2
  · -- When `¬ LMAStageGood`, restrictions `{ restrict p β | p ∈ A₁ }` form a big antichain.
    let R := ZFSet.sep (fun q => ∃ p ∈ A₁,
        (∀ z ∈ q, z ∈ p ∧ ∃ γ ∈ β, ∃ η ∈ aleph1In M.carrier, z = ZFSet.pair γ η) ∧
        (∀ z ∈ p, (∃ γ ∈ β, ∃ η ∈ aleph1In M.carrier, z = ZFSet.pair γ η) → z ∈ q)) Pβ.P
    have hRM : R ∈ M.carrier := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ p ∈ ρ 1,
            (∀ z ∈ ρ 0, z ∈ p ∧ ∃ γ ∈ ρ 2, ∃ η ∈ ρ 3, z = ZFSet.pair γ η) ∧
            (∀ z ∈ p, (∃ γ ∈ ρ 2, ∃ η ∈ ρ 3, z = ZFSet.pair γ η) → z ∈ ρ 0)) :=
        PureDelta0.bex 1 ((PureDelta0.ball 1 ((PureDelta0.mem 0 1).and
          (PureDelta0.bex 4 (PureDelta0.bex 6 (PureDelta0.isPair 1 0 2))))).and
          (PureDelta0.ball 0 ((PureDelta0.bex 4 (PureDelta0.bex 6
            (PureDelta0.isPair 1 0 2))).imp (PureDelta0.mem 0 2))))
      have hD1 := hRaw.toDefinable1 (M := M.carrier) [A₁, β, aleph1In M.carrier] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl
        · exact hA₁M
        · exact hβM
        · exact aleph1In_mem)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList,
          List.getD_cons_zero, List.getD_cons_succ]) Pβ.P_mem
    have hMemR : ∀ q, q ∈ R ↔ ∃ p ∈ A₁, q = restrict p β := by
      intro q; simp only [R, ZFSet.mem_sep]
      constructor
      · rintro ⟨_, p, hpA₁, h1, h2⟩
        refine ⟨p, hpA₁, ?_⟩
        ext z; constructor
        · intro hz; obtain ⟨hzp, γ, hγβ, η, _, rfl⟩ := h1 z hz
          exact mem_restrict.mpr ⟨hzp, γ, hγβ, η, rfl⟩
        · intro hz; obtain ⟨hzp, γ, hγβ, η, rfl⟩ := mem_restrict.mp hz
          exact h2 _ hzp ⟨γ, hγβ, η,
            (ZFSet.pair_mem_prod.mp (((mem_fsDomain hInsM).mp (hA₁Anti.1 hpA₁)).2.1 hzp)).2, rfl⟩
      · rintro ⟨p, hpA₁, rfl⟩
        exact ⟨restrict_mem_fsDomain hInsM hβM hβSubIns (hA₁Anti.1 hpA₁), p, hpA₁,
          fun z hz => by
            obtain ⟨hzp, γ, hγβ, η, rfl⟩ := mem_restrict.mp hz
            exact ⟨hzp, γ, hγβ, η,
              (ZFSet.pair_mem_prod.mp (((mem_fsDomain hInsM).mp (hA₁Anti.1 hpA₁)).2.1 hzp)).2, rfl⟩,
          fun z hzp ⟨γ, hγβ, η, _, hzeq⟩ => mem_restrict.mpr ⟨hzp, γ, hγβ, η, hzeq⟩⟩
    have hNoComp : ∀ p₁ ∈ A₁, ∀ p₂ ∈ A₁, p₁ ≠ p₂ → ¬ Pβ.Compat (restrict p₁ β) (restrict p₂ β) := by
      intro p₁ hp₁ p₂ hp₂ hne ⟨u, huP, hu₁, hu₂⟩
      obtain ⟨hrDom, hr₁, hr₂⟩ := lmaIter_succ_amalgamate hβ2 (hA₁Anti.1 hp₁) (hA₁Anti.1 hp₂)
        (ZFSet.mem_sep.mp hp₁).2 (ZFSet.mem_sep.mp hp₂).2 huP
        (omega_subset_alephNatIn 1 (zfNat_mem_omega 0)) hu₁ hu₂ (fun h => (hGood h).elim)
      exact hA₁Anti.2 p₁ hp₁ p₂ hp₂ hne ⟨_, hrDom, hr₁, hr₂⟩
    have hRAnti : Pβ.IsAntichain R := by
      refine ⟨ZFSet.sep_subset, fun q₁ hq₁ q₂ hq₂ hne => ?_⟩
      obtain ⟨p₁, hp₁, rfl⟩ := (hMemR q₁).mp hq₁
      obtain ⟨p₂, hp₂, rfl⟩ := (hMemR q₂).mp hq₂
      exact hNoComp p₁ hp₁ p₂ hp₂ (fun hEq => hne (hEq ▸ rfl))
    -- Build injection `A₁ ↪ R` via `p ↦ restrict p β`.
    let g := ZFSet.sep (fun pr => ∃ p ∈ A₁, ∃ q ∈ R, pr = ZFSet.pair p q ∧
        (∀ z ∈ q, z ∈ p ∧ ∃ γ ∈ β, ∃ η ∈ aleph1In M.carrier, z = ZFSet.pair γ η) ∧
        (∀ z ∈ p, (∃ γ ∈ β, ∃ η ∈ aleph1In M.carrier, z = ZFSet.pair γ η) → z ∈ q))
      (ZFSet.prod A₁ R)
    have hgM : g ∈ M.carrier := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ p ∈ ρ 1, ∃ q ∈ ρ 2, ρ 0 = ZFSet.pair p q ∧
            (∀ z ∈ q, z ∈ p ∧ ∃ γ ∈ ρ 3, ∃ η ∈ ρ 4, z = ZFSet.pair γ η) ∧
            (∀ z ∈ p, (∃ γ ∈ ρ 3, ∃ η ∈ ρ 4, z = ZFSet.pair γ η) → z ∈ q)) :=
        PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
          ((PureDelta0.ball 0 ((PureDelta0.mem 0 2).and
            (PureDelta0.bex 6 (PureDelta0.bex 8 (PureDelta0.isPair 1 0 2))))).and
           (PureDelta0.ball 1 ((PureDelta0.bex 6 (PureDelta0.bex 8
             (PureDelta0.isPair 1 0 2))).imp (PureDelta0.mem 0 1))))))
      have hD1 := hRaw.toDefinable1 (M := M.carrier) [A₁, R, β, aleph1In M.carrier] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl
        · exact hA₁M
        · exact hRM
        · exact hβM
        · exact aleph1In_mem)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList,
          List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem hA₁M hRM)
    have hgInj : HasInjectionIn M.carrier A₁ R := by
      refine ⟨g, hgM, ⟨ZFSet.sep_subset, fun p hp => ?_⟩, fun p₁ _ p₂ _ q _ h1 h2 => ?_⟩
      · have hqR : restrict p β ∈ R := (hMemR _).mpr ⟨p, hp, rfl⟩
        refine ⟨restrict p β, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp, hqR⟩,
          p, hp, restrict p β, hqR, rfl, fun z hz => by
            obtain ⟨hzp, γ, hγβ, η, rfl⟩ := mem_restrict.mp hz
            exact ⟨hzp, γ, hγβ, η,
              (ZFSet.pair_mem_prod.mp (((mem_fsDomain hInsM).mp (hA₁Anti.1 hp)).2.1 hzp)).2, rfl⟩,
          fun z hzp ⟨γ, hγβ, η, _, hzeq⟩ => mem_restrict.mpr ⟨hzp, γ, hγβ, η, hzeq⟩⟩,
          fun q' hq' => ?_⟩
        obtain ⟨_, _, _, _, _, hpq, h1, h2⟩ := ZFSet.mem_sep.mp hq'
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq
        ext z; constructor
        · intro hz; obtain ⟨hzp, γ, hγβ, η, _, rfl⟩ := h1 z hz
          exact mem_restrict.mpr ⟨hzp, γ, hγβ, η, rfl⟩
        · intro hz; obtain ⟨hzp, γ, hγβ, η, rfl⟩ := mem_restrict.mp hz
          exact h2 _ hzp ⟨γ, hγβ, η,
            (ZFSet.pair_mem_prod.mp (((mem_fsDomain hInsM).mp (hA₁Anti.1 hp)).2.1 hzp)).2, rfl⟩
      · obtain ⟨_, _, hp₁, _, _, hpq1, h1a, h1b⟩ := ZFSet.mem_sep.mp h1
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq1
        obtain ⟨_, _, hp₂, _, _, hpq2, h2a, h2b⟩ := ZFSet.mem_sep.mp h2
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq2
        have hEq1 : q = restrict p₁ β := by
          ext z; constructor
          · intro hz; obtain ⟨hzp, γ, hγβ, η, _, rfl⟩ := h1a z hz
            exact mem_restrict.mpr ⟨hzp, γ, hγβ, η, rfl⟩
          · intro hz; obtain ⟨hzp, γ, hγβ, η, rfl⟩ := mem_restrict.mp hz
            exact h1b _ hzp ⟨γ, hγβ, η,
              (ZFSet.pair_mem_prod.mp (((mem_fsDomain hInsM).mp (hA₁Anti.1 hp₁)).2.1 hzp)).2, rfl⟩
        have hEq2 : q = restrict p₂ β := by
          ext z; constructor
          · intro hz; obtain ⟨hzp, γ, hγβ, η, _, rfl⟩ := h2a z hz
            exact mem_restrict.mpr ⟨hzp, γ, hγβ, η, rfl⟩
          · intro hz; obtain ⟨hzp, γ, hγβ, η, rfl⟩ := mem_restrict.mp hz
            exact h2b _ hzp ⟨γ, hγβ, η,
              (ZFSet.pair_mem_prod.mp (((mem_fsDomain hInsM).mp (hA₁Anti.1 hp₂)).2.1 hzp)).2, rfl⟩
        by_contra hne
        have hqP : q ∈ Pβ.P := hEq1 ▸ restrict_mem_fsDomain hInsM hβM hβSubIns (hA₁Anti.1 hp₁)
        exact hNoComp p₁ hp₁ p₂ hp₂ hne ⟨q, hqP, hEq1 ▸ Pβ.le_refl q hqP, hEq2 ▸ Pβ.le_refl q hqP⟩
    exact hA₁Unc (isCountableIn_of_hasInjectionIn hA₁M hRM hgInj (hCCCβ R hRM hRAnti))

omit [TransitiveModel M] in
/-- Every finite subset `d` of a limit ordinal `α` is bounded below `α`. -/
private theorem lma_exists_bound_finite_subset_limit {α d : ZFSet.{u}}
    (hαOrd : ZFSet.IsOrdinal α) (hαNe : α ≠ ∅) (hαLim : ∀ β ∈ α, insert β β ∈ α)
    (hdSub : d ⊆ α) (hdFin : IsFiniteIn M d) : ∃ β ∈ α, d ⊆ β := by
  obtain ⟨n, f, _, hfBij⟩ := hdFin
  have h0α : (∅ : ZFSet.{u}) ∈ α := by
    rcases ZFSet.IsOrdinal.mem_trichotomous ZFSet.isOrdinal_empty hαOrd with h | h | h
    · exact h
    · exact (hαNe h.symm).elim
    · exact (ZFSet.notMem_empty _ h).elim
  have hAux : ∀ k ≤ n, ∃ β ∈ α, ∀ j < k, apply f (zfNat.{u} j) ∈ β := by
    intro k; induction k with
    | zero => intro _; exact ⟨∅, h0α, fun _ hj => (Nat.not_lt_zero _ hj).elim⟩
    | succ k ih =>
      intro hkn
      obtain ⟨β₁, hβ₁α, hβ₁⟩ := ih (Nat.le_of_succ_le hkn)
      have hkMem : zfNat.{u} k ∈ zfNat.{u} n := (zfNat_mem_zfNat_iff k n).mpr hkn
      have hkf := pair_apply_mem (isFunction_of_isFunc hfBij.1.1)
        ((dom_eq_of_isFunc hfBij.1.1).symm ▸ hkMem)
      have hγα : apply f (zfNat.{u} k) ∈ α := hdSub (ZFSet.pair_mem_prod.mp (hfBij.1.1.1 hkf)).2
      have hγIns : insert (apply f (zfNat.{u} k)) (apply f (zfNat.{u} k)) ∈ α := hαLim _ hγα
      rcases ZFSet.IsOrdinal.mem_trichotomous (hαOrd.mem hβ₁α) (hαOrd.mem hγIns) with
        hlt | heq | hgt
      · refine ⟨insert (apply f (zfNat.{u} k)) (apply f (zfNat.{u} k)), hγIns, fun j hj => ?_⟩
        rcases Nat.lt_succ_iff_lt_or_eq.mp hj with hjk | rfl
        · exact (hαOrd.mem hγIns).isTransitive _ hlt (hβ₁ j hjk)
        · exact ZFSet.mem_insert _ _
      · refine ⟨β₁, hβ₁α, fun j hj => ?_⟩
        rcases Nat.lt_succ_iff_lt_or_eq.mp hj with hjk | rfl
        · exact hβ₁ j hjk
        · rw [heq]; exact ZFSet.mem_insert _ _
      · refine ⟨β₁, hβ₁α, fun j hj => ?_⟩
        rcases Nat.lt_succ_iff_lt_or_eq.mp hj with hjk | rfl
        · exact hβ₁ j hjk
        · exact (hαOrd.mem hβ₁α).isTransitive _ hgt (ZFSet.mem_insert _ _)
  obtain ⟨β, hβα, hβ⟩ := hAux n le_rfl
  refine ⟨β, hβα, fun x hx => ?_⟩
  obtain ⟨k, hk, hkx⟩ := hfBij.2.2 x hx
  have hkEx : ∃ j < n, k = zfNat.{u} j := by
    clear hkx hβ hAux hfBij
    induction n with
    | zero => exact (ZFSet.notMem_empty k hk).elim
    | succ m ihm =>
      rcases ZFSet.mem_insert_iff.mp hk with rfl | hkm
      · exact ⟨m, Nat.lt_succ_self m, rfl⟩
      · obtain ⟨j, hjm, rfl⟩ := ihm hkm; exact ⟨j, Nat.lt_succ_of_lt hjm, rfl⟩
  obtain ⟨j, hjn, rfl⟩ := hkEx
  rw [← apply_eq_of_mem (isFunction_of_isFunc hfBij.1.1) hkx]
  exact hβ j hjn

/-- Amalgamation at a limit stage `α`: if `p₁, p₂ ∈ P_α` have `dom p₁ ∩ dom p₂ ⊆ β` (`β ∈ α`)
and `u ∈ P_β` satisfies `u ≤_β restrict p₁ β` and `u ≤_β restrict p₂ β`, then
`w := u ∪ (p₁ \ restrict p₁ β) ∪ (p₂ \ restrict p₂ β) ∈ P_α` extends both `p₁` and `p₂`. -/
private theorem lmaIter_limit_amalgamate {book α β p₁ p₂ u : ZFSet.{u}}
    (hα : α ∈ insert (lmaLambda M) (lmaLambda M)) (hβα : β ∈ α)
    (hp₁ : p₁ ∈ fsDomain M α) (hp₂ : p₂ ∈ fsDomain M α)
    (hDisj : ∀ γ, γ ∈ dom p₁ → γ ∈ dom p₂ → γ ∈ β) (hu : u ∈ fsDomain M β)
    (hu₁ : ZFSet.pair u (restrict p₁ β) ∈ lmaIterLe M book β)
    (hu₂ : ZFSet.pair u (restrict p₂ β) ∈ lmaIterLe M book β) :
    let w := (u ∪ (p₁ \ restrict p₁ β)) ∪ (p₂ \ restrict p₂ β)
    w ∈ fsDomain M α ∧
      ZFSet.pair w p₁ ∈ lmaIterLe M book α ∧ ZFSet.pair w p₂ ∈ lmaIterLe M book α := by
  have hω2M : lmaLambda M ∈ M := lmaLambda_mem
  have hω2Ord : ZFSet.IsOrdinal (lmaLambda M) := isOrdinal_lmaLambda
  have hαM : α ∈ M := by
    rcases ZFSet.mem_insert_iff.mp hα with rfl | h
    · exact hω2M
    · exact TransitiveModel.trans hω2M h
  have hαSub : α ⊆ lmaLambda M := by
    rcases ZFSet.mem_insert_iff.mp hα with rfl | h
    · exact fun _ h => h
    · exact fun γ hγ => hω2Ord.isTransitive _ h hγ
  have hαOrd : ZFSet.IsOrdinal α := by
    rcases ZFSet.mem_insert_iff.mp hα with rfl | h
    · exact hω2Ord
    · exact hω2Ord.mem h
  have hβ2 : β ∈ lmaLambda M := hαSub hβα
  have hβM : β ∈ M := TransitiveModel.trans hω2M hβ2
  have hβSub : β ⊆ lmaLambda M := fun γ hγ => hω2Ord.isTransitive _ hβ2 hγ
  have hβSubα : β ⊆ α := fun γ hγ => hαOrd.isTransitive _ hβα hγ
  have hβOrd : ZFSet.IsOrdinal β := hω2Ord.mem hβ2
  obtain ⟨hp₁M, hp₁Sub, hp₁Fn, hp₁Fin⟩ := (mem_fsDomain hαM).mp hp₁
  obtain ⟨hp₂M, hp₂Sub, hp₂Fn, hp₂Fin⟩ := (mem_fsDomain hαM).mp hp₂
  obtain ⟨huM, huSub, huFn, huFin⟩ := (mem_fsDomain hβM).mp hu
  let w := (u ∪ (p₁ \ restrict p₁ β)) ∪ (p₂ \ restrict p₂ β)
  have hwM : w ∈ M := TransitiveModel.union_mem
    (TransitiveModel.union_mem huM (TransitiveModel.sdiff_mem hp₁M (restrict_mem hp₁M hβM)))
    (TransitiveModel.sdiff_mem hp₂M (restrict_mem hp₂M hβM))
  have hwSub : w ⊆ ZFSet.prod α (aleph1In M) := fun z hz => by
    rcases ZFSet.mem_union.mp hz with h1 | h2
    · rcases ZFSet.mem_union.mp h1 with hzu | hz1
      · obtain ⟨γ, hγ, ξ, hξ, rfl⟩ := ZFSet.mem_prod.mp (huSub hzu)
        exact ZFSet.pair_mem_prod.mpr ⟨hβSubα hγ, hξ⟩
      · exact hp₁Sub (ZFSet.mem_sdiff.mp hz1).1
    · exact hp₂Sub (ZFSet.mem_sdiff.mp h2).1
  have hNotβ : ∀ {p γ ξ}, ZFSet.pair γ ξ ∈ p \ restrict p β → γ ∉ β := fun {p γ ξ} h hγβ =>
    (ZFSet.mem_sdiff.mp h).2 (mem_restrict.mpr ⟨(ZFSet.mem_sdiff.mp h).1, γ, hγβ, ξ, rfl⟩)
  have hwFn : IsFunction w := by
    refine ⟨fun z hz => by
      obtain ⟨γ, _, ξ, _, rfl⟩ := ZFSet.mem_prod.mp (hwSub hz); exact ⟨γ, ξ, rfl⟩,
      fun γ ξ₁ ξ₂ h1 h2 => ?_⟩
    rcases ZFSet.mem_union.mp h1 with h1a | h1b <;>
      rcases ZFSet.mem_union.mp h2 with h2a | h2b
    · rcases ZFSet.mem_union.mp h1a with h1u | h1p <;>
        rcases ZFSet.mem_union.mp h2a with h2u | h2p
      · exact huFn.2 γ ξ₁ ξ₂ h1u h2u
      · exact (hNotβ h2p (ZFSet.pair_mem_prod.mp (huSub h1u)).1).elim
      · exact (hNotβ h1p (ZFSet.pair_mem_prod.mp (huSub h2u)).1).elim
      · exact hp₁Fn.2 γ ξ₁ ξ₂ (ZFSet.mem_sdiff.mp h1p).1 (ZFSet.mem_sdiff.mp h2p).1
    · rcases ZFSet.mem_union.mp h1a with h1u | h1p
      · exact (hNotβ h2b (ZFSet.pair_mem_prod.mp (huSub h1u)).1).elim
      · exact (hNotβ h1p (hDisj γ (mem_dom.mpr ⟨ξ₁, (ZFSet.mem_sdiff.mp h1p).1⟩)
          (mem_dom.mpr ⟨ξ₂, (ZFSet.mem_sdiff.mp h2b).1⟩))).elim
    · rcases ZFSet.mem_union.mp h2a with h2u | h2p
      · exact (hNotβ h1b (ZFSet.pair_mem_prod.mp (huSub h2u)).1).elim
      · exact (hNotβ h2p (hDisj γ (mem_dom.mpr ⟨ξ₂, (ZFSet.mem_sdiff.mp h2p).1⟩)
          (mem_dom.mpr ⟨ξ₁, (ZFSet.mem_sdiff.mp h1b).1⟩))).elim
    · exact hp₂Fn.2 γ ξ₁ ξ₂ (ZFSet.mem_sdiff.mp h1b).1 (ZFSet.mem_sdiff.mp h2b).1
  have hwDomSub : dom w ⊆ (dom u ∪ dom p₁) ∪ dom p₂ := fun γ hγ => by
    obtain ⟨ξ, hγξ⟩ := mem_dom.mp hγ
    rcases ZFSet.mem_union.mp hγξ with h1 | h2
    · rcases ZFSet.mem_union.mp h1 with hu' | hp1'
      · exact ZFSet.mem_union.mpr (Or.inl (ZFSet.mem_union.mpr (Or.inl (mem_dom.mpr ⟨ξ, hu'⟩))))
      · exact ZFSet.mem_union.mpr (Or.inl (ZFSet.mem_union.mpr
          (Or.inr (mem_dom.mpr ⟨ξ, (ZFSet.mem_sdiff.mp hp1').1⟩))))
    · exact ZFSet.mem_union.mpr (Or.inr (mem_dom.mpr ⟨ξ, (ZFSet.mem_sdiff.mp h2).1⟩))
  have hwDom : w ∈ fsDomain M α := (mem_fsDomain hαM).mpr ⟨hwM, hwSub, hwFn,
    isFiniteIn_of_subset (dom_mem hwM)
      (TransitiveModel.union_mem (TransitiveModel.union_mem (dom_mem huM) (dom_mem hp₁M))
        (dom_mem hp₂M)) hwDomSub
      (isFiniteIn_union (TransitiveModel.union_mem (dom_mem huM) (dom_mem hp₁M)) (dom_mem hp₂M)
        (isFiniteIn_union (dom_mem huM) (dom_mem hp₁M) huFin hp₁Fin) hp₂Fin)⟩
  have hRestrW : restrict w β = u := by
    ext z; constructor
    · intro hz; obtain ⟨hzw, γ, hγβ, ξ, rfl⟩ := mem_restrict.mp hz
      rcases ZFSet.mem_union.mp hzw with h1 | h2
      · rcases ZFSet.mem_union.mp h1 with hzu | hz1
        · exact hzu
        · exact (hNotβ hz1 hγβ).elim
      · exact (hNotβ h2 hγβ).elim
    · intro hzu; obtain ⟨γ, hγβ, ξ, _, rfl⟩ := ZFSet.mem_prod.mp (huSub hzu)
      exact mem_restrict.mpr ⟨ZFSet.mem_union.mpr (Or.inl (ZFSet.mem_union.mpr (Or.inl hzu))),
        γ, hγβ, ξ, rfl⟩
  have hLe : ∀ p, p ∈ fsDomain M α → ZFSet.pair u (restrict p β) ∈ lmaIterLe M book β →
      (p \ restrict p β) ⊆ w → ZFSet.pair w p ∈ lmaIterLe M book α := by
    intro p hp hup hSubW
    rw [mem_lmaIterLe_iff hαSub hαM]
    obtain ⟨_, _, hdomu, hCondu⟩ := (mem_lmaIterLe_iff hβSub hβM).mp hup
    have hpFn := ((mem_fsDomain hαM).mp hp).2.2.1
    refine ⟨hwDom, hp, fun γ hγ => ?_, fun γ hγ hGood => ?_⟩
    · by_cases hγβ : γ ∈ β
      · have hγu : γ ∈ dom u := hdomu (dom_restrict ▸ ZFSet.mem_inter.mpr ⟨hγ, hγβ⟩)
        obtain ⟨ξ, hγξ⟩ := mem_dom.mp hγu
        exact mem_dom.mpr ⟨ξ, ZFSet.mem_union.mpr (Or.inl (ZFSet.mem_union.mpr (Or.inl hγξ)))⟩
      · obtain ⟨ξ, hγξ⟩ := mem_dom.mp hγ
        refine mem_dom.mpr ⟨ξ, hSubW (ZFSet.mem_sdiff.mpr ⟨hγξ, fun h => ?_⟩)⟩
        obtain ⟨_, γ', hγ'β, _, hEq⟩ := mem_restrict.mp h
        obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp hEq; exact hγβ hγ'β
    · by_cases hγβ : γ ∈ β
      · have hγSubβ : γ ⊆ β := fun δ hδ => hβOrd.isTransitive _ hγβ hδ
        have hγrp : γ ∈ dom (restrict p β) := dom_restrict ▸ ZFSet.mem_inter.mpr ⟨hγ, hγβ⟩
        have hγu : γ ∈ dom u := hdomu hγrp
        have hγw : γ ∈ dom w := by
          obtain ⟨ξ, hγξ⟩ := mem_dom.mp hγu
          exact mem_dom.mpr ⟨ξ, ZFSet.mem_union.mpr (Or.inl (ZFSet.mem_union.mpr (Or.inl hγξ)))⟩
        rw [← restrict_restrict_of_subset hγSubβ, hRestrW,
          ← apply_restrict hwFn hγw hγβ, hRestrW, ← apply_restrict hpFn hγ hγβ]
        exact hCondu γ hγrp hGood
      · have hγα : γ ∈ α := ((mem_fsDomain_iff_dom_subset hαM hω2M hαSub).mp hp).2 hγ
        have hγ2 : γ ∈ lmaLambda M := hαSub hγα
        have hγM : γ ∈ M := TransitiveModel.trans hω2M hγ2
        have hγSub : γ ⊆ lmaLambda M := fun δ hδ => hω2Ord.isTransitive _ hγ2 hδ
        have hγSubα : γ ⊆ α := fun δ hδ => hαOrd.isTransitive _ hγα hδ
        have hγξ := pair_apply_mem hpFn hγ
        have hAppEq : apply w γ = apply p γ := apply_eq_of_mem hwFn
          (hSubW (ZFSet.mem_sdiff.mpr ⟨hγξ, fun h => by
            obtain ⟨_, γ', hγ'β, _, hEq⟩ := mem_restrict.mp h
            obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp hEq; exact hγβ hγ'β⟩))
        rw [hAppEq]
        have hξ1 := (ZFSet.pair_mem_prod.mp (((mem_fsDomain hαM).mp hp).2.1 hγξ)).2
        have hwγ : restrict w γ ∈ fsDomain M γ := restrict_mem_fsDomain hαM hγM hγSubα hwDom
        have h0le : ZFSet.pair (restrict w γ) ∅ ∈ lmaIterLe M book γ := by
          rw [mem_lmaIterLe_iff hγSub hγM]
          refine ⟨hwγ, empty_mem_fsDomain hγM, fun _ h => ?_, fun _ h => ?_⟩
          · obtain ⟨_, h0⟩ := mem_dom.mp h; exact (ZFSet.notMem_empty _ h0).elim
          · obtain ⟨_, h0⟩ := mem_dom.mp h; exact (ZFSet.notMem_empty _ h0).elim
        exact fsNameMem_of_le (lmaIterLe_preorder_and_restrict (M := M) (book := book) γ
          (ZFSet.mem_insert_of_mem _ hγ2)).2.1 h0le (hGood.1.1 (apply p γ) hξ1)
  exact ⟨hwDom,
    hLe p₁ hp₁ hu₁ (fun z hz => ZFSet.mem_union.mpr (Or.inl (ZFSet.mem_union.mpr (Or.inr hz)))),
    hLe p₂ hp₂ hu₂ (fun z hz => ZFSet.mem_union.mpr (Or.inr hz))⟩

/-- Limit-stage subcase where `{ dom p | p ∈ A }` is countable: some fiber `{ p ∈ A | dom p = d }`
is uncountable and embeds in an earlier stage `P_β`. -/
private theorem lmaIter_hasCCC_limit_cntDom {book α A D : ZFSet.{u}}
    (hBookM : book ∈ M) (hBookFunc : ZFSet.IsFunc (lmaLambda M) (lmaNicePreorders M) book)
    (hα : α ∈ insert (lmaLambda M) (lmaLambda M)) (hαNe : α ≠ ∅)
    (hαLim : ∀ β ∈ α, insert β β ∈ α)
    (hIH : ∀ β (hβα : β ∈ α), HasCCC M (lmaIterPoset M book hBookM hBookFunc β
      (ZFSet.mem_insert_of_mem _ (by
        rcases ZFSet.mem_insert_iff.mp hα with rfl | h
        · exact hβα
        · exact isOrdinal_lmaLambda.isTransitive _ h hβα))))
    (hAM : A ∈ M) (hUnc : ¬ IsCountableIn M A)
    (hAnti : (lmaIterPoset M book hBookM hBookFunc α hα).IsAntichain A)
    (hDM : D ∈ M) (hMemD : ∀ d, d ∈ D ↔ ∃ p ∈ A, d = dom p) (hDCnt : IsCountableIn M D) :
    False := by
  have hω2M : lmaLambda M ∈ M := lmaLambda_mem
  have hω2Ord : ZFSet.IsOrdinal (lmaLambda M) := isOrdinal_lmaLambda
  have hαM : α ∈ M := by
    rcases ZFSet.mem_insert_iff.mp hα with rfl | h
    · exact hω2M
    · exact TransitiveModel.trans hω2M h
  have hαSub : α ⊆ lmaLambda M := by
    rcases ZFSet.mem_insert_iff.mp hα with rfl | h
    · exact fun _ h => h
    · exact fun γ hγ => hω2Ord.isTransitive _ h hγ
  have hαOrd : ZFSet.IsOrdinal α := by
    rcases ZFSet.mem_insert_iff.mp hα with rfl | h
    · exact hω2Ord
    · exact hω2Ord.mem h
  have hExUnc : ∃ d ∈ D, ¬ IsCountableIn M (ZFSet.sep (fun p => dom p = d) A) := by
    by_contra hAllCnt; push Not at hAllCnt
    let F := ZFSet.sep (fun S => ∃ d ∈ D,
        (∀ p ∈ S, p ∈ A ∧ (∀ γ ∈ dom p, γ ∈ d) ∧ ∀ γ ∈ d, γ ∈ dom p) ∧
        (∀ p ∈ A, ((∀ γ ∈ dom p, γ ∈ d) ∧ ∀ γ ∈ d, γ ∈ dom p) → p ∈ S))
      (TransitiveModel.powersetIn M A)
    have hFM : F ∈ M := by
      have hDomEq : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          (∀ γ ∈ dom (ρ 0), γ ∈ ρ 1) ∧ ∀ γ ∈ ρ 1, γ ∈ dom (ρ 0)) :=
        (PureDelta0.ball_dom 0 (PureDelta0.mem 0 2)).and
          (PureDelta0.ball 1 (PureDelta0.mem_dom 0 1))
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ d ∈ ρ 1,
            (∀ p ∈ ρ 0, p ∈ ρ 2 ∧ (∀ γ ∈ dom p, γ ∈ d) ∧ ∀ γ ∈ d, γ ∈ dom p) ∧
            (∀ p ∈ ρ 2, ((∀ γ ∈ dom p, γ ∈ d) ∧ ∀ γ ∈ d, γ ∈ dom p) → p ∈ ρ 0)) :=
        PureDelta0.bex 1 ((PureDelta0.ball 1 ((PureDelta0.mem 0 4).and hDomEq)).and
          (PureDelta0.ball 3 (hDomEq.imp (PureDelta0.mem 0 2))))
      have hD1 := hRaw.toDefinable1 (M := M) [D, A] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl
        · exact hDM
        · exact hAM)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList,
          List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.powersetIn_mem hAM)
    have hMemF : ∀ S, S ∈ F ↔ ∃ d ∈ D, S = ZFSet.sep (fun p => dom p = d) A := by
      intro S; simp only [F, ZFSet.mem_sep, TransitiveModel.mem_powersetIn hAM]
      constructor
      · rintro ⟨_, d, hdD, h1, h2⟩
        refine ⟨d, hdD, ZFSet.ext fun p => ?_⟩
        rw [ZFSet.mem_sep]
        exact ⟨fun hpS => ⟨(h1 p hpS).1, ZFSet.ext fun γ =>
            ⟨fun h => (h1 p hpS).2.1 γ h, fun h => (h1 p hpS).2.2 γ h⟩⟩,
          fun ⟨hpA, hEq⟩ => h2 p hpA ⟨fun _ h => hEq ▸ h, fun _ h => hEq.symm ▸ h⟩⟩
      · rintro ⟨d, hdD, rfl⟩
        have hdM : d ∈ M := TransitiveModel.trans hDM hdD
        have hFibM : ZFSet.sep (fun p => dom p = d) A ∈ M := by
          have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
              (∀ γ ∈ dom (ρ 0), γ ∈ ρ 1) ∧ ∀ γ ∈ ρ 1, γ ∈ dom (ρ 0)) :=
            (PureDelta0.ball_dom 0 (PureDelta0.mem 0 2)).and
              (PureDelta0.ball 1 (PureDelta0.mem_dom 0 1))
          have hD1 := hRaw.toDefinable1 (M := M) [d]
            (fun z hz => by simp only [List.mem_singleton] at hz; exact hz ▸ hdM)
          exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun p _ => by
            simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero]
            exact ⟨fun ⟨h1, h2⟩ => ZFSet.ext fun γ => ⟨fun h => h1 γ h, fun h => h2 γ h⟩,
              fun hEq => ⟨fun _ h => hEq ▸ h, fun _ h => hEq.symm ▸ h⟩⟩) hAM
        exact ⟨⟨hFibM, ZFSet.sep_subset⟩, d, hdD,
          fun p hp => let ⟨hpA, hEq⟩ := ZFSet.mem_sep.mp hp
            ⟨hpA, fun _ h => hEq ▸ h, fun _ h => hEq.symm ▸ h⟩,
          fun p hpA ⟨h1, h2⟩ => ZFSet.mem_sep.mpr ⟨hpA, ZFSet.ext fun γ =>
            ⟨fun h => h1 γ h, fun h => h2 γ h⟩⟩⟩
    let sur := ZFSet.sep (fun pr => ∃ d ∈ D, ∃ S ∈ F, pr = ZFSet.pair d S ∧
        (∀ p ∈ S, p ∈ A ∧ (∀ γ ∈ dom p, γ ∈ d) ∧ ∀ γ ∈ d, γ ∈ dom p) ∧
        (∀ p ∈ A, ((∀ γ ∈ dom p, γ ∈ d) ∧ ∀ γ ∈ d, γ ∈ dom p) → p ∈ S)) (ZFSet.prod D F)
    have hSurM : sur ∈ M := by
      have hDomEq : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          (∀ γ ∈ dom (ρ 0), γ ∈ ρ 2) ∧ ∀ γ ∈ ρ 2, γ ∈ dom (ρ 0)) :=
        (PureDelta0.ball_dom 0 (PureDelta0.mem 0 3)).and
          (PureDelta0.ball 2 (PureDelta0.mem_dom 0 1))
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ d ∈ ρ 1, ∃ S ∈ ρ 2, ρ 0 = ZFSet.pair d S ∧
            (∀ p ∈ S, p ∈ ρ 3 ∧ (∀ γ ∈ dom p, γ ∈ d) ∧ ∀ γ ∈ d, γ ∈ dom p) ∧
            (∀ p ∈ ρ 3, ((∀ γ ∈ dom p, γ ∈ d) ∧ ∀ γ ∈ d, γ ∈ dom p) → p ∈ S)) :=
        PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
          ((PureDelta0.ball 0 ((PureDelta0.mem 0 6).and hDomEq)).and
           (PureDelta0.ball 5 (hDomEq.imp (PureDelta0.mem 0 1))))))
      have hD1 := hRaw.toDefinable1 (M := M) [D, F, A] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl
        · exact hDM
        · exact hFM
        · exact hAM)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList,
          List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem hDM hFM)
    have hFCnt : IsCountableIn M F := by
      refine isCountableIn_of_hasSurjectionIn hFM hDM ⟨sur, hSurM,
        ⟨ZFSet.sep_subset, fun d hdD => ?_⟩, fun S hSF => ?_⟩ hDCnt
      · have hSF : ZFSet.sep (fun p => dom p = d) A ∈ F := (hMemF _).mpr ⟨d, hdD, rfl⟩
        refine ⟨ZFSet.sep (fun p => dom p = d) A,
          ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hdD, hSF⟩,
            d, hdD, _, hSF, rfl,
            fun p hp => let ⟨hpA, hEq⟩ := ZFSet.mem_sep.mp hp
              ⟨hpA, fun _ h => hEq ▸ h, fun _ h => hEq.symm ▸ h⟩,
            fun p hpA ⟨h1, h2⟩ => ZFSet.mem_sep.mpr ⟨hpA, ZFSet.ext fun γ =>
              ⟨fun h => h1 γ h, fun h => h2 γ h⟩⟩⟩, fun S' hS' => ?_⟩
        obtain ⟨_, _, _, _, _, hpq, h1, h2⟩ := ZFSet.mem_sep.mp hS'
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq
        ext p; rw [ZFSet.mem_sep]
        exact ⟨fun hpS => ⟨(h1 p hpS).1, ZFSet.ext fun γ =>
            ⟨fun h => (h1 p hpS).2.1 γ h, fun h => (h1 p hpS).2.2 γ h⟩⟩,
          fun ⟨hpA, hEq⟩ => h2 p hpA ⟨fun _ h => hEq ▸ h, fun _ h => hEq.symm ▸ h⟩⟩
      · obtain ⟨d, hdD, rfl⟩ := (hMemF S).mp hSF
        exact ⟨d, hdD, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hdD, hSF⟩,
          d, hdD, _, hSF, rfl,
          fun p hp => let ⟨hpA, hEq⟩ := ZFSet.mem_sep.mp hp
            ⟨hpA, fun _ h => hEq ▸ h, fun _ h => hEq.symm ▸ h⟩,
          fun p hpA ⟨h1, h2⟩ => ZFSet.mem_sep.mpr ⟨hpA, ZFSet.ext fun γ =>
            ⟨fun h => h1 γ h, fun h => h2 γ h⟩⟩⟩⟩
    have hASubUF : A ⊆ ZFSet.sUnion F := fun p hpA =>
      ZFSet.mem_sUnion.mpr ⟨ZFSet.sep (fun q => dom q = dom p) A,
        (hMemF _).mpr ⟨dom p, (hMemD _).mpr ⟨p, hpA, rfl⟩, rfl⟩,
        ZFSet.mem_sep.mpr ⟨hpA, rfl⟩⟩
    exact hUnc (isCountableIn_of_subset hAM (TransitiveModel.sUnion_mem hFM) hASubUF
      (isCountableIn_sUnion_of_isCountableIn hFM hFCnt fun S hSF => by
        obtain ⟨d, hdD, rfl⟩ := (hMemF S).mp hSF; exact hAllCnt d hdD))
  obtain ⟨d, hdD, hFibUnc⟩ := hExUnc
  obtain ⟨p₀, hp₀A, rfl⟩ := (hMemD d).mp hdD
  have hp₀P := hAnti.1 hp₀A
  obtain ⟨β, hβα, hdomSub⟩ := lma_exists_bound_finite_subset_limit hαOrd hαNe hαLim
    ((mem_fsDomain_iff_dom_subset hαM hω2M hαSub).mp hp₀P).2 ((mem_fsDomain hαM).mp hp₀P).2.2.2
  have hβ2 : β ∈ lmaLambda M := hαSub hβα
  have hβM : β ∈ M := TransitiveModel.trans hω2M hβ2
  have hβSubα : β ⊆ α := fun γ hγ => hαOrd.isTransitive _ hβα hγ
  have hFibM : ZFSet.sep (fun p => dom p = dom p₀) A ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        (∀ γ ∈ dom (ρ 0), γ ∈ ρ 1) ∧ ∀ γ ∈ ρ 1, γ ∈ dom (ρ 0)) :=
      (PureDelta0.ball_dom 0 (PureDelta0.mem 0 2)).and
        (PureDelta0.ball 1 (PureDelta0.mem_dom 0 1))
    have hD1 := hRaw.toDefinable1 (M := M) [dom p₀] (fun z hz => by
      simp only [List.mem_singleton] at hz; exact hz ▸ TransitiveModel.trans hDM hdD)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun p _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero]
      exact ⟨fun ⟨h1, h2⟩ => ZFSet.ext fun γ => ⟨fun h => h1 γ h, fun h => h2 γ h⟩,
        fun hEq => ⟨fun _ h => hEq ▸ h, fun _ h => hEq.symm ▸ h⟩⟩) hAM
  have hFibAnti : (lmaIterPoset M book hBookM hBookFunc β
      (ZFSet.mem_insert_of_mem _ hβ2)).IsAntichain (ZFSet.sep (fun p => dom p = dom p₀) A) := by
    refine ⟨fun p hp => ?_, fun p hp q hq hne ⟨u, huP, hup, huq⟩ => ?_⟩
    · obtain ⟨hpA, hEq⟩ := ZFSet.mem_sep.mp hp
      exact (mem_fsDomain_iff_dom_subset hβM hαM hβSubα).mpr ⟨hAnti.1 hpA, hEq ▸ hdomSub⟩
    · obtain ⟨hpA, hEqP⟩ := ZFSet.mem_sep.mp hp
      obtain ⟨hqA, hEqQ⟩ := ZFSet.mem_sep.mp hq
      have hpβ := (mem_fsDomain_iff_dom_subset hβM hαM hβSubα).mpr ⟨hAnti.1 hpA, hEqP ▸ hdomSub⟩
      have hqβ := (mem_fsDomain_iff_dom_subset hβM hαM hβSubα).mpr ⟨hAnti.1 hqA, hEqQ ▸ hdomSub⟩
      exact hAnti.2 p hpA q hqA hne ⟨u, fsDomain_mono hβM hαM hβSubα huP,
        (lmaIter_le_iff_of_mem hα (ZFSet.mem_insert_of_mem _ hβ2) hβSubα huP hpβ).mpr hup,
        (lmaIter_le_iff_of_mem hα (ZFSet.mem_insert_of_mem _ hβ2) hβSubα huP hqβ).mpr huq⟩
  exact hFibUnc (hIH β hβα _ hFibM hFibAnti)

/-- Limit-stage subcase where `{ dom p | p ∈ A }` is uncountable: apply `delta_system_lemma`
and push the `Δ`-system restrictions down to stage `β < α` above the finite root `r`. -/
private theorem lmaIter_hasCCC_limit_delta {book α A D : ZFSet.{u}}
    (hBookM : book ∈ M) (hBookFunc : ZFSet.IsFunc (lmaLambda M) (lmaNicePreorders M) book)
    (hα : α ∈ insert (lmaLambda M) (lmaLambda M)) (hαNe : α ≠ ∅)
    (hαLim : ∀ β ∈ α, insert β β ∈ α)
    (hIH : ∀ β (hβα : β ∈ α), HasCCC M (lmaIterPoset M book hBookM hBookFunc β
      (ZFSet.mem_insert_of_mem _ (by
        rcases ZFSet.mem_insert_iff.mp hα with rfl | h
        · exact hβα
        · exact isOrdinal_lmaLambda.isTransitive _ h hβα))))
    (hAM : A ∈ M) (hAnti : (lmaIterPoset M book hBookM hBookFunc α hα).IsAntichain A)
    (hDM : D ∈ M) (hMemD : ∀ d, d ∈ D ↔ ∃ p ∈ A, d = dom p) (hDUnc : ¬ IsCountableIn M D) :
    False := by
  have hω2M : lmaLambda M ∈ M := lmaLambda_mem
  have hω2Ord : ZFSet.IsOrdinal (lmaLambda M) := isOrdinal_lmaLambda
  have hαM : α ∈ M := by
    rcases ZFSet.mem_insert_iff.mp hα with rfl | h
    · exact hω2M
    · exact TransitiveModel.trans hω2M h
  have hαSub : α ⊆ lmaLambda M := by
    rcases ZFSet.mem_insert_iff.mp hα with rfl | h
    · exact fun _ h => h
    · exact fun γ hγ => hω2Ord.isTransitive _ h hγ
  have hαOrd : ZFSet.IsOrdinal α := by
    rcases ZFSet.mem_insert_iff.mp hα with rfl | h
    · exact hω2Ord
    · exact hω2Ord.mem h
  have hDFin : ∀ d ∈ D, IsFiniteIn M d := fun d hd => by
    obtain ⟨p, hpA, rfl⟩ := (hMemD d).mp hd; exact ((mem_fsDomain hαM).mp (hAnti.1 hpA)).2.2.2
  obtain ⟨B, hBM, hBSubD, hBUnc, r, hrM, hDelta⟩ := delta_system_lemma hDM hDUnc hDFin
  have hTwo : ∃ d₁ ∈ B, ∃ d₂ ∈ B, d₁ ≠ d₂ := by
    by_contra hNo; push Not at hNo
    by_cases hNe : ∃ d₁, d₁ ∈ B
    · obtain ⟨d₁, hd₁⟩ := hNe
      exact hBUnc (isCountableIn_of_subset hBM
        (TransitiveModel.singleton_mem (TransitiveModel.trans hBM hd₁))
        (fun d hd => ZFSet.mem_singleton.mpr (hNo d hd d₁ hd₁))
        (isCountableIn_singleton (TransitiveModel.trans hBM hd₁)))
    · push Not at hNe
      exact hBUnc (isCountableIn_of_subset hBM (TransitiveModel.empty_mem M)
        (fun d hd => (hNe d hd).elim) isCountableIn_empty)
  obtain ⟨d₁, hd₁B, d₂, hd₂B, hdNe⟩ := hTwo
  have hrEq : r = d₁ ∩ d₂ := (hDelta d₁ hd₁B d₂ hd₂B hdNe).symm
  have hd₁Sub : d₁ ⊆ α := by
    obtain ⟨p, hpA, rfl⟩ := (hMemD d₁).mp (hBSubD hd₁B)
    exact ((mem_fsDomain_iff_dom_subset hαM hω2M hαSub).mp (hAnti.1 hpA)).2
  have hrSub : r ⊆ α := fun γ hγ => hd₁Sub (ZFSet.mem_inter.mp (hrEq ▸ hγ)).1
  have hrFin : IsFiniteIn M r := isFiniteIn_of_subset hrM (TransitiveModel.trans hBM hd₁B)
    (fun γ hγ => (ZFSet.mem_inter.mp (hrEq ▸ hγ)).1) (hDFin d₁ (hBSubD hd₁B))
  obtain ⟨β, hβα, hrSubβ⟩ := lma_exists_bound_finite_subset_limit hαOrd hαNe hαLim hrSub hrFin
  have hβ2 : β ∈ lmaLambda M := hαSub hβα
  have hβM : β ∈ M := TransitiveModel.trans hω2M hβ2
  have hβSubα : β ⊆ α := fun γ hγ => hαOrd.isTransitive _ hβα hγ
  let Pβ := lmaIterPoset M book hBookM hBookFunc β (ZFSet.mem_insert_of_mem _ hβ2)
  obtain ⟨γ, hγM, hγOrd, e, heM, heFunc, heSurj⟩ := TransitiveModel.choice hAM
  let ch := ZFSet.sep (fun pr => ∃ d ∈ B, ∃ p ∈ A, pr = ZFSet.pair d p ∧
      ∃ ξ ∈ γ, ZFSet.pair ξ p ∈ e ∧
        ((∀ δ ∈ dom p, δ ∈ d) ∧ ∀ δ ∈ d, δ ∈ dom p) ∧
        ∀ η ∈ ξ, ∀ p' ∈ A, ZFSet.pair η p' ∈ e →
          ¬ ((∀ δ ∈ dom p', δ ∈ d) ∧ ∀ δ ∈ d, δ ∈ dom p')) (ZFSet.prod B A)
  have hChM : ch ∈ M := by
    have hDomEq (pIdx dIdx : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        (∀ δ ∈ dom (ρ pIdx), δ ∈ ρ dIdx) ∧ ∀ δ ∈ ρ dIdx, δ ∈ dom (ρ pIdx)) :=
      (PureDelta0.ball_dom pIdx (PureDelta0.mem 0 (dIdx + 1))).and
        (PureDelta0.ball dIdx (PureDelta0.mem_dom 0 (pIdx + 1)))
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ d ∈ ρ 1, ∃ p ∈ ρ 2, ρ 0 = ZFSet.pair d p ∧
          ∃ ξ ∈ ρ 3, ZFSet.pair ξ p ∈ ρ 4 ∧
            ((∀ δ ∈ dom p, δ ∈ d) ∧ ∀ δ ∈ d, δ ∈ dom p) ∧
            ∀ η ∈ ξ, ∀ p' ∈ ρ 2, ZFSet.pair η p' ∈ ρ 4 →
              ¬ ((∀ δ ∈ dom p', δ ∈ d) ∧ ∀ δ ∈ d, δ ∈ dom p')) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex 5 ((PureDelta0.pair_mem 0 1 7).and ((hDomEq 1 2).and
          (PureDelta0.ball 0 (PureDelta0.ball 6 ((PureDelta0.pair_mem 1 0 9).imp
            (hDomEq 0 4).not))))))))
    have hD1 := hRaw.toDefinable1 (M := M) [B, A, γ, e] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem hBM hAM)
  have hChFunc : ZFSet.IsFunc B A ch := by
    refine ⟨ZFSet.sep_subset, fun d hdB => ?_⟩
    let S : Set Ordinal.{u} :=
      { o | ∃ ξ ∈ γ, o = ξ.rank ∧ ∃ p ∈ A, ZFSet.pair ξ p ∈ e ∧ dom p = d }
    have hSne : S.Nonempty := by
      obtain ⟨p, hpA, hpDom⟩ := (hMemD d).mp (hBSubD hdB)
      obtain ⟨ξ, hξγ, hξp⟩ := heSurj p hpA
      exact ⟨ξ.rank, ξ, hξγ, rfl, p, hpA, hξp, hpDom.symm⟩
    obtain ⟨ξ₀, hξ₀γ, hξ₀r, p₀, hp₀A, hξ₀p₀, hp₀Dom⟩ :=
      WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S hSne
    have hMin : ∀ η ∈ ξ₀, ∀ p' ∈ A, ZFSet.pair η p' ∈ e →
        ¬ ((∀ δ ∈ dom p', δ ∈ d) ∧ ∀ δ ∈ d, δ ∈ dom p') := by
      intro η hη p' hp'A hηp' ⟨h1, h2⟩
      have hEq : dom p' = d := ZFSet.ext fun δ => ⟨fun h => h1 δ h, fun h => h2 δ h⟩
      exact WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) S
        (show η.rank ∈ S from ⟨η, hγOrd.isTransitive _ hξ₀γ hη, rfl, p', hp'A, hηp', hEq⟩)
        (hξ₀r ▸ ZFSet.rank_lt_of_mem hη)
    refine ⟨p₀, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hdB, hp₀A⟩,
      d, hdB, p₀, hp₀A, rfl, ξ₀, hξ₀γ, hξ₀p₀,
      ⟨fun _ h => hp₀Dom ▸ h, fun _ h => hp₀Dom.symm ▸ h⟩, hMin⟩, fun p' hp' => ?_⟩
    obtain ⟨_, _, _, _, hp'A, hpq, ξ', hξ'γ, hξ'p', ⟨h1', h2'⟩, hMin'⟩ := ZFSet.mem_sep.mp hp'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq
    rcases ZFSet.IsOrdinal.mem_trichotomous (hγOrd.mem hξ'γ) (hγOrd.mem hξ₀γ) with hlt | rfl | hgt
    · exact (hMin ξ' hlt p' hp'A hξ'p' ⟨h1', h2'⟩).elim
    · exact (isFunction_of_isFunc heFunc).2 ξ' p' p₀ hξ'p' hξ₀p₀
    · exact (hMin' ξ₀ hgt p₀ hp₀A hξ₀p₀ ⟨fun _ h => hp₀Dom ▸ h, fun _ h => hp₀Dom.symm ▸ h⟩).elim
  let proj := ZFSet.sep (fun pr => ∃ d ∈ B, ∃ q ∈ Pβ.P, pr = ZFSet.pair d q ∧
      ∃ p ∈ A, ZFSet.pair d p ∈ ch ∧
        (∀ z ∈ q, z ∈ p ∧ ∃ δ ∈ β, ∃ η ∈ aleph1In M, z = ZFSet.pair δ η) ∧
        (∀ z ∈ p, (∃ δ ∈ β, ∃ η ∈ aleph1In M, z = ZFSet.pair δ η) → z ∈ q))
    (ZFSet.prod B Pβ.P)
  have hProjM : proj ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ d ∈ ρ 1, ∃ q ∈ ρ 2, ρ 0 = ZFSet.pair d q ∧
          ∃ p ∈ ρ 3, ZFSet.pair d p ∈ ρ 4 ∧
            (∀ z ∈ q, z ∈ p ∧ ∃ δ ∈ ρ 5, ∃ η ∈ ρ 6, z = ZFSet.pair δ η) ∧
            (∀ z ∈ p, (∃ δ ∈ ρ 5, ∃ η ∈ ρ 6, z = ZFSet.pair δ η) → z ∈ q)) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex 5 ((PureDelta0.pair_mem 2 0 7).and
          ((PureDelta0.ball 1 ((PureDelta0.mem 0 1).and
            (PureDelta0.bex 9 (PureDelta0.bex 11 (PureDelta0.isPair 1 0 2))))).and
           (PureDelta0.ball 0 ((PureDelta0.bex 9 (PureDelta0.bex 11
             (PureDelta0.isPair 1 0 2))).imp (PureDelta0.mem 0 2))))))))
    have hD1 := hRaw.toDefinable1 (M := M) [B, Pβ.P, A, ch, β, aleph1In M] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl | rfl <;>
        first | assumption | exact Pβ.P_mem | exact aleph1In_mem)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem hBM Pβ.P_mem)
  have hChDom : ∀ d ∈ B, apply ch d ∈ A ∧ dom (apply ch d) = d := by
    intro d hdB
    have hdp := pair_apply_mem (isFunction_of_isFunc hChFunc)
      ((dom_eq_of_isFunc hChFunc).symm ▸ hdB)
    obtain ⟨_, _, _, _, hpA, hpq, _, _, _, ⟨h1, h2⟩, _⟩ := ZFSet.mem_sep.mp hdp
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq
    exact ⟨hpA, ZFSet.ext fun δ => ⟨fun h => h1 δ h, fun h => h2 δ h⟩⟩
  have hNoComp : ∀ d₁ ∈ B, ∀ d₂ ∈ B, d₁ ≠ d₂ →
      ¬ Pβ.Compat (restrict (apply ch d₁) β) (restrict (apply ch d₂) β) := by
    intro d₁ hd₁ d₂ hd₂ hne ⟨u, huP, hu₁, hu₂⟩
    obtain ⟨hp₁A, hp₁Dom⟩ := hChDom d₁ hd₁
    obtain ⟨hp₂A, hp₂Dom⟩ := hChDom d₂ hd₂
    obtain ⟨hwDom, hw₁, hw₂⟩ := lmaIter_limit_amalgamate hα hβα (hAnti.1 hp₁A) (hAnti.1 hp₂A)
      (fun δ h1 h2 => hrSubβ (hDelta d₁ hd₁ d₂ hd₂ hne ▸
        ZFSet.mem_inter.mpr ⟨hp₁Dom ▸ h1, hp₂Dom ▸ h2⟩)) huP hu₁ hu₂
    have hpNe : apply ch d₁ ≠ apply ch d₂ := fun hEq => hne (by rw [← hp₁Dom, ← hp₂Dom, hEq])
    exact hAnti.2 _ hp₁A _ hp₂A hpNe ⟨_, hwDom, hw₁, hw₂⟩
  have hProjPair : ∀ d q, ZFSet.pair d q ∈ proj ↔ d ∈ B ∧ q = restrict (apply ch d) β := by
    intro d q; simp only [proj, ZFSet.mem_sep, ZFSet.pair_mem_prod]
    constructor
    · rintro ⟨_, d', hd'B, q', _, hpq, p, hpA, hdp, h1, h2⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq
      have hpEq : p = apply ch d := (apply_eq_of_mem (isFunction_of_isFunc hChFunc) hdp).symm
      subst hpEq
      refine ⟨hd'B, ZFSet.ext fun z => ?_⟩
      constructor
      · intro hz; obtain ⟨hzp, δ, hδβ, η, _, rfl⟩ := h1 z hz
        exact mem_restrict.mpr ⟨hzp, δ, hδβ, η, rfl⟩
      · intro hz; obtain ⟨hzp, δ, hδβ, η, rfl⟩ := mem_restrict.mp hz
        exact h2 _ hzp ⟨δ, hδβ, η,
          (ZFSet.pair_mem_prod.mp (((mem_fsDomain hαM).mp (hAnti.1 hpA)).2.1 hzp)).2, rfl⟩
    · rintro ⟨hdB, rfl⟩
      have hdp := pair_apply_mem (isFunction_of_isFunc hChFunc)
        ((dom_eq_of_isFunc hChFunc).symm ▸ hdB)
      have hpA := (hChDom d hdB).1
      have hqP := restrict_mem_fsDomain hαM hβM hβSubα (hAnti.1 hpA)
      exact ⟨⟨hdB, hqP⟩, d, hdB, _, hqP, rfl, apply ch d, hpA, hdp,
        fun z hz => by
          obtain ⟨hzp, δ, hδβ, η, rfl⟩ := mem_restrict.mp hz
          exact ⟨hzp, δ, hδβ, η,
            (ZFSet.pair_mem_prod.mp (((mem_fsDomain hαM).mp (hAnti.1 hpA)).2.1 hzp)).2, rfl⟩,
        fun z hzp ⟨δ, hδβ, η, _, hzeq⟩ => mem_restrict.mpr ⟨hzp, δ, hδβ, η, hzeq⟩⟩
  let R := ran proj
  have hRM : R ∈ M := ran_mem hProjM
  have hProjInj : HasInjectionIn M B R := by
    refine ⟨proj, hProjM, ⟨⟨fun pr hpr => by
      obtain ⟨d, _, q, _, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.sep_subset hpr)
      exact ZFSet.pair_mem_prod.mpr ⟨((hProjPair d q).mp hpr).1, mem_ran.mpr ⟨d, hpr⟩⟩,
      fun d hdB => ⟨restrict (apply ch d) β, (hProjPair d _).mpr ⟨hdB, rfl⟩,
        fun q' hq' => ((hProjPair d q').mp hq').2⟩⟩, fun d₁ _ d₂ _ q _ h1 h2 => ?_⟩⟩
    obtain ⟨hd₁, rfl⟩ := (hProjPair d₁ q).mp h1
    obtain ⟨hd₂, hEq⟩ := (hProjPair d₂ _).mp h2
    by_contra hne
    have hqP := restrict_mem_fsDomain hαM hβM hβSubα (hAnti.1 (hChDom d₁ hd₁).1)
    exact hNoComp d₁ hd₁ d₂ hd₂ hne ⟨_, hqP, Pβ.le_refl _ hqP, hEq ▸ Pβ.le_refl _ hqP⟩
  have hRAnti : Pβ.IsAntichain R := by
    refine ⟨fun q hq => by
      obtain ⟨d, hdq⟩ := mem_ran.mp hq
      exact (ZFSet.pair_mem_prod.mp (ZFSet.sep_subset hdq)).2,
      fun q₁ hq₁ q₂ hq₂ hne => ?_⟩
    obtain ⟨d₁, h1⟩ := mem_ran.mp hq₁; obtain ⟨d₂, h2⟩ := mem_ran.mp hq₂
    obtain ⟨hd₁, rfl⟩ := (hProjPair d₁ q₁).mp h1
    obtain ⟨hd₂, rfl⟩ := (hProjPair d₂ q₂).mp h2
    exact hNoComp d₁ hd₁ d₂ hd₂ (fun hEq => hne (hEq ▸ rfl))
  exact hBUnc (isCountableIn_of_hasInjectionIn hBM hRM hProjInj (hIH β hβα R hRM hRAnti))

/-- Limit step of CCC preservation (via `delta_system_lemma`). -/
private theorem lmaIter_hasCCC_limit {book α : ZFSet.{u}}
    (hBookM : book ∈ M) (hBookFunc : ZFSet.IsFunc (lmaLambda M) (lmaNicePreorders M) book)
    (hα : α ∈ insert (lmaLambda M) (lmaLambda M)) (hαNe : α ≠ ∅)
    (hαLim : ∀ β ∈ α, insert β β ∈ α)
    (hIH : ∀ β (hβα : β ∈ α), HasCCC M (lmaIterPoset M book hBookM hBookFunc β
      (ZFSet.mem_insert_of_mem _ (by
        rcases ZFSet.mem_insert_iff.mp hα with rfl | h
        · exact hβα
        · exact isOrdinal_lmaLambda.isTransitive _ h hβα)))) :
    HasCCC M (lmaIterPoset M book hBookM hBookFunc α hα) := by
  have hω2M : lmaLambda M ∈ M := lmaLambda_mem
  have hω2Ord : ZFSet.IsOrdinal (lmaLambda M) := isOrdinal_lmaLambda
  have hαM : α ∈ M := by
    rcases ZFSet.mem_insert_iff.mp hα with rfl | h
    · exact hω2M
    · exact TransitiveModel.trans hω2M h
  have hαSub : α ⊆ lmaLambda M := by
    rcases ZFSet.mem_insert_iff.mp hα with rfl | h
    · exact fun _ h => h
    · exact fun γ hγ => hω2Ord.isTransitive _ h hγ
  intro A hAM hAnti
  by_contra hUnc
  let D := ZFSet.sep (fun d => ∃ p ∈ A, (∀ γ ∈ d, γ ∈ dom p) ∧ ∀ γ ∈ dom p, γ ∈ d)
    (TransitiveModel.powersetIn M α)
  have hDM : D ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ p ∈ ρ 1, (∀ γ ∈ ρ 0, γ ∈ dom p) ∧ ∀ γ ∈ dom p, γ ∈ ρ 0) :=
      PureDelta0.bex 1 ((PureDelta0.ball 1 (PureDelta0.mem_dom 0 1)).and
        (PureDelta0.ball_dom 0 (PureDelta0.mem 0 2)))
    have hD1 := hRaw.toDefinable1 (M := M) [A]
      (fun z hz => by simp only [List.mem_singleton] at hz; exact hz ▸ hAM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero])
      (TransitiveModel.powersetIn_mem hαM)
  have hMemD : ∀ d, d ∈ D ↔ ∃ p ∈ A, d = dom p := by
    intro d; simp only [D, ZFSet.mem_sep, TransitiveModel.mem_powersetIn hαM]
    constructor
    · rintro ⟨_, p, hpA, h1, h2⟩
      exact ⟨p, hpA, ZFSet.ext fun γ => ⟨fun h => h1 γ h, fun h => h2 γ h⟩⟩
    · rintro ⟨p, hpA, rfl⟩
      have hpP := hAnti.1 hpA
      exact ⟨⟨dom_mem (TransitiveModel.trans hAM hpA),
        ((mem_fsDomain_iff_dom_subset hαM hω2M hαSub).mp hpP).2⟩,
        p, hpA, fun _ h => h, fun _ h => h⟩
  by_cases hDCnt : IsCountableIn M D
  · exact lmaIter_hasCCC_limit_cntDom hBookM hBookFunc hα hαNe hαLim hIH hAM hUnc hAnti hDM hMemD
      hDCnt
  · exact lmaIter_hasCCC_limit_delta hBookM hBookFunc hα hαNe hαLim hIH hAM hAnti hDM hMemD hDCnt

/-- **Solovay–Tennenbaum CCC Preservation Theorem:** Every stage `α ≤ ω₂^M` of the finite-support
ccc iteration `lmaIterPoset` has the countable chain condition in `M`. -/
theorem lmaIter_hasCCC (M : CTM.{u}) {book : ZFSet.{u}} (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (lmaLambda M.carrier) (lmaNicePreorders M.carrier) book) :
    ∀ (α : ZFSet.{u}) (hα : α ∈ insert (lmaLambda M.carrier) (lmaLambda M.carrier)),
      HasCCC M.carrier (lmaIterPoset M.carrier book hBookM hBookFunc α hα) := by
  intro α hα
  refine ZFSet.mem_wf.induction
    (C := fun γ => ∀ hγ : γ ∈ insert (lmaLambda M.carrier) (lmaLambda M.carrier),
      HasCCC M.carrier (lmaIterPoset M.carrier book hBookM hBookFunc γ hγ))
    α (fun γ ih hγ => ?_) hα
  have hω2Ord := isOrdinal_lmaLambda (M := M.carrier)
  have hγOrd : ZFSet.IsOrdinal γ := by
    rcases ZFSet.mem_insert_iff.mp hγ with rfl | h
    · exact hω2Ord
    · exact hω2Ord.mem h
  by_cases hZero : γ = ∅
  · subst hZero; exact lmaIter_hasCCC_zero hBookM hBookFunc
  · by_cases hLim : ∀ β ∈ γ, insert β β ∈ γ
    · exact lmaIter_hasCCC_limit hBookM hBookFunc hγ hZero hLim fun β hβ => ih β hβ _
    · push Not at hLim
      obtain ⟨β, hβγ, hInsNot⟩ := hLim
      have hγEq : γ = insert β β := by
        have hβOrd : ZFSet.IsOrdinal β := hγOrd.mem hβγ
        have hInsOrd : ZFSet.IsOrdinal (insert β β) :=
          ZFSet.isOrdinal_iff_forall_mem_isOrdinal.mpr
            ⟨fun x hx y hy => by
              rcases ZFSet.mem_insert_iff.mp hx with rfl | h
              · exact ZFSet.mem_insert_of_mem _ hy
              · exact ZFSet.mem_insert_of_mem _ (hβOrd.isTransitive _ h hy),
             fun x hx => by
              rcases ZFSet.mem_insert_iff.mp hx with rfl | h
              · exact hβOrd
              · exact hβOrd.mem h⟩
        rcases ZFSet.IsOrdinal.mem_trichotomous hInsOrd hγOrd with hlt | heq | hgt
        · exact (hInsNot hlt).elim
        · exact heq.symm
        · rcases ZFSet.mem_insert_iff.mp hgt with hEq | hLt
          · exact (ZFSet.mem_irrefl β (hEq ▸ hβγ)).elim
          · exact (ZFSet.mem_irrefl γ (hγOrd.isTransitive _ hβγ hLt)).elim
      have hβ2 : β ∈ lmaLambda M.carrier := by
        rcases ZFSet.mem_insert_iff.mp hγ with rfl | h
        · exact hβγ
        · exact hω2Ord.isTransitive _ h hβγ
      subst hγEq
      exact lmaIter_hasCCC_succ M hBookM hBookFunc hβ2 hγ
        (ih β (ZFSet.mem_insert _ _) (ZFSet.mem_insert_of_mem _ hβ2))


private theorem lmaIter_extend_subset {book α β : ZFSet.{u}} (hBookM : book ∈ M)
    (hBookFunc : ZFSet.IsFunc (lmaLambda M) (lmaNicePreorders M) book)
    (hα : α ∈ insert (lmaLambda M) (lmaLambda M)) (hβ : β ∈ insert (lmaLambda M) (lmaLambda M))
    (hβSubα : β ⊆ α) {K K' : Set ZFSet.{u}}
    (_hK : IsGeneric (lmaIterPoset M book hBookM hBookFunc β hβ) K)
    (_hK' : IsGeneric (lmaIterPoset M book hBookM hBookFunc α hα) K')
    (hInter : { p | p ∈ K' ∧ p ∈ fsDomain M β } = K) :
    genericExtension M (lmaIterPoset M book hBookM hBookFunc β hβ).P K ⊆
      genericExtension M (lmaIterPoset M book hBookM hBookFunc α hα).P K' := by
  have hαM : α ∈ M := by
    rcases ZFSet.mem_insert_iff.mp hα with rfl | h
    · exact lmaLambda_mem
    · exact TransitiveModel.trans lmaLambda_mem h
  have hβM : β ∈ M := by
    rcases ZFSet.mem_insert_iff.mp hβ with rfl | h
    · exact lmaLambda_mem
    · exact TransitiveModel.trans lmaLambda_mem h
  have hNameMono : ∀ (o : Ordinal.{u}) (τ : ZFSet.{u}), τ.rank = o →
      IsName (fsDomain M β) τ → IsName (fsDomain M α) τ := fun o =>
    WellFounded.induction (C := fun o => ∀ τ : ZFSet.{u}, τ.rank = o →
        IsName (fsDomain M β) τ → IsName (fsDomain M α) τ)
      (wellFounded_lt (α := Ordinal.{u})) o (fun o ih τ hr hτ => by
      rw [isName_iff] at hτ ⊢
      intro z hz
      obtain ⟨σ, p, rfl, hpβ, hσ⟩ := hτ z hz
      have hσLt : σ.rank < o := by
        rw [← hr]
        have h1 : σ ∈ ({σ} : ZFSet.{u}) := ZFSet.mem_singleton.mpr rfl
        have h2 : ({σ} : ZFSet.{u}) ∈ ZFSet.pair σ p := by unfold ZFSet.pair; simp
        exact lt_trans (lt_trans (ZFSet.rank_lt_of_mem h1) (ZFSet.rank_lt_of_mem h2))
          (ZFSet.rank_lt_of_mem hz)
      exact ⟨σ, p, rfl, fsDomain_mono hβM hαM hβSubα hpβ, ih σ.rank hσLt σ rfl hσ⟩)
  intro x ⟨τ, hτM, hτName, hxEq⟩
  exact ⟨τ, hτM, hNameMono τ.rank τ rfl hτName, by rw [val_eq_of_inter_eq hInter hτName, hxEq]⟩

/-- Every `F ∈ lmaNicePreorders M` is supported below some stage `α₂ < ω₂^M`. -/
private theorem lmaNicePreorder_support_bound {F : ZFSet.{u}} (hFN : F ∈ lmaNicePreorders M) :
    ∃ α₂ ∈ lmaLambda M, ∀ z ∈ ZFSet.prod (aleph1In M) (aleph1In M),
      ∀ t ∈ apply F z, t ∈ fsDomain M α₂ := by
  have hω1M : aleph1In M ∈ M := aleph1In_mem
  have hω2M : lmaLambda M ∈ M := lmaLambda_mem
  have hP2M : fsDomain M (lmaLambda M) ∈ M := fsDomain_mem hω2M
  have hFM : F ∈ M := TransitiveModel.trans lmaNicePreorders_mem hFN
  have hFFunc := ((TransitiveModel.mem_funsIn (TransitiveModel.prod_mem hω1M hω1M)
    (cntSubsetsIn_mem hP2M)).mp hFN).2
  -- Step 1: `T := ZFSet.sUnion (ran F) ⊆ P₂` has size `≤ ℵ₁^M`.
  let R := ran F
  have hRM : R ∈ M := ran_mem hFM
  have hRInj : HasInjectionIn M R (aleph1In M) := by
    have hSurj : HasSurjectionIn M (ZFSet.prod (aleph1In M) (aleph1In M)) R :=
      ⟨F, hFM, ⟨fun pr hpr => by
        obtain ⟨z, hz, S, _, rfl⟩ := ZFSet.mem_prod.mp (hFFunc.1 hpr)
        exact ZFSet.pair_mem_prod.mpr ⟨hz, mem_ran.mpr ⟨z, hpr⟩⟩, hFFunc.2⟩,
       fun S hSR => let ⟨z, hzS⟩ := mem_ran.mp hSR
        ⟨z, (ZFSet.pair_mem_prod.mp (hFFunc.1 hzS)).1, hzS⟩⟩
    exact hasInjectionIn_trans hRM (TransitiveModel.prod_mem hω1M hω1M) hω1M
      (hasInjectionIn_of_hasSurjectionIn hRM (TransitiveModel.prod_mem hω1M hω1M) hSurj)
      (hasInjectionIn_card_prod_self hω1M isCardinalIn_aleph1In (omega_subset_alephNatIn 1))
  let T := ZFSet.sUnion R
  have hTM : T ∈ M := TransitiveModel.sUnion_mem hRM
  have hTInj : HasInjectionIn M T (aleph1In M) :=
    hasInjectionIn_sUnion_of_aleph1 hRM hRInj fun S hSR => by
      obtain ⟨z, hzS⟩ := mem_ran.mp hSR
      obtain ⟨hSM, _, hSCnt⟩ :=
        (mem_cntSubsetsIn hP2M).mp (ZFSet.pair_mem_prod.mp (hFFunc.1 hzS)).2
      exact hasInjectionIn_trans hSM TransitiveModel.omega_mem hω1M hSCnt
        (hasInjectionIn_of_subset TransitiveModel.omega_mem omega_subset_aleph1In)
  have hTSub : T ⊆ fsDomain M (lmaLambda M) := fun t ht => by
    obtain ⟨S, hSR, htS⟩ := ZFSet.mem_sUnion.mp ht
    obtain ⟨z, hzS⟩ := mem_ran.mp hSR
    exact ((mem_cntSubsetsIn hP2M).mp (ZFSet.pair_mem_prod.mp (hFFunc.1 hzS)).2).2.1 htS
  -- Step 2: `D := { dom t | t ∈ T } ⊆ 𝒫^M(ω₂^M)` has size `≤ ℵ₁^M` and every `d ∈ D` is finite.
  let D := ZFSet.sep (fun d => ∃ t ∈ T, (∀ γ ∈ d, γ ∈ dom t) ∧ ∀ γ ∈ dom t, γ ∈ d)
    (TransitiveModel.powersetIn M (lmaLambda M))
  have hDM : D ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ t ∈ ρ 1, (∀ γ ∈ ρ 0, γ ∈ dom t) ∧ ∀ γ ∈ dom t, γ ∈ ρ 0) :=
      PureDelta0.bex 1 ((PureDelta0.ball 1 (PureDelta0.mem_dom 0 1)).and
        (PureDelta0.ball_dom 0 (PureDelta0.mem 0 2)))
    have hD1 := hRaw.toDefinable1 (M := M) [T]
      (fun z hz => by simp only [List.mem_singleton] at hz; exact hz ▸ hTM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero])
      (TransitiveModel.powersetIn_mem hω2M)
  have hMemD : ∀ d, d ∈ D ↔ ∃ t ∈ T, d = dom t := by
    intro d; simp only [D, ZFSet.mem_sep, TransitiveModel.mem_powersetIn hω2M]
    constructor
    · rintro ⟨_, t, htT, h1, h2⟩
      exact ⟨t, htT, ZFSet.ext fun γ => ⟨fun h => h1 γ h, fun h => h2 γ h⟩⟩
    · rintro ⟨t, htT, rfl⟩
      exact ⟨⟨dom_mem (TransitiveModel.trans hTM htT),
        ((mem_fsDomain_iff_dom_subset hω2M hω2M (fun _ h => h)).mp (hTSub htT)).2⟩,
        t, htT, fun _ h => h, fun _ h => h⟩
  let domMap := ZFSet.sep (fun pr => ∃ t ∈ T, ∃ d ∈ D, pr = ZFSet.pair t d ∧
      (∀ γ ∈ d, γ ∈ dom t) ∧ ∀ γ ∈ dom t, γ ∈ d) (ZFSet.prod T D)
  have hDomMapM : domMap ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ t ∈ ρ 1, ∃ d ∈ ρ 2, ρ 0 = ZFSet.pair t d ∧
          (∀ γ ∈ d, γ ∈ dom t) ∧ ∀ γ ∈ dom t, γ ∈ d) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        ((PureDelta0.ball 0 (PureDelta0.mem_dom 0 2)).and
         (PureDelta0.ball_dom 1 (PureDelta0.mem 0 1)))))
    have hD1 := hRaw.toDefinable1 (M := M) [T, D] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem hTM hDM)
  have hDInj : HasInjectionIn M D (aleph1In M) := by
    have hSurj : HasSurjectionIn M T D := by
      refine ⟨domMap, hDomMapM, ⟨ZFSet.sep_subset, fun t htT => ?_⟩, fun d hdD => ?_⟩
      · have hdD : dom t ∈ D := (hMemD _).mpr ⟨t, htT, rfl⟩
        refine ⟨dom t, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨htT, hdD⟩,
          t, htT, dom t, hdD, rfl, fun _ h => h, fun _ h => h⟩, fun d' hd' => ?_⟩
        obtain ⟨_, _, _, _, _, hpq, h1, h2⟩ := ZFSet.mem_sep.mp hd'
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq
        exact ZFSet.ext fun γ => ⟨fun h => h1 γ h, fun h => h2 γ h⟩
      · obtain ⟨t, htT, rfl⟩ := (hMemD d).mp hdD
        exact ⟨t, htT, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨htT, hdD⟩,
          t, htT, dom t, hdD, rfl, fun _ h => h, fun _ h => h⟩⟩
    exact hasInjectionIn_trans hDM hTM hω1M (hasInjectionIn_of_hasSurjectionIn hDM hTM hSurj) hTInj
  -- Step 3: `U := ZFSet.sUnion D ⊆ ω₂^M` has size `≤ ℵ₁^M`, hence is bounded below `α₂ ∈ ω₂^M`!
  let U := ZFSet.sUnion D
  have hUM : U ∈ M := TransitiveModel.sUnion_mem hDM
  have hUSub : U ⊆ lmaLambda M := fun γ hγ => by
    obtain ⟨d, hdD, hγd⟩ := ZFSet.mem_sUnion.mp hγ
    obtain ⟨t, htT, rfl⟩ := (hMemD d).mp hdD
    exact ((mem_fsDomain_iff_dom_subset hω2M hω2M (fun _ h => h)).mp (hTSub htT)).2 hγd
  have hUInj : HasInjectionIn M U (aleph1In M) :=
    hasInjectionIn_sUnion_of_aleph1 hDM hDInj fun d hdD => by
      obtain ⟨t, htT, rfl⟩ := (hMemD d).mp hdD
      have hFin := ((mem_fsDomain hω2M).mp (hTSub htT)).2.2.2
      exact hasInjectionIn_trans (dom_mem (TransitiveModel.trans hTM htT))
        TransitiveModel.omega_mem hω1M
        (isCountableIn_of_isFiniteIn (dom_mem (TransitiveModel.trans hTM htT)) hFin)
        (hasInjectionIn_of_subset TransitiveModel.omega_mem omega_subset_aleph1In)
  obtain ⟨α₂, hα₂2, hUSubα₂⟩ := lma_exists_bound_of_hasInjectionIn_aleph1 hUM hUSub hUInj
  have hα₂M : α₂ ∈ M := TransitiveModel.trans hω2M hα₂2
  have hα₂Sub : α₂ ⊆ lmaLambda M := fun γ hγ => isOrdinal_lmaLambda.isTransitive _ hα₂2 hγ
  refine ⟨α₂, hα₂2, fun z hz t ht => ?_⟩
  have hzApp := pair_apply_mem (isFunction_of_isFunc hFFunc) ((dom_eq_of_isFunc hFFunc).symm ▸ hz)
  have htT : t ∈ T := ZFSet.mem_sUnion.mpr ⟨apply F z, mem_ran.mpr ⟨z, hzApp⟩, ht⟩
  refine (mem_fsDomain_iff_dom_subset hα₂M hω2M hα₂Sub).mpr ⟨hTSub htT, fun γ hγ => ?_⟩
  exact hUSubα₂ (ZFSet.mem_sUnion.mpr ⟨dom t, (hMemD _).mpr ⟨t, htT, rfl⟩, hγ⟩)

/-- Given an injection `poset.P ↪ ω₁^M`, adjust it by swapping `e₀(poset.one)` and `∅` to get
an injection `e : poset.P ↪ ω₁^M` in `M` with `pair poset.one ∅ ∈ e`. -/
private theorem lmaIter_swap_inj (poset : ForcingPoset M)
    (hQInj : HasInjectionIn M poset.P (aleph1In M)) :
    ∃ e ∈ M, IsInjection poset.P (aleph1In M) e ∧ ZFSet.pair poset.one ∅ ∈ e := by
  have hω1M : aleph1In M ∈ M := aleph1In_mem
  have h01 : (∅ : ZFSet.{u}) ∈ aleph1In M := omega_subset_alephNatIn 1 (zfNat_mem_omega 0)
  obtain ⟨e₀, he₀M, he₀Inj⟩ := hQInj
  let a₁ := apply e₀ poset.one
  have ha₁1 : a₁ ∈ aleph1In M := (ZFSet.pair_mem_prod.mp (he₀Inj.1.1
    (pair_apply_mem (isFunction_of_isFunc he₀Inj.1)
      ((dom_eq_of_isFunc he₀Inj.1).symm ▸ poset.one_mem_P)))).2
  have ha₁M : a₁ ∈ M := TransitiveModel.trans hω1M ha₁1
  let e := ZFSet.sep (fun pr => ∃ p ∈ poset.P, ∃ ξ ∈ aleph1In M, pr = ZFSet.pair p ξ ∧
      ((ZFSet.pair p a₁ ∈ e₀ ∧ ξ = ∅) ∨
       (ZFSet.pair p ∅ ∈ e₀ ∧ ξ = a₁) ∨
       (ZFSet.pair p ξ ∈ e₀ ∧ ξ ≠ a₁ ∧ ξ ≠ ∅))) (ZFSet.prod poset.P (aleph1In M))
  have heM : e ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ p ∈ ρ 1, ∃ ξ ∈ ρ 2, ρ 0 = ZFSet.pair p ξ ∧
          ((ZFSet.pair p (ρ 4) ∈ ρ 3 ∧ ξ = ρ 5) ∨
           (ZFSet.pair p (ρ 5) ∈ ρ 3 ∧ ξ = ρ 4) ∨
           (ZFSet.pair p ξ ∈ ρ 3 ∧ ξ ≠ ρ 4 ∧ ξ ≠ ρ 5))) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (((PureDelta0.pair_mem 1 6 5).and (PureDelta0.eq 0 7)).or
         (((PureDelta0.pair_mem 1 7 5).and (PureDelta0.eq 0 6)).or
          ((PureDelta0.pair_mem 1 0 5).and
            ((PureDelta0.eq 0 6).not.and (PureDelta0.eq 0 7).not))))))
    have hD1 := hRaw.toDefinable1 (M := M) [poset.P, aleph1In M, e₀, a₁, ∅] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl
      · exact poset.P_mem
      · exact hω1M
      · exact he₀M
      · exact ha₁M
      · exact TransitiveModel.empty_mem M)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem poset.P_mem hω1M)
  refine ⟨e, heM, ⟨⟨ZFSet.sep_subset, fun p hp => ?_⟩, fun p₁ hp₁ p₂ hp₂ ξ _ h1 h2 => ?_⟩,
    ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨poset.one_mem_P, h01⟩,
      poset.one, poset.one_mem_P, ∅, h01, rfl,
      Or.inl ⟨pair_apply_mem (isFunction_of_isFunc he₀Inj.1)
        ((dom_eq_of_isFunc he₀Inj.1).symm ▸ poset.one_mem_P), rfl⟩⟩⟩
  · obtain ⟨η, hpη, _⟩ := he₀Inj.1.2 p hp
    have hη1 : η ∈ aleph1In M := (ZFSet.pair_mem_prod.mp (he₀Inj.1.1 hpη)).2
    by_cases hA : η = a₁
    · subst hA
      refine ⟨∅, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp, h01⟩,
        p, hp, ∅, h01, rfl, Or.inl ⟨hpη, rfl⟩⟩, fun ξ' hξ' => ?_⟩
      obtain ⟨_, _, _, _, _, hpq, ⟨_, rfl⟩ | ⟨h0, rfl⟩ | ⟨h', hne, _⟩⟩ := ZFSet.mem_sep.mp hξ'
      · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq; rfl
      · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq
        exact (isFunction_of_isFunc he₀Inj.1).2 p a₁ ∅ hpη h0
      · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq
        exact (hne ((isFunction_of_isFunc he₀Inj.1).2 p ξ' a₁ h' hpη)).elim
    · by_cases h0 : η = ∅
      · subst h0
        refine ⟨a₁, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp, ha₁1⟩,
          p, hp, a₁, ha₁1, rfl, Or.inr (Or.inl ⟨hpη, rfl⟩)⟩, fun ξ' hξ' => ?_⟩
        obtain ⟨_, _, _, _, _, hpq, ⟨ha, rfl⟩ | ⟨_, rfl⟩ | ⟨h', _, hne0⟩⟩ := ZFSet.mem_sep.mp hξ'
        · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq
          exact ((isFunction_of_isFunc he₀Inj.1).2 p a₁ ∅ ha hpη).symm
        · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq; rfl
        · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq
          exact (hne0 ((isFunction_of_isFunc he₀Inj.1).2 p ξ' ∅ h' hpη)).elim
      · refine ⟨η, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp, hη1⟩,
          p, hp, η, hη1, rfl, Or.inr (Or.inr ⟨hpη, hA, h0⟩)⟩, fun ξ' hξ' => ?_⟩
        obtain ⟨_, _, _, _, _, hpq, ⟨ha, _⟩ | ⟨hz, _⟩ | ⟨h', _, _⟩⟩ := ZFSet.mem_sep.mp hξ'
        · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp hpq
          exact (hA ((isFunction_of_isFunc he₀Inj.1).2 p η a₁ hpη ha)).elim
        · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp hpq
          exact (h0 ((isFunction_of_isFunc he₀Inj.1).2 p η ∅ hpη hz)).elim
        · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq
          exact (isFunction_of_isFunc he₀Inj.1).2 p ξ' η h' hpη
  · obtain ⟨_, _, _, _, _, hpq1, ⟨h1a, h1e⟩ | ⟨h1z, h1e⟩ | ⟨h1', h1na, h1nz⟩⟩ :=
      ZFSet.mem_sep.mp h1 <;>
      obtain ⟨_, _, _, _, _, hpq2, ⟨h2a, h2e⟩ | ⟨h2z, h2e⟩ | ⟨h2', h2na, h2nz⟩⟩ :=
      ZFSet.mem_sep.mp h2
    · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq1; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq2
      exact he₀Inj.2 p₁ hp₁ p₂ hp₂ a₁ ha₁1 h1a h2a
    · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq1; obtain ⟨rfl, hEq⟩ := ZFSet.pair_inj.mp hpq2
      have ha0 : a₁ = ∅ := h2e.symm.trans (hEq.symm.trans h1e)
      exact he₀Inj.2 p₁ hp₁ p₂ hp₂ ∅ h01 (ha0 ▸ h1a) h2z
    · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq1; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq2
      exact (h2nz h1e).elim
    · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq1; obtain ⟨rfl, hEq⟩ := ZFSet.pair_inj.mp hpq2
      have ha0 : a₁ = ∅ := h1e.symm.trans (hEq.trans h2e)
      exact he₀Inj.2 p₁ hp₁ p₂ hp₂ ∅ h01 h1z (ha0 ▸ h2a)
    · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq1; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq2
      exact he₀Inj.2 p₁ hp₁ p₂ hp₂ ∅ h01 h1z h2z
    · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq1; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq2
      exact (h2na h1e).elim
    · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq1; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq2
      exact (h1nz h2e).elim
    · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq1; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq2
      exact (h1na h2e).elim
    · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq1; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq2
      exact he₀Inj.2 p₁ hp₁ p₂ hp₂ ξ (ZFSet.pair_mem_prod.mp (he₀Inj.1.1 h1')).2 h1' h2'

/-- Transfer any ccc forcing poset `poset` of size `≤ ℵ₁^M` and nonempty family `𝒟` of
`≤ ℵ₁^M`-many dense sets to an equivalent ccc preorder `le ⊆ ω₁^M × ω₁^M` with top `∅`, together
with a retraction `π : ω₁^M → poset.P` (`π(∅) = poset.one`) and dense relation `E ⊆ ω₁^M × ω₁^M`. -/
private theorem lmaIter_transfer_poset (poset : ForcingPoset M) (hQCCC : HasCCC M poset)
    (hQInj : HasInjectionIn M poset.P (aleph1In M)) {𝒟 D₀ : ZFSet.{u}} (h𝒟M : 𝒟 ∈ M)
    (hD₀ : D₀ ∈ 𝒟) (h𝒟Inj : HasInjectionIn M 𝒟 (aleph1In M))
    (h𝒟Dense : ∀ D ∈ 𝒟, poset.IsDense D) :
    ∃ (le : ZFSet.{u}) (π : ZFSet.{u}) (E : ZFSet.{u}),
      le ∈ M ∧ le ⊆ ZFSet.prod (aleph1In M) (aleph1In M) ∧
      (∀ ξ ∈ aleph1In M, ZFSet.pair ξ ξ ∈ le) ∧
      (∀ ξ ∈ aleph1In M, ZFSet.pair ξ ∅ ∈ le) ∧
      (∀ ξ η ζ, ZFSet.pair ξ η ∈ le → ZFSet.pair η ζ ∈ le → ZFSet.pair ξ ζ ∈ le) ∧
      (∀ A ∈ M, A ⊆ aleph1In M →
        (∀ ξ ∈ A, ∀ η ∈ A, ξ ≠ η → ∀ ζ ∈ aleph1In M,
          ¬ (ZFSet.pair ζ ξ ∈ le ∧ ZFSet.pair ζ η ∈ le)) → IsCountableIn M A) ∧
      π ∈ M ∧ ZFSet.IsFunc (aleph1In M) poset.P π ∧
      apply π ∅ = poset.one ∧
      (∀ ξ ∈ aleph1In M, ∀ η ∈ aleph1In M,
        ZFSet.pair ξ η ∈ le ↔ poset.Le (apply π ξ) (apply π η)) ∧
      E ∈ M ∧ E ⊆ ZFSet.prod (aleph1In M) (aleph1In M) ∧
      (∀ γ ∈ aleph1In M, ∀ ξ ∈ aleph1In M, ∃ η ∈ aleph1In M,
        ZFSet.pair γ η ∈ E ∧ ZFSet.pair η ξ ∈ le) ∧
      (∀ D ∈ 𝒟, ∃ γ ∈ aleph1In M, ∀ ξ ∈ aleph1In M, ZFSet.pair γ ξ ∈ E → apply π ξ ∈ D) := by
  have hω1M : aleph1In M ∈ M := aleph1In_mem
  have h01 : (∅ : ZFSet.{u}) ∈ aleph1In M := omega_subset_alephNatIn 1 (zfNat_mem_omega 0)
  obtain ⟨e, heM, heInj, heOne⟩ := lmaIter_swap_inj poset hQInj
  -- Build retraction `π : ω₁^M → poset.P` sending `e(p) ↦ p` and `ξ ∉ ran e ↦ poset.one`.
  let π := ZFSet.sep (fun pr => ∃ ξ ∈ aleph1In M, ∃ p ∈ poset.P, pr = ZFSet.pair ξ p ∧
      (ZFSet.pair p ξ ∈ e ∨ ((∀ p' ∈ poset.P, ZFSet.pair p' ξ ∉ e) ∧ p = poset.one)))
    (ZFSet.prod (aleph1In M) poset.P)
  have hπM : π ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ ξ ∈ ρ 1, ∃ p ∈ ρ 2, ρ 0 = ZFSet.pair ξ p ∧
          (ZFSet.pair p ξ ∈ ρ 3 ∨ ((∀ p' ∈ ρ 2, ZFSet.pair p' ξ ∉ ρ 3) ∧ p = ρ 4))) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        ((PureDelta0.pair_mem 0 1 5).or
          ((PureDelta0.ball 4 (PureDelta0.pair_mem 0 2 6).not).and (PureDelta0.eq 0 6)))))
    have hD1 := hRaw.toDefinable1 (M := M) [aleph1In M, poset.P, e, poset.one] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl
      · exact hω1M
      · exact poset.P_mem
      · exact heM
      · exact poset.one_mem)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem hω1M poset.P_mem)
  have hπFunc : ZFSet.IsFunc (aleph1In M) poset.P π := by
    refine ⟨ZFSet.sep_subset, fun ξ hξ => ?_⟩
    by_cases hHit : ∃ p ∈ poset.P, ZFSet.pair p ξ ∈ e
    · obtain ⟨p, hp, hpξ⟩ := hHit
      refine ⟨p, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, hp⟩,
        ξ, hξ, p, hp, rfl, Or.inl hpξ⟩, fun p' hp' => ?_⟩
      obtain ⟨_, _, _, _, hp'P, hpq, hp'ξ | ⟨hNo, _⟩⟩ := ZFSet.mem_sep.mp hp'
      · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq; exact heInj.2 p' hp'P p hp ξ hξ hp'ξ hpξ
      · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp hpq; exact (hNo p hp hpξ).elim
    · have hNo : ∀ p' ∈ poset.P, ZFSet.pair p' ξ ∉ e := fun p' hp' h => hHit ⟨p', hp', h⟩
      refine ⟨poset.one, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, poset.one_mem_P⟩,
        ξ, hξ, poset.one, poset.one_mem_P, rfl, Or.inr ⟨hNo, rfl⟩⟩, fun p' hp' => ?_⟩
      obtain ⟨_, _, _, _, hp'P, hpq, hp'ξ | ⟨_, rfl⟩⟩ := ZFSet.mem_sep.mp hp'
      · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq; exact (hNo p' hp'P hp'ξ).elim
      · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq; rfl
  have hπe : ∀ p ∈ poset.P, apply π (apply e p) = p := fun p hp => by
    have hpe := pair_apply_mem (isFunction_of_isFunc heInj.1) ((dom_eq_of_isFunc heInj.1).symm ▸ hp)
    have hξ1 := (ZFSet.pair_mem_prod.mp (heInj.1.1 hpe)).2
    exact apply_eq_of_mem (isFunction_of_isFunc hπFunc)
      (ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ1, hp⟩, _, hξ1, p, hp, rfl, Or.inl hpe⟩)
  have hπ0 : apply π ∅ = poset.one := apply_eq_of_mem (isFunction_of_isFunc hπFunc)
    (ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨h01, poset.one_mem_P⟩,
      ∅, h01, poset.one, poset.one_mem_P, rfl, Or.inl heOne⟩)
  -- Pull back `poset.le` along `π` to `le ⊆ ω₁ × ω₁`.
  let le := ZFSet.sep (fun pr => ∃ ξ ∈ aleph1In M, ∃ η ∈ aleph1In M, pr = ZFSet.pair ξ η ∧
      ∃ p ∈ poset.P, ∃ q ∈ poset.P, ZFSet.pair ξ p ∈ π ∧ ZFSet.pair η q ∈ π ∧
        ZFSet.pair p q ∈ poset.le) (ZFSet.prod (aleph1In M) (aleph1In M))
  have hleM : le ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ ξ ∈ ρ 1, ∃ η ∈ ρ 1, ρ 0 = ZFSet.pair ξ η ∧
          ∃ p ∈ ρ 2, ∃ q ∈ ρ 2, ZFSet.pair ξ p ∈ ρ 3 ∧ ZFSet.pair η q ∈ ρ 3 ∧
            ZFSet.pair p q ∈ ρ 4) :=
      PureDelta0.bex 1 (PureDelta0.bex 2 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex 4 (PureDelta0.bex 5 ((PureDelta0.pair_mem 3 1 7).and
          ((PureDelta0.pair_mem 2 0 7).and (PureDelta0.pair_mem 1 0 8)))))))
    have hD1 := hRaw.toDefinable1 (M := M) [aleph1In M, poset.P, π, poset.le] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl
      · exact hω1M
      · exact poset.P_mem
      · exact hπM
      · exact poset.le_mem)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem hω1M hω1M)
  have hleIff : ∀ ξ ∈ aleph1In M, ∀ η ∈ aleph1In M,
      ZFSet.pair ξ η ∈ le ↔ poset.Le (apply π ξ) (apply π η) := by
    intro ξ hξ η hη
    have hξp := pair_apply_mem (isFunction_of_isFunc hπFunc) ((dom_eq_of_isFunc hπFunc).symm ▸ hξ)
    have hηq := pair_apply_mem (isFunction_of_isFunc hπFunc) ((dom_eq_of_isFunc hπFunc).symm ▸ hη)
    simp only [le, ZFSet.mem_sep, ZFSet.pair_mem_prod]
    constructor
    · rintro ⟨_, _, _, _, _, hpq, p, _, q, _, h1, h2, hle⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq
      rw [apply_eq_of_mem (isFunction_of_isFunc hπFunc) h1,
        apply_eq_of_mem (isFunction_of_isFunc hπFunc) h2]; exact hle
    · intro hle
      exact ⟨⟨hξ, hη⟩, ξ, hξ, η, hη, rfl, apply π ξ, (ZFSet.pair_mem_prod.mp (hπFunc.1 hξp)).2,
        apply π η, (ZFSet.pair_mem_prod.mp (hπFunc.1 hηq)).2, hξp, hηq, hle⟩
  -- Enumerate `𝒟` by `d : ω₁^M ↠ 𝒟` and build `E := { (γ, ξ) | apply π ξ ∈ apply d γ }`.
  obtain ⟨d, hdM, hdFunc, hdSurj⟩ := hasSurjectionIn_of_hasInjectionIn h𝒟M hω1M hD₀ h𝒟Inj
  let E := ZFSet.sep (fun pr => ∃ γ ∈ aleph1In M, ∃ ξ ∈ aleph1In M, pr = ZFSet.pair γ ξ ∧
      ∃ D ∈ 𝒟, ZFSet.pair γ D ∈ d ∧ ∃ p ∈ poset.P, ZFSet.pair ξ p ∈ π ∧ p ∈ D)
    (ZFSet.prod (aleph1In M) (aleph1In M))
  have hEM : E ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ γ ∈ ρ 1, ∃ ξ ∈ ρ 1, ρ 0 = ZFSet.pair γ ξ ∧
          ∃ D ∈ ρ 2, ZFSet.pair γ D ∈ ρ 3 ∧ ∃ p ∈ ρ 4, ZFSet.pair ξ p ∈ ρ 5 ∧ p ∈ D) :=
      PureDelta0.bex 1 (PureDelta0.bex 2 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex 4 ((PureDelta0.pair_mem 2 0 6).and
          (PureDelta0.bex 7 ((PureDelta0.pair_mem 2 0 9).and (PureDelta0.mem 0 1)))))))
    have hD1 := hRaw.toDefinable1 (M := M) [aleph1In M, 𝒟, d, poset.P, π] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl
      · exact hω1M
      · exact h𝒟M
      · exact hdM
      · exact poset.P_mem
      · exact hπM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem hω1M hω1M)
  refine ⟨le, π, E, hleM, ZFSet.sep_subset,
    fun ξ hξ => (hleIff ξ hξ ξ hξ).mpr (poset.le_refl _ (ZFSet.pair_mem_prod.mp
      (hπFunc.1 (pair_apply_mem (isFunction_of_isFunc hπFunc)
        ((dom_eq_of_isFunc hπFunc).symm ▸ hξ)))).2),
    fun ξ hξ => (hleIff ξ hξ ∅ h01).mpr (hπ0 ▸ poset.le_one _ (ZFSet.pair_mem_prod.mp
      (hπFunc.1 (pair_apply_mem (isFunction_of_isFunc hπFunc)
        ((dom_eq_of_isFunc hπFunc).symm ▸ hξ)))).2),
    fun ξ η ζ h1 h2 => by
      have hξ := (ZFSet.pair_mem_prod.mp (ZFSet.sep_subset h1)).1
      have hη := (ZFSet.pair_mem_prod.mp (ZFSet.sep_subset h1)).2
      have hζ := (ZFSet.pair_mem_prod.mp (ZFSet.sep_subset h2)).2
      exact (hleIff ξ hξ ζ hζ).mpr
        (poset.le_trans ((hleIff ξ hξ η hη).mp h1) ((hleIff η hη ζ hζ).mp h2)),
    fun A hAM hASub hAAnti => ?_, hπM, hπFunc, hπ0, hleIff, hEM, ZFSet.sep_subset,
    fun γ hγ ξ hξ => ?_, fun D hD𝒟 => ?_⟩
  · -- CCC of `le`: `π ↾ A` injects `A` into a `poset`-antichain `ran (restrict π A)`.
    let rπ := restrict π A
    have hrπM : rπ ∈ M := restrict_mem hπM hAM
    let B := ran rπ
    have hBM : B ∈ M := ran_mem hrπM
    have hBAnti : poset.IsAntichain B := by
      refine ⟨fun p hp => by
        obtain ⟨ξ, hξp⟩ := mem_ran.mp hp
        exact (ZFSet.pair_mem_prod.mp (hπFunc.1 (mem_restrict.mp hξp).1)).2,
        fun p₁ hp₁ p₂ hp₂ hne ⟨r, hrP, hr1, hr2⟩ => ?_⟩
      obtain ⟨ξ₁, h1⟩ := mem_ran.mp hp₁; obtain ⟨ξ₂, h2⟩ := mem_ran.mp hp₂
      have hξ₁A : ξ₁ ∈ A := let ⟨_, ξ', hξ'A, _, hEq⟩ := mem_restrict.mp h1
        (ZFSet.pair_inj.mp hEq).1 ▸ hξ'A
      have hξ₂A : ξ₂ ∈ A := let ⟨_, ξ', hξ'A, _, hEq⟩ := mem_restrict.mp h2
        (ZFSet.pair_inj.mp hEq).1 ▸ hξ'A
      have hp₁Eq : p₁ = apply π ξ₁ :=
        (apply_eq_of_mem (isFunction_of_isFunc hπFunc) (mem_restrict.mp h1).1).symm
      have hp₂Eq : p₂ = apply π ξ₂ :=
        (apply_eq_of_mem (isFunction_of_isFunc hπFunc) (mem_restrict.mp h2).1).symm
      have hξNe : ξ₁ ≠ ξ₂ := fun hEq => hne (by rw [hp₁Eq, hp₂Eq, hEq])
      have hζ1 : apply e r ∈ aleph1In M := (ZFSet.pair_mem_prod.mp (heInj.1.1
        (pair_apply_mem (isFunction_of_isFunc heInj.1) ((dom_eq_of_isFunc heInj.1).symm ▸ hrP)))).2
      exact hAAnti ξ₁ hξ₁A ξ₂ hξ₂A hξNe (apply e r) hζ1
        ⟨(hleIff _ hζ1 ξ₁ (hASub hξ₁A)).mpr (by rw [hπe r hrP, ← hp₁Eq]; exact hr1),
         (hleIff _ hζ1 ξ₂ (hASub hξ₂A)).mpr (by rw [hπe r hrP, ← hp₂Eq]; exact hr2)⟩
    have hrπInj : HasInjectionIn M A B := ⟨rπ, hrπM, ⟨fun pr hpr => by
        obtain ⟨_, ξ, hξA, p, rfl⟩ := mem_restrict.mp hpr
        exact ZFSet.pair_mem_prod.mpr ⟨hξA, mem_ran.mpr ⟨ξ, hpr⟩⟩,
        fun ξ hξA => let ⟨p, hξp, hu⟩ := hπFunc.2 ξ (hASub hξA)
          ⟨p, mem_restrict.mpr ⟨hξp, ξ, hξA, p, rfl⟩, fun p' hp' => hu p' (mem_restrict.mp hp').1⟩⟩,
      fun ξ₁ hξ₁ ξ₂ hξ₂ p _ h1 h2 => by
        by_contra hne
        have hp1 := apply_eq_of_mem (isFunction_of_isFunc hπFunc) (mem_restrict.mp h1).1
        have hp2 := apply_eq_of_mem (isFunction_of_isFunc hπFunc) (mem_restrict.mp h2).1
        have hpP : p ∈ poset.P := (ZFSet.pair_mem_prod.mp (hπFunc.1 (mem_restrict.mp h1).1)).2
        exact hAAnti ξ₁ hξ₁ ξ₂ hξ₂ hne ξ₁ (hASub hξ₁)
          ⟨(hleIff ξ₁ (hASub hξ₁) ξ₁ (hASub hξ₁)).mpr (hp1 ▸ poset.le_refl p hpP),
           (hleIff ξ₁ (hASub hξ₁) ξ₂ (hASub hξ₂)).mpr (hp1 ▸ hp2 ▸ poset.le_refl p hpP)⟩⟩
    exact isCountableIn_of_hasInjectionIn hAM hBM hrπInj (hQCCC B hBM hBAnti)
  · obtain ⟨D, hγD, _⟩ := hdFunc.2 γ hγ
    have hD𝒟 : D ∈ 𝒟 := (ZFSet.pair_mem_prod.mp (hdFunc.1 hγD)).2
    have hpP : apply π ξ ∈ poset.P := (ZFSet.pair_mem_prod.mp (hπFunc.1
      (pair_apply_mem (isFunction_of_isFunc hπFunc) ((dom_eq_of_isFunc hπFunc).symm ▸ hξ)))).2
    obtain ⟨q, hqD, hqp⟩ := h𝒟Dense D hD𝒟 (apply π ξ) hpP
    have hqP : q ∈ poset.P := hqp.mem_left
    have hη1 : apply e q ∈ aleph1In M := (ZFSet.pair_mem_prod.mp (heInj.1.1
      (pair_apply_mem (isFunction_of_isFunc heInj.1) ((dom_eq_of_isFunc heInj.1).symm ▸ hqP)))).2
    have hPair : ZFSet.pair (apply e q) q ∈ π := by
      have hApp := pair_apply_mem (isFunction_of_isFunc hπFunc)
        ((dom_eq_of_isFunc hπFunc).symm ▸ hη1)
      rw [hπe q hqP] at hApp; exact hApp
    refine ⟨apply e q, hη1, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hγ, hη1⟩,
      γ, hγ, apply e q, hη1, rfl, D, hD𝒟, hγD, q, hqP, hPair, hqD⟩,
      (hleIff _ hη1 ξ hξ).mpr (by rw [hπe q hqP]; exact hqp)⟩
  · obtain ⟨γ, hγ1, hγD⟩ := hdSurj D hD𝒟
    refine ⟨γ, hγ1, fun ξ hξ hE => ?_⟩
    obtain ⟨_, _, _, _, _, hpq, D', _, hγD', p, _, hξp, hpD'⟩ := ZFSet.mem_sep.mp hE
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq
    rw [apply_eq_of_mem (isFunction_of_isFunc hπFunc) hξp,
      ← (isFunction_of_isFunc hdFunc).2 γ D' D hγD' hγD]
    exact hpD'

/-- Pure `Δ₀` witness for `FSNameMem` on `P₂` (env: `0=p, 1=ξ, 2=η, 3=P₂, 4=le₂, 5=F`). -/
private theorem pureDelta0_lmaNameMem_P2 :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∀ q ∈ ρ 3, ZFSet.pair q (ρ 0) ∈ ρ 4 →
        ∃ r ∈ ρ 3, ZFSet.pair r q ∈ ρ 4 ∧
          ∃ S ∈ ran (ρ 5), ZFSet.pair (ZFSet.pair (ρ 1) (ρ 2)) S ∈ ρ 5 ∧
            ∃ t ∈ S, t ∈ ρ 3 ∧ ZFSet.pair r t ∈ ρ 4) := by
  have hPM (a b v f : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ZFSet.pair (ZFSet.pair (ρ a) (ρ b)) (ρ v) ∈ ρ f) :=
    (PureDelta0.bex_pair_mem f ((PureDelta0.isPair (a + 2) (b + 2) 1).and
      (PureDelta0.eq 0 (v + 2)))).of_iff fun ρ =>
        ⟨fun ⟨u, w, huw, hu, hw⟩ => by
          simp only [envCons_zero, envCons_succ] at hu hw; rw [hu, hw] at huw; exact huw,
         fun h => ⟨ZFSet.pair (ρ a) (ρ b), ρ v, h, rfl, rfl⟩⟩
  exact PureDelta0.ball 3 ((PureDelta0.pair_mem 0 1 5).imp
    (PureDelta0.bex 4 ((PureDelta0.pair_mem 0 1 6).and
      (PureDelta0.bex_ran 7 ((hPM 4 5 0 8).and
        (PureDelta0.bex 0 ((PureDelta0.mem 0 7).and (PureDelta0.pair_mem 2 0 8))))))))

/-- Pure `Δ₀` witness for `FSInA` on `P₂` (env: `0=p, 1=ξ, 2=g, 3=P₂, 4=le₂`). -/
private theorem pureDelta0_lmaInA_P2 :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∀ q ∈ ρ 3, ZFSet.pair q (ρ 0) ∈ ρ 4 →
        ∃ r ∈ ρ 3, ZFSet.pair r q ∈ ρ 4 ∧
          ∃ S ∈ ran (ρ 2), ZFSet.pair (ρ 1) S ∈ ρ 2 ∧
            ∃ t ∈ S, t ∈ ρ 3 ∧ ZFSet.pair r t ∈ ρ 4) :=
  PureDelta0.ball 3 ((PureDelta0.pair_mem 0 1 5).imp
    (PureDelta0.bex 4 ((PureDelta0.pair_mem 0 1 6).and
      (PureDelta0.bex_ran 4 ((PureDelta0.pair_mem 4 0 5).and
        (PureDelta0.bex 0 ((PureDelta0.mem 0 7).and (PureDelta0.pair_mem 2 0 8))))))))

/-- Helper: finds a condition `p_pre ∈ G` forcing `F` to be a preorder on `ω₁^M` with top `∅`. -/
private theorem lmaIter_condition_preorder (M : CTM.{u}) {book F : ZFSet.{u}}
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (lmaLambda M.carrier) (lmaNicePreorders M.carrier) book)
    (hFN : F ∈ lmaNicePreorders M.carrier) {G : Set ZFSet.{u}}
    (hG : IsGeneric (lmaIterPoset M.carrier book hBookM hBookFunc (lmaLambda M.carrier)
      (ZFSet.mem_insert _ _)) G)
    (hReflG : ∀ ξ ∈ aleph1In M.carrier, ZFSet.pair ξ ξ ∈
      fsEvalRel M.carrier F (genericSet (lmaIterPoset M.carrier book hBookM hBookFunc
        (lmaLambda M.carrier) (ZFSet.mem_insert _ _)) G))
    (hTopG : ∀ ξ ∈ aleph1In M.carrier, ZFSet.pair ξ ∅ ∈
      fsEvalRel M.carrier F (genericSet (lmaIterPoset M.carrier book hBookM hBookFunc
        (lmaLambda M.carrier) (ZFSet.mem_insert _ _)) G))
    (hTransG : ∀ ξ η ζ,
      ZFSet.pair ξ η ∈ fsEvalRel M.carrier F (genericSet (lmaIterPoset M.carrier book hBookM
        hBookFunc (lmaLambda M.carrier) (ZFSet.mem_insert _ _)) G) →
      ZFSet.pair η ζ ∈ fsEvalRel M.carrier F (genericSet (lmaIterPoset M.carrier book hBookM
        hBookFunc (lmaLambda M.carrier) (ZFSet.mem_insert _ _)) G) →
      ZFSet.pair ξ ζ ∈ fsEvalRel M.carrier F (genericSet (lmaIterPoset M.carrier book hBookM
        hBookFunc (lmaLambda M.carrier) (ZFSet.mem_insert _ _)) G)) :
    ∃ p_pre ∈ G,
      ∀ (H : Set ZFSet.{u}),
        IsGeneric (lmaIterPoset M.carrier book hBookM hBookFunc (lmaLambda M.carrier)
          (ZFSet.mem_insert _ _)) H → p_pre ∈ H →
        let RH := fsEvalRel M.carrier F (genericSet (lmaIterPoset M.carrier book hBookM hBookFunc
          (lmaLambda M.carrier) (ZFSet.mem_insert _ _)) H)
        (∀ ξ ∈ aleph1In M.carrier, ZFSet.pair ξ ξ ∈ RH) ∧
        (∀ ξ ∈ aleph1In M.carrier, ZFSet.pair ξ ∅ ∈ RH) ∧
        (∀ ξ η ζ, ZFSet.pair ξ η ∈ RH → ZFSet.pair η ζ ∈ RH → ZFSet.pair ξ ζ ∈ RH) := by
  let hω2Ins : lmaLambda M.carrier ∈ insert (lmaLambda M.carrier) (lmaLambda M.carrier) :=
    ZFSet.mem_insert _ _
  let P₂ := lmaIterPoset M.carrier book hBookM hBookFunc (lmaLambda M.carrier) hω2Ins
  have hω1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have h01 : (∅ : ZFSet.{u}) ∈ aleph1In M.carrier := omega_subset_alephNatIn 1 (zfNat_mem_omega 0)
  have hP2M : P₂.P ∈ M.carrier := P₂.P_mem
  have hFM : F ∈ M.carrier := TransitiveModel.trans lmaNicePreorders_mem hFN
  have hFFunc := ((TransitiveModel.mem_funsIn (TransitiveModel.prod_mem hω1M hω1M)
    (cntSubsetsIn_mem hP2M)).mp hFN).2
  have hMemIff : ∀ p ξ η, ξ ∈ aleph1In M.carrier → η ∈ aleph1In M.carrier →
      (FSNameMem P₂.P P₂.le F p ξ η ↔
        ∀ q ∈ P₂.P, ZFSet.pair q p ∈ P₂.le → ∃ r ∈ P₂.P, ZFSet.pair r q ∈ P₂.le ∧
          ∃ S ∈ ran F, ZFSet.pair (ZFSet.pair ξ η) S ∈ F ∧
            ∃ t ∈ S, t ∈ P₂.P ∧ ZFSet.pair r t ∈ P₂.le) := by
    intro p ξ η hξ hη
    have hFapp := pair_apply_mem (isFunction_of_isFunc hFFunc)
      ((dom_eq_of_isFunc hFFunc).symm ▸ ZFSet.pair_mem_prod.mpr ⟨hξ, hη⟩)
    simp only [FSNameMem]
    exact forall_congr' fun q => imp_congr_right fun _ => imp_congr_right fun _ =>
      exists_congr fun r => and_congr_right fun _ => and_congr_right fun _ =>
      ⟨fun ⟨t, ht, htP, hrt⟩ => ⟨apply F (ZFSet.pair ξ η), mem_ran.mpr ⟨_, hFapp⟩, hFapp,
         t, ht, htP, hrt⟩,
       fun ⟨S, _, hFS, t, ht, htP, hrt⟩ =>
         ⟨t, ((isFunction_of_isFunc hFFunc).2 _ S _ hFS hFapp) ▸ ht, htP, hrt⟩⟩
  let PreAt (p : ZFSet.{u}) : Prop :=
    (∀ ξ ∈ aleph1In M.carrier, FSNameMem P₂.P P₂.le F p ξ ξ) ∧
    (∀ ξ ∈ aleph1In M.carrier, FSNameMem P₂.P P₂.le F p ξ ∅) ∧
    (∀ q ∈ P₂.P, P₂.Le q p → ∀ ξ ∈ aleph1In M.carrier, ∀ η ∈ aleph1In M.carrier,
      ∀ ζ ∈ aleph1In M.carrier, FSNameMem P₂.P P₂.le F q ξ η →
        FSNameMem P₂.P P₂.le F q η ζ → FSNameMem P₂.P P₂.le F q ξ ζ)
  let Dpre := ZFSet.sep (fun p => PreAt p ∨
      (∃ ξ ∈ aleph1In M.carrier, (∀ r ∈ P₂.P, P₂.Le r p → ¬ FSNameMem P₂.P P₂.le F r ξ ξ) ∨
        (∀ r ∈ P₂.P, P₂.Le r p → ¬ FSNameMem P₂.P P₂.le F r ξ ∅)) ∨
      (∃ ξ ∈ aleph1In M.carrier, ∃ η ∈ aleph1In M.carrier, ∃ ζ ∈ aleph1In M.carrier,
        FSNameMem P₂.P P₂.le F p ξ η ∧ FSNameMem P₂.P P₂.le F p η ζ ∧
        ∀ r ∈ P₂.P, P₂.Le r p → ¬ FSNameMem P₂.P P₂.le F r ξ ζ)) P₂.P
  have hDpreM : Dpre ∈ M.carrier := by
    let m (pI ξI ηI d : ℕ) : ℕ → ℕ
      | 0 => pI | 1 => ξI | 2 => ηI | 3 => 2 + d | 4 => 3 + d | _ => 4 + d
    have hGood : PureDelta0 _ :=
      (PureDelta0.ball 1 (pureDelta0_lmaNameMem_P2.reindex (m 1 0 0 1))).and
      ((PureDelta0.ball 1 (pureDelta0_lmaNameMem_P2.reindex (m 1 0 6 1))).and
       (PureDelta0.ball 2 ((PureDelta0.pair_mem 0 1 4).imp
         (PureDelta0.ball 2 (PureDelta0.ball 3 (PureDelta0.ball 4
           ((pureDelta0_lmaNameMem_P2.reindex (m 3 2 1 4)).imp
            ((pureDelta0_lmaNameMem_P2.reindex (m 3 1 0 4)).imp
              (pureDelta0_lmaNameMem_P2.reindex (m 3 2 0 4))))))))))
    have hBad1 : PureDelta0 _ :=
      PureDelta0.bex 1 ((PureDelta0.ball 3 ((PureDelta0.pair_mem 0 2 5).imp
        (pureDelta0_lmaNameMem_P2.reindex (m 0 1 1 2)).not)).or
        (PureDelta0.ball 3 ((PureDelta0.pair_mem 0 2 5).imp
          (pureDelta0_lmaNameMem_P2.reindex (m 0 1 7 2)).not)))
    have hBad2 : PureDelta0 _ :=
      PureDelta0.bex 1 (PureDelta0.bex 2 (PureDelta0.bex 3
        ((pureDelta0_lmaNameMem_P2.reindex (m 3 2 1 3)).and
         ((pureDelta0_lmaNameMem_P2.reindex (m 3 1 0 3)).and
          (PureDelta0.ball 5 ((PureDelta0.pair_mem 0 4 7).imp
            (pureDelta0_lmaNameMem_P2.reindex (m 0 3 1 4)).not))))))
    have hD1 := (hGood.or (hBad1.or hBad2)).toDefinable1 (M := M.carrier)
      [aleph1In M.carrier, P₂.P, P₂.le, F, ∅] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl
        · exact hω1M
        · exact hP2M
        · exact P₂.le_mem
        · exact hFM
        · exact TransitiveModel.empty_mem M.carrier)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ, PreAt, ForcingPoset.Le]
      refine or_congr (and_congr (forall_congr' fun ξ => imp_congr_right fun hξ =>
        (hMemIff (ρ 0) ξ ξ hξ hξ).symm)
        (and_congr (forall_congr' fun ξ => imp_congr_right fun hξ =>
          (hMemIff (ρ 0) ξ ∅ hξ h01).symm)
          (forall_congr' fun q => imp_congr_right fun _ => imp_congr_right fun _ =>
            forall_congr' fun ξ => imp_congr_right fun hξ =>
            forall_congr' fun η => imp_congr_right fun hη =>
            forall_congr' fun ζ => imp_congr_right fun hζ =>
            imp_congr (hMemIff q ξ η hξ hη).symm
              (imp_congr (hMemIff q η ζ hη hζ).symm (hMemIff q ξ ζ hξ hζ).symm))))
        (or_congr (exists_congr fun ξ => and_congr_right fun hξ =>
          or_congr (forall_congr' fun r => imp_congr_right fun _ => imp_congr_right fun _ =>
            not_congr (hMemIff r ξ ξ hξ hξ).symm)
            (forall_congr' fun r => imp_congr_right fun _ => imp_congr_right fun _ =>
              not_congr (hMemIff r ξ ∅ hξ h01).symm))
          (exists_congr fun ξ => and_congr_right fun hξ =>
            exists_congr fun η => and_congr_right fun hη =>
            exists_congr fun ζ => and_congr_right fun hζ =>
            and_congr (hMemIff (ρ 0) ξ η hξ hη).symm (and_congr (hMemIff (ρ 0) η ζ hη hζ).symm
              (forall_congr' fun r => imp_congr_right fun _ => imp_congr_right fun _ =>
                not_congr (hMemIff r ξ ζ hξ hζ).symm))))) P₂.P_mem
  have hDpreDense : P₂.IsDense Dpre := by
    intro w hw
    by_cases hP : PreAt w
    · exact ⟨w, ZFSet.mem_sep.mpr ⟨hw, Or.inl hP⟩, P₂.le_refl w hw⟩
    · simp only [PreAt, not_and_or, not_forall] at hP
      rcases hP with ⟨ξ, hξ, hNot⟩ | ⟨ξ, hξ, hNot⟩ |
          ⟨q, hqP, hqw, ξ, hξ, η, hη, ζ, hζ, h1, h2, hNot⟩
      · simp only [FSNameMem, not_forall, not_exists, not_and] at hNot
        obtain ⟨q, hqP, hqw, hNo⟩ := hNot
        refine ⟨q, ZFSet.mem_sep.mpr
          ⟨hqP, Or.inr (Or.inl ⟨ξ, hξ, Or.inl fun r hrP hrq hMem => ?_⟩)⟩, hqw⟩
        obtain ⟨r', hr'P, hr'r, t, htF, htP, hr't⟩ := hMem r hrP (P₂.le_refl r hrP)
        exact hNo r' hr'P (P₂.le_trans hr'r hrq) t htF htP hr't
      · simp only [FSNameMem, not_forall, not_exists, not_and] at hNot
        obtain ⟨q, hqP, hqw, hNo⟩ := hNot
        refine ⟨q, ZFSet.mem_sep.mpr
          ⟨hqP, Or.inr (Or.inl ⟨ξ, hξ, Or.inr fun r hrP hrq hMem => ?_⟩)⟩, hqw⟩
        obtain ⟨r', hr'P, hr'r, t, htF, htP, hr't⟩ := hMem r hrP (P₂.le_refl r hrP)
        exact hNo r' hr'P (P₂.le_trans hr'r hrq) t htF htP hr't
      · simp only [FSNameMem, not_forall, not_exists, not_and] at hNot
        obtain ⟨q', hq'P, hq'q, hNo⟩ := hNot
        refine ⟨q', ZFSet.mem_sep.mpr ⟨hq'P, Or.inr (Or.inr ⟨ξ, hξ, η, hη, ζ, hζ,
          fsNameMem_of_le (fun _ _ _ h1' h2' => P₂.le_trans h1' h2') hq'q h1,
          fsNameMem_of_le (fun _ _ _ h1' h2' => P₂.le_trans h1' h2') hq'q h2,
          fun r hrP hrq' hMem => ?_⟩)⟩, P₂.le_trans hq'q hqw⟩
        obtain ⟨r', hr'P, hr'r, t, htF, htP, hr't⟩ := hMem r hrP (P₂.le_refl r hrP)
        exact hNo r' hr'P (P₂.le_trans hr'r hrq') t htF htP hr't
  obtain ⟨p_pre, hpPreG, hpPreD⟩ := hG.meets_dense Dpre hDpreM hDpreDense
  have hpPreP : p_pre ∈ P₂.P := hG.toIsFilter.subset hpPreG
  have hPreAt : PreAt p_pre := by
    rcases (ZFSet.mem_sep.mp hpPreD).2 with hOk | ⟨ξ, hξ, hNo | hNo⟩ |
        ⟨ξ, hξ, η, hη, ζ, hζ, h1, h2, hNo⟩
    · exact hOk
    · obtain ⟨_, _, t, htF, htG⟩ := mem_fsEvalRel.mp (hReflG ξ hξ)
      have htK := (mem_genericSet hG.toIsFilter.subset).mp htG
      obtain ⟨r, hrG, hrp, hrt⟩ := hG.toIsFilter.directed hpPreG htK
      exact (hNo r (hG.toIsFilter.subset hrG) hrp (fun w hw hwr =>
        ⟨w, hw, P₂.le_refl w hw, t, htF, hG.toIsFilter.subset htK, P₂.le_trans hwr hrt⟩)).elim
    · obtain ⟨_, _, t, htF, htG⟩ := mem_fsEvalRel.mp (hTopG ξ hξ)
      have htK := (mem_genericSet hG.toIsFilter.subset).mp htG
      obtain ⟨r, hrG, hrp, hrt⟩ := hG.toIsFilter.directed hpPreG htK
      exact (hNo r (hG.toIsFilter.subset hrG) hrp (fun w hw hwr =>
        ⟨w, hw, P₂.le_refl w hw, t, htF, hG.toIsFilter.subset htK, P₂.le_trans hwr hrt⟩)).elim
    · have h1G := (lmaNameMem_iff_forall_generic M hBookM hBookFunc hω2Ins hFN hpPreP hξ hη).mp
        h1 G hG hpPreG
      have h2G := (lmaNameMem_iff_forall_generic M hBookM hBookFunc hω2Ins hFN hpPreP hη hζ).mp
        h2 G hG hpPreG
      obtain ⟨_, _, t, htF, htG⟩ := mem_fsEvalRel.mp (hTransG ξ η ζ h1G h2G)
      have htK := (mem_genericSet hG.toIsFilter.subset).mp htG
      obtain ⟨r, hrG, hrp, hrt⟩ := hG.toIsFilter.directed hpPreG htK
      exact (hNo r (hG.toIsFilter.subset hrG) hrp (fun w hw hwr =>
        ⟨w, hw, P₂.le_refl w hw, t, htF, hG.toIsFilter.subset htK, P₂.le_trans hwr hrt⟩)).elim
  refine ⟨p_pre, hpPreG, fun H hH hpPreH =>
    ⟨fun ξ hξ => (lmaNameMem_iff_forall_generic M hBookM hBookFunc hω2Ins hFN hpPreP hξ hξ).mp
        (hPreAt.1 ξ hξ) H hH hpPreH,
     fun ξ hξ => (lmaNameMem_iff_forall_generic M hBookM hBookFunc hω2Ins hFN hpPreP hξ h01).mp
        (hPreAt.2.1 ξ hξ) H hH hpPreH, fun ξ η ζ h1 h2 => ?_⟩⟩
  obtain ⟨hξ, hη, t₁, ht₁F, ht₁G⟩ := mem_fsEvalRel.mp h1
  obtain ⟨_, hζ, t₂, ht₂F, ht₂G⟩ := mem_fsEvalRel.mp h2
  have ht₁H := (mem_genericSet hH.toIsFilter.subset).mp ht₁G
  have ht₂H := (mem_genericSet hH.toIsFilter.subset).mp ht₂G
  obtain ⟨u, huH, hup, hut₁⟩ := hH.toIsFilter.directed hpPreH ht₁H
  obtain ⟨q, hqH, hqu, hqt₂⟩ := hH.toIsFilter.directed huH ht₂H
  exact (lmaNameMem_iff_forall_generic M hBookM hBookFunc hω2Ins hFN
    (hH.toIsFilter.subset hqH) hξ hζ).mp
    (hPreAt.2.2 q (hH.toIsFilter.subset hqH) (P₂.le_trans hqu hup) ξ hξ η hη ζ hζ
      (fun w hw hwq => ⟨w, hw, P₂.le_refl w hw, t₁, ht₁F, hH.toIsFilter.subset ht₁H,
        P₂.le_trans hwq (P₂.le_trans hqu hut₁)⟩)
      (fun w hw hwq => ⟨w, hw, P₂.le_refl w hw, t₂, ht₂F, hH.toIsFilter.subset ht₂H,
        P₂.le_trans hwq hqt₂⟩)) H hH hqH

/-- Helper: definability of the ccc-deciding dense set `Dccc` in `M`. -/
private theorem lmaIter_dccc_mem (M : CTM.{u}) {book F : ZFSet.{u}}
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (lmaLambda M.carrier) (lmaNicePreorders M.carrier) book)
    (hFN : F ∈ lmaNicePreorders M.carrier) :
    let hω2Ins : lmaLambda M.carrier ∈ insert (lmaLambda M.carrier) (lmaLambda M.carrier) :=
      ZFSet.mem_insert _ _
    let P₂ := lmaIterPoset M.carrier book hBookM hBookFunc (lmaLambda M.carrier) hω2Ins
    let C1 (g p : ZFSet.{u}) : Prop :=
      ∀ γ ∈ aleph1In M.carrier, ∀ q ∈ P₂.P, P₂.Le q p →
        ∃ r ∈ P₂.P, P₂.Le r q ∧ ∃ ξ ∈ aleph1In M.carrier, γ ∈ ξ ∧ FSInA P₂.P P₂.le g r ξ
    let C2 (g p : ZFSet.{u}) : Prop :=
      ∀ ξ ∈ aleph1In M.carrier, ∀ η ∈ aleph1In M.carrier, ξ ≠ η →
        ∀ q ∈ P₂.P, P₂.Le q p → FSInA P₂.P P₂.le g q ξ → FSInA P₂.P P₂.le g q η →
          ∀ r ∈ P₂.P, P₂.Le r q → ∀ ζ ∈ aleph1In M.carrier,
            ¬ (FSNameMem P₂.P P₂.le F r ζ ξ ∧ FSNameMem P₂.P P₂.le F r ζ η)
    ZFSet.sep (fun p =>
      (∀ g ∈ lmaCntFuns M.carrier, ∀ q ∈ P₂.P, P₂.Le q p → ¬ (C1 g q ∧ C2 g q)) ∨
      (∃ g ∈ lmaCntFuns M.carrier, C1 g p ∧ C2 g p)) P₂.P ∈ M.carrier := by
  let hω2Ins : lmaLambda M.carrier ∈ insert (lmaLambda M.carrier) (lmaLambda M.carrier) :=
    ZFSet.mem_insert _ _
  let P₂ := lmaIterPoset M.carrier book hBookM hBookFunc (lmaLambda M.carrier) hω2Ins
  have hω1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hP2M : P₂.P ∈ M.carrier := P₂.P_mem
  have hFM : F ∈ M.carrier := TransitiveModel.trans lmaNicePreorders_mem hFN
  have hFFunc := ((TransitiveModel.mem_funsIn (TransitiveModel.prod_mem hω1M hω1M)
    (cntSubsetsIn_mem hP2M)).mp hFN).2
  have hMemIff : ∀ p ξ η, ξ ∈ aleph1In M.carrier → η ∈ aleph1In M.carrier →
      (FSNameMem P₂.P P₂.le F p ξ η ↔
        ∀ q ∈ P₂.P, ZFSet.pair q p ∈ P₂.le → ∃ r ∈ P₂.P, ZFSet.pair r q ∈ P₂.le ∧
          ∃ S ∈ ran F, ZFSet.pair (ZFSet.pair ξ η) S ∈ F ∧
            ∃ t ∈ S, t ∈ P₂.P ∧ ZFSet.pair r t ∈ P₂.le) := by
    intro p ξ η hξ hη
    have hFapp := pair_apply_mem (isFunction_of_isFunc hFFunc)
      ((dom_eq_of_isFunc hFFunc).symm ▸ ZFSet.pair_mem_prod.mpr ⟨hξ, hη⟩)
    simp only [FSNameMem]
    exact forall_congr' fun q => imp_congr_right fun _ => imp_congr_right fun _ =>
      exists_congr fun r => and_congr_right fun _ => and_congr_right fun _ =>
      ⟨fun ⟨t, ht, htP, hrt⟩ => ⟨apply F (ZFSet.pair ξ η), mem_ran.mpr ⟨_, hFapp⟩, hFapp,
         t, ht, htP, hrt⟩,
       fun ⟨S, _, hFS, t, ht, htP, hrt⟩ =>
         ⟨t, ((isFunction_of_isFunc hFFunc).2 _ S _ hFS hFapp) ▸ ht, htP, hrt⟩⟩
  have hInAIff : ∀ g ∈ lmaCntFuns M.carrier, ∀ p ξ, ξ ∈ aleph1In M.carrier →
      (FSInA P₂.P P₂.le g p ξ ↔
        ∀ q ∈ P₂.P, ZFSet.pair q p ∈ P₂.le → ∃ r ∈ P₂.P, ZFSet.pair r q ∈ P₂.le ∧
          ∃ S ∈ ran g, ZFSet.pair ξ S ∈ g ∧ ∃ t ∈ S, t ∈ P₂.P ∧ ZFSet.pair r t ∈ P₂.le) := by
    intro g hg p ξ hξ
    have hgFunc := ((TransitiveModel.mem_funsIn hω1M (cntSubsetsIn_mem hP2M)).mp hg).2
    have hgapp := pair_apply_mem (isFunction_of_isFunc hgFunc) ((dom_eq_of_isFunc hgFunc).symm ▸ hξ)
    simp only [FSInA]
    exact forall_congr' fun q => imp_congr_right fun _ => imp_congr_right fun _ =>
      exists_congr fun r => and_congr_right fun _ => and_congr_right fun _ =>
      ⟨fun ⟨t, ht, htP, hrt⟩ => ⟨apply g ξ, mem_ran.mpr ⟨_, hgapp⟩, hgapp, t, ht, htP, hrt⟩,
       fun ⟨S, _, hgS, t, ht, htP, hrt⟩ =>
         ⟨t, ((isFunction_of_isFunc hgFunc).2 _ S _ hgS hgapp) ▸ ht, htP, hrt⟩⟩
  let inA (pI ξI gI d : ℕ) : ℕ → ℕ
    | 0 => pI | 1 => ξI | 2 => gI | 3 => 2 + d | _ => 3 + d
  let memF (pI ξI ηI d : ℕ) : ℕ → ℕ
    | 0 => pI | 1 => ξI | 2 => ηI | 3 => 2 + d | 4 => 3 + d | _ => 4 + d
  have hC1 (gI pI d : ℕ) : PureDelta0 _ :=
    PureDelta0.ball (1 + d) (PureDelta0.ball (3 + d) ((PureDelta0.pair_mem 0 (pI + 2) (5 + d)).imp
      (PureDelta0.bex (4 + d) ((PureDelta0.pair_mem 0 1 (6 + d)).and
        (PureDelta0.bex (4 + d) ((PureDelta0.mem 3 0).and
          (pureDelta0_lmaInA_P2.reindex (inA 1 0 (gI + 4) (d + 4)))))))))
  have hC2 (gI pI d : ℕ) : PureDelta0 _ :=
    PureDelta0.ball (1 + d) (PureDelta0.ball (2 + d) ((PureDelta0.eq 1 0).not.imp
      (PureDelta0.ball (4 + d) ((PureDelta0.pair_mem 0 (pI + 3) (6 + d)).imp
        ((pureDelta0_lmaInA_P2.reindex (inA 0 2 (gI + 3) (d + 3))).imp
         ((pureDelta0_lmaInA_P2.reindex (inA 0 1 (gI + 3) (d + 3))).imp
          (PureDelta0.ball (5 + d) ((PureDelta0.pair_mem 0 1 (7 + d)).imp
            (PureDelta0.ball (5 + d) (((pureDelta0_lmaNameMem_P2.reindex (memF 1 0 4 (d + 5))).and
              (pureDelta0_lmaNameMem_P2.reindex (memF 1 0 3 (d + 5)))).not))))))))))
  have hBr1 : PureDelta0 _ :=
    PureDelta0.ball 5 (PureDelta0.ball 3 ((PureDelta0.pair_mem 0 2 5).imp
      ((hC1 1 0 2).and (hC2 1 0 2)).not))
  have hBr2 : PureDelta0 _ := PureDelta0.bex 5 ((hC1 0 1 1).and (hC2 0 1 1))
  have hD1 := (hBr1.or hBr2).toDefinable1 (M := M.carrier)
    [aleph1In M.carrier, P₂.P, P₂.le, F, lmaCntFuns M.carrier] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl
      · exact hω1M
      · exact hP2M
      · exact P₂.le_mem
      · exact hFM
      · exact lmaCntFuns_mem)
  exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
    simp only [envCons_zero, envCons_succ, envOfList,
      List.getD_cons_zero, List.getD_cons_succ, ForcingPoset.Le]
    have hC1Iff (g : ZFSet.{u}) (hg : g ∈ lmaCntFuns M.carrier) (p : ZFSet.{u}) :
        (∀ γ ∈ aleph1In M.carrier, ∀ q ∈ P₂.P, ZFSet.pair q p ∈ P₂.le →
          ∃ r ∈ P₂.P, ZFSet.pair r q ∈ P₂.le ∧ ∃ ξ ∈ aleph1In M.carrier, γ ∈ ξ ∧
            ∀ q' ∈ P₂.P, ZFSet.pair q' r ∈ P₂.le → ∃ r' ∈ P₂.P, ZFSet.pair r' q' ∈ P₂.le ∧
              ∃ S ∈ ran g, ZFSet.pair ξ S ∈ g ∧ ∃ t ∈ S, t ∈ P₂.P ∧ ZFSet.pair r' t ∈ P₂.le) ↔
        ∀ γ ∈ aleph1In M.carrier, ∀ q ∈ P₂.P, ZFSet.pair q p ∈ P₂.le →
          ∃ r ∈ P₂.P, ZFSet.pair r q ∈ P₂.le ∧ ∃ ξ ∈ aleph1In M.carrier, γ ∈ ξ ∧
            FSInA P₂.P P₂.le g r ξ :=
      forall_congr' fun γ => imp_congr_right fun _ => forall_congr' fun q =>
      imp_congr_right fun _ => imp_congr_right fun _ => exists_congr fun r =>
      and_congr_right fun _ => and_congr_right fun _ => exists_congr fun ξ =>
      and_congr_right fun hξ => and_congr_right fun _ => (hInAIff g hg r ξ hξ).symm
    have hC2Iff (g : ZFSet.{u}) (hg : g ∈ lmaCntFuns M.carrier) (p : ZFSet.{u}) :
        (∀ ξ ∈ aleph1In M.carrier, ∀ η ∈ aleph1In M.carrier, ξ ≠ η →
          ∀ q ∈ P₂.P, ZFSet.pair q p ∈ P₂.le →
            (∀ q' ∈ P₂.P, ZFSet.pair q' q ∈ P₂.le → ∃ r' ∈ P₂.P, ZFSet.pair r' q' ∈ P₂.le ∧
              ∃ S ∈ ran g, ZFSet.pair ξ S ∈ g ∧ ∃ t ∈ S, t ∈ P₂.P ∧ ZFSet.pair r' t ∈ P₂.le) →
            (∀ q' ∈ P₂.P, ZFSet.pair q' q ∈ P₂.le → ∃ r' ∈ P₂.P, ZFSet.pair r' q' ∈ P₂.le ∧
              ∃ S ∈ ran g, ZFSet.pair η S ∈ g ∧ ∃ t ∈ S, t ∈ P₂.P ∧ ZFSet.pair r' t ∈ P₂.le) →
            ∀ r ∈ P₂.P, ZFSet.pair r q ∈ P₂.le → ∀ ζ ∈ aleph1In M.carrier,
              ¬ ((∀ q' ∈ P₂.P, ZFSet.pair q' r ∈ P₂.le → ∃ r' ∈ P₂.P, ZFSet.pair r' q' ∈ P₂.le ∧
                    ∃ S ∈ ran F, ZFSet.pair (ZFSet.pair ζ ξ) S ∈ F ∧
                      ∃ t ∈ S, t ∈ P₂.P ∧ ZFSet.pair r' t ∈ P₂.le) ∧
                 (∀ q' ∈ P₂.P, ZFSet.pair q' r ∈ P₂.le → ∃ r' ∈ P₂.P, ZFSet.pair r' q' ∈ P₂.le ∧
                    ∃ S ∈ ran F, ZFSet.pair (ZFSet.pair ζ η) S ∈ F ∧
                      ∃ t ∈ S, t ∈ P₂.P ∧ ZFSet.pair r' t ∈ P₂.le))) ↔
        ∀ ξ ∈ aleph1In M.carrier, ∀ η ∈ aleph1In M.carrier, ξ ≠ η →
          ∀ q ∈ P₂.P, ZFSet.pair q p ∈ P₂.le → FSInA P₂.P P₂.le g q ξ → FSInA P₂.P P₂.le g q η →
            ∀ r ∈ P₂.P, ZFSet.pair r q ∈ P₂.le → ∀ ζ ∈ aleph1In M.carrier,
              ¬ (FSNameMem P₂.P P₂.le F r ζ ξ ∧ FSNameMem P₂.P P₂.le F r ζ η) :=
      forall_congr' fun ξ => imp_congr_right fun hξ => forall_congr' fun η =>
      imp_congr_right fun hη => imp_congr_right fun _ => forall_congr' fun q =>
      imp_congr_right fun _ => imp_congr_right fun _ =>
      imp_congr (hInAIff g hg q ξ hξ).symm (imp_congr (hInAIff g hg q η hη).symm
        (forall_congr' fun r => imp_congr_right fun _ => imp_congr_right fun _ =>
          forall_congr' fun ζ => imp_congr_right fun hζ =>
          not_congr (and_congr (hMemIff r ζ ξ hζ hξ).symm (hMemIff r ζ η hζ hη).symm)))
    exact or_congr (forall_congr' fun g => imp_congr_right fun hg =>
      forall_congr' fun q => imp_congr_right fun _ => imp_congr_right fun _ =>
        not_congr (and_congr (hC1Iff g hg q) (hC2Iff g hg q)))
      (exists_congr fun g => and_congr_right fun hg =>
        and_congr (hC1Iff g hg (ρ 0)) (hC2Iff g hg (ρ 0)))) P₂.P_mem

/-- Helper: `Dγ := { r ∈ P₂ | (∃ ξ > γ, FSInA g r ξ) ∨ r ⊥ p₁ }` lies in `M`. -/
private theorem lmaIter_dgamma_mem (M : CTM.{u}) {book g γ p₁ : ZFSet.{u}}
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (lmaLambda M.carrier) (lmaNicePreorders M.carrier) book)
    (hg : g ∈ lmaCntFuns M.carrier) (hγ1 : γ ∈ aleph1In M.carrier)
    (hp₁P : p₁ ∈ fsDomain M.carrier (lmaLambda M.carrier)) :
    let P₂ := lmaIterPoset M.carrier book hBookM hBookFunc (lmaLambda M.carrier)
      (ZFSet.mem_insert _ _)
    ZFSet.sep (fun r => (∃ ξ ∈ aleph1In M.carrier, γ ∈ ξ ∧ FSInA P₂.P P₂.le g r ξ) ∨
      (∀ u ∈ P₂.P, ¬ (P₂.Le u r ∧ P₂.Le u p₁))) P₂.P ∈ M.carrier := by
  let P₂ := lmaIterPoset M.carrier book hBookM hBookFunc (lmaLambda M.carrier)
    (ZFSet.mem_insert _ _)
  have hω1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hP2M : P₂.P ∈ M.carrier := P₂.P_mem
  have hgFunc := ((TransitiveModel.mem_funsIn hω1M (cntSubsetsIn_mem hP2M)).mp hg).2
  have hInAIff : ∀ p ξ, ξ ∈ aleph1In M.carrier →
      (FSInA P₂.P P₂.le g p ξ ↔
        ∀ q ∈ P₂.P, ZFSet.pair q p ∈ P₂.le → ∃ r ∈ P₂.P, ZFSet.pair r q ∈ P₂.le ∧
          ∃ S ∈ ran g, ZFSet.pair ξ S ∈ g ∧ ∃ t ∈ S, t ∈ P₂.P ∧ ZFSet.pair r t ∈ P₂.le) := by
    intro p ξ hξ
    have hgapp := pair_apply_mem (isFunction_of_isFunc hgFunc) ((dom_eq_of_isFunc hgFunc).symm ▸ hξ)
    simp only [FSInA]
    exact forall_congr' fun q => imp_congr_right fun _ => imp_congr_right fun _ =>
      exists_congr fun r => and_congr_right fun _ => and_congr_right fun _ =>
      ⟨fun ⟨t, ht, htP, hrt⟩ => ⟨apply g ξ, mem_ran.mpr ⟨_, hgapp⟩, hgapp, t, ht, htP, hrt⟩,
       fun ⟨S, _, hgS, t, ht, htP, hrt⟩ =>
         ⟨t, ((isFunction_of_isFunc hgFunc).2 _ S _ hgS hgapp) ▸ ht, htP, hrt⟩⟩
  let inA : ℕ → ℕ | 0 => 1 | 1 => 0 | 2 => 3 | 3 => 4 | _ => 5
  have hRaw : PureDelta0 _ :=
    (PureDelta0.bex 1 ((PureDelta0.mem 6 0).and (pureDelta0_lmaInA_P2.reindex inA))).or
    (PureDelta0.ball 3 (((PureDelta0.pair_mem 0 1 5).and (PureDelta0.pair_mem 0 7 5)).not))
  have hD1 := hRaw.toDefinable1 (M := M.carrier)
    [aleph1In M.carrier, g, P₂.P, P₂.le, γ, p₁] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl | rfl
      · exact hω1M
      · exact TransitiveModel.trans lmaCntFuns_mem hg
      · exact hP2M
      · exact P₂.le_mem
      · exact TransitiveModel.trans hω1M hγ1
      · exact TransitiveModel.trans hP2M hp₁P)
  exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
    simp only [envCons_zero, envCons_succ, envOfList,
      List.getD_cons_zero, List.getD_cons_succ, ForcingPoset.Le]
    exact or_congr (exists_congr fun ξ => and_congr_right fun hξ =>
      and_congr_right fun _ => (hInAIff (ρ 0) ξ hξ).symm) Iff.rfl) P₂.P_mem

/-- Helper: finds a condition `p₁ ∈ G` forcing `F` to satisfy ccc in every `M`-generic `H ∋ p₁`. -/
private theorem lmaIter_condition_ccc (M : CTM.{u}) {book F : ZFSet.{u}}
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (lmaLambda M.carrier) (lmaNicePreorders M.carrier) book)
    (hFN : F ∈ lmaNicePreorders M.carrier) {G : Set ZFSet.{u}}
    (hG : IsGeneric (lmaIterPoset M.carrier book hBookM hBookFunc (lmaLambda M.carrier)
      (ZFSet.mem_insert _ _)) G)
    (hCCCG : ∀ A ∈ (M.extend (lmaIterPoset M.carrier book hBookM hBookFunc (lmaLambda M.carrier)
        (ZFSet.mem_insert _ _)) hG).carrier,
      A ⊆ aleph1In M.carrier →
      (∀ ξ ∈ A, ∀ η ∈ A, ξ ≠ η → ∀ ζ ∈ aleph1In M.carrier,
        ¬ (ZFSet.pair ζ ξ ∈ fsEvalRel M.carrier F (genericSet (lmaIterPoset M.carrier book hBookM
              hBookFunc (lmaLambda M.carrier) (ZFSet.mem_insert _ _)) G) ∧
           ZFSet.pair ζ η ∈ fsEvalRel M.carrier F (genericSet (lmaIterPoset M.carrier book hBookM
              hBookFunc (lmaLambda M.carrier) (ZFSet.mem_insert _ _)) G))) →
      IsCountableIn (M.extend (lmaIterPoset M.carrier book hBookM hBookFunc (lmaLambda M.carrier)
        (ZFSet.mem_insert _ _)) hG).carrier A) :
    ∃ p₁ ∈ G,
      ∀ (H : Set ZFSet.{u})
        (hH : IsGeneric (lmaIterPoset M.carrier book hBookM hBookFunc (lmaLambda M.carrier)
          (ZFSet.mem_insert _ _)) H), p₁ ∈ H →
        let RH := fsEvalRel M.carrier F (genericSet (lmaIterPoset M.carrier book hBookM hBookFunc
          (lmaLambda M.carrier) (ZFSet.mem_insert _ _)) H)
        ∀ A ∈ (M.extend (lmaIterPoset M.carrier book hBookM hBookFunc (lmaLambda M.carrier)
            (ZFSet.mem_insert _ _)) hH).carrier,
          A ⊆ aleph1In M.carrier →
          (∀ ξ ∈ A, ∀ η ∈ A, ξ ≠ η → ∀ ζ ∈ aleph1In M.carrier,
            ¬ (ZFSet.pair ζ ξ ∈ RH ∧ ZFSet.pair ζ η ∈ RH)) →
          IsCountableIn (M.extend
            (lmaIterPoset M.carrier book hBookM hBookFunc (lmaLambda M.carrier)
            (ZFSet.mem_insert _ _)) hH).carrier A := by
  let hω2Ins : lmaLambda M.carrier ∈ insert (lmaLambda M.carrier) (lmaLambda M.carrier) :=
    ZFSet.mem_insert _ _
  let P₂ := lmaIterPoset M.carrier book hBookM hBookFunc (lmaLambda M.carrier) hω2Ins
  have hCCC₂ : HasCCC M.carrier P₂ := lmaIter_hasCCC M hBookM hBookFunc (lmaLambda M.carrier) hω2Ins
  have hω1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hP2M : P₂.P ∈ M.carrier := P₂.P_mem
  let C1 (g p : ZFSet.{u}) : Prop :=
    ∀ γ ∈ aleph1In M.carrier, ∀ q ∈ P₂.P, P₂.Le q p →
      ∃ r ∈ P₂.P, P₂.Le r q ∧ ∃ ξ ∈ aleph1In M.carrier, γ ∈ ξ ∧ FSInA P₂.P P₂.le g r ξ
  let C2 (g p : ZFSet.{u}) : Prop :=
    ∀ ξ ∈ aleph1In M.carrier, ∀ η ∈ aleph1In M.carrier, ξ ≠ η →
      ∀ q ∈ P₂.P, P₂.Le q p → FSInA P₂.P P₂.le g q ξ → FSInA P₂.P P₂.le g q η →
        ∀ r ∈ P₂.P, P₂.Le r q → ∀ ζ ∈ aleph1In M.carrier,
          ¬ (FSNameMem P₂.P P₂.le F r ζ ξ ∧ FSNameMem P₂.P P₂.le F r ζ η)
  let Dccc := ZFSet.sep (fun p =>
      (∀ g ∈ lmaCntFuns M.carrier, ∀ q ∈ P₂.P, P₂.Le q p → ¬ (C1 g q ∧ C2 g q)) ∨
      (∃ g ∈ lmaCntFuns M.carrier, C1 g p ∧ C2 g p)) P₂.P
  have hDcccM : Dccc ∈ M.carrier := lmaIter_dccc_mem M hBookM hBookFunc hFN
  have hDcccDense : P₂.IsDense Dccc := by
    intro w hw
    by_cases hBad : ∃ g ∈ lmaCntFuns M.carrier, ∃ q ∈ P₂.P, P₂.Le q w ∧ C1 g q ∧ C2 g q
    · obtain ⟨g, hg, q, hqP, hqw, h1, h2⟩ := hBad
      exact ⟨q, ZFSet.mem_sep.mpr ⟨hqP, Or.inr ⟨g, hg, h1, h2⟩⟩, hqw⟩
    · push Not at hBad
      exact ⟨w, ZFSet.mem_sep.mpr ⟨hw, Or.inl fun g hg q hqP hqw ⟨h1, h2⟩ =>
        hBad g hg q hqP hqw h1 h2⟩, P₂.le_refl w hw⟩
  obtain ⟨p₁, hp₁G, hp₁D⟩ := hG.meets_dense Dccc hDcccM hDcccDense
  have hp₁P : p₁ ∈ P₂.P := hG.toIsFilter.subset hp₁G
  have hp₁Ok : ∀ g ∈ lmaCntFuns M.carrier, ∀ q ∈ P₂.P, P₂.Le q p₁ → ¬ (C1 g q ∧ C2 g q) := by
    rcases (ZFSet.mem_sep.mp hp₁D).2 with hOk | ⟨g, hg, hC1, hC2⟩
    · exact hOk
    · let A := fsEvalSet M.carrier g (genericSet P₂ G)
      have hAM : A ∈ (M.extend P₂ hG).carrier := lmaEvalSet_mem_ext (N := (M.extend P₂ hG).carrier)
        (fun _ hx => subset_genericExtension P₂ hG.toIsFilter.one_mem hx) hg
        (genericSet_mem_genericExtension P₂ hG.toIsFilter)
      have hASub : A ⊆ aleph1In M.carrier := fun ξ hξ => (mem_fsEvalSet.mp hξ).1
      have hUnb : ∀ γ ∈ aleph1In M.carrier, ∃ ξ ∈ A, γ ∈ ξ := by
        intro γ hγ1
        let Dγ := ZFSet.sep (fun r => (∃ ξ ∈ aleph1In M.carrier, γ ∈ ξ ∧ FSInA P₂.P P₂.le g r ξ) ∨
            (∀ u ∈ P₂.P, ¬ (P₂.Le u r ∧ P₂.Le u p₁))) P₂.P
        have hDγM : Dγ ∈ M.carrier := lmaIter_dgamma_mem M hBookM hBookFunc hg hγ1 hp₁P
        have hDγDense : P₂.IsDense Dγ := by
          intro w hw
          by_cases hComp : ∃ q ∈ P₂.P, P₂.Le q w ∧ P₂.Le q p₁
          · obtain ⟨q, hqP, hqw, hqp⟩ := hComp
            obtain ⟨r, hrP, hrq, ξ, hξ1, hγξ, hIn⟩ := hC1 γ hγ1 q hqP hqp
            exact ⟨r, ZFSet.mem_sep.mpr ⟨hrP, Or.inl ⟨ξ, hξ1, hγξ, hIn⟩⟩, P₂.le_trans hrq hqw⟩
          · exact ⟨w, ZFSet.mem_sep.mpr ⟨hw, Or.inr fun u hu ⟨h1, h2⟩ => hComp ⟨u, hu, h1, h2⟩⟩,
              P₂.le_refl w hw⟩
        obtain ⟨r, hrG, hrD⟩ := hG.meets_dense Dγ hDγM hDγDense
        rcases (ZFSet.mem_sep.mp hrD).2 with ⟨ξ, hξ1, hγξ, hIn⟩ | hNo
        · exact ⟨ξ, (lmaInA_iff_forall_generic M hBookM hBookFunc hω2Ins hg
            (hG.toIsFilter.subset hrG) hξ1).mp hIn G hG hrG, hγξ⟩
        · obtain ⟨u, huG, hur, hup⟩ := hG.toIsFilter.directed hrG hp₁G
          exact (hNo u (hG.toIsFilter.subset huG) ⟨hur, hup⟩).elim
      have hAnti : ∀ ξ ∈ A, ∀ η ∈ A, ξ ≠ η → ∀ ζ ∈ aleph1In M.carrier,
          ¬ (ZFSet.pair ζ ξ ∈ fsEvalRel M.carrier F (genericSet P₂ G) ∧
             ZFSet.pair ζ η ∈ fsEvalRel M.carrier F (genericSet P₂ G)) := by
        intro ξ hξA η hηA hne ζ hζ1 ⟨h1, h2⟩
        obtain ⟨hξ1, t₁, ht₁g, ht₁G⟩ := mem_fsEvalSet.mp hξA
        obtain ⟨hη1, t₂, ht₂g, ht₂G⟩ := mem_fsEvalSet.mp hηA
        obtain ⟨_, _, t₃, ht₃F, ht₃G⟩ := mem_fsEvalRel.mp h1
        obtain ⟨_, _, t₄, ht₄F, ht₄G⟩ := mem_fsEvalRel.mp h2
        have ht₁K := (mem_genericSet hG.toIsFilter.subset).mp ht₁G
        have ht₂K := (mem_genericSet hG.toIsFilter.subset).mp ht₂G
        have ht₃K := (mem_genericSet hG.toIsFilter.subset).mp ht₃G
        have ht₄K := (mem_genericSet hG.toIsFilter.subset).mp ht₄G
        obtain ⟨u₁, hu₁G, hu₁p, hu₁t₁⟩ := hG.toIsFilter.directed hp₁G ht₁K
        obtain ⟨u₂, hu₂G, hu₂u₁, hu₂t₂⟩ := hG.toIsFilter.directed hu₁G ht₂K
        obtain ⟨u₃, hu₃G, hu₃u₂, hu₃t₃⟩ := hG.toIsFilter.directed hu₂G ht₃K
        obtain ⟨r, hrG, hru₃, hrt₄⟩ := hG.toIsFilter.directed hu₃G ht₄K
        have hrP := hG.toIsFilter.subset hrG
        exact hC2 ξ hξ1 η hη1 hne r hrP
          (P₂.le_trans hru₃ (P₂.le_trans hu₃u₂ (P₂.le_trans hu₂u₁ hu₁p)))
          (fun w hw hwr => ⟨w, hw, P₂.le_refl w hw, t₁, ht₁g, hG.toIsFilter.subset ht₁K,
            P₂.le_trans hwr (P₂.le_trans hru₃ (P₂.le_trans hu₃u₂ (P₂.le_trans hu₂u₁ hu₁t₁)))⟩)
          (fun w hw hwr => ⟨w, hw, P₂.le_refl w hw, t₂, ht₂g, hG.toIsFilter.subset ht₂K,
            P₂.le_trans hwr (P₂.le_trans hru₃ (P₂.le_trans hu₃u₂ hu₂t₂))⟩)
          r hrP (P₂.le_refl r hrP) ζ hζ1
          ⟨fun w hw hwr => ⟨w, hw, P₂.le_refl w hw, t₃, ht₃F, hG.toIsFilter.subset ht₃K,
             P₂.le_trans hwr (P₂.le_trans hru₃ hu₃t₃)⟩,
           fun w hw hwr => ⟨w, hw, P₂.le_refl w hw, t₄, ht₄F, hG.toIsFilter.subset ht₄K,
             P₂.le_trans hwr hrt₄⟩⟩
      exact ((unbounded_aleph1_iff_not_isCountableIn_ext M P₂ hCCC₂ hG hAM hASub).mp hUnb
        (hCCCG A hAM hASub hAnti)).elim
  refine ⟨p₁, hp₁G, fun H hH hp₁H A hAM hASub hAAnti => ?_⟩
  by_contra hUnc
  have hUnb : ∀ γ ∈ aleph1In M.carrier, ∃ ξ ∈ A, γ ∈ ξ :=
    (unbounded_aleph1_iff_not_isCountableIn_ext M P₂ hCCC₂ hH hAM hASub).mpr hUnc
  obtain ⟨τ, hτM, hτName, hAeq⟩ := hAM
  obtain ⟨g, hgFuns, _, hgIff⟩ := ccc_nice_antichain_map M P₂ hω1M hτM hτName
  obtain ⟨hgM, hgFunc⟩ := (TransitiveModel.mem_funsIn hω1M
    (antichainsIn_mem (M := M.carrier) (poset := P₂))).mp hgFuns
  have hgCnt : g ∈ lmaCntFuns M.carrier := by
    refine (TransitiveModel.mem_funsIn hω1M (cntSubsetsIn_mem hP2M)).mpr ⟨hgM, fun pr hpr => ?_,
      hgFunc.2⟩
    obtain ⟨ξ, hξ, S, hSAnt, rfl⟩ := ZFSet.mem_prod.mp (hgFunc.1 hpr)
    obtain ⟨hSM, hSA⟩ := (mem_antichainsIn (M := M.carrier) (poset := P₂)).mp hSAnt
    exact ZFSet.pair_mem_prod.mpr ⟨hξ, (mem_cntSubsetsIn hP2M).mpr ⟨hSM, hSA.1, hCCC₂ S hSM hSA⟩⟩
  have hAeval : A = fsEvalSet M.carrier g (genericSet P₂ H) := by
    ext ξ; rw [mem_fsEvalSet]
    exact ⟨fun hξA => let ⟨t, htg, htH⟩ := (hgIff ξ (hASub hξA) H hH).mp (hAeq ▸ hξA)
        ⟨hASub hξA, t, htg, (mem_genericSet hH.toIsFilter.subset).mpr htH⟩,
      fun ⟨hξ1, t, htg, htG⟩ => hAeq ▸ (hgIff ξ hξ1 H hH).mpr
        ⟨t, htg, (mem_genericSet hH.toIsFilter.subset).mp htG⟩⟩
  let D := ZFSet.sep (fun p => (C1 g p ∧ C2 g p) ∨
      (∃ γ ∈ aleph1In M.carrier, ∀ r ∈ P₂.P, P₂.Le r p →
        ∀ ξ ∈ aleph1In M.carrier, γ ∈ ξ → ¬ FSInA P₂.P P₂.le g r ξ) ∨
      (∃ ξ ∈ aleph1In M.carrier, ∃ η ∈ aleph1In M.carrier, ξ ≠ η ∧
        FSInA P₂.P P₂.le g p ξ ∧ FSInA P₂.P P₂.le g p η ∧
        ∃ ζ ∈ aleph1In M.carrier, FSNameMem P₂.P P₂.le F p ζ ξ ∧ FSNameMem P₂.P P₂.le F p ζ η))
    P₂.P
  have hDM : D ∈ M.carrier := lmaIter_isCCC_decide_mem hBookM hBookFunc hω2Ins hFN hgCnt
  have hDDense : P₂.IsDense D := by
    intro w hw
    by_cases h1 : C1 g w
    · by_cases h2 : C2 g w
      · exact ⟨w, ZFSet.mem_sep.mpr ⟨hw, Or.inl ⟨h1, h2⟩⟩, P₂.le_refl w hw⟩
      · simp only [C2, not_forall, not_not] at h2
        obtain ⟨ξ, hξ, η, hη, hne, q, hqP, hqw, hqξ, hqη, r, hrP, hrq, ζ, hζ, hr1, hr2⟩ := h2
        exact ⟨r, ZFSet.mem_sep.mpr ⟨hrP, Or.inr (Or.inr ⟨ξ, hξ, η, hη, hne,
          fun u hu hur => hqξ u hu (P₂.le_trans hur hrq),
          fun u hu hur => hqη u hu (P₂.le_trans hur hrq), ζ, hζ, hr1, hr2⟩)⟩,
          P₂.le_trans hrq hqw⟩
    · simp only [C1, not_forall, not_exists, not_and] at h1
      obtain ⟨γ, hγ, q, hqP, hqw, hNo⟩ := h1
      exact ⟨q, ZFSet.mem_sep.mpr ⟨hqP, Or.inr (Or.inl ⟨γ, hγ, fun r hrP hrq ξ hξ hγξ =>
        hNo r hrP hrq ξ hξ hγξ⟩)⟩, hqw⟩
  obtain ⟨q₀, hq₀H, hq₀D⟩ := hH.meets_dense D hDM hDDense
  have hq₀P := hH.toIsFilter.subset hq₀H
  rcases (ZFSet.mem_sep.mp hq₀D).2 with ⟨h1, h2⟩ | ⟨γ, hγ, hFail1⟩ |
      ⟨ξ, hξ, η, hη, hne, hqξ, hqη, ζ, hζ, hq1, hq2⟩
  · obtain ⟨q, hqH, hqq₀, hqp₁⟩ := hH.toIsFilter.directed hq₀H hp₁H
    exact hp₁Ok g hgCnt q (hH.toIsFilter.subset hqH) hqp₁
      ⟨fun γ hγ r hrP hrq => h1 γ hγ r hrP (P₂.le_trans hrq hqq₀),
       fun ξ hξ η hη hne r hrP hrq => h2 ξ hξ η hη hne r hrP (P₂.le_trans hrq hqq₀)⟩
  · obtain ⟨ξ, hξA, hγξ⟩ := hUnb γ hγ
    obtain ⟨hξ1, t, htg, htG⟩ := mem_fsEvalSet.mp (hAeval ▸ hξA)
    have htH := (mem_genericSet hH.toIsFilter.subset).mp htG
    obtain ⟨r, hrH, hrq₀, hrt⟩ := hH.toIsFilter.directed hq₀H htH
    exact hFail1 r (hH.toIsFilter.subset hrH) hrq₀ ξ hξ1 hγξ
      (fun u huP hur => ⟨u, huP, P₂.le_refl u huP, t, htg, hH.toIsFilter.subset htH,
        P₂.le_trans hur hrt⟩)
  · exact hAAnti ξ (hAeval.symm ▸ (lmaInA_iff_forall_generic M hBookM hBookFunc hω2Ins hgCnt
        hq₀P hξ).mp hqξ H hH hq₀H)
      η (hAeval.symm ▸ (lmaInA_iff_forall_generic M hBookM hBookFunc hω2Ins hgCnt
        hq₀P hη).mp hqη H hH hq₀H) hne ζ hζ
      ⟨(lmaNameMem_iff_forall_generic M hBookM hBookFunc hω2Ins hFN hq₀P hζ hξ).mp hq1 H hH hq₀H,
       (lmaNameMem_iff_forall_generic M hBookM hBookFunc hω2Ins hFN hq₀P hζ hη).mp hq2 H hH hq₀H⟩

/-- Given `F ∈ lmaNicePreorders M` whose evaluation at `G` on `P₂` is a ccc preorder on `ω₁^M` with
top `∅` in `M[G]`, there exists a condition `p₁ ∈ G` that forces `F` to be a ccc preorder on `ω₁^M`
with top `∅` in every `M`-generic extension `M[H]` containing `p₁`. -/
private theorem lmaIter_condition_ccc_preorder (M : CTM.{u}) {book F : ZFSet.{u}}
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (lmaLambda M.carrier) (lmaNicePreorders M.carrier) book)
    (hFN : F ∈ lmaNicePreorders M.carrier) {G : Set ZFSet.{u}}
    (hG : IsGeneric (lmaIterPoset M.carrier book hBookM hBookFunc (lmaLambda M.carrier)
      (ZFSet.mem_insert _ _)) G)
    (hReflG : ∀ ξ ∈ aleph1In M.carrier, ZFSet.pair ξ ξ ∈
      fsEvalRel M.carrier F (genericSet (lmaIterPoset M.carrier book hBookM hBookFunc
        (lmaLambda M.carrier) (ZFSet.mem_insert _ _)) G))
    (hTopG : ∀ ξ ∈ aleph1In M.carrier, ZFSet.pair ξ ∅ ∈
      fsEvalRel M.carrier F (genericSet (lmaIterPoset M.carrier book hBookM hBookFunc
        (lmaLambda M.carrier) (ZFSet.mem_insert _ _)) G))
    (hTransG : ∀ ξ η ζ,
      ZFSet.pair ξ η ∈ fsEvalRel M.carrier F (genericSet (lmaIterPoset M.carrier book hBookM
        hBookFunc (lmaLambda M.carrier) (ZFSet.mem_insert _ _)) G) →
      ZFSet.pair η ζ ∈ fsEvalRel M.carrier F (genericSet (lmaIterPoset M.carrier book hBookM
        hBookFunc (lmaLambda M.carrier) (ZFSet.mem_insert _ _)) G) →
      ZFSet.pair ξ ζ ∈ fsEvalRel M.carrier F (genericSet (lmaIterPoset M.carrier book hBookM
        hBookFunc (lmaLambda M.carrier) (ZFSet.mem_insert _ _)) G))
    (hCCCG : ∀ A ∈ (M.extend (lmaIterPoset M.carrier book hBookM hBookFunc (lmaLambda M.carrier)
        (ZFSet.mem_insert _ _)) hG).carrier,
      A ⊆ aleph1In M.carrier →
      (∀ ξ ∈ A, ∀ η ∈ A, ξ ≠ η → ∀ ζ ∈ aleph1In M.carrier,
        ¬ (ZFSet.pair ζ ξ ∈ fsEvalRel M.carrier F (genericSet (lmaIterPoset M.carrier book hBookM
              hBookFunc (lmaLambda M.carrier) (ZFSet.mem_insert _ _)) G) ∧
           ZFSet.pair ζ η ∈ fsEvalRel M.carrier F (genericSet (lmaIterPoset M.carrier book hBookM
              hBookFunc (lmaLambda M.carrier) (ZFSet.mem_insert _ _)) G))) →
      IsCountableIn (M.extend (lmaIterPoset M.carrier book hBookM hBookFunc (lmaLambda M.carrier)
        (ZFSet.mem_insert _ _)) hG).carrier A) :
    ∃ p₁ ∈ G,
      ∀ (H : Set ZFSet.{u})
        (hH : IsGeneric (lmaIterPoset M.carrier book hBookM hBookFunc (lmaLambda M.carrier)
          (ZFSet.mem_insert _ _)) H), p₁ ∈ H →
        let RH := fsEvalRel M.carrier F (genericSet (lmaIterPoset M.carrier book hBookM hBookFunc
          (lmaLambda M.carrier) (ZFSet.mem_insert _ _)) H)
        (∀ ξ ∈ aleph1In M.carrier, ZFSet.pair ξ ξ ∈ RH) ∧
        (∀ ξ ∈ aleph1In M.carrier, ZFSet.pair ξ ∅ ∈ RH) ∧
        (∀ ξ η ζ, ZFSet.pair ξ η ∈ RH → ZFSet.pair η ζ ∈ RH → ZFSet.pair ξ ζ ∈ RH) ∧
        (∀ A ∈ (M.extend (lmaIterPoset M.carrier book hBookM hBookFunc (lmaLambda M.carrier)
            (ZFSet.mem_insert _ _)) hH).carrier,
          A ⊆ aleph1In M.carrier →
          (∀ ξ ∈ A, ∀ η ∈ A, ξ ≠ η → ∀ ζ ∈ aleph1In M.carrier,
            ¬ (ZFSet.pair ζ ξ ∈ RH ∧ ZFSet.pair ζ η ∈ RH)) →
          IsCountableIn (M.extend
            (lmaIterPoset M.carrier book hBookM hBookFunc (lmaLambda M.carrier)
            (ZFSet.mem_insert _ _)) hH).carrier A) := by
  obtain ⟨p_pre, hpPreG, hPre⟩ :=
    lmaIter_condition_preorder M hBookM hBookFunc hFN hG hReflG hTopG hTransG
  obtain ⟨p_ccc, hpCccG, hCcc⟩ := lmaIter_condition_ccc M hBookM hBookFunc hFN hG hCCCG
  obtain ⟨p₁, hp₁G, hp₁Pre, hp₁Ccc⟩ := hG.toIsFilter.directed hpPreG hpCccG
  refine ⟨p₁, hp₁G, fun H hH hp₁H => ?_⟩
  have h1 := hPre H hH (hH.toIsFilter.upward hp₁H (hG.toIsFilter.subset hpPreG) hp₁Pre)
  exact ⟨h1.1, h1.2.1, h1.2.2,
    hCcc H hH (hH.toIsFilter.upward hp₁H (hG.toIsFilter.subset hpCccG) hp₁Ccc)⟩

/-- Helper: builds the conditioned nice preorder `F'(z) := F_le(z) ∪ Anot` with its evaluation
dichotomy (`p₁ ∈ K → F' = F_le` and `p₁ ∉ K → F' = ω₁ × ω₁`) at every stage `α ≥ α₃`. -/
private theorem lmaIter_conditioned_build (M : CTM.{u}) {book F_le α₃ p₁ : ZFSet.{u}}
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (lmaLambda M.carrier) (lmaNicePreorders M.carrier) book)
    (hFN : F_le ∈ lmaNicePreorders M.carrier)
    (hα₃2 : α₃ ∈ lmaLambda M.carrier) (hp₁ : p₁ ∈ fsDomain M.carrier α₃) :
    ∃ F' ∈ lmaNicePreorders M.carrier,
      ∀ (α : ZFSet.{u}) (hα2 : α ∈ lmaLambda M.carrier), α₃ ⊆ α →
        ∀ (K : Set ZFSet.{u}),
          IsGeneric (lmaIterPoset M.carrier book hBookM hBookFunc α
            (ZFSet.mem_insert_of_mem _ hα2)) K →
          (p₁ ∈ K →
            fsEvalRel M.carrier F' (genericSet (lmaIterPoset M.carrier book hBookM hBookFunc α
              (ZFSet.mem_insert_of_mem _ hα2)) K) =
            fsEvalRel M.carrier F_le (genericSet (lmaIterPoset M.carrier book hBookM hBookFunc α
              (ZFSet.mem_insert_of_mem _ hα2)) K)) ∧
          (p₁ ∉ K →
            fsEvalRel M.carrier F' (genericSet (lmaIterPoset M.carrier book hBookM hBookFunc α
              (ZFSet.mem_insert_of_mem _ hα2)) K) =
            ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier)) := by
  let hω2Ins : lmaLambda M.carrier ∈ insert (lmaLambda M.carrier) (lmaLambda M.carrier) :=
    ZFSet.mem_insert _ _
  let P₂ := lmaIterPoset M.carrier book hBookM hBookFunc (lmaLambda M.carrier) hω2Ins
  let P₃ := lmaIterPoset M.carrier book hBookM hBookFunc α₃ (ZFSet.mem_insert_of_mem _ hα₃2)
  have hCCC₃ : HasCCC M.carrier P₃ := lmaIter_hasCCC M hBookM hBookFunc _ _
  have hω1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hω2M : lmaLambda M.carrier ∈ M.carrier := lmaLambda_mem
  have hP2M : P₂.P ∈ M.carrier := P₂.P_mem
  have hα₃M : α₃ ∈ M.carrier := TransitiveModel.trans hω2M hα₃2
  have hα₃Sub : α₃ ⊆ lmaLambda M.carrier := fun γ hγ => isOrdinal_lmaLambda.isTransitive _ hα₃2 hγ
  have hp₁M : p₁ ∈ M.carrier := TransitiveModel.trans P₃.P_mem hp₁
  let Snot := ZFSet.sep (fun q => ∀ u ∈ P₃.P, ¬ (P₃.Le u q ∧ P₃.Le u p₁)) P₃.P
  have hSnotM : Snot ∈ M.carrier := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∀ u ∈ ρ 1, ¬ (ZFSet.pair u (ρ 0) ∈ ρ 2 ∧ ZFSet.pair u (ρ 3) ∈ ρ 2)) :=
      PureDelta0.ball 1 (((PureDelta0.pair_mem 0 1 3).and (PureDelta0.pair_mem 0 4 3)).not)
    have hD1 := hRaw.toDefinable1 (M := M.carrier) [P₃.P, P₃.le, p₁] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl
      · exact P₃.P_mem
      · exact P₃.le_mem
      · exact hp₁M)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ, ForcingPoset.Le]) P₃.P_mem
  obtain ⟨Anot, hAnotAnt, hAnotSub, hAnotMax⟩ :=
    exists_max_antichain_in_subset P₃ hSnotM ZFSet.sep_subset
  obtain ⟨hAnotM, hAnotA⟩ := (mem_antichainsIn (M := M.carrier) (poset := P₃)).mp hAnotAnt
  have hAnotCnt : IsCountableIn M.carrier Anot := hCCC₃ Anot hAnotM hAnotA
  have hFM : F_le ∈ M.carrier := TransitiveModel.trans lmaNicePreorders_mem hFN
  have hFFunc := ((TransitiveModel.mem_funsIn (TransitiveModel.prod_mem hω1M hω1M)
    (cntSubsetsIn_mem hP2M)).mp hFN).2
  let F' := ZFSet.sep (fun pr => ∃ z ∈ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier),
      ∃ T ∈ cntSubsetsIn M.carrier P₂.P, pr = ZFSet.pair z T ∧
      ∃ S ∈ ran F_le, ZFSet.pair z S ∈ F_le ∧
        (∀ t ∈ T, t ∈ S ∨ t ∈ Anot) ∧ (∀ t ∈ S, t ∈ T) ∧ (∀ t ∈ Anot, t ∈ T))
    (ZFSet.prod (ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier))
      (cntSubsetsIn M.carrier P₂.P))
  have hF'M : F' ∈ M.carrier := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ z ∈ ρ 1, ∃ T ∈ ρ 2, ρ 0 = ZFSet.pair z T ∧
          ∃ S ∈ ran (ρ 3), ZFSet.pair z S ∈ ρ 3 ∧
            (∀ t ∈ T, t ∈ S ∨ t ∈ ρ 4) ∧ (∀ t ∈ S, t ∈ T) ∧ (∀ t ∈ ρ 4, t ∈ T)) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex_ran 5 ((PureDelta0.pair_mem 2 0 6).and
          ((PureDelta0.ball 1 ((PureDelta0.mem 0 1).or (PureDelta0.mem 0 8))).and
           ((PureDelta0.ball 0 (PureDelta0.mem 0 2)).and
            (PureDelta0.ball 7 (PureDelta0.mem 0 2))))))))
    have hD1 := hRaw.toDefinable1 (M := M.carrier)
      [ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier),
       cntSubsetsIn M.carrier P₂.P, F_le, Anot] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl
        · exact TransitiveModel.prod_mem hω1M hω1M
        · exact cntSubsetsIn_mem hP2M
        · exact hFM
        · exact hAnotM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.prod_mem (TransitiveModel.prod_mem hω1M hω1M) (cntSubsetsIn_mem hP2M))
  have hF'Func : ZFSet.IsFunc (ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier))
      (cntSubsetsIn M.carrier P₂.P) F' := by
    refine ⟨ZFSet.sep_subset, fun z hz => ?_⟩
    have hFapp := pair_apply_mem (isFunction_of_isFunc hFFunc) ((dom_eq_of_isFunc hFFunc).symm ▸ hz)
    obtain ⟨hSM, hSSub, hSCnt⟩ :=
      (mem_cntSubsetsIn hP2M).mp (ZFSet.pair_mem_prod.mp (hFFunc.1 hFapp)).2
    have hTCnt : apply F_le z ∪ Anot ∈ cntSubsetsIn M.carrier P₂.P :=
      (mem_cntSubsetsIn hP2M).mpr ⟨TransitiveModel.union_mem hSM hAnotM, fun t ht => by
        rcases ZFSet.mem_union.mp ht with h | h
        · exact hSSub h
        · exact fsDomain_mono hα₃M hω2M hα₃Sub (hAnotA.1 h),
        isCountableIn_union hSM hAnotM hSCnt hAnotCnt⟩
    refine ⟨apply F_le z ∪ Anot, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hz, hTCnt⟩,
      z, hz, _, hTCnt, rfl, apply F_le z, mem_ran.mpr ⟨_, hFapp⟩, hFapp,
      fun t ht => ZFSet.mem_union.mp ht,
      fun t ht => ZFSet.mem_union.mpr (Or.inl ht),
      fun t ht => ZFSet.mem_union.mpr (Or.inr ht)⟩, fun T' hT' => ?_⟩
    obtain ⟨_, _, _, _, _, hpq, S', _, hzS', h1, h2, h3⟩ := ZFSet.mem_sep.mp hT'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq
    have hSEq : S' = apply F_le z := (isFunction_of_isFunc hFFunc).2 z S' _ hzS' hFapp
    subst hSEq
    ext t; rw [ZFSet.mem_union]
    exact ⟨fun ht => h1 t ht, fun h => h.elim (h2 t) (h3 t)⟩
  have hF'N : F' ∈ lmaNicePreorders M.carrier :=
    (TransitiveModel.mem_funsIn (TransitiveModel.prod_mem hω1M hω1M) (cntSubsetsIn_mem hP2M)).mpr
      ⟨hF'M, hF'Func⟩
  have hF'App : ∀ z ∈ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier),
      apply F' z = apply F_le z ∪ Anot := by
    intro z hz
    have hFapp := pair_apply_mem (isFunction_of_isFunc hFFunc) ((dom_eq_of_isFunc hFFunc).symm ▸ hz)
    obtain ⟨hSM, hSSub, hSCnt⟩ :=
      (mem_cntSubsetsIn hP2M).mp (ZFSet.pair_mem_prod.mp (hFFunc.1 hFapp)).2
    have hTCnt : apply F_le z ∪ Anot ∈ cntSubsetsIn M.carrier P₂.P :=
      (mem_cntSubsetsIn hP2M).mpr ⟨TransitiveModel.union_mem hSM hAnotM, fun t ht => by
        rcases ZFSet.mem_union.mp ht with h | h
        · exact hSSub h
        · exact fsDomain_mono hα₃M hω2M hα₃Sub (hAnotA.1 h),
        isCountableIn_union hSM hAnotM hSCnt hAnotCnt⟩
    exact apply_eq_of_mem (isFunction_of_isFunc hF'Func)
      (ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hz, hTCnt⟩,
        z, hz, _, hTCnt, rfl, apply F_le z, mem_ran.mpr ⟨_, hFapp⟩, hFapp,
        fun t ht => ZFSet.mem_union.mp ht,
        fun t ht => ZFSet.mem_union.mpr (Or.inl ht),
        fun t ht => ZFSet.mem_union.mpr (Or.inr ht)⟩)
  refine ⟨F', hF'N, fun α hα2 h3α K hK => ?_⟩
  let hαIns := ZFSet.mem_insert_of_mem (lmaLambda M.carrier) hα2
  let h3Ins := ZFSet.mem_insert_of_mem (lmaLambda M.carrier) hα₃2
  have hK₃ : IsGeneric P₃ { p | p ∈ K ∧ p ∈ fsDomain M.carrier α₃ } :=
    lmaIter_generic_restrict hBookM hBookFunc hαIns h3Ins h3α hK
  constructor
  · intro hp₁K
    have hNoAnot : ∀ s ∈ Anot, s ∉ K := fun s hsAnot hsK => by
      obtain ⟨u, huK₃, hus, hup₁⟩ := hK₃.toIsFilter.directed ⟨hsK, hAnotA.1 hsAnot⟩ ⟨hp₁K, hp₁⟩
      exact (ZFSet.mem_sep.mp (hAnotSub hsAnot)).2 u (hK₃.toIsFilter.subset huK₃) ⟨hus, hup₁⟩
    ext z; simp only [fsEvalRel, ZFSet.mem_sep]
    refine and_congr_right fun hz => ?_
    rw [hF'App z hz]
    exact ⟨fun ⟨t, ht, htG⟩ => by
        rcases ZFSet.mem_union.mp ht with h | h
        · exact ⟨t, h, htG⟩
        · exact (hNoAnot t h ((mem_genericSet hK.toIsFilter.subset).mp htG)).elim,
      fun ⟨t, ht, htG⟩ => ⟨t, ZFSet.mem_union.mpr (Or.inl ht), htG⟩⟩
  · intro hp₁Not
    let Ddec := ZFSet.sep (fun q => P₃.Le q p₁ ∨ ∃ s ∈ Anot, P₃.Le q s) P₃.P
    have hDdecM : Ddec ∈ M.carrier := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ZFSet.pair (ρ 0) (ρ 1) ∈ ρ 2 ∨ ∃ s ∈ ρ 3, ZFSet.pair (ρ 0) s ∈ ρ 2) :=
        (PureDelta0.pair_mem 0 1 2).or (PureDelta0.bex 3 (PureDelta0.pair_mem 1 0 3))
      have hD1 := hRaw.toDefinable1 (M := M.carrier) [p₁, P₃.le, Anot] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl
        · exact hp₁M
        · exact P₃.le_mem
        · exact hAnotM)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList,
          List.getD_cons_zero, List.getD_cons_succ, ForcingPoset.Le]) P₃.P_mem
    have hDdecDense : P₃.IsDense Ddec := by
      intro w hw
      by_cases hComp : ∃ u ∈ P₃.P, P₃.Le u w ∧ P₃.Le u p₁
      · obtain ⟨u, huP, huw, hup₁⟩ := hComp
        exact ⟨u, ZFSet.mem_sep.mpr ⟨huP, Or.inl hup₁⟩, huw⟩
      · have hwSnot : w ∈ Snot :=
          ZFSet.mem_sep.mpr ⟨hw, fun u hu ⟨h1, h2⟩ => hComp ⟨u, hu, h1, h2⟩⟩
        obtain ⟨s, hsAnot, u, huP, huw, hus⟩ := hAnotMax w hwSnot
        exact ⟨u, ZFSet.mem_sep.mpr ⟨huP, Or.inr ⟨s, hsAnot, hus⟩⟩, huw⟩
    obtain ⟨q, hqK₃, hqD⟩ := hK₃.meets_dense Ddec hDdecM hDdecDense
    have ⟨s, hsAnot, hsK⟩ : ∃ s ∈ Anot, s ∈ K := by
      rcases (ZFSet.mem_sep.mp hqD).2 with hqp₁ | ⟨s, hsAnot, hqs⟩
      · exact (hp₁Not (hK₃.toIsFilter.upward hqK₃ hp₁ hqp₁).1).elim
      · exact ⟨s, hsAnot, (hK₃.toIsFilter.upward hqK₃ (hAnotA.1 hsAnot) hqs).1⟩
    ext z; simp only [fsEvalRel, ZFSet.mem_sep]
    exact ⟨And.left, fun hz => ⟨hz, s, hF'App z hz ▸ ZFSet.mem_union.mpr (Or.inr hsAnot),
      (mem_genericSet hK.toIsFilter.subset).mpr hsK⟩⟩

/-- Conditioning a nice preorder `F_le` (supported below `α₂`) on `p₁ ∈ fsDomain M α₃` (`α₂ ⊆ α₃`):
returns `F' ∈ lmaNicePreorders M` such that at every stage `α ∈ ω₂^M` with `α₃ ⊆ α`,
`LMAStageGood M α (lmaIterLe book α) F'` holds AND for any `M`-generic `K` on `P_α` with `p₁ ∈ K`,
`fsEvalRel M F' (genericSet P_α K) = fsEvalRel M F_le (genericSet P_α K)`. -/
private theorem lmaIter_conditioned_stageGood (M : CTM.{u}) {book F_le α₂ α₃ p₁ : ZFSet.{u}}
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (lmaLambda M.carrier) (lmaNicePreorders M.carrier) book)
    (hFN : F_le ∈ lmaNicePreorders M.carrier)
    (hα₂2 : α₂ ∈ lmaLambda M.carrier) (hα₃2 : α₃ ∈ lmaLambda M.carrier) (h23 : α₂ ⊆ α₃)
    (hSupp : ∀ z ∈ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier),
      ∀ t ∈ apply F_le z, t ∈ fsDomain M.carrier α₂)
    (hp₁ : p₁ ∈ fsDomain M.carrier α₃)
    (hp₁Forces : ∀ (H : Set ZFSet.{u})
      (hH : IsGeneric (lmaIterPoset M.carrier book hBookM hBookFunc (lmaLambda M.carrier)
        (ZFSet.mem_insert _ _)) H), p₁ ∈ H →
      let RH := fsEvalRel M.carrier F_le (genericSet (lmaIterPoset M.carrier book hBookM hBookFunc
        (lmaLambda M.carrier) (ZFSet.mem_insert _ _)) H)
      (∀ ξ ∈ aleph1In M.carrier, ZFSet.pair ξ ξ ∈ RH) ∧
      (∀ ξ ∈ aleph1In M.carrier, ZFSet.pair ξ ∅ ∈ RH) ∧
      (∀ ξ η ζ, ZFSet.pair ξ η ∈ RH → ZFSet.pair η ζ ∈ RH → ZFSet.pair ξ ζ ∈ RH) ∧
      (∀ A ∈ (M.extend (lmaIterPoset M.carrier book hBookM hBookFunc (lmaLambda M.carrier)
          (ZFSet.mem_insert _ _)) hH).carrier,
        A ⊆ aleph1In M.carrier →
        (∀ ξ ∈ A, ∀ η ∈ A, ξ ≠ η → ∀ ζ ∈ aleph1In M.carrier,
          ¬ (ZFSet.pair ζ ξ ∈ RH ∧ ZFSet.pair ζ η ∈ RH)) →
        IsCountableIn (M.extend (lmaIterPoset M.carrier book hBookM hBookFunc (lmaLambda M.carrier)
          (ZFSet.mem_insert _ _)) hH).carrier A)) :
    ∃ F' ∈ lmaNicePreorders M.carrier,
      ∀ (α : ZFSet.{u}) (hα2 : α ∈ lmaLambda M.carrier), α₃ ⊆ α →
        LMAStageGood M.carrier α (lmaIterLe M.carrier book α) F' ∧
        ∀ (K : Set ZFSet.{u}),
          IsGeneric (lmaIterPoset M.carrier book hBookM hBookFunc α
            (ZFSet.mem_insert_of_mem _ hα2)) K → p₁ ∈ K →
          fsEvalRel M.carrier F' (genericSet (lmaIterPoset M.carrier book hBookM hBookFunc α
            (ZFSet.mem_insert_of_mem _ hα2)) K) =
          fsEvalRel M.carrier F_le (genericSet (lmaIterPoset M.carrier book hBookM hBookFunc α
            (ZFSet.mem_insert_of_mem _ hα2)) K) := by
  let hω2Ins : lmaLambda M.carrier ∈ insert (lmaLambda M.carrier) (lmaLambda M.carrier) :=
    ZFSet.mem_insert _ _
  let P₂ := lmaIterPoset M.carrier book hBookM hBookFunc (lmaLambda M.carrier) hω2Ins
  have hCCC₂ : HasCCC M.carrier P₂ := lmaIter_hasCCC M hBookM hBookFunc _ hω2Ins
  have hω2M : lmaLambda M.carrier ∈ M.carrier := lmaLambda_mem
  have hα₂M : α₂ ∈ M.carrier := TransitiveModel.trans hω2M hα₂2
  have hα₃M : α₃ ∈ M.carrier := TransitiveModel.trans hω2M hα₃2
  have hα₃Sub : α₃ ⊆ lmaLambda M.carrier := fun γ hγ => isOrdinal_lmaLambda.isTransitive _ hα₃2 hγ
  obtain ⟨F', hF'N, hDich⟩ := lmaIter_conditioned_build M hBookM hBookFunc hFN hα₃2 hp₁
  refine ⟨F', hF'N, fun α hα2 h3α => ?_⟩
  let hαIns := ZFSet.mem_insert_of_mem (lmaLambda M.carrier) hα2
  let Pα := lmaIterPoset M.carrier book hBookM hBookFunc α hαIns
  have hαM : α ∈ M.carrier := TransitiveModel.trans hω2M hα2
  have hαSub : α ⊆ lmaLambda M.carrier := fun γ hγ => isOrdinal_lmaLambda.isTransitive _ hα2 hγ
  have hCCCα : HasCCC M.carrier Pα := lmaIter_hasCCC M hBookM hBookFunc α hαIns
  have hPre : FSIsPreorder M.carrier α (lmaIterLe M.carrier book α) F' := by
    rw [lmaIter_isPreorder_iff M hBookM hBookFunc hαIns hF'N]
    intro K hK
    by_cases hp₁K : p₁ ∈ K
    · rw [(hDich α hα2 h3α K hK).1 hp₁K]
      have hp₁Pα : p₁ ∈ fsDomain M.carrier α := fsDomain_mono hα₃M hαM h3α hp₁
      obtain ⟨K', hK', hp₁K', hInter⟩ := lmaIter_generic_extend M hBookM hBookFunc hω2Ins hαIns
        hαSub hK (fsDomain_mono hα₃M hω2M hα₃Sub hp₁)
        (by rw [restrict_eq_self_of_mem_fsDomain hαM hp₁Pα]; exact hp₁K)
      have hRelEq : fsEvalRel M.carrier F_le (genericSet Pα K) =
          fsEvalRel M.carrier F_le (genericSet P₂ K') := by
        ext z; simp only [fsEvalRel, ZFSet.mem_sep]
        refine and_congr_right fun hz => exists_congr fun t => and_congr_right fun ht => ?_
        rw [mem_genericSet hK.toIsFilter.subset, mem_genericSet hK'.toIsFilter.subset]
        have htPα : t ∈ fsDomain M.carrier α :=
          fsDomain_mono hα₂M hαM (fun γ hγ => h3α (h23 hγ)) (hSupp z hz t ht)
        exact ⟨fun h => (hInter ▸ h).1, fun h => by rw [← hInter]; exact ⟨h, htPα⟩⟩
      rw [hRelEq]
      exact ⟨(hp₁Forces K' hK' hp₁K').1, (hp₁Forces K' hK' hp₁K').2.1,
        (hp₁Forces K' hK' hp₁K').2.2.1⟩
    · rw [(hDich α hα2 h3α K hK).2 hp₁K]
      have h01 : (∅ : ZFSet.{u}) ∈ aleph1In M.carrier :=
        omega_subset_alephNatIn 1 (zfNat_mem_omega 0)
      exact ⟨fun ξ hξ => ZFSet.pair_mem_prod.mpr ⟨hξ, hξ⟩,
        fun ξ hξ => ZFSet.pair_mem_prod.mpr ⟨hξ, h01⟩,
        fun ξ η ζ h1 h2 => ZFSet.pair_mem_prod.mpr
          ⟨(ZFSet.pair_mem_prod.mp h1).1, (ZFSet.pair_mem_prod.mp h2).2⟩⟩
  refine ⟨⟨hPre,
    (lmaIter_isCCC_iff M hBookM hBookFunc hαIns hF'N hPre hCCCα).mpr fun K hK A hAM hAnti => ?_⟩,
    fun K hK hp₁K => (hDich α hα2 h3α K hK).1 hp₁K⟩
  by_cases hp₁K : p₁ ∈ K
  · have hp₁Pα : p₁ ∈ fsDomain M.carrier α := fsDomain_mono hα₃M hαM h3α hp₁
    obtain ⟨K', hK', hp₁K', hInter⟩ := lmaIter_generic_extend M hBookM hBookFunc hω2Ins hαIns
      hαSub hK (fsDomain_mono hα₃M hω2M hα₃Sub hp₁)
      (by rw [restrict_eq_self_of_mem_fsDomain hαM hp₁Pα]; exact hp₁K)
    have hRelEq : fsEvalRel M.carrier F' (genericSet Pα K) =
        fsEvalRel M.carrier F_le (genericSet P₂ K') := by
      rw [(hDich α hα2 h3α K hK).1 hp₁K]
      ext z; simp only [fsEvalRel, ZFSet.mem_sep]
      refine and_congr_right fun hz => exists_congr fun t => and_congr_right fun ht => ?_
      rw [mem_genericSet hK.toIsFilter.subset, mem_genericSet hK'.toIsFilter.subset]
      have htPα : t ∈ fsDomain M.carrier α :=
        fsDomain_mono hα₂M hαM (fun γ hγ => h3α (h23 hγ)) (hSupp z hz t ht)
      exact ⟨fun h => (hInter ▸ h).1, fun h => by rw [← hInter]; exact ⟨h, htPα⟩⟩
    have hAM' : A ∈ (M.extend P₂ hK').carrier :=
      lmaIter_extend_subset hBookM hBookFunc hω2Ins hαIns hαSub hK hK' hInter hAM
    have hCntK' : IsCountableIn (M.extend P₂ hK').carrier A :=
      (hp₁Forces K' hK' hp₁K').2.2.2 A hAM' hAnti.1 fun ξ hξ η hη hne ζ hζ ⟨h1, h2⟩ =>
        hAnti.2 ξ hξ η hη hne ⟨ζ, hζ,
          (show ZFSet.pair ζ ξ ∈ fsEvalRel M.carrier F' (genericSet Pα K) by
            rw [hRelEq]; exact h1),
          (show ZFSet.pair ζ η ∈ fsEvalRel M.carrier F' (genericSet Pα K) by
            rw [hRelEq]; exact h2)⟩
    by_contra hUnc
    have hUnb := (unbounded_aleph1_iff_not_isCountableIn_ext M Pα hCCCα hK hAM hAnti.1).mpr hUnc
    exact (unbounded_aleph1_iff_not_isCountableIn_ext M P₂ hCCC₂ hK' hAM' hAnti.1).mp hUnb hCntK'
  · have hFull := (hDich α hα2 h3α K hK).2 hp₁K
    have h01 : (∅ : ZFSet.{u}) ∈ aleph1In M.carrier := omega_subset_alephNatIn 1 (zfNat_mem_omega 0)
    by_cases hNe : ∃ ξ₀, ξ₀ ∈ A
    · obtain ⟨ξ₀, hξ₀A⟩ := hNe
      have hSub : A ⊆ {ξ₀} := fun ξ hξA => ZFSet.mem_singleton.mpr (by
        by_contra hne
        exact hAnti.2 ξ hξA ξ₀ hξ₀A hne ⟨∅, h01,
          (show ZFSet.pair ∅ ξ ∈ fsEvalRel M.carrier F' (genericSet Pα K) by
            rw [hFull]; exact ZFSet.pair_mem_prod.mpr ⟨h01, hAnti.1 hξA⟩),
          (show ZFSet.pair ∅ ξ₀ ∈ fsEvalRel M.carrier F' (genericSet Pα K) by
            rw [hFull]; exact ZFSet.pair_mem_prod.mpr ⟨h01, hAnti.1 hξ₀A⟩)⟩)
      exact isCountableIn_of_subset hAM
        (TransitiveModel.singleton_mem (TransitiveModel.trans hAM hξ₀A)) hSub
        (isCountableIn_singleton (TransitiveModel.trans hAM hξ₀A))
    · push Not at hNe
      exact isCountableIn_of_subset hAM (TransitiveModel.empty_mem _)
        (fun ξ hξ => (hNe ξ hξ).elim) isCountableIn_empty

/-- Helper: for any `α ∈ ω₂^M`, every `M`-generic `G` on `P₂` contains some `p` with `α ∈ dom p`. -/
private theorem lmaIter_exists_dom_mem (M : CTM.{u}) {book α : ZFSet.{u}}
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (lmaLambda M.carrier) (lmaNicePreorders M.carrier) book)
    (hα2 : α ∈ lmaLambda M.carrier) (hαIns2 : insert α α ∈ lmaLambda M.carrier)
    {G : Set ZFSet.{u}}
    (hG : IsGeneric (lmaIterPoset M.carrier book hBookM hBookFunc (lmaLambda M.carrier)
      (ZFSet.mem_insert _ _)) G) :
    ∃ p ∈ G, α ∈ dom p := by
  let hω2Ins : lmaLambda M.carrier ∈ insert (lmaLambda M.carrier) (lmaLambda M.carrier) :=
    ZFSet.mem_insert _ _
  let hαIns : α ∈ insert (lmaLambda M.carrier) (lmaLambda M.carrier) :=
    ZFSet.mem_insert_of_mem _ hα2
  let hα1Ins : insert α α ∈ insert (lmaLambda M.carrier) (lmaLambda M.carrier) :=
    ZFSet.mem_insert_of_mem _ hαIns2
  let P₂ := lmaIterPoset M.carrier book hBookM hBookFunc (lmaLambda M.carrier) hω2Ins
  let Pα := lmaIterPoset M.carrier book hBookM hBookFunc α hαIns
  have hω2M : lmaLambda M.carrier ∈ M.carrier := lmaLambda_mem
  have h01 : (∅ : ZFSet.{u}) ∈ aleph1In M.carrier := omega_subset_alephNatIn 1 (zfNat_mem_omega 0)
  have hαM : α ∈ M.carrier := TransitiveModel.trans hω2M hα2
  have hαSub : α ⊆ lmaLambda M.carrier := fun γ hγ => isOrdinal_lmaLambda.isTransitive _ hα2 hγ
  have hα1M : insert α α ∈ M.carrier := TransitiveModel.insert_mem hαM hαM
  have hα1Sub : insert α α ⊆ lmaLambda M.carrier :=
    fun γ hγ => isOrdinal_lmaLambda.isTransitive _ hαIns2 hγ
  have hαSubα1 : α ⊆ insert α α := fun γ hγ => ZFSet.mem_insert_of_mem _ hγ
  let D0 := ZFSet.sep (fun p => α ∈ dom p) P₂.P
  have hD0M : D0 ∈ M.carrier := by
    have hD1 := (PureDelta0.mem_dom 1 0).toDefinable1 (M := M.carrier) [α]
      (fun z hz => by simp only [List.mem_singleton] at hz; exact hz ▸ hαM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero]) P₂.P_mem
  have hD0Dense : P₂.IsDense D0 := by
    intro w hw
    by_cases hαw : α ∈ dom w
    · exact ⟨w, ZFSet.mem_sep.mpr ⟨hw, hαw⟩, P₂.le_refl w hw⟩
    · have hwα : restrict w α ∈ fsDomain M.carrier α := restrict_mem_fsDomain hω2M hαM hαSub hw
      obtain ⟨huM, huSub, huFn, huFin⟩ := (mem_fsDomain hαM).mp hwα
      let q := insert (ZFSet.pair α ∅) (restrict w α)
      have hqPα1 : q ∈ fsDomain M.carrier (insert α α) := by
        refine (mem_fsDomain hα1M).mpr ⟨TransitiveModel.insert_mem
          (TransitiveModel.pair_mem hαM (TransitiveModel.empty_mem M.carrier)) huM,
          fun z hz => (ZFSet.mem_insert_iff.mp hz).elim
            (fun h => h ▸ ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert _ _, h01⟩)
            (fun h => let ⟨γ, hγ, ζ, hζ, hE⟩ := ZFSet.mem_prod.mp (huSub h)
              hE ▸ ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert_of_mem _ hγ, hζ⟩),
          ⟨fun z hz => (ZFSet.mem_insert_iff.mp hz).elim (fun h => ⟨α, ∅, h⟩) (huFn.1 z),
           fun γ ζ₁ ζ₂ h1 h2 => by
            rcases ZFSet.mem_insert_iff.mp h1 with h1' | h1u <;>
              rcases ZFSet.mem_insert_iff.mp h2 with h2' | h2u
            · exact (ZFSet.pair_inj.mp (h1'.trans h2'.symm)).2
            · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp h1'
              exact (ZFSet.mem_irrefl γ (ZFSet.pair_mem_prod.mp (huSub h2u)).1).elim
            · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp h2'
              exact (ZFSet.mem_irrefl γ (ZFSet.pair_mem_prod.mp (huSub h1u)).1).elim
            · exact huFn.2 γ ζ₁ ζ₂ h1u h2u⟩, ?_⟩
        have hdom : dom q = insert α (dom (restrict w α)) := by
          ext γ; simp only [mem_dom, ZFSet.mem_insert_iff]
          exact ⟨fun ⟨ζ, h⟩ => (ZFSet.mem_insert_iff.mp h).elim
              (fun hE => Or.inl (ZFSet.pair_inj.mp hE).1) (fun h' => Or.inr ⟨ζ, h'⟩),
            fun h => h.elim (fun hE => hE ▸ ⟨∅, ZFSet.mem_insert _ _⟩)
              (fun ⟨ζ, h'⟩ => ⟨ζ, ZFSet.mem_insert_of_mem _ h'⟩)⟩
        rw [hdom]; exact isFiniteIn_insert hαM (dom_mem huM) huFin
      have hRestrEq : restrict w (insert α α) = restrict w α := by
        ext z; simp only [mem_restrict]
        refine ⟨fun ⟨hzw, γ, hγ1, ζ, hE⟩ => ?_,
          fun ⟨hzw, γ, hγα, ζ, hE⟩ => ⟨hzw, γ, ZFSet.mem_insert_of_mem _ hγα, ζ, hE⟩⟩
        rcases ZFSet.mem_insert_iff.mp hγ1 with rfl | hγα
        · exact (hαw (mem_dom.mpr ⟨ζ, hE ▸ hzw⟩)).elim
        · exact ⟨hzw, γ, hγα, ζ, hE⟩
      have hqLe : ZFSet.pair q (restrict w (insert α α)) ∈
          lmaIterLe M.carrier book (insert α α) := by
        rw [hRestrEq, mem_lmaIterLe_iff hα1Sub hα1M]
        have hqFn := ((mem_fsDomain hα1M).mp hqPα1).2.2.1
        have hRestrQ : restrict q α = restrict w α := by
          ext z; constructor
          · intro hz; obtain ⟨hzq, γ, hγα, ζ, rfl⟩ := mem_restrict.mp hz
            rcases ZFSet.mem_insert_iff.mp hzq with hE | hzu
            · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp hE; exact (ZFSet.mem_irrefl γ hγα).elim
            · exact hzu
          · intro hzu; obtain ⟨γ, hγα, ζ, _, rfl⟩ := ZFSet.mem_prod.mp (huSub hzu)
            exact mem_restrict.mpr ⟨ZFSet.mem_insert_of_mem _ hzu, γ, hγα, ζ, rfl⟩
        refine ⟨hqPα1, fsDomain_mono hαM hα1M hαSubα1 hwα,
          fun γ hγ => let ⟨ζ, h⟩ := mem_dom.mp hγ
            mem_dom.mpr ⟨ζ, ZFSet.mem_insert_of_mem _ h⟩, fun γ hγ hG' => ?_⟩
        have hγα := (ZFSet.mem_inter.mp (dom_restrict ▸ hγ)).2
        have hγSubα : γ ⊆ α := fun δ hδ => (isOrdinal_lmaLambda.mem hα2).isTransitive _ hγα hδ
        have hγq : γ ∈ dom q := let ⟨ζ, h⟩ := mem_dom.mp hγ
          mem_dom.mpr ⟨ζ, ZFSet.mem_insert_of_mem _ h⟩
        rw [← restrict_restrict_of_subset hγSubα, hRestrQ, ← apply_restrict hqFn hγq hγα, hRestrQ]
        exact ((mem_lmaIterLe_iff hαSub hαM).mp (Pα.le_refl _ hwα)).2.2.2 γ hγ hG'
      obtain ⟨hrP₂, _, _, hrw⟩ :=
        lmaIter_compat_of_le_restrict hω2Ins hα1Ins hα1Sub hw hqPα1 hqLe
      exact ⟨q ∪ (w \ restrict w (insert α α)), ZFSet.mem_sep.mpr ⟨hrP₂,
        mem_dom.mpr ⟨∅, ZFSet.mem_union.mpr (Or.inl (ZFSet.mem_insert _ _))⟩⟩, hrw⟩
  obtain ⟨p, hpG, hpD⟩ := hG.meets_dense D0 hD0M hD0Dense
  exact ⟨p, hpG, (ZFSet.mem_sep.mp hpD).2⟩

/-- Helper: the stage-`α` filter `H := { apply p α | p ∈ G ∧ α ∈ dom p } ∈ M[G]` is a filter on
`(ω₁^M, R_α, ∅)`. -/
private theorem lmaIter_stage_filter_basic (M : CTM.{u}) {book α : ZFSet.{u}}
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (lmaLambda M.carrier) (lmaNicePreorders M.carrier) book)
    (hα2 : α ∈ lmaLambda M.carrier)
    (hGood : LMAStageGood M.carrier α (lmaIterLe M.carrier book α) (apply book α))
    {G : Set ZFSet.{u}}
    (hG : IsGeneric (lmaIterPoset M.carrier book hBookM hBookFunc (lmaLambda M.carrier)
      (ZFSet.mem_insert _ _)) G) :
    let hω2Ins : lmaLambda M.carrier ∈ insert (lmaLambda M.carrier) (lmaLambda M.carrier) :=
      ZFSet.mem_insert _ _
    let P₂ := lmaIterPoset M.carrier book hBookM hBookFunc (lmaLambda M.carrier) hω2Ins
    let Pα := lmaIterPoset M.carrier book hBookM hBookFunc α (ZFSet.mem_insert_of_mem _ hα2)
    let Gα : Set ZFSet.{u} := { p | p ∈ G ∧ p ∈ fsDomain M.carrier α }
    let Rα := fsEvalRel M.carrier (apply book α) (genericSet Pα Gα)
    let H := ZFSet.sep (fun ξ => ∃ p ∈ genericSet P₂ G, ZFSet.pair α ξ ∈ p) (aleph1In M.carrier)
    H ∈ (M.extend P₂ hG).carrier ∧ H ⊆ aleph1In M.carrier ∧ (∅ : ZFSet.{u}) ∈ H ∧
      (∀ ξ ∈ H, ∀ η ∈ aleph1In M.carrier, ZFSet.pair ξ η ∈ Rα → η ∈ H) ∧
      (∀ ξ ∈ H, ∀ η ∈ H, ∃ ζ ∈ H, ZFSet.pair ζ ξ ∈ Rα ∧ ZFSet.pair ζ η ∈ Rα) ∧
      (∀ p ∈ G, restrict p α ∈ Gα) := by
  let hω2Ins : lmaLambda M.carrier ∈ insert (lmaLambda M.carrier) (lmaLambda M.carrier) :=
    ZFSet.mem_insert _ _
  let hαIns : α ∈ insert (lmaLambda M.carrier) (lmaLambda M.carrier) :=
    ZFSet.mem_insert_of_mem _ hα2
  let P₂ := lmaIterPoset M.carrier book hBookM hBookFunc (lmaLambda M.carrier) hω2Ins
  let Pα := lmaIterPoset M.carrier book hBookM hBookFunc α hαIns
  have hω1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hω2M : lmaLambda M.carrier ∈ M.carrier := lmaLambda_mem
  have h01 : (∅ : ZFSet.{u}) ∈ aleph1In M.carrier := omega_subset_alephNatIn 1 (zfNat_mem_omega 0)
  have hαM : α ∈ M.carrier := TransitiveModel.trans hω2M hα2
  have hαSub : α ⊆ lmaLambda M.carrier := fun γ hγ => isOrdinal_lmaLambda.isTransitive _ hα2 hγ
  have hαIns2 : insert α α ∈ lmaLambda M.carrier := by
    have hLim := isSuccLimit_rank_of_isCardinalIn hω2M isCardinalIn_lmaLambda
      (omega_subset_lmaLambda)
    have hLt : α.rank < (lmaLambda M.carrier).rank := by
      rw [← Ordinal.toZFSet_mem_toZFSet_iff, (isOrdinal_lmaLambda.mem hα2).toZFSet_rank_eq,
        isOrdinal_lmaLambda.toZFSet_rank_eq]; exact hα2
    rw [← isOrdinal_lmaLambda.toZFSet_rank_eq, ← (isOrdinal_lmaLambda.mem hα2).toZFSet_rank_eq,
      ← toZFSet_succ]
    exact Ordinal.toZFSet_mem_toZFSet_iff.mpr (hLim.succ_lt hLt)
  have hα1M : insert α α ∈ M.carrier := TransitiveModel.insert_mem hαM hαM
  have hα1Sub : insert α α ⊆ lmaLambda M.carrier :=
    fun γ hγ => isOrdinal_lmaLambda.isTransitive _ hαIns2 hγ
  let Gα : Set ZFSet.{u} := { p | p ∈ G ∧ p ∈ fsDomain M.carrier α }
  have hGα : IsGeneric Pα Gα := lmaIter_generic_restrict hBookM hBookFunc hω2Ins hαIns hαSub hG
  have hFαN : apply book α ∈ lmaNicePreorders M.carrier :=
    (ZFSet.pair_mem_prod.mp (hBookFunc.1 (pair_apply_mem (isFunction_of_isFunc hBookFunc)
      ((dom_eq_of_isFunc hBookFunc).symm ▸ hα2)))).2
  let MG := (M.extend P₂ hG).carrier
  let GSet := genericSet P₂ G
  let H := ZFSet.sep (fun ξ => ∃ p ∈ GSet, ZFSet.pair α ξ ∈ p) (aleph1In M.carrier)
  have hHM : H ∈ MG := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ∃ p ∈ ρ 1, ZFSet.pair (ρ 2) (ρ 0) ∈ p) :=
      PureDelta0.bex 1 (PureDelta0.pair_mem 3 1 0)
    have hD1 := hRaw.toDefinable1 (M := MG) [GSet, α] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl
      · exact genericSet_mem_genericExtension P₂ hG.toIsFilter
      · exact subset_genericExtension P₂ hG.toIsFilter.one_mem hαM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ])
      (subset_genericExtension P₂ hG.toIsFilter.one_mem hω1M)
  have hMemH : ∀ ξ, ξ ∈ H ↔ ξ ∈ aleph1In M.carrier ∧ ∃ p ∈ G, ZFSet.pair α ξ ∈ p := fun ξ => by
    simp only [H, ZFSet.mem_sep]
    exact and_congr_right fun _ => exists_congr fun p =>
      and_congr_left fun _ => mem_genericSet hG.toIsFilter.subset
  have hRestrGα : ∀ p ∈ G, restrict p α ∈ Gα := by
    intro p hpG
    have hpP₂ := hG.toIsFilter.subset hpG
    have hrα : restrict p α ∈ fsDomain M.carrier α := restrict_mem_fsDomain hω2M hαM hαSub hpP₂
    have hple : P₂.Le p (restrict p α) := by
      rw [ForcingPoset.Le]
      change ZFSet.pair p (restrict p α) ∈ lmaIterLe M.carrier book (lmaLambda M.carrier)
      rw [mem_lmaIterLe_iff (fun _ h => h) hω2M]
      refine ⟨hpP₂, fsDomain_mono hαM hω2M hαSub hrα,
        fun γ hγ => (ZFSet.mem_inter.mp (dom_restrict ▸ hγ)).1, fun γ hγ hG' => ?_⟩
      obtain ⟨hγp, hγα⟩ := ZFSet.mem_inter.mp (dom_restrict ▸ hγ)
      rw [apply_restrict ((mem_fsDomain hω2M).mp hpP₂).2.2.1 hγp hγα]
      exact ((mem_lmaIterLe_iff (fun _ h => h) hω2M).mp (P₂.le_refl p hpP₂)).2.2.2 γ hγp hG'
    exact ⟨hG.toIsFilter.upward hpG (fsDomain_mono hαM hω2M hαSub hrα) hple, hrα⟩
  have hUp : ∀ ξ ∈ H, ∀ η ∈ aleph1In M.carrier,
      ZFSet.pair ξ η ∈ fsEvalRel M.carrier (apply book α) (genericSet Pα Gα) → η ∈ H := by
    intro ξ hξH η hη1 hξη
    obtain ⟨hξ1, p, hpG, hαξ⟩ := (hMemH ξ).mp hξH
    obtain ⟨_, _, t, htF, htGα⟩ := mem_fsEvalRel.mp hξη
    have htGα' : t ∈ Gα := (mem_genericSet hGα.toIsFilter.subset).mp htGα
    obtain ⟨v, hvG, hvp, hvt⟩ := hG.toIsFilter.directed hpG htGα'.1
    have hvP₂ := hG.toIsFilter.subset hvG
    have hvα : restrict v α ∈ fsDomain M.carrier α := restrict_mem_fsDomain hω2M hαM hαSub hvP₂
    have hvαt : Pα.Le (restrict v α) t := by
      have h1 := lmaIter_le_restrict hω2Ins hαIns hαSub hvt
      rwa [restrict_eq_self_of_mem_fsDomain hαM htGα'.2] at h1
    let q := insert (ZFSet.pair α η) (restrict v α)
    have hqPα1 : q ∈ fsDomain M.carrier (insert α α) := by
      obtain ⟨huM, huSub, huFn, huFin⟩ := (mem_fsDomain hαM).mp hvα
      refine (mem_fsDomain hα1M).mpr ⟨TransitiveModel.insert_mem
        (TransitiveModel.pair_mem hαM (TransitiveModel.trans hω1M hη1)) huM,
        fun z hz => by
          rcases ZFSet.mem_insert_iff.mp hz with rfl | hzu
          · exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert _ _, hη1⟩
          · obtain ⟨γ, hγ, ζ, hζ, rfl⟩ := ZFSet.mem_prod.mp (huSub hzu)
            exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert_of_mem _ hγ, hζ⟩,
        ⟨fun z hz => by
          rcases ZFSet.mem_insert_iff.mp hz with rfl | hzu
          · exact ⟨α, η, rfl⟩
          · exact huFn.1 z hzu,
         fun γ ζ₁ ζ₂ h1 h2 => by
          rcases ZFSet.mem_insert_iff.mp h1 with h1' | h1u <;>
            rcases ZFSet.mem_insert_iff.mp h2 with h2' | h2u
          · exact (ZFSet.pair_inj.mp (h1'.trans h2'.symm)).2
          · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp h1'
            exact (ZFSet.mem_irrefl γ (ZFSet.pair_mem_prod.mp (huSub h2u)).1).elim
          · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp h2'
            exact (ZFSet.mem_irrefl γ (ZFSet.pair_mem_prod.mp (huSub h1u)).1).elim
          · exact huFn.2 γ ζ₁ ζ₂ h1u h2u⟩, ?_⟩
      have hdomQ : dom q = insert α (dom (restrict v α)) := by
        ext γ; simp only [mem_dom, ZFSet.mem_insert_iff]
        exact ⟨fun ⟨ζ, h⟩ => (ZFSet.mem_insert_iff.mp h).elim
            (fun hE => Or.inl (ZFSet.pair_inj.mp hE).1) (fun h' => Or.inr ⟨ζ, h'⟩),
          fun h => h.elim (fun hE => hE ▸ ⟨η, ZFSet.mem_insert _ _⟩)
            (fun ⟨ζ, h'⟩ => ⟨ζ, ZFSet.mem_insert_of_mem _ h'⟩)⟩
      rw [hdomQ]; exact isFiniteIn_insert hαM (dom_mem huM) huFin
    have hvq : P₂.Le v q := by
      rw [ForcingPoset.Le]; change ZFSet.pair v q ∈ lmaIterLe M.carrier book (lmaLambda M.carrier)
      rw [mem_lmaIterLe_iff (fun _ h => h) hω2M]
      have hαp : α ∈ dom p := mem_dom.mpr ⟨ξ, hαξ⟩
      have hvp' := (mem_lmaIterLe_iff (fun _ h => h) hω2M).mp hvp
      have hαv : α ∈ dom v := hvp'.2.2.1 hαp
      have hvFn := ((mem_fsDomain hω2M).mp hvP₂).2.2.1
      have hqFn := ((mem_fsDomain hα1M).mp hqPα1).2.2.1
      refine ⟨hvP₂, fsDomain_mono hα1M hω2M hα1Sub hqPα1, fun γ hγ => ?_, fun γ hγ hG' => ?_⟩
      · obtain ⟨ζ, hγζ⟩ := mem_dom.mp hγ
        rcases ZFSet.mem_insert_iff.mp hγζ with hEq | hzu
        · exact (ZFSet.pair_inj.mp hEq).1 ▸ hαv
        · exact (ZFSet.mem_inter.mp (dom_restrict ▸ mem_dom.mpr ⟨ζ, hzu⟩)).1
      · obtain ⟨ζ, hγζ⟩ := mem_dom.mp hγ
        rcases ZFSet.mem_insert_iff.mp hγζ with hEq | hzu
        · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp hEq
          rw [apply_eq_of_mem hqFn (ZFSet.mem_insert _ _)]
          have h1 := hvp'.2.2.2 γ hαp hGood
          rw [apply_eq_of_mem ((mem_fsDomain hω2M).mp (hG.toIsFilter.subset hpG)).2.2.1 hαξ] at h1
          have hvζ1 : apply v γ ∈ aleph1In M.carrier := (ZFSet.pair_mem_prod.mp
            (((mem_fsDomain hω2M).mp hvP₂).2.1 (pair_apply_mem hvFn hαv))).2
          exact hGood.1.2.2 (restrict v γ) hvα (apply v γ) hvζ1 ξ hξ1 η hη1 h1
            (fun w hw hwv => ⟨w, hw, Pα.le_refl w hw, t, htF, htGα'.2, Pα.le_trans hwv hvαt⟩)
        · have hγv : γ ∈ dom v := (ZFSet.mem_inter.mp (dom_restrict ▸ mem_dom.mpr ⟨ζ, hzu⟩)).1
          have hAppQ : apply q γ = apply v γ := by
            rw [apply_eq_of_mem hqFn hγζ, apply_eq_of_mem hvFn (mem_restrict.mp hzu).1]
          rw [hAppQ]
          exact ((mem_lmaIterLe_iff (fun _ h => h) hω2M).mp (P₂.le_refl v hvP₂)).2.2.2 γ hγv hG'
    exact (hMemH η).mpr ⟨hη1, q,
      hG.toIsFilter.upward hvG (fsDomain_mono hα1M hω2M hα1Sub hqPα1) hvq, ZFSet.mem_insert _ _⟩
  have h0H : (∅ : ZFSet.{u}) ∈ H := by
    obtain ⟨p, hpG, hαp⟩ := lmaIter_exists_dom_mem M hBookM hBookFunc hα2 hαIns2 hG
    have hξp := pair_apply_mem ((mem_fsDomain hω2M).mp (hG.toIsFilter.subset hpG)).2.2.1 hαp
    have hξ1 : apply p α ∈ aleph1In M.carrier :=
      (ZFSet.pair_mem_prod.mp (((mem_fsDomain hω2M).mp (hG.toIsFilter.subset hpG)).2.1 hξp)).2
    exact hUp (apply p α) ((hMemH _).mpr ⟨hξ1, p, hpG, hξp⟩) ∅ h01
      ((lmaNameMem_iff_forall_generic M hBookM hBookFunc hαIns hFαN Pα.one_mem_P hξ1 h01).mp
        (hGood.1.2.1 (apply p α) hξ1) Gα hGα hGα.toIsFilter.one_mem)
  have hDir : ∀ ξ ∈ H, ∀ η ∈ H, ∃ ζ ∈ H,
      ZFSet.pair ζ ξ ∈ fsEvalRel M.carrier (apply book α) (genericSet Pα Gα) ∧
      ZFSet.pair ζ η ∈ fsEvalRel M.carrier (apply book α) (genericSet Pα Gα) := by
    intro ξ hξH η hηH
    obtain ⟨hξ1, p₁, hp₁G, hαξ⟩ := (hMemH ξ).mp hξH
    obtain ⟨hη1, p₂, hp₂G, hαη⟩ := (hMemH η).mp hηH
    obtain ⟨r, hrG, hrp₁, hrp₂⟩ := hG.toIsFilter.directed hp₁G hp₂G
    have hrP₂ := hG.toIsFilter.subset hrG
    have hαp₁ : α ∈ dom p₁ := mem_dom.mpr ⟨ξ, hαξ⟩
    have hαp₂ : α ∈ dom p₂ := mem_dom.mpr ⟨η, hαη⟩
    have hαr : α ∈ dom r := ((mem_lmaIterLe_iff (fun _ h => h) hω2M).mp hrp₁).2.2.1 hαp₁
    have hζr := pair_apply_mem ((mem_fsDomain hω2M).mp hrP₂).2.2.1 hαr
    have hζ1 : apply r α ∈ aleph1In M.carrier :=
      (ZFSet.pair_mem_prod.mp (((mem_fsDomain hω2M).mp hrP₂).2.1 hζr)).2
    have hrαG : restrict r α ∈ Gα := hRestrGα r hrG
    have h1 := ((mem_lmaIterLe_iff (fun _ h => h) hω2M).mp hrp₁).2.2.2 α hαp₁ hGood
    rw [apply_eq_of_mem ((mem_fsDomain hω2M).mp (hG.toIsFilter.subset hp₁G)).2.2.1 hαξ] at h1
    have h2 := ((mem_lmaIterLe_iff (fun _ h => h) hω2M).mp hrp₂).2.2.2 α hαp₂ hGood
    rw [apply_eq_of_mem ((mem_fsDomain hω2M).mp (hG.toIsFilter.subset hp₂G)).2.2.1 hαη] at h2
    exact ⟨apply r α, (hMemH _).mpr ⟨hζ1, r, hrG, hζr⟩,
      (lmaNameMem_iff_forall_generic M hBookM hBookFunc hαIns hFαN hrαG.2 hζ1 hξ1).mp
        h1 Gα hGα hrαG,
      (lmaNameMem_iff_forall_generic M hBookM hBookFunc hαIns hFαN hrαG.2 hζ1 hη1).mp
        h2 Gα hGα hrαG⟩
  exact ⟨hHM, ZFSet.sep_subset, h0H, hUp, hDir, hRestrGα⟩

/-- Helper: definability in `M` of the stage-`(α+1)` dense set `UD` deciding membership in `g`. -/
private theorem lmaIter_stage_ud_mem (M : CTM.{u}) {book α g : ZFSet.{u}}
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (lmaLambda M.carrier) (lmaNicePreorders M.carrier) book)
    (hα2 : α ∈ lmaLambda M.carrier)
    (hαIns2 : insert α α ∈ lmaLambda M.carrier)
    (hgCnt : g ∈ lmaCntFuns M.carrier) :
    let Pα := lmaIterPoset M.carrier book hBookM hBookFunc α (ZFSet.mem_insert_of_mem _ hα2)
    let Pα1 := lmaIterPoset M.carrier book hBookM hBookFunc (insert α α)
      (ZFSet.mem_insert_of_mem _ hαIns2)
    ZFSet.sep (fun q =>
      (α ∈ dom q ∧ FSInA Pα.P Pα.le g (restrict q α) (apply q α)) ∨
      (∃ ξ ∈ aleph1In M.carrier, ∀ r ∈ Pα.P, Pα.Le r (restrict q α) → ∀ η ∈ aleph1In M.carrier,
        ¬ (FSNameMem Pα.P Pα.le (apply book α) r η ξ ∧ FSInA Pα.P Pα.le g r η))) Pα1.P
      ∈ M.carrier := by
  let hω2Ins : lmaLambda M.carrier ∈ insert (lmaLambda M.carrier) (lmaLambda M.carrier) :=
    ZFSet.mem_insert _ _
  let P₂ := lmaIterPoset M.carrier book hBookM hBookFunc (lmaLambda M.carrier) hω2Ins
  let Pα := lmaIterPoset M.carrier book hBookM hBookFunc α (ZFSet.mem_insert_of_mem _ hα2)
  let Pα1 := lmaIterPoset M.carrier book hBookM hBookFunc (insert α α)
    (ZFSet.mem_insert_of_mem _ hαIns2)
  have hω1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hω2M : lmaLambda M.carrier ∈ M.carrier := lmaLambda_mem
  have hαM : α ∈ M.carrier := TransitiveModel.trans hω2M hα2
  have hα1M : insert α α ∈ M.carrier := TransitiveModel.insert_mem hαM hαM
  have hαSub : α ⊆ lmaLambda M.carrier := fun γ hγ => isOrdinal_lmaLambda.isTransitive _ hα2 hγ
  have hαSubα1 : α ⊆ insert α α := fun γ hγ => ZFSet.mem_insert_of_mem _ hγ
  have hFαN : apply book α ∈ lmaNicePreorders M.carrier :=
    (ZFSet.pair_mem_prod.mp (hBookFunc.1 (pair_apply_mem (isFunction_of_isFunc hBookFunc)
      ((dom_eq_of_isFunc hBookFunc).symm ▸ hα2)))).2
  have hgM : g ∈ M.carrier := TransitiveModel.trans lmaCntFuns_mem hgCnt
  have hDomSub (a b : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => dom (ρ a) ⊆ ρ b) :=
    PureDelta0.ball_dom a (PureDelta0.mem 0 (b + 1))
  have hRestrQ : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      (∀ z ∈ ρ 0, z ∈ ρ 1 ∧ ∃ γ ∈ ρ 2, ∃ η ∈ ρ 6, z = ZFSet.pair γ η) ∧
      (∀ z ∈ ρ 1, (∃ γ ∈ ρ 2, ∃ η ∈ ρ 6, z = ZFSet.pair γ η) → z ∈ ρ 0)) :=
    (PureDelta0.ball 0 ((PureDelta0.mem 0 2).and
      (PureDelta0.bex 3 (PureDelta0.bex 8 (PureDelta0.isPair 1 0 2))))).and
    (PureDelta0.ball 1 ((PureDelta0.bex 3 (PureDelta0.bex 8 (PureDelta0.isPair 1 0 2))).imp
      (PureDelta0.mem 0 1)))
  let inA1 : ℕ → ℕ | 0 => 3 | 1 => 4 | 2 => 6 | 3 => 1 | 4 => 0 | _ => 8
  let inA2 : ℕ → ℕ | 0 => 5 | 1 => 6 | 2 => 8 | 3 => 1 | 4 => 0 | _ => 10
  let memF2 : ℕ → ℕ | 0 => 5 | 1 => 6 | 2 => 7 | 3 => 1 | 4 => 0 | 5 => 2 | _ => 10
  have hRaw : PureDelta0 _ :=
    PureDelta0.bex 6 ((hDomSub 0 2).and (hRestrQ.and
      ((PureDelta0.bex 6 ((PureDelta0.pair_mem 3 0 2).and (pureDelta0_fsInA.reindex inA1))).or
       (PureDelta0.bex 6 (PureDelta0.ball 8 ((hDomSub 0 4).imp ((PureDelta0.pair_mem 0 2 5).imp
         (PureDelta0.ball 8 (((pureDelta0_fsNameMem.reindex memF2).and
           (pureDelta0_fsInA.reindex inA2)).not)))))))))
  have hD1 := hRaw.toDefinable1 (M := M.carrier)
    [α, Pα.le, apply book α, g, aleph1In M.carrier, P₂.P] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl | rfl
      · exact hαM
      · exact Pα.le_mem
      · exact TransitiveModel.trans lmaNicePreorders_mem hFαN
      · exact hgM
      · exact hω1M
      · exact P₂.P_mem)
  have hFαFunc := ((TransitiveModel.mem_funsIn (TransitiveModel.prod_mem hω1M hω1M)
    (cntSubsetsIn_mem P₂.P_mem)).mp hFαN).2
  have hgFunc' := ((TransitiveModel.mem_funsIn hω1M (cntSubsetsIn_mem P₂.P_mem)).mp hgCnt).2
  have hDomIff : ∀ x, x ∈ Pα.P ↔ x ∈ P₂.P ∧ dom x ⊆ α :=
    fun x => mem_fsDomain_iff_dom_subset hαM hω2M hαSub
  have hMemIff : ∀ p ξ η, ξ ∈ aleph1In M.carrier → η ∈ aleph1In M.carrier →
      (FSNameMem Pα.P Pα.le (apply book α) p ξ η ↔
        ∀ q ∈ P₂.P, dom q ⊆ α → ZFSet.pair q p ∈ Pα.le →
          ∃ r ∈ P₂.P, dom r ⊆ α ∧ ZFSet.pair r q ∈ Pα.le ∧
            ∃ S ∈ ran (apply book α), ZFSet.pair (ZFSet.pair ξ η) S ∈ apply book α ∧
              ∃ t ∈ S, t ∈ P₂.P ∧ dom t ⊆ α ∧ ZFSet.pair r t ∈ Pα.le) := by
    intro p ξ η hξ hη
    have hFapp := pair_apply_mem (isFunction_of_isFunc hFαFunc)
      ((dom_eq_of_isFunc hFαFunc).symm ▸ ZFSet.pair_mem_prod.mpr ⟨hξ, hη⟩)
    simp only [FSNameMem, hDomIff, and_imp]
    refine forall_congr' fun q => imp_congr_right fun _ => imp_congr_right fun _ =>
      imp_congr_right fun _ => exists_congr fun r =>
      ⟨fun ⟨⟨hrP, hrD⟩, hrq, t, ht, ⟨htP, htD⟩, hrt⟩ =>
        ⟨hrP, hrD, hrq, apply (apply book α) (ZFSet.pair ξ η), mem_ran.mpr ⟨_, hFapp⟩, hFapp,
          t, ht, htP, htD, hrt⟩,
       fun ⟨hrP, hrD, hrq, S, _, hFS, t, ht, htP, htD, hrt⟩ =>
        ⟨⟨hrP, hrD⟩, hrq, t, ((isFunction_of_isFunc hFαFunc).2 _ S _ hFS hFapp) ▸ ht,
          ⟨htP, htD⟩, hrt⟩⟩
  have hInAIff : ∀ p ξ, ξ ∈ aleph1In M.carrier →
      (FSInA Pα.P Pα.le g p ξ ↔
        ∀ q ∈ P₂.P, dom q ⊆ α → ZFSet.pair q p ∈ Pα.le →
          ∃ r ∈ P₂.P, dom r ⊆ α ∧ ZFSet.pair r q ∈ Pα.le ∧
            ∃ S ∈ ran g, ZFSet.pair ξ S ∈ g ∧
              ∃ t ∈ S, t ∈ P₂.P ∧ dom t ⊆ α ∧ ZFSet.pair r t ∈ Pα.le) := by
    intro p ξ hξ
    have hgapp := pair_apply_mem (isFunction_of_isFunc hgFunc')
      ((dom_eq_of_isFunc hgFunc').symm ▸ hξ)
    simp only [FSInA, hDomIff, and_imp]
    refine forall_congr' fun q => imp_congr_right fun _ => imp_congr_right fun _ =>
      imp_congr_right fun _ => exists_congr fun r =>
      ⟨fun ⟨⟨hrP, hrD⟩, hrq, t, ht, ⟨htP, htD⟩, hrt⟩ =>
        ⟨hrP, hrD, hrq, apply g ξ, mem_ran.mpr ⟨_, hgapp⟩, hgapp, t, ht, htP, htD, hrt⟩,
       fun ⟨hrP, hrD, hrq, S, _, hgS, t, ht, htP, htD, hrt⟩ =>
        ⟨⟨hrP, hrD⟩, hrq, t, ((isFunction_of_isFunc hgFunc').2 _ S _ hgS hgapp) ▸ ht,
          ⟨htP, htD⟩, hrt⟩⟩
  have hEqUD : ZFSet.sep (fun q =>
        (α ∈ dom q ∧ FSInA Pα.P Pα.le g (restrict q α) (apply q α)) ∨
        (∃ ξ ∈ aleph1In M.carrier, ∀ r ∈ Pα.P, Pα.Le r (restrict q α) → ∀ η ∈ aleph1In M.carrier,
          ¬ (FSNameMem Pα.P Pα.le (apply book α) r η ξ ∧ FSInA Pα.P Pα.le g r η))) Pα1.P =
      ZFSet.sep (fun q =>
        ∃ q' ∈ P₂.P, dom q' ⊆ α ∧
          ((∀ z ∈ q', z ∈ q ∧ ∃ γ ∈ α, ∃ η ∈ aleph1In M.carrier, z = ZFSet.pair γ η) ∧
           (∀ z ∈ q, (∃ γ ∈ α, ∃ η ∈ aleph1In M.carrier, z = ZFSet.pair γ η) → z ∈ q')) ∧
          ((∃ ζ ∈ aleph1In M.carrier, ZFSet.pair α ζ ∈ q ∧ FSInA Pα.P Pα.le g q' ζ) ∨
           (∃ ξ ∈ aleph1In M.carrier, ∀ r ∈ Pα.P, Pα.Le r q' → ∀ η ∈ aleph1In M.carrier,
             ¬ (FSNameMem Pα.P Pα.le (apply book α) r η ξ ∧ FSInA Pα.P Pα.le g r η)))) Pα1.P := by
    ext q; simp only [ZFSet.mem_sep]
    refine and_congr_right fun hqP => ?_
    have hRestrSpec : ∀ q',
        ((∀ z ∈ q', z ∈ q ∧ ∃ γ ∈ α, ∃ η ∈ aleph1In M.carrier, z = ZFSet.pair γ η) ∧
         (∀ z ∈ q, (∃ γ ∈ α, ∃ η ∈ aleph1In M.carrier, z = ZFSet.pair γ η) → z ∈ q')) ↔
        q' = restrict q α := fun q' =>
      ⟨fun ⟨h1, h2⟩ => ZFSet.ext fun z =>
        ⟨fun hz => let ⟨hzq, γ, hγα, η, _, hzeq⟩ := h1 z hz
          mem_restrict.mpr ⟨hzq, γ, hγα, η, hzeq⟩,
         fun hz => let ⟨hzq, γ, hγα, η, hzeq⟩ := mem_restrict.mp hz
          h2 _ hzq ⟨γ, hγα, η,
            (ZFSet.pair_mem_prod.mp (((mem_fsDomain hα1M).mp hqP).2.1 (hzeq ▸ hzq))).2, hzeq⟩⟩,
       fun h => h ▸ ⟨fun z hz => let ⟨hzq, γ, hγα, η, hzeq⟩ := mem_restrict.mp hz
          ⟨hzq, γ, hγα, η,
            (ZFSet.pair_mem_prod.mp (((mem_fsDomain hα1M).mp hqP).2.1 (hzeq ▸ hzq))).2, hzeq⟩,
        fun z hzq ⟨γ, hγα, η, _, hzeq⟩ => mem_restrict.mpr ⟨hzq, γ, hγα, η, hzeq⟩⟩⟩
    constructor
    · intro h
      have hrP₂ := (hDomIff _).mp (restrict_mem_fsDomain hα1M hαM hαSubα1 hqP)
      refine ⟨restrict q α, hrP₂.1, hrP₂.2, (hRestrSpec _).mpr rfl, ?_⟩
      rcases h with ⟨hαq, hInA⟩ | h2
      · have hαζ := pair_apply_mem ((mem_fsDomain hα1M).mp hqP).2.2.1 hαq
        exact Or.inl ⟨apply q α,
          (ZFSet.pair_mem_prod.mp (((mem_fsDomain hα1M).mp hqP).2.1 hαζ)).2, hαζ, hInA⟩
      · exact Or.inr h2
    · rintro ⟨q', _, _, hR, ⟨ζ, _, hαζ, hInA⟩ | h2⟩
      · rw [(hRestrSpec q').mp hR] at hInA
        have hApp := apply_eq_of_mem ((mem_fsDomain hα1M).mp hqP).2.2.1 hαζ
        exact Or.inl ⟨mem_dom.mpr ⟨ζ, hαζ⟩, hApp.symm ▸ hInA⟩
      · rw [(hRestrSpec q').mp hR] at h2; exact Or.inr h2
  change ZFSet.sep (fun q =>
        (α ∈ dom q ∧ FSInA Pα.P Pα.le g (restrict q α) (apply q α)) ∨
        (∃ ξ ∈ aleph1In M.carrier, ∀ r ∈ Pα.P, Pα.Le r (restrict q α) → ∀ η ∈ aleph1In M.carrier,
          ¬ (FSNameMem Pα.P Pα.le (apply book α) r η ξ ∧ FSInA Pα.P Pα.le g r η))) Pα1.P
      ∈ M.carrier
  rw [hEqUD]
  exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
    simp only [envCons_zero, envCons_succ, envOfList,
      List.getD_cons_zero, List.getD_cons_succ, ForcingPoset.Le]
    refine exists_congr fun q' => and_congr_right fun _ => and_congr_right fun _ =>
      and_congr_right fun _ => or_congr
        (exists_congr fun ζ => and_congr_right fun hζ => and_congr_right fun _ =>
          (hInAIff q' ζ hζ).symm)
        (exists_congr fun ξ => and_congr_right fun hξ => forall_congr' fun r => by
          rw [hDomIff, and_imp]
          exact imp_congr_right fun _ => imp_congr_right fun _ => imp_congr_right fun _ =>
            forall_congr' fun η => imp_congr_right fun hη =>
            not_congr (and_congr (hMemIff r η ξ hη hξ).symm (hInAIff r η hη).symm))) Pα1.P_mem

/-- At any good stage `α ∈ ω₂^M`, the stage-`α` generic filter
`H_α := { apply p α | p ∈ G ∧ α ∈ dom p } ∈ M[G]` is a filter on `lmaStagePoset G_α` meeting every
dense subset `D ∈ M[G_α]`. -/
private theorem lmaIter_stage_generic_filter (M : CTM.{u}) {book α : ZFSet.{u}}
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (lmaLambda M.carrier) (lmaNicePreorders M.carrier) book)
    (hα2 : α ∈ lmaLambda M.carrier)
    (hGood : LMAStageGood M.carrier α (lmaIterLe M.carrier book α) (apply book α))
    {G : Set ZFSet.{u}}
    (hG : IsGeneric (lmaIterPoset M.carrier book hBookM hBookFunc (lmaLambda M.carrier)
      (ZFSet.mem_insert _ _)) G) :
    let hω2Ins : lmaLambda M.carrier ∈ insert (lmaLambda M.carrier) (lmaLambda M.carrier) :=
      ZFSet.mem_insert _ _
    let P₂ := lmaIterPoset M.carrier book hBookM hBookFunc (lmaLambda M.carrier) hω2Ins
    let Pα := lmaIterPoset M.carrier book hBookM hBookFunc α (ZFSet.mem_insert_of_mem _ hα2)
    let Gα : Set ZFSet.{u} := { p | p ∈ G ∧ p ∈ fsDomain M.carrier α }
    let Rα := fsEvalRel M.carrier (apply book α) (genericSet Pα Gα)
    ∃ H ∈ (M.extend P₂ hG).carrier, H ⊆ aleph1In M.carrier ∧ (∅ : ZFSet.{u}) ∈ H ∧
      (∀ ξ, ξ ∈ H ↔ ξ ∈ aleph1In M.carrier ∧ ∃ p ∈ G, ZFSet.pair α ξ ∈ p) ∧
      (∀ ξ ∈ H, ∀ η ∈ aleph1In M.carrier, ZFSet.pair ξ η ∈ Rα → η ∈ H) ∧
      (∀ ξ ∈ H, ∀ η ∈ H, ∃ ζ ∈ H, ZFSet.pair ζ ξ ∈ Rα ∧ ZFSet.pair ζ η ∈ Rα) ∧
      (∀ D ∈ (M.extend Pα (lmaIter_generic_restrict hBookM hBookFunc hω2Ins
          (ZFSet.mem_insert_of_mem _ hα2)
          (fun _ hγ => isOrdinal_lmaLambda.isTransitive _ hα2 hγ) hG)).carrier,
        (∀ ξ ∈ aleph1In M.carrier, ∃ η ∈ D, η ∈ aleph1In M.carrier ∧ ZFSet.pair η ξ ∈ Rα) →
        ∃ ξ ∈ H, ξ ∈ D) := by
  let hω2Ins : lmaLambda M.carrier ∈ insert (lmaLambda M.carrier) (lmaLambda M.carrier) :=
    ZFSet.mem_insert _ _
  let hαIns : α ∈ insert (lmaLambda M.carrier) (lmaLambda M.carrier) :=
    ZFSet.mem_insert_of_mem _ hα2
  let P₂ := lmaIterPoset M.carrier book hBookM hBookFunc (lmaLambda M.carrier) hω2Ins
  let Pα := lmaIterPoset M.carrier book hBookM hBookFunc α hαIns
  have hω1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hω2M : lmaLambda M.carrier ∈ M.carrier := lmaLambda_mem
  have h01 : (∅ : ZFSet.{u}) ∈ aleph1In M.carrier := omega_subset_alephNatIn 1 (zfNat_mem_omega 0)
  have hαM : α ∈ M.carrier := TransitiveModel.trans hω2M hα2
  have hαSub : α ⊆ lmaLambda M.carrier := fun γ hγ => isOrdinal_lmaLambda.isTransitive _ hα2 hγ
  have hαIns2 : insert α α ∈ lmaLambda M.carrier := by
    have hLim := isSuccLimit_rank_of_isCardinalIn hω2M isCardinalIn_lmaLambda
      (omega_subset_lmaLambda)
    have hLt : α.rank < (lmaLambda M.carrier).rank := by
      rw [← Ordinal.toZFSet_mem_toZFSet_iff, (isOrdinal_lmaLambda.mem hα2).toZFSet_rank_eq,
        isOrdinal_lmaLambda.toZFSet_rank_eq]; exact hα2
    rw [← isOrdinal_lmaLambda.toZFSet_rank_eq, ← (isOrdinal_lmaLambda.mem hα2).toZFSet_rank_eq,
      ← toZFSet_succ]
    exact Ordinal.toZFSet_mem_toZFSet_iff.mpr (hLim.succ_lt hLt)
  let hα1Ins : insert α α ∈ insert (lmaLambda M.carrier) (lmaLambda M.carrier) :=
    ZFSet.mem_insert_of_mem _ hαIns2
  have hα1M : insert α α ∈ M.carrier := TransitiveModel.insert_mem hαM hαM
  have hα1Sub : insert α α ⊆ lmaLambda M.carrier :=
    fun γ hγ => isOrdinal_lmaLambda.isTransitive _ hαIns2 hγ
  let Pα1 := lmaIterPoset M.carrier book hBookM hBookFunc (insert α α) hα1Ins
  let Gα : Set ZFSet.{u} := { p | p ∈ G ∧ p ∈ fsDomain M.carrier α }
  let Gα1 : Set ZFSet.{u} := { p | p ∈ G ∧ p ∈ fsDomain M.carrier (insert α α) }
  have hGα : IsGeneric Pα Gα := lmaIter_generic_restrict hBookM hBookFunc hω2Ins hαIns hαSub hG
  have hGα1 : IsGeneric Pα1 Gα1 := lmaIter_generic_restrict hBookM hBookFunc hω2Ins hα1Ins hα1Sub hG
  have hCCCα : HasCCC M.carrier Pα := lmaIter_hasCCC M hBookM hBookFunc α hαIns
  let H := ZFSet.sep (fun ξ => ∃ p ∈ genericSet P₂ G, ZFSet.pair α ξ ∈ p) (aleph1In M.carrier)
  obtain ⟨hHM, hHSub, h0H, hUp, hDir, hRestrGα⟩ :=
    lmaIter_stage_filter_basic M hBookM hBookFunc hα2 hGood hG
  have hMemH : ∀ ξ, ξ ∈ H ↔ ξ ∈ aleph1In M.carrier ∧ ∃ p ∈ G, ZFSet.pair α ξ ∈ p := fun ξ => by
    simp only [H, ZFSet.mem_sep]
    exact and_congr_right fun _ => exists_congr fun p =>
      and_congr_left fun _ => mem_genericSet hG.toIsFilter.subset
  refine ⟨H, hHM, hHSub, h0H, hMemH, hUp, hDir, fun D hDM hDDense => ?_⟩
  obtain ⟨τ, hτM, hτName, hDeq⟩ := hDM
  obtain ⟨g, hgFuns, _, hgIff⟩ := ccc_nice_antichain_map M Pα hω1M hτM hτName
  obtain ⟨hgM, hgFunc⟩ := (TransitiveModel.mem_funsIn hω1M
    (antichainsIn_mem (M := M.carrier) (poset := Pα))).mp hgFuns
  have hgCnt : g ∈ lmaCntFuns M.carrier := by
    refine (TransitiveModel.mem_funsIn hω1M (cntSubsetsIn_mem P₂.P_mem)).mpr ⟨hgM, fun pr hpr => ?_,
      hgFunc.2⟩
    obtain ⟨ξ, hξ, S, hSAnt, rfl⟩ := ZFSet.mem_prod.mp (hgFunc.1 hpr)
    obtain ⟨hSM, hSA⟩ := (mem_antichainsIn (M := M.carrier) (poset := Pα)).mp hSAnt
    exact ZFSet.pair_mem_prod.mpr ⟨hξ, (mem_cntSubsetsIn P₂.P_mem).mpr
      ⟨hSM, fun t ht => fsDomain_mono hαM hω2M hαSub (hSA.1 ht), hCCCα S hSM hSA⟩⟩
  have hDeval : ∀ ξ ∈ aleph1In M.carrier,
      ξ ∈ D ↔ ξ ∈ fsEvalSet M.carrier g (genericSet Pα Gα) := by
    intro ξ hξ; rw [mem_fsEvalSet, ← hDeq]
    exact ⟨fun h => let ⟨t, htg, htG⟩ := (hgIff ξ hξ Gα hGα).mp h
        ⟨hξ, t, htg, (mem_genericSet hGα.toIsFilter.subset).mpr htG⟩,
      fun ⟨_, t, htg, htG⟩ => (hgIff ξ hξ Gα hGα).mpr
        ⟨t, htg, (mem_genericSet hGα.toIsFilter.subset).mp htG⟩⟩
  let UD := ZFSet.sep (fun q =>
      (α ∈ dom q ∧ FSInA Pα.P Pα.le g (restrict q α) (apply q α)) ∨
      (∃ ξ ∈ aleph1In M.carrier, ∀ r ∈ Pα.P, Pα.Le r (restrict q α) → ∀ η ∈ aleph1In M.carrier,
        ¬ (FSNameMem Pα.P Pα.le (apply book α) r η ξ ∧ FSInA Pα.P Pα.le g r η))) Pα1.P
  have hUDM : UD ∈ M.carrier := lmaIter_stage_ud_mem M hBookM hBookFunc hα2 hαIns2 hgCnt
  have hUDDense : Pα1.IsDense UD := by
    classical
    intro w hw
    let ξ := if α ∈ dom w then apply w α else ∅
    have hξ1 : ξ ∈ aleph1In M.carrier := by
      dsimp only [ξ]; split_ifs with h
      · exact (ZFSet.pair_mem_prod.mp (((mem_fsDomain hα1M).mp hw).2.1
          (pair_apply_mem ((mem_fsDomain hα1M).mp hw).2.2.1 h))).2
      · exact h01
    by_cases hHit : ∃ r ∈ Pα.P, Pα.Le r (restrict w α) ∧ ∃ η ∈ aleph1In M.carrier,
        FSNameMem Pα.P Pα.le (apply book α) r η ξ ∧ FSInA Pα.P Pα.le g r η
    · obtain ⟨r, hrPα, hrw, η, hη1, hMem, hInA⟩ := hHit
      let q := insert (ZFSet.pair α η) r
      obtain ⟨hrM, hrSub, hrFn, hrFin⟩ := (mem_fsDomain hαM).mp hrPα
      have hqP : q ∈ Pα1.P := by
        refine (mem_fsDomain hα1M).mpr ⟨TransitiveModel.insert_mem
          (TransitiveModel.pair_mem hαM (TransitiveModel.trans hω1M hη1)) hrM,
          fun z hz => (ZFSet.mem_insert_iff.mp hz).elim
            (fun h => h ▸ ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert _ _, hη1⟩)
            (fun h => let ⟨γ, hγ, ζ, hζ, hE⟩ := ZFSet.mem_prod.mp (hrSub h)
              hE ▸ ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert_of_mem _ hγ, hζ⟩),
          ⟨fun z hz => (ZFSet.mem_insert_iff.mp hz).elim (fun h => ⟨α, η, h⟩) (hrFn.1 z),
           fun γ ζ₁ ζ₂ h1 h2 => by
            rcases ZFSet.mem_insert_iff.mp h1 with h1' | h1r <;>
              rcases ZFSet.mem_insert_iff.mp h2 with h2' | h2r
            · exact (ZFSet.pair_inj.mp (h1'.trans h2'.symm)).2
            · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp h1'
              exact (ZFSet.mem_irrefl γ (ZFSet.pair_mem_prod.mp (hrSub h2r)).1).elim
            · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp h2'
              exact (ZFSet.mem_irrefl γ (ZFSet.pair_mem_prod.mp (hrSub h1r)).1).elim
            · exact hrFn.2 γ ζ₁ ζ₂ h1r h2r⟩, ?_⟩
        have hdom : dom q = insert α (dom r) := by
          ext γ; simp only [mem_dom, ZFSet.mem_insert_iff]
          exact ⟨fun ⟨ζ, h⟩ => (ZFSet.mem_insert_iff.mp h).elim
              (fun hE => Or.inl (ZFSet.pair_inj.mp hE).1) (fun h' => Or.inr ⟨ζ, h'⟩),
            fun h => h.elim (fun hE => hE ▸ ⟨η, ZFSet.mem_insert _ _⟩)
              (fun ⟨ζ, h'⟩ => ⟨ζ, ZFSet.mem_insert_of_mem _ h'⟩)⟩
        rw [hdom]; exact isFiniteIn_insert hαM (dom_mem hrM) hrFin
      have hRestrQ : restrict q α = r := by
        ext z; constructor
        · intro hz; obtain ⟨hzq, γ, hγα, ζ, rfl⟩ := mem_restrict.mp hz
          rcases ZFSet.mem_insert_iff.mp hzq with hEq | hzr
          · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp hEq; exact (ZFSet.mem_irrefl γ hγα).elim
          · exact hzr
        · intro hzr; obtain ⟨γ, hγα, ζ, _, rfl⟩ := ZFSet.mem_prod.mp (hrSub hzr)
          exact mem_restrict.mpr ⟨ZFSet.mem_insert_of_mem _ hzr, γ, hγα, ζ, rfl⟩
      have hAppQ : apply q α = η :=
        apply_eq_of_mem ((mem_fsDomain hα1M).mp hqP).2.2.1 (ZFSet.mem_insert _ _)
      have hqw : Pα1.Le q w := by
        rw [ForcingPoset.Le]; change ZFSet.pair q w ∈ lmaIterLe M.carrier book (insert α α)
        rw [mem_lmaIterLe_iff hα1Sub hα1M]
        have hrw' := (mem_lmaIterLe_iff hαSub hαM).mp hrw
        have hwFn := ((mem_fsDomain hα1M).mp hw).2.2.1
        have hqFn := ((mem_fsDomain hα1M).mp hqP).2.2.1
        refine ⟨hqP, hw, fun γ hγ => ?_, fun γ hγ hG' => ?_⟩
        · have hγ1 := ((mem_fsDomain_iff_dom_subset hα1M hω2M hα1Sub).mp hw).2 hγ
          rcases ZFSet.mem_insert_iff.mp hγ1 with rfl | hγα
          · exact mem_dom.mpr ⟨η, ZFSet.mem_insert _ _⟩
          · obtain ⟨ζ, hγζ⟩ := mem_dom.mp
              (hrw'.2.2.1 (dom_restrict ▸ ZFSet.mem_inter.mpr ⟨hγ, hγα⟩))
            exact mem_dom.mpr ⟨ζ, ZFSet.mem_insert_of_mem _ hγζ⟩
        · have hγ1 := ((mem_fsDomain_iff_dom_subset hα1M hω2M hα1Sub).mp hw).2 hγ
          rcases ZFSet.mem_insert_iff.mp hγ1 with rfl | hγα
          · rw [hRestrQ, hAppQ]
            have hξEq : ξ = apply w γ := by dsimp only [ξ]; split_ifs; rfl
            exact hξEq ▸ hMem
          · have hγSubα : γ ⊆ α := fun δ hδ => (isOrdinal_lmaLambda.mem hα2).isTransitive _ hγα hδ
            have hγrw : γ ∈ dom (restrict w α) := dom_restrict ▸ ZFSet.mem_inter.mpr ⟨hγ, hγα⟩
            have hγr : γ ∈ dom r := hrw'.2.2.1 hγrw
            have hγq : γ ∈ dom q := let ⟨ζ, h⟩ := mem_dom.mp hγr
              mem_dom.mpr ⟨ζ, ZFSet.mem_insert_of_mem _ h⟩
            rw [← restrict_restrict_of_subset hγSubα, hRestrQ,
              ← apply_restrict hqFn hγq hγα, hRestrQ, ← apply_restrict hwFn hγ hγα]
            exact hrw'.2.2.2 γ hγrw hG'
      exact ⟨q, ZFSet.mem_sep.mpr ⟨hqP, Or.inl ⟨mem_dom.mpr ⟨η, ZFSet.mem_insert _ _⟩,
        by rw [hRestrQ, hAppQ]; exact hInA⟩⟩, hqw⟩
    · exact ⟨w, ZFSet.mem_sep.mpr ⟨hw, Or.inr ⟨ξ, hξ1, fun r hr hrw η hη ⟨h1, h2⟩ =>
        hHit ⟨r, hr, hrw, η, hη, h1, h2⟩⟩⟩, Pα1.le_refl w hw⟩
  obtain ⟨q, hqGα1, hqUD⟩ := hGα1.meets_dense UD hUDM hUDDense
  rcases (ZFSet.mem_sep.mp hqUD).2 with ⟨hαq, hInA⟩ | ⟨ξ, hξ1, hFail⟩
  · have hαζ := pair_apply_mem ((mem_fsDomain hα1M).mp hqGα1.2).2.2.1 hαq
    have hζ1 : apply q α ∈ aleph1In M.carrier :=
      (ZFSet.pair_mem_prod.mp (((mem_fsDomain hα1M).mp hqGα1.2).2.1 hαζ)).2
    have hqrGα : restrict q α ∈ Gα := hRestrGα q hqGα1.1
    exact ⟨apply q α, (hMemH _).mpr ⟨hζ1, q, hqGα1.1, hαζ⟩,
      (hDeval (apply q α) hζ1).mpr
        ((lmaInA_iff_forall_generic M hBookM hBookFunc hαIns hgCnt hqrGα.2 hζ1).mp
          hInA Gα hGα hqrGα)⟩
  · obtain ⟨η, hηD, hη1, hηξ⟩ := hDDense ξ hξ1
    obtain ⟨_, _, t₁, ht₁F, ht₁G⟩ := mem_fsEvalRel.mp hηξ
    obtain ⟨_, t₂, ht₂g, ht₂G⟩ := mem_fsEvalSet.mp ((hDeval η hη1).mp hηD)
    have ht₁Gα := (mem_genericSet hGα.toIsFilter.subset).mp ht₁G
    have ht₂Gα := (mem_genericSet hGα.toIsFilter.subset).mp ht₂G
    have hqrGα : restrict q α ∈ Gα := hRestrGα q hqGα1.1
    obtain ⟨u, huGα, huq, hut₁⟩ := hGα.toIsFilter.directed hqrGα ht₁Gα
    obtain ⟨r, hrGα, hru, hrt₂⟩ := hGα.toIsFilter.directed huGα ht₂Gα
    have hrPα := hGα.toIsFilter.subset hrGα
    exact (hFail r hrPα (Pα.le_trans hru huq) η hη1
      ⟨fun w hw hwr => ⟨w, hw, Pα.le_refl w hw, t₁, ht₁F, hGα.toIsFilter.subset ht₁Gα,
         Pα.le_trans hwr (Pα.le_trans hru hut₁)⟩,
       fun w hw hwr => ⟨w, hw, Pα.le_refl w hw, t₂, ht₂g, hGα.toIsFilter.subset ht₂Gα,
         Pα.le_trans hwr hrt₂⟩⟩).elim

/-- **Large-continuum `MA(ℵ₁)`**: forcing with the length-`ℵ_{ω+1}` finite-support ccc iteration
`lmaIterPoset` yields a CTM satisfying `MartinAxiomAleph1In`. -/
theorem lmaIter_satisfies_MA_aleph1 (M : CTM.{u})
    {book : ZFSet.{u}} (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (lmaLambda M.carrier) (lmaNicePreorders M.carrier) book)
    (hBookHit : ∀ F ∈ lmaNicePreorders M.carrier, ∀ α₀ ∈ lmaLambda M.carrier,
      ∃ α ∈ lmaLambda M.carrier, α₀ ∈ α ∧ apply book α = F)
    {G : Set ZFSet.{u}}
    (hG : IsGeneric (lmaIterPoset M.carrier book hBookM hBookFunc (lmaLambda M.carrier)
      (ZFSet.mem_insert _ _)) G) :
    MartinAxiomAleph1In (M.extend
      (lmaIterPoset M.carrier book hBookM hBookFunc (lmaLambda M.carrier)
      (ZFSet.mem_insert _ _)) hG).carrier := by
  let hω2Ins : lmaLambda M.carrier ∈ insert (lmaLambda M.carrier) (lmaLambda M.carrier) :=
    ZFSet.mem_insert _ _
  let P₂ := lmaIterPoset M.carrier book hBookM hBookFunc (lmaLambda M.carrier) hω2Ins
  have hCCC₂ : HasCCC M.carrier P₂ := lmaIter_hasCCC M hBookM hBookFunc (lmaLambda M.carrier) hω2Ins
  let MG := (M.extend P₂ hG).carrier
  have hω1Eq : aleph1In MG = aleph1In M.carrier := by
    have h1 := ccc_alephNatIn_eq M P₂ hCCC₂ hG 1; simpa only [alephNatIn, aleph1In] using h1
  have hω1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hω2M : lmaLambda M.carrier ∈ M.carrier := lmaLambda_mem
  have hP2M : P₂.P ∈ M.carrier := P₂.P_mem
  intro poset hQCCC hQInj 𝒟 h𝒟M h𝒟Inj h𝒟Dense
  -- Handle `𝒟 = ∅` trivially with `H = {poset.one}`.
  by_cases h𝒟Empty : 𝒟 = ∅
  · let H0 := ZFSet.sep (fun q => poset.Le poset.one q) poset.P
    have hH0M : H0 ∈ MG := by
      have hD1 := (PureDelta0.pair_mem 1 0 2).toDefinable1 (M := MG) [poset.one, poset.le] (by
        simp only [List.mem_cons, List.not_mem_nil, or_false]
        rintro _ (rfl | rfl); exacts [poset.one_mem, poset.le_mem])
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList,
          List.getD_cons_zero, List.getD_cons_succ, ForcingPoset.Le]) poset.P_mem
    exact ⟨H0, hH0M, ZFSet.sep_subset,
      ZFSet.mem_sep.mpr ⟨poset.one_mem_P, poset.le_refl _ poset.one_mem_P⟩,
      fun p hp q hq hle => ZFSet.mem_sep.mpr ⟨hq, poset.le_trans (ZFSet.mem_sep.mp hp).2 hle⟩,
      fun p hp q hq => ⟨poset.one,
        ZFSet.mem_sep.mpr ⟨poset.one_mem_P, poset.le_refl _ poset.one_mem_P⟩,
        (ZFSet.mem_sep.mp hp).2, (ZFSet.mem_sep.mp hq).2⟩,
      fun D hD => (ZFSet.notMem_empty D (h𝒟Empty ▸ hD)).elim⟩
  obtain ⟨D₀, hD₀⟩ : ∃ D₀, D₀ ∈ 𝒟 := by
    by_contra hNo; push Not at hNo
    exact h𝒟Empty (ZFSet.ext fun x =>
      ⟨fun hx => (hNo x hx).elim, fun h => (ZFSet.notMem_empty _ h).elim⟩)
  -- Step 1: transfer `(poset, 𝒟)` to `(ω₁^M, le, ∅)` and `E ⊆ ω₁^M × ω₁^M`.
  obtain ⟨le, π, E, hleMG, hleSub, hRefl, hTop, hTrans, hLeCCC, hπMG, hπFunc, hπ0, hleIff,
    hEMG, hESub, hEDense, hECov⟩ := lmaIter_transfer_poset poset hQCCC hQInj h𝒟M hD₀ h𝒟Inj h𝒟Dense
  rw [hω1Eq] at hleSub hRefl hTop hLeCCC hπFunc hleIff hESub hEDense hECov
  -- Step 2: represent `le` and `E` by `F_le, F_E ∈ lmaNicePreorders M`.
  have hNiceOf : ∀ X ∈ MG, X ⊆ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier) →
      ∃ F ∈ lmaNicePreorders M.carrier, fsEvalRel M.carrier F (genericSet P₂ G) = X := by
    intro X hXMG hXSub
    obtain ⟨τ, hτM, hτName, hXeq⟩ := hXMG
    obtain ⟨F, hFFuns, _, hFIff⟩ := ccc_nice_antichain_map M P₂
      (TransitiveModel.prod_mem hω1M hω1M) hτM hτName
    obtain ⟨hFM, hFFunc⟩ := (TransitiveModel.mem_funsIn (TransitiveModel.prod_mem hω1M hω1M)
      (antichainsIn_mem (M := M.carrier) (poset := P₂))).mp hFFuns
    have hFN : F ∈ lmaNicePreorders M.carrier := by
      refine (TransitiveModel.mem_funsIn (TransitiveModel.prod_mem hω1M hω1M)
        (cntSubsetsIn_mem hP2M)).mpr ⟨hFM, fun pr hpr => ?_, hFFunc.2⟩
      obtain ⟨z, hz, S, hSAnt, rfl⟩ := ZFSet.mem_prod.mp (hFFunc.1 hpr)
      obtain ⟨hSM, hSA⟩ := (mem_antichainsIn (M := M.carrier) (poset := P₂)).mp hSAnt
      exact ZFSet.pair_mem_prod.mpr ⟨hz, (mem_cntSubsetsIn hP2M).mpr ⟨hSM, hSA.1, hCCC₂ S hSM hSA⟩⟩
    refine ⟨F, hFN, ZFSet.ext fun z => ?_⟩
    simp only [fsEvalRel, ZFSet.mem_sep]
    exact ⟨fun ⟨hz, t, htF, htG⟩ => hXeq ▸ (hFIff z hz G hG).mpr
        ⟨t, htF, (mem_genericSet hG.toIsFilter.subset).mp htG⟩,
      fun hzX => let ⟨t, htF, htG⟩ := (hFIff z (hXSub hzX) G hG).mp (hXeq.symm ▸ hzX)
        ⟨hXSub hzX, t, htF, (mem_genericSet hG.toIsFilter.subset).mpr htG⟩⟩
  obtain ⟨F_le, hFleN, hFleEq⟩ := hNiceOf le hleMG hleSub
  obtain ⟨F_E, hFEN, hFEEq⟩ := hNiceOf E hEMG hESub
  -- Step 3: bound supports of `F_le` and `F_E`, and find `p₁ ∈ G` forcing `F_le` is a ccc preorder.
  obtain ⟨α_le, hαle2, hSuppLe⟩ := lmaNicePreorder_support_bound hFleN
  obtain ⟨α_E, hαE2, hSuppE⟩ := lmaNicePreorder_support_bound hFEN
  obtain ⟨p₁, hp₁G, hp₁Forces⟩ := lmaIter_condition_ccc_preorder M hBookM hBookFunc hFleN hG
    (hFleEq.symm ▸ hRefl) (hFleEq.symm ▸ hTop) (hFleEq.symm ▸ hTrans)
    (fun A hAM hASub hAAnti => hLeCCC A hAM hASub (hFleEq.symm ▸ hAAnti))
  have hp₁P₂ := hG.toIsFilter.subset hp₁G
  obtain ⟨α_p, hαp2, hdomP₁⟩ := lma_exists_bound_of_hasInjectionIn_aleph1
    (dom_mem (TransitiveModel.trans hP2M hp₁P₂))
    ((mem_fsDomain_iff_dom_subset hω2M hω2M (fun _ h => h)).mp hp₁P₂).2
    (hasInjectionIn_trans (dom_mem (TransitiveModel.trans hP2M hp₁P₂))
      TransitiveModel.omega_mem hω1M
      (isCountableIn_of_isFiniteIn (dom_mem (TransitiveModel.trans hP2M hp₁P₂))
        ((mem_fsDomain hω2M).mp hp₁P₂).2.2.2)
      (hasInjectionIn_of_subset TransitiveModel.omega_mem omega_subset_aleph1In))
  -- Take `α₃ := max {α_le, α_E, α_p} ∈ ω₂^M`.
  have hOrdMax : ∀ a ∈ lmaLambda M.carrier, ∀ b ∈ lmaLambda M.carrier,
      ∃ c ∈ lmaLambda M.carrier, a ⊆ c ∧ b ⊆ c := fun a ha b hb => by
    rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_lmaLambda.mem ha)
      (isOrdinal_lmaLambda.mem hb) with hlt | rfl | hgt
    · exact ⟨b, hb, fun γ hγ => (isOrdinal_lmaLambda.mem hb).isTransitive _ hlt hγ, fun _ h => h⟩
    · exact ⟨a, ha, fun _ h => h, fun _ h => h⟩
    · exact ⟨a, ha, fun _ h => h, fun γ hγ => (isOrdinal_lmaLambda.mem ha).isTransitive _ hgt hγ⟩
  obtain ⟨α₂, hα₂2, hLeSub₂, hESub₂⟩ := hOrdMax α_le hαle2 α_E hαE2
  obtain ⟨α₃, hα₃2, h23, hpSub₃⟩ := hOrdMax α₂ hα₂2 α_p hαp2
  have hα₃M : α₃ ∈ M.carrier := TransitiveModel.trans hω2M hα₃2
  have hα₃Sub : α₃ ⊆ lmaLambda M.carrier := fun γ hγ => isOrdinal_lmaLambda.isTransitive _ hα₃2 hγ
  have hp₁P₃ : p₁ ∈ fsDomain M.carrier α₃ :=
    (mem_fsDomain_iff_dom_subset hα₃M hω2M hα₃Sub).mpr ⟨hp₁P₂, fun γ hγ => hpSub₃ (hdomP₁ hγ)⟩
  -- Step 4: build conditioned `F'` and pick bookkeeping stage `α > α₃` with `book(α) = F'`.
  obtain ⟨F', hF'N, hF'Good⟩ := lmaIter_conditioned_stageGood M hBookM hBookFunc hFleN hα₂2 hα₃2 h23
    (fun z hz t ht => fsDomain_mono (TransitiveModel.trans hω2M hαle2)
      (TransitiveModel.trans hω2M hα₂2) hLeSub₂ (hSuppLe z hz t ht)) hp₁P₃ hp₁Forces
  obtain ⟨α, hα2, hα₃ltα, hBookα⟩ := hBookHit F' hF'N α₃ hα₃2
  have h3α : α₃ ⊆ α := fun γ hγ => (isOrdinal_lmaLambda.mem hα2).isTransitive _ hα₃ltα hγ
  have hαM : α ∈ M.carrier := TransitiveModel.trans hω2M hα2
  have hαSub : α ⊆ lmaLambda M.carrier := fun γ hγ => isOrdinal_lmaLambda.isTransitive _ hα2 hγ
  obtain ⟨hStageGood, hStageEq⟩ := hF'Good α hα2 h3α
  -- Step 5: extract stage-`α` generic filter `H' ∈ MG` and push forward along `π`!
  let hαIns : α ∈ insert (lmaLambda M.carrier) (lmaLambda M.carrier) :=
    ZFSet.mem_insert_of_mem _ hα2
  let Pα := lmaIterPoset M.carrier book hBookM hBookFunc α hαIns
  let Gα : Set ZFSet.{u} := { p | p ∈ G ∧ p ∈ fsDomain M.carrier α }
  have hGα : IsGeneric Pα Gα := lmaIter_generic_restrict hBookM hBookFunc hω2Ins hαIns hαSub hG
  have hp₁Gα : p₁ ∈ Gα := ⟨hp₁G, fsDomain_mono hα₃M hαM h3α hp₁P₃⟩
  have hRαEq : fsEvalRel M.carrier (apply book α) (genericSet Pα Gα) = le := by
    rw [hBookα, hStageEq Gα hGα hp₁Gα, ← hFleEq]
    ext z; simp only [fsEvalRel, ZFSet.mem_sep]
    refine and_congr_right fun hz => exists_congr fun t => and_congr_right fun ht => ?_
    rw [mem_genericSet hGα.toIsFilter.subset, mem_genericSet hG.toIsFilter.subset]
    have htPα : t ∈ fsDomain M.carrier α :=
      fsDomain_mono (TransitiveModel.trans hω2M hαle2) hαM
        (fun γ hγ => h3α (h23 (hLeSub₂ hγ))) (hSuppLe z hz t ht)
    exact ⟨fun h => h.1, fun h => ⟨h, htPα⟩⟩
  have hEEqGα : fsEvalRel M.carrier F_E (genericSet Pα Gα) = E := by
    rw [← hFEEq]
    ext z; simp only [fsEvalRel, ZFSet.mem_sep]
    refine and_congr_right fun hz => exists_congr fun t => and_congr_right fun ht => ?_
    rw [mem_genericSet hGα.toIsFilter.subset, mem_genericSet hG.toIsFilter.subset]
    have htPα : t ∈ fsDomain M.carrier α :=
      fsDomain_mono (TransitiveModel.trans hω2M hαE2) hαM
        (fun γ hγ => h3α (h23 (hESub₂ hγ))) (hSuppE z hz t ht)
    exact ⟨fun h => h.1, fun h => ⟨h, htPα⟩⟩
  have hEMGa : E ∈ (M.extend Pα hGα).carrier := by
    rw [← hEEqGα]
    exact lmaEvalRel_mem_ext (N := (M.extend Pα hGα).carrier)
      (fun _ hx => subset_genericExtension Pα hGα.toIsFilter.one_mem hx) hFEN
      (genericSet_mem_genericExtension Pα hGα.toIsFilter)
  obtain ⟨H', hH'MG, hH'Sub, h0H', _, hH'Up, hH'Dir, hH'Dense⟩ :=
    lmaIter_stage_generic_filter M hBookM hBookFunc hα2 (hBookα.symm ▸ hStageGood) hG
  rw [hRαEq] at hH'Up hH'Dir hH'Dense
  -- Push `H'` forward along `π` to `H := { q ∈ poset.P | ∃ ξ ∈ H', π ξ ≤ q }`.
  let H := ZFSet.sep
    (fun q => ∃ ξ ∈ H', ∃ p ∈ poset.P, ZFSet.pair ξ p ∈ π ∧ ZFSet.pair p q ∈ poset.le) poset.P
  have hHMG : H ∈ MG := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ ξ ∈ ρ 1, ∃ p ∈ ρ 2, ZFSet.pair ξ p ∈ ρ 3 ∧ ZFSet.pair p (ρ 0) ∈ ρ 4) :=
      PureDelta0.bex 1 (PureDelta0.bex 3
        ((PureDelta0.pair_mem 1 0 5).and (PureDelta0.pair_mem 0 2 6)))
    have hD1 := hRaw.toDefinable1 (M := MG) [H', poset.P, π, poset.le] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl
      · exact hH'MG
      · exact poset.P_mem
      · exact hπMG
      · exact poset.le_mem)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) poset.P_mem
  have hMemH : ∀ q, q ∈ H ↔ q ∈ poset.P ∧ ∃ ξ ∈ H', poset.Le (apply π ξ) q := by
    intro q; simp only [H, ZFSet.mem_sep]
    refine and_congr_right fun _ => ⟨fun ⟨ξ, hξH', p, _, hξp, hpq⟩ =>
      ⟨ξ, hξH', (apply_eq_of_mem (isFunction_of_isFunc hπFunc) hξp).symm ▸ hpq⟩,
      fun ⟨ξ, hξH', hle⟩ => by
        have hξp := pair_apply_mem (isFunction_of_isFunc hπFunc)
          ((dom_eq_of_isFunc hπFunc).symm ▸ hH'Sub hξH')
        exact ⟨ξ, hξH', apply π ξ, (ZFSet.pair_mem_prod.mp (hπFunc.1 hξp)).2, hξp, hle⟩⟩
  refine ⟨H, hHMG, ZFSet.sep_subset,
    (hMemH _).mpr ⟨poset.one_mem_P, ∅, h0H', hπ0.symm ▸ poset.le_refl _ poset.one_mem_P⟩,
    fun p hpH q hqP hpq => let ⟨_, ξ, hξH', hξp⟩ := (hMemH p).mp hpH
      (hMemH q).mpr ⟨hqP, ξ, hξH', poset.le_trans hξp hpq⟩,
    fun p hpH q hqH => by
      obtain ⟨_, ξ, hξH', hξp⟩ := (hMemH p).mp hpH
      obtain ⟨_, η, hηH', hηq⟩ := (hMemH q).mp hqH
      obtain ⟨ζ, hζH', hζξ, hζη⟩ := hH'Dir ξ hξH' η hηH'
      have hζP : apply π ζ ∈ poset.P := (ZFSet.pair_mem_prod.mp (hπFunc.1
        (pair_apply_mem (isFunction_of_isFunc hπFunc)
          ((dom_eq_of_isFunc hπFunc).symm ▸ hH'Sub hζH')))).2
      exact ⟨apply π ζ, (hMemH _).mpr ⟨hζP, ζ, hζH', poset.le_refl _ hζP⟩,
        poset.le_trans ((hleIff ζ (hH'Sub hζH') ξ (hH'Sub hξH')).mp hζξ) hξp,
        poset.le_trans ((hleIff ζ (hH'Sub hζH') η (hH'Sub hηH')).mp hζη) hηq⟩,
    fun D hD𝒟 => ?_⟩
  obtain ⟨γ, hγ1, hγCov⟩ := hECov D hD𝒟
  let Eγ := ZFSet.sep (fun ξ => ZFSet.pair γ ξ ∈ E) (aleph1In M.carrier)
  have hEγM : Eγ ∈ (M.extend Pα hGα).carrier := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ZFSet.pair (ρ 1) (ρ 0) ∈ ρ 2) :=
      PureDelta0.pair_mem 1 0 2
    have hD1 := hRaw.toDefinable1 (M := (M.extend Pα hGα).carrier) [γ, E] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl
      · exact subset_genericExtension Pα hGα.toIsFilter.one_mem (TransitiveModel.trans hω1M hγ1)
      · exact hEMGa)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ])
      (subset_genericExtension Pα hGα.toIsFilter.one_mem hω1M)
  have hEγDense : ∀ ξ ∈ aleph1In M.carrier,
      ∃ η ∈ Eγ, η ∈ aleph1In M.carrier ∧ ZFSet.pair η ξ ∈ le := by
    intro ξ hξ; obtain ⟨η, hη1, hγη, hηξ⟩ := hEDense γ hγ1 ξ hξ
    exact ⟨η, ZFSet.mem_sep.mpr ⟨hη1, hγη⟩, hη1, hηξ⟩
  obtain ⟨ξ, hξH', hξEγ⟩ := hH'Dense Eγ hEγM hEγDense
  have hξP : apply π ξ ∈ poset.P := (ZFSet.pair_mem_prod.mp (hπFunc.1
    (pair_apply_mem (isFunction_of_isFunc hπFunc)
      ((dom_eq_of_isFunc hπFunc).symm ▸ hH'Sub hξH')))).2
  exact ⟨apply π ξ, (hMemH _).mpr ⟨hξP, ξ, hξH', poset.le_refl _ hξP⟩,
    hγCov ξ (hH'Sub hξH') (ZFSet.mem_sep.mp hξEγ).2⟩

/-- Any unbounded subset `S ⊆ lmaLambda M` in `M` has size `lmaLambda M` (`lmaLambda M ↪ S`). -/
private theorem lma_unbounded_inj_lambda {S : ZFSet.{u}}
    (hSM : S ∈ M) (hSSub : S ⊆ lmaLambda M)
    (hUnb : ∀ α₀ ∈ lmaLambda M, ∃ α ∈ S, α₀ ∈ α) :
    HasInjectionIn M (lmaLambda M) S := by
  have hNotInj : ¬ HasInjectionIn M S (alephOmegaIn M) := by
    intro hSInj
    have hUInj : HasInjectionIn M (ZFSet.sUnion S) (alephOmegaIn M) :=
      lma_hasInjectionIn_sUnion_of_alephOmega hSM hSInj fun γ hγ =>
        hasInjectionIn_of_mem_cardSuccIn alephOmegaIn_mem (hSSub hγ)
    have hUnionInj : HasInjectionIn M (S ∪ ZFSet.sUnion S) (alephOmegaIn M) :=
      lma_hasInjectionIn_union_alephOmega hSM (TransitiveModel.sUnion_mem hSM) hSInj hUInj
    have hEx : ∃ β ∈ lmaLambda M, β ∉ S ∪ ZFSet.sUnion S := by
      by_contra hAll; push Not at hAll
      exact lma_not_hasInjectionIn_lmaLambda_alephOmega (M := M)
        (hasInjectionIn_trans lmaLambda_mem
          (TransitiveModel.union_mem hSM (TransitiveModel.sUnion_mem hSM)) alephOmegaIn_mem
          (hasInjectionIn_of_subset lmaLambda_mem hAll) hUnionInj)
    obtain ⟨β, hβL, hβNot⟩ := hEx
    obtain ⟨α, hαS, hβα⟩ := hUnb β hβL
    exact hβNot (ZFSet.mem_union.mpr (Or.inr (ZFSet.mem_sUnion.mpr ⟨α, hαS, hβα⟩)))
  exact hasInjectionIn_cardSuccIn_of_not_hasInjectionIn hSM alephOmegaIn_mem hNotInj

/-- Surjection `dec : ω₁^M ↠ rndBinSeqs` in `M` with `dec ∅ = ∅`. -/
private theorem lma_cohen_decode :
    ∃ dec ∈ M, ZFSet.IsFunc (aleph1In M) rndBinSeqs.{u} dec ∧
      apply dec ∅ = ∅ ∧
      ∀ s ∈ rndBinSeqs.{u}, ∃ ξ ∈ aleph1In M, apply dec ξ = s := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hω1M : aleph1In M ∈ M := aleph1In_mem
  have hBM : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  have h0B : (∅ : ZFSet.{u}) ∈ rndBinSeqs.{u} :=
    mem_finSeqs.mpr ⟨∅, ZFSet.omega_zero,
      ⟨ZFSet.empty_subset _, fun x hx => (ZFSet.notMem_empty x hx).elim⟩⟩
  obtain ⟨surj, hSurjM, hSurjFunc, hSurj⟩ :=
    hasSurjectionIn_of_hasInjectionIn hBM hW h0B isCountableIn_rndBinSeqs
  let dec := ZFSet.sep (fun pr =>
    ∃ ξ ∈ aleph1In M, ∃ s ∈ rndBinSeqs.{u}, pr = ZFSet.pair ξ s ∧
      ((∃ n ∈ ZFSet.omega.{u}, ξ = insert n n ∧ ZFSet.pair n s ∈ surj) ∨
       (¬ (∃ n ∈ ZFSet.omega.{u}, ξ = insert n n) ∧ s = ∅)))
    (ZFSet.prod (aleph1In M) rndBinSeqs.{u})
  have hDecM : dec ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ ξ ∈ ρ 1, ∃ s ∈ ρ 2, ρ 0 = ZFSet.pair ξ s ∧
          ((∃ n ∈ ρ 3, ((∀ z ∈ ξ, z = n ∨ z ∈ n) ∧ n ∈ ξ ∧ ∀ z ∈ n, z ∈ ξ) ∧
              ZFSet.pair n s ∈ ρ 4) ∨
           (¬ (∃ n ∈ ρ 3, (∀ z ∈ ξ, z = n ∨ z ∈ n) ∧ n ∈ ξ ∧ ∀ z ∈ n, z ∈ ξ) ∧ s = ∅))) :=
      let pSucc := (PureDelta0.ball 2 ((PureDelta0.eq 0 1).or (PureDelta0.mem 0 1))).and
        ((PureDelta0.mem 0 2).and (PureDelta0.ball 0 (PureDelta0.mem 0 3)))
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        ((PureDelta0.bex 5 (pSucc.and (PureDelta0.pair_mem 0 1 7))).or
         ((PureDelta0.bex 5 pSucc).not.and (PureDelta0.isEmpty 0)))))
    have hD1 := hRaw.toDefinable1 (M := M) [aleph1In M, rndBinSeqs.{u}, ZFSet.omega.{u}, surj]
      (by simp [hω1M, hBM, hW, hSurjM])
    refine TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => ?_)
      (TransitiveModel.prod_mem hω1M hBM)
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
    refine exists_congr fun ξ => and_congr_right fun _ => exists_congr fun s =>
      and_congr_right fun _ => and_congr_right fun _ => ?_
    have hInsIff : ∀ n, ((∀ z ∈ ξ, z = n ∨ z ∈ n) ∧ n ∈ ξ ∧ ∀ z ∈ n, z ∈ ξ) ↔ ξ = insert n n :=
      fun n => ⟨fun ⟨h1, h2, h3⟩ => ZFSet.ext fun z => by
        rw [ZFSet.mem_insert_iff]
        exact ⟨h1 z, fun h => h.elim (fun he => he ▸ h2) (h3 z)⟩,
        fun h => h ▸ ⟨fun z hz => ZFSet.mem_insert_iff.mp hz, ZFSet.mem_insert _ _,
          fun z hz => ZFSet.mem_insert_of_mem _ hz⟩⟩
    exact or_congr
      (exists_congr fun n => and_congr_right fun _ => and_congr_left fun _ => hInsIff n)
      (and_congr_left fun _ => not_congr
        (exists_congr fun n => and_congr_right fun _ => hInsIff n))
  have hInsInj : ∀ n₁ ∈ ZFSet.omega.{u}, ∀ n₂ ∈ ZFSet.omega.{u},
      insert n₁ n₁ = insert n₂ n₂ → n₁ = n₂ := by
    intro n₁ hn₁ n₂ hn₂ hEq
    obtain ⟨k₁, rfl⟩ := mem_omega_iff.mp hn₁
    obtain ⟨k₂, rfl⟩ := mem_omega_iff.mp hn₂
    have hk : k₁ + 1 = k₂ + 1 := zfNat_injective hEq
    exact congrArg zfNat (Nat.succ.inj hk)
  have hDecFunc : ZFSet.IsFunc (aleph1In M) rndBinSeqs.{u} dec := by
    refine ⟨ZFSet.sep_subset, fun ξ hξ => ?_⟩
    by_cases hSucc : ∃ n ∈ ZFSet.omega.{u}, ξ = insert n n
    · obtain ⟨n, hnW, rfl⟩ := hSucc
      obtain ⟨s, hns, hsU⟩ := hSurjFunc.2 n hnW
      have hsB := (ZFSet.pair_mem_prod.mp (hSurjFunc.1 hns)).2
      refine ⟨s, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, hsB⟩, insert n n, hξ, s, hsB,
        rfl, Or.inl ⟨n, hnW, rfl, hns⟩⟩, fun s' hs' => ?_⟩
      obtain ⟨_, _, _, _, _, hpr, (⟨n', hn'W, hInsEq, hn's'⟩ | ⟨hNo, _⟩)⟩ := ZFSet.mem_sep.mp hs'
      · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpr
        have hnEq := hInsInj n' hn'W n hnW hInsEq.symm
        exact hsU s' (hnEq ▸ hn's')
      · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpr; exact (hNo ⟨n, hnW, rfl⟩).elim
    · refine ⟨∅, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, h0B⟩, ξ, hξ, ∅, h0B, rfl,
        Or.inr ⟨hSucc, rfl⟩⟩, fun s' hs' => ?_⟩
      obtain ⟨_, _, _, _, _, hpr, (⟨n, hnW, hInsEq, _⟩ | ⟨_, rfl⟩)⟩ := ZFSet.mem_sep.mp hs'
      · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpr; exact (hSucc ⟨n, hnW, hInsEq⟩).elim
      · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpr; rfl
  have h01 : (∅ : ZFSet.{u}) ∈ aleph1In M := omega_subset_alephNatIn 1 (zfNat_mem_omega 0)
  have hDec0 : apply dec ∅ = ∅ := by
    apply apply_eq_of_mem (isFunction_of_isFunc hDecFunc)
    refine ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨h01, h0B⟩, ∅, h01, ∅, h0B, rfl,
      Or.inr ⟨fun ⟨n, _, hEq⟩ => ZFSet.notMem_empty n (hEq.symm ▸ ZFSet.mem_insert n n), rfl⟩⟩
  refine ⟨dec, hDecM, hDecFunc, hDec0, fun s hsB => ?_⟩
  obtain ⟨n, hnW, hns⟩ := hSurj s hsB
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hnW
  have hIns1 : insert (zfNat.{u} k) (zfNat.{u} k) ∈ aleph1In M :=
    omega_subset_alephNatIn 1 (zfNat_mem_omega (k + 1))
  refine ⟨insert (zfNat k) (zfNat k), hIns1, apply_eq_of_mem (isFunction_of_isFunc hDecFunc) ?_⟩
  exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hIns1, hsB⟩, _, hIns1, s, hsB, rfl,
    Or.inl ⟨zfNat k, zfNat_mem_omega k, rfl, hns⟩⟩

/-- Ground-model Cohen-real nice preorder `F_cohen ∈ lmaNicePreorders M` built from `dec`:
`ξ ≤ η ↔ apply dec η ⊆ apply dec ξ`, which is `LMAStageGood` at every stage `α ∈ lmaLambda M`. -/
private theorem lma_cohen_nice (M : CTM.{u}) {book dec : ZFSet.{u}}
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (lmaLambda M.carrier) (lmaNicePreorders M.carrier) book)
    (hDecM : dec ∈ M.carrier)
    (hDecFunc : ZFSet.IsFunc (aleph1In M.carrier) rndBinSeqs.{u} dec)
    (hDec0 : apply dec ∅ = ∅) :
    ∃ F ∈ lmaNicePreorders M.carrier,
      (∀ (α : ZFSet.{u}) (hα : α ∈ insert (lmaLambda M.carrier) (lmaLambda M.carrier))
        (K : Set ZFSet.{u}),
        IsGeneric (lmaIterPoset M.carrier book hBookM hBookFunc α hα) K → ∀ (ξ η : ZFSet.{u}),
        ZFSet.pair ξ η ∈ fsEvalRel M.carrier F
            (genericSet (lmaIterPoset M.carrier book hBookM hBookFunc α hα) K) ↔
          ξ ∈ aleph1In M.carrier ∧ η ∈ aleph1In M.carrier ∧ apply dec η ⊆ apply dec ξ) ∧
      (∀ α ∈ lmaLambda M.carrier, LMAStageGood M.carrier α (lmaIterLe M.carrier book α) F) := by
  have : TransitiveModel M.carrier := M.model
  have hω1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hBM : rndBinSeqs.{u} ∈ M.carrier := rndBinSeqs_mem
  have hP11M := TransitiveModel.prod_mem hω1M hω1M
  have hDomM := fsDomain_mem (M := M.carrier) lmaLambda_mem
  have hCntM := cntSubsetsIn_mem hDomM
  let E0 : ZFSet.{u} := ∅
  let E1 : ZFSet.{u} := {∅}
  have hE0Cnt : E0 ∈ cntSubsetsIn M.carrier (fsDomain M.carrier (lmaLambda M.carrier)) :=
    (mem_cntSubsetsIn hDomM).mpr ⟨TransitiveModel.empty_mem _, ZFSet.empty_subset _,
      isCountableIn_empty⟩
  have hE1Cnt : E1 ∈ cntSubsetsIn M.carrier (fsDomain M.carrier (lmaLambda M.carrier)) := by
    refine (mem_cntSubsetsIn hDomM).mpr
      ⟨TransitiveModel.singleton_mem (TransitiveModel.empty_mem _),
      fun x hx => (ZFSet.mem_singleton.mp hx) ▸ empty_mem_fsDomain lmaLambda_mem, ?_⟩
    exact hasInjectionIn_of_subset (TransitiveModel.singleton_mem (TransitiveModel.empty_mem _))
      fun x hx => (ZFSet.mem_singleton.mp hx) ▸ ZFSet.omega_zero
  let PairE : ZFSet.{u} := {E0, E1}
  have hPairEM : PairE ∈ M.carrier := TransitiveModel.insert_mem (TransitiveModel.empty_mem _)
    (TransitiveModel.singleton_mem (TransitiveModel.singleton_mem (TransitiveModel.empty_mem _)))
  let F := ZFSet.sep (fun pr =>
    ∃ ξ ∈ aleph1In M.carrier, ∃ η ∈ aleph1In M.carrier,
      ∃ u ∈ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier), u = ZFSet.pair ξ η ∧
        ∃ S ∈ PairE, pr = ZFSet.pair u S ∧
          ∃ s₁ ∈ rndBinSeqs.{u}, ZFSet.pair ξ s₁ ∈ dec ∧
            ∃ s₂ ∈ rndBinSeqs.{u}, ZFSet.pair η s₂ ∈ dec ∧
              ((s₂ ⊆ s₁ ∧ S = E1) ∨ (¬ (s₂ ⊆ s₁) ∧ S = E0)))
    (ZFSet.prod (ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier)) PairE)
  have hFM : F ∈ M.carrier := by
    have hE0M : E0 ∈ M.carrier := TransitiveModel.empty_mem _
    have hE1M : E1 ∈ M.carrier := TransitiveModel.singleton_mem hE0M
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ ξ ∈ ρ 1, ∃ η ∈ ρ 1, ∃ u ∈ ρ 2, u = ZFSet.pair ξ η ∧
          ∃ S ∈ ρ 3, ρ 0 = ZFSet.pair u S ∧
            ∃ s₁ ∈ ρ 4, ZFSet.pair ξ s₁ ∈ ρ 5 ∧
              ∃ s₂ ∈ ρ 4, ZFSet.pair η s₂ ∈ ρ 5 ∧
                (((∀ z ∈ s₂, z ∈ s₁) ∧ S = ρ 6) ∨ (¬ (∀ z ∈ s₂, z ∈ s₁) ∧ S = ρ 7))) :=
      let pSub := PureDelta0.ball 0 (PureDelta0.mem 0 2)
      let pBody := (pSub.and (PureDelta0.eq 2 12)).or (pSub.not.and (PureDelta0.eq 2 13))
      PureDelta0.bex 1 (PureDelta0.bex 2 (PureDelta0.bex 4 ((PureDelta0.isPair 2 1 0).and
        (PureDelta0.bex 6 ((PureDelta0.isPair 1 0 4).and
          (PureDelta0.bex 8 ((PureDelta0.pair_mem 4 0 10).and
            (PureDelta0.bex 9 ((PureDelta0.pair_mem 4 0 11).and pBody)))))))))
    have hD1 := hRaw.toDefinable1 (M := M.carrier)
      [aleph1In M.carrier, ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier),
        PairE, rndBinSeqs.{u}, dec, E1, E0]
      (by simp [hω1M, hP11M, hPairEM, hBM, hDecM, hE1M, hE0M])
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
        List.getD_cons_succ, ZFSet.subset_def]) (TransitiveModel.prod_mem hP11M hPairEM)
  have hFFunc : ZFSet.IsFunc (ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier))
      (cntSubsetsIn M.carrier (fsDomain M.carrier (lmaLambda M.carrier))) F := by
    refine ⟨fun pr hpr => ?_, fun u hu => ?_⟩
    · obtain ⟨u, hu, S, hSP, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.sep_subset hpr)
      refine ZFSet.pair_mem_prod.mpr ⟨hu, ?_⟩
      rcases ZFSet.mem_pair.mp hSP with rfl | rfl
      · exact hE0Cnt
      · exact hE1Cnt
    · obtain ⟨ξ, hξ, η, hη, rfl⟩ := ZFSet.mem_prod.mp hu
      have hξd := pair_apply_mem (isFunction_of_isFunc hDecFunc)
        ((dom_eq_of_isFunc hDecFunc).symm ▸ hξ)
      have hηd := pair_apply_mem (isFunction_of_isFunc hDecFunc)
        ((dom_eq_of_isFunc hDecFunc).symm ▸ hη)
      have hs₁B := apply_mem_codomain hDecFunc hξ
      have hs₂B := apply_mem_codomain hDecFunc hη
      by_cases hSub : apply dec η ⊆ apply dec ξ
      · refine ⟨E1, ZFSet.mem_sep.mpr
          ⟨ZFSet.pair_mem_prod.mpr ⟨hu, ZFSet.mem_pair.mpr (Or.inr rfl)⟩,
          ξ, hξ, η, hη, _, hu, rfl, E1, ZFSet.mem_pair.mpr (Or.inr rfl), rfl,
          _, hs₁B, hξd, _, hs₂B, hηd, Or.inl ⟨hSub, rfl⟩⟩, fun S' hS' => ?_⟩
        obtain ⟨_, ξ', _, η', _, u', _, hu', S'', _, hpr, s₁', _, hξ'd, s₂', _, hη'd, hCase⟩ :=
          ZFSet.mem_sep.mp hS'
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpr
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hu'
        have hs1Eq := (apply_eq_of_mem (isFunction_of_isFunc hDecFunc) hξ'd).symm
        have hs2Eq := (apply_eq_of_mem (isFunction_of_isFunc hDecFunc) hη'd).symm
        rcases hCase with ⟨_, rfl⟩ | ⟨hNo, _⟩
        · rfl
        · exact (hNo (hs1Eq ▸ hs2Eq ▸ hSub)).elim
      · refine ⟨E0, ZFSet.mem_sep.mpr
          ⟨ZFSet.pair_mem_prod.mpr ⟨hu, ZFSet.mem_pair.mpr (Or.inl rfl)⟩,
          ξ, hξ, η, hη, _, hu, rfl, E0, ZFSet.mem_pair.mpr (Or.inl rfl), rfl,
          _, hs₁B, hξd, _, hs₂B, hηd, Or.inr ⟨hSub, rfl⟩⟩, fun S' hS' => ?_⟩
        obtain ⟨_, ξ', _, η', _, u', _, hu', S'', _, hpr, s₁', _, hξ'd, s₂', _, hη'd, hCase⟩ :=
          ZFSet.mem_sep.mp hS'
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpr
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hu'
        have hs1Eq := (apply_eq_of_mem (isFunction_of_isFunc hDecFunc) hξ'd).symm
        have hs2Eq := (apply_eq_of_mem (isFunction_of_isFunc hDecFunc) hη'd).symm
        rcases hCase with ⟨hYes, _⟩ | ⟨_, rfl⟩
        · exact (hSub (hs1Eq ▸ hs2Eq ▸ hYes)).elim
        · rfl
  have hFN : F ∈ lmaNicePreorders M.carrier :=
    (TransitiveModel.mem_funsIn hP11M hCntM).mpr ⟨hFM, hFFunc⟩
  have hFApp : ∀ ξ ∈ aleph1In M.carrier, ∀ η ∈ aleph1In M.carrier,
      (apply dec η ⊆ apply dec ξ → apply F (ZFSet.pair ξ η) = E1) ∧
      (¬ apply dec η ⊆ apply dec ξ → apply F (ZFSet.pair ξ η) = E0) := by
    intro ξ hξ η hη
    have hu := ZFSet.pair_mem_prod.mpr ⟨hξ, hη⟩
    have hMem := pair_apply_mem (isFunction_of_isFunc hFFunc) ((dom_eq_of_isFunc hFFunc).symm ▸ hu)
    obtain ⟨_, ξ', _, η', _, u', _, hu', S', _, hpr, s₁', _, hξ'd, s₂', _, hη'd, hCase⟩ :=
      ZFSet.mem_sep.mp hMem
    obtain ⟨rfl, hSEq⟩ := ZFSet.pair_inj.mp hpr
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hu'
    have hs1Eq := (apply_eq_of_mem (isFunction_of_isFunc hDecFunc) hξ'd).symm
    have hs2Eq := (apply_eq_of_mem (isFunction_of_isFunc hDecFunc) hη'd).symm
    rcases hCase with ⟨hYes, rfl⟩ | ⟨hNo, rfl⟩
    · exact ⟨fun _ => hSEq, fun hN => (hN (hs1Eq ▸ hs2Eq ▸ hYes)).elim⟩
    · exact ⟨fun hY => ((hs1Eq ▸ hs2Eq ▸ hNo) hY).elim, fun _ => hSEq⟩
  have hEvalIff : ∀ (α : ZFSet.{u}) (hα : α ∈ insert (lmaLambda M.carrier) (lmaLambda M.carrier))
      (K : Set ZFSet.{u})
      (hK : IsGeneric (lmaIterPoset M.carrier book hBookM hBookFunc α hα) K) (ξ η : ZFSet.{u}),
      ZFSet.pair ξ η ∈ fsEvalRel M.carrier F
          (genericSet (lmaIterPoset M.carrier book hBookM hBookFunc α hα) K) ↔
        ξ ∈ aleph1In M.carrier ∧ η ∈ aleph1In M.carrier ∧ apply dec η ⊆ apply dec ξ := by
    intro α hα K hK ξ η
    rw [mem_fsEvalRel]
    refine and_congr_right fun hξ => and_congr_right fun hη => ?_
    by_cases hSub : apply dec η ⊆ apply dec ξ
    · rw [(hFApp ξ hξ η hη).1 hSub]
      exact ⟨fun _ => hSub, fun _ => ⟨∅, ZFSet.mem_singleton.mpr rfl,
        (mem_genericSet hK.toIsFilter.subset).mpr hK.toIsFilter.one_mem⟩⟩
    · rw [(hFApp ξ hξ η hη).2 hSub]
      exact ⟨fun ⟨t, ht0, _⟩ => (ZFSet.notMem_empty t ht0).elim, fun h => (hSub h).elim⟩
  refine ⟨F, hFN, hEvalIff, fun α hαL => ?_⟩
  have hαIns : α ∈ insert (lmaLambda M.carrier) (lmaLambda M.carrier) :=
    ZFSet.mem_insert_of_mem _ hαL
  have hPre : FSIsPreorder M.carrier α (lmaIterLe M.carrier book α) F :=
    (lmaIter_isPreorder_iff M hBookM hBookFunc hαIns hFN).mpr fun K hK =>
      ⟨fun ξ hξ => (hEvalIff α hαIns K hK ξ ξ).mpr ⟨hξ, hξ, fun _ h => h⟩,
       fun ξ hξ => (hEvalIff α hαIns K hK ξ ∅).mpr
         ⟨hξ, omega_subset_alephNatIn 1 (zfNat_mem_omega 0), hDec0.symm ▸ ZFSet.empty_subset _⟩,
       fun ξ η ζ h1 h2 =>
         let ⟨hξ, _, hSub1⟩ := (hEvalIff α hαIns K hK ξ η).mp h1
         let ⟨_, hζ, hSub2⟩ := (hEvalIff α hαIns K hK η ζ).mp h2
         (hEvalIff α hαIns K hK ξ ζ).mpr ⟨hξ, hζ, fun _ h => hSub1 (hSub2 h)⟩⟩
  have hCCC : LMAIsCCC M.carrier α (lmaIterLe M.carrier book α) F := by
    refine (lmaIter_isCCC_iff M hBookM hBookFunc hαIns hFN hPre
      (lmaIter_hasCCC M hBookM hBookFunc α hαIns)).mpr fun K hK A hAM hAAnti => ?_
    let Pα := lmaIterPoset M.carrier book hBookM hBookFunc α hαIns
    let MK := (M.extend Pα hK).carrier
    have : TransitiveModel MK := (M.extend Pα hK).model
    have hSubMK : M.carrier ⊆ MK := fun _ h => subset_genericExtension Pα hK.toIsFilter.one_mem h
    obtain ⟨gB, hgBM, hgBInj⟩ := isCountableIn_rndBinSeqs (M := M.carrier)
    have hAInjB : HasInjectionIn MK A rndBinSeqs.{u} := by
      let decA := ZFSet.sep (fun pr => ∃ ξ ∈ A, ∃ s ∈ rndBinSeqs.{u},
        pr = ZFSet.pair ξ s ∧ ZFSet.pair ξ s ∈ dec) (ZFSet.prod A rndBinSeqs.{u})
      have hDecAM : decA ∈ MK := by
        have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
            ∃ ξ ∈ ρ 1, ∃ s ∈ ρ 2, ρ 0 = ZFSet.pair ξ s ∧ ZFSet.pair ξ s ∈ ρ 3) :=
          PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
            (PureDelta0.pair_mem 1 0 5)))
        have hD1 := hRaw.toDefinable1 (M := MK) [A, rndBinSeqs.{u}, dec] (by
          simp only [List.mem_cons, List.not_mem_nil, or_false]
          rintro _ (rfl | rfl | rfl); exacts [hAM, hSubMK hBM, hSubMK hDecM])
        exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
          simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
            List.getD_cons_succ]) (TransitiveModel.prod_mem hAM (hSubMK hBM))
      refine ⟨decA, hDecAM, ⟨ZFSet.sep_subset, fun ξ hξA => ?_⟩, fun ξ₁ hξ₁ ξ₂ hξ₂ s _ h1 h2 => ?_⟩
      · have hξ1 : ξ ∈ aleph1In M.carrier := hAAnti.1 hξA
        obtain ⟨s, hξs, hsU⟩ := hDecFunc.2 ξ hξ1
        have hsB := (ZFSet.pair_mem_prod.mp (hDecFunc.1 hξs)).2
        refine ⟨s, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξA, hsB⟩, ξ, hξA, s, hsB, rfl,
          hξs⟩, fun s' hs' => ?_⟩
        obtain ⟨_, _, _, _, _, hpr, hξs'⟩ := ZFSet.mem_sep.mp hs'
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpr; exact hsU s' hξs'
      · obtain ⟨_, _, _, _, _, hpr1, h1d⟩ := ZFSet.mem_sep.mp h1
        obtain ⟨_, _, _, _, _, hpr2, h2d⟩ := ZFSet.mem_sep.mp h2
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpr1
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpr2
        by_contra hNe
        have hEqDec : apply dec ξ₁ = apply dec ξ₂ :=
          (apply_eq_of_mem (isFunction_of_isFunc hDecFunc) h1d).trans
            (apply_eq_of_mem (isFunction_of_isFunc hDecFunc) h2d).symm
        exact hAAnti.2 ξ₁ hξ₁ ξ₂ hξ₂ hNe ⟨ξ₁, hAAnti.1 hξ₁,
          (hEvalIff α hαIns K hK ξ₁ ξ₁).mpr ⟨hAAnti.1 hξ₁, hAAnti.1 hξ₁, fun _ h => h⟩,
          (hEvalIff α hαIns K hK ξ₁ ξ₂).mpr ⟨hAAnti.1 hξ₁, hAAnti.1 hξ₂, fun _ h => hEqDec ▸ h⟩⟩
    exact hasInjectionIn_trans (M := MK) hAM (hSubMK hBM) TransitiveModel.omega_mem hAInjB
      ⟨gB, hSubMK hgBM, hgBInj⟩
  exact ⟨hPre, hCCC⟩

/-- Helper for `lmaIter_adds_lambda_reals`: if `α ∈ β` are both Cohen-real stages of `book`, then
the generic real added at stage `β` differs from the generic real added at stage `α`. -/
private theorem lma_cohen_stage_sep (M : CTM.{u})
    {book dec Fc α β : ZFSet.{u}} (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (lmaLambda M.carrier) (lmaNicePreorders M.carrier) book)
    (hDecM : dec ∈ M.carrier)
    (hDecFunc : ZFSet.IsFunc (aleph1In M.carrier) rndBinSeqs.{u} dec)
    (hDecSurj : ∀ s ∈ rndBinSeqs.{u}, ∃ ξ ∈ aleph1In M.carrier, apply dec ξ = s)
    (hFcEval : ∀ (γ : ZFSet.{u}) (hγ : γ ∈ insert (lmaLambda M.carrier) (lmaLambda M.carrier))
      (K : Set ZFSet.{u}),
      IsGeneric (lmaIterPoset M.carrier book hBookM hBookFunc γ hγ) K → ∀ (ξ η : ZFSet.{u}),
      ZFSet.pair ξ η ∈ fsEvalRel M.carrier Fc
          (genericSet (lmaIterPoset M.carrier book hBookM hBookFunc γ hγ) K) ↔
        ξ ∈ aleph1In M.carrier ∧ η ∈ aleph1In M.carrier ∧ apply dec η ⊆ apply dec ξ)
    (hFcGood : ∀ γ ∈ lmaLambda M.carrier, LMAStageGood M.carrier γ (lmaIterLe M.carrier book γ) Fc)
    {G : Set ZFSet.{u}}
    (hG : IsGeneric (lmaIterPoset M.carrier book hBookM hBookFunc (lmaLambda M.carrier)
      (ZFSet.mem_insert _ _)) G)
    (hαL : α ∈ lmaLambda M.carrier) (hβL : β ∈ lmaLambda M.carrier)
    (hBookβ : apply book β = Fc) (hαβ : α ∈ β) :
    let PL := lmaIterPoset M.carrier book hBookM hBookFunc (lmaLambda M.carrier)
      (ZFSet.mem_insert _ _)
    let GSet := genericSet PL G
    ZFSet.sep (fun n => ∃ p ∈ GSet, ∃ ξ ∈ aleph1In M.carrier, ZFSet.pair α ξ ∈ p ∧
        ∃ s ∈ rndBinSeqs.{u}, ZFSet.pair ξ s ∈ dec ∧ ZFSet.pair n (zfNat.{u} 1) ∈ s)
      ZFSet.omega.{u} ≠
    ZFSet.sep (fun n => ∃ p ∈ GSet, ∃ ξ ∈ aleph1In M.carrier, ZFSet.pair β ξ ∈ p ∧
        ∃ s ∈ rndBinSeqs.{u}, ZFSet.pair ξ s ∈ dec ∧ ZFSet.pair n (zfNat.{u} 1) ∈ s)
      ZFSet.omega.{u} := by
  let hLIns : lmaLambda M.carrier ∈ insert (lmaLambda M.carrier) (lmaLambda M.carrier) :=
    ZFSet.mem_insert _ _
  let PL := lmaIterPoset M.carrier book hBookM hBookFunc (lmaLambda M.carrier) hLIns
  let GSet := genericSet PL G
  dsimp only
  intro hEqReal
  have hWM : ZFSet.omega.{u} ∈ M.carrier := TransitiveModel.omega_mem (M := M.carrier)
  have hω1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hBM : rndBinSeqs.{u} ∈ M.carrier := rndBinSeqs_mem (M := M.carrier)
  have hLM : lmaLambda M.carrier ∈ M.carrier := lmaLambda_mem
  have h0M : zfNat.{u} 0 ∈ M.carrier :=
    TransitiveModel.trans (M := M.carrier) hWM (zfNat_mem_omega 0)
  have h1M : zfNat.{u} 1 ∈ M.carrier :=
    TransitiveModel.trans (M := M.carrier) hWM (zfNat_mem_omega 1)
  have hMemGSet : ∀ p, p ∈ GSet ↔ p ∈ G := fun _ => mem_genericSet hG.toIsFilter.subset
  let realOf (G' γ : ZFSet.{u}) : ZFSet.{u} := ZFSet.sep (fun n =>
    ∃ p ∈ G', ∃ ξ ∈ aleph1In M.carrier, ZFSet.pair γ ξ ∈ p ∧
      ∃ s ∈ rndBinSeqs.{u}, ZFSet.pair ξ s ∈ dec ∧ ZFSet.pair n (zfNat.{u} 1) ∈ s) ZFSet.omega.{u}
  change realOf GSet α = realOf GSet β at hEqReal
  let hβIns : β ∈ insert (lmaLambda M.carrier) (lmaLambda M.carrier) :=
    ZFSet.mem_insert_of_mem _ hβL
  let Pβ := lmaIterPoset M.carrier book hBookM hBookFunc β hβIns
  let Gβ : Set ZFSet.{u} := { p | p ∈ G ∧ p ∈ fsDomain M.carrier β }
  have hβSub : β ⊆ lmaLambda M.carrier := fun _ h => isOrdinal_lmaLambda.isTransitive _ hβL h
  have hGβ : IsGeneric Pβ Gβ := lmaIter_generic_restrict hBookM hBookFunc hLIns hβIns hβSub hG
  let MGβ := (M.extend Pβ hGβ).carrier
  have hSubMGβ : M.carrier ⊆ MGβ := fun _ hx => subset_genericExtension Pβ hGβ.toIsFilter.one_mem hx
  let GβSet := genericSet Pβ Gβ
  have hGβSetM : GβSet ∈ MGβ := genericSet_mem_genericExtension Pβ hGβ.toIsFilter
  have hRestrGβ : ∀ p ∈ G, restrict p β ∈ Gβ :=
    (lmaIter_stage_filter_basic M hBookM hBookFunc hβL (hBookβ.symm ▸ hFcGood β hβL) hG).2.2.2.2.2
  have hRealEqGβ : realOf GSet α = realOf GβSet α := by
    ext n; simp only [realOf, ZFSet.mem_sep]
    refine and_congr_right fun _ => ⟨?_, ?_⟩
    · rintro ⟨p, hpGSet, ξ, hξ1, hαξ, s, hsB, hξs, hn1⟩
      have hrGβ : restrict p β ∈ Gβ := hRestrGβ p ((hMemGSet p).mp hpGSet)
      exact ⟨restrict p β, (mem_genericSet hGβ.toIsFilter.subset).mpr hrGβ,
        ξ, hξ1, ZFSet.mem_sep.mpr ⟨hαξ, α, hαβ, ξ, mem_ran.mpr ⟨α, hαξ⟩, rfl⟩, s, hsB, hξs, hn1⟩
    · rintro ⟨p, hpGβSet, ξ, hξ1, hαξ, s, hsB, hξs, hn1⟩
      have hpGβ := (mem_genericSet hGβ.toIsFilter.subset).mp hpGβSet
      exact ⟨p, (hMemGSet p).mpr hpGβ.1, ξ, hξ1, hαξ, s, hsB, hξs, hn1⟩
  have hrαM : realOf GSet α ∈ MGβ := by
    rw [hRealEqGβ]
    have : TransitiveModel MGβ := (M.extend Pβ hGβ).model
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ p ∈ ρ 1, ∃ ξ ∈ ρ 2, ZFSet.pair (ρ 3) ξ ∈ p ∧
          ∃ s ∈ ρ 4, ZFSet.pair ξ s ∈ ρ 5 ∧ ZFSet.pair (ρ 0) (ρ 6) ∈ s) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.pair_mem 5 0 1).and
        (PureDelta0.bex 6 ((PureDelta0.pair_mem 1 0 8).and (PureDelta0.pair_mem 3 9 0)))))
    have hD1 := hRaw.toDefinable1 (M := MGβ)
      [GβSet, aleph1In M.carrier, α, rndBinSeqs.{u}, dec, zfNat.{u} 1]
      (by simp [hGβSetM, hSubMGβ hω1M,
        hSubMGβ (TransitiveModel.trans (M := M.carrier) hLM hαL),
        hSubMGβ hBM, hSubMGβ hDecM, hSubMGβ h1M])
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
        List.getD_cons_succ]) (hSubMGβ hWM)
  let D := ZFSet.sep (fun ξ =>
    ∃ s ∈ rndBinSeqs.{u}, ZFSet.pair ξ s ∈ dec ∧
      ∃ n ∈ ZFSet.omega.{u},
        (n ∈ realOf GSet α ∧ ZFSet.pair n (zfNat.{u} 0) ∈ s) ∨
        (n ∉ realOf GSet α ∧ ZFSet.pair n (zfNat.{u} 1) ∈ s)) (aleph1In M.carrier)
  have hDM : D ∈ MGβ := by
    have : TransitiveModel MGβ := (M.extend Pβ hGβ).model
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ s ∈ ρ 1, ZFSet.pair (ρ 0) s ∈ ρ 2 ∧ ∃ n ∈ ρ 3,
          (n ∈ ρ 4 ∧ ZFSet.pair n (ρ 5) ∈ s) ∨ (¬ (n ∈ ρ 4) ∧ ZFSet.pair n (ρ 6) ∈ s)) :=
      PureDelta0.bex 1 ((PureDelta0.pair_mem 1 0 3).and
        (PureDelta0.bex 4 (((PureDelta0.mem 0 6).and (PureDelta0.pair_mem 0 7 1)).or
          ((PureDelta0.mem 0 6).not.and (PureDelta0.pair_mem 0 8 1)))))
    have hD1 := hRaw.toDefinable1 (M := MGβ)
      [rndBinSeqs.{u}, dec, ZFSet.omega.{u}, realOf GSet α, zfNat.{u} 0, zfNat.{u} 1]
      (by simp [hSubMGβ hBM, hSubMGβ hDecM, hSubMGβ hWM, hrαM, hSubMGβ h0M, hSubMGβ h1M])
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
        List.getD_cons_succ]) (hSubMGβ hω1M)
  have hDDense : ∀ η ∈ aleph1In M.carrier, ∃ ξ ∈ D, ξ ∈ aleph1In M.carrier ∧
      ZFSet.pair ξ η ∈ fsEvalRel M.carrier (apply book β) GβSet := by
    intro η hη1
    let s := apply dec η
    have hsB : s ∈ rndBinSeqs.{u} := apply_mem_codomain hDecFunc hη1
    obtain ⟨nW, hnW, hsFunc⟩ := mem_finSeqs.mp hsB
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hnW
    let b : ZFSet.{u} :=
      open Classical in if zfNat.{u} k ∈ realOf GSet α then zfNat.{u} 0 else zfNat.{u} 1
    have hb2 : b ∈ zfNat.{u} 2 := by
      dsimp only [b]; open Classical in split_ifs <;> exact zfNat_mem_iff.mpr (by omega)
    let s' := insert (ZFSet.pair (zfNat.{u} k) b) s
    have hs'B : s' ∈ rndBinSeqs.{u} := by
      refine mem_finSeqs.mpr
        ⟨zfNat (k + 1), zfNat_mem_omega (k + 1), fun pr hpr => ?_, fun i hi => ?_⟩
      · rcases ZFSet.mem_insert_iff.mp hpr with rfl | hprs
        · exact ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_iff.mpr (Nat.lt_succ_self k), hb2⟩
        · obtain ⟨i, hi, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hsFunc.1 hprs)
          exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert_of_mem _ hi, hy⟩
      · rcases ZFSet.mem_insert_iff.mp hi with rfl | hik
        · refine ⟨b, ZFSet.mem_insert _ _, fun y hy => ?_⟩
          rcases ZFSet.mem_insert_iff.mp hy with hEq | hys
          · exact (ZFSet.pair_inj.mp hEq).2
          · exact (ZFSet.mem_irrefl _ (ZFSet.pair_mem_prod.mp (hsFunc.1 hys)).1).elim
        · obtain ⟨y, hiy, hyU⟩ := hsFunc.2 i hik
          refine ⟨y, ZFSet.mem_insert_of_mem _ hiy, fun y' hy' => ?_⟩
          rcases ZFSet.mem_insert_iff.mp hy' with hEq | hy's
          · exact (ZFSet.mem_irrefl _ ((ZFSet.pair_inj.mp hEq).1 ▸ hik)).elim
          · exact hyU y' hy's
    obtain ⟨ξ, hξ1, hξDec⟩ := hDecSurj s' hs'B
    have hξd := hξDec ▸ pair_apply_mem (isFunction_of_isFunc hDecFunc)
      ((dom_eq_of_isFunc hDecFunc).symm ▸ hξ1)
    have hξD : ξ ∈ D := by
      refine ZFSet.mem_sep.mpr ⟨hξ1, s', hs'B, hξd, zfNat k, zfNat_mem_omega k, ?_⟩
      by_cases hkIn : zfNat.{u} k ∈ realOf GSet α
      · refine Or.inl ⟨hkIn, ?_⟩
        have hb0 : b = zfNat.{u} 0 := by open Classical in simp only [b, hkIn, ↓reduceIte]
        exact hb0 ▸ ZFSet.mem_insert _ _
      · refine Or.inr ⟨hkIn, ?_⟩
        have hb1 : b = zfNat.{u} 1 := by open Classical in simp only [b, hkIn, ↓reduceIte]
        exact hb1 ▸ ZFSet.mem_insert _ _
    refine ⟨ξ, hξD, hξ1, ?_⟩
    rw [hBookβ, hFcEval β hβIns Gβ hGβ ξ η]
    exact ⟨hξ1, hη1, fun z hz => hξDec.symm ▸ ZFSet.mem_insert_of_mem _ hz⟩
  obtain ⟨H, _, _, _, hMemH, _, hHDir, hHDense⟩ :=
    lmaIter_stage_generic_filter M hBookM hBookFunc hβL (hBookβ.symm ▸ hFcGood β hβL) hG
  obtain ⟨ξ, hξH, hξD⟩ := hHDense D hDM hDDense
  obtain ⟨hξ1, s, hsB, hξs, n, hnW, (⟨hnα, hn0⟩ | ⟨hnNotα, hn1⟩)⟩ := ZFSet.mem_sep.mp hξD
  · have hnβ : n ∈ realOf GSet β := hEqReal ▸ hnα
    obtain ⟨_, p₂, hp₂GSet, η, hη1, hβη, s₂, hs₂B, hηs₂, hn1⟩ := ZFSet.mem_sep.mp hnβ
    have hηH : η ∈ H := (hMemH η).mpr ⟨hη1, p₂, (hMemGSet p₂).mp hp₂GSet, hβη⟩
    obtain ⟨ζ, _, hζξ, hζη⟩ := hHDir ξ hξH η hηH
    rw [hBookβ, hFcEval β hβIns Gβ hGβ ζ ξ] at hζξ
    rw [hBookβ, hFcEval β hβIns Gβ hGβ ζ η] at hζη
    have hsEq := (apply_eq_of_mem (isFunction_of_isFunc hDecFunc) hξs).symm
    have hs₂Eq := (apply_eq_of_mem (isFunction_of_isFunc hDecFunc) hηs₂).symm
    have h0In : ZFSet.pair n (zfNat.{u} 0) ∈ apply dec ζ := hζξ.2.2 (hsEq ▸ hn0)
    have h1In : ZFSet.pair n (zfNat.{u} 1) ∈ apply dec ζ := hζη.2.2 (hs₂Eq ▸ hn1)
    obtain ⟨_, _, hζFunc⟩ := mem_finSeqs.mp (apply_mem_codomain hDecFunc hζξ.1)
    exact Nat.zero_ne_one (zfNat_injective ((isFunction_of_isFunc hζFunc).2 n _ _ h0In h1In))
  · obtain ⟨_, p₁, hp₁G, hβξ⟩ := (hMemH ξ).mp hξH
    have hnβ : n ∈ realOf GSet β := ZFSet.mem_sep.mpr ⟨hnW, p₁, (hMemGSet p₁).mpr hp₁G,
      ξ, hξ1, hβξ, s, hsB, hξs, hn1⟩
    exact hnNotα (hEqReal.symm ▸ hnβ)

/-- **The length-`ℵ_{ω+1}` iteration adds `ℵ_{ω+1}` distinct reals**: hitting the ground-model
Cohen-real preorder at unboundedly many stages below `λ = ℵ_{ω+1}` yields an injection
`λ ↪ 𝒫^{M[G]}(ω)` in the generic extension. -/
theorem lmaIter_adds_lambda_reals (M : CTM.{u})
    {book : ZFSet.{u}} (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (lmaLambda M.carrier) (lmaNicePreorders M.carrier) book)
    (hBookHit : ∀ F ∈ lmaNicePreorders M.carrier, ∀ α₀ ∈ lmaLambda M.carrier,
      ∃ α ∈ lmaLambda M.carrier, α₀ ∈ α ∧ apply book α = F)
    {G : Set ZFSet.{u}}
    (hG : IsGeneric (lmaIterPoset M.carrier book hBookM hBookFunc (lmaLambda M.carrier)
      (ZFSet.mem_insert _ _)) G) :
    let MG := (M.extend
      (lmaIterPoset M.carrier book hBookM hBookFunc (lmaLambda M.carrier)
      (ZFSet.mem_insert _ _)) hG).carrier
    HasInjectionIn MG (lmaLambda M.carrier) (TransitiveModel.powersetIn MG ZFSet.omega.{u}) := by
  let hLIns : lmaLambda M.carrier ∈ insert (lmaLambda M.carrier) (lmaLambda M.carrier) :=
    ZFSet.mem_insert _ _
  let PL := lmaIterPoset M.carrier book hBookM hBookFunc (lmaLambda M.carrier) hLIns
  let MG := (M.extend PL hG).carrier
  dsimp only
  have hSubMG : M.carrier ⊆ MG := fun _ hx => subset_genericExtension PL hG.toIsFilter.one_mem hx
  have hWM : ZFSet.omega.{u} ∈ M.carrier := TransitiveModel.omega_mem (M := M.carrier)
  have hω1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hBM : rndBinSeqs.{u} ∈ M.carrier := rndBinSeqs_mem (M := M.carrier)
  have hLM : lmaLambda M.carrier ∈ M.carrier := lmaLambda_mem
  have h1M : zfNat.{u} 1 ∈ M.carrier :=
    TransitiveModel.trans (M := M.carrier) hWM (zfNat_mem_omega 1)
  obtain ⟨dec, hDecM, hDecFunc, hDec0, hDecSurj⟩ := lma_cohen_decode (M := M.carrier)
  obtain ⟨Fc, hFcN, hFcEval, hFcGood⟩ :=
    lma_cohen_nice M hBookM hBookFunc hDecM hDecFunc hDec0
  have hFcM : Fc ∈ M.carrier := TransitiveModel.trans (M := M.carrier) lmaNicePreorders_mem hFcN
  let S := ZFSet.sep (fun α => ZFSet.pair α Fc ∈ book) (lmaLambda M.carrier)
  have hSM : S ∈ M.carrier := by
    have : TransitiveModel M.carrier := M.model
    have hD1 := (PureDelta0.pair_mem 0 1 2).toDefinable1 (M := M.carrier) [Fc, book]
      (by simp [hFcM, hBookM])
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
        List.getD_cons_succ]) hLM
  have hSInj : HasInjectionIn M.carrier (lmaLambda M.carrier) S :=
    lma_unbounded_inj_lambda (M := M.carrier) hSM ZFSet.sep_subset fun α₀ hα₀ => by
      obtain ⟨α, hαL, hα₀α, hApp⟩ := hBookHit Fc hFcN α₀ hα₀
      exact ⟨α, ZFSet.mem_sep.mpr ⟨hαL, hApp ▸ pair_apply_mem (isFunction_of_isFunc hBookFunc)
        ((dom_eq_of_isFunc hBookFunc).symm ▸ hαL)⟩, hα₀α⟩
  let GSet := genericSet PL G
  have hGSetMG : GSet ∈ MG := genericSet_mem_genericExtension PL hG.toIsFilter
  have hWMG : ZFSet.omega.{u} ∈ MG := TransitiveModel.omega_mem (M := MG)
  have hPowWMG : TransitiveModel.powersetIn MG ZFSet.omega.{u} ∈ MG :=
    TransitiveModel.powersetIn_mem (M := MG) hWMG
  let realOf (G' α : ZFSet.{u}) : ZFSet.{u} := ZFSet.sep (fun n =>
    ∃ p ∈ G', ∃ ξ ∈ aleph1In M.carrier, ZFSet.pair α ξ ∈ p ∧
      ∃ s ∈ rndBinSeqs.{u}, ZFSet.pair ξ s ∈ dec ∧ ZFSet.pair n (zfNat.{u} 1) ∈ s) ZFSet.omega.{u}
  have hRealMem : ∀ (N : Set ZFSet.{u}) [TransitiveModel N], M.carrier ⊆ N →
      ∀ G' ∈ N, ∀ α ∈ N, realOf G' α ∈ N := by
    intro N _ hSubN G' hG'N α hαN
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ p ∈ ρ 1, ∃ ξ ∈ ρ 2, ZFSet.pair (ρ 3) ξ ∈ p ∧
          ∃ s ∈ ρ 4, ZFSet.pair ξ s ∈ ρ 5 ∧ ZFSet.pair (ρ 0) (ρ 6) ∈ s) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.pair_mem 5 0 1).and
        (PureDelta0.bex 6 ((PureDelta0.pair_mem 1 0 8).and (PureDelta0.pair_mem 3 9 0)))))
    have hD1 := hRaw.toDefinable1 (M := N)
      [G', aleph1In M.carrier, α, rndBinSeqs.{u}, dec, zfNat.{u} 1]
      (by simp [hG'N, hSubN hω1M, hαN, hSubN hBM, hSubN hDecM, hSubN h1M])
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
        List.getD_cons_succ]) (hSubN hWM)
  let R := ZFSet.sep (fun pr =>
    ∃ α ∈ S, ∃ r ∈ TransitiveModel.powersetIn MG ZFSet.omega.{u}, pr = ZFSet.pair α r ∧
      ∀ n ∈ ZFSet.omega.{u}, (n ∈ r ↔
        ∃ p ∈ GSet, ∃ ξ ∈ aleph1In M.carrier, ZFSet.pair α ξ ∈ p ∧
          ∃ s ∈ rndBinSeqs.{u}, ZFSet.pair ξ s ∈ dec ∧ ZFSet.pair n (zfNat.{u} 1) ∈ s))
    (ZFSet.prod S (TransitiveModel.powersetIn MG ZFSet.omega.{u}))
  have hRMG : R ∈ MG := by
    have : TransitiveModel MG := (M.extend PL hG).model
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ α ∈ ρ 1, ∃ r ∈ ρ 2, ρ 0 = ZFSet.pair α r ∧
          ∀ n ∈ ρ 3, (n ∈ r ↔
            ∃ p ∈ ρ 4, ∃ ξ ∈ ρ 5, ZFSet.pair α ξ ∈ p ∧
              ∃ s ∈ ρ 6, ZFSet.pair ξ s ∈ ρ 7 ∧ ZFSet.pair n (ρ 8) ∈ s)) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.ball 5 ((PureDelta0.mem 0 1).iff
          (PureDelta0.bex 7 (PureDelta0.bex 9 ((PureDelta0.pair_mem 4 0 1).and
            (PureDelta0.bex 11 ((PureDelta0.pair_mem 1 0 13).and
              (PureDelta0.pair_mem 3 14 0))))))))))
    have hD1 := hRaw.toDefinable1 (M := MG)
      [S, TransitiveModel.powersetIn MG ZFSet.omega.{u}, ZFSet.omega.{u}, GSet,
        aleph1In M.carrier, rndBinSeqs.{u}, dec, zfNat.{u} 1]
      (by simp [hSubMG hSM, hPowWMG, hWMG, hGSetMG, hSubMG hω1M, hSubMG hBM, hSubMG hDecM,
        hSubMG h1M])
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
        List.getD_cons_succ]) (TransitiveModel.prod_mem (hSubMG hSM) hPowWMG)
  have hRChar : ∀ α ∈ S, ∀ r, ZFSet.pair α r ∈ R ↔ r = realOf GSet α := by
    intro α hαS r
    have hαMG : α ∈ MG := hSubMG (TransitiveModel.trans (M := M.carrier) hSM hαS)
    have hrPow : realOf GSet α ∈ TransitiveModel.powersetIn MG ZFSet.omega.{u} :=
      (TransitiveModel.mem_powersetIn (M := MG) hWMG).mpr
        ⟨hRealMem MG hSubMG GSet hGSetMG α hαMG, ZFSet.sep_subset⟩
    constructor
    · intro hMem
      obtain ⟨_, α', _, r', hr'Pow, hpr, hIff⟩ := ZFSet.mem_sep.mp hMem
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpr
      have hrSub := ((TransitiveModel.mem_powersetIn (M := MG) hWMG).mp hr'Pow).2
      ext n; rw [ZFSet.mem_sep]
      exact ⟨fun hn => ⟨hrSub hn, (hIff n (hrSub hn)).mp hn⟩, fun ⟨hnW, h⟩ => (hIff n hnW).mpr h⟩
    · rintro rfl
      refine ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hαS, hrPow⟩, α, hαS, realOf GSet α,
        hrPow, rfl, fun n hnW => ?_⟩
      simp only [realOf, ZFSet.mem_sep, hnW, true_and]
  have hSInjPow : HasInjectionIn MG S (TransitiveModel.powersetIn MG ZFSet.omega.{u}) := by
    refine ⟨R, hRMG, ⟨ZFSet.sep_subset, fun α hαS => ⟨realOf GSet α, (hRChar α hαS _).mpr rfl,
      fun r hr => (hRChar α hαS r).mp hr⟩⟩, fun α hαS β hβS r _ hαr hβr => ?_⟩
    have hEqR : realOf GSet α = realOf GSet β :=
      ((hRChar α hαS r).mp hαr).symm.trans ((hRChar β hβS r).mp hβr)
    have hαL := (ZFSet.mem_sep.mp hαS).1
    have hβL := (ZFSet.mem_sep.mp hβS).1
    have hαOrd := isOrdinal_lmaLambda.mem hαL
    have hβOrd := isOrdinal_lmaLambda.mem hβL
    rcases ZFSet.IsOrdinal.mem_trichotomous hαOrd hβOrd with hlt | heq | hgt
    · have hBookβ := apply_eq_of_mem (isFunction_of_isFunc hBookFunc) (ZFSet.mem_sep.mp hβS).2
      exact (lma_cohen_stage_sep M hBookM hBookFunc hDecM hDecFunc hDecSurj hFcEval hFcGood hG
        hαL hβL hBookβ hlt hEqR).elim
    · exact heq
    · have hBookα := apply_eq_of_mem (isFunction_of_isFunc hBookFunc) (ZFSet.mem_sep.mp hαS).2
      exact (lma_cohen_stage_sep M hBookM hBookFunc hDecM hDecFunc hDecSurj hFcEval hFcGood hG
        hβL hαL hBookα hgt hEqR.symm).elim
  obtain ⟨fS, hfSM, hfSInj⟩ := hSInj
  exact hasInjectionIn_trans (M := MG) (hSubMG hLM) (hSubMG hSM) hPowWMG
    ⟨fS, hSubMG hfSM, hfSInj⟩ hSInjPow

end LargeMAIteration

/-! ### Model 10: Large-Continuum `MA(ℵ₁)` Extension (`MA(ℵ₁) + ℵ_ω ≤ 𝔠 + ℵ₂ < 𝔠`) -/

/-- **Model 10 (`MA(ℵ₁) + ℵ_ω ≤ 𝔠 + ℵ₂ < 𝔠`)**: forcing with the length-`ℵ_{ω+1}` Solovay–Tennenbaum
finite-support ccc iteration `lmaIterPoset` over `L ⊨ GCH` yields a countable transitive model of
ZFC separating `MA(ℵ₁)` from `𝔠 = ℵ₂` and combining `MA(ℵ₁)` with `ℵ_ω ≤ 𝔠`:
- True: `MA(ℵ₁)`, `ℵ₂ < 𝔠`, `ℵ_ω ≤ 𝔠`, `ℵ_ω ≤ 2^𝔠`.
- False: `𝔠 = ℵ₂`, `CH`, `𝔟 = ℵ₁`, `𝔱 = ℵ₁`, `𝔰 = ℵ₁`, `𝔡 = ℵ₁`, binary Souslin tree, `♣*`,
  `♢`. -/
theorem exists_ctm_model10_ma_aleph1_large_continuum :
    ∃ M : CTM.{u},
      MartinAxiomAleph1In M.carrier ∧
      ContinuumGtAleph2In M.carrier ∧
      ContinuumGeAlephOmegaIn M.carrier ∧
      PowerContinuumGeAlephOmegaIn M.carrier ∧
      ¬ ContinuumEqAleph2In M.carrier ∧
      ¬ CHIn M.carrier ∧
      ¬ BoundingNumberEqAleph1In M.carrier ∧
      ¬ TowerNumberEqAleph1In M.carrier ∧
      ¬ SplittingNumberEqAleph1In M.carrier ∧
      ¬ DominatingNumberEqAleph1In M.carrier ∧
      ¬ ExistsBinarySouslinTreeIn M.carrier ∧
      ¬ ClubGuessingStarIn M.carrier ∧
      ¬ DiamondIn M.carrier := by
  obtain ⟨M₀, _, hGCH, _, _⟩ := exists_ctm_constructible.{u}
  obtain ⟨book, hBookM, hBookFunc, hBookHit⟩ :=
    lma_exists_bookkeeping_of_gch (M := M₀.carrier) hGCH
  let hLIns : lmaLambda M₀.carrier ∈ insert (lmaLambda M₀.carrier) (lmaLambda M₀.carrier) :=
    ZFSet.mem_insert _ _
  let PL := lmaIterPoset M₀.carrier book hBookM hBookFunc (lmaLambda M₀.carrier) hLIns
  have hCCC : HasCCC M₀.carrier PL :=
    lmaIter_hasCCC M₀ hBookM hBookFunc (lmaLambda M₀.carrier) hLIns
  obtain ⟨G, hG, _⟩ := exists_generic M₀ PL PL.one_mem_P
  let MG := (M₀.extend PL hG).carrier
  have hMA : MartinAxiomAleph1In MG :=
    lmaIter_satisfies_MA_aleph1 M₀ hBookM hBookFunc hBookHit hG
  have hLReals : HasInjectionIn MG (lmaLambda M₀.carrier)
      (TransitiveModel.powersetIn MG ZFSet.omega.{u}) :=
    lmaIter_adds_lambda_reals M₀ hBookM hBookFunc hBookHit hG
  have hAωEq : alephOmegaIn MG = alephOmegaIn M₀.carrier := ccc_alephOmegaIn_eq M₀ PL hCCC hG
  have hAωSubL : alephOmegaIn MG ⊆ lmaLambda M₀.carrier := fun x hx =>
    (isOrdinal_lmaLambda (M := M₀.carrier)).isTransitive _
      (alephOmegaIn_mem_lmaLambda (M := M₀.carrier)) (hAωEq ▸ hx)
  have hGeAω : ContinuumGeAlephOmegaIn MG :=
    hasInjectionIn_trans (M := MG) alephOmegaIn_mem
      (subset_genericExtension PL hG.toIsFilter.one_mem lmaLambda_mem)
      (TransitiveModel.powersetIn_mem TransitiveModel.omega_mem)
      (hasInjectionIn_of_subset alephOmegaIn_mem hAωSubL) hLReals
  have hPowGeAω : PowerContinuumGeAlephOmegaIn MG :=
    continuumGeAlephOmegaIn_implies_powerContinuumGeAlephOmegaIn hGeAω
  have hGt2 : ContinuumGtAleph2In MG :=
    continuumGeAlephOmegaIn_implies_continuumGtAleph2In hGeAω
  have hNotC2 : ¬ ContinuumEqAleph2In MG :=
    continuumGeAlephOmegaIn_implies_not_continuumEqAleph2In hGeAω
  have hNotCH : ¬ CHIn MG :=
    continuumGeAlephOmegaIn_implies_not_chIn hGeAω
  have hNotB1 : ¬ BoundingNumberEqAleph1In MG :=
    martinAxiomAleph1In_implies_not_boundingNumberEqAleph1In hMA
  have hNotT1 : ¬ TowerNumberEqAleph1In MG :=
    martinAxiomAleph1In_implies_not_towerNumberEqAleph1In hMA
  have hNotS1 : ¬ SplittingNumberEqAleph1In MG := fun h =>
    hNotT1 (splittingNumberEqAleph1In_implies_towerNumberEqAleph1In h)
  have hNotD1 : ¬ DominatingNumberEqAleph1In MG :=
    martinAxiomAleph1In_implies_not_dominatingNumberEqAleph1In hMA
  have hNotST : ¬ ExistsBinarySouslinTreeIn MG :=
    martinAxiomAleph1In_implies_not_existsBinarySouslinTreeIn hMA
  have hNotClub : ¬ ClubGuessingStarIn MG :=
    martinAxiomAleph1In_implies_not_clubGuessingStarIn hMA
  have hNotDiam : ¬ DiamondIn MG := fun h => hNotCH (diamondIn_implies_chIn h)
  exact ⟨M₀.extend PL hG, hMA, hGt2, hGeAω, hPowGeAω, hNotC2, hNotCH, hNotB1, hNotT1, hNotS1,
    hNotD1, hNotST, hNotClub, hNotDiam⟩

end TopologyByExample.Forcing
