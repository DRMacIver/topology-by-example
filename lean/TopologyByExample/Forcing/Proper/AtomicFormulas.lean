/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CountablyClosed.AddSubsets
public import TopologyByExample.Forcing.CountablyClosed.AddSubsetsChain
public import TopologyByExample.Forcing.CountablyClosed.Basic
public import TopologyByExample.Forcing.CountablyClosed.NewSubsets
public import TopologyByExample.Forcing.CountablyClosed.SouslinTrees
public import TopologyByExample.Forcing.PowerFunction.CohenAlephNat
public import TopologyByExample.Forcing.Preservation.Aleph2CC
public import TopologyByExample.Forcing.Proper.CheckNames
public import TopologyByExample.Forcing.Submodels.Elementary

/-!
# Forcing atomic statements over `H(θ)`

Let `θ` be a regular uncountable cardinal such that the power set of the poset lies in `H(θ)`. Then
forcing of `a = b` and of `a ∈ b` is expressed by formulas over `H(θ)`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

variable {M : Set ZFSet.{u}} [TransitiveModel M]

section ForcingAbsolutenessHTheta

/-- `op = opairName one σ τ` is `PureDelta0`. -/
theorem pureDelta0_isOpairName (oneIdx σIdx τIdx opIdx : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ρ opIdx = opairName (ρ oneIdx) (ρ σIdx) (ρ τIdx)) := by
  have hUpairName (o a b u : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ρ u = upairName (ρ o) (ρ a) (ρ b)) :=
    ((PureDelta0.ball u
        ((PureDelta0.isPair (a + 1) (o + 1) 0).or (PureDelta0.isPair (b + 1) (o + 1) 0))).and
      ((PureDelta0.pair_mem a o u).and (PureDelta0.pair_mem b o u))).of_iff fun ρ => by
      unfold upairName
      constructor
      · rintro ⟨h1, h2, h3⟩; ext z; rw [ZFSet.mem_pair]
        exact ⟨h1 z, fun h => h.elim (fun h => h ▸ h2) (fun h => h ▸ h3)⟩
      · intro heq; rw [heq]
        exact ⟨fun z hz => ZFSet.mem_pair.mp hz, ZFSet.mem_pair.mpr (Or.inl rfl),
          ZFSet.mem_pair.mpr (Or.inr rfl)⟩
  have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ u₁ ∈ dom (ρ opIdx), ∃ u₂ ∈ dom (ρ opIdx),
        u₁ = upairName (ρ oneIdx) (ρ σIdx) (ρ σIdx) ∧
        u₂ = upairName (ρ oneIdx) (ρ σIdx) (ρ τIdx) ∧
        ρ opIdx = upairName (ρ oneIdx) u₁ u₂) :=
    PureDelta0.bex_dom opIdx (PureDelta0.bex_dom (opIdx + 1)
      ((hUpairName (oneIdx + 2) (σIdx + 2) (σIdx + 2) 1).and
        ((hUpairName (oneIdx + 2) (σIdx + 2) (τIdx + 2) 0).and
          (hUpairName (oneIdx + 2) 1 0 (opIdx + 2)))))
  refine hRaw.of_iff fun ρ => ?_
  unfold opairName
  constructor
  · rintro ⟨u₁, _, u₂, _, rfl, rfl, h⟩; exact h
  · intro heq
    refine ⟨upairName (ρ oneIdx) (ρ σIdx) (ρ σIdx), ?_,
      upairName (ρ oneIdx) (ρ σIdx) (ρ τIdx), ?_, rfl, rfl, heq⟩
    · exact mem_dom.mpr ⟨ρ oneIdx, heq ▸ ZFSet.mem_pair.mpr (Or.inl rfl)⟩
    · exact mem_dom.mpr ⟨ρ oneIdx, heq ▸ ZFSet.mem_pair.mpr (Or.inr rfl)⟩

