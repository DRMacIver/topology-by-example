/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Forces.Formula
public import TopologyByExample.Forcing.LargeCardinals.Laver.Formulas
public import TopologyByExample.Forcing.Names.Pools
public import TopologyByExample.Forcing.Preservation.KappaCCCardinals
public import TopologyByExample.Forcing.Proper.ClubWitness
public import TopologyByExample.Forcing.ProperForcingAxiom.Collapses
public import TopologyByExample.Forcing.ProperForcingAxiom.Formulas
public import TopologyByExample.Forcing.ProperForcingAxiom.Holds
public import TopologyByExample.Forcing.ProperForcingAxiom.Iteration
public import TopologyByExample.Forcing.ProperForcingAxiom.Sentence
public import TopologyByExample.Forcing.ProperForcingAxiom.Size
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
# Powers in the extension

Let `κ` be supercompact in `M`, and consider an extension of `M` by the iteration guided by a Laver
function. It satisfies `2^ℵ₀ = 2^ℵ₁ = ℵ₂`. If `2^κ = κ⁺` in `M`, then it satisfies `2^𝔠 < ℵ_ω`.

This file was written by Gemini (Google's AI model) and refactored by Antigravity (Google's AI
model) and Claude (Anthropic's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

section

/-- For any `κ`-cc forcing poset of size `≤ κ` in a model where `κ` is supercompact (hence strongly
inaccessible), `|antichainsIn M poset|^M ≤ κ`. -/
private theorem hasInjectionIn_antichainsIn_of_hasKappaCC {M : Set ZFSet.{u}} [TransitiveModel M]
    {κ : ZFSet.{u}} (hSC : IsSupercompactIn M κ) (poset : ForcingPoset M)
    (hKcc : HasKappaCC M poset κ) (hPInj : HasInjectionIn M poset.P κ) :
    HasInjectionIn M (antichainsIn M poset) κ := by
  have hκM := hSC.1; have hWκ := hSC.2.1; have hκReg := hSC.2.2.1; have hκOrd := hκReg.1.1
  have hWκSub : ZFSet.omega.{u} ⊆ κ := hκOrd.isTransitive _ hWκ
  have hSI := isStronglyInaccessibleIn_of_isSupercompactIn hSC
  have hAntM := antichainsIn_mem poset
  -- Bounded subsets of `κ`: `U = ⋃_{γ ∈ κ} 𝒫^M(γ)` has size `≤ κ` in `M`.
  let U := ZFSet.sep (fun s => ∃ γ ∈ κ, s ⊆ γ) (TransitiveModel.powersetIn M κ)
  have hUM : U ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ∃ γ ∈ ρ 1, ρ 0 ⊆ γ) :=
      PureDelta0.bex 1 (PureDelta0.subset 1 0)
    have hD := hRaw.toDefinable1 (M := M) [κ] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz; exact hz ▸ hκM)
    exact TransitiveModel.sep_mem_of_definable (hD.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero])
      (TransitiveModel.powersetIn_mem hκM)
  let powAt : ZFSet.{u} → ZFSet.{u} := fun γ =>
    open Classical in if γ ∈ κ then TransitiveModel.powersetIn M γ else ∅
  have hPowAtDef : Definable2 M (fun γ y => y = powAt γ) := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        (ρ 0 ∈ ρ 2 ∧ (∀ s ∈ ρ 1, s ⊆ ρ 0) ∧ (∀ s ∈ ρ 3, s ⊆ ρ 0 → s ∈ ρ 1)) ∨
        (ρ 0 ∉ ρ 2 ∧ ∀ s ∈ ρ 1, s ≠ s)) :=
      ((PureDelta0.mem 0 2).and ((PureDelta0.ball 1 (PureDelta0.subset 0 1)).and
        (PureDelta0.ball 3 ((PureDelta0.subset 0 1).imp (PureDelta0.mem 0 2))))).or
      ((PureDelta0.mem 0 2).not.and (PureDelta0.ball 1 (PureDelta0.eq 0 0).not))
    have hD := (((hRaw.toDefinablePred (M := M)).reindex
      (fun | 0 => 2 | 1 => 3 | 2 => 0 | 3 => 1 | n => n)).spec hκM).spec hUM
    refine hD.of_iff fun ρ hρ => ?_
    simp only [Function.comp_apply, envCons_zero, envCons_succ, powAt]
    by_cases hγ : ρ 0 ∈ κ
    · simp only [hγ, ↓reduceIte, not_true_eq_false, false_and, or_false, true_and]
      have hγM := TransitiveModel.trans hκM hγ
      constructor
      · rintro ⟨h1, h2⟩; ext s
        rw [TransitiveModel.mem_powersetIn hγM]
        exact ⟨fun hs => ⟨TransitiveModel.trans (hρ 1) hs, h1 s hs⟩,
          fun ⟨hsM, hsγ⟩ => h2 s (ZFSet.mem_sep.mpr
            ⟨(TransitiveModel.mem_powersetIn hκM).mpr
              ⟨hsM, fun x hx => hκOrd.isTransitive _ hγ (hsγ hx)⟩, ρ 0, hγ, hsγ⟩) hsγ⟩
      · intro hEq; rw [hEq]
        exact ⟨fun s hs => ((TransitiveModel.mem_powersetIn hγM).mp hs).2,
          fun s hs hsγ => (TransitiveModel.mem_powersetIn hγM).mpr
            ⟨TransitiveModel.trans hUM hs, hsγ⟩⟩
    · simp only [hγ, ↓reduceIte, not_false_eq_true, false_and, false_or, true_and]
      constructor
      · intro h; ext s
        exact ⟨fun hs => (h s hs rfl).elim, fun hs => (ZFSet.notMem_empty _ hs).elim⟩
      · intro hEq; rw [hEq]; intro s hs; exact (ZFSet.notMem_empty _ hs).elim
  obtain ⟨F, hFM, hFFn, hFdom, hFapp⟩ := mkFuncIn_mem hκM (fun γ hγ => by
    dsimp only [powAt]; simp only [hγ, ↓reduceIte]; exact TransitiveModel.powersetIn_mem
      (TransitiveModel.trans hκM hγ)) hPowAtDef
  have hUSub : U ⊆ ZFSet.sUnion (ran F) := fun s hs => by
    obtain ⟨hsPow, γ, hγκ, hsγ⟩ := ZFSet.mem_sep.mp hs
    refine ZFSet.mem_sUnion.mpr ⟨apply F γ,
      mem_ran.mpr ⟨γ, pair_apply_mem hFFn (hFdom ▸ hγκ)⟩, ?_⟩
    rw [hFapp γ hγκ]; dsimp only [powAt]; simp only [hγκ, ↓reduceIte]
    exact (TransitiveModel.mem_powersetIn (TransitiveModel.trans hκM hγκ)).mpr
      ⟨((TransitiveModel.mem_powersetIn hκM).mp hsPow).1, hsγ⟩
  have hUInj : HasInjectionIn M U κ :=
    hasInjectionIn_trans hUM (TransitiveModel.sUnion_mem (ran_mem hFM)) hκM
      (hasInjectionIn_of_subset hUM hUSub)
      (hasInjectionIn_sUnion_of_indexed_card hκM hκReg.1 hWκSub hκM (hasInjectionIn_refl hκM)
        hFM hFFn hFdom fun γ hγ => by
          rw [hFapp γ hγ]; dsimp only [powAt]; simp only [hγ, ↓reduceIte]; exact hSI.2.2.1 γ hγ)
  -- Map `B ∈ antichainsIn M poset` injectively to `ι '' B ∈ U`.
  obtain ⟨ι, hιM, hιInj⟩ := hPInj
  let Φ := ZFSet.sep (fun pr => ∃ B ∈ antichainsIn M poset, ∃ S ∈ U,
      pr = ZFSet.pair B S ∧
      (∀ y ∈ S, ∃ p ∈ B, ZFSet.pair p y ∈ ι) ∧
      (∀ p ∈ B, ∃ y ∈ S, ZFSet.pair p y ∈ ι)) (ZFSet.prod (antichainsIn M poset) U)
  have hΦM : Φ ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ∃ B ∈ ρ 1, ∃ S ∈ ρ 2,
        ρ 0 = ZFSet.pair B S ∧
        (∀ y ∈ S, ∃ p ∈ B, ZFSet.pair p y ∈ ρ 3) ∧
        (∀ p ∈ B, ∃ y ∈ S, ZFSet.pair p y ∈ ρ 3)) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        ((PureDelta0.ball 0 (PureDelta0.bex 2 (PureDelta0.pair_mem 0 1 7))).and
          (PureDelta0.ball 1 (PureDelta0.bex 1 (PureDelta0.pair_mem 1 0 7))))))
    have hD := hRaw.toDefinable1 (M := M) [antichainsIn M poset, U, ι] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
        List.getD_cons_succ]) (TransitiveModel.prod_mem hAntM hUM)
  have hΦInj : IsInjection (antichainsIn M poset) U Φ := by
    refine ⟨⟨ZFSet.sep_subset, fun B hB => ?_⟩, fun B₁ hB₁ B₂ hB₂ S _ h1 h2 => ?_⟩
    · obtain ⟨hBM, hBSub, hBAnt⟩ := (mem_antichainsIn poset).mp hB
      let img := ZFSet.sep (fun y => ∃ p ∈ B, ZFSet.pair p y ∈ ι) κ
      have himgM : img ∈ M := by
        have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ∃ p ∈ ρ 1, ZFSet.pair p (ρ 0) ∈ ρ 2) :=
          PureDelta0.bex 1 (PureDelta0.pair_mem 0 1 3)
        have hD := hRaw.toDefinable1 (M := M) [B, ι] (fun z hz => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl <;> assumption)
        exact TransitiveModel.sep_mem_of_definable (hD.of_iff fun _ _ => by
          simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
            List.getD_cons_succ]) hκM
      obtain ⟨δ, hδLt, hBInjδ⟩ := hKcc B hBM ⟨hBSub, hBAnt⟩
      have hδM := TransitiveModel.trans hκM hδLt
      have himgInjB : HasInjectionIn M img B := by
        let rι := restrict ι B
        have hrM : rι ∈ M := restrict_mem hιM hBM
        have hrFunc : ZFSet.IsFunc B img rι :=
          ⟨fun z hz => by
            obtain ⟨hzι, x, hxB, y', hEq⟩ := mem_restrict.mp hz
            obtain ⟨p, _, y, hyκ, hEq2⟩ := ZFSet.mem_prod.mp (hιInj.1.1 hzι)
            have hpEq : p = x := (ZFSet.pair_inj.mp (hEq2.symm.trans hEq)).1
            rw [hEq2] at hzι ⊢
            exact ZFSet.pair_mem_prod.mpr ⟨hpEq ▸ hxB,
              ZFSet.mem_sep.mpr ⟨hyκ, p, hpEq ▸ hxB, hzι⟩⟩,
           fun p hp => by
            obtain ⟨y, hpy, hUniq⟩ := hιInj.1.2 p (hBSub hp)
            exact ⟨y, mem_restrict.mpr ⟨hpy, p, hp, y, rfl⟩,
              fun y' h' => hUniq y' (mem_restrict.mp h').1⟩⟩
        exact hasInjectionIn_of_hasSurjectionIn himgM hBM ⟨rι, hrM, hrFunc, fun y hy => by
          obtain ⟨_, p, hpB, hpy⟩ := ZFSet.mem_sep.mp hy
          exact ⟨p, hpB, mem_restrict.mpr ⟨hpy, p, hpB, y, rfl⟩⟩⟩
      have himgLt : ∃ δ' ∈ κ, HasInjectionIn M img δ' :=
        ⟨δ, hδLt, hasInjectionIn_trans himgM hBM hδM himgInjB hBInjδ⟩
      obtain ⟨γ, hγκ, hγBd⟩ := exists_bound_lt_of_regular hκM hκReg hWκ himgM
        ZFSet.sep_subset himgLt
      have himgU : img ∈ U := ZFSet.mem_sep.mpr
        ⟨(TransitiveModel.mem_powersetIn hκM).mpr ⟨himgM, ZFSet.sep_subset⟩, γ, hγκ, hγBd⟩
      refine ⟨img, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hB, himgU⟩, B, hB, img, himgU,
        rfl, fun y hy => (ZFSet.mem_sep.mp hy).2, fun p hp => by
          obtain ⟨y, hpy, _⟩ := hιInj.1.2 p (hBSub hp)
          exact ⟨y, ZFSet.mem_sep.mpr ⟨(ZFSet.pair_mem_prod.mp (hιInj.1.1 hpy)).2, p, hp, hpy⟩,
            hpy⟩⟩, fun S' hS' => ?_⟩
      obtain ⟨_, B', _, S'', _, hEq, hS1, hS2⟩ := ZFSet.mem_sep.mp hS'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
      ext y; constructor
      · intro hy; obtain ⟨p, hpB, hpy⟩ := hS1 y hy
        exact ZFSet.mem_sep.mpr ⟨(ZFSet.pair_mem_prod.mp (hιInj.1.1 hpy)).2, p, hpB, hpy⟩
      · intro hy; obtain ⟨_, p, hpB, hpy⟩ := ZFSet.mem_sep.mp hy
        obtain ⟨y', hy'S', hpy'⟩ := hS2 p hpB
        exact ((isFunction_of_isFunc hιInj.1).2 p y y' hpy hpy').symm ▸ hy'S'
    · obtain ⟨_, _, _, _, _, hEq1, h1a, h1b⟩ := ZFSet.mem_sep.mp h1
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq1
      obtain ⟨_, _, _, _, _, hEq2, h2a, h2b⟩ := ZFSet.mem_sep.mp h2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq2
      have hB₁Sub := ((mem_antichainsIn poset).mp hB₁).2.1
      have hB₂Sub := ((mem_antichainsIn poset).mp hB₂).2.1
      ext p; constructor
      · intro hp1
        obtain ⟨y, hyS, hpy⟩ := h1b p hp1
        obtain ⟨p₂, hp2, hp₂y⟩ := h2a y hyS
        exact hιInj.2 p (hB₁Sub hp1) p₂ (hB₂Sub hp2) y
          (ZFSet.pair_mem_prod.mp (hιInj.1.1 hpy)).2 hpy hp₂y ▸ hp2
      · intro hp2
        obtain ⟨y, hyS, hpy⟩ := h2b p hp2
        obtain ⟨p₁, hp1, hp₁y⟩ := h1a y hyS
        exact hιInj.2 p (hB₂Sub hp2) p₁ (hB₁Sub hp1) y
          (ZFSet.pair_mem_prod.mp (hιInj.1.1 hpy)).2 hpy hp₁y ▸ hp1
  exact hasInjectionIn_trans hAntM hUM hκM ⟨Φ, hΦM, hΦInj⟩ hUInj

