/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Examples.SigmaCentredPart2Base

/-!
# Model 7a: ST + MA(sigma-centred) + not CH

Split from `SigmaCentredAndCompletion` for parallel compilation.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

section Part2CModel7a

private def b3FBad (M : Set ZFSet.{u}) [TransitiveModel M] : ZFSet.{u} :=
  ZFSet.prod (ZFSet.prod (aleph1In M) (aleph1In M)) {∅}

private theorem b3FBad_mem_fsNicePreorders {M : Set ZFSet.{u}} [TransitiveModel M] :
    b3FBad M ∈ fsNicePreorders M := by
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have h2M : aleph2In M ∈ M := aleph2In_mem
  have hP2M : fsDomain M (aleph2In M) ∈ M := fsDomain_mem h2M
  have h0Cnt : (∅ : ZFSet.{u}) ∈ cntSubsetsIn M (fsDomain M (aleph2In M)) :=
    (mem_cntSubsetsIn hP2M).mpr ⟨TransitiveModel.empty_mem M,
      fun _ h => (ZFSet.notMem_empty _ h).elim, isCountableIn_of_isFiniteIn
        (TransitiveModel.empty_mem M) isFiniteIn_empty⟩
  refine (TransitiveModel.mem_funsIn (TransitiveModel.prod_mem h1M h1M)
    (cntSubsetsIn_mem hP2M)).mpr ⟨TransitiveModel.prod_mem (TransitiveModel.prod_mem h1M h1M)
      (TransitiveModel.singleton_mem (TransitiveModel.empty_mem M)), fun z hz => by
        obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp hz
        exact ZFSet.pair_mem_prod.mpr ⟨hx, ZFSet.mem_singleton.mp hy ▸ h0Cnt⟩,
      fun x hx => ⟨∅, ZFSet.pair_mem_prod.mpr ⟨hx, ZFSet.mem_singleton.mpr rfl⟩,
        fun y hy => ZFSet.mem_singleton.mp (ZFSet.pair_mem_prod.mp hy).2⟩⟩

private theorem b3_not_fsIsPreorder_fBad {M : Set ZFSet.{u}} [TransitiveModel M]
    {α leα : ZFSet.{u}} (h0P : (∅ : ZFSet.{u}) ∈ fsDomain M α)
    (h0Le : ZFSet.pair ∅ ∅ ∈ leα) : ¬ FSIsPreorder M α leα (b3FBad M) := by
  intro hPre
  have h01 : (∅ : ZFSet.{u}) ∈ aleph1In M := omega_subset_aleph1In ZFSet.omega_zero
  obtain ⟨r, _, _, t, ht, _, _⟩ := hPre.1 ∅ h01 ∅ h0P h0Le
  have hFn := ((TransitiveModel.mem_funsIn (TransitiveModel.prod_mem aleph1In_mem aleph1In_mem)
    (cntSubsetsIn_mem (fsDomain_mem aleph2In_mem))).mp (b3FBad_mem_fsNicePreorders (M := M))).2
  have hApp : apply (b3FBad M) (ZFSet.pair ∅ ∅) = ∅ :=
    apply_eq_of_mem (isFunction_of_isFunc hFn)
      (ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨h01, h01⟩, ZFSet.mem_singleton.mpr rfl⟩)
  exact ZFSet.notMem_empty t (hApp ▸ ht)

/-- Helper for `b3_exists_sigmaCentred_book`: `Definable3 M` for `b3FSIsSigmaCentred`. -/
private theorem b3_sigmaCentred_book_scDef {M : Set ZFSet.{u}} [TransitiveModel M] :
    Definable3 M (fun α leα F =>
      α ∈ aleph2In M ∧ F ∈ fsNicePreorders M ∧ b3FSIsSigmaCentred M α leα F) := by
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have h2M : aleph2In M ∈ M := aleph2In_mem
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  let P₂ := fsDomain M (aleph2In M)
  have hP2M : P₂ ∈ M := fsDomain_mem h2M
  have hNiceM : fsNicePreorders M ∈ M := fsNicePreorders_mem
  have hFin1M : b3FinSubsetsIn M (aleph1In M) ∈ M := b3FinSubsetsIn_mem h1M
  obtain ⟨φ, _, hReal⟩ := b3_pureDelta0_fsIsSigmaCentred.exists_formula
  let σ : ℕ → ZFSet.{u} := fun
    | 0 => aleph1In M | 1 => P₂ | 2 => fsNicePreorders M | 3 => ZFSet.omega
    | _ => b3FinSubsetsIn M (aleph1In M)
  have hσ : ∀ i, σ i ∈ M := fun
    | 0 => h1M | 1 => hP2M | 2 => hNiceM | 3 => hW | _ + 4 => hFin1M
  let mp : ℕ → ℕ | 0 => 0 | 1 => 2 | 2 => 4 | 3 => 1 | 4 => 3 | 5 => 5 | 6 => 7 | _ => 9
  have hRawDef : DefinablePred M (fun ρ => Realize M φ (interleave ρ σ ∘ mp)) :=
    ⟨φ.reindex mp, σ, hσ, fun _ _ => by rw [realize_reindex]⟩
  refine ((DefinablePred.mem_const (i := 0) h2M).and
    ((DefinablePred.mem_const (i := 2) hNiceM).and hRawDef)).of_iff fun ρ hρ => ?_
  refine and_congr_right fun hα2 => and_congr_right fun hFN => ?_
  have hαM := TransitiveModel.trans h2M hα2
  have hαSub : ρ 0 ⊆ aleph2In M := isOrdinal_aleph2In.isTransitive _ hα2
  have hDomIff : ∀ x, x ∈ fsDomain M (ρ 0) ↔ x ∈ P₂ ∧ dom x ⊆ ρ 0 :=
    fun x => mem_fsDomain_iff_dom_subset hαM h2M hαSub
  have hMemIff : ∀ (K : ZFSet.{u}) (hKN : K ∈ fsNicePreorders M) p ξ η,
      ξ ∈ aleph1In M → η ∈ aleph1In M →
      (FSNameMem (fsDomain M (ρ 0)) (ρ 1) K p ξ η ↔
        ∀ q ∈ P₂, dom q ⊆ ρ 0 → ZFSet.pair q p ∈ ρ 1 →
          ∃ r ∈ P₂, dom r ⊆ ρ 0 ∧ ZFSet.pair r q ∈ ρ 1 ∧
            ∃ S ∈ ran K, ZFSet.pair (ZFSet.pair ξ η) S ∈ K ∧
              ∃ t ∈ S, t ∈ P₂ ∧ dom t ⊆ ρ 0 ∧ ZFSet.pair r t ∈ ρ 1) := by
    intro K hKN p ξ η hξ hη
    have hKFn := ((TransitiveModel.mem_funsIn (TransitiveModel.prod_mem h1M h1M)
      (cntSubsetsIn_mem hP2M)).mp hKN).2
    have hApp := pair_apply_mem (isFunction_of_isFunc hKFn)
      ((dom_eq_of_isFunc hKFn).symm ▸ ZFSet.pair_mem_prod.mpr ⟨hξ, hη⟩)
    simp only [FSNameMem, hDomIff, and_imp]
    refine forall_congr' fun q => imp_congr_right fun _ => imp_congr_right fun _ =>
      imp_congr_right fun _ => exists_congr fun r =>
      ⟨fun ⟨⟨hrP, hrD⟩, hrq, t, ht, ⟨htP, htD⟩, hrt⟩ =>
        ⟨hrP, hrD, hrq, apply K (ZFSet.pair ξ η), mem_ran.mpr ⟨_, hApp⟩, hApp,
          t, ht, htP, htD, hrt⟩,
       fun ⟨hrP, hrD, hrq, S, _, hS, t, ht, htP, htD, hrt⟩ =>
        ⟨⟨hrP, hrD⟩, hrq, t, ((isFunction_of_isFunc hKFn).2 _ S _ hS hApp) ▸ ht,
          ⟨htP, htD⟩, hrt⟩⟩
  refine Iff.trans (hReal M TransitiveModel.trans _ (fun i => interleave_mem hρ hσ (mp i))) ?_
  have h0 : interleave ρ σ (mp 0) = ρ 0 := interleave_even ρ σ 0
  have h1 : interleave ρ σ (mp 1) = ρ 1 := interleave_even ρ σ 1
  have h2 : interleave ρ σ (mp 2) = ρ 2 := interleave_even ρ σ 2
  have h3 : interleave ρ σ (mp 3) = aleph1In M := interleave_odd ρ σ 0
  have h4 : interleave ρ σ (mp 4) = P₂ := interleave_odd ρ σ 1
  have h5 : interleave ρ σ (mp 5) = fsNicePreorders M := interleave_odd ρ σ 2
  have h6 : interleave ρ σ (mp 6) = ZFSet.omega := interleave_odd ρ σ 3
  have h7 : interleave ρ σ (mp 7) = b3FinSubsetsIn M (aleph1In M) := interleave_odd ρ σ 4
  dsimp only [Function.comp_apply]
  rw [h0, h1, h2, h3, h4, h5, h6, h7]
  refine forall_congr' fun p => by
    rw [hDomIff, and_imp]
    exact imp_congr_right fun _ => imp_congr_right fun _ =>
      exists_congr fun r => by
        rw [hDomIff]
        exact ⟨fun ⟨hrP, hrD, hrp, h, hhN, hCov, hCen⟩ => ⟨⟨hrP, hrD⟩, hrp, h, hhN,
          fun ξ hξ q hq hqr => by
            have hq' := (hDomIff q).mp hq
            obtain ⟨s, hsP, hsD, hsq, n, hnW, hm⟩ := hCov ξ hξ q hq'.1 hq'.2 hqr
            exact ⟨s, (hDomIff s).mpr ⟨hsP, hsD⟩, hsq, n, hnW,
              (hMemIff h hhN s ξ n hξ (omega_subset_aleph1In hnW)).mpr hm⟩,
          fun n hnW A hA q hq hqr hAIn => by
            have hASub := ((mem_b3FinSubsetsIn h1M).mp hA).2.1
            have hq' := (hDomIff q).mp hq
            obtain ⟨s, hsP, hsD, hsq, ζ, hζ1, hm⟩ := hCen n hnW A hA q hq'.1 hq'.2 hqr
              (fun ξ hξA =>
                (hMemIff h hhN q ξ n (hASub hξA) (omega_subset_aleph1In hnW)).mp (hAIn ξ hξA))
            exact ⟨s, (hDomIff s).mpr ⟨hsP, hsD⟩, hsq, ζ, hζ1, fun ξ hξA =>
              (hMemIff (ρ 2) hFN s ζ ξ hζ1 (hASub hξA)).mpr (hm ξ hξA)⟩⟩,
         fun ⟨⟨hrP, hrD⟩, hrp, h, hhN, hCov, hCen⟩ => ⟨hrP, hrD, hrp, h, hhN,
          fun ξ hξ q hqP hqD hqr => by
            obtain ⟨s, hs, hsq, n, hnW, hm⟩ := hCov ξ hξ q ((hDomIff q).mpr ⟨hqP, hqD⟩) hqr
            have hs' := (hDomIff s).mp hs
            exact ⟨s, hs'.1, hs'.2, hsq, n, hnW,
              (hMemIff h hhN s ξ n hξ (omega_subset_aleph1In hnW)).mp hm⟩,
          fun n hnW A hA q hqP hqD hqr hAIn => by
            have hASub := ((mem_b3FinSubsetsIn h1M).mp hA).2.1
            obtain ⟨s, hs, hsq, ζ, hζ1, hm⟩ := hCen n hnW A hA q ((hDomIff q).mpr ⟨hqP, hqD⟩) hqr
              (fun ξ hξA =>
                (hMemIff h hhN q ξ n (hASub hξA) (omega_subset_aleph1In hnW)).mpr (hAIn ξ hξA))
            have hs' := (hDomIff s).mp hs
            exact ⟨s, hs'.1, hs'.2, hsq, ζ, hζ1, fun ξ hξA =>
              (hMemIff (ρ 2) hFN s ζ ξ hζ1 (hASub hξA)).mp (hm ξ hξA)⟩⟩⟩

/-- Under `GCHIn M`, there exists a filtered bookkeeping function `book : ω₂^M → fsNicePreorders M`
such that every active stage (`FSStageGood`) satisfies `b3FSIsSigmaCentred`, and every `F` forced
to be a `σ`-centred preorder above `α₀` is accepted cofinally in `ω₂^M`. -/
private theorem b3_exists_sigmaCentred_book {M : Set ZFSet.{u}} [TransitiveModel M]
    (hGCH : GCHIn M) :
    ∃ book ∈ M, ZFSet.IsFunc (aleph2In M) (fsNicePreorders M) book ∧
      (∀ β ∈ aleph2In M, FSStageGood M β (fsIterLe M book β) (apply book β) →
        b3FSIsSigmaCentred M β (fsIterLe M book β) (apply book β)) ∧
      (∀ F ∈ fsNicePreorders M, ∀ α₀ ∈ aleph2In M,
        (∀ α ∈ aleph2In M, α₀ ∈ α →
          FSIsPreorder M α (fsIterLe M book α) F ∧ b3FSIsSigmaCentred M α (fsIterLe M book α) F) →
        ∃ α ∈ aleph2In M, α₀ ∈ α ∧ apply book α = F) := by
  obtain ⟨rawBook, hRawM, hRawFunc, hRawHit⟩ := exists_fsBookkeeping_of_gch (M := M) hGCH
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have h2M : aleph2In M ∈ M := aleph2In_mem
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  let P₂ := fsDomain M (aleph2In M)
  have hP2M : P₂ ∈ M := fsDomain_mem h2M
  have hNiceM : fsNicePreorders M ∈ M := fsNicePreorders_mem
  have hFin1M : b3FinSubsetsIn M (aleph1In M) ∈ M := b3FinSubsetsIn_mem h1M
  have h0M : (∅ : ZFSet.{u}) ∈ M := TransitiveModel.empty_mem M
  let Fbad := b3FBad M
  have hFbadN : Fbad ∈ fsNicePreorders M := b3FBad_mem_fsNicePreorders
  have hFbadM : Fbad ∈ M := TransitiveModel.trans hNiceM hFbadN
  -- `Good(α, leα)` says `α ∈ ω₂^M` and `rawBook(α)` satisfies `FSIsPreorder ∧ b3FSIsSigmaCentred`!
  let GoodRaw (α leα F : ZFSet.{u}) : Prop :=
    α ∈ aleph2In M ∧ ZFSet.pair α F ∈ rawBook ∧
    FSIsPreorder M α leα F ∧ b3FSIsSigmaCentred M α leα F
  -- Helper: `Definable3 M` for `FSIsPreorder` and `b3FSIsSigmaCentred` on `(α, leα, F)` when `α ∈
  -- ω₂`
  -- and `F ∈ fsNicePreorders M`!
  have hPreDef : Definable3 M (fun α leα F =>
      α ∈ aleph2In M ∧ F ∈ fsNicePreorders M ∧ FSIsPreorder M α leα F) := by
    obtain ⟨φ, _, hReal⟩ := b3_pureDelta0_fsIsPreorder.exists_formula
    let σ : ℕ → ZFSet.{u} := fun | 0 => aleph1In M | 1 => P₂ | _ => ∅
    have hσ : ∀ i, σ i ∈ M := fun | 0 => h1M | 1 => hP2M | _ + 2 => h0M
    let mp : ℕ → ℕ | 0 => 0 | 1 => 2 | 2 => 4 | 3 => 1 | 4 => 3 | _ => 5
    have hRawDef : DefinablePred M (fun ρ => Realize M φ (interleave ρ σ ∘ mp)) :=
      ⟨φ.reindex mp, σ, hσ, fun _ _ => by rw [realize_reindex]⟩
    refine ((DefinablePred.mem_const (i := 0) h2M).and
      ((DefinablePred.mem_const (i := 2) hNiceM).and hRawDef)).of_iff fun ρ hρ => ?_
    refine and_congr_right fun hα2 => and_congr_right fun hFN => ?_
    have hαM := TransitiveModel.trans h2M hα2
    have hαSub : ρ 0 ⊆ aleph2In M := isOrdinal_aleph2In.isTransitive _ hα2
    have hFFn := ((TransitiveModel.mem_funsIn (TransitiveModel.prod_mem h1M h1M)
      (cntSubsetsIn_mem hP2M)).mp hFN).2
    have hDomIff : ∀ x, x ∈ fsDomain M (ρ 0) ↔ x ∈ P₂ ∧ dom x ⊆ ρ 0 :=
      fun x => mem_fsDomain_iff_dom_subset hαM h2M hαSub
    have hMemIff : ∀ p ξ η, ξ ∈ aleph1In M → η ∈ aleph1In M →
        (FSNameMem (fsDomain M (ρ 0)) (ρ 1) (ρ 2) p ξ η ↔
          ∀ q ∈ P₂, dom q ⊆ ρ 0 → ZFSet.pair q p ∈ ρ 1 →
            ∃ r ∈ P₂, dom r ⊆ ρ 0 ∧ ZFSet.pair r q ∈ ρ 1 ∧
              ∃ S ∈ ran (ρ 2), ZFSet.pair (ZFSet.pair ξ η) S ∈ ρ 2 ∧
                ∃ t ∈ S, t ∈ P₂ ∧ dom t ⊆ ρ 0 ∧ ZFSet.pair r t ∈ ρ 1) := by
      intro p ξ η hξ hη
      have hApp := pair_apply_mem (isFunction_of_isFunc hFFn)
        ((dom_eq_of_isFunc hFFn).symm ▸ ZFSet.pair_mem_prod.mpr ⟨hξ, hη⟩)
      simp only [FSNameMem, hDomIff, and_imp]
      refine forall_congr' fun q => imp_congr_right fun _ => imp_congr_right fun _ =>
        imp_congr_right fun _ => exists_congr fun r =>
        ⟨fun ⟨⟨hrP, hrD⟩, hrq, t, ht, ⟨htP, htD⟩, hrt⟩ =>
          ⟨hrP, hrD, hrq, apply (ρ 2) (ZFSet.pair ξ η), mem_ran.mpr ⟨_, hApp⟩, hApp,
            t, ht, htP, htD, hrt⟩,
         fun ⟨hrP, hrD, hrq, S, _, hS, t, ht, htP, htD, hrt⟩ =>
          ⟨⟨hrP, hrD⟩, hrq, t, ((isFunction_of_isFunc hFFn).2 _ S _ hS hApp) ▸ ht,
            ⟨htP, htD⟩, hrt⟩⟩
    refine Iff.trans (hReal M TransitiveModel.trans _ (fun i => interleave_mem hρ hσ (mp i))) ?_
    have h0 : interleave ρ σ (mp 0) = ρ 0 := interleave_even ρ σ 0
    have h1 : interleave ρ σ (mp 1) = ρ 1 := interleave_even ρ σ 1
    have h2 : interleave ρ σ (mp 2) = ρ 2 := interleave_even ρ σ 2
    have h3 : interleave ρ σ (mp 3) = aleph1In M := interleave_odd ρ σ 0
    have h4 : interleave ρ σ (mp 4) = P₂ := interleave_odd ρ σ 1
    have h5 : interleave ρ σ (mp 5) = ∅ := interleave_odd ρ σ 2
    dsimp only [Function.comp_apply]
    rw [h0, h1, h2, h3, h4, h5]
    exact and_congr (forall_congr' fun ξ => imp_congr_right fun hξ => (hMemIff ∅ ξ ξ hξ hξ).symm)
      (and_congr (forall_congr' fun ξ => imp_congr_right fun hξ =>
          (hMemIff ∅ ξ ∅ hξ (omega_subset_aleph1In ZFSet.omega_zero)).symm)
        (forall_congr' fun p => by
          rw [hDomIff, and_imp]
          exact imp_congr_right fun _ => imp_congr_right fun _ =>
            forall_congr' fun ξ => imp_congr_right fun hξ =>
            forall_congr' fun η => imp_congr_right fun hη =>
            forall_congr' fun ζ => imp_congr_right fun hζ =>
            imp_congr (hMemIff p ξ η hξ hη).symm (imp_congr (hMemIff p η ζ hη hζ).symm
              (hMemIff p ξ ζ hξ hζ).symm)))
  have hSCDef : Definable3 M (fun α leα F =>
      α ∈ aleph2In M ∧ F ∈ fsNicePreorders M ∧ b3FSIsSigmaCentred M α leα F) :=
    b3_sigmaCentred_book_scDef
  have hPairRaw : Definable3 M (fun α _ F => ZFSet.pair α F ∈ rawBook) := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ZFSet.pair (ρ 0) (ρ 1) ∈ ρ 2) :=
      PureDelta0.pair_mem 0 1 2
    obtain ⟨ψ, _, hR⟩ := hRaw.exists_formula
    let mp : ℕ → ℕ | 0 => 0 | 1 => 4 | _ => 1
    refine ⟨ψ.reindex mp, fun _ => rawBook, fun _ => hRawM, fun ρ hρ => ?_⟩
    rw [realize_reindex]
    refine Iff.trans ?_ (hR M TransitiveModel.trans _ (fun i =>
      interleave_mem hρ (fun _ => hRawM) (mp i))).symm
    have h0 : interleave ρ (fun _ => rawBook) (mp 0) = ρ 0 := interleave_even ρ _ 0
    have h1 : interleave ρ (fun _ => rawBook) (mp 1) = ρ 2 := interleave_even ρ _ 2
    have h2 : interleave ρ (fun _ => rawBook) (mp 2) = rawBook := interleave_odd ρ _ 0
    dsimp only [Function.comp_apply]; rw [h0, h1, h2]
  have hGoodDef : Definable3 M GoodRaw :=
    ((DefinablePred.mem_const (i := 0) h2M).and
      (hPairRaw.and (hPreDef.and hSCDef))).of_iff fun ρ _ => by
      dsimp only [GoodRaw]; constructor
      · rintro ⟨hα, hPair, ⟨_, _, hPre⟩, ⟨_, _, hSC⟩⟩; exact ⟨hα, hPair, hPre, hSC⟩
      · rintro ⟨hα, hPair, hPre, hSC⟩
        have hFN : ρ 2 ∈ fsNicePreorders M := (ZFSet.pair_mem_prod.mp (hRawFunc.1 hPair)).2
        exact ⟨hα, hPair, ⟨hα, hFN, hPre⟩, ⟨hα, hFN, hSC⟩⟩
  have hExGoodDef : DefinablePred M (fun ρ => ∃ F ∈ M, GoodRaw (ρ 0) (ρ 1) F) :=
    (hGoodDef.reindex (fun | 0 => 1 | 1 => 2 | _ => 0)).ex
  let Choose (α leα F : ZFSet.{u}) : Prop :=
    GoodRaw α leα F ∨ (¬ (∃ F' ∈ M, GoodRaw α leα F') ∧ F = Fbad)
  have hChooseDef : Definable3 M Choose :=
    hGoodDef.or ((hExGoodDef.not).and (DefinablePred.eq_const (i := 2) hFbadM))
  have hChooseUniq : ∀ α ∈ M, ∀ leα ∈ M, ∃! F, F ∈ fsNicePreorders M ∧ Choose α leα F := by
    intro α _ leα _
    by_cases hEx : ∃ F' ∈ M, GoodRaw α leα F'
    · obtain ⟨F₀, _, hG₀⟩ := hEx
      have hF₀N : F₀ ∈ fsNicePreorders M := (ZFSet.pair_mem_prod.mp (hRawFunc.1 hG₀.2.1)).2
      refine ⟨F₀, ⟨hF₀N, Or.inl hG₀⟩, fun F ⟨_, hCh⟩ => ?_⟩
      rcases hCh with hG | ⟨hNo, _⟩
      · exact (isFunction_of_isFunc hRawFunc).2 α F F₀ hG.2.1 hG₀.2.1
      · exact (hNo ⟨F₀, TransitiveModel.trans hNiceM hF₀N, hG₀⟩).elim
    · refine ⟨Fbad, ⟨hFbadN, Or.inr ⟨hEx, rfl⟩⟩, fun F ⟨hFN, hCh⟩ => ?_⟩
      rcases hCh with hG | ⟨_, hEq⟩
      · exact (hEx ⟨F, TransitiveModel.trans hNiceM hFN, hG⟩).elim
      · exact hEq
  obtain ⟨book, hBookM, hBookFunc, hBookSpec⟩ := b3_exists_dynamic_fsBook hChooseDef hChooseUniq
  refine ⟨book, hBookM, hBookFunc, fun β hβ2 hGoodβ => ?_, fun F hFN α₀ hα₀2 hAll => ?_⟩
  · rcases hBookSpec β hβ2 with ⟨_, _, _, hSC⟩ | ⟨_, hEq⟩
    · exact hSC
    · let hPβ := fsIterPoset M book hBookM hBookFunc β (ZFSet.mem_insert_of_mem _ hβ2)
      rw [hEq] at hGoodβ
      exact (b3_not_fsIsPreorder_fBad hPβ.one_mem_P (hPβ.le_refl ∅ hPβ.one_mem_P) hGoodβ.1).elim
  · obtain ⟨α, hα2, hα₀α, hRawα⟩ := hRawHit F hFN α₀ hα₀2
    have hPair : ZFSet.pair α F ∈ rawBook :=
      hRawα ▸ pair_apply_mem (isFunction_of_isFunc hRawFunc) ((dom_eq_of_isFunc hRawFunc).symm ▸
        hα2)
    have hGoodF : GoodRaw α (fsIterLe M book α) F :=
      ⟨hα2, hPair, (hAll α hα2 hα₀α).1, (hAll α hα2 hα₀α).2⟩
    refine ⟨α, hα2, hα₀α, ?_⟩
    rcases hBookSpec α hα2 with hG | ⟨hNo, _⟩
    · exact (isFunction_of_isFunc hRawFunc).2 α _ F hG.2.1 hPair
    · exact (hNo ⟨F, TransitiveModel.trans hNiceM hFN, hGoodF⟩).elim

