/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Examples.CountablyClosedPart1
public import TopologyByExample.Forcing.Examples.CountablyClosedForcing
public import TopologyByExample.Forcing.Examples.NSVGammaNModel

/-!
# Batch 3 Completion: Models 2, 3, 5a, 5b, and 6

Split from `SigmaCentredAndCompletion` for parallel compilation.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

/-! ## Part 1A: General Forcing Powerset Bound, Cohen `♣*` & CCC Preservation, Models 2 & 3 -/

section Part1APowersetAndCohen

/-- **General Forcing Powerset Bound:** for any CTM `M`, forcing poset `poset`, generic `G`,
and ground set `A ∈ M`, `𝒫^{M[G]}(A)` injects inside `M[G]` into `𝒫^M(poset.P × A)`. -/
theorem forcing_powersetIn_bound (M : CTM.{u}) (poset : ForcingPoset M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric poset G) {A : ZFSet.{u}} (hAM : A ∈ M.carrier) :
    let MG := (M.extend poset hG).carrier
    HasInjectionIn MG (TransitiveModel.powersetIn MG A)
      (TransitiveModel.powersetIn M.carrier (ZFSet.prod poset.P A)) := by
  let MG := (M.extend poset hG).carrier
  have : TransitiveModel M.carrier := M.model
  have : TransitiveModel MG := (M.extend poset hG).model
  have hSub : M.carrier ⊆ MG := subset_genericExtension poset hG.one_mem
  have hPA : ZFSet.prod poset.P A ∈ M.carrier := TransitiveModel.prod_mem poset.P_mem hAM
  have hPowPA : TransitiveModel.powersetIn M.carrier (ZFSet.prod poset.P A) ∈ M.carrier :=
    TransitiveModel.powersetIn_mem hPA
  have hPowPAM : TransitiveModel.powersetIn M.carrier (ZFSet.prod poset.P A) ∈ MG := hSub hPowPA
  have hPowAM : TransitiveModel.powersetIn MG A ∈ MG := TransitiveModel.powersetIn_mem (hSub hAM)
  have hGSetM : genericSet poset G ∈ MG := genericSet_mem_genericExtension poset hG.toIsFilter
  -- Define surjection `Φ : 𝒫^M(P × A) ↠ 𝒫^{MG}(A)` by `Φ(S) = { a ∈ A | ∃ p ∈ G, (p, a) ∈ S }`.
  let Φ := ZFSet.sep (fun pr =>
      ∃ S ∈ TransitiveModel.powersetIn M.carrier (ZFSet.prod poset.P A),
      ∃ X ∈ TransitiveModel.powersetIn MG A, pr = ZFSet.pair S X ∧
        (∀ a ∈ X, ∃ p ∈ genericSet poset G, ZFSet.pair p a ∈ S) ∧
        (∀ a ∈ A, (∃ p ∈ genericSet poset G, ZFSet.pair p a ∈ S) → a ∈ X))
    (ZFSet.prod (TransitiveModel.powersetIn M.carrier (ZFSet.prod poset.P A))
      (TransitiveModel.powersetIn MG A))
  have hΦM : Φ ∈ MG := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ S ∈ ρ 1, ∃ X ∈ ρ 2, ρ 0 = ZFSet.pair S X ∧
          (∀ a ∈ X, ∃ p ∈ ρ 3, ZFSet.pair p a ∈ S) ∧
          (∀ a ∈ ρ 4, (∃ p ∈ ρ 3, ZFSet.pair p a ∈ S) → a ∈ X)) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        ((PureDelta0.ball 0 (PureDelta0.bex 6 (PureDelta0.pair_mem 0 1 3))).and
         (PureDelta0.ball 6 ((PureDelta0.bex 6 (PureDelta0.pair_mem 0 1 3)).imp
           (PureDelta0.mem 0 1))))))
    have hD1 := hRaw.toDefinable1 (M := MG)
      [TransitiveModel.powersetIn M.carrier (ZFSet.prod poset.P A),
       TransitiveModel.powersetIn MG A, genericSet poset G, A] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl
        · exact hPowPAM
        · exact hPowAM
        · exact hGSetM
        · exact hSub hAM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem hPowPAM hPowAM)
  have hSurj : HasSurjectionIn MG
      (TransitiveModel.powersetIn M.carrier (ZFSet.prod poset.P A))
      (TransitiveModel.powersetIn MG A) := by
    refine ⟨Φ, hΦM, ⟨ZFSet.sep_subset, fun S hS => ?_⟩, fun X hX => ?_⟩
    · have hSM : S ∈ MG := TransitiveModel.trans hPowPAM hS
      let Y := ZFSet.sep (fun a => ∃ p ∈ genericSet poset G, ZFSet.pair p a ∈ S) A
      have hYM : Y ∈ MG := by
        have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ∃ p ∈ ρ 1, ZFSet.pair p (ρ 0) ∈ ρ 2) :=
          PureDelta0.bex 1 (PureDelta0.pair_mem 0 1 3)
        have hD1 := hRaw.toDefinable1 (M := MG) [genericSet poset G, S] (fun z hz => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl <;> assumption)
        exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
          simp only [envCons_zero, envCons_succ, envOfList,
            List.getD_cons_zero, List.getD_cons_succ]) (hSub hAM)
      have hYIn : Y ∈ TransitiveModel.powersetIn MG A :=
        (TransitiveModel.mem_powersetIn (hSub hAM)).mpr ⟨hYM, ZFSet.sep_subset⟩
      refine ⟨Y, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hS, hYIn⟩, S, hS, Y, hYIn, rfl,
        fun a ha => (ZFSet.mem_sep.mp ha).2, fun a ha h => ZFSet.mem_sep.mpr ⟨ha, h⟩⟩,
        fun Y' hY' => ?_⟩
      obtain ⟨_, _, _, _, hY'In, hp, h1, h2⟩ := ZFSet.mem_sep.mp hY'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      have hY'Sub := ((TransitiveModel.mem_powersetIn (hSub hAM)).mp hY'In).2
      ext a; rw [ZFSet.mem_sep]
      exact ⟨fun ha => ⟨hY'Sub ha, h1 a ha⟩, fun ⟨haA, hex⟩ => h2 a haA hex⟩
    · obtain ⟨hXMG, hXSub⟩ := (TransitiveModel.mem_powersetIn (hSub hAM)).mp hX
      obtain ⟨τ, hτM, hτName, hXeq⟩ := hXMG
      -- Form `S = { (p, a) ∈ P × A | ForcesMem poset p (check poset.one a) τ } ∈ M`.
      let S := ZFSet.sep (fun pr =>
          ∃ p ∈ poset.P, ∃ a ∈ A, pr = ZFSet.pair p a ∧ ForcesMem poset p (check poset.one a) τ)
        (ZFSet.prod poset.P A)
      have hSM : S ∈ M.carrier := by
        have hTrans := TransitiveModel.trans (M := M.carrier)
        have hNe := TransitiveModel.nonempty (M := M.carrier)
        have hChkDef : Definable2 M.carrier (fun a c => c = check poset.one a) :=
          definable2_check poset.one_mem
        have hFMDef : Definable3 M.carrier (fun p σ τ => ForcesMem poset p σ τ) :=
          definable3_forcesMem poset
        have hInner : DefinablePred M.carrier (fun ρ =>
            ρ 2 = ZFSet.pair (ρ 1) (ρ 0) ∧
            ∃ c ∈ M.carrier, c = check poset.one (ρ 0) ∧ ForcesMem poset (ρ 1) c τ) :=
          (Delta0Pred.isPair hTrans hNe 1 0 2).toDefinable.and
            (DefinablePred.ex
              ((hChkDef.reindex (fun | 0 => 1 | 1 => 0 | n => n)).and
                ((hFMDef.reindex (fun | 0 => 3 | 1 => 1 | 2 => 0 | n => n)).spec hτM)))
        have hD1 : Definable1 M.carrier (fun pr =>
            ∃ p ∈ poset.P, ∃ a ∈ A, pr = ZFSet.pair p a ∧
              ∃ c ∈ M.carrier, c = check poset.one a ∧ ForcesMem poset p c τ) :=
          DefinablePred.bex_const hTrans poset.P_mem
            (DefinablePred.bex_const hTrans hAM hInner)
        exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
          refine exists_congr fun p => and_congr_right fun _ =>
            exists_congr fun a => and_congr_right fun ha => and_congr_right fun _ => ?_
          exact ⟨fun ⟨c, _, hce, hF⟩ => hce ▸ hF, fun hF =>
            ⟨check poset.one a, check_mem poset.one_mem (hTrans hAM ha), rfl, hF⟩⟩) hPA
      have hSIn : S ∈ TransitiveModel.powersetIn M.carrier (ZFSet.prod poset.P A) :=
        (TransitiveModel.mem_powersetIn hPA).mpr ⟨hSM, ZFSet.sep_subset⟩
      have hMemS : ∀ p a, ZFSet.pair p a ∈ S ↔
          p ∈ poset.P ∧ a ∈ A ∧ ForcesMem poset p (check poset.one a) τ := by
        intro p a; simp only [S, ZFSet.mem_sep, ZFSet.pair_mem_prod]
        constructor
        · rintro ⟨⟨hp, ha⟩, _, _, _, _, heq, hF⟩
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq; exact ⟨hp, ha, hF⟩
        · rintro ⟨hp, ha, hF⟩; exact ⟨⟨hp, ha⟩, p, hp, a, ha, rfl, hF⟩
      refine ⟨S, hSIn, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hSIn, hX⟩,
        S, hSIn, X, hX, rfl, fun a haX => ?_, fun a haA ⟨p, hpG, hpaS⟩ => ?_⟩⟩
      · have haA : a ∈ A := hXSub haX
        have haM : a ∈ M.carrier := TransitiveModel.trans hAM haA
        have hValMem : val G (check poset.one a) ∈ val G τ := by
          rw [val_check hG.one_mem, hXeq]; exact haX
        obtain ⟨p, hpG, hpF⟩ := (truth_mem hG (check_mem poset.one_mem haM) hτM
          (isName_check poset.one_mem_P a) hτName).mp hValMem
        exact ⟨p, (mem_genericSet hG.subset).mpr hpG, (hMemS p a).mpr ⟨hG.subset hpG, haA, hpF⟩⟩
      · have hpG' : p ∈ G := (mem_genericSet hG.subset).mp hpG
        have haM : a ∈ M.carrier := TransitiveModel.trans hAM haA
        have hpF := ((hMemS p a).mp hpaS).2.2
        have hValMem := (truth_mem hG (check_mem poset.one_mem haM) hτM
          (isName_check poset.one_mem_P a) hτName).mpr ⟨p, hpG', hpF⟩
        rw [val_check hG.one_mem, hXeq] at hValMem
        exact hValMem
  exact hasInjectionIn_of_hasSurjectionIn hPowAM hPowPAM hSurj

/-- Any countable forcing poset preserves `GCHIn`. -/
theorem countable_forcing_preserves_gchIn (M : CTM.{u}) (poset : ForcingPoset M.carrier)
    (hCnt : IsCountableIn M.carrier poset.P) {G : Set ZFSet.{u}} (hG : IsGeneric poset G)
    (hGCH : GCHIn M.carrier) :
    GCHIn (M.extend poset hG).carrier := by
  let MG := (M.extend poset hG).carrier
  have : TransitiveModel M.carrier := M.model
  have : TransitiveModel MG := (M.extend poset hG).model
  have hSub : M.carrier ⊆ MG := subset_genericExtension poset hG.one_mem
  have hCCC : HasCCC M.carrier poset := fun A hAM hAnti =>
    isCountableIn_of_subset hAM poset.P_mem hAnti.1 hCnt
  intro κ hκMG hκCardMG hWκ
  -- Since `poset` is ccc, `κ` is an ordinal in `M` and a cardinal in `M`!
  have hκM : κ ∈ M.carrier := (isOrdinal_mem_genericExtension_iff hG hκCardMG.1).mp hκMG
  have hκCardM : IsCardinalIn M.carrier κ :=
    ⟨hκCardMG.1, fun α hα ⟨f, hfM, hfInj⟩ =>
      hκCardMG.2 α hα ⟨f, hSub hfM, hfInj⟩⟩
  have hSuccEq : cardSuccIn MG κ = cardSuccIn M.carrier κ :=
    ccc_cardSuccIn_eq M poset hCCC hG hκM hκCardM
  have hPowBound := forcing_powersetIn_bound M poset hG hκM
  have hPκInj : HasInjectionIn M.carrier (ZFSet.prod poset.P κ) κ :=
    hasInjectionIn_trans (TransitiveModel.prod_mem poset.P_mem hκM)
      (TransitiveModel.prod_mem hκM hκM) hκM
      (hasInjectionIn_prod_map poset.P_mem hκM hκM hκM
        (hasInjectionIn_trans poset.P_mem TransitiveModel.omega_mem hκM hCnt
          (hasInjectionIn_of_subset TransitiveModel.omega_mem hWκ))
        (hasInjectionIn_refl hκM))
      (hasInjectionIn_card_prod_self hκM hκCardM hWκ)
  have hPowProdToPowκ : HasInjectionIn M.carrier
      (TransitiveModel.powersetIn M.carrier (ZFSet.prod poset.P κ))
      (TransitiveModel.powersetIn M.carrier κ) :=
    hasInjectionIn_powersetIn_of_hasInjectionIn
      (TransitiveModel.prod_mem poset.P_mem hκM) hκM hPκInj
  have hPowκToSucc : HasInjectionIn M.carrier
      (TransitiveModel.powersetIn M.carrier κ) (cardSuccIn M.carrier κ) :=
    hGCH κ hκM hκCardM hWκ
  obtain ⟨e, heM, heInj⟩ := hasInjectionIn_trans
    (TransitiveModel.powersetIn_mem (TransitiveModel.prod_mem poset.P_mem hκM))
    (TransitiveModel.powersetIn_mem hκM) (cardSuccIn_mem hκM) hPowProdToPowκ hPowκToSucc
  rw [hSuccEq]
  exact hasInjectionIn_trans (TransitiveModel.powersetIn_mem hκMG)
    (hSub (TransitiveModel.powersetIn_mem (TransitiveModel.prod_mem poset.P_mem hκM)))
    (hSub (cardSuccIn_mem hκM)) hPowBound ⟨e, hSub heM, heInj⟩

/-- Helper: given a finite subset `d ∈ M` of `U` and a finite `R ∈ M`, `d \ R` is finite in `M`. -/
private theorem b3_isFiniteIn_sdiff {M : Set ZFSet.{u}} [TransitiveModel M]
    {d R : ZFSet.{u}} (hdM : d ∈ M) (hRM : R ∈ M) (hdFin : IsFiniteIn M d) :
    IsFiniteIn M (d \ R) :=
  isFiniteIn_of_subset (TransitiveModel.sdiff_mem hdM hRM) hdM
    (fun _ hx => (ZFSet.mem_sdiff.mp hx).1) hdFin

/-- Helper: given a pairwise-disjoint family indexed by an infinite set `K`, and a finite set
`T`, some `γ ∈ K` has `F(γ) ∩ T = ∅`. -/
private theorem b3_exists_disjoint_of_finite {M : Set ZFSet.{u}} [TransitiveModel M]
    {K T : ZFSet.{u}} (hKM : K ∈ M) (hTM : T ∈ M) (hTFin : IsFiniteIn M T)
    (hKInf : ¬ IsFiniteIn M K) {F : ZFSet.{u} → ZFSet.{u}}
    (hDisj : ∀ γ₁ ∈ K, ∀ γ₂ ∈ K, γ₁ ≠ γ₂ → F γ₁ ∩ F γ₂ = ∅)
    (hHitDef : ∃ hit ∈ M, ZFSet.IsFunc (ZFSet.sep (fun γ => ∃ x ∈ T, x ∈ F γ) K) T hit ∧
      ∀ γ x, ZFSet.pair γ x ∈ hit → x ∈ F γ) :
    ∃ γ ∈ K, ∀ x ∈ F γ, x ∉ T := by
  by_contra hAll; push Not at hAll
  obtain ⟨hit, hHitM, hHitFunc, hHitSpec⟩ := hHitDef
  have hSepEq : ZFSet.sep (fun γ => ∃ x ∈ T, x ∈ F γ) K = K := by
    ext γ; rw [ZFSet.mem_sep]
    exact ⟨And.left, fun hγ => let ⟨x, hxF, hxT⟩ := hAll γ hγ; ⟨hγ, x, hxT, hxF⟩⟩
  rw [hSepEq] at hHitFunc
  have hHitInj : IsInjection K T hit := by
    refine ⟨hHitFunc, fun γ₁ hγ₁ γ₂ hγ₂ x hx h1 h2 => ?_⟩
    by_contra hne
    have h1x := hHitSpec γ₁ x h1
    have h2x := hHitSpec γ₂ x h2
    have hxIn : x ∈ F γ₁ ∩ F γ₂ := ZFSet.mem_inter.mpr ⟨h1x, h2x⟩
    rw [hDisj γ₁ hγ₁ γ₂ hγ₂ hne] at hxIn
    exact ZFSet.notMem_empty x hxIn
  obtain ⟨n, e, heM, heBij⟩ := hTFin
  have hnM : zfNat.{u} n ∈ M :=
    TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega n)
  have hKToN : HasInjectionIn M K (zfNat.{u} n) :=
    hasInjectionIn_trans hKM hTM hnM ⟨hit, hHitM, hHitInj⟩
      (let ⟨g, hgM, hgInj, _⟩ := hasBijectionIn_symm hnM hTM ⟨e, heM, heBij⟩; ⟨g, hgM, hgInj⟩)
  exact hKInf (isFiniteIn_of_hasInjectionIn_zfNat hKM hKToN)

/-- Helper for `cohenPoset_preserves_clubGuessingStarIn`: `D_ok ∈ M`. -/
private theorem b3_cohen_clubStar_dok_mem {M : Set ZFSet.{u}} [TransitiveModel M]
    (poset : ForcingPoset M) {L F : ZFSet.{u}} (hLM : L ∈ M)
    (hLLad : ∀ α ∈ aleph1In M, IsLimitOrdinal α → IsLadder α (apply L α))
    (hFM : F ∈ M) :
    ZFSet.sep (fun r =>
      ∃ C ∈ clubsIn M, ∀ α ∈ C, IsLimitOrdinal α ∧
        ∀ β ∈ α, ∀ t ∈ poset.P, poset.Le t r →
          ∃ u ∈ poset.P, poset.Le u t ∧ ∃ n ∈ ZFSet.omega,
            β ∈ apply (apply L α) n ∧
            ∃ q ∈ apply F (apply (apply L α) n), poset.Le u q) poset.P ∈ M := by
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hClubsM : clubsIn M ∈ M := clubsIn_mem
  -- Express `∃ n ∈ ω, ∃ ξ ∈ ω₁, ξ = apply (apply L α) n ∧ β ∈ ξ ∧ ∃ q ∈ apply F ξ, u ≤ q`.
  have hAppDef : Definable3 M (fun f x y => y = apply f x) := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        (∀ z ∈ ρ 2, ∃ y ∈ ran (ρ 0), ZFSet.pair (ρ 1) y ∈ ρ 0 ∧ z ∈ y) ∧
        (∀ y ∈ ran (ρ 0), ZFSet.pair (ρ 1) y ∈ ρ 0 → ∀ z ∈ y, z ∈ ρ 2)) :=
      (PureDelta0.ball 2 (PureDelta0.bex_ran 1
        ((PureDelta0.pair_mem 3 0 2).and (PureDelta0.mem 1 0)))).and
      (PureDelta0.ball_ran 0 ((PureDelta0.pair_mem 2 0 1).imp
        (PureDelta0.ball 0 (PureDelta0.mem 0 4))))
    exact (hRaw.toDefinable3 (M := M) [] (fun _ h => nomatch h)).of_iff fun ρ _ => by
      simp only [envCons_zero, envCons_succ]
      constructor
      · rintro ⟨h1, h2⟩; ext z; rw [apply, ZFSet.mem_sUnion]; constructor
        · intro hz; obtain ⟨y, hyr, hxy, hzy⟩ := h1 z hz
          exact ⟨y, ZFSet.mem_sep.mpr ⟨hyr, hxy⟩, hzy⟩
        · rintro ⟨y, hys, hzy⟩
          exact h2 y (ZFSet.mem_sep.mp hys).1 (ZFSet.mem_sep.mp hys).2 z hzy
      · intro heq; rw [heq]; refine ⟨fun z hz => ?_, fun y hyr hxy z hzy => ?_⟩
        · obtain ⟨y, hys, hzy⟩ := ZFSet.mem_sUnion.mp hz
          exact ⟨y, (ZFSet.mem_sep.mp hys).1, (ZFSet.mem_sep.mp hys).2, hzy⟩
        · exact ZFSet.mem_sUnion.mpr ⟨y, ZFSet.mem_sep.mpr ⟨hyr, hxy⟩, hzy⟩
  have hIsLim : Definable1 M (fun α => IsLimitOrdinal α) :=
    ((Delta0Pred.isOrdinal hTrans hNe 0).and
      ((Delta0Pred.isEmpty hTrans hNe 0).not.and
        (Delta0Pred.ball hTrans 0 (Delta0Pred.bex hTrans 1
          (Delta0Pred.isSucc hTrans hNe 1 0))))).toDefinable.of_iff fun ρ _ => by
      unfold IsLimitOrdinal; simp only [envCons_zero, envCons_succ]
      refine and_congr_right fun hOrd => and_congr_right fun _ =>
        forall_congr' fun β => imp_congr_right fun _ => ?_
      exact ⟨fun ⟨γ, hγ, hE⟩ => hE ▸ hγ, fun h => ⟨insert β β, h, rfl⟩⟩
  -- Build `Definable1 M` for `D_ok` membership!
  have hInnerN : DefinablePred M (fun ρ =>
      -- 0=u, 1=t, 2=β, 3=α, 4=C, 5=r
      ∃ n ∈ ZFSet.omega, ∃ lα ∈ M, lα = apply L (ρ 3) ∧
        ∃ ξ ∈ aleph1In M, ξ = apply lα n ∧ ρ 2 ∈ ξ ∧
          ∃ S ∈ M, S = apply F ξ ∧ ∃ q ∈ S, poset.Le (ρ 0) q) := by
    -- env inside `∃ n ∈ ω, ∃ lα, ∃ ξ ∈ ω₁, ∃ S, ∃ q ∈ S`:
    -- at q: 0=q, 1=S, 2=ξ, 3=lα, 4=n, 5=u, 6=t, 7=β, 8=α, 9=C, 10=r
    have hQ : DefinablePred M (fun ρ =>
        ∃ q ∈ ρ 0, poset.Le (ρ 4) q) :=
      DefinablePred.bex hTrans 0 (poset.delta0_le 5 0).toDefinable
    have hS : DefinablePred M (fun ρ =>
        ∃ S ∈ M, S = apply F (ρ 0) ∧ ∃ q ∈ S, poset.Le (ρ 3) q) :=
      DefinablePred.ex
        (((hAppDef.reindex (fun | 0 => 0 | 1 => 2 | 2 => 1 | n => n)).spec hFM).and hQ)
    have hXi : DefinablePred M (fun ρ =>
        ∃ ξ ∈ aleph1In M, ξ = apply (ρ 0) (ρ 1) ∧ ρ 4 ∈ ξ ∧
          ∃ S ∈ M, S = apply F ξ ∧ ∃ q ∈ S, poset.Le (ρ 2) q) :=
      DefinablePred.bex_const hTrans h1M
        ((hAppDef.reindex (fun | 0 => 1 | 1 => 2 | 2 => 0 | n => n)).and
          ((Delta0Pred.mem hNe 5 0).toDefinable.and hS))
    have hLα : DefinablePred M (fun ρ =>
        ∃ lα ∈ M, lα = apply L (ρ 4) ∧
          ∃ ξ ∈ aleph1In M, ξ = apply lα (ρ 0) ∧ ρ 3 ∈ ξ ∧
            ∃ S ∈ M, S = apply F ξ ∧ ∃ q ∈ S, poset.Le (ρ 1) q) :=
      DefinablePred.ex
        (((hAppDef.reindex (fun | 0 => 0 | 1 => 6 | 2 => 1 | n => n)).spec hLM).and hXi)
    exact DefinablePred.bex_const hTrans hW hLα
  have hU : DefinablePred M (fun ρ =>
      ∃ u ∈ poset.P, poset.Le u (ρ 0) ∧
        ∃ n ∈ ZFSet.omega, ∃ lα ∈ M, lα = apply L (ρ 2) ∧
          ∃ ξ ∈ aleph1In M, ξ = apply lα n ∧ ρ 1 ∈ ξ ∧
            ∃ S ∈ M, S = apply F ξ ∧ ∃ q ∈ S, poset.Le u q) :=
    DefinablePred.bex_const hTrans poset.P_mem ((poset.delta0_le 0 1).toDefinable.and hInnerN)
  have hT : DefinablePred M (fun ρ =>
      ∀ t ∈ poset.P, poset.Le t (ρ 3) →
        ∃ u ∈ poset.P, poset.Le u t ∧
          ∃ n ∈ ZFSet.omega, ∃ lα ∈ M, lα = apply L (ρ 1) ∧
            ∃ ξ ∈ aleph1In M, ξ = apply lα n ∧ ρ 0 ∈ ξ ∧
              ∃ S ∈ M, S = apply F ξ ∧ ∃ q ∈ S, poset.Le u q) :=
    DefinablePred.ball_const hTrans poset.P_mem ((poset.delta0_le 0 4).toDefinable.imp hU)
  have hD1 : Definable1 M (fun r =>
      ∃ C ∈ clubsIn M, ∀ α ∈ C, IsLimitOrdinal α ∧
        ∀ β ∈ α, ∀ t ∈ poset.P, poset.Le t r →
          ∃ u ∈ poset.P, poset.Le u t ∧
            ∃ n ∈ ZFSet.omega, ∃ lα ∈ M, lα = apply L α ∧
              ∃ ξ ∈ aleph1In M, ξ = apply lα n ∧ β ∈ ξ ∧
                ∃ S ∈ M, S = apply F ξ ∧ ∃ q ∈ S, poset.Le u q) :=
    DefinablePred.bex_const hTrans hClubsM
      (DefinablePred.ball hTrans 0
        ((hIsLim.reindex (fun | 0 => 0 | n => n)).and (DefinablePred.ball hTrans 0 hT)))
  exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
    refine exists_congr fun C => and_congr_right fun hC =>
      forall_congr' fun α => imp_congr_right fun hαC => and_congr_right fun hLim =>
      forall_congr' fun β => imp_congr_right fun _ =>
      forall_congr' fun t => imp_congr_right fun _ => imp_congr_right fun _ =>
      exists_congr fun u => and_congr_right fun _ => and_congr_right fun _ =>
      exists_congr fun n => and_congr_right fun hn => ?_
    have hα1 : α ∈ aleph1In M := (mem_clubsIn.mp hC).2.1 hαC
    have hαM : α ∈ M := hTrans h1M hα1
    have hLad := hLLad α hα1 hLim
    have hξ1 : apply (apply L α) n ∈ aleph1In M :=
      isOrdinal_aleph1In.isTransitive _ hα1 (apply_mem_codomain hLad.2.1 hn)
    constructor
    · rintro ⟨_, _, rfl, _, _, rfl, hβξ, _, _, rfl, q, hq, huq⟩
      exact ⟨hβξ, q, hq, huq⟩
    · rintro ⟨hβξ, q, hq, huq⟩
      exact ⟨apply L α, apply_mem hLM hαM, rfl, apply (apply L α) n, hξ1, rfl, hβξ,
        apply F (apply (apply L α) n), apply_mem hFM (hTrans h1M hξ1), rfl, q, hq, huq⟩)
    poset.P_mem

/-- Helper for `cohenPoset_preserves_clubGuessingStarIn`: construct selection function `sel`. -/
private theorem b3_cohen_clubStar_sel {M : Set ZFSet.{u}} [TransitiveModel M]
    (poset : ForcingPoset M) {F p : ZFSet.{u}} (hFM : F ∈ M)
    (hFFunc : ZFSet.IsFunc (aleph1In M) (antichainsIn M poset) F) (hpM : p ∈ M)
    (hStep : ∀ γ ∈ aleph1In M, ∃ pr ∈ ZFSet.prod poset.P (aleph1In M),
      ∃ r ∈ poset.P, ∃ ξ ∈ aleph1In M, pr = ZFSet.pair r ξ ∧
        poset.Le r p ∧ γ ∈ ξ ∧ ∃ q ∈ apply F ξ, poset.Le r q) :
    ∃ sel ∈ M, ZFSet.IsFunc (aleph1In M) (ZFSet.prod poset.P (aleph1In M)) sel ∧
      ∀ γ ∈ aleph1In M, ∀ r ∈ poset.P, ∀ ξ ∈ aleph1In M,
        ZFSet.pair γ (ZFSet.pair r ξ) ∈ sel →
        poset.Le r p ∧ γ ∈ ξ ∧ ∃ q ∈ apply F ξ, poset.Le r q := by
  have h1M : aleph1In M ∈ M := aleph1In_mem
  let P1 := ZFSet.prod poset.P (aleph1In M)
  have hP1M : P1 ∈ M := TransitiveModel.prod_mem poset.P_mem h1M
  obtain ⟨δ, hδM, hδOrd, eWO, heWOM, heWOBij⟩ := exists_hasBijectionIn_ordinal (M := M) hP1M
  -- Define `GoodPair γ pr`: `pr = (r, ξ)` satisfies `r ≤ p`, `γ ∈ ξ`, `∃ q ∈ F(ξ), r ≤ q`.
  let Good := ZFSet.sep (fun z =>
      ∃ γ ∈ aleph1In M, ∃ pr ∈ P1, z = ZFSet.pair γ pr ∧
        ∃ r ∈ poset.P, ∃ ξ ∈ aleph1In M, pr = ZFSet.pair r ξ ∧
          poset.Le r p ∧ γ ∈ ξ ∧ ∃ S ∈ ran F, ZFSet.pair ξ S ∈ F ∧ ∃ q ∈ S, poset.Le r q)
    (ZFSet.prod (aleph1In M) P1)
  have hGoodM : Good ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ γ ∈ ρ 1, ∃ pr ∈ ρ 2, ρ 0 = ZFSet.pair γ pr ∧
          ∃ r ∈ ρ 3, ∃ ξ ∈ ρ 1, pr = ZFSet.pair r ξ ∧
            ZFSet.pair r (ρ 4) ∈ ρ 5 ∧ γ ∈ ξ ∧
            ∃ S ∈ ran (ρ 6), ZFSet.pair ξ S ∈ ρ 6 ∧ ∃ q ∈ S, ZFSet.pair r q ∈ ρ 5) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex 5 (PureDelta0.bex 4 ((PureDelta0.isPair 1 0 2).and
          ((PureDelta0.pair_mem 1 8 9).and ((PureDelta0.mem 3 0).and
            (PureDelta0.bex_ran 10 ((PureDelta0.pair_mem 1 0 11).and
              (PureDelta0.bex 0 (PureDelta0.pair_mem 3 0 11)))))))))))
    have hD1 := hRaw.toDefinable1 (M := M)
      [aleph1In M, P1, poset.P, p, poset.le, F] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl | rfl
        · exact h1M
        · exact hP1M
        · exact poset.P_mem
        · exact hpM
        · exact poset.le_mem
        · exact hFM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ, ForcingPoset.Le])
      (TransitiveModel.prod_mem h1M hP1M)
  -- Pick for each `γ ∈ ω₁` the `δ`-least `i ∈ δ` with `(γ, eWO(i)) ∈ Good`!
  let sel := ZFSet.sep (fun z =>
      ∃ γ ∈ aleph1In M, ∃ pr ∈ P1, z = ZFSet.pair γ pr ∧
        ∃ i ∈ δ, ZFSet.pair i pr ∈ eWO ∧ ZFSet.pair γ pr ∈ Good ∧
          ∀ j ∈ i, ∀ pr' ∈ P1, ZFSet.pair j pr' ∈ eWO → ZFSet.pair γ pr' ∉ Good)
    (ZFSet.prod (aleph1In M) P1)
  have hSelM : sel ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ γ ∈ ρ 1, ∃ pr ∈ ρ 2, ρ 0 = ZFSet.pair γ pr ∧
          ∃ i ∈ ρ 3, ZFSet.pair i pr ∈ ρ 4 ∧ ZFSet.pair γ pr ∈ ρ 5 ∧
            ∀ j ∈ i, ∀ pr' ∈ ρ 2, ZFSet.pair j pr' ∈ ρ 4 → ZFSet.pair γ pr' ∉ ρ 5) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex 5 ((PureDelta0.pair_mem 0 1 7).and ((PureDelta0.pair_mem 2 1 8).and
          (PureDelta0.ball 0 (PureDelta0.ball 6
            ((PureDelta0.pair_mem 1 0 9).imp (PureDelta0.pair_mem 4 0 10).not))))))))
    have hD1 := hRaw.toDefinable1 (M := M)
      [aleph1In M, P1, δ, eWO, Good] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl
        · exact h1M
        · exact hP1M
        · exact hδM
        · exact heWOM
        · exact hGoodM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.prod_mem h1M hP1M)
  have hSelFunc : ZFSet.IsFunc (aleph1In M) P1 sel := by
    refine ⟨ZFSet.sep_subset, fun γ hγ => ?_⟩
    obtain ⟨pr₀, hpr₀, r₀, hr₀P, ξ₀, hξ₀1, hpr₀Eq, hr₀p, hγξ₀, q₀, hq₀F, hr₀q₀⟩ := hStep γ hγ
    have hFapp := pair_apply_mem (isFunction_of_isFunc hFFunc)
      ((dom_eq_of_isFunc hFFunc).symm ▸ hξ₀1)
    have hGood0 : ZFSet.pair γ pr₀ ∈ Good := ZFSet.mem_sep.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨hγ, hpr₀⟩, γ, hγ, pr₀, hpr₀, rfl, r₀, hr₀P, ξ₀, hξ₀1, hpr₀Eq,
        hr₀p, hγξ₀, apply F ξ₀, mem_ran.mpr ⟨ξ₀, hFapp⟩, hFapp, q₀, hq₀F, hr₀q₀⟩
    obtain ⟨i₀, hi₀δ, hi₀pr₀⟩ := heWOBij.2.2 pr₀ hpr₀
    let S : Set Ordinal.{u} :=
      { rk | ∃ i ∈ δ, rk = i.rank ∧ ∃ pr ∈ P1, ZFSet.pair i pr ∈ eWO ∧ ZFSet.pair γ pr ∈ Good }
    obtain ⟨i, hiδ, hirk, pr, hprP1, hipr, hγpr⟩ :=
      WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S
        ⟨i₀.rank, i₀, hi₀δ, rfl, pr₀, hpr₀, hi₀pr₀, hGood0⟩
    have hMin : ∀ j ∈ i, ∀ pr' ∈ P1, ZFSet.pair j pr' ∈ eWO → ZFSet.pair γ pr' ∉ Good :=
      fun j hj pr' hpr' hjpr' hγpr' =>
        WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) S
          ⟨j, hδOrd.isTransitive _ hiδ hj, rfl, pr', hpr', hjpr', hγpr'⟩
          (hirk ▸ ZFSet.rank_lt_of_mem hj)
    refine ⟨pr, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hγ, hprP1⟩, γ, hγ, pr, hprP1, rfl,
      i, hiδ, hipr, hγpr, hMin⟩, fun pr' hpr' => ?_⟩
    obtain ⟨_, _, _, _, hpr'P1, hp, i', hi'δ, hi'pr', hγpr', hMin'⟩ := ZFSet.mem_sep.mp hpr'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    rcases ZFSet.IsOrdinal.mem_trichotomous (hδOrd.mem hi'δ) (hδOrd.mem hiδ) with hlt | heq | hgt
    · exact (hMin i' hlt pr' hpr'P1 hi'pr' hγpr').elim
    · exact (isFunction_of_isFunc heWOBij.1.1).2 i pr' pr (heq ▸ hi'pr') hipr
    · exact (hMin' i hgt pr hprP1 hipr hγpr).elim
  refine ⟨sel, hSelM, hSelFunc, fun γ _ r _ ξ _ hγpr => ?_⟩
  obtain ⟨_, _, _, _, _, hp, _, _, _, hGoodγ, _⟩ := ZFSet.mem_sep.mp hγpr
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
  obtain ⟨_, _, _, _, _, hp2, r', _, ξ', _, hEq, hrp, hγξ, S, _, hFS, q, hqS, hrq⟩ :=
    ZFSet.mem_sep.mp hGoodγ
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
  have hSApp : S = apply F ξ := (apply_eq_of_mem (isFunction_of_isFunc hFFunc) hFS).symm
  exact ⟨hrp, hγξ, q, hSApp ▸ hqS, hrq⟩

/-- Helper for `cohenPoset_preserves_clubGuessingStarIn`: project `sel` to `pMap` and `ξMap`. -/
private theorem b3_cohen_clubStar_extract_maps {M : Set ZFSet.{u}} [TransitiveModel M]
    (poset : ForcingPoset M) {F p sel : ZFSet.{u}}
    (hSelM : sel ∈ M)
    (hSelFunc : ZFSet.IsFunc (aleph1In M) (ZFSet.prod poset.P (aleph1In M)) sel)
    (hSelSpec : ∀ γ ∈ aleph1In M, ∀ r ∈ poset.P, ∀ ξ ∈ aleph1In M,
      ZFSet.pair γ (ZFSet.pair r ξ) ∈ sel →
      poset.Le r p ∧ γ ∈ ξ ∧ ∃ q ∈ apply F ξ, poset.Le r q) :
    ∃ pMap ∈ M, ∃ ξMap ∈ M,
      ZFSet.IsFunc (aleph1In M) poset.P pMap ∧
      ZFSet.IsFunc (aleph1In M) (aleph1In M) ξMap ∧
      ∀ γ ∈ aleph1In M,
        poset.Le (apply pMap γ) p ∧ γ ∈ apply ξMap γ ∧
        ∃ q ∈ apply F (apply ξMap γ), poset.Le (apply pMap γ) q := by
  have h1M : aleph1In M ∈ M := aleph1In_mem
  let P1 := ZFSet.prod poset.P (aleph1In M)
  have hP1M : P1 ∈ M := TransitiveModel.prod_mem poset.P_mem h1M
  let pMap := ZFSet.sep (fun z => ∃ γ ∈ aleph1In M, ∃ r ∈ poset.P, z = ZFSet.pair γ r ∧
      ∃ ξ ∈ aleph1In M, ZFSet.pair γ (ZFSet.pair r ξ) ∈ sel)
    (ZFSet.prod (aleph1In M) poset.P)
  let ξMap := ZFSet.sep (fun z => ∃ γ ∈ aleph1In M, ∃ ξ ∈ aleph1In M,
      z = ZFSet.pair γ ξ ∧ ∃ r ∈ poset.P, ZFSet.pair γ (ZFSet.pair r ξ) ∈ sel)
    (ZFSet.prod (aleph1In M) (aleph1In M))
  have hpMapM : pMap ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ γ ∈ ρ 1, ∃ r ∈ ρ 2, ρ 0 = ZFSet.pair γ r ∧
          ∃ ξ ∈ ρ 1, ∃ pr ∈ ρ 3, pr = ZFSet.pair r ξ ∧ ZFSet.pair γ pr ∈ ρ 4) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex 3 (PureDelta0.bex 6 ((PureDelta0.isPair 2 1 0).and
          (PureDelta0.pair_mem 3 0 8))))))
    have hD1 := hRaw.toDefinable1 (M := M)
      [aleph1In M, poset.P, P1, sel] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl
        · exact h1M
        · exact poset.P_mem
        · exact hP1M
        · exact hSelM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]
      refine exists_congr fun γ => and_congr_right fun _ =>
        exists_congr fun r => and_congr_right fun hr => and_congr_right fun _ =>
        exists_congr fun ξ => and_congr_right fun hξ =>
        ⟨fun ⟨_, _, hEq, hM⟩ => hEq ▸ hM, fun hM =>
          ⟨ZFSet.pair r ξ, ZFSet.pair_mem_prod.mpr ⟨hr, hξ⟩, rfl, hM⟩⟩)
      (TransitiveModel.prod_mem h1M poset.P_mem)
  have hξMapM : ξMap ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ γ ∈ ρ 1, ∃ ξ ∈ ρ 1, ρ 0 = ZFSet.pair γ ξ ∧
          ∃ r ∈ ρ 2, ∃ pr ∈ ρ 3, pr = ZFSet.pair r ξ ∧ ZFSet.pair γ pr ∈ ρ 4) :=
      PureDelta0.bex 1 (PureDelta0.bex 2 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex 4 (PureDelta0.bex 6 ((PureDelta0.isPair 1 2 0).and
          (PureDelta0.pair_mem 3 0 8))))))
    have hD1 := hRaw.toDefinable1 (M := M)
      [aleph1In M, poset.P, P1, sel] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl
        · exact h1M
        · exact poset.P_mem
        · exact hP1M
        · exact hSelM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]
      refine exists_congr fun γ => and_congr_right fun _ =>
        exists_congr fun ξ => and_congr_right fun hξ => and_congr_right fun _ =>
        exists_congr fun r => and_congr_right fun hr =>
        ⟨fun ⟨_, _, hEq, hM⟩ => hEq ▸ hM, fun hM =>
          ⟨ZFSet.pair r ξ, ZFSet.pair_mem_prod.mpr ⟨hr, hξ⟩, rfl, hM⟩⟩)
      (TransitiveModel.prod_mem h1M h1M)
  have hpMapFunc : ZFSet.IsFunc (aleph1In M) poset.P pMap := by
    refine ⟨ZFSet.sep_subset, fun γ hγ => ?_⟩
    obtain ⟨pr, hγpr, hU⟩ := hSelFunc.2 γ hγ
    obtain ⟨r, hrP, ξ, hξ1, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.pair_mem_prod.mp (hSelFunc.1 hγpr)).2
    refine ⟨r, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hγ, hrP⟩, γ, hγ, r, hrP, rfl,
      ξ, hξ1, hγpr⟩, fun r' hr' => ?_⟩
    obtain ⟨_, _, _, _, _, hpq, ξ', _, hγpr'⟩ := ZFSet.mem_sep.mp hr'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq
    exact (ZFSet.pair_inj.mp (hU _ hγpr')).1
  have hξMapFunc : ZFSet.IsFunc (aleph1In M) (aleph1In M) ξMap := by
    refine ⟨ZFSet.sep_subset, fun γ hγ => ?_⟩
    obtain ⟨pr, hγpr, hU⟩ := hSelFunc.2 γ hγ
    obtain ⟨r, hrP, ξ, hξ1, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.pair_mem_prod.mp (hSelFunc.1 hγpr)).2
    refine ⟨ξ, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hγ, hξ1⟩, γ, hγ, ξ, hξ1, rfl,
      r, hrP, hγpr⟩, fun ξ' hξ' => ?_⟩
    obtain ⟨_, _, _, _, _, hpq, r', _, hγpr'⟩ := ZFSet.mem_sep.mp hξ'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq
    exact (ZFSet.pair_inj.mp (hU _ hγpr')).2
  refine ⟨pMap, hpMapM, ξMap, hξMapM, hpMapFunc, hξMapFunc, fun γ hγ => ?_⟩
  obtain ⟨pr, hγpr, _⟩ := hSelFunc.2 γ hγ
  obtain ⟨r, hrP, ξ, hξ1, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.pair_mem_prod.mp (hSelFunc.1 hγpr)).2
  have hp1 : apply pMap γ = r := apply_eq_of_mem (isFunction_of_isFunc hpMapFunc)
    (ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hγ, hrP⟩, γ, hγ, r, hrP, rfl, ξ, hξ1, hγpr⟩)
  have hξ2 : apply ξMap γ = ξ := apply_eq_of_mem (isFunction_of_isFunc hξMapFunc)
    (ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hγ, hξ1⟩, γ, hγ, ξ, hξ1, rfl, r, hrP, hγpr⟩)
  rw [hp1, hξ2]; exact hSelSpec γ hγ r hrP ξ hξ1 hγpr

/-- Helper for `cohenPoset_preserves_clubGuessingStarIn`: thin to `B₀`, `pOf`, `domOf`. -/
private theorem b3_cohen_clubStar_build_domOf {M : Set ZFSet.{u}} [TransitiveModel M]
    {κ F p pMap ξMap : ZFSet.{u}} (hκM : κ ∈ M)
    (hpMapM : pMap ∈ M) (hξMapM : ξMap ∈ M)
    (hpMapFunc : ZFSet.IsFunc (aleph1In M) (cohenPoset M κ hκM).P pMap)
    (hξMapFunc : ZFSet.IsFunc (aleph1In M) (aleph1In M) ξMap)
    (hPickSpec : ∀ γ ∈ aleph1In M,
      (cohenPoset M κ hκM).Le (apply pMap γ) p ∧ γ ∈ apply ξMap γ ∧
      ∃ q ∈ apply F (apply ξMap γ), (cohenPoset M κ hκM).Le (apply pMap γ) q) :
    let poset := cohenPoset M κ hκM
    ∃ B₀ ∈ M, B₀ ⊆ aleph1In M ∧ ¬ IsCountableIn M B₀ ∧
      ∃ pOf ∈ M, ZFSet.IsFunc B₀ poset.P pOf ∧
        (∀ ξ ∈ B₀, poset.Le (apply pOf ξ) p ∧ ∃ q ∈ apply F ξ, poset.Le (apply pOf ξ) q) ∧
        ∃ domOf ∈ M,
          ZFSet.IsFunc B₀ (nsvFinSubsetsIn M (ZFSet.prod κ ZFSet.omega)) domOf ∧
          ∀ ξ ∈ B₀, apply domOf ξ = dom (apply pOf ξ) := by
  let poset := cohenPoset M κ hκM
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hκWM : ZFSet.prod κ ZFSet.omega ∈ M := TransitiveModel.prod_mem hκM hW
  let B₀ := ran ξMap
  have hB₀M : B₀ ∈ M := ran_mem hξMapM
  have hB₀Sub : B₀ ⊆ aleph1In M := fun ξ hξ => by
    obtain ⟨γ, hγξ⟩ := mem_ran.mp hξ
    exact (ZFSet.pair_mem_prod.mp (hξMapFunc.1 hγξ)).2
  have hB₀Unc : ¬ IsCountableIn M B₀ := by
    intro hCnt
    obtain ⟨δ₀, hδ₀1, hδ₀B⟩ := exists_bound_of_isCountableIn_aleph1 hB₀M hB₀Sub hCnt
    have hξIn : apply ξMap δ₀ ∈ B₀ := mem_ran.mpr ⟨δ₀,
      pair_apply_mem (isFunction_of_isFunc hξMapFunc)
      ((dom_eq_of_isFunc hξMapFunc).symm ▸ hδ₀1)⟩
    exact ZFSet.mem_asymm (hPickSpec δ₀ hδ₀1).2.1 (hδ₀B _ hξIn)
  -- Map each `ξ ∈ B₀` to the least `γ ∈ ω₁` with `ξMap(γ) = ξ`, then take `dom(pMap(γ))`.
  let invξ := ZFSet.sep (fun z => ∃ ξ ∈ B₀, ∃ γ ∈ aleph1In M, z = ZFSet.pair ξ γ ∧
      ZFSet.pair γ ξ ∈ ξMap ∧ ∀ γ' ∈ γ, ZFSet.pair γ' ξ ∉ ξMap)
    (ZFSet.prod B₀ (aleph1In M))
  have hInvM : invξ ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ ξ ∈ ρ 1, ∃ γ ∈ ρ 2, ρ 0 = ZFSet.pair ξ γ ∧
          ZFSet.pair γ ξ ∈ ρ 3 ∧ ∀ γ' ∈ γ, ZFSet.pair γ' ξ ∉ ρ 3) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        ((PureDelta0.pair_mem 0 1 5).and (PureDelta0.ball 0 (PureDelta0.pair_mem 0 2 6).not))))
    have hD1 := hRaw.toDefinable1 (M := M) [B₀, aleph1In M, ξMap] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem hB₀M h1M)
  have hInvFunc : ZFSet.IsFunc B₀ (aleph1In M) invξ := by
    refine ⟨ZFSet.sep_subset, fun ξ hξ => ?_⟩
    obtain ⟨γ₀, hγ₀ξ⟩ := mem_ran.mp hξ
    have hγ₀1 := (ZFSet.pair_mem_prod.mp (hξMapFunc.1 hγ₀ξ)).1
    let S : Set Ordinal.{u} :=
      { rk | ∃ γ ∈ aleph1In M, rk = γ.rank ∧ ZFSet.pair γ ξ ∈ ξMap }
    obtain ⟨γ, hγ1, hγrk, hγξ⟩ := WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S
      ⟨γ₀.rank, γ₀, hγ₀1, rfl, hγ₀ξ⟩
    have hMin : ∀ γ' ∈ γ, ZFSet.pair γ' ξ ∉ ξMap := fun γ' hγ' hγ'ξ =>
      WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) S
        ⟨γ', isOrdinal_aleph1In.isTransitive _ hγ1 hγ', rfl, hγ'ξ⟩
        (hγrk ▸ ZFSet.rank_lt_of_mem hγ')
    refine ⟨γ, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, hγ1⟩, ξ, hξ, γ, hγ1, rfl,
      hγξ, hMin⟩, fun γ' hγ' => ?_⟩
    obtain ⟨_, _, _, _, hγ'1, hp, hγ'ξ, hMin'⟩ := ZFSet.mem_sep.mp hγ'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph1In.mem hγ'1)
        (isOrdinal_aleph1In.mem hγ1) with hlt | heq | hgt
    · exact (hMin γ' hlt hγ'ξ).elim
    · exact heq
    · exact (hMin' γ hgt hγξ).elim
  -- Now `pOf : B₀ → poset.P` sends `ξ ∈ B₀` to `pMap(invξ(ξ))`, and `domOf : B₀ → Fin(κ × ω)`.
  let pOf := compFunc B₀ (aleph1In M) poset.P invξ pMap
  have hpOfM : pOf ∈ M := compFunc_mem hB₀M h1M poset.P_mem hInvM hpMapM
  have hpOfFunc : ZFSet.IsFunc B₀ poset.P pOf := isFunc_compFunc hInvFunc hpMapFunc
  have hpOfSpec : ∀ ξ ∈ B₀, poset.Le (apply pOf ξ) p ∧
      ∃ q ∈ apply F ξ, poset.Le (apply pOf ξ) q := by
    intro ξ hξ
    have hγ1 : apply invξ ξ ∈ aleph1In M := apply_mem_codomain hInvFunc hξ
    have hγPair := pair_apply_mem (isFunction_of_isFunc hInvFunc)
      ((dom_eq_of_isFunc hInvFunc).symm ▸ hξ)
    have hξEq : apply ξMap (apply invξ ξ) = ξ := by
      obtain ⟨_, _, _, _, _, hp, hγξ, _⟩ := ZFSet.mem_sep.mp hγPair
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      exact apply_eq_of_mem (isFunction_of_isFunc hξMapFunc) hγξ
    have hAppEq : apply pOf ξ = apply pMap (apply invξ ξ) := by
      have hpPair : ZFSet.pair ξ (apply pMap (apply invξ ξ)) ∈ pOf :=
        pair_mem_compFunc.mpr ⟨hξ, apply_mem_codomain hpMapFunc hγ1, apply invξ ξ, hγ1, hγPair,
          pair_apply_mem (isFunction_of_isFunc hpMapFunc)
            ((dom_eq_of_isFunc hpMapFunc).symm ▸ hγ1)⟩
      exact apply_eq_of_mem (isFunction_of_isFunc hpOfFunc) hpPair
    rw [hAppEq]
    have hSp := hPickSpec (apply invξ ξ) hγ1
    rw [hξEq] at hSp
    exact ⟨hSp.1, hSp.2.2⟩
  let domOf := ZFSet.sep (fun z => ∃ ξ ∈ B₀, ∃ d ∈ nsvFinSubsetsIn M (ZFSet.prod κ ZFSet.omega),
      z = ZFSet.pair ξ d ∧ ∃ q ∈ poset.P, ZFSet.pair ξ q ∈ pOf ∧
        (∀ x ∈ d, x ∈ dom q) ∧ ∀ x ∈ dom q, x ∈ d)
    (ZFSet.prod B₀ (nsvFinSubsetsIn M (ZFSet.prod κ ZFSet.omega)))
  have hDomOfM : domOf ∈ M := by
    have hFinM := nsvFinSubsetsIn_mem (M := M) hκWM
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ ξ ∈ ρ 1, ∃ d ∈ ρ 2, ρ 0 = ZFSet.pair ξ d ∧
          ∃ q ∈ ρ 3, ZFSet.pair ξ q ∈ ρ 4 ∧
            (∀ x ∈ d, x ∈ dom q) ∧ ∀ x ∈ dom q, x ∈ d) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex 5 ((PureDelta0.pair_mem 2 0 7).and
          ((PureDelta0.ball 1 (PureDelta0.mem_dom 0 1)).and
            (PureDelta0.ball_dom 0 (PureDelta0.mem 0 2)))))))
    have hD1 := hRaw.toDefinable1 (M := M)
      [B₀, nsvFinSubsetsIn M (ZFSet.prod κ ZFSet.omega), poset.P, pOf] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl
        · exact hB₀M
        · exact hFinM
        · exact poset.P_mem
        · exact hpOfM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem hB₀M hFinM)
  have hDomOfFunc : ZFSet.IsFunc B₀ (nsvFinSubsetsIn M (ZFSet.prod κ ZFSet.omega)) domOf := by
    refine ⟨ZFSet.sep_subset, fun ξ hξ => ?_⟩
    have hqP : apply pOf ξ ∈ poset.P := apply_mem_codomain hpOfFunc hξ
    have hqPair :=
      pair_apply_mem (isFunction_of_isFunc hpOfFunc) ((dom_eq_of_isFunc hpOfFunc).symm ▸ hξ)
    obtain ⟨hqM, hqSub, _, hqFin⟩ := (mem_cohenPoset_P hκM).mp hqP
    have hDomSub : dom (apply pOf ξ) ⊆ ZFSet.prod κ ZFSet.omega := fun x hx => by
      obtain ⟨y, hxy⟩ := mem_dom.mp hx; exact (ZFSet.pair_mem_prod.mp (hqSub hxy)).1
    have hdIn : dom (apply pOf ξ) ∈ nsvFinSubsetsIn M (ZFSet.prod κ ZFSet.omega) :=
      (mem_nsvFinSubsetsIn hκWM).mpr ⟨dom_mem hqM, hDomSub, hqFin⟩
    refine ⟨dom (apply pOf ξ), ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, hdIn⟩,
      ξ, hξ, dom (apply pOf ξ), hdIn, rfl, apply pOf ξ, hqP, hqPair, fun _ h => h, fun _ h => h⟩,
      fun d' hd' => ?_⟩
    obtain ⟨_, _, _, _, _, hpq, q', _, hξq', h1, h2⟩ := ZFSet.mem_sep.mp hd'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq
    have hqEq : q' = apply pOf ξ := (isFunction_of_isFunc hpOfFunc).2 ξ q' _ hξq' hqPair
    subst hqEq; exact ZFSet.ext fun x => ⟨h1 x, h2 x⟩
  have hDomOfApp : ∀ ξ ∈ B₀, apply domOf ξ = dom (apply pOf ξ) := by
    intro ξ hξ
    have hPair :=
      pair_apply_mem (isFunction_of_isFunc hDomOfFunc) ((dom_eq_of_isFunc hDomOfFunc).symm ▸ hξ)
    obtain ⟨_, _, _, _, _, hpq, q, _, hξq, h1, h2⟩ := ZFSet.mem_sep.mp hPair
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq
    have hqEq : q = apply pOf ξ := (apply_eq_of_mem (isFunction_of_isFunc hpOfFunc) hξq).symm
    subst hqEq; exact ZFSet.ext fun x => ⟨h1 x, h2 x⟩
  exact ⟨B₀, hB₀M, hB₀Sub, hB₀Unc, pOf, hpOfM, hpOfFunc, hpOfSpec, domOf, hDomOfM, hDomOfFunc,
    hDomOfApp⟩

/-- Helper for `cohenPoset_preserves_clubGuessingStarIn`: Δ-system + pigeonhole root. -/
private theorem b3_cohen_clubStar_pigeonhole {M : Set ZFSet.{u}} [TransitiveModel M]
    {κ F p B₀ pOf domOf : ZFSet.{u}} (hκM : κ ∈ M)
    (hpP : p ∈ (cohenPoset M κ hκM).P) (hB₀M : B₀ ∈ M) (hB₀Sub : B₀ ⊆ aleph1In M)
    (hB₀Unc : ¬ IsCountableIn M B₀) (hpOfM : pOf ∈ M)
    (hpOfFunc : ZFSet.IsFunc B₀ (cohenPoset M κ hκM).P pOf)
    (hpOfSpec : ∀ ξ ∈ B₀, (cohenPoset M κ hκM).Le (apply pOf ξ) p ∧
      ∃ q ∈ apply F ξ, (cohenPoset M κ hκM).Le (apply pOf ξ) q)
    (hDomOfM : domOf ∈ M)
    (hDomOfFunc : ZFSet.IsFunc B₀ (nsvFinSubsetsIn M (ZFSet.prod κ ZFSet.omega)) domOf)
    (hDomOfApp : ∀ ξ ∈ B₀, apply domOf ξ = dom (apply pOf ξ)) :
    let poset := cohenPoset M κ hκM
    ∃ I ∈ M, I ⊆ B₀ ∧ ∃ R ∈ M,
      (∀ ξ₁ ∈ I, ∀ ξ₂ ∈ I, ξ₁ ≠ ξ₂ → apply domOf ξ₁ ∩ apply domOf ξ₂ = R) ∧
      ∃ r₀ ∈ M, ∃ J ∈ M, J ⊆ I ∧ J ⊆ aleph1In M ∧ ¬ IsCountableIn M J ∧
        (∀ ξ ∈ J, r₀ ⊆ apply pOf ξ ∧ restrict (apply pOf ξ) R = r₀) ∧
        p ∪ r₀ ∈ poset.P ∧ poset.Le (p ∪ r₀) p := by
  let poset := cohenPoset M κ hκM
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hκWM : ZFSet.prod κ ZFSet.omega ∈ M := TransitiveModel.prod_mem hκM hW
  have hpM : p ∈ M := TransitiveModel.trans poset.P_mem hpP
  obtain ⟨I, hIM, hISub, hIUnc, R, hRM, hRFin, hRSub, hDelta⟩ :=
    exists_uncountable_delta_subset hB₀M hκWM hDomOfM hB₀Unc hDomOfFunc
  -- Pigeonhole on the finite set `funsIn M R 2` (mapping `ξ ∈ I` to `restrict (apply pOf ξ) R`)!
  have h2M : zfNat.{u} 2 ∈ M := TransitiveModel.trans hW (zfNat_mem_omega 2)
  have hFR2M := TransitiveModel.funsIn_mem (M := M) hRM h2M
  have hFR2Cnt : IsCountableIn M (TransitiveModel.funsIn M R (zfNat.{u} 2)) :=
    isCountableIn_funsIn_of_isFiniteIn hRM h2M hRFin
      (isCountableIn_of_isFiniteIn h2M (isFiniteIn_zfNat 2))
  let restMap := ZFSet.sep (fun z => ∃ ξ ∈ I,
      ∃ g ∈ TransitiveModel.funsIn M R (zfNat.{u} 2), z = ZFSet.pair ξ g ∧
        ∃ q ∈ poset.P, ZFSet.pair ξ q ∈ pOf ∧
          (∀ x ∈ g, x ∈ q ∧ ∃ a ∈ R, ∃ b ∈ zfNat.{u} 2, x = ZFSet.pair a b) ∧
          (∀ x ∈ q, (∃ a ∈ R, ∃ b ∈ zfNat.{u} 2, x = ZFSet.pair a b) → x ∈ g))
    (ZFSet.prod I (TransitiveModel.funsIn M R (zfNat.{u} 2)))
  have hRestM : restMap ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ ξ ∈ ρ 1, ∃ g ∈ ρ 2, ρ 0 = ZFSet.pair ξ g ∧
          ∃ q ∈ ρ 3, ZFSet.pair ξ q ∈ ρ 4 ∧
            (∀ x ∈ g, x ∈ q ∧ ∃ a ∈ ρ 5, ∃ b ∈ ρ 6, x = ZFSet.pair a b) ∧
            (∀ x ∈ q, (∃ a ∈ ρ 5, ∃ b ∈ ρ 6, x = ZFSet.pair a b) → x ∈ g)) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex 5 ((PureDelta0.pair_mem 2 0 7).and
          ((PureDelta0.ball 1 ((PureDelta0.mem 0 1).and
            (PureDelta0.bex 9 (PureDelta0.bex 11 (PureDelta0.isPair 1 0 2))))).and
           (PureDelta0.ball 0 ((PureDelta0.bex 9 (PureDelta0.bex 11
             (PureDelta0.isPair 1 0 2))).imp (PureDelta0.mem 0 2))))))))
    have hD1 := hRaw.toDefinable1 (M := M)
      [I, TransitiveModel.funsIn M R (zfNat.{u} 2), poset.P, pOf, R, zfNat.{u} 2]
      (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl | rfl
        · exact hIM
        · exact hFR2M
        · exact poset.P_mem
        · exact hpOfM
        · exact hRM
        · exact h2M)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem hIM hFR2M)
  -- Note: `R ⊆ dom (pOf ξ)` for every `ξ ∈ I` (since `I` has ≥ 2 elements — in fact is
  -- uncountable!).
  have hRSubDom : ∀ ξ ∈ I, R ⊆ dom (apply pOf ξ) := by
    intro ξ hξ
    have hExOther : ∃ η ∈ I, η ≠ ξ := by
      by_contra hNo; push Not at hNo
      have hISubS : I ⊆ {ξ} := fun η hη => ZFSet.mem_singleton.mpr (hNo η hη)
      exact hIUnc (isCountableIn_of_subset hIM
        (TransitiveModel.singleton_mem (TransitiveModel.trans hIM hξ)) hISubS
        (isCountableIn_of_isFiniteIn (TransitiveModel.singleton_mem (TransitiveModel.trans hIM hξ))
          (isFiniteIn_insert (TransitiveModel.trans hIM hξ) (TransitiveModel.empty_mem M)
            isFiniteIn_empty)))
    obtain ⟨η, hη, hne⟩ := hExOther
    have hEq := hDelta ξ hξ η hη hne.symm
    rw [hDomOfApp ξ (hISub hξ), hDomOfApp η (hISub hη)] at hEq
    intro x hx; exact (ZFSet.mem_inter.mp (hEq.symm ▸ hx)).1
  have hRestFunc : ZFSet.IsFunc I (TransitiveModel.funsIn M R (zfNat.{u} 2)) restMap := by
    refine ⟨ZFSet.sep_subset, fun ξ hξ => ?_⟩
    have hqP := apply_mem_codomain hpOfFunc (hISub hξ)
    have hqPair :=
      pair_apply_mem (isFunction_of_isFunc hpOfFunc) ((dom_eq_of_isFunc hpOfFunc).symm ▸ hISub hξ)
    obtain ⟨hqM, hqSub, hqFn, _⟩ := (mem_cohenPoset_P hκM).mp hqP
    let g := restrict (apply pOf ξ) R
    have hgM : g ∈ M := restrict_mem hqM hRM
    have hgFunc : ZFSet.IsFunc R (zfNat.{u} 2) g := by
      refine ⟨fun z hz => ?_, fun a ha => ?_⟩
      · obtain ⟨hzq, a, haR, b, rfl⟩ := mem_restrict.mp hz
        exact ZFSet.pair_mem_prod.mpr ⟨haR, (ZFSet.pair_mem_prod.mp (hqSub hzq)).2⟩
      · obtain ⟨b, hab⟩ := mem_dom.mp (hRSubDom ξ hξ ha)
        exact ⟨b, mem_restrict.mpr ⟨hab, a, ha, b, rfl⟩,
          fun b' hb' => hqFn.2 a b' b (mem_restrict.mp hb').1 hab⟩
    have hgIn : g ∈ TransitiveModel.funsIn M R (zfNat.{u} 2) :=
      (TransitiveModel.mem_funsIn hRM h2M).mpr ⟨hgM, hgFunc⟩
    refine ⟨g, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, hgIn⟩, ξ, hξ, g, hgIn, rfl,
      apply pOf ξ, hqP, hqPair,
      fun x hx => let ⟨hxq, a, haR, b, hEq⟩ := mem_restrict.mp hx
        ⟨hxq, a, haR, b, (ZFSet.pair_mem_prod.mp (hqSub (hEq ▸ hxq))).2, hEq⟩,
      fun x hxq ⟨a, haR, b, _, hEq⟩ => mem_restrict.mpr ⟨hxq, a, haR, b, hEq⟩⟩, fun g' hg' => ?_⟩
    obtain ⟨_, _, _, _, _, hpq, q', _, hξq', h1, h2⟩ := ZFSet.mem_sep.mp hg'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq
    have hqEq : q' = apply pOf ξ := (isFunction_of_isFunc hpOfFunc).2 ξ q' _ hξq' hqPair
    subst hqEq
    ext x; constructor
    · intro hx; obtain ⟨hxq, a, haR, b, _, rfl⟩ := h1 x hx
      exact mem_restrict.mpr ⟨hxq, a, haR, b, rfl⟩
    · intro hx; obtain ⟨hxq, a, haR, b, rfl⟩ := mem_restrict.mp hx
      exact h2 _ hxq ⟨a, haR, b, (ZFSet.pair_mem_prod.mp (hqSub hxq)).2, rfl⟩
  obtain ⟨r₀, hr₀In, hJUnc⟩ :=
    pigeonhole_uncountable_to_countable hIM hFR2M hRestM hIUnc hFR2Cnt hRestFunc
  let J := ZFSet.sep (fun ξ => ZFSet.pair ξ r₀ ∈ restMap) I
  have hJM : J ∈ M := by
    have hD1 := (PureDelta0.pair_mem 0 1 2).toDefinable1 (M := M) [r₀, restMap]
      (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl
        · exact TransitiveModel.trans hFR2M hr₀In
        · exact hRestM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) hIM
  have hJSub : J ⊆ aleph1In M := fun ξ hξ => hB₀Sub (hISub (ZFSet.mem_sep.mp hξ).1)
  have hr₀SubOf : ∀ ξ ∈ J, r₀ ⊆ apply pOf ξ ∧ restrict (apply pOf ξ) R = r₀ := by
    intro ξ hξ
    obtain ⟨hξI, hξr₀⟩ := ZFSet.mem_sep.mp hξ
    obtain ⟨_, _, _, _, _, hpq, q, hqP, hξq, h1, h2⟩ := ZFSet.mem_sep.mp hξr₀
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq
    have hqEq : q = apply pOf ξ := (apply_eq_of_mem (isFunction_of_isFunc hpOfFunc) hξq).symm
    subst hqEq
    have hqSub := ((mem_cohenPoset_P hκM).mp hqP).2.1
    refine ⟨fun x hx => (h1 x hx).1, ZFSet.ext fun x => ?_⟩
    constructor
    · intro hx; obtain ⟨hxq, a, haR, b, rfl⟩ := mem_restrict.mp hx
      exact h2 _ hxq ⟨a, haR, b, (ZFSet.pair_mem_prod.mp (hqSub hxq)).2, rfl⟩
    · intro hx; obtain ⟨hxq, a, haR, b, _, rfl⟩ := h1 x hx
      exact mem_restrict.mpr ⟨hxq, a, haR, b, rfl⟩
  -- Notice `r := p ∪ r₀ ∈ poset.P` extends `p`, and for every `ξ ∈ J`, `p ∪ r₀ ⊆ apply pOf ξ`!
  -- Wait: pick ANY `ξ₀ ∈ J` — since `p ⊆ apply pOf ξ₀` and `r₀ ⊆ apply pOf ξ₀`, `r := p ∪ r₀ ⊆
  -- apply pOf ξ` for ALL `ξ ∈ J`!!
  have hJNe : ∃ ξ₀ ∈ J, True := by
    by_contra hNo; push Not at hNo
    have hJE : J = ∅ := ZFSet.ext fun x =>
      ⟨fun hx => (hNo x hx).elim, fun hx => (ZFSet.notMem_empty _ hx).elim⟩
    have hJCnt : IsCountableIn M J := hJE.symm ▸ isCountableIn_empty
    exact hJUnc hJCnt
  obtain ⟨ξ₀, hξ₀J, _⟩ := hJNe
  have hrP : p ∪ r₀ ∈ poset.P := by
    have hpOf0P := apply_mem_codomain hpOfFunc (hISub (ZFSet.mem_sep.mp hξ₀J).1)
    have hSub0 : p ∪ r₀ ⊆ apply pOf ξ₀ := fun x hx =>
      (ZFSet.mem_union.mp hx).elim
        (fun hxp =>
          ((cohenPoset_le_iff hκM).mp (hpOfSpec ξ₀ (hISub (ZFSet.mem_sep.mp hξ₀J).1)).1).2.2 hxp)
        (fun hxr => (hr₀SubOf ξ₀ hξ₀J).1 hxr)
    obtain ⟨hqM, hqSub, hqFn, hqFin⟩ := (mem_cohenPoset_P hκM).mp hpOf0P
    have hrM : p ∪ r₀ ∈ M := TransitiveModel.union_mem hpM (TransitiveModel.trans hFR2M hr₀In)
    refine (mem_cohenPoset_P hκM).mpr ⟨hrM, fun x hx => hqSub (hSub0 hx),
      ⟨fun x hx => hqFn.1 x (hSub0 hx), fun a b₁ b₂ h1 h2 => hqFn.2 a b₁ b₂ (hSub0 h1) (hSub0 h2)⟩,
      isFiniteIn_of_subset (dom_mem hrM) (dom_mem hqM) (fun a ha => by
        obtain ⟨b, hab⟩ := mem_dom.mp ha; exact mem_dom.mpr ⟨b, hSub0 hab⟩) hqFin⟩
  have hrLeP : poset.Le (p ∪ r₀) p :=
    (cohenPoset_le_iff hκM).mpr ⟨hrP, hpP, fun x hx => ZFSet.mem_union.mpr (Or.inl hx)⟩
  -- Notice: for EVERY `ξ ∈ J`, `p ⊆ apply pOf ξ`, so `dom p ⊆ dom (apply pOf ξ)`!
  -- Since `J` is uncountable, for distinct `ξ₁, ξ₂ ∈ J`, `dom p ⊆ dom (pOf ξ₁) ∩ dom (pOf ξ₂) = R`!
  -- Hence `r = p ∪ r₀` satisfies `dom r ⊆ R` (in fact `r = r₀`)!!
  -- Even better: `r ⊆ apply pOf ξ` for EVERY `ξ ∈ J`!
  have hrSubOf : ∀ ξ ∈ J, p ∪ r₀ ⊆ apply pOf ξ := fun ξ hξ x hx =>
    (ZFSet.mem_union.mp hx).elim
      (fun hxp =>
        ((cohenPoset_le_iff hκM).mp (hpOfSpec ξ (hISub (ZFSet.mem_sep.mp hξ).1)).1).2.2 hxp)
      (fun hxr => (hr₀SubOf ξ hξ).1 hxr)
  exact ⟨I, hIM, hISub, R, hRM, hDelta, r₀, TransitiveModel.trans hFR2M hr₀In,
    J, hJM, fun _ hx => (ZFSet.mem_sep.mp hx).1, hJSub, hJUnc, hr₀SubOf, hrP, hrLeP⟩

/-- Helper for `cohenPoset_preserves_clubGuessingStarIn`: ladder tail `K` is infinite. -/
private theorem b3_cohen_clubStar_k_inf {M : Set ZFSet.{u}} [TransitiveModel M]
    {L α β J : ZFSet.{u}} (hLM : L ∈ M) (hα1 : α ∈ aleph1In M) (hαLim : IsLimitOrdinal α)
    (hLad : IsLadder α (apply L α)) (hβα : β ∈ α) (hJM : J ∈ M)
    (hαHit : ∀ γ ∈ α, ∃ n ∈ ZFSet.omega, γ ∈ apply (apply L α) n ∧ apply (apply L α) n ∈ J) :
    let K := ZFSet.sep (fun ξ => ∃ n ∈ ZFSet.omega, β ∈ apply (apply L α) n ∧
        ZFSet.pair n ξ ∈ apply L α) J
    K ∈ M ∧ ¬ IsFiniteIn M K := by
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hLαM : apply L α ∈ M := apply_mem hLM (TransitiveModel.trans h1M hα1)
  let K := ZFSet.sep (fun ξ => ∃ n ∈ ZFSet.omega, β ∈ apply (apply L α) n ∧
      ZFSet.pair n ξ ∈ apply L α) J
  have hKM : K ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ n ∈ ρ 1, ZFSet.pair n (ρ 0) ∈ ρ 2 ∧ ρ 3 ∈ ρ 0) :=
      PureDelta0.bex 1 ((PureDelta0.pair_mem 0 1 3).and (PureDelta0.mem 4 1))
    have hD1 := hRaw.toDefinable1 (M := M) [ZFSet.omega, apply L α, β] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl
      · exact hW
      · exact hLαM
      · exact TransitiveModel.trans (TransitiveModel.trans h1M hα1) hβα)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]
      refine exists_congr fun n => and_congr_right fun hn => ?_
      constructor
      · rintro ⟨hnξ, hβξ⟩
        rw [apply_eq_of_mem (isFunction_of_isFunc hLad.2.1) hnξ]; exact ⟨hβξ, hnξ⟩
      · rintro ⟨hβl, hnξ⟩
        rw [apply_eq_of_mem (isFunction_of_isFunc hLad.2.1) hnξ] at hβl; exact ⟨hnξ, hβl⟩) hJM
  have hKInf : ¬ IsFiniteIn M K := by
    intro hKFin
    -- Any finite subset `K` of ordinals `< α` has a maximum `μ < α`, contradicting cofinality!
    have hKSubα : K ⊆ α := fun ξ hξ => by
      obtain ⟨_, n, hn, _, hnξ⟩ := ZFSet.mem_sep.mp hξ
      exact (ZFSet.pair_mem_prod.mp (hLad.2.1.1 hnξ)).2
    obtain ⟨k, e, heM, heBij⟩ := hKFin
    -- Prove by induction on `k` that `∃ γ ∈ α, ∀ ξ ∈ K, ξ ∈ γ ∨ ξ = γ`.
    have hBound : ∃ γ ∈ α, β ∈ γ ∧ ∀ ξ ∈ K, ξ ∈ γ ∨ ξ = γ := by
      have hAux : ∀ (n : ℕ) (S : ZFSet.{u}), S ∈ M → S ⊆ α →
          (∃ f ∈ M, IsBijection (zfNat.{u} n) S f) →
          ∃ γ ∈ α, β ∈ γ ∧ ∀ ξ ∈ S, ξ ∈ γ ∨ ξ = γ := by
        intro n; induction n with
        | zero =>
          intro S _ _ ⟨f, _, hfBij⟩
          refine ⟨insert β β, hαLim.2.2 β hβα, ZFSet.mem_insert _ _, fun ξ hξ => ?_⟩
          obtain ⟨i, hi, _⟩ := hfBij.2.2 ξ hξ; exact (ZFSet.notMem_empty _ hi).elim
        | succ m ih =>
          intro S hSM hSSub ⟨f, hfM, hfBij⟩
          have hmM : zfNat.{u} m ∈ M := TransitiveModel.trans hW (zfNat_mem_omega m)
          have hmMem : zfNat.{u} m ∈ zfNat.{u} (m + 1) := ZFSet.mem_insert _ _
          obtain ⟨y₀, hmY₀, _⟩ := hfBij.1.1.2 (zfNat m) hmMem
          have hy₀S : y₀ ∈ S := (ZFSet.pair_mem_prod.mp (hfBij.1.1.1 hmY₀)).2
          let S' := S \ {y₀}
          have hS'M : S' ∈ M :=
            TransitiveModel.sdiff_mem hSM (TransitiveModel.singleton_mem
              (TransitiveModel.trans hSM hy₀S))
          let f' := restrict f (zfNat.{u} m)
          have hf'M : f' ∈ M := restrict_mem hfM hmM
          have hf'Bij : IsBijection (zfNat.{u} m) S' f' := by
            have hf'F : ZFSet.IsFunc (zfNat.{u} m) S' f' :=
              ⟨fun z hz => by
                obtain ⟨hzf, i, hi, y, rfl⟩ := mem_restrict.mp hz
                have hyS := (ZFSet.pair_mem_prod.mp (hfBij.1.1.1 hzf)).2
                refine ZFSet.pair_mem_prod.mpr ⟨hi, ZFSet.mem_sdiff.mpr ⟨hyS, fun hSing => ?_⟩⟩
                rw [ZFSet.mem_singleton.mp hSing] at hzf
                exact ZFSet.mem_irrefl i (hfBij.1.2 i (ZFSet.mem_insert_of_mem _ hi)
                  (zfNat m) hmMem y₀ hy₀S hzf hmY₀ ▸ hi),
               fun i hi => let ⟨y, hiy, hu⟩ := hfBij.1.1.2 i (ZFSet.mem_insert_of_mem _ hi)
                ⟨y, mem_restrict.mpr ⟨hiy, i, hi, y, rfl⟩, fun y' hy' =>
                  hu y' (mem_restrict.mp hy').1⟩⟩
            refine ⟨⟨hf'F, fun i₁ hi₁ i₂ hi₂ y hy h1 h2 =>
              hfBij.1.2 i₁ (ZFSet.mem_insert_of_mem _ hi₁) i₂ (ZFSet.mem_insert_of_mem _ hi₂) y
                (ZFSet.mem_sdiff.mp hy).1 (mem_restrict.mp h1).1 (mem_restrict.mp h2).1⟩,
              hf'F, fun y hy => ?_⟩
            obtain ⟨hyS, hyne⟩ := ZFSet.mem_sdiff.mp hy
            obtain ⟨i, hi, hiy⟩ := hfBij.2.2 y hyS
            rcases ZFSet.mem_insert_iff.mp hi with rfl | him
            · exact (hyne (ZFSet.mem_singleton.mpr
                ((isFunction_of_isFunc hfBij.1.1).2 (zfNat m) y y₀ hiy hmY₀))).elim
            · exact ⟨i, him, mem_restrict.mpr ⟨hiy, i, him, y, rfl⟩⟩
          obtain ⟨γ₁, hγ₁α, hβγ₁, hγ₁Bound⟩ := ih S' hS'M (fun x hx =>
            hSSub (ZFSet.mem_sdiff.mp hx).1)
            ⟨f', hf'M, hf'Bij⟩
          rcases ZFSet.IsOrdinal.mem_trichotomous (hαLim.1.mem (hSSub hy₀S))
              (hαLim.1.mem hγ₁α) with hlt | heq | hgt
          · refine ⟨γ₁, hγ₁α, hβγ₁, fun ξ hξ => ?_⟩
            by_cases hEq : ξ = y₀
            · exact Or.inl (hEq ▸ hlt)
            · exact hγ₁Bound ξ (ZFSet.mem_sdiff.mpr ⟨hξ, fun h => hEq (ZFSet.mem_singleton.mp h)⟩)
          · refine ⟨γ₁, hγ₁α, hβγ₁, fun ξ hξ => ?_⟩
            by_cases hEq : ξ = y₀
            · exact Or.inr (hEq.trans heq)
            · exact hγ₁Bound ξ (ZFSet.mem_sdiff.mpr ⟨hξ, fun h => hEq (ZFSet.mem_singleton.mp h)⟩)
          · refine ⟨y₀, hSSub hy₀S, (hαLim.1.mem (hSSub hy₀S)).isTransitive _ hgt hβγ₁, fun ξ hξ =>
              ?_⟩
            by_cases hEq : ξ = y₀
            · exact Or.inr hEq
            · rcases hγ₁Bound ξ (ZFSet.mem_sdiff.mpr ⟨hξ, fun h => hEq (ZFSet.mem_singleton.mp h)⟩)
                with h1 | h2
              · exact Or.inl ((hαLim.1.mem (hSSub hy₀S)).isTransitive _ hgt h1)
              · exact Or.inl (h2 ▸ hgt)
      exact hAux k K hKM hKSubα ⟨e, heM, heBij⟩
    obtain ⟨γ, hγα, hβγ, hBoundK⟩ := hBound
    obtain ⟨n, hnW, hγln, hlnJ⟩ := hαHit γ hγα
    have hlnK : apply (apply L α) n ∈ K := by
      refine ZFSet.mem_sep.mpr ⟨hlnJ, n, hnW,
        (hαLim.1.mem (apply_mem_codomain hLad.2.1 hnW)).isTransitive _ hγln hβγ,
        pair_apply_mem (isFunction_of_isFunc hLad.2.1) ((dom_eq_of_isFunc hLad.2.1).symm ▸ hnW)⟩
    rcases hBoundK _ hlnK with hlt | heq
    · exact ZFSet.mem_asymm hγln hlt
    · exact ZFSet.mem_irrefl γ (heq ▸ hγln)
  exact ⟨hKM, hKInf⟩

/-- Helper for `cohenPoset_preserves_clubGuessingStarIn`: pick `ξ ∈ K` disjoint from `dom t \ R`. -/
private theorem b3_cohen_clubStar_disjoint_hit {M : Set ZFSet.{u}} [TransitiveModel M]
    {κ L F p B₀ I R pOf domOf r₀ J α β t : ZFSet.{u}} (hκM : κ ∈ M)
    (hISub : I ⊆ B₀) (hRM : R ∈ M)
    (hDelta : ∀ ξ₁ ∈ I, ∀ ξ₂ ∈ I, ξ₁ ≠ ξ₂ → apply domOf ξ₁ ∩ apply domOf ξ₂ = R)
    (hpOfFunc : ZFSet.IsFunc B₀ (cohenPoset M κ hκM).P pOf)
    (hpOfSpec : ∀ ξ ∈ B₀, (cohenPoset M κ hκM).Le (apply pOf ξ) p ∧
      ∃ q ∈ apply F ξ, (cohenPoset M κ hκM).Le (apply pOf ξ) q)
    (hDomOfM : domOf ∈ M)
    (hDomOfFunc : ZFSet.IsFunc B₀ (nsvFinSubsetsIn M (ZFSet.prod κ ZFSet.omega)) domOf)
    (hDomOfApp : ∀ ξ ∈ B₀, apply domOf ξ = dom (apply pOf ξ))
    (hJSubI : J ⊆ I)
    (hr₀SubOf : ∀ ξ ∈ J, r₀ ⊆ apply pOf ξ ∧ restrict (apply pOf ξ) R = r₀)
    (hLad : IsLadder α (apply L α))
    (htP : t ∈ (cohenPoset M κ hκM).P)
    (htr : (cohenPoset M κ hκM).Le t (p ∪ r₀))
    (hKM : ZFSet.sep (fun ξ => ∃ n ∈ ZFSet.omega, β ∈ apply (apply L α) n ∧
      ZFSet.pair n ξ ∈ apply L α) J ∈ M)
    (hKInf : ¬ IsFiniteIn M (ZFSet.sep (fun ξ => ∃ n ∈ ZFSet.omega, β ∈ apply (apply L α) n ∧
      ZFSet.pair n ξ ∈ apply L α) J)) :
    let poset := cohenPoset M κ hκM
    ∃ u ∈ poset.P, poset.Le u t ∧ ∃ n ∈ ZFSet.omega,
      β ∈ apply (apply L α) n ∧ ∃ q ∈ apply F (apply (apply L α) n), poset.Le u q := by
  let poset := cohenPoset M κ hκM
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hκWM : ZFSet.prod κ ZFSet.omega ∈ M := TransitiveModel.prod_mem hκM hW
  let K := ZFSet.sep (fun ξ => ∃ n ∈ ZFSet.omega, β ∈ apply (apply L α) n ∧
      ZFSet.pair n ξ ∈ apply L α) J
  obtain ⟨htM, htSub, _, htFin⟩ := (mem_cohenPoset_P hκM).mp htP
  let T := dom t \ R
  have hTM : T ∈ M := TransitiveModel.sdiff_mem (dom_mem htM) hRM
  have hTFin : IsFiniteIn M T := b3_isFiniteIn_sdiff (dom_mem htM) hRM htFin
  -- Build `hit : { ξ ∈ K | ∃ x ∈ T, x ∈ dom(pOf ξ) \ R } → T` by picking the `≤`-least `x ∈ T`!
  obtain ⟨δT, hδTM, hδTOrd, eT, heTM, heTBij⟩ := exists_hasBijectionIn_ordinal (M := M) hTM
  let hit := ZFSet.sep (fun z => ∃ ξ ∈ K, ∃ x ∈ T, z = ZFSet.pair ξ x ∧
      ∃ d ∈ nsvFinSubsetsIn M (ZFSet.prod κ ZFSet.omega), ZFSet.pair ξ d ∈ domOf ∧
        x ∈ d ∧ ∃ i ∈ δT, ZFSet.pair i x ∈ eT ∧
          ∀ j ∈ i, ∀ x' ∈ T, ZFSet.pair j x' ∈ eT → x' ∉ d)
    (ZFSet.prod K T)
  have hHitM : hit ∈ M := by
    have hFinM := nsvFinSubsetsIn_mem (M := M) hκWM
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ ξ ∈ ρ 1, ∃ x ∈ ρ 2, ρ 0 = ZFSet.pair ξ x ∧
          ∃ d ∈ ρ 3, ZFSet.pair ξ d ∈ ρ 4 ∧ x ∈ d ∧
            ∃ i ∈ ρ 5, ZFSet.pair i x ∈ ρ 6 ∧
              ∀ j ∈ i, ∀ x' ∈ ρ 2, ZFSet.pair j x' ∈ ρ 6 → x' ∉ d) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex 5 ((PureDelta0.pair_mem 2 0 7).and ((PureDelta0.mem 1 0).and
          (PureDelta0.bex 8 ((PureDelta0.pair_mem 0 2 10).and
            (PureDelta0.ball 0 (PureDelta0.ball 7
              ((PureDelta0.pair_mem 1 0 12).imp (PureDelta0.mem 0 3).not))))))))))
    have hD1 := hRaw.toDefinable1 (M := M)
      [K, T, nsvFinSubsetsIn M (ZFSet.prod κ ZFSet.omega), domOf, δT, eT]
      (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl | rfl
        · exact hKM
        · exact hTM
        · exact hFinM
        · exact hDomOfM
        · exact hδTM
        · exact heTM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem hKM hTM)
  have hHitFunc : ZFSet.IsFunc (ZFSet.sep (fun ξ => ∃ x ∈ T, x ∈ dom (apply pOf ξ) \ R) K) T hit ∧
      ∀ ξ x, ZFSet.pair ξ x ∈ hit → x ∈ dom (apply pOf ξ) \ R := by
    refine ⟨⟨fun z hz => ?_, fun ξ hξ => ?_⟩, fun ξ x hzx => ?_⟩
    · obtain ⟨_, ξ, hξK, x, hxT, rfl, d, _, hξd, hxd, _⟩ := ZFSet.mem_sep.mp hz
      have hξB₀ := hISub (hJSubI (ZFSet.mem_sep.mp hξK).1)
      have hdEq : d = dom (apply pOf ξ) :=
        (apply_eq_of_mem (isFunction_of_isFunc hDomOfFunc) hξd).symm.trans (hDomOfApp ξ hξB₀)
      exact ZFSet.pair_mem_prod.mpr
        ⟨ZFSet.mem_sep.mpr ⟨hξK, x, hxT, ZFSet.mem_sdiff.mpr ⟨hdEq ▸ hxd,
          (ZFSet.mem_sdiff.mp hxT).2⟩⟩, hxT⟩
    · obtain ⟨hξK, x₀, hx₀T, hx₀D⟩ := ZFSet.mem_sep.mp hξ
      have hξB₀ := hISub (hJSubI (ZFSet.mem_sep.mp hξK).1)
      have hdPair := pair_apply_mem (isFunction_of_isFunc hDomOfFunc)
        ((dom_eq_of_isFunc hDomOfFunc).symm ▸ hξB₀)
      have hdIn := (ZFSet.pair_mem_prod.mp (hDomOfFunc.1 hdPair)).2
      have hdEq := hDomOfApp ξ hξB₀
      obtain ⟨i₀, hi₀, hi₀x₀⟩ := heTBij.2.2 x₀ hx₀T
      let S : Set Ordinal.{u} :=
        { rk | ∃ i ∈ δT, rk = i.rank ∧ ∃ x ∈ T, ZFSet.pair i x ∈ eT ∧ x ∈ dom (apply pOf ξ) }
      obtain ⟨i, hiδ, hirk, x, hxT, hix, hxd⟩ :=
        WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S
          ⟨i₀.rank, i₀, hi₀, rfl, x₀, hx₀T, hi₀x₀, (ZFSet.mem_sdiff.mp hx₀D).1⟩
      have hMin : ∀ j ∈ i, ∀ x' ∈ T, ZFSet.pair j x' ∈ eT → x' ∉ dom (apply pOf ξ) :=
        fun j hj x' hx' hjx' hx'd =>
          WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) S
            ⟨j, hδTOrd.isTransitive _ hiδ hj, rfl, x', hx', hjx', hx'd⟩
            (hirk ▸ ZFSet.rank_lt_of_mem hj)
      refine ⟨x, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξK, hxT⟩, ξ, hξK, x, hxT, rfl,
        apply domOf ξ, hdIn, hdPair, hdEq.symm ▸ hxd, i, hiδ, hix, fun j hj x' hx' hjx' hmem =>
          hMin j hj x' hx' hjx' (hdEq ▸ hmem)⟩, fun x' hx' => ?_⟩
      obtain ⟨_, _, _, _, hx'T, hpq, d', _, hξd', hx'd', i', hi'δ, hi'x',
        hMin'⟩ := ZFSet.mem_sep.mp hx'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq
      have hd'Eq : d' = dom (apply pOf ξ) :=
        (apply_eq_of_mem (isFunction_of_isFunc hDomOfFunc) hξd').symm.trans hdEq
      rcases ZFSet.IsOrdinal.mem_trichotomous (hδTOrd.mem hi'δ) (hδTOrd.mem hiδ) with hlt | heq |
        hgt
      · exact (hMin i' hlt x' hx'T hi'x' (hd'Eq ▸ hx'd')).elim
      · exact (isFunction_of_isFunc heTBij.1.1).2 i x' x (heq ▸ hi'x') hix
      · exact (hMin' i hgt x hxT hix (hd'Eq.symm ▸ hxd)).elim
    · obtain ⟨_, _, hξK, _, hxT, hpq, d, _, hξd, hxd, _⟩ := ZFSet.mem_sep.mp hzx
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq
      have hξB₀ := hISub (hJSubI (ZFSet.mem_sep.mp hξK).1)
      have hdEq : d = dom (apply pOf ξ) :=
        (apply_eq_of_mem (isFunction_of_isFunc hDomOfFunc) hξd).symm.trans (hDomOfApp ξ hξB₀)
      exact ZFSet.mem_sdiff.mpr ⟨hdEq ▸ hxd, (ZFSet.mem_sdiff.mp hxT).2⟩
  obtain ⟨ξ, hξK, hξDisj⟩ := b3_exists_disjoint_of_finite hKM hTM hTFin hKInf
    (F := fun ξ => dom (apply pOf ξ) \ R)
    (fun ξ₁ hξ₁ ξ₂ hξ₂ hne => by
      have h1I := hJSubI (ZFSet.mem_sep.mp hξ₁).1
      have h2I := hJSubI (ZFSet.mem_sep.mp hξ₂).1
      have hEq := hDelta ξ₁ h1I ξ₂ h2I hne
      rw [hDomOfApp ξ₁ (hISub h1I), hDomOfApp ξ₂ (hISub h2I)] at hEq
      ext x; simp only [ZFSet.mem_inter, ZFSet.mem_sdiff]
      exact ⟨fun ⟨⟨h1, hnotR⟩, ⟨h2, _⟩⟩ => (hnotR (hEq ▸ ZFSet.mem_inter.mpr ⟨h1, h2⟩)).elim,
        fun h => (ZFSet.notMem_empty _ h).elim⟩)
    ⟨hit, hHitM, hHitFunc⟩
  -- Now `t` and `apply pOf ξ` agree on `dom t ∩ dom (apply pOf ξ) ⊆ R` (where both equal `r₀`)!
  obtain ⟨hξJ, n, hnW, hβln, hnξ⟩ := ZFSet.mem_sep.mp hξK
  have hξI := hJSubI hξJ
  have hξB₀ := hISub hξI
  have hpOfξP := apply_mem_codomain hpOfFunc hξB₀
  have hAgree : ∀ x y₁ y₂, ZFSet.pair x y₁ ∈ t → ZFSet.pair x y₂ ∈ apply pOf ξ → y₁ = y₂ := by
    intro x y₁ y₂ h1 h2
    have hxDom : x ∈ dom (apply pOf ξ) := mem_dom.mpr ⟨y₂, h2⟩
    have hxDomT : x ∈ dom t := mem_dom.mpr ⟨y₁, h1⟩
    have hxR : x ∈ R := by
      by_contra hxNotR
      exact hξDisj x (ZFSet.mem_sdiff.mpr ⟨hxDom, hxNotR⟩) (ZFSet.mem_sdiff.mpr ⟨hxDomT, hxNotR⟩)
    have hxy₂R : ZFSet.pair x y₂ ∈ r₀ := by
      rw [← (hr₀SubOf ξ hξJ).2]; exact mem_restrict.mpr ⟨h2, x, hxR, y₂, rfl⟩
    have hxy₂T : ZFSet.pair x y₂ ∈ t :=
      ((cohenPoset_le_iff hκM).mp htr).2.2 (ZFSet.mem_union.mpr (Or.inr hxy₂R))
    exact ((mem_cohenPoset_P hκM).mp htP).2.2.1.2 x y₁ y₂ h1 hxy₂T
  obtain ⟨u, huP, hut, hupOf⟩ := cohenPoset_union_compat hκM htP hpOfξP hAgree
  obtain ⟨_, q, hqF, hqLe⟩ := hpOfSpec ξ hξB₀
  have hlnEq : apply (apply L α) n = ξ := apply_eq_of_mem (isFunction_of_isFunc hLad.2.1) hnξ
  exact ⟨u, huP, hut, n, hnW, hβln, q, hlnEq.symm ▸ hqF, poset.le_trans hupOf hqLe⟩

/-- **Good's `♣*` is preserved by Cohen forcing `Add(ω, κ)`** (Δ-system + pigeonhole argument). -/
theorem cohenPoset_preserves_clubGuessingStarIn (M : CTM.{u}) {κ : ZFSet.{u}}
    (hκM : κ ∈ M.carrier) {G : Set ZFSet.{u}}
    (hG : IsGeneric (cohenPoset M.carrier κ hκM) G)
    (hClubStar : ClubGuessingStarIn M.carrier) :
    ClubGuessingStarIn (M.extend (cohenPoset M.carrier κ hκM) hG).carrier := by
  let poset := cohenPoset M.carrier κ hκM
  let MG := (M.extend poset hG).carrier
  have : TransitiveModel M.carrier := M.model
  have : TransitiveModel MG := (M.extend poset hG).model
  have hSub : M.carrier ⊆ MG := subset_genericExtension poset hG.one_mem
  have hCCC : HasCCC M.carrier poset := cohenPoset_hasCCC hκM
  have h1Eq : aleph1In MG = aleph1In M.carrier := ccc_aleph1In_eq M poset hCCC hG
  have h1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hW : ZFSet.omega.{u} ∈ M.carrier := TransitiveModel.omega_mem
  have hκWM : ZFSet.prod κ ZFSet.omega ∈ M.carrier := TransitiveModel.prod_mem hκM hW
  obtain ⟨L, hLM, hLLad, hLGuess⟩ := hClubStar
  refine ⟨L, hSub hLM, fun α hα hLim => hLLad α (h1Eq ▸ hα) hLim, fun A hAMG hAUnc => ?_⟩
  obtain ⟨hAM, hASub⟩ := (TransitiveModel.mem_powersetIn (aleph1In_mem (M := MG))).mp hAMG
  obtain ⟨σ, hσM, hσName, hAeq⟩ := hAM
  -- `A` is uncountable in `MG`, hence unbounded in `ω₁^M`.
  have hAUnb : ∀ γ ∈ aleph1In M.carrier, ∃ ξ ∈ aleph1In M.carrier, γ ∈ ξ ∧ ξ ∈ A := by
    intro γ hγ
    obtain ⟨ξ, hξA, hγξ⟩ := unbounded_of_uncountable_aleph1 (M := MG)
      (hAeq ▸ ⟨σ, hσM, hσName, rfl⟩) hASub hAUnc γ (h1Eq.symm ▸ hγ)
    exact ⟨ξ, h1Eq ▸ hASub hξA, hγξ, hξA⟩
  -- Build a formula `φUnb` saying `∀ γ ∈ ω₁, ∃ ξ ∈ ω₁, γ ∈ ξ ∧ ξ ∈ σ` with env `[ω₁, σ]`.
  let φUnb : ZFFormula :=
    ZFFormula.ball 0 (ZFFormula.bex 1 ((ZFFormula.mem 1 0).and (ZFFormula.mem 0 3)))
  let ρ : ℕ → ZFSet.{u} :=
    envCons (check poset.one (aleph1In M.carrier)) (envCons σ (fun _ => ∅))
  have hρM : ∀ i, ρ i ∈ M.carrier := fun
    | 0 => check_mem poset.one_mem h1M
    | 1 => hσM
    | _ + 2 => TransitiveModel.empty_mem M.carrier
  have hρN : ∀ i, IsName poset.P (ρ i) := fun
    | 0 => isName_check poset.one_mem_P _
    | 1 => hσName
    | _ + 2 => isName_empty poset.P
  have hRealUnb : ∀ H : Set ZFSet.{u}, IsGeneric poset H →
      (Realize (genericExtension M.carrier poset.P H) φUnb (val H ∘ ρ) ↔
        ∀ γ ∈ aleph1In M.carrier, ∃ ξ ∈ aleph1In M.carrier, γ ∈ ξ ∧ ξ ∈ val H σ) := by
    intro H hH
    have hTransH := isTransitiveClass_genericExtension M.model.trans poset.P H
    have h1H : aleph1In M.carrier ∈ genericExtension M.carrier poset.P H :=
      subset_genericExtension poset hH.one_mem h1M
    dsimp only [φUnb]
    rw [realize_ball_of_transitive hTransH (by simpa [ρ, val_check hH.one_mem] using h1H)]
    simp only [Function.comp_apply, ρ, envCons_zero, val_check hH.one_mem]
    refine forall_congr' fun γ => imp_congr_right fun _ => ?_
    rw [realize_bex_of_transitive hTransH (by simpa [val_check hH.one_mem] using h1H)]
    simp only [envCons_zero, envCons_succ, Function.comp_apply, val_check hH.one_mem,
      realize_and, realize_mem]
  have hRealG : Realize MG φUnb (val G ∘ ρ) := (hRealUnb G hG).mpr (hAeq.symm ▸ hAUnb)
  obtain ⟨p₀, hp₀G, hp₀F⟩ := (truth_lemma hG φUnb hρM hρN).mp hRealG
  have hp₀P : p₀ ∈ poset.P := hG.subset hp₀G
  -- Define `D_club` in `M`: conditions `r ≤ p₀` that force `L_α ∩ σ` cofinal in `α` on some ground
  -- club `C`.
  obtain ⟨F, hFFuns, _, hFIff⟩ := ccc_nice_antichain_map M poset h1M hσM hσName
  obtain ⟨hFM, hFFunc⟩ := (TransitiveModel.mem_funsIn h1M (antichainsIn_mem poset)).mp hFFuns
  -- Dense below `p₀`: `∃ C ∈ M, IsClubIn M C ∧ ∀ α ∈ C, IsLimitOrdinal α ∧ ∀ β ∈ α, ...`
  -- Specifically, `r ∈ D_ok` iff `∃ C ∈ clubsIn M, ∀ α ∈ C, IsLimitOrdinal α ∧ ∀ β ∈ α, ∀ t ≤ r,
  --   ∃ u ≤ t, ∃ n ∈ ω, β ∈ L(α)(n) ∧ ∃ q ∈ F(L(α)(n)), u ≤ q`.
  let D_ok := ZFSet.sep (fun r =>
      ∃ C ∈ clubsIn M.carrier, ∀ α ∈ C, IsLimitOrdinal α ∧
        ∀ β ∈ α, ∀ t ∈ poset.P, poset.Le t r →
          ∃ u ∈ poset.P, poset.Le u t ∧ ∃ n ∈ ZFSet.omega,
            β ∈ apply (apply L α) n ∧
            ∃ q ∈ apply F (apply (apply L α) n), poset.Le u q) poset.P
  have hDOkM : D_ok ∈ M.carrier := b3_cohen_clubStar_dok_mem poset hLM hLLad hFM
  have hDOkDense : ∀ p ∈ poset.P, poset.Le p p₀ → ∃ r ∈ poset.P, poset.Le r p ∧ r ∈ D_ok := by
    intro p hpP hpp₀
    have hpM : p ∈ M.carrier := TransitiveModel.trans poset.P_mem hpP
    have hStep : ∀ γ ∈ aleph1In M.carrier, ∃ pr ∈ ZFSet.prod poset.P (aleph1In M.carrier),
        ∃ r ∈ poset.P, ∃ ξ ∈ aleph1In M.carrier, pr = ZFSet.pair r ξ ∧
          poset.Le r p ∧ γ ∈ ξ ∧ ∃ q ∈ apply F ξ, poset.Le r q := by
      intro γ hγ
      obtain ⟨H, hH, hpH⟩ := exists_generic M poset hpP
      have hp₀H := hH.upward hpH hp₀P hpp₀
      have hRH := (hRealUnb H hH).mp ((truth_lemma hH φUnb hρM hρN).mpr ⟨p₀, hp₀H, hp₀F⟩)
      obtain ⟨ξ, hξ1, hγξ, hξH⟩ := hRH γ hγ
      obtain ⟨q, hqF, hqH⟩ := (hFIff ξ hξ1 H hH).mp hξH
      obtain ⟨r, hrH, hrp, hrq⟩ := hH.directed hpH hqH
      exact ⟨ZFSet.pair r ξ, ZFSet.pair_mem_prod.mpr ⟨hH.subset hrH, hξ1⟩,
        r, hH.subset hrH, ξ, hξ1, rfl, hrp, hγξ, q, hqF, hrq⟩
    obtain ⟨sel, hSelM, hSelFunc, hSelSpec⟩ := b3_cohen_clubStar_sel poset hFM hFFunc hpM hStep
    obtain ⟨pMap, hpMapM, ξMap, hξMapM, hpMapFunc, hξMapFunc, hPickSpec⟩ :=
      b3_cohen_clubStar_extract_maps poset hSelM hSelFunc hSelSpec
    obtain ⟨B₀, hB₀M, hB₀Sub, hB₀Unc, pOf, hpOfM, hpOfFunc, hpOfSpec, domOf, hDomOfM, hDomOfFunc,
      hDomOfApp⟩ := b3_cohen_clubStar_build_domOf hκM hpMapM hξMapM hpMapFunc hξMapFunc hPickSpec
    obtain ⟨I, _, hISub, R, hRM, hDelta, r₀, _, J, hJM, hJSubI, hJSub, hJUnc, hr₀SubOf, hrP,
      hrLeP⟩ := b3_cohen_clubStar_pigeonhole hκM hpP hB₀M hB₀Sub hB₀Unc hpOfM hpOfFunc hpOfSpec
        hDomOfM hDomOfFunc hDomOfApp
    obtain ⟨C, hCM, hCClub, hCGuess⟩ := hLGuess J
      ((TransitiveModel.mem_powersetIn h1M).mpr ⟨hJM, hJSub⟩) hJUnc
    refine ⟨p ∪ r₀, hrP, hrLeP, ZFSet.mem_sep.mpr ⟨hrP, C, mem_clubsIn.mpr ⟨hCM, hCClub⟩,
      fun α hαC => ?_⟩⟩
    obtain ⟨hαLim, hαHit⟩ := hCGuess α hαC
    have hα1 : α ∈ aleph1In M.carrier := hCClub.1 hαC
    have hLad := hLLad α hα1 hαLim
    refine ⟨hαLim, fun β hβα t htP htr => ?_⟩
    obtain ⟨hKM, hKInf⟩ := b3_cohen_clubStar_k_inf hLM hα1 hαLim hLad hβα hJM hαHit
    exact b3_cohen_clubStar_disjoint_hit hκM hISub hRM hDelta hpOfFunc hpOfSpec hDomOfM
      hDomOfFunc hDomOfApp hJSubI hr₀SubOf hLad htP htr hKM hKInf
  -- Since `D_ok` is dense below `p₀ ∈ G`, pick `r ∈ G ∩ D_ok`!
  obtain ⟨r, hrG, hrDOk, _⟩ := hG.meets_denseBelow hp₀G hDOkM (fun p hpP hpp₀ =>
    let ⟨r, _, hrp, hrD⟩ := hDOkDense p hpP hpp₀; ⟨r, hrD, hrp⟩)
  obtain ⟨_, C, hCIn, hCProp⟩ := ZFSet.mem_sep.mp hrDOk
  obtain ⟨hCM, hCClub⟩ := mem_clubsIn.mp hCIn
  -- `C ∈ M ⊆ MG` is STILL a club in `MG` (since `ω₁^{MG} = ω₁^M`)!
  have hCClubMG : IsClubIn MG C := ⟨h1Eq.symm ▸ hCClub.1, h1Eq.symm ▸ hCClub.2.1,
    h1Eq.symm ▸ hCClub.2.2⟩
  refine ⟨C, hSub hCM, hCClubMG, fun α hαC => ?_⟩
  obtain ⟨hαLim, hαDense⟩ := hCProp α hαC
  refine ⟨hαLim, fun β hβα => ?_⟩
  -- In `M`, `{ u ∈ poset.P | ∃ n ∈ ω, β ∈ L(α)(n) ∧ ∃ q ∈ F(L(α)(n)), u ≤ q }` is dense below `r ∈
  -- G`!
  have hα1 : α ∈ aleph1In M.carrier := hCClub.1 hαC
  have hLad := hLLad α hα1 hαLim
  have hLαM : apply L α ∈ M.carrier := apply_mem hLM (TransitiveModel.trans h1M hα1)
  let D_hit := ZFSet.sep (fun u =>
      ∃ n ∈ ZFSet.omega, ∃ ξ ∈ aleph1In M.carrier, ZFSet.pair n ξ ∈ apply L α ∧ β ∈ ξ ∧
        ∃ S ∈ ran F, ZFSet.pair ξ S ∈ F ∧ ∃ q ∈ S, poset.Le u q) poset.P
  have hDHitM : D_hit ∈ M.carrier := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ n ∈ ρ 1, ∃ ξ ∈ ρ 2, ZFSet.pair n ξ ∈ ρ 3 ∧ ρ 4 ∈ ξ ∧
          ∃ S ∈ ran (ρ 5), ZFSet.pair ξ S ∈ ρ 5 ∧ ∃ q ∈ S, ZFSet.pair (ρ 0) q ∈ ρ 6) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.pair_mem 1 0 5).and
        ((PureDelta0.mem 6 0).and (PureDelta0.bex_ran 7
          ((PureDelta0.pair_mem 1 0 8).and (PureDelta0.bex 0 (PureDelta0.pair_mem 4 0 10)))))))
    have hD1 := hRaw.toDefinable1 (M := M.carrier)
      [ZFSet.omega, aleph1In M.carrier, apply L α, β, F, poset.le] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl | rfl
        · exact hW
        · exact h1M
        · exact hLαM
        · exact TransitiveModel.trans (TransitiveModel.trans h1M hα1) hβα
        · exact hFM
        · exact poset.le_mem)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ, ForcingPoset.Le]) poset.P_mem
  have hDHitDense : ∀ t ∈ poset.P, poset.Le t r → ∃ u ∈ poset.P, poset.Le u t ∧ u ∈ D_hit := by
    intro t htP htr
    obtain ⟨u, huP, hut, n, hnW, hβl, q, hqF, huq⟩ := hαDense β hβα t htP htr
    have hξ1 : apply (apply L α) n ∈ aleph1In M.carrier :=
      isOrdinal_aleph1In.isTransitive _ hα1 (apply_mem_codomain hLad.2.1 hnW)
    have hFapp :=
      pair_apply_mem (isFunction_of_isFunc hFFunc) ((dom_eq_of_isFunc hFFunc).symm ▸ hξ1)
    exact ⟨u, huP, hut, ZFSet.mem_sep.mpr ⟨huP, n, hnW, apply (apply L α) n, hξ1,
      pair_apply_mem (isFunction_of_isFunc hLad.2.1) ((dom_eq_of_isFunc hLad.2.1).symm ▸ hnW),
      hβl, apply F (apply (apply L α) n), mem_ran.mpr ⟨_, hFapp⟩, hFapp, q, hqF, huq⟩⟩
  obtain ⟨u, huG, huD, _⟩ := hG.meets_denseBelow hrG hDHitM (fun t htP htr =>
    let ⟨u, _, hut, huD⟩ := hDHitDense t htP htr; ⟨u, huD, hut⟩)
  obtain ⟨_, n, hnW, ξ, hξ1, hnξ, hβξ, S, _, hFS, q, hqS, huq⟩ := ZFSet.mem_sep.mp huD
  have hξEq : apply (apply L α) n = ξ := apply_eq_of_mem (isFunction_of_isFunc hLad.2.1) hnξ
  have hSEq : S = apply F ξ := (apply_eq_of_mem (isFunction_of_isFunc hFFunc) hFS).symm
  have hqP : q ∈ poset.P :=
    ((mem_antichainsIn poset).mp (apply_mem_codomain hFFunc hξ1)).2.1 (hSEq ▸ hqS)
  have hqG : q ∈ G := hG.upward huG hqP huq
  have hξA : ξ ∈ A := by
    rw [← hAeq]; exact (hFIff ξ hξ1 G hG).mpr ⟨q, hSEq ▸ hqS, hqG⟩
  exact ⟨n, hnW, hξEq.symm ▸ hβξ, hξEq.symm ▸ hξA⟩

/-- Helper for `cohenPoset_preserves_hasCCC`: formula characterizing an uncountable antichain in
`Q`. -/
private theorem b3_cohen_ccc_formula (M : CTM.{u}) {κ σ : ZFSet.{u}} (hκM : κ ∈ M.carrier)
    (Q : ForcingPoset M.carrier) (hσM : σ ∈ M.carrier)
    (hσName : IsName (cohenPoset M.carrier κ hκM).P σ) :
    let poset := cohenPoset M.carrier κ hκM
    ∃ φAnti : ZFFormula, ∃ ρ : ℕ → ZFSet.{u},
      (∀ i, ρ i ∈ M.carrier) ∧ (∀ i, IsName poset.P (ρ i)) ∧
      ∀ H : Set ZFSet.{u}, IsGeneric poset H →
        (Realize (genericExtension M.carrier poset.P H) φAnti (val H ∘ ρ) ↔
          (∀ α ∈ aleph1In M.carrier, ∃ q ∈ Q.P, ZFSet.pair α q ∈ val H σ) ∧
          (∀ α ∈ aleph1In M.carrier, ∀ β ∈ aleph1In M.carrier, ∀ q₁ ∈ Q.P, ∀ q₂ ∈ Q.P,
            ZFSet.pair α q₁ ∈ val H σ → ZFSet.pair β q₂ ∈ val H σ → α ≠ β →
              ¬ Q.Compat q₁ q₂)) := by
  let poset := cohenPoset M.carrier κ hκM
  have : TransitiveModel M.carrier := M.model
  have h1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  let φAnti : ZFFormula :=
    (ZFFormula.ball 0 (ZFFormula.bex 2 (ZFFormula.bex 5 (ZFFormula.isPair 2 1 0)))).and
    (ZFFormula.ball 0 (ZFFormula.ball 1 (ZFFormula.ball 3 (ZFFormula.ball 4
      ((ZFFormula.bex 7 (ZFFormula.isPair 4 2 0)).imp
        ((ZFFormula.bex 7 (ZFFormula.isPair 3 1 0)).imp
          ((ZFFormula.eq 3 2).not.imp
            (ZFFormula.ball 5
              (((ZFFormula.pairMemF 0 2 7).and (ZFFormula.pairMemF 0 1 7)).not)))))))))
  let ρ : ℕ → ZFSet.{u} :=
    envCons (check poset.one (aleph1In M.carrier))
      (envCons (check poset.one Q.P) (envCons (check poset.one Q.le) (envCons σ (fun _ => ∅))))
  have hρM : ∀ i, ρ i ∈ M.carrier := fun
    | 0 => check_mem poset.one_mem h1M
    | 1 => check_mem poset.one_mem Q.P_mem
    | 2 => check_mem poset.one_mem Q.le_mem
    | 3 => hσM
    | _ + 4 => TransitiveModel.empty_mem M.carrier
  have hρN : ∀ i, IsName poset.P (ρ i) := fun
    | 0 => isName_check poset.one_mem_P _ | 1 => isName_check poset.one_mem_P _
    | 2 => isName_check poset.one_mem_P _ | 3 => hσName | _ + 4 => isName_empty poset.P
  have hReal : ∀ H : Set ZFSet.{u}, IsGeneric poset H →
      (Realize (genericExtension M.carrier poset.P H) φAnti (val H ∘ ρ) ↔
        (∀ α ∈ aleph1In M.carrier, ∃ q ∈ Q.P, ZFSet.pair α q ∈ val H σ) ∧
        (∀ α ∈ aleph1In M.carrier, ∀ β ∈ aleph1In M.carrier, ∀ q₁ ∈ Q.P, ∀ q₂ ∈ Q.P,
          ZFSet.pair α q₁ ∈ val H σ → ZFSet.pair β q₂ ∈ val H σ → α ≠ β →
            ¬ Q.Compat q₁ q₂)) := by
    intro H hH
    have : TransitiveModel (M.extend poset hH).carrier := (M.extend poset hH).model
    have hTransH := isTransitiveClass_genericExtension M.model.trans poset.P H
    have hSubH : M.carrier ⊆ genericExtension M.carrier poset.P H :=
      subset_genericExtension poset hH.one_mem
    have hσH : val H σ ∈ genericExtension M.carrier poset.P H := ⟨σ, hσM, hσName, rfl⟩
    dsimp only [φAnti]
    rw [realize_and,
      realize_ball_of_transitive hTransH (by simpa [ρ, val_check hH.one_mem] using hSubH h1M),
      realize_ball_of_transitive hTransH (by simpa [ρ, val_check hH.one_mem] using hSubH h1M)]
    simp only [Function.comp_apply, ρ, envCons_zero, val_check hH.one_mem]
    refine and_congr (forall_congr' fun α => imp_congr_right fun _ => ?_)
      (forall_congr' fun α => imp_congr_right fun _ => ?_)
    · rw [realize_bex_of_transitive hTransH (by simpa [val_check hH.one_mem] using hSubH Q.P_mem)]
      simp only [envCons_zero, envCons_succ, Function.comp_apply, val_check hH.one_mem]
      refine exists_congr fun q => and_congr_right fun _ => ?_
      rw [realize_bex_of_transitive hTransH (by simpa using hσH)]
      simp only [envCons_zero, envCons_succ, Function.comp_apply]
      exact ⟨fun ⟨pr, hpr, hp⟩ => by
          have := (ZFFormula.realize_isPair hTransH (hTransH hσH hpr)).mp hp
          simpa [envCons_zero, envCons_succ] using this ▸ hpr,
        fun hmem => ⟨ZFSet.pair α q, hmem,
          (ZFFormula.realize_isPair hTransH (hTransH hσH hmem)).mpr (by simp)⟩⟩
    · rw [realize_ball_of_transitive hTransH (by simpa [val_check hH.one_mem] using hSubH h1M)]
      simp only [envCons_zero, envCons_succ, Function.comp_apply, val_check hH.one_mem]
      refine forall_congr' fun β => imp_congr_right fun _ => ?_
      rw [realize_ball_of_transitive hTransH (by simpa [val_check hH.one_mem] using hSubH Q.P_mem)]
      simp only [envCons_zero, envCons_succ, Function.comp_apply, val_check hH.one_mem]
      refine forall_congr' fun q₁ => imp_congr_right fun _ => ?_
      rw [realize_ball_of_transitive hTransH (by simpa [val_check hH.one_mem] using hSubH Q.P_mem)]
      simp only [envCons_zero, envCons_succ, Function.comp_apply, val_check hH.one_mem]
      refine forall_congr' fun q₂ => imp_congr_right fun _ => ?_
      rw [realize_imp, realize_imp, realize_imp, realize_not, realize_eq,
        realize_bex_of_transitive hTransH (by simpa using hσH),
        realize_bex_of_transitive hTransH (by simpa using hσH),
        realize_ball_of_transitive hTransH (by simpa [val_check hH.one_mem] using hSubH Q.P_mem)]
      simp only [envCons_zero, envCons_succ, Function.comp_apply, val_check hH.one_mem]
      have hP1 : (∃ pr ∈ val H σ, Realize (genericExtension M.carrier poset.P H) (isPair 4 2 0)
            (envCons pr (envCons q₂ (envCons q₁ (envCons β (envCons α (val H ∘ ρ))))))) ↔
          ZFSet.pair α q₁ ∈ val H σ :=
        ⟨fun ⟨pr, hpr, hp⟩ => by
            have := (ZFFormula.realize_isPair hTransH (hTransH hσH hpr)).mp hp
            simpa [envCons_zero, envCons_succ] using this ▸ hpr,
         fun hm => ⟨ZFSet.pair α q₁, hm,
            (ZFFormula.realize_isPair hTransH (hTransH hσH hm)).mpr (by simp)⟩⟩
      have hP2 : (∃ pr ∈ val H σ, Realize (genericExtension M.carrier poset.P H) (isPair 3 1 0)
            (envCons pr (envCons q₂ (envCons q₁ (envCons β (envCons α (val H ∘ ρ))))))) ↔
          ZFSet.pair β q₂ ∈ val H σ :=
        ⟨fun ⟨pr, hpr, hp⟩ => by
            have := (ZFFormula.realize_isPair hTransH (hTransH hσH hpr)).mp hp
            simpa [envCons_zero, envCons_succ] using this ▸ hpr,
         fun hm => ⟨ZFSet.pair β q₂, hm,
            (ZFFormula.realize_isPair hTransH (hTransH hσH hm)).mpr (by simp)⟩⟩
      refine imp_congr hP1 (imp_congr hP2 (imp_congr_right fun _ => ?_))
      change (∀ w ∈ Q.P, Realize (M.extend poset hH).carrier _ _) ↔ ¬ Q.Compat q₁ q₂
      simp only [ForcingPoset.Compat, not_exists, not_and]
      refine forall_congr' fun w => imp_congr_right fun _ => ?_
      have hQleH : Q.le ∈ (M.extend poset hH).carrier :=
        subset_genericExtension poset hH.one_mem Q.le_mem
      rw [realize_not, realize_and,
        realize_pairMemF (M := (M.extend poset hH).carrier)
          (by simpa [ρ, val_check hH.one_mem] using hQleH),
        realize_pairMemF (M := (M.extend poset hH).carrier)
          (by simpa [ρ, val_check hH.one_mem] using hQleH)]
      simp only [envCons_zero, envCons_succ, Function.comp_apply, val_check hH.one_mem,
        ForcingPoset.Le, not_and]
  exact ⟨φAnti, ρ, hρM, hρN, hReal⟩

/-- Helper for `cohenPoset_preserves_hasCCC`: construct selection function `sel : ω₁ → P × Q`. -/
private theorem b3_cohen_ccc_build_sel (M : CTM.{u}) {κ σ p₀ F : ZFSet.{u}} (hκM : κ ∈ M.carrier)
    (Q : ForcingPoset M.carrier) (hp₀P : p₀ ∈ (cohenPoset M.carrier κ hκM).P)
    (hFFuns : F ∈ TransitiveModel.funsIn M.carrier (ZFSet.prod (aleph1In M.carrier) Q.P)
      (antichainsIn M.carrier (cohenPoset M.carrier κ hκM)))
    (hFIff : ∀ z ∈ ZFSet.prod (aleph1In M.carrier) Q.P, ∀ H : Set ZFSet.{u},
      IsGeneric (cohenPoset M.carrier κ hκM) H →
      (z ∈ val H σ ↔ ∃ t ∈ apply F z, t ∈ H))
    (hWitness : ∀ α ∈ aleph1In M.carrier, ∃ H : Set ZFSet.{u},
      IsGeneric (cohenPoset M.carrier κ hκM) H ∧ p₀ ∈ H ∧
      ∃ q ∈ Q.P, ZFSet.pair α q ∈ val H σ) :
    let poset := cohenPoset M.carrier κ hκM
    ∃ sel ∈ M.carrier, ZFSet.IsFunc (aleph1In M.carrier) (ZFSet.prod poset.P Q.P) sel ∧
      ∀ α ∈ aleph1In M.carrier, ∀ r ∈ poset.P, ∀ q ∈ Q.P,
        ZFSet.pair α (ZFSet.pair r q) ∈ sel →
        poset.Le r p₀ ∧ ∃ t ∈ apply F (ZFSet.pair α q), poset.Le r t := by
  let poset := cohenPoset M.carrier κ hκM
  have : TransitiveModel M.carrier := M.model
  have h1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hp₀M : p₀ ∈ M.carrier := TransitiveModel.trans poset.P_mem hp₀P
  have h1QM : ZFSet.prod (aleph1In M.carrier) Q.P ∈ M.carrier :=
    TransitiveModel.prod_mem h1M Q.P_mem
  obtain ⟨hFM, hFFunc⟩ := (TransitiveModel.mem_funsIn h1QM (antichainsIn_mem poset)).mp hFFuns
  let PQ := ZFSet.prod poset.P Q.P
  have hPQM : PQ ∈ M.carrier := TransitiveModel.prod_mem poset.P_mem Q.P_mem
  obtain ⟨δ, hδM, hδOrd, eWO, heWOM, heWOBij⟩ := exists_hasBijectionIn_ordinal (M := M.carrier) hPQM
  let Good := ZFSet.sep (fun z => ∃ α ∈ aleph1In M.carrier, ∃ pr ∈ PQ, z = ZFSet.pair α pr ∧
      ∃ r ∈ poset.P, ∃ q ∈ Q.P, pr = ZFSet.pair r q ∧ poset.Le r p₀ ∧
        ∃ S ∈ ran F, ZFSet.pair (ZFSet.pair α q) S ∈ F ∧ ∃ t ∈ S, poset.Le r t)
    (ZFSet.prod (aleph1In M.carrier) PQ)
  have hGoodM : Good ∈ M.carrier := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ α ∈ ρ 1, ∃ pr ∈ ρ 2, ρ 0 = ZFSet.pair α pr ∧
          ∃ r ∈ ρ 3, ∃ q ∈ ρ 4, pr = ZFSet.pair r q ∧ ZFSet.pair r (ρ 5) ∈ ρ 6 ∧
            ∃ aq ∈ ρ 7, aq = ZFSet.pair α q ∧
              ∃ S ∈ ran (ρ 8), ZFSet.pair aq S ∈ ρ 8 ∧ ∃ t ∈ S, ZFSet.pair r t ∈ ρ 6) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex 5 (PureDelta0.bex 7 ((PureDelta0.isPair 1 0 2).and
          ((PureDelta0.pair_mem 1 9 10).and (PureDelta0.bex 11 ((PureDelta0.isPair 4 1 0).and
            (PureDelta0.bex_ran 13 ((PureDelta0.pair_mem 1 0 14).and
              (PureDelta0.bex 0 (PureDelta0.pair_mem 4 0 13))))))))))))
    have hD1 := hRaw.toDefinable1 (M := M.carrier)
      [aleph1In M.carrier, PQ, poset.P, Q.P, p₀, poset.le, ZFSet.prod (aleph1In M.carrier) Q.P, F]
      (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
        · exact h1M
        · exact hPQM
        · exact poset.P_mem
        · exact Q.P_mem
        · exact hp₀M
        · exact poset.le_mem
        · exact h1QM
        · exact hFM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ, ForcingPoset.Le]
      refine exists_congr fun α => and_congr_right fun hα =>
        exists_congr fun pr => and_congr_right fun _ => and_congr_right fun _ =>
        exists_congr fun r => and_congr_right fun _ =>
        exists_congr fun q => and_congr_right fun hq => and_congr_right fun _ =>
        and_congr_right fun _ =>
        ⟨fun ⟨_, _, hEq, h⟩ => hEq ▸ h, fun h =>
          ⟨ZFSet.pair α q, ZFSet.pair_mem_prod.mpr ⟨hα, hq⟩, rfl, h⟩⟩)
      (TransitiveModel.prod_mem h1M hPQM)
  let sel := ZFSet.sep (fun z => ∃ α ∈ aleph1In M.carrier, ∃ pr ∈ PQ, z = ZFSet.pair α pr ∧
      ∃ i ∈ δ, ZFSet.pair i pr ∈ eWO ∧ ZFSet.pair α pr ∈ Good ∧
        ∀ j ∈ i, ∀ pr' ∈ PQ, ZFSet.pair j pr' ∈ eWO → ZFSet.pair α pr' ∉ Good)
    (ZFSet.prod (aleph1In M.carrier) PQ)
  have hSelM : sel ∈ M.carrier := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ α ∈ ρ 1, ∃ pr ∈ ρ 2, ρ 0 = ZFSet.pair α pr ∧
          ∃ i ∈ ρ 3, ZFSet.pair i pr ∈ ρ 4 ∧ ZFSet.pair α pr ∈ ρ 5 ∧
            ∀ j ∈ i, ∀ pr' ∈ ρ 2, ZFSet.pair j pr' ∈ ρ 4 → ZFSet.pair α pr' ∉ ρ 5) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex 5 ((PureDelta0.pair_mem 0 1 7).and ((PureDelta0.pair_mem 2 1 8).and
          (PureDelta0.ball 0 (PureDelta0.ball 6
            ((PureDelta0.pair_mem 1 0 9).imp (PureDelta0.pair_mem 4 0 10).not))))))))
    have hD1 := hRaw.toDefinable1 (M := M.carrier) [aleph1In M.carrier, PQ, δ, eWO, Good]
      (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem h1M hPQM)
  have hSelFunc : ZFSet.IsFunc (aleph1In M.carrier) PQ sel := by
    refine ⟨ZFSet.sep_subset, fun α hα => ?_⟩
    obtain ⟨H, hH, hp₀H, q₀, hq₀P, hαq₀H⟩ := hWitness α hα
    obtain ⟨t₀, ht₀F, ht₀H⟩ := (hFIff (ZFSet.pair α q₀) (ZFSet.pair_mem_prod.mpr ⟨hα,
      hq₀P⟩) H hH).mp hαq₀H
    obtain ⟨r₀, hr₀H, hr₀p₀, hr₀t₀⟩ := hH.directed hp₀H ht₀H
    have hFapp := pair_apply_mem (isFunction_of_isFunc hFFunc)
      ((dom_eq_of_isFunc hFFunc).symm ▸ ZFSet.pair_mem_prod.mpr ⟨hα, hq₀P⟩)
    have hpr₀In : ZFSet.pair r₀ q₀ ∈ PQ := ZFSet.pair_mem_prod.mpr ⟨hH.subset hr₀H, hq₀P⟩
    have hGood0 : ZFSet.pair α (ZFSet.pair r₀ q₀) ∈ Good := ZFSet.mem_sep.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨hα, hpr₀In⟩, α, hα, ZFSet.pair r₀ q₀, hpr₀In, rfl,
        r₀, hH.subset hr₀H, q₀, hq₀P, rfl, hr₀p₀, apply F (ZFSet.pair α q₀),
        mem_ran.mpr ⟨_, hFapp⟩, hFapp, t₀, ht₀F, hr₀t₀⟩
    obtain ⟨i₀, hi₀δ, hi₀pr⟩ := heWOBij.2.2 _ hpr₀In
    let S : Set Ordinal.{u} :=
      { rk | ∃ i ∈ δ, rk = i.rank ∧ ∃ pr ∈ PQ, ZFSet.pair i pr ∈ eWO ∧ ZFSet.pair α pr ∈ Good }
    obtain ⟨i, hiδ, hirk, pr, hprPQ, hipr, hαpr⟩ :=
      WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S
        ⟨i₀.rank, i₀, hi₀δ, rfl, ZFSet.pair r₀ q₀, hpr₀In, hi₀pr, hGood0⟩
    have hMin : ∀ j ∈ i, ∀ pr' ∈ PQ, ZFSet.pair j pr' ∈ eWO → ZFSet.pair α pr' ∉ Good :=
      fun j hj pr' hpr' hjpr' hαpr' =>
        WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) S
          ⟨j, hδOrd.isTransitive _ hiδ hj, rfl, pr', hpr', hjpr', hαpr'⟩
          (hirk ▸ ZFSet.rank_lt_of_mem hj)
    refine ⟨pr, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hα, hprPQ⟩, α, hα, pr, hprPQ, rfl,
      i, hiδ, hipr, hαpr, hMin⟩, fun pr' hpr' => ?_⟩
    obtain ⟨_, _, _, _, hpr'PQ, hp, i', hi'δ, hi'pr', hαpr', hMin'⟩ := ZFSet.mem_sep.mp hpr'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    rcases ZFSet.IsOrdinal.mem_trichotomous (hδOrd.mem hi'δ) (hδOrd.mem hiδ) with hlt | heq | hgt
    · exact (hMin i' hlt pr' hpr'PQ hi'pr' hαpr').elim
    · exact (isFunction_of_isFunc heWOBij.1.1).2 i pr' pr (heq ▸ hi'pr') hipr
    · exact (hMin' i hgt pr hprPQ hipr hαpr).elim
  refine ⟨sel, hSelM, hSelFunc, fun α _ r _ q _ hαpr => ?_⟩
  obtain ⟨_, _, _, _, _, hp, _, _, _, hGα, _⟩ := ZFSet.mem_sep.mp hαpr
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
  obtain ⟨_, _, _, _, _, hp2, r', _, q', _, hEq, hrp₀, S, _, hFS, t, htS, hrt⟩ :=
    ZFSet.mem_sep.mp hGα
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
  have hSEq : S = apply F (ZFSet.pair α q) :=
    (apply_eq_of_mem (isFunction_of_isFunc hFFunc) hFS).symm
  exact ⟨hrp₀, t, hSEq ▸ htS, hrt⟩

/-- Helper for `cohenPoset_preserves_hasCCC`: project `sel` to `f : ω₁ → P` and `h : ω₁ → Q`. -/
private theorem b3_cohen_ccc_extract_fh {M : Set ZFSet.{u}} [TransitiveModel M]
    (poset Q : ForcingPoset M) {p₀ F sel : ZFSet.{u}}
    (hSelM : sel ∈ M)
    (hSelFunc : ZFSet.IsFunc (aleph1In M) (ZFSet.prod poset.P Q.P) sel)
    (hSelSpec : ∀ α ∈ aleph1In M, ∀ r ∈ poset.P, ∀ q ∈ Q.P,
      ZFSet.pair α (ZFSet.pair r q) ∈ sel →
      poset.Le r p₀ ∧ ∃ t ∈ apply F (ZFSet.pair α q), poset.Le r t) :
    ∃ f ∈ M, ∃ h ∈ M,
      ZFSet.IsFunc (aleph1In M) poset.P f ∧ ZFSet.IsFunc (aleph1In M) Q.P h ∧
      ∀ α ∈ aleph1In M,
        poset.Le (apply f α) p₀ ∧
        ∃ t ∈ apply F (ZFSet.pair α (apply h α)), poset.Le (apply f α) t := by
  have h1M : aleph1In M ∈ M := aleph1In_mem
  let PQ := ZFSet.prod poset.P Q.P
  have hPQM : PQ ∈ M := TransitiveModel.prod_mem poset.P_mem Q.P_mem
  have h1QM : ZFSet.prod (aleph1In M) Q.P ∈ M := TransitiveModel.prod_mem h1M Q.P_mem
  let f := ZFSet.sep (fun z => ∃ α ∈ aleph1In M, ∃ r ∈ poset.P, z = ZFSet.pair α r ∧
      ∃ q ∈ Q.P, ZFSet.pair α (ZFSet.pair r q) ∈ sel) (ZFSet.prod (aleph1In M) poset.P)
  let h := ZFSet.sep (fun z => ∃ α ∈ aleph1In M, ∃ q ∈ Q.P, z = ZFSet.pair α q ∧
      ∃ r ∈ poset.P, ZFSet.pair α (ZFSet.pair r q) ∈ sel) (ZFSet.prod (aleph1In M) Q.P)
  have hfM : f ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ α ∈ ρ 1, ∃ r ∈ ρ 2, ρ 0 = ZFSet.pair α r ∧
          ∃ q ∈ ρ 3, ∃ pr ∈ ρ 4, pr = ZFSet.pair r q ∧ ZFSet.pair α pr ∈ ρ 5) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex 5 (PureDelta0.bex 7 ((PureDelta0.isPair 2 1 0).and
          (PureDelta0.pair_mem 3 0 9))))))
    have hD1 := hRaw.toDefinable1 (M := M) [aleph1In M, poset.P, Q.P, PQ, sel]
      (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl
        · exact h1M
        · exact poset.P_mem
        · exact Q.P_mem
        · exact hPQM
        · exact hSelM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
      refine exists_congr fun α => and_congr_right fun _ =>
        exists_congr fun r => and_congr_right fun hr => and_congr_right fun _ =>
        exists_congr fun q => and_congr_right fun hq =>
        ⟨fun ⟨_, _, hE, hm⟩ => hE ▸ hm, fun hm =>
          ⟨ZFSet.pair r q, ZFSet.pair_mem_prod.mpr ⟨hr, hq⟩, rfl, hm⟩⟩)
      (TransitiveModel.prod_mem h1M poset.P_mem)
  have hhM : h ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ α ∈ ρ 1, ∃ q ∈ ρ 3, ρ 0 = ZFSet.pair α q ∧
          ∃ r ∈ ρ 2, ∃ pr ∈ ρ 4, pr = ZFSet.pair r q ∧ ZFSet.pair α pr ∈ ρ 5) :=
      PureDelta0.bex 1 (PureDelta0.bex 4 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex 4 (PureDelta0.bex 7 ((PureDelta0.isPair 1 2 0).and
          (PureDelta0.pair_mem 3 0 9))))))
    have hD1 := hRaw.toDefinable1 (M := M) [aleph1In M, poset.P, Q.P, PQ, sel]
      (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl
        · exact h1M
        · exact poset.P_mem
        · exact Q.P_mem
        · exact hPQM
        · exact hSelM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
      refine exists_congr fun α => and_congr_right fun _ =>
        exists_congr fun q => and_congr_right fun hq => and_congr_right fun _ =>
        exists_congr fun r => and_congr_right fun hr =>
        ⟨fun ⟨_, _, hE, hm⟩ => hE ▸ hm, fun hm =>
          ⟨ZFSet.pair r q, ZFSet.pair_mem_prod.mpr ⟨hr, hq⟩, rfl, hm⟩⟩) h1QM
  have hfFunc : ZFSet.IsFunc (aleph1In M) poset.P f := by
    refine ⟨ZFSet.sep_subset, fun α hα => ?_⟩
    obtain ⟨pr, hαpr, hU⟩ := hSelFunc.2 α hα
    obtain ⟨r, hrP, q, hqP, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.pair_mem_prod.mp (hSelFunc.1 hαpr)).2
    refine ⟨r, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hα, hrP⟩, α, hα, r, hrP, rfl, q, hqP,
      hαpr⟩,
      fun r' hr' => ?_⟩
    obtain ⟨_, _, _, _, _, hpq, q', _, hαpr'⟩ := ZFSet.mem_sep.mp hr'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq
    exact (ZFSet.pair_inj.mp (hU _ hαpr')).1
  have hhFunc : ZFSet.IsFunc (aleph1In M) Q.P h := by
    refine ⟨ZFSet.sep_subset, fun α hα => ?_⟩
    obtain ⟨pr, hαpr, hU⟩ := hSelFunc.2 α hα
    obtain ⟨r, hrP, q, hqP, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.pair_mem_prod.mp (hSelFunc.1 hαpr)).2
    refine ⟨q, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hα, hqP⟩, α, hα, q, hqP, rfl, r, hrP,
      hαpr⟩,
      fun q' hq' => ?_⟩
    obtain ⟨_, _, _, _, _, hpq, r', _, hαpr'⟩ := ZFSet.mem_sep.mp hq'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq
    exact (ZFSet.pair_inj.mp (hU _ hαpr')).2
  refine ⟨f, hfM, h, hhM, hfFunc, hhFunc, fun α hα => ?_⟩
  obtain ⟨pr, hαpr, _⟩ := hSelFunc.2 α hα
  obtain ⟨r, hrP, q, hqP, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.pair_mem_prod.mp (hSelFunc.1 hαpr)).2
  have hfEq : apply f α = r := apply_eq_of_mem (isFunction_of_isFunc hfFunc)
    (ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hα, hrP⟩, α, hα, r, hrP, rfl, q, hqP, hαpr⟩)
  have hhEq : apply h α = q := apply_eq_of_mem (isFunction_of_isFunc hhFunc)
    (ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hα, hqP⟩, α, hα, q, hqP, rfl, r, hrP, hαpr⟩)
  rw [hfEq, hhEq]; exact hSelSpec α hα r hrP q hqP hαpr

/-- **Cohen forcing preserves `HasCCC` of any ground-model ccc poset `Q`**, via `precaliber ℵ₁`. -/
theorem cohenPoset_preserves_hasCCC (M : CTM.{u}) {κ : ZFSet.{u}} (hκM : κ ∈ M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric (cohenPoset M.carrier κ hκM) G)
    (Q : ForcingPoset M.carrier) (hQCCC : HasCCC M.carrier Q) :
    HasCCC (M.extend (cohenPoset M.carrier κ hκM) hG).carrier
      { P := Q.P, le := Q.le, one := Q.one,
        P_mem := subset_genericExtension (cohenPoset M.carrier κ hκM) hG.one_mem Q.P_mem,
        le_mem := subset_genericExtension (cohenPoset M.carrier κ hκM) hG.one_mem Q.le_mem,
        one_mem := subset_genericExtension (cohenPoset M.carrier κ hκM) hG.one_mem Q.one_mem,
        one_mem_P := Q.one_mem_P, le_subset := Q.le_subset,
        le_refl := Q.le_refl, le_trans := Q.le_trans, le_one := Q.le_one } := by
  let poset := cohenPoset M.carrier κ hκM
  let MG := (M.extend poset hG).carrier
  have : TransitiveModel M.carrier := M.model
  have : TransitiveModel MG := (M.extend poset hG).model
  have hSub : M.carrier ⊆ MG := subset_genericExtension poset hG.one_mem
  let Q' : ForcingPoset MG :=
    { P := Q.P, le := Q.le, one := Q.one,
      P_mem := hSub Q.P_mem, le_mem := hSub Q.le_mem, one_mem := hSub Q.one_mem,
      one_mem_P := Q.one_mem_P, le_subset := Q.le_subset,
      le_refl := Q.le_refl, le_trans := Q.le_trans, le_one := Q.le_one }
  have hCCC := cohenPoset_hasCCC (M := M.carrier) hκM
  have h1Eq : aleph1In MG = aleph1In M.carrier := ccc_aleph1In_eq M poset hCCC hG
  have h1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  intro A hAMG hAnti
  by_contra hAUnc
  obtain ⟨g, hgMG, hgInj⟩ := hasInjectionIn_aleph1_of_not_isCountableIn (M := MG) hAMG hAUnc
  obtain ⟨σ, hσM, hσName, rfl⟩ := hgMG
  -- Formula `φAnti` with env `[ω₁, Q.P, Q.le, σ]`: `∀ α ∈ ω₁, ∃ q ∈ Q.P, (α, q) ∈ σ` and
  -- distinct `α, β ∈ ω₁` map to incompatible elements of `Q`!
  obtain ⟨φAnti, ρ, hρM, hρN, hReal⟩ := b3_cohen_ccc_formula M hκM Q hσM hσName
  have hRealG : Realize MG φAnti (val G ∘ ρ) := (hReal G hG).mpr ⟨fun α hα => by
      obtain ⟨q, hαq, _⟩ := hgInj.1.2 α (h1Eq.symm ▸ hα)
      exact ⟨q, hAnti.1 (ZFSet.pair_mem_prod.mp (hgInj.1.1 hαq)).2, hαq⟩,
    fun α hα β hβ q₁ _ q₂ _ h1 h2 hne => by
      have hq₁A := (ZFSet.pair_mem_prod.mp (hgInj.1.1 h1)).2
      have hq₂A := (ZFSet.pair_mem_prod.mp (hgInj.1.1 h2)).2
      have hqne : q₁ ≠ q₂ := fun h => hne (hgInj.2 α (h1Eq.symm ▸ hα) β (h1Eq.symm ▸ hβ) q₁
        hq₁A h1 (h ▸ h2))
      exact hAnti.2 q₁ hq₁A q₂ hq₂A hqne⟩
  obtain ⟨p₀, hp₀G, hp₀F⟩ := (truth_lemma hG φAnti hρM hρN).mp hRealG
  have hp₀P : p₀ ∈ poset.P := hG.subset hp₀G
  have hp₀M : p₀ ∈ M.carrier := TransitiveModel.trans poset.P_mem hp₀P
  have h1QM : ZFSet.prod (aleph1In M.carrier) Q.P ∈ M.carrier :=
    TransitiveModel.prod_mem h1M Q.P_mem
  obtain ⟨F, hFFuns, _, hFIff⟩ := ccc_nice_antichain_map M poset h1QM hσM hσName
  obtain ⟨hFM, hFFunc⟩ := (TransitiveModel.mem_funsIn h1QM (antichainsIn_mem poset)).mp hFFuns
  -- Pick `f : ω₁ → poset.P` and `h : ω₁ → Q.P` in `M` with `f(α) ≤ p₀` forcing `(α, h(α)) ∈ σ`!
  obtain ⟨sel, hSelM, hSelFunc, hSelSpec⟩ := b3_cohen_ccc_build_sel M hκM Q hp₀P hFFuns hFIff
    (fun α hα => by
      obtain ⟨H, hH, hp₀H⟩ := exists_generic M poset hp₀P
      obtain ⟨q₀, hq₀P, hαq₀H⟩ :=
        ((hReal H hH).mp ((truth_lemma hH φAnti hρM hρN).mpr ⟨p₀, hp₀H, hp₀F⟩)).1 α hα
      exact ⟨H, hH, hp₀H, q₀, hq₀P, hαq₀H⟩)
  obtain ⟨f, hfM, h, hhM, hfFunc, hhFunc, hPickSpec⟩ :=
    b3_cohen_ccc_extract_fh poset Q hSelM hSelFunc hSelSpec
  -- Apply `cohenPoset_precaliber_aleph1` to `f`!
  obtain ⟨U, hUM, hUSub, hUUnc, hUCompat⟩ := cohenPoset_precaliber_aleph1 hκM hfM hfFunc
  let B := ran (restrict h U)
  have hBM : B ∈ M.carrier := ran_mem (restrict_mem hhM hUM)
  have hIncomp : ∀ α ∈ U, ∀ β ∈ U, α ≠ β → ¬ Q.Compat (apply h α) (apply h β) := by
    intro α hαU β hβU hne
    obtain ⟨hαp₀, tα, htαF, hαtα⟩ := hPickSpec α (hUSub hαU)
    obtain ⟨hβp₀, tβ, htβF, hβtβ⟩ := hPickSpec β (hUSub hβU)
    obtain ⟨w, hwP, hwα, hwβ⟩ := hUCompat α hαU β hβU
    obtain ⟨H, hH, hwH⟩ := exists_generic M poset hwP
    have hfαH := hH.upward hwH (apply_mem_codomain hfFunc (hUSub hαU)) hwα
    have hfβH := hH.upward hwH (apply_mem_codomain hfFunc (hUSub hβU)) hwβ
    have hp₀H := hH.upward hfαH hp₀P hαp₀
    have htαP := ((mem_antichainsIn poset).mp (apply_mem_codomain hFFunc
      (ZFSet.pair_mem_prod.mpr ⟨hUSub hαU, apply_mem_codomain hhFunc (hUSub hαU)⟩))).2.1 htαF
    have htβP := ((mem_antichainsIn poset).mp (apply_mem_codomain hFFunc
      (ZFSet.pair_mem_prod.mpr ⟨hUSub hβU, apply_mem_codomain hhFunc (hUSub hβU)⟩))).2.1 htβF
    have hαqH := (hFIff _ (ZFSet.pair_mem_prod.mpr ⟨hUSub hαU,
      apply_mem_codomain hhFunc (hUSub hαU)⟩)
      H hH).mpr ⟨tα, htαF, hH.upward hfαH htαP hαtα⟩
    have hβqH := (hFIff _ (ZFSet.pair_mem_prod.mpr ⟨hUSub hβU,
      apply_mem_codomain hhFunc (hUSub hβU)⟩)
      H hH).mpr ⟨tβ, htβF, hH.upward hfβH htβP hβtβ⟩
    exact ((hReal H hH).mp ((truth_lemma hH φAnti hρM hρN).mpr ⟨p₀, hp₀H, hp₀F⟩)).2
      α (hUSub hαU) β (hUSub hβU) (apply h α) (apply_mem_codomain hhFunc (hUSub hαU))
      (apply h β) (apply_mem_codomain hhFunc (hUSub hβU)) hαqH hβqH hne
  have hBAnti : Q.IsAntichain B := by
    refine ⟨fun q hq => by
      obtain ⟨α, hαq⟩ := mem_ran.mp hq
      exact (ZFSet.pair_mem_prod.mp (hhFunc.1 (mem_restrict.mp hαq).1)).2,
      fun q₁ hq₁ q₂ hq₂ hne => ?_⟩
    obtain ⟨α, hαq₁⟩ := mem_ran.mp hq₁; obtain ⟨β, hβq₂⟩ := mem_ran.mp hq₂
    obtain ⟨hαq₁', _, hαU, _, hEq1⟩ := mem_restrict.mp hαq₁
    obtain ⟨hβq₂', _, hβU, _, hEq2⟩ := mem_restrict.mp hβq₂
    obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp hEq1
    obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp hEq2
    have hq₁Eq := apply_eq_of_mem (isFunction_of_isFunc hhFunc) hαq₁'
    have hq₂Eq := apply_eq_of_mem (isFunction_of_isFunc hhFunc) hβq₂'
    have hαne : α ≠ β := fun hEq =>
      hne (hq₁Eq.symm.trans ((hEq ▸ rfl : apply h α = apply h β).trans hq₂Eq))
    exact hq₁Eq ▸ hq₂Eq ▸ hIncomp α hαU β hβU hαne
  have hUInjB : HasInjectionIn M.carrier U B := by
    refine ⟨restrict h U, restrict_mem hhM hUM, ⟨fun z hz => by
      obtain ⟨hzh, α, hαU, q, rfl⟩ := mem_restrict.mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨hαU, mem_ran.mpr ⟨α, hz⟩⟩, fun α hαU => by
      obtain ⟨q, hαq, hu⟩ := hhFunc.2 α (hUSub hαU)
      exact ⟨q, mem_restrict.mpr ⟨hαq, α, hαU, q, rfl⟩,
        fun q' hq' => hu q' (mem_restrict.mp hq').1⟩⟩, fun α hαU β hβU q _ h1 h2 => ?_⟩
    by_contra hne
    have h1Eq := apply_eq_of_mem (isFunction_of_isFunc hhFunc) (mem_restrict.mp h1).1
    have h2Eq := apply_eq_of_mem (isFunction_of_isFunc hhFunc) (mem_restrict.mp h2).1
    have hqP := apply_mem_codomain hhFunc (hUSub hαU)
    exact hIncomp α hαU β hβU hne ⟨apply h α, hqP, Q.le_refl _ hqP,
      (h1Eq.trans h2Eq.symm) ▸ Q.le_refl _ hqP⟩
  exact hUUnc (isCountableIn_of_hasInjectionIn hUM hBM hUInjB (hQCCC B hBM hBAnti))

/-- Helper for `cohenPoset_one_nsvPoset_hasCCC`: singleton embedding into `nsvProdPoset`. -/
private theorem b3_cohen_one_nsv_singleton_mem (M₀ : CTM.{u})
    {B : ZFSet.{u}} (hBM₀ : B ∈ M₀.carrier)
    {Gc : Set ZFSet.{u}}
    (hGc : IsGeneric (cohenPoset M₀.carrier (zfNat 1)
      (TransitiveModel.trans (M := M₀.carrier) TransitiveModel.omega_mem (zfNat_mem_omega 1))) Gc)
    {A : ZFSet.{u}} (hAM₁ : A ∈ (M₀.extend _ hGc).carrier)
    (hAEq : ∀ α ∈ aleph1In M₀.carrier, apply A α = apply B α ∩ cohenReal1 M₀ hGc)
    {C₀ : ZFSet.{u}} (hC₀M₀ : C₀ ∈ M₀.carrier) (hC₀Club : IsClubIn M₀.carrier C₀) :
    let poset_c := cohenPoset M₀.carrier (zfNat 1)
      (TransitiveModel.trans (M := M₀.carrier) TransitiveModel.omega_mem (zfNat_mem_omega 1))
    let M₁ := M₀.extend poset_c hGc
    have : TransitiveModel M₀.carrier := M₀.model
    have : TransitiveModel M₁.carrier := M₁.model
    let Q := nsvProdPoset M₀.carrier M₁.carrier (subset_genericExtension poset_c hGc.one_mem)
      hBM₀ (cohenReal1_mem M₀ hGc)
    let P0 := nsvPoset M₁.carrier A C₀ hAM₁ (subset_genericExtension poset_c hGc.one_mem hC₀M₀)
    ∀ p ∈ P0.P, ({ZFSet.pair (ZFSet.pair C₀ (∅ : ZFSet.{u})) p} : ZFSet.{u}) ∈ Q.P := by
  let h1NatM : zfNat.{u} 1 ∈ M₀.carrier :=
    TransitiveModel.trans (M := M₀.carrier) TransitiveModel.omega_mem (zfNat_mem_omega 1)
  let poset_c := cohenPoset M₀.carrier (zfNat 1) h1NatM
  let M₁ := M₀.extend poset_c hGc
  have : TransitiveModel M₀.carrier := M₀.model
  have : TransitiveModel M₁.carrier := M₁.model
  have hSub01 : M₀.carrier ⊆ M₁.carrier := subset_genericExtension poset_c hGc.one_mem
  have hCCC_c : HasCCC M₀.carrier poset_c := cohenPoset_hasCCC h1NatM
  have h1Eq : aleph1In M₁.carrier = aleph1In M₀.carrier := ccc_aleph1In_eq M₀ poset_c hCCC_c hGc
  let c := cohenReal1 M₀ hGc
  have hcM₁ : c ∈ M₁.carrier := cohenReal1_mem M₀ hGc
  let Q := nsvProdPoset M₀.carrier M₁.carrier hSub01 hBM₀ hcM₁
  let P0 := nsvPoset M₁.carrier A C₀ hAM₁ (hSub01 hC₀M₀)
  let idx := ZFSet.pair C₀ (∅ : ZFSet.{u})
  have hC₀In : C₀ ∈ clubsIn M₀.carrier := mem_clubsIn.mpr ⟨hC₀M₀, hC₀Club⟩
  have hIdxIn : idx ∈ nsvProdIdx M₀.carrier :=
    ZFSet.pair_mem_prod.mpr ⟨hC₀In, ZFSet.omega_zero⟩
  have hNSVBasicEq : ∀ ξ ∈ aleph1In M₀.carrier, ∀ α ∈ aleph1In M₀.carrier, ∀ k,
      nsvBasicSet A ξ α k = nsvBasicSet B ξ α k ∩ c := by
    intro ξ hξ α hα k; ext n
    simp only [nsvBasicSet_mem_iff, ZFSet.mem_inter, hAEq α hα, hAEq ξ hξ]
    tauto
  have hInQP : ∀ p ∈ P0.P, ({ZFSet.pair idx p} : ZFSet.{u}) ∈ Q.P := by
    intro p hpP
    obtain ⟨F₀, hF₀, F₁, hF₁, rfl, hDisj⟩ := (mem_nsvPoset_P hAM₁ (hSub01 hC₀M₀)).mp hpP
    have hSM₀ := nsvTriplesIn_mem (M := M₀.carrier) hC₀M₀
    have hTriEq : nsvTriplesIn M₁.carrier C₀ = nsvTriplesIn M₀.carrier C₀ := by
      ext t; simp only [mem_nsvTriplesIn, h1Eq]
    have hFinEq : nsvFinSubsetsIn M₁.carrier (nsvTriplesIn M₁.carrier C₀) =
        nsvFinSubsetsIn M₀.carrier (nsvTriplesIn M₀.carrier C₀) := by
      rw [hTriEq]; exact nsvFinSubsetsIn_eq_of_subset hSub01 hSM₀
    have hF₀M₀ : F₀ ∈ nsvFinSubsetsIn M₀.carrier (nsvTriplesIn M₀.carrier C₀) := hFinEq ▸ hF₀
    have hF₁M₀ : F₁ ∈ nsvFinSubsetsIn M₀.carrier (nsvTriplesIn M₀.carrier C₀) := hFinEq ▸ hF₁
    have hF₀All : F₀ ∈ nsvFinSubsetsIn M₀.carrier (nsvAllTriples M₀.carrier) := by
      obtain ⟨hM, hS, hFin⟩ := (mem_nsvFinSubsetsIn hSM₀).mp hF₀M₀
      exact (mem_nsvFinSubsetsIn nsvAllTriples_mem).mpr ⟨hM, fun t ht => by
        obtain ⟨ξ, hξ, α, hα, k, hk, rfl, _, _⟩ := mem_nsvTriplesIn.mp (hS ht)
        exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, hα⟩, hk⟩, hFin⟩
    have hF₁All : F₁ ∈ nsvFinSubsetsIn M₀.carrier (nsvAllTriples M₀.carrier) := by
      obtain ⟨hM, hS, hFin⟩ := (mem_nsvFinSubsetsIn hSM₀).mp hF₁M₀
      exact (mem_nsvFinSubsetsIn nsvAllTriples_mem).mpr ⟨hM, fun t ht => by
        obtain ⟨ξ, hξ, α, hα, k, hk, rfl, _, _⟩ := mem_nsvTriplesIn.mp (hS ht)
        exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, hα⟩, hk⟩, hFin⟩
    have hpAll : ZFSet.pair F₀ F₁ ∈ nsvAllConds M₀.carrier :=
      ZFSet.pair_mem_prod.mpr ⟨hF₀All, hF₁All⟩
    have hpM₀ : ZFSet.pair F₀ F₁ ∈ M₀.carrier := TransitiveModel.trans nsvAllConds_mem hpAll
    have hSingRaw : ({ZFSet.pair idx (ZFSet.pair F₀ F₁)} : ZFSet.{u}) ∈ nsvProdRaw M₀.carrier := by
      rw [mem_nsvProdRaw (M := M₀.carrier)]
      refine ⟨(mem_finPartialFunsIn nsvProdIdx_mem nsvAllConds_mem).mpr
        ⟨TransitiveModel.singleton_mem (TransitiveModel.pair_mem
          (TransitiveModel.trans nsvProdIdx_mem hIdxIn) hpM₀),
        fun z hz => by
          rw [ZFSet.mem_singleton.mp hz]; exact ZFSet.pair_mem_prod.mpr ⟨hIdxIn, hpAll⟩,
        ⟨fun z hz => ⟨idx, ZFSet.pair F₀ F₁, ZFSet.mem_singleton.mp hz⟩,
         fun x y₁ y₂ h1 h2 => (ZFSet.pair_inj.mp ((ZFSet.mem_singleton.mp h1).trans
           (ZFSet.mem_singleton.mp h2).symm)).2⟩, ?_⟩, fun i _ C n hiEq F₀' F₁' hmem => ?_⟩
      · have hDomEq : dom ({ZFSet.pair idx (ZFSet.pair F₀ F₁)} : ZFSet.{u}) = {idx} := by
          ext x; simp only [mem_dom, ZFSet.mem_singleton, ZFSet.pair_inj]
          exact ⟨fun ⟨_, h, _⟩ => h, fun h => ⟨ZFSet.pair F₀ F₁, h, rfl⟩⟩
        rw [hDomEq]
        exact isFiniteIn_insert (TransitiveModel.trans nsvProdIdx_mem hIdxIn)
          (TransitiveModel.empty_mem M₀.carrier) isFiniteIn_empty
      · obtain ⟨hiIdx, hFF⟩ := ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp hmem)
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hiEq.symm.trans hiIdx)
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hFF
        exact ⟨((mem_nsvFinSubsetsIn hSM₀).mp hF₀M₀).2.1,
          ((mem_nsvFinSubsetsIn hSM₀).mp hF₁M₀).2.1⟩
    refine (mem_nsvProdP (M₀ := M₀.carrier)).mpr ⟨hSingRaw, fun n hnBad hnc => ?_⟩
    obtain ⟨_, i, F₀', F₁', hmem, t₀, ht₀, t₁, ht₁,
      ⟨ξ₀, α₀, k₀, ht₀Eq, h0⟩, ⟨ξ₁, α₁, k₁, ht₁Eq, h1⟩⟩ := ZFSet.mem_sep.mp hnBad
    obtain ⟨_, hFF⟩ := ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp hmem)
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hFF
    have hξ₀1 : ξ₀ ∈ aleph1In M₀.carrier := by
      obtain ⟨ξ', hξ', α', _, k', _, hE, _, _⟩ := mem_nsvTriplesIn.mp
        (((mem_nsvFinSubsetsIn hSM₀).mp hF₀M₀).2.1 ht₀)
      exact (ZFSet.pair_inj.mp (ZFSet.pair_inj.mp (ht₀Eq.symm.trans hE)).1).1.symm ▸ hξ'
    have hα₀1 : α₀ ∈ aleph1In M₀.carrier := by
      obtain ⟨ξ', _, α', hα', k', _, hE, _, _⟩ := mem_nsvTriplesIn.mp
        (((mem_nsvFinSubsetsIn hSM₀).mp hF₀M₀).2.1 ht₀)
      exact (ZFSet.pair_inj.mp (ZFSet.pair_inj.mp (ht₀Eq.symm.trans hE)).1).2.symm ▸ hα'
    have hξ₁1 : ξ₁ ∈ aleph1In M₀.carrier := by
      obtain ⟨ξ', hξ', α', _, k', _, hE, _, _⟩ := mem_nsvTriplesIn.mp
        (((mem_nsvFinSubsetsIn hSM₀).mp hF₁M₀).2.1 ht₁)
      exact (ZFSet.pair_inj.mp (ZFSet.pair_inj.mp (ht₁Eq.symm.trans hE)).1).1.symm ▸ hξ'
    have hα₁1 : α₁ ∈ aleph1In M₀.carrier := by
      obtain ⟨ξ', _, α', hα', k', _, hE, _, _⟩ := mem_nsvTriplesIn.mp
        (((mem_nsvFinSubsetsIn hSM₀).mp hF₁M₀).2.1 ht₁)
      exact (ZFSet.pair_inj.mp (ZFSet.pair_inj.mp (ht₁Eq.symm.trans hE)).1).2.symm ▸ hα'
    have h0A : n ∈ nsvBasicSet A ξ₀ α₀ k₀ := by
      rw [hNSVBasicEq ξ₀ hξ₀1 α₀ hα₀1 k₀]; exact ZFSet.mem_inter.mpr ⟨h0, hnc⟩
    have h1A : n ∈ nsvBasicSet A ξ₁ α₁ k₁ := by
      rw [hNSVBasicEq ξ₁ hξ₁1 α₁ hα₁1 k₁]; exact ZFSet.mem_inter.mpr ⟨h1, hnc⟩
    exact hDisj t₀ ht₀ t₁ ht₁ ξ₀ α₀ k₀ ht₀Eq ξ₁ α₁ k₁ ht₁Eq n h0A h1A
  exact hInQP

/-- Helper: in `M₁ = M₀[Add(ω, 1)]`, for every club `C₀ ∈ clubsIn M₀`, `nsvPoset M₁ A C₀` has CCC
(by embedding into the `(C₀, 0)`-coordinate of `nsvProdPoset`). -/
theorem cohenPoset_one_nsvPoset_hasCCC (M₀ : CTM.{u})
    {B : ZFSet.{u}} (hBM₀ : B ∈ M₀.carrier) (hBTower : IsIncOmega1TowerIn M₀.carrier B)
    {Gc : Set ZFSet.{u}}
    (hGc : IsGeneric (cohenPoset M₀.carrier (zfNat 1)
      (TransitiveModel.trans (M := M₀.carrier) TransitiveModel.omega_mem (zfNat_mem_omega 1))) Gc)
    {A : ZFSet.{u}} (hAM₁ : A ∈ (M₀.extend _ hGc).carrier)
    (hAEq : ∀ α ∈ aleph1In M₀.carrier, apply A α = apply B α ∩ cohenReal1 M₀ hGc)
    {C₀ : ZFSet.{u}} (hC₀M₀ : C₀ ∈ M₀.carrier) (hC₀Club : IsClubIn M₀.carrier C₀) :
    HasCCC (M₀.extend _ hGc).carrier
      (nsvPoset (M₀.extend _ hGc).carrier A C₀ hAM₁
        (subset_genericExtension _ hGc.one_mem hC₀M₀)) := by
  let h1NatM : zfNat.{u} 1 ∈ M₀.carrier :=
    TransitiveModel.trans (M := M₀.carrier) TransitiveModel.omega_mem (zfNat_mem_omega 1)
  let poset_c := cohenPoset M₀.carrier (zfNat 1) h1NatM
  let M₁ := M₀.extend poset_c hGc
  have : TransitiveModel M₀.carrier := M₀.model
  have : TransitiveModel M₁.carrier := M₁.model
  have hSub01 : M₀.carrier ⊆ M₁.carrier := subset_genericExtension poset_c hGc.one_mem
  have hCCC_c : HasCCC M₀.carrier poset_c := cohenPoset_hasCCC h1NatM
  have h1Eq : aleph1In M₁.carrier = aleph1In M₀.carrier := ccc_aleph1In_eq M₀ poset_c hCCC_c hGc
  let c := cohenReal1 M₀ hGc
  have hcM₁ : c ∈ M₁.carrier := cohenReal1_mem M₀ hGc
  have hcSub : c ⊆ ZFSet.omega := fun n hn => ((mem_cohenReal1_iff M₀ hGc).mp hn).1
  let Q := nsvProdPoset M₀.carrier M₁.carrier hSub01 hBM₀ hcM₁
  have hQCCC : HasCCC M₁.carrier Q := nsvProdPoset_hasCCC M₀ hBM₀ hBTower hGc
  let P0 := nsvPoset M₁.carrier A C₀ hAM₁ (hSub01 hC₀M₀)
  -- Embed `p ∈ P0.P` as the singleton function `{(pair C₀ ∅, p)} ∈ Q.P`!
  let idx := ZFSet.pair C₀ (∅ : ZFSet.{u})
  have hC₀In : C₀ ∈ clubsIn M₀.carrier := mem_clubsIn.mpr ⟨hC₀M₀, hC₀Club⟩
  have hIdxIn : idx ∈ nsvProdIdx M₀.carrier :=
    ZFSet.pair_mem_prod.mpr ⟨hC₀In, ZFSet.omega_zero⟩
  have hIdxM₁ : idx ∈ M₁.carrier :=
    hSub01 (TransitiveModel.pair_mem hC₀M₀ (TransitiveModel.empty_mem M₀.carrier))
  -- Check that `{(idx, p)} ∈ Q.P` for every `p ∈ P0.P` and preserves incompatibility!
  have hNSVBasicEq : ∀ ξ ∈ aleph1In M₀.carrier, ∀ α ∈ aleph1In M₀.carrier, ∀ k,
      nsvBasicSet A ξ α k = nsvBasicSet B ξ α k ∩ c := by
    intro ξ hξ α hα k; ext n
    simp only [nsvBasicSet_mem_iff, ZFSet.mem_inter, hAEq α hα, hAEq ξ hξ]
    tauto
  have hInQP : ∀ p ∈ P0.P, ({ZFSet.pair idx p} : ZFSet.{u}) ∈ Q.P :=
    b3_cohen_one_nsv_singleton_mem M₀ hBM₀ hGc hAM₁ hAEq hC₀M₀ hC₀Club
  -- Now map any antichain `X` in `P0` injectively to an antichain in `Q`!
  intro X hXM₁ hXAnti
  let emb := ZFSet.sep (fun z => ∃ p ∈ X, ∃ q ∈ Q.P, z = ZFSet.pair p q ∧
      (∀ w ∈ q, w = ZFSet.pair idx p) ∧ ZFSet.pair idx p ∈ q) (ZFSet.prod X Q.P)
  have hEmbM : emb ∈ M₁.carrier := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ p ∈ ρ 1, ∃ q ∈ ρ 2, ρ 0 = ZFSet.pair p q ∧
          (∀ w ∈ q, w = ZFSet.pair (ρ 3) p) ∧ ZFSet.pair (ρ 3) p ∈ q) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        ((PureDelta0.ball 0 (PureDelta0.isPair 6 2 0)).and (PureDelta0.pair_mem 5 1 0))))
    have hD1 := hRaw.toDefinable1 (M := M₁.carrier) [X, Q.P, idx] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl
      · exact hXM₁
      · exact Q.P_mem
      · exact hIdxM₁)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem hXM₁ Q.P_mem)
  have hEmbInj : IsInjection X Q.P emb := by
    refine ⟨⟨ZFSet.sep_subset, fun p hp => ?_⟩, fun p₁ hp₁ p₂ hp₂ q _ h1 h2 => ?_⟩
    · have hqIn : ({ZFSet.pair idx p} : ZFSet.{u}) ∈ Q.P := hInQP p (hXAnti.1 hp)
      refine ⟨{ZFSet.pair idx p}, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp, hqIn⟩,
        p, hp, {ZFSet.pair idx p}, hqIn, rfl, fun w hw => ZFSet.mem_singleton.mp hw,
        ZFSet.mem_singleton.mpr rfl⟩, fun q' hq' => ?_⟩
      obtain ⟨_, _, _, _, _, hpq, hall, hmem⟩ := ZFSet.mem_sep.mp hq'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq
      ext w; rw [ZFSet.mem_singleton]; exact ⟨hall w, fun h => h ▸ hmem⟩
    · obtain ⟨_, _, _, _, _, hp1, hall1, _⟩ := ZFSet.mem_sep.mp h1
      obtain ⟨_, _, _, _, _, hp2, _, hmem2⟩ := ZFSet.mem_sep.mp h2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2
      exact (ZFSet.pair_inj.mp (hall1 _ hmem2)).2.symm
  let Y := ran emb
  have hYM : Y ∈ M₁.carrier := ran_mem hEmbM
  have hYAnti : Q.IsAntichain Y := by
    refine ⟨fun q hq => by
      obtain ⟨p, hpq⟩ := mem_ran.mp hq
      exact (ZFSet.pair_mem_prod.mp (hEmbInj.1.1 hpq)).2, fun q₁ hq₁ q₂ hq₂ hne hComp => ?_⟩
    obtain ⟨p₁, h1⟩ := mem_ran.mp hq₁; obtain ⟨p₂, h2⟩ := mem_ran.mp hq₂
    have hp₁X := (ZFSet.pair_mem_prod.mp (hEmbInj.1.1 h1)).1
    have hp₂X := (ZFSet.pair_mem_prod.mp (hEmbInj.1.1 h2)).1
    have hpne : p₁ ≠ p₂ := fun h => hne ((isFunction_of_isFunc hEmbInj.1).2 p₁ q₁ q₂ h1 (h ▸ h2))
    obtain ⟨_, _, _, _, _, heq1, hall1, hmem1⟩ := ZFSet.mem_sep.mp h1
    obtain ⟨_, _, _, _, _, heq2, hall2, hmem2⟩ := ZFSet.mem_sep.mp h2
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq1; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq2
    have hq₁Eq : q₁ = {ZFSet.pair idx p₁} := ZFSet.ext fun w => by
      rw [ZFSet.mem_singleton]; exact ⟨hall1 w, fun h => h ▸ hmem1⟩
    have hq₂Eq : q₂ = {ZFSet.pair idx p₂} := ZFSet.ext fun w => by
      rw [ZFSet.mem_singleton]; exact ⟨hall2 w, fun h => h ▸ hmem2⟩
    -- From `Q.Compat q₁ q₂`, deduce `P0.Compat p₁ p₂`!
    obtain ⟨F₀, hF₀, F₁, hF₁, hp₁Eq, hD₁⟩ := (mem_nsvPoset_P hAM₁ (hSub01 hC₀M₀)).mp (hXAnti.1 hp₁X)
    obtain ⟨G₀, hG₀, G₁, hG₁, hp₂Eq, hD₂⟩ := (mem_nsvPoset_P hAM₁ (hSub01 hC₀M₀)).mp (hXAnti.1 hp₂X)
    have hCross := (nsvProdPoset_compat_iff hSub01 hBM₀ hcM₁
      (ZFSet.pair_mem_prod.mp (hEmbInj.1.1 h1)).2
      (ZFSet.pair_mem_prod.mp (hEmbInj.1.1 h2)).2).mp hComp
    have hCompP0 : P0.Compat p₁ p₂ := by
      rw [hp₁Eq, hp₂Eq, nsvPoset_compat_iff hAM₁ (hSub01 hC₀M₀) (hp₁Eq ▸ hXAnti.1 hp₁X)
        (hp₂Eq ▸ hXAnti.1 hp₂X)]
      have hSM₀ := nsvTriplesIn_mem (M := M₀.carrier) hC₀M₀
      have hTriEq : nsvTriplesIn M₁.carrier C₀ = nsvTriplesIn M₀.carrier C₀ := by
        ext t; simp only [mem_nsvTriplesIn, h1Eq]
      have hFinEq : nsvFinSubsetsIn M₁.carrier (nsvTriplesIn M₁.carrier C₀) =
          nsvFinSubsetsIn M₀.carrier (nsvTriplesIn M₀.carrier C₀) := by
        rw [hTriEq]; exact nsvFinSubsetsIn_eq_of_subset hSub01 hSM₀
      have hMem1 : ZFSet.pair idx (ZFSet.pair F₀ F₁) ∈ q₁ := hp₁Eq ▸ hmem1
      have hMem2 : ZFSet.pair idx (ZFSet.pair G₀ G₁) ∈ q₂ := hp₂Eq ▸ hmem2
      refine ⟨fun t₀ ht₀ t₁ ht₁ ξ₀ α₀ k₀ ht₀Eq ξ₁ α₁ k₁ ht₁Eq n hn₀ hn₁ => ?_,
        fun t₀ ht₀ t₁ ht₁ ξ₀ α₀ k₀ ht₀Eq ξ₁ α₁ k₁ ht₁Eq n hn₀ hn₁ => ?_⟩
      · have hξ₀1 : ξ₀ ∈ aleph1In M₀.carrier := by
          obtain ⟨ξ', hξ', _, _, _, _, hE, _, _⟩ := mem_nsvTriplesIn.mp
            (((mem_nsvFinSubsetsIn hSM₀).mp (hFinEq ▸ hF₀)).2.1 ht₀)
          exact (ZFSet.pair_inj.mp (ZFSet.pair_inj.mp (ht₀Eq.symm.trans hE)).1).1.symm ▸ hξ'
        have hα₀1 : α₀ ∈ aleph1In M₀.carrier := by
          obtain ⟨_, _, α', hα', _, _, hE, _, _⟩ := mem_nsvTriplesIn.mp
            (((mem_nsvFinSubsetsIn hSM₀).mp (hFinEq ▸ hF₀)).2.1 ht₀)
          exact (ZFSet.pair_inj.mp (ZFSet.pair_inj.mp (ht₀Eq.symm.trans hE)).1).2.symm ▸ hα'
        have hξ₁1 : ξ₁ ∈ aleph1In M₀.carrier := by
          obtain ⟨ξ', hξ', _, _, _, _, hE, _, _⟩ := mem_nsvTriplesIn.mp
            (((mem_nsvFinSubsetsIn hSM₀).mp (hFinEq ▸ hG₁)).2.1 ht₁)
          exact (ZFSet.pair_inj.mp (ZFSet.pair_inj.mp (ht₁Eq.symm.trans hE)).1).1.symm ▸ hξ'
        have hα₁1 : α₁ ∈ aleph1In M₀.carrier := by
          obtain ⟨_, _, α', hα', _, _, hE, _, _⟩ := mem_nsvTriplesIn.mp
            (((mem_nsvFinSubsetsIn hSM₀).mp (hFinEq ▸ hG₁)).2.1 ht₁)
          exact (ZFSet.pair_inj.mp (ZFSet.pair_inj.mp (ht₁Eq.symm.trans hE)).1).2.symm ▸ hα'
        rw [hNSVBasicEq ξ₀ hξ₀1 α₀ hα₀1 k₀, ZFSet.mem_inter] at hn₀
        rw [hNSVBasicEq ξ₁ hξ₁1 α₁ hα₁1 k₁, ZFSet.mem_inter] at hn₁
        exact hCross n (ZFSet.mem_sep.mpr ⟨hcSub hn₀.2, idx, F₀, F₁, G₀, G₁,
          hMem1, hMem2, Or.inl ⟨t₀, ht₀, t₁, ht₁, ⟨ξ₀, α₀, k₀, ht₀Eq, hn₀.1⟩,
            ⟨ξ₁, α₁, k₁, ht₁Eq, hn₁.1⟩⟩⟩) hn₀.2
      · have hξ₀1 : ξ₀ ∈ aleph1In M₀.carrier := by
          obtain ⟨ξ', hξ', _, _, _, _, hE, _, _⟩ := mem_nsvTriplesIn.mp
            (((mem_nsvFinSubsetsIn hSM₀).mp (hFinEq ▸ hG₀)).2.1 ht₀)
          exact (ZFSet.pair_inj.mp (ZFSet.pair_inj.mp (ht₀Eq.symm.trans hE)).1).1.symm ▸ hξ'
        have hα₀1 : α₀ ∈ aleph1In M₀.carrier := by
          obtain ⟨_, _, α', hα', _, _, hE, _, _⟩ := mem_nsvTriplesIn.mp
            (((mem_nsvFinSubsetsIn hSM₀).mp (hFinEq ▸ hG₀)).2.1 ht₀)
          exact (ZFSet.pair_inj.mp (ZFSet.pair_inj.mp (ht₀Eq.symm.trans hE)).1).2.symm ▸ hα'
        have hξ₁1 : ξ₁ ∈ aleph1In M₀.carrier := by
          obtain ⟨ξ', hξ', _, _, _, _, hE, _, _⟩ := mem_nsvTriplesIn.mp
            (((mem_nsvFinSubsetsIn hSM₀).mp (hFinEq ▸ hF₁)).2.1 ht₁)
          exact (ZFSet.pair_inj.mp (ZFSet.pair_inj.mp (ht₁Eq.symm.trans hE)).1).1.symm ▸ hξ'
        have hα₁1 : α₁ ∈ aleph1In M₀.carrier := by
          obtain ⟨_, _, α', hα', _, _, hE, _, _⟩ := mem_nsvTriplesIn.mp
            (((mem_nsvFinSubsetsIn hSM₀).mp (hFinEq ▸ hF₁)).2.1 ht₁)
          exact (ZFSet.pair_inj.mp (ZFSet.pair_inj.mp (ht₁Eq.symm.trans hE)).1).2.symm ▸ hα'
        rw [hNSVBasicEq ξ₀ hξ₀1 α₀ hα₀1 k₀, ZFSet.mem_inter] at hn₀
        rw [hNSVBasicEq ξ₁ hξ₁1 α₁ hα₁1 k₁, ZFSet.mem_inter] at hn₁
        exact hCross n (ZFSet.mem_sep.mpr ⟨hcSub hn₀.2, idx, F₀, F₁, G₀, G₁,
          hMem1, hMem2, Or.inr ⟨t₀, ht₀, t₁, ht₁, ⟨ξ₀, α₀, k₀, ht₀Eq, hn₀.1⟩,
            ⟨ξ₁, α₁, k₁, ht₁Eq, hn₁.1⟩⟩⟩) hn₀.2
    exact hXAnti.2 p₁ hp₁X p₂ hp₂X hpne hCompP0
  have hXInjY : HasInjectionIn M₁.carrier X Y :=
    ⟨emb, hEmbM, ⟨fun z hz => by
      obtain ⟨p, hp, q, _, rfl⟩ := ZFSet.mem_prod.mp (hEmbInj.1.1 hz)
      exact ZFSet.pair_mem_prod.mpr ⟨hp, mem_ran.mpr ⟨p, hz⟩⟩, hEmbInj.1.2⟩,
      fun p₁ hp₁ p₂ hp₂ q _ h1 h2 => hEmbInj.2 p₁ hp₁ p₂ hp₂ q
        (ZFSet.pair_mem_prod.mp (hEmbInj.1.1 h1)).2 h1 h2⟩
  exact isCountableIn_of_hasInjectionIn hXM₁ hYM hXInjY (hQCCC Y hYM hYAnti)

/-- **Model 2 Full Profile (16/16 original axioms + `ExistsNSVTowerIn`):**
forcing over `L` with `Add(ω, 1) * Add(ω, ω₂)` decides all 16 original axioms (including `♣*`)
and also satisfies `ExistsNSVTowerIn`. -/
theorem exists_ctm_model2_clubGuessingStar :
    ∃ M : CTM.{u},
      ¬ CHIn M.carrier ∧
      ContinuumEqAleph2In M.carrier ∧
      ¬ ContinuumGtAleph2In M.carrier ∧
      ¬ ContinuumGeAlephOmegaIn M.carrier ∧
      ¬ PowerContinuumGeAlephOmegaIn M.carrier ∧
      PowerAleph1EqContinuumIn M.carrier ∧
      BoundingNumberEqAleph1In M.carrier ∧
      TowerNumberEqAleph1In M.carrier ∧
      ¬ TowerNumberEqContinuumIn M.carrier ∧
      ¬ DiamondIn M.carrier ∧
      ExistsBinarySouslinTreeIn M.carrier ∧
      ClubGuessingStarIn M.carrier ∧
      SplittingNumberEqAleph1In M.carrier ∧
      ¬ PseudoIntersectionNumberEqContinuumIn M.carrier ∧
      ¬ MartinAxiomSigmaCentredIn M.carrier ∧
      ¬ MartinAxiomAleph1In M.carrier ∧
      ExistsNSVTowerIn M.carrier := by
  obtain ⟨M₀, _, hGCH₀, hDS₀, hD₀⟩ := exists_ctm_constructible.{u}
  have : TransitiveModel M₀.carrier := M₀.model
  have hCH₀ : CHIn M₀.carrier := gchIn_implies_chIn hGCH₀
  have hClub₀ : ClubGuessingStarIn M₀.carrier := diamondStarIn_implies_clubGuessingStarIn hDS₀
  obtain ⟨S₀, hS₀M, hS₀⟩ := diamondIn_implies_existsBinarySouslinTreeIn hD₀
  obtain ⟨B₀, hB₀M, hB₀⟩ := exists_incOmega1Tower_of_ch hCH₀
  -- Step 1: Add one Cohen real `c` to get `M₁ = M₀[c]` with `GCH`, `♣*`, `ST`, and NSV tower `A`.
  have h1NatM : zfNat.{u} 1 ∈ M₀.carrier :=
    TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega 1)
  let pos1 := cohenPoset M₀.carrier (zfNat 1) h1NatM
  have hCCC1 : HasCCC M₀.carrier pos1 := cohenPoset_hasCCC h1NatM
  obtain ⟨Gc, hGc, _⟩ := exists_generic M₀ pos1 pos1.one_mem_P
  let M₁ := M₀.extend pos1 hGc
  have : TransitiveModel M₁.carrier := M₁.model
  have hSub01 : M₀.carrier ⊆ M₁.carrier := subset_genericExtension pos1 hGc.one_mem
  have h1Eq01 : aleph1In M₁.carrier = aleph1In M₀.carrier := ccc_aleph1In_eq M₀ pos1 hCCC1 hGc
  have hGCH₁ : GCHIn M₁.carrier :=
    countable_forcing_preserves_gchIn M₀ pos1
      (isCountableIn_cohenPoset_of_isCountableIn h1NatM
        (isCountableIn_of_isFiniteIn h1NatM (isFiniteIn_zfNat 1))) hGc hGCH₀
  have hCH₁ : CHIn M₁.carrier := gchIn_implies_chIn hGCH₁
  have hClub₁ : ClubGuessingStarIn M₁.carrier :=
    cohenPoset_preserves_clubGuessingStarIn M₀ h1NatM hGc hClub₀
  have hS₁ : IsBinarySouslinTreeIn M₁.carrier S₀ :=
    cohenPoset_preserves_binarySouslinTree M₀ h1NatM hGc hS₀M hS₀
  obtain ⟨T₁, hT₁M, hT₁⟩ := chIn_implies_towerNumberEqAleph1In hCH₁
  obtain ⟨A, hAM₁, hATower₁, hAEq⟩ := exists_cohen_intersected_tower M₀ hB₀M hB₀ hGc
  -- Step 2: Force over `M₁` with `Add(ω, ω₂^{M₁})`.
  let pos2 := cohenPoset M₁.carrier (aleph2In M₁.carrier) aleph2In_mem
  have hCCC2 : HasCCC M₁.carrier pos2 := cohenPoset_hasCCC aleph2In_mem
  have hP2Inj : HasInjectionIn M₁.carrier pos2.P (aleph2In M₁.carrier) :=
    hasInjectionIn_cohenPoset_card aleph2In_mem isCardinalIn_aleph2In (omega_subset_alephNatIn 2)
  obtain ⟨G, hG, _⟩ := exists_generic M₁ pos2 pos2.one_mem_P
  let M₂ := M₁.extend pos2 hG
  have : TransitiveModel M₂.carrier := M₂.model
  have hSub12 : M₁.carrier ⊆ M₂.carrier := subset_genericExtension pos2 hG.one_mem
  have h1Eq12 : aleph1In M₂.carrier = aleph1In M₁.carrier := ccc_aleph1In_eq M₁ pos2 hCCC2 hG
  obtain ⟨hC2, hP1, hNotCH, hNotD⟩ := cohenPoset_aleph2_cardinal_axioms M₁ hGCH₁ hG
  obtain ⟨_, _, hNotPowGe⟩ := ccc_aleph2_poset_cardinal_bounds M₁ pos2 hCCC2 hP2Inj hGCH₁ hG
  have hB1 := cohenPoset_preserves_boundingNumberEqAleph1 M₁ hCH₁ aleph2In_mem hG
  have hT1₂ : TowerNumberEqAleph1In M₂.carrier :=
    ⟨T₁, hSub12 hT₁M, cohenPoset_preserves_omega1_tower M₁ aleph2In_mem hG hT₁M hT₁⟩
  have hNotTC := not_chIn_and_towerNumberEqAleph1In_implies_not_towerNumberEqContinuumIn hNotCH hT1₂
  have hST : ExistsBinarySouslinTreeIn M₂.carrier :=
    ⟨S₀, hSub12 (hSub01 hS₀M),
      cohenPoset_preserves_binarySouslinTree M₁ aleph2In_mem hG (hSub01 hS₀M) hS₁⟩
  have hClub : ClubGuessingStarIn M₂.carrier :=
    cohenPoset_preserves_clubGuessingStarIn M₁ aleph2In_mem hG hClub₁
  have hS1 := cohenPoset_preserves_splitting_aleph1 M₁ hCH₁ aleph2In_mem hG
  have hNotPC : ¬ PseudoIntersectionNumberEqContinuumIn M₂.carrier :=
    fun hPC => hNotTC (pseudoIntersectionNumberEqContinuumIn_implies_towerNumberEqContinuumIn hPC)
  have hNSV : ExistsNSVTowerIn M₂.carrier := by
    have hATower₂ : IsIncOmega1TowerIn M₂.carrier A := by
      refine ⟨⟨fun pr hpr => ?_, fun α hα => hATower₁.1.2 α (h1Eq12 ▸ hα)⟩,
        fun α hα => hATower₁.2.1 α (h1Eq12 ▸ hα),
        fun α hα β hβ => hATower₁.2.2 α (h1Eq12 ▸ hα) β (h1Eq12 ▸ hβ)⟩
      obtain ⟨α, hα, a, ha, rfl⟩ := ZFSet.mem_prod.mp (hATower₁.1.1 hpr)
      obtain ⟨haM₁,
        haSub⟩ := (TransitiveModel.mem_powersetIn (M := M₁.carrier) TransitiveModel.omega_mem).mp ha
      exact ZFSet.pair_mem_prod.mpr ⟨h1Eq12.symm ▸ hα,
        (TransitiveModel.mem_powersetIn TransitiveModel.omega_mem).mpr ⟨hSub12 haM₁, haSub⟩⟩
    refine ⟨A, hSub12 hAM₁, hATower₂, fun C hCM₂ hCClub => ?_⟩
    obtain ⟨C₁, hC₁M₁, hC₁Club,
      hC₁Sub⟩ := ccc_club_contains_ground_club M₁ pos2 hCCC2 hG hCM₂ hCClub
    obtain ⟨C₀, hC₀M₀, hC₀Club,
      hC₀Sub⟩ := ccc_club_contains_ground_club M₀ pos1 hCCC1 hGc hC₁M₁ hC₁Club
    have hCCC₀ := cohenPoset_one_nsvPoset_hasCCC M₀ hB₀M hB₀ hGc hAM₁ hAEq hC₀M₀ hC₀Club
    have hPres := cohenPoset_preserves_hasCCC M₁ aleph2In_mem hG
      (nsvPoset M₁.carrier A C₀ hAM₁ (hSub01 hC₀M₀)) hCCC₀
    have hPEq : nsvPosetP M₂.carrier A C₀ = nsvPosetP M₁.carrier A C₀ :=
      nsvPosetP_eq_of_aleph1_eq hSub12 h1Eq12 (hSub01 hC₀M₀)
    have hCCC₀₂ : HasCCC M₂.carrier
        (nsvPoset M₂.carrier A C₀ (hSub12 hAM₁) (hSub12 (hSub01 hC₀M₀))) := by
      intro X hXM hXAnti
      refine hPres X hXM ⟨fun p hp => by
          change p ∈ nsvPosetP M₁.carrier A C₀; rw [← hPEq]; exact hXAnti.1 hp, ?_⟩
      intro p hp q hq hne hComp
      obtain ⟨w, hwP, hwp, hwq⟩ := hComp
      have hp1 : p ∈ nsvPosetP M₁.carrier A C₀ := hPEq ▸ hXAnti.1 hp
      have hq1 : q ∈ nsvPosetP M₁.carrier A C₀ := hPEq ▸ hXAnti.1 hq
      have hw1 : w ∈ nsvPosetP M₁.carrier A C₀ := hwP
      obtain ⟨Fp0, _, Fp1, _, hpEq, _⟩ := (mem_nsvPoset_P hAM₁ (hSub01 hC₀M₀)).mp hp1
      obtain ⟨Fq0, _, Fq1, _, hqEq, _⟩ := (mem_nsvPoset_P hAM₁ (hSub01 hC₀M₀)).mp hq1
      obtain ⟨Fw0, _, Fw1, _, hwEq, _⟩ := (mem_nsvPoset_P hAM₁ (hSub01 hC₀M₀)).mp hw1
      have h1 := (nsvPoset_le_iff hAM₁ (hSub01 hC₀M₀) (hwEq ▸ hw1) (hpEq ▸ hp1)).mp
        (hwEq ▸ hpEq ▸ hwp)
      have h2 := (nsvPoset_le_iff hAM₁ (hSub01 hC₀M₀) (hwEq ▸ hw1) (hqEq ▸ hq1)).mp
        (hwEq ▸ hqEq ▸ hwq)
      have hw2 : ZFSet.pair Fw0 Fw1 ∈ nsvPosetP M₂.carrier A C₀ := by
        rw [hPEq, ← hwEq]; exact hw1
      have hle1 : (nsvPoset M₂.carrier A C₀ (hSub12 hAM₁) (hSub12 (hSub01 hC₀M₀))).Le
          (ZFSet.pair Fw0 Fw1) p := by
        rw [hpEq]
        exact (nsvPoset_le_iff (hSub12 hAM₁) (hSub12 (hSub01 hC₀M₀)) hw2
          (hpEq ▸ hXAnti.1 hp)).mpr h1
      have hle2 : (nsvPoset M₂.carrier A C₀ (hSub12 hAM₁) (hSub12 (hSub01 hC₀M₀))).Le
          (ZFSet.pair Fw0 Fw1) q := by
        rw [hqEq]
        exact (nsvPoset_le_iff (hSub12 hAM₁) (hSub12 (hSub01 hC₀M₀)) hw2
          (hqEq ▸ hXAnti.1 hq)).mpr h2
      exact hXAnti.2 p hp q hq hne ⟨ZFSet.pair Fw0 Fw1, hw2, hle1, hle2⟩
    exact nsvPoset_hasCCC_of_subset (hSub12 hAM₁) (hSub12 (hSub01 hC₀M₀)) hCM₂
      (fun x hx => hC₁Sub (hC₀Sub hx)) hCCC₀₂
  exact ⟨M₂, hNotCH, hC2,
    continuumEqAleph2In_implies_not_continuumGtAleph2In hC2,
    continuumEqAleph2In_implies_not_continuumGeAlephOmegaIn hC2,
    hNotPowGe, hP1, hB1, hT1₂, hNotTC, hNotD, hST, hClub, hS1, hNotPC,
    fun hMA => hNotPC (martinAxiomSigmaCentredIn_implies_pseudoIntersectionNumberEqContinuumIn hMA),
    fun hMA => martinAxiomAleph1In_implies_not_splittingNumberEqAleph1In hMA hS1,
    hNSV⟩

/-- **Model 3 Full Profile (16/16 original axioms + `ExistsNSVTowerIn`):**
forcing over `L` with `Add(ω, 1) * Add(ω, ℵ_ω)` decides all 16 original axioms (including `♣*`)
and also satisfies `ExistsNSVTowerIn`. -/
theorem exists_ctm_model3_clubGuessingStar :
    ∃ M : CTM.{u},
      ¬ CHIn M.carrier ∧
      ¬ ContinuumEqAleph2In M.carrier ∧
      ContinuumGtAleph2In M.carrier ∧
      ContinuumGeAlephOmegaIn M.carrier ∧
      PowerContinuumGeAlephOmegaIn M.carrier ∧
      PowerAleph1EqContinuumIn M.carrier ∧
      BoundingNumberEqAleph1In M.carrier ∧
      TowerNumberEqAleph1In M.carrier ∧
      ¬ TowerNumberEqContinuumIn M.carrier ∧
      ¬ DiamondIn M.carrier ∧
      ExistsBinarySouslinTreeIn M.carrier ∧
      ClubGuessingStarIn M.carrier ∧
      SplittingNumberEqAleph1In M.carrier ∧
      ¬ PseudoIntersectionNumberEqContinuumIn M.carrier ∧
      ¬ MartinAxiomSigmaCentredIn M.carrier ∧
      ¬ MartinAxiomAleph1In M.carrier ∧
      ExistsNSVTowerIn M.carrier := by
  obtain ⟨M₀, _, hGCH₀, hDS₀, hD₀⟩ := exists_ctm_constructible.{u}
  have : TransitiveModel M₀.carrier := M₀.model
  have hCH₀ : CHIn M₀.carrier := gchIn_implies_chIn hGCH₀
  have hClub₀ : ClubGuessingStarIn M₀.carrier := diamondStarIn_implies_clubGuessingStarIn hDS₀
  obtain ⟨S₀, hS₀M, hS₀⟩ := diamondIn_implies_existsBinarySouslinTreeIn hD₀
  obtain ⟨B₀, hB₀M, hB₀⟩ := exists_incOmega1Tower_of_ch hCH₀
  have h1NatM : zfNat.{u} 1 ∈ M₀.carrier :=
    TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega 1)
  let pos1 := cohenPoset M₀.carrier (zfNat 1) h1NatM
  have hCCC1 : HasCCC M₀.carrier pos1 := cohenPoset_hasCCC h1NatM
  obtain ⟨Gc, hGc, _⟩ := exists_generic M₀ pos1 pos1.one_mem_P
  let M₁ := M₀.extend pos1 hGc
  have : TransitiveModel M₁.carrier := M₁.model
  have hSub01 : M₀.carrier ⊆ M₁.carrier := subset_genericExtension pos1 hGc.one_mem
  have hGCH₁ : GCHIn M₁.carrier :=
    countable_forcing_preserves_gchIn M₀ pos1
      (isCountableIn_cohenPoset_of_isCountableIn h1NatM
        (isCountableIn_of_isFiniteIn h1NatM (isFiniteIn_zfNat 1))) hGc hGCH₀
  have hCH₁ : CHIn M₁.carrier := gchIn_implies_chIn hGCH₁
  have hClub₁ : ClubGuessingStarIn M₁.carrier :=
    cohenPoset_preserves_clubGuessingStarIn M₀ h1NatM hGc hClub₀
  have hS₁ : IsBinarySouslinTreeIn M₁.carrier S₀ :=
    cohenPoset_preserves_binarySouslinTree M₀ h1NatM hGc hS₀M hS₀
  obtain ⟨T₁, hT₁M, hT₁⟩ := chIn_implies_towerNumberEqAleph1In hCH₁
  obtain ⟨A, hAM₁, hATower₁, hAEq⟩ := exists_cohen_intersected_tower M₀ hB₀M hB₀ hGc
  let pos2 := cohenPoset M₁.carrier (alephOmegaIn M₁.carrier) alephOmegaIn_mem
  have hCCC2 : HasCCC M₁.carrier pos2 := cohenPoset_hasCCC alephOmegaIn_mem
  obtain ⟨G, hG, _⟩ := exists_generic M₁ pos2 pos2.one_mem_P
  let M₂ := M₁.extend pos2 hG
  have : TransitiveModel M₂.carrier := M₂.model
  have hSub12 : M₁.carrier ⊆ M₂.carrier := subset_genericExtension pos2 hG.one_mem
  have h1Eq12 : aleph1In M₂.carrier = aleph1In M₁.carrier := ccc_aleph1In_eq M₁ pos2 hCCC2 hG
  obtain ⟨hGeAω, hGt2, hPowGe⟩ := cohenPoset_alephOmega_axioms M₁ hG
  have hP1 := cohenPoset_alephOmega_powerAleph1EqContinuum M₁ hGCH₁ hG
  have hNotCH := continuumGeAlephOmegaIn_implies_not_chIn hGeAω
  have hNotC2 := continuumGeAlephOmegaIn_implies_not_continuumEqAleph2In hGeAω
  have hB1 := cohenPoset_preserves_boundingNumberEqAleph1 M₁ hCH₁ alephOmegaIn_mem hG
  have hT1₂ : TowerNumberEqAleph1In M₂.carrier :=
    ⟨T₁, hSub12 hT₁M, cohenPoset_preserves_omega1_tower M₁ alephOmegaIn_mem hG hT₁M hT₁⟩
  have hNotTC := not_chIn_and_towerNumberEqAleph1In_implies_not_towerNumberEqContinuumIn hNotCH hT1₂
  have hST : ExistsBinarySouslinTreeIn M₂.carrier :=
    ⟨S₀, hSub12 (hSub01 hS₀M),
      cohenPoset_preserves_binarySouslinTree M₁ alephOmegaIn_mem hG (hSub01 hS₀M) hS₁⟩
  have hClub : ClubGuessingStarIn M₂.carrier :=
    cohenPoset_preserves_clubGuessingStarIn M₁ alephOmegaIn_mem hG hClub₁
  have hS1 := cohenPoset_preserves_splitting_aleph1 M₁ hCH₁ alephOmegaIn_mem hG
  have hNotPC : ¬ PseudoIntersectionNumberEqContinuumIn M₂.carrier :=
    fun hPC => hNotTC (pseudoIntersectionNumberEqContinuumIn_implies_towerNumberEqContinuumIn hPC)
  have hNSV : ExistsNSVTowerIn M₂.carrier := by
    have hATower₂ : IsIncOmega1TowerIn M₂.carrier A := by
      refine ⟨⟨fun pr hpr => ?_, fun α hα => hATower₁.1.2 α (h1Eq12 ▸ hα)⟩,
        fun α hα => hATower₁.2.1 α (h1Eq12 ▸ hα),
        fun α hα β hβ => hATower₁.2.2 α (h1Eq12 ▸ hα) β (h1Eq12 ▸ hβ)⟩
      obtain ⟨α, hα, a, ha, rfl⟩ := ZFSet.mem_prod.mp (hATower₁.1.1 hpr)
      obtain ⟨haM₁,
        haSub⟩ := (TransitiveModel.mem_powersetIn (M := M₁.carrier) TransitiveModel.omega_mem).mp ha
      exact ZFSet.pair_mem_prod.mpr ⟨h1Eq12.symm ▸ hα,
        (TransitiveModel.mem_powersetIn TransitiveModel.omega_mem).mpr ⟨hSub12 haM₁, haSub⟩⟩
    refine ⟨A, hSub12 hAM₁, hATower₂, fun C hCM₂ hCClub => ?_⟩
    obtain ⟨C₁, hC₁M₁, hC₁Club,
      hC₁Sub⟩ := ccc_club_contains_ground_club M₁ pos2 hCCC2 hG hCM₂ hCClub
    obtain ⟨C₀, hC₀M₀, hC₀Club,
      hC₀Sub⟩ := ccc_club_contains_ground_club M₀ pos1 hCCC1 hGc hC₁M₁ hC₁Club
    have hCCC₀ := cohenPoset_one_nsvPoset_hasCCC M₀ hB₀M hB₀ hGc hAM₁ hAEq hC₀M₀ hC₀Club
    have hPres := cohenPoset_preserves_hasCCC M₁ alephOmegaIn_mem hG
      (nsvPoset M₁.carrier A C₀ hAM₁ (hSub01 hC₀M₀)) hCCC₀
    have hPEq : nsvPosetP M₂.carrier A C₀ = nsvPosetP M₁.carrier A C₀ :=
      nsvPosetP_eq_of_aleph1_eq hSub12 h1Eq12 (hSub01 hC₀M₀)
    have hCCC₀₂ : HasCCC M₂.carrier
        (nsvPoset M₂.carrier A C₀ (hSub12 hAM₁) (hSub12 (hSub01 hC₀M₀))) := by
      intro X hXM hXAnti
      refine hPres X hXM ⟨fun p hp => by
          change p ∈ nsvPosetP M₁.carrier A C₀; rw [← hPEq]; exact hXAnti.1 hp, ?_⟩
      intro p hp q hq hne hComp
      obtain ⟨w, hwP, hwp, hwq⟩ := hComp
      have hp1 : p ∈ nsvPosetP M₁.carrier A C₀ := hPEq ▸ hXAnti.1 hp
      have hq1 : q ∈ nsvPosetP M₁.carrier A C₀ := hPEq ▸ hXAnti.1 hq
      have hw1 : w ∈ nsvPosetP M₁.carrier A C₀ := hwP
      obtain ⟨Fp0, _, Fp1, _, hpEq, _⟩ := (mem_nsvPoset_P hAM₁ (hSub01 hC₀M₀)).mp hp1
      obtain ⟨Fq0, _, Fq1, _, hqEq, _⟩ := (mem_nsvPoset_P hAM₁ (hSub01 hC₀M₀)).mp hq1
      obtain ⟨Fw0, _, Fw1, _, hwEq, _⟩ := (mem_nsvPoset_P hAM₁ (hSub01 hC₀M₀)).mp hw1
      have h1 := (nsvPoset_le_iff hAM₁ (hSub01 hC₀M₀) (hwEq ▸ hw1) (hpEq ▸ hp1)).mp
        (hwEq ▸ hpEq ▸ hwp)
      have h2 := (nsvPoset_le_iff hAM₁ (hSub01 hC₀M₀) (hwEq ▸ hw1) (hqEq ▸ hq1)).mp
        (hwEq ▸ hqEq ▸ hwq)
      have hw2 : ZFSet.pair Fw0 Fw1 ∈ nsvPosetP M₂.carrier A C₀ := by
        rw [hPEq, ← hwEq]; exact hw1
      have hle1 : (nsvPoset M₂.carrier A C₀ (hSub12 hAM₁) (hSub12 (hSub01 hC₀M₀))).Le
          (ZFSet.pair Fw0 Fw1) p := by
        rw [hpEq]
        exact (nsvPoset_le_iff (hSub12 hAM₁) (hSub12 (hSub01 hC₀M₀)) hw2
          (hpEq ▸ hXAnti.1 hp)).mpr h1
      have hle2 : (nsvPoset M₂.carrier A C₀ (hSub12 hAM₁) (hSub12 (hSub01 hC₀M₀))).Le
          (ZFSet.pair Fw0 Fw1) q := by
        rw [hqEq]
        exact (nsvPoset_le_iff (hSub12 hAM₁) (hSub12 (hSub01 hC₀M₀)) hw2
          (hqEq ▸ hXAnti.1 hq)).mpr h2
      exact hXAnti.2 p hp q hq hne ⟨ZFSet.pair Fw0 Fw1, hw2, hle1, hle2⟩
    exact nsvPoset_hasCCC_of_subset (hSub12 hAM₁) (hSub12 (hSub01 hC₀M₀)) hCM₂
      (fun x hx => hC₁Sub (hC₀Sub hx)) hCCC₀₂
  exact ⟨M₂, hNotCH, hNotC2, hGt2, hGeAω, hPowGe, hP1, hB1, hT1₂, hNotTC,
    fun hD => hNotCH (diamondIn_implies_chIn hD), hST, hClub, hS1, hNotPC,
    fun hMA => hNotPC (martinAxiomSigmaCentredIn_implies_pseudoIntersectionNumberEqContinuumIn hMA),
    fun hMA => martinAxiomAleph1In_implies_not_splittingNumberEqAleph1In hMA hS1,
    hNSV⟩

end Part1APowersetAndCohen

/-! ## Part 1B: `Add(ω₁, κ)` Forces `♢`, `¬(ℵ_ω ≤ 2^𝔠)`, and Models 5a, 5b, 6 -/

section Part1BDiamondAndModels56

/-- Helper: convert any `PureDelta0` predicate directly into a parameter-free `DefinablePred M`. -/
private theorem b3_pureDelta0_toDefinablePred {M : Set ZFSet.{u}} [TransitiveModel M]
    {P : (ℕ → ZFSet.{u}) → Prop} (hP : PureDelta0 P) : DefinablePred M P := by
  obtain ⟨φ, _, hφ⟩ := hP
  refine ⟨φ.reindex (fun n => 2 * n), fun _ => ∅, fun _ => TransitiveModel.empty_mem M,
    fun ρ hρ => ?_⟩
  rw [realize_reindex]
  have hcomp : interleave ρ (fun _ => ∅) ∘ (fun n => 2 * n) = ρ := by
    ext i; simp [interleave]
  rw [hcomp]
  exact (hφ M TransitiveModel.trans ρ hρ).symm

/-- Helper: in any forcing extension `M[G]` where `poset.P` injects into `κ` (`κ` an infinite
cardinal in `M`), `𝒫^{M[G]}(κ)` injects into `𝒫^M(κ)`. -/
theorem b3_powerset_le_ground_of_inj (M : CTM.{u}) (poset : ForcingPoset M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric poset G) {κ : ZFSet.{u}}
    (hκM : κ ∈ M.carrier) (hκCard : IsCardinalIn M.carrier κ) (hWκ : ZFSet.omega.{u} ⊆ κ)
    (hPInj : HasInjectionIn M.carrier poset.P κ) :
    HasInjectionIn (M.extend poset hG).carrier
      (TransitiveModel.powersetIn (M.extend poset hG).carrier κ)
      (TransitiveModel.powersetIn M.carrier κ) := by
  let MG := (M.extend poset hG).carrier
  have : TransitiveModel M.carrier := M.model
  have : TransitiveModel MG := (M.extend poset hG).model
  have hSub : M.carrier ⊆ MG := subset_genericExtension poset hG.one_mem
  have hBound := forcing_powersetIn_bound M poset hG hκM
  have hPκInj : HasInjectionIn M.carrier (ZFSet.prod poset.P κ) κ :=
    hasInjectionIn_trans (TransitiveModel.prod_mem poset.P_mem hκM)
      (TransitiveModel.prod_mem hκM hκM) hκM
      (hasInjectionIn_prod_map poset.P_mem hκM hκM hκM hPInj (hasInjectionIn_refl hκM))
      (hasInjectionIn_card_prod_self hκM hκCard hWκ)
  obtain ⟨e, heM, heInj⟩ := hasInjectionIn_powersetIn_of_hasInjectionIn
    (TransitiveModel.prod_mem poset.P_mem hκM) hκM hPκInj
  exact hasInjectionIn_trans (TransitiveModel.powersetIn_mem (hSub hκM))
    (hSub (TransitiveModel.powersetIn_mem (TransitiveModel.prod_mem poset.P_mem hκM)))
    (hSub (TransitiveModel.powersetIn_mem hκM)) hBound ⟨e, hSub heM, heInj⟩

/-- Helper: if `𝔠 = ℵ₂` and `𝒫(ℵ₂)` injects into `ℵ_k` in `M`, then `¬ (ℵ_ω ≤ 2^𝔠)`. -/
theorem b3_not_powerContinuumGeAlephOmega_of_alephNat {M : Set ZFSet.{u}}
    [TransitiveModel M] {k : ℕ} (hC2 : ContinuumEqAleph2In M)
    (hPow2ToK : HasInjectionIn M (TransitiveModel.powersetIn M (aleph2In M)) (alephNatIn M k)) :
    ¬ PowerContinuumGeAlephOmegaIn M := by
  intro hGe
  have hPPWToPow2 : HasInjectionIn M
      (TransitiveModel.powersetIn M (TransitiveModel.powersetIn M ZFSet.omega))
      (TransitiveModel.powersetIn M (aleph2In M)) :=
    hasInjectionIn_powersetIn_of_hasInjectionIn
      (TransitiveModel.powersetIn_mem TransitiveModel.omega_mem) aleph2In_mem hC2.2
  have hSuccToAω : HasInjectionIn M (alephNatIn M (k + 1)) (alephOmegaIn M) :=
    hasInjectionIn_of_subset (alephNatIn_mem (k + 1)) (alephNatIn_subset_alephOmegaIn (k + 1))
  have hSuccToK : HasInjectionIn M (alephNatIn M (k + 1)) (alephNatIn M k) :=
    hasInjectionIn_trans (alephNatIn_mem (k + 1)) alephOmegaIn_mem (alephNatIn_mem k) hSuccToAω
      (hasInjectionIn_trans alephOmegaIn_mem
        (TransitiveModel.powersetIn_mem (TransitiveModel.powersetIn_mem TransitiveModel.omega_mem))
        (alephNatIn_mem k) hGe
        (hasInjectionIn_trans
          (TransitiveModel.powersetIn_mem
            (TransitiveModel.powersetIn_mem TransitiveModel.omega_mem))
          (TransitiveModel.powersetIn_mem aleph2In_mem) (alephNatIn_mem k) hPPWToPow2 hPow2ToK))
  exact not_hasInjectionIn_cardSuccIn (alephNatIn_mem k) hSuccToK

/-- Helper: in `M₀ ⊨ GCH`, `Add(ω₁, ℵ₃)` has `|𝒫^{M₁}(ℵ₂)| ≤ ℵ₅`. -/
theorem b3_addOmega1_aleph3_pow2_le_aleph5 (M₀ : CTM.{u}) (hGCH₀ : GCHIn M₀.carrier)
    {G₁ : Set ZFSet.{u}}
    (hG₁ : IsGeneric (addOmega1Poset M₀.carrier (aleph3In M₀.carrier)
      (aleph3In_mem (M := M₀.carrier))) G₁) :
    HasInjectionIn (M₀.extend (addOmega1Poset M₀.carrier (aleph3In M₀.carrier)
      (aleph3In_mem (M := M₀.carrier))) hG₁).carrier
      (TransitiveModel.powersetIn (M₀.extend (addOmega1Poset M₀.carrier (aleph3In M₀.carrier)
        (aleph3In_mem (M := M₀.carrier))) hG₁).carrier
        (aleph2In (M₀.extend (addOmega1Poset M₀.carrier (aleph3In M₀.carrier)
          (aleph3In_mem (M := M₀.carrier))) hG₁).carrier))
      (alephNatIn (M₀.extend (addOmega1Poset M₀.carrier (aleph3In M₀.carrier)
        (aleph3In_mem (M := M₀.carrier))) hG₁).carrier 5) := by
  let pos1 := addOmega1Poset M₀.carrier (aleph3In M₀.carrier) (aleph3In_mem (M := M₀.carrier))
  let M₁ := M₀.extend pos1 hG₁
  have : TransitiveModel M₀.carrier := M₀.model
  have : TransitiveModel M₁.carrier := M₁.model
  have hSub : M₀.carrier ⊆ M₁.carrier := subset_genericExtension pos1 hG₁.one_mem
  have hCH₀ : CHIn M₀.carrier := gchIn_implies_chIn hGCH₀
  have hClosed : IsCountablyClosedIn M₀.carrier pos1 :=
    addOmega1Poset_isCountablyClosed (aleph3In_mem (M := M₀.carrier))
  have hcc : HasAleph2CC M₀.carrier pos1 :=
    addOmega1Poset_aleph2_cc_of_ch hCH₀ (aleph3In_mem (M := M₀.carrier))
  have h2Eq : aleph2In M₁.carrier = aleph2In M₀.carrier :=
    aleph2CC_and_countablyClosed_preserves_alephNat M₀ pos1 hClosed hcc hG₁ 2
  have h5Eq : alephNatIn M₁.carrier 5 = alephNatIn M₀.carrier 5 :=
    aleph2CC_and_countablyClosed_preserves_alephNat M₀ pos1 hClosed hcc hG₁ 5
  -- In `M₀`: `pos1.P ⊆ 𝒫((ℵ₃ × ω₁) × 2)`, and `|(ℵ₃ × ω₁) × 2| ≤ ℵ₃`, so `|pos1.P| ≤ 2^{ℵ₃} = ℵ₄`.
  have h3M : aleph3In M₀.carrier ∈ M₀.carrier := aleph3In_mem
  have h1M : aleph1In M₀.carrier ∈ M₀.carrier := aleph1In_mem
  have h2M : aleph2In M₀.carrier ∈ M₀.carrier := aleph2In_mem
  have h4M : alephNatIn M₀.carrier 4 ∈ M₀.carrier := alephNatIn_mem 4
  have h5M : alephNatIn M₀.carrier 5 ∈ M₀.carrier := alephNatIn_mem 5
  have hTwoM : zfNat.{u} 2 ∈ M₀.carrier :=
    TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega 2)
  have h1Sub3 : aleph1In M₀.carrier ⊆ aleph3In M₀.carrier :=
    isOrdinal_aleph3In.isTransitive _ (alephNatIn_mem_of_lt (m := 1) (n := 3) (by omega))
  have hTwoSub3 : zfNat.{u} 2 ⊆ aleph3In M₀.carrier := fun x hx =>
    omega_subset_alephNatIn 3 (isOrdinal_omega.isTransitive _ (zfNat_mem_omega 2) hx)
  have hDomTo3 : HasInjectionIn M₀.carrier
      (ZFSet.prod (ZFSet.prod (aleph3In M₀.carrier) (aleph1In M₀.carrier)) (zfNat.{u} 2))
      (aleph3In M₀.carrier) :=
    hasInjectionIn_trans
      (TransitiveModel.prod_mem (TransitiveModel.prod_mem h3M h1M) hTwoM)
      (TransitiveModel.prod_mem h3M h3M) h3M
      (hasInjectionIn_prod_map (TransitiveModel.prod_mem h3M h1M) hTwoM h3M h3M
        (hasInjectionIn_trans (TransitiveModel.prod_mem h3M h1M)
          (TransitiveModel.prod_mem h3M h3M) h3M
          (hasInjectionIn_prod_map h3M h1M h3M h3M (hasInjectionIn_refl h3M)
            (hasInjectionIn_of_subset h1M h1Sub3))
          (hasInjectionIn_card_prod_self h3M isCardinalIn_aleph3In (omega_subset_alephNatIn 3)))
        (hasInjectionIn_of_subset hTwoM hTwoSub3))
      (hasInjectionIn_card_prod_self h3M isCardinalIn_aleph3In (omega_subset_alephNatIn 3))
  have hPSubPow : pos1.P ⊆ TransitiveModel.powersetIn M₀.carrier
      (ZFSet.prod (ZFSet.prod (aleph3In M₀.carrier) (aleph1In M₀.carrier)) (zfNat.{u} 2)) :=
    fun p hp => let ⟨hpM, hpSub, _, _⟩ := (mem_addOmega1Poset_P h3M).mp hp
      (TransitiveModel.mem_powersetIn
        (TransitiveModel.prod_mem (TransitiveModel.prod_mem h3M h1M) hTwoM)).mpr ⟨hpM, hpSub⟩
  have hPTo4 : HasInjectionIn M₀.carrier pos1.P (alephNatIn M₀.carrier 4) :=
    hasInjectionIn_trans pos1.P_mem
      (TransitiveModel.powersetIn_mem
        (TransitiveModel.prod_mem (TransitiveModel.prod_mem h3M h1M) hTwoM)) h4M
      (hasInjectionIn_of_subset pos1.P_mem hPSubPow)
      (hasInjectionIn_trans
        (TransitiveModel.powersetIn_mem
          (TransitiveModel.prod_mem (TransitiveModel.prod_mem h3M h1M) hTwoM))
        (TransitiveModel.powersetIn_mem h3M) h4M
        (hasInjectionIn_powersetIn_of_hasInjectionIn
          (TransitiveModel.prod_mem (TransitiveModel.prod_mem h3M h1M) hTwoM) h3M hDomTo3)
        (hGCH₀ (aleph3In M₀.carrier) h3M isCardinalIn_aleph3In (omega_subset_alephNatIn 3)))
  have h2Sub4 : aleph2In M₀.carrier ⊆ alephNatIn M₀.carrier 4 :=
    (isOrdinal_alephNatIn 4).isTransitive _ (alephNatIn_mem_of_lt (m := 2) (n := 4) (by omega))
  have hP2To4 : HasInjectionIn M₀.carrier (ZFSet.prod pos1.P (aleph2In M₀.carrier))
      (alephNatIn M₀.carrier 4) :=
    hasInjectionIn_trans (TransitiveModel.prod_mem pos1.P_mem h2M)
      (TransitiveModel.prod_mem h4M h4M) h4M
      (hasInjectionIn_prod_map pos1.P_mem h2M h4M h4M hPTo4 (hasInjectionIn_of_subset h2M h2Sub4))
      (hasInjectionIn_card_prod_self h4M (isCardinalIn_alephNatIn 4) (omega_subset_alephNatIn 4))
  obtain ⟨e, heM, heInj⟩ := hasInjectionIn_trans
    (TransitiveModel.powersetIn_mem (TransitiveModel.prod_mem pos1.P_mem h2M))
    (TransitiveModel.powersetIn_mem h4M) h5M
    (hasInjectionIn_powersetIn_of_hasInjectionIn
      (TransitiveModel.prod_mem pos1.P_mem h2M) h4M hP2To4)
    (hGCH₀ (alephNatIn M₀.carrier 4) h4M (isCardinalIn_alephNatIn 4) (omega_subset_alephNatIn 4))
  rw [h2Eq, h5Eq]
  exact hasInjectionIn_trans (TransitiveModel.powersetIn_mem (hSub h2M))
    (hSub (TransitiveModel.powersetIn_mem (TransitiveModel.prod_mem pos1.P_mem h2M))) (hSub h5M)
    (forcing_powersetIn_bound M₀ pos1 hG₁ h2M) ⟨e, hSub heM, heInj⟩

/-- Helper: in `Add(ω₁, κ)`, any condition `q₀` can be extended to decide `check β ∈ σ` for every
`β ∈ α` (for a given countable ordinal `α ∈ ω₁`). -/
private theorem b3_addOmega1_decide_below (M : CTM.{u}) {κ σ q₀ α : ZFSet.{u}}
    (hκM : κ ∈ M.carrier) (hσM : σ ∈ M.carrier)
    (hq₀P : q₀ ∈ (addOmega1Poset M.carrier κ hκM).P) (hα1 : α ∈ aleph1In M.carrier) :
    let poset := addOmega1Poset M.carrier κ hκM
    ∃ q ∈ poset.P, poset.Le q q₀ ∧ ∀ β ∈ α,
      ForcesMem poset q (check poset.one β) σ ∨
      ∀ r ∈ poset.P, poset.Le r q → ¬ ForcesMem poset r (check poset.one β) σ := by
  let poset := addOmega1Poset M.carrier κ hκM
  have : TransitiveModel M.carrier := M.model
  have h1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hW : ZFSet.omega.{u} ∈ M.carrier := TransitiveModel.omega_mem
  have hαM : α ∈ M.carrier := TransitiveModel.trans h1M hα1
  by_cases hαEmpty : α = ∅
  · subst hαEmpty
    exact ⟨q₀, hq₀P, poset.le_refl q₀ hq₀P, fun β hβ => (ZFSet.notMem_empty β hβ).elim⟩
  have hαCnt : IsCountableIn M.carrier α := hasInjectionIn_of_mem_cardSuccIn hW hα1
  have h0α : (∅ : ZFSet.{u}) ∈ α := by
    rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_omega.mem ZFSet.omega_zero)
      (isOrdinal_aleph1In.mem hα1) with hlt | heq | hgt
    · exact hlt
    · exact (hαEmpty heq.symm).elim
    · exact (ZFSet.notMem_empty _ hgt).elim
  obtain ⟨e, heFuns, heRan⟩ :=
    exists_funsIn_ran_eq_of_isCountableIn hαM hαM (fun _ h => h) hαCnt h0α
  obtain ⟨heM, heFunc⟩ := (TransitiveModel.mem_funsIn hW hαM).mp heFuns
  have heSurj : ∀ β ∈ α, ∃ n ∈ ZFSet.omega, ZFSet.pair n β ∈ e := fun β hβ => by
    obtain ⟨n, hnβ⟩ := mem_ran.mp (heRan.symm ▸ hβ)
    exact ⟨n, (ZFSet.pair_mem_prod.mp (heFunc.1 hnβ)).1, hnβ⟩
  let Dec := ZFSet.sep (fun z => ∃ n ∈ ZFSet.omega, ∃ q ∈ poset.P, z = ZFSet.pair n q ∧
      (ForcesMem poset q (check poset.one (apply e n)) σ ∨
       ∀ r ∈ poset.P, poset.Le r q → ¬ ForcesMem poset r (check poset.one (apply e n)) σ))
    (ZFSet.prod ZFSet.omega poset.P)
  have hDecM : Dec ∈ M.carrier := by
    have hTrans := TransitiveModel.trans (M := M.carrier)
    have hNe := TransitiveModel.nonempty (M := M.carrier)
    have hFMDef := definable3_forcesMem poset
    have hChkDef := definable2_check poset.one_mem
    have hAppDef : Definable3 M.carrier (fun f x y => y = apply f x) := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          (∀ z ∈ ρ 2, ∃ y ∈ ran (ρ 0), ZFSet.pair (ρ 1) y ∈ ρ 0 ∧ z ∈ y) ∧
          (∀ y ∈ ran (ρ 0), ZFSet.pair (ρ 1) y ∈ ρ 0 → ∀ z ∈ y, z ∈ ρ 2)) :=
        (PureDelta0.ball 2 (PureDelta0.bex_ran 1
          ((PureDelta0.pair_mem 3 0 2).and (PureDelta0.mem 1 0)))).and
        (PureDelta0.ball_ran 0 ((PureDelta0.pair_mem 2 0 1).imp
          (PureDelta0.ball 0 (PureDelta0.mem 0 4))))
      exact (hRaw.toDefinable3 (M := M.carrier) [] (fun _ h => nomatch h)).of_iff fun ρ _ => by
        simp only [envCons_zero, envCons_succ]; constructor
        · rintro ⟨h1, h2⟩; ext z; rw [apply, ZFSet.mem_sUnion]; constructor
          · intro hz; obtain ⟨y, hyr, hxy, hzy⟩ := h1 z hz
            exact ⟨y, ZFSet.mem_sep.mpr ⟨hyr, hxy⟩, hzy⟩
          · rintro ⟨y, hys, hzy⟩
            exact h2 y (ZFSet.mem_sep.mp hys).1 (ZFSet.mem_sep.mp hys).2 z hzy
        · intro heq; rw [heq]; refine ⟨fun z hz => ?_, fun y hyr hxy z hzy => ?_⟩
          · obtain ⟨y, hys, hzy⟩ := ZFSet.mem_sUnion.mp hz
            exact ⟨y, (ZFSet.mem_sep.mp hys).1, (ZFSet.mem_sep.mp hys).2, hzy⟩
          · exact ZFSet.mem_sUnion.mpr ⟨y, ZFSet.mem_sep.mpr ⟨hyr, hxy⟩, hzy⟩
    -- `∃ b ∈ α, b = apply e n ∧ ∃ c ∈ M, c = check 1 b ∧ (FM q c σ ∨ ∀ r ∈ P, r ≤ q → ¬ FM r c σ)`
    have hNeg : DefinablePred M.carrier (fun ρ =>
        ∀ r ∈ poset.P, poset.Le r (ρ 2) → ¬ ForcesMem poset r (ρ 0) σ) :=
      DefinablePred.ball_const hTrans poset.P_mem
        ((poset.delta0_le 0 3).toDefinable.imp
          ((hFMDef.reindex (fun | 0 => 1 | 1 => 2 | 2 => 0 | n => n)).spec hσM).not)
    have hPos : DefinablePred M.carrier (fun ρ => ForcesMem poset (ρ 2) (ρ 0) σ) :=
      (hFMDef.reindex (fun | 0 => 3 | 1 => 1 | 2 => 0 | n => n)).spec hσM
    have hC : DefinablePred M.carrier (fun ρ =>
        ∃ c ∈ M.carrier, c = check poset.one (ρ 0) ∧
          (ForcesMem poset (ρ 1) c σ ∨ ∀ r ∈ poset.P, poset.Le r (ρ 1) →
            ¬ ForcesMem poset r c σ)) :=
      DefinablePred.ex ((hChkDef.reindex (fun | 0 => 1 | 1 => 0 | n => n)).and (hPos.or hNeg))
    have hB : DefinablePred M.carrier (fun ρ =>
        ∃ b ∈ α, b = apply e (ρ 1) ∧
          ∃ c ∈ M.carrier, c = check poset.one b ∧
            (ForcesMem poset (ρ 0) c σ ∨ ∀ r ∈ poset.P, poset.Le r (ρ 0) →
              ¬ ForcesMem poset r c σ)) :=
      DefinablePred.bex_const hTrans hαM
        (((hAppDef.reindex (fun | 0 => 0 | 1 => 3 | 2 => 1 | n => n)).spec heM).and hC)
    have hD1 : Definable1 M.carrier (fun z =>
        ∃ n ∈ ZFSet.omega, ∃ q ∈ poset.P, z = ZFSet.pair n q ∧
          ∃ b ∈ α, b = apply e n ∧ ∃ c ∈ M.carrier, c = check poset.one b ∧
            (ForcesMem poset q c σ ∨ ∀ r ∈ poset.P, poset.Le r q → ¬ ForcesMem poset r c σ)) :=
      DefinablePred.bex_const hTrans hW
        (DefinablePred.bex_const hTrans poset.P_mem
          ((Delta0Pred.isPair hTrans hNe 1 0 2).toDefinable.and hB))
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
      refine exists_congr fun n => and_congr_right fun hn =>
        exists_congr fun q => and_congr_right fun _ => and_congr_right fun _ => ?_
      have hbα : apply e n ∈ α := apply_mem_codomain heFunc hn
      have hbM : apply e n ∈ M.carrier := hTrans hαM hbα
      constructor
      · rintro ⟨_, _, rfl, _, _, rfl, h⟩; exact h
      · intro h; exact ⟨apply e n, hbα, rfl, check poset.one (apply e n),
          check_mem poset.one_mem hbM, rfl, h⟩) (TransitiveModel.prod_mem hW poset.P_mem)
  -- Run `exists_omega_chain_of_step` on `poset.P` directly with `Step n q q' := q' ≤ q ∧ (n, q') ∈
  -- Dec`!
  have hStepDef : Definable3 M.carrier (fun n q q' => poset.Le q' q ∧ ZFSet.pair n q' ∈ Dec) :=
    ((poset.delta0_le 2 1).toDefinable.and
      (Delta0Pred.pair_mem_const TransitiveModel.trans TransitiveModel.nonempty hDecM 0
        2).toDefinable)
  have hStepEx : ∀ n ∈ ZFSet.omega, ∀ q ∈ poset.P,
      ∃ q' ∈ poset.P, poset.Le q' q ∧ ZFSet.pair n q' ∈ Dec := by
    intro n hnW q hqP
    by_cases hHit : ∃ r ∈ poset.P, poset.Le r q ∧ ForcesMem poset r (check poset.one (apply e n)) σ
    · obtain ⟨r, hrP, hrq, hrF⟩ := hHit
      exact ⟨r, hrP, hrq, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hnW, hrP⟩,
        n, hnW, r, hrP, rfl, Or.inl hrF⟩⟩
    · push Not at hHit
      exact ⟨q, hqP, poset.le_refl q hqP, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hnW, hqP⟩,
        n, hnW, q, hqP, rfl, Or.inr hHit⟩⟩
  obtain ⟨s, hsFuns, hs0, hsStepNat⟩ :=
    exists_omega_chain_of_step poset.P_mem hq₀P hStepDef hStepEx
  obtain ⟨hsM, hsFunc⟩ := (TransitiveModel.mem_funsIn hW poset.P_mem).mp hsFuns
  have hsStep : ∀ n ∈ ZFSet.omega,
      poset.Le (apply s (insert n n)) (apply s n) ∧ ZFSet.pair n (apply s (insert n n)) ∈ Dec := by
    intro n hn; obtain ⟨k, rfl⟩ := mem_omega_iff.mp hn; exact hsStepNat k
  have hClosed := (isCountablyClosedIn_iff_isSigmaClosed poset).mp
    (addOmega1Poset_isCountablyClosed hκM)
  obtain ⟨q, hqP, hqLe⟩ := hClosed s hsM hsFunc (fun n => (hsStepNat n).1)
  refine ⟨q, hqP, hs0 ▸ hqLe 0, fun β hβ => ?_⟩
  obtain ⟨n, hnW, hnβ⟩ := heSurj β hβ
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hnW
  have hβEq : apply e (zfNat k) = β := apply_eq_of_mem (isFunction_of_isFunc heFunc) hnβ
  have hDec := (hsStepNat k).2
  obtain ⟨_, _, _, _, _, hp, hOr⟩ := ZFSet.mem_sep.mp hDec
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
  have hqS := hqLe (k + 1)
  rw [hβEq] at hOr
  rcases hOr with hPos | hNeg
  · exact Or.inl (hPos.mono hqS)
  · exact Or.inr fun r hrP hrq => hNeg r hrP (poset.le_trans hrq hqS)

/-- Helper for `addOmega1Poset_forces_diamondIn`: build the `♢`-sequence `D` in `MG`. -/
private theorem b3_addOmega1_diamond_seq (M : CTM.{u}) {κ ψ : ZFSet.{u}}
    (hκM : κ ∈ M.carrier) (h0κ : (∅ : ZFSet.{u}) ∈ κ)
    {G : Set ZFSet.{u}} (hG : IsGeneric (addOmega1Poset M.carrier κ hκM) G)
    (hψM : ψ ∈ M.carrier)
    (hψInj : IsInjection (ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier))
      (aleph1In M.carrier) ψ) :
    ∃ D ∈ (M.extend (addOmega1Poset M.carrier κ hκM) hG).carrier,
      ZFSet.IsFunc (@aleph1In (M.extend (addOmega1Poset M.carrier κ hκM) hG).carrier
        (M.extend (addOmega1Poset M.carrier κ hκM) hG).model)
      (@TransitiveModel.powersetIn (M.extend (addOmega1Poset M.carrier κ hκM) hG).carrier
        (M.extend (addOmega1Poset M.carrier κ hκM) hG).model
        (@aleph1In (M.extend (addOmega1Poset M.carrier κ hκM) hG).carrier
          (M.extend (addOmega1Poset M.carrier κ hκM) hG).model)) D ∧
      ∀ α ∈ aleph1In M.carrier, ∀ β,
        β ∈ apply D α ↔ β ∈ α ∧
          ZFSet.pair (ZFSet.pair (∅ : ZFSet.{u}) (apply ψ (ZFSet.pair α β))) (zfNat.{u} 1) ∈
            ZFSet.sUnion (genericSet (addOmega1Poset M.carrier κ hκM) G) := by
  let poset := addOmega1Poset M.carrier κ hκM
  let MG := (M.extend poset hG).carrier
  have : TransitiveModel M.carrier := M.model
  have : TransitiveModel MG := (M.extend poset hG).model
  have hSub : M.carrier ⊆ MG := subset_genericExtension poset hG.one_mem
  have hClosed : IsCountablyClosedIn M.carrier poset := addOmega1Poset_isCountablyClosed hκM
  have h1Eq : aleph1In MG = aleph1In M.carrier := countablyClosed_aleph1In_eq M poset hClosed hG
  have hW : ZFSet.omega.{u} ∈ M.carrier := TransitiveModel.omega_mem
  have h0M : (∅ : ZFSet.{u}) ∈ M.carrier := TransitiveModel.empty_mem M.carrier
  have h1NatM : zfNat.{u} 1 ∈ M.carrier := TransitiveModel.trans hW (zfNat_mem_omega 1)
  have hGSetM : genericSet poset G ∈ MG := genericSet_mem_genericExtension poset hG.toIsFilter
  let GUnion := ZFSet.sUnion (genericSet poset G)
  have hGUM : GUnion ∈ MG := TransitiveModel.sUnion_mem hGSetM
  let D := ZFSet.sep (fun z => ∃ α ∈ aleph1In MG,
      ∃ S ∈ TransitiveModel.powersetIn MG (aleph1In MG), z = ZFSet.pair α S ∧
        (∀ β ∈ S, β ∈ α ∧ ∃ ξ ∈ aleph1In MG, ZFSet.pair (ZFSet.pair α β) ξ ∈ ψ ∧
          ZFSet.pair (ZFSet.pair (∅ : ZFSet.{u}) ξ) (zfNat.{u} 1) ∈ GUnion) ∧
        (∀ β ∈ α, (∃ ξ ∈ aleph1In MG, ZFSet.pair (ZFSet.pair α β) ξ ∈ ψ ∧
          ZFSet.pair (ZFSet.pair (∅ : ZFSet.{u}) ξ) (zfNat.{u} 1) ∈ GUnion) → β ∈ S))
    (ZFSet.prod (aleph1In MG) (TransitiveModel.powersetIn MG (aleph1In MG)))
  have hDMG : D ∈ MG := by
    have h1MG : aleph1In MG ∈ MG := aleph1In_mem
    have hPow1MG : TransitiveModel.powersetIn MG (aleph1In MG) ∈ MG :=
      TransitiveModel.powersetIn_mem h1MG
    have hP11MG : ZFSet.prod (aleph1In MG) (aleph1In MG) ∈ MG := TransitiveModel.prod_mem h1MG h1MG
    have h0W1MG : ZFSet.prod κ (aleph1In MG) ∈ MG := TransitiveModel.prod_mem (hSub hκM) h1MG
    have hHit (αI βI : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ ξ ∈ ρ 1, ∃ ab ∈ ρ 3, ab = ZFSet.pair (ρ αI) (ρ βI) ∧ ZFSet.pair ab ξ ∈ ρ 4 ∧
          ∃ zξ ∈ ρ 5, zξ = ZFSet.pair (ρ 6) ξ ∧ ZFSet.pair zξ (ρ 7) ∈ ρ 8) :=
      PureDelta0.bex 1 (PureDelta0.bex 4 ((PureDelta0.isPair (αI + 2) (βI + 2) 0).and
        ((PureDelta0.pair_mem 0 1 6).and (PureDelta0.bex 7 ((PureDelta0.isPair 9 2 0).and
          (PureDelta0.pair_mem 0 10 11))))))
    -- Actually build with clean parameter list `[ω₁, 𝒫(ω₁), ω₁×ω₁, ψ, κ×ω₁, ∅, zfNat 1, GUnion]`.
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ α ∈ ρ 1, ∃ S ∈ ρ 2, ρ 0 = ZFSet.pair α S ∧
          (∀ β ∈ S, β ∈ α ∧ ∃ ξ ∈ ρ 1, ∃ ab ∈ ρ 3, ab = ZFSet.pair α β ∧ ZFSet.pair ab ξ ∈ ρ 4 ∧
            ∃ zξ ∈ ρ 5, zξ = ZFSet.pair (ρ 6) ξ ∧ ZFSet.pair zξ (ρ 7) ∈ ρ 8) ∧
          (∀ β ∈ α, (∃ ξ ∈ ρ 1, ∃ ab ∈ ρ 3, ab = ZFSet.pair α β ∧ ZFSet.pair ab ξ ∈ ρ 4 ∧
            ∃ zξ ∈ ρ 5, zξ = ZFSet.pair (ρ 6) ξ ∧ ZFSet.pair zξ (ρ 7) ∈ ρ 8) → β ∈ S)) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        ((PureDelta0.ball 0 ((PureDelta0.mem 0 2).and
          (PureDelta0.bex 4 (PureDelta0.bex 7 ((PureDelta0.isPair 4 2 0).and
            ((PureDelta0.pair_mem 0 1 9).and (PureDelta0.bex 10
              ((PureDelta0.isPair 12 2 0).and (PureDelta0.pair_mem 0 13 14))))))))).and
         (PureDelta0.ball 1 ((PureDelta0.bex 4 (PureDelta0.bex 7 ((PureDelta0.isPair 4 2 0).and
            ((PureDelta0.pair_mem 0 1 9).and (PureDelta0.bex 10
              ((PureDelta0.isPair 12 2 0).and (PureDelta0.pair_mem 0 13 14))))))).imp
          (PureDelta0.mem 0 1))))))
    have hD1 := hRaw.toDefinable1 (M := MG)
      [aleph1In MG, TransitiveModel.powersetIn MG (aleph1In MG),
       ZFSet.prod (aleph1In MG) (aleph1In MG), ψ, ZFSet.prod κ (aleph1In MG),
       ∅, zfNat.{u} 1, GUnion] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
        · exact h1MG
        · exact hPow1MG
        · exact hP11MG
        · exact hSub hψM
        · exact h0W1MG
        · exact hSub h0M
        · exact hSub h1NatM
        · exact hGUM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
      refine exists_congr fun α => and_congr_right fun hα =>
        exists_congr fun S => and_congr_right fun _ => and_congr_right fun _ =>
        and_congr (forall_congr' fun β => imp_congr_right fun _ => and_congr_right fun hβα =>
          exists_congr fun ξ => and_congr_right fun hξ => ?_)
          (forall_congr' fun β => imp_congr_right fun hβα => imp_congr (exists_congr fun ξ =>
            and_congr_right fun hξ => ?_) Iff.rfl)
      · have hβ1 : β ∈ aleph1In MG := isOrdinal_aleph1In.isTransitive _ hα hβα
        exact ⟨fun ⟨_, _, hE, h1, _, _, hE2, h2⟩ => ⟨hE ▸ h1, hE2 ▸ h2⟩,
          fun ⟨h1, h2⟩ => ⟨ZFSet.pair α β, ZFSet.pair_mem_prod.mpr ⟨hα, hβ1⟩, rfl, h1,
            ZFSet.pair ∅ ξ, ZFSet.pair_mem_prod.mpr ⟨h0κ, hξ⟩, rfl, h2⟩⟩
      · have hβ1 : β ∈ aleph1In MG := isOrdinal_aleph1In.isTransitive _ hα hβα
        exact ⟨fun ⟨_, _, hE, h1, _, _, hE2, h2⟩ => ⟨hE ▸ h1, hE2 ▸ h2⟩,
          fun ⟨h1, h2⟩ => ⟨ZFSet.pair α β, ZFSet.pair_mem_prod.mpr ⟨hα, hβ1⟩, rfl, h1,
            ZFSet.pair ∅ ξ, ZFSet.pair_mem_prod.mpr ⟨h0κ, hξ⟩, rfl, h2⟩⟩)
      (TransitiveModel.prod_mem h1MG hPow1MG)
  have hDFunc : ZFSet.IsFunc (aleph1In MG) (TransitiveModel.powersetIn MG (aleph1In MG)) D := by
    refine ⟨ZFSet.sep_subset, fun α hα => ?_⟩
    have hαM : α ∈ MG := TransitiveModel.trans (aleph1In_mem (M := MG)) hα
    let S := ZFSet.sep (fun β => ∃ ξ ∈ aleph1In MG, ZFSet.pair (ZFSet.pair α β) ξ ∈ ψ ∧
        ZFSet.pair (ZFSet.pair (∅ : ZFSet.{u}) ξ) (zfNat.{u} 1) ∈ GUnion) α
    have hSMG : S ∈ MG := by
      have h1MG : aleph1In MG ∈ MG := aleph1In_mem
      have hP11MG := TransitiveModel.prod_mem h1MG h1MG
      have h0W1MG := TransitiveModel.prod_mem (hSub hκM) h1MG
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ ξ ∈ ρ 1, ∃ ab ∈ ρ 2, ab = ZFSet.pair (ρ 3) (ρ 0) ∧ ZFSet.pair ab ξ ∈ ρ 4 ∧
            ∃ zξ ∈ ρ 5, zξ = ZFSet.pair (ρ 6) ξ ∧ ZFSet.pair zξ (ρ 7) ∈ ρ 8) :=
        PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 5 2 0).and
          ((PureDelta0.pair_mem 0 1 6).and (PureDelta0.bex 7 ((PureDelta0.isPair 9 2 0).and
            (PureDelta0.pair_mem 0 10 11))))))
      have hD1 := hRaw.toDefinable1 (M := MG)
        [aleph1In MG, ZFSet.prod (aleph1In MG) (aleph1In MG), α, ψ, ZFSet.prod κ (aleph1In MG),
         ∅, zfNat.{u} 1, GUnion] (fun z hz => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
          · exact h1MG
          · exact hP11MG
          · exact hαM
          · exact hSub hψM
          · exact h0W1MG
          · exact hSub h0M
          · exact hSub h1NatM
          · exact hGUM)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
        refine exists_congr fun ξ => and_congr_right fun hξ => ⟨fun ⟨_, _, hE, h1, _, _, hE2, h2⟩ =>
          ⟨hE ▸ h1, hE2 ▸ h2⟩, fun ⟨h1, h2⟩ => ?_⟩
        have hβ1 : ρ 0 ∈ aleph1In MG := by
          have := (ZFSet.pair_mem_prod.mp (hψInj.1.1 h1)).1
          exact h1Eq.symm ▸ (ZFSet.pair_mem_prod.mp this).2
        exact ⟨ZFSet.pair α (ρ 0), ZFSet.pair_mem_prod.mpr ⟨hα, hβ1⟩, rfl, h1,
          ZFSet.pair ∅ ξ, ZFSet.pair_mem_prod.mpr ⟨h0κ, hξ⟩, rfl, h2⟩) hαM
    have hSIn : S ∈ TransitiveModel.powersetIn MG (aleph1In MG) :=
      (TransitiveModel.mem_powersetIn (aleph1In_mem (M := MG))).mpr
        ⟨hSMG, fun β hβ => isOrdinal_aleph1In.isTransitive _ hα (ZFSet.mem_sep.mp hβ).1⟩
    refine ⟨S, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hα, hSIn⟩, α, hα, S, hSIn, rfl,
      fun β hβ => ZFSet.mem_sep.mp hβ, fun β hβα hex => ZFSet.mem_sep.mpr ⟨hβα, hex⟩⟩,
      fun S' hS' => ?_⟩
    obtain ⟨_, _, _, _, _, hp, h1, h2⟩ := ZFSet.mem_sep.mp hS'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    ext β; rw [ZFSet.mem_sep]; exact ⟨h1 β, fun ⟨hβα, hex⟩ => h2 β hβα hex⟩
  have hDMem : ∀ α ∈ aleph1In M.carrier, ∀ β,
      β ∈ apply D α ↔ β ∈ α ∧
        ZFSet.pair (ZFSet.pair (∅ : ZFSet.{u}) (apply ψ (ZFSet.pair α β)))
          (zfNat.{u} 1) ∈ GUnion := by
    intro α hα β
    have hPair := pair_apply_mem (isFunction_of_isFunc hDFunc)
      ((dom_eq_of_isFunc hDFunc).symm ▸ (h1Eq.symm ▸ hα))
    obtain ⟨_, _, _, _, _, hp, h1, h2⟩ := ZFSet.mem_sep.mp hPair
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    constructor
    · intro hβ
      obtain ⟨hβα, ξ, _, hψp, hGU⟩ := h1 β hβ
      have hξEq : ξ = apply ψ (ZFSet.pair α β) :=
        (apply_eq_of_mem (isFunction_of_isFunc hψInj.1) hψp).symm
      exact ⟨hβα, hξEq ▸ hGU⟩
    · rintro ⟨hβα, hGU⟩
      have hβ1 : β ∈ aleph1In M.carrier := isOrdinal_aleph1In.isTransitive _ hα hβα
      have hψp := pair_apply_mem (isFunction_of_isFunc hψInj.1)
        ((dom_eq_of_isFunc hψInj.1).symm ▸ ZFSet.pair_mem_prod.mpr ⟨hα, hβ1⟩)
      have hξ1 : apply ψ (ZFSet.pair α β) ∈ aleph1In MG :=
        h1Eq.symm ▸ (ZFSet.pair_mem_prod.mp (hψInj.1.1 hψp)).2
      exact h2 β hβα ⟨apply ψ (ZFSet.pair α β), hξ1, hψp, hGU⟩
  exact ⟨D, hDMG, hDFunc, hDMem⟩

/-- Helper for `addOmega1Poset_forces_diamondIn`: formula expressing `IsClubIn` for `τ`. -/
private theorem b3_addOmega1_diamond_club_formula (M : CTM.{u}) {κ τ : ZFSet.{u}}
    (hκM : κ ∈ M.carrier) (hτM : τ ∈ M.carrier)
    (hτName : IsName (addOmega1Poset M.carrier κ hκM).P τ) :
    let poset := addOmega1Poset M.carrier κ hκM
    ∃ φClub : ZFFormula, ∃ ρC : ℕ → ZFSet.{u},
      (∀ i, ρC i ∈ M.carrier) ∧ (∀ i, IsName poset.P (ρC i)) ∧
      ∀ H : Set ZFSet.{u}, IsGeneric poset H →
        (Realize (genericExtension M.carrier poset.P H) φClub (val H ∘ ρC) ↔
          val H τ ⊆ aleph1In M.carrier ∧
          (∀ α ∈ aleph1In M.carrier, ∃ β ∈ val H τ, α ∈ β) ∧
          (∀ α ∈ aleph1In M.carrier, α ≠ ∅ →
            (∀ β ∈ α, ∃ γ ∈ val H τ, β ∈ γ ∧ γ ∈ α) → α ∈ val H τ)) := by
  let poset := addOmega1Poset M.carrier κ hκM
  have : TransitiveModel M.carrier := M.model
  have h1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have h0M : (∅ : ZFSet.{u}) ∈ M.carrier := TransitiveModel.empty_mem M.carrier
  let φClub : ZFFormula :=
    (ZFFormula.subset 1 0).and
    ((ZFFormula.ball 0 (ZFFormula.bex 2 (ZFFormula.mem 1 0))).and
     (ZFFormula.ball 0 ((ZFFormula.isEmpty 0).not.imp
       ((ZFFormula.ball 0 (ZFFormula.bex 3 ((ZFFormula.mem 1 0).and (ZFFormula.mem 0 2)))).imp
         (ZFFormula.mem 0 2)))))
  let ρC : ℕ → ZFSet.{u} := envCons (check poset.one (aleph1In M.carrier)) (envCons τ (fun _ => ∅))
  have hρCM : ∀ i, ρC i ∈ M.carrier := fun
    | 0 => check_mem poset.one_mem h1M | 1 => hτM | _ + 2 => h0M
  have hρCN : ∀ i, IsName poset.P (ρC i) := fun
    | 0 => isName_check poset.one_mem_P _ | 1 => hτName | _ + 2 => isName_empty poset.P
  have hRealC : ∀ H : Set ZFSet.{u}, IsGeneric poset H →
      (Realize (genericExtension M.carrier poset.P H) φClub (val H ∘ ρC) ↔
        val H τ ⊆ aleph1In M.carrier ∧
        (∀ α ∈ aleph1In M.carrier, ∃ β ∈ val H τ, α ∈ β) ∧
        (∀ α ∈ aleph1In M.carrier, α ≠ ∅ →
          (∀ β ∈ α, ∃ γ ∈ val H τ, β ∈ γ ∧ γ ∈ α) → α ∈ val H τ)) := by
    intro H hH
    have hTransH := isTransitiveClass_genericExtension M.model.trans poset.P H
    have hSubH : M.carrier ⊆ genericExtension M.carrier poset.P H :=
      subset_genericExtension poset hH.one_mem
    have hτH : val H τ ∈ genericExtension M.carrier poset.P H := ⟨τ, hτM, hτName, rfl⟩
    dsimp only [φClub]
    rw [realize_and, realize_and,
      ZFFormula.realize_subset hTransH (by simpa [ρC] using hτH),
      realize_ball_of_transitive hTransH (by simpa [ρC, val_check hH.one_mem] using hSubH h1M),
      realize_ball_of_transitive hTransH (by simpa [ρC, val_check hH.one_mem] using hSubH h1M)]
    simp only [Function.comp_apply, ρC, envCons_zero, envCons_succ, val_check hH.one_mem]
    refine and_congr Iff.rfl (and_congr (forall_congr' fun α => imp_congr_right fun _ => ?_)
      (forall_congr' fun α => imp_congr_right fun hα => ?_))
    · rw [realize_bex_of_transitive hTransH (by simpa using hτH)]
      simp only [envCons_zero, envCons_succ, Function.comp_apply, realize_mem]
    · rw [realize_imp, realize_not, realize_isEmpty hTransH (hTransH (hSubH h1M) hα),
        realize_imp, realize_mem, realize_ball_of_transitive hTransH (hTransH (hSubH h1M) hα)]
      simp only [envCons_zero, envCons_succ, Function.comp_apply]
      refine imp_congr_right fun _ => imp_congr (forall_congr' fun β => imp_congr_right fun _ =>
        ?_) Iff.rfl
      rw [realize_bex_of_transitive hTransH (by simpa using hτH)]
      simp only [envCons_zero, envCons_succ, Function.comp_apply, realize_and, realize_mem]
  exact ⟨φClub, ρC, hρCM, hρCN, hRealC⟩

/-- Helper for `addOmega1Poset_forces_diamondIn`: `D_hit ∈ M`. -/
private theorem b3_addOmega1_diamond_dhit_mem {M : Set ZFSet.{u}} [TransitiveModel M]
    {κ ψ σ τ : ZFSet.{u}} (hκM : κ ∈ M) (h0κ : (∅ : ZFSet.{u}) ∈ κ) (hψM : ψ ∈ M) (hσM : σ ∈ M)
      (hτM : τ ∈ M)
    (hψInj : IsInjection (ZFSet.prod (aleph1In M) (aleph1In M)) (aleph1In M) ψ) :
    let poset := addOmega1Poset M κ hκM
    ZFSet.sep (fun r => ∃ α ∈ aleph1In M,
      ForcesMem poset r (check poset.one α) τ ∧
      ∀ β ∈ α,
        (ForcesMem poset r (check poset.one β) σ ∧
          ZFSet.pair (ZFSet.pair (∅ : ZFSet.{u}) (apply ψ (ZFSet.pair α β))) (zfNat.{u} 1) ∈ r) ∨
        ((∀ u ∈ poset.P, poset.Le u r → ¬ ForcesMem poset u (check poset.one β) σ) ∧
          ZFSet.pair (ZFSet.pair (∅ : ZFSet.{u}) (apply ψ (ZFSet.pair α β))) (∅ : ZFSet.{u}) ∈ r))
      poset.P ∈ M := by
  let poset := addOmega1Poset M κ hκM
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h0M : (∅ : ZFSet.{u}) ∈ M := TransitiveModel.empty_mem M
  have h1NatM : zfNat.{u} 1 ∈ M := TransitiveModel.trans hW (zfNat_mem_omega 1)
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hFMDef := definable3_forcesMem poset
  have hChkDef := definable2_check poset.one_mem
  have hPairHit (v : ZFSet.{u}) (hvM : v ∈ M) :
      DefinablePred M (fun ρ =>
        -- 0=β, 1=α, 2=r
        ∃ ξ ∈ aleph1In M, ZFSet.pair (ZFSet.pair (ρ 1) (ρ 0)) ξ ∈ ψ ∧
          ZFSet.pair (ZFSet.pair (∅ : ZFSet.{u}) ξ) v ∈ ρ 2) := by
    have hP11 := TransitiveModel.prod_mem h1M h1M
    have h0W1 := TransitiveModel.prod_mem hκM h1M
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ ξ ∈ ρ 3, ∃ ab ∈ ρ 4, ab = ZFSet.pair (ρ 1) (ρ 0) ∧ ZFSet.pair ab ξ ∈ ρ 5 ∧
          ∃ zξ ∈ ρ 6, zξ = ZFSet.pair (ρ 7) ξ ∧ ZFSet.pair zξ (ρ 8) ∈ ρ 2) :=
      PureDelta0.bex 3 (PureDelta0.bex 5 ((PureDelta0.isPair 3 2 0).and
        ((PureDelta0.pair_mem 0 1 7).and (PureDelta0.bex 8 ((PureDelta0.isPair 10 2 0).and
          (PureDelta0.pair_mem 0 11 5))))))
    have hD := hRaw.toDefinable3 (M := M)
      [aleph1In M, ZFSet.prod (aleph1In M) (aleph1In M),
       ψ, ZFSet.prod κ (aleph1In M), ∅, v] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl | rfl
        · exact h1M
        · exact hP11
        · exact hψM
        · exact h0W1
        · exact h0M
        · exact hvM)
    exact hD.of_iff fun ρ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
      refine exists_congr fun ξ => and_congr_right fun hξ => ⟨fun ⟨_, _, hE, h1, _, _, hE2, h2⟩ =>
        ⟨hE ▸ h1, hE2 ▸ h2⟩, fun ⟨h1, h2⟩ => ?_⟩
      have hab := (ZFSet.pair_mem_prod.mp (hψInj.1.1 h1)).1
      exact ⟨ZFSet.pair (ρ 1) (ρ 0), hab, rfl, h1, ZFSet.pair ∅ ξ,
        ZFSet.pair_mem_prod.mpr ⟨h0κ, hξ⟩, rfl, h2⟩
  have hBPos : DefinablePred M (fun ρ =>
      (∃ c ∈ M, c = check poset.one (ρ 0) ∧ ForcesMem poset (ρ 2) c σ) ∧
      ∃ ξ ∈ aleph1In M, ZFSet.pair (ZFSet.pair (ρ 1) (ρ 0)) ξ ∈ ψ ∧
        ZFSet.pair (ZFSet.pair (∅ : ZFSet.{u}) ξ) (zfNat.{u} 1) ∈ ρ 2) :=
    (DefinablePred.ex ((hChkDef.reindex (fun | 0 => 1 | 1 => 0 | n => n)).and
      ((hFMDef.reindex (fun | 0 => 4 | 1 => 1 | 2 => 0 | n => n)).spec hσM))).and
      (hPairHit (zfNat 1) h1NatM)
  have hBNeg : DefinablePred M (fun ρ =>
      (∃ c ∈ M, c = check poset.one (ρ 0) ∧
        ∀ u ∈ poset.P, poset.Le u (ρ 2) → ¬ ForcesMem poset u c σ) ∧
      ∃ ξ ∈ aleph1In M, ZFSet.pair (ZFSet.pair (ρ 1) (ρ 0)) ξ ∈ ψ ∧
        ZFSet.pair (ZFSet.pair (∅ : ZFSet.{u}) ξ) (∅ : ZFSet.{u}) ∈ ρ 2) :=
    (DefinablePred.ex ((hChkDef.reindex (fun | 0 => 1 | 1 => 0 | n => n)).and
      (DefinablePred.ball_const hTrans poset.P_mem
        ((poset.delta0_le 0 4).toDefinable.imp
          ((hFMDef.reindex (fun | 0 => 1 | 1 => 2 | 2 => 0 | n => n)).spec hσM).not)))).and
      (hPairHit ∅ h0M)
  have hTau : DefinablePred M (fun ρ =>
      ∃ c ∈ M, c = check poset.one (ρ 0) ∧ ForcesMem poset (ρ 1) c τ) :=
    DefinablePred.ex ((hChkDef.reindex (fun | 0 => 1 | 1 => 0 | n => n)).and
      ((hFMDef.reindex (fun | 0 => 3 | 1 => 1 | 2 => 0 | n => n)).spec hτM))
  have hD1 : Definable1 M (fun r =>
      ∃ α ∈ aleph1In M,
        (∃ c ∈ M, c = check poset.one α ∧ ForcesMem poset r c τ) ∧
        ∀ β ∈ α,
          ((∃ c ∈ M, c = check poset.one β ∧ ForcesMem poset r c σ) ∧
            ∃ ξ ∈ aleph1In M, ZFSet.pair (ZFSet.pair α β) ξ ∈ ψ ∧
              ZFSet.pair (ZFSet.pair (∅ : ZFSet.{u}) ξ) (zfNat.{u} 1) ∈ r) ∨
          ((∃ c ∈ M, c = check poset.one β ∧
            ∀ u ∈ poset.P, poset.Le u r → ¬ ForcesMem poset u c σ) ∧
            ∃ ξ ∈ aleph1In M, ZFSet.pair (ZFSet.pair α β) ξ ∈ ψ ∧
              ZFSet.pair (ZFSet.pair (∅ : ZFSet.{u}) ξ) (∅ : ZFSet.{u}) ∈ r)) :=
    DefinablePred.bex_const hTrans h1M (hTau.and (DefinablePred.ball hTrans 0 (hBPos.or hBNeg)))
  exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
    refine exists_congr fun α => and_congr_right fun hα => and_congr
      ⟨fun ⟨_, _, hE, hF⟩ => hE ▸ hF, fun hF =>
        ⟨check poset.one α, check_mem poset.one_mem (hTrans h1M hα), rfl, hF⟩⟩
      (forall_congr' fun β => imp_congr_right fun hβα => ?_)
    have hβ1 : β ∈ aleph1In M := isOrdinal_aleph1In.isTransitive _ hα hβα
    have hβM : β ∈ M := hTrans h1M hβ1
    have hψp := pair_apply_mem (isFunction_of_isFunc hψInj.1)
      ((dom_eq_of_isFunc hψInj.1).symm ▸ ZFSet.pair_mem_prod.mpr ⟨hα, hβ1⟩)
    have hξ1 := (ZFSet.pair_mem_prod.mp (hψInj.1.1 hψp)).2
    refine or_congr (and_congr
      ⟨fun ⟨_, _, hE, hF⟩ => hE ▸ hF, fun hF => ⟨check poset.one β, check_mem poset.one_mem hβM,
        rfl, hF⟩⟩
      ⟨fun ⟨ξ, _, h1, h2⟩ => (apply_eq_of_mem (isFunction_of_isFunc hψInj.1) h1) ▸ h2,
       fun h2 => ⟨apply ψ (ZFSet.pair α β), hξ1, hψp, h2⟩⟩)
      (and_congr
        ⟨fun ⟨_, _, hE, hF⟩ => hE ▸ hF, fun hF => ⟨check poset.one β, check_mem poset.one_mem hβM,
          rfl, hF⟩⟩
        ⟨fun ⟨ξ, _, h1, h2⟩ => (apply_eq_of_mem (isFunction_of_isFunc hψInj.1) h1) ▸ h2,
         fun h2 => ⟨apply ψ (ZFSet.pair α β), hξ1, hψp, h2⟩⟩)) poset.P_mem

/-- Helper for `addOmega1Poset_forces_diamondIn`: bound `α''` appearing in `dom q`. -/
private theorem b3_addOmega1_diamond_dom_bound {M : Set ZFSet.{u}} [TransitiveModel M]
    {κ ψ q : ZFSet.{u}} (hκM : κ ∈ M) (h0κ : (∅ : ZFSet.{u}) ∈ κ)
    (hψM : ψ ∈ M) (hψInj : IsInjection (ZFSet.prod (aleph1In M) (aleph1In M)) (aleph1In M) ψ)
    (hqP : q ∈ (addOmega1Poset M κ hκM).P) :
    ∃ μ ∈ aleph1In M, ∀ α'' ∈ aleph1In M, ∀ β'' ∈ aleph1In M,
      ZFSet.pair (∅ : ZFSet.{u}) (apply ψ (ZFSet.pair α'' β'')) ∈ dom q → α'' ∈ μ := by
  let poset := addOmega1Poset M κ hκM
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have h0M : (∅ : ZFSet.{u}) ∈ M := TransitiveModel.empty_mem M
  have hqM : q ∈ M := TransitiveModel.trans poset.P_mem hqP
  have hqCnt : IsCountableIn M (dom q) := ((mem_addOmega1Poset_P hκM).mp hqP).2.2.2
  let U := ZFSet.sep (fun α'' => ∃ β'' ∈ aleph1In M,
      ∃ ξ ∈ aleph1In M, ZFSet.pair (ZFSet.pair α'' β'') ξ ∈ ψ ∧
        ZFSet.pair (∅ : ZFSet.{u}) ξ ∈ dom q) (aleph1In M)
  have hUM : U ∈ M := by
    have hP11 := TransitiveModel.prod_mem h1M h1M
    have h0W1 := TransitiveModel.prod_mem hκM h1M
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ β'' ∈ ρ 1, ∃ ξ ∈ ρ 1, ∃ ab ∈ ρ 2, ab = ZFSet.pair (ρ 0) β'' ∧
          ZFSet.pair ab ξ ∈ ρ 3 ∧ ∃ zξ ∈ ρ 4, zξ = ZFSet.pair (ρ 5) ξ ∧ zξ ∈ ρ 6) :=
      PureDelta0.bex 1 (PureDelta0.bex 2 (PureDelta0.bex 4
        ((PureDelta0.isPair 3 2 0).and ((PureDelta0.pair_mem 0 1 6).and
          (PureDelta0.bex 7 ((PureDelta0.isPair 9 2 0).and (PureDelta0.mem 0 10)))))))
    have hD1 := hRaw.toDefinable1 (M := M)
      [aleph1In M, ZFSet.prod (aleph1In M) (aleph1In M),
       ψ, ZFSet.prod κ (aleph1In M), ∅, dom q] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl | rfl
        · exact h1M
        · exact hP11
        · exact hψM
        · exact h0W1
        · exact h0M
        · exact dom_mem hqM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
      refine exists_congr fun β'' => and_congr_right fun hβ'' =>
        exists_congr fun ξ => and_congr_right fun hξ => ⟨fun ⟨_, _, hE, h1, _, _, hE2, h2⟩ =>
          ⟨hE ▸ h1, hE2 ▸ h2⟩, fun ⟨h1, h2⟩ => ?_⟩
      have hab := (ZFSet.pair_mem_prod.mp (hψInj.1.1 h1)).1
      exact ⟨ZFSet.pair (ρ 0) β'', hab, rfl, h1, ZFSet.pair ∅ ξ,
        ZFSet.pair_mem_prod.mpr ⟨h0κ, hξ⟩, rfl, h2⟩) h1M
  -- `U` injects into `dom q`? Wait: `dom q` surjects onto `U` (each `(0, ξ) ∈ dom q` has at most
  -- one `(α'', β'')` by injectivity of `ψ`!)!
  have hUCnt : IsCountableIn M U := by
    let g := ZFSet.sep (fun z => ∃ α'' ∈ U, ∃ x ∈ dom q, z = ZFSet.pair α'' x ∧
        ∃ β'' ∈ aleph1In M, ∃ ξ ∈ aleph1In M,
          ZFSet.pair (ZFSet.pair α'' β'') ξ ∈ ψ ∧ x = ZFSet.pair (∅ : ZFSet.{u}) ξ ∧
          ∀ β₀ ∈ β'', ∀ ξ₀ ∈ aleph1In M,
            ZFSet.pair (ZFSet.pair α'' β₀) ξ₀ ∈ ψ → ZFSet.pair (∅ : ZFSet.{u}) ξ₀ ∉ dom q)
      (ZFSet.prod U (dom q))
    have hgM : g ∈ M := by
      have hP11 := TransitiveModel.prod_mem h1M h1M
      have h0W1 := TransitiveModel.prod_mem hκM h1M
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ α'' ∈ ρ 1, ∃ x ∈ ρ 2, ρ 0 = ZFSet.pair α'' x ∧
            ∃ β'' ∈ ρ 3, ∃ ξ ∈ ρ 3, ∃ ab ∈ ρ 4, ab = ZFSet.pair α'' β'' ∧
              ZFSet.pair ab ξ ∈ ρ 5 ∧ x = ZFSet.pair (ρ 6) ξ ∧
              ∀ β₀ ∈ β'', ∀ ξ₀ ∈ ρ 3, ∀ ab₀ ∈ ρ 4, ab₀ = ZFSet.pair α'' β₀ →
                ZFSet.pair ab₀ ξ₀ ∈ ρ 5 → ∀ z₀ ∈ ρ 7, z₀ = ZFSet.pair (ρ 6) ξ₀ → z₀ ∉ ρ 2) :=
        PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
          (PureDelta0.bex 5 (PureDelta0.bex 6 (PureDelta0.bex 8
            ((PureDelta0.isPair 4 2 0).and ((PureDelta0.pair_mem 0 1 10).and
              ((PureDelta0.isPair 11 1 3).and (PureDelta0.ball 2 (PureDelta0.ball 9
                (PureDelta0.ball 11 ((PureDelta0.isPair 7 2 0).imp
                  ((PureDelta0.pair_mem 0 1 13).imp
                    (PureDelta0.ball 15 ((PureDelta0.isPair 15 2 0).imp
                      (PureDelta0.mem 0 11).not)))))))))))))))
      have hD1 := hRaw.toDefinable1 (M := M)
        [U, dom q, aleph1In M, ZFSet.prod (aleph1In M) (aleph1In M),
         ψ, ∅, ZFSet.prod κ (aleph1In M)] (fun z hz => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl
          · exact hUM
          · exact dom_mem hqM
          · exact h1M
          · exact hP11
          · exact hψM
          · exact h0M
          · exact h0W1)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList,
          List.getD_cons_zero, List.getD_cons_succ]
        refine exists_congr fun α'' => and_congr_right fun hα'' =>
          exists_congr fun x => and_congr_right fun _ => and_congr_right fun _ =>
          exists_congr fun β'' => and_congr_right fun hβ'' =>
          exists_congr fun ξ => and_congr_right fun hξ => ⟨?_, ?_⟩
        · rintro ⟨_, _, rfl, h1, h2, hMin⟩
          refine ⟨h1, h2, fun β₀ hβ₀ ξ₀ hξ₀ hψ₀ => ?_⟩
          have hα''1 := (ZFSet.mem_sep.mp hα'').1
          have hβ₀1 := isOrdinal_aleph1In.isTransitive _ hβ'' hβ₀
          exact hMin β₀ hβ₀ ξ₀ hξ₀ (ZFSet.pair α'' β₀) (ZFSet.pair_mem_prod.mpr ⟨hα''1, hβ₀1⟩)
            rfl hψ₀ (ZFSet.pair ∅ ξ₀) (ZFSet.pair_mem_prod.mpr ⟨h0κ, hξ₀⟩) rfl
        · rintro ⟨h1, h2, hMin⟩
          have hα''1 := (ZFSet.mem_sep.mp hα'').1
          exact ⟨ZFSet.pair α'' β'', ZFSet.pair_mem_prod.mpr ⟨hα''1, hβ''⟩, rfl, h1, h2,
            fun β₀ hβ₀ ξ₀ hξ₀ _ _ hE hψ₀ _ _ hE2 => hE2 ▸ hMin β₀ hβ₀ ξ₀ hξ₀ (hE ▸ hψ₀)⟩)
        (TransitiveModel.prod_mem hUM (dom_mem hqM))
    have hgInj : IsInjection U (dom q) g := by
      refine ⟨⟨ZFSet.sep_subset, fun α'' hα'' => ?_⟩, fun α₁ hα₁ α₂ hα₂ x _ h1 h2 => ?_⟩
      · obtain ⟨_, β₀, hβ₀1, ξ₀, hξ₀1, hψ₀, h0ξ₀⟩ := ZFSet.mem_sep.mp hα''
        let S : Set Ordinal.{u} :=
          { rk | ∃ β'' ∈ aleph1In M, rk = β''.rank ∧
              ∃ ξ ∈ aleph1In M, ZFSet.pair (ZFSet.pair α'' β'') ξ ∈ ψ ∧
                ZFSet.pair (∅ : ZFSet.{u}) ξ ∈ dom q }
        obtain ⟨β'', hβ''1, hβrk, ξ, hξ1, hψp, h0ξ⟩ :=
          WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S
            ⟨β₀.rank, β₀, hβ₀1, rfl, ξ₀, hξ₀1, hψ₀, h0ξ₀⟩
        have hMin : ∀ β' ∈ β'', ∀ ξ' ∈ aleph1In M,
            ZFSet.pair (ZFSet.pair α'' β') ξ' ∈ ψ → ZFSet.pair (∅ : ZFSet.{u}) ξ' ∉ dom q :=
          fun β' hβ' ξ' hξ' hψ' h0ξ' =>
            WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) S
              ⟨β', isOrdinal_aleph1In.isTransitive _ hβ''1 hβ', rfl, ξ', hξ', hψ', h0ξ'⟩
              (hβrk ▸ ZFSet.rank_lt_of_mem hβ')
        refine ⟨ZFSet.pair ∅ ξ, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hα'', h0ξ⟩,
          α'', hα'', ZFSet.pair ∅ ξ, h0ξ, rfl, β'', hβ''1, ξ, hξ1, hψp, rfl, hMin⟩,
          fun x' hx' => ?_⟩
        obtain ⟨_, _, _, _, hx'D, hp, β', hβ'1, ξ', hξ'1, hψ', rfl, hMin'⟩ := ZFSet.mem_sep.mp hx'
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
        rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph1In.mem hβ'1)
            (isOrdinal_aleph1In.mem hβ''1) with hlt | heq | hgt
        · exact (hMin β' hlt ξ' hξ'1 hψ' hx'D).elim
        · rw [(isFunction_of_isFunc hψInj.1).2 _ ξ' ξ (heq ▸ hψ') hψp]
        · exact (hMin' β'' hgt ξ hξ1 hψp h0ξ).elim
      · obtain ⟨_, _, _, _, _, hp1, β₁, hβ₁1, ξ₁, hξ₁1, hψ₁, hxeq1, _⟩ := ZFSet.mem_sep.mp h1
        obtain ⟨_, _, _, _, _, hp2, β₂, hβ₂1, ξ₂, hξ₂1, hψ₂, hxeq2, _⟩ := ZFSet.mem_sep.mp h2
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2
        have hξEq : ξ₁ = ξ₂ := (ZFSet.pair_inj.mp (hxeq1.symm.trans hxeq2)).2
        have hα₁1 := (ZFSet.mem_sep.mp hα₁).1
        have hα₂1 := (ZFSet.mem_sep.mp hα₂).1
        exact (ZFSet.pair_inj.mp (hψInj.2 _ (ZFSet.pair_mem_prod.mpr ⟨hα₁1, hβ₁1⟩)
          _ (ZFSet.pair_mem_prod.mpr ⟨hα₂1, hβ₂1⟩) ξ₂ hξ₂1 (hξEq ▸ hψ₁) hψ₂)).1
    exact isCountableIn_of_hasInjectionIn hUM (dom_mem hqM) ⟨g, hgM, hgInj⟩ hqCnt
  obtain ⟨μ, hμ1, hμU⟩ := exists_bound_of_isCountableIn_aleph1 hUM ZFSet.sep_subset hUCnt
  refine ⟨μ, hμ1, fun α'' hα''1 β'' hβ''1 hDom => ?_⟩
  have hψp := pair_apply_mem (isFunction_of_isFunc hψInj.1)
    ((dom_eq_of_isFunc hψInj.1).symm ▸ ZFSet.pair_mem_prod.mpr ⟨hα''1, hβ''1⟩)
  exact hμU α'' (ZFSet.mem_sep.mpr ⟨hα''1, β'', hβ''1, apply ψ (ZFSet.pair α'' β''),
    (ZFSet.pair_mem_prod.mp (hψInj.1.1 hψp)).2, hψp, hDom⟩)

/-- Helper for `addOmega1Poset_forces_diamondIn`: `GoodStep ∈ M`. -/
private theorem b3_addOmega1_diamond_goodstep_mem {M : Set ZFSet.{u}} [TransitiveModel M]
    {κ ψ σ τ : ZFSet.{u}} (hκM : κ ∈ M) (h0κ : (∅ : ZFSet.{u}) ∈ κ) (hψM : ψ ∈ M) (hσM : σ ∈ M)
      (hτM : τ ∈ M) :
    let poset := addOmega1Poset M κ hκM
    let P1 := ZFSet.prod poset.P (aleph1In M)
    ZFSet.sep (fun z =>
      ∃ q ∈ poset.P, ∃ α ∈ aleph1In M, ∃ q' ∈ poset.P, ∃ α' ∈ aleph1In M,
        z = ZFSet.pair (ZFSet.pair q α) (ZFSet.pair q' α') ∧ poset.Le q' q ∧ α ∈ α' ∧
        (∀ β ∈ α, ForcesMem poset q' (check poset.one β) σ ∨
          ∀ u ∈ poset.P, poset.Le u q' → ¬ ForcesMem poset u (check poset.one β) σ) ∧
        (∃ γ ∈ α', α ∈ γ ∧ ForcesMem poset q' (check poset.one γ) τ) ∧
        (∀ α'' ∈ aleph1In M, ∀ β'' ∈ aleph1In M, ∀ ξ ∈ aleph1In M,
          ZFSet.pair (ZFSet.pair α'' β'') ξ ∈ ψ → ZFSet.pair (∅ : ZFSet.{u}) ξ ∈ dom q → α'' ∈ α'))
      (ZFSet.prod P1 P1) ∈ M := by
  let poset := addOmega1Poset M κ hκM
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have h0M : (∅ : ZFSet.{u}) ∈ M := TransitiveModel.empty_mem M
  let P1 := ZFSet.prod poset.P (aleph1In M)
  have hP1M : P1 ∈ M := TransitiveModel.prod_mem poset.P_mem h1M
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hFMDef := definable3_forcesMem poset
  have hChkDef := definable2_check poset.one_mem
  have hP11 := TransitiveModel.prod_mem h1M h1M
  have h0W1 := TransitiveModel.prod_mem hκM h1M
  -- env inside `∃ q α q' α'`: `0=α', 1=q', 2=α, 3=q, 4=z`
  have hEqZ : DefinablePred M (fun ρ =>
      ∃ p1 ∈ P1, p1 = ZFSet.pair (ρ 3) (ρ 2) ∧ ∃ p2 ∈ P1, p2 = ZFSet.pair (ρ 1) (ρ 0) ∧
        ρ 4 = ZFSet.pair p1 p2) :=
    (DefinablePred.bex_const hTrans hP1M ((Delta0Pred.isPair hTrans hNe 4 3 0).toDefinable.and
      (DefinablePred.bex_const hTrans hP1M ((Delta0Pred.isPair hTrans hNe 3 2 0).toDefinable.and
        (Delta0Pred.isPair hTrans hNe 1 0 6).toDefinable))))
  have hDecP : DefinablePred M (fun ρ =>
      ∀ β ∈ ρ 2, ∃ c ∈ M, c = check poset.one β ∧
        (ForcesMem poset (ρ 1) c σ ∨
         ∀ u ∈ poset.P, poset.Le u (ρ 1) → ¬ ForcesMem poset u c σ)) :=
    DefinablePred.ball hTrans 2
      (DefinablePred.ex ((hChkDef.reindex (fun | 0 => 1 | 1 => 0 | n => n)).and
        (((hFMDef.reindex (fun | 0 => 4 | 1 => 1 | 2 => 0 | n => n)).spec hσM).or
         (DefinablePred.ball_const hTrans poset.P_mem
           ((poset.delta0_le 0 4).toDefinable.imp
             ((hFMDef.reindex (fun | 0 => 1 | 1 => 2 | 2 => 0 | n => n)).spec hσM).not)))))
  have hGamP : DefinablePred M (fun ρ =>
      ∃ γ ∈ ρ 0, ρ 2 ∈ γ ∧ ∃ c ∈ M, c = check poset.one γ ∧
        ForcesMem poset (ρ 1) c τ) :=
    DefinablePred.bex hTrans 0 ((Delta0Pred.mem hNe 3 0).toDefinable.and
      (DefinablePred.ex ((hChkDef.reindex (fun | 0 => 1 | 1 => 0 | n => n)).and
        ((hFMDef.reindex (fun | 0 => 4 | 1 => 1 | 2 => 0 | n => n)).spec hτM))))
  have hBndRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      -- 0=α', 1=q', 2=α, 3=q, 4=z, 5=ω₁, 6=ω₁×ω₁, 7=ψ, 8=κ×ω₁, 9=∅
      ∀ α'' ∈ ρ 5, ∀ β'' ∈ ρ 5, ∀ ξ ∈ ρ 5,
        ∀ ab ∈ ρ 6, ab = ZFSet.pair α'' β'' → ZFSet.pair ab ξ ∈ ρ 7 →
          ∀ zξ ∈ ρ 8, zξ = ZFSet.pair (ρ 9) ξ → zξ ∈ dom (ρ 3) → α'' ∈ ρ 0) :=
    PureDelta0.ball 5 (PureDelta0.ball 6 (PureDelta0.ball 7 (PureDelta0.ball 9
      ((PureDelta0.isPair 3 2 0).imp ((PureDelta0.pair_mem 0 1 11).imp
        (PureDelta0.ball 12 ((PureDelta0.isPair 14 2 0).imp
          ((PureDelta0.mem_dom 0 8).imp (PureDelta0.mem 4 5)))))))))
  have hBndP : DefinablePred M (fun ρ =>
      ∀ α'' ∈ aleph1In M, ∀ β'' ∈ aleph1In M, ∀ ξ ∈ aleph1In M,
        ∀ ab ∈ ZFSet.prod (aleph1In M) (aleph1In M),
          ab = ZFSet.pair α'' β'' → ZFSet.pair ab ξ ∈ ψ →
            ∀ zξ ∈ ZFSet.prod κ (aleph1In M),
              zξ = ZFSet.pair (∅ : ZFSet.{u}) ξ → zξ ∈ dom (ρ 3) → α'' ∈ ρ 0) := by
    -- Reindex `hBndRaw` so the 5 constant parameters sit at indices 0..4 and `α',q',α,q,z` at 5..9,
    -- then specialize 5 times!
    have hRe := (b3_pureDelta0_toDefinablePred (M := M) hBndRaw).reindex
      (fun | 0 => 5 | 1 => 6 | 2 => 7 | 3 => 8 | 4 => 9
           | 5 => 0 | 6 => 1 | 7 => 2 | 8 => 3 | 9 => 4 | n => n)
    have hS := ((((hRe.spec h1M).spec hP11).spec hψM).spec h0W1).spec h0M
    exact hS.of_iff fun _ _ => by simp only [Function.comp_apply, envCons_zero, envCons_succ]
  have hD1 : Definable1 M (fun z =>
      ∃ q ∈ poset.P, ∃ α ∈ aleph1In M, ∃ q' ∈ poset.P, ∃ α' ∈ aleph1In M,
        (∃ p1 ∈ P1, p1 = ZFSet.pair q α ∧ ∃ p2 ∈ P1, p2 = ZFSet.pair q' α' ∧
          z = ZFSet.pair p1 p2) ∧ poset.Le q' q ∧ α ∈ α' ∧
        (∀ β ∈ α, ∃ c ∈ M, c = check poset.one β ∧
          (ForcesMem poset q' c σ ∨
           ∀ u ∈ poset.P, poset.Le u q' → ¬ ForcesMem poset u c σ)) ∧
        (∃ γ ∈ α', α ∈ γ ∧ ∃ c ∈ M, c = check poset.one γ ∧
          ForcesMem poset q' c τ) ∧
        (∀ α'' ∈ aleph1In M, ∀ β'' ∈ aleph1In M, ∀ ξ ∈ aleph1In M,
          ∀ ab ∈ ZFSet.prod (aleph1In M) (aleph1In M),
            ab = ZFSet.pair α'' β'' → ZFSet.pair ab ξ ∈ ψ →
              ∀ zξ ∈ ZFSet.prod κ (aleph1In M),
                zξ = ZFSet.pair (∅ : ZFSet.{u}) ξ → zξ ∈ dom q → α'' ∈ α')) :=
    DefinablePred.bex_const hTrans poset.P_mem
      (DefinablePred.bex_const hTrans h1M
        (DefinablePred.bex_const hTrans poset.P_mem
          (DefinablePred.bex_const hTrans h1M
            (hEqZ.and ((poset.delta0_le 1 3).toDefinable.and
              ((Delta0Pred.mem hNe 2 0).toDefinable.and
                (hDecP.and (hGamP.and hBndP))))))))
  exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
    refine exists_congr fun q => and_congr_right fun hq =>
      exists_congr fun α => and_congr_right fun hα =>
      exists_congr fun q' => and_congr_right fun hq' =>
      exists_congr fun α' => and_congr_right fun hα' =>
      and_congr ⟨fun ⟨_, _, rfl, _, _, rfl, h⟩ => h, fun h =>
        ⟨ZFSet.pair q α, ZFSet.pair_mem_prod.mpr ⟨hq, hα⟩, rfl,
          ZFSet.pair q' α', ZFSet.pair_mem_prod.mpr ⟨hq', hα'⟩, rfl, h⟩⟩
      (and_congr Iff.rfl (and_congr Iff.rfl (and_congr
        (forall_congr' fun β => imp_congr_right fun hβα =>
          ⟨fun ⟨_, _, hE, h⟩ => hE ▸ h, fun h =>
            ⟨check poset.one β, check_mem poset.one_mem
              (hTrans h1M (isOrdinal_aleph1In.isTransitive _ hα hβα)), rfl, h⟩⟩)
        (and_congr (exists_congr fun γ => and_congr_right fun hγα' => and_congr_right fun _ =>
          ⟨fun ⟨_, _, hE, h⟩ => hE ▸ h, fun h =>
            ⟨check poset.one γ, check_mem poset.one_mem
              (hTrans h1M (isOrdinal_aleph1In.isTransitive _ hα' hγα')), rfl, h⟩⟩)
          (forall_congr' fun α'' => imp_congr_right fun hα'' =>
           forall_congr' fun β'' => imp_congr_right fun hβ'' =>
           forall_congr' fun ξ => imp_congr_right fun hξ =>
            ⟨fun h h1 h2 => h _ (ZFSet.pair_mem_prod.mpr ⟨hα'', hβ''⟩) rfl h1
              _ (ZFSet.pair_mem_prod.mpr ⟨h0κ, hξ⟩) rfl h2,
             fun h _ _ hE1 h1 _ _ hE2 h2 => h (hE1 ▸ h1) (hE2 ▸ h2)⟩))))))
    (TransitiveModel.prod_mem hP1M hP1M)

/-- Helper for `addOmega1Poset_forces_diamondIn`: build the `ω`-chain `(qSeq, αSeq)` in `M`. -/
private theorem b3_addOmega1_diamond_chain {M : Set ZFSet.{u}} [TransitiveModel M]
    {κ ψ σ τ p₀ q₀ GoodStep : ZFSet.{u}} (hκM : κ ∈ M)
    (hψInj : IsInjection (ZFSet.prod (aleph1In M) (aleph1In M)) (aleph1In M) ψ)
    (hq₀P : q₀ ∈ (addOmega1Poset M κ hκM).P) (hq₀p₀ : (addOmega1Poset M κ hκM).Le q₀ p₀)
    (hGoodStepM : GoodStep ∈ M)
    (hGoodStepDef : GoodStep = ZFSet.sep (fun z =>
      ∃ q ∈ (addOmega1Poset M κ hκM).P, ∃ α ∈ aleph1In M,
      ∃ q' ∈ (addOmega1Poset M κ hκM).P, ∃ α' ∈ aleph1In M,
        z = ZFSet.pair (ZFSet.pair q α) (ZFSet.pair q' α') ∧
        (addOmega1Poset M κ hκM).Le q' q ∧ α ∈ α' ∧
        (∀ β ∈ α, ForcesMem (addOmega1Poset M κ hκM) q' (check (addOmega1Poset M κ hκM).one β) σ ∨
          ∀ u ∈ (addOmega1Poset M κ hκM).P, (addOmega1Poset M κ hκM).Le u q' →
            ¬ ForcesMem (addOmega1Poset M κ hκM) u (check (addOmega1Poset M κ hκM).one β) σ) ∧
        (∃ γ ∈ α', α ∈ γ ∧
          ForcesMem (addOmega1Poset M κ hκM) q' (check (addOmega1Poset M κ hκM).one γ) τ) ∧
        (∀ α'' ∈ aleph1In M, ∀ β'' ∈ aleph1In M, ∀ ξ ∈ aleph1In M,
          ZFSet.pair (ZFSet.pair α'' β'') ξ ∈ ψ → ZFSet.pair (∅ : ZFSet.{u}) ξ ∈ dom q → α'' ∈ α'))
      (ZFSet.prod (ZFSet.prod (addOmega1Poset M κ hκM).P (aleph1In M))
        (ZFSet.prod (addOmega1Poset M κ hκM).P (aleph1In M))))
    (hOneStep : ∀ q ∈ (addOmega1Poset M κ hκM).P, (addOmega1Poset M κ hκM).Le q p₀ →
      ∀ α ∈ aleph1In M,
        ∃ q' ∈ (addOmega1Poset M κ hκM).P, ∃ α' ∈ aleph1In M,
          (addOmega1Poset M κ hκM).Le q' q ∧ α ∈ α' ∧
          (∀ β ∈ α, ForcesMem (addOmega1Poset M κ hκM) q' (check (addOmega1Poset M κ hκM).one β) σ ∨
            ∀ u ∈ (addOmega1Poset M κ hκM).P, (addOmega1Poset M κ hκM).Le u q' →
              ¬ ForcesMem (addOmega1Poset M κ hκM) u (check (addOmega1Poset M κ hκM).one β) σ) ∧
          (∃ γ ∈ α', α ∈ γ ∧
            ForcesMem (addOmega1Poset M κ hκM) q' (check (addOmega1Poset M κ hκM).one γ) τ) ∧
          (∀ α'' ∈ aleph1In M, ∀ β'' ∈ aleph1In M,
            ZFSet.pair (∅ : ZFSet.{u}) (apply ψ (ZFSet.pair α'' β'')) ∈ dom q → α'' ∈ α')) :
    let poset := addOmega1Poset M κ hκM
    ∃ ch ∈ M, ∃ qSeq ∈ M, ∃ αSeq ∈ M,
      ZFSet.IsFunc ZFSet.omega poset.P qSeq ∧
      ZFSet.IsFunc ZFSet.omega (aleph1In M) αSeq ∧
      (∀ n ∈ ZFSet.omega, apply ch n = ZFSet.pair (apply qSeq n) (apply αSeq n)) ∧
      apply qSeq ∅ = q₀ ∧
      (∀ k : ℕ, poset.Le (apply qSeq (zfNat.{u} k)) p₀ ∧
        ZFSet.pair (apply ch (zfNat.{u} k)) (apply ch (zfNat.{u} (k + 1))) ∈ GoodStep) ∧
      (∀ n ∈ ZFSet.omega, poset.Le (apply qSeq (insert n n)) (apply qSeq n)) := by
  let poset := addOmega1Poset M κ hκM
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  let P1 := ZFSet.prod poset.P (aleph1In M)
  have hP1M : P1 ∈ M := TransitiveModel.prod_mem poset.P_mem h1M
  let StepP1 : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop := fun _ a b =>
    ZFSet.pair a b ∈ GoodStep ∨ ((∀ b' ∈ P1, ZFSet.pair a b' ∉ GoodStep) ∧ b = a)
  have hStepP1Def : Definable3 M StepP1 := by
    have hTrans := TransitiveModel.trans (M := M)
    have hNe := TransitiveModel.nonempty (M := M)
    exact ((Delta0Pred.pair_mem_const hTrans hNe hGoodStepM 1 2).or
      ((Delta0Pred.ball_const hTrans hP1M
        (Delta0Pred.pair_mem_const hTrans hNe hGoodStepM 2 0).not).and
        (Delta0Pred.eq hNe 2 1))).toDefinable
  have hStepP1Ex : ∀ n ∈ ZFSet.omega, ∀ a ∈ P1, ∃ b ∈ P1, StepP1 n a b := by
    intro _ _ a ha
    by_cases hEx : ∃ b ∈ P1, ZFSet.pair a b ∈ GoodStep
    · obtain ⟨b, hb, hab⟩ := hEx; exact ⟨b, hb, Or.inl hab⟩
    · push Not at hEx; exact ⟨a, ha, Or.inr ⟨hEx, rfl⟩⟩
  have h0In1 : (∅ : ZFSet.{u}) ∈ aleph1In M := omega_subset_aleph1In ZFSet.omega_zero
  obtain ⟨ch, hChFuns, hCh0, hChSuccNat⟩ := exists_omega_chain_of_step hP1M
    (ZFSet.pair_mem_prod.mpr ⟨hq₀P, h0In1⟩) hStepP1Def hStepP1Ex
  obtain ⟨hChM, hChFunc⟩ := (TransitiveModel.mem_funsIn hW hP1M).mp hChFuns
  -- Project `ch` to `qSeq : ω → poset.P` and `αSeq : ω → ω₁`!
  let qSeq := ZFSet.sep (fun z => ∃ n ∈ ZFSet.omega, ∃ q ∈ poset.P, z = ZFSet.pair n q ∧
      ∃ α ∈ aleph1In M, ZFSet.pair n (ZFSet.pair q α) ∈ ch) (ZFSet.prod ZFSet.omega poset.P)
  let αSeq := ZFSet.sep (fun z => ∃ n ∈ ZFSet.omega, ∃ α ∈ aleph1In M, z = ZFSet.pair n α ∧
      ∃ q ∈ poset.P, ZFSet.pair n (ZFSet.pair q α) ∈ ch) (ZFSet.prod ZFSet.omega (aleph1In M))
  have hqSeqM : qSeq ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ n ∈ ρ 1, ∃ q ∈ ρ 2, ρ 0 = ZFSet.pair n q ∧
          ∃ α ∈ ρ 3, ∃ pr ∈ ρ 4, pr = ZFSet.pair q α ∧ ZFSet.pair n pr ∈ ρ 5) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex 5 (PureDelta0.bex 7 ((PureDelta0.isPair 2 1 0).and
          (PureDelta0.pair_mem 3 0 9))))))
    have hD1 := hRaw.toDefinable1 (M := M) [ZFSet.omega, poset.P, aleph1In M, P1, ch]
      (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl
        · exact hW
        · exact poset.P_mem
        · exact h1M
        · exact hP1M
        · exact hChM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
      refine exists_congr fun n => and_congr_right fun _ =>
        exists_congr fun q => and_congr_right fun hq => and_congr_right fun _ =>
        exists_congr fun α => and_congr_right fun hα =>
        ⟨fun ⟨_, _, hE, hm⟩ => hE ▸ hm, fun hm =>
          ⟨ZFSet.pair q α, ZFSet.pair_mem_prod.mpr ⟨hq, hα⟩, rfl, hm⟩⟩)
      (TransitiveModel.prod_mem hW poset.P_mem)
  have hαSeqM : αSeq ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ n ∈ ρ 1, ∃ α ∈ ρ 3, ρ 0 = ZFSet.pair n α ∧
          ∃ q ∈ ρ 2, ∃ pr ∈ ρ 4, pr = ZFSet.pair q α ∧ ZFSet.pair n pr ∈ ρ 5) :=
      PureDelta0.bex 1 (PureDelta0.bex 4 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex 4 (PureDelta0.bex 7 ((PureDelta0.isPair 1 2 0).and
          (PureDelta0.pair_mem 3 0 9))))))
    have hD1 := hRaw.toDefinable1 (M := M) [ZFSet.omega, poset.P, aleph1In M, P1, ch]
      (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl
        · exact hW
        · exact poset.P_mem
        · exact h1M
        · exact hP1M
        · exact hChM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
      refine exists_congr fun n => and_congr_right fun _ =>
        exists_congr fun α => and_congr_right fun hα => and_congr_right fun _ =>
        exists_congr fun q => and_congr_right fun hq =>
        ⟨fun ⟨_, _, hE, hm⟩ => hE ▸ hm, fun hm =>
          ⟨ZFSet.pair q α, ZFSet.pair_mem_prod.mpr ⟨hq, hα⟩, rfl, hm⟩⟩)
      (TransitiveModel.prod_mem hW h1M)
  have hqSeqFunc : ZFSet.IsFunc ZFSet.omega poset.P qSeq := by
    refine ⟨ZFSet.sep_subset, fun n hn => ?_⟩
    obtain ⟨pr, hnpr, hu⟩ := hChFunc.2 n hn
    obtain ⟨q, hqP, α, hα1, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.pair_mem_prod.mp (hChFunc.1 hnpr)).2
    refine ⟨q, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hn, hqP⟩, n, hn, q, hqP, rfl,
      α, hα1, hnpr⟩, fun q' hq' => ?_⟩
    obtain ⟨_, _, _, _, _, hp, α', _, hnpr'⟩ := ZFSet.mem_sep.mp hq'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    exact (ZFSet.pair_inj.mp (hu _ hnpr')).1
  have hαSeqFunc : ZFSet.IsFunc ZFSet.omega (aleph1In M) αSeq := by
    refine ⟨ZFSet.sep_subset, fun n hn => ?_⟩
    obtain ⟨pr, hnpr, hu⟩ := hChFunc.2 n hn
    obtain ⟨q, hqP, α, hα1, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.pair_mem_prod.mp (hChFunc.1 hnpr)).2
    refine ⟨α, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hn, hα1⟩, n, hn, α, hα1, rfl,
      q, hqP, hnpr⟩, fun α' hα' => ?_⟩
    obtain ⟨_, _, _, _, _, hp, q', _, hnpr'⟩ := ZFSet.mem_sep.mp hα'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    exact (ZFSet.pair_inj.mp (hu _ hnpr')).2
  have hChPair : ∀ n ∈ ZFSet.omega,
      apply ch n = ZFSet.pair (apply qSeq n) (apply αSeq n) := by
    intro n hn
    obtain ⟨pr, hnpr, _⟩ := hChFunc.2 n hn
    obtain ⟨q, hqP, α, hα1, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.pair_mem_prod.mp (hChFunc.1 hnpr)).2
    have h1 := apply_eq_of_mem (isFunction_of_isFunc hChFunc) hnpr
    have h2 := apply_eq_of_mem (isFunction_of_isFunc hqSeqFunc)
      (ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hn, hqP⟩, n, hn, q, hqP, rfl, α, hα1, hnpr⟩)
    have h3 := apply_eq_of_mem (isFunction_of_isFunc hαSeqFunc)
      (ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hn, hα1⟩, n, hn, α, hα1, rfl, q, hqP, hnpr⟩)
    rw [h1, h2, h3]
  have hq0Eq : apply qSeq ∅ = q₀ :=
    (ZFSet.pair_inj.mp ((hChPair ∅ ZFSet.omega_zero).symm.trans hCh0)).1
  -- Inductively, for every `k : ℕ`, `qSeq(k) ≤ p₀` AND `(ch(k), ch(k+1)) ∈ GoodStep`!
  have hChainGood : ∀ k : ℕ, poset.Le (apply qSeq (zfNat.{u} k)) p₀ ∧
      ZFSet.pair (apply ch (zfNat.{u} k)) (apply ch (zfNat.{u} (k + 1))) ∈ GoodStep := by
    have hStepOf : ∀ k : ℕ, poset.Le (apply qSeq (zfNat.{u} k)) p₀ →
        ZFSet.pair (apply ch (zfNat.{u} k)) (apply ch (zfNat.{u} (k + 1))) ∈ GoodStep := by
      intro k hqnp₀
      have hn := zfNat_mem_omega k
      have hqnP := apply_mem_codomain hqSeqFunc hn
      have hαn1 := apply_mem_codomain hαSeqFunc hn
      obtain ⟨q', hq'P, α', hα'1, hq'q, hαlt, hDec, hGam, hBnd⟩ := hOneStep _ hqnP hqnp₀ _ hαn1
      have hExGS : ZFSet.pair (apply ch (zfNat k)) (ZFSet.pair q' α') ∈ GoodStep := by
        rw [hGoodStepDef, hChPair (zfNat k) hn]
        refine ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
          ⟨ZFSet.pair_mem_prod.mpr ⟨hqnP, hαn1⟩, ZFSet.pair_mem_prod.mpr ⟨hq'P, hα'1⟩⟩,
          apply qSeq (zfNat k), hqnP, apply αSeq (zfNat k), hαn1, q', hq'P, α', hα'1, rfl,
          hq'q, hαlt, hDec, hGam, fun α'' hα'' β'' hβ'' ξ _ hψp hDom => ?_⟩
        have hξEq := apply_eq_of_mem (isFunction_of_isFunc hψInj.1) hψp
        exact hBnd α'' hα'' β'' hβ'' (hξEq.symm ▸ hDom)
      rcases hChSuccNat k with hGS | ⟨hNo, _⟩
      · exact hGS
      · exact (hNo _ (ZFSet.pair_mem_prod.mpr ⟨hq'P, hα'1⟩) hExGS).elim
    intro k; induction k with
    | zero =>
      have h0 : poset.Le (apply qSeq (zfNat.{u} 0)) p₀ := hq0Eq.symm ▸ hq₀p₀
      exact ⟨h0, hStepOf 0 h0⟩
    | succ k ih =>
      obtain ⟨hqkp₀, hGS⟩ := ih
      obtain ⟨_, q, _, α, _, q', _, α', _, hp, hq'q, _⟩ := ZFSet.mem_sep.mp (hGoodStepDef ▸ hGS)
      obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp hp
      rw [hChPair (zfNat k) (zfNat_mem_omega k)] at h1
      rw [hChPair (zfNat (k + 1)) (zfNat_mem_omega (k + 1))] at h2
      obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp h1; obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp h2
      have hSuccLe : poset.Le (apply qSeq (zfNat.{u} (k + 1))) p₀ := poset.le_trans hq'q hqkp₀
      exact ⟨hSuccLe, hStepOf (k + 1) hSuccLe⟩
  -- Unpack `GoodStep` at every `n ∈ ω`!
  have hDesc : ∀ n ∈ ZFSet.omega, poset.Le (apply qSeq (insert n n)) (apply qSeq n) := by
    intro n hn; obtain ⟨k, rfl⟩ := mem_omega_iff.mp hn
    obtain ⟨_, _, _, _, _, _, _, _, _, hp, hle,
      _⟩ := ZFSet.mem_sep.mp (hGoodStepDef ▸ (hChainGood k).2)
    obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp hp
    rw [hChPair (zfNat k) hn] at h1; rw [hChPair (zfNat (k + 1)) (zfNat_mem_omega (k + 1))] at h2
    obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp h1; obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp h2
    exact hle
  exact ⟨ch, hChM, qSeq, hqSeqM, αSeq, hαSeqM, hqSeqFunc, hαSeqFunc, hChPair, hq0Eq, hChainGood,
    hDesc⟩

/-- Helper for `addOmega1Poset_forces_diamondIn`: take the limit `q_ω = ⋃ qSeq`, `α = ⋃ αSeq`. -/
private theorem b3_addOmega1_diamond_limit_cond {M : Set ZFSet.{u}} [TransitiveModel M]
    {κ q₀ qSeq αSeq : ZFSet.{u}} (hκM : κ ∈ M)
    (hqSeqM : qSeq ∈ M) (hαSeqM : αSeq ∈ M)
    (hqSeqFunc : ZFSet.IsFunc ZFSet.omega (addOmega1Poset M κ hκM).P qSeq)
    (hαSeqFunc : ZFSet.IsFunc ZFSet.omega (aleph1In M) αSeq)
    (hq0Eq : apply qSeq ∅ = q₀)
    (hDesc : ∀ n ∈ ZFSet.omega,
      (addOmega1Poset M κ hκM).Le (apply qSeq (insert n n)) (apply qSeq n)) :
    let poset := addOmega1Poset M κ hκM
    let q_ω := ZFSet.sUnion (ran qSeq)
    let α := ZFSet.sUnion (ran αSeq)
    q_ω ∈ M ∧ α ∈ M ∧ q_ω ∈ poset.P ∧
      (∀ n ∈ ZFSet.omega, poset.Le q_ω (apply qSeq n)) ∧
      poset.Le q_ω q₀ ∧ α ∈ aleph1In M ∧
      (∀ n ∈ ZFSet.omega, apply αSeq n ⊆ α) := by
  let poset := addOmega1Poset M κ hκM
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h2M : zfNat.{u} 2 ∈ M := TransitiveModel.trans hW (zfNat_mem_omega 2)
  let q_ω := ZFSet.sUnion (ran qSeq)
  let α := ZFSet.sUnion (ran αSeq)
  have hq_ωM : q_ω ∈ M := TransitiveModel.sUnion_mem (ran_mem hqSeqM)
  have hαM : α ∈ M := TransitiveModel.sUnion_mem (ran_mem hαSeqM)
  -- Show `q_ω ∈ poset.P` and `q_ω ≤ qSeq(n)` for all `n ∈ ω`!
  have hqSeqMono : ∀ m n : ℕ, n ≤ m → apply qSeq (zfNat.{u} n) ⊆ apply qSeq (zfNat.{u} m) := by
    intro m; induction m with
    | zero =>
      intro n hn; have h0 : n = 0 := by omega
      subst h0; exact fun _ h => h
    | succ m ih =>
      intro n hn
      rcases Nat.eq_or_lt_of_le hn with rfl | hlt
      · exact fun _ h => h
      · have h1 := ((addOmega1Poset_le_iff hκM).mp (hDesc (zfNat m) (zfNat_mem_omega m))).2.2
        exact fun x hx => h1 (ih n (by omega) hx)
  have hq_ωP : q_ω ∈ poset.P := by
    have hSubProd : q_ω ⊆ ZFSet.prod (ZFSet.prod κ (aleph1In M)) (zfNat.{u} 2) := by
      intro z hz; obtain ⟨qn, hqnR, hzqn⟩ := ZFSet.mem_sUnion.mp hz
      obtain ⟨n, hnqn⟩ := mem_ran.mp hqnR
      exact ((mem_addOmega1Poset_P hκM).mp (ZFSet.pair_mem_prod.mp (hqSeqFunc.1 hnqn)).2).2.1 hzqn
    have hFn : IsFunction q_ω := by
      refine ⟨fun z hz => by
        obtain ⟨qn, hqnR, hzqn⟩ := ZFSet.mem_sUnion.mp hz
        obtain ⟨n, hnqn⟩ := mem_ran.mp hqnR
        exact ((mem_addOmega1Poset_P hκM).mp (ZFSet.pair_mem_prod.mp
          (hqSeqFunc.1 hnqn)).2).2.2.1.1 z hzqn,
        fun x y₁ y₂ h1 h2 => ?_⟩
      obtain ⟨q1, hq1R, h1'⟩ := ZFSet.mem_sUnion.mp h1; obtain ⟨n1, hn1⟩ := mem_ran.mp hq1R
      obtain ⟨q2, hq2R, h2'⟩ := ZFSet.mem_sUnion.mp h2; obtain ⟨n2, hn2⟩ := mem_ran.mp hq2R
      obtain ⟨k1, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (hqSeqFunc.1 hn1)).1
      obtain ⟨k2, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (hqSeqFunc.1 hn2)).1
      have hq1E := apply_eq_of_mem (isFunction_of_isFunc hqSeqFunc) hn1
      have hq2E := apply_eq_of_mem (isFunction_of_isFunc hqSeqFunc) hn2
      rw [← hq1E] at h1'; rw [← hq2E] at h2'
      let km := max k1 k2
      have hkmP := apply_mem_codomain hqSeqFunc (zfNat_mem_omega km)
      exact ((mem_addOmega1Poset_P hκM).mp hkmP).2.2.1.2 x y₁ y₂
        (hqSeqMono km k1 (Nat.le_max_left _ _) h1') (hqSeqMono km k2 (Nat.le_max_right _ _) h2')
    have hDomCnt : IsCountableIn M (dom q_ω) := by
      -- `dom q_ω ⊆ ⋃ { dom q | q ∈ ran qSeq }`, a countable union of countable sets!
      let Doms := ZFSet.sep (fun d => ∃ q ∈ ran qSeq, (∀ x ∈ d, x ∈ dom q) ∧ ∀ x ∈ dom q, x ∈ d)
        (TransitiveModel.powersetIn M (ZFSet.prod κ (aleph1In M)))
      have hDomsM : Doms ∈ M := by
        have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
            ∃ q ∈ ρ 1, (∀ x ∈ ρ 0, x ∈ dom q) ∧ ∀ x ∈ dom q, x ∈ ρ 0) :=
          PureDelta0.bex 1 ((PureDelta0.ball 1 (PureDelta0.mem_dom 0 1)).and
            (PureDelta0.ball_dom 0 (PureDelta0.mem 0 2)))
        have hD1 := hRaw.toDefinable1 (M := M) [ran qSeq] (fun z hz => by
          simp only [List.mem_singleton] at hz; exact hz ▸ ran_mem hqSeqM)
        exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
          simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero])
          (TransitiveModel.powersetIn_mem (TransitiveModel.prod_mem hκM h1M))
      have hDomSub : dom q_ω ⊆ ZFSet.sUnion Doms := fun x hx => by
        obtain ⟨y, hxy⟩ := mem_dom.mp hx
        obtain ⟨qn, hqnR, hxyqn⟩ := ZFSet.mem_sUnion.mp hxy
        obtain ⟨n, hnqn⟩ := mem_ran.mp hqnR
        have hqnP := (ZFSet.pair_mem_prod.mp (hqSeqFunc.1 hnqn)).2
        have hqnM := TransitiveModel.trans poset.P_mem hqnP
        have hqnSub := ((mem_addOmega1Poset_P hκM).mp hqnP).2.1
        have hDomIn : dom qn ∈ Doms := ZFSet.mem_sep.mpr
          ⟨(TransitiveModel.mem_powersetIn (TransitiveModel.prod_mem hκM h1M)).mpr
            ⟨dom_mem hqnM, fun a ha =>
              let ⟨b, hab⟩ := mem_dom.mp ha; (ZFSet.pair_mem_prod.mp (hqnSub hab)).1⟩,
            qn, hqnR, fun _ h => h, fun _ h => h⟩
        exact ZFSet.mem_sUnion.mpr ⟨dom qn, hDomIn, mem_dom.mpr ⟨y, hxyqn⟩⟩
      have hDomsCnt : IsCountableIn M Doms := by
        let surj := ZFSet.sep (fun z => ∃ n ∈ ZFSet.omega, ∃ d ∈ Doms, z = ZFSet.pair n d ∧
            ∃ q ∈ ran qSeq, ZFSet.pair n q ∈ qSeq ∧ (∀ x ∈ d, x ∈ dom q) ∧ ∀ x ∈ dom q, x ∈ d)
          (ZFSet.prod ZFSet.omega Doms)
        have hSurjM : surj ∈ M := by
          have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
              ∃ n ∈ ρ 1, ∃ d ∈ ρ 2, ρ 0 = ZFSet.pair n d ∧
                ∃ q ∈ ρ 3, ZFSet.pair n q ∈ ρ 4 ∧ (∀ x ∈ d, x ∈ dom q) ∧ ∀ x ∈ dom q, x ∈ d) :=
            PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
              (PureDelta0.bex 5 ((PureDelta0.pair_mem 2 0 7).and
                ((PureDelta0.ball 1 (PureDelta0.mem_dom 0 1)).and
                  (PureDelta0.ball_dom 0 (PureDelta0.mem 0 2)))))))
          have hD1 := hRaw.toDefinable1 (M := M) [ZFSet.omega, Doms, ran qSeq, qSeq] (fun z hz => by
            simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
            rcases hz with rfl | rfl | rfl | rfl
            · exact hW
            · exact hDomsM
            · exact ran_mem hqSeqM
            · exact hqSeqM)
          exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
            simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
              List.getD_cons_succ])
            (TransitiveModel.prod_mem hW hDomsM)
        refine hasInjectionIn_of_hasSurjectionIn hDomsM hW ⟨surj, hSurjM, ⟨ZFSet.sep_subset,
          fun n hn => ?_⟩,
          fun d hd => ?_⟩
        · have hqnP := apply_mem_codomain hqSeqFunc hn
          have hqnPair :=
            pair_apply_mem (isFunction_of_isFunc hqSeqFunc) ((dom_eq_of_isFunc hqSeqFunc).symm ▸ hn)
          have hqnR : apply qSeq n ∈ ran qSeq := mem_ran.mpr ⟨n, hqnPair⟩
          have hqnM := TransitiveModel.trans poset.P_mem hqnP
          have hqnSub := ((mem_addOmega1Poset_P hκM).mp hqnP).2.1
          have hdIn : dom (apply qSeq n) ∈ Doms := ZFSet.mem_sep.mpr
            ⟨(TransitiveModel.mem_powersetIn (TransitiveModel.prod_mem hκM h1M)).mpr
              ⟨dom_mem hqnM, fun a ha =>
                let ⟨b, hab⟩ := mem_dom.mp ha; (ZFSet.pair_mem_prod.mp (hqnSub hab)).1⟩,
              apply qSeq n, hqnR, fun _ h => h, fun _ h => h⟩
          refine ⟨dom (apply qSeq n), ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hn, hdIn⟩,
            n, hn, dom (apply qSeq n), hdIn, rfl, apply qSeq n, hqnR, hqnPair, fun _ h => h,
              fun _ h => h⟩,
            fun d' hd' => ?_⟩
          obtain ⟨_, _, _, _, _, hp, q', _, hnq', h1, h2⟩ := ZFSet.mem_sep.mp hd'
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
          have hqE : q' = apply qSeq n := (isFunction_of_isFunc hqSeqFunc).2 n q' _ hnq' hqnPair
          subst hqE; exact ZFSet.ext fun x => ⟨h1 x, h2 x⟩
        · obtain ⟨_, q, hqR, h1, h2⟩ := ZFSet.mem_sep.mp hd
          obtain ⟨n, hnq⟩ := mem_ran.mp hqR
          have hnW := (ZFSet.pair_mem_prod.mp (hqSeqFunc.1 hnq)).1
          exact ⟨n, hnW, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hnW, hd⟩, n, hnW, d, hd, rfl,
            q, hqR, hnq, h1, h2⟩⟩
      exact isCountableIn_of_subset (dom_mem hq_ωM) (TransitiveModel.sUnion_mem hDomsM) hDomSub
        (isCountableIn_sUnion_of_isCountableIn hDomsM hDomsCnt fun d hd => by
          obtain ⟨_, q, hqR, h1, h2⟩ := ZFSet.mem_sep.mp hd
          obtain ⟨n, hnq⟩ := mem_ran.mp hqR
          have hdEq : d = dom q := ZFSet.ext fun x => ⟨h1 x, h2 x⟩
          rw [hdEq]
          exact ((mem_addOmega1Poset_P hκM).mp (ZFSet.pair_mem_prod.mp (hqSeqFunc.1 hnq)).2).2.2.2)
    exact (mem_addOmega1Poset_P hκM).mpr ⟨hq_ωM, hSubProd, hFn, hDomCnt⟩
  have hq_ωLe : ∀ n ∈ ZFSet.omega, poset.Le q_ω (apply qSeq n) := fun n hn =>
    (addOmega1Poset_le_iff hκM).mpr ⟨hq_ωP, apply_mem_codomain hqSeqFunc hn, fun z hz =>
      ZFSet.mem_sUnion.mpr ⟨apply qSeq n, mem_ran.mpr ⟨n,
        pair_apply_mem (isFunction_of_isFunc hqSeqFunc)
        ((dom_eq_of_isFunc hqSeqFunc).symm ▸ hn)⟩, hz⟩⟩
  have hq_ωLe0 : poset.Le q_ω q₀ := hq0Eq ▸ hq_ωLe ∅ ZFSet.omega_zero
  -- Show `α ∈ aleph1In M` and `α ≠ ∅`!
  have hαSub1 : α ⊆ aleph1In M := fun β hβ => by
    obtain ⟨αn, hαnR, hβαn⟩ := ZFSet.mem_sUnion.mp hβ
    obtain ⟨n, hnαn⟩ := mem_ran.mp hαnR
    exact isOrdinal_aleph1In.isTransitive _ (ZFSet.pair_mem_prod.mp (hαSeqFunc.1 hnαn)).2 hβαn
  have hα1 : α ∈ aleph1In M := by
    have hRanCnt : IsCountableIn M (ran αSeq) :=
      isCountableIn_of_hasSurjectionIn (ran_mem hαSeqM) hW
        ⟨αSeq, hαSeqM, ⟨fun z hz => let ⟨n, hn, a, _, hE⟩ := ZFSet.mem_prod.mp (hαSeqFunc.1 hz)
            hE ▸ ZFSet.pair_mem_prod.mpr ⟨hn, mem_ran.mpr ⟨n, hE ▸ hz⟩⟩, hαSeqFunc.2⟩,
         fun a ha => let ⟨n, hna⟩ := mem_ran.mp ha; ⟨n,
           (ZFSet.pair_mem_prod.mp (hαSeqFunc.1 hna)).1, hna⟩⟩
        (hasInjectionIn_refl hW)
    have hαOrd : ZFSet.IsOrdinal α :=
      ZFSet.isOrdinal_iff_forall_mem_isOrdinal.mpr
        ⟨fun β hβ γ hγ => by
          obtain ⟨αn, hαnR, hβαn⟩ := ZFSet.mem_sUnion.mp hβ
          obtain ⟨n, hnαn⟩ := mem_ran.mp hαnR
          exact ZFSet.mem_sUnion.mpr ⟨αn, hαnR,
            (isOrdinal_aleph1In.mem (ZFSet.pair_mem_prod.mp
              (hαSeqFunc.1 hnαn)).2).isTransitive _ hβαn hγ⟩,
         fun β hβ => isOrdinal_aleph1In.mem (hαSub1 hβ)⟩
    have hαCnt : IsCountableIn M α :=
      isCountableIn_sUnion_of_isCountableIn (ran_mem hαSeqM) hRanCnt fun αn hαnR => by
        obtain ⟨n, hnαn⟩ := mem_ran.mp hαnR
        exact hasInjectionIn_of_mem_cardSuccIn hW (ZFSet.pair_mem_prod.mp (hαSeqFunc.1 hnαn)).2
    rcases ZFSet.IsOrdinal.mem_trichotomous hαOrd (isOrdinal_aleph1In (M := M))
      with hlt | heq | hgt
    · exact hlt
    · exact (not_hasInjectionIn_cardSuccIn hW (by
        change HasInjectionIn M (aleph1In M) ZFSet.omega
        rw [← heq]; exact hαCnt)).elim
    · exact (not_hasInjectionIn_cardSuccIn hW (isCountableIn_of_subset h1M hαM
        (hαOrd.isTransitive _ hgt) hαCnt)).elim
  have hαSeqSub : ∀ n ∈ ZFSet.omega, apply αSeq n ⊆ α := fun n hn β hβ =>
    ZFSet.mem_sUnion.mpr ⟨apply αSeq n, mem_ran.mpr ⟨n,
      pair_apply_mem (isFunction_of_isFunc hαSeqFunc)
      ((dom_eq_of_isFunc hαSeqFunc).symm ▸ hn)⟩, hβ⟩
  exact ⟨hq_ωM, hαM, hq_ωP, hq_ωLe, hq_ωLe0, hα1, hαSeqSub⟩

/-- Helper for `addOmega1Poset_forces_diamondIn`: extend `q_ω` along `Y` into `D_hit`. -/
private theorem b3_addOmega1_diamond_extend_y {M : Set ZFSet.{u}} [TransitiveModel M]
    {κ ψ σ τ q₀ q_ω α : ZFSet.{u}} (hκM : κ ∈ M) (h0κ : (∅ : ZFSet.{u}) ∈ κ)
    (hψM : ψ ∈ M) (hσM : σ ∈ M)
    (hψInj : IsInjection (ZFSet.prod (aleph1In M) (aleph1In M)) (aleph1In M) ψ)
    (hq_ωM : q_ω ∈ M) (hαM : α ∈ M) (hq_ωP : q_ω ∈ (addOmega1Poset M κ hκM).P)
    (hq_ωLe0 : (addOmega1Poset M κ hκM).Le q_ω q₀) (hα1 : α ∈ aleph1In M)
    (hq_ωTau : ForcesMem (addOmega1Poset M κ hκM) q_ω (check (addOmega1Poset M κ hκM).one α) τ)
    (hq_ωDec : ∀ β ∈ α,
      ForcesMem (addOmega1Poset M κ hκM) q_ω (check (addOmega1Poset M κ hκM).one β) σ ∨
      ∀ u ∈ (addOmega1Poset M κ hκM).P, (addOmega1Poset M κ hκM).Le u q_ω →
        ¬ ForcesMem (addOmega1Poset M κ hκM) u (check (addOmega1Poset M κ hκM).one β) σ)
    (hNotDom : ∀ β ∈ α, ZFSet.pair (∅ : ZFSet.{u}) (apply ψ (ZFSet.pair α β)) ∉ dom q_ω) :
    let poset := addOmega1Poset M κ hκM
    ∃ r ∈ ZFSet.sep (fun r => ∃ α ∈ aleph1In M,
      ForcesMem poset r (check poset.one α) τ ∧
      ∀ β ∈ α,
        (ForcesMem poset r (check poset.one β) σ ∧
          ZFSet.pair (ZFSet.pair (∅ : ZFSet.{u}) (apply ψ (ZFSet.pair α β))) (zfNat.{u} 1) ∈ r) ∨
        ((∀ u ∈ poset.P, poset.Le u r → ¬ ForcesMem poset u (check poset.one β) σ) ∧
          ZFSet.pair (ZFSet.pair (∅ : ZFSet.{u}) (apply ψ (ZFSet.pair α β))) (∅ : ZFSet.{u}) ∈ r))
      poset.P, poset.Le r q₀ := by
  let poset := addOmega1Poset M κ hκM
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h0M : (∅ : ZFSet.{u}) ∈ M := TransitiveModel.empty_mem M
  have h1NatM : zfNat.{u} 1 ∈ M := TransitiveModel.trans hW (zfNat_mem_omega 1)
  have h2M : zfNat.{u} 2 ∈ M := TransitiveModel.trans hW (zfNat_mem_omega 2)
  let Y := ZFSet.sep (fun β => ForcesMem poset q_ω (check poset.one β) σ) α
  have hYM : Y ∈ M := by
    have hTrans := TransitiveModel.trans (M := M)
    have hFMDef := definable3_forcesMem poset
    have hChkDef := definable2_check poset.one_mem
    have hq_ωM' : q_ω ∈ M := hq_ωM
    have hD1 : Definable1 M (fun β =>
        ∃ c ∈ M, c = check poset.one β ∧ ForcesMem poset q_ω c σ) :=
      DefinablePred.ex ((hChkDef.reindex (fun | 0 => 1 | 1 => 0 | n => n)).and
        (((hFMDef.reindex (fun | 0 => 0 | 1 => 2 | 2 => 1 | n => n)).spec hq_ωM').spec hσM))
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ hρ => by
      exact ⟨fun ⟨_, _, hE, hF⟩ => hE ▸ hF,
        fun hF => ⟨check poset.one (ρ 0), check_mem poset.one_mem (hρ 0), rfl, hF⟩⟩) hαM
  let extY := ZFSet.sep (fun z => ∃ β ∈ α, ∃ ξ ∈ aleph1In M,
      ZFSet.pair (ZFSet.pair α β) ξ ∈ ψ ∧
      ((β ∈ Y ∧ z = ZFSet.pair (ZFSet.pair (∅ : ZFSet.{u}) ξ) (zfNat.{u} 1)) ∨
       (β ∉ Y ∧ z = ZFSet.pair (ZFSet.pair (∅ : ZFSet.{u}) ξ) (∅ : ZFSet.{u}))))
    (ZFSet.prod (ZFSet.prod κ (aleph1In M)) (zfNat.{u} 2))
  have hExtYM : extY ∈ M := by
    have hP11 := TransitiveModel.prod_mem h1M h1M
    have h0W1 := TransitiveModel.prod_mem hκM h1M
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ β ∈ ρ 1, ∃ ξ ∈ ρ 2, ∃ ab ∈ ρ 3, ab = ZFSet.pair (ρ 1) β ∧ ZFSet.pair ab ξ ∈ ρ 4 ∧
          ∃ zξ ∈ ρ 5, zξ = ZFSet.pair (ρ 6) ξ ∧
            ((β ∈ ρ 7 ∧ ρ 0 = ZFSet.pair zξ (ρ 8)) ∨ (β ∉ ρ 7 ∧ ρ 0 = ZFSet.pair zξ (ρ 6)))) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 (PureDelta0.bex 5 ((PureDelta0.isPair 4 2 0).and
        ((PureDelta0.pair_mem 0 1 7).and (PureDelta0.bex 8 ((PureDelta0.isPair 10 2 0).and
          (((PureDelta0.mem 3 11).and (PureDelta0.isPair 0 12 4)).or
           ((PureDelta0.mem 3 11).not.and (PureDelta0.isPair 0 10 4)))))))))
    have hD1 := hRaw.toDefinable1 (M := M)
      [α, aleph1In M, ZFSet.prod (aleph1In M) (aleph1In M), ψ,
       ZFSet.prod κ (aleph1In M), ∅, Y, zfNat.{u} 1] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
        · exact hαM
        · exact h1M
        · exact hP11
        · exact hψM
        · exact h0W1
        · exact h0M
        · exact hYM
        · exact h1NatM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
      refine exists_congr fun β => and_congr_right fun hβ =>
        exists_congr fun ξ => and_congr_right fun hξ => ⟨fun ⟨_, _, hE1, h1, _, _, hE2, h2⟩ =>
          ⟨hE1 ▸ h1, hE2 ▸ h2⟩, fun ⟨h1, h2⟩ =>
          ⟨ZFSet.pair α β, ZFSet.pair_mem_prod.mpr ⟨hα1, isOrdinal_aleph1In.isTransitive _ hα1 hβ⟩,
            rfl, h1, ZFSet.pair ∅ ξ, ZFSet.pair_mem_prod.mpr ⟨h0κ, hξ⟩, rfl, h2⟩⟩)
      (TransitiveModel.prod_mem h0W1 h2M)
  have hExtYP : extY ∈ poset.P := by
    refine (mem_addOmega1Poset_P hκM).mpr ⟨hExtYM, ZFSet.sep_subset, ⟨fun z hz => by
      obtain ⟨_, _, _, _, _, _, ⟨_, h⟩ | ⟨_, h⟩⟩ := ZFSet.mem_sep.mp hz
      · exact ⟨_, _, h⟩
      · exact ⟨_, _, h⟩, fun x y₁ y₂ h1 h2 => ?_⟩, ?_⟩
    · obtain ⟨_, β₁, hβ₁, ξ₁, hξ₁, hψ₁, hO1⟩ := ZFSet.mem_sep.mp h1
      obtain ⟨_, β₂, hβ₂, ξ₂, hξ₂, hψ₂, hO2⟩ := ZFSet.mem_sep.mp h2
      have hξEq : ξ₁ = ξ₂ := by
        rcases hO1 with ⟨_, hE1⟩ | ⟨_, hE1⟩ <;> rcases hO2 with ⟨_, hE2⟩ | ⟨_, hE2⟩ <;>
          exact (ZFSet.pair_inj.mp ((ZFSet.pair_inj.mp hE1).1.symm.trans
            (ZFSet.pair_inj.mp hE2).1)).2
      have hβEq : β₁ = β₂ := (ZFSet.pair_inj.mp (hψInj.2 _
        (ZFSet.pair_mem_prod.mpr ⟨hα1, isOrdinal_aleph1In.isTransitive _ hα1 hβ₁⟩) _
        (ZFSet.pair_mem_prod.mpr ⟨hα1, isOrdinal_aleph1In.isTransitive _ hα1 hβ₂⟩) ξ₂ hξ₂
        (hξEq ▸ hψ₁) hψ₂)).2
      subst hβEq
      rcases hO1 with ⟨hY1, hE1⟩ | ⟨hY1, hE1⟩ <;> rcases hO2 with ⟨hY2, hE2⟩ | ⟨hY2, hE2⟩
      · exact (ZFSet.pair_inj.mp hE1).2.trans (ZFSet.pair_inj.mp hE2).2.symm
      · exact (hY2 hY1).elim
      · exact (hY1 hY2).elim
      · exact (ZFSet.pair_inj.mp hE1).2.trans (ZFSet.pair_inj.mp hE2).2.symm
    · -- `dom extY` is surjected onto by `α` (countable)!
      let sMap := ZFSet.sep (fun z => ∃ β ∈ α, ∃ x ∈ dom extY, z = ZFSet.pair β x ∧
          ∃ ξ ∈ aleph1In M, ZFSet.pair (ZFSet.pair α β) ξ ∈ ψ ∧ x = ZFSet.pair (∅ : ZFSet.{u}) ξ)
        (ZFSet.prod α (dom extY))
      have hsMapM : sMap ∈ M := by
        have hP11 := TransitiveModel.prod_mem h1M h1M
        have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
            ∃ β ∈ ρ 1, ∃ x ∈ ρ 2, ρ 0 = ZFSet.pair β x ∧
              ∃ ξ ∈ ρ 3, ∃ ab ∈ ρ 4, ab = ZFSet.pair (ρ 1) β ∧ ZFSet.pair ab ξ ∈ ρ 5 ∧
                x = ZFSet.pair (ρ 6) ξ) :=
          PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
            (PureDelta0.bex 5 (PureDelta0.bex 7 ((PureDelta0.isPair 5 3 0).and
              ((PureDelta0.pair_mem 0 1 9).and (PureDelta0.isPair 10 1 2)))))))
        have hD1 := hRaw.toDefinable1 (M := M)
          [α, dom extY, aleph1In M, ZFSet.prod (aleph1In M) (aleph1In M), ψ, ∅]
          (fun z hz => by
            simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
            rcases hz with rfl | rfl | rfl | rfl | rfl | rfl
            · exact hαM
            · exact dom_mem hExtYM
            · exact h1M
            · exact hP11
            · exact hψM
            · exact h0M)
        exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
          simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
            List.getD_cons_succ]
          refine exists_congr fun β => and_congr_right fun hβ =>
            exists_congr fun x => and_congr_right fun _ => and_congr_right fun _ =>
            exists_congr fun ξ => and_congr_right fun _ =>
            ⟨fun ⟨_, _, hE, h1, h2⟩ => ⟨hE ▸ h1, h2⟩, fun ⟨h1, h2⟩ =>
              ⟨ZFSet.pair α β, ZFSet.pair_mem_prod.mpr ⟨hα1,
                isOrdinal_aleph1In.isTransitive _ hα1 hβ⟩,
                rfl, h1, h2⟩⟩) (TransitiveModel.prod_mem hαM (dom_mem hExtYM))
      have hSurj : HasSurjectionIn M α (dom extY) := by
        refine ⟨sMap, hsMapM, ⟨ZFSet.sep_subset, fun β hβ => ?_⟩, fun x hx => ?_⟩
        · have hβ1 := isOrdinal_aleph1In.isTransitive _ hα1 hβ
          have hψp := pair_apply_mem (isFunction_of_isFunc hψInj.1)
            ((dom_eq_of_isFunc hψInj.1).symm ▸ ZFSet.pair_mem_prod.mpr ⟨hα1, hβ1⟩)
          have hξ1 := (ZFSet.pair_mem_prod.mp (hψInj.1.1 hψp)).2
          have hxIn : ZFSet.pair ∅ (apply ψ (ZFSet.pair α β)) ∈ dom extY := by
            have h0In2 : (∅ : ZFSet.{u}) ∈ zfNat.{u} 2 :=
              ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert _ _)
            have h1In2 : zfNat.{u} 1 ∈ zfNat.{u} 2 := ZFSet.mem_insert _ _
            by_cases hβY : β ∈ Y
            · exact mem_dom.mpr ⟨zfNat 1, ZFSet.mem_sep.mpr
                ⟨ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨h0κ, hξ1⟩, h1In2⟩,
                  β, hβ, apply ψ (ZFSet.pair α β), hξ1, hψp, Or.inl ⟨hβY, rfl⟩⟩⟩
            · exact mem_dom.mpr ⟨∅, ZFSet.mem_sep.mpr
                ⟨ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨h0κ, hξ1⟩, h0In2⟩,
                  β, hβ, apply ψ (ZFSet.pair α β), hξ1, hψp, Or.inr ⟨hβY, rfl⟩⟩⟩
          refine ⟨ZFSet.pair ∅ (apply ψ (ZFSet.pair α β)), ZFSet.mem_sep.mpr
            ⟨ZFSet.pair_mem_prod.mpr ⟨hβ, hxIn⟩, β, hβ, ZFSet.pair ∅ (apply ψ (ZFSet.pair α β)),
              hxIn, rfl, apply ψ (ZFSet.pair α β), hξ1, hψp, rfl⟩, fun x' hx' => ?_⟩
          obtain ⟨_, _, _, _, _, hp, ξ', _, hψ', rfl⟩ := ZFSet.mem_sep.mp hx'
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
          rw [(isFunction_of_isFunc hψInj.1).2 _ ξ' _ hψ' hψp]
        · obtain ⟨b, hb⟩ := mem_dom.mp hx
          obtain ⟨_, β, hβ, ξ, hξ, hψp, ⟨_, hE⟩ | ⟨_, hE⟩⟩ := ZFSet.mem_sep.mp hb <;>
            exact ⟨β, hβ, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hβ, hx⟩, β, hβ, x, hx, rfl,
              ξ, hξ, hψp, (ZFSet.pair_inj.mp hE).1⟩⟩
      exact isCountableIn_of_hasSurjectionIn (dom_mem hExtYM) hαM hSurj
        (hasInjectionIn_of_mem_cardSuccIn hW hα1)
  have hAgree : ∀ x y₁ y₂, ZFSet.pair x y₁ ∈ q_ω → ZFSet.pair x y₂ ∈ extY → y₁ = y₂ := by
    intro x y₁ y₂ h1 h2
    obtain ⟨_, β, hβ, ξ, _, hψp, ⟨_, hE⟩ | ⟨_, hE⟩⟩ := ZFSet.mem_sep.mp h2
    · have hxE := (ZFSet.pair_inj.mp hE).1
      have hξEq := apply_eq_of_mem (isFunction_of_isFunc hψInj.1) hψp
      exact (hNotDom β hβ (hξEq ▸ hxE ▸ mem_dom.mpr ⟨y₁, h1⟩)).elim
    · have hxE := (ZFSet.pair_inj.mp hE).1
      have hξEq := apply_eq_of_mem (isFunction_of_isFunc hψInj.1) hψp
      exact (hNotDom β hβ (hξEq ▸ hxE ▸ mem_dom.mpr ⟨y₁, h1⟩)).elim
  obtain ⟨r, hrP, hrq_ω, hrExtY⟩ := addOmega1Poset_union_compat hκM hq_ωP hExtYP hAgree
  refine ⟨r, ZFSet.mem_sep.mpr ⟨hrP, α, hα1, hq_ωTau.mono hrq_ω, fun β hβ => ?_⟩,
    poset.le_trans hrq_ω hq_ωLe0⟩
  have hβ1 := isOrdinal_aleph1In.isTransitive _ hα1 hβ
  have hψp := pair_apply_mem (isFunction_of_isFunc hψInj.1)
    ((dom_eq_of_isFunc hψInj.1).symm ▸ ZFSet.pair_mem_prod.mpr ⟨hα1, hβ1⟩)
  have hξ1 := (ZFSet.pair_mem_prod.mp (hψInj.1.1 hψp)).2
  have hExtSub := ((addOmega1Poset_le_iff hκM).mp hrExtY).2.2
  have h0In2 : (∅ : ZFSet.{u}) ∈ zfNat.{u} 2 :=
    ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert _ _)
  have h1In2 : zfNat.{u} 1 ∈ zfNat.{u} 2 := ZFSet.mem_insert _ _
  rcases hq_ωDec β hβ with hPos | hNeg
  · refine Or.inl ⟨hPos.mono hrq_ω, hExtSub (ZFSet.mem_sep.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨h0κ, hξ1⟩, h1In2⟩,
        β, hβ, apply ψ (ZFSet.pair α β), hξ1, hψp,
        Or.inl ⟨ZFSet.mem_sep.mpr ⟨hβ, hPos⟩, rfl⟩⟩)⟩
  · refine Or.inr ⟨fun u huP hur => hNeg u huP (poset.le_trans hur hrq_ω),
      hExtSub (ZFSet.mem_sep.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨h0κ, hξ1⟩, h0In2⟩,
        β, hβ, apply ψ (ZFSet.pair α β), hξ1, hψp,
        Or.inr ⟨fun hY => hNeg q_ω hq_ωP (poset.le_refl _ hq_ωP) (ZFSet.mem_sep.mp hY).2, rfl⟩⟩)⟩

/-- Helper for `addOmega1Poset_forces_diamondIn`: one successor step `(q, α) ↦ (q', α')`. -/
private theorem b3_addOmega1_diamond_onestep (M : CTM.{u}) {κ ψ σ τ p₀ : ZFSet.{u}}
    (hκM : κ ∈ M.carrier) (h0κ : (∅ : ZFSet.{u}) ∈ κ)
    (hψM : ψ ∈ M.carrier) (hσM : σ ∈ M.carrier) (hτM : τ ∈ M.carrier)
    (hτName : IsName (addOmega1Poset M.carrier κ hκM).P τ)
    (hψInj : IsInjection (ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier))
      (aleph1In M.carrier) ψ)
    (hp₀P : p₀ ∈ (addOmega1Poset M.carrier κ hκM).P)
    (hClubUnb : ∀ H : Set ZFSet.{u}, IsGeneric (addOmega1Poset M.carrier κ hκM) H → p₀ ∈ H →
      val H τ ⊆ aleph1In M.carrier ∧ ∀ α ∈ aleph1In M.carrier, ∃ β ∈ val H τ, α ∈ β) :
    let poset := addOmega1Poset M.carrier κ hκM
    ∀ q ∈ poset.P, poset.Le q p₀ → ∀ α ∈ aleph1In M.carrier,
      ∃ q' ∈ poset.P, ∃ α' ∈ aleph1In M.carrier, poset.Le q' q ∧ α ∈ α' ∧
        (∀ β ∈ α, ForcesMem poset q' (check poset.one β) σ ∨
          ∀ u ∈ poset.P, poset.Le u q' → ¬ ForcesMem poset u (check poset.one β) σ) ∧
        (∃ γ ∈ α', α ∈ γ ∧ ForcesMem poset q' (check poset.one γ) τ) ∧
        (∀ α'' ∈ aleph1In M.carrier, ∀ β'' ∈ aleph1In M.carrier,
          ZFSet.pair (∅ : ZFSet.{u}) (apply ψ (ZFSet.pair α'' β'')) ∈ dom q → α'' ∈ α') := by
  let poset := addOmega1Poset M.carrier κ hκM
  have : TransitiveModel M.carrier := M.model
  have h1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  dsimp only
  intro q hqP hqp₀ α hα1
  obtain ⟨q₁, hq₁P, hq₁q, hDec₁⟩ := b3_addOmega1_decide_below M hκM hσM hqP hα1
  obtain ⟨H, hH, hq₁H⟩ := exists_generic M poset hq₁P
  have hp₀H := hH.upward hq₁H hp₀P (poset.le_trans hq₁q hqp₀)
  obtain ⟨γ, hγτ, hαγ⟩ := (hClubUnb H hH hp₀H).2 α hα1
  have hγ1 : γ ∈ aleph1In M.carrier := (hClubUnb H hH hp₀H).1 hγτ
  obtain ⟨t, htH, htF⟩ := (truth_mem hH (check_mem poset.one_mem (TransitiveModel.trans h1M hγ1))
    hτM (isName_check poset.one_mem_P γ) hτName).mp (by rwa [val_check hH.one_mem])
  obtain ⟨q', hq'H, hq'q₁, hq't⟩ := hH.directed hq₁H htH
  have hq'P : q' ∈ poset.P := hH.subset hq'H
  obtain ⟨μ, hμ1, hμU⟩ := b3_addOmega1_diamond_dom_bound hκM h0κ hψM hψInj hqP
  let m := γ ∪ μ
  have hm1 : m ∈ aleph1In M.carrier := by
    dsimp only [m]
    rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph1In.mem hγ1)
        (isOrdinal_aleph1In.mem hμ1) with hlt | heq | hgt
    · have : γ ∪ μ = μ := ZFSet.ext fun z => by
        rw [ZFSet.mem_union]; exact ⟨fun h => h.elim (fun hz =>
          (isOrdinal_aleph1In.mem hμ1).isTransitive _ hlt hz) id, Or.inr⟩
      rw [this]; exact hμ1
    · have : γ ∪ μ = γ := ZFSet.ext fun z => by rw [ZFSet.mem_union, ← heq]; exact ⟨fun h =>
        h.elim id id, Or.inl⟩
      rw [this]; exact hγ1
    · have : γ ∪ μ = γ := ZFSet.ext fun z => by
        rw [ZFSet.mem_union]; exact ⟨fun h => h.elim id (fun hz =>
          (isOrdinal_aleph1In.mem hγ1).isTransitive _ hgt hz), Or.inl⟩
      rw [this]; exact hγ1
  have hα'1 : insert m m ∈ aleph1In M.carrier := isLimitOrdinal_aleph1In.2.2 m hm1
  have hγIn : γ ∈ insert m m := by
    rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph1In.mem hγ1)
        (isOrdinal_aleph1In.mem hμ1) with hlt | heq | hgt
    · exact ZFSet.mem_insert_of_mem _ (ZFSet.mem_union.mpr (Or.inr hlt))
    · exact ZFSet.mem_insert_iff.mpr (Or.inl (ZFSet.ext fun z => by
        rw [ZFSet.mem_union, ← heq]; exact ⟨Or.inl, fun h => h.elim id id⟩))
    · exact ZFSet.mem_insert_iff.mpr (Or.inl (ZFSet.ext fun z => by
        rw [ZFSet.mem_union]; exact ⟨Or.inl, fun h => h.elim id
          (fun hz => (isOrdinal_aleph1In.mem hγ1).isTransitive _ hgt hz)⟩))
  have hμIn : μ ∈ insert m m := by
    rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph1In.mem hγ1)
        (isOrdinal_aleph1In.mem hμ1) with hlt | heq | hgt
    · exact ZFSet.mem_insert_iff.mpr (Or.inl (ZFSet.ext fun z => by
        rw [ZFSet.mem_union]; exact ⟨Or.inr, fun h => h.elim
          (fun hz => (isOrdinal_aleph1In.mem hμ1).isTransitive _ hlt hz) id⟩))
    · exact ZFSet.mem_insert_iff.mpr (Or.inl (ZFSet.ext fun z => by
        rw [ZFSet.mem_union, heq]; exact ⟨Or.inr, fun h => h.elim id id⟩))
    · exact ZFSet.mem_insert_of_mem _ (ZFSet.mem_union.mpr (Or.inl hgt))
  refine ⟨q', hq'P, insert m m, hα'1, poset.le_trans hq'q₁ hq₁q,
    (isOrdinal_aleph1In.mem hα'1).isTransitive _ hγIn hαγ, fun β hβ => ?_,
    ⟨γ, hγIn, hαγ, htF.mono hq't⟩, fun α'' hα''1 β'' hβ''1 hDom =>
      (isOrdinal_aleph1In.mem hα'1).isTransitive _ hμIn (hμU α'' hα''1 β'' hβ''1 hDom)⟩
  rcases hDec₁ β hβ with hPos | hNeg
  · exact Or.inl (hPos.mono hq'q₁)
  · exact Or.inr fun u huP huq' => hNeg u huP (poset.le_trans huq' hq'q₁)

/-- **`Add(ω₁, κ)` forces Jensen's `♢`** for any CTM `M` and any `κ ∈ M` with `∅ ∈ κ`. -/
theorem addOmega1Poset_forces_diamondIn (M : CTM.{u}) {κ : ZFSet.{u}}
    (hκM : κ ∈ M.carrier) (h0κ : (∅ : ZFSet.{u}) ∈ κ)
    {G : Set ZFSet.{u}} (hG : IsGeneric (addOmega1Poset M.carrier κ hκM) G) :
    DiamondIn (M.extend (addOmega1Poset M.carrier κ hκM) hG).carrier := by
  let poset := addOmega1Poset M.carrier κ hκM
  let MG := (M.extend poset hG).carrier
  have : TransitiveModel M.carrier := M.model
  have : TransitiveModel MG := (M.extend poset hG).model
  have hSub : M.carrier ⊆ MG := subset_genericExtension poset hG.one_mem
  have hClosed : IsCountablyClosedIn M.carrier poset := addOmega1Poset_isCountablyClosed hκM
  have h1Eq : aleph1In MG = aleph1In M.carrier := countablyClosed_aleph1In_eq M poset hClosed hG
  have h1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hW : ZFSet.omega.{u} ∈ M.carrier := TransitiveModel.omega_mem
  have h0M : (∅ : ZFSet.{u}) ∈ M.carrier := TransitiveModel.empty_mem M.carrier
  have h1NatM : zfNat.{u} 1 ∈ M.carrier := TransitiveModel.trans hW (zfNat_mem_omega 1)
  have h2M : zfNat.{u} 2 ∈ M.carrier := TransitiveModel.trans hW (zfNat_mem_omega 2)
  have hGSetM : genericSet poset G ∈ MG := genericSet_mem_genericExtension poset hG.toIsFilter
  -- Fix an injection `ψ : ω₁^M × ω₁^M ↪ ω₁^M` in `M`.
  obtain ⟨ψ, hψM, hψInj⟩ := hasInjectionIn_card_prod_self (M := M.carrier)
    h1M isCardinalIn_aleph1In omega_subset_aleph1In
  -- Define the `♢`-sequence `D : ω₁ → 𝒫^{MG}(ω₁)` in `MG` via coordinate `0 ∈ κ`:
  -- `D(α) = { β ∈ α | ∃ p ∈ G, ((0, ψ(α, β)), 1) ∈ p }`.
  obtain ⟨D, hDMG, hDFunc, hDMem⟩ := b3_addOmega1_diamond_seq M hκM h0κ hG hψM hψInj
  refine ⟨D, hDMG, hDFunc, fun α hα β hβ => ((hDMem α (h1Eq ▸ hα) β).mp hβ).1, fun A hAMG => ?_⟩
  refine ⟨ZFSet.sep_subset, fun C hCMG hCClub => ?_⟩
  obtain ⟨hAM, _⟩ := (TransitiveModel.mem_powersetIn (aleph1In_mem (M := MG))).mp hAMG
  obtain ⟨σ, hσM, hσName, hAeq⟩ := hAM
  obtain ⟨τ, hτM, hτName, hCeq⟩ := hCMG
  -- Formula `φClub` with env `[ω₁, τ]` saying `IsClubIn` for `τ`:
  obtain ⟨φClub, ρC, hρCM, hρCN, hRealC⟩ := b3_addOmega1_diamond_club_formula M hκM hτM hτName
  have hRealCG : Realize MG φClub (val G ∘ ρC) :=
    (hRealC G hG).mpr ⟨hCeq ▸ h1Eq ▸ hCClub.1, hCeq ▸ h1Eq ▸ hCClub.2.1, hCeq ▸ h1Eq ▸ hCClub.2.2⟩
  obtain ⟨p₀, hp₀G, hp₀F⟩ := (truth_lemma hG φClub hρCM hρCN).mp hRealCG
  have hp₀P : p₀ ∈ poset.P := hG.subset hp₀G
  -- Show `D_hit := { r ∈ poset.P | ∃ α ∈ ω₁, ForcesMem r (check α) τ ∧ ∀ β ∈ α, ... }` is dense
  -- below `p₀`!
  let D_hit := ZFSet.sep (fun r => ∃ α ∈ aleph1In M.carrier,
      ForcesMem poset r (check poset.one α) τ ∧
      ∀ β ∈ α,
        (ForcesMem poset r (check poset.one β) σ ∧
          ZFSet.pair (ZFSet.pair (∅ : ZFSet.{u}) (apply ψ (ZFSet.pair α β))) (zfNat.{u} 1) ∈ r) ∨
        ((∀ u ∈ poset.P, poset.Le u r → ¬ ForcesMem poset u (check poset.one β) σ) ∧
          ZFSet.pair (ZFSet.pair (∅ : ZFSet.{u}) (apply ψ (ZFSet.pair α β))) (∅ : ZFSet.{u}) ∈ r))
    poset.P
  have hDHitM : D_hit ∈ M.carrier := b3_addOmega1_diamond_dhit_mem hκM h0κ hψM hσM hτM hψInj
  have hDHitDense : poset.IsDenseBelow p₀ D_hit := by
    intro q₀ hq₀P hq₀p₀
    have hOneStep := b3_addOmega1_diamond_onestep M hκM h0κ hψM hσM hτM hτName hψInj hp₀P
      (fun H hH hp₀H => let hC := (hRealC H hH).mp ((truth_lemma hH φClub hρCM hρCN).mpr ⟨p₀, hp₀H,
        hp₀F⟩)
        ⟨hC.1, hC.2.1⟩)
    let P1 := ZFSet.prod poset.P (aleph1In M.carrier)
    let GoodStep := ZFSet.sep (fun z =>
        ∃ q ∈ poset.P, ∃ α ∈ aleph1In M.carrier, ∃ q' ∈ poset.P, ∃ α' ∈ aleph1In M.carrier,
          z = ZFSet.pair (ZFSet.pair q α) (ZFSet.pair q' α') ∧ poset.Le q' q ∧ α ∈ α' ∧
          (∀ β ∈ α, ForcesMem poset q' (check poset.one β) σ ∨
            ∀ u ∈ poset.P, poset.Le u q' → ¬ ForcesMem poset u (check poset.one β) σ) ∧
          (∃ γ ∈ α', α ∈ γ ∧ ForcesMem poset q' (check poset.one γ) τ) ∧
          (∀ α'' ∈ aleph1In M.carrier, ∀ β'' ∈ aleph1In M.carrier, ∀ ξ ∈ aleph1In M.carrier,
            ZFSet.pair (ZFSet.pair α'' β'') ξ ∈ ψ → ZFSet.pair (∅ : ZFSet.{u}) ξ ∈ dom q →
              α'' ∈ α'))
      (ZFSet.prod P1 P1)
    have hGoodStepM : GoodStep ∈ M.carrier := b3_addOmega1_diamond_goodstep_mem hκM h0κ hψM hσM hτM
    obtain ⟨ch, _, qSeq, hqSeqM, αSeq, hαSeqM, hqSeqFunc, hαSeqFunc, hChPair, hq0Eq, hChainGood,
      hDesc⟩ := b3_addOmega1_diamond_chain hκM hψInj hq₀P hq₀p₀ hGoodStepM rfl hOneStep
    let q_ω := ZFSet.sUnion (ran qSeq)
    let α := ZFSet.sUnion (ran αSeq)
    obtain ⟨hq_ωM, hαM, hq_ωP, hq_ωLe, hq_ωLe0, hα1, hαSeqSub⟩ :=
      b3_addOmega1_diamond_limit_cond hκM hqSeqM hαSeqM hqSeqFunc hαSeqFunc hq0Eq hDesc
    -- Prove `q_ω ⊩ check α ∈ τ` (since for every generic `H ∋ q_ω`, `τ^H ∩ α` is cofinal in `α` and
    -- `α ≠ ∅`)!
    have hq_ωTau : ForcesMem poset q_ω (check poset.one α) τ := by
      refine ⟨hq_ωP, fun t htP htq_ω => ?_⟩
      obtain ⟨H, hH, htH⟩ := exists_generic M poset htP
      have hq_ωH := hH.upward htH hq_ωP htq_ω
      have hp₀H := hH.upward hq_ωH hp₀P (poset.le_trans hq_ωLe0 hq₀p₀)
      have hClubH := (hRealC H hH).mp ((truth_lemma hH φClub hρCM hρCN).mpr ⟨p₀, hp₀H, hp₀F⟩)
      have hαNe : α ≠ ∅ := by
        obtain ⟨_, _, _, _, _, _, _, _, _, hp, _, hαlt, _⟩ := ZFSet.mem_sep.mp (hChainGood 0).2
        obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp hp
        rw [hChPair (zfNat 0) ZFSet.omega_zero] at h1; rw [hChPair (zfNat 1)
          (zfNat_mem_omega 1)] at h2
        obtain ⟨_, rfl⟩ := ZFSet.pair_inj.mp h1; obtain ⟨_, rfl⟩ := ZFSet.pair_inj.mp h2
        intro hE; exact ZFSet.notMem_empty (apply αSeq (zfNat 0)) (hE ▸ hαSeqSub (zfNat 1)
          (zfNat_mem_omega 1) hαlt)
      have hCof : ∀ β ∈ α, ∃ γ ∈ val H τ, β ∈ γ ∧ γ ∈ α := by
        intro β hβα
        obtain ⟨αn, hαnR, hβαn⟩ := ZFSet.mem_sUnion.mp hβα
        obtain ⟨n, hnαn⟩ := mem_ran.mp hαnR
        obtain ⟨k, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (hαSeqFunc.1 hnαn)).1
        have hαnEq := apply_eq_of_mem (isFunction_of_isFunc hαSeqFunc) hnαn
        obtain ⟨_, _, _, _, _, _, _, _, _, hp, _, _, _, ⟨γ, hγα1, hαkγ, hγF⟩, _⟩ :=
          ZFSet.mem_sep.mp (hChainGood k).2
        obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp hp
        rw [hChPair (zfNat k) (zfNat_mem_omega k)] at h1
        rw [hChPair (zfNat (k + 1)) (zfNat_mem_omega (k + 1))] at h2
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h2
        have hq1H := hH.upward hq_ωH (apply_mem_codomain hqSeqFunc (zfNat_mem_omega (k + 1)))
          (hq_ωLe (zfNat (k + 1)) (zfNat_mem_omega (k + 1)))
        have hγ1 : γ ∈ aleph1In M.carrier :=
          isOrdinal_aleph1In.isTransitive _ (apply_mem_codomain hαSeqFunc (zfNat_mem_omega
            (k + 1))) hγα1
        have hγVal : γ ∈ val H τ := by
          rw [← val_check hH.one_mem (x := γ)]
          exact (truth_mem hH (check_mem poset.one_mem (TransitiveModel.trans h1M hγ1)) hτM
            (isName_check poset.one_mem_P γ) hτName).mpr ⟨_, hq1H, hγF⟩
        exact ⟨γ, hγVal, (isOrdinal_aleph1In.mem hγ1).isTransitive _ hαkγ (hαnEq ▸ hβαn),
          hαSeqSub (zfNat (k + 1)) (zfNat_mem_omega (k + 1)) hγα1⟩
      have hαVal : α ∈ val H τ := hClubH.2.2 α hα1 hαNe hCof
      obtain ⟨w, hwH, hwF⟩ := (truth_mem hH (check_mem poset.one_mem hαM) hτM
        (isName_check poset.one_mem_P α) hτName).mp (by rwa [val_check hH.one_mem])
      obtain ⟨u, huH, hut, huw⟩ := hH.directed htH hwH
      exact (hwF.2 u (hH.subset huH) huw) |> fun ⟨r, hrP, hru, ρ, s, hρs, hsP, hrs, hrEq⟩ =>
        ⟨r, hrP, poset.le_trans hru hut, ρ, s, hρs, hsP, hrs, hrEq⟩
    -- Prove `q_ω` ALREADY decides `σ` below `α`, and `(0, ψ(α, β)) ∉ dom q_ω` for all `β ∈ α`!
    have hq_ωDec : ∀ β ∈ α, ForcesMem poset q_ω (check poset.one β) σ ∨
        ∀ u ∈ poset.P, poset.Le u q_ω → ¬ ForcesMem poset u (check poset.one β) σ := by
      intro β hβα
      obtain ⟨αn, hαnR, hβαn⟩ := ZFSet.mem_sUnion.mp hβα
      obtain ⟨n, hnαn⟩ := mem_ran.mp hαnR
      obtain ⟨k, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (hαSeqFunc.1 hnαn)).1
      have hαnEq := apply_eq_of_mem (isFunction_of_isFunc hαSeqFunc) hnαn
      obtain ⟨_, _, _, _, _, _, _, _, _, hp, _, _, hDec, _, _⟩ := ZFSet.mem_sep.mp (hChainGood k).2
      obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp hp
      rw [hChPair (zfNat k) (zfNat_mem_omega k)] at h1
      rw [hChPair (zfNat (k + 1)) (zfNat_mem_omega (k + 1))] at h2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h2
      have hLe := hq_ωLe (zfNat (k + 1)) (zfNat_mem_omega (k + 1))
      rcases hDec β (hαnEq ▸ hβαn) with hPos | hNeg
      · exact Or.inl (hPos.mono hLe)
      · exact Or.inr fun u huP huq => hNeg u huP (poset.le_trans huq hLe)
    have hNotDom : ∀ β ∈ α, ZFSet.pair (∅ : ZFSet.{u}) (apply ψ (ZFSet.pair α β)) ∉ dom q_ω := by
      intro β hβα hInDom
      obtain ⟨b, hb⟩ := mem_dom.mp hInDom
      obtain ⟨qn, hqnR, hbqn⟩ := ZFSet.mem_sUnion.mp hb
      obtain ⟨n, hnqn⟩ := mem_ran.mp hqnR
      obtain ⟨k, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (hqSeqFunc.1 hnqn)).1
      have hqnEq := apply_eq_of_mem (isFunction_of_isFunc hqSeqFunc) hnqn
      obtain ⟨_, _, _, _, _, _, _, _, _, hp, _, _, _, _, hBnd⟩ := ZFSet.mem_sep.mp (hChainGood k).2
      obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp hp
      rw [hChPair (zfNat k) (zfNat_mem_omega k)] at h1
      rw [hChPair (zfNat (k + 1)) (zfNat_mem_omega (k + 1))] at h2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h2
      have hβ1 : β ∈ aleph1In M.carrier := isOrdinal_aleph1In.isTransitive _ hα1 hβα
      have hψp := pair_apply_mem (isFunction_of_isFunc hψInj.1)
        ((dom_eq_of_isFunc hψInj.1).symm ▸ ZFSet.pair_mem_prod.mpr ⟨hα1, hβ1⟩)
      have hαIn := hBnd α hα1 β hβ1 (apply ψ (ZFSet.pair α β))
        (ZFSet.pair_mem_prod.mp (hψInj.1.1 hψp)).2 hψp (hqnEq ▸ mem_dom.mpr ⟨b, hbqn⟩)
      exact ZFSet.mem_irrefl α (hαSeqSub (zfNat (k + 1)) (zfNat_mem_omega (k + 1)) hαIn)
    -- Form the extension `extY = { ((0, ψ(α, β)), if q_ω ⊩ β ∈ σ then 1 else 0) | β ∈ α } ∈
    -- poset.P`!
    exact b3_addOmega1_diamond_extend_y hκM h0κ hψM hσM hψInj hq_ωM hαM hq_ωP hq_ωLe0 hα1
      hq_ωTau hq_ωDec hNotDom
  -- Meet `D_hit` below `p₀ ∈ G` to get `α ∈ C` with `apply D α = A ∩ α`!
  obtain ⟨r, hrG, hrHit, _⟩ := hG.meets_denseBelow hp₀G hDHitM hDHitDense
  obtain ⟨_, α, hα1, hrTau, hrAll⟩ := ZFSet.mem_sep.mp hrHit
  have hαM : α ∈ M.carrier := TransitiveModel.trans h1M hα1
  have hαC : α ∈ C := by
    rw [← hCeq, ← val_check hG.one_mem (x := α)]
    exact (truth_mem hG (check_mem poset.one_mem hαM) hτM
      (isName_check poset.one_mem_P α) hτName).mpr ⟨r, hrG, hrTau⟩
  refine ⟨α, ZFSet.mem_sep.mpr ⟨h1Eq.symm ▸ hα1, ZFSet.ext fun β => ?_⟩, hαC⟩
  rw [hDMem α hα1 β, ZFSet.mem_inter]
  constructor
  · rintro ⟨hβα, hGU⟩
    refine ⟨?_, hβα⟩
    rcases hrAll β hβα with ⟨hPos, _⟩ | ⟨hNeg, h0r⟩
    · rw [← hAeq, ← val_check hG.one_mem (x := β)]
      exact (truth_mem hG (check_mem poset.one_mem (TransitiveModel.trans hαM hβα)) hσM
        (isName_check poset.one_mem_P β) hσName).mpr ⟨r, hrG, hPos⟩
    -- `((0, ψ(α, β)), 1) ∈ p ∈ G` and `((0, ψ(α, β)), 0) ∈ r ∈ G` contradict compatibility of `G`!
    · obtain ⟨p, hpG, h1p⟩ := ZFSet.mem_sUnion.mp hGU
      obtain ⟨w, hwG, hwp, hwr⟩ := hG.directed ((mem_genericSet hG.subset).mp hpG) hrG
      have hwFn := ((mem_addOmega1Poset_P hκM).mp (hG.subset hwG)).2.2.1
      have h10 := hwFn.2 _ (zfNat 1) ∅
        (((addOmega1Poset_le_iff hκM).mp hwp).2.2 h1p)
        (((addOmega1Poset_le_iff hκM).mp hwr).2.2 h0r)
      have h0In1 : (∅ : ZFSet.{u}) ∈ zfNat.{u} 1 := ZFSet.mem_insert ∅ ∅
      rw [h10] at h0In1
      exact (ZFSet.notMem_empty ∅ h0In1).elim
  · rintro ⟨hβA, hβα⟩
    refine ⟨hβα, ?_⟩
    rcases hrAll β hβα with ⟨_, h1r⟩ | ⟨hNeg, _⟩
    · exact ZFSet.mem_sUnion.mpr ⟨r, (mem_genericSet hG.subset).mpr hrG, h1r⟩
    · have hValMem : val G (check poset.one β) ∈ val G σ := by
        rw [val_check hG.one_mem, hAeq]; exact hβA
      obtain ⟨p, hpG,
        hpF⟩ := (truth_mem hG (check_mem poset.one_mem (TransitiveModel.trans hαM hβα))
        hσM (isName_check poset.one_mem_P β) hσName).mp hValMem
      obtain ⟨u, huG, hup, hur⟩ := hG.directed hpG hrG
      exact (hNeg u (hG.subset huG) hur (hpF.mono hup)).elim

/-- **Model 5a Full Profile (`L[Add(ω₁, ℵ_{ω+1})]` with `♢`):**
extends Model 5a with Jensen's `♢` (`DiamondIn`), deciding 15 of the 16 original axioms. -/
theorem exists_ctm_model5a_full :
    ∃ M : CTM.{u},
      CHIn M.carrier ∧
      ¬ ContinuumEqAleph2In M.carrier ∧
      ¬ ContinuumGtAleph2In M.carrier ∧
      ¬ ContinuumGeAlephOmegaIn M.carrier ∧
      PowerContinuumGeAlephOmegaIn M.carrier ∧
      ¬ PowerAleph1EqContinuumIn M.carrier ∧
      BoundingNumberEqAleph1In M.carrier ∧
      TowerNumberEqAleph1In M.carrier ∧
      TowerNumberEqContinuumIn M.carrier ∧
      DiamondIn M.carrier ∧
      ExistsBinarySouslinTreeIn M.carrier ∧
      SplittingNumberEqAleph1In M.carrier ∧
      PseudoIntersectionNumberEqContinuumIn M.carrier ∧
      MartinAxiomSigmaCentredIn M.carrier ∧
      ¬ MartinAxiomAleph1In M.carrier := by
  obtain ⟨M₀, _, hGCH, _, hD⟩ := exists_ctm_constructible.{u}
  have : TransitiveModel M₀.carrier := M₀.model
  have hCH₀ : CHIn M₀.carrier := gchIn_implies_chIn hGCH
  obtain ⟨T₀, hT₀M, hT₀⟩ := diamondIn_implies_existsBinarySouslinTreeIn hD
  let κ := cardSuccIn M₀.carrier (alephOmegaIn M₀.carrier)
  have hκM : κ ∈ M₀.carrier := cardSuccIn_mem (M := M₀.carrier) alephOmegaIn_mem
  have h0κ : (∅ : ZFSet.{u}) ∈ κ :=
    (isOrdinal_cardSuccIn alephOmegaIn_mem).isTransitive _
      (mem_cardSuccIn_of_isOrdinal alephOmegaIn_mem isOrdinal_alephOmegaIn)
      (alephNatIn_subset_alephOmegaIn 0 ZFSet.omega_zero)
  let poset := addOmega1Poset M₀.carrier κ hκM
  have hClosed : IsCountablyClosedIn M₀.carrier poset := addOmega1Poset_isCountablyClosed hκM
  have hcc : HasAleph2CC M₀.carrier poset := addOmega1Poset_aleph2_cc_of_ch hCH₀ hκM
  obtain ⟨G, hG, _⟩ := exists_generic M₀ poset poset.one_mem_P
  let M5a := M₀.extend poset hG
  have : TransitiveModel M5a.carrier := M5a.model
  have hCH : CHIn M5a.carrier := countablyClosed_preserves_chIn M₀ poset hClosed hG hCH₀
  have hDia : DiamondIn M5a.carrier := addOmega1Poset_forces_diamondIn M₀ hκM h0κ hG
  have hST : ExistsBinarySouslinTreeIn M5a.carrier :=
    ⟨T₀, subset_genericExtension poset hG.one_mem hT₀M,
      countablyClosed_preserves_souslin_tree M₀ poset hClosed hG hT₀M hT₀⟩
  have hAωEq : alephOmegaIn M5a.carrier = alephOmegaIn M₀.carrier :=
    aleph2CC_and_countablyClosed_preserves_alephOmega M₀ poset hClosed hcc hG
  have hκToPow1 := addOmega1Poset_adds_kappa_subsets M₀ hκM hG
  have hPowGe : PowerContinuumGeAlephOmegaIn M5a.carrier := by
    have hAωSubκ : alephOmegaIn M5a.carrier ⊆ κ := by
      rw [hAωEq]
      exact (isOrdinal_cardSuccIn alephOmegaIn_mem).isTransitive _
        (mem_cardSuccIn_of_isOrdinal alephOmegaIn_mem isOrdinal_alephOmegaIn)
    have h1ToPowW := hasInjectionIn_cardSuccIn_powersetIn (M :=
      M5a.carrier) TransitiveModel.omega_mem
    have hPow1ToPPW := hasInjectionIn_powersetIn_of_hasInjectionIn (M := M5a.carrier) aleph1In_mem
      (TransitiveModel.powersetIn_mem TransitiveModel.omega_mem) h1ToPowW
    exact hasInjectionIn_trans alephOmegaIn_mem (subset_genericExtension poset hG.one_mem hκM)
      (TransitiveModel.powersetIn_mem (TransitiveModel.powersetIn_mem TransitiveModel.omega_mem))
      (hasInjectionIn_of_subset alephOmegaIn_mem hAωSubκ)
      (hasInjectionIn_trans (subset_genericExtension poset hG.one_mem hκM)
        (TransitiveModel.powersetIn_mem aleph1In_mem)
        (TransitiveModel.powersetIn_mem (TransitiveModel.powersetIn_mem TransitiveModel.omega_mem))
        hκToPow1 hPow1ToPPW)
  exact ⟨M5a, hCH,
    chIn_implies_not_continuumEqAleph2In hCH,
    chIn_implies_not_continuumGtAleph2In hCH,
    chIn_implies_not_continuumGeAlephOmegaIn hCH,
    hPowGe,
    chIn_implies_not_powerAleph1EqContinuumIn hCH,
    chIn_implies_boundingNumberEqAleph1In hCH,
    chIn_implies_towerNumberEqAleph1In hCH,
    chIn_implies_towerNumberEqContinuumIn hCH,
    hDia, hST,
    chIn_implies_splittingNumberEqAleph1In hCH,
    chIn_implies_pseudoIntersectionNumberEqContinuumIn hCH,
    chIn_implies_martinAxiomSigmaCentredIn hCH,
    chIn_implies_not_martinAxiomAleph1In hCH⟩

/-- Helper: adding one Cohen real preserves `CHIn`. -/
private theorem b3_cohenPoset_one_preserves_chIn (M : CTM.{u}) (hCH : CHIn M.carrier)
    {Gc : Set ZFSet.{u}}
    (hGc : IsGeneric (cohenPoset M.carrier (zfNat 1)
      (TransitiveModel.trans (M := M.carrier) TransitiveModel.omega_mem (zfNat_mem_omega 1))) Gc) :
    CHIn (M.extend _ hGc).carrier := by
  let h1NatM : zfNat.{u} 1 ∈ M.carrier :=
    TransitiveModel.trans (M := M.carrier) TransitiveModel.omega_mem (zfNat_mem_omega 1)
  let poset := cohenPoset M.carrier (zfNat 1) h1NatM
  let MG := (M.extend poset hGc).carrier
  have : TransitiveModel M.carrier := M.model
  have : TransitiveModel MG := (M.extend poset hGc).model
  have hSub : M.carrier ⊆ MG := subset_genericExtension poset hGc.one_mem
  have hCnt : IsCountableIn M.carrier poset.P :=
    isCountableIn_cohenPoset_of_isCountableIn h1NatM
      (isCountableIn_of_isFiniteIn h1NatM (isFiniteIn_zfNat 1))
  have h1Eq : aleph1In MG = aleph1In M.carrier :=
    ccc_aleph1In_eq M poset (cohenPoset_hasCCC h1NatM) hGc
  have hPowBound := b3_powerset_le_ground_of_inj M poset hGc TransitiveModel.omega_mem
    (isCardinalIn_alephNatIn 0) (fun _ h => h) hCnt
  obtain ⟨e, heM, heInj⟩ := hCH
  change HasInjectionIn MG (TransitiveModel.powersetIn MG ZFSet.omega) (aleph1In MG)
  rw [h1Eq]
  exact hasInjectionIn_trans (TransitiveModel.powersetIn_mem TransitiveModel.omega_mem)
    (hSub (TransitiveModel.powersetIn_mem TransitiveModel.omega_mem)) (hSub aleph1In_mem)
    hPowBound ⟨e, hSub heM, heInj⟩

/-- **Model 5b Full Profile (`L[Add(ω₁, ℵ₃)][Add(ω, 1)][Add(ω, ω₂)]`):**
extends Model 5b with `¬ (ℵ_ω ≤ 2^𝔠)`, `¬ ♢`, and `ExistsNSVTowerIn`. -/
theorem exists_ctm_model5b_full :
    ∃ M : CTM.{u},
      ¬ CHIn M.carrier ∧
      ContinuumEqAleph2In M.carrier ∧
      ¬ ContinuumGtAleph2In M.carrier ∧
      ¬ ContinuumGeAlephOmegaIn M.carrier ∧
      ¬ PowerContinuumGeAlephOmegaIn M.carrier ∧
      ¬ PowerAleph1EqContinuumIn M.carrier ∧
      BoundingNumberEqAleph1In M.carrier ∧
      TowerNumberEqAleph1In M.carrier ∧
      ¬ TowerNumberEqContinuumIn M.carrier ∧
      ¬ DiamondIn M.carrier ∧
      ExistsBinarySouslinTreeIn M.carrier ∧
      SplittingNumberEqAleph1In M.carrier ∧
      ¬ PseudoIntersectionNumberEqContinuumIn M.carrier ∧
      ¬ MartinAxiomSigmaCentredIn M.carrier ∧
      ¬ MartinAxiomAleph1In M.carrier ∧
      ExistsNSVTowerIn M.carrier := by
  -- Step 1: `M₁ = L[Add(ω₁, ℵ₃)]` with `CH`, `ST`, `ℵ₃ ↪ 𝒫(ω₁)`, and `|𝒫(ℵ₂)| ≤ ℵ₅`.
  obtain ⟨M₀, _, hGCH₀, _, hD₀⟩ := exists_ctm_constructible.{u}
  have : TransitiveModel M₀.carrier := M₀.model
  have hCH₀ : CHIn M₀.carrier := gchIn_implies_chIn hGCH₀
  obtain ⟨S₀, hS₀M, hS₀⟩ := diamondIn_implies_existsBinarySouslinTreeIn hD₀
  let pos1 := addOmega1Poset M₀.carrier (aleph3In M₀.carrier) aleph3In_mem
  have hClosed₁ : IsCountablyClosedIn M₀.carrier pos1 :=
    addOmega1Poset_isCountablyClosed aleph3In_mem
  have hcc₁ : HasAleph2CC M₀.carrier pos1 := addOmega1Poset_aleph2_cc_of_ch hCH₀ aleph3In_mem
  obtain ⟨G₁, hG₁, _⟩ := exists_generic M₀ pos1 pos1.one_mem_P
  let M₁ := M₀.extend pos1 hG₁
  have : TransitiveModel M₁.carrier := M₁.model
  have hCH₁ : CHIn M₁.carrier := countablyClosed_preserves_chIn M₀ pos1 hClosed₁ hG₁ hCH₀
  have hS₁M : S₀ ∈ M₁.carrier := subset_genericExtension pos1 hG₁.one_mem hS₀M
  have hS₁ : IsBinarySouslinTreeIn M₁.carrier S₀ :=
    countablyClosed_preserves_souslin_tree M₀ pos1 hClosed₁ hG₁ hS₀M hS₀
  have h3Eq₁ : aleph3In M₁.carrier = aleph3In M₀.carrier :=
    aleph2CC_and_countablyClosed_preserves_alephNat M₀ pos1 hClosed₁ hcc₁ hG₁ 3
  have h3ToPow1₁ : HasInjectionIn M₁.carrier (aleph3In M₁.carrier)
      (TransitiveModel.powersetIn M₁.carrier (aleph1In M₁.carrier)) :=
    h3Eq₁.symm ▸ addOmega1Poset_adds_kappa_subsets M₀ aleph3In_mem hG₁
  have hPow2To5₁ : HasInjectionIn M₁.carrier
      (TransitiveModel.powersetIn M₁.carrier (aleph2In M₁.carrier)) (alephNatIn M₁.carrier 5) :=
    b3_addOmega1_aleph3_pow2_le_aleph5 M₀ hGCH₀ hG₁
  obtain ⟨B₁, hB₁M, hB₁⟩ := exists_incOmega1Tower_of_ch hCH₁
  -- Step 2: `M₂ = M₁[Add(ω, 1)]` preserves `CH`, `ST`, `ℵ₃ ↪ 𝒫(ω₁)`, `|𝒫(ℵ₂)| ≤ ℵ₅`, and adds NSV
  -- tower `A`.
  have h1NatM : zfNat.{u} 1 ∈ M₁.carrier :=
    TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega 1)
  let pos_c := cohenPoset M₁.carrier (zfNat 1) h1NatM
  have hCCC_c : HasCCC M₁.carrier pos_c := cohenPoset_hasCCC h1NatM
  obtain ⟨Gc, hGc, _⟩ := exists_generic M₁ pos_c pos_c.one_mem_P
  let M₂ := M₁.extend pos_c hGc
  have : TransitiveModel M₂.carrier := M₂.model
  have hSub12 : M₁.carrier ⊆ M₂.carrier := subset_genericExtension pos_c hGc.one_mem
  have h1Eq12 : aleph1In M₂.carrier = aleph1In M₁.carrier := ccc_aleph1In_eq M₁ pos_c hCCC_c hGc
  have h2Eq12 : aleph2In M₂.carrier = aleph2In M₁.carrier := ccc_aleph2In_eq M₁ pos_c hCCC_c hGc
  have h3Eq12 : aleph3In M₂.carrier = aleph3In M₁.carrier := ccc_alephNatIn_eq M₁ pos_c hCCC_c hGc 3
  have h5Eq12 : alephNatIn M₂.carrier 5 = alephNatIn M₁.carrier 5 :=
    ccc_alephNatIn_eq M₁ pos_c hCCC_c hGc 5
  have hCH₂ : CHIn M₂.carrier := b3_cohenPoset_one_preserves_chIn M₁ hCH₁ hGc
  have hS₂ : IsBinarySouslinTreeIn M₂.carrier S₀ :=
    cohenPoset_preserves_binarySouslinTree M₁ h1NatM hGc hS₁M hS₁
  obtain ⟨T₂, hT₂M, hT₂⟩ := chIn_implies_towerNumberEqAleph1In hCH₂
  obtain ⟨A, hAM₂, hATower₂, hAEq⟩ := exists_cohen_intersected_tower M₁ hB₁M hB₁ hGc
  have hcInj2 : HasInjectionIn M₁.carrier pos_c.P (aleph2In M₁.carrier) :=
    hasInjectionIn_trans pos_c.P_mem TransitiveModel.omega_mem aleph2In_mem
      (isCountableIn_cohenPoset_of_isCountableIn h1NatM
        (isCountableIn_of_isFiniteIn h1NatM (isFiniteIn_zfNat 1)))
      (hasInjectionIn_of_subset TransitiveModel.omega_mem (omega_subset_alephNatIn 2))
  have hPow2To5₂ : HasInjectionIn M₂.carrier
      (TransitiveModel.powersetIn M₂.carrier (aleph2In M₂.carrier)) (alephNatIn M₂.carrier 5) := by
    obtain ⟨e, heM, heInj⟩ := hPow2To5₁
    rw [h2Eq12, h5Eq12]
    exact hasInjectionIn_trans (TransitiveModel.powersetIn_mem (hSub12 aleph2In_mem))
      (hSub12 (TransitiveModel.powersetIn_mem aleph2In_mem)) (hSub12 (alephNatIn_mem 5))
      (b3_powerset_le_ground_of_inj M₁ pos_c hGc aleph2In_mem isCardinalIn_aleph2In
        (omega_subset_alephNatIn 2) hcInj2) ⟨e, hSub12 heM, heInj⟩
  -- Step 3: `M₃ = M₂[Add(ω, ω₂^{M₂})]`.
  let pos3 := cohenPoset M₂.carrier (aleph2In M₂.carrier) aleph2In_mem
  have hCCC3 : HasCCC M₂.carrier pos3 := cohenPoset_hasCCC aleph2In_mem
  have hP3Inj : HasInjectionIn M₂.carrier pos3.P (aleph2In M₂.carrier) :=
    hasInjectionIn_cohenPoset_card aleph2In_mem isCardinalIn_aleph2In (omega_subset_alephNatIn 2)
  obtain ⟨G₃, hG₃, _⟩ := exists_generic M₂ pos3 pos3.one_mem_P
  let M₃ := M₂.extend pos3 hG₃
  have : TransitiveModel M₃.carrier := M₃.model
  have hSub23 : M₂.carrier ⊆ M₃.carrier := subset_genericExtension pos3 hG₃.one_mem
  have h1Eq23 : aleph1In M₃.carrier = aleph1In M₂.carrier := ccc_aleph1In_eq M₂ pos3 hCCC3 hG₃
  have h2Eq23 : aleph2In M₃.carrier = aleph2In M₂.carrier := ccc_aleph2In_eq M₂ pos3 hCCC3 hG₃
  have h3Eq23 : aleph3In M₃.carrier = aleph3In M₂.carrier := ccc_alephNatIn_eq M₂ pos3 hCCC3 hG₃ 3
  have h5Eq23 : alephNatIn M₃.carrier 5 = alephNatIn M₂.carrier 5 :=
    ccc_alephNatIn_eq M₂ pos3 hCCC3 hG₃ 5
  have hC2 := cohenPoset_aleph2_continuumEqAleph2_of_ch M₂ hCH₂ hG₃
  have hNotCH := continuumEqAleph2In_implies_not_chIn hC2
  have hPow2To5₃ : HasInjectionIn M₃.carrier
      (TransitiveModel.powersetIn M₃.carrier (aleph2In M₃.carrier)) (alephNatIn M₃.carrier 5) := by
    obtain ⟨e, heM, heInj⟩ := hPow2To5₂
    rw [h2Eq23, h5Eq23]
    exact hasInjectionIn_trans (TransitiveModel.powersetIn_mem (hSub23 aleph2In_mem))
      (hSub23 (TransitiveModel.powersetIn_mem aleph2In_mem)) (hSub23 (alephNatIn_mem 5))
      (b3_powerset_le_ground_of_inj M₂ pos3 hG₃ aleph2In_mem isCardinalIn_aleph2In
        (omega_subset_alephNatIn 2) hP3Inj) ⟨e, hSub23 heM, heInj⟩
  have hNotPowGe := b3_not_powerContinuumGeAlephOmega_of_alephNat hC2 hPow2To5₃
  have hNotP1 : ¬ PowerAleph1EqContinuumIn M₃.carrier := by
    intro hP1
    obtain ⟨f, hfM₁, hfInj⟩ := h3ToPow1₁
    have hSub13 : M₁.carrier ⊆ M₃.carrier := fun _ hx => hSub23 (hSub12 hx)
    have hPowSub : TransitiveModel.powersetIn M₁.carrier (aleph1In M₁.carrier) ⊆
        TransitiveModel.powersetIn M₃.carrier (aleph1In M₃.carrier) := fun S hS => by
      obtain ⟨hSM, hSSub⟩ := (TransitiveModel.mem_powersetIn (M := M₁.carrier) aleph1In_mem).mp hS
      exact (TransitiveModel.mem_powersetIn aleph1In_mem).mpr
        ⟨hSub13 hSM, (h1Eq23.trans h1Eq12).symm ▸ hSSub⟩
    have h3ToPow1₃ : HasInjectionIn M₃.carrier (aleph3In M₃.carrier)
        (TransitiveModel.powersetIn M₃.carrier (aleph1In M₃.carrier)) :=
      hasInjectionIn_trans aleph3In_mem (hSub13 (TransitiveModel.powersetIn_mem (M :=
        M₁.carrier) aleph1In_mem))
        (TransitiveModel.powersetIn_mem aleph1In_mem)
        ⟨f, hSub13 hfM₁, by rw [h3Eq23, h3Eq12]; exact hfInj⟩
        (hasInjectionIn_of_subset (hSub13 (TransitiveModel.powersetIn_mem (M :=
          M₁.carrier) aleph1In_mem)) hPowSub)
    exact not_hasInjectionIn_cardSuccIn aleph2In_mem
      (hasInjectionIn_trans aleph3In_mem (TransitiveModel.powersetIn_mem aleph1In_mem) aleph2In_mem
        h3ToPow1₃ (hasInjectionIn_trans (TransitiveModel.powersetIn_mem aleph1In_mem)
          (TransitiveModel.powersetIn_mem TransitiveModel.omega_mem) aleph2In_mem hP1 hC2.2))
  have hB1 := cohenPoset_preserves_boundingNumberEqAleph1 M₂ hCH₂ aleph2In_mem hG₃
  have hT1 : TowerNumberEqAleph1In M₃.carrier :=
    ⟨T₂, hSub23 hT₂M, cohenPoset_preserves_omega1_tower M₂ aleph2In_mem hG₃ hT₂M hT₂⟩
  have hNotTC := not_chIn_and_towerNumberEqAleph1In_implies_not_towerNumberEqContinuumIn hNotCH hT1
  have hST : ExistsBinarySouslinTreeIn M₃.carrier :=
    ⟨S₀, hSub23 (hSub12 hS₁M),
      cohenPoset_preserves_binarySouslinTree M₂ aleph2In_mem hG₃ (hSub12 hS₁M) hS₂⟩
  have hS1 := cohenPoset_preserves_splitting_aleph1 M₂ hCH₂ aleph2In_mem hG₃
  have hNotPC : ¬ PseudoIntersectionNumberEqContinuumIn M₃.carrier :=
    fun hPC => hNotTC (pseudoIntersectionNumberEqContinuumIn_implies_towerNumberEqContinuumIn hPC)
  have hNSV : ExistsNSVTowerIn M₃.carrier := by
    have hATower₃ : IsIncOmega1TowerIn M₃.carrier A := by
      refine ⟨⟨fun pr hpr => ?_, fun α hα => hATower₂.1.2 α (h1Eq23 ▸ hα)⟩,
        fun α hα => hATower₂.2.1 α (h1Eq23 ▸ hα),
        fun α hα β hβ => hATower₂.2.2 α (h1Eq23 ▸ hα) β (h1Eq23 ▸ hβ)⟩
      obtain ⟨α, hα, a, ha, rfl⟩ := ZFSet.mem_prod.mp (hATower₂.1.1 hpr)
      obtain ⟨haM₂,
        haSub⟩ := (TransitiveModel.mem_powersetIn (M := M₂.carrier) TransitiveModel.omega_mem).mp ha
      exact ZFSet.pair_mem_prod.mpr ⟨h1Eq23.symm ▸ hα,
        (TransitiveModel.mem_powersetIn TransitiveModel.omega_mem).mpr ⟨hSub23 haM₂, haSub⟩⟩
    refine ⟨A, hSub23 hAM₂, hATower₃, fun C hCM₃ hCClub => ?_⟩
    obtain ⟨C₂, hC₂M₂, hC₂Club,
      hC₂Sub⟩ := ccc_club_contains_ground_club M₂ pos3 hCCC3 hG₃ hCM₃ hCClub
    obtain ⟨C₁, hC₁M₁, hC₁Club,
      hC₁Sub⟩ := ccc_club_contains_ground_club M₁ pos_c hCCC_c hGc hC₂M₂ hC₂Club
    have hCCC₀ := cohenPoset_one_nsvPoset_hasCCC M₁ hB₁M hB₁ hGc hAM₂ hAEq hC₁M₁ hC₁Club
    have hPres := cohenPoset_preserves_hasCCC M₂ aleph2In_mem hG₃
      (nsvPoset M₂.carrier A C₁ hAM₂ (hSub12 hC₁M₁)) hCCC₀
    have hPEq : nsvPosetP M₃.carrier A C₁ = nsvPosetP M₂.carrier A C₁ :=
      nsvPosetP_eq_of_aleph1_eq hSub23 h1Eq23 (hSub12 hC₁M₁)
    have hCCC₀₃ : HasCCC M₃.carrier
        (nsvPoset M₃.carrier A C₁ (hSub23 hAM₂) (hSub23 (hSub12 hC₁M₁))) := by
      intro X hXM hXAnti
      refine hPres X hXM ⟨fun p hp => by
          change p ∈ nsvPosetP M₂.carrier A C₁; rw [← hPEq]; exact hXAnti.1 hp, ?_⟩
      intro p hp q hq hne hComp
      obtain ⟨w, hwP, hwp, hwq⟩ := hComp
      have hp1 : p ∈ nsvPosetP M₂.carrier A C₁ := hPEq ▸ hXAnti.1 hp
      have hq1 : q ∈ nsvPosetP M₂.carrier A C₁ := hPEq ▸ hXAnti.1 hq
      have hw1 : w ∈ nsvPosetP M₂.carrier A C₁ := hwP
      obtain ⟨Fp0, _, Fp1, _, hpEq, _⟩ := (mem_nsvPoset_P hAM₂ (hSub12 hC₁M₁)).mp hp1
      obtain ⟨Fq0, _, Fq1, _, hqEq, _⟩ := (mem_nsvPoset_P hAM₂ (hSub12 hC₁M₁)).mp hq1
      obtain ⟨Fw0, _, Fw1, _, hwEq, _⟩ := (mem_nsvPoset_P hAM₂ (hSub12 hC₁M₁)).mp hw1
      have h1 := (nsvPoset_le_iff hAM₂ (hSub12 hC₁M₁) (hwEq ▸ hw1) (hpEq ▸ hp1)).mp
        (hwEq ▸ hpEq ▸ hwp)
      have h2 := (nsvPoset_le_iff hAM₂ (hSub12 hC₁M₁) (hwEq ▸ hw1) (hqEq ▸ hq1)).mp
        (hwEq ▸ hqEq ▸ hwq)
      have hw2 : ZFSet.pair Fw0 Fw1 ∈ nsvPosetP M₃.carrier A C₁ := by
        rw [hPEq, ← hwEq]; exact hw1
      have hle1 : (nsvPoset M₃.carrier A C₁ (hSub23 hAM₂) (hSub23 (hSub12 hC₁M₁))).Le
          (ZFSet.pair Fw0 Fw1) p := by
        rw [hpEq]
        exact (nsvPoset_le_iff (hSub23 hAM₂) (hSub23 (hSub12 hC₁M₁)) hw2
          (hpEq ▸ hXAnti.1 hp)).mpr h1
      have hle2 : (nsvPoset M₃.carrier A C₁ (hSub23 hAM₂) (hSub23 (hSub12 hC₁M₁))).Le
          (ZFSet.pair Fw0 Fw1) q := by
        rw [hqEq]
        exact (nsvPoset_le_iff (hSub23 hAM₂) (hSub23 (hSub12 hC₁M₁)) hw2
          (hqEq ▸ hXAnti.1 hq)).mpr h2
      exact hXAnti.2 p hp q hq hne ⟨ZFSet.pair Fw0 Fw1, hw2, hle1, hle2⟩
    exact nsvPoset_hasCCC_of_subset (hSub23 hAM₂) (hSub23 (hSub12 hC₁M₁)) hCM₃
      (fun x hx => hC₂Sub (hC₁Sub hx)) hCCC₀₃
  exact ⟨M₃, hNotCH, hC2,
    continuumEqAleph2In_implies_not_continuumGtAleph2In hC2,
    continuumEqAleph2In_implies_not_continuumGeAlephOmegaIn hC2,
    hNotPowGe, hNotP1, hB1, hT1, hNotTC,
    fun hD => hNotCH (diamondIn_implies_chIn hD), hST, hS1, hNotPC,
    fun hMA => hNotPC (martinAxiomSigmaCentredIn_implies_pseudoIntersectionNumberEqContinuumIn hMA),
    fun hMA => martinAxiomAleph1In_implies_not_splittingNumberEqAleph1In hMA hS1,
    hNSV⟩

/-- **Model 6 Full Profile (17/17 axioms):**
extends `exists_ctm_model6_nsv_ma_aleph1` with `¬ (ℵ_ω ≤ 2^𝔠)` (since all three ccc forcing
steps have size `≤ ℵ₂`, keeping `2^{ℵ₂} ≤ ℵ₃ < ℵ_ω`) and the remaining batch-2 axioms. -/
theorem exists_ctm_model6_full :
    ∃ M₆ : CTM.{u},
      ¬ CHIn M₆.carrier ∧
      ContinuumEqAleph2In M₆.carrier ∧
      ¬ ContinuumGtAleph2In M₆.carrier ∧
      ¬ ContinuumGeAlephOmegaIn M₆.carrier ∧
      ¬ PowerContinuumGeAlephOmegaIn M₆.carrier ∧
      PowerAleph1EqContinuumIn M₆.carrier ∧
      ¬ BoundingNumberEqAleph1In M₆.carrier ∧
      ¬ TowerNumberEqAleph1In M₆.carrier ∧
      TowerNumberEqContinuumIn M₆.carrier ∧
      ¬ DiamondIn M₆.carrier ∧
      ¬ ExistsBinarySouslinTreeIn M₆.carrier ∧
      ¬ ClubGuessingStarIn M₆.carrier ∧
      ¬ SplittingNumberEqAleph1In M₆.carrier ∧
      PseudoIntersectionNumberEqContinuumIn M₆.carrier ∧
      MartinAxiomSigmaCentredIn M₆.carrier ∧
      MartinAxiomAleph1In M₆.carrier ∧
      ExistsNSVTowerIn M₆.carrier := by
  obtain ⟨M₀, _, hGCH₀, _⟩ := exists_ctm_constructible.{u}
  have : TransitiveModel M₀.carrier := M₀.model
  obtain ⟨B, hBM₀, hBTower₀⟩ := exists_incOmega1Tower_of_ch (gchIn_implies_chIn hGCH₀)
  have h1NatM : zfNat.{u} 1 ∈ M₀.carrier :=
    TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega 1)
  let poset_c := cohenPoset M₀.carrier (zfNat 1) h1NatM
  have hCCC_c : HasCCC M₀.carrier poset_c := cohenPoset_hasCCC h1NatM
  have hcInj : HasInjectionIn M₀.carrier poset_c.P (aleph2In M₀.carrier) :=
    hasInjectionIn_trans poset_c.P_mem TransitiveModel.omega_mem aleph2In_mem
      (isCountableIn_cohenPoset_of_isCountableIn h1NatM
        (isCountableIn_of_isFiniteIn h1NatM (isFiniteIn_zfNat 1)))
      (hasInjectionIn_of_subset TransitiveModel.omega_mem (omega_subset_alephNatIn 2))
  obtain ⟨Gc, hGc, _⟩ := exists_generic M₀ poset_c poset_c.one_mem_P
  let M₁ := M₀.extend poset_c hGc
  have : TransitiveModel M₁.carrier := M₁.model
  have hSub01 : M₀.carrier ⊆ M₁.carrier := subset_genericExtension poset_c hGc.one_mem
  have h1Eq01 : aleph1In M₁.carrier = aleph1In M₀.carrier := ccc_aleph1In_eq M₀ poset_c hCCC_c hGc
  have h2Eq01 : aleph2In M₁.carrier = aleph2In M₀.carrier := ccc_aleph2In_eq M₀ poset_c hCCC_c hGc
  have h3Eq01 : aleph3In M₁.carrier = aleph3In M₀.carrier :=
    ccc_alephNatIn_eq M₀ poset_c hCCC_c hGc 3
  have hPow1To2_1 := (ccc_aleph2_poset_cardinal_bounds M₀ poset_c hCCC_c hcInj hGCH₀ hGc).2.1
  have hPow2To3_1 : HasInjectionIn M₁.carrier
      (TransitiveModel.powersetIn M₁.carrier (aleph2In M₁.carrier)) (aleph3In M₁.carrier) := by
    obtain ⟨e, heM, heInj⟩ := hGCH₀ (aleph2In M₀.carrier) aleph2In_mem isCardinalIn_aleph2In
      (omega_subset_alephNatIn 2)
    rw [h2Eq01, h3Eq01]
    exact hasInjectionIn_trans (TransitiveModel.powersetIn_mem (hSub01 aleph2In_mem))
      (hSub01 (TransitiveModel.powersetIn_mem aleph2In_mem)) (hSub01 aleph3In_mem)
      (b3_powerset_le_ground_of_inj M₀ poset_c hGc aleph2In_mem isCardinalIn_aleph2In
        (omega_subset_alephNatIn 2) hcInj) ⟨e, hSub01 heM, heInj⟩
  obtain ⟨A, hAM₁, hATower₁, hAEq⟩ := exists_cohen_intersected_tower M₀ hBM₀ hBTower₀ hGc
  let c := cohenReal1 M₀ hGc
  have hcM₁ : c ∈ M₁.carrier := cohenReal1_mem M₀ hGc
  have hcSub : c ⊆ ZFSet.omega := fun n hn => ((mem_cohenReal1_iff M₀ hGc).mp hn).1
  let Q := nsvProdPoset M₀.carrier M₁.carrier hSub01 hBM₀ hcM₁
  have hCCC_Q : HasCCC M₁.carrier Q := nsvProdPoset_hasCCC M₀ hBM₀ hBTower₀ hGc
  have hQInj : HasInjectionIn M₁.carrier Q.P (aleph2In M₁.carrier) :=
    hasInjectionIn_nsvProdPoset_aleph2 hSub01 hGCH₀ h2Eq01 hBM₀ hcM₁
  obtain ⟨H, hH, _⟩ := exists_generic M₁ Q Q.one_mem_P
  let M₂ := M₁.extend Q hH
  have : TransitiveModel M₂.carrier := M₂.model
  have hSub12 : M₁.carrier ⊆ M₂.carrier := subset_genericExtension Q hH.one_mem
  have h1Eq12 : aleph1In M₂.carrier = aleph1In M₁.carrier := ccc_aleph1In_eq M₁ Q hCCC_Q hH
  have h2Eq12 : aleph2In M₂.carrier = aleph2In M₁.carrier := ccc_aleph2In_eq M₁ Q hCCC_Q hH
  have h3Eq12 : aleph3In M₂.carrier = aleph3In M₁.carrier := ccc_alephNatIn_eq M₁ Q hCCC_Q hH 3
  have hPow1To2_2 := (ccc_aleph2_poset_pow1To2_of_pow1To2 M₁ Q hCCC_Q hQInj hPow1To2_1 hH).2
  have hPow2To3_2 : HasInjectionIn M₂.carrier
      (TransitiveModel.powersetIn M₂.carrier (aleph2In M₂.carrier)) (aleph3In M₂.carrier) := by
    obtain ⟨e, heM, heInj⟩ := hPow2To3_1
    rw [h2Eq12, h3Eq12]
    exact hasInjectionIn_trans (TransitiveModel.powersetIn_mem (hSub12 aleph2In_mem))
      (hSub12 (TransitiveModel.powersetIn_mem aleph2In_mem)) (hSub12 aleph3In_mem)
      (b3_powerset_le_ground_of_inj M₁ Q hH aleph2In_mem isCardinalIn_aleph2In
        (omega_subset_alephNatIn 2) hQInj) ⟨e, hSub12 heM, heInj⟩
  obtain ⟨book, hBookM, hBookFunc, hBookHit⟩ :=
    exists_fsBookkeeping_of_pow1To2 (M := M₂.carrier) hPow1To2_2
  let P₂ :=
    fsIterPoset M₂.carrier book hBookM hBookFunc (aleph2In M₂.carrier) (ZFSet.mem_insert _ _)
  have hCCC₂ : HasCCC M₂.carrier P₂ :=
    fsIter_hasCCC M₂ hBookM hBookFunc (aleph2In M₂.carrier) (ZFSet.mem_insert _ _)
  have hP₂Inj : HasInjectionIn M₂.carrier P₂.P (aleph2In M₂.carrier) :=
    hasInjectionIn_fsDomain_aleph2 (M := M₂.carrier)
  obtain ⟨K, hK, _⟩ := exists_generic M₂ P₂ P₂.one_mem_P
  let M₆ := M₂.extend P₂ hK
  have : TransitiveModel M₆.carrier := M₆.model
  have hSub26 : M₂.carrier ⊆ M₆.carrier := subset_genericExtension P₂ hK.one_mem
  have h1Eq26 : aleph1In M₆.carrier = aleph1In M₂.carrier := ccc_aleph1In_eq M₂ P₂ hCCC₂ hK
  have h2Eq26 : aleph2In M₆.carrier = aleph2In M₂.carrier := ccc_aleph2In_eq M₂ P₂ hCCC₂ hK
  have h3Eq26 : aleph3In M₆.carrier = aleph3In M₂.carrier := ccc_alephNatIn_eq M₂ P₂ hCCC₂ hK 3
  obtain ⟨hPowWTo2,
    hPow1To2⟩ := ccc_aleph2_poset_pow1To2_of_pow1To2 M₂ P₂ hCCC₂ hP₂Inj hPow1To2_2 hK
  have hPow2To3_6 : HasInjectionIn M₆.carrier
      (TransitiveModel.powersetIn M₆.carrier (aleph2In M₆.carrier)) (alephNatIn M₆.carrier 3) := by
    obtain ⟨e, heM, heInj⟩ := hPow2To3_2
    change HasInjectionIn M₆.carrier _ (aleph3In M₆.carrier)
    rw [h2Eq26, h3Eq26]
    exact hasInjectionIn_trans (TransitiveModel.powersetIn_mem (hSub26 aleph2In_mem))
      (hSub26 (TransitiveModel.powersetIn_mem aleph2In_mem)) (hSub26 aleph3In_mem)
      (b3_powerset_le_ground_of_inj M₂ P₂ hK aleph2In_mem isCardinalIn_aleph2In
        (omega_subset_alephNatIn 2) hP₂Inj) ⟨e, hSub26 heM, heInj⟩
  have hMA : MartinAxiomAleph1In M₆.carrier :=
    fsIter_satisfies_MA_aleph1 M₂ hBookM hBookFunc hBookHit hK
  have hNotB1 := martinAxiomAleph1In_implies_not_boundingNumberEqAleph1In hMA
  have hNotT1 := martinAxiomAleph1In_implies_not_towerNumberEqAleph1In hMA
  have hNotST := martinAxiomAleph1In_implies_not_existsBinarySouslinTreeIn hMA
  have hNotClub := martinAxiomAleph1In_implies_not_clubGuessingStarIn hMA
  have hNotCH : ¬ CHIn M₆.carrier := fun hCH => hNotT1 (chIn_implies_towerNumberEqAleph1In hCH)
  have h2ToPowW := hasInjectionIn_cardSuccIn_of_not_hasInjectionIn (M := M₆.carrier)
    (TransitiveModel.powersetIn_mem TransitiveModel.omega_mem) aleph1In_mem hNotCH
  have hC2 : ContinuumEqAleph2In M₆.carrier := ⟨h2ToPowW, hPowWTo2⟩
  have hNotPowGe := b3_not_powerContinuumGeAlephOmega_of_alephNat hC2 hPow2To3_6
  have hP1 : PowerAleph1EqContinuumIn M₆.carrier :=
    hasInjectionIn_trans (TransitiveModel.powersetIn_mem aleph1In_mem) aleph2In_mem
      (TransitiveModel.powersetIn_mem TransitiveModel.omega_mem) hPow1To2 h2ToPowW
  have hTC := towerNumberEqContinuumIn_of_not_aleph1_and_le_aleph2 hNotT1 hPowWTo2
  have hMASC :=
    martinAxiomAleph1In_and_continuumEqAleph2In_implies_martinAxiomSigmaCentredIn hMA hC2
  have hSub16 : M₁.carrier ⊆ M₆.carrier := fun _ hx => hSub26 (hSub12 hx)
  have h1Eq16 : aleph1In M₆.carrier = aleph1In M₁.carrier := h1Eq26.trans h1Eq12
  have hAM₆ : A ∈ M₆.carrier := hSub16 hAM₁
  have hATower₆ : IsIncOmega1TowerIn M₆.carrier A := by
    refine ⟨⟨fun pr hpr => ?_, fun α hα => hATower₁.1.2 α (h1Eq16 ▸ hα)⟩,
      fun α hα => hATower₁.2.1 α (h1Eq16 ▸ hα),
      fun α hα β hβ => hATower₁.2.2 α (h1Eq16 ▸ hα) β (h1Eq16 ▸ hβ)⟩
    obtain ⟨α, hα, a, ha, rfl⟩ := ZFSet.mem_prod.mp (hATower₁.1.1 hpr)
    obtain ⟨haM₁,
      haSub⟩ := (TransitiveModel.mem_powersetIn (M := M₁.carrier) TransitiveModel.omega_mem).mp ha
    exact ZFSet.pair_mem_prod.mpr ⟨h1Eq16.symm ▸ hα,
      (TransitiveModel.mem_powersetIn TransitiveModel.omega_mem).mpr ⟨hSub16 haM₁, haSub⟩⟩
  have hNSV : ExistsNSVTowerIn M₆.carrier := by
    refine ⟨A, hAM₆, hATower₆, fun C hCM₆ hClub₆ => ?_⟩
    obtain ⟨C₂, hC₂M₂, hClub₂, hC₂Sub⟩ := ccc_club_contains_ground_club M₂ P₂ hCCC₂ hK hCM₆ hClub₆
    obtain ⟨C₁, hC₁M₁, hClub₁, hC₁Sub⟩ := ccc_club_contains_ground_club M₁ Q hCCC_Q hH hC₂M₂ hClub₂
    obtain ⟨C₀, hC₀M₀, hClub₀,
      hC₀Sub⟩ := ccc_club_contains_ground_club M₀ poset_c hCCC_c hGc hC₁M₁ hClub₁
    have hC₀In : C₀ ∈ clubsIn M₀.carrier := mem_clubsIn.mpr ⟨hC₀M₀, hClub₀⟩
    obtain ⟨XSeq, hXSeqM₂, hSep⟩ :=
      nsvProdPoset_generic_separates M₁ hSub01 h1Eq01 hBM₀ hcM₁ hcSub hAM₁ hAEq hH hC₀In
    have hC₀M₁ : C₀ ∈ M₁.carrier := hSub01 hC₀M₀
    have hC₀M₆ : C₀ ∈ M₆.carrier := hSub16 hC₀M₁
    have hPEq : nsvPosetP M₆.carrier A C₀ = nsvPosetP M₁.carrier A C₀ :=
      nsvPosetP_eq_of_aleph1_eq hSub16 h1Eq16 hC₀M₁
    have hCCC₀ : HasCCC M₆.carrier (nsvPoset M₆.carrier A C₀ hAM₆ hC₀M₆) :=
      nsvIsSigmaCentredIn_implies_hasCCC
        (nsvPoset_isSigmaCentredIn_of_separating_seq hAM₆ hC₀M₆ (hSub26 hXSeqM₂)
          fun F₀ F₁ hF => hSep F₀ F₁ (hPEq ▸ hF))
    exact nsvPoset_hasCCC_of_subset hAM₆ hC₀M₆ hCM₆
      (fun x hx => hC₂Sub (hC₁Sub (hC₀Sub hx))) hCCC₀
  exact ⟨M₆, hNotCH, hC2,
    continuumEqAleph2In_implies_not_continuumGtAleph2In hC2,
    continuumEqAleph2In_implies_not_continuumGeAlephOmegaIn hC2,
    hNotPowGe, hP1, hNotB1, hNotT1, hTC,
    fun hD => hNotCH (diamondIn_implies_chIn hD), hNotST, hNotClub,
    martinAxiomAleph1In_implies_not_splittingNumberEqAleph1In hMA,
    martinAxiomSigmaCentredIn_implies_pseudoIntersectionNumberEqContinuumIn hMASC,
    hMASC, hMA, hNSV⟩

end Part1BDiamondAndModels56

end TopologyByExample.Forcing
