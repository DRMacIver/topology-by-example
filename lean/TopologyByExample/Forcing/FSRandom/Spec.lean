/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FSRandom.TreeSpec
import Mathlib.Algebra.BigOperators.Fin
import TopologyByExample.Forcing.Layer023
import all TopologyByExample.Forcing.Iteration.FiniteSupport
import all TopologyByExample.Forcing.Examples.RandomModel
import all TopologyByExample.Forcing.Examples.SigmaCentredPart2Base
import all TopologyByExample.Forcing.Examples.RandomCichonBase
import all TopologyByExample.Forcing.FSRandom.TreeSpec

/-!
# Dynamic Bookkeeping for FS-Iterated Random Forcing

This module constructs the length-`ω₂` finite-support iteration of single-real random forcing over
any countable transitive model `M ⊨ GCH` using `b3_exists_dynamic_fsBook`:

* **`FSRandomStage M α leα F`**: asserts that `F ∈ fsNicePreorders M` is forced by `(fsDomain M α,
  leα)` to be the inclusion preorder on all pruned positive-measure binary trees in `M[G_α]`, via
  a ground-model surjection `e : ω₁^M \ {∅} ↠ fsRndTreeNames M α`.
* **`exists_fsRandomStage_of_gch`**: constructs such an `F ∈ fsNicePreorders M` at any stage
  `α ∈ ω₂^M` of any `fsIterPoset` over `M ⊨ CH`.
* **`fsRandomStage_implies_stageGood`**: proves that every stage satisfying `FSRandomStage`
  automatically satisfies `FSStageGood` (in particular, its generic stage poset is ccc in `M[G_α]`
  by the finite `k + 2`-antichain measure bound).
* **`exists_fsRandomBook_of_gch`**: constructs `book : ω₂^M → fsNicePreorders M` in `M` such that
  every stage `α ∈ ω₂^M` satisfies both `FSRandomStage` and `FSStageGood`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

section FSRandomBook

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-! ## Section 1: Stage Predicate `FSRandomStage` & Definability -/

/-- `FSRandomStageWith M α leα F e` asserts that `e : ω₁^M \ {∅} ↠ fsRndTreeNames M α` witnesses
`FSRandomStage M α leα F`. -/
def FSRandomStageWith (M : Set ZFSet.{u}) [TransitiveModel M]
    (α leα F e : ZFSet.{u}) : Prop :=
  α ∈ aleph2In M ∧ F ∈ fsNicePreorders M ∧
    ZFSet.IsFunc (aleph1In M) (fsRndTreeNames M α) e ∧
    (∀ τ ∈ fsRndTreeNames M α, ∃ ξ ∈ aleph1In M, ξ ≠ ∅ ∧ ZFSet.pair ξ τ ∈ e) ∧
    ∀ p ∈ fsDomain M α, ∀ ξ ∈ aleph1In M, ∀ η ∈ aleph1In M,
      FSNameMem (fsDomain M α) leα F p ξ η ↔ fsRndEffSub M α leα e p ξ η

/-- `FSRandomStage M α leα F` asserts that `α ∈ ω₂^M`, `F ∈ fsNicePreorders M`, and there exists
a surjection `e : ω₁^M \ {∅} ↠ fsRndTreeNames M α` in `M` such that `FSNameMem` of `F` equals
`fsRndEffSub` for `e`. -/
def FSRandomStage (M : Set ZFSet.{u}) [TransitiveModel M]
    (α leα F : ZFSet.{u}) : Prop :=
  α ∈ aleph2In M ∧ F ∈ fsNicePreorders M ∧
    ∃ e ∈ M, ZFSet.IsFunc (aleph1In M) (fsRndTreeNames M α) e ∧
      (∀ τ ∈ fsRndTreeNames M α, ∃ ξ ∈ aleph1In M, ξ ≠ ∅ ∧ ZFSet.pair ξ τ ∈ e) ∧
      ∀ p ∈ fsDomain M α, ∀ ξ ∈ aleph1In M, ∀ η ∈ aleph1In M,
        FSNameMem (fsDomain M α) leα F p ξ η ↔ fsRndEffSub M α leα e p ξ η

/-- Characterization of `τ ∈ fsRndTreeNames M α` inside the fixed container
`fsRndTreeNames M ω₂^M`. -/
theorem mem_fsRndTreeNames_iff_sub {α τ : ZFSet.{u}} (hα2 : α ∈ aleph2In M) :
    τ ∈ fsRndTreeNames M α ↔
      τ ∈ fsRndTreeNames M (aleph2In M) ∧
      ∀ s ∈ rndBinSeqs.{u}, ∀ S ∈ ran τ, ZFSet.pair s S ∈ τ → ∀ t ∈ S, dom t ⊆ α := by
  have hαM := TransitiveModel.trans aleph2In_mem hα2
  have hαSub : α ⊆ aleph2In M := isOrdinal_aleph2In.isTransitive _ hα2
  have hDom := fun x => mem_fsDomain_iff_dom_subset (M := M) hαM aleph2In_mem hαSub (p := x)
  have hB : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  have hPαM := fsDomain_mem (M := M) hαM
  have hP2M := fsDomain_mem (M := M) aleph2In_mem
  constructor
  · intro hτ
    obtain ⟨hτM, hτFunc⟩ := (TransitiveModel.mem_funsIn hB (cntSubsetsIn_mem hPαM)).mp hτ
    refine ⟨(TransitiveModel.mem_funsIn hB (cntSubsetsIn_mem hP2M)).mpr ⟨hτM, fun pr hpr => ?_,
        hτFunc.2⟩, fun s _ S _ hsS t htS => ?_⟩
    · obtain ⟨s, hs, S, hSC, rfl⟩ := ZFSet.mem_prod.mp (hτFunc.1 hpr)
      obtain ⟨hSM, hSSub, hSCnt⟩ := (mem_cntSubsetsIn hPαM).mp hSC
      exact ZFSet.pair_mem_prod.mpr ⟨hs, (mem_cntSubsetsIn hP2M).mpr
        ⟨hSM, fun x hx => (hDom x).mp (hSSub hx) |>.1, hSCnt⟩⟩
    · have hSC := (ZFSet.pair_mem_prod.mp (hτFunc.1 hsS)).2
      exact ((hDom t).mp (((mem_cntSubsetsIn hPαM).mp hSC).2.1 htS)).2
  · rintro ⟨hτ2, hAllDom⟩
    obtain ⟨hτM, hτFunc⟩ := (TransitiveModel.mem_funsIn hB (cntSubsetsIn_mem hP2M)).mp hτ2
    refine (TransitiveModel.mem_funsIn hB (cntSubsetsIn_mem hPαM)).mpr ⟨hτM, fun pr hpr => ?_,
      hτFunc.2⟩
    obtain ⟨s, hs, S, hSC, rfl⟩ := ZFSet.mem_prod.mp (hτFunc.1 hpr)
    obtain ⟨hSM, hSSub, hSCnt⟩ := (mem_cntSubsetsIn hP2M).mp hSC
    exact ZFSet.pair_mem_prod.mpr ⟨hs, (mem_cntSubsetsIn hPαM).mpr
      ⟨hSM, fun t ht => (hDom t).mpr ⟨hSSub ht, hAllDom s hs S (mem_ran.mpr ⟨s, hpr⟩) hpr t ht⟩,
       hSCnt⟩⟩

/-- Helper: `DefinablePred M` for `τ ∈ fsRndTreeNames M α` (raw form for `α ∈ ω₂^M`). -/
private theorem definablePred_mem_fsRndTreeNames_raw :
    DefinablePred M (fun ρ =>
      ρ 0 ∈ fsRndTreeNames M (aleph2In M) ∧
      ∀ s ∈ rndBinSeqs.{u}, ∀ S ∈ ran (ρ 0), ZFSet.pair s S ∈ ρ 0 → ∀ t ∈ S, dom t ⊆ ρ 1) := by
  have hB : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  have hN2M : fsRndTreeNames M (aleph2In M) ∈ M := fsRndTreeNames_mem aleph2In_mem
  have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∀ s ∈ ρ 2, ∀ S ∈ ran (ρ 0), ZFSet.pair s S ∈ ρ 0 → ∀ t ∈ S, dom t ⊆ ρ 1) :=
    PureDelta0.ball 2 (PureDelta0.ball_ran 1 ((PureDelta0.pair_mem 1 0 2).imp
      (PureDelta0.ball 0 (PureDelta0.ball_dom 0 (PureDelta0.mem 0 5)))))
  have hDomSub : DefinablePred M (fun ρ =>
      ∀ s ∈ rndBinSeqs.{u}, ∀ S ∈ ran (ρ 0), ZFSet.pair s S ∈ ρ 0 → ∀ t ∈ S, dom t ⊆ ρ 1) := by
    obtain ⟨φ, _, hReal⟩ := hRaw.exists_formula
    let mp : ℕ → ℕ | 0 => 0 | 1 => 2 | _ => 1
    refine ⟨φ.reindex mp, fun _ => rndBinSeqs.{u}, fun _ => hB, fun ρ hρ => ?_⟩
    rw [realize_reindex]
    refine Iff.trans ?_ (hReal M TransitiveModel.trans _
      (fun i => interleave_mem hρ (fun _ => hB) (mp i))).symm
    have h0 : interleave ρ (fun _ => rndBinSeqs.{u}) (mp 0) = ρ 0 := interleave_even ρ _ 0
    have h1 : interleave ρ (fun _ => rndBinSeqs.{u}) (mp 1) = ρ 1 := interleave_even ρ _ 1
    have h2 : interleave ρ (fun _ => rndBinSeqs.{u}) (mp 2) = rndBinSeqs.{u} :=
      interleave_odd ρ _ 0
    dsimp only [Function.comp_apply]; rw [h0, h1, h2]
  exact (DefinablePred.mem_const hN2M 0).and hDomSub

/-- Helper: `DefinablePred M` for `FSNameMem` in raw `apply`-free form.
Env: `0=α, 1=leα, 2=F, 3=p, 4=ξ, 5=η`. -/
private theorem definablePred_fsNameMem_raw :
    DefinablePred M (fun ρ =>
      ∀ q ∈ fsDomain M (aleph2In M), dom q ⊆ ρ 0 → ZFSet.pair q (ρ 3) ∈ ρ 1 →
        ∃ r ∈ fsDomain M (aleph2In M), dom r ⊆ ρ 0 ∧ ZFSet.pair r q ∈ ρ 1 ∧
          ∃ S ∈ ran (ρ 2), ZFSet.pair (ZFSet.pair (ρ 4) (ρ 5)) S ∈ ρ 2 ∧
            ∃ t ∈ S, t ∈ fsDomain M (aleph2In M) ∧ dom t ⊆ ρ 0 ∧ ZFSet.pair r t ∈ ρ 1) := by
  have hP2M : fsDomain M (aleph2In M) ∈ M := fsDomain_mem aleph2In_mem
  have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∀ q ∈ ρ 6, dom q ⊆ ρ 0 → ZFSet.pair q (ρ 3) ∈ ρ 1 →
        ∃ r ∈ ρ 6, dom r ⊆ ρ 0 ∧ ZFSet.pair r q ∈ ρ 1 ∧
          ∃ S ∈ ran (ρ 2), (∃ u ∈ dom (ρ 2), u = ZFSet.pair (ρ 4) (ρ 5) ∧ ZFSet.pair u S ∈ ρ 2) ∧
            ∃ t ∈ S, t ∈ ρ 6 ∧ dom t ⊆ ρ 0 ∧ ZFSet.pair r t ∈ ρ 1) :=
    PureDelta0.ball 6 ((PureDelta0.ball_dom 0 (PureDelta0.mem 0 2)).imp
      ((PureDelta0.pair_mem 0 4 2).imp (PureDelta0.bex 7
        ((PureDelta0.ball_dom 0 (PureDelta0.mem 0 3)).and
          ((PureDelta0.pair_mem 0 1 3).and
            (PureDelta0.bex_ran 4 ((PureDelta0.bex_dom 5
              ((PureDelta0.isPair 8 9 0).and (PureDelta0.pair_mem 0 1 6))).and
              (PureDelta0.bex 0 ((PureDelta0.mem 0 10).and
                ((PureDelta0.ball_dom 0 (PureDelta0.mem 0 5)).and
                  (PureDelta0.pair_mem 2 0 5)))))))))))
  obtain ⟨φ, _, hReal⟩ := hRaw.exists_formula
  let mp : ℕ → ℕ | 0 => 0 | 1 => 2 | 2 => 4 | 3 => 6 | 4 => 8 | 5 => 10 | _ => 1
  refine ⟨φ.reindex mp, fun _ => fsDomain M (aleph2In M), fun _ => hP2M, fun ρ hρ => ?_⟩
  rw [realize_reindex]
  refine Iff.trans ?_ (hReal M TransitiveModel.trans _
    (fun i => interleave_mem hρ (fun _ => hP2M) (mp i))).symm
  have h0 : interleave ρ (fun _ => fsDomain M (aleph2In M)) (mp 0) = ρ 0 := interleave_even ρ _ 0
  have h1 : interleave ρ (fun _ => fsDomain M (aleph2In M)) (mp 1) = ρ 1 := interleave_even ρ _ 1
  have h2 : interleave ρ (fun _ => fsDomain M (aleph2In M)) (mp 2) = ρ 2 := interleave_even ρ _ 2
  have h3 : interleave ρ (fun _ => fsDomain M (aleph2In M)) (mp 3) = ρ 3 := interleave_even ρ _ 3
  have h4 : interleave ρ (fun _ => fsDomain M (aleph2In M)) (mp 4) = ρ 4 := interleave_even ρ _ 4
  have h5 : interleave ρ (fun _ => fsDomain M (aleph2In M)) (mp 5) = ρ 5 := interleave_even ρ _ 5
  have h6 : interleave ρ (fun _ => fsDomain M (aleph2In M)) (mp 6) = fsDomain M (aleph2In M) :=
    interleave_odd ρ _ 0
  dsimp only [Function.comp_apply]; rw [h0, h1, h2, h3, h4, h5, h6]
  exact forall_congr' fun q => imp_congr_right fun _ => imp_congr_right fun _ =>
    imp_congr_right fun _ => exists_congr fun r => and_congr_right fun _ =>
    and_congr_right fun _ => and_congr_right fun _ => exists_congr fun S =>
    and_congr_right fun _ => and_congr_left fun _ =>
      ⟨fun h => ⟨ZFSet.pair (ρ 4) (ρ 5), mem_dom.mpr ⟨S, h⟩, rfl, h⟩,
       fun ⟨u, _, hu, h⟩ => hu ▸ h⟩

