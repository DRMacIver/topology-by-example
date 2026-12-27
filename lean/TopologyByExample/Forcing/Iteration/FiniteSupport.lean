/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.FiniteSequences
public import TopologyByExample.Forcing.Cardinals.FunctionsGCH
public import TopologyByExample.Forcing.Combinatorics.DeltaSystem
public import TopologyByExample.Forcing.Examples.CardinalInjectionHelpers
public import TopologyByExample.Forcing.Iteration.FiniteSupport.Generic
public import TopologyByExample.Forcing.Preservation.CCCAlephs
public import TopologyByExample.Forcing.Preservation.NiceNames
import TopologyByExample.Forcing.Iteration.Listing

/-!
# Finite support iterations of length `ω₂` of ccc preorders on `ω₁`

This is the case of the frame `Frame.cccPreorders` in which the length is `ω₂`. Every iterand is a
preorder on `ω₁` with largest element `∅` and with the countable chain condition, given by a name
for a relation on `ω₁`. At a stage whose name does not have this property the iteration does
nothing.

* `fsDomain`, `fsNicePreorders`: the conditions of a stage and the names for relations on `ω₁`.
* `hasInjectionIn_fsNicePreorders_aleph2_of_gch`, `exists_fsBookkeeping_of_gch`: under the
  generalized continuum hypothesis there are `ℵ₂` names, and some sequence of length `ω₂` contains
  every name cofinally often.
* `fsIterPoset`: the stages of the iteration given by a sequence of names.
* `fsStagePoset`: the iterand of a stage, a poset of the extension by this stage.
* `fsIter_isPreorder_iff`, `fsIter_isCCC_iff`: the names that are used at a stage.
* `fsIter_hasCCC`: every stage has the countable chain condition.

This file was written by Gemini (Google's AI model) and Claude (Anthropic's AI model) working under
the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-! ### Names and their number -/

/-- The underlying set of conditions at stage `α` of the finite-support iteration: finite partial
functions `α ⇀ ω₁^M` in `M`. -/
def fsDomain (M : Set ZFSet.{u}) [TransitiveModel M] (α : ZFSet.{u}) : ZFSet.{u} :=
  finPartialFunsIn M α (aleph1In M)

theorem mem_fsDomain {α p : ZFSet.{u}} (hαM : α ∈ M) :
    p ∈ fsDomain M α ↔
      p ∈ M ∧ p ⊆ ZFSet.prod α (aleph1In M) ∧ IsFunction p ∧ IsFiniteIn M (dom p) :=
  mem_finPartialFunsIn hαM aleph1In_mem

theorem fsDomain_mem {α : ZFSet.{u}} (hαM : α ∈ M) : fsDomain M α ∈ M :=
  finPartialFunsIn_mem hαM aleph1In_mem

theorem fsDomain_mono {α β : ZFSet.{u}} (hαM : α ∈ M) (hβM : β ∈ M) (hsub : α ⊆ β) :
    fsDomain M α ⊆ fsDomain M β := by
  intro p hp
  obtain ⟨hpM, hpSub, hpFn, hpFin⟩ := (mem_fsDomain hαM).mp hp
  exact (mem_fsDomain hβM).mpr ⟨hpM, fun z hz => by
    obtain ⟨γ, hγ, ξ, hξ, rfl⟩ := ZFSet.mem_prod.mp (hpSub hz)
    exact ZFSet.pair_mem_prod.mpr ⟨hsub hγ, hξ⟩, hpFn, hpFin⟩

theorem mem_fsDomain_iff_dom_subset {α β p : ZFSet.{u}} (hαM : α ∈ M) (hβM : β ∈ M)
    (hsub : α ⊆ β) :
    p ∈ fsDomain M α ↔ p ∈ fsDomain M β ∧ dom p ⊆ α := by
  constructor
  · intro hp
    refine ⟨fsDomain_mono hαM hβM hsub hp, fun γ hγ => ?_⟩
    obtain ⟨ξ, hγξ⟩ := mem_dom.mp hγ
    exact (ZFSet.pair_mem_prod.mp (((mem_fsDomain hαM).mp hp).2.1 hγξ)).1
  · rintro ⟨hp, hdom⟩
    obtain ⟨hpM, hpSub, hpFn, hpFin⟩ := (mem_fsDomain hβM).mp hp
    exact (mem_fsDomain hαM).mpr ⟨hpM, fun z hz => by
      obtain ⟨γ, _, ξ, hξ, rfl⟩ := ZFSet.mem_prod.mp (hpSub hz)
      exact ZFSet.pair_mem_prod.mpr ⟨hdom (mem_dom.mpr ⟨ξ, hz⟩), hξ⟩, hpFn, hpFin⟩

theorem empty_mem_fsDomain {α : ZFSet.{u}} (hαM : α ∈ M) : (∅ : ZFSet.{u}) ∈ fsDomain M α := by
  rw [mem_fsDomain hαM]
  refine ⟨TransitiveModel.empty_mem M, fun _ h => (ZFSet.notMem_empty _ h).elim,
    ⟨fun _ h => (ZFSet.notMem_empty _ h).elim, fun _ _ _ h => (ZFSet.notMem_empty _ h).elim⟩, ?_⟩
  have hdom0 : dom (∅ : ZFSet.{u}) = ∅ := by ext z; simp [mem_dom]
  rw [hdom0]; exact isFiniteIn_empty

/-- The set of nice names for subsets of `ω₁^M` over `fsDomain M ω₂^M`. -/
def fsCntFuns (M : Set ZFSet.{u}) [TransitiveModel M] : ZFSet.{u} :=
  TransitiveModel.funsIn M (aleph1In M) (cntSubsetsIn M (fsDomain M (aleph2In M)))

theorem fsCntFuns_mem : fsCntFuns M ∈ M :=
  TransitiveModel.funsIn_mem aleph1In_mem (cntSubsetsIn_mem (fsDomain_mem aleph2In_mem))

/-- The set of nice names for binary relations (candidate preorders) on `ω₁^M` over
`fsDomain M ω₂^M`. -/
def fsNicePreorders (M : Set ZFSet.{u}) [TransitiveModel M] : ZFSet.{u} :=
  TransitiveModel.funsIn M (ZFSet.prod (aleph1In M) (aleph1In M))
    (cntSubsetsIn M (fsDomain M (aleph2In M)))

theorem fsNicePreorders_mem : fsNicePreorders M ∈ M :=
  TransitiveModel.funsIn_mem (TransitiveModel.prod_mem aleph1In_mem aleph1In_mem)
    (cntSubsetsIn_mem (fsDomain_mem aleph2In_mem))

/-- `fsDomain M ω₂^M` injects into `ω₂^M` inside `M`. -/
theorem hasInjectionIn_fsDomain_aleph2 :
    HasInjectionIn M (fsDomain M (aleph2In M)) (aleph2In M) := by
  have hω1M : aleph1In M ∈ M := aleph1In_mem
  have hω2M : aleph2In M ∈ M := aleph2In_mem
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  let B := ZFSet.prod (aleph2In M) (aleph1In M)
  have hBM : B ∈ M := TransitiveModel.prod_mem hω2M hω1M
  have hPM := fsDomain_mem (M := M) hω2M
  have hFB := finSeqs_mem_of_mem hBM
  have hF2 := finSeqs_mem_of_mem hω2M
  let Φ := ZFSet.sep (fun pr => ∃ s p, pr = ZFSet.pair s p ∧ s ∈ finSeqs B ∧
      p ∈ fsDomain M (aleph2In M) ∧
      ((ran s ∈ fsDomain M (aleph2In M) ∧ p = ran s) ∨
       (ran s ∉ fsDomain M (aleph2In M) ∧ p = ∅)))
    (ZFSet.prod (finSeqs B) (fsDomain M (aleph2In M)))
  have hΦM : Φ ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ s p, ρ 0 = ZFSet.pair s p ∧ s ∈ ρ 1 ∧ p ∈ ρ 2 ∧
          ((∃ r ∈ ρ 2, (∀ z ∈ r, z ∈ ran s) ∧ (∀ z ∈ ran s, z ∈ r) ∧ p = r) ∨
           ((∀ r ∈ ρ 2, ¬ ((∀ z ∈ r, z ∈ ran s) ∧ (∀ z ∈ ran s, z ∈ r))) ∧ p = ∅))) :=
      PureDelta0.bex_pair 0 ((PureDelta0.mem 1 3).and ((PureDelta0.mem 0 4).and
        ((PureDelta0.bex 4 ((PureDelta0.ball 0 (PureDelta0.mem_ran 0 3)).and
          ((PureDelta0.ball_ran 2 (PureDelta0.mem 0 1)).and (PureDelta0.eq 1 0)))).or
         ((PureDelta0.ball 4 (((PureDelta0.ball 0 (PureDelta0.mem_ran 0 3)).and
          (PureDelta0.ball_ran 2 (PureDelta0.mem 0 1))).not)).and (PureDelta0.isEmpty 0)))))
    have hD1 := hRaw.toDefinable1 (M := M) [finSeqs B, fsDomain M (aleph2In M)] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
      refine exists_congr fun s => exists_congr fun p => and_congr_right fun _ =>
        and_congr_right fun _ => and_congr_right fun _ => ?_
      have hEqRan : ∀ r, ((∀ z ∈ r, z ∈ ran s) ∧ (∀ z ∈ ran s, z ∈ r)) ↔ r = ran s := fun r =>
        ⟨fun ⟨h1, h2⟩ => ZFSet.ext fun z => ⟨h1 z, h2 z⟩,
         fun h => h ▸ ⟨fun _ hz => hz, fun _ hz => hz⟩⟩
      exact or_congr
        ⟨fun ⟨r, hrP, h1, h2, hpr⟩ => by rw [hpr, ← (hEqRan r).mp ⟨h1, h2⟩]; exact ⟨hrP, rfl⟩,
         fun ⟨hrP, hpr⟩ => ⟨ran s, hrP, fun _ h => h, fun _ h => h, hpr⟩⟩
        (and_congr_left fun _ =>
          ⟨fun hall hrP => hall (ran s) hrP ⟨fun _ h => h, fun _ h => h⟩,
           fun hnot r hrP hiff => hnot ((hEqRan r).mp hiff ▸ hrP)⟩))
      (TransitiveModel.prod_mem hFB hPM)
  have hSurj : HasSurjectionIn M (finSeqs B) (fsDomain M (aleph2In M)) := by
    refine ⟨Φ, hΦM, ⟨fun pr hpr => (ZFSet.mem_sep.mp hpr).1, fun s hs => ?_⟩, fun p hp => ?_⟩
    · by_cases hrP : ran s ∈ fsDomain M (aleph2In M)
      · refine ⟨ran s, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hs, hrP⟩,
          s, ran s, rfl, hs, hrP, Or.inl ⟨hrP, rfl⟩⟩, fun p' hp' => ?_⟩
        obtain ⟨_, _, _, hp, _, _, ⟨_, rfl⟩ | ⟨hno, _⟩⟩ := ZFSet.mem_sep.mp hp'
        · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; rfl
        · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; exact (hno hrP).elim
      · have h0P := empty_mem_fsDomain (M := M) hω2M
        refine ⟨∅, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hs, h0P⟩,
          s, ∅, rfl, hs, h0P, Or.inr ⟨hrP, rfl⟩⟩, fun p' hp' => ?_⟩
        obtain ⟨_, _, _, hp, _, _, ⟨hyes, _⟩ | ⟨_, rfl⟩⟩ := ZFSet.mem_sep.mp hp'
        · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; exact (hrP hyes).elim
        · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; rfl
    · obtain ⟨hpM, hpSub, hpFn, k, f, hfM, hfI, hfS⟩ := (mem_fsDomain hω2M).mp hp
      let eval := ZFSet.sep (fun q => ∃ x y, q = ZFSet.pair x y ∧ ∃ v, y = ZFSet.pair x v ∧ y ∈ p)
        (ZFSet.prod (dom p) B)
      have hEvalFunc : ZFSet.IsFunc (dom p) B eval := by
        refine ⟨fun q hq => (ZFSet.mem_sep.mp hq).1, fun x hx => ?_⟩
        obtain ⟨v, hxv⟩ := mem_dom.mp hx
        refine ⟨ZFSet.pair x v, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hx, hpSub hxv⟩,
          x, ZFSet.pair x v, rfl, v, rfl, hxv⟩, fun y hy => ?_⟩
        obtain ⟨_, _, _, hq, v', rfl, hxv'⟩ := ZFSet.mem_sep.mp hy
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hq
        rw [hpFn.2 x v' v hxv' hxv]
      let s := compFunc (zfNat.{u} k) (dom p) B f eval
      have hsIn : s ∈ finSeqs B := mem_finSeqs.mpr
        ⟨zfNat k, zfNat_mem_omega k, isFunc_compFunc hfI.1 hEvalFunc⟩
      have hRanEq : ran s = p := by
        ext y; rw [mem_ran]; constructor
        · rintro ⟨i, hiy⟩
          obtain ⟨_, _, x, _, _, hxy⟩ := pair_mem_compFunc.mp hiy
          obtain ⟨_, _, _, hq, v, rfl, hxv⟩ := ZFSet.mem_sep.mp hxy
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hq; exact hxv
        · intro hyp
          obtain ⟨x, v, rfl⟩ := hpFn.1 y hyp
          obtain ⟨i, hik, hix⟩ := hfS.2 x (mem_dom.mpr ⟨v, hyp⟩)
          exact ⟨i, pair_mem_compFunc.mpr ⟨hik, hpSub hyp, x, mem_dom.mpr ⟨v, hyp⟩, hix,
            ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨mem_dom.mpr ⟨v, hyp⟩, hpSub hyp⟩,
              x, ZFSet.pair x v, rfl, v, rfl, hyp⟩⟩⟩
      exact ⟨s, hsIn, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hsIn, hp⟩,
        s, p, rfl, hsIn, hp, Or.inl ⟨hRanEq.symm ▸ hp, hRanEq.symm⟩⟩⟩
  have hBInj : HasInjectionIn M B (aleph2In M) :=
    hasInjectionIn_trans hBM (TransitiveModel.prod_mem hω2M hω2M) hω2M
      (hasInjectionIn_prod_map hω2M hω1M hω2M hω2M (hasInjectionIn_refl hω2M)
        (hasInjectionIn_of_subset hω1M (isOrdinal_aleph2In.isTransitive _ aleph1In_mem_aleph2In)))
      (hasInjectionIn_card_prod_self hω2M isCardinalIn_aleph2In (omega_subset_alephNatIn 2))
  exact hasInjectionIn_trans hPM hFB hω2M (hasInjectionIn_of_hasSurjectionIn hPM hFB hSurj)
    (hasInjectionIn_trans hFB hF2 hω2M (hasInjectionIn_finSeqs_map hBM hω2M hBInj)
      (hasInjectionIn_finSeqs_card hω2M isCardinalIn_aleph2In (omega_subset_alephNatIn 2) hF2))

