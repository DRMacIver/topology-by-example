/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.Continuum
public import TopologyByExample.Forcing.Cardinals.FiniteSubsets
public import TopologyByExample.Forcing.Cardinals.TowerLength
public import TopologyByExample.Forcing.Cohen.BoundingNumber
public import TopologyByExample.Forcing.Cohen.Precaliber
public import TopologyByExample.Forcing.Cohen.Profiles
public import TopologyByExample.Forcing.Logic.CountableModels
public import TopologyByExample.Forcing.MartinAxiom.ClubGuessing
public import TopologyByExample.Forcing.MartinAxiom.LadderChain
public import TopologyByExample.Forcing.MartinAxiom.LadderPoset
public import TopologyByExample.Forcing.NSVTower.Conditions
public import TopologyByExample.Forcing.Preservation.PowerBounds

/-!
# The product of the posets of a tower

Let `M₀ ⊆ M₁` be transitive models with the same `ω₁`, let `B` be a tower in `M₀` and let `c ⊆ ω` be
a set in `M₁`. We define in `M₁` the finite support product of countably many copies of the poset of
each club of `M₀` for the sets `B(α) ∩ c`. Let `H` be generic for it over `M₁`. For each club of
`M₀` there is in `M₁[H]` a sequence of sets `X(n) ⊆ ω` such that every condition `(F₀, F₁)` of the
poset of the club has an `n` for which `X(n)` contains the basic sets of the triples in `F₀` and is
disjoint from those of the triples in `F₁`.

