/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Forces.Formula
public import TopologyByExample.Forcing.LargeCardinals.Laver.Formulas
public import TopologyByExample.Forcing.LargeCardinals.UltrapowerSubsets
public import TopologyByExample.Forcing.Names.Pools
public import TopologyByExample.Forcing.Preservation.KappaCCCardinals
public import TopologyByExample.Forcing.Proper.ClubWitness
public import TopologyByExample.Forcing.ProperForcingAxiom.Formulas
public import TopologyByExample.Forcing.ProperForcingAxiom.Sentence
public import TopologyByExample.Forcing.ProperForcingAxiom.Statement
public import TopologyByExample.Forcing.Submodels.FiniteCharacter
import TopologyByExample.Forcing.Boolean.Equality
import TopologyByExample.Forcing.Cardinals.CountablePowers
import TopologyByExample.Forcing.Cardinals.SplittingTower
import TopologyByExample.Forcing.Cardinals.UnderCH
import TopologyByExample.Forcing.Cohen.SplittingNumber
import TopologyByExample.Forcing.MartinAxiom.Definitions
import TopologyByExample.Forcing.MartinAxiom.MathiasPrikry
import TopologyByExample.Forcing.MartinAxiom.SmallSubposets
import TopologyByExample.Forcing.OpenColouring.Statement

/-!
# Small sets in an extension of the ultrapower

Let `κ` be supercompact in `M`, let `λ` be an infinite cardinal of `M`, and let `N` be the
ultrapower of `M` by a normal fine `κ`-complete ultrafilter on `P_κ(λ)`. Let `P` be a poset whose
set of conditions and order lie in `H(λ⁺)`, and let `G` be generic for `P` over `N`. Then every set
in `M[G]` whose transitive closure has size at most `λ` in `M[G]` belongs to `N[G]`.

This file was written by Gemini (Google's AI model) and refactored by Antigravity (Google's AI
model) and Claude (Anthropic's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

section

/-- One step of the recursion on rank which computes the collapsing map of a relation `E` on a set
`S` inside a transitive model `N`. -/
private def relCollapseStep (N : Set ZFSet.{u}) [TransitiveModel N] (S E : ZFSet.{u})
    (_α r : ZFSet.{u}) : ZFSet.{u} :=
  let U := ZFSet.sUnion (ran r)
  ZFSet.sep (fun pr => ∃ a ∈ S, ∃ z ∈ TransitiveModel.powersetIn N (ran U),
      pr = ZFSet.pair a z ∧
      (∀ b ∈ S, ZFSet.pair b a ∈ E → ∃ w ∈ ran U, ZFSet.pair b w ∈ U) ∧
      (∀ w ∈ z, ∃ b ∈ S, ZFSet.pair b a ∈ E ∧ ZFSet.pair b w ∈ U) ∧
      (∀ b ∈ S, ZFSet.pair b a ∈ E → ∀ w ∈ ran U, ZFSet.pair b w ∈ U → w ∈ z))
    (ZFSet.prod S (TransitiveModel.powersetIn N (ran U)))

private theorem relCollapseStep_mem {N : Set ZFSet.{u}} [TransitiveModel N]
    {S E α r : ZFSet.{u}} (hSN : S ∈ N) (hEN : E ∈ N) (hrN : r ∈ N) :
    relCollapseStep N S E α r ∈ N := by
  unfold relCollapseStep
  let U := ZFSet.sUnion (ran r)
  have hUN : U ∈ N := TransitiveModel.sUnion_mem (ran_mem hrN)
  have hRanUN : ran U ∈ N := ran_mem hUN
  have hPowN : TransitiveModel.powersetIn N (ran U) ∈ N := TransitiveModel.powersetIn_mem hRanUN
  have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ a ∈ ρ 1, ∃ z ∈ ρ 2, ρ 0 = ZFSet.pair a z ∧
        (∀ b ∈ ρ 1, ZFSet.pair b a ∈ ρ 3 → ∃ w ∈ ρ 4, ZFSet.pair b w ∈ ρ 5) ∧
        (∀ w ∈ z, ∃ b ∈ ρ 1, ZFSet.pair b a ∈ ρ 3 ∧ ZFSet.pair b w ∈ ρ 5) ∧
        (∀ b ∈ ρ 1, ZFSet.pair b a ∈ ρ 3 → ∀ w ∈ ρ 4, ZFSet.pair b w ∈ ρ 5 → w ∈ z)) :=
    PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
      ((PureDelta0.ball 3 ((PureDelta0.pair_mem 0 2 6).imp
          (PureDelta0.bex 7 (PureDelta0.pair_mem 1 0 9)))).and
        ((PureDelta0.ball 0 (PureDelta0.bex 4
            ((PureDelta0.pair_mem 0 3 7).and (PureDelta0.pair_mem 0 1 9)))).and
          (PureDelta0.ball 3 ((PureDelta0.pair_mem 0 2 6).imp
            (PureDelta0.ball 7 ((PureDelta0.pair_mem 1 0 9).imp (PureDelta0.mem 0 2)))))))))
  have hD := hRaw.toDefinable1 (M := N) [S, TransitiveModel.powersetIn N (ran U), E, ran U, U]
    (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl <;> assumption)
  exact TransitiveModel.sep_mem_of_definable (hD.of_iff fun _ _ => by
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
    exact Iff.rfl) (TransitiveModel.prod_mem hSN hPowN)