/-- `FSRandomStageWith M` is definable in `M` (`ρ 0 = e`, `ρ 1 = α`, `ρ 2 = leα`, `ρ 3 = F`). -/
theorem definablePred_fsRandomStageWith :
    DefinablePred M (fun ρ => FSRandomStageWith M (ρ 1) (ρ 2) (ρ 3) (ρ 0)) := by
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have h2M : aleph2In M ∈ M := aleph2In_mem
  have hNiceM : fsNicePreorders M ∈ M := fsNicePreorders_mem
  have hP2M : fsDomain M (aleph2In M) ∈ M := fsDomain_mem h2M
  have hN2M : fsRndTreeNames M (aleph2In M) ∈ M := fsRndTreeNames_mem h2M
  have h0M : (∅ : ZFSet.{u}) ∈ M := TransitiveModel.empty_mem M
  have hPairMem : DefinablePred M (fun ρ => ZFSet.pair (ρ 0) (ρ 1) ∈ ρ 2) :=
    b3_pureDelta0_toDefinablePred (PureDelta0.pair_mem 0 1 2)
  have hMemTN := definablePred_mem_fsRndTreeNames_raw (M := M)
  have hMemDom := definablePred_mem_fsDomain_raw (M := M)
  have hNameMem := definablePred_fsNameMem_raw (M := M)
  have hEffSub := definablePred_fsRndEffSubRaw (M := M)
  have hFuncBase : DefinablePred M (fun ρ =>
      (∀ z ∈ ρ 0, ∃ ξ ∈ aleph1In M, ∃ τ ∈ ran (ρ 0), z = ZFSet.pair ξ τ) ∧
      (∀ ξ ∈ aleph1In M, ∃ τ ∈ ran (ρ 0), ZFSet.pair ξ τ ∈ ρ 0) ∧
      (∀ ξ ∈ aleph1In M, ∀ τ₁ ∈ ran (ρ 0), ∀ τ₂ ∈ ran (ρ 0),
        ZFSet.pair ξ τ₁ ∈ ρ 0 → ZFSet.pair ξ τ₂ ∈ ρ 0 → τ₁ = τ₂)) := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        (∀ z ∈ ρ 0, ∃ ξ ∈ ρ 1, ∃ τ ∈ ran (ρ 0), z = ZFSet.pair ξ τ) ∧
        (∀ ξ ∈ ρ 1, ∃ τ ∈ ran (ρ 0), ZFSet.pair ξ τ ∈ ρ 0) ∧
        (∀ ξ ∈ ρ 1, ∀ τ₁ ∈ ran (ρ 0), ∀ τ₂ ∈ ran (ρ 0),
          ZFSet.pair ξ τ₁ ∈ ρ 0 → ZFSet.pair ξ τ₂ ∈ ρ 0 → τ₁ = τ₂)) :=
      (PureDelta0.ball 0 (PureDelta0.bex 2 (PureDelta0.bex_ran 2 (PureDelta0.isPair 1 0 2)))).and
        ((PureDelta0.ball 1 (PureDelta0.bex_ran 1 (PureDelta0.pair_mem 1 0 2))).and
          (PureDelta0.ball 1 (PureDelta0.ball_ran 1 (PureDelta0.ball_ran 2
            ((PureDelta0.pair_mem 2 1 3).imp
              ((PureDelta0.pair_mem 2 0 3).imp (PureDelta0.eq 1 0)))))))
    obtain ⟨φ, _, hReal⟩ := hRaw.exists_formula
    let mp : ℕ → ℕ | 0 => 0 | _ => 1
    refine ⟨φ.reindex mp, fun _ => aleph1In M, fun _ => h1M, fun ρ hρ => ?_⟩
    rw [realize_reindex]
    refine Iff.trans ?_ (hReal M TransitiveModel.trans _
      (fun i => interleave_mem hρ (fun _ => h1M) (mp i))).symm
    have h0 : interleave ρ (fun _ => aleph1In M) (mp 0) = ρ 0 := interleave_even ρ _ 0
    have h1 : interleave ρ (fun _ => aleph1In M) (mp 1) = aleph1In M := interleave_odd ρ _ 0
    dsimp only [Function.comp_apply]; rw [h0, h1]
  have hRanSub : DefinablePred M (fun ρ =>
      ∀ τ ∈ ran (ρ 0), τ ∈ fsRndTreeNames M (aleph2In M) ∧
        ∀ s ∈ rndBinSeqs.{u}, ∀ S ∈ ran τ, ZFSet.pair s S ∈ τ → ∀ t ∈ S, dom t ⊆ ρ 1) :=
    (((b3_pureDelta0_toDefinablePred (PureDelta0.mem_ran 0 1)).imp
      (hMemTN.reindex (fun | 0 => 0 | _ => 2))).all).of_iff fun ρ hρ => by
      simp only [envCons_zero]
      exact ⟨fun h τ hτ => h τ (TransitiveModel.trans (ran_mem (hρ 0)) hτ) hτ,
        fun h τ _ hτ => h τ hτ⟩
  have hSurj : DefinablePred M (fun ρ =>
      ∀ τ ∈ fsRndTreeNames M (aleph2In M),
        (∀ s ∈ rndBinSeqs.{u}, ∀ S ∈ ran τ, ZFSet.pair s S ∈ τ → ∀ t ∈ S, dom t ⊆ ρ 1) →
        ∃ ξ ∈ aleph1In M, ξ ≠ ∅ ∧ ZFSet.pair ξ τ ∈ ρ 0) := by
    have hExXi := ((DefinablePred.mem_const h1M 0).and
      ((DefinablePred.eq_const h0M 0).not.and
        (hPairMem.reindex (fun | 0 => 0 | 1 => 1 | _ => 2)))).ex
    refine ((hMemTN.reindex (fun | 0 => 0 | _ => 2)).imp hExXi).all.of_iff fun _ _ => ?_
    simp only [envCons_zero]
    constructor
    · intro h τ hτ2 hDom
      obtain ⟨ξ, _, hξ1, hne, hξτ⟩ := h τ (TransitiveModel.trans hN2M hτ2) ⟨hτ2, hDom⟩
      exact ⟨ξ, hξ1, hne, hξτ⟩
    · intro h τ _ ⟨hτ2, hDom⟩
      obtain ⟨ξ, hξ1, hne, hξτ⟩ := h τ hτ2 hDom
      exact ⟨ξ, TransitiveModel.trans h1M hξ1, hξ1, hne, hξτ⟩
  have hIffAll : DefinablePred M (fun ρ =>
      ∀ p ∈ fsDomain M (aleph2In M), dom p ⊆ ρ 1 → ∀ ξ ∈ aleph1In M, ∀ η ∈ aleph1In M,
        (∀ q ∈ fsDomain M (aleph2In M), dom q ⊆ ρ 1 → ZFSet.pair q p ∈ ρ 2 →
          ∃ r ∈ fsDomain M (aleph2In M), dom r ⊆ ρ 1 ∧ ZFSet.pair r q ∈ ρ 2 ∧
            ∃ S ∈ ran (ρ 3), ZFSet.pair (ZFSet.pair ξ η) S ∈ ρ 3 ∧
              ∃ t ∈ S, t ∈ fsDomain M (aleph2In M) ∧ dom t ⊆ ρ 1 ∧ ZFSet.pair r t ∈ ρ 2) ↔
        fsRndEffSubRaw M (ρ 1) (ρ 2) (ρ 0) p ξ η) := by
    have hBody := (hNameMem.reindex (fun | 0 => 4 | 1 => 5 | 2 => 6 | 3 => 2 | 4 => 1 | _ => 0)).iff
      (hEffSub.reindex (fun | 0 => 4 | 1 => 5 | 2 => 3 | 3 => 2 | 4 => 1 | _ => 0))
    have hAllEta := ((DefinablePred.mem_const h1M 0).imp hBody).all
    have hAllXi := ((DefinablePred.mem_const h1M 0).imp hAllEta).all
    have hAllP := ((hMemDom.reindex (fun | 0 => 0 | _ => 2)).imp hAllXi).all
    refine hAllP.of_iff fun _ _ => ?_
    simp only [envCons_zero]
    exact ⟨fun h p hp hD ξ hξ η hη => h p (TransitiveModel.trans hP2M hp) ⟨hp, hD⟩ ξ
        (TransitiveModel.trans h1M hξ) hξ η (TransitiveModel.trans h1M hη) hη,
      fun h p _ ⟨hp, hD⟩ ξ _ hξ η _ hη => h p hp hD ξ hξ η hη⟩
  have hBody := hFuncBase.and (hRanSub.and (hSurj.and hIffAll))
  refine ((DefinablePred.mem_const h2M 1).and
    ((DefinablePred.mem_const hNiceM 3).and hBody)).of_iff fun ρ _ => ?_
  refine and_congr_right fun hα2 => and_congr_right fun hFN => ?_
  have hαM := TransitiveModel.trans h2M hα2
  have hαSub : ρ 1 ⊆ aleph2In M := isOrdinal_aleph2In.isTransitive _ hα2
  have hDom := fun x => mem_fsDomain_iff_dom_subset (M := M) hαM h2M hαSub (p := x)
  have hFFn := ((TransitiveModel.mem_funsIn (TransitiveModel.prod_mem h1M h1M)
    (cntSubsetsIn_mem hP2M)).mp hFN).2
  have hNameIff : ∀ p ξ η, ξ ∈ aleph1In M → η ∈ aleph1In M →
      (FSNameMem (fsDomain M (ρ 1)) (ρ 2) (ρ 3) p ξ η ↔
        ∀ q ∈ fsDomain M (aleph2In M), dom q ⊆ ρ 1 → ZFSet.pair q p ∈ ρ 2 →
          ∃ r ∈ fsDomain M (aleph2In M), dom r ⊆ ρ 1 ∧ ZFSet.pair r q ∈ ρ 2 ∧
            ∃ S ∈ ran (ρ 3), ZFSet.pair (ZFSet.pair ξ η) S ∈ ρ 3 ∧
              ∃ t ∈ S, t ∈ fsDomain M (aleph2In M) ∧ dom t ⊆ ρ 1 ∧ ZFSet.pair r t ∈ ρ 2) := by
    intro p ξ η hξ hη
    have hApp := pair_apply_mem (isFunction_of_isFunc hFFn)
      ((dom_eq_of_isFunc hFFn).symm ▸ ZFSet.pair_mem_prod.mpr ⟨hξ, hη⟩)
    simp only [FSNameMem, hDom, and_imp]
    refine forall_congr' fun q => imp_congr_right fun _ => imp_congr_right fun _ =>
      imp_congr_right fun _ => exists_congr fun r =>
      ⟨fun ⟨⟨hrP, hrD⟩, hrq, t, ht, ⟨htP, htD⟩, hrt⟩ =>
        ⟨hrP, hrD, hrq, apply (ρ 3) (ZFSet.pair ξ η), mem_ran.mpr ⟨_, hApp⟩, hApp,
          t, ht, htP, htD, hrt⟩,
       fun ⟨hrP, hrD, hrq, S, _, hS, t, ht, htP, htD, hrt⟩ =>
        ⟨⟨hrP, hrD⟩, hrq, t, ((isFunction_of_isFunc hFFn).2 _ S _ hS hApp) ▸ ht,
          ⟨htP, htD⟩, hrt⟩⟩
  constructor
  · rintro ⟨⟨hE1, hE2, hE3⟩, hERan, hESurj, hEIff⟩
    have heFunc : ZFSet.IsFunc (aleph1In M) (fsRndTreeNames M (ρ 1)) (ρ 0) :=
      ⟨fun z hz => by
        obtain ⟨ξ, hξ, τ, hτR, rfl⟩ := hE1 z hz
        exact ZFSet.pair_mem_prod.mpr ⟨hξ, (mem_fsRndTreeNames_iff_sub hα2).mpr (hERan τ hτR)⟩,
       fun ξ hξ => by
        obtain ⟨τ, hτR, hξτ⟩ := hE2 ξ hξ
        exact ⟨τ, hξτ, fun τ' hξτ' => hE3 ξ hξ τ' (mem_ran.mpr ⟨ξ, hξτ'⟩) τ hτR hξτ' hξτ⟩⟩
    refine ⟨heFunc, fun τ hτ => by
        obtain ⟨hτ2, hDomT⟩ := (mem_fsRndTreeNames_iff_sub hα2).mp hτ
        exact hESurj τ hτ2 hDomT,
      fun p hp ξ hξ η hη => by
        have hp' := (hDom p).mp hp
        rw [hNameIff p ξ η hξ hη, fsRndEffSub_iff_raw hα2 heFunc hξ hη]
        exact hEIff p hp'.1 hp'.2 ξ hξ η hη⟩
  · rintro ⟨heFunc, hESurj, hEIff⟩
    refine ⟨⟨fun z hz => by
        obtain ⟨ξ, hξ, τ, _, rfl⟩ := ZFSet.mem_prod.mp (heFunc.1 hz)
        exact ⟨ξ, hξ, τ, mem_ran.mpr ⟨ξ, hz⟩, rfl⟩,
      fun ξ hξ => let ⟨τ, hξτ, _⟩ := heFunc.2 ξ hξ; ⟨τ, mem_ran.mpr ⟨ξ, hξτ⟩, hξτ⟩,
      fun ξ _ τ₁ _ τ₂ _ h1 h2 => (isFunction_of_isFunc heFunc).2 ξ τ₁ τ₂ h1 h2⟩,
      fun τ hτR => by
        obtain ⟨ξ, hξτ⟩ := mem_ran.mp hτR
        exact (mem_fsRndTreeNames_iff_sub hα2).mp (ZFSet.pair_mem_prod.mp (heFunc.1 hξτ)).2,
      fun τ hτ2 hDomT => hESurj τ ((mem_fsRndTreeNames_iff_sub hα2).mpr ⟨hτ2, hDomT⟩),
      fun p hpP hpD ξ hξ η hη => by
        rw [← hNameIff p ξ η hξ hη, ← fsRndEffSub_iff_raw hα2 heFunc hξ hη]
        exact hEIff p ((hDom p).mpr ⟨hpP, hpD⟩) ξ hξ η hη⟩

/-- `FSRandomStage M` is `Definable3 M`. -/
theorem definable3_fsRandomStage : Definable3 M (FSRandomStage M) :=
  (definablePred_fsRandomStageWith (M := M)).ex.of_iff fun _ _ => by
    simp only [envCons_zero, envCons_succ, FSRandomStageWith, FSRandomStage]
    exact ⟨fun ⟨e, heM, hα, hF, hRest⟩ => ⟨hα, hF, e, heM, hRest⟩,
      fun ⟨hα, hF, e, heM, hRest⟩ => ⟨e, heM, hα, hF, hRest⟩⟩

/-! ## Section 2: Cardinality of `fsRndTreeNames M α` under `CH` & Stage Existence -/

/-- For every `α ∈ ω₂^M`, `fsDomain M α` injects into `ω₁^M` inside `M`. -/
theorem hasInjectionIn_fsDomain_aleph1 {α : ZFSet.{u}} (hα2 : α ∈ aleph2In M) :
    HasInjectionIn M (fsDomain M α) (aleph1In M) := by
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have hαM := TransitiveModel.trans aleph2In_mem hα2
  have hαInj1 : HasInjectionIn M α (aleph1In M) := hasInjectionIn_of_mem_cardSuccIn h1M hα2
  let B := ZFSet.prod α (aleph1In M)
  have hBM : B ∈ M := TransitiveModel.prod_mem hαM h1M
  have hPM := fsDomain_mem (M := M) hαM
  have hFB : finSeqs B ∈ M := finSeqs_mem_of_mem hBM
  have hF1 := finSeqs_mem_of_mem h1M
  let Φ := ZFSet.sep (fun pr => ∃ s p, pr = ZFSet.pair s p ∧ s ∈ finSeqs B ∧ p ∈ fsDomain M α ∧
      ((ran s ∈ fsDomain M α ∧ p = ran s) ∨ (ran s ∉ fsDomain M α ∧ p = ∅)))
    (ZFSet.prod (finSeqs B) (fsDomain M α))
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
    have hD1 := hRaw.toDefinable1 (M := M) [finSeqs B, fsDomain M α] (by simp [hFB, hPM])
    refine TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => ?_)
      (TransitiveModel.prod_mem hFB hPM)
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
         fun hnot r hrP hiff => hnot ((hEqRan r).mp hiff ▸ hrP)⟩)
  have hSurj : HasSurjectionIn M (finSeqs B) (fsDomain M α) := by
    refine ⟨Φ, hΦM, ⟨fun _ hpr => (ZFSet.mem_sep.mp hpr).1, fun s hs => ?_⟩, fun p hp => ?_⟩
    · by_cases hrP : ran s ∈ fsDomain M α
      · refine ⟨ran s, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hs, hrP⟩,
          s, ran s, rfl, hs, hrP, Or.inl ⟨hrP, rfl⟩⟩, fun p' hp' => ?_⟩
        obtain ⟨_, _, _, hp, _, _, ⟨_, rfl⟩ | ⟨hno, _⟩⟩ := ZFSet.mem_sep.mp hp'
        · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; rfl
        · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; exact (hno hrP).elim
      · have h0P := empty_mem_fsDomain (M := M) hαM
        refine ⟨∅, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hs, h0P⟩,
          s, ∅, rfl, hs, h0P, Or.inr ⟨hrP, rfl⟩⟩, fun p' hp' => ?_⟩
        obtain ⟨_, _, _, hp, _, _, ⟨hyes, _⟩ | ⟨_, rfl⟩⟩ := ZFSet.mem_sep.mp hp'
        · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; exact (hrP hyes).elim
        · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; rfl
    · obtain ⟨_, hpSub, hpFn, k, f, _, hfI, hfS⟩ := (mem_fsDomain hαM).mp hp
      let eval := ZFSet.sep (fun q => ∃ x y, q = ZFSet.pair x y ∧ ∃ v, y = ZFSet.pair x v ∧ y ∈ p)
        (ZFSet.prod (dom p) B)
      have hEvalFunc : ZFSet.IsFunc (dom p) B eval := by
        refine ⟨fun _ hq => (ZFSet.mem_sep.mp hq).1, fun x hx => ?_⟩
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
  have hBInj : HasInjectionIn M B (aleph1In M) :=
    hasInjectionIn_trans hBM (TransitiveModel.prod_mem h1M h1M) h1M
      (hasInjectionIn_prod_map hαM h1M h1M h1M hαInj1 (hasInjectionIn_refl h1M))
      (hasInjectionIn_card_prod_self h1M isCardinalIn_aleph1In (omega_subset_alephNatIn 1))
  exact hasInjectionIn_trans hPM hFB h1M (hasInjectionIn_of_hasSurjectionIn hPM hFB hSurj)
    (hasInjectionIn_trans hFB hF1 h1M (hasInjectionIn_finSeqs_map hBM h1M hBInj)
      (hasInjectionIn_finSeqs_card h1M isCardinalIn_aleph1In (omega_subset_alephNatIn 1) hF1))