This file was written by Gemini (Google's AI model) and refactored by
Antigravity (Google's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

section

/-- Underlying condition set of the finite-support NSV product `ℚ` in `M₁`: raw ground-model
finite partial functions `q ∈ nsvProdRaw M₀` whose bad set `nsvBadSet B q` is disjoint from `c`. -/
def nsvProdP (M₀ : Set ZFSet.{u}) [TransitiveModel M₀] (B c : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun q => ∀ n ∈ nsvBadSet B q, n ∉ c) (nsvProdRaw M₀)

theorem mem_nsvProdP {M₀ : Set ZFSet.{u}} [TransitiveModel M₀] {B c q : ZFSet.{u}} :
    q ∈ nsvProdP M₀ B c ↔ q ∈ nsvProdRaw M₀ ∧ ∀ n ∈ nsvBadSet B q, n ∉ c :=
  ZFSet.mem_sep

theorem nsvProdP_mem {M₀ M₁ : Set ZFSet.{u}} [TransitiveModel M₀] [TransitiveModel M₁]
    (hSub : M₀ ⊆ M₁) {B c : ZFSet.{u}} (hBM : B ∈ M₀) (hcM : c ∈ M₁) :
    nsvProdP M₀ B c ∈ M₁ := by
  obtain ⟨hBMMap, _, hBadEq⟩ := nsvBadMap_mem_and_isFunc (M := M₀) hBM
  have hRawM : nsvProdRaw M₀ ∈ M₁ := hSub nsvProdRaw_mem
  have hMapM : nsvBadMap M₀ B ∈ M₁ := hSub hBMMap
  have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∀ S ∈ ran (ρ 1), ZFSet.pair (ρ 0) S ∈ ρ 1 → ∀ n ∈ S, n ∉ ρ 2) :=
    PureDelta0.ball_ran 1 ((PureDelta0.pair_mem 1 0 2).imp
      (PureDelta0.ball 0 (PureDelta0.mem 0 4).not))
  have hD1 := hRaw.toDefinable1 (M := M₁) [nsvBadMap M₀ B, c] (fun z hz => by
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
    rcases hz with rfl | rfl <;> assumption)
  have hSep : ZFSet.sep (fun q => ∀ S ∈ ran (nsvBadMap M₀ B),
      ZFSet.pair q S ∈ nsvBadMap M₀ B → ∀ n ∈ S, n ∉ c) (nsvProdRaw M₀) = nsvProdP M₀ B c := by
    ext q; simp only [nsvProdP, ZFSet.mem_sep]
    refine and_congr_right fun hq => ?_
    obtain ⟨_, hFunc, _⟩ := nsvBadMap_mem_and_isFunc (M := M₀) hBM
    constructor
    · intro h n hn
      have hp : ZFSet.pair q (apply (nsvBadMap M₀ B) q) ∈ nsvBadMap M₀ B :=
        pair_apply_mem (isFunction_of_isFunc hFunc) ((dom_eq_of_isFunc hFunc).symm ▸ hq)
      exact h _ (mem_ran.mpr ⟨q, hp⟩) hp n (hBadEq q hq ▸ hn)
    · intro h S _ hqS n hnS
      have hSEq : S = nsvBadSet B q :=
        (apply_eq_of_mem (isFunction_of_isFunc hFunc) hqS).symm.trans (hBadEq q hq)
      exact h n (hSEq ▸ hnS)
  rw [← hSep]
  exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
    hRawM

/-- Coordinatewise reverse-inclusion ordering on `nsvProdP M₀ B c`. -/
def nsvProdLe (M₀ : Set ZFSet.{u}) [TransitiveModel M₀] (B c : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun pr => ∃ q' ∈ nsvProdP M₀ B c, ∃ q ∈ nsvProdP M₀ B c, pr = ZFSet.pair q' q ∧
      ∀ i F₀ F₁, ZFSet.pair i (ZFSet.pair F₀ F₁) ∈ q →
        ∃ G₀ G₁, ZFSet.pair i (ZFSet.pair G₀ G₁) ∈ q' ∧ F₀ ⊆ G₀ ∧ F₁ ⊆ G₁)
    (ZFSet.prod (nsvProdP M₀ B c) (nsvProdP M₀ B c))

theorem mem_nsvProdLe {M₀ : Set ZFSet.{u}} [TransitiveModel M₀] {B c q' q : ZFSet.{u}} :
    ZFSet.pair q' q ∈ nsvProdLe M₀ B c ↔
      q' ∈ nsvProdP M₀ B c ∧ q ∈ nsvProdP M₀ B c ∧
      ∀ i F₀ F₁, ZFSet.pair i (ZFSet.pair F₀ F₁) ∈ q →
        ∃ G₀ G₁, ZFSet.pair i (ZFSet.pair G₀ G₁) ∈ q' ∧ F₀ ⊆ G₀ ∧ F₁ ⊆ G₁ := by
  unfold nsvProdLe
  rw [ZFSet.mem_sep, ZFSet.pair_mem_prod]
  constructor
  · rintro ⟨⟨hq', hq⟩, q'₁, _, q₁, _, hp, hExt⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    exact ⟨hq', hq, hExt⟩
  · rintro ⟨hq', hq, hExt⟩
    exact ⟨⟨hq', hq⟩, q', hq', q, hq, rfl, hExt⟩

theorem nsvProdLe_mem {M₀ M₁ : Set ZFSet.{u}} [TransitiveModel M₀] [TransitiveModel M₁]
    (hSub : M₀ ⊆ M₁) {B c : ZFSet.{u}} (hBM : B ∈ M₀) (hcM : c ∈ M₁) :
    nsvProdLe M₀ B c ∈ M₁ := by
  have hPM : nsvProdP M₀ B c ∈ M₁ := nsvProdP_mem hSub hBM hcM
  -- Outer env: `0=pr, 1=P`.
  -- `∃ q' ∈ P, ∃ q ∈ P, pr = (q', q) ∧ ∀ p ∈ q, ∃ i v, p=(i,v) ∧ ∃ F₀ F₁, v=(F₀,F₁) ∧
  --  ∃ p' ∈ q', ∃ i' v', p'=(i',v') ∧ i = i' ∧ ∃ G₀ G₁, v'=(G₀,G₁) ∧ F₀ ⊆ G₀ ∧ F₁ ⊆ G₁`
  -- After `G₀, G₁`: `0=G₁, 1=G₀, ..., 9=p, 10=q, 11=q', 12=pr, 13=P`.
  have hRaw : PureDelta0 _ :=
    PureDelta0.bex 1 (PureDelta0.bex 2 ((PureDelta0.isPair 1 0 2).and
      (PureDelta0.ball 0 (PureDelta0.bex_pair 0 (PureDelta0.bex_pair 0
        (PureDelta0.bex 6 (PureDelta0.bex_pair 0 ((PureDelta0.eq 6 1).and
          (PureDelta0.bex_pair 0
            ((PureDelta0.ball 6 (PureDelta0.mem 0 2)).and
             (PureDelta0.ball 5 (PureDelta0.mem 0 1))))))))))))
  have hD1 := hRaw.toDefinable1 (M := M₁) [nsvProdP M₀ B c] (fun z hz => by
    simp only [List.mem_singleton] at hz; exact hz ▸ hPM)
  exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero]
    refine exists_congr fun q' => and_congr_right fun hq' => exists_congr fun q =>
      and_congr_right fun hq => and_congr_right fun _ => ?_
    have hqS := ((mem_finPartialFunsIn (M := M₀) nsvProdIdx_mem nsvAllConds_mem).mp
      (mem_nsvProdRaw.mp (mem_nsvProdP.mp hq).1).1).2.1
    constructor
    · intro h i F₀ F₁ hp
      obtain ⟨_, _, hpEq, _, _, hvEq, p', hp', i', v', rfl, rfl, G₀, G₁, rfl, h0, h1⟩ := h _ hp
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpEq
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hvEq
      exact ⟨G₀, G₁, hp', h0, h1⟩
    · intro h p hp
      obtain ⟨i, _, v, hv, rfl⟩ := ZFSet.mem_prod.mp (hqS hp)
      obtain ⟨F₀, _, F₁, _, rfl⟩ := ZFSet.mem_prod.mp hv
      obtain ⟨G₀, G₁, hp', h0, h1⟩ := h i F₀ F₁ hp
      exact ⟨i, _, rfl, F₀, F₁, rfl, _, hp', i, _, rfl, rfl, G₀, G₁, rfl, h0, h1⟩)
    (TransitiveModel.prod_mem hPM hPM)

/-- The finite-support NSV product forcing poset `ℚ` inside `M₁`. -/
def nsvProdPoset (M₀ M₁ : Set ZFSet.{u}) [TransitiveModel M₀] [TransitiveModel M₁]
    (hSub : M₀ ⊆ M₁) {B c : ZFSet.{u}} (hBM : B ∈ M₀) (hcM : c ∈ M₁) : ForcingPoset M₁ where
  P := nsvProdP M₀ B c
  le := nsvProdLe M₀ B c
  one := ∅
  P_mem := nsvProdP_mem hSub hBM hcM
  le_mem := nsvProdLe_mem hSub hBM hcM
  le_subset := ZFSet.sep_subset
  one_mem := TransitiveModel.empty_mem M₁
  one_mem_P := mem_nsvProdP.mpr ⟨mem_nsvProdRaw.mpr ⟨(mem_finPartialFunsIn nsvProdIdx_mem
      nsvAllConds_mem).mpr ⟨TransitiveModel.empty_mem M₀, ZFSet.empty_subset _,
        ⟨fun _ h => (ZFSet.notMem_empty _ h).elim,
          fun _ _ _ h => (ZFSet.notMem_empty _ h).elim⟩,
        by rw [show dom (∅ : ZFSet.{u}) = ∅ from ZFSet.ext fun x => by simp [mem_dom]]
           exact isFiniteIn_empty⟩,
      fun _ _ _ _ _ _ _ h => (ZFSet.notMem_empty _ h).elim⟩,
    fun _ hn => by
      obtain ⟨_, _, _, _, h, _⟩ := ZFSet.mem_sep.mp hn
      exact (ZFSet.notMem_empty _ h).elim⟩
  le_refl := fun q hq => mem_nsvProdLe.mpr ⟨hq, hq, fun _ F₀ F₁ hp =>
    ⟨F₀, F₁, hp, fun _ h => h, fun _ h => h⟩⟩
  le_trans := fun p q r hpq hqr => by
    obtain ⟨hp, hq, h1⟩ := mem_nsvProdLe.mp hpq
    obtain ⟨_, hr, h2⟩ := mem_nsvProdLe.mp hqr
    refine mem_nsvProdLe.mpr ⟨hp, hr, fun i F₀ F₁ h => ?_⟩
    obtain ⟨G₀, G₁, hqG, hF0, hF1⟩ := h2 i F₀ F₁ h
    obtain ⟨H₀, H₁, hpH, hG0, hG1⟩ := h1 i G₀ G₁ hqG
    exact ⟨H₀, H₁, hpH, fun _ hx => hG0 (hF0 hx), fun _ hx => hG1 (hF1 hx)⟩
  le_one := fun q hq => mem_nsvProdLe.mpr ⟨hq, mem_nsvProdP.mpr ⟨mem_nsvProdRaw.mpr
      ⟨(mem_finPartialFunsIn nsvProdIdx_mem nsvAllConds_mem).mpr
        ⟨TransitiveModel.empty_mem M₀, ZFSet.empty_subset _,
          ⟨fun _ h => (ZFSet.notMem_empty _ h).elim,
            fun _ _ _ h => (ZFSet.notMem_empty _ h).elim⟩,
          by rw [show dom (∅ : ZFSet.{u}) = ∅ from ZFSet.ext fun x => by simp [mem_dom]]
             exact isFiniteIn_empty⟩,
        fun _ _ _ _ _ _ _ h => (ZFSet.notMem_empty _ h).elim⟩,
      fun _ hn => by
        obtain ⟨_, _, _, _, h, _⟩ := ZFSet.mem_sep.mp hn
        exact (ZFSet.notMem_empty _ h).elim⟩,
    fun _ _ _ h => (ZFSet.notMem_empty _ h).elim⟩

/-- Coordinatewise union of two raw conditions `q₁, q₂ ∈ nsvProdRaw M₀`. -/
private def nsvProdJoin (M₀ : Set ZFSet.{u}) [TransitiveModel M₀] (q₁ q₂ : ZFSet.{u}) :
    ZFSet.{u} :=
  ZFSet.sep (fun pr => ∃ i ∈ dom q₁ ∪ dom q₂,
      (i ∉ dom q₂ ∧ pr ∈ q₁ ∧ ∃ v, pr = ZFSet.pair i v) ∨
      (i ∉ dom q₁ ∧ pr ∈ q₂ ∧ ∃ v, pr = ZFSet.pair i v) ∨
      (∃ F₀ F₁ G₀ G₁, ZFSet.pair i (ZFSet.pair F₀ F₁) ∈ q₁ ∧
        ZFSet.pair i (ZFSet.pair G₀ G₁) ∈ q₂ ∧
        pr = ZFSet.pair i (ZFSet.pair (F₀ ∪ G₀) (F₁ ∪ G₁))))
    (ZFSet.prod (dom q₁ ∪ dom q₂) (nsvAllConds M₀))

private theorem nsvProdJoin_mem_raw {M₀ : Set ZFSet.{u}} [TransitiveModel M₀]
    {q₁ q₂ : ZFSet.{u}} (hq₁ : q₁ ∈ nsvProdRaw M₀) (hq₂ : q₂ ∈ nsvProdRaw M₀) :
    nsvProdJoin M₀ q₁ q₂ ∈ nsvProdRaw M₀ ∧
    (∀ i F₀ F₁, ZFSet.pair i (ZFSet.pair F₀ F₁) ∈ q₁ →
      ∃ H₀ H₁, ZFSet.pair i (ZFSet.pair H₀ H₁) ∈ nsvProdJoin M₀ q₁ q₂ ∧ F₀ ⊆ H₀ ∧ F₁ ⊆ H₁) ∧
    (∀ i G₀ G₁, ZFSet.pair i (ZFSet.pair G₀ G₁) ∈ q₂ →
      ∃ H₀ H₁, ZFSet.pair i (ZFSet.pair H₀ H₁) ∈ nsvProdJoin M₀ q₁ q₂ ∧ G₀ ⊆ H₀ ∧ G₁ ⊆ H₁) ∧
    ∀ B n, n ∈ nsvBadSet B (nsvProdJoin M₀ q₁ q₂) →
      n ∈ nsvBadSet B q₁ ∨ n ∈ nsvBadSet B q₂ ∨ n ∈ nsvCrossBad B q₁ q₂ := by
  have h1 := mem_nsvProdRaw.mp hq₁
  have h2 := mem_nsvProdRaw.mp hq₂
  obtain ⟨hq₁M, hq₁S, hq₁Fn, hq₁Fin⟩ :=
    (mem_finPartialFunsIn nsvProdIdx_mem nsvAllConds_mem).mp h1.1
  obtain ⟨hq₂M, hq₂S, hq₂Fn, hq₂Fin⟩ :=
    (mem_finPartialFunsIn nsvProdIdx_mem nsvAllConds_mem).mp h2.1
  have hDM : dom q₁ ∪ dom q₂ ∈ M₀ := TransitiveModel.union_mem (dom_mem hq₁M) (dom_mem hq₂M)
  -- `nsvProdJoin M₀ q₁ q₂ ∈ M₀` via `PureDelta0` over `(dom q₁ ∪ dom q₂) × nsvAllConds M₀`.
  have hJoinM : nsvProdJoin M₀ q₁ q₂ ∈ M₀ := by
    -- Helper: `ρ u = ρ a ∪ ρ b` via `PureDelta0`.
    have hIsUnion (a b u : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ρ u = ρ a ∪ ρ b) :=
      ((PureDelta0.ball u ((PureDelta0.mem 0 (a + 1)).or (PureDelta0.mem 0 (b + 1)))).and
        ((PureDelta0.ball a (PureDelta0.mem 0 (u + 1))).and
         (PureDelta0.ball b (PureDelta0.mem 0 (u + 1))))).of_iff fun ρ => by
        simp only [envCons_zero, envCons_succ]
        constructor
        · rintro ⟨hL, hA, hB⟩; ext x; rw [ZFSet.mem_union]
          exact ⟨hL x, fun hx => hx.elim (hA x) (hB x)⟩
        · intro h; rw [h]
          exact ⟨fun x hx => ZFSet.mem_union.mp hx,
            fun x hx => ZFSet.mem_union.mpr (Or.inl hx),
            fun x hx => ZFSet.mem_union.mpr (Or.inr hx)⟩
    -- Env: `0=pr, 1=dom q₁ ∪ dom q₂, 2=q₁, 3=q₂, 4=dom q₁, 5=dom q₂`.
    -- `∃ i ∈ ρ 1, ∃ i' v, pr = (i', v) ∧ i' = i ∧ (...)`
    have hRaw : PureDelta0 _ :=
      PureDelta0.bex 1 (PureDelta0.bex_pair 1 ((PureDelta0.eq 1 2).and
        (((PureDelta0.mem 2 8).not.and (PureDelta0.mem 3 5)).or
         (((PureDelta0.mem 2 7).not.and (PureDelta0.mem 3 6)).or
          (PureDelta0.bex_pair 0 (PureDelta0.bex 7 (PureDelta0.bex_pair 0
            ((PureDelta0.eq 1 6).and (PureDelta0.bex_pair 0
              (PureDelta0.bex 13 (PureDelta0.bex_pair 0
                ((PureDelta0.eq 1 11).and (PureDelta0.bex_pair 0
                  ((hIsUnion 6 1 11).and (hIsUnion 5 0 10)))))))))))))))
    have hD1 := hRaw.toDefinable1 (M := M₀)
      [dom q₁ ∪ dom q₂, q₁, q₂, dom q₁, dom q₂] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl
        · exact hDM
        · exact hq₁M
        · exact hq₂M
        · exact dom_mem hq₁M
        · exact dom_mem hq₂M)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
      refine exists_congr fun i => and_congr_right fun _ => ⟨?_, ?_⟩
      · rintro ⟨i', v, hpr, rfl, h1 | h2 | h3⟩
        · exact Or.inl ⟨h1.1, h1.2, v, hpr⟩
        · exact Or.inr (Or.inl ⟨h2.1, h2.2, v, hpr⟩)
        · rcases h3 with ⟨H₀, H₁, hv, p₁, hp₁, i₁, v₁, hp₁Eq, rfl, F₀, F₁, rfl,
            p₂, hp₂, i₂, v₂, hp₂Eq, rfl, G₀, G₁, rfl, hH₀, hH₁⟩
          exact Or.inr (Or.inr ⟨F₀, F₁, G₀, G₁, hp₁Eq ▸ hp₁, hp₂Eq ▸ hp₂,
            by rw [hpr, hv, hH₀, hH₁]⟩)
      · rintro (⟨hni, hp, v, hpr⟩ | ⟨hni, hp, v, hpr⟩ | ⟨F₀, F₁, G₀, G₁, hp₁, hp₂, hpr⟩)
        · exact ⟨i, v, hpr, rfl, Or.inl ⟨hni, hp⟩⟩
        · exact ⟨i, v, hpr, rfl, Or.inr (Or.inl ⟨hni, hp⟩)⟩
        · exact ⟨i, ZFSet.pair (F₀ ∪ G₀) (F₁ ∪ G₁), hpr, rfl, Or.inr (Or.inr
            ⟨F₀ ∪ G₀, F₁ ∪ G₁, rfl, _, hp₁, i, _, rfl, rfl, F₀, F₁, rfl,
              _, hp₂, i, _, rfl, rfl, G₀, G₁, rfl, rfl, rfl⟩)⟩)
      (TransitiveModel.prod_mem hDM nsvAllConds_mem)
  have hJoinSub : nsvProdJoin M₀ q₁ q₂ ⊆ ZFSet.prod (nsvProdIdx M₀) (nsvAllConds M₀) := by
    intro p hp
    obtain ⟨hP, _⟩ := ZFSet.mem_sep.mp hp
    obtain ⟨i, hi, v, hv, rfl⟩ := ZFSet.mem_prod.mp hP
    refine ZFSet.pair_mem_prod.mpr ⟨?_, hv⟩
    rcases ZFSet.mem_union.mp hi with hi1 | hi2
    · obtain ⟨w, h⟩ := mem_dom.mp hi1; exact (ZFSet.pair_mem_prod.mp (hq₁S h)).1
    · obtain ⟨w, h⟩ := mem_dom.mp hi2; exact (ZFSet.pair_mem_prod.mp (hq₂S h)).1
  have hJoinFn : IsFunction (nsvProdJoin M₀ q₁ q₂) := by
    refine ⟨fun p hp => let ⟨i, _, v, _, h⟩ := ZFSet.mem_prod.mp (hJoinSub hp); ⟨i, v, h⟩,
      fun i v₁ v₂ h1p h2p => ?_⟩
    obtain ⟨_, i₁, _, hC1⟩ := ZFSet.mem_sep.mp h1p
    obtain ⟨_, i₂, _, hC2⟩ := ZFSet.mem_sep.mp h2p
    have hi1 : i₁ = i := by
      rcases hC1 with ⟨_, _, _, hp⟩ | ⟨_, _, _, hp⟩ | ⟨_, _, _, _, _, _, hp⟩ <;>
        exact (ZFSet.pair_inj.mp hp).1.symm
    have hi2 : i₂ = i := by
      rcases hC2 with ⟨_, _, _, hp⟩ | ⟨_, _, _, hp⟩ | ⟨_, _, _, _, _, _, hp⟩ <;>
        exact (ZFSet.pair_inj.mp hp).1.symm
    rw [hi1] at hC1; rw [hi2] at hC2
    rcases hC1 with ⟨hni2, hp1, _, _⟩ | ⟨hni1, hp1, _, _⟩ | ⟨F₀, F₁, G₀, G₁, hp11, hp12, hp1Eq⟩
    · rcases hC2 with ⟨_, hp2, _, _⟩ | ⟨hni1, _, _, _⟩ | ⟨_, _, _, _, _, hp22, _⟩
      · exact hq₁Fn.2 i v₁ v₂ hp1 hp2
      · exact (hni1 (mem_dom.mpr ⟨v₁, hp1⟩)).elim
      · exact (hni2 (mem_dom.mpr ⟨_, hp22⟩)).elim
    · rcases hC2 with ⟨hni2, _, _, _⟩ | ⟨_, hp2, _, _⟩ | ⟨_, _, _, _, hp21, _, _⟩
      · exact (hni2 (mem_dom.mpr ⟨v₁, hp1⟩)).elim
      · exact hq₂Fn.2 i v₁ v₂ hp1 hp2
      · exact (hni1 (mem_dom.mpr ⟨_, hp21⟩)).elim
    · rcases hC2 with ⟨hni2, _, _, _⟩ | ⟨hni1, _, _, _⟩ | ⟨F₀', F₁', G₀', G₁', hp21, hp22, hp2Eq⟩
      · exact (hni2 (mem_dom.mpr ⟨_, hp12⟩)).elim
      · exact (hni1 (mem_dom.mpr ⟨_, hp11⟩)).elim
      · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hq₁Fn.2 i _ _ hp11 hp21)
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hq₂Fn.2 i _ _ hp12 hp22)
        exact (ZFSet.pair_inj.mp hp1Eq).2.trans (ZFSet.pair_inj.mp hp2Eq).2.symm
  have hJoinDomSub : dom (nsvProdJoin M₀ q₁ q₂) ⊆ dom q₁ ∪ dom q₂ := fun i hi => by
    obtain ⟨v, hv⟩ := mem_dom.mp hi
    exact (ZFSet.pair_mem_prod.mp (ZFSet.mem_sep.mp hv).1).1
  have hJoinRaw : nsvProdJoin M₀ q₁ q₂ ∈ nsvProdRaw M₀ := by
    refine mem_nsvProdRaw.mpr ⟨(mem_finPartialFunsIn nsvProdIdx_mem nsvAllConds_mem).mpr
      ⟨hJoinM, hJoinSub, hJoinFn, isFiniteIn_of_subset (dom_mem hJoinM) hDM hJoinDomSub
        (isFiniteIn_union (dom_mem hq₁M) (dom_mem hq₂M) hq₁Fin hq₂Fin)⟩,
      fun i _ C n hiEq F₀ F₁ hp => ?_⟩
    subst hiEq
    obtain ⟨_, i', _, hC⟩ := ZFSet.mem_sep.mp hp
    have hi : i' = ZFSet.pair C n := by
      rcases hC with ⟨_, _, _, hEq⟩ | ⟨_, _, _, hEq⟩ | ⟨_, _, _, _, _, _, hEq⟩ <;>
        exact (ZFSet.pair_inj.mp hEq).1.symm
    rw [hi] at hC
    rcases hC with ⟨_, hp1, _, _⟩ | ⟨_, hp2, _, _⟩ | ⟨F₀', F₁', G₀', G₁', hp1, hp2, hpEq⟩
    · exact h1.2 _ (mem_dom.mpr ⟨_, hp1⟩) C n rfl F₀ F₁ hp1
    · exact h2.2 _ (mem_dom.mpr ⟨_, hp2⟩) C n rfl F₀ F₁ hp2
    · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (ZFSet.pair_inj.mp hpEq).2
      obtain ⟨hF0, hF1⟩ := h1.2 _ (mem_dom.mpr ⟨_, hp1⟩) C n rfl F₀' F₁' hp1
      obtain ⟨hG0, hG1⟩ := h2.2 _ (mem_dom.mpr ⟨_, hp2⟩) C n rfl G₀' G₁' hp2
      exact ⟨fun _ h => (ZFSet.mem_union.mp h).elim (fun hx => hF0 hx) (fun hx => hG0 hx),
        fun _ h => (ZFSet.mem_union.mp h).elim (fun hx => hF1 hx) (fun hx => hG1 hx)⟩
  have hExt1 : ∀ i F₀ F₁, ZFSet.pair i (ZFSet.pair F₀ F₁) ∈ q₁ →
      ∃ H₀ H₁, ZFSet.pair i (ZFSet.pair H₀ H₁) ∈ nsvProdJoin M₀ q₁ q₂ ∧ F₀ ⊆ H₀ ∧ F₁ ⊆ H₁ := by
    intro i F₀ F₁ hp1
    have hi1 : i ∈ dom q₁ := mem_dom.mpr ⟨_, hp1⟩
    by_cases hi2 : i ∈ dom q₂
    · obtain ⟨v₂, hp2⟩ := mem_dom.mp hi2
      obtain ⟨G₀, hG0, G₁, hG1, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.pair_mem_prod.mp (hq₂S hp2)).2
      obtain ⟨hF0, hF1⟩ := ZFSet.pair_mem_prod.mp (ZFSet.pair_mem_prod.mp (hq₁S hp1)).2
      have hU0 := (mem_finSubsetsIn nsvAllTriples_mem).mp hF0
      have hV0 := (mem_finSubsetsIn nsvAllTriples_mem).mp hG0
      have hU1 := (mem_finSubsetsIn nsvAllTriples_mem).mp hF1
      have hV1 := (mem_finSubsetsIn nsvAllTriples_mem).mp hG1
      have hFG0 : F₀ ∪ G₀ ∈ finSubsetsIn M₀ (nsvAllTriples M₀) :=
        (mem_finSubsetsIn nsvAllTriples_mem).mpr ⟨TransitiveModel.union_mem hU0.1 hV0.1,
          fun _ h => (ZFSet.mem_union.mp h).elim (fun hx => hU0.2.1 hx) (fun hx => hV0.2.1 hx),
          isFiniteIn_union hU0.1 hV0.1 hU0.2.2 hV0.2.2⟩
      have hFG1 : F₁ ∪ G₁ ∈ finSubsetsIn M₀ (nsvAllTriples M₀) :=
        (mem_finSubsetsIn nsvAllTriples_mem).mpr ⟨TransitiveModel.union_mem hU1.1 hV1.1,
          fun _ h => (ZFSet.mem_union.mp h).elim (fun hx => hU1.2.1 hx) (fun hx => hV1.2.1 hx),
          isFiniteIn_union hU1.1 hV1.1 hU1.2.2 hV1.2.2⟩
      exact ⟨F₀ ∪ G₀, F₁ ∪ G₁, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
          ⟨ZFSet.mem_union.mpr (Or.inl hi1), ZFSet.pair_mem_prod.mpr ⟨hFG0, hFG1⟩⟩,
        i, ZFSet.mem_union.mpr (Or.inl hi1),
        Or.inr (Or.inr ⟨F₀, F₁, G₀, G₁, hp1, hp2, rfl⟩)⟩,
        fun _ h => ZFSet.mem_union.mpr (Or.inl h), fun _ h => ZFSet.mem_union.mpr (Or.inl h)⟩
    · exact ⟨F₀, F₁, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_union.mpr (Or.inl hi1),
        (ZFSet.pair_mem_prod.mp (hq₁S hp1)).2⟩, i, ZFSet.mem_union.mpr (Or.inl hi1),
        Or.inl ⟨hi2, hp1, _, rfl⟩⟩, fun _ h => h, fun _ h => h⟩
  have hExt2 : ∀ i G₀ G₁, ZFSet.pair i (ZFSet.pair G₀ G₁) ∈ q₂ →
      ∃ H₀ H₁, ZFSet.pair i (ZFSet.pair H₀ H₁) ∈ nsvProdJoin M₀ q₁ q₂ ∧ G₀ ⊆ H₀ ∧ G₁ ⊆ H₁ := by
    intro i G₀ G₁ hp2
    have hi2 : i ∈ dom q₂ := mem_dom.mpr ⟨_, hp2⟩
    by_cases hi1 : i ∈ dom q₁
    · obtain ⟨v₁, hp1⟩ := mem_dom.mp hi1
      obtain ⟨F₀, hF0, F₁, hF1, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.pair_mem_prod.mp (hq₁S hp1)).2
      obtain ⟨hG0, hG1⟩ := ZFSet.pair_mem_prod.mp (ZFSet.pair_mem_prod.mp (hq₂S hp2)).2
      have hU0 := (mem_finSubsetsIn nsvAllTriples_mem).mp hF0
      have hV0 := (mem_finSubsetsIn nsvAllTriples_mem).mp hG0
      have hU1 := (mem_finSubsetsIn nsvAllTriples_mem).mp hF1
      have hV1 := (mem_finSubsetsIn nsvAllTriples_mem).mp hG1
      have hFG0 : F₀ ∪ G₀ ∈ finSubsetsIn M₀ (nsvAllTriples M₀) :=
        (mem_finSubsetsIn nsvAllTriples_mem).mpr ⟨TransitiveModel.union_mem hU0.1 hV0.1,
          fun _ h => (ZFSet.mem_union.mp h).elim (fun hx => hU0.2.1 hx) (fun hx => hV0.2.1 hx),
          isFiniteIn_union hU0.1 hV0.1 hU0.2.2 hV0.2.2⟩
      have hFG1 : F₁ ∪ G₁ ∈ finSubsetsIn M₀ (nsvAllTriples M₀) :=
        (mem_finSubsetsIn nsvAllTriples_mem).mpr ⟨TransitiveModel.union_mem hU1.1 hV1.1,
          fun _ h => (ZFSet.mem_union.mp h).elim (fun hx => hU1.2.1 hx) (fun hx => hV1.2.1 hx),
          isFiniteIn_union hU1.1 hV1.1 hU1.2.2 hV1.2.2⟩
      exact ⟨F₀ ∪ G₀, F₁ ∪ G₁, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
          ⟨ZFSet.mem_union.mpr (Or.inr hi2), ZFSet.pair_mem_prod.mpr ⟨hFG0, hFG1⟩⟩,
        i, ZFSet.mem_union.mpr (Or.inr hi2),
        Or.inr (Or.inr ⟨F₀, F₁, G₀, G₁, hp1, hp2, rfl⟩)⟩,
        fun _ h => ZFSet.mem_union.mpr (Or.inr h), fun _ h => ZFSet.mem_union.mpr (Or.inr h)⟩
    · exact ⟨G₀, G₁, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_union.mpr (Or.inr hi2),
        (ZFSet.pair_mem_prod.mp (hq₂S hp2)).2⟩, i, ZFSet.mem_union.mpr (Or.inr hi2),
        Or.inr (Or.inl ⟨hi1, hp2, _, rfl⟩)⟩, fun _ h => h, fun _ h => h⟩
  refine ⟨hJoinRaw, hExt1, hExt2, fun B n hn => ?_⟩
  obtain ⟨hnW, i, H₀, H₁, hp, t₀, ht₀, t₁, ht₁, hHit0, hHit1⟩ := ZFSet.mem_sep.mp hn
  obtain ⟨_, i', _, hC⟩ := ZFSet.mem_sep.mp hp
  have hiEq : i' = i := by
    rcases hC with ⟨_, _, _, hEq⟩ | ⟨_, _, _, hEq⟩ | ⟨_, _, _, _, _, _, hEq⟩ <;>
      exact (ZFSet.pair_inj.mp hEq).1.symm
  rw [hiEq] at hC
  rcases hC with ⟨_, hp1, _, _⟩ | ⟨_, hp2, _, _⟩ | ⟨F₀, F₁, G₀, G₁, hp1, hp2, hpEq⟩
  · exact Or.inl (ZFSet.mem_sep.mpr ⟨hnW, i, H₀, H₁, hp1, t₀, ht₀, t₁, ht₁, hHit0, hHit1⟩)
  · exact Or.inr (Or.inl (ZFSet.mem_sep.mpr ⟨hnW, i, H₀, H₁, hp2, t₀, ht₀, t₁, ht₁, hHit0, hHit1⟩))
  · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (ZFSet.pair_inj.mp hpEq).2
    rcases ZFSet.mem_union.mp ht₀ with ht0F | ht0G <;>
      rcases ZFSet.mem_union.mp ht₁ with ht1F | ht1G
    · exact Or.inl (ZFSet.mem_sep.mpr ⟨hnW, i, F₀, F₁, hp1, t₀, ht0F, t₁, ht1F, hHit0, hHit1⟩)
    · exact Or.inr (Or.inr (ZFSet.mem_sep.mpr ⟨hnW, i, F₀, F₁, G₀, G₁, hp1, hp2,
        Or.inl ⟨t₀, ht0F, t₁, ht1G, hHit0, hHit1⟩⟩))
    · exact Or.inr (Or.inr (ZFSet.mem_sep.mpr ⟨hnW, i, F₀, F₁, G₀, G₁, hp1, hp2,
        Or.inr ⟨t₀, ht0G, t₁, ht1F, hHit0, hHit1⟩⟩))
    · exact Or.inr (Or.inl (ZFSet.mem_sep.mpr
        ⟨hnW, i, G₀, G₁, hp2, t₀, ht0G, t₁, ht1G, hHit0, hHit1⟩))

