/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.CountablePowers
public import TopologyByExample.Forcing.Definability.PureToDefinable
public import TopologyByExample.Forcing.Poset.CompleteEmbedding
public import TopologyByExample.Forcing.Preservation.KappaCC
public import TopologyByExample.Forcing.Proper.AlephOne
public import TopologyByExample.Forcing.Proper.AtomicFormulas
public import TopologyByExample.Forcing.Proper.AxiomA
public import TopologyByExample.Forcing.Proper.CheckNames
public import TopologyByExample.Forcing.Proper.Closed
public import TopologyByExample.Forcing.Proper.Decisions
public import TopologyByExample.Forcing.Proper.Definition

/-!
# Chains of length `ω₁` closed under a relation

Let `κ > ω₁` be a regular cardinal and `R` a definable relation such that every `α` in `κ` has some
`β > α` in `κ` with `R α β`. Then there is a strictly increasing chain of length `ω₁` in `κ` such
that `R` holds between each term and the next one.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

section ChainConditions

/-- The step function of the recursion is definable and maps `M` into `M`. It sends `0` to `0`. At a
successor it takes the least `β` related to the last value, and at a limit the supremum of the
values. -/
private theorem closingChainStep_def_and_mem {M : Set ZFSet.{u}} [TransitiveModel M]
    {κ : ZFSet.{u}} (hκM : κ ∈ M) {SC : ZFSet.{u} → ZFSet.{u} → Prop}
    (hSCDef : Definable2 M SC) :
    let step : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} := fun δ r =>
      haveI := Classical.propDecidable
      if δ = ∅ then ∅
      else if ∃ η ∈ δ, δ = insert η η then
        ZFSet.sUnion (ZFSet.sep (fun β =>
          ∃ η ∈ δ, δ = insert η η ∧ ∃ α ∈ κ, ZFSet.pair η α ∈ r ∧
            SC α β ∧ ∀ β' ∈ β, ¬ SC α β') κ)
      else ZFSet.sUnion (ran r)
    Definable3 M (fun δ r y => y = step δ r) ∧
      ∀ δ ∈ M, ∀ r ∈ M, step δ r ∈ M := by
  classical
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  intro step
  have hSuccDef : Definable3 M (fun β δ r =>
      ∃ η ∈ δ, δ = insert η η ∧ ∃ α ∈ κ, ZFSet.pair η α ∈ r ∧
        SC α β ∧ ∀ β' ∈ β, ¬ SC α β') :=
    (DefinablePred.bex hTrans 1 ((Delta0Pred.isSucc hTrans hNe 0 2).toDefinable.and
      (DefinablePred.bex_const hTrans hκM ((Delta0Pred.pair_mem hTrans hNe 1 0 4).toDefinable.and
        ((hSCDef.reindex (fun | 0 => 0 | 1 => 2 | n => n)).and
         (DefinablePred.ball hTrans 2
           (hSCDef.reindex (fun | 0 => 1 | 1 => 0 | n => n)).not)))))).of_iff fun _ _ => by
      simp only [Function.comp_apply, envCons_zero, envCons_succ]
  have h0M : (∅ : ZFSet.{u}) ∈ M := TransitiveModel.empty_mem M
  have hEmpty0 : Delta0Pred M (fun ρ => ρ 0 = ∅) :=
    ((Delta0Pred.eq hNe 1 0).spec h0M).of_iff fun _ _ => by simp only [envCons_zero, envCons_succ]
  have hEmpty2 : Delta0Pred M (fun ρ => ρ 2 = ∅) :=
    ((Delta0Pred.eq hNe 3 0).spec h0M).of_iff fun _ _ => by simp only [envCons_zero, envCons_succ]
  refine ⟨?_, fun δ hδM r hrM => ?_⟩
  · have hD : Definable3 M (fun δ r y =>
        (δ = ∅ ∧ y = ∅) ∨
        ((δ ≠ ∅ ∧ ∃ η ∈ δ, δ = insert η η) ∧
          (∀ z ∈ y, ∃ β ∈ κ, (∃ η ∈ δ, δ = insert η η ∧ ∃ α ∈ κ, ZFSet.pair η α ∈ r ∧
            SC α β ∧ ∀ β' ∈ β, ¬ SC α β') ∧ z ∈ β) ∧
          (∀ β ∈ κ, (∃ η ∈ δ, δ = insert η η ∧ ∃ α ∈ κ, ZFSet.pair η α ∈ r ∧
            SC α β ∧ ∀ β' ∈ β, ¬ SC α β') → β ⊆ y)) ∨
        ((δ ≠ ∅ ∧ ¬ ∃ η ∈ δ, δ = insert η η) ∧
          (∀ z ∈ y, ∃ a ∈ ran r, z ∈ a) ∧ (∀ a ∈ ran r, a ⊆ y))) :=
      ((hEmpty0.and hEmpty2).toDefinable).or
      ((((hEmpty0.not.and
          (Delta0Pred.bex hTrans 0 (Delta0Pred.isSucc hTrans hNe 0 1))).toDefinable).and
        ((DefinablePred.ball hTrans 2 (DefinablePred.bex_const hTrans hκM
          ((hSuccDef.reindex (fun | 0 => 0 | 1 => 2 | 2 => 3 | n => n)).and
            (Delta0Pred.mem hNe 1 0).toDefinable))).and
         (DefinablePred.ball_const hTrans hκM
          ((hSuccDef.reindex (fun | 0 => 0 | 1 => 1 | 2 => 2 | n => n)).imp
            (Delta0Pred.subset hTrans hNe 0 3).toDefinable)))).or
       (((hEmpty0.not.and
          (Delta0Pred.bex hTrans 0 (Delta0Pred.isSucc hTrans hNe 0 1)).not).toDefinable).and
        ((PureDelta0.ball 2 (PureDelta0.bex_ran 2 (PureDelta0.mem 1 0))).and
         (PureDelta0.ball_ran 1 (PureDelta0.subset 0 3))).toDefinablePred))
    refine hD.of_iff fun ρ _ => ?_
    simp only [step]
    by_cases h0 : ρ 0 = ∅
    · simp only [h0, true_and, ne_eq, not_true_eq_false, ZFSet.notMem_empty, false_and,
        exists_const, and_self, and_false, imp_false, IsEmpty.forall_iff, implies_true, and_true,
        not_false_eq_true, mem_ran, forall_exists_index, or_self, or_false, ↓reduceIte]
    · by_cases hS : ∃ η ∈ ρ 0, ρ 0 = insert η η
      · simp only [h0, hS, ↓reduceIte, false_and, false_or, ne_eq, not_false_eq_true, true_and,
          not_true_eq_false, or_false]
        constructor
        · rintro ⟨h1, h2⟩; ext z; rw [ZFSet.mem_sUnion]
          exact ⟨fun hz => let ⟨β, hβ, hP, hzb⟩ := h1 z hz; ⟨β, ZFSet.mem_sep.mpr ⟨hβ, hP⟩, hzb⟩,
            fun ⟨β, hβS, hzb⟩ => let ⟨hβ, hP⟩ := ZFSet.mem_sep.mp hβS; h2 β hβ hP hzb⟩
        · intro hEq; rw [hEq]
          exact ⟨fun z hz => let ⟨β, hβS, hzb⟩ := ZFSet.mem_sUnion.mp hz
              let ⟨hβ, hP⟩ := ZFSet.mem_sep.mp hβS; ⟨β, hβ, hP, hzb⟩,
            fun β hβ hP z hzb => ZFSet.mem_sUnion.mpr ⟨β, ZFSet.mem_sep.mpr ⟨hβ, hP⟩, hzb⟩⟩
      · simp only [h0, hS, ↓reduceIte, false_and, false_or, ne_eq, not_false_eq_true, true_and,
          not_false_eq_true]
        constructor
        · rintro ⟨h1, h2⟩; ext z; rw [ZFSet.mem_sUnion]
          exact ⟨h1 z, fun ⟨a, ha, hza⟩ => h2 a ha hza⟩
        · intro hEq; rw [hEq]; exact ⟨fun z hz => ZFSet.mem_sUnion.mp hz,
            fun a ha z hza => ZFSet.mem_sUnion.mpr ⟨a, ha, hza⟩⟩
  · dsimp only [step]; split_ifs
    · exact TransitiveModel.empty_mem M
    · have hD1 : Definable1 M (fun β => ∃ η ∈ δ, δ = insert η η ∧ ∃ α ∈ κ, ZFSet.pair η α ∈ r ∧
          SC α β ∧ ∀ β' ∈ β, ¬ SC α β') :=
        (((hSuccDef.reindex (fun | 0 => 2 | 1 => 0 | 2 => 1 | n => n)).spec hδM).spec hrM).of_iff
          fun _ _ => by simp only [Function.comp_apply, envCons_zero, envCons_succ]
      exact TransitiveModel.sUnion_mem (TransitiveModel.sep_mem_of_definable hD1 hκM)
    · exact TransitiveModel.sUnion_mem (ran_mem hrM)

