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
# Mixing two names

A name whose value is that of one given name if a given condition belongs to the generic filter,
and that of another name otherwise.

This file was written by Gemini (Google's AI model) and refactored by Antigravity (Google's AI
model) and Claude (Anthropic's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

section

/-- Given `p₀ ∈ P` and two `P`-names `σ, τ`, `mixTwo poset p₀ σ τ` is a `P`-name that evaluates to
`val G σ` when `p₀ ∈ G` and to `val G τ` when `p₀ ∉ G`. -/
def mixTwo {M : Set ZFSet.{u}} [TransitiveModel M]
    (poset : ForcingPoset M) (p₀ σ τ : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun pr => ∃ x ∈ dom σ, ∃ r ∈ poset.P, poset.Le r p₀ ∧
      ∃ s ∈ poset.P, ZFSet.pair x s ∈ σ ∧ poset.Le r s ∧ pr = ZFSet.pair x r)
    (ZFSet.prod (dom σ) poset.P) ∪
  ZFSet.sep (fun pr => ∃ x ∈ dom τ, ∃ r ∈ poset.P,
      (¬ ∃ w ∈ poset.P, poset.Le w r ∧ poset.Le w p₀) ∧
      ∃ s ∈ poset.P, ZFSet.pair x s ∈ τ ∧ poset.Le r s ∧ pr = ZFSet.pair x r)
    (ZFSet.prod (dom τ) poset.P)

theorem mixTwo_mem {M : Set ZFSet.{u}} [TransitiveModel M]
    (poset : ForcingPoset M) {p₀ σ τ : ZFSet.{u}}
    (hp₀M : p₀ ∈ M) (hσM : σ ∈ M) (hτM : τ ∈ M) :
    mixTwo poset p₀ σ τ ∈ M := by
  have hRaw1 : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ x ∈ ρ 1, ∃ r ∈ ρ 2, ZFSet.pair r (ρ 3) ∈ ρ 4 ∧
        ∃ s ∈ ρ 2, ZFSet.pair x s ∈ ρ 5 ∧ ZFSet.pair r s ∈ ρ 4 ∧ ρ 0 = ZFSet.pair x r) :=
    PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.pair_mem 0 5 6).and
      (PureDelta0.bex 4 ((PureDelta0.pair_mem 2 0 8).and
        ((PureDelta0.pair_mem 1 0 7).and (PureDelta0.isPair 2 1 3))))))
  have hD1 := hRaw1.toDefinable1 (M := M) [dom σ, poset.P, p₀, poset.le, σ] (fun z hz => by
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
    rcases hz with rfl | rfl | rfl | rfl | rfl
    · exact dom_mem hσM
    · exact poset.P_mem
    · exact hp₀M
    · exact poset.le_mem
    · exact hσM)
  have hRaw2 : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ x ∈ ρ 1, ∃ r ∈ ρ 2, (¬ ∃ w ∈ ρ 2, ZFSet.pair w r ∈ ρ 4 ∧ ZFSet.pair w (ρ 3) ∈ ρ 4) ∧
        ∃ s ∈ ρ 2, ZFSet.pair x s ∈ ρ 5 ∧ ZFSet.pair r s ∈ ρ 4 ∧ ρ 0 = ZFSet.pair x r) :=
    PureDelta0.bex 1 (PureDelta0.bex 3
      (((PureDelta0.bex 4 ((PureDelta0.pair_mem 0 1 7).and (PureDelta0.pair_mem 0 6 7))).not).and
        (PureDelta0.bex 4 ((PureDelta0.pair_mem 2 0 8).and
          ((PureDelta0.pair_mem 1 0 7).and (PureDelta0.isPair 2 1 3))))))
  have hD2 := hRaw2.toDefinable1 (M := M) [dom τ, poset.P, p₀, poset.le, τ] (fun z hz => by
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
    rcases hz with rfl | rfl | rfl | rfl | rfl
    · exact dom_mem hτM
    · exact poset.P_mem
    · exact hp₀M
    · exact poset.le_mem
    · exact hτM)
  exact TransitiveModel.union_mem
    (TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ,
        ForcingPoset.Le]) (TransitiveModel.prod_mem (dom_mem hσM) poset.P_mem))
    (TransitiveModel.sep_mem_of_definable (hD2.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ,
        ForcingPoset.Le]) (TransitiveModel.prod_mem (dom_mem hτM) poset.P_mem))