/-- Exact compatibility criterion for `nsvProdPoset`: `q₁` and `q₂` are compatible iff their
ground-model cross-bad set `nsvCrossBad B q₁ q₂` is disjoint from `c`. -/
theorem nsvProdPoset_compat_iff {M₀ M₁ : Set ZFSet.{u}} [TransitiveModel M₀] [TransitiveModel M₁]
    (hSub : M₀ ⊆ M₁) {B c q₁ q₂ : ZFSet.{u}} (hBM : B ∈ M₀) (hcM : c ∈ M₁)
    (hq₁ : q₁ ∈ (nsvProdPoset M₀ M₁ hSub hBM hcM).P)
    (hq₂ : q₂ ∈ (nsvProdPoset M₀ M₁ hSub hBM hcM).P) :
    (nsvProdPoset M₀ M₁ hSub hBM hcM).Compat q₁ q₂ ↔ ∀ n ∈ nsvCrossBad B q₁ q₂, n ∉ c := by
  constructor
  · rintro ⟨r, _, hr1, hr2⟩ n hn
    obtain ⟨hrP, _, hExt1⟩ := mem_nsvProdLe.mp hr1
    obtain ⟨_, _, hExt2⟩ := mem_nsvProdLe.mp hr2
    have hrFn := ((mem_finPartialFunsIn (M := M₀) nsvProdIdx_mem nsvAllConds_mem).mp
      (mem_nsvProdRaw.mp (mem_nsvProdP.mp hrP).1).1).2.2.1
    obtain ⟨hnW, i, F₀, F₁, G₀, G₁, hp1, hp2, hDisj⟩ := ZFSet.mem_sep.mp hn
    obtain ⟨H₀, H₁, hpr1, hF0, hF1⟩ := hExt1 i F₀ F₁ hp1
    obtain ⟨H₀', H₁', hpr2, hG0, hG1⟩ := hExt2 i G₀ G₁ hp2
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hrFn.2 i _ _ hpr1 hpr2)
    refine (mem_nsvProdP.mp hrP).2 n (ZFSet.mem_sep.mpr ⟨hnW, i, H₀, H₁, hpr1, ?_⟩)
    rcases hDisj with ⟨t₀, ht₀, t₁, ht₁, h0, h1⟩ | ⟨t₀, ht₀, t₁, ht₁, h0, h1⟩
    · exact ⟨t₀, hF0 ht₀, t₁, hG1 ht₁, h0, h1⟩
    · exact ⟨t₀, hG0 ht₀, t₁, hF1 ht₁, h0, h1⟩
  · intro hNoCross
    obtain ⟨hq₁R, hq₁Bad⟩ := mem_nsvProdP.mp hq₁
    obtain ⟨hq₂R, hq₂Bad⟩ := mem_nsvProdP.mp hq₂
    obtain ⟨hJR, hE1, hE2, hJBad⟩ := nsvProdJoin_mem_raw hq₁R hq₂R
    have hJP : nsvProdJoin M₀ q₁ q₂ ∈ nsvProdP M₀ B c := mem_nsvProdP.mpr ⟨hJR, fun n hn => by
      rcases hJBad B n hn with h1 | h2 | h3
      · exact hq₁Bad n h1
      · exact hq₂Bad n h2
      · exact hNoCross n h3⟩
    exact ⟨nsvProdJoin M₀ q₁ q₂, hJP, mem_nsvProdLe.mpr ⟨hJP, hq₁, hE1⟩,
      mem_nsvProdLe.mpr ⟨hJP, hq₂, hE2⟩⟩