private theorem definable3_relCollapseStep {N : Set ZFSet.{u}} [TransitiveModel N]
    {S E : ZFSet.{u}} (hSN : S ∈ N) (hEN : E ∈ N) :
    Definable3 N (fun α r y => y = relCollapseStep N S E α r) := by
  have hT := TransitiveModel.trans (M := N)
  have hNe := TransitiveModel.nonempty (M := N)
  have hUDef : Definable2 N (fun r U => U = ZFSet.sUnion (ran r)) := by
    have hMemU : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ pr ∈ ρ 1, ∃ a b, pr = ZFSet.pair a b ∧ ρ 0 ∈ b) :=
      PureDelta0.bex 1 (PureDelta0.bex_pair 0 (PureDelta0.mem 3 0))
    have hAll : Definable2 N (fun r U =>
        ∀ u ∈ N, u ∈ U ↔ ∃ pr ∈ r, ∃ a b, pr = ZFSet.pair a b ∧ u ∈ b) :=
      (DefinablePred.all
        ((Delta0Pred.mem hNe 0 2).toDefinable.iff
          (hMemU.toDefinablePred (M := N)))).of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ]
    refine hAll.of_iff fun ρ hρ => ?_
    constructor
    · intro h; ext u; rw [ZFSet.mem_sUnion]
      constructor
      · intro hu
        obtain ⟨pr, hpr, a, b, hEq, hub⟩ := (h u (hT (hρ 1) hu)).mp hu
        exact ⟨b, mem_ran.mpr ⟨a, hEq ▸ hpr⟩, hub⟩
      · rintro ⟨b, hb, hub⟩
        have huN := hT (hT (ran_mem (hρ 0)) hb) hub
        obtain ⟨a, hab⟩ := mem_ran.mp hb
        exact (h u huN).mpr ⟨ZFSet.pair a b, hab, a, b, rfl, hub⟩
    · intro hEq u _; dsimp only at hEq; rw [hEq, ZFSet.mem_sUnion]
      exact ⟨fun ⟨b, hb, hub⟩ => let ⟨a, hab⟩ := mem_ran.mp hb; ⟨_, hab, a, b, rfl, hub⟩,
        fun ⟨pr, hpr, a, b, hEq, hub⟩ => ⟨b, mem_ran.mpr ⟨a, hEq ▸ hpr⟩, hub⟩⟩
  have hRDef : Definable2 N (fun U R => R = ran U) := by
    have hMemR : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ pr ∈ ρ 1, ∃ a b, pr = ZFSet.pair a b ∧ ρ 0 = b) :=
      PureDelta0.bex 1 (PureDelta0.bex_pair 0 (PureDelta0.eq 3 0))
    have hAll : Definable2 N (fun U R =>
        ∀ w ∈ N, w ∈ R ↔ ∃ pr ∈ U, ∃ a b, pr = ZFSet.pair a b ∧ w = b) :=
      (DefinablePred.all
        ((Delta0Pred.mem hNe 0 2).toDefinable.iff
          (hMemR.toDefinablePred (M := N)))).of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ]
    refine hAll.of_iff fun ρ hρ => ?_
    constructor
    · intro h; ext w; rw [mem_ran]
      exact ⟨fun hw => let ⟨pr, hpr, a, b, hEq, hwEq⟩ := (h w (hT (hρ 1) hw)).mp hw
          ⟨a, hwEq.symm ▸ hEq ▸ hpr⟩,
        fun ⟨a, haw⟩ => (h w (hT (ran_mem (hρ 0)) (mem_ran.mpr ⟨a, haw⟩))).mpr
          ⟨_, haw, a, w, rfl, rfl⟩⟩
    · intro hEq w _; dsimp only at hEq; rw [hEq, mem_ran]
      exact ⟨fun ⟨a, haw⟩ => ⟨_, haw, a, w, rfl, rfl⟩,
        fun ⟨pr, hpr, a, b, hEq, hwEq⟩ => ⟨a, hwEq.symm ▸ hEq ▸ hpr⟩⟩
  have hPowDef : Definable2 N (fun R P => P = TransitiveModel.powersetIn N R) := by
    refine ⟨ZFFormula.isPowersetF 0 2, fun _ => ∅, fun _ => TransitiveModel.empty_mem N,
      fun ρ hρ => ?_⟩
    have h0 : interleave ρ (fun _ => ∅) 0 = ρ 0 := interleave_even ρ _ 0
    have h2 : interleave ρ (fun _ => ∅) 2 = ρ 1 := interleave_even ρ _ 1
    rw [realize_isPowersetF (h0.symm ▸ hρ 0) (h2.symm ▸ hρ 1), h0, h2]
  have hClause : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ a ∈ ρ 1, ∃ z ∈ ρ 2, ρ 0 = ZFSet.pair a z ∧
        (∀ b ∈ ρ 1, ZFSet.pair b a ∈ ρ 3 → ∃ w ∈ ρ 4, ZFSet.pair b w ∈ ρ 5) ∧
        (∀ w ∈ z, ∃ b ∈ ρ 1, ZFSet.pair b a ∈ ρ 3 ∧ ZFSet.pair b w ∈ ρ 5) ∧
        (∀ b ∈ ρ 1, ZFSet.pair b a ∈ ρ 3 → ∀ w ∈ ρ 4, ZFSet.pair b w ∈ ρ 5 → w ∈ z)) :=
    PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
      ((PureDelta0.ball 3 ((PureDelta0.pair_mem 0 2 6).imp
          (PureDelta0.bex 7 (PureDelta0.pair_mem 1 0 9)))).and
        ((PureDelta0.ball 0 (PureDelta0.bex 4
            ((PureDelta0.pair_mem 0 3 7).and (PureDelta0.pair_mem 0 1 9)))).and
          (PureDelta0.ball 3 ((PureDelta0.pair_mem 0 2 6).imp
            (PureDelta0.ball 7 ((PureDelta0.pair_mem 1 0 9).imp (PureDelta0.mem 0 2)))))))))
  have hClauseSE : DefinablePred N (fun ρ : ℕ → ZFSet.{u} =>
      ∃ a ∈ S, ∃ z ∈ ρ 1, ρ 0 = ZFSet.pair a z ∧
        (∀ b ∈ S, ZFSet.pair b a ∈ E → ∃ w ∈ ρ 2, ZFSet.pair b w ∈ ρ 3) ∧
        (∀ w ∈ z, ∃ b ∈ S, ZFSet.pair b a ∈ E ∧ ZFSet.pair b w ∈ ρ 3) ∧
        (∀ b ∈ S, ZFSet.pair b a ∈ E → ∀ w ∈ ρ 2, ZFSet.pair b w ∈ ρ 3 → w ∈ z)) :=
    (((hClause.toDefinablePred (M := N)).reindex
      (fun | 0 => 2 | 1 => 0 | 2 => 3 | 3 => 1 | 4 => 4 | 5 => 5 | n => n)).spec hSN |>.spec
      hEN).of_iff fun _ _ => by simp only [Function.comp_apply, envCons_zero, envCons_succ]
  have hBody : DefinablePred N (fun ρ : ℕ → ZFSet.{u} =>
      ∃ U ∈ N, U = ZFSet.sUnion (ran (ρ 1)) ∧
      ∃ R ∈ N, R = ran U ∧
      ∃ P ∈ N, P = TransitiveModel.powersetIn N R ∧
      ∀ pr ∈ N, pr ∈ ρ 2 ↔
        (∃ a ∈ S, ∃ z ∈ P, pr = ZFSet.pair a z ∧
          (∀ b ∈ S, ZFSet.pair b a ∈ E → ∃ w ∈ R, ZFSet.pair b w ∈ U) ∧
          (∀ w ∈ z, ∃ b ∈ S, ZFSet.pair b a ∈ E ∧ ZFSet.pair b w ∈ U) ∧
          (∀ b ∈ S, ZFSet.pair b a ∈ E → ∀ w ∈ R, ZFSet.pair b w ∈ U → w ∈ z))) :=
    (DefinablePred.ex
      ((hUDef.reindex (fun | 0 => 2 | 1 => 0 | n => n)).and
        (DefinablePred.ex
          ((hRDef.reindex (fun | 0 => 1 | 1 => 0 | n => n)).and
            (DefinablePred.ex
              ((hPowDef.reindex (fun | 0 => 1 | 1 => 0 | n => n)).and
                (DefinablePred.all
                  ((Delta0Pred.mem hNe 0 6).toDefinable.iff
                    (hClauseSE.reindex
                      (fun | 0 => 0 | 1 => 1 | 2 => 2 | 3 => 3 | n => n)))))))))).of_iff
      fun _ _ => by simp only [Function.comp_apply, envCons_zero, envCons_succ]
  refine hBody.of_iff fun ρ hρ => ?_
  constructor
  · rintro ⟨U, _, rfl, R, _, rfl, P, _, rfl, hAll⟩
    ext pr
    constructor
    · intro hpr
      obtain ⟨a, haS, z, hzP, rfl, h1, h2, h3⟩ := (hAll pr (hT (hρ 2) hpr)).mp hpr
      unfold relCollapseStep
      exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨haS, hzP⟩, a, haS, z, hzP, rfl, h1, h2, h3⟩
    · intro hpr
      have hStepN := relCollapseStep_mem (α := ρ 0) hSN hEN (hρ 1)
      unfold relCollapseStep at hpr
      obtain ⟨_, a, haS, z, hzP, rfl, h1, h2, h3⟩ := ZFSet.mem_sep.mp hpr
      exact (hAll _ (hT hStepN hpr)).mpr ⟨a, haS, z, hzP, rfl, h1, h2, h3⟩
  · intro hEq; dsimp only at hEq ⊢
    have hUN := TransitiveModel.sUnion_mem (ran_mem (hρ 1))
    have hRN := ran_mem hUN
    have hPN := TransitiveModel.powersetIn_mem hRN
    refine ⟨ZFSet.sUnion (ran (ρ 1)), hUN, rfl, ran (ZFSet.sUnion (ran (ρ 1))), hRN, rfl,
      TransitiveModel.powersetIn N (ran (ZFSet.sUnion (ran (ρ 1)))), hPN, rfl, fun pr _ => ?_⟩
    rw [hEq]; unfold relCollapseStep; rw [ZFSet.mem_sep]
    exact ⟨fun ⟨_, rest⟩ => rest,
      fun ⟨a, haS, z, hzP, hE, h1, h2, h3⟩ =>
        ⟨hE ▸ ZFSet.pair_mem_prod.mpr ⟨haS, hzP⟩, a, haS, z, hzP, hE, h1, h2, h3⟩⟩

