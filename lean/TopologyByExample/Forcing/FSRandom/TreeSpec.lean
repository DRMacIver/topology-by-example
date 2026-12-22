/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Examples.SigmaCentredPart2Base
public import TopologyByExample.Forcing.Examples.RandomCichonBase
import all TopologyByExample.Forcing.Iteration.FiniteSupport
import all TopologyByExample.Forcing.Examples.RandomModel
import all TopologyByExample.Forcing.Examples.SigmaCentredPart2Base
import all TopologyByExample.Forcing.Examples.RandomCichonBase

/-!
# Single-Real Random Tree Names and Forcing Semantics for FS-Iterated Random Forcing

This module provides the first-order forcing semantics over `fsIterPoset M book α` for single-real
random forcing (pruned positive-measure binary trees `T ⊆ 2^{<ω}`, ordered by inclusion `⊆`, with
top element `2^{<ω}`):

* **Finite-subset construction (`finset_image_mem_b3FinSubsetsIn`)**: any external finite set of
  elements of `X ∈ M` belongs to `b3FinSubsetsIn M X`.
* **Nice tree names (`fsRndTreeNames M α`)**: functions `2^{<ω} → cntSubsetsIn M (fsDomain M α)`,
  evaluated by `fsRndEvalTree τ GSet`.
* **Syntactic forcing predicates**: `fsRndTreeMem`, `fsRndTreeGood`, `fsRndEffMem`, and
  `fsRndEffSub`, together with their exact semantic equivalences over every `M`-generic filter on
  `fsIterPoset M book α` and their `DefinablePred M` certifications.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

section TreeSpec

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-! ## Section 1: Finite Subset Helper & Tree Name Primitives -/

/-- Any `ZFSet` whose elements are enumerated by a `Finset` inside `X ∈ M` belongs to
`b3FinSubsetsIn M X`. -/
theorem finset_image_mem_b3FinSubsetsIn {ι : Type*}
    {X A : ZFSet.{u}} (hXM : X ∈ M) (S : Finset ι) (g : ι → ZFSet.{u})
    (hgX : ∀ i ∈ S, g i ∈ X) (hEq : ∀ z, z ∈ A ↔ ∃ i ∈ S, g i = z) :
    A ∈ b3FinSubsetsIn M X := by
  classical
  have hAux : ∀ T : Finset ι, (∀ i ∈ T, g i ∈ X) →
      ∀ B : ZFSet.{u}, (∀ z, z ∈ B ↔ ∃ i ∈ T, g i = z) →
      B ∈ M ∧ B ⊆ X ∧ IsFiniteIn M B := by
    intro T
    induction T using Finset.induction with
    | empty =>
      intro _ B hB
      have hB0 : B = ∅ := ZFSet.ext fun z => by simp [hB]
      exact hB0 ▸ ⟨TransitiveModel.empty_mem M, ZFSet.empty_subset X, isFiniteIn_empty⟩
    | insert a T ha ih =>
      intro hTX B hB
      have haX : g a ∈ X := hTX a (Finset.mem_insert_self a T)
      have haM : g a ∈ M := TransitiveModel.trans hXM haX
      let B' := ZFSet.sep (fun z => ∃ i ∈ T, g i = z) X
      have hB'Iff : ∀ z, z ∈ B' ↔ ∃ i ∈ T, g i = z := fun z => by
        simp only [B', ZFSet.mem_sep]
        exact ⟨And.right,
          fun ⟨i, hi, heq⟩ => ⟨heq ▸ hTX i (Finset.mem_insert_of_mem hi), i, hi, heq⟩⟩
      obtain ⟨hB'M, hB'Sub, hB'Fin⟩ :=
        ih (fun i hi => hTX i (Finset.mem_insert_of_mem hi)) B' hB'Iff
      have hBEq : B = insert (g a) B' := ZFSet.ext fun z => by
        rw [hB, ZFSet.mem_insert_iff, hB'Iff]
        constructor
        · rintro ⟨i, hi, rfl⟩
          rcases Finset.mem_insert.mp hi with rfl | hiT
          · exact Or.inl rfl
          · exact Or.inr ⟨i, hiT, rfl⟩
        · rintro (rfl | ⟨i, hiT, rfl⟩)
          · exact ⟨a, Finset.mem_insert_self a T, rfl⟩
          · exact ⟨i, Finset.mem_insert_of_mem hiT, rfl⟩
      rw [hBEq]
      refine ⟨TransitiveModel.insert_mem haM hB'M, fun z hz => ?_,
        isFiniteIn_insert haM hB'M hB'Fin⟩
      rcases ZFSet.mem_insert_iff.mp hz with rfl | hz'
      · exact haX
      · exact hB'Sub hz'
  exact (mem_b3FinSubsetsIn hXM).mpr (hAux S hgX A hEq)

/-- The set of nice `P_α`-names for subsets of `2^{<ω}` in `M`. -/
def fsRndTreeNames (M : Set ZFSet.{u}) [TransitiveModel M] (α : ZFSet.{u}) : ZFSet.{u} :=
  TransitiveModel.funsIn M rndBinSeqs.{u} (cntSubsetsIn M (fsDomain M α))

theorem fsRndTreeNames_mem {α : ZFSet.{u}} (hαM : α ∈ M) : fsRndTreeNames M α ∈ M :=
  TransitiveModel.funsIn_mem rndBinSeqs_mem (cntSubsetsIn_mem (fsDomain_mem hαM))

/-- Evaluation of a nice tree name `τ ∈ fsRndTreeNames M α` by a filter set `GSet`. -/
def fsRndEvalTree (τ GSet : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun s => ∃ t ∈ apply τ s, t ∈ GSet) rndBinSeqs.{u}

theorem mem_fsRndEvalTree {τ GSet s : ZFSet.{u}} :
    s ∈ fsRndEvalTree τ GSet ↔ s ∈ rndBinSeqs.{u} ∧ ∃ t ∈ apply τ s, t ∈ GSet :=
  ZFSet.mem_sep

theorem fsRndEvalTree_subset (τ GSet : ZFSet.{u}) : fsRndEvalTree τ GSet ⊆ rndBinSeqs.{u} :=
  ZFSet.sep_subset

theorem fsRndEvalTree_mem_ext {N : Set ZFSet.{u}} [TransitiveModel N]
    (hSub : M ⊆ N) {α τ GSet : ZFSet.{u}} (hαM : α ∈ M)
    (hτ : τ ∈ fsRndTreeNames M α) (hGM : GSet ∈ N) : fsRndEvalTree τ GSet ∈ N := by
  have hτM : τ ∈ M := TransitiveModel.trans (fsRndTreeNames_mem hαM) hτ
  have hτFn := ((TransitiveModel.mem_funsIn rndBinSeqs_mem
    (cntSubsetsIn_mem (fsDomain_mem hαM))).mp hτ).2
  have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ S ∈ ran (ρ 1), ZFSet.pair (ρ 0) S ∈ ρ 1 ∧ ∃ t ∈ S, t ∈ ρ 2) :=
    PureDelta0.bex_ran 1 ((PureDelta0.pair_mem 1 0 2).and
      (PureDelta0.bex 0 (PureDelta0.mem 0 4)))
  have hD1 := hRaw.toDefinable1 (M := N) [τ, GSet] (by simp [hSub hτM, hGM])
  refine TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => ?_) (hSub rndBinSeqs_mem)
  simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
  constructor
  · rintro ⟨S, _, hS, t, htS, htG⟩
    by_cases hs : ρ 0 ∈ rndBinSeqs.{u}
    · have hApp := pair_apply_mem (isFunction_of_isFunc hτFn) ((dom_eq_of_isFunc hτFn).symm ▸ hs)
      exact ⟨t, ((isFunction_of_isFunc hτFn).2 _ S _ hS hApp) ▸ htS, htG⟩
    · exact (hs (ZFSet.pair_mem_prod.mp (hτFn.1 hS)).1).elim
  · rintro ⟨t, htApp, htG⟩
    by_cases hs : ρ 0 ∈ rndBinSeqs.{u}
    · have hApp := pair_apply_mem (isFunction_of_isFunc hτFn) ((dom_eq_of_isFunc hτFn).symm ▸ hs)
      exact ⟨apply τ (ρ 0), mem_ran.mpr ⟨_, hApp⟩, hApp, t, htApp, htG⟩
    · have hEmpty : apply τ (ρ 0) = ∅ := by
        unfold apply
        exact ZFSet.ext fun z =>
          ⟨fun hz => by
            obtain ⟨y, hy, _⟩ := ZFSet.mem_sUnion.mp hz
            exact (hs (ZFSet.pair_mem_prod.mp (hτFn.1 (ZFSet.mem_sep.mp hy).2)).1).elim,
           fun hz => (ZFSet.notMem_empty z hz).elim⟩
      exact (ZFSet.notMem_empty t (hEmpty ▸ htApp)).elim

/-- Syntactic forcing of `s ∈ fsRndEvalTree τ G_α` by `p ∈ Pα`. -/
def fsRndTreeMem (Pα leα τ p s : ZFSet.{u}) : Prop :=
  ∀ q ∈ Pα, ZFSet.pair q p ∈ leα →
    ∃ r ∈ Pα, ZFSet.pair r q ∈ leα ∧ ∃ t ∈ apply τ s, t ∈ Pα ∧ ZFSet.pair r t ∈ leα

/-- Ground-model container for all finite partial injections `2^{<ω} ⇀ ω × 2^{<ω}`. -/
def fsRndFinInjSet (M : Set ZFSet.{u}) [TransitiveModel M] : ZFSet.{u} :=
  b3FinSubsetsIn M (ZFSet.prod rndBinSeqs.{u} (ZFSet.prod ZFSet.omega.{u} rndBinSeqs.{u}))

theorem fsRndFinInjSet_mem : fsRndFinInjSet M ∈ M :=
  b3FinSubsetsIn_mem (TransitiveModel.prod_mem rndBinSeqs_mem
    (TransitiveModel.prod_mem TransitiveModel.omega_mem rndBinSeqs_mem))

/-- Purely bounded predicate: `f` is an injection `rndLevel n ↪ (k + 1) × rndLevel n`. -/
def fsRndIsLevelInj (k n f : ZFSet.{u}) : Prop :=
  (∀ pr ∈ f, ∃ s ∈ rndBinSeqs.{u}, ∃ y ∈ ZFSet.prod ZFSet.omega.{u} rndBinSeqs.{u},
    pr = ZFSet.pair s y ∧ dom s = n ∧
    ∃ a ∈ ZFSet.omega.{u}, ∃ t ∈ rndBinSeqs.{u},
      y = ZFSet.pair a t ∧ (a ∈ k ∨ a = k) ∧ dom t = n) ∧
  (∀ s ∈ rndBinSeqs.{u}, dom s = n →
    ∃ y ∈ ZFSet.prod ZFSet.omega.{u} rndBinSeqs.{u}, ZFSet.pair s y ∈ f) ∧
  (∀ s ∈ rndBinSeqs.{u}, ∀ y₁ ∈ ZFSet.prod ZFSet.omega.{u} rndBinSeqs.{u},
    ∀ y₂ ∈ ZFSet.prod ZFSet.omega.{u} rndBinSeqs.{u},
    ZFSet.pair s y₁ ∈ f → ZFSet.pair s y₂ ∈ f → y₁ = y₂) ∧
  (∀ s₁ ∈ rndBinSeqs.{u}, ∀ s₂ ∈ rndBinSeqs.{u},
    ∀ y ∈ ZFSet.prod ZFSet.omega.{u} rndBinSeqs.{u},
    ZFSet.pair s₁ y ∈ f → ZFSet.pair s₂ y ∈ f → s₁ = s₂)

/-- `u` forces every target tree node `t` in the range of `f` to belong to `fsRndEvalTree τ`. -/
def fsRndInjInTree (Pα leα τ u f : ZFSet.{u}) : Prop :=
  ∀ pr ∈ f, ∃ s ∈ rndBinSeqs.{u}, ∃ a ∈ ZFSet.omega.{u}, ∃ t ∈ rndBinSeqs.{u},
    pr = ZFSet.pair s (ZFSet.pair a t) ∧ fsRndTreeMem Pα leα τ u t

/-- Syntactic forcing of "`fsRndEvalTree τ` is a pruned positive-measure binary tree" by `p`. -/
def fsRndTreeGood (M : Set ZFSet.{u}) [TransitiveModel M]
    (α leα τ p : ZFSet.{u}) : Prop :=
  let Pα := fsDomain M α
  fsRndTreeMem Pα leα τ p ∅ ∧
  (∀ s ∈ rndBinSeqs.{u}, ∀ m ∈ ZFSet.omega.{u}, (∀ i ∈ m, i ∈ dom s) →
    ∀ q ∈ Pα, ZFSet.pair q p ∈ leα → fsRndTreeMem Pα leα τ q s →
      ∃ r ∈ rndBinSeqs.{u}, dom r = m ∧ r ⊆ s ∧ fsRndTreeMem Pα leα τ q r) ∧
  (∀ s ∈ rndBinSeqs.{u}, ∀ n ∈ ZFSet.omega.{u}, dom s = n →
    ∀ q ∈ Pα, ZFSet.pair q p ∈ leα → fsRndTreeMem Pα leα τ q s →
      ∃ u ∈ Pα, ZFSet.pair u q ∈ leα ∧ ∃ t ∈ rndBinSeqs.{u},
        (∀ i ∈ dom t, i ∈ n ∨ i = n) ∧ (∀ i ∈ n, i ∈ dom t) ∧ n ∈ dom t ∧ s ⊆ t ∧
        fsRndTreeMem Pα leα τ u t) ∧
  (∀ q ∈ Pα, ZFSet.pair q p ∈ leα →
    ∃ r ∈ Pα, ZFSet.pair r q ∈ leα ∧ ∃ k ∈ ZFSet.omega.{u}, ∀ n ∈ ZFSet.omega.{u},
      ∀ w ∈ Pα, ZFSet.pair w r ∈ leα →
        ∃ u ∈ Pα, ZFSet.pair u w ∈ leα ∧ ∃ f ∈ fsRndFinInjSet M,
          fsRndIsLevelInj k n f ∧ fsRndInjInTree Pα leα τ u f)

/-- Syntactic forcing of `s ∈ fsRndEffTree e G_α ξ` by `p`. -/
def fsRndEffMem (M : Set ZFSet.{u}) [TransitiveModel M]
    (α leα e p ξ s : ZFSet.{u}) : Prop :=
  let Pα := fsDomain M α
  ∀ q ∈ Pα, ZFSet.pair q p ∈ leα →
    ∃ r ∈ Pα, ZFSet.pair r q ∈ leα ∧
      (ξ = ∅ ∨
       (∀ u ∈ Pα, ZFSet.pair u r ∈ leα → ¬ fsRndTreeGood M α leα (apply e ξ) u) ∨
       (fsRndTreeGood M α leα (apply e ξ) r ∧ fsRndTreeMem Pα leα (apply e ξ) r s))

/-- Syntactic forcing of `fsRndEffTree e G_α ξ ⊆ fsRndEffTree e G_α η` by `p`. -/
def fsRndEffSub (M : Set ZFSet.{u}) [TransitiveModel M]
    (α leα e p ξ η : ZFSet.{u}) : Prop :=
  ∀ s ∈ rndBinSeqs.{u}, ∀ q ∈ fsDomain M α, ZFSet.pair q p ∈ leα →
    fsRndEffMem M α leα e q ξ s → fsRndEffMem M α leα e q η s

/-- Public Haar measure of a binary tree `T ⊆ 2^{<ω}`, equal to `rndMeas T`. -/
def fsRndMeas (T : ZFSet.{u}) : ℝ :=
  ⨅ n : ℕ, ((cantorLevelSet T n).card : ℝ) / (2 : ℝ) ^ n

private theorem fsRndMeas_eq_rndMeas (T : ZFSet.{u}) : fsRndMeas T = rndMeas T := by
  unfold fsRndMeas rndMeas rndDensity
  congr 1; funext n
  have hEq : cantorLevelSet T n = rndLevelSet T n := by
    ext f
    simp only [cantorLevelSet, rndLevelSet, Finset.mem_filter, Finset.mem_univ, true_and]
    have hEqSep : rndOfFinBool.{u} f = ZFSet.sep (fun pr => ∃ j : Fin n,
        pr = ZFSet.pair (zfNat.{u} j.val) (if f j then zfNat.{u} 1 else ∅))
        (ZFSet.prod (zfNat.{u} n) (zfNat.{u} 2)) := by
      apply ZFSet.ext; intro pr; rw [ZFSet.mem_sep]; constructor
      · intro hpr
        obtain ⟨a, _, b, _, rfl⟩ := ZFSet.mem_prod.mp ((rndOfFinBool_isFunc f).1 hpr)
        obtain ⟨j, rfl, rfl⟩ := (pair_mem_rndOfFinBool_iff f _ _).mp hpr
        refine ⟨ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_iff.mpr j.isLt, ?_⟩, j, rfl⟩
        cases f j
        · change zfNat.{u} 0 ∈ zfNat.{u} 2; exact zfNat_mem_iff.mpr (by omega)
        · exact zfNat_mem_iff.mpr (by omega)
      · rintro ⟨_, j, rfl⟩
        exact (pair_mem_rndOfFinBool_iff f _ _).mpr ⟨j, rfl, rfl⟩
    rw [hEqSep]
  rw [hEq]

/-- Semantic effective tree assigned to code `ξ ∈ ω₁^M` in `M[G_α]`: `rndBinSeqs` when `ξ = ∅` or
when `fsRndEvalTree (apply e ξ) GSet` fails to be a pruned positive-measure tree. -/
def fsRndEffTree (e GSet ξ : ZFSet.{u}) : ZFSet.{u} :=
  open Classical in
  if ξ ≠ ∅ ∧ rndIsPrunedTree (fsRndEvalTree (apply e ξ) GSet) ∧
      0 < fsRndMeas (fsRndEvalTree (apply e ξ) GSet) then
    fsRndEvalTree (apply e ξ) GSet
  else rndBinSeqs.{u}

theorem fsRndEffTree_empty (e GSet : ZFSet.{u}) : fsRndEffTree e GSet ∅ = rndBinSeqs.{u} := by
  simp [fsRndEffTree]

theorem fsRndEffTree_isPrunedTree (e GSet ξ : ZFSet.{u}) :
    rndIsPrunedTree (fsRndEffTree e GSet ξ) := by
  unfold fsRndEffTree; split_ifs with h
  · exact h.2.1
  · exact rndBinSeqs_isPrunedTree

theorem fsRndEffTree_posMeas (e GSet ξ : ZFSet.{u}) :
    0 < fsRndMeas (fsRndEffTree e GSet ξ) := by
  unfold fsRndEffTree; split_ifs with h
  · exact h.2.2
  · rw [fsRndMeas_eq_rndMeas, rndMeas_rndBinSeqs]; norm_num

theorem fsRndEffTree_mem_ext {N : Set ZFSet.{u}} [TransitiveModel N]
    (hSub : M ⊆ N) {α e GSet ξ : ZFSet.{u}} (hαM : α ∈ M)
    (heFunc : ZFSet.IsFunc (aleph1In M) (fsRndTreeNames M α) e) (hξ : ξ ∈ aleph1In M)
    (hGM : GSet ∈ N) : fsRndEffTree e GSet ξ ∈ N := by
  unfold fsRndEffTree; split_ifs
  · exact fsRndEvalTree_mem_ext hSub hαM (apply_mem_codomain heFunc hξ) hGM
  · exact hSub rndBinSeqs_mem

/-! ## Section 2: `DefinablePred` Certifications -/

/-- `PureDelta0` core for `fsRndIsLevelInj k n f`: env `0=k, 1=n, 2=f, 3=ω, 4=B, 5=ω×B`. -/
theorem pureDelta0_fsRndIsLevelInj :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      (∀ pr ∈ ρ 2, ∃ s ∈ ρ 4, ∃ y ∈ ρ 5, pr = ZFSet.pair s y ∧ dom s = ρ 1 ∧
        ∃ a ∈ ρ 3, ∃ t ∈ ρ 4, y = ZFSet.pair a t ∧ (a ∈ ρ 0 ∨ a = ρ 0) ∧ dom t = ρ 1) ∧
      (∀ s ∈ ρ 4, dom s = ρ 1 → ∃ y ∈ ρ 5, ZFSet.pair s y ∈ ρ 2) ∧
      (∀ s ∈ ρ 4, ∀ y₁ ∈ ρ 5, ∀ y₂ ∈ ρ 5,
        ZFSet.pair s y₁ ∈ ρ 2 → ZFSet.pair s y₂ ∈ ρ 2 → y₁ = y₂) ∧
      (∀ s₁ ∈ ρ 4, ∀ s₂ ∈ ρ 4, ∀ y ∈ ρ 5,
        ZFSet.pair s₁ y ∈ ρ 2 → ZFSet.pair s₂ y ∈ ρ 2 → s₁ = s₂)) := by
  let c1 := PureDelta0.ball 2 (PureDelta0.bex 5 (PureDelta0.bex 7
    ((PureDelta0.isPair 1 0 2).and ((rnd_pureDelta0_domEq 1 4).and
      (PureDelta0.bex 6 (PureDelta0.bex 8
        ((PureDelta0.isPair 1 0 2).and
          (((PureDelta0.mem 1 5).or (PureDelta0.eq 1 5)).and (rnd_pureDelta0_domEq 0 6)))))))))
  let c2 := PureDelta0.ball 4 ((rnd_pureDelta0_domEq 0 2).imp
    (PureDelta0.bex 6 (PureDelta0.pair_mem 1 0 4)))
  let c3 := PureDelta0.ball 4 (PureDelta0.ball 6 (PureDelta0.ball 7
    ((PureDelta0.pair_mem 2 1 5).imp ((PureDelta0.pair_mem 2 0 5).imp (PureDelta0.eq 1 0)))))
  let c4 := PureDelta0.ball 4 (PureDelta0.ball 5 (PureDelta0.ball 7
    ((PureDelta0.pair_mem 2 0 5).imp ((PureDelta0.pair_mem 1 0 5).imp (PureDelta0.eq 2 1)))))
  exact c1.and (c2.and (c3.and c4))

