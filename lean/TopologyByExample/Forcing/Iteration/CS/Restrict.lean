/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.CountablePowers
public import TopologyByExample.Forcing.Iteration.CS.Poset
public import TopologyByExample.Forcing.Iteration.CS.Recursion
public import TopologyByExample.Forcing.Iteration.TwoStep.Poset
public import TopologyByExample.Forcing.Poset.CompleteEmbedding
public import TopologyByExample.Forcing.Proper.AlephOne
public import TopologyByExample.Forcing.Proper.AtomicFormulas
public import TopologyByExample.Forcing.Proper.AxiomA
public import TopologyByExample.Forcing.Proper.CheckNames
public import TopologyByExample.Forcing.Proper.Closed
public import TopologyByExample.Forcing.Proper.Decisions
public import TopologyByExample.Forcing.Proper.Definition
public import TopologyByExample.Forcing.Proper.HThetaTruth

/-!
# Restriction and concatenation of conditions

A stage of a countable support iteration embeds completely in the later ones. A condition can be
made stronger below a stage, and generic filters restrict to earlier stages. If each member of a
countable set of conditions is an initial part of their union, then the union is a condition and a
lower bound.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

section CSIteration

/-- Concatenation of `q ∈ P_β` with the tail of `r ∈ P_α` on `[β, α)`:
`csIterConcat q β r = q ∪ { (γ, v) ∈ r | γ ∉ β }`. -/
def csIterConcat (q β r : ZFSet.{u}) : ZFSet.{u} :=
  q ∪ ZFSet.sep (fun z => ∃ γ v, z = ZFSet.pair γ v ∧ γ ∉ β) r

theorem csIterConcat_mem_M {M : Set ZFSet.{u}} [TransitiveModel M]
    {q β r : ZFSet.{u}} (hqM : q ∈ M) (hβM : β ∈ M) (hrM : r ∈ M) :
    csIterConcat q β r ∈ M := by
  have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ γ v, ρ 0 = ZFSet.pair γ v ∧ γ ∉ ρ 1) :=
    PureDelta0.bex_pair 0 (PureDelta0.mem 1 3).not
  have hD1 := hRaw.toDefinable1 (M := M) [β] (fun z hz => by
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hz; exact hz ▸ hβM)
  exact TransitiveModel.union_mem hqM (TransitiveModel.sep_mem_of_definable
    (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero]) hrM)