/-- Let `κ ∈ M` be a regular cardinal with `ω₁^M ∈ κ` and `StepCond` a definable relation in `M`
such that every `α ∈ κ` has some `β ∈ κ` with `α ∈ β` and `StepCond α β`. Then there is a strictly
increasing `γ : ω₁^M → κ` in `M` with `StepCond (apply γ δ) (apply γ (insert δ δ))` for every
`δ ∈ ω₁^M`. -/
theorem exists_closing_omega1_chain {M : Set ZFSet.{u}} [TransitiveModel M]
    {κ : ZFSet.{u}} (hκM : κ ∈ M) (hκReg : IsRegularCardinalIn M κ)
    (h1κ : aleph1In M ∈ κ) {StepCond : ZFSet.{u} → ZFSet.{u} → Prop}
    (hStepDef2 : Definable2 M StepCond)
    (hStepEx : ∀ α ∈ κ, ∃ β ∈ κ, α ∈ β ∧ StepCond α β) :
    ∃ γ ∈ M, ZFSet.IsFunc (aleph1In M) κ γ ∧
      (∀ δ₁ ∈ aleph1In M, ∀ δ₂ ∈ aleph1In M, δ₁ ∈ δ₂ → apply γ δ₁ ∈ apply γ δ₂) ∧
      (∀ δ ∈ aleph1In M, StepCond (apply γ δ) (apply γ (insert δ δ))) := by
  classical
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have hWκ : ZFSet.omega.{u} ∈ κ :=
    hκReg.1.1.isTransitive _ h1κ (mem_cardSuccIn_of_isOrdinal hW isOrdinal_omega)
  let SC (α β : ZFSet.{u}) : Prop := α ∈ β ∧ StepCond α β
  have hSCDef : Definable2 M SC :=
    ((Delta0Pred.mem hNe 0 1).toDefinable.and hStepDef2).of_iff fun _ _ => Iff.rfl
  let step : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} := fun δ r =>
    haveI := Classical.propDecidable
    if δ = ∅ then ∅
    else if ∃ η ∈ δ, δ = insert η η then
      ZFSet.sUnion (ZFSet.sep (fun β =>
        ∃ η ∈ δ, δ = insert η η ∧ ∃ α ∈ κ, ZFSet.pair η α ∈ r ∧
          SC α β ∧ ∀ β' ∈ β, ¬ SC α β') κ)
    else ZFSet.sUnion (ran r)
  obtain ⟨hStepDef, hStepMem⟩ := closingChainStep_def_and_mem hκM hSCDef
  let γ := wfRecGraph step (aleph1In M)
  have hγM : γ ∈ M := wfRecGraph_mem hStepMem hStepDef h1M
  obtain ⟨hγFn, _, hγApp⟩ := wfRecGraph_props step (aleph1In M)
  have hInv : ∀ δ ∈ aleph1In M, wfRec step δ ∈ κ ∧
      (∀ η ∈ δ, wfRec step η ∈ wfRec step δ) ∧
      (∀ η ∈ δ, δ = insert η η → SC (wfRec step η) (wfRec step δ)) := by
    intro δ
    induction hrk : δ.rank using WellFoundedLT.induction generalizing δ with
    | ind rk ih =>
      intro hδ1
      have hδOrd := isOrdinal_aleph1In.mem hδ1
      by_cases h0 : δ = ∅
      · subst h0
        have hEq : wfRec step ∅ = ∅ := by rw [wfRec_eq]; simp only [↓reduceIte, step]
        rw [hEq]; exact ⟨hκReg.1.1.isTransitive _ hWκ ZFSet.omega_zero,
          fun _ h => (ZFSet.notMem_empty _ h).elim, fun _ h => (ZFSet.notMem_empty _ h).elim⟩
      · by_cases hS : ∃ η ∈ δ, δ = insert η η
        · obtain ⟨η, hηδ, hδEq⟩ := hS
          have hη1 : η ∈ aleph1In M := isOrdinal_aleph1In.isTransitive _ hδ1 hηδ
          have hIHη := ih η.rank (hrk ▸ ZFSet.rank_lt_of_mem hηδ) η rfl hη1
          obtain ⟨β₀, hβ₀κ, hβ₀C⟩ := hStepEx (wfRec step η) hIHη.1
          let T : Set Ordinal.{u} := { o | ∃ β ∈ κ, o = β.rank ∧ SC (wfRec step η) β }
          obtain ⟨βMin, hβMinκ, hβMinr, hβMinC⟩ :=
            WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) T ⟨β₀.rank, β₀, hβ₀κ, rfl, hβ₀C⟩
          have hMinSpec : ∀ β' ∈ βMin, ¬ SC (wfRec step η) β' := fun β' hβ' hC' =>
            WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) T
              ⟨β', hκReg.1.1.isTransitive _ hβMinκ hβ', rfl, hC'⟩
              (hβMinr ▸ ZFSet.rank_lt_of_mem hβ')
          have hSepEq : ZFSet.sep (fun β =>
              ∃ η' ∈ δ, δ = insert η' η' ∧ ∃ α ∈ κ, ZFSet.pair η' α ∈ wfRecGraph step δ ∧
                SC α β ∧ ∀ β' ∈ β, ¬ SC α β') κ = {βMin} := by
            ext β; rw [ZFSet.mem_sep, ZFSet.mem_singleton]; constructor
            · rintro ⟨hβκ, η', hη'δ, hδEq', α, _, hη'α, hC, hMin'⟩
              have hη'Eq : η' = η := by
                rcases ZFSet.mem_insert_iff.mp (hδEq ▸ hη'δ) with rfl | hlt
                · rfl
                · rcases ZFSet.mem_insert_iff.mp (hδEq' ▸ hηδ) with rfl | hgt
                  · rfl
                  · exact (ZFSet.mem_irrefl η' ((hδOrd.mem hη'δ).isTransitive _ hgt hlt)).elim
              subst hη'Eq
              have hαEq : α = wfRec step η' := by
                obtain ⟨_, _, hP⟩ := mem_wfRecGraph.mp hη'α
                obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hP; rfl
              subst hαEq
              rcases ZFSet.IsOrdinal.mem_trichotomous (hκReg.1.1.mem hβκ) (hκReg.1.1.mem hβMinκ)
                with hlt | heq | hgt
              · exact (hMinSpec β hlt hC).elim
              · exact heq
              · exact (hMin' βMin hgt hβMinC).elim
            · rintro rfl
              exact ⟨hβMinκ, η, hηδ, hδEq, wfRec step η, hIHη.1,
                mem_wfRecGraph.mpr ⟨η, hηδ, rfl⟩, hβMinC, hMinSpec⟩
          have hVal : wfRec step δ = βMin := by
            rw [wfRec_eq]
            change (if δ = ∅ then ∅ else if ∃ η ∈ δ, δ = insert η η then
              ZFSet.sUnion (ZFSet.sep (fun β =>
                ∃ η ∈ δ, δ = insert η η ∧ ∃ α ∈ κ, ZFSet.pair η α ∈ wfRecGraph step δ ∧
                  SC α β ∧ ∀ β' ∈ β, ¬ SC α β') κ)
              else ZFSet.sUnion (ran (wfRecGraph step δ))) = βMin
            have hS' : ∃ η ∈ δ, δ = insert η η := ⟨η, hηδ, hδEq⟩
            simp only [h0, hS', ↓reduceIte]; rw [hSepEq, ZFSet.sUnion_singleton]
          rw [hVal]
          refine ⟨hβMinκ, fun ζ hζδ => ?_, fun η' hη'δ hδEq' => ?_⟩
          · rw [hδEq] at hζδ
            rcases ZFSet.mem_insert_iff.mp hζδ with rfl | hζη
            · exact hβMinC.1
            · exact (hκReg.1.1.mem hβMinκ).isTransitive _ hβMinC.1 (hIHη.2.1 ζ hζη)
          · have hη'Eq : η' = η := by
              rcases ZFSet.mem_insert_iff.mp (hδEq ▸ hη'δ) with rfl | hlt
              · rfl
              · rcases ZFSet.mem_insert_iff.mp (hδEq' ▸ hηδ) with rfl | hgt
                · rfl
                · exact (ZFSet.mem_irrefl η' ((hδOrd.mem hη'δ).isTransitive _ hgt hlt)).elim
            exact hη'Eq ▸ hβMinC
        · have hVal : wfRec step δ = ZFSet.sUnion (ran (wfRecGraph step δ)) := by
            rw [wfRec_eq]
            change (if δ = ∅ then ∅ else if ∃ η ∈ δ, δ = insert η η then _
              else ZFSet.sUnion (ran (wfRecGraph step δ))) = _
            simp only [h0, hS, ↓reduceIte]
          rw [hVal]
          let r := wfRecGraph step δ
          have hrM : r ∈ M := wfRecGraph_mem hStepMem hStepDef (hTrans h1M hδ1)
          have hRanSub : ran r ⊆ κ := fun y hy => by
            obtain ⟨ζ, hζy⟩ := mem_ran.mp hy
            obtain ⟨_, hζδ, hP⟩ := mem_wfRecGraph.mp hζy
            obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hP
            exact (ih ζ.rank (hrk ▸ ZFSet.rank_lt_of_mem hζδ) ζ rfl
              (isOrdinal_aleph1In.isTransitive _ hδ1 hζδ)).1
          have hRanSmall : ∃ μ ∈ κ, HasInjectionIn M (ran r) μ := by
            obtain ⟨hrFn, hrDom, _⟩ := wfRecGraph_props step δ
            exact ⟨δ, hκReg.1.1.isTransitive _ h1κ hδ1,
              hasInjectionIn_of_hasSurjectionIn (ran_mem hrM) (hTrans h1M hδ1)
                ⟨r, hrM, ⟨fun p hp => by
                  obtain ⟨ζ, y, rfl⟩ := hrFn.1 p hp
                  exact ZFSet.pair_mem_prod.mpr ⟨hrDom ▸ mem_dom.mpr ⟨y, hp⟩, mem_ran.mpr ⟨ζ, hp⟩⟩,
                  fun ζ hζ => let ⟨y, hy⟩ := mem_dom.mp (hrDom.symm ▸ hζ)
                    ⟨y, hy, fun y' hy' => hrFn.2 ζ y' y hy' hy⟩⟩,
                fun y hy => let ⟨ζ, hζy⟩ := mem_ran.mp hy
                  ⟨ζ, hrDom ▸ mem_dom.mpr ⟨y, hζy⟩, hζy⟩⟩⟩
          obtain ⟨β, hβκ, hβBnd⟩ := exists_bound_lt_of_regular hκM hκReg hWκ (ran_mem hrM)
            hRanSub hRanSmall
          have hUOrd : ZFSet.IsOrdinal (ZFSet.sUnion (ran r)) := isOrdinal_sUnion fun y hy =>
            hκReg.1.1.mem (hRanSub hy)
          have hUSub : ZFSet.sUnion (ran r) ⊆ β := fun z hz => by
            obtain ⟨y, hy, hzy⟩ := ZFSet.mem_sUnion.mp hz
            exact (hκReg.1.1.mem hβκ).isTransitive _ (hβBnd y hy) hzy
          have hUκ : ZFSet.sUnion (ran r) ∈ κ := by
            rcases ZFSet.IsOrdinal.mem_trichotomous hUOrd (hκReg.1.1.mem hβκ) with hlt | rfl | hgt
            · exact hκReg.1.1.isTransitive _ hβκ hlt
            · exact hβκ
            · exact (ZFSet.mem_irrefl β (hUSub hgt)).elim
          refine ⟨hUκ, fun ζ hζδ => ?_, fun η hηδ hEq => (hS ⟨η, hηδ, hEq⟩).elim⟩
          have hζ1 : insert ζ ζ ∈ δ := by
            rcases ZFSet.IsOrdinal.mem_trichotomous (ZFSet.isOrdinal_succ (hδOrd.mem hζδ)) hδOrd
              with hlt | hEq | hgt
            · exact hlt
            · exact (hS ⟨ζ, hζδ, hEq.symm⟩).elim
            · rcases ZFSet.mem_insert_iff.mp hgt with rfl | hlt
              · exact (ZFSet.mem_irrefl _ hζδ).elim
              · exact (ZFSet.mem_irrefl _ (hδOrd.isTransitive.mem_trans hlt hζδ)).elim
          have hStepLt := (ih (insert ζ ζ).rank (hrk ▸ ZFSet.rank_lt_of_mem hζ1) (insert ζ ζ) rfl
            (isOrdinal_aleph1In.isTransitive _ hδ1 hζ1)).2.1 ζ (ZFSet.mem_insert ζ ζ)
          exact ZFSet.mem_sUnion.mpr ⟨wfRec step (insert ζ ζ),
            mem_ran.mpr ⟨insert ζ ζ, mem_wfRecGraph.mpr ⟨insert ζ ζ, hζ1, rfl⟩⟩, hStepLt⟩
  have hγFunc : ZFSet.IsFunc (aleph1In M) κ γ := by
    refine ⟨fun p hp => ?_, fun δ hδ => ?_⟩
    · obtain ⟨δ, y, rfl⟩ := hγFn.1 p hp
      obtain ⟨δ', hδ'1, hP⟩ := mem_wfRecGraph.mp hp
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hP
      exact ZFSet.pair_mem_prod.mpr ⟨hδ'1, (hInv δ hδ'1).1⟩
    · exact ⟨wfRec step δ, mem_wfRecGraph.mpr ⟨δ, hδ, rfl⟩,
        fun y hy => hγFn.2 δ y (wfRec step δ) hy (mem_wfRecGraph.mpr ⟨δ, hδ, rfl⟩)⟩
  refine ⟨γ, hγM, hγFunc, fun δ₁ hδ₁ δ₂ hδ₂ h12 => ?_, fun δ hδ => ?_⟩
  · rw [hγApp δ₁ hδ₁, hγApp δ₂ hδ₂]; exact (hInv δ₂ hδ₂).2.1 δ₁ h12
  · have hδS : insert δ δ ∈ aleph1In M :=
      (isLimitOrdinal_of_isCardinalIn h1M isCardinalIn_aleph1In
        (omega_subset_alephNatIn 1)).2.2 δ hδ
    rw [hγApp δ hδ, hγApp (insert δ δ) hδS]
    exact ((hInv (insert δ δ) hδS).2.2 δ (ZFSet.mem_insert δ δ) rfl).2

end ChainConditions

end TopologyByExample.Forcing