/-- For any supercompact cardinal `κ` in `M`, `|κ^{ω₁}|^M ≤ κ` (since `κ` is regular and strongly
inaccessible and `ω₁^M < κ`). -/
private theorem hasInjectionIn_funsIn_aleph1_kappa {M : Set ZFSet.{u}} [TransitiveModel M]
    {κ : ZFSet.{u}} (hSC : IsSupercompactIn M κ) :
    HasInjectionIn M (TransitiveModel.funsIn M (aleph1In M) κ) κ := by
  have hκM := hSC.1; have hWκ := hSC.2.1; have hκReg := hSC.2.2.1; have hκOrd := hκReg.1.1
  have hWκSub : ZFSet.omega.{u} ⊆ κ := hκOrd.isTransitive _ hWκ
  have hSI := isStronglyInaccessibleIn_of_isSupercompactIn hSC
  have hω₁κ : aleph1In M ∈ κ := aleph1In_mem_of_isSupercompactIn hSC
  let Fall := TransitiveModel.funsIn M (aleph1In M) κ
  have hFallM : Fall ∈ M := TransitiveModel.funsIn_mem aleph1In_mem hκM
  let funAt : ZFSet.{u} → ZFSet.{u} := fun γ =>
    open Classical in if γ ∈ κ then TransitiveModel.funsIn M (aleph1In M) γ else ∅
  have hFunAtDef : Definable2 M (fun γ y => y = funAt γ) := by
    have hSubCond : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∀ p ∈ ρ 0, ∃ a ∈ ρ 4, ∃ b ∈ ρ 1, p = ZFSet.pair a b) :=
      PureDelta0.ball 0 (PureDelta0.bex 5 (PureDelta0.bex 3 (PureDelta0.isPair 1 0 2)))
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        (ρ 0 ∈ ρ 2 ∧
          (∀ f ∈ ρ 1, f ∈ ρ 3 ∧ ∀ p ∈ f, ∃ a ∈ ρ 4, ∃ b ∈ ρ 0, p = ZFSet.pair a b) ∧
          (∀ f ∈ ρ 3, (∀ p ∈ f, ∃ a ∈ ρ 4, ∃ b ∈ ρ 0, p = ZFSet.pair a b) → f ∈ ρ 1)) ∨
        (ρ 0 ∉ ρ 2 ∧ ∀ s ∈ ρ 1, s ≠ s)) :=
      ((PureDelta0.mem 0 2).and
        ((PureDelta0.ball 1 ((PureDelta0.mem 0 4).and
            (PureDelta0.ball 0 (PureDelta0.bex 6 (PureDelta0.bex 3
              (PureDelta0.isPair 1 0 2)))))).and
          (PureDelta0.ball 3
            ((PureDelta0.ball 0 (PureDelta0.bex 6 (PureDelta0.bex 3
              (PureDelta0.isPair 1 0 2)))).imp (PureDelta0.mem 0 2))))).or
      ((PureDelta0.mem 0 2).not.and (PureDelta0.ball 1 (PureDelta0.eq 0 0).not))
    have _ := hSubCond
    have hD := ((((hRaw.toDefinablePred (M := M)).reindex
      (fun | 0 => 3 | 1 => 4 | 2 => 0 | 3 => 1 | 4 => 2 | n => n)).spec hκM).spec hFallM).spec
      aleph1In_mem
    refine hD.of_iff fun ρ hρ => ?_
    simp only [Function.comp_apply, envCons_zero, envCons_succ, funAt]
    by_cases hγ : ρ 0 ∈ κ
    · simp only [hγ, ↓reduceIte, not_true_eq_false, false_and, or_false, true_and]
      have hγM := TransitiveModel.trans hκM hγ
      constructor
      · rintro ⟨h1, h2⟩; ext f
        rw [TransitiveModel.mem_funsIn aleph1In_mem hγM]
        constructor
        · intro hf
          obtain ⟨hfFall, hfBnd⟩ := h1 f hf
          obtain ⟨hfM, hfFunc⟩ := (TransitiveModel.mem_funsIn aleph1In_mem hκM).mp hfFall
          exact ⟨hfM, fun p hp => by
            obtain ⟨a, ha, b, hb, rfl⟩ := hfBnd p hp
            exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩, hfFunc.2⟩
        · rintro ⟨hfM, hfFunc⟩
          refine h2 f ((TransitiveModel.mem_funsIn aleph1In_mem hκM).mpr
            ⟨hfM, fun p hp => by
              obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hfFunc.1 hp)
              exact ZFSet.pair_mem_prod.mpr ⟨ha, hκOrd.isTransitive _ hγ hb⟩, hfFunc.2⟩)
            (fun p hp => by
              obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hfFunc.1 hp)
              exact ⟨a, ha, b, hb, rfl⟩)
      · intro hEq; rw [hEq]
        refine ⟨fun f hf => ?_, fun f hf hBnd => ?_⟩
        · obtain ⟨hfM, hfFunc⟩ := (TransitiveModel.mem_funsIn aleph1In_mem hγM).mp hf
          refine ⟨(TransitiveModel.mem_funsIn aleph1In_mem hκM).mpr ⟨hfM, fun p hp => by
            obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hfFunc.1 hp)
            exact ZFSet.pair_mem_prod.mpr ⟨ha, hκOrd.isTransitive _ hγ hb⟩, hfFunc.2⟩,
           fun p hp => by
            obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hfFunc.1 hp)
            exact ⟨a, ha, b, hb, rfl⟩⟩
        · obtain ⟨hfM, hfFunc⟩ := (TransitiveModel.mem_funsIn aleph1In_mem hκM).mp hf
          exact (TransitiveModel.mem_funsIn aleph1In_mem hγM).mpr ⟨hfM, fun p hp => by
            obtain ⟨a, ha, b, hb, rfl⟩ := hBnd p hp
            exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩, hfFunc.2⟩
    · simp only [hγ, ↓reduceIte, not_false_eq_true, false_and, false_or, true_and]
      constructor
      · intro h; ext s
        exact ⟨fun hs => (h s hs rfl).elim, fun hs => (ZFSet.notMem_empty _ hs).elim⟩
      · intro hEq; rw [hEq]; intro s hs; exact (ZFSet.notMem_empty _ hs).elim
  obtain ⟨F, hFM, hFFn, hFdom, hFapp⟩ := mkFuncIn_mem hκM (fun γ hγ => by
    dsimp only [funAt]; simp only [hγ, ↓reduceIte]
    exact TransitiveModel.funsIn_mem aleph1In_mem (TransitiveModel.trans hκM hγ)) hFunAtDef
  have hSub : Fall ⊆ ZFSet.sUnion (ran F) := fun f hf => by
    obtain ⟨hfM, hfFunc⟩ := (TransitiveModel.mem_funsIn aleph1In_mem hκM).mp hf
    obtain ⟨γ, hγκ, hγBd⟩ := hκReg.2.2 (aleph1In M) hω₁κ f hfM hfFunc
    refine ZFSet.mem_sUnion.mpr ⟨apply F γ, mem_ran.mpr ⟨γ, pair_apply_mem hFFn (hFdom ▸ hγκ)⟩, ?_⟩
    rw [hFapp γ hγκ]; dsimp only [funAt]; simp only [hγκ, ↓reduceIte]
    exact (TransitiveModel.mem_funsIn aleph1In_mem (TransitiveModel.trans hκM hγκ)).mpr
      ⟨hfM, fun p hp => by
        obtain ⟨a, ha, b, _, rfl⟩ := ZFSet.mem_prod.mp (hfFunc.1 hp)
        have hbEq : b = apply f a := (apply_eq_of_mem (isFunction_of_isFunc hfFunc) hp).symm
        exact ZFSet.pair_mem_prod.mpr ⟨ha, hbEq ▸ hγBd a ha⟩, hfFunc.2⟩
  exact hasInjectionIn_trans hFallM (TransitiveModel.sUnion_mem (ran_mem hFM)) hκM
    (hasInjectionIn_of_subset hFallM hSub)
    (hasInjectionIn_sUnion_of_indexed_card hκM hκReg.1 hWκSub hκM (hasInjectionIn_refl hκM)
      hFM hFFn hFdom fun γ hγ => by
        rw [hFapp γ hγ]; dsimp only [funAt]; simp only [hγ, ↓reduceIte]
        exact hSI.2.2.2.2.1 γ hγ _ hω₁κ)

