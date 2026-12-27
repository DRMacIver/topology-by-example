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
public import TopologyByExample.Forcing.HigherSouslin.Cardinals
public import TopologyByExample.Forcing.HigherSouslin.Chains
public import TopologyByExample.Forcing.HigherSouslin.Distributive
public import TopologyByExample.Forcing.HigherSouslin.GenericTree
public import TopologyByExample.Forcing.HigherSouslin.LowerBounds
public import TopologyByExample.Forcing.HigherSouslin.Model
public import TopologyByExample.Forcing.HigherSouslin.Poset
public import TopologyByExample.Forcing.HigherSouslin.PosetSize
public import TopologyByExample.Forcing.HigherSouslin.Sealing
public import TopologyByExample.Forcing.HigherSouslin.Sentence
public import TopologyByExample.Forcing.HigherSouslin.Sequences
public import TopologyByExample.Forcing.HigherSouslin.SmallForcing
public import TopologyByExample.Forcing.HigherSouslin.Souslin
public import TopologyByExample.Forcing.LeftSeparated.Limits
public import TopologyByExample.Forcing.PowerFunction.CohenAlephNat
public import TopologyByExample.Forcing.Preservation.Aleph2CC
public import TopologyByExample.Forcing.Sequence.Binary
import Mathlib.Tactic.Lemma

/-!
# A poset of countable left-separated bases

A condition consists of a countable subset of `ω₂` with two decreasing systems of clopen
neighbourhoods of its points, such that no neighbourhood of a point contains a smaller point. The
second system is discrete on the limit ordinals. A stronger condition has more points and keeps the
traces, inclusions and disjointness of the old basic sets.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

section

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-! ### Left-Separated Strictly Decreasing Clopen Bases and `leftSepBasePoset M` -/

/-- A countable left-separated, strictly decreasing, Hausdorff, clopen neighborhood base `B` on a
domain `D ⊆ ω₂^M`, discrete on `E ⊆ ω₂^M`. -/
def IsLeftSepBase (M : Set ZFSet.{u}) [TransitiveModel M] (E D B : ZFSet.{u}) : Prop :=
  ZFSet.IsFunc (ZFSet.prod D ZFSet.omega) (TransitiveModel.powersetIn M D) B ∧
  (∀ α ∈ D, ∀ n ∈ ZFSet.omega, α ∈ apply B (ZFSet.pair α n)) ∧
  (∀ α ∈ D, ∀ n ∈ ZFSet.omega, ∀ β ∈ apply B (ZFSet.pair α n), β = α ∨ α ∈ β) ∧
  (∀ α ∈ D, ∀ n ∈ ZFSet.omega,
    apply B (ZFSet.pair α (zfSucc n)) ⊆ apply B (ZFSet.pair α n) ∧
    ∃ z ∈ apply B (ZFSet.pair α n), z ∉ apply B (ZFSet.pair α (zfSucc n))) ∧
  (∀ α ∈ D, ∀ β ∈ D, α ≠ β → ∃ n ∈ ZFSet.omega, β ∉ apply B (ZFSet.pair α n)) ∧
  (∀ α ∈ D, ∀ n ∈ ZFSet.omega, ∀ β ∈ apply B (ZFSet.pair α n),
    ∃ m ∈ ZFSet.omega, apply B (ZFSet.pair β m) ⊆ apply B (ZFSet.pair α n)) ∧
  (∀ α ∈ D, ∀ n ∈ ZFSet.omega, ∀ β ∈ D, β ∉ apply B (ZFSet.pair α n) →
    ∃ m ∈ ZFSet.omega, apply B (ZFSet.pair β m) ∩ apply B (ZFSet.pair α n) = ∅) ∧
  (∀ α ∈ D, ∀ n ∈ ZFSet.omega, ∀ β ∈ apply B (ZFSet.pair α n), β ∈ E → β = α)

/-- Extension relation `LeftSepLe Dp Bp Dq Bq` meaning `(Dq, Bq)` extends `(Dp,
  Bp)` while preserving
traces on `Dp`, basic inclusions, and basic disjointness. -/
def LeftSepLe (Dp Bp Dq Bq : ZFSet.{u}) : Prop :=
  Dp ⊆ Dq ∧
  (∀ α ∈ Dp, ∀ n ∈ ZFSet.omega, apply Bq (ZFSet.pair α n) ∩ Dp = apply Bp (ZFSet.pair α n)) ∧
  (∀ α ∈ Dp, ∀ n ∈ ZFSet.omega, ∀ β ∈ Dp, ∀ m ∈ ZFSet.omega,
    apply Bp (ZFSet.pair β m) ⊆ apply Bp (ZFSet.pair α n) →
    apply Bq (ZFSet.pair β m) ⊆ apply Bq (ZFSet.pair α n)) ∧
  (∀ α ∈ Dp, ∀ n ∈ ZFSet.omega, ∀ β ∈ Dp, ∀ m ∈ ZFSet.omega,
    apply Bp (ZFSet.pair β m) ∩ apply Bp (ZFSet.pair α n) = ∅ →
    apply Bq (ZFSet.pair β m) ∩ apply Bq (ZFSet.pair α n) = ∅)

lemma leftSepLe_refl {E D B : ZFSet.{u}} (hB : IsLeftSepBase M E D B) (hDM : D ∈ M) :
    LeftSepLe D B D B := by
  refine ⟨fun _ h => h, fun α hα n hn => ?_, fun _ _ _ _ _ _ _ _ h => h,
    fun _ _ _ _ _ _ _ _ h => h⟩
  have hSub : apply B (ZFSet.pair α n) ⊆ D :=
    ((TransitiveModel.mem_powersetIn hDM).mp
      (apply_mem_codomain hB.1 (ZFSet.pair_mem_prod.mpr ⟨hα, hn⟩))).2
  ext x; rw [ZFSet.mem_inter]
  exact ⟨fun h => h.1, fun h => ⟨h, hSub h⟩⟩

lemma leftSepLe_trans {D1 B1 D2 B2 D3 B3 : ZFSet.{u}}
    (h32 : LeftSepLe D2 B2 D3 B3) (h21 : LeftSepLe D1 B1 D2 B2) :
    LeftSepLe D1 B1 D3 B3 := by
  refine ⟨fun x hx => h32.1 (h21.1 hx), fun α hα n hn => ?_,
    fun α hα n hn β hβ m hm h => h32.2.2.1 α (h21.1 hα) n hn β (h21.1 hβ) m hm
      (h21.2.2.1 α hα n hn β hβ m hm h),
    fun α hα n hn β hβ m hm h => h32.2.2.2 α (h21.1 hα) n hn β (h21.1 hβ) m hm
      (h21.2.2.2 α hα n hn β hβ m hm h)⟩
  ext x; rw [ZFSet.mem_inter, ← h21.2.1 α hα n hn, ZFSet.mem_inter, ← h32.2.1 α (h21.1 hα) n hn,
    ZFSet.mem_inter]
  exact ⟨fun ⟨h3, h1⟩ => ⟨⟨h3, h21.1 h1⟩, h1⟩, fun ⟨⟨h3, _⟩, h1⟩ => ⟨h3, h1⟩⟩

/-- For `m ≤ n` the basic set of `α` at `n` is contained in the basic set of `α` at `m`. -/
lemma isLeftSepBase_antitone_le {E D B : ZFSet.{u}} (hB : IsLeftSepBase M E D B)
    {α : ZFSet.{u}} (hα : α ∈ D) {m n : ℕ} (hmn : m ≤ n) :
    apply B (ZFSet.pair α (zfNat.{u} n)) ⊆ apply B (ZFSet.pair α (zfNat.{u} m)) := by
  induction hmn with
  | refl => exact fun _ h => h
  | step _ ih =>
    intro x hx
    exact ih ((hB.2.2.2.1 α hα (zfNat _) (zfNat_mem_omega _)).1 hx)

/-- A condition `(D, (B₁, B₂))` in `leftSepBasePoset M`: common countable `D ⊆ ω₂^M`, `B₁` an
unconstrained left-separated base on `D`, and `B₂` a left-separated base on `D` discrete on
`limitOrdsOmega2 M`. -/
def IsLeftSepBaseCond (M : Set ZFSet.{u}) [TransitiveModel M] (D B₁ B₂ : ZFSet.{u}) : Prop :=
  D ∈ cntSubsetsIn M (aleph2In M) ∧
  B₁ ∈ M ∧ B₂ ∈ M ∧
  IsLeftSepBase M ∅ D B₁ ∧
  IsLeftSepBase M (limitOrdsOmega2 M) D B₂

/-- Ambient ground-model set containing all base functions on countable subsets of `ω₂^M`. -/
def leftSepBaseSpace (M : Set ZFSet.{u}) [TransitiveModel M] : ZFSet.{u} :=
  cntSubsetsIn M (ZFSet.prod (ZFSet.prod (aleph2In M) ZFSet.omega) (cntSubsetsIn M (aleph2In M)))

lemma leftSepBaseSpace_mem : leftSepBaseSpace M ∈ M :=
  cntSubsetsIn_mem (TransitiveModel.prod_mem
    (TransitiveModel.prod_mem aleph2In_mem TransitiveModel.omega_mem)
    (cntSubsetsIn_mem aleph2In_mem))

