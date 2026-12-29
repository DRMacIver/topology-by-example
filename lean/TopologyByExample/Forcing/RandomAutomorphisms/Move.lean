/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomAutomorphisms.RealCodes
public import TopologyByExample.Forcing.RandomAutomorphisms.Agreement
public import TopologyByExample.Forcing.RandomAutomorphisms.PointwiseAut
public import TopologyByExample.Forcing.RandomAutomorphisms.CodeTest
import TopologyByExample.Forcing.QSetIteration.Truth
import all TopologyByExample.Forcing.ColumnModels.RandomValues

/-!
# Forcing an automorphism to move one clopen name

Failure of rigidity can be seen on a single condition. Throughout that condition the lift
fixes all ground-model sets modulo finite sets and moves a fixed sequence of clopen events.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.RandomAutomorphisms

open Forcing Forcing.TransitiveModel

open Forcing.FilterMiller Forcing.RandomColumns Filter

/-- Two sets agree at all sufficiently large indices. -/
def AgreeEventually (w A B : ZFSet.{u}) : Prop :=
  ∃ k ∈ w, ∀ n ∈ w, k ∈ n → (n ∈ A ↔ n ∈ B)

theorem agreeEventually_def (w A B : ℕ) :
    PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦ AgreeEventually (ρ w) (ρ A) (ρ B) :=
  .bex w (.ball (w + 1) (.imp (.mem 1 0) (.iff (.mem 0 (A + 2)) (.mem 0 (B + 2)))))

theorem agreeEventually_iff {A B : Set ℕ} :
    AgreeEventually ZFSet.omega.{u} (st A) (st B) ↔ A =ᶠ[atTop] B := by
  unfold AgreeEventually
  simp only [eventually_iff_omega, zfNat_mem_st, eventuallyEqSet_iff]

private def Moving (V : Set ZFSet.{u}) (ρ : ℕ → ZFSet.{u}) : Prop :=
  (∀ x ∈ V, x ∈ ρ 3 ↔ x ⊆ ρ 5) ∧ ZFSet.IsFunc (ρ 3) (ρ 3) (ρ 2) ∧
    LiftsAut (ρ 3) (ρ 5) (ρ 2) ∧
    (∀ A ∈ ρ 4, ∀ B ∈ ρ 3, ZFSet.pair A B ∈ ρ 2 → AgreeEventually (ρ 5) B A) ∧
    ∃ g ∈ V, ∃ A ∈ V, ∃ B ∈ V,
      Coins (ρ 6) (ρ 7) (ρ 8) (ρ 9) (ρ 10) (ρ 1) g ∧
      Evaluates (ρ 5) (ρ 11) g (ρ 12) (ρ 0) A ∧ ZFSet.pair A B ∈ ρ 2 ∧
        ¬ AgreeEventually (ρ 5) B A

private theorem moving_def : PureFormula Moving.{u} :=
  .and (.all (.iff (PureDelta0.mem 0 4).toPureFormula (PureDelta0.subset 0 6).toPureFormula))
    (.and (PureDelta0.isFunc 3 3 2).toPureFormula
      (.and (liftsAut_def.reindex fun | 0 => 2 | 3 => 3 | _ => 5).toPureFormula
        (.and (PureDelta0.ball 4 (.ball 4 (.imp (.pair_mem 1 0 4)
          (agreeEventually_def 7 0 1)))).toPureFormula
          (.ex (.ex (.ex (PureDelta0.toPureFormula (.and (coins_def 9 10 11 12 13 4 2)
            (.and (evaluates_def 8 14 2 15 3 1)
              (.and (.pair_mem 1 0 5) (.not (agreeEventually_def 8 0 1))))))))))))

variable {M : CTM.{u}} {κ p τ σ e r : ZFSet.{u}} (hκ : κ ∈ M.carrier)
  (hω : ZFSet.omega ⊆ κ) {x : ZFSet.{u} → Bool}

/-- A lift fixing the ground model on every generic point of a condition. -/
structure FixesGround (p τ : ZFSet.{u}) : Prop where
  /-- A condition of the random forcing. -/
  cond : p ∈ (randomPoset M.carrier κ hκ hω).P
  /-- The name belongs to the ground model. -/
  mem : τ ∈ M.carrier
  /-- It is a name for the random forcing. -/
  name : IsName (randomPoset M.carrier κ hκ hω).P τ
  /-- At every generic point of the condition the name is a lift fixing the old sets. -/
  acts : ∀ x (hx : Gen hκ hω x), x ∈ randomSet p →
    let P := powersetIn (model M hκ hω hx).carrier ZFSet.omega
    let F := val (pointFilter M hκ hω x) τ
    ZFSet.IsFunc P P F ∧ ModLift (realsIn (model M hκ hω hx).carrier) (mapOf F) ∧
      ∀ A ∈ realsIn M.carrier, mapOf F A =ᶠ[atTop] A