theorem csIterConcat_props {M : CTM.{u}} {κ : ZFSet.{u}} (spec : CSIterSpec M κ)
    {β α q r : ZFSet.{u}} (hβ : β ∈ insert κ κ) (hα : α ∈ insert κ κ) (hβα : β ⊆ α)
    (hq : q ∈ (csIterPoset M spec hβ).P) (hr : r ∈ (csIterPoset M spec hα).P)
    (hqr : (csIterPoset M spec hβ).Le q (restrict r β)) :
    csIterConcat q β r ∈ (csIterPoset M spec hα).P ∧
    restrict (csIterConcat q β r) β = q ∧
    (csIterPoset M spec hα).Le (csIterConcat q β r) r ∧
    (csIterPoset M spec hα).Le (csIterConcat q β r) q := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have hβOrd := csIter_isOrdinal spec hβ
  have hαOrd := csIter_isOrdinal spec hα
  have hβM := csIter_mem_M spec hβ
  have hαM := csIter_mem_M spec hα
  have hqSpec := (mem_csIterP spec hβ).mp hq
  have hrSpec := (mem_csIterP spec hα).mp hr
  let w := csIterConcat q β r
  have hwM : w ∈ M.carrier := csIterConcat_mem_M hqSpec.1 hβM hrSpec.1
  have hwFn : IsFunction w := by
    refine ⟨fun z hz => ?_, fun γ v₁ v₂ h1 h2 => ?_⟩
    · rcases ZFSet.mem_union.mp hz with hzq | hzr
      · exact hqSpec.2.1.1 z hzq
      · exact hrSpec.2.1.1 z (ZFSet.sep_subset hzr)
    · rcases ZFSet.mem_union.mp h1 with h1q | h1r <;>
        rcases ZFSet.mem_union.mp h2 with h2q | h2r
      · exact hqSpec.2.1.2 γ v₁ v₂ h1q h2q
      · obtain ⟨_, γ', v', hEq, hγNot⟩ := ZFSet.mem_sep.mp h2r
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
        exact (hγNot (hqSpec.2.2.1 (mem_dom.mpr ⟨v₁, h1q⟩))).elim
      · obtain ⟨_, γ', v', hEq, hγNot⟩ := ZFSet.mem_sep.mp h1r
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
        exact (hγNot (hqSpec.2.2.1 (mem_dom.mpr ⟨v₂, h2q⟩))).elim
      · exact hrSpec.2.1.2 γ v₁ v₂ (ZFSet.sep_subset h1r) (ZFSet.sep_subset h2r)
  have hwDom : ∀ γ, γ ∈ dom w ↔ γ ∈ dom q ∨ (γ ∈ dom r ∧ γ ∉ β) := fun γ => by
    simp only [mem_dom, w, csIterConcat, ZFSet.mem_union, ZFSet.mem_sep]
    constructor
    · rintro ⟨v, hq' | ⟨hr', γ', v', hEq, hNot⟩⟩
      · exact Or.inl ⟨v, hq'⟩
      · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq; exact Or.inr ⟨⟨v, hr'⟩, hNot⟩
    · rintro (⟨v, hq'⟩ | ⟨⟨v, hr'⟩, hNot⟩)
      · exact ⟨v, Or.inl hq'⟩
      · exact ⟨v, Or.inr ⟨hr', γ, v, rfl, hNot⟩⟩
  have hwDomSub : dom w ⊆ α := fun γ hγ => by
    rcases (hwDom γ).mp hγ with hγq | ⟨hγr, _⟩
    · exact hβα (hqSpec.2.2.1 hγq)
    · exact hrSpec.2.2.1 hγr
  have hwDomCnt : IsCountableIn M.carrier (dom w) :=
    isCountableIn_of_subset (dom_mem hwM) (TransitiveModel.union_mem (dom_mem hqSpec.1)
      (dom_mem hrSpec.1)) (fun γ hγ => ZFSet.mem_union.mpr (by
        rcases (hwDom γ).mp hγ with h | ⟨h, _⟩ <;> [exact Or.inl h; exact Or.inr h]))
      (isCountableIn_union (dom_mem hqSpec.1) (dom_mem hrSpec.1) hqSpec.2.2.2.1 hrSpec.2.2.2.1)
  have hwRestrβ : restrict w β = q := by
    ext z; rw [mem_restrict]
    constructor
    · rintro ⟨hzw, γ, hγβ, v, rfl⟩
      rcases ZFSet.mem_union.mp hzw with hq' | hzr
      · exact hq'
      · obtain ⟨_, γ', v', hEq, hNot⟩ := ZFSet.mem_sep.mp hzr
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq; exact (hNot hγβ).elim
    · intro hzq
      obtain ⟨γ, v, rfl⟩ := hqSpec.2.1.1 z hzq
      exact ⟨ZFSet.mem_union.mpr (Or.inl hzq), γ, hqSpec.2.2.1 (mem_dom.mpr ⟨v, hzq⟩), v, rfl⟩
  have hwRestrEq : ∀ {γ}, γ ∈ α → β ⊆ γ → restrict w γ = csIterConcat q β (restrict r γ) := by
    intro γ _ hβγ; ext z
    simp only [mem_restrict, w, csIterConcat, ZFSet.mem_union, ZFSet.mem_sep]
    constructor
    · rintro ⟨hzq | ⟨hzr, δ, v, rfl, hNot⟩, δ', hδ'γ, v', hEq⟩
      · exact Or.inl hzq
      · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
        exact Or.inr ⟨⟨hzr, δ, hδ'γ, v, rfl⟩, δ, v, rfl, hNot⟩
    · rintro (hzq | ⟨⟨hzr', δ', hδ'γ, v', hEq⟩, δ, v, rfl, hNot⟩)
      · obtain ⟨δ, v, rfl⟩ := hqSpec.2.1.1 z hzq
        exact ⟨Or.inl hzq, δ, hβγ (hqSpec.2.2.1 (mem_dom.mpr ⟨v, hzq⟩)), v, rfl⟩
      · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
        exact ⟨Or.inr ⟨hzr', δ, v, rfl, hNot⟩, δ, hδ'γ, v, rfl⟩
  -- Prove by well-founded induction on `δ ∈ insert α α` that `restrict w δ ∈ P_δ` and
  -- `restrict w δ ≤_δ restrict r δ`.
  have hMain : ∀ δ ∈ insert α α,
      restrict w δ ∈ csIterP M spec δ ∧
      ZFSet.pair (restrict w δ) (restrict r δ) ∈ csIterLe M spec δ := by
    intro δ hδ
    refine ZFSet.mem_wf.induction
      (C := fun δ => δ ∈ insert α α →
        restrict w δ ∈ csIterP M spec δ ∧
        ZFSet.pair (restrict w δ) (restrict r δ) ∈ csIterLe M spec δ)
      δ (fun δ ih hδ => ?_) hδ
    have hδSubα : δ ⊆ α := by
      rcases ZFSet.mem_insert_iff.mp hδ with rfl | hδα
      · exact fun _ h => h
      · exact hαOrd.isTransitive δ hδα
    have hδIn : δ ∈ insert κ κ := by
      rcases ZFSet.mem_insert_iff.mp hδ with rfl | hδα
      · exact hα
      · exact ZFSet.mem_insert_of_mem _ (csIter_subset_kappa spec hα hδα)
    have hδOrd := csIter_isOrdinal spec hδIn
    have hδM := csIter_mem_M spec hδIn
    have hrδ : restrict r δ ∈ (csIterPoset M spec hδIn).P :=
      csIterP_restrict_mem spec hδOrd hδM hαM hr
    have hwdM : restrict w δ ∈ M.carrier := restrict_mem hwM hδM
    have hwdFn : IsFunction (restrict w δ) :=
      ⟨fun z hz => hwFn.1 z (mem_restrict.mp hz).1,
       fun x y₁ y₂ h1 h2 => hwFn.2 x y₁ y₂ (mem_restrict.mp h1).1 (mem_restrict.mp h2).1⟩
    have hwdDomSub : dom (restrict w δ) ⊆ δ := fun γ hγ => by
      obtain ⟨v, hγv⟩ := mem_dom.mp hγ
      obtain ⟨_, γ', hγ'δ, v', hEq⟩ := mem_restrict.mp hγv
      exact (ZFSet.pair_inj.mp hEq).1 ▸ hγ'δ
    have hwdDomSubW : dom (restrict w δ) ⊆ dom w := fun γ hγ => by
      obtain ⟨v, hγv⟩ := mem_dom.mp hγ; exact mem_dom.mpr ⟨v, (mem_restrict.mp hγv).1⟩
    have hwdP : restrict w δ ∈ (csIterPoset M spec hδIn).P := by
      refine (mem_csIterP spec hδIn).mpr ⟨hwdM, hwdFn, hwdDomSub,
        isCountableIn_of_subset (dom_mem hwdM) (dom_mem hwM) hwdDomSubW hwDomCnt,
        fun γ hγδ hγd => ?_⟩
      have hγα : γ ∈ α := hδSubα hγδ
      have hγκ : γ ∈ κ := csIter_subset_kappa spec hα hγα
      have hγIn : γ ∈ insert κ κ := ZFSet.mem_insert_of_mem _ hγκ
      have hγSubδ : γ ⊆ δ := hδOrd.isTransitive γ hγδ
      have hAppW : apply (restrict w δ) γ = apply w γ :=
        (apply_eq_of_mem hwFn (mem_restrict.mp (pair_apply_mem hwdFn hγd)).1).symm
      rw [restrict_restrict_of_subset hγSubδ, hAppW]
      rcases (hwDom γ).mp (hwdDomSubW hγd) with hγq | ⟨hγr, hγNotβ⟩
      · have hγβ : γ ∈ β := hqSpec.2.2.1 hγq
        have hγSubβ : γ ⊆ β := hβOrd.isTransitive γ hγβ
        have hAppQ : apply w γ = apply q γ :=
          apply_eq_of_mem hwFn (ZFSet.mem_union.mpr (Or.inl (pair_apply_mem hqSpec.2.1 hγq)))
        rw [← restrict_restrict_of_subset hγSubβ, hwRestrβ, hAppQ]
        exact hqSpec.2.2.2.2 γ hγβ hγq
      · have hAppR : apply w γ = apply r γ :=
          apply_eq_of_mem hwFn (ZFSet.mem_union.mpr (Or.inr (ZFSet.mem_sep.mpr
            ⟨pair_apply_mem hrSpec.2.1 hγr, γ, apply r γ, rfl, hγNotβ⟩)))
        have ⟨_, hγLe⟩ := ih γ hγδ (ZFSet.mem_insert_of_mem _ hγα)
        have ⟨hvB, hFM⟩ := hrSpec.2.2.2.2 γ hγα hγr
        rw [hAppR]
        exact ⟨hvB, hFM.mono hγLe⟩
    refine ⟨hwdP, (csIterPoset_le_iff spec hδIn).mpr ⟨hwdP, hrδ, fun γ hγ => ?_,
        fun γ hγδ hγd => ?_⟩⟩
    · obtain ⟨v, hγv⟩ := mem_dom.mp hγ
      obtain ⟨hγvR, γ', hγ'δ, v', hEq⟩ := mem_restrict.mp hγv
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
      have hγr : γ ∈ dom r := mem_dom.mpr ⟨v, hγvR⟩
      by_cases hγβ : γ ∈ β
      · have hγrβ : γ ∈ dom (restrict r β) :=
          mem_dom.mpr ⟨v, mem_restrict.mpr ⟨hγvR, γ, hγβ, v, rfl⟩⟩
        have hγq : γ ∈ dom q := ((csIterPoset_le_iff spec hβ).mp hqr).2.2.1 hγrβ
        exact mem_dom.mpr ⟨apply q γ, mem_restrict.mpr
          ⟨ZFSet.mem_union.mpr (Or.inl (pair_apply_mem hqSpec.2.1 hγq)), γ, hγ'δ, apply q γ, rfl⟩⟩
      · exact mem_dom.mpr ⟨v, mem_restrict.mpr
          ⟨ZFSet.mem_union.mpr (Or.inr (ZFSet.mem_sep.mpr ⟨hγvR, γ, v, rfl, hγβ⟩)),
            γ, hγ'δ, v, rfl⟩⟩
    · obtain ⟨v, hγv⟩ := mem_dom.mp hγd
      obtain ⟨hγvR, γ', hγ'δ, v', hEq⟩ := mem_restrict.mp hγv
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
      have hγr : γ ∈ dom r := mem_dom.mpr ⟨v, hγvR⟩
      have hγα : γ ∈ α := hδSubα hγδ
      have hγSubδ : γ ⊆ δ := hδOrd.isTransitive γ hγδ
      have hAppR : apply (restrict r δ) γ = apply r γ :=
        (apply_eq_of_mem ((mem_csIterP spec hδIn).mp hrδ).2.1 hγv).trans
          (apply_eq_of_mem hrSpec.2.1 hγvR).symm
      rw [restrict_restrict_of_subset hγSubδ, hAppR]
      by_cases hγβ : γ ∈ β
      · have hγrβ : γ ∈ dom (restrict r β) :=
          mem_dom.mpr ⟨v, mem_restrict.mpr ⟨hγvR, γ, hγβ, v, rfl⟩⟩
        have hγq : γ ∈ dom q := ((csIterPoset_le_iff spec hβ).mp hqr).2.2.1 hγrβ
        have hAppW : apply (restrict w δ) γ = apply q γ :=
          apply_eq_of_mem hwdFn (mem_restrict.mpr
            ⟨ZFSet.mem_union.mpr (Or.inl (pair_apply_mem hqSpec.2.1 hγq)), γ, hγδ, apply q γ, rfl⟩)
        have hAppRβ : apply (restrict r β) γ = apply r γ :=
          (apply_eq_of_mem
            ((mem_csIterP spec hβ).mp (csIterP_restrict_mem spec hβOrd hβM hαM hr)).2.1
            (mem_restrict.mpr ⟨hγvR, γ, hγβ, v, rfl⟩)).trans (apply_eq_of_mem hrSpec.2.1 hγvR).symm
        rw [hAppW, ← restrict_restrict_of_subset (hβOrd.isTransitive γ hγβ), hwRestrβ, ← hAppRβ]
        exact ((csIterPoset_le_iff spec hβ).mp hqr).2.2.2 γ hγβ hγrβ
      · have hAppW : apply (restrict w δ) γ = apply r γ :=
          apply_eq_of_mem hwdFn (mem_restrict.mpr
            ⟨ZFSet.mem_union.mpr (Or.inr (ZFSet.mem_sep.mpr
              ⟨pair_apply_mem hrSpec.2.1 hγr, γ, apply r γ, rfl, hγβ⟩)),
              γ, hγδ, apply r γ, rfl⟩)
        have ⟨_, hγLe⟩ := ih γ hγδ (ZFSet.mem_insert_of_mem _ hγα)
        have hReflR := ((csIterPoset_le_iff spec hα).mp
          ((csIterPoset M spec hα).le_refl r hr)).2.2.2 γ hγα hγr
        rw [hAppW]
        exact hReflR.mono hγLe
  have ⟨hwP', hwLe'⟩ := hMain α (ZFSet.mem_insert _ _)
  have hwEq : restrict w α = w := by
    ext z; rw [mem_restrict]
    exact ⟨fun h => h.1, fun hz => by
      obtain ⟨γ, v, rfl⟩ := hwFn.1 z hz
      exact ⟨hz, γ, hwDomSub (mem_dom.mpr ⟨v, hz⟩), v, rfl⟩⟩
  have hrEq : restrict r α = r := by
    ext z; rw [mem_restrict]
    exact ⟨fun h => h.1, fun hz => by
      obtain ⟨γ, v, rfl⟩ := hrSpec.2.1.1 z hz
      exact ⟨hz, γ, hrSpec.2.2.1 (mem_dom.mpr ⟨v, hz⟩), v, rfl⟩⟩
  rw [hwEq] at hwP' hwLe'; rw [hrEq] at hwLe'
  refine ⟨hwP', hwRestrβ, hwLe', ?_⟩
  have hSelf := csIter_le_restrict_self spec hβ hα hβα hwP'
  rwa [hwRestrβ] at hSelf

