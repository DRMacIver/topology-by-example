/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.Injection
public import TopologyByExample.Forcing.Extension.Model

/-!
# Counting subsets by antichains

Every subset of a set `a` in an extension by a forcing poset with the countable chain condition is
given by a function from `a` to the antichains of the poset. This bounds the power set of `a` in the
extension by the number of such functions in the ground model.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

/-- The set of antichains of `poset` belonging to `M`. -/
def antichainsIn (M : Set ZFSet.{u}) [TransitiveModel M] (poset : ForcingPoset M) : ZFSet.{u} :=
  ZFSet.sep (fun A => poset.IsAntichain A) (TransitiveModel.powersetIn M poset.P)

theorem mem_antichainsIn {M : Set ZFSet.{u}} [TransitiveModel M] (poset : ForcingPoset M)
    {A : ZFSet.{u}} :
    A ∈ antichainsIn M poset ↔ A ∈ M ∧ poset.IsAntichain A := by
  unfold antichainsIn
  rw [ZFSet.mem_sep, TransitiveModel.mem_powersetIn poset.P_mem]
  exact ⟨fun ⟨⟨hAM, _⟩, hA⟩ => ⟨hAM, hA⟩, fun ⟨hAM, hA⟩ => ⟨⟨hAM, hA.1⟩, hA⟩⟩

theorem antichainsIn_mem {M : Set ZFSet.{u}} [TransitiveModel M] (poset : ForcingPoset M) :
    antichainsIn M poset ∈ M := by
  unfold antichainsIn
  have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      -- `0=A, 1=P, 2=le`
      ρ 0 ⊆ ρ 1 ∧ ∀ p ∈ ρ 0, ∀ q ∈ ρ 0, p ≠ q →
        ¬ ∃ r ∈ ρ 1, ZFSet.pair r p ∈ ρ 2 ∧ ZFSet.pair r q ∈ ρ 2) :=
    (PureDelta0.subset 0 1).and (PureDelta0.ball 0 (PureDelta0.ball 1
      ((PureDelta0.eq 1 0).not.imp
        (PureDelta0.bex 3 ((PureDelta0.pair_mem 0 2 5).and (PureDelta0.pair_mem 0 1 5))).not)))
  have hD1 := hRaw.toDefinable1 (M := M) [poset.P, poset.le] (fun x hx => by
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hx
    rcases hx with rfl | rfl
    · exact poset.P_mem
    · exact poset.le_mem)
  exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
    rfl) (TransitiveModel.powersetIn_mem poset.P_mem)