theorem isName_mixTwo {M : Set ZFSet.{u}} [TransitiveModel M]
    (poset : ForcingPoset M) {p₀ σ τ : ZFSet.{u}}
    (hσN : IsName poset.P σ) (hτN : IsName poset.P τ) :
    IsName poset.P (mixTwo poset p₀ σ τ) := by
  rw [isName_iff]
  intro pr hpr
  rcases ZFSet.mem_union.mp hpr with h1 | h2
  · obtain ⟨_, x, _, r, hrP, _, s, _, hxs, _, rfl⟩ := ZFSet.mem_sep.mp h1
    obtain ⟨x', s', hEq, _, hxN⟩ := (isName_iff.mp hσN) _ hxs
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
    exact ⟨x, r, rfl, hrP, hxN⟩
  · obtain ⟨_, x, _, r, hrP, _, s, _, hxs, _, rfl⟩ := ZFSet.mem_sep.mp h2
    obtain ⟨x', s', hEq, _, hxN⟩ := (isName_iff.mp hτN) _ hxs
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
    exact ⟨x, r, rfl, hrP, hxN⟩

theorem val_mixTwo_of_mem {M : Set ZFSet.{u}} [TransitiveModel M]
    (poset : ForcingPoset M) {p₀ σ τ : ZFSet.{u}} {G : Set ZFSet.{u}}
    (hG : IsGeneric poset G) (hp₀G : p₀ ∈ G) :
    val G (mixTwo poset p₀ σ τ) = val G σ := by
  ext y; rw [mem_val, mem_val]
  constructor
  · rintro ⟨x, r, hxr, hrG, rfl⟩
    rcases ZFSet.mem_union.mp hxr with h1 | h2
    · obtain ⟨_, x', _, r', _, _, s, hsP, hxs, hrs, hEq⟩ := ZFSet.mem_sep.mp h1
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
      exact ⟨x, s, hxs, hG.upward hrG hsP hrs, rfl⟩
    · obtain ⟨_, _, _, r', _, hIncomp, _, _, _, _, hEq⟩ := ZFSet.mem_sep.mp h2
      obtain ⟨_, rfl⟩ := ZFSet.pair_inj.mp hEq
      obtain ⟨w, hwG, hwr, hwp₀⟩ := hG.directed hrG hp₀G
      exact (hIncomp ⟨w, hG.subset hwG, hwr, hwp₀⟩).elim
  · rintro ⟨x, s, hxs, hsG, rfl⟩
    obtain ⟨r, hrG, hrp₀, hrs⟩ := hG.directed hp₀G hsG
    have hxDom : x ∈ dom σ := mem_dom.mpr ⟨s, hxs⟩
    exact ⟨x, r, ZFSet.mem_union.mpr (Or.inl (ZFSet.mem_sep.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨hxDom, hG.subset hrG⟩, x, hxDom, r, hG.subset hrG, hrp₀,
       s, hG.subset hsG, hxs, hrs, rfl⟩)), hrG, rfl⟩

