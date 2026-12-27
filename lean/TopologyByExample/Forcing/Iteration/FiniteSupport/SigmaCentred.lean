/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Axioms.SmallSubposets
public import TopologyByExample.Forcing.Examples.MartinAxiom

/-!
# Finite support iterations of `σ`-centred posets

Let `M` be a countable transitive model of `2^{ℵ₁} ≤ ℵ₂`. There is a book of length `ω₂` whose
iterands are all `σ`-centred posets on `ω₁` and which treats every name of such a poset cofinally
often (`b3_exists_sigmaCentred_book`; `exists_sigmaCentred_book_of_gch` is the case of `GCH`). The
finite support iteration along such a book forces Martin's axiom for `σ`-centred posets of size `ℵ₁`
(`b3_fsIter_satisfies_MA_aleph1_sigmaCentred`).

This file was written by Gemini (Google's AI model) and refactored by Claude (Anthropic's AI model)
working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

/-- The nice name for the empty relation on `ω₁`, which is not a preorder. -/
def b3FBad (M : Set ZFSet.{u}) [TransitiveModel M] : ZFSet.{u} :=
  ZFSet.prod (ZFSet.prod (aleph1In M) (aleph1In M)) {∅}

theorem b3FBad_mem_fsNicePreorders {M : Set ZFSet.{u}} [TransitiveModel M] :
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

theorem b3_not_fsIsPreorder_fBad {M : Set ZFSet.{u}} [TransitiveModel M]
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
theorem b3_sigmaCentred_book_scDef {M : Set ZFSet.{u}} [TransitiveModel M] :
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

/-- Under `2^{ℵ₁} ≤ ℵ₂` in `M`, there exists a filtered bookkeeping function
`book : ω₂^M → fsNicePreorders M` such that every active stage (`FSStageGood`) satisfies
`b3FSIsSigmaCentred`, and every `F` forced to be a `σ`-centred preorder above `α₀` is accepted
cofinally in `ω₂^M`. -/
theorem b3_exists_sigmaCentred_book {M : Set ZFSet.{u}} [TransitiveModel M]
    (hPow1To2 : HasInjectionIn M (TransitiveModel.powersetIn M (aleph1In M)) (aleph2In M)) :
    ∃ book ∈ M, ZFSet.IsFunc (aleph2In M) (fsNicePreorders M) book ∧
      (∀ β ∈ aleph2In M, FSStageGood M β (fsIterLe M book β) (apply book β) →
        b3FSIsSigmaCentred M β (fsIterLe M book β) (apply book β)) ∧
      (∀ F ∈ fsNicePreorders M, ∀ α₀ ∈ aleph2In M,
        (∀ α ∈ aleph2In M, α₀ ∈ α →
          FSIsPreorder M α (fsIterLe M book α) F ∧ b3FSIsSigmaCentred M α (fsIterLe M book α) F) →
        ∃ α ∈ aleph2In M, α₀ ∈ α ∧ apply book α = F) := by
  obtain ⟨rawBook, hRawM, hRawFunc, hRawHit⟩ := exists_fsBookkeeping_of_pow1To2 (M := M) hPow1To2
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

/-- Under `GCH`, the book of `b3_exists_sigmaCentred_book` exists. -/
theorem exists_sigmaCentred_book_of_gch {M : Set ZFSet.{u}} [TransitiveModel M]
    (hGCH : GCHIn M) :
    ∃ book ∈ M, ZFSet.IsFunc (aleph2In M) (fsNicePreorders M) book ∧
      (∀ β ∈ aleph2In M, FSStageGood M β (fsIterLe M book β) (apply book β) →
        b3FSIsSigmaCentred M β (fsIterLe M book β) (apply book β)) ∧
      (∀ F ∈ fsNicePreorders M, ∀ α₀ ∈ aleph2In M,
        (∀ α ∈ aleph2In M, α₀ ∈ α →
          FSIsPreorder M α (fsIterLe M book α) F ∧ b3FSIsSigmaCentred M α (fsIterLe M book α) F) →
        ∃ α ∈ aleph2In M, α₀ ∈ α ∧ apply book α = F) :=
  b3_exists_sigmaCentred_book
    (hGCH _ aleph1In_mem isCardinalIn_aleph1In (omega_subset_alephNatIn 1))

/-- Helper for `b3_transfer_sigmaCentred_poset`: surjection `πs : ω₁ → poset.P` with `πs(∅) = one`.
-/
theorem b3_transfer_sc_surj {M : Set ZFSet.{u}} [TransitiveModel M]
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
theorem b3_transfer_sc_pullback_le {M : Set ZFSet.{u}} [TransitiveModel M]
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
theorem b3_transfer_sigmaCentred_poset {M : Set ZFSet.{u}} [TransitiveModel M]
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
theorem b3_fsIter_cond_sc_fprime {M : Set ZFSet.{u}} [TransitiveModel M]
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
theorem b3_fsIter_cond_sc_all (M : CTM.{u}) {book F_le h_c α₂ α₃ p₁ F' α : ZFSet.{u}}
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
theorem b3_fsIter_conditioned_sigmaCentred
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

/-- Helper: given nice names `F_le, h_c ∈ fsNicePreorders M` evaluating to a preorder and a
`σ`-centred colouring in `M[G]`, there is `p₁ ∈ G` forcing both properties in `P₂`. -/
theorem b3_fsIter_condition_sigmaCentred (M : CTM.{u}) {book F_le h_c : ZFSet.{u}}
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
theorem b3_fsIter_ma_sc_push_filter {MG : Set ZFSet.{u}} [TransitiveModel MG]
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
theorem b3_fsIter_satisfies_MA_aleph1_sigmaCentred (M : CTM.{u}) {book : ZFSet.{u}}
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
    fsIter_stage_generic_filter M hBookM hBookFunc hα2 (hBookα.symm ▸ hStageGood) hG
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

end TopologyByExample.Forcing