/-- Let `κ` be supercompact in `M`, and let `P` be a poset of size at most `κ` with the `κ`-chain
condition. In every extension by `P` with the same `ω₁` as `M`, the power set of `ω₁` has size at
most `κ`. -/
theorem powersetIn_aleph1_le_of_hasKappaCC (M : CTM.{u}) {κ : ZFSet.{u}}
    (hSC : IsSupercompactIn M.carrier κ) (P : ForcingPoset M.carrier)
    (hcc : HasKappaCC M.carrier P κ) (hsize : HasInjectionIn M.carrier P.P κ) {G : Set ZFSet.{u}}
    (hG : IsGeneric P G) (hω₁Eq : aleph1In (M.extend P hG).carrier = aleph1In M.carrier) :
    HasInjectionIn (M.extend P hG).carrier
      (TransitiveModel.powersetIn (M.extend P hG).carrier (aleph1In (M.extend P hG).carrier))
      κ := by
  have hκM := hSC.1
  let MG := (M.extend P hG).carrier
  have hSub : M.carrier ⊆ MG := subset_genericExtension P hG.one_mem
  rw [hω₁Eq]
  have h1 := ccc_powersetIn_injects_funsIn_antichains M P hG aleph1In_mem
  have hAntκ : HasInjectionIn M.carrier (antichainsIn M.carrier P) κ :=
    hasInjectionIn_antichainsIn_of_hasKappaCC hSC P
      hcc
      hsize
  have hFunsκ : HasInjectionIn M.carrier
      (TransitiveModel.funsIn M.carrier (aleph1In M.carrier) (antichainsIn M.carrier P)) κ :=
    hasInjectionIn_trans
      (TransitiveModel.funsIn_mem aleph1In_mem (antichainsIn_mem P))
      (TransitiveModel.funsIn_mem aleph1In_mem hκM) hκM
      (hasInjectionIn_funsIn_of_codomain aleph1In_mem (antichainsIn_mem P) hκM hAntκ)
      (hasInjectionIn_funsIn_aleph1_kappa hSC)
  obtain ⟨e, heM, heInj⟩ := hFunsκ
  exact hasInjectionIn_trans (TransitiveModel.powersetIn_mem (hSub aleph1In_mem))
    (hSub (TransitiveModel.funsIn_mem aleph1In_mem (antichainsIn_mem P))) (hSub hκM) h1
    ⟨e, hSub heM, heInj⟩