/-- Helper for `b3_transfer_sigmaCentred_poset`: surjection `πs : ω₁ → poset.P` with `πs(∅) = one`.
-/
private theorem b3_transfer_sc_surj {M : Set ZFSet.{u}} [TransitiveModel M]
    (poset : ForcingPoset M) (hQInj : HasInjectionIn M poset.P (aleph1In M)) :
    ∃ πs ∈ M, ZFSet.IsFunc (aleph1In M) poset.P πs ∧
      apply πs ∅ = poset.one ∧ ∀ p ∈ poset.P, ∃ ξ ∈ aleph1In M, apply πs ξ = p := by
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have h01 : (∅ : ZFSet.{u}) ∈ aleph1In M := omega_subset_aleph1In ZFSet.omega_zero
  obtain ⟨iQ, hiQM, hiQInj⟩ := hQInj
  obtain ⟨ξ₁, hξ₁iQ, _⟩ := hiQInj.1.2 poset.one poset.one_mem_P
  have hξ₁1 : ξ₁ ∈ aleph1In M := (ZFSet.pair_mem_prod.mp (hiQInj.1.1 hξ₁iQ)).2
  let πs := ZFSet.sep (fun z => ∃ ξ ∈ aleph1In M, ∃ p ∈ poset.P, z = ZFSet.pair ξ p ∧
      ((ξ = ∅ ∧ p = poset.one) ∨
       (ξ = ξ₁ ∧ ξ₁ ≠ ∅ ∧ ((∃ q ∈ poset.P, ZFSet.pair q ∅ ∈ iQ ∧ p = q) ∨
                           (¬ (∃ q ∈ poset.P, ZFSet.pair q ∅ ∈ iQ) ∧ p = poset.one))) ∨
       (ξ ≠ ∅ ∧ ξ ≠ ξ₁ ∧ ((∃ q ∈ poset.P, ZFSet.pair q ξ ∈ iQ ∧ p = q) ∨
                          (¬ (∃ q ∈ poset.P, ZFSet.pair q ξ ∈ iQ) ∧ p = poset.one)))))
    (ZFSet.prod (aleph1In M) poset.P)
  have hπsM : πs ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ ξ ∈ ρ 1, ∃ p ∈ ρ 2, ρ 0 = ZFSet.pair ξ p ∧
          ((ξ = ρ 3 ∧ p = ρ 4) ∨
           (ξ = ρ 6 ∧ ρ 6 ≠ ρ 3 ∧ (ZFSet.pair p (ρ 3) ∈ ρ 5 ∨
              (¬ (∃ q ∈ ρ 2, ZFSet.pair q (ρ 3) ∈ ρ 5) ∧ p = ρ 4))) ∨
           (ξ ≠ ρ 3 ∧ ξ ≠ ρ 6 ∧ (ZFSet.pair p ξ ∈ ρ 5 ∨
              (¬ (∃ q ∈ ρ 2, ZFSet.pair q ξ ∈ ρ 5) ∧ p = ρ 4))))) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (((PureDelta0.eq 1 5).and (PureDelta0.eq 0 6)).or
         (((PureDelta0.eq 1 8).and ((PureDelta0.eq 8 5).not.and
            ((PureDelta0.pair_mem 0 5 7).or
             ((PureDelta0.bex 4 (PureDelta0.pair_mem 0 6 8)).not.and (PureDelta0.eq 0 6))))).or
          ((PureDelta0.eq 1 5).not.and ((PureDelta0.eq 1 8).not.and
            ((PureDelta0.pair_mem 0 1 7).or
             ((PureDelta0.bex 4 (PureDelta0.pair_mem 0 2 8)).not.and (PureDelta0.eq 0 6)))))))))
    have hD1 := hRaw.toDefinable1 (M := M) [aleph1In M, poset.P, ∅, poset.one, iQ, ξ₁] (fun z hz =>
      by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl | rfl
      · exact h1M
      · exact poset.P_mem
      · exact TransitiveModel.empty_mem M
      · exact poset.one_mem
      · exact hiQM
      · exact TransitiveModel.trans h1M hξ₁1)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
      refine exists_congr fun ξ => and_congr_right fun _ => exists_congr fun p =>
        and_congr_right fun hp => and_congr_right fun _ => or_congr_right (or_congr
          (and_congr_right fun _ => and_congr_right fun _ => or_congr_left
            ⟨fun h => ⟨p, hp, h, rfl⟩, fun ⟨q, _, hq, hpq⟩ => hpq ▸ hq⟩)
          (and_congr_right fun _ => and_congr_right fun _ => or_congr_left
            ⟨fun h => ⟨p, hp, h, rfl⟩, fun ⟨q, _, hq, hpq⟩ => hpq ▸ hq⟩)))
      (TransitiveModel.prod_mem h1M poset.P_mem)
  have hπsFunc : ZFSet.IsFunc (aleph1In M) poset.P πs := by
    refine ⟨ZFSet.sep_subset, fun ξ hξ1 => ?_⟩
    by_cases h0 : ξ = ∅
    · refine ⟨poset.one, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ1, poset.one_mem_P⟩,
        ξ, hξ1, poset.one, poset.one_mem_P, rfl, Or.inl ⟨h0, rfl⟩⟩, fun p' hp' => ?_⟩
      obtain ⟨_, _, _, _, _, hp, hC⟩ := ZFSet.mem_sep.mp hp'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      rcases hC with ⟨_, rfl⟩ | ⟨h1, h2, _⟩ | ⟨h1, _⟩
      · rfl
      · exact (h2 (h1.symm.trans h0)).elim
      · exact (h1 h0).elim
    · by_cases h1 : ξ = ξ₁
      · by_cases hEx : ∃ q ∈ poset.P, ZFSet.pair q ∅ ∈ iQ
        · obtain ⟨q, hqP, hq0⟩ := hEx
          refine ⟨q, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ1, hqP⟩, ξ, hξ1, q, hqP, rfl,
            Or.inr (Or.inl ⟨h1, h1 ▸ h0, Or.inl ⟨q, hqP, hq0, rfl⟩⟩)⟩, fun p' hp' => ?_⟩
          obtain ⟨_, _, _, _, _, hp, hC⟩ := ZFSet.mem_sep.mp hp'
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
          rcases hC with ⟨h0', _⟩ | ⟨_, _, ⟨q', hq'P, hq'0, rfl⟩ | ⟨hNo, _⟩⟩ | ⟨_, hne, _⟩
          · exact (h0 h0').elim
          · exact hiQInj.2 p' hq'P q hqP ∅ h01 hq'0 hq0
          · exact (hNo ⟨q, hqP, hq0⟩).elim
          · exact (hne h1).elim
        · refine ⟨poset.one, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ1, poset.one_mem_P⟩,
            ξ, hξ1, poset.one, poset.one_mem_P, rfl, Or.inr (Or.inl ⟨h1, h1 ▸ h0, Or.inr ⟨hEx,
              rfl⟩⟩)⟩,
            fun p' hp' => ?_⟩
          obtain ⟨_, _, _, _, _, hp, hC⟩ := ZFSet.mem_sep.mp hp'
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
          rcases hC with ⟨h0', _⟩ | ⟨_, _, ⟨q', hq'P, hq'0, _⟩ | ⟨_, rfl⟩⟩ | ⟨_, hne, _⟩
          · exact (h0 h0').elim
          · exact (hEx ⟨q', hq'P, hq'0⟩).elim
          · rfl
          · exact (hne h1).elim
      · by_cases hEx : ∃ q ∈ poset.P, ZFSet.pair q ξ ∈ iQ
        · obtain ⟨q, hqP, hqξ⟩ := hEx
          refine ⟨q, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ1, hqP⟩, ξ, hξ1, q, hqP, rfl,
            Or.inr (Or.inr ⟨h0, h1, Or.inl ⟨q, hqP, hqξ, rfl⟩⟩)⟩, fun p' hp' => ?_⟩
          obtain ⟨_, _, _, _, _, hp, hC⟩ := ZFSet.mem_sep.mp hp'
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
          rcases hC with ⟨h0', _⟩ | ⟨h1', _⟩ | ⟨_, _, ⟨q', hq'P, hq'ξ, rfl⟩ | ⟨hNo, _⟩⟩
          · exact (h0 h0').elim
          · exact (h1 h1').elim
          · exact hiQInj.2 p' hq'P q hqP ξ hξ1 hq'ξ hqξ
          · exact (hNo ⟨q, hqP, hqξ⟩).elim
        · refine ⟨poset.one, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ1, poset.one_mem_P⟩,
            ξ, hξ1, poset.one, poset.one_mem_P, rfl, Or.inr (Or.inr ⟨h0, h1, Or.inr ⟨hEx, rfl⟩⟩)⟩,
            fun p' hp' => ?_⟩
          obtain ⟨_, _, _, _, _, hp, hC⟩ := ZFSet.mem_sep.mp hp'
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
          rcases hC with ⟨h0', _⟩ | ⟨h1', _⟩ | ⟨_, _, ⟨q', hq'P, hq'ξ, _⟩ | ⟨_, rfl⟩⟩
          · exact (h0 h0').elim
          · exact (h1 h1').elim
          · exact (hEx ⟨q', hq'P, hq'ξ⟩).elim
          · rfl
  have hπs0 : apply πs ∅ = poset.one := apply_eq_of_mem (isFunction_of_isFunc hπsFunc)
    (ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨h01, poset.one_mem_P⟩,
      ∅, h01, poset.one, poset.one_mem_P, rfl, Or.inl ⟨rfl, rfl⟩⟩)
  have hπsSurj : ∀ p ∈ poset.P, ∃ ξ ∈ aleph1In M, apply πs ξ = p := by
    intro p hpP
    by_cases hp1 : p = poset.one
    · exact ⟨∅, h01, hp1 ▸ hπs0⟩
    · obtain ⟨ξ, hpξ, _⟩ := hiQInj.1.2 p hpP
      have hξ1 := (ZFSet.pair_mem_prod.mp (hiQInj.1.1 hpξ)).2
      by_cases hξ0 : ξ = ∅
      · have hξ₁Ne : ξ₁ ≠ ∅ := fun h => hp1 (hiQInj.2 p hpP poset.one poset.one_mem_P ∅ h01
          (hξ0 ▸ hpξ) (h ▸ hξ₁iQ))
        exact ⟨ξ₁, hξ₁1, apply_eq_of_mem (isFunction_of_isFunc hπsFunc)
          (ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ₁1, hpP⟩, ξ₁, hξ₁1, p, hpP, rfl,
            Or.inr (Or.inl ⟨rfl, hξ₁Ne, Or.inl ⟨p, hpP, hξ0 ▸ hpξ, rfl⟩⟩)⟩)⟩
      · have hξNe1 : ξ ≠ ξ₁ := fun h => hp1 (hiQInj.2 p hpP poset.one poset.one_mem_P ξ₁ hξ₁1
          (h ▸ hpξ) hξ₁iQ)
        exact ⟨ξ, hξ1, apply_eq_of_mem (isFunction_of_isFunc hπsFunc)
          (ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ1, hpP⟩, ξ, hξ1, p, hpP, rfl,
            Or.inr (Or.inr ⟨hξ0, hξNe1, Or.inl ⟨p, hpP, hpξ, rfl⟩⟩)⟩)⟩
  exact ⟨πs, hπsM, hπsFunc, hπs0, hπsSurj⟩

/-- Helper for `b3_transfer_sigmaCentred_poset`: pull back `poset.le` along `πs`. -/
private theorem b3_transfer_sc_pullback_le {M : Set ZFSet.{u}} [TransitiveModel M]
    (poset : ForcingPoset M) {πs : ZFSet.{u}} (hπsM : πs ∈ M)
    (hπsFunc : ZFSet.IsFunc (aleph1In M) poset.P πs) :
    ∃ le ∈ M, le ⊆ ZFSet.prod (aleph1In M) (aleph1In M) ∧
      ∀ ξ ∈ aleph1In M, ∀ η ∈ aleph1In M,
        ZFSet.pair ξ η ∈ le ↔ poset.Le (apply πs ξ) (apply πs η) := by
  have h1M : aleph1In M ∈ M := aleph1In_mem
  let le := ZFSet.sep (fun z => ∃ ξ ∈ aleph1In M, ∃ η ∈ aleph1In M, z = ZFSet.pair ξ η ∧
      ∃ p ∈ poset.P, ∃ q ∈ poset.P, ZFSet.pair ξ p ∈ πs ∧ ZFSet.pair η q ∈ πs ∧
        ZFSet.pair p q ∈ poset.le) (ZFSet.prod (aleph1In M) (aleph1In M))
  have hleM : le ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ ξ ∈ ρ 1, ∃ η ∈ ρ 1, ρ 0 = ZFSet.pair ξ η ∧
          ∃ p ∈ ρ 2, ∃ q ∈ ρ 2, ZFSet.pair ξ p ∈ ρ 3 ∧ ZFSet.pair η q ∈ ρ 3 ∧
            ZFSet.pair p q ∈ ρ 4) :=
      PureDelta0.bex 1 (PureDelta0.bex 2 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex 4 (PureDelta0.bex 5 ((PureDelta0.pair_mem 3 1 7).and
          ((PureDelta0.pair_mem 2 0 7).and (PureDelta0.pair_mem 1 0 8)))))))
    have hD1 := hRaw.toDefinable1 (M := M) [aleph1In M, poset.P, πs, poset.le] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl
      · exact h1M
      · exact poset.P_mem
      · exact hπsM
      · exact poset.le_mem)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.prod_mem h1M h1M)
  have hleIff : ∀ ξ ∈ aleph1In M, ∀ η ∈ aleph1In M,
      ZFSet.pair ξ η ∈ le ↔ poset.Le (apply πs ξ) (apply πs η) := by
    intro ξ hξ1 η hη1
    simp only [le, ZFSet.mem_sep, ZFSet.pair_mem_prod]
    constructor
    · rintro ⟨_, _, _, _, _, hp, p, _, q, _, hξp, hηq, hpq⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      rw [apply_eq_of_mem (isFunction_of_isFunc hπsFunc) hξp,
        apply_eq_of_mem (isFunction_of_isFunc hπsFunc) hηq]
      exact hpq
    · intro hLe
      have hξp :=
        pair_apply_mem (isFunction_of_isFunc hπsFunc) ((dom_eq_of_isFunc hπsFunc).symm ▸ hξ1)
      have hηq :=
        pair_apply_mem (isFunction_of_isFunc hπsFunc) ((dom_eq_of_isFunc hπsFunc).symm ▸ hη1)
      exact ⟨⟨hξ1, hη1⟩, ξ, hξ1, η, hη1, rfl, apply πs ξ,
        (ZFSet.pair_mem_prod.mp (hπsFunc.1 hξp)).2,
        apply πs η, (ZFSet.pair_mem_prod.mp (hπsFunc.1 hηq)).2, hξp, hηq, hLe⟩
  exact ⟨le, hleM, ZFSet.sep_subset, hleIff⟩

/-- Transfer any `σ`-centred forcing poset `poset` of size `≤ ℵ₁` and nonempty family `𝒟` of
`≤ ℵ₁`-many dense sets to `(ω₁^M, le, ∅)` with surjection `π : ω₁^M → poset.P`, relation
`E ⊆ ω₁^M × ω₁^M` coding `𝒟`, and `σ`-centred colouring `c ⊆ ω₁^M × ω₁^M`. -/
private theorem b3_transfer_sigmaCentred_poset {M : Set ZFSet.{u}} [TransitiveModel M]
    (poset : ForcingPoset M) (hSC : IsSigmaCentredIn M poset)
    (hQInj : HasInjectionIn M poset.P (aleph1In M))
    {𝒟 D₀ : ZFSet.{u}} (h𝒟M : 𝒟 ∈ M) (hD₀ : D₀ ∈ 𝒟)
    (h𝒟Inj : HasInjectionIn M 𝒟 (aleph1In M))
    (h𝒟Dense : ∀ D ∈ 𝒟, poset.IsDense D) :
    ∃ le π E c : ZFSet.{u},
      le ∈ M ∧ le ⊆ ZFSet.prod (aleph1In M) (aleph1In M) ∧
      (∀ ξ ∈ aleph1In M, ZFSet.pair ξ ξ ∈ le) ∧
      (∀ ξ ∈ aleph1In M, ZFSet.pair ξ ∅ ∈ le) ∧
      (∀ ξ η ζ, ZFSet.pair ξ η ∈ le → ZFSet.pair η ζ ∈ le → ZFSet.pair ξ ζ ∈ le) ∧
      c ∈ M ∧ c ⊆ ZFSet.prod (aleph1In M) (aleph1In M) ∧
      (∀ ξ ∈ aleph1In M, ∃ n ∈ ZFSet.omega, ZFSet.pair ξ n ∈ c) ∧
      (∀ n ∈ ZFSet.omega, ∀ A ∈ b3FinSubsetsIn M (aleph1In M),
        (∀ ξ ∈ A, ZFSet.pair ξ n ∈ c) → ∃ ζ ∈ aleph1In M, ∀ ξ ∈ A, ZFSet.pair ζ ξ ∈ le) ∧
      π ∈ M ∧ ZFSet.IsFunc (aleph1In M) poset.P π ∧ apply π ∅ = poset.one ∧
      (∀ ξ ∈ aleph1In M, ∀ η ∈ aleph1In M,
        ZFSet.pair ξ η ∈ le ↔ poset.Le (apply π ξ) (apply π η)) ∧
      E ∈ M ∧ E ⊆ ZFSet.prod (aleph1In M) (aleph1In M) ∧
      (∀ γ ∈ aleph1In M, ∀ ξ ∈ aleph1In M, ∃ η ∈ aleph1In M,
        ZFSet.pair γ η ∈ E ∧ ZFSet.pair η ξ ∈ le) ∧
      (∀ D ∈ 𝒟, ∃ γ ∈ aleph1In M, ∀ ξ ∈ aleph1In M, ZFSet.pair γ ξ ∈ E → apply π ξ ∈ D) := by
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h01 : (∅ : ZFSet.{u}) ∈ aleph1In M := omega_subset_aleph1In ZFSet.omega_zero
  -- Build surjection `π : ω₁ → poset.P` with `π(∅) = poset.one`!
  obtain ⟨πs, hπsM, hπsFunc, hπs0, hπsSurj⟩ := b3_transfer_sc_surj poset hQInj
  obtain ⟨le, hleM, hleSub, hleIff⟩ := b3_transfer_sc_pullback_le poset hπsM hπsFunc
  -- Pull back `σ`-centredness of `poset` to a colouring `c ⊆ ω₁ × ω₁`!
  obtain ⟨𝒞, h𝒞M, ⟨e𝒞, he𝒞M, he𝒞Inj⟩, hCentred, hCov⟩ := hSC
  let c := ZFSet.sep (fun z => ∃ ξ ∈ aleph1In M, ∃ n ∈ ZFSet.omega, z = ZFSet.pair ξ n ∧
      ∃ p ∈ poset.P, ZFSet.pair ξ p ∈ πs ∧ ∃ C ∈ 𝒞, ZFSet.pair C n ∈ e𝒞 ∧ p ∈ C)
    (ZFSet.prod (aleph1In M) (aleph1In M))
  have hcM : c ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ ξ ∈ ρ 1, ∃ n ∈ ρ 2, ρ 0 = ZFSet.pair ξ n ∧
          ∃ p ∈ ρ 3, ZFSet.pair ξ p ∈ ρ 4 ∧ ∃ C ∈ ρ 5, ZFSet.pair C n ∈ ρ 6 ∧ p ∈ C) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex 5 ((PureDelta0.pair_mem 2 0 7).and
          (PureDelta0.bex 8 ((PureDelta0.pair_mem 0 2 10).and (PureDelta0.mem 1 0)))))))
    have hD1 := hRaw.toDefinable1 (M := M) [aleph1In M, ZFSet.omega, poset.P, πs, 𝒞,
      e𝒞] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl | rfl
      · exact h1M
      · exact hW
      · exact poset.P_mem
      · exact hπsM
      · exact h𝒞M
      · exact he𝒞M)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.prod_mem h1M h1M)
  -- Pull back `𝒟` to `E ⊆ ω₁ × ω₁` using `i𝒟 : 𝒟 ↪ ω₁`!
  obtain ⟨i𝒟, hi𝒟M, hi𝒟Inj⟩ := h𝒟Inj
  let E := ZFSet.sep (fun z => ∃ γ ∈ aleph1In M, ∃ ξ ∈ aleph1In M, z = ZFSet.pair γ ξ ∧
      ∃ p ∈ poset.P, ZFSet.pair ξ p ∈ πs ∧
        ((∃ D ∈ 𝒟, ZFSet.pair D γ ∈ i𝒟 ∧ p ∈ D) ∨
         (¬ (∃ D ∈ 𝒟, ZFSet.pair D γ ∈ i𝒟) ∧ p ∈ D₀)))
    (ZFSet.prod (aleph1In M) (aleph1In M))
  have hEM : E ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ γ ∈ ρ 1, ∃ ξ ∈ ρ 1, ρ 0 = ZFSet.pair γ ξ ∧
          ∃ p ∈ ρ 2, ZFSet.pair ξ p ∈ ρ 3 ∧
            ((∃ D ∈ ρ 4, ZFSet.pair D γ ∈ ρ 5 ∧ p ∈ D) ∨
             (¬ (∃ D ∈ ρ 4, ZFSet.pair D γ ∈ ρ 5) ∧ p ∈ ρ 6))) :=
      PureDelta0.bex 1 (PureDelta0.bex 2 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex 4 ((PureDelta0.pair_mem 1 0 6).and
          ((PureDelta0.bex 7 ((PureDelta0.pair_mem 0 3 9).and (PureDelta0.mem 1 0))).or
           ((PureDelta0.bex 7 (PureDelta0.pair_mem 0 3 9)).not.and (PureDelta0.mem 0 9)))))))
    have hD1 := hRaw.toDefinable1 (M := M) [aleph1In M, poset.P, πs, 𝒟, i𝒟, D₀] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl | rfl
      · exact h1M
      · exact poset.P_mem
      · exact hπsM
      · exact h𝒟M
      · exact hi𝒟M
      · exact TransitiveModel.trans h𝒟M hD₀)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.prod_mem h1M h1M)
  refine ⟨le, πs, E, c, hleM, hleSub,
    fun ξ hξ => (hleIff ξ hξ ξ hξ).mpr (poset.le_refl _ (apply_mem_codomain hπsFunc hξ)),
    fun ξ hξ =>
      (hleIff ξ hξ ∅ h01).mpr (hπs0.symm ▸ poset.le_one _ (apply_mem_codomain hπsFunc hξ)),
    fun ξ η ζ h1 h2 => by
      have hξ := (ZFSet.pair_mem_prod.mp (hleSub h1)).1
      have hη := (ZFSet.pair_mem_prod.mp (hleSub h1)).2
      have hζ := (ZFSet.pair_mem_prod.mp (hleSub h2)).2
      exact (hleIff ξ hξ ζ hζ).mpr (poset.le_trans ((hleIff ξ hξ η hη).mp h1)
        ((hleIff η hη ζ hζ).mp h2)),
    hcM, ZFSet.sep_subset, ?_, ?_, hπsM, hπsFunc, hπs0, hleIff, hEM, ZFSet.sep_subset, ?_, ?_⟩
  · -- Covering of `c`
    intro ξ hξ1
    have hpP := apply_mem_codomain hπsFunc hξ1
    obtain ⟨C, hC𝒞, hpC⟩ := hCov _ hpP
    obtain ⟨n, hCn, _⟩ := he𝒞Inj.1.2 C hC𝒞
    have hnW := (ZFSet.pair_mem_prod.mp (he𝒞Inj.1.1 hCn)).2
    exact ⟨n, hnW, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ1, omega_subset_aleph1In hnW⟩,
      ξ, hξ1, n, hnW, rfl, apply πs ξ, hpP,
      pair_apply_mem (isFunction_of_isFunc hπsFunc) ((dom_eq_of_isFunc hπsFunc).symm ▸ hξ1),
      C, hC𝒞, hCn, hpC⟩⟩
  · -- Centredness of `c`
    intro n hnW A hAGround hAIn
    obtain ⟨hAM, hASub, hAFin⟩ := (mem_b3FinSubsetsIn h1M).mp hAGround
    by_cases hEmpty : A = ∅
    · exact ⟨∅, h01, fun ξ hξ => (ZFSet.notMem_empty _ (hEmpty ▸ hξ)).elim⟩
    · obtain ⟨ξ₀, hξ₀A⟩ : ∃ ξ₀, ξ₀ ∈ A := by
        by_contra hNo; push Not at hNo
        exact hEmpty (ZFSet.ext fun x => ⟨fun hx => (hNo x hx).elim, fun h =>
          (ZFSet.notMem_empty _ h).elim⟩)
      obtain ⟨_, _, _, _, _, hp0, _, _, _, C, hC𝒞, hCn, _⟩ := ZFSet.mem_sep.mp (hAIn ξ₀ hξ₀A)
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp0
      let img := ran (restrict πs A)
      have hImgM : img ∈ M := ran_mem (restrict_mem hπsM hAM)
      have hImgC : img ⊆ C := fun p hp => by
        obtain ⟨ξ, hξp⟩ := mem_ran.mp hp
        obtain ⟨hξpπ, ξ', hξ'A, p', hE⟩ := mem_restrict.mp hξp
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE
        obtain ⟨_, _, _, _, _, hp', p'', _, hξp'', C', hC'𝒞, hC'n,
          hp''C'⟩ := ZFSet.mem_sep.mp (hAIn ξ hξ'A)
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
        have hpEq : p = p'' := (isFunction_of_isFunc hπsFunc).2 ξ p p'' hξpπ hξp''
        exact hpEq ▸ he𝒞Inj.2 C' hC'𝒞 C hC𝒞 n hnW hC'n hCn ▸ hp''C'
      have hImgFin : IsFiniteIn M img := by
        obtain ⟨k, f, hfM, hfBij⟩ := hAFin
        have hSurj : HasSurjectionIn M A img := ⟨restrict πs A, restrict_mem hπsM hAM,
          ⟨fun z hz => by
            obtain ⟨hzπ, ξ, hξA, p, rfl⟩ := mem_restrict.mp hz
            exact ZFSet.pair_mem_prod.mpr ⟨hξA, mem_ran.mpr ⟨ξ, hz⟩⟩,
           fun ξ hξA => let ⟨p, hξp, hu⟩ := hπsFunc.2 ξ (hASub hξA)
            ⟨p, mem_restrict.mpr ⟨hξp, ξ, hξA, p, rfl⟩, fun p' hp' =>
              hu p' (mem_restrict.mp hp').1⟩⟩,
          fun p hp => let ⟨ξ, hξp⟩ := mem_ran.mp hp
            ⟨ξ, (ZFSet.pair_mem_prod.mp (mem_restrict.mp hξp |> fun ⟨_, ξ', hξ'A, _, hE⟩ =>
              ZFSet.pair_mem_prod.mpr ⟨(ZFSet.pair_inj.mp hE).1 ▸ hξ'A, hp⟩)).1, hξp⟩⟩
        have hInj : HasInjectionIn M img (zfNat k) :=
          hasInjectionIn_trans hImgM hAM (TransitiveModel.trans hW (zfNat_mem_omega k))
            (hasInjectionIn_of_hasSurjectionIn hImgM hAM hSurj)
            (let ⟨g, hgM, hgI,
              _⟩ := hasBijectionIn_symm (TransitiveModel.trans hW (zfNat_mem_omega k))
              hAM ⟨f, hfM, hfBij⟩; ⟨g, hgM, hgI⟩)
        exact isFiniteIn_of_hasInjectionIn_zfNat hImgM hInj
      obtain ⟨w, hwP, hwLe⟩ := (hCentred C hC𝒞).2 img hImgM hImgC hImgFin
      obtain ⟨ζ, hζ1, hζw⟩ := hπsSurj w hwP
      refine ⟨ζ, hζ1, fun ξ hξA =>
        (hleIff ζ hζ1 ξ (hASub hξA)).mpr (hζw.symm ▸ hwLe (apply πs ξ) ?_)⟩
      exact mem_ran.mpr ⟨ξ, mem_restrict.mpr ⟨pair_apply_mem (isFunction_of_isFunc hπsFunc)
        ((dom_eq_of_isFunc hπsFunc).symm ▸ hASub hξA), ξ, hξA, apply πs ξ, rfl⟩⟩
  · -- Density of `E`
    intro γ hγ1 ξ hξ1
    have hpP := apply_mem_codomain hπsFunc hξ1
    by_cases hEx : ∃ D ∈ 𝒟, ZFSet.pair D γ ∈ i𝒟
    · obtain ⟨D, hD𝒟, hDγ⟩ := hEx
      obtain ⟨q, hqD, hqp⟩ := h𝒟Dense D hD𝒟 (apply πs ξ) hpP
      have hqP : q ∈ poset.P := (ZFSet.pair_mem_prod.mp (poset.le_subset hqp)).1
      obtain ⟨η, hη1, hηq⟩ := hπsSurj q hqP
      refine ⟨η, hη1, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hγ1, hη1⟩, γ, hγ1, η, hη1, rfl,
        q, hqP, hηq ▸ pair_apply_mem (isFunction_of_isFunc hπsFunc)
          ((dom_eq_of_isFunc hπsFunc).symm ▸ hη1),
        Or.inl ⟨D, hD𝒟, hDγ, hqD⟩⟩, (hleIff η hη1 ξ hξ1).mpr (hηq.symm ▸ hqp)⟩
    · obtain ⟨q, hqD₀, hqp⟩ := h𝒟Dense D₀ hD₀ (apply πs ξ) hpP
      have hqP : q ∈ poset.P := (ZFSet.pair_mem_prod.mp (poset.le_subset hqp)).1
      obtain ⟨η, hη1, hηq⟩ := hπsSurj q hqP
      refine ⟨η, hη1, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hγ1, hη1⟩, γ, hγ1, η, hη1, rfl,
        q, hqP, hηq ▸ pair_apply_mem (isFunction_of_isFunc hπsFunc)
          ((dom_eq_of_isFunc hπsFunc).symm ▸ hη1),
        Or.inr ⟨hEx, hqD₀⟩⟩, (hleIff η hη1 ξ hξ1).mpr (hηq.symm ▸ hqp)⟩
  · -- Coverage of `𝒟` by `E`
    intro D hD𝒟
    obtain ⟨γ, hDγ, _⟩ := hi𝒟Inj.1.2 D hD𝒟
    have hγ1 := (ZFSet.pair_mem_prod.mp (hi𝒟Inj.1.1 hDγ)).2
    refine ⟨γ, hγ1, fun ξ hξ1 hγξ => ?_⟩
    obtain ⟨_, _, _, _, _, hp, p, _, hξp, ⟨D', hD'𝒟, hD'γ, hpD'⟩ | ⟨hNo, _⟩⟩ := ZFSet.mem_sep.mp hγξ
    · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      rw [apply_eq_of_mem (isFunction_of_isFunc hπsFunc) hξp]
      exact hi𝒟Inj.2 D' hD'𝒟 D hD𝒟 γ hγ1 hD'γ hDγ ▸ hpD'
    · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      exact (hNo ⟨D, hD𝒟, hDγ⟩).elim

/-- Helper for `b3_fsIter_conditioned_sigmaCentred`: form `F'(z) = F_le(z) ∪ Anot`. -/
private theorem b3_fsIter_cond_sc_fprime {M : Set ZFSet.{u}} [TransitiveModel M]
    {book F_le α₃ Anot : ZFSet.{u}} (hBookM : book ∈ M)
    (hBookFunc : ZFSet.IsFunc (aleph2In M) (fsNicePreorders M) book)
    (hFN : F_le ∈ fsNicePreorders M) (hα₃2 : α₃ ∈ aleph2In M)
    (hAnotM : Anot ∈ M) (hAnotCnt : IsCountableIn M Anot)
    (hAnotSubP : Anot ⊆ (fsIterPoset M book hBookM hBookFunc α₃
      (ZFSet.mem_insert_of_mem _ hα₃2)).P) :
    ∃ F' ∈ fsNicePreorders M,
      ∀ z ∈ ZFSet.prod (aleph1In M) (aleph1In M), apply F' z = apply F_le z ∪ Anot := by
  let hω2Ins : aleph2In M ∈ insert (aleph2In M) (aleph2In M) := ZFSet.mem_insert _ _
  let h3Ins : α₃ ∈ insert (aleph2In M) (aleph2In M) := ZFSet.mem_insert_of_mem _ hα₃2
  let P₂ := fsIterPoset M book hBookM hBookFunc (aleph2In M) hω2Ins
  let P₃ := fsIterPoset M book hBookM hBookFunc α₃ h3Ins
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have h2M : aleph2In M ∈ M := aleph2In_mem
  have hα₃M : α₃ ∈ M := TransitiveModel.trans h2M hα₃2
  have hα₃Sub : α₃ ⊆ aleph2In M := isOrdinal_aleph2In.isTransitive _ hα₃2
  have hFM : F_le ∈ M := TransitiveModel.trans fsNicePreorders_mem hFN
  have hFFunc := ((TransitiveModel.mem_funsIn (TransitiveModel.prod_mem h1M h1M)
    (cntSubsetsIn_mem P₂.P_mem)).mp hFN).2
  let F' := ZFSet.sep (fun pr => ∃ z ∈ ZFSet.prod (aleph1In M) (aleph1In M),
      ∃ T ∈ cntSubsetsIn M P₂.P, pr = ZFSet.pair z T ∧
      ∃ S ∈ ran F_le, ZFSet.pair z S ∈ F_le ∧
        (∀ t ∈ T, t ∈ S ∨ t ∈ Anot) ∧ (∀ t ∈ S, t ∈ T) ∧ (∀ t ∈ Anot, t ∈ T))
    (ZFSet.prod (ZFSet.prod (aleph1In M) (aleph1In M))
      (cntSubsetsIn M P₂.P))
  have hF'M : F' ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ z ∈ ρ 1, ∃ T ∈ ρ 2, ρ 0 = ZFSet.pair z T ∧
          ∃ S ∈ ran (ρ 3), ZFSet.pair z S ∈ ρ 3 ∧
            (∀ t ∈ T, t ∈ S ∨ t ∈ ρ 4) ∧ (∀ t ∈ S, t ∈ T) ∧ (∀ t ∈ ρ 4, t ∈ T)) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex_ran 5 ((PureDelta0.pair_mem 2 0 6).and
          ((PureDelta0.ball 1 ((PureDelta0.mem 0 1).or (PureDelta0.mem 0 8))).and
           ((PureDelta0.ball 0 (PureDelta0.mem 0 2)).and
            (PureDelta0.ball 7 (PureDelta0.mem 0 2))))))))
    have hD1 := hRaw.toDefinable1 (M := M)
      [ZFSet.prod (aleph1In M) (aleph1In M), cntSubsetsIn M P₂.P, F_le, Anot]
      (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl
        · exact TransitiveModel.prod_mem h1M h1M
        · exact cntSubsetsIn_mem P₂.P_mem
        · exact hFM
        · exact hAnotM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.prod_mem (TransitiveModel.prod_mem h1M h1M) (cntSubsetsIn_mem P₂.P_mem))
  have hF'Func : ZFSet.IsFunc (ZFSet.prod (aleph1In M) (aleph1In M))
      (cntSubsetsIn M P₂.P) F' := by
    refine ⟨ZFSet.sep_subset, fun z hz => ?_⟩
    have hFapp := pair_apply_mem (isFunction_of_isFunc hFFunc) ((dom_eq_of_isFunc hFFunc).symm ▸ hz)
    obtain ⟨hSM, hSSub, hSCnt⟩ := (mem_cntSubsetsIn P₂.P_mem).mp
      (ZFSet.pair_mem_prod.mp (hFFunc.1 hFapp)).2
    have hTCnt : apply F_le z ∪ Anot ∈ cntSubsetsIn M P₂.P :=
      (mem_cntSubsetsIn P₂.P_mem).mpr ⟨TransitiveModel.union_mem hSM hAnotM, fun t ht =>
        (ZFSet.mem_union.mp ht).elim (fun h => hSSub h)
          (fun h => fsDomain_mono hα₃M h2M hα₃Sub (hAnotSubP h)),
        isCountableIn_union hSM hAnotM hSCnt hAnotCnt⟩
    refine ⟨apply F_le z ∪ Anot, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hz, hTCnt⟩, z, hz,
      _, hTCnt, rfl, apply F_le z, mem_ran.mpr ⟨_, hFapp⟩, hFapp, fun t ht => ZFSet.mem_union.mp ht,
      fun t ht => ZFSet.mem_union.mpr (Or.inl ht), fun t ht => ZFSet.mem_union.mpr (Or.inr ht)⟩,
      fun T' hT' => ?_⟩
    obtain ⟨_, _, _, _, _, hp, S', _, hFS', h1, h2, h3⟩ := ZFSet.mem_sep.mp hT'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    have hSEq : S' = apply F_le z := (isFunction_of_isFunc hFFunc).2 z S' _ hFS' hFapp
    subst hSEq
    exact ZFSet.ext fun t => ⟨fun ht => ZFSet.mem_union.mpr (h1 t ht),
      fun ht => (ZFSet.mem_union.mp ht).elim (h2 t) (h3 t)⟩
  have hF'N : F' ∈ fsNicePreorders M :=
    (TransitiveModel.mem_funsIn (TransitiveModel.prod_mem h1M h1M)
      (cntSubsetsIn_mem P₂.P_mem)).mpr ⟨hF'M, hF'Func⟩
  have hF'App : ∀ z ∈ ZFSet.prod (aleph1In M) (aleph1In M),
      apply F' z = apply F_le z ∪ Anot := fun z hz => by
    have hFapp := pair_apply_mem (isFunction_of_isFunc hFFunc) ((dom_eq_of_isFunc hFFunc).symm ▸ hz)
    obtain ⟨hSM, hSSub, hSCnt⟩ := (mem_cntSubsetsIn P₂.P_mem).mp
      (ZFSet.pair_mem_prod.mp (hFFunc.1 hFapp)).2
    have hTCnt : apply F_le z ∪ Anot ∈ cntSubsetsIn M P₂.P :=
      (mem_cntSubsetsIn P₂.P_mem).mpr ⟨TransitiveModel.union_mem hSM hAnotM, fun t ht =>
        (ZFSet.mem_union.mp ht).elim (fun h => hSSub h)
          (fun h => fsDomain_mono hα₃M h2M hα₃Sub (hAnotSubP h)),
        isCountableIn_union hSM hAnotM hSCnt hAnotCnt⟩
    exact apply_eq_of_mem (isFunction_of_isFunc hF'Func)
      (ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hz, hTCnt⟩, z, hz, _, hTCnt, rfl,
        apply F_le z, mem_ran.mpr ⟨_, hFapp⟩, hFapp, fun t ht => ZFSet.mem_union.mp ht,
        fun t ht => ZFSet.mem_union.mpr (Or.inl ht), fun t ht => ZFSet.mem_union.mpr (Or.inr ht)⟩)
  exact ⟨F', hF'N, hF'App⟩

/-- Helper for `b3_fsIter_conditioned_sigmaCentred`: `fsStagePoset` for `F'` is `σ`-centred in every
`M[K]`. -/
private theorem b3_fsIter_cond_sc_all (M : CTM.{u}) {book F_le h_c α₂ α₃ p₁ F' α : ZFSet.{u}}
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
    (hhN : h_c ∈ fsNicePreorders M.carrier)
    (hα₂2 : α₂ ∈ aleph2In M.carrier) (hα₃2 : α₃ ∈ aleph2In M.carrier) (h23 : α₂ ⊆ α₃)
    (hSuppF : ∀ z ∈ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier),
      ∀ t ∈ apply F_le z, t ∈ fsDomain M.carrier α₂)
    (hSuppH : ∀ z ∈ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier),
      ∀ t ∈ apply h_c z, t ∈ fsDomain M.carrier α₂)
    (hp₁ : p₁ ∈ fsDomain M.carrier α₃)
    (hp₁Forces : ∀ (H : Set ZFSet.{u}),
      IsGeneric (fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier)
        (ZFSet.mem_insert _ _)) H → p₁ ∈ H →
      let RH := fsEvalRel M.carrier F_le (genericSet (fsIterPoset M.carrier book hBookM hBookFunc
        (aleph2In M.carrier) (ZFSet.mem_insert _ _)) H)
      let cH := fsEvalRel M.carrier h_c (genericSet (fsIterPoset M.carrier book hBookM hBookFunc
        (aleph2In M.carrier) (ZFSet.mem_insert _ _)) H)
      (∀ ξ ∈ aleph1In M.carrier, ZFSet.pair ξ ξ ∈ RH) ∧
      (∀ ξ ∈ aleph1In M.carrier, ZFSet.pair ξ ∅ ∈ RH) ∧
      (∀ ξ η ζ, ZFSet.pair ξ η ∈ RH → ZFSet.pair η ζ ∈ RH → ZFSet.pair ξ ζ ∈ RH) ∧
      (∀ ξ ∈ aleph1In M.carrier, ∃ n ∈ ZFSet.omega, ZFSet.pair ξ n ∈ cH) ∧
      (∀ n ∈ ZFSet.omega, ∀ A ∈ b3FinSubsetsIn M.carrier (aleph1In M.carrier),
        (∀ ξ ∈ A, ZFSet.pair ξ n ∈ cH) → ∃ ζ ∈ aleph1In M.carrier, ∀ ξ ∈ A, ZFSet.pair ζ ξ ∈ RH))
    (hF'N : F' ∈ fsNicePreorders M.carrier)
    (hα2 : α ∈ aleph2In M.carrier) (h3α : α₃ ⊆ α)
    (hPre : FSIsPreorder M.carrier α (fsIterLe M.carrier book α) F')
    (hDich : ∀ (K : Set ZFSet.{u}),
      IsGeneric (fsIterPoset M.carrier book hBookM hBookFunc α (ZFSet.mem_insert_of_mem _ hα2)) K →
      (p₁ ∈ K → fsEvalRel M.carrier F'
          (genericSet (fsIterPoset M.carrier book hBookM hBookFunc α
            (ZFSet.mem_insert_of_mem _ hα2)) K) =
        fsEvalRel M.carrier F_le
          (genericSet (fsIterPoset M.carrier book hBookM hBookFunc α
            (ZFSet.mem_insert_of_mem _ hα2)) K)) ∧
      (p₁ ∉ K → fsEvalRel M.carrier F'
          (genericSet (fsIterPoset M.carrier book hBookM hBookFunc α
            (ZFSet.mem_insert_of_mem _ hα2)) K) =
        ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier))) :
    ∀ (K : Set ZFSet.{u})
      (hK : IsGeneric (fsIterPoset M.carrier book hBookM hBookFunc α
        (ZFSet.mem_insert_of_mem _ hα2)) K),
      @IsSigmaCentredIn (M.extend _ hK).carrier (M.extend _ hK).model
        (fsStagePoset M hBookM hBookFunc (ZFSet.mem_insert_of_mem _ hα2) hF'N hPre hK) := by
  have : TransitiveModel M.carrier := M.model
  let hω2Ins : aleph2In M.carrier ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
    ZFSet.mem_insert _ _
  let hαIns := ZFSet.mem_insert_of_mem (aleph2In M.carrier) hα2
  let P₂ := fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier) hω2Ins
  let Pα := fsIterPoset M.carrier book hBookM hBookFunc α hαIns
  have h1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have h2M : aleph2In M.carrier ∈ M.carrier := aleph2In_mem
  have hW : ZFSet.omega.{u} ∈ M.carrier := TransitiveModel.omega_mem
  have h01 : (∅ : ZFSet.{u}) ∈ aleph1In M.carrier := omega_subset_aleph1In ZFSet.omega_zero
  have hα₂M : α₂ ∈ M.carrier := TransitiveModel.trans h2M hα₂2
  have hα₃M : α₃ ∈ M.carrier := TransitiveModel.trans h2M hα₃2
  have hα₃Sub : α₃ ⊆ aleph2In M.carrier := isOrdinal_aleph2In.isTransitive _ hα₃2
  have hαM : α ∈ M.carrier := TransitiveModel.trans h2M hα2
  have hαSub : α ⊆ aleph2In M.carrier := isOrdinal_aleph2In.isTransitive _ hα2
  intro K hK
  let MK := (M.extend Pα hK).carrier
  have : TransitiveModel MK := (M.extend Pα hK).model
  have : TransitiveModel (genericExtension M.carrier Pα.P K) := (M.extend Pα hK).model
  have hSubK := subset_genericExtension Pα hK.one_mem
  by_cases hp₁K : p₁ ∈ K
  · have hp₁Pα : p₁ ∈ fsDomain M.carrier α := fsDomain_mono hα₃M hαM h3α hp₁
    obtain ⟨K', hK', hp₁K', hInter⟩ := fsIter_generic_extend M hBookM hBookFunc hω2Ins hαIns
      hαSub hK (fsDomain_mono hα₃M h2M hα₃Sub hp₁)
      (by rw [restrict_eq_self_of_mem_fsDomain hαM hp₁Pα]; exact hp₁K)
    have hRelEq : fsEvalRel M.carrier F' (genericSet Pα K) =
        fsEvalRel M.carrier F_le (genericSet P₂ K') := by
      rw [(hDich K hK).1 hp₁K]
      ext z; simp only [fsEvalRel, ZFSet.mem_sep]
      refine and_congr_right fun hz => exists_congr fun t => and_congr_right fun ht => ?_
      rw [mem_genericSet hK.toIsFilter.subset, mem_genericSet hK'.toIsFilter.subset]
      have htPα : t ∈ fsDomain M.carrier α :=
        fsDomain_mono hα₂M hαM (fun γ hγ => h3α (h23 hγ)) (hSuppF z hz t ht)
      exact ⟨fun h => (hInter ▸ h).1, fun h => by rw [← hInter]; exact ⟨h, htPα⟩⟩
    have hcEq : fsEvalRel M.carrier h_c (genericSet Pα K) =
        fsEvalRel M.carrier h_c (genericSet P₂ K') := by
      ext z; simp only [fsEvalRel, ZFSet.mem_sep]
      refine and_congr_right fun hz => exists_congr fun t => and_congr_right fun ht => ?_
      rw [mem_genericSet hK.toIsFilter.subset, mem_genericSet hK'.toIsFilter.subset]
      have htPα : t ∈ fsDomain M.carrier α :=
        fsDomain_mono hα₂M hαM (fun γ hγ => h3α (h23 hγ)) (hSuppH z hz t ht)
      exact ⟨fun h => (hInter ▸ h).1, fun h => by rw [← hInter]; exact ⟨h, htPα⟩⟩
    let cK := fsEvalRel M.carrier h_c (genericSet Pα K)
    have hcKMK : cK ∈ MK := fsEvalRel_mem_ext hSubK hhN
      (genericSet_mem_genericExtension Pα hK.toIsFilter)
    let PW1 := TransitiveModel.powersetIn MK (aleph1In M.carrier)
    have hPW1MK : PW1 ∈ MK := TransitiveModel.powersetIn_mem (hSubK h1M)
    let gC := ZFSet.sep (fun z => ∃ n ∈ ZFSet.omega, ∃ C ∈ PW1, z = ZFSet.pair n C ∧
        (∀ ξ ∈ C, ZFSet.pair ξ n ∈ cK) ∧ ∀ ξ ∈ aleph1In M.carrier, ZFSet.pair ξ n ∈ cK → ξ ∈ C)
      (ZFSet.prod ZFSet.omega PW1)
    have hgCMK : gC ∈ MK := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ n ∈ ρ 1, ∃ C ∈ ρ 2, ρ 0 = ZFSet.pair n C ∧
            (∀ ξ ∈ C, ZFSet.pair ξ n ∈ ρ 3) ∧ ∀ ξ ∈ ρ 4, ZFSet.pair ξ n ∈ ρ 3 → ξ ∈ C) :=
        PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
          ((PureDelta0.ball 0 (PureDelta0.pair_mem 0 2 6)).and
           (PureDelta0.ball 6 ((PureDelta0.pair_mem 0 2 6).imp (PureDelta0.mem 0 1))))))
      have hD1 := hRaw.toDefinable1 (M := MK) [ZFSet.omega, PW1, cK, aleph1In M.carrier]
        (fun z hz => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl | rfl | rfl
          · exact hSubK hW
          · exact hPW1MK
          · exact hcKMK
          · exact hSubK h1M)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
        (TransitiveModel.prod_mem (hSubK hW) hPW1MK)
    let 𝒞 := ran gC
    have h𝒞MK : 𝒞 ∈ MK := ran_mem hgCMK
    have hgCFunc : ZFSet.IsFunc ZFSet.omega 𝒞 gC :=
      ⟨fun z hz => by
        obtain ⟨n, hn, C, _, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.sep_subset hz)
        exact ZFSet.pair_mem_prod.mpr ⟨hn, mem_ran.mpr ⟨n, hz⟩⟩,
       fun n hnW => by
        let Cn := ZFSet.sep (fun ξ => ZFSet.pair ξ n ∈ cK) (aleph1In M.carrier)
        have hCnMK : Cn ∈ MK := by
          have hD1 := (PureDelta0.pair_mem 0 1 2).toDefinable1 (M := MK) [n, cK] (fun z hz => by
            simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
            rcases hz with rfl | rfl
            · exact hSubK (TransitiveModel.trans hW hnW)
            · exact hcKMK)
          exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
            simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
              List.getD_cons_succ]) (hSubK h1M)
        have hCnIn : Cn ∈ PW1 := (TransitiveModel.mem_powersetIn (hSubK h1M)).mpr
          ⟨hCnMK, ZFSet.sep_subset⟩
        refine ⟨Cn, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hnW, hCnIn⟩, n, hnW, Cn, hCnIn, rfl,
          fun ξ hξ => (ZFSet.mem_sep.mp hξ).2, fun ξ hξ h => ZFSet.mem_sep.mpr ⟨hξ, h⟩⟩,
          fun C' hC' => ?_⟩
        obtain ⟨_, _, _, _, hC'In, hp, h1, h2⟩ := ZFSet.mem_sep.mp hC'
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
        have hC'Sub := ((TransitiveModel.mem_powersetIn (hSubK h1M)).mp hC'In).2
        exact ZFSet.ext fun ξ => ⟨fun h => ZFSet.mem_sep.mpr ⟨hC'Sub h, h1 ξ h⟩,
          fun h => let ⟨a, b⟩ := ZFSet.mem_sep.mp h; h2 ξ a b⟩⟩
    have h𝒞Cnt : IsCountableIn MK 𝒞 :=
      hasInjectionIn_of_hasSurjectionIn h𝒞MK (hSubK hW)
        ⟨gC, hgCMK, hgCFunc, fun C hC => let ⟨n, hnC⟩ := mem_ran.mp hC
          ⟨n, (ZFSet.pair_mem_prod.mp (hgCFunc.1 hnC)).1, hnC⟩⟩
    refine ⟨𝒞, h𝒞MK, h𝒞Cnt, fun C hC => ?_, fun ξ hξ1 => ?_⟩
    · obtain ⟨n, hnC⟩ := mem_ran.mp hC
      obtain ⟨_, _, hnW, _, hCIn, hp, hC1, _⟩ := ZFSet.mem_sep.mp hnC
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      have hCSub : C ⊆ aleph1In M.carrier :=
        ((TransitiveModel.mem_powersetIn (hSubK h1M)).mp hCIn).2
      refine ⟨hCSub, fun A hAMK hAC hAFin => ?_⟩
      have hAGround : A ∈ b3FinSubsetsIn M.carrier (aleph1In M.carrier) :=
        b3_finSubset_mem_ground (M := M.carrier) (N := MK) h1M hAMK (fun ξ hξ =>
          hCSub (hAC hξ)) hAFin
      obtain ⟨ζ, hζ1, hζLe⟩ := (hp₁Forces K' hK' hp₁K').2.2.2.2 n hnW A hAGround
        (fun ξ hξA => hcEq ▸ hC1 ξ (hAC hξA))
      exact ⟨ζ, hζ1, fun ξ hξA => by
        change ZFSet.pair ζ ξ ∈ fsEvalRel M.carrier F' (genericSet Pα K)
        rw [hRelEq]; exact hζLe ξ hξA⟩
    · obtain ⟨n, hnW, hξn⟩ := (hp₁Forces K' hK' hp₁K').2.2.2.1 ξ hξ1
      obtain ⟨C, hnC, _⟩ := hgCFunc.2 n hnW
      obtain ⟨_, _, _, _, _, hp, _, hC2⟩ := ZFSet.mem_sep.mp hnC
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      rw [← hcEq] at hξn
      exact ⟨C, mem_ran.mpr ⟨n, hnC⟩, hC2 ξ hξ1 hξn⟩
  · -- Outside `p₁`: `fsStagePoset` is the indiscrete preorder `ω₁ × ω₁`, trivially 1-centred!
    have hFull := (hDich K hK).2 hp₁K
    refine ⟨{aleph1In M.carrier}, TransitiveModel.singleton_mem (hSubK h1M),
      isCountableIn_of_isFiniteIn (TransitiveModel.singleton_mem (hSubK h1M))
        (isFiniteIn_insert (hSubK h1M) (TransitiveModel.empty_mem MK) isFiniteIn_empty),
      fun C hC => ?_, fun ξ hξ => ⟨aleph1In M.carrier, ZFSet.mem_singleton.mpr rfl, hξ⟩⟩
    rw [ZFSet.mem_singleton.mp hC]
    refine ⟨fun _ h => h, fun A _ hASub _ => ⟨∅, h01, fun ξ hξA => ?_⟩⟩
    change ZFSet.pair ∅ ξ ∈ fsEvalRel M.carrier F' (genericSet Pα K)
    rw [hFull]; exact ZFSet.pair_mem_prod.mpr ⟨h01, hASub hξA⟩

/-- Conditioning a nice preorder `F_le` (with `σ`-centred colouring `h_c`, both supported below
`α₂ ⊆ α₃`) on `p₁ ∈ fsDomain M α₃` yields `F' ∈ fsNicePreorders M` such that at every stage
`α ∈ ω₂^M` with `α₃ ⊆ α`, `FSIsPreorder`, `b3FSIsSigmaCentred`, and `FSStageGood` all hold, and
whenever `p₁ ∈ K`, `fsEvalRel F' K = fsEvalRel F_le K`. -/
private theorem b3_fsIter_conditioned_sigmaCentred
    (M : CTM.{u}) {book F_le h_c α₂ α₃ p₁ : ZFSet.{u}}
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
    (hFN : F_le ∈ fsNicePreorders M.carrier) (hhN : h_c ∈ fsNicePreorders M.carrier)
    (hα₂2 : α₂ ∈ aleph2In M.carrier) (hα₃2 : α₃ ∈ aleph2In M.carrier) (h23 : α₂ ⊆ α₃)
    (hSuppF : ∀ z ∈ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier),
      ∀ t ∈ apply F_le z, t ∈ fsDomain M.carrier α₂)
    (hSuppH : ∀ z ∈ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier),
      ∀ t ∈ apply h_c z, t ∈ fsDomain M.carrier α₂)
    (hp₁ : p₁ ∈ fsDomain M.carrier α₃)
    (hp₁Forces : ∀ (H : Set ZFSet.{u}),
      IsGeneric (fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier)
        (ZFSet.mem_insert _ _)) H → p₁ ∈ H →
      let RH := fsEvalRel M.carrier F_le (genericSet (fsIterPoset M.carrier book hBookM hBookFunc
        (aleph2In M.carrier) (ZFSet.mem_insert _ _)) H)
      let cH := fsEvalRel M.carrier h_c (genericSet (fsIterPoset M.carrier book hBookM hBookFunc
        (aleph2In M.carrier) (ZFSet.mem_insert _ _)) H)
      (∀ ξ ∈ aleph1In M.carrier, ZFSet.pair ξ ξ ∈ RH) ∧
      (∀ ξ ∈ aleph1In M.carrier, ZFSet.pair ξ ∅ ∈ RH) ∧
      (∀ ξ η ζ, ZFSet.pair ξ η ∈ RH → ZFSet.pair η ζ ∈ RH → ZFSet.pair ξ ζ ∈ RH) ∧
      (∀ ξ ∈ aleph1In M.carrier, ∃ n ∈ ZFSet.omega, ZFSet.pair ξ n ∈ cH) ∧
      (∀ n ∈ ZFSet.omega, ∀ A ∈ b3FinSubsetsIn M.carrier (aleph1In M.carrier),
        (∀ ξ ∈ A, ZFSet.pair ξ n ∈ cH) → ∃ ζ ∈ aleph1In M.carrier, ∀ ξ ∈ A, ZFSet.pair ζ ξ ∈ RH)) :
    ∃ F' ∈ fsNicePreorders M.carrier,
      ∀ (α : ZFSet.{u}) (hα2 : α ∈ aleph2In M.carrier), α₃ ⊆ α →
        FSIsPreorder M.carrier α (fsIterLe M.carrier book α) F' ∧
        b3FSIsSigmaCentred M.carrier α (fsIterLe M.carrier book α) F' ∧
        FSStageGood M.carrier α (fsIterLe M.carrier book α) F' ∧
        ∀ (K : Set ZFSet.{u}),
          IsGeneric (fsIterPoset M.carrier book hBookM hBookFunc α
            (ZFSet.mem_insert_of_mem _ hα2)) K → p₁ ∈ K →
          fsEvalRel M.carrier F' (genericSet (fsIterPoset M.carrier book hBookM hBookFunc α
            (ZFSet.mem_insert_of_mem _ hα2)) K) =
          fsEvalRel M.carrier F_le (genericSet (fsIterPoset M.carrier book hBookM hBookFunc α
            (ZFSet.mem_insert_of_mem _ hα2)) K) := by
  have : TransitiveModel M.carrier := M.model
  let hω2Ins : aleph2In M.carrier ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
    ZFSet.mem_insert _ _
  let h3Ins : α₃ ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
    ZFSet.mem_insert_of_mem _ hα₃2
  let P₂ := fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier) hω2Ins
  let P₃ := fsIterPoset M.carrier book hBookM hBookFunc α₃ h3Ins
  have h1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have h2M : aleph2In M.carrier ∈ M.carrier := aleph2In_mem
  have hW : ZFSet.omega.{u} ∈ M.carrier := TransitiveModel.omega_mem
  have h01 : (∅ : ZFSet.{u}) ∈ aleph1In M.carrier := omega_subset_aleph1In ZFSet.omega_zero
  have hα₂M : α₂ ∈ M.carrier := TransitiveModel.trans h2M hα₂2
  have hα₃M : α₃ ∈ M.carrier := TransitiveModel.trans h2M hα₃2
  have hα₃Sub : α₃ ⊆ aleph2In M.carrier := isOrdinal_aleph2In.isTransitive _ hα₃2
  have hp₁M : p₁ ∈ M.carrier := TransitiveModel.trans P₃.P_mem hp₁
  have hCCC₃ : HasCCC M.carrier P₃ := fsIter_hasCCC M hBookM hBookFunc α₃ h3Ins
  -- Maximal antichain `Anot ⊆ Snot = { q ∈ P₃ | q ⊥ p₁ }`!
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
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ,
        ForcingPoset.Le]) P₃.P_mem
  obtain ⟨Anot, hAnotIn, hAnotSub, hAnotMax⟩ :=
    exists_max_antichain_in_subset P₃ hSnotM ZFSet.sep_subset
  obtain ⟨hAnotM, hAnotA⟩ := (mem_antichainsIn P₃).mp hAnotIn
  have hAnotCnt : IsCountableIn M.carrier Anot := hCCC₃ Anot hAnotM hAnotA
  -- Define `F'(z) := F_le(z) ∪ Anot`!
  obtain ⟨F', hF'N,
    hF'App⟩ := b3_fsIter_cond_sc_fprime hBookM hBookFunc hFN hα₃2 hAnotM hAnotCnt hAnotA.1
  -- Dichotomy for any stage `α ≥ α₃` and generic `K` on `P_α`!
  have hDich : ∀ (α : ZFSet.{u}) (hα2 : α ∈ aleph2In M.carrier) (_ : α₃ ⊆ α) (K : Set ZFSet.{u})
      (hK : IsGeneric (fsIterPoset M.carrier book hBookM hBookFunc α
        (ZFSet.mem_insert_of_mem _ hα2)) K),
      (p₁ ∈ K → fsEvalRel M.carrier F'
          (genericSet (fsIterPoset M.carrier book hBookM hBookFunc α
            (ZFSet.mem_insert_of_mem _ hα2)) K) =
        fsEvalRel M.carrier F_le
          (genericSet (fsIterPoset M.carrier book hBookM hBookFunc α
            (ZFSet.mem_insert_of_mem _ hα2)) K)) ∧
      (p₁ ∉ K → fsEvalRel M.carrier F'
          (genericSet (fsIterPoset M.carrier book hBookM hBookFunc α
            (ZFSet.mem_insert_of_mem _ hα2)) K) =
        ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier)) := by
    intro α hα2 h3α K hK
    let hαIns := ZFSet.mem_insert_of_mem (aleph2In M.carrier) hα2
    have hK₃ : IsGeneric P₃ { p | p ∈ K ∧ p ∈ fsDomain M.carrier α₃ } :=
      fsIter_generic_restrict hBookM hBookFunc hαIns h3Ins h3α hK
    constructor
    · intro hp₁K
      have hNoAnot : ∀ s ∈ Anot, s ∉ K := fun s hsAnot hsK => by
        obtain ⟨u, huK₃, hus, hup₁⟩ := hK₃.toIsFilter.directed ⟨hsK, hAnotA.1 hsAnot⟩ ⟨hp₁K, hp₁⟩
        exact (ZFSet.mem_sep.mp (hAnotSub hsAnot)).2 u (hK₃.toIsFilter.subset huK₃) ⟨hus, hup₁⟩
      ext z; simp only [fsEvalRel, ZFSet.mem_sep]
      refine and_congr_right fun hz => ?_
      rw [hF'App z hz]
      exact ⟨fun ⟨t, ht, htG⟩ => (ZFSet.mem_union.mp ht).elim (fun h => ⟨t, h, htG⟩)
          (fun h => (hNoAnot t h ((mem_genericSet hK.toIsFilter.subset).mp htG)).elim),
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
          simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
            List.getD_cons_succ,
            ForcingPoset.Le]) P₃.P_mem
      have hDdecDense : P₃.IsDense Ddec := fun w hw => by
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
  refine ⟨F', hF'N, fun α hα2 h3α => ?_⟩
  let hαIns := ZFSet.mem_insert_of_mem (aleph2In M.carrier) hα2
  let Pα := fsIterPoset M.carrier book hBookM hBookFunc α hαIns
  have hαM : α ∈ M.carrier := TransitiveModel.trans h2M hα2
  have hαSub : α ⊆ aleph2In M.carrier := isOrdinal_aleph2In.isTransitive _ hα2
  have hCCCα : HasCCC M.carrier Pα := fsIter_hasCCC M hBookM hBookFunc α hαIns
  have hPre : FSIsPreorder M.carrier α (fsIterLe M.carrier book α) F' := by
    rw [fsIter_isPreorder_iff M hBookM hBookFunc hαIns hF'N]
    intro K hK
    by_cases hp₁K : p₁ ∈ K
    · rw [(hDich α hα2 h3α K hK).1 hp₁K]
      have hp₁Pα : p₁ ∈ fsDomain M.carrier α := fsDomain_mono hα₃M hαM h3α hp₁
      obtain ⟨K', hK', hp₁K', hInter⟩ := fsIter_generic_extend M hBookM hBookFunc hω2Ins hαIns
        hαSub hK (fsDomain_mono hα₃M h2M hα₃Sub hp₁)
        (by rw [restrict_eq_self_of_mem_fsDomain hαM hp₁Pα]; exact hp₁K)
      have hRelEq : fsEvalRel M.carrier F_le (genericSet Pα K) =
          fsEvalRel M.carrier F_le (genericSet P₂ K') := by
        ext z; simp only [fsEvalRel, ZFSet.mem_sep]
        refine and_congr_right fun hz => exists_congr fun t => and_congr_right fun ht => ?_
        rw [mem_genericSet hK.toIsFilter.subset, mem_genericSet hK'.toIsFilter.subset]
        have htPα : t ∈ fsDomain M.carrier α :=
          fsDomain_mono hα₂M hαM (fun γ hγ => h3α (h23 hγ)) (hSuppF z hz t ht)
        exact ⟨fun h => (hInter ▸ h).1, fun h => by rw [← hInter]; exact ⟨h, htPα⟩⟩
      rw [hRelEq]
      exact ⟨(hp₁Forces K' hK' hp₁K').1, (hp₁Forces K' hK' hp₁K').2.1,
        (hp₁Forces K' hK' hp₁K').2.2.1⟩
    · rw [(hDich α hα2 h3α K hK).2 hp₁K]
      exact ⟨fun ξ hξ => ZFSet.pair_mem_prod.mpr ⟨hξ, hξ⟩,
        fun ξ hξ => ZFSet.pair_mem_prod.mpr ⟨hξ, h01⟩,
        fun ξ η ζ h1 h2 => ZFSet.pair_mem_prod.mpr
          ⟨(ZFSet.pair_mem_prod.mp h1).1, (ZFSet.pair_mem_prod.mp h2).2⟩⟩
  have hAllSC := b3_fsIter_cond_sc_all M hBookM hBookFunc hhN hα₂2 hα₃2 h23 hSuppF hSuppH
    hp₁ hp₁Forces hF'N hα2 h3α hPre (hDich α hα2 h3α)
  have hSC : b3FSIsSigmaCentred M.carrier α (fsIterLe M.carrier book α) F' :=
    (b3_fsIter_isSigmaCentred_iff M hBookM hBookFunc hαIns hF'N hPre).mpr hAllSC
  have hCCC : FSIsCCC M.carrier α (fsIterLe M.carrier book α) F' :=
    (fsIter_isCCC_iff M hBookM hBookFunc hαIns hF'N hPre hCCCα).mpr fun K hK =>
      isSigmaCentredIn_implies_hasCCC _ (hAllSC K hK)
  exact ⟨hPre, hSC, ⟨hPre, hCCC⟩, fun K hK hp₁K => (hDich α hα2 h3α K hK).1 hp₁K⟩

/-- Martin's Axiom at `ℵ₁` for `σ`-centred forcing posets of size `≤ ℵ₁` inside `M`. -/
private def b3MAaleph1SigmaCentred (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  ∀ (poset : ForcingPoset M), IsSigmaCentredIn M poset →
    HasInjectionIn M poset.P (aleph1In M) →
    ∀ 𝒟 ∈ M, HasInjectionIn M 𝒟 (aleph1In M) → (∀ D ∈ 𝒟, poset.IsDense D) →
      ∃ H ∈ M, H ⊆ poset.P ∧ poset.one ∈ H ∧
        (∀ p ∈ H, ∀ q ∈ poset.P, poset.Le p q → q ∈ H) ∧
        (∀ p ∈ H, ∀ q ∈ H, ∃ r ∈ H, poset.Le r p ∧ poset.Le r q) ∧
        (∀ D ∈ 𝒟, ∃ p ∈ H, p ∈ D)

/-- Helper: given nice names `F_le, h_c ∈ fsNicePreorders M` evaluating to a preorder and a
`σ`-centred colouring in `M[G]`, there is `p₁ ∈ G` forcing both properties in `P₂`. -/
private theorem b3_fsIter_condition_sigmaCentred (M : CTM.{u}) {book F_le h_c : ZFSet.{u}}
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
    (hFN : F_le ∈ fsNicePreorders M.carrier) (hhN : h_c ∈ fsNicePreorders M.carrier)
    {G : Set ZFSet.{u}}
    (hG : IsGeneric (fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier)
      (ZFSet.mem_insert _ _)) G)
    (hRefl : ∀ ξ ∈ aleph1In M.carrier, ZFSet.pair ξ ξ ∈ fsEvalRel M.carrier F_le
      (genericSet (fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier)
        (ZFSet.mem_insert _ _)) G))
    (hTop : ∀ ξ ∈ aleph1In M.carrier, ZFSet.pair ξ ∅ ∈ fsEvalRel M.carrier F_le
      (genericSet (fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier)
        (ZFSet.mem_insert _ _)) G))
    (hTrans : ∀ ξ η ζ, ZFSet.pair ξ η ∈ fsEvalRel M.carrier F_le
        (genericSet (fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier)
          (ZFSet.mem_insert _ _)) G) →
      ZFSet.pair η ζ ∈ fsEvalRel M.carrier F_le
        (genericSet (fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier)
          (ZFSet.mem_insert _ _)) G) →
      ZFSet.pair ξ ζ ∈ fsEvalRel M.carrier F_le
        (genericSet (fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier)
          (ZFSet.mem_insert _ _)) G))
    (hCov : ∀ ξ ∈ aleph1In M.carrier, ∃ n ∈ ZFSet.omega,
      ZFSet.pair ξ n ∈ fsEvalRel M.carrier h_c
        (genericSet (fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier)
          (ZFSet.mem_insert _ _)) G))
    (hCen : ∀ n ∈ ZFSet.omega, ∀ A ∈ b3FinSubsetsIn M.carrier (aleph1In M.carrier),
      (∀ ξ ∈ A, ZFSet.pair ξ n ∈ fsEvalRel M.carrier h_c
        (genericSet (fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier)
          (ZFSet.mem_insert _ _)) G)) →
      ∃ ζ ∈ aleph1In M.carrier, ∀ ξ ∈ A,
        ZFSet.pair ζ ξ ∈ fsEvalRel M.carrier F_le
          (genericSet (fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier)
            (ZFSet.mem_insert _ _)) G)) :
    ∃ p₁ ∈ G, ∀ (H : Set ZFSet.{u}),
      IsGeneric (fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier)
        (ZFSet.mem_insert _ _)) H → p₁ ∈ H →
      let RH := fsEvalRel M.carrier F_le (genericSet (fsIterPoset M.carrier book hBookM hBookFunc
        (aleph2In M.carrier) (ZFSet.mem_insert _ _)) H)
      let cH := fsEvalRel M.carrier h_c (genericSet (fsIterPoset M.carrier book hBookM hBookFunc
        (aleph2In M.carrier) (ZFSet.mem_insert _ _)) H)
      (∀ ξ ∈ aleph1In M.carrier, ZFSet.pair ξ ξ ∈ RH) ∧
      (∀ ξ ∈ aleph1In M.carrier, ZFSet.pair ξ ∅ ∈ RH) ∧
      (∀ ξ η ζ, ZFSet.pair ξ η ∈ RH → ZFSet.pair η ζ ∈ RH → ZFSet.pair ξ ζ ∈ RH) ∧
      (∀ ξ ∈ aleph1In M.carrier, ∃ n ∈ ZFSet.omega, ZFSet.pair ξ n ∈ cH) ∧
      (∀ n ∈ ZFSet.omega, ∀ A ∈ b3FinSubsetsIn M.carrier (aleph1In M.carrier),
        (∀ ξ ∈ A, ZFSet.pair ξ n ∈ cH) → ∃ ζ ∈ aleph1In M.carrier, ∀ ξ ∈ A,
          ZFSet.pair ζ ξ ∈ RH) := by
  have : TransitiveModel M.carrier := M.model
  let hω2Ins : aleph2In M.carrier ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
    ZFSet.mem_insert _ _
  let P₂ := fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier) hω2Ins
  have h1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hW : ZFSet.omega.{u} ∈ M.carrier := TransitiveModel.omega_mem
  have h0M : (∅ : ZFSet.{u}) ∈ M.carrier := TransitiveModel.empty_mem M.carrier
  have h01 : (∅ : ZFSet.{u}) ∈ aleph1In M.carrier := omega_subset_aleph1In ZFSet.omega_zero
  have hFM : F_le ∈ M.carrier := TransitiveModel.trans fsNicePreorders_mem hFN
  have hhM : h_c ∈ M.carrier := TransitiveModel.trans fsNicePreorders_mem hhN
  have hPairMem (a b v f : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ZFSet.pair (ZFSet.pair (ρ a) (ρ b)) (ρ v) ∈ ρ f) :=
    (PureDelta0.bex_pair_mem f ((PureDelta0.isPair (a + 2) (b + 2) 1).and
      (PureDelta0.eq 0 (v + 2)))).of_iff fun ρ =>
        ⟨fun ⟨q, w, hqw, hq, hw⟩ => by
          simp only [envCons_zero, envCons_succ] at hq hw; rw [hq, hw] at hqw; exact hqw,
         fun hm => ⟨ZFSet.pair (ρ a) (ρ b), ρ v, hm, rfl, rfl⟩⟩
  -- env: 0=GSet, 1=ω₁, 2=ω, 3=Fin(ω₁), 4=h_c, 5=F_le, 6=∅
  have hInK (k a b g : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ S ∈ ran (ρ k), ZFSet.pair (ZFSet.pair (ρ a) (ρ b)) S ∈ ρ k ∧ ∃ t ∈ S, t ∈ ρ g) :=
    PureDelta0.bex_ran k ((hPairMem (a + 1) (b + 1) 0 (k + 1)).and
      (PureDelta0.bex 0 (PureDelta0.mem 0 (g + 2))))
  have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      (∀ ξ ∈ ρ 1, ∃ S ∈ ran (ρ 5), ZFSet.pair (ZFSet.pair ξ ξ) S ∈ ρ 5 ∧ ∃ t ∈ S, t ∈ ρ 0) ∧
      (∀ ξ ∈ ρ 1, ∃ S ∈ ran (ρ 5), ZFSet.pair (ZFSet.pair ξ (ρ 6)) S ∈ ρ 5 ∧ ∃ t ∈ S, t ∈ ρ 0) ∧
      (∀ ξ ∈ ρ 1, ∀ η ∈ ρ 1, ∀ ζ ∈ ρ 1,
        (∃ S ∈ ran (ρ 5), ZFSet.pair (ZFSet.pair ξ η) S ∈ ρ 5 ∧ ∃ t ∈ S, t ∈ ρ 0) →
        (∃ S ∈ ran (ρ 5), ZFSet.pair (ZFSet.pair η ζ) S ∈ ρ 5 ∧ ∃ t ∈ S, t ∈ ρ 0) →
        (∃ S ∈ ran (ρ 5), ZFSet.pair (ZFSet.pair ξ ζ) S ∈ ρ 5 ∧ ∃ t ∈ S, t ∈ ρ 0)) ∧
      (∀ ξ ∈ ρ 1, ∃ n ∈ ρ 2, ∃ S ∈ ran (ρ 4), ZFSet.pair (ZFSet.pair ξ n) S ∈ ρ 4 ∧
        ∃ t ∈ S, t ∈ ρ 0) ∧
      (∀ n ∈ ρ 2, ∀ A ∈ ρ 3,
        (∀ ξ ∈ A, ∃ S ∈ ran (ρ 4), ZFSet.pair (ZFSet.pair ξ n) S ∈ ρ 4 ∧ ∃ t ∈ S, t ∈ ρ 0) →
        ∃ ζ ∈ ρ 1, ∀ ξ ∈ A, ∃ S ∈ ran (ρ 5), ZFSet.pair (ZFSet.pair ζ ξ) S ∈ ρ 5 ∧
          ∃ t ∈ S, t ∈ ρ 0)) :=
    (PureDelta0.ball 1 (hInK 6 0 0 1)).and
    ((PureDelta0.ball 1 (hInK 6 0 7 1)).and
     ((PureDelta0.ball 1 (PureDelta0.ball 2 (PureDelta0.ball 3
       ((hInK 8 2 1 3).imp ((hInK 8 1 0 3).imp (hInK 8 2 0 3)))))).and
      ((PureDelta0.ball 1 (PureDelta0.bex 3 (hInK 6 1 0 2))).and
       (PureDelta0.ball 2 (PureDelta0.ball 4
         ((PureDelta0.ball 0 (hInK 7 0 2 3)).imp
          (PureDelta0.bex 3 (PureDelta0.ball 1 (hInK 9 1 0 4)))))))))
  obtain ⟨φ, _, hReal⟩ := hRaw.exists_formula
  let ρ : ℕ → ZFSet.{u} := envCons (gDot P₂.P P₂.one)
    (envCons (check P₂.one (aleph1In M.carrier))
    (envCons (check P₂.one ZFSet.omega)
    (envCons (check P₂.one (b3FinSubsetsIn M.carrier (aleph1In M.carrier)))
    (envCons (check P₂.one h_c) (envCons (check P₂.one F_le)
    (envCons (check P₂.one ∅) (fun _ => ∅)))))))
  have hρM : ∀ i, ρ i ∈ M.carrier := fun
    | 0 => gDot_mem P₂ | 1 => check_mem P₂.one_mem h1M | 2 => check_mem P₂.one_mem hW
    | 3 => check_mem P₂.one_mem (b3FinSubsetsIn_mem h1M) | 4 => check_mem P₂.one_mem hhM
    | 5 => check_mem P₂.one_mem hFM | 6 => check_mem P₂.one_mem h0M | _ + 7 => h0M
  have hρN : ∀ i, IsName P₂.P (ρ i) := fun
    | 0 => isName_gDot P₂.one_mem_P | 1 => isName_check P₂.one_mem_P _
    | 2 => isName_check P₂.one_mem_P _ | 3 => isName_check P₂.one_mem_P _
    | 4 => isName_check P₂.one_mem_P _ | 5 => isName_check P₂.one_mem_P _
    | 6 => isName_check P₂.one_mem_P _ | _ + 7 => isName_empty P₂.P
  have hRealH : ∀ (H : Set ZFSet.{u}) (hH : IsGeneric P₂ H),
      Realize (M.extend P₂ hH).carrier φ (val H ∘ ρ) ↔
        let RH := fsEvalRel M.carrier F_le (genericSet P₂ H)
        let cH := fsEvalRel M.carrier h_c (genericSet P₂ H)
        (∀ ξ ∈ aleph1In M.carrier, ZFSet.pair ξ ξ ∈ RH) ∧
        (∀ ξ ∈ aleph1In M.carrier, ZFSet.pair ξ ∅ ∈ RH) ∧
        (∀ ξ η ζ, ZFSet.pair ξ η ∈ RH → ZFSet.pair η ζ ∈ RH → ZFSet.pair ξ ζ ∈ RH) ∧
        (∀ ξ ∈ aleph1In M.carrier, ∃ n ∈ ZFSet.omega, ZFSet.pair ξ n ∈ cH) ∧
        (∀ n ∈ ZFSet.omega, ∀ A ∈ b3FinSubsetsIn M.carrier (aleph1In M.carrier),
          (∀ ξ ∈ A, ZFSet.pair ξ n ∈ cH) → ∃ ζ ∈ aleph1In M.carrier, ∀ ξ ∈ A,
            ZFSet.pair ζ ξ ∈ RH) := by
    intro H hH
    have hValMem : ∀ i, (val H ∘ ρ) i ∈ (M.extend P₂ hH).carrier := fun i => ⟨ρ i, hρM i, hρN i,
      rfl⟩
    rw [hReal (M.extend P₂ hH).carrier (M.extend P₂ hH).model.trans _ hValMem]
    simp only [Function.comp_apply, ρ, envCons_zero, envCons_succ, val_gDot hH.toIsFilter,
      val_check hH.one_mem]
    have hEvH : ∀ (K : ZFSet.{u}) (hKN : K ∈ fsNicePreorders M.carrier) (x y : ZFSet.{u}),
        x ∈ aleph1In M.carrier → y ∈ aleph1In M.carrier →
        ((∃ S ∈ ran K, ZFSet.pair (ZFSet.pair x y) S ∈ K ∧ ∃ t ∈ S, t ∈ genericSet P₂ H) ↔
          ZFSet.pair x y ∈ fsEvalRel M.carrier K (genericSet P₂ H)) := by
      intro K hKN x y hx hy
      have hKFn := ((TransitiveModel.mem_funsIn (TransitiveModel.prod_mem h1M h1M)
        (cntSubsetsIn_mem P₂.P_mem)).mp hKN).2
      have hKApp := pair_apply_mem (isFunction_of_isFunc hKFn)
        ((dom_eq_of_isFunc hKFn).symm ▸ ZFSet.pair_mem_prod.mpr ⟨hx, hy⟩)
      rw [mem_fsEvalRel]
      exact ⟨fun ⟨S, _, hS, t, ht, htG⟩ => ⟨hx, hy, t,
          ((isFunction_of_isFunc hKFn).2 _ S _ hS hKApp) ▸ ht, htG⟩,
        fun ⟨_, _, t, ht, htG⟩ => ⟨apply K (ZFSet.pair x y), mem_ran.mpr ⟨_, hKApp⟩, hKApp,
          t, ht, htG⟩⟩
    refine and_congr (forall_congr' fun ξ => imp_congr_right fun hξ => hEvH F_le hFN ξ ξ hξ hξ)
      (and_congr (forall_congr' fun ξ => imp_congr_right fun hξ => hEvH F_le hFN ξ ∅ hξ h01)
        (and_congr ⟨fun h ξ η ζ h1 h2 => by
            have hξ := (mem_fsEvalRel.mp h1).1; have hη := (mem_fsEvalRel.mp h1).2.1
            have hζ := (mem_fsEvalRel.mp h2).2.1
            exact (hEvH F_le hFN ξ ζ hξ hζ).mp (h ξ hξ η hη ζ hζ
              ((hEvH F_le hFN ξ η hξ hη).mpr h1) ((hEvH F_le hFN η ζ hη hζ).mpr h2)),
          fun h ξ hξ η hη ζ hζ h1 h2 => (hEvH F_le hFN ξ ζ hξ hζ).mpr
            (h ξ η ζ ((hEvH F_le hFN ξ η hξ hη).mp h1) ((hEvH F_le hFN η ζ hη hζ).mp h2))⟩
        (and_congr (forall_congr' fun ξ => imp_congr_right fun hξ =>
            exists_congr fun n => and_congr_right fun hnW =>
              hEvH h_c hhN ξ n hξ (omega_subset_aleph1In hnW))
          (forall_congr' fun n => imp_congr_right fun hnW =>
            forall_congr' fun A => imp_congr_right fun hA =>
            have hASub := ((mem_b3FinSubsetsIn h1M).mp hA).2.1
            imp_congr (forall_congr' fun ξ => imp_congr_right fun hξA =>
                hEvH h_c hhN ξ n (hASub hξA) (omega_subset_aleph1In hnW))
              (exists_congr fun ζ => and_congr_right fun hζ1 =>
                forall_congr' fun ξ => imp_congr_right fun hξA =>
                  hEvH F_le hFN ζ ξ hζ1 (hASub hξA))))))
  obtain ⟨p₁, hp₁G, hp₁F⟩ :=
    (truth_lemma hG φ hρM hρN).mp ((hRealH G hG).mpr ⟨hRefl, hTop, hTrans, hCov, hCen⟩)
  exact ⟨p₁, hp₁G, fun H hH hp₁H => (hRealH H hH).mp ((truth_lemma hH φ hρM hρN).mpr ⟨p₁, hp₁H,
    hp₁F⟩)⟩

/-- Helper for `b3_fsIter_satisfies_MA_aleph1_sigmaCentred`: push generic `H'` forward along `π` to
a filter `H` on `poset`. -/
private theorem b3_fsIter_ma_sc_push_filter {MG : Set ZFSet.{u}} [TransitiveModel MG]
    (poset : ForcingPoset MG) {ω₁ le π E 𝒟 : ZFSet.{u}}
    (hπMG : π ∈ MG)
    (hπFunc : ZFSet.IsFunc ω₁ poset.P π)
    (hπ0 : apply π ∅ = poset.one)
    (hleIff : ∀ ξ ∈ ω₁, ∀ η ∈ ω₁, ZFSet.pair ξ η ∈ le ↔ poset.Le (apply π ξ) (apply π η))
    (hECov : ∀ D ∈ 𝒟, ∃ γ ∈ ω₁, ∀ ξ ∈ ω₁, ZFSet.pair γ ξ ∈ E → apply π ξ ∈ D)
    {H' : ZFSet.{u}} (hH'MG : H' ∈ MG) (hH'Sub : H' ⊆ ω₁)
    (h0H' : (∅ : ZFSet.{u}) ∈ H')
    (hH'Dir : ∀ ξ ∈ H', ∀ η ∈ H', ∃ ζ ∈ H', ZFSet.pair ζ ξ ∈ le ∧ ZFSet.pair ζ η ∈ le)
    (hH'HitE : ∀ γ ∈ ω₁, ∃ η ∈ H', ZFSet.pair γ η ∈ E) :
    ∃ H ∈ MG, H ⊆ poset.P ∧ poset.one ∈ H ∧
      (∀ p ∈ H, ∀ q ∈ poset.P, poset.Le p q → q ∈ H) ∧
      (∀ p ∈ H, ∀ q ∈ H, ∃ r ∈ H, poset.Le r p ∧ poset.Le r q) ∧
      ∀ D ∈ 𝒟, ∃ q ∈ H, q ∈ D := by
  let H := ZFSet.sep (fun q => ∃ ξ ∈ H', ∃ p ∈ poset.P, ZFSet.pair ξ p ∈ π ∧ poset.Le p q) poset.P
  have hHMG : H ∈ MG := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ ξ ∈ ρ 1, ∃ p ∈ ρ 2, ZFSet.pair ξ p ∈ ρ 3 ∧ ZFSet.pair p (ρ 0) ∈ ρ 4) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.pair_mem 1 0 5).and
        (PureDelta0.pair_mem 0 2 6)))
    have hD1 := hRaw.toDefinable1 (M := MG) [H', poset.P, π, poset.le] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl
      · exact hH'MG
      · exact poset.P_mem
      · exact hπMG
      · exact poset.le_mem)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ, ForcingPoset.Le]) poset.P_mem
  have hMemH : ∀ q, q ∈ H ↔ q ∈ poset.P ∧ ∃ ξ ∈ H', poset.Le (apply π ξ) q := by
    intro q; simp only [H, ZFSet.mem_sep]; refine and_congr_right fun _ => ?_
    constructor
    · rintro ⟨ξ, hξH', p, _, hξp, hpq⟩
      exact ⟨ξ, hξH', (apply_eq_of_mem (isFunction_of_isFunc hπFunc) hξp) ▸ hpq⟩
    · rintro ⟨ξ, hξH', hle⟩
      have hξ1 := hH'Sub hξH'
      exact ⟨ξ, hξH', apply π ξ, apply_mem_codomain hπFunc hξ1,
        pair_apply_mem (isFunction_of_isFunc hπFunc) ((dom_eq_of_isFunc hπFunc).symm ▸ hξ1), hle⟩
  refine ⟨H, hHMG, ZFSet.sep_subset, (hMemH _).mpr ⟨poset.one_mem_P, ∅, h0H',
      hπ0.symm ▸ poset.le_refl _ poset.one_mem_P⟩,
    fun q₁ hq₁ q₂ hq₂ h12 => by
      obtain ⟨_, ξ, hξH', hle⟩ := (hMemH q₁).mp hq₁
      exact (hMemH q₂).mpr ⟨hq₂, ξ, hξH', poset.le_trans hle h12⟩,
    fun q₁ hq₁ q₂ hq₂ => by
      obtain ⟨_, ξ₁, hξ₁H', h1⟩ := (hMemH q₁).mp hq₁
      obtain ⟨_, ξ₂, hξ₂H', h2⟩ := (hMemH q₂).mp hq₂
      obtain ⟨ζ, hζH', hζ₁, hζ₂⟩ := hH'Dir ξ₁ hξ₁H' ξ₂ hξ₂H'
      have hζP := apply_mem_codomain hπFunc (hH'Sub hζH')
      exact ⟨apply π ζ, (hMemH _).mpr ⟨hζP, ζ, hζH', poset.le_refl _ hζP⟩,
        poset.le_trans ((hleIff ζ (hH'Sub hζH') ξ₁ (hH'Sub hξ₁H')).mp hζ₁) h1,
        poset.le_trans ((hleIff ζ (hH'Sub hζH') ξ₂ (hH'Sub hξ₂H')).mp hζ₂) h2⟩,
    fun D hD𝒟 => ?_⟩
  obtain ⟨γ, hγ1, hγCov⟩ := hECov D hD𝒟
  obtain ⟨η, hηH', hγη⟩ := hH'HitE γ hγ1
  have hη1 := hH'Sub hηH'
  have hηP := apply_mem_codomain hπFunc hη1
  exact ⟨apply π η, (hMemH _).mpr ⟨hηP, η, hηH', poset.le_refl _ hηP⟩, hγCov η hη1 hγη⟩