/-- `PureDelta0` characterization of `ForcesEqStep` (parametric in `P, le`). -/
theorem pureDelta0_forcesEqStep :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      -- `0=F, 1=a, 2=b, 3=p, 4=P, 5=le`
      ρ 3 ∈ ρ 4 ∧
      (∀ π s, ZFSet.pair π s ∈ ρ 1 → s ∈ ρ 4 →
        ∀ q ∈ ρ 4, ZFSet.pair q (ρ 3) ∈ ρ 5 → ZFSet.pair q s ∈ ρ 5 →
          ∃ r ∈ ρ 4, ZFSet.pair r q ∈ ρ 5 ∧
            ∃ η t, ZFSet.pair η t ∈ ρ 2 ∧ t ∈ ρ 4 ∧ ZFSet.pair r t ∈ ρ 5 ∧
              ∃ w ∈ ran (ρ 0), ZFSet.pair (ZFSet.pair π η) w ∈ ρ 0 ∧ r ∈ w) ∧
      (∀ η t, ZFSet.pair η t ∈ ρ 2 → t ∈ ρ 4 →
        ∀ q ∈ ρ 4, ZFSet.pair q (ρ 3) ∈ ρ 5 → ZFSet.pair q t ∈ ρ 5 →
          ∃ r ∈ ρ 4, ZFSet.pair r q ∈ ρ 5 ∧
            ∃ π s, ZFSet.pair π s ∈ ρ 1 ∧ s ∈ ρ 4 ∧ ZFSet.pair r s ∈ ρ 5 ∧
              ∃ w ∈ ran (ρ 0), ZFSet.pair (ZFSet.pair π η) w ∈ ρ 0 ∧ r ∈ w)) := by
  have hPairInF (aIdx bIdx wIdx fIdx : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ZFSet.pair (ZFSet.pair (ρ aIdx) (ρ bIdx)) (ρ wIdx) ∈ ρ fIdx) :=
    (PureDelta0.bex_pair_mem fIdx
      ((PureDelta0.isPair (aIdx + 2) (bIdx + 2) 1).and (PureDelta0.eq 0 (wIdx + 2)))).of_iff
      fun ρ =>
        ⟨fun ⟨u, v, huv, hu, hv⟩ => by
          simp only [envCons_zero, envCons_succ] at hu hv; rw [hu, hv] at huv; exact huv,
         fun h => ⟨ZFSet.pair (ρ aIdx) (ρ bIdx), ρ wIdx, h, rfl, rfl⟩⟩
  -- Half 1: `ball_pair_mem 1` (`0=s, 1=π, 2=F, 3=a, 4=b, 5=p, 6=P, 7=le`)
  -- `ball 6` (`0=q, 1=s, 2=π, 3=F, 4=a, 5=b, 6=p, 7=P, 8=le`)
  -- `bex 7` (`0=r, 1=q, 2=s, 3=π, 4=F, 5=a, 6=b, 7=p, 8=P, 9=le`)
  -- `bex_pair_mem 6` (`0=t, 1=η, 2=r, 3=q, 4=s, 5=π, 6=F, 7=a, 8=b, 9=p, 10=P, 11=le`)
  -- `bex_ran 6` (`0=w, 1=t, 2=η, 3=r, 4=q, 5=s, 6=π, 7=F, 8=a, 9=b, 10=p, 11=P, 12=le`)
  have h1 := PureDelta0.ball_pair_mem 1 ((PureDelta0.mem 0 6).imp
    (PureDelta0.ball 6 ((PureDelta0.pair_mem 0 6 8).imp ((PureDelta0.pair_mem 0 1 8).imp
      (PureDelta0.bex 7 ((PureDelta0.pair_mem 0 1 9).and
        (PureDelta0.bex_pair_mem 6 ((PureDelta0.mem 0 10).and ((PureDelta0.pair_mem 2 0 11).and
          (PureDelta0.bex_ran 6 ((hPairInF 6 2 0 7).and (PureDelta0.mem 3 0))))))))))))
  -- Half 2: `ball_pair_mem 2` (`0=t, 1=η, 2=F, 3=a, 4=b, 5=p, 6=P, 7=le`)
  -- `bex_pair_mem 5` (`0=s, 1=π, 2=r, 3=q, 4=t, 5=η, 6=F, 7=a, 8=b, 9=p, 10=P, 11=le`)
  -- `bex_ran 6` (`0=w, 1=s, 2=π, 3=r, 4=q, 5=t, 6=η, 7=F, 8=a, 9=b, 10=p, 11=P, 12=le`)
  have h2 := PureDelta0.ball_pair_mem 2 ((PureDelta0.mem 0 6).imp
    (PureDelta0.ball 6 ((PureDelta0.pair_mem 0 6 8).imp ((PureDelta0.pair_mem 0 1 8).imp
      (PureDelta0.bex 7 ((PureDelta0.pair_mem 0 1 9).and
        (PureDelta0.bex_pair_mem 5 ((PureDelta0.mem 0 10).and ((PureDelta0.pair_mem 2 0 11).and
          (PureDelta0.bex_ran 6 ((hPairInF 2 6 0 7).and (PureDelta0.mem 3 0))))))))))))
  exact (PureDelta0.mem 3 4).and (h1.and h2)