lemma mem_leftSepBaseSpace_of_isLeftSepBase {E D B : ZFSet.{u}}
    (hDCnt : D ∈ cntSubsetsIn M (aleph2In M)) (hBM : B ∈ M) (hB : IsLeftSepBase M E D B) :
    B ∈ leftSepBaseSpace M := by
  have hT := TransitiveModel.trans (M := M)
  have h2M : aleph2In M ∈ M := aleph2In_mem
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hCM : cntSubsetsIn M (aleph2In M) ∈ M := cntSubsetsIn_mem h2M
  obtain ⟨hDM, hDSub, hDC⟩ := (mem_cntSubsetsIn h2M).mp hDCnt
  refine (mem_cntSubsetsIn (TransitiveModel.prod_mem (TransitiveModel.prod_mem h2M hW) hCM)).mpr
    ⟨hBM, fun z hz => ?_, ?_⟩
  · obtain ⟨pr, hpr, U, hUPow, rfl⟩ := ZFSet.mem_prod.mp (hB.1.1 hz)
    obtain ⟨α, hαD, n, hnW, rfl⟩ := ZFSet.mem_prod.mp hpr
    obtain ⟨hUM, hUSub⟩ := (TransitiveModel.mem_powersetIn hDM).mp hUPow
    have hUCnt : U ∈ cntSubsetsIn M (aleph2In M) :=
      (mem_cntSubsetsIn h2M).mpr ⟨hUM, fun x hx => hDSub (hUSub hx),
        isCountableIn_of_subset hUM hDM hUSub hDC⟩
    exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hDSub hαD, hnW⟩, hUCnt⟩
  · -- `B` is countable since `dom B = D × ω` is countable and `B` is a function.
    have hDWCnt : IsCountableIn M (ZFSet.prod D ZFSet.omega) := by
      refine hasInjectionIn_trans (TransitiveModel.prod_mem hDM hW)
        (TransitiveModel.prod_mem hW hW) hW
        (hasInjectionIn_prod_map hDM hW hW hW hDC (hasInjectionIn_refl hW))
        (hasInjectionIn_card_prod_self hW (isCardinalIn_alephNatIn 0) (fun _ h => h))
    let Φ := ZFSet.sep (fun pr => ∃ x ∈ ZFSet.prod D ZFSet.omega, ∃ z ∈ B,
        pr = ZFSet.pair x z ∧ ∃ U ∈ TransitiveModel.powersetIn M D, z = ZFSet.pair x U)
      (ZFSet.prod (ZFSet.prod D ZFSet.omega) B)
    have hΦM : Φ ∈ M := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ x ∈ ρ 1, ∃ z ∈ ρ 2, ρ 0 = ZFSet.pair x z ∧
            ∃ U ∈ ρ 3, z = ZFSet.pair x U) :=
        PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
          (PureDelta0.bex 5 (PureDelta0.isPair 2 0 1))))
      have hD1 := hRaw.toDefinable1 (M := M)
        [ZFSet.prod D ZFSet.omega, B, TransitiveModel.powersetIn M D] (fun z hz => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl | rfl
          · exact TransitiveModel.prod_mem hDM hW
          · exact hBM
          · exact TransitiveModel.powersetIn_mem hDM)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
        (TransitiveModel.prod_mem (TransitiveModel.prod_mem hDM hW) hBM)
    refine isCountableIn_of_hasSurjectionIn hBM (TransitiveModel.prod_mem hDM hW)
      ⟨Φ, hΦM, ⟨ZFSet.sep_subset, fun x hx => ?_⟩, fun z hz => ?_⟩ hDWCnt
    · obtain ⟨U, hxU, hUniq⟩ := hB.1.2 x hx
      have hUPow := (ZFSet.pair_mem_prod.mp (hB.1.1 hxU)).2
      refine ⟨ZFSet.pair x U, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hx, hxU⟩,
        x, hx, ZFSet.pair x U, hxU, rfl, U, hUPow, rfl⟩, fun z' hz' => ?_⟩
      obtain ⟨_, _, _, _, hz'B, hEq, U', _, rfl⟩ := ZFSet.mem_sep.mp hz'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
      rw [hUniq U' hz'B]
    · obtain ⟨x, hx, U, hUPow, rfl⟩ := ZFSet.mem_prod.mp (hB.1.1 hz)
      exact ⟨x, hx, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hx, hz⟩,
        x, hx, ZFSet.pair x U, hz, rfl, U, hUPow, rfl⟩⟩

