/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.PowersUnderCH
public import TopologyByExample.Forcing.Combinatorics.ClosingChain
public import TopologyByExample.Forcing.Definability.PureToDefinable
public import TopologyByExample.Forcing.Iteration.CS.Aleph2CC
public import TopologyByExample.Forcing.Iteration.CS.Cofinal
public import TopologyByExample.Forcing.Iteration.CS.ExtensionProperty
public import TopologyByExample.Forcing.Iteration.CS.KappaCC
public import TopologyByExample.Forcing.Iteration.CS.LimitStep
public import TopologyByExample.Forcing.Iteration.CS.Poset
public import TopologyByExample.Forcing.Iteration.CS.Proper
public import TopologyByExample.Forcing.Iteration.CS.Recursion
public import TopologyByExample.Forcing.Iteration.CS.Reflect
public import TopologyByExample.Forcing.Iteration.CS.Restrict
public import TopologyByExample.Forcing.Iteration.CS.SubmodelNames
public import TopologyByExample.Forcing.Iteration.CS.Successor
public import TopologyByExample.Forcing.Iteration.MixNames
public import TopologyByExample.Forcing.Iteration.TwoStep.CanonicalNames
public import TopologyByExample.Forcing.Iteration.TwoStep.Generic
public import TopologyByExample.Forcing.Iteration.TwoStep.Poset
public import TopologyByExample.Forcing.Iteration.TwoStep.Proper
public import TopologyByExample.Forcing.Preservation.KappaCC
public import TopologyByExample.Forcing.Proper.GenericSubmodel
public import TopologyByExample.Forcing.Proper.GenericSubmodelIso
public import TopologyByExample.Forcing.Proper.HThetaExtension
public import TopologyByExample.Forcing.Proper.HThetaTruth
public import TopologyByExample.Forcing.Proper.IsomorphicSubmodels
public import TopologyByExample.Forcing.Proper.SkolemHullFamily
public import TopologyByExample.Forcing.Sentences.Blocks
public import TopologyByExample.Forcing.Submodels.FiniteCharacter

/-!
# Proper posets and countable sets closed under a function

Let `μ` be the union of the set of conditions of a poset and its power set. The poset is proper if
and only if some function, which assigns a countable subset of `μ` to every finite sequence in `μ`,
has the following property. For every countable set `X ⊆ μ` which is closed under the function,
every condition in `X` is extended by a condition which is generic over `X`.