private theorem relCollapse_mem_of_iso {N : Set ZFSet.{u}} [TransitiveModel N]
    {T S₀ E ι lam : ZFSet.{u}} (hTTrans : T.IsTransitive)
    (hS₀N : S₀ ∈ N) (hEN : E ∈ N) (hιInj : IsInjection T lam ι) (hS₀Eq : S₀ = ran ι)
    (hMemE : ∀ y ∈ T, ∀ z ∈ T, ZFSet.pair (apply ι y) (apply ι z) ∈ E ↔ y ∈ z)
    (hRkN : ∀ y ∈ T, y.rank.toZFSet ∈ N) :
    ∀ y ∈ T, y ∈ N := by
  have hιFn : IsFunction ι := isFunction_of_isFunc hιInj.1
  have hιDom : dom ι = T := dom_eq_of_isFunc hιInj.1
  let F := wfRec (relCollapseStep N S₀ E)
  have hFUniq : ∀ α, ∀ y ∈ T, ∀ z, ZFSet.pair (apply ι y) z ∈ F α → z = y := by
    intro α; induction α using ZFSet.inductionOn with
    | h α ih =>
      intro y hyT z hyz
      rw [show F α = relCollapseStep N S₀ E α (wfRecGraph (relCollapseStep N S₀ E) α) from
        wfRec_eq _ α] at hyz
      unfold relCollapseStep at hyz
      obtain ⟨_, a, _, z', _, hPrEq, _, hFwd, hBwd⟩ := ZFSet.mem_sep.mp hyz
      obtain ⟨haEq, rfl⟩ := ZFSet.pair_inj.mp hPrEq
      ext w
      constructor
      · intro hwz
        obtain ⟨b, hbS, hba, hbwU⟩ := hFwd w hwz
        obtain ⟨u, hub⟩ := mem_ran.mp (hS₀Eq ▸ hbS)
        have huT : u ∈ T := hιDom ▸ mem_dom.mpr ⟨b, hub⟩
        have hbEq : b = apply ι u := (apply_eq_of_mem hιFn hub).symm
        obtain ⟨S, hSRan, hbwS⟩ := ZFSet.mem_sUnion.mp hbwU
        obtain ⟨β, hβS⟩ := mem_ran.mp hSRan
        obtain ⟨β', hβα, hEq⟩ := mem_wfRecGraph.mp hβS
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
        rw [ih β hβα u huT w (hbEq ▸ hbwS)]
        exact (hMemE u huT y hyT).mp (hbEq ▸ haEq ▸ hba)
      · intro hwy
        have hwT : w ∈ T := hTTrans y hyT hwy
        have hba : ZFSet.pair (apply ι w) (apply ι y) ∈ E := (hMemE w hwT y hyT).mpr hwy
        have hwaS : apply ι w ∈ S₀ :=
          hS₀Eq.symm ▸ mem_ran.mpr ⟨w, pair_apply_mem hιFn (hιDom.symm ▸ hwT)⟩
        obtain ⟨_, a', _, _, _, hPrEq', hPred, _, _⟩ := ZFSet.mem_sep.mp hyz
        obtain ⟨ha'Eq, _⟩ := ZFSet.pair_inj.mp hPrEq'
        obtain ⟨w', hw'Ran, hww'U⟩ := hPred (apply ι w) hwaS (ha'Eq ▸ hba)
        obtain ⟨S, hSRan, hww'S⟩ := ZFSet.mem_sUnion.mp hww'U
        obtain ⟨β, hβS⟩ := mem_ran.mp hSRan
        obtain ⟨β', hβα, hEq⟩ := mem_wfRecGraph.mp hβS
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
        exact (ih β hβα w hwT w' hww'S) ▸ hBwd (apply ι w) hwaS (haEq ▸ hba) w' hw'Ran hww'U
  have hFHit : ∀ y ∈ T, y ∈ N ∧ ZFSet.pair (apply ι y) y ∈ F y.rank.toZFSet := by
    intro y; induction y using ZFSet.inductionOn with
    | h y ih =>
      intro hyT
      have hGrN := wfRecGraph_mem (fun _ _ _ hr => relCollapseStep_mem hS₀N hEN hr)
        (definable3_relCollapseStep hS₀N hEN) (hRkN y hyT)
      let U := ZFSet.sUnion (ran (wfRecGraph (relCollapseStep N S₀ E) y.rank.toZFSet))
      have hUN : U ∈ N := TransitiveModel.sUnion_mem (ran_mem hGrN)
      have hySubRanU : y ⊆ ran U := fun w hwy => by
        have hwT : w ∈ T := hTTrans y hyT hwy
        have hwRkMem : w.rank.toZFSet ∈ y.rank.toZFSet :=
          Ordinal.mem_toZFSet_iff.mpr ⟨w.rank, ZFSet.rank_lt_of_mem hwy, rfl⟩
        exact mem_ran.mpr ⟨apply ι w, ZFSet.mem_sUnion.mpr ⟨F w.rank.toZFSet,
          mem_ran.mpr ⟨w.rank.toZFSet, mem_wfRecGraph.mpr ⟨w.rank.toZFSet, hwRkMem, rfl⟩⟩,
          (ih w hwy hwT).2⟩⟩
      have hyaS : apply ι y ∈ S₀ :=
        hS₀Eq.symm ▸ mem_ran.mpr ⟨y, pair_apply_mem hιFn (hιDom.symm ▸ hyT)⟩
      have hyN : y ∈ N := by
        have hyEqSep : y = ZFSet.sep (fun w => ∃ b ∈ S₀,
            ZFSet.pair b (apply ι y) ∈ E ∧ ZFSet.pair b w ∈ U) (ran U) := by
          ext w; rw [ZFSet.mem_sep]
          constructor
          · intro hwy
            have hwT : w ∈ T := hTTrans y hyT hwy
            have hwRkMem : w.rank.toZFSet ∈ y.rank.toZFSet :=
              Ordinal.mem_toZFSet_iff.mpr ⟨w.rank, ZFSet.rank_lt_of_mem hwy, rfl⟩
            exact ⟨hySubRanU hwy, apply ι w,
              hS₀Eq.symm ▸ mem_ran.mpr ⟨w, pair_apply_mem hιFn (hιDom.symm ▸ hwT)⟩,
              (hMemE w hwT y hyT).mpr hwy, ZFSet.mem_sUnion.mpr ⟨F w.rank.toZFSet,
                mem_ran.mpr ⟨w.rank.toZFSet, mem_wfRecGraph.mpr ⟨w.rank.toZFSet, hwRkMem, rfl⟩⟩,
                (ih w hwy hwT).2⟩⟩
          · rintro ⟨_, b, hbS, hba, hbwU⟩
            obtain ⟨u, hub⟩ := mem_ran.mp (hS₀Eq ▸ hbS)
            have huT : u ∈ T := hιDom ▸ mem_dom.mpr ⟨b, hub⟩
            have hbEq : b = apply ι u := (apply_eq_of_mem hιFn hub).symm
            obtain ⟨S, hSRan, hbwS⟩ := ZFSet.mem_sUnion.mp hbwU
            obtain ⟨β, hβS⟩ := mem_ran.mp hSRan
            obtain ⟨β', _, hEq⟩ := mem_wfRecGraph.mp hβS
            obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
            exact (hFUniq β u huT w (hbEq ▸ hbwS)) ▸ (hMemE u huT y hyT).mp (hbEq ▸ hba)
        rw [hyEqSep]
        have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
            ∃ b ∈ ρ 1, ZFSet.pair b (ρ 2) ∈ ρ 3 ∧ ZFSet.pair b (ρ 0) ∈ ρ 4) :=
          PureDelta0.bex 1 ((PureDelta0.pair_mem 0 3 4).and (PureDelta0.pair_mem 0 1 5))
        have hD := hRaw.toDefinable1 (M := N) [S₀, apply ι y, E, U] (fun z hz => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl | rfl | rfl
          · exact hS₀N
          · exact TransitiveModel.trans hS₀N hyaS
          · exact hEN
          · exact hUN)
        exact TransitiveModel.sep_mem_of_definable (hD.of_iff fun _ _ => by
          simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
            List.getD_cons_succ]) (ran_mem hUN)
      refine ⟨hyN, ?_⟩
      rw [show F y.rank.toZFSet = relCollapseStep N S₀ E y.rank.toZFSet
        (wfRecGraph (relCollapseStep N S₀ E) y.rank.toZFSet) from wfRec_eq _ _]
      unfold relCollapseStep
      have hyPow : y ∈ TransitiveModel.powersetIn N (ran U) :=
        (TransitiveModel.mem_powersetIn (ran_mem hUN)).mpr ⟨hyN, hySubRanU⟩
      refine ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hyaS, hyPow⟩, apply ι y, hyaS, y, hyPow,
        rfl, fun b hbS hba => ?_, fun w hwy => ?_, fun b hbS hba w _ hbwU => ?_⟩
      · obtain ⟨u, hub⟩ := mem_ran.mp (hS₀Eq ▸ hbS)
        have huT : u ∈ T := hιDom ▸ mem_dom.mpr ⟨b, hub⟩
        have hbEq : b = apply ι u := (apply_eq_of_mem hιFn hub).symm
        have huy : u ∈ y := (hMemE u huT y hyT).mp (hbEq ▸ hba)
        have huRkMem : u.rank.toZFSet ∈ y.rank.toZFSet :=
          Ordinal.mem_toZFSet_iff.mpr ⟨u.rank, ZFSet.rank_lt_of_mem huy, rfl⟩
        have hbuU : ZFSet.pair b u ∈ U := hbEq.symm ▸ ZFSet.mem_sUnion.mpr ⟨F u.rank.toZFSet,
          mem_ran.mpr ⟨u.rank.toZFSet, mem_wfRecGraph.mpr ⟨u.rank.toZFSet, huRkMem, rfl⟩⟩,
          (ih u huy huT).2⟩
        exact ⟨u, mem_ran.mpr ⟨b, hbuU⟩, hbuU⟩
      · have hwT : w ∈ T := hTTrans y hyT hwy
        have hwRkMem : w.rank.toZFSet ∈ y.rank.toZFSet :=
          Ordinal.mem_toZFSet_iff.mpr ⟨w.rank, ZFSet.rank_lt_of_mem hwy, rfl⟩
        exact ⟨apply ι w,
          hS₀Eq.symm ▸ mem_ran.mpr ⟨w, pair_apply_mem hιFn (hιDom.symm ▸ hwT)⟩,
          (hMemE w hwT y hyT).mpr hwy, ZFSet.mem_sUnion.mpr ⟨F w.rank.toZFSet,
            mem_ran.mpr ⟨w.rank.toZFSet, mem_wfRecGraph.mpr ⟨w.rank.toZFSet, hwRkMem, rfl⟩⟩,
            (ih w hwy hwT).2⟩⟩
      · obtain ⟨u, hub⟩ := mem_ran.mp (hS₀Eq ▸ hbS)
        have huT : u ∈ T := hιDom ▸ mem_dom.mpr ⟨b, hub⟩
        have hbEq : b = apply ι u := (apply_eq_of_mem hιFn hub).symm
        obtain ⟨S, hSRan, hbwS⟩ := ZFSet.mem_sUnion.mp hbwU
        obtain ⟨β, hβS⟩ := mem_ran.mp hSRan
        obtain ⟨β', _, hEq⟩ := mem_wfRecGraph.mp hβS
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
        exact (hFUniq β u huT w (hbEq ▸ hbwS)) ▸ (hMemE u huT y hyT).mp (hbEq ▸ hba)
  exact fun y hyT => (hFHit y hyT).1