/-- Helper: `DefinablePred M` for `ZFSet.pair (ρ 0) (ρ 1) ∈ c` for a constant `c ∈ M`. -/
theorem definablePred_pair_mem_const {c : ZFSet.{u}} (hc : c ∈ M) :
    DefinablePred M (fun ρ => ZFSet.pair (ρ 0) (ρ 1) ∈ c) :=
  ((b3_pureDelta0_toDefinablePred (PureDelta0.pair_mem 1 2 0)).spec hc).of_iff fun _ _ => by
    simp only [envCons_zero, envCons_succ]

/-- `DefinablePred` for `fsRndIsLevelInj (ρ 0) (ρ 1) (ρ 2)`. -/
theorem definablePred_fsRndIsLevelInj :
    DefinablePred M (fun ρ => fsRndIsLevelInj (ρ 0) (ρ 1) (ρ 2)) := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hB : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  have hWB : ZFSet.prod ZFSet.omega.{u} rndBinSeqs.{u} ∈ M := TransitiveModel.prod_mem hW hB
  obtain ⟨φ, _, hReal⟩ := pureDelta0_fsRndIsLevelInj.exists_formula
  let σ : ℕ → ZFSet.{u} := fun
    | 0 => ZFSet.omega.{u}
    | 1 => rndBinSeqs.{u}
    | _ => ZFSet.prod ZFSet.omega.{u} rndBinSeqs.{u}
  have hσ : ∀ i, σ i ∈ M := fun | 0 => hW | 1 => hB | _ + 2 => hWB
  let mp : ℕ → ℕ | 0 => 0 | 1 => 2 | 2 => 4 | 3 => 1 | 4 => 3 | _ => 5
  refine ⟨φ.reindex mp, σ, hσ, fun ρ hρ => ?_⟩
  rw [realize_reindex]
  refine Iff.trans ?_ (hReal M TransitiveModel.trans _
    (fun i => interleave_mem hρ hσ (mp i))).symm
  have h0 : interleave ρ σ (mp 0) = ρ 0 := interleave_even ρ σ 0
  have h1 : interleave ρ σ (mp 1) = ρ 1 := interleave_even ρ σ 1
  have h2 : interleave ρ σ (mp 2) = ρ 2 := interleave_even ρ σ 2
  have h3 : interleave ρ σ (mp 3) = ZFSet.omega.{u} := interleave_odd ρ σ 0
  have h4 : interleave ρ σ (mp 4) = rndBinSeqs.{u} := interleave_odd ρ σ 1
  have h5 : interleave ρ σ (mp 5) = ZFSet.prod ZFSet.omega.{u} rndBinSeqs.{u} :=
    interleave_odd ρ σ 2
  dsimp only [Function.comp_apply]
  rw [h0, h1, h2, h3, h4, h5]; rfl

/-- `DefinablePred` for `ρ 0 ∈ fsDomain M (aleph2In M) ∧ dom (ρ 0) ⊆ ρ 1`. -/
theorem definablePred_mem_fsDomain_raw :
    DefinablePred M (fun ρ => ρ 0 ∈ fsDomain M (aleph2In M) ∧ dom (ρ 0) ⊆ ρ 1) :=
  (DefinablePred.mem_const (fsDomain_mem aleph2In_mem) 0).and
    (b3_pureDelta0_toDefinablePred (PureDelta0.ball_dom 0 (PureDelta0.mem 0 2)))

/-- `apply`-free form of `fsRndTreeMem` on `(α, leα, τ, p, s)`. -/
def fsRndTreeMemRaw (M : Set ZFSet.{u}) [TransitiveModel M]
    (α leα τ p s : ZFSet.{u}) : Prop :=
  ∀ q ∈ fsDomain M (aleph2In M), dom q ⊆ α → ZFSet.pair q p ∈ leα →
    ∃ r ∈ fsDomain M (aleph2In M), dom r ⊆ α ∧ ZFSet.pair r q ∈ leα ∧
      ∃ S ∈ ran τ, ZFSet.pair s S ∈ τ ∧
        ∃ t ∈ S, t ∈ fsDomain M (aleph2In M) ∧ dom t ⊆ α ∧ ZFSet.pair r t ∈ leα

theorem definablePred_fsRndTreeMemRaw :
    DefinablePred M (fun ρ => fsRndTreeMemRaw M (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4)) := by
  have hP2M : fsDomain M (aleph2In M) ∈ M := fsDomain_mem aleph2In_mem
  have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∀ q ∈ ρ 5, dom q ⊆ ρ 0 → ZFSet.pair q (ρ 3) ∈ ρ 1 →
        ∃ r ∈ ρ 5, dom r ⊆ ρ 0 ∧ ZFSet.pair r q ∈ ρ 1 ∧
          ∃ S ∈ ran (ρ 2), ZFSet.pair (ρ 4) S ∈ ρ 2 ∧
            ∃ t ∈ S, t ∈ ρ 5 ∧ dom t ⊆ ρ 0 ∧ ZFSet.pair r t ∈ ρ 1) :=
    PureDelta0.ball 5 ((PureDelta0.ball_dom 0 (PureDelta0.mem 0 2)).imp
      ((PureDelta0.pair_mem 0 4 2).imp (PureDelta0.bex 6
        ((PureDelta0.ball_dom 0 (PureDelta0.mem 0 3)).and
          ((PureDelta0.pair_mem 0 1 3).and
            (PureDelta0.bex_ran 4 ((PureDelta0.pair_mem 7 0 5).and
              (PureDelta0.bex 0 ((PureDelta0.mem 0 9).and
                ((PureDelta0.ball_dom 0 (PureDelta0.mem 0 5)).and
                  (PureDelta0.pair_mem 2 0 5)))))))))))
  obtain ⟨φ, _, hReal⟩ := hRaw.exists_formula
  let mp : ℕ → ℕ | 0 => 0 | 1 => 2 | 2 => 4 | 3 => 6 | 4 => 8 | _ => 1
  refine ⟨φ.reindex mp, fun _ => fsDomain M (aleph2In M), fun _ => hP2M, fun ρ hρ => ?_⟩
  rw [realize_reindex]
  refine Iff.trans ?_ (hReal M TransitiveModel.trans _
    (fun i => interleave_mem hρ (fun _ => hP2M) (mp i))).symm
  have h0 : interleave ρ (fun _ => fsDomain M (aleph2In M)) (mp 0) = ρ 0 :=
    interleave_even ρ _ 0
  have h1 : interleave ρ (fun _ => fsDomain M (aleph2In M)) (mp 1) = ρ 1 :=
    interleave_even ρ _ 1
  have h2 : interleave ρ (fun _ => fsDomain M (aleph2In M)) (mp 2) = ρ 2 :=
    interleave_even ρ _ 2
  have h3 : interleave ρ (fun _ => fsDomain M (aleph2In M)) (mp 3) = ρ 3 :=
    interleave_even ρ _ 3
  have h4 : interleave ρ (fun _ => fsDomain M (aleph2In M)) (mp 4) = ρ 4 :=
    interleave_even ρ _ 4
  have h5 : interleave ρ (fun _ => fsDomain M (aleph2In M)) (mp 5) = fsDomain M (aleph2In M) :=
    interleave_odd ρ _ 0
  dsimp only [Function.comp_apply]
  rw [h0, h1, h2, h3, h4, h5]; rfl

theorem fsRndTreeMem_iff_raw {α leα τ p s : ZFSet.{u}}
    (hα2 : α ∈ aleph2In M) (hτ : τ ∈ fsRndTreeNames M α) (hs : s ∈ rndBinSeqs.{u}) :
    fsRndTreeMem (fsDomain M α) leα τ p s ↔ fsRndTreeMemRaw M α leα τ p s := by
  have hαM := TransitiveModel.trans aleph2In_mem hα2
  have hαSub : α ⊆ aleph2In M := isOrdinal_aleph2In.isTransitive _ hα2
  have hDom := fun x => mem_fsDomain_iff_dom_subset (M := M) hαM aleph2In_mem hαSub (p := x)
  have hτFn := ((TransitiveModel.mem_funsIn rndBinSeqs_mem
    (cntSubsetsIn_mem (fsDomain_mem hαM))).mp hτ).2
  have hApp := pair_apply_mem (isFunction_of_isFunc hτFn) ((dom_eq_of_isFunc hτFn).symm ▸ hs)
  simp only [fsRndTreeMem, fsRndTreeMemRaw, hDom, and_imp]
  refine forall_congr' fun q => imp_congr_right fun _ => imp_congr_right fun _ =>
    imp_congr_right fun _ => exists_congr fun r =>
    ⟨fun ⟨⟨hrP, hrD⟩, hrq, t, ht, ⟨htP, htD⟩, hrt⟩ =>
      ⟨hrP, hrD, hrq, apply τ s, mem_ran.mpr ⟨_, hApp⟩, hApp, t, ht, htP, htD, hrt⟩,
     fun ⟨hrP, hrD, hrq, S, _, hS, t, ht, htP, htD, hrt⟩ =>
      ⟨⟨hrP, hrD⟩, hrq, t, ((isFunction_of_isFunc hτFn).2 _ S _ hS hApp) ▸ ht,
        ⟨htP, htD⟩, hrt⟩⟩

/-- `apply`-free form of `fsRndTreeGood` on `(α, leα, τ, p)`. -/
def fsRndTreeGoodRaw (M : Set ZFSet.{u}) [TransitiveModel M]
    (α leα τ p : ZFSet.{u}) : Prop :=
  let P₂ := fsDomain M (aleph2In M)
  fsRndTreeMemRaw M α leα τ p ∅ ∧
  (∀ s ∈ rndBinSeqs.{u}, ∀ m ∈ ZFSet.omega.{u}, (∀ i ∈ m, i ∈ dom s) →
    ∀ q ∈ P₂, dom q ⊆ α → ZFSet.pair q p ∈ leα → fsRndTreeMemRaw M α leα τ q s →
      ∃ r ∈ rndBinSeqs.{u}, dom r = m ∧ r ⊆ s ∧ fsRndTreeMemRaw M α leα τ q r) ∧
  (∀ s ∈ rndBinSeqs.{u}, ∀ n ∈ ZFSet.omega.{u}, dom s = n →
    ∀ q ∈ P₂, dom q ⊆ α → ZFSet.pair q p ∈ leα → fsRndTreeMemRaw M α leα τ q s →
      ∃ u ∈ P₂, dom u ⊆ α ∧ ZFSet.pair u q ∈ leα ∧ ∃ t ∈ rndBinSeqs.{u},
        (∀ i ∈ dom t, i ∈ n ∨ i = n) ∧ (∀ i ∈ n, i ∈ dom t) ∧ n ∈ dom t ∧ s ⊆ t ∧
        fsRndTreeMemRaw M α leα τ u t) ∧
  (∀ q ∈ P₂, dom q ⊆ α → ZFSet.pair q p ∈ leα →
    ∃ r ∈ P₂, dom r ⊆ α ∧ ZFSet.pair r q ∈ leα ∧ ∃ k ∈ ZFSet.omega.{u}, ∀ n ∈ ZFSet.omega.{u},
      ∀ w ∈ P₂, dom w ⊆ α → ZFSet.pair w r ∈ leα →
        ∃ u ∈ P₂, dom u ⊆ α ∧ ZFSet.pair u w ∈ leα ∧ ∃ f ∈ fsRndFinInjSet M,
          fsRndIsLevelInj k n f ∧
          ∀ pr ∈ f, ∃ s ∈ rndBinSeqs.{u}, ∃ a ∈ ZFSet.omega.{u}, ∃ t ∈ rndBinSeqs.{u},
            pr = ZFSet.pair s (ZFSet.pair a t) ∧ fsRndTreeMemRaw M α leα τ u t)

theorem fsRndTreeGood_iff_raw {α leα τ p : ZFSet.{u}}
    (hα2 : α ∈ aleph2In M) (hτ : τ ∈ fsRndTreeNames M α) :
    fsRndTreeGood M α leα τ p ↔ fsRndTreeGoodRaw M α leα τ p := by
  have hαM := TransitiveModel.trans aleph2In_mem hα2
  have hαSub : α ⊆ aleph2In M := isOrdinal_aleph2In.isTransitive _ hα2
  have hDom := fun x => mem_fsDomain_iff_dom_subset (M := M) hαM aleph2In_mem hαSub (p := x)
  have hTM : ∀ q s, s ∈ rndBinSeqs.{u} →
      (fsRndTreeMem (fsDomain M α) leα τ q s ↔ fsRndTreeMemRaw M α leα τ q s) :=
    fun q s hs => fsRndTreeMem_iff_raw (M := M) (leα := leα) (p := q) (s := s) hα2 hτ hs
  have h0B : (∅ : ZFSet.{u}) ∈ rndBinSeqs.{u} := rndBinSeqs_isPrunedTree.2.1
  refine and_congr (hTM p ∅ h0B) (and_congr ?_ (and_congr ?_ ?_))
  · refine forall_congr' fun s => imp_congr_right fun hs => forall_congr' fun m =>
      imp_congr_right fun _ => imp_congr_right fun _ => forall_congr' fun q => ?_
    rw [hDom, and_imp]
    exact imp_congr_right fun _ => imp_congr_right fun _ => imp_congr_right fun _ =>
      imp_congr (hTM q s hs) (exists_congr fun r => and_congr_right fun hr =>
        and_congr_right fun _ => and_congr_right fun _ => hTM q r hr)
  · refine forall_congr' fun s => imp_congr_right fun hs => forall_congr' fun n =>
      imp_congr_right fun _ => imp_congr_right fun _ => forall_congr' fun q => ?_
    rw [hDom, and_imp]
    exact imp_congr_right fun _ => imp_congr_right fun _ => imp_congr_right fun _ =>
      imp_congr (hTM q s hs) (exists_congr fun u => by
        rw [hDom, and_assoc]
        exact and_congr_right fun _ => and_congr_right fun _ => and_congr_right fun _ =>
          exists_congr fun t => and_congr_right fun ht => and_congr_right fun _ =>
          and_congr_right fun _ => and_congr_right fun _ => and_congr_right fun _ => hTM u t ht)
  · refine forall_congr' fun q => ?_
    rw [hDom, and_imp]
    refine imp_congr_right fun _ => imp_congr_right fun _ => imp_congr_right fun _ =>
      exists_congr fun r => ?_
    rw [hDom, and_assoc]
    refine and_congr_right fun _ => and_congr_right fun _ => and_congr_right fun _ =>
      exists_congr fun k => and_congr_right fun _ => forall_congr' fun n =>
      imp_congr_right fun _ => forall_congr' fun w => ?_
    rw [hDom, and_imp]
    refine imp_congr_right fun _ => imp_congr_right fun _ => imp_congr_right fun _ =>
      exists_congr fun u => ?_
    rw [hDom, and_assoc]
    refine and_congr_right fun _ => and_congr_right fun _ => and_congr_right fun _ =>
      exists_congr fun f => and_congr_right fun _ => and_congr_right fun _ =>
      forall_congr' fun pr => imp_congr_right fun _ => exists_congr fun s =>
      and_congr_right fun _ => exists_congr fun a => and_congr_right fun _ =>
      exists_congr fun t => and_congr_right fun ht => and_congr_right fun _ => hTM u t ht

/-- Helper: `DefinablePred` for `∀ pr ∈ ρ 4, ∃ s, a, t, pr = (s, (a, t)) ∧ fsRndTreeMemRaw ...`.
Env: `0=α, 1=leα, 2=τ, 3=u, 4=f`. -/
theorem definablePred_fsRndInjInTreeRaw :
    DefinablePred M (fun ρ =>
      ∀ pr ∈ ρ 4, ∃ s ∈ rndBinSeqs.{u}, ∃ a ∈ ZFSet.omega.{u}, ∃ t ∈ rndBinSeqs.{u},
        pr = ZFSet.pair s (ZFSet.pair a t) ∧ fsRndTreeMemRaw M (ρ 0) (ρ 1) (ρ 2) (ρ 3) t) := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hB : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  have hTMDef := definablePred_fsRndTreeMemRaw (M := M)
  have hPrEq : DefinablePred M (fun ρ => ρ 3 = ZFSet.pair (ρ 2) (ZFSet.pair (ρ 1) (ρ 0))) :=
    b3_pureDelta0_toDefinablePred (PureDelta0.bex_pair 3
      ((PureDelta0.eq 1 4).and (PureDelta0.isPair 3 2 0)) |>.of_iff fun ρ =>
        ⟨fun ⟨x, y, hxy, hx, hy⟩ => by
          simp only [envCons_zero, envCons_succ] at hx hy; rw [hxy, hx, hy],
         fun h => ⟨ρ 2, ZFSet.pair (ρ 1) (ρ 0), h, rfl, rfl⟩⟩)
  have hExT := ((DefinablePred.mem_const hB 0).and (hPrEq.and
    (hTMDef.reindex (fun | 0 => 4 | 1 => 5 | 2 => 6 | 3 => 7 | _ => 0)))).ex
  have hExA := ((DefinablePred.mem_const hW 0).and hExT).ex
  have hExS := ((DefinablePred.mem_const hB 0).and hExA).ex
  exact ((b3_pureDelta0_toDefinablePred (PureDelta0.mem 0 5)).imp hExS).all.of_iff fun ρ hρ => by
    simp only [envCons_zero, envCons_succ]
    refine forall_congr' fun pr => ⟨fun h hpr => by
      obtain ⟨s, _, hs, a, _, ha, t, _, ht, hEq, hTm⟩ :=
        h (TransitiveModel.trans (hρ 4) hpr) hpr
      exact ⟨s, hs, a, ha, t, ht, hEq, hTm⟩, fun h _ hpr => by
      obtain ⟨s, hs, a, ha, t, ht, hEq, hTm⟩ := h hpr
      exact ⟨s, TransitiveModel.trans hB hs, hs, a, TransitiveModel.trans hW ha, ha,
        t, TransitiveModel.trans hB ht, ht, hEq, hTm⟩⟩