/-- Every subset `S ∈ M` of `poset.P` contains a maximal antichain `A ∈ antichainsIn M poset`
(built by transfinite greedy recursion along a well-ordering of `poset.P` inside `M`). -/
theorem exists_max_antichain_in_subset {M : Set ZFSet.{u}} [TransitiveModel M]
    (poset : ForcingPoset M) {S : ZFSet.{u}} (hSM : S ∈ M) (hSP : S ⊆ poset.P) :
    ∃ A ∈ antichainsIn M poset, A ⊆ S ∧ ∀ p ∈ S, ∃ q ∈ A, poset.Compat p q := by
  obtain ⟨γ, hγM, hγOrd, e, heM, heFunc, heSurj⟩ := TransitiveModel.choice poset.P_mem
  have hStepRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      -- `0=z, 1=ξ, 2=r, 3=S, 4=e, 5=P, 6=le`
      (∃ η ∈ ρ 1, ∃ B ∈ ran (ρ 2), ZFSet.pair η B ∈ ρ 2 ∧ ρ 0 ∈ B) ∨
      (ρ 0 ∈ ρ 3 ∧ ZFSet.pair (ρ 1) (ρ 0) ∈ ρ 4 ∧
        ∀ η ∈ ρ 1, ∀ B ∈ ran (ρ 2), ZFSet.pair η B ∈ ρ 2 → ∀ q ∈ B,
          ¬ ∃ w ∈ ρ 5, ZFSet.pair w (ρ 0) ∈ ρ 6 ∧ ZFSet.pair w q ∈ ρ 6)) :=
    (PureDelta0.bex 1 (PureDelta0.bex_ran 3 ((PureDelta0.pair_mem 1 0 4).and
      (PureDelta0.mem 2 0)))).or
    ((PureDelta0.mem 0 3).and ((PureDelta0.pair_mem 1 0 4).and
      (PureDelta0.ball 1 (PureDelta0.ball_ran 3 ((PureDelta0.pair_mem 1 0 4).imp
        (PureDelta0.ball 0 (PureDelta0.bex 8
          ((PureDelta0.pair_mem 0 4 10).and (PureDelta0.pair_mem 0 1 10))).not))))))
  let l := [S, e, poset.P, poset.le]
  have hl : ∀ x ∈ l, x ∈ M := fun x hx => by
    simp only [l, List.mem_cons, List.not_mem_nil, or_false] at hx
    rcases hx with rfl | rfl | rfl | rfl
    · exact hSM
    · exact heM
    · exact poset.P_mem
    · exact poset.le_mem
  obtain ⟨hGM, hGDef⟩ := sep_wfRec_mem_and_def hStepRaw hSM l hl
  let G : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} := fun ξ r =>
    ZFSet.sep (fun z => (∃ η ∈ ξ, ∃ B ∈ ran r, ZFSet.pair η B ∈ r ∧ z ∈ B) ∨
      (z ∈ S ∧ ZFSet.pair ξ z ∈ e ∧
        ∀ η ∈ ξ, ∀ B ∈ ran r, ZFSet.pair η B ∈ r → ∀ q ∈ B, ¬ poset.Compat z q)) S
  let seq := wfRecGraph G γ
  have hSeqM : seq ∈ M := wfRecGraph_mem hGM hGDef hγM
  let A := ZFSet.sUnion (ran seq)
  have hAM : A ∈ M := TransitiveModel.sUnion_mem (ran_mem hSeqM)
  have hStageIff : ∀ ξ ∈ γ, ∀ z, z ∈ wfRec G ξ ↔
      (∃ η ∈ ξ, z ∈ wfRec G η) ∨
      (z ∈ S ∧ ZFSet.pair ξ z ∈ e ∧ ∀ η ∈ ξ, ∀ q ∈ wfRec G η, ¬ poset.Compat z q) := by
    intro ξ hξ z; rw [wfRec_eq]; simp only [G, ZFSet.mem_sep]
    constructor
    · rintro ⟨hzS, ⟨η, hηξ, B, _, hηB, hzB⟩ | ⟨_, hξz, hIncomp⟩⟩
      · obtain ⟨_, _, hp⟩ := mem_wfRecGraph.mp hηB; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
        exact Or.inl ⟨η, hηξ, hzB⟩
      · refine Or.inr ⟨hzS, hξz, fun η hηξ q hq => hIncomp η hηξ (wfRec G η)
          (mem_ran.mpr ⟨η, mem_wfRecGraph.mpr ⟨η, hηξ, rfl⟩⟩)
          (mem_wfRecGraph.mpr ⟨η, hηξ, rfl⟩) q hq⟩
    · rintro (⟨η, hηξ, hzη⟩ | ⟨hzS, hξz, hIncomp⟩)
      · have hzS : z ∈ S := by rw [wfRec_eq] at hzη; exact (ZFSet.mem_sep.mp hzη).1
        exact ⟨hzS, Or.inl ⟨η, hηξ, wfRec G η,
          mem_ran.mpr ⟨η, mem_wfRecGraph.mpr ⟨η, hηξ, rfl⟩⟩,
          mem_wfRecGraph.mpr ⟨η, hηξ, rfl⟩, hzη⟩⟩
      · refine ⟨hzS, Or.inr ⟨hzS, hξz, fun η hηξ B _ hηB q hq => ?_⟩⟩
        obtain ⟨_, _, hp⟩ := mem_wfRecGraph.mp hηB; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
        exact hIncomp η hηξ q hq
  have hStageAnti : ∀ ξ ∈ γ, ∀ p ∈ wfRec G ξ, ∀ q ∈ wfRec G ξ, p ≠ q → ¬ poset.Compat p q := by
    intro ξ hξ
    refine ZFSet.mem_wf.induction (C := fun ξ => ξ ∈ γ → ∀ p ∈ wfRec G ξ, ∀ q ∈ wfRec G ξ,
      p ≠ q → ¬ poset.Compat p q) ξ (fun ξ ih hξ p hp q hq hne hComp => ?_) hξ
    rcases (hStageIff ξ hξ p).mp hp with ⟨η₁, hη₁, hp₁⟩ | ⟨_, hξp, hIncP⟩ <;>
      rcases (hStageIff ξ hξ q).mp hq with ⟨η₂, hη₂, hq₂⟩ | ⟨_, hξq, hIncQ⟩
    · rcases ZFSet.IsOrdinal.mem_trichotomous (hγOrd.mem (hγOrd.isTransitive _ hξ hη₁))
          (hγOrd.mem (hγOrd.isTransitive _ hξ hη₂)) with hlt | heq | hgt
      · exact ih η₂ hη₂ (hγOrd.isTransitive _ hξ hη₂) p
          ((hStageIff η₂ (hγOrd.isTransitive _ hξ hη₂) p).mpr (Or.inl ⟨η₁, hlt, hp₁⟩))
          q hq₂ hne hComp
      · subst heq; exact ih η₁ hη₁ (hγOrd.isTransitive _ hξ hη₁) p hp₁ q hq₂ hne hComp
      · exact ih η₁ hη₁ (hγOrd.isTransitive _ hξ hη₁) p hp₁ q
          ((hStageIff η₁ (hγOrd.isTransitive _ hξ hη₁) q).mpr (Or.inl ⟨η₂, hgt, hq₂⟩)) hne hComp
    · exact hIncQ η₁ hη₁ p hp₁ hComp.symm
    · exact hIncP η₂ hη₂ q hq₂ hComp
    · exact hne ((isFunction_of_isFunc heFunc).2 ξ p q hξp hξq)
  have hAMemIff : ∀ z, z ∈ A ↔ ∃ ξ ∈ γ, z ∈ wfRec G ξ := fun z => by
    simp only [A, ZFSet.mem_sUnion, mem_ran]
    constructor
    · rintro ⟨B, ⟨ξ, hξB⟩, hzB⟩
      obtain ⟨_, hξγ, hp⟩ := mem_wfRecGraph.mp hξB; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      exact ⟨ξ, hξγ, hzB⟩
    · rintro ⟨ξ, hξγ, hz⟩
      exact ⟨wfRec G ξ, ⟨ξ, mem_wfRecGraph.mpr ⟨ξ, hξγ, rfl⟩⟩, hz⟩
  have hASub : A ⊆ S := fun z hz => by
    obtain ⟨ξ, _, hzξ⟩ := (hAMemIff z).mp hz
    rw [wfRec_eq] at hzξ; exact (ZFSet.mem_sep.mp hzξ).1
  have hAAnti : poset.IsAntichain A := by
    refine ⟨fun z hz => hSP (hASub hz), fun p hp q hq hne hComp => ?_⟩
    obtain ⟨ξ₁, hξ₁, hp₁⟩ := (hAMemIff p).mp hp
    obtain ⟨ξ₂, hξ₂, hq₂⟩ := (hAMemIff q).mp hq
    rcases ZFSet.IsOrdinal.mem_trichotomous (hγOrd.mem hξ₁) (hγOrd.mem hξ₂) with hlt | heq | hgt
    · exact hStageAnti ξ₂ hξ₂ p ((hStageIff ξ₂ hξ₂ p).mpr (Or.inl ⟨ξ₁, hlt, hp₁⟩)) q hq₂ hne hComp
    · subst heq; exact hStageAnti ξ₁ hξ₁ p hp₁ q hq₂ hne hComp
    · exact hStageAnti ξ₁ hξ₁ p hp₁ q ((hStageIff ξ₁ hξ₁ q).mpr (Or.inl ⟨ξ₂, hgt, hq₂⟩)) hne hComp
  refine ⟨A, (mem_antichainsIn poset).mpr ⟨hAM, hAAnti⟩, hASub, fun p hpS => ?_⟩
  obtain ⟨ξ, hξγ, hξp⟩ := heSurj p (hSP hpS)
  by_cases hHit : ∃ η ∈ ξ, ∃ q ∈ wfRec G η, poset.Compat p q
  · obtain ⟨η, hηξ, q, hqη, hComp⟩ := hHit
    exact ⟨q, (hAMemIff q).mpr ⟨η, hγOrd.isTransitive _ hξγ hηξ, hqη⟩, hComp⟩
  · push Not at hHit
    have hpξ : p ∈ wfRec G ξ := (hStageIff ξ hξγ p).mpr (Or.inr ⟨hpS, hξp, hHit⟩)
    exact ⟨p, (hAMemIff p).mpr ⟨ξ, hξγ, hpξ⟩, ForcingPoset.Compat.refl (hSP hpS)⟩