/-- Definability of `IsLeftSepBase M E` as a `Definable2 M` predicate in `(D, B)`. -/
lemma definable2_isLeftSepBase {E : ZFSet.{u}} (hEM : E ∈ M) :
    Definable2 M (fun D B => IsLeftSepBase M E D B) := by
  have hT := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      -- `0 = D`, `1 = B`, `2 = ω`, `3 = E`
      -- (1) `B` is a function `(D × ω) → 𝒫(D)`
      (∀ z ∈ ρ 1, ∃ α ∈ ρ 0, ∃ n ∈ ρ 2, ∃ U ∈ ran (ρ 1), (∀ x ∈ U, x ∈ ρ 0) ∧
        ∃ pr ∈ dom (ρ 1), pr = ZFSet.pair α n ∧ z = ZFSet.pair pr U) ∧
      (∀ α ∈ ρ 0, ∀ n ∈ ρ 2, ∃ U ∈ ran (ρ 1), (∀ x ∈ U, x ∈ ρ 0) ∧
        (∃ pr ∈ dom (ρ 1), pr = ZFSet.pair α n ∧ ZFSet.pair pr U ∈ ρ 1) ∧
        ∀ U' ∈ ran (ρ 1), (∃ pr ∈ dom (ρ 1), pr = ZFSet.pair α n ∧ ZFSet.pair pr U' ∈ ρ 1) →
          U' = U) ∧
      -- (2)+(3)+(8) `mem_self`, `left_sep`, `E_discrete`
      (∀ α ∈ ρ 0, ∀ n ∈ ρ 2, ∀ pr ∈ dom (ρ 1), pr = ZFSet.pair α n →
        ∀ U ∈ ran (ρ 1), ZFSet.pair pr U ∈ ρ 1 →
          α ∈ U ∧ (∀ β ∈ U, β = α ∨ α ∈ β) ∧ (∀ β ∈ U, β ∈ ρ 3 → β = α)) ∧
      -- (4) `strict_antitone`
      (∀ α ∈ ρ 0, ∀ n ∈ ρ 2, ∀ sn ∈ ρ 2, (∀ z ∈ sn, z = n ∨ z ∈ n) ∧ n ∈ sn ∧ (∀ z ∈ n, z ∈ sn) →
        ∀ p1 ∈ dom (ρ 1), p1 = ZFSet.pair α n → ∀ U1 ∈ ran (ρ 1), ZFSet.pair p1 U1 ∈ ρ 1 →
        ∀ p2 ∈ dom (ρ 1), p2 = ZFSet.pair α sn → ∀ U2 ∈ ran (ρ 1), ZFSet.pair p2 U2 ∈ ρ 1 →
          (∀ z ∈ U2, z ∈ U1) ∧ ∃ z ∈ U1, z ∉ U2) ∧
      -- (5) `separates`
      (∀ α ∈ ρ 0, ∀ β ∈ ρ 0, α ≠ β →
        ∃ n ∈ ρ 2, ∃ pr ∈ dom (ρ 1), pr = ZFSet.pair α n ∧
          ∃ U ∈ ran (ρ 1), ZFSet.pair pr U ∈ ρ 1 ∧ β ∉ U) ∧
      -- (6) `open_base`
      (∀ α ∈ ρ 0, ∀ n ∈ ρ 2, ∀ pr ∈ dom (ρ 1), pr = ZFSet.pair α n →
        ∀ U ∈ ran (ρ 1), ZFSet.pair pr U ∈ ρ 1 → ∀ β ∈ U,
          ∃ m ∈ ρ 2, ∃ pr2 ∈ dom (ρ 1), pr2 = ZFSet.pair β m ∧
            ∃ V ∈ ran (ρ 1), ZFSet.pair pr2 V ∈ ρ 1 ∧ ∀ z ∈ V, z ∈ U) ∧
      -- (7) `closed_base`
      (∀ α ∈ ρ 0, ∀ n ∈ ρ 2, ∀ pr ∈ dom (ρ 1), pr = ZFSet.pair α n →
        ∀ U ∈ ran (ρ 1), ZFSet.pair pr U ∈ ρ 1 → ∀ β ∈ ρ 0, β ∉ U →
          ∃ m ∈ ρ 2, ∃ pr2 ∈ dom (ρ 1), pr2 = ZFSet.pair β m ∧
            ∃ V ∈ ran (ρ 1), ZFSet.pair pr2 V ∈ ρ 1 ∧ ∀ z ∈ V, z ∉ U)) := by
    refine PureDelta0.and ?_ (PureDelta0.and ?_ (PureDelta0.and ?_ (PureDelta0.and ?_
      (PureDelta0.and ?_ (PureDelta0.and ?_ ?_)))))
    · exact PureDelta0.ball 1 (PureDelta0.bex 1 (PureDelta0.bex 4 (PureDelta0.bex_ran 4
        ((PureDelta0.ball 0 (PureDelta0.mem 0 5)).and
          (PureDelta0.bex_dom 5 ((PureDelta0.isPair 3 2 0).and (PureDelta0.isPair 0 1 4)))))))
    · exact PureDelta0.ball 0 (PureDelta0.ball 3 (PureDelta0.bex_ran 3
        ((PureDelta0.ball 0 (PureDelta0.mem 0 4)).and
          ((PureDelta0.bex_dom 4 ((PureDelta0.isPair 3 2 0).and (PureDelta0.pair_mem 0 1 5))).and
           (PureDelta0.ball_ran 4 ((PureDelta0.bex_dom 5 ((PureDelta0.isPair 4 3 0).and
             (PureDelta0.pair_mem 0 1 6))).imp (PureDelta0.eq 0 1)))))))
    · exact PureDelta0.ball 0 (PureDelta0.ball 3 (PureDelta0.ball_dom 3
        ((PureDelta0.isPair 2 1 0).imp (PureDelta0.ball_ran 4 ((PureDelta0.pair_mem 1 0 5).imp
          ((PureDelta0.mem 3 0).and
            ((PureDelta0.ball 0 ((PureDelta0.eq 0 4).or (PureDelta0.mem 4 0))).and
             (PureDelta0.ball 0 ((PureDelta0.mem 0 8).imp (PureDelta0.eq 0 4))))))))))
    · exact PureDelta0.ball 0 (PureDelta0.ball 3 (PureDelta0.ball 4
        ((((PureDelta0.ball 0 ((PureDelta0.eq 0 2).or (PureDelta0.mem 0 2))).and
          ((PureDelta0.mem 1 0).and (PureDelta0.ball 1 (PureDelta0.mem 0 1))))).imp
          (PureDelta0.ball_dom 4 ((PureDelta0.isPair 3 2 0).imp
            (PureDelta0.ball_ran 5 ((PureDelta0.pair_mem 1 0 6).imp
              (PureDelta0.ball_dom 6 ((PureDelta0.isPair 5 3 0).imp
                (PureDelta0.ball_ran 7 ((PureDelta0.pair_mem 1 0 8).imp
                  ((PureDelta0.ball 0 (PureDelta0.mem 0 3)).and
                    (PureDelta0.bex 2 (PureDelta0.mem 0 1).not)))))))))))))
    · exact PureDelta0.ball 0 (PureDelta0.ball 1 ((PureDelta0.eq 1 0).not.imp
        (PureDelta0.bex 4 (PureDelta0.bex_dom 4 ((PureDelta0.isPair 3 1 0).and
          (PureDelta0.bex_ran 5 ((PureDelta0.pair_mem 1 0 6).and (PureDelta0.mem 3 0).not)))))))
    · exact PureDelta0.ball 0 (PureDelta0.ball 3 (PureDelta0.ball_dom 3
        ((PureDelta0.isPair 2 1 0).imp (PureDelta0.ball_ran 4 ((PureDelta0.pair_mem 1 0 5).imp
          (PureDelta0.ball 0 (PureDelta0.bex 7 (PureDelta0.bex_dom 7
            ((PureDelta0.isPair 2 1 0).and (PureDelta0.bex_ran 8
              ((PureDelta0.pair_mem 1 0 9).and (PureDelta0.ball 0 (PureDelta0.mem 0 5)))))))))))))
    · exact PureDelta0.ball 0 (PureDelta0.ball 3 (PureDelta0.ball_dom 3
        ((PureDelta0.isPair 2 1 0).imp (PureDelta0.ball_ran 4 ((PureDelta0.pair_mem 1 0 5).imp
          (PureDelta0.ball 4 ((PureDelta0.mem 0 1).not.imp
            (PureDelta0.bex 7 (PureDelta0.bex_dom 7 ((PureDelta0.isPair 2 1 0).and
              (PureDelta0.bex_ran 8 ((PureDelta0.pair_mem 1 0 9).and
                (PureDelta0.ball 0 (PureDelta0.mem 0 5).not)))))))))))))
  have hD2 := hRaw.toDefinable2 (M := M) [ZFSet.omega, E] (fun z hz => by
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
    rcases hz with rfl | rfl <;> assumption)
  refine hD2.of_iff fun ρ hρ => ?_
  simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ,
    IsLeftSepBase]
  let D := ρ 0; let B := ρ 1
  have hDM : D ∈ M := hρ 0; have hBM : B ∈ M := hρ 1
  have hFuncIff : ((∀ z ∈ B, ∃ α ∈ D, ∃ n ∈ ZFSet.omega, ∃ U ∈ ran B, (∀ x ∈ U, x ∈ D) ∧
        ∃ pr ∈ dom B, pr = ZFSet.pair α n ∧ z = ZFSet.pair pr U) ∧
      (∀ α ∈ D, ∀ n ∈ ZFSet.omega, ∃ U ∈ ran B, (∀ x ∈ U, x ∈ D) ∧
        (∃ pr ∈ dom B, pr = ZFSet.pair α n ∧ ZFSet.pair pr U ∈ B) ∧
        ∀ U' ∈ ran B, (∃ pr ∈ dom B, pr = ZFSet.pair α n ∧ ZFSet.pair pr U' ∈ B) → U' = U)) ↔
      ZFSet.IsFunc (ZFSet.prod D ZFSet.omega) (TransitiveModel.powersetIn M D) B := by
    constructor
    · rintro ⟨h1, h2⟩
      refine ⟨fun z hz => ?_, fun pr hpr => ?_⟩
      · obtain ⟨α, hαD, n, hnW, U, hURan, hUSub, p, _, rfl, rfl⟩ := h1 z hz
        exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hαD, hnW⟩,
          (TransitiveModel.mem_powersetIn hDM).mpr ⟨hT (ran_mem hBM) hURan, hUSub⟩⟩
      · obtain ⟨α, hαD, n, hnW, rfl⟩ := ZFSet.mem_prod.mp hpr
        obtain ⟨U, _, _, ⟨_, _, rfl, hMem⟩, hUniq⟩ := h2 α hαD n hnW
        exact ⟨U, hMem, fun U' hU' =>
          hUniq U' (mem_ran.mpr ⟨_, hU'⟩) ⟨_, mem_dom.mpr ⟨U', hU'⟩, rfl, hU'⟩⟩
    · intro hF
      refine ⟨fun z hz => ?_, fun α hαD n hnW => ?_⟩
      · obtain ⟨pr, hpr, U, hUPow, rfl⟩ := ZFSet.mem_prod.mp (hF.1 hz)
        obtain ⟨α, hαD, n, hnW, rfl⟩ := ZFSet.mem_prod.mp hpr
        exact ⟨α, hαD, n, hnW, U, mem_ran.mpr ⟨_, hz⟩,
          ((TransitiveModel.mem_powersetIn hDM).mp hUPow).2,
          ZFSet.pair α n, mem_dom.mpr ⟨U, hz⟩, rfl, rfl⟩
      · obtain ⟨U, hMem, hUniq⟩ := hF.2 (ZFSet.pair α n) (ZFSet.pair_mem_prod.mpr ⟨hαD, hnW⟩)
        exact ⟨U, mem_ran.mpr ⟨_, hMem⟩,
          ((TransitiveModel.mem_powersetIn hDM).mp (ZFSet.pair_mem_prod.mp (hF.1 hMem)).2).2,
          ⟨_, mem_dom.mpr ⟨U, hMem⟩, rfl, hMem⟩,
          fun U' _ ⟨_, _, rfl, hU'⟩ => hUniq U' hU'⟩
  have hSuccIff : ∀ n sn : ZFSet.{u},
      ((∀ z ∈ sn, z = n ∨ z ∈ n) ∧ n ∈ sn ∧ ∀ z ∈ n, z ∈ sn) ↔ sn = zfSucc n := by
    intro n sn; constructor
    · rintro ⟨h1, h2, h3⟩; ext z; rw [mem_zfSucc]
      refine ⟨fun hz => h1 z hz, fun hz => ?_⟩
      rcases hz with rfl | hz
      · exact h2
      · exact h3 z hz
    · intro h; rw [h]
      exact ⟨fun z hz => mem_zfSucc.mp hz, mem_zfSucc_self n, fun z hz =>
        mem_zfSucc.mpr (Or.inr hz)⟩
  have hApp : ZFSet.IsFunc (ZFSet.prod D ZFSet.omega) (TransitiveModel.powersetIn M D) B →
      ∀ α ∈ D, ∀ n ∈ ZFSet.omega,
        ZFSet.pair α n ∈ dom B ∧ apply B (ZFSet.pair α n) ∈ ran B ∧
        ZFSet.pair (ZFSet.pair α n) (apply B (ZFSet.pair α n)) ∈ B ∧
        ∀ U, ZFSet.pair (ZFSet.pair α n) U ∈ B ↔ U = apply B (ZFSet.pair α n) := by
    intro hF α hα n hn
    have hp : ZFSet.pair α n ∈ dom B := dom_eq_of_isFunc hF ▸ ZFSet.pair_mem_prod.mpr ⟨hα, hn⟩
    have hm := pair_apply_mem (isFunction_of_isFunc hF) hp
    exact ⟨hp, mem_ran.mpr ⟨_, hm⟩, hm,
      fun U => ⟨fun h => (isFunction_of_isFunc hF).2 _ U _ h hm, fun h => h ▸ hm⟩⟩
  rw [← and_assoc]
  constructor
  · rintro ⟨hFraw, h238, h4, h5, h6, h7⟩
    have hF := hFuncIff.mp hFraw
    have hA := hApp hF
    refine ⟨hF, fun α hα n hn => ?_, fun α hα n hn => ?_, fun α hα n hn => ?_,
      fun α hα β hβ hne => ?_, fun α hα n hn β hβU => ?_, fun α hα n hn β hβD hβNot => ?_,
      fun α hα n hn => ?_⟩
    · obtain ⟨hp, hU, hMem, _⟩ := hA α hα n hn
      exact (h238 α hα n hn _ hp rfl _ hU hMem).1
    · obtain ⟨hp, hU, hMem, _⟩ := hA α hα n hn
      exact (h238 α hα n hn _ hp rfl _ hU hMem).2.1
    · obtain ⟨hp1, hU1, hM1, _⟩ := hA α hα n hn
      obtain ⟨hp2, hU2, hM2, _⟩ := hA α hα (zfSucc n) (zfSucc_mem_omega hn)
      exact h4 α hα n hn (zfSucc n) (zfSucc_mem_omega hn) ((hSuccIff n _).mpr rfl)
        _ hp1 rfl _ hU1 hM1 _ hp2 rfl _ hU2 hM2
    · obtain ⟨n, hnW, _, _, rfl, U, _, hMem, hNot⟩ := h5 α hα β hβ hne
      exact ⟨n, hnW, ((hA α hα n hnW).2.2.2 U).mp hMem ▸ hNot⟩
    · obtain ⟨hp, hU, hMem, _⟩ := hA α hα n hn
      have hβD : β ∈ D := ((TransitiveModel.mem_powersetIn hDM).mp
        (ZFSet.pair_mem_prod.mp (hF.1 hMem)).2).2 hβU
      obtain ⟨m, hmW, _, _, rfl, V, _, hVMem, hVSub⟩ := h6 α hα n hn _ hp rfl _ hU hMem β hβU
      exact ⟨m, hmW, ((hA β hβD m hmW).2.2.2 V).mp hVMem ▸ hVSub⟩
    · obtain ⟨hp, hU, hMem, _⟩ := hA α hα n hn
      obtain ⟨m, hmW, _, _, rfl, V, _, hVMem, hVDisj⟩ := h7 α hα n hn _ hp rfl _ hU hMem β hβD hβNot
      refine ⟨m, hmW, ZFSet.ext fun z => ?_⟩
      simp only [ZFSet.mem_inter, ZFSet.notMem_empty, iff_false, not_and]
      rw [← ((hA β hβD m hmW).2.2.2 V).mp hVMem]
      exact hVDisj z
    · obtain ⟨hp, hU, hMem, _⟩ := hA α hα n hn
      exact (h238 α hα n hn _ hp rfl _ hU hMem).2.2
  · rintro ⟨hF, hSelf, hLeft, hStrict, hSep, hOpen, hClosed, hDisc⟩
    have hA := hApp hF
    refine ⟨hFuncIff.mpr hF, ?_, ?_, ?_, ?_, ?_⟩
    · intro α hα n hn _ _ rfl U _ hMem
      rw [((hA α hα n hn).2.2.2 U).mp hMem]
      exact ⟨hSelf α hα n hn, hLeft α hα n hn, hDisc α hα n hn⟩
    · intro α hα n hn sn hsn hSucc _ _ rfl U1 _ hM1 _ _ rfl U2 _ hM2
      have hsnEq := (hSuccIff n sn).mp hSucc
      subst hsnEq
      rw [((hA α hα n hn).2.2.2 U1).mp hM1, ((hA α hα (zfSucc n) hsn).2.2.2 U2).mp hM2]
      exact hStrict α hα n hn
    · intro α hα β hβ hne
      obtain ⟨n, hnW, hNot⟩ := hSep α hα β hβ hne
      obtain ⟨hp, hU, hMem, _⟩ := hA α hα n hnW
      exact ⟨n, hnW, _, hp, rfl, _, hU, hMem, hNot⟩
    · intro α hα n hn _ _ rfl U _ hMem β hβU
      have hUEq := ((hA α hα n hn).2.2.2 U).mp hMem
      subst hUEq
      have hβD : β ∈ D := ((TransitiveModel.mem_powersetIn hDM).mp
        (ZFSet.pair_mem_prod.mp (hF.1 hMem)).2).2 hβU
      obtain ⟨m, hmW, hSub⟩ := hOpen α hα n hn β hβU
      obtain ⟨hp, hV, hVMem, _⟩ := hA β hβD m hmW
      exact ⟨m, hmW, _, hp, rfl, _, hV, hVMem, hSub⟩
    · intro α hα n hn _ _ rfl U _ hMem β hβD hβNot
      have hUEq := ((hA α hα n hn).2.2.2 U).mp hMem
      subst hUEq
      obtain ⟨m, hmW, hDisj⟩ := hClosed α hα n hn β hβD hβNot
      obtain ⟨hp, hV, hVMem, _⟩ := hA β hβD m hmW
      exact ⟨m, hmW, _, hp, rfl, _, hV, hVMem, fun z hzV hzU =>
        ZFSet.notMem_empty z (hDisj ▸ ZFSet.mem_inter.mpr ⟨hzV, hzU⟩)⟩