/-- `DefinablePred` for `fsRndTreeGoodRaw M (ρ 0) (ρ 1) (ρ 2) (ρ 3)`. -/
theorem definablePred_fsRndTreeGoodRaw :
    DefinablePred M (fun ρ => fsRndTreeGoodRaw M (ρ 0) (ρ 1) (ρ 2) (ρ 3)) := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hB : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  have hP2M : fsDomain M (aleph2In M) ∈ M := fsDomain_mem aleph2In_mem
  have h0M : (∅ : ZFSet.{u}) ∈ M := TransitiveModel.empty_mem M
  have hFinM : fsRndFinInjSet M ∈ M := fsRndFinInjSet_mem
  have hTMDef := definablePred_fsRndTreeMemRaw (M := M)
  have hMemDom := definablePred_mem_fsDomain_raw (M := M)
  have hPairMem : DefinablePred M (fun ρ => ZFSet.pair (ρ 0) (ρ 1) ∈ ρ 2) :=
    b3_pureDelta0_toDefinablePred (PureDelta0.pair_mem 0 1 2)
  have hDomEq : DefinablePred M (fun ρ => dom (ρ 0) = ρ 1) :=
    b3_pureDelta0_toDefinablePred (rnd_pureDelta0_domEq 0 1)
  have hSub : DefinablePred M (fun ρ => ρ 0 ⊆ ρ 1) :=
    b3_pureDelta0_toDefinablePred (PureDelta0.subset 0 1)
  have hC1 : DefinablePred M (fun ρ => fsRndTreeMemRaw M (ρ 0) (ρ 1) (ρ 2) (ρ 3) ∅) :=
    ((DefinablePred.eq_const h0M 0).and
      (hTMDef.reindex (fun | 0 => 1 | 1 => 2 | 2 => 3 | 3 => 4 | _ => 0))).ex.of_iff fun _ _ => by
      simp only [envCons_zero]
      exact ⟨fun ⟨_, _, hz, h⟩ => hz ▸ h, fun h => ⟨∅, h0M, rfl, h⟩⟩
  have hC2 : DefinablePred M (fun ρ =>
      ∀ s ∈ rndBinSeqs.{u}, ∀ m ∈ ZFSet.omega.{u}, (∀ i ∈ m, i ∈ dom s) →
        ∀ q ∈ fsDomain M (aleph2In M), dom q ⊆ ρ 0 → ZFSet.pair q (ρ 3) ∈ ρ 1 →
          fsRndTreeMemRaw M (ρ 0) (ρ 1) (ρ 2) q s →
          ∃ r ∈ rndBinSeqs.{u}, dom r = m ∧ r ⊆ s ∧ fsRndTreeMemRaw M (ρ 0) (ρ 1) (ρ 2) q r) := by
    have hExR := ((DefinablePred.mem_const hB 0).and
      ((hDomEq.reindex (fun | 0 => 0 | _ => 2)).and
        ((hSub.reindex (fun | 0 => 0 | _ => 3)).and
          (hTMDef.reindex (fun | 0 => 4 | 1 => 5 | 2 => 6 | 3 => 1 | _ => 0))))).ex
    have hAllQ := ((hMemDom.reindex (fun | 0 => 0 | _ => 3)).imp
      ((hPairMem.reindex (fun | 0 => 0 | 1 => 6 | _ => 4)).imp
        ((hTMDef.reindex (fun | 0 => 3 | 1 => 4 | 2 => 5 | 3 => 0 | _ => 2)).imp hExR))).all
    have hMSub : DefinablePred M (fun ρ => ∀ i ∈ ρ 0, i ∈ dom (ρ 1)) :=
      b3_pureDelta0_toDefinablePred (PureDelta0.ball 0 (PureDelta0.mem_dom 0 2))
    have hAllM := ((DefinablePred.mem_const hW 0).imp (hMSub.imp hAllQ)).all
    refine ((DefinablePred.mem_const hB 0).imp hAllM).all.of_iff fun _ _ => ?_
    simp only [envCons_zero, envCons_succ]
    constructor
    · intro h s hs m hm hsub q hq hD hqp hqs
      obtain ⟨r, _, hr, hRest⟩ := h s (TransitiveModel.trans hB hs) hs m
        (TransitiveModel.trans hW hm) hm hsub q (TransitiveModel.trans hP2M hq) ⟨hq, hD⟩ hqp hqs
      exact ⟨r, hr, hRest⟩
    · intro h s _ hs m _ hm hsub q _ ⟨hq, hD⟩ hqp hqs
      obtain ⟨r, hr, hRest⟩ := h s hs m hm hsub q hq hD hqp hqs
      exact ⟨r, TransitiveModel.trans hB hr, hr, hRest⟩
  have hC3 : DefinablePred M (fun ρ =>
      ∀ s ∈ rndBinSeqs.{u}, ∀ n ∈ ZFSet.omega.{u}, dom s = n →
        ∀ q ∈ fsDomain M (aleph2In M), dom q ⊆ ρ 0 → ZFSet.pair q (ρ 3) ∈ ρ 1 →
          fsRndTreeMemRaw M (ρ 0) (ρ 1) (ρ 2) q s →
          ∃ u ∈ fsDomain M (aleph2In M), dom u ⊆ ρ 0 ∧ ZFSet.pair u q ∈ ρ 1 ∧
            ∃ t ∈ rndBinSeqs.{u},
              (∀ i ∈ dom t, i ∈ n ∨ i = n) ∧ (∀ i ∈ n, i ∈ dom t) ∧ n ∈ dom t ∧ s ⊆ t ∧
              fsRndTreeMemRaw M (ρ 0) (ρ 1) (ρ 2) u t) := by
    have hExtCond : DefinablePred M (fun ρ =>
        (∀ i ∈ dom (ρ 0), i ∈ ρ 3 ∨ i = ρ 3) ∧ (∀ i ∈ ρ 3, i ∈ dom (ρ 0)) ∧
        ρ 3 ∈ dom (ρ 0) ∧ ρ 4 ⊆ ρ 0) :=
      b3_pureDelta0_toDefinablePred
        ((PureDelta0.ball_dom 0 ((PureDelta0.mem 0 4).or (PureDelta0.eq 0 4))).and
          ((PureDelta0.ball 3 (PureDelta0.mem_dom 0 1)).and
            ((PureDelta0.mem_dom 3 0).and (PureDelta0.subset 4 0))))
    have hExT := ((DefinablePred.mem_const hB 0).and (hExtCond.and
      (hTMDef.reindex (fun | 0 => 5 | 1 => 6 | 2 => 7 | 3 => 1 | _ => 0)))).ex
    have hExU := ((hMemDom.reindex (fun | 0 => 0 | _ => 4)).and
      ((hPairMem.reindex (fun | 0 => 0 | 1 => 1 | _ => 5)).and hExT)).ex
    have hAllQ := ((hMemDom.reindex (fun | 0 => 0 | _ => 3)).imp
      ((hPairMem.reindex (fun | 0 => 0 | 1 => 6 | _ => 4)).imp
        ((hTMDef.reindex (fun | 0 => 3 | 1 => 4 | 2 => 5 | 3 => 0 | _ => 2)).imp hExU))).all
    have hAllN := ((DefinablePred.mem_const hW 0).imp
      ((hDomEq.reindex (fun | 0 => 1 | _ => 0)).imp hAllQ)).all
    refine ((DefinablePred.mem_const hB 0).imp hAllN).all.of_iff fun _ _ => ?_
    simp only [envCons_zero, envCons_succ]
    constructor
    · intro h s hs n hn hdom q hq hD hqp hqs
      obtain ⟨u, _, ⟨huP, huD⟩, huq, t, _, htB, ⟨h1, h2, h3, h4⟩, h5⟩ :=
        h s (TransitiveModel.trans hB hs) hs n (TransitiveModel.trans hW hn) hn hdom q
          (TransitiveModel.trans hP2M hq) ⟨hq, hD⟩ hqp hqs
      exact ⟨u, huP, huD, huq, t, htB, h1, h2, h3, h4, h5⟩
    · intro h s _ hs n _ hn hdom q _ ⟨hq, hD⟩ hqp hqs
      obtain ⟨u, huP, huD, huq, t, htB, h1, h2, h3, h4, h5⟩ := h s hs n hn hdom q hq hD hqp hqs
      exact ⟨u, TransitiveModel.trans hP2M huP, ⟨huP, huD⟩, huq, t,
        TransitiveModel.trans hB htB, htB, ⟨h1, h2, h3, h4⟩, h5⟩
  have hC4 : DefinablePred M (fun ρ =>
      ∀ q ∈ fsDomain M (aleph2In M), dom q ⊆ ρ 0 → ZFSet.pair q (ρ 3) ∈ ρ 1 →
        ∃ r ∈ fsDomain M (aleph2In M), dom r ⊆ ρ 0 ∧ ZFSet.pair r q ∈ ρ 1 ∧
          ∃ k ∈ ZFSet.omega.{u}, ∀ n ∈ ZFSet.omega.{u},
            ∀ w ∈ fsDomain M (aleph2In M), dom w ⊆ ρ 0 → ZFSet.pair w r ∈ ρ 1 →
              ∃ u ∈ fsDomain M (aleph2In M), dom u ⊆ ρ 0 ∧ ZFSet.pair u w ∈ ρ 1 ∧
                ∃ f ∈ fsRndFinInjSet M, fsRndIsLevelInj k n f ∧
                  ∀ pr ∈ f, ∃ s ∈ rndBinSeqs.{u}, ∃ a ∈ ZFSet.omega.{u}, ∃ t ∈ rndBinSeqs.{u},
                    pr = ZFSet.pair s (ZFSet.pair a t) ∧
                    fsRndTreeMemRaw M (ρ 0) (ρ 1) (ρ 2) u t) := by
    have hExF := ((DefinablePred.mem_const hFinM 0).and
      (((definablePred_fsRndIsLevelInj (M := M)).reindex (fun | 0 => 4 | 1 => 3 | _ => 0)).and
        ((definablePred_fsRndInjInTreeRaw (M := M)).reindex
          (fun | 0 => 7 | 1 => 8 | 2 => 9 | 3 => 1 | _ => 0)))).ex
    have hExU := ((hMemDom.reindex (fun | 0 => 0 | _ => 6)).and
      ((hPairMem.reindex (fun | 0 => 0 | 1 => 1 | _ => 7)).and hExF)).ex
    have hAllW := ((hMemDom.reindex (fun | 0 => 0 | _ => 5)).imp
      ((hPairMem.reindex (fun | 0 => 0 | 1 => 3 | _ => 6)).imp hExU)).all
    have hAllN := ((DefinablePred.mem_const hW 0).imp hAllW).all
    have hExK := ((DefinablePred.mem_const hW 0).and hAllN).ex
    have hExR := ((hMemDom.reindex (fun | 0 => 0 | _ => 2)).and
      ((hPairMem.reindex (fun | 0 => 0 | 1 => 1 | _ => 3)).and hExK)).ex
    have hAllQ := ((hMemDom.reindex (fun | 0 => 0 | _ => 1)).imp
      ((hPairMem.reindex (fun | 0 => 0 | 1 => 4 | _ => 2)).imp hExR)).all
    refine hAllQ.of_iff fun _ _ => ?_
    simp only [envCons_zero]
    constructor
    · intro h q hq hD hqp
      obtain ⟨r, _, ⟨hrP, hrD⟩, hrq, k, _, hkW, hN⟩ := h q (TransitiveModel.trans hP2M hq)
        ⟨hq, hD⟩ hqp
      refine ⟨r, hrP, hrD, hrq, k, hkW, fun n hn w hwP hwD hwr => ?_⟩
      obtain ⟨u, _, ⟨huP, huD⟩, huw, f, _, hfF, hInj, hPr⟩ :=
        hN n (TransitiveModel.trans hW hn) hn w (TransitiveModel.trans hP2M hwP) ⟨hwP, hwD⟩ hwr
      exact ⟨u, huP, huD, huw, f, hfF, hInj, hPr⟩
    · intro h q _ ⟨hq, hD⟩ hqp
      obtain ⟨r, hrP, hrD, hrq, k, hkW, hN⟩ := h q hq hD hqp
      refine ⟨r, TransitiveModel.trans hP2M hrP, ⟨hrP, hrD⟩, hrq, k,
        TransitiveModel.trans hW hkW, hkW, fun n _ hn w _ ⟨hwP, hwD⟩ hwr => ?_⟩
      obtain ⟨u, huP, huD, huw, f, hfF, hInj, hPr⟩ := hN n hn w hwP hwD hwr
      exact ⟨u, TransitiveModel.trans hP2M huP, ⟨huP, huD⟩, huw, f,
        TransitiveModel.trans hFinM hfF, hfF, hInj, hPr⟩
  exact hC1.and (hC2.and (hC3.and hC4))

/-- `apply`-free form of `fsRndEffMem` on `(α, leα, e, p, ξ, s)`. -/
def fsRndEffMemRaw (M : Set ZFSet.{u}) [TransitiveModel M]
    (α leα e p ξ s : ZFSet.{u}) : Prop :=
  let P₂ := fsDomain M (aleph2In M)
  ∀ q ∈ P₂, dom q ⊆ α → ZFSet.pair q p ∈ leα →
    ∃ r ∈ P₂, dom r ⊆ α ∧ ZFSet.pair r q ∈ leα ∧
      (ξ = ∅ ∨
       ∃ τ ∈ ran e, ZFSet.pair ξ τ ∈ e ∧
         ((∀ u ∈ P₂, dom u ⊆ α → ZFSet.pair u r ∈ leα → ¬ fsRndTreeGoodRaw M α leα τ u) ∨
          (fsRndTreeGoodRaw M α leα τ r ∧ fsRndTreeMemRaw M α leα τ r s)))

theorem fsRndEffMem_iff_raw {α leα e p ξ s : ZFSet.{u}}
    (hα2 : α ∈ aleph2In M)
    (heFunc : ZFSet.IsFunc (aleph1In M) (fsRndTreeNames M α) e)
    (hξ : ξ ∈ aleph1In M) (hs : s ∈ rndBinSeqs.{u}) :
    fsRndEffMem M α leα e p ξ s ↔ fsRndEffMemRaw M α leα e p ξ s := by
  have hαM := TransitiveModel.trans aleph2In_mem hα2
  have hαSub : α ⊆ aleph2In M := isOrdinal_aleph2In.isTransitive _ hα2
  have hDom := fun x => mem_fsDomain_iff_dom_subset (M := M) hαM aleph2In_mem hαSub (p := x)
  have hτ : apply e ξ ∈ fsRndTreeNames M α := apply_mem_codomain heFunc hξ
  have hApp := pair_apply_mem (isFunction_of_isFunc heFunc) ((dom_eq_of_isFunc heFunc).symm ▸ hξ)
  simp only [fsRndEffMem, fsRndEffMemRaw, hDom, and_imp, and_assoc]
  refine forall_congr' fun q => imp_congr_right fun _ => imp_congr_right fun _ =>
    imp_congr_right fun _ => exists_congr fun r =>
    and_congr_right fun _ => and_congr_right fun _ => and_congr_right fun _ =>
    or_congr_right ?_
  constructor
  · intro h
    refine ⟨apply e ξ, mem_ran.mpr ⟨_, hApp⟩, hApp, ?_⟩
    rcases h with hNo | ⟨hG, hM⟩
    · exact Or.inl fun u huP huD hur =>
        (fsRndTreeGood_iff_raw hα2 hτ).not.mp (hNo u huP huD hur)
    · exact Or.inr ⟨(fsRndTreeGood_iff_raw hα2 hτ).mp hG,
        (fsRndTreeMem_iff_raw hα2 hτ hs).mp hM⟩
  · rintro ⟨τ, _, hξτ, h⟩
    have hEq : τ = apply e ξ := (isFunction_of_isFunc heFunc).2 ξ τ _ hξτ hApp
    subst hEq
    rcases h with hNo | ⟨hG, hM⟩
    · exact Or.inl fun u huP huD hur =>
        (fsRndTreeGood_iff_raw hα2 hτ).not.mpr (hNo u huP huD hur)
    · exact Or.inr ⟨(fsRndTreeGood_iff_raw hα2 hτ).mpr hG,
        (fsRndTreeMem_iff_raw hα2 hτ hs).mpr hM⟩

/-- `DefinablePred` for `fsRndEffMemRaw M (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) (ρ 5)`. -/
theorem definablePred_fsRndEffMemRaw :
    DefinablePred M (fun ρ => fsRndEffMemRaw M (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) (ρ 5)) := by
  have hP2M : fsDomain M (aleph2In M) ∈ M := fsDomain_mem aleph2In_mem
  have h0M : (∅ : ZFSet.{u}) ∈ M := TransitiveModel.empty_mem M
  have hMemDom := definablePred_mem_fsDomain_raw (M := M)
  have hGoodDef := definablePred_fsRndTreeGoodRaw (M := M)
  have hTMDef := definablePred_fsRndTreeMemRaw (M := M)
  have hPairMem : DefinablePred M (fun ρ => ZFSet.pair (ρ 0) (ρ 1) ∈ ρ 2) :=
    b3_pureDelta0_toDefinablePred (PureDelta0.pair_mem 0 1 2)
  have hMemRan : DefinablePred M (fun ρ => ρ 0 ∈ ran (ρ 1)) :=
    b3_pureDelta0_toDefinablePred (PureDelta0.mem_ran 0 1)
  have hAllU := ((hMemDom.reindex (fun | 0 => 0 | _ => 4)).imp
    ((hPairMem.reindex (fun | 0 => 0 | 1 => 2 | _ => 5)).imp
      (hGoodDef.reindex (fun | 0 => 4 | 1 => 5 | 2 => 1 | _ => 0)).not)).all
  have hExTau := ((hMemRan.reindex (fun | 0 => 0 | _ => 5)).and
    ((hPairMem.reindex (fun | 0 => 7 | 1 => 0 | _ => 5)).and
      (hAllU.or ((hGoodDef.reindex (fun | 0 => 3 | 1 => 4 | 2 => 0 | _ => 1)).and
        (hTMDef.reindex (fun | 0 => 3 | 1 => 4 | 2 => 0 | 3 => 1 | _ => 8)))))).ex
  have hExR := ((hMemDom.reindex (fun | 0 => 0 | _ => 2)).and
    ((hPairMem.reindex (fun | 0 => 0 | 1 => 1 | _ => 3)).and
      ((DefinablePred.eq_const h0M 6).or hExTau))).ex
  have hAllQ := ((hMemDom.reindex (fun | 0 => 0 | _ => 1)).imp
    ((hPairMem.reindex (fun | 0 => 0 | 1 => 4 | _ => 2)).imp hExR)).all
  refine hAllQ.of_iff fun ρ hρ => ?_
  simp only [envCons_succ]
  constructor
  · intro h q hq hD hqp
    obtain ⟨r, _, ⟨hrP, hrD⟩, hrq, hDisj⟩ := h q (TransitiveModel.trans hP2M hq) ⟨hq, hD⟩ hqp
    exact ⟨r, hrP, hrD, hrq, hDisj.imp_right fun ⟨τ, _, hτR, hξτ, hCases⟩ =>
      ⟨τ, hτR, hξτ, hCases.imp_left fun hNo u huP huD hur =>
        hNo u (TransitiveModel.trans hP2M huP) ⟨huP, huD⟩ hur⟩⟩
  · intro h q _ ⟨hq, hD⟩ hqp
    obtain ⟨r, hrP, hrD, hrq, hDisj⟩ := h q hq hD hqp
    exact ⟨r, TransitiveModel.trans hP2M hrP, ⟨hrP, hrD⟩, hrq,
      hDisj.imp_right fun ⟨τ, hτR, hξτ, hCases⟩ =>
      ⟨τ, TransitiveModel.trans (ran_mem (hρ 2)) hτR, hτR, hξτ,
        hCases.imp_left fun hNo u _ ⟨huP, huD⟩ hur => hNo u huP huD hur⟩⟩

/-- `apply`-free form of `fsRndEffSub` on `(α, leα, e, p, ξ, η)`. -/
def fsRndEffSubRaw (M : Set ZFSet.{u}) [TransitiveModel M]
    (α leα e p ξ η : ZFSet.{u}) : Prop :=
  ∀ s ∈ rndBinSeqs.{u}, ∀ q ∈ fsDomain M (aleph2In M), dom q ⊆ α → ZFSet.pair q p ∈ leα →
    fsRndEffMemRaw M α leα e q ξ s → fsRndEffMemRaw M α leα e q η s

theorem fsRndEffSub_iff_raw {α leα e p ξ η : ZFSet.{u}}
    (hα2 : α ∈ aleph2In M)
    (heFunc : ZFSet.IsFunc (aleph1In M) (fsRndTreeNames M α) e)
    (hξ : ξ ∈ aleph1In M) (hη : η ∈ aleph1In M) :
    fsRndEffSub M α leα e p ξ η ↔ fsRndEffSubRaw M α leα e p ξ η := by
  have hαM := TransitiveModel.trans aleph2In_mem hα2
  have hαSub : α ⊆ aleph2In M := isOrdinal_aleph2In.isTransitive _ hα2
  have hDom := fun x => mem_fsDomain_iff_dom_subset (M := M) hαM aleph2In_mem hαSub (p := x)
  simp only [fsRndEffSub, fsRndEffSubRaw, hDom, and_imp]
  exact forall_congr' fun s => imp_congr_right fun hs => forall_congr' fun q =>
    imp_congr_right fun _ => imp_congr_right fun _ => imp_congr_right fun _ =>
    imp_congr (fsRndEffMem_iff_raw hα2 heFunc hξ hs) (fsRndEffMem_iff_raw hα2 heFunc hη hs)

/-- `DefinablePred` for `fsRndEffSubRaw M (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) (ρ 5)`. -/
theorem definablePred_fsRndEffSubRaw :
    DefinablePred M (fun ρ => fsRndEffSubRaw M (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) (ρ 5)) := by
  have hB : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  have hP2M : fsDomain M (aleph2In M) ∈ M := fsDomain_mem aleph2In_mem
  have hMemDom := definablePred_mem_fsDomain_raw (M := M)
  have hEffDef := definablePred_fsRndEffMemRaw (M := M)
  have hPairMem : DefinablePred M (fun ρ => ZFSet.pair (ρ 0) (ρ 1) ∈ ρ 2) :=
    b3_pureDelta0_toDefinablePred (PureDelta0.pair_mem 0 1 2)
  have hAllQ := ((hMemDom.reindex (fun | 0 => 0 | _ => 2)).imp
    ((hPairMem.reindex (fun | 0 => 0 | 1 => 5 | _ => 3)).imp
      ((hEffDef.reindex (fun | 0 => 2 | 1 => 3 | 2 => 4 | 3 => 0 | 4 => 6 | _ => 1)).imp
       (hEffDef.reindex (fun | 0 => 2 | 1 => 3 | 2 => 4 | 3 => 0 | 4 => 7 | _ => 1))))).all
  refine ((DefinablePred.mem_const hB 0).imp hAllQ).all.of_iff fun _ _ => ?_
  simp only [envCons_zero]
  exact ⟨fun h s hs q hq hD hqp h1 =>
      h s (TransitiveModel.trans hB hs) hs q (TransitiveModel.trans hP2M hq) ⟨hq, hD⟩ hqp h1,
    fun h s _ hs q _ ⟨hq, hD⟩ hqp h1 => h s hs q hq hD hqp h1⟩