/-- The input read by a sequence of finite truth tables belongs to the extension. -/
theorem real_sec_events (hx : Gen hκ hω x) (he : e ∈ M.carrier)
    (hi : IsInjection ZFSet.omega κ e) (hr : r ∈ M.carrier) :
    sec (events (place e) r) x ∈ realsIn (model M hκ hω hx).carrier := by
  have hg := events_mem_gen hr (place e)
  obtain ⟨t, ht, heq⟩ := hg
  have hT : RealFun (model M hκ hω hx).carrier t := subset_model hκ hω hx ht
  have hX : Real (model M hκ hω hx).carrier {i | x (place e i) = true} :=
    real_tosses hκ hω hx ⟨e, he, hi, fun _ ↦ rfl⟩
  rw [heq]
  change Real (model M hκ hω hx).carrier {i | x ∈ combo (cyl (place e)) (t i)}
  refine STerm.real (.setOf ?_)
  have hn : Term (model M hκ hω hx).carrier (fun ρ ↦ de ℕ (ρ 0)) := .ofDef (.var 0)
  have ht' := Term.app hT hn
  have hd : Term (model M hκ hω hx).carrier
      (fun ρ ↦ trace (cyl (place e)) (t (de ℕ (ρ 0))).1 x) := by
    refine .finset ?_
    simp only [mem_trace]
    exact (Term.lt hn ht'.shift.fst).and (Term.mem hn (.const hX))
  exact Term.finMem hd.enc ht'.snd

private def moveParams (e : ZFSet.{u}) :=
  [powersetIn M.carrier ZFSet.omega, ZFSet.omega, κ, zfNat 0, zfNat 1, zfNat 2,
    coinTable hκ hω, rndBinSeqs, e]

private def MovesAt (hx : Gen hκ hω x) (τ e r : ZFSet.{u}) : Prop :=
  let P := powersetIn (model M hκ hω hx).carrier ZFSet.omega
  let F := val (pointFilter M hκ hω x) τ
  ZFSet.IsFunc P P F ∧ ModLift (realsIn (model M hκ hω hx).carrier) (mapOf F) ∧
    (∀ A ∈ realsIn M.carrier, mapOf F A =ᶠ[atTop] A) ∧
    ¬ mapOf F (sec (events (place e) r) x) =ᶠ[atTop] sec (events (place e) r) x

private theorem moving_iff (hx : Gen hκ hω x) (hσ : σ ∈ M.carrier)
    (hσn : IsName (randomPoset M.carrier κ hκ hω).P σ) (he : e ∈ M.carrier)
    (hi : IsInjection ZFSet.omega κ e) (hr : r ∈ M.carrier) :
    Moving (model M hκ hω hx).carrier (genericEnv (randomPoset M.carrier κ hκ hω).P
      (pointFilter M hκ hω x) (level r) [τ, σ] (moveParams hκ hω e)) ↔
      val (pointFilter M hκ hω x) σ = powersetIn (model M hκ hω hx).carrier ZFSet.omega ∧
        MovesAt hκ hω hx τ e r := by
  let V := (model M hκ hω hx).carrier
  let G := pointFilter M hκ hω x
  let P := val G σ
  let F := val G τ
  let GS := genericSet (randomPoset M.carrier κ hκ hω) G
  have hp : P ∈ V := ⟨σ, hσ, hσn, rfl⟩
  have hA := real_sec_events hκ hω hx he hi hr
  have hsec : value (level r) (along x e) = sec (events (place e) r) x := value_level r _ x
  change ((∀ u ∈ V, u ∈ P ↔ u ⊆ ZFSet.omega) ∧ ZFSet.IsFunc P P F ∧
    LiftsAut P ZFSet.omega F ∧
    (∀ A ∈ powersetIn M.carrier ZFSet.omega, ∀ B ∈ P, ZFSet.pair A B ∈ F →
      AgreeEventually ZFSet.omega B A) ∧
    ∃ g ∈ V, ∃ A ∈ V, ∃ B ∈ V, Coins κ (zfNat 0) (zfNat 1) (zfNat 2) (coinTable hκ hω) GS g ∧
      Evaluates ZFSet.omega rndBinSeqs g e (level r) A ∧ ZFSet.pair A B ∈ F ∧
      ¬ AgreeEventually ZFSet.omega B A) ↔ P = powersetIn V ZFSet.omega ∧ _
  constructor
  · rintro ⟨hP, hf, hl, hold, g, -, A, -, B, -, hg, hA', hAB, hm⟩
    have hpow : P = powersetIn V ZFSet.omega := ZFSet.ext fun u ↦ by
      rw [mem_powersetIn omega_mem]
      exact ⟨fun h ↦ ⟨trans hp h, (hP _ (trans hp h)).mp h⟩, fun h ↦ (hP _ h.1).mpr h.2⟩
    rw [hpow] at hf hl hold
    obtain rfl := (coins_iff hκ hω hx).mp hg
    rw [(evaluates_iff hi).mp hA', hsec] at hAB hm
    have hmod := (liftsAut_iff hf).mp hl
    refine ⟨hpow, hf, hmod, fun C hC ↦ ?_, ?_⟩
    · have hc := realsIn_mono (subset_model hκ hω hx) hC
      exact agreeEventually_iff.mp (hold _ (st_mem_powersetIn hC) _
        (st_mem_powersetIn (hmod.mem _ hc)) ((pair_mem_iff hf hc).mpr rfl))
    · obtain ⟨C, -, rfl⟩ := exists_st (ZFSet.pair_mem_prod.mp (hf.1 hAB)).2
      rw [(pair_mem_iff hf hA).mp hAB, agreeEventually_iff] at hm
      exact hm
  · rintro ⟨hpow, hf, hl, hold, hm⟩
    rw [hpow]
    refine ⟨fun u hu ↦ ?_, hf, (liftsAut_iff hf).mpr hl, ?_, _, graph_mem M hκ hω hx,
      _, hA, _, hl.mem _ hA, (coins_iff hκ hω hx).mpr rfl, (evaluates_iff hi).mpr
        (congrArg st hsec.symm), (pair_mem_iff hf hA).mpr rfl, mt agreeEventually_iff.mp hm⟩
    · rw [mem_powersetIn omega_mem, and_iff_right hu]
    · intro A hA B hB hAB
      obtain ⟨C, hC, rfl⟩ := exists_st hA
      obtain ⟨D, -, rfl⟩ := exists_st hB
      rw [(pair_mem_iff hf (realsIn_mono (subset_model hκ hω hx) hC)).mp hAB]
      exact agreeEventually_iff.mpr (hold _ hC)

/-- A condition and a fixed clopen name witnessing nonrigidity. -/
theorem exists_moves (h : ¬ RandomRigid hκ hω) :
    ∃ p τ, FixesGround hκ hω p τ ∧ ∃ e ∈ M.carrier, IsInjection ZFSet.omega κ e ∧
      ∃ r ∈ powersetIn M.carrier ZFSet.omega, ∀ x, Gen hκ hω x → x ∈ randomSet p →
        ¬ mapOf (val (pointFilter M hκ hω x) τ) (sec (events (place e) r) x) =ᶠ[atTop]
          sec (events (place e) r) x := by
  unfold RandomRigid RigidOver at h
  push Not at h
  obtain ⟨G, hG, F, hF, hf, hl, hold, A, hA, hm⟩ := h
  obtain ⟨x, rfl⟩ := exists_point hκ hω hG
  let P := randomPoset M.carrier κ hκ hω
  obtain ⟨e, he, hi, c, hc, hcl, hvalue⟩ := exists_value M hκ hω hG hA
  obtain ⟨r, hr, hread⟩ := exists_events_value hc hcl
  have hrM := ((mem_powersetIn omega_mem).mp hr).1
  have heq : sec (events (place e) r) x = A := Set.ext fun n ↦
    (hread _ _ _).trans ((hvalue n).symm.trans en_mem_st)
  obtain ⟨τ, hτ, hτn, rfl⟩ := hF
  obtain ⟨σ, hσ, hσn, hσv⟩ := show powersetIn (model M hκ hω hG).carrier ZFSet.omega ∈
    (model M hκ hω hG).carrier from powersetIn_mem omega_mem
  have hparams : ∀ d ∈ moveParams hκ hω e, d ∈ M.carrier := by
    simp only [moveParams, List.forall_mem_cons, List.not_mem_nil, false_implies, implies_true]
    exact ⟨powersetIn_mem omega_mem, omega_mem, hκ, trans omega_mem (zfNat_mem_omega _),
      trans omega_mem (zfNat_mem_omega _), trans omega_mem (zfNat_mem_omega _),
      coinTable_mem hκ hω, rndBinSeqs_mem, he, trivial⟩
  obtain ⟨E, -, hE, ht⟩ := exists_forcing_relation M P (names := [τ, σ]) moving_def
    (singleton_mem (level_mem hrM)) (by simp [hτ, hτn, hσ, hσn, P]) hparams
  obtain ⟨p, hp, hep⟩ := (ht _ hG _ (ZFSet.mem_singleton.mpr rfl)).mp
    ((moving_iff hκ hω hG hσ hσn he hi hrM).mpr
      ⟨hσv, hf, (liftsAut_iff hf).mp hl, hold, by rwa [heq]⟩)
  have hmv (y) (hy : Gen hκ hω y) (hpy : y ∈ randomSet p) :=
    ((moving_iff hκ hω hy hσ hσn he hi hrM).mp
      (((hE _ _).mp hep).2.2 _ hy ⟨hG.subset hp, hpy⟩)).2
  refine ⟨p, τ, ⟨hG.subset hp, hτ, hτn, fun y hy hpy ↦ ?_⟩, e, he, hi, r, hr,
    fun y hy hpy ↦ (hmv y hy hpy).2.2.2⟩
  obtain ⟨h1, h2, h3, -⟩ := hmv y hy hpy
  exact ⟨h1, h2, h3⟩

end TopologyByExample.RandomAutomorphisms