theorem val_mixTwo_of_notMem {M : Set ZFSet.{u}} [TransitiveModel M]
    (poset : ForcingPoset M) {p₀ σ τ : ZFSet.{u}} {G : Set ZFSet.{u}}
    (hp₀P : p₀ ∈ poset.P) (hG : IsGeneric poset G) (hp₀Not : p₀ ∉ G) :
    val G (mixTwo poset p₀ σ τ) = val G τ := by
  have hp₀M : p₀ ∈ M := TransitiveModel.trans poset.P_mem hp₀P
  -- Show there exists `r₀ ∈ G` incompatible with `p₀`.
  let D := ZFSet.sep (fun q => poset.Le q p₀ ∨ ¬ ∃ w ∈ poset.P, poset.Le w q ∧ poset.Le w p₀)
    poset.P
  have hDM : D ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ZFSet.pair (ρ 0) (ρ 1) ∈ ρ 2 ∨
        ¬ ∃ w ∈ ρ 3, ZFSet.pair w (ρ 0) ∈ ρ 2 ∧ ZFSet.pair w (ρ 1) ∈ ρ 2) :=
      (PureDelta0.pair_mem 0 1 2).or
        ((PureDelta0.bex 3 ((PureDelta0.pair_mem 0 1 3).and (PureDelta0.pair_mem 0 2 3))).not)
    have hD := hRaw.toDefinable1 (M := M) [p₀, poset.le, poset.P] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl <;> [exact hp₀M; exact poset.le_mem; exact poset.P_mem])
    exact TransitiveModel.sep_mem_of_definable (hD.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ,
        ForcingPoset.Le]) poset.P_mem
  have hDDense : poset.IsDense D := fun q hqP => by
    by_cases hC : ∃ w ∈ poset.P, poset.Le w q ∧ poset.Le w p₀
    · obtain ⟨w, hwP, hwq, hwp₀⟩ := hC
      exact ⟨w, ZFSet.mem_sep.mpr ⟨hwP, Or.inl hwp₀⟩, hwq⟩
    · exact ⟨q, ZFSet.mem_sep.mpr ⟨hqP, Or.inr hC⟩, poset.le_refl q hqP⟩
  obtain ⟨r₀, hr₀G, hr₀D⟩ := hG.meets_dense D hDM hDDense
  have hr₀Incomp : ¬ ∃ w ∈ poset.P, poset.Le w r₀ ∧ poset.Le w p₀ := by
    rcases (ZFSet.mem_sep.mp hr₀D).2 with hle | hInc
    · exact (hp₀Not (hG.upward hr₀G hp₀P hle)).elim
    · exact hInc
  ext y; rw [mem_val, mem_val]
  constructor
  · rintro ⟨x, r, hxr, hrG, rfl⟩
    rcases ZFSet.mem_union.mp hxr with h1 | h2
    · obtain ⟨_, _, _, r', _, hrp₀, _, _, _, _, hEq⟩ := ZFSet.mem_sep.mp h1
      obtain ⟨_, rfl⟩ := ZFSet.pair_inj.mp hEq
      exact (hp₀Not (hG.upward hrG hp₀P hrp₀)).elim
    · obtain ⟨_, x', _, r', _, _, s, hsP, hxs, hrs, hEq⟩ := ZFSet.mem_sep.mp h2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
      exact ⟨x, s, hxs, hG.upward hrG hsP hrs, rfl⟩
  · rintro ⟨x, s, hxs, hsG, rfl⟩
    obtain ⟨r, hrG, hrr₀, hrs⟩ := hG.directed hr₀G hsG
    have hrIncomp : ¬ ∃ w ∈ poset.P, poset.Le w r ∧ poset.Le w p₀ := fun ⟨w, hwP, hwr, hwp₀⟩ =>
      hr₀Incomp ⟨w, hwP, hwr.trans hrr₀, hwp₀⟩
    have hxDom : x ∈ dom τ := mem_dom.mpr ⟨s, hxs⟩
    exact ⟨x, r, ZFSet.mem_union.mpr (Or.inr (ZFSet.mem_sep.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨hxDom, hG.subset hrG⟩, x, hxDom, r, hG.subset hrG, hrIncomp,
       s, hG.subset hsG, hxs, hrs, rfl⟩)), hrG, rfl⟩

end

end TopologyByExample.Forcing