/-! ## Section 3: Semantic Equivalences -/

theorem fsRndTreeMem_mono {Pα leα τ p q s : ZFSet.{u}}
    (hTrans : ∀ a b c, ZFSet.pair a b ∈ leα → ZFSet.pair b c ∈ leα → ZFSet.pair a c ∈ leα)
    (hqp : ZFSet.pair q p ∈ leα) (h : fsRndTreeMem Pα leα τ p s) :
    fsRndTreeMem Pα leα τ q s :=
  fun u hu huq => h u hu (hTrans u q p huq hqp)

theorem fsRndTreeGood_mono {α leα τ p q : ZFSet.{u}}
    (hTrans : ∀ a b c, ZFSet.pair a b ∈ leα → ZFSet.pair b c ∈ leα → ZFSet.pair a c ∈ leα)
    (hqp : ZFSet.pair q p ∈ leα) (h : fsRndTreeGood M α leα τ p) :
    fsRndTreeGood M α leα τ q :=
  ⟨fsRndTreeMem_mono hTrans hqp h.1,
   fun s hs m hm hsub u hu huq => h.2.1 s hs m hm hsub u hu (hTrans u q p huq hqp),
   fun s hs n hn hdom u hu huq => h.2.2.1 s hs n hn hdom u hu (hTrans u q p huq hqp),
   fun u hu huq => h.2.2.2 u hu (hTrans u q p huq hqp)⟩

/-- Semantic equivalence for `fsRndTreeMem`. -/
theorem fsRndTreeMem_iff_forall_generic (M : CTM.{u}) {book α τ p s : ZFSet.{u}}
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
    (hα : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier))
    (hτ : τ ∈ fsRndTreeNames M.carrier α)
    (hp : p ∈ fsDomain M.carrier α) (hs : s ∈ rndBinSeqs.{u}) :
    let Pα := fsIterPoset M.carrier book hBookM hBookFunc α hα
    fsRndTreeMem (fsDomain M.carrier α) (fsIterLe M.carrier book α) τ p s ↔
      ∀ K : Set ZFSet.{u}, IsGeneric Pα K → p ∈ K →
        s ∈ fsRndEvalTree τ (genericSet Pα K) := by
  let Pα := fsIterPoset M.carrier book hBookM hBookFunc α hα
  have hαM : α ∈ M.carrier := by
    rcases ZFSet.mem_insert_iff.mp hα with rfl | h
    · exact aleph2In_mem
    · exact TransitiveModel.trans aleph2In_mem h
  have hτFn := ((TransitiveModel.mem_funsIn rndBinSeqs_mem
    (cntSubsetsIn_mem (fsDomain_mem hαM))).mp hτ).2
  have hSM : apply τ s ∈ M.carrier :=
    TransitiveModel.trans (cntSubsetsIn_mem (fsDomain_mem hαM)) (apply_mem_codomain hτFn hs)
  constructor
  · intro hMem K hK hpK
    let D := ZFSet.sep (fun r =>
        (∃ t ∈ apply τ s, t ∈ Pα.P ∧ ZFSet.pair r t ∈ Pα.le) ∨
        (∀ u ∈ Pα.P, ¬ (ZFSet.pair u r ∈ Pα.le ∧ ZFSet.pair u p ∈ Pα.le))) Pα.P
    have hDM : D ∈ M.carrier := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          (∃ t ∈ ρ 1, t ∈ ρ 2 ∧ ZFSet.pair (ρ 0) t ∈ ρ 3) ∨
          (∀ u ∈ ρ 2, ¬ (ZFSet.pair u (ρ 0) ∈ ρ 3 ∧ ZFSet.pair u (ρ 4) ∈ ρ 3))) :=
        (PureDelta0.bex 1 ((PureDelta0.mem 0 3).and (PureDelta0.pair_mem 1 0 4))).or
          (PureDelta0.ball 2 (((PureDelta0.pair_mem 0 1 4).and
            (PureDelta0.pair_mem 0 5 4)).not))
      have hD1 := hRaw.toDefinable1 (M := M.carrier) [apply τ s, Pα.P, Pα.le, p] (by
        simp [hSM, Pα.P_mem, Pα.le_mem, TransitiveModel.trans Pα.P_mem hp])
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
          List.getD_cons_succ]) Pα.P_mem
    have hDDense : Pα.IsDense D := by
      intro w hw
      by_cases hComp : ∃ u ∈ Pα.P, ZFSet.pair u w ∈ Pα.le ∧ ZFSet.pair u p ∈ Pα.le
      · obtain ⟨u, huP, huw, hup⟩ := hComp
        obtain ⟨r, hrP, hru, t, htS, htP, hrt⟩ := hMem u huP hup
        exact ⟨r, ZFSet.mem_sep.mpr ⟨hrP, Or.inl ⟨t, htS, htP, hrt⟩⟩, Pα.le_trans hru huw⟩
      · exact ⟨w, ZFSet.mem_sep.mpr ⟨hw, Or.inr fun u hu ⟨h1, h2⟩ => hComp ⟨u, hu, h1, h2⟩⟩,
          Pα.le_refl w hw⟩
    obtain ⟨r, hrK, hrD⟩ := hK.meets_dense D hDM hDDense
    rcases (ZFSet.mem_sep.mp hrD).2 with ⟨t, htS, htP, hrt⟩ | hInc
    · exact mem_fsRndEvalTree.mpr ⟨hs, t, htS,
        (mem_genericSet hK.toIsFilter.subset).mpr (hK.toIsFilter.upward hrK htP hrt)⟩
    · obtain ⟨u, huK, hur, hup⟩ := hK.toIsFilter.directed hrK hpK
      exact (hInc u (hK.toIsFilter.subset huK) ⟨hur, hup⟩).elim
  · intro hAll q hqP hqp
    obtain ⟨K, hK, hqK⟩ := exists_generic M Pα hqP
    have hpK := hK.toIsFilter.upward hqK hp hqp
    obtain ⟨_, t, htS, htG⟩ := mem_fsRndEvalTree.mp (hAll K hK hpK)
    have htK := (mem_genericSet hK.toIsFilter.subset).mp htG
    obtain ⟨r, hrK, hrq, hrt⟩ := hK.toIsFilter.directed hqK htK
    exact ⟨r, hK.toIsFilter.subset hrK, hrq, t, htS, hK.toIsFilter.subset htK, hrt⟩

/-- Helper: `0 < rndMeas T` in `N ⊇ M` is witnessed by finite level injections in
`fsRndFinInjSet M`. -/
private theorem fsRnd_posMeas_iff_finInj {N : Set ZFSet.{u}} [TransitiveModel N]
    (hSub : M ⊆ N) {T : ZFSet.{u}} (hTN : T ∈ N) (hTSub : T ⊆ rndBinSeqs.{u}) :
    0 < rndMeas T ↔
      ∃ k ∈ ZFSet.omega.{u}, ∀ n ∈ ZFSet.omega.{u},
        ∃ f ∈ fsRndFinInjSet M, fsRndIsLevelInj k n f ∧
          ∀ pr ∈ f, ∃ s ∈ rndBinSeqs.{u}, ∃ a ∈ ZFSet.omega.{u}, ∃ t ∈ rndBinSeqs.{u},
            pr = ZFSet.pair s (ZFSet.pair a t) ∧ t ∈ T := by
  have hProdM : ZFSet.prod rndBinSeqs.{u} (ZFSet.prod ZFSet.omega.{u} rndBinSeqs.{u}) ∈ M :=
    TransitiveModel.prod_mem rndBinSeqs_mem
      (TransitiveModel.prod_mem TransitiveModel.omega_mem rndBinSeqs_mem)
  rw [rnd_posMeas_iff_delta0 (M := N) hTN hTSub]
  constructor
  · rintro ⟨k, hk, hAll⟩
    refine ⟨k, hk, fun n hn => ?_⟩
    obtain ⟨f, hfPow, h1, h2, h3, h4⟩ := hAll n hn
    obtain ⟨_, hfSub⟩ := (TransitiveModel.mem_powersetIn (hSub hProdM)).mp hfPow
    obtain ⟨nv, rfl⟩ := mem_omega_iff.mp hn
    let g : (Fin nv → Bool) → ZFSet.{u} := fun v =>
      let s := rndOfFinBool.{u} v
      let hsL := rndOfFinBool_mem_rndLevel v
      ZFSet.pair s (h2 s (ZFSet.mem_sep.mp hsL).1 (ZFSet.mem_sep.mp hsL).2).choose
    have hgIn : ∀ v : Fin nv → Bool, g v ∈ f := fun v =>
      (h2 (rndOfFinBool.{u} v) (ZFSet.mem_sep.mp (rndOfFinBool_mem_rndLevel v)).1
        (ZFSet.mem_sep.mp (rndOfFinBool_mem_rndLevel v)).2).choose_spec.2
    have hfEq : ∀ pr, pr ∈ f ↔ ∃ v ∈ (Finset.univ : Finset (Fin nv → Bool)), g v = pr := by
      intro pr; constructor
      · intro hpr
        obtain ⟨s, hsB, y, hyW, rfl, hdom, _⟩ := h1 pr hpr
        obtain ⟨v, rfl⟩ := exists_rndOfFinBool ((mem_rndLevel (zfNat_mem_omega nv)).mp
          (ZFSet.mem_sep.mpr ⟨hsB, hdom⟩))
        have hch := (h2 (rndOfFinBool.{u} v) hsB hdom).choose_spec
        have hyEq := h3 _ hsB _ hch.1 y hyW hch.2 hpr
        exact ⟨v, Finset.mem_univ v, by simp only [g, hyEq]⟩
      · rintro ⟨v, _, rfl⟩; exact hgIn v
    have hfFin : f ∈ fsRndFinInjSet M :=
      finset_image_mem_b3FinSubsetsIn hProdM Finset.univ g (fun v _ => hfSub (hgIn v)) hfEq
    refine ⟨f, hfFin, ⟨fun pr hpr => ?_, h2, h3, h4⟩, fun pr hpr => ?_⟩
    · obtain ⟨s, hs, y, hy, hprEq, hdom, a, ha, t, htT, hyEq, hak, hdomT⟩ := h1 pr hpr
      exact ⟨s, hs, y, hy, hprEq, hdom, a, ha, t, hTSub htT, hyEq, hak, hdomT⟩
    · obtain ⟨s, hs, y, _, hprEq, _, a, ha, t, htT, hyEq, _, _⟩ := h1 pr hpr
      exact ⟨s, hs, a, ha, t, hTSub htT, hprEq.trans (congrArg (ZFSet.pair s) hyEq), htT⟩
  · rintro ⟨k, hk, hAll⟩
    refine ⟨k, hk, fun n hn => ?_⟩
    obtain ⟨f, hfF, hInj, hIn⟩ := hAll n hn
    obtain ⟨hfM, hfSub, _⟩ := (mem_b3FinSubsetsIn hProdM).mp hfF
    refine ⟨f, (TransitiveModel.mem_powersetIn (hSub hProdM)).mpr ⟨hSub hfM, hfSub⟩,
      fun pr hpr => ?_, hInj.2.1, hInj.2.2.1, hInj.2.2.2⟩
    obtain ⟨s, hs, y, hy, hprEq, hdomS, a, ha, t, _, hyEq, hak, hdomT⟩ := hInj.1 pr hpr
    obtain ⟨s', _, a', _, t', _, hprEq', htT⟩ := hIn pr hpr
    have htEq : t' = t := by
      have := hprEq'.symm.trans (hprEq.trans (congrArg (ZFSet.pair s) hyEq))
      exact (ZFSet.pair_inj.mp (ZFSet.pair_inj.mp this).2).2
    exact ⟨s, hs, y, hy, hprEq, hdomS, a, ha, t, htEq ▸ htT, hyEq, hak, hdomT⟩

/-- Helper: given a finite witness `f ∈ fsRndFinInjSet M` whose range lies in `fsRndEvalTree τ G`,
some condition `u ∈ G` below `w` satisfies `fsRndInjInTree Pα leα τ u f`. -/
private theorem exists_cond_forcing_injInTree (M : CTM.{u}) {book α τ w f : ZFSet.{u}}
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
    (hα : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier))
    {K : Set ZFSet.{u}} (hK : IsGeneric (fsIterPoset M.carrier book hBookM hBookFunc α hα) K)
    (hwK : w ∈ K) (hf : f ∈ fsRndFinInjSet M.carrier)
    (hIn : ∀ pr ∈ f, ∃ s ∈ rndBinSeqs.{u}, ∃ a ∈ ZFSet.omega.{u}, ∃ t ∈ rndBinSeqs.{u},
      pr = ZFSet.pair s (ZFSet.pair a t) ∧
        t ∈ fsRndEvalTree τ (genericSet (fsIterPoset M.carrier book hBookM hBookFunc α hα) K)) :
    let Pα := fsIterPoset M.carrier book hBookM hBookFunc α hα
    ∃ u ∈ K, ZFSet.pair u w ∈ Pα.le ∧
      fsRndInjInTree (fsDomain M.carrier α) (fsIterLe M.carrier book α) τ u f := by
  let Pα := fsIterPoset M.carrier book hBookM hBookFunc α hα
  have hFin : IsFiniteIn M.carrier f :=
    ((mem_b3FinSubsetsIn (TransitiveModel.prod_mem rndBinSeqs_mem
      (TransitiveModel.prod_mem TransitiveModel.omega_mem rndBinSeqs_mem))).mp hf).2.2
  obtain ⟨m, bij, _, hBij⟩ := hFin
  have hAux : ∀ k : ℕ, ∀ g : ZFSet.{u}, g ⊆ f →
      (∃ b : ZFSet.{u}, IsBijection (zfNat.{u} k) g b) →
      ∃ u ∈ K, ZFSet.pair u w ∈ Pα.le ∧
        fsRndInjInTree (fsDomain M.carrier α) (fsIterLe M.carrier book α) τ u g := by
    intro k
    induction k with
    | zero =>
      intro g _ ⟨b, hb⟩
      refine ⟨w, hwK, Pα.le_refl w (hK.toIsFilter.subset hwK), fun pr hpr => ?_⟩
      obtain ⟨i, hi0, _⟩ := hb.2.2 pr hpr
      exact (ZFSet.notMem_empty i hi0).elim
    | succ k ih =>
      intro g hgf ⟨b, hb⟩
      have hkMem : zfNat.{u} k ∈ zfNat.{u} (k + 1) := ZFSet.mem_insert _ _
      obtain ⟨pr₀, hkpr₀, _⟩ := hb.1.1.2 (zfNat k) hkMem
      have hpr₀g : pr₀ ∈ g := (ZFSet.pair_mem_prod.mp (hb.1.1.1 hkpr₀)).2
      let g' := g \ {pr₀}
      have hg'f : g' ⊆ f := fun z hz => hgf (ZFSet.mem_sdiff.mp hz).1
      let b' := restrict b (zfNat.{u} k)
      have hb'Func : ZFSet.IsFunc (zfNat.{u} k) g' b' := by
        refine ⟨fun pr hpr => ?_, fun i hi => ?_⟩
        · obtain ⟨hprB, i, hi, x, rfl⟩ := mem_restrict.mp hpr
          have hxG := (ZFSet.pair_mem_prod.mp (hb.1.1.1 hprB)).2
          refine ZFSet.pair_mem_prod.mpr ⟨hi, ZFSet.mem_sdiff.mpr ⟨hxG, fun hx0 => ?_⟩⟩
          have heq := hb.1.2 i (ZFSet.mem_insert_of_mem _ hi) (zfNat k) hkMem pr₀ hpr₀g
            (ZFSet.mem_singleton.mp hx0 ▸ hprB) hkpr₀
          exact ZFSet.mem_irrefl (zfNat k) (heq ▸ hi)
        · obtain ⟨x, hix, hxu⟩ := hb.1.1.2 i (ZFSet.mem_insert_of_mem _ hi)
          exact ⟨x, mem_restrict.mpr ⟨hix, i, hi, x, rfl⟩,
            fun x' hx' => hxu x' (mem_restrict.mp hx').1⟩
      have hb' : IsBijection (zfNat.{u} k) g' b' := by
        refine ⟨⟨hb'Func, fun i₁ hi₁ i₂ hi₂ x _ h1 h2 =>
            hb.1.2 i₁ (ZFSet.mem_insert_of_mem _ hi₁) i₂ (ZFSet.mem_insert_of_mem _ hi₂)
              x (ZFSet.pair_mem_prod.mp (hb.1.1.1 (mem_restrict.mp h1).1)).2
              (mem_restrict.mp h1).1 (mem_restrict.mp h2).1⟩,
          ⟨hb'Func, fun x hx => ?_⟩⟩
        obtain ⟨hxG, hxne⟩ := ZFSet.mem_sdiff.mp hx
        obtain ⟨i, hi, hix⟩ := hb.2.2 x hxG
        rcases ZFSet.mem_insert_iff.mp hi with rfl | hik
        · exact (hxne (ZFSet.mem_singleton.mpr
            ((isFunction_of_isFunc hb.1.1).2 (zfNat k) x pr₀ hix hkpr₀))).elim
        · exact ⟨i, hik, mem_restrict.mpr ⟨hix, i, hik, x, rfl⟩⟩
      obtain ⟨u₁, hu₁K, hu₁w, hu₁In⟩ := ih g' hg'f ⟨b', hb'⟩
      obtain ⟨s₀, hs₀, a₀, ha₀, t₀, ht₀, hpr₀Eq, ht₀In⟩ := hIn pr₀ (hgf hpr₀g)
      obtain ⟨_, c₀, hc₀τ, hc₀G⟩ := mem_fsRndEvalTree.mp ht₀In
      have hc₀K := (mem_genericSet hK.toIsFilter.subset).mp hc₀G
      obtain ⟨u, huK, huu₁, huc₀⟩ := hK.toIsFilter.directed hu₁K hc₀K
      refine ⟨u, huK, Pα.le_trans huu₁ hu₁w, fun pr hpr => ?_⟩
      by_cases hEq : pr = pr₀
      · subst hEq
        refine ⟨s₀, hs₀, a₀, ha₀, t₀, ht₀, hpr₀Eq, fun q hq hqu =>
          ⟨q, hq, Pα.le_refl q hq, c₀, hc₀τ, hK.toIsFilter.subset hc₀K, Pα.le_trans hqu huc₀⟩⟩
      · obtain ⟨s, hs, a, ha, t, ht, rfl, hMem⟩ := hu₁In pr
          (ZFSet.mem_sdiff.mpr ⟨hpr, fun h => hEq (ZFSet.mem_singleton.mp h)⟩)
        exact ⟨s, hs, a, ha, t, ht, rfl,
          fsRndTreeMem_mono (fun _ _ _ h1 h2 => Pα.le_trans h1 h2) huu₁ hMem⟩
  exact hAux m f (fun _ h => h) ⟨bij, hBij⟩