/-- **Nice-Antichain Representation**: for any `poset`-name `τ` in `M : CTM` and any `a ∈ M`,
there exists a function `F : a → antichainsIn M poset` in `M` assigning to each `x ∈ a` a maximal
antichain `apply F x ⊆ { q ∈ P | q ⊩ check x ∈ τ }`, so that for EVERY `M`-generic `H`,
`x ∈ val H τ ↔ ∃ q ∈ apply F x, q ∈ H`. -/
theorem ccc_nice_antichain_map (M : CTM.{u}) (poset : ForcingPoset M.carrier)
    {a τ : ZFSet.{u}} (ha : a ∈ M.carrier) (hτM : τ ∈ M.carrier) (hτName : IsName poset.P τ) :
    ∃ F ∈ TransitiveModel.funsIn M.carrier a (antichainsIn M.carrier poset),
      (∀ x ∈ a, ∀ q ∈ apply F x, ForcesMem poset q (check poset.one x) τ) ∧
      (∀ x ∈ a, ∀ H : Set ZFSet.{u}, IsGeneric poset H →
        (x ∈ val H τ ↔ ∃ q ∈ apply F x, q ∈ H)) := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have hNe := TransitiveModel.nonempty (M := M.carrier)
  have hAntM : antichainsIn M.carrier poset ∈ M.carrier := antichainsIn_mem poset
  obtain ⟨θ, hθM, hθOrd, W, hWM, hWFunc, hWSurj⟩ := TransitiveModel.choice hAntM
  -- Definability of `ForcesMem poset q (check poset.one x) τ` in `(q, x)`:
  have hFMDef : Definable2 M.carrier (fun q x => ForcesMem poset q (check poset.one x) τ) := by
    have hCk := definable2_check (M := M.carrier) poset.one_mem
    have hFMτ : Definable2 M.carrier (fun q c => ForcesMem poset q c τ) :=
      ((definable3_forcesMem poset).reindex (fun | 0 => 1 | 1 => 2 | 2 => 0 | n => n)).spec hτM
        |>.of_iff fun _ _ => by simp only [Function.comp_apply, envCons_zero, envCons_succ]
    refine (DefinablePred.ex
      ((hCk.reindex (fun | 0 => 2 | 1 => 0 | n => n)).and
        (hFMτ.reindex (fun | 0 => 1 | 1 => 0 | n => n)))).of_iff fun ρ hρ => ?_
    simp only [Function.comp_apply, envCons_zero, envCons_succ]
    exact ⟨fun ⟨c, _, hc, hF⟩ => hc ▸ hF,
      fun hF => ⟨_, check_mem poset.one_mem (hρ 1), rfl, hF⟩⟩
  -- `IsMaxA x A`: `A` is a maximal antichain in `{ p ∈ P | p ⊩ check x ∈ τ }`.
  let IsMaxA (x A : ZFSet.{u}) : Prop :=
    (∀ q ∈ A, ForcesMem poset q (check poset.one x) τ) ∧
    ∀ p ∈ poset.P, ForcesMem poset p (check poset.one x) τ → ∃ q ∈ A, poset.Compat p q
  have hMaxADef : Definable2 M.carrier IsMaxA := by
    have h1 : DefinablePred M.carrier (fun ρ =>
        ∀ q ∈ ρ 1, ForcesMem poset q (check poset.one (ρ 0)) τ) :=
      DefinablePred.ball hTrans 1 (hFMDef.reindex (fun | 0 => 0 | 1 => 1 | n => n))
    have hCompat : Delta0Pred M.carrier (fun ρ => poset.Compat (ρ 1) (ρ 0)) :=
      Delta0Pred.bex_const hTrans poset.P_mem
        ((poset.delta0_le 0 2).and (poset.delta0_le 0 1))
    have h2 : DefinablePred M.carrier (fun ρ =>
        ∀ p ∈ poset.P, ForcesMem poset p (check poset.one (ρ 0)) τ →
          ∃ q ∈ ρ 1, poset.Compat p q) :=
      DefinablePred.ball_const hTrans poset.P_mem
        ((hFMDef.reindex (fun | 0 => 0 | 1 => 1 | n => n)).imp
          (DefinablePred.bex hTrans 2 hCompat.toDefinable))
    exact (h1.and h2).of_iff fun _ _ => Iff.rfl
  -- Pick the `W`-least `A ∈ antichainsIn M poset` with `IsMaxA x A` for each `x ∈ a`.
  let F := ZFSet.sep (fun p => ∃ x ∈ a, ∃ A ∈ antichainsIn M.carrier poset, p = ZFSet.pair x A ∧
      ∃ ξ ∈ θ, ZFSet.pair ξ A ∈ W ∧ IsMaxA x A ∧
        ∀ η ∈ ξ, ∀ A' ∈ antichainsIn M.carrier poset, ZFSet.pair η A' ∈ W → ¬ IsMaxA x A')
    (ZFSet.prod a (antichainsIn M.carrier poset))
  have hFM : F ∈ M.carrier := by
    have hMin : DefinablePred M.carrier (fun ρ =>
        ∀ η ∈ ρ 0, ∀ A' ∈ antichainsIn M.carrier poset, ZFSet.pair η A' ∈ W → ¬ IsMaxA (ρ 2) A') :=
      (DefinablePred.ball hTrans 0 (DefinablePred.ball_const hTrans hAntM
        ((Delta0Pred.pair_mem_const hTrans hNe hWM 1 0).toDefinable.imp
          (hMaxADef.reindex (fun | 0 => 4 | 1 => 0 | n => n)).not))).of_iff fun _ _ => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ]
    have hP : Definable1 M.carrier (fun p => ∃ x ∈ a, ∃ A ∈ antichainsIn M.carrier poset,
        p = ZFSet.pair x A ∧ ∃ ξ ∈ θ, ZFSet.pair ξ A ∈ W ∧ IsMaxA x A ∧
          ∀ η ∈ ξ, ∀ A' ∈ antichainsIn M.carrier poset, ZFSet.pair η A' ∈ W → ¬ IsMaxA x A') :=
      (DefinablePred.bex_const hTrans ha (DefinablePred.bex_const hTrans hAntM
        ((Delta0Pred.isPair hTrans hNe 1 0 2).toDefinable.and
          (DefinablePred.bex_const hTrans hθM
            ((Delta0Pred.pair_mem_const hTrans hNe hWM 0 1).toDefinable.and
              ((hMaxADef.reindex (fun | 0 => 2 | 1 => 1 | n => n)).and hMin)))))).of_iff
        fun _ _ => by simp only [Function.comp_apply, envCons_zero, envCons_succ]
    exact TransitiveModel.sep_mem_of_definable hP (TransitiveModel.prod_mem ha hAntM)
  have hFFunc : ZFSet.IsFunc a (antichainsIn M.carrier poset) F := by
    refine ⟨fun p hp => (ZFSet.mem_sep.mp hp).1, fun x hx => ?_⟩
    have hxM := hTrans ha hx
    let Sx := ZFSet.sep (fun p => ForcesMem poset p (check poset.one x) τ) poset.P
    have hSxM : Sx ∈ M.carrier := TransitiveModel.sep_mem_of_definable
      (((hFMDef.reindex (fun | 0 => 1 | 1 => 0 | n => n)).spec hxM).of_iff fun _ _ => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ]) poset.P_mem
    obtain ⟨A₀, hA₀Ant, hA₀Sub, hA₀Max⟩ :=
      exists_max_antichain_in_subset poset hSxM ZFSet.sep_subset
    have hA₀IsMax : IsMaxA x A₀ :=
      ⟨fun q hq => (ZFSet.mem_sep.mp (hA₀Sub hq)).2,
       fun p hpP hFp => hA₀Max p (ZFSet.mem_sep.mpr ⟨hpP, hFp⟩)⟩
    obtain ⟨ξ₀, hξ₀θ, hξ₀A₀⟩ := hWSurj A₀ hA₀Ant
    have hne : { ξ | ξ ∈ θ ∧ ∃ A ∈ antichainsIn M.carrier poset,
        ZFSet.pair ξ A ∈ W ∧ IsMaxA x A }.Nonempty := ⟨ξ₀, hξ₀θ, A₀, hA₀Ant, hξ₀A₀, hA₀IsMax⟩
    let ξ := ZFSet.mem_wf.min _ hne
    obtain ⟨hξθ, A, hAAnt, hξA, hAIsMax⟩ := ZFSet.mem_wf.min_mem _ hne
    have hMin : ∀ η ∈ ξ, ∀ A' ∈ antichainsIn M.carrier poset,
        ZFSet.pair η A' ∈ W → ¬ IsMaxA x A' := fun η hη A' hA'Ant hηA' hA'Max =>
      ZFSet.mem_wf.not_lt_min
        { ξ | ξ ∈ θ ∧ ∃ A ∈ antichainsIn M.carrier poset, ZFSet.pair ξ A ∈ W ∧ IsMaxA x A }
        ⟨hθOrd.isTransitive _ hξθ hη, A', hA'Ant, hηA', hA'Max⟩ hη
    refine ⟨A, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hx, hAAnt⟩,
      x, hx, A, hAAnt, rfl, ξ, hξθ, hξA, hAIsMax, hMin⟩, fun A' hA' => ?_⟩
    obtain ⟨_, _, _, _, hA'Ant, hp, ξ', hξ'θ, hξ'A', hA'Max, hMin'⟩ := ZFSet.mem_sep.mp hA'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    have hξEq : ξ' = ξ := by
      rcases ZFSet.IsOrdinal.mem_trichotomous (hθOrd.mem hξ'θ) (hθOrd.mem hξθ) with hlt | heq | hgt
      · exact (hMin ξ' hlt A' hA'Ant hξ'A' hA'Max).elim
      · exact heq
      · exact (hMin' ξ hgt A hAAnt hξA hAIsMax).elim
    exact (isFunction_of_isFunc hWFunc).2 ξ A' A (hξEq ▸ hξ'A') hξA
  have hFSpec : ∀ x ∈ a, IsMaxA x (apply F x) := fun x hx => by
    have hxF := pair_apply_mem (isFunction_of_isFunc hFFunc) ((dom_eq_of_isFunc hFFunc).symm ▸ hx)
    obtain ⟨_, _, _, _, _, hp, _, _, _, hMax, _⟩ := ZFSet.mem_sep.mp hxF
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; exact hMax
  refine ⟨F, (TransitiveModel.mem_funsIn ha hAntM).mpr ⟨hFM, hFFunc⟩,
    fun x hx => (hFSpec x hx).1, fun x hx H hH => ?_⟩
  have hxM := hTrans ha hx
  have hCkM := check_mem poset.one_mem hxM
  have hCkN := isName_check poset.one_mem_P x
  constructor
  · intro hxVal
    have hCkVal : val H (check poset.one x) ∈ val H τ := by rwa [val_check hH.one_mem]
    obtain ⟨p, hpH, hpF⟩ := (truth_mem hH hCkM hτM hCkN hτName).mp hCkVal
    have hpP := hH.subset hpH
    have hpM := hTrans poset.P_mem hpP
    have hFxM : apply F x ∈ M.carrier := apply_mem hFM hxM
    -- `E = { r ∈ P | (∃ q ∈ apply F x, r ≤ q) ∨ ¬ Compat r p }` is in `M` and dense in `poset`.
    let E := ZFSet.sep (fun r => (∃ q ∈ apply F x, poset.Le r q) ∨ ¬ poset.Compat r p) poset.P
    have hEM : E ∈ M.carrier := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          -- `0=r, 1=Fx, 2=le, 3=P, 4=p`
          (∃ q ∈ ρ 1, ZFSet.pair (ρ 0) q ∈ ρ 2) ∨
          ¬ ∃ s ∈ ρ 3, ZFSet.pair s (ρ 0) ∈ ρ 2 ∧ ZFSet.pair s (ρ 4) ∈ ρ 2) :=
        (PureDelta0.bex 1 (PureDelta0.pair_mem 1 0 3)).or
          (PureDelta0.bex 3 ((PureDelta0.pair_mem 0 1 3).and (PureDelta0.pair_mem 0 5 3))).not
      have hD1 := hRaw.toDefinable1 (M := M.carrier) [apply F x, poset.le, poset.P, p]
        (fun z hz => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl | rfl | rfl
          · exact hFxM
          · exact poset.le_mem
          · exact poset.P_mem
          · exact hpM)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList,
          List.getD_cons_zero, List.getD_cons_succ]; rfl) poset.P_mem
    have hEDense : poset.IsDense E := by
      intro t htP
      by_cases hComp : poset.Compat t p
      · obtain ⟨r, hrP, hrt, hrp⟩ := hComp
        obtain ⟨q, hqFx, s, hsP, hsr, hsq⟩ := (hFSpec x hx).2 r hrP (ForcesMem.mono hpF hrp)
        exact ⟨s, ZFSet.mem_sep.mpr ⟨hsP, Or.inl ⟨q, hqFx, hsq⟩⟩, hsr.trans hrt⟩
      · exact ⟨t, ZFSet.mem_sep.mpr ⟨htP, Or.inr hComp⟩, poset.le_refl _ htP⟩
    obtain ⟨r, hrH, hrE⟩ := hH.meets_dense E hEM hEDense
    rcases (ZFSet.mem_sep.mp hrE).2 with ⟨q, hqFx, hrq⟩ | hIncomp
    · have hqP : q ∈ poset.P :=
        ((mem_antichainsIn poset).mp (apply_mem_codomain hFFunc hx)).2.1 hqFx
      exact ⟨q, hqFx, hH.upward hrH hqP hrq⟩
    · obtain ⟨w, hwH, hwr, hwp⟩ := hH.directed hrH hpH
      exact (hIncomp ⟨w, hH.subset hwH, hwr, hwp⟩).elim
  · rintro ⟨q, hqFx, hqH⟩
    have hF := (hFSpec x hx).1 q hqFx
    have hVal := (truth_mem hH hCkM hτM hCkN hτName).mpr ⟨q, hqH, hF⟩
    rwa [val_check hH.one_mem] at hVal