/-- If `M₀ ⊨ GCH` and `ω₂^{M₁} = ω₂^{M₀}`, then `ℚ.P ↪ ω₂^{M₁}` in `M₁`. -/
theorem hasInjectionIn_nsvProdPoset_aleph2 {M₀ M₁ : Set ZFSet.{u}}
    [TransitiveModel M₀] [TransitiveModel M₁] (hSub : M₀ ⊆ M₁)
    (hGCH : GCHIn M₀) (h2Eq : aleph2In M₁ = aleph2In M₀)
    {B c : ZFSet.{u}} (hBM : B ∈ M₀) (hcM : c ∈ M₁) :
    HasInjectionIn M₁ (nsvProdPoset M₀ M₁ hSub hBM hcM).P (aleph2In M₁) := by
  obtain ⟨f, hfM₀, hfInj⟩ := hasInjectionIn_nsvProdRaw_aleph2_of_gch (M := M₀) hGCH
  exact hasInjectionIn_trans (nsvProdP_mem hSub hBM hcM) (hSub nsvProdRaw_mem) aleph2In_mem
    (hasInjectionIn_of_subset (nsvProdP_mem hSub hBM hcM) fun _ h => (mem_nsvProdP.mp h).1)
    ⟨f, hSub hfM₀, h2Eq ▸ hfInj⟩