/-- Helper 1: if `fsRndEvalTree τ K` is prefix-closed in `M[K]`, some `u ∈ K` forces clause 2. -/
private theorem exists_cond_forcing_pref (M : CTM.{u}) {book α τ : ZFSet.{u}}
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
    (hα2 : α ∈ aleph2In M.carrier) (hτ : τ ∈ fsRndTreeNames M.carrier α)
    {K : Set ZFSet.{u}}
    (hK : IsGeneric (fsIterPoset M.carrier book hBookM hBookFunc α
      (ZFSet.mem_insert_of_mem _ hα2)) K)
    (hPref : ∀ s ∈ fsRndEvalTree τ (genericSet (fsIterPoset M.carrier book hBookM hBookFunc α
      (ZFSet.mem_insert_of_mem _ hα2)) K), ∀ m ∈ ZFSet.omega.{u},
      (∀ i ∈ m, i ∈ dom s) → restrict s m ∈ fsRndEvalTree τ (genericSet
        (fsIterPoset M.carrier book hBookM hBookFunc α (ZFSet.mem_insert_of_mem _ hα2)) K)) :
    let hαIns : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
      ZFSet.mem_insert_of_mem _ hα2
    let Pα := fsIterPoset M.carrier book hBookM hBookFunc α hαIns
    ∃ u ∈ K, ∀ s ∈ rndBinSeqs.{u}, ∀ m ∈ ZFSet.omega.{u}, (∀ i ∈ m, i ∈ dom s) →
      ∀ q ∈ Pα.P, ZFSet.pair q u ∈ Pα.le → fsRndTreeMem Pα.P Pα.le τ q s →
        ∃ r ∈ rndBinSeqs.{u}, dom r = m ∧ r ⊆ s ∧ fsRndTreeMem Pα.P Pα.le τ q r := by
  let hαIns : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
    ZFSet.mem_insert_of_mem _ hα2
  let Pα := fsIterPoset M.carrier book hBookM hBookFunc α hαIns
  have hαM : α ∈ M.carrier := TransitiveModel.trans aleph2In_mem hα2
  have hτM : τ ∈ M.carrier := TransitiveModel.trans (fsRndTreeNames_mem hαM) hτ
  have hW : ZFSet.omega.{u} ∈ M.carrier := TransitiveModel.omega_mem
  have hB : rndBinSeqs.{u} ∈ M.carrier := rndBinSeqs_mem
  let E := ZFSet.sep (fun u =>
      (∀ s ∈ rndBinSeqs.{u}, ∀ m ∈ ZFSet.omega.{u}, (∀ i ∈ m, i ∈ dom s) →
        ∀ q ∈ Pα.P, ZFSet.pair q u ∈ Pα.le → fsRndTreeMem Pα.P Pα.le τ q s →
          ∃ r ∈ rndBinSeqs.{u}, dom r = m ∧ r ⊆ s ∧ fsRndTreeMem Pα.P Pα.le τ q r) ∨
      (∃ s ∈ rndBinSeqs.{u}, ∃ m ∈ ZFSet.omega.{u}, (∀ i ∈ m, i ∈ dom s) ∧
        fsRndTreeMem Pα.P Pα.le τ u s ∧
        ∀ r ∈ rndBinSeqs.{u}, dom r = m → r ⊆ s →
          ∀ v ∈ Pα.P, ZFSet.pair v u ∈ Pα.le → ¬ fsRndTreeMem Pα.P Pα.le τ v r)) Pα.P
  have hEM : E ∈ M.carrier := by
    have hPairMem : DefinablePred M.carrier (fun ρ => ZFSet.pair (ρ 0) (ρ 1) ∈ Pα.le) :=
      definablePred_pair_mem_const Pα.le_mem
    have hTMFixed : DefinablePred M.carrier (fun ρ =>
        fsRndTreeMemRaw M.carrier α Pα.le τ (ρ 0) (ρ 1)) :=
      ((((definablePred_fsRndTreeMemRaw (M := M.carrier)).spec hαM).spec Pα.le_mem).spec hτM)
        |>.of_iff fun _ _ => by simp only [envCons_zero, envCons_succ]
    have hDomEq : DefinablePred M.carrier (fun ρ => dom (ρ 0) = ρ 1) :=
      b3_pureDelta0_toDefinablePred (rnd_pureDelta0_domEq 0 1)
    have hSub : DefinablePred M.carrier (fun ρ => ρ 0 ⊆ ρ 1) :=
      b3_pureDelta0_toDefinablePred (PureDelta0.subset 0 1)
    have hMSub : DefinablePred M.carrier (fun ρ => ∀ i ∈ ρ 0, i ∈ dom (ρ 1)) :=
      b3_pureDelta0_toDefinablePred (PureDelta0.ball 0 (PureDelta0.mem_dom 0 2))
    have hExR := ((DefinablePred.mem_const hB 0).and
      ((hDomEq.reindex (fun | 0 => 0 | _ => 2)).and
        ((hSub.reindex (fun | 0 => 0 | _ => 3)).and
          (hTMFixed.reindex (fun | 0 => 1 | _ => 0))))).ex
    have hAllQ := ((DefinablePred.mem_const Pα.P_mem 0).imp
      ((hPairMem.reindex (fun | 0 => 0 | _ => 3)).imp
        ((hTMFixed.reindex (fun | 0 => 0 | _ => 2)).imp hExR))).all
    have hLeft := ((DefinablePred.mem_const hB 0).imp
      ((DefinablePred.mem_const hW 0).imp (hMSub.imp hAllQ)).all).all
    have hAllV := ((DefinablePred.mem_const Pα.P_mem 0).imp
      ((hPairMem.reindex (fun | 0 => 0 | _ => 4)).imp
        (hTMFixed.reindex (fun | 0 => 0 | _ => 1)).not)).all
    have hAllR := ((DefinablePred.mem_const hB 0).imp
      ((hDomEq.reindex (fun | 0 => 0 | _ => 1)).imp
        ((hSub.reindex (fun | 0 => 0 | _ => 2)).imp hAllV))).all
    have hRight := ((DefinablePred.mem_const hB 0).and
      ((DefinablePred.mem_const hW 0).and
        (hMSub.and ((hTMFixed.reindex (fun | 0 => 2 | _ => 1)).and hAllR))).ex).ex
    refine TransitiveModel.sep_mem_of_definable ((hLeft.or hRight).of_iff fun _ _ => ?_) Pα.P_mem
    simp only [envCons_zero, envCons_succ]
    refine or_congr ?_ ?_
    · constructor
      · intro h s hs m hm hsub q hq hqu hqs
        obtain ⟨r, _, hr, h1, h2, h3⟩ := h s (TransitiveModel.trans hB hs) hs m
          (TransitiveModel.trans hW hm) hm hsub q (TransitiveModel.trans Pα.P_mem hq) hq hqu
          ((fsRndTreeMem_iff_raw hα2 hτ hs).mp hqs)
        exact ⟨r, hr, h1, h2, (fsRndTreeMem_iff_raw hα2 hτ hr).mpr h3⟩
      · intro h s _ hs m _ hm hsub q _ hq hqu hqs
        obtain ⟨r, hr, h1, h2, h3⟩ := h s hs m hm hsub q hq hqu
          ((fsRndTreeMem_iff_raw hα2 hτ hs).mpr hqs)
        exact ⟨r, TransitiveModel.trans hB hr, hr, h1, h2, (fsRndTreeMem_iff_raw hα2 hτ hr).mp h3⟩
    · exact exists_congr fun s => ⟨fun ⟨_, hs, m, _, hm, hsub, hms, hAll⟩ =>
          ⟨hs, m, hm, hsub, (fsRndTreeMem_iff_raw hα2 hτ hs).mpr hms,
            fun r hr h1 h2 v hv hvu hvr =>
            hAll r (TransitiveModel.trans hB hr) hr h1 h2 v (TransitiveModel.trans Pα.P_mem hv) hv
              hvu ((fsRndTreeMem_iff_raw hα2 hτ hr).mp hvr)⟩,
        fun ⟨hs, m, hm, hsub, hms, hAll⟩ =>
          ⟨TransitiveModel.trans hB hs, hs, m, TransitiveModel.trans hW hm, hm, hsub,
            (fsRndTreeMem_iff_raw hα2 hτ hs).mp hms, fun r _ hr h1 h2 v _ hv hvu hvr =>
            hAll r hr h1 h2 v hv hvu ((fsRndTreeMem_iff_raw hα2 hτ hr).mpr hvr)⟩⟩
  have hEDense : Pα.IsDense E := by
    intro w hw
    by_cases h : ∀ s ∈ rndBinSeqs.{u}, ∀ m ∈ ZFSet.omega.{u}, (∀ i ∈ m, i ∈ dom s) →
        ∀ q ∈ Pα.P, ZFSet.pair q w ∈ Pα.le → fsRndTreeMem Pα.P Pα.le τ q s →
          ∃ r ∈ rndBinSeqs.{u}, dom r = m ∧ r ⊆ s ∧ fsRndTreeMem Pα.P Pα.le τ q r
    · exact ⟨w, ZFSet.mem_sep.mpr ⟨hw, Or.inl h⟩, Pα.le_refl w hw⟩
    · push Not at h
      obtain ⟨s, hs, m, hm, hsub, q, hq, hqw, hqs, hNo⟩ := h
      have hrB : restrict s m ∈ rndBinSeqs.{u} := rndBinSeqs_isPrunedTree.1.2 s hs m hm hsub
      have hdomR : dom (restrict s m) = m := by
        ext x; simp only [mem_dom, mem_restrict]; constructor
        · rintro ⟨_, _, x', hx', _, hE⟩; exact (ZFSet.pair_inj.mp hE).1 ▸ hx'
        · intro hx; obtain ⟨y, hxy⟩ := mem_dom.mp (hsub x hx); exact ⟨y, hxy, x, hx, y, rfl⟩
      have hNotMem := hNo (restrict s m) hrB hdomR (fun pr hpr => (mem_restrict.mp hpr).1)
      unfold fsRndTreeMem at hNotMem; push Not at hNotMem
      obtain ⟨q', hq'P, hq'q, hNoR⟩ := hNotMem
      refine ⟨q', ZFSet.mem_sep.mpr ⟨hq'P, Or.inr ⟨s, hs, m, hm, hsub,
        fsRndTreeMem_mono (fun _ _ _ h1 h2 => Pα.le_trans h1 h2) hq'q hqs,
        fun r hr hdom hsub' v hv hvq' hvr => ?_⟩⟩, Pα.le_trans hq'q hqw⟩
      have hrEq : r = restrict s m := by
        obtain ⟨_, _, hsF⟩ := mem_finSeqs.mp hs
        obtain ⟨_, _, hrF⟩ := mem_finSeqs.mp hr
        ext pr; simp only [mem_restrict]; constructor
        · intro hpr
          obtain ⟨x, hx, y, _, rfl⟩ := ZFSet.mem_prod.mp (hrF.1 hpr)
          exact ⟨hsub' hpr, x, hdom ▸ dom_eq_of_isFunc hrF ▸ hx, y, rfl⟩
        · rintro ⟨hprS, x, hx, y, rfl⟩
          obtain ⟨y', hxy'⟩ := mem_dom.mp (hdom.symm ▸ hx)
          have hxy'S := hsub' hxy'
          have hyEq : y = y' := (isFunction_of_isFunc hsF).2 x y y' hprS hxy'S
          exact hyEq ▸ hxy'
      obtain ⟨v', hv'P, hv'v, t, htτ, htP, hv't⟩ := hvr v hv (Pα.le_refl v hv)
      exact hNoR v' hv'P (Pα.le_trans hv'v hvq') t (hrEq ▸ htτ) htP hv't
  obtain ⟨u, huK, huE⟩ := hK.meets_dense E hEM hEDense
  rcases (ZFSet.mem_sep.mp huE).2 with hGood | ⟨s, hs, m, hm, hsub, hus, hNo⟩
  · exact ⟨u, huK, hGood⟩
  · exfalso
    have hsT := (fsRndTreeMem_iff_forall_generic M hBookM hBookFunc hαIns hτ
      (hK.toIsFilter.subset huK) hs).mp hus K hK huK
    have hrT := hPref s hsT m hm hsub
    have hrB := rndBinSeqs_isPrunedTree.1.2 s hs m hm hsub
    have hdomR : dom (restrict s m) = m := by
      ext x; simp only [mem_dom, mem_restrict]; constructor
      · rintro ⟨_, _, x', hx', _, hE⟩; exact (ZFSet.pair_inj.mp hE).1 ▸ hx'
      · intro hx; obtain ⟨y, hxy⟩ := mem_dom.mp (hsub x hx); exact ⟨y, hxy, x, hx, y, rfl⟩
    obtain ⟨_, c, hcτ, hcG⟩ := mem_fsRndEvalTree.mp hrT
    have hcK := (mem_genericSet hK.toIsFilter.subset).mp hcG
    obtain ⟨v, hvK, hvu, hvc⟩ := hK.toIsFilter.directed huK hcK
    exact hNo (restrict s m) hrB hdomR (fun pr hpr => (mem_restrict.mp hpr).1) v
      (hK.toIsFilter.subset hvK) hvu fun w hw hwv =>
      ⟨w, hw, Pα.le_refl w hw, c, hcτ, hK.toIsFilter.subset hcK, Pα.le_trans hwv hvc⟩

/-- Helper 2: if `fsRndEvalTree τ K` is pruned in `M[K]`, some `u ∈ K` forces clause 3. -/
private theorem exists_cond_forcing_ext (M : CTM.{u}) {book α τ : ZFSet.{u}}
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
    (hα2 : α ∈ aleph2In M.carrier) (hτ : τ ∈ fsRndTreeNames M.carrier α)
    {K : Set ZFSet.{u}}
    (hK : IsGeneric (fsIterPoset M.carrier book hBookM hBookFunc α
      (ZFSet.mem_insert_of_mem _ hα2)) K)
    (hExt : ∀ s ∈ fsRndEvalTree τ (genericSet (fsIterPoset M.carrier book hBookM hBookFunc α
      (ZFSet.mem_insert_of_mem _ hα2)) K), ∀ n ∈ ZFSet.omega.{u}, dom s = n →
      ∃ t ∈ fsRndEvalTree τ (genericSet (fsIterPoset M.carrier book hBookM hBookFunc α
        (ZFSet.mem_insert_of_mem _ hα2)) K),
        (∀ i ∈ dom t, i ∈ n ∨ i = n) ∧ (∀ i ∈ n, i ∈ dom t) ∧ n ∈ dom t ∧ s ⊆ t) :
    let hαIns : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
      ZFSet.mem_insert_of_mem _ hα2
    let Pα := fsIterPoset M.carrier book hBookM hBookFunc α hαIns
    ∃ u ∈ K, ∀ s ∈ rndBinSeqs.{u}, ∀ n ∈ ZFSet.omega.{u}, dom s = n →
      ∀ q ∈ Pα.P, ZFSet.pair q u ∈ Pα.le → fsRndTreeMem Pα.P Pα.le τ q s →
        ∃ v ∈ Pα.P, ZFSet.pair v q ∈ Pα.le ∧ ∃ t ∈ rndBinSeqs.{u},
          (∀ i ∈ dom t, i ∈ n ∨ i = n) ∧ (∀ i ∈ n, i ∈ dom t) ∧ n ∈ dom t ∧ s ⊆ t ∧
          fsRndTreeMem Pα.P Pα.le τ v t := by
  let hαIns : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
    ZFSet.mem_insert_of_mem _ hα2
  let Pα := fsIterPoset M.carrier book hBookM hBookFunc α hαIns
  have hαM : α ∈ M.carrier := TransitiveModel.trans aleph2In_mem hα2
  have hτM : τ ∈ M.carrier := TransitiveModel.trans (fsRndTreeNames_mem hαM) hτ
  have hW : ZFSet.omega.{u} ∈ M.carrier := TransitiveModel.omega_mem
  have hB : rndBinSeqs.{u} ∈ M.carrier := rndBinSeqs_mem
  let E := ZFSet.sep (fun u =>
      (∀ s ∈ rndBinSeqs.{u}, ∀ n ∈ ZFSet.omega.{u}, dom s = n →
        ∀ q ∈ Pα.P, ZFSet.pair q u ∈ Pα.le → fsRndTreeMem Pα.P Pα.le τ q s →
          ∃ v ∈ Pα.P, ZFSet.pair v q ∈ Pα.le ∧ ∃ t ∈ rndBinSeqs.{u},
            (∀ i ∈ dom t, i ∈ n ∨ i = n) ∧ (∀ i ∈ n, i ∈ dom t) ∧ n ∈ dom t ∧ s ⊆ t ∧
            fsRndTreeMem Pα.P Pα.le τ v t) ∨
      (∃ s ∈ rndBinSeqs.{u}, ∃ n ∈ ZFSet.omega.{u}, dom s = n ∧
        fsRndTreeMem Pα.P Pα.le τ u s ∧
        ∀ v ∈ Pα.P, ZFSet.pair v u ∈ Pα.le → ∀ t ∈ rndBinSeqs.{u},
          (∀ i ∈ dom t, i ∈ n ∨ i = n) → (∀ i ∈ n, i ∈ dom t) → n ∈ dom t → s ⊆ t →
          ¬ fsRndTreeMem Pα.P Pα.le τ v t)) Pα.P
  have hEM : E ∈ M.carrier := by
    have hPairMem : DefinablePred M.carrier (fun ρ => ZFSet.pair (ρ 0) (ρ 1) ∈ Pα.le) :=
      definablePred_pair_mem_const Pα.le_mem
    have hTMFixed : DefinablePred M.carrier (fun ρ =>
        fsRndTreeMemRaw M.carrier α Pα.le τ (ρ 0) (ρ 1)) :=
      ((((definablePred_fsRndTreeMemRaw (M := M.carrier)).spec hαM).spec Pα.le_mem).spec hτM)
        |>.of_iff fun _ _ => by simp only [envCons_zero, envCons_succ]
    have hDomEq : DefinablePred M.carrier (fun ρ => dom (ρ 0) = ρ 1) :=
      b3_pureDelta0_toDefinablePred (rnd_pureDelta0_domEq 0 1)
    have hExtCond : DefinablePred M.carrier (fun ρ =>
        (∀ i ∈ dom (ρ 0), i ∈ ρ 1 ∨ i = ρ 1) ∧ (∀ i ∈ ρ 1, i ∈ dom (ρ 0)) ∧
        ρ 1 ∈ dom (ρ 0) ∧ ρ 2 ⊆ ρ 0) :=
      b3_pureDelta0_toDefinablePred
        ((PureDelta0.ball_dom 0 ((PureDelta0.mem 0 2).or (PureDelta0.eq 0 2))).and
          ((PureDelta0.ball 1 (PureDelta0.mem_dom 0 1)).and
            ((PureDelta0.mem_dom 1 0).and (PureDelta0.subset 2 0))))
    have hExT := ((DefinablePred.mem_const hB 0).and
      ((hExtCond.reindex (fun | 0 => 0 | 1 => 3 | _ => 4)).and
        (hTMFixed.reindex (fun | 0 => 1 | _ => 0)))).ex
    have hExV := ((DefinablePred.mem_const Pα.P_mem 0).and
      ((hPairMem.reindex (fun | 0 => 0 | _ => 1)).and hExT)).ex
    have hAllQ := ((DefinablePred.mem_const Pα.P_mem 0).imp
      ((hPairMem.reindex (fun | 0 => 0 | _ => 3)).imp
        ((hTMFixed.reindex (fun | 0 => 0 | _ => 2)).imp hExV))).all
    have hLeft := ((DefinablePred.mem_const hB 0).imp
      ((DefinablePred.mem_const hW 0).imp
        ((hDomEq.reindex (fun | 0 => 1 | _ => 0)).imp hAllQ)).all).all
    have hAllT := ((DefinablePred.mem_const hB 0).imp
      ((hExtCond.reindex (fun | 0 => 0 | 1 => 2 | _ => 3)).imp
        (hTMFixed.reindex (fun | 0 => 1 | _ => 0)).not)).all
    have hAllV := ((DefinablePred.mem_const Pα.P_mem 0).imp
      ((hPairMem.reindex (fun | 0 => 0 | _ => 3)).imp hAllT)).all
    have hRight := ((DefinablePred.mem_const hB 0).and
      ((DefinablePred.mem_const hW 0).and
        ((hDomEq.reindex (fun | 0 => 1 | _ => 0)).and
          ((hTMFixed.reindex (fun | 0 => 2 | _ => 1)).and hAllV))).ex).ex
    refine TransitiveModel.sep_mem_of_definable ((hLeft.or hRight).of_iff fun _ _ => ?_) Pα.P_mem
    simp only [envCons_zero]
    refine or_congr ?_ ?_
    · constructor
      · intro h s hs n hn hdom q hq hqu hqs
        obtain ⟨v, _, hv, hvq, t, _, ht, ⟨h1, h2, h3, h4⟩, h5⟩ := h s (TransitiveModel.trans hB hs)
          hs n (TransitiveModel.trans hW hn) hn hdom q (TransitiveModel.trans Pα.P_mem hq) hq hqu
          ((fsRndTreeMem_iff_raw hα2 hτ hs).mp hqs)
        exact ⟨v, hv, hvq, t, ht, h1, h2, h3, h4, (fsRndTreeMem_iff_raw hα2 hτ ht).mpr h5⟩
      · intro h s _ hs n _ hn hdom q _ hq hqu hqs
        obtain ⟨v, hv, hvq, t, ht, h1, h2, h3, h4, h5⟩ := h s hs n hn hdom q hq hqu
          ((fsRndTreeMem_iff_raw hα2 hτ hs).mpr hqs)
        exact ⟨v, TransitiveModel.trans Pα.P_mem hv, hv, hvq, t, TransitiveModel.trans hB ht, ht,
          ⟨h1, h2, h3, h4⟩, (fsRndTreeMem_iff_raw hα2 hτ ht).mp h5⟩
    · exact exists_congr fun s => ⟨fun ⟨_, hs, n, _, hn, hdom, hms, hAll⟩ =>
          ⟨hs, n, hn, hdom, (fsRndTreeMem_iff_raw hα2 hτ hs).mpr hms,
            fun v hv hvu t ht h1 h2 h3 h4 hvt =>
            hAll v (TransitiveModel.trans Pα.P_mem hv) hv hvu t (TransitiveModel.trans hB ht) ht
              ⟨h1, h2, h3, h4⟩ ((fsRndTreeMem_iff_raw hα2 hτ ht).mp hvt)⟩,
        fun ⟨hs, n, hn, hdom, hms, hAll⟩ =>
          ⟨TransitiveModel.trans hB hs, hs, n, TransitiveModel.trans hW hn, hn, hdom,
            (fsRndTreeMem_iff_raw hα2 hτ hs).mp hms, fun v _ hv hvu t _ ht ⟨h1, h2, h3, h4⟩ hvt =>
            hAll v hv hvu t ht h1 h2 h3 h4 ((fsRndTreeMem_iff_raw hα2 hτ ht).mpr hvt)⟩⟩
  have hEDense : Pα.IsDense E := by
    intro w hw
    by_cases h : ∀ s ∈ rndBinSeqs.{u}, ∀ n ∈ ZFSet.omega.{u}, dom s = n →
        ∀ q ∈ Pα.P, ZFSet.pair q w ∈ Pα.le → fsRndTreeMem Pα.P Pα.le τ q s →
          ∃ v ∈ Pα.P, ZFSet.pair v q ∈ Pα.le ∧ ∃ t ∈ rndBinSeqs.{u},
            (∀ i ∈ dom t, i ∈ n ∨ i = n) ∧ (∀ i ∈ n, i ∈ dom t) ∧ n ∈ dom t ∧ s ⊆ t ∧
            fsRndTreeMem Pα.P Pα.le τ v t
    · exact ⟨w, ZFSet.mem_sep.mpr ⟨hw, Or.inl h⟩, Pα.le_refl w hw⟩
    · push Not at h
      obtain ⟨s, hs, n, hn, hdom, q, hq, hqw, hqs, hNo⟩ := h
      exact ⟨q, ZFSet.mem_sep.mpr ⟨hq, Or.inr ⟨s, hs, n, hn, hdom, hqs,
        fun v hv hvq t ht h1 h2 h3 h4 => hNo v hv hvq t ht h1 h2 h3 h4⟩⟩, hqw⟩
  obtain ⟨u, huK, huE⟩ := hK.meets_dense E hEM hEDense
  rcases (ZFSet.mem_sep.mp huE).2 with hGood | ⟨s, hs, n, hn, hdom, hus, hNo⟩
  · exact ⟨u, huK, hGood⟩
  · exfalso
    have hsT := (fsRndTreeMem_iff_forall_generic M hBookM hBookFunc hαIns hτ
      (hK.toIsFilter.subset huK) hs).mp hus K hK huK
    obtain ⟨t, htT, h1, h2, h3, h4⟩ := hExt s hsT n hn hdom
    obtain ⟨htB, c, hcτ, hcG⟩ := mem_fsRndEvalTree.mp htT
    have hcK := (mem_genericSet hK.toIsFilter.subset).mp hcG
    obtain ⟨v, hvK, hvu, hvc⟩ := hK.toIsFilter.directed huK hcK
    exact hNo v (hK.toIsFilter.subset hvK) hvu t htB h1 h2 h3 h4 fun w hw hwv =>
      ⟨w, hw, Pα.le_refl w hw, c, hcτ, hK.toIsFilter.subset hcK, Pα.le_trans hwv hvc⟩

