/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.CountablePowers
public import TopologyByExample.Forcing.Poset.CompleteEmbedding
public import TopologyByExample.Forcing.Proper.Basic

/-!
# The `κ`-chain condition

A poset has the `κ`-chain condition in a model if each of its antichains there is smaller than
`κ`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

section ChainConditions

/-- A forcing poset `poset` in `M` has the `κ`-chain condition (`κ`-cc) if every antichain `A ∈ M`
of `poset` has size `< κ` inside `M` (`∃ μ ∈ κ, HasInjectionIn M A μ`). -/
def HasKappaCC (M : Set ZFSet.{u}) [TransitiveModel M] (poset : ForcingPoset M)
    (κ : ZFSet.{u}) : Prop :=
  ∀ A ∈ M, poset.IsAntichain A → ∃ μ ∈ κ, HasInjectionIn M A μ

/-- For `κ = ℵ₂^M`, `HasKappaCC M poset (aleph2In M)` is equivalent to every antichain `A ∈ M`
having size `≤ ℵ₁^M` (`HasInjectionIn M A (aleph1In M)`). -/
theorem hasKappaCC_aleph2In_iff {M : Set ZFSet.{u}} [TransitiveModel M]
    (poset : ForcingPoset M) :
    HasKappaCC M poset (aleph2In M) ↔
      ∀ A ∈ M, poset.IsAntichain A → HasInjectionIn M A (aleph1In M) := by
  constructor
  · intro hcc A hAM hAnti
    obtain ⟨μ, hμ2, hAμ⟩ := hcc A hAM hAnti
    exact hasInjectionIn_trans hAM (TransitiveModel.trans aleph2In_mem hμ2) aleph1In_mem hAμ
      (hasInjectionIn_of_mem_cardSuccIn aleph1In_mem hμ2)
  · intro hcc A hAM hAnti
    exact ⟨aleph1In M, aleph1In_mem_aleph2In, hcc A hAM hAnti⟩

/-- `wfRecGraph step domSet` is a function with domain `domSet` and `apply = wfRec step`. -/
theorem wfRecGraph_props (step : ZFSet.{u} → ZFSet.{u} → ZFSet.{u}) (domSet : ZFSet.{u}) :
    IsFunction (wfRecGraph step domSet) ∧ dom (wfRecGraph step domSet) = domSet ∧
      ∀ x ∈ domSet, apply (wfRecGraph step domSet) x = wfRec step x := by
  have hFn : IsFunction (wfRecGraph step domSet) := by
    refine ⟨fun p hp => ?_, fun x y₁ y₂ h1 h2 => ?_⟩
    · obtain ⟨a, _, rfl⟩ := mem_wfRecGraph.mp hp; exact ⟨a, wfRec step a, rfl⟩
    · obtain ⟨a₁, _, hE1⟩ := mem_wfRecGraph.mp h1; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE1
      obtain ⟨a₂, _, hE2⟩ := mem_wfRecGraph.mp h2; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE2; rfl
  have hDom : dom (wfRecGraph step domSet) = domSet := ZFSet.ext fun x => by
    rw [mem_dom]; constructor
    · rintro ⟨y, hy⟩; obtain ⟨a, ha, hE⟩ := mem_wfRecGraph.mp hy
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE; exact ha
    · intro hx; exact ⟨wfRec step x, mem_wfRecGraph.mpr ⟨x, hx, rfl⟩⟩
  refine ⟨hFn, hDom, fun x hx => apply_eq_of_mem hFn (mem_wfRecGraph.mpr ⟨x, hx, rfl⟩)⟩