This file was written by Gemini (Google's AI model) and refactored by
Antigravity (Google's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

section

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- For `μ = poset.P ∪ 𝒫^M(poset.P)`, `g` is a function on `finSeqs μ` assigning countable subsets
of `μ` such that every countable `X ⊆ μ` closed under `g` admits an `(X, poset)`-generic condition
`q ≤ p` for every `p ∈ poset.P ∩ X`. -/
def IsClubProperWitness (M : Set ZFSet.{u}) [TransitiveModel M] (poset : ForcingPoset M)
    (g : ZFSet.{u}) : Prop :=
  let μ := poset.P ∪ TransitiveModel.powersetIn M poset.P
  IsFunction g ∧ dom g = finSeqs μ ∧
  (∀ s ∈ finSeqs μ, apply g s ⊆ μ ∧ IsCountableIn M (apply g s)) ∧
  ∀ X ∈ M, X ⊆ μ → IsCountableIn M X →
    (∀ s ∈ finSeqs X, apply g s ⊆ X) →
    ∀ p ∈ poset.P, p ∈ X →
      ∃ q ∈ poset.P, poset.Le q p ∧ IsNGenericIn M poset X q

private theorem isProperIn_to_clubProperWitness (poset : ForcingPoset M)
    (hProp : IsProperIn M poset) : ∃ g ∈ M, IsClubProperWitness M poset g := by
  have hTrans := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hPowM : TransitiveModel.powersetIn M poset.P ∈ M :=
    TransitiveModel.powersetIn_mem poset.P_mem
  let μ := poset.P ∪ TransitiveModel.powersetIn M poset.P
  have hμM : μ ∈ M := TransitiveModel.union_mem poset.P_mem hPowM
  have hFSμM : finSeqs μ ∈ M := finSeqs_mem_of_mem hμM
  have hPackM : insert poset.P (insert poset.le
      (insert (TransitiveModel.powersetIn M poset.P) (insert (aleph1In M) ∅))) ∈ M :=
    TransitiveModel.insert_mem poset.P_mem (TransitiveModel.insert_mem poset.le_mem
      (TransitiveModel.insert_mem hPowM (TransitiveModel.insert_mem aleph1In_mem
        (TransitiveModel.empty_mem M))))
  obtain ⟨θ, hθM, hθReg, _, hPackH⟩ := exists_regular_uncountable_cardinal_with hPackM
  have hHTrans := heredCardLtIn_isTransitive hθM hθReg.1
  have hPH : poset.P ∈ heredCardLtIn M θ := hHTrans _ hPackH (ZFSet.mem_insert _ _)
  have hLeH : poset.le ∈ heredCardLtIn M θ :=
    hHTrans _ hPackH (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert _ _))
  have hPowH : TransitiveModel.powersetIn M poset.P ∈ heredCardLtIn M θ :=
    hHTrans _ hPackH (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert _ _)))
  have h1H : aleph1In M ∈ heredCardLtIn M θ :=
    hHTrans _ hPackH (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _
      (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert _ _))))
  have h1θ : aleph1In M ∈ θ := by
    have h1Ord := isOrdinal_aleph1In (M := M)
    obtain ⟨_, κ, hκθ, htcInj⟩ := (mem_heredCardLtIn hθM hθReg.1).mp h1H
    have h1Inj : HasInjectionIn M (aleph1In M) κ :=
      hasInjectionIn_trans aleph1In_mem (tc_mem aleph1In_mem) (hTrans hθM hκθ)
        (hasInjectionIn_of_subset aleph1In_mem (subset_tc _)) htcInj
    rcases ZFSet.IsOrdinal.mem_trichotomous h1Ord (hθReg.1.1.mem hκθ) with hlt | rfl | hgt
    · exact hθReg.1.1.isTransitive _ hκθ hlt
    · exact hκθ
    · exact (isCardinalIn_aleph1In.2 κ hgt h1Inj).elim
  let H := heredCardLtIn M θ
  have hHM : H ∈ M := heredCardLtIn_mem hθM
  obtain ⟨R, hRM, hWO⟩ := exists_strictWellOrder_mem hHM
  let B : ZFSet.{u} := {poset.P, poset.le}
  have hBM : B ∈ M := TransitiveModel.upair_mem poset.P_mem poset.le_mem
  have hBH : B ⊆ H := fun z hz => by
    rcases ZFSet.mem_pair.mp hz with rfl | rfl <;> assumption
  have hμH : μ ⊆ H := fun z hz => by
    rcases ZFSet.mem_union.mp hz with hz1 | hz2
    · exact hHTrans _ hPH hz1
    · exact hHTrans _ hPowH hz2
  have hSkDef := definable2_skolemHull hHM hRM
  have hAppDef : Definable2 M (fun s Y => Y = skolemHull H R (ran s ∪ B) ∩ μ) := by
    have hUDef : Definable2 M (fun s U => U = ran s ∪ B) := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          (∀ z ∈ ρ 1, z ∈ ran (ρ 0) ∨ z ∈ ρ 2) ∧
          (∀ z ∈ ran (ρ 0), z ∈ ρ 1) ∧ ρ 2 ⊆ ρ 1) :=
        (PureDelta0.ball 1 ((PureDelta0.mem_ran 0 1).or (PureDelta0.mem 0 3))).and
          ((PureDelta0.ball_ran 0 (PureDelta0.mem 0 2)).and (PureDelta0.subset 2 1))
      refine (((hRaw.toDefinablePred (M := M)).reindex
        (fun | 0 => 1 | 1 => 2 | _ => 0)).spec hBM).of_iff fun ρ _ => ?_
      simp only [Function.comp_apply, envCons_zero, envCons_succ]
      constructor
      · rintro ⟨h1, h2, h3⟩; ext z; rw [ZFSet.mem_union]
        exact ⟨h1 z, fun h => h.elim (h2 z) (fun h => h3 h)⟩
      · intro hEq; rw [hEq]
        exact ⟨fun z hz => ZFSet.mem_union.mp hz,
          fun _ hz => ZFSet.mem_union.mpr (Or.inl hz),
          fun _ hz => ZFSet.mem_union.mpr (Or.inr hz)⟩
    have hIDef : Definable2 M (fun K Y => Y = K ∩ μ) := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          (∀ z ∈ ρ 1, z ∈ ρ 0 ∧ z ∈ ρ 2) ∧ ∀ z ∈ ρ 0, z ∈ ρ 2 → z ∈ ρ 1) :=
        (PureDelta0.ball 1 ((PureDelta0.mem 0 1).and (PureDelta0.mem 0 3))).and
          (PureDelta0.ball 0 ((PureDelta0.mem 0 3).imp (PureDelta0.mem 0 2)))
      refine (((hRaw.toDefinablePred (M := M)).reindex
        (fun | 0 => 1 | 1 => 2 | _ => 0)).spec hμM).of_iff fun ρ _ => ?_
      simp only [Function.comp_apply, envCons_zero, envCons_succ]
      constructor
      · rintro ⟨h1, h2⟩; ext z; rw [ZFSet.mem_inter]; exact ⟨h1 z, fun ⟨a, b⟩ => h2 z a b⟩
      · intro hEq; rw [hEq]
        exact ⟨fun z hz => ZFSet.mem_inter.mp hz, fun z a b => ZFSet.mem_inter.mpr ⟨a, b⟩⟩
    have h1 : DefinablePred M (fun ρ =>
        ∃ U ∈ M, U = ran (ρ 0) ∪ B ∧ ∃ K ∈ M, K = skolemHull H R U ∧ ρ 1 = K ∩ μ) :=
      DefinablePred.ex ((hUDef.reindex (fun | 0 => 1 | _ => 0)).and
        (DefinablePred.ex ((hSkDef.reindex (fun | 0 => 1 | _ => 0)).and
          (hIDef.reindex (fun | 0 => 0 | _ => 3)))))
    refine h1.of_iff fun ρ hρ => ?_
    constructor
    · rintro ⟨U, _, rfl, K, _, rfl, hEq⟩; exact hEq
    · intro hEq
      have hUM : ran (ρ 0) ∪ B ∈ M := TransitiveModel.union_mem (ran_mem (hρ 0)) hBM
      exact ⟨ran (ρ 0) ∪ B, hUM, rfl, skolemHull H R (ran (ρ 0) ∪ B),
        skolemHull_mem_general hHM hRM hUM, rfl, hEq⟩
  obtain ⟨g, hgM, hgFn, hgDom, hgApp⟩ := mkFuncIn_mem hFSμM
    (fun s hs => TransitiveModel.inter_mem
      (skolemHull_mem_general hHM hRM (TransitiveModel.union_mem (ran_mem (hTrans hFSμM hs)) hBM))
      hμM) hAppDef
  refine ⟨g, hgM, hgFn, hgDom, fun s hs => ?_, fun X hXM hXSub hXCnt hXCl p hpP hpX => ?_⟩
  · rw [hgApp s hs]
    have hsM := hTrans hFSμM hs
    have hRanSubμ : ran s ⊆ μ := fun z hz => by
      obtain ⟨_, _, hsF⟩ := mem_finSeqs.mp hs
      obtain ⟨_, hjz⟩ := mem_ran.mp hz
      exact (ZFSet.pair_mem_prod.mp (hsF.1 hjz)).2
    have hRanCnt : IsCountableIn M (ran s) := by
      obtain ⟨m, hmW, hsF⟩ := mem_finSeqs.mp hs
      have hmM := hTrans hW hmW
      have hSurj : HasSurjectionIn M m (ran s) :=
        ⟨s, hsM, ⟨fun pr hpr => by
            obtain ⟨j, hj, y, _, rfl⟩ := ZFSet.mem_prod.mp (hsF.1 hpr)
            exact ZFSet.pair_mem_prod.mpr ⟨hj, mem_ran.mpr ⟨j, hpr⟩⟩, hsF.2⟩,
          fun y hy =>
            let ⟨j, hjy⟩ := mem_ran.mp hy
            ⟨j, (ZFSet.pair_mem_prod.mp (hsF.1 hjy)).1, hjy⟩⟩
      exact isCountableIn_of_hasSurjectionIn (ran_mem hsM) hmM hSurj
        (hasInjectionIn_of_subset hmM (isOrdinal_omega.isTransitive _ hmW))
    have hBCnt : IsCountableIn M B := isCountableIn_upair poset.P_mem poset.le_mem
    have hUcnt : IsCountableIn M (ran s ∪ B) :=
      isCountableIn_union (ran_mem hsM) hBM hRanCnt hBCnt
    have hUM : ran s ∪ B ∈ M := TransitiveModel.union_mem (ran_mem hsM) hBM
    have hUH : ran s ∪ B ⊆ H := fun z hz => (ZFSet.mem_union.mp hz).elim
      (fun h => hμH (hRanSubμ h)) (fun h => hBH h)
    have hSkCnt := isCountableIn_skolemHull hHM hRM hUM hUH hWO hUcnt
    exact ⟨fun _ hz => (ZFSet.mem_inter.mp hz).2,
      isCountableIn_of_subset (TransitiveModel.inter_mem (skolemHull_mem_general hHM hRM hUM) hμM)
        (skolemHull_mem_general hHM hRM hUM) (fun _ hz => (ZFSet.mem_inter.mp hz).1) hSkCnt⟩
  · let N := skolemHull H R (X ∪ B)
    have hXBM : X ∪ B ∈ M := TransitiveModel.union_mem hXM hBM
    have hXBH : X ∪ B ⊆ H := fun z hz => (ZFSet.mem_union.mp hz).elim
      (fun h => hμH (hXSub h)) (fun h => hBH h)
    have hNM : N ∈ M := skolemHull_mem_general hHM hRM hXBM
    have hNEl : IsCountableElemSubmodel M N H :=
      ⟨hNM, isCountableIn_skolemHull hHM hRM hXBM hXBH hWO
        (isCountableIn_union hXM hBM hXCnt (isCountableIn_upair poset.P_mem poset.le_mem)),
       skolemHull_subset_ambient, fun φ ρ hρ => skolemHull_realize_iff hWO φ ρ hρ⟩
    have hPN : poset.P ∈ N := skolemHull_subset_base hXBH
      (ZFSet.mem_union.mpr (Or.inr (ZFSet.mem_pair.mpr (Or.inl rfl))))
    have hLeN : poset.le ∈ N := skolemHull_subset_base hXBH
      (ZFSet.mem_union.mpr (Or.inr (ZFSet.mem_pair.mpr (Or.inr rfl))))
    have hpN : p ∈ N := skolemHull_subset_base hXBH (ZFSet.mem_union.mpr (Or.inl hpX))
    obtain ⟨q, hqP, hqp, hqGen⟩ := hProp θ hθM hθReg h1θ hPowH N hNEl hPN hLeN p hpP hpN
    have hNInterμ : N ∩ μ = X := ZFSet.ext fun z => by
      rw [ZFSet.mem_inter]
      constructor
      · rintro ⟨hzN, hzμ⟩
        obtain ⟨s, hsX, hzs⟩ := skolemHull_finite_char (fun _ h => hμH (hXSub h)) hBH z hzN
        have hsμ : s ∈ finSeqs μ := by
          obtain ⟨m, hmW, hsF⟩ := mem_finSeqs.mp hsX
          exact mem_finSeqs.mpr ⟨m, hmW, ⟨fun pr hpr =>
            let ⟨j, hj, y, hy, hE⟩ := ZFSet.mem_prod.mp (hsF.1 hpr)
            hE ▸ ZFSet.pair_mem_prod.mpr ⟨hj, hXSub hy⟩, hsF.2⟩⟩
        exact hXCl s hsX (hgApp s hsμ ▸ ZFSet.mem_inter.mpr ⟨hzs, hzμ⟩)
      · intro hzX
        exact ⟨skolemHull_subset_base hXBH (ZFSet.mem_union.mpr (Or.inl hzX)), hXSub hzX⟩
    refine ⟨q, hqP, hqp, hqP, fun D hDX hDSub hDDense r hrq => ?_⟩
    have hDN : D ∈ N := (ZFSet.mem_inter.mp (hNInterμ.symm ▸ hDX)).1
    obtain ⟨a, haDN, hCompat⟩ := hqGen.2 D hDN hDSub hDDense r hrq
    obtain ⟨haD, haN⟩ := ZFSet.mem_inter.mp haDN
    have haX : a ∈ X :=
      hNInterμ ▸ ZFSet.mem_inter.mpr ⟨haN, ZFSet.mem_union.mpr (Or.inl (hDSub haD))⟩
    exact ⟨a, ZFSet.mem_inter.mpr ⟨haD, haX⟩, hCompat⟩