/-- Helper 3: if `0 < rndMeas (fsRndEvalTree τ K)` in `M[K]`, some `r ∈ K` forces clause 4 for a
witness `k ∈ ω`. -/
private theorem exists_cond_forcing_posMeas (M : CTM.{u}) {book α τ : ZFSet.{u}}
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
    (hα2 : α ∈ aleph2In M.carrier) (hτ : τ ∈ fsRndTreeNames M.carrier α)
    {K : Set ZFSet.{u}}
    (hK : IsGeneric (fsIterPoset M.carrier book hBookM hBookFunc α
      (ZFSet.mem_insert_of_mem _ hα2)) K)
    (hPos : 0 < rndMeas (fsRndEvalTree τ (genericSet (fsIterPoset M.carrier book hBookM hBookFunc α
      (ZFSet.mem_insert_of_mem _ hα2)) K))) :
    let hαIns : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
      ZFSet.mem_insert_of_mem _ hα2
    let Pα := fsIterPoset M.carrier book hBookM hBookFunc α hαIns
    ∃ r ∈ K, ∃ k ∈ ZFSet.omega.{u}, ∀ n ∈ ZFSet.omega.{u},
      ∀ w ∈ Pα.P, ZFSet.pair w r ∈ Pα.le →
        ∃ u ∈ Pα.P, ZFSet.pair u w ∈ Pα.le ∧ ∃ f ∈ fsRndFinInjSet M.carrier,
          fsRndIsLevelInj k n f ∧ fsRndInjInTree Pα.P Pα.le τ u f := by
  let hαIns : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
    ZFSet.mem_insert_of_mem _ hα2
  let Pα := fsIterPoset M.carrier book hBookM hBookFunc α hαIns
  have hαM : α ∈ M.carrier := TransitiveModel.trans aleph2In_mem hα2
  have hτM : τ ∈ M.carrier := TransitiveModel.trans (fsRndTreeNames_mem hαM) hτ
  have hW : ZFSet.omega.{u} ∈ M.carrier := TransitiveModel.omega_mem
  have hFinM : fsRndFinInjSet M.carrier ∈ M.carrier := fsRndFinInjSet_mem
  let MK := (M.extend Pα hK).carrier
  have hSubK : M.carrier ⊆ MK := subset_genericExtension Pα hK.toIsFilter.one_mem
  have hTMK := fsRndEvalTree_mem_ext hSubK hαM hτ
    (genericSet_mem_genericExtension Pα hK.toIsFilter)
  obtain ⟨k, hkW, hkAll⟩ := (fsRnd_posMeas_iff_finInj hSubK hTMK
    (fsRndEvalTree_subset τ _)).mp hPos
  have hkM := TransitiveModel.trans hW hkW
  let Ek := ZFSet.sep (fun r =>
      (∀ n ∈ ZFSet.omega.{u}, ∀ w ∈ Pα.P, ZFSet.pair w r ∈ Pα.le →
        ∃ u ∈ Pα.P, ZFSet.pair u w ∈ Pα.le ∧ ∃ f ∈ fsRndFinInjSet M.carrier,
          fsRndIsLevelInj k n f ∧ fsRndInjInTree Pα.P Pα.le τ u f) ∨
      (∃ n ∈ ZFSet.omega.{u}, ∀ u ∈ Pα.P, ZFSet.pair u r ∈ Pα.le →
        ∀ f ∈ fsRndFinInjSet M.carrier, fsRndIsLevelInj k n f →
          ¬ fsRndInjInTree Pα.P Pα.le τ u f)) Pα.P
  have hEkM : Ek ∈ M.carrier := by
    have hPairMem : DefinablePred M.carrier (fun ρ => ZFSet.pair (ρ 0) (ρ 1) ∈ Pα.le) :=
      definablePred_pair_mem_const Pα.le_mem
    have hInjInFixed : DefinablePred M.carrier (fun ρ =>
        ∀ pr ∈ ρ 1, ∃ s ∈ rndBinSeqs.{u}, ∃ a ∈ ZFSet.omega.{u}, ∃ t ∈ rndBinSeqs.{u},
          pr = ZFSet.pair s (ZFSet.pair a t) ∧ fsRndTreeMemRaw M.carrier α Pα.le τ (ρ 0) t) :=
      ((((definablePred_fsRndInjInTreeRaw (M := M.carrier)).spec hαM).spec Pα.le_mem).spec hτM)
        |>.of_iff fun _ _ => by simp only [envCons_zero, envCons_succ]
    have hLInjK : DefinablePred M.carrier (fun ρ => fsRndIsLevelInj k (ρ 0) (ρ 1)) :=
      (definablePred_fsRndIsLevelInj (M := M.carrier)).spec hkM
        |>.of_iff fun _ _ => by simp only [envCons_zero, envCons_succ]
    have hExF := ((DefinablePred.mem_const hFinM 0).and
      ((hLInjK.reindex (fun | 0 => 3 | _ => 0)).and
        (hInjInFixed.reindex (fun | 0 => 1 | _ => 0)))).ex
    have hExU := ((DefinablePred.mem_const Pα.P_mem 0).and
      ((hPairMem.reindex (fun | 0 => 0 | _ => 1)).and hExF)).ex
    have hAllW := ((DefinablePred.mem_const Pα.P_mem 0).imp
      ((hPairMem.reindex (fun | 0 => 0 | _ => 2)).imp hExU)).all
    have hLeft := ((DefinablePred.mem_const hW 0).imp hAllW).all
    have hAllF := ((DefinablePred.mem_const hFinM 0).imp
      ((hLInjK.reindex (fun | 0 => 2 | _ => 0)).imp
        (hInjInFixed.reindex (fun | 0 => 1 | _ => 0)).not)).all
    have hAllU := ((DefinablePred.mem_const Pα.P_mem 0).imp
      ((hPairMem.reindex (fun | 0 => 0 | _ => 2)).imp hAllF)).all
    have hRight := ((DefinablePred.mem_const hW 0).and hAllU).ex
    refine TransitiveModel.sep_mem_of_definable ((hLeft.or hRight).of_iff fun _ _ => ?_) Pα.P_mem
    simp only [envCons_zero]
    refine or_congr
      ⟨fun h n hn w hw hwr => by
          obtain ⟨u, _, hu, huw, f, _, hf, hInj, hPr⟩ :=
            h n (TransitiveModel.trans hW hn) hn w (TransitiveModel.trans Pα.P_mem hw) hw hwr
          refine ⟨u, hu, huw, f, hf, hInj, fun pr hpr => ?_⟩
          obtain ⟨s, hs, a, ha, t, ht, hEq, hTm⟩ := hPr pr hpr
          exact ⟨s, hs, a, ha, t, ht, hEq, (fsRndTreeMem_iff_raw hα2 hτ ht).mpr hTm⟩,
       fun h n _ hn w _ hw hwr => by
          obtain ⟨u, hu, huw, f, hf, hInj, hPr⟩ := h n hn w hw hwr
          refine ⟨u, TransitiveModel.trans Pα.P_mem hu, hu, huw, f,
            TransitiveModel.trans hFinM hf, hf, hInj, fun pr hpr => ?_⟩
          obtain ⟨s, hs, a, ha, t, ht, hEq, hTm⟩ := hPr pr hpr
          exact ⟨s, hs, a, ha, t, ht, hEq, (fsRndTreeMem_iff_raw hα2 hτ ht).mp hTm⟩⟩
      ⟨fun ⟨n, _, hn, hU⟩ => ⟨n, hn, fun u hu hur f hf hInj hPr =>
          hU u (TransitiveModel.trans Pα.P_mem hu) hu hur f
            (TransitiveModel.trans hFinM hf) hf hInj fun pr hpr => by
            obtain ⟨s, hs, a, ha, t, ht, hEq, hTm⟩ := hPr pr hpr
            exact ⟨s, hs, a, ha, t, ht, hEq, (fsRndTreeMem_iff_raw hα2 hτ ht).mp hTm⟩⟩,
       fun ⟨n, hn, hU⟩ => ⟨n, TransitiveModel.trans hW hn, hn, fun u _ hu hur f _ hf hInj hPr =>
          hU u hu hur f hf hInj fun pr hpr => by
            obtain ⟨s, hs, a, ha, t, ht, hEq, hTm⟩ := hPr pr hpr
            exact ⟨s, hs, a, ha, t, ht, hEq, (fsRndTreeMem_iff_raw hα2 hτ ht).mpr hTm⟩⟩⟩
  have hEkDense : Pα.IsDense Ek := by
    intro w hw
    by_cases hAllN : ∀ n ∈ ZFSet.omega.{u}, ∀ v ∈ Pα.P, ZFSet.pair v w ∈ Pα.le →
        ∃ u ∈ Pα.P, ZFSet.pair u v ∈ Pα.le ∧ ∃ f ∈ fsRndFinInjSet M.carrier,
          fsRndIsLevelInj k n f ∧ fsRndInjInTree Pα.P Pα.le τ u f
    · exact ⟨w, ZFSet.mem_sep.mpr ⟨hw, Or.inl hAllN⟩, Pα.le_refl w hw⟩
    · push Not at hAllN
      obtain ⟨n, hn, v, hvP, hvw, hNo⟩ := hAllN
      exact ⟨v, ZFSet.mem_sep.mpr ⟨hvP, Or.inr ⟨n, hn, hNo⟩⟩, hvw⟩
  obtain ⟨r, hrK, hrEk⟩ := hK.meets_dense Ek hEkM hEkDense
  rcases (ZFSet.mem_sep.mp hrEk).2 with hGood | ⟨n, hn, hBad⟩
  · exact ⟨r, hrK, k, hkW, hGood⟩
  · obtain ⟨f, hfF, hInj, hIn⟩ := hkAll n hn
    obtain ⟨u, huK, hur, huPr⟩ := exists_cond_forcing_injInTree M hBookM hBookFunc hαIns
      hK hrK hfF hIn
    exact (hBad u (hK.toIsFilter.subset huK) hur f hfF hInj huPr).elim

/-- If `fsRndEvalTree τ K` is a pruned positive-measure tree in `M[K]`, then some `u ∈ K`
satisfies `fsRndTreeGood M α (fsIterLe M book α) τ u`. -/
theorem exists_cond_forcing_treeGood (M : CTM.{u}) {book α τ : ZFSet.{u}}
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
    (hα2 : α ∈ aleph2In M.carrier) (hτ : τ ∈ fsRndTreeNames M.carrier α)
    {K : Set ZFSet.{u}}
    (hK : IsGeneric (fsIterPoset M.carrier book hBookM hBookFunc α
      (ZFSet.mem_insert_of_mem _ hα2)) K)
    (hPr : rndIsPrunedTree (fsRndEvalTree τ (genericSet
      (fsIterPoset M.carrier book hBookM hBookFunc α (ZFSet.mem_insert_of_mem _ hα2)) K)))
    (hPos : 0 < fsRndMeas (fsRndEvalTree τ (genericSet
      (fsIterPoset M.carrier book hBookM hBookFunc α (ZFSet.mem_insert_of_mem _ hα2)) K))) :
    ∃ u ∈ K, fsRndTreeGood M.carrier α (fsIterLe M.carrier book α) τ u := by
  let hαIns : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) := ZFSet.mem_insert_of_mem _ hα2
  let Pα := fsIterPoset M.carrier book hBookM hBookFunc α hαIns
  obtain ⟨_, c₀, hc₀τ, hc₀G⟩ := mem_fsRndEvalTree.mp hPr.2.1
  have hc₀K : c₀ ∈ K := (mem_genericSet hK.toIsFilter.subset).mp hc₀G
  obtain ⟨u₂, hu₂K, hu₂⟩ := exists_cond_forcing_pref M hBookM hBookFunc hα2 hτ hK hPr.1.2
  have hPrDelta := (rnd_isPrunedTree_iff_delta0 (fsRndEvalTree_subset τ _)).mp hPr
  obtain ⟨u₃, hu₃K, hu₃⟩ := exists_cond_forcing_ext M hBookM hBookFunc hα2 hτ hK hPrDelta.2.2
  obtain ⟨u₄, hu₄K, k, hkW, hu₄⟩ := exists_cond_forcing_posMeas M hBookM hBookFunc hα2 hτ hK
    (fsRndMeas_eq_rndMeas _ ▸ hPos)
  obtain ⟨v₁, hv₁K, hv₁c₀, hv₁u₂⟩ := hK.toIsFilter.directed hc₀K hu₂K
  obtain ⟨v₂, hv₂K, hv₂u₃, hv₂u₄⟩ := hK.toIsFilter.directed hu₃K hu₄K
  obtain ⟨u, huK, huv₁, huv₂⟩ := hK.toIsFilter.directed hv₁K hv₂K
  refine ⟨u, huK,
    fun q hq hqu => ⟨q, hq, Pα.le_refl q hq, c₀, hc₀τ, hK.toIsFilter.subset hc₀K,
      Pα.le_trans hqu (Pα.le_trans huv₁ hv₁c₀)⟩,
    fun s hs m hm hsub q hq hqu => hu₂ s hs m hm hsub q hq
      (Pα.le_trans hqu (Pα.le_trans huv₁ hv₁u₂)),
    fun s hs n hn hdom q hq hqu => hu₃ s hs n hn hdom q hq
      (Pα.le_trans hqu (Pα.le_trans huv₂ hv₂u₃)),
    fun q hq hqu => ⟨q, hq, Pα.le_refl q hq, k, hkW, fun n hn w hw hwq =>
      hu₄ n hn w hw (Pα.le_trans hwq (Pα.le_trans hqu (Pα.le_trans huv₂ hv₂u₄)))⟩⟩