/-- In `M₂ = M₁[H]`, build the `ω`-sequence `XSeq` of generic subsets `X_{C₀, n} ⊆ ω`. -/
private theorem nsvProd_xSeq_exists {M₀ : Set ZFSet.{u}} [TransitiveModel M₀]
    (M₁ : CTM.{u}) (hSub : M₀ ⊆ M₁.carrier)
    {B c A : ZFSet.{u}} (hBM : B ∈ M₀) (hcM : c ∈ M₁.carrier) (hAM : A ∈ M₁.carrier)
    {H : Set ZFSet.{u}} (hH : IsGeneric (nsvProdPoset M₀ M₁.carrier hSub hBM hcM) H)
    {C₀ : ZFSet.{u}} (hC₀ : C₀ ∈ clubsIn M₀) :
    ∃ XSeq ∈ (M₁.extend (nsvProdPoset M₀ M₁.carrier hSub hBM hcM) hH).carrier,
      ∀ n ∈ ZFSet.omega, apply XSeq n = ZFSet.sep (fun m =>
        ∃ q ∈ genericSet (nsvProdPoset M₀ M₁.carrier hSub hBM hcM) H, ∃ F₀ F₁,
          ZFSet.pair (ZFSet.pair C₀ n) (ZFSet.pair F₀ F₁) ∈ q ∧
          ∃ t ∈ F₀, NSVBasicHit A t m) ZFSet.omega := by
  let Q := nsvProdPoset M₀ M₁.carrier hSub hBM hcM
  let M₂ := M₁.extend Q hH
  have h12 : M₁.carrier ⊆ M₂.carrier := subset_genericExtension Q hH.toIsFilter.one_mem
  have h02 : M₀ ⊆ M₂.carrier := hSub.trans h12
  have hC₀M₂ : C₀ ∈ M₂.carrier := h02 (mem_clubsIn.mp hC₀).1
  have hAM₂ : A ∈ M₂.carrier := h12 hAM
  have h1M₂ : aleph1In M₀ ∈ M₂.carrier := h02 aleph1In_mem
  have hW : ZFSet.omega.{u} ∈ M₂.carrier := TransitiveModel.omega_mem
  have hPW := TransitiveModel.powersetIn_mem (M := M₂.carrier) hW
  let HSet := genericSet Q H
  have hHM₂ : HSet ∈ M₂.carrier := genericSet_mem_genericExtension Q hH.toIsFilter
  let Xof (n : ZFSet.{u}) : ZFSet.{u} :=
    ZFSet.sep (fun m => ∃ q ∈ HSet, ∃ F₀ F₁,
      ZFSet.pair (ZFSet.pair C₀ n) (ZFSet.pair F₀ F₁) ∈ q ∧
      ∃ t ∈ F₀, NSVBasicHit A t m) ZFSet.omega
  let idxX : ℕ → ℕ | 0 => 0 | 1 => 7 | 2 => 11 | 3 => 12 | _ => 13
  have hXRaw : PureDelta0 _ :=
    PureDelta0.bex 2 (PureDelta0.bex 0 (PureDelta0.bex_pair 0
      ((PureDelta0.isPair 7 5 1).and (PureDelta0.bex_pair 0
        (PureDelta0.bex 1 (pureDelta0_nsvBasicHit.reindex idxX))))))
  have hXIff : ∀ n ∈ ZFSet.omega, ∀ m ∈ ZFSet.omega,
      (∃ q ∈ HSet, ∃ p ∈ q, ∃ i v, p = ZFSet.pair i v ∧ i = ZFSet.pair C₀ n ∧
        ∃ F₀ F₁, v = ZFSet.pair F₀ F₁ ∧ ∃ t ∈ F₀,
          NSVBasicHitRaw (aleph1In M₀) ZFSet.omega A t m) ↔ m ∈ Xof n := by
    intro n _ m hmW
    simp only [Xof, ZFSet.mem_sep, hmW, true_and]
    constructor
    · rintro ⟨q, hqH, p, hpq, i, v, rfl, rfl, F₀, F₁, rfl, t, htF, hHit⟩
      have hqR := (mem_nsvProdP.mp (hH.toIsFilter.subset
        ((mem_genericSet hH.toIsFilter.subset).mp hqH))).1
      have hqS := ((mem_finPartialFunsIn (M := M₀) nsvProdIdx_mem nsvAllConds_mem).mp
        (mem_nsvProdRaw.mp hqR).1).2.1
      have hF0 := (ZFSet.pair_mem_prod.mp (ZFSet.pair_mem_prod.mp (hqS hpq)).2).1
      have htT := ((mem_finSubsetsIn (M := M₀) nsvAllTriples_mem).mp hF0).2.1 htF
      exact ⟨q, hqH, F₀, F₁, hpq, t, htF, (nsvBasicHit_iff_raw (M := M₀) htT).mp hHit⟩
    · rintro ⟨q, hqH, F₀, F₁, hpq, t, htF, hHit⟩
      have hqR := (mem_nsvProdP.mp (hH.toIsFilter.subset
        ((mem_genericSet hH.toIsFilter.subset).mp hqH))).1
      have hqS := ((mem_finPartialFunsIn (M := M₀) nsvProdIdx_mem nsvAllConds_mem).mp
        (mem_nsvProdRaw.mp hqR).1).2.1
      have hF0 := (ZFSet.pair_mem_prod.mp (ZFSet.pair_mem_prod.mp (hqS hpq)).2).1
      have htT := ((mem_finSubsetsIn (M := M₀) nsvAllTriples_mem).mp hF0).2.1 htF
      exact ⟨q, hqH, _, hpq, _, _, rfl, rfl, F₀, F₁, rfl, t, htF,
        (nsvBasicHit_iff_raw (M := M₀) htT).mpr hHit⟩
  have hXofM : ∀ n ∈ ZFSet.omega, Xof n ∈ M₂.carrier := fun n hnW => by
    have hD1 := ((PureDelta0.mem 0 5).and hXRaw).toDefinable1 (M := M₂.carrier)
      [n, HSet, C₀, aleph1In M₀, ZFSet.omega, A] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl | rfl
        · exact TransitiveModel.trans hW hnW
        · exact hHM₂
        · exact hC₀M₂
        · exact h1M₂
        · exact hW
        · exact hAM₂)
    have hSep : ZFSet.sep (fun m => m ∈ Xof n) ZFSet.omega = Xof n := by
      ext m; exact ⟨fun h => (ZFSet.mem_sep.mp h).2,
        fun h => ZFSet.mem_sep.mpr ⟨(ZFSet.mem_sep.mp h).1, h⟩⟩
    rw [← hSep]
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ,
        Function.comp_apply, idxX]
      by_cases hmW : ρ 0 ∈ ZFSet.omega
      · exact (and_iff_right hmW).trans (hXIff n hnW (ρ 0) hmW)
      · exact ⟨fun h => (hmW h.1).elim, fun h => (hmW (ZFSet.mem_sep.mp h).1).elim⟩) hW
  let XSeq := ZFSet.sep (fun pr => ∃ n ∈ ZFSet.omega,
      ∃ S ∈ TransitiveModel.powersetIn M₂.carrier ZFSet.omega,
        pr = ZFSet.pair n S ∧ S = Xof n)
    (ZFSet.prod ZFSet.omega (TransitiveModel.powersetIn M₂.carrier ZFSet.omega))
  have hXSeqM : XSeq ∈ M₂.carrier := by
    let idxS : ℕ → ℕ | 0 => 0 | 1 => 2 | 2 => 6 | 3 => 7 | 4 => 8 | 5 => 4 | _ => 9
    have hRaw : PureDelta0 _ :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        ((PureDelta0.ball 0 ((PureDelta0.mem 0 4).and (hXRaw.reindex idxS))).and
         (PureDelta0.ball 3 ((hXRaw.reindex idxS).imp (PureDelta0.mem 0 1))))))
    have hD1 := hRaw.toDefinable1 (M := M₂.carrier)
      [ZFSet.omega, TransitiveModel.powersetIn M₂.carrier ZFSet.omega, HSet, C₀, aleph1In M₀, A]
      (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ,
        Function.comp_apply, idxS]
      refine exists_congr fun n => and_congr_right fun hnW => exists_congr fun S =>
        and_congr_right fun _ => and_congr_right fun _ => ⟨?_, ?_⟩
      · rintro ⟨h1, h2⟩; ext m; constructor
        · intro hmS; exact (hXIff n hnW m (h1 m hmS).1).mp (h1 m hmS).2
        · intro hmX
          have hmW := (ZFSet.mem_sep.mp hmX).1
          exact h2 m hmW ((hXIff n hnW m hmW).mpr hmX)
      · rintro rfl
        exact ⟨fun m hmX => ⟨(ZFSet.mem_sep.mp hmX).1,
            (hXIff n hnW m (ZFSet.mem_sep.mp hmX).1).mpr hmX⟩,
          fun m hmW h => (hXIff n hnW m hmW).mp h⟩) (TransitiveModel.prod_mem hW hPW)
  have hXSeqFunc : ZFSet.IsFunc ZFSet.omega (TransitiveModel.powersetIn M₂.carrier ZFSet.omega)
      XSeq := by
    refine ⟨ZFSet.sep_subset, fun n hnW => ?_⟩
    have hSPW : Xof n ∈ TransitiveModel.powersetIn M₂.carrier ZFSet.omega :=
      (TransitiveModel.mem_powersetIn hW).mpr ⟨hXofM n hnW, ZFSet.sep_subset⟩
    refine ⟨Xof n, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hnW, hSPW⟩, n, hnW, _, hSPW,
      rfl, rfl⟩, fun S' hS' => ?_⟩
    obtain ⟨_, _, _, _, _, hp, rfl⟩ := ZFSet.mem_sep.mp hS'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    rfl
  refine ⟨XSeq, hXSeqM, fun n hnW => ?_⟩
  have hSPW : Xof n ∈ TransitiveModel.powersetIn M₂.carrier ZFSet.omega :=
    (TransitiveModel.mem_powersetIn hW).mpr ⟨hXofM n hnW, ZFSet.sep_subset⟩
  exact apply_eq_of_mem (isFunction_of_isFunc hXSeqFunc)
    (ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hnW, hSPW⟩, n, hnW, _, hSPW, rfl, rfl⟩)