/-- `IsForcesEqApprox` (parametric in `P, le`) is `PureDelta0`. -/
theorem pureDelta0_isForcesEqApprox :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      -- `0=F, 1=P, 2=le`
      IsFunction (ρ 0) ∧
      (∀ z ∈ dom (ρ 0), ∃ a b, z = ZFSet.pair a b) ∧
      (∀ z ∈ dom (ρ 0), ∀ a b, z = ZFSet.pair a b →
        (∀ π ∈ dom a, ∀ η ∈ dom b, ZFSet.pair π η ∈ dom (ρ 0)) ∧
        ∀ w ∈ ran (ρ 0), ZFSet.pair z w ∈ ρ 0 →
          (∀ p ∈ w, p ∈ ρ 1 ∧
            (∀ π s, ZFSet.pair π s ∈ a → s ∈ ρ 1 →
              ∀ q ∈ ρ 1, ZFSet.pair q p ∈ ρ 2 → ZFSet.pair q s ∈ ρ 2 →
                ∃ r ∈ ρ 1, ZFSet.pair r q ∈ ρ 2 ∧
                  ∃ η t, ZFSet.pair η t ∈ b ∧ t ∈ ρ 1 ∧ ZFSet.pair r t ∈ ρ 2 ∧
                    ∃ w' ∈ ran (ρ 0), ZFSet.pair (ZFSet.pair π η) w' ∈ ρ 0 ∧ r ∈ w') ∧
            (∀ η t, ZFSet.pair η t ∈ b → t ∈ ρ 1 →
              ∀ q ∈ ρ 1, ZFSet.pair q p ∈ ρ 2 → ZFSet.pair q t ∈ ρ 2 →
                ∃ r ∈ ρ 1, ZFSet.pair r q ∈ ρ 2 ∧
                  ∃ π s, ZFSet.pair π s ∈ a ∧ s ∈ ρ 1 ∧ ZFSet.pair r s ∈ ρ 2 ∧
                    ∃ w' ∈ ran (ρ 0), ZFSet.pair (ZFSet.pair π η) w' ∈ ρ 0 ∧ r ∈ w')) ∧
          (∀ p ∈ ρ 1,
            (p ∈ ρ 1 ∧
              (∀ π s, ZFSet.pair π s ∈ a → s ∈ ρ 1 →
                ∀ q ∈ ρ 1, ZFSet.pair q p ∈ ρ 2 → ZFSet.pair q s ∈ ρ 2 →
                  ∃ r ∈ ρ 1, ZFSet.pair r q ∈ ρ 2 ∧
                    ∃ η t, ZFSet.pair η t ∈ b ∧ t ∈ ρ 1 ∧ ZFSet.pair r t ∈ ρ 2 ∧
                      ∃ w' ∈ ran (ρ 0), ZFSet.pair (ZFSet.pair π η) w' ∈ ρ 0 ∧ r ∈ w') ∧
              (∀ η t, ZFSet.pair η t ∈ b → t ∈ ρ 1 →
                ∀ q ∈ ρ 1, ZFSet.pair q p ∈ ρ 2 → ZFSet.pair q t ∈ ρ 2 →
                  ∃ r ∈ ρ 1, ZFSet.pair r q ∈ ρ 2 ∧
                    ∃ π s, ZFSet.pair π s ∈ a ∧ s ∈ ρ 1 ∧ ZFSet.pair r s ∈ ρ 2 ∧
                      ∃ w' ∈ ran (ρ 0), ZFSet.pair (ZFSet.pair π η) w' ∈ ρ 0 ∧ r ∈ w')) →
            p ∈ w))) := by
  have hPairs := PureDelta0.ball_dom 0 (PureDelta0.bex_pair 0 (PureDelta0.eq 0 0))
  have hPairs' : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∀ z ∈ dom (ρ 0), ∃ a b, z = ZFSet.pair a b) :=
    hPairs.of_iff fun _ => forall_congr' fun _ => imp_congr_right fun _ =>
      ⟨fun ⟨a, b, h, _⟩ => ⟨a, b, h⟩, fun ⟨a, b, h⟩ => ⟨a, b, h, rfl⟩⟩
  -- Inside `ball_dom 0` (`z=0, F=1, P=2, le=3`), `ball_pair 0` (`b=0, a=1, z=2, F=3, P=4, le=5`):
  -- Closure: `∀ π ∈ dom a, ∀ η ∈ dom b, pair π η ∈ dom F`
  have hPairDom : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ u ∈ dom (ρ 5), u = ZFSet.pair (ρ 1) (ρ 0)) :=
    PureDelta0.bex_dom 5 (PureDelta0.isPair 2 1 0)
  have hClosed := (PureDelta0.ball_dom 1 (PureDelta0.ball_dom 1 hPairDom)).of_iff fun ρ =>
    forall_congr' fun π => imp_congr_right fun _ =>
    forall_congr' fun η => imp_congr_right fun _ =>
      ⟨fun ⟨u, hu, heq⟩ => heq ▸ hu, fun h => ⟨ZFSet.pair π η, h, rfl⟩⟩
  -- Inside `ball_ran 3` (`w=0, b=1, a=2, z=3, F=4, P=5, le=6`):
  -- Inside `ball 0` (`p=0, w=1, b=2, a=3, z=4, F=5, P=6, le=7`) or `ball 5`:
  let sh : ℕ → ℕ := fun | 0 => 5 | 1 => 3 | 2 => 2 | 3 => 0 | 4 => 6 | _ => 7
  have hStepW := PureDelta0.ball 0 (pureDelta0_forcesEqStep.reindex sh)
  have hStepP := PureDelta0.ball 5
    ((pureDelta0_forcesEqStep.reindex sh).imp (PureDelta0.mem 0 1))
  have hBody := PureDelta0.ball_dom 0 (PureDelta0.ball_pair 0
    (hClosed.and (PureDelta0.ball_ran 3
      ((PureDelta0.pair_mem 3 0 4).imp (hStepW.and hStepP)))))
  exact (pureDelta0_isFunction 0).and (hPairs'.and hBody)

theorem isForcesEqApprox_iff_pureDelta0 (poset : ForcingPoset M) (F : ZFSet.{u}) :
    IsForcesEqApprox poset F ↔
      IsFunction F ∧
      (∀ z ∈ dom F, ∃ a b, z = ZFSet.pair a b) ∧
      (∀ z ∈ dom F, ∀ a b, z = ZFSet.pair a b →
        (∀ π ∈ dom a, ∀ η ∈ dom b, ZFSet.pair π η ∈ dom F) ∧
        ∀ w ∈ ran F, ZFSet.pair z w ∈ F →
          (∀ p ∈ w, p ∈ poset.P ∧
            (∀ π s, ZFSet.pair π s ∈ a → s ∈ poset.P →
              ∀ q ∈ poset.P, poset.Le q p → poset.Le q s →
                ∃ r ∈ poset.P, poset.Le r q ∧
                  ∃ η t, ZFSet.pair η t ∈ b ∧ t ∈ poset.P ∧ poset.Le r t ∧
                    ∃ w' ∈ ran F, ZFSet.pair (ZFSet.pair π η) w' ∈ F ∧ r ∈ w') ∧
            (∀ η t, ZFSet.pair η t ∈ b → t ∈ poset.P →
              ∀ q ∈ poset.P, poset.Le q p → poset.Le q t →
                ∃ r ∈ poset.P, poset.Le r q ∧
                  ∃ π s, ZFSet.pair π s ∈ a ∧ s ∈ poset.P ∧ poset.Le r s ∧
                    ∃ w' ∈ ran F, ZFSet.pair (ZFSet.pair π η) w' ∈ F ∧ r ∈ w')) ∧
          (∀ p ∈ poset.P,
            (p ∈ poset.P ∧
              (∀ π s, ZFSet.pair π s ∈ a → s ∈ poset.P →
                ∀ q ∈ poset.P, poset.Le q p → poset.Le q s →
                  ∃ r ∈ poset.P, poset.Le r q ∧
                    ∃ η t, ZFSet.pair η t ∈ b ∧ t ∈ poset.P ∧ poset.Le r t ∧
                      ∃ w' ∈ ran F, ZFSet.pair (ZFSet.pair π η) w' ∈ F ∧ r ∈ w') ∧
              (∀ η t, ZFSet.pair η t ∈ b → t ∈ poset.P →
                ∀ q ∈ poset.P, poset.Le q p → poset.Le q t →
                  ∃ r ∈ poset.P, poset.Le r q ∧
                    ∃ π s, ZFSet.pair π s ∈ a ∧ s ∈ poset.P ∧ poset.Le r s ∧
                      ∃ w' ∈ ran F, ZFSet.pair (ZFSet.pair π η) w' ∈ F ∧ r ∈ w')) →
            p ∈ w)) := by
  have hMemApp : ∀ (hFn : IsFunction F) {u r : ZFSet.{u}}, u ∈ dom F →
      ((∃ w' ∈ ran F, ZFSet.pair u w' ∈ F ∧ r ∈ w') ↔ r ∈ apply F u) := by
    intro hFn u r hu
    constructor
    · rintro ⟨w', _, huw', hr⟩; rwa [apply_eq_of_mem hFn huw']
    · intro hr; exact ⟨apply F u, mem_ran.mpr ⟨u, pair_apply_mem hFn hu⟩,
        pair_apply_mem hFn hu, hr⟩
  constructor
  · rintro ⟨hFn, hPairs, hDom⟩
    refine ⟨hFn, hPairs, fun z hz a b hab => ?_⟩
    subst hab
    obtain ⟨hcl, hstep⟩ := hDom a b hz
    refine ⟨hcl, fun w _ hzw => ?_⟩
    have hweq : apply F (ZFSet.pair a b) = w := apply_eq_of_mem hFn hzw
    have hStepIff : ∀ p, ForcesEqStep poset F a b p ↔ (p ∈ poset.P ∧
        (∀ π s, ZFSet.pair π s ∈ a → s ∈ poset.P →
          ∀ q ∈ poset.P, poset.Le q p → poset.Le q s →
            ∃ r ∈ poset.P, poset.Le r q ∧
              ∃ η t, ZFSet.pair η t ∈ b ∧ t ∈ poset.P ∧ poset.Le r t ∧
                ∃ w' ∈ ran F, ZFSet.pair (ZFSet.pair π η) w' ∈ F ∧ r ∈ w') ∧
        (∀ η t, ZFSet.pair η t ∈ b → t ∈ poset.P →
          ∀ q ∈ poset.P, poset.Le q p → poset.Le q t →
            ∃ r ∈ poset.P, poset.Le r q ∧
              ∃ π s, ZFSet.pair π s ∈ a ∧ s ∈ poset.P ∧ poset.Le r s ∧
                ∃ w' ∈ ran F, ZFSet.pair (ZFSet.pair π η) w' ∈ F ∧ r ∈ w')) := fun p => by
      unfold ForcesEqStep
      refine and_congr_right fun _ => and_congr ?_ ?_
      · constructor
        · intro h π s hπs hs q hq hqp hqs
          have hπd : π ∈ dom a := mem_dom.mpr ⟨s, hπs⟩
          obtain ⟨r, hr, hrq, η, hηd, t, ht, hηt, hrt, hrap⟩ := h π hπd s hs hπs q hq hqp hqs
          exact ⟨r, hr, hrq, η, t, hηt, ht, hrt, (hMemApp hFn (hcl π hπd η hηd)).mpr hrap⟩
        · intro h π hπd s hs hπs q hq hqp hqs
          obtain ⟨r, hr, hrq, η, t, hηt, ht, hrt, hw'⟩ := h π s hπs hs q hq hqp hqs
          have hηd : η ∈ dom b := mem_dom.mpr ⟨t, hηt⟩
          exact ⟨r, hr, hrq, η, hηd, t, ht, hηt, hrt, (hMemApp hFn (hcl π hπd η hηd)).mp hw'⟩
      · constructor
        · intro h η t hηt ht q hq hqp hqt
          have hηd : η ∈ dom b := mem_dom.mpr ⟨t, hηt⟩
          obtain ⟨r, hr, hrq, π, hπd, s, hs, hπs, hrs, hrap⟩ := h η hηd t ht hηt q hq hqp hqt
          exact ⟨r, hr, hrq, π, s, hπs, hs, hrs, (hMemApp hFn (hcl π hπd η hηd)).mpr hrap⟩
        · intro h η hηd t ht hηt q hq hqp hqt
          obtain ⟨r, hr, hrq, π, s, hπs, hs, hrs, hw'⟩ := h η t hηt ht q hq hqp hqt
          have hπd : π ∈ dom a := mem_dom.mpr ⟨s, hπs⟩
          exact ⟨r, hr, hrq, π, hπd, s, hs, hπs, hrs, (hMemApp hFn (hcl π hπd η hηd)).mp hw'⟩
    exact ⟨fun p hp => (hStepIff p).mp ((hstep p).mp (hweq ▸ hp)),
      fun p _ hp => hweq ▸ (hstep p).mpr ((hStepIff p).mpr hp)⟩
  · rintro ⟨hFn, hPairs, hDom⟩
    refine ⟨hFn, hPairs, fun a b hab => ?_⟩
    obtain ⟨hcl, hwAll⟩ := hDom (ZFSet.pair a b) hab a b rfl
    have hpa : ZFSet.pair (ZFSet.pair a b) (apply F (ZFSet.pair a b)) ∈ F :=
      pair_apply_mem hFn hab
    obtain ⟨hfwd, hbwd⟩ := hwAll _ (mem_ran.mpr ⟨_, hpa⟩) hpa
    refine ⟨hcl, fun p => ?_⟩
    have hStepIff : ForcesEqStep poset F a b p ↔ (p ∈ poset.P ∧
        (∀ π s, ZFSet.pair π s ∈ a → s ∈ poset.P →
          ∀ q ∈ poset.P, poset.Le q p → poset.Le q s →
            ∃ r ∈ poset.P, poset.Le r q ∧
              ∃ η t, ZFSet.pair η t ∈ b ∧ t ∈ poset.P ∧ poset.Le r t ∧
                ∃ w' ∈ ran F, ZFSet.pair (ZFSet.pair π η) w' ∈ F ∧ r ∈ w') ∧
        (∀ η t, ZFSet.pair η t ∈ b → t ∈ poset.P →
          ∀ q ∈ poset.P, poset.Le q p → poset.Le q t →
            ∃ r ∈ poset.P, poset.Le r q ∧
              ∃ π s, ZFSet.pair π s ∈ a ∧ s ∈ poset.P ∧ poset.Le r s ∧
                ∃ w' ∈ ran F, ZFSet.pair (ZFSet.pair π η) w' ∈ F ∧ r ∈ w')) := by
      unfold ForcesEqStep
      refine and_congr_right fun _ => and_congr ?_ ?_
      · constructor
        · intro h π s hπs hs q hq hqp hqs
          have hπd : π ∈ dom a := mem_dom.mpr ⟨s, hπs⟩
          obtain ⟨r, hr, hrq, η, hηd, t, ht, hηt, hrt, hrap⟩ := h π hπd s hs hπs q hq hqp hqs
          exact ⟨r, hr, hrq, η, t, hηt, ht, hrt, (hMemApp hFn (hcl π hπd η hηd)).mpr hrap⟩
        · intro h π hπd s hs hπs q hq hqp hqs
          obtain ⟨r, hr, hrq, η, t, hηt, ht, hrt, hw'⟩ := h π s hπs hs q hq hqp hqs
          have hηd : η ∈ dom b := mem_dom.mpr ⟨t, hηt⟩
          exact ⟨r, hr, hrq, η, hηd, t, ht, hηt, hrt, (hMemApp hFn (hcl π hπd η hηd)).mp hw'⟩
      · constructor
        · intro h η t hηt ht q hq hqp hqt
          have hηd : η ∈ dom b := mem_dom.mpr ⟨t, hηt⟩
          obtain ⟨r, hr, hrq, π, hπd, s, hs, hπs, hrs, hrap⟩ := h η hηd t ht hηt q hq hqp hqt
          exact ⟨r, hr, hrq, π, s, hπs, hs, hrs, (hMemApp hFn (hcl π hπd η hηd)).mpr hrap⟩
        · intro h η hηd t ht hηt q hq hqp hqt
          obtain ⟨r, hr, hrq, π, s, hπs, hs, hrs, hw'⟩ := h η t hηt ht q hq hqp hqt
          have hπd : π ∈ dom a := mem_dom.mpr ⟨s, hπs⟩
          exact ⟨r, hr, hrq, π, hπd, s, hs, hπs, hrs, (hMemApp hFn (hcl π hπd η hηd)).mp hw'⟩
    exact ⟨fun hp => hStepIff.mpr (hfwd p hp), fun hp => hbwd p hp.1 (hStepIff.mp hp)⟩

/-- Whenever `𝒫^M(poset.P) ∈ H(θ)^M` and `a, b ∈ H(θ)^M`, there exists a `ForcesEq` approximation
table `F ∈ H(θ)^M` with `⟨a, b⟩ ∈ dom F`. -/
theorem exists_forcesEqApprox_mem_heredCardLtIn {θ : ZFSet.{u}} (hθM : θ ∈ M)
    (hθReg : IsRegularCardinalIn M θ) (hWθ : ZFSet.omega.{u} ∈ θ)
    (poset : ForcingPoset M) (hPowH : TransitiveModel.powersetIn M poset.P ∈ heredCardLtIn M θ)
    {a b : ZFSet.{u}} (ha : a ∈ heredCardLtIn M θ) (hb : b ∈ heredCardLtIn M θ) :
    ∃ F ∈ heredCardLtIn M θ, IsForcesEqApprox poset F ∧ ZFSet.pair a b ∈ dom F := by
  have haM := ((mem_heredCardLtIn hθM hθReg.1).mp ha).1
  have hbM := ((mem_heredCardLtIn hθM hθReg.1).mp hb).1
  obtain ⟨F₀, hF₀M, hF₀Approx, habF₀⟩ := exists_forcesEqApprox_mem poset haM hbM
  let D := ZFSet.prod (insert a (tc a)) (insert b (tc b))
  have hDM : D ∈ M := TransitiveModel.prod_mem (TransitiveModel.insert_mem haM (tc_mem haM))
    (TransitiveModel.insert_mem hbM (tc_mem hbM))
  have hDH : D ∈ heredCardLtIn M θ :=
    prod_mem_heredCardLtIn hθM hθReg hWθ
      (insert_mem_heredCardLtIn hθM hθReg hWθ ha (tc_mem_heredCardLtIn hθM hθReg.1 ha))
      (insert_mem_heredCardLtIn hθM hθReg hWθ hb (tc_mem_heredCardLtIn hθM hθReg.1 hb))
  let F := restrict F₀ D
  have hFM : F ∈ M := restrict_mem hF₀M hDM
  have hFSub : F ⊆ ZFSet.prod D (TransitiveModel.powersetIn M poset.P) := by
    intro pr hpr
    obtain ⟨hprF₀, z, hzD, w, rfl⟩ := mem_restrict.mp hpr
    have hzDom : z ∈ dom F₀ := mem_dom.mpr ⟨w, hprF₀⟩
    obtain ⟨x, y, rfl⟩ := hF₀Approx.2.1 z hzDom
    have hweq : w = apply F₀ (ZFSet.pair x y) := (apply_eq_of_mem hF₀Approx.1 hprF₀).symm
    have hwM : w ∈ M := TransitiveModel.trans (ran_mem hF₀M) (mem_ran.mpr ⟨_, hprF₀⟩)
    have hwSub : w ⊆ poset.P := fun p hp =>
      ((hF₀Approx.2.2 x y hzDom).2 p |>.mp (hweq ▸ hp)).1
    exact ZFSet.pair_mem_prod.mpr
      ⟨hzD, (TransitiveModel.mem_powersetIn poset.P_mem).mpr ⟨hwM, hwSub⟩⟩
  have hFH : F ∈ heredCardLtIn M θ :=
    subset_mem_heredCardLtIn_of_mem hθM hθReg.1 hFM
      (prod_mem_heredCardLtIn hθM hθReg hWθ hDH hPowH) hFSub
  have hFn : IsFunction F :=
    ⟨fun pr hpr => hF₀Approx.1.1 pr (mem_restrict.mp hpr).1,
     fun z w₁ w₂ h1 h2 => hF₀Approx.1.2 z w₁ w₂ (mem_restrict.mp h1).1 (mem_restrict.mp h2).1⟩
  have hDomF : ∀ z, z ∈ dom F ↔ z ∈ D ∧ z ∈ dom F₀ := fun z => by
    simp only [mem_dom, F, mem_restrict]
    constructor
    · rintro ⟨w, hzw, z', hz'D, w', hp⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      exact ⟨hz'D, w, hzw⟩
    · rintro ⟨hzD, w, hzw⟩
      exact ⟨w, hzw, z, hzD, w, rfl⟩
  have hAppEq : ∀ z ∈ dom F, apply F z = apply F₀ z := fun z hz => by
    have hzw : ZFSet.pair z (apply F z) ∈ F := pair_apply_mem hFn hz
    exact (apply_eq_of_mem hF₀Approx.1 (mem_restrict.mp hzw).1).symm
  have hFApprox : IsForcesEqApprox poset F := by
    refine ⟨hFn, fun z hz => hF₀Approx.2.1 z ((hDomF z).mp hz).2, fun x y hxy => ?_⟩
    obtain ⟨hxyD, hxyF₀⟩ := (hDomF _).mp hxy
    obtain ⟨hxIns, hyIns⟩ := ZFSet.pair_mem_prod.mp hxyD
    obtain ⟨hcl₀, hstep₀⟩ := hF₀Approx.2.2 x y hxyF₀
    have hcl : ∀ π ∈ dom x, ∀ η ∈ dom y, ZFSet.pair π η ∈ dom F := fun π hπ η hη => by
      refine (hDomF _).mpr ⟨ZFSet.pair_mem_prod.mpr ⟨?_, ?_⟩, hcl₀ π hπ η hη⟩
      · obtain ⟨s, hπs⟩ := mem_dom.mp hπ
        have hπtc : π ∈ tc x :=
          isTransitive_tc x _ (isTransitive_tc x _ (subset_tc x hπs)
            (ZFSet.mem_pair.mpr (Or.inl rfl))) (ZFSet.mem_singleton.mpr rfl)
        rcases ZFSet.mem_insert_iff.mp hxIns with rfl | hxtc
        · exact ZFSet.mem_insert_of_mem _ hπtc
        · exact ZFSet.mem_insert_of_mem _ (tc_subset_of_isTransitive
            (isTransitive_tc a x hxtc) (isTransitive_tc a) hπtc)
      · obtain ⟨t, hηt⟩ := mem_dom.mp hη
        have hηtc : η ∈ tc y :=
          isTransitive_tc y _ (isTransitive_tc y _ (subset_tc y hηt)
            (ZFSet.mem_pair.mpr (Or.inl rfl))) (ZFSet.mem_singleton.mpr rfl)
        rcases ZFSet.mem_insert_iff.mp hyIns with rfl | hytc
        · exact ZFSet.mem_insert_of_mem _ hηtc
        · exact ZFSet.mem_insert_of_mem _ (tc_subset_of_isTransitive
            (isTransitive_tc b y hytc) (isTransitive_tc b) hηtc)
    refine ⟨hcl, fun p => ?_⟩
    rw [hAppEq _ hxy, hstep₀ p]
    unfold ForcesEqStep
    refine and_congr_right fun _ => and_congr ?_ ?_
    · refine forall_congr' fun π => imp_congr_right fun hπ =>
        forall_congr' fun s => imp_congr_right fun _ => imp_congr_right fun _ =>
        forall_congr' fun q => imp_congr_right fun _ => imp_congr_right fun _ =>
        imp_congr_right fun _ => exists_congr fun r => and_congr_right fun _ =>
        and_congr_right fun _ => exists_congr fun η => and_congr_right fun hη =>
        exists_congr fun t => and_congr_right fun _ => and_congr_right fun _ =>
        and_congr_right fun _ => ?_
      rw [hAppEq _ (hcl π hπ η hη)]
    · refine forall_congr' fun η => imp_congr_right fun hη =>
        forall_congr' fun t => imp_congr_right fun _ => imp_congr_right fun _ =>
        forall_congr' fun q => imp_congr_right fun _ => imp_congr_right fun _ =>
        imp_congr_right fun _ => exists_congr fun r => and_congr_right fun _ =>
        and_congr_right fun _ => exists_congr fun π => and_congr_right fun hπ =>
        exists_congr fun s => and_congr_right fun _ => and_congr_right fun _ =>
        and_congr_right fun _ => ?_
      rw [hAppEq _ (hcl π hπ η hη)]
  exact ⟨F, hFH, hFApprox, (hDomF _).mpr
    ⟨ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert _ _, ZFSet.mem_insert _ _⟩, habF₀⟩⟩

/-- `PureFormula` expressing `ForcesEq poset p a b` over `H(θ)^M`
(indices: `0=P, 1=le, 2=p, 3=a, 4=b`). -/
theorem exists_formula_forcesEq :
    ∃ φ : ZFFormula, ∀ {θ : ZFSet.{u}}, θ ∈ M → IsRegularCardinalIn M θ →
      ZFSet.omega.{u} ∈ θ → ∀ (poset : ForcingPoset M),
      TransitiveModel.powersetIn M poset.P ∈ heredCardLtIn M θ →
      poset.le ∈ heredCardLtIn M θ →
      ∀ {p a b : ZFSet.{u}}, p ∈ heredCardLtIn M θ → a ∈ heredCardLtIn M θ →
      b ∈ heredCardLtIn M θ → ∀ (ρ : ℕ → ZFSet.{u}),
      ρ 0 = poset.P → ρ 1 = poset.le → ρ 2 = p → ρ 3 = a → ρ 4 = b →
      (∀ i, ρ i ∈ heredCardLtIn M θ) →
      (Realize { z | z ∈ heredCardLtIn M θ } φ ρ ↔ ForcesEq poset p a b) := by
  have hPairInF : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ w ∈ ran (ρ 0), ZFSet.pair (ZFSet.pair (ρ 4) (ρ 5)) w ∈ ρ 0 ∧ ρ 3 ∈ w) :=
    PureDelta0.bex_ran 0
      (((PureDelta0.bex_pair_mem 1
          ((PureDelta0.isPair 7 8 1).and (PureDelta0.eq 0 2))).of_iff fun ρ =>
          ⟨fun ⟨u, v, huv, hu, hv⟩ => by
            simp only [envCons_zero, envCons_succ] at hu hv; rw [hu, hv] at huv; exact huv,
           fun h => ⟨ZFSet.pair (ρ 5) (ρ 6), ρ 0, h, rfl, rfl⟩⟩).and
        (PureDelta0.mem 4 0))
  have hPF : PureFormula (fun T ρ => ∃ F ∈ T,
      (IsFunction F ∧ (∀ z ∈ dom F, ∃ a b, z = ZFSet.pair a b) ∧
       ∀ z ∈ dom F, ∀ a b, z = ZFSet.pair a b →
        (∀ π ∈ dom a, ∀ η ∈ dom b, ZFSet.pair π η ∈ dom F) ∧
        ∀ w ∈ ran F, ZFSet.pair z w ∈ F →
          (∀ p ∈ w, p ∈ ρ 0 ∧
            (∀ π s, ZFSet.pair π s ∈ a → s ∈ ρ 0 →
              ∀ q ∈ ρ 0, ZFSet.pair q p ∈ ρ 1 → ZFSet.pair q s ∈ ρ 1 →
                ∃ r ∈ ρ 0, ZFSet.pair r q ∈ ρ 1 ∧
                  ∃ η t, ZFSet.pair η t ∈ b ∧ t ∈ ρ 0 ∧ ZFSet.pair r t ∈ ρ 1 ∧
                    ∃ w' ∈ ran F, ZFSet.pair (ZFSet.pair π η) w' ∈ F ∧ r ∈ w') ∧
            (∀ η t, ZFSet.pair η t ∈ b → t ∈ ρ 0 →
              ∀ q ∈ ρ 0, ZFSet.pair q p ∈ ρ 1 → ZFSet.pair q t ∈ ρ 1 →
                ∃ r ∈ ρ 0, ZFSet.pair r q ∈ ρ 1 ∧
                  ∃ π s, ZFSet.pair π s ∈ a ∧ s ∈ ρ 0 ∧ ZFSet.pair r s ∈ ρ 1 ∧
                    ∃ w' ∈ ran F, ZFSet.pair (ZFSet.pair π η) w' ∈ F ∧ r ∈ w')) ∧
          (∀ p ∈ ρ 0,
            (p ∈ ρ 0 ∧
              (∀ π s, ZFSet.pair π s ∈ a → s ∈ ρ 0 →
                ∀ q ∈ ρ 0, ZFSet.pair q p ∈ ρ 1 → ZFSet.pair q s ∈ ρ 1 →
                  ∃ r ∈ ρ 0, ZFSet.pair r q ∈ ρ 1 ∧
                    ∃ η t, ZFSet.pair η t ∈ b ∧ t ∈ ρ 0 ∧ ZFSet.pair r t ∈ ρ 1 ∧
                      ∃ w' ∈ ran F, ZFSet.pair (ZFSet.pair π η) w' ∈ F ∧ r ∈ w') ∧
              (∀ η t, ZFSet.pair η t ∈ b → t ∈ ρ 0 →
                ∀ q ∈ ρ 0, ZFSet.pair q p ∈ ρ 1 → ZFSet.pair q t ∈ ρ 1 →
                  ∃ r ∈ ρ 0, ZFSet.pair r q ∈ ρ 1 ∧
                    ∃ π s, ZFSet.pair π s ∈ a ∧ s ∈ ρ 0 ∧ ZFSet.pair r s ∈ ρ 1 ∧
                      ∃ w' ∈ ran F, ZFSet.pair (ZFSet.pair π η) w' ∈ F ∧ r ∈ w')) →
            p ∈ w)) ∧
      ∃ w ∈ ran F, ZFSet.pair (ZFSet.pair (ρ 3) (ρ 4)) w ∈ F ∧ ρ 2 ∈ w) :=
    ((pureDelta0_isForcesEqApprox.reindex
      (fun | 0 => 0 | 1 => 1 | _ => 2)).and hPairInF).toPureFormula.ex
  obtain ⟨φ, hφ⟩ := hPF
  refine ⟨φ, fun {θ} hθM hθReg hWθ poset hPowH _ {p a b} hp ha hb ρ h0 h1 h2 h3 h4 hρH => ?_⟩
  have hHTrans := heredCardLtIn_isTransitive hθM hθReg.1
  rw [hφ { z | z ∈ heredCardLtIn M θ } (fun _ _ hu hv => hHTrans _ hu hv) ρ hρH]
  simp only [h0, h1, h2, h3, h4, Set.mem_ofPred_eq]
  constructor
  · rintro ⟨F, _, hApproxRaw, w, _, habw, hpw⟩
    have hApprox : IsForcesEqApprox poset F :=
      (isForcesEqApprox_iff_pureDelta0 poset F).mpr hApproxRaw
    have hdom : ZFSet.pair a b ∈ dom F := mem_dom.mpr ⟨w, habw⟩
    exact (hApprox.mem_apply_iff hdom).mp ((apply_eq_of_mem hApprox.1 habw).symm ▸ hpw)
  · intro hFEq
    obtain ⟨F, hFH, hApprox, habF⟩ :=
      exists_forcesEqApprox_mem_heredCardLtIn hθM hθReg hWθ poset hPowH ha hb
    refine ⟨F, hFH, (isForcesEqApprox_iff_pureDelta0 poset F).mp hApprox,
      apply F (ZFSet.pair a b), mem_ran.mpr ⟨_, pair_apply_mem hApprox.1 habF⟩,
      pair_apply_mem hApprox.1 habF, (hApprox.mem_apply_iff habF).mpr hFEq⟩

/-- `PureFormula` expressing `ForcesMem poset p σ τ` over `H(θ)^M`
(indices: `0=P, 1=le, 2=p, 3=σ, 4=τ`). -/
theorem exists_formula_forcesMem :
    ∃ φ : ZFFormula, ∀ {θ : ZFSet.{u}}, θ ∈ M → IsRegularCardinalIn M θ →
      ZFSet.omega.{u} ∈ θ → ∀ (poset : ForcingPoset M),
      TransitiveModel.powersetIn M poset.P ∈ heredCardLtIn M θ →
      poset.le ∈ heredCardLtIn M θ →
      ∀ {p σ τ : ZFSet.{u}}, p ∈ heredCardLtIn M θ → σ ∈ heredCardLtIn M θ →
      τ ∈ heredCardLtIn M θ → ∀ (ρ : ℕ → ZFSet.{u}),
      ρ 0 = poset.P → ρ 1 = poset.le → ρ 2 = p → ρ 3 = σ → ρ 4 = τ →
      (∀ i, ρ i ∈ heredCardLtIn M θ) →
      (Realize { z | z ∈ heredCardLtIn M θ } φ ρ ↔ ForcesMem poset p σ τ) := by
  obtain ⟨φEq, hφEq⟩ := exists_formula_forcesEq (M := M)
  have hPF_eq : PureFormula (fun T ρ => Realize T φEq ρ) := ⟨φEq, fun _ _ _ _ => Iff.rfl⟩
  -- `0=P, 1=le, 2=p, 3=σ, 4=τ`:
  -- `ball 0` (`0=q, 1=P, 2=le, 3=p, 4=σ, 5=τ`),
  -- `bex 1` (`0=r, 1=q, 2=P, 3=le, 4=p, 5=σ, 6=τ`),
  -- `bex_pair_mem 6` (`0=t, 1=η, 2=r, 3=q, 4=P, 5=le, 6=p, 7=σ, 8=τ`)
  let sh : ℕ → ℕ := fun | 0 => 4 | 1 => 5 | 2 => 2 | 3 => 7 | _ => 1
  have hPF : PureFormula (fun T ρ =>
      ρ 2 ∈ ρ 0 ∧
      ∀ q ∈ ρ 0, ZFSet.pair q (ρ 2) ∈ ρ 1 →
        ∃ r ∈ ρ 0, ZFSet.pair r q ∈ ρ 1 ∧
          ∃ η t, ZFSet.pair η t ∈ ρ 4 ∧ t ∈ ρ 0 ∧ ZFSet.pair r t ∈ ρ 1 ∧
            Realize T φEq (envCons t (envCons η (envCons r (envCons q ρ))) ∘ sh)) :=
    (PureDelta0.mem 2 0).toPureFormula.and
      (PureFormula.ball 0 ((PureDelta0.pair_mem 0 3 2).toPureFormula.imp
        (PureFormula.bex 1 ((PureDelta0.pair_mem 0 1 3).toPureFormula.and
          (PureFormula.bex_pair_mem 6 ((PureDelta0.mem 0 4).toPureFormula.and
            ((PureDelta0.pair_mem 2 0 5).toPureFormula.and (hPF_eq.reindex sh))))))))
  obtain ⟨φ, hφ⟩ := hPF
  refine ⟨φ, fun {θ} hθM hθReg hWθ poset hPowH hLeH {p σ τ} hp hσ hτ ρ h0 h1 h2 h3 h4 hρH => ?_⟩
  have hHTrans := heredCardLtIn_isTransitive hθM hθReg.1
  have hPH : poset.P ∈ heredCardLtIn M θ := h0 ▸ hρH 0
  rw [hφ { z | z ∈ heredCardLtIn M θ } (fun _ _ hu hv => hHTrans _ hu hv) ρ hρH]
  simp only [h0, h1, h2, h4]
  unfold ForcesMem
  refine and_congr_right fun _ => forall_congr' fun q => imp_congr_right fun hq =>
    imp_congr_right fun _ => exists_congr fun r => and_congr_right fun hr =>
    and_congr_right fun _ => exists_congr fun η => exists_congr fun t =>
    and_congr_right fun hηt => and_congr_right fun ht => and_congr_right fun _ => ?_
  have hηH : η ∈ heredCardLtIn M θ :=
    hHTrans _ (hHTrans _ (hHTrans _ hτ hηt) (ZFSet.mem_pair.mpr (Or.inl rfl)))
      (ZFSet.mem_singleton.mpr rfl)
  have hrH : r ∈ heredCardLtIn M θ := hHTrans _ hPH hr
  have hqH : q ∈ heredCardLtIn M θ := hHTrans _ hPH hq
  have htH : t ∈ heredCardLtIn M θ := hHTrans _ hPH ht
  exact hφEq hθM hθReg hWθ poset hPowH hLeH hrH hσ hηH
    (envCons t (envCons η (envCons r (envCons q ρ))) ∘ sh) h0 h1 rfl h3 rfl fun i => by
    rcases i with _ | _ | _ | _ | _
    · exact hρH 0
    · exact hρH 1
    · exact hrH
    · exact hρH 3
    · exact hηH

end ForcingAbsolutenessHTheta

end TopologyByExample.Forcing