/-- `𝒫^{M[G_κ]}(ω₁^{M[G_κ]})` injects into `κ` inside `M[G_κ]`. -/
theorem pfaIter_powerset_aleph1_le_kappa (M : CTM.{u}) {κ f : ZFSet.{u}}
    (hSC : IsSupercompactIn M.carrier κ) (hfLaver : IsLaverFunctionIn M.carrier κ f)
    {G_κ : Set ZFSet.{u}}
    (hG_κ : IsGeneric (pfaIterPoset M hSC.1 hSC.2.2.1.1.1 hfLaver.1) G_κ) :
    HasInjectionIn (M.extend (pfaIterPoset M hSC.1 hSC.2.2.1.1.1 hfLaver.1) hG_κ).carrier
      (TransitiveModel.powersetIn
        (M.extend (pfaIterPoset M hSC.1 hSC.2.2.1.1.1 hfLaver.1) hG_κ).carrier
        (aleph1In (M.extend (pfaIterPoset M hSC.1 hSC.2.2.1.1.1 hfLaver.1) hG_κ).carrier)) κ := by
  exact powersetIn_aleph1_le_of_hasKappaCC M hSC _
    (pfaIterPoset_hasKappaCC M hSC hfLaver.1 hfLaver.2.1)
    (hasInjectionIn_pfaIterPoset_kappa M hSC hfLaver.1 hfLaver.2.1) hG_κ
    (pfaIterPoset_preserves_aleph1 M hSC.1 hSC.2.2.1.1.1 hfLaver.1 hG_κ)

