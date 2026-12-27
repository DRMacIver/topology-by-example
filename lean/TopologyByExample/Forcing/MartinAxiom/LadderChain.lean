/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cohen.AlephOmega
public import TopologyByExample.Forcing.Cohen.AlephTwo
public import TopologyByExample.Forcing.Cohen.Tower
public import TopologyByExample.Forcing.Examples.MartinAxiom
public import TopologyByExample.Forcing.MartinAxiom.LadderPoset
public import TopologyByExample.Forcing.Preservation.PowerBounds
import TopologyByExample.Forcing.Cardinals.SplittingTower
import TopologyByExample.Forcing.Cardinals.UnderCH
import TopologyByExample.Forcing.Cohen.SplittingNumber
import TopologyByExample.Forcing.MartinAxiom.Definitions
import TopologyByExample.Forcing.MartinAxiom.MathiasPrikry
import TopologyByExample.Forcing.MartinAxiom.SmallSubposets

/-!
# The poset avoiding a ladder system is ccc

By a Δ-system argument the poset has the countable chain condition.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

section MAClubGuessing

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- Given an uncountable `W ∈ M` with pairwise disjoint petals `a \ r` (`a ⊆ ω₁`), the subset of
`W` whose petal hits a countable ordinal `δ ∈ ω₁` is countable, so `W` minus that subset remains
uncountable. -/
private theorem ladderAvoid_thin_above_ord {W r δ : ZFSet.{u}}
    (hWM : W ∈ M) (hrM : r ∈ M) (hδ1 : δ ∈ aleph1In M) (hWUnc : ¬ IsCountableIn M W)
    (hDisj : ∀ a₁ F₁ a₂ F₂, ZFSet.pair a₁ F₁ ∈ W → ZFSet.pair a₂ F₂ ∈ W →
      ZFSet.pair a₁ F₁ ≠ ZFSet.pair a₂ F₂ → ∀ ξ ∈ a₁, ξ ∉ r → ξ ∈ a₂ → False) :
    let W' := ZFSet.sep (fun p => ∀ a F, p = ZFSet.pair a F → ∀ ξ ∈ a, ξ ∉ r → ξ ∉ δ) W
    W' ∈ M ∧ ¬ IsCountableIn M W' := by
  have hδM : δ ∈ M := TransitiveModel.trans aleph1In_mem hδ1
  let Hit := ZFSet.sep (fun p => ∃ a F, p = ZFSet.pair a F ∧ ∃ ξ ∈ a, ξ ∉ r ∧ ξ ∈ δ) W
  have hHitM : Hit ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ a F, ρ 0 = ZFSet.pair a F ∧ ∃ ξ ∈ a, ξ ∉ ρ 1 ∧ ξ ∈ ρ 2) :=
      PureDelta0.bex_pair 0 (PureDelta0.bex 1 ((PureDelta0.mem 0 4).not.and (PureDelta0.mem 0 5)))
    have hD1 := hRaw.toDefinable1 (M := M) [r, δ] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) hWM
  -- Map each `p = (a, F) ∈ Hit` to the `∈`-least `ξ ∈ (a \ r) ∩ δ`: injective into countable `δ`!
  let m := ZFSet.sep (fun pr => ∃ p ∈ Hit, ∃ ξ ∈ δ, pr = ZFSet.pair p ξ ∧
      ∃ a F, p = ZFSet.pair a F ∧ ξ ∈ a ∧ ξ ∉ r ∧ ∀ ξ' ∈ ξ, ξ' ∈ a → ξ' ∈ r)
    (ZFSet.prod Hit δ)
  have hmM : m ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ p ∈ ρ 1, ∃ ξ ∈ ρ 2, ρ 0 = ZFSet.pair p ξ ∧
          ∃ a F, p = ZFSet.pair a F ∧ ξ ∈ a ∧ ξ ∉ ρ 3 ∧ ∀ ξ' ∈ ξ, ξ' ∈ a → ξ' ∈ ρ 3) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex_pair 1 ((PureDelta0.mem 2 1).and ((PureDelta0.mem 2 7).not.and
          (PureDelta0.ball 2 ((PureDelta0.mem 0 2).imp (PureDelta0.mem 0 8))))))))
    have hD1 := hRaw.toDefinable1 (M := M) [Hit, δ, r] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem hHitM hδM)
  have hHitCnt : IsCountableIn M Hit := by
    refine isCountableIn_of_hasInjectionIn hHitM hδM ⟨m, hmM, ⟨ZFSet.sep_subset, fun p hp => ?_⟩,
      fun p₁ hp₁ p₂ hp₂ ξ _ h1 h2 => ?_⟩ (isCountableIn_of_mem_aleph1In hδ1)
    · obtain ⟨_, a, F, rfl, ξ₀, hξ₀a, hξ₀r, hξ₀δ⟩ := ZFSet.mem_sep.mp hp
      let S : Set Ordinal.{u} := { rk | ∃ ξ ∈ δ, rk = ξ.rank ∧ ξ ∈ a ∧ ξ ∉ r }
      obtain ⟨ξ, hξδ, hξrk, hξa, hξr⟩ :=
        WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S
          ⟨ξ₀.rank, ξ₀, hξ₀δ, rfl, hξ₀a, hξ₀r⟩
      have hMin : ∀ ξ' ∈ ξ, ξ' ∈ a → ξ' ∈ r := fun ξ' hξ' hξ'a => by
        by_contra hξ'r
        exact WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) S
          ⟨ξ', (isOrdinal_aleph1In.mem hδ1).isTransitive _ hξδ hξ', rfl, hξ'a, hξ'r⟩
          (hξrk ▸ ZFSet.rank_lt_of_mem hξ')
      refine ⟨ξ, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp, hξδ⟩, ZFSet.pair a F, hp,
        ξ, hξδ, rfl, a, F, rfl, hξa, hξr, hMin⟩, fun ξ' hξ' => ?_⟩
      obtain ⟨_, _, _, _, hξ'δ, hpeq, a', F', hpeq', hξ'a, hξ'r, hMin'⟩ := ZFSet.mem_sep.mp hξ'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpeq
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpeq'
      rcases ZFSet.IsOrdinal.mem_trichotomous ((isOrdinal_aleph1In.mem hδ1).mem hξ'δ)
          ((isOrdinal_aleph1In.mem hδ1).mem hξδ) with hlt | heq | hgt
      · exact (hξ'r (hMin ξ' hlt hξ'a)).elim
      · exact heq
      · exact (hξr (hMin' ξ hgt hξa)).elim
    · obtain ⟨_, _, _, _, _, hp1, a₁, F₁, rfl, hξa₁, hξr, _⟩ := ZFSet.mem_sep.mp h1
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1
      obtain ⟨_, _, _, _, _, hp2, a₂, F₂, rfl, hξa₂, _, _⟩ := ZFSet.mem_sep.mp h2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2
      by_contra hne
      exact hDisj a₁ F₁ a₂ F₂ (ZFSet.sep_subset hp₁) (ZFSet.sep_subset hp₂) hne ξ hξa₁ hξr hξa₂
  let W' := ZFSet.sep (fun p => ∀ a F, p = ZFSet.pair a F → ∀ ξ ∈ a, ξ ∉ r → ξ ∉ δ) W
  have hW'Eq : W' = W \ Hit := by
    ext p; simp only [W', Hit, ZFSet.mem_sep, ZFSet.mem_sdiff]
    refine and_congr_right fun hp => ⟨fun h ⟨_, a, F, heq, ξ, hξa, hξr, hξδ⟩ =>
      h a F heq ξ hξa hξr hξδ, fun h a F heq ξ hξa hξr hξδ => h ⟨hp, a, F, heq, ξ, hξa, hξr, hξδ⟩⟩
  have hW'M : W' ∈ M := hW'Eq ▸ TransitiveModel.sdiff_mem hWM hHitM
  refine ⟨hW'M, fun hW'Cnt => hWUnc ?_⟩
  have hWEq : W = W' ∪ Hit := by
    rw [hW'Eq]; ext p; simp only [ZFSet.mem_union, ZFSet.mem_sdiff]
    refine ⟨fun hp => ?_, fun h => h.elim (fun h1 => h1.1) (fun h2 => ZFSet.sep_subset h2)⟩
    by_cases h : p ∈ Hit
    · exact Or.inr h
    · exact Or.inl ⟨hp, h⟩
  exact hWEq ▸ isCountableIn_union hW'M hHitM hW'Cnt hHitCnt

/-- For an uncountable `Δ`-system `W₂` of conditions there are `δ₀ ∈ ω₁` above `FStar`, an
uncountable `W₃' ⊆ W₂` whose petals `a \ aStar` are nonempty and avoid `δ₀`, an injection
`h : ω₁ ↪ W₃'`, and a `δ ∈ ω₁` which bounds the members of the first `ω` conditions `(a_n, F_n)`
listed by `h`. -/
private theorem ladderAvoid_delta_thin_and_bound {L W₂ aStar FStar : ZFSet.{u}}
    (hLM : L ∈ M)
    (hLFunc : ZFSet.IsFunc (limAleph1In M)
      (TransitiveModel.funsIn M ZFSet.omega.{u} (aleph1In M)) L)
    (hW₂M : W₂ ∈ M) (hW₂Sub : W₂ ⊆ (ladderAvoidPoset M hLM hLFunc).P)
    (hW₂Unc : ¬ IsCountableIn M W₂) (haStarM : aStar ∈ M) (hFStarM : FStar ∈ M)
    (hFStarSub : FStar ⊆ aleph1In M) (hFStarFin : IsFiniteIn M FStar)
    (hDelta : ∀ a₁ F₁ a₂ F₂, ZFSet.pair a₁ F₁ ∈ W₂ → ZFSet.pair a₂ F₂ ∈ W₂ →
      ZFSet.pair a₁ F₁ ≠ ZFSet.pair a₂ F₂ → a₁ ≠ a₂ ∧ a₁ ∩ a₂ = aStar ∧ F₁ ∩ F₂ = FStar) :
    ∃ δ₀ W₃' h δ : ZFSet.{u},
      δ₀ ∈ aleph1In M ∧ (∀ α ∈ FStar, α ∈ δ₀) ∧
      W₃' ∈ M ∧ ¬ IsCountableIn M W₃' ∧ W₃' ⊆ W₂ ∧
      (∀ a F, ZFSet.pair a F ∈ W₃' → ∀ ξ ∈ a, ξ ∉ aStar → ξ ∉ δ₀) ∧
      (∀ F, ZFSet.pair aStar F ∉ W₃') ∧
      h ∈ M ∧ IsInjection (aleph1In M) W₃' h ∧
      δ ∈ aleph1In M ∧
      (∀ n ∈ ZFSet.omega.{u}, ∀ a F, ZFSet.pair n (ZFSet.pair a F) ∈ h →
        ∀ x, (x ∈ a ∨ x ∈ F) → x ∈ δ) := by
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  obtain ⟨δ₀, hδ₀1, hδ₀Bound⟩ := exists_bound_of_isCountableIn_aleph1 hFStarM hFStarSub
    (isCountableIn_of_isFiniteIn hFStarM hFStarFin)
  obtain ⟨hW₃M, hW₃Unc⟩ := ladderAvoid_thin_above_ord hW₂M haStarM hδ₀1 hW₂Unc
    (fun a₁ F₁ a₂ F₂ h1 h2 hne ξ hξ1 hξr hξ2 => hξr ((hDelta a₁ F₁ a₂ F₂ h1 h2 hne).2.1 ▸
      ZFSet.mem_inter.mpr ⟨hξ1, hξ2⟩))
  let W₃ := ZFSet.sep (fun p => ∀ a F, p = ZFSet.pair a F → ∀ ξ ∈ a, ξ ∉ aStar → ξ ∉ δ₀) W₂
  change W₃ ∈ M at hW₃M
  change ¬ IsCountableIn M W₃ at hW₃Unc
  let Bad0 := ZFSet.sep (fun p => ∃ F, p = ZFSet.pair aStar F) W₃
  have hBad0M : Bad0 ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ∃ a F, ρ 0 = ZFSet.pair a F ∧ a = ρ 1) :=
      PureDelta0.bex_pair 0 (PureDelta0.eq 1 3)
    have hD1 := hRaw.toDefinable1 (M := M) [aStar] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz; exact hz ▸ haStarM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero]
      exact ⟨fun ⟨a, F, hp, ha⟩ => ⟨F, ha ▸ hp⟩, fun ⟨F, hp⟩ => ⟨aStar, F, hp, rfl⟩⟩) hW₃M
  have hBad0Cnt : IsCountableIn M Bad0 := by
    rcases ZFSet.eq_empty_or_nonempty Bad0 with h0 | ⟨p₀, hp₀⟩
    · exact h0 ▸ isCountableIn_empty
    · have hEq : Bad0 = {p₀} := by
        ext p; rw [ZFSet.mem_singleton]; constructor
        · intro hp
          obtain ⟨hpW₃, F, rfl⟩ := ZFSet.mem_sep.mp hp
          obtain ⟨hp₀W₃, F₀, hp₀Eq⟩ := ZFSet.mem_sep.mp hp₀
          by_contra hne
          exact (hDelta aStar F aStar F₀ (ZFSet.sep_subset hpW₃)
            (hp₀Eq ▸ ZFSet.sep_subset hp₀W₃) (hp₀Eq ▸ hne)).1 rfl
        · rintro rfl; exact hp₀
      exact hEq ▸ isCountableIn_singleton (TransitiveModel.trans hBad0M hp₀)
  let W₃' := W₃ \ Bad0
  have hW₃'M : W₃' ∈ M := TransitiveModel.sdiff_mem hW₃M hBad0M
  have hW₃'SubW₃ : W₃' ⊆ W₃ := fun _ h => (ZFSet.mem_sdiff.mp h).1
  have hW₃'SubW₂ : W₃' ⊆ W₂ := fun _ h => ZFSet.sep_subset (hW₃'SubW₃ h)
  have hW₃'Unc : ¬ IsCountableIn M W₃' := fun hCnt => hW₃Unc (by
    have hEq : W₃ = W₃' ∪ Bad0 := by
      ext p; simp only [W₃', ZFSet.mem_union, ZFSet.mem_sdiff]
      refine ⟨fun hp => ?_, fun h => h.elim (fun h1 => h1.1) (fun h2 => ZFSet.sep_subset h2)⟩
      by_cases h : p ∈ Bad0
      · exact Or.inr h
      · exact Or.inl ⟨hp, h⟩
    exact hEq ▸ isCountableIn_union hW₃'M hBad0M hCnt hBad0Cnt)
  obtain ⟨h, hhM, hhInj⟩ := hasInjectionIn_aleph1_of_not_isCountableIn hW₃'M hW₃'Unc
  let γ := ZFSet.sep (fun x => ∃ n ∈ ZFSet.omega.{u}, ∃ a F, ZFSet.pair n (ZFSet.pair a F) ∈ h ∧
      (x ∈ a ∨ x ∈ F)) (aleph1In M)
  have hγM : γ ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ n ∈ ρ 1, ∃ p ∈ ran (ρ 2), ZFSet.pair n p ∈ ρ 2 ∧
          ∃ a F, p = ZFSet.pair a F ∧ (ρ 0 ∈ a ∨ ρ 0 ∈ F)) :=
      PureDelta0.bex 1 (PureDelta0.bex_ran 3 ((PureDelta0.pair_mem 1 0 4).and
        (PureDelta0.bex_pair 0 ((PureDelta0.mem 4 1).or (PureDelta0.mem 4 0)))))
    have hD1 := hRaw.toDefinable1 (M := M) [ZFSet.omega, h] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
      exact ⟨fun ⟨n, hn, p, _, hnp, a, F, hp, hor⟩ => ⟨n, hn, a, F, hp ▸ hnp, hor⟩,
        fun ⟨n, hn, a, F, hnp, hor⟩ => ⟨n, hn, ZFSet.pair a F, mem_ran.mpr ⟨n, hnp⟩, hnp, a, F,
          rfl, hor⟩⟩) h1M
  have hγCnt : IsCountableIn M γ := by
    let fib := ZFSet.sep (fun pr => ∃ n ∈ ZFSet.omega.{u}, ∃ S ∈ TransitiveModel.powersetIn M γ,
        pr = ZFSet.pair n S ∧ ∃ p ∈ ran h, ZFSet.pair n p ∈ h ∧ ∃ a F, p = ZFSet.pair a F ∧
          (∀ x ∈ S, x ∈ a ∨ x ∈ F) ∧ (∀ x ∈ a, x ∈ S) ∧ (∀ x ∈ F, x ∈ S))
      (ZFSet.prod ZFSet.omega.{u} (TransitiveModel.powersetIn M γ))
    have hFibM : fib ∈ M := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ n ∈ ρ 1, ∃ S ∈ ρ 2, ρ 0 = ZFSet.pair n S ∧ ∃ p ∈ ran (ρ 3), ZFSet.pair n p ∈ ρ 3 ∧
            ∃ a F, p = ZFSet.pair a F ∧
              (∀ x ∈ S, x ∈ a ∨ x ∈ F) ∧ (∀ x ∈ a, x ∈ S) ∧ (∀ x ∈ F, x ∈ S)) :=
        PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
          (PureDelta0.bex_ran 5 ((PureDelta0.pair_mem 2 0 6).and
            (PureDelta0.bex_pair 0
              ((PureDelta0.ball 3 ((PureDelta0.mem 0 2).or (PureDelta0.mem 0 1))).and
               ((PureDelta0.ball 1 (PureDelta0.mem 0 4)).and
                (PureDelta0.ball 0 (PureDelta0.mem 0 4)))))))))
      have hD1 := hRaw.toDefinable1 (M := M) [ZFSet.omega, TransitiveModel.powersetIn M γ, h]
        (fun z hz => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl | rfl
          · exact hW
          · exact TransitiveModel.powersetIn_mem hγM
          · exact hhM)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
        (TransitiveModel.prod_mem hW (TransitiveModel.powersetIn_mem hγM))
    have hFibFunc : ZFSet.IsFunc ZFSet.omega.{u} (ran fib) fib := by
      refine ⟨fun z hz => ?_, fun n hn => ?_⟩
      · obtain ⟨n, hn, S, _, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.mem_sep.mp hz).1
        exact ZFSet.pair_mem_prod.mpr ⟨hn, mem_ran.mpr ⟨n, hz⟩⟩
      · obtain ⟨p, hnp, _⟩ := hhInj.1.2 n (omega_subset_aleph1In hn)
        have hpW := hW₃'SubW₂ (ZFSet.pair_mem_prod.mp (hhInj.1.1 hnp)).2
        obtain ⟨a, ha, F, hF, rfl⟩ := ZFSet.mem_prod.mp (hW₂Sub hpW)
        obtain ⟨haM, ha1, _⟩ := (mem_finSubsetsIn h1M).mp ha
        obtain ⟨hFM, hFL, _⟩ := (mem_finSubsetsIn limAleph1In_mem).mp hF
        have hSP : a ∪ F ∈ TransitiveModel.powersetIn M γ :=
          (TransitiveModel.mem_powersetIn hγM).mpr
            ⟨TransitiveModel.union_mem haM hFM, fun x hx => ZFSet.mem_sep.mpr
              ⟨(ZFSet.mem_union.mp hx).elim (fun h1 => ha1 h1)
                (fun h2 => ZFSet.sep_subset (hFL h2)),
               n, hn, a, F, hnp, ZFSet.mem_union.mp hx⟩⟩
        refine ⟨a ∪ F, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hn, hSP⟩, n, hn, a ∪ F, hSP,
          rfl, ZFSet.pair a F, mem_ran.mpr ⟨n, hnp⟩, hnp, a, F, rfl,
          fun x hx => ZFSet.mem_union.mp hx, fun x hx => ZFSet.mem_union.mpr (Or.inl hx),
          fun x hx => ZFSet.mem_union.mpr (Or.inr hx)⟩, fun S' hS' => ?_⟩
        obtain ⟨_, _, _, _, _, hp', p', _, hnp', a', F', rfl, h1, h2, h3⟩ := ZFSet.mem_sep.mp hS'
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp ((isFunction_of_isFunc hhInj.1).2 n _ _ hnp' hnp)
        ext x; rw [ZFSet.mem_union]; exact ⟨h1 x, fun h => h.elim (h2 x) (h3 x)⟩
    have hγEq : γ = ZFSet.sUnion (ran fib) := by
      ext x; rw [ZFSet.mem_sUnion]; constructor
      · intro hx
        obtain ⟨_, n, hn, a, F, hnp, hor⟩ := ZFSet.mem_sep.mp hx
        obtain ⟨S, hnS, _⟩ := hFibFunc.2 n hn
        obtain ⟨_, _, _, _, _, hp', p', _, hnp', a', F', rfl, _, h2, h3⟩ := ZFSet.mem_sep.mp hnS
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp ((isFunction_of_isFunc hhInj.1).2 n _ _ hnp' hnp)
        exact ⟨S, mem_ran.mpr ⟨n, hnS⟩, hor.elim (h2 x) (h3 x)⟩
      · rintro ⟨S, hS, hxS⟩
        obtain ⟨n, hnS⟩ := mem_ran.mp hS
        have hSP := (ZFSet.pair_mem_prod.mp (ZFSet.mem_sep.mp hnS).1).2
        exact ((TransitiveModel.mem_powersetIn hγM).mp hSP).2 hxS
    rw [hγEq]
    have hRanCnt : IsCountableIn M (ran fib) :=
      isCountableIn_of_hasSurjectionIn (ran_mem hFibM) hW ⟨fib, hFibM, hFibFunc, fun S hS =>
        let ⟨n, hnS⟩ := mem_ran.mp hS
        ⟨n, (ZFSet.pair_mem_prod.mp (hFibFunc.1 hnS)).1, hnS⟩⟩ (hasInjectionIn_refl hW)
    refine isCountableIn_sUnion_of_isCountableIn (ran_mem hFibM) hRanCnt fun S hS => ?_
    obtain ⟨n, hnS⟩ := mem_ran.mp hS
    obtain ⟨_, _, _, _, hSP, hp', p, _, hnp, a, F, rfl, h1, h2, h3⟩ := ZFSet.mem_sep.mp hnS
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
    have hSEq : S = a ∪ F := ZFSet.ext fun x => by
      rw [ZFSet.mem_union]; exact ⟨h1 x, fun h => h.elim (h2 x) (h3 x)⟩
    have hpW := hW₃'SubW₂ (ZFSet.pair_mem_prod.mp (hhInj.1.1 hnp)).2
    obtain ⟨ha, hF⟩ := ZFSet.pair_mem_prod.mp (hW₂Sub hpW)
    obtain ⟨haM, _, haFin⟩ := (mem_finSubsetsIn h1M).mp ha
    obtain ⟨hFM, _, hFFin⟩ := (mem_finSubsetsIn limAleph1In_mem).mp hF
    rw [hSEq]
    exact isCountableIn_union haM hFM (isCountableIn_of_isFiniteIn haM haFin)
      (isCountableIn_of_isFiniteIn hFM hFFin)
  obtain ⟨δ, hδ1, hδBound⟩ := exists_bound_of_isCountableIn_aleph1 hγM ZFSet.sep_subset hγCnt
  refine ⟨δ₀, W₃', h, δ, hδ₀1, hδ₀Bound, hW₃'M, hW₃'Unc, hW₃'SubW₂,
    fun a F hp => (ZFSet.mem_sep.mp (hW₃'SubW₃ hp)).2 a F rfl,
    fun F hp => (ZFSet.mem_sdiff.mp hp).2 (ZFSet.mem_sep.mpr ⟨hW₃'SubW₃ hp, F, rfl⟩),
    hhM, hhInj, hδ1, fun n hn a F hnp x hx => hδBound x (ZFSet.mem_sep.mpr ⟨?_, n, hn, a, F, hnp,
      hx⟩)⟩
  obtain ⟨ha, hF⟩ := ZFSet.pair_mem_prod.mp (hW₂Sub (hW₃'SubW₂
    (ZFSet.pair_mem_prod.mp (hhInj.1.1 hnp)).2))
  exact hx.elim (fun h1 => ((mem_finSubsetsIn h1M).mp ha).2.1 h1)
    (fun h2 => ZFSet.sep_subset (((mem_finSubsetsIn limAleph1In_mem).mp hF).2.1 h2))

/-- For each `δ' ∈ ω₁` an uncountable `Δ`-system `W₃'` of conditions has a member `(aη, Fη)` whose
petals `aη \ aStar` and `Fη \ FStar` both avoid `δ'`. -/
private theorem ladderAvoid_delta_pick_above {L W₃' aStar FStar δ' : ZFSet.{u}}
    (hLM : L ∈ M)
    (hLFunc : ZFSet.IsFunc (limAleph1In M)
      (TransitiveModel.funsIn M ZFSet.omega.{u} (aleph1In M)) L)
    (hW₃'M : W₃' ∈ M) (hW₃'Sub : W₃' ⊆ (ladderAvoidPoset M hLM hLFunc).P)
    (hW₃'Unc : ¬ IsCountableIn M W₃') (haStarM : aStar ∈ M) (hFStarM : FStar ∈ M)
    (hδ'1 : δ' ∈ aleph1In M)
    (hDelta : ∀ a₁ F₁ a₂ F₂, ZFSet.pair a₁ F₁ ∈ W₃' → ZFSet.pair a₂ F₂ ∈ W₃' →
      ZFSet.pair a₁ F₁ ≠ ZFSet.pair a₂ F₂ → a₁ ∩ a₂ = aStar ∧ F₁ ∩ F₂ = FStar) :
    ∃ aη Fη : ZFSet.{u}, ZFSet.pair aη Fη ∈ W₃' ∧
      (∀ ξ ∈ aη, ξ ∉ aStar → ξ ∉ δ') ∧ (∀ β ∈ Fη, β ∉ FStar → β ∉ δ') := by
  have h1M : aleph1In M ∈ M := aleph1In_mem
  obtain ⟨hW₄M, hW₄Unc⟩ := ladderAvoid_thin_above_ord hW₃'M haStarM hδ'1 hW₃'Unc
    (fun a₁ F₁ a₂ F₂ h1 h2 hne ξ hξ1 hξr hξ2 =>
      hξr ((hDelta a₁ F₁ a₂ F₂ h1 h2 hne).1 ▸ ZFSet.mem_inter.mpr ⟨hξ1, hξ2⟩))
  let W₄ := ZFSet.sep (fun p => ∀ a F, p = ZFSet.pair a F → ∀ ξ ∈ a, ξ ∉ aStar → ξ ∉ δ') W₃'
  change W₄ ∈ M at hW₄M
  change ¬ IsCountableIn M W₄ at hW₄Unc
  let HitF := ZFSet.sep (fun p => ∃ a F, p = ZFSet.pair a F ∧ ∃ β ∈ F, β ∉ FStar ∧ β ∈ δ') W₄
  have hHitFM : HitF ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ a F, ρ 0 = ZFSet.pair a F ∧ ∃ β ∈ F, β ∉ ρ 1 ∧ β ∈ ρ 2) :=
      PureDelta0.bex_pair 0 (PureDelta0.bex 0 ((PureDelta0.mem 0 4).not.and (PureDelta0.mem 0 5)))
    have hD1 := hRaw.toDefinable1 (M := M) [FStar, δ'] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl
      · exact hFStarM
      · exact TransitiveModel.trans h1M hδ'1)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      hW₄M
  have hHitFCnt : IsCountableIn M HitF := by
    have hδ'M : δ' ∈ M := TransitiveModel.trans h1M hδ'1
    let mF := ZFSet.sep (fun pr => ∃ p ∈ HitF, ∃ β ∈ δ', pr = ZFSet.pair p β ∧
        ∃ a F, p = ZFSet.pair a F ∧ β ∈ F ∧ β ∉ FStar ∧ ∀ β' ∈ β, β' ∈ F → β' ∈ FStar)
      (ZFSet.prod HitF δ')
    have hmFM : mF ∈ M := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ p ∈ ρ 1, ∃ β ∈ ρ 2, ρ 0 = ZFSet.pair p β ∧
            ∃ a F, p = ZFSet.pair a F ∧ β ∈ F ∧ β ∉ ρ 3 ∧ ∀ β' ∈ β, β' ∈ F → β' ∈ ρ 3) :=
        PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
          (PureDelta0.bex_pair 1 ((PureDelta0.mem 2 0).and ((PureDelta0.mem 2 7).not.and
            (PureDelta0.ball 2 ((PureDelta0.mem 0 1).imp (PureDelta0.mem 0 8))))))))
      have hD1 := hRaw.toDefinable1 (M := M) [HitF, δ', FStar] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl <;> assumption)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
        (TransitiveModel.prod_mem hHitFM hδ'M)
    refine isCountableIn_of_hasInjectionIn hHitFM hδ'M
      ⟨mF, hmFM, ⟨ZFSet.sep_subset, fun p hp => ?_⟩, fun p₁ hp₁ p₂ hp₂ β _ h1 h2 => ?_⟩
      (isCountableIn_of_mem_aleph1In hδ'1)
    · obtain ⟨_, a, F, rfl, β₀, hβ₀F, hβ₀r, hβ₀δ⟩ := ZFSet.mem_sep.mp hp
      let S : Set Ordinal.{u} := { rk | ∃ β ∈ δ', rk = β.rank ∧ β ∈ F ∧ β ∉ FStar }
      obtain ⟨β, hβδ, hβrk, hβF, hβr⟩ :=
        WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S
          ⟨β₀.rank, β₀, hβ₀δ, rfl, hβ₀F, hβ₀r⟩
      have hMin : ∀ β' ∈ β, β' ∈ F → β' ∈ FStar := fun β' hβ' hβ'F => by
        by_contra hβ'r
        exact WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) S
          ⟨β', (isOrdinal_aleph1In.mem hδ'1).isTransitive _ hβδ hβ', rfl, hβ'F, hβ'r⟩
          (hβrk ▸ ZFSet.rank_lt_of_mem hβ')
      refine ⟨β, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp, hβδ⟩, ZFSet.pair a F, hp,
        β, hβδ, rfl, a, F, rfl, hβF, hβr, hMin⟩, fun β' hβ' => ?_⟩
      obtain ⟨_, _, _, _, hβ'δ, hpeq, a', F', hpeq', hβ'F, hβ'r, hMin'⟩ := ZFSet.mem_sep.mp hβ'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpeq
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpeq'
      rcases ZFSet.IsOrdinal.mem_trichotomous ((isOrdinal_aleph1In.mem hδ'1).mem hβ'δ)
          ((isOrdinal_aleph1In.mem hδ'1).mem hβδ) with hlt | heq | hgt
      · exact (hβ'r (hMin β' hlt hβ'F)).elim
      · exact heq
      · exact (hβr (hMin' β hgt hβF)).elim
    · obtain ⟨_, _, _, _, _, hp1, a₁, F₁, rfl, hβF₁, hβr, _⟩ := ZFSet.mem_sep.mp h1
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1
      obtain ⟨_, _, _, _, _, hp2, a₂, F₂, rfl, hβF₂, _, _⟩ := ZFSet.mem_sep.mp h2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2
      by_contra hne
      have h1W := ZFSet.sep_subset (ZFSet.sep_subset hp₁)
      have h2W := ZFSet.sep_subset (ZFSet.sep_subset hp₂)
      exact hβr ((hDelta a₁ F₁ a₂ F₂ h1W h2W hne).2 ▸ ZFSet.mem_inter.mpr ⟨hβF₁, hβF₂⟩)
  have hExEta : ∃ pη ∈ W₄, pη ∉ HitF := by
    by_contra hAll; push Not at hAll
    exact hW₄Unc (isCountableIn_of_hasInjectionIn hW₄M hHitFM
      (hasInjectionIn_of_subset hW₄M hAll) hHitFCnt)
  obtain ⟨pη, hpηW₄, hpηNotHitF⟩ := hExEta
  have hpηW₃' := ZFSet.sep_subset hpηW₄
  obtain ⟨aη, _, Fη, _, rfl⟩ := ZFSet.mem_prod.mp (hW₃'Sub hpηW₃')
  exact ⟨aη, Fη, hpηW₃', (ZFSet.mem_sep.mp hpηW₄).2 aη Fη rfl,
    fun β hβFη hβNot hβδ' => hpηNotHitF (ZFSet.mem_sep.mpr
      ⟨hpηW₄, aη, Fη, rfl, β, hβFη, hβNot, hβδ'⟩)⟩

/-- An uncountable set `W₂` of conditions has two distinct compatible members if its first
coordinates are distinct and form a `Δ`-system with root `aStar`, and `F₁ ∩ F₂ = FStar` for the
second coordinates of any two members. The second coordinates may all be equal or form a
`Δ`-system. -/
private theorem ladderAvoid_ccc_delta_step {L W₂ aStar FStar : ZFSet.{u}}
    (hLM : L ∈ M)
    (hLFunc : ZFSet.IsFunc (limAleph1In M)
      (TransitiveModel.funsIn M ZFSet.omega.{u} (aleph1In M)) L)
    (hLad : ∀ α ∈ limAleph1In M, IsLadder α (apply L α))
    (hW₂M : W₂ ∈ M) (hW₂Sub : W₂ ⊆ (ladderAvoidPoset M hLM hLFunc).P)
    (hW₂Unc : ¬ IsCountableIn M W₂) (haStarM : aStar ∈ M) (hFStarM : FStar ∈ M)
    (hFStarSub : FStar ⊆ aleph1In M) (hFStarFin : IsFiniteIn M FStar)
    (hDelta : ∀ a₁ F₁ a₂ F₂, ZFSet.pair a₁ F₁ ∈ W₂ → ZFSet.pair a₂ F₂ ∈ W₂ →
      ZFSet.pair a₁ F₁ ≠ ZFSet.pair a₂ F₂ → a₁ ≠ a₂ ∧ a₁ ∩ a₂ = aStar ∧ F₁ ∩ F₂ = FStar) :
    ∃ p₁ ∈ W₂, ∃ p₂ ∈ W₂, p₁ ≠ p₂ ∧ (ladderAvoidPoset M hLM hLFunc).Compat p₁ p₂ := by
  have h1M : aleph1In M ∈ M := aleph1In_mem
  obtain ⟨δ₀, W₃', h, δ, hδ₀1, hδ₀Bound, hW₃'M, hW₃'Unc, hW₃'SubW₂, hW₃'Above, hW₃'NeRoot,
    _, hhInj, hδ1, hδBound⟩ := ladderAvoid_delta_thin_and_bound hLM hLFunc hW₂M hW₂Sub hW₂Unc
      haStarM hFStarM hFStarSub hFStarFin hDelta
  let δ' := insert δ δ
  have hδ'1 : δ' ∈ aleph1In M := isLimitOrdinal_aleph1In.2.2 δ hδ1
  obtain ⟨aη, Fη, hpηW₃', haηAbove, hFηAbove⟩ := ladderAvoid_delta_pick_above hLM hLFunc hW₃'M
    (fun p hp => hW₂Sub (hW₃'SubW₂ hp)) hW₃'Unc haStarM hFStarM hδ'1
    (fun a₁ F₁ a₂ F₂ h1 h2 hne => (hDelta a₁ F₁ a₂ F₂ (hW₃'SubW₂ h1) (hW₃'SubW₂ h2) hne).2)
  have hpηW₂ : ZFSet.pair aη Fη ∈ W₂ := hW₃'SubW₂ hpηW₃'
  obtain ⟨haη, hFη⟩ := ZFSet.pair_mem_prod.mp (hW₂Sub hpηW₂)
  obtain ⟨haηM, haη1, haηFin⟩ := (mem_finSubsetsIn h1M).mp haη
  obtain ⟨hFηM, hFηL, hFηFin⟩ := (mem_finSubsetsIn limAleph1In_mem).mp hFη
  have hFηDiffFin : IsFiniteIn M (Fη \ FStar) := isFiniteIn_of_subset
    (TransitiveModel.sdiff_mem hFηM hFStarM) hFηM (fun _ h => (ZFSet.mem_sdiff.mp h).1) hFηFin
  obtain ⟨m, gF, _, hgFInj, hgFSurj⟩ := hFηDiffFin
  -- Meta-level `Fin (K + 1)` pigeonhole on the initial segments `L(β_i) ↾ k_i` below `δ`.
  let βOf : Fin m → ZFSet.{u} := fun i => apply gF (zfNat i.val)
  have hβMem : ∀ i : Fin m, βOf i ∈ Fη \ FStar := fun i =>
    apply_mem_codomain hgFInj.1 (zfNat_mem_iff.mpr i.isLt)
  have hδLtβ : ∀ i : Fin m, δ ∈ βOf i := by
    intro i
    obtain ⟨hβFη, hβNotStar⟩ := ZFSet.mem_sdiff.mp (hβMem i)
    have hβ1 : βOf i ∈ aleph1In M := ZFSet.sep_subset (hFηL hβFη)
    have hNotInδ' : βOf i ∉ δ' := hFηAbove (βOf i) hβFη hβNotStar
    rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph1In.mem hδ1)
        (isOrdinal_aleph1In.mem hβ1) with hlt | heq | hgt
    · exact hlt
    · exact (hNotInδ' (heq ▸ ZFSet.mem_insert _ _)).elim
    · exact (hNotInδ' (ZFSet.mem_insert_of_mem _ hgt)).elim
  have hExK : ∀ i : Fin m, ∃ k : ℕ, δ ∈ apply (apply L (βOf i)) (zfNat k) := by
    intro i
    have hβLim : βOf i ∈ limAleph1In M := hFηL (ZFSet.mem_sdiff.mp (hβMem i)).1
    obtain ⟨nW, hnW, hδn⟩ := (hLad (βOf i) hβLim).2.2.2 δ (hδLtβ i)
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hnW
    exact ⟨k, hδn⟩
  let kOf : Fin m → ℕ := fun i => Classical.choose (hExK i)
  have hkOfSpec : ∀ i : Fin m, δ ∈ apply (apply L (βOf i)) (zfNat (kOf i)) :=
    fun i => Classical.choose_spec (hExK i)
  let K : ℕ := Finset.univ.sum kOf
  have hUnpack : ∀ n : ℕ, ∃ a F, ZFSet.pair (zfNat n) (ZFSet.pair a F) ∈ h ∧
      ZFSet.pair a F ∈ W₃' := by
    intro n
    obtain ⟨p, hnp, _⟩ := hhInj.1.2 (zfNat n) (omega_subset_aleph1In (zfNat_mem_omega n))
    have hpW₃' := (ZFSet.pair_mem_prod.mp (hhInj.1.1 hnp)).2
    obtain ⟨a, _, F, _, rfl⟩ := ZFSet.mem_prod.mp (hW₂Sub (hW₃'SubW₂ hpW₃'))
    exact ⟨a, F, hnp, hpW₃'⟩
  let aOf : ℕ → ZFSet.{u} := fun n => Classical.choose (hUnpack n)
  let FOf : ℕ → ZFSet.{u} := fun n => Classical.choose (Classical.choose_spec (hUnpack n))
  have hOfSpec : ∀ n : ℕ, ZFSet.pair (zfNat n) (ZFSet.pair (aOf n) (FOf n)) ∈ h ∧
      ZFSet.pair (aOf n) (FOf n) ∈ W₃' :=
    fun n => Classical.choose_spec (Classical.choose_spec (hUnpack n))
  have hExGoodN : ∃ n : Fin (K + 1), ∀ i : Fin m, ∀ j : Fin (kOf i),
      apply (apply L (βOf i)) (zfNat j.val) ∈ aOf n.val →
      apply (apply L (βOf i)) (zfNat j.val) ∈ aStar := by
    by_contra hAllHit; push Not at hAllHit
    let φ : Fin (K + 1) → Σ i : Fin m, Fin (kOf i) := fun n =>
      ⟨Classical.choose (hAllHit n), Classical.choose (Classical.choose_spec (hAllHit n))⟩
    have hφSpec : ∀ n : Fin (K + 1),
        apply (apply L (βOf (φ n).1)) (zfNat (φ n).2.val) ∈ aOf n.val ∧
        apply (apply L (βOf (φ n).1)) (zfNat (φ n).2.val) ∉ aStar :=
      fun n => Classical.choose_spec (Classical.choose_spec (hAllHit n))
    have hφInj : Function.Injective φ := by
      intro n₁ n₂ hEq
      by_contra hne
      have hValEq : apply (apply L (βOf (φ n₁).1)) (zfNat (φ n₁).2.val) =
          apply (apply L (βOf (φ n₂).1)) (zfNat (φ n₂).2.val) := by rw [hEq]
      have hPne : ZFSet.pair (aOf n₁.val) (FOf n₁.val) ≠
          ZFSet.pair (aOf n₂.val) (FOf n₂.val) := by
        intro hpEq
        exact hne (Fin.ext (zfNat_injective (hhInj.2 (zfNat n₁.val)
          (omega_subset_aleph1In (zfNat_mem_omega _)) (zfNat n₂.val)
          (omega_subset_aleph1In (zfNat_mem_omega _)) (ZFSet.pair (aOf n₁.val) (FOf n₁.val))
          (hOfSpec n₁.val).2 (hOfSpec n₁.val).1 (hpEq ▸ (hOfSpec n₂.val).1))))
      have h1W₂ := hW₃'SubW₂ (hOfSpec n₁.val).2
      have h2W₂ := hW₃'SubW₂ (hOfSpec n₂.val).2
      exact (hφSpec n₁).2 ((hDelta _ _ _ _ h1W₂ h2W₂ hPne).2.1 ▸
        ZFSet.mem_inter.mpr ⟨(hφSpec n₁).1, hValEq ▸ (hφSpec n₂).1⟩)
    have hCard := Fintype.card_le_of_injective φ hφInj
    simp only [Fintype.card_fin, Fintype.card_sigma] at hCard
    change K + 1 ≤ K at hCard
    omega
  obtain ⟨n, hnGood⟩ := hExGoodN
  let an := aOf n.val
  let Fn := FOf n.val
  have hpnW₃' : ZFSet.pair an Fn ∈ W₃' := (hOfSpec n.val).2
  have hpnW₂ : ZFSet.pair an Fn ∈ W₂ := hW₃'SubW₂ hpnW₃'
  obtain ⟨han, hFn⟩ := ZFSet.pair_mem_prod.mp (hW₂Sub hpnW₂)
  obtain ⟨hanM, han1, hanFin⟩ := (mem_finSubsetsIn h1M).mp han
  obtain ⟨hFnM, hFnL, hFnFin⟩ := (mem_finSubsetsIn limAleph1In_mem).mp hFn
  have hpNe : ZFSet.pair an Fn ≠ ZFSet.pair aη Fη := by
    intro hEq
    obtain ⟨haEq, _⟩ := ZFSet.pair_inj.mp hEq
    have haηNe : aη ≠ aStar := fun h => hW₃'NeRoot Fη (h ▸ hpηW₃')
    have hStarSub : aStar ⊆ aη := by
      have hExOther : ∃ p' ∈ W₂, p' ≠ ZFSet.pair aη Fη := by
        by_contra hno; push Not at hno
        have hEq2 : W₂ = {ZFSet.pair aη Fη} := ZFSet.ext fun z =>
          ⟨fun hz => ZFSet.mem_singleton.mpr (hno z hz),
           fun hz => (ZFSet.mem_singleton.mp hz) ▸ hpηW₂⟩
        exact hW₂Unc (hEq2 ▸ isCountableIn_singleton (TransitiveModel.trans hW₂M hpηW₂))
      obtain ⟨p', hp'W₂, hp'ne⟩ := hExOther
      obtain ⟨a', _, F', _, rfl⟩ := ZFSet.mem_prod.mp (hW₂Sub hp'W₂)
      intro ξ hξ
      rw [← (hDelta aη Fη a' F' hpηW₂ hp'W₂ hp'ne.symm).2.1] at hξ
      exact (ZFSet.mem_inter.mp hξ).1
    have hExξ : ∃ ξ ∈ aη, ξ ∉ aStar := by
      by_contra hno; push Not at hno
      exact haηNe (ZFSet.ext fun ξ => ⟨fun h => hno ξ h, fun h => hStarSub h⟩)
    obtain ⟨ξ, hξaη, hξNotStar⟩ := hExξ
    have hξδ : ξ ∈ δ := hδBound (zfNat n.val) (zfNat_mem_omega _) an Fn (hOfSpec n.val).1 ξ
      (Or.inl (haEq ▸ hξaη))
    exact haηAbove ξ hξaη hξNotStar (ZFSet.mem_insert_of_mem _ hξδ)
  have haUMem : an ∪ aη ∈ finSubsetsIn M (aleph1In M) := (mem_finSubsetsIn h1M).mpr
    ⟨TransitiveModel.union_mem hanM haηM,
     fun ξ hξ => (ZFSet.mem_union.mp hξ).elim (fun h1 => han1 h1) (fun h2 => haη1 h2),
     isFiniteIn_union hanM haηM hanFin haηFin⟩
  have hFUMem : Fn ∪ Fη ∈ finSubsetsIn M (limAleph1In M) := (mem_finSubsetsIn limAleph1In_mem).mpr
    ⟨TransitiveModel.union_mem hFnM hFηM,
     fun α hα => (ZFSet.mem_union.mp hα).elim (fun h1 => hFnL h1) (fun h2 => hFηL h2),
     isFiniteIn_union hFnM hFηM hFnFin hFηFin⟩
  refine ⟨ZFSet.pair an Fn, hpnW₂, ZFSet.pair aη Fη, hpηW₂, hpNe,
    ZFSet.pair (an ∪ aη) (Fn ∪ Fη), ZFSet.pair_mem_prod.mpr ⟨haUMem, hFUMem⟩,
    (ladderAvoidPoset_le_iff hLM hLFunc haUMem hFUMem han hFn).mpr
      ⟨fun _ h => ZFSet.mem_union.mpr (Or.inl h), fun _ h => ZFSet.mem_union.mpr (Or.inl h),
       fun ξ hξU hξNotn α hαFn k hkW hPair => ?_⟩,
    (ladderAvoidPoset_le_iff hLM hLFunc haUMem hFUMem haη hFη).mpr
      ⟨fun _ h => ZFSet.mem_union.mpr (Or.inr h), fun _ h => ZFSet.mem_union.mpr (Or.inr h),
       fun ξ hξU hξNotη β hβFη k hkW hPair => ?_⟩⟩
  · have hξaη : ξ ∈ aη := (ZFSet.mem_union.mp hξU).resolve_left hξNotn
    have hξNotStar : ξ ∉ aStar := fun h =>
      hξNotn (ZFSet.mem_inter.mp ((hDelta an Fn aη Fη hpnW₂ hpηW₂ hpNe).2.1.symm ▸ h)).1
    have hαδ : α ∈ δ := hδBound (zfNat n.val) (zfNat_mem_omega _) an Fn (hOfSpec n.val).1 α
      (Or.inr hαFn)
    have hξα : ξ ∈ α := (ZFSet.pair_mem_prod.mp ((hLad α (hFnL hαFn)).2.1.1 hPair)).2
    exact haηAbove ξ hξaη hξNotStar
      (ZFSet.mem_insert_of_mem _ ((isOrdinal_aleph1In.mem hδ1).isTransitive.mem_trans hξα hαδ))
  · have hξan : ξ ∈ an := (ZFSet.mem_union.mp hξU).resolve_right hξNotη
    have hξNotStar : ξ ∉ aStar := fun h =>
      hξNotη (ZFSet.mem_inter.mp ((hDelta an Fn aη Fη hpnW₂ hpηW₂ hpNe).2.1.symm ▸ h)).2
    have hβLim : β ∈ limAleph1In M := hFηL hβFη
    by_cases hβStar : β ∈ FStar
    · have hβδ₀ : β ∈ δ₀ := hδ₀Bound β hβStar
      have hξβ : ξ ∈ β := (ZFSet.pair_mem_prod.mp ((hLad β hβLim).2.1.1 hPair)).2
      exact hW₃'Above an Fn hpnW₃' ξ hξan hξNotStar
        ((isOrdinal_aleph1In.mem hδ₀1).isTransitive.mem_trans hξβ hβδ₀)
    · obtain ⟨iW, hiW, hgi⟩ := hgFSurj.2 β (ZFSet.mem_sdiff.mpr ⟨hβFη, hβStar⟩)
      obtain ⟨iv, rfl⟩ := mem_omega_iff.mp
        (isOrdinal_omega.isTransitive _ (zfNat_mem_omega m) hiW)
      let i : Fin m := ⟨iv, zfNat_mem_iff.mp hiW⟩
      have hβEq : β = βOf i := (apply_eq_of_mem (isFunction_of_isFunc hgFInj.1) hgi).symm
      obtain ⟨j, rfl⟩ := mem_omega_iff.mp hkW
      have hξEq : ξ = apply (apply L (βOf i)) (zfNat j) :=
        (apply_eq_of_mem (isFunction_of_isFunc (hLad (βOf i) (hβEq ▸ hβLim)).2.1)
          (hβEq ▸ hPair)).symm
      by_cases hjk : j < kOf i
      · exact hξNotStar (hξEq ▸ hnGood i ⟨j, hjk⟩ (hξEq ▸ hξan))
      · have hMono : ∀ d : ℕ, apply (apply L (βOf i)) (zfNat (kOf i)) ⊆
            apply (apply L (βOf i)) (zfNat (kOf i + d)) := by
          intro d; induction d with
          | zero => exact fun _ h => h
          | succ d ih =>
            have hStep := (hLad (βOf i) (hβEq ▸ hβLim)).2.2.1 (zfNat (kOf i + d))
              (zfNat_mem_omega _)
            have hOrd := (isOrdinal_aleph1In.mem (ZFSet.sep_subset (hβEq ▸ hβLim))).mem
              (apply_mem_codomain (hLad (βOf i) (hβEq ▸ hβLim)).2.1
                (zfNat_mem_omega (kOf i + d + 1)))
            exact fun z hz => hOrd.isTransitive _ hStep (ih hz)
        have hδξ : δ ∈ ξ := by
          rw [hξEq, show j = kOf i + (j - kOf i) by omega]
          exact hMono (j - kOf i) (hkOfSpec i)
        have hξδ : ξ ∈ δ := hδBound (zfNat n.val) (zfNat_mem_omega _) an Fn (hOfSpec n.val).1 ξ
          (Or.inl hξan)
        exact ZFSet.mem_asymm hξδ hδξ

/-- Let `W ∈ M` contain for each `a` in an uncountable set `A₁ ∈ M` some pair `(a, F)`. Then some
uncountable `W₁ ⊆ W` in `M` contains at most one such pair for each `a`, and only pairs with
`a ∈ A₁`. -/
private theorem ladderAvoid_pick_section {W A₁ : ZFSet.{u}}
    (hWM : W ∈ M) (hA₁M : A₁ ∈ M) (hA₁Unc : ¬ IsCountableIn M A₁)
    (hEx : ∀ a ∈ A₁, ∃ F, ZFSet.pair a F ∈ W) :
    ∃ W₁ ∈ M, W₁ ⊆ W ∧ ¬ IsCountableIn M W₁ ∧
      (∀ a₁ F₁ a₂ F₂, ZFSet.pair a₁ F₁ ∈ W₁ → ZFSet.pair a₂ F₂ ∈ W₁ → a₁ = a₂ → F₁ = F₂) ∧
      (∀ p ∈ W₁, ∃ a ∈ A₁, ∃ F, p = ZFSet.pair a F) := by
  obtain ⟨γ, hγM, hγOrd, e, heM, heSurj⟩ := TransitiveModel.choice hWM
  let W₁ := ZFSet.sep (fun p => ∃ a ∈ A₁, ∃ F, p = ZFSet.pair a F ∧
      ∃ ξ ∈ γ, ZFSet.pair ξ p ∈ e ∧
        ∀ ξ' ∈ ξ, ∀ p' ∈ W, ZFSet.pair ξ' p' ∈ e → ∀ a' F', p' = ZFSet.pair a' F' → a' ≠ a) W
  have hW₁M : W₁ ∈ M := by
    -- Env: `0=p, 1=A₁, 2=γ, 3=e, 4=W`
    have hRaw2 : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ a F, ρ 0 = ZFSet.pair a F ∧ a ∈ ρ 1 ∧ ∃ ξ ∈ ρ 2, ZFSet.pair ξ (ρ 0) ∈ ρ 3 ∧
          ∀ ξ' ∈ ξ, ∀ p' ∈ ρ 4, ZFSet.pair ξ' p' ∈ ρ 3 →
            ¬ ∃ a' F', p' = ZFSet.pair a' F' ∧ a' = a) :=
      PureDelta0.bex_pair 0 ((PureDelta0.mem 1 3).and (PureDelta0.bex 4
        ((PureDelta0.pair_mem 0 3 6).and (PureDelta0.ball 0 (PureDelta0.ball 8
          ((PureDelta0.pair_mem 1 0 8).imp (PureDelta0.bex_pair 0 (PureDelta0.eq 1 6)).not))))))
    have hD1 := hRaw2.toDefinable1 (M := M) [A₁, γ, e, W] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
      constructor
      · rintro ⟨a, F, hp, ha, ξ, hξ, hξp, hMin⟩
        exact ⟨a, ha, F, hp, ξ, hξ, hξp, fun ξ' hξ' p' hp' hξ'p' a' F' hp'Eq ha' =>
          hMin ξ' hξ' p' hp' hξ'p' ⟨a', F', hp'Eq, ha'⟩⟩
      · rintro ⟨a, ha, F, hp, ξ, hξ, hξp, hMin⟩
        exact ⟨a, F, hp, ha, ξ, hξ, hξp, fun ξ' hξ' p' hp' hξ'p' ⟨a', F', hp'Eq, ha'⟩ =>
          hMin ξ' hξ' p' hp' hξ'p' a' F' hp'Eq ha'⟩) hWM
  have hUniq : ∀ a₁ F₁ a₂ F₂,
      ZFSet.pair a₁ F₁ ∈ W₁ → ZFSet.pair a₂ F₂ ∈ W₁ → a₁ = a₂ → F₁ = F₂ := by
    rintro a F₁ _ F₂ h1 h2 rfl
    obtain ⟨h1W, _, _, _, hp1, ξ₁, hξ₁, he1, hMin1⟩ := ZFSet.mem_sep.mp h1
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1
    obtain ⟨h2W, _, _, _, hp2, ξ₂, hξ₂, he2, hMin2⟩ := ZFSet.mem_sep.mp h2
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2
    rcases ZFSet.IsOrdinal.mem_trichotomous (hγOrd.mem hξ₁) (hγOrd.mem hξ₂) with hlt | heq | hgt
    · exact (hMin2 ξ₁ hlt _ h1W he1 a F₁ rfl rfl).elim
    · exact (ZFSet.pair_inj.mp ((isFunction_of_isFunc heSurj.1).2 ξ₁ _ _ he1 (heq ▸ he2))).2
    · exact (hMin1 ξ₂ hgt _ h2W he2 a F₂ rfl rfl).elim
  -- `A₁` injects into `W₁` via `a ↦ unique (a, F) ∈ W₁`, so `W₁` is uncountable!
  have hA₁InjW₁ : HasInjectionIn M A₁ W₁ := by
    let s := ZFSet.sep (fun pr => ∃ a ∈ A₁, ∃ p ∈ W₁, pr = ZFSet.pair a p ∧ ∃ F, p = ZFSet.pair a F)
      (ZFSet.prod A₁ W₁)
    have hsM : s ∈ M := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ a ∈ ρ 1, ∃ p ∈ ρ 2, ρ 0 = ZFSet.pair a p ∧ ∃ a' F, p = ZFSet.pair a' F ∧ a' = a) :=
        PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
          (PureDelta0.bex_pair 0 (PureDelta0.eq 1 3))))
      have hD1 := hRaw.toDefinable1 (M := M) [A₁, W₁] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl <;> assumption)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
        refine exists_congr fun a => and_congr_right fun _ => exists_congr fun p =>
          and_congr_right fun _ => and_congr_right fun _ =>
          ⟨fun ⟨a', F, hp, ha'⟩ => ⟨F, ha' ▸ hp⟩, fun ⟨F, hp⟩ => ⟨a, F, hp, rfl⟩⟩)
        (TransitiveModel.prod_mem hA₁M hW₁M)
    refine ⟨s, hsM, ⟨ZFSet.sep_subset, fun a ha => ?_⟩, fun a₁ _ a₂ _ p _ h1 h2 => ?_⟩
    · obtain ⟨F₀, hF₀W⟩ := hEx a ha
      obtain ⟨ξ₀, hξ₀γ, he₀⟩ := heSurj.2 (ZFSet.pair a F₀) hF₀W
      let S : Set Ordinal.{u} := { rk | ∃ ξ ∈ γ, rk = ξ.rank ∧ ∃ F, ZFSet.pair a F ∈ W ∧
        ZFSet.pair ξ (ZFSet.pair a F) ∈ e }
      obtain ⟨ξ, hξγ, hξrk, F, hFW, hξe⟩ :=
        WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S
          ⟨ξ₀.rank, ξ₀, hξ₀γ, rfl, F₀, hF₀W, he₀⟩
      have hMin : ∀ ξ' ∈ ξ, ∀ p' ∈ W, ZFSet.pair ξ' p' ∈ e →
          ∀ a' F', p' = ZFSet.pair a' F' → a' ≠ a := by
        rintro ξ' hξ' _ hp'W hξ'e _ F' rfl rfl
        exact WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) S
          ⟨ξ', hγOrd.isTransitive _ hξγ hξ', rfl, F', hp'W, hξ'e⟩
          (hξrk ▸ ZFSet.rank_lt_of_mem hξ')
      have hpW₁ : ZFSet.pair a F ∈ W₁ := ZFSet.mem_sep.mpr ⟨hFW, a, ha, F, rfl, ξ, hξγ, hξe, hMin⟩
      refine ⟨ZFSet.pair a F, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨ha, hpW₁⟩,
        a, ha, ZFSet.pair a F, hpW₁, rfl, F, rfl⟩, fun p' hp' => ?_⟩
      obtain ⟨_, _, _, _, hp'W₁, hpEq, F', rfl⟩ := ZFSet.mem_sep.mp hp'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpEq
      rw [hUniq a F' a F hp'W₁ hpW₁ rfl]
    · obtain ⟨_, _, _, _, _, hp1, F₁, hp1'⟩ := ZFSet.mem_sep.mp h1
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1
      obtain ⟨_, _, _, _, _, hp2, F₂, hp2'⟩ := ZFSet.mem_sep.mp h2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2
      exact (ZFSet.pair_inj.mp (hp1'.symm.trans hp2')).1
  exact ⟨W₁, hW₁M, ZFSet.sep_subset,
    fun hCnt => hA₁Unc (isCountableIn_of_hasInjectionIn hA₁M hW₁M hA₁InjW₁ hCnt), hUniq,
    fun p hp => let ⟨_, a, ha, F, hpEq, _⟩ := ZFSet.mem_sep.mp hp; ⟨a, ha, F, hpEq⟩⟩

/-- If `A₁` is a `Δ`-system and the second coordinates of `W₁`, a set of conditions with at most one
`F` for each `a ∈ A₁`, form an uncountable set, then `W₁` has two distinct compatible members. -/
private theorem ladderAvoid_ccc_uncountable_F {L W₁ A₁ aStar sndW₁ FSet : ZFSet.{u}}
    (hLM : L ∈ M)
    (hLFunc : ZFSet.IsFunc (limAleph1In M)
      (TransitiveModel.funsIn M ZFSet.omega.{u} (aleph1In M)) L)
    (hLad : ∀ α ∈ limAleph1In M, IsLadder α (apply L α))
    (hW₁M : W₁ ∈ M) (hW₁Sub : W₁ ⊆ (ladderAvoidPoset M hLM hLFunc).P)
    (hA₁M : A₁ ∈ M) (haStarM : aStar ∈ M) (hFSetM : FSet ∈ M) (hFCnt : ¬ IsCountableIn M FSet)
    (hFSetFin : ∀ F ∈ FSet, IsFiniteIn M F) (hFSetSub1 : ∀ F ∈ FSet, F ⊆ aleph1In M)
    (hFSetEx : ∀ F ∈ FSet, ∃ a, ZFSet.pair a F ∈ W₁)
    (hW₁Uniq : ∀ a₁ F₁ a₂ F₂, ZFSet.pair a₁ F₁ ∈ W₁ → ZFSet.pair a₂ F₂ ∈ W₁ → a₁ = a₂ → F₁ = F₂)
    (hW₁Spec : ∀ p ∈ W₁, ∃ a ∈ A₁, ∃ F, p = ZFSet.pair a F)
    (hARoot : ∀ a₁ ∈ A₁, ∀ a₂ ∈ A₁, a₁ ≠ a₂ → a₁ ∩ a₂ = aStar) :
    ∃ p₁ ∈ W₁, ∃ p₂ ∈ W₁, p₁ ≠ p₂ ∧ (ladderAvoidPoset M hLM hLFunc).Compat p₁ p₂ := by
  let _ := sndW₁
  obtain ⟨F₁, hF₁M, hF₁Sub, hF₁Unc, FStar, hFStarM, hFRoot⟩ :=
    delta_system_lemma hFSetM hFCnt hFSetFin
  let W₁Swap := ZFSet.sep (fun q => ∃ a F, ZFSet.pair a F ∈ W₁ ∧ q = ZFSet.pair F a)
    (ZFSet.prod FSet A₁)
  have hSwapM : W₁Swap ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ F a, ρ 0 = ZFSet.pair F a ∧ ZFSet.pair a F ∈ ρ 1) :=
      PureDelta0.bex_pair 0 (PureDelta0.pair_mem 0 1 3)
    have hD1 := hRaw.toDefinable1 (M := M) [W₁] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz; exact hz ▸ hW₁M)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero]
      exact ⟨fun ⟨F, a, hp, hm⟩ => ⟨a, F, hm, hp⟩, fun ⟨a, F, hm, hp⟩ => ⟨F, a, hp, hm⟩⟩)
      (TransitiveModel.prod_mem hFSetM hA₁M)
  obtain ⟨W₂Swap, hW₂SwapM, hW₂SwapSub, hW₂SwapUnc, hW₂SwapUniq, hW₂SwapSpec⟩ :=
    ladderAvoid_pick_section hSwapM hF₁M hF₁Unc fun F hF => by
      obtain ⟨a, hpW₁⟩ := hFSetEx F (hF₁Sub hF)
      obtain ⟨a', ha'A, _, hp'⟩ := hW₁Spec _ hpW₁
      have haA : a ∈ A₁ := (ZFSet.pair_inj.mp hp').1 ▸ ha'A
      exact ⟨a, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hF₁Sub hF, haA⟩, a, F, hpW₁, rfl⟩⟩
  let W₂ := ZFSet.sep (fun p => ∃ a F, p = ZFSet.pair a F ∧ ZFSet.pair F a ∈ W₂Swap) W₁
  have hW₂M : W₂ ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ a F, ρ 0 = ZFSet.pair a F ∧ ZFSet.pair F a ∈ ρ 1) :=
      PureDelta0.bex_pair 0 (PureDelta0.pair_mem 0 1 3)
    have hD1 := hRaw.toDefinable1 (M := M) [W₂Swap] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz; exact hz ▸ hW₂SwapM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero]) hW₁M
  have hSwapInj : HasInjectionIn M W₂Swap W₂ := by
    let sw := ZFSet.sep (fun pr => ∃ q ∈ W₂Swap, ∃ p ∈ W₂, pr = ZFSet.pair q p ∧
        ∃ a F, q = ZFSet.pair F a ∧ p = ZFSet.pair a F) (ZFSet.prod W₂Swap W₂)
    have hswM : sw ∈ M := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ q ∈ ρ 1, ∃ p ∈ ρ 2, ρ 0 = ZFSet.pair q p ∧
            ∃ F a, q = ZFSet.pair F a ∧ p = ZFSet.pair a F) :=
        PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
          (PureDelta0.bex_pair 1 (PureDelta0.isPair 0 1 2))))
      have hD1 := hRaw.toDefinable1 (M := M) [W₂Swap, W₂] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl <;> assumption)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
        simp only [envCons_zero, envCons_succ, envOfList,
          List.getD_cons_zero, List.getD_cons_succ]
        refine exists_congr fun q => and_congr_right fun _ => exists_congr fun p =>
          and_congr_right fun _ => and_congr_right fun _ =>
          ⟨fun ⟨F, a, hq, hp⟩ => ⟨a, F, hq, hp⟩, fun ⟨a, F, hq, hp⟩ => ⟨F, a, hq, hp⟩⟩)
        (TransitiveModel.prod_mem hW₂SwapM hW₂M)
    refine ⟨sw, hswM, ⟨ZFSet.sep_subset, fun q hq => ?_⟩, fun q₁ _ q₂ _ p _ h1 h2 => ?_⟩
    · obtain ⟨_, a, F, hW₁m, rfl⟩ := ZFSet.mem_sep.mp (hW₂SwapSub hq)
      have hpW₂ : ZFSet.pair a F ∈ W₂ := ZFSet.mem_sep.mpr ⟨hW₁m, a, F, rfl, hq⟩
      refine ⟨ZFSet.pair a F, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hq, hpW₂⟩,
        ZFSet.pair F a, hq, ZFSet.pair a F, hpW₂, rfl, a, F, rfl, rfl⟩, fun p' hp' => ?_⟩
      obtain ⟨_, _, _, _, _, hpEq, a', F', hq', rfl⟩ := ZFSet.mem_sep.mp hp'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpEq
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hq'; rfl
    · obtain ⟨_, _, _, _, _, hp1, a₁, F₁', hq1, hp1'⟩ := ZFSet.mem_sep.mp h1
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1
      obtain ⟨_, _, _, _, _, hp2, a₂, F₂', hq2, hp2'⟩ := ZFSet.mem_sep.mp h2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hp1'.symm.trans hp2')
      exact hq1.trans hq2.symm
  have hW₂Unc : ¬ IsCountableIn M W₂ := fun hCnt =>
    hW₂SwapUnc (isCountableIn_of_hasInjectionIn hW₂SwapM hW₂M hSwapInj hCnt)
  have hFStarSubF : ∃ F ∈ F₁, FStar ⊆ F := by
    have hEx2 : ∃ F ∈ F₁, ∃ F' ∈ F₁, F ≠ F' := by
      rcases ZFSet.eq_empty_or_nonempty F₁ with h0 | ⟨F, hF⟩
      · exact (hF₁Unc (h0 ▸ isCountableIn_empty)).elim
      · by_contra hno; push Not at hno
        have hEq : F₁ = {F} := ZFSet.ext fun z =>
          ⟨fun hz => ZFSet.mem_singleton.mpr (hno F hF z hz).symm,
           fun hz => (ZFSet.mem_singleton.mp hz) ▸ hF⟩
        exact hF₁Unc (hEq ▸ isCountableIn_singleton (TransitiveModel.trans hF₁M hF))
    obtain ⟨F, hF, F', hF', hne⟩ := hEx2
    exact ⟨F, hF, fun x hx => (ZFSet.mem_inter.mp ((hFRoot F hF F' hF' hne).symm ▸ hx)).1⟩
  obtain ⟨F₀, hF₀F₁, hFStarSubF₀⟩ := hFStarSubF
  obtain ⟨p₁, hp₁, p₂, hp₂, hne, hCompat⟩ := ladderAvoid_ccc_delta_step hLM hLFunc hLad hW₂M
    (fun p hp => hW₁Sub (ZFSet.sep_subset hp)) hW₂Unc haStarM hFStarM
    (fun α hα => hFSetSub1 F₀ (hF₁Sub hF₀F₁) (hFStarSubF₀ hα))
    (isFiniteIn_of_subset hFStarM (TransitiveModel.trans hF₁M hF₀F₁) hFStarSubF₀
      (hFSetFin F₀ (hF₁Sub hF₀F₁)))
    (fun a₁ F₁' a₂ F₂' h1 h2 hpne => by
      obtain ⟨h1W₁, _, _, hp1', h1Sw⟩ := ZFSet.mem_sep.mp h1
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1'
      obtain ⟨h2W₁, _, _, hp2', h2Sw⟩ := ZFSet.mem_sep.mp h2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2'
      have haNe : a₁ ≠ a₂ := fun h => hpne (by rw [h, hW₁Uniq a₁ F₁' a₂ F₂' h1W₁ h2W₁ h])
      have hFNe : F₁' ≠ F₂' := fun h => hpne (by rw [h, hW₂SwapUniq F₁' a₁ F₂' a₂ h1Sw h2Sw h])
      obtain ⟨a₁', ha₁'A, _, hp1a⟩ := hW₁Spec _ h1W₁
      obtain ⟨a₂', ha₂'A, _, hp2a⟩ := hW₁Spec _ h2W₁
      obtain ⟨F₁'', hF₁''F, _, hp1F⟩ := hW₂SwapSpec _ h1Sw
      obtain ⟨F₂'', hF₂''F, _, hp2F⟩ := hW₂SwapSpec _ h2Sw
      exact ⟨haNe,
        hARoot a₁ ((ZFSet.pair_inj.mp hp1a).1 ▸ ha₁'A) a₂
          ((ZFSet.pair_inj.mp hp2a).1 ▸ ha₂'A) haNe,
        hFRoot F₁' ((ZFSet.pair_inj.mp hp1F).1 ▸ hF₁''F) F₂'
          ((ZFSet.pair_inj.mp hp2F).1 ▸ hF₂''F) hFNe⟩)
  exact ⟨p₁, ZFSet.sep_subset hp₁, p₂, ZFSet.sep_subset hp₂, hne, hCompat⟩

/-- `ladderAvoidPoset M hLM hLFunc` has the countable chain condition inside `M`. -/
theorem ladderAvoidPoset_hasCCC {L : ZFSet.{u}} (hLM : L ∈ M)
    (hLFunc : ZFSet.IsFunc (limAleph1In M)
      (TransitiveModel.funsIn M ZFSet.omega.{u} (aleph1In M)) L)
    (hLad : ∀ α ∈ limAleph1In M, IsLadder α (apply L α)) :
    HasCCC M (ladderAvoidPoset M hLM hLFunc) := by
  intro W hWM ⟨hWSub, hWAnti⟩
  by_contra hWUnc
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have hF1M := finSubsetsIn_mem (M := M) h1M
  have hFLM := finSubsetsIn_mem (M := M) limAleph1In_mem
  let fstW := ZFSet.sep (fun pr => ∃ p ∈ W, ∃ a ∈ finSubsetsIn M (aleph1In M),
      pr = ZFSet.pair p a ∧ ∃ F, p = ZFSet.pair a F) (ZFSet.prod W (finSubsetsIn M (aleph1In M)))
  have hFstWM : fstW ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ p ∈ ρ 1, ∃ a ∈ ρ 2, ρ 0 = ZFSet.pair p a ∧ ∃ a' F, p = ZFSet.pair a' F ∧ a' = a) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex_pair 1 (PureDelta0.eq 1 2))))
    have hD1 := hRaw.toDefinable1 (M := M) [W, finSubsetsIn M (aleph1In M)] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
      refine exists_congr fun p => and_congr_right fun _ => exists_congr fun a =>
        and_congr_right fun _ => and_congr_right fun _ =>
        ⟨fun ⟨a', F, hp, ha'⟩ => ⟨F, ha' ▸ hp⟩, fun ⟨F, hp⟩ => ⟨a, F, hp, rfl⟩⟩)
      (TransitiveModel.prod_mem hWM hF1M)
  have hFstFunc : ZFSet.IsFunc W (ran fstW) fstW := by
    refine ⟨fun z hz => ?_, fun p hp => ?_⟩
    · obtain ⟨p, hp, a, _, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.mem_sep.mp hz).1
      exact ZFSet.pair_mem_prod.mpr ⟨hp, mem_ran.mpr ⟨p, hz⟩⟩
    · obtain ⟨a, ha, F, _, rfl⟩ := ZFSet.mem_prod.mp (hWSub hp)
      refine ⟨a, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp, ha⟩, ZFSet.pair a F, hp, a, ha,
        rfl, F, rfl⟩, fun a' ha' => ?_⟩
      obtain ⟨_, _, _, _, _, hp', F', hp''⟩ := ZFSet.mem_sep.mp ha'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
      exact (ZFSet.pair_inj.mp hp'').1.symm
  let ASet := ran fstW
  have hASetM : ASet ∈ M := ran_mem hFstWM
  by_cases hACnt : IsCountableIn M ASet
  · obtain ⟨a, haA, hFibUnc⟩ :=
      pigeonhole_uncountable_to_countable hWM hASetM hFstWM hWUnc hACnt hFstFunc
    have haM := TransitiveModel.trans hASetM haA
    let Fib := ZFSet.sep (fun p => ZFSet.pair p a ∈ fstW) W
    have hFibM : Fib ∈ M := TransitiveModel.sep_mem_of_definable (by zfdef) hWM
    change ¬ IsCountableIn M Fib at hFibUnc
    have hEx2 : ∃ p₁ ∈ Fib, ∃ p₂ ∈ Fib, p₁ ≠ p₂ := by
      rcases ZFSet.eq_empty_or_nonempty Fib with h0 | ⟨p₁, hp₁⟩
      · exact (hFibUnc (h0 ▸ isCountableIn_empty)).elim
      · by_contra hno; push Not at hno
        have hEq : Fib = {p₁} := ZFSet.ext fun z =>
          ⟨fun hz => ZFSet.mem_singleton.mpr (hno p₁ hp₁ z hz).symm,
           fun hz => (ZFSet.mem_singleton.mp hz) ▸ hp₁⟩
        exact hFibUnc (hEq ▸ isCountableIn_singleton (TransitiveModel.trans hFibM hp₁))
    obtain ⟨p₁, hp₁, p₂, hp₂, hne⟩ := hEx2
    obtain ⟨hp₁W, h1fst⟩ := ZFSet.mem_sep.mp hp₁
    obtain ⟨hp₂W, h2fst⟩ := ZFSet.mem_sep.mp hp₂
    obtain ⟨_, _, _, _, ha1, hpeq1, F₁, rfl⟩ := ZFSet.mem_sep.mp h1fst
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpeq1
    obtain ⟨_, _, _, _, _, hpeq2, F₂, rfl⟩ := ZFSet.mem_sep.mp h2fst
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpeq2
    have hF₁ := (ZFSet.pair_mem_prod.mp (hWSub hp₁W)).2
    have hF₂ := (ZFSet.pair_mem_prod.mp (hWSub hp₂W)).2
    obtain ⟨hF₁M, hF₁L, hF₁Fin⟩ := (mem_finSubsetsIn limAleph1In_mem).mp hF₁
    obtain ⟨hF₂M, hF₂L, hF₂Fin⟩ := (mem_finSubsetsIn limAleph1In_mem).mp hF₂
    have hFU : F₁ ∪ F₂ ∈ finSubsetsIn M (limAleph1In M) := (mem_finSubsetsIn limAleph1In_mem).mpr
      ⟨TransitiveModel.union_mem hF₁M hF₂M,
       fun α hα => (ZFSet.mem_union.mp hα).elim (fun h => hF₁L h) (fun h => hF₂L h),
       isFiniteIn_union hF₁M hF₂M hF₁Fin hF₂Fin⟩
    exact hWAnti _ hp₁W _ hp₂W hne ⟨ZFSet.pair a (F₁ ∪ F₂), ZFSet.pair_mem_prod.mpr ⟨ha1, hFU⟩,
      (ladderAvoidPoset_le_iff hLM hLFunc ha1 hFU ha1 hF₁).mpr
        ⟨fun _ h => h, fun _ h => ZFSet.mem_union.mpr (Or.inl h), fun _ h hnot => (hnot h).elim⟩,
      (ladderAvoidPoset_le_iff hLM hLFunc ha1 hFU ha1 hF₂).mpr
        ⟨fun _ h => h, fun _ h => ZFSet.mem_union.mpr (Or.inr h), fun _ h hnot => (hnot h).elim⟩⟩
  · have hAFin : ∀ a ∈ ASet, IsFiniteIn M a := fun a ha => by
      obtain ⟨p, hpa⟩ := mem_ran.mp ha
      exact ((mem_finSubsetsIn h1M).mp (ZFSet.pair_mem_prod.mp (ZFSet.mem_sep.mp hpa).1).2).2.2
    obtain ⟨A₁, hA₁M, hA₁Sub, hA₁Unc, aStar, haStarM, hARoot⟩ :=
      delta_system_lemma hASetM hACnt hAFin
    obtain ⟨W₁, hW₁M, hW₁Sub, hW₁Unc, hW₁Uniq, hW₁Spec⟩ := ladderAvoid_pick_section hWM hA₁M hA₁Unc
      fun a ha => by
        obtain ⟨p, hpa⟩ := mem_ran.mp (hA₁Sub ha)
        obtain ⟨_, _, hpW, _, _, hpeq, F, rfl⟩ := ZFSet.mem_sep.mp hpa
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpeq
        exact ⟨F, hpW⟩
    let sndW₁ := ZFSet.sep (fun pr => ∃ p ∈ W₁, ∃ F ∈ finSubsetsIn M (limAleph1In M),
        pr = ZFSet.pair p F ∧ ∃ a, p = ZFSet.pair a F)
      (ZFSet.prod W₁ (finSubsetsIn M (limAleph1In M)))
    have hSndM : sndW₁ ∈ M := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ p ∈ ρ 1, ∃ F ∈ ρ 2, ρ 0 = ZFSet.pair p F ∧ ∃ a F', p = ZFSet.pair a F' ∧ F' = F) :=
        PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
          (PureDelta0.bex_pair 1 (PureDelta0.eq 0 2))))
      have hD1 := hRaw.toDefinable1 (M := M) [W₁, finSubsetsIn M (limAleph1In M)] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl <;> assumption)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
        refine exists_congr fun p => and_congr_right fun _ => exists_congr fun F =>
          and_congr_right fun _ => and_congr_right fun _ =>
          ⟨fun ⟨a, F', hp, hF'⟩ => ⟨a, hF' ▸ hp⟩, fun ⟨a, hp⟩ => ⟨a, F, hp, rfl⟩⟩)
        (TransitiveModel.prod_mem hW₁M hFLM)
    have hSndFunc : ZFSet.IsFunc W₁ (ran sndW₁) sndW₁ := by
      refine ⟨fun z hz => ?_, fun p hp => ?_⟩
      · obtain ⟨p, hp, F, _, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.mem_sep.mp hz).1
        exact ZFSet.pair_mem_prod.mpr ⟨hp, mem_ran.mpr ⟨p, hz⟩⟩
      · obtain ⟨a, _, F, hF, rfl⟩ := ZFSet.mem_prod.mp (hWSub (hW₁Sub hp))
        refine ⟨F, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp, hF⟩, ZFSet.pair a F, hp, F, hF,
          rfl, a, rfl⟩, fun F' hF' => ?_⟩
        obtain ⟨_, _, _, _, _, hp', a', hp''⟩ := ZFSet.mem_sep.mp hF'
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
        exact (ZFSet.pair_inj.mp hp'').2.symm
    let FSet := ran sndW₁
    have hFSetM : FSet ∈ M := ran_mem hSndM
    have hFSetFin : ∀ F ∈ FSet, IsFiniteIn M F := fun F hF => by
      obtain ⟨p, hpF⟩ := mem_ran.mp hF
      exact ((mem_finSubsetsIn limAleph1In_mem).mp
        (ZFSet.pair_mem_prod.mp (ZFSet.mem_sep.mp hpF).1).2).2.2
    have hFSetSub1 : ∀ F ∈ FSet, F ⊆ aleph1In M := fun F hF => by
      obtain ⟨p, hpF⟩ := mem_ran.mp hF
      exact fun α hα => ZFSet.sep_subset
        (((mem_finSubsetsIn limAleph1In_mem).mp
          (ZFSet.pair_mem_prod.mp (ZFSet.mem_sep.mp hpF).1).2).2.1 hα)
    by_cases hFCnt : IsCountableIn M FSet
    · obtain ⟨FStar, hFStarF, hW₂Unc⟩ :=
        pigeonhole_uncountable_to_countable hW₁M hFSetM hSndM hW₁Unc hFCnt hSndFunc
      have hFStarM := TransitiveModel.trans hFSetM hFStarF
      let W₂ := ZFSet.sep (fun p => ZFSet.pair p FStar ∈ sndW₁) W₁
      have hW₂M : W₂ ∈ M := TransitiveModel.sep_mem_of_definable (by zfdef) hW₁M
      change ¬ IsCountableIn M W₂ at hW₂Unc
      obtain ⟨p₁, hp₁, p₂, hp₂, hne, hCompat⟩ := ladderAvoid_ccc_delta_step hLM hLFunc hLad hW₂M
        (fun p hp => hWSub (hW₁Sub (ZFSet.sep_subset hp))) hW₂Unc haStarM
        (TransitiveModel.trans hFSetM hFStarF) (hFSetSub1 FStar hFStarF) (hFSetFin FStar hFStarF)
        (fun a₁ F₁ a₂ F₂ h1 h2 hpne => by
          obtain ⟨h1W₁, h1s⟩ := ZFSet.mem_sep.mp h1
          obtain ⟨h2W₁, h2s⟩ := ZFSet.mem_sep.mp h2
          have haNe : a₁ ≠ a₂ := fun h => hpne (by rw [h, hW₁Uniq a₁ F₁ a₂ F₂ h1W₁ h2W₁ h])
          obtain ⟨a₁', ha₁'A, _, hp1'⟩ := hW₁Spec _ h1W₁
          obtain ⟨a₂', ha₂'A, _, hp2'⟩ := hW₁Spec _ h2W₁
          have ha₁A : a₁ ∈ A₁ := (ZFSet.pair_inj.mp hp1').1 ▸ ha₁'A
          have ha₂A : a₂ ∈ A₁ := (ZFSet.pair_inj.mp hp2').1 ▸ ha₂'A
          obtain ⟨_, _, _, _, _, hp1s, _, hp1s'⟩ := ZFSet.mem_sep.mp h1s
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1s
          obtain ⟨_, _, _, _, _, hp2s, _, hp2s'⟩ := ZFSet.mem_sep.mp h2s
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2s
          have hF₁Eq : F₁ = FStar := (ZFSet.pair_inj.mp hp1s').2
          have hF₂Eq : F₂ = FStar := (ZFSet.pair_inj.mp hp2s').2
          exact ⟨haNe, hARoot a₁ ha₁A a₂ ha₂A haNe, by rw [hF₁Eq, hF₂Eq]; ext z; simp⟩)
      exact hWAnti p₁ (hW₁Sub (ZFSet.sep_subset hp₁)) p₂
        (hW₁Sub (ZFSet.sep_subset hp₂)) hne hCompat
    · obtain ⟨p₁, hp₁, p₂, hp₂, hne, hCompat⟩ := ladderAvoid_ccc_uncountable_F (sndW₁ := sndW₁)
        hLM hLFunc hLad hW₁M (fun p hp => hWSub (hW₁Sub hp)) hA₁M haStarM hFSetM hFCnt hFSetFin
        hFSetSub1
        (fun F hF => by
          obtain ⟨p, hpF⟩ := mem_ran.mp hF
          obtain ⟨_, _, hpW₁, _, _, hpeq, a, rfl⟩ := ZFSet.mem_sep.mp hpF
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpeq
          exact ⟨a, hpW₁⟩)
        hW₁Uniq hW₁Spec hARoot
      exact hWAnti p₁ (hW₁Sub hp₁) p₂ (hW₁Sub hp₂) hne hCompat

end MAClubGuessing

end TopologyByExample.Forcing