/-- The identity map `p ↦ p` from `csIterP β` to `csIterP α`. -/
def csIterInclFn (M : CTM.{u}) {κ : ZFSet.{u}} (spec : CSIterSpec M κ)
    (β α : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun pr => ∃ p ∈ csIterP M spec β, pr = ZFSet.pair p p)
    (ZFSet.prod (csIterP M spec β) (csIterP M spec α))

/-- The identity inclusion `P_β ↪ P_α` (`β ≤ α ≤ κ`) is a `CompleteEmbedding`. -/
def csIterInclEmbedding (M : CTM.{u}) {κ : ZFSet.{u}} (spec : CSIterSpec M κ)
    {β α : ZFSet.{u}} (hβ : β ∈ insert κ κ) (hα : α ∈ insert κ κ) (hβα : β ⊆ α) :
    CompleteEmbedding (csIterPoset M spec hβ) (csIterPoset M spec hα) :=
  { fn := csIterInclFn M spec β α
    fn_mem := by
      have : TransitiveModel M.carrier := M.model
      have hTrans := TransitiveModel.trans (M := M.carrier)
      have hβM := csIter_mem_M spec hβ
      have hαM := csIter_mem_M spec hα
      exact TransitiveModel.sep_mem_of_definable
        ((Delta0Pred.bex_const hTrans (csIterP_mem spec hβM)
          (Delta0Pred.isPair hTrans TransitiveModel.nonempty 0 0 1)).toDefinable.of_iff
          fun _ _ => by simp only [envCons_zero, envCons_succ])
        (TransitiveModel.prod_mem (csIterP_mem spec hβM) (csIterP_mem spec hαM))
    isFunc := by
      have hβM := csIter_mem_M spec hβ
      have hαM := csIter_mem_M spec hα
      exact ⟨ZFSet.sep_subset, fun p hp =>
        ⟨p, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp, csIterP_mono spec hβM hαM hβα hp⟩,
          p, hp, rfl⟩, fun y hy => by
            obtain ⟨_, _, _, hEq⟩ := ZFSet.mem_sep.mp hy
            obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq; rfl⟩⟩
    map_one := by
      have hβM := csIter_mem_M spec hβ
      have hαM := csIter_mem_M spec hα
      have hFunc : ZFSet.IsFunc (csIterP M spec β) (csIterP M spec α) (csIterInclFn M spec β α) :=
        ⟨ZFSet.sep_subset, fun p hp =>
          ⟨p, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp, csIterP_mono spec hβM hαM hβα hp⟩,
            p, hp, rfl⟩, fun y hy => by
              obtain ⟨_, _, _, hEq⟩ := ZFSet.mem_sep.mp hy
              obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq; rfl⟩⟩
      exact apply_eq_of_mem (isFunction_of_isFunc hFunc) (ZFSet.mem_sep.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨empty_mem_csIterP spec hβM, empty_mem_csIterP spec hαM⟩,
          ∅, empty_mem_csIterP spec hβM, rfl⟩)
    mono := fun p₁ hp₁ p₂ hp₂ h12 => by
      have hβM := csIter_mem_M spec hβ
      have hαM := csIter_mem_M spec hα
      have hApp : ∀ p ∈ csIterP M spec β, apply (csIterInclFn M spec β α) p = p := fun p hp => by
        have hFunc : IsFunction (csIterInclFn M spec β α) :=
          ⟨fun z hz => let ⟨_, q, _, hEq⟩ := ZFSet.mem_sep.mp hz; ⟨q, q, hEq⟩,
           fun x y₁ y₂ h1 h2 => by
             obtain ⟨_, q₁, _, hE1⟩ := ZFSet.mem_sep.mp h1
             obtain ⟨_, q₂, _, hE2⟩ := ZFSet.mem_sep.mp h2
             obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE1
             obtain ⟨hEq, rfl⟩ := ZFSet.pair_inj.mp hE2; exact hEq⟩
        exact apply_eq_of_mem hFunc (ZFSet.mem_sep.mpr
          ⟨ZFSet.pair_mem_prod.mpr ⟨hp, csIterP_mono spec hβM hαM hβα hp⟩, p, hp, rfl⟩)
      rw [hApp p₁ hp₁, hApp p₂ hp₂]
      exact (csIter_le_iff_of_mem spec hβ hα hβα hp₁ hp₂).mpr h12
    incompat := fun p₁ hp₁ p₂ hp₂ hInc ⟨w, hwP, hw1, hw2⟩ => by
      have hβOrd := csIter_isOrdinal spec hβ
      have hβM := csIter_mem_M spec hβ
      have hαM := csIter_mem_M spec hα
      have hApp : ∀ p ∈ csIterP M spec β, apply (csIterInclFn M spec β α) p = p := fun p hp => by
        have hFunc : IsFunction (csIterInclFn M spec β α) :=
          ⟨fun z hz => let ⟨_, q, _, hEq⟩ := ZFSet.mem_sep.mp hz; ⟨q, q, hEq⟩,
           fun x y₁ y₂ h1 h2 => by
             obtain ⟨_, q₁, _, hE1⟩ := ZFSet.mem_sep.mp h1
             obtain ⟨_, q₂, _, hE2⟩ := ZFSet.mem_sep.mp h2
             obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE1
             obtain ⟨hEq, rfl⟩ := ZFSet.pair_inj.mp hE2; exact hEq⟩
        exact apply_eq_of_mem hFunc (ZFSet.mem_sep.mpr
          ⟨ZFSet.pair_mem_prod.mpr ⟨hp, csIterP_mono spec hβM hαM hβα hp⟩, p, hp, rfl⟩)
      rw [hApp p₁ hp₁] at hw1; rw [hApp p₂ hp₂] at hw2
      have hRestrEq : ∀ p ∈ csIterP M spec β, restrict p β = p := fun p hp => by
        have hpS := (mem_csIterP spec hβ).mp hp
        ext z; rw [mem_restrict]
        exact ⟨fun h => h.1, fun hz => by
          obtain ⟨γ, v, rfl⟩ := hpS.2.1.1 z hz
          exact ⟨hz, γ, hpS.2.2.1 (mem_dom.mpr ⟨v, hz⟩), v, rfl⟩⟩
      exact hInc ⟨restrict w β, csIterP_restrict_mem spec hβOrd hβM hαM hwP,
        hRestrEq p₁ hp₁ ▸ csIter_le_restrict spec hβ hα hw1,
        hRestrEq p₂ hp₂ ▸ csIter_le_restrict spec hβ hα hw2⟩
    reduction := fun r hr =>
      have hβOrd := csIter_isOrdinal spec hβ
      have hβM := csIter_mem_M spec hβ
      have hαM := csIter_mem_M spec hα
      ⟨restrict r β, csIterP_restrict_mem spec hβOrd hβM hαM hr, fun q hq hqr => by
        have hFunc : IsFunction (csIterInclFn M spec β α) :=
          ⟨fun z hz => let ⟨_, q', _, hEq⟩ := ZFSet.mem_sep.mp hz; ⟨q', q', hEq⟩,
           fun x y₁ y₂ h1 h2 => by
             obtain ⟨_, q₁, _, hE1⟩ := ZFSet.mem_sep.mp h1
             obtain ⟨_, q₂, _, hE2⟩ := ZFSet.mem_sep.mp h2
             obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE1
             obtain ⟨hEq, rfl⟩ := ZFSet.pair_inj.mp hE2; exact hEq⟩
        have hAppQ : apply (csIterInclFn M spec β α) q = q := apply_eq_of_mem hFunc
          (ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hq, csIterP_mono spec hβM hαM hβα hq⟩,
            q, hq, rfl⟩)
        rw [hAppQ]
        obtain ⟨hwP, _, hwR, hwQ⟩ := csIterConcat_props spec hβ hα hβα hq hr hqr
        exact ⟨csIterConcat q β r, hwP, hwQ, hwR⟩⟩ }