/-- `𝔠 = ℵ₂` and `2^{ℵ₁} = 𝔠` in `M[G_κ]`. -/
theorem pfaIter_continuum_and_powerAleph1 (M : CTM.{u}) {κ f : ZFSet.{u}}
    (hSC : IsSupercompactIn M.carrier κ) (hfLaver : IsLaverFunctionIn M.carrier κ f)
    {G_κ : Set ZFSet.{u}}
    (hG_κ : IsGeneric (pfaIterPoset M hSC.1 hSC.2.2.1.1.1 hfLaver.1) G_κ) :
    ContinuumEqAleph2In (M.extend (pfaIterPoset M hSC.1 hSC.2.2.1.1.1 hfLaver.1) hG_κ).carrier ∧
    PowerAleph1EqContinuumIn
      (M.extend (pfaIterPoset M hSC.1 hSC.2.2.1.1.1 hfLaver.1) hG_κ).carrier := by
  let Pκ := pfaIterPoset M hSC.1 hSC.2.2.1.1.1 hfLaver.1
  let MG := (M.extend Pκ hG_κ).carrier
  have : TransitiveModel MG := (M.extend Pκ hG_κ).model
  have hPFA := pfaIter_satisfies_PFAIn M hSC hfLaver hG_κ
  have hMA : MartinAxiomAleph1In MG := pfaIn_implies_martinAxiomAleph1In hPFA
  have hNotCH : ¬ CHIn MG := fun h => chIn_implies_not_martinAxiomAleph1In h hMA
  have h2ToPowW : HasInjectionIn MG (aleph2In MG) (TransitiveModel.powersetIn MG ZFSet.omega) :=
    hasInjectionIn_cardSuccIn_of_not_hasInjectionIn
      (TransitiveModel.powersetIn_mem TransitiveModel.omega_mem) aleph1In_mem hNotCH
  have hA2Eq : aleph2In MG = κ := pfaIter_aleph2_eq_kappa M hSC hfLaver hG_κ
  have hPow1ToA2 : HasInjectionIn MG (TransitiveModel.powersetIn MG (aleph1In MG)) (aleph2In MG) :=
    hA2Eq.symm ▸ pfaIter_powerset_aleph1_le_kappa M hSC hfLaver hG_κ
  have hPowWSub : TransitiveModel.powersetIn MG ZFSet.omega ⊆
      TransitiveModel.powersetIn MG (aleph1In MG) := fun s hs => by
    obtain ⟨hsM, hsW⟩ := (TransitiveModel.mem_powersetIn TransitiveModel.omega_mem).mp hs
    exact (TransitiveModel.mem_powersetIn aleph1In_mem).mpr
      ⟨hsM, fun x hx => omega_subset_aleph1In (hsW hx)⟩
  have hPowWToA2 : HasInjectionIn MG (TransitiveModel.powersetIn MG ZFSet.omega) (aleph2In MG) :=
    hasInjectionIn_trans (TransitiveModel.powersetIn_mem TransitiveModel.omega_mem)
      (TransitiveModel.powersetIn_mem aleph1In_mem) aleph2In_mem
      (hasInjectionIn_of_subset (TransitiveModel.powersetIn_mem TransitiveModel.omega_mem) hPowWSub)
      hPow1ToA2
  exact ⟨⟨h2ToPowW, hPowWToA2⟩,
    hasInjectionIn_trans (TransitiveModel.powersetIn_mem aleph1In_mem) aleph2In_mem
      (TransitiveModel.powersetIn_mem TransitiveModel.omega_mem) hPow1ToA2 h2ToPowW⟩

