/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Constructible.DefinablePowersetDefinable
public import TopologyByExample.Forcing.Constructible.Hierarchy

/-!
# The axiom of constructibility as a sentence

A sentence which says that every set belongs to a level of the constructible hierarchy. It describes
the sequence of levels and orders by a formula which has the intended meaning in every transitive
class with enough closure.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

/-- The canonical sequence `β ↦ (lStage β, lOrder β)` for all ordinals `β ≤ α`. -/
def lOrderSeq (α : Ordinal.{u}) : ZFSet.{u} :=
  ZFSet.range fun x : (Order.succ α).toZFSet =>
    ZFSet.pair x.val (ZFSet.pair (lStage x.val.rank) (lOrder x.val.rank))

theorem mem_lOrderSeq {α : Ordinal.{u}} {p : ZFSet.{u}} :
    p ∈ lOrderSeq α ↔ ∃ β ≤ α, p = ZFSet.pair β.toZFSet (ZFSet.pair (lStage β) (lOrder β)) := by
  rw [lOrderSeq, ZFSet.mem_range]
  constructor
  · rintro ⟨⟨x, hx⟩, rfl⟩
    have hlt : x.rank < Order.succ α := (toZFSet_rank_self (Order.succ α)) ▸ ZFSet.rank_lt_of_mem hx
    have hOrd := (ZFSet.isOrdinal_toZFSet (Order.succ α)).mem hx
    exact ⟨x.rank, Order.lt_succ_iff.mp hlt, by rw [hOrd.toZFSet_rank_eq]⟩
  · rintro ⟨β, hβα, rfl⟩
    have hmem : β.toZFSet ∈ (Order.succ α).toZFSet :=
      Ordinal.toZFSet_mem_toZFSet_iff.mpr (Order.lt_succ_of_le hβα)
    refine ⟨⟨β.toZFSet, hmem⟩, ?_⟩
    rw [toZFSet_rank_self]

theorem pair_mem_lOrderSeq {α β : Ordinal.{u}} {P : ZFSet.{u}} (hβ : β ≤ α) :
    ZFSet.pair β.toZFSet P ∈ lOrderSeq α ↔ P = ZFSet.pair (lStage β) (lOrder β) := by
  rw [mem_lOrderSeq]
  constructor
  · rintro ⟨γ, _, hp⟩
    obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp hp
    have hγβ : γ = β := by
      have := congrArg ZFSet.rank h1
      rw [toZFSet_rank_self, toZFSet_rank_self] at this
      exact this.symm
    exact hγβ ▸ h2
  · rintro rfl; exact ⟨β, hβ, rfl⟩