/-- Any filtered `σ`-centred bookkeeping iteration (`b3_exists_sigmaCentred_book`) forces
`b3MAaleph1SigmaCentred`. -/
private theorem b3_fsIter_satisfies_MA_aleph1_sigmaCentred (M : CTM.{u}) {book : ZFSet.{u}}
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
    (hBookHit : ∀ F ∈ fsNicePreorders M.carrier, ∀ α₀ ∈ aleph2In M.carrier,
      (∀ α ∈ aleph2In M.carrier, α₀ ∈ α →
        FSIsPreorder M.carrier α (fsIterLe M.carrier book α) F ∧
        b3FSIsSigmaCentred M.carrier α (fsIterLe M.carrier book α) F) →
      ∃ α ∈ aleph2In M.carrier, α₀ ∈ α ∧ apply book α = F)
    {G : Set ZFSet.{u}}
    (hG : IsGeneric (fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier)
      (ZFSet.mem_insert _ _)) G) :
    b3MAaleph1SigmaCentred (M.extend (fsIterPoset M.carrier book hBookM hBookFunc
      (aleph2In M.carrier)
      (ZFSet.mem_insert _ _)) hG).carrier := by
  have : TransitiveModel M.carrier := M.model
  let hω2Ins : aleph2In M.carrier ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
    ZFSet.mem_insert _ _
  let P₂ := fsIterPoset M.carrier book hBookM hBookFunc (aleph2In M.carrier) hω2Ins
  have hCCC₂ : HasCCC M.carrier P₂ := fsIter_hasCCC M hBookM hBookFunc (aleph2In M.carrier) hω2Ins
  let MG := (M.extend P₂ hG).carrier
  have : TransitiveModel MG := (M.extend P₂ hG).model
  have hω1Eq : aleph1In MG = aleph1In M.carrier := ccc_aleph1In_eq M P₂ hCCC₂ hG
  have hω1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hω2M : aleph2In M.carrier ∈ M.carrier := aleph2In_mem
  have hP2M : P₂.P ∈ M.carrier := P₂.P_mem
  intro poset hQSC hQInj 𝒟 h𝒟M h𝒟Inj h𝒟Dense
  by_cases h𝒟Empty : 𝒟 = ∅
  · let H0 := ZFSet.sep (fun q => poset.Le poset.one q) poset.P
    have hH0M : H0 ∈ MG := by
      have hD1 := (PureDelta0.pair_mem 1 0 2).toDefinable1 (M := MG) [poset.one, poset.le]
        (fun z hz => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl
          · exact poset.one_mem
          · exact poset.le_mem)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ,
          ForcingPoset.Le]) poset.P_mem
    exact ⟨H0, hH0M, ZFSet.sep_subset,
      ZFSet.mem_sep.mpr ⟨poset.one_mem_P, poset.le_refl _ poset.one_mem_P⟩,
      fun p hp q hq hle => ZFSet.mem_sep.mpr ⟨hq, poset.le_trans (ZFSet.mem_sep.mp hp).2 hle⟩,
      fun p hp q hq => ⟨poset.one,
        ZFSet.mem_sep.mpr ⟨poset.one_mem_P, poset.le_refl _ poset.one_mem_P⟩,
        (ZFSet.mem_sep.mp hp).2, (ZFSet.mem_sep.mp hq).2⟩,
      fun D hD => (ZFSet.notMem_empty D (h𝒟Empty ▸ hD)).elim⟩
  obtain ⟨D₀, hD₀⟩ : ∃ D₀, D₀ ∈ 𝒟 := by
    by_contra hNo; push Not at hNo
    exact h𝒟Empty (ZFSet.ext fun x => ⟨fun hx => (hNo x hx).elim, fun h =>
      (ZFSet.notMem_empty _ h).elim⟩)
  obtain ⟨le, π, E, c, hleMG, hleSub, hRefl, hTop, hTrans, hcMG, hcSub, hcCov, hcCen,
    hπMG, hπFunc, hπ0, hleIff, hEMG, hESub, hEDense, hECov⟩ :=
    b3_transfer_sigmaCentred_poset poset hQSC hQInj h𝒟M hD₀ h𝒟Inj h𝒟Dense
  rw [hω1Eq] at hleSub hRefl hTop hcSub hcCov hπFunc hleIff hESub hEDense hECov
  have hcCenM : ∀ n ∈ ZFSet.omega, ∀ A ∈ b3FinSubsetsIn M.carrier (aleph1In M.carrier),
      (∀ ξ ∈ A, ZFSet.pair ξ n ∈ c) → ∃ ζ ∈ aleph1In M.carrier, ∀ ξ ∈ A, ZFSet.pair ζ ξ ∈ le := by
    intro n hnW A hAGround hAIn
    obtain ⟨hAM, hASub, k, f, hfM, hfBij⟩ := (mem_b3FinSubsetsIn hω1M).mp hAGround
    have hAMG : A ∈ b3FinSubsetsIn MG (aleph1In MG) := (mem_b3FinSubsetsIn aleph1In_mem).mpr
      ⟨subset_genericExtension P₂ hG.one_mem hAM, hω1Eq.symm ▸ hASub,
        k, f, subset_genericExtension P₂ hG.one_mem hfM, hfBij⟩
    obtain ⟨ζ, hζ1, hζLe⟩ := hcCen n hnW A hAMG hAIn
    exact ⟨ζ, hω1Eq ▸ hζ1, hζLe⟩
  have hNiceOf : ∀ X ∈ MG, X ⊆ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier) →
      ∃ F ∈ fsNicePreorders M.carrier, fsEvalRel M.carrier F (genericSet P₂ G) = X := by
    intro X hXMG hXSub
    obtain ⟨τ, hτM, hτName, hXeq⟩ := hXMG
    obtain ⟨F, hFFuns, _, hFIff⟩ := ccc_nice_antichain_map M P₂
      (TransitiveModel.prod_mem hω1M hω1M) hτM hτName
    obtain ⟨hFM, hFFunc⟩ := (TransitiveModel.mem_funsIn (TransitiveModel.prod_mem hω1M hω1M)
      (antichainsIn_mem (M := M.carrier) (poset := P₂))).mp hFFuns
    have hFN : F ∈ fsNicePreorders M.carrier := by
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
  obtain ⟨h_c, hhcN, hhcEq⟩ := hNiceOf c hcMG hcSub
  obtain ⟨α_le, hαle2, hSuppLe⟩ := fsNicePreorder_support_bound hFleN
  obtain ⟨α_E, hαE2, hSuppE⟩ := fsNicePreorder_support_bound hFEN
  obtain ⟨α_c, hαc2, hSuppC⟩ := fsNicePreorder_support_bound hhcN
  obtain ⟨p₁, hp₁G, hp₁Forces⟩ := b3_fsIter_condition_sigmaCentred M hBookM hBookFunc hFleN hhcN hG
    (hFleEq.symm ▸ hRefl) (hFleEq.symm ▸ hTop) (hFleEq.symm ▸ hTrans)
    (hhcEq.symm ▸ hcCov) (fun n hn A hA hIn => by
      obtain ⟨ζ, hζ, hLe⟩ := hcCenM n hn A hA (fun ξ hξ => hhcEq ▸ hIn ξ hξ)
      exact ⟨ζ, hζ, fun ξ hξ => hFleEq.symm ▸ hLe ξ hξ⟩)
  have hp₁P₂ := hG.toIsFilter.subset hp₁G
  obtain ⟨α_p, hαp2, hdomP₁⟩ := exists_bound_of_hasInjectionIn_aleph1_aleph2
    (dom_mem (TransitiveModel.trans hP2M hp₁P₂))
    ((mem_fsDomain_iff_dom_subset hω2M hω2M (fun _ h => h)).mp hp₁P₂).2
    (hasInjectionIn_trans (dom_mem (TransitiveModel.trans hP2M hp₁P₂))
      TransitiveModel.omega_mem hω1M
      (isCountableIn_of_isFiniteIn (dom_mem (TransitiveModel.trans hP2M hp₁P₂))
        ((mem_fsDomain hω2M).mp hp₁P₂).2.2.2)
      (hasInjectionIn_of_subset TransitiveModel.omega_mem omega_subset_aleph1In))
  have hOrdMax : ∀ a ∈ aleph2In M.carrier, ∀ b ∈ aleph2In M.carrier,
      ∃ c ∈ aleph2In M.carrier, a ⊆ c ∧ b ⊆ c := fun a ha b hb => by
    rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph2In.mem ha)
      (isOrdinal_aleph2In.mem hb) with hlt | rfl | hgt
    · exact ⟨b, hb, fun γ hγ => (isOrdinal_aleph2In.mem hb).isTransitive _ hlt hγ, fun _ h => h⟩
    · exact ⟨a, ha, fun _ h => h, fun _ h => h⟩
    · exact ⟨a, ha, fun _ h => h, fun γ hγ => (isOrdinal_aleph2In.mem ha).isTransitive _ hgt hγ⟩
  obtain ⟨α₁, hα₁2, hLeSub₁, hESub₁⟩ := hOrdMax α_le hαle2 α_E hαE2
  obtain ⟨α₂, hα₂2, h12, hCSub₂⟩ := hOrdMax α₁ hα₁2 α_c hαc2
  obtain ⟨α₃, hα₃2, h23, hpSub₃⟩ := hOrdMax α₂ hα₂2 α_p hαp2
  have hα₃M : α₃ ∈ M.carrier := TransitiveModel.trans hω2M hα₃2
  have hα₃Sub : α₃ ⊆ aleph2In M.carrier := fun γ hγ => isOrdinal_aleph2In.isTransitive _ hα₃2 hγ
  have hp₁P₃ : p₁ ∈ fsDomain M.carrier α₃ :=
    (mem_fsDomain_iff_dom_subset hα₃M hω2M hα₃Sub).mpr ⟨hp₁P₂, fun γ hγ => hpSub₃ (hdomP₁ hγ)⟩
  obtain ⟨F', hF'N, hF'All⟩ := b3_fsIter_conditioned_sigmaCentred M hBookM hBookFunc hFleN hhcN
    hα₂2 hα₃2 h23
    (fun z hz t ht => fsDomain_mono (TransitiveModel.trans hω2M hαle2)
      (TransitiveModel.trans hω2M hα₂2) (fun γ hγ => h12 (hLeSub₁ hγ)) (hSuppLe z hz t ht))
    (fun z hz t ht => fsDomain_mono (TransitiveModel.trans hω2M hαc2)
      (TransitiveModel.trans hω2M hα₂2) hCSub₂ (hSuppC z hz t ht))
    hp₁P₃ hp₁Forces
  obtain ⟨α, hα2, hα₃ltα, hBookα⟩ := hBookHit F' hF'N α₃ hα₃2 fun α hα2 hlt =>
    let h3α : α₃ ⊆ α := (isOrdinal_aleph2In.mem hα2).isTransitive _ hlt
    ⟨(hF'All α hα2 h3α).1, (hF'All α hα2 h3α).2.1⟩
  have h3α : α₃ ⊆ α := fun γ hγ => (isOrdinal_aleph2In.mem hα2).isTransitive _ hα₃ltα hγ
  have hαM : α ∈ M.carrier := TransitiveModel.trans hω2M hα2
  have hαSub : α ⊆ aleph2In M.carrier := fun γ hγ => isOrdinal_aleph2In.isTransitive _ hα2 hγ
  have hStageGood : FSStageGood M.carrier α (fsIterLe M.carrier book α) F' :=
    (hF'All α hα2 h3α).2.2.1
  have hStageEq := (hF'All α hα2 h3α).2.2.2
  let hαIns : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) := ZFSet.mem_insert_of_mem _ hα2
  let Pα := fsIterPoset M.carrier book hBookM hBookFunc α hαIns
  let Gα : Set ZFSet.{u} := { p | p ∈ G ∧ p ∈ fsDomain M.carrier α }
  have hGα : IsGeneric Pα Gα := fsIter_generic_restrict hBookM hBookFunc hω2Ins hαIns hαSub hG
  have hp₁Gα : p₁ ∈ Gα := ⟨hp₁G, fsDomain_mono hα₃M hαM h3α hp₁P₃⟩
  have hRαEq : fsEvalRel M.carrier (apply book α) (genericSet Pα Gα) = le := by
    rw [hBookα, hStageEq Gα hGα hp₁Gα, ← hFleEq]
    ext z; simp only [fsEvalRel, ZFSet.mem_sep]
    refine and_congr_right fun hz => exists_congr fun t => and_congr_right fun ht => ?_
    rw [mem_genericSet hGα.toIsFilter.subset, mem_genericSet hG.toIsFilter.subset]
    have htPα : t ∈ fsDomain M.carrier α :=
      fsDomain_mono (TransitiveModel.trans hω2M hαle2) hαM
        (fun γ hγ => h3α (h23 (h12 (hLeSub₁ hγ)))) (hSuppLe z hz t ht)
    exact ⟨fun h => h.1, fun h => ⟨h, htPα⟩⟩
  have hEEqGα : fsEvalRel M.carrier F_E (genericSet Pα Gα) = E := by
    rw [← hFEEq]
    ext z; simp only [fsEvalRel, ZFSet.mem_sep]
    refine and_congr_right fun hz => exists_congr fun t => and_congr_right fun ht => ?_
    rw [mem_genericSet hGα.toIsFilter.subset, mem_genericSet hG.toIsFilter.subset]
    have htPα : t ∈ fsDomain M.carrier α :=
      fsDomain_mono (TransitiveModel.trans hω2M hαE2) hαM
        (fun γ hγ => h3α (h23 (h12 (hESub₁ hγ)))) (hSuppE z hz t ht)
    exact ⟨fun h => h.1, fun h => ⟨h, htPα⟩⟩
  have hEMGa : E ∈ (M.extend Pα hGα).carrier := by
    rw [← hEEqGα]
    exact fsEvalRel_mem_ext (N := (M.extend Pα hGα).carrier)
      (fun _ hx => subset_genericExtension Pα hGα.toIsFilter.one_mem hx) hFEN
      (genericSet_mem_genericExtension Pα hGα.toIsFilter)
  obtain ⟨H', hH'MG, hH'Sub, h0H', hH'Up, hH'Dir, hH'Dense⟩ :=
    b3_fsIter_stage_generic_filter M hBookM hBookFunc hα2 (hBookα.symm ▸ hStageGood) hG
  rw [hRαEq] at hH'Up hH'Dir hH'Dense
  exact b3_fsIter_ma_sc_push_filter poset hπMG hπFunc hπ0 hleIff hECov hH'MG hH'Sub h0H' hH'Dir
    (fun γ hγ1 => by
      have : TransitiveModel (M.extend Pα hGα).carrier := (M.extend Pα hGα).model
      let Eγ := ZFSet.sep (fun ξ => ZFSet.pair γ ξ ∈ E) (aleph1In M.carrier)
      have hEγMα : Eγ ∈ (M.extend Pα hGα).carrier := by
        have hD1 := (PureDelta0.pair_mem 1 0 2).toDefinable1 (M := (M.extend Pα hGα).carrier)
          [γ, E] (fun z hz => by
            simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
            rcases hz with rfl | rfl
            · exact subset_genericExtension Pα hGα.toIsFilter.one_mem
                (TransitiveModel.trans hω1M hγ1)
            · exact hEMGa)
        exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
          simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
            List.getD_cons_succ])
          (subset_genericExtension Pα hGα.toIsFilter.one_mem hω1M)
      obtain ⟨η, hηH', hηEγ⟩ := hH'Dense Eγ hEγMα fun ξ hξ => by
        obtain ⟨η, hη1, hγη, hηξ⟩ := hEDense γ hγ1 ξ hξ
        exact ⟨η, ZFSet.mem_sep.mpr ⟨hη1, hγη⟩, hη1, hηξ⟩
      exact ⟨η, hηH', (ZFSet.mem_sep.mp hηEγ).2⟩)