/-- If `2^κ = κ^+` holds in the ground model `M` (i.e. `𝒫^M(κ)` injects into `(κ^+)^M`), then `2^𝔠
= 2^{ℵ₂} ≤ ℵ₃ < ℵ_ω` in `M[G_κ]`. -/
theorem pfaIter_not_powerContinuumGeAlephOmega (M : CTM.{u}) {κ f : ZFSet.{u}}
    (hSC : IsSupercompactIn M.carrier κ) (hfLaver : IsLaverFunctionIn M.carrier κ f)
    {G_κ : Set ZFSet.{u}}
    (hG_κ : IsGeneric (pfaIterPoset M hSC.1 hSC.2.2.1.1.1 hfLaver.1) G_κ)
    (hGCHκ : HasInjectionIn M.carrier
      (TransitiveModel.powersetIn M.carrier κ) (cardSuccIn M.carrier κ)) :
    ¬ PowerContinuumGeAlephOmegaIn
      (M.extend (pfaIterPoset M hSC.1 hSC.2.2.1.1.1 hfLaver.1) hG_κ).carrier := by
  have : TransitiveModel M.carrier := M.model
  have hκM := hSC.1; have hWκ := hSC.2.1; have hκReg := hSC.2.2.1; have hκOrd := hκReg.1.1
  let Pκ := pfaIterPoset M hκM hκOrd hfLaver.1
  let MG := (M.extend Pκ hG_κ).carrier
  have : TransitiveModel MG := (M.extend Pκ hG_κ).model
  have hSub := subset_genericExtension Pκ hG_κ.one_mem
  have hA2Eq : aleph2In MG = κ := pfaIter_aleph2_eq_kappa M hSC hfLaver hG_κ
  have hC2 : ContinuumEqAleph2In MG := (pfaIter_continuum_and_powerAleph1 M hSC hfLaver hG_κ).1
  -- Show `cardSuccIn MG κ = cardSuccIn M κ` (so `alephNatIn MG 3 = cardSuccIn M κ`).
  have hSuccM_card : IsCardinalIn MG (cardSuccIn M.carrier κ) :=
    hasKappaCC_preserves_cardinals_ge M Pκ hκM hκReg hWκ
      (pfaIterPoset_hasKappaCC M hSC hfLaver.1 hfLaver.2.1) hG_κ
      (cardSuccIn_mem hκM) (isCardinalIn_cardSuccIn hκM)
      ((isOrdinal_cardSuccIn (M := M.carrier) hκM).isTransitive _
        (mem_cardSuccIn_of_isOrdinal hκM hκOrd))
  have hSuccEq : cardSuccIn MG κ = cardSuccIn M.carrier κ := by
    rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_cardSuccIn (M := MG) (hSub hκM))
        (isOrdinal_cardSuccIn (M := M.carrier) hκM) with hlt | heq | hgt
    · obtain ⟨e, heM, heInj⟩ := hasInjectionIn_of_mem_cardSuccIn (M := M.carrier) hκM hlt
      exact (not_hasInjectionIn_cardSuccIn (M := MG) (hSub hκM) ⟨e, hSub heM, heInj⟩).elim
    · exact heq
    · exact (hSuccM_card.2 κ (mem_cardSuccIn_of_isOrdinal hκM hκOrd)
        (hasInjectionIn_of_mem_cardSuccIn (M := MG) (hSub hκM) hgt)).elim
  have hA3Eq : alephNatIn MG 3 = cardSuccIn M.carrier κ := by
    change cardSuccIn MG (aleph2In MG) = cardSuccIn M.carrier κ
    rw [hA2Eq, hSuccEq]
  -- Bound `𝒫^{MG}(κ) ↪ funsIn M κ (antichainsIn M Pκ) ↪ funsIn M κ κ ↪ 𝒫^M(κ × κ) ↪ 𝒫^M(κ) ↪ κ^+`.
  have h1 := ccc_powersetIn_injects_funsIn_antichains M Pκ hG_κ hκM
  have hAntκ : HasInjectionIn M.carrier (antichainsIn M.carrier Pκ) κ :=
    hasInjectionIn_antichainsIn_of_hasKappaCC hSC Pκ
      (pfaIterPoset_hasKappaCC M hSC hfLaver.1 hfLaver.2.1)
      (hasInjectionIn_pfaIterPoset_kappa M hSC hfLaver.1 hfLaver.2.1)
  have hFunsAntToKK : HasInjectionIn M.carrier
      (TransitiveModel.funsIn M.carrier κ (antichainsIn M.carrier Pκ))
      (TransitiveModel.funsIn M.carrier κ κ) :=
    hasInjectionIn_funsIn_of_codomain hκM (antichainsIn_mem Pκ) hκM hAntκ
  have hFunsKKSub : TransitiveModel.funsIn M.carrier κ κ ⊆
      TransitiveModel.powersetIn M.carrier (ZFSet.prod κ κ) := fun g hg => by
    obtain ⟨hgM, hgFunc⟩ := (TransitiveModel.mem_funsIn hκM hκM).mp hg
    exact (TransitiveModel.mem_powersetIn (TransitiveModel.prod_mem hκM hκM)).mpr ⟨hgM, hgFunc.1⟩
  have hPowProdToPow : HasInjectionIn M.carrier
      (TransitiveModel.powersetIn M.carrier (ZFSet.prod κ κ))
      (TransitiveModel.powersetIn M.carrier κ) :=
    hasInjectionIn_powersetIn_of_hasInjectionIn (TransitiveModel.prod_mem hκM hκM) hκM
      (hasInjectionIn_card_prod_self hκM hκReg.1 (hκOrd.isTransitive _ hWκ))
  have hFunsAntToSucc : HasInjectionIn M.carrier
      (TransitiveModel.funsIn M.carrier κ (antichainsIn M.carrier Pκ))
      (cardSuccIn M.carrier κ) :=
    hasInjectionIn_trans
      (TransitiveModel.funsIn_mem hκM (antichainsIn_mem Pκ))
      (TransitiveModel.funsIn_mem hκM hκM) (cardSuccIn_mem hκM) hFunsAntToKK
      (hasInjectionIn_trans (TransitiveModel.funsIn_mem hκM hκM)
        (TransitiveModel.powersetIn_mem (TransitiveModel.prod_mem hκM hκM)) (cardSuccIn_mem hκM)
        (hasInjectionIn_of_subset (TransitiveModel.funsIn_mem hκM hκM) hFunsKKSub)
        (hasInjectionIn_trans (TransitiveModel.powersetIn_mem (TransitiveModel.prod_mem hκM hκM))
          (TransitiveModel.powersetIn_mem hκM) (cardSuccIn_mem hκM) hPowProdToPow hGCHκ))
  obtain ⟨e, heM, heInj⟩ := hFunsAntToSucc
  have hPow2To3 : HasInjectionIn MG
      (TransitiveModel.powersetIn MG (aleph2In MG)) (alephNatIn MG 3) := by
    rw [hA2Eq, hA3Eq]
    exact hasInjectionIn_trans (TransitiveModel.powersetIn_mem (hSub hκM))
      (hSub (TransitiveModel.funsIn_mem hκM (antichainsIn_mem Pκ))) (hSub (cardSuccIn_mem hκM))
      h1 ⟨e, hSub heM, heInj⟩
  -- Deduce `¬ (ℵ_ω ≤ 2^𝔠)` from `𝔠 = ℵ₂` and `𝒫(ℵ₂) ↪ ℵ₃`.
  intro hGe
  have hPPWToPow2 : HasInjectionIn MG
      (TransitiveModel.powersetIn MG (TransitiveModel.powersetIn MG ZFSet.omega))
      (TransitiveModel.powersetIn MG (aleph2In MG)) :=
    hasInjectionIn_powersetIn_of_hasInjectionIn
      (TransitiveModel.powersetIn_mem TransitiveModel.omega_mem) aleph2In_mem hC2.2
  have h4ToAω : HasInjectionIn MG (alephNatIn MG 4) (alephOmegaIn MG) :=
    hasInjectionIn_of_subset (alephNatIn_mem 4) (alephNatIn_subset_alephOmegaIn 4)
  have h4To3 : HasInjectionIn MG (alephNatIn MG 4) (alephNatIn MG 3) :=
    hasInjectionIn_trans (alephNatIn_mem 4) alephOmegaIn_mem (alephNatIn_mem 3) h4ToAω
      (hasInjectionIn_trans alephOmegaIn_mem
        (TransitiveModel.powersetIn_mem (TransitiveModel.powersetIn_mem TransitiveModel.omega_mem))
        (alephNatIn_mem 3) hGe
        (hasInjectionIn_trans
          (TransitiveModel.powersetIn_mem
            (TransitiveModel.powersetIn_mem TransitiveModel.omega_mem))
          (TransitiveModel.powersetIn_mem aleph2In_mem) (alephNatIn_mem 3) hPPWToPow2 hPow2To3))
  exact not_hasInjectionIn_cardSuccIn (alephNatIn_mem 3) h4To3

end

end TopologyByExample.Forcing