/-- Under `GCHIn M`, `cntSubsetsIn M P` injects into `ω₂^M` whenever `P ∈ M` injects into `ω₂^M`
and `P` is nonempty (`p₀ ∈ P`). -/
theorem hasInjectionIn_cntSubsets_aleph2_of_gch (hGCH : GCHIn M) {P p₀ : ZFSet.{u}}
    (hPM : P ∈ M) (hp₀ : p₀ ∈ P) (hPInj : HasInjectionIn M P (aleph2In M)) :
    HasInjectionIn M (cntSubsetsIn M P) (aleph2In M) := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hω2M : aleph2In M ∈ M := aleph2In_mem
  have hCntM := cntSubsetsIn_mem hPM
  have hFPM := TransitiveModel.funsIn_mem hW hPM
  have hFunsPTo2 : HasInjectionIn M (TransitiveModel.funsIn M ZFSet.omega.{u} P) (aleph2In M) :=
    hasInjectionIn_trans hFPM (TransitiveModel.funsIn_mem hW hω2M) hω2M
      (hasInjectionIn_funsIn_of_codomain hW hPM hω2M hPInj)
      (hasInjectionIn_funsIn_omega_aleph2_of_gch hGCH)
  let NonemptyCnt := cntSubsetsIn M P \ {∅}
  have hNCM : NonemptyCnt ∈ M := TransitiveModel.sdiff_mem hCntM
    (TransitiveModel.singleton_mem (TransitiveModel.empty_mem M))
  have hp₀M := TransitiveModel.trans hPM hp₀
  let s0 : ZFSet.{u} := {p₀}
  have hs0NC : s0 ∈ NonemptyCnt := ZFSet.mem_sdiff.mpr
    ⟨(mem_cntSubsetsIn hPM).mpr ⟨TransitiveModel.singleton_mem hp₀M,
      fun q hq => (ZFSet.mem_singleton.mp hq) ▸ hp₀, isCountableIn_singleton hp₀M⟩,
     fun h => ZFSet.notMem_empty p₀ ((ZFSet.mem_singleton.mp h) ▸ ZFSet.mem_singleton.mpr rfl)⟩
  have hs0M := TransitiveModel.trans hNCM hs0NC
  let Φ := ZFSet.sep (fun pr => ∃ f A, pr = ZFSet.pair f A ∧
      f ∈ TransitiveModel.funsIn M ZFSet.omega.{u} P ∧ A ∈ NonemptyCnt ∧
      ((ran f ∈ NonemptyCnt ∧ A = ran f) ∨ (ran f ∉ NonemptyCnt ∧ A = s0)))
    (ZFSet.prod (TransitiveModel.funsIn M ZFSet.omega.{u} P) NonemptyCnt)
  have hΦM : Φ ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ f A, ρ 0 = ZFSet.pair f A ∧ f ∈ ρ 1 ∧ A ∈ ρ 2 ∧
          ((∃ B ∈ ρ 2, (∀ z ∈ B, z ∈ ran f) ∧ (∀ z ∈ ran f, z ∈ B) ∧ A = B) ∨
           ((∀ B ∈ ρ 2, ¬ ((∀ z ∈ B, z ∈ ran f) ∧ (∀ z ∈ ran f, z ∈ B))) ∧ A = ρ 3))) :=
      PureDelta0.bex_pair 0 ((PureDelta0.mem 1 3).and ((PureDelta0.mem 0 4).and
        ((PureDelta0.bex 4 ((PureDelta0.ball 0 (PureDelta0.mem_ran 0 3)).and
          ((PureDelta0.ball_ran 2 (PureDelta0.mem 0 1)).and (PureDelta0.eq 1 0)))).or
         ((PureDelta0.ball 4 (((PureDelta0.ball 0 (PureDelta0.mem_ran 0 3)).and
          (PureDelta0.ball_ran 2 (PureDelta0.mem 0 1))).not)).and (PureDelta0.eq 0 5)))))
    have hD1 := hRaw.toDefinable1 (M := M)
      [TransitiveModel.funsIn M ZFSet.omega.{u} P, NonemptyCnt, s0] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
      refine exists_congr fun f => exists_congr fun A => and_congr_right fun _ =>
        and_congr_right fun _ => and_congr_right fun _ => ?_
      have hEqRan : ∀ B, ((∀ z ∈ B, z ∈ ran f) ∧ (∀ z ∈ ran f, z ∈ B)) ↔ B = ran f := fun B =>
        ⟨fun ⟨h1, h2⟩ => ZFSet.ext fun z => ⟨h1 z, h2 z⟩,
         fun h => h ▸ ⟨fun _ hz => hz, fun _ hz => hz⟩⟩
      exact or_congr
        ⟨fun ⟨B, hB, h1, h2, hAB⟩ => by rw [hAB, ← (hEqRan B).mp ⟨h1, h2⟩]; exact ⟨hB, rfl⟩,
         fun ⟨hB, hAB⟩ => ⟨ran f, hB, fun _ h => h, fun _ h => h, hAB⟩⟩
        (and_congr_left fun _ =>
          ⟨fun hall hr => hall (ran f) hr ⟨fun _ h => h, fun _ h => h⟩,
           fun hnot B hB hiff => hnot ((hEqRan B).mp hiff ▸ hB)⟩))
      (TransitiveModel.prod_mem hFPM hNCM)
  have hSurj : HasSurjectionIn M (TransitiveModel.funsIn M ZFSet.omega.{u} P) NonemptyCnt := by
    refine ⟨Φ, hΦM, ⟨fun pr hpr => (ZFSet.mem_sep.mp hpr).1, fun f hf => ?_⟩, fun A hA => ?_⟩
    · by_cases hrNC : ran f ∈ NonemptyCnt
      · refine ⟨ran f, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hf, hrNC⟩,
          f, ran f, rfl, hf, hrNC, Or.inl ⟨hrNC, rfl⟩⟩, fun A' hA' => ?_⟩
        obtain ⟨_, _, _, hp, _, _, ⟨_, rfl⟩ | ⟨hno, _⟩⟩ := ZFSet.mem_sep.mp hA'
        · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; rfl
        · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; exact (hno hrNC).elim
      · refine ⟨s0, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hf, hs0NC⟩,
          f, s0, rfl, hf, hs0NC, Or.inr ⟨hrNC, rfl⟩⟩, fun A' hA' => ?_⟩
        obtain ⟨_, _, _, hp, _, _, ⟨hyes, _⟩ | ⟨_, rfl⟩⟩ := ZFSet.mem_sep.mp hA'
        · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; exact (hrNC hyes).elim
        · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; rfl
    · obtain ⟨hACnt, hAne⟩ := ZFSet.mem_sdiff.mp hA
      obtain ⟨hAM, hAP, hCnt⟩ := (mem_cntSubsetsIn hPM).mp hACnt
      rcases ZFSet.eq_empty_or_nonempty A with rfl | ⟨x₀, hx₀⟩
      · exact (hAne (ZFSet.mem_singleton.mpr rfl)).elim
      · obtain ⟨f, hfFP, hran⟩ := exists_funsIn_ran_eq_of_isCountableIn hAM hPM hAP hCnt hx₀
        exact ⟨f, hfFP, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hfFP, hA⟩,
          f, A, rfl, hfFP, hA, Or.inl ⟨hran.symm ▸ hA, hran.symm⟩⟩⟩
  have hNCTo2 : HasInjectionIn M NonemptyCnt (aleph2In M) :=
    hasInjectionIn_trans hNCM hFPM hω2M
      (hasInjectionIn_of_hasSurjectionIn hNCM hFPM hSurj) hFunsPTo2
  obtain ⟨eNC, heNCM, heNCInj⟩ := hNCTo2
  let eAll := insert (ZFSet.pair ∅ (aleph2In M)) eNC
  have hIns2M := TransitiveModel.insert_mem hω2M hω2M
  have heAllInj : HasInjectionIn M (insert ∅ NonemptyCnt) (insert (aleph2In M) (aleph2In M)) := by
    refine ⟨eAll, TransitiveModel.insert_mem
      (TransitiveModel.pair_mem (TransitiveModel.empty_mem M) hω2M) heNCM,
      ⟨fun p hp => ?_, fun A hA => ?_⟩, fun A₁ _ A₂ _ y _ h1 h2 => ?_⟩
    · rcases ZFSet.mem_insert_iff.mp hp with rfl | h'
      · exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert _ _, ZFSet.mem_insert _ _⟩
      · obtain ⟨A, hA, y, hy, rfl⟩ := ZFSet.mem_prod.mp (heNCInj.1.1 h')
        exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert_of_mem _ hA, ZFSet.mem_insert_of_mem _ hy⟩
    · rcases ZFSet.mem_insert_iff.mp hA with rfl | hA'
      · refine ⟨aleph2In M, ZFSet.mem_insert _ _, fun y' hy' => ?_⟩
        rcases ZFSet.mem_insert_iff.mp hy' with hp | h'
        · exact (ZFSet.pair_inj.mp hp).2
        · exact ((ZFSet.mem_sdiff.mp (ZFSet.pair_mem_prod.mp (heNCInj.1.1 h')).1).2
            (ZFSet.mem_singleton.mpr rfl)).elim
      · obtain ⟨y, hAy, hU⟩ := heNCInj.1.2 A hA'
        refine ⟨y, ZFSet.mem_insert_of_mem _ hAy, fun y' hy' => ?_⟩
        rcases ZFSet.mem_insert_iff.mp hy' with hp | h'
        · exact ((ZFSet.mem_sdiff.mp hA').2 (ZFSet.mem_singleton.mpr (ZFSet.pair_inj.mp hp).1)).elim
        · exact hU y' h'
    · rcases ZFSet.mem_insert_iff.mp h1 with hp1 | h1' <;>
        rcases ZFSet.mem_insert_iff.mp h2 with hp2 | h2'
      · exact (ZFSet.pair_inj.mp hp1).1.trans (ZFSet.pair_inj.mp hp2).1.symm
      · exact (ZFSet.mem_irrefl (aleph2In M)
          ((ZFSet.pair_inj.mp hp1).2 ▸ (ZFSet.pair_mem_prod.mp (heNCInj.1.1 h2')).2)).elim
      · exact (ZFSet.mem_irrefl (aleph2In M)
          ((ZFSet.pair_inj.mp hp2).2 ▸ (ZFSet.pair_mem_prod.mp (heNCInj.1.1 h1')).2)).elim
      · exact heNCInj.2 A₁ (ZFSet.pair_mem_prod.mp (heNCInj.1.1 h1')).1
          A₂ (ZFSet.pair_mem_prod.mp (heNCInj.1.1 h2')).1 y
          (ZFSet.pair_mem_prod.mp (heNCInj.1.1 h1')).2 h1' h2'
  have hSubIns : cntSubsetsIn M P ⊆ insert ∅ NonemptyCnt := fun A hA => by
    by_cases h0 : A = ∅
    · exact h0 ▸ ZFSet.mem_insert _ _
    · exact ZFSet.mem_insert_of_mem _
        (ZFSet.mem_sdiff.mpr ⟨hA, fun h => h0 (ZFSet.mem_singleton.mp h)⟩)
  exact hasInjectionIn_trans hCntM (TransitiveModel.insert_mem (TransitiveModel.empty_mem M) hNCM)
    hω2M (hasInjectionIn_of_subset hCntM hSubIns)
    (hasInjectionIn_trans (TransitiveModel.insert_mem (TransitiveModel.empty_mem M) hNCM)
      hIns2M hω2M heAllInj (hasInjectionIn_insert_card hω2M (omega_subset_alephNatIn 2) hω2M))

/-- Precomposition with a surjection `b ↠ a` gives `funsIn M a c ↪ funsIn M b c` inside `M`. -/
theorem hasInjectionIn_funsIn_of_domain_inj {a b c : ZFSet.{u}}
    (ha : a ∈ M) (hb : b ∈ M) (hc : c ∈ M) (h0c : (∅ : ZFSet.{u}) ∈ c)
    (hinj : HasInjectionIn M a b) :
    HasInjectionIn M (TransitiveModel.funsIn M a c) (TransitiveModel.funsIn M b c) := by
  obtain ⟨e, heM, heInj⟩ := hinj
  have hFac := TransitiveModel.funsIn_mem ha hc
  have hFbc := TransitiveModel.funsIn_mem hb hc
  let Φ := ZFSet.sep (fun pr => ∃ f g, pr = ZFSet.pair f g ∧ f ∈ TransitiveModel.funsIn M a c ∧
      g ∈ TransitiveModel.funsIn M b c ∧
      (∀ x ∈ a, ∀ y ∈ b, ZFSet.pair x y ∈ e → ∀ z ∈ c, ZFSet.pair x z ∈ f → ZFSet.pair y z ∈ g) ∧
      (∀ y ∈ b, (∀ x ∈ a, ZFSet.pair x y ∉ e) → ZFSet.pair y ∅ ∈ g))
    (ZFSet.prod (TransitiveModel.funsIn M a c) (TransitiveModel.funsIn M b c))
  have hΦM : Φ ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        -- `0=pr, 1=Fac, 2=Fbc, 3=a, 4=b, 5=e, 6=c, 7=∅`
        ∃ f g, ρ 0 = ZFSet.pair f g ∧ f ∈ ρ 1 ∧ g ∈ ρ 2 ∧
          (∀ x ∈ ρ 3, ∀ y ∈ ρ 4, ZFSet.pair x y ∈ ρ 5 →
            ∀ z ∈ ρ 6, ZFSet.pair x z ∈ f → ZFSet.pair y z ∈ g) ∧
          (∀ y ∈ ρ 4, (∀ x ∈ ρ 3, ZFSet.pair x y ∉ ρ 5) → ZFSet.pair y (ρ 7) ∈ g)) :=
      PureDelta0.bex_pair 0 ((PureDelta0.mem 1 3).and ((PureDelta0.mem 0 4).and
        ((PureDelta0.ball 5 (PureDelta0.ball 7 ((PureDelta0.pair_mem 1 0 9).imp
          (PureDelta0.ball 10 ((PureDelta0.pair_mem 2 0 4).imp (PureDelta0.pair_mem 1 0 3)))))).and
         (PureDelta0.ball 6 ((PureDelta0.ball 6 (PureDelta0.pair_mem 0 1 9).not).imp
          (PureDelta0.pair_mem 0 10 1))))))
    have hD1 := hRaw.toDefinable1 (M := M)
      [TransitiveModel.funsIn M a c, TransitiveModel.funsIn M b c, a, b, e, c, ∅] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl
        · exact hFac
        · exact hFbc
        · exact ha
        · exact hb
        · exact heM
        · exact hc
        · exact TransitiveModel.empty_mem M)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem hFac hFbc)
  refine ⟨Φ, hΦM, ⟨fun pr hpr => (ZFSet.mem_sep.mp hpr).1, fun f hf => ?_⟩,
    fun f₁ hf₁ f₂ hf₂ g _ h1 h2 => ?_⟩
  · obtain ⟨hfM, hfFunc⟩ := (TransitiveModel.mem_funsIn ha hc).mp hf
    let g := ZFSet.sep (fun pr => ∃ y z, pr = ZFSet.pair y z ∧ y ∈ b ∧ z ∈ c ∧
        ((∃ x ∈ a, ZFSet.pair x y ∈ e ∧ ZFSet.pair x z ∈ f) ∨
         ((∀ x ∈ a, ZFSet.pair x y ∉ e) ∧ z = ∅))) (ZFSet.prod b c)
    have hgM : g ∈ M := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ y z, ρ 0 = ZFSet.pair y z ∧ y ∈ ρ 1 ∧ z ∈ ρ 2 ∧
            ((∃ x ∈ ρ 3, ZFSet.pair x y ∈ ρ 4 ∧ ZFSet.pair x z ∈ ρ 5) ∨
             ((∀ x ∈ ρ 3, ZFSet.pair x y ∉ ρ 4) ∧ z = ∅))) :=
        PureDelta0.bex_pair 0 ((PureDelta0.mem 1 3).and ((PureDelta0.mem 0 4).and
          ((PureDelta0.bex 5 ((PureDelta0.pair_mem 0 2 7).and (PureDelta0.pair_mem 0 1 8))).or
           ((PureDelta0.ball 5 (PureDelta0.pair_mem 0 2 7).not).and (PureDelta0.isEmpty 0)))))
      have hD1 := hRaw.toDefinable1 (M := M) [b, c, a, e, f] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl <;> assumption)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList,
          List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem hb hc)
    have hgFunc : ZFSet.IsFunc b c g := by
      refine ⟨fun pr hpr => (ZFSet.mem_sep.mp hpr).1, fun y hy => ?_⟩
      by_cases hHit : ∃ x ∈ a, ZFSet.pair x y ∈ e
      · obtain ⟨x, hx, hxy⟩ := hHit
        obtain ⟨z, hxz, _⟩ := hfFunc.2 x hx
        have hzc := (ZFSet.pair_mem_prod.mp (hfFunc.1 hxz)).2
        refine ⟨z, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hy, hzc⟩,
          y, z, rfl, hy, hzc, Or.inl ⟨x, hx, hxy, hxz⟩⟩, fun z' hz' => ?_⟩
        obtain ⟨_, _, _, hp, _, _, ⟨x', hx', hx'y, hx'z'⟩ | ⟨hNo, _⟩⟩ := ZFSet.mem_sep.mp hz'
        · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
          have hxEq := heInj.2 x' hx' x hx y hy hx'y hxy
          exact (isFunction_of_isFunc hfFunc).2 x z' z (hxEq ▸ hx'z') hxz
        · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; exact (hNo x hx hxy).elim
      · have hNo : ∀ x ∈ a, ZFSet.pair x y ∉ e := fun x hx h => hHit ⟨x, hx, h⟩
        refine ⟨∅, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hy, h0c⟩,
          y, ∅, rfl, hy, h0c, Or.inr ⟨hNo, rfl⟩⟩, fun z' hz' => ?_⟩
        obtain ⟨_, _, _, hp, _, _, ⟨x', hx', hx'y, _⟩ | ⟨_, rfl⟩⟩ := ZFSet.mem_sep.mp hz'
        · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; exact (hNo x' hx' hx'y).elim
        · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; rfl
    have hgFbc : g ∈ TransitiveModel.funsIn M b c :=
      (TransitiveModel.mem_funsIn hb hc).mpr ⟨hgM, hgFunc⟩
    refine ⟨g, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hf, hgFbc⟩, f, g, rfl, hf, hgFbc,
      fun x hx y hy hxy z hz hxz => ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hy, hz⟩,
        y, z, rfl, hy, hz, Or.inl ⟨x, hx, hxy, hxz⟩⟩,
      fun y hy hNo => ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hy, h0c⟩,
        y, ∅, rfl, hy, h0c, Or.inr ⟨hNo, rfl⟩⟩⟩, fun g' hg' => ?_⟩
    obtain ⟨_, _, _, hp, _, hg'Fbc, h1', h2'⟩ := ZFSet.mem_sep.mp hg'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    have hg'Func := ((TransitiveModel.mem_funsIn hb hc).mp hg'Fbc).2
    ext pr; constructor
    · intro hpr
      obtain ⟨y, hy, z, _, rfl⟩ := ZFSet.mem_prod.mp (hg'Func.1 hpr)
      by_cases hHit : ∃ x ∈ a, ZFSet.pair x y ∈ e
      · obtain ⟨x, hx, hxy⟩ := hHit
        obtain ⟨z₀, hxz₀, _⟩ := hfFunc.2 x hx
        have hz₀c := (ZFSet.pair_mem_prod.mp (hfFunc.1 hxz₀)).2
        rw [(isFunction_of_isFunc hg'Func).2 y z z₀ hpr (h1' x hx y hy hxy z₀ hz₀c hxz₀)]
        exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hy, hz₀c⟩,
          y, z₀, rfl, hy, hz₀c, Or.inl ⟨x, hx, hxy, hxz₀⟩⟩
      · have hNo : ∀ x ∈ a, ZFSet.pair x y ∉ e := fun x hx h => hHit ⟨x, hx, h⟩
        rw [(isFunction_of_isFunc hg'Func).2 y z ∅ hpr (h2' y hy hNo)]
        exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hy, h0c⟩,
          y, ∅, rfl, hy, h0c, Or.inr ⟨hNo, rfl⟩⟩
    · intro hpr
      obtain ⟨_, y, z, rfl, hy, hz, ⟨x, hx, hxy, hxz⟩ | ⟨hNo, rfl⟩⟩ := ZFSet.mem_sep.mp hpr
      · exact h1' x hx y hy hxy z hz hxz
      · exact h2' y hy hNo
  · obtain ⟨_, _, _, hp1, _, hgFbc, h1a, _⟩ := ZFSet.mem_sep.mp h1
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1
    obtain ⟨_, _, _, hp2, _, _, h2a, _⟩ := ZFSet.mem_sep.mp h2
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2
    have hf1F := ((TransitiveModel.mem_funsIn ha hc).mp hf₁).2
    have hf2F := ((TransitiveModel.mem_funsIn ha hc).mp hf₂).2
    have hgFunc := ((TransitiveModel.mem_funsIn hb hc).mp hgFbc).2
    ext pr; constructor
    · intro hpr
      obtain ⟨x, hx, z₁, hz₁, rfl⟩ := ZFSet.mem_prod.mp (hf1F.1 hpr)
      obtain ⟨z₂, hxz₂, _⟩ := hf2F.2 x hx
      have hz₂ := (ZFSet.pair_mem_prod.mp (hf2F.1 hxz₂)).2
      obtain ⟨y, hxy, _⟩ := heInj.1.2 x hx
      have hyb := (ZFSet.pair_mem_prod.mp (heInj.1.1 hxy)).2
      rw [(isFunction_of_isFunc hgFunc).2 y z₁ z₂ (h1a x hx y hyb hxy z₁ hz₁ hpr)
        (h2a x hx y hyb hxy z₂ hz₂ hxz₂)]; exact hxz₂
    · intro hpr
      obtain ⟨x, hx, z₂, hz₂, rfl⟩ := ZFSet.mem_prod.mp (hf2F.1 hpr)
      obtain ⟨z₁, hxz₁, _⟩ := hf1F.2 x hx
      have hz₁ := (ZFSet.pair_mem_prod.mp (hf1F.1 hxz₁)).2
      obtain ⟨y, hxy, _⟩ := heInj.1.2 x hx
      have hyb := (ZFSet.pair_mem_prod.mp (heInj.1.1 hxy)).2
      rw [(isFunction_of_isFunc hgFunc).2 y z₂ z₁ (h2a x hx y hyb hxy z₂ hz₂ hpr)
        (h1a x hx y hyb hxy z₁ hz₁ hxz₁)]; exact hxz₁

/-- Under `GCHIn M`, `fsNicePreorders M` injects into `ω₂^M`. -/
theorem hasInjectionIn_fsNicePreorders_aleph2_of_gch (hGCH : GCHIn M) :
    HasInjectionIn M (fsNicePreorders M) (aleph2In M) := by
  have hω1M : aleph1In M ∈ M := aleph1In_mem
  have hω2M : aleph2In M ∈ M := aleph2In_mem
  have hP11M := TransitiveModel.prod_mem hω1M hω1M
  have hDomM := fsDomain_mem (M := M) hω2M
  have hCntM := cntSubsetsIn_mem hDomM
  have hCntInj : HasInjectionIn M (cntSubsetsIn M (fsDomain M (aleph2In M))) (aleph2In M) :=
    hasInjectionIn_cntSubsets_aleph2_of_gch hGCH hDomM (empty_mem_fsDomain hω2M)
      hasInjectionIn_fsDomain_aleph2
  have h0ω2 : (∅ : ZFSet.{u}) ∈ aleph2In M := omega_subset_alephNatIn 2 (zfNat_mem_omega 0)
  have h1 := hasInjectionIn_funsIn_of_codomain hP11M hCntM hω2M hCntInj
  have h2 := hasInjectionIn_funsIn_of_domain_inj hP11M hω1M hω2M h0ω2
    (hasInjectionIn_card_prod_self hω1M isCardinalIn_aleph1In (omega_subset_alephNatIn 1))
  exact hasInjectionIn_trans fsNicePreorders_mem (TransitiveModel.funsIn_mem hP11M hω2M) hω2M h1
    (hasInjectionIn_trans (TransitiveModel.funsIn_mem hP11M hω2M)
      (TransitiveModel.funsIn_mem hω1M hω2M) hω2M h2
      (hasInjectionIn_funsIn_aleph1_aleph2_of_gch hGCH))

open TransitiveModel in
/-- The name with the empty values is a nice name. -/
theorem FSBook.empty_nice : ZFSet.prod (ZFSet.prod (aleph1In M) (aleph1In M)) {∅} ∈
    fsNicePreorders M := by
  have h1 := prod_mem (aleph1In_mem (M := M)) aleph1In_mem
  have hP2 : fsDomain M (aleph2In M) ∈ M := fsDomain_mem aleph2In_mem
  have h0 := empty_mem M
  refine (mem_funsIn h1 (cntSubsetsIn_mem hP2)).mpr
    ⟨prod_mem h1 (singleton_mem h0), fun z hz ↦ ?_, fun z hz ↦ ?_⟩
  · obtain ⟨x, hx, A, hA, rfl⟩ := ZFSet.mem_prod.mp hz
    rw [ZFSet.mem_singleton.mp hA]
    exact ZFSet.pair_mem_prod.mpr ⟨hx, (mem_cntSubsetsIn hP2).mpr ⟨h0,
      ZFSet.empty_subset _, isCountableIn_empty⟩⟩
  · exact ⟨∅, ZFSet.pair_mem_prod.mpr ⟨hz, ZFSet.mem_singleton.mpr rfl⟩,
      fun A hA ↦ ZFSet.mem_singleton.mp (ZFSet.pair_mem_prod.mp hA).2⟩

/-- If `M` has at most `ℵ₂` nice preorders, then there is a bookkeeping function
`book : ω₂^M → fsNicePreorders M` in `M` hitting every `F ∈ fsNicePreorders M` at arbitrarily large
stages below `ω₂^M`. -/
theorem exists_fsBookkeeping (h : HasInjectionIn M (fsNicePreorders M) (aleph2In M)) :
    ∃ book ∈ M, ZFSet.IsFunc (aleph2In M) (fsNicePreorders M) book ∧
      ∀ F ∈ fsNicePreorders M, ∀ α₀ ∈ aleph2In M,
        ∃ α ∈ aleph2In M, α₀ ∈ α ∧ apply book α = F :=
  exists_cofinal_listing fsNicePreorders_mem FSBook.empty_nice h

/-- Under `GCHIn M`, there exists a bookkeeping function `book : ω₂^M → fsNicePreorders M` in `M`
hitting every `F ∈ fsNicePreorders M` at arbitrarily large stages below `ω₂^M`. -/
theorem exists_fsBookkeeping_of_gch (hGCH : GCHIn M) :
    ∃ book ∈ M, ZFSet.IsFunc (aleph2In M) (fsNicePreorders M) book ∧
      ∀ F ∈ fsNicePreorders M, ∀ α₀ ∈ aleph2In M,
        ∃ α ∈ aleph2In M, α₀ ∈ α ∧ apply book α = F :=
  exists_fsBookkeeping (hasInjectionIn_fsNicePreorders_aleph2_of_gch hGCH)

/-! ### The iteration -/

/-- `F` is forced by `∅` to name a preorder on `ω₁^M` with top `∅` over `(fsDomain M α, leα)`. -/
def FSIsPreorder (M : Set ZFSet.{u}) [TransitiveModel M] (α leα F : ZFSet.{u}) : Prop :=
  (∀ ξ ∈ aleph1In M, FSNameMem (fsDomain M α) leα F ∅ ξ ξ) ∧
  (∀ ξ ∈ aleph1In M, FSNameMem (fsDomain M α) leα F ∅ ξ ∅) ∧
  (∀ p ∈ fsDomain M α, ∀ ξ ∈ aleph1In M, ∀ η ∈ aleph1In M, ∀ ζ ∈ aleph1In M,
    FSNameMem (fsDomain M α) leα F p ξ η →
    FSNameMem (fsDomain M α) leα F p η ζ →
    FSNameMem (fsDomain M α) leα F p ξ ζ)

/-- `F` is forced by `∅` to name a ccc preorder on `ω₁^M` over `(fsDomain M α, leα)`:
no condition `p ∈ Pα` and nice name `g ∈ fsCntFuns M` force an unbounded antichain in `ω₁^M`. -/
def FSIsCCC (M : Set ZFSet.{u}) [TransitiveModel M] (α leα F : ZFSet.{u}) : Prop :=
  ∀ g ∈ fsCntFuns M, ∀ p ∈ fsDomain M α,
    ¬ ((∀ γ ∈ aleph1In M, ∀ q ∈ fsDomain M α, ZFSet.pair q p ∈ leα →
          ∃ r ∈ fsDomain M α, ZFSet.pair r q ∈ leα ∧
            ∃ ξ ∈ aleph1In M, γ ∈ ξ ∧ FSInA (fsDomain M α) leα g r ξ) ∧
       (∀ ξ ∈ aleph1In M, ∀ η ∈ aleph1In M, ξ ≠ η →
          ∀ q ∈ fsDomain M α, ZFSet.pair q p ∈ leα →
            FSInA (fsDomain M α) leα g q ξ → FSInA (fsDomain M α) leα g q η →
            ∀ r ∈ fsDomain M α, ZFSet.pair r q ∈ leα → ∀ ζ ∈ aleph1In M,
              ¬ (FSNameMem (fsDomain M α) leα F r ζ ξ ∧
                 FSNameMem (fsDomain M α) leα F r ζ η)))

/-- Combined stage validity predicate: `F` is forced to be a ccc preorder on `ω₁^M` with top `∅`. -/
def FSStageGood (M : Set ZFSet.{u}) [TransitiveModel M] (α leα F : ZFSet.{u}) : Prop :=
  FSIsPreorder M α leα F ∧ FSIsCCC M α leα F

/-- The iterations with finite supports of length `ω₂` in which the iterands are ccc preorders on
`ω₁`. -/
def fsFrame (M : Set ZFSet.{u}) [TransitiveModel M] : Frame M :=
  .cccPreorders aleph2In_mem isOrdinal_aleph2In

/-- Raw `PureDelta0` form of `FSNameMem` using `dom` membership for `Pα = { p ∈ P₂ | dom p ⊆ α }`:
env `0=α, 1=leα, 2=F, 3=p, 4=ξ, 5=η, 6=P₂`. -/
theorem pureDelta0_fsNameMem :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∀ q ∈ ρ 6, dom q ⊆ ρ 0 → ZFSet.pair q (ρ 3) ∈ ρ 1 →
        ∃ r ∈ ρ 6, dom r ⊆ ρ 0 ∧ ZFSet.pair r q ∈ ρ 1 ∧
          ∃ S ∈ ran (ρ 2), ZFSet.pair (ZFSet.pair (ρ 4) (ρ 5)) S ∈ ρ 2 ∧
            ∃ t ∈ S, t ∈ ρ 6 ∧ dom t ⊆ ρ 0 ∧ ZFSet.pair r t ∈ ρ 1) := by
  have hDomSub (a b : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => dom (ρ a) ⊆ ρ b) :=
    PureDelta0.ball_dom a (PureDelta0.mem 0 (b + 1))
  have hPairMem (a b v f : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ZFSet.pair (ZFSet.pair (ρ a) (ρ b)) (ρ v) ∈ ρ f) :=
    (PureDelta0.bex_pair_mem f ((PureDelta0.isPair (a + 2) (b + 2) 1).and
      (PureDelta0.eq 0 (v + 2)))).of_iff fun ρ =>
        ⟨fun ⟨q, w, hqw, hq, hw⟩ => by
          simp only [envCons_zero, envCons_succ] at hq hw; rw [hq, hw] at hqw; exact hqw,
         fun h => ⟨ZFSet.pair (ρ a) (ρ b), ρ v, h, rfl, rfl⟩⟩
  exact PureDelta0.ball 6 ((hDomSub 0 1).imp ((PureDelta0.pair_mem 0 4 2).imp
    (PureDelta0.bex 7 ((hDomSub 0 2).and ((PureDelta0.pair_mem 0 1 3).and
      (PureDelta0.bex_ran 4 ((hPairMem 7 8 0 5).and
        (PureDelta0.bex 0 ((PureDelta0.mem 0 10).and ((hDomSub 0 4).and
          (PureDelta0.pair_mem 2 0 5)))))))))))

/-- Raw `PureDelta0` form of `FSInA`:
env `0=α, 1=leα, 2=g, 3=p, 4=ξ, 5=P₂`. -/
theorem pureDelta0_fsInA :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∀ q ∈ ρ 5, dom q ⊆ ρ 0 → ZFSet.pair q (ρ 3) ∈ ρ 1 →
        ∃ r ∈ ρ 5, dom r ⊆ ρ 0 ∧ ZFSet.pair r q ∈ ρ 1 ∧
          ∃ S ∈ ran (ρ 2), ZFSet.pair (ρ 4) S ∈ ρ 2 ∧
            ∃ t ∈ S, t ∈ ρ 5 ∧ dom t ⊆ ρ 0 ∧ ZFSet.pair r t ∈ ρ 1) := by
  have hDomSub (a b : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => dom (ρ a) ⊆ ρ b) :=
    PureDelta0.ball_dom a (PureDelta0.mem 0 (b + 1))
  exact PureDelta0.ball 5 ((hDomSub 0 1).imp ((PureDelta0.pair_mem 0 4 2).imp
    (PureDelta0.bex 6 ((hDomSub 0 2).and ((PureDelta0.pair_mem 0 1 3).and
      (PureDelta0.bex_ran 4 ((PureDelta0.pair_mem 7 0 5).and
        (PureDelta0.bex 0 ((PureDelta0.mem 0 9).and ((hDomSub 0 4).and
          (PureDelta0.pair_mem 2 0 5)))))))))))

/-- Raw `PureDelta0` form of `FSStageGood`:
env `0=α, 1=leα, 2=F, 3=ω₁, 4=P₂, 5=CntFuns, 6=∅`. -/
theorem pureDelta0_fsStageGood :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ((∀ ξ ∈ ρ 3, ∀ q ∈ ρ 4, dom q ⊆ ρ 0 → ZFSet.pair q (ρ 6) ∈ ρ 1 →
          ∃ r ∈ ρ 4, dom r ⊆ ρ 0 ∧ ZFSet.pair r q ∈ ρ 1 ∧
            ∃ S ∈ ran (ρ 2), ZFSet.pair (ZFSet.pair ξ ξ) S ∈ ρ 2 ∧
              ∃ t ∈ S, t ∈ ρ 4 ∧ dom t ⊆ ρ 0 ∧ ZFSet.pair r t ∈ ρ 1) ∧
       (∀ ξ ∈ ρ 3, ∀ q ∈ ρ 4, dom q ⊆ ρ 0 → ZFSet.pair q (ρ 6) ∈ ρ 1 →
          ∃ r ∈ ρ 4, dom r ⊆ ρ 0 ∧ ZFSet.pair r q ∈ ρ 1 ∧
            ∃ S ∈ ran (ρ 2), ZFSet.pair (ZFSet.pair ξ (ρ 6)) S ∈ ρ 2 ∧
              ∃ t ∈ S, t ∈ ρ 4 ∧ dom t ⊆ ρ 0 ∧ ZFSet.pair r t ∈ ρ 1) ∧
       (∀ p ∈ ρ 4, dom p ⊆ ρ 0 → ∀ ξ ∈ ρ 3, ∀ η ∈ ρ 3, ∀ ζ ∈ ρ 3,
          (∀ q ∈ ρ 4, dom q ⊆ ρ 0 → ZFSet.pair q p ∈ ρ 1 →
            ∃ r ∈ ρ 4, dom r ⊆ ρ 0 ∧ ZFSet.pair r q ∈ ρ 1 ∧
              ∃ S ∈ ran (ρ 2), ZFSet.pair (ZFSet.pair ξ η) S ∈ ρ 2 ∧
                ∃ t ∈ S, t ∈ ρ 4 ∧ dom t ⊆ ρ 0 ∧ ZFSet.pair r t ∈ ρ 1) →
          (∀ q ∈ ρ 4, dom q ⊆ ρ 0 → ZFSet.pair q p ∈ ρ 1 →
            ∃ r ∈ ρ 4, dom r ⊆ ρ 0 ∧ ZFSet.pair r q ∈ ρ 1 ∧
              ∃ S ∈ ran (ρ 2), ZFSet.pair (ZFSet.pair η ζ) S ∈ ρ 2 ∧
                ∃ t ∈ S, t ∈ ρ 4 ∧ dom t ⊆ ρ 0 ∧ ZFSet.pair r t ∈ ρ 1) →
          (∀ q ∈ ρ 4, dom q ⊆ ρ 0 → ZFSet.pair q p ∈ ρ 1 →
            ∃ r ∈ ρ 4, dom r ⊆ ρ 0 ∧ ZFSet.pair r q ∈ ρ 1 ∧
              ∃ S ∈ ran (ρ 2), ZFSet.pair (ZFSet.pair ξ ζ) S ∈ ρ 2 ∧
                ∃ t ∈ S, t ∈ ρ 4 ∧ dom t ⊆ ρ 0 ∧ ZFSet.pair r t ∈ ρ 1))) ∧
      (∀ g ∈ ρ 5, ∀ p ∈ ρ 4, dom p ⊆ ρ 0 →
        ¬ ((∀ γ ∈ ρ 3, ∀ q ∈ ρ 4, dom q ⊆ ρ 0 → ZFSet.pair q p ∈ ρ 1 →
              ∃ r ∈ ρ 4, dom r ⊆ ρ 0 ∧ ZFSet.pair r q ∈ ρ 1 ∧
                ∃ ξ ∈ ρ 3, γ ∈ ξ ∧
                  ∀ q' ∈ ρ 4, dom q' ⊆ ρ 0 → ZFSet.pair q' r ∈ ρ 1 →
                    ∃ r' ∈ ρ 4, dom r' ⊆ ρ 0 ∧ ZFSet.pair r' q' ∈ ρ 1 ∧
                      ∃ S ∈ ran g, ZFSet.pair ξ S ∈ g ∧
                        ∃ t ∈ S, t ∈ ρ 4 ∧ dom t ⊆ ρ 0 ∧ ZFSet.pair r' t ∈ ρ 1) ∧
           (∀ ξ ∈ ρ 3, ∀ η ∈ ρ 3, ξ ≠ η →
              ∀ q ∈ ρ 4, dom q ⊆ ρ 0 → ZFSet.pair q p ∈ ρ 1 →
                (∀ q' ∈ ρ 4, dom q' ⊆ ρ 0 → ZFSet.pair q' q ∈ ρ 1 →
                  ∃ r' ∈ ρ 4, dom r' ⊆ ρ 0 ∧ ZFSet.pair r' q' ∈ ρ 1 ∧
                    ∃ S ∈ ran g, ZFSet.pair ξ S ∈ g ∧
                      ∃ t ∈ S, t ∈ ρ 4 ∧ dom t ⊆ ρ 0 ∧ ZFSet.pair r' t ∈ ρ 1) →
                (∀ q' ∈ ρ 4, dom q' ⊆ ρ 0 → ZFSet.pair q' q ∈ ρ 1 →
                  ∃ r' ∈ ρ 4, dom r' ⊆ ρ 0 ∧ ZFSet.pair r' q' ∈ ρ 1 ∧
                    ∃ S ∈ ran g, ZFSet.pair η S ∈ g ∧
                      ∃ t ∈ S, t ∈ ρ 4 ∧ dom t ⊆ ρ 0 ∧ ZFSet.pair r' t ∈ ρ 1) →
                ∀ r ∈ ρ 4, dom r ⊆ ρ 0 → ZFSet.pair r q ∈ ρ 1 → ∀ ζ ∈ ρ 3,
                  ¬ ((∀ q' ∈ ρ 4, dom q' ⊆ ρ 0 → ZFSet.pair q' r ∈ ρ 1 →
                        ∃ r' ∈ ρ 4, dom r' ⊆ ρ 0 ∧ ZFSet.pair r' q' ∈ ρ 1 ∧
                          ∃ S ∈ ran (ρ 2), ZFSet.pair (ZFSet.pair ζ ξ) S ∈ ρ 2 ∧
                            ∃ t ∈ S, t ∈ ρ 4 ∧ dom t ⊆ ρ 0 ∧ ZFSet.pair r' t ∈ ρ 1) ∧
                     (∀ q' ∈ ρ 4, dom q' ⊆ ρ 0 → ZFSet.pair q' r ∈ ρ 1 →
                        ∃ r' ∈ ρ 4, dom r' ⊆ ρ 0 ∧ ZFSet.pair r' q' ∈ ρ 1 ∧
                          ∃ S ∈ ran (ρ 2), ZFSet.pair (ZFSet.pair ζ η) S ∈ ρ 2 ∧
                            ∃ t ∈ S, t ∈ ρ 4 ∧ dom t ⊆ ρ 0 ∧ ZFSet.pair r' t ∈ ρ 1)))))) := by
  have hDomSub (a b : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => dom (ρ a) ⊆ ρ b) :=
    PureDelta0.ball_dom a (PureDelta0.mem 0 (b + 1))
  let mRefl : ℕ → ℕ | 0 => 1 | 1 => 2 | 2 => 3 | 3 => 7 | 4 => 0 | 5 => 0 | _ => 5
  let mTop : ℕ → ℕ | 0 => 1 | 1 => 2 | 2 => 3 | 3 => 7 | 4 => 0 | 5 => 7 | _ => 5
  let mTr1 : ℕ → ℕ | 0 => 4 | 1 => 5 | 2 => 6 | 3 => 3 | 4 => 2 | 5 => 1 | _ => 8
  let mTr2 : ℕ → ℕ | 0 => 4 | 1 => 5 | 2 => 6 | 3 => 3 | 4 => 1 | 5 => 0 | _ => 8
  let mTr3 : ℕ → ℕ | 0 => 4 | 1 => 5 | 2 => 6 | 3 => 3 | 4 => 2 | 5 => 0 | _ => 8
  have hPre :=
    (PureDelta0.ball 3 (pureDelta0_fsNameMem.reindex mRefl)).and
    ((PureDelta0.ball 3 (pureDelta0_fsNameMem.reindex mTop)).and
     (PureDelta0.ball 4 ((hDomSub 0 1).imp (PureDelta0.ball 4 (PureDelta0.ball 5 (PureDelta0.ball 6
       ((pureDelta0_fsNameMem.reindex mTr1).imp
        ((pureDelta0_fsNameMem.reindex mTr2).imp (pureDelta0_fsNameMem.reindex mTr3)))))))))
  let inAUnb : ℕ → ℕ | 0 => 6 | 1 => 7 | 2 => 5 | 3 => 1 | 4 => 0 | _ => 10
  have hUnb := PureDelta0.ball 5 (PureDelta0.ball 7 ((hDomSub 0 4).imp
    ((PureDelta0.pair_mem 0 2 5).imp (PureDelta0.bex 8 ((hDomSub 0 5).and
      ((PureDelta0.pair_mem 0 1 6).and (PureDelta0.bex 8 ((PureDelta0.mem 3 0).and
        (pureDelta0_fsInA.reindex inAUnb)))))))))
  let inA1 : ℕ → ℕ | 0 => 5 | 1 => 6 | 2 => 4 | 3 => 0 | 4 => 2 | _ => 9
  let inA2 : ℕ → ℕ | 0 => 5 | 1 => 6 | 2 => 4 | 3 => 0 | 4 => 1 | _ => 9
  let mC1 : ℕ → ℕ | 0 => 7 | 1 => 8 | 2 => 9 | 3 => 1 | 4 => 0 | 5 => 4 | _ => 11
  let mC2 : ℕ → ℕ | 0 => 7 | 1 => 8 | 2 => 9 | 3 => 1 | 4 => 0 | 5 => 3 | _ => 11
  have hAnti := PureDelta0.ball 5 (PureDelta0.ball 6 ((PureDelta0.eq 1 0).not.imp
    (PureDelta0.ball 8 ((hDomSub 0 5).imp ((PureDelta0.pair_mem 0 3 6).imp
      ((pureDelta0_fsInA.reindex inA1).imp ((pureDelta0_fsInA.reindex inA2).imp
        (PureDelta0.ball 9 ((hDomSub 0 6).imp ((PureDelta0.pair_mem 0 1 7).imp
          (PureDelta0.ball 9 (((pureDelta0_fsNameMem.reindex mC1).and
            (pureDelta0_fsNameMem.reindex mC2)).not))))))))))))
  have hCCC := PureDelta0.ball 5 (PureDelta0.ball 5 ((hDomSub 0 2).imp (hUnb.and hAnti).not))
  exact hPre.and hCCC

/-- Equivalence between the raw `PureDelta0` predicate and `FSStageGood` for `α ⊆ ω₂^M` and
`F ∈ fsNicePreorders M`. -/
theorem fsStageGood_iff_raw {α leα F : ZFSet.{u}} (hαM : α ∈ M) (hαSub : α ⊆ aleph2In M)
    (hFN : F ∈ fsNicePreorders M) :
    FSStageGood M α leα F ↔
      ((∀ ξ ∈ aleph1In M, ∀ q ∈ fsDomain M (aleph2In M), dom q ⊆ α → ZFSet.pair q ∅ ∈ leα →
          ∃ r ∈ fsDomain M (aleph2In M), dom r ⊆ α ∧ ZFSet.pair r q ∈ leα ∧
            ∃ S ∈ ran F, ZFSet.pair (ZFSet.pair ξ ξ) S ∈ F ∧
              ∃ t ∈ S, t ∈ fsDomain M (aleph2In M) ∧ dom t ⊆ α ∧ ZFSet.pair r t ∈ leα) ∧
       (∀ ξ ∈ aleph1In M, ∀ q ∈ fsDomain M (aleph2In M), dom q ⊆ α → ZFSet.pair q ∅ ∈ leα →
          ∃ r ∈ fsDomain M (aleph2In M), dom r ⊆ α ∧ ZFSet.pair r q ∈ leα ∧
            ∃ S ∈ ran F, ZFSet.pair (ZFSet.pair ξ ∅) S ∈ F ∧
              ∃ t ∈ S, t ∈ fsDomain M (aleph2In M) ∧ dom t ⊆ α ∧ ZFSet.pair r t ∈ leα) ∧
       (∀ p ∈ fsDomain M (aleph2In M), dom p ⊆ α →
          ∀ ξ ∈ aleph1In M, ∀ η ∈ aleph1In M, ∀ ζ ∈ aleph1In M,
          (∀ q ∈ fsDomain M (aleph2In M), dom q ⊆ α → ZFSet.pair q p ∈ leα →
            ∃ r ∈ fsDomain M (aleph2In M), dom r ⊆ α ∧ ZFSet.pair r q ∈ leα ∧
              ∃ S ∈ ran F, ZFSet.pair (ZFSet.pair ξ η) S ∈ F ∧
                ∃ t ∈ S, t ∈ fsDomain M (aleph2In M) ∧ dom t ⊆ α ∧ ZFSet.pair r t ∈ leα) →
          (∀ q ∈ fsDomain M (aleph2In M), dom q ⊆ α → ZFSet.pair q p ∈ leα →
            ∃ r ∈ fsDomain M (aleph2In M), dom r ⊆ α ∧ ZFSet.pair r q ∈ leα ∧
              ∃ S ∈ ran F, ZFSet.pair (ZFSet.pair η ζ) S ∈ F ∧
                ∃ t ∈ S, t ∈ fsDomain M (aleph2In M) ∧ dom t ⊆ α ∧ ZFSet.pair r t ∈ leα) →
          (∀ q ∈ fsDomain M (aleph2In M), dom q ⊆ α → ZFSet.pair q p ∈ leα →
            ∃ r ∈ fsDomain M (aleph2In M), dom r ⊆ α ∧ ZFSet.pair r q ∈ leα ∧
              ∃ S ∈ ran F, ZFSet.pair (ZFSet.pair ξ ζ) S ∈ F ∧
                ∃ t ∈ S, t ∈ fsDomain M (aleph2In M) ∧ dom t ⊆ α ∧ ZFSet.pair r t ∈ leα))) ∧
      (∀ g ∈ fsCntFuns M, ∀ p ∈ fsDomain M (aleph2In M), dom p ⊆ α →
        ¬ ((∀ γ ∈ aleph1In M, ∀ q ∈ fsDomain M (aleph2In M), dom q ⊆ α → ZFSet.pair q p ∈ leα →
              ∃ r ∈ fsDomain M (aleph2In M), dom r ⊆ α ∧ ZFSet.pair r q ∈ leα ∧
                ∃ ξ ∈ aleph1In M, γ ∈ ξ ∧
                  ∀ q' ∈ fsDomain M (aleph2In M), dom q' ⊆ α → ZFSet.pair q' r ∈ leα →
                    ∃ r' ∈ fsDomain M (aleph2In M), dom r' ⊆ α ∧ ZFSet.pair r' q' ∈ leα ∧
                      ∃ S ∈ ran g, ZFSet.pair ξ S ∈ g ∧
                        ∃ t ∈ S, t ∈ fsDomain M (aleph2In M) ∧ dom t ⊆ α ∧ ZFSet.pair r' t ∈ leα) ∧
           (∀ ξ ∈ aleph1In M, ∀ η ∈ aleph1In M, ξ ≠ η →
              ∀ q ∈ fsDomain M (aleph2In M), dom q ⊆ α → ZFSet.pair q p ∈ leα →
                (∀ q' ∈ fsDomain M (aleph2In M), dom q' ⊆ α → ZFSet.pair q' q ∈ leα →
                  ∃ r' ∈ fsDomain M (aleph2In M), dom r' ⊆ α ∧ ZFSet.pair r' q' ∈ leα ∧
                    ∃ S ∈ ran g, ZFSet.pair ξ S ∈ g ∧
                      ∃ t ∈ S, t ∈ fsDomain M (aleph2In M) ∧ dom t ⊆ α ∧ ZFSet.pair r' t ∈ leα) →
                (∀ q' ∈ fsDomain M (aleph2In M), dom q' ⊆ α → ZFSet.pair q' q ∈ leα →
                  ∃ r' ∈ fsDomain M (aleph2In M), dom r' ⊆ α ∧ ZFSet.pair r' q' ∈ leα ∧
                    ∃ S ∈ ran g, ZFSet.pair η S ∈ g ∧
                      ∃ t ∈ S, t ∈ fsDomain M (aleph2In M) ∧ dom t ⊆ α ∧ ZFSet.pair r' t ∈ leα) →
                ∀ r ∈ fsDomain M (aleph2In M), dom r ⊆ α → ZFSet.pair r q ∈ leα → ∀ ζ ∈ aleph1In M,
                  ¬ ((∀ q' ∈ fsDomain M (aleph2In M), dom q' ⊆ α → ZFSet.pair q' r ∈ leα →
                        ∃ r' ∈ fsDomain M (aleph2In M), dom r' ⊆ α ∧ ZFSet.pair r' q' ∈ leα ∧
                          ∃ S ∈ ran F, ZFSet.pair (ZFSet.pair ζ ξ) S ∈ F ∧
                            ∃ t ∈ S, t ∈ fsDomain M (aleph2In M) ∧ dom t ⊆ α ∧
                              ZFSet.pair r' t ∈ leα) ∧
                     (∀ q' ∈ fsDomain M (aleph2In M), dom q' ⊆ α → ZFSet.pair q' r ∈ leα →
                        ∃ r' ∈ fsDomain M (aleph2In M), dom r' ⊆ α ∧ ZFSet.pair r' q' ∈ leα ∧
                          ∃ S ∈ ran F, ZFSet.pair (ZFSet.pair ζ η) S ∈ F ∧
                            ∃ t ∈ S, t ∈ fsDomain M (aleph2In M) ∧ dom t ⊆ α ∧
                              ZFSet.pair r' t ∈ leα))))) := by
  have hω1M : aleph1In M ∈ M := aleph1In_mem
  have hω2M : aleph2In M ∈ M := aleph2In_mem
  have hDomIff : ∀ p, p ∈ fsDomain M α ↔ p ∈ fsDomain M (aleph2In M) ∧ dom p ⊆ α :=
    fun p => mem_fsDomain_iff_dom_subset hαM hω2M hαSub
  have hFFunc := ((TransitiveModel.mem_funsIn (TransitiveModel.prod_mem hω1M hω1M)
    (cntSubsetsIn_mem (fsDomain_mem hω2M))).mp hFN).2
  have hMemIff : ∀ p ξ η, ξ ∈ aleph1In M → η ∈ aleph1In M →
      (FSNameMem (fsDomain M α) leα F p ξ η ↔
        ∀ q ∈ fsDomain M (aleph2In M), dom q ⊆ α → ZFSet.pair q p ∈ leα →
          ∃ r ∈ fsDomain M (aleph2In M), dom r ⊆ α ∧ ZFSet.pair r q ∈ leα ∧
            ∃ S ∈ ran F, ZFSet.pair (ZFSet.pair ξ η) S ∈ F ∧
              ∃ t ∈ S, t ∈ fsDomain M (aleph2In M) ∧ dom t ⊆ α ∧ ZFSet.pair r t ∈ leα) := by
    intro p ξ η hξ hη
    have hFapp := pair_apply_mem (isFunction_of_isFunc hFFunc)
      ((dom_eq_of_isFunc hFFunc).symm ▸ ZFSet.pair_mem_prod.mpr ⟨hξ, hη⟩)
    simp only [FSNameMem, hDomIff, and_imp]
    refine forall_congr' fun q => imp_congr_right fun _ => imp_congr_right fun _ =>
      imp_congr_right fun _ => exists_congr fun r =>
      ⟨fun ⟨⟨hrP, hrD⟩, hrq, t, ht, ⟨htP, htD⟩, hrt⟩ =>
        ⟨hrP, hrD, hrq, apply F (ZFSet.pair ξ η), mem_ran.mpr ⟨_, hFapp⟩, hFapp,
          t, ht, htP, htD, hrt⟩,
       fun ⟨hrP, hrD, hrq, S, _, hFS, t, ht, htP, htD, hrt⟩ =>
        ⟨⟨hrP, hrD⟩, hrq, t, ((isFunction_of_isFunc hFFunc).2 _ S _ hFS hFapp) ▸ ht,
          ⟨htP, htD⟩, hrt⟩⟩
  have hInAIff : ∀ g ∈ fsCntFuns M, ∀ p ξ, ξ ∈ aleph1In M →
      (FSInA (fsDomain M α) leα g p ξ ↔
        ∀ q ∈ fsDomain M (aleph2In M), dom q ⊆ α → ZFSet.pair q p ∈ leα →
          ∃ r ∈ fsDomain M (aleph2In M), dom r ⊆ α ∧ ZFSet.pair r q ∈ leα ∧
            ∃ S ∈ ran g, ZFSet.pair ξ S ∈ g ∧
              ∃ t ∈ S, t ∈ fsDomain M (aleph2In M) ∧ dom t ⊆ α ∧ ZFSet.pair r t ∈ leα) := by
    intro g hg p ξ hξ
    have hgFunc :=
      ((TransitiveModel.mem_funsIn hω1M (cntSubsetsIn_mem (fsDomain_mem hω2M))).mp hg).2
    have hgapp := pair_apply_mem (isFunction_of_isFunc hgFunc) ((dom_eq_of_isFunc hgFunc).symm ▸ hξ)
    simp only [FSInA, hDomIff, and_imp]
    refine forall_congr' fun q => imp_congr_right fun _ => imp_congr_right fun _ =>
      imp_congr_right fun _ => exists_congr fun r =>
      ⟨fun ⟨⟨hrP, hrD⟩, hrq, t, ht, ⟨htP, htD⟩, hrt⟩ =>
        ⟨hrP, hrD, hrq, apply g ξ, mem_ran.mpr ⟨_, hgapp⟩, hgapp, t, ht, htP, htD, hrt⟩,
       fun ⟨hrP, hrD, hrq, S, _, hgS, t, ht, htP, htD, hrt⟩ =>
        ⟨⟨hrP, hrD⟩, hrq, t, ((isFunction_of_isFunc hgFunc).2 _ S _ hgS hgapp) ▸ ht,
          ⟨htP, htD⟩, hrt⟩⟩
  have h01 : (∅ : ZFSet.{u}) ∈ aleph1In M := omega_subset_alephNatIn 1 (zfNat_mem_omega 0)
  unfold FSStageGood FSIsPreorder FSIsCCC
  refine and_congr (and_congr (forall_congr' fun ξ => imp_congr_right fun hξ => hMemIff ∅ ξ ξ hξ hξ)
    (and_congr (forall_congr' fun ξ => imp_congr_right fun hξ => hMemIff ∅ ξ ∅ hξ h01)
      (forall_congr' fun p => by
        rw [hDomIff, and_imp]
        exact imp_congr_right fun _ => imp_congr_right fun _ =>
          forall_congr' fun ξ => imp_congr_right fun hξ =>
          forall_congr' fun η => imp_congr_right fun hη =>
          forall_congr' fun ζ => imp_congr_right fun hζ =>
          imp_congr (hMemIff p ξ η hξ hη)
            (imp_congr (hMemIff p η ζ hη hζ) (hMemIff p ξ ζ hξ hζ))))) ?_
  refine forall_congr' fun g => imp_congr_right fun hg => forall_congr' fun p => by
    rw [hDomIff, and_imp]
    refine imp_congr_right fun _ => imp_congr_right fun _ => not_congr (and_congr ?_ ?_)
    · refine forall_congr' fun γ => imp_congr_right fun _ => forall_congr' fun q => by
        rw [hDomIff, and_imp]
        refine imp_congr_right fun _ => imp_congr_right fun _ => imp_congr_right fun _ =>
          exists_congr fun r => by
          simp only [hDomIff, and_assoc]
          exact and_congr_right fun _ => and_congr_right fun _ => and_congr_right fun _ =>
            exists_congr fun ξ => and_congr_right fun hξ => and_congr_right fun _ =>
            hInAIff g hg r ξ hξ
    · refine forall_congr' fun ξ => imp_congr_right fun hξ =>
        forall_congr' fun η => imp_congr_right fun hη => imp_congr_right fun _ =>
        forall_congr' fun q => by
        rw [hDomIff, and_imp]
        refine imp_congr_right fun _ => imp_congr_right fun _ => imp_congr_right fun _ =>
          imp_congr (hInAIff g hg q ξ hξ) (imp_congr (hInAIff g hg q η hη)
            (forall_congr' fun r => by
              rw [hDomIff, and_imp]
              exact imp_congr_right fun _ => imp_congr_right fun _ => imp_congr_right fun _ =>
                forall_congr' fun ζ => imp_congr_right fun hζ =>
                not_congr (and_congr (hMemIff r ζ ξ hζ hξ) (hMemIff r ζ η hζ hη))))

/-- Step function for defining `fsIterLe book α` by `wfRec` on `α ∈ insert ω₂^M ω₂^M`. -/
def fsIterStep (M : Set ZFSet.{u}) [TransitiveModel M] (book α r : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun pr => ∃ p q, pr = ZFSet.pair p q ∧ p ∈ fsDomain M α ∧ q ∈ fsDomain M α ∧
      dom q ⊆ dom p ∧ ∀ β ∈ dom q,
        FSStageGood M β (apply r β) (apply book β) →
        FSNameMem (fsDomain M β) (apply r β) (apply book β)
          (restrict p β) (apply p β) (apply q β))
    (ZFSet.prod (fsDomain M (aleph2In M)) (fsDomain M (aleph2In M)))

/-- The preorder relation `≤_α` of stage `α ≤ ω₂^M` of the finite-support iteration. -/
def fsIterLe (M : Set ZFSet.{u}) [TransitiveModel M] (book α : ZFSet.{u}) : ZFSet.{u} :=
  wfRec (fsIterStep M book) α

/-- Raw `PureDelta0` predicate for `fsIterStep` over `P₂ × P₂` with env
`0=pr, 1=α, 2=r, 3=ω₁, 4=P₂, 5=CntFuns, 6=book, 7=∅`. -/
theorem pureDelta0_fsIterStep :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ p q, ρ 0 = ZFSet.pair p q ∧ dom p ⊆ ρ 1 ∧ dom q ⊆ ρ 1 ∧
        (∀ β ∈ dom q, β ∈ dom p) ∧
        ∀ β ∈ dom q, ∀ leβ ∈ ran (ρ 2), ZFSet.pair β leβ ∈ ρ 2 →
          ∀ Fβ ∈ ran (ρ 6), ZFSet.pair β Fβ ∈ ρ 6 →
            ∀ p' ∈ ρ 4,
              ((∀ z ∈ p', z ∈ p ∧ ∃ γ ∈ β, ∃ ξ ∈ ρ 3, z = ZFSet.pair γ ξ) ∧
               (∀ z ∈ p, (∃ γ ∈ β, ∃ ξ ∈ ρ 3, z = ZFSet.pair γ ξ) → z ∈ p')) →
              (((∀ ξ ∈ ρ 3, ∀ q₀ ∈ ρ 4, dom q₀ ⊆ β → ZFSet.pair q₀ (ρ 7) ∈ leβ →
                  ∃ r₀ ∈ ρ 4, dom r₀ ⊆ β ∧ ZFSet.pair r₀ q₀ ∈ leβ ∧
                    ∃ S ∈ ran Fβ, ZFSet.pair (ZFSet.pair ξ ξ) S ∈ Fβ ∧
                      ∃ t ∈ S, t ∈ ρ 4 ∧ dom t ⊆ β ∧ ZFSet.pair r₀ t ∈ leβ) ∧
                (∀ ξ ∈ ρ 3, ∀ q₀ ∈ ρ 4, dom q₀ ⊆ β → ZFSet.pair q₀ (ρ 7) ∈ leβ →
                  ∃ r₀ ∈ ρ 4, dom r₀ ⊆ β ∧ ZFSet.pair r₀ q₀ ∈ leβ ∧
                    ∃ S ∈ ran Fβ, ZFSet.pair (ZFSet.pair ξ (ρ 7)) S ∈ Fβ ∧
                      ∃ t ∈ S, t ∈ ρ 4 ∧ dom t ⊆ β ∧ ZFSet.pair r₀ t ∈ leβ) ∧
                (∀ p₀ ∈ ρ 4, dom p₀ ⊆ β → ∀ ξ ∈ ρ 3, ∀ η ∈ ρ 3, ∀ ζ ∈ ρ 3,
                  (∀ q₀ ∈ ρ 4, dom q₀ ⊆ β → ZFSet.pair q₀ p₀ ∈ leβ →
                    ∃ r₀ ∈ ρ 4, dom r₀ ⊆ β ∧ ZFSet.pair r₀ q₀ ∈ leβ ∧
                      ∃ S ∈ ran Fβ, ZFSet.pair (ZFSet.pair ξ η) S ∈ Fβ ∧
                        ∃ t ∈ S, t ∈ ρ 4 ∧ dom t ⊆ β ∧ ZFSet.pair r₀ t ∈ leβ) →
                  (∀ q₀ ∈ ρ 4, dom q₀ ⊆ β → ZFSet.pair q₀ p₀ ∈ leβ →
                    ∃ r₀ ∈ ρ 4, dom r₀ ⊆ β ∧ ZFSet.pair r₀ q₀ ∈ leβ ∧
                      ∃ S ∈ ran Fβ, ZFSet.pair (ZFSet.pair η ζ) S ∈ Fβ ∧
                        ∃ t ∈ S, t ∈ ρ 4 ∧ dom t ⊆ β ∧ ZFSet.pair r₀ t ∈ leβ) →
                  (∀ q₀ ∈ ρ 4, dom q₀ ⊆ β → ZFSet.pair q₀ p₀ ∈ leβ →
                    ∃ r₀ ∈ ρ 4, dom r₀ ⊆ β ∧ ZFSet.pair r₀ q₀ ∈ leβ ∧
                      ∃ S ∈ ran Fβ, ZFSet.pair (ZFSet.pair ξ ζ) S ∈ Fβ ∧
                        ∃ t ∈ S, t ∈ ρ 4 ∧ dom t ⊆ β ∧ ZFSet.pair r₀ t ∈ leβ))) ∧
               (∀ g ∈ ρ 5, ∀ p₀ ∈ ρ 4, dom p₀ ⊆ β →
                 ¬ ((∀ γ ∈ ρ 3, ∀ q₀ ∈ ρ 4, dom q₀ ⊆ β → ZFSet.pair q₀ p₀ ∈ leβ →
                       ∃ r₀ ∈ ρ 4, dom r₀ ⊆ β ∧ ZFSet.pair r₀ q₀ ∈ leβ ∧
                         ∃ ξ ∈ ρ 3, γ ∈ ξ ∧
                           ∀ q' ∈ ρ 4, dom q' ⊆ β → ZFSet.pair q' r₀ ∈ leβ →
                             ∃ r' ∈ ρ 4, dom r' ⊆ β ∧ ZFSet.pair r' q' ∈ leβ ∧
                               ∃ S ∈ ran g, ZFSet.pair ξ S ∈ g ∧
                                 ∃ t ∈ S, t ∈ ρ 4 ∧ dom t ⊆ β ∧ ZFSet.pair r' t ∈ leβ) ∧
                    (∀ ξ ∈ ρ 3, ∀ η ∈ ρ 3, ξ ≠ η →
                       ∀ q₀ ∈ ρ 4, dom q₀ ⊆ β → ZFSet.pair q₀ p₀ ∈ leβ →
                         (∀ q' ∈ ρ 4, dom q' ⊆ β → ZFSet.pair q' q₀ ∈ leβ →
                           ∃ r' ∈ ρ 4, dom r' ⊆ β ∧ ZFSet.pair r' q' ∈ leβ ∧
                             ∃ S ∈ ran g, ZFSet.pair ξ S ∈ g ∧
                               ∃ t ∈ S, t ∈ ρ 4 ∧ dom t ⊆ β ∧ ZFSet.pair r' t ∈ leβ) →
                         (∀ q' ∈ ρ 4, dom q' ⊆ β → ZFSet.pair q' q₀ ∈ leβ →
                           ∃ r' ∈ ρ 4, dom r' ⊆ β ∧ ZFSet.pair r' q' ∈ leβ ∧
                             ∃ S ∈ ran g, ZFSet.pair η S ∈ g ∧
                               ∃ t ∈ S, t ∈ ρ 4 ∧ dom t ⊆ β ∧ ZFSet.pair r' t ∈ leβ) →
                         ∀ r₀ ∈ ρ 4, dom r₀ ⊆ β → ZFSet.pair r₀ q₀ ∈ leβ → ∀ ζ ∈ ρ 3,
                           ¬ ((∀ q' ∈ ρ 4, dom q' ⊆ β → ZFSet.pair q' r₀ ∈ leβ →
                                 ∃ r' ∈ ρ 4, dom r' ⊆ β ∧ ZFSet.pair r' q' ∈ leβ ∧
                                   ∃ S ∈ ran Fβ, ZFSet.pair (ZFSet.pair ζ ξ) S ∈ Fβ ∧
                                     ∃ t ∈ S, t ∈ ρ 4 ∧ dom t ⊆ β ∧ ZFSet.pair r' t ∈ leβ) ∧
                              (∀ q' ∈ ρ 4, dom q' ⊆ β → ZFSet.pair q' r₀ ∈ leβ →
                                 ∃ r' ∈ ρ 4, dom r' ⊆ β ∧ ZFSet.pair r' q' ∈ leβ ∧
                                   ∃ S ∈ ran Fβ, ZFSet.pair (ZFSet.pair ζ η) S ∈ Fβ ∧
                                     ∃ t ∈ S, t ∈ ρ 4 ∧ dom t ⊆ β ∧ ZFSet.pair r' t ∈ leβ)))))) →
              ∀ ξp ∈ ρ 3, ZFSet.pair β ξp ∈ p → ∀ ξq ∈ ρ 3, ZFSet.pair β ξq ∈ q →
                ∀ q₀ ∈ ρ 4, dom q₀ ⊆ β → ZFSet.pair q₀ p' ∈ leβ →
                  ∃ r₀ ∈ ρ 4, dom r₀ ⊆ β ∧ ZFSet.pair r₀ q₀ ∈ leβ ∧
                    ∃ S ∈ ran Fβ, ZFSet.pair (ZFSet.pair ξp ξq) S ∈ Fβ ∧
                      ∃ t ∈ S, t ∈ ρ 4 ∧ dom t ⊆ β ∧ ZFSet.pair r₀ t ∈ leβ) := by
  have hDomSub (a b : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => dom (ρ a) ⊆ ρ b) :=
    PureDelta0.ball_dom a (PureDelta0.mem 0 (b + 1))
  let shGood' : ℕ → ℕ | 0 => 3 | 1 => 2 | 2 => 1 | 3 => 9 | 4 => 10 | 5 => 11 | _ => 13
  let shMem' : ℕ → ℕ | 0 => 5 | 1 => 4 | 2 => 3 | 3 => 2 | 4 => 1 | 5 => 0 | _ => 12
  have hRestrP : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      (∀ z ∈ ρ 0, z ∈ ρ 5 ∧ ∃ γ ∈ ρ 3, ∃ ξ ∈ ρ 9, z = ZFSet.pair γ ξ) ∧
      (∀ z ∈ ρ 5, (∃ γ ∈ ρ 3, ∃ ξ ∈ ρ 9, z = ZFSet.pair γ ξ) → z ∈ ρ 0)) :=
    (PureDelta0.ball 0 ((PureDelta0.mem 0 6).and
      (PureDelta0.bex 4 (PureDelta0.bex 11 (PureDelta0.isPair 1 0 2))))).and
    (PureDelta0.ball 5 ((PureDelta0.bex 4 (PureDelta0.bex 11 (PureDelta0.isPair 1 0 2))).imp
      (PureDelta0.mem 0 1)))
  exact PureDelta0.bex_pair 0 ((hDomSub 1 3).and ((hDomSub 0 3).and
    ((PureDelta0.ball_dom 0 (PureDelta0.mem_dom 0 2)).and
     (PureDelta0.ball_dom 0 (PureDelta0.ball_ran 5 ((PureDelta0.pair_mem 1 0 6).imp
       (PureDelta0.ball_ran 10 ((PureDelta0.pair_mem 2 0 11).imp
         (PureDelta0.ball 9 (hRestrP.imp ((pureDelta0_fsStageGood.reindex shGood').imp
           (PureDelta0.ball 9 ((PureDelta0.pair_mem 4 0 6).imp
             (PureDelta0.ball 10 ((PureDelta0.pair_mem 5 0 6).imp
               (pureDelta0_fsNameMem.reindex shMem'))))))))))))))))

theorem restrict_mem_fsDomain {α β p : ZFSet.{u}} (hαM : α ∈ M) (hβM : β ∈ M)
    (_hβSub : β ⊆ α) (hp : p ∈ fsDomain M α) : restrict p β ∈ fsDomain M β :=
  (fsFrame M).restrict_mem_conds hαM hβM _hβSub hp

theorem restrict_eq_self_of_mem_fsDomain {α p : ZFSet.{u}} (hαM : α ∈ M) (hp : p ∈ fsDomain M α) :
    restrict p α = p :=
  (fsFrame M).restrict_eq_self hαM hp

/-- `wfRecGraph (fsIterStep M book) (insert ω₂^M ω₂^M) ∈ M` for `book` in `M`. -/
theorem fsIterLe_graph_mem {book : ZFSet.{u}} (hBookM : book ∈ M)
    (_hBookFunc : ZFSet.IsFunc (aleph2In M) (fsNicePreorders M) book) :
    wfRecGraph (fsIterStep M book) (insert (aleph2In M) (aleph2In M)) ∈ M :=
  (fsFrame M).le_graph_mem hBookM

/-- `fsIterLe M book α ∈ M` for every stage `α ≤ ω₂^M`. -/
theorem fsIterLe_mem {book α : ZFSet.{u}} (hBookM : book ∈ M)
    (_hBookFunc : ZFSet.IsFunc (aleph2In M) (fsNicePreorders M) book)
    (hα : α ∈ insert (aleph2In M) (aleph2In M)) :
    fsIterLe M book α ∈ M :=
  (fsFrame M).le_mem hBookM hα

/-- Unfolding characterization of `pair p q ∈ fsIterLe M book α`. -/
theorem mem_fsIterLe_iff {book α p q : ZFSet.{u}}
    (hαSub : α ⊆ aleph2In M) (hαM : α ∈ M) :
    ZFSet.pair p q ∈ fsIterLe M book α ↔
      p ∈ fsDomain M α ∧ q ∈ fsDomain M α ∧ dom q ⊆ dom p ∧
      ∀ β ∈ dom q,
        FSStageGood M β (fsIterLe M book β) (apply book β) →
        FSNameMem (fsDomain M β) (fsIterLe M book β) (apply book β)
          (restrict p β) (apply p β) (apply q β) :=
  (fsFrame M).mem_le_iff hαSub hαM

/-- Reflexivity and transitivity of `fsIterLe M book α` and restriction monotonicity, proved
simultaneously by transfinite induction on `α ∈ insert ω₂^M ω₂^M`. -/
theorem fsIterLe_preorder_and_restrict {book : ZFSet.{u}} :
    ∀ α ∈ insert (aleph2In M) (aleph2In M),
      (∀ p ∈ fsDomain M α, ZFSet.pair p p ∈ fsIterLe M book α) ∧
      (∀ p q r, ZFSet.pair p q ∈ fsIterLe M book α → ZFSet.pair q r ∈ fsIterLe M book α →
        ZFSet.pair p r ∈ fsIterLe M book α) ∧
      (∀ β ∈ α, ∀ p q, ZFSet.pair p q ∈ fsIterLe M book α →
        ZFSet.pair (restrict p β) (restrict q β) ∈ fsIterLe M book β) :=
  (fsFrame M).le_preorder_and_restrict

/-- Stage `α ≤ ω₂^M` of the finite-support iteration as a `ForcingPoset M`. -/
def fsIterPoset (M : Set ZFSet.{u}) [TransitiveModel M] (book : ZFSet.{u}) (hBookM : book ∈ M)
    (hBookFunc : ZFSet.IsFunc (aleph2In M) (fsNicePreorders M) book)
    (α : ZFSet.{u}) (hα : α ∈ insert (aleph2In M) (aleph2In M)) : ForcingPoset M where
  __ := (fsFrame M).poset book hBookM hBookFunc α hα
  P := fsDomain M α
  le := fsIterLe M book α

theorem fsIter_le_restrict {book α β p q : ZFSet.{u}}
    (hα : α ∈ insert (aleph2In M) (aleph2In M)) (hβ : β ∈ insert (aleph2In M) (aleph2In M))
    (hβSubα : β ⊆ α) (hpq : ZFSet.pair p q ∈ fsIterLe M book α) :
    ZFSet.pair (restrict p β) (restrict q β) ∈ fsIterLe M book β :=
  (fsFrame M).iter_le_restrict hα hβ hβSubα hpq

theorem fsIter_le_iff_of_mem {book α β p q : ZFSet.{u}}
    (hα : α ∈ insert (aleph2In M) (aleph2In M)) (hβ : β ∈ insert (aleph2In M) (aleph2In M))
    (hβSubα : β ⊆ α) (hp : p ∈ fsDomain M β) (hq : q ∈ fsDomain M β) :
    ZFSet.pair p q ∈ fsIterLe M book α ↔ ZFSet.pair p q ∈ fsIterLe M book β :=
  (fsFrame M).iter_le_iff_of_mem hα hβ hβSubα hp hq

/-- Amalgamation / complete-embedding lemma: if `p ∈ P_α`, `q ∈ P_β` (`β ⊆ α`), and
`q ≤_β restrict p β`, then `r := q ∪ (p \ restrict p β) ∈ P_α` satisfies `restrict r β = q`,
`r ≤_α q`, and `r ≤_α p`. -/
theorem fsIter_compat_of_le_restrict {book α β p q : ZFSet.{u}}
    (hα : α ∈ insert (aleph2In M) (aleph2In M)) (hβ : β ∈ insert (aleph2In M) (aleph2In M))
    (hβSubα : β ⊆ α) (hp : p ∈ fsDomain M α) (hq : q ∈ fsDomain M β)
    (hqle : ZFSet.pair q (restrict p β) ∈ fsIterLe M book β) :
    let r := q ∪ (p \ restrict p β)
    r ∈ fsDomain M α ∧ restrict r β = q ∧
      ZFSet.pair r q ∈ fsIterLe M book α ∧ ZFSet.pair r p ∈ fsIterLe M book α :=
  (fsFrame M).iter_compat_of_le_restrict hα hβ hβSubα hp hq hqle

/-- Restricting an `M`-generic filter `G` on `P_α` to `P_β` (`β ⊆ α`) yields an `M`-generic filter
`G ∩ P_β` on `P_β`. -/
theorem fsIter_generic_restrict {book α β : ZFSet.{u}} (hBookM : book ∈ M)
    (hBookFunc : ZFSet.IsFunc (aleph2In M) (fsNicePreorders M) book)
    (hα : α ∈ insert (aleph2In M) (aleph2In M)) (hβ : β ∈ insert (aleph2In M) (aleph2In M))
    (hβSubα : β ⊆ α) {G : Set ZFSet.{u}}
    (hG : IsGeneric (fsIterPoset M book hBookM hBookFunc α hα) G) :
    IsGeneric (fsIterPoset M book hBookM hBookFunc β hβ)
      { p | p ∈ G ∧ p ∈ fsDomain M β } :=
  (fsFrame M).iter_generic_restrict hBookM hBookFunc hα hβ hβSubα hG

/-- Every `M`-generic filter `K` on `P_β` (`β ⊆ α`) extends to an `M`-generic filter `K'` on `P_α`
containing any given `p₀ ∈ P_α` with `restrict p₀ β ∈ K`, such that `K' ∩ P_β = K`. -/
theorem fsIter_generic_extend (M : CTM.{u}) {book α β p₀ : ZFSet.{u}}
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
    (hα : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier))
    (hβ : β ∈ insert (aleph2In M.carrier) (aleph2In M.carrier))
    (hβSubα : β ⊆ α) {K : Set ZFSet.{u}}
    (hK : IsGeneric (fsIterPoset M.carrier book hBookM hBookFunc β hβ) K)
    (hp₀ : p₀ ∈ fsDomain M.carrier α) (hp₀K : restrict p₀ β ∈ K) :
    ∃ K' : Set ZFSet.{u},
      IsGeneric (fsIterPoset M.carrier book hBookM hBookFunc α hα) K' ∧
      p₀ ∈ K' ∧ { p | p ∈ K' ∧ p ∈ fsDomain M.carrier β } = K :=
  Frame.iter_generic_extend M (fsFrame M.carrier) hBookM hBookFunc hα hβ hβSubα hK hp₀ hp₀K

/-! ### The iterands -/

/-- Evaluation of a nice binary relation name `F ∈ fsNicePreorders M` by a generic set `GSet`. -/
def fsEvalRel (M : Set ZFSet.{u}) [TransitiveModel M] (F GSet : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun z => ∃ t ∈ apply F z, t ∈ GSet) (ZFSet.prod (aleph1In M) (aleph1In M))

/-- Evaluation of a nice subset name `g ∈ fsCntFuns M` by a generic set `GSet`. -/
def fsEvalSet (M : Set ZFSet.{u}) [TransitiveModel M] (g GSet : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun ξ => ∃ t ∈ apply g ξ, t ∈ GSet) (aleph1In M)

theorem mem_fsEvalRel {F GSet ξ η : ZFSet.{u}} :
    ZFSet.pair ξ η ∈ fsEvalRel M F GSet ↔
      ξ ∈ aleph1In M ∧ η ∈ aleph1In M ∧ ∃ t ∈ apply F (ZFSet.pair ξ η), t ∈ GSet :=
  (fsFrame M).mem_eval

theorem mem_fsEvalSet {g GSet ξ : ZFSet.{u}} :
    ξ ∈ fsEvalSet M g GSet ↔ ξ ∈ aleph1In M ∧ ∃ t ∈ apply g ξ, t ∈ GSet :=
  mem_nameValue

/-- `fsEvalRel M F GSet` belongs to any transitive extension `N ⊇ M` containing `GSet`. -/
theorem fsEvalRel_mem_ext {N : Set ZFSet.{u}} [TransitiveModel N]
    (hSub : M ⊆ N) {F GSet : ZFSet.{u}} (hFN : F ∈ fsNicePreorders M) (hGM : GSet ∈ N) :
    fsEvalRel M F GSet ∈ N :=
  (fsFrame M).eval_mem_ext hSub hFN hGM

/-- `fsEvalSet M g GSet` belongs to any transitive extension `N ⊇ M` containing `GSet`. -/
theorem fsEvalSet_mem_ext {N : Set ZFSet.{u}} [TransitiveModel N]
    (hSub : M ⊆ N) {g GSet : ZFSet.{u}} (hg : g ∈ fsCntFuns M) (hGM : GSet ∈ N) :
    fsEvalSet M g GSet ∈ N :=
  nameValue_mem (hSub aleph1In_mem) (hSub (TransitiveModel.trans fsCntFuns_mem hg)) hGM

/-- Semantic characterization of `FSNameMem` over a CTM `M` at stage `α ≤ ω₂^M`. -/
theorem fsNameMem_iff_forall_generic (M : CTM.{u}) {book α F p ξ η : ZFSet.{u}}
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
    (hα : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier))
    (hFN : F ∈ fsNicePreorders M.carrier) (hp : p ∈ fsDomain M.carrier α)
    (hξ : ξ ∈ aleph1In M.carrier) (hη : η ∈ aleph1In M.carrier) :
    FSNameMem (fsDomain M.carrier α) (fsIterLe M.carrier book α) F p ξ η ↔
      ∀ K : Set ZFSet.{u}, IsGeneric (fsIterPoset M.carrier book hBookM hBookFunc α hα) K →
        p ∈ K →
        ZFSet.pair ξ η ∈ fsEvalRel M.carrier F
          (genericSet (fsIterPoset M.carrier book hBookM hBookFunc α hα) K) :=
  (fsFrame M.carrier).nameMem_iff_forall_generic hBookM hBookFunc hα hFN hp hξ hη

/-- Semantic characterization of `FSInA` over a CTM `M` at stage `α ≤ ω₂^M`. -/
theorem fsInA_iff_forall_generic (M : CTM.{u}) {book α g p ξ : ZFSet.{u}}
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
    (hα : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier))
    (hg : g ∈ fsCntFuns M.carrier) (hp : p ∈ fsDomain M.carrier α)
    (hξ : ξ ∈ aleph1In M.carrier) :
    FSInA (fsDomain M.carrier α) (fsIterLe M.carrier book α) g p ξ ↔
      ∀ K : Set ZFSet.{u}, IsGeneric (fsIterPoset M.carrier book hBookM hBookFunc α hα) K →
        p ∈ K →
        ξ ∈ fsEvalSet M.carrier g
          (genericSet (fsIterPoset M.carrier book hBookM hBookFunc α hα) K) := by
  have hiff := fsInA_iff (P := fsIterPoset M.carrier book hBookM hBookFunc α hα)
    (TransitiveModel.trans fsCntFuns_mem hg) hp (TransitiveModel.trans aleph1In_mem hξ)
  refine hiff.trans (forall_congr' fun K ↦ forall₂_congr fun hK _ ↦ ?_)
  rw [mem_fsEvalSet]
  exact ⟨fun ⟨t, ht, h⟩ ↦ ⟨hξ, t, ht, (mem_genericSet hK.subset).mpr h⟩,
    fun ⟨_, t, ht, h⟩ ↦ ⟨t, ht, (mem_genericSet hK.subset).mp h⟩⟩

/-- When `FSIsPreorder` holds for `F` at stage `α`, evaluating `F` by any `M`-generic filter `K`
on `P_α` produces a `ForcingPoset (M.extend P_α hK).carrier` on `(ω₁^M, fsEvalRel, ∅)`. -/
def fsStagePoset (M : CTM.{u}) {book α F : ZFSet.{u}} (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
    (hα : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier))
    (hFN : F ∈ fsNicePreorders M.carrier)
    (hPre : FSIsPreorder M.carrier α (fsIterLe M.carrier book α) F)
    {K : Set ZFSet.{u}} (hK : IsGeneric (fsIterPoset M.carrier book hBookM hBookFunc α hα) K) :
    ForcingPoset (M.extend (fsIterPoset M.carrier book hBookM hBookFunc α hα) hK).carrier :=
  namedPoset (P := fsIterPoset M.carrier book hBookM hBookFunc α hα) aleph1In_mem
    (fsFrame M.carrier).zero (TransitiveModel.trans fsNicePreorders_mem hFN) hPre hK

/-- Characterization of `FSIsPreorder`: holds iff every generic evaluation `fsEvalRel F K` is a
preorder on `ω₁^M` with top element `∅`. -/
theorem fsIter_isPreorder_iff (M : CTM.{u}) {book α F : ZFSet.{u}} (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
    (hα : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier))
    (hFN : F ∈ fsNicePreorders M.carrier) :
    FSIsPreorder M.carrier α (fsIterLe M.carrier book α) F ↔
      ∀ K : Set ZFSet.{u}, IsGeneric (fsIterPoset M.carrier book hBookM hBookFunc α hα) K →
        let R := fsEvalRel M.carrier F
          (genericSet (fsIterPoset M.carrier book hBookM hBookFunc α hα) K)
        (∀ ξ ∈ aleph1In M.carrier, ZFSet.pair ξ ξ ∈ R) ∧
        (∀ ξ ∈ aleph1In M.carrier, ZFSet.pair ξ ∅ ∈ R) ∧
        (∀ ξ η ζ, ZFSet.pair ξ η ∈ R → ZFSet.pair η ζ ∈ R → ZFSet.pair ξ ζ ∈ R) :=
  (fsFrame M.carrier).iter_isPreorder_iff hBookM hBookFunc hα hFN

/-- **Solovay–Tennenbaum CCC Preservation Theorem:** Every stage `α ≤ ω₂^M` of the finite-support
ccc iteration `fsIterPoset` has the countable chain condition in `M`. -/
theorem fsIter_hasCCC (M : CTM.{u}) {book : ZFSet.{u}} (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book) :
    ∀ (α : ZFSet.{u}) (hα : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier)),
      HasCCC M.carrier (fsIterPoset M.carrier book hBookM hBookFunc α hα) :=
  Frame.cccPreorders_hasCCC hBookM aleph2In_mem isOrdinal_aleph2In hBookFunc

/-- Semantic characterization of `FSIsCCC` at a ccc stage `α ≤ ω₂^M` where `FSIsPreorder` holds:
`FSIsCCC` holds iff every generic evaluation `fsStagePoset` has the ccc in `M[K]`. -/
theorem fsIter_isCCC_iff (M : CTM.{u}) {book α F : ZFSet.{u}} (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
    (hα : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier))
    (hFN : F ∈ fsNicePreorders M.carrier)
    (hPre : FSIsPreorder M.carrier α (fsIterLe M.carrier book α) F)
    (hCCC : HasCCC M.carrier (fsIterPoset M.carrier book hBookM hBookFunc α hα)) :
    FSIsCCC M.carrier α (fsIterLe M.carrier book α) F ↔
      ∀ (K : Set ZFSet.{u})
        (hK : IsGeneric (fsIterPoset M.carrier book hBookM hBookFunc α hα) K),
        HasCCC (M.extend (fsIterPoset M.carrier book hBookM hBookFunc α hα) hK).carrier
          (fsStagePoset M hBookM hBookFunc hα hFN hPre hK) :=
  have key := Frame.cccPreorders_good_iff hBookM aleph2In_mem isOrdinal_aleph2In hBookFunc hα hCCC
    hFN
  ⟨fun h ↦ (key.mp ⟨hPre, h⟩).2, fun h ↦ (key.mpr ⟨hPre, h⟩).2⟩

/-- The extension of a condition `u` of the stage `β` by a last coordinate `ζ`. It is below a
condition `p` if `u` is below the restriction of `p` and forces that `ζ` is below the last
coordinate of `p`. -/
theorem fsIter_insert_spec {book β u ζ : ZFSet.{u}} (hβ : β ∈ aleph2In M) (hu : u ∈ fsDomain M β)
    (hζ : ζ ∈ aleph1In M) :
    let w := insert (ZFSet.pair β ζ) u
    w ∈ fsDomain M (insert β β) ∧ restrict w β = u ∧ ∀ p ∈ fsDomain M (insert β β),
      ZFSet.pair u (restrict p β) ∈ fsIterLe M book β →
      (FSStageGood M β (fsIterLe M book β) (apply book β) → β ∈ dom p →
        FSNameMem (fsDomain M β) (fsIterLe M book β) (apply book β) u ζ (apply p β)) →
      ZFSet.pair w p ∈ fsIterLe M book (insert β β) :=
  (fsFrame M).insert_spec hβ hu hζ

end TopologyByExample.Forcing