/-- Helper: clause 4 of `fsRndTreeGood` implies `0 < rndMeas (fsRndEvalTree τ K)` for `p ∈ K`. -/
private theorem posMeas_of_fsRndTreeGood_clause4 (M : CTM.{u}) {book α τ p : ZFSet.{u}}
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
    (hα2 : α ∈ aleph2In M.carrier) (hτ : τ ∈ fsRndTreeNames M.carrier α)
    (hp : p ∈ fsDomain M.carrier α)
    (hPos : ∀ q ∈ fsDomain M.carrier α, ZFSet.pair q p ∈ fsIterLe M.carrier book α →
      ∃ r ∈ fsDomain M.carrier α, ZFSet.pair r q ∈ fsIterLe M.carrier book α ∧
        ∃ k ∈ ZFSet.omega.{u}, ∀ n ∈ ZFSet.omega.{u},
          ∀ w ∈ fsDomain M.carrier α, ZFSet.pair w r ∈ fsIterLe M.carrier book α →
            ∃ u ∈ fsDomain M.carrier α, ZFSet.pair u w ∈ fsIterLe M.carrier book α ∧
              ∃ f ∈ fsRndFinInjSet M.carrier, fsRndIsLevelInj k n f ∧
                fsRndInjInTree (fsDomain M.carrier α) (fsIterLe M.carrier book α) τ u f)
    {K : Set ZFSet.{u}}
    (hK : IsGeneric (fsIterPoset M.carrier book hBookM hBookFunc α
      (ZFSet.mem_insert_of_mem _ hα2)) K) (hpK : p ∈ K) :
    0 < fsRndMeas (fsRndEvalTree τ (genericSet (fsIterPoset M.carrier book hBookM hBookFunc α
      (ZFSet.mem_insert_of_mem _ hα2)) K)) := by
  rw [fsRndMeas_eq_rndMeas]
  let hαIns : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) := ZFSet.mem_insert_of_mem _ hα2
  let Pα := fsIterPoset M.carrier book hBookM hBookFunc α hαIns
  have hαM : α ∈ M.carrier := TransitiveModel.trans aleph2In_mem hα2
  have hτM : τ ∈ M.carrier := TransitiveModel.trans (fsRndTreeNames_mem hαM) hτ
  have hW : ZFSet.omega.{u} ∈ M.carrier := TransitiveModel.omega_mem
  have hFinM : fsRndFinInjSet M.carrier ∈ M.carrier := fsRndFinInjSet_mem
  let MK := (M.extend Pα hK).carrier
  have hSubK : M.carrier ⊆ MK := subset_genericExtension Pα hK.toIsFilter.one_mem
  have hTMK := fsRndEvalTree_mem_ext hSubK hαM hτ
    (genericSet_mem_genericExtension Pα hK.toIsFilter)
  rw [fsRnd_posMeas_iff_finInj hSubK hTMK (fsRndEvalTree_subset τ _)]
  have hPairMem : DefinablePred M.carrier (fun ρ => ZFSet.pair (ρ 0) (ρ 1) ∈ Pα.le) :=
    definablePred_pair_mem_const Pα.le_mem
  have hInjInFixed : DefinablePred M.carrier (fun ρ =>
      ∀ pr ∈ ρ 1, ∃ s ∈ rndBinSeqs.{u}, ∃ a ∈ ZFSet.omega.{u}, ∃ t ∈ rndBinSeqs.{u},
        pr = ZFSet.pair s (ZFSet.pair a t) ∧ fsRndTreeMemRaw M.carrier α Pα.le τ (ρ 0) t) :=
    ((((definablePred_fsRndInjInTreeRaw (M := M.carrier)).spec hαM).spec Pα.le_mem).spec hτM)
      |>.of_iff fun _ _ => by simp only [envCons_zero, envCons_succ]
  let Dk := ZFSet.sep (fun r =>
      (∃ k ∈ ZFSet.omega.{u}, ∀ n ∈ ZFSet.omega.{u}, ∀ w ∈ Pα.P, ZFSet.pair w r ∈ Pα.le →
        ∃ u ∈ Pα.P, ZFSet.pair u w ∈ Pα.le ∧ ∃ f ∈ fsRndFinInjSet M.carrier,
          fsRndIsLevelInj k n f ∧ fsRndInjInTree Pα.P Pα.le τ u f) ∨
      (∀ v ∈ Pα.P, ¬ (ZFSet.pair v r ∈ Pα.le ∧ ZFSet.pair v p ∈ Pα.le))) Pα.P
  have hDkM : Dk ∈ M.carrier := by
    have hExF := ((DefinablePred.mem_const hFinM 0).and
      (((definablePred_fsRndIsLevelInj (M := M.carrier)).reindex
        (fun | 0 => 4 | 1 => 3 | _ => 0)).and
        (hInjInFixed.reindex (fun | 0 => 1 | _ => 0)))).ex
    have hExU := ((DefinablePred.mem_const Pα.P_mem 0).and
      ((hPairMem.reindex (fun | 0 => 0 | _ => 1)).and hExF)).ex
    have hAllW := ((DefinablePred.mem_const Pα.P_mem 0).imp
      ((hPairMem.reindex (fun | 0 => 0 | _ => 3)).imp hExU)).all
    have hExK := ((DefinablePred.mem_const hW 0).and
      ((DefinablePred.mem_const hW 0).imp hAllW).all).ex
    have hRight : DefinablePred M.carrier (fun ρ =>
        ∀ v ∈ Pα.P, ¬ (ZFSet.pair v (ρ 0) ∈ Pα.le ∧ ZFSet.pair v p ∈ Pα.le)) := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∀ v ∈ ρ 1, ¬ (ZFSet.pair v (ρ 0) ∈ ρ 2 ∧ ZFSet.pair v (ρ 3) ∈ ρ 2)) :=
        PureDelta0.ball 1 (((PureDelta0.pair_mem 0 1 3).and (PureDelta0.pair_mem 0 4 3)).not)
      exact (hRaw.toDefinable1 (M := M.carrier) [Pα.P, Pα.le, p]
        (by simp [Pα.P_mem, Pα.le_mem, TransitiveModel.trans Pα.P_mem hp])).of_iff fun _ _ => by
          simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
            List.getD_cons_succ]
    refine TransitiveModel.sep_mem_of_definable ((hExK.or hRight).of_iff fun _ _ => ?_) Pα.P_mem
    simp only [envCons_zero]
    refine or_congr_left ⟨fun ⟨k, _, hkW, hN⟩ => ⟨k, hkW, fun n hn w hw hwr => by
        obtain ⟨u, _, hu, huw, f, _, hf, hInj, hPr⟩ :=
          hN n (TransitiveModel.trans hW hn) hn w (TransitiveModel.trans Pα.P_mem hw) hw hwr
        refine ⟨u, hu, huw, f, hf, hInj, fun pr hpr => ?_⟩
        obtain ⟨s, hs, a, ha, t, ht, hEq, hTm⟩ := hPr pr hpr
        exact ⟨s, hs, a, ha, t, ht, hEq, (fsRndTreeMem_iff_raw hα2 hτ ht).mpr hTm⟩⟩,
      fun ⟨k, hkW, hN⟩ => ⟨k, TransitiveModel.trans hW hkW, hkW, fun n _ hn w _ hw hwr => by
        obtain ⟨u, hu, huw, f, hf, hInj, hPr⟩ := hN n hn w hw hwr
        refine ⟨u, TransitiveModel.trans Pα.P_mem hu, hu, huw, f,
          TransitiveModel.trans hFinM hf, hf, hInj, fun pr hpr => ?_⟩
        obtain ⟨s, hs, a, ha, t, ht, hEq, hTm⟩ := hPr pr hpr
        exact ⟨s, hs, a, ha, t, ht, hEq, (fsRndTreeMem_iff_raw hα2 hτ ht).mp hTm⟩⟩⟩
  have hDkDense : Pα.IsDense Dk := by
    intro w hw
    by_cases hComp : ∃ v ∈ Pα.P, ZFSet.pair v w ∈ Pα.le ∧ ZFSet.pair v p ∈ Pα.le
    · obtain ⟨v, hvP, hvw, hvp⟩ := hComp
      obtain ⟨r, hrP, hrv, k, hkW, hN⟩ := hPos v hvP hvp
      exact ⟨r, ZFSet.mem_sep.mpr ⟨hrP, Or.inl ⟨k, hkW, hN⟩⟩, Pα.le_trans hrv hvw⟩
    · exact ⟨w, ZFSet.mem_sep.mpr ⟨hw, Or.inr fun v hv ⟨h1, h2⟩ => hComp ⟨v, hv, h1, h2⟩⟩,
        Pα.le_refl w hw⟩
  obtain ⟨r, hrK, hrDk⟩ := hK.meets_dense Dk hDkM hDkDense
  rcases (ZFSet.mem_sep.mp hrDk).2 with ⟨k, hkW, hN⟩ | hInc
  · refine ⟨k, hkW, fun n hn => ?_⟩
    let Dn := ZFSet.sep (fun u =>
        (∃ f ∈ fsRndFinInjSet M.carrier, fsRndIsLevelInj k n f ∧
          fsRndInjInTree Pα.P Pα.le τ u f) ∨
        (∀ v ∈ Pα.P, ¬ (ZFSet.pair v u ∈ Pα.le ∧ ZFSet.pair v r ∈ Pα.le))) Pα.P
    have hDnM : Dn ∈ M.carrier := by
      have hLInjFixed : DefinablePred M.carrier (fun ρ => fsRndIsLevelInj k n (ρ 0)) :=
        (((definablePred_fsRndIsLevelInj (M := M.carrier)).spec (TransitiveModel.trans hW hkW)).spec
          (TransitiveModel.trans hW hn)).of_iff fun _ _ => by
            simp only [envCons_zero, envCons_succ]
      have hLeft := ((DefinablePred.mem_const hFinM 0).and
        ((hLInjFixed.reindex (fun _ => 0)).and
          (hInjInFixed.reindex (fun | 0 => 1 | _ => 0)))).ex
      have hRight : DefinablePred M.carrier (fun ρ =>
          ∀ v ∈ Pα.P, ¬ (ZFSet.pair v (ρ 0) ∈ Pα.le ∧ ZFSet.pair v r ∈ Pα.le)) := by
        have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
            ∀ v ∈ ρ 1, ¬ (ZFSet.pair v (ρ 0) ∈ ρ 2 ∧ ZFSet.pair v (ρ 3) ∈ ρ 2)) :=
          PureDelta0.ball 1 (((PureDelta0.pair_mem 0 1 3).and (PureDelta0.pair_mem 0 4 3)).not)
        exact (hRaw.toDefinable1 (M := M.carrier) [Pα.P, Pα.le, r]
          (by simp [Pα.P_mem, Pα.le_mem,
            TransitiveModel.trans Pα.P_mem (hK.toIsFilter.subset hrK)])).of_iff fun _ _ => by
            simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
              List.getD_cons_succ]
      refine TransitiveModel.sep_mem_of_definable ((hLeft.or hRight).of_iff fun _ _ => ?_) Pα.P_mem
      simp only [envCons_zero]
      exact or_congr_left ⟨fun ⟨f, _, hf, hInj, hPr⟩ => ⟨f, hf, hInj, fun pr hpr => by
          obtain ⟨s, hs, a, ha, t, ht, hEq, hTm⟩ := hPr pr hpr
          exact ⟨s, hs, a, ha, t, ht, hEq, (fsRndTreeMem_iff_raw hα2 hτ ht).mpr hTm⟩⟩,
        fun ⟨f, hf, hInj, hPr⟩ => ⟨f, TransitiveModel.trans hFinM hf, hf, hInj, fun pr hpr => by
          obtain ⟨s, hs, a, ha, t, ht, hEq, hTm⟩ := hPr pr hpr
          exact ⟨s, hs, a, ha, t, ht, hEq, (fsRndTreeMem_iff_raw hα2 hτ ht).mp hTm⟩⟩⟩
    have hDnDense : Pα.IsDense Dn := by
      intro w hw
      by_cases hComp : ∃ v ∈ Pα.P, ZFSet.pair v w ∈ Pα.le ∧ ZFSet.pair v r ∈ Pα.le
      · obtain ⟨v, hvP, hvw, hvr⟩ := hComp
        obtain ⟨u, huP, huv, f, hfF, hInj, hPr⟩ := hN n hn v hvP hvr
        exact ⟨u, ZFSet.mem_sep.mpr ⟨huP, Or.inl ⟨f, hfF, hInj, hPr⟩⟩, Pα.le_trans huv hvw⟩
      · exact ⟨w, ZFSet.mem_sep.mpr ⟨hw, Or.inr fun v hv ⟨h1, h2⟩ => hComp ⟨v, hv, h1, h2⟩⟩,
          Pα.le_refl w hw⟩
    obtain ⟨u, huK, huDn⟩ := hK.meets_dense Dn hDnM hDnDense
    rcases (ZFSet.mem_sep.mp huDn).2 with ⟨f, hfF, hInj, hPr⟩ | hInc
    · refine ⟨f, hfF, hInj, fun pr hpr => ?_⟩
      obtain ⟨s, hs, a, ha, t, ht, hEq, hTm⟩ := hPr pr hpr
      exact ⟨s, hs, a, ha, t, ht, hEq,
        (fsRndTreeMem_iff_forall_generic M hBookM hBookFunc hαIns hτ
          (hK.toIsFilter.subset huK) ht).mp hTm K hK huK⟩
    · obtain ⟨v, hvK, hvu, hvr⟩ := hK.toIsFilter.directed huK hrK
      exact (hInc v (hK.toIsFilter.subset hvK) ⟨hvu, hvr⟩).elim
  · obtain ⟨v, hvK, hvr, hvp⟩ := hK.toIsFilter.directed hrK hpK
    exact (hInc v (hK.toIsFilter.subset hvK) ⟨hvr, hvp⟩).elim

/-- Semantic equivalence for `fsRndTreeGood`. -/
theorem fsRndTreeGood_iff_forall_generic (M : CTM.{u}) {book α τ p : ZFSet.{u}}
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
    (hα2 : α ∈ aleph2In M.carrier) (hτ : τ ∈ fsRndTreeNames M.carrier α)
    (hp : p ∈ fsDomain M.carrier α) :
    let hαIns : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
      ZFSet.mem_insert_of_mem _ hα2
    let Pα := fsIterPoset M.carrier book hBookM hBookFunc α hαIns
    fsRndTreeGood M.carrier α (fsIterLe M.carrier book α) τ p ↔
      ∀ K : Set ZFSet.{u}, IsGeneric Pα K → p ∈ K →
        rndIsPrunedTree (fsRndEvalTree τ (genericSet Pα K)) ∧
          0 < fsRndMeas (fsRndEvalTree τ (genericSet Pα K)) := by
  let hαIns : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
    ZFSet.mem_insert_of_mem _ hα2
  let Pα := fsIterPoset M.carrier book hBookM hBookFunc α hαIns
  have hαM : α ∈ M.carrier := TransitiveModel.trans aleph2In_mem hα2
  have hτM : τ ∈ M.carrier := TransitiveModel.trans (fsRndTreeNames_mem hαM) hτ
  have hW : ZFSet.omega.{u} ∈ M.carrier := TransitiveModel.omega_mem
  have hB : rndBinSeqs.{u} ∈ M.carrier := rndBinSeqs_mem
  have h0B : (∅ : ZFSet.{u}) ∈ rndBinSeqs.{u} := rndBinSeqs_isPrunedTree.2.1
  have hMemIff := fun q (hq : q ∈ fsDomain M.carrier α) s (hs : s ∈ rndBinSeqs.{u}) =>
    fsRndTreeMem_iff_forall_generic M hBookM hBookFunc hαIns hτ hq hs
  constructor
  · rintro ⟨hRoot, hPref, hExt, hPos⟩ K hK hpK
    refine ⟨?_, posMeas_of_fsRndTreeGood_clause4 M hBookM hBookFunc hα2 hτ hp hPos hK hpK⟩
    rw [rnd_isPrunedTree_iff_delta0 (fsRndEvalTree_subset τ _)]
    refine ⟨(hMemIff p hp ∅ h0B).mp hRoot K hK hpK, fun s hsT m hm hsub => ?_,
      fun s hsT n hn hdom => ?_⟩
    · have hsB := fsRndEvalTree_subset τ _ hsT
      obtain ⟨_, c, hcτ, hcG⟩ := mem_fsRndEvalTree.mp hsT
      have hcK := (mem_genericSet hK.toIsFilter.subset).mp hcG
      obtain ⟨q, hqK, hqp, hqc⟩ := hK.toIsFilter.directed hpK hcK
      have hqP := hK.toIsFilter.subset hqK
      have hqMem : fsRndTreeMem Pα.P Pα.le τ q s := fun u hu huq =>
        ⟨u, hu, Pα.le_refl u hu, c, hcτ, hK.toIsFilter.subset hcK, Pα.le_trans huq hqc⟩
      obtain ⟨r, hrB, hdomR, hrSub, hrMem⟩ := hPref s hsB m hm hsub q hqP hqp hqMem
      exact ⟨r, (hMemIff q hqP r hrB).mp hrMem K hK hqK, hdomR, hrSub⟩
    · have hsB := fsRndEvalTree_subset τ _ hsT
      obtain ⟨_, c, hcτ, hcG⟩ := mem_fsRndEvalTree.mp hsT
      have hcK := (mem_genericSet hK.toIsFilter.subset).mp hcG
      obtain ⟨q, hqK, hqp, hqc⟩ := hK.toIsFilter.directed hpK hcK
      have hqP := hK.toIsFilter.subset hqK
      let D := ZFSet.sep (fun u =>
          (∃ t ∈ rndBinSeqs.{u}, (∀ i ∈ dom t, i ∈ n ∨ i = n) ∧ (∀ i ∈ n, i ∈ dom t) ∧
            n ∈ dom t ∧ s ⊆ t ∧ fsRndTreeMem Pα.P Pα.le τ u t) ∨
          (∀ v ∈ Pα.P, ¬ (ZFSet.pair v u ∈ Pα.le ∧ ZFSet.pair v q ∈ Pα.le))) Pα.P
      have hDM : D ∈ M.carrier := by
        have hExtBody : DefinablePred M.carrier (fun ρ =>
            (∀ i ∈ dom (ρ 0), i ∈ n ∨ i = n) ∧ (∀ i ∈ n, i ∈ dom (ρ 0)) ∧
            n ∈ dom (ρ 0) ∧ s ⊆ ρ 0) := by
          have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
              (∀ i ∈ dom (ρ 0), i ∈ ρ 1 ∨ i = ρ 1) ∧ (∀ i ∈ ρ 1, i ∈ dom (ρ 0)) ∧
              ρ 1 ∈ dom (ρ 0) ∧ ρ 2 ⊆ ρ 0) :=
            (PureDelta0.ball_dom 0 ((PureDelta0.mem 0 2).or (PureDelta0.eq 0 2))).and
              ((PureDelta0.ball 1 (PureDelta0.mem_dom 0 1)).and
                ((PureDelta0.mem_dom 1 0).and (PureDelta0.subset 2 0)))
          exact hRaw.toDefinable1 (M := M.carrier) [n, s]
            (by simp [TransitiveModel.trans hW hn, TransitiveModel.trans hB hsB])
            |>.of_iff fun _ _ => by
              simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
                List.getD_cons_succ]
        have hTMFixed : DefinablePred M.carrier (fun ρ =>
            fsRndTreeMemRaw M.carrier α Pα.le τ (ρ 1) (ρ 0)) :=
          (((((definablePred_fsRndTreeMemRaw (M := M.carrier)).spec hαM).spec Pα.le_mem).spec hτM)
            |>.reindex (fun | 0 => 1 | _ => 0)).of_iff fun _ _ => by
              simp only [envCons_zero, envCons_succ, Function.comp_apply]
        have hLeft := ((DefinablePred.mem_const hB 0).and (hExtBody.and hTMFixed)).ex
        have hRight : DefinablePred M.carrier (fun ρ =>
            ∀ v ∈ Pα.P, ¬ (ZFSet.pair v (ρ 0) ∈ Pα.le ∧ ZFSet.pair v q ∈ Pα.le)) := by
          have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
              ∀ v ∈ ρ 1, ¬ (ZFSet.pair v (ρ 0) ∈ ρ 2 ∧ ZFSet.pair v (ρ 3) ∈ ρ 2)) :=
            PureDelta0.ball 1 (((PureDelta0.pair_mem 0 1 3).and (PureDelta0.pair_mem 0 4 3)).not)
          exact (hRaw.toDefinable1 (M := M.carrier) [Pα.P, Pα.le, q]
            (by simp [Pα.P_mem, Pα.le_mem, TransitiveModel.trans Pα.P_mem hqP])).of_iff
            fun _ _ => by
              simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
                List.getD_cons_succ]
        refine TransitiveModel.sep_mem_of_definable ((hLeft.or hRight).of_iff fun _ _ => ?_)
          Pα.P_mem
        simp only [envCons_zero]
        exact or_congr_left ⟨fun ⟨t, _, ht, ⟨h1, h2, h3, h4⟩, h5⟩ =>
            ⟨t, ht, h1, h2, h3, h4, (fsRndTreeMem_iff_raw hα2 hτ ht).mpr h5⟩,
          fun ⟨t, ht, h1, h2, h3, h4, h5⟩ =>
            ⟨t, TransitiveModel.trans hB ht, ht, ⟨h1, h2, h3, h4⟩,
              (fsRndTreeMem_iff_raw hα2 hτ ht).mp h5⟩⟩
      have hDDense : Pα.IsDense D := by
        intro w hw
        by_cases hComp : ∃ v ∈ Pα.P, ZFSet.pair v w ∈ Pα.le ∧ ZFSet.pair v q ∈ Pα.le
        · obtain ⟨v, hvP, hvw, hvq⟩ := hComp
          have hvMem : fsRndTreeMem Pα.P Pα.le τ v s := fun u hu huv =>
            ⟨u, hu, Pα.le_refl u hu, c, hcτ, hK.toIsFilter.subset hcK,
              Pα.le_trans huv (Pα.le_trans hvq hqc)⟩
          obtain ⟨u, huP, huv, t, htB, h1, h2, h3, h4, htMem⟩ :=
            hExt s hsB n hn hdom v hvP (Pα.le_trans hvq hqp) hvMem
          exact ⟨u, ZFSet.mem_sep.mpr ⟨huP, Or.inl ⟨t, htB, h1, h2, h3, h4, htMem⟩⟩,
            Pα.le_trans huv hvw⟩
        · exact ⟨w, ZFSet.mem_sep.mpr ⟨hw, Or.inr fun v hv ⟨h1, h2⟩ => hComp ⟨v, hv, h1, h2⟩⟩,
            Pα.le_refl w hw⟩
      obtain ⟨u, huK, huD⟩ := hK.meets_dense D hDM hDDense
      rcases (ZFSet.mem_sep.mp huD).2 with ⟨t, htB, h1, h2, h3, h4, htMem⟩ | hInc
      · exact ⟨t, (hMemIff u (hK.toIsFilter.subset huK) t htB).mp htMem K hK huK, h1, h2, h3, h4⟩
      · obtain ⟨v, hvK, hvu, hvq⟩ := hK.toIsFilter.directed huK hqK
        exact (hInc v (hK.toIsFilter.subset hvK) ⟨hvu, hvq⟩).elim
  · intro hAll
    refine ⟨(hMemIff p hp ∅ h0B).mpr fun K hK hpK => (hAll K hK hpK).1.2.1,
      fun s hs m hm hsub q hqP hqp hqMem => ?_,
      fun s hs n hn hdom q hqP hqp hqMem => ?_,
      fun q hqP hqp => ?_⟩
    · have hrB : restrict s m ∈ rndBinSeqs.{u} := rndBinSeqs_isPrunedTree.1.2 s hs m hm hsub
      have hdomR : dom (restrict s m) = m := by
        ext x; simp only [mem_dom, mem_restrict]; constructor
        · rintro ⟨_, _, x', hx', _, hE⟩; exact (ZFSet.pair_inj.mp hE).1 ▸ hx'
        · intro hx; obtain ⟨y, hxy⟩ := mem_dom.mp (hsub x hx); exact ⟨y, hxy, x, hx, y, rfl⟩
      refine ⟨restrict s m, hrB, hdomR, fun pr hpr => (mem_restrict.mp hpr).1,
        (hMemIff q hqP (restrict s m) hrB).mpr fun K hK hqK => ?_⟩
      exact (hAll K hK (hK.toIsFilter.upward hqK hp hqp)).1.1.2 s
        ((hMemIff q hqP s hs).mp hqMem K hK hqK) m hm hsub
    · obtain ⟨K, hK, hqK⟩ := exists_generic M Pα hqP
      have hpK := hK.toIsFilter.upward hqK hp hqp
      have hsT := (hMemIff q hqP s hs).mp hqMem K hK hqK
      have hPr := (rnd_isPrunedTree_iff_delta0 (fsRndEvalTree_subset τ _)).mp (hAll K hK hpK).1
      obtain ⟨t, htT, h1, h2, h3, h4⟩ := hPr.2.2 s hsT n hn hdom
      obtain ⟨htB, c, hcτ, hcG⟩ := mem_fsRndEvalTree.mp htT
      have hcK := (mem_genericSet hK.toIsFilter.subset).mp hcG
      obtain ⟨u, huK, huq, huc⟩ := hK.toIsFilter.directed hqK hcK
      exact ⟨u, hK.toIsFilter.subset huK, huq, t, htB, h1, h2, h3, h4,
        fun v hv hvu => ⟨v, hv, Pα.le_refl v hv, c, hcτ, hK.toIsFilter.subset hcK,
          Pα.le_trans hvu huc⟩⟩
    · obtain ⟨K, hK, hqK⟩ := exists_generic M Pα hqP
      have hpK := hK.toIsFilter.upward hqK hp hqp
      obtain ⟨r₀, hr₀K, k, hkW, hr₀⟩ :=
        exists_cond_forcing_posMeas M hBookM hBookFunc hα2 hτ hK
          (fsRndMeas_eq_rndMeas _ ▸ (hAll K hK hpK).2)
      obtain ⟨r, hrK, hrr₀, hrq⟩ := hK.toIsFilter.directed hr₀K hqK
      exact ⟨r, hK.toIsFilter.subset hrK, hrq, k, hkW, fun n hn w hw hwr =>
        hr₀ n hn w hw (Pα.le_trans hwr hrr₀)⟩