/-- Let `λ` be an infinite cardinal in `M`, let `poset.P, poset.le ∈ H(λ^+)^M`, and let `G'` be
`N_U`-generic for `poset`. Every set `x ∈ M[G']` whose transitive closure `tc {x}` injects into `λ`
inside `M[G']` belongs to `N_U[G']`. -/
theorem mem_ultrapower_extension_of_hasInjectionIn_tc (M : CTM.{u})
    (poset : ForcingPoset M.carrier) {κ lam U x : ZFSet.{u}}
    (hSC : IsSupercompactIn M.carrier κ)
    (hlamM : lam ∈ M.carrier) (hlamCard : IsCardinalIn M.carrier lam)
    (hWlam : ZFSet.omega.{u} ⊆ lam)
    (hU : IsNormalFineKappaCompleteUltrafilterIn M.carrier κ lam U)
    (hPH : poset.P ∈ heredCardLtIn M.carrier (cardSuccIn M.carrier lam))
    (hLeH : poset.le ∈ heredCardLtIn M.carrier (cardSuccIn M.carrier lam))
    {G' : Set ZFSet.{u}}
    (hG'_N : IsGeneric
      (⟨poset.P, poset.le, poset.one,
        heredCardLtIn_subset_ultrapower hSC.1 hSC.2.1 hSC.2.2.1.1 hlamM hlamCard.1 hU _ hPH,
        heredCardLtIn_subset_ultrapower hSC.1 hSC.2.1 hSC.2.2.1.1 hlamM hlamCard.1 hU _ hLeH,
        TransitiveModel.trans (M := (ultrapowerCTM M hSC.1 hSC.2.1 hlamM hU).carrier)
          (heredCardLtIn_subset_ultrapower hSC.1 hSC.2.1 hSC.2.2.1.1 hlamM hlamCard.1 hU _ hPH)
          poset.one_mem_P,
        poset.one_mem_P, poset.le_subset, poset.le_refl, poset.le_trans, poset.le_one⟩ :
        ForcingPoset (ultrapowerCTM M hSC.1 hSC.2.1 hlamM hU).carrier) G')
    (hxMG : x ∈ genericExtension M.carrier poset.P G')
    (hTcInj : HasInjectionIn (genericExtension M.carrier poset.P G') (tc {x}) lam) :
    x ∈ genericExtension (ultrapowerCTM M hSC.1 hSC.2.1 hlamM hU).carrier poset.P G' := by
  have : TransitiveModel M.carrier := M.model
  have hG'_M : IsGeneric poset G' :=
    isGeneric_of_ultrapower_generic M poset hSC hlamM hlamCard.1 hU hPH hLeH hG'_N
  let MG := (M.extend poset hG'_M).carrier
  have : TransitiveModel MG := (M.extend poset hG'_M).model
  let N_U := ultrapowerCTM M hSC.1 hSC.2.1 hlamM hU
  let posetN : ForcingPoset N_U.carrier :=
    ⟨poset.P, poset.le, poset.one,
      heredCardLtIn_subset_ultrapower hSC.1 hSC.2.1 hSC.2.2.1.1 hlamM hlamCard.1 hU _ hPH,
      heredCardLtIn_subset_ultrapower hSC.1 hSC.2.1 hSC.2.2.1.1 hlamM hlamCard.1 hU _ hLeH,
      TransitiveModel.trans (M := N_U.carrier)
        (heredCardLtIn_subset_ultrapower hSC.1 hSC.2.1 hSC.2.2.1.1 hlamM hlamCard.1 hU _ hPH)
        poset.one_mem_P,
      poset.one_mem_P, poset.le_subset, poset.le_refl, poset.le_trans, poset.le_one⟩
  let NG := (N_U.extend posetN hG'_N).carrier
  have : TransitiveModel NG := (N_U.extend posetN hG'_N).model
  have hθM := cardSuccIn_mem (M := M.carrier) hlamM
  obtain ⟨hθReg, hWθ⟩ := isRegularCardinalIn_cardSuccIn hlamM hlamCard hWlam
  have hlamθ : lam ∈ cardSuccIn M.carrier lam := mem_cardSuccIn_of_isOrdinal hlamM hlamCard.1
  have hlamH : lam ∈ heredCardLtIn M.carrier (cardSuccIn M.carrier lam) :=
    ordinal_mem_heredCardLtIn hθM hθReg.1 hlamθ
  have hLamProdH := prod_mem_heredCardLtIn hθM hθReg hWθ hlamH hlamH
  let T := tc ({x} : ZFSet.{u})
  have hTMG : T ∈ MG := tc_mem (TransitiveModel.singleton_mem hxMG)
  have hxT : x ∈ T := subset_tc _ (ZFSet.mem_singleton.mpr rfl)
  obtain ⟨ι, hιMG, hιInj⟩ := hTcInj
  have hιFn : IsFunction ι := isFunction_of_isFunc hιInj.1
  have hιDom : dom ι = T := dom_eq_of_isFunc hιInj.1
  let S₀ := ran ι
  have hS₀MG : S₀ ∈ MG := ran_mem hιMG
  have hS₀Sub : S₀ ⊆ lam := fun a ha =>
    let ⟨y, hya⟩ := mem_ran.mp ha; (ZFSet.pair_mem_prod.mp (hιInj.1.1 hya)).2
  have hS₀NG : S₀ ∈ NG :=
    subset_mem_ultrapower_extension M poset hSC hlamM hlamCard hWlam hU hPH hLeH hlamH hG'_N
      hS₀MG hS₀Sub
  let E := ZFSet.sep (fun pr => ∃ y ∈ T, ∃ z ∈ T, y ∈ z ∧
      pr = ZFSet.pair (apply ι y) (apply ι z)) (ZFSet.prod S₀ S₀)
  have hEMG : E ∈ MG := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ y ∈ ρ 1, ∃ z ∈ ρ 1, y ∈ z ∧
          ∃ a ∈ ρ 2, ZFSet.pair y a ∈ ρ 3 ∧ ∃ b ∈ ρ 2, ZFSet.pair z b ∈ ρ 3 ∧
            ρ 0 = ZFSet.pair a b) :=
      PureDelta0.bex 1 (PureDelta0.bex 2 ((PureDelta0.mem 1 0).and
        (PureDelta0.bex 4 ((PureDelta0.pair_mem 2 0 6).and
          (PureDelta0.bex 5 ((PureDelta0.pair_mem 2 0 7).and (PureDelta0.isPair 1 0 4)))))))
    have hD := hRaw.toDefinable1 (M := MG) [T, S₀, ι] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl <;> assumption)
    refine TransitiveModel.sep_mem_of_definable (hD.of_iff fun pr _ => ?_)
      (TransitiveModel.prod_mem hS₀MG hS₀MG)
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
    refine exists_congr fun y => and_congr_right fun hyT =>
      exists_congr fun z => and_congr_right fun hzT => and_congr_right fun _ => ?_
    have hyApp := pair_apply_mem hιFn (hιDom.symm ▸ hyT)
    have hzApp := pair_apply_mem hιFn (hιDom.symm ▸ hzT)
    exact ⟨fun ⟨a, _, hya, b, _, hzb, hEq⟩ => by
        rw [← apply_eq_of_mem hιFn hya, ← apply_eq_of_mem hιFn hzb] at hEq; exact hEq,
      fun hEq => ⟨apply ι y, mem_ran.mpr ⟨y, hyApp⟩, hyApp, apply ι z, mem_ran.mpr ⟨z, hzApp⟩,
        hzApp, hEq⟩⟩
  have hESub : E ⊆ ZFSet.prod lam lam := fun pr hpr => by
    obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.sep_subset hpr)
    exact ZFSet.pair_mem_prod.mpr ⟨hS₀Sub ha, hS₀Sub hb⟩
  have hENG : E ∈ NG :=
    subset_mem_ultrapower_extension M poset hSC hlamM hlamCard hWlam hU hPH hLeH hLamProdH hG'_N
      hEMG hESub
  have hMemE : ∀ y ∈ T, ∀ z ∈ T,
      ZFSet.pair (apply ι y) (apply ι z) ∈ E ↔ y ∈ z := fun y hyT z hzT => by
    rw [ZFSet.mem_sep, ZFSet.pair_mem_prod]
    have hya : apply ι y ∈ S₀ := mem_ran.mpr ⟨y, pair_apply_mem hιFn (hιDom.symm ▸ hyT)⟩
    have hza : apply ι z ∈ S₀ := mem_ran.mpr ⟨z, pair_apply_mem hιFn (hιDom.symm ▸ hzT)⟩
    refine ⟨fun ⟨_, y', hy'T, z', hz'T, hy'z', hEq⟩ => ?_,
      fun hyz => ⟨⟨hya, hza⟩, y, hyT, z, hzT, hyz, rfl⟩⟩
    obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp hEq
    exact (hιInj.apply_inj hyT hy'T h1) ▸ (hιInj.apply_inj hzT hz'T h2) ▸ hy'z'
  have hRkNG : ∀ y ∈ T, y.rank.toZFSet ∈ NG := fun y hyT => by
    obtain ⟨τy, hτyM, _, hValy⟩ := TransitiveModel.trans (M := MG) hTMG hyT
    have hyRkM : y.rank.toZFSet ∈ M.carrier := by
      rcases lt_or_eq_of_le (hValy ▸ rank_val_le G' τy) with hlt | hEq
      · exact TransitiveModel.trans (rank_toZFSet_mem hτyM)
          (Ordinal.mem_toZFSet_iff.mpr ⟨y.rank, hlt, rfl⟩)
      · rw [hEq]; exact rank_toZFSet_mem hτyM
    exact subset_genericExtension posetN hG'_N.one_mem
      (ord_mem_ultrapowerCarrier hSC.1 hSC.2.1 hlamM hU hyRkM (ZFSet.isOrdinal_toZFSet _))
  exact relCollapse_mem_of_iso (isTransitive_tc _) hS₀NG hENG hιInj rfl hMemE hRkNG x hxT

end

end TopologyByExample.Forcing