/-- First-order characterization of `L = lOrderSeq α` inside a transitive class `T`
(given `w = ω`, `C = codedFormulas`, `O = formOrder`). -/
def IsLOrderSeq (T : Set ZFSet.{u}) (w C O α L : ZFSet.{u}) : Prop :=
  ZFSet.IsOrdinal α ∧
  ZFSet.IsFunc (insert α α) (ran L) L ∧
  (∀ p ∈ L, ∃ β X Y, p = ZFSet.pair β (ZFSet.pair X Y)) ∧
  ZFSet.pair ∅ (ZFSet.pair ∅ ∅) ∈ L ∧
  (∀ β ∈ α, ∀ X Y, ZFSet.pair β (ZFSet.pair X Y) ∈ L →
    ∀ X' Y', ZFSet.pair (insert β β) (ZFSet.pair X' Y') ∈ L →
      ∃ F ∈ T, ∃ S ∈ T, IsFinSeqs w X F ∧ IsSatRel w X F C S ∧
        IsDefPowerset w X F C S X' ∧ IsDefPowersetOrder w X F C S O Y X' Y') ∧
  (∀ μ ∈ insert α α, IsLimitOrdinal μ →
    ∀ X Y, ZFSet.pair μ (ZFSet.pair X Y) ∈ L →
      (∀ z ∈ X, ∃ β ∈ μ, ∃ X' Y', ZFSet.pair β (ZFSet.pair X' Y') ∈ L ∧ z ∈ X') ∧
      (∀ β ∈ μ, ∀ X' Y', ZFSet.pair β (ZFSet.pair X' Y') ∈ L → X' ⊆ X) ∧
      (∀ z ∈ Y, ∃ β ∈ μ, ∃ X' Y', ZFSet.pair β (ZFSet.pair X' Y') ∈ L ∧ z ∈ Y') ∧
      (∀ β ∈ μ, ∀ X' Y', ZFSet.pair β (ZFSet.pair X' Y') ∈ L → Y' ⊆ Y))

theorem pureFormula_isLOrderSeq (w C O α L : ℕ) :
    PureFormula (fun T (ρ : ℕ → ZFSet.{u}) => IsLOrderSeq T (ρ w) (ρ C) (ρ O) (ρ α) (ρ L)) := by
  -- `ZFSet.IsFunc (insert α α) (ran L) L` is `PureDelta0`:
  have hFunc : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ZFSet.IsFunc (insert (ρ α) (ρ α)) (ran (ρ L)) (ρ L)) := by
    have h := (PureDelta0.ball L (PureDelta0.bex_pair 0
      ((PureDelta0.eq 1 (α + 3)).or (PureDelta0.mem 1 (α + 3))))).and
      ((PureDelta0.bex_ran L ((PureDelta0.pair_mem (α + 1) 0 (L + 1)).and
        (PureDelta0.ball_ran (L + 1)
          ((PureDelta0.pair_mem (α + 2) 0 (L + 2)).imp (PureDelta0.eq 0 1))))).and
       (PureDelta0.ball α (PureDelta0.bex_ran (L + 1) ((PureDelta0.pair_mem 1 0 (L + 2)).and
        (PureDelta0.ball_ran (L + 2)
          ((PureDelta0.pair_mem 2 0 (L + 3)).imp (PureDelta0.eq 0 1)))))))
    refine h.of_iff fun ρ => ⟨?_, ?_⟩
    · rintro ⟨hSub, ⟨v0, _, hv0, hu0⟩, hLt⟩
      refine ⟨fun p hp => ?_, fun β hβ => ?_⟩
      · obtain ⟨β, v, rfl, hβ⟩ := hSub p hp
        exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert_iff.mpr hβ, mem_ran.mpr ⟨β, hp⟩⟩
      · rcases ZFSet.mem_insert_iff.mp hβ with rfl | hβα
        · exact ⟨v0, hv0, fun v' hv' => hu0 v' (mem_ran.mpr ⟨ρ α, hv'⟩) hv'⟩
        · obtain ⟨v, _, hv, hu⟩ := hLt β hβα
          exact ⟨v, hv, fun v' hv' => hu v' (mem_ran.mpr ⟨β, hv'⟩) hv'⟩
    · rintro ⟨hSub, hTot⟩
      refine ⟨fun p hp => ?_, ?_, fun β hβα => ?_⟩
      · obtain ⟨β, hβ, v, _, rfl⟩ := ZFSet.mem_prod.mp (hSub hp)
        exact ⟨β, v, rfl, ZFSet.mem_insert_iff.mp hβ⟩
      · obtain ⟨v, hv, hu⟩ := hTot (ρ α) (ZFSet.mem_insert _ _)
        exact ⟨v, mem_ran.mpr ⟨ρ α, hv⟩, hv, fun v' _ hv' => hu v' hv'⟩
      · obtain ⟨v, hv, hu⟩ := hTot β (ZFSet.mem_insert_of_mem _ hβα)
        exact ⟨v, mem_ran.mpr ⟨β, hv⟩, hv, fun v' _ hv' => hu v' hv'⟩
  have hBase : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ZFSet.pair ∅ (ZFSet.pair ∅ ∅) ∈ ρ L) :=
    (PureDelta0.bex_pair_mem L ((PureDelta0.isEmpty 1).and
      (PureDelta0.bex_pair 0 ((PureDelta0.isEmpty 1).and (PureDelta0.isEmpty 0))))).of_iff fun ρ =>
        ⟨fun ⟨a, b, hp, h1, c, d, heq, h2, h3⟩ => by
          simp only [envCons_zero, envCons_succ] at h1 heq h2 h3
          rw [h1, heq, h2, h3] at hp; exact hp,
         fun hp => ⟨∅, ZFSet.pair ∅ ∅, hp, rfl, ∅, ∅, rfl, rfl, rfl⟩⟩
  -- Successor clause (using `PureFormula.ball_pair_mem` and `PureFormula.ball_pair`):
  -- Outer `ball_pair_mem L` gives `β` (at 1), `P` (at 0);
  -- `ball_pair 0` gives `X` (at 1), `Y` (at 0), `P` (at 2), `β` (at 3);
  -- `ball_pair_mem (L + 4)` gives `β'` (at 1), `P'` (at 0), `Y` (2), `X` (3), `P` (4), `β` (5);
  -- `ball_pair 0` gives `X'` (1), `Y'` (0), `P'` (2), `β'` (3), `Y` (4), `X` (5), `P` (6), `β` (7).
  have hSucc : PureFormula (fun T ρ =>
      ∀ β ∈ ρ α, ∀ X Y, ZFSet.pair β (ZFSet.pair X Y) ∈ ρ L →
        ∀ X' Y', ZFSet.pair (insert β β) (ZFSet.pair X' Y') ∈ ρ L →
          ∃ F ∈ T, ∃ S ∈ T, IsFinSeqs (ρ w) X F ∧ IsSatRel (ρ w) X F (ρ C) S ∧
            IsDefPowerset (ρ w) X F (ρ C) S X' ∧
            IsDefPowersetOrder (ρ w) X F (ρ C) S (ρ O) Y X' Y') := by
    have hEx : PureFormula (fun T ρ =>
        ∃ F ∈ T, ∃ S ∈ T,
          IsFinSeqs (ρ (w + 8)) (ρ 5) F ∧ IsSatRel (ρ (w + 8)) (ρ 5) F (ρ (C + 8)) S ∧
          IsDefPowerset (ρ (w + 8)) (ρ 5) F (ρ (C + 8)) S (ρ 1) ∧
          IsDefPowersetOrder (ρ (w + 8)) (ρ 5) F (ρ (C + 8)) S (ρ (O + 8)) (ρ 4) (ρ 1) (ρ 0)) :=
      PureFormula.ex (PureFormula.ex
        ((pureDelta0_isFinSeqs (w + 10) 7 1).and
          ((pureDelta0_isSatRel (w + 10) 7 1 (C + 10) 0).and
           ((pureDelta0_isDefPowerset (w + 10) 7 1 (C + 10) 0 3).and
            (pureDelta0_isDefPowersetOrder (w + 10) 7 1 (C + 10) 0 (O + 10) 6 3 2)))).toPureFormula)
    have hRaw := PureFormula.ball_pair_mem L
      ((PureDelta0.mem 1 (α + 2)).toPureFormula.imp
        (PureFormula.ball_pair 0
          (PureFormula.ball_pair_mem (L + 4)
            ((PureDelta0.isSucc 5 1).toPureFormula.imp
              (PureFormula.ball_pair 0 hEx)))))
    refine hRaw.of_iff fun T _ ρ _ => ⟨?_, ?_⟩
    · intro h β hβα X Y hXY X' Y' hX'Y'
      exact h β (ZFSet.pair X Y) hXY hβα X Y rfl (insert β β) (ZFSet.pair X' Y') hX'Y' rfl X' Y' rfl
    · intro h β P hP hβα X Y hXY β' P' hP' hβ' X' Y' hX'Y'
      exact h β hβα X Y (hXY ▸ hP) X' Y' (hβ' ▸ hX'Y' ▸ hP')
  -- Limit clause: `Δ₀`!
  -- Outer `ball_pair_mem L` gives `μ` (at 1), `P` (at 0);
  -- `ball_pair 0` gives `X` (at 1), `Y` (at 0), `P` (at 2), `μ` (at 3), outer `k` at `k + 4`:
  have hLim : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∀ μ ∈ insert (ρ α) (ρ α), IsLimitOrdinal μ →
        ∀ X Y, ZFSet.pair μ (ZFSet.pair X Y) ∈ ρ L →
          (∀ z ∈ X, ∃ β ∈ μ, ∃ X' Y', ZFSet.pair β (ZFSet.pair X' Y') ∈ ρ L ∧ z ∈ X') ∧
          (∀ β ∈ μ, ∀ X' Y', ZFSet.pair β (ZFSet.pair X' Y') ∈ ρ L → X' ⊆ X) ∧
          (∀ z ∈ Y, ∃ β ∈ μ, ∃ X' Y', ZFSet.pair β (ZFSet.pair X' Y') ∈ ρ L ∧ z ∈ Y') ∧
          (∀ β ∈ μ, ∀ X' Y', ZFSet.pair β (ZFSet.pair X' Y') ∈ ρ L → Y' ⊆ Y)) := by
    have h1 : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∀ z ∈ ρ 1, ∃ β ∈ ρ 3, ∃ X' Y', ZFSet.pair β (ZFSet.pair X' Y') ∈ ρ (L + 4) ∧ z ∈ X') :=
      (PureDelta0.ball 1 (PureDelta0.bex_pair_mem (L + 5)
        ((PureDelta0.mem 1 6).and (PureDelta0.bex_pair 0 (PureDelta0.mem 4 1))))).of_iff fun ρ =>
        forall_congr' fun z => imp_congr_right fun _ =>
          ⟨fun ⟨β, P', hP', hβ, X', Y', hXY', hz⟩ => ⟨β, hβ, X', Y', hXY' ▸ hP', hz⟩,
           fun ⟨β, hβ, X', Y', hXY', hz⟩ => ⟨β, ZFSet.pair X' Y', hXY', hβ, X', Y', rfl, hz⟩⟩
    have h2 : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∀ β ∈ ρ 3, ∀ X' Y', ZFSet.pair β (ZFSet.pair X' Y') ∈ ρ (L + 4) → X' ⊆ ρ 1) :=
      (PureDelta0.ball_pair_mem (L + 4)
        ((PureDelta0.mem 1 5).imp (PureDelta0.ball_pair 0 (PureDelta0.subset 1 5)))).of_iff fun ρ =>
        ⟨fun h β hβ X' Y' hXY' => h β (ZFSet.pair X' Y') hXY' hβ X' Y' rfl,
         fun h β P' hP' hβ X' Y' hXY' => h β hβ X' Y' (hXY' ▸ hP')⟩
    have h3 : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∀ z ∈ ρ 0, ∃ β ∈ ρ 3, ∃ X' Y', ZFSet.pair β (ZFSet.pair X' Y') ∈ ρ (L + 4) ∧ z ∈ Y') :=
      (PureDelta0.ball 0 (PureDelta0.bex_pair_mem (L + 5)
        ((PureDelta0.mem 1 6).and (PureDelta0.bex_pair 0 (PureDelta0.mem 4 0))))).of_iff fun ρ =>
        forall_congr' fun z => imp_congr_right fun _ =>
          ⟨fun ⟨β, P', hP', hβ, X', Y', hXY', hz⟩ => ⟨β, hβ, X', Y', hXY' ▸ hP', hz⟩,
           fun ⟨β, hβ, X', Y', hXY', hz⟩ => ⟨β, ZFSet.pair X' Y', hXY', hβ, X', Y', rfl, hz⟩⟩
    have h4 : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∀ β ∈ ρ 3, ∀ X' Y', ZFSet.pair β (ZFSet.pair X' Y') ∈ ρ (L + 4) → Y' ⊆ ρ 0) :=
      (PureDelta0.ball_pair_mem (L + 4)
        ((PureDelta0.mem 1 5).imp (PureDelta0.ball_pair 0 (PureDelta0.subset 0 4)))).of_iff fun ρ =>
        ⟨fun h β hβ X' Y' hXY' => h β (ZFSet.pair X' Y') hXY' hβ X' Y' rfl,
         fun h β P' hP' hβ X' Y' hXY' => h β hβ X' Y' (hXY' ▸ hP')⟩
    have hRaw := PureDelta0.ball_pair_mem L
      ((((PureDelta0.eq 1 (α + 2)).or (PureDelta0.mem 1 (α + 2))).and
        (PureDelta0.isLimitOrdinal 1)).imp
        (PureDelta0.ball_pair 0 (h1.and (h2.and (h3.and h4)))))
    refine hRaw.of_iff fun ρ => ⟨?_, ?_⟩
    · intro h μ hμ hLim X Y hXY
      exact h μ (ZFSet.pair X Y) hXY ⟨ZFSet.mem_insert_iff.mp hμ, hLim⟩ X Y rfl
    · intro h μ P hP ⟨hμ, hLim⟩ X Y hXY
      exact h μ (ZFSet.mem_insert_iff.mpr hμ) hLim X Y (hXY ▸ hP)
  have hPairVal : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∀ p ∈ ρ L, ∃ β X Y, p = ZFSet.pair β (ZFSet.pair X Y)) :=
    (PureDelta0.ball L (PureDelta0.bex_pair 0 (PureDelta0.bex_pair 0 (PureDelta0.eq 0 0)))).of_iff
      fun ρ => forall_congr' fun p => imp_congr_right fun _ =>
        ⟨fun ⟨β, P, h1, X, Y, h2, _⟩ => ⟨β, X, Y, h2 ▸ h1⟩,
         fun ⟨β, X, Y, h⟩ => ⟨β, ZFSet.pair X Y, h, X, Y, rfl, rfl⟩⟩
  exact ((PureDelta0.isOrdinal α).toPureFormula.and
    (hFunc.toPureFormula.and (hPairVal.toPureFormula.and
      (hBase.toPureFormula.and (hSucc.and hLim.toPureFormula))))).of_iff fun _ _ _ _ => Iff.rfl

/-- Semantic specification of the condensation axiom `axL` for a transitive class `T`. -/
def SatisfiesAxLProp (T : Set ZFSet.{u}) : Prop :=
  (∀ x ∈ T, ∀ y ∈ T, ∃ u ∈ T, u = ({x, y} : ZFSet.{u})) ∧
  (∀ x ∈ T, ∃ u ∈ T, u = ZFSet.sUnion x) ∧
  ∃ w ∈ T, w = ZFSet.omega.{u} ∧
  ∃ C ∈ T, IsCodedFormulas T w C ∧
  ∃ D ∈ T, IsFormDepth w C D ∧
  ∃ O ∈ T, IsFormOrder w C D O ∧
  (∀ A ∈ T, ∃ F ∈ T, IsFinSeqs w A F) ∧
  (∀ A ∈ T, ∀ F ∈ T, IsFinSeqs w A F → ∃ S ∈ T, IsSatRel w A F C S) ∧
  (∀ A ∈ T, ∀ F ∈ T, ∀ S ∈ T, IsFinSeqs w A F → IsSatRel w A F C S →
    ∃ D' ∈ T, IsDefPowerset w A F C S D') ∧
  (∀ A ∈ T, ∀ F ∈ T, ∀ S ∈ T, ∀ R ∈ T, ∀ D' ∈ T,
    IsFinSeqs w A F → IsSatRel w A F C S → IsDefPowerset w A F C S D' →
    ∃ R' ∈ T, IsDefPowersetOrder w A F C S O R D' R') ∧
  (∀ α ∈ T, ZFSet.IsOrdinal α → ∃ L ∈ T, IsLOrderSeq T w C O α L) ∧
  (∀ x ∈ T, ∃ α ∈ T, ∃ L ∈ T, IsLOrderSeq T w C O α L ∧
    ∃ X Y, ZFSet.pair α (ZFSet.pair X Y) ∈ L ∧ x ∈ X)

theorem pureFormula_satisfiesAxLProp :
    PureFormula (fun T (_ : ℕ → ZFSet.{u}) => SatisfiesAxLProp T) := by
  have hPair : PureFormula (fun T (_ : ℕ → ZFSet.{u}) =>
      ∀ x ∈ T, ∀ y ∈ T, ∃ u ∈ T, u = ({x, y} : ZFSet.{u})) :=
    PureFormula.all (PureFormula.all (PureFormula.ex (PureDelta0.isUPair 2 1 0).toPureFormula))
  have hUn : PureFormula (fun T (_ : ℕ → ZFSet.{u}) =>
      ∀ x ∈ T, ∃ u ∈ T, u = ZFSet.sUnion x) :=
    PureFormula.all (PureFormula.ex (PureDelta0.isSUnion 1 0).toPureFormula)
  -- Under `∃ w ∈ T, ∃ C ∈ T, ∃ D ∈ T, ∃ O ∈ T`: `O`=0, `D`=1, `C`=2, `w`=3!
  have hFin : PureFormula (fun T ρ => ∀ A ∈ T, ∃ F ∈ T, IsFinSeqs (ρ 3) A F) :=
    PureFormula.all (PureFormula.ex (pureDelta0_isFinSeqs 5 1 0).toPureFormula)
  have hSat : PureFormula (fun T ρ =>
      ∀ A ∈ T, ∀ F ∈ T, IsFinSeqs (ρ 3) A F → ∃ S ∈ T, IsSatRel (ρ 3) A F (ρ 2) S) :=
    PureFormula.all (PureFormula.all ((pureDelta0_isFinSeqs 5 1 0).toPureFormula.imp
      (PureFormula.ex (pureDelta0_isSatRel 6 2 1 5 0).toPureFormula)))
  have hDef : PureFormula (fun T ρ =>
      ∀ A ∈ T, ∀ F ∈ T, ∀ S ∈ T, IsFinSeqs (ρ 3) A F → IsSatRel (ρ 3) A F (ρ 2) S →
        ∃ D' ∈ T, IsDefPowerset (ρ 3) A F (ρ 2) S D') :=
    PureFormula.all (PureFormula.all (PureFormula.all
      ((pureDelta0_isFinSeqs 6 2 1).toPureFormula.imp
        ((pureDelta0_isSatRel 6 2 1 5 0).toPureFormula.imp
          (PureFormula.ex (pureDelta0_isDefPowerset 7 3 2 6 1 0).toPureFormula)))))
  have hDefO : PureFormula (fun T ρ =>
      ∀ A ∈ T, ∀ F ∈ T, ∀ S ∈ T, ∀ R ∈ T, ∀ D' ∈ T,
        IsFinSeqs (ρ 3) A F → IsSatRel (ρ 3) A F (ρ 2) S →
        IsDefPowerset (ρ 3) A F (ρ 2) S D' →
        ∃ R' ∈ T, IsDefPowersetOrder (ρ 3) A F (ρ 2) S (ρ 0) R D' R') :=
    PureFormula.all (PureFormula.all (PureFormula.all (PureFormula.all (PureFormula.all
      ((pureDelta0_isFinSeqs 8 4 3).toPureFormula.imp
        ((pureDelta0_isSatRel 8 4 3 7 2).toPureFormula.imp
          ((pureDelta0_isDefPowerset 8 4 3 7 2 0).toPureFormula.imp
            (PureFormula.ex
              (pureDelta0_isDefPowersetOrder 9 5 4 8 3 6 2 1 0).toPureFormula))))))))
  have hSeqEx : PureFormula (fun T ρ =>
      ∀ α ∈ T, ZFSet.IsOrdinal α → ∃ L ∈ T, IsLOrderSeq T (ρ 3) (ρ 2) (ρ 0) α L) :=
    PureFormula.all ((PureDelta0.isOrdinal 0).toPureFormula.imp
      (PureFormula.ex (pureFormula_isLOrderSeq 5 4 2 1 0)))
  have hVeqL : PureFormula (fun T ρ =>
      ∀ x ∈ T, ∃ α ∈ T, ∃ L ∈ T, IsLOrderSeq T (ρ 3) (ρ 2) (ρ 0) α L ∧
        ∃ X Y, ZFSet.pair α (ZFSet.pair X Y) ∈ L ∧ x ∈ X) := by
    have hMemX : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ X Y, ZFSet.pair (ρ 1) (ZFSet.pair X Y) ∈ ρ 0 ∧ ρ 2 ∈ X) :=
      (PureDelta0.bex_pair_mem 0
        ((PureDelta0.eq 1 3).and (PureDelta0.bex_pair 0 (PureDelta0.mem 6 1)))).of_iff fun ρ =>
          ⟨fun ⟨a, P, hP, hα, X, Y, hXY, hx⟩ => by
            simp only [envCons_zero, envCons_succ] at hα hXY hx
            rw [hα, hXY] at hP; exact ⟨X, Y, hP, hx⟩,
           fun ⟨X, Y, hXY, hx⟩ => ⟨ρ 1, ZFSet.pair X Y, hXY, rfl, X, Y, rfl, hx⟩⟩
    exact PureFormula.all (PureFormula.ex (PureFormula.ex
      ((pureFormula_isLOrderSeq 6 5 3 1 0).and hMemX.toPureFormula)))
  have hCore := PureFormula.ex ((PureDelta0.isOmega 0).toPureFormula.and
    (PureFormula.ex ((pureFormula_isCodedFormulas 1 0).and
      (PureFormula.ex ((pureDelta0_isFormDepth 2 1 0).toPureFormula.and
        (PureFormula.ex ((pureDelta0_isFormOrder 3 2 1 0).toPureFormula.and
          (hFin.and (hSat.and (hDef.and (hDefO.and (hSeqEx.and hVeqL))))))))))))
  exact (hPair.and (hUn.and hCore)).of_iff fun _ _ _ _ => Iff.rfl

/-- The closed first-order sentence `axL : ZFFormula` axiomatizing `SatisfiesAxLProp`. -/
def axL : ZFFormula :=
  let φ := pureFormula_satisfiesAxLProp.{u}.exists_formula.choose
  closeAll φ.freeBound φ

theorem isSentence_axL : axL.{u}.IsSentence :=
  isSentence_closeAll _

theorem satisfies_axL_iff {T : Set ZFSet.{u}} (hT : IsTransitiveClass T)
    (h0 : (∅ : ZFSet.{u}) ∈ T) :
    Satisfies T axL.{u} ↔ SatisfiesAxLProp T := by
  unfold Satisfies axL
  exact realize_closeAll ⟨∅, h0⟩ _ _ (SatisfiesAxLProp T)
    (fun ρ hρ => pureFormula_satisfiesAxLProp.{u}.exists_formula.choose_spec T hT ρ hρ)
    (fun _ => ∅) (fun _ => h0)

end TopologyByExample.Forcing