/-- `PureDelta0`-definability of the expanded `LeftSepLe` predicate on `(Dp, Bp, Dq, Bq)`. -/
private lemma definable4_leftSepLe_pred :
    DefinablePred M (fun ρ =>
      (∀ x ∈ ρ 0, x ∈ ρ 2) ∧
      (∀ α ∈ ρ 0, ∀ n ∈ ZFSet.omega, ∀ pr ∈ dom (ρ 1), pr = ZFSet.pair α n →
        ∀ Up ∈ ran (ρ 1), ZFSet.pair pr Up ∈ ρ 1 →
        ∀ Uq ∈ ran (ρ 3), ZFSet.pair pr Uq ∈ ρ 3 →
          (∀ z ∈ Uq, z ∈ ρ 0 → z ∈ Up) ∧ (∀ z ∈ Up, z ∈ Uq ∧ z ∈ ρ 0)) ∧
      (∀ α ∈ ρ 0, ∀ n ∈ ZFSet.omega, ∀ β ∈ ρ 0, ∀ m ∈ ZFSet.omega,
        ∀ p1 ∈ dom (ρ 1), p1 = ZFSet.pair α n → ∀ U1 ∈ ran (ρ 1), ZFSet.pair p1 U1 ∈ ρ 1 →
        ∀ p2 ∈ dom (ρ 1), p2 = ZFSet.pair β m → ∀ V1 ∈ ran (ρ 1), ZFSet.pair p2 V1 ∈ ρ 1 →
        (∀ z ∈ V1, z ∈ U1) →
        ∀ U2 ∈ ran (ρ 3), ZFSet.pair p1 U2 ∈ ρ 3 →
        ∀ V2 ∈ ran (ρ 3), ZFSet.pair p2 V2 ∈ ρ 3 → ∀ z ∈ V2, z ∈ U2) ∧
      (∀ α ∈ ρ 0, ∀ n ∈ ZFSet.omega, ∀ β ∈ ρ 0, ∀ m ∈ ZFSet.omega,
        ∀ p1 ∈ dom (ρ 1), p1 = ZFSet.pair α n → ∀ U1 ∈ ran (ρ 1), ZFSet.pair p1 U1 ∈ ρ 1 →
        ∀ p2 ∈ dom (ρ 1), p2 = ZFSet.pair β m → ∀ V1 ∈ ran (ρ 1), ZFSet.pair p2 V1 ∈ ρ 1 →
        (∀ z ∈ V1, z ∉ U1) →
        ∀ U2 ∈ ran (ρ 3), ZFSet.pair p1 U2 ∈ ρ 3 →
        ∀ V2 ∈ ran (ρ 3), ZFSet.pair p2 V2 ∈ ρ 3 → ∀ z ∈ V2, z ∉ U2)) := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hLeRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      (∀ x ∈ ρ 0, x ∈ ρ 2) ∧
      (∀ α ∈ ρ 0, ∀ n ∈ ρ 4, ∀ pr ∈ dom (ρ 1), pr = ZFSet.pair α n →
        ∀ Up ∈ ran (ρ 1), ZFSet.pair pr Up ∈ ρ 1 →
        ∀ Uq ∈ ran (ρ 3), ZFSet.pair pr Uq ∈ ρ 3 →
          (∀ z ∈ Uq, z ∈ ρ 0 → z ∈ Up) ∧ (∀ z ∈ Up, z ∈ Uq ∧ z ∈ ρ 0)) ∧
      (∀ α ∈ ρ 0, ∀ n ∈ ρ 4, ∀ β ∈ ρ 0, ∀ m ∈ ρ 4,
        ∀ p1 ∈ dom (ρ 1), p1 = ZFSet.pair α n → ∀ U1 ∈ ran (ρ 1), ZFSet.pair p1 U1 ∈ ρ 1 →
        ∀ p2 ∈ dom (ρ 1), p2 = ZFSet.pair β m → ∀ V1 ∈ ran (ρ 1), ZFSet.pair p2 V1 ∈ ρ 1 →
        (∀ z ∈ V1, z ∈ U1) →
        ∀ U2 ∈ ran (ρ 3), ZFSet.pair p1 U2 ∈ ρ 3 →
        ∀ V2 ∈ ran (ρ 3), ZFSet.pair p2 V2 ∈ ρ 3 → ∀ z ∈ V2, z ∈ U2) ∧
      (∀ α ∈ ρ 0, ∀ n ∈ ρ 4, ∀ β ∈ ρ 0, ∀ m ∈ ρ 4,
        ∀ p1 ∈ dom (ρ 1), p1 = ZFSet.pair α n → ∀ U1 ∈ ran (ρ 1), ZFSet.pair p1 U1 ∈ ρ 1 →
        ∀ p2 ∈ dom (ρ 1), p2 = ZFSet.pair β m → ∀ V1 ∈ ran (ρ 1), ZFSet.pair p2 V1 ∈ ρ 1 →
        (∀ z ∈ V1, z ∉ U1) →
        ∀ U2 ∈ ran (ρ 3), ZFSet.pair p1 U2 ∈ ρ 3 →
        ∀ V2 ∈ ran (ρ 3), ZFSet.pair p2 V2 ∈ ρ 3 → ∀ z ∈ V2, z ∉ U2)) := by
    refine PureDelta0.and ?_ (PureDelta0.and ?_ (PureDelta0.and ?_ ?_))
    · exact PureDelta0.ball 0 (PureDelta0.mem 0 3)
    · exact PureDelta0.ball 0 (PureDelta0.ball 5 (PureDelta0.ball_dom 3
        ((PureDelta0.isPair 2 1 0).imp (PureDelta0.ball_ran 4 ((PureDelta0.pair_mem 1 0 5).imp
          (PureDelta0.ball_ran 7 ((PureDelta0.pair_mem 2 0 8).imp
            ((PureDelta0.ball 0 ((PureDelta0.mem 0 6).imp (PureDelta0.mem 0 2))).and
             (PureDelta0.ball 1 ((PureDelta0.mem 0 1).and (PureDelta0.mem 0 6)))))))))))
    · exact PureDelta0.ball 0 (PureDelta0.ball 5 (PureDelta0.ball 2 (PureDelta0.ball 7
        (PureDelta0.ball_dom 5 ((PureDelta0.isPair 4 3 0).imp
          (PureDelta0.ball_ran 6 ((PureDelta0.pair_mem 1 0 7).imp
            (PureDelta0.ball_dom 7 ((PureDelta0.isPair 4 3 0).imp
              (PureDelta0.ball_ran 8 ((PureDelta0.pair_mem 1 0 9).imp
                ((PureDelta0.ball 0 (PureDelta0.mem 0 3)).imp
                  (PureDelta0.ball_ran 11 ((PureDelta0.pair_mem 4 0 12).imp
                    (PureDelta0.ball_ran 12 ((PureDelta0.pair_mem 3 0 13).imp
                      (PureDelta0.ball 0 (PureDelta0.mem 0 2))))))))))))))))))
    · exact PureDelta0.ball 0 (PureDelta0.ball 5 (PureDelta0.ball 2 (PureDelta0.ball 7
        (PureDelta0.ball_dom 5 ((PureDelta0.isPair 4 3 0).imp
          (PureDelta0.ball_ran 6 ((PureDelta0.pair_mem 1 0 7).imp
            (PureDelta0.ball_dom 7 ((PureDelta0.isPair 4 3 0).imp
              (PureDelta0.ball_ran 8 ((PureDelta0.pair_mem 1 0 9).imp
                ((PureDelta0.ball 0 (PureDelta0.mem 0 3).not).imp
                  (PureDelta0.ball_ran 11 ((PureDelta0.pair_mem 4 0 12).imp
                    (PureDelta0.ball_ran 12 ((PureDelta0.pair_mem 3 0 13).imp
                      (PureDelta0.ball 0 (PureDelta0.mem 0 2).not)))))))))))))))))
  have hD0 : DefinablePred M (fun ρ =>
      (∀ x ∈ ρ 1, x ∈ ρ 3) ∧
      (∀ α ∈ ρ 1, ∀ n ∈ ρ 0, ∀ pr ∈ dom (ρ 2), pr = ZFSet.pair α n →
        ∀ Up ∈ ran (ρ 2), ZFSet.pair pr Up ∈ ρ 2 →
        ∀ Uq ∈ ran (ρ 4), ZFSet.pair pr Uq ∈ ρ 4 →
          (∀ z ∈ Uq, z ∈ ρ 1 → z ∈ Up) ∧ (∀ z ∈ Up, z ∈ Uq ∧ z ∈ ρ 1)) ∧
      (∀ α ∈ ρ 1, ∀ n ∈ ρ 0, ∀ β ∈ ρ 1, ∀ m ∈ ρ 0,
        ∀ p1 ∈ dom (ρ 2), p1 = ZFSet.pair α n → ∀ U1 ∈ ran (ρ 2), ZFSet.pair p1 U1 ∈ ρ 2 →
        ∀ p2 ∈ dom (ρ 2), p2 = ZFSet.pair β m → ∀ V1 ∈ ran (ρ 2), ZFSet.pair p2 V1 ∈ ρ 2 →
        (∀ z ∈ V1, z ∈ U1) →
        ∀ U2 ∈ ran (ρ 4), ZFSet.pair p1 U2 ∈ ρ 4 →
        ∀ V2 ∈ ran (ρ 4), ZFSet.pair p2 V2 ∈ ρ 4 → ∀ z ∈ V2, z ∈ U2) ∧
      (∀ α ∈ ρ 1, ∀ n ∈ ρ 0, ∀ β ∈ ρ 1, ∀ m ∈ ρ 0,
        ∀ p1 ∈ dom (ρ 2), p1 = ZFSet.pair α n → ∀ U1 ∈ ran (ρ 2), ZFSet.pair p1 U1 ∈ ρ 2 →
        ∀ p2 ∈ dom (ρ 2), p2 = ZFSet.pair β m → ∀ V1 ∈ ran (ρ 2), ZFSet.pair p2 V1 ∈ ρ 2 →
        (∀ z ∈ V1, z ∉ U1) →
        ∀ U2 ∈ ran (ρ 4), ZFSet.pair p1 U2 ∈ ρ 4 →
        ∀ V2 ∈ ran (ρ 4), ZFSet.pair p2 V2 ∈ ρ 4 → ∀ z ∈ V2, z ∉ U2)) :=
    (hLeRaw.toDefinablePred (M := M)).reindex
      (fun | 0 => 1 | 1 => 2 | 2 => 3 | 3 => 4 | 4 => 0 | n => n)
  exact (hD0.spec hW).of_iff fun _ _ => by simp only [envCons_zero, envCons_succ]