theorem csIterInclEmbedding_preimage {M : CTM.{u}} {κ : ZFSet.{u}} (spec : CSIterSpec M κ)
    {β α : ZFSet.{u}} (hβ : β ∈ insert κ κ) (hα : α ∈ insert κ κ) (hβα : β ⊆ α)
    {G : Set ZFSet.{u}} :
    (csIterInclEmbedding M spec hβ hα hβα).preimage G =
      { p | p ∈ (csIterPoset M spec hβ).P ∧ p ∈ G } := by
  have hβM := csIter_mem_M spec hβ
  have hαM := csIter_mem_M spec hα
  ext p
  change (p ∈ csIterP M spec β ∧ apply (csIterInclFn M spec β α) p ∈ G) ↔ _
  refine and_congr_right fun hp => ?_
  have hmem : ZFSet.pair p p ∈ csIterInclFn M spec β α :=
    ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp, csIterP_mono spec hβM hαM hβα hp⟩, p, hp, rfl⟩
  have hfn : IsFunction (csIterInclFn M spec β α) :=
    isFunction_of_isFunc (csIterInclEmbedding M spec hβ hα hβα).isFunc
  rw [apply_eq_of_mem hfn hmem]

/-- Generic restriction: if `G` is `P_α`-generic over `M`, then `G ∩ P_β` is `P_β`-generic over `M`
for every `β ≤ α ≤ κ`. -/
theorem csIter_generic_restrict {M : CTM.{u}} {κ : ZFSet.{u}} (spec : CSIterSpec M κ)
    {β α : ZFSet.{u}} (hβ : β ∈ insert κ κ) (hα : α ∈ insert κ κ) (hβα : β ⊆ α)
    {G : Set ZFSet.{u}} (hG : IsGeneric (csIterPoset M spec hα) G) :
    IsGeneric (csIterPoset M spec hβ) { p | p ∈ (csIterPoset M spec hβ).P ∧ p ∈ G } := by
  rw [← csIterInclEmbedding_preimage spec hβ hα hβα]
  exact (csIterInclEmbedding M spec hβ hα hβα).preimage_isGeneric hG