/-- For any `(F₀, F₁) ∈ nsvPosetP M₁ A C₀`, the set of conditions in `ℚ` whose value `(G₀, G₁)` at
some coordinate `(C₀, n)` satisfies `F₀ ⊆ G₀` and `F₁ ⊆ G₁` is dense in `ℚ` and belongs to `M₁`. -/
theorem nsvProd_dense_sep {M₀ M₁ : Set ZFSet.{u}}
    [TransitiveModel M₀] [TransitiveModel M₁]
    (hSub : M₀ ⊆ M₁) (h1Eq : aleph1In M₁ = aleph1In M₀)
    {B c A : ZFSet.{u}} (hBM : B ∈ M₀) (hcM : c ∈ M₁)
    (hA : ∀ α ∈ aleph1In M₀, apply A α = apply B α ∩ c)
    {C₀ F₀ F₁ : ZFSet.{u}} (hC₀ : C₀ ∈ clubsIn M₀)
    (hF : ZFSet.pair F₀ F₁ ∈ nsvPosetP M₁ A C₀) :
    let Q := nsvProdPoset M₀ M₁ hSub hBM hcM
    let D := ZFSet.sep (fun q => ∃ n ∈ ZFSet.omega, ∃ G₀ G₁,
      ZFSet.pair (ZFSet.pair C₀ n) (ZFSet.pair G₀ G₁) ∈ q ∧ F₀ ⊆ G₀ ∧ F₁ ⊆ G₁) Q.P
    D ∈ M₁ ∧ Q.IsDense D := by
  intro Q D
  have hC₀M₀ : C₀ ∈ M₀ := (mem_clubsIn.mp hC₀).1
  have hTrEq : nsvTriplesIn M₁ C₀ = nsvTriplesIn M₀ C₀ := by
    ext t; simp only [mem_nsvTriplesIn, h1Eq]
  obtain ⟨_, F₀', hF0', F₁', hF1', hpEq, hDisj⟩ := ZFSet.mem_sep.mp hF
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpEq
  rw [hTrEq, finSubsetsIn_eq_of_subset hSub (nsvTriplesIn_mem hC₀M₀)] at hF0' hF1'
  obtain ⟨hF₀M₀, hF₀Sub, hF₀Fin⟩ := (mem_finSubsetsIn (nsvTriplesIn_mem hC₀M₀)).mp hF0'
  obtain ⟨hF₁M₀, hF₁Sub, hF₁Fin⟩ := (mem_finSubsetsIn (nsvTriplesIn_mem hC₀M₀)).mp hF1'
  have hDM₁ : D ∈ M₁ := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ n ∈ ρ 1, ∃ p ∈ ρ 0, ∃ i v, p = ZFSet.pair i v ∧ i = ZFSet.pair (ρ 2) n ∧
          ∃ G₀ G₁, v = ZFSet.pair G₀ G₁ ∧ (∀ x ∈ ρ 3, x ∈ G₀) ∧ (∀ x ∈ ρ 4, x ∈ G₁)) :=
      PureDelta0.bex 1 (PureDelta0.bex 1 (PureDelta0.bex_pair 0
        ((PureDelta0.isPair 6 3 1).and (PureDelta0.bex_pair 0
          ((PureDelta0.ball 9 (PureDelta0.mem 0 2)).and
           (PureDelta0.ball 10 (PureDelta0.mem 0 1)))))))
    have hD1 := hRaw.toDefinable1 (M := M₁) [ZFSet.omega, C₀, F₀, F₁] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl
      · exact TransitiveModel.omega_mem
      · exact hSub hC₀M₀
      · exact hSub hF₀M₀
      · exact hSub hF₁M₀)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
      refine exists_congr fun n => and_congr_right fun _ => ⟨?_, ?_⟩
      · rintro ⟨p, hp, i, v, rfl, rfl, G₀, G₁, rfl, h0, h1⟩; exact ⟨G₀, G₁, hp, h0, h1⟩
      · rintro ⟨G₀, G₁, hp, h0, h1⟩; exact ⟨_, hp, _, _, rfl, rfl, G₀, G₁, rfl, h0, h1⟩) Q.P_mem
  refine ⟨hDM₁, fun q hq => ?_⟩
  obtain ⟨hqR, hqBad⟩ := mem_nsvProdP.mp hq
  obtain ⟨hqM₀, hqS, hqFn, hqFin⟩ := (mem_finPartialFunsIn nsvProdIdx_mem nsvAllConds_mem).mp
    (mem_nsvProdRaw.mp hqR).1
  have hExistsN : ∃ n ∈ ZFSet.omega, ZFSet.pair C₀ n ∉ dom q := by
    obtain ⟨k, e, _, heBij⟩ := hqFin
    have hBound : ∀ m : ℕ, m ≤ k → ∃ N : ℕ, ∀ j ∈ zfNat.{u} m, ∀ n ∈ ZFSet.omega,
        ZFSet.pair j (ZFSet.pair C₀ n) ∈ e → n ∈ zfNat.{u} N := by
      intro m hm; induction m with
      | zero => exact ⟨0, fun _ hj => (ZFSet.notMem_empty _ hj).elim⟩
      | succ m ih =>
        obtain ⟨N, hN⟩ := ih (by omega)
        obtain ⟨x, hmx, _⟩ := heBij.1.1.2 (zfNat m) (zfNat_mem_iff.mpr (by omega))
        by_cases hC : ∃ n₀ ∈ ZFSet.omega, x = ZFSet.pair C₀ n₀
        · obtain ⟨n₀, hn₀W, rfl⟩ := hC
          obtain ⟨d, rfl⟩ := mem_omega_iff.mp hn₀W
          refine ⟨max N (d + 1), fun j hj n hnW hje => ?_⟩
          rcases ZFSet.mem_insert_iff.mp hj with rfl | hjOld
          · have heq := (ZFSet.pair_inj.mp
              ((isFunction_of_isFunc heBij.1.1).2 (zfNat m) _ _ hje hmx)).2
            exact heq ▸ zfNat_mem_iff.mpr (by omega)
          · obtain ⟨r, rfl⟩ := mem_omega_iff.mp hnW
            exact zfNat_mem_iff.mpr
              (lt_of_lt_of_le (zfNat_mem_iff.mp (hN j hjOld _ hnW hje)) (le_max_left _ _))
        · refine ⟨N, fun j hj n hnW hje => ?_⟩
          rcases ZFSet.mem_insert_iff.mp hj with rfl | hjOld
          · exact (hC ⟨n, hnW, (isFunction_of_isFunc heBij.1.1).2 (zfNat m) _ _ hmx hje⟩).elim
          · exact hN j hjOld n hnW hje
    obtain ⟨N, hN⟩ := hBound k le_rfl
    refine ⟨zfNat N, zfNat_mem_omega N, fun hMem => ?_⟩
    obtain ⟨j, hj, hje⟩ := heBij.2.2 (ZFSet.pair C₀ (zfNat N)) hMem
    exact ZFSet.mem_irrefl (zfNat N) (hN j hj (zfNat N) (zfNat_mem_omega N) hje)
  obtain ⟨n, hnW, hnNotDom⟩ := hExistsN
  let i := ZFSet.pair C₀ n
  change i ∉ dom q at hnNotDom
  let q' := insert (ZFSet.pair i (ZFSet.pair F₀ F₁)) q
  have hiIdx : i ∈ nsvProdIdx M₀ := ZFSet.pair_mem_prod.mpr ⟨hC₀, hnW⟩
  have hiM₀ : i ∈ M₀ := TransitiveModel.trans nsvProdIdx_mem hiIdx
  have hF₀All : F₀ ∈ finSubsetsIn M₀ (nsvAllTriples M₀) :=
    (mem_finSubsetsIn nsvAllTriples_mem).mpr ⟨hF₀M₀, fun t ht =>
      let ⟨ξ, hξ, α, hα, k, hk, htEq, _⟩ := mem_nsvTriplesIn.mp (hF₀Sub ht)
      htEq ▸ ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, hα⟩, hk⟩, hF₀Fin⟩
  have hF₁All : F₁ ∈ finSubsetsIn M₀ (nsvAllTriples M₀) :=
    (mem_finSubsetsIn nsvAllTriples_mem).mpr ⟨hF₁M₀, fun t ht =>
      let ⟨ξ, hξ, α, hα, k, hk, htEq, _⟩ := mem_nsvTriplesIn.mp (hF₁Sub ht)
      htEq ▸ ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, hα⟩, hk⟩, hF₁Fin⟩
  have hq'M₀ : q' ∈ M₀ := TransitiveModel.insert_mem
    (TransitiveModel.pair_mem hiM₀ (TransitiveModel.pair_mem hF₀M₀ hF₁M₀)) hqM₀
  have hDomQ' : dom q' = insert i (dom q) := ZFSet.ext fun x => by
    simp only [q', mem_dom, ZFSet.mem_insert_iff]
    constructor
    · rintro ⟨v, hEq | hq⟩
      · exact Or.inl (ZFSet.pair_inj.mp hEq).1
      · exact Or.inr ⟨v, hq⟩
    · rintro (rfl | ⟨v, hq⟩)
      · exact ⟨ZFSet.pair F₀ F₁, Or.inl rfl⟩
      · exact ⟨v, Or.inr hq⟩
  have hq'Fn : IsFunction q' := ⟨fun p hp => (ZFSet.mem_insert_iff.mp hp).elim
      (fun hEq => ⟨i, _, hEq⟩) (hqFn.1 p), fun x v₁ v₂ h1 h2 => by
    rcases ZFSet.mem_insert_iff.mp h1 with h1Eq | h1q <;>
      rcases ZFSet.mem_insert_iff.mp h2 with h2Eq | h2q
    · exact (ZFSet.pair_inj.mp h1Eq).2.trans (ZFSet.pair_inj.mp h2Eq).2.symm
    · exact (hnNotDom ((ZFSet.pair_inj.mp h1Eq).1 ▸ mem_dom.mpr ⟨v₂, h2q⟩)).elim
    · exact (hnNotDom ((ZFSet.pair_inj.mp h2Eq).1 ▸ mem_dom.mpr ⟨v₁, h1q⟩)).elim
    · exact hqFn.2 x v₁ v₂ h1q h2q⟩
  have hq'R : q' ∈ nsvProdRaw M₀ := mem_nsvProdRaw.mpr
    ⟨(mem_finPartialFunsIn nsvProdIdx_mem nsvAllConds_mem).mpr ⟨hq'M₀,
      fun p hp => (ZFSet.mem_insert_iff.mp hp).elim
        (fun hEq => hEq ▸ ZFSet.pair_mem_prod.mpr ⟨hiIdx, ZFSet.pair_mem_prod.mpr ⟨hF₀All, hF₁All⟩⟩)
        (fun hpq => hqS hpq), hq'Fn, hDomQ' ▸ isFiniteIn_insert hiM₀ (dom_mem hqM₀) hqFin⟩,
      fun j _ C' n' hjEq G₀ G₁ hp => (ZFSet.mem_insert_iff.mp hp).elim
        (fun hEq => by
          subst hjEq
          obtain ⟨hI, hV⟩ := ZFSet.pair_inj.mp hEq
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hI
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hV
          exact ⟨hF₀Sub, hF₁Sub⟩)
        (fun hpq => (mem_nsvProdRaw.mp hqR).2 j (mem_dom.mpr ⟨_, hpq⟩) C' n' hjEq G₀ G₁ hpq)⟩
  have hq'P : q' ∈ Q.P := mem_nsvProdP.mpr ⟨hq'R, fun m hm => by
    obtain ⟨hmW, j, G₀, G₁, hp, t₀, ht₀, t₁, ht₁, hHit0, hHit1⟩ := ZFSet.mem_sep.mp hm
    rcases ZFSet.mem_insert_iff.mp hp with hEq | hpq
    · obtain ⟨_, hV⟩ := ZFSet.pair_inj.mp hEq
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hV
      intro hmc
      obtain ⟨ξ₀, α₀, k₀, ht0Eq, hm0⟩ := hHit0
      obtain ⟨ξ₁, α₁, k₁, ht1Eq, hm1⟩ := hHit1
      obtain ⟨ξ₀', hξ₀, α₀', hα₀, k₀', _, h0', _⟩ := mem_nsvTriplesIn.mp (hF₀Sub ht₀)
      obtain ⟨ξ₁', hξ₁, α₁', hα₁, k₁', _, h1', _⟩ := mem_nsvTriplesIn.mp (hF₁Sub ht₁)
      obtain ⟨h0p, rfl⟩ := ZFSet.pair_inj.mp (ht0Eq.symm.trans h0')
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h0p
      obtain ⟨h1p, rfl⟩ := ZFSet.pair_inj.mp (ht1Eq.symm.trans h1')
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1p
      obtain ⟨h0a, h0x, h0k⟩ := nsvBasicSet_mem_iff.mp hm0
      obtain ⟨h1a, h1x, h1k⟩ := nsvBasicSet_mem_iff.mp hm1
      exact hDisj t₀ ht₀ t₁ ht₁ ξ₀ α₀ k₀ ht0Eq ξ₁ α₁ k₁ ht1Eq m
        (nsvBasicSet_mem_iff.mpr ⟨hA α₀ hα₀ ▸ ZFSet.mem_inter.mpr ⟨h0a, hmc⟩,
          fun h => h0x (ZFSet.mem_inter.mp (hA ξ₀ hξ₀ ▸ h)).1, h0k⟩)
        (nsvBasicSet_mem_iff.mpr ⟨hA α₁ hα₁ ▸ ZFSet.mem_inter.mpr ⟨h1a, hmc⟩,
          fun h => h1x (ZFSet.mem_inter.mp (hA ξ₁ hξ₁ ▸ h)).1, h1k⟩)
    · exact hqBad m (ZFSet.mem_sep.mpr ⟨hmW, j, G₀, G₁, hpq, t₀, ht₀, t₁, ht₁, hHit0, hHit1⟩)⟩
  exact ⟨q', ZFSet.mem_sep.mpr ⟨hq'P, n, hnW, F₀, F₁, ZFSet.mem_insert _ _,
      fun _ h => h, fun _ h => h⟩,
    mem_nsvProdLe.mpr ⟨hq'P, hq, fun j G₀ G₁ hpq =>
      ⟨G₀, G₁, ZFSet.mem_insert_of_mem _ hpq, fun _ h => h, fun _ h => h⟩⟩⟩

/-- In the generic extension `M₂ = M₁[H]` by `ℚ = nsvProdPoset`, for every ground-model club
`C₀ ∈ clubsIn M₀`, there exists a separating `ω`-sequence `XSeq ∈ M₂` witnessing that every
condition `(F₀, F₁) ∈ nsvPosetP M₁ A C₀` is separated by some `XSeq(n)`. -/
theorem nsvProdPoset_generic_separates {M₀ : Set ZFSet.{u}} [TransitiveModel M₀]
    (M₁ : CTM.{u}) (hSub : M₀ ⊆ M₁.carrier) (h1Eq : aleph1In M₁.carrier = aleph1In M₀)
    {B c A : ZFSet.{u}} (hBM : B ∈ M₀) (hcM : c ∈ M₁.carrier) (hcSub : c ⊆ ZFSet.omega)
    (hAM : A ∈ M₁.carrier) (hA : ∀ α ∈ aleph1In M₀, apply A α = apply B α ∩ c)
    {H : Set ZFSet.{u}} (hH : IsGeneric (nsvProdPoset M₀ M₁.carrier hSub hBM hcM) H)
    {C₀ : ZFSet.{u}} (hC₀ : C₀ ∈ clubsIn M₀) :
    ∃ XSeq ∈ (M₁.extend (nsvProdPoset M₀ M₁.carrier hSub hBM hcM) hH).carrier,
      ∀ F₀ F₁, ZFSet.pair F₀ F₁ ∈ nsvPosetP M₁.carrier A C₀ →
        ∃ n ∈ ZFSet.omega,
          (∀ t ∈ F₀, ∀ ξ α k, t = ZFSet.pair (ZFSet.pair ξ α) k →
            ∀ m ∈ nsvBasicSet A ξ α k, m ∈ apply XSeq n) ∧
          (∀ t ∈ F₁, ∀ ξ α k, t = ZFSet.pair (ZFSet.pair ξ α) k →
            ∀ m ∈ nsvBasicSet A ξ α k, m ∉ apply XSeq n) := by
  let Q := nsvProdPoset M₀ M₁.carrier hSub hBM hcM
  have hC₀M₀ : C₀ ∈ M₀ := (mem_clubsIn.mp hC₀).1
  obtain ⟨XSeq, hXSeqM, hXSeqApp⟩ := nsvProd_xSeq_exists M₁ hSub hBM hcM hAM hH hC₀
  have hHitIff : ∀ t ∈ nsvAllTriples M₀, ∀ m,
      NSVBasicHit A t m ↔ m ∈ c ∧ NSVBasicHit B t m := by
    intro t ht m
    obtain ⟨u, hu, k, hk, htEq⟩ := ZFSet.mem_prod.mp ht
    obtain ⟨ξ, hξ, α, hα, rfl⟩ := ZFSet.mem_prod.mp hu
    simp only [NSVBasicHit, nsvBasicSet_mem_iff]
    constructor
    · rintro ⟨ξ', α', k', hEq, hmα, hmξ, hmk⟩
      obtain ⟨h01, rfl⟩ := ZFSet.pair_inj.mp (htEq.symm.trans hEq)
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h01
      rw [hA α hα, ZFSet.mem_inter] at hmα
      rw [hA ξ hξ, ZFSet.mem_inter] at hmξ
      exact ⟨hmα.2, ξ, α, k, htEq, hmα.1, fun h => hmξ ⟨h, hmα.2⟩, hmk⟩
    · rintro ⟨hmc, ξ', α', k', hEq, hmα, hmξ, hmk⟩
      obtain ⟨h01, rfl⟩ := ZFSet.pair_inj.mp (htEq.symm.trans hEq)
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h01
      refine ⟨ξ, α, k, htEq, ?_, ?_, hmk⟩
      · rw [hA α hα, ZFSet.mem_inter]; exact ⟨hmα, hmc⟩
      · rw [hA ξ hξ, ZFSet.mem_inter]; exact fun h => hmξ h.1
  refine ⟨XSeq, hXSeqM, fun F₀ F₁ hF => ?_⟩
  have hTrEq : nsvTriplesIn M₁.carrier C₀ = nsvTriplesIn M₀ C₀ := by
    ext t; simp only [mem_nsvTriplesIn, h1Eq]
  obtain ⟨_, F₀', hF0', F₁', hF1', hpEq, _⟩ := ZFSet.mem_sep.mp hF
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpEq
  rw [hTrEq, finSubsetsIn_eq_of_subset hSub (nsvTriplesIn_mem hC₀M₀)] at hF0' hF1'
  have hF₀Sub := ((mem_finSubsetsIn (nsvTriplesIn_mem hC₀M₀)).mp hF0').2.1
  have hF₁Sub := ((mem_finSubsetsIn (nsvTriplesIn_mem hC₀M₀)).mp hF1').2.1
  obtain ⟨hDM₁, hDDense⟩ := nsvProd_dense_sep hSub h1Eq hBM hcM hA hC₀ hF
  obtain ⟨q, hqH, hqD⟩ := hH.meets_dense _ hDM₁ hDDense
  obtain ⟨_, n, hnW, G₀, G₁, hqG, hF0G, hF1G⟩ := ZFSet.mem_sep.mp hqD
  refine ⟨n, hnW, fun t htF₀ ξ α k htEq m hm => ?_, fun t₁ htF₁ ξ₁ α₁ k₁ ht1Eq m hm1 hMem => ?_⟩
  · rw [hXSeqApp n hnW]
    obtain ⟨ξ', _, α', hα', k', _, htEq', _⟩ := mem_nsvTriplesIn.mp (hF₀Sub htF₀)
    obtain ⟨h01, rfl⟩ := ZFSet.pair_inj.mp (htEq.symm.trans htEq')
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h01
    have hmc : m ∈ c := (ZFSet.mem_inter.mp (hA α hα' ▸ (nsvBasicSet_mem_iff.mp hm).1)).2
    exact ZFSet.mem_sep.mpr ⟨hcSub hmc, q, (mem_genericSet hH.toIsFilter.subset).mpr hqH,
      G₀, G₁, hqG, t, hF0G htF₀, ξ, α, k, htEq, hm⟩
  · rw [hXSeqApp n hnW] at hMem
    obtain ⟨hmW, q', hq'HSet, G₀', G₁', hq'G, t₀, ht₀G', hHitA0⟩ := ZFSet.mem_sep.mp hMem
    have hq'H : q' ∈ H := (mem_genericSet hH.toIsFilter.subset).mp hq'HSet
    obtain ⟨r, hrH, hrq, hrq'⟩ := hH.toIsFilter.directed hqH hq'H
    obtain ⟨hrP, _, hExt1⟩ := mem_nsvProdLe.mp hrq
    obtain ⟨_, _, hExt2⟩ := mem_nsvProdLe.mp hrq'
    have hrFn := ((mem_finPartialFunsIn (M := M₀) nsvProdIdx_mem nsvAllConds_mem).mp
      (mem_nsvProdRaw.mp (mem_nsvProdP.mp hrP).1).1).2.2.1
    obtain ⟨H₀, H₁, hpr1, _, hG1H⟩ := hExt1 (ZFSet.pair C₀ n) G₀ G₁ hqG
    obtain ⟨H₀', H₁', hpr2, hG0'H, _⟩ := hExt2 (ZFSet.pair C₀ n) G₀' G₁' hq'G
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hrFn.2 (ZFSet.pair C₀ n) _ _ hpr1 hpr2)
    have hq'S := ((mem_finPartialFunsIn (M := M₀) nsvProdIdx_mem nsvAllConds_mem).mp
      (mem_nsvProdRaw.mp (mem_nsvProdP.mp (hH.toIsFilter.subset hq'H)).1).1).2.1
    have ht₀T : t₀ ∈ nsvAllTriples M₀ := ((mem_finSubsetsIn nsvAllTriples_mem).mp
      (ZFSet.pair_mem_prod.mp (ZFSet.pair_mem_prod.mp (hq'S hq'G)).2).1).2.1 ht₀G'
    have ht₁T : t₁ ∈ nsvAllTriples M₀ := by
      obtain ⟨ξ', hξ', α', hα', k', hk', htEq', _⟩ := mem_nsvTriplesIn.mp (hF₁Sub htF₁)
      exact htEq' ▸ ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ', hα'⟩, hk'⟩
    obtain ⟨hmc, hHitB0⟩ := (hHitIff t₀ ht₀T m).mp hHitA0
    obtain ⟨_, hHitB1⟩ := (hHitIff t₁ ht₁T m).mp ⟨ξ₁, α₁, k₁, ht1Eq, hm1⟩
    exact (mem_nsvProdP.mp hrP).2 m (ZFSet.mem_sep.mpr
      ⟨hmW, ZFSet.pair C₀ n, H₀, H₁, hpr1, t₀, hG0'H ht₀G', t₁, hG1H (hF1G htF₁),
        hHitB0, hHitB1⟩) hmc

end

end TopologyByExample.Forcing