/-- Definability of `LeftSepLe` as a `Definable2 M` predicate on pairs `(D, B)` (encoded via
`(Dp, Bp)` and `(Dq, Bq)` when `Bp, Bq` are functions). -/
private lemma definable4_leftSepLe_pair :
    Definable2 M (fun q p =>
      ∃ Dq ∈ cntSubsetsIn M (aleph2In M), ∃ Bq1 ∈ leftSepBaseSpace M, ∃ Bq2 ∈ leftSepBaseSpace M,
      ∃ Dp ∈ cntSubsetsIn M (aleph2In M), ∃ Bp1 ∈ leftSepBaseSpace M, ∃ Bp2 ∈ leftSepBaseSpace M,
        q = ZFSet.pair Dq (ZFSet.pair Bq1 Bq2) ∧ p = ZFSet.pair Dp (ZFSet.pair Bp1 Bp2) ∧
        IsLeftSepBase M ∅ Dp Bp1 ∧ IsLeftSepBase M ∅ Dq Bq1 ∧
        IsLeftSepBase M (limitOrdsOmega2 M) Dp Bp2 ∧ IsLeftSepBase M (limitOrdsOmega2 M) Dq Bq2 ∧
        LeftSepLe Dp Bp1 Dq Bq1 ∧ LeftSepLe Dp Bp2 Dq Bq2) := by
  have hT := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hCM : cntSubsetsIn M (aleph2In M) ∈ M := cntSubsetsIn_mem aleph2In_mem
  have hBM : leftSepBaseSpace M ∈ M := leftSepBaseSpace_mem
  have hL0 := definable2_isLeftSepBase (M := M) (TransitiveModel.empty_mem M)
  have hLE := definable2_isLeftSepBase (M := M) (limitOrdsOmega2_mem (M := M))
  have hLePred := definable4_leftSepLe_pred (M := M)
  have hLeIff : ∀ {E Dp Bp Dq Bq : ZFSet.{u}},
      IsLeftSepBase M E Dp Bp → IsLeftSepBase M E Dq Bq →
      (((∀ x ∈ Dp, x ∈ Dq) ∧
       (∀ α ∈ Dp, ∀ n ∈ ZFSet.omega, ∀ pr ∈ dom Bp, pr = ZFSet.pair α n →
         ∀ Up ∈ ran Bp, ZFSet.pair pr Up ∈ Bp → ∀ Uq ∈ ran Bq, ZFSet.pair pr Uq ∈ Bq →
           (∀ z ∈ Uq, z ∈ Dp → z ∈ Up) ∧ (∀ z ∈ Up, z ∈ Uq ∧ z ∈ Dp)) ∧
       (∀ α ∈ Dp, ∀ n ∈ ZFSet.omega, ∀ β ∈ Dp, ∀ m ∈ ZFSet.omega,
         ∀ p1 ∈ dom Bp, p1 = ZFSet.pair α n → ∀ U1 ∈ ran Bp, ZFSet.pair p1 U1 ∈ Bp →
         ∀ p2 ∈ dom Bp, p2 = ZFSet.pair β m → ∀ V1 ∈ ran Bp, ZFSet.pair p2 V1 ∈ Bp →
         (∀ z ∈ V1, z ∈ U1) →
         ∀ U2 ∈ ran Bq, ZFSet.pair p1 U2 ∈ Bq →
         ∀ V2 ∈ ran Bq, ZFSet.pair p2 V2 ∈ Bq → ∀ z ∈ V2, z ∈ U2) ∧
       (∀ α ∈ Dp, ∀ n ∈ ZFSet.omega, ∀ β ∈ Dp, ∀ m ∈ ZFSet.omega,
         ∀ p1 ∈ dom Bp, p1 = ZFSet.pair α n → ∀ U1 ∈ ran Bp, ZFSet.pair p1 U1 ∈ Bp →
         ∀ p2 ∈ dom Bp, p2 = ZFSet.pair β m → ∀ V1 ∈ ran Bp, ZFSet.pair p2 V1 ∈ Bp →
         (∀ z ∈ V1, z ∉ U1) →
         ∀ U2 ∈ ran Bq, ZFSet.pair p1 U2 ∈ Bq →
         ∀ V2 ∈ ran Bq, ZFSet.pair p2 V2 ∈ Bq → ∀ z ∈ V2, z ∉ U2)) ↔
      LeftSepLe Dp Bp Dq Bq) := by
    intro E Dp Bp Dq Bq hBp hBq
    have hApp : ∀ {D B : ZFSet.{u}}, IsLeftSepBase M E D B → ∀ α ∈ D, ∀ n ∈ ZFSet.omega,
        ZFSet.pair α n ∈ dom B ∧ apply B (ZFSet.pair α n) ∈ ran B ∧
        ZFSet.pair (ZFSet.pair α n) (apply B (ZFSet.pair α n)) ∈ B ∧
        ∀ U, ZFSet.pair (ZFSet.pair α n) U ∈ B ↔ U = apply B (ZFSet.pair α n) := by
      intro D B hB α hα n hn
      have hp : ZFSet.pair α n ∈ dom B := dom_eq_of_isFunc hB.1 ▸ ZFSet.pair_mem_prod.mpr ⟨hα, hn⟩
      have hm := pair_apply_mem (isFunction_of_isFunc hB.1) hp
      exact ⟨hp, mem_ran.mpr ⟨_, hm⟩, hm,
        fun U => ⟨fun h => (isFunction_of_isFunc hB.1).2 _ U _ h hm, fun h => h ▸ hm⟩⟩
    unfold LeftSepLe
    rw [ZFSet.subset_def]
    refine and_congr_right fun hSub => ?_
    refine and_congr ?_ (and_congr ?_ ?_)
    · constructor
      · intro h α hα n hn
        obtain ⟨hp, hUp, hMp, _⟩ := hApp hBp α hα n hn
        obtain ⟨_, hUq, hMq, _⟩ := hApp hBq α (hSub α hα) n hn
        obtain ⟨h1, h2⟩ := h α hα n hn _ hp rfl _ hUp hMp _ hUq hMq
        ext z; rw [ZFSet.mem_inter]
        exact ⟨fun ⟨hz1, hz2⟩ => h1 z hz1 hz2, fun hz => h2 z hz⟩
      · intro h α hα n hn _ _ rfl Up _ hMp Uq _ hMq
        rw [((hApp hBp α hα n hn).2.2.2 Up).mp hMp,
          ((hApp hBq α (hSub α hα) n hn).2.2.2 Uq).mp hMq, ← h α hα n hn]
        exact ⟨fun z hz1 hz2 => ZFSet.mem_inter.mpr ⟨hz1, hz2⟩, fun z hz => ZFSet.mem_inter.mp hz⟩
    · constructor
      · intro h α hα n hn β hβ m hm hInc
        obtain ⟨hp1, hU1, hM1, _⟩ := hApp hBp α hα n hn
        obtain ⟨hp2, hV1, hN1, _⟩ := hApp hBp β hβ m hm
        obtain ⟨_, hU2, hM2, _⟩ := hApp hBq α (hSub α hα) n hn
        obtain ⟨_, hV2, hN2, _⟩ := hApp hBq β (hSub β hβ) m hm
        exact h α hα n hn β hβ m hm _ hp1 rfl _ hU1 hM1 _ hp2 rfl _ hV1 hN1 hInc _ hU2 hM2 _ hV2 hN2
      · intro h α hα n hn β hβ m hm _ _ rfl U1 _ hM1 _ _ rfl V1 _ hN1 hInc U2 _ hM2 V2 _ hN2
        rw [((hApp hBp α hα n hn).2.2.2 U1).mp hM1,
          ((hApp hBp β hβ m hm).2.2.2 V1).mp hN1] at hInc
        rw [((hApp hBq α (hSub α hα) n hn).2.2.2 U2).mp hM2,
          ((hApp hBq β (hSub β hβ) m hm).2.2.2 V2).mp hN2]
        exact h α hα n hn β hβ m hm hInc
    · constructor
      · intro h α hα n hn β hβ m hm hDisj
        obtain ⟨hp1, hU1, hM1, _⟩ := hApp hBp α hα n hn
        obtain ⟨hp2, hV1, hN1, _⟩ := hApp hBp β hβ m hm
        obtain ⟨_, hU2, hM2, _⟩ := hApp hBq α (hSub α hα) n hn
        obtain ⟨_, hV2, hN2, _⟩ := hApp hBq β (hSub β hβ) m hm
        ext z; simp only [ZFSet.mem_inter, ZFSet.notMem_empty, iff_false, not_and]
        exact h α hα n hn β hβ m hm _ hp1 rfl _ hU1 hM1 _ hp2 rfl _ hV1 hN1
          (fun w hw1 hw2 => ZFSet.notMem_empty w (hDisj ▸ ZFSet.mem_inter.mpr ⟨hw1, hw2⟩))
          _ hU2 hM2 _ hV2 hN2 z
      · intro h α hα n hn β hβ m hm _ _ rfl U1 _ hM1 _ _ rfl V1 _ hN1 hDisj
          U2 _ hM2 V2 _ hN2 z hzV hzU
        have hD : apply Bp (ZFSet.pair β m) ∩ apply Bp (ZFSet.pair α n) = ∅ := by
          ext w; simp only [ZFSet.mem_inter, ZFSet.notMem_empty, iff_false, not_and]
          rw [← ((hApp hBp α hα n hn).2.2.2 U1).mp hM1,
            ← ((hApp hBp β hβ m hm).2.2.2 V1).mp hN1]
          exact hDisj w
        have hD2 := h α hα n hn β hβ m hm hD
        rw [((hApp hBq α (hSub α hα) n hn).2.2.2 U2).mp hM2] at hzU
        rw [((hApp hBq β (hSub β hβ) m hm).2.2.2 V2).mp hN2] at hzV
        exact ZFSet.notMem_empty z (hD2 ▸ ZFSet.mem_inter.mpr ⟨hzV, hzU⟩)
  have hTriple : DefinablePred M (fun ρ => ρ 0 = ZFSet.pair (ρ 1) (ZFSet.pair (ρ 2) (ρ 3))) :=
    (DefinablePred.ex (((Delta0Pred.isPair hT hNe 3 4 0).and
      (Delta0Pred.isPair hT hNe 2 0 1)).toDefinable)).of_iff fun ρ hρ => by
      simp only [envCons_zero, envCons_succ]
      exact ⟨fun ⟨pr, _, hpr, hq⟩ => hpr ▸ hq,
        fun h => ⟨ZFSet.pair (ρ 2) (ρ 3), TransitiveModel.pair_mem (hρ 2) (hρ 3), rfl, h⟩⟩
  -- Indices inside 6 binders `Dq(5), Bq1(4), Bq2(3), Dp(2), Bp1(1), Bp2(0), q(6), p(7)`:
  refine (DefinablePred.bex_const hT hCM (DefinablePred.bex_const hT hBM
    (DefinablePred.bex_const hT hBM (DefinablePred.bex_const hT hCM
      (DefinablePred.bex_const hT hBM (DefinablePred.bex_const hT hBM
        ((hTriple.reindex (fun | 0 => 6 | 1 => 5 | 2 => 4 | 3 => 3 | n => n)).and
        ((hTriple.reindex (fun | 0 => 7 | 1 => 2 | 2 => 1 | 3 => 0 | n => n)).and
        ((hL0.reindex (fun | 0 => 2 | 1 => 1 | n => n)).and
        ((hL0.reindex (fun | 0 => 5 | 1 => 4 | n => n)).and
        ((hLE.reindex (fun | 0 => 2 | 1 => 0 | n => n)).and
        ((hLE.reindex (fun | 0 => 5 | 1 => 3 | n => n)).and
        ((hLePred.reindex (fun | 0 => 2 | 1 => 1 | 2 => 5 | 3 => 4 | n => n)).and
         (hLePred.reindex (fun | 0 => 2 | 1 => 0 | 2 => 5 | 3 => 3 | n => n))))))))))))))).of_iff
    fun ρ _ => ?_
  simp only [Function.comp_apply, envCons_zero, envCons_succ]
  refine exists_congr fun Dq => and_congr_right fun _ =>
    exists_congr fun Bq1 => and_congr_right fun _ =>
    exists_congr fun Bq2 => and_congr_right fun _ =>
    exists_congr fun Dp => and_congr_right fun _ =>
    exists_congr fun Bp1 => and_congr_right fun _ =>
    exists_congr fun Bp2 => and_congr_right fun _ =>
    and_congr_right fun _ => and_congr_right fun _ =>
    and_congr_right fun hBp1 => and_congr_right fun hBq1 =>
    and_congr_right fun hBp2 => and_congr_right fun hBq2 =>
    and_congr (hLeIff hBp1 hBq1) (hLeIff hBp2 hBq2)