theorem clubProperWitness_mem_heredCardLtIn (poset : ForcingPoset M)
    {θ g : ZFSet.{u}} (hθM : θ ∈ M) (hθReg : IsRegularCardinalIn M θ)
    (hWθ : ZFSet.omega.{u} ∈ θ) (hPH : poset.P ∈ heredCardLtIn M θ)
    (hPowH : TransitiveModel.powersetIn M poset.P ∈ heredCardLtIn M θ)
    (hgM : g ∈ M) (hgWit : IsClubProperWitness M poset g) :
    g ∈ heredCardLtIn M θ := by
  have hTrans := TransitiveModel.trans (M := M)
  have hHTrans := heredCardLtIn_isTransitive hθM hθReg.1
  let μ := poset.P ∪ TransitiveModel.powersetIn M poset.P
  have hμM : μ ∈ M := TransitiveModel.union_mem poset.P_mem
    (TransitiveModel.powersetIn_mem poset.P_mem)
  have hFSμM : finSeqs μ ∈ M := finSeqs_mem_of_mem hμM
  have hμH : μ ∈ heredCardLtIn M θ := union_mem_heredCardLtIn hθM hθReg hWθ hPH hPowH
  have hFSμH : finSeqs μ ∈ heredCardLtIn M θ := finSeqs_mem_heredCardLtIn hθM hθReg hWθ hμH
  obtain ⟨hgFn, hgDom, hgVals, _⟩ := hgWit
  have hgSubH : g ⊆ heredCardLtIn M θ := fun pr hpr => by
    obtain ⟨s, y, rfl⟩ := hgFn.1 pr hpr
    have hsFS : s ∈ finSeqs μ := hgDom ▸ mem_dom.mpr ⟨y, hpr⟩
    have hyEq : y = apply g s := (apply_eq_of_mem hgFn hpr).symm
    have hsH : s ∈ heredCardLtIn M θ := hHTrans _ hFSμH hsFS
    have hyM : y ∈ M := hTrans (ran_mem hgM) (mem_ran.mpr ⟨s, hpr⟩)
    have hyH : y ∈ heredCardLtIn M θ :=
      mem_heredCardLtIn_of_subset hθM hθReg hWθ hyM
        (fun z hz => hHTrans _ hμH ((hgVals s hsFS).1 (hyEq ▸ hz)))
        ⟨ZFSet.omega, hWθ, hyEq ▸ (hgVals s hsFS).2⟩
    exact pair_mem_heredCardLtIn hθM hθReg hWθ hsH hyH
  obtain ⟨κ, hκθ, hFSInj⟩ := exists_mem_hasInjectionIn_of_mem_heredCardLtIn hθM hθReg.1 hFSμH
  have hgInjFS : HasInjectionIn M g (finSeqs μ) := by
    let proj := ZFSet.sep (fun pr => ∃ s ∈ finSeqs μ, ∃ u ∈ g,
        u = ZFSet.pair s (apply g s) ∧ pr = ZFSet.pair u s) (ZFSet.prod g (finSeqs μ))
    have hProjM : proj ∈ M := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ s ∈ ρ 1, ∃ u ∈ ρ 2,
            (∃ y ∈ ran (ρ 2), ZFSet.pair s y ∈ ρ 2 ∧ u = ZFSet.pair s y) ∧
            ρ 0 = ZFSet.pair u s) :=
        PureDelta0.bex 1 (PureDelta0.bex 3
          ((PureDelta0.bex_ran 4
              ((PureDelta0.pair_mem 2 0 5).and (PureDelta0.isPair 2 0 1))).and
            (PureDelta0.isPair 0 1 2)))
      exact TransitiveModel.sep_mem_of_definable
        ((hRaw.toDefinable1 [finSeqs μ, g] fun z hz => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl <;> assumption).of_iff fun ρ _ => by
            simp only [envCons_zero, envCons_succ, envOfList,
              List.getD_cons_zero, List.getD_cons_succ]
            refine exists_congr fun s => and_congr_right fun hs =>
              exists_congr fun u => and_congr_right fun _ => and_congr_left fun _ => ?_
            have hpa := pair_apply_mem hgFn (hgDom.symm ▸ hs)
            exact ⟨fun ⟨y, _, hsy, hu⟩ => hu.trans (by rw [apply_eq_of_mem hgFn hsy]),
              fun hu => ⟨apply g s, mem_ran.mpr ⟨s, hpa⟩, hpa, hu⟩⟩)
        (TransitiveModel.prod_mem hgM hFSμM)
    refine ⟨proj, hProjM, ⟨ZFSet.sep_subset, fun u hu => ?_⟩, fun u₁ _ u₂ _ s _ h1 h2 => ?_⟩
    · obtain ⟨s, y, rfl⟩ := hgFn.1 u hu
      have hsFS : s ∈ finSeqs μ := hgDom ▸ mem_dom.mpr ⟨y, hu⟩
      have hyEq : y = apply g s := (apply_eq_of_mem hgFn hu).symm
      refine ⟨s, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hu, hsFS⟩, s, hsFS, _, hu,
        hyEq ▸ rfl, rfl⟩, fun s' hs' => ?_⟩
      obtain ⟨_, s₁, _, u₁, _, hu1, hp1⟩ := ZFSet.mem_sep.mp hs'
      obtain ⟨huEq, hsEq⟩ := ZFSet.pair_inj.mp hp1
      subst huEq; subst hsEq
      exact (ZFSet.pair_inj.mp hu1).1.symm
    · obtain ⟨_, s₁, _, u₁', _, hu1, hp1⟩ := ZFSet.mem_sep.mp h1
      obtain ⟨_, s₂, _, u₂', _, hu2, hp2⟩ := ZFSet.mem_sep.mp h2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2
      rw [hu1, hu2]
  exact mem_heredCardLtIn_of_subset hθM hθReg hWθ hgM hgSubH
    ⟨κ, hκθ, hasInjectionIn_trans hgM hFSμM (hTrans hθM hκθ) hgInjFS hFSInj⟩

