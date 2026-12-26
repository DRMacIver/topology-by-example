/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CoherentTree.Thin
public import TopologyByExample.Forcing.Examples.OCAInternalNSV
public import TopologyByExample.Forcing.Examples.PFADefs

/-!
# `PFA` Implies `OCA(ℵ₁)` and `¬ ExistsNSVTowerIn`

Extracted from `PFAModel` Section 2 to compile in parallel with `PFAModelCore`.

This file was written by Gemini (Google's AI model) and refactored by Antigravity (Google's AI
model) and Claude (Anthropic's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula
/-! ## Section 2: `niceNamePool`, Preservation of `¬ OCASigmaK1HomIn`, and `PFA → OCA(ℵ₁)` -/

section NiceNamePoolAndOCA


/-! ### Part 2B: `collapsePoset` Preserves `¬ OCASigmaK1HomIn` -/

/-- `finSeqs ω` is countable inside any transitive model `M`. -/
private theorem isCountableIn_finSeqs_omega_in {M : Set ZFSet.{u}} [TransitiveModel M] :
    IsCountableIn M (finSeqs ZFSet.omega.{u}) := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h1Reg : IsRegularCardinalIn M (aleph1In M) := isRegularCardinalIn_aleph1In
  have hW1 : ZFSet.omega.{u} ∈ aleph1In M := omega_mem_aleph1In
  have hFS_H : finSeqs ZFSet.omega.{u} ∈ heredCardLtIn M (aleph1In M) :=
    finSeqs_mem_heredCardLtIn aleph1In_mem h1Reg hW1
      (omega_mem_heredCardLtIn aleph1In_mem h1Reg.1 hW1)
  obtain ⟨κ, hκ1, hInj⟩ :=
    exists_mem_hasInjectionIn_of_mem_heredCardLtIn aleph1In_mem h1Reg.1 hFS_H
  exact isCountableIn_of_hasInjectionIn (finSeqs_mem_of_mem hW)
    (TransitiveModel.trans aleph1In_mem hκ1) hInj (isCountableIn_of_mem_aleph1In hκ1)

/-- For any `s ∈ finSeqs ω`, `s ⊆ x` implies `s ⊆ restrict x k` whenever `dom s ⊆ k`. -/
private theorem finSeq_subset_restrict_of_subset {x s m : ZFSet.{u}}
    (hsFunc : ZFSet.IsFunc m ZFSet.omega.{u} s)
    (hsx : s ⊆ x) {k : ZFSet.{u}} (hkm : m ⊆ k) :
    s ⊆ restrict x k := by
  intro z hz
  obtain ⟨j, hjm, v, _, rfl⟩ := ZFSet.mem_prod.mp (hsFunc.1 hz)
  exact pair_mem_restrict.mpr ⟨hsx hz, hkm hjm⟩

/-- `σ`-closed forcing adds no new subsets of a countable set `A ∈ M`. -/
private theorem sigmaClosed_powersetIn_countable_eq (M : CTM.{u})
    (poset : ForcingPoset M.carrier) (hclosed : IsSigmaClosed M.carrier poset)
    {G : Set ZFSet.{u}} (hG : IsGeneric poset G)
    {A : ZFSet.{u}} (hAM : A ∈ M.carrier) (hACnt : IsCountableIn M.carrier A) :
    TransitiveModel.powersetIn (M.extend poset hG).carrier A =
      TransitiveModel.powersetIn M.carrier A := by
  have : TransitiveModel M.carrier := M.model
  let MG := (M.extend poset hG).carrier
  have : TransitiveModel MG := (M.extend poset hG).model
  have hW : ZFSet.omega.{u} ∈ M.carrier := TransitiveModel.omega_mem
  have hAM_MG : A ∈ MG := subset_genericExtension poset hG.one_mem hAM
  have h2M : zfNat.{u} 2 ∈ M.carrier :=
    TransitiveModel.trans hW (zfNat_mem_omega 2)
  have h0_2 : (∅ : ZFSet.{u}) ∈ zfNat.{u} 2 := by
    change zfNat.{u} 0 ∈ zfNat.{u} 2; exact zfNat_mem_iff.mpr (by omega)
  have h1_2 : zfNat.{u} 1 ∈ zfNat.{u} 2 := zfNat_mem_iff.mpr (by omega)
  obtain ⟨e, heM, heInj⟩ := hACnt
  ext S
  rw [TransitiveModel.mem_powersetIn hAM_MG, TransitiveModel.mem_powersetIn hAM]
  refine ⟨fun ⟨hSMG, hSSub⟩ => ⟨?_, hSSub⟩,
    fun ⟨hSM, hSSub⟩ => ⟨subset_genericExtension poset hG.one_mem hSM, hSSub⟩⟩
  have heMG : e ∈ MG := subset_genericExtension poset hG.one_mem heM
  let f := ZFSet.sep (fun pr => ∃ n ∈ ZFSet.omega.{u},
      ((∃ a ∈ S, ZFSet.pair a n ∈ e) ∧ pr = ZFSet.pair n (zfNat.{u} 1)) ∨
      ((∀ a ∈ S, ZFSet.pair a n ∉ e) ∧ pr = ZFSet.pair n ∅))
    (ZFSet.prod ZFSet.omega.{u} (zfNat.{u} 2))
  have hfMG : f ∈ MG := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ n ∈ ρ 1,
          ((∃ a ∈ ρ 2, ZFSet.pair a n ∈ ρ 3) ∧ ρ 0 = ZFSet.pair n (ρ 4)) ∨
          ((∀ a ∈ ρ 2, ZFSet.pair a n ∉ ρ 3) ∧ ρ 0 = ZFSet.pair n (ρ 5))) :=
      PureDelta0.bex 1
        ((((PureDelta0.bex 3 (PureDelta0.pair_mem 0 1 5)).and (PureDelta0.isPair 0 5 1)).or
          ((PureDelta0.ball 3 (PureDelta0.pair_mem 0 1 5).not).and (PureDelta0.isPair 0 6 1))))
    have hD1 := hRaw.toDefinable1 (M := MG)
      [ZFSet.omega.{u}, S, e, zfNat.{u} 1, ∅] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl
        · exact TransitiveModel.omega_mem
        · exact hSMG
        · exact heMG
        · exact TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega 1)
        · exact TransitiveModel.empty_mem MG)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.prod_mem TransitiveModel.omega_mem
        (subset_genericExtension poset hG.one_mem h2M))
  have hfFunc : ZFSet.IsFunc ZFSet.omega.{u} (zfNat.{u} 2) f := by
    refine ⟨ZFSet.sep_subset, fun n hn => ?_⟩
    by_cases hEx : ∃ a ∈ S, ZFSet.pair a n ∈ e
    · refine ⟨zfNat.{u} 1, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hn, h1_2⟩,
        n, hn, Or.inl ⟨hEx, rfl⟩⟩, fun v hv => ?_⟩
      obtain ⟨_, n', _, hOr⟩ := ZFSet.mem_sep.mp hv
      rcases hOr with ⟨_, hpq⟩ | ⟨hNo, hpq⟩
      · exact (ZFSet.pair_inj.mp hpq).2
      · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp hpq
        obtain ⟨a, haS, han⟩ := hEx; exact (hNo a haS han).elim
    · push Not at hEx
      refine ⟨∅, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hn, h0_2⟩,
        n, hn, Or.inr ⟨hEx, rfl⟩⟩, fun v hv => ?_⟩
      obtain ⟨_, n', _, hOr⟩ := ZFSet.mem_sep.mp hv
      rcases hOr with ⟨⟨a, haS, han⟩, hpq⟩ | ⟨_, hpq⟩
      · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp hpq
        exact (hEx a haS han).elim
      · exact (ZFSet.pair_inj.mp hpq).2
  have hfM : f ∈ M.carrier := sigmaClosed_no_new_omega_seq M poset hclosed hG h2M hfMG hfFunc
  have hSEq : S = ZFSet.sep (fun a => ∃ n ∈ ZFSet.omega.{u},
      ZFSet.pair a n ∈ e ∧ ZFSet.pair n (zfNat.{u} 1) ∈ f) A := by
    ext a
    rw [ZFSet.mem_sep]
    constructor
    · intro haS
      have haA : a ∈ A := hSSub haS
      obtain ⟨n, han, _⟩ := heInj.1.2 a haA
      have hnW := (ZFSet.pair_mem_prod.mp (heInj.1.1 han)).2
      exact ⟨haA, n, hnW, han, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hnW, h1_2⟩,
        n, hnW, Or.inl ⟨⟨a, haS, han⟩, rfl⟩⟩⟩
    · rintro ⟨haA, n, hnW, han, hnf⟩
      obtain ⟨_, n', _, hOr⟩ := ZFSet.mem_sep.mp hnf
      rcases hOr with ⟨⟨a', ha'S, ha'n⟩, hpq⟩ | ⟨_, hpq⟩
      · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp hpq
        have haEq : a = a' := heInj.2 a haA a' (hSSub ha'S) n hnW han ha'n
        exact haEq ▸ ha'S
      · have h01 : zfNat.{u} 1 = ∅ := (ZFSet.pair_inj.mp hpq).2
        have h01' : (∅ : ZFSet.{u}) ∈ zfNat.{u} 1 := ZFSet.mem_insert ∅ ∅
        exact (ZFSet.notMem_empty (∅ : ZFSet.{u}) (h01 ▸ h01')).elim
  rw [hSEq]
  have hRawS : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ n ∈ ρ 1, ZFSet.pair (ρ 0) n ∈ ρ 2 ∧ ZFSet.pair n (ρ 4) ∈ ρ 3) :=
    PureDelta0.bex 1 ((PureDelta0.pair_mem 1 0 3).and (PureDelta0.pair_mem 0 5 4))
  have hDS := hRawS.toDefinable1 (M := M.carrier) [ZFSet.omega.{u}, e, f, zfNat.{u} 1]
    (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl
      · exact hW
      · exact heM
      · exact hfM
      · exact TransitiveModel.trans hW (zfNat_mem_omega 1))
  exact TransitiveModel.sep_mem_of_definable (hDS.of_iff fun _ _ => by
    simp only [envCons_zero, envCons_succ, envOfList,
      List.getD_cons_zero, List.getD_cons_succ]) hAM

/-- Helper: extract the `ω`-sequence of prefix trees `T ∈ M` coding a cover `C ∈ M[G]`. -/
private theorem sigmaClosed_prefixTrees_mem (M : CTM.{u})
    (poset : ForcingPoset M.carrier) (hclosed : IsSigmaClosed M.carrier poset)
    {G : Set ZFSet.{u}} (hG : IsGeneric poset G)
    {X C : ZFSet.{u}} (hXM : X ∈ M.carrier)
    (hCMG : C ∈ (M.extend poset hG).carrier)
    (hCFunc : ZFSet.IsFunc ZFSet.omega.{u}
      (TransitiveModel.powersetIn (M.extend poset hG).carrier X) C) :
    ∃ T ∈ M.carrier,
      ZFSet.IsFunc ZFSet.omega.{u}
        (TransitiveModel.powersetIn M.carrier (finSeqs ZFSet.omega.{u})) T ∧
      ∀ n ∈ ZFSet.omega.{u}, ∀ s ∈ finSeqs ZFSet.omega.{u},
        s ∈ apply T n ↔ ∃ x ∈ apply C n, s ⊆ x := by
  have : TransitiveModel M.carrier := M.model
  let MG := (M.extend poset hG).carrier
  have : TransitiveModel MG := (M.extend poset hG).model
  have hW : ZFSet.omega.{u} ∈ M.carrier := TransitiveModel.omega_mem
  have hFSW_M : finSeqs ZFSet.omega.{u} ∈ M.carrier := finSeqs_mem_of_mem hW
  have hPowFSEq : TransitiveModel.powersetIn MG (finSeqs ZFSet.omega.{u}) =
      TransitiveModel.powersetIn M.carrier (finSeqs ZFSet.omega.{u}) :=
    sigmaClosed_powersetIn_countable_eq M poset hclosed hG hFSW_M isCountableIn_finSeqs_omega_in
  have hPowFSM : TransitiveModel.powersetIn M.carrier (finSeqs ZFSet.omega.{u}) ∈ M.carrier :=
    TransitiveModel.powersetIn_mem hFSW_M
  have hFSW_MG : finSeqs ZFSet.omega.{u} ∈ MG := subset_genericExtension poset hG.one_mem hFSW_M
  have hPowFSMG : TransitiveModel.powersetIn MG (finSeqs ZFSet.omega.{u}) ∈ MG :=
    TransitiveModel.powersetIn_mem hFSW_MG
  let T := ZFSet.sep (fun pr => ∃ n ∈ ZFSet.omega.{u},
      ∃ t ∈ TransitiveModel.powersetIn MG (finSeqs ZFSet.omega.{u}),
      pr = ZFSet.pair n t ∧
      (∀ s ∈ t, s ∈ finSeqs ZFSet.omega.{u} ∧
        ∃ A ∈ ran C, ZFSet.pair n A ∈ C ∧ ∃ x ∈ A, s ⊆ x) ∧
      (∀ s ∈ finSeqs ZFSet.omega.{u},
        (∃ A ∈ ran C, ZFSet.pair n A ∈ C ∧ ∃ x ∈ A, s ⊆ x) → s ∈ t))
    (ZFSet.prod ZFSet.omega.{u} (TransitiveModel.powersetIn MG (finSeqs ZFSet.omega.{u})))
  have hTMG : T ∈ MG := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ n ∈ ρ 1, ∃ t ∈ ρ 2, ρ 0 = ZFSet.pair n t ∧
          (∀ s ∈ t, s ∈ ρ 3 ∧ ∃ A ∈ ran (ρ 4), ZFSet.pair n A ∈ ρ 4 ∧ ∃ x ∈ A, s ⊆ x) ∧
          (∀ s ∈ ρ 3, (∃ A ∈ ran (ρ 4), ZFSet.pair n A ∈ ρ 4 ∧ ∃ x ∈ A, s ⊆ x) → s ∈ t)) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        ((PureDelta0.ball 0 ((PureDelta0.mem 0 6).and
          (PureDelta0.bex_ran 7 ((PureDelta0.pair_mem 3 0 8).and
            (PureDelta0.bex 0 (PureDelta0.subset 2 0)))))).and
         (PureDelta0.ball 5 ((PureDelta0.bex_ran 7 ((PureDelta0.pair_mem 3 0 8).and
           (PureDelta0.bex 0 (PureDelta0.subset 2 0)))).imp (PureDelta0.mem 0 1))))))
    have hD1 := hRaw.toDefinable1 (M := MG)
      [ZFSet.omega.{u}, TransitiveModel.powersetIn MG (finSeqs ZFSet.omega.{u}),
        finSeqs ZFSet.omega.{u}, C] (fun z hz => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl | rfl | rfl
          · exact TransitiveModel.omega_mem
          · exact hPowFSMG
          · exact hFSW_MG
          · exact hCMG)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.prod_mem TransitiveModel.omega_mem hPowFSMG)
  have hTFuncMG : ZFSet.IsFunc ZFSet.omega.{u}
      (TransitiveModel.powersetIn MG (finSeqs ZFSet.omega.{u})) T := by
    refine ⟨ZFSet.sep_subset, fun n hn => ?_⟩
    obtain ⟨A, hnA, _⟩ := hCFunc.2 n hn
    have hAMG : A ∈ MG := TransitiveModel.trans (TransitiveModel.powersetIn_mem
      (subset_genericExtension poset hG.one_mem hXM)) (ZFSet.pair_mem_prod.mp (hCFunc.1 hnA)).2
    let tn := ZFSet.sep (fun s => ∃ x ∈ A, s ⊆ x) (finSeqs ZFSet.omega.{u})
    have htnMG : tn ∈ MG := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ∃ x ∈ ρ 1, ρ 0 ⊆ x) :=
        PureDelta0.bex 1 (PureDelta0.subset 1 0)
      have hD := hRaw.toDefinable1 (M := MG) [A] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz; exact hz ▸ hAMG)
      exact TransitiveModel.sep_mem_of_definable (hD.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero]) hFSW_MG
    have htnPow : tn ∈ TransitiveModel.powersetIn MG (finSeqs ZFSet.omega.{u}) :=
      (TransitiveModel.mem_powersetIn hFSW_MG).mpr ⟨htnMG, ZFSet.sep_subset⟩
    have hWitIff : ∀ s, (∃ A' ∈ ran C, ZFSet.pair n A' ∈ C ∧ ∃ x ∈ A', s ⊆ x) ↔
        ∃ x ∈ A, s ⊆ x := fun s =>
      ⟨fun ⟨A', _, hnA', h⟩ => ((isFunction_of_isFunc hCFunc).2 n A' A hnA' hnA) ▸ h,
       fun h => ⟨A, mem_ran.mpr ⟨n, hnA⟩, hnA, h⟩⟩
    refine ⟨tn, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hn, htnPow⟩, n, hn, tn, htnPow, rfl,
      fun s hs => let ⟨hsFS, hEx⟩ := ZFSet.mem_sep.mp hs; ⟨hsFS, (hWitIff s).mpr hEx⟩,
      fun s hsFS hEx => ZFSet.mem_sep.mpr ⟨hsFS, (hWitIff s).mp hEx⟩⟩, fun t' ht' => ?_⟩
    obtain ⟨_, n', _, _, _, hpq, h1, h2⟩ := ZFSet.mem_sep.mp ht'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq
    ext s; rw [ZFSet.mem_sep]
    exact ⟨fun hs => let ⟨hsFS, hEx⟩ := h1 s hs; ⟨hsFS, (hWitIff s).mp hEx⟩,
      fun ⟨hsFS, hEx⟩ => h2 s hsFS ((hWitIff s).mpr hEx)⟩
  have hTFuncM : ZFSet.IsFunc ZFSet.omega.{u}
      (TransitiveModel.powersetIn M.carrier (finSeqs ZFSet.omega.{u})) T :=
    hPowFSEq ▸ hTFuncMG
  have hTM : T ∈ M.carrier := sigmaClosed_no_new_omega_seq M poset hclosed hG hPowFSM hTMG hTFuncM
  refine ⟨T, hTM, hTFuncM, fun n hn s hsFS => ?_⟩
  have hpr := pair_apply_mem (isFunction_of_isFunc hTFuncMG) ((dom_eq_of_isFunc hTFuncMG).symm ▸ hn)
  obtain ⟨_, n', _, _, _, hpq, h1, h2⟩ := ZFSet.mem_sep.mp hpr
  obtain ⟨rfl, htEq⟩ := ZFSet.pair_inj.mp hpq
  constructor
  · intro hs
    obtain ⟨A, _, hnA, x, hxA, hsx⟩ := (h1 s (htEq ▸ hs)).2
    exact ⟨x, (apply_eq_of_mem (isFunction_of_isFunc hCFunc) hnA).symm ▸ hxA, hsx⟩
  · rintro ⟨x, hxC, hsx⟩
    have hCpr := pair_apply_mem (isFunction_of_isFunc hCFunc) ((dom_eq_of_isFunc hCFunc).symm ▸ hn)
    exact htEq.symm ▸ h2 s hsFS ⟨apply C n, mem_ran.mpr ⟨n, hCpr⟩, hCpr, x, hxC, hsx⟩

/-- `σ`-closed forcing preserves `¬ OCASigmaK1HomIn` (because the closure of a `K₁`-homogeneous
set is `K₁`-homogeneous and coded by a tree in `𝒫(ω^{<ω})`). -/
theorem sigmaClosed_preserves_not_ocaSigmaK1HomIn (M : CTM.{u})
    (poset : ForcingPoset M.carrier) (hclosed : IsSigmaClosed M.carrier poset)
    {G : Set ZFSet.{u}} (hG : IsGeneric poset G)
    {X B : ZFSet.{u}} (hXM : X ∈ M.carrier)
    (hXSub : X ⊆ TransitiveModel.funsIn M.carrier ZFSet.omega.{u} ZFSet.omega.{u})
    (hNot : ¬ OCASigmaK1HomIn M.carrier X B) :
    ¬ OCASigmaK1HomIn (M.extend poset hG).carrier X B := by
  have : TransitiveModel M.carrier := M.model
  have : TransitiveModel (M.extend poset hG).carrier := (M.extend poset hG).model
  have hW : ZFSet.omega.{u} ∈ M.carrier := TransitiveModel.omega_mem
  have hFSW_M : finSeqs ZFSet.omega.{u} ∈ M.carrier := finSeqs_mem_of_mem hW
  intro ⟨C, hCMG, hCFunc, hCov, hHom⟩
  obtain ⟨T, hTM, hTFuncM, hTApp⟩ := sigmaClosed_prefixTrees_mem M poset hclosed hG hXM hCMG hCFunc
  -- Build `C' : ω → 𝒫^M(X)` in `M` by `C'(n) = { x ∈ X | ∀ s ∈ finSeqs ω, s ⊆ x → s ∈ apply T n }`.
  have hPowXM : TransitiveModel.powersetIn M.carrier X ∈ M.carrier :=
    TransitiveModel.powersetIn_mem hXM
  let C' := ZFSet.sep (fun pr => ∃ n ∈ ZFSet.omega.{u},
      ∃ D ∈ TransitiveModel.powersetIn M.carrier X, pr = ZFSet.pair n D ∧
      (∀ x ∈ D, x ∈ X ∧ ∀ s ∈ finSeqs ZFSet.omega.{u}, s ⊆ x →
        ∃ t ∈ ran T, ZFSet.pair n t ∈ T ∧ s ∈ t) ∧
      (∀ x ∈ X, (∀ s ∈ finSeqs ZFSet.omega.{u}, s ⊆ x →
        ∃ t ∈ ran T, ZFSet.pair n t ∈ T ∧ s ∈ t) → x ∈ D))
    (ZFSet.prod ZFSet.omega.{u} (TransitiveModel.powersetIn M.carrier X))
  have hC'M : C' ∈ M.carrier := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ n ∈ ρ 1, ∃ D ∈ ρ 2, ρ 0 = ZFSet.pair n D ∧
          (∀ x ∈ D, x ∈ ρ 3 ∧ ∀ s ∈ ρ 4, s ⊆ x →
            ∃ t ∈ ran (ρ 5), ZFSet.pair n t ∈ ρ 5 ∧ s ∈ t) ∧
          (∀ x ∈ ρ 3, (∀ s ∈ ρ 4, s ⊆ x →
            ∃ t ∈ ran (ρ 5), ZFSet.pair n t ∈ ρ 5 ∧ s ∈ t) → x ∈ D)) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        ((PureDelta0.ball 0 ((PureDelta0.mem 0 6).and
          (PureDelta0.ball 7 ((PureDelta0.subset 0 1).imp
            (PureDelta0.bex_ran 9 ((PureDelta0.pair_mem 4 0 10).and (PureDelta0.mem 1 0))))))).and
         (PureDelta0.ball 5 ((PureDelta0.ball 7 ((PureDelta0.subset 0 1).imp
            (PureDelta0.bex_ran 9 ((PureDelta0.pair_mem 4 0 10).and (PureDelta0.mem 1 0))))).imp
          (PureDelta0.mem 0 1))))))
    have hD1 := hRaw.toDefinable1 (M := M.carrier)
      [ZFSet.omega.{u}, TransitiveModel.powersetIn M.carrier X, X,
        finSeqs ZFSet.omega.{u}, T] (fun z hz => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl | rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.prod_mem hW hPowXM)
  have hC'Func : ZFSet.IsFunc ZFSet.omega.{u} (TransitiveModel.powersetIn M.carrier X) C' := by
    refine ⟨ZFSet.sep_subset, fun n hn => ?_⟩
    have htnM : apply T n ∈ M.carrier := apply_mem hTM (TransitiveModel.trans hW hn)
    have hTpr := pair_apply_mem (isFunction_of_isFunc hTFuncM)
      ((dom_eq_of_isFunc hTFuncM).symm ▸ hn)
    let Dn := ZFSet.sep (fun x => ∀ s ∈ finSeqs ZFSet.omega.{u}, s ⊆ x → s ∈ apply T n) X
    have hDnM : Dn ∈ M.carrier := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∀ s ∈ ρ 1, s ⊆ ρ 0 → s ∈ ρ 2) :=
        PureDelta0.ball 1 ((PureDelta0.subset 0 1).imp (PureDelta0.mem 0 3))
      have hD := hRaw.toDefinable1 (M := M.carrier) [finSeqs ZFSet.omega.{u}, apply T n]
        (fun z hz => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl <;> assumption)
      exact TransitiveModel.sep_mem_of_definable (hD.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList,
          List.getD_cons_zero, List.getD_cons_succ]) hXM
    have hDnPow : Dn ∈ TransitiveModel.powersetIn M.carrier X :=
      (TransitiveModel.mem_powersetIn hXM).mpr ⟨hDnM, ZFSet.sep_subset⟩
    have hIffT : ∀ s, (∃ t ∈ ran T, ZFSet.pair n t ∈ T ∧ s ∈ t) ↔ s ∈ apply T n := fun s =>
      ⟨fun ⟨t, _, hnt, hst⟩ => (apply_eq_of_mem (isFunction_of_isFunc hTFuncM) hnt) ▸ hst,
       fun hs => ⟨apply T n, mem_ran.mpr ⟨n, hTpr⟩, hTpr, hs⟩⟩
    refine ⟨Dn, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hn, hDnPow⟩, n, hn, Dn, hDnPow, rfl,
      fun x hx => let ⟨hxX, hCl⟩ := ZFSet.mem_sep.mp hx
        ⟨hxX, fun s hs hsx => (hIffT s).mpr (hCl s hs hsx)⟩,
      fun x hxX hCl => ZFSet.mem_sep.mpr ⟨hxX, fun s hs hsx => (hIffT s).mp (hCl s hs hsx)⟩⟩,
      fun D' hD' => ?_⟩
    obtain ⟨_, n', _, _, _, hpq, h1, h2⟩ := ZFSet.mem_sep.mp hD'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq
    ext x; rw [ZFSet.mem_sep]
    exact ⟨fun hx => let ⟨hxX, hCl⟩ := h1 x hx; ⟨hxX, fun s hs hsx => (hIffT s).mp (hCl s hs hsx)⟩,
      fun ⟨hxX, hCl⟩ => h2 x hxX fun s hs hsx => (hIffT s).mpr (hCl s hs hsx)⟩
  have hC'App : ∀ n ∈ ZFSet.omega.{u}, ∀ x,
      x ∈ apply C' n ↔ x ∈ X ∧ ∀ s ∈ finSeqs ZFSet.omega.{u}, s ⊆ x → s ∈ apply T n := by
    intro n hn x
    have hpr := pair_apply_mem (isFunction_of_isFunc hC'Func) ((dom_eq_of_isFunc hC'Func).symm ▸ hn)
    obtain ⟨_, n', _, _, _, hpq, h1, h2⟩ := ZFSet.mem_sep.mp hpr
    obtain ⟨rfl, hDEq⟩ := ZFSet.pair_inj.mp hpq
    have hTpr := pair_apply_mem (isFunction_of_isFunc hTFuncM)
      ((dom_eq_of_isFunc hTFuncM).symm ▸ hn)
    constructor
    · intro hx
      obtain ⟨hxX, hCl⟩ := h1 x (hDEq ▸ hx)
      refine ⟨hxX, fun s hs hsx => ?_⟩
      obtain ⟨t, _, hnt, hst⟩ := hCl s hs hsx
      exact (apply_eq_of_mem (isFunction_of_isFunc hTFuncM) hnt) ▸ hst
    · rintro ⟨hxX, hCl⟩
      exact hDEq.symm ▸ h2 x hxX fun s hs hsx =>
        ⟨apply T n, mem_ran.mpr ⟨n, hTpr⟩, hTpr, hCl s hs hsx⟩
  -- Apply `hNot` to `C'`!
  refine hNot ⟨C', hC'M, hC'Func, fun x hxX => ?_, fun n hn x hx y hy hxy hOpen => ?_⟩
  · obtain ⟨n, hn, hxC⟩ := hCov x hxX
    exact ⟨n, hn, (hC'App n hn x).mpr
      ⟨hxX, fun s hsFS hsx => (hTApp n hn s hsFS).mpr ⟨x, hxC, hsx⟩⟩⟩
  · obtain ⟨hxX, hxCl⟩ := (hC'App n hn x).mp hx
    obtain ⟨hyX, hyCl⟩ := (hC'App n hn y).mp hy
    have hxFunc := ((TransitiveModel.mem_funsIn hW hW).mp (hXSub hxX)).2
    have hyFunc := ((TransitiveModel.mem_funsIn hW hW).mp (hXSub hyX)).2
    obtain ⟨s, hsFS, t, htFS, hstB, hsx, hty⟩ := hOpen
    obtain ⟨ms, hmsW, hsFunc⟩ := mem_finSeqs.mp hsFS
    obtain ⟨mt, hmtW, htFunc⟩ := mem_finSeqs.mp htFS
    -- Find `k ∈ ω` with `apply x k ≠ apply y k`.
    have hDiff : ∃ k ∈ ZFSet.omega.{u}, apply x k ≠ apply y k := by
      by_contra hAll; push Not at hAll
      apply hxy; ext z; constructor
      · intro hz
        obtain ⟨k, hkW, v, _, rfl⟩ := ZFSet.mem_prod.mp (hxFunc.1 hz)
        have hv : v = apply x k := (apply_eq_of_mem (isFunction_of_isFunc hxFunc) hz).symm
        rw [hv, hAll k hkW]
        exact pair_apply_mem (isFunction_of_isFunc hyFunc) ((dom_eq_of_isFunc hyFunc).symm ▸ hkW)
      · intro hz
        obtain ⟨k, hkW, v, _, rfl⟩ := ZFSet.mem_prod.mp (hyFunc.1 hz)
        have hv : v = apply y k := (apply_eq_of_mem (isFunction_of_isFunc hyFunc) hz).symm
        rw [hv, ← hAll k hkW]
        exact pair_apply_mem (isFunction_of_isFunc hxFunc) ((dom_eq_of_isFunc hxFunc).symm ▸ hkW)
    obtain ⟨k, hkW, hkNe⟩ := hDiff
    obtain ⟨ns, rfl⟩ := mem_omega_iff.mp hmsW
    obtain ⟨nt, rfl⟩ := mem_omega_iff.mp hmtW
    obtain ⟨nk, rfl⟩ := mem_omega_iff.mp hkW
    let N := max (max ns nt) (nk + 1)
    have hNW : zfNat.{u} N ∈ ZFSet.omega.{u} := zfNat_mem_omega N
    have hnsN : zfNat.{u} ns ⊆ zfNat.{u} N := fun z hz => by
      obtain ⟨j, rfl⟩ := mem_omega_iff.mp
        (isOrdinal_omega.isTransitive.mem_trans hz (zfNat_mem_omega ns))
      exact zfNat_mem_iff.mpr (by have := zfNat_mem_iff.mp hz; omega)
    have hntN : zfNat.{u} nt ⊆ zfNat.{u} N := fun z hz => by
      obtain ⟨j, rfl⟩ := mem_omega_iff.mp
        (isOrdinal_omega.isTransitive.mem_trans hz (zfNat_mem_omega nt))
      exact zfNat_mem_iff.mpr (by have := zfNat_mem_iff.mp hz; omega)
    have hnkN : zfNat.{u} nk ∈ zfNat.{u} N := zfNat_mem_iff.mpr (by omega)
    let s' := restrict x (zfNat.{u} N)
    let t' := restrict y (zfNat.{u} N)
    have hs'FS : s' ∈ finSeqs ZFSet.omega.{u} := mem_finSeqs.mpr ⟨zfNat N, hNW,
      ⟨fun z hz => by
         obtain ⟨hzx, j, hjN, v, rfl⟩ := mem_restrict.mp hz
         exact ZFSet.pair_mem_prod.mpr ⟨hjN, (ZFSet.pair_mem_prod.mp (hxFunc.1 hzx)).2⟩,
       fun j hjN => by
         obtain ⟨v, hjv, hu⟩ := hxFunc.2 j (isOrdinal_omega.isTransitive.mem_trans hjN hNW)
         exact ⟨v, pair_mem_restrict.mpr ⟨hjv, hjN⟩,
           fun v' hv' => hu v' (pair_mem_restrict.mp hv').1⟩⟩⟩
    have ht'FS : t' ∈ finSeqs ZFSet.omega.{u} := mem_finSeqs.mpr ⟨zfNat N, hNW,
      ⟨fun z hz => by
         obtain ⟨hzy, j, hjN, v, rfl⟩ := mem_restrict.mp hz
         exact ZFSet.pair_mem_prod.mpr ⟨hjN, (ZFSet.pair_mem_prod.mp (hyFunc.1 hzy)).2⟩,
       fun j hjN => by
         obtain ⟨v, hjv, hu⟩ := hyFunc.2 j (isOrdinal_omega.isTransitive.mem_trans hjN hNW)
         exact ⟨v, pair_mem_restrict.mpr ⟨hjv, hjN⟩,
           fun v' hv' => hu v' (pair_mem_restrict.mp hv').1⟩⟩⟩
    have hs'Sub : s' ⊆ x := fun z hz => (mem_restrict.mp hz).1
    have ht'Sub : t' ⊆ y := fun z hz => (mem_restrict.mp hz).1
    obtain ⟨x', hx'C, hs'x'⟩ := (hTApp n hn s' hs'FS).mp (hxCl s' hs'FS hs'Sub)
    obtain ⟨y', hy'C, ht'y'⟩ := (hTApp n hn t' ht'FS).mp (hyCl t' ht'FS ht'Sub)
    have hx'Ne : x' ≠ y' := by
      intro hEq; subst hEq
      have h1 : ZFSet.pair (zfNat.{u} nk) (apply x (zfNat.{u} nk)) ∈ x' :=
        hs'x' (pair_mem_restrict.mpr ⟨pair_apply_mem (isFunction_of_isFunc hxFunc)
          ((dom_eq_of_isFunc hxFunc).symm ▸ zfNat_mem_omega nk), hnkN⟩)
      have h2 : ZFSet.pair (zfNat.{u} nk) (apply y (zfNat.{u} nk)) ∈ x' :=
        ht'y' (pair_mem_restrict.mpr ⟨pair_apply_mem (isFunction_of_isFunc hyFunc)
          ((dom_eq_of_isFunc hyFunc).symm ▸ zfNat_mem_omega nk), hnkN⟩)
      have hx'X : x' ∈ X :=
        ((TransitiveModel.mem_powersetIn (M := (M.extend poset hG).carrier)
          (subset_genericExtension poset hG.one_mem hXM)).mp
          (apply_mem_codomain hCFunc hn)).2 hx'C
      have hx'Fn := isFunction_of_isFunc ((TransitiveModel.mem_funsIn hW hW).mp (hXSub hx'X)).2
      exact hkNe (hx'Fn.2 _ _ _ h1 h2)
    have hss' : s ⊆ s' := finSeq_subset_restrict_of_subset hsFunc hsx hnsN
    have htt' : t ⊆ t' := finSeq_subset_restrict_of_subset htFunc hty hntN
    exact hHom n hn x' hx'C y' hy'C hx'Ne
      ⟨s, hsFS, t, htFS, hstB, fun _ hz => hs'x' (hss' hz), fun _ hz => ht'y' (htt' hz)⟩

/-! ### Part 2C: Pure-`CH` CCC Forcing Poset for `OCA(ℵ₁)` via `H(θ)` Elementary Submodels -/

/-- Under `CH`, if `|X| ≤ ℵ₁` then `|cntSubsetsIn M (finSeqs X)| ≤ ℵ₁`. -/
private theorem oca_ch_finSeqs_cntSubsets_inj {M : Set ZFSet.{u}} [TransitiveModel M]
    (hCH : CHIn M) {X : ZFSet.{u}} (hXM : X ∈ M) (hXInj : HasInjectionIn M X (aleph1In M)) :
    HasInjectionIn M (cntSubsetsIn M (finSeqs X)) (aleph1In M) := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have hFSM : finSeqs X ∈ M := finSeqs_mem_of_mem hXM
  have hWInj1 : HasInjectionIn M ZFSet.omega.{u} (aleph1In M) :=
    hasInjectionIn_of_subset hW (fun _ hz => isOrdinal_aleph1In.isTransitive.mem_trans hz
      omega_mem_aleph1In)
  have hWXInj : HasInjectionIn M (ZFSet.prod ZFSet.omega.{u} X) (aleph1In M) :=
    hasInjectionIn_trans (TransitiveModel.prod_mem hW hXM)
      (TransitiveModel.prod_mem h1M h1M) h1M
      (hasInjectionIn_prod_map hW hXM h1M h1M hWInj1 hXInj)
      (hasInjectionIn_card_prod_self h1M isRegularCardinalIn_aleph1In.1
        (fun _ hz => isOrdinal_aleph1In.isTransitive.mem_trans hz omega_mem_aleph1In))
  have hFSSub : finSeqs X ⊆ cntSubsetsIn M (ZFSet.prod ZFSet.omega.{u} X) := by
    intro s hs
    have hsM : s ∈ M := TransitiveModel.trans hFSM hs
    obtain ⟨m, hmW, hsFunc⟩ := mem_finSeqs.mp hs
    have hsSub : s ⊆ ZFSet.prod ZFSet.omega.{u} X := fun z hz => by
      obtain ⟨j, hjm, v, hvX, rfl⟩ := ZFSet.mem_prod.mp (hsFunc.1 hz)
      exact ZFSet.pair_mem_prod.mpr ⟨isOrdinal_omega.isTransitive.mem_trans hjm hmW, hvX⟩
    have hsCnt : IsCountableIn M s := by
      let proj := ZFSet.sep (fun pr => ∃ j ∈ m, ∃ v ∈ X,
          ZFSet.pair j v ∈ s ∧ pr = ZFSet.pair (ZFSet.pair j v) j) (ZFSet.prod s ZFSet.omega.{u})
      have hmM := TransitiveModel.trans hW hmW
      have hprojM : proj ∈ M := by
        have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
            ∃ j ∈ ρ 1, ∃ v ∈ ρ 2, ZFSet.pair j v ∈ ρ 3 ∧
              ∃ u ∈ ρ 3, u = ZFSet.pair j v ∧ ρ 0 = ZFSet.pair u j) :=
          PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.pair_mem 1 0 5).and
            (PureDelta0.bex 5 ((PureDelta0.isPair 2 1 0).and (PureDelta0.isPair 0 2 3)))))
        have hD := hRaw.toDefinable1 (M := M) [m, X, s] (fun z hz => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl | rfl <;> assumption)
        exact TransitiveModel.sep_mem_of_definable (hD.of_iff fun ρ _ => by
          simp only [envCons_zero, envCons_succ, envOfList,
            List.getD_cons_zero, List.getD_cons_succ]
          exact exists_congr fun j => and_congr_right fun _ =>
            exists_congr fun v => and_congr_right fun _ => and_congr_right fun hjv =>
              ⟨fun ⟨u, _, hu, hp⟩ => hu ▸ hp, fun hp => ⟨ZFSet.pair j v, hjv, rfl, hp⟩⟩)
          (TransitiveModel.prod_mem hsM hW)
      refine ⟨proj, hprojM, ⟨ZFSet.sep_subset, fun z hz => ?_⟩, fun z₁ _ z₂ _ j _ h1 h2 => ?_⟩
      · obtain ⟨j, hjm, v, hvX, rfl⟩ := ZFSet.mem_prod.mp (hsFunc.1 hz)
        refine ⟨j, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
            ⟨hz, isOrdinal_omega.isTransitive.mem_trans hjm hmW⟩, j, hjm, v, hvX, hz, rfl⟩,
          fun j' hj' => ?_⟩
        obtain ⟨_, j₁, _, v₁, _, _, hpq⟩ := ZFSet.mem_sep.mp hj'
        obtain ⟨hEq1, hEq2⟩ := ZFSet.pair_inj.mp hpq
        exact hEq2.trans (ZFSet.pair_inj.mp hEq1).1.symm
      · obtain ⟨_, j₁, _, v₁, _, hz1, hpq1⟩ := ZFSet.mem_sep.mp h1
        obtain ⟨_, j₂, _, v₂, _, hz2, hpq2⟩ := ZFSet.mem_sep.mp h2
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq1
        obtain ⟨rfl, hjj⟩ := ZFSet.pair_inj.mp hpq2
        subst hjj
        have hvEq : v₁ = v₂ := (isFunction_of_isFunc hsFunc).2 j v₁ v₂ hz1 hz2
        rw [hvEq]
    exact (mem_cntSubsetsIn (TransitiveModel.prod_mem hW hXM)).mpr ⟨hsM, hsSub, hsCnt⟩
  have hFSInj : HasInjectionIn M (finSeqs X) (aleph1In M) :=
    hasInjectionIn_trans hFSM (cntSubsetsIn_mem (TransitiveModel.prod_mem hW hXM)) h1M
      (hasInjectionIn_of_subset hFSM hFSSub)
      (oca_ch_cntSubsets_inj hCH (TransitiveModel.prod_mem hW hXM) hWXInj)
  exact oca_ch_cntSubsets_inj hCH hFSM hFSInj

/-- Helper: under `¬ OCASigmaK1HomIn M X B`, any countable family `N` of `K₁`-hom subsets of `X`
together with a countable subset `S ⊆ X` fails to cover `X`. -/
private theorem oca_exists_outside_model_and_countable {M : Set ZFSet.{u}} [TransitiveModel M]
    {X B N S : ZFSet.{u}} (hXM : X ∈ M) (hBM : B ∈ M) (hNM : N ∈ M) (hNCnt : IsCountableIn M N)
    (hSM : S ∈ M) (hSCnt : IsCountableIn M S)
    (hNot : ¬ OCASigmaK1HomIn M X B) :
    ∃ x ∈ X, x ∉ S ∧
      ∀ A ∈ N, A ⊆ X → (∀ u ∈ A, ∀ v ∈ A, u ≠ v → ¬ OCAOpenPair B u v) → x ∉ A := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hFSW : finSeqs ZFSet.omega.{u} ∈ M := finSeqs_mem_of_mem hW
  have hPowXM : TransitiveModel.powersetIn M X ∈ M := TransitiveModel.powersetIn_mem hXM
  by_contra hAll; push Not at hAll
  let F₁ := ZFSet.sep (fun A => A ⊆ X ∧ ∀ u ∈ A, ∀ v ∈ A, u ≠ v → ¬ OCAOpenPair B u v) N
  have hF₁M : F₁ ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ρ 0 ⊆ ρ 1 ∧ ∀ u ∈ ρ 0, ∀ v ∈ ρ 0, u ≠ v →
          ¬ (∃ s ∈ ρ 2, ∃ t ∈ ρ 2, ZFSet.pair s t ∈ ρ 3 ∧ s ⊆ u ∧ t ⊆ v)) :=
      (PureDelta0.subset 0 1).and (PureDelta0.ball 0 (PureDelta0.ball 1
        ((PureDelta0.eq 1 0).not.imp
          (PureDelta0.bex 4 (PureDelta0.bex 5 ((PureDelta0.pair_mem 1 0 7).and
            ((PureDelta0.subset 1 3).and (PureDelta0.subset 0 2))))).not)))
    have hD := hRaw.toDefinable1 (M := M) [X, finSeqs ZFSet.omega.{u}, B] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ, OCAOpenPair]) hNM
  let F₂ := ZFSet.sep (fun A => ∃ s ∈ S, A = {s}) (TransitiveModel.powersetIn M X)
  have hF₂M : F₂ ∈ M := by
    have hRaw2 : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ s ∈ ρ 1, s ∈ ρ 0 ∧ ∀ z ∈ ρ 0, z = s) :=
      PureDelta0.bex 1 ((PureDelta0.mem 0 1).and (PureDelta0.ball 1 (PureDelta0.eq 0 1)))
    have hD := hRaw2.toDefinable1 (M := M) [S] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz; exact hz ▸ hSM)
    exact TransitiveModel.sep_mem_of_definable (hD.of_iff fun ρ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero]
      exact exists_congr fun s => and_congr_right fun _ =>
        ⟨fun ⟨hs, hall⟩ => ZFSet.ext fun z => by
           rw [ZFSet.mem_singleton]; exact ⟨hall z, fun h => h ▸ hs⟩,
         fun h => h ▸ ⟨ZFSet.mem_singleton.mpr rfl, fun z hz => ZFSet.mem_singleton.mp hz⟩⟩)
      hPowXM
  have hF₁Cnt : IsCountableIn M F₁ := isCountableIn_of_subset hF₁M hNM ZFSet.sep_subset hNCnt
  have hF₂Cnt : IsCountableIn M F₂ := by
    let g := ZFSet.sep (fun pr => ∃ A ∈ F₂, ∃ s ∈ S, s ∈ A ∧ pr = ZFSet.pair A s)
      (ZFSet.prod F₂ S)
    have hgM : g ∈ M := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ A ∈ ρ 1, ∃ s ∈ ρ 2, s ∈ A ∧ ρ 0 = ZFSet.pair A s) :=
        PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.mem 0 1).and (PureDelta0.isPair 1 0 2)))
      have hD := hRaw.toDefinable1 (M := M) [F₂, S] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl <;> assumption)
      exact TransitiveModel.sep_mem_of_definable (hD.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList,
          List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem hF₂M hSM)
    refine isCountableIn_of_hasInjectionIn hF₂M hSM ⟨g, hgM, ⟨ZFSet.sep_subset, fun A hA => ?_⟩,
      fun A₁ hA₁ A₂ hA₂ s _ h1 h2 => ?_⟩ hSCnt
    · obtain ⟨_, s, hsS, rfl⟩ := ZFSet.mem_sep.mp hA
      refine ⟨s, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hA, hsS⟩, {s}, hA, s, hsS,
        ZFSet.mem_singleton.mpr rfl, rfl⟩, fun s' hs' => ?_⟩
      obtain ⟨_, _, _, s₁, _, hs₁, hpq⟩ := ZFSet.mem_sep.mp hs'
      obtain ⟨hEq1, hEq2⟩ := ZFSet.pair_inj.mp hpq
      exact hEq2.trans (ZFSet.mem_singleton.mp (hEq1 ▸ hs₁))
    · obtain ⟨_, _, _, s₁, _, hs₁, hpq1⟩ := ZFSet.mem_sep.mp h1
      obtain ⟨_, _, _, s₂, _, hs₂, hpq2⟩ := ZFSet.mem_sep.mp h2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq1
      obtain ⟨rfl, hss⟩ := ZFSet.pair_inj.mp hpq2
      subst hss
      obtain ⟨_, a₁, _, hA1⟩ := ZFSet.mem_sep.mp hA₁
      obtain ⟨_, a₂, _, hA2⟩ := ZFSet.mem_sep.mp hA₂
      have h1' : s = a₁ := ZFSet.mem_singleton.mp (hA1 ▸ hs₁)
      have h2' : s = a₂ := ZFSet.mem_singleton.mp (hA2 ▸ hs₂)
      rw [hA1, hA2, ← h1', ← h2']
  let F := insert ∅ (F₁ ∪ F₂)
  have hFM : F ∈ M := TransitiveModel.insert_mem (TransitiveModel.empty_mem M)
    (TransitiveModel.union_mem hF₁M hF₂M)
  have hFCnt : IsCountableIn M F :=
    isCountableIn_insert (TransitiveModel.empty_mem M) (TransitiveModel.union_mem hF₁M hF₂M)
      (isCountableIn_union hF₁M hF₂M hF₁Cnt hF₂Cnt)
  obtain ⟨C, hCM, hCFunc, hCSurj⟩ :=
    hasSurjectionIn_of_hasInjectionIn hFM hW (ZFSet.mem_insert (∅ : ZFSet.{u}) _) hFCnt
  have hFSubPow : F ⊆ TransitiveModel.powersetIn M X := by
    intro A hAF
    rcases ZFSet.mem_insert_iff.mp hAF with rfl | hU
    · exact (TransitiveModel.mem_powersetIn hXM).mpr
        ⟨TransitiveModel.empty_mem M, fun _ h => (ZFSet.notMem_empty _ h).elim⟩
    · rcases ZFSet.mem_union.mp hU with h1 | h2
      · exact (TransitiveModel.mem_powersetIn hXM).mpr
          ⟨TransitiveModel.trans hF₁M h1, (ZFSet.mem_sep.mp h1).2.1⟩
      · exact (ZFSet.mem_sep.mp h2).1
  have hCFunc' : ZFSet.IsFunc ZFSet.omega.{u} (TransitiveModel.powersetIn M X) C :=
    ⟨fun z hz => let ⟨n, hn, A, hAF, hE⟩ := ZFSet.mem_prod.mp (hCFunc.1 hz)
       hE ▸ ZFSet.pair_mem_prod.mpr ⟨hn, hFSubPow hAF⟩, hCFunc.2⟩
  refine hNot ⟨C, hCM, hCFunc', fun x hxX => ?_, fun n hn x hx y hy hxy => ?_⟩
  · by_cases hxS : x ∈ S
    · have hSngF : ({x} : ZFSet.{u}) ∈ F :=
        ZFSet.mem_insert_of_mem _ (ZFSet.mem_union.mpr (Or.inr (ZFSet.mem_sep.mpr
          ⟨(TransitiveModel.mem_powersetIn hXM).mpr
             ⟨TransitiveModel.singleton_mem (TransitiveModel.trans hXM hxX),
              fun _ hz => (ZFSet.mem_singleton.mp hz) ▸ hxX⟩, x, hxS, rfl⟩)))
      obtain ⟨n, hn, hnSng⟩ := hCSurj {x} hSngF
      exact ⟨n, hn, (apply_eq_of_mem (isFunction_of_isFunc hCFunc) hnSng).symm ▸
        ZFSet.mem_singleton.mpr rfl⟩
    · obtain ⟨A, hAN, hASub, hAHom, hxA⟩ := hAll x hxX hxS
      have hAF : A ∈ F := ZFSet.mem_insert_of_mem _
        (ZFSet.mem_union.mpr (Or.inl (ZFSet.mem_sep.mpr ⟨hAN, hASub, hAHom⟩)))
      obtain ⟨n, hn, hnA⟩ := hCSurj A hAF
      exact ⟨n, hn, (apply_eq_of_mem (isFunction_of_isFunc hCFunc) hnA).symm ▸ hxA⟩
  · have hCnF : apply C n ∈ F := apply_mem_codomain hCFunc hn
    rcases ZFSet.mem_insert_iff.mp hCnF with h0 | hU
    · exact (ZFSet.notMem_empty _ (h0 ▸ hx)).elim
    · rcases ZFSet.mem_union.mp hU with h1 | h2
      · exact (ZFSet.mem_sep.mp h1).2.2 x hx y hy hxy
      · obtain ⟨_, s, _, hSng⟩ := ZFSet.mem_sep.mp h2
        exact (hxy ((ZFSet.mem_singleton.mp (hSng ▸ hx)).trans
          (ZFSet.mem_singleton.mp (hSng ▸ hy)).symm)).elim

/-- Helper: preimage of `α ∈ ω₁` under an injection `eX : X ↪ ω₁` is in `M` and countable. -/
private theorem oca_eXpre_mem_and_countable {M : Set ZFSet.{u}} [TransitiveModel M]
    {X eX α : ZFSet.{u}} (hXM : X ∈ M) (heXM : eX ∈ M)
    (heXInj : IsInjection X (aleph1In M) eX) (hα1 : α ∈ aleph1In M) :
    let eXpre := ZFSet.sep (fun x => ∃ β ∈ α, ZFSet.pair x β ∈ eX) X
    eXpre ∈ M ∧ IsCountableIn M eXpre := by
  intro eXpre
  have hαM : α ∈ M := TransitiveModel.trans aleph1In_mem hα1
  have hαCnt : IsCountableIn M α := isCountableIn_of_mem_aleph1In hα1
  have heXpreM : eXpre ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ∃ β ∈ ρ 1, ZFSet.pair (ρ 0) β ∈ ρ 2) :=
      PureDelta0.bex 1 (PureDelta0.pair_mem 1 0 3)
    have hD := hRaw.toDefinable1 (M := M) [α, eX] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) hXM
  refine ⟨heXpreM, ?_⟩
  let g := ZFSet.sep (fun pr => ∃ x ∈ eXpre, ∃ β ∈ α, ZFSet.pair x β ∈ eX ∧
      pr = ZFSet.pair x β) (ZFSet.prod eXpre α)
  have hgM : g ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ x ∈ ρ 1, ∃ β ∈ ρ 2, ZFSet.pair x β ∈ ρ 3 ∧ ρ 0 = ZFSet.pair x β) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.pair_mem 1 0 5).and
        (PureDelta0.isPair 1 0 2)))
    have hD := hRaw.toDefinable1 (M := M) [eXpre, α, eX] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem heXpreM hαM)
  refine isCountableIn_of_hasInjectionIn heXpreM hαM
    ⟨g, hgM, ⟨ZFSet.sep_subset, fun x hx => ?_⟩, fun x₁ hx₁ x₂ hx₂ β hβ h1 h2 => ?_⟩ hαCnt
  · obtain ⟨_, β, hβα, hxβ⟩ := ZFSet.mem_sep.mp hx
    refine ⟨β, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hx, hβα⟩, x, hx, β, hβα, hxβ,
      rfl⟩, fun β' hβ' => ?_⟩
    obtain ⟨_, _, _, _, _, hxβ', hpq⟩ := ZFSet.mem_sep.mp hβ'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq
    exact (isFunction_of_isFunc heXInj.1).2 x β' β hxβ' hxβ
  · obtain ⟨_, _, _, _, _, hx1, hpq1⟩ := ZFSet.mem_sep.mp h1
    obtain ⟨_, _, _, _, _, hx2, hpq2⟩ := ZFSet.mem_sep.mp h2
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq1
    obtain ⟨rfl, hβEq⟩ := ZFSet.pair_inj.mp hpq2
    subst hβEq
    exact heXInj.2 x₁ (ZFSet.mem_sep.mp hx₁).1 x₂ (ZFSet.mem_sep.mp hx₂).1 β
      (isOrdinal_aleph1In.isTransitive.mem_trans hβ hα1) hx1 hx2

/-- Helper: definability of the avoidance predicate in `oca_ch_exists_avoiding_seq`. -/
private theorem oca_ch_good_definable {M : Set ZFSet.{u}} [TransitiveModel M]
    {X eX B base5 enum H R : ZFSet.{u}} (hXM : X ∈ M) (heXM : eX ∈ M) (hBM : B ∈ M)
    (hBase5M : base5 ∈ M) (henumM : enum ∈ M) (hHM : H ∈ M) (hRM : R ∈ M) :
    Definable3 M (fun α r x =>
      x ∈ X ∧ x ∉ ran r ∧ (∀ β ∈ α, ZFSet.pair x β ∉ eX) ∧
      ∀ A ∈ skolemHull H R (base5 ∪ (ran (restrict enum α) ∪ ran r)),
        A ⊆ X → (∀ u ∈ A, ∀ v ∈ A, u ≠ v → ¬ OCAOpenPair B u v) → x ∉ A) := by
  have hFSW : finSeqs ZFSet.omega.{u} ∈ M := finSeqs_mem_of_mem TransitiveModel.omega_mem
  have hSkDef : Definable2 M (fun Y S => S = skolemHull H R Y) := definable2_skolemHull hHM hRM
  have hSd : Definable3 M (fun α r sd => sd = base5 ∪ (ran (restrict enum α) ∪ ran r)) := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        (∀ z ∈ ρ 2, z ∈ ρ 3 ∨ (∃ β ∈ ρ 0, ZFSet.pair β z ∈ ρ 4) ∨ z ∈ ran (ρ 1)) ∧
        (∀ z ∈ ρ 3, z ∈ ρ 2) ∧
        (∀ β ∈ ρ 0, ∀ z ∈ ran (ρ 4), ZFSet.pair β z ∈ ρ 4 → z ∈ ρ 2) ∧
        (∀ z ∈ ran (ρ 1), z ∈ ρ 2)) :=
      ((PureDelta0.ball 2 ((PureDelta0.mem 0 4).or
        ((PureDelta0.bex 1 (PureDelta0.pair_mem 0 1 6)).or (PureDelta0.mem_ran 0 2)))).and
       ((PureDelta0.ball 3 (PureDelta0.mem 0 3)).and
        ((PureDelta0.ball 0 (PureDelta0.ball_ran 5
          ((PureDelta0.pair_mem 1 0 6).imp (PureDelta0.mem 0 4)))).and
         (PureDelta0.ball_ran 1 (PureDelta0.mem 0 3)))))
    have hD := hRaw.toDefinable3 (M := M) [base5, enum] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl <;> assumption)
    refine hD.of_iff fun ρ _ => ?_
    simp only [envCons_zero, envCons_succ, envOfList,
      List.getD_cons_zero, List.getD_cons_succ]
    constructor
    · rintro ⟨h1, h2, h3, h4⟩; ext z
      simp only [ZFSet.mem_union, mem_ran, pair_mem_restrict]
      refine ⟨fun hz => ?_, fun h => ?_⟩
      · rcases h1 z hz with hb | ⟨β, hβα, hβz⟩ | hR
        · exact Or.inl hb
        · exact Or.inr (Or.inl ⟨β, hβz, hβα⟩)
        · exact Or.inr (Or.inr (mem_ran.mp hR))
      · rcases h with hb | ⟨β, hβz, hβα⟩ | ⟨k, hkz⟩
        · exact h2 z hb
        · exact h3 β hβα z (mem_ran.mpr ⟨β, hβz⟩) hβz
        · exact h4 z (mem_ran.mpr ⟨k, hkz⟩)
    · intro hEq; rw [hEq]
      refine ⟨fun z hz => ?_, fun z hz => ZFSet.mem_union.mpr (Or.inl hz),
        fun β hβα z _ hβz => ZFSet.mem_union.mpr (Or.inr (ZFSet.mem_union.mpr
          (Or.inl (mem_ran.mpr ⟨β, pair_mem_restrict.mpr ⟨hβz, hβα⟩⟩)))),
        fun z hz => ZFSet.mem_union.mpr (Or.inr (ZFSet.mem_union.mpr (Or.inr hz)))⟩
      rcases ZFSet.mem_union.mp hz with hb | hU
      · exact Or.inl hb
      · rcases ZFSet.mem_union.mp hU with hE | hR
        · obtain ⟨β, hβz⟩ := mem_ran.mp hE
          exact Or.inr (Or.inl ⟨β, (pair_mem_restrict.mp hβz).2, (pair_mem_restrict.mp hβz).1⟩)
        · exact Or.inr (Or.inr hR)
  have hBody : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ρ 4 ∈ ρ 5 ∧ ρ 4 ∉ ran (ρ 3) ∧ (∀ β ∈ ρ 2, ZFSet.pair (ρ 4) β ∉ ρ 6) ∧
      ∀ A ∈ ρ 0, (A ⊆ ρ 5 ∧ ∀ u ∈ A, ∀ v ∈ A, u ≠ v →
        ¬ (∃ s ∈ ρ 7, ∃ t ∈ ρ 7, ZFSet.pair s t ∈ ρ 8 ∧ s ⊆ u ∧ t ⊆ v)) → ρ 4 ∉ A) :=
    (PureDelta0.mem 4 5).and ((PureDelta0.mem_ran 4 3).not.and
      ((PureDelta0.ball 2 (PureDelta0.pair_mem 5 0 7).not).and
       (PureDelta0.ball 0 (((PureDelta0.subset 0 6).and
         (PureDelta0.ball 0 (PureDelta0.ball 1 ((PureDelta0.eq 1 0).not.imp
           (PureDelta0.bex 10 (PureDelta0.bex 11 ((PureDelta0.pair_mem 1 0 13).and
             ((PureDelta0.subset 1 3).and (PureDelta0.subset 0 2))))).not)))).imp
         (PureDelta0.mem 5 0).not))))
  have hBodyD : DefinablePred M (fun ρ =>
      ρ 4 ∈ X ∧ ρ 4 ∉ ran (ρ 3) ∧ (∀ β ∈ ρ 2, ZFSet.pair (ρ 4) β ∉ eX) ∧
      ∀ A ∈ ρ 0, A ⊆ X → (∀ u ∈ A, ∀ v ∈ A, u ≠ v → ¬ OCAOpenPair B u v) → ρ 4 ∉ A) := by
    have hD := ((((hBody.toDefinablePred (M := M)).reindex
      (fun | 0 => 4 | 1 => 5 | 2 => 6 | 3 => 7 | 4 => 8 | 5 => 3 | 6 => 2 | 7 => 1 | _ => 0)).spec
      hBM).spec hFSW).spec heXM |>.spec hXM
    refine hD.of_iff fun _ _ => by
      simp only [Function.comp_apply, envCons_zero, envCons_succ, OCAOpenPair, and_imp]
  have hEx : Definable3 M (fun α r x => ∃ sd ∈ M, sd = base5 ∪ (ran (restrict enum α) ∪ ran r) ∧
      ∃ N ∈ M, N = skolemHull H R sd ∧
        x ∈ X ∧ x ∉ ran r ∧ (∀ β ∈ α, ZFSet.pair x β ∉ eX) ∧
        ∀ A ∈ N, A ⊆ X → (∀ u ∈ A, ∀ v ∈ A, u ≠ v → ¬ OCAOpenPair B u v) → x ∉ A) :=
    DefinablePred.ex ((hSd.reindex (fun | 0 => 1 | 1 => 2 | _ => 0)).and
      (DefinablePred.ex ((hSkDef.reindex (fun | 0 => 1 | _ => 0)).and hBodyD)))
  refine hEx.of_iff fun ρ hρ => ?_
  constructor
  · rintro ⟨_, _, rfl, _, _, rfl, h⟩; exact h
  · intro h
    have hsdM : base5 ∪ (ran (restrict enum (ρ 0)) ∪ ran (ρ 1)) ∈ M :=
      TransitiveModel.union_mem hBase5M
        (TransitiveModel.union_mem (ran_mem (restrict_mem henumM (hρ 0))) (ran_mem (hρ 1)))
    exact ⟨_, hsdM, rfl, _, skolemHull_mem_general hHM hRM hsdM, rfl, h⟩

/-- Helper: definability of the `R`-least choice step in `oca_ch_exists_avoiding_seq`. -/
private theorem oca_ch_seqStep_def {M : Set ZFSet.{u}} [TransitiveModel M]
    {X H R : ZFSet.{u}} (hXM : X ∈ M) (hRM : R ∈ M)
    (hXSubH : X ⊆ H) (hRWO : IsStrictWellOrder H R)
    {Good : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop} (hGoodDef : Definable3 M Good) :
    let GoodSet (α r : ZFSet.{u}) : Set { z // z ∈ H } := { z | z.val ∈ X ∧ Good α r z.val }
    let seqStep (α r : ZFSet.{u}) : ZFSet.{u} :=
      open Classical in
      if h : ∃ x ∈ X, Good α r x then
        (WellFounded.min hRWO.2.2.2.2 (GoodSet α r)
          (let ⟨x, hxX, hxG⟩ := h; ⟨⟨x, hXSubH hxX⟩, hxX, hxG⟩)).val
      else ∅
    Definable3 M (fun α r y => y = seqStep α r) := by
  intro GoodSet seqStep
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hD : Definable3 M (fun α r y =>
      ((∃ x ∈ X, Good α r x) ∧ y ∈ X ∧ Good α r y ∧
        ∀ z ∈ X, Good α r z → ZFSet.pair z y ∉ R) ∨
      ((∀ x ∈ X, ¬ Good α r x) ∧ y = ∅)) :=
    (((DefinablePred.bex_const hTrans hXM
        (hGoodDef.reindex (fun | 0 => 1 | 1 => 2 | _ => 0))).and
      ((Delta0Pred.mem_const hXM 2).toDefinable.and
       ((hGoodDef.reindex (fun | 0 => 0 | 1 => 1 | _ => 2)).and
        (DefinablePred.ball_const hTrans hXM
          ((hGoodDef.reindex (fun | 0 => 1 | 1 => 2 | _ => 0)).imp
            (Delta0Pred.pair_mem_const hTrans hNe hRM 0 3).not.toDefinable))))).or
     ((DefinablePred.ball_const hTrans hXM
        (hGoodDef.reindex (fun | 0 => 1 | 1 => 2 | _ => 0)).not).and
      (Delta0Pred.isEmpty hTrans hNe 2).toDefinable)).of_iff fun _ _ => by
      simp only [Function.comp_apply, envCons_zero, envCons_succ]
  refine hD.of_iff fun ρ _ => ?_
  dsimp only [seqStep]; split_ifs with h
  · have hNeS : (GoodSet (ρ 0) (ρ 1)).Nonempty :=
      let ⟨x, hxX, hxG⟩ := h; ⟨⟨x, hXSubH hxX⟩, hxX, hxG⟩
    set m0 := WellFounded.min hRWO.2.2.2.2 (GoodSet (ρ 0) (ρ 1)) hNeS
    obtain ⟨hy₀X, hy₀G⟩ := WellFounded.min_mem hRWO.2.2.2.2 (GoodSet (ρ 0) (ρ 1)) hNeS
    constructor
    · rintro (⟨_, hyX, hyG, hyMin⟩ | ⟨hNo, _⟩)
      · by_contra hne
        rcases hRWO.2.2.2.1 (ρ 2) (hXSubH hyX) m0.val m0.property with hlt | hEq | hgt
        · exact WellFounded.not_lt_min hRWO.2.2.2.2 (GoodSet (ρ 0) (ρ 1))
            (x := ⟨ρ 2, hXSubH hyX⟩) ⟨hyX, hyG⟩ hlt
        · exact hne hEq
        · exact hyMin m0.val hy₀X hy₀G hgt
      · obtain ⟨x, hxX, hxG⟩ := h; exact (hNo x hxX hxG).elim
    · intro hEq; rw [hEq]
      exact Or.inl ⟨h, hy₀X, hy₀G, fun z hzX hzG =>
        WellFounded.not_lt_min hRWO.2.2.2.2 (GoodSet (ρ 0) (ρ 1))
          (x := ⟨z, hXSubH hzX⟩) ⟨hzX, hzG⟩⟩
  · constructor
    · rintro (⟨hEx, _⟩ | ⟨_, hy0⟩)
      · exact (h hEx).elim
      · exact hy0
    · intro hEq; rw [hEq]; exact Or.inr ⟨fun x hxX hxG => h ⟨x, hxX, hxG⟩, rfl⟩

/-- Under `CH`, construct an `ω₁`-sequence `seq : ω₁ → X` and increasing countable elementary
submodels `N_α ≺ H(θ)` with `enum(β), seq(β) ∈ N_α` (`β < α`), avoiding all `K₁`-hom subsets of
`X` in `N_α` and avoiding `eX⁻¹[α]`. -/
private theorem oca_ch_exists_avoiding_seq {M : Set ZFSet.{u}} [TransitiveModel M]
    (hCH : CHIn M) {X eX B : ZFSet.{u}} (hXM : X ∈ M)
    (heXM : eX ∈ M) (heXInj : IsInjection X (aleph1In M) eX)
    (hBM : B ∈ M) (hNot : ¬ OCASigmaK1HomIn M X B) :
    ∃ θ ∈ M, IsRegularCardinalIn M θ ∧ aleph1In M ∈ θ ∧
      ∃ R ∈ M, IsStrictWellOrder (heredCardLtIn M θ) R ∧
      ∃ enum ∈ M, ZFSet.IsFunc (aleph1In M) (cntSubsetsIn M (finSeqs X)) enum ∧
        (∀ W₀ ∈ cntSubsetsIn M (finSeqs X), ∃ δ ∈ aleph1In M, ZFSet.pair δ W₀ ∈ enum) ∧
      ∃ seq ∈ M, ZFSet.IsFunc (aleph1In M) X seq ∧
        (∀ α ∈ aleph1In M, ∀ β ∈ α,
          apply seq α ≠ apply seq β ∧ ZFSet.pair (apply seq α) β ∉ eX) ∧
        ∀ α ∈ aleph1In M,
          let seed := ({X, B, finSeqs ZFSet.omega.{u}, ZFSet.omega.{u}, eX} : ZFSet.{u}) ∪
            (ran (restrict enum α) ∪ ran (restrict seq α))
          let Nα := skolemHull (heredCardLtIn M θ) R seed
          IsCountableElemSubmodel M Nα (heredCardLtIn M θ) ∧
          seed ⊆ Nα ∧
          ∀ A ∈ Nα, A ⊆ X → (∀ u ∈ A, ∀ v ∈ A, u ≠ v → ¬ OCAOpenPair B u v) →
            apply seq α ∉ A := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have hFSW : finSeqs ZFSet.omega.{u} ∈ M := finSeqs_mem_of_mem hW
  have hFSX : finSeqs X ∈ M := finSeqs_mem_of_mem hXM
  have hCntFSX : cntSubsetsIn M (finSeqs X) ∈ M := cntSubsetsIn_mem hFSX
  have h0Cnt : (∅ : ZFSet.{u}) ∈ cntSubsetsIn M (finSeqs X) :=
    (mem_cntSubsetsIn hFSX).mpr ⟨TransitiveModel.empty_mem M,
      fun _ h => (ZFSet.notMem_empty _ h).elim, isCountableIn_empty⟩
  obtain ⟨enum, henumM, henumFunc, henumSurj⟩ :=
    hasSurjectionIn_of_hasInjectionIn hCntFSX h1M h0Cnt
      (oca_ch_finSeqs_cntSubsets_inj hCH hXM ⟨eX, heXM, heXInj⟩)
  let base5 : ZFSet.{u} := {X, B, finSeqs ZFSet.omega.{u}, ZFSet.omega.{u}, eX}
  have hBase5M : base5 ∈ M := TransitiveModel.insert_mem hXM (TransitiveModel.insert_mem hBM
    (TransitiveModel.insert_mem hFSW (TransitiveModel.upair_mem hW heXM)))
  let bigParam : ZFSet.{u} :=
    {base5, TransitiveModel.powersetIn M X, finSeqs X, cntSubsetsIn M (finSeqs X), enum, aleph1In M}
  have hBigM : bigParam ∈ M := TransitiveModel.insert_mem hBase5M
    (TransitiveModel.insert_mem (TransitiveModel.powersetIn_mem hXM)
      (TransitiveModel.insert_mem hFSX (TransitiveModel.insert_mem hCntFSX
        (TransitiveModel.upair_mem henumM h1M))))
  obtain ⟨θ, hθM, hθReg, h1θ, hBigH⟩ := exists_regular_uncountable_cardinal_with hBigM
  have hHM : heredCardLtIn M θ ∈ M := heredCardLtIn_mem hθM
  have hHTrans := heredCardLtIn_isTransitive hθM hθReg.1
  have hBase5H : base5 ∈ heredCardLtIn M θ := hHTrans _ hBigH (ZFSet.mem_insert _ _)
  have hBase5SubH : base5 ⊆ heredCardLtIn M θ := fun z hz => hHTrans _ hBase5H hz
  have hXH : X ∈ heredCardLtIn M θ := hBase5SubH (ZFSet.mem_insert _ _)
  have hXSubH : X ⊆ heredCardLtIn M θ := fun z hz => hHTrans _ hXH hz
  have hCntH : cntSubsetsIn M (finSeqs X) ∈ heredCardLtIn M θ := hHTrans _ hBigH (by
    simp only [bigParam, ZFSet.mem_insert_iff, or_true, true_or])
  have hCntSubH : cntSubsetsIn M (finSeqs X) ⊆ heredCardLtIn M θ := fun z hz => hHTrans _ hCntH hz
  obtain ⟨R, hRM, hRWO⟩ := exists_strictWellOrder_mem hHM
  let mkSeed (α r : ZFSet.{u}) : ZFSet.{u} := base5 ∪ (ran (restrict enum α) ∪ ran r)
  let Good (α r x : ZFSet.{u}) : Prop :=
    x ∈ X ∧ x ∉ ran r ∧ (∀ β ∈ α, ZFSet.pair x β ∉ eX) ∧
    ∀ A ∈ skolemHull (heredCardLtIn M θ) R (mkSeed α r),
      A ⊆ X → (∀ u ∈ A, ∀ v ∈ A, u ≠ v → ¬ OCAOpenPair B u v) → x ∉ A
  let GoodSet (α r : ZFSet.{u}) : Set { z // z ∈ heredCardLtIn M θ } :=
    { z | z.val ∈ X ∧ Good α r z.val }
  let seqStep (α r : ZFSet.{u}) : ZFSet.{u} :=
    open Classical in
    if h : ∃ x ∈ X, Good α r x then
      (WellFounded.min hRWO.2.2.2.2 (GoodSet α r)
        (let ⟨x, hxX, hxG⟩ := h; ⟨⟨x, hXSubH hxX⟩, hxX, hxG⟩)).val
    else ∅
  have hGoodDef : Definable3 M Good :=
    oca_ch_good_definable hXM heXM hBM hBase5M henumM hHM hRM
  have hStepDef : Definable3 M (fun α r y => y = seqStep α r) :=
    oca_ch_seqStep_def hXM hRM hXSubH hRWO hGoodDef
  have hStepMem : ∀ α ∈ M, ∀ r ∈ M, seqStep α r ∈ M := fun _ _ _ _ => by
    dsimp only [seqStep]; split_ifs with h
    · exact hTrans hXM (WellFounded.min_mem hRWO.2.2.2.2 (GoodSet _ _)
        (let ⟨x, hxX, hxG⟩ := h; ⟨⟨x, hXSubH hxX⟩, hxX, hxG⟩)).1
    · exact TransitiveModel.empty_mem M
  let seq := wfRecGraph seqStep (aleph1In M)
  have hseqM : seq ∈ M := wfRecGraph_mem hStepMem hStepDef h1M
  have hseqFn : IsFunction seq :=
    ⟨fun p hp => let ⟨α, _, hE⟩ := mem_wfRecGraph.mp hp; ⟨α, _, hE⟩,
     fun α v₁ v₂ h1 h2 => by
       obtain ⟨_, _, hp1⟩ := mem_wfRecGraph.mp h1
       obtain ⟨_, _, hp2⟩ := mem_wfRecGraph.mp h2
       obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1
       obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2; rfl⟩
  have hseqDom : dom seq = aleph1In M := by
    ext α; rw [mem_dom]
    exact ⟨fun ⟨v, hv⟩ => let ⟨α', hα', hp⟩ := mem_wfRecGraph.mp hv; (ZFSet.pair_inj.mp hp).1 ▸ hα',
      fun hα => ⟨_, mem_wfRecGraph.mpr ⟨α, hα, rfl⟩⟩⟩
  have hBase5Cnt : IsCountableIn M base5 :=
    isCountableIn_insert hXM (TransitiveModel.insert_mem hBM
      (TransitiveModel.insert_mem hFSW (TransitiveModel.upair_mem hW heXM)))
      (isCountableIn_insert hBM
        (TransitiveModel.insert_mem hFSW (TransitiveModel.upair_mem hW heXM))
        (isCountableIn_insert hFSW (TransitiveModel.upair_mem hW heXM)
          (isCountableIn_upair hW heXM)))
  have hInd : ∀ α ∈ aleph1In M,
      let rα := restrict seq α
      apply seq α ∈ X ∧ Good α rα (apply seq α) ∧
      IsCountableElemSubmodel M (skolemHull (heredCardLtIn M θ) R (mkSeed α rα))
        (heredCardLtIn M θ) ∧
      mkSeed α rα ⊆ skolemHull (heredCardLtIn M θ) R (mkSeed α rα) := by
    intro α hα1
    induction hr : α.rank using WellFoundedLT.induction generalizing α with
    | ind _ ih =>
      have hαM := hTrans h1M hα1
      have hαCnt : IsCountableIn M α := isCountableIn_of_mem_aleph1In hα1
      have hrEq : wfRecGraph seqStep α = restrict seq α := by
        ext z; rw [mem_wfRecGraph, mem_restrict]
        constructor
        · rintro ⟨β, hβα, rfl⟩
          exact ⟨mem_wfRecGraph.mpr ⟨β, isOrdinal_aleph1In.isTransitive.mem_trans hβα hα1, rfl⟩,
            β, hβα, _, rfl⟩
        · rintro ⟨hz, β, hβα, _, rfl⟩
          obtain ⟨β', _, hp⟩ := mem_wfRecGraph.mp hz
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; exact ⟨β, hβα, rfl⟩
      have hAppEq : apply seq α = seqStep α (restrict seq α) := by
        rw [apply_eq_of_mem hseqFn (mem_wfRecGraph.mpr ⟨α, hα1, rfl⟩), wfRec_eq, hrEq]
      have hRanSeqSub : ran (restrict seq α) ⊆ X := fun x hx => by
        obtain ⟨β, hβx⟩ := mem_ran.mp hx
        obtain ⟨hβs, hβα⟩ := pair_mem_restrict.mp hβx
        have hxEq : x = apply seq β := (apply_eq_of_mem hseqFn hβs).symm
        exact hxEq ▸ (ih β.rank (hr ▸ ZFSet.rank_lt_of_mem hβα) β
          (isOrdinal_aleph1In.isTransitive.mem_trans hβα hα1) rfl).1
      have hSdSubH : mkSeed α (restrict seq α) ⊆ heredCardLtIn M θ := fun z hz => by
        rcases ZFSet.mem_union.mp hz with hb | hU
        · exact hBase5SubH hb
        · rcases ZFSet.mem_union.mp hU with hE | hR
          · obtain ⟨β, hβz⟩ := mem_ran.mp hE
            exact hCntSubH (ZFSet.pair_mem_prod.mp (henumFunc.1 (pair_mem_restrict.mp hβz).1)).2
          · exact hXSubH (hRanSeqSub hR)
      have hSdM : mkSeed α (restrict seq α) ∈ M := TransitiveModel.union_mem hBase5M
        (TransitiveModel.union_mem (ran_mem (restrict_mem henumM hαM))
          (ran_mem (restrict_mem hseqM hαM)))
      have hRanCnt : ∀ f ∈ M, IsFunction f → dom f ⊆ α → IsCountableIn M (ran f) :=
        fun f hfM hfFn hfDom => by
          have hfFunc : ZFSet.IsFunc (dom f) (ran f) f :=
            ⟨fun z hz => let ⟨a, b, hE⟩ := hfFn.1 z hz
               hE ▸ ZFSet.pair_mem_prod.mpr ⟨mem_dom.mpr ⟨b, hE ▸ hz⟩, mem_ran.mpr ⟨a, hE ▸ hz⟩⟩,
             fun a ha => let ⟨b, hab⟩ := mem_dom.mp ha
               ⟨b, hab, fun b' hb' => hfFn.2 a b' b hb' hab⟩⟩
          have hfSurj : HasSurjectionIn M (dom f) (ran f) :=
            ⟨f, hfM, hfFunc, fun b hb => let ⟨a, hab⟩ := mem_ran.mp hb
              ⟨a, mem_dom.mpr ⟨b, hab⟩, hab⟩⟩
          exact isCountableIn_of_hasInjectionIn (ran_mem hfM) (dom_mem hfM)
            (hasInjectionIn_of_hasSurjectionIn (ran_mem hfM) (dom_mem hfM) hfSurj)
            (isCountableIn_of_subset (dom_mem hfM) hαM hfDom hαCnt)
      have hRanEnumCnt : IsCountableIn M (ran (restrict enum α)) :=
        hRanCnt _ (restrict_mem henumM hαM)
          (isFunction_restrict (isFunction_of_isFunc henumFunc))
          (fun _ hz => let ⟨_, hy⟩ := mem_dom.mp hz; (pair_mem_restrict.mp hy).2)
      have hRanSeqCnt : IsCountableIn M (ran (restrict seq α)) :=
        hRanCnt _ (restrict_mem hseqM hαM) (isFunction_restrict hseqFn)
          (fun _ hz => let ⟨_, hy⟩ := mem_dom.mp hz; (pair_mem_restrict.mp hy).2)
      have hSdCnt : IsCountableIn M (mkSeed α (restrict seq α)) :=
        isCountableIn_union hBase5M
          (TransitiveModel.union_mem (ran_mem (restrict_mem henumM hαM))
            (ran_mem (restrict_mem hseqM hαM))) hBase5Cnt
          (isCountableIn_union (ran_mem (restrict_mem henumM hαM))
            (ran_mem (restrict_mem hseqM hαM)) hRanEnumCnt hRanSeqCnt)
      have hEl : IsCountableElemSubmodel M
          (skolemHull (heredCardLtIn M θ) R (mkSeed α (restrict seq α))) (heredCardLtIn M θ) :=
        ⟨skolemHull_mem_general hHM hRM hSdM,
         isCountableIn_skolemHull hHM hRM hSdM hSdSubH hRWO hSdCnt,
         skolemHull_subset_ambient, fun φ ρ hρ => skolemHull_realize_iff hRWO φ ρ hρ⟩
      obtain ⟨heXpreM, heXpreCnt⟩ := oca_eXpre_mem_and_countable hXM heXM heXInj hα1
      let S := ran (restrict seq α) ∪ ZFSet.sep (fun x => ∃ β ∈ α, ZFSet.pair x β ∈ eX) X
      have hSM : S ∈ M := TransitiveModel.union_mem (ran_mem (restrict_mem hseqM hαM)) heXpreM
      have hSCnt : IsCountableIn M S :=
        isCountableIn_union (ran_mem (restrict_mem hseqM hαM)) heXpreM hRanSeqCnt heXpreCnt
      obtain ⟨x₀, hx₀X, hx₀S, hx₀N⟩ := oca_exists_outside_model_and_countable hXM hBM
        hEl.1 hEl.2.1 hSM hSCnt hNot
      have hExGood : ∃ x ∈ X, Good α (restrict seq α) x :=
        ⟨x₀, hx₀X, hx₀X, fun h => hx₀S (ZFSet.mem_union.mpr (Or.inl h)),
         fun β hβα hxβ => hx₀S (ZFSet.mem_union.mpr
           (Or.inr (ZFSet.mem_sep.mpr ⟨hx₀X, β, hβα, hxβ⟩))), hx₀N⟩
      have hNeG : (GoodSet α (restrict seq α)).Nonempty :=
        let ⟨x, hxX, hxG⟩ := hExGood; ⟨⟨x, hXSubH hxX⟩, hxX, hxG⟩
      have hVal : apply seq α =
          (WellFounded.min hRWO.2.2.2.2 (GoodSet α (restrict seq α)) hNeG).val := by
        rw [hAppEq]; dsimp only [seqStep]; simp only [hExGood, ↓reduceDIte]
      rw [hVal]
      obtain ⟨hyX, hyG⟩ := WellFounded.min_mem hRWO.2.2.2.2 (GoodSet α (restrict seq α)) hNeG
      exact ⟨hyX, hyG, hEl, skolemHull_subset_base hSdSubH⟩
  have hseqFunc : ZFSet.IsFunc (aleph1In M) X seq :=
    ⟨fun z hz => by
       obtain ⟨α, hα1, rfl⟩ := mem_wfRecGraph.mp hz
       have hEq : wfRec seqStep α = apply seq α :=
         (apply_eq_of_mem hseqFn (mem_wfRecGraph.mpr ⟨α, hα1, rfl⟩)).symm
       exact ZFSet.pair_mem_prod.mpr ⟨hα1, hEq ▸ (hInd α hα1).1⟩,
     fun α hα1 => ⟨apply seq α, pair_apply_mem hseqFn (hseqDom.symm ▸ hα1),
       fun v hv => (apply_eq_of_mem hseqFn hv).symm⟩⟩
  refine ⟨θ, hθM, hθReg, h1θ, R, hRM, hRWO, enum, henumM, henumFunc, henumSurj,
    seq, hseqM, hseqFunc, fun α hα1 β hβα => ?_, fun α hα1 => ?_⟩
  · obtain ⟨_, ⟨_, hNotRan, hNotEX, _⟩, _, _⟩ := hInd α hα1
    refine ⟨fun hEq => hNotRan (mem_ran.mpr ⟨β, pair_mem_restrict.mpr
      ⟨hEq ▸ pair_apply_mem hseqFn
        (hseqDom.symm ▸ isOrdinal_aleph1In.isTransitive.mem_trans hβα hα1), hβα⟩⟩), hNotEX β hβα⟩
  · obtain ⟨_, ⟨_, _, _, hNotN⟩, hEl, hSdSub⟩ := hInd α hα1
    exact ⟨hEl, hSdSub, hNotN⟩

/-- Helper: `{ t ∈ U | v ⊆ apply t j }` lies in `N ≺ H(θ)`. -/
private theorem oca_elemSubmodel_sep_prefix_mem {M : Set ZFSet.{u}} [TransitiveModel M]
    {θ N U v j : ZFSet.{u}} (hθM : θ ∈ M) (hθReg : IsRegularCardinalIn M θ)
    (hEl : IsElemSubmodel (heredCardLtIn M θ) N)
    (hUN : U ∈ N) (hvN : v ∈ N) (hjN : j ∈ N)
    (hUFn : ∀ t ∈ U, IsFunction t ∧ j ∈ dom t) :
    ZFSet.sep (fun t => v ⊆ apply t j) U ∈ N := by
  have hHTrans := heredCardLtIn_isTransitive hθM hθReg.1
  have hUH := hEl.1 hUN
  have hUM := ((mem_heredCardLtIn hθM hθReg.1).mp hUH).1
  have hvM := ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hvN)).1
  have hjM := ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hjN)).1
  have hIff : ∀ t ∈ U, (v ⊆ apply t j) ↔ ∃ u ∈ ran t, ZFSet.pair j u ∈ t ∧ v ⊆ u := by
    intro t htU
    obtain ⟨htFn, hjDom⟩ := hUFn t htU
    constructor
    · intro h
      have hpr := pair_apply_mem htFn hjDom
      exact ⟨apply t j, mem_ran.mpr ⟨j, hpr⟩, hpr, h⟩
    · rintro ⟨u, _, hju, hvu⟩
      rwa [apply_eq_of_mem htFn hju]
  let W := ZFSet.sep (fun t => v ⊆ apply t j) U
  have hWEq : W = ZFSet.sep (fun t => ∃ u ∈ ran t, ZFSet.pair j u ∈ t ∧ v ⊆ u) U := by
    ext t; simp only [W, ZFSet.mem_sep]
    exact and_congr_right fun htU => hIff t htU
  have hWM : W ∈ M := by
    rw [hWEq]
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ u ∈ ran (ρ 0), ZFSet.pair (ρ 2) u ∈ ρ 0 ∧ ρ 1 ⊆ u) :=
      PureDelta0.bex_ran 0 ((PureDelta0.pair_mem 3 0 1).and (PureDelta0.subset 2 0))
    have hD := hRaw.toDefinable1 (M := M) [v, j] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) hUM
  have hWH : W ∈ heredCardLtIn M θ :=
    subset_mem_heredCardLtIn_of_mem hθM hθReg.1 hWM hUH ZFSet.sep_subset
  have hPD : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      -- `0=A, 1=U, 2=v, 3=j`
      (∀ t ∈ ρ 0, t ∈ ρ 1 ∧ ∃ u ∈ ran t, ZFSet.pair (ρ 3) u ∈ t ∧ ρ 2 ⊆ u) ∧
      ∀ t ∈ ρ 1, (∃ u ∈ ran t, ZFSet.pair (ρ 3) u ∈ t ∧ ρ 2 ⊆ u) → t ∈ ρ 0) :=
    (PureDelta0.ball 0 ((PureDelta0.mem 0 2).and
      (PureDelta0.bex_ran 0 ((PureDelta0.pair_mem 5 0 1).and (PureDelta0.subset 4 0))))).and
    (PureDelta0.ball 1 ((PureDelta0.bex_ran 0
      ((PureDelta0.pair_mem 5 0 1).and (PureDelta0.subset 4 0))).imp (PureDelta0.mem 0 1)))
  obtain ⟨φ, _, hφ⟩ := hPD
  let ρP : ℕ → ZFSet.{u} := fun | 0 => U | 1 => v | _ => j
  refine elemSubmodel_mem_of_unique_def hEl (φ := φ) (ρ := ρP)
    (fun i => by rcases i with _ | _ | _ <;> assumption) hWH fun A hAH => ?_
  rw [hφ { z | z ∈ heredCardLtIn M θ } (fun _ _ hu hv => hHTrans _ hu hv) (envCons A ρP)
    (fun i => by
      rcases i with _ | _ | _ | _ <;>
        [exact hAH; exact hUH; exact hEl.1 hvN; exact hEl.1 hjN])]
  simp only [envCons_zero, envCons_succ, ρP]
  constructor
  · rintro ⟨h1, h2⟩; ext t; rw [ZFSet.mem_sep]
    exact ⟨fun htA => let ⟨htU, hEx⟩ := h1 t htA; ⟨htU, (hIff t htU).mpr hEx⟩,
      fun ⟨htU, hSub⟩ => h2 t htU ((hIff t htU).mp hSub)⟩
  · rintro rfl
    exact ⟨fun t ht => let ⟨htU, hSub⟩ := ZFSet.mem_sep.mp ht; ⟨htU, (hIff t htU).mp hSub⟩,
      fun t htU hEx => ZFSet.mem_sep.mpr ⟨htU, (hIff t htU).mpr hEx⟩⟩

/-- Helper: `{ t ∈ U | OCAOpenPair B (apply t j) x }` lies in `N ≺ H(θ)`. -/
private theorem oca_elemSubmodel_sep_openPair_mem {M : Set ZFSet.{u}} [TransitiveModel M]
    {θ N U B j x : ZFSet.{u}} (hθM : θ ∈ M) (hθReg : IsRegularCardinalIn M θ)
    (hEl : IsElemSubmodel (heredCardLtIn M θ) N)
    (hUN : U ∈ N) (hBN : B ∈ N) (hFSWN : finSeqs ZFSet.omega.{u} ∈ N)
    (hjN : j ∈ N) (hxN : x ∈ N)
    (hUFn : ∀ t ∈ U, IsFunction t ∧ j ∈ dom t) :
    ZFSet.sep (fun t => OCAOpenPair B (apply t j) x) U ∈ N := by
  have hHTrans := heredCardLtIn_isTransitive hθM hθReg.1
  have hUH := hEl.1 hUN
  have hUM := ((mem_heredCardLtIn hθM hθReg.1).mp hUH).1
  have hBM := ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hBN)).1
  have hFSWM : finSeqs ZFSet.omega.{u} ∈ M := finSeqs_mem_of_mem TransitiveModel.omega_mem
  have hjM := ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hjN)).1
  have hxM := ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hxN)).1
  have hIff : ∀ t ∈ U, OCAOpenPair B (apply t j) x ↔
      ∃ u ∈ ran t, ZFSet.pair j u ∈ t ∧ OCAOpenPair B u x := by
    intro t htU
    obtain ⟨htFn, hjDom⟩ := hUFn t htU
    constructor
    · intro h; have hpr := pair_apply_mem htFn hjDom
      exact ⟨apply t j, mem_ran.mpr ⟨j, hpr⟩, hpr, h⟩
    · rintro ⟨u, _, hju, h⟩; rwa [apply_eq_of_mem htFn hju]
  let W := ZFSet.sep (fun t => OCAOpenPair B (apply t j) x) U
  have hWEq : W = ZFSet.sep (fun t => ∃ u ∈ ran t, ZFSet.pair j u ∈ t ∧ OCAOpenPair B u x) U := by
    ext t; simp only [W, ZFSet.mem_sep]; exact and_congr_right fun htU => hIff t htU
  have hCond : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      -- `0=t, 1=B, 2=fsW, 3=j, 4=x`
      ∃ u ∈ ran (ρ 0), ZFSet.pair (ρ 3) u ∈ ρ 0 ∧
        ∃ a ∈ ρ 2, ∃ b ∈ ρ 2, ZFSet.pair a b ∈ ρ 1 ∧ a ⊆ u ∧ b ⊆ ρ 4) :=
    PureDelta0.bex_ran 0 ((PureDelta0.pair_mem 4 0 1).and
      (PureDelta0.bex 3 (PureDelta0.bex 4 ((PureDelta0.pair_mem 1 0 4).and
        ((PureDelta0.subset 1 2).and (PureDelta0.subset 0 7))))))
  have hWM : W ∈ M := by
    rw [hWEq]
    have hD := hCond.toDefinable1 (M := M) [B, finSeqs ZFSet.omega.{u}, j, x] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ, OCAOpenPair]) hUM
  have hWH : W ∈ heredCardLtIn M θ :=
    subset_mem_heredCardLtIn_of_mem hθM hθReg.1 hWM hUH ZFSet.sep_subset
  let sh : ℕ → ℕ := fun | 0 => 0 | 1 => 3 | 2 => 4 | 3 => 5 | _ => 6
  have hPD : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      -- `0=A, 1=U, 2=B, 3=fsW, 4=j, 5=x`
      (∀ t ∈ ρ 0, t ∈ ρ 1 ∧ ∃ u ∈ ran t, ZFSet.pair (ρ 4) u ∈ t ∧
        ∃ a ∈ ρ 3, ∃ b ∈ ρ 3, ZFSet.pair a b ∈ ρ 2 ∧ a ⊆ u ∧ b ⊆ ρ 5) ∧
      ∀ t ∈ ρ 1, (∃ u ∈ ran t, ZFSet.pair (ρ 4) u ∈ t ∧
        ∃ a ∈ ρ 3, ∃ b ∈ ρ 3, ZFSet.pair a b ∈ ρ 2 ∧ a ⊆ u ∧ b ⊆ ρ 5) → t ∈ ρ 0) :=
    ((PureDelta0.ball 0 ((PureDelta0.mem 0 2).and (hCond.reindex sh))).and
     (PureDelta0.ball 1 ((hCond.reindex sh).imp (PureDelta0.mem 0 1)))).of_iff fun _ => by
      simp only [Function.comp_apply, envCons_zero, envCons_succ, sh]
  obtain ⟨φ, _, hφ⟩ := hPD
  let ρP : ℕ → ZFSet.{u} := fun | 0 => U | 1 => B | 2 => finSeqs ZFSet.omega.{u} | 3 => j | _ => x
  refine elemSubmodel_mem_of_unique_def hEl (φ := φ) (ρ := ρP)
    (fun i => by rcases i with _ | _ | _ | _ | _ <;> assumption) hWH fun A hAH => ?_
  rw [hφ { z | z ∈ heredCardLtIn M θ } (fun _ _ hu hv => hHTrans _ hu hv) (envCons A ρP)
    (fun i => by
      rcases i with _ | _ | _ | _ | _ | _ <;>
        [exact hAH; exact hUH; exact hEl.1 hBN; exact hEl.1 hFSWN;
         exact hEl.1 hjN; exact hEl.1 hxN])]
  simp only [envCons_zero, envCons_succ, ρP]
  constructor
  · rintro ⟨h1, h2⟩; ext t; rw [ZFSet.mem_sep]
    exact ⟨fun htA => let ⟨htU, hEx⟩ := h1 t htA; ⟨htU, (hIff t htU).mpr hEx⟩,
      fun ⟨htU, hOp⟩ => h2 t htU ((hIff t htU).mp hOp)⟩
  · rintro rfl
    exact ⟨fun t ht => let ⟨htU, hOp⟩ := ZFSet.mem_sep.mp ht; ⟨htU, (hIff t htU).mp hOp⟩,
      fun t htU hEx => ZFSet.mem_sep.mpr ⟨htU, (hIff t htU).mpr hEx⟩⟩

/-- Helper: the `K₁`-homogeneous set `Z` in the OCA ccc induction lies in `N ≺ H(θ)`. -/
private theorem oca_elemSubmodel_Z_mem {M : Set ZFSet.{u}} [TransitiveModel M]
    {θ N X B W' j : ZFSet.{u}} (hθM : θ ∈ M) (hθReg : IsRegularCardinalIn M θ)
    (hEl : IsElemSubmodel (heredCardLtIn M θ) N)
    (hXN : X ∈ N) (hBN : B ∈ N) (hFSWN : finSeqs ZFSet.omega.{u} ∈ N)
    (hW'N : W' ∈ N) (hjN : j ∈ N)
    (hW'Fn : ∀ t ∈ W', IsFunction t ∧ j ∈ dom t) :
    ZFSet.sep (fun x =>
      (∀ v ∈ finSeqs ZFSet.omega.{u}, v ⊆ x → ∃ t ∈ W', v ⊆ apply t j) ∧
      ∀ t ∈ W', ¬ OCAOpenPair B (apply t j) x) X ∈ N := by
  have hHTrans := heredCardLtIn_isTransitive hθM hθReg.1
  have hXH := hEl.1 hXN
  have hXM := ((mem_heredCardLtIn hθM hθReg.1).mp hXH).1
  have hBM := ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hBN)).1
  have hFSWM : finSeqs ZFSet.omega.{u} ∈ M := finSeqs_mem_of_mem TransitiveModel.omega_mem
  have hW'M := ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hW'N)).1
  have hjM := ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hjN)).1
  have hIff1 : ∀ x, (∀ v ∈ finSeqs ZFSet.omega.{u}, v ⊆ x → ∃ t ∈ W', v ⊆ apply t j) ↔
      ∀ v ∈ finSeqs ZFSet.omega.{u}, v ⊆ x →
        ∃ t ∈ W', ∃ u ∈ ran t, ZFSet.pair j u ∈ t ∧ v ⊆ u := fun x =>
    forall_congr' fun v => imp_congr_right fun _ => imp_congr_right fun _ =>
      exists_congr fun t => and_congr_right fun ht =>
        ⟨fun h => let hpr := pair_apply_mem (hW'Fn t ht).1 (hW'Fn t ht).2
           ⟨apply t j, mem_ran.mpr ⟨j, hpr⟩, hpr, h⟩,
         fun ⟨u, _, hju, h⟩ => by rwa [apply_eq_of_mem (hW'Fn t ht).1 hju]⟩
  have hIff2 : ∀ x, (∀ t ∈ W', ¬ OCAOpenPair B (apply t j) x) ↔
      ∀ t ∈ W', ∀ u ∈ ran t, ZFSet.pair j u ∈ t → ¬ OCAOpenPair B u x := fun x =>
    forall_congr' fun t => imp_congr_right fun ht =>
      ⟨fun h u _ hju => by rw [← apply_eq_of_mem (hW'Fn t ht).1 hju]; exact h,
       fun h => let hpr := pair_apply_mem (hW'Fn t ht).1 (hW'Fn t ht).2
         h (apply t j) (mem_ran.mpr ⟨j, hpr⟩) hpr⟩
  let Z := ZFSet.sep (fun x =>
    (∀ v ∈ finSeqs ZFSet.omega.{u}, v ⊆ x → ∃ t ∈ W', v ⊆ apply t j) ∧
    ∀ t ∈ W', ¬ OCAOpenPair B (apply t j) x) X
  have hCond : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      -- `0=x, 1=B, 2=fsW, 3=W', 4=j`
      (∀ v ∈ ρ 2, v ⊆ ρ 0 → ∃ t ∈ ρ 3, ∃ u ∈ ran t, ZFSet.pair (ρ 4) u ∈ t ∧ v ⊆ u) ∧
      ∀ t ∈ ρ 3, ∀ u ∈ ran t, ZFSet.pair (ρ 4) u ∈ t →
        ¬ (∃ a ∈ ρ 2, ∃ b ∈ ρ 2, ZFSet.pair a b ∈ ρ 1 ∧ a ⊆ u ∧ b ⊆ ρ 0)) :=
    (PureDelta0.ball 2 ((PureDelta0.subset 0 1).imp
      (PureDelta0.bex 4 (PureDelta0.bex_ran 0
        ((PureDelta0.pair_mem 7 0 1).and (PureDelta0.subset 2 0)))))).and
    (PureDelta0.ball 3 (PureDelta0.ball_ran 0 ((PureDelta0.pair_mem 6 0 1).imp
      (PureDelta0.bex 4 (PureDelta0.bex 5 ((PureDelta0.pair_mem 1 0 5).and
        ((PureDelta0.subset 1 2).and (PureDelta0.subset 0 4))))).not)))
  have hZM : Z ∈ M := by
    have hD := hCond.toDefinable1 (M := M) [B, finSeqs ZFSet.omega.{u}, W', j] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD.of_iff fun ρ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ, OCAOpenPair]
      exact and_congr (hIff1 (ρ 0)).symm (hIff2 (ρ 0)).symm) hXM
  have hZH : Z ∈ heredCardLtIn M θ :=
    subset_mem_heredCardLtIn_of_mem hθM hθReg.1 hZM hXH ZFSet.sep_subset
  let sh : ℕ → ℕ := fun | 0 => 0 | 1 => 3 | 2 => 4 | 3 => 5 | _ => 6
  have hPD : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      -- `0=A, 1=X, 2=B, 3=fsW, 4=W', 5=j`
      (∀ x ∈ ρ 0, x ∈ ρ 1 ∧
        (∀ v ∈ ρ 3, v ⊆ x → ∃ t ∈ ρ 4, ∃ u ∈ ran t, ZFSet.pair (ρ 5) u ∈ t ∧ v ⊆ u) ∧
        ∀ t ∈ ρ 4, ∀ u ∈ ran t, ZFSet.pair (ρ 5) u ∈ t →
          ¬ (∃ a ∈ ρ 3, ∃ b ∈ ρ 3, ZFSet.pair a b ∈ ρ 2 ∧ a ⊆ u ∧ b ⊆ x)) ∧
      ∀ x ∈ ρ 1,
        ((∀ v ∈ ρ 3, v ⊆ x → ∃ t ∈ ρ 4, ∃ u ∈ ran t, ZFSet.pair (ρ 5) u ∈ t ∧ v ⊆ u) ∧
         ∀ t ∈ ρ 4, ∀ u ∈ ran t, ZFSet.pair (ρ 5) u ∈ t →
           ¬ (∃ a ∈ ρ 3, ∃ b ∈ ρ 3, ZFSet.pair a b ∈ ρ 2 ∧ a ⊆ u ∧ b ⊆ x)) → x ∈ ρ 0) :=
    ((PureDelta0.ball 0 ((PureDelta0.mem 0 2).and (hCond.reindex sh))).and
     (PureDelta0.ball 1 ((hCond.reindex sh).imp (PureDelta0.mem 0 1)))).of_iff fun _ => by
      simp only [Function.comp_apply, envCons_zero, envCons_succ, sh]
  obtain ⟨φ, _, hφ⟩ := hPD
  let ρP : ℕ → ZFSet.{u} := fun | 0 => X | 1 => B | 2 => finSeqs ZFSet.omega.{u} | 3 => W' | _ => j
  refine elemSubmodel_mem_of_unique_def hEl (φ := φ) (ρ := ρP)
    (fun i => by rcases i with _ | _ | _ | _ | _ <;> assumption) hZH fun A hAH => ?_
  rw [hφ { z | z ∈ heredCardLtIn M θ } (fun _ _ hu hv => hHTrans _ hu hv) (envCons A ρP)
    (fun i => by
      rcases i with _ | _ | _ | _ | _ | _ <;>
        [exact hAH; exact hXH; exact hEl.1 hBN; exact hEl.1 hFSWN;
         exact hEl.1 hW'N; exact hEl.1 hjN])]
  simp only [envCons_zero, envCons_succ, ρP]
  constructor
  · rintro ⟨h1, h2⟩; ext x; rw [ZFSet.mem_sep]
    exact ⟨fun hxA => let ⟨hxX, hc1, hc2⟩ := h1 x hxA
        ⟨hxX, (hIff1 x).mpr hc1, (hIff2 x).mpr hc2⟩,
      fun ⟨hxX, hc1, hc2⟩ => h2 x hxX ⟨(hIff1 x).mp hc1, (hIff2 x).mp hc2⟩⟩
  · rintro rfl
    exact ⟨fun x hx => let ⟨hxX, hc1, hc2⟩ := ZFSet.mem_sep.mp hx
        ⟨hxX, (hIff1 x).mp hc1, (hIff2 x).mp hc2⟩,
      fun x hxX ⟨hc1, hc2⟩ => ZFSet.mem_sep.mpr ⟨hxX, (hIff1 x).mpr hc1, (hIff2 x).mpr hc2⟩⟩

/-- Two finite prefixes `v, w ∈ finSeqs ω` of the same function `x : ω → ω` are comparable. -/
private theorem finSeq_subset_linear_of_subset {x v w : ZFSet.{u}}
    (hvFS : v ∈ finSeqs ZFSet.omega.{u}) (hwFS : w ∈ finSeqs ZFSet.omega.{u})
    (hvx : v ⊆ x) (hwx : w ⊆ x) (hxFn : IsFunction x) : v ⊆ w ∨ w ⊆ v := by
  obtain ⟨mv, hmvW, hvF⟩ := mem_finSeqs.mp hvFS
  obtain ⟨mw, hmwW, hwF⟩ := mem_finSeqs.mp hwFS
  obtain ⟨nv, rfl⟩ := mem_omega_iff.mp hmvW
  obtain ⟨nw, rfl⟩ := mem_omega_iff.mp hmwW
  rcases le_total nv nw with hle | hle
  · left; intro z hz
    obtain ⟨j, hjv, a, _, rfl⟩ := ZFSet.mem_prod.mp (hvF.1 hz)
    have hjw : j ∈ zfNat.{u} nw := by
      obtain ⟨k, rfl⟩ := mem_omega_iff.mp
        (isOrdinal_omega.isTransitive.mem_trans hjv (zfNat_mem_omega nv))
      exact zfNat_mem_iff.mpr (by have := zfNat_mem_iff.mp hjv; omega)
    obtain ⟨b, hjb, _⟩ := hwF.2 j hjw
    have hab : a = b := hxFn.2 j a b (hvx hz) (hwx hjb)
    exact hab ▸ hjb
  · right; intro z hz
    obtain ⟨j, hjw, a, _, rfl⟩ := ZFSet.mem_prod.mp (hwF.1 hz)
    have hjv : j ∈ zfNat.{u} nv := by
      obtain ⟨k, rfl⟩ := mem_omega_iff.mp
        (isOrdinal_omega.isTransitive.mem_trans hjw (zfNat_mem_omega nw))
      exact zfNat_mem_iff.mpr (by have := zfNat_mem_iff.mp hjw; omega)
    obtain ⟨b, hjb, _⟩ := hvF.2 j hjv
    have hab : a = b := hxFn.2 j a b (hwx hz) (hvx hjb)
    exact hab ▸ hjb

/-- Helper: pick a uniform prefix length `L : ℕ` separating all off-diagonal pairs of a
`K₀`-clique `s : m → X`. -/
private theorem oca_pick_offdiag_prefix {M : Set ZFSet.{u}} [TransitiveModel M]
    {X B s : ZFSet.{u}} {m : ℕ}
    (hXSub : X ⊆ TransitiveModel.funsIn M ZFSet.omega.{u} ZFSet.omega.{u})
    (hsFunc : ZFSet.IsFunc (zfNat.{u} m) X s)
    (hsClique : ∀ i < m, ∀ j < m, i ≠ j →
      OCAOpenPair B (apply s (zfNat.{u} i)) (apply s (zfNat.{u} j))) :
    ∃ L : ℕ,
      (∀ i < m, restrict (apply s (zfNat.{u} i)) (zfNat.{u} L) ∈ finSeqs ZFSet.omega.{u} ∧
        restrict (apply s (zfNat.{u} i)) (zfNat.{u} L) ⊆ apply s (zfNat.{u} i)) ∧
      ∀ i < m, ∀ j < m, i ≠ j →
        ∀ x y, restrict (apply s (zfNat.{u} i)) (zfNat.{u} L) ⊆ x →
          restrict (apply s (zfNat.{u} j)) (zfNat.{u} L) ⊆ y → OCAOpenPair B x y := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hOffL : ∀ i < m, ∀ j < m, i ≠ j →
      ∃ L : ℕ, ∀ x y, restrict (apply s (zfNat.{u} i)) (zfNat.{u} L) ⊆ x →
        restrict (apply s (zfNat.{u} j)) (zfNat.{u} L) ⊆ y → OCAOpenPair B x y := by
    intro i hi j hj hij
    obtain ⟨a, haFS, b, hbFS, habB, has, hbs⟩ := hsClique i hi j hj hij
    obtain ⟨ma, hmaW, haF⟩ := mem_finSeqs.mp haFS
    obtain ⟨mb, hmbW, hbF⟩ := mem_finSeqs.mp hbFS
    obtain ⟨na, rfl⟩ := mem_omega_iff.mp hmaW
    obtain ⟨nb, rfl⟩ := mem_omega_iff.mp hmbW
    refine ⟨max na nb, fun x y hx hy => ⟨a, haFS, b, hbFS, habB,
      fun _ hz => hx (finSeq_subset_restrict_of_subset haF has (fun _ h => by
        obtain ⟨r, rfl⟩ := mem_omega_iff.mp
          (isOrdinal_omega.isTransitive.mem_trans h (zfNat_mem_omega na))
        exact zfNat_mem_iff.mpr (by have := zfNat_mem_iff.mp h; omega)) hz),
      fun _ hz => hy (finSeq_subset_restrict_of_subset hbF hbs (fun _ h => by
        obtain ⟨r, rfl⟩ := mem_omega_iff.mp
          (isOrdinal_omega.isTransitive.mem_trans h (zfNat_mem_omega nb))
        exact zfNat_mem_iff.mpr (by have := zfNat_mem_iff.mp h; omega)) hz)⟩⟩
  let getL (i j : ℕ) : ℕ := open Classical in
    if h : i < m ∧ j < m ∧ i ≠ j then Classical.choose (hOffL i h.1 j h.2.1 h.2.2) else 0
  let L := (Finset.range m).sup fun i => (Finset.range m).sup fun j => getL i j
  refine ⟨L, fun i hi => ?_, fun i hi j hj hij x y hx hy => ?_⟩
  · have hsiX : apply s (zfNat.{u} i) ∈ X := apply_mem_codomain hsFunc (zfNat_mem_iff.mpr hi)
    have hsiF := ((TransitiveModel.mem_funsIn hW hW).mp (hXSub hsiX)).2
    refine ⟨mem_finSeqs.mpr ⟨zfNat L, zfNat_mem_omega L,
      ⟨fun z hz => by
         obtain ⟨hzs, j, hjL, v, rfl⟩ := mem_restrict.mp hz
         exact ZFSet.pair_mem_prod.mpr ⟨hjL, (ZFSet.pair_mem_prod.mp (hsiF.1 hzs)).2⟩,
       fun j hjL => by
         obtain ⟨v, hjv, hu⟩ := hsiF.2 j
           (isOrdinal_omega.isTransitive.mem_trans hjL (zfNat_mem_omega L))
         exact ⟨v, pair_mem_restrict.mpr ⟨hjv, hjL⟩,
           fun v' hv' => hu v' (pair_mem_restrict.mp hv').1⟩⟩⟩,
      fun _ hz => (mem_restrict.mp hz).1⟩
  · have hle : getL i j ≤ L := le_trans
      (Finset.le_sup (f := fun j' => getL i j') (Finset.mem_range.mpr hj))
      (Finset.le_sup (f := fun i' => (Finset.range m).sup (fun j' => getL i' j'))
        (Finset.mem_range.mpr hi))
    have hgetEq : getL i j = Classical.choose (hOffL i hi j hj hij) := by
      dsimp only [getL]; split_ifs with h
      · rfl
      · exact (h ⟨hi, hj, hij⟩).elim
    have hLsub : zfNat.{u} (Classical.choose (hOffL i hi j hj hij)) ⊆ zfNat.{u} L := fun z hz => by
      obtain ⟨r, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive.mem_trans hz
        (zfNat_mem_omega (Classical.choose (hOffL i hi j hj hij))))
      exact zfNat_mem_iff.mpr (by have := zfNat_mem_iff.mp hz; omega)
    exact Classical.choose_spec (hOffL i hi j hj hij) x y
      (fun z hz => by
        obtain ⟨hzs, a, ha, b, rfl⟩ := mem_restrict.mp hz
        exact hx (pair_mem_restrict.mpr ⟨hzs, hLsub ha⟩))
      (fun z hz => by
        obtain ⟨hzs, a, ha, b, rfl⟩ := mem_restrict.mp hz
        exact hy (pair_mem_restrict.mpr ⟨hzs, hLsub ha⟩))

/-- Helper: shrink `W₀ ∈ N` by a prefix tuple `u0 : Fin m → finSeqs ω`, preserving membership in
`N` and closure of `s`. -/
private theorem oca_shrink_W0_by_prefix {M : Set ZFSet.{u}} [TransitiveModel M]
    {θ N X s W₀ : ZFSet.{u}} {m : ℕ} {u0 : ℕ → ZFSet.{u}}
    (hθM : θ ∈ M) (hθReg : IsRegularCardinalIn M θ) (hWθ : ZFSet.omega.{u} ∈ θ)
    (hEl : IsElemSubmodel (heredCardLtIn M θ) N)
    (hXSub : X ⊆ TransitiveModel.funsIn M ZFSet.omega.{u} ZFSet.omega.{u})
    (hXN : X ∈ N) (hFSWN : finSeqs ZFSet.omega.{u} ∈ N) (hW₀N : W₀ ∈ N)
    (hsFunc : ZFSet.IsFunc (zfNat.{u} m) X s)
    (hW₀Func : ∀ t ∈ W₀, ZFSet.IsFunc (zfNat.{u} m) X t)
    (hu0Props : ∀ i < m, u0 i ∈ finSeqs ZFSet.omega.{u} ∧ u0 i ⊆ apply s (zfNat.{u} i))
    (hCl₀ : ∀ u : ℕ → ZFSet.{u},
      (∀ i < m, u i ∈ finSeqs ZFSet.omega.{u} ∧ u i ⊆ apply s (zfNat.{u} i)) →
      ∃ t ∈ W₀, ∀ i < m, u i ⊆ apply t (zfNat.{u} i)) :
    ∃ Wm ∈ N, Wm ⊆ W₀ ∧
      (∀ t ∈ Wm, ∀ i < m, u0 i ⊆ apply t (zfNat.{u} i)) ∧
      ∀ u : ℕ → ZFSet.{u},
        (∀ i < m, u i ∈ finSeqs ZFSet.omega.{u} ∧ u i ⊆ apply s (zfNat.{u} i)) →
        ∃ t ∈ Wm, ∀ i < m, u i ⊆ apply t (zfNat.{u} i) := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hFSWSub : finSeqs ZFSet.omega.{u} ⊆ N :=
    elemSubmodel_countable_subset hθM hθReg hWθ hEl hFSWN isCountableIn_finSeqs_omega_in
  have hNatInN : ∀ k : ℕ, zfNat.{u} k ∈ N := fun k =>
    elemSubmodel_omega_subset hθM hθReg hWθ hEl ⟨X, hXN⟩ (zfNat_mem_omega k)
  suffices hR : ∀ r ≤ m, ∃ Wr ∈ N, Wr ⊆ W₀ ∧
      ∀ t, t ∈ Wr ↔ t ∈ W₀ ∧ ∀ i < r, u0 i ⊆ apply t (zfNat.{u} i) by
    obtain ⟨Wm, hWmN, hWmSub, hWmIff⟩ := hR m le_rfl
    refine ⟨Wm, hWmN, hWmSub, fun t ht => ((hWmIff t).mp ht).2, fun u hu => ?_⟩
    let u' (i : ℕ) : ZFSet.{u} := open Classical in
      if h : i < m then if u i ⊆ u0 i then u0 i else u i else ∅
    have hu' : ∀ i < m, u' i ∈ finSeqs ZFSet.omega.{u} ∧ u' i ⊆ apply s (zfNat.{u} i) := by
      intro i hi; dsimp only [u']; simp only [hi, ↓reduceDIte]; split_ifs
      · exact hu0Props i hi
      · exact hu i hi
    obtain ⟨t, htW₀, htu'⟩ := hCl₀ u' hu'
    have hBoth : ∀ i < m, u i ⊆ apply t (zfNat.{u} i) ∧ u0 i ⊆ apply t (zfNat.{u} i) := by
      intro i hi
      have hsiFn := isFunction_of_isFunc ((TransitiveModel.mem_funsIn hW hW).mp
        (hXSub (apply_mem_codomain hsFunc (zfNat_mem_iff.mpr hi)))).2
      have h1 := htu' i hi; dsimp only [u'] at h1; simp only [hi, ↓reduceDIte] at h1
      by_cases hsub : u i ⊆ u0 i
      · simp only [hsub, ↓reduceIte] at h1; exact ⟨fun _ hz => h1 (hsub hz), h1⟩
      · simp only [hsub, ↓reduceIte] at h1
        rcases finSeq_subset_linear_of_subset (hu i hi).1 (hu0Props i hi).1 (hu i hi).2
          (hu0Props i hi).2 hsiFn with hle | hge
        · exact (hsub hle).elim
        · exact ⟨h1, fun _ hz => h1 (hge hz)⟩
    exact ⟨t, (hWmIff t).mpr ⟨htW₀, fun i hi => (hBoth i hi).2⟩, fun i hi => (hBoth i hi).1⟩
  intro r hr; induction r with
  | zero => exact ⟨W₀, hW₀N, fun _ h => h, fun t => ⟨fun h => ⟨h, fun _ hi => by omega⟩, And.left⟩⟩
  | succ r ih =>
    obtain ⟨Wr, hWrN, hWrSub, hWrIff⟩ := ih (Nat.le_of_succ_le hr)
    have hFn : ∀ t ∈ Wr, IsFunction t ∧ zfNat.{u} r ∈ dom t := fun t ht =>
      ⟨isFunction_of_isFunc (hW₀Func t (hWrSub ht)),
       (dom_eq_of_isFunc (hW₀Func t (hWrSub ht))).symm ▸ zfNat_mem_iff.mpr hr⟩
    refine ⟨ZFSet.sep (fun t => u0 r ⊆ apply t (zfNat.{u} r)) Wr,
      oca_elemSubmodel_sep_prefix_mem hθM hθReg hEl hWrN (hFSWSub (hu0Props r hr).1)
        (hNatInN r) hFn, fun _ h => hWrSub (ZFSet.sep_subset h), fun t => ?_⟩
    rw [ZFSet.mem_sep, hWrIff t]
    exact ⟨fun ⟨⟨h0, hlt⟩, hr'⟩ => ⟨h0, fun i hi => by
        rcases Nat.lt_succ_iff_lt_or_eq.mp hi with h1 | rfl <;> [exact hlt i h1; exact hr']⟩,
      fun ⟨h0, hall⟩ => ⟨⟨h0, fun i hi => hall i (Nat.lt_succ_of_lt hi)⟩,
        hall r (Nat.lt_succ_self r)⟩⟩

/-- Core descending induction for CCC of Todorčević's OCA poset: given `s` a `K₀`-clique in the
closure of `W₀ ∈ N_{e(0)}`, there exists `t ∈ W₀` with `OCAOpenPair B (t(i)) (s(j))` for all
`i, j < m`. -/
private theorem oca_find_compat_in_W0 {M : Set ZFSet.{u}} [TransitiveModel M]
    {θ R X B enum seq eX : ZFSet.{u}} (hθM : θ ∈ M) (hθReg : IsRegularCardinalIn M θ)
    (h1θ : aleph1In M ∈ θ)
    (hXSub : X ⊆ TransitiveModel.funsIn M ZFSet.omega.{u} ZFSet.omega.{u})
    (hNProps : ∀ α ∈ aleph1In M,
      let seed := ({X, B, finSeqs ZFSet.omega.{u}, ZFSet.omega.{u}, eX} : ZFSet.{u}) ∪
        (ran (restrict enum α) ∪ ran (restrict seq α))
      let Nα := skolemHull (heredCardLtIn M θ) R seed
      IsCountableElemSubmodel M Nα (heredCardLtIn M θ) ∧
      seed ⊆ Nα ∧
      ∀ A ∈ Nα, A ⊆ X → (∀ u ∈ A, ∀ v ∈ A, u ≠ v → ¬ OCAOpenPair B u v) → apply seq α ∉ A)
    (hseqFunc : ZFSet.IsFunc (aleph1In M) X seq)
    {m : ℕ} (hmPos : 0 < m) {e : ℕ → ZFSet.{u}}
    (he1 : ∀ i < m, e i ∈ aleph1In M)
    (heInc : ∀ i j, i < j → j < m → e i ∈ e j)
    {s W₀ : ZFSet.{u}} (hsFunc : ZFSet.IsFunc (zfNat.{u} m) X s)
    (hsEq : ∀ i < m, apply s (zfNat.{u} i) = apply seq (e i))
    (hsClique : ∀ i < m, ∀ j < m, i ≠ j →
      OCAOpenPair B (apply s (zfNat.{u} i)) (apply s (zfNat.{u} j)))
    (hW₀N : W₀ ∈ skolemHull (heredCardLtIn M θ) R
      (({X, B, finSeqs ZFSet.omega.{u}, ZFSet.omega.{u}, eX} : ZFSet.{u}) ∪
        (ran (restrict enum (e 0)) ∪ ran (restrict seq (e 0)))))
    (hW₀Func : ∀ t ∈ W₀, ZFSet.IsFunc (zfNat.{u} m) X t)
    (hCl₀ : ∀ u : ℕ → ZFSet.{u},
      (∀ i < m, u i ∈ finSeqs ZFSet.omega.{u} ∧ u i ⊆ apply s (zfNat.{u} i)) →
      ∃ t ∈ W₀, ∀ i < m, u i ⊆ apply t (zfNat.{u} i)) :
    ∃ t ∈ W₀, ∀ i < m, ∀ j < m, OCAOpenPair B (apply t (zfNat.{u} i)) (apply s (zfNat.{u} j)) := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hWθ : ZFSet.omega.{u} ∈ θ := hθReg.1.1.isTransitive.mem_trans omega_mem_aleph1In h1θ
  let seed (α : ZFSet.{u}) : ZFSet.{u} :=
    ({X, B, finSeqs ZFSet.omega.{u}, ZFSet.omega.{u}, eX} : ZFSet.{u}) ∪
      (ran (restrict enum α) ∪ ran (restrict seq α))
  let N (α : ZFSet.{u}) : ZFSet.{u} := skolemHull (heredCardLtIn M θ) R (seed α)
  have hBaseIn : ∀ α ∈ aleph1In M,
      X ∈ N α ∧ B ∈ N α ∧ finSeqs ZFSet.omega.{u} ∈ N α ∧ ZFSet.omega.{u} ∈ N α := fun α hα => by
    have hS := (hNProps α hα).2.1
    refine ⟨hS (ZFSet.mem_union.mpr (Or.inl (ZFSet.mem_insert _ _))),
      hS (ZFSet.mem_union.mpr (Or.inl (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert _ _)))),
      hS (ZFSet.mem_union.mpr (Or.inl (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _
        (ZFSet.mem_insert _ _))))),
      hS (ZFSet.mem_union.mpr (Or.inl (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _
        (ZFSet.mem_insert_of_mem _ (ZFSet.mem_pair.mpr (Or.inl rfl)))))))⟩
  have hN0El := (hNProps (e 0) (he1 0 hmPos)).1.2.2
  have hFSWSubN0 : finSeqs ZFSet.omega.{u} ⊆ N (e 0) :=
    elemSubmodel_countable_subset hθM hθReg hWθ hN0El (hBaseIn (e 0) (he1 0 hmPos)).2.2.1
      isCountableIn_finSeqs_omega_in
  have hNatInN : ∀ α ∈ aleph1In M, ∀ k : ℕ, zfNat.{u} k ∈ N α := fun α hα k =>
    elemSubmodel_omega_subset hθM hθReg hWθ (hNProps α hα).1.2.2 ⟨X, (hBaseIn α hα).1⟩
      (zfNat_mem_omega k)
  obtain ⟨L, hu0Props, hL⟩ := oca_pick_offdiag_prefix hXSub hsFunc hsClique
  let u0 (i : ℕ) : ZFSet.{u} := restrict (apply s (zfNat.{u} i)) (zfNat.{u} L)
  obtain ⟨Wm, hWmN, hWmSub, hWmU0, hWmCl⟩ := oca_shrink_W0_by_prefix hθM hθReg hWθ hN0El hXSub
    (hBaseIn (e 0) (he1 0 hmPos)).1 (hBaseIn (e 0) (he1 0 hmPos)).2.2.1 hW₀N hsFunc hW₀Func
    hu0Props hCl₀
  suffices hDiag :
      ∃ t ∈ Wm, ∀ i < m, OCAOpenPair B (apply t (zfNat.{u} i)) (apply s (zfNat.{u} i)) by
    obtain ⟨t, htWm, htDiag⟩ := hDiag
    refine ⟨t, hWmSub htWm, fun i hi j hj => ?_⟩
    by_cases hij : i = j
    · subst hij; exact htDiag i hi
    · exact hL i hi j hj hij _ _ (hWmU0 t htWm i hi) (hu0Props j hj).2
  by_contra hNoDiag; push Not at hNoDiag
  have hDesc : ∀ d ≤ m, ∃ W ∈ N (e 0), W ⊆ Wm ∧
      (∀ u : ℕ → ZFSet.{u},
        (∀ i < m, u i ∈ finSeqs ZFSet.omega.{u} ∧ u i ⊆ apply s (zfNat.{u} i)) →
        ∃ t ∈ W, ∀ i < m, u i ⊆ apply t (zfNat.{u} i)) ∧
      ∀ t ∈ W, ∃ i < m - d, ¬ OCAOpenPair B (apply t (zfNat.{u} i)) (apply s (zfNat.{u} i)) := by
    intro d hd; induction d with
    | zero => exact ⟨Wm, hWmN, fun _ h => h, hWmCl, fun t ht => hNoDiag t ht⟩
    | succ d ih =>
      obtain ⟨W, hWN0, hWSub, hWCl, hWBad⟩ := ih (Nat.le_of_succ_le hd)
      set k := m - (d + 1)
      have hkm : k < m := by omega
      have hmd : m - d = k + 1 := by omega
      have hEk1 : e k ∈ aleph1In M := he1 k hkm
      have hNEkEl := (hNProps (e k) hEk1).1.2.2
      have hN0SubNk : N (e 0) ⊆ N (e k) := by
        rcases Nat.eq_zero_or_pos k with hk0 | hkPos
        · rw [hk0]
        · have he0k : e 0 ∈ e k := heInc 0 k hkPos hkm
          have hOrdEk := isOrdinal_aleph1In.mem hEk1
          have hSdSub : seed (e 0) ⊆ seed (e k) := fun z hz => by
            rcases ZFSet.mem_union.mp hz with hb | hU
            · exact ZFSet.mem_union.mpr (Or.inl hb)
            · rcases ZFSet.mem_union.mp hU with hE | hR
              · obtain ⟨β, hβ⟩ := mem_ran.mp hE
                obtain ⟨h1, h2⟩ := pair_mem_restrict.mp hβ
                exact ZFSet.mem_union.mpr (Or.inr (ZFSet.mem_union.mpr (Or.inl (mem_ran.mpr
                  ⟨β, pair_mem_restrict.mpr
                    ⟨h1, hOrdEk.isTransitive.mem_trans h2 he0k⟩⟩))))
              · obtain ⟨β, hβ⟩ := mem_ran.mp hR
                obtain ⟨h1, h2⟩ := pair_mem_restrict.mp hβ
                exact ZFSet.mem_union.mpr (Or.inr (ZFSet.mem_union.mpr (Or.inr (mem_ran.mpr
                  ⟨β, pair_mem_restrict.mpr
                    ⟨h1, hOrdEk.isTransitive.mem_trans h2 he0k⟩⟩))))
          have hHSub : ∀ α ∈ aleph1In M, seed α ⊆ heredCardLtIn M θ := fun α hα z hz =>
            (hNProps α hα).1.2.2.1 ((hNProps α hα).2.1 hz)
          exact skolemHull_mono (hHSub (e 0) (he1 0 hmPos)) (hHSub (e k) hEk1) hSdSub
      have hWNk : W ∈ N (e k) := hN0SubNk hWN0
      have hW'Ex : ∃ W' ∈ N (e k), W' ⊆ W ∧
          ∀ t, t ∈ W' ↔ t ∈ W ∧ ∀ i < k,
            OCAOpenPair B (apply t (zfNat.{u} i)) (apply s (zfNat.{u} i)) := by
        suffices hR : ∀ r ≤ k, ∃ Wr ∈ N (e k), Wr ⊆ W ∧
            ∀ t, t ∈ Wr ↔ t ∈ W ∧ ∀ i < r,
              OCAOpenPair B (apply t (zfNat.{u} i)) (apply s (zfNat.{u} i)) from hR k le_rfl
        intro r hr; induction r with
        | zero =>
          exact ⟨W, hWNk, fun _ h => h, fun t => ⟨fun h => ⟨h, fun _ hi => by omega⟩, And.left⟩⟩
        | succ r ihr =>
          obtain ⟨Wr, hWrN, hWrSub, hWrIff⟩ := ihr (Nat.le_of_succ_le hr)
          have hrm : r < m := lt_trans hr hkm
          have hsrN : apply s (zfNat.{u} r) ∈ N (e k) := by
            rw [hsEq r hrm]
            exact (hNProps (e k) hEk1).2.1 (ZFSet.mem_union.mpr (Or.inr (ZFSet.mem_union.mpr
              (Or.inr (mem_ran.mpr ⟨e r, pair_mem_restrict.mpr
                ⟨pair_apply_mem (isFunction_of_isFunc hseqFunc)
                  ((dom_eq_of_isFunc hseqFunc).symm ▸ he1 r hrm), heInc r k hr hkm⟩⟩)))))
          have hFn : ∀ t ∈ Wr, IsFunction t ∧ zfNat.{u} r ∈ dom t := fun t ht =>
            ⟨isFunction_of_isFunc (hW₀Func t (hWmSub (hWSub (hWrSub ht)))),
             (dom_eq_of_isFunc (hW₀Func t (hWmSub (hWSub (hWrSub ht))))).symm ▸
               zfNat_mem_iff.mpr hrm⟩
          refine ⟨ZFSet.sep
              (fun t => OCAOpenPair B (apply t (zfNat.{u} r)) (apply s (zfNat.{u} r))) Wr,
            oca_elemSubmodel_sep_openPair_mem hθM hθReg hNEkEl hWrN (hBaseIn (e k) hEk1).2.1
              (hBaseIn (e k) hEk1).2.2.1 (hNatInN (e k) hEk1 r) hsrN hFn,
            fun _ h => hWrSub (ZFSet.sep_subset h), fun t => ?_⟩
          rw [ZFSet.mem_sep, hWrIff t]
          exact ⟨fun ⟨⟨h0, hlt⟩, hr'⟩ => ⟨h0, fun i hi => by
              rcases Nat.lt_succ_iff_lt_or_eq.mp hi with h1 | rfl <;> [exact hlt i h1; exact hr']⟩,
            fun ⟨h0, hall⟩ => ⟨⟨h0, fun i hi => hall i (Nat.lt_succ_of_lt hi)⟩,
              hall r (Nat.lt_succ_self r)⟩⟩
      obtain ⟨W', hW'Nk, hW'Sub, hW'Iff⟩ := hW'Ex
      have hW'Fn : ∀ t ∈ W', IsFunction t ∧ zfNat.{u} k ∈ dom t := fun t ht =>
        ⟨isFunction_of_isFunc (hW₀Func t (hWmSub (hWSub (hW'Sub ht)))),
         (dom_eq_of_isFunc (hW₀Func t (hWmSub (hWSub (hW'Sub ht))))).symm ▸ zfNat_mem_iff.mpr hkm⟩
      let Z := ZFSet.sep (fun x =>
        (∀ v ∈ finSeqs ZFSet.omega.{u}, v ⊆ x → ∃ t ∈ W', v ⊆ apply t (zfNat.{u} k)) ∧
        ∀ t ∈ W', ¬ OCAOpenPair B (apply t (zfNat.{u} k)) x) X
      have hZNk : Z ∈ N (e k) := oca_elemSubmodel_Z_mem hθM hθReg hNEkEl (hBaseIn (e k) hEk1).1
        (hBaseIn (e k) hEk1).2.1 (hBaseIn (e k) hEk1).2.2.1 hW'Nk (hNatInN (e k) hEk1 k) hW'Fn
      have hZHom : ∀ x ∈ Z, ∀ y ∈ Z, x ≠ y → ¬ OCAOpenPair B x y := by
        intro x hxZ y hyZ _ ⟨a, haFS, b, hbFS, habB, hax, hby⟩
        obtain ⟨t, htW', hat⟩ := (ZFSet.mem_sep.mp hxZ).2.1 a haFS hax
        exact (ZFSet.mem_sep.mp hyZ).2.2 t htW' ⟨a, haFS, b, hbFS, habB, hat, hby⟩
      have hskNotZ : apply s (zfNat.{u} k) ∉ Z := by
        rw [hsEq k hkm]; exact (hNProps (e k) hEk1).2.2 Z hZNk ZFSet.sep_subset hZHom
      have hskBad : ∀ t ∈ W', ¬ OCAOpenPair B (apply t (zfNat.{u} k)) (apply s (zfNat.{u} k)) := by
        intro t htW' hOp; obtain ⟨htW, htLt⟩ := (hW'Iff t).mp htW'
        obtain ⟨i, hi, hiNot⟩ := hWBad t htW; rw [hmd] at hi
        rcases Nat.lt_succ_iff_lt_or_eq.mp hi with h1 | rfl
        · exact hiNot (htLt i h1)
        · exact hiNot hOp
      have hskX : apply s (zfNat.{u} k) ∈ X := apply_mem_codomain hsFunc (zfNat_mem_iff.mpr hkm)
      have hExV : ∃ v ∈ finSeqs ZFSet.omega.{u}, v ⊆ apply s (zfNat.{u} k) ∧
          ∀ t ∈ W', ¬ (v ⊆ apply t (zfNat.{u} k)) := by
        by_contra hNoV; push Not at hNoV
        exact hskNotZ (ZFSet.mem_sep.mpr ⟨hskX, hNoV, hskBad⟩)
      obtain ⟨v, hvFS, hvs, hvNotW'⟩ := hExV
      have hWFn : ∀ t ∈ W, IsFunction t ∧ zfNat.{u} k ∈ dom t := fun t ht =>
        ⟨isFunction_of_isFunc (hW₀Func t (hWmSub (hWSub ht))),
         (dom_eq_of_isFunc (hW₀Func t (hWmSub (hWSub ht)))).symm ▸ zfNat_mem_iff.mpr hkm⟩
      refine ⟨ZFSet.sep (fun t => v ⊆ apply t (zfNat.{u} k)) W,
        oca_elemSubmodel_sep_prefix_mem hθM hθReg hN0El hWN0 (hFSWSubN0 hvFS)
          (hNatInN (e 0) (he1 0 hmPos) k) hWFn,
        fun _ h => hWSub (ZFSet.sep_subset h), fun u hu => ?_, fun t ht => ?_⟩
      · let u' (i : ℕ) : ZFSet.{u} := open Classical in
          if i = k then if u k ⊆ v then v else u k else u i
        have hu' : ∀ i < m, u' i ∈ finSeqs ZFSet.omega.{u} ∧ u' i ⊆ apply s (zfNat.{u} i) := by
          intro i hi; dsimp only [u']; split_ifs with h1 h2
          · subst h1; exact ⟨hvFS, hvs⟩
          · subst h1; exact hu k hi
          · exact hu i hi
        obtain ⟨t, htW, htu'⟩ := hWCl u' hu'
        have hskFn := isFunction_of_isFunc ((TransitiveModel.mem_funsIn hW hW).mp (hXSub hskX)).2
        have htk : u k ⊆ apply t (zfNat.{u} k) ∧ v ⊆ apply t (zfNat.{u} k) := by
          have h1 := htu' k hkm; dsimp only [u'] at h1; simp only [↓reduceIte] at h1
          by_cases hsub : u k ⊆ v
          · simp only [hsub, ↓reduceIte] at h1; exact ⟨fun _ hz => h1 (hsub hz), h1⟩
          · simp only [hsub, ↓reduceIte] at h1
            rcases finSeq_subset_linear_of_subset (hu k hkm).1 hvFS (hu k hkm).2 hvs hskFn with
              hle | hge
            · exact (hsub hle).elim
            · exact ⟨h1, fun _ hz => h1 (hge hz)⟩
        refine ⟨t, ZFSet.mem_sep.mpr ⟨htW, htk.2⟩, fun i hi => ?_⟩
        by_cases hik : i = k
        · subst hik; exact htk.1
        · have h1 := htu' i hi; dsimp only [u'] at h1; simpa only [ge_iff_le, hik,
            ↓reduceIte] using h1
      · obtain ⟨htW, hvt⟩ := ZFSet.mem_sep.mp ht
        by_contra hAll; push Not at hAll
        exact hvNotW' t ((hW'Iff t).mpr ⟨htW, hAll⟩) hvt
  obtain ⟨W, _, _, hWCl, hWBad⟩ := hDesc m le_rfl
  have h0FS : (∅ : ZFSet.{u}) ∈ finSeqs ZFSet.omega.{u} := mem_finSeqs.mpr ⟨∅, ZFSet.omega_zero,
    ⟨fun _ h => (ZFSet.notMem_empty _ h).elim, fun _ h => (ZFSet.notMem_empty _ h).elim⟩⟩
  obtain ⟨t, htW, _⟩ :=
    hWCl (fun _ => ∅) (fun _ _ => ⟨h0FS, fun _ h => (ZFSet.notMem_empty _ h).elim⟩)
  obtain ⟨i, hi, _⟩ := hWBad t htW
  omega

/-- Helper: every nonempty finite subset `F ⊆ aleph1In M` has a maximum element. -/
private theorem oca_exists_max_ordinal {M : Set ZFSet.{u}} [TransitiveModel M]
    {m : ℕ} {F f : ZFSet.{u}}
    (hFSub : F ⊆ aleph1In M) (hfBij : IsBijection (zfNat.{u} (m + 1)) F f) :
    ∃ αMax ∈ F, ∀ α ∈ F, α ≠ αMax → α ∈ αMax := by
  suffices hK : ∀ k ≤ m, ∃ α ∈ F, ∀ j ≤ k,
      apply f (zfNat.{u} j) = α ∨ apply f (zfNat.{u} j) ∈ α by
    obtain ⟨αMax, hαMaxF, hAll⟩ := hK m le_rfl
    refine ⟨αMax, hαMaxF, fun α hαF hne => ?_⟩
    obtain ⟨j, hj, hjα⟩ := hfBij.2.2 α hαF
    obtain ⟨jn, rfl⟩ := mem_omega_iff.mp
      (isOrdinal_omega.isTransitive.mem_trans hj (zfNat_mem_omega (m + 1)))
    have hjn : jn ≤ m := Nat.lt_succ_iff.mp (zfNat_mem_iff.mp hj)
    have hEq : α = apply f (zfNat.{u} jn) :=
      (apply_eq_of_mem (isFunction_of_isFunc hfBij.1.1) hjα).symm
    rcases hAll jn hjn with h1 | h2
    · exact (hne (hEq.trans h1)).elim
    · exact hEq ▸ h2
  intro k hk; induction k with
  | zero =>
    refine ⟨apply f (zfNat.{u} 0), apply_mem_codomain hfBij.1.1
      (zfNat_mem_iff.mpr (Nat.zero_lt_succ m)),
      fun j hj => Or.inl (by rw [Nat.eq_zero_of_le_zero hj])⟩
  | succ k ihk =>
    obtain ⟨α, hαF, hLe⟩ := ihk (Nat.le_of_succ_le hk)
    let β := apply f (zfNat.{u} (k + 1))
    have hβF : β ∈ F := apply_mem_codomain hfBij.1.1 (zfNat_mem_iff.mpr (Nat.lt_succ_of_le hk))
    rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph1In.mem (hFSub hαF))
        (isOrdinal_aleph1In.mem (hFSub hβF)) with hlt | hEq | hgt
    · refine ⟨β, hβF, fun j hj => ?_⟩
      rcases Nat.eq_or_lt_of_le hj with rfl | hjl
      · exact Or.inl rfl
      · rcases hLe j (Nat.lt_succ_iff.mp hjl) with h1 | h2
        · exact Or.inr (h1 ▸ hlt)
        · exact Or.inr ((isOrdinal_aleph1In.mem (hFSub hβF)).isTransitive.mem_trans h2 hlt)
    · refine ⟨α, hαF, fun j hj => ?_⟩
      rcases Nat.eq_or_lt_of_le hj with rfl | hjl
      · exact Or.inl hEq.symm
      · exact hLe j (Nat.lt_succ_iff.mp hjl)
    · refine ⟨α, hαF, fun j hj => ?_⟩
      rcases Nat.eq_or_lt_of_le hj with rfl | hjl
      · exact Or.inr hgt
      · exact hLe j (Nat.lt_succ_iff.mp hjl)

/-- Helper: every `m`-element subset `F ⊆ aleph1In M` admits a strictly increasing enumeration
`e : zfNat m → F` in `M`. -/
private theorem oca_sort_finite_ordinals {M : Set ZFSet.{u}} [TransitiveModel M] :
    ∀ (m : ℕ) {F : ZFSet.{u}}, F ∈ M → F ⊆ aleph1In M →
      (∃ f ∈ M, IsBijection (zfNat.{u} m) F f) →
      ∃ e ∈ M, ZFSet.IsFunc (zfNat.{u} m) F e ∧ ran e = F ∧
        ∀ i < m, ∀ j < m, i < j → apply e (zfNat.{u} i) ∈ apply e (zfNat.{u} j) := by
  intro m; induction m with
  | zero =>
    intro F _ _ ⟨f, _, hfBij⟩
    have hF0 : F = ∅ := ZFSet.ext fun z => by
      simp only [ZFSet.notMem_empty, iff_false]; intro hz
      obtain ⟨j, hj, _⟩ := hfBij.2.2 z hz
      exact ZFSet.notMem_empty _ hj
    subst hF0
    exact ⟨∅, TransitiveModel.empty_mem M,
      ⟨fun _ h => (ZFSet.notMem_empty _ h).elim, fun _ h => (ZFSet.notMem_empty _ h).elim⟩,
      ZFSet.ext fun _ => by simp [mem_ran], fun _ hi => by omega⟩
  | succ m ih =>
    intro F hFM hFSub ⟨f, hfM, hfBij⟩
    obtain ⟨αMax, hαMaxF, hαMax⟩ := oca_exists_max_ordinal hFSub hfBij
    let F' := F \ {αMax}
    have hαMaxM : αMax ∈ M := TransitiveModel.trans hFM hαMaxF
    have hF'M : F' ∈ M := TransitiveModel.sdiff_mem hFM (TransitiveModel.singleton_mem hαMaxM)
    -- Swap `αMax` to the top index `m` in `f` to get a bijection `zfNat m ↔ F'`.
    obtain ⟨j₀, hj₀, hj₀Max⟩ := hfBij.2.2 αMax hαMaxF
    let top := apply f (zfNat.{u} m)
    have htopF : top ∈ F := apply_mem_codomain hfBij.1.1 (zfNat_mem_iff.mpr (Nat.lt_succ_self m))
    have htopM : top ∈ M := TransitiveModel.trans hFM htopF
    have hj₀M : j₀ ∈ M := TransitiveModel.trans TransitiveModel.omega_mem
      (isOrdinal_omega.isTransitive.mem_trans hj₀ (zfNat_mem_omega (m + 1)))
    let f' := ZFSet.sep (fun pr => ∃ j ∈ zfNat.{u} m,
        (j = j₀ ∧ pr = ZFSet.pair j top) ∨ (j ≠ j₀ ∧ pr ∈ f ∧ ∃ y, pr = ZFSet.pair j y))
      (ZFSet.prod (zfNat.{u} m) F')
    have hmM : zfNat.{u} m ∈ M :=
      TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega m)
    have hf'M : f' ∈ M := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ j ∈ ρ 1, (j = ρ 2 ∧ ρ 0 = ZFSet.pair j (ρ 3)) ∨
            (j ≠ ρ 2 ∧ ρ 0 ∈ ρ 4 ∧ ∃ y ∈ ρ 5, ρ 0 = ZFSet.pair j y)) :=
        PureDelta0.bex 1 (((PureDelta0.eq 0 3).and (PureDelta0.isPair 0 4 1)).or
          ((PureDelta0.eq 0 3).not.and ((PureDelta0.mem 1 5).and
            (PureDelta0.bex 6 (PureDelta0.isPair 1 0 2)))))
      have hD := hRaw.toDefinable1 (M := M) [zfNat.{u} m, j₀, top, f, F'] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl <;> assumption)
      exact TransitiveModel.sep_mem_of_definable (hD.of_iff fun ρ _ => by
        simp only [envCons_zero, envCons_succ, envOfList,
          List.getD_cons_zero, List.getD_cons_succ]
        refine exists_congr fun j => and_congr_right fun _ => or_congr Iff.rfl
          (and_congr_right fun _ => and_congr_right fun hpr =>
            ⟨fun ⟨y, _, hp⟩ => ⟨y, hp⟩, fun ⟨y, hp⟩ => ?_⟩)
        exact ⟨y, by
          have hyF := (ZFSet.pair_mem_prod.mp (hfBij.1.1.1 (hp ▸ hpr))).2
          exact ZFSet.mem_sdiff.mpr ⟨hyF, fun hyS => by
            have hyEq := ZFSet.mem_singleton.mp hyS
            have hjeq := hfBij.1.2 j (ZFSet.mem_insert_of_mem _ (by assumption))
              j₀ hj₀ αMax hαMaxF (hyEq ▸ (hp ▸ hpr)) hj₀Max
            exact ‹j ≠ j₀› hjeq⟩, hp⟩) (TransitiveModel.prod_mem hmM hF'M)
    have hf'Func : ZFSet.IsFunc (zfNat.{u} m) F' f' := by
      refine ⟨ZFSet.sep_subset, fun j hj => ?_⟩
      · have hjS : j ∈ zfNat.{u} (m + 1) := ZFSet.mem_insert_of_mem _ hj
        by_cases hjj₀ : j = j₀
        · have htopNe : top ≠ αMax := fun hEq => by
            have h1 := hfBij.1.2 (zfNat m) (zfNat_mem_iff.mpr (Nat.lt_succ_self m)) j₀ hj₀ αMax
              hαMaxF (hEq ▸ pair_apply_mem (isFunction_of_isFunc hfBij.1.1)
                ((dom_eq_of_isFunc hfBij.1.1).symm ▸ zfNat_mem_iff.mpr (Nat.lt_succ_self m))) hj₀Max
            have hjm : zfNat.{u} m ∈ zfNat.{u} m := (hjj₀.trans h1.symm) ▸ hj
            have := zfNat_mem_iff.mp hjm; omega
          have htopF' : top ∈ F' :=
            ZFSet.mem_sdiff.mpr ⟨htopF, fun h => htopNe (ZFSet.mem_singleton.mp h)⟩
          refine ⟨top, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hj, htopF'⟩, j, hj,
            Or.inl ⟨hjj₀, rfl⟩⟩, fun v hv => ?_⟩
          obtain ⟨_, j', _, hOr⟩ := ZFSet.mem_sep.mp hv
          rcases hOr with ⟨_, hpq⟩ | ⟨hNe, _, _, hpq⟩
          · exact (ZFSet.pair_inj.mp hpq).2
          · exact (hNe ((ZFSet.pair_inj.mp hpq).1.symm.trans hjj₀)).elim
        · let v := apply f j
          have hvF : v ∈ F := apply_mem_codomain hfBij.1.1 hjS
          have hjv : ZFSet.pair j v ∈ f := pair_apply_mem (isFunction_of_isFunc hfBij.1.1)
            ((dom_eq_of_isFunc hfBij.1.1).symm ▸ hjS)
          have hvNe : v ≠ αMax := fun hEq => hjj₀
            (hfBij.1.2 j hjS j₀ hj₀ αMax hαMaxF (hEq ▸ hjv) hj₀Max)
          have hvF' : v ∈ F' :=
            ZFSet.mem_sdiff.mpr ⟨hvF, fun h => hvNe (ZFSet.mem_singleton.mp h)⟩
          refine ⟨v, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hj, hvF'⟩, j, hj,
            Or.inr ⟨hjj₀, hjv, v, rfl⟩⟩, fun v' hv' => ?_⟩
          obtain ⟨_, j', _, hOr⟩ := ZFSet.mem_sep.mp hv'
          rcases hOr with ⟨hEq, hpq⟩ | ⟨_, hpr, _, hpq⟩
          · exact (hjj₀ ((ZFSet.pair_inj.mp hpq).1.trans hEq)).elim
          · exact (isFunction_of_isFunc hfBij.1.1).2 j v' v hpr hjv
    have hf'Bij : IsBijection (zfNat.{u} m) F' f' := by
      refine ⟨⟨hf'Func, fun j₁ hj₁ j₂ hj₂ y hy h1 h2 => ?_⟩, ⟨hf'Func, fun y hy => ?_⟩⟩
      · obtain ⟨_, j₁', _, hOr1⟩ := ZFSet.mem_sep.mp h1
        obtain ⟨_, j₂', _, hOr2⟩ := ZFSet.mem_sep.mp h2
        rcases hOr1 with ⟨h1Eq, hp1⟩ | ⟨h1Ne, h1f, _, hp1⟩ <;>
        rcases hOr2 with ⟨h2Eq, hp2⟩ | ⟨h2Ne, h2f, _, hp2⟩
        · exact ((ZFSet.pair_inj.mp hp1).1.trans h1Eq).trans
            ((ZFSet.pair_inj.mp hp2).1.trans h2Eq).symm
        · have hyTop : y = top := (ZFSet.pair_inj.mp hp1).2
          have hjm := hfBij.1.2 j₂ (ZFSet.mem_insert_of_mem _ hj₂) (zfNat m)
            (zfNat_mem_iff.mpr (Nat.lt_succ_self m)) top htopF (hyTop ▸ h2f)
            (pair_apply_mem (isFunction_of_isFunc hfBij.1.1)
              ((dom_eq_of_isFunc hfBij.1.1).symm ▸ zfNat_mem_iff.mpr (Nat.lt_succ_self m)))
          have := zfNat_mem_iff.mp (hjm ▸ hj₂); omega
        · have hyTop : y = top := (ZFSet.pair_inj.mp hp2).2
          have hjm := hfBij.1.2 j₁ (ZFSet.mem_insert_of_mem _ hj₁) (zfNat m)
            (zfNat_mem_iff.mpr (Nat.lt_succ_self m)) top htopF (hyTop ▸ h1f)
            (pair_apply_mem (isFunction_of_isFunc hfBij.1.1)
              ((dom_eq_of_isFunc hfBij.1.1).symm ▸ zfNat_mem_iff.mpr (Nat.lt_succ_self m)))
          have := zfNat_mem_iff.mp (hjm ▸ hj₁); omega
        · exact hfBij.1.2 j₁ (ZFSet.mem_insert_of_mem _ hj₁) j₂ (ZFSet.mem_insert_of_mem _ hj₂)
            y (ZFSet.mem_sdiff.mp hy).1 h1f h2f
      · obtain ⟨hyF, hyNe⟩ := ZFSet.mem_sdiff.mp hy
        obtain ⟨j, hj, hjy⟩ := hfBij.2.2 y hyF
        have hjj₀ : j ≠ j₀ := fun hEq => hyNe (ZFSet.mem_singleton.mpr
          ((isFunction_of_isFunc hfBij.1.1).2 j y αMax hjy (hEq ▸ hj₀Max)))
        by_cases hjm : j = zfNat.{u} m
        · have hyTop : y = top := (isFunction_of_isFunc hfBij.1.1).2 (zfNat m) y top (hjm ▸ hjy)
            (pair_apply_mem (isFunction_of_isFunc hfBij.1.1)
              ((dom_eq_of_isFunc hfBij.1.1).symm ▸ zfNat_mem_iff.mpr (Nat.lt_succ_self m)))
          have hj₀Lt : j₀ ∈ zfNat.{u} m := by
            obtain ⟨r, rfl⟩ := mem_omega_iff.mp
              (isOrdinal_omega.isTransitive.mem_trans hj₀ (zfNat_mem_omega (m + 1)))
            have hr : r < m + 1 := zfNat_mem_iff.mp hj₀
            have hrNe : r ≠ m := fun h => hjj₀ (hjm.trans (congrArg zfNat h.symm))
            exact zfNat_mem_iff.mpr (by omega)
          exact ⟨j₀, hj₀Lt, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hj₀Lt, hy⟩,
            j₀, hj₀Lt, Or.inl ⟨rfl, hyTop ▸ rfl⟩⟩⟩
        · have hjLt : j ∈ zfNat.{u} m := by
            obtain ⟨r, rfl⟩ := mem_omega_iff.mp
              (isOrdinal_omega.isTransitive.mem_trans hj (zfNat_mem_omega (m + 1)))
            have hr : r < m + 1 := zfNat_mem_iff.mp hj
            have hrNe : r ≠ m := fun h => hjm (congrArg zfNat h)
            exact zfNat_mem_iff.mpr (by omega)
          exact ⟨j, hjLt, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hjLt, hy⟩,
            j, hjLt, Or.inr ⟨hjj₀, hjy, y, rfl⟩⟩⟩
    obtain ⟨e', he'M, he'Func, he'Ran, he'Inc⟩ :=
      ih hF'M (fun _ h => hFSub (ZFSet.mem_sdiff.mp h).1) ⟨f', hf'M, hf'Bij⟩
    let e := insert (ZFSet.pair (zfNat.{u} m) αMax) e'
    have heM : e ∈ M := TransitiveModel.insert_mem (TransitiveModel.pair_mem hmM hαMaxM) he'M
    have heFunc : ZFSet.IsFunc (zfNat.{u} (m + 1)) F e := by
      refine ⟨fun z hz => ?_, fun j hj => ?_⟩
      · rcases ZFSet.mem_insert_iff.mp hz with rfl | hz'
        · exact ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_iff.mpr (Nat.lt_succ_self m), hαMaxF⟩
        · obtain ⟨j, hj, v, hv, rfl⟩ := ZFSet.mem_prod.mp (he'Func.1 hz')
          exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert_of_mem _ hj, (ZFSet.mem_sdiff.mp hv).1⟩
      · obtain ⟨r, rfl⟩ := mem_omega_iff.mp
          (isOrdinal_omega.isTransitive.mem_trans hj (zfNat_mem_omega (m + 1)))
        rcases Nat.eq_or_lt_of_le (Nat.lt_succ_iff.mp (zfNat_mem_iff.mp hj)) with rfl | hlt
        · refine ⟨αMax, ZFSet.mem_insert _ _, fun v hv => ?_⟩
          rcases ZFSet.mem_insert_iff.mp hv with hp | hv'
          · exact (ZFSet.pair_inj.mp hp).2
          · have := zfNat_mem_iff.mp (ZFSet.pair_mem_prod.mp (he'Func.1 hv')).1; omega
        · obtain ⟨v, hjv, hu⟩ := he'Func.2 (zfNat r) (zfNat_mem_iff.mpr hlt)
          refine ⟨v, ZFSet.mem_insert_of_mem _ hjv, fun v' hv' => ?_⟩
          rcases ZFSet.mem_insert_iff.mp hv' with hp | hv''
          · have := zfNat_injective (ZFSet.pair_inj.mp hp).1; omega
          · exact hu v' hv''
    have heRan : ran e = F := by
      ext y; rw [mem_ran]
      constructor
      · rintro ⟨j, hjy⟩; exact (ZFSet.pair_mem_prod.mp (heFunc.1 hjy)).2
      · intro hyF
        by_cases hyMax : y = αMax
        · exact ⟨zfNat m, hyMax ▸ ZFSet.mem_insert _ _⟩
        · have hyF' : y ∈ F' := ZFSet.mem_sdiff.mpr ⟨hyF, fun h => hyMax (ZFSet.mem_singleton.mp h)⟩
          obtain ⟨j, hjy⟩ := mem_ran.mp (he'Ran.symm ▸ hyF')
          exact ⟨j, ZFSet.mem_insert_of_mem _ hjy⟩
    refine ⟨e, heM, heFunc, heRan, fun i hi j hj hij => ?_⟩
    have hAppLt : ∀ r < m, apply e (zfNat.{u} r) = apply e' (zfNat.{u} r) := fun r hr =>
      apply_eq_of_mem (isFunction_of_isFunc heFunc) (ZFSet.mem_insert_of_mem _
        (pair_apply_mem (isFunction_of_isFunc he'Func)
          ((dom_eq_of_isFunc he'Func).symm ▸ zfNat_mem_iff.mpr hr)))
    have hAppM : apply e (zfNat.{u} m) = αMax :=
      apply_eq_of_mem (isFunction_of_isFunc heFunc) (ZFSet.mem_insert _ _)
    rcases Nat.eq_or_lt_of_le (Nat.lt_succ_iff.mp hj) with rfl | hjlt
    · rw [hAppM, hAppLt i hij]
      have h1 : apply e' (zfNat.{u} i) ∈ F' := apply_mem_codomain he'Func (zfNat_mem_iff.mpr hij)
      exact hαMax _ (ZFSet.mem_sdiff.mp h1).1 (fun h => (ZFSet.mem_sdiff.mp h1).2
        (ZFSet.mem_singleton.mpr h))
    · rw [hAppLt i (lt_trans hij hjlt), hAppLt j hjlt]
      exact he'Inc i (lt_trans hij hjlt) j hjlt hij

/-- Helper: every family `W ⊆ finSeqs X` of `m`-tuples from `X ⊆ ω^ω` has a countable dense subset
`W₀ ∈ cntSubsetsIn M (finSeqs X)`. -/
private theorem oca_exists_dense_cnt_subset {M : Set ZFSet.{u}} [TransitiveModel M]
    {X W : ZFSet.{u}} {m : ℕ} (hXM : X ∈ M) (hWM : W ∈ M)
    (hWSub : W ⊆ finSeqs X) (hWFunc : ∀ t ∈ W, ZFSet.IsFunc (zfNat.{u} m) X t) :
    ∃ W₀ ∈ cntSubsetsIn M (finSeqs X), W₀ ⊆ W ∧
      ∀ s ∈ W, ∀ u : ℕ → ZFSet.{u},
        (∀ i < m, u i ∈ finSeqs ZFSet.omega.{u} ∧ u i ⊆ apply s (zfNat.{u} i)) →
        ∃ t ∈ W₀, ∀ i < m, u i ⊆ apply t (zfNat.{u} i) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hFSW : finSeqs ZFSet.omega.{u} ∈ M := finSeqs_mem_of_mem hW
  have hFSX : finSeqs X ∈ M := finSeqs_mem_of_mem hXM
  have hmM : zfNat.{u} m ∈ M := hTrans hW (zfNat_mem_omega m)
  let U := TransitiveModel.funsIn M (zfNat.{u} m) (finSeqs ZFSet.omega.{u})
  have hUM : U ∈ M := TransitiveModel.funsIn_mem hmM hFSW
  have hUCnt : IsCountableIn M U := by
    have hUSub : U ⊆ finSeqs (finSeqs ZFSet.omega.{u}) := fun f hf =>
      mem_finSeqs.mpr ⟨zfNat m, zfNat_mem_omega m, ((TransitiveModel.mem_funsIn hmM hFSW).mp hf).2⟩
    have h1Reg := isRegularCardinalIn_aleph1In (M := M)
    have hW1 : ZFSet.omega.{u} ∈ aleph1In M := omega_mem_aleph1In
    have hFSW_H : finSeqs ZFSet.omega.{u} ∈ heredCardLtIn M (aleph1In M) :=
      finSeqs_mem_heredCardLtIn aleph1In_mem h1Reg hW1
        (omega_mem_heredCardLtIn aleph1In_mem h1Reg.1 hW1)
    have hFS2_H : finSeqs (finSeqs ZFSet.omega.{u}) ∈ heredCardLtIn M (aleph1In M) :=
      finSeqs_mem_heredCardLtIn aleph1In_mem h1Reg hW1 hFSW_H
    obtain ⟨κ, hκ1, hInj⟩ :=
      exists_mem_hasInjectionIn_of_mem_heredCardLtIn aleph1In_mem h1Reg.1 hFS2_H
    exact isCountableIn_of_subset hUM (finSeqs_mem_of_mem hFSW) hUSub
      (isCountableIn_of_hasInjectionIn (finSeqs_mem_of_mem hFSW) (hTrans aleph1In_mem hκ1)
        hInj (isCountableIn_of_mem_aleph1In hκ1))
  obtain ⟨γ, hγM, hγOrd, e, heM, heFunc, heSurj⟩ := TransitiveModel.choice hWM
  -- Match relation: `Match u t` iff `∀ i ∈ zfNat m, apply u i ⊆ apply t i`.
  let Match (u t : ZFSet.{u}) : Prop :=
    ∀ i ∈ zfNat.{u} m, ∀ a ∈ ran u, ZFSet.pair i a ∈ u → ∀ b ∈ ran t, ZFSet.pair i b ∈ t → a ⊆ b
  -- Map each `u ∈ U` to the `e`-least `t ∈ W` matching `u`!
  let pick := ZFSet.sep (fun pr => ∃ u ∈ U, ∃ t ∈ W, pr = ZFSet.pair u t ∧ Match u t ∧
      ∃ ξ ∈ γ, ZFSet.pair ξ t ∈ e ∧ ∀ η ∈ ξ, ∀ t' ∈ W, ZFSet.pair η t' ∈ e → ¬ Match u t')
    (ZFSet.prod U W)
  have hMatchPD : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      -- `0=u, 1=t, 2=zm`
      ∀ i ∈ ρ 2, ∀ a ∈ ran (ρ 0), ZFSet.pair i a ∈ ρ 0 →
        ∀ b ∈ ran (ρ 1), ZFSet.pair i b ∈ ρ 1 → a ⊆ b) :=
    PureDelta0.ball 2 (PureDelta0.ball_ran 1 ((PureDelta0.pair_mem 1 0 2).imp
      (PureDelta0.ball_ran 3 ((PureDelta0.pair_mem 2 0 4).imp (PureDelta0.subset 1 0)))))
  have hpickM : pick ∈ M := by
    let sh1 : ℕ → ℕ := fun | 0 => 1 | 1 => 0 | _ => 7
    let sh2 : ℕ → ℕ := fun | 0 => 4 | 1 => 0 | _ => 10
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        -- `0=pr, 1=U, 2=W, 3=γ, 4=e, 5=zm`
        ∃ u ∈ ρ 1, ∃ t ∈ ρ 2, ρ 0 = ZFSet.pair u t ∧
          (∀ i ∈ ρ 5, ∀ a ∈ ran u, ZFSet.pair i a ∈ u → ∀ b ∈ ran t, ZFSet.pair i b ∈ t → a ⊆ b) ∧
          ∃ ξ ∈ ρ 3, ZFSet.pair ξ t ∈ ρ 4 ∧
            ∀ η ∈ ξ, ∀ t' ∈ ρ 2, ZFSet.pair η t' ∈ ρ 4 →
              ¬ ∀ i ∈ ρ 5, ∀ a ∈ ran u, ZFSet.pair i a ∈ u →
                ∀ b ∈ ran t', ZFSet.pair i b ∈ t' → a ⊆ b) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        ((hMatchPD.reindex sh1).and (PureDelta0.bex 5 ((PureDelta0.pair_mem 0 1 7).and
          (PureDelta0.ball 0 (PureDelta0.ball 6 ((PureDelta0.pair_mem 1 0 9).imp
            (hMatchPD.reindex sh2).not))))))))
    have hD := hRaw.toDefinable1 (M := M) [U, W, γ, e, zfNat.{u} m] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ, Match]) (TransitiveModel.prod_mem hUM hWM)
  let W₀ := ran pick
  have hW₀M : W₀ ∈ M := ran_mem hpickM
  have hW₀Sub : W₀ ⊆ W := fun t ht => by
    obtain ⟨u, hut⟩ := mem_ran.mp ht; exact (ZFSet.pair_mem_prod.mp (ZFSet.sep_subset hut)).2
  have hpickFn : IsFunction pick := by
    refine ⟨fun z hz => let ⟨u, _, t, _, hE⟩ := ZFSet.mem_prod.mp (ZFSet.sep_subset hz); ⟨u, t, hE⟩,
      fun u t₁ t₂ h1 h2 => ?_⟩
    obtain ⟨_, _, _, _, _, hp1, hM1, ξ₁, hξ₁γ, hξ₁t₁, hMin1⟩ := ZFSet.mem_sep.mp h1
    obtain ⟨_, _, _, _, _, hp2, hM2, ξ₂, hξ₂γ, hξ₂t₂, hMin2⟩ := ZFSet.mem_sep.mp h2
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2
    have hξEq : ξ₁ = ξ₂ := by
      rcases ZFSet.IsOrdinal.mem_trichotomous (hγOrd.mem hξ₁γ) (hγOrd.mem hξ₂γ) with hlt | hEq | hgt
      · exact (hMin2 ξ₁ hlt t₁ (ZFSet.pair_mem_prod.mp (ZFSet.sep_subset h1)).2 hξ₁t₁ hM1).elim
      · exact hEq
      · exact (hMin1 ξ₂ hgt t₂ (ZFSet.pair_mem_prod.mp (ZFSet.sep_subset h2)).2 hξ₂t₂ hM2).elim
    exact (isFunction_of_isFunc heFunc).2 ξ₁ t₁ t₂ hξ₁t₁ (hξEq ▸ hξ₂t₂)
  have hW₀Cnt : IsCountableIn M W₀ := by
    have hpFunc : ZFSet.IsFunc (dom pick) W₀ pick :=
      ⟨fun z hz => let ⟨a, b, hE⟩ := hpickFn.1 z hz
         hE ▸ ZFSet.pair_mem_prod.mpr ⟨mem_dom.mpr ⟨b, hE ▸ hz⟩, mem_ran.mpr ⟨a, hE ▸ hz⟩⟩,
       fun a ha => let ⟨b, hab⟩ := mem_dom.mp ha; ⟨b, hab, fun b' hb' => hpickFn.2 a b' b hb' hab⟩⟩
    have hpSurj : HasSurjectionIn M (dom pick) W₀ :=
      ⟨pick, hpickM, hpFunc,
        fun b hb => let ⟨a, hab⟩ := mem_ran.mp hb; ⟨a, mem_dom.mpr ⟨b, hab⟩, hab⟩⟩
    exact isCountableIn_of_hasInjectionIn hW₀M (dom_mem hpickM)
      (hasInjectionIn_of_hasSurjectionIn hW₀M (dom_mem hpickM) hpSurj)
      (isCountableIn_of_subset (dom_mem hpickM) hUM
        (fun a ha => let ⟨b, hab⟩ := mem_dom.mp ha
          (ZFSet.pair_mem_prod.mp (ZFSet.sep_subset hab)).1) hUCnt)
  refine ⟨W₀, (mem_cntSubsetsIn hFSX).mpr ⟨hW₀M, fun _ h => hWSub (hW₀Sub h), hW₀Cnt⟩, hW₀Sub, ?_⟩
  intro s hsW u hu
  -- Package `u` as a set `uf ∈ U` (by induction on `r ≤ m`, inserting pairs `(zfNat i, u i)`).
  have hufEx : ∃ uf ∈ U, ∀ i < m, apply uf (zfNat.{u} i) = u i := by
    suffices hR : ∀ r ≤ m, ∃ f ∈ M, ZFSet.IsFunc (zfNat.{u} r) (finSeqs ZFSet.omega.{u}) f ∧
        ∀ i < r, apply f (zfNat.{u} i) = u i by
      obtain ⟨uf, hufM, hufF, hufApp⟩ := hR m le_rfl
      exact ⟨uf, (TransitiveModel.mem_funsIn hmM hFSW).mpr ⟨hufM, hufF⟩, hufApp⟩
    intro r hr; induction r with
    | zero =>
      exact ⟨∅, TransitiveModel.empty_mem M,
        ⟨fun _ h => (ZFSet.notMem_empty _ h).elim, fun _ h => (ZFSet.notMem_empty _ h).elim⟩,
        fun _ hi => by omega⟩
    | succ r ihr =>
      obtain ⟨f, hfM, hfF, hfApp⟩ := ihr (Nat.le_of_succ_le hr)
      have hurFS : u r ∈ finSeqs ZFSet.omega.{u} := (hu r hr).1
      have hf'M : insert (ZFSet.pair (zfNat.{u} r) (u r)) f ∈ M := TransitiveModel.insert_mem
        (TransitiveModel.pair_mem (hTrans hW (zfNat_mem_omega r)) (hTrans hFSW hurFS)) hfM
      have hf'F : ZFSet.IsFunc (zfNat.{u} (r + 1)) (finSeqs ZFSet.omega.{u})
          (insert (ZFSet.pair (zfNat.{u} r) (u r)) f) := by
        refine ⟨fun z hz => ?_, fun j hj => ?_⟩
        · rcases ZFSet.mem_insert_iff.mp hz with rfl | hz'
          · exact ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_iff.mpr (Nat.lt_succ_self r), hurFS⟩
          · obtain ⟨j, hj, v, hv, rfl⟩ := ZFSet.mem_prod.mp (hfF.1 hz')
            exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert_of_mem _ hj, hv⟩
        · obtain ⟨k, rfl⟩ := mem_omega_iff.mp
            (isOrdinal_omega.isTransitive.mem_trans hj (zfNat_mem_omega (r + 1)))
          rcases Nat.eq_or_lt_of_le (Nat.lt_succ_iff.mp (zfNat_mem_iff.mp hj)) with rfl | hlt
          · refine ⟨u k, ZFSet.mem_insert _ _, fun v hv => ?_⟩
            rcases ZFSet.mem_insert_iff.mp hv with hp | hv'
            · exact (ZFSet.pair_inj.mp hp).2
            · have := zfNat_mem_iff.mp (ZFSet.pair_mem_prod.mp (hfF.1 hv')).1; omega
          · obtain ⟨v, hjv, huniq⟩ := hfF.2 (zfNat k) (zfNat_mem_iff.mpr hlt)
            refine ⟨v, ZFSet.mem_insert_of_mem _ hjv, fun v' hv' => ?_⟩
            rcases ZFSet.mem_insert_iff.mp hv' with hp | hv''
            · have := zfNat_injective (ZFSet.pair_inj.mp hp).1; omega
            · exact huniq v' hv''
      refine ⟨_, hf'M, hf'F, fun i hi => ?_⟩
      rcases Nat.lt_succ_iff_lt_or_eq.mp hi with hlt | rfl
      · exact (apply_eq_of_mem (isFunction_of_isFunc hf'F) (ZFSet.mem_insert_of_mem _
          (pair_apply_mem (isFunction_of_isFunc hfF)
            ((dom_eq_of_isFunc hfF).symm ▸ zfNat_mem_iff.mpr hlt)))).trans (hfApp i hlt)
      · exact apply_eq_of_mem (isFunction_of_isFunc hf'F) (ZFSet.mem_insert _ _)
  obtain ⟨uf, hufU, hufApp⟩ := hufEx
  have hufFn := isFunction_of_isFunc ((TransitiveModel.mem_funsIn hmM hFSW).mp hufU).2
  have hsMatch : Match uf s := fun j hj a _ hja b _ hjb => by
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp
      (isOrdinal_omega.isTransitive.mem_trans hj (zfNat_mem_omega m))
    have hi : i < m := zfNat_mem_iff.mp hj
    have ha : a = u i := (apply_eq_of_mem hufFn hja).symm.trans (hufApp i hi)
    have hb : b = apply s (zfNat.{u} i) :=
      (apply_eq_of_mem (isFunction_of_isFunc (hWFunc s hsW)) hjb).symm
    rw [ha, hb]; exact (hu i hi).2
  obtain ⟨ξ₁, hξ₁γ, hξ₁s⟩ := heSurj s hsW
  let S : Set Ordinal.{u} :=
    { rk | ∃ ξ ∈ γ, rk = ξ.rank ∧ ∃ t ∈ W, ZFSet.pair ξ t ∈ e ∧ Match uf t }
  obtain ⟨ξ₀, hξ₀γ, hξ₀rk, t₀, ht₀W, hξ₀t₀, hMatch₀⟩ :=
    WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S
      ⟨ξ₁.rank, ξ₁, hξ₁γ, rfl, s, hsW, hξ₁s, hsMatch⟩
  have hMin₀ : ∀ η ∈ ξ₀, ∀ t' ∈ W, ZFSet.pair η t' ∈ e → ¬ Match uf t' :=
    fun η hη t' ht' hηt' hMt' =>
    WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) S
      ⟨η, hγOrd.isTransitive.mem_trans hη hξ₀γ, rfl, t', ht', hηt', hMt'⟩
      (hξ₀rk ▸ ZFSet.rank_lt_of_mem hη)
  have ht₀W₀ : t₀ ∈ W₀ := mem_ran.mpr ⟨uf, ZFSet.mem_sep.mpr
    ⟨ZFSet.pair_mem_prod.mpr ⟨hufU, ht₀W⟩, uf, hufU, t₀, ht₀W, rfl, hMatch₀,
     ξ₀, hξ₀γ, hξ₀t₀, hMin₀⟩⟩
  refine ⟨t₀, ht₀W₀, fun i hi => ?_⟩
  have hpr1 := pair_apply_mem hufFn
    ((dom_eq_of_isFunc ((TransitiveModel.mem_funsIn hmM hFSW).mp hufU).2).symm ▸
      zfNat_mem_iff.mpr hi)
  have hpr2 := pair_apply_mem (isFunction_of_isFunc (hWFunc t₀ ht₀W))
    ((dom_eq_of_isFunc (hWFunc t₀ ht₀W)).symm ▸ zfNat_mem_iff.mpr hi)
  rw [← hufApp i hi]
  exact hMatch₀ (zfNat i) (zfNat_mem_iff.mpr hi) _ (mem_ran.mpr ⟨_, hpr1⟩) hpr1
    _ (mem_ran.mpr ⟨_, hpr2⟩) hpr2

/-- Finite subsets of `A` inside `M`. -/
def ocaFinSubsetsIn (M : Set ZFSet.{u}) [TransitiveModel M] (A : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (IsFiniteIn M) (TransitiveModel.powersetIn M A)

theorem mem_ocaFinSubsetsIn {M : Set ZFSet.{u}} [TransitiveModel M] {A s : ZFSet.{u}}
    (hAM : A ∈ M) : s ∈ ocaFinSubsetsIn M A ↔ s ∈ M ∧ s ⊆ A ∧ IsFiniteIn M s := by
  unfold ocaFinSubsetsIn; rw [ZFSet.mem_sep, TransitiveModel.mem_powersetIn hAM]; tauto

theorem ocaFinSubsetsIn_mem {M : Set ZFSet.{u}} [TransitiveModel M] {A : ZFSet.{u}}
    (hAM : A ∈ M) : ocaFinSubsetsIn M A ∈ M :=
  TransitiveModel.sep_mem_of_definable definable1_isFiniteIn (TransitiveModel.powersetIn_mem hAM)

/-- Helper: pigeonhole on finite cardinality `|p \ r|` for an uncountable `Δ`-system `A₁`. -/
private theorem oca_pigeonhole_sdiff_size {M : Set ZFSet.{u}} [TransitiveModel M]
    {A₁ r : ZFSet.{u}} (hA₁M : A₁ ∈ M) (hA₁Unc : ¬ IsCountableIn M A₁) (hrM : r ∈ M)
    (hA₁Fin : ∀ p ∈ A₁, IsFiniteIn M p)
    (hDelta : ∀ p₁ ∈ A₁, ∀ p₂ ∈ A₁, p₁ ≠ p₂ → p₁ ∩ p₂ = r) :
    ∃ m : ℕ, 0 < m ∧
      let A₂ := ZFSet.sep (fun p => ∃ f ∈ M, IsBijection (zfNat.{u} m) (p \ r) f) A₁
      A₂ ∈ M ∧ ¬ IsCountableIn M A₂ := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hSdiffPD : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      -- `0=d, 1=p, 2=r`
      (∀ z ∈ ρ 0, z ∈ ρ 1 ∧ z ∉ ρ 2) ∧ ∀ z ∈ ρ 1, z ∉ ρ 2 → z ∈ ρ 0) :=
    (PureDelta0.ball 0 ((PureDelta0.mem 0 2).and (PureDelta0.mem 0 3).not)).and
      (PureDelta0.ball 1 ((PureDelta0.mem 0 3).not.imp (PureDelta0.mem 0 1)))
  have hSdiffDef : Definable2 M (fun d p => d = p \ r) := by
    have hD := hSdiffPD.toDefinable2 (M := M) [r] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz; exact hz ▸ hrM)
    refine hD.of_iff fun ρ _ => ?_
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero]
    exact ⟨fun ⟨h1, h2⟩ => ZFSet.ext fun z => by
        rw [ZFSet.mem_sdiff]; exact ⟨h1 z, fun ⟨a, b⟩ => h2 z a b⟩,
      fun h => h ▸ ⟨fun z hz => ZFSet.mem_sdiff.mp hz,
        fun z a b => ZFSet.mem_sdiff.mpr ⟨a, b⟩⟩⟩
  have hBijDef : Definable2 M (fun p n => ∃ f ∈ M, IsBijection n (p \ r) f) := by
    have hEx : Definable2 M (fun p n => ∃ d ∈ M, d = p \ r ∧ ∃ f ∈ M, IsBijection n d f) :=
      DefinablePred.ex ((hSdiffDef.reindex (fun | 0 => 0 | _ => 1)).and
        (DefinablePred.ex (Delta0Pred.isBijection hTrans hNe 3 1 0).toDefinable))
    refine hEx.of_iff fun ρ hρ =>
      ⟨fun ⟨_, _, hd, hf⟩ => by simpa only [hd] using hf,
       fun hf => ⟨ρ 0 \ r, TransitiveModel.sdiff_mem (hρ 0) hrM, rfl, hf⟩⟩
  have hMemN : ∀ n ∈ M, ZFSet.sep (fun p => ∃ f ∈ M, IsBijection n (p \ r) f) A₁ ∈ M := fun n hnM =>
    TransitiveModel.sep_mem_of_definable
      (((hBijDef.reindex (fun | 0 => 1 | _ => 0)).spec hnM).of_iff fun _ _ => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ]) hA₁M
  have hSdiffFin : ∀ p ∈ A₁, IsFiniteIn M (p \ r) := fun p hp =>
    isFiniteIn_of_subset (TransitiveModel.sdiff_mem (hTrans hA₁M hp) hrM) (hTrans hA₁M hp)
      (fun _ h => (ZFSet.mem_sdiff.mp h).1) (hA₁Fin p hp)
  have hPigeon : ∃ m : ℕ, ¬ IsCountableIn M
      (ZFSet.sep (fun p => ∃ f ∈ M, IsBijection (zfNat.{u} m) (p \ r) f) A₁) := by
    by_contra hAllCnt; push Not at hAllCnt
    have hD2 : Definable2 M (fun n B =>
        B = ZFSet.sep (fun p => ∃ f ∈ M, IsBijection n (p \ r) f) A₁) := by
      have hEq : Definable2 M (fun n B =>
          (∀ p ∈ B, p ∈ A₁ ∧ ∃ f ∈ M, IsBijection n (p \ r) f) ∧
          ∀ p ∈ A₁, (∃ f ∈ M, IsBijection n (p \ r) f) → p ∈ B) :=
        (DefinablePred.ball hTrans 1 ((Delta0Pred.mem_const hA₁M 0).toDefinable.and
          (hBijDef.reindex (fun | 0 => 0 | _ => 1)))).and
        (DefinablePred.ball_const hTrans hA₁M
          ((hBijDef.reindex (fun | 0 => 0 | _ => 1)).imp (Delta0Pred.mem hNe 0 2).toDefinable))
      refine hEq.of_iff fun ρ _ => ?_
      exact ⟨fun ⟨h1, h2⟩ => ZFSet.ext fun p => by
          rw [ZFSet.mem_sep]; exact ⟨h1 p, fun ⟨a, b⟩ => h2 p a b⟩,
        fun hB => hB ▸ ⟨fun p hp => ZFSet.mem_sep.mp hp,
          fun p a b => ZFSet.mem_sep.mpr ⟨a, b⟩⟩⟩
    obtain ⟨F, hFM, hFFn, hFDom, hFApp⟩ :=
      mkFuncIn_mem hW (fun n hn => hMemN n (hTrans hW hn)) hD2
    have hCov : A₁ ⊆ ZFSet.sUnion (ran F) := fun p hp => by
      obtain ⟨m, hf⟩ := hSdiffFin p hp
      refine ZFSet.mem_sUnion.mpr ⟨apply F (zfNat m),
        mem_ran.mpr ⟨zfNat m, pair_apply_mem hFFn (hFDom.symm ▸ zfNat_mem_omega m)⟩, ?_⟩
      rw [hFApp (zfNat m) (zfNat_mem_omega m)]; exact ZFSet.mem_sep.mpr ⟨hp, hf⟩
    have hUCnt : IsCountableIn M (ZFSet.sUnion (ran F)) :=
      hasInjectionIn_sUnion_of_indexed_countable hW hasInjectionIn_omega_prod_omega hFM hFFn hFDom
        fun n hn => by
          obtain ⟨m, rfl⟩ := mem_omega_iff.mp hn; rw [hFApp (zfNat m) hn]; exact hAllCnt m
    exact hA₁Unc (isCountableIn_of_subset hA₁M
      (TransitiveModel.sUnion_mem (ran_mem hFM)) hCov hUCnt)
  obtain ⟨m, hmUnc⟩ := hPigeon
  let A₂ := ZFSet.sep (fun p => ∃ f ∈ M, IsBijection (zfNat.{u} m) (p \ r) f) A₁
  have hA₂M : A₂ ∈ M := hMemN (zfNat m) (hTrans hW (zfNat_mem_omega m))
  have hmPos : 0 < m := by
    by_contra hm0; have hmEq : m = 0 := by omega
    subst hmEq; apply hmUnc
    have hSub : A₂ ⊆ {r} := fun p hp => by
      obtain ⟨hpA₁, f, _, hfBij⟩ := ZFSet.mem_sep.mp hp
      have hpr0 : p \ r = ∅ := ZFSet.ext fun z => by
        simp only [ZFSet.notMem_empty, iff_false]; intro hz
        obtain ⟨j, hj, _⟩ := hfBij.2.2 z hz; exact ZFSet.notMem_empty _ hj
      by_cases hEx : ∃ q ∈ A₂, q ≠ p
      · obtain ⟨q, hq, hqp⟩ := hEx
        have hEq : p ∩ q = r := hDelta p hpA₁ q (ZFSet.mem_sep.mp hq).1 hqp.symm
        exact ZFSet.mem_singleton.mpr (ZFSet.ext fun z =>
          ⟨fun hz => by
             by_contra hzr
             exact ZFSet.notMem_empty z (hpr0 ▸ ZFSet.mem_sdiff.mpr ⟨hz, hzr⟩),
           fun hzr => (ZFSet.mem_inter.mp (hEq.symm ▸ hzr)).1⟩)
      · push Not at hEx
        exact (hmUnc (isCountableIn_of_subset hA₂M (TransitiveModel.singleton_mem (hTrans hA₂M hp))
          (fun q hq => ZFSet.mem_singleton.mpr (hEx q hq))
          (isCountableIn_singleton (hTrans hA₂M hp)))).elim
    exact isCountableIn_of_subset hA₂M (TransitiveModel.singleton_mem hrM) hSub
      (isCountableIn_singleton hrM)
  exact ⟨m, hmPos, hA₂M, hmUnc⟩

/-- Helper: given an uncountable `Δ`-system `A₁` with root `r` of finite subsets of `ran seq`,
extract an uncountable subfamily `A₂ ⊆ A₁` where every `p \ r` has fixed positive cardinality `m`,
and form the set `W ∈ M` of strictly-index-sorted `m`-tuples representing `p \ r`. -/
private theorem oca_delta_to_sorted_tuples {M : Set ZFSet.{u}} [TransitiveModel M]
    {X seq A₁ r : ZFSet.{u}} (hXM : X ∈ M) (hseqM : seq ∈ M)
    (hseqFunc : ZFSet.IsFunc (aleph1In M) X seq)
    (hseqInj : ∀ α ∈ aleph1In M, ∀ β ∈ α, apply seq α ≠ apply seq β)
    (hA₁M : A₁ ∈ M) (hA₁Unc : ¬ IsCountableIn M A₁) (hrM : r ∈ M)
    (hA₁Sub : ∀ p ∈ A₁, p ⊆ ran seq ∧ IsFiniteIn M p)
    (hDelta : ∀ p₁ ∈ A₁, ∀ p₂ ∈ A₁, p₁ ≠ p₂ → p₁ ∩ p₂ = r) :
    ∃ (m : ℕ), 0 < m ∧ ∃ A₂ ∈ M, A₂ ⊆ A₁ ∧ ¬ IsCountableIn M A₂ ∧
      ∃ W ∈ M, W ⊆ finSeqs X ∧
        (∀ t ∈ W, ZFSet.IsFunc (zfNat.{u} m) X t) ∧
        (∀ p ∈ A₂, ∃ e : ℕ → ZFSet.{u}, (∀ i < m, e i ∈ aleph1In M) ∧
          (∀ i j, i < j → j < m → e i ∈ e j) ∧
          ∃ s ∈ W, (∀ i < m, apply s (zfNat.{u} i) = apply seq (e i)) ∧ ran s = p \ r) ∧
        (∀ t ∈ W, ∃ p ∈ A₂, ran t = p \ r) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have hFSX : finSeqs X ∈ M := finSeqs_mem_of_mem hXM
  obtain ⟨m, hmPos, hA₂M, hmUnc⟩ :=
    oca_pigeonhole_sdiff_size hA₁M hA₁Unc hrM (fun p hp => (hA₁Sub p hp).2) hDelta
  let A₂ := ZFSet.sep (fun p => ∃ f ∈ M, IsBijection (zfNat.{u} m) (p \ r) f) A₁
  have hmM : zfNat.{u} m ∈ M := hTrans hW (zfNat_mem_omega m)
  -- Build `W = { s ∈ finSeqs X | ZFSet.IsFunc (zfNat m) X s ∧ ∃ p ∈ A₂, ran s = p \ r ∧
  --   ∀ i j ∈ zfNat m, i ∈ j → ∀ α β ∈ ω₁, (α, s i) ∈ seq → (β, s j) ∈ seq → α ∈ β }`!
  let W := ZFSet.sep (fun s => ZFSet.IsFunc (zfNat.{u} m) X s ∧
      (∃ p ∈ A₂, (∀ z ∈ ran s, z ∈ p ∧ z ∉ r) ∧ ∀ z ∈ p, z ∉ r → z ∈ ran s) ∧
      ∀ i ∈ zfNat.{u} m, ∀ j ∈ zfNat.{u} m, i ∈ j →
        ∀ u ∈ ran s, ZFSet.pair i u ∈ s → ∀ v ∈ ran s, ZFSet.pair j v ∈ s →
          ∀ α ∈ aleph1In M, ZFSet.pair α u ∈ seq → ∀ β ∈ aleph1In M, ZFSet.pair β v ∈ seq → α ∈ β)
    (finSeqs X)
  have hWM : W ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        -- `0=s, 1=zm, 2=X, 3=A₂, 4=r, 5=w1, 6=seq`
        ZFSet.IsFunc (ρ 1) (ρ 2) (ρ 0) ∧
        (∃ p ∈ ρ 3, (∀ z ∈ ran (ρ 0), z ∈ p ∧ z ∉ ρ 4) ∧ ∀ z ∈ p, z ∉ ρ 4 → z ∈ ran (ρ 0)) ∧
        ∀ i ∈ ρ 1, ∀ j ∈ ρ 1, i ∈ j →
          ∀ u ∈ ran (ρ 0), ZFSet.pair i u ∈ ρ 0 → ∀ v ∈ ran (ρ 0), ZFSet.pair j v ∈ ρ 0 →
            ∀ α ∈ ρ 5, ZFSet.pair α u ∈ ρ 6 → ∀ β ∈ ρ 5, ZFSet.pair β v ∈ ρ 6 → α ∈ β) :=
      (PureDelta0.isFunc 1 2 0).and
        ((PureDelta0.bex 3 ((PureDelta0.ball_ran 1
            ((PureDelta0.mem 0 1).and (PureDelta0.mem 0 6).not)).and
          (PureDelta0.ball 0 ((PureDelta0.mem 0 6).not.imp (PureDelta0.mem_ran 0 2))))).and
         (PureDelta0.ball 1 (PureDelta0.ball 2 ((PureDelta0.mem 1 0).imp
           (PureDelta0.ball_ran 2 ((PureDelta0.pair_mem 2 0 3).imp
             (PureDelta0.ball_ran 3 ((PureDelta0.pair_mem 2 0 4).imp
               (PureDelta0.ball 9 ((PureDelta0.pair_mem 0 2 11).imp
                 (PureDelta0.ball 10 ((PureDelta0.pair_mem 0 2 12).imp
                   (PureDelta0.mem 1 0)))))))))))))
    have hD := hRaw.toDefinable1 (M := M) [zfNat.{u} m, X, A₂, r, aleph1In M, seq] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) hFSX
  refine ⟨m, hmPos, A₂, hA₂M, ZFSet.sep_subset, hmUnc, W, hWM, ZFSet.sep_subset,
    fun t ht => (ZFSet.mem_sep.mp ht).2.1, fun p hpA₂ => ?_, fun t ht => ?_⟩
  · obtain ⟨hpA₁, f, hfM, hfBij⟩ := ZFSet.mem_sep.mp hpA₂
    -- Pull `p \ r ⊆ ran seq` back to `F_p = { α ∈ ω₁ | apply seq α ∈ p \ r }`!
    have hseqInjFull : ∀ α₁ ∈ aleph1In M, ∀ α₂ ∈ aleph1In M,
        apply seq α₁ = apply seq α₂ → α₁ = α₂ := fun α₁ h1 α₂ h2 hEq => by
      rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph1In.mem h1)
          (isOrdinal_aleph1In.mem h2) with hlt | heq | hgt
      · exact (hseqInj α₂ h2 α₁ hlt hEq.symm).elim
      · exact heq
      · exact (hseqInj α₁ h1 α₂ hgt hEq).elim
    let Fp := ZFSet.sep (fun α => ∃ y ∈ p \ r, ZFSet.pair α y ∈ seq) (aleph1In M)
    have hprM : p \ r ∈ M := TransitiveModel.sdiff_mem (hTrans hA₂M hpA₂) hrM
    have hFpM : Fp ∈ M := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ∃ y ∈ ρ 1, ZFSet.pair (ρ 0) y ∈ ρ 2) :=
        PureDelta0.bex 1 (PureDelta0.pair_mem 1 0 3)
      have hD := hRaw.toDefinable1 (M := M) [p \ r, seq] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl <;> assumption)
      exact TransitiveModel.sep_mem_of_definable (hD.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList,
          List.getD_cons_zero, List.getD_cons_succ]) h1M
    -- Bijection `zfNat m ↔ Fp` via `j ↦ unique α with (α, f j) ∈ seq`!
    let g := ZFSet.sep (fun pr => ∃ j ∈ zfNat.{u} m, ∃ α ∈ Fp, pr = ZFSet.pair j α ∧
        ∃ y ∈ p \ r, ZFSet.pair j y ∈ f ∧ ZFSet.pair α y ∈ seq) (ZFSet.prod (zfNat.{u} m) Fp)
    have hgM : g ∈ M := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ j ∈ ρ 1, ∃ α ∈ ρ 2, ρ 0 = ZFSet.pair j α ∧
            ∃ y ∈ ρ 3, ZFSet.pair j y ∈ ρ 4 ∧ ZFSet.pair α y ∈ ρ 5) :=
        PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
          (PureDelta0.bex 5 ((PureDelta0.pair_mem 2 0 7).and (PureDelta0.pair_mem 1 0 8)))))
      have hD := hRaw.toDefinable1 (M := M) [zfNat.{u} m, Fp, p \ r, f, seq] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl <;> assumption)
      exact TransitiveModel.sep_mem_of_definable (hD.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList,
          List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem hmM hFpM)
    have hgFunc : ZFSet.IsFunc (zfNat.{u} m) Fp g := by
      refine ⟨ZFSet.sep_subset, fun j hj => ?_⟩
      obtain ⟨y, hjy, _⟩ := hfBij.1.1.2 j hj
      have hypr : y ∈ p \ r := (ZFSet.pair_mem_prod.mp (hfBij.1.1.1 hjy)).2
      obtain ⟨α, hαy⟩ := mem_ran.mp ((hA₁Sub p hpA₁).1 (ZFSet.mem_sdiff.mp hypr).1)
      have hα1 := (ZFSet.pair_mem_prod.mp (hseqFunc.1 hαy)).1
      have hαFp : α ∈ Fp := ZFSet.mem_sep.mpr ⟨hα1, y, hypr, hαy⟩
      refine ⟨α, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hj, hαFp⟩, j, hj, α, hαFp, rfl,
        y, hypr, hjy, hαy⟩, fun α' hα' => ?_⟩
      obtain ⟨_, _, _, _, hα'Fp, hpq, y', _, hjy', hα'y'⟩ := ZFSet.mem_sep.mp hα'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq
      have hyEq : y' = y := (isFunction_of_isFunc hfBij.1.1).2 j y' y hjy' hjy
      exact hseqInjFull α' (ZFSet.mem_sep.mp hα'Fp).1 α hα1
        ((apply_eq_of_mem (isFunction_of_isFunc hseqFunc) hα'y').trans
          (hyEq.trans (apply_eq_of_mem (isFunction_of_isFunc hseqFunc) hαy).symm))
    have hgBij : IsBijection (zfNat.{u} m) Fp g := by
      refine ⟨⟨hgFunc, fun j₁ hj₁ j₂ hj₂ α hα h1 h2 => ?_⟩, ⟨hgFunc, fun α hα => ?_⟩⟩
      · obtain ⟨_, _, _, _, _, hp1, y₁, hy₁, hj1, hα1⟩ := ZFSet.mem_sep.mp h1
        obtain ⟨_, _, _, _, _, hp2, y₂, hy₂, hj2, hα2⟩ := ZFSet.mem_sep.mp h2
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1
        obtain ⟨rfl, hαEq⟩ := ZFSet.pair_inj.mp hp2; subst hαEq
        have hyEq : y₁ = y₂ := (isFunction_of_isFunc hseqFunc).2 α y₁ y₂ hα1 hα2
        exact hfBij.1.2 j₁ hj₁ j₂ hj₂ y₁ hy₁ hj1 (hyEq ▸ hj2)
      · obtain ⟨hα1, y, hypr, hαy⟩ := ZFSet.mem_sep.mp hα
        obtain ⟨j, hj, hjy⟩ := hfBij.2.2 y hypr
        exact ⟨j, hj, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hj, hα⟩, j, hj, α, hα, rfl,
          y, hypr, hjy, hαy⟩⟩
    obtain ⟨ef, hefM, hefFunc, hefRan, hefInc⟩ :=
      oca_sort_finite_ordinals m hFpM ZFSet.sep_subset ⟨g, hgM, hgBij⟩
    -- Compose `s = seq ∘ ef : zfNat m → X`!
    let s := ZFSet.sep (fun pr => ∃ j ∈ zfNat.{u} m, ∃ y ∈ X, pr = ZFSet.pair j y ∧
        ∃ α ∈ Fp, ZFSet.pair j α ∈ ef ∧ ZFSet.pair α y ∈ seq) (ZFSet.prod (zfNat.{u} m) X)
    have hsM : s ∈ M := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ j ∈ ρ 1, ∃ y ∈ ρ 2, ρ 0 = ZFSet.pair j y ∧
            ∃ α ∈ ρ 3, ZFSet.pair j α ∈ ρ 4 ∧ ZFSet.pair α y ∈ ρ 5) :=
        PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
          (PureDelta0.bex 5 ((PureDelta0.pair_mem 2 0 7).and (PureDelta0.pair_mem 0 1 8)))))
      have hD := hRaw.toDefinable1 (M := M) [zfNat.{u} m, X, Fp, ef, seq] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl <;> assumption)
      exact TransitiveModel.sep_mem_of_definable (hD.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList,
          List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem hmM hXM)
    have hsFunc : ZFSet.IsFunc (zfNat.{u} m) X s := by
      refine ⟨ZFSet.sep_subset, fun j hj => ?_⟩
      obtain ⟨α, hjα, _⟩ := hefFunc.2 j hj
      have hαFp : α ∈ Fp := (ZFSet.pair_mem_prod.mp (hefFunc.1 hjα)).2
      have hα1 : α ∈ aleph1In M := (ZFSet.mem_sep.mp hαFp).1
      obtain ⟨y, hαy, _⟩ := hseqFunc.2 α hα1
      have hyX : y ∈ X := (ZFSet.pair_mem_prod.mp (hseqFunc.1 hαy)).2
      refine ⟨y, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hj, hyX⟩, j, hj, y, hyX, rfl,
        α, hαFp, hjα, hαy⟩, fun y' hy' => ?_⟩
      obtain ⟨_, _, _, _, _, hpq, α', _, hjα', hα'y'⟩ := ZFSet.mem_sep.mp hy'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq
      have hαEq : α' = α := (isFunction_of_isFunc hefFunc).2 j α' α hjα' hjα
      exact (isFunction_of_isFunc hseqFunc).2 α y' y (hαEq ▸ hα'y') hαy
    have hsApp : ∀ i < m, apply s (zfNat.{u} i) = apply seq (apply ef (zfNat.{u} i)) :=
      fun i hi => by
      have h1 := pair_apply_mem (isFunction_of_isFunc hefFunc)
        ((dom_eq_of_isFunc hefFunc).symm ▸ zfNat_mem_iff.mpr hi)
      have hαFp := apply_mem_codomain hefFunc (zfNat_mem_iff.mpr hi)
      have h2 := pair_apply_mem (isFunction_of_isFunc hseqFunc)
        ((dom_eq_of_isFunc hseqFunc).symm ▸ (ZFSet.mem_sep.mp hαFp).1)
      have hyX := apply_mem_codomain hseqFunc (ZFSet.mem_sep.mp hαFp).1
      exact apply_eq_of_mem (isFunction_of_isFunc hsFunc) (ZFSet.mem_sep.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_iff.mpr hi, hyX⟩, zfNat i, zfNat_mem_iff.mpr hi,
         apply seq (apply ef (zfNat i)), hyX, rfl, apply ef (zfNat i), hαFp, h1, h2⟩)
    have hsRan : ran s = p \ r := by
      ext y; rw [mem_ran, ZFSet.mem_sdiff]
      constructor
      · rintro ⟨j, hjy⟩
        obtain ⟨_, _, _, _, _, hpq, α, hαFp, _, hαy⟩ := ZFSet.mem_sep.mp hjy
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq
        obtain ⟨_, y', hy'pr, hαy'⟩ := ZFSet.mem_sep.mp hαFp
        have hEq : y = y' := (isFunction_of_isFunc hseqFunc).2 α y y' hαy hαy'
        exact ZFSet.mem_sdiff.mp (hEq ▸ hy'pr)
      · rintro ⟨hyp, hyr⟩
        obtain ⟨α, hαy⟩ := mem_ran.mp ((hA₁Sub p hpA₁).1 hyp)
        have hα1 := (ZFSet.pair_mem_prod.mp (hseqFunc.1 hαy)).1
        have hαFp : α ∈ Fp := ZFSet.mem_sep.mpr ⟨hα1, y, ZFSet.mem_sdiff.mpr ⟨hyp, hyr⟩, hαy⟩
        obtain ⟨j, hjα⟩ := mem_ran.mp (hefRan.symm ▸ hαFp)
        have hj := (ZFSet.pair_mem_prod.mp (hefFunc.1 hjα)).1
        have hyX := (ZFSet.pair_mem_prod.mp (hseqFunc.1 hαy)).2
        exact ⟨j, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hj, hyX⟩, j, hj, y, hyX, rfl,
          α, hαFp, hjα, hαy⟩⟩
    have hsW : s ∈ W := by
      refine ZFSet.mem_sep.mpr ⟨mem_finSeqs.mpr ⟨zfNat m, zfNat_mem_omega m, hsFunc⟩, hsFunc,
        ⟨p, hpA₂, fun z hz => ZFSet.mem_sdiff.mp (hsRan ▸ hz),
         fun z hzp hzr => hsRan.symm ▸ ZFSet.mem_sdiff.mpr ⟨hzp, hzr⟩⟩, ?_⟩
      intro i hi j hj hij u _ hiu v _ hjv α hα1 hαu β hβ1 hβv
      obtain ⟨in_, rfl⟩ := mem_omega_iff.mp
        (isOrdinal_omega.isTransitive.mem_trans hi (zfNat_mem_omega m))
      obtain ⟨jn, rfl⟩ := mem_omega_iff.mp
        (isOrdinal_omega.isTransitive.mem_trans hj (zfNat_mem_omega m))
      have hin : in_ < m := zfNat_mem_iff.mp hi
      have hjn : jn < m := zfNat_mem_iff.mp hj
      have hlt : in_ < jn := zfNat_mem_iff.mp hij
      have hαEq : α = apply ef (zfNat.{u} in_) := hseqInjFull α hα1 _
        (ZFSet.mem_sep.mp (apply_mem_codomain hefFunc hi)).1
        ((apply_eq_of_mem (isFunction_of_isFunc hseqFunc) hαu).trans
          ((apply_eq_of_mem (isFunction_of_isFunc hsFunc) hiu).symm.trans (hsApp in_ hin)))
      have hβEq : β = apply ef (zfNat.{u} jn) := hseqInjFull β hβ1 _
        (ZFSet.mem_sep.mp (apply_mem_codomain hefFunc hj)).1
        ((apply_eq_of_mem (isFunction_of_isFunc hseqFunc) hβv).trans
          ((apply_eq_of_mem (isFunction_of_isFunc hsFunc) hjv).symm.trans (hsApp jn hjn)))
      rw [hαEq, hβEq]; exact hefInc in_ hin jn hjn hlt
    refine ⟨fun i => apply ef (zfNat.{u} i),
      fun i hi => (ZFSet.mem_sep.mp (apply_mem_codomain hefFunc (zfNat_mem_iff.mpr hi))).1,
      fun i j hij hjm => hefInc i (lt_trans hij hjm) j hjm hij, s, hsW, hsApp, hsRan⟩
  · obtain ⟨_, _, ⟨p, hpA₂, h1, h2⟩, _⟩ := ZFSet.mem_sep.mp ht
    exact ⟨p, hpA₂, ZFSet.ext fun z => by
      rw [ZFSet.mem_sdiff]; exact ⟨h1 z, fun ⟨h3, h4⟩ => h2 z h3 h4⟩⟩

/-- Helper: every countable subset of `aleph1In M` is bounded below `aleph1In M`. -/
private theorem oca_countable_subset_aleph1_bounded {M : Set ZFSet.{u}} [TransitiveModel M]
    {S : ZFSet.{u}} (hSM : S ∈ M) (hSSub : S ⊆ aleph1In M) (hSCnt : IsCountableIn M S) :
    ∃ γ ∈ aleph1In M, ∀ α ∈ S, α ∈ γ := by
  have h1M : aleph1In M ∈ M := aleph1In_mem
  let u := ZFSet.sUnion S
  have huM : u ∈ M := TransitiveModel.sUnion_mem hSM
  have huOrd : ZFSet.IsOrdinal u :=
    isOrdinal_sUnion fun α hα => isOrdinal_aleph1In.mem (hSSub hα)
  have huCnt : IsCountableIn M u :=
    isCountableIn_sUnion_of_isCountableIn hSM hSCnt
      fun α hα => isCountableIn_of_mem_aleph1In (hSSub hα)
  have hu1 : u ∈ aleph1In M := by
    rcases ZFSet.IsOrdinal.mem_trichotomous huOrd (isOrdinal_aleph1In (M := M)) with
        hlt | hEq | hgt
    · exact hlt
    · exact (not_isCountableIn_aleph1In (hEq ▸ huCnt)).elim
    · exact (not_isCountableIn_aleph1In (isCountableIn_of_subset h1M huM
        (fun _ hz => huOrd.isTransitive.mem_trans hz hgt) huCnt)).elim
  have hSucc1 : insert u u ∈ aleph1In M := (isLimitOrdinal_aleph1In (M := M)).2.2 u hu1
  have hSucc2 : insert (insert u u) (insert u u) ∈ aleph1In M :=
    (isLimitOrdinal_aleph1In (M := M)).2.2 _ hSucc1
  refine ⟨insert (insert u u) (insert u u), hSucc2, fun α hαS => ?_⟩
  have hαLe : α ⊆ u := fun z hz => ZFSet.mem_sUnion.mpr ⟨α, hαS, hz⟩
  rcases ZFSet.IsOrdinal.mem_trichotomous
      ((isOrdinal_aleph1In (M := M)).mem (hSSub hαS)) huOrd with hlt | rfl | hgt
  · exact ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _ hlt)
  · exact ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert _ _)
  · exact (ZFSet.mem_irrefl u (hαLe hgt)).elim

/-- Helper: given countable `W₀` of `m`-tuples, ordinal `δ ∈ ω₁`, and uncountable `Δ`-system `A₂`
with root `r`, find `δ' ∈ ω₁` bounding `δ` and all `seq`-indices of `⋃_{t ∈ W₀} ran t`, together
with `p ∈ A₂` whose `p \ r` avoids `{ apply seq α | α ∈ δ' }`. -/
private theorem oca_bound_W0_and_pick_p {M : Set ZFSet.{u}} [TransitiveModel M]
    {X seq A₂ r W₀ δ : ZFSet.{u}} {m : ℕ} (hXM : X ∈ M) (hseqM : seq ∈ M)
    (hseqFunc : ZFSet.IsFunc (aleph1In M) X seq)
    (hseqInj : ∀ α ∈ aleph1In M, ∀ β ∈ α, apply seq α ≠ apply seq β)
    (hA₂M : A₂ ∈ M) (hA₂Unc : ¬ IsCountableIn M A₂) (hrM : r ∈ M)
    (hDelta : ∀ p₁ ∈ A₂, ∀ p₂ ∈ A₂, p₁ ≠ p₂ → p₁ ∩ p₂ = r)
    (hW₀M : W₀ ∈ M) (hW₀IsCnt : IsCountableIn M W₀)
    (hW₀Func : ∀ t ∈ W₀, ZFSet.IsFunc (zfNat.{u} m) X t) (hδ1 : δ ∈ aleph1In M) :
    ∃ δ' ∈ aleph1In M, δ ∈ δ' ∧
      (∀ t ∈ W₀, ∀ y ∈ ran t, ∀ α ∈ aleph1In M, ZFSet.pair α y ∈ seq → α ∈ δ') ∧
      ∃ p ∈ A₂, ∀ α ∈ δ', ∀ y ∈ p, y ∉ r → ZFSet.pair α y ∉ seq := by
  have hTrans := TransitiveModel.trans (M := M)
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have hmM : zfNat.{u} m ∈ M := hTrans TransitiveModel.omega_mem (zfNat_mem_omega m)
  let IdxW₀ := ZFSet.sep (fun α => α = δ ∨ ∃ t ∈ W₀, ∃ y ∈ ran t, ZFSet.pair α y ∈ seq) (aleph1In M)
  have hIdxM : IdxW₀ ∈ M := by
    have hRawI : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ρ 0 = ρ 1 ∨ ∃ t ∈ ρ 2, ∃ y ∈ ran t, ZFSet.pair (ρ 0) y ∈ ρ 3) :=
      (PureDelta0.eq 0 1).or (PureDelta0.bex 2 (PureDelta0.bex_ran 0 (PureDelta0.pair_mem 2 0 5)))
    have hD := hRawI.toDefinable1 (M := M) [δ, W₀, seq] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl
      · exact hTrans h1M hδ1
      · exact hW₀M
      · exact hseqM)
    exact TransitiveModel.sep_mem_of_definable (hD.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) h1M
  have hIdxCnt : IsCountableIn M IdxW₀ := by
    have hW₀ProdCnt : IsCountableIn M (ZFSet.prod W₀ (zfNat.{u} m)) :=
      isCountableIn_prod hW₀M hmM hW₀IsCnt
        (isCountableIn_of_mem_aleph1In (isOrdinal_aleph1In.isTransitive.mem_trans
          (zfNat_mem_omega m) omega_mem_aleph1In))
    let fMap := ZFSet.sep (fun pr => ∃ t ∈ W₀, ∃ j ∈ zfNat.{u} m, ∃ α ∈ IdxW₀,
        pr = ZFSet.pair (ZFSet.pair t j) α ∧ ∃ y ∈ X, ZFSet.pair j y ∈ t ∧ ZFSet.pair α y ∈ seq)
      (ZFSet.prod (ZFSet.prod W₀ (zfNat.{u} m)) IdxW₀)
    have hfMapM : fMap ∈ M := by
      have hRawF : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ t ∈ ρ 1, ∃ j ∈ ρ 2, ∃ α ∈ ρ 3,
            (∃ u ∈ ρ 6, u = ZFSet.pair t j ∧ ρ 0 = ZFSet.pair u α) ∧
            ∃ y ∈ ρ 4, ZFSet.pair j y ∈ t ∧ ZFSet.pair α y ∈ ρ 5) :=
        PureDelta0.bex 1 (PureDelta0.bex 3 (PureDelta0.bex 5
          ((PureDelta0.bex 9 ((PureDelta0.isPair 3 2 0).and (PureDelta0.isPair 0 1 4))).and
           (PureDelta0.bex 7 ((PureDelta0.pair_mem 2 0 3).and (PureDelta0.pair_mem 1 0 9))))))
      have hD := hRawF.toDefinable1 (M := M)
        [W₀, zfNat.{u} m, IdxW₀, X, seq, ZFSet.prod W₀ (zfNat.{u} m)] (fun z hz => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl | rfl | rfl | rfl | rfl
          · exact hW₀M
          · exact hmM
          · exact hIdxM
          · exact hXM
          · exact hseqM
          · exact TransitiveModel.prod_mem hW₀M hmM)
      exact TransitiveModel.sep_mem_of_definable (hD.of_iff fun ρ _ => by
        simp only [envCons_zero, envCons_succ, envOfList,
          List.getD_cons_zero, List.getD_cons_succ]
        refine exists_congr fun t => and_congr_right fun ht => exists_congr fun j =>
          and_congr_right fun hj => exists_congr fun α => and_congr_right fun _ =>
            and_congr ?_ Iff.rfl
        exact ⟨fun ⟨u, _, hu, hp⟩ => hu ▸ hp,
          fun hp => ⟨ZFSet.pair t j, ZFSet.pair_mem_prod.mpr ⟨ht, hj⟩, rfl, hp⟩⟩)
        (TransitiveModel.prod_mem (TransitiveModel.prod_mem hW₀M hmM) hIdxM)
    have hfMapFn : IsFunction fMap := by
      refine ⟨fun z hz => let ⟨u, _, α, _, hE⟩ := ZFSet.mem_prod.mp (ZFSet.sep_subset hz)
          ⟨u, α, hE⟩, fun u α₁ α₂ h1 h2 => ?_⟩
      obtain ⟨_, t₁, ht₁, j₁, _, _, hα₁, hp1, y₁, _, hjy1, hαy1⟩ := ZFSet.mem_sep.mp h1
      obtain ⟨_, t₂, _, j₂, _, _, hα₂, hp2, y₂, _, hjy2, hαy2⟩ := ZFSet.mem_sep.mp h2
      obtain ⟨hu1, rfl⟩ := ZFSet.pair_inj.mp hp1
      obtain ⟨hu2, rfl⟩ := ZFSet.pair_inj.mp hp2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hu1.symm.trans hu2)
      have hyEq : y₁ = y₂ := (isFunction_of_isFunc (hW₀Func t₁ ht₁)).2 j₁ y₁ y₂ hjy1 hjy2
      have hα1 := (ZFSet.mem_sep.mp hα₁).1
      have hα2 := (ZFSet.mem_sep.mp hα₂).1
      rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph1In.mem hα1)
          (isOrdinal_aleph1In.mem hα2) with hlt | hEq | hgt
      · exact (hseqInj α₂ hα2 α₁ hlt ((apply_eq_of_mem (isFunction_of_isFunc hseqFunc) hαy2).trans
          (hyEq.symm.trans (apply_eq_of_mem (isFunction_of_isFunc hseqFunc) hαy1).symm))).elim
      · exact hEq
      · exact (hseqInj α₁ hα1 α₂ hgt ((apply_eq_of_mem (isFunction_of_isFunc hseqFunc) hαy1).trans
          (hyEq.trans (apply_eq_of_mem (isFunction_of_isFunc hseqFunc) hαy2).symm))).elim
    have hSubU : IdxW₀ ⊆ insert δ (ran fMap) := fun α hα => by
      obtain ⟨_, hOr⟩ := ZFSet.mem_sep.mp hα
      rcases hOr with rfl | ⟨t, htW₀, y, hyRan, hαy⟩
      · exact ZFSet.mem_insert _ _
      · obtain ⟨j, hjy⟩ := mem_ran.mp hyRan
        have hj := (ZFSet.pair_mem_prod.mp ((hW₀Func t htW₀).1 hjy)).1
        have hyX := (ZFSet.pair_mem_prod.mp ((hW₀Func t htW₀).1 hjy)).2
        exact ZFSet.mem_insert_of_mem _ (mem_ran.mpr ⟨ZFSet.pair t j, ZFSet.mem_sep.mpr
          ⟨ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨htW₀, hj⟩, hα⟩,
           t, htW₀, j, hj, α, hα, rfl, y, hyX, hjy, hαy⟩⟩)
    have hRanCnt : IsCountableIn M (ran fMap) := by
      have hfFunc : ZFSet.IsFunc (dom fMap) (ran fMap) fMap :=
        ⟨fun z hz => let ⟨a, b, hE⟩ := hfMapFn.1 z hz
           hE ▸ ZFSet.pair_mem_prod.mpr ⟨mem_dom.mpr ⟨b, hE ▸ hz⟩, mem_ran.mpr ⟨a, hE ▸ hz⟩⟩,
         fun a ha => let ⟨b, hab⟩ := mem_dom.mp ha
           ⟨b, hab, fun b' hb' => hfMapFn.2 a b' b hb' hab⟩⟩
      exact isCountableIn_of_hasInjectionIn (ran_mem hfMapM) (dom_mem hfMapM)
        (hasInjectionIn_of_hasSurjectionIn (ran_mem hfMapM) (dom_mem hfMapM)
          ⟨fMap, hfMapM, hfFunc, fun b hb => let ⟨a, hab⟩ := mem_ran.mp hb
            ⟨a, mem_dom.mpr ⟨b, hab⟩, hab⟩⟩)
        (isCountableIn_of_subset (dom_mem hfMapM) (TransitiveModel.prod_mem hW₀M hmM)
          (fun a ha => let ⟨b, hab⟩ := mem_dom.mp ha
            (ZFSet.pair_mem_prod.mp (ZFSet.sep_subset hab)).1) hW₀ProdCnt)
    exact isCountableIn_of_subset hIdxM
      (TransitiveModel.insert_mem (hTrans h1M hδ1) (ran_mem hfMapM)) hSubU
      (isCountableIn_insert (hTrans h1M hδ1) (ran_mem hfMapM) hRanCnt)
  obtain ⟨δ', hδ'1, hδ'Gt⟩ := oca_countable_subset_aleph1_bounded hIdxM ZFSet.sep_subset hIdxCnt
  have hδ'M : δ' ∈ M := hTrans h1M hδ'1
  let Hit := ZFSet.sep (fun p => ∃ α ∈ δ', ∃ y ∈ p, y ∉ r ∧ ZFSet.pair α y ∈ seq) A₂
  have hHitM : Hit ∈ M := by
    have hRawH : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ α ∈ ρ 1, ∃ y ∈ ρ 0, y ∉ ρ 2 ∧ ZFSet.pair α y ∈ ρ 3) :=
      PureDelta0.bex 1 (PureDelta0.bex 1 ((PureDelta0.mem 0 4).not.and (PureDelta0.pair_mem 1 0 5)))
    have hD := hRawH.toDefinable1 (M := M) [δ', r, seq] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) hA₂M
  have hHitCnt : IsCountableIn M Hit := by
    let inj := ZFSet.sep (fun pr => ∃ p ∈ Hit, ∃ α ∈ δ', pr = ZFSet.pair p α ∧
        (∃ y ∈ p, y ∉ r ∧ ZFSet.pair α y ∈ seq) ∧
        ∀ β ∈ α, ∀ y ∈ p, y ∉ r → ZFSet.pair β y ∉ seq) (ZFSet.prod Hit δ')
    have hinjM : inj ∈ M := by
      have hRawJ : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ p ∈ ρ 1, ∃ α ∈ ρ 2, ρ 0 = ZFSet.pair p α ∧
            (∃ y ∈ p, y ∉ ρ 3 ∧ ZFSet.pair α y ∈ ρ 4) ∧
            ∀ β ∈ α, ∀ y ∈ p, y ∉ ρ 3 → ZFSet.pair β y ∉ ρ 4) :=
        PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
          ((PureDelta0.bex 1 ((PureDelta0.mem 0 6).not.and (PureDelta0.pair_mem 1 0 7))).and
           (PureDelta0.ball 0 (PureDelta0.ball 2
             ((PureDelta0.mem 0 7).not.imp (PureDelta0.pair_mem 1 0 8).not))))))
      have hD := hRawJ.toDefinable1 (M := M) [Hit, δ', r, seq] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl <;> assumption)
      exact TransitiveModel.sep_mem_of_definable (hD.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList,
          List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem hHitM hδ'M)
    refine isCountableIn_of_hasInjectionIn hHitM hδ'M
      ⟨inj, hinjM, ⟨ZFSet.sep_subset, fun p hp => ?_⟩, fun p₁ hp₁ p₂ hp₂ α _ h1 h2 => ?_⟩
      (isCountableIn_of_mem_aleph1In hδ'1)
    · obtain ⟨_, α₁, hα₁, y₁, hy₁p, hy₁r, hα₁y₁⟩ := ZFSet.mem_sep.mp hp
      let S : Set Ordinal.{u} :=
        { rk | ∃ α ∈ δ', rk = α.rank ∧ ∃ y ∈ p, y ∉ r ∧ ZFSet.pair α y ∈ seq }
      obtain ⟨α₀, hα₀, hα₀rk, y₀, hy₀p, hy₀r, hα₀y₀⟩ :=
        WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S
          ⟨α₁.rank, α₁, hα₁, rfl, y₁, hy₁p, hy₁r, hα₁y₁⟩
      have hMin : ∀ β ∈ α₀, ∀ y ∈ p, y ∉ r → ZFSet.pair β y ∉ seq := fun β hβ y hyp hyr hβy =>
        WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) S
          ⟨β, (isOrdinal_aleph1In.mem hδ'1).isTransitive.mem_trans hβ hα₀, rfl, y, hyp, hyr, hβy⟩
          (hα₀rk ▸ ZFSet.rank_lt_of_mem hβ)
      refine ⟨α₀, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp, hα₀⟩, p, hp, α₀, hα₀, rfl,
        ⟨y₀, hy₀p, hy₀r, hα₀y₀⟩, hMin⟩, fun α' hα' => ?_⟩
      obtain ⟨_, _, _, _, hα'δ, hpq, ⟨y', hy'p, hy'r, hα'y'⟩, hMin'⟩ := ZFSet.mem_sep.mp hα'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq
      rcases ZFSet.IsOrdinal.mem_trichotomous
          ((isOrdinal_aleph1In.mem hδ'1).mem hα'δ) ((isOrdinal_aleph1In.mem hδ'1).mem hα₀) with
        hlt | hEq | hgt
      · exact (hMin α' hlt y' hy'p hy'r hα'y').elim
      · exact hEq
      · exact (hMin' α₀ hgt y₀ hy₀p hy₀r hα₀y₀).elim
    · obtain ⟨_, _, _, _, _, hp1, ⟨y₁, hy₁p, hy₁r, hαy₁⟩, _⟩ := ZFSet.mem_sep.mp h1
      obtain ⟨_, _, _, _, _, hp2, ⟨y₂, hy₂p, hy₂r, hαy₂⟩, _⟩ := ZFSet.mem_sep.mp h2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1
      obtain ⟨rfl, hαEq⟩ := ZFSet.pair_inj.mp hp2; subst hαEq
      have hyEq : y₁ = y₂ := (isFunction_of_isFunc hseqFunc).2 α y₁ y₂ hαy₁ hαy₂
      by_contra hne
      have hInR : y₁ ∈ r := hDelta p₁ (ZFSet.mem_sep.mp hp₁).1 p₂
        (ZFSet.mem_sep.mp hp₂).1 hne ▸ ZFSet.mem_inter.mpr ⟨hy₁p, hyEq ▸ hy₂p⟩
      exact hy₁r hInR
  have hExP : ∃ p ∈ A₂, p ∉ Hit := by
    by_contra hAll; push Not at hAll
    exact hA₂Unc (isCountableIn_of_subset hA₂M hHitM hAll hHitCnt)
  obtain ⟨p, hpA₂, hpNotHit⟩ := hExP
  refine ⟨δ', hδ'1, hδ'Gt δ (ZFSet.mem_sep.mpr ⟨hδ1, Or.inl rfl⟩),
    fun t htW₀ y hyRan α hα1 hαy =>
      hδ'Gt α (ZFSet.mem_sep.mpr ⟨hα1, Or.inr ⟨t, htW₀, y, hyRan, hαy⟩⟩),
    p, hpA₂, fun α hαδ' y hyp hyr hαy =>
      hpNotHit (ZFSet.mem_sep.mpr ⟨hpA₂, α, hαδ', y, hyp, hyr, hαy⟩)⟩

/-- The poset `Q` of the model `M` has no uncountable antichain in any larger model with the same
`ω₁` and the same countable sets of finite sequences of elements of `X`. -/
def ThinOver {M : Set ZFSet.{u}} [TransitiveModel M] (X : ZFSet.{u})
    (Q : ForcingPoset M) : Prop :=
  ∀ K : Set ZFSet.{u}, ∀ _ : TransitiveModel K, M ⊆ K → aleph1In K = aleph1In M →
    (∀ Z ∈ cntSubsetsIn K (finSeqs X), Z ∈ cntSubsetsIn M (finSeqs X)) → ThinIn K Q

theorem ThinOver.hasCCC {M : Set ZFSet.{u}} [TransitiveModel M] {X : ZFSet.{u}}
    {Q : ForcingPoset M} (h : ThinOver X Q) : HasCCC M Q := fun A hA hanti ↦
  h M inferInstance subset_rfl rfl (fun _ hZ ↦ hZ) A hA hanti.1 hanti.2

/-- Todorčević's poset of finite homogeneous subsets of an avoiding sequence is thin in larger
models. -/
private theorem exists_homogeneousPoset_thinOver {M : Set ZFSet.{u}} [TransitiveModel M]
    {θ R X B enum seq eX : ZFSet.{u}} (hθM : θ ∈ M) (hθReg : IsRegularCardinalIn M θ)
    (h1θ : aleph1In M ∈ θ)
    (hXM : X ∈ M) (hXSub : X ⊆ TransitiveModel.funsIn M ZFSet.omega.{u} ZFSet.omega.{u})
    (hBM : B ∈ M) (hBSymm : OCABasisSymm B)
    (henumSurj : ∀ W₀ ∈ cntSubsetsIn M (finSeqs X), ∃ δ ∈ aleph1In M, ZFSet.pair δ W₀ ∈ enum)
    (hseqM : seq ∈ M) (hseqFunc : ZFSet.IsFunc (aleph1In M) X seq)
    (hseqInj : ∀ α ∈ aleph1In M, ∀ β ∈ α, apply seq α ≠ apply seq β)
    (hNProps : ∀ α ∈ aleph1In M,
      let seed := ({X, B, finSeqs ZFSet.omega.{u}, ZFSet.omega.{u}, eX} : ZFSet.{u}) ∪
        (ran (restrict enum α) ∪ ran (restrict seq α))
      let Nα := skolemHull (heredCardLtIn M θ) R seed
      IsCountableElemSubmodel M Nα (heredCardLtIn M θ) ∧
      seed ⊆ Nα ∧
      ∀ A ∈ Nα, A ⊆ X → (∀ u ∈ A, ∀ v ∈ A, u ≠ v → ¬ OCAOpenPair B u v) → apply seq α ∉ A) :
    ∃ Q₀ : ForcingPoset M,
      Q₀.P = ZFSet.sep (fun F => ∀ x ∈ F, ∀ y ∈ F, x ≠ y → OCAOpenPair B x y)
        (ocaFinSubsetsIn M (ran seq)) ∧
      Q₀.le = ZFSet.sep (fun pr => ∃ q₁ ∈ Q₀.P, ∃ q₂ ∈ Q₀.P, pr = ZFSet.pair q₁ q₂ ∧ q₂ ⊆ q₁)
        (ZFSet.prod Q₀.P Q₀.P) ∧
      Q₀.one = ∅ ∧ ThinOver X Q₀ := by
  have hTrans := TransitiveModel.trans (M := M)
  let Y := ran seq
  have hYM : Y ∈ M := ran_mem hseqM
  let Q₀P := ZFSet.sep (fun F => ∀ x ∈ F, ∀ y ∈ F, x ≠ y → OCAOpenPair B x y) (ocaFinSubsetsIn M Y)
  have hQ₀PM : Q₀P ∈ M := by
    have hFSW : finSeqs ZFSet.omega.{u} ∈ M := finSeqs_mem_of_mem TransitiveModel.omega_mem
    have hRawK0 : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∀ x ∈ ρ 0, ∀ y ∈ ρ 0, x ≠ y →
          ∃ s ∈ ρ 1, ∃ t ∈ ρ 1, ZFSet.pair s t ∈ ρ 2 ∧ s ⊆ x ∧ t ⊆ y) :=
      PureDelta0.ball 0 (PureDelta0.ball 1 ((PureDelta0.eq 1 0).not.imp
        (PureDelta0.bex 3 (PureDelta0.bex 4 ((PureDelta0.pair_mem 1 0 6).and
          ((PureDelta0.subset 1 3).and (PureDelta0.subset 0 2)))))))
    have hD := hRawK0.toDefinable1 (M := M) [finSeqs ZFSet.omega.{u}, B] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ, OCAOpenPair]) (ocaFinSubsetsIn_mem hYM)
  let Q₀le := ZFSet.sep (fun pr => ∃ q₁ ∈ Q₀P, ∃ q₂ ∈ Q₀P, pr = ZFSet.pair q₁ q₂ ∧ q₂ ⊆ q₁)
    (ZFSet.prod Q₀P Q₀P)
  have hQ₀leM : Q₀le ∈ M := by
    have hRawLe : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ q₁ ∈ ρ 1, ∃ q₂ ∈ ρ 1, ρ 0 = ZFSet.pair q₁ q₂ ∧ q₂ ⊆ q₁) :=
      PureDelta0.bex 1 (PureDelta0.bex 2 ((PureDelta0.isPair 1 0 2).and (PureDelta0.subset 0 1)))
    have hDL := hRawLe.toDefinable1 (M := M) [Q₀P] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz; exact hz ▸ hQ₀PM)
    exact TransitiveModel.sep_mem_of_definable (hDL.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero])
      (TransitiveModel.prod_mem hQ₀PM hQ₀PM)
  have h0P : (∅ : ZFSet.{u}) ∈ Q₀P := ZFSet.mem_sep.mpr
    ⟨(mem_ocaFinSubsetsIn hYM).mpr ⟨TransitiveModel.empty_mem M,
       fun _ h => (ZFSet.notMem_empty _ h).elim, isFiniteIn_empty⟩,
     fun _ h => (ZFSet.notMem_empty _ h).elim⟩
  have hRaw : IsRawForcingPoset Q₀P Q₀le ∅ :=
    ⟨h0P, ZFSet.sep_subset,
     fun p hp => ZFSet.mem_sep.mpr
       ⟨ZFSet.pair_mem_prod.mpr ⟨hp, hp⟩, p, hp, p, hp, rfl, fun _ h => h⟩,
     fun p hp q _ r hr h1 h2 => by
       obtain ⟨_, _, _, _, _, hp1, hqp⟩ := ZFSet.mem_sep.mp h1
       obtain ⟨_, _, _, _, _, hp2, hrq⟩ := ZFSet.mem_sep.mp h2
       obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1
       obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2
       exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp, hr⟩, p, hp, r, hr, rfl,
         fun _ hz => hqp (hrq hz)⟩,
     fun p hp => ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp, h0P⟩, p, hp, ∅, h0P, rfl,
       fun _ h => (ZFSet.notMem_empty _ h).elim⟩⟩
  let Q₀ := mkForcingPosetOfRaw hQ₀PM hQ₀leM (TransitiveModel.empty_mem M) hRaw
  refine ⟨Q₀, rfl, rfl, rfl, fun K _ hMK h1K hcnt A hAM hASub hAAnti => ?_⟩
  have h1 : ∀ {α}, α ∈ aleph1In K → α ∈ aleph1In M := fun h ↦ h1K ▸ h
  have hseqFuncK : ZFSet.IsFunc (aleph1In K) X seq := h1K.symm ▸ hseqFunc
  have hseqInjK : ∀ α ∈ aleph1In K, ∀ β ∈ α, apply seq α ≠ apply seq β :=
    fun α hα ↦ hseqInj α (h1 hα)
  have hTransK := TransitiveModel.trans (M := K)
  have hXK := hMK hXM
  have hseqK := hMK hseqM
  by_contra hAUnc
  have hASub' : A ⊆ Q₀P := hASub
  have hAFin : ∀ p ∈ A, IsFiniteIn K p := fun p hp =>
    let ⟨n, f, hf, hb⟩ := ((mem_ocaFinSubsetsIn hYM).mp (ZFSet.mem_sep.mp (hASub' hp)).1).2.2
    ⟨n, f, hMK hf, hb⟩
  obtain ⟨A₁, hA₁M, hA₁SubA, hA₁Unc, r, hrM, hDelta⟩ := delta_system_lemma hAM hAUnc hAFin
  have hA₁Props : ∀ p ∈ A₁, p ⊆ Y ∧ IsFiniteIn K p := fun p hp =>
    ⟨((mem_ocaFinSubsetsIn hYM).mp (ZFSet.mem_sep.mp (hASub' (hA₁SubA hp))).1).2.1,
      hAFin p (hA₁SubA hp)⟩
  obtain ⟨m, hmPos, A₂, hA₂M, hA₂SubA₁, hA₂Unc, W, hWM, hWSub, hWFunc, hA₂ToW, hWToA₂⟩ :=
    oca_delta_to_sorted_tuples hXK hseqK hseqFuncK hseqInjK hA₁M hA₁Unc hrM hA₁Props hDelta
  obtain ⟨W₀, hW₀CntK, hW₀SubW, hW₀Dense⟩ := oca_exists_dense_cnt_subset hXK hWM hWSub hWFunc
  have hW₀Cnt := hcnt W₀ hW₀CntK
  obtain ⟨δ, hδ1, hδW₀⟩ := henumSurj W₀ hW₀Cnt
  have hW₀K : W₀ ∈ K := ((mem_cntSubsetsIn (finSeqs_mem_of_mem hXK)).mp hW₀CntK).1
  have hW₀IsCnt : IsCountableIn K W₀ :=
    ((mem_cntSubsetsIn (finSeqs_mem_of_mem hXK)).mp hW₀CntK).2.2
  obtain ⟨δ', hδ'1, hδLt, hδ'Bound, p, hpA₂, hpNotHit⟩ := oca_bound_W0_and_pick_p hXK hseqK
    hseqFuncK hseqInjK hA₂M hA₂Unc hrM (fun p₁ h1 p₂ h2 => hDelta p₁ (hA₂SubA₁ h1) p₂ (hA₂SubA₁ h2))
    hW₀K hW₀IsCnt (fun t ht => hWFunc t (hW₀SubW ht)) (h1K.symm ▸ hδ1)
  replace hδ'1 := h1 hδ'1
  obtain ⟨e, he1K, heInc, s, hsW, hsEq, hsRan⟩ := hA₂ToW p hpA₂
  have he1 := fun i hi ↦ h1 (he1K i hi)
  have he0Gt : δ' ⊆ e 0 := by
    rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph1In.mem hδ'1)
        (isOrdinal_aleph1In.mem (he1 0 hmPos)) with hlt | rfl | hgt
    · exact fun z hz => (isOrdinal_aleph1In.mem (he1 0 hmPos)).isTransitive.mem_trans hz hlt
    · exact fun _ h => h
    · exfalso
      have hyIn : apply seq (e 0) ∈ p \ r := by
        rw [← hsRan, ← hsEq 0 hmPos]
        exact mem_ran.mpr ⟨zfNat 0, pair_apply_mem (isFunction_of_isFunc (hWFunc s hsW))
          ((dom_eq_of_isFunc (hWFunc s hsW)).symm ▸ zfNat_mem_iff.mpr hmPos)⟩
      exact hpNotHit (e 0) hgt (apply seq (e 0)) (ZFSet.mem_sdiff.mp hyIn).1
        (ZFSet.mem_sdiff.mp hyIn).2 (pair_apply_mem (isFunction_of_isFunc hseqFunc)
          ((dom_eq_of_isFunc hseqFunc).symm ▸ he1 0 hmPos))
  have hW₀InN : W₀ ∈ skolemHull (heredCardLtIn M θ) R
      (({X, B, finSeqs ZFSet.omega.{u}, ZFSet.omega.{u}, eX} : ZFSet.{u}) ∪
        (ran (restrict enum (e 0)) ∪ ran (restrict seq (e 0)))) :=
    (hNProps (e 0) (he1 0 hmPos)).2.1 (ZFSet.mem_union.mpr (Or.inr (ZFSet.mem_union.mpr
      (Or.inl (mem_ran.mpr ⟨δ, pair_mem_restrict.mpr ⟨hδW₀, he0Gt hδLt⟩⟩)))))
  have hsClique : ∀ i < m, ∀ j < m, i ≠ j →
      OCAOpenPair B (apply s (zfNat.{u} i)) (apply s (zfNat.{u} j)) := by
    intro i hi j hj hij
    have hpQ := hASub' (hA₁SubA (hA₂SubA₁ hpA₂))
    have hsiP : apply s (zfNat.{u} i) ∈ p :=
      (ZFSet.mem_sdiff.mp (hsRan ▸ mem_ran.mpr ⟨zfNat i, pair_apply_mem
        (isFunction_of_isFunc (hWFunc s hsW))
        ((dom_eq_of_isFunc (hWFunc s hsW)).symm ▸ zfNat_mem_iff.mpr hi)⟩)).1
    have hsjP : apply s (zfNat.{u} j) ∈ p :=
      (ZFSet.mem_sdiff.mp (hsRan ▸ mem_ran.mpr ⟨zfNat j, pair_apply_mem
        (isFunction_of_isFunc (hWFunc s hsW))
        ((dom_eq_of_isFunc (hWFunc s hsW)).symm ▸ zfNat_mem_iff.mpr hj)⟩)).1
    have hNe : apply s (zfNat.{u} i) ≠ apply s (zfNat.{u} j) := by
      rw [hsEq i hi, hsEq j hj]
      rcases lt_or_gt_of_ne hij with hlt | hgt
      · exact (hseqInj (e j) (he1 j hj) (e i) (heInc i j hlt hj)).symm
      · exact hseqInj (e i) (he1 i hi) (e j) (heInc j i hgt hi)
    exact (ZFSet.mem_sep.mp hpQ).2 _ hsiP _ hsjP hNe
  obtain ⟨t, htW₀, htCompat⟩ := oca_find_compat_in_W0 hθM hθReg h1θ hXSub hNProps hseqFunc hmPos
    he1 heInc (hWFunc s hsW) hsEq hsClique hW₀InN (fun t ht => hWFunc t (hW₀SubW ht))
    (fun u hu => hW₀Dense s hsW u hu)
  obtain ⟨q, hqA₂, htRan⟩ := hWToA₂ t (hW₀SubW htW₀)
  have hqpNe : q ≠ p := by
    intro hEq
    have ht0 : apply t (zfNat.{u} 0) ∈ p \ r := hEq ▸ htRan ▸ mem_ran.mpr ⟨zfNat 0, pair_apply_mem
      (isFunction_of_isFunc (hWFunc t (hW₀SubW htW₀)))
      ((dom_eq_of_isFunc (hWFunc t (hW₀SubW htW₀))).symm ▸ zfNat_mem_iff.mpr hmPos)⟩
    obtain ⟨α, hαt0⟩ := mem_ran.mp ((hA₁Props p (hA₂SubA₁ hpA₂)).1 (ZFSet.mem_sdiff.mp ht0).1)
    have hα1 := (ZFSet.pair_mem_prod.mp (hseqFunc.1 hαt0)).1
    exact hpNotHit α (hδ'Bound t htW₀ _ (htRan.symm ▸ hEq.symm ▸ ht0) α (h1K.symm ▸ hα1) hαt0) _
      (ZFSet.mem_sdiff.mp ht0).1 (ZFSet.mem_sdiff.mp ht0).2 hαt0
  have hpQ : p ∈ Q₀P := hASub' (hA₁SubA (hA₂SubA₁ hpA₂))
  have hqQ : q ∈ Q₀P := hASub' (hA₁SubA (hA₂SubA₁ hqA₂))
  have hpqQ : p ∪ q ∈ Q₀P := by
    refine ZFSet.mem_sep.mpr ⟨(mem_ocaFinSubsetsIn hYM).mpr
      ⟨TransitiveModel.union_mem (hTrans hQ₀PM hpQ) (hTrans hQ₀PM hqQ),
       fun z hz => (ZFSet.mem_union.mp hz).elim (fun h => (hA₁Props p (hA₂SubA₁ hpA₂)).1 h)
         (fun h => (hA₁Props q (hA₂SubA₁ hqA₂)).1 h),
       isFiniteIn_union (hTrans hQ₀PM hpQ) (hTrans hQ₀PM hqQ)
         ((mem_ocaFinSubsetsIn hYM).mp (ZFSet.mem_sep.mp hpQ).1).2.2
         ((mem_ocaFinSubsetsIn hYM).mp (ZFSet.mem_sep.mp hqQ).1).2.2⟩, fun x hx y hy hxy => ?_⟩
    have hCross : ∀ u ∈ q \ r, ∀ v ∈ p \ r, OCAOpenPair B u v := fun u hu v hv => by
      obtain ⟨i, hiu⟩ := mem_ran.mp (htRan.symm ▸ hu)
      obtain ⟨j, hjv⟩ := mem_ran.mp (hsRan.symm ▸ hv)
      have hi := (ZFSet.pair_mem_prod.mp ((hWFunc t (hW₀SubW htW₀)).1 hiu)).1
      have hj := (ZFSet.pair_mem_prod.mp ((hWFunc s hsW).1 hjv)).1
      obtain ⟨in_, rfl⟩ :=
        mem_omega_iff.mp (isOrdinal_omega.isTransitive.mem_trans hi (zfNat_mem_omega m))
      obtain ⟨jn, rfl⟩ :=
        mem_omega_iff.mp (isOrdinal_omega.isTransitive.mem_trans hj (zfNat_mem_omega m))
      rw [← apply_eq_of_mem (isFunction_of_isFunc (hWFunc t (hW₀SubW htW₀))) hiu,
        ← apply_eq_of_mem (isFunction_of_isFunc (hWFunc s hsW)) hjv]
      exact htCompat in_ (zfNat_mem_iff.mp hi) jn (zfNat_mem_iff.mp hj)
    rcases ZFSet.mem_union.mp hx with hxp | hxq <;> rcases ZFSet.mem_union.mp hy with hyp | hyq
    · exact (ZFSet.mem_sep.mp hpQ).2 x hxp y hyp hxy
    · by_cases hxr : x ∈ r
      · exact (ZFSet.mem_sep.mp hqQ).2 x (ZFSet.mem_inter.mp
          ((hDelta q (hA₂SubA₁ hqA₂) p (hA₂SubA₁ hpA₂) hqpNe).symm ▸ hxr)).1 y hyq hxy
      · by_cases hyr : y ∈ r
        · exact (ZFSet.mem_sep.mp hpQ).2 x hxp y (ZFSet.mem_inter.mp
            ((hDelta q (hA₂SubA₁ hqA₂) p (hA₂SubA₁ hpA₂) hqpNe).symm ▸ hyr)).2 hxy
        · exact oca_openPair_symm hBSymm
            (hCross y (ZFSet.mem_sdiff.mpr ⟨hyq, hyr⟩) x (ZFSet.mem_sdiff.mpr ⟨hxp, hxr⟩))
    · by_cases hyr : y ∈ r
      · exact (ZFSet.mem_sep.mp hqQ).2 x hxq y (ZFSet.mem_inter.mp
          ((hDelta q (hA₂SubA₁ hqA₂) p (hA₂SubA₁ hpA₂) hqpNe).symm ▸ hyr)).1 hxy
      · by_cases hxr : x ∈ r
        · exact (ZFSet.mem_sep.mp hpQ).2 x (ZFSet.mem_inter.mp
            ((hDelta q (hA₂SubA₁ hqA₂) p (hA₂SubA₁ hpA₂) hqpNe).symm ▸ hxr)).2 y hyp hxy
        · exact hCross x (ZFSet.mem_sdiff.mpr ⟨hxq, hxr⟩) y (ZFSet.mem_sdiff.mpr ⟨hyp, hyr⟩)
    · exact (ZFSet.mem_sep.mp hqQ).2 x hxq y hyq hxy
  exact hAAnti q (hA₁SubA (hA₂SubA₁ hqA₂)) p (hA₁SubA (hA₂SubA₁ hpA₂)) hqpNe
    ⟨p ∪ q, hpqQ,
     show ZFSet.pair (p ∪ q) q ∈ Q₀le from ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hpqQ, hqQ⟩,
       p ∪ q, hpqQ, q, hqQ, rfl, fun _ h => ZFSet.mem_union.mpr (Or.inr h)⟩,
     show ZFSet.pair (p ∪ q) p ∈ Q₀le from ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hpqQ, hpQ⟩,
       p ∪ q, hpqQ, p, hpQ, rfl, fun _ h => ZFSet.mem_union.mpr (Or.inl h)⟩⟩

/-- **The poset for an open colouring**: under `CH`, if `X ⊆ ω^ω` has size `≤ ℵ₁` (via
`eX : X ↪ ω₁`) and the symmetric `B` is not `σ`-`K₁`-homogeneous on `X`, then there is a poset
`Q` in `M` which is thin in larger models, whose conditions are finite `K₀`-homogeneous subsets of
`X` ordered by `⊇`, and in which
`{ q ∈ Q.P | ∃ x ∈ q, ∀ β ∈ γ, (x, β) ∉ eX }` is dense for every `γ ∈ ω₁`. -/
theorem exists_thinOver_poset_of_ch {M : Set ZFSet.{u}} [TransitiveModel M]
    (hCH : CHIn M) {X eX B : ZFSet.{u}} (hXM : X ∈ M)
    (hXSub : X ⊆ TransitiveModel.funsIn M ZFSet.omega.{u} ZFSet.omega.{u})
    (heXM : eX ∈ M) (heXInj : IsInjection X (aleph1In M) eX)
    (hBM : B ∈ M) (hBSymm : OCABasisSymm B) (hNot : ¬ OCASigmaK1HomIn M X B) :
    ∃ Q : ForcingPoset M, ThinOver X Q ∧
      Q.P ⊆ ocaFinSubsetsIn M X ∧
      (∀ q ∈ Q.P, ∀ x ∈ q, ∀ y ∈ q, x ≠ y → OCAOpenPair B x y) ∧
      (∀ q₁ ∈ Q.P, ∀ q₂ ∈ Q.P, Q.Le q₁ q₂ ↔ q₂ ⊆ q₁) ∧
      ∀ γ ∈ aleph1In M, ∀ p ∈ Q.P, ∃ q ∈ Q.P, Q.Le q p ∧
        ∃ x ∈ q, ∀ β ∈ γ, ZFSet.pair x β ∉ eX := by
  have hTrans := TransitiveModel.trans (M := M)
  have h1M : aleph1In M ∈ M := aleph1In_mem
  obtain ⟨θ, hθM, hθReg, h1θ, R, _, _, enum, _, _, henumSurj, seq, hseqM, hseqFunc,
    hseqProps, hNProps⟩ := oca_ch_exists_avoiding_seq hCH hXM heXM heXInj hBM hNot
  obtain ⟨Q₀, hQ₀P, hQ₀le, _, hQ₀Thin⟩ := exists_homogeneousPoset_thinOver hθM hθReg h1θ hXM
    hXSub hBM hBSymm henumSurj hseqM hseqFunc (fun α hα β hβα => (hseqProps α hα β hβα).1) hNProps
  have hQ₀CCC := hQ₀Thin.hasCCC
  have hYSubX : ran seq ⊆ X := fun y hy => by
    obtain ⟨α, hαy⟩ := mem_ran.mp hy; exact (ZFSet.pair_mem_prod.mp (hseqFunc.1 hαy)).2
  -- Find master condition `p₀ = {apply seq α*} ∈ Q₀.P` avoiding `Bad`!
  let Bad := ZFSet.sep (fun p => ∃ γ ∈ aleph1In M,
      ∀ q ∈ Q₀.P, p ⊆ q → ∀ x ∈ q, ∃ β ∈ γ, ZFSet.pair x β ∈ eX) Q₀.P
  have hBadM : Bad ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ γ ∈ ρ 1, ∀ q ∈ ρ 2, ρ 0 ⊆ q → ∀ x ∈ q, ∃ β ∈ γ, ZFSet.pair x β ∈ ρ 3) :=
      PureDelta0.bex 1 (PureDelta0.ball 3 ((PureDelta0.subset 2 0).imp
        (PureDelta0.ball 0 (PureDelta0.bex 2 (PureDelta0.pair_mem 1 0 7)))))
    have hD := hRaw.toDefinable1 (M := M) [aleph1In M, Q₀.P, eX] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl
      · exact h1M
      · exact Q₀.P_mem
      · exact heXM)
    exact TransitiveModel.sep_mem_of_definable (hD.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) Q₀.P_mem
  obtain ⟨Abad, hAbadIn, hAbadSub, hAbadMax⟩ :=
    exists_max_antichain_in_subset Q₀ hBadM ZFSet.sep_subset
  obtain ⟨hAbadM, hAbadAnti⟩ := (mem_antichainsIn Q₀).mp hAbadIn
  have hAbadCnt : IsCountableIn M Abad := hQ₀CCC Abad hAbadM hAbadAnti
  -- For each `b ∈ Abad`, pick least `γ_b ∈ ω₁` witnessing `b ∈ Bad`; bound all `γ_b` below `α*`.
  let GSet := ZFSet.sep (fun pr => ∃ b ∈ Abad, ∃ γ ∈ aleph1In M, pr = ZFSet.pair b γ ∧
      (∀ q ∈ Q₀.P, b ⊆ q → ∀ x ∈ q, ∃ β ∈ γ, ZFSet.pair x β ∈ eX) ∧
      ∀ γ' ∈ γ, ∃ q ∈ Q₀.P, b ⊆ q ∧ ∃ x ∈ q, ∀ β ∈ γ', ZFSet.pair x β ∉ eX)
    (ZFSet.prod Abad (aleph1In M))
  have hGSetM : GSet ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ b ∈ ρ 1, ∃ γ ∈ ρ 2, ρ 0 = ZFSet.pair b γ ∧
          (∀ q ∈ ρ 3, b ⊆ q → ∀ x ∈ q, ∃ β ∈ γ, ZFSet.pair x β ∈ ρ 4) ∧
          ∀ γ' ∈ γ, ∃ q ∈ ρ 3, b ⊆ q ∧ ∃ x ∈ q, ∀ β ∈ γ', ZFSet.pair x β ∉ ρ 4) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        ((PureDelta0.ball 5 ((PureDelta0.subset 2 0).imp
            (PureDelta0.ball 0 (PureDelta0.bex 2 (PureDelta0.pair_mem 1 0 9))))).and
         (PureDelta0.ball 0 (PureDelta0.bex 6 ((PureDelta0.subset 3 0).and
            (PureDelta0.bex 0 (PureDelta0.ball 2 (PureDelta0.pair_mem 1 0 10).not))))))))
    have hD := hRaw.toDefinable1 (M := M) [Abad, aleph1In M, Q₀.P, eX] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl
      · exact hAbadM
      · exact h1M
      · exact Q₀.P_mem
      · exact heXM)
    exact TransitiveModel.sep_mem_of_definable (hD.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem hAbadM h1M)
  have hGSetFunc : ZFSet.IsFunc Abad (aleph1In M) GSet := by
    refine ⟨ZFSet.sep_subset, fun b hb => ?_⟩
    obtain ⟨_, γ₁, hγ₁, hWit₁⟩ := ZFSet.mem_sep.mp (hAbadSub hb)
    let S : Set Ordinal.{u} :=
      { rk | ∃ γ ∈ aleph1In M, rk = γ.rank ∧
          ∀ q ∈ Q₀.P, b ⊆ q → ∀ x ∈ q, ∃ β ∈ γ, ZFSet.pair x β ∈ eX }
    obtain ⟨γ₀, hγ₀, hγ₀rk, hWit₀⟩ :=
      WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S ⟨γ₁.rank, γ₁, hγ₁, rfl, hWit₁⟩
    have hMin₀ : ∀ γ' ∈ γ₀, ∃ q ∈ Q₀.P, b ⊆ q ∧ ∃ x ∈ q, ∀ β ∈ γ', ZFSet.pair x β ∉ eX := by
      intro γ' hγ'; by_contra hNo; push Not at hNo
      exact WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) S
        ⟨γ', isOrdinal_aleph1In.isTransitive.mem_trans hγ' hγ₀, rfl, hNo⟩
        (hγ₀rk ▸ ZFSet.rank_lt_of_mem hγ')
    refine ⟨γ₀, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hb, hγ₀⟩, b, hb, γ₀, hγ₀, rfl,
      hWit₀, hMin₀⟩, fun γ' hγ' => ?_⟩
    obtain ⟨_, _, _, _, hγ'1, hpq, hWit', hMin'⟩ := ZFSet.mem_sep.mp hγ'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq
    rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph1In.mem hγ'1)
        (isOrdinal_aleph1In.mem hγ₀) with hlt | hEq | hgt
    · obtain ⟨q, hqP, hbq, x, hxq, hxNo⟩ := hMin₀ γ' hlt
      obtain ⟨β, hβ, hxβ⟩ := hWit' q hqP hbq x hxq; exact (hxNo β hβ hxβ).elim
    · exact hEq
    · obtain ⟨q, hqP, hbq, x, hxq, hxNo⟩ := hMin' γ₀ hgt
      obtain ⟨β, hβ, hxβ⟩ := hWit₀ q hqP hbq x hxq; exact (hxNo β hβ hxβ).elim
  have hRanCnt : IsCountableIn M (ran GSet) := by
    have hGSub : ran GSet ⊆ aleph1In M := fun γ hγ => by
      obtain ⟨b, hbγ⟩ := mem_ran.mp hγ; exact (ZFSet.pair_mem_prod.mp (hGSetFunc.1 hbγ)).2
    have hSurj : HasSurjectionIn M Abad (ran GSet) :=
      ⟨GSet, hGSetM, ⟨fun z hz => let ⟨b, hb, γ, _, hE⟩ := ZFSet.mem_prod.mp (hGSetFunc.1 hz)
         hE ▸ ZFSet.pair_mem_prod.mpr ⟨hb, mem_ran.mpr ⟨b, hE ▸ hz⟩⟩, hGSetFunc.2⟩,
       fun γ hγ => let ⟨b, hbγ⟩ := mem_ran.mp hγ
         ⟨b, (ZFSet.pair_mem_prod.mp (hGSetFunc.1 hbγ)).1, hbγ⟩⟩
    exact isCountableIn_of_hasInjectionIn (ran_mem hGSetM) hAbadM
      (hasInjectionIn_of_hasSurjectionIn (ran_mem hGSetM) hAbadM hSurj) hAbadCnt
  obtain ⟨αStar, hαStar1, hαStarGt⟩ := oca_countable_subset_aleph1_bounded (ran_mem hGSetM)
    (fun γ hγ => let ⟨b, hbγ⟩ := mem_ran.mp hγ
      (ZFSet.pair_mem_prod.mp (hGSetFunc.1 hbγ)).2) hRanCnt
  let yStar := apply seq αStar
  have hyStarY : yStar ∈ ran seq := mem_ran.mpr ⟨αStar, pair_apply_mem
    (isFunction_of_isFunc hseqFunc) ((dom_eq_of_isFunc hseqFunc).symm ▸ hαStar1)⟩
  let p₀ : ZFSet.{u} := {yStar}
  have hp₀M : p₀ ∈ M := TransitiveModel.singleton_mem (hTrans (ran_mem hseqM) hyStarY)
  have hp₀Q₀ : p₀ ∈ Q₀.P := by
    rw [hQ₀P]; refine ZFSet.mem_sep.mpr ⟨(mem_ocaFinSubsetsIn (ran_mem hseqM)).mpr ⟨hp₀M,
      fun _ hz => (ZFSet.mem_singleton.mp hz) ▸ hyStarY,
      by have : p₀ = insert yStar ∅ := by ext z; simp only [ZFSet.mem_singleton, insert_empty_eq,
          p₀]
         rw [this]; exact isFiniteIn_insert (hTrans (ran_mem hseqM) hyStarY)
           (TransitiveModel.empty_mem M) isFiniteIn_empty⟩,
      fun x hx y hy hxy =>
        (hxy ((ZFSet.mem_singleton.mp hx).trans (ZFSet.mem_singleton.mp hy).symm)).elim⟩
  let QP := ZFSet.sep (fun q => p₀ ⊆ q) Q₀.P
  have hQPM : QP ∈ M := TransitiveModel.sep_mem_of_definable
    (((PureDelta0.subset 1 0).toDefinable1 [p₀] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz; exact hz ▸ hp₀M)).of_iff
      fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero]) Q₀.P_mem
  let Qle := ZFSet.sep (fun pr => ∃ q₁ ∈ QP, ∃ q₂ ∈ QP, pr = ZFSet.pair q₁ q₂ ∧ q₂ ⊆ q₁)
    (ZFSet.prod QP QP)
  have hQleM : Qle ∈ M := by
    have hRawLe : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ q₁ ∈ ρ 1, ∃ q₂ ∈ ρ 1, ρ 0 = ZFSet.pair q₁ q₂ ∧ q₂ ⊆ q₁) :=
      PureDelta0.bex 1 (PureDelta0.bex 2 ((PureDelta0.isPair 1 0 2).and (PureDelta0.subset 0 1)))
    have hDL := hRawLe.toDefinable1 (M := M) [QP] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz; exact hz ▸ hQPM)
    exact TransitiveModel.sep_mem_of_definable (hDL.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero])
      (TransitiveModel.prod_mem hQPM hQPM)
  have hp₀QP : p₀ ∈ QP := ZFSet.mem_sep.mpr ⟨hp₀Q₀, fun _ h => h⟩
  have hRawQ : IsRawForcingPoset QP Qle p₀ :=
    ⟨hp₀QP, ZFSet.sep_subset,
     fun p hp => ZFSet.mem_sep.mpr
       ⟨ZFSet.pair_mem_prod.mpr ⟨hp, hp⟩, p, hp, p, hp, rfl, fun _ h => h⟩,
     fun p hp q _ r hr h1 h2 => by
       obtain ⟨_, _, _, _, _, hp1, hqp⟩ := ZFSet.mem_sep.mp h1
       obtain ⟨_, _, _, _, _, hp2, hrq⟩ := ZFSet.mem_sep.mp h2
       obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1
       obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2
       exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp, hr⟩, p, hp, r, hr, rfl,
         fun _ hz => hqp (hrq hz)⟩,
     fun p hp => ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp, hp₀QP⟩, p, hp, p₀, hp₀QP, rfl,
       (ZFSet.mem_sep.mp hp).2⟩⟩
  let Q := mkForcingPosetOfRaw hQPM hQleM hp₀M hRawQ
  have hQLeIff : ∀ q₁ ∈ QP, ∀ q₂ ∈ QP, Q.Le q₁ q₂ ↔ q₂ ⊆ q₁ := fun q₁ h1 q₂ h2 => by
    change ZFSet.pair q₁ q₂ ∈ Qle ↔ q₂ ⊆ q₁; rw [ZFSet.mem_sep]
    exact ⟨fun ⟨_, _, _, _, _, hp, hSub⟩ => let ⟨hA, hB⟩ := ZFSet.pair_inj.mp hp; hA ▸ hB ▸ hSub,
      fun hSub => ⟨ZFSet.pair_mem_prod.mpr ⟨h1, h2⟩, q₁, h1, q₂, h2, rfl, hSub⟩⟩
  have hQ₀LeIff : ∀ q₁ ∈ Q₀.P, ∀ q₂ ∈ Q₀.P, Q₀.Le q₁ q₂ ↔ q₂ ⊆ q₁ := fun q₁ h1 q₂ h2 => by
    change ZFSet.pair q₁ q₂ ∈ Q₀.le ↔ q₂ ⊆ q₁; rw [hQ₀le, ZFSet.mem_sep]
    exact ⟨fun ⟨_, _, _, _, _, hp, hSub⟩ => let ⟨hA, hB⟩ := ZFSet.pair_inj.mp hp; hA ▸ hB ▸ hSub,
      fun hSub => ⟨ZFSet.pair_mem_prod.mpr ⟨h1, h2⟩, q₁, h1, q₂, h2, rfl, hSub⟩⟩
  refine ⟨Q, fun K hK hMK h1K hcnt A hAM hASub hAAnti => ?_, fun q hq => ?_,
    fun q hq => ?_, hQLeIff, fun γ hγ p hp => ?_⟩
  · refine hQ₀Thin K hK hMK h1K hcnt A hAM (fun q hq => (ZFSet.mem_sep.mp (hASub hq)).1)
      fun q₁ h1 q₂ h2 hne ⟨w, hwQ₀, hw1, hw2⟩ => ?_
    have hq₁QP := hASub h1
    have hq₂QP := hASub h2
    have hwQP : w ∈ QP := ZFSet.mem_sep.mpr ⟨hwQ₀, fun z hz =>
      (hQ₀LeIff w hwQ₀ q₁ (ZFSet.mem_sep.mp hq₁QP).1).mp hw1 ((ZFSet.mem_sep.mp hq₁QP).2 hz)⟩
    exact hAAnti q₁ h1 q₂ h2 hne ⟨w, hwQP,
      (hQLeIff w hwQP q₁ hq₁QP).mpr ((hQ₀LeIff w hwQ₀ q₁ (ZFSet.mem_sep.mp hq₁QP).1).mp hw1),
      (hQLeIff w hwQP q₂ hq₂QP).mpr ((hQ₀LeIff w hwQ₀ q₂ (ZFSet.mem_sep.mp hq₂QP).1).mp hw2)⟩
  · have hqQ₀ : q ∈ Q₀.P := (ZFSet.mem_sep.mp hq).1
    rw [hQ₀P] at hqQ₀
    obtain ⟨hqM, hqSubY, hqFin⟩ :=
      (mem_ocaFinSubsetsIn (ran_mem hseqM)).mp (ZFSet.mem_sep.mp hqQ₀).1
    exact (mem_ocaFinSubsetsIn hXM).mpr ⟨hqM, fun _ hz => hYSubX (hqSubY hz), hqFin⟩
  · have hqQ₀ : q ∈ Q₀.P := (ZFSet.mem_sep.mp hq).1
    rw [hQ₀P] at hqQ₀; exact (ZFSet.mem_sep.mp hqQ₀).2
  · obtain ⟨hpQ₀, hp₀p⟩ := ZFSet.mem_sep.mp hp
    have hpNotBad : p ∉ Bad := by
      intro hpBad
      obtain ⟨b, hbAbad, w, hwQ₀, hwp, hwb⟩ := hAbadMax p hpBad
      obtain ⟨γb, hbγb, _⟩ := hGSetFunc.2 b hbAbad
      have hγbLt : γb ∈ αStar := hαStarGt γb (mem_ran.mpr ⟨b, hbγb⟩)
      obtain ⟨_, _, _, _, _, hpq, hWitb, _⟩ := ZFSet.mem_sep.mp hbγb
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq
      have hbw : b ⊆ w := (hQ₀LeIff w hwQ₀ b (ZFSet.mem_sep.mp (hAbadSub hbAbad)).1).mp hwb
      have hpw : p ⊆ w := (hQ₀LeIff w hwQ₀ p hpQ₀).mp hwp
      have hyStarW : yStar ∈ w := hpw (hp₀p (ZFSet.mem_singleton.mpr rfl))
      obtain ⟨β, hβγb, hyβ⟩ := hWitb w hwQ₀ hbw yStar hyStarW
      exact (hseqProps αStar hαStar1 β
        ((isOrdinal_aleph1In.mem hαStar1).isTransitive.mem_trans hβγb hγbLt)).2 hyβ
    have hEx : ∃ q ∈ Q₀.P, p ⊆ q ∧ ∃ x ∈ q, ∀ β ∈ γ, ZFSet.pair x β ∉ eX := by
      by_contra hNo; push Not at hNo
      exact hpNotBad (ZFSet.mem_sep.mpr ⟨hpQ₀, γ, hγ, hNo⟩)
    obtain ⟨q, hqQ₀, hpq, x, hxq, hxNo⟩ := hEx
    have hqQP : q ∈ QP := ZFSet.mem_sep.mpr ⟨hqQ₀, fun _ hz => hpq (hp₀p hz)⟩
    exact ⟨q, hqQP, (hQLeIff q hqQP p hp).mpr hpq, x, hxq, hxNo⟩

/-- **Pure-`CH` CCC Forcing Poset for `OCA(ℵ₁)`**: under `CH`, if `X ⊆ ω^ω` has size `≤ ℵ₁`
(via `eX : X ↪ ω₁`) and symmetric `B` is not `σ`-`K₁`-homogeneous on `X`, then there exists a ccc
forcing poset `Q` in `M` whose conditions are finite `K₀`-homogeneous subsets of `X` ordered by `⊇`,
in which `{ q ∈ Q.P | ∃ x ∈ q, ∀ β ∈ γ, (x, β) ∉ eX }` is dense for every `γ ∈ ω₁`. -/
theorem oca_exists_ccc_poset_of_ch {M : Set ZFSet.{u}} [TransitiveModel M]
    (hCH : CHIn M) {X eX B : ZFSet.{u}} (hXM : X ∈ M)
    (hXSub : X ⊆ TransitiveModel.funsIn M ZFSet.omega.{u} ZFSet.omega.{u})
    (heXM : eX ∈ M) (heXInj : IsInjection X (aleph1In M) eX)
    (hBM : B ∈ M) (hBSymm : OCABasisSymm B) (hNot : ¬ OCASigmaK1HomIn M X B) :
    ∃ Q : ForcingPoset M, HasCCC M Q ∧
      Q.P ⊆ ocaFinSubsetsIn M X ∧
      (∀ q ∈ Q.P, ∀ x ∈ q, ∀ y ∈ q, x ≠ y → OCAOpenPair B x y) ∧
      (∀ q₁ ∈ Q.P, ∀ q₂ ∈ Q.P, Q.Le q₁ q₂ ↔ q₂ ⊆ q₁) ∧
      ∀ γ ∈ aleph1In M, ∀ p ∈ Q.P, ∃ q ∈ Q.P, Q.Le q p ∧
        ∃ x ∈ q, ∀ β ∈ γ, ZFSet.pair x β ∉ eX :=
  let ⟨Q, hQ, h⟩ := exists_thinOver_poset_of_ch hCH hXM hXSub heXM heXInj hBM hBSymm hNot
  ⟨Q, hQ.hasCCC, h⟩

/-! ### Part 2D: Mixing Along an Antichain, `PFA → OCA(ℵ₁)`, and `PFA → ¬ ExistsNSVTowerIn` -/

/-- Mix a family `f : A → Name` of `P`-names along an antichain `A ⊆ P.P` into a single `P`-name
that evaluates to `val G (apply f a)` whenever `a ∈ A ∩ G`. -/
def mixOverAntichain {M : Set ZFSet.{u}} [TransitiveModel M]
    (poset : ForcingPoset M) (A f : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun pr => ∃ a ∈ A, ∃ τ ∈ ran f, ZFSet.pair a τ ∈ f ∧
      ∃ r ∈ poset.P, poset.Le r a ∧ ∃ σ ∈ dom (ZFSet.sUnion (ran f)), ∃ s ∈ poset.P,
        ZFSet.pair σ s ∈ τ ∧ poset.Le r s ∧ pr = ZFSet.pair σ r)
    (ZFSet.prod (dom (ZFSet.sUnion (ran f))) poset.P)

theorem mixOverAntichain_mem {M : Set ZFSet.{u}} [TransitiveModel M]
    (poset : ForcingPoset M) {A f : ZFSet.{u}} (hAM : A ∈ M) (hfM : f ∈ M) :
    mixOverAntichain poset A f ∈ M := by
  have hRanM : ran f ∈ M := ran_mem hfM
  have hDomUM : dom (ZFSet.sUnion (ran f)) ∈ M := dom_mem (TransitiveModel.sUnion_mem hRanM)
  have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ a ∈ ρ 1, ∃ τ ∈ ρ 2, ZFSet.pair a τ ∈ ρ 3 ∧
        ∃ r ∈ ρ 4, ZFSet.pair r a ∈ ρ 5 ∧ ∃ σ ∈ ρ 6, ∃ s ∈ ρ 4,
          ZFSet.pair σ s ∈ τ ∧ ZFSet.pair r s ∈ ρ 5 ∧ ρ 0 = ZFSet.pair σ r) :=
    PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.pair_mem 1 0 5).and
      (PureDelta0.bex 6 ((PureDelta0.pair_mem 0 2 8).and
        (PureDelta0.bex 9 (PureDelta0.bex 8 ((PureDelta0.pair_mem 1 0 3).and
          ((PureDelta0.pair_mem 2 0 10).and (PureDelta0.isPair 1 2 5)))))))))
  have hD := hRaw.toDefinable1 (M := M)
    [A, ran f, f, poset.P, poset.le, dom (ZFSet.sUnion (ran f))] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl | rfl
      · exact hAM
      · exact hRanM
      · exact hfM
      · exact poset.P_mem
      · exact poset.le_mem
      · exact hDomUM)
  exact TransitiveModel.sep_mem_of_definable (hD.of_iff fun _ _ => by
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ,
      ForcingPoset.Le]) (TransitiveModel.prod_mem hDomUM poset.P_mem)

theorem isName_mixOverAntichain {M : Set ZFSet.{u}} [TransitiveModel M]
    (poset : ForcingPoset M) {A f : ZFSet.{u}}
    (hNames : ∀ τ ∈ ran f, IsName poset.P τ) :
    IsName poset.P (mixOverAntichain poset A f) := by
  rw [isName_iff]
  intro pr hpr
  obtain ⟨_, _, _, τ, hτRan, _, r, hrP, _, σ, _, s, _, hσs, _, rfl⟩ := ZFSet.mem_sep.mp hpr
  have hσN : IsName poset.P σ := by
    obtain ⟨σ', s', hEq, _, hN⟩ := (isName_iff.mp (hNames τ hτRan)) _ hσs
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
    exact hN
  exact ⟨σ, r, rfl, hrP, hσN⟩

theorem val_mixOverAntichain {M : Set ZFSet.{u}} [TransitiveModel M]
    (poset : ForcingPoset M) {A f a : ZFSet.{u}} {G : Set ZFSet.{u}}
    (hG : IsGeneric poset G) (hAAnti : poset.IsAntichain A)
    (hFn : IsFunction f) (haA : a ∈ A) (haDom : a ∈ dom f) (haG : a ∈ G) :
    val G (mixOverAntichain poset A f) = val G (apply f a) := by
  have haApp : ZFSet.pair a (apply f a) ∈ f := pair_apply_mem hFn haDom
  have haRan : apply f a ∈ ran f := mem_ran.mpr ⟨a, haApp⟩
  ext x; rw [mem_val, mem_val]
  constructor
  · rintro ⟨σ, r, hσr, hrG, rfl⟩
    obtain ⟨_, a', ha'A, τ, _, ha'τ, _, _, hra', σ', _, s, hsP, hσ's, hrs, hEq⟩ :=
      ZFSet.mem_sep.mp hσr
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
    have ha'G : a' ∈ G := hG.upward hrG (hAAnti.1 ha'A) hra'
    have haEq : a' = a := by
      by_contra hne
      obtain ⟨w, hwG, hwa', hwa⟩ := hG.directed ha'G haG
      exact hAAnti.2 a' ha'A a haA hne ⟨w, hG.subset hwG, hwa', hwa⟩
    have hτEq : τ = apply f a := hFn.2 a τ (apply f a) (haEq ▸ ha'τ) haApp
    exact ⟨σ, s, hτEq ▸ hσ's, hG.upward hrG hsP hrs, rfl⟩
  · rintro ⟨σ, s, hσs, hsG, rfl⟩
    obtain ⟨r, hrG, hra, hrs⟩ := hG.directed haG hsG
    have hσDom : σ ∈ dom (ZFSet.sUnion (ran f)) :=
      mem_dom.mpr ⟨s, ZFSet.mem_sUnion.mpr ⟨apply f a, haRan, hσs⟩⟩
    exact ⟨σ, r, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hσDom, hG.subset hrG⟩,
      a, haA, apply f a, haRan, haApp, r, hG.subset hrG, hra, σ, hσDom, s, hG.subset hsG,
      hσs, hrs, rfl⟩, hrG, rfl⟩

/-- Finite subsets of a ground-model set `X` are absolute between `M` and `M[G]`. -/
theorem ocaFinSubsetsIn_eq_of_extension (M : CTM.{u}) (poset : ForcingPoset M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric poset G) {X : ZFSet.{u}} (hXM : X ∈ M.carrier) :
    ocaFinSubsetsIn (M.extend poset hG).carrier X = ocaFinSubsetsIn M.carrier X := by
  have : TransitiveModel M.carrier := M.model
  let MG := (M.extend poset hG).carrier
  have : TransitiveModel MG := (M.extend poset hG).model
  have hSub : M.carrier ⊆ MG := subset_genericExtension poset hG.one_mem
  have hXMG : X ∈ MG := hSub hXM
  have hTransM := TransitiveModel.trans (M := M.carrier)
  have hAux : ∀ n : ℕ, ∀ q ∈ MG, q ⊆ X → HasBijectionIn MG (zfNat.{u} n) q →
      q ∈ M.carrier ∧ IsFiniteIn M.carrier q := by
    intro n
    induction n with
    | zero =>
      intro q _ _ ⟨f, _, ⟨hfF, _⟩, _, hfSurj⟩
      have hq0 : q = ∅ := by
        ext z; simp only [ZFSet.notMem_empty, iff_false]
        intro hz; obtain ⟨k, hk, _⟩ := hfSurj z hz; exact ZFSet.notMem_empty k hk
      subst hq0; exact ⟨TransitiveModel.empty_mem M.carrier, isFiniteIn_empty⟩
    | succ n ih =>
      intro q hqMG hqX ⟨f, hfMG, hfInj, _, hfSurj⟩
      have hnMem : zfNat.{u} n ∈ zfNat.{u} (n + 1) := zfNat_mem_iff.mpr (Nat.lt_succ_self n)
      have hFn : IsFunction f := isFunction_of_isFunc hfInj.1
      have hDom : dom f = zfNat.{u} (n + 1) := dom_eq_of_isFunc hfInj.1
      let y := apply f (zfNat.{u} n)
      have hyq : y ∈ q := apply_mem_codomain hfInj.1 hnMem
      have hyM : y ∈ M.carrier := hTransM hXM (hqX hyq)
      let q' := q \ {y}
      have hq'MG : q' ∈ MG :=
        TransitiveModel.sdiff_mem hqMG (TransitiveModel.singleton_mem (hSub hyM))
      let f' := ZFSet.sep (fun pr => ∃ k ∈ zfNat.{u} n, ∃ z ∈ q', pr = ZFSet.pair k z) f
      have hf'MG : f' ∈ MG := by
        have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
            ∃ k ∈ ρ 1, ∃ z ∈ ρ 2, ρ 0 = ZFSet.pair k z) :=
          PureDelta0.bex 1 (PureDelta0.bex 3 (PureDelta0.isPair 1 0 2))
        have hD := hRaw.toDefinable1 (M := MG) [zfNat.{u} n, q'] (fun z hz => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl
          · exact TransitiveModel.trans (M := MG) TransitiveModel.omega_mem (zfNat_mem_omega n)
          · exact hq'MG)
        exact TransitiveModel.sep_mem_of_definable (hD.of_iff fun _ _ => by
          simp only [envCons_zero, envCons_succ, envOfList,
            List.getD_cons_zero, List.getD_cons_succ]) hfMG
      have hf'Bij : HasBijectionIn MG (zfNat.{u} n) q' := by
        refine ⟨f', hf'MG, ⟨⟨fun pr hpr => ?_, fun k hk => ?_⟩, ?_⟩, ?_⟩
        · obtain ⟨_, k, hk, z, hz, rfl⟩ := ZFSet.mem_sep.mp hpr
          exact ZFSet.pair_mem_prod.mpr ⟨hk, hz⟩
        · have hk1 : k ∈ zfNat.{u} (n + 1) := by
            obtain ⟨m, rfl⟩ := mem_omega_iff.mp
              (isOrdinal_omega.isTransitive.mem_trans hk (zfNat_mem_omega n))
            exact zfNat_mem_iff.mpr (Nat.lt_succ_of_lt (zfNat_mem_iff.mp hk))
          obtain ⟨z, hkz, hzUniq⟩ := hfInj.1.2 k hk1
          have hzq : z ∈ q := (ZFSet.pair_mem_prod.mp (hfInj.1.1 hkz)).2
          have hzy : z ≠ y := by
            intro hEq
            have hkEq := hfInj.2 k hk1 (zfNat n) hnMem y hyq (hEq ▸ hkz)
              (pair_apply_mem hFn (hDom.symm ▸ hnMem))
            rw [hkEq] at hk; exact Nat.lt_irrefl n (zfNat_mem_iff.mp hk)
          have hzq' : z ∈ q' := ZFSet.mem_sdiff.mpr ⟨hzq, fun h => hzy (ZFSet.mem_singleton.mp h)⟩
          exact ⟨z, ZFSet.mem_sep.mpr ⟨hkz, k, hk, z, hzq', rfl⟩,
            fun z' hz' => hzUniq z' (ZFSet.mem_sep.mp hz').1⟩
        · intro k₁ hk₁ k₂ hk₂ z hz h1 h2
          have hStep : ∀ k ∈ zfNat.{u} n, k ∈ zfNat.{u} (n + 1) := fun k hk => by
            obtain ⟨m, rfl⟩ := mem_omega_iff.mp
              (isOrdinal_omega.isTransitive.mem_trans hk (zfNat_mem_omega n))
            exact zfNat_mem_iff.mpr (Nat.lt_succ_of_lt (zfNat_mem_iff.mp hk))
          exact hfInj.2 k₁ (hStep k₁ hk₁) k₂ (hStep k₂ hk₂) z (ZFSet.mem_sdiff.mp hz).1
            (ZFSet.mem_sep.mp h1).1 (ZFSet.mem_sep.mp h2).1
        · refine ⟨⟨fun pr hpr => ?_, fun k hk => ?_⟩, fun z hz => ?_⟩
          · obtain ⟨_, k, hk, z, hz, rfl⟩ := ZFSet.mem_sep.mp hpr
            exact ZFSet.pair_mem_prod.mpr ⟨hk, hz⟩
          · have hk1 : k ∈ zfNat.{u} (n + 1) := by
              obtain ⟨m, rfl⟩ := mem_omega_iff.mp
                (isOrdinal_omega.isTransitive.mem_trans hk (zfNat_mem_omega n))
              exact zfNat_mem_iff.mpr (Nat.lt_succ_of_lt (zfNat_mem_iff.mp hk))
            obtain ⟨z, hkz, hzUniq⟩ := hfInj.1.2 k hk1
            have hzq : z ∈ q := (ZFSet.pair_mem_prod.mp (hfInj.1.1 hkz)).2
            have hzy : z ≠ y := by
              intro hEq
              have hkEq := hfInj.2 k hk1 (zfNat n) hnMem y hyq (hEq ▸ hkz)
                (pair_apply_mem hFn (hDom.symm ▸ hnMem))
              rw [hkEq] at hk; exact Nat.lt_irrefl n (zfNat_mem_iff.mp hk)
            have hzq' : z ∈ q' :=
              ZFSet.mem_sdiff.mpr ⟨hzq, fun h => hzy (ZFSet.mem_singleton.mp h)⟩
            exact ⟨z, ZFSet.mem_sep.mpr ⟨hkz, k, hk, z, hzq', rfl⟩,
              fun z' hz' => hzUniq z' (ZFSet.mem_sep.mp hz').1⟩
          · obtain ⟨hzq, hzy⟩ := ZFSet.mem_sdiff.mp hz
            obtain ⟨k, hk1, hkz⟩ := hfSurj z hzq
            obtain ⟨m, rfl⟩ := mem_omega_iff.mp
              (isOrdinal_omega.isTransitive.mem_trans hk1 (zfNat_mem_omega (n + 1)))
            have hmn : m < n := by
              have hle : m ≤ n := Nat.lt_succ_iff.mp (zfNat_mem_iff.mp hk1)
              rcases lt_or_eq_of_le hle with hlt | hEq
              · exact hlt
              · exfalso; apply hzy; rw [ZFSet.mem_singleton]
                exact hFn.2 (zfNat n) z y (hEq ▸ hkz) (pair_apply_mem hFn (hDom.symm ▸ hnMem))
            exact ⟨zfNat m, zfNat_mem_iff.mpr hmn,
              ZFSet.mem_sep.mpr ⟨hkz, zfNat m, zfNat_mem_iff.mpr hmn, z, hz, rfl⟩⟩
      obtain ⟨hq'M, hq'Fin⟩ := ih q' hq'MG (fun z hz => hqX (ZFSet.mem_sdiff.mp hz).1) hf'Bij
      have hqEq : q = insert y q' := by
        ext z; simp only [ZFSet.mem_insert_iff, q', ZFSet.mem_sdiff, ZFSet.mem_singleton]
        exact ⟨fun hz => by by_cases h : z = y <;> [exact Or.inl h; exact Or.inr ⟨hz, h⟩],
          fun h => h.elim (fun h => h ▸ hyq) And.left⟩
      rw [hqEq]
      exact ⟨TransitiveModel.insert_mem hyM hq'M, isFiniteIn_insert hyM hq'M hq'Fin⟩
  ext q; rw [mem_ocaFinSubsetsIn hXMG, mem_ocaFinSubsetsIn hXM]
  constructor
  · rintro ⟨hqMG, hqX, n, hBij⟩
    obtain ⟨hqM, hqFin⟩ := hAux n q hqMG hqX hBij
    exact ⟨hqM, hqX, hqFin⟩
  · rintro ⟨hqM, hqX, n, f, hfM, hfBij⟩
    exact ⟨hSub hqM, hqX, n, f, hSub hfM, hfBij⟩


/-- First-order formula expressing that `(ρ 0, ρ 1, ρ 2)` is a proper forcing poset of finite
`K₀`-homogeneous subsets of `X` (`⊆ ρ 3 = S`) ordered by `⊇`, with `K₀`-open basis `ρ 4 = B`,
injection `ρ 5 = eX`, `ρ 6 = ω₁`, `ρ 7 = finSeqs ω`, and dense sets avoiding initial segments of
`eX`. -/
def ZFFormula.ocaGoodPosetF : ZFFormula :=
  .and (isProperPosetF 0 1 2)
    (.and (ZFFormula.subset 0 3)
      (.and (ball 0 (ball 0 (ball 1 ((ZFFormula.not (.eq 1 0)).imp
          (bex 10 (bex 11 (.and (pairMemF 1 0 9) (.and (subset 1 3) (subset 0 2)))))))))
        (.and (ball 0 (ball 1 ((pairMemF 1 0 3).iff (subset 0 1))))
          (ball 6 (ball 1 (bex 2 (.and (pairMemF 0 1 4)
            (bex 0 (ball 3 (ZFFormula.not (pairMemF 1 0 10)))))))))))

theorem realize_ocaGoodPosetF {M : Set ZFSet.{u}} [TransitiveModel M]
    {Q_P Q_le Q_one S B eX w1 : ZFSet.{u}}
    (hQPM : Q_P ∈ M) (hQleM : Q_le ∈ M) (hQoneM : Q_one ∈ M)
    (hBM : B ∈ M) (heXM : eX ∈ M) (hw1M : w1 ∈ M) :
    Realize M ZFFormula.ocaGoodPosetF
        (envCons Q_P (envCons Q_le (envCons Q_one (envCons S (envCons B (envCons eX
          (envCons w1 (envCons (finSeqs ZFSet.omega.{u}) (fun _ => ∅))))))))) ↔
      (∃ hRaw : IsRawForcingPoset Q_P Q_le Q_one,
          IsProperIn M (mkForcingPosetOfRaw hQPM hQleM hQoneM hRaw)) ∧
        Q_P ⊆ S ∧
        (∀ q ∈ Q_P, ∀ x ∈ q, ∀ y ∈ q, x ≠ y → OCAOpenPair B x y) ∧
        (∀ q₁ ∈ Q_P, ∀ q₂ ∈ Q_P, ZFSet.pair q₁ q₂ ∈ Q_le ↔ q₂ ⊆ q₁) ∧
        (∀ γ ∈ w1, ∀ p ∈ Q_P, ∃ q ∈ Q_P, ZFSet.pair q p ∈ Q_le ∧
          ∃ x ∈ q, ∀ β ∈ γ, ZFSet.pair x β ∉ eX) := by
  have hT := TransitiveModel.trans (M := M)
  have hFM : finSeqs ZFSet.omega.{u} ∈ M := finSeqs_mem_of_mem TransitiveModel.omega_mem
  unfold ZFFormula.ocaGoodPosetF
  simp only [realize_and]
  refine and_congr (realize_isProperPosetF hQPM hQleM hQoneM)
    (and_congr (realize_subset hT hQPM)
      (and_congr ?_ (and_congr ?_ ?_)))
  · rw [realize_ball_of_transitive hT hQPM]
    refine forall_congr' fun q => imp_congr_right fun hq => ?_
    have hqM := hT hQPM hq
    rw [realize_ball_of_transitive hT hqM]
    refine forall_congr' fun x => imp_congr_right fun hx => ?_
    have hxM := hT hqM hx
    rw [realize_ball_of_transitive hT hqM]
    refine forall_congr' fun y => imp_congr_right fun hy => ?_
    have hyM := hT hqM hy
    rw [realize_imp, realize_not, realize_eq, realize_bex_of_transitive hT hFM]
    refine imp_congr_right fun _ => exists_congr fun s => and_congr_right fun hs => ?_
    have hsM := hT hFM hs
    rw [realize_bex_of_transitive hT hFM]
    refine exists_congr fun t => and_congr_right fun ht => ?_
    have htM := hT hFM ht
    rw [realize_and, realize_and, realize_pairMemF (by simpa using hBM),
      realize_subset hT hsM, realize_subset hT htM]
    rfl
  · rw [realize_ball_of_transitive hT hQPM]
    refine forall_congr' fun q₁ => imp_congr_right fun hq₁ => ?_
    rw [realize_ball_of_transitive hT hQPM]
    refine forall_congr' fun q₂ => imp_congr_right fun hq₂ => ?_
    rw [realize_iff, realize_pairMemF (by simpa only [envCons_succ, envCons_zero] using hQleM),
      realize_subset hT (hT hQPM hq₂)]
    rfl
  · rw [realize_ball_of_transitive hT hw1M]
    refine forall_congr' fun γ => imp_congr_right fun hγ => ?_
    have hγM := hT hw1M hγ
    rw [realize_ball_of_transitive hT hQPM]
    refine forall_congr' fun p => imp_congr_right fun _ => ?_
    rw [realize_bex_of_transitive hT hQPM]
    refine exists_congr fun q => and_congr_right fun hq => ?_
    have hqM := hT hQPM hq
    rw [realize_and, realize_pairMemF (by simpa using hQleM), realize_bex_of_transitive hT hqM]
    refine and_congr_right fun _ => exists_congr fun x => and_congr_right fun _ => ?_
    rw [realize_ball_of_transitive hT hγM]
    refine forall_congr' fun β => imp_congr_right fun _ => ?_
    rw [realize_not, realize_pairMemF (by simpa only [envCons_succ, envCons_zero] using heXM)]
    rfl

/-- Helper: for any `r ∈ collapsePoset M.carrier`, there is `r' ≤ r` and a triple of nice names
`(τP, τLe, τOne) ∈ Pool` forced by `r'` to satisfy `ocaGoodPosetF`. -/
private theorem collapsePoset_oca_good_dense (M : CTM.{u})
    {X eX B r : ZFSet.{u}} (hXM : X ∈ M.carrier)
    (hXSub : X ⊆ TransitiveModel.funsIn M.carrier ZFSet.omega.{u} ZFSet.omega.{u})
    (heXM : eX ∈ M.carrier) (heXInj : IsInjection X (aleph1In M.carrier) eX)
    (hBM : B ∈ M.carrier) (hBSymm : OCABasisSymm B)
    (hNot : ¬ OCASigmaK1HomIn M.carrier X B)
    (hrP : r ∈ (collapsePoset M.carrier).P) :
    let P := collapsePoset M.carrier
    let S := ocaFinSubsetsIn M.carrier X
    ∃ r' ∈ P.P, P.Le r' r ∧
      ∃ τP ∈ subCheckPool P S, ∃ τLe ∈ subCheckPool P (ZFSet.prod S S),
      ∃ τOne ∈ dom (check P.one S),
        Forces P ZFFormula.ocaGoodPosetF r'
          (envCons τP (envCons τLe (envCons τOne (envCons (check P.one S)
            (envCons (check P.one B) (envCons (check P.one eX)
              (envCons (check P.one (aleph1In M.carrier))
                (envCons (check P.one (finSeqs ZFSet.omega.{u})) (fun _ => ∅))))))))) := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  let P := collapsePoset M.carrier
  let S := ocaFinSubsetsIn M.carrier X
  have hSM : S ∈ M.carrier := ocaFinSubsetsIn_mem hXM
  have h1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hFM : finSeqs ZFSet.omega.{u} ∈ M.carrier := finSeqs_mem_of_mem TransitiveModel.omega_mem
  obtain ⟨G, hG, hrG⟩ := exists_generic M P hrP
  let MG := (M.extend P hG).carrier
  have : TransitiveModel MG := (M.extend P hG).model
  have hSubM : M.carrier ⊆ MG := subset_genericExtension P hG.one_mem
  have hCH : CHIn MG := collapsePoset_CH M hG
  have h1Eq : aleph1In MG = aleph1In M.carrier :=
    sigmaClosed_aleph1In_eq M P collapsePoset_isSigmaClosed hG
  have hNotMG : ¬ OCASigmaK1HomIn MG X B :=
    sigmaClosed_preserves_not_ocaSigmaK1HomIn M P collapsePoset_isSigmaClosed hG hXM hXSub hNot
  have hSEq : ocaFinSubsetsIn MG X = S := ocaFinSubsetsIn_eq_of_extension M P hG hXM
  have hXSubMG : X ⊆ TransitiveModel.funsIn MG ZFSet.omega.{u} ZFSet.omega.{u} := fun x hx =>
    (TransitiveModel.mem_funsIn TransitiveModel.omega_mem TransitiveModel.omega_mem).mpr
      ⟨hSubM (hTrans hXM hx),
       ((TransitiveModel.mem_funsIn TransitiveModel.omega_mem TransitiveModel.omega_mem).mp
         (hXSub hx)).2⟩
  obtain ⟨Q, hQCCC, hQPSubS, hQOpen, hQLe, hQDense⟩ :=
    oca_exists_ccc_poset_of_ch hCH (hSubM hXM) hXSubMG (hSubM heXM) (h1Eq.symm ▸ heXInj)
      (hSubM hBM) hBSymm hNotMG
  have hQProp : IsProperIn MG Q := isProperIn_of_hasCCC Q hQCCC
  have hQRaw : IsRawForcingPoset Q.P Q.le Q.one :=
    ⟨Q.one_mem_P, Q.le_subset, Q.le_refl, fun _ _ _ _ _ _ h1 h2 => Q.le_trans h1 h2,
      Q.le_one⟩
  have hQPSub : Q.P ⊆ S := hSEq ▸ hQPSubS
  have hQLeSub : Q.le ⊆ ZFSet.prod S S := fun pr hpr => by
    obtain ⟨q₁, hq₁, q₂, hq₂, rfl⟩ := ZFSet.mem_prod.mp (Q.le_subset hpr)
    exact ZFSet.pair_mem_prod.mpr ⟨hQPSub hq₁, hQPSub hq₂⟩
  have hQOneS : Q.one ∈ S := hQPSub Q.one_mem_P
  obtain ⟨σP, hσPM, hσPN, hσPV⟩ := Q.P_mem
  obtain ⟨σLe, hσLeM, hσLeN, hσLeV⟩ := Q.le_mem
  let τOne := check P.one Q.one
  have hτOneM : τOne ∈ M.carrier := check_mem P.one_mem (hTrans hSM hQOneS)
  have hτOneN : IsName P.P τOne := isName_check P.one_mem_P Q.one
  have hτOneDom : τOne ∈ dom (check P.one S) := mem_dom_check_iff.mpr ⟨Q.one, hQOneS, rfl⟩
  -- Pick `r₁ ∈ G` forcing `σP ⊆ Š`, `r₂ ∈ G` forcing `σLe ⊆ (S×S)̌`, `r₃ ∈ G` forcing good poset.
  let ρSubP := envCons σP (envCons (check P.one S) (fun _ => ∅))
  have hρSubPM : ∀ i, ρSubP i ∈ M.carrier := fun
    | 0 => hσPM | 1 => check_mem P.one_mem hSM | _ + 2 => TransitiveModel.empty_mem M.carrier
  have hρSubPN : ∀ i, IsName P.P (ρSubP i) := fun
    | 0 => hσPN | 1 => isName_check P.one_mem_P S | _ + 2 => isName_empty P.P
  have hRealSubP : Realize MG (ZFFormula.subset 0 1) (val G ∘ ρSubP) := by
    rw [realize_subset (TransitiveModel.trans (M := MG))
      (by simpa only [Function.comp_apply, envCons_zero, hσPV, ρSubP] using Q.P_mem)]
    simpa [ρSubP, hσPV, val_check hG.one_mem] using hQPSub
  obtain ⟨r₁, hr₁G, hr₁F⟩ := (truth_lemma hG (ZFFormula.subset 0 1) hρSubPM hρSubPN).mp hRealSubP
  let ρSubLe := envCons σLe (envCons (check P.one (ZFSet.prod S S)) (fun _ => ∅))
  have hρSubLeM : ∀ i, ρSubLe i ∈ M.carrier := fun
    | 0 => hσLeM | 1 => check_mem P.one_mem (TransitiveModel.prod_mem hSM hSM)
    | _ + 2 => TransitiveModel.empty_mem M.carrier
  have hρSubLeN : ∀ i, IsName P.P (ρSubLe i) := fun
    | 0 => hσLeN | 1 => isName_check P.one_mem_P (ZFSet.prod S S) | _ + 2 => isName_empty P.P
  have hRealSubLe : Realize MG (ZFFormula.subset 0 1) (val G ∘ ρSubLe) := by
    rw [realize_subset (TransitiveModel.trans (M := MG))
      (by simpa only [Function.comp_apply, envCons_zero, hσLeV, ρSubLe] using Q.le_mem)]
    simpa [ρSubLe, hσLeV, val_check hG.one_mem] using hQLeSub
  obtain ⟨r₂, hr₂G, hr₂F⟩ :=
    (truth_lemma hG (ZFFormula.subset 0 1) hρSubLeM hρSubLeN).mp hRealSubLe
  let ρGood := envCons σP (envCons σLe (envCons τOne (envCons (check P.one S)
    (envCons (check P.one B) (envCons (check P.one eX)
      (envCons (check P.one (aleph1In M.carrier))
        (envCons (check P.one (finSeqs ZFSet.omega.{u})) (fun _ => ∅))))))))
  have hρGoodM : ∀ i, ρGood i ∈ M.carrier := fun
    | 0 => hσPM | 1 => hσLeM | 2 => hτOneM | 3 => check_mem P.one_mem hSM
    | 4 => check_mem P.one_mem hBM | 5 => check_mem P.one_mem heXM
    | 6 => check_mem P.one_mem h1M | 7 => check_mem P.one_mem hFM
    | _ + 8 => TransitiveModel.empty_mem M.carrier
  have hρGoodN : ∀ i, IsName P.P (ρGood i) := fun
    | 0 => hσPN | 1 => hσLeN | 2 => hτOneN | 3 => isName_check P.one_mem_P S
    | 4 => isName_check P.one_mem_P B | 5 => isName_check P.one_mem_P eX
    | 6 => isName_check P.one_mem_P (aleph1In M.carrier)
    | 7 => isName_check P.one_mem_P (finSeqs ZFSet.omega.{u}) | _ + 8 => isName_empty P.P
  have hRealGood : Realize MG ZFFormula.ocaGoodPosetF (fun i => val G (ρGood i)) := by
    have hEnvEq : (fun i => val G (ρGood i)) =
        envCons Q.P (envCons Q.le (envCons Q.one (envCons S (envCons B (envCons eX
          (envCons (aleph1In M.carrier) (envCons (finSeqs ZFSet.omega.{u}) (fun _ => ∅)))))))) := by
      funext i; rcases i with _ | _ | _ | _ | _ | _ | _ | _ | i
      · exact hσPV
      · exact hσLeV
      · exact val_check hG.one_mem _
      · exact val_check hG.one_mem _
      · exact val_check hG.one_mem _
      · exact val_check hG.one_mem _
      · exact val_check hG.one_mem _
      · exact val_check hG.one_mem _
      · exact val_empty G
    rw [hEnvEq, realize_ocaGoodPosetF Q.P_mem Q.le_mem Q.one_mem (hSubM hBM)
      (hSubM heXM) (hSubM h1M)]
    refine ⟨⟨hQRaw, ?_⟩, hQPSub, hQOpen, hQLe, fun γ hγ => hQDense γ (h1Eq.symm ▸ hγ)⟩
    have hQEq : mkForcingPosetOfRaw Q.P_mem Q.le_mem Q.one_mem hQRaw = Q := by
      cases Q; rfl
    rwa [hQEq]
  obtain ⟨r₃, hr₃G, hr₃F⟩ :=
    (truth_lemma hG ZFFormula.ocaGoodPosetF hρGoodM hρGoodN).mp hRealGood
  -- Combine `r, r₁, r₂, r₃ ∈ G` into a single `r' ∈ G`.
  obtain ⟨r12, hr12G, hr12_1, hr12_2⟩ := hG.directed hr₁G hr₂G
  obtain ⟨r3r, hr3rG, hr3r_3, hr3r_r⟩ := hG.directed hr₃G hrG
  obtain ⟨r', hr'G, hr'12, hr'3r⟩ := hG.directed hr12G hr3rG
  have hr'P : r' ∈ P.P := hG.subset hr'G
  have hr'r : P.Le r' r := hr'3r.trans hr3r_r
  have hr'1 : P.Le r' r₁ := hr'12.trans hr12_1
  have hr'2 : P.Le r' r₂ := hr'12.trans hr12_2
  have hr'3 : P.Le r' r₃ := hr'3r.trans hr3r_3
  obtain ⟨τP, hτPPool, hτPEq⟩ :=
      exists_subCheckPool_eq M P hSM hr'P hσPM hσPN fun G' hG' hr'G' => by
    have hR : Realize (M.extend P hG').carrier (ZFFormula.subset 0 1) (val G' ∘ ρSubP) :=
      (truth_lemma hG' (ZFFormula.subset 0 1) hρSubPM hρSubPN).mpr ⟨r', hr'G', hr₁F.mono hr'1⟩
    have : TransitiveModel (M.extend P hG').carrier := (M.extend P hG').model
    rw [realize_subset (TransitiveModel.trans (M := (M.extend P hG').carrier))
      (show (val G' ∘ ρSubP) 0 ∈ (M.extend P hG').carrier from ⟨σP, hσPM, hσPN, rfl⟩)] at hR
    simpa only [ge_iff_le, Function.comp_apply, envCons_zero, envCons_succ, val_check hG'.one_mem,
        ρSubP] using hR
  obtain ⟨τLe, hτLePool, hτLeEq⟩ := exists_subCheckPool_eq M P (TransitiveModel.prod_mem hSM hSM)
      hr'P hσLeM hσLeN fun G' hG' hr'G' => by
    have hR : Realize (M.extend P hG').carrier (ZFFormula.subset 0 1) (val G' ∘ ρSubLe) :=
      (truth_lemma hG' (ZFFormula.subset 0 1) hρSubLeM hρSubLeN).mpr ⟨r', hr'G', hr₂F.mono hr'2⟩
    have : TransitiveModel (M.extend P hG').carrier := (M.extend P hG').model
    rw [realize_subset (TransitiveModel.trans (M := (M.extend P hG').carrier))
      (show (val G' ∘ ρSubLe) 0 ∈ (M.extend P hG').carrier from ⟨σLe, hσLeM, hσLeN, rfl⟩)] at hR
    simpa only [ge_iff_le, Function.comp_apply, envCons_zero, envCons_succ, val_check hG'.one_mem,
        ρSubLe] using hR
  have hτPM : τP ∈ M.carrier := hTrans (subCheckPool_mem P hSM) hτPPool
  have hτPN : IsName P.P τP := isName_of_mem_subCheckPool P hSM hτPPool
  have hτLeM : τLe ∈ M.carrier :=
    hTrans (subCheckPool_mem P (TransitiveModel.prod_mem hSM hSM)) hτLePool
  have hτLeN : IsName P.P τLe :=
    isName_of_mem_subCheckPool P (TransitiveModel.prod_mem hSM hSM) hτLePool
  let ρNice := envCons τP (envCons τLe (envCons τOne (envCons (check P.one S)
    (envCons (check P.one B) (envCons (check P.one eX)
      (envCons (check P.one (aleph1In M.carrier))
        (envCons (check P.one (finSeqs ZFSet.omega.{u})) (fun _ => ∅))))))))
  have hρNiceM : ∀ i, ρNice i ∈ M.carrier := fun
    | 0 => hτPM | 1 => hτLeM | 2 => hτOneM | 3 => check_mem P.one_mem hSM
    | 4 => check_mem P.one_mem hBM | 5 => check_mem P.one_mem heXM
    | 6 => check_mem P.one_mem h1M | 7 => check_mem P.one_mem hFM
    | _ + 8 => TransitiveModel.empty_mem M.carrier
  have hρNiceN : ∀ i, IsName P.P (ρNice i) := fun
    | 0 => hτPN | 1 => hτLeN | 2 => hτOneN | 3 => isName_check P.one_mem_P S
    | 4 => isName_check P.one_mem_P B | 5 => isName_check P.one_mem_P eX
    | 6 => isName_check P.one_mem_P (aleph1In M.carrier)
    | 7 => isName_check P.one_mem_P (finSeqs ZFSet.omega.{u}) | _ + 8 => isName_empty P.P
  refine ⟨r', hr'P, hr'r, τP, hτPPool, τLe, hτLePool, τOne, hτOneDom, ?_⟩
  rw [forces_iff_forall_generic M P ZFFormula.ocaGoodPosetF hr'P hρNiceM hρNiceN]
  intro G' hG' hr'G'
  have hEqP : val G' τP = val G' σP :=
    (truth_eq hG' hτPM hσPM hτPN hσPN).mpr ⟨r', hr'G', hτPEq⟩
  have hEqLe : val G' τLe = val G' σLe :=
    (truth_eq hG' hτLeM hσLeM hτLeN hσLeN).mpr ⟨r', hr'G', hτLeEq⟩
  have hEnv' : (val G' ∘ ρNice) = (val G' ∘ ρGood) := by
    funext i; rcases i with _ | _ | i <;> [exact hEqP; exact hEqLe; rfl]
  rw [hEnv']
  exact (truth_lemma hG' ZFFormula.ocaGoodPosetF hρGoodM hρGoodN).mpr
    ⟨r', hr'G', hr₃F.mono hr'3⟩

/-- Helper 1: find a maximal antichain `A` in `collapsePoset M.carrier` and a choice map
`fT : A → Pool` assigning to each `a ∈ A` a triple `((τP, τLe), τOne)` forced by `a` to satisfy
`ocaGoodPosetF`. -/
private theorem collapsePoset_oca_antichain_choice (M : CTM.{u})
    {X eX B : ZFSet.{u}} (hXM : X ∈ M.carrier)
    (hXSub : X ⊆ TransitiveModel.funsIn M.carrier ZFSet.omega.{u} ZFSet.omega.{u})
    (heXM : eX ∈ M.carrier) (heXInj : IsInjection X (aleph1In M.carrier) eX)
    (hBM : B ∈ M.carrier) (hBSymm : OCABasisSymm B)
    (hNot : ¬ OCASigmaK1HomIn M.carrier X B) :
    ∃ A fT : ZFSet.{u},
      A ∈ M.carrier ∧ (collapsePoset M.carrier).IsAntichain A ∧
      (∀ r ∈ (collapsePoset M.carrier).P, ∃ a ∈ A, ∃ w ∈ (collapsePoset M.carrier).P,
        (collapsePoset M.carrier).Le w r ∧ (collapsePoset M.carrier).Le w a) ∧
      fT ∈ M.carrier ∧
      ZFSet.IsFunc A
        (ZFSet.prod (ZFSet.prod
          (subCheckPool (collapsePoset M.carrier) (ocaFinSubsetsIn M.carrier X))
          (subCheckPool (collapsePoset M.carrier)
            (ZFSet.prod (ocaFinSubsetsIn M.carrier X) (ocaFinSubsetsIn M.carrier X))))
          (dom (check (collapsePoset M.carrier).one (ocaFinSubsetsIn M.carrier X)))) fT ∧
      ∀ a ∈ A, ∃ τP ∈ subCheckPool (collapsePoset M.carrier) (ocaFinSubsetsIn M.carrier X),
        ∃ τLe ∈ subCheckPool (collapsePoset M.carrier)
          (ZFSet.prod (ocaFinSubsetsIn M.carrier X) (ocaFinSubsetsIn M.carrier X)),
        ∃ τOne ∈ dom (check (collapsePoset M.carrier).one (ocaFinSubsetsIn M.carrier X)),
          ZFSet.pair a (ZFSet.pair (ZFSet.pair τP τLe) τOne) ∈ fT ∧
          Forces (collapsePoset M.carrier) ZFFormula.ocaGoodPosetF a
            (envCons τP (envCons τLe (envCons τOne
              (envCons (check (collapsePoset M.carrier).one (ocaFinSubsetsIn M.carrier X))
                (envCons (check (collapsePoset M.carrier).one B)
                  (envCons (check (collapsePoset M.carrier).one eX)
                    (envCons (check (collapsePoset M.carrier).one (aleph1In M.carrier))
                      (envCons (check (collapsePoset M.carrier).one (finSeqs ZFSet.omega.{u}))
                        (fun _ => ∅))))))))) := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have hNe := TransitiveModel.nonempty (M := M.carrier)
  let P := collapsePoset M.carrier
  let S := ocaFinSubsetsIn M.carrier X
  have hSM : S ∈ M.carrier := ocaFinSubsetsIn_mem hXM
  have h1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hFM : finSeqs ZFSet.omega.{u} ∈ M.carrier := finSeqs_mem_of_mem TransitiveModel.omega_mem
  let PoolP := subCheckPool P S
  let PoolLe := subCheckPool P (ZFSet.prod S S)
  let PoolOne := dom (check P.one S)
  have hPoolPM : PoolP ∈ M.carrier := subCheckPool_mem P hSM
  have hPoolLeM : PoolLe ∈ M.carrier := subCheckPool_mem P (TransitiveModel.prod_mem hSM hSM)
  have hPoolOneM : PoolOne ∈ M.carrier := dom_mem (check_mem P.one_mem hSM)
  let Pool := ZFSet.prod (ZFSet.prod PoolP PoolLe) PoolOne
  have hPoolM : Pool ∈ M.carrier :=
    TransitiveModel.prod_mem (TransitiveModel.prod_mem hPoolPM hPoolLeM) hPoolOneM
  let cS := check P.one S
  let cB := check P.one B
  let ceX := check P.one eX
  let c1 := check P.one (aleph1In M.carrier)
  let cF := check P.one (finSeqs ZFSet.omega.{u})
  have hcSM : cS ∈ M.carrier := check_mem P.one_mem hSM
  have hcBM : cB ∈ M.carrier := check_mem P.one_mem hBM
  have hceXM : ceX ∈ M.carrier := check_mem P.one_mem heXM
  have hc1M : c1 ∈ M.carrier := check_mem P.one_mem h1M
  have hcFM : cF ∈ M.carrier := check_mem P.one_mem hFM
  let Good (p t : ZFSet.{u}) : Prop :=
    ∃ τP ∈ PoolP, ∃ τLe ∈ PoolLe, ∃ τOne ∈ PoolOne,
      t = ZFSet.pair (ZFSet.pair τP τLe) τOne ∧
      Forces P ZFFormula.ocaGoodPosetF p
        (envCons τP (envCons τLe (envCons τOne (envCons cS (envCons cB (envCons ceX
          (envCons c1 (envCons cF (fun _ => ∅)))))))))
  have hGoodDef : Definable2 M.carrier Good := by
    let params : ℕ → ZFSet.{u} := fun
      | 0 => P.P | 1 => P.le | 2 => cS | 3 => cB | 4 => ceX | 5 => c1 | 6 => cF | _ => ∅
    have hFDef : DefinablePred M.carrier (fun ρ =>
        Forces P ZFFormula.ocaGoodPosetF (ρ 0)
          (envCons (ρ 1) (envCons (ρ 2) (envCons (ρ 3) (envCons cS (envCons cB (envCons ceX
            (envCons c1 (envCons cF (fun _ => ∅)))))))))) := by
      refine ⟨(ZFFormula.forcesF ZFFormula.ocaGoodPosetF).reindex
          (fun | 0 => 1 | 1 => 3 | 2 => 0 | 3 => 2 | 4 => 4 | 5 => 6
               | 6 => 5 | 7 => 7 | 8 => 9 | 9 => 11 | 10 => 13 | _ => 15),
        params, fun i => by
          rcases i with _ | _ | _ | _ | _ | _ | _ | i
          · exact P.P_mem
          · exact P.le_mem
          · exact hcSM
          · exact hcBM
          · exact hceXM
          · exact hc1M
          · exact hcFM
          · exact TransitiveModel.empty_mem M.carrier,
        fun ρ hρ => ?_⟩
      rw [realize_reindex]
      have hEnv : (interleave ρ params ∘
          fun | 0 => 1 | 1 => 3 | 2 => 0 | 3 => 2 | 4 => 4 | 5 => 6
              | 6 => 5 | 7 => 7 | 8 => 9 | 9 => 11 | 10 => 13 | _ => 15) =
          envCons P.P (envCons P.le (envCons (ρ 0)
            (envCons (ρ 1) (envCons (ρ 2) (envCons (ρ 3) (envCons cS (envCons cB
              (envCons ceX (envCons c1 (envCons cF (fun _ => ∅))))))))))) := by
        funext n; rcases n with _ | _ | _ | _ | _ | _ | _ | _ | _ | _ | _ | n <;>
          simp [interleave, params, envCons]
      rw [hEnv]
      exact (realize_forcesF P ZFFormula.ocaGoodPosetF (fun i => by
        rcases i with _ | _ | _ | _ | _ | _ | _ | _ | i
        · exact hρ 1
        · exact hρ 2
        · exact hρ 3
        · exact hcSM
        · exact hcBM
        · exact hceXM
        · exact hc1M
        · exact hcFM
        · exact TransitiveModel.empty_mem M.carrier)).symm
    have hGood' : Definable2 M.carrier (fun p t =>
        ∃ τP ∈ PoolP, ∃ τLe ∈ PoolLe, ∃ τOne ∈ PoolOne,
          (∃ w ∈ ZFSet.prod PoolP PoolLe, w = ZFSet.pair τP τLe ∧ t = ZFSet.pair w τOne) ∧
          Forces P ZFFormula.ocaGoodPosetF p
            (envCons τP (envCons τLe (envCons τOne (envCons cS (envCons cB (envCons ceX
              (envCons c1 (envCons cF (fun _ => ∅)))))))))) :=
      (DefinablePred.bex_const hTrans hPoolPM
        (DefinablePred.bex_const hTrans hPoolLeM
          (DefinablePred.bex_const hTrans hPoolOneM
            ((Delta0Pred.bex_const hTrans (TransitiveModel.prod_mem hPoolPM hPoolLeM)
                ((Delta0Pred.isPair hTrans hNe 3 2 0).and
                  (Delta0Pred.isPair hTrans hNe 0 1 5))).toDefinable.and
              (hFDef.reindex (fun | 0 => 3 | 1 => 2 | 2 => 1 | 3 => 0 | n => n)))))).of_iff
        fun _ _ => by simp only [Function.comp_apply, envCons_zero, envCons_succ]
    refine hGood'.of_iff fun ρ _ => ?_
    refine exists_congr fun τP => and_congr_right fun h1 =>
      exists_congr fun τLe => and_congr_right fun h2 =>
      exists_congr fun τOne => and_congr_right fun _ => and_congr_left fun _ => ?_
    exact ⟨fun ⟨_, _, hW, hT⟩ => hW ▸ hT,
      fun hT => ⟨ZFSet.pair τP τLe, ZFSet.pair_mem_prod.mpr ⟨h1, h2⟩, rfl, hT⟩⟩
  -- Pick a maximal antichain `A` of conditions `p ∈ P.P` admitting `t ∈ Pool` with `Good p t`.
  let W := ZFSet.sep (fun p => ∃ t ∈ Pool, Good p t) P.P
  have hWM : W ∈ M.carrier := TransitiveModel.sep_mem_of_definable
    ((DefinablePred.bex_const hTrans hPoolM
      (hGoodDef.reindex (fun | 0 => 1 | _ => 0))).of_iff fun _ _ => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ]) P.P_mem
  obtain ⟨A, hAIn, hASubW, hAMaxW⟩ := exists_max_antichain_in_subset P hWM ZFSet.sep_subset
  obtain ⟨hAM, hAAnti⟩ := (mem_antichainsIn P).mp hAIn
  have hADense : ∀ r ∈ P.P, ∃ a ∈ A, ∃ w ∈ P.P, P.Le w r ∧ P.Le w a := fun r hrP => by
    obtain ⟨r', hr'P, hr'r, τP, h1, τLe, h2, τOne, h3, hr'F⟩ :=
      collapsePoset_oca_good_dense M hXM hXSub heXM heXInj hBM hBSymm hNot hrP
    have hr'W : r' ∈ W := ZFSet.mem_sep.mpr ⟨hr'P, ZFSet.pair (ZFSet.pair τP τLe) τOne,
      ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨h1, h2⟩, h3⟩,
      τP, h1, τLe, h2, τOne, h3, rfl, hr'F⟩
    obtain ⟨a, haA, w, hwP, hwr', hwa⟩ := hAMaxW r' hr'W
    exact ⟨a, haA, w, hwP, hwr'.trans hr'r, hwa⟩
  -- Well-order `Pool` to pick a canonical `(τP, τLe, τOne)` for each `a ∈ A`.
  obtain ⟨γ, hγM, hγOrd, e, heM, heFunc, heSurj⟩ := TransitiveModel.choice hPoolM
  let Pick (a t : ZFSet.{u}) : Prop :=
    ∃ ξ ∈ γ, ZFSet.pair ξ t ∈ e ∧ Good a t ∧
      ∀ η ∈ ξ, ∀ t' ∈ Pool, ZFSet.pair η t' ∈ e → ¬ Good a t'
  have hPickDef : Definable2 M.carrier Pick :=
    (DefinablePred.bex_const hTrans hγM
      ((Delta0Pred.pair_mem_const hTrans hNe heM 0 2).toDefinable.and
        ((hGoodDef.reindex (fun | 0 => 1 | 1 => 2 | n => n)).and
          (DefinablePred.ball hTrans 0 (DefinablePred.ball_const hTrans hPoolM
            ((Delta0Pred.pair_mem_const hTrans hNe heM 1 0).toDefinable.imp
              (hGoodDef.reindex (fun | 0 => 3 | 1 => 0 | n => n)).not)))))).of_iff fun _ _ => by
      simp only [Pick, Function.comp_apply, envCons_zero, envCons_succ]
  -- Form `fT : A → Pool` picking the canonical triple for each `a ∈ A`, then project to 3 maps!
  let fT := ZFSet.sep (fun pr => ∃ a ∈ A, ∃ t ∈ Pool, pr = ZFSet.pair a t ∧ Pick a t)
    (ZFSet.prod A Pool)
  have hfTM : fT ∈ M.carrier := TransitiveModel.sep_mem_of_definable
    ((DefinablePred.bex_const hTrans hAM (DefinablePred.bex_const hTrans hPoolM
      ((Delta0Pred.isPair hTrans hNe 1 0 2).toDefinable.and
        (hPickDef.reindex (fun | 0 => 1 | 1 => 0 | n => n))))).of_iff fun _ _ => by
      simp only [Function.comp_apply, envCons_zero, envCons_succ])
    (TransitiveModel.prod_mem hAM hPoolM)
  have hPickTriple : ∀ a ∈ A, ∃! t, t ∈ Pool ∧ Pick a t := fun a haA => by
    obtain ⟨_, t₁, ht₁P, hG₁⟩ := ZFSet.mem_sep.mp (hASubW haA)
    obtain ⟨ξ₁, hξ₁γ, hξ₁t₁⟩ := heSurj t₁ ht₁P
    let T : Set Ordinal.{u} :=
      { rk | ∃ ξ ∈ γ, rk = ξ.rank ∧ ∃ t ∈ Pool, ZFSet.pair ξ t ∈ e ∧ Good a t }
    obtain ⟨ξ₀, hξ₀γ, hξ₀rk, t₀, ht₀P, hξ₀t₀, hG₀⟩ :=
      WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) T
        ⟨ξ₁.rank, ξ₁, hξ₁γ, rfl, t₁, ht₁P, hξ₁t₁, hG₁⟩
    have hMin₀ : ∀ η ∈ ξ₀, ∀ t' ∈ Pool, ZFSet.pair η t' ∈ e → ¬ Good a t' :=
      fun η hη t' ht' hηt' hGt' =>
        WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) T
          ⟨η, hγOrd.isTransitive _ hξ₀γ hη, rfl, t', ht', hηt', hGt'⟩
          (hξ₀rk ▸ ZFSet.rank_lt_of_mem hη)
    refine ⟨t₀, ⟨ht₀P, ξ₀, hξ₀γ, hξ₀t₀, hG₀, hMin₀⟩,
      fun t' ⟨ht'P, ξ', hξ'γ, hξ't', hGt', hMin'⟩ => ?_⟩
    have hξEq : ξ' = ξ₀ := by
      rcases ZFSet.IsOrdinal.mem_trichotomous (hγOrd.mem hξ'γ) (hγOrd.mem hξ₀γ) with
        hlt | heq | hgt
      · exact (hMin₀ ξ' hlt t' ht'P hξ't' hGt').elim
      · exact heq
      · exact (hMin' ξ₀ hgt t₀ ht₀P hξ₀t₀ hG₀).elim
    exact (isFunction_of_isFunc heFunc).2 ξ₀ t' t₀ (hξEq ▸ hξ't') hξ₀t₀
  have hfTFunc : ZFSet.IsFunc A Pool fT := by
    refine ⟨ZFSet.sep_subset, fun a haA => ?_⟩
    obtain ⟨t₀, ⟨ht₀P, hP₀⟩, hUniq⟩ := hPickTriple a haA
    refine ⟨t₀, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨haA, ht₀P⟩, a, haA, t₀, ht₀P, rfl,
      hP₀⟩, fun t' ht' => ?_⟩
    obtain ⟨_, _, _, _, ht'P, hEq, hP'⟩ := ZFSet.mem_sep.mp ht'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
    exact hUniq t' ⟨ht'P, hP'⟩
  refine ⟨A, fT, hAM, hAAnti, hADense, hfTM, hfTFunc, fun a haA => ?_⟩
  obtain ⟨t, hat, _⟩ := hfTFunc.2 a haA
  obtain ⟨_, _, _, _, _, hEq, _, _, _, ⟨τP, h1, τLe, h2, τOne, h3, rfl, hF⟩, _⟩ :=
    ZFSet.mem_sep.mp hat
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
  exact ⟨τP, h1, τLe, h2, τOne, h3, hat, hF⟩

/-- Helper 2: project a function `fT : A → (D₁ × D₂) × D₃` into its 3 coordinate maps in `M`. -/
private theorem project_triple_func {M : Set ZFSet.{u}} [TransitiveModel M]
    {A D₁ D₂ D₃ fT : ZFSet.{u}} (hAM : A ∈ M) (h1M : D₁ ∈ M) (h2M : D₂ ∈ M) (h3M : D₃ ∈ M)
    (hfTM : fT ∈ M) (hfTFunc : ZFSet.IsFunc A (ZFSet.prod (ZFSet.prod D₁ D₂) D₃) fT) :
    ∃ f₁ f₂ f₃ : ZFSet.{u}, f₁ ∈ M ∧ f₂ ∈ M ∧ f₃ ∈ M ∧
      ZFSet.IsFunc A D₁ f₁ ∧ ZFSet.IsFunc A D₂ f₂ ∧ ZFSet.IsFunc A D₃ f₃ ∧
      ∀ a ∈ A, ZFSet.pair a
        (ZFSet.pair (ZFSet.pair (apply f₁ a) (apply f₂ a)) (apply f₃ a)) ∈ fT := by
  let Pool := ZFSet.prod (ZFSet.prod D₁ D₂) D₃
  have hPoolM : Pool ∈ M := TransitiveModel.prod_mem (TransitiveModel.prod_mem h1M h2M) h3M
  let fP := ZFSet.sep (fun pr => ∃ a ∈ A, ∃ τP ∈ D₁, pr = ZFSet.pair a τP ∧
      ∃ τLe ∈ D₂, ∃ τOne ∈ D₃, ∃ w ∈ ZFSet.prod D₁ D₂, ∃ t ∈ Pool,
        w = ZFSet.pair τP τLe ∧ t = ZFSet.pair w τOne ∧ ZFSet.pair a t ∈ fT) (ZFSet.prod A D₁)
  let fLe := ZFSet.sep (fun pr => ∃ a ∈ A, ∃ τLe ∈ D₂, pr = ZFSet.pair a τLe ∧
      ∃ τP ∈ D₁, ∃ τOne ∈ D₃, ∃ w ∈ ZFSet.prod D₁ D₂, ∃ t ∈ Pool,
        w = ZFSet.pair τP τLe ∧ t = ZFSet.pair w τOne ∧ ZFSet.pair a t ∈ fT) (ZFSet.prod A D₂)
  let fOne := ZFSet.sep (fun pr => ∃ a ∈ A, ∃ τOne ∈ D₃, pr = ZFSet.pair a τOne ∧
      ∃ τP ∈ D₁, ∃ τLe ∈ D₂, ∃ w ∈ ZFSet.prod D₁ D₂, ∃ t ∈ Pool,
        w = ZFSet.pair τP τLe ∧ t = ZFSet.pair w τOne ∧ ZFSet.pair a t ∈ fT) (ZFSet.prod A D₃)
  have hProjMem : ∀ {E₁ E₂ E₃ : ZFSet.{u}} (h1 : E₁ ∈ M) (h2 : E₂ ∈ M) (h3 : E₃ ∈ M)
      (iP iLe iOne : ℕ),
      ZFSet.sep (fun pr => ∃ a ∈ A, ∃ x ∈ E₁, pr = ZFSet.pair a x ∧
        ∃ y ∈ E₂, ∃ z ∈ E₃, ∃ w ∈ ZFSet.prod D₁ D₂, ∃ t ∈ Pool,
          w = ZFSet.pair (match iP with | 0 => x | 1 => y | _ => z)
            (match iLe with | 0 => x | 1 => y | _ => z) ∧
          t = ZFSet.pair w (match iOne with | 0 => x | 1 => y | _ => z) ∧
          ZFSet.pair a t ∈ fT) (ZFSet.prod A E₁) ∈ M := by
    intro E₁ E₂ E₃ h1 h2 h3 iP iLe iOne
    let idx : ℕ → ℕ := fun | 0 => 4 | 1 => 3 | _ => 2
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ a ∈ ρ 1, ∃ x ∈ ρ 2, ρ 0 = ZFSet.pair a x ∧
          ∃ y ∈ ρ 3, ∃ z ∈ ρ 4, ∃ w ∈ ρ 5, ∃ t ∈ ρ 6,
            w = ZFSet.pair (match iP with | 0 => x | 1 => y | _ => z)
              (match iLe with | 0 => x | 1 => y | _ => z) ∧
            t = ZFSet.pair w (match iOne with | 0 => x | 1 => y | _ => z) ∧
            ZFSet.pair a t ∈ ρ 7) := by
      refine (PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex 5 (PureDelta0.bex 7 (PureDelta0.bex 9 (PureDelta0.bex 11
          ((PureDelta0.isPair (idx iP) (idx iLe) 1).and
            ((PureDelta0.isPair 1 (idx iOne) 0).and (PureDelta0.pair_mem 5 0 13)))))))))).of_iff
        fun ρ => ?_
      simp only [envCons_zero, envCons_succ, idx]
      refine exists_congr fun a => and_congr_right fun _ =>
        exists_congr fun x => and_congr_right fun _ => and_congr_right fun _ =>
        exists_congr fun y => and_congr_right fun _ =>
        exists_congr fun z => and_congr_right fun _ =>
        exists_congr fun w => and_congr_right fun _ =>
        exists_congr fun t => and_congr_right fun _ => ?_
      rcases iP with _ | _ | _ <;> rcases iLe with _ | _ | _ <;> rcases iOne with _ | _ | _ <;> rfl
    have hD := hRaw.toDefinable1 (M := M)
      [A, E₁, E₂, E₃, ZFSet.prod D₁ D₂, Pool, fT] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl
        · exact hAM
        · exact h1
        · exact h2
        · exact h3
        · exact TransitiveModel.prod_mem h1M h2M
        · exact hPoolM
        · exact hfTM)
    exact TransitiveModel.sep_mem_of_definable (hD.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.prod_mem hAM h1)
  have hfPM : fP ∈ M := hProjMem h1M h2M h3M 0 1 2
  have hfLeM : fLe ∈ M := hProjMem h2M h1M h3M 1 0 2
  have hfOneM : fOne ∈ M := hProjMem h3M h1M h2M 1 2 0
  have hAt : ∀ a ∈ A, ∃ τP ∈ D₁, ∃ τLe ∈ D₂, ∃ τOne ∈ D₃,
      ZFSet.pair a (ZFSet.pair (ZFSet.pair τP τLe) τOne) ∈ fT := fun a haA => by
    obtain ⟨t, hat, _⟩ := hfTFunc.2 a haA
    obtain ⟨w, hw, τOne, h3, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.pair_mem_prod.mp (hfTFunc.1 hat)).2
    obtain ⟨τP, h1, τLe, h2, rfl⟩ := ZFSet.mem_prod.mp hw
    exact ⟨τP, h1, τLe, h2, τOne, h3, hat⟩
  have hfPF : ZFSet.IsFunc A D₁ fP := ⟨ZFSet.sep_subset, fun a haA => by
    obtain ⟨τP, h1, τLe, h2, τOne, h3, hat⟩ := hAt a haA
    refine ⟨τP, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨haA, h1⟩, a, haA, τP, h1, rfl,
      τLe, h2, τOne, h3, ZFSet.pair τP τLe, ZFSet.pair_mem_prod.mpr ⟨h1, h2⟩,
      ZFSet.pair (ZFSet.pair τP τLe) τOne,
      ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨h1, h2⟩, h3⟩, rfl, rfl, hat⟩,
      fun τP' h' => ?_⟩
    obtain ⟨_, _, _, _, _, hEq, _, _, _, _, _, _, _, _, rfl, rfl, hat'⟩ := ZFSet.mem_sep.mp h'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
    have hTEq := (isFunction_of_isFunc hfTFunc).2 a _ _ hat' hat
    exact (ZFSet.pair_inj.mp (ZFSet.pair_inj.mp hTEq).1).1⟩
  have hfLeF : ZFSet.IsFunc A D₂ fLe := ⟨ZFSet.sep_subset, fun a haA => by
    obtain ⟨τP, h1, τLe, h2, τOne, h3, hat⟩ := hAt a haA
    refine ⟨τLe, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨haA, h2⟩, a, haA, τLe, h2, rfl,
      τP, h1, τOne, h3, ZFSet.pair τP τLe, ZFSet.pair_mem_prod.mpr ⟨h1, h2⟩,
      ZFSet.pair (ZFSet.pair τP τLe) τOne,
      ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨h1, h2⟩, h3⟩, rfl, rfl, hat⟩,
      fun τLe' h' => ?_⟩
    obtain ⟨_, _, _, _, _, hEq, _, _, _, _, _, _, _, _, rfl, rfl, hat'⟩ := ZFSet.mem_sep.mp h'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
    have hTEq := (isFunction_of_isFunc hfTFunc).2 a _ _ hat' hat
    exact (ZFSet.pair_inj.mp (ZFSet.pair_inj.mp hTEq).1).2⟩
  have hfOneF : ZFSet.IsFunc A D₃ fOne := ⟨ZFSet.sep_subset, fun a haA => by
    obtain ⟨τP, h1, τLe, h2, τOne, h3, hat⟩ := hAt a haA
    refine ⟨τOne, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨haA, h3⟩, a, haA, τOne, h3, rfl,
      τP, h1, τLe, h2, ZFSet.pair τP τLe, ZFSet.pair_mem_prod.mpr ⟨h1, h2⟩,
      ZFSet.pair (ZFSet.pair τP τLe) τOne,
      ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨h1, h2⟩, h3⟩, rfl, rfl, hat⟩,
      fun τOne' h' => ?_⟩
    obtain ⟨_, _, _, _, _, hEq, _, _, _, _, _, _, _, _, rfl, rfl, hat'⟩ := ZFSet.mem_sep.mp h'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
    have hTEq := (isFunction_of_isFunc hfTFunc).2 a _ _ hat' hat
    exact (ZFSet.pair_inj.mp hTEq).2⟩
  refine ⟨fP, fLe, fOne, hfPM, hfLeM, hfOneM, hfPF, hfLeF, hfOneF, fun a haA => ?_⟩
  obtain ⟨τP, h1, τLe, h2, τOne, h3, hat⟩ := hAt a haA
  have hP1 : apply fP a = τP := apply_eq_of_mem (isFunction_of_isFunc hfPF)
    (ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨haA, h1⟩, a, haA, τP, h1, rfl,
      τLe, h2, τOne, h3, ZFSet.pair τP τLe, ZFSet.pair_mem_prod.mpr ⟨h1, h2⟩,
      ZFSet.pair (ZFSet.pair τP τLe) τOne,
      ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨h1, h2⟩, h3⟩, rfl, rfl, hat⟩)
  have hP2 : apply fLe a = τLe := apply_eq_of_mem (isFunction_of_isFunc hfLeF)
    (ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨haA, h2⟩, a, haA, τLe, h2, rfl,
      τP, h1, τOne, h3, ZFSet.pair τP τLe, ZFSet.pair_mem_prod.mpr ⟨h1, h2⟩,
      ZFSet.pair (ZFSet.pair τP τLe) τOne,
      ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨h1, h2⟩, h3⟩, rfl, rfl, hat⟩)
  have hP3 : apply fOne a = τOne := apply_eq_of_mem (isFunction_of_isFunc hfOneF)
    (ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨haA, h3⟩, a, haA, τOne, h3, rfl,
      τP, h1, τLe, h2, ZFSet.pair τP τLe, ZFSet.pair_mem_prod.mpr ⟨h1, h2⟩,
      ZFSet.pair (ZFSet.pair τP τLe) τOne,
      ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨h1, h2⟩, h3⟩, rfl, rfl, hat⟩)
  rwa [hP1, hP2, hP3]

/-- Construct the `ForcedPosetData` over `collapsePoset M.carrier` for Todorčević's ccc OCA poset,
guaranteed to evaluate in every generic extension `M[G]` to a proper poset of finite
`K₀`-homogeneous subsets of `X` ordered by `⊇` with dense sets avoiding initial segments of `eX`. -/
private theorem collapsePoset_oca_forcedPosetData (M : CTM.{u})
    {X eX B : ZFSet.{u}} (hXM : X ∈ M.carrier)
    (hXSub : X ⊆ TransitiveModel.funsIn M.carrier ZFSet.omega.{u} ZFSet.omega.{u})
    (heXM : eX ∈ M.carrier) (heXInj : IsInjection X (aleph1In M.carrier) eX)
    (hBM : B ∈ M.carrier) (hBSymm : OCABasisSymm B)
    (hNot : ¬ OCASigmaK1HomIn M.carrier X B) :
    ∃ Q : ForcedPosetData M (collapsePoset M.carrier),
      ∀ (G : Set ZFSet.{u}) (hG : IsGeneric (collapsePoset M.carrier) G),
        IsProperIn (M.extend (collapsePoset M.carrier) hG).carrier (Q.eval hG) ∧
        (Q.eval hG).P ⊆ ocaFinSubsetsIn M.carrier X ∧
        (∀ q ∈ (Q.eval hG).P, ∀ x ∈ q, ∀ y ∈ q, x ≠ y → OCAOpenPair B x y) ∧
        (∀ q₁ ∈ (Q.eval hG).P, ∀ q₂ ∈ (Q.eval hG).P, (Q.eval hG).Le q₁ q₂ ↔ q₂ ⊆ q₁) ∧
        (∀ γ ∈ aleph1In M.carrier, ∀ p ∈ (Q.eval hG).P,
          ∃ q ∈ (Q.eval hG).P, (Q.eval hG).Le q p ∧
            ∃ x ∈ q, ∀ β ∈ γ, ZFSet.pair x β ∉ eX) := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  let P := collapsePoset M.carrier
  let S := ocaFinSubsetsIn M.carrier X
  have hSM : S ∈ M.carrier := ocaFinSubsetsIn_mem hXM
  have h1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hFM : finSeqs ZFSet.omega.{u} ∈ M.carrier := finSeqs_mem_of_mem TransitiveModel.omega_mem
  let PoolP := subCheckPool P S
  let PoolLe := subCheckPool P (ZFSet.prod S S)
  let PoolOne := dom (check P.one S)
  have hPoolPM : PoolP ∈ M.carrier := subCheckPool_mem P hSM
  have hPoolLeM : PoolLe ∈ M.carrier := subCheckPool_mem P (TransitiveModel.prod_mem hSM hSM)
  have hPoolOneM : PoolOne ∈ M.carrier := dom_mem (check_mem P.one_mem hSM)
  let cS := check P.one S
  let cB := check P.one B
  let ceX := check P.one eX
  let c1 := check P.one (aleph1In M.carrier)
  let cF := check P.one (finSeqs ZFSet.omega.{u})
  have hcSM : cS ∈ M.carrier := check_mem P.one_mem hSM
  have hcBM : cB ∈ M.carrier := check_mem P.one_mem hBM
  have hceXM : ceX ∈ M.carrier := check_mem P.one_mem heXM
  have hc1M : c1 ∈ M.carrier := check_mem P.one_mem h1M
  have hcFM : cF ∈ M.carrier := check_mem P.one_mem hFM
  obtain ⟨A, fT, hAM, hAAnti, hADense, hfTM, hfTFunc, hFTAt⟩ :=
    collapsePoset_oca_antichain_choice M hXM hXSub heXM heXInj hBM hBSymm hNot
  obtain ⟨fP, fLe, fOne, hfPM, hfLeM, hfOneM, hfPF, hfLeF, hfOneF, hProj⟩ :=
    project_triple_func hAM hPoolPM hPoolLeM hPoolOneM hfTM hfTFunc
  have hForceA : ∀ a ∈ A, Forces P ZFFormula.ocaGoodPosetF a
      (envCons (apply fP a) (envCons (apply fLe a) (envCons (apply fOne a)
        (envCons cS (envCons cB (envCons ceX (envCons c1 (envCons cF (fun _ => ∅))))))))) := by
    intro a haA
    obtain ⟨τP, _, τLe, _, τOne, _, hat, hF⟩ := hFTAt a haA
    have hEq := (isFunction_of_isFunc hfTFunc).2 a _ _ (hProj a haA) hat
    obtain ⟨h12, h3⟩ := ZFSet.pair_inj.mp hEq
    obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp h12
    rwa [h1, h2, h3]
  have hRanPNames : ∀ τ ∈ ran fP, IsName P.P τ := fun τ hτ => by
    obtain ⟨a, haτ⟩ := mem_ran.mp hτ
    exact isName_of_mem_subCheckPool P hSM (ZFSet.pair_mem_prod.mp (hfPF.1 haτ)).2
  have hRanLeNames : ∀ τ ∈ ran fLe, IsName P.P τ := fun τ hτ => by
    obtain ⟨a, haτ⟩ := mem_ran.mp hτ
    exact isName_of_mem_subCheckPool P (TransitiveModel.prod_mem hSM hSM)
      (ZFSet.pair_mem_prod.mp (hfLeF.1 haτ)).2
  have hRanOneNames : ∀ τ ∈ ran fOne, IsName P.P τ := fun τ hτ => by
    obtain ⟨a, haτ⟩ := mem_ran.mp hτ
    obtain ⟨q, _, rfl⟩ := mem_dom_check_iff.mp (ZFSet.pair_mem_prod.mp (hfOneF.1 haτ)).2
    exact isName_check P.one_mem_P q
  let QP := mixOverAntichain P A fP
  let QLe := mixOverAntichain P A fLe
  let QOne := mixOverAntichain P A fOne
  have hQPM : QP ∈ M.carrier := mixOverAntichain_mem P hAM hfPM
  have hQLeM : QLe ∈ M.carrier := mixOverAntichain_mem P hAM hfLeM
  have hQOneM : QOne ∈ M.carrier := mixOverAntichain_mem P hAM hfOneM
  have hQPN : IsName P.P QP := isName_mixOverAntichain P hRanPNames
  have hQLeN : IsName P.P QLe := isName_mixOverAntichain P hRanLeNames
  have hQOneN : IsName P.P QOne := isName_mixOverAntichain P hRanOneNames
  -- In every generic extension `M[G]`, `G` meets `A` and `(val G QP, val G QLe, val G QOne)`
  -- satisfies `ocaGoodPosetF`!
  have hEvalGood : ∀ (G : Set ZFSet.{u}) (hG : IsGeneric P G),
      let MG := (M.extend P hG).carrier
      haveI : TransitiveModel MG := (M.extend P hG).model
      (∃ hRaw : IsRawForcingPoset (val G QP) (val G QLe) (val G QOne),
        IsProperIn MG (mkForcingPosetOfRaw ⟨QP, hQPM, hQPN, rfl⟩ ⟨QLe, hQLeM, hQLeN, rfl⟩
          ⟨QOne, hQOneM, hQOneN, rfl⟩ hRaw)) ∧
      val G QP ⊆ S ∧
      (∀ q ∈ val G QP, ∀ x ∈ q, ∀ y ∈ q, x ≠ y → OCAOpenPair B x y) ∧
      (∀ q₁ ∈ val G QP, ∀ q₂ ∈ val G QP, ZFSet.pair q₁ q₂ ∈ val G QLe ↔ q₂ ⊆ q₁) ∧
      (∀ γ ∈ aleph1In M.carrier, ∀ p ∈ val G QP,
        ∃ q ∈ val G QP, ZFSet.pair q p ∈ val G QLe ∧
          ∃ x ∈ q, ∀ β ∈ γ, ZFSet.pair x β ∉ eX) := by
    intro G hG
    let MG := (M.extend P hG).carrier
    have : TransitiveModel MG := (M.extend P hG).model
    have hSubM := subset_genericExtension P hG.one_mem
    -- Dense set of conditions below some `a ∈ A`!
    let DA := ZFSet.sep (fun p => ∃ a ∈ A, P.Le p a) P.P
    have hDAM : DA ∈ M.carrier := TransitiveModel.sep_mem_of_definable
      ((Delta0Pred.bex_const hTrans hAM (P.delta0_le 1 0)).toDefinable.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ]) P.P_mem
    have hDADense : P.IsDense DA := fun p hp => by
      obtain ⟨a, haA, w, hwP, hwp, hwa⟩ := hADense p hp
      exact ⟨w, ZFSet.mem_sep.mpr ⟨hwP, a, haA, hwa⟩, hwp⟩
    obtain ⟨p, hpG, hpDA⟩ := hG.meets_dense DA hDAM hDADense
    obtain ⟨_, a, haA, hpa⟩ := ZFSet.mem_sep.mp hpDA
    have haG : a ∈ G := hG.upward hpG (hAAnti.1 haA) hpa
    have hVP : val G QP = val G (apply fP a) := val_mixOverAntichain P hG hAAnti
      (isFunction_of_isFunc hfPF) haA ((dom_eq_of_isFunc hfPF).symm ▸ haA) haG
    have hVLe : val G QLe = val G (apply fLe a) := val_mixOverAntichain P hG hAAnti
      (isFunction_of_isFunc hfLeF) haA ((dom_eq_of_isFunc hfLeF).symm ▸ haA) haG
    have hVOne : val G QOne = val G (apply fOne a) := val_mixOverAntichain P hG hAAnti
      (isFunction_of_isFunc hfOneF) haA ((dom_eq_of_isFunc hfOneF).symm ▸ haA) haG
    let ρA := envCons (apply fP a) (envCons (apply fLe a) (envCons (apply fOne a)
      (envCons cS (envCons cB (envCons ceX (envCons c1 (envCons cF (fun _ => ∅))))))))
    have hρAM : ∀ i, ρA i ∈ M.carrier := fun
      | 0 => hTrans hPoolPM (apply_mem_codomain hfPF haA)
      | 1 => hTrans hPoolLeM (apply_mem_codomain hfLeF haA)
      | 2 => hTrans hPoolOneM (apply_mem_codomain hfOneF haA)
      | 3 => hcSM | 4 => hcBM | 5 => hceXM | 6 => hc1M | 7 => hcFM
      | _ + 8 => TransitiveModel.empty_mem M.carrier
    have hρAN : ∀ i, IsName P.P (ρA i) := fun
      | 0 => isName_of_mem_subCheckPool P hSM (apply_mem_codomain hfPF haA)
      | 1 => isName_of_mem_subCheckPool P (TransitiveModel.prod_mem hSM hSM)
          (apply_mem_codomain hfLeF haA)
      | 2 => by
          dsimp only [ρA, envCons]
          obtain ⟨q, _, hEq⟩ := mem_dom_check_iff.mp (apply_mem_codomain hfOneF haA)
          exact hEq ▸ isName_check P.one_mem_P q
      | 3 => isName_check P.one_mem_P S | 4 => isName_check P.one_mem_P B
      | 5 => isName_check P.one_mem_P eX | 6 => isName_check P.one_mem_P (aleph1In M.carrier)
      | 7 => isName_check P.one_mem_P (finSeqs ZFSet.omega.{u}) | _ + 8 => isName_empty P.P
    have hReal : Realize MG ZFFormula.ocaGoodPosetF (val G ∘ ρA) :=
      (truth_lemma hG ZFFormula.ocaGoodPosetF hρAM hρAN).mpr ⟨a, haG, hForceA a haA⟩
    have hEnvEq : (val G ∘ ρA) =
        envCons (val G QP) (envCons (val G QLe) (envCons (val G QOne)
          (envCons S (envCons B (envCons eX (envCons (aleph1In M.carrier)
            (envCons (finSeqs ZFSet.omega.{u}) (fun _ => ∅)))))))) := by
      funext i; rcases i with _ | _ | _ | _ | _ | _ | _ | _ | i
      · exact hVP.symm
      · exact hVLe.symm
      · exact hVOne.symm
      · exact val_check hG.one_mem _
      · exact val_check hG.one_mem _
      · exact val_check hG.one_mem _
      · exact val_check hG.one_mem _
      · exact val_check hG.one_mem _
      · exact val_empty G
    have hVPM : val G QP ∈ MG := ⟨QP, hQPM, hQPN, rfl⟩
    have hVLeM : val G QLe ∈ MG := ⟨QLe, hQLeM, hQLeN, rfl⟩
    have hVOneM : val G QOne ∈ MG := ⟨QOne, hQOneM, hQOneN, rfl⟩
    rw [hEnvEq, realize_ocaGoodPosetF hVPM hVLeM hVOneM (hSubM hBM)
      (hSubM heXM) (hSubM h1M)] at hReal
    exact hReal
  let QData : ForcedPosetData M P := {
    B := insert QOne (niceNamePool M.carrier P.P QP)
    qP := QP
    qLe := QLe
    qOne := QOne
    B_mem := TransitiveModel.insert_mem hQOneM (niceNamePool_mem P.P_mem hQPM)
    Q_P_mem := hQPM
    Q_le_mem := hQLeM
    Q_one_mem := hQOneM
    B_names := fun τ hτ => (ZFSet.mem_insert_iff.mp hτ).elim (fun h => h ▸ hQOneN)
      (fun h => ((mem_niceNamePool P.P_mem hQPM).mp h).2.2)
    Q_P_name := hQPN
    Q_le_name := hQLeN
    Q_one_name := hQOneN
    Q_one_mem_B := ZFSet.mem_insert_iff.mpr (Or.inl rfl)
    evalPoset := fun {G} hG => by
      let MG := (M.extend P hG).carrier
      have : TransitiveModel MG := (M.extend P hG).model
      have hVPM : val G QP ∈ MG := ⟨QP, hQPM, hQPN, rfl⟩
      have hVLeM : val G QLe ∈ MG := ⟨QLe, hQLeM, hQLeN, rfl⟩
      have hVOneM : val G QOne ∈ MG := ⟨QOne, hQOneM, hQOneN, rfl⟩
      obtain ⟨⟨hRaw, _⟩, _⟩ := hEvalGood G hG
      exact ⟨mkForcingPosetOfRaw hVPM hVLeM hVOneM hRaw, rfl, rfl, rfl⟩
    B_full := fun r hrP σ hσM hσN hrMem => by
      obtain ⟨τ, hτPool, hEq⟩ := niceNamePool_full M P hQPM hQPN r hrP σ hσM hσN hrMem
      exact ⟨τ, ZFSet.mem_insert_iff.mpr (Or.inr hτPool), hEq⟩
  }
  refine ⟨QData, fun G hG => ?_⟩
  let MG := (M.extend P hG).carrier
  have : TransitiveModel MG := (M.extend P hG).model
  have hVPM : val G QP ∈ MG := ⟨QP, hQPM, hQPN, rfl⟩
  have hVLeM : val G QLe ∈ MG := ⟨QLe, hQLeM, hQLeN, rfl⟩
  have hVOneM : val G QOne ∈ MG := ⟨QOne, hQOneM, hQOneN, rfl⟩
  obtain ⟨⟨hRaw, hProp⟩, hSubS, hOpen, hLe, hDense⟩ := hEvalGood G hG
  have hQEq : QData.eval hG = mkForcingPosetOfRaw hVPM hVLeM hVOneM hRaw := by
    have h1 := QData.eval_P hG
    have h2 := QData.eval_le hG
    have h3 := QData.eval_one hG
    cases hQ : QData.eval hG
    simp only [hQ] at h1 h2 h3
    congr
  rw [hQEq]
  exact ⟨hProp, hSubS, hOpen, hLe, hDense⟩

/-- Helper: build the `ℵ₁`-sized family `𝒟 = { E γ | γ ∈ ω₁ }` of dense subsets of
`twoStepPoset M P Q` for `pfaIn_implies_ocaAleph1In`. -/
private theorem oca_twoStep_dense_family (M : CTM.{u})
    {X eX : ZFSet.{u}} (hXM : X ∈ M.carrier) (heXM : eX ∈ M.carrier)
    (Q : ForcedPosetData M (collapsePoset M.carrier))
    (hQDense : ∀ (G : Set ZFSet.{u}) (hG : IsGeneric (collapsePoset M.carrier) G),
      (Q.eval hG).P ⊆ ocaFinSubsetsIn M.carrier X ∧
      ∀ γ ∈ aleph1In M.carrier, ∀ p ∈ (Q.eval hG).P,
        ∃ q ∈ (Q.eval hG).P, (Q.eval hG).Le q p ∧ ∃ x ∈ q, ∀ β ∈ γ, ZFSet.pair x β ∉ eX) :
    ∃ 𝒟 ∈ M.carrier, HasInjectionIn M.carrier 𝒟 (aleph1In M.carrier) ∧
      (∀ γ ∈ aleph1In M.carrier,
        ZFSet.sep (fun pr => ∃ p ∈ (collapsePoset M.carrier).P, ∃ τ ∈ Q.B, pr = ZFSet.pair p τ ∧
          ∃ x ∈ X, ForcesMem (collapsePoset M.carrier) p
            (check (collapsePoset M.carrier).one x) τ ∧
          ∀ β ∈ γ, ZFSet.pair x β ∉ eX) (twoStepPoset M (collapsePoset M.carrier) Q).P ∈ 𝒟) ∧
      (∀ D ∈ 𝒟, (twoStepPoset M (collapsePoset M.carrier) Q).IsDense D) ∧
      Definable3 M.carrier (fun p τ x =>
        x ∈ X ∧ ForcesMem (collapsePoset M.carrier) p
          (check (collapsePoset M.carrier).one x) τ) := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have hNe := TransitiveModel.nonempty (M := M.carrier)
  let P := collapsePoset M.carrier
  let S := ocaFinSubsetsIn M.carrier X
  have hSM : S ∈ M.carrier := ocaFinSubsetsIn_mem hXM
  have h1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  let R := twoStepPoset M P Q
  have hFMemCheckDef : Definable3 M.carrier
      (fun p τ x => x ∈ X ∧ ForcesMem P p (check P.one x) τ) := by
    have hFM3 : Definable3 M.carrier (fun p c τ => ForcesMem P p c τ) := by
      let params : ℕ → ZFSet.{u} := fun | 0 => P.P | _ => P.le
      refine ⟨ZFFormula.forcesMemF 1 3 0 2 4, params, fun i => by
          cases i <;> [exact P.P_mem; exact P.le_mem], fun ρ hρ => ?_⟩
      exact (realize_forcesMemF (ρ := interleave ρ params) (iP := 1) (iLe := 3) (ip := 0)
        (iσ := 2) (iτ := 4) P
        (by change interleave ρ params (2 * 0 + 1) = _; rw [interleave_odd]; rfl)
        (by change interleave ρ params (2 * 1 + 1) = _; rw [interleave_odd]; rfl)
        (by change interleave ρ params (2 * 1) ∈ _; rw [interleave_even]; exact hρ 1)
        (by change interleave ρ params (2 * 2) ∈ _; rw [interleave_even]; exact hρ 2)).symm
    refine ((Delta0Pred.mem_const hXM 2).toDefinable.and
      (DefinablePred.bex_const hTrans (dom_mem (check_mem P.one_mem hXM))
        (((definable2_check P.one_mem).reindex (fun | 0 => 3 | 1 => 0 | n => n)).and
          (hFM3.reindex (fun | 0 => 1 | 1 => 0 | 2 => 2 | n => n))))).of_iff fun ρ _ => ?_
    simp only [Function.comp_apply, envCons_zero, envCons_succ]
    refine and_congr_right fun hxX => ?_
    exact ⟨fun ⟨_, _, hEq, hF⟩ => hEq ▸ hF,
      fun hF => ⟨check P.one (ρ 2), mem_dom_check_iff.mpr ⟨ρ 2, hxX, rfl⟩, rfl, hF⟩⟩
  let E (γ : ZFSet.{u}) : ZFSet.{u} :=
    ZFSet.sep (fun pr => ∃ p ∈ P.P, ∃ τ ∈ Q.B, pr = ZFSet.pair p τ ∧
        ∃ x ∈ X, ForcesMem P p (check P.one x) τ ∧ ∀ β ∈ γ, ZFSet.pair x β ∉ eX) R.P
  have hEDef : Definable2 M.carrier (fun γ pr =>
      ∃ p ∈ P.P, ∃ τ ∈ Q.B, pr = ZFSet.pair p τ ∧
        ∃ x ∈ X, (x ∈ X ∧ ForcesMem P p (check P.one x) τ) ∧
          ∀ β ∈ γ, ZFSet.pair x β ∉ eX) :=
    (DefinablePred.bex_const hTrans P.P_mem (DefinablePred.bex_const hTrans Q.B_mem
      ((Delta0Pred.isPair hTrans hNe 1 0 3).toDefinable.and
        (DefinablePred.bex_const hTrans hXM
          ((hFMemCheckDef.reindex (fun | 0 => 2 | 1 => 1 | 2 => 0 | n => n)).and
            (Delta0Pred.ball hTrans 3
              (Delta0Pred.pair_mem_const hTrans hNe heXM 1 0).not).toDefinable))))).of_iff
      fun _ _ => by simp only [Function.comp_apply, envCons_zero, envCons_succ]
  have hEMem : ∀ γ ∈ aleph1In M.carrier, E γ ∈ M.carrier := fun γ hγ => by
    have hD : Definable1 M.carrier (fun pr => ∃ p ∈ P.P, ∃ τ ∈ Q.B, pr = ZFSet.pair p τ ∧
        ∃ x ∈ X, ForcesMem P p (check P.one x) τ ∧ ∀ β ∈ γ, ZFSet.pair x β ∉ eX) :=
      (hEDef.spec (hTrans h1M hγ)).of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ]
        refine exists_congr fun p => and_congr_right fun _ =>
          exists_congr fun τ => and_congr_right fun _ => and_congr_right fun _ =>
          exists_congr fun x => and_congr_right fun hx => ?_
        exact ⟨fun ⟨⟨_, hF⟩, hB⟩ => ⟨hF, hB⟩, fun ⟨hF, hB⟩ => ⟨⟨hx, hF⟩, hB⟩⟩
    exact TransitiveModel.sep_mem_of_definable hD R.P_mem
  have hEqDef : Definable2 M.carrier (fun γ D => D = E γ) := by
    have h1 : Definable2 M.carrier (fun γ D =>
        ∀ pr ∈ D, pr ∈ R.P ∧ ∃ p ∈ P.P, ∃ τ ∈ Q.B, pr = ZFSet.pair p τ ∧
          ∃ x ∈ X, (x ∈ X ∧ ForcesMem P p (check P.one x) τ) ∧
            ∀ β ∈ γ, ZFSet.pair x β ∉ eX) :=
      (DefinablePred.ball hTrans 1 ((Delta0Pred.mem_const R.P_mem 0).toDefinable.and
        (hEDef.reindex (fun | 0 => 1 | 1 => 0 | n => n)))).of_iff fun _ _ => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ]
    have h2 : Definable2 M.carrier (fun γ D =>
        ∀ pr ∈ R.P, (∃ p ∈ P.P, ∃ τ ∈ Q.B, pr = ZFSet.pair p τ ∧
          ∃ x ∈ X, (x ∈ X ∧ ForcesMem P p (check P.one x) τ) ∧
            ∀ β ∈ γ, ZFSet.pair x β ∉ eX) → pr ∈ D) :=
      (DefinablePred.ball_const hTrans R.P_mem
        ((hEDef.reindex (fun | 0 => 1 | 1 => 0 | n => n)).imp
          (Delta0Pred.mem hNe 0 2).toDefinable)).of_iff fun _ _ => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ]
    refine (h1.and h2).of_iff fun ρ _ => ?_
    constructor
    · rintro ⟨hf, hb⟩; ext pr; rw [ZFSet.mem_sep]
      exact ⟨fun h => let ⟨hR, p, hp, τ, hτ, heq, x, hx, ⟨_, hF⟩, hB⟩ := hf pr h
        ⟨hR, p, hp, τ, hτ, heq, x, hx, hF, hB⟩,
        fun ⟨hR, p, hp, τ, hτ, heq, x, hx, hF, hB⟩ =>
          hb pr hR ⟨p, hp, τ, hτ, heq, x, hx, ⟨hx, hF⟩, hB⟩⟩
    · intro hEq; dsimp only at hEq; rw [hEq]
      refine ⟨fun pr h => let ⟨hR, p, hp, τ, hτ, heq, x, hx, hF, hB⟩ := ZFSet.mem_sep.mp h
        ⟨hR, p, hp, τ, hτ, heq, x, hx, ⟨hx, hF⟩, hB⟩,
        fun pr hR ⟨p, hp, τ, hτ, heq, x, hx, ⟨_, hF⟩, hB⟩ =>
          ZFSet.mem_sep.mpr ⟨hR, p, hp, τ, hτ, heq, x, hx, hF, hB⟩⟩
  let 𝒟 := ZFSet.sep (fun D => ∃ γ ∈ aleph1In M.carrier, D = E γ)
    (TransitiveModel.powersetIn M.carrier R.P)
  have h𝒟M : 𝒟 ∈ M.carrier := TransitiveModel.sep_mem_of_definable
    ((DefinablePred.bex_const hTrans h1M hEqDef).of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ]) (TransitiveModel.powersetIn_mem R.P_mem)
  have h𝒟Inj : HasInjectionIn M.carrier 𝒟 (aleph1In M.carrier) := by
    let g := ZFSet.sep (fun pr => ∃ γ ∈ aleph1In M.carrier, ∃ D ∈ 𝒟,
        pr = ZFSet.pair γ D ∧ D = E γ) (ZFSet.prod (aleph1In M.carrier) 𝒟)
    have hgM : g ∈ M.carrier := TransitiveModel.sep_mem_of_definable
      ((DefinablePred.bex_const hTrans h1M (DefinablePred.bex_const hTrans h𝒟M
        ((Delta0Pred.isPair hTrans hNe 1 0 2).toDefinable.and
          (hEqDef.reindex (fun | 0 => 1 | 1 => 0 | n => n))))).of_iff fun _ _ => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ])
      (TransitiveModel.prod_mem h1M h𝒟M)
    refine hasInjectionIn_of_hasSurjectionIn h𝒟M h1M ⟨g, hgM, ⟨ZFSet.sep_subset, fun γ hγ => ?_⟩,
      fun D hD => ?_⟩
    · have hEIn : E γ ∈ 𝒟 := ZFSet.mem_sep.mpr
        ⟨(TransitiveModel.mem_powersetIn R.P_mem).mpr ⟨hEMem γ hγ, ZFSet.sep_subset⟩,
         γ, hγ, rfl⟩
      refine ⟨E γ, ZFSet.mem_sep.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨hγ, hEIn⟩, γ, hγ, E γ, hEIn, rfl, rfl⟩, fun D' hD' => ?_⟩
      obtain ⟨_, _, _, _, _, hp, hEq⟩ := ZFSet.mem_sep.mp hD'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; exact hEq
    · obtain ⟨_, γ, hγ, rfl⟩ := ZFSet.mem_sep.mp hD
      exact ⟨γ, hγ, ZFSet.mem_sep.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨hγ, hD⟩, γ, hγ, E γ, hD, rfl, rfl⟩⟩
  refine ⟨𝒟, h𝒟M, h𝒟Inj, fun γ hγ => ZFSet.mem_sep.mpr
    ⟨(TransitiveModel.mem_powersetIn R.P_mem).mpr ⟨hEMem γ hγ, ZFSet.sep_subset⟩, γ, hγ, rfl⟩,
    fun D hD => ?_, hFMemCheckDef⟩
  obtain ⟨_, γ, hγ, rfl⟩ := ZFSet.mem_sep.mp hD
  intro pr hpr
  obtain ⟨_, p, hpP, τ, hτB, rfl, hMem⟩ := ZFSet.mem_sep.mp (show pr ∈ twoStepP M P Q from hpr)
  obtain ⟨G, hG, hpG⟩ := exists_generic M P hpP
  have hτVal : val G τ ∈ (Q.eval hG).P := by
    rw [Q.eval_P hG]
    exact (truth_mem hG (hTrans Q.B_mem hτB) Q.Q_P_mem (Q.B_names τ hτB) Q.Q_P_name).mpr
      ⟨p, hpG, hMem⟩
  obtain ⟨hSubS, hDenseQ⟩ := hQDense G hG
  obtain ⟨q, hqP, hqLe, x, hxq, hxNo⟩ := hDenseQ γ hγ (val G τ) hτVal
  have hqS : q ∈ S := hSubS hqP
  have hqM : q ∈ M.carrier := hTrans hSM hqS
  have hxX : x ∈ X := ((mem_ocaFinSubsetsIn hXM).mp hqS).2.1 hxq
  have hxM : x ∈ M.carrier := hTrans hXM hxX
  have hqChkP : val G (check P.one q) ∈ val G Q.qP := by
    rwa [val_check hG.one_mem, ← Q.eval_P hG]
  have hqChkLe : val G (opairName P.one (check P.one q) τ) ∈ val G Q.qLe := by
    rw [val_opairName hG.one_mem, val_check hG.one_mem, ← Q.eval_le hG]; exact hqLe
  obtain ⟨p₁, hp₁G, hp₁F⟩ := (truth_mem hG (check_mem P.one_mem hqM) Q.Q_P_mem
    (isName_check P.one_mem_P q) Q.Q_P_name).mp hqChkP
  obtain ⟨p₂, hp₂G, hp₂F⟩ := (truth_mem hG
    (opairName_mem P.one_mem (check_mem P.one_mem hqM) (hTrans Q.B_mem hτB)) Q.Q_le_mem
    (isName_opairName P.one_mem_P (isName_check P.one_mem_P q) (Q.B_names τ hτB))
    Q.Q_le_name).mp hqChkLe
  obtain ⟨p12, hp12G, hp12_1, hp12_2⟩ := hG.directed hp₁G hp₂G
  obtain ⟨p', hp'G, hp'p, hp'12⟩ := hG.directed hpG hp12G
  have hp'P : p' ∈ P.P := hG.subset hp'G
  have hp'1 : ForcesMem P p' (check P.one q) Q.qP := hp₁F.mono (hp'12.trans hp12_1)
  have hp'2 : ForcesMem P p' (opairName P.one (check P.one q) τ) Q.qLe :=
    hp₂F.mono (hp'12.trans hp12_2)
  obtain ⟨τ', hτ'B, hτ'Eq⟩ := Q.B_full p' hp'P (check P.one q) (check_mem P.one_mem hqM)
    (isName_check P.one_mem_P q) hp'1
  have hτ'Mem : ForcesMem P p' τ' Q.qP :=
    (forcesMem_iff_forall_generic M P hp'P (hTrans Q.B_mem hτ'B) Q.Q_P_mem
      (Q.B_names τ' hτ'B) Q.Q_P_name).mpr fun G' hG' hp'G' => by
        rw [(truth_eq hG' (hTrans Q.B_mem hτ'B) (check_mem P.one_mem hqM)
          (Q.B_names τ' hτ'B) (isName_check P.one_mem_P q)).mpr ⟨p', hp'G', hτ'Eq⟩]
        exact (truth_mem hG' (check_mem P.one_mem hqM) Q.Q_P_mem
          (isName_check P.one_mem_P q) Q.Q_P_name).mpr ⟨p', hp'G', hp'1⟩
  have hτ'Le : ForcesMem P p' (opairName P.one τ' τ) Q.qLe :=
    (forcesMem_iff_forall_generic M P hp'P
      (opairName_mem P.one_mem (hTrans Q.B_mem hτ'B) (hTrans Q.B_mem hτB)) Q.Q_le_mem
      (isName_opairName P.one_mem_P (Q.B_names τ' hτ'B) (Q.B_names τ hτB))
      Q.Q_le_name).mpr fun G' hG' hp'G' => by
        rw [val_opairName hG'.one_mem,
          (truth_eq hG' (hTrans Q.B_mem hτ'B) (check_mem P.one_mem hqM)
            (Q.B_names τ' hτ'B) (isName_check P.one_mem_P q)).mpr ⟨p', hp'G', hτ'Eq⟩,
          ← val_opairName hG'.one_mem]
        exact (truth_mem hG'
          (opairName_mem P.one_mem (check_mem P.one_mem hqM) (hTrans Q.B_mem hτB))
          Q.Q_le_mem (isName_opairName P.one_mem_P (isName_check P.one_mem_P q)
            (Q.B_names τ hτB)) Q.Q_le_name).mpr ⟨p', hp'G', hp'2⟩
  have hxInτ' : ForcesMem P p' (check P.one x) τ' :=
    (forcesMem_iff_forall_generic M P hp'P (check_mem P.one_mem hxM) (hTrans Q.B_mem hτ'B)
      (isName_check P.one_mem_P x) (Q.B_names τ' hτ'B)).mpr fun G' hG' hp'G' => by
        rw [(truth_eq hG' (hTrans Q.B_mem hτ'B) (check_mem P.one_mem hqM)
          (Q.B_names τ' hτ'B) (isName_check P.one_mem_P q)).mpr ⟨p', hp'G', hτ'Eq⟩,
          val_check hG'.one_mem, val_check hG'.one_mem]
        exact hxq
  have hp'τ'R : ZFSet.pair p' τ' ∈ R.P := mem_twoStepP.mpr ⟨hp'P, hτ'B, hτ'Mem⟩
  exact ⟨ZFSet.pair p' τ', ZFSet.mem_sep.mpr ⟨hp'τ'R, p', hp'P, τ', hτ'B, rfl,
    x, hxX, hxInτ', hxNo⟩, twoStepPoset_le_iff.mpr ⟨hp'τ'R, hpr, hp'p, hτ'Le⟩⟩

/-- **`PFA` implies `OCA(ℵ₁)`** inside any countable transitive model `M` of ZFC!
Given `X ⊆ ω^ω` of size `≤ ℵ₁` and symmetric open basis `B` not `σ`-`K₁`-homogeneous on `X`,
the two-step proper iteration `collapsePoset M * Q_OCA` forces an uncountable `K₀`-homogeneous
subset of `X`, so applying `PFAIn M` to the `ℵ₁`-sized family of dense sets `E_γ` yields an
uncountable `K₀`-homogeneous subset `H_X ⊆ X` right inside `M`. -/
theorem pfaIn_implies_ocaAleph1In (M : CTM.{u}) (hPFA : PFAIn M.carrier) :
    OCAAleph1In M.carrier := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have hNe := TransitiveModel.nonempty (M := M.carrier)
  intro X hXM hXSub ⟨eX, heXM, heXInj⟩ B hBM _ hBSymm
  by_cases hSig : OCASigmaK1HomIn M.carrier X B
  · exact Or.inr hSig
  · left
    let P := collapsePoset M.carrier
    have h1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
    obtain ⟨Q, hQProps⟩ :=
      collapsePoset_oca_forcedPosetData M hXM hXSub heXM heXInj hBM hBSymm hSig
    let R := twoStepPoset M P Q
    have hRProp : IsProperIn M.carrier R :=
      twoStep_isProper M P Q (isProperIn_of_isSigmaClosed P collapsePoset_isSigmaClosed)
        fun G hG => (hQProps G hG).1
    obtain ⟨𝒟, h𝒟M, h𝒟Inj, hEIn𝒟, h𝒟Dense, hFMemCheckDef⟩ :=
      oca_twoStep_dense_family M hXM heXM Q fun G hG =>
        ⟨(hQProps G hG).2.1, (hQProps G hG).2.2.2.2⟩
    -- Apply `hPFA` to `R` and `𝒟`, then extract `H_X ⊆ X`!
    obtain ⟨H, hHM, hHSub, _, _, hHDir, hHMeets⟩ := hPFA R hRProp 𝒟 h𝒟M h𝒟Inj h𝒟Dense
    let HX := ZFSet.sep (fun x => ∃ pr ∈ H, ∃ p ∈ P.P, ∃ τ ∈ Q.B,
        pr = ZFSet.pair p τ ∧ x ∈ X ∧ ForcesMem P p (check P.one x) τ) X
    have hHXM : HX ∈ M.carrier := TransitiveModel.sep_mem_of_definable
      ((DefinablePred.bex_const hTrans hHM (DefinablePred.bex_const hTrans P.P_mem
        (DefinablePred.bex_const hTrans Q.B_mem
          ((Delta0Pred.isPair hTrans hNe 1 0 2).toDefinable.and
            (hFMemCheckDef.reindex (fun | 0 => 1 | 1 => 0 | 2 => 3 | n => n)))))).of_iff
        fun _ _ => by simp only [Function.comp_apply, envCons_zero, envCons_succ]; rfl) hXM
    refine ⟨HX, hHXM, ZFSet.sep_subset, ?_, ?_⟩
    · intro hHXCnt
      let img := ZFSet.sep (fun β => ∃ x ∈ HX, ZFSet.pair x β ∈ eX) (aleph1In M.carrier)
      have himgM : img ∈ M.carrier := TransitiveModel.sep_mem_of_definable
        ((Delta0Pred.bex_const hTrans hHXM
          (Delta0Pred.pair_mem_const hTrans hNe heXM 0 1)).toDefinable.of_iff fun _ _ => by
          simp only [envCons_zero, envCons_succ]) h1M
      have himgCnt : IsCountableIn M.carrier img := by
        let gE := ZFSet.sep (fun pr => ∃ x ∈ HX, ∃ β ∈ img, pr = ZFSet.pair x β ∧ pr ∈ eX)
          (ZFSet.prod HX img)
        have hgEM : gE ∈ M.carrier := TransitiveModel.sep_mem_of_definable
          ((Delta0Pred.bex_const hTrans hHXM (Delta0Pred.bex_const hTrans himgM
            ((Delta0Pred.isPair hTrans hNe 1 0 2).and
              (Delta0Pred.mem_const heXM 2)))).toDefinable.of_iff fun _ _ => by
            simp only [envCons_zero, envCons_succ]) (TransitiveModel.prod_mem hHXM himgM)
        have hSurj : HasSurjectionIn M.carrier HX img := by
          refine ⟨gE, hgEM, ⟨ZFSet.sep_subset, fun x hxHX => ?_⟩, fun β hβ => ?_⟩
          · obtain ⟨β, hxβ, hUniq⟩ := heXInj.1.2 x (ZFSet.sep_subset hxHX)
            have hβ1 := (ZFSet.pair_mem_prod.mp (heXInj.1.1 hxβ)).2
            have hβI : β ∈ img := ZFSet.mem_sep.mpr ⟨hβ1, x, hxHX, hxβ⟩
            exact ⟨β, ZFSet.mem_sep.mpr
              ⟨ZFSet.pair_mem_prod.mpr ⟨hxHX, hβI⟩, x, hxHX, β, hβI, rfl, hxβ⟩,
              fun β' hβ' => by
                obtain ⟨_, _, _, _, _, _, hIn⟩ := ZFSet.mem_sep.mp hβ'
                exact hUniq β' hIn⟩
          · obtain ⟨_, x, hxHX, hxβ⟩ := ZFSet.mem_sep.mp hβ
            exact ⟨x, hxHX, ZFSet.mem_sep.mpr
              ⟨ZFSet.pair_mem_prod.mpr ⟨hxHX, hβ⟩, x, hxHX, β, hβ, rfl, hxβ⟩⟩
        exact isCountableIn_of_hasInjectionIn himgM hHXM
          (hasInjectionIn_of_hasSurjectionIn himgM hHXM hSurj) hHXCnt
      obtain ⟨γ, hγ1, hγGt⟩ := oca_countable_subset_aleph1_bounded himgM ZFSet.sep_subset himgCnt
      obtain ⟨pr, hprH, hprE⟩ := hHMeets _ (hEIn𝒟 γ hγ1)
      obtain ⟨_, p, hpP, τ, hτB, hEq, x, hxX, hxF, hxNo⟩ := ZFSet.mem_sep.mp hprE
      have hxHX : x ∈ HX := ZFSet.mem_sep.mpr ⟨hxX, pr, hprH, p, hpP, τ, hτB, hEq, hxX, hxF⟩
      obtain ⟨β, hxβ, _⟩ := heXInj.1.2 x hxX
      have hβ1 := (ZFSet.pair_mem_prod.mp (heXInj.1.1 hxβ)).2
      exact hxNo β (hγGt β (ZFSet.mem_sep.mpr ⟨hβ1, x, hxHX, hxβ⟩)) hxβ
    · intro x hxHX y hyHX hxy
      obtain ⟨hxX, pr₁, hpr₁H, p₁, hp₁P, τ₁, hτ₁B, rfl, _, hxF⟩ := ZFSet.mem_sep.mp hxHX
      obtain ⟨hyX, pr₂, hpr₂H, p₂, hp₂P, τ₂, hτ₂B, rfl, _, hyF⟩ := ZFSet.mem_sep.mp hyHX
      obtain ⟨pr₃, hpr₃H, h31, h32⟩ := hHDir _ hpr₁H _ hpr₂H
      obtain ⟨_, r, hrP, σ, hσB, rfl, hσMem⟩ :=
        ZFSet.mem_sep.mp (show pr₃ ∈ twoStepP M P Q from hHSub hpr₃H)
      obtain ⟨_, _, hrp₁, hσLe₁⟩ := twoStepPoset_le_iff.mp h31
      obtain ⟨_, _, hrp₂, hσLe₂⟩ := twoStepPoset_le_iff.mp h32
      obtain ⟨G, hG, hrG⟩ := exists_generic M P hrP
      have hp₁G : p₁ ∈ G := hG.upward hrG hp₁P hrp₁
      have hp₂G : p₂ ∈ G := hG.upward hrG hp₂P hrp₂
      obtain ⟨_, _, hOpen, hLeIff, _⟩ := hQProps G hG
      have hσValP : val G σ ∈ (Q.eval hG).P := by
        rw [Q.eval_P hG]
        exact (truth_mem hG (hTrans Q.B_mem hσB) Q.Q_P_mem (Q.B_names σ hσB) Q.Q_P_name).mpr
          ⟨r, hrG, hσMem⟩
      have hτ₁ValP : val G τ₁ ∈ (Q.eval hG).P := by
        rw [Q.eval_P hG]
        exact (truth_mem hG (hTrans Q.B_mem hτ₁B) Q.Q_P_mem (Q.B_names τ₁ hτ₁B) Q.Q_P_name).mpr
          ⟨p₁, hp₁G, (mem_twoStepP.mp (hHSub hpr₁H)).2.2⟩
      have hτ₂ValP : val G τ₂ ∈ (Q.eval hG).P := by
        rw [Q.eval_P hG]
        exact (truth_mem hG (hTrans Q.B_mem hτ₂B) Q.Q_P_mem (Q.B_names τ₂ hτ₂B) Q.Q_P_name).mpr
          ⟨p₂, hp₂G, (mem_twoStepP.mp (hHSub hpr₂H)).2.2⟩
      have hSub₁ : val G τ₁ ⊆ val G σ := (hLeIff _ hσValP _ hτ₁ValP).mp (by
        change ZFSet.pair (val G σ) (val G τ₁) ∈ (Q.eval hG).le
        rw [Q.eval_le hG, ← val_opairName hG.one_mem]
        exact (truth_mem hG (opairName_mem P.one_mem (hTrans Q.B_mem hσB) (hTrans Q.B_mem hτ₁B))
          Q.Q_le_mem (isName_opairName P.one_mem_P (Q.B_names σ hσB) (Q.B_names τ₁ hτ₁B))
          Q.Q_le_name).mpr ⟨r, hrG, hσLe₁⟩)
      have hSub₂ : val G τ₂ ⊆ val G σ := (hLeIff _ hσValP _ hτ₂ValP).mp (by
        change ZFSet.pair (val G σ) (val G τ₂) ∈ (Q.eval hG).le
        rw [Q.eval_le hG, ← val_opairName hG.one_mem]
        exact (truth_mem hG (opairName_mem P.one_mem (hTrans Q.B_mem hσB) (hTrans Q.B_mem hτ₂B))
          Q.Q_le_mem (isName_opairName P.one_mem_P (Q.B_names σ hσB) (Q.B_names τ₂ hτ₂B))
          Q.Q_le_name).mpr ⟨r, hrG, hσLe₂⟩)
      have hxτ₁ : x ∈ val G τ₁ := by
        have := (truth_mem hG (check_mem P.one_mem (hTrans hXM hxX)) (hTrans Q.B_mem hτ₁B)
          (isName_check P.one_mem_P x) (Q.B_names τ₁ hτ₁B)).mpr ⟨p₁, hp₁G, hxF⟩
        rwa [val_check hG.one_mem] at this
      have hyτ₂ : y ∈ val G τ₂ := by
        have := (truth_mem hG (check_mem P.one_mem (hTrans hXM hyX)) (hTrans Q.B_mem hτ₂B)
          (isName_check P.one_mem_P y) (Q.B_names τ₂ hτ₂B)).mpr ⟨p₂, hp₂G, hyF⟩
        rwa [val_check hG.one_mem] at this
      exact hOpen (val G σ) hσValP x (hSub₁ hxτ₁) y (hSub₂ hyτ₂) hxy

/-- **`PFA` implies `¬ ExistsNSVTowerIn`** inside any countable transitive model `M` of ZFC! -/
theorem pfaIn_implies_not_existsNSVTowerIn (M : CTM.{u}) (hPFA : PFAIn M.carrier) :
    ¬ ExistsNSVTowerIn M.carrier :=
  haveI : TransitiveModel M.carrier := M.model
  ocaAleph1In_and_maAleph1In_implies_not_existsNSVTowerIn
    (pfaIn_implies_ocaAleph1In M hPFA) (pfaIn_implies_martinAxiomAleph1In hPFA)

end NiceNamePoolAndOCA

end TopologyByExample.Forcing