/-- The empty base condition `(∅, (∅, ∅))` satisfies `IsLeftSepBaseCond`. -/
lemma isLeftSepBaseCond_empty : IsLeftSepBaseCond M ∅ ∅ ∅ := by
  have h0M : (∅ : ZFSet.{u}) ∈ M := TransitiveModel.empty_mem M
  have h0Cnt : (∅ : ZFSet.{u}) ∈ cntSubsetsIn M (aleph2In M) :=
    (mem_cntSubsetsIn aleph2In_mem).mpr ⟨h0M, fun _ h => (ZFSet.notMem_empty _ h).elim,
      isCountableIn_empty⟩
  have hEmptyBase : ∀ E : ZFSet.{u}, IsLeftSepBase M E ∅ ∅ := fun E =>
    ⟨⟨fun _ h => (ZFSet.notMem_empty _ h).elim, fun pr hpr =>
        (ZFSet.notMem_empty _ (ZFSet.mem_prod.mp hpr).choose_spec.1).elim⟩,
      fun _ h => (ZFSet.notMem_empty _ h).elim,
      fun _ h => (ZFSet.notMem_empty _ h).elim,
      fun _ h => (ZFSet.notMem_empty _ h).elim,
      fun _ h => (ZFSet.notMem_empty _ h).elim,
      fun _ h => (ZFSet.notMem_empty _ h).elim,
      fun _ h => (ZFSet.notMem_empty _ h).elim,
      fun _ h => (ZFSet.notMem_empty _ h).elim⟩
  exact ⟨h0Cnt, h0M, h0M, hEmptyBase ∅, hEmptyBase (limitOrdsOmega2 M)⟩