/-- Under `CHIn M`, for every `α ∈ ω₂^M`, `cntSubsetsIn M (fsDomain M α)` injects into `ω₁^M`. -/
theorem hasInjectionIn_cntSubsets_fsDomain_aleph1 (hCH : CHIn M) {α : ZFSet.{u}}
    (hα2 : α ∈ aleph2In M) :
    HasInjectionIn M (cntSubsetsIn M (fsDomain M α)) (aleph1In M) := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have hαM := TransitiveModel.trans aleph2In_mem hα2
  have hPM := fsDomain_mem (M := M) hαM
  have hCntM := cntSubsetsIn_mem hPM
  have hFPM := TransitiveModel.funsIn_mem hW hPM
  have hFunsPTo1 : HasInjectionIn M (TransitiveModel.funsIn M ZFSet.omega.{u} (fsDomain M α))
      (aleph1In M) :=
    hasInjectionIn_trans hFPM (TransitiveModel.funsIn_mem hW h1M) h1M
      (hasInjectionIn_funsIn_of_codomain hW hPM h1M (hasInjectionIn_fsDomain_aleph1 hα2))
      (hasInjectionIn_funsIn_omega_aleph1_of_ch hCH)
  let NonemptyCnt := cntSubsetsIn M (fsDomain M α) \ {∅}
  have hNCM : NonemptyCnt ∈ M := TransitiveModel.sdiff_mem hCntM
    (TransitiveModel.singleton_mem (TransitiveModel.empty_mem M))
  have h0P : (∅ : ZFSet.{u}) ∈ fsDomain M α := empty_mem_fsDomain hαM
  let s0 : ZFSet.{u} := {∅}
  have hs0M : s0 ∈ M := TransitiveModel.singleton_mem (TransitiveModel.empty_mem M)
  have hs0NC : s0 ∈ NonemptyCnt := ZFSet.mem_sdiff.mpr
    ⟨(mem_cntSubsetsIn hPM).mpr ⟨hs0M, fun q hq => (ZFSet.mem_singleton.mp hq) ▸ h0P,
      isCountableIn_singleton (TransitiveModel.empty_mem M)⟩,
     fun h => ZFSet.notMem_empty (∅ : ZFSet.{u})
       (by
         have hEq : s0 = ∅ := ZFSet.mem_singleton.mp h
         have h0In : (∅ : ZFSet.{u}) ∈ s0 := ZFSet.mem_singleton.mpr rfl
         rwa [hEq] at h0In)⟩
  let Φ := ZFSet.sep (fun pr => ∃ f A, pr = ZFSet.pair f A ∧
      f ∈ TransitiveModel.funsIn M ZFSet.omega.{u} (fsDomain M α) ∧ A ∈ NonemptyCnt ∧
      ((ran f ∈ NonemptyCnt ∧ A = ran f) ∨ (ran f ∉ NonemptyCnt ∧ A = s0)))
    (ZFSet.prod (TransitiveModel.funsIn M ZFSet.omega.{u} (fsDomain M α)) NonemptyCnt)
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
      [TransitiveModel.funsIn M ZFSet.omega.{u} (fsDomain M α), NonemptyCnt, s0]
      (by simp [hFPM, hNCM, hs0M])
    refine TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => ?_)
      (TransitiveModel.prod_mem hFPM hNCM)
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
         fun hnot B hB hiff => hnot ((hEqRan B).mp hiff ▸ hB)⟩)
  have hSurj : HasSurjectionIn M (TransitiveModel.funsIn M ZFSet.omega.{u} (fsDomain M α))
      NonemptyCnt := by
    refine ⟨Φ, hΦM, ⟨fun _ hpr => (ZFSet.mem_sep.mp hpr).1, fun f hf => ?_⟩, fun A hA => ?_⟩
    · by_cases hr : ran f ∈ NonemptyCnt
      · refine ⟨ran f, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hf, hr⟩,
          f, ran f, rfl, hf, hr, Or.inl ⟨hr, rfl⟩⟩, fun A' hA' => ?_⟩
        obtain ⟨_, _, _, hp, _, _, ⟨_, rfl⟩ | ⟨hno, _⟩⟩ := ZFSet.mem_sep.mp hA'
        · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; rfl
        · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; exact (hno hr).elim
      · refine ⟨s0, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hf, hs0NC⟩,
          f, s0, rfl, hf, hs0NC, Or.inr ⟨hr, rfl⟩⟩, fun A' hA' => ?_⟩
        obtain ⟨_, _, _, hp, _, _, ⟨hyes, _⟩ | ⟨_, rfl⟩⟩ := ZFSet.mem_sep.mp hA'
        · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; exact (hr hyes).elim
        · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; rfl
    · obtain ⟨hACnt, hANe⟩ := ZFSet.mem_sdiff.mp hA
      obtain ⟨hAM, hASub, hACnt'⟩ := (mem_cntSubsetsIn hPM).mp hACnt
      have hExA : ∃ x, x ∈ A := by
        by_contra hNo; push Not at hNo
        exact hANe (ZFSet.mem_singleton.mpr (ZFSet.ext fun z =>
          ⟨fun hz => (hNo z hz).elim, fun hz => (ZFSet.notMem_empty z hz).elim⟩))
      obtain ⟨x₀, hx₀A⟩ := hExA
      obtain ⟨f, hfM, hfSurj⟩ := hasSurjectionIn_of_hasInjectionIn hAM hW hx₀A hACnt'
      have hfFuns : f ∈ TransitiveModel.funsIn M ZFSet.omega.{u} (fsDomain M α) :=
        (TransitiveModel.mem_funsIn hW hPM).mpr ⟨hfM, fun z hz => by
          obtain ⟨n, hn, a, haA, rfl⟩ := ZFSet.mem_prod.mp (hfSurj.1.1 hz)
          exact ZFSet.pair_mem_prod.mpr ⟨hn, hASub haA⟩, hfSurj.1.2⟩
      have hRanEq : ran f = A := ZFSet.ext fun z => by
        rw [mem_ran]; exact ⟨fun ⟨n, hnz⟩ => (ZFSet.pair_mem_prod.mp (hfSurj.1.1 hnz)).2,
          fun hzA => let ⟨n, _, hnz⟩ := hfSurj.2 z hzA; ⟨n, hnz⟩⟩
      exact ⟨f, hfFuns, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hfFuns, hA⟩,
        f, A, rfl, hfFuns, hA, Or.inl ⟨hRanEq.symm ▸ hA, hRanEq.symm⟩⟩⟩
  have hNCInj : HasInjectionIn M NonemptyCnt (aleph1In M) :=
    hasInjectionIn_trans hNCM hFPM h1M (hasInjectionIn_of_hasSurjectionIn hNCM hFPM hSurj) hFunsPTo1
  -- Send `∅ ↦ ∅` and `A ∈ NonemptyCnt ↦ insert (j A) (j A)` inside `ω₁^M`!
  obtain ⟨j, hjM, hjInj⟩ := hNCInj
  have hInsMem1 : ∀ η ∈ aleph1In M, insert η η ∈ aleph1In M := fun η hη => by
    have hLim := isSuccLimit_rank_of_isCardinalIn h1M isCardinalIn_aleph1In
      (omega_subset_alephNatIn 1)
    have hLt : η.rank < (aleph1In M).rank := by
      rw [← Ordinal.toZFSet_mem_toZFSet_iff, (isOrdinal_aleph1In.mem hη).toZFSet_rank_eq,
        isOrdinal_aleph1In.toZFSet_rank_eq]; exact hη
    rw [← isOrdinal_aleph1In.toZFSet_rank_eq, ← (isOrdinal_aleph1In.mem hη).toZFSet_rank_eq,
      ← toZFSet_succ]
    exact Ordinal.toZFSet_mem_toZFSet_iff.mpr (hLim.succ_lt hLt)
  have hInsInj : ∀ η₁ η₂ : ZFSet.{u}, insert η₁ η₁ = insert η₂ η₂ → η₁ = η₂ := by
    intro η₁ η₂ hEq; by_contra hne
    have h1 : η₁ ∈ η₂ := (ZFSet.mem_insert_iff.mp (hEq ▸ ZFSet.mem_insert η₁ η₁)).resolve_left hne
    have h2 : η₂ ∈ η₁ :=
      (ZFSet.mem_insert_iff.mp (hEq.symm ▸ ZFSet.mem_insert η₂ η₂)).resolve_left (Ne.symm hne)
    exact lt_asymm (ZFSet.rank_lt_of_mem h1) (ZFSet.rank_lt_of_mem h2)
  let g := ZFSet.sep (fun pr => ∃ A ∈ cntSubsetsIn M (fsDomain M α), ∃ ξ ∈ aleph1In M,
      pr = ZFSet.pair A ξ ∧ ((A = ∅ ∧ ξ = ∅) ∨
        (A ∈ NonemptyCnt ∧ ∃ η ∈ aleph1In M, ZFSet.pair A η ∈ j ∧ ξ = insert η η)))
    (ZFSet.prod (cntSubsetsIn M (fsDomain M α)) (aleph1In M))
  have hgM : g ∈ M := by
    let hIns (iξ iη : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        (∀ z ∈ ρ iξ, z = ρ iη ∨ z ∈ ρ iη) ∧ (∀ z ∈ ρ iη, z ∈ ρ iξ) ∧ ρ iη ∈ ρ iξ) :=
      (PureDelta0.ball iξ ((PureDelta0.eq 0 (iη + 1)).or (PureDelta0.mem 0 (iη + 1)))).and
        ((PureDelta0.ball iη (PureDelta0.mem 0 (iξ + 1))).and (PureDelta0.mem iη iξ))
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ A ∈ ρ 1, ∃ ξ ∈ ρ 2, ρ 0 = ZFSet.pair A ξ ∧ ((A = ∅ ∧ ξ = ∅) ∨
          (A ∈ ρ 3 ∧ ∃ η ∈ ρ 2, ZFSet.pair A η ∈ ρ 4 ∧
            (∀ z ∈ ξ, z = η ∨ z ∈ η) ∧ (∀ z ∈ η, z ∈ ξ) ∧ η ∈ ξ))) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (((PureDelta0.isEmpty 1).and (PureDelta0.isEmpty 0)).or
         ((PureDelta0.mem 1 5).and (PureDelta0.bex 4
           ((PureDelta0.pair_mem 2 0 7).and (hIns 1 0)))))))
    have hD1 := hRaw.toDefinable1 (M := M)
      [cntSubsetsIn M (fsDomain M α), aleph1In M, NonemptyCnt, j]
      (by simp [hCntM, h1M, hNCM, hjM])
    refine TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => ?_)
      (TransitiveModel.prod_mem hCntM h1M)
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
    refine exists_congr fun A => and_congr_right fun _ => exists_congr fun ξ =>
      and_congr_right fun _ => and_congr_right fun _ => or_congr_right (and_congr_right fun _ =>
        exists_congr fun η => and_congr_right fun _ => and_congr_right fun _ => ?_)
    constructor
    · rintro ⟨h1, h2, h3⟩; ext z; rw [ZFSet.mem_insert_iff]
      exact ⟨h1 z, fun h => h.elim (· ▸ h3) (h2 z)⟩
    · rintro rfl
      exact ⟨fun z hz => ZFSet.mem_insert_iff.mp hz, fun z hz => ZFSet.mem_insert_of_mem _ hz,
        ZFSet.mem_insert _ _⟩
  refine ⟨g, hgM, ⟨ZFSet.sep_subset, fun A hA => ?_⟩, fun A₁ _ A₂ _ ξ _ h1 h2 => ?_⟩
  · by_cases h0 : A = ∅
    · refine ⟨∅, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
        ⟨hA, omega_subset_aleph1In ZFSet.omega_zero⟩, A, hA, ∅,
        omega_subset_aleph1In ZFSet.omega_zero, rfl, Or.inl ⟨h0, rfl⟩⟩, fun ξ' hξ' => ?_⟩
      obtain ⟨_, _, _, _, _, hp, ⟨_, rfl⟩ | ⟨hNC, _⟩⟩ := ZFSet.mem_sep.mp hξ'
      · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; rfl
      · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
        exact ((ZFSet.mem_sdiff.mp hNC).2 (ZFSet.mem_singleton.mpr h0)).elim
    · have hANC : A ∈ NonemptyCnt :=
        ZFSet.mem_sdiff.mpr ⟨hA, fun h => h0 (ZFSet.mem_singleton.mp h)⟩
      obtain ⟨η, hAη, _⟩ := hjInj.1.2 A hANC
      have hη1 := (ZFSet.pair_mem_prod.mp (hjInj.1.1 hAη)).2
      refine ⟨insert η η, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hA, hInsMem1 η hη1⟩,
        A, hA, insert η η, hInsMem1 η hη1, rfl, Or.inr ⟨hANC, η, hη1, hAη, rfl⟩⟩, fun ξ' hξ' => ?_⟩
      obtain ⟨_, _, _, _, _, hp, ⟨hEq0, _⟩ | ⟨_, η', _, hAη', rfl⟩⟩ := ZFSet.mem_sep.mp hξ'
      · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; exact (h0 hEq0).elim
      · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
        rw [(isFunction_of_isFunc hjInj.1).2 A η' η hAη' hAη]
  · obtain ⟨_, _, _, _, _, hp1, ⟨rfl, rfl⟩ | ⟨hNC1, η₁, hη₁, hA1η1, rfl⟩⟩ := ZFSet.mem_sep.mp h1 <;>
    obtain ⟨_, _, _, _, _, hp2, ⟨rfl, hEq2⟩ | ⟨hNC2, η₂, hη₂, hA2η2, hEq2⟩⟩ := ZFSet.mem_sep.mp h2
    · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp hp1; obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp hp2; rfl
    · obtain ⟨rfl, h0⟩ := ZFSet.pair_inj.mp hp1; obtain ⟨rfl, h1'⟩ := ZFSet.pair_inj.mp hp2
      exact (ZFSet.notMem_empty η₂ ((h0.symm.trans h1').trans hEq2 ▸ ZFSet.mem_insert η₂ η₂)).elim
    · obtain ⟨rfl, h1'⟩ := ZFSet.pair_inj.mp hp1; obtain ⟨rfl, h0⟩ := ZFSet.pair_inj.mp hp2
      exact (ZFSet.notMem_empty η₁
        ((h0.symm.trans h1').symm.trans hEq2 ▸ ZFSet.mem_insert η₁ η₁)).elim
    · obtain ⟨rfl, hE1⟩ := ZFSet.pair_inj.mp hp1; obtain ⟨rfl, hE2⟩ := ZFSet.pair_inj.mp hp2
      have hηEq : η₁ = η₂ := hInsInj η₁ η₂ (hE1.symm.trans (hE2.trans hEq2))
      exact hjInj.2 A₁ hNC1 A₂ hNC2 η₁ hη₁ hA1η1 (hηEq ▸ hA2η2)

/-- Under `CHIn M`, for every `α ∈ ω₂^M`, there exists a surjection
`e : ω₁^M → fsRndTreeNames M α` in `M` hitting every tree name at a non-empty ordinal `ξ ≠ ∅`. -/
theorem exists_surj_fsRndTreeNames_of_ch (hCH : CHIn M) {α : ZFSet.{u}} (hα2 : α ∈ aleph2In M) :
    ∃ e ∈ M, ZFSet.IsFunc (aleph1In M) (fsRndTreeNames M α) e ∧
      ∀ τ ∈ fsRndTreeNames M α, ∃ ξ ∈ aleph1In M, ξ ≠ ∅ ∧ ZFSet.pair ξ τ ∈ e := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hB : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have hαM := TransitiveModel.trans aleph2In_mem hα2
  have hPM := fsDomain_mem (M := M) hαM
  have hCntM := cntSubsetsIn_mem hPM
  have hTNM := fsRndTreeNames_mem (M := M) hαM
  have hBInjW : HasInjectionIn M rndBinSeqs.{u} ZFSet.omega.{u} := by
    have h2M : zfNat.{u} 2 ∈ M := TransitiveModel.trans hW (zfNat_mem_omega 2)
    have h2Inj : HasInjectionIn M (zfNat.{u} 2) ZFSet.omega.{u} :=
      hasInjectionIn_of_subset h2M (isOrdinal_omega.isTransitive _ (zfNat_mem_omega 2))
    exact hasInjectionIn_trans hB (finSeqs_mem_of_mem hW) hW
      (hasInjectionIn_finSeqs_map h2M hW h2Inj)
      (hasInjectionIn_finSeqs_card hW (isCardinalIn_alephNatIn 0) (fun _ h => h)
        (finSeqs_mem_of_mem hW))
  have hTNInj1 : HasInjectionIn M (fsRndTreeNames M α) (aleph1In M) := by
    have h1 := hasInjectionIn_funsIn_of_codomain hB hCntM h1M
      (hasInjectionIn_cntSubsets_fsDomain_aleph1 hCH hα2)
    have h2 := hasInjectionIn_funsIn_of_domain_inj hB hW h1M
      (omega_subset_aleph1In ZFSet.omega_zero) hBInjW
    exact hasInjectionIn_trans hTNM (TransitiveModel.funsIn_mem hB h1M) h1M h1
      (hasInjectionIn_trans (TransitiveModel.funsIn_mem hB h1M)
        (TransitiveModel.funsIn_mem hW h1M) h1M h2
        (hasInjectionIn_funsIn_omega_aleph1_of_ch hCH))
  let τ₀ := ZFSet.prod rndBinSeqs.{u} {(∅ : ZFSet.{u})}
  have h0Cnt : (∅ : ZFSet.{u}) ∈ cntSubsetsIn M (fsDomain M α) :=
    (mem_cntSubsetsIn hPM).mpr ⟨TransitiveModel.empty_mem M, ZFSet.empty_subset _,
      isCountableIn_of_isFiniteIn (TransitiveModel.empty_mem M) isFiniteIn_empty⟩
  have hτ₀TN : τ₀ ∈ fsRndTreeNames M α :=
    (TransitiveModel.mem_funsIn hB hCntM).mpr ⟨TransitiveModel.prod_mem hB
      (TransitiveModel.singleton_mem (TransitiveModel.empty_mem M)),
      fun z hz => by
        obtain ⟨s, hs, S, hS, rfl⟩ := ZFSet.mem_prod.mp hz
        exact ZFSet.pair_mem_prod.mpr ⟨hs, ZFSet.mem_singleton.mp hS ▸ h0Cnt⟩,
      fun s hs => ⟨∅, ZFSet.pair_mem_prod.mpr ⟨hs, ZFSet.mem_singleton.mpr rfl⟩,
        fun S hS => ZFSet.mem_singleton.mp (ZFSet.pair_mem_prod.mp hS).2⟩⟩
  have hτ₀M := TransitiveModel.trans hTNM hτ₀TN
  obtain ⟨j, hjM, hjInj⟩ := hTNInj1
  have hInsMem1 : ∀ η ∈ aleph1In M, insert η η ∈ aleph1In M := fun η hη => by
    have hLim := isSuccLimit_rank_of_isCardinalIn h1M isCardinalIn_aleph1In
      (omega_subset_alephNatIn 1)
    have hLt : η.rank < (aleph1In M).rank := by
      rw [← Ordinal.toZFSet_mem_toZFSet_iff, (isOrdinal_aleph1In.mem hη).toZFSet_rank_eq,
        isOrdinal_aleph1In.toZFSet_rank_eq]; exact hη
    rw [← isOrdinal_aleph1In.toZFSet_rank_eq, ← (isOrdinal_aleph1In.mem hη).toZFSet_rank_eq,
      ← toZFSet_succ]
    exact Ordinal.toZFSet_mem_toZFSet_iff.mpr (hLim.succ_lt hLt)
  have hInsInj : ∀ η₁ η₂ : ZFSet.{u}, insert η₁ η₁ = insert η₂ η₂ → η₁ = η₂ := by
    intro η₁ η₂ hEq; by_contra hne
    have h1 : η₁ ∈ η₂ := (ZFSet.mem_insert_iff.mp (hEq ▸ ZFSet.mem_insert η₁ η₁)).resolve_left hne
    have h2 : η₂ ∈ η₁ :=
      (ZFSet.mem_insert_iff.mp (hEq.symm ▸ ZFSet.mem_insert η₂ η₂)).resolve_left (Ne.symm hne)
    exact lt_asymm (ZFSet.rank_lt_of_mem h1) (ZFSet.rank_lt_of_mem h2)
  let e := ZFSet.sep (fun pr => ∃ ξ ∈ aleph1In M, ∃ τ ∈ fsRndTreeNames M α, pr = ZFSet.pair ξ τ ∧
      ((∃ η ∈ aleph1In M, ξ = insert η η ∧ ZFSet.pair τ η ∈ j) ∨
       ((∀ τ' ∈ fsRndTreeNames M α, ∀ η ∈ aleph1In M, ξ = insert η η → ZFSet.pair τ' η ∉ j) ∧
         τ = τ₀))) (ZFSet.prod (aleph1In M) (fsRndTreeNames M α))
  have heM : e ∈ M := by
    let hIns (iξ iη : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        (∀ z ∈ ρ iξ, z = ρ iη ∨ z ∈ ρ iη) ∧ (∀ z ∈ ρ iη, z ∈ ρ iξ) ∧ ρ iη ∈ ρ iξ) :=
      (PureDelta0.ball iξ ((PureDelta0.eq 0 (iη + 1)).or (PureDelta0.mem 0 (iη + 1)))).and
        ((PureDelta0.ball iη (PureDelta0.mem 0 (iξ + 1))).and (PureDelta0.mem iη iξ))
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ ξ ∈ ρ 1, ∃ τ ∈ ρ 2, ρ 0 = ZFSet.pair ξ τ ∧
          ((∃ η ∈ ρ 1, ((∀ z ∈ ξ, z = η ∨ z ∈ η) ∧ (∀ z ∈ η, z ∈ ξ) ∧ η ∈ ξ) ∧
              ZFSet.pair τ η ∈ ρ 3) ∨
           ((∀ τ' ∈ ρ 2, ∀ η ∈ ρ 1, ((∀ z ∈ ξ, z = η ∨ z ∈ η) ∧ (∀ z ∈ η, z ∈ ξ) ∧ η ∈ ξ) →
              ZFSet.pair τ' η ∉ ρ 3) ∧ τ = ρ 4))) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        ((PureDelta0.bex 3 ((hIns 2 0).and (PureDelta0.pair_mem 1 0 6))).or
         ((PureDelta0.ball 4 (PureDelta0.ball 4 ((hIns 3 0).imp
            (PureDelta0.pair_mem 1 0 7).not))).and (PureDelta0.eq 0 6)))))
    have hD1 := hRaw.toDefinable1 (M := M) [aleph1In M, fsRndTreeNames M α, j, τ₀]
      (by simp [h1M, hTNM, hjM, hτ₀M])
    refine TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => ?_)
      (TransitiveModel.prod_mem h1M hTNM)
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
    have hInsIff : ∀ ξ η : ZFSet.{u},
        ((∀ z ∈ ξ, z = η ∨ z ∈ η) ∧ (∀ z ∈ η, z ∈ ξ) ∧ η ∈ ξ) ↔ ξ = insert η η := fun ξ η => by
      constructor
      · rintro ⟨h1, h2, h3⟩; ext z; rw [ZFSet.mem_insert_iff]
        exact ⟨h1 z, fun h => h.elim (· ▸ h3) (h2 z)⟩
      · rintro rfl
        exact ⟨fun z hz => ZFSet.mem_insert_iff.mp hz, fun z hz => ZFSet.mem_insert_of_mem _ hz,
          ZFSet.mem_insert _ _⟩
    refine exists_congr fun ξ => and_congr_right fun _ => exists_congr fun τ =>
      and_congr_right fun _ => and_congr_right fun _ => or_congr
        (exists_congr fun η => and_congr_right fun _ => and_congr_left fun _ => hInsIff ξ η)
        (and_congr_left fun _ => forall_congr' fun τ' => imp_congr_right fun _ =>
          forall_congr' fun η => imp_congr_right fun _ => imp_congr (hInsIff ξ η) Iff.rfl)
  refine ⟨e, heM, ⟨ZFSet.sep_subset, fun ξ hξ => ?_⟩, fun τ hτ => ?_⟩
  · by_cases hEx : ∃ τ ∈ fsRndTreeNames M α, ∃ η ∈ aleph1In M, ξ = insert η η ∧ ZFSet.pair τ η ∈ j
    · obtain ⟨τ, hτ, η, hη, rfl, hτη⟩ := hEx
      refine ⟨τ, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, hτ⟩, insert η η, hξ, τ, hτ, rfl,
        Or.inl ⟨η, hη, rfl, hτη⟩⟩, fun τ' hτ' => ?_⟩
      obtain ⟨_, _, _, _, hτ'TN, hp, ⟨η', _, hEqIns, hτ'η'⟩ | ⟨hNo, _⟩⟩ := ZFSet.mem_sep.mp hτ'
      · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
        have hηEq := hInsInj η η' hEqIns
        exact hjInj.2 τ' hτ'TN τ hτ η hη (hηEq ▸ hτ'η') hτη
      · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
        exact (hNo τ hτ η hη rfl hτη).elim
    · push Not at hEx
      refine ⟨τ₀, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, hτ₀TN⟩, ξ, hξ, τ₀, hτ₀TN, rfl,
        Or.inr ⟨hEx, rfl⟩⟩, fun τ' hτ' => ?_⟩
      obtain ⟨_, _, _, _, hτ'TN, hp, ⟨η', hη', hEq, hτ'η'⟩ | ⟨_, rfl⟩⟩ := ZFSet.mem_sep.mp hτ'
      · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
        exact (hEx τ' hτ'TN η' hη' hEq hτ'η').elim
      · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; rfl
  · obtain ⟨η, hτη, _⟩ := hjInj.1.2 τ hτ
    have hη1 := (ZFSet.pair_mem_prod.mp (hjInj.1.1 hτη)).2
    refine ⟨insert η η, hInsMem1 η hη1, fun h0 => ZFSet.notMem_empty η (h0 ▸ ZFSet.mem_insert η η),
      ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hInsMem1 η hη1, hτ⟩,
        insert η η, hInsMem1 η hη1, τ, hτ, rfl, Or.inl ⟨η, hη1, rfl, hτη⟩⟩⟩

/-- Helper: if `fsRndEffTree e K ξ ⊆ fsRndEffTree e K η` in `M[K]`, then some `p ∈ K` satisfies
`fsRndEffSub M α (fsIterLe M book α) e p ξ η`. -/
private theorem exists_cond_forcing_effSub (M : CTM.{u}) {book α e ξ η : ZFSet.{u}}
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
    (hα2 : α ∈ aleph2In M.carrier) (heM : e ∈ M.carrier)
    (heFunc : ZFSet.IsFunc (aleph1In M.carrier) (fsRndTreeNames M.carrier α) e)
    (hξ : ξ ∈ aleph1In M.carrier) (hη : η ∈ aleph1In M.carrier)
    {K : Set ZFSet.{u}}
    (hK : IsGeneric (fsIterPoset M.carrier book hBookM hBookFunc α
      (ZFSet.mem_insert_of_mem _ hα2)) K)
    (hSub : fsRndEffTree e (genericSet (fsIterPoset M.carrier book hBookM hBookFunc α
      (ZFSet.mem_insert_of_mem _ hα2)) K) ξ ⊆
      fsRndEffTree e (genericSet (fsIterPoset M.carrier book hBookM hBookFunc α
        (ZFSet.mem_insert_of_mem _ hα2)) K) η) :
    ∃ p ∈ K, fsRndEffSub M.carrier α (fsIterLe M.carrier book α) e p ξ η := by
  let hαIns : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
    ZFSet.mem_insert_of_mem _ hα2
  let Pα := fsIterPoset M.carrier book hBookM hBookFunc α hαIns
  have hαM : α ∈ M.carrier := TransitiveModel.trans aleph2In_mem hα2
  have h1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hB : rndBinSeqs.{u} ∈ M.carrier := rndBinSeqs_mem
  let E := ZFSet.sep (fun p =>
      fsRndEffSub M.carrier α Pα.le e p ξ η ∨
      ∃ s ∈ rndBinSeqs.{u}, fsRndEffMem M.carrier α Pα.le e p ξ s ∧
        ∀ u ∈ Pα.P, ZFSet.pair u p ∈ Pα.le → ¬ fsRndEffMem M.carrier α Pα.le e u η s) Pα.P
  have hEM : E ∈ M.carrier := by
    have hPairMem : DefinablePred M.carrier (fun ρ => ZFSet.pair (ρ 0) (ρ 1) ∈ Pα.le) :=
      definablePred_pair_mem_const Pα.le_mem
    have hEffFixed : DefinablePred M.carrier (fun ρ =>
        fsRndEffMemRaw M.carrier α Pα.le e (ρ 0) (ρ 1) (ρ 2)) :=
      ((((definablePred_fsRndEffMemRaw (M := M.carrier)).spec hαM).spec Pα.le_mem).spec heM)
        |>.of_iff fun _ _ => by simp only [envCons_zero, envCons_succ]
    have hSubFixed : DefinablePred M.carrier (fun ρ =>
        fsRndEffSubRaw M.carrier α Pα.le e (ρ 0) ξ η) := by
      have h1 := ((((definablePred_fsRndEffSubRaw (M := M.carrier)).spec hαM).spec Pα.le_mem).spec
        heM).reindex (fun | 0 => 2 | 1 => 0 | _ => 1)
      exact ((h1.spec (TransitiveModel.trans h1M hξ)).spec (TransitiveModel.trans h1M hη)).of_iff
        fun _ _ => by simp only [envCons_zero, envCons_succ, Function.comp_apply]
    have hEffXi : DefinablePred M.carrier (fun ρ =>
        fsRndEffMemRaw M.carrier α Pα.le e (ρ 1) ξ (ρ 0)) :=
      ((hEffFixed.reindex (fun | 0 => 2 | 1 => 0 | _ => 1)).spec
        (TransitiveModel.trans h1M hξ)).of_iff fun _ _ => by
          simp only [envCons_zero, envCons_succ, Function.comp_apply]
    have hEffEta : DefinablePred M.carrier (fun ρ =>
        fsRndEffMemRaw M.carrier α Pα.le e (ρ 0) η (ρ 1)) :=
      ((hEffFixed.reindex (fun | 0 => 1 | 1 => 0 | _ => 2)).spec
        (TransitiveModel.trans h1M hη)).of_iff fun _ _ => by
          simp only [envCons_zero, envCons_succ, Function.comp_apply]
    -- `0=u, 1=s, 2=p`
    have hAllU := ((DefinablePred.mem_const Pα.P_mem 0).imp
      ((hPairMem.reindex (fun | 0 => 0 | _ => 2)).imp
        (hEffEta.reindex (fun | 0 => 0 | _ => 1)).not)).all
    have hRight := ((DefinablePred.mem_const hB 0).and (hEffXi.and hAllU)).ex
    refine TransitiveModel.sep_mem_of_definable ((hSubFixed.or hRight).of_iff fun _ _ => ?_)
      Pα.P_mem
    simp only [envCons_zero]
    refine or_congr (fsRndEffSub_iff_raw hα2 heFunc hξ hη).symm (exists_congr fun s => ?_)
    exact ⟨fun ⟨_, hs, h1, h2⟩ => ⟨hs, (fsRndEffMem_iff_raw hα2 heFunc hξ hs).mpr h1,
        fun u hu hup h3 => h2 u (TransitiveModel.trans Pα.P_mem hu) hu hup
          ((fsRndEffMem_iff_raw hα2 heFunc hη hs).mp h3)⟩,
      fun ⟨hs, h1, h2⟩ => ⟨TransitiveModel.trans hB hs, hs,
        (fsRndEffMem_iff_raw hα2 heFunc hξ hs).mp h1, fun u _ hu hup h3 =>
        h2 u hu hup ((fsRndEffMem_iff_raw hα2 heFunc hη hs).mpr h3)⟩⟩
  have hEDense : Pα.IsDense E := by
    intro w hw
    by_cases h : fsRndEffSub M.carrier α Pα.le e w ξ η
    · exact ⟨w, ZFSet.mem_sep.mpr ⟨hw, Or.inl h⟩, Pα.le_refl w hw⟩
    · unfold fsRndEffSub at h; push Not at h
      obtain ⟨s, hs, q, hqP, hqw, hqξ, hNotEta⟩ := h
      have hNotEta' : ∃ q' ∈ Pα.P, ZFSet.pair q' q ∈ Pα.le ∧
          ∀ r ∈ Pα.P, ZFSet.pair r q' ∈ Pα.le →
            ¬ (η = ∅ ∨
              (∀ u ∈ Pα.P, ZFSet.pair u r ∈ Pα.le →
                ¬ fsRndTreeGood M.carrier α Pα.le (apply e η) u) ∨
              (fsRndTreeGood M.carrier α Pα.le (apply e η) r ∧
                fsRndTreeMem Pα.P Pα.le (apply e η) r s)) := by
        by_contra hAll; push Not at hAll; exact hNotEta hAll
      obtain ⟨q', hq'P, hq'q, hNoR⟩ := hNotEta'
      refine ⟨q', ZFSet.mem_sep.mpr ⟨hq'P, Or.inr ⟨s, hs,
        fun v hv hvq' => hqξ v hv (Pα.le_trans hvq' hq'q),
        fun u hu huq' huη => ?_⟩⟩, Pα.le_trans hq'q hqw⟩
      obtain ⟨r, hrP, hru, hCases⟩ := huη u hu (Pα.le_refl u hu)
      exact hNoR r hrP (Pα.le_trans hru huq') hCases
  obtain ⟨p, hpK, hpE⟩ := hK.meets_dense E hEM hEDense
  rcases (ZFSet.mem_sep.mp hpE).2 with hGood | ⟨s, hs, hpξ, hNo⟩
  · exact ⟨p, hpK, hGood⟩
  · exfalso
    have hsξ := (fsRndEffMem_iff_forall_generic M hBookM hBookFunc hα2 heFunc
      (hK.toIsFilter.subset hpK) hξ hs).mp hpξ K hK hpK
    have hsη := hSub hsξ
    -- Since `s ∈ fsRndEffTree e K η`, some `u ∈ K` with `u ≤ p` forces `fsRndEffMem u η s`!
    by_cases h0 : η = ∅
    · exact hNo p (hK.toIsFilter.subset hpK) (Pα.le_refl p (hK.toIsFilter.subset hpK))
        fun v hv _ => ⟨v, hv, Pα.le_refl v hv, Or.inl h0⟩
    · by_cases hGoodK : rndIsPrunedTree (fsRndEvalTree (apply e η) (genericSet Pα K)) ∧
          0 < fsRndMeas (fsRndEvalTree (apply e η) (genericSet Pα K))
      · have hsEval : s ∈ fsRndEvalTree (apply e η) (genericSet Pα K) := by
          change s ∈ fsRndEffTree e (genericSet Pα K) η at hsη
          simp only [fsRndEffTree, h0, hGoodK, ne_eq, not_false_eq_true, and_self, ↓reduceIte]
            at hsη
          exact hsη
        obtain ⟨_, c, hcτ, hcG⟩ := mem_fsRndEvalTree.mp hsEval
        have hcK := (mem_genericSet hK.toIsFilter.subset).mp hcG
        obtain ⟨u₀, hu₀K, hu₀G⟩ := exists_cond_forcing_treeGood M hBookM hBookFunc hα2
          (apply_mem_codomain heFunc hη) hK hGoodK.1 hGoodK.2
        obtain ⟨v, hvK, hvu₀, hvc⟩ := hK.toIsFilter.directed hu₀K hcK
        obtain ⟨u, huK, huv, hup⟩ := hK.toIsFilter.directed hvK hpK
        exact hNo u (hK.toIsFilter.subset huK) hup fun w hw hwu => ⟨w, hw, Pα.le_refl w hw,
          Or.inr (Or.inr
            ⟨fsRndTreeGood_mono (fun _ _ _ h1 h2 => Pα.le_trans h1 h2)
               (Pα.le_trans hwu (Pα.le_trans huv hvu₀)) hu₀G,
             fun z hz hzw => ⟨z, hz, Pα.le_refl z hz, c, hcτ, hK.toIsFilter.subset hcK,
               Pα.le_trans hzw (Pα.le_trans hwu (Pα.le_trans huv hvc))⟩⟩)⟩
      · have hτ := apply_mem_codomain heFunc hη
        have hτM := TransitiveModel.trans (fsRndTreeNames_mem hαM) hτ
        have hPairMem : DefinablePred M.carrier (fun ρ => ZFSet.pair (ρ 0) (ρ 1) ∈ Pα.le) :=
          definablePred_pair_mem_const Pα.le_mem
        have hGFixed : DefinablePred M.carrier (fun ρ =>
            fsRndTreeGoodRaw M.carrier α Pα.le (apply e η) (ρ 0)) :=
          ((((definablePred_fsRndTreeGoodRaw (M := M.carrier)).spec hαM).spec Pα.le_mem).spec hτM)
            |>.of_iff fun _ _ => by simp only [envCons_zero, envCons_succ]
        have hNoGFixed : DefinablePred M.carrier (fun ρ =>
            ∀ u ∈ Pα.P, ZFSet.pair u (ρ 0) ∈ Pα.le →
              ¬ fsRndTreeGoodRaw M.carrier α Pα.le (apply e η) u) :=
          ((DefinablePred.mem_const Pα.P_mem 0).imp
            ((hPairMem.reindex (fun | 0 => 0 | _ => 1)).imp
              (hGFixed.reindex (fun _ => 0)).not)).all.of_iff fun _ _ => by
                simp only [envCons_zero]
                exact forall_congr' fun u =>
                  ⟨fun h hu => h (TransitiveModel.trans Pα.P_mem hu) hu, fun h _ hu => h hu⟩
        let Eg := ZFSet.sep (fun r =>
            fsRndTreeGood M.carrier α Pα.le (apply e η) r ∨
            ∀ u ∈ Pα.P, ZFSet.pair u r ∈ Pα.le → ¬ fsRndTreeGood M.carrier α Pα.le (apply e η) u)
          Pα.P
        have hEgM : Eg ∈ M.carrier :=
          TransitiveModel.sep_mem_of_definable ((hGFixed.or hNoGFixed).of_iff fun _ _ =>
            or_congr (fsRndTreeGood_iff_raw hα2 hτ).symm
              (forall_congr' fun u => imp_congr_right fun _ => imp_congr_right fun _ =>
                not_congr (fsRndTreeGood_iff_raw hα2 hτ).symm)) Pα.P_mem
        have hEgDense : Pα.IsDense Eg := by
          intro w hw
          by_cases hEx : ∃ u ∈ Pα.P, ZFSet.pair u w ∈ Pα.le ∧
              fsRndTreeGood M.carrier α Pα.le (apply e η) u
          · obtain ⟨u, huP, huw, huG⟩ := hEx
            exact ⟨u, ZFSet.mem_sep.mpr ⟨huP, Or.inl huG⟩, huw⟩
          · push Not at hEx
            exact ⟨w, ZFSet.mem_sep.mpr ⟨hw, Or.inr hEx⟩, Pα.le_refl w hw⟩
        obtain ⟨r₀, hr₀K, hr₀Eg⟩ := hK.meets_dense Eg hEgM hEgDense
        obtain ⟨u, huK, hur₀, hup⟩ := hK.toIsFilter.directed hr₀K hpK
        rcases (ZFSet.mem_sep.mp hr₀Eg).2 with hG | hNoG
        · exact hGoodK ((fsRndTreeGood_iff_forall_generic M hBookM hBookFunc hα2 hτ
            (hK.toIsFilter.subset hr₀K)).mp hG K hK hr₀K)
        · exact hNo u (hK.toIsFilter.subset huK) hup fun w hw hwu => ⟨w, hw, Pα.le_refl w hw,
            Or.inr (Or.inl fun v hv hvw => hNoG v hv (Pα.le_trans hvw (Pα.le_trans hwu hur₀)))⟩

/-- At any stage `α ∈ ω₂^M` of ANY `fsIterPoset` over `M ⊨ CH`, there exists
`F ∈ fsNicePreorders M` satisfying `FSRandomStage M α (fsIterLe M book α) F`. -/
theorem exists_fsRandomStage_of_ch (M : CTM.{u}) (hCH : CHIn M.carrier) {book α : ZFSet.{u}}
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
    (hα2 : α ∈ aleph2In M.carrier) :
    ∃ F ∈ fsNicePreorders M.carrier,
      FSRandomStage M.carrier α (fsIterLe M.carrier book α) F := by
  let hαIns : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
    ZFSet.mem_insert_of_mem _ hα2
  let Pα := fsIterPoset M.carrier book hBookM hBookFunc α hαIns
  have h1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have h2M : aleph2In M.carrier ∈ M.carrier := aleph2In_mem
  have hαM : α ∈ M.carrier := TransitiveModel.trans h2M hα2
  have hαSub : α ⊆ aleph2In M.carrier := isOrdinal_aleph2In.isTransitive _ hα2
  have hP2M : fsDomain M.carrier (aleph2In M.carrier) ∈ M.carrier := fsDomain_mem h2M
  have h11M : ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier) ∈ M.carrier :=
    TransitiveModel.prod_mem h1M h1M
  have hCCCα : HasCCC M.carrier Pα := fsIter_hasCCC M hBookM hBookFunc α hαIns
  obtain ⟨e, heM, heFunc, heSurj⟩ := exists_surj_fsRndTreeNames_of_ch hCH hα2
  -- Build `Pα`-name `τ_R = { (check Pα.one (ξ, η), p) | ξ, η ∈ ω₁^M, p ∈ Pα.P, fsRndEffSub p ξ η }`
  let CSet := dom (check Pα.one (ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier)))
  have hCheckDef : Definable2 M.carrier (fun u y => y = check Pα.one u) :=
    definable2_check Pα.one_mem
  have hCSetM : CSet ∈ M.carrier := dom_mem (check_mem Pα.one_mem h11M)
  let τR := ZFSet.sep (fun z => ∃ c ∈ CSet, ∃ p ∈ Pα.P, z = ZFSet.pair c p ∧
      ∃ ξ ∈ aleph1In M.carrier, ∃ η ∈ aleph1In M.carrier,
        c = check Pα.one (ZFSet.pair ξ η) ∧ fsRndEffSub M.carrier α Pα.le e p ξ η)
    (ZFSet.prod CSet Pα.P)
  have hτRM : τR ∈ M.carrier := by
    have hSubFixed : DefinablePred M.carrier (fun ρ =>
        fsRndEffSubRaw M.carrier α Pα.le e (ρ 0) (ρ 1) (ρ 2)) :=
      ((((definablePred_fsRndEffSubRaw (M := M.carrier)).spec hαM).spec Pα.le_mem).spec heM)
        |>.of_iff fun _ _ => by simp only [envCons_zero, envCons_succ]
    have hCheckPair : DefinablePred M.carrier (fun ρ =>
        ρ 0 = check Pα.one (ZFSet.pair (ρ 1) (ρ 2))) :=
      ((b3_pureDelta0_toDefinablePred (PureDelta0.isPair 2 3 0)).and
        (hCheckDef.reindex (fun | 0 => 0 | _ => 1))).ex.of_iff fun ρ hρ => by
          simp only [envCons_zero, envCons_succ]
          exact ⟨fun ⟨u, _, hu, hc⟩ => hu ▸ hc,
            fun hc => ⟨ZFSet.pair (ρ 1) (ρ 2), TransitiveModel.pair_mem (hρ 1) (hρ 2), rfl, hc⟩⟩
    -- `0=η, 1=ξ, 2=p, 3=c, 4=z`
    have hExEta := ((DefinablePred.mem_const h1M 0).and
      ((hCheckPair.reindex (fun | 0 => 3 | 1 => 1 | _ => 0)).and
        (hSubFixed.reindex (fun | 0 => 2 | 1 => 1 | _ => 0)))).ex
    have hExXi := ((DefinablePred.mem_const h1M 0).and hExEta).ex
    have hExP := ((DefinablePred.mem_const Pα.P_mem 0).and
      ((b3_pureDelta0_toDefinablePred (PureDelta0.isPair 1 0 2)).and hExXi)).ex
    have hExC := ((DefinablePred.mem_const hCSetM 0).and hExP).ex
    refine TransitiveModel.sep_mem_of_definable (hExC.of_iff fun _ _ => ?_)
      (TransitiveModel.prod_mem hCSetM Pα.P_mem)
    simp only [envCons_zero]
    constructor
    · rintro ⟨c, _, hc, p, _, hp, hz, ξ, _, hξ, η, _, hη, hchk, hsub⟩
      exact ⟨c, hc, p, hp, hz, ξ, hξ, η, hη, hchk, (fsRndEffSub_iff_raw hα2 heFunc hξ hη).mpr hsub⟩
    · rintro ⟨c, hc, p, hp, hz, ξ, hξ, η, hη, hchk, hsub⟩
      exact ⟨c, TransitiveModel.trans hCSetM hc, hc, p, TransitiveModel.trans Pα.P_mem hp, hp, hz,
        ξ, TransitiveModel.trans h1M hξ, hξ, η, TransitiveModel.trans h1M hη, hη, hchk,
        (fsRndEffSub_iff_raw hα2 heFunc hξ hη).mp hsub⟩
  have hτRName : IsName Pα.P τR := isName_iff.mpr fun z hz => by
    obtain ⟨_, _, _, p, hp, rfl, ξ, _, η, _, rfl, _⟩ := ZFSet.mem_sep.mp hz
    exact ⟨check Pα.one (ZFSet.pair ξ η), p, rfl, hp, isName_check Pα.one_mem_P _⟩
  obtain ⟨F, hFFuns, _, hFIff⟩ := ccc_nice_antichain_map M Pα h11M hτRM hτRName
  obtain ⟨hFM, hFFunc⟩ := (TransitiveModel.mem_funsIn h11M (antichainsIn_mem Pα)).mp hFFuns
  have hFN : F ∈ fsNicePreorders M.carrier := by
    refine (TransitiveModel.mem_funsIn h11M (cntSubsetsIn_mem hP2M)).mpr ⟨hFM, fun pr hpr => ?_,
      hFFunc.2⟩
    obtain ⟨u, hu, A, hAAnt, rfl⟩ := ZFSet.mem_prod.mp (hFFunc.1 hpr)
    obtain ⟨hAM, hAA⟩ := (mem_antichainsIn (M := M.carrier) (poset := Pα)).mp hAAnt
    exact ZFSet.pair_mem_prod.mpr ⟨hu, (mem_cntSubsetsIn hP2M).mpr
      ⟨hAM, fun t ht => fsDomain_mono hαM h2M hαSub (hAA.1 ht), hCCCα A hAM hAA⟩⟩
  have hValIff : ∀ K : Set ZFSet.{u}, IsGeneric Pα K → ∀ ξ ∈ aleph1In M.carrier,
      ∀ η ∈ aleph1In M.carrier,
      ZFSet.pair ξ η ∈ val K τR ↔
        fsRndEffTree e (genericSet Pα K) ξ ⊆ fsRndEffTree e (genericSet Pα K) η := by
    intro K hK ξ hξ η hη
    constructor
    · intro hIn
      obtain ⟨c, p, hcp, hpK, hValEq⟩ := mem_val.mp hIn
      obtain ⟨_, _, _, _, _, hEq, ξ', hξ', η', hη', hchk, hsub⟩ := ZFSet.mem_sep.mp hcp
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
      rw [hchk, val_check hK.toIsFilter.one_mem] at hValEq
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hValEq
      exact (fsRndEffSub_iff_forall_generic M hBookM hBookFunc hα2 heFunc
        (hK.toIsFilter.subset hpK) hξ hη).mp hsub K hK hpK
    · intro hSub
      obtain ⟨p, hpK, hpSub⟩ :=
        exists_cond_forcing_effSub M hBookM hBookFunc hα2 heM heFunc hξ hη hK hSub
      refine mem_val.mpr ⟨check Pα.one (ZFSet.pair ξ η), p, ?_, hpK,
        val_check hK.toIsFilter.one_mem _⟩
      have hcMem : check Pα.one (ZFSet.pair ξ η) ∈ CSet :=
        mem_dom.mpr ⟨Pα.one, mem_check.mpr ⟨_, ZFSet.pair_mem_prod.mpr ⟨hξ, hη⟩, rfl⟩⟩
      exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hcMem, hK.toIsFilter.subset hpK⟩,
        _, hcMem, p, hK.toIsFilter.subset hpK, rfl, ξ, hξ, η, hη, rfl, hpSub⟩
  refine ⟨F, hFN, hα2, hFN, e, heM, heFunc, heSurj, fun p hp ξ hξ η hη => ?_⟩
  have hSubIff := fsRndEffSub_iff_forall_generic M hBookM hBookFunc hα2 heFunc hp hξ hη
  dsimp only at hSubIff
  rw [fsNameMem_iff_forall_generic M hBookM hBookFunc hαIns hFN hp hξ hη, hSubIff]
  refine forall_congr' fun K => imp_congr_right fun hK => imp_congr_right fun _ => ?_
  rw [mem_fsEvalRel]
  have hF := hFIff (ZFSet.pair ξ η) (ZFSet.pair_mem_prod.mpr ⟨hξ, hη⟩) K hK
  rw [hValIff K hK ξ hξ η hη] at hF
  exact ⟨fun ⟨_, _, t, htF, htG⟩ => hF.mpr ⟨t, htF, (mem_genericSet hK.toIsFilter.subset).mp htG⟩,
    fun hSub => let ⟨t, htF, htK⟩ := hF.mp hSub
      ⟨hξ, hη, t, htF, (mem_genericSet hK.toIsFilter.subset).mpr htK⟩⟩

/-! ## Section 3: Single-Tree `k + 2`-Antichain Bound & Dynamic FS-Random Book -/

/-- No `k + 2` binary trees in `N` of measure `≥ 1 / (k + 1)` can have pairwise zero-measure
intersections. -/
theorem singleTree_no_k_plus_2_antichain (k : ℕ) (T : Fin (k + 2) → ZFSet.{u})
    (hTree : ∀ i, rndIsTree (T i))
    (hMeas : ∀ i, (1 : ℝ) / ((k : ℝ) + 1) ≤ fsRndMeas (T i))
    (hDisj : ∀ i j : Fin (k + 2), i ≠ j → fsRndMeas (T i ∩ T j) = 0) : False := by
  have hSum := rndMeas_rndFinUnion_eq_sum (f := T) hTree (fun i j hij =>
    (fsRndMeas_eq_rndMeas _).symm.trans (hDisj i j hij))
  have hLe1 : rndMeas (rndFinUnion T) ≤ 1 := rndMeas_le_one (rndFinUnion T)
  have hGe : ((k + 2 : ℕ) : ℝ) * ((1 : ℝ) / ((k : ℝ) + 1)) ≤ ∑ i : Fin (k + 2), rndMeas (T i) := by
    calc ((k + 2 : ℕ) : ℝ) * ((1 : ℝ) / ((k : ℝ) + 1))
        = ∑ _i : Fin (k + 2), ((1 : ℝ) / ((k : ℝ) + 1)) := by
          simp [Finset.sum_const, Fintype.card_fin]
      _ ≤ ∑ i : Fin (k + 2), rndMeas (T i) := Finset.sum_le_sum fun i _ =>
          (fsRndMeas_eq_rndMeas (T i)) ▸ hMeas i
  have hPos : (0 : ℝ) < (k : ℝ) + 1 := by positivity
  have hGt1 : (1 : ℝ) < ((k + 2 : ℕ) : ℝ) * ((1 : ℝ) / ((k : ℝ) + 1)) := by
    rw [mul_one_div, one_lt_div hPos]; push_cast; linarith
  linarith

/-- Given a specific enumeration `e ∈ M` witnessing `FSRandomStageWith`, the stage relation
evaluates to inclusion of `fsRndEffTree e` and hits every pruned positive-measure tree in `M[K]`. -/
theorem fsRandomStageWith_eval_spec (M : CTM.{u}) {book α F e : ZFSet.{u}}
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
    (hα2 : α ∈ aleph2In M.carrier) (heM : e ∈ M.carrier)
    (hStage : FSRandomStageWith M.carrier α (fsIterLe M.carrier book α) F e) :
    let hαIns : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
      ZFSet.mem_insert_of_mem _ hα2
    let Pα := fsIterPoset M.carrier book hBookM hBookFunc α hαIns
    ∀ K : Set ZFSet.{u}, ∀ hK : IsGeneric Pα K,
      (∀ ξ ∈ aleph1In M.carrier, ∀ η ∈ aleph1In M.carrier,
        ZFSet.pair ξ η ∈ fsEvalRel M.carrier F (genericSet Pα K) ↔
          fsRndEffTree e (genericSet Pα K) ξ ⊆ fsRndEffTree e (genericSet Pα K) η) ∧
      (∀ T ∈ (M.extend Pα hK).carrier, rndIsPrunedTree T → 0 < fsRndMeas T →
        ∃ ξ ∈ aleph1In M.carrier, fsRndEffTree e (genericSet Pα K) ξ = T) := by
  let hαIns : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
    ZFSet.mem_insert_of_mem _ hα2
  let Pα := fsIterPoset M.carrier book hBookM hBookFunc α hαIns
  have hCCCα : HasCCC M.carrier Pα := fsIter_hasCCC M hBookM hBookFunc α hαIns
  obtain ⟨_, hFN, heFunc, heSurj, hIff⟩ := hStage
  refine fun K hK => ⟨fun ξ hξ η hη => ?_, fun T hTMK hPr hPos => ?_⟩
  · constructor
    · intro hRel
      obtain ⟨_, _, p, hpF, hpG⟩ := mem_fsEvalRel.mp hRel
      have hpK := (mem_genericSet hK.toIsFilter.subset).mp hpG
      have hpP := hK.toIsFilter.subset hpK
      have hNM : FSNameMem Pα.P Pα.le F p ξ η := fun q hq hqp =>
        ⟨q, hq, Pα.le_refl q hq, p, hpF, hpP, hqp⟩
      exact (fsRndEffSub_iff_forall_generic M hBookM hBookFunc hα2 heFunc hpP hξ hη).mp
        ((hIff p hpP ξ hξ η hη).mp hNM) K hK hpK
    · intro hSub
      obtain ⟨p, hpK, hpSub⟩ :=
        exists_cond_forcing_effSub M hBookM hBookFunc hα2 heM heFunc hξ hη hK hSub
      have hNM := (hIff p (hK.toIsFilter.subset hpK) ξ hξ η hη).mpr hpSub
      exact (fsNameMem_iff_forall_generic M hBookM hBookFunc hαIns hFN
        (hK.toIsFilter.subset hpK) hξ hη).mp hNM K hK hpK
  · obtain ⟨σ, hσM, hσName, hTeq⟩ := hTMK
    obtain ⟨τ, hτFuns, _, hτIff⟩ := ccc_nice_antichain_map M Pα rndBinSeqs_mem hσM hσName
    obtain ⟨hτM, hτFunc⟩ :=
      (TransitiveModel.mem_funsIn rndBinSeqs_mem (antichainsIn_mem Pα)).mp hτFuns
    have hτTN : τ ∈ fsRndTreeNames M.carrier α := by
      refine (TransitiveModel.mem_funsIn rndBinSeqs_mem (cntSubsetsIn_mem Pα.P_mem)).mpr
        ⟨hτM, fun pr hpr => ?_, hτFunc.2⟩
      obtain ⟨s, hs, A, hAAnt, rfl⟩ := ZFSet.mem_prod.mp (hτFunc.1 hpr)
      obtain ⟨hAM, hAA⟩ := (mem_antichainsIn (M := M.carrier) (poset := Pα)).mp hAAnt
      exact ZFSet.pair_mem_prod.mpr
        ⟨hs, (mem_cntSubsetsIn Pα.P_mem).mpr ⟨hAM, hAA.1, hCCCα A hAM hAA⟩⟩
    obtain ⟨ξ, hξ1, hξne, hξτ⟩ := heSurj τ hτTN
    have hApp : apply e ξ = τ := apply_eq_of_mem (isFunction_of_isFunc heFunc) hξτ
    have hEvalEq : fsRndEvalTree τ (genericSet Pα K) = T := ZFSet.ext fun s => by
      rw [mem_fsRndEvalTree]
      constructor
      · rintro ⟨hsB, t, htτ, htG⟩
        exact hTeq.symm ▸ (hτIff s hsB K hK).mpr
          ⟨t, htτ, (mem_genericSet hK.toIsFilter.subset).mp htG⟩
      · intro hsT
        have hsB := hPr.1.1 hsT
        obtain ⟨t, htτ, htK⟩ := (hτIff s hsB K hK).mp (hTeq ▸ hsT)
        exact ⟨hsB, t, htτ, (mem_genericSet hK.toIsFilter.subset).mpr htK⟩
    refine ⟨ξ, hξ1, ?_⟩
    unfold fsRndEffTree
    rw [hApp, hEvalEq]
    simp only [hξne, hPr, hPos, ne_eq, not_false_eq_true, and_self, ↓reduceIte]

/-- Any stage satisfying `FSRandomStage` evaluates to the inclusion preorder on `fsRndEffTree`
and hits every pruned positive-measure binary tree in `M[K]`. -/
theorem fsRandomStage_eval_spec (M : CTM.{u}) {book α F : ZFSet.{u}}
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
    (hα2 : α ∈ aleph2In M.carrier)
    (hStage : FSRandomStage M.carrier α (fsIterLe M.carrier book α) F) :
    let hαIns : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
      ZFSet.mem_insert_of_mem _ hα2
    let Pα := fsIterPoset M.carrier book hBookM hBookFunc α hαIns
    ∃ e ∈ M.carrier, ZFSet.IsFunc (aleph1In M.carrier) (fsRndTreeNames M.carrier α) e ∧
      (∀ τ ∈ fsRndTreeNames M.carrier α, ∃ ξ ∈ aleph1In M.carrier, ξ ≠ ∅ ∧ ZFSet.pair ξ τ ∈ e) ∧
      ∀ K : Set ZFSet.{u}, ∀ hK : IsGeneric Pα K,
        (∀ ξ ∈ aleph1In M.carrier, ∀ η ∈ aleph1In M.carrier,
          ZFSet.pair ξ η ∈ fsEvalRel M.carrier F (genericSet Pα K) ↔
            fsRndEffTree e (genericSet Pα K) ξ ⊆ fsRndEffTree e (genericSet Pα K) η) ∧
        (∀ T ∈ (M.extend Pα hK).carrier, rndIsPrunedTree T → 0 < fsRndMeas T →
          ∃ ξ ∈ aleph1In M.carrier, fsRndEffTree e (genericSet Pα K) ξ = T) := by
  obtain ⟨hα, hFN, e, heM, heFunc, heSurj, hIff⟩ := hStage
  exact ⟨e, heM, heFunc, heSurj,
    fsRandomStageWith_eval_spec M hBookM hBookFunc hα2 heM ⟨hα, hFN, heFunc, heSurj, hIff⟩⟩

/-- Helper: `DefinablePred N` for `ρ 0 ∈ 𝒫^N(2^{<ω}) ∧ ρ 0 = fsRndEvalTree (apply e (ρ 1)) GSet`
in any transitive extension `N ⊇ M`. -/
theorem definablePred_fsRndEvalTree_ext {N : Set ZFSet.{u}} [TransitiveModel N]
    (hSub : M ⊆ N) {α e GSet : ZFSet.{u}} (hαM : α ∈ M) (heM : e ∈ M)
    (heFunc : ZFSet.IsFunc (aleph1In M) (fsRndTreeNames M α) e) (hGN : GSet ∈ N) :
    DefinablePred N (fun ρ =>
      ρ 0 ∈ TransitiveModel.powersetIn N rndBinSeqs.{u} ∧
      ρ 0 = fsRndEvalTree (apply e (ρ 1)) GSet) := by
  have hB : rndBinSeqs.{u} ∈ N := rndBinSeqs_mem
  have hPowBM : TransitiveModel.powersetIn N rndBinSeqs.{u} ∈ N := TransitiveModel.powersetIn_mem hB
  have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      (∀ s ∈ ρ 0, s ∈ ρ 2 ∧ ∃ τ ∈ ran (ρ 3), ZFSet.pair (ρ 1) τ ∈ ρ 3 ∧
        ∃ S ∈ ran τ, ZFSet.pair s S ∈ τ ∧ ∃ t ∈ S, t ∈ ρ 4) ∧
      (∀ s ∈ ρ 2, (∃ τ ∈ ran (ρ 3), ZFSet.pair (ρ 1) τ ∈ ρ 3 ∧
        ∃ S ∈ ran τ, ZFSet.pair s S ∈ τ ∧ ∃ t ∈ S, t ∈ ρ 4) → s ∈ ρ 0)) :=
    let hIn (is_ iξ ie iG : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ τ ∈ ran (ρ ie), ZFSet.pair (ρ iξ) τ ∈ ρ ie ∧
          ∃ S ∈ ran τ, ZFSet.pair (ρ is_) S ∈ τ ∧ ∃ t ∈ S, t ∈ ρ iG) :=
      PureDelta0.bex_ran ie ((PureDelta0.pair_mem (iξ + 1) 0 (ie + 1)).and
        (PureDelta0.bex_ran 0 ((PureDelta0.pair_mem (is_ + 2) 0 1).and
          (PureDelta0.bex 0 (PureDelta0.mem 0 (iG + 3))))))
    (PureDelta0.ball 0 ((PureDelta0.mem 0 3).and (hIn 0 2 4 5))).and
      (PureDelta0.ball 2 ((hIn 0 2 4 5).imp (PureDelta0.mem 0 1)))
  obtain ⟨φ, _, hReal⟩ := hRaw.exists_formula
  let σ : ℕ → ZFSet.{u} := fun | 0 => rndBinSeqs.{u} | 1 => e | _ => GSet
  have hσ : ∀ i, σ i ∈ N := fun | 0 => hB | 1 => hSub heM | _ + 2 => hGN
  let mp : ℕ → ℕ | 0 => 0 | 1 => 2 | 2 => 1 | 3 => 3 | _ => 5
  have hEqDef : DefinablePred N (fun ρ =>
      (∀ s ∈ ρ 0, s ∈ rndBinSeqs.{u} ∧ ∃ τ ∈ ran e, ZFSet.pair (ρ 1) τ ∈ e ∧
        ∃ S ∈ ran τ, ZFSet.pair s S ∈ τ ∧ ∃ t ∈ S, t ∈ GSet) ∧
      (∀ s ∈ rndBinSeqs.{u}, (∃ τ ∈ ran e, ZFSet.pair (ρ 1) τ ∈ e ∧
        ∃ S ∈ ran τ, ZFSet.pair s S ∈ τ ∧ ∃ t ∈ S, t ∈ GSet) → s ∈ ρ 0)) := by
    refine ⟨φ.reindex mp, σ, hσ, fun ρ hρ => ?_⟩
    rw [realize_reindex]
    refine Iff.trans ?_ (hReal N TransitiveModel.trans _
      (fun i => interleave_mem hρ hσ (mp i))).symm
    have h0 : interleave ρ σ (mp 0) = ρ 0 := interleave_even ρ σ 0
    have h1 : interleave ρ σ (mp 1) = ρ 1 := interleave_even ρ σ 1
    have h2 : interleave ρ σ (mp 2) = rndBinSeqs.{u} := interleave_odd ρ σ 0
    have h3 : interleave ρ σ (mp 3) = e := interleave_odd ρ σ 1
    have h4 : interleave ρ σ (mp 4) = GSet := interleave_odd ρ σ 2
    dsimp only [Function.comp_apply]; rw [h0, h1, h2, h3, h4]
  refine ((DefinablePred.mem_const hPowBM 0).and hEqDef).of_iff fun ρ _ => ?_
  refine and_congr_right fun _ => ?_
  by_cases hξ1 : ρ 1 ∈ aleph1In M
  · have heApp := pair_apply_mem (isFunction_of_isFunc heFunc)
      ((dom_eq_of_isFunc heFunc).symm ▸ hξ1)
    have hτTN := apply_mem_codomain heFunc hξ1
    have hτFn := ((TransitiveModel.mem_funsIn rndBinSeqs_mem
      (cntSubsetsIn_mem (fsDomain_mem hαM))).mp hτTN).2
    have hInIff : ∀ s ∈ rndBinSeqs.{u},
        (∃ τ ∈ ran e, ZFSet.pair (ρ 1) τ ∈ e ∧ ∃ S ∈ ran τ, ZFSet.pair s S ∈ τ ∧
          ∃ t ∈ S, t ∈ GSet) ↔ ∃ t ∈ apply (apply e (ρ 1)) s, t ∈ GSet := fun s hs => by
      have hsApp :=
        pair_apply_mem (isFunction_of_isFunc hτFn) ((dom_eq_of_isFunc hτFn).symm ▸ hs)
      exact ⟨fun ⟨τ, _, hξτ, S, _, hsS, t, htS, htG⟩ => by
          have hτEq : τ = apply e (ρ 1) := (isFunction_of_isFunc heFunc).2 _ _ _ hξτ heApp
          subst hτEq
          exact ⟨t, ((isFunction_of_isFunc hτFn).2 _ _ _ hsS hsApp) ▸ htS, htG⟩,
        fun ⟨t, htApp, htG⟩ => ⟨apply e (ρ 1), mem_ran.mpr ⟨_, heApp⟩, heApp,
          apply (apply e (ρ 1)) s, mem_ran.mpr ⟨_, hsApp⟩, hsApp, t, htApp, htG⟩⟩
    constructor
    · rintro ⟨h1, h2⟩; ext s; rw [mem_fsRndEvalTree]
      exact ⟨fun hs => let ⟨hsB, hIn⟩ := h1 s hs; ⟨hsB, (hInIff s hsB).mp hIn⟩,
        fun ⟨hsB, hIn⟩ => h2 s hsB ((hInIff s hsB).mpr hIn)⟩
    · intro hEq; rw [hEq]
      exact ⟨fun s hs => let ⟨hsB, hIn⟩ := mem_fsRndEvalTree.mp hs
          ⟨hsB, (hInIff s hsB).mpr hIn⟩,
        fun s hsB hIn => mem_fsRndEvalTree.mpr ⟨hsB, (hInIff s hsB).mp hIn⟩⟩
  · have hEmpty : ∀ τ, ZFSet.pair (ρ 1) τ ∉ e := fun τ h =>
      hξ1 (ZFSet.pair_mem_prod.mp (heFunc.1 h)).1
    have hApp0 : apply e (ρ 1) = ∅ := ZFSet.ext fun z =>
      ⟨fun hz => by
        obtain ⟨y, hy, _⟩ := ZFSet.mem_sUnion.mp hz
        exact (hEmpty y (ZFSet.mem_sep.mp hy).2).elim,
       fun hz => (ZFSet.notMem_empty z hz).elim⟩
    have hEval0 : fsRndEvalTree (apply e (ρ 1)) GSet = ∅ := ZFSet.ext fun s =>
      ⟨fun hs => by
        obtain ⟨_, t, ht, _⟩ := mem_fsRndEvalTree.mp hs
        have : apply (∅ : ZFSet.{u}) s = ∅ := ZFSet.ext fun z =>
          ⟨fun hz => by
            obtain ⟨y, hy, _⟩ := ZFSet.mem_sUnion.mp hz
            exact (ZFSet.notMem_empty _ (ZFSet.mem_sep.mp hy).2).elim,
           fun hz => (ZFSet.notMem_empty z hz).elim⟩
        exact (ZFSet.notMem_empty t (this ▸ hApp0 ▸ ht)).elim,
       fun hs => (ZFSet.notMem_empty s hs).elim⟩
    rw [hEval0]; constructor
    · rintro ⟨h1, _⟩; exact ZFSet.ext fun s =>
        ⟨fun hs => let ⟨_, τ, _, hξτ, _⟩ := h1 s hs; (hEmpty τ hξτ).elim,
         fun hs => (ZFSet.notMem_empty s hs).elim⟩
    · intro hEq; rw [hEq]; exact ⟨fun _ h => (ZFSet.notMem_empty _ h).elim,
        fun _ _ ⟨τ, _, hξτ, _⟩ => (hEmpty τ hξτ).elim⟩

/-- Lookup function `Tmap : A → 𝒫^N(2^{<ω})` sending `ξ ↦ fsRndEffTree e GSet ξ` inside any
transitive extension `N ⊇ M`. -/
theorem fsRndEffTree_map_mem_ext {N : Set ZFSet.{u}} [TransitiveModel N]
    (hSub : M ⊆ N) {α e GSet A : ZFSet.{u}} (hαM : α ∈ M) (heM : e ∈ M)
    (heFunc : ZFSet.IsFunc (aleph1In M) (fsRndTreeNames M α) e) (hGN : GSet ∈ N)
    (hAN : A ∈ N) (hASub : A ⊆ aleph1In M) :
    ∃ Tmap ∈ N, ∀ ξ T, ZFSet.pair ξ T ∈ Tmap ↔ ξ ∈ A ∧ T = fsRndEffTree e GSet ξ := by
  have hW : ZFSet.omega.{u} ∈ N := TransitiveModel.omega_mem
  have hB : rndBinSeqs.{u} ∈ N := rndBinSeqs_mem
  have hWSetM : ZFSet.prod ZFSet.omega.{u} rndBinSeqs.{u} ∈ N := TransitiveModel.prod_mem hW hB
  have hFSetM : TransitiveModel.powersetIn N (ZFSet.prod rndBinSeqs.{u}
      (ZFSet.prod ZFSet.omega.{u} rndBinSeqs.{u})) ∈ N :=
    TransitiveModel.powersetIn_mem (TransitiveModel.prod_mem hB hWSetM)
  let PowB := TransitiveModel.powersetIn N rndBinSeqs.{u}
  have hPowBM : PowB ∈ N := TransitiveModel.powersetIn_mem hB
  have hEvalDef := definablePred_fsRndEvalTree_ext hSub hαM heM heFunc hGN
  have hPrDef : DefinablePred N (fun ρ => ρ 0 ∈ PowB ∧ rndIsPrunedTree (ρ 0)) := by
    obtain ⟨φ, _, hReal⟩ := rnd_pureDelta0_isPrunedTree.exists_formula
    let mp : ℕ → ℕ | 0 => 0 | _ => 1
    have hD : DefinablePred N (fun ρ =>
        ∅ ∈ ρ 0 ∧
        (∀ s ∈ ρ 0, ∀ m ∈ ZFSet.omega.{u}, (∀ i ∈ m, i ∈ dom s) →
          ∃ r ∈ ρ 0, dom r = m ∧ r ⊆ s) ∧
        (∀ s ∈ ρ 0, ∀ n ∈ ZFSet.omega.{u}, dom s = n →
          ∃ t ∈ ρ 0, (∀ i ∈ dom t, i ∈ n ∨ i = n) ∧ (∀ i ∈ n, i ∈ dom t) ∧
            n ∈ dom t ∧ s ⊆ t)) := by
      refine ⟨φ.reindex mp, fun _ => ZFSet.omega.{u}, fun _ => hW, fun ρ hρ => ?_⟩
      rw [realize_reindex]
      refine Iff.trans ?_ (hReal N TransitiveModel.trans _
        (fun i => interleave_mem hρ (fun _ => hW) (mp i))).symm
      have h0 : interleave ρ (fun _ => ZFSet.omega.{u}) (mp 0) = ρ 0 := interleave_even ρ _ 0
      have h1 : interleave ρ (fun _ => ZFSet.omega.{u}) (mp 1) = ZFSet.omega.{u} :=
        interleave_odd ρ _ 0
      dsimp only [Function.comp_apply]; rw [h0, h1]
    exact ((DefinablePred.mem_const hPowBM 0).and hD).of_iff fun ρ _ =>
      and_congr_right fun hP =>
        (rnd_isPrunedTree_iff_delta0 ((TransitiveModel.mem_powersetIn hB).mp hP).2).symm
  have hPosDef : DefinablePred N (fun ρ => ρ 0 ∈ PowB ∧ 0 < fsRndMeas (ρ 0)) := by
    obtain ⟨φ, _, hReal⟩ := rnd_pureDelta0_posMeas.exists_formula
    let σ : ℕ → ZFSet.{u} := fun
      | 0 => ZFSet.omega.{u} | 1 => rndBinSeqs.{u}
      | 2 => ZFSet.prod ZFSet.omega.{u} rndBinSeqs.{u}
      | _ => TransitiveModel.powersetIn N
          (ZFSet.prod rndBinSeqs.{u} (ZFSet.prod ZFSet.omega.{u} rndBinSeqs.{u}))
    have hσ : ∀ i, σ i ∈ N := fun | 0 => hW | 1 => hB | 2 => hWSetM | _ + 3 => hFSetM
    let mp : ℕ → ℕ | 0 => 0 | 1 => 1 | 2 => 3 | 3 => 5 | _ => 7
    have hD : DefinablePred N (fun ρ =>
        ∃ k ∈ ZFSet.omega.{u}, ∀ n ∈ ZFSet.omega.{u},
          ∃ f ∈ TransitiveModel.powersetIn N
            (ZFSet.prod rndBinSeqs.{u} (ZFSet.prod ZFSet.omega.{u} rndBinSeqs.{u})),
          (∀ pr ∈ f, ∃ s ∈ rndBinSeqs.{u}, ∃ y ∈ ZFSet.prod ZFSet.omega.{u} rndBinSeqs.{u},
            pr = ZFSet.pair s y ∧ dom s = n ∧
            ∃ a ∈ ZFSet.omega.{u}, ∃ t ∈ ρ 0, y = ZFSet.pair a t ∧ (a ∈ k ∨ a = k) ∧ dom t = n) ∧
          (∀ s ∈ rndBinSeqs.{u}, dom s = n →
            ∃ y ∈ ZFSet.prod ZFSet.omega.{u} rndBinSeqs.{u}, ZFSet.pair s y ∈ f) ∧
          (∀ s ∈ rndBinSeqs.{u}, ∀ y₁ ∈ ZFSet.prod ZFSet.omega.{u} rndBinSeqs.{u},
            ∀ y₂ ∈ ZFSet.prod ZFSet.omega.{u} rndBinSeqs.{u},
            ZFSet.pair s y₁ ∈ f → ZFSet.pair s y₂ ∈ f → y₁ = y₂) ∧
          (∀ s₁ ∈ rndBinSeqs.{u}, ∀ s₂ ∈ rndBinSeqs.{u},
            ∀ y ∈ ZFSet.prod ZFSet.omega.{u} rndBinSeqs.{u},
            ZFSet.pair s₁ y ∈ f → ZFSet.pair s₂ y ∈ f → s₁ = s₂)) := by
      refine ⟨φ.reindex mp, σ, hσ, fun ρ hρ => ?_⟩
      rw [realize_reindex]
      refine Iff.trans ?_ (hReal N TransitiveModel.trans _
        (fun i => interleave_mem hρ hσ (mp i))).symm
      have h0 : interleave ρ σ (mp 0) = ρ 0 := interleave_even ρ σ 0
      have h1 : interleave ρ σ (mp 1) = ZFSet.omega.{u} := interleave_odd ρ σ 0
      have h2 : interleave ρ σ (mp 2) = rndBinSeqs.{u} := interleave_odd ρ σ 1
      have h3 : interleave ρ σ (mp 3) = ZFSet.prod ZFSet.omega.{u} rndBinSeqs.{u} :=
        interleave_odd ρ σ 2
      have h4 : interleave ρ σ (mp 4) = TransitiveModel.powersetIn N
          (ZFSet.prod rndBinSeqs.{u} (ZFSet.prod ZFSet.omega.{u} rndBinSeqs.{u})) :=
        interleave_odd ρ σ 3
      dsimp only [Function.comp_apply]; rw [h0, h1, h2, h3, h4]
    exact ((DefinablePred.mem_const hPowBM 0).and hD).of_iff fun ρ _ =>
      and_congr_right fun hP => by
        obtain ⟨hTM, hTSub⟩ := (TransitiveModel.mem_powersetIn hB).mp hP
        rw [fsRndMeas_eq_rndMeas]
        exact (rnd_posMeas_iff_delta0 (M := N) hTM hTSub).symm
  have h0N : (∅ : ZFSet.{u}) ∈ N := TransitiveModel.empty_mem N
  have hGoodXi : DefinablePred N (fun ρ =>
      ρ 0 ≠ ∅ ∧ rndIsPrunedTree (fsRndEvalTree (apply e (ρ 0)) GSet) ∧
        0 < fsRndMeas (fsRndEvalTree (apply e (ρ 0)) GSet)) := by
    have hExE := ((hEvalDef.reindex (fun | 0 => 0 | _ => 1)).and
      ((hPrDef.reindex (fun _ => 0)).and (hPosDef.reindex (fun _ => 0)))).ex
    refine ((DefinablePred.eq_const h0N 0).not.and hExE).of_iff fun ρ _ => ?_
    refine and_congr_right fun _ => ⟨fun ⟨E, _, ⟨_, hEq⟩, ⟨_, hPr⟩, ⟨_, hPos⟩⟩ =>
        hEq ▸ ⟨hPr, hPos⟩, fun ⟨hPr, hPos⟩ => ?_⟩
    by_cases hξ1 : ρ 0 ∈ aleph1In M
    · have hEN := fsRndEvalTree_mem_ext hSub hαM (apply_mem_codomain heFunc hξ1) hGN
      have hEP := (TransitiveModel.mem_powersetIn hB).mpr ⟨hEN, fsRndEvalTree_subset _ _⟩
      exact ⟨_, hEN, ⟨hEP, rfl⟩, ⟨hEP, hPr⟩, ⟨hEP, hPos⟩⟩
    · exact (ZFSet.notMem_empty ∅ (by
        have hApp0 : apply e (ρ 0) = ∅ := ZFSet.ext fun z =>
          ⟨fun hz => by
            obtain ⟨y, hy, _⟩ := ZFSet.mem_sUnion.mp hz
            exact (hξ1 (ZFSet.pair_mem_prod.mp (heFunc.1 (ZFSet.mem_sep.mp hy).2)).1).elim,
           fun hz => (ZFSet.notMem_empty z hz).elim⟩
        have hEval0 : fsRndEvalTree (apply e (ρ 0)) GSet = ∅ := ZFSet.ext fun s =>
          ⟨fun hs => by
            obtain ⟨_, t, ht, _⟩ := mem_fsRndEvalTree.mp hs
            have : apply (∅ : ZFSet.{u}) s = ∅ := ZFSet.ext fun z =>
              ⟨fun hz => by
                obtain ⟨y, hy, _⟩ := ZFSet.mem_sUnion.mp hz
                exact (ZFSet.notMem_empty _ (ZFSet.mem_sep.mp hy).2).elim,
               fun hz => (ZFSet.notMem_empty z hz).elim⟩
            exact (ZFSet.notMem_empty t (this ▸ hApp0 ▸ ht)).elim,
           fun hs => (ZFSet.notMem_empty s hs).elim⟩
        exact hEval0 ▸ hPr.2.1)).elim
  let Tmap := ZFSet.sep (fun pr => ∃ ξ ∈ A, ∃ T ∈ PowB, pr = ZFSet.pair ξ T ∧
      ((ξ ≠ ∅ ∧ rndIsPrunedTree (fsRndEvalTree (apply e ξ) GSet) ∧
          0 < fsRndMeas (fsRndEvalTree (apply e ξ) GSet) ∧ T = fsRndEvalTree (apply e ξ) GSet) ∨
       (¬ (ξ ≠ ∅ ∧ rndIsPrunedTree (fsRndEvalTree (apply e ξ) GSet) ∧
          0 < fsRndMeas (fsRndEvalTree (apply e ξ) GSet)) ∧ T = rndBinSeqs.{u})))
    (ZFSet.prod A PowB)
  have hTmapN : Tmap ∈ N := by
    have hExT := ((DefinablePred.mem_const hPowBM 0).and
      ((b3_pureDelta0_toDefinablePred (PureDelta0.isPair 1 0 2)).and
        (((hGoodXi.reindex (fun _ => 1)).and (hEvalDef.reindex (fun | 0 => 0 | _ => 1))).or
         ((hGoodXi.reindex (fun _ => 1)).not.and (DefinablePred.eq_const hB 0))))).ex
    have hExXi := ((DefinablePred.mem_const hAN 0).and hExT).ex
    refine TransitiveModel.sep_mem_of_definable (hExXi.of_iff fun _ _ => ?_)
      (TransitiveModel.prod_mem hAN hPowBM)
    simp only [envCons_zero]
    constructor
    · rintro ⟨ξ, _, hξA, T, _, hTP, hpr, ⟨⟨hne, hPr, hPos⟩, ⟨_, hEq⟩⟩ | ⟨hNot, hEq⟩⟩
      · exact ⟨ξ, hξA, T, hTP, hpr, Or.inl ⟨hne, hPr, hPos, hEq⟩⟩
      · exact ⟨ξ, hξA, T, hTP, hpr, Or.inr ⟨hNot, hEq⟩⟩
    · rintro ⟨ξ, hξA, T, hTP, hpr, ⟨hne, hPr, hPos, hEq⟩ | ⟨hNot, hEq⟩⟩
      · exact ⟨ξ, TransitiveModel.trans hAN hξA, hξA, T, TransitiveModel.trans hPowBM hTP, hTP,
          hpr, Or.inl ⟨⟨hne, hPr, hPos⟩, ⟨hTP, hEq⟩⟩⟩
      · exact ⟨ξ, TransitiveModel.trans hAN hξA, hξA, T, TransitiveModel.trans hPowBM hTP, hTP,
          hpr, Or.inr ⟨hNot, hEq⟩⟩
  refine ⟨Tmap, hTmapN, fun ξ T => ?_⟩
  simp only [Tmap, ZFSet.mem_sep, ZFSet.pair_mem_prod]
  constructor
  · rintro ⟨_, ξ', hξ'A, T', _, hp, hCases⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    refine ⟨hξ'A, ?_⟩
    unfold fsRndEffTree
    rcases hCases with ⟨hne, hPr, hPos, rfl⟩ | ⟨hNot, rfl⟩
    · simp only [hne, hPr, hPos, ne_eq, not_false_eq_true, and_self, ↓reduceIte]
    · simp only [hNot, ↓reduceIte]
  · rintro ⟨hξA, rfl⟩
    have hTP : fsRndEffTree e GSet ξ ∈ PowB := (TransitiveModel.mem_powersetIn hB).mpr
      ⟨fsRndEffTree_mem_ext hSub hαM heFunc (hASub hξA) hGN,
       (fsRndEffTree_isPrunedTree e GSet ξ).1.1⟩
    refine ⟨⟨hξA, hTP⟩, ξ, hξA, _, hTP, rfl, ?_⟩
    by_cases hC : ξ ≠ ∅ ∧ rndIsPrunedTree (fsRndEvalTree (apply e ξ) GSet) ∧
        0 < fsRndMeas (fsRndEvalTree (apply e ξ) GSet)
    · left; refine ⟨hC.1, hC.2.1, hC.2.2, ?_⟩; unfold fsRndEffTree; split_ifs; rfl
    · right; refine ⟨hC, ?_⟩; unfold fsRndEffTree; split_ifs; rfl

/-- Helper: the delta-0 measure lower-bound witness at index `k` implies
`1 / (k + 1) ≤ fsRndMeas T`. -/
private theorem fsRnd_meas_ge_of_delta0_witness {N : Set ZFSet.{u}} [TransitiveModel N]
    {T : ZFSet.{u}} (hTM : T ∈ N) (hTSub : T ⊆ rndBinSeqs.{u}) (k : ℕ)
    (hAll : ∀ n ∈ ZFSet.omega.{u}, ∃ f ∈ TransitiveModel.powersetIn N
        (ZFSet.prod rndBinSeqs.{u} (ZFSet.prod ZFSet.omega.{u} rndBinSeqs.{u})),
        (∀ pr ∈ f, ∃ s ∈ rndBinSeqs.{u}, ∃ y ∈ ZFSet.prod ZFSet.omega.{u} rndBinSeqs.{u},
          pr = ZFSet.pair s y ∧ dom s = n ∧
          ∃ a ∈ ZFSet.omega.{u}, ∃ t ∈ T, y = ZFSet.pair a t ∧
            (a ∈ zfNat.{u} k ∨ a = zfNat.{u} k) ∧ dom t = n) ∧
        (∀ s ∈ rndBinSeqs.{u}, dom s = n →
          ∃ y ∈ ZFSet.prod ZFSet.omega.{u} rndBinSeqs.{u}, ZFSet.pair s y ∈ f) ∧
        (∀ s ∈ rndBinSeqs.{u}, ∀ y₁ ∈ ZFSet.prod ZFSet.omega.{u} rndBinSeqs.{u},
          ∀ y₂ ∈ ZFSet.prod ZFSet.omega.{u} rndBinSeqs.{u},
          ZFSet.pair s y₁ ∈ f → ZFSet.pair s y₂ ∈ f → y₁ = y₂) ∧
        (∀ s₁ ∈ rndBinSeqs.{u}, ∀ s₂ ∈ rndBinSeqs.{u},
          ∀ y ∈ ZFSet.prod ZFSet.omega.{u} rndBinSeqs.{u},
          ZFSet.pair s₁ y ∈ f → ZFSet.pair s₂ y ∈ f → s₁ = s₂)) :
    (1 : ℝ) / (k + 1 : ℝ) ≤ fsRndMeas T := by
  have hWSetM : ZFSet.prod ZFSet.omega.{u} rndBinSeqs.{u} ∈ N :=
    TransitiveModel.prod_mem TransitiveModel.omega_mem rndBinSeqs_mem
  rw [fsRndMeas_eq_rndMeas, le_rndMeas_iff]
  intro n
  have hInjN : HasInjectionIn N (rndLevel (zfNat.{u} n))
      (ZFSet.prod (zfNat.{u} (k + 1)) (T ∩ rndLevel (zfNat.{u} n))) := by
    obtain ⟨f, hfPow, hC1, hC2, hC3, hC4⟩ := hAll (zfNat n) (zfNat_mem_omega n)
    obtain ⟨hfM, _⟩ := (TransitiveModel.mem_powersetIn
      (TransitiveModel.prod_mem rndBinSeqs_mem hWSetM)).mp hfPow
    refine ⟨f, hfM, ⟨fun pr hpr => ?_, fun s hs => ?_⟩, fun s₁ _ s₂ _ y _ h1 h2 => ?_⟩
    · obtain ⟨s, hsB, y, _, rfl, hDomS, a, _, t, htT, rfl, hak, hDomT⟩ := hC1 pr hpr
      exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_sep.mpr ⟨hsB, hDomS⟩,
        ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert_iff.mpr hak.symm,
          ZFSet.mem_inter.mpr ⟨htT, ZFSet.mem_sep.mpr ⟨hTSub htT, hDomT⟩⟩⟩⟩
    · obtain ⟨hsB, hDomS⟩ := ZFSet.mem_sep.mp hs
      obtain ⟨y, hyW, hsy⟩ := hC2 s hsB hDomS
      refine ⟨y, hsy, fun y' hy' => ?_⟩
      obtain ⟨_, _, y'', hy''W, hp, _⟩ := hC1 _ hy'
      obtain ⟨_, rfl⟩ := ZFSet.pair_inj.mp hp
      exact hC3 s hsB y' hy''W y hyW hy' hsy
    · obtain ⟨s₁', hs₁'B, y', hy'W, hp1, _⟩ := hC1 _ h1
      obtain ⟨s₂', hs₂'B, _, _, hp2, _⟩ := hC1 _ h2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1; obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp hp2
      exact hC4 s₁ hs₁'B s₂ hs₂'B y hy'W h1 h2
  have hCard := (rnd_level_inj_iff (M := N) hTM k n).mp hInjN
  unfold rndDensity
  rw [div_le_div_iff₀ (by positivity) (by positivity)]
  have hR : ((2 ^ n : ℕ) : ℝ) ≤ (((k + 1) * (rndLevelSet T n).card : ℕ) : ℝ) := by
    exact_mod_cast hCard
  push_cast at hR; linarith

/-- In any transitive extension `N ⊇ M` containing `GSet`, any set `A ⊆ ω₁^M` in `N` whose
effective trees `fsRndEffTree e GSet ξ` have pairwise zero-measure intersections is countable in
`N`. This simultaneously proves the ccc of every stage poset and productive ccc for `P_α × T`. -/
theorem fsRnd_tree_antichain_countable {N : Set ZFSet.{u}} [TransitiveModel N]
    (hSub : M ⊆ N) {α e GSet A : ZFSet.{u}} (hαM : α ∈ M) (heM : e ∈ M)
    (heFunc : ZFSet.IsFunc (aleph1In M) (fsRndTreeNames M α) e) (hGN : GSet ∈ N)
    (hAN : A ∈ N) (hASub : A ⊆ aleph1In M)
    (hInterZero : ∀ ξ ∈ A, ∀ η ∈ A, ξ ≠ η →
      fsRndMeas (fsRndEffTree e GSet ξ ∩ fsRndEffTree e GSet η) = 0) :
    IsCountableIn N A := by
  have hW : ZFSet.omega.{u} ∈ N := TransitiveModel.omega_mem
  have hB : rndBinSeqs.{u} ∈ N := rndBinSeqs_mem
  have hWSetM : ZFSet.prod ZFSet.omega.{u} rndBinSeqs.{u} ∈ N := TransitiveModel.prod_mem hW hB
  have hFSetM : TransitiveModel.powersetIn N (ZFSet.prod rndBinSeqs.{u}
      (ZFSet.prod ZFSet.omega.{u} rndBinSeqs.{u})) ∈ N :=
    TransitiveModel.powersetIn_mem (TransitiveModel.prod_mem hB hWSetM)
  let PowB := TransitiveModel.powersetIn N rndBinSeqs.{u}
  have hPowBM : PowB ∈ N := TransitiveModel.powersetIn_mem hB
  obtain ⟨Tmap, hTmapN, hTmapPair⟩ :=
    fsRndEffTree_map_mem_ext hSub hαM heM heFunc hGN hAN hASub
  let HasK (ξ k : ZFSet.{u}) : Prop :=
    ∃ T ∈ PowB, ZFSet.pair ξ T ∈ Tmap ∧
      ∀ n ∈ ZFSet.omega.{u}, ∃ f ∈ TransitiveModel.powersetIn N
        (ZFSet.prod rndBinSeqs.{u} (ZFSet.prod ZFSet.omega.{u} rndBinSeqs.{u})),
        (∀ pr ∈ f, ∃ s ∈ rndBinSeqs.{u}, ∃ y ∈ ZFSet.prod ZFSet.omega.{u} rndBinSeqs.{u},
          pr = ZFSet.pair s y ∧ dom s = n ∧
          ∃ a ∈ ZFSet.omega.{u}, ∃ t ∈ T, y = ZFSet.pair a t ∧ (a ∈ k ∨ a = k) ∧ dom t = n) ∧
        (∀ s ∈ rndBinSeqs.{u}, dom s = n →
          ∃ y ∈ ZFSet.prod ZFSet.omega.{u} rndBinSeqs.{u}, ZFSet.pair s y ∈ f) ∧
        (∀ s ∈ rndBinSeqs.{u}, ∀ y₁ ∈ ZFSet.prod ZFSet.omega.{u} rndBinSeqs.{u},
          ∀ y₂ ∈ ZFSet.prod ZFSet.omega.{u} rndBinSeqs.{u},
          ZFSet.pair s y₁ ∈ f → ZFSet.pair s y₂ ∈ f → y₁ = y₂) ∧
        (∀ s₁ ∈ rndBinSeqs.{u}, ∀ s₂ ∈ rndBinSeqs.{u},
          ∀ y ∈ ZFSet.prod ZFSet.omega.{u} rndBinSeqs.{u},
          ZFSet.pair s₁ y ∈ f → ZFSet.pair s₂ y ∈ f → s₁ = s₂)
  let Fam := ZFSet.sep (fun S => ∃ k ∈ ZFSet.omega.{u},
      (∀ ξ ∈ S, HasK ξ k) ∧ (∀ ξ ∈ A, HasK ξ k → ξ ∈ S)) (TransitiveModel.powersetIn N A)
  have hHasKDef : DefinablePred N (fun ρ => HasK (ρ 0) (ρ 1)) := by
    obtain ⟨φ, _, hReal⟩ := rnd_pureDelta0_hasK.exists_formula
    let σ : ℕ → ZFSet.{u} := fun
      | 0 => ZFSet.omega.{u} | 1 => rndBinSeqs.{u}
      | 2 => ZFSet.prod ZFSet.omega.{u} rndBinSeqs.{u}
      | _ => TransitiveModel.powersetIn N
          (ZFSet.prod rndBinSeqs.{u} (ZFSet.prod ZFSet.omega.{u} rndBinSeqs.{u}))
    have hσ : ∀ i, σ i ∈ N := fun | 0 => hW | 1 => hB | 2 => hWSetM | _ + 3 => hFSetM
    let mp : ℕ → ℕ | 0 => 0 | 1 => 2 | 2 => 1 | 3 => 3 | 4 => 5 | _ => 7
    have hKBody : DefinablePred N (fun ρ =>
        ∀ n ∈ ZFSet.omega.{u}, ∃ f ∈ TransitiveModel.powersetIn N
          (ZFSet.prod rndBinSeqs.{u} (ZFSet.prod ZFSet.omega.{u} rndBinSeqs.{u})),
          (∀ pr ∈ f, ∃ s ∈ rndBinSeqs.{u}, ∃ y ∈ ZFSet.prod ZFSet.omega.{u} rndBinSeqs.{u},
            pr = ZFSet.pair s y ∧ dom s = n ∧
            ∃ a ∈ ZFSet.omega.{u}, ∃ t ∈ ρ 1, y = ZFSet.pair a t ∧ (a ∈ ρ 0 ∨ a = ρ 0) ∧
              dom t = n) ∧
          (∀ s ∈ rndBinSeqs.{u}, dom s = n →
            ∃ y ∈ ZFSet.prod ZFSet.omega.{u} rndBinSeqs.{u}, ZFSet.pair s y ∈ f) ∧
          (∀ s ∈ rndBinSeqs.{u}, ∀ y₁ ∈ ZFSet.prod ZFSet.omega.{u} rndBinSeqs.{u},
            ∀ y₂ ∈ ZFSet.prod ZFSet.omega.{u} rndBinSeqs.{u},
            ZFSet.pair s y₁ ∈ f → ZFSet.pair s y₂ ∈ f → y₁ = y₂) ∧
          (∀ s₁ ∈ rndBinSeqs.{u}, ∀ s₂ ∈ rndBinSeqs.{u},
            ∀ y ∈ ZFSet.prod ZFSet.omega.{u} rndBinSeqs.{u},
            ZFSet.pair s₁ y ∈ f → ZFSet.pair s₂ y ∈ f → s₁ = s₂)) := by
      refine ⟨φ.reindex mp, σ, hσ, fun ρ hρ => ?_⟩
      rw [realize_reindex]
      refine Iff.trans ?_ (hReal N TransitiveModel.trans _
        (fun i => interleave_mem hρ hσ (mp i))).symm
      have h0 : interleave ρ σ (mp 0) = ρ 0 := interleave_even ρ σ 0
      have h1 : interleave ρ σ (mp 1) = ρ 1 := interleave_even ρ σ 1
      have h2 : interleave ρ σ (mp 2) = ZFSet.omega.{u} := interleave_odd ρ σ 0
      have h3 : interleave ρ σ (mp 3) = rndBinSeqs.{u} := interleave_odd ρ σ 1
      have h4 : interleave ρ σ (mp 4) = ZFSet.prod ZFSet.omega.{u} rndBinSeqs.{u} :=
        interleave_odd ρ σ 2
      have h5 : interleave ρ σ (mp 5) = TransitiveModel.powersetIn N
          (ZFSet.prod rndBinSeqs.{u} (ZFSet.prod ZFSet.omega.{u} rndBinSeqs.{u})) :=
        interleave_odd ρ σ 3
      dsimp only [Function.comp_apply]; rw [h0, h1, h2, h3, h4, h5]
    have hPairTmap := definablePred_pair_mem_const (M := N) hTmapN
    exact ((DefinablePred.mem_const hPowBM 0).and
      ((hPairTmap.reindex (fun | 0 => 1 | _ => 0)).and
        (hKBody.reindex (fun | 0 => 2 | _ => 0)))).ex.of_iff fun _ _ => by
          simp only [envCons_zero]
          exact exists_congr fun T => ⟨fun ⟨_, h1, h2⟩ => ⟨h1, h2⟩,
            fun ⟨h1, h2⟩ => ⟨TransitiveModel.trans hPowBM h1, h1, h2⟩⟩
  have hSliceM : ∀ k ∈ ZFSet.omega.{u}, ZFSet.sep (fun ξ => HasK ξ k) A ∈ N := fun k hk =>
    TransitiveModel.sep_mem_of_definable
      (((hHasKDef.reindex (fun | 0 => 1 | _ => 0)).spec (TransitiveModel.trans hW hk)).of_iff
        fun _ _ => by simp only [envCons_zero, envCons_succ, Function.comp_apply]) hAN
  have hFamM : Fam ∈ N := by
    have hAllS := ((b3_pureDelta0_toDefinablePred (PureDelta0.mem 0 2)).imp
      (hHasKDef.reindex (fun | 0 => 0 | _ => 1))).all
    have hAllA := ((DefinablePred.mem_const hAN 0).imp
      ((hHasKDef.reindex (fun | 0 => 0 | _ => 1)).imp
        (b3_pureDelta0_toDefinablePred (PureDelta0.mem 0 2)))).all
    have hExK := ((DefinablePred.mem_const hW 0).and (hAllS.and hAllA)).ex
    refine TransitiveModel.sep_mem_of_definable (hExK.of_iff fun ρ hρ => ?_)
      (TransitiveModel.powersetIn_mem hAN)
    simp only [envCons_zero]
    exact exists_congr fun k => ⟨fun ⟨_, hk, h1, h2⟩ =>
        ⟨hk, fun ξ hξ => h1 ξ (TransitiveModel.trans (hρ 0) hξ) hξ,
         fun ξ hξ hK => h2 ξ (TransitiveModel.trans hAN hξ) hξ hK⟩,
      fun ⟨hk, h1, h2⟩ => ⟨TransitiveModel.trans hW hk, hk, fun ξ _ hξ => h1 ξ hξ,
        fun ξ _ hξ hK => h2 ξ hξ hK⟩⟩
  have hFamCnt : IsCountableIn N Fam := by
    let sur := ZFSet.sep (fun pr => ∃ k ∈ ZFSet.omega.{u}, ∃ S ∈ Fam, pr = ZFSet.pair k S ∧
        (∀ ξ ∈ S, HasK ξ k) ∧ (∀ ξ ∈ A, HasK ξ k → ξ ∈ S)) (ZFSet.prod ZFSet.omega.{u} Fam)
    have hSurM : sur ∈ N := by
      have hAllS := ((b3_pureDelta0_toDefinablePred (PureDelta0.mem 0 1)).imp
        (hHasKDef.reindex (fun | 0 => 0 | _ => 2))).all
      have hAllA := ((DefinablePred.mem_const hAN 0).imp
        ((hHasKDef.reindex (fun | 0 => 0 | _ => 2)).imp
          (b3_pureDelta0_toDefinablePred (PureDelta0.mem 0 1)))).all
      have hExS := ((DefinablePred.mem_const hFamM 0).and
        ((b3_pureDelta0_toDefinablePred (PureDelta0.isPair 1 0 2)).and (hAllS.and hAllA))).ex
      have hExK := ((DefinablePred.mem_const hW 0).and hExS).ex
      refine TransitiveModel.sep_mem_of_definable (hExK.of_iff fun _ _ => ?_)
        (TransitiveModel.prod_mem hW hFamM)
      simp only [envCons_zero]
      exact exists_congr fun k => ⟨fun ⟨_, hk, S, _, hS, hpr, h1, h2⟩ =>
          ⟨hk, S, hS, hpr,
           fun ξ hξ => h1 ξ (TransitiveModel.trans (TransitiveModel.trans hFamM hS) hξ) hξ,
           fun ξ hξ hK => h2 ξ (TransitiveModel.trans hAN hξ) hξ hK⟩,
        fun ⟨hk, S, hS, hpr, h1, h2⟩ =>
          ⟨TransitiveModel.trans hW hk, hk, S, TransitiveModel.trans hFamM hS, hS, hpr,
           fun ξ _ hξ => h1 ξ hξ, fun ξ _ hξ hK => h2 ξ hξ hK⟩⟩
    refine isCountableIn_of_hasSurjectionIn hFamM hW
      ⟨sur, hSurM, ⟨ZFSet.sep_subset, fun k hk => ?_⟩, fun S hSF => ?_⟩ isCountableIn_omega
    · let Sk := ZFSet.sep (fun ξ => HasK ξ k) A
      have hSkFam : Sk ∈ Fam := ZFSet.mem_sep.mpr
        ⟨(TransitiveModel.mem_powersetIn hAN).mpr ⟨hSliceM k hk, ZFSet.sep_subset⟩,
         k, hk, fun ξ hξ => (ZFSet.mem_sep.mp hξ).2, fun ξ hξ h => ZFSet.mem_sep.mpr ⟨hξ, h⟩⟩
      refine ⟨Sk, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hk, hSkFam⟩, k, hk, Sk, hSkFam, rfl,
        fun ξ hξ => (ZFSet.mem_sep.mp hξ).2, fun ξ hξ h => ZFSet.mem_sep.mpr ⟨hξ, h⟩⟩,
        fun S' hS' => ?_⟩
      obtain ⟨_, _, _, _, hS'F, hp, h1, h2⟩ := ZFSet.mem_sep.mp hS'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      have hS'Sub := ((TransitiveModel.mem_powersetIn hAN).mp (ZFSet.mem_sep.mp hS'F).1).2
      exact ZFSet.ext fun ξ => ⟨fun hξ => ZFSet.mem_sep.mpr ⟨hS'Sub hξ, h1 ξ hξ⟩,
        fun hξ => h2 ξ (ZFSet.mem_sep.mp hξ).1 (ZFSet.mem_sep.mp hξ).2⟩
    · obtain ⟨_, k, hk, h1, h2⟩ := ZFSet.mem_sep.mp hSF
      exact ⟨k, hk, ZFSet.mem_sep.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨hk, hSF⟩, k, hk, S, hSF, rfl, h1, h2⟩⟩
  have hEachCnt : ∀ S ∈ Fam, IsCountableIn N S := by
    intro S hSF
    obtain ⟨hSPow, kW, hkW, hS1, _⟩ := ZFSet.mem_sep.mp hSF
    obtain ⟨hSM, hSSub⟩ := (TransitiveModel.mem_powersetIn hAN).mp hSPow
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hkW
    obtain ⟨θ, hθM, hθOrd, b, hbM, hbBij⟩ := exists_hasBijectionIn_ordinal hSM
    have hNotSub : ¬ (zfNat.{u} (k + 2) ⊆ θ) := by
      intro hSub'
      let ξ : Fin (k + 2) → ZFSet.{u} := fun i => apply b (zfNat.{u} i.val)
      have hξS : ∀ i, ξ i ∈ S := fun i =>
        apply_mem_codomain hbBij.1.1 (hSub' (zfNat_mem_iff.mpr i.isLt))
      have hξInj : ∀ i j : Fin (k + 2), i ≠ j → ξ i ≠ ξ j := fun i j hij hEq => hij <| Fin.ext <|
        zfNat_injective <| hbBij.1.2 _ (hSub' (zfNat_mem_iff.mpr i.isLt))
          _ (hSub' (zfNat_mem_iff.mpr j.isLt)) (ξ i) (hξS i)
          (pair_apply_mem (isFunction_of_isFunc hbBij.1.1)
            ((dom_eq_of_isFunc hbBij.1.1).symm ▸ hSub' (zfNat_mem_iff.mpr i.isLt)))
          (hEq ▸ pair_apply_mem (isFunction_of_isFunc hbBij.1.1)
            ((dom_eq_of_isFunc hbBij.1.1).symm ▸ hSub' (zfNat_mem_iff.mpr j.isLt)))
      refine singleTree_no_k_plus_2_antichain k (fun i => fsRndEffTree e GSet (ξ i))
        (fun i => (fsRndEffTree_isPrunedTree e GSet (ξ i)).1) (fun i => ?_)
        (fun i j hij => hInterZero _ (hSSub (hξS i)) _ (hSSub (hξS j)) (hξInj i j hij))
      obtain ⟨T, hTP, hξT, hAll⟩ := hS1 (ξ i) (hξS i)
      have hTEq : T = fsRndEffTree e GSet (ξ i) := (hTmapPair (ξ i) T).mp hξT |>.2
      obtain ⟨hTM, hTSub⟩ := (TransitiveModel.mem_powersetIn hB).mp hTP
      exact hTEq ▸ fsRnd_meas_ge_of_delta0_witness hTM hTSub k hAll
    have hθMem : θ ∈ zfNat.{u} (k + 2) := by
      rcases ZFSet.IsOrdinal.mem_trichotomous hθOrd (isOrdinal_zfNat (k + 2)) with h | rfl | h
      · exact h
      · exact (hNotSub (fun _ hx => hx)).elim
      · exact (hNotSub (hθOrd.isTransitive _ h)).elim
    have hθSub : θ ⊆ ZFSet.omega.{u} := fun x hx =>
      isOrdinal_omega.isTransitive _ (zfNat_mem_omega (k + 2))
        ((isOrdinal_zfNat (k + 2)).isTransitive _ hθMem hx)
    have hSInjθ : HasInjectionIn N S θ :=
      hasInjectionIn_of_hasSurjectionIn hSM hθM ⟨b, hbM, hbBij.2⟩
    exact hasInjectionIn_trans hSM hθM hW hSInjθ (hasInjectionIn_of_subset hθM hθSub)
  have hUniCnt := isCountableIn_sUnion_of_isCountableIn hFamM hFamCnt hEachCnt
  have hASubUni : A ⊆ ZFSet.sUnion Fam := fun ξ hξA => by
    let T := fsRndEffTree e GSet ξ
    have hTN := fsRndEffTree_mem_ext hSub hαM heFunc (hASub hξA) hGN
    have hTSub := (fsRndEffTree_isPrunedTree e GSet ξ).1.1
    obtain ⟨k, hkW, hkAll⟩ := (rnd_posMeas_iff_delta0 (M := N) hTN hTSub).mp
      (fsRndMeas_eq_rndMeas T ▸ fsRndEffTree_posMeas e GSet ξ)
    let Sk := ZFSet.sep (fun η => HasK η k) A
    have hSkFam : Sk ∈ Fam := ZFSet.mem_sep.mpr
      ⟨(TransitiveModel.mem_powersetIn hAN).mpr ⟨hSliceM k hkW, ZFSet.sep_subset⟩,
       k, hkW, fun η hη => (ZFSet.mem_sep.mp hη).2, fun η hη h => ZFSet.mem_sep.mpr ⟨hη, h⟩⟩
    exact ZFSet.mem_sUnion.mpr ⟨Sk, hSkFam, ZFSet.mem_sep.mpr ⟨hξA, T,
      (TransitiveModel.mem_powersetIn hB).mpr ⟨hTN, hTSub⟩, (hTmapPair ξ T).mpr ⟨hξA, rfl⟩, hkAll⟩⟩
  exact isCountableIn_of_subset hAN (TransitiveModel.sUnion_mem hFamM) hASubUni hUniCnt

/-- Every stage satisfying `FSRandomStage` automatically satisfies `FSStageGood` (`FSIsPreorder ∧
FSIsCCC`). -/
theorem fsRandomStage_implies_stageGood (M : CTM.{u}) {book α F : ZFSet.{u}}
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
    (hα2 : α ∈ aleph2In M.carrier)
    (hStage : FSRandomStage M.carrier α (fsIterLe M.carrier book α) F) :
    FSStageGood M.carrier α (fsIterLe M.carrier book α) F := by
  let hαIns : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
    ZFSet.mem_insert_of_mem _ hα2
  let Pα := fsIterPoset M.carrier book hBookM hBookFunc α hαIns
  have hαM : α ∈ M.carrier := TransitiveModel.trans aleph2In_mem hα2
  have hFN := hStage.2.1
  obtain ⟨e, heM, heFunc, _, hEvalSpec⟩ := fsRandomStage_eval_spec M hBookM hBookFunc hα2 hStage
  have hPre : FSIsPreorder M.carrier α (fsIterLe M.carrier book α) F := by
    rw [fsIter_isPreorder_iff M hBookM hBookFunc hαIns hFN]
    intro K hK
    have hRel := (hEvalSpec K hK).1
    refine ⟨fun ξ hξ => (hRel ξ hξ ξ hξ).mpr (fun _ h => h),
      fun ξ hξ => (hRel ξ hξ ∅ (omega_subset_aleph1In ZFSet.omega_zero)).mpr
        (by rw [fsRndEffTree_empty]; exact (fsRndEffTree_isPrunedTree e _ ξ).1.1),
      fun ξ η ζ h1 h2 => ?_⟩
    have hξ := (mem_fsEvalRel.mp h1).1
    have hη := (mem_fsEvalRel.mp h1).2.1
    have hζ := (mem_fsEvalRel.mp h2).2.1
    exact (hRel ξ hξ ζ hζ).mpr (fun s hs =>
      ((hRel η hη ζ hζ).mp h2) (((hRel ξ hξ η hη).mp h1) hs))
  refine ⟨hPre, (fsIter_isCCC_iff M hBookM hBookFunc hαIns hFN hPre
    (fsIter_hasCCC M hBookM hBookFunc α hαIns)).mpr fun K hK => ?_⟩
  let MK := (M.extend Pα hK).carrier
  have : TransitiveModel MK := (M.extend Pα hK).model
  have hSubK : M.carrier ⊆ MK := subset_genericExtension Pα hK.toIsFilter.one_mem
  have hGSetMK : genericSet Pα K ∈ MK := genericSet_mem_genericExtension Pα hK.toIsFilter
  have hRel := (hEvalSpec K hK).1
  have hSurj := (hEvalSpec K hK).2
  intro A hAMK hAnti
  refine fsRnd_tree_antichain_countable hSubK hαM heM heFunc hGSetMK hAMK hAnti.1
    fun ξ hξA η hηA hne => ?_
  by_contra hne0
  have hPos : 0 < fsRndMeas (fsRndEffTree e (genericSet Pα K) ξ ∩
      fsRndEffTree e (genericSet Pα K) η) :=
    lt_of_le_of_ne (fsRndMeas_eq_rndMeas _ ▸ rndMeas_nonneg _) (Ne.symm hne0)
  have hITree : rndIsTree (fsRndEffTree e (genericSet Pα K) ξ ∩
      fsRndEffTree e (genericSet Pα K) η) :=
    rndIsTree_inter (fsRndEffTree_isPrunedTree e _ ξ).1 (fsRndEffTree_isPrunedTree e _ η).1
  let Q := rndPrune (fsRndEffTree e (genericSet Pα K) ξ ∩ fsRndEffTree e (genericSet Pα K) η)
  have hQMK : Q ∈ MK := rndPrune_mem (TransitiveModel.inter_mem
    (fsRndEffTree_mem_ext hSubK hαM heFunc (hAnti.1 hξA) hGSetMK)
    (fsRndEffTree_mem_ext hSubK hαM heFunc (hAnti.1 hηA) hGSetMK))
  have hQPr : rndIsPrunedTree Q := rndPrune_isPrunedTree_of_pos hITree
    (fsRndMeas_eq_rndMeas _ ▸ hPos)
  have hQPos : 0 < fsRndMeas Q := by
    rw [fsRndMeas_eq_rndMeas, rndMeas_rndPrune hITree]; exact fsRndMeas_eq_rndMeas _ ▸ hPos
  obtain ⟨ζ, hζ1, hζEq⟩ := hSurj Q hQMK hQPr hQPos
  exact hAnti.2 ξ hξA η hηA hne ⟨ζ, hζ1,
    (hRel ζ hζ1 ξ (hAnti.1 hξA)).mpr
      (hζEq ▸ fun s hs => (ZFSet.mem_inter.mp (ZFSet.sep_subset hs)).1),
    (hRel ζ hζ1 η (hAnti.1 hηA)).mpr
      (hζEq ▸ fun s hs => (ZFSet.mem_inter.mp (ZFSet.sep_subset hs)).2)⟩

/-- **Existence of the FS-Iterated Random Book (`exists_fsRandomBook_of_ch`):**
over any countable transitive model `M ⊨ CH`, there exists a bookkeeping function
`book : ω₂^M → fsNicePreorders M` in `M` such that EVERY stage `α ∈ ω₂^M` satisfies both
`FSRandomStage` and `FSStageGood`. -/
theorem exists_fsRandomBook_of_ch (M : CTM.{u}) (hCH : CHIn M.carrier) :
    ∃ book ∈ M.carrier, ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book ∧
      (∀ α ∈ aleph2In M.carrier,
        FSRandomStage M.carrier α (fsIterLe M.carrier book α) (apply book α)) ∧
      (∀ α ∈ aleph2In M.carrier,
        FSStageGood M.carrier α (fsIterLe M.carrier book α) (apply book α)) := by
  have hNiceM : fsNicePreorders M.carrier ∈ M.carrier := fsNicePreorders_mem
  obtain ⟨γ, hγM, hγOrd, W, hWM, hWFunc, hWSurj⟩ := TransitiveModel.choice hNiceM
  let Fbad := ZFSet.prod (ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier)) {(∅ : ZFSet.{u})}
  have hFbadN : Fbad ∈ fsNicePreorders M.carrier := by
    have h1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
    have hP2M : fsDomain M.carrier (aleph2In M.carrier) ∈ M.carrier := fsDomain_mem aleph2In_mem
    have h0Cnt : (∅ : ZFSet.{u}) ∈
        cntSubsetsIn M.carrier (fsDomain M.carrier (aleph2In M.carrier)) :=
      (mem_cntSubsetsIn hP2M).mpr ⟨TransitiveModel.empty_mem M.carrier, ZFSet.empty_subset _,
        isCountableIn_of_isFiniteIn (TransitiveModel.empty_mem M.carrier) isFiniteIn_empty⟩
    exact (TransitiveModel.mem_funsIn (TransitiveModel.prod_mem h1M h1M)
      (cntSubsetsIn_mem hP2M)).mpr ⟨TransitiveModel.prod_mem (TransitiveModel.prod_mem h1M h1M)
        (TransitiveModel.singleton_mem (TransitiveModel.empty_mem M.carrier)),
        fun z hz => by
          obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp hz
          exact ZFSet.pair_mem_prod.mpr ⟨hx, ZFSet.mem_singleton.mp hy ▸ h0Cnt⟩,
        fun x hx => ⟨∅, ZFSet.pair_mem_prod.mpr ⟨hx, ZFSet.mem_singleton.mpr rfl⟩,
          fun y hy => ZFSet.mem_singleton.mp (ZFSet.pair_mem_prod.mp hy).2⟩⟩
  have hFbadM : Fbad ∈ M.carrier := TransitiveModel.trans hNiceM hFbadN
  let Choose (α leα F : ZFSet.{u}) : Prop :=
    (FSRandomStage M.carrier α leα F ∧
      ∃ ξ ∈ γ, ZFSet.pair ξ F ∈ W ∧
        ∀ ξ' ∈ ξ, ∀ F' ∈ fsNicePreorders M.carrier,
          ZFSet.pair ξ' F' ∈ W → ¬ FSRandomStage M.carrier α leα F') ∨
    ((∀ F' ∈ fsNicePreorders M.carrier, ¬ FSRandomStage M.carrier α leα F') ∧ F = Fbad)
  have hChooseDef : Definable3 M.carrier Choose := by
    have hSt := definable3_fsRandomStage (M := M.carrier)
    have hPairW := definablePred_pair_mem_const (M := M.carrier) hWM
    -- `0=F', 1=ξ', 2=ξ, 3=α, 4=leα, 5=F`
    have hAllF' := ((DefinablePred.mem_const hNiceM 0).imp
      ((hPairW.reindex (fun | 0 => 1 | _ => 0)).imp
        (hSt.reindex (fun | 0 => 3 | 1 => 4 | _ => 0)).not)).all
    have hAllXi' := ((b3_pureDelta0_toDefinablePred (PureDelta0.mem 0 1)).imp hAllF').all
    have hExXi := ((DefinablePred.mem_const hγM 0).and
      ((hPairW.reindex (fun | 0 => 0 | _ => 3)).and hAllXi')).ex
    have hLeft := hSt.and hExXi
    have hNoEx := ((DefinablePred.mem_const hNiceM 0).imp
      (hSt.reindex (fun | 0 => 1 | 1 => 2 | _ => 0)).not).all
    have hRight := hNoEx.and (DefinablePred.eq_const hFbadM 2)
    refine (hLeft.or hRight).of_iff fun _ _ => ?_
    simp only [envCons_zero]
    refine or_congr (and_congr_right fun _ => exists_congr fun ξ =>
      ⟨fun ⟨_, hξ, hWξ, hMin⟩ => ⟨hξ, hWξ, fun ξ' hξ' F' hF' hW' =>
          hMin ξ' (TransitiveModel.trans (TransitiveModel.trans hγM hξ) hξ') hξ'
            F' (TransitiveModel.trans hNiceM hF') hF' hW'⟩,
       fun ⟨hξ, hWξ, hMin⟩ => ⟨TransitiveModel.trans hγM hξ, hξ, hWξ, fun ξ' _ hξ' F' _ hF' hW' =>
          hMin ξ' hξ' F' hF' hW'⟩⟩)
      (and_congr_left fun _ => ⟨fun h F' hF' => h F' (TransitiveModel.trans hNiceM hF') hF',
        fun h F' _ hF' => h F' hF'⟩)
  have hChooseUniq : ∀ α ∈ M.carrier, ∀ leα ∈ M.carrier,
      ∃! F, F ∈ fsNicePreorders M.carrier ∧ Choose α leα F := by
    intro α _ leα _
    by_cases hEx : ∃ F ∈ fsNicePreorders M.carrier, FSRandomStage M.carrier α leα F
    · let S : Set Ordinal.{u} :=
        { rk | ∃ ξ ∈ γ, rk = ξ.rank ∧ ∃ F ∈ fsNicePreorders M.carrier,
          ZFSet.pair ξ F ∈ W ∧ FSRandomStage M.carrier α leα F }
      have hSne : S.Nonempty := by
        obtain ⟨F, hFN, hSt⟩ := hEx
        obtain ⟨ξ, hξγ, hξF⟩ := hWSurj F hFN
        exact ⟨ξ.rank, ξ, hξγ, rfl, F, hFN, hξF, hSt⟩
      obtain ⟨ξ₀, hξ₀γ, hξ₀r, F₀, hF₀N, hξ₀F₀, hSt₀⟩ :=
        WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S hSne
      have hMin₀ : ∀ ξ' ∈ ξ₀, ∀ F' ∈ fsNicePreorders M.carrier,
          ZFSet.pair ξ' F' ∈ W → ¬ FSRandomStage M.carrier α leα F' := by
        intro ξ' hξ' F' hF' hξ'F' hSt'
        exact WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) S
          ⟨ξ', hγOrd.isTransitive _ hξ₀γ hξ', rfl, F', hF', hξ'F', hSt'⟩
          (hξ₀r ▸ ZFSet.rank_lt_of_mem hξ')
      refine ⟨F₀, ⟨hF₀N, Or.inl ⟨hSt₀, ξ₀, hξ₀γ, hξ₀F₀, hMin₀⟩⟩, fun F' ⟨hF'N, hCh'⟩ => ?_⟩
      rcases hCh' with ⟨hSt', ξ', hξ'γ, hξ'F', hMin'⟩ | ⟨hNo, _⟩
      · rcases ZFSet.IsOrdinal.mem_trichotomous (hγOrd.mem hξ'γ) (hγOrd.mem hξ₀γ) with
          hlt | rfl | hgt
        · exact (hMin₀ ξ' hlt F' hF'N hξ'F' hSt').elim
        · exact (isFunction_of_isFunc hWFunc).2 ξ' F' F₀ hξ'F' hξ₀F₀
        · exact (hMin' ξ₀ hgt F₀ hF₀N hξ₀F₀ hSt₀).elim
      · exact (hNo F₀ hF₀N hSt₀).elim
    · push Not at hEx
      refine ⟨Fbad, ⟨hFbadN, Or.inr ⟨hEx, rfl⟩⟩, fun F' ⟨hF'N, hCh'⟩ => ?_⟩
      rcases hCh' with ⟨hSt', _⟩ | ⟨_, rfl⟩
      · exact (hEx F' hF'N hSt').elim
      · rfl
  obtain ⟨book, hBookM, hBookFunc, hBookChoose⟩ := b3_exists_dynamic_fsBook hChooseDef hChooseUniq
  have hAllStage : ∀ α ∈ aleph2In M.carrier,
      FSRandomStage M.carrier α (fsIterLe M.carrier book α) (apply book α) := by
    intro α hα2
    rcases hBookChoose α hα2 with ⟨hSt, _⟩ | ⟨hNo, _⟩
    · exact hSt
    · obtain ⟨F, hFN, hSt⟩ := exists_fsRandomStage_of_ch M hCH hBookM hBookFunc hα2
      exact (hNo F hFN hSt).elim
  exact ⟨book, hBookM, hBookFunc, hAllStage, fun α hα2 =>
    fsRandomStage_implies_stageGood M hBookM hBookFunc hα2 (hAllStage α hα2)⟩

/-- Given a bookkeeping function `book` whose every stage satisfies `FSRandomStage`, select inside
`M` a coherent family `eBook : ω₂^M → (ω₁^M → fsRndTreeNames M ω₂^M)` of stage enumerations
witnessing `FSRandomStageWith` at every `α ∈ ω₂^M`. -/
theorem exists_fsRandomEnumBook {book : ZFSet.{u}} (hBookM : book ∈ M)
    (hBookFunc : ZFSet.IsFunc (aleph2In M) (fsNicePreorders M) book)
    (hAllStage : ∀ α ∈ aleph2In M,
      FSRandomStage M α (fsIterLe M book α) (apply book α)) :
    ∃ eBook ∈ M,
      ZFSet.IsFunc (aleph2In M)
        (TransitiveModel.funsIn M (aleph1In M) (fsRndTreeNames M (aleph2In M))) eBook ∧
      ∀ α ∈ aleph2In M,
        FSRandomStageWith M α (fsIterLe M book α) (apply book α) (apply eBook α) := by
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have h2M : aleph2In M ∈ M := aleph2In_mem
  have hNiceM : fsNicePreorders M ∈ M := fsNicePreorders_mem
  have hN2M : fsRndTreeNames M (aleph2In M) ∈ M := fsRndTreeNames_mem h2M
  let EAll := TransitiveModel.funsIn M (aleph1In M) (fsRndTreeNames M (aleph2In M))
  have hEAllM : EAll ∈ M := TransitiveModel.funsIn_mem h1M hN2M
  obtain ⟨γ, hγM, hγOrd, W, hWM, hWFunc, hWSurj⟩ := TransitiveModel.choice hEAllM
  let leG := wfRecGraph (fsIterStep M book) (insert (aleph2In M) (aleph2In M))
  have hLeGM : leG ∈ M := fsIterLe_graph_mem hBookM hBookFunc
  have hLeGFunc : ∀ x y₁ y₂, ZFSet.pair x y₁ ∈ leG → ZFSet.pair x y₂ ∈ leG → y₁ = y₂ := by
    intro x y₁ y₂ h1 h2
    obtain ⟨a₁, _, hEq₁⟩ := mem_wfRecGraph.mp h1; obtain ⟨a₂, _, hEq₂⟩ := mem_wfRecGraph.mp h2
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq₁; obtain ⟨hEqX, rfl⟩ := ZFSet.pair_inj.mp hEq₂
    rw [hEqX]
  have hLeGPair : ∀ α ∈ aleph2In M, ZFSet.pair α (fsIterLe M book α) ∈ leG := fun α hα =>
    mem_wfRecGraph.mpr ⟨α, ZFSet.mem_insert_of_mem _ hα, rfl⟩
  let Good (α e : ZFSet.{u}) : Prop :=
    ∃ leα ∈ ran leG, ZFSet.pair α leα ∈ leG ∧
      ∃ F ∈ fsNicePreorders M, ZFSet.pair α F ∈ book ∧ FSRandomStageWith M α leα F e
  have hGoodIff : ∀ α ∈ aleph2In M, ∀ e,
      Good α e ↔ FSRandomStageWith M α (fsIterLe M book α) (apply book α) e := fun α hα2 e => by
    have hL := hLeGPair α hα2
    have hB := pair_apply_mem (isFunction_of_isFunc hBookFunc)
      ((dom_eq_of_isFunc hBookFunc).symm ▸ hα2)
    constructor
    · rintro ⟨leα, _, h1, F, _, h2, hSt⟩
      rw [hLeGFunc α leα _ h1 hL, (isFunction_of_isFunc hBookFunc).2 α F _ h2 hB] at hSt
      exact hSt
    · intro hSt
      exact ⟨fsIterLe M book α, mem_ran.mpr ⟨α, hL⟩, hL,
        apply book α, apply_mem_codomain hBookFunc hα2, hB, hSt⟩
  have hGoodDef : DefinablePred M (fun ρ => Good (ρ 0) (ρ 1)) := by
    have hSt := definablePred_fsRandomStageWith (M := M)
    have hPairL := definablePred_pair_mem_const (M := M) hLeGM
    have hPairB := definablePred_pair_mem_const (M := M) hBookM
    -- `0=F, 1=leα, 2=α, 3=e`
    have hExF := ((DefinablePred.mem_const hNiceM 0).and
      ((hPairB.reindex (fun | 0 => 2 | _ => 0)).and
        (hSt.reindex (fun | 0 => 3 | 1 => 2 | 2 => 1 | _ => 0)))).ex
    have hExL := ((DefinablePred.mem_const (ran_mem hLeGM) 0).and
      ((hPairL.reindex (fun | 0 => 1 | _ => 0)).and hExF)).ex
    refine hExL.of_iff fun _ _ => ?_
    simp only [envCons_zero]
    exact exists_congr fun leα => ⟨fun ⟨_, h1, h2, F, _, h3, h4, h5⟩ => ⟨h1, h2, F, h3, h4, h5⟩,
      fun ⟨h1, h2, F, h3, h4, h5⟩ => ⟨TransitiveModel.trans (ran_mem hLeGM) h1, h1, h2, F,
        TransitiveModel.trans hNiceM h3, h3, h4, h5⟩⟩
  let eBook := ZFSet.sep (fun pr => ∃ α ∈ aleph2In M, ∃ e ∈ EAll, pr = ZFSet.pair α e ∧
      Good α e ∧ ∃ ξ ∈ γ, ZFSet.pair ξ e ∈ W ∧
        ∀ ξ' ∈ ξ, ∀ e' ∈ EAll, ZFSet.pair ξ' e' ∈ W → ¬ Good α e') (ZFSet.prod (aleph2In M) EAll)
  have heBookM : eBook ∈ M := by
    have hPairW := definablePred_pair_mem_const (M := M) hWM
    -- inside `∀ e' ∈ EAll`: `0=e', 1=ξ', 2=ξ, 3=e, 4=α, 5=pr`
    have hAllE' := ((DefinablePred.mem_const hEAllM 0).imp
      ((hPairW.reindex (fun | 0 => 1 | _ => 0)).imp
        (hGoodDef.reindex (fun | 0 => 4 | _ => 0)).not)).all
    have hAllXi' := ((b3_pureDelta0_toDefinablePred (PureDelta0.mem 0 1)).imp hAllE').all
    have hExXi := ((DefinablePred.mem_const hγM 0).and
      ((hPairW.reindex (fun | 0 => 0 | _ => 1)).and hAllXi')).ex
    have hExE := ((DefinablePred.mem_const hEAllM 0).and
      ((b3_pureDelta0_toDefinablePred (PureDelta0.isPair 1 0 2)).and
        ((hGoodDef.reindex (fun | 0 => 1 | _ => 0)).and hExXi))).ex
    have hExA := ((DefinablePred.mem_const h2M 0).and hExE).ex
    refine TransitiveModel.sep_mem_of_definable (hExA.of_iff fun _ _ => ?_)
      (TransitiveModel.prod_mem h2M hEAllM)
    simp only [envCons_zero]
    exact exists_congr fun α => ⟨fun ⟨_, hα, e, _, he, hpr, hG, ξ, _, hξ, hWξ, hMin⟩ =>
        ⟨hα, e, he, hpr, hG, ξ, hξ, hWξ, fun ξ' hξ' e' he' hW' =>
          hMin ξ' (TransitiveModel.trans (TransitiveModel.trans hγM hξ) hξ') hξ'
            e' (TransitiveModel.trans hEAllM he') he' hW'⟩,
      fun ⟨hα, e, he, hpr, hG, ξ, hξ, hWξ, hMin⟩ =>
        ⟨TransitiveModel.trans h2M hα, hα, e, TransitiveModel.trans hEAllM he, he, hpr, hG,
          ξ, TransitiveModel.trans hγM hξ, hξ, hWξ, fun ξ' _ hξ' e' _ he' hW' =>
            hMin ξ' hξ' e' he' hW'⟩⟩
  have heBookFunc : ZFSet.IsFunc (aleph2In M) EAll eBook := by
    refine ⟨ZFSet.sep_subset, fun α hα2 => ?_⟩
    obtain ⟨_, hFN, e₀, he₀M, he₀Func, he₀Surj, he₀Iff⟩ := hAllStage α hα2
    have he₀In : e₀ ∈ EAll := (TransitiveModel.mem_funsIn h1M hN2M).mpr ⟨he₀M,
      fun z hz => by
        obtain ⟨ξ, hξ, τ, hτ, rfl⟩ := ZFSet.mem_prod.mp (he₀Func.1 hz)
        exact ZFSet.pair_mem_prod.mpr ⟨hξ, ((mem_fsRndTreeNames_iff_sub hα2).mp hτ).1⟩,
      he₀Func.2⟩
    let S : Set Ordinal.{u} :=
      { rk | ∃ ξ ∈ γ, rk = ξ.rank ∧ ∃ e ∈ EAll, ZFSet.pair ξ e ∈ W ∧ Good α e }
    have hSne : S.Nonempty := by
      obtain ⟨ξ, hξγ, hξe⟩ := hWSurj e₀ he₀In
      exact ⟨ξ.rank, ξ, hξγ, rfl, e₀, he₀In, hξe,
        (hGoodIff α hα2 e₀).mpr ⟨hα2, hFN, he₀Func, he₀Surj, he₀Iff⟩⟩
    obtain ⟨ξ₀, hξ₀γ, hξ₀r, e, heIn, hξ₀e, hGe⟩ :=
      WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S hSne
    have hMin : ∀ ξ' ∈ ξ₀, ∀ e' ∈ EAll, ZFSet.pair ξ' e' ∈ W → ¬ Good α e' := by
      intro ξ' hξ' e' he' hW' hG'
      exact WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) S
        ⟨ξ', hγOrd.isTransitive _ hξ₀γ hξ', rfl, e', he', hW', hG'⟩
        (hξ₀r ▸ ZFSet.rank_lt_of_mem hξ')
    refine ⟨e, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hα2, heIn⟩,
        α, hα2, e, heIn, rfl, hGe, ξ₀, hξ₀γ, hξ₀e, hMin⟩, fun e' he' => ?_⟩
    obtain ⟨_, _, _, _, he'In, hp, hGe', ξ', hξ'γ, hξ'e', hMin'⟩ := ZFSet.mem_sep.mp he'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    rcases ZFSet.IsOrdinal.mem_trichotomous (hγOrd.mem hξ'γ) (hγOrd.mem hξ₀γ) with hlt | rfl | hgt
    · exact (hMin ξ' hlt e' he'In hξ'e' hGe').elim
    · exact (isFunction_of_isFunc hWFunc).2 ξ' e' e hξ'e' hξ₀e
    · exact (hMin' ξ₀ hgt e heIn hξ₀e hGe).elim
  refine ⟨eBook, heBookM, heBookFunc, fun α hα2 => ?_⟩
  have hMem := pair_apply_mem (isFunction_of_isFunc heBookFunc)
    ((dom_eq_of_isFunc heBookFunc).symm ▸ hα2)
  obtain ⟨_, _, _, _, _, hp, hG, _⟩ := ZFSet.mem_sep.mp hMem
  obtain ⟨rfl, hEq⟩ := ZFSet.pair_inj.mp hp
  exact (hGoodIff α hα2 (apply eBook α)).mp (hEq ▸ hG)

end FSRandomBook

end TopologyByExample.Forcing