/-- Helper for `b3_subposet_of_aleph1_sigmaCentred`: definability of the one-step closure operator.
-/
private theorem b3_subposet_step_def {M : Set ZFSet.{u}} [TransitiveModel M]
    (poset : ForcingPoset M) {𝒟 θ W : ZFSet.{u}}
    (h𝒟M : 𝒟 ∈ M) (hθM : θ ∈ M) (hWM : W ∈ M) :
    let FinP := b3FinSubsetsIn M poset.P
    let stepSet (Q : ZFSet.{u}) : ZFSet.{u} := ZFSet.sep (fun z =>
      z ∈ Q ∨
      (∃ p ∈ Q, ∃ D ∈ 𝒟, z ∈ D ∧ poset.Le z p ∧
        ∃ ξ ∈ θ, ZFSet.pair ξ z ∈ W ∧ ∀ η ∈ ξ, ∀ z' ∈ poset.P, ZFSet.pair η z' ∈ W →
          ¬ (z' ∈ D ∧ poset.Le z' p)) ∨
      (∃ A ∈ FinP, A ⊆ Q ∧ (∀ x ∈ A, poset.Le z x) ∧
        ∃ ξ ∈ θ, ZFSet.pair ξ z ∈ W ∧ ∀ η ∈ ξ, ∀ z' ∈ poset.P, ZFSet.pair η z' ∈ W →
          ¬ (∀ x ∈ A, poset.Le z' x))) poset.P
    (∀ Q ∈ M, stepSet Q ∈ M) ∧ Definable3 M (fun _ Q Q' => Q' = stepSet Q) := by
  let FinP := b3FinSubsetsIn M poset.P
  have hFinPM : FinP ∈ M := b3FinSubsetsIn_mem poset.P_mem
  let stepSet (Q : ZFSet.{u}) : ZFSet.{u} := ZFSet.sep (fun z =>
    z ∈ Q ∨
    (∃ p ∈ Q, ∃ D ∈ 𝒟, z ∈ D ∧ poset.Le z p ∧
      ∃ ξ ∈ θ, ZFSet.pair ξ z ∈ W ∧ ∀ η ∈ ξ, ∀ z' ∈ poset.P, ZFSet.pair η z' ∈ W →
        ¬ (z' ∈ D ∧ poset.Le z' p)) ∨
    (∃ A ∈ FinP, A ⊆ Q ∧ (∀ x ∈ A, poset.Le z x) ∧
      ∃ ξ ∈ θ, ZFSet.pair ξ z ∈ W ∧ ∀ η ∈ ξ, ∀ z' ∈ poset.P, ZFSet.pair η z' ∈ W →
        ¬ (∀ x ∈ A, poset.Le z' x))) poset.P
  have hStepRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      -- 0=z, 1=Q, 2=𝒟, 3=poset.P, 4=poset.le, 5=θ, 6=W, 7=FinP
      ρ 0 ∈ ρ 1 ∨
      (∃ p ∈ ρ 1, ∃ D ∈ ρ 2, ρ 0 ∈ D ∧ ZFSet.pair (ρ 0) p ∈ ρ 4 ∧
        ∃ ξ ∈ ρ 5, ZFSet.pair ξ (ρ 0) ∈ ρ 6 ∧
          ∀ η ∈ ξ, ∀ z' ∈ ρ 3, ZFSet.pair η z' ∈ ρ 6 → ¬ (z' ∈ D ∧ ZFSet.pair z' p ∈ ρ 4)) ∨
      (∃ A ∈ ρ 7, (∀ x ∈ A, x ∈ ρ 1) ∧ (∀ x ∈ A, ZFSet.pair (ρ 0) x ∈ ρ 4) ∧
        ∃ ξ ∈ ρ 5, ZFSet.pair ξ (ρ 0) ∈ ρ 6 ∧
          ∀ η ∈ ξ, ∀ z' ∈ ρ 3, ZFSet.pair η z' ∈ ρ 6 → ¬ (∀ x ∈ A, ZFSet.pair z' x ∈ ρ 4))) :=
    (PureDelta0.mem 0 1).or
    ((PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.mem 2 0).and
      ((PureDelta0.pair_mem 2 1 6).and (PureDelta0.bex 7 ((PureDelta0.pair_mem 0 3 9).and
        (PureDelta0.ball 0 (PureDelta0.ball 7 ((PureDelta0.pair_mem 1 0 11).imp
          ((PureDelta0.mem 0 3).and (PureDelta0.pair_mem 0 4 9)).not))))))))).or
     (PureDelta0.bex 7 ((PureDelta0.ball 0 (PureDelta0.mem 0 3)).and
      ((PureDelta0.ball 0 (PureDelta0.pair_mem 2 0 6)).and
       (PureDelta0.bex 6 ((PureDelta0.pair_mem 0 2 8).and
         (PureDelta0.ball 0 (PureDelta0.ball 6 ((PureDelta0.pair_mem 1 0 10).imp
           (PureDelta0.ball 3 (PureDelta0.pair_mem 1 0 9)).not)))))))))
  have hStepM : ∀ Q ∈ M, stepSet Q ∈ M := fun Q hQM => by
    have hD1 := hStepRaw.toDefinable1 (M := M) [Q, 𝒟, poset.P, poset.le, θ, W, FinP] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl
      · exact hQM
      · exact h𝒟M
      · exact poset.P_mem
      · exact poset.le_mem
      · exact hθM
      · exact hWM
      · exact hFinPM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ,
        ForcingPoset.Le]; rfl) poset.P_mem
  have hStepDef : Definable3 M (fun _ Q Q' => Q' = stepSet Q) := by
    have hRaw2 : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        -- 0=n, 1=Q, 2=Q', 3=𝒟, 4=P, 5=le, 6=θ, 7=W, 8=FinP
        (∀ z ∈ ρ 2, z ∈ ρ 4 ∧ (z ∈ ρ 1 ∨
          (∃ p ∈ ρ 1, ∃ D ∈ ρ 3, z ∈ D ∧ ZFSet.pair z p ∈ ρ 5 ∧
            ∃ ξ ∈ ρ 6, ZFSet.pair ξ z ∈ ρ 7 ∧
              ∀ η ∈ ξ, ∀ z' ∈ ρ 4, ZFSet.pair η z' ∈ ρ 7 → ¬ (z' ∈ D ∧ ZFSet.pair z' p ∈ ρ 5)) ∨
          (∃ A ∈ ρ 8, (∀ x ∈ A, x ∈ ρ 1) ∧ (∀ x ∈ A, ZFSet.pair z x ∈ ρ 5) ∧
            ∃ ξ ∈ ρ 6, ZFSet.pair ξ z ∈ ρ 7 ∧
              ∀ η ∈ ξ, ∀ z' ∈ ρ 4, ZFSet.pair η z' ∈ ρ 7 → ¬ (∀ x ∈ A, ZFSet.pair z' x ∈ ρ 5)))) ∧
        (∀ z ∈ ρ 4, (z ∈ ρ 1 ∨
          (∃ p ∈ ρ 1, ∃ D ∈ ρ 3, z ∈ D ∧ ZFSet.pair z p ∈ ρ 5 ∧
            ∃ ξ ∈ ρ 6, ZFSet.pair ξ z ∈ ρ 7 ∧
              ∀ η ∈ ξ, ∀ z' ∈ ρ 4, ZFSet.pair η z' ∈ ρ 7 → ¬ (z' ∈ D ∧ ZFSet.pair z' p ∈ ρ 5)) ∨
          (∃ A ∈ ρ 8, (∀ x ∈ A, x ∈ ρ 1) ∧ (∀ x ∈ A, ZFSet.pair z x ∈ ρ 5) ∧
            ∃ ξ ∈ ρ 6, ZFSet.pair ξ z ∈ ρ 7 ∧
              ∀ η ∈ ξ, ∀ z' ∈ ρ 4, ZFSet.pair η z' ∈ ρ 7 → ¬ (∀ x ∈ A, ZFSet.pair z' x ∈ ρ 5))) →
          z ∈ ρ 2)) :=
      let sh : ℕ → ℕ | 0 => 0 | 1 => 2 | 2 => 4 | 3 => 5 | 4 => 6 | 5 => 7 | 6 => 8 | _ => 9
      (PureDelta0.ball 2 ((PureDelta0.mem 0 5).and (hStepRaw.reindex sh))).and
      (PureDelta0.ball 4 ((hStepRaw.reindex sh).imp (PureDelta0.mem 0 3)))
    obtain ⟨φ, _, hReal⟩ := hRaw2.exists_formula
    let σ : ℕ → ZFSet.{u} := fun
      | 0 => 𝒟 | 1 => poset.P | 2 => poset.le | 3 => θ | 4 => W | _ => FinP
    have hσ : ∀ i, σ i ∈ M := fun
      | 0 => h𝒟M | 1 => poset.P_mem | 2 => poset.le_mem | 3 => hθM | 4 => hWM | _ + 5 => hFinPM
    let mp : ℕ → ℕ | 0 => 0 | 1 => 2 | 2 => 4 | 3 => 1 | 4 => 3 | 5 => 5 | 6 => 7 | 7 => 9 | _ => 11
    refine ⟨φ.reindex mp, σ, hσ, fun ρ hρ => ?_⟩
    rw [realize_reindex]
    refine Iff.trans ?_ (hReal M TransitiveModel.trans _ (fun i =>
      interleave_mem hρ hσ (mp i))).symm
    have h1 : interleave ρ σ (mp 1) = ρ 1 := interleave_even ρ σ 1
    have h2 : interleave ρ σ (mp 2) = ρ 2 := interleave_even ρ σ 2
    have h3 : interleave ρ σ (mp 3) = 𝒟 := interleave_odd ρ σ 0
    have h4 : interleave ρ σ (mp 4) = poset.P := interleave_odd ρ σ 1
    have h5 : interleave ρ σ (mp 5) = poset.le := interleave_odd ρ σ 2
    have h6 : interleave ρ σ (mp 6) = θ := interleave_odd ρ σ 3
    have h7 : interleave ρ σ (mp 7) = W := interleave_odd ρ σ 4
    have h8 : interleave ρ σ (mp 8) = FinP := interleave_odd ρ σ 5
    dsimp only [Function.comp_apply]
    rw [h1, h2, h3, h4, h5, h6, h7, h8]
    constructor
    · intro hEq; rw [hEq]
      exact ⟨fun z hz => ZFSet.mem_sep.mp hz, fun z hz h => ZFSet.mem_sep.mpr ⟨hz, h⟩⟩
    · rintro ⟨ha, hb⟩
      exact ZFSet.ext fun z => ⟨fun hz => ZFSet.mem_sep.mpr (ha z hz),
        fun hz => let ⟨hzP, h⟩ := ZFSet.mem_sep.mp hz; hb z hzP h⟩
  exact ⟨hStepM, hStepDef⟩

/-- Helper for `b3_subposet_of_aleph1_sigmaCentred`: dense-witness closure `W1` injects into `ω₁^M`.
-/
private theorem b3_subposet_w1_inj {M : Set ZFSet.{u}} [TransitiveModel M]
    (poset : ForcingPoset M) {𝒟 θ W Qk : ZFSet.{u}}
    (h𝒟M : 𝒟 ∈ M) (h𝒟Inj1 : HasInjectionIn M 𝒟 (aleph1In M))
    (h𝒟Dense : ∀ D ∈ 𝒟, poset.IsDense D)
    (hθM : θ ∈ M) (hθOrd : ZFSet.IsOrdinal θ) (hWM : W ∈ M)
    (hWFunc : ZFSet.IsFunc θ poset.P W)
    (hWSurj : ∀ y ∈ poset.P, ∃ ξ ∈ θ, ZFSet.pair ξ y ∈ W)
    (hQkM : Qk ∈ M) (hQkSub : Qk ⊆ poset.P) (ih : HasInjectionIn M Qk (aleph1In M)) :
    let W1 := ZFSet.sep (fun z => ∃ p ∈ Qk, ∃ D ∈ 𝒟, z ∈ D ∧ poset.Le z p ∧
      ∃ ξ ∈ θ, ZFSet.pair ξ z ∈ W ∧ ∀ η ∈ ξ, ∀ z' ∈ poset.P, ZFSet.pair η z' ∈ W →
        ¬ (z' ∈ D ∧ poset.Le z' p)) poset.P
    W1 ∈ M ∧ HasInjectionIn M W1 (aleph1In M) := by
  have h1M : aleph1In M ∈ M := aleph1In_mem
  let W1 := ZFSet.sep (fun z => ∃ p ∈ Qk, ∃ D ∈ 𝒟, z ∈ D ∧ poset.Le z p ∧
      ∃ ξ ∈ θ, ZFSet.pair ξ z ∈ W ∧
        ∀ η ∈ ξ, ∀ z' ∈ poset.P, ZFSet.pair η z' ∈ W → ¬ (z' ∈ D ∧ poset.Le z' p)) poset.P
  have hW1M : W1 ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ p ∈ ρ 1, ∃ D ∈ ρ 2, ρ 0 ∈ D ∧ ZFSet.pair (ρ 0) p ∈ ρ 4 ∧
          ∃ ξ ∈ ρ 5, ZFSet.pair ξ (ρ 0) ∈ ρ 6 ∧
            ∀ η ∈ ξ, ∀ z' ∈ ρ 3, ZFSet.pair η z' ∈ ρ 6 → ¬ (z' ∈ D ∧ ZFSet.pair z' p ∈ ρ 4)) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.mem 2 0).and
        ((PureDelta0.pair_mem 2 1 6).and (PureDelta0.bex 7 ((PureDelta0.pair_mem 0 3 9).and
          (PureDelta0.ball 0 (PureDelta0.ball 7 ((PureDelta0.pair_mem 1 0 11).imp
            ((PureDelta0.mem 0 3).and (PureDelta0.pair_mem 0 4 9)).not))))))))
    have hD1 := hRaw.toDefinable1 (M := M) [Qk, 𝒟, poset.P, poset.le, θ, W] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl | rfl
      · exact hQkM
      · exact h𝒟M
      · exact poset.P_mem
      · exact poset.le_mem
      · exact hθM
      · exact hWM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ,
        ForcingPoset.Le]) poset.P_mem
  have hW1Inj : HasInjectionIn M W1 (aleph1In M) := by
    let g1 := ZFSet.sep (fun pr => ∃ p ∈ Qk, ∃ D ∈ 𝒟, ∃ z ∈ W1,
        pr = ZFSet.pair (ZFSet.pair p D) z ∧ z ∈ D ∧ poset.Le z p ∧
        ∃ ξ ∈ θ, ZFSet.pair ξ z ∈ W ∧
          ∀ η ∈ ξ, ∀ z' ∈ poset.P, ZFSet.pair η z' ∈ W → ¬ (z' ∈ D ∧ poset.Le z' p))
      (ZFSet.prod (ZFSet.prod Qk 𝒟) W1)
    have hg1M : g1 ∈ M := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ pD ∈ ρ 8, ∃ p ∈ ρ 1, ∃ D ∈ ρ 2, pD = ZFSet.pair p D ∧ ∃ z ∈ ρ 3,
            ρ 0 = ZFSet.pair pD z ∧ z ∈ D ∧ ZFSet.pair z p ∈ ρ 5 ∧
            ∃ ξ ∈ ρ 6, ZFSet.pair ξ z ∈ ρ 7 ∧
              ∀ η ∈ ξ, ∀ z' ∈ ρ 4, ZFSet.pair η z' ∈ ρ 7 → ¬ (z' ∈ D ∧ ZFSet.pair z' p ∈ ρ 5)) :=
        PureDelta0.bex 8 (PureDelta0.bex 2 (PureDelta0.bex 4 ((PureDelta0.isPair 1 0 2).and
          (PureDelta0.bex 6 ((PureDelta0.isPair 3 0 4).and ((PureDelta0.mem 0 1).and
            ((PureDelta0.pair_mem 0 2 9).and (PureDelta0.bex 10 ((PureDelta0.pair_mem 0 1 12).and
              (PureDelta0.ball 0 (PureDelta0.ball 10 ((PureDelta0.pair_mem 1 0 14).imp
                ((PureDelta0.mem 0 4).and (PureDelta0.pair_mem 0 5 12)).not))))))))))))
      have hD1 := hRaw.toDefinable1 (M := M) [Qk, 𝒟, W1, poset.P, poset.le, θ, W, ZFSet.prod Qk 𝒟]
        (fun z hz => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
          · exact hQkM
          · exact h𝒟M
          · exact hW1M
          · exact poset.P_mem
          · exact poset.le_mem
          · exact hθM
          · exact hWM
          · exact TransitiveModel.prod_mem hQkM h𝒟M)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
          List.getD_cons_succ, ForcingPoset.Le]
        exact ⟨fun ⟨_, _, p, hp, D, hD, hE, z, hz, hp2, h⟩ => ⟨p, hp, D, hD, z, hz, hE ▸ hp2, h⟩,
          fun ⟨p, hp, D, hD, z, hz, hp2, h⟩ => ⟨ZFSet.pair p D, ZFSet.pair_mem_prod.mpr ⟨hp, hD⟩,
            p, hp, D, hD, rfl, z, hz, hp2, h⟩⟩)
        (TransitiveModel.prod_mem (TransitiveModel.prod_mem hQkM h𝒟M) hW1M)
    have hSurj1 : HasSurjectionIn M (ZFSet.prod Qk 𝒟) W1 := by
      refine ⟨g1, hg1M, ⟨ZFSet.sep_subset, fun pD hpD => ?_⟩, fun z hzW1 => ?_⟩
      · obtain ⟨p, hpQ, D, hD𝒟, rfl⟩ := ZFSet.mem_prod.mp hpD
        obtain ⟨z₀, hz₀D, hz₀p⟩ := h𝒟Dense D hD𝒟 p (hQkSub hpQ)
        have hz₀P : z₀ ∈ poset.P := (ZFSet.pair_mem_prod.mp (poset.le_subset hz₀p)).1
        obtain ⟨ξ₀, hξ₀θ, hξ₀z₀⟩ := hWSurj z₀ hz₀P
        let S : Set Ordinal.{u} :=
          { rk | ∃ ξ ∈ θ, rk = ξ.rank ∧ ∃ z ∈ poset.P, ZFSet.pair ξ z ∈ W ∧ z ∈ D ∧ poset.Le z p }
        obtain ⟨ξ, hξθ, hξrk, z, hzP, hξz, hzD, hzp⟩ :=
          WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S
            ⟨ξ₀.rank, ξ₀, hξ₀θ, rfl, z₀, hz₀P, hξ₀z₀, hz₀D, hz₀p⟩
        have hMin : ∀ η ∈ ξ, ∀ z' ∈ poset.P, ZFSet.pair η z' ∈ W → ¬ (z' ∈ D ∧ poset.Le z' p) :=
          fun η hη z' hz' hηz' hG => WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) S
            ⟨η, hθOrd.isTransitive _ hξθ hη, rfl, z', hz', hηz', hG.1, hG.2⟩
            (hξrk ▸ ZFSet.rank_lt_of_mem hη)
        have hzW1 : z ∈ W1 := ZFSet.mem_sep.mpr ⟨hzP, p, hpQ, D, hD𝒟, hzD, hzp, ξ, hξθ, hξz, hMin⟩
        refine ⟨z, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hpD, hzW1⟩, p, hpQ, D, hD𝒟, z, hzW1,
          rfl, hzD, hzp, ξ, hξθ, hξz, hMin⟩, fun z' hz' => ?_⟩
        obtain ⟨_, p', _, D', _, _, hz'W, hp, hz'D, hz'p, ξ', hξ'θ, hξ'z',
          hMin'⟩ := ZFSet.mem_sep.mp hz'
        obtain ⟨hpD', rfl⟩ := ZFSet.pair_inj.mp hp
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpD'
        rcases ZFSet.IsOrdinal.mem_trichotomous (hθOrd.mem hξ'θ) (hθOrd.mem hξθ) with hlt | heq |
          hgt
        · exact (hMin ξ' hlt z' (ZFSet.sep_subset hz'W) hξ'z' ⟨hz'D, hz'p⟩).elim
        · exact (isFunction_of_isFunc hWFunc).2 ξ z' z (heq ▸ hξ'z') hξz
        · exact (hMin' ξ hgt z hzP hξz ⟨hzD, hzp⟩).elim
      · obtain ⟨_, p, hpQ, D, hD𝒟, hzD, hzp, ξ, hξθ, hξz, hMin⟩ := ZFSet.mem_sep.mp hzW1
        exact ⟨ZFSet.pair p D, ZFSet.pair_mem_prod.mpr ⟨hpQ, hD𝒟⟩, ZFSet.mem_sep.mpr
          ⟨ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hpQ, hD𝒟⟩, hzW1⟩, p, hpQ, D, hD𝒟,
            z, hzW1, rfl, hzD, hzp, ξ, hξθ, hξz, hMin⟩⟩
    exact hasInjectionIn_trans hW1M (TransitiveModel.prod_mem hQkM h𝒟M) h1M
      (hasInjectionIn_of_hasSurjectionIn hW1M (TransitiveModel.prod_mem hQkM h𝒟M) hSurj1)
      (hasInjectionIn_trans (TransitiveModel.prod_mem hQkM h𝒟M)
        (TransitiveModel.prod_mem h1M h1M) h1M
        (hasInjectionIn_prod_map hQkM h𝒟M h1M h1M ih h𝒟Inj1)
        (hasInjectionIn_card_prod_self h1M isCardinalIn_aleph1In omega_subset_aleph1In))
  exact ⟨hW1M, hW1Inj⟩

/-- Helper for `b3_subposet_of_aleph1_sigmaCentred`: finite-lower-bound closure `W2` injects into
`ω₁^M`. -/
private theorem b3_subposet_w2_inj {M : Set ZFSet.{u}} [TransitiveModel M]
    (poset : ForcingPoset M) {θ W Qk : ZFSet.{u}}
    (hθM : θ ∈ M) (hθOrd : ZFSet.IsOrdinal θ) (hWM : W ∈ M)
    (hWFunc : ZFSet.IsFunc θ poset.P W)
    (hQkM : Qk ∈ M) (ih : HasInjectionIn M Qk (aleph1In M)) :
    let FinQk := b3FinSubsetsIn M Qk
    let W2 := ZFSet.sep (fun z => ∃ A ∈ FinQk, (∀ x ∈ A, poset.Le z x) ∧
      ∃ ξ ∈ θ, ZFSet.pair ξ z ∈ W ∧ ∀ η ∈ ξ, ∀ z' ∈ poset.P, ZFSet.pair η z' ∈ W →
        ¬ (∀ x ∈ A, poset.Le z' x)) poset.P
    W2 ∈ M ∧ HasInjectionIn M W2 (aleph1In M) := by
  have h1M : aleph1In M ∈ M := aleph1In_mem
  let FinQk := b3FinSubsetsIn M Qk
  have hFinQkM : FinQk ∈ M := b3FinSubsetsIn_mem hQkM
  let W2 := ZFSet.sep (fun z => ∃ A ∈ FinQk, (∀ x ∈ A, poset.Le z x) ∧
      ∃ ξ ∈ θ, ZFSet.pair ξ z ∈ W ∧
        ∀ η ∈ ξ, ∀ z' ∈ poset.P, ZFSet.pair η z' ∈ W → ¬ (∀ x ∈ A, poset.Le z' x)) poset.P
  have hW2M : W2 ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ A ∈ ρ 1, (∀ x ∈ A, ZFSet.pair (ρ 0) x ∈ ρ 3) ∧
          ∃ ξ ∈ ρ 4, ZFSet.pair ξ (ρ 0) ∈ ρ 5 ∧
            ∀ η ∈ ξ, ∀ z' ∈ ρ 2, ZFSet.pair η z' ∈ ρ 5 → ¬ (∀ x ∈ A, ZFSet.pair z' x ∈ ρ 3)) :=
      PureDelta0.bex 1 ((PureDelta0.ball 0 (PureDelta0.pair_mem 2 0 5)).and
        (PureDelta0.bex 5 ((PureDelta0.pair_mem 0 2 7).and
          (PureDelta0.ball 0 (PureDelta0.ball 5 ((PureDelta0.pair_mem 1 0 9).imp
            (PureDelta0.ball 3 (PureDelta0.pair_mem 1 0 8)).not))))))
    have hD1 := hRaw.toDefinable1 (M := M) [FinQk, poset.P, poset.le, θ, W] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl
      · exact hFinQkM
      · exact poset.P_mem
      · exact poset.le_mem
      · exact hθM
      · exact hWM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ,
        ForcingPoset.Le]) poset.P_mem
  have hW2Inj : HasInjectionIn M W2 (aleph1In M) := by
    let FinGood := ZFSet.sep (fun A => ∃ z ∈ W2, (∀ x ∈ A, poset.Le z x) ∧
        ∃ ξ ∈ θ, ZFSet.pair ξ z ∈ W ∧
          ∀ η ∈ ξ, ∀ z' ∈ poset.P, ZFSet.pair η z' ∈ W → ¬ (∀ x ∈ A, poset.Le z' x)) FinQk
    have hFinGoodM : FinGood ∈ M := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ z ∈ ρ 1, (∀ x ∈ ρ 0, ZFSet.pair z x ∈ ρ 3) ∧
            ∃ ξ ∈ ρ 4, ZFSet.pair ξ z ∈ ρ 5 ∧
              ∀ η ∈ ξ, ∀ z' ∈ ρ 2, ZFSet.pair η z' ∈ ρ 5 → ¬ (∀ x ∈ ρ 0, ZFSet.pair z' x ∈ ρ 3)) :=
        PureDelta0.bex 1 ((PureDelta0.ball 1 (PureDelta0.pair_mem 1 0 5)).and
          (PureDelta0.bex 5 ((PureDelta0.pair_mem 0 1 7).and
            (PureDelta0.ball 0 (PureDelta0.ball 5 ((PureDelta0.pair_mem 1 0 9).imp
              (PureDelta0.ball 4 (PureDelta0.pair_mem 1 0 8)).not))))))
      have hD1 := hRaw.toDefinable1 (M := M) [W2, poset.P, poset.le, θ, W] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl
        · exact hW2M
        · exact poset.P_mem
        · exact poset.le_mem
        · exact hθM
        · exact hWM)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
          List.getD_cons_succ, ForcingPoset.Le]) hFinQkM
    let g2 := ZFSet.sep (fun pr => ∃ A ∈ FinGood, ∃ z ∈ W2, pr = ZFSet.pair A z ∧
        (∀ x ∈ A, poset.Le z x) ∧ ∃ ξ ∈ θ, ZFSet.pair ξ z ∈ W ∧
          ∀ η ∈ ξ, ∀ z' ∈ poset.P, ZFSet.pair η z' ∈ W → ¬ (∀ x ∈ A, poset.Le z' x))
      (ZFSet.prod FinGood W2)
    have hg2M : g2 ∈ M := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ A ∈ ρ 1, ∃ z ∈ ρ 2, ρ 0 = ZFSet.pair A z ∧
            (∀ x ∈ A, ZFSet.pair z x ∈ ρ 4) ∧ ∃ ξ ∈ ρ 5, ZFSet.pair ξ z ∈ ρ 6 ∧
              ∀ η ∈ ξ, ∀ z' ∈ ρ 3, ZFSet.pair η z' ∈ ρ 6 → ¬ (∀ x ∈ A, ZFSet.pair z' x ∈ ρ 4)) :=
        PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
          ((PureDelta0.ball 1 (PureDelta0.pair_mem 1 0 7)).and
            (PureDelta0.bex 7 ((PureDelta0.pair_mem 0 1 9).and
              (PureDelta0.ball 0 (PureDelta0.ball 7 ((PureDelta0.pair_mem 1 0 11).imp
                (PureDelta0.ball 4 (PureDelta0.pair_mem 1 0 10)).not))))))))
      have hD1 := hRaw.toDefinable1 (M := M) [FinGood, W2, poset.P, poset.le, θ, W] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl | rfl
        · exact hFinGoodM
        · exact hW2M
        · exact poset.P_mem
        · exact poset.le_mem
        · exact hθM
        · exact hWM)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
          List.getD_cons_succ, ForcingPoset.Le]) (TransitiveModel.prod_mem hFinGoodM hW2M)
    have hSurj2 : HasSurjectionIn M FinGood W2 := by
      refine ⟨g2, hg2M, ⟨ZFSet.sep_subset, fun A hAFG => ?_⟩, fun z hzW2 => ?_⟩
      · obtain ⟨_, z, hzW2, hzLe, ξ, hξθ, hξz, hMin⟩ := ZFSet.mem_sep.mp hAFG
        refine ⟨z, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hAFG, hzW2⟩, A, hAFG, z, hzW2,
          rfl, hzLe, ξ, hξθ, hξz, hMin⟩, fun z' hz' => ?_⟩
        obtain ⟨_, _, _, _, hz'W, hp, hz'Le, ξ', hξ'θ, hξ'z', hMin'⟩ := ZFSet.mem_sep.mp hz'
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
        rcases ZFSet.IsOrdinal.mem_trichotomous (hθOrd.mem hξ'θ) (hθOrd.mem hξθ) with hlt | heq |
          hgt
        · exact (hMin ξ' hlt z' (ZFSet.sep_subset hz'W) hξ'z' hz'Le).elim
        · exact (isFunction_of_isFunc hWFunc).2 ξ z' z (heq ▸ hξ'z') hξz
        · exact (hMin' ξ hgt z (ZFSet.sep_subset hzW2) hξz hzLe).elim
      · obtain ⟨_, A, hAFinQk, hzLe, ξ, hξθ, hξz, hMin⟩ := ZFSet.mem_sep.mp hzW2
        have hAFG : A ∈ FinGood := ZFSet.mem_sep.mpr ⟨hAFinQk, z, hzW2, hzLe, ξ, hξθ, hξz, hMin⟩
        exact ⟨A, hAFG, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hAFG, hzW2⟩, A, hAFG, z, hzW2,
          rfl, hzLe, ξ, hξθ, hξz, hMin⟩⟩
    exact hasInjectionIn_trans hW2M hFinGoodM h1M
      (hasInjectionIn_of_hasSurjectionIn hW2M hFinGoodM hSurj2)
      (hasInjectionIn_trans hFinGoodM hFinQkM h1M
        (hasInjectionIn_of_subset hFinGoodM ZFSet.sep_subset)
        (b3_hasInjectionIn_finSubsetsIn hQkM h1M isCardinalIn_aleph1In omega_subset_aleph1In ih))
  exact ⟨hW2M, hW2Inj⟩

/-- Elementary subposet reduction for `σ`-centred posets: given ANY `σ`-centred `poset` in `M`
and `𝒟 ∈ M` with `𝒟 ↪ ω₁^M` of dense subsets, there exists a `σ`-centred subposet `P' ⊆ poset.P`
with `poset.one ∈ P'`, `P' ↪ ω₁^M`, and `D ∩ P'` dense in `P'` for all `D ∈ 𝒟`. -/
private theorem b3_subposet_of_aleph1_sigmaCentred {M : Set ZFSet.{u}} [TransitiveModel M]
    (poset : ForcingPoset M)
    {𝒟 : ZFSet.{u}} (h𝒟M : 𝒟 ∈ M) (h𝒟Inj1 : HasInjectionIn M 𝒟 (aleph1In M))
    (h𝒟Dense : ∀ D ∈ 𝒟, poset.IsDense D) :
    ∃ P' ∈ M, P' ⊆ poset.P ∧ poset.one ∈ P' ∧ HasInjectionIn M P' (aleph1In M) ∧
      (∀ D ∈ 𝒟, ∀ p ∈ P', ∃ q ∈ P', q ∈ D ∧ poset.Le q p) ∧
      (∀ A ∈ b3FinSubsetsIn M P', (∃ r ∈ poset.P, ∀ x ∈ A, poset.Le r x) →
        ∃ r ∈ P', ∀ x ∈ A, poset.Le r x) := by
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  obtain ⟨θ, hθM, hθOrd, W, hWM, hWFunc, hWSurj⟩ := TransitiveModel.choice poset.P_mem
  let PP := TransitiveModel.powersetIn M poset.P
  have hPPM : PP ∈ M := TransitiveModel.powersetIn_mem poset.P_mem
  let FinP := b3FinSubsetsIn M poset.P
  have hFinPM : FinP ∈ M := b3FinSubsetsIn_mem poset.P_mem
  -- One closure step `Q ↦ Q ∪ W1(Q) ∪ W2(Q)` inside `PP`!
  let stepSet (Q : ZFSet.{u}) : ZFSet.{u} :=
    ZFSet.sep (fun z => z ∈ Q ∨
      (∃ p ∈ Q, ∃ D ∈ 𝒟, z ∈ D ∧ poset.Le z p ∧
        ∃ ξ ∈ θ, ZFSet.pair ξ z ∈ W ∧
          ∀ η ∈ ξ, ∀ z' ∈ poset.P, ZFSet.pair η z' ∈ W → ¬ (z' ∈ D ∧ poset.Le z' p)) ∨
      (∃ A ∈ FinP, A ⊆ Q ∧ (∀ x ∈ A, poset.Le z x) ∧
        ∃ ξ ∈ θ, ZFSet.pair ξ z ∈ W ∧
          ∀ η ∈ ξ, ∀ z' ∈ poset.P, ZFSet.pair η z' ∈ W → ¬ (∀ x ∈ A, poset.Le z' x))) poset.P
  obtain ⟨hStepM, hStepDef⟩ := b3_subposet_step_def poset h𝒟M hθM hWM
  have hQ0In : ({poset.one} : ZFSet.{u}) ∈ PP := (TransitiveModel.mem_powersetIn poset.P_mem).mpr
    ⟨TransitiveModel.singleton_mem poset.one_mem,
      fun x hx => ZFSet.mem_singleton.mp hx ▸ poset.one_mem_P⟩
  obtain ⟨seq, hSeqIn, hSeq0, hSeqSucc⟩ := exists_omega_chain_of_step hPPM hQ0In hStepDef
    (fun _ _ Q hQPP => ⟨stepSet Q, (TransitiveModel.mem_powersetIn poset.P_mem).mpr
      ⟨hStepM Q (TransitiveModel.trans hPPM hQPP), ZFSet.sep_subset⟩, rfl⟩)
  obtain ⟨hSeqM, hSeqFunc⟩ := (TransitiveModel.mem_funsIn hW hPPM).mp hSeqIn
  let P' := ZFSet.sUnion (ran seq)
  have hP'M : P' ∈ M := TransitiveModel.sUnion_mem (ran_mem hSeqM)
  have hStageMem : ∀ k : ℕ, apply seq (zfNat k) ∈ M ∧ apply seq (zfNat k) ⊆ poset.P := fun k =>
    (TransitiveModel.mem_powersetIn poset.P_mem).mp
      (apply_mem_codomain hSeqFunc (zfNat_mem_omega k))
  have hStageMono : ∀ j k : ℕ, j ≤ k → apply seq (zfNat j) ⊆ apply seq (zfNat k) := by
    intro j k hjk
    induction hjk with
    | refl => exact fun _ h => h
    | @step m _ ih =>
      intro z hz
      rw [hSeqSucc m]
      exact ZFSet.mem_sep.mpr ⟨(hStageMem m).2 (ih hz), Or.inl (ih hz)⟩
  have hP'Mem : ∀ z, z ∈ P' ↔ ∃ k : ℕ, z ∈ apply seq (zfNat k) := fun z => by
    simp only [P', ZFSet.mem_sUnion, mem_ran]
    constructor
    · rintro ⟨Q, ⟨n, hnQ⟩, hzQ⟩
      obtain ⟨k, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (hSeqFunc.1 hnQ)).1
      exact ⟨k, apply_eq_of_mem (isFunction_of_isFunc hSeqFunc) hnQ ▸ hzQ⟩
    · rintro ⟨k, hzk⟩
      exact ⟨apply seq (zfNat k), ⟨zfNat k, pair_apply_mem (isFunction_of_isFunc hSeqFunc)
        ((dom_eq_of_isFunc hSeqFunc).symm ▸ zfNat_mem_omega k)⟩, hzk⟩
  -- Prove each stage `apply seq (zfNat k) ↪ ω₁^M`!
  have hStageInj : ∀ k : ℕ, HasInjectionIn M (apply seq (zfNat k)) (aleph1In M) := by
    intro k
    induction k with
    | zero =>
      change HasInjectionIn M (apply seq ∅) (aleph1In M)
      rw [hSeq0]
      exact hasInjectionIn_trans (TransitiveModel.singleton_mem poset.one_mem) hW h1M
        (isCountableIn_singleton poset.one_mem) (hasInjectionIn_of_subset hW omega_subset_aleph1In)
    | succ k ih =>
      let Qk := apply seq (zfNat k)
      have hQkM := (hStageMem k).1
      have hQkSub := (hStageMem k).2
      have hEq : apply seq (zfNat (k + 1)) = stepSet Qk := hSeqSucc k
      rw [hEq]
      -- Split `stepSet Qk` into `Qk ∪ W1 ∪ W2`, each injecting into `ω₁^M`!
      let W1 := ZFSet.sep (fun z => ∃ p ∈ Qk, ∃ D ∈ 𝒟, z ∈ D ∧ poset.Le z p ∧
          ∃ ξ ∈ θ, ZFSet.pair ξ z ∈ W ∧ ∀ η ∈ ξ, ∀ z' ∈ poset.P, ZFSet.pair η z' ∈ W →
            ¬ (z' ∈ D ∧ poset.Le z' p)) poset.P
      obtain ⟨hW1M, hW1Inj⟩ := b3_subposet_w1_inj poset h𝒟M h𝒟Inj1 h𝒟Dense hθM hθOrd hWM hWFunc
        hWSurj hQkM hQkSub ih
      let FinQk := b3FinSubsetsIn M Qk
      let W2 := ZFSet.sep (fun z => ∃ A ∈ FinQk, (∀ x ∈ A, poset.Le z x) ∧
          ∃ ξ ∈ θ, ZFSet.pair ξ z ∈ W ∧ ∀ η ∈ ξ, ∀ z' ∈ poset.P, ZFSet.pair η z' ∈ W →
            ¬ (∀ x ∈ A, poset.Le z' x)) poset.P
      obtain ⟨hW2M, hW2Inj⟩ := b3_subposet_w2_inj poset hθM hθOrd hWM hWFunc hQkM ih
      have hSubStep : stepSet Qk ⊆ (Qk ∪ W1) ∪ W2 := fun z hz => by
        obtain ⟨hzP, hQ | h1 | ⟨A, hAFinP, hAQ, hRest⟩⟩ := ZFSet.mem_sep.mp hz
        · exact ZFSet.mem_union.mpr (Or.inl (ZFSet.mem_union.mpr (Or.inl hQ)))
        · exact ZFSet.mem_union.mpr (Or.inl (ZFSet.mem_union.mpr (Or.inr (ZFSet.mem_sep.mpr ⟨hzP,
            h1⟩))))
        · obtain ⟨hAM, _, hAFin⟩ := (mem_b3FinSubsetsIn poset.P_mem).mp hAFinP
          exact ZFSet.mem_union.mpr (Or.inr (ZFSet.mem_sep.mpr ⟨hzP, A,
            (mem_b3FinSubsetsIn hQkM).mpr ⟨hAM, hAQ, hAFin⟩, hRest⟩))
      exact hasInjectionIn_trans (hStepM Qk hQkM)
        (TransitiveModel.union_mem (TransitiveModel.union_mem hQkM hW1M) hW2M) h1M
        (hasInjectionIn_of_subset (hStepM Qk hQkM) hSubStep)
        (hasInjectionIn_union_aleph1 (TransitiveModel.union_mem hQkM hW1M) hW2M
          (hasInjectionIn_union_aleph1 hQkM hW1M ih hW1Inj) hW2Inj)
  have hP'Inj : HasInjectionIn M P' (aleph1In M) := by
    have hRanInj : HasInjectionIn M (ran seq) (aleph1In M) := by
      have hSeqF : ZFSet.IsFunc ZFSet.omega (ran seq) seq :=
        ⟨fun pr hpr => by
          obtain ⟨n, hn, Q, _, rfl⟩ := ZFSet.mem_prod.mp (hSeqFunc.1 hpr)
          exact ZFSet.pair_mem_prod.mpr ⟨hn, mem_ran.mpr ⟨n, hpr⟩⟩, hSeqFunc.2⟩
      exact hasInjectionIn_trans (ran_mem hSeqM) hW h1M
        (hasInjectionIn_of_hasSurjectionIn (ran_mem hSeqM) hW ⟨seq, hSeqM, hSeqF, fun Q hQ =>
          let ⟨n, hnQ⟩ := mem_ran.mp hQ; ⟨n, (ZFSet.pair_mem_prod.mp (hSeqF.1 hnQ)).1, hnQ⟩⟩)
        (hasInjectionIn_of_subset hW omega_subset_aleph1In)
    exact hasInjectionIn_sUnion_of_aleph1 (ran_mem hSeqM) hRanInj fun Q hQ => by
      obtain ⟨n, hnQ⟩ := mem_ran.mp hQ
      obtain ⟨k, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (hSeqFunc.1 hnQ)).1
      exact apply_eq_of_mem (isFunction_of_isFunc hSeqFunc) hnQ ▸ hStageInj k
  refine ⟨P', hP'M, fun z hz => let ⟨k, hzk⟩ := (hP'Mem z).mp hz; (hStageMem k).2 hzk,
    (hP'Mem _).mpr ⟨0, hSeq0.symm ▸ ZFSet.mem_singleton.mpr rfl⟩, hP'Inj,
    fun D hD𝒟 p hpP' => ?_, fun A hAFinP' ⟨r₀, hr₀P, hr₀Le⟩ => ?_⟩
  · obtain ⟨k, hpk⟩ := (hP'Mem p).mp hpP'
    obtain ⟨z₀, hz₀D, hz₀p⟩ := h𝒟Dense D hD𝒟 p ((hStageMem k).2 hpk)
    have hz₀P : z₀ ∈ poset.P := (ZFSet.pair_mem_prod.mp (poset.le_subset hz₀p)).1
    obtain ⟨ξ₀, hξ₀θ, hξ₀z₀⟩ := hWSurj z₀ hz₀P
    let S : Set Ordinal.{u} :=
      { rk | ∃ ξ ∈ θ, rk = ξ.rank ∧ ∃ z ∈ poset.P, ZFSet.pair ξ z ∈ W ∧ z ∈ D ∧ poset.Le z p }
    obtain ⟨ξ, hξθ, hξrk, z, hzP, hξz, hzD, hzp⟩ :=
      WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S
        ⟨ξ₀.rank, ξ₀, hξ₀θ, rfl, z₀, hz₀P, hξ₀z₀, hz₀D, hz₀p⟩
    refine ⟨z, (hP'Mem z).mpr ⟨k + 1, ?_⟩, hzD, hzp⟩
    rw [hSeqSucc k]
    exact ZFSet.mem_sep.mpr ⟨hzP, Or.inr (Or.inl ⟨p, hpk, D, hD𝒟, hzD, hzp, ξ, hξθ, hξz,
      fun η hη z' hz' hηz' hG => WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) S
        ⟨η, hθOrd.isTransitive _ hξθ hη, rfl, z', hz', hηz', hG.1, hG.2⟩
        (hξrk ▸ ZFSet.rank_lt_of_mem hη)⟩)⟩
  · -- Every finite `A ⊆ P'` is contained in `apply seq (zfNat m)` for some `m : ℕ`!
    obtain ⟨hAM, hAP', n, f, hfM, hfBij⟩ := (mem_b3FinSubsetsIn hP'M).mp hAFinP'
    have hBoundA : ∀ (sz : ℕ) (B g : ZFSet.{u}), B ∈ M → B ⊆ P' → g ∈ M →
        IsBijection (zfNat sz) B g → ∃ m : ℕ, B ⊆ apply seq (zfNat m) := by
      intro sz
      induction sz with
      | zero =>
        intro B g _ _ _ hgBij
        refine ⟨0, fun x hx => ?_⟩
        obtain ⟨i, hi, _⟩ := hgBij.2.2 x hx; exact (ZFSet.notMem_empty _ hi).elim
      | succ k ih =>
        intro B g hBM hBP' hgM hgBij
        obtain ⟨y₀, hy₀B, hB'M, hg'M, hg'Bij⟩ := b3_isBijection_sdiff_singleton hBM hgM hgBij
        obtain ⟨m₁, hm₁⟩ := ih (B \ {y₀}) (restrict g (zfNat k)) hB'M
          (fun x hx => hBP' (ZFSet.mem_sdiff.mp hx).1) hg'M hg'Bij
        obtain ⟨m₀, hm₀⟩ := (hP'Mem y₀).mp (hBP' hy₀B)
        refine ⟨max m₀ m₁, fun x hx => ?_⟩
        by_cases hEq : x = y₀
        · exact hStageMono m₀ (max m₀ m₁) (le_max_left _ _) (hEq ▸ hm₀)
        · exact hStageMono m₁ (max m₀ m₁) (le_max_right _ _)
            (hm₁ (ZFSet.mem_sdiff.mpr ⟨hx, fun h => hEq (ZFSet.mem_singleton.mp h)⟩))
    obtain ⟨m, hmSub⟩ := hBoundA n A f hAM hAP' hfM hfBij
    obtain ⟨ξ₀, hξ₀θ, hξ₀r₀⟩ := hWSurj r₀ hr₀P
    let S : Set Ordinal.{u} :=
      { rk | ∃ ξ ∈ θ, rk = ξ.rank ∧ ∃ z ∈ poset.P, ZFSet.pair ξ z ∈ W ∧ ∀ x ∈ A, poset.Le z x }
    obtain ⟨ξ, hξθ, hξrk, z, hzP, hξz, hzLe⟩ :=
      WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S
        ⟨ξ₀.rank, ξ₀, hξ₀θ, rfl, r₀, hr₀P, hξ₀r₀, hr₀Le⟩
    refine ⟨z, (hP'Mem z).mpr ⟨m + 1, ?_⟩, hzLe⟩
    rw [hSeqSucc m]
    have hAFinP : A ∈ FinP := (mem_b3FinSubsetsIn poset.P_mem).mpr
      ⟨hAM, fun x hx => (hStageMem m).2 (hmSub hx), n, f, hfM, hfBij⟩
    exact ZFSet.mem_sep.mpr ⟨hzP, Or.inr (Or.inr ⟨A, hAFinP, hmSub, hzLe, ξ, hξθ, hξz,
      fun η hη z' hz' hηz' hG => WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) S
        ⟨η, hθOrd.isTransitive _ hξθ hη, rfl, z', hz', hηz', hG⟩
        (hξrk ▸ ZFSet.rank_lt_of_mem hη)⟩)⟩

/-- `b3MAaleph1SigmaCentred ∧ 𝔠 = ℵ₂` implies full `MartinAxiomSigmaCentredIn`! -/
private theorem b3_ma_aleph1_sc_and_c2_implies_martinAxiomSigmaCentredIn
    {M : Set ZFSet.{u}} [TransitiveModel M]
    (hMA : b3MAaleph1SigmaCentred M) (hC2 : ContinuumEqAleph2In M) :
    MartinAxiomSigmaCentredIn M := by
  have hPW := TransitiveModel.powersetIn_mem (M := M) TransitiveModel.omega_mem
  have h1M : aleph1In M ∈ M := aleph1In_mem
  intro poset hSC 𝒟 h𝒟M h𝒟Lt h𝒟Dense
  have h𝒟Inj1 : HasInjectionIn M 𝒟 (aleph1In M) := by
    by_contra hNo
    exact h𝒟Lt (hasInjectionIn_trans hPW aleph2In_mem h𝒟M hC2.2
      (hasInjectionIn_cardSuccIn_of_not_hasInjectionIn h𝒟M h1M hNo))
  obtain ⟨P', hP'M, hP'SubP, hOneP', hP'Inj1, hP'Dense, hP'FinLB⟩ :=
    b3_subposet_of_aleph1_sigmaCentred poset h𝒟M h𝒟Inj1 h𝒟Dense
  let le' := poset.le ∩ ZFSet.prod P' P'
  let poset' : ForcingPoset M := {
    P := P'
    le := le'
    one := poset.one
    P_mem := hP'M
    le_mem := TransitiveModel.inter_mem poset.le_mem (TransitiveModel.prod_mem hP'M hP'M)
    one_mem := poset.one_mem
    one_mem_P := hOneP'
    le_subset := fun _ h => (ZFSet.mem_inter.mp h).2
    le_refl := fun p hp => ZFSet.mem_inter.mpr ⟨poset.le_refl p (hP'SubP hp),
      ZFSet.pair_mem_prod.mpr ⟨hp, hp⟩⟩
    le_trans := fun p q r h1 h2 => ZFSet.mem_inter.mpr
      ⟨poset.le_trans (ZFSet.mem_inter.mp h1).1 (ZFSet.mem_inter.mp h2).1,
       ZFSet.pair_mem_prod.mpr ⟨(ZFSet.pair_mem_prod.mp (ZFSet.mem_inter.mp h1).2).1,
         (ZFSet.pair_mem_prod.mp (ZFSet.mem_inter.mp h2).2).2⟩⟩
    le_one := fun p hp => ZFSet.mem_inter.mpr ⟨poset.le_one p (hP'SubP hp),
      ZFSet.pair_mem_prod.mpr ⟨hp, hOneP'⟩⟩ }
  -- `poset'` is `σ`-centred (covered by `{ C ∩ P' | C ∈ 𝒞 }`)!
  have hSC' : IsSigmaCentredIn M poset' := by
    obtain ⟨𝒞, h𝒞M, h𝒞Cnt, hCentred, hCov⟩ := hSC
    let PP' := TransitiveModel.powersetIn M P'
    have hPP'M : PP' ∈ M := TransitiveModel.powersetIn_mem hP'M
    let mapC := ZFSet.sep (fun pr => ∃ C ∈ 𝒞, ∃ C' ∈ PP', pr = ZFSet.pair C C' ∧
        (∀ x ∈ C', x ∈ C ∧ x ∈ P') ∧ ∀ x ∈ C, x ∈ P' → x ∈ C') (ZFSet.prod 𝒞 PP')
    have hMapCM : mapC ∈ M := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ C ∈ ρ 1, ∃ C' ∈ ρ 2, ρ 0 = ZFSet.pair C C' ∧
            (∀ x ∈ C', x ∈ C ∧ x ∈ ρ 3) ∧ ∀ x ∈ C, x ∈ ρ 3 → x ∈ C') :=
        PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
          ((PureDelta0.ball 0 ((PureDelta0.mem 0 2).and (PureDelta0.mem 0 6))).and
           (PureDelta0.ball 1 ((PureDelta0.mem 0 6).imp (PureDelta0.mem 0 1))))))
      have hD1 := hRaw.toDefinable1 (M := M) [𝒞, PP', P'] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl <;> assumption)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
        (TransitiveModel.prod_mem h𝒞M hPP'M)
    let 𝒞' := ran mapC
    have h𝒞'M : 𝒞' ∈ M := ran_mem hMapCM
    have hMapFunc : ZFSet.IsFunc 𝒞 𝒞' mapC :=
      ⟨fun z hz => by
        obtain ⟨C, hC, C', _, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.sep_subset hz)
        exact ZFSet.pair_mem_prod.mpr ⟨hC, mem_ran.mpr ⟨C, hz⟩⟩,
       fun C hC => by
        have hCM := TransitiveModel.trans h𝒞M hC
        have hIn : C ∩ P' ∈ PP' := (TransitiveModel.mem_powersetIn hP'M).mpr
          ⟨TransitiveModel.inter_mem hCM hP'M, fun x hx => (ZFSet.mem_inter.mp hx).2⟩
        refine ⟨C ∩ P', ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hC, hIn⟩, C, hC, C ∩ P', hIn,
          rfl,
          fun x hx => ZFSet.mem_inter.mp hx, fun x hx1 hx2 => ZFSet.mem_inter.mpr ⟨hx1, hx2⟩⟩,
          fun C' hC' => ?_⟩
        obtain ⟨_, _, _, _, _, hp, h1, h2⟩ := ZFSet.mem_sep.mp hC'
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
        exact ZFSet.ext fun x => ⟨fun hx => ZFSet.mem_inter.mpr (h1 x hx),
          fun hx => let ⟨a, b⟩ := ZFSet.mem_inter.mp hx; h2 x a b⟩⟩
    have h𝒞'Cnt : IsCountableIn M 𝒞' := isCountableIn_of_hasInjectionIn h𝒞'M h𝒞M
      (hasInjectionIn_of_hasSurjectionIn h𝒞'M h𝒞M ⟨mapC, hMapCM, hMapFunc, fun C' hC' =>
        let ⟨C, hCC'⟩ := mem_ran.mp hC'
        ⟨C, (ZFSet.pair_mem_prod.mp (hMapFunc.1 hCC')).1, hCC'⟩⟩) h𝒞Cnt
    refine ⟨𝒞', h𝒞'M, h𝒞'Cnt, fun C' hC' => ?_, fun p hpP' => ?_⟩
    · obtain ⟨C, hCC'⟩ := mem_ran.mp hC'
      obtain ⟨_, _, hC𝒞, _, hC'In, hp, h1, _⟩ := ZFSet.mem_sep.mp hCC'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      have hC'Sub : C' ⊆ P' := ((TransitiveModel.mem_powersetIn hP'M).mp hC'In).2
      refine ⟨hC'Sub, fun A hAM hAC' hAFin => ?_⟩
      obtain ⟨r₀, hr₀P, hr₀Le⟩ := (hCentred C hC𝒞).2 A hAM (fun x hx => (h1 x (hAC' hx)).1) hAFin
      obtain ⟨r, hrP', hrLe⟩ := hP'FinLB A
        ((mem_b3FinSubsetsIn hP'M).mpr ⟨hAM, fun x hx => hC'Sub (hAC' hx), hAFin⟩) ⟨r₀, hr₀P, hr₀Le⟩
      exact ⟨r, hrP', fun x hx => ZFSet.mem_inter.mpr
        ⟨hrLe x hx, ZFSet.pair_mem_prod.mpr ⟨hrP', hC'Sub (hAC' hx)⟩⟩⟩
    · obtain ⟨C, hC𝒞, hpC⟩ := hCov p (hP'SubP hpP')
      obtain ⟨C', hCC', _⟩ := hMapFunc.2 C hC𝒞
      obtain ⟨_, _, _, _, _, hp, _, h2⟩ := ZFSet.mem_sep.mp hCC'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      exact ⟨C', mem_ran.mpr ⟨C, hCC'⟩, h2 p hpC hpP'⟩
  -- Restrict `𝒟` to `𝒟' = { D ∩ P' | D ∈ 𝒟 }`!
  let PP' := TransitiveModel.powersetIn M P'
  have hPP'M : PP' ∈ M := TransitiveModel.powersetIn_mem hP'M
  let mapD := ZFSet.sep (fun pr => ∃ D ∈ 𝒟, ∃ D' ∈ PP', pr = ZFSet.pair D D' ∧
      (∀ x ∈ D', x ∈ D ∧ x ∈ P') ∧ ∀ x ∈ D, x ∈ P' → x ∈ D') (ZFSet.prod 𝒟 PP')
  have hMapDM : mapD ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ D ∈ ρ 1, ∃ D' ∈ ρ 2, ρ 0 = ZFSet.pair D D' ∧
          (∀ x ∈ D', x ∈ D ∧ x ∈ ρ 3) ∧ ∀ x ∈ D, x ∈ ρ 3 → x ∈ D') :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        ((PureDelta0.ball 0 ((PureDelta0.mem 0 2).and (PureDelta0.mem 0 6))).and
         (PureDelta0.ball 1 ((PureDelta0.mem 0 6).imp (PureDelta0.mem 0 1))))))
    have hD1 := hRaw.toDefinable1 (M := M) [𝒟, PP', P'] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.prod_mem h𝒟M hPP'M)
  let 𝒟' := ran mapD
  have h𝒟'M : 𝒟' ∈ M := ran_mem hMapDM
  have hMapDFunc : ZFSet.IsFunc 𝒟 𝒟' mapD :=
    ⟨fun z hz => by
      obtain ⟨D, hD, D', _, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.sep_subset hz)
      exact ZFSet.pair_mem_prod.mpr ⟨hD, mem_ran.mpr ⟨D, hz⟩⟩,
     fun D hD => by
      have hDM := TransitiveModel.trans h𝒟M hD
      have hIn : D ∩ P' ∈ PP' := (TransitiveModel.mem_powersetIn hP'M).mpr
        ⟨TransitiveModel.inter_mem hDM hP'M, fun x hx => (ZFSet.mem_inter.mp hx).2⟩
      refine ⟨D ∩ P', ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hD, hIn⟩, D, hD, D ∩ P', hIn, rfl,
        fun x hx => ZFSet.mem_inter.mp hx, fun x hx1 hx2 => ZFSet.mem_inter.mpr ⟨hx1, hx2⟩⟩,
        fun D' hD' => ?_⟩
      obtain ⟨_, _, _, _, _, hp, h1, h2⟩ := ZFSet.mem_sep.mp hD'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      exact ZFSet.ext fun x => ⟨fun hx => ZFSet.mem_inter.mpr (h1 x hx),
        fun hx => let ⟨a, b⟩ := ZFSet.mem_inter.mp hx; h2 x a b⟩⟩
  have h𝒟'Inj1 : HasInjectionIn M 𝒟' (aleph1In M) :=
    hasInjectionIn_trans h𝒟'M h𝒟M h1M
      (hasInjectionIn_of_hasSurjectionIn h𝒟'M h𝒟M ⟨mapD, hMapDM, hMapDFunc, fun D' hD' =>
        let ⟨D, hDD'⟩ := mem_ran.mp hD'
        ⟨D, (ZFSet.pair_mem_prod.mp (hMapDFunc.1 hDD')).1, hDD'⟩⟩) h𝒟Inj1
  have h𝒟'Dense : ∀ D' ∈ 𝒟', poset'.IsDense D' := fun D' hD' p hpP' => by
    obtain ⟨D, hDD'⟩ := mem_ran.mp hD'
    obtain ⟨_, _, hD𝒟, _, _, hp, _, h2⟩ := ZFSet.mem_sep.mp hDD'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    obtain ⟨q, hqP', hqD, hqp⟩ := hP'Dense D hD𝒟 p hpP'
    exact ⟨q, h2 q hqD hqP', ZFSet.mem_inter.mpr ⟨hqp, ZFSet.pair_mem_prod.mpr ⟨hqP', hpP'⟩⟩⟩
  obtain ⟨H', hH'M, hH'Sub, hOneH', _, hH'Dir, hH'Meet⟩ :=
    hMA poset' hSC' hP'Inj1 𝒟' h𝒟'M h𝒟'Inj1 h𝒟'Dense
  -- Take upward closure `H := { q ∈ poset.P | ∃ p ∈ H', p ≤ q }`!
  let H := ZFSet.sep (fun q => ∃ p ∈ H', poset.Le p q) poset.P
  have hHM : H ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ∃ p ∈ ρ 1, ZFSet.pair p (ρ 0) ∈ ρ 2) :=
      PureDelta0.bex 1 (PureDelta0.pair_mem 0 1 3)
    have hD1 := hRaw.toDefinable1 (M := M) [H', poset.le] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl
      · exact hH'M
      · exact poset.le_mem)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ,
        ForcingPoset.Le]) poset.P_mem
  refine ⟨H, hHM, ZFSet.sep_subset,
    ZFSet.mem_sep.mpr ⟨poset.one_mem_P, poset.one, hOneH', poset.le_refl _ poset.one_mem_P⟩,
    fun p hpH q hqP hpq => let ⟨_, r, hrH', hrp⟩ := ZFSet.mem_sep.mp hpH
      ZFSet.mem_sep.mpr ⟨hqP, r, hrH', poset.le_trans hrp hpq⟩,
    fun p hpH q hqH => by
      obtain ⟨_, p', hp'H', hp'p⟩ := ZFSet.mem_sep.mp hpH
      obtain ⟨_, q', hq'H', hq'q⟩ := ZFSet.mem_sep.mp hqH
      obtain ⟨r, hrH', hrp', hrq'⟩ := hH'Dir p' hp'H' q' hq'H'
      have hrP : r ∈ poset.P := hP'SubP (hH'Sub hrH')
      exact ⟨r, ZFSet.mem_sep.mpr ⟨hrP, r, hrH', poset.le_refl r hrP⟩,
        poset.le_trans (ZFSet.mem_inter.mp hrp').1 hp'p,
        poset.le_trans (ZFSet.mem_inter.mp hrq').1 hq'q⟩,
    fun D hD𝒟 => ?_⟩
  obtain ⟨D', hDD', _⟩ := hMapDFunc.2 D hD𝒟
  obtain ⟨p, hpH', hpD'⟩ := hH'Meet D' (mem_ran.mpr ⟨D, hDD'⟩)
  obtain ⟨_, _, _, _, _, hp, h1, _⟩ := ZFSet.mem_sep.mp hDD'
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
  have hpP : p ∈ poset.P := hP'SubP (hH'Sub hpH')
  exact ⟨p, ZFSet.mem_sep.mpr ⟨hpP, p, hpH', poset.le_refl p hpP⟩, (h1 p hpD').1⟩

/-- Hechler forcing poset `𝔻(ℱ)` for a family `ℱ ⊆ ω^ω` inside `M`: conditions are pairs
`(s, A) ∈ finSeqs ω × b3FinSubsetsIn M ℱ`, ordered by `(s', A') ≤ (s, A)` iff `s ⊆ s'`,
`A ⊆ A'`, and `∀ n ∈ dom s' \ dom s, ∀ f ∈ A, f(n) ∈ s'(n)`. -/
private def b3HechlerPoset (M : Set ZFSet.{u}) [TransitiveModel M] {ℱ : ZFSet.{u}}
    (hℱM : ℱ ∈ M) : ForcingPoset M where
  P := ZFSet.prod (finSeqs ZFSet.omega) (b3FinSubsetsIn M ℱ)
  le := ZFSet.sep (fun pr =>
      ∃ s' ∈ finSeqs ZFSet.omega, ∃ A' ∈ b3FinSubsetsIn M ℱ,
      ∃ s ∈ finSeqs ZFSet.omega, ∃ A ∈ b3FinSubsetsIn M ℱ,
        pr = ZFSet.pair (ZFSet.pair s' A') (ZFSet.pair s A) ∧
        s ⊆ s' ∧ A ⊆ A' ∧
        ∀ n ∈ dom s', n ∉ dom s → ∀ f ∈ A, ∀ y₁ ∈ ZFSet.omega, ∀ y₂ ∈ ZFSet.omega,
          ZFSet.pair n y₁ ∈ f → ZFSet.pair n y₂ ∈ s' → y₁ ∈ y₂)
    (ZFSet.prod (ZFSet.prod (finSeqs ZFSet.omega) (b3FinSubsetsIn M ℱ))
      (ZFSet.prod (finSeqs ZFSet.omega) (b3FinSubsetsIn M ℱ)))
  one := ZFSet.pair ∅ ∅
  P_mem := TransitiveModel.prod_mem (finSeqs_mem_of_mem TransitiveModel.omega_mem)
    (b3FinSubsetsIn_mem hℱM)
  le_mem := by
    have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
    have hFS := finSeqs_mem_of_mem (M := M) hW
    have hFℱ := b3FinSubsetsIn_mem (M := M) hℱM
    have hPM := TransitiveModel.prod_mem hFS hFℱ
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ p' ∈ ρ 4, ∃ p ∈ ρ 4, ρ 0 = ZFSet.pair p' p ∧
          ∃ s' ∈ ρ 1, ∃ A' ∈ ρ 2, p' = ZFSet.pair s' A' ∧
          ∃ s ∈ ρ 1, ∃ A ∈ ρ 2, p = ZFSet.pair s A ∧
          (∀ z ∈ s, z ∈ s') ∧ (∀ f ∈ A, f ∈ A') ∧
          ∀ n ∈ dom s', n ∉ dom s → ∀ f ∈ A, ∀ y₁ ∈ ρ 3, ∀ y₂ ∈ ρ 3,
            ZFSet.pair n y₁ ∈ f → ZFSet.pair n y₂ ∈ s' → y₁ ∈ y₂) :=
      PureDelta0.bex 4 (PureDelta0.bex 5 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex 3 (PureDelta0.bex 5 ((PureDelta0.isPair 1 0 3).and
          (PureDelta0.bex 5 (PureDelta0.bex 7 ((PureDelta0.isPair 1 0 4).and
            ((PureDelta0.ball 1 (PureDelta0.mem 0 4)).and
             ((PureDelta0.ball 0 (PureDelta0.mem 0 3)).and
              (PureDelta0.ball_dom 3 ((PureDelta0.mem_dom 0 2).not.imp
                (PureDelta0.ball 1 (PureDelta0.ball 11 (PureDelta0.ball 12
                  ((PureDelta0.pair_mem 3 1 2).imp
                    ((PureDelta0.pair_mem 3 0 7).imp (PureDelta0.mem 1 0))))))))))))))))))
    have hD1 := hRaw.toDefinable1 (M := M) [finSeqs ZFSet.omega, b3FinSubsetsIn M ℱ, ZFSet.omega,
      ZFSet.prod (finSeqs ZFSet.omega) (b3FinSubsetsIn M ℱ)] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
      exact ⟨fun ⟨_, _, _, _, hp, s', hs', A', hA', hp', s, hs, A, hA, hp'', h⟩ =>
          ⟨s', hs', A', hA', s, hs, A, hA, hp' ▸ hp'' ▸ hp, h⟩,
        fun ⟨s', hs', A', hA', s, hs, A, hA, hp, h⟩ =>
          ⟨ZFSet.pair s' A', ZFSet.pair_mem_prod.mpr ⟨hs', hA'⟩,
           ZFSet.pair s A, ZFSet.pair_mem_prod.mpr ⟨hs, hA⟩, hp, s', hs', A', hA', rfl,
           s, hs, A, hA, rfl, h⟩⟩) (TransitiveModel.prod_mem hPM hPM)
  one_mem := TransitiveModel.pair_mem (TransitiveModel.empty_mem M) (TransitiveModel.empty_mem M)
  one_mem_P := ZFSet.pair_mem_prod.mpr
    ⟨mem_finSeqs.mpr ⟨∅, ZFSet.omega_zero, ⟨fun _ h => (ZFSet.notMem_empty _ h).elim,
      fun _ h => (ZFSet.notMem_empty _ h).elim⟩⟩,
     (mem_b3FinSubsetsIn hℱM).mpr ⟨TransitiveModel.empty_mem M,
      fun _ h => (ZFSet.notMem_empty _ h).elim, isFiniteIn_empty⟩⟩
  le_subset := ZFSet.sep_subset
  le_refl := fun p hp => by
    obtain ⟨s, hs, A, hA, rfl⟩ := ZFSet.mem_prod.mp hp
    exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp, hp⟩, s, hs, A, hA, s, hs, A, hA, rfl,
      fun _ h => h, fun _ h => h, fun _ h h' => (h' h).elim⟩
  le_trans := fun p₁ p₂ p₃ h12 h23 => by
    obtain ⟨h12P, s₁, hs₁, A₁, hA₁, s₂, hs₂, A₂, hA₂, hp12, hs21, hA21,
      hD12⟩ := ZFSet.mem_sep.mp h12
    obtain ⟨h23P, s₂', hs₂', A₂', hA₂', s₃, hs₃, A₃, hA₃, hp23, hs32, hA32,
      hD23⟩ := ZFSet.mem_sep.mp h23
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp12
    obtain ⟨hEq2, rfl⟩ := ZFSet.pair_inj.mp hp23
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq2
    refine ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
      ⟨(ZFSet.pair_mem_prod.mp h12P).1, (ZFSet.pair_mem_prod.mp h23P).2⟩,
      s₁, hs₁, A₁, hA₁, s₃, hs₃, A₃, hA₃, rfl, fun z hz => hs21 (hs32 hz),
      fun f hf => hA21 (hA32 hf), fun n hn1 hn3 f hfA₃ y₁ hy₁ y₂ hy₂ hny₁ hny₂ => ?_⟩
    by_cases hn2 : n ∈ dom s₂
    · obtain ⟨_, _, hs₁F⟩ := mem_finSeqs.mp hs₁
      obtain ⟨y', hny'⟩ := mem_dom.mp hn2
      have hy'Eq : y₂ = y' := (isFunction_of_isFunc hs₁F).2 n y₂ y' hny₂ (hs21 hny')
      exact hD23 n hn2 hn3 f hfA₃ y₁ hy₁ y₂ hy₂ hny₁ (hy'Eq ▸ hny')
    · exact hD12 n hn1 hn2 f (hA32 hfA₃) y₁ hy₁ y₂ hy₂ hny₁ hny₂
  le_one := fun p hp => by
    obtain ⟨s, hs, A, hA, rfl⟩ := ZFSet.mem_prod.mp hp
    have h0FS : (∅ : ZFSet.{u}) ∈ finSeqs ZFSet.omega := mem_finSeqs.mpr
      ⟨∅, ZFSet.omega_zero, ⟨fun _ h => (ZFSet.notMem_empty _ h).elim,
        fun _ h => (ZFSet.notMem_empty _ h).elim⟩⟩
    have h0F : (∅ : ZFSet.{u}) ∈ b3FinSubsetsIn M ℱ := (mem_b3FinSubsetsIn hℱM).mpr
      ⟨TransitiveModel.empty_mem M, fun _ h => (ZFSet.notMem_empty _ h).elim, isFiniteIn_empty⟩
    exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp, ZFSet.pair_mem_prod.mpr ⟨h0FS, h0F⟩⟩,
      s, hs, A, hA, ∅, h0FS, ∅, h0F, rfl, fun _ h => (ZFSet.notMem_empty _ h).elim,
      fun _ h => (ZFSet.notMem_empty _ h).elim, fun _ _ _ _ hf => (ZFSet.notMem_empty _ hf).elim⟩

private theorem b3HechlerPoset_le_iff {M : Set ZFSet.{u}} [TransitiveModel M] {ℱ : ZFSet.{u}}
    (hℱM : ℱ ∈ M) {s' A' s A : ZFSet.{u}}
    (hs' : s' ∈ finSeqs ZFSet.omega) (hA' : A' ∈ b3FinSubsetsIn M ℱ)
    (hs : s ∈ finSeqs ZFSet.omega) (hA : A ∈ b3FinSubsetsIn M ℱ) :
    (b3HechlerPoset M hℱM).Le (ZFSet.pair s' A') (ZFSet.pair s A) ↔
      s ⊆ s' ∧ A ⊆ A' ∧
      ∀ n ∈ dom s', n ∉ dom s → ∀ f ∈ A, ∀ y₁ ∈ ZFSet.omega, ∀ y₂ ∈ ZFSet.omega,
        ZFSet.pair n y₁ ∈ f → ZFSet.pair n y₂ ∈ s' → y₁ ∈ y₂ := by
  change ZFSet.pair (ZFSet.pair s' A') (ZFSet.pair s A) ∈ (b3HechlerPoset M hℱM).le ↔ _
  dsimp only [b3HechlerPoset]; rw [ZFSet.mem_sep, ZFSet.pair_mem_prod]
  constructor
  · rintro ⟨_, _, _, _, _, _, _, _, _, hp, h⟩
    obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp hp
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h2
    exact h
  · intro h
    exact ⟨⟨ZFSet.pair_mem_prod.mpr ⟨hs', hA'⟩, ZFSet.pair_mem_prod.mpr ⟨hs, hA⟩⟩,
      s', hs', A', hA', s, hs, A, hA, rfl, h⟩

/-- Hechler forcing `b3HechlerPoset M hℱM` is `σ`-centred in `M` (fibres indexed by `finSeqs ω`). -/
private theorem b3HechlerPoset_isSigmaCentred {M : Set ZFSet.{u}} [TransitiveModel M]
    {ℱ : ZFSet.{u}} (hℱM : ℱ ∈ M) : IsSigmaCentredIn M (b3HechlerPoset M hℱM) := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hFS := finSeqs_mem_of_mem (M := M) hW
  have hFℱ := b3FinSubsetsIn_mem (M := M) hℱM
  let P := (b3HechlerPoset M hℱM).P
  have hPM : P ∈ M := (b3HechlerPoset M hℱM).P_mem
  let PP := TransitiveModel.powersetIn M P
  have hPPM : PP ∈ M := TransitiveModel.powersetIn_mem hPM
  let mapS := ZFSet.sep (fun pr => ∃ s ∈ finSeqs ZFSet.omega, ∃ C ∈ PP, pr = ZFSet.pair s C ∧
      (∀ p ∈ C, ∃ A ∈ b3FinSubsetsIn M ℱ, p = ZFSet.pair s A) ∧
      ∀ A ∈ b3FinSubsetsIn M ℱ, ZFSet.pair s A ∈ C) (ZFSet.prod (finSeqs ZFSet.omega) PP)
  have hMapSM : mapS ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ s ∈ ρ 1, ∃ C ∈ ρ 2, ρ 0 = ZFSet.pair s C ∧
          (∀ p ∈ C, ∃ A ∈ ρ 3, p = ZFSet.pair s A) ∧ ∀ A ∈ ρ 3, ZFSet.pair s A ∈ C) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        ((PureDelta0.ball 0 (PureDelta0.bex 6 (PureDelta0.isPair 3 0 1))).and
         (PureDelta0.ball 5 (PureDelta0.pair_mem 2 0 1)))))
    have hD1 := hRaw.toDefinable1 (M := M) [finSeqs ZFSet.omega, PP,
      b3FinSubsetsIn M ℱ] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.prod_mem hFS hPPM)
  let 𝒞 := ran mapS
  have h𝒞M : 𝒞 ∈ M := ran_mem hMapSM
  have hMapFunc : ZFSet.IsFunc (finSeqs ZFSet.omega) 𝒞 mapS :=
    ⟨fun z hz => by
      obtain ⟨s, hs, C, _, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.sep_subset hz)
      exact ZFSet.pair_mem_prod.mpr ⟨hs, mem_ran.mpr ⟨s, hz⟩⟩,
     fun s hs => by
      have hsM := TransitiveModel.trans hFS hs
      let Cs := ZFSet.prod {s} (b3FinSubsetsIn M ℱ)
      have hCsIn : Cs ∈ PP := (TransitiveModel.mem_powersetIn hPM).mpr
        ⟨TransitiveModel.prod_mem (TransitiveModel.singleton_mem hsM) hFℱ, fun p hp => by
          obtain ⟨s', hs', A, hA, rfl⟩ := ZFSet.mem_prod.mp hp
          exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_singleton.mp hs' ▸ hs, hA⟩⟩
      refine ⟨Cs, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hs, hCsIn⟩, s, hs, Cs, hCsIn, rfl,
        fun p hp => let ⟨s', hs', A, hA, hE⟩ := ZFSet.mem_prod.mp hp
          ⟨A, hA, ZFSet.mem_singleton.mp hs' ▸ hE⟩,
        fun A hA => ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_singleton.mpr rfl, hA⟩⟩, fun C' hC' => ?_⟩
      obtain ⟨_, _, _, _, _, hp, h1, h2⟩ := ZFSet.mem_sep.mp hC'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      exact ZFSet.ext fun p => ⟨fun hp' => let ⟨A, hA, hE⟩ := h1 p hp'
          hE ▸ ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_singleton.mpr rfl, hA⟩,
        fun hp' => let ⟨s', hs', A, hA, hE⟩ := ZFSet.mem_prod.mp hp'
          hE ▸ (ZFSet.mem_singleton.mp hs').symm ▸ h2 A hA⟩⟩
  have hFSCnt : IsCountableIn M (finSeqs ZFSet.omega) :=
    hasInjectionIn_finSeqs_card hW (isCardinalIn_alephNatIn 0) (fun _ h => h) hFS
  have h𝒞Cnt : IsCountableIn M 𝒞 := isCountableIn_of_hasInjectionIn h𝒞M hFS
    (hasInjectionIn_of_hasSurjectionIn h𝒞M hFS ⟨mapS, hMapSM, hMapFunc, fun C hC =>
      let ⟨s, hsC⟩ := mem_ran.mp hC
      ⟨s, (ZFSet.pair_mem_prod.mp (hMapFunc.1 hsC)).1, hsC⟩⟩) hFSCnt
  refine ⟨𝒞, h𝒞M, h𝒞Cnt, fun C hC => ?_, fun p hp => ?_⟩
  · obtain ⟨s, hsC⟩ := mem_ran.mp hC
    obtain ⟨_, _, hs, _, hCIn, hp, h1, _⟩ := ZFSet.mem_sep.mp hsC
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    refine ⟨((TransitiveModel.mem_powersetIn hPM).mp hCIn).2, fun F hFM hFC hFFin => ?_⟩
    -- Take the union `U := ⋃ { A | (s, A) ∈ F } ∈ b3FinSubsetsIn M ℱ`!
    obtain ⟨n, f, hfM, hfBij⟩ := hFFin
    have hUnion : ∃ U ∈ b3FinSubsetsIn M ℱ, ∀ p ∈ F, ∀ A ∈ b3FinSubsetsIn M ℱ,
        p = ZFSet.pair s A → A ⊆ U := by
      induction n generalizing F f with
      | zero =>
        refine ⟨∅, (mem_b3FinSubsetsIn hℱM).mpr ⟨TransitiveModel.empty_mem M,
          fun _ h => (ZFSet.notMem_empty _ h).elim, isFiniteIn_empty⟩, fun p hp => ?_⟩
        obtain ⟨i, hi, _⟩ := hfBij.2.2 p hp; exact (ZFSet.notMem_empty _ hi).elim
      | succ k ih =>
        obtain ⟨p₀, hp₀F, hF'M, hf'M, hf'Bij⟩ := b3_isBijection_sdiff_singleton hFM hfM hfBij
        obtain ⟨U', hU'In, hU'Sub⟩ := ih (F := F \ {p₀}) hF'M
          (fun p hp => hFC (ZFSet.mem_sdiff.mp hp).1) (f := restrict f (zfNat k)) hf'M hf'Bij
        obtain ⟨A₀, hA₀In, hp₀Eq⟩ := h1 p₀ (hFC hp₀F)
        obtain ⟨hU'M, hU'ℱ, hU'Fin⟩ := (mem_b3FinSubsetsIn hℱM).mp hU'In
        obtain ⟨hA₀M, hA₀ℱ, hA₀Fin⟩ := (mem_b3FinSubsetsIn hℱM).mp hA₀In
        have hUIn : A₀ ∪ U' ∈ b3FinSubsetsIn M ℱ := (mem_b3FinSubsetsIn hℱM).mpr
          ⟨TransitiveModel.union_mem hA₀M hU'M, fun x hx => (ZFSet.mem_union.mp hx).elim
            (fun h => hA₀ℱ h) (fun h => hU'ℱ h), isFiniteIn_union hA₀M hU'M hA₀Fin hU'Fin⟩
        refine ⟨A₀ ∪ U', hUIn, fun p hpF A hAIn hpEq => ?_⟩
        by_cases hEq : p = p₀
        · have hAEq : A = A₀ := (ZFSet.pair_inj.mp (hpEq.symm.trans (hEq.trans hp₀Eq))).2
          exact fun x hx => ZFSet.mem_union.mpr (Or.inl (hAEq ▸ hx))
        · exact fun x hx => ZFSet.mem_union.mpr (Or.inr
            (hU'Sub p (ZFSet.mem_sdiff.mpr ⟨hpF, fun h => hEq (ZFSet.mem_singleton.mp h)⟩)
              A hAIn hpEq hx))
    obtain ⟨U, hUIn, hUSub⟩ := hUnion
    refine ⟨ZFSet.pair s U, ZFSet.pair_mem_prod.mpr ⟨hs, hUIn⟩, fun p hpF => ?_⟩
    obtain ⟨A, hAIn, rfl⟩ := h1 p (hFC hpF)
    exact (b3HechlerPoset_le_iff hℱM hs hUIn hs hAIn).mpr
      ⟨fun _ h => h, hUSub _ hpF A hAIn rfl, fun _ h h' => (h' h).elim⟩
  · obtain ⟨s, hs, A, hA, rfl⟩ := ZFSet.mem_prod.mp hp
    obtain ⟨C, hsC, _⟩ := hMapFunc.2 s hs
    obtain ⟨_, _, _, _, _, hp', _, h2⟩ := ZFSet.mem_sep.mp hsC
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
    exact ⟨C, mem_ran.mpr ⟨s, hsC⟩, h2 A hA⟩

/-- Helper: extending a finite sequence `s ∈ finSeqs ω` above `n ∈ ω` dominating a finite set
`A ⊆ ω^ω`! -/
private theorem b3_hechler_extend_seq {M : Set ZFSet.{u}} [TransitiveModel M] {ℱ s A n : ZFSet.{u}}
    (hℱM : ℱ ∈ M) (hℱSub : ℱ ⊆ omegaFunsIn M) (hs : s ∈ finSeqs ZFSet.omega)
    (hA : A ∈ b3FinSubsetsIn M ℱ) (hnW : n ∈ ZFSet.omega) :
    ∃ s' ∈ finSeqs ZFSet.omega, n ∈ dom s' ∧ s ⊆ s' ∧
      ∀ m ∈ dom s', m ∉ dom s → ∀ f ∈ A, ∀ y₁ ∈ ZFSet.omega, ∀ y₂ ∈ ZFSet.omega,
        ZFSet.pair m y₁ ∈ f → ZFSet.pair m y₂ ∈ s' → y₁ ∈ y₂ := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  obtain ⟨k, hkW, hsF⟩ := mem_finSeqs.mp hs
  have hsM : s ∈ M := TransitiveModel.trans (finSeqs_mem_of_mem hW) hs
  have hDomS : dom s = k := dom_eq_of_isFunc hsF
  obtain ⟨kNat, rfl⟩ := mem_omega_iff.mp hkW
  obtain ⟨nNat, rfl⟩ := mem_omega_iff.mp hnW
  -- Helper: upper bound in `ω` strictly above `{ f(m) | f ∈ A }` for any `m ∈ ω`!
  have hBoundAt : ∀ m ∈ ZFSet.omega, ∃ b ∈ ZFSet.omega,
      ∀ f ∈ A, ∀ y ∈ ZFSet.omega, ZFSet.pair m y ∈ f → y ∈ b := by
    intro m hmW
    obtain ⟨hAM, hAℱ, sz, e, heM, heBij⟩ := (mem_b3FinSubsetsIn hℱM).mp hA
    clear hA
    induction sz generalizing A e with
    | zero =>
      refine ⟨∅, ZFSet.omega_zero, fun f hf => ?_⟩
      obtain ⟨i, hi, _⟩ := heBij.2.2 f hf; exact (ZFSet.notMem_empty _ hi).elim
    | succ r ih =>
      obtain ⟨f₀, hf₀A, hA'M, he'M, he'Bij⟩ := b3_isBijection_sdiff_singleton hAM heM heBij
      obtain ⟨b₁, hb₁W, hb₁Spec⟩ := ih (A := A \ {f₀}) hA'M
        (fun f hf => hAℱ (ZFSet.mem_sdiff.mp hf).1) (e := restrict e (zfNat r)) he'M he'Bij
      have hf₀Func := (mem_omegaFunsIn.mp (hℱSub (hAℱ hf₀A))).2
      obtain ⟨y₀, hmy₀, _⟩ := hf₀Func.2 m hmW
      have hy₀W : y₀ ∈ ZFSet.omega := (ZFSet.pair_mem_prod.mp (hf₀Func.1 hmy₀)).2
      have hb₀W : insert y₀ y₀ ∈ ZFSet.omega := by
        obtain ⟨yNat, rfl⟩ := mem_omega_iff.mp hy₀W; exact zfNat_mem_omega (yNat + 1)
      rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_omega.mem hb₁W)
          (isOrdinal_omega.mem hb₀W) with hlt | heq | hgt
      · refine ⟨insert y₀ y₀, hb₀W, fun f hfA y hyW hmy => ?_⟩
        by_cases hEq : f = f₀
        · rw [(isFunction_of_isFunc hf₀Func).2 m y y₀ (hEq ▸ hmy) hmy₀]; exact ZFSet.mem_insert _ _
        · exact (isOrdinal_omega.mem hb₀W).isTransitive _ hlt
            (hb₁Spec f (ZFSet.mem_sdiff.mpr ⟨hfA, fun h =>
              hEq (ZFSet.mem_singleton.mp h)⟩) y hyW hmy)
      · refine ⟨b₁, hb₁W, fun f hfA y hyW hmy => ?_⟩
        by_cases hEq : f = f₀
        · rw [heq,
            (isFunction_of_isFunc hf₀Func).2 m y y₀ (hEq ▸ hmy) hmy₀]; exact ZFSet.mem_insert _ _
        · exact hb₁Spec f (ZFSet.mem_sdiff.mpr ⟨hfA, fun h =>
            hEq (ZFSet.mem_singleton.mp h)⟩) y hyW hmy
      · refine ⟨b₁, hb₁W, fun f hfA y hyW hmy => ?_⟩
        by_cases hEq : f = f₀
        · rw [(isFunction_of_isFunc hf₀Func).2 m y y₀ (hEq ▸ hmy) hmy₀]
          exact (isOrdinal_omega.mem hb₁W).isTransitive _ hgt (ZFSet.mem_insert _ _)
        · exact hb₁Spec f (ZFSet.mem_sdiff.mpr ⟨hfA, fun h =>
            hEq (ZFSet.mem_singleton.mp h)⟩) y hyW hmy
  -- Extend `s` step-by-step from `kNat` to `max kNat (nNat + 1)`!
  have hStep : ∀ d : ℕ, ∃ s' ∈ finSeqs ZFSet.omega, dom s' = zfNat (kNat + d) ∧ s ⊆ s' ∧
      ∀ m ∈ dom s', m ∉ dom s → ∀ f ∈ A, ∀ y₁ ∈ ZFSet.omega, ∀ y₂ ∈ ZFSet.omega,
        ZFSet.pair m y₁ ∈ f → ZFSet.pair m y₂ ∈ s' → y₁ ∈ y₂ := by
    intro d
    induction d with
    | zero => exact ⟨s, hs, by simpa using hDomS, fun _ h => h, fun _ h h' => (h' h).elim⟩
    | succ d ih =>
      obtain ⟨s₁, hs₁, hDom1, hs1Sub, hDomProp⟩ := ih
      obtain ⟨l₁, hl₁W, hs₁F⟩ := mem_finSeqs.mp hs₁
      have hl₁Eq : l₁ = zfNat (kNat + d) := (dom_eq_of_isFunc hs₁F).symm.trans hDom1
      subst hl₁Eq
      obtain ⟨b, hbW, hbSpec⟩ := hBoundAt (zfNat (kNat + d)) (zfNat_mem_omega _)
      let s₂ := insert (ZFSet.pair (zfNat (kNat + d)) b) s₁
      have hs₂F : ZFSet.IsFunc (zfNat (kNat + d + 1)) ZFSet.omega s₂ := by
        refine ⟨fun z hz => (ZFSet.mem_insert_iff.mp hz).elim
            (fun h => h ▸ ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert _ _, hbW⟩)
            (fun h => let ⟨i, hi, y, hy, hE⟩ := ZFSet.mem_prod.mp (hs₁F.1 h)
              hE ▸ ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert_of_mem _ hi, hy⟩),
          fun i hi => ?_⟩
        rcases ZFSet.mem_insert_iff.mp hi with rfl | hik
        · refine ⟨b, ZFSet.mem_insert _ _, fun y' hy' => (ZFSet.mem_insert_iff.mp hy').elim
            (fun h => (ZFSet.pair_inj.mp h).2)
            (fun h => (ZFSet.mem_irrefl _ (ZFSet.pair_mem_prod.mp (hs₁F.1 h)).1).elim)⟩
        · obtain ⟨y, hiy, hu⟩ := hs₁F.2 i hik
          refine ⟨y, ZFSet.mem_insert_of_mem _ hiy, fun y' hy' => (ZFSet.mem_insert_iff.mp hy').elim
            (fun h => (ZFSet.mem_irrefl _ ((ZFSet.pair_inj.mp h).1 ▸ hik)).elim) (hu y')⟩
      have hs₂ : s₂ ∈ finSeqs ZFSet.omega := mem_finSeqs.mpr ⟨zfNat (kNat + d + 1),
        zfNat_mem_omega _, hs₂F⟩
      refine ⟨s₂, hs₂, dom_eq_of_isFunc hs₂F, fun z hz => ZFSet.mem_insert_of_mem _ (hs1Sub hz),
        fun m hm2 hms f hfA y₁ hy₁ y₂ hy₂ hmy₁ hmy₂ => ?_⟩
      rcases ZFSet.mem_insert_iff.mp hmy₂ with hEq | h1
      · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
        exact hbSpec f hfA y₁ hy₁ hmy₁
      · exact hDomProp m (mem_dom.mpr ⟨y₂, h1⟩) hms f hfA y₁ hy₁ y₂ hy₂ hmy₁ h1
  obtain ⟨s', hs', hDom', hsSub, hDomProp⟩ := hStep (nNat + 1)
  refine ⟨s', hs', hDom'.symm ▸ zfNat_mem_iff.mpr (by omega), hsSub, hDomProp⟩

/-- Helper for `b3_ma_aleph1_sigmaCentred_implies_not_boundingNumberEqAleph1In`: build the
`≤ ℵ₁`-sized dense family `𝒟`. -/
private theorem b3_hechler_dense_family {M : Set ZFSet.{u}} [TransitiveModel M]
    {ℱ : ZFSet.{u}} (hℱM : ℱ ∈ M) (hℱInj : HasInjectionIn M ℱ (aleph1In M))
    (hℱSub : ℱ ⊆ omegaFunsIn M) :
    let poset := b3HechlerPoset M hℱM
    ∃ mapD1 mapD2 : ZFSet.{u},
      ran mapD1 ∪ ran mapD2 ∈ M ∧ HasInjectionIn M (ran mapD1 ∪ ran mapD2) (aleph1In M) ∧
      (∀ D ∈ ran mapD1 ∪ ran mapD2, poset.IsDense D) ∧
      ZFSet.IsFunc ℱ (ran mapD1) mapD1 ∧ ZFSet.IsFunc ZFSet.omega (ran mapD2) mapD2 ∧
      (∀ f D, ZFSet.pair f D ∈ mapD1 → ∀ p ∈ D,
        ∃ s ∈ finSeqs ZFSet.omega, ∃ A ∈ b3FinSubsetsIn M ℱ, p = ZFSet.pair s A ∧ f ∈ A) ∧
      (∀ n E, ZFSet.pair n E ∈ mapD2 → ∀ p ∈ E,
        ∃ s ∈ finSeqs ZFSet.omega, ∃ A ∈ b3FinSubsetsIn M ℱ, p = ZFSet.pair s A ∧ n ∈ dom s) := by
  let poset := b3HechlerPoset M hℱM
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have hFS := finSeqs_mem_of_mem (M := M) hW
  have hFℱ := b3FinSubsetsIn_mem (M := M) hℱM
  let PP := TransitiveModel.powersetIn M poset.P
  have hPPM : PP ∈ M := TransitiveModel.powersetIn_mem poset.P_mem
  let mapD1 := ZFSet.sep (fun pr => ∃ f ∈ ℱ, ∃ D ∈ PP, pr = ZFSet.pair f D ∧
      (∀ p ∈ D, ∃ s ∈ finSeqs ZFSet.omega, ∃ A ∈ b3FinSubsetsIn M ℱ, p = ZFSet.pair s A ∧ f ∈ A) ∧
      ∀ s ∈ finSeqs ZFSet.omega, ∀ A ∈ b3FinSubsetsIn M ℱ, f ∈ A →
        ZFSet.pair s A ∈ D) (ZFSet.prod ℱ PP)
  have hMapD1M : mapD1 ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ f ∈ ρ 1, ∃ D ∈ ρ 2, ρ 0 = ZFSet.pair f D ∧
          (∀ p ∈ D, ∃ s ∈ ρ 3, ∃ A ∈ ρ 4, p = ZFSet.pair s A ∧ f ∈ A) ∧
          ∀ s ∈ ρ 3, ∀ A ∈ ρ 4, f ∈ A → ZFSet.pair s A ∈ D) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        ((PureDelta0.ball 0 (PureDelta0.bex 6 (PureDelta0.bex 8
          ((PureDelta0.isPair 1 0 2).and (PureDelta0.mem 4 0))))).and
         (PureDelta0.ball 5 (PureDelta0.ball 7 ((PureDelta0.mem 3 0).imp
           (PureDelta0.pair_mem 1 0 2)))))))
    have hD1 := hRaw.toDefinable1 (M := M) [ℱ, PP, finSeqs ZFSet.omega,
      b3FinSubsetsIn M ℱ] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.prod_mem hℱM hPPM)
  let mapD2 := ZFSet.sep (fun pr => ∃ n ∈ ZFSet.omega, ∃ E ∈ PP, pr = ZFSet.pair n E ∧
      (∀ p ∈ E, ∃ s ∈ finSeqs ZFSet.omega, ∃ A ∈ b3FinSubsetsIn M ℱ, p = ZFSet.pair s A ∧
        n ∈ dom s) ∧
      ∀ s ∈ finSeqs ZFSet.omega, ∀ A ∈ b3FinSubsetsIn M ℱ, n ∈ dom s → ZFSet.pair s A ∈ E)
    (ZFSet.prod ZFSet.omega PP)
  have hMapD2M : mapD2 ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ n ∈ ρ 1, ∃ E ∈ ρ 2, ρ 0 = ZFSet.pair n E ∧
          (∀ p ∈ E, ∃ s ∈ ρ 3, ∃ A ∈ ρ 4, p = ZFSet.pair s A ∧ n ∈ dom s) ∧
          ∀ s ∈ ρ 3, ∀ A ∈ ρ 4, n ∈ dom s → ZFSet.pair s A ∈ E) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        ((PureDelta0.ball 0 (PureDelta0.bex 6 (PureDelta0.bex 8
          ((PureDelta0.isPair 1 0 2).and (PureDelta0.mem_dom 4 1))))).and
         (PureDelta0.ball 5 (PureDelta0.ball 7 ((PureDelta0.mem_dom 3 1).imp
           (PureDelta0.pair_mem 1 0 2)))))))
    have hD1 := hRaw.toDefinable1 (M := M) [ZFSet.omega, PP, finSeqs ZFSet.omega,
      b3FinSubsetsIn M ℱ]
      (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.prod_mem hW hPPM)
  let 𝒟₁ := ran mapD1; let 𝒟₂ := ran mapD2; let 𝒟 := 𝒟₁ ∪ 𝒟₂
  have h𝒟₁M : 𝒟₁ ∈ M := ran_mem hMapD1M
  have h𝒟₂M : 𝒟₂ ∈ M := ran_mem hMapD2M
  have h𝒟M : 𝒟 ∈ M := TransitiveModel.union_mem h𝒟₁M h𝒟₂M
  have hMap1F : ZFSet.IsFunc ℱ 𝒟₁ mapD1 :=
    ⟨fun z hz => by
      obtain ⟨f, hf, D, _, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.sep_subset hz)
      exact ZFSet.pair_mem_prod.mpr ⟨hf, mem_ran.mpr ⟨f, hz⟩⟩,
     fun f hf => by
      let Df := ZFSet.sep (fun p => ∃ s ∈ finSeqs ZFSet.omega, ∃ A ∈ b3FinSubsetsIn M ℱ,
          p = ZFSet.pair s A ∧ f ∈ A) poset.P
      have hDfM : Df ∈ M := by
        have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
            ∃ s ∈ ρ 1, ∃ A ∈ ρ 2, ρ 0 = ZFSet.pair s A ∧ ρ 3 ∈ A) :=
          PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and (PureDelta0.mem 5 0)))
        have hD1 := hRaw.toDefinable1 (M := M) [finSeqs ZFSet.omega, b3FinSubsetsIn M ℱ,
          f] (fun z hz => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl | rfl
          · exact hFS
          · exact hFℱ
          · exact TransitiveModel.trans hℱM hf)
        exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
          simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
            List.getD_cons_succ])
          poset.P_mem
      have hDfIn : Df ∈ PP := (TransitiveModel.mem_powersetIn poset.P_mem).mpr ⟨hDfM,
        ZFSet.sep_subset⟩
      refine ⟨Df, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hf, hDfIn⟩, f, hf, Df, hDfIn, rfl,
        fun p hp => (ZFSet.mem_sep.mp hp).2, fun s hs A hA hfA => ZFSet.mem_sep.mpr
          ⟨ZFSet.pair_mem_prod.mpr ⟨hs, hA⟩, s, hs, A, hA, rfl, hfA⟩⟩, fun D' hD' => ?_⟩
      obtain ⟨_, _, _, _, _, hp, h1, h2⟩ := ZFSet.mem_sep.mp hD'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      exact ZFSet.ext fun p => ⟨fun hp' => let ⟨s, hs, A, hA, hE, hfA⟩ := h1 p hp'
          ZFSet.mem_sep.mpr ⟨hE ▸ ZFSet.pair_mem_prod.mpr ⟨hs, hA⟩, s, hs, A, hA, hE, hfA⟩,
        fun hp' => let ⟨_, s, hs, A, hA, hE, hfA⟩ := ZFSet.mem_sep.mp hp'; hE ▸ h2 s hs A hA hfA⟩⟩
  have hMap2F : ZFSet.IsFunc ZFSet.omega 𝒟₂ mapD2 :=
    ⟨fun z hz => by
      obtain ⟨n, hn, E, _, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.sep_subset hz)
      exact ZFSet.pair_mem_prod.mpr ⟨hn, mem_ran.mpr ⟨n, hz⟩⟩,
     fun n hn => by
      let En := ZFSet.sep (fun p => ∃ s ∈ finSeqs ZFSet.omega, ∃ A ∈ b3FinSubsetsIn M ℱ,
          p = ZFSet.pair s A ∧ n ∈ dom s) poset.P
      have hEnM : En ∈ M := by
        have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
            ∃ s ∈ ρ 1, ∃ A ∈ ρ 2, ρ 0 = ZFSet.pair s A ∧ ρ 3 ∈ dom s) :=
          PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
            (PureDelta0.mem_dom 5 1)))
        have hD1 := hRaw.toDefinable1 (M := M) [finSeqs ZFSet.omega, b3FinSubsetsIn M ℱ,
          n] (fun z hz => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl | rfl
          · exact hFS
          · exact hFℱ
          · exact TransitiveModel.trans hW hn)
        exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
          simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
            List.getD_cons_succ])
          poset.P_mem
      have hEnIn : En ∈ PP := (TransitiveModel.mem_powersetIn poset.P_mem).mpr ⟨hEnM,
        ZFSet.sep_subset⟩
      refine ⟨En, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hn, hEnIn⟩, n, hn, En, hEnIn, rfl,
        fun p hp => (ZFSet.mem_sep.mp hp).2, fun s hs A hA hns => ZFSet.mem_sep.mpr
          ⟨ZFSet.pair_mem_prod.mpr ⟨hs, hA⟩, s, hs, A, hA, rfl, hns⟩⟩, fun E' hE' => ?_⟩
      obtain ⟨_, _, _, _, _, hp, h1, h2⟩ := ZFSet.mem_sep.mp hE'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      exact ZFSet.ext fun p => ⟨fun hp' => let ⟨s, hs, A, hA, hE, hns⟩ := h1 p hp'
          ZFSet.mem_sep.mpr ⟨hE ▸ ZFSet.pair_mem_prod.mpr ⟨hs, hA⟩, s, hs, A, hA, hE, hns⟩,
        fun hp' => let ⟨_, s, hs, A, hA, hE, hns⟩ := ZFSet.mem_sep.mp hp'; hE ▸ h2 s hs A hA hns⟩⟩
  have h𝒟Inj : HasInjectionIn M 𝒟 (aleph1In M) :=
    hasInjectionIn_union_aleph1 h𝒟₁M h𝒟₂M
      (hasInjectionIn_trans h𝒟₁M hℱM h1M
        (hasInjectionIn_of_hasSurjectionIn h𝒟₁M hℱM ⟨mapD1, hMapD1M, hMap1F, fun D hD =>
          let ⟨f, hfD⟩ := mem_ran.mp hD; ⟨f, (ZFSet.pair_mem_prod.mp (hMap1F.1 hfD)).1,
            hfD⟩⟩) hℱInj)
      (hasInjectionIn_trans h𝒟₂M hW h1M
        (hasInjectionIn_of_hasSurjectionIn h𝒟₂M hW ⟨mapD2, hMapD2M, hMap2F, fun E hE =>
          let ⟨n, hnE⟩ := mem_ran.mp hE; ⟨n, (ZFSet.pair_mem_prod.mp (hMap2F.1 hnE)).1, hnE⟩⟩)
        (hasInjectionIn_of_subset hW omega_subset_aleph1In))
  have h𝒟Dense : ∀ D ∈ 𝒟, poset.IsDense D := fun D hD p hp => by
    obtain ⟨s, hs, A, hA, rfl⟩ := ZFSet.mem_prod.mp hp
    rcases ZFSet.mem_union.mp hD with hD1 | hD2
    · obtain ⟨f, hfD⟩ := mem_ran.mp hD1
      obtain ⟨_, _, hfℱ, _, _, hp', _, h2⟩ := ZFSet.mem_sep.mp hfD
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
      obtain ⟨hAM, hASub, hAFin⟩ := (mem_b3FinSubsetsIn hℱM).mp hA
      have hA' : insert f A ∈ b3FinSubsetsIn M ℱ := (mem_b3FinSubsetsIn hℱM).mpr
        ⟨TransitiveModel.insert_mem (TransitiveModel.trans hℱM hfℱ) hAM,
          fun g hg => (ZFSet.mem_insert_iff.mp hg).elim (· ▸ hfℱ) (fun h => hASub h),
          isFiniteIn_insert (TransitiveModel.trans hℱM hfℱ) hAM hAFin⟩
      exact ⟨ZFSet.pair s (insert f A), h2 s hs (insert f A) hA' (ZFSet.mem_insert _ _),
        (b3HechlerPoset_le_iff hℱM hs hA' hs hA).mpr
          ⟨fun _ h => h, fun g hg => ZFSet.mem_insert_of_mem _ hg, fun _ h h' => (h' h).elim⟩⟩
    · obtain ⟨n, hnE⟩ := mem_ran.mp hD2
      obtain ⟨_, _, hnW, _, _, hp', _, h2⟩ := ZFSet.mem_sep.mp hnE
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
      obtain ⟨s', hs', hns', hss', hDom⟩ := b3_hechler_extend_seq hℱM hℱSub hs hA hnW
      exact ⟨ZFSet.pair s' A, h2 s' hs' A hA hns',
        (b3HechlerPoset_le_iff hℱM hs' hA hs hA).mpr ⟨hss', fun _ h => h, hDom⟩⟩
  refine ⟨mapD1, mapD2, h𝒟M, h𝒟Inj, h𝒟Dense, hMap1F, hMap2F, ?_, ?_⟩
  · intro f D hfD p hpD
    obtain ⟨_, _, _, _, _, hp', h1Df, _⟩ := ZFSet.mem_sep.mp hfD
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
    exact h1Df p hpD
  · intro n E hnE p hpE
    obtain ⟨_, _, _, _, _, hp'', h1En, _⟩ := ZFSet.mem_sep.mp hnE
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp''
    exact h1En p hpE

/-- `b3MAaleph1SigmaCentred` implies `¬ BoundingNumberEqAleph1In` (via `σ`-centred Hechler forcing).
-/
private theorem b3_ma_aleph1_sigmaCentred_implies_not_boundingNumberEqAleph1In
    {M : Set ZFSet.{u}} [TransitiveModel M] (hMA : b3MAaleph1SigmaCentred M) :
    ¬ BoundingNumberEqAleph1In M := by
  rintro ⟨ℱ, hℱM, hℱInj, hℱSub, hℱUnb⟩
  let poset := b3HechlerPoset M hℱM
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have hFS := finSeqs_mem_of_mem (M := M) hW
  have hFℱ := b3FinSubsetsIn_mem (M := M) hℱM
  have hSC : IsSigmaCentredIn M poset := b3HechlerPoset_isSigmaCentred hℱM
  have hPInj : HasInjectionIn M poset.P (aleph1In M) :=
    hasInjectionIn_trans poset.P_mem (TransitiveModel.prod_mem h1M h1M) h1M
      (hasInjectionIn_prod_map hFS hFℱ h1M h1M
        (hasInjectionIn_trans hFS hW h1M
          (hasInjectionIn_finSeqs_card hW (isCardinalIn_alephNatIn 0) (fun _ h => h) hFS)
          (hasInjectionIn_of_subset hW omega_subset_aleph1In))
        (b3_hasInjectionIn_finSubsetsIn hℱM h1M isCardinalIn_aleph1In omega_subset_aleph1In hℱInj))
      (hasInjectionIn_card_prod_self h1M isCardinalIn_aleph1In omega_subset_aleph1In)
  -- Build dense family `𝒟 = 𝒟₁ ∪ 𝒟₂` (`D_f` for `f ∈ ℱ`, `E_n` for `n ∈ ω`) inside `𝒫^M(poset.P)`!
  obtain ⟨mapD1, mapD2, h𝒟M, h𝒟Inj, h𝒟Dense, hMap1F, hMap2F, hD1Spec, hD2Spec⟩ :=
    b3_hechler_dense_family hℱM hℱInj hℱSub
  let 𝒟 := ran mapD1 ∪ ran mapD2
  obtain ⟨H, hHM, hHSub, _, _, hHDir, hHMeet⟩ := hMA poset hSC hPInj 𝒟 h𝒟M h𝒟Inj h𝒟Dense
  let g := ZFSet.sep (fun pr => ∃ p ∈ H, ∃ s ∈ finSeqs ZFSet.omega, ∃ A ∈ b3FinSubsetsIn M ℱ,
      p = ZFSet.pair s A ∧ pr ∈ s) (ZFSet.prod ZFSet.omega ZFSet.omega)
  have hgM : g ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ p ∈ ρ 1, ∃ s ∈ ρ 2, ∃ A ∈ ρ 3, p = ZFSet.pair s A ∧ ρ 0 ∈ s) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 (PureDelta0.bex 5
        ((PureDelta0.isPair 1 0 2).and (PureDelta0.mem 3 1))))
    have hD1 := hRaw.toDefinable1 (M := M) [H, finSeqs ZFSet.omega, b3FinSubsetsIn M ℱ] (fun z hz =>
      by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.prod_mem hW hW)
  have hgFunc : ZFSet.IsFunc ZFSet.omega ZFSet.omega g := by
    refine ⟨ZFSet.sep_subset, fun n hnW => ?_⟩
    obtain ⟨En, hnEn, _⟩ := hMap2F.2 n hnW
    obtain ⟨p, hpH, hpE⟩ := hHMeet En (ZFSet.mem_union.mpr (Or.inr (mem_ran.mpr ⟨n, hnEn⟩)))
    obtain ⟨s, hs, A, hA, rfl, hns⟩ := hD2Spec n En hnEn p hpE
    obtain ⟨_, _, hsF⟩ := mem_finSeqs.mp hs
    have hny := pair_apply_mem (isFunction_of_isFunc hsF) hns
    have hyW : apply s n ∈ ZFSet.omega := (ZFSet.pair_mem_prod.mp (hsF.1 hny)).2
    refine ⟨apply s n, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hnW, hyW⟩,
      ZFSet.pair s A, hpH, s, hs, A, hA, rfl, hny⟩, fun y' hy' => ?_⟩
    obtain ⟨_, _, hp'H, s', hs', A', hA', rfl, hny'⟩ := ZFSet.mem_sep.mp hy'
    obtain ⟨p₂, hp₂H, hp₂1, hp₂2⟩ := hHDir _ hpH _ hp'H
    obtain ⟨s₂, hs₂, A₂, hA₂, rfl⟩ := ZFSet.mem_prod.mp (hHSub hp₂H)
    have hle1 := (b3HechlerPoset_le_iff hℱM hs₂ hA₂ hs hA).mp hp₂1
    have hle2 := (b3HechlerPoset_le_iff hℱM hs₂ hA₂ hs' hA').mp hp₂2
    obtain ⟨_, _, hs₂F⟩ := mem_finSeqs.mp hs₂
    exact (isFunction_of_isFunc hs₂F).2 n y' (apply s n) (hle2.1 hny') (hle1.1 hny)
  obtain ⟨f, hfℱ, hNotDom⟩ := hℱUnb g (mem_omegaFunsIn.mpr ⟨hgM, hgFunc⟩)
  apply hNotDom
  obtain ⟨Df, hfDf, _⟩ := hMap1F.2 f hfℱ
  obtain ⟨p₀, hp₀H, hp₀D⟩ := hHMeet Df (ZFSet.mem_union.mpr (Or.inl (mem_ran.mpr ⟨f, hfDf⟩)))
  obtain ⟨s₀, hs₀, A₀, hA₀, rfl, hfA₀⟩ := hD1Spec f Df hfDf p₀ hp₀D
  obtain ⟨N, hNW, hs₀F⟩ := mem_finSeqs.mp hs₀
  refine ⟨N, hNW, fun n hnW hNn => ?_⟩
  obtain ⟨En, hnEn, _⟩ := hMap2F.2 n hnW
  obtain ⟨p₁, hp₁H, hp₁E⟩ := hHMeet En (ZFSet.mem_union.mpr (Or.inr (mem_ran.mpr ⟨n, hnEn⟩)))
  obtain ⟨s₁, hs₁, A₁, hA₁, rfl, hns₁⟩ := hD2Spec n En hnEn p₁ hp₁E
  obtain ⟨p₂, hp₂H, hp₂₀, hp₂₁⟩ := hHDir _ hp₀H _ hp₁H
  obtain ⟨s₂, hs₂, A₂, hA₂, rfl⟩ := ZFSet.mem_prod.mp (hHSub hp₂H)
  have hle₀ := (b3HechlerPoset_le_iff hℱM hs₂ hA₂ hs₀ hA₀).mp hp₂₀
  have hle₁ := (b3HechlerPoset_le_iff hℱM hs₂ hA₂ hs₁ hA₁).mp hp₂₁
  have hns₂ : n ∈ dom s₂ := let ⟨y, hy⟩ := mem_dom.mp hns₁; mem_dom.mpr ⟨y, hle₁.1 hy⟩
  have hnNot : n ∉ dom s₀ := fun h => ZFSet.mem_irrefl n (hNn ((dom_eq_of_isFunc hs₀F) ▸ h))
  obtain ⟨_, _, hs₂F⟩ := mem_finSeqs.mp hs₂
  have hs₂n := pair_apply_mem (isFunction_of_isFunc hs₂F) hns₂
  have hfFunc := (mem_omegaFunsIn.mp (hℱSub hfℱ)).2
  have hfn := pair_apply_mem (isFunction_of_isFunc hfFunc) ((dom_eq_of_isFunc hfFunc).symm ▸ hnW)
  have hgnEq : apply g n = apply s₂ n := apply_eq_of_mem (isFunction_of_isFunc hgFunc)
    (ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hnW, (ZFSet.pair_mem_prod.mp (hs₂F.1 hs₂n)).2⟩,
      ZFSet.pair s₂ A₂, hp₂H, s₂, hs₂, A₂, hA₂, rfl, hs₂n⟩)
  rw [hgnEq]
  exact (isOrdinal_omega.mem (ZFSet.pair_mem_prod.mp (hs₂F.1 hs₂n)).2).isTransitive _
    (hle₀.2.2 n hns₂ hnNot f hfA₀ (apply f n) (ZFSet.pair_mem_prod.mp (hfFunc.1 hfn)).2
      (apply s₂ n) (ZFSet.pair_mem_prod.mp (hs₂F.1 hs₂n)).2 hfn hs₂n)

/-- **Model 7a (`ST + MA(σ-centred) + 𝔠 = ℵ₂`):**
Over `L ⊨ GCH + ⋄` (carrying a normal binary Souslin tree `T₀`), forcing with the length-`ω₂`
finite-support iteration of `σ`-centred posets of size `≤ ℵ₁` yields a countable transitive model
of ZFC satisfying all 13 bundled axioms (separating `MA(σ-centred)` from `MA(ℵ₁)` while preserving
a binary Souslin tree by Kunen VII Exercise H10). -/
theorem exists_ctm_model7a_st_ma_sigma_centred :
    ∃ M : CTM.{u},
      ExistsBinarySouslinTreeIn M.carrier ∧
      MartinAxiomSigmaCentredIn M.carrier ∧
      ¬ CHIn M.carrier ∧
      ContinuumEqAleph2In M.carrier ∧
      PowerAleph1EqContinuumIn M.carrier ∧
      PseudoIntersectionNumberEqContinuumIn M.carrier ∧
      TowerNumberEqContinuumIn M.carrier ∧
      ¬ BoundingNumberEqAleph1In M.carrier ∧
      ¬ TowerNumberEqAleph1In M.carrier ∧
      ¬ SplittingNumberEqAleph1In M.carrier ∧
      ¬ MartinAxiomAleph1In M.carrier ∧
      ¬ DiamondIn M.carrier ∧
      ¬ PowerContinuumGeAlephOmegaIn M.carrier := by
  obtain ⟨M₀, _, hGCH, hDiam⟩ := exists_ctm_constructible.{u}
  have : TransitiveModel M₀.carrier := M₀.model
  obtain ⟨T₀, hT₀M, hST₀⟩ := diamondIn_implies_existsBinarySouslinTreeIn hDiam.2
  obtain ⟨book, hBookM, hBookFunc, hBookSC, hBookHit⟩ :=
    b3_exists_sigmaCentred_book (M := M₀.carrier) hGCH
  let P₂ :=
    fsIterPoset M₀.carrier book hBookM hBookFunc (aleph2In M₀.carrier) (ZFSet.mem_insert _ _)
  have hCCC₂ : HasCCC M₀.carrier P₂ :=
    fsIter_hasCCC M₀ hBookM hBookFunc (aleph2In M₀.carrier) (ZFSet.mem_insert _ _)
  have hPInj : HasInjectionIn M₀.carrier P₂.P (aleph2In M₀.carrier) :=
    hasInjectionIn_fsDomain_aleph2 (M := M₀.carrier)
  obtain ⟨G, hG, _⟩ := exists_generic M₀ P₂ P₂.one_mem_P
  let MG := (M₀.extend P₂ hG).carrier
  have : TransitiveModel MG := (M₀.extend P₂ hG).model
  have hST : ExistsBinarySouslinTreeIn MG :=
    ⟨T₀, subset_genericExtension P₂ hG.one_mem hT₀M,
      fsIter_sigmaCentred_preserves_binarySouslinTree M₀ hBookM hBookFunc
        (fun β hβ2 hGood Gβ hGβ => (b3_fsIter_isSigmaCentred_iff M₀ hBookM hBookFunc
          (ZFSet.mem_insert_of_mem _ hβ2) (apply_mem_codomain hBookFunc hβ2) hGood.1).mp
          (hBookSC β hβ2 hGood) Gβ hGβ)
        (ZFSet.mem_insert _ _) hG hT₀M hST₀⟩
  have hMA1SC : b3MAaleph1SigmaCentred MG :=
    b3_fsIter_satisfies_MA_aleph1_sigmaCentred M₀ hBookM hBookFunc hBookHit hG
  have hNotB1 : ¬ BoundingNumberEqAleph1In MG :=
    b3_ma_aleph1_sigmaCentred_implies_not_boundingNumberEqAleph1In hMA1SC
  have hNotCH : ¬ CHIn MG := fun hCH => hNotB1 (chIn_implies_boundingNumberEqAleph1In hCH)
  have h2ToPowW : HasInjectionIn MG (aleph2In MG) (TransitiveModel.powersetIn MG ZFSet.omega) :=
    hasInjectionIn_cardSuccIn_of_not_hasInjectionIn
      (TransitiveModel.powersetIn_mem TransitiveModel.omega_mem) aleph1In_mem hNotCH
  have ⟨hPowWTo2, hPow1To2, hNotPowGe⟩ :=
    ccc_aleph2_poset_cardinal_bounds M₀ P₂ hCCC₂ hPInj hGCH hG
  have hC2 : ContinuumEqAleph2In MG := ⟨h2ToPowW, hPowWTo2⟩
  have hMASC : MartinAxiomSigmaCentredIn MG :=
    b3_ma_aleph1_sc_and_c2_implies_martinAxiomSigmaCentredIn hMA1SC hC2
  have hP1 : PowerAleph1EqContinuumIn MG :=
    hasInjectionIn_trans (TransitiveModel.powersetIn_mem aleph1In_mem) aleph2In_mem
      (TransitiveModel.powersetIn_mem TransitiveModel.omega_mem) hPow1To2 h2ToPowW
  have hPC : PseudoIntersectionNumberEqContinuumIn MG :=
    martinAxiomSigmaCentredIn_implies_pseudoIntersectionNumberEqContinuumIn hMASC
  have hTC : TowerNumberEqContinuumIn MG :=
    pseudoIntersectionNumberEqContinuumIn_implies_towerNumberEqContinuumIn hPC
  have hNotT1 : ¬ TowerNumberEqAleph1In MG := fun hT1 =>
    not_chIn_and_towerNumberEqAleph1In_implies_not_towerNumberEqContinuumIn hNotCH hT1 hTC
  have hNotS1 : ¬ SplittingNumberEqAleph1In MG := fun hS1 =>
    hNotT1 (splittingNumberEqAleph1In_implies_towerNumberEqAleph1In hS1)
  have hNotMA1 : ¬ MartinAxiomAleph1In MG := fun hMA1 =>
    martinAxiomAleph1In_implies_not_existsBinarySouslinTreeIn hMA1 hST
  have hNotDiam : ¬ DiamondIn MG := fun hD => hNotCH (diamondIn_implies_chIn hD)
  exact ⟨M₀.extend P₂ hG, hST, hMASC, hNotCH, hC2, hP1, hPC, hTC, hNotB1, hNotT1, hNotS1,
    hNotMA1, hNotDiam, hNotPowGe⟩

end Part2CModel7a

end TopologyByExample.Forcing