theorem elemSubmodel_finSeq_mem {θ N s : ZFSet.{u}}
    (hθM : θ ∈ M) (hθReg : IsRegularCardinalIn M θ) (hWθ : ZFSet.omega.{u} ∈ θ)
    (hEl : IsElemSubmodel (heredCardLtIn M θ) N) (hNe : ∃ a, a ∈ N)
    (hs : s ∈ finSeqs N) : s ∈ N := by
  obtain ⟨m, hmW, hsF⟩ := mem_finSeqs.mp hs
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hmW
  induction k generalizing s with
  | zero =>
    have hs0 : s = ∅ := ZFSet.ext fun z => by
      simp only [ZFSet.notMem_empty, iff_false]
      intro hz
      obtain ⟨j, hj, _, _, rfl⟩ := ZFSet.mem_prod.mp (hsF.1 hz)
      exact ZFSet.notMem_empty _ hj
    rw [hs0]
    exact elemSubmodel_empty_mem hθM hθReg hWθ hEl hNe
  | succ r ih =>
    let t' := restrict s (zfNat.{u} r)
    have ht'F : ZFSet.IsFunc (zfNat.{u} r) N t' :=
      ⟨fun pr hpr => by
         obtain ⟨hpt, j, hj, v, rfl⟩ := mem_restrict.mp hpr
         exact ZFSet.pair_mem_prod.mpr ⟨hj, (ZFSet.pair_mem_prod.mp (hsF.1 hpt)).2⟩,
       fun j hj => by
         obtain ⟨v, hjv, hu⟩ := hsF.2 j (ZFSet.mem_insert_of_mem _ hj)
         exact ⟨v, pair_mem_restrict.mpr ⟨hjv, hj⟩,
           fun v' hv' => hu v' (pair_mem_restrict.mp hv').1⟩⟩
    have ht'N : t' ∈ N :=
      ih (mem_finSeqs.mpr ⟨_, zfNat_mem_omega r, ht'F⟩) (zfNat_mem_omega r) ht'F
    have hrN : zfNat.{u} r ∈ N :=
      elemSubmodel_omega_subset hθM hθReg hWθ hEl hNe (zfNat_mem_omega r)
    have hvrN : apply s (zfNat.{u} r) ∈ N :=
      apply_mem_codomain hsF (zfNat_mem_iff.mpr (Nat.lt_succ_self r))
    have hprN : ZFSet.pair (zfNat.{u} r) (apply s (zfNat.{u} r)) ∈ N :=
      elemSubmodel_pair_mem hθM hθReg hWθ hEl hrN hvrN
    have htEq : s = insert (ZFSet.pair (zfNat.{u} r) (apply s (zfNat.{u} r))) t' := by
      ext z; rw [ZFSet.mem_insert_iff, mem_restrict]
      constructor
      · intro hz
        obtain ⟨j, hj, v, _, rfl⟩ := ZFSet.mem_prod.mp (hsF.1 hz)
        obtain ⟨j', rfl⟩ := mem_omega_iff.mp
          (isOrdinal_omega.isTransitive.mem_trans hj (zfNat_mem_omega (r + 1)))
        rcases Nat.eq_or_lt_of_le (Nat.lt_succ_iff.mp (zfNat_mem_iff.mp hj)) with rfl | hlt
        · exact Or.inl (by rw [apply_eq_of_mem (isFunction_of_isFunc hsF) hz])
        · exact Or.inr ⟨hz, zfNat j', zfNat_mem_iff.mpr hlt, v, rfl⟩
      · rintro (rfl | ⟨hz, _⟩)
        · exact pair_apply_mem (isFunction_of_isFunc hsF)
            ((dom_eq_of_isFunc hsF).symm ▸ zfNat_mem_iff.mpr (Nat.lt_succ_self r))
        · exact hz
    rw [htEq]
    exact elemSubmodel_insert_mem hθM hθReg hWθ hEl hprN ht'N

theorem elemSubmodel_powersetIn_mem {θ N A : ZFSet.{u}}
    (hθM : θ ∈ M) (hθReg : IsRegularCardinalIn M θ)
    (hEl : IsElemSubmodel (heredCardLtIn M θ) N)
    (hAM : A ∈ M) (hAN : A ∈ N) (hPowH : TransitiveModel.powersetIn M A ∈ heredCardLtIn M θ) :
    TransitiveModel.powersetIn M A ∈ N := by
  have hHTrans := heredCardLtIn_isTransitive hθM hθReg.1
  have hAH : A ∈ heredCardLtIn M θ := hEl.1 hAN
  have hPF : PureFormula (fun T ρ =>
      (∀ y ∈ ρ 0, y ⊆ ρ 1) ∧ ∀ y ∈ T, y ⊆ ρ 1 → y ∈ ρ 0) :=
    (PureDelta0.ball 0 (PureDelta0.subset 0 2)).toPureFormula.and
      (PureFormula.all ((PureDelta0.subset 0 2).toPureFormula.imp
        (PureDelta0.mem 0 1).toPureFormula))
  obtain ⟨φ, hφ⟩ := hPF
  refine elemSubmodel_mem_of_unique_def hEl (φ := φ) (ρ := fun _ => A)
    (fun _ => hAN) hPowH fun B hBH => ?_
  rw [hφ { z | z ∈ heredCardLtIn M θ } (fun _ _ hu hv => hHTrans _ hu hv) (envCons B _)
    (fun i => by cases i <;> [exact hBH; exact hAH])]
  simp only [envCons_zero, envCons_succ, Set.mem_ofPred_eq]
  constructor
  · rintro ⟨h1, h2⟩; ext y; rw [TransitiveModel.mem_powersetIn hAM]
    exact ⟨fun hy => ⟨((mem_heredCardLtIn hθM hθReg.1).mp (hHTrans _ hBH hy)).1, h1 y hy⟩,
      fun ⟨hyM, hySub⟩ =>
        h2 y (subset_mem_heredCardLtIn_of_mem hθM hθReg.1 hyM hAH hySub) hySub⟩
  · rintro rfl
    exact ⟨fun y hy => ((TransitiveModel.mem_powersetIn hAM).mp hy).2,
      fun y hyH hySub => (TransitiveModel.mem_powersetIn hAM).mpr
        ⟨((mem_heredCardLtIn hθM hθReg.1).mp hyH).1, hySub⟩⟩

theorem elemSubmodel_finSeqs_mem {θ N μ : ZFSet.{u}}
    (hθM : θ ∈ M) (hθReg : IsRegularCardinalIn M θ) (hWθ : ZFSet.omega.{u} ∈ θ)
    (hEl : IsElemSubmodel (heredCardLtIn M θ) N) (hμN : μ ∈ N) (hWN : ZFSet.omega.{u} ∈ N) :
    finSeqs μ ∈ N := by
  have hHTrans := heredCardLtIn_isTransitive hθM hθReg.1
  have hμH : μ ∈ heredCardLtIn M θ := hEl.1 hμN
  have hWH : ZFSet.omega.{u} ∈ heredCardLtIn M θ := omega_mem_heredCardLtIn hθM hθReg.1 hWθ
  have hFSμH : finSeqs μ ∈ heredCardLtIn M θ := finSeqs_mem_heredCardLtIn hθM hθReg hWθ hμH
  have hPF : PureFormula (fun T ρ =>
      (∀ s ∈ ρ 0, ∃ m ∈ ρ 2, ZFSet.IsFunc m (ρ 1) s) ∧
      ∀ s ∈ T, (∃ m ∈ ρ 2, ZFSet.IsFunc m (ρ 1) s) → s ∈ ρ 0) :=
    (PureDelta0.ball 0 (PureDelta0.bex 3 (PureDelta0.isFunc 0 3 1))).toPureFormula.and
      (PureFormula.all ((PureDelta0.bex 3 (PureDelta0.isFunc 0 3 1)).toPureFormula.imp
        (PureDelta0.mem 0 1).toPureFormula))
  obtain ⟨φ, hφ⟩ := hPF
  refine elemSubmodel_mem_of_unique_def hEl (φ := φ)
    (ρ := fun | 0 => μ | _ => ZFSet.omega.{u})
    (fun i => by cases i <;> [exact hμN; exact hWN]) hFSμH fun A hAH => ?_
  rw [hφ { z | z ∈ heredCardLtIn M θ } (fun _ _ hu hv => hHTrans _ hu hv) (envCons A _)
    (fun i => by rcases i with _ | _ | _ <;> [exact hAH; exact hμH; exact hWH])]
  simp only [envCons_zero, envCons_succ, Set.mem_ofPred_eq]
  constructor
  · rintro ⟨h1, h2⟩; ext s; rw [mem_finSeqs]
    exact ⟨h1 s, fun ⟨m, hmW, hsF⟩ =>
      h2 s (hHTrans _ hFSμH (mem_finSeqs.mpr ⟨m, hmW, hsF⟩)) ⟨m, hmW, hsF⟩⟩
  · rintro rfl
    exact ⟨fun s hs => mem_finSeqs.mp hs, fun s _ h => mem_finSeqs.mpr h⟩

private theorem clubProperWitness_to_isProperIn (poset : ForcingPoset M)
    {g : ZFSet.{u}} (hgM : g ∈ M) (hgWit : IsClubProperWitness M poset g) :
    IsProperIn M poset := by
  have hPowM : TransitiveModel.powersetIn M poset.P ∈ M :=
    TransitiveModel.powersetIn_mem poset.P_mem
  let μ := poset.P ∪ TransitiveModel.powersetIn M poset.P
  have hμM : μ ∈ M := TransitiveModel.union_mem poset.P_mem hPowM
  intro θ hθM hθReg h1θ hPowH N hNEl hPN hLeN p hpP hpN
  have hWθ : ZFSet.omega.{u} ∈ θ :=
    hθReg.1.1.isTransitive.mem_trans omega_mem_aleph1In h1θ
  have hHTrans := heredCardLtIn_isTransitive hθM hθReg.1
  have hPH : poset.P ∈ heredCardLtIn M θ := hNEl.2.2.1 hPN
  have hWH : ZFSet.omega.{u} ∈ heredCardLtIn M θ := omega_mem_heredCardLtIn hθM hθReg.1 hWθ
  have hWN : ZFSet.omega.{u} ∈ N := elemSubmodel_omega_mem hθM hθReg hWθ hNEl.2.2 ⟨poset.P, hPN⟩
  have hPowN : TransitiveModel.powersetIn M poset.P ∈ N :=
    elemSubmodel_powersetIn_mem hθM hθReg hNEl.2.2 poset.P_mem hPN hPowH
  have hμN : μ ∈ N := elemSubmodel_union_mem hθM hθReg hWθ hNEl.2.2 hPN hPowN
  have hμH : μ ∈ heredCardLtIn M θ := hNEl.2.2.1 hμN
  have hFSμN : finSeqs μ ∈ N := elemSubmodel_finSeqs_mem hθM hθReg hWθ hNEl.2.2 hμN hWN
  have hgH : g ∈ heredCardLtIn M θ :=
    clubProperWitness_mem_heredCardLtIn poset hθM hθReg hWθ hPH hPowH hgM hgWit
  have hInjW (aIdx wIdx fIdx : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      IsInjection (ρ aIdx) (ρ wIdx) (ρ fIdx)) :=
    ((PureDelta0.isFunc aIdx wIdx fIdx).and
      (PureDelta0.ball aIdx (PureDelta0.ball (aIdx + 1) (PureDelta0.ball (wIdx + 2)
        ((PureDelta0.pair_mem 2 0 (fIdx + 3)).imp
          ((PureDelta0.pair_mem 1 0 (fIdx + 3)).imp (PureDelta0.eq 2 1))))))).of_iff
      fun _ => Iff.rfl
  have hDomG : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      IsFunction (ρ 0) ∧ (∀ s ∈ dom (ρ 0), s ∈ ρ 4) ∧ (∀ s ∈ ρ 4, s ∈ dom (ρ 0))) :=
    (pureDelta0_isFunction 0).and
      ((PureDelta0.ball_dom 0 (PureDelta0.mem 0 5)).and
        (PureDelta0.ball 4 (PureDelta0.mem_dom 0 1)))
  have hValsPF : PureFormula (fun T ρ =>
      ∀ s ∈ ρ 4, ∀ y ∈ T, ZFSet.pair s y ∈ ρ 0 →
        y ⊆ ρ 3 ∧ ∃ f ∈ T, IsInjection y (ρ 5) f) :=
    PureFormula.ball 4 (PureFormula.all
      ((PureDelta0.pair_mem 1 0 2).toPureFormula.imp
        ((PureDelta0.subset 0 5).toPureFormula.and
          (PureFormula.ex (hInjW 1 8 0).toPureFormula))))
  have hClX : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∀ s ∈ ρ 5, (∀ pr ∈ s, ∃ j v, pr = ZFSet.pair j v ∧ v ∈ ρ 0) →
        ∀ y ∈ ran (ρ 1), ZFSet.pair s y ∈ ρ 1 → y ⊆ ρ 0) :=
    PureDelta0.ball 5
      ((PureDelta0.ball 0 (PureDelta0.bex_pair 0 (PureDelta0.mem 0 4))).imp
        (PureDelta0.ball_ran 2 ((PureDelta0.pair_mem 1 0 3).imp (PureDelta0.subset 0 2))))
  have hGenX : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∀ p ∈ ρ 2, p ∈ ρ 0 → ∃ q ∈ ρ 2, ZFSet.pair q p ∈ ρ 3 ∧
        (q ∈ ρ 2 ∧ ∀ D ∈ ρ 0, (D ⊆ ρ 2 ∧ ∀ u ∈ ρ 2, ∃ d ∈ D, ZFSet.pair d u ∈ ρ 3) →
          ∀ v ∈ ρ 2, ZFSet.pair v q ∈ ρ 3 →
            ∃ a ∈ D, a ∈ ρ 0 ∧ ∃ w ∈ ρ 2, ZFSet.pair w v ∈ ρ 3 ∧ ZFSet.pair w a ∈ ρ 3)) :=
    PureDelta0.ball 2 ((PureDelta0.mem 0 1).imp
      (PureDelta0.bex 3 ((PureDelta0.pair_mem 0 1 5).and
        (pureDelta0_isNGeneric.reindex (fun | 0 => 4 | 1 => 5 | 2 => 2 | _ => 0)))))
  have hAllXPF : PureFormula (fun T ρ =>
      ∀ X ∈ T, X ⊆ ρ 3 → (∃ f ∈ T, IsInjection X (ρ 5) f) →
        (∀ s ∈ ρ 4, (∀ pr ∈ s, ∃ j v, pr = ZFSet.pair j v ∧ v ∈ X) →
          ∀ y ∈ ran (ρ 0), ZFSet.pair s y ∈ ρ 0 → y ⊆ X) →
        ∀ p ∈ ρ 1, p ∈ X → ∃ q ∈ ρ 1, ZFSet.pair q p ∈ ρ 2 ∧
          (q ∈ ρ 1 ∧ ∀ D ∈ X, (D ⊆ ρ 1 ∧ ∀ u ∈ ρ 1, ∃ d ∈ D, ZFSet.pair d u ∈ ρ 2) →
            ∀ v ∈ ρ 1, ZFSet.pair v q ∈ ρ 2 →
              ∃ a ∈ D, a ∈ X ∧ ∃ w ∈ ρ 1, ZFSet.pair w v ∈ ρ 2 ∧ ZFSet.pair w a ∈ ρ 2)) :=
    PureFormula.all ((PureDelta0.subset 0 4).toPureFormula.imp
      ((PureFormula.ex (hInjW 1 7 0).toPureFormula).imp
        (hClX.toPureFormula.imp hGenX.toPureFormula)))
  obtain ⟨φWit, hφWit⟩ := hDomG.toPureFormula.and (hValsPF.and hAllXPF)
  let ρParams : ℕ → ZFSet.{u} := fun
    | 0 => poset.P | 1 => poset.le | 2 => μ | 3 => finSeqs μ | _ => ZFSet.omega.{u}
  have hρN : ∀ i, ρParams i ∈ N := fun i => by
    rcases i with _ | _ | _ | _ | _ <;> assumption
  have hRealWitIff : ∀ g' ∈ heredCardLtIn M θ,
      Realize { z | z ∈ heredCardLtIn M θ } φWit (envCons g' ρParams) ↔
        IsClubProperWitness M poset g' := fun g' hg'H => by
    rw [hφWit { z | z ∈ heredCardLtIn M θ } (fun _ _ hu hv => hHTrans _ hu hv)
      (envCons g' ρParams) (fun i => by cases i <;> [exact hg'H; exact hNEl.2.2.1 (hρN _)])]
    simp only [envCons_zero, envCons_succ, ρParams, Set.mem_ofPred_eq]
    have hCntH : ∀ Y ∈ heredCardLtIn M θ,
        (∃ f ∈ heredCardLtIn M θ, IsInjection Y ZFSet.omega.{u} f) ↔ IsCountableIn M Y :=
      fun Y hYH =>
        ⟨fun ⟨f, hfH, hf⟩ => ⟨f, ((mem_heredCardLtIn hθM hθReg.1).mp hfH).1, hf⟩,
         fun ⟨f, hfM, hf⟩ => ⟨f, subset_mem_heredCardLtIn_of_mem hθM hθReg.1 hfM
           (prod_mem_heredCardLtIn hθM hθReg hWθ hYH hWH) hf.1.1, hf⟩⟩
    unfold IsClubProperWitness
    constructor
    · rintro ⟨⟨hFn', hDom1, hDom2⟩, hVals', hAllX'⟩
      have hDom' : dom g' = finSeqs μ := ZFSet.ext fun s => ⟨hDom1 s, hDom2 s⟩
      refine ⟨hFn', hDom', fun s hs => ?_, fun X hXM hXSub hXCnt hXCl p' hp'P hp'X => ?_⟩
      · have hpa := pair_apply_mem hFn' (hDom'.symm ▸ hs)
        have hyH : apply g' s ∈ heredCardLtIn M θ :=
          hHTrans _ (hHTrans _ (hHTrans _ hg'H hpa) (ZFSet.mem_pair.mpr (Or.inr rfl)))
            (ZFSet.mem_pair.mpr (Or.inr rfl))
        obtain ⟨hySub, hf⟩ := hVals' s hs (apply g' s) hyH hpa
        exact ⟨hySub, (hCntH _ hyH).mp hf⟩
      · have hXH : X ∈ heredCardLtIn M θ :=
          mem_heredCardLtIn_of_subset hθM hθReg hWθ hXM (fun z hz => hHTrans _ hμH (hXSub hz))
            ⟨ZFSet.omega, hWθ, hXCnt⟩
        obtain ⟨q, hqP, hqp', hqG⟩ := hAllX' X hXH hXSub ((hCntH X hXH).mpr hXCnt)
          (fun s hsFS hRng y _ hsy => by
            have hsX : s ∈ finSeqs X := by
              obtain ⟨m, hmW, hsF⟩ := mem_finSeqs.mp hsFS
              refine mem_finSeqs.mpr ⟨m, hmW, ⟨fun pr hpr => ?_, hsF.2⟩⟩
              obtain ⟨j, hj, v, _, rfl⟩ := ZFSet.mem_prod.mp (hsF.1 hpr)
              obtain ⟨_, _, hpEq, hvX⟩ := hRng _ hpr
              exact ZFSet.pair_mem_prod.mpr ⟨hj, (ZFSet.pair_inj.mp hpEq).2 ▸ hvX⟩
            rw [← apply_eq_of_mem hFn' hsy]; exact hXCl s hsX) p' hp'P hp'X
        refine ⟨q, hqP, hqp', hqP, fun D hDX hDSub hDDense r hrq => ?_⟩
        obtain ⟨a, haD, haX, w, hwP, hwr, hwa⟩ :=
          hqG.2 D hDX ⟨hDSub, hDDense⟩ r hrq.mem_left hrq
        exact ⟨a, ZFSet.mem_inter.mpr ⟨haD, haX⟩, w, hwP, hwr, hwa⟩
    · rintro ⟨hFn', hDom', hVals', hAllX'⟩
      refine ⟨⟨hFn', fun s hs => hDom' ▸ hs, fun s hs => hDom'.symm ▸ hs⟩,
        fun s hs y hyH hsy => ?_, fun X hXH hXSub hXCntH hXCl' p' hp'P hp'X => ?_⟩
      · have hyEq : y = apply g' s := (apply_eq_of_mem hFn' hsy).symm
        exact ⟨hyEq ▸ (hVals' s hs).1, (hCntH y hyH).mpr (hyEq ▸ (hVals' s hs).2)⟩
      · have hXM := ((mem_heredCardLtIn hθM hθReg.1).mp hXH).1
        have hXCnt := (hCntH X hXH).mp hXCntH
        obtain ⟨q, hqP, hqp', hqG⟩ := hAllX' X hXM hXSub hXCnt (fun s hsX => by
          have hsFS : s ∈ finSeqs μ := by
            obtain ⟨m, hmW, hsF⟩ := mem_finSeqs.mp hsX
            exact mem_finSeqs.mpr ⟨m, hmW, ⟨fun pr hpr =>
              let ⟨j, hj, y, hy, hE⟩ := ZFSet.mem_prod.mp (hsF.1 hpr)
              hE ▸ ZFSet.pair_mem_prod.mpr ⟨hj, hXSub hy⟩, hsF.2⟩⟩
          have hRng : ∀ pr ∈ s, ∃ j v, pr = ZFSet.pair j v ∧ v ∈ X := fun pr hpr => by
            obtain ⟨_, _, hsF⟩ := mem_finSeqs.mp hsX
            obtain ⟨j, _, v, hvX, rfl⟩ := ZFSet.mem_prod.mp (hsF.1 hpr)
            exact ⟨j, v, rfl, hvX⟩
          have hpa := pair_apply_mem hFn' (hDom'.symm ▸ hsFS)
          exact hXCl' s hsFS hRng (apply g' s) (mem_ran.mpr ⟨s, hpa⟩) hpa) p' hp'P hp'X
        refine ⟨q, hqP, hqp', hqP, fun D hDX ⟨hDSub, hDDense⟩ r _ hrq => ?_⟩
        obtain ⟨a, haDX, w, hwP, hwr, hwa⟩ := hqG.2 D hDX hDSub hDDense r hrq
        obtain ⟨haD, haX⟩ := ZFSet.mem_inter.mp haDX
        exact ⟨a, haD, haX, w, hwP, hwr, hwa⟩
  obtain ⟨g', hg'N, hg'Real⟩ := elemSubmodel_witness hNEl.2.2 hρN
    ⟨g, hgH, (hRealWitIff g hgH).mpr hgWit⟩
  obtain ⟨hg'Fn, hg'Dom, hg'Vals, hg'Gen⟩ := (hRealWitIff g' (hNEl.2.2.1 hg'N)).mp hg'Real
  let X := N ∩ μ
  have hXM : X ∈ M := TransitiveModel.inter_mem hNEl.1 hμM
  have hXSub : X ⊆ μ := fun _ hz => (ZFSet.mem_inter.mp hz).2
  have hXCnt : IsCountableIn M X :=
    isCountableIn_of_subset hXM hNEl.1 (fun _ hz => (ZFSet.mem_inter.mp hz).1) hNEl.2.1
  have hXCl : ∀ s ∈ finSeqs X, apply g' s ⊆ X := by
    intro s hsX
    obtain ⟨m, hmW, hsF⟩ := mem_finSeqs.mp hsX
    have hsN : s ∈ N := elemSubmodel_finSeq_mem hθM hθReg hWθ hNEl.2.2 ⟨poset.P, hPN⟩
      (mem_finSeqs.mpr ⟨m, hmW, ⟨fun pr hpr =>
        let ⟨j, hj, y, hy, hE⟩ := ZFSet.mem_prod.mp (hsF.1 hpr)
        hE ▸ ZFSet.pair_mem_prod.mpr ⟨hj, (ZFSet.mem_inter.mp hy).1⟩, hsF.2⟩⟩)
    have hsFSμ : s ∈ finSeqs μ := mem_finSeqs.mpr ⟨m, hmW,
      ⟨fun pr hpr => let ⟨j, hj, y, hy, hE⟩ := ZFSet.mem_prod.mp (hsF.1 hpr)
         hE ▸ ZFSet.pair_mem_prod.mpr ⟨hj, hXSub hy⟩, hsF.2⟩⟩
    have hyN : apply g' s ∈ N := by
      obtain ⟨φP, _, hφP⟩ := PureDelta0.pair_mem 1 0 2
      have hpa := pair_apply_mem hg'Fn (hg'Dom.symm ▸ hsFSμ)
      have hyH : apply g' s ∈ heredCardLtIn M θ :=
        hHTrans _ (hHTrans _ (hHTrans _ (hNEl.2.2.1 hg'N) hpa) (ZFSet.mem_pair.mpr (Or.inr rfl)))
          (ZFSet.mem_pair.mpr (Or.inr rfl))
      refine elemSubmodel_mem_of_unique_def hNEl.2.2 (φ := φP) (ρ := fun | 0 => s | _ => g')
        (fun i => by cases i <;> [exact hsN; exact hg'N]) hyH fun y hyH' => ?_
      rw [hφP { z | z ∈ heredCardLtIn M θ } (fun _ _ hu hv => hHTrans _ hu hv)
        (envCons y (fun | 0 => s | _ => g'))
        (fun i => by rcases i with _ | _ | _ <;>
          [exact hyH'; exact hNEl.2.2.1 hsN; exact hNEl.2.2.1 hg'N])]
      simp only [envCons_zero, envCons_succ]
      exact ⟨fun hsy => (apply_eq_of_mem hg'Fn hsy).symm, fun h => h ▸ hpa⟩
    have hySubN : apply g' s ⊆ N :=
      elemSubmodel_countable_subset hθM hθReg hWθ hNEl.2.2 hyN (hg'Vals s hsFSμ).2
    exact fun z hz => ZFSet.mem_inter.mpr ⟨hySubN hz, (hg'Vals s hsFSμ).1 hz⟩
  have hpX : p ∈ X := ZFSet.mem_inter.mpr ⟨hpN, ZFSet.mem_union.mpr (Or.inl hpP)⟩
  obtain ⟨q, hqP, hqp, hqGen⟩ := hg'Gen X hXM hXSub hXCnt hXCl p hpP hpX
  refine ⟨q, hqP, hqp, hqP, fun D hDN hDSub hDDense r hrq => ?_⟩
  have hDM : D ∈ M := ((mem_heredCardLtIn hθM hθReg.1).mp (hNEl.2.2.1 hDN)).1
  have hDX : D ∈ X := ZFSet.mem_inter.mpr
    ⟨hDN, ZFSet.mem_union.mpr
      (Or.inr ((TransitiveModel.mem_powersetIn poset.P_mem).mpr ⟨hDM, hDSub⟩))⟩
  obtain ⟨a, haDX, hCompat⟩ := hqGen.2 D hDX hDSub hDDense r hrq
  obtain ⟨haD, haX⟩ := ZFSet.mem_inter.mp haDX
  exact ⟨a, ZFSet.mem_inter.mpr ⟨haD, (ZFSet.mem_inter.mp haX).1⟩, hCompat⟩

/-- A forcing poset `poset` in `M` is proper iff there exists `g ∈ M` satisfying
`IsClubProperWitness M poset g`. -/
theorem isProperIn_iff_exists_clubProperWitness (poset : ForcingPoset M) :
    IsProperIn M poset ↔ ∃ g ∈ M, IsClubProperWitness M poset g :=
  ⟨isProperIn_to_clubProperWitness poset,
   fun ⟨_, hgM, hgWit⟩ => clubProperWitness_to_isProperIn poset hgM hgWit⟩

end

end TopologyByExample.Forcing