/-- Successor coordinate insertion: given `q ∈ P_γ` and `(q, τ) ∈ twoStepP M P_γ Q_γ`,
`insert (pair γ τ) q ∈ P_{γ+1}`, with `restrict _ γ = q` and `apply _ γ = τ`. -/
theorem csIter_succ_insert {M : CTM.{u}} {κ : ZFSet.{u}} (spec : CSIterSpec M κ)
    {γ q τ : ZFSet.{u}} (hγ : γ ∈ κ)
    (hγ1 : insert γ γ ∈ insert κ κ)
    (hqτ : ZFSet.pair q τ ∈ twoStepP M (csIterPoset M spec (ZFSet.mem_insert_of_mem _ hγ))
      (csIterStageQ M spec hγ)) :
    insert (ZFSet.pair γ τ) q ∈ (csIterPoset M spec hγ1).P ∧
    restrict (insert (ZFSet.pair γ τ) q) γ = q ∧
    apply (insert (ZFSet.pair γ τ) q) γ = τ := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have hγIn : γ ∈ insert κ κ := ZFSet.mem_insert_of_mem _ hγ
  have hγM : γ ∈ M.carrier := hTrans spec.κ_mem hγ
  obtain ⟨hqP, hτB, hqτF⟩ := mem_twoStepP.mp hqτ
  have hqS := (mem_csIterP spec hγIn).mp hqP
  have hτM := hTrans (csIterStageQ M spec hγ).B_mem hτB
  let p := insert (ZFSet.pair γ τ) q
  have hpM : p ∈ M.carrier :=
    TransitiveModel.insert_mem (TransitiveModel.pair_mem hγM hτM) hqS.1
  have hγNotDom : γ ∉ dom q := fun h => ZFSet.mem_irrefl γ (hqS.2.2.1 h)
  have hpFn : IsFunction p := by
    refine ⟨fun z hz => ?_, fun x y₁ y₂ h1 h2 => ?_⟩
    · rcases ZFSet.mem_insert_iff.mp hz with rfl | hzq
      · exact ⟨γ, τ, rfl⟩
      · exact hqS.2.1.1 z hzq
    · rcases ZFSet.mem_insert_iff.mp h1 with h1' | h1q <;>
        rcases ZFSet.mem_insert_iff.mp h2 with h2' | h2q
      · exact (ZFSet.pair_inj.mp h1').2.trans (ZFSet.pair_inj.mp h2').2.symm
      · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp h1'
        exact (hγNotDom (mem_dom.mpr ⟨y₂, h2q⟩)).elim
      · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp h2'
        exact (hγNotDom (mem_dom.mpr ⟨y₁, h1q⟩)).elim
      · exact hqS.2.1.2 x y₁ y₂ h1q h2q
  have hpDom : dom p = insert γ (dom q) := by
    ext x; simp only [mem_dom, p, ZFSet.mem_insert_iff]
    constructor
    · rintro ⟨v, hEq | hq'⟩
      · exact Or.inl (ZFSet.pair_inj.mp hEq).1
      · exact Or.inr ⟨v, hq'⟩
    · rintro (rfl | ⟨v, hq'⟩)
      · exact ⟨τ, Or.inl rfl⟩
      · exact ⟨v, Or.inr hq'⟩
  have hpRestr : restrict p γ = q := by
    ext z; rw [mem_restrict]
    constructor
    · rintro ⟨hzp, δ, hδγ, v, rfl⟩
      rcases ZFSet.mem_insert_iff.mp hzp with hEq | hzq
      · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq; exact (ZFSet.mem_irrefl δ hδγ).elim
      · exact hzq
    · intro hzq
      obtain ⟨δ, v, rfl⟩ := hqS.2.1.1 z hzq
      exact ⟨ZFSet.mem_insert_of_mem _ hzq, δ, hqS.2.2.1 (mem_dom.mpr ⟨v, hzq⟩), v, rfl⟩
  have hpAppγ : apply p γ = τ := apply_eq_of_mem hpFn (ZFSet.mem_insert _ _)
  have hpP : p ∈ (csIterPoset M spec hγ1).P := by
    refine (mem_csIterP spec hγ1).mpr ⟨hpM, hpFn, fun δ hδ => ?_, ?_, fun δ hδ1 hδd => ?_⟩
    · rw [hpDom] at hδ
      rcases ZFSet.mem_insert_iff.mp hδ with rfl | hδq
      · exact ZFSet.mem_insert _ _
      · exact ZFSet.mem_insert_of_mem _ (hqS.2.2.1 hδq)
    · rw [hpDom]; exact isCountableIn_insert hγM (dom_mem hqS.1) hqS.2.2.2.1
    · rw [hpDom] at hδd
      rcases ZFSet.mem_insert_iff.mp hδd with rfl | hδq
      · rw [hpRestr, hpAppγ]; exact ⟨hτB, hqτF⟩
      · have hδγ : δ ∈ γ := hqS.2.2.1 hδq
        have hδSub : δ ⊆ γ := (spec.κ_ord.mem hγ).isTransitive δ hδγ
        have hAppδ : apply p δ = apply q δ :=
          apply_eq_of_mem hpFn (ZFSet.mem_insert_of_mem _ (pair_apply_mem hqS.2.1 hδq))
        rw [← restrict_restrict_of_subset hδSub, hpRestr, hAppδ]
        exact hqS.2.2.2.2 δ hδγ hδq
  exact ⟨hpP, hpRestr, hpAppγ⟩

/-- Limit union of a countable coherent family `R ∈ M.carrier` of conditions in `P_α`: if every `r
∈ R` lies in `P_α`, `R` is countable in `M`, any two `r₁, r₂ ∈ R` agree on their common domain,
and `∀ r ∈ R, ∀ γ ∈ dom r, restrict (⋃₀ R) γ = restrict r γ`, then `⋃₀ R ∈ P_α` and extends every
`r ∈ R`. -/
theorem csIter_limit_union {M : CTM.{u}} {κ : ZFSet.{u}} (spec : CSIterSpec M κ)
    {α R : ZFSet.{u}} (hα : α ∈ insert κ κ) (hRM : R ∈ M.carrier)
    (hRCnt : IsCountableIn M.carrier R)
    (hRSub : ∀ r ∈ R, r ∈ (csIterPoset M spec hα).P)
    (hRCompat : ∀ r₁ ∈ R, ∀ r₂ ∈ R, ∀ γ v₁ v₂,
      ZFSet.pair γ v₁ ∈ r₁ → ZFSet.pair γ v₂ ∈ r₂ → v₁ = v₂)
    (hRRestr : ∀ r ∈ R, ∀ γ ∈ dom r, restrict (ZFSet.sUnion R) γ = restrict r γ) :
    ZFSet.sUnion R ∈ (csIterPoset M spec hα).P ∧
    ∀ r ∈ R, (csIterPoset M spec hα).Le (ZFSet.sUnion R) r := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  let u := ZFSet.sUnion R
  have huM : u ∈ M.carrier := TransitiveModel.sUnion_mem hRM
  have huFn : IsFunction u := by
    refine ⟨fun z hz => ?_, fun γ v₁ v₂ h1 h2 => ?_⟩
    · obtain ⟨r, hrR, hzr⟩ := ZFSet.mem_sUnion.mp hz
      exact ((mem_csIterP spec hα).mp (hRSub r hrR)).2.1.1 z hzr
    · obtain ⟨r₁, hr₁R, h1r⟩ := ZFSet.mem_sUnion.mp h1
      obtain ⟨r₂, hr₂R, h2r⟩ := ZFSet.mem_sUnion.mp h2
      exact hRCompat r₁ hr₁R r₂ hr₂R γ v₁ v₂ h1r h2r
  have huDomSub : dom u ⊆ α := fun γ hγ => by
    obtain ⟨v, hγv⟩ := mem_dom.mp hγ
    obtain ⟨r, hrR, hγvr⟩ := ZFSet.mem_sUnion.mp hγv
    exact ((mem_csIterP spec hα).mp (hRSub r hrR)).2.2.1 (mem_dom.mpr ⟨v, hγvr⟩)
  -- `dom u = ⋃ { dom r | r ∈ R }` is a countable union of countable sets.
  have huDomCnt : IsCountableIn M.carrier (dom u) := by
    have hDomMap : Definable2 M.carrier (fun r d => d = dom r) :=
      (Delta0Pred.isDom hTrans TransitiveModel.nonempty 0 1).toDefinable
    obtain ⟨D, hDM, hDMem⟩ := TransitiveModel.replacement_of_definable hDomMap hRM fun r hr =>
      ⟨dom r, ⟨dom_mem (hTrans hRM hr), rfl⟩, fun _ ⟨_, h⟩ => h⟩
    have hSurj : HasSurjectionIn M.carrier R D := by
      let f := ZFSet.sep (fun pr => ∃ r ∈ R, ∃ d ∈ D, pr = ZFSet.pair r d ∧ d = dom r)
        (ZFSet.prod R D)
      have hfM : f ∈ M.carrier := TransitiveModel.sep_mem_of_definable
        ((DefinablePred.bex_const hTrans hRM (DefinablePred.bex_const hTrans hDM
          ((Delta0Pred.isPair hTrans TransitiveModel.nonempty 1 0 2).toDefinable.and
            (Delta0Pred.isDom hTrans TransitiveModel.nonempty 1 0).toDefinable))).of_iff
          fun _ _ => by simp only [envCons_zero, envCons_succ])
        (TransitiveModel.prod_mem hRM hDM)
      refine ⟨f, hfM, ⟨ZFSet.sep_subset, fun r hr => ?_⟩, fun d hd => ?_⟩
      · have hdD : dom r ∈ D := (hDMem _).mpr ⟨dom_mem (hTrans hRM hr), r, hr, rfl⟩
        refine ⟨dom r, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hr, hdD⟩,
          r, hr, dom r, hdD, rfl, rfl⟩, fun d' hd' => ?_⟩
        obtain ⟨_, r', _, d'', _, hEq, hdom⟩ := ZFSet.mem_sep.mp hd'
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq; exact hdom
      · obtain ⟨_, r, hr, rfl⟩ := (hDMem d).mp hd
        exact ⟨r, hr, ZFSet.mem_sep.mpr
          ⟨ZFSet.pair_mem_prod.mpr ⟨hr, hd⟩, r, hr, dom r, hd, rfl, rfl⟩⟩
    have hDCnt : IsCountableIn M.carrier D :=
      isCountableIn_of_hasSurjectionIn hDM hRM hSurj hRCnt
    have hDomEq : dom u = ZFSet.sUnion D := by
      ext γ; rw [mem_dom, ZFSet.mem_sUnion]
      constructor
      · rintro ⟨v, hγv⟩
        obtain ⟨r, hrR, hγvr⟩ := ZFSet.mem_sUnion.mp hγv
        exact ⟨dom r, (hDMem _).mpr ⟨dom_mem (hTrans hRM hrR), r, hrR, rfl⟩, mem_dom.mpr ⟨v, hγvr⟩⟩
      · rintro ⟨d, hdD, hγd⟩
        obtain ⟨_, r, hrR, rfl⟩ := (hDMem d).mp hdD
        obtain ⟨v, hγvr⟩ := mem_dom.mp hγd
        exact ⟨v, ZFSet.mem_sUnion.mpr ⟨r, hrR, hγvr⟩⟩
    rw [hDomEq]
    exact isCountableIn_sUnion_of_isCountableIn hDM hDCnt fun d hd => by
      obtain ⟨_, r, hrR, rfl⟩ := (hDMem d).mp hd
      exact ((mem_csIterP spec hα).mp (hRSub r hrR)).2.2.2.1
  have huP : u ∈ (csIterPoset M spec hα).P := by
    refine (mem_csIterP spec hα).mpr ⟨huM, huFn, huDomSub, huDomCnt, fun γ hγα hγd => ?_⟩
    obtain ⟨v, hγv⟩ := mem_dom.mp hγd
    obtain ⟨r, hrR, hγvr⟩ := ZFSet.mem_sUnion.mp hγv
    have hrS := (mem_csIterP spec hα).mp (hRSub r hrR)
    have hγdr : γ ∈ dom r := mem_dom.mpr ⟨v, hγvr⟩
    have hApp : apply u γ = apply r γ :=
      (apply_eq_of_mem huFn hγv).trans (apply_eq_of_mem hrS.2.1 hγvr).symm
    rw [hRRestr r hrR γ hγdr, hApp]
    exact hrS.2.2.2.2 γ hγα hγdr
  refine ⟨huP, fun r hrR => (csIterPoset_le_iff spec hα).mpr ⟨huP, hRSub r hrR, fun γ hγ => ?_,
      fun γ hγα hγ => ?_⟩⟩
  · obtain ⟨v, hγvr⟩ := mem_dom.mp hγ
    exact mem_dom.mpr ⟨v, ZFSet.mem_sUnion.mpr ⟨r, hrR, hγvr⟩⟩
  · have hrS := (mem_csIterP spec hα).mp (hRSub r hrR)
    have hApp : apply u γ = apply r γ :=
      apply_eq_of_mem huFn (ZFSet.mem_sUnion.mpr ⟨r, hrR, pair_apply_mem hrS.2.1 hγ⟩)
    rw [hRRestr r hrR γ hγ, hApp]
    exact ((csIterPoset_le_iff spec hα).mp ((csIterPoset M spec hα).le_refl r (hRSub r hrR))).2.2.2
      γ hγα hγ

/-- `κ` is recovered directly from `csIterP M spec κ` as `{ β | ∃ p ∈ P_κ, β ∈ dom p }`. -/
theorem mem_kappa_iff_exists_mem_dom {M : CTM.{u}} {κ : ZFSet.{u}} (spec : CSIterSpec M κ)
    (β : ZFSet.{u}) :
    β ∈ κ ↔ ∃ p ∈ csIterP M spec κ, β ∈ dom p := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have hκIn : κ ∈ insert κ κ := ZFSet.mem_insert _ _
  constructor
  · intro hβκ
    have hβM : β ∈ M.carrier := hTrans spec.κ_mem hβκ
    have hOneMem : ForcesMem (csIterPoset M spec (ZFSet.mem_insert_of_mem κ hβκ)) ∅
        (csIterStageQ M spec hβκ).qOne (csIterStageQ M spec hβκ).qP := by
      rw [forcesMem_iff_forall_generic M _ (empty_mem_csIterP spec hβM)
        (csIterStageQ M spec hβκ).Q_one_mem (csIterStageQ M spec hβκ).Q_P_mem
        (csIterStageQ M spec hβκ).Q_one_name (csIterStageQ M spec hβκ).Q_P_name]
      intro G hG _
      rw [← (csIterStageQ M spec hβκ).eval_one hG, ← (csIterStageQ M spec hβκ).eval_P hG]
      exact ((csIterStageQ M spec hβκ).eval hG).one_mem_P
    let q1 := (csIterStageQ M spec hβκ).qOne
    let p : ZFSet.{u} := {ZFSet.pair β q1}
    have hpM : p ∈ M.carrier := TransitiveModel.singleton_mem
      (TransitiveModel.pair_mem hβM (csIterStageQ M spec hβκ).Q_one_mem)
    have hpFn : IsFunction p :=
      ⟨fun z hz => ⟨β, q1, ZFSet.mem_singleton.mp hz⟩,
       fun x y₁ y₂ h1 h2 =>
         (ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp h1)).2.trans
           (ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp h2)).2.symm⟩
    have hpDom : dom p = {β} := by
      ext x; rw [mem_dom, ZFSet.mem_singleton]
      exact ⟨fun ⟨v, h⟩ => (ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp h)).1,
        fun h => ⟨q1, ZFSet.mem_singleton.mpr (h ▸ rfl)⟩⟩
    have hpRestr : restrict p β = ∅ := by
      ext z; rw [mem_restrict]
      exact ⟨fun ⟨hz, δ, hδβ, v, hEq⟩ => by
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp ((ZFSet.mem_singleton.mp hz).symm.trans hEq)
        exact (ZFSet.mem_irrefl β hδβ).elim, fun h => (ZFSet.notMem_empty _ h).elim⟩
    have hpApp : apply p β = q1 := apply_eq_of_mem hpFn (ZFSet.mem_singleton.mpr rfl)
    have hpP : p ∈ csIterP M spec κ := by
      refine (mem_csIterP spec hκIn).mpr ⟨hpM, hpFn, fun γ hγ => (ZFSet.mem_singleton.mp
        (hpDom ▸ hγ)) ▸ hβκ, by rw [hpDom]; exact isCountableIn_singleton hβM, fun γ hγκ hγd => ?_⟩
      have hγEq : γ = β := ZFSet.mem_singleton.mp (hpDom ▸ hγd)
      subst γ
      rw [hpRestr, hpApp]; exact ⟨(csIterStageQ M spec hβκ).Q_one_mem_B, hOneMem⟩
    exact ⟨p, hpP, hpDom ▸ ZFSet.mem_singleton.mpr rfl⟩
  · rintro ⟨p, hpP, hβd⟩
    exact ((mem_csIterP spec hκIn).mp hpP).2.2.1 hβd

end CSIteration

end TopologyByExample.Forcing