/-- Semantic equivalence for `fsRndEffMem`. -/
theorem fsRndEffMem_iff_forall_generic (M : CTM.{u}) {book α e p ξ s : ZFSet.{u}}
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
    (hα2 : α ∈ aleph2In M.carrier)
    (heFunc : ZFSet.IsFunc (aleph1In M.carrier) (fsRndTreeNames M.carrier α) e)
    (hp : p ∈ fsDomain M.carrier α) (hξ : ξ ∈ aleph1In M.carrier) (hs : s ∈ rndBinSeqs.{u}) :
    let hαIns : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
      ZFSet.mem_insert_of_mem _ hα2
    let Pα := fsIterPoset M.carrier book hBookM hBookFunc α hαIns
    fsRndEffMem M.carrier α (fsIterLe M.carrier book α) e p ξ s ↔
      ∀ K : Set ZFSet.{u}, IsGeneric Pα K → p ∈ K →
        s ∈ fsRndEffTree e (genericSet Pα K) ξ := by
  let hαIns : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
    ZFSet.mem_insert_of_mem _ hα2
  let Pα := fsIterPoset M.carrier book hBookM hBookFunc α hαIns
  have hαM : α ∈ M.carrier := TransitiveModel.trans aleph2In_mem hα2
  have hτ : apply e ξ ∈ fsRndTreeNames M.carrier α := apply_mem_codomain heFunc hξ
  have hτM : apply e ξ ∈ M.carrier := TransitiveModel.trans (fsRndTreeNames_mem hαM) hτ
  have hGoodIff := fun r (hr : r ∈ fsDomain M.carrier α) =>
    fsRndTreeGood_iff_forall_generic M hBookM hBookFunc hα2 hτ hr
  have hMemIff := fun r (hr : r ∈ fsDomain M.carrier α) =>
    fsRndTreeMem_iff_forall_generic M hBookM hBookFunc hαIns hτ hr hs
  have hPairMem : DefinablePred M.carrier (fun ρ => ZFSet.pair (ρ 0) (ρ 1) ∈ Pα.le) :=
    definablePred_pair_mem_const Pα.le_mem
  have hGFixed : DefinablePred M.carrier (fun ρ =>
      fsRndTreeGoodRaw M.carrier α Pα.le (apply e ξ) (ρ 0)) :=
    ((((definablePred_fsRndTreeGoodRaw (M := M.carrier)).spec hαM).spec Pα.le_mem).spec hτM)
      |>.of_iff fun _ _ => by simp only [envCons_zero, envCons_succ]
  have hNoGFixed : DefinablePred M.carrier (fun ρ =>
      ∀ u ∈ Pα.P, ZFSet.pair u (ρ 0) ∈ Pα.le →
        ¬ fsRndTreeGoodRaw M.carrier α Pα.le (apply e ξ) u) :=
    ((DefinablePred.mem_const Pα.P_mem 0).imp
      ((hPairMem.reindex (fun | 0 => 0 | _ => 1)).imp
        (hGFixed.reindex (fun _ => 0)).not)).all.of_iff fun _ _ => by
          simp only [envCons_zero]
          exact forall_congr' fun u => ⟨fun h hu => h (TransitiveModel.trans Pα.P_mem hu) hu,
            fun h _ hu => h hu⟩
  constructor
  · intro hEff K hK hpK
    let D := ZFSet.sep (fun r =>
        (ξ = ∅ ∨
         (∀ u ∈ Pα.P, ZFSet.pair u r ∈ Pα.le → ¬ fsRndTreeGood M.carrier α Pα.le (apply e ξ) u) ∨
         (fsRndTreeGood M.carrier α Pα.le (apply e ξ) r ∧
           fsRndTreeMem Pα.P Pα.le (apply e ξ) r s)) ∨
        (∀ v ∈ Pα.P, ¬ (ZFSet.pair v r ∈ Pα.le ∧ ZFSet.pair v p ∈ Pα.le))) Pα.P
    have hDM : D ∈ M.carrier := by
      have hTMFixed : DefinablePred M.carrier (fun ρ =>
          fsRndTreeMemRaw M.carrier α Pα.le (apply e ξ) (ρ 0) s) :=
        ((((((definablePred_fsRndTreeMemRaw (M := M.carrier)).spec hαM).spec Pα.le_mem).spec hτM)
          |>.reindex (fun | 0 => 1 | _ => 0)).spec (TransitiveModel.trans rndBinSeqs_mem hs))
          |>.of_iff fun _ _ => by simp only [envCons_zero, envCons_succ, Function.comp_apply]
      have hDisj1 : DefinablePred M.carrier (fun _ => ξ = ∅) := by
        by_cases h0 : ξ = ∅
        · exact (Delta0Pred.top TransitiveModel.nonempty).toDefinable.of_iff fun _ _ => by simp [h0]
        · exact (Delta0Pred.bot TransitiveModel.nonempty).toDefinable.of_iff fun _ _ => by simp [h0]
      have hRight : DefinablePred M.carrier (fun ρ =>
          ∀ v ∈ Pα.P, ¬ (ZFSet.pair v (ρ 0) ∈ Pα.le ∧ ZFSet.pair v p ∈ Pα.le)) := by
        have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
            ∀ v ∈ ρ 1, ¬ (ZFSet.pair v (ρ 0) ∈ ρ 2 ∧ ZFSet.pair v (ρ 3) ∈ ρ 2)) :=
          PureDelta0.ball 1 (((PureDelta0.pair_mem 0 1 3).and (PureDelta0.pair_mem 0 4 3)).not)
        exact (hRaw.toDefinable1 (M := M.carrier) [Pα.P, Pα.le, p]
          (by simp [Pα.P_mem, Pα.le_mem, TransitiveModel.trans Pα.P_mem hp])).of_iff
          fun _ _ => by
            simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
              List.getD_cons_succ]
      refine TransitiveModel.sep_mem_of_definable
        (((hDisj1.or (hNoGFixed.or (hGFixed.and hTMFixed))).or hRight).of_iff fun _ _ => ?_)
        Pα.P_mem
      refine or_congr_left (or_congr_right (or_congr ?_ ?_))
      · exact forall_congr' fun u => imp_congr_right fun _ => imp_congr_right fun _ =>
          not_congr (fsRndTreeGood_iff_raw hα2 hτ).symm
      · exact and_congr (fsRndTreeGood_iff_raw hα2 hτ).symm (fsRndTreeMem_iff_raw hα2 hτ hs).symm
    have hDDense : Pα.IsDense D := by
      intro w hw
      by_cases hComp : ∃ v ∈ Pα.P, ZFSet.pair v w ∈ Pα.le ∧ ZFSet.pair v p ∈ Pα.le
      · obtain ⟨v, hvP, hvw, hvp⟩ := hComp
        obtain ⟨r, hrP, hrv, hCases⟩ := hEff v hvP hvp
        exact ⟨r, ZFSet.mem_sep.mpr ⟨hrP, Or.inl hCases⟩, Pα.le_trans hrv hvw⟩
      · exact ⟨w, ZFSet.mem_sep.mpr ⟨hw, Or.inr fun v hv ⟨h1, h2⟩ => hComp ⟨v, hv, h1, h2⟩⟩,
          Pα.le_refl w hw⟩
    obtain ⟨r, hrK, hrD⟩ := hK.meets_dense D hDM hDDense
    rcases (ZFSet.mem_sep.mp hrD).2 with (h0 | hNotG | ⟨hG, hM⟩) | hInc
    · subst h0; rw [fsRndEffTree_empty]; exact hs
    · unfold fsRndEffTree; split_ifs with hCond
      · exfalso
        obtain ⟨u, huK, huG⟩ :=
          exists_cond_forcing_treeGood M hBookM hBookFunc hα2 hτ hK hCond.2.1 hCond.2.2
        obtain ⟨v, hvK, hvu, hvr⟩ := hK.toIsFilter.directed huK hrK
        exact hNotG v (hK.toIsFilter.subset hvK) hvr
          (fsRndTreeGood_mono (fun _ _ _ h1 h2 => Pα.le_trans h1 h2) hvu huG)
      · exact hs
    · unfold fsRndEffTree
      have hrP := hK.toIsFilter.subset hrK
      have hPrPos := (hGoodIff r hrP).mp hG K hK hrK
      have hsIn := (hMemIff r hrP).mp hM K hK hrK
      split_ifs
      · exact hsIn
      · exact hs
    · obtain ⟨v, hvK, hvr, hvp⟩ := hK.toIsFilter.directed hrK hpK
      exact (hInc v (hK.toIsFilter.subset hvK) ⟨hvr, hvp⟩).elim
  · intro hAll q hqP hqp
    obtain ⟨K, hK, hqK⟩ := exists_generic M Pα hqP
    have hpK := hK.toIsFilter.upward hqK hp hqp
    have hsEff := hAll K hK hpK
    by_cases h0 : ξ = ∅
    · exact ⟨q, hqP, Pα.le_refl q hqP, Or.inl h0⟩
    · by_cases hGoodK : rndIsPrunedTree (fsRndEvalTree (apply e ξ) (genericSet Pα K)) ∧
          0 < fsRndMeas (fsRndEvalTree (apply e ξ) (genericSet Pα K))
      · have hsEval : s ∈ fsRndEvalTree (apply e ξ) (genericSet Pα K) := by
          change s ∈ fsRndEffTree e (genericSet Pα K) ξ at hsEff
          simp only [fsRndEffTree, h0, hGoodK, ne_eq, not_false_eq_true, and_self, ↓reduceIte]
            at hsEff
          exact hsEff
        obtain ⟨_, c, hcτ, hcG⟩ := mem_fsRndEvalTree.mp hsEval
        have hcK := (mem_genericSet hK.toIsFilter.subset).mp hcG
        obtain ⟨u, huK, huG⟩ :=
          exists_cond_forcing_treeGood M hBookM hBookFunc hα2 hτ hK hGoodK.1 hGoodK.2
        obtain ⟨v, hvK, hvu, hvc⟩ := hK.toIsFilter.directed huK hcK
        obtain ⟨r, hrK, hrv, hrq⟩ := hK.toIsFilter.directed hvK hqK
        refine ⟨r, hK.toIsFilter.subset hrK, hrq, Or.inr (Or.inr
          ⟨fsRndTreeGood_mono (fun _ _ _ h1 h2 => Pα.le_trans h1 h2) (Pα.le_trans hrv hvu) huG,
           fun w hw hwr => ⟨w, hw, Pα.le_refl w hw, c, hcτ, hK.toIsFilter.subset hcK,
             Pα.le_trans hwr (Pα.le_trans hrv hvc)⟩⟩)⟩
      · let Eg := ZFSet.sep (fun r =>
            fsRndTreeGood M.carrier α Pα.le (apply e ξ) r ∨
            ∀ u ∈ Pα.P, ZFSet.pair u r ∈ Pα.le → ¬ fsRndTreeGood M.carrier α Pα.le (apply e ξ) u)
          Pα.P
        have hEgM : Eg ∈ M.carrier := by
          refine TransitiveModel.sep_mem_of_definable
            ((hGFixed.or hNoGFixed).of_iff fun _ _ => or_congr
              (fsRndTreeGood_iff_raw hα2 hτ).symm
              (forall_congr' fun u => imp_congr_right fun _ => imp_congr_right fun _ =>
                not_congr (fsRndTreeGood_iff_raw hα2 hτ).symm)) Pα.P_mem
        have hEgDense : Pα.IsDense Eg := by
          intro w hw
          by_cases hEx : ∃ u ∈ Pα.P, ZFSet.pair u w ∈ Pα.le ∧
              fsRndTreeGood M.carrier α Pα.le (apply e ξ) u
          · obtain ⟨u, huP, huw, huG⟩ := hEx
            exact ⟨u, ZFSet.mem_sep.mpr ⟨huP, Or.inl huG⟩, huw⟩
          · push Not at hEx
            exact ⟨w, ZFSet.mem_sep.mpr ⟨hw, Or.inr hEx⟩, Pα.le_refl w hw⟩
        obtain ⟨r₀, hr₀K, hr₀Eg⟩ := hK.meets_dense Eg hEgM hEgDense
        obtain ⟨r, hrK, hrr₀, hrq⟩ := hK.toIsFilter.directed hr₀K hqK
        rcases (ZFSet.mem_sep.mp hr₀Eg).2 with hG | hNoG
        · exact (hGoodK ((hGoodIff r₀ (hK.toIsFilter.subset hr₀K)).mp hG K hK hr₀K)).elim
        · exact ⟨r, hK.toIsFilter.subset hrK, hrq,
            Or.inr (Or.inl fun u hu hur => hNoG u hu (Pα.le_trans hur hrr₀))⟩

/-- Semantic equivalence for `fsRndEffSub`: holds iff `fsRndEffTree e G_α ξ ⊆ fsRndEffTree e G_α η`
in every `M`-generic filter `G_α ∋ p` on `fsIterPoset M book α`. -/
theorem fsRndEffSub_iff_forall_generic (M : CTM.{u}) {book α e p ξ η : ZFSet.{u}}
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
    (hα2 : α ∈ aleph2In M.carrier)
    (heFunc : ZFSet.IsFunc (aleph1In M.carrier) (fsRndTreeNames M.carrier α) e)
    (hp : p ∈ fsDomain M.carrier α) (hξ : ξ ∈ aleph1In M.carrier) (hη : η ∈ aleph1In M.carrier) :
    let hαIns : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
      ZFSet.mem_insert_of_mem _ hα2
    let Pα := fsIterPoset M.carrier book hBookM hBookFunc α hαIns
    fsRndEffSub M.carrier α (fsIterLe M.carrier book α) e p ξ η ↔
      ∀ K : Set ZFSet.{u}, IsGeneric Pα K → p ∈ K →
        fsRndEffTree e (genericSet Pα K) ξ ⊆ fsRndEffTree e (genericSet Pα K) η := by
  let hαIns : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
    ZFSet.mem_insert_of_mem _ hα2
  let Pα := fsIterPoset M.carrier book hBookM hBookFunc α hαIns
  have hEffIff := fun q (hq : q ∈ fsDomain M.carrier α) ζ (hζ : ζ ∈ aleph1In M.carrier)
      s (hs : s ∈ rndBinSeqs.{u}) =>
    fsRndEffMem_iff_forall_generic M hBookM hBookFunc hα2 heFunc hq hζ hs
  constructor
  · intro hSub K hK hpK s hsξ
    have hsB : s ∈ rndBinSeqs.{u} := (fsRndEffTree_isPrunedTree e _ ξ).1.1 hsξ
    -- Find `q ∈ K` with `q ≤ p` forcing `s ∈ effTree ξ`
    obtain ⟨q, hqK, hqp, hqEff⟩ : ∃ q ∈ K, ZFSet.pair q p ∈ Pα.le ∧
        fsRndEffMem M.carrier α Pα.le e q ξ s := by
      by_cases h0 : ξ = ∅
      · exact ⟨p, hpK, Pα.le_refl p hp, fun u hu _ => ⟨u, hu, Pα.le_refl u hu, Or.inl h0⟩⟩
      · by_cases hGoodK : rndIsPrunedTree (fsRndEvalTree (apply e ξ) (genericSet Pα K)) ∧
            0 < fsRndMeas (fsRndEvalTree (apply e ξ) (genericSet Pα K))
        · have hsEval : s ∈ fsRndEvalTree (apply e ξ) (genericSet Pα K) := by
            change s ∈ fsRndEffTree e (genericSet Pα K) ξ at hsξ
            simp only [fsRndEffTree, h0, hGoodK, ne_eq, not_false_eq_true, and_self, ↓reduceIte]
              at hsξ
            exact hsξ
          obtain ⟨_, c, hcτ, hcG⟩ := mem_fsRndEvalTree.mp hsEval
          have hcK := (mem_genericSet hK.toIsFilter.subset).mp hcG
          obtain ⟨u, huK, huG⟩ := exists_cond_forcing_treeGood M hBookM hBookFunc hα2
            (apply_mem_codomain heFunc hξ) hK hGoodK.1 hGoodK.2
          obtain ⟨v, hvK, hvu, hvc⟩ := hK.toIsFilter.directed huK hcK
          obtain ⟨q, hqK, hqv, hqp⟩ := hK.toIsFilter.directed hvK hpK
          refine ⟨q, hqK, hqp, fun w hw hwq => ⟨w, hw, Pα.le_refl w hw, Or.inr (Or.inr
            ⟨fsRndTreeGood_mono (fun _ _ _ h1 h2 => Pα.le_trans h1 h2)
               (Pα.le_trans hwq (Pα.le_trans hqv hvu)) huG,
             fun z hz hzw => ⟨z, hz, Pα.le_refl z hz, c, hcτ, hK.toIsFilter.subset hcK,
               Pα.le_trans hzw (Pα.le_trans hwq (Pα.le_trans hqv hvc))⟩⟩)⟩⟩
        · have hτ := apply_mem_codomain heFunc hξ
          have hαM := TransitiveModel.trans aleph2In_mem hα2
          have hτM := TransitiveModel.trans (fsRndTreeNames_mem hαM) hτ
          have hPairMem : DefinablePred M.carrier (fun ρ => ZFSet.pair (ρ 0) (ρ 1) ∈ Pα.le) :=
            definablePred_pair_mem_const Pα.le_mem
          have hGFixed : DefinablePred M.carrier (fun ρ =>
              fsRndTreeGoodRaw M.carrier α Pα.le (apply e ξ) (ρ 0)) :=
            ((((definablePred_fsRndTreeGoodRaw (M := M.carrier)).spec hαM).spec Pα.le_mem).spec hτM)
              |>.of_iff fun _ _ => by simp only [envCons_zero, envCons_succ]
          have hNoGFixed : DefinablePred M.carrier (fun ρ =>
              ∀ u ∈ Pα.P, ZFSet.pair u (ρ 0) ∈ Pα.le →
                ¬ fsRndTreeGoodRaw M.carrier α Pα.le (apply e ξ) u) :=
            ((DefinablePred.mem_const Pα.P_mem 0).imp
              ((hPairMem.reindex (fun | 0 => 0 | _ => 1)).imp
                (hGFixed.reindex (fun _ => 0)).not)).all.of_iff fun _ _ => by
                  simp only [envCons_zero]
                  exact forall_congr' fun u =>
                    ⟨fun h hu => h (TransitiveModel.trans Pα.P_mem hu) hu, fun h _ hu => h hu⟩
          let Eg := ZFSet.sep (fun r =>
              fsRndTreeGood M.carrier α Pα.le (apply e ξ) r ∨
              ∀ u ∈ Pα.P, ZFSet.pair u r ∈ Pα.le → ¬ fsRndTreeGood M.carrier α Pα.le (apply e ξ) u)
            Pα.P
          have hEgM : Eg ∈ M.carrier :=
            TransitiveModel.sep_mem_of_definable ((hGFixed.or hNoGFixed).of_iff fun _ _ =>
              or_congr (fsRndTreeGood_iff_raw hα2 hτ).symm
                (forall_congr' fun u => imp_congr_right fun _ => imp_congr_right fun _ =>
                  not_congr (fsRndTreeGood_iff_raw hα2 hτ).symm)) Pα.P_mem
          have hEgDense : Pα.IsDense Eg := by
            intro w hw
            by_cases hEx : ∃ u ∈ Pα.P, ZFSet.pair u w ∈ Pα.le ∧
                fsRndTreeGood M.carrier α Pα.le (apply e ξ) u
            · obtain ⟨u, huP, huw, huG⟩ := hEx
              exact ⟨u, ZFSet.mem_sep.mpr ⟨huP, Or.inl huG⟩, huw⟩
            · push Not at hEx
              exact ⟨w, ZFSet.mem_sep.mpr ⟨hw, Or.inr hEx⟩, Pα.le_refl w hw⟩
          obtain ⟨r₀, hr₀K, hr₀Eg⟩ := hK.meets_dense Eg hEgM hEgDense
          obtain ⟨q, hqK, hqr₀, hqp⟩ := hK.toIsFilter.directed hr₀K hpK
          rcases (ZFSet.mem_sep.mp hr₀Eg).2 with hG | hNoG
          · exact (hGoodK ((fsRndTreeGood_iff_forall_generic M hBookM hBookFunc hα2 hτ
              (hK.toIsFilter.subset hr₀K)).mp hG K hK hr₀K)).elim
          · exact ⟨q, hqK, hqp, fun w hw hwq => ⟨w, hw, Pα.le_refl w hw,
              Or.inr (Or.inl fun u hu huw =>
                hNoG u hu (Pα.le_trans huw (Pα.le_trans hwq hqr₀)))⟩⟩
    exact (hEffIff q (hK.toIsFilter.subset hqK) η hη s hsB).mp
      (hSub s hsB q (hK.toIsFilter.subset hqK) hqp hqEff) K hK hqK
  · intro hAll s hs q hqP hqp hqξ
    exact (hEffIff q hqP η hη s hs).mpr fun K hK hqK =>
      hAll K hK (hK.toIsFilter.upward hqK hp hqp) ((hEffIff q hqP ξ hξ s hs).mp hqξ K hK hqK)

end TreeSpec

end TopologyByExample.Forcing