/-- **CCC Nice-Name Counting Bound**: for any `poset` in `M : CTM`, `M`-generic `G`, and `a ∈ M`,
`𝒫^{M[G]}(a)` injects in `M[G]` into `funsIn M a (antichainsIn M poset)`. -/
theorem ccc_powersetIn_injects_funsIn_antichains (M : CTM.{u}) (poset : ForcingPoset M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric poset G) {a : ZFSet.{u}} (ha : a ∈ M.carrier) :
    let MG := (M.extend poset hG).carrier
    HasInjectionIn MG (TransitiveModel.powersetIn MG a)
      (TransitiveModel.funsIn M.carrier a (antichainsIn M.carrier poset)) := by
  have : TransitiveModel M.carrier := M.model
  let MG := (M.extend poset hG).carrier
  have : TransitiveModel MG := (M.extend poset hG).model
  have hAntM := antichainsIn_mem poset
  let Funs := TransitiveModel.funsIn M.carrier a (antichainsIn M.carrier poset)
  have hFunsM : Funs ∈ M.carrier := TransitiveModel.funsIn_mem ha hAntM
  have hFunsMG : Funs ∈ MG := subset_genericExtension poset hG.one_mem hFunsM
  have haMG : a ∈ MG := subset_genericExtension poset hG.one_mem ha
  have hPowMG : TransitiveModel.powersetIn MG a ∈ MG := TransitiveModel.powersetIn_mem haMG
  let Gset := genericSet poset G
  have hGsetMG : Gset ∈ MG := genericSet_mem_genericExtension poset hG.toIsFilter
  -- `evalG : Funs ↠ 𝒫^{MG}(a)` sending `F ↦ { x ∈ a | ∃ q ∈ apply F x, q ∈ Gset }` is in `MG`.
  let evalG := ZFSet.sep (fun p => ∃ F X, p = ZFSet.pair F X ∧ F ∈ Funs ∧
      X ∈ TransitiveModel.powersetIn MG a ∧
      (∀ x ∈ X, x ∈ a ∧ ∃ A ∈ ran F, ZFSet.pair x A ∈ F ∧ ∃ q ∈ A, q ∈ Gset) ∧
      (∀ x ∈ a, (∃ A ∈ ran F, ZFSet.pair x A ∈ F ∧ ∃ q ∈ A, q ∈ Gset) → x ∈ X))
    (ZFSet.prod Funs (TransitiveModel.powersetIn MG a))
  have hevalMG : evalG ∈ MG := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        -- `0=p, 1=Funs, 2=Pow, 3=a, 4=Gset`
        ∃ F X, ρ 0 = ZFSet.pair F X ∧ F ∈ ρ 1 ∧ X ∈ ρ 2 ∧
          (∀ x ∈ X, x ∈ ρ 3 ∧ ∃ A ∈ ran F, ZFSet.pair x A ∈ F ∧ ∃ q ∈ A, q ∈ ρ 4) ∧
          (∀ x ∈ ρ 3, (∃ A ∈ ran F, ZFSet.pair x A ∈ F ∧ ∃ q ∈ A, q ∈ ρ 4) → x ∈ X)) :=
      PureDelta0.bex_pair 0 ((PureDelta0.mem 1 3).and ((PureDelta0.mem 0 4).and
        ((PureDelta0.ball 0 ((PureDelta0.mem 0 6).and
          (PureDelta0.bex_ran 2 ((PureDelta0.pair_mem 1 0 3).and
            (PureDelta0.bex 0 (PureDelta0.mem 0 9)))))).and
         (PureDelta0.ball 5 ((PureDelta0.bex_ran 2 ((PureDelta0.pair_mem 1 0 3).and
            (PureDelta0.bex 0 (PureDelta0.mem 0 9)))).imp (PureDelta0.mem 0 1))))))
    have hD1 := hRaw.toDefinable1 (M := MG) [Funs, TransitiveModel.powersetIn MG a, a, Gset]
      (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem hFunsMG hPowMG)
  have hSurj : HasSurjectionIn MG Funs (TransitiveModel.powersetIn MG a) := by
    refine ⟨evalG, hevalMG, ⟨fun p hp => (ZFSet.mem_sep.mp hp).1, fun F hF => ?_⟩, fun X hX => ?_⟩
    · have hFMG := TransitiveModel.trans hFunsMG hF
      let X := ZFSet.sep (fun x => ∃ A ∈ ran F, ZFSet.pair x A ∈ F ∧ ∃ q ∈ A, q ∈ Gset) a
      have hXMG : X ∈ MG := by
        have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
            ∃ A ∈ ran (ρ 1), ZFSet.pair (ρ 0) A ∈ ρ 1 ∧ ∃ q ∈ A, q ∈ ρ 2) :=
          PureDelta0.bex_ran 1 ((PureDelta0.pair_mem 1 0 2).and
            (PureDelta0.bex 0 (PureDelta0.mem 0 4)))
        have hD1 := hRaw.toDefinable1 (M := MG) [F, Gset] (fun z hz => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl <;> assumption)
        exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
          simp only [envCons_zero, envCons_succ, envOfList,
            List.getD_cons_zero, List.getD_cons_succ]) haMG
      have hXP : X ∈ TransitiveModel.powersetIn MG a :=
        (TransitiveModel.mem_powersetIn haMG).mpr ⟨hXMG, ZFSet.sep_subset⟩
      refine ⟨X, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hF, hXP⟩, F, X, rfl, hF, hXP,
        fun x hx => ZFSet.mem_sep.mp hx, fun x hx hEx => ZFSet.mem_sep.mpr ⟨hx, hEx⟩⟩,
        fun X' hX' => ?_⟩
      obtain ⟨_, _, _, hp, _, _, h1, h2⟩ := ZFSet.mem_sep.mp hX'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      ext x; rw [ZFSet.mem_sep]
      exact ⟨fun hx' => h1 x hx', fun ⟨hxa, hEx⟩ => h2 x hxa hEx⟩
    · obtain ⟨hXMG, hXa⟩ := (TransitiveModel.mem_powersetIn haMG).mp hX
      obtain ⟨τ, hτM, hτName, rfl⟩ := hXMG
      obtain ⟨F, hFFuns, _, hFIff⟩ := ccc_nice_antichain_map M poset ha hτM hτName
      have hFFunc := ((TransitiveModel.mem_funsIn ha hAntM).mp hFFuns).2
      refine ⟨F, hFFuns, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hFFuns, hX⟩,
        F, val G τ, rfl, hFFuns, hX, fun x hxVal => ?_, fun x hxa ⟨A, _, hxA, q, hqA, hqGs⟩ => ?_⟩⟩
      · have hxa := hXa hxVal
        obtain ⟨q, hqFx, hqG⟩ := (hFIff x hxa G hG).mp hxVal
        have hxF := pair_apply_mem (isFunction_of_isFunc hFFunc)
          ((dom_eq_of_isFunc hFFunc).symm ▸ hxa)
        exact ⟨hxa, apply F x, mem_ran.mpr ⟨x, hxF⟩, hxF, q, hqFx,
          (mem_genericSet hG.subset).mpr hqG⟩
      · have hAEq : A = apply F x := (apply_eq_of_mem (isFunction_of_isFunc hFFunc) hxA).symm
        exact (hFIff x hxa G hG).mpr ⟨q, hAEq ▸ hqA, (mem_genericSet hG.subset).mp hqGs⟩
  exact hasInjectionIn_of_hasSurjectionIn hPowMG hFunsMG hSurj

end TopologyByExample.Forcing