/-- The poset of countable left-separated bases: conditions are `(D, (B₁, B₂))` where `D ⊆ ω₂^M` is
countable, `B₁` is a left-separated clopen base on `D`, and `B₂` is a left-separated clopen base on
`D` discrete on `limitOrdsOmega2 M`. -/
def leftSepBasePoset (M : Set ZFSet.{u}) [TransitiveModel M] : ForcingPoset M where
  P := ZFSet.sep (fun p => ∃ D ∈ cntSubsetsIn M (aleph2In M),
      ∃ B₁ ∈ leftSepBaseSpace M, ∃ B₂ ∈ leftSepBaseSpace M,
        p = ZFSet.pair D (ZFSet.pair B₁ B₂) ∧
        IsLeftSepBase M ∅ D B₁ ∧ IsLeftSepBase M (limitOrdsOmega2 M) D B₂)
    (ZFSet.prod (cntSubsetsIn M (aleph2In M))
      (ZFSet.prod (leftSepBaseSpace M) (leftSepBaseSpace M)))
  le := ZFSet.sep (fun pr => ∃ q ∈ ZFSet.prod (cntSubsetsIn M (aleph2In M))
        (ZFSet.prod (leftSepBaseSpace M) (leftSepBaseSpace M)),
      ∃ p ∈ ZFSet.prod (cntSubsetsIn M (aleph2In M))
        (ZFSet.prod (leftSepBaseSpace M) (leftSepBaseSpace M)),
        pr = ZFSet.pair q p ∧
        ∃ Dq ∈ cntSubsetsIn M (aleph2In M), ∃ Bq1 ∈ leftSepBaseSpace M, ∃ Bq2 ∈ leftSepBaseSpace M,
        ∃ Dp ∈ cntSubsetsIn M (aleph2In M), ∃ Bp1 ∈ leftSepBaseSpace M, ∃ Bp2 ∈ leftSepBaseSpace M,
          q = ZFSet.pair Dq (ZFSet.pair Bq1 Bq2) ∧ p = ZFSet.pair Dp (ZFSet.pair Bp1 Bp2) ∧
          IsLeftSepBase M ∅ Dp Bp1 ∧ IsLeftSepBase M ∅ Dq Bq1 ∧
          IsLeftSepBase M (limitOrdsOmega2 M) Dp Bp2 ∧ IsLeftSepBase M (limitOrdsOmega2 M) Dq Bq2 ∧
          LeftSepLe Dp Bp1 Dq Bq1 ∧ LeftSepLe Dp Bp2 Dq Bq2)
    (ZFSet.prod
      (ZFSet.prod (cntSubsetsIn M (aleph2In M)) (ZFSet.prod (leftSepBaseSpace M)
        (leftSepBaseSpace M)))
      (ZFSet.prod (cntSubsetsIn M (aleph2In M)) (ZFSet.prod (leftSepBaseSpace M)
        (leftSepBaseSpace M))))
  one := ZFSet.pair ∅ (ZFSet.pair ∅ ∅)
  P_mem := by
    have hT := TransitiveModel.trans (M := M)
    have hNe := TransitiveModel.nonempty (M := M)
    have hCM : cntSubsetsIn M (aleph2In M) ∈ M := cntSubsetsIn_mem aleph2In_mem
    have hBM : leftSepBaseSpace M ∈ M := leftSepBaseSpace_mem
    have hL0 := definable2_isLeftSepBase (M := M) (TransitiveModel.empty_mem M)
    have hLE := definable2_isLeftSepBase (M := M) (limitOrdsOmega2_mem (M := M))
    have hTriple : DefinablePred M (fun ρ => ρ 0 = ZFSet.pair (ρ 1) (ZFSet.pair (ρ 2) (ρ 3))) :=
      (DefinablePred.ex (((Delta0Pred.isPair hT hNe 3 4 0).and
        (Delta0Pred.isPair hT hNe 2 0 1)).toDefinable)).of_iff fun ρ hρ => by
        simp only [envCons_zero, envCons_succ]
        exact ⟨fun ⟨pr, _, hpr, hq⟩ => hpr ▸ hq,
          fun h => ⟨ZFSet.pair (ρ 2) (ρ 3), TransitiveModel.pair_mem (hρ 2) (hρ 3), rfl, h⟩⟩
    have hD1 : Definable1 M (fun p => ∃ D ∈ cntSubsetsIn M (aleph2In M),
        ∃ B₁ ∈ leftSepBaseSpace M, ∃ B₂ ∈ leftSepBaseSpace M,
          p = ZFSet.pair D (ZFSet.pair B₁ B₂) ∧
          IsLeftSepBase M ∅ D B₁ ∧ IsLeftSepBase M (limitOrdsOmega2 M) D B₂) :=
      (DefinablePred.bex_const hT hCM (DefinablePred.bex_const hT hBM
        (DefinablePred.bex_const hT hBM
          ((hTriple.reindex (fun | 0 => 3 | 1 => 2 | 2 => 1 | 3 => 0 | n => n)).and
            ((hL0.reindex (fun | 0 => 2 | 1 => 1 | n => n)).and
              (hLE.reindex (fun | 0 => 2 | 1 => 0 | n => n))))))).of_iff fun _ _ => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ]
    exact TransitiveModel.sep_mem_of_definable hD1
      (TransitiveModel.prod_mem hCM (TransitiveModel.prod_mem hBM hBM))
  le_mem := by
    have hT := TransitiveModel.trans (M := M)
    have hNe := TransitiveModel.nonempty (M := M)
    have hAmbM := TransitiveModel.prod_mem (cntSubsetsIn_mem (M := M) aleph2In_mem)
      (TransitiveModel.prod_mem (leftSepBaseSpace_mem (M := M)) (leftSepBaseSpace_mem (M := M)))
    have hLe2 := definable4_leftSepLe_pair (M := M)
    have hD1 : Definable1 M (fun pr =>
        ∃ q ∈ ZFSet.prod (cntSubsetsIn M (aleph2In M))
          (ZFSet.prod (leftSepBaseSpace M) (leftSepBaseSpace M)),
        ∃ p ∈ ZFSet.prod (cntSubsetsIn M (aleph2In M))
          (ZFSet.prod (leftSepBaseSpace M) (leftSepBaseSpace M)),
          pr = ZFSet.pair q p ∧
          ∃ Dq ∈ cntSubsetsIn M (aleph2In M), ∃ Bq1 ∈ leftSepBaseSpace M,
            ∃ Bq2 ∈ leftSepBaseSpace M,
          ∃ Dp ∈ cntSubsetsIn M (aleph2In M), ∃ Bp1 ∈ leftSepBaseSpace M,
            ∃ Bp2 ∈ leftSepBaseSpace M,
            q = ZFSet.pair Dq (ZFSet.pair Bq1 Bq2) ∧ p = ZFSet.pair Dp (ZFSet.pair Bp1 Bp2) ∧
            IsLeftSepBase M ∅ Dp Bp1 ∧ IsLeftSepBase M ∅ Dq Bq1 ∧
            IsLeftSepBase M (limitOrdsOmega2 M) Dp Bp2 ∧
              IsLeftSepBase M (limitOrdsOmega2 M) Dq Bq2 ∧
            LeftSepLe Dp Bp1 Dq Bq1 ∧ LeftSepLe Dp Bp2 Dq Bq2) :=
      (DefinablePred.bex_const hT hAmbM (DefinablePred.bex_const hT hAmbM
        ((Delta0Pred.isPair hT hNe 1 0 2).toDefinable.and
          (hLe2.reindex (fun | 0 => 1 | 1 => 0 | n => n))))).of_iff fun _ _ => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ]
    exact TransitiveModel.sep_mem_of_definable hD1 (TransitiveModel.prod_mem hAmbM hAmbM)
  one_mem := TransitiveModel.pair_mem (TransitiveModel.empty_mem M)
    (TransitiveModel.pair_mem (TransitiveModel.empty_mem M) (TransitiveModel.empty_mem M))
  one_mem_P := by
    obtain ⟨h0C, h0M, _, hB1, hB2⟩ := isLeftSepBaseCond_empty (M := M)
    have h0B : (∅ : ZFSet.{u}) ∈ leftSepBaseSpace M :=
      mem_leftSepBaseSpace_of_isLeftSepBase h0C h0M hB1
    exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨h0C, ZFSet.pair_mem_prod.mpr ⟨h0B, h0B⟩⟩,
      ∅, h0C, ∅, h0B, ∅, h0B, rfl, hB1, hB2⟩
  le_subset := by
    intro pr hpr
    obtain ⟨_, q, hqA, p, hpA, rfl, Dq, hDq, Bq1, hBq1, Bq2, hBq2,
      Dp, hDp, Bp1, hBp1, Bp2, hBp2, hqEq, hpEq, hL1p, hL1q, hL2p, hL2q, _, _⟩ :=
        ZFSet.mem_sep.mp hpr
    exact ZFSet.pair_mem_prod.mpr
      ⟨ZFSet.mem_sep.mpr ⟨hqA, Dq, hDq, Bq1, hBq1, Bq2, hBq2, hqEq, hL1q, hL2q⟩,
       ZFSet.mem_sep.mpr ⟨hpA, Dp, hDp, Bp1, hBp1, Bp2, hBp2, hpEq, hL1p, hL2p⟩⟩
  le_refl := by
    intro p hp
    obtain ⟨hpA, D, hDC, B1, hB1, B2, hB2, rfl, hL1, hL2⟩ := ZFSet.mem_sep.mp hp
    have hDM := ((mem_cntSubsetsIn aleph2In_mem).mp hDC).1
    exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hpA, hpA⟩,
      _, hpA, _, hpA, rfl, D, hDC, B1, hB1, B2, hB2, D, hDC, B1, hB1, B2, hB2,
      rfl, rfl, hL1, hL1, hL2, hL2, leftSepLe_refl hL1 hDM, leftSepLe_refl hL2 hDM⟩
  le_trans := by
    intro r q p hrq hqp
    obtain ⟨_, _, hrA, _, hqA, hE1, Dr, hDr, Br1, hBr1, Br2, hBr2,
      Dq, hDq, Bq1, hBq1, Bq2, hBq2, hrEq, hqEq, hL1q, hL1r, hL2q, hL2r, hLe1rq, hLe2rq⟩ :=
      ZFSet.mem_sep.mp hrq
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE1
    obtain ⟨_, _, _, _, hpA, hE2, Dq', _, Bq1', _, Bq2', _,
      Dp, hDp, Bp1, hBp1, Bp2, hBp2, hqEq', hpEq, hL1p, _, hL2p, _, hLe1qp, hLe2qp⟩ :=
      ZFSet.mem_sep.mp hqp
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE2
    obtain ⟨rfl, hBB⟩ := ZFSet.pair_inj.mp (hqEq.symm.trans hqEq')
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hBB
    exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hrA, hpA⟩,
      _, hrA, _, hpA, rfl, Dr, hDr, Br1, hBr1, Br2, hBr2, Dp, hDp, Bp1, hBp1, Bp2, hBp2,
      hrEq, hpEq, hL1p, hL1r, hL2p, hL2r,
      leftSepLe_trans hLe1rq hLe1qp, leftSepLe_trans hLe2rq hLe2qp⟩
  le_one := by
    intro q hq
    obtain ⟨hqA, Dq, hDq, Bq1, hBq1, Bq2, hBq2, rfl, hL1q, hL2q⟩ := ZFSet.mem_sep.mp hq
    obtain ⟨h0C, h0M, _, hL10, hL20⟩ := isLeftSepBaseCond_empty (M := M)
    have h0B : (∅ : ZFSet.{u}) ∈ leftSepBaseSpace M :=
      mem_leftSepBaseSpace_of_isLeftSepBase h0C h0M hL10
    have h0A := ZFSet.pair_mem_prod.mpr ⟨h0C, ZFSet.pair_mem_prod.mpr ⟨h0B, h0B⟩⟩
    have hLeEmpty : ∀ Bq, LeftSepLe ∅ ∅ Dq Bq := fun Bq =>
      ⟨fun _ h => (ZFSet.notMem_empty _ h).elim, fun _ h => (ZFSet.notMem_empty _ h).elim,
        fun _ h => (ZFSet.notMem_empty _ h).elim, fun _ h => (ZFSet.notMem_empty _ h).elim⟩
    exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hqA, h0A⟩,
      _, hqA, _, h0A, rfl, Dq, hDq, Bq1, hBq1, Bq2, hBq2, ∅, h0C, ∅, h0B, ∅, h0B,
      rfl, rfl, hL10, hL1q, hL20, hL2q, hLeEmpty Bq1, hLeEmpty Bq2⟩

lemma mem_leftSepBasePoset_P {p : ZFSet.{u}} :
    p ∈ (leftSepBasePoset M).P ↔ ∃ D B₁ B₂, p = ZFSet.pair D (ZFSet.pair B₁ B₂) ∧
      IsLeftSepBaseCond M D B₁ B₂ := by
  have hT := TransitiveModel.trans (M := M)
  unfold leftSepBasePoset; dsimp only
  constructor
  · intro hp
    obtain ⟨_, D, hDC, B1, hB1, B2, hB2, rfl, hL1, hL2⟩ := ZFSet.mem_sep.mp hp
    exact ⟨D, B1, B2, rfl, hDC, hT leftSepBaseSpace_mem hB1, hT leftSepBaseSpace_mem hB2, hL1, hL2⟩
  · rintro ⟨D, B1, B2, rfl, hDC, hB1M, hB2M, hL1, hL2⟩
    have hB1 := mem_leftSepBaseSpace_of_isLeftSepBase hDC hB1M hL1
    have hB2 := mem_leftSepBaseSpace_of_isLeftSepBase hDC hB2M hL2
    exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hDC, ZFSet.pair_mem_prod.mpr ⟨hB1, hB2⟩⟩,
      D, hDC, B1, hB1, B2, hB2, rfl, hL1, hL2⟩

lemma le_leftSepBasePoset_iff {Dq Bq1 Bq2 Dp Bp1 Bp2 : ZFSet.{u}} :
    (leftSepBasePoset M).Le (ZFSet.pair Dq (ZFSet.pair Bq1 Bq2))
      (ZFSet.pair Dp (ZFSet.pair Bp1 Bp2)) ↔
    IsLeftSepBaseCond M Dp Bp1 Bp2 ∧ IsLeftSepBaseCond M Dq Bq1 Bq2 ∧
    LeftSepLe Dp Bp1 Dq Bq1 ∧ LeftSepLe Dp Bp2 Dq Bq2 := by
  have hT := TransitiveModel.trans (M := M)
  unfold ForcingPoset.Le leftSepBasePoset
  dsimp only
  rw [ZFSet.mem_sep]
  constructor
  · rintro ⟨_, _, _, _, _, hEq, Dq', hDq', Bq1', hBq1', Bq2', hBq2',
      Dp', hDp', Bp1', hBp1', Bp2', hBp2', hqEq, hpEq, hL1p, hL1q, hL2p, hL2q, hLe1, hLe2⟩
    obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp hEq
    obtain ⟨rfl, hqB⟩ := ZFSet.pair_inj.mp (h1.trans hqEq)
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hqB
    obtain ⟨rfl, hpB⟩ := ZFSet.pair_inj.mp (h2.trans hpEq)
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpB
    exact ⟨⟨hDp', hT leftSepBaseSpace_mem hBp1', hT leftSepBaseSpace_mem hBp2', hL1p, hL2p⟩,
      ⟨hDq', hT leftSepBaseSpace_mem hBq1', hT leftSepBaseSpace_mem hBq2', hL1q, hL2q⟩,
      hLe1, hLe2⟩
  · rintro ⟨⟨hDp, hBp1M, hBp2M, hL1p, hL2p⟩, ⟨hDq, hBq1M, hBq2M, hL1q, hL2q⟩, hLe1, hLe2⟩
    have hBp1 := mem_leftSepBaseSpace_of_isLeftSepBase hDp hBp1M hL1p
    have hBp2 := mem_leftSepBaseSpace_of_isLeftSepBase hDp hBp2M hL2p
    have hBq1 := mem_leftSepBaseSpace_of_isLeftSepBase hDq hBq1M hL1q
    have hBq2 := mem_leftSepBaseSpace_of_isLeftSepBase hDq hBq2M hL2q
    have hqA := ZFSet.pair_mem_prod.mpr ⟨hDq, ZFSet.pair_mem_prod.mpr ⟨hBq1, hBq2⟩⟩
    have hpA := ZFSet.pair_mem_prod.mpr ⟨hDp, ZFSet.pair_mem_prod.mpr ⟨hBp1, hBp2⟩⟩
    exact ⟨ZFSet.pair_mem_prod.mpr ⟨hqA, hpA⟩, _, hqA, _, hpA, rfl,
      Dq, hDq, Bq1, hBq1, Bq2, hBq2, Dp, hDp, Bp1, hBp1, Bp2, hBp2,
      rfl, rfl, hL1p, hL1q, hL2p, hL2q, hLe1, hLe2⟩

/-- Under `GCHIn M`, `leftSepBasePoset M` has cardinality at most `ℵ₂^M`. -/
lemma leftSepBasePoset_P_size (hGCH : GCHIn M) :
    HasInjectionIn M (leftSepBasePoset M).P (aleph2In M) := by
  have h2M : aleph2In M ∈ M := aleph2In_mem
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hW1 : ZFSet.omega.{u} ⊆ aleph1In M := omega_subset_alephNatIn 1
  have ⟨h2Reg, hW2Lt⟩ := isRegularCardinalIn_cardSuccIn h1M (isCardinalIn_alephNatIn 1) hW1
  have hW2 : ZFSet.omega.{u} ⊆ aleph2In M := h2Reg.1.1.isTransitive _ hW2Lt
  have hCM : cntSubsetsIn M (aleph2In M) ∈ M := cntSubsetsIn_mem h2M
  have hCInj2 : HasInjectionIn M (cntSubsetsIn M (aleph2In M)) (aleph2In M) :=
    hasInjectionIn_cntSubsetsIn_of_gch_regular hGCH h2M h2Reg hW2Lt h2M (hasInjectionIn_refl h2M)
  have h22Inj2 : HasInjectionIn M (ZFSet.prod (aleph2In M) (aleph2In M)) (aleph2In M) :=
    hasInjectionIn_card_prod_self h2M h2Reg.1 hW2
  have hProd1 : HasInjectionIn M (ZFSet.prod (aleph2In M) ZFSet.omega) (aleph2In M) :=
    hasInjectionIn_trans (TransitiveModel.prod_mem h2M hW) (TransitiveModel.prod_mem h2M h2M) h2M
      (hasInjectionIn_prod_map h2M hW h2M h2M (hasInjectionIn_refl h2M)
        (hasInjectionIn_of_subset hW hW2)) h22Inj2
  have hX := ZFSet.prod (ZFSet.prod (aleph2In M) ZFSet.omega) (cntSubsetsIn M (aleph2In M))
  have hXM : ZFSet.prod (ZFSet.prod (aleph2In M) ZFSet.omega) (cntSubsetsIn M (aleph2In M)) ∈ M :=
    TransitiveModel.prod_mem (TransitiveModel.prod_mem h2M hW) hCM
  have hXInj2 : HasInjectionIn M
      (ZFSet.prod (ZFSet.prod (aleph2In M) ZFSet.omega) (cntSubsetsIn M (aleph2In M)))
      (aleph2In M) :=
    hasInjectionIn_trans hXM (TransitiveModel.prod_mem h2M h2M) h2M
      (hasInjectionIn_prod_map (TransitiveModel.prod_mem h2M hW) hCM h2M h2M hProd1 hCInj2) h22Inj2
  have hBInj2 : HasInjectionIn M (leftSepBaseSpace M) (aleph2In M) :=
    hasInjectionIn_cntSubsetsIn_of_gch_regular hGCH h2M h2Reg hW2Lt hXM hXInj2
  have hBBInj2 : HasInjectionIn M
      (ZFSet.prod (leftSepBaseSpace M) (leftSepBaseSpace M)) (aleph2In M) :=
    hasInjectionIn_trans (TransitiveModel.prod_mem leftSepBaseSpace_mem leftSepBaseSpace_mem)
      (TransitiveModel.prod_mem h2M h2M) h2M
      (hasInjectionIn_prod_map leftSepBaseSpace_mem leftSepBaseSpace_mem h2M h2M hBInj2 hBInj2)
      h22Inj2
  have hAmbInj2 : HasInjectionIn M
      (ZFSet.prod (cntSubsetsIn M (aleph2In M))
        (ZFSet.prod (leftSepBaseSpace M) (leftSepBaseSpace M))) (aleph2In M) :=
    hasInjectionIn_trans
      (TransitiveModel.prod_mem hCM
        (TransitiveModel.prod_mem leftSepBaseSpace_mem leftSepBaseSpace_mem))
      (TransitiveModel.prod_mem h2M h2M) h2M
      (hasInjectionIn_prod_map hCM
        (TransitiveModel.prod_mem leftSepBaseSpace_mem leftSepBaseSpace_mem) h2M h2M hCInj2 hBBInj2)
      h22Inj2
  exact hasInjectionIn_trans (leftSepBasePoset M).P_mem
    (TransitiveModel.prod_mem hCM
      (TransitiveModel.prod_mem leftSepBaseSpace_mem leftSepBaseSpace_mem))
    h2M (hasInjectionIn_of_subset (leftSepBasePoset M).P_mem
      (by unfold leftSepBasePoset; dsimp only; exact ZFSet.sep_subset)) hAmbInj2

end

end TopologyByExample.Forcing