/-- If `κ ∈ M` is a cardinal, `A ∈ M`, and `¬ ∃ μ ∈ κ, HasInjectionIn M A μ`, then `κ` injects
into `A` inside `M`. -/
theorem hasInjectionIn_of_not_exists_lt_card {M : Set ZFSet.{u}} [TransitiveModel M]
    {κ A : ZFSet.{u}} (hκM : κ ∈ M) (hκCard : IsCardinalIn M κ) (hAM : A ∈ M)
    (hNo : ¬ ∃ μ ∈ κ, HasInjectionIn M A μ) :
    HasInjectionIn M κ A := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  obtain ⟨δ, hδM, hδOrd, e, heM, heFunc, heSurj⟩ := TransitiveModel.choice hAM
  -- Build a bijection between `A` and an ordinal `γ`, via the `e`-least preimage of each `a ∈ A`,
  -- OR even simpler: pick the `e`-least ordinal for each `a ∈ A` → injection `A ↪ δ`,
  -- then collapse the image to an ordinal `γ` (wait: use `cardIn M A`!).
  -- Directly: for each `x ∈ A`, map `x` to the least `ξ ∈ δ` with `(ξ, x) ∈ e`; wait, we want
  -- `κ ↪ A`! Well-order `A` by taking `S = { ξ ∈ δ | ∀ η ∈ ξ, e(η) ≠ e(ξ) }`; `e|_S` is a
  -- bijection `S ↔ A`, and `S ⊆ δ` has order type `γ ≥ κ`!
  -- Even faster: define `g : κ → A` by `wfRec` on `κ` picking the `e`-least `x ∈ A \ ran r`!
  let step (ξ r : ZFSet.{u}) : ZFSet.{u} :=
    ZFSet.sUnion (ZFSet.sep (fun x =>
      ∃ η ∈ δ, ZFSet.pair η x ∈ e ∧ x ∉ ran r ∧
        ∀ η' ∈ η, ∀ x' ∈ A, ZFSet.pair η' x' ∈ e → x' ∈ ran r) A)
  have hStepDef : Definable3 M (fun ξ r y => y = step ξ r) := by
    have hHitRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        -- `0=x, 1=r, 2=δ, 3=e, 4=A`
        ∃ η ∈ ρ 2, ZFSet.pair η (ρ 0) ∈ ρ 3 ∧ ¬ (ρ 0 ∈ ran (ρ 1)) ∧
          ∀ η' ∈ η, ∀ x' ∈ ρ 4, ZFSet.pair η' x' ∈ ρ 3 → x' ∈ ran (ρ 1)) :=
      PureDelta0.bex 2 ((PureDelta0.pair_mem 0 1 4).and
        ((PureDelta0.mem_ran 1 2).not.and
          (PureDelta0.ball 0 (PureDelta0.ball 6
            ((PureDelta0.pair_mem 1 0 6).imp (PureDelta0.mem_ran 0 4))))))
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        -- `0=ξ, 1=r, 2=y, 3=δ, 4=e, 5=A`
        (∀ z ∈ ρ 2, ∃ x ∈ ρ 5, (∃ η ∈ ρ 3, ZFSet.pair η x ∈ ρ 4 ∧ ¬ (x ∈ ran (ρ 1)) ∧
          ∀ η' ∈ η, ∀ x' ∈ ρ 5, ZFSet.pair η' x' ∈ ρ 4 → x' ∈ ran (ρ 1)) ∧ z ∈ x) ∧
        (∀ x ∈ ρ 5, (∃ η ∈ ρ 3, ZFSet.pair η x ∈ ρ 4 ∧ ¬ (x ∈ ran (ρ 1)) ∧
          ∀ η' ∈ η, ∀ x' ∈ ρ 5, ZFSet.pair η' x' ∈ ρ 4 → x' ∈ ran (ρ 1)) → x ⊆ ρ 2)) :=
      (PureDelta0.ball 2 (PureDelta0.bex 6
        ((hHitRaw.reindex (fun | 0 => 0 | 1 => 3 | 2 => 5 | 3 => 6 | _ => 7)).and
          (PureDelta0.mem 1 0)))).and
      (PureDelta0.ball 5
        ((hHitRaw.reindex (fun | 0 => 0 | 1 => 2 | 2 => 4 | 3 => 5 | _ => 6)).imp
          (PureDelta0.subset 0 3)))
    have hD3 := hRaw.toDefinable3 (M := M) [δ, e, A] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl <;> assumption)
    refine hD3.of_iff fun ρ _ => ?_
    simp only [step, envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
      List.getD_cons_succ]
    constructor
    · rintro ⟨h1, h2⟩
      ext z; rw [ZFSet.mem_sUnion]; constructor
      · intro hz; obtain ⟨x, hxA, hHit, hzx⟩ := h1 z hz
        exact ⟨x, ZFSet.mem_sep.mpr ⟨hxA, hHit⟩, hzx⟩
      · rintro ⟨x, hxS, hzx⟩; obtain ⟨hxA, hHit⟩ := ZFSet.mem_sep.mp hxS
        exact h2 x hxA hHit hzx
    · intro hEq; rw [hEq]; constructor
      · intro z hz; obtain ⟨x, hxS, hzx⟩ := ZFSet.mem_sUnion.mp hz
        obtain ⟨hxA, hHit⟩ := ZFSet.mem_sep.mp hxS; exact ⟨x, hxA, hHit, hzx⟩
      · intro x hxA hHit z hzx
        exact ZFSet.mem_sUnion.mpr ⟨x, ZFSet.mem_sep.mpr ⟨hxA, hHit⟩, hzx⟩
  have hStepMem : ∀ ξ ∈ M, ∀ r ∈ M, step ξ r ∈ M := fun ξ _ r hrM => by
    have hHitRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ η ∈ ρ 1, ZFSet.pair η (ρ 0) ∈ ρ 2 ∧ ¬ (ρ 0 ∈ ran (ρ 3)) ∧
          ∀ η' ∈ η, ∀ x' ∈ ρ 4, ZFSet.pair η' x' ∈ ρ 2 → x' ∈ ran (ρ 3)) :=
      PureDelta0.bex 1 ((PureDelta0.pair_mem 0 1 3).and
        ((PureDelta0.mem_ran 1 4).not.and
          (PureDelta0.ball 0 (PureDelta0.ball 6
            ((PureDelta0.pair_mem 1 0 5).imp (PureDelta0.mem_ran 0 6))))))
    have hD1 := hHitRaw.toDefinable1 (M := M) [δ, e, r, A] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sUnion_mem (TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      hAM)
  let G := wfRecGraph step κ
  have hGM : G ∈ M := wfRecGraph_mem hStepMem hStepDef hκM
  obtain ⟨hGFn, hGDom, hGApp⟩ := wfRecGraph_props step κ
  have hGood : ∀ ξ ∈ κ, wfRec step ξ ∈ A ∧
      ∀ η ∈ ξ, wfRec step η ≠ wfRec step ξ := by
    intro ξ
    induction hrk : ξ.rank using WellFoundedLT.induction generalizing ξ with
    | ind rk ih =>
      intro hξκ
      have hξM := hTrans hκM hξκ
      let r := wfRecGraph step ξ
      have hrM : r ∈ M := wfRecGraph_mem hStepMem hStepDef hξM
      have hRanInj : HasInjectionIn M (ran r) ξ := by
        have hRanM := ran_mem hrM
        obtain ⟨hrFn, hrDom, _⟩ := wfRecGraph_props step ξ
        have hSurj : ZFSet.IsFunc ξ (ran r) r ∧ ∀ y ∈ ran r, ∃ a ∈ ξ, ZFSet.pair a y ∈ r := by
          refine ⟨⟨fun p hp => ?_, fun α hα => ?_⟩, fun y hy => ?_⟩
          · obtain ⟨α, y, rfl⟩ := hrFn.1 p hp
            exact ZFSet.pair_mem_prod.mpr ⟨hrDom ▸ mem_dom.mpr ⟨y, hp⟩, mem_ran.mpr ⟨α, hp⟩⟩
          · obtain ⟨y, hy⟩ := mem_dom.mp (hrDom.symm ▸ hα)
            exact ⟨y, hy, fun y' hy' => hrFn.2 α y' y hy' hy⟩
          · obtain ⟨α, hαy⟩ := mem_ran.mp hy
            exact ⟨α, hrDom ▸ mem_dom.mpr ⟨y, hαy⟩, hαy⟩
        exact hasInjectionIn_of_hasSurjectionIn hRanM hξM ⟨r, hrM, hSurj.1, hSurj.2⟩
      have hNotSub : ¬ A ⊆ ran r := fun hSub =>
        hNo ⟨ξ, hξκ, hasInjectionIn_trans hAM (ran_mem hrM) hξM
          (hasInjectionIn_of_subset hAM hSub) hRanInj⟩
      have hEx : ∃ x ∈ A, x ∉ ran r := by
        by_contra hAll; push Not at hAll; exact hNotSub hAll
      let S : Set Ordinal.{u} :=
        { α | ∃ η ∈ δ, α = η.rank ∧ ∃ x ∈ A, ZFSet.pair η x ∈ e ∧ x ∉ ran r }
      have hSne : S.Nonempty := by
        obtain ⟨x, hxA, hxnr⟩ := hEx
        obtain ⟨η, hηδ, hηx⟩ := heSurj x hxA
        exact ⟨η.rank, η, hηδ, rfl, x, hxA, hηx, hxnr⟩
      obtain ⟨η₀, hη₀δ, hη₀r, x₀, hx₀A, hη₀x₀, hx₀nr⟩ :=
        WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S hSne
      have hMin : ∀ η' ∈ η₀, ∀ x' ∈ A, ZFSet.pair η' x' ∈ e → x' ∈ ran r := by
        intro η' hη' x' hx'A hη'x'
        by_contra hx'nr
        exact WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) S
          ⟨η', hδOrd.isTransitive _ hη₀δ hη', rfl, x', hx'A, hη'x', hx'nr⟩
          (hη₀r ▸ ZFSet.rank_lt_of_mem hη')
      have hSepEq : ZFSet.sep (fun x =>
          ∃ η ∈ δ, ZFSet.pair η x ∈ e ∧ x ∉ ran r ∧
            ∀ η' ∈ η, ∀ x' ∈ A, ZFSet.pair η' x' ∈ e → x' ∈ ran r) A = {x₀} := by
        ext x; rw [ZFSet.mem_sep, ZFSet.mem_singleton]
        constructor
        · rintro ⟨hxA, η, hηδ, hηx, hxnr, hMin'⟩
          have hηEq : η = η₀ := by
            rcases ZFSet.IsOrdinal.mem_trichotomous (hδOrd.mem hηδ) (hδOrd.mem hη₀δ) with h | h | h
            · exact (hxnr (hMin η h x hxA hηx)).elim
            · exact h
            · exact (hx₀nr (hMin' η₀ h x₀ hx₀A hη₀x₀)).elim
          exact (isFunction_of_isFunc heFunc).2 η₀ x x₀ (hηEq ▸ hηx) hη₀x₀
        · rintro rfl; exact ⟨hx₀A, η₀, hη₀δ, hη₀x₀, hx₀nr, hMin⟩
      have hVal : wfRec step ξ = x₀ := by
        rw [wfRec_eq]; dsimp only [step]; rw [hSepEq, ZFSet.sUnion_singleton]
      rw [hVal]
      refine ⟨hx₀A, fun η hηξ hEq => hx₀nr ?_⟩
      exact mem_ran.mpr ⟨η, mem_wfRecGraph.mpr ⟨η, hηξ, hEq ▸ rfl⟩⟩
  refine ⟨G, hGM, ⟨fun p hp => ?_, fun ξ hξ => ?_⟩, fun ξ₁ hξ₁ ξ₂ hξ₂ y _ h1 h2 => ?_⟩
  · obtain ⟨ξ, y, rfl⟩ := hGFn.1 p hp
    have hξκ : ξ ∈ κ := hGDom ▸ mem_dom.mpr ⟨y, hp⟩
    have hyEq : y = wfRec step ξ := (apply_eq_of_mem hGFn hp).symm.trans (hGApp ξ hξκ)
    exact ZFSet.pair_mem_prod.mpr ⟨hξκ, hyEq ▸ (hGood ξ hξκ).1⟩
  · exact ⟨wfRec step ξ, mem_wfRecGraph.mpr ⟨ξ, hξ, rfl⟩,
      fun y hy => hGFn.2 ξ y (wfRec step ξ) hy (mem_wfRecGraph.mpr ⟨ξ, hξ, rfl⟩)⟩
  · have hEq1 : y = wfRec step ξ₁ := (apply_eq_of_mem hGFn h1).symm.trans (hGApp ξ₁ hξ₁)
    have hEq2 : y = wfRec step ξ₂ := (apply_eq_of_mem hGFn h2).symm.trans (hGApp ξ₂ hξ₂)
    rcases ZFSet.IsOrdinal.mem_trichotomous (hκCard.1.mem hξ₁) (hκCard.1.mem hξ₂) with h | h | h
    · exact ((hGood ξ₂ hξ₂).2 ξ₁ h (hEq1.symm.trans hEq2)).elim
    · exact h
    · exact ((hGood ξ₁ hξ₁).2 ξ₂ h (hEq2.symm.trans hEq1)).elim

end ChainConditions

end TopologyByExample.Forcing
