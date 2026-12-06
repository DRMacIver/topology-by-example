/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Examples.CohenCardinals

/-!
# Finite-Support CCC Iteration of Length `ω₂`

This file constructs the Solovay–Tennenbaum finite-support ccc iteration `⟨P_α | α ≤ ω₂^M⟩`
using the fixed-domain technique (Kunen, Chapter VIII, §6): every iterand is a forced ccc
preorder on the fixed ground-model domain `ω₁^M` with top element `∅`, so the underlying set of
conditions at every stage `α ≤ ω₂^M` is simply `finPartialFunsIn M α (aleph1In M)` (no forcing
names inside conditions).

* **Section 1 — Fixed-Domain Iteration Space & Bookkeeping under `GCH`:**
  - `fsDomain M α := finPartialFunsIn M α (aleph1In M)`
  - `cntSubsetsIn M P`, `fsCntFuns M`, `fsNicePreorders M`
  - `hasInjectionIn_fsDomain_aleph2`, `hasInjectionIn_cntSubsets_aleph2_of_gch`,
    `hasInjectionIn_fsNicePreorders_aleph2_of_gch`
  - `exists_fsBookkeeping_of_gch`: a bookkeeping function `book : ω₂^M → fsNicePreorders M`
    hitting every nice preorder cofinally below `ω₂^M`.
* **Section 2 — Transfinite Construction of `fsIterPoset` (`α ≤ ω₂^M`):**
  - `FSNameMem`, `FSIsPreorder`, `FSInA`, `FSIsCCC`, `FSStageGood`
  - `fsIterLe` defined by `wfRec` via `sep_wfRec_mem_and_def`
  - `fsIterPoset book α : ForcingPoset M` for every `α ≤ ω₂^M`
  - Restriction and complete-embedding lemmas: `fsIter_le_restrict`, `fsIter_le_iff_of_mem`,
    `fsIter_compat_of_le_restrict`, `fsIter_generic_restrict`, `fsIter_generic_extend`.
* **Section 3 — Semantic Equivalence & CCC Preservation (`fsIter_hasCCC`):**
  - `fsNiceName`, `fsIter_mem_iff_forall_generic`, `fsIter_isPreorder_iff`, `fsIter_isCCC_iff`
  - `fsIter_hasCCC`: every stage `fsIterPoset book α` (`α ≤ ω₂^M`) has the ccc in `M`, proved
    by transfinite induction on `α` (using `delta_system_lemma` at limit stages).

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-! ### Section 1: Fixed-Domain Iteration Space and Bookkeeping under `GCH` -/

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

/-- The set of countable subsets of `P` in `M`. -/
def cntSubsetsIn (M : Set ZFSet.{u}) [TransitiveModel M] (P : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun A => IsCountableIn M A) (TransitiveModel.powersetIn M P)

theorem mem_cntSubsetsIn {P A : ZFSet.{u}} (hPM : P ∈ M) :
    A ∈ cntSubsetsIn M P ↔ A ∈ M ∧ A ⊆ P ∧ IsCountableIn M A := by
  unfold cntSubsetsIn
  rw [ZFSet.mem_sep, TransitiveModel.mem_powersetIn hPM]
  exact ⟨fun ⟨⟨h1, h2⟩, h3⟩ => ⟨h1, h2, h3⟩, fun ⟨h1, h2, h3⟩ => ⟨⟨h1, h2⟩, h3⟩⟩

theorem cntSubsetsIn_mem {P : ZFSet.{u}} (hPM : P ∈ M) : cntSubsetsIn M P ∈ M :=
  TransitiveModel.sep_mem_of_definable definable1_isCountableIn (TransitiveModel.powersetIn_mem hPM)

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

/-- Under `GCHIn M`, there exists a bookkeeping function `book : ω₂^M → fsNicePreorders M` in `M`
hitting every `F ∈ fsNicePreorders M` at arbitrarily large stages below `ω₂^M`. -/
theorem exists_fsBookkeeping_of_gch (hGCH : GCHIn M) :
    ∃ book ∈ M, ZFSet.IsFunc (aleph2In M) (fsNicePreorders M) book ∧
      ∀ F ∈ fsNicePreorders M, ∀ α₀ ∈ aleph2In M,
        ∃ α ∈ aleph2In M, α₀ ∈ α ∧ apply book α = F := by
  have hω1M : aleph1In M ∈ M := aleph1In_mem
  have hω2M : aleph2In M ∈ M := aleph2In_mem
  have hω2Ord : ZFSet.IsOrdinal (aleph2In M) := isOrdinal_aleph2In
  have hNiceM := fsNicePreorders_mem (M := M)
  -- `F₀` constant `∅` witnesses nonemptiness of `fsNicePreorders M`.
  let F₀ := ZFSet.prod (ZFSet.prod (aleph1In M) (aleph1In M)) {∅}
  have hF₀In : F₀ ∈ fsNicePreorders M := by
    have h0Cnt : (∅ : ZFSet.{u}) ∈ cntSubsetsIn M (fsDomain M (aleph2In M)) :=
      (mem_cntSubsetsIn (fsDomain_mem hω2M)).mpr
        ⟨TransitiveModel.empty_mem M, ZFSet.empty_subset _, isCountableIn_empty⟩
    refine (TransitiveModel.mem_funsIn (TransitiveModel.prod_mem hω1M hω1M)
      (cntSubsetsIn_mem (fsDomain_mem hω2M))).mpr
      ⟨TransitiveModel.prod_mem (TransitiveModel.prod_mem hω1M hω1M)
        (TransitiveModel.singleton_mem (TransitiveModel.empty_mem M)),
       fun p hp => by
        obtain ⟨u, hu, y, hy, rfl⟩ := ZFSet.mem_prod.mp hp
        exact ZFSet.pair_mem_prod.mpr ⟨hu, (ZFSet.mem_singleton.mp hy) ▸ h0Cnt⟩,
       fun u hu => ⟨∅, ZFSet.pair_mem_prod.mpr ⟨hu, ZFSet.mem_singleton.mpr rfl⟩,
        fun y hy => ZFSet.mem_singleton.mp (ZFSet.pair_mem_prod.mp hy).2⟩⟩
  -- Surjection `s : ω₂^M ↠ fsNicePreorders M` and surjection `π : ω₂^M ↠ ω₂^M × ω₂^M`.
  obtain ⟨s, hsM, hsFunc, hsSurj⟩ := hasSurjectionIn_of_hasInjectionIn hNiceM hω2M hF₀In
    (hasInjectionIn_fsNicePreorders_aleph2_of_gch hGCH)
  have h0ω2 : (∅ : ZFSet.{u}) ∈ aleph2In M := omega_subset_alephNatIn 2 (zfNat_mem_omega 0)
  obtain ⟨π, hπM, hπFunc, hπSurj⟩ := hasSurjectionIn_of_hasInjectionIn
    (TransitiveModel.prod_mem hω2M hω2M) hω2M (ZFSet.pair_mem_prod.mpr ⟨h0ω2, h0ω2⟩)
    (hasInjectionIn_card_prod_self hω2M isCardinalIn_aleph2In (omega_subset_alephNatIn 2))
  -- Compose `α ↦ s(fst(π(α)))`? Wait: we want `∃ α > α₀` with `book(α) = F`!
  -- Since `π : ω₂ ↠ ω₂ × ω₂` is surjective, for any `γ ∈ ω₂` with `s(γ) = F` and any `α₀ ∈ ω₂`,
  -- `{(γ, δ) | δ ∈ ω₂}` has size `ω₂` (cannot map into `insert α₀ α₀` of size `≤ ω₁`),
  -- so some `α ∈ ω₂` with `α₀ ∈ α` has `π(α) = (γ, δ)` for some `δ ∈ ω₂`!!
  let book := ZFSet.sep (fun pr => ∃ α F, pr = ZFSet.pair α F ∧ α ∈ aleph2In M ∧
      F ∈ fsNicePreorders M ∧ ∃ γ ∈ aleph2In M, ∃ δ ∈ aleph2In M,
        ZFSet.pair α (ZFSet.pair γ δ) ∈ π ∧ ZFSet.pair γ F ∈ s)
    (ZFSet.prod (aleph2In M) (fsNicePreorders M))
  have hBookM : book ∈ M := by
    have hPairMem (a b c f : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ZFSet.pair (ρ a) (ZFSet.pair (ρ b) (ρ c)) ∈ ρ f) :=
      (PureDelta0.bex_pair_mem f ((PureDelta0.eq 1 (a + 2)).and
        (PureDelta0.isPair (b + 2) (c + 2) 0))).of_iff fun ρ =>
          ⟨fun ⟨u, v, huv, hu, hv⟩ => by
            simp only [envCons_zero, envCons_succ] at hu hv; rw [hu, hv] at huv; exact huv,
           fun h => ⟨ρ a, ZFSet.pair (ρ b) (ρ c), h, rfl, rfl⟩⟩
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        -- `0=pr, 1=ω₂, 2=Nice, 3=π, 4=s`
        ∃ α F, ρ 0 = ZFSet.pair α F ∧ α ∈ ρ 1 ∧ F ∈ ρ 2 ∧
          ∃ γ ∈ ρ 1, ∃ δ ∈ ρ 1, ZFSet.pair α (ZFSet.pair γ δ) ∈ ρ 3 ∧ ZFSet.pair γ F ∈ ρ 4) :=
      PureDelta0.bex_pair 0 ((PureDelta0.mem 1 3).and ((PureDelta0.mem 0 4).and
        (PureDelta0.bex 3 (PureDelta0.bex 4 ((hPairMem 3 1 0 7).and (PureDelta0.pair_mem 1 2 8))))))
    have hD1 := hRaw.toDefinable1 (M := M) [aleph2In M, fsNicePreorders M, π, s] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem hω2M hNiceM)
  have hBookFunc : ZFSet.IsFunc (aleph2In M) (fsNicePreorders M) book := by
    refine ⟨fun pr hpr => (ZFSet.mem_sep.mp hpr).1, fun α hα => ?_⟩
    obtain ⟨q, hαq, _⟩ := hπFunc.2 α hα
    obtain ⟨γ, hγ, δ, hδ, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.pair_mem_prod.mp (hπFunc.1 hαq)).2
    obtain ⟨F, hγF, _⟩ := hsFunc.2 γ hγ
    have hFN := (ZFSet.pair_mem_prod.mp (hsFunc.1 hγF)).2
    refine ⟨F, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hα, hFN⟩,
      α, F, rfl, hα, hFN, γ, hγ, δ, hδ, hαq, hγF⟩, fun F' hF' => ?_⟩
    obtain ⟨_, _, _, hp, _, _, γ', _, δ', _, hαq', hγ'F'⟩ := ZFSet.mem_sep.mp hF'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    have hqEq := (isFunction_of_isFunc hπFunc).2 α _ _ hαq' hαq
    obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp hqEq
    exact (isFunction_of_isFunc hsFunc).2 γ' F' F hγ'F' hγF
  refine ⟨book, hBookM, hBookFunc, fun F hFN α₀ hα₀ => ?_⟩
  obtain ⟨γ, hγ, hγF⟩ := hsSurj F hFN
  -- Cannot have every `(γ, δ)` (`δ ∈ ω₂`) hit only by `α ≤ α₀`, since `|insert α₀ α₀| ≤ ω₁ < ω₂`!
  by_contra hNo; push Not at hNo
  -- Build a surjection `insert α₀ α₀ ↠ ω₂` (contradicting `isCardinalIn_aleph2In`) via `π`!
  have hα₀M := TransitiveModel.trans hω2M hα₀
  have hInsM := TransitiveModel.insert_mem hα₀M hα₀M
  let g := ZFSet.sep (fun pr => ∃ α δ, pr = ZFSet.pair α δ ∧ α ∈ insert α₀ α₀ ∧ δ ∈ aleph2In M ∧
      (ZFSet.pair α (ZFSet.pair γ δ) ∈ π ∨
       ((∀ δ' ∈ aleph2In M, ZFSet.pair α (ZFSet.pair γ δ') ∉ π) ∧ δ = ∅)))
    (ZFSet.prod (insert α₀ α₀) (aleph2In M))
  have hgM : g ∈ M := by
    have hPairMem (a b c f : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ZFSet.pair (ρ a) (ZFSet.pair (ρ b) (ρ c)) ∈ ρ f) :=
      (PureDelta0.bex_pair_mem f ((PureDelta0.eq 1 (a + 2)).and
        (PureDelta0.isPair (b + 2) (c + 2) 0))).of_iff fun ρ =>
          ⟨fun ⟨u, v, huv, hu, hv⟩ => by
            simp only [envCons_zero, envCons_succ] at hu hv; rw [hu, hv] at huv; exact huv,
           fun h => ⟨ρ a, ZFSet.pair (ρ b) (ρ c), h, rfl, rfl⟩⟩
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        -- `0=pr, 1=ins, 2=ω₂, 3=γ, 4=π`
        ∃ α δ, ρ 0 = ZFSet.pair α δ ∧ α ∈ ρ 1 ∧ δ ∈ ρ 2 ∧
          (ZFSet.pair α (ZFSet.pair (ρ 3) δ) ∈ ρ 4 ∨
           ((∀ δ' ∈ ρ 2, ZFSet.pair α (ZFSet.pair (ρ 3) δ') ∉ ρ 4) ∧ δ = ∅))) :=
      PureDelta0.bex_pair 0 ((PureDelta0.mem 1 3).and ((PureDelta0.mem 0 4).and
        ((hPairMem 1 5 0 6).or
          ((PureDelta0.ball 4 (hPairMem 2 6 0 7).not).and (PureDelta0.isEmpty 0)))))
    have hD1 := hRaw.toDefinable1 (M := M)
      [insert α₀ α₀, aleph2In M, γ, π] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl
        · exact hInsM
        · exact hω2M
        · exact TransitiveModel.trans hω2M hγ
        · exact hπM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem hInsM hω2M)
  have hgSurj : HasSurjectionIn M (insert α₀ α₀) (aleph2In M) := by
    refine ⟨g, hgM, ⟨fun pr hpr => (ZFSet.mem_sep.mp hpr).1, fun α hα => ?_⟩, fun δ hδ => ?_⟩
    · by_cases hHit : ∃ δ ∈ aleph2In M, ZFSet.pair α (ZFSet.pair γ δ) ∈ π
      · obtain ⟨δ, hδ, hαπ⟩ := hHit
        refine ⟨δ, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hα, hδ⟩,
          α, δ, rfl, hα, hδ, Or.inl hαπ⟩, fun δ' hδ' => ?_⟩
        obtain ⟨_, _, _, hp, _, _, hαπ' | ⟨hNo, _⟩⟩ := ZFSet.mem_sep.mp hδ'
        · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
          exact (ZFSet.pair_inj.mp ((isFunction_of_isFunc hπFunc).2 α _ _ hαπ' hαπ)).2
        · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; exact (hNo δ hδ hαπ).elim
      · have hNo' : ∀ δ' ∈ aleph2In M, ZFSet.pair α (ZFSet.pair γ δ') ∉ π :=
          fun δ' hδ' h => hHit ⟨δ', hδ', h⟩
        refine ⟨∅, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hα, h0ω2⟩,
          α, ∅, rfl, hα, h0ω2, Or.inr ⟨hNo', rfl⟩⟩, fun δ' hδ' => ?_⟩
        obtain ⟨_, _, _, hp, _, hδ'2, hαπ' | ⟨_, rfl⟩⟩ := ZFSet.mem_sep.mp hδ'
        · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; exact (hNo' δ' hδ'2 hαπ').elim
        · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; rfl
    · obtain ⟨α, hαω2, hαπ⟩ := hπSurj (ZFSet.pair γ δ) (ZFSet.pair_mem_prod.mpr ⟨hγ, hδ⟩)
      have hAppEq : apply book α = F := apply_eq_of_mem (isFunction_of_isFunc hBookFunc)
        (ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hαω2, hFN⟩,
          α, F, rfl, hαω2, hFN, γ, hγ, δ, hδ, hαπ, hγF⟩)
      have hαIns : α ∈ insert α₀ α₀ := by
        rcases ZFSet.IsOrdinal.mem_trichotomous (hω2Ord.mem hαω2) (hω2Ord.mem hα₀) with
          hlt | heq | hgt
        · exact ZFSet.mem_insert_of_mem _ hlt
        · exact heq ▸ ZFSet.mem_insert _ _
        · exact (hNo α hαω2 hgt hAppEq).elim
      exact ⟨α, hαIns, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hαIns, hδ⟩,
        α, δ, rfl, hαIns, hδ, Or.inl hαπ⟩⟩
  have hInsω2 : insert α₀ α₀ ∈ aleph2In M := by
    have hLim := isSuccLimit_rank_of_isCardinalIn hω2M isCardinalIn_aleph2In
      (omega_subset_alephNatIn 2)
    have hLt : α₀.rank < (aleph2In M).rank := by
      rw [← Ordinal.toZFSet_mem_toZFSet_iff, (hω2Ord.mem hα₀).toZFSet_rank_eq,
        hω2Ord.toZFSet_rank_eq]; exact hα₀
    rw [← hω2Ord.toZFSet_rank_eq, ← (hω2Ord.mem hα₀).toZFSet_rank_eq, ← toZFSet_succ]
    exact Ordinal.toZFSet_mem_toZFSet_iff.mpr (hLim.succ_lt hLt)
  exact isCardinalIn_aleph2In.2 (insert α₀ α₀) hInsω2
    (hasInjectionIn_of_hasSurjectionIn hω2M hInsM hgSurj)

/-! ### Section 2: Transfinite Construction of the Finite-Support Iteration `fsIterPoset` -/

/-- Predense membership `p ⊩ (check ξ, check η) ∈ nameOf F` relative to `(Pα, leα)`. -/
def FSNameMem (Pα leα F p ξ η : ZFSet.{u}) : Prop :=
  ∀ q ∈ Pα, ZFSet.pair q p ∈ leα →
    ∃ r ∈ Pα, ZFSet.pair r q ∈ leα ∧ ∃ t ∈ apply F (ZFSet.pair ξ η),
      t ∈ Pα ∧ ZFSet.pair r t ∈ leα

/-- `F` is forced by `∅` to name a preorder on `ω₁^M` with top `∅` over `(fsDomain M α, leα)`. -/
def FSIsPreorder (M : Set ZFSet.{u}) [TransitiveModel M] (α leα F : ZFSet.{u}) : Prop :=
  (∀ ξ ∈ aleph1In M, FSNameMem (fsDomain M α) leα F ∅ ξ ξ) ∧
  (∀ ξ ∈ aleph1In M, FSNameMem (fsDomain M α) leα F ∅ ξ ∅) ∧
  (∀ p ∈ fsDomain M α, ∀ ξ ∈ aleph1In M, ∀ η ∈ aleph1In M, ∀ ζ ∈ aleph1In M,
    FSNameMem (fsDomain M α) leα F p ξ η →
    FSNameMem (fsDomain M α) leα F p η ζ →
    FSNameMem (fsDomain M α) leα F p ξ ζ)

/-- Predense membership `p ⊩ check ξ ∈ nameOf g` for a nice name `g ∈ fsCntFuns M`. -/
def FSInA (Pα leα g p ξ : ZFSet.{u}) : Prop :=
  ∀ q ∈ Pα, ZFSet.pair q p ∈ leα →
    ∃ r ∈ Pα, ZFSet.pair r q ∈ leα ∧ ∃ t ∈ apply g ξ, t ∈ Pα ∧ ZFSet.pair r t ∈ leα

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

/-- Raw `PureDelta0` form of `FSNameMem` using `dom` membership for `Pα = { p ∈ P₂ | dom p ⊆ α }`:
env `0=α, 1=leα, 2=F, 3=p, 4=ξ, 5=η, 6=P₂`. -/
private theorem pureDelta0_fsNameMem :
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
private theorem pureDelta0_fsInA :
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
private theorem pureDelta0_fsStageGood :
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
private theorem fsStageGood_iff_raw {α leα F : ZFSet.{u}} (hαM : α ∈ M) (hαSub : α ⊆ aleph2In M)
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
private theorem pureDelta0_fsIterStep :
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
    (_hβSub : β ⊆ α) (hp : p ∈ fsDomain M α) : restrict p β ∈ fsDomain M β := by
  obtain ⟨hpM, hpSub, hpFn, hpFin⟩ := (mem_fsDomain hαM).mp hp
  have hrM : restrict p β ∈ M := restrict_mem hpM hβM
  refine (mem_fsDomain hβM).mpr ⟨hrM, fun z hz => ?_, isFunction_restrict hpFn, ?_⟩
  · obtain ⟨hzp, γ, hγβ, ξ, rfl⟩ := mem_restrict.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hγβ, (ZFSet.pair_mem_prod.mp (hpSub hzp)).2⟩
  · exact isFiniteIn_of_subset (dom_mem hrM) (dom_mem hpM)
      (fun γ hγ => (ZFSet.mem_inter.mp (dom_restrict ▸ hγ)).1) hpFin

theorem restrict_eq_self_of_mem_fsDomain {α p : ZFSet.{u}} (hαM : α ∈ M) (hp : p ∈ fsDomain M α) :
    restrict p α = p := by
  have hpSub := ((mem_fsDomain hαM).mp hp).2.1
  ext z; constructor
  · intro hz; exact (mem_restrict.mp hz).1
  · intro hz
    obtain ⟨γ, hγ, ξ, _, rfl⟩ := ZFSet.mem_prod.mp (hpSub hz)
    exact mem_restrict.mpr ⟨hz, γ, hγ, ξ, rfl⟩

theorem restrict_restrict_of_subset {p α β : ZFSet.{u}} (hsub : β ⊆ α) :
    restrict (restrict p α) β = restrict p β := by
  ext z; simp only [mem_restrict]
  constructor
  · rintro ⟨⟨hzp, _⟩, γ, hγβ, ξ, rfl⟩; exact ⟨hzp, γ, hγβ, ξ, rfl⟩
  · rintro ⟨hzp, γ, hγβ, ξ, rfl⟩; exact ⟨⟨hzp, γ, hsub hγβ, ξ, rfl⟩, γ, hγβ, ξ, rfl⟩

private theorem isFunction_wfRecGraph (G : ZFSet.{u} → ZFSet.{u} → ZFSet.{u}) (x : ZFSet.{u}) :
    IsFunction (wfRecGraph G x) :=
  ⟨fun _ hp => let ⟨y, _, hy⟩ := mem_wfRecGraph.mp hp; ⟨y, wfRec G y, hy⟩,
   fun _ _ _ h1 h2 => by
     obtain ⟨_, _, hp1⟩ := mem_wfRecGraph.mp h1; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1
     obtain ⟨_, _, hp2⟩ := mem_wfRecGraph.mp h2; obtain ⟨hEq, rfl⟩ := ZFSet.pair_inj.mp hp2
     exact congrArg (wfRec G) hEq⟩

/-- `wfRecGraph (fsIterStep M book) (insert ω₂^M ω₂^M) ∈ M` for `book` in `M`. -/
theorem fsIterLe_graph_mem {book : ZFSet.{u}} (hBookM : book ∈ M)
    (hBookFunc : ZFSet.IsFunc (aleph2In M) (fsNicePreorders M) book) :
    wfRecGraph (fsIterStep M book) (insert (aleph2In M) (aleph2In M)) ∈ M := by
  have hω1M : aleph1In M ∈ M := aleph1In_mem
  have hω2M : aleph2In M ∈ M := aleph2In_mem
  have hω2Ord : ZFSet.IsOrdinal (aleph2In M) := isOrdinal_aleph2In
  have hP2M := fsDomain_mem (M := M) hω2M
  have hCntFunsM := fsCntFuns_mem (M := M)
  let l := [aleph1In M, fsDomain M (aleph2In M), fsCntFuns M, book, ∅]
  have hl : ∀ x ∈ l, x ∈ M := fun x hx => by
    simp only [l, List.mem_cons, List.not_mem_nil, or_false] at hx
    rcases hx with rfl | rfl | rfl | rfl | rfl
    · exact hω1M
    · exact hP2M
    · exact hCntFunsM
    · exact hBookM
    · exact TransitiveModel.empty_mem M
  obtain ⟨hGM, hGDef⟩ := sep_wfRec_mem_and_def pureDelta0_fsIterStep
    (TransitiveModel.prod_mem hP2M hP2M) l hl
  let G_raw : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} := fun x r =>
    ZFSet.sep (fun z =>
      let ρ := envCons z (envCons x (envCons r (envOfList l)))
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
                      ∃ t ∈ S, t ∈ ρ 4 ∧ dom t ⊆ β ∧ ZFSet.pair r₀ t ∈ leβ)
      (ZFSet.prod (fsDomain M (aleph2In M)) (fsDomain M (aleph2In M)))
  have hGraphRawM : wfRecGraph G_raw (insert (aleph2In M) (aleph2In M)) ∈ M :=
    wfRecGraph_mem hGM hGDef (TransitiveModel.insert_mem hω2M hω2M)
  have hRecEq : ∀ α ∈ insert (aleph2In M) (aleph2In M),
      wfRec (fsIterStep M book) α = wfRec G_raw α := by
    intro α hα
    refine ZFSet.mem_wf.induction
      (C := fun γ => γ ∈ insert (aleph2In M) (aleph2In M) →
        wfRec (fsIterStep M book) γ = wfRec G_raw γ)
      α (fun α ih hα => ?_) hα
    have hαSub : α ⊆ aleph2In M := by
      rcases ZFSet.mem_insert_iff.mp hα with rfl | hα2
      · exact fun _ h => h
      · exact fun β hβ => hω2Ord.isTransitive _ hα2 hβ
    have hαM : α ∈ M := by
      rcases ZFSet.mem_insert_iff.mp hα with rfl | hα2
      · exact hω2M
      · exact TransitiveModel.trans hω2M hα2
    rw [wfRec_eq, wfRec_eq]; dsimp only [fsIterStep, G_raw]
    have hGraphEq : wfRecGraph (fsIterStep M book) α = wfRecGraph G_raw α := by
      ext pr; simp only [mem_wfRecGraph]
      exact exists_congr fun β => and_congr_right fun hβα => by
        rw [ih β hβα (ZFSet.mem_insert_of_mem _ (hαSub hβα))]
    rw [← hGraphEq]
    ext pr; simp only [ZFSet.mem_sep, envCons_zero, envCons_succ, envOfList, l,
      List.getD_cons_zero, List.getD_cons_succ]
    refine and_congr_right fun hprProd => ?_
    obtain ⟨p, hp0, q, hq0, rfl⟩ := ZFSet.mem_prod.mp hprProd
    constructor
    · rintro ⟨p', q', hpq, hpα, hqα, hdomSub, hCond⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq
      refine ⟨p, q, rfl, (mem_fsDomain_iff_dom_subset hαM hω2M hαSub).mp hpα |>.2,
        (mem_fsDomain_iff_dom_subset hαM hω2M hαSub).mp hqα |>.2,
        fun β hβ => hdomSub hβ, fun β hβq leβ _ hβle Fβ _ hβF p' hp'P2 hRestr hGoodRaw
          ξp hξp hβξp ξq hξq hβξq => ?_⟩
      have hβα : β ∈ α := ((mem_fsDomain_iff_dom_subset hαM hω2M hαSub).mp hqα).2 hβq
      have hβ2 : β ∈ aleph2In M := hαSub hβα
      have hβM : β ∈ M := TransitiveModel.trans hω2M hβ2
      have hβSub : β ⊆ aleph2In M := fun γ hγ => hω2Ord.isTransitive _ hβ2 hγ
      have hleEq : leβ = apply (wfRecGraph (fsIterStep M book) α) β :=
        (apply_eq_of_mem (isFunction_wfRecGraph _ _) hβle).symm
      have hFEq : Fβ = apply book β := (apply_eq_of_mem (isFunction_of_isFunc hBookFunc) hβF).symm
      have hFN : Fβ ∈ fsNicePreorders M := (ZFSet.pair_mem_prod.mp (hBookFunc.1 hβF)).2
      have hp'Eq : p' = restrict p β := by
        ext z; constructor
        · intro hz
          obtain ⟨hzp, γ, hγβ, ξ, _, rfl⟩ := hRestr.1 z hz
          exact mem_restrict.mpr ⟨hzp, γ, hγβ, ξ, rfl⟩
        · intro hz
          obtain ⟨hzp, γ, hγβ, ξ, rfl⟩ := mem_restrict.mp hz
          have hξ1 := (ZFSet.pair_mem_prod.mp (((mem_fsDomain hω2M).mp hp0).2.1 hzp)).2
          exact hRestr.2 _ hzp ⟨γ, hγβ, ξ, hξ1, rfl⟩
      have hGood : FSStageGood M β (apply (wfRecGraph (fsIterStep M book) α) β) (apply book β) := by
        rw [← hleEq, ← hFEq]; exact (fsStageGood_iff_raw hβM hβSub hFN).mpr hGoodRaw
      have hMem := hCond β hβq hGood
      have hξpEq : apply p β = ξp := apply_eq_of_mem ((mem_fsDomain hω2M).mp hp0).2.2.1 hβξp
      have hξqEq : apply q β = ξq := apply_eq_of_mem ((mem_fsDomain hω2M).mp hq0).2.2.1 hβξq
      rw [hξpEq, hξqEq, ← hleEq, ← hFEq, ← hp'Eq] at hMem
      have hFFunc := ((TransitiveModel.mem_funsIn (TransitiveModel.prod_mem hω1M hω1M)
        (cntSubsetsIn_mem hP2M)).mp hFN).2
      have hFapp := pair_apply_mem (isFunction_of_isFunc hFFunc)
        ((dom_eq_of_isFunc hFFunc).symm ▸ ZFSet.pair_mem_prod.mpr ⟨hξp, hξq⟩)
      intro q₀ hq₀P2 hq₀D hq₀le
      obtain ⟨r₀, hr₀β, hr₀q₀, t, htF, htβ, hr₀t⟩ :=
        hMem q₀ ((mem_fsDomain_iff_dom_subset hβM hω2M hβSub).mpr ⟨hq₀P2, hq₀D⟩) hq₀le
      obtain ⟨hr₀P2, hr₀D⟩ := (mem_fsDomain_iff_dom_subset hβM hω2M hβSub).mp hr₀β
      obtain ⟨htP2, htD⟩ := (mem_fsDomain_iff_dom_subset hβM hω2M hβSub).mp htβ
      exact ⟨r₀, hr₀P2, hr₀D, hr₀q₀, apply Fβ (ZFSet.pair ξp ξq), mem_ran.mpr ⟨_, hFapp⟩, hFapp,
        t, htF, htP2, htD, hr₀t⟩
    · rintro ⟨p', q', hpq, hdp, hdq, hdomSub, hCond⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq
      refine ⟨p, q, rfl, (mem_fsDomain_iff_dom_subset hαM hω2M hαSub).mpr ⟨hp0, hdp⟩,
        (mem_fsDomain_iff_dom_subset hαM hω2M hαSub).mpr ⟨hq0, hdq⟩,
        fun β hβ => hdomSub β hβ, fun β hβq hGood => ?_⟩
      have hβα : β ∈ α := hdq hβq
      have hβ2 : β ∈ aleph2In M := hαSub hβα
      have hβM : β ∈ M := TransitiveModel.trans hω2M hβ2
      have hβSub : β ⊆ aleph2In M := fun γ hγ => hω2Ord.isTransitive _ hβ2 hγ
      have hβGraph : ZFSet.pair β (wfRec (fsIterStep M book) β) ∈
          wfRecGraph (fsIterStep M book) α := mem_wfRecGraph.mpr ⟨β, hβα, rfl⟩
      have hleEq : apply (wfRecGraph (fsIterStep M book) α) β = wfRec (fsIterStep M book) β :=
        apply_eq_of_mem (isFunction_wfRecGraph _ _) hβGraph
      have hβBook := pair_apply_mem (isFunction_of_isFunc hBookFunc)
        ((dom_eq_of_isFunc hBookFunc).symm ▸ hβ2)
      have hFN : apply book β ∈ fsNicePreorders M := (ZFSet.pair_mem_prod.mp (hBookFunc.1 hβBook)).2
      have hFFunc := ((TransitiveModel.mem_funsIn (TransitiveModel.prod_mem hω1M hω1M)
        (cntSubsetsIn_mem hP2M)).mp hFN).2
      have hp'P2 : restrict p β ∈ fsDomain M (aleph2In M) :=
        fsDomain_mono hβM hω2M hβSub (restrict_mem_fsDomain hω2M hβM hβSub hp0)
      have hRestr : (∀ z ∈ restrict p β, z ∈ p ∧ ∃ γ ∈ β, ∃ ξ ∈ aleph1In M, z = ZFSet.pair γ ξ) ∧
          (∀ z ∈ p, (∃ γ ∈ β, ∃ ξ ∈ aleph1In M, z = ZFSet.pair γ ξ) → z ∈ restrict p β) :=
        ⟨fun z hz => by
          obtain ⟨hzp, γ, hγβ, ξ, rfl⟩ := mem_restrict.mp hz
          exact ⟨hzp, γ, hγβ, ξ, (ZFSet.pair_mem_prod.mp (((mem_fsDomain hω2M).mp hp0).2.1 hzp)).2,
            rfl⟩,
         fun z hzp ⟨γ, hγβ, ξ, _, hzeq⟩ => mem_restrict.mpr ⟨hzp, γ, hγβ, ξ, hzeq⟩⟩
      have hβξp := pair_apply_mem ((mem_fsDomain hω2M).mp hp0).2.2.1 (hdomSub β hβq)
      have hβξq := pair_apply_mem ((mem_fsDomain hω2M).mp hq0).2.2.1 hβq
      have hξp1 := (ZFSet.pair_mem_prod.mp (((mem_fsDomain hω2M).mp hp0).2.1 hβξp)).2
      have hξq1 := (ZFSet.pair_mem_prod.mp (((mem_fsDomain hω2M).mp hq0).2.1 hβξq)).2
      have hGoodRaw := (fsStageGood_iff_raw hβM hβSub hFN).mp (hleEq ▸ hGood)
      intro q₀ hq₀β hq₀le
      obtain ⟨hq₀P2, hq₀D⟩ := (mem_fsDomain_iff_dom_subset hβM hω2M hβSub).mp hq₀β
      rw [hleEq] at hq₀le ⊢
      obtain ⟨r₀, hr₀P2, hr₀D, hr₀q₀, S, _, hFS, t, htS, htP2, htD, hr₀t⟩ :=
        hCond β hβq (wfRec (fsIterStep M book) β) (mem_ran.mpr ⟨_, hβGraph⟩) hβGraph
          (apply book β) (mem_ran.mpr ⟨_, hβBook⟩) hβBook (restrict p β) hp'P2 hRestr hGoodRaw
          (apply p β) hξp1 hβξp (apply q β) hξq1 hβξq q₀ hq₀P2 hq₀D hq₀le
      have hSEq : S = apply (apply book β) (ZFSet.pair (apply p β) (apply q β)) :=
        (apply_eq_of_mem (isFunction_of_isFunc hFFunc) hFS).symm
      exact ⟨r₀, (mem_fsDomain_iff_dom_subset hβM hω2M hβSub).mpr ⟨hr₀P2, hr₀D⟩, hr₀q₀,
        t, hSEq ▸ htS, (mem_fsDomain_iff_dom_subset hβM hω2M hβSub).mpr ⟨htP2, htD⟩, hr₀t⟩
  have hGraphEqFull : wfRecGraph (fsIterStep M book) (insert (aleph2In M) (aleph2In M)) =
      wfRecGraph G_raw (insert (aleph2In M) (aleph2In M)) := by
    ext pr; simp only [mem_wfRecGraph]
    exact exists_congr fun α => and_congr_right fun hα => by rw [hRecEq α hα]
  rw [hGraphEqFull]; exact hGraphRawM

/-- `fsIterLe M book α ∈ M` for every stage `α ≤ ω₂^M`. -/
theorem fsIterLe_mem {book α : ZFSet.{u}} (hBookM : book ∈ M)
    (hBookFunc : ZFSet.IsFunc (aleph2In M) (fsNicePreorders M) book)
    (hα : α ∈ insert (aleph2In M) (aleph2In M)) :
    fsIterLe M book α ∈ M := by
  have hG := fsIterLe_graph_mem (M := M) hBookM hBookFunc
  have hPr : ZFSet.pair α (fsIterLe M book α) ∈
      wfRecGraph (fsIterStep M book) (insert (aleph2In M) (aleph2In M)) :=
    mem_wfRecGraph.mpr ⟨α, hα, rfl⟩
  have hPrM : ZFSet.pair α (fsIterLe M book α) ∈ M := TransitiveModel.trans hG hPr
  have hUpM : ({α, fsIterLe M book α} : ZFSet.{u}) ∈ M :=
    TransitiveModel.trans hPrM (by unfold ZFSet.pair; simp)
  exact TransitiveModel.trans hUpM (by simp)

/-- Unfolding characterization of `pair p q ∈ fsIterLe M book α`. -/
theorem mem_fsIterLe_iff {book α p q : ZFSet.{u}}
    (hαSub : α ⊆ aleph2In M) (hαM : α ∈ M) :
    ZFSet.pair p q ∈ fsIterLe M book α ↔
      p ∈ fsDomain M α ∧ q ∈ fsDomain M α ∧ dom q ⊆ dom p ∧
      ∀ β ∈ dom q,
        FSStageGood M β (fsIterLe M book β) (apply book β) →
        FSNameMem (fsDomain M β) (fsIterLe M book β) (apply book β)
          (restrict p β) (apply p β) (apply q β) := by
  unfold fsIterLe
  rw [wfRec_eq]; dsimp only [fsIterStep]
  rw [ZFSet.mem_sep, ZFSet.pair_mem_prod]
  constructor
  · rintro ⟨_, p', q', hpq, hpα, hqα, hdomSub, hCond⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq
    refine ⟨hpα, hqα, hdomSub, fun β hβq hGood => ?_⟩
    have hβα : β ∈ α := ((mem_fsDomain_iff_dom_subset hαM aleph2In_mem hαSub).mp hqα).2 hβq
    have hApp : apply (wfRecGraph (fsIterStep M book) α) β = wfRec (fsIterStep M book) β :=
      apply_eq_of_mem (isFunction_wfRecGraph _ _) (mem_wfRecGraph.mpr ⟨β, hβα, rfl⟩)
    rw [← hApp]; exact hCond β hβq (hApp ▸ hGood)
  · rintro ⟨hpα, hqα, hdomSub, hCond⟩
    refine ⟨⟨fsDomain_mono hαM aleph2In_mem hαSub hpα,
      fsDomain_mono hαM aleph2In_mem hαSub hqα⟩,
      p, q, rfl, hpα, hqα, hdomSub, fun β hβq hGood => ?_⟩
    have hβα : β ∈ α := ((mem_fsDomain_iff_dom_subset hαM aleph2In_mem hαSub).mp hqα).2 hβq
    have hApp : apply (wfRecGraph (fsIterStep M book) α) β = wfRec (fsIterStep M book) β :=
      apply_eq_of_mem (isFunction_wfRecGraph _ _) (mem_wfRecGraph.mpr ⟨β, hβα, rfl⟩)
    rw [hApp]; exact hCond β hβq (hApp ▸ hGood)

/-- Downward monotonicity of `FSNameMem` with respect to a transitive relation `leα`. -/
theorem fsNameMem_of_le {Pα leα F p q ξ η : ZFSet.{u}}
    (hTrans : ∀ a b c, ZFSet.pair a b ∈ leα → ZFSet.pair b c ∈ leα → ZFSet.pair a c ∈ leα)
    (hqp : ZFSet.pair q p ∈ leα) (hMem : FSNameMem Pα leα F p ξ η) :
    FSNameMem Pα leα F q ξ η :=
  fun u hu huq => hMem u hu (hTrans u q p huq hqp)

/-- Reflexivity and transitivity of `fsIterLe M book α` and restriction monotonicity, proved
simultaneously by transfinite induction on `α ∈ insert ω₂^M ω₂^M`. -/
theorem fsIterLe_preorder_and_restrict {book : ZFSet.{u}} :
    ∀ α ∈ insert (aleph2In M) (aleph2In M),
      (∀ p ∈ fsDomain M α, ZFSet.pair p p ∈ fsIterLe M book α) ∧
      (∀ p q r, ZFSet.pair p q ∈ fsIterLe M book α → ZFSet.pair q r ∈ fsIterLe M book α →
        ZFSet.pair p r ∈ fsIterLe M book α) ∧
      (∀ β ∈ α, ∀ p q, ZFSet.pair p q ∈ fsIterLe M book α →
        ZFSet.pair (restrict p β) (restrict q β) ∈ fsIterLe M book β) := by
  have hω2M : aleph2In M ∈ M := aleph2In_mem
  have hω2Ord : ZFSet.IsOrdinal (aleph2In M) := isOrdinal_aleph2In
  intro α hα
  refine ZFSet.mem_wf.induction
    (C := fun γ => γ ∈ insert (aleph2In M) (aleph2In M) →
      (∀ p ∈ fsDomain M γ, ZFSet.pair p p ∈ fsIterLe M book γ) ∧
      (∀ p q r, ZFSet.pair p q ∈ fsIterLe M book γ → ZFSet.pair q r ∈ fsIterLe M book γ →
        ZFSet.pair p r ∈ fsIterLe M book γ) ∧
      (∀ β ∈ γ, ∀ p q, ZFSet.pair p q ∈ fsIterLe M book γ →
        ZFSet.pair (restrict p β) (restrict q β) ∈ fsIterLe M book β)) α (fun α ih hα => ?_) hα
  have hαSub : α ⊆ aleph2In M := by
    rcases ZFSet.mem_insert_iff.mp hα with rfl | hα2
    · exact fun _ h => h
    · exact fun β hβ => hω2Ord.isTransitive _ hα2 hβ
  have hαM : α ∈ M := by
    rcases ZFSet.mem_insert_iff.mp hα with rfl | hα2
    · exact hω2M
    · exact TransitiveModel.trans hω2M hα2
  have hαOrd : ZFSet.IsOrdinal α := by
    rcases ZFSet.mem_insert_iff.mp hα with rfl | hα2
    · exact hω2Ord
    · exact hω2Ord.mem hα2
  have hRestr : ∀ β ∈ α, ∀ p q, ZFSet.pair p q ∈ fsIterLe M book α →
      ZFSet.pair (restrict p β) (restrict q β) ∈ fsIterLe M book β := by
    intro β hβα p q hpq
    obtain ⟨hpα, hqα, hdomSub, hCond⟩ := (mem_fsIterLe_iff hαSub hαM).mp hpq
    have hβ2 : β ∈ aleph2In M := hαSub hβα
    have hβM : β ∈ M := TransitiveModel.trans hω2M hβ2
    have hβSub : β ⊆ aleph2In M := fun γ hγ => hω2Ord.isTransitive _ hβ2 hγ
    have hβSubα : β ⊆ α := fun γ hγ => hαOrd.isTransitive _ hβα hγ
    rw [mem_fsIterLe_iff hβSub hβM]
    refine ⟨restrict_mem_fsDomain hαM hβM hβSubα hpα, restrict_mem_fsDomain hαM hβM hβSubα hqα,
      fun γ hγ => ?_, fun γ hγ hGood => ?_⟩
    · rw [dom_restrict] at hγ ⊢
      exact ZFSet.mem_inter.mpr ⟨hdomSub (ZFSet.mem_inter.mp hγ).1, (ZFSet.mem_inter.mp hγ).2⟩
    · rw [dom_restrict] at hγ
      obtain ⟨hγq, hγβ⟩ := ZFSet.mem_inter.mp hγ
      have hγSubβ : γ ⊆ β := fun δ hδ => (hω2Ord.mem hβ2).isTransitive _ hγβ hδ
      rw [restrict_restrict_of_subset hγSubβ,
        apply_restrict ((mem_fsDomain hαM).mp hpα).2.2.1 (hdomSub hγq) hγβ,
        apply_restrict ((mem_fsDomain hαM).mp hqα).2.2.1 hγq hγβ]
      exact hCond γ hγq hGood
  have hRefl : ∀ p ∈ fsDomain M α, ZFSet.pair p p ∈ fsIterLe M book α := by
    intro p hpα
    rw [mem_fsIterLe_iff hαSub hαM]
    refine ⟨hpα, hpα, fun _ h => h, fun β hβp hGood => ?_⟩
    have hβα : β ∈ α := ((mem_fsDomain_iff_dom_subset hαM hω2M hαSub).mp hpα).2 hβp
    have hβ2 : β ∈ aleph2In M := hαSub hβα
    have hβM : β ∈ M := TransitiveModel.trans hω2M hβ2
    have hβSub : β ⊆ aleph2In M := fun γ hγ => hω2Ord.isTransitive _ hβ2 hγ
    have hβSubα : β ⊆ α := fun γ hγ => hαOrd.isTransitive _ hβα hγ
    have hpβ : restrict p β ∈ fsDomain M β := restrict_mem_fsDomain hαM hβM hβSubα hpα
    have hξ1 : apply p β ∈ aleph1In M := (ZFSet.pair_mem_prod.mp
      (((mem_fsDomain hαM).mp hpα).2.1
        (pair_apply_mem ((mem_fsDomain hαM).mp hpα).2.2.1 hβp))).2
    have h0le : ZFSet.pair (restrict p β) ∅ ∈ fsIterLe M book β := by
      rw [mem_fsIterLe_iff hβSub hβM]
      refine ⟨hpβ, empty_mem_fsDomain hβM, fun _ h => ?_, fun _ h => ?_⟩
      · obtain ⟨_, h0⟩ := mem_dom.mp h; exact (ZFSet.notMem_empty _ h0).elim
      · obtain ⟨_, h0⟩ := mem_dom.mp h; exact (ZFSet.notMem_empty _ h0).elim
    exact fsNameMem_of_le (ih β hβα (ZFSet.mem_insert_of_mem _ hβ2)).2.1 h0le
      (hGood.1.1 (apply p β) hξ1)
  have hTrans : ∀ p q r, ZFSet.pair p q ∈ fsIterLe M book α →
      ZFSet.pair q r ∈ fsIterLe M book α → ZFSet.pair p r ∈ fsIterLe M book α := by
    intro p q r hpq hqr
    obtain ⟨hpα, hqα, hdpq, hCpq⟩ := (mem_fsIterLe_iff hαSub hαM).mp hpq
    obtain ⟨_, hrα, hdqr, hCqr⟩ := (mem_fsIterLe_iff hαSub hαM).mp hqr
    rw [mem_fsIterLe_iff hαSub hαM]
    refine ⟨hpα, hrα, fun γ hγ => hdpq (hdqr hγ), fun β hβr hGood => ?_⟩
    have hβq : β ∈ dom q := hdqr hβr
    have hβp : β ∈ dom p := hdpq hβq
    have hβα : β ∈ α := ((mem_fsDomain_iff_dom_subset hαM hω2M hαSub).mp hrα).2 hβr
    have hβ2 : β ∈ aleph2In M := hαSub hβα
    have hβM : β ∈ M := TransitiveModel.trans hω2M hβ2
    have hβSubα : β ⊆ α := fun γ hγ => hαOrd.isTransitive _ hβα hγ
    have hpβ : restrict p β ∈ fsDomain M β := restrict_mem_fsDomain hαM hβM hβSubα hpα
    have hξp := (ZFSet.pair_mem_prod.mp (((mem_fsDomain hαM).mp hpα).2.1
      (pair_apply_mem ((mem_fsDomain hαM).mp hpα).2.2.1 hβp))).2
    have hξq := (ZFSet.pair_mem_prod.mp (((mem_fsDomain hαM).mp hqα).2.1
      (pair_apply_mem ((mem_fsDomain hαM).mp hqα).2.2.1 hβq))).2
    have hξr := (ZFSet.pair_mem_prod.mp (((mem_fsDomain hαM).mp hrα).2.1
      (pair_apply_mem ((mem_fsDomain hαM).mp hrα).2.2.1 hβr))).2
    have h1 := hCpq β hβq hGood
    have h2 := fsNameMem_of_le (ih β hβα (ZFSet.mem_insert_of_mem _ hβ2)).2.1
      (hRestr β hβα p q hpq) (hCqr β hβr hGood)
    exact hGood.1.2.2 (restrict p β) hpβ (apply p β) hξp (apply q β) hξq (apply r β) hξr h1 h2
  exact ⟨hRefl, hTrans, hRestr⟩

/-- Stage `α ≤ ω₂^M` of the finite-support iteration as a `ForcingPoset M`. -/
def fsIterPoset (M : Set ZFSet.{u}) [TransitiveModel M] (book : ZFSet.{u}) (hBookM : book ∈ M)
    (hBookFunc : ZFSet.IsFunc (aleph2In M) (fsNicePreorders M) book)
    (α : ZFSet.{u}) (hα : α ∈ insert (aleph2In M) (aleph2In M)) : ForcingPoset M where
  P := fsDomain M α
  le := fsIterLe M book α
  one := ∅
  P_mem := fsDomain_mem (by
    rcases ZFSet.mem_insert_iff.mp hα with rfl | h
    · exact aleph2In_mem
    · exact TransitiveModel.trans aleph2In_mem h)
  le_mem := fsIterLe_mem hBookM hBookFunc hα
  one_mem := TransitiveModel.empty_mem M
  one_mem_P := empty_mem_fsDomain (by
    rcases ZFSet.mem_insert_iff.mp hα with rfl | h
    · exact aleph2In_mem
    · exact TransitiveModel.trans aleph2In_mem h)
  le_subset := fun pr hpr => by
    have hαM : α ∈ M := by
      rcases ZFSet.mem_insert_iff.mp hα with rfl | h
      · exact aleph2In_mem
      · exact TransitiveModel.trans aleph2In_mem h
    have hαSub : α ⊆ aleph2In M := by
      rcases ZFSet.mem_insert_iff.mp hα with rfl | h
      · exact fun _ h => h
      · exact fun β hβ => isOrdinal_aleph2In.isTransitive _ h hβ
    unfold fsIterLe at hpr; rw [wfRec_eq] at hpr
    obtain ⟨_, p, q, rfl, hp, hq, _⟩ := ZFSet.mem_sep.mp hpr
    exact ZFSet.pair_mem_prod.mpr ⟨hp, hq⟩
  le_refl := (fsIterLe_preorder_and_restrict (M := M) (book := book) α hα).1
  le_trans := fun p q r => (fsIterLe_preorder_and_restrict (M := M) (book := book) α hα).2.1 p q r
  le_one := fun p hp => by
    have hαM : α ∈ M := by
      rcases ZFSet.mem_insert_iff.mp hα with rfl | h
      · exact aleph2In_mem
      · exact TransitiveModel.trans aleph2In_mem h
    have hαSub : α ⊆ aleph2In M := by
      rcases ZFSet.mem_insert_iff.mp hα with rfl | h
      · exact fun _ h => h
      · exact fun β hβ => isOrdinal_aleph2In.isTransitive _ h hβ
    rw [mem_fsIterLe_iff hαSub hαM]
    refine ⟨hp, empty_mem_fsDomain hαM, fun _ h => ?_, fun _ h => ?_⟩
    · obtain ⟨_, h0⟩ := mem_dom.mp h; exact (ZFSet.notMem_empty _ h0).elim
    · obtain ⟨_, h0⟩ := mem_dom.mp h; exact (ZFSet.notMem_empty _ h0).elim

theorem fsIter_le_restrict {book α β p q : ZFSet.{u}}
    (hα : α ∈ insert (aleph2In M) (aleph2In M)) (hβ : β ∈ insert (aleph2In M) (aleph2In M))
    (hβSubα : β ⊆ α) (hpq : ZFSet.pair p q ∈ fsIterLe M book α) :
    ZFSet.pair (restrict p β) (restrict q β) ∈ fsIterLe M book β := by
  have hω2Ord := isOrdinal_aleph2In (M := M)
  have hαOrd : ZFSet.IsOrdinal α := by
    rcases ZFSet.mem_insert_iff.mp hα with rfl | h
    · exact hω2Ord
    · exact hω2Ord.mem h
  have hβOrd : ZFSet.IsOrdinal β := by
    rcases ZFSet.mem_insert_iff.mp hβ with rfl | h
    · exact hω2Ord
    · exact hω2Ord.mem h
  have hαM : α ∈ M := by
    rcases ZFSet.mem_insert_iff.mp hα with rfl | h
    · exact aleph2In_mem
    · exact TransitiveModel.trans aleph2In_mem h
  have hαSub : α ⊆ aleph2In M := by
    rcases ZFSet.mem_insert_iff.mp hα with rfl | h
    · exact fun _ h => h
    · exact fun γ hγ => hω2Ord.isTransitive _ h hγ
  rcases ZFSet.IsOrdinal.mem_trichotomous hβOrd hαOrd with hlt | rfl | hgt
  · exact (fsIterLe_preorder_and_restrict (M := M) (book := book) α hα).2.2 β hlt p q hpq
  · obtain ⟨hp, hq, _⟩ := (mem_fsIterLe_iff hαSub hαM).mp hpq
    rw [restrict_eq_self_of_mem_fsDomain hαM hp, restrict_eq_self_of_mem_fsDomain hαM hq]
    exact hpq
  · exact (ZFSet.mem_irrefl α (hβSubα hgt)).elim

theorem fsIter_le_iff_of_mem {book α β p q : ZFSet.{u}}
    (hα : α ∈ insert (aleph2In M) (aleph2In M)) (hβ : β ∈ insert (aleph2In M) (aleph2In M))
    (hβSubα : β ⊆ α) (hp : p ∈ fsDomain M β) (hq : q ∈ fsDomain M β) :
    ZFSet.pair p q ∈ fsIterLe M book α ↔ ZFSet.pair p q ∈ fsIterLe M book β := by
  have hαM : α ∈ M := by
    rcases ZFSet.mem_insert_iff.mp hα with rfl | h
    · exact aleph2In_mem
    · exact TransitiveModel.trans aleph2In_mem h
  have hβM : β ∈ M := by
    rcases ZFSet.mem_insert_iff.mp hβ with rfl | h
    · exact aleph2In_mem
    · exact TransitiveModel.trans aleph2In_mem h
  have hαSub : α ⊆ aleph2In M := by
    rcases ZFSet.mem_insert_iff.mp hα with rfl | h
    · exact fun _ h => h
    · exact fun γ hγ => isOrdinal_aleph2In.isTransitive _ h hγ
  have hβSub : β ⊆ aleph2In M := fun γ hγ => hαSub (hβSubα hγ)
  rw [mem_fsIterLe_iff hαSub hαM, mem_fsIterLe_iff hβSub hβM]
  exact ⟨fun ⟨_, _, h1, h2⟩ => ⟨hp, hq, h1, h2⟩,
    fun ⟨_, _, h1, h2⟩ =>
      ⟨fsDomain_mono hβM hαM hβSubα hp, fsDomain_mono hβM hαM hβSubα hq, h1, h2⟩⟩

/-- Amalgamation / complete-embedding lemma: if `p ∈ P_α`, `q ∈ P_β` (`β ⊆ α`), and
`q ≤_β restrict p β`, then `r := q ∪ (p \ restrict p β) ∈ P_α` satisfies `restrict r β = q`,
`r ≤_α q`, and `r ≤_α p`. -/
theorem fsIter_compat_of_le_restrict {book α β p q : ZFSet.{u}}
    (hα : α ∈ insert (aleph2In M) (aleph2In M)) (hβ : β ∈ insert (aleph2In M) (aleph2In M))
    (hβSubα : β ⊆ α) (hp : p ∈ fsDomain M α) (hq : q ∈ fsDomain M β)
    (hqle : ZFSet.pair q (restrict p β) ∈ fsIterLe M book β) :
    let r := q ∪ (p \ restrict p β)
    r ∈ fsDomain M α ∧ restrict r β = q ∧
      ZFSet.pair r q ∈ fsIterLe M book α ∧ ZFSet.pair r p ∈ fsIterLe M book α := by
  have hω2M : aleph2In M ∈ M := aleph2In_mem
  have hω2Ord : ZFSet.IsOrdinal (aleph2In M) := isOrdinal_aleph2In
  have hαM : α ∈ M := by
    rcases ZFSet.mem_insert_iff.mp hα with rfl | h
    · exact hω2M
    · exact TransitiveModel.trans hω2M h
  have hβM : β ∈ M := by
    rcases ZFSet.mem_insert_iff.mp hβ with rfl | h
    · exact hω2M
    · exact TransitiveModel.trans hω2M h
  have hαSub : α ⊆ aleph2In M := by
    rcases ZFSet.mem_insert_iff.mp hα with rfl | h
    · exact fun _ h => h
    · exact fun γ hγ => hω2Ord.isTransitive _ h hγ
  have hβSub : β ⊆ aleph2In M := fun γ hγ => hαSub (hβSubα hγ)
  have hβOrd : ZFSet.IsOrdinal β := by
    rcases ZFSet.mem_insert_iff.mp hβ with rfl | h
    · exact hω2Ord
    · exact hω2Ord.mem h
  obtain ⟨hpM, hpSub, hpFn, hpFin⟩ := (mem_fsDomain hαM).mp hp
  obtain ⟨hqM, hqSub, hqFn, hqFin⟩ := (mem_fsDomain hβM).mp hq
  let r := q ∪ (p \ restrict p β)
  have hrM : r ∈ M :=
    TransitiveModel.union_mem hqM (TransitiveModel.sdiff_mem hpM (restrict_mem hpM hβM))
  have hrSub : r ⊆ ZFSet.prod α (aleph1In M) := fun z hz => by
    rcases ZFSet.mem_union.mp hz with hzq | hzs
    · obtain ⟨γ, hγ, ξ, hξ, rfl⟩ := ZFSet.mem_prod.mp (hqSub hzq)
      exact ZFSet.pair_mem_prod.mpr ⟨hβSubα hγ, hξ⟩
    · exact hpSub (ZFSet.mem_sdiff.mp hzs).1
  have hrFn : IsFunction r := by
    refine ⟨fun z hz => by
      obtain ⟨γ, _, ξ, _, rfl⟩ := ZFSet.mem_prod.mp (hrSub hz); exact ⟨γ, ξ, rfl⟩,
      fun γ ξ₁ ξ₂ h1 h2 => ?_⟩
    rcases ZFSet.mem_union.mp h1 with h1q | h1s <;> rcases ZFSet.mem_union.mp h2 with h2q | h2s
    · exact hqFn.2 γ ξ₁ ξ₂ h1q h2q
    · have hγβ := (ZFSet.pair_mem_prod.mp (hqSub h1q)).1
      exact ((ZFSet.mem_sdiff.mp h2s).2
        (mem_restrict.mpr ⟨(ZFSet.mem_sdiff.mp h2s).1, γ, hγβ, ξ₂, rfl⟩)).elim
    · have hγβ := (ZFSet.pair_mem_prod.mp (hqSub h2q)).1
      exact ((ZFSet.mem_sdiff.mp h1s).2
        (mem_restrict.mpr ⟨(ZFSet.mem_sdiff.mp h1s).1, γ, hγβ, ξ₁, rfl⟩)).elim
    · exact hpFn.2 γ ξ₁ ξ₂ (ZFSet.mem_sdiff.mp h1s).1 (ZFSet.mem_sdiff.mp h2s).1
  have hrDomSub : dom r ⊆ dom q ∪ dom p := fun γ hγ => by
    obtain ⟨ξ, hγξ⟩ := mem_dom.mp hγ
    rcases ZFSet.mem_union.mp hγξ with h | h
    · exact ZFSet.mem_union.mpr (Or.inl (mem_dom.mpr ⟨ξ, h⟩))
    · exact ZFSet.mem_union.mpr (Or.inr (mem_dom.mpr ⟨ξ, (ZFSet.mem_sdiff.mp h).1⟩))
  have hrDom : r ∈ fsDomain M α :=
    (mem_fsDomain hαM).mpr ⟨hrM, hrSub, hrFn,
      isFiniteIn_of_subset (dom_mem hrM) (TransitiveModel.union_mem (dom_mem hqM) (dom_mem hpM))
        hrDomSub (isFiniteIn_union (dom_mem hqM) (dom_mem hpM) hqFin hpFin)⟩
  have hRestrR : restrict r β = q := by
    ext z; constructor
    · intro hz
      obtain ⟨hzr, γ, hγβ, ξ, rfl⟩ := mem_restrict.mp hz
      rcases ZFSet.mem_union.mp hzr with hzq | hzs
      · exact hzq
      · exact ((ZFSet.mem_sdiff.mp hzs).2
          (mem_restrict.mpr ⟨(ZFSet.mem_sdiff.mp hzs).1, γ, hγβ, ξ, rfl⟩)).elim
    · intro hzq
      obtain ⟨γ, hγβ, ξ, _, rfl⟩ := ZFSet.mem_prod.mp (hqSub hzq)
      exact mem_restrict.mpr ⟨ZFSet.mem_union.mpr (Or.inl hzq), γ, hγβ, ξ, rfl⟩
  have hrq : ZFSet.pair r q ∈ fsIterLe M book α := by
    rw [mem_fsIterLe_iff hαSub hαM]
    refine ⟨hrDom, fsDomain_mono hβM hαM hβSubα hq, fun γ hγ => ?_, fun γ hγ hGood => ?_⟩
    · obtain ⟨ξ, hγξ⟩ := mem_dom.mp hγ
      exact mem_dom.mpr ⟨ξ, ZFSet.mem_union.mpr (Or.inl hγξ)⟩
    · have hγβ : γ ∈ β := ((mem_fsDomain_iff_dom_subset hβM hω2M hβSub).mp hq).2 hγ
      have hγSubβ : γ ⊆ β := fun δ hδ => hβOrd.isTransitive _ hγβ hδ
      have hrEq : restrict r γ = restrict q γ := by
        rw [← restrict_restrict_of_subset hγSubβ, hRestrR]
      have hAppEq : apply r γ = apply q γ := by
        rw [← apply_restrict hrFn (by
          obtain ⟨ξ, hγξ⟩ := mem_dom.mp hγ
          exact mem_dom.mpr ⟨ξ, ZFSet.mem_union.mpr (Or.inl hγξ)⟩) hγβ, hRestrR]
      rw [hrEq, hAppEq]
      have hqq := (fsIterLe_preorder_and_restrict (M := M) (book := book) β hβ).1 q hq
      exact ((mem_fsIterLe_iff hβSub hβM).mp hqq).2.2.2 γ hγ hGood
  have hrp : ZFSet.pair r p ∈ fsIterLe M book α := by
    rw [mem_fsIterLe_iff hαSub hαM]
    have hdomq : dom (restrict p β) ⊆ dom q := ((mem_fsIterLe_iff hβSub hβM).mp hqle).2.2.1
    refine ⟨hrDom, hp, fun γ hγ => ?_, fun γ hγ hGood => ?_⟩
    · by_cases hγβ : γ ∈ β
      · have hγq : γ ∈ dom q := hdomq (dom_restrict ▸ ZFSet.mem_inter.mpr ⟨hγ, hγβ⟩)
        obtain ⟨ξ, hγξ⟩ := mem_dom.mp hγq
        exact mem_dom.mpr ⟨ξ, ZFSet.mem_union.mpr (Or.inl hγξ)⟩
      · obtain ⟨ξ, hγξ⟩ := mem_dom.mp hγ
        refine mem_dom.mpr
          ⟨ξ, ZFSet.mem_union.mpr (Or.inr (ZFSet.mem_sdiff.mpr ⟨hγξ, fun h => ?_⟩))⟩
        obtain ⟨_, γ', hγ'β, ξ', hEq⟩ := mem_restrict.mp h
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq; exact hγβ hγ'β
    · by_cases hγβ : γ ∈ β
      · have hγSubβ : γ ⊆ β := fun δ hδ => hβOrd.isTransitive _ hγβ hδ
        have hγrp : γ ∈ dom (restrict p β) := dom_restrict ▸ ZFSet.mem_inter.mpr ⟨hγ, hγβ⟩
        have hγq : γ ∈ dom q := hdomq hγrp
        have hrEq : restrict r γ = restrict q γ := by
          rw [← restrict_restrict_of_subset hγSubβ, hRestrR]
        have hAppR : apply r γ = apply q γ := by
          rw [← apply_restrict hrFn (by
            obtain ⟨ξ, hγξ⟩ := mem_dom.mp hγq
            exact mem_dom.mpr ⟨ξ, ZFSet.mem_union.mpr (Or.inl hγξ)⟩) hγβ, hRestrR]
        have hAppP : apply p γ = apply (restrict p β) γ :=
          (apply_restrict hpFn hγ hγβ).symm
        rw [hrEq, hAppR, hAppP]
        exact ((mem_fsIterLe_iff hβSub hβM).mp hqle).2.2.2 γ hγrp hGood
      · have hγα : γ ∈ α := ((mem_fsDomain_iff_dom_subset hαM hω2M hαSub).mp hp).2 hγ
        have hγ2 : γ ∈ aleph2In M := hαSub hγα
        have hγOrd : ZFSet.IsOrdinal γ := hω2Ord.mem hγ2
        have hβSubγ : β ⊆ γ := by
          rcases ZFSet.IsOrdinal.mem_trichotomous hβOrd hγOrd with hlt | rfl | hgt
          · exact fun δ hδ => hγOrd.isTransitive _ hlt hδ
          · exact fun _ h => h
          · exact (hγβ hgt).elim
        have hγM : γ ∈ M := TransitiveModel.trans hω2M hγ2
        have hγSub : γ ⊆ aleph2In M := fun δ hδ => hω2Ord.isTransitive _ hγ2 hδ
        have hγSubα : γ ⊆ α := fun δ hδ =>
          (by
            rcases ZFSet.mem_insert_iff.mp hα with rfl | h
            · exact hω2Ord
            · exact hω2Ord.mem h : ZFSet.IsOrdinal α).isTransitive _ hγα hδ
        have hAppEq : apply r γ = apply p γ := by
          have hγξ := pair_apply_mem hpFn hγ
          have hMemR : ZFSet.pair γ (apply p γ) ∈ r :=
            ZFSet.mem_union.mpr (Or.inr (ZFSet.mem_sdiff.mpr ⟨hγξ, fun h => by
              obtain ⟨_, γ', hγ'β, _, hEq⟩ := mem_restrict.mp h
              obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp hEq; exact hγβ hγ'β⟩))
          exact apply_eq_of_mem hrFn hMemR
        rw [hAppEq]
        have hξ1 := (ZFSet.pair_mem_prod.mp (hpSub (pair_apply_mem hpFn hγ))).2
        have hrγ : restrict r γ ∈ fsDomain M γ := restrict_mem_fsDomain hαM hγM hγSubα hrDom
        have h0le : ZFSet.pair (restrict r γ) ∅ ∈ fsIterLe M book γ := by
          rw [mem_fsIterLe_iff hγSub hγM]
          refine ⟨hrγ, empty_mem_fsDomain hγM, fun _ h => ?_, fun _ h => ?_⟩
          · obtain ⟨_, h0⟩ := mem_dom.mp h; exact (ZFSet.notMem_empty _ h0).elim
          · obtain ⟨_, h0⟩ := mem_dom.mp h; exact (ZFSet.notMem_empty _ h0).elim
        exact fsNameMem_of_le
          (fsIterLe_preorder_and_restrict (M := M) (book := book) γ
            (ZFSet.mem_insert_of_mem _ hγ2)).2.1 h0le (hGood.1.1 (apply p γ) hξ1)
  exact ⟨hrDom, hRestrR, hrq, hrp⟩

/-- Restricting an `M`-generic filter `G` on `P_α` to `P_β` (`β ⊆ α`) yields an `M`-generic filter
`G ∩ P_β` on `P_β`. -/
theorem fsIter_generic_restrict {book α β : ZFSet.{u}} (hBookM : book ∈ M)
    (hBookFunc : ZFSet.IsFunc (aleph2In M) (fsNicePreorders M) book)
    (hα : α ∈ insert (aleph2In M) (aleph2In M)) (hβ : β ∈ insert (aleph2In M) (aleph2In M))
    (hβSubα : β ⊆ α) {G : Set ZFSet.{u}}
    (hG : IsGeneric (fsIterPoset M book hBookM hBookFunc α hα) G) :
    IsGeneric (fsIterPoset M book hBookM hBookFunc β hβ)
      { p | p ∈ G ∧ p ∈ fsDomain M β } := by
  have hβM : β ∈ M := by
    rcases ZFSet.mem_insert_iff.mp hβ with rfl | h
    · exact aleph2In_mem
    · exact TransitiveModel.trans aleph2In_mem h
  have hαM : α ∈ M := by
    rcases ZFSet.mem_insert_iff.mp hα with rfl | h
    · exact aleph2In_mem
    · exact TransitiveModel.trans aleph2In_mem h
  let Pα := fsIterPoset M book hBookM hBookFunc α hα
  let Pβ := fsIterPoset M book hBookM hBookFunc β hβ
  refine ⟨⟨fun p hp => hp.2, ⟨hG.toIsFilter.one_mem, Pβ.one_mem_P⟩, ?_, ?_⟩, ?_⟩
  · intro p q hp hqP hle
    refine ⟨hG.toIsFilter.upward hp.1 (fsDomain_mono hβM hαM hβSubα hqP)
      ((fsIter_le_iff_of_mem hα hβ hβSubα hp.2 hqP).mpr hle), hqP⟩
  · intro p q hp hq
    obtain ⟨r, hrG, hrp, hrq⟩ := hG.toIsFilter.directed hp.1 hq.1
    have hrα : r ∈ fsDomain M α := hG.toIsFilter.subset hrG
    have hαSub : α ⊆ aleph2In M := by
      rcases ZFSet.mem_insert_iff.mp hα with rfl | h
      · exact fun _ h => h
      · exact fun γ hγ => isOrdinal_aleph2In.isTransitive _ h hγ
    have hrβ : restrict r β ∈ fsDomain M β := restrict_mem_fsDomain hαM hβM hβSubα hrα
    have hrrβ : Pα.Le r (restrict r β) := by
      rw [ForcingPoset.Le]; change ZFSet.pair r (restrict r β) ∈ fsIterLe M book α
      rw [mem_fsIterLe_iff hαSub hαM]
      refine ⟨hrα, fsDomain_mono hβM hαM hβSubα hrβ,
        fun γ hγ => (ZFSet.mem_inter.mp (dom_restrict ▸ hγ)).1, fun γ hγ hGood => ?_⟩
      obtain ⟨hγr, hγβ⟩ := ZFSet.mem_inter.mp (dom_restrict ▸ hγ)
      rw [apply_restrict ((mem_fsDomain hαM).mp hrα).2.2.1 hγr hγβ]
      exact ((mem_fsIterLe_iff hαSub hαM).mp (Pα.le_refl r hrα)).2.2.2 γ hγr hGood
    refine ⟨restrict r β,
      ⟨hG.toIsFilter.upward hrG (fsDomain_mono hβM hαM hβSubα hrβ) hrrβ, hrβ⟩, ?_, ?_⟩
    · have h1 := fsIter_le_restrict hα hβ hβSubα hrp
      rwa [restrict_eq_self_of_mem_fsDomain hβM hp.2] at h1
    · have h2 := fsIter_le_restrict hα hβ hβSubα hrq
      rwa [restrict_eq_self_of_mem_fsDomain hβM hq.2] at h2
  · intro D hDM hDDense
    -- Lift `D ⊆ P_β` to `D' := { p ∈ P_α | restrict p β ∈ D } ∈ M`, dense in `P_α`.
    let D' := ZFSet.sep (fun p => restrict p β ∈ D) (fsDomain M α)
    have hD'M : D' ∈ M := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          -- `0=p, 1=D, 2=β, 3=ω₁`
          ∃ q ∈ ρ 1,
            (∀ z ∈ q, z ∈ ρ 0 ∧ ∃ γ ∈ ρ 2, ∃ ξ ∈ ρ 3, z = ZFSet.pair γ ξ) ∧
            (∀ z ∈ ρ 0, (∃ γ ∈ ρ 2, ∃ ξ ∈ ρ 3, z = ZFSet.pair γ ξ) → z ∈ q)) :=
        PureDelta0.bex 1 ((PureDelta0.ball 0 ((PureDelta0.mem 0 2).and
          (PureDelta0.bex 4 (PureDelta0.bex 6 (PureDelta0.isPair 1 0 2))))).and
          (PureDelta0.ball 1 ((PureDelta0.bex 4 (PureDelta0.bex 6 (PureDelta0.isPair 1 0 2))).imp
            (PureDelta0.mem 0 1))))
      have hD1 := hRaw.toDefinable1 (M := M) [D, β, aleph1In M] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl
        · exact hDM
        · exact hβM
        · exact aleph1In_mem)
      have hEq : D' = ZFSet.sep (fun p => ∃ q ∈ D,
          (∀ z ∈ q, z ∈ p ∧ ∃ γ ∈ β, ∃ ξ ∈ aleph1In M, z = ZFSet.pair γ ξ) ∧
          (∀ z ∈ p, (∃ γ ∈ β, ∃ ξ ∈ aleph1In M, z = ZFSet.pair γ ξ) → z ∈ q)) (fsDomain M α) := by
        ext p; simp only [D', ZFSet.mem_sep]
        refine and_congr_right fun hpα => ⟨fun h => ⟨restrict p β, h,
          fun z hz => by
            obtain ⟨hzp, γ, hγβ, ξ, rfl⟩ := mem_restrict.mp hz
            exact ⟨hzp, γ, hγβ, ξ,
              (ZFSet.pair_mem_prod.mp (((mem_fsDomain hαM).mp hpα).2.1 hzp)).2, rfl⟩,
          fun z hzp ⟨γ, hγβ, ξ, _, hzeq⟩ => mem_restrict.mpr ⟨hzp, γ, hγβ, ξ, hzeq⟩⟩,
          fun ⟨q, hqD, h1, h2⟩ => ?_⟩
        have hqEq : q = restrict p β := by
          ext z; constructor
          · intro hz; obtain ⟨hzp, γ, hγβ, ξ, _, rfl⟩ := h1 z hz
            exact mem_restrict.mpr ⟨hzp, γ, hγβ, ξ, rfl⟩
          · intro hz; obtain ⟨hzp, γ, hγβ, ξ, rfl⟩ := mem_restrict.mp hz
            exact h2 _ hzp ⟨γ, hγβ, ξ,
              (ZFSet.pair_mem_prod.mp (((mem_fsDomain hαM).mp hpα).2.1 hzp)).2, rfl⟩
        exact hqEq ▸ hqD
      rw [hEq]
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList,
          List.getD_cons_zero, List.getD_cons_succ]) (fsDomain_mem hαM)
    have hD'Dense : Pα.IsDense D' := by
      intro p hp
      obtain ⟨q, hqD, hqle⟩ := hDDense (restrict p β) (restrict_mem_fsDomain hαM hβM hβSubα hp)
      have hqβ : q ∈ fsDomain M β := hqle.mem_left
      obtain ⟨hrα, hRestrR, _, hrp⟩ := fsIter_compat_of_le_restrict hα hβ hβSubα hp hqβ hqle
      exact ⟨q ∪ (p \ restrict p β), ZFSet.mem_sep.mpr ⟨hrα, by rw [hRestrR]; exact hqD⟩, hrp⟩
    obtain ⟨p, hpG, hpD'⟩ := hG.meets_dense D' hD'M hD'Dense
    obtain ⟨hpα, hRestrD⟩ := ZFSet.mem_sep.mp hpD'
    have hrβ : restrict p β ∈ fsDomain M β := restrict_mem_fsDomain hαM hβM hβSubα hpα
    have hαSub : α ⊆ aleph2In M := by
      rcases ZFSet.mem_insert_iff.mp hα with rfl | h
      · exact fun _ h => h
      · exact fun γ hγ => isOrdinal_aleph2In.isTransitive _ h hγ
    have hprβ : Pα.Le p (restrict p β) := by
      rw [ForcingPoset.Le]; change ZFSet.pair p (restrict p β) ∈ fsIterLe M book α
      rw [mem_fsIterLe_iff hαSub hαM]
      refine ⟨hpα, fsDomain_mono hβM hαM hβSubα hrβ,
        fun γ hγ => (ZFSet.mem_inter.mp (dom_restrict ▸ hγ)).1, fun γ hγ hGood => ?_⟩
      obtain ⟨hγp, hγβ⟩ := ZFSet.mem_inter.mp (dom_restrict ▸ hγ)
      rw [apply_restrict ((mem_fsDomain hαM).mp hpα).2.2.1 hγp hγβ]
      exact ((mem_fsIterLe_iff hαSub hαM).mp (Pα.le_refl p hpα)).2.2.2 γ hγp hGood
    exact ⟨restrict p β,
      ⟨hG.toIsFilter.upward hpG (fsDomain_mono hβM hαM hβSubα hrβ) hprβ, hrβ⟩, hRestrD⟩

/-- Single density step for `fsIter_generic_extend`: given `q ∈ P_α` with `restrict q β ∈ K`
and `D ∈ M` dense in `P_α`, find `r ∈ D` with `r ≤_α q` and `restrict r β ∈ K`. -/
private theorem fsIter_extend_step_dense {book α β : ZFSet.{u}}
    (hBookM : book ∈ M) (hBookFunc : ZFSet.IsFunc (aleph2In M) (fsNicePreorders M) book)
    (hα : α ∈ insert (aleph2In M) (aleph2In M)) (hβ : β ∈ insert (aleph2In M) (aleph2In M))
    (hβSubα : β ⊆ α) {K : Set ZFSet.{u}}
    (hK : IsGeneric (fsIterPoset M book hBookM hBookFunc β hβ) K)
    {q D : ZFSet.{u}} (hq : q ∈ fsDomain M α) (hqK : restrict q β ∈ K)
    (hDM : D ∈ M) (hDDense : (fsIterPoset M book hBookM hBookFunc α hα).IsDense D) :
    ∃ r ∈ D, (fsIterPoset M book hBookM hBookFunc α hα).Le r q ∧ restrict r β ∈ K := by
  let Pα := fsIterPoset M book hBookM hBookFunc α hα
  let Pβ := fsIterPoset M book hBookM hBookFunc β hβ
  have hαM : α ∈ M := by
    rcases ZFSet.mem_insert_iff.mp hα with rfl | h
    · exact aleph2In_mem
    · exact TransitiveModel.trans aleph2In_mem h
  have hβM : β ∈ M := by
    rcases ZFSet.mem_insert_iff.mp hβ with rfl | h
    · exact aleph2In_mem
    · exact TransitiveModel.trans aleph2In_mem h
  let E := ZFSet.sep (fun u =>
      (∃ r ∈ D, ZFSet.pair r q ∈ fsIterLe M book α ∧
        ZFSet.pair u (restrict r β) ∈ fsIterLe M book β) ∨
      (∀ v ∈ fsDomain M β,
        ¬ (ZFSet.pair v u ∈ fsIterLe M book β ∧
           ZFSet.pair v (restrict q β) ∈ fsIterLe M book β)))
    (fsDomain M β)
  have hEM : E ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        (∃ r ∈ ρ 1, ZFSet.pair r (ρ 2) ∈ ρ 3 ∧
          ∃ rb ∈ ρ 5,
            ((∀ z ∈ rb, z ∈ r ∧ ∃ γ ∈ ρ 7, ∃ ξ ∈ ρ 8, z = ZFSet.pair γ ξ) ∧
             (∀ z ∈ r, (∃ γ ∈ ρ 7, ∃ ξ ∈ ρ 8, z = ZFSet.pair γ ξ) → z ∈ rb)) ∧
            ZFSet.pair (ρ 0) rb ∈ ρ 4) ∨
        (∀ v ∈ ρ 5, ¬ (ZFSet.pair v (ρ 0) ∈ ρ 4 ∧ ZFSet.pair v (ρ 6) ∈ ρ 4))) :=
      (PureDelta0.bex 1 ((PureDelta0.pair_mem 0 3 4).and
        (PureDelta0.bex 6 (((PureDelta0.ball 0 ((PureDelta0.mem 0 2).and
          (PureDelta0.bex 10 (PureDelta0.bex 12 (PureDelta0.isPair 1 0 2))))).and
          (PureDelta0.ball 1 ((PureDelta0.bex 10 (PureDelta0.bex 12 (PureDelta0.isPair 1 0 2))).imp
            (PureDelta0.mem 0 1)))).and (PureDelta0.pair_mem 2 0 6))))).or
      (PureDelta0.ball 5 (((PureDelta0.pair_mem 0 1 5).and (PureDelta0.pair_mem 0 7 5)).not))
    have hD1 := hRaw.toDefinable1 (M := M)
      [D, q, fsIterLe M book α, fsIterLe M book β,
       fsDomain M β, restrict q β, β, aleph1In M]
      (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
        · exact hDM
        · exact TransitiveModel.trans (fsDomain_mem hαM) hq
        · exact Pα.le_mem
        · exact Pβ.le_mem
        · exact Pβ.P_mem
        · exact restrict_mem (TransitiveModel.trans (fsDomain_mem hαM) hq) hβM
        · exact hβM
        · exact aleph1In_mem)
    have hEq : E = ZFSet.sep (fun u =>
        (∃ r ∈ D, ZFSet.pair r q ∈ fsIterLe M book α ∧
          ∃ rb ∈ fsDomain M β,
            ((∀ z ∈ rb, z ∈ r ∧ ∃ γ ∈ β, ∃ ξ ∈ aleph1In M, z = ZFSet.pair γ ξ) ∧
             (∀ z ∈ r, (∃ γ ∈ β, ∃ ξ ∈ aleph1In M, z = ZFSet.pair γ ξ) → z ∈ rb)) ∧
            ZFSet.pair u rb ∈ fsIterLe M book β) ∨
        (∀ v ∈ fsDomain M β,
          ¬ (ZFSet.pair v u ∈ fsIterLe M book β ∧
             ZFSet.pair v (restrict q β) ∈ fsIterLe M book β)))
        (fsDomain M β) := by
      ext u; simp only [E, ZFSet.mem_sep]
      refine and_congr_right fun _ => or_congr_left (exists_congr fun r =>
        and_congr_right fun _ => and_congr_right fun hrq => ?_)
      have hrα : r ∈ fsDomain M α := (ZFSet.pair_mem_prod.mp (Pα.le_subset hrq)).1
      constructor
      · intro hule
        refine ⟨restrict r β, restrict_mem_fsDomain hαM hβM hβSubα hrα,
          ⟨fun z hz => by
            obtain ⟨hzr, γ, hγβ, ξ, rfl⟩ := mem_restrict.mp hz
            exact ⟨hzr, γ, hγβ, ξ,
              (ZFSet.pair_mem_prod.mp (((mem_fsDomain hαM).mp hrα).2.1 hzr)).2, rfl⟩,
           fun z hzr ⟨γ, hγβ, ξ, _, hzeq⟩ => mem_restrict.mpr ⟨hzr, γ, hγβ, ξ, hzeq⟩⟩, hule⟩
      · rintro ⟨rb, _, ⟨h1, h2⟩, hule⟩
        have hrbEq : rb = restrict r β := by
          ext z; constructor
          · intro hz; obtain ⟨hzr, γ, hγβ, ξ, _, rfl⟩ := h1 z hz
            exact mem_restrict.mpr ⟨hzr, γ, hγβ, ξ, rfl⟩
          · intro hz; obtain ⟨hzr, γ, hγβ, ξ, rfl⟩ := mem_restrict.mp hz
            exact h2 _ hzr ⟨γ, hγβ, ξ,
              (ZFSet.pair_mem_prod.mp (((mem_fsDomain hαM).mp hrα).2.1 hzr)).2, rfl⟩
        exact hrbEq ▸ hule
    rw [hEq]
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) Pβ.P_mem
  have hEDense : Pβ.IsDense E := by
    intro w hw
    by_cases hComp : ∃ v ∈ fsDomain M β,
        ZFSet.pair v w ∈ fsIterLe M book β ∧
        ZFSet.pair v (restrict q β) ∈ fsIterLe M book β
    · obtain ⟨v, hvβ, hvw, hvq⟩ := hComp
      obtain ⟨hq'α, hRestrQ', _, hq'q⟩ := fsIter_compat_of_le_restrict hα hβ hβSubα hq hvβ hvq
      obtain ⟨r, hrD, hrq'⟩ := hDDense (v ∪ (q \ restrict q β)) hq'α
      have hrq : Pα.Le r q := Pα.le_trans hrq' hq'q
      have hrβ : restrict r β ∈ fsDomain M β :=
        restrict_mem_fsDomain hαM hβM hβSubα hrq.mem_left
      have hrrβ : ZFSet.pair (restrict r β) v ∈ fsIterLe M book β := by
        have h1 := fsIter_le_restrict hα hβ hβSubα hrq'
        rwa [hRestrQ'] at h1
      exact ⟨restrict r β, ZFSet.mem_sep.mpr ⟨hrβ, Or.inl ⟨r, hrD, hrq, Pβ.le_refl _ hrβ⟩⟩,
        Pβ.le_trans hrrβ hvw⟩
    · exact ⟨w, ZFSet.mem_sep.mpr ⟨hw, Or.inr fun v hv ⟨h1, h2⟩ => hComp ⟨v, hv, h1, h2⟩⟩,
        Pβ.le_refl w hw⟩
  obtain ⟨u, huK, huE⟩ := hK.meets_dense E hEM hEDense
  rcases (ZFSet.mem_sep.mp huE).2 with ⟨r, hrD, hrq, hule⟩ | hIncomp
  · have hrβ : restrict r β ∈ fsDomain M β :=
      restrict_mem_fsDomain hαM hβM hβSubα (ZFSet.pair_mem_prod.mp (Pα.le_subset hrq)).1
    exact ⟨r, hrD, hrq, hK.toIsFilter.upward huK hrβ hule⟩
  · obtain ⟨v, hvK, hvu, hvq⟩ := hK.toIsFilter.directed huK hqK
    exact (hIncomp v (hK.toIsFilter.subset hvK) ⟨hvu, hvq⟩).elim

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
      p₀ ∈ K' ∧ { p | p ∈ K' ∧ p ∈ fsDomain M.carrier β } = K := by
  let Pα := fsIterPoset M.carrier book hBookM hBookFunc α hα
  let Pβ := fsIterPoset M.carrier book hBookM hBookFunc β hβ
  have hαM : α ∈ M.carrier := by
    rcases ZFSet.mem_insert_iff.mp hα with rfl | h
    · exact aleph2In_mem
    · exact TransitiveModel.trans aleph2In_mem h
  have hβM : β ∈ M.carrier := by
    rcases ZFSet.mem_insert_iff.mp hβ with rfl | h
    · exact aleph2In_mem
    · exact TransitiveModel.trans aleph2In_mem h
  classical
  have : Nonempty M.carrier := ⟨⟨∅, TransitiveModel.empty_mem M.carrier⟩⟩
  have : Countable M.carrier := M.countable.to_subtype
  obtain ⟨enum, henum⟩ := exists_surjective_nat M.carrier
  let step1 : ℕ → ZFSet.{u} → ZFSet.{u} := fun n q =>
    if h : (enum n).val ∈ K ∧ q ∈ fsDomain M.carrier α ∧ restrict q β ∈ K then
      Classical.choose (hK.toIsFilter.directed h.1 h.2.2) ∪ (q \ restrict q β)
    else q
  let step : ℕ → ZFSet.{u} → ZFSet.{u} := fun n q =>
    let q₁ := step1 n q
    if h : Pα.IsDense (enum n).val ∧ q₁ ∈ fsDomain M.carrier α ∧ restrict q₁ β ∈ K then
      Classical.choose (fsIter_extend_step_dense hBookM hBookFunc hα hβ hβSubα hK
        h.2.1 h.2.2 (enum n).prop h.1)
    else q₁
  let seq : ℕ → ZFSet.{u} := Nat.rec p₀ step
  have hStep1Inv : ∀ n q, q ∈ fsDomain M.carrier α → restrict q β ∈ K →
      step1 n q ∈ fsDomain M.carrier α ∧ restrict (step1 n q) β ∈ K ∧ Pα.Le (step1 n q) q := by
    intro n q hq hqK; dsimp only [step1]
    split_ifs with h
    · have hu := Classical.choose_spec (hK.toIsFilter.directed h.1 h.2.2)
      obtain ⟨hrα, hRestrR, _, hrq⟩ := fsIter_compat_of_le_restrict hα hβ hβSubα
        h.2.1 (hK.toIsFilter.subset hu.1) hu.2.2
      exact ⟨hrα, by rw [hRestrR]; exact hu.1, hrq⟩
    · exact ⟨hq, hqK, Pα.le_refl q hq⟩
  have hInv : ∀ n, seq n ∈ fsDomain M.carrier α ∧ restrict (seq n) β ∈ K := by
    intro n; induction n with
    | zero => exact ⟨hp₀, hp₀K⟩
    | succ n ih =>
      change step n (seq n) ∈ fsDomain M.carrier α ∧ restrict (step n (seq n)) β ∈ K
      dsimp only [step]
      have h1 := hStep1Inv n (seq n) ih.1 ih.2
      split_ifs with hd
      · have hr := Classical.choose_spec
          (fsIter_extend_step_dense hBookM hBookFunc hα hβ hβSubα hK
            hd.2.1 hd.2.2 (enum n).prop hd.1)
        exact ⟨hr.2.1.mem_left, hr.2.2⟩
      · exact ⟨h1.1, h1.2.1⟩
  have hStepLe : ∀ n, Pα.Le (seq (n + 1)) (seq n) := by
    intro n; change Pα.Le (step n (seq n)) (seq n); dsimp only [step]
    have h1 := hStep1Inv n (seq n) (hInv n).1 (hInv n).2
    split_ifs with hd
    · exact Pα.le_trans
        (Classical.choose_spec (fsIter_extend_step_dense hBookM hBookFunc hα hβ hβSubα hK
          hd.2.1 hd.2.2 (enum n).prop hd.1)).2.1 h1.2.2
    · exact h1.2.2
  have hMono : ∀ {m n}, m ≤ n → Pα.Le (seq n) (seq m) := by
    intro m n hmn; induction hmn with
    | refl => exact Pα.le_refl (seq m) (hInv m).1
    | @step k _ ih => exact Pα.le_trans (hStepLe k) ih
  let K' : Set ZFSet.{u} := { t | t ∈ fsDomain M.carrier α ∧ ∃ n, Pα.Le (seq n) t }
  refine ⟨K', ⟨⟨fun t ht => ht.1, ⟨Pα.one_mem_P, 0, Pα.le_one p₀ hp₀⟩,
    fun p q hp hqP hpq => ⟨hqP, let ⟨n, hn⟩ := hp.2; ⟨n, Pα.le_trans hn hpq⟩⟩,
    fun p q hp hq => by
      obtain ⟨m, hm⟩ := hp.2; obtain ⟨n, hn⟩ := hq.2
      exact ⟨seq (max m n), ⟨(hInv (max m n)).1, max m n, Pα.le_refl _ (hInv _).1⟩,
        Pα.le_trans (hMono (le_max_left m n)) hm,
        Pα.le_trans (hMono (le_max_right m n)) hn⟩⟩,
    fun D hDM hDDense => by
      obtain ⟨n, hn⟩ := henum ⟨D, hDM⟩
      have hVal : (enum n).val = D := congrArg Subtype.val hn
      have h1 := hStep1Inv n (seq n) (hInv n).1 (hInv n).2
      refine ⟨seq (n + 1), ⟨(hInv (n + 1)).1, n + 1, Pα.le_refl _ (hInv (n + 1)).1⟩, ?_⟩
      change step n (seq n) ∈ D; dsimp only [step]
      split_ifs with hd
      · exact hVal ▸ (Classical.choose_spec
          (fsIter_extend_step_dense hBookM hBookFunc hα hβ hβSubα hK
            hd.2.1 hd.2.2 (enum n).prop hd.1)).1
      · exact (hd ⟨hVal.symm ▸ hDDense, h1.1, h1.2.1⟩).elim⟩,
    ⟨hp₀, 0, Pα.le_refl p₀ hp₀⟩, ?_⟩
  ext k; simp only [Set.mem_ofPred_eq]
  constructor
  · rintro ⟨⟨_, n, hn⟩, hkβ⟩
    have h1 := fsIter_le_restrict hα hβ hβSubα hn
    rw [restrict_eq_self_of_mem_fsDomain hβM hkβ] at h1
    exact hK.toIsFilter.upward (hInv n).2 hkβ h1
  · intro hkK
    have hkβ : k ∈ fsDomain M.carrier β := hK.toIsFilter.subset hkK
    have hkM : k ∈ M.carrier := TransitiveModel.trans Pβ.P_mem hkβ
    obtain ⟨n, hn⟩ := henum ⟨k, hkM⟩
    have hVal : (enum n).val = k := congrArg Subtype.val hn
    refine ⟨⟨fsDomain_mono hβM hαM hβSubα hkβ, n + 1, ?_⟩, hkβ⟩
    change Pα.Le (step n (seq n)) k; dsimp only [step]
    have hq1k : Pα.Le (step1 n (seq n)) k := by
      dsimp only [step1]
      split_ifs with h
      · have hu := Classical.choose_spec (hK.toIsFilter.directed h.1 h.2.2)
        obtain ⟨_, _, hru, _⟩ := fsIter_compat_of_le_restrict hα hβ hβSubα
          h.2.1 (hK.toIsFilter.subset hu.1) hu.2.2
        exact Pα.le_trans hru
          ((fsIter_le_iff_of_mem hα hβ hβSubα (hK.toIsFilter.subset hu.1) hkβ).mpr (hVal ▸ hu.2.1))
      · exact (h ⟨hVal.symm ▸ hkK, (hInv n).1, (hInv n).2⟩).elim
    split_ifs with hd
    · exact Pα.le_trans
        (Classical.choose_spec (fsIter_extend_step_dense hBookM hBookFunc hα hβ hβSubα hK
          hd.2.1 hd.2.2 (enum n).prop hd.1)).2.1 hq1k
    · exact hq1k

/-! ### Section 3: Semantic Equivalence and CCC Preservation (`fsIter_hasCCC`) -/

/-- Every set `a ∈ M` is in bijection with some ordinal `θ ∈ M` inside `M`. -/
theorem exists_hasBijectionIn_ordinal {a : ZFSet.{u}} (ha : a ∈ M) :
    ∃ θ ∈ M, ZFSet.IsOrdinal θ ∧ HasBijectionIn M θ a := by
  obtain ⟨γ, hγM, hγOrd, e, heM, heFunc, heSurj⟩ := TransitiveModel.choice ha
  obtain ⟨f, hfM, hfInj⟩ := hasInjectionIn_of_hasSurjectionIn ha hγM ⟨e, heM, heFunc, heSurj⟩
  let S := ran f
  have hSM : S ∈ M := ran_mem hfM
  have hSSub : S ⊆ γ := fun y hy => by
    obtain ⟨x, hxy⟩ := mem_ran.mp hy; exact (ZFSet.pair_mem_prod.mp (hfInj.1.1 hxy)).2
  have hSExt : IsExtensionalIn {z | z ∈ S} := fun x hx y hy hEq => by
    rcases ZFSet.IsOrdinal.mem_trichotomous (hγOrd.mem (hSSub hx)) (hγOrd.mem (hSSub hy)) with
      hlt | heq | hgt
    · exact (ZFSet.mem_irrefl x ((hEq x hx).mpr hlt)).elim
    · exact heq
    · exact (ZFSet.mem_irrefl y ((hEq y hy).mp hgt)).elim
  have hColM := mostowskiCollapseGraph_mem (M := M) hSM
  let col := mostowskiCollapseGraph S
  let θ := ran col
  have hθM : θ ∈ M := ran_mem hColM
  have hColMem : ∀ p, p ∈ col ↔ ∃ x ∈ S, p = ZFSet.pair x (mostowskiCollapse {z | z ∈ S} x) := by
    intro p; simp only [col, mostowskiCollapseGraph, mem_wfRecGraph]
    exact exists_congr fun x => and_congr_right fun _ => by rw [wfRec_collapseStep_eq S x]
  have hColOrd : ∀ x ∈ S, ZFSet.IsOrdinal (mostowskiCollapse {z | z ∈ S} x) := by
    intro x hx
    refine ZFSet.mem_wf.induction
      (C := fun y => y ∈ S → ZFSet.IsOrdinal (mostowskiCollapse {z | z ∈ S} y))
      x (fun y ih hy => ?_) hx
    refine ZFSet.isOrdinal_iff_forall_mem_isOrdinal.mpr ⟨fun a ha b hb => ?_, fun a ha => ?_⟩
    · obtain ⟨u, huS, huy, rfl⟩ := mem_mostowskiCollapse.mp ha
      obtain ⟨v, hvS, hvu, rfl⟩ := mem_mostowskiCollapse.mp hb
      exact mem_mostowskiCollapse.mpr
        ⟨v, hvS, (hγOrd.mem (hSSub hy)).isTransitive _ huy hvu, rfl⟩
    · obtain ⟨u, huS, huy, rfl⟩ := mem_mostowskiCollapse.mp ha; exact ih u huy huS
  have hθOrd : ZFSet.IsOrdinal θ := by
    refine ZFSet.isOrdinal_iff_forall_mem_isOrdinal.mpr ⟨fun a ha b hb => ?_, fun a ha => ?_⟩
    · obtain ⟨x, hx⟩ := mem_ran.mp ha
      obtain ⟨x', hx'S, hp⟩ := (hColMem _).mp hx; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      obtain ⟨y, hyS, _, rfl⟩ := mem_mostowskiCollapse.mp hb
      exact mem_ran.mpr ⟨y, (hColMem _).mpr ⟨y, hyS, rfl⟩⟩
    · obtain ⟨x, hx⟩ := mem_ran.mp ha
      obtain ⟨x', hx'S, hp⟩ := (hColMem _).mp hx; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      exact hColOrd x hx'S
  -- Combine `col⁻¹ : θ ↔ S` and `f⁻¹ : S ↔ a` into `g : θ ↔ a`.
  let g := ZFSet.sep (fun pr => ∃ ξ ∈ θ, ∃ x ∈ a, pr = ZFSet.pair ξ x ∧
      ∃ y ∈ S, ZFSet.pair x y ∈ f ∧ ZFSet.pair y ξ ∈ col) (ZFSet.prod θ a)
  have hgM : g ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ ξ ∈ ρ 1, ∃ x ∈ ρ 2, ρ 0 = ZFSet.pair ξ x ∧
          ∃ y ∈ ρ 3, ZFSet.pair x y ∈ ρ 4 ∧ ZFSet.pair y ξ ∈ ρ 5) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex 5 ((PureDelta0.pair_mem 1 0 7).and (PureDelta0.pair_mem 0 2 8)))))
    have hD1 := hRaw.toDefinable1 (M := M) [θ, a, S, f, col] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem hθM ha)
  have hgFunc : ZFSet.IsFunc θ a g := by
    refine ⟨fun pr hpr => (ZFSet.mem_sep.mp hpr).1, fun ξ hξ => ?_⟩
    obtain ⟨y, hycol⟩ := mem_ran.mp hξ
    obtain ⟨y', hy'S, hp⟩ := (hColMem _).mp hycol; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    obtain ⟨x, hxy⟩ := mem_ran.mp hy'S
    have hxa : x ∈ a := (ZFSet.pair_mem_prod.mp (hfInj.1.1 hxy)).1
    refine ⟨x, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, hxa⟩,
      _, hξ, x, hxa, rfl, y, hy'S, hxy, hycol⟩, fun x' hx' => ?_⟩
    obtain ⟨_, _, _, _, _, hp', y'', hy''S, hx'y'', hy''col⟩ := ZFSet.mem_sep.mp hx'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
    obtain ⟨y₂, hy₂S, hp₂⟩ := (hColMem _).mp hy''col; obtain ⟨rfl, hEqC⟩ := ZFSet.pair_inj.mp hp₂
    have hyEq : y'' = y := mostowskiCollapse_injOn hSExt hy₂S hy'S hEqC.symm
    exact hfInj.2 x' (ZFSet.pair_mem_prod.mp (hfInj.1.1 hx'y'')).1 x hxa y (hSSub hy'S)
      (hyEq ▸ hx'y'') hxy
  refine ⟨θ, hθM, hθOrd, g, hgM, ⟨hgFunc, fun ξ₁ _ ξ₂ _ x _ h1 h2 => ?_⟩, hgFunc, fun x hxa => ?_⟩
  · obtain ⟨_, _, _, _, _, hp1, y₁, _, hxy₁, hy₁col⟩ := ZFSet.mem_sep.mp h1
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1
    obtain ⟨_, _, _, _, _, hp2, y₂, _, hxy₂, hy₂col⟩ := ZFSet.mem_sep.mp h2
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2
    have hyEq : y₁ = y₂ := (isFunction_of_isFunc hfInj.1).2 x y₁ y₂ hxy₁ hxy₂
    obtain ⟨_, _, hp1'⟩ := (hColMem _).mp hy₁col; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1'
    obtain ⟨_, _, hp2'⟩ := (hColMem _).mp hy₂col; obtain ⟨hEqY, rfl⟩ := ZFSet.pair_inj.mp hp2'
    rw [hyEq, hEqY]
  · obtain ⟨y, hxy, _⟩ := hfInj.1.2 x hxa
    have hyS : y ∈ S := mem_ran.mpr ⟨x, hxy⟩
    have hcol : ZFSet.pair y (mostowskiCollapse {z | z ∈ S} y) ∈ col :=
      (hColMem _).mpr ⟨y, hyS, rfl⟩
    have hξθ : mostowskiCollapse {z | z ∈ S} y ∈ θ := mem_ran.mpr ⟨y, hcol⟩
    exact ⟨_, hξθ, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξθ, hxa⟩,
      _, hξθ, x, hxa, rfl, y, hyS, hxy, hcol⟩⟩

/-- Every uncountable set `a ∈ M` receives an injection from `ω₁^M` inside `M`. -/
theorem hasInjectionIn_aleph1_of_not_isCountableIn {a : ZFSet.{u}} (ha : a ∈ M)
    (hUnc : ¬ IsCountableIn M a) : HasInjectionIn M (aleph1In M) a := by
  obtain ⟨θ, hθM, hθOrd, hBij⟩ := exists_hasBijectionIn_ordinal (M := M) ha
  have hSub : aleph1In M ⊆ θ := by
    rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph1In (M := M)) hθOrd with hlt | rfl | hgt
    · exact fun ξ hξ => hθOrd.isTransitive _ hlt hξ
    · exact fun _ h => h
    · obtain ⟨b, hbM, hbBij⟩ := hasBijectionIn_symm hθM ha hBij
      exact (hUnc (isCountableIn_of_hasInjectionIn ha hθM ⟨b, hbM, hbBij.1⟩
        (isCountableIn_of_mem_aleph1In hgt))).elim
  obtain ⟨f, hfM, hfBij⟩ := hBij
  exact hasInjectionIn_trans aleph1In_mem hθM ha
    (hasInjectionIn_of_subset aleph1In_mem hSub) ⟨f, hfM, hfBij.1⟩

/-- Evaluation of a nice binary relation name `F ∈ fsNicePreorders M` by a generic set `GSet`. -/
def fsEvalRel (M : Set ZFSet.{u}) [TransitiveModel M] (F GSet : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun z => ∃ t ∈ apply F z, t ∈ GSet) (ZFSet.prod (aleph1In M) (aleph1In M))

/-- Evaluation of a nice subset name `g ∈ fsCntFuns M` by a generic set `GSet`. -/
def fsEvalSet (M : Set ZFSet.{u}) [TransitiveModel M] (g GSet : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun ξ => ∃ t ∈ apply g ξ, t ∈ GSet) (aleph1In M)

theorem mem_fsEvalRel {F GSet ξ η : ZFSet.{u}} :
    ZFSet.pair ξ η ∈ fsEvalRel M F GSet ↔
      ξ ∈ aleph1In M ∧ η ∈ aleph1In M ∧ ∃ t ∈ apply F (ZFSet.pair ξ η), t ∈ GSet := by
  simp only [fsEvalRel, ZFSet.mem_sep, ZFSet.pair_mem_prod, and_assoc]

theorem mem_fsEvalSet {g GSet ξ : ZFSet.{u}} :
    ξ ∈ fsEvalSet M g GSet ↔ ξ ∈ aleph1In M ∧ ∃ t ∈ apply g ξ, t ∈ GSet := by
  simp only [fsEvalSet, ZFSet.mem_sep]

/-- `fsEvalRel M F GSet` belongs to any transitive extension `N ⊇ M` containing `GSet`. -/
theorem fsEvalRel_mem_ext {N : Set ZFSet.{u}} [TransitiveModel N]
    (hSub : M ⊆ N) {F GSet : ZFSet.{u}} (hFN : F ∈ fsNicePreorders M) (hGM : GSet ∈ N) :
    fsEvalRel M F GSet ∈ N := by
  have hω1M : aleph1In M ∈ M := aleph1In_mem
  have hω1N : aleph1In M ∈ N := hSub hω1M
  have hFM : F ∈ M := TransitiveModel.trans fsNicePreorders_mem hFN
  have hFFunc := ((TransitiveModel.mem_funsIn (TransitiveModel.prod_mem hω1M hω1M)
    (cntSubsetsIn_mem (fsDomain_mem aleph2In_mem))).mp hFN).2
  have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ S ∈ ran (ρ 1), ZFSet.pair (ρ 0) S ∈ ρ 1 ∧ ∃ t ∈ S, t ∈ ρ 2) :=
    PureDelta0.bex_ran 1 ((PureDelta0.pair_mem 1 0 2).and
      (PureDelta0.bex 0 (PureDelta0.mem 0 4)))
  have hD1 := hRaw.toDefinable1 (M := N) [F, GSet] (fun z hz => by
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
    rcases hz with rfl | rfl
    · exact hSub hFM
    · exact hGM)
  have hEq : fsEvalRel M F GSet = ZFSet.sep (fun z =>
      ∃ S ∈ ran F, ZFSet.pair z S ∈ F ∧ ∃ t ∈ S, t ∈ GSet)
      (ZFSet.prod (aleph1In M) (aleph1In M)) := by
    ext z; simp only [fsEvalRel, ZFSet.mem_sep]
    refine and_congr_right fun hz => ?_
    have hFapp := pair_apply_mem (isFunction_of_isFunc hFFunc)
      ((dom_eq_of_isFunc hFFunc).symm ▸ hz)
    exact ⟨fun ⟨t, htF, htG⟩ => ⟨apply F z, mem_ran.mpr ⟨_, hFapp⟩, hFapp, t, htF, htG⟩,
      fun ⟨S, _, hzS, t, htS, htG⟩ =>
        ⟨t, ((isFunction_of_isFunc hFFunc).2 z S _ hzS hFapp) ▸ htS, htG⟩⟩
  rw [hEq]
  exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
    simp only [envCons_zero, envCons_succ, envOfList,
      List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem hω1N hω1N)

/-- `fsEvalSet M g GSet` belongs to any transitive extension `N ⊇ M` containing `GSet`. -/
theorem fsEvalSet_mem_ext {N : Set ZFSet.{u}} [TransitiveModel N]
    (hSub : M ⊆ N) {g GSet : ZFSet.{u}} (hg : g ∈ fsCntFuns M) (hGM : GSet ∈ N) :
    fsEvalSet M g GSet ∈ N := by
  have hω1M : aleph1In M ∈ M := aleph1In_mem
  have hω1N : aleph1In M ∈ N := hSub hω1M
  have hgM : g ∈ M := TransitiveModel.trans fsCntFuns_mem hg
  have hgFunc := ((TransitiveModel.mem_funsIn hω1M
    (cntSubsetsIn_mem (fsDomain_mem aleph2In_mem))).mp hg).2
  have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ S ∈ ran (ρ 1), ZFSet.pair (ρ 0) S ∈ ρ 1 ∧ ∃ t ∈ S, t ∈ ρ 2) :=
    PureDelta0.bex_ran 1 ((PureDelta0.pair_mem 1 0 2).and
      (PureDelta0.bex 0 (PureDelta0.mem 0 4)))
  have hD1 := hRaw.toDefinable1 (M := N) [g, GSet] (fun z hz => by
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
    rcases hz with rfl | rfl
    · exact hSub hgM
    · exact hGM)
  have hEq : fsEvalSet M g GSet = ZFSet.sep (fun ξ =>
      ∃ S ∈ ran g, ZFSet.pair ξ S ∈ g ∧ ∃ t ∈ S, t ∈ GSet) (aleph1In M) := by
    ext ξ; simp only [fsEvalSet, ZFSet.mem_sep]
    refine and_congr_right fun hξ => ?_
    have hgapp := pair_apply_mem (isFunction_of_isFunc hgFunc)
      ((dom_eq_of_isFunc hgFunc).symm ▸ hξ)
    exact ⟨fun ⟨t, htg, htG⟩ => ⟨apply g ξ, mem_ran.mpr ⟨_, hgapp⟩, hgapp, t, htg, htG⟩,
      fun ⟨S, _, hξS, t, htS, htG⟩ =>
        ⟨t, ((isFunction_of_isFunc hgFunc).2 ξ S _ hξS hgapp) ▸ htS, htG⟩⟩
  rw [hEq]
  exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
    simp only [envCons_zero, envCons_succ, envOfList,
      List.getD_cons_zero, List.getD_cons_succ]) hω1N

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
          (genericSet (fsIterPoset M.carrier book hBookM hBookFunc α hα) K) := by
  let Pα := fsIterPoset M.carrier book hBookM hBookFunc α hα
  have hFM : F ∈ M.carrier := TransitiveModel.trans fsNicePreorders_mem hFN
  have hFFunc := ((TransitiveModel.mem_funsIn
    (TransitiveModel.prod_mem aleph1In_mem aleph1In_mem)
    (cntSubsetsIn_mem (fsDomain_mem aleph2In_mem))).mp hFN).2
  have hSM : apply F (ZFSet.pair ξ η) ∈ M.carrier :=
    TransitiveModel.trans (cntSubsetsIn_mem (fsDomain_mem aleph2In_mem))
      (ZFSet.pair_mem_prod.mp (hFFunc.1 (pair_apply_mem (isFunction_of_isFunc hFFunc)
        ((dom_eq_of_isFunc hFFunc).symm ▸ ZFSet.pair_mem_prod.mpr ⟨hξ, hη⟩)))).2
  constructor
  · intro hMem K hK hpK
    let S := apply F (ZFSet.pair ξ η)
    let D := ZFSet.sep (fun r =>
        (∃ t ∈ S, t ∈ Pα.P ∧ ZFSet.pair r t ∈ Pα.le) ∨
        (∀ u ∈ Pα.P, ¬ (ZFSet.pair u r ∈ Pα.le ∧ ZFSet.pair u p ∈ Pα.le))) Pα.P
    have hDM : D ∈ M.carrier := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          (∃ t ∈ ρ 1, t ∈ ρ 2 ∧ ZFSet.pair (ρ 0) t ∈ ρ 3) ∨
          (∀ u ∈ ρ 2, ¬ (ZFSet.pair u (ρ 0) ∈ ρ 3 ∧ ZFSet.pair u (ρ 4) ∈ ρ 3))) :=
        (PureDelta0.bex 1 ((PureDelta0.mem 0 3).and (PureDelta0.pair_mem 1 0 4))).or
        (PureDelta0.ball 2 (((PureDelta0.pair_mem 0 1 4).and (PureDelta0.pair_mem 0 5 4)).not))
      have hD1 := hRaw.toDefinable1 (M := M.carrier) [S, Pα.P, Pα.le, p] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl
        · exact hSM
        · exact Pα.P_mem
        · exact Pα.le_mem
        · exact TransitiveModel.trans Pα.P_mem hp)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList,
          List.getD_cons_zero, List.getD_cons_succ]) Pα.P_mem
    have hDDense : Pα.IsDense D := by
      intro w hw
      by_cases hComp : ∃ u ∈ Pα.P, ZFSet.pair u w ∈ Pα.le ∧ ZFSet.pair u p ∈ Pα.le
      · obtain ⟨u, huP, huw, hup⟩ := hComp
        obtain ⟨r, hrP, hru, t, htS, htP, hrt⟩ := hMem u huP hup
        exact ⟨r, ZFSet.mem_sep.mpr ⟨hrP, Or.inl ⟨t, htS, htP, hrt⟩⟩, Pα.le_trans hru huw⟩
      · exact ⟨w, ZFSet.mem_sep.mpr ⟨hw, Or.inr fun u hu ⟨h1, h2⟩ => hComp ⟨u, hu, h1, h2⟩⟩,
          Pα.le_refl w hw⟩
    obtain ⟨r, hrK, hrD⟩ := hK.meets_dense D hDM hDDense
    rcases (ZFSet.mem_sep.mp hrD).2 with ⟨t, htS, htP, hrt⟩ | hIncomp
    · exact mem_fsEvalRel.mpr ⟨hξ, hη, t, htS,
        (mem_genericSet hK.toIsFilter.subset).mpr (hK.toIsFilter.upward hrK htP hrt)⟩
    · obtain ⟨u, huK, hur, hup⟩ := hK.toIsFilter.directed hrK hpK
      exact (hIncomp u (hK.toIsFilter.subset huK) ⟨hur, hup⟩).elim
  · intro hAll q hqP hqp
    obtain ⟨K, hK, hqK⟩ := exists_generic M Pα hqP
    have hpK : p ∈ K := hK.toIsFilter.upward hqK hp hqp
    obtain ⟨_, _, t, htS, htG⟩ := mem_fsEvalRel.mp (hAll K hK hpK)
    have htK : t ∈ K := (mem_genericSet hK.toIsFilter.subset).mp htG
    obtain ⟨r, hrK, hrq, hrt⟩ := hK.toIsFilter.directed hqK htK
    exact ⟨r, hK.toIsFilter.subset hrK, hrq, t, htS, hK.toIsFilter.subset htK, hrt⟩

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
  let Pα := fsIterPoset M.carrier book hBookM hBookFunc α hα
  have hgFunc := ((TransitiveModel.mem_funsIn aleph1In_mem
    (cntSubsetsIn_mem (fsDomain_mem aleph2In_mem))).mp hg).2
  have hSM : apply g ξ ∈ M.carrier :=
    TransitiveModel.trans (cntSubsetsIn_mem (fsDomain_mem aleph2In_mem))
      (ZFSet.pair_mem_prod.mp (hgFunc.1 (pair_apply_mem (isFunction_of_isFunc hgFunc)
        ((dom_eq_of_isFunc hgFunc).symm ▸ hξ)))).2
  constructor
  · intro hMem K hK hpK
    let S := apply g ξ
    let D := ZFSet.sep (fun r =>
        (∃ t ∈ S, t ∈ Pα.P ∧ ZFSet.pair r t ∈ Pα.le) ∨
        (∀ u ∈ Pα.P, ¬ (ZFSet.pair u r ∈ Pα.le ∧ ZFSet.pair u p ∈ Pα.le))) Pα.P
    have hDM : D ∈ M.carrier := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          (∃ t ∈ ρ 1, t ∈ ρ 2 ∧ ZFSet.pair (ρ 0) t ∈ ρ 3) ∨
          (∀ u ∈ ρ 2, ¬ (ZFSet.pair u (ρ 0) ∈ ρ 3 ∧ ZFSet.pair u (ρ 4) ∈ ρ 3))) :=
        (PureDelta0.bex 1 ((PureDelta0.mem 0 3).and (PureDelta0.pair_mem 1 0 4))).or
        (PureDelta0.ball 2 (((PureDelta0.pair_mem 0 1 4).and (PureDelta0.pair_mem 0 5 4)).not))
      have hD1 := hRaw.toDefinable1 (M := M.carrier) [S, Pα.P, Pα.le, p] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl
        · exact hSM
        · exact Pα.P_mem
        · exact Pα.le_mem
        · exact TransitiveModel.trans Pα.P_mem hp)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList,
          List.getD_cons_zero, List.getD_cons_succ]) Pα.P_mem
    have hDDense : Pα.IsDense D := by
      intro w hw
      by_cases hComp : ∃ u ∈ Pα.P, ZFSet.pair u w ∈ Pα.le ∧ ZFSet.pair u p ∈ Pα.le
      · obtain ⟨u, huP, huw, hup⟩ := hComp
        obtain ⟨r, hrP, hru, t, htS, htP, hrt⟩ := hMem u huP hup
        exact ⟨r, ZFSet.mem_sep.mpr ⟨hrP, Or.inl ⟨t, htS, htP, hrt⟩⟩, Pα.le_trans hru huw⟩
      · exact ⟨w, ZFSet.mem_sep.mpr ⟨hw, Or.inr fun u hu ⟨h1, h2⟩ => hComp ⟨u, hu, h1, h2⟩⟩,
          Pα.le_refl w hw⟩
    obtain ⟨r, hrK, hrD⟩ := hK.meets_dense D hDM hDDense
    rcases (ZFSet.mem_sep.mp hrD).2 with ⟨t, htS, htP, hrt⟩ | hIncomp
    · exact mem_fsEvalSet.mpr ⟨hξ, t, htS,
        (mem_genericSet hK.toIsFilter.subset).mpr (hK.toIsFilter.upward hrK htP hrt)⟩
    · obtain ⟨u, huK, hur, hup⟩ := hK.toIsFilter.directed hrK hpK
      exact (hIncomp u (hK.toIsFilter.subset huK) ⟨hur, hup⟩).elim
  · intro hAll q hqP hqp
    obtain ⟨K, hK, hqK⟩ := exists_generic M Pα hqP
    have hpK : p ∈ K := hK.toIsFilter.upward hqK hp hqp
    obtain ⟨_, t, htS, htG⟩ := mem_fsEvalSet.mp (hAll K hK hpK)
    have htK : t ∈ K := (mem_genericSet hK.toIsFilter.subset).mp htG
    obtain ⟨r, hrK, hrq, hrt⟩ := hK.toIsFilter.directed hqK htK
    exact ⟨r, hK.toIsFilter.subset hrK, hrq, t, htS, hK.toIsFilter.subset htK, hrt⟩

/-- When `FSIsPreorder` holds for `F` at stage `α`, evaluating `F` by any `M`-generic filter `K`
on `P_α` produces a `ForcingPoset (M.extend P_α hK).carrier` on `(ω₁^M, fsEvalRel, ∅)`. -/
def fsStagePoset (M : CTM.{u}) {book α F : ZFSet.{u}} (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
    (hα : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier))
    (hFN : F ∈ fsNicePreorders M.carrier)
    (hPre : FSIsPreorder M.carrier α (fsIterLe M.carrier book α) F)
    {K : Set ZFSet.{u}} (hK : IsGeneric (fsIterPoset M.carrier book hBookM hBookFunc α hα) K) :
    ForcingPoset (M.extend (fsIterPoset M.carrier book hBookM hBookFunc α hα) hK).carrier where
  P := aleph1In M.carrier
  le := fsEvalRel M.carrier F
    (genericSet (fsIterPoset M.carrier book hBookM hBookFunc α hα) K)
  one := ∅
  P_mem := subset_genericExtension _ hK.toIsFilter.one_mem aleph1In_mem
  le_mem := fsEvalRel_mem_ext
    (N := (M.extend (fsIterPoset M.carrier book hBookM hBookFunc α hα) hK).carrier)
    (fun _ hx => subset_genericExtension _ hK.toIsFilter.one_mem hx) hFN
    (genericSet_mem_genericExtension _ hK.toIsFilter)
  one_mem := TransitiveModel.empty_mem _
  one_mem_P := omega_subset_alephNatIn 1 (zfNat_mem_omega 0)
  le_subset := ZFSet.sep_subset
  le_refl := fun ξ hξ =>
    (fsNameMem_iff_forall_generic M hBookM hBookFunc hα hFN
      (fsIterPoset M.carrier book hBookM hBookFunc α hα).one_mem_P hξ hξ).mp
      (hPre.1 ξ hξ) K hK hK.toIsFilter.one_mem
  le_trans := fun ξ η ζ h1 h2 => by
    let Pα := fsIterPoset M.carrier book hBookM hBookFunc α hα
    obtain ⟨hξ, hη, t₁, ht₁F, ht₁G⟩ := mem_fsEvalRel.mp h1
    obtain ⟨_, hζ, t₂, ht₂F, ht₂G⟩ := mem_fsEvalRel.mp h2
    have ht₁K : t₁ ∈ K := (mem_genericSet hK.toIsFilter.subset).mp ht₁G
    have ht₂K : t₂ ∈ K := (mem_genericSet hK.toIsFilter.subset).mp ht₂G
    obtain ⟨p, hpK, hpt₁, hpt₂⟩ := hK.toIsFilter.directed ht₁K ht₂K
    have hpP : p ∈ fsDomain M.carrier α := hK.toIsFilter.subset hpK
    have hMem1 : FSNameMem (fsDomain M.carrier α) (fsIterLe M.carrier book α) F p ξ η :=
      fun q hqP hqp => ⟨q, hqP, Pα.le_refl q hqP, t₁, ht₁F, hK.toIsFilter.subset ht₁K,
        Pα.le_trans hqp hpt₁⟩
    have hMem2 : FSNameMem (fsDomain M.carrier α) (fsIterLe M.carrier book α) F p η ζ :=
      fun q hqP hqp => ⟨q, hqP, Pα.le_refl q hqP, t₂, ht₂F, hK.toIsFilter.subset ht₂K,
        Pα.le_trans hqp hpt₂⟩
    exact (fsNameMem_iff_forall_generic M hBookM hBookFunc hα hFN hpP hξ hζ).mp
      (hPre.2.2 p hpP ξ hξ η hη ζ hζ hMem1 hMem2) K hK hpK
  le_one := fun ξ hξ =>
    (fsNameMem_iff_forall_generic M hBookM hBookFunc hα hFN
      (fsIterPoset M.carrier book hBookM hBookFunc α hα).one_mem_P hξ
      (omega_subset_alephNatIn 1 (zfNat_mem_omega 0))).mp
      (hPre.2.1 ξ hξ) K hK hK.toIsFilter.one_mem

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
        (∀ ξ η ζ, ZFSet.pair ξ η ∈ R → ZFSet.pair η ζ ∈ R → ZFSet.pair ξ ζ ∈ R) := by
  let Pα := fsIterPoset M.carrier book hBookM hBookFunc α hα
  have h01 : (∅ : ZFSet.{u}) ∈ aleph1In M.carrier := omega_subset_alephNatIn 1 (zfNat_mem_omega 0)
  constructor
  · intro hPre K hK
    let Q := fsStagePoset M hBookM hBookFunc hα hFN hPre hK
    exact ⟨Q.le_refl, Q.le_one, fun _ _ _ h1 h2 => Q.le_trans h1 h2⟩
  · intro hAll
    refine ⟨fun ξ hξ => (fsNameMem_iff_forall_generic M hBookM hBookFunc hα hFN Pα.one_mem_P
        hξ hξ).mpr fun K hK _ => (hAll K hK).1 ξ hξ,
      fun ξ hξ => (fsNameMem_iff_forall_generic M hBookM hBookFunc hα hFN Pα.one_mem_P
        hξ h01).mpr fun K hK _ => (hAll K hK).2.1 ξ hξ,
      fun p hpP ξ hξ η hη ζ hζ h1 h2 =>
        (fsNameMem_iff_forall_generic M hBookM hBookFunc hα hFN hpP hξ hζ).mpr fun K hK hpK =>
          (hAll K hK).2.2 ξ η ζ
            ((fsNameMem_iff_forall_generic M hBookM hBookFunc hα hFN hpP hξ hη).mp h1 K hK hpK)
            ((fsNameMem_iff_forall_generic M hBookM hBookFunc hα hFN hpP hη hζ).mp h2 K hK hpK)⟩

/-- Helper for `fsIter_isCCC_iff`: if `A ⊆ ω₁^M` is unbounded in `ω₁^M` and `HasCCC M P_α`, then
`A` is uncountable in `M[K]`; conversely if `A ∈ M[K]` is uncountable and `A ⊆ ω₁^M`, it is
unbounded in `ω₁^M`. -/
private theorem unbounded_aleph1_iff_not_isCountableIn_ext (M : CTM.{u})
    (poset : ForcingPoset M.carrier) (hCCC : HasCCC M.carrier poset)
    {K : Set ZFSet.{u}} (hK : IsGeneric poset K) {A : ZFSet.{u}}
    (hAM : A ∈ (M.extend poset hK).carrier) (hASub : A ⊆ aleph1In M.carrier) :
    (∀ γ ∈ aleph1In M.carrier, ∃ ξ ∈ A, γ ∈ ξ) ↔
      ¬ IsCountableIn (M.extend poset hK).carrier A := by
  let MK := (M.extend poset hK).carrier
  have hω1Eq : aleph1In MK = aleph1In M.carrier := by
    have h1 := ccc_alephNatIn_eq M poset hCCC hK 1
    simpa only [alephNatIn, aleph1In] using h1
  have hω1Ord : ZFSet.IsOrdinal (aleph1In M.carrier) := isOrdinal_aleph1In
  constructor
  · intro hUnb hCnt
    have hSU : ZFSet.sUnion A ∈ MK := TransitiveModel.sUnion_mem hAM
    have hSUCnt : IsCountableIn MK (ZFSet.sUnion A) :=
      isCountableIn_sUnion_of_isCountableIn hAM hCnt fun ξ hξ =>
        isCountableIn_of_mem_aleph1In (hω1Eq.symm ▸ hASub hξ)
    have hNe : ZFSet.sUnion A ≠ aleph1In M.carrier := fun hEq =>
      not_isCountableIn_aleph1In (M := MK) (hω1Eq ▸ hEq ▸ hSUCnt)
    have hSub : ZFSet.sUnion A ⊆ aleph1In M.carrier := fun γ hγ => by
      obtain ⟨ξ, hξA, hγξ⟩ := ZFSet.mem_sUnion.mp hγ
      exact hω1Ord.isTransitive _ (hASub hξA) hγξ
    have hEx : ∃ γ ∈ aleph1In M.carrier, γ ∉ ZFSet.sUnion A := by
      by_contra hAll; push Not at hAll
      exact hNe (ZFSet.ext fun z => ⟨fun hz => hSub hz, fun hz => hAll z hz⟩)
    obtain ⟨γ, hγ1, hγNot⟩ := hEx
    obtain ⟨ξ, hξA, hγξ⟩ := hUnb γ hγ1
    exact hγNot (ZFSet.mem_sUnion.mpr ⟨ξ, hξA, hγξ⟩)
  · intro hUnc γ hγ1
    by_contra hNo; push Not at hNo
    have hSub : A ⊆ insert γ γ := fun ξ hξA => by
      rcases ZFSet.IsOrdinal.mem_trichotomous (hω1Ord.mem (hASub hξA)) (hω1Ord.mem hγ1) with
        hlt | heq | hgt
      · exact ZFSet.mem_insert_of_mem _ hlt
      · exact heq ▸ ZFSet.mem_insert _ _
      · exact (hNo ξ hξA hgt).elim
    have hγMK : γ ∈ MK :=
      subset_genericExtension poset hK.toIsFilter.one_mem (TransitiveModel.trans aleph1In_mem hγ1)
    have hInsCnt : IsCountableIn MK (insert γ γ) :=
      isCountableIn_insert hγMK hγMK (isCountableIn_of_mem_aleph1In (hω1Eq.symm ▸ hγ1))
    exact hUnc (isCountableIn_of_subset hAM (TransitiveModel.insert_mem hγMK hγMK) hSub hInsCnt)

/-- Helper for `fsIter_isCCC_mp`: the deciding set `D = D_good ∪ D_fail1 ∪ D_fail2` lies in `M`. -/
private theorem fsIter_isCCC_decide_mem {book α F g : ZFSet.{u}}
    (hBookM : book ∈ M) (hBookFunc : ZFSet.IsFunc (aleph2In M) (fsNicePreorders M) book)
    (hα : α ∈ insert (aleph2In M) (aleph2In M))
    (hFN : F ∈ fsNicePreorders M) (hg : g ∈ fsCntFuns M) :
    let Pα := fsIterPoset M book hBookM hBookFunc α hα
    ZFSet.sep (fun p =>
      ((∀ γ ∈ aleph1In M, ∀ q ∈ Pα.P, Pα.Le q p →
          ∃ r ∈ Pα.P, Pα.Le r q ∧ ∃ ξ ∈ aleph1In M, γ ∈ ξ ∧ FSInA Pα.P Pα.le g r ξ) ∧
       (∀ ξ ∈ aleph1In M, ∀ η ∈ aleph1In M, ξ ≠ η →
          ∀ q ∈ Pα.P, Pα.Le q p → FSInA Pα.P Pα.le g q ξ → FSInA Pα.P Pα.le g q η →
            ∀ r ∈ Pα.P, Pα.Le r q → ∀ ζ ∈ aleph1In M,
              ¬ (FSNameMem Pα.P Pα.le F r ζ ξ ∧ FSNameMem Pα.P Pα.le F r ζ η))) ∨
      (∃ γ ∈ aleph1In M, ∀ r ∈ Pα.P, Pα.Le r p →
        ∀ ξ ∈ aleph1In M, γ ∈ ξ → ¬ FSInA Pα.P Pα.le g r ξ) ∨
      (∃ ξ ∈ aleph1In M, ∃ η ∈ aleph1In M, ξ ≠ η ∧
        FSInA Pα.P Pα.le g p ξ ∧ FSInA Pα.P Pα.le g p η ∧
        ∃ ζ ∈ aleph1In M, FSNameMem Pα.P Pα.le F p ζ ξ ∧ FSNameMem Pα.P Pα.le F p ζ η))
      Pα.P ∈ M := by
  let Pα := fsIterPoset M book hBookM hBookFunc α hα
  change ZFSet.sep (fun p =>
      ((∀ γ ∈ aleph1In M, ∀ q ∈ Pα.P, Pα.Le q p →
          ∃ r ∈ Pα.P, Pα.Le r q ∧ ∃ ξ ∈ aleph1In M, γ ∈ ξ ∧ FSInA Pα.P Pα.le g r ξ) ∧
       (∀ ξ ∈ aleph1In M, ∀ η ∈ aleph1In M, ξ ≠ η →
          ∀ q ∈ Pα.P, Pα.Le q p → FSInA Pα.P Pα.le g q ξ → FSInA Pα.P Pα.le g q η →
            ∀ r ∈ Pα.P, Pα.Le r q → ∀ ζ ∈ aleph1In M,
              ¬ (FSNameMem Pα.P Pα.le F r ζ ξ ∧ FSNameMem Pα.P Pα.le F r ζ η))) ∨
      (∃ γ ∈ aleph1In M, ∀ r ∈ Pα.P, Pα.Le r p →
        ∀ ξ ∈ aleph1In M, γ ∈ ξ → ¬ FSInA Pα.P Pα.le g r ξ) ∨
      (∃ ξ ∈ aleph1In M, ∃ η ∈ aleph1In M, ξ ≠ η ∧
        FSInA Pα.P Pα.le g p ξ ∧ FSInA Pα.P Pα.le g p η ∧
        ∃ ζ ∈ aleph1In M, FSNameMem Pα.P Pα.le F p ζ ξ ∧ FSNameMem Pα.P Pα.le F p ζ η))
      Pα.P ∈ M
  have hαM : α ∈ M := by
    rcases ZFSet.mem_insert_iff.mp hα with rfl | h
    · exact aleph2In_mem
    · exact TransitiveModel.trans aleph2In_mem h
  have hαSub : α ⊆ aleph2In M := by
    rcases ZFSet.mem_insert_iff.mp hα with rfl | h
    · exact fun _ h => h
    · exact fun γ hγ => isOrdinal_aleph2In.isTransitive _ h hγ
  have hω1M : aleph1In M ∈ M := aleph1In_mem
  have hP2M : fsDomain M (aleph2In M) ∈ M := fsDomain_mem aleph2In_mem
  have hgM : g ∈ M := TransitiveModel.trans fsCntFuns_mem hg
  have hDomSub (a b : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => dom (ρ a) ⊆ ρ b) :=
    PureDelta0.ball_dom a (PureDelta0.mem 0 (b + 1))
  let inA (pIdx ξIdx : ℕ) (d : ℕ) : ℕ → ℕ
    | 0 => 1 + d | 1 => 2 + d | 2 => 4 + d | 3 => pIdx | 4 => ξIdx | _ => 6 + d
  let memF (pIdx ξIdx ηIdx : ℕ) (d : ℕ) : ℕ → ℕ
    | 0 => 1 + d | 1 => 2 + d | 2 => 3 + d | 3 => pIdx | 4 => ξIdx | 5 => ηIdx | _ => 6 + d
  have hC1 : PureDelta0 _ :=
    PureDelta0.ball 5 (PureDelta0.ball 7 ((hDomSub 0 3).imp ((PureDelta0.pair_mem 0 2 4).imp
      (PureDelta0.bex 8 ((hDomSub 0 4).and ((PureDelta0.pair_mem 0 1 5).and
        (PureDelta0.bex 8 ((PureDelta0.mem 3 0).and
          (pureDelta0_fsInA.reindex (inA 1 0 4))))))))))
  have hC2 : PureDelta0 _ :=
    PureDelta0.ball 5 (PureDelta0.ball 6 ((PureDelta0.eq 1 0).not.imp
      (PureDelta0.ball 8 ((hDomSub 0 4).imp ((PureDelta0.pair_mem 0 3 5).imp
        ((pureDelta0_fsInA.reindex (inA 0 2 3)).imp
         ((pureDelta0_fsInA.reindex (inA 0 1 3)).imp
          (PureDelta0.ball 9 ((hDomSub 0 5).imp ((PureDelta0.pair_mem 0 1 6).imp
            (PureDelta0.ball 9 (((pureDelta0_fsNameMem.reindex (memF 1 0 4 5)).and
              (pureDelta0_fsNameMem.reindex (memF 1 0 3 5))).not))))))))))))
  have hF1 : PureDelta0 _ :=
    PureDelta0.bex 5 (PureDelta0.ball 7 ((hDomSub 0 3).imp ((PureDelta0.pair_mem 0 2 4).imp
      (PureDelta0.ball 7 ((PureDelta0.mem 2 0).imp
        (pureDelta0_fsInA.reindex (inA 1 0 3)).not)))))
  have hF2 : PureDelta0 _ :=
    PureDelta0.bex 5 (PureDelta0.bex 6 ((PureDelta0.eq 1 0).not.and
      ((pureDelta0_fsInA.reindex (inA 2 1 2)).and ((pureDelta0_fsInA.reindex (inA 2 0 2)).and
        (PureDelta0.bex 7 ((pureDelta0_fsNameMem.reindex (memF 3 0 2 3)).and
          (pureDelta0_fsNameMem.reindex (memF 3 0 1 3))))))))
  have hRaw := (hC1.and hC2).or (hF1.or hF2)
  have hD1 := hRaw.toDefinable1 (M := M)
    [α, Pα.le, F, g, aleph1In M, fsDomain M (aleph2In M)] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl | rfl
      · exact hαM
      · exact Pα.le_mem
      · exact TransitiveModel.trans fsNicePreorders_mem hFN
      · exact hgM
      · exact hω1M
      · exact hP2M)
  have hFFunc := ((TransitiveModel.mem_funsIn
    (TransitiveModel.prod_mem hω1M hω1M) (cntSubsetsIn_mem hP2M)).mp hFN).2
  have hgFunc' := ((TransitiveModel.mem_funsIn hω1M (cntSubsetsIn_mem hP2M)).mp hg).2
  have hDomIff : ∀ p, p ∈ Pα.P ↔ p ∈ fsDomain M (aleph2In M) ∧ dom p ⊆ α :=
    fun p => mem_fsDomain_iff_dom_subset hαM aleph2In_mem hαSub
  have hMemIff : ∀ p ξ η, ξ ∈ aleph1In M → η ∈ aleph1In M →
      (FSNameMem Pα.P Pα.le F p ξ η ↔
        ∀ q ∈ fsDomain M (aleph2In M), dom q ⊆ α → ZFSet.pair q p ∈ Pα.le →
          ∃ r ∈ fsDomain M (aleph2In M), dom r ⊆ α ∧ ZFSet.pair r q ∈ Pα.le ∧
            ∃ S ∈ ran F, ZFSet.pair (ZFSet.pair ξ η) S ∈ F ∧
              ∃ t ∈ S, t ∈ fsDomain M (aleph2In M) ∧ dom t ⊆ α ∧
                ZFSet.pair r t ∈ Pα.le) := by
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
  have hInAIff : ∀ p ξ, ξ ∈ aleph1In M →
      (FSInA Pα.P Pα.le g p ξ ↔
        ∀ q ∈ fsDomain M (aleph2In M), dom q ⊆ α → ZFSet.pair q p ∈ Pα.le →
          ∃ r ∈ fsDomain M (aleph2In M), dom r ⊆ α ∧ ZFSet.pair r q ∈ Pα.le ∧
            ∃ S ∈ ran g, ZFSet.pair ξ S ∈ g ∧
              ∃ t ∈ S, t ∈ fsDomain M (aleph2In M) ∧ dom t ⊆ α ∧
                ZFSet.pair r t ∈ Pα.le) := by
    intro p ξ hξ
    have hgapp := pair_apply_mem (isFunction_of_isFunc hgFunc')
      ((dom_eq_of_isFunc hgFunc').symm ▸ hξ)
    simp only [FSInA, hDomIff, and_imp]
    refine forall_congr' fun q => imp_congr_right fun _ => imp_congr_right fun _ =>
      imp_congr_right fun _ => exists_congr fun r =>
      ⟨fun ⟨⟨hrP, hrD⟩, hrq, t, ht, ⟨htP, htD⟩, hrt⟩ =>
        ⟨hrP, hrD, hrq, apply g ξ, mem_ran.mpr ⟨_, hgapp⟩, hgapp, t, ht, htP, htD, hrt⟩,
       fun ⟨hrP, hrD, hrq, S, _, hgS, t, ht, htP, htD, hrt⟩ =>
        ⟨⟨hrP, hrD⟩, hrq, t, ((isFunction_of_isFunc hgFunc').2 _ S _ hgS hgapp) ▸ ht,
          ⟨htP, htD⟩, hrt⟩⟩
  exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
    simp only [envCons_zero, envCons_succ, envOfList,
      List.getD_cons_zero, List.getD_cons_succ, ForcingPoset.Le]
    refine or_congr (and_congr ?_ ?_) (or_congr ?_ ?_)
    · refine forall_congr' fun γ => imp_congr_right fun _ => forall_congr' fun q => by
        rw [hDomIff, and_imp]
        refine imp_congr_right fun _ => imp_congr_right fun _ => imp_congr_right fun _ =>
          exists_congr fun r => by
          simp only [hDomIff, and_assoc]
          exact and_congr_right fun _ => and_congr_right fun _ => and_congr_right fun _ =>
            exists_congr fun ξ => and_congr_right fun hξ => and_congr_right fun _ =>
            (hInAIff r ξ hξ).symm
    · refine forall_congr' fun ξ => imp_congr_right fun hξ =>
        forall_congr' fun η => imp_congr_right fun hη => imp_congr_right fun _ =>
        forall_congr' fun q => by
        rw [hDomIff, and_imp]
        refine imp_congr_right fun _ => imp_congr_right fun _ => imp_congr_right fun _ =>
          imp_congr (hInAIff q ξ hξ).symm (imp_congr (hInAIff q η hη).symm
            (forall_congr' fun r => by
              rw [hDomIff, and_imp]
              exact imp_congr_right fun _ => imp_congr_right fun _ => imp_congr_right fun _ =>
                forall_congr' fun ζ => imp_congr_right fun hζ =>
                not_congr (and_congr (hMemIff r ζ ξ hζ hξ).symm (hMemIff r ζ η hζ hη).symm)))
    · refine exists_congr fun γ => and_congr_right fun _ => forall_congr' fun r => by
        rw [hDomIff, and_imp]
        exact imp_congr_right fun _ => imp_congr_right fun _ => imp_congr_right fun _ =>
          forall_congr' fun ξ => imp_congr_right fun hξ => imp_congr_right fun _ =>
          not_congr (hInAIff r ξ hξ).symm
    · refine exists_congr fun ξ => and_congr_right fun hξ =>
        exists_congr fun η => and_congr_right fun hη => and_congr_right fun _ =>
        and_congr (hInAIff (ρ 0) ξ hξ).symm (and_congr (hInAIff (ρ 0) η hη).symm
          (exists_congr fun ζ => and_congr_right fun hζ =>
            and_congr (hMemIff (ρ 0) ζ ξ hζ hξ).symm (hMemIff (ρ 0) ζ η hζ hη).symm))) Pα.P_mem

/-- Forward direction of `fsIter_isCCC_iff`. -/
private theorem fsIter_isCCC_mp (M : CTM.{u}) {book α F : ZFSet.{u}} (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
    (hα : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier))
    (hFN : F ∈ fsNicePreorders M.carrier)
    (hPre : FSIsPreorder M.carrier α (fsIterLe M.carrier book α) F)
    (hCCC : HasCCC M.carrier (fsIterPoset M.carrier book hBookM hBookFunc α hα))
    (hFSCCC : FSIsCCC M.carrier α (fsIterLe M.carrier book α) F) :
    ∀ (K : Set ZFSet.{u})
      (hK : IsGeneric (fsIterPoset M.carrier book hBookM hBookFunc α hα) K),
      HasCCC (M.extend (fsIterPoset M.carrier book hBookM hBookFunc α hα) hK).carrier
        (fsStagePoset M hBookM hBookFunc hα hFN hPre hK) := by
  let Pα := fsIterPoset M.carrier book hBookM hBookFunc α hα
  have hαM : α ∈ M.carrier := by
    rcases ZFSet.mem_insert_iff.mp hα with rfl | h
    · exact aleph2In_mem
    · exact TransitiveModel.trans aleph2In_mem h
  have hαSub : α ⊆ aleph2In M.carrier := by
    rcases ZFSet.mem_insert_iff.mp hα with rfl | h
    · exact fun _ h => h
    · exact fun γ hγ => isOrdinal_aleph2In.isTransitive _ h hγ
  have hω1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hP2M : fsDomain M.carrier (aleph2In M.carrier) ∈ M.carrier := fsDomain_mem aleph2In_mem
  intro K hK A hAM hAnti
  let Q := fsStagePoset M hBookM hBookFunc hα hFN hPre hK
  by_contra hUnc
  have hUnb : ∀ γ ∈ aleph1In M.carrier, ∃ ξ ∈ A, γ ∈ ξ :=
    (unbounded_aleph1_iff_not_isCountableIn_ext M Pα hCCC hK hAM hAnti.1).mpr hUnc
  obtain ⟨τ, hτM, hτName, hAeq⟩ := hAM
  obtain ⟨g, hgFuns, _, hgIff⟩ := ccc_nice_antichain_map M Pα hω1M hτM hτName
  obtain ⟨hgM, hgFunc⟩ := (TransitiveModel.mem_funsIn hω1M
    (antichainsIn_mem (M := M.carrier) (poset := Pα))).mp hgFuns
  have hgCnt : g ∈ fsCntFuns M.carrier := by
    refine (TransitiveModel.mem_funsIn hω1M (cntSubsetsIn_mem hP2M)).mpr ⟨hgM, fun pr hpr => ?_,
      hgFunc.2⟩
    obtain ⟨ξ, hξ, S, hSAnt, rfl⟩ := ZFSet.mem_prod.mp (hgFunc.1 hpr)
    obtain ⟨hSM, hSA⟩ := (mem_antichainsIn (M := M.carrier) (poset := Pα)).mp hSAnt
    exact ZFSet.pair_mem_prod.mpr ⟨hξ, (mem_cntSubsetsIn hP2M).mpr
      ⟨hSM, fun t ht => fsDomain_mono hαM aleph2In_mem hαSub (hSA.1 ht), hCCC S hSM hSA⟩⟩
  have hAeval : A = fsEvalSet M.carrier g (genericSet Pα K) := by
    ext ξ; rw [mem_fsEvalSet]
    constructor
    · intro hξA
      have hξ1 : ξ ∈ aleph1In M.carrier := hAnti.1 hξA
      obtain ⟨t, htg, htK⟩ := (hgIff ξ hξ1 K hK).mp (hAeq ▸ hξA)
      exact ⟨hξ1, t, htg, (mem_genericSet hK.toIsFilter.subset).mpr htK⟩
    · rintro ⟨hξ1, t, htg, htG⟩
      rw [← hAeq]
      exact (hgIff ξ hξ1 K hK).mpr ⟨t, htg, (mem_genericSet hK.toIsFilter.subset).mp htG⟩
  let C1 (p : ZFSet.{u}) : Prop :=
    ∀ γ ∈ aleph1In M.carrier, ∀ q ∈ Pα.P, Pα.Le q p →
      ∃ r ∈ Pα.P, Pα.Le r q ∧ ∃ ξ ∈ aleph1In M.carrier, γ ∈ ξ ∧ FSInA Pα.P Pα.le g r ξ
  let C2 (p : ZFSet.{u}) : Prop :=
    ∀ ξ ∈ aleph1In M.carrier, ∀ η ∈ aleph1In M.carrier, ξ ≠ η →
      ∀ q ∈ Pα.P, Pα.Le q p → FSInA Pα.P Pα.le g q ξ → FSInA Pα.P Pα.le g q η →
        ∀ r ∈ Pα.P, Pα.Le r q → ∀ ζ ∈ aleph1In M.carrier,
          ¬ (FSNameMem Pα.P Pα.le F r ζ ξ ∧ FSNameMem Pα.P Pα.le F r ζ η)
  let D := ZFSet.sep (fun p =>
      (C1 p ∧ C2 p) ∨
      (∃ γ ∈ aleph1In M.carrier, ∀ r ∈ Pα.P, Pα.Le r p →
        ∀ ξ ∈ aleph1In M.carrier, γ ∈ ξ → ¬ FSInA Pα.P Pα.le g r ξ) ∨
      (∃ ξ ∈ aleph1In M.carrier, ∃ η ∈ aleph1In M.carrier, ξ ≠ η ∧
        FSInA Pα.P Pα.le g p ξ ∧ FSInA Pα.P Pα.le g p η ∧
        ∃ ζ ∈ aleph1In M.carrier, FSNameMem Pα.P Pα.le F p ζ ξ ∧ FSNameMem Pα.P Pα.le F p ζ η))
    Pα.P
  have hDM : D ∈ M.carrier := fsIter_isCCC_decide_mem hBookM hBookFunc hα hFN hgCnt
  have hDDense : Pα.IsDense D := by
    intro w hw
    by_cases h1 : C1 w
    · by_cases h2 : C2 w
      · exact ⟨w, ZFSet.mem_sep.mpr ⟨hw, Or.inl ⟨h1, h2⟩⟩, Pα.le_refl w hw⟩
      · simp only [C2, not_forall, not_not] at h2
        obtain ⟨ξ, hξ, η, hη, hne, q, hqP, hqw, hqξ, hqη, r, hrP, hrq, ζ, hζ, hr1, hr2⟩ := h2
        have hrξ : FSInA Pα.P Pα.le g r ξ := fun u hu hur => hqξ u hu (Pα.le_trans hur hrq)
        have hrη : FSInA Pα.P Pα.le g r η := fun u hu hur => hqη u hu (Pα.le_trans hur hrq)
        exact ⟨r, ZFSet.mem_sep.mpr ⟨hrP, Or.inr (Or.inr ⟨ξ, hξ, η, hη, hne, hrξ, hrη,
          ζ, hζ, hr1, hr2⟩)⟩, Pα.le_trans hrq hqw⟩
    · simp only [C1, not_forall, not_exists, not_and] at h1
      obtain ⟨γ, hγ, q, hqP, hqw, hNo⟩ := h1
      exact ⟨q, ZFSet.mem_sep.mpr ⟨hqP, Or.inr (Or.inl ⟨γ, hγ, fun r hrP hrq ξ hξ hγξ =>
        hNo r hrP hrq ξ hξ hγξ⟩)⟩, hqw⟩
  obtain ⟨p, hpK, hpD⟩ := hK.meets_dense D hDM hDDense
  have hpP : p ∈ Pα.P := hK.toIsFilter.subset hpK
  rcases (ZFSet.mem_sep.mp hpD).2 with ⟨h1, h2⟩ | ⟨γ, hγ, hFail1⟩ |
      ⟨ξ, hξ, η, hη, hne, hpξ, hpη, ζ, hζ, hp1, hp2⟩
  · exact hFSCCC g hgCnt p hpP ⟨h1, h2⟩
  · obtain ⟨ξ, hξA, hγξ⟩ := hUnb γ hγ
    obtain ⟨hξ1, t, htg, htG⟩ := mem_fsEvalSet.mp (hAeval ▸ hξA)
    have htK : t ∈ K := (mem_genericSet hK.toIsFilter.subset).mp htG
    obtain ⟨r, hrK, hrp, hrt⟩ := hK.toIsFilter.directed hpK htK
    exact hFail1 r (hK.toIsFilter.subset hrK) hrp ξ hξ1 hγξ
      (fun u huP hur => ⟨u, huP, Pα.le_refl u huP, t, htg, hK.toIsFilter.subset htK,
        Pα.le_trans hur hrt⟩)
  · have hξA : ξ ∈ A := hAeval.symm ▸
      (fsInA_iff_forall_generic M hBookM hBookFunc hα hgCnt hpP hξ).mp hpξ K hK hpK
    have hηA : η ∈ A := hAeval.symm ▸
      (fsInA_iff_forall_generic M hBookM hBookFunc hα hgCnt hpP hη).mp hpη K hK hpK
    have hζξ : Q.Le ζ ξ :=
      (fsNameMem_iff_forall_generic M hBookM hBookFunc hα hFN hpP hζ hξ).mp hp1 K hK hpK
    have hζη : Q.Le ζ η :=
      (fsNameMem_iff_forall_generic M hBookM hBookFunc hα hFN hpP hζ hη).mp hp2 K hK hpK
    exact hAnti.2 ξ hξA η hηA hne ⟨ζ, hζ, hζξ, hζη⟩

/-- Backward direction of `fsIter_isCCC_iff`. -/
private theorem fsIter_isCCC_mpr (M : CTM.{u}) {book α F : ZFSet.{u}} (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
    (hα : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier))
    (hFN : F ∈ fsNicePreorders M.carrier)
    (hPre : FSIsPreorder M.carrier α (fsIterLe M.carrier book α) F)
    (hCCC : HasCCC M.carrier (fsIterPoset M.carrier book hBookM hBookFunc α hα))
    (hAllCCC : ∀ (K : Set ZFSet.{u})
      (hK : IsGeneric (fsIterPoset M.carrier book hBookM hBookFunc α hα) K),
      HasCCC (M.extend (fsIterPoset M.carrier book hBookM hBookFunc α hα) hK).carrier
        (fsStagePoset M hBookM hBookFunc hα hFN hPre hK)) :
    FSIsCCC M.carrier α (fsIterLe M.carrier book α) F := by
  let Pα := fsIterPoset M.carrier book hBookM hBookFunc α hα
  have hαM : α ∈ M.carrier := by
    rcases ZFSet.mem_insert_iff.mp hα with rfl | h
    · exact aleph2In_mem
    · exact TransitiveModel.trans aleph2In_mem h
  have hαSub : α ⊆ aleph2In M.carrier := by
    rcases ZFSet.mem_insert_iff.mp hα with rfl | h
    · exact fun _ h => h
    · exact fun γ hγ => isOrdinal_aleph2In.isTransitive _ h hγ
  have hω1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hP2M : fsDomain M.carrier (aleph2In M.carrier) ∈ M.carrier := fsDomain_mem aleph2In_mem
  intro g hg p hpP ⟨hC1, hC2⟩
  obtain ⟨K, hK, hpK⟩ := exists_generic M Pα hpP
  let MK := (M.extend Pα hK).carrier
  let Q := fsStagePoset M hBookM hBookFunc hα hFN hPre hK
  let A := fsEvalSet M.carrier g (genericSet Pα K)
  have hAM : A ∈ MK := fsEvalSet_mem_ext (N := (M.extend Pα hK).carrier)
    (fun _ hx => subset_genericExtension Pα hK.toIsFilter.one_mem hx) hg
    (genericSet_mem_genericExtension Pα hK.toIsFilter)
  have hASub : A ⊆ Q.P := fun ξ hξ => (mem_fsEvalSet.mp hξ).1
  have hUnb : ∀ γ ∈ aleph1In M.carrier, ∃ ξ ∈ A, γ ∈ ξ := by
    intro γ hγ1
    let D := ZFSet.sep (fun r =>
        (∃ ξ ∈ aleph1In M.carrier, γ ∈ ξ ∧ FSInA Pα.P Pα.le g r ξ) ∨
        (∀ u ∈ Pα.P, ¬ (ZFSet.pair u r ∈ Pα.le ∧ ZFSet.pair u p ∈ Pα.le))) Pα.P
    have hDM : D ∈ M.carrier := by
      have hDomSub (a b : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => dom (ρ a) ⊆ ρ b) :=
        PureDelta0.ball_dom a (PureDelta0.mem 0 (b + 1))
      let inA : ℕ → ℕ | 0 => 2 | 1 => 3 | 2 => 4 | 3 => 1 | 4 => 0 | _ => 6
      have hRaw : PureDelta0 _ :=
        (PureDelta0.bex 4 ((PureDelta0.mem 7 0).and (pureDelta0_fsInA.reindex inA))).or
        (PureDelta0.ball 5 ((hDomSub 0 2).imp
          (((PureDelta0.pair_mem 0 1 3).and (PureDelta0.pair_mem 0 8 3)).not)))
      have hD1 := hRaw.toDefinable1 (M := M.carrier)
        [α, Pα.le, g, aleph1In M.carrier, fsDomain M.carrier (aleph2In M.carrier), γ, p]
        (fun z hz => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl
          · exact hαM
          · exact Pα.le_mem
          · exact TransitiveModel.trans fsCntFuns_mem hg
          · exact hω1M
          · exact hP2M
          · exact TransitiveModel.trans hω1M hγ1
          · exact TransitiveModel.trans Pα.P_mem hpP)
      have hgFunc' := ((TransitiveModel.mem_funsIn hω1M (cntSubsetsIn_mem hP2M)).mp hg).2
      have hDomIff : ∀ x, x ∈ Pα.P ↔ x ∈ fsDomain M.carrier (aleph2In M.carrier) ∧ dom x ⊆ α :=
        fun x => mem_fsDomain_iff_dom_subset hαM aleph2In_mem hαSub
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun r _ => by
        simp only [envCons_zero, envCons_succ, envOfList,
          List.getD_cons_zero, List.getD_cons_succ]
        refine or_congr (exists_congr fun ξ => and_congr_right fun hξ =>
          and_congr_right fun _ => ?_) (forall_congr' fun u => by rw [hDomIff, and_imp])
        have hgapp := pair_apply_mem (isFunction_of_isFunc hgFunc')
          ((dom_eq_of_isFunc hgFunc').symm ▸ hξ)
        simp only [FSInA, hDomIff, and_imp]
        exact forall_congr' fun q => imp_congr_right fun _ => imp_congr_right fun _ =>
          imp_congr_right fun _ => exists_congr fun r' =>
          ⟨fun ⟨hrP, hrD, hrq, S, _, hgS, t, ht, htP, htD, hrt⟩ =>
            ⟨⟨hrP, hrD⟩, hrq, t, ((isFunction_of_isFunc hgFunc').2 _ S _ hgS hgapp) ▸ ht,
              ⟨htP, htD⟩, hrt⟩,
           fun ⟨⟨hrP, hrD⟩, hrq, t, ht, ⟨htP, htD⟩, hrt⟩ =>
            ⟨hrP, hrD, hrq, apply g ξ, mem_ran.mpr ⟨_, hgapp⟩, hgapp, t, ht, htP, htD, hrt⟩⟩)
        Pα.P_mem
    have hDDense : Pα.IsDense D := by
      intro w hw
      by_cases hComp : ∃ q ∈ Pα.P, ZFSet.pair q w ∈ Pα.le ∧ ZFSet.pair q p ∈ Pα.le
      · obtain ⟨q, hqP, hqw, hqp⟩ := hComp
        obtain ⟨r, hrP, hrq, ξ, hξ1, hγξ, hInA⟩ := hC1 γ hγ1 q hqP hqp
        exact ⟨r, ZFSet.mem_sep.mpr ⟨hrP, Or.inl ⟨ξ, hξ1, hγξ, hInA⟩⟩, Pα.le_trans hrq hqw⟩
      · exact ⟨w, ZFSet.mem_sep.mpr ⟨hw, Or.inr fun u hu ⟨h1, h2⟩ => hComp ⟨u, hu, h1, h2⟩⟩,
          Pα.le_refl w hw⟩
    obtain ⟨r, hrK, hrD⟩ := hK.meets_dense D hDM hDDense
    rcases (ZFSet.mem_sep.mp hrD).2 with ⟨ξ, hξ1, hγξ, hInA⟩ | hIncomp
    · exact ⟨ξ, (fsInA_iff_forall_generic M hBookM hBookFunc hα hg
        (hK.toIsFilter.subset hrK) hξ1).mp hInA K hK hrK, hγξ⟩
    · obtain ⟨u, huK, hur, hup⟩ := hK.toIsFilter.directed hrK hpK
      exact (hIncomp u (hK.toIsFilter.subset huK) ⟨hur, hup⟩).elim
  have hAnti : Q.IsAntichain A := by
    refine ⟨hASub, fun ξ hξA η hηA hne ⟨ζ, hζ1, hζξ, hζη⟩ => ?_⟩
    obtain ⟨hξ1, t₁, ht₁g, ht₁G⟩ := mem_fsEvalSet.mp hξA
    obtain ⟨hη1, t₂, ht₂g, ht₂G⟩ := mem_fsEvalSet.mp hηA
    obtain ⟨_, _, t₃, ht₃F, ht₃G⟩ := mem_fsEvalRel.mp hζξ
    obtain ⟨_, _, t₄, ht₄F, ht₄G⟩ := mem_fsEvalRel.mp hζη
    have ht₁K := (mem_genericSet hK.toIsFilter.subset).mp ht₁G
    have ht₂K := (mem_genericSet hK.toIsFilter.subset).mp ht₂G
    have ht₃K := (mem_genericSet hK.toIsFilter.subset).mp ht₃G
    have ht₄K := (mem_genericSet hK.toIsFilter.subset).mp ht₄G
    obtain ⟨u₁, hu₁K, hu₁p, hu₁t₁⟩ := hK.toIsFilter.directed hpK ht₁K
    obtain ⟨u₂, hu₂K, hu₂u₁, hu₂t₂⟩ := hK.toIsFilter.directed hu₁K ht₂K
    obtain ⟨u₃, hu₃K, hu₃u₂, hu₃t₃⟩ := hK.toIsFilter.directed hu₂K ht₃K
    obtain ⟨r, hrK, hru₃, hrt₄⟩ := hK.toIsFilter.directed hu₃K ht₄K
    have hrP := hK.toIsFilter.subset hrK
    have hrp : Pα.Le r p := Pα.le_trans hru₃ (Pα.le_trans hu₃u₂ (Pα.le_trans hu₂u₁ hu₁p))
    have hrt₁ : Pα.Le r t₁ := Pα.le_trans hru₃ (Pα.le_trans hu₃u₂ (Pα.le_trans hu₂u₁ hu₁t₁))
    have hrt₂ : Pα.Le r t₂ := Pα.le_trans hru₃ (Pα.le_trans hu₃u₂ hu₂t₂)
    have hrt₃ : Pα.Le r t₃ := Pα.le_trans hru₃ hu₃t₃
    exact hC2 ξ hξ1 η hη1 hne r hrP hrp
      (fun w hw hwr => ⟨w, hw, Pα.le_refl w hw, t₁, ht₁g, hK.toIsFilter.subset ht₁K,
        Pα.le_trans hwr hrt₁⟩)
      (fun w hw hwr => ⟨w, hw, Pα.le_refl w hw, t₂, ht₂g, hK.toIsFilter.subset ht₂K,
        Pα.le_trans hwr hrt₂⟩)
      r hrP (Pα.le_refl r hrP) ζ hζ1
      ⟨fun w hw hwr => ⟨w, hw, Pα.le_refl w hw, t₃, ht₃F, hK.toIsFilter.subset ht₃K,
         Pα.le_trans hwr hrt₃⟩,
       fun w hw hwr => ⟨w, hw, Pα.le_refl w hw, t₄, ht₄F, hK.toIsFilter.subset ht₄K,
         Pα.le_trans hwr hrt₄⟩⟩
  exact (unbounded_aleph1_iff_not_isCountableIn_ext M Pα hCCC hK hAM hASub).mp hUnb
    (hAllCCC K hK A hAM hAnti)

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
  ⟨fsIter_isCCC_mp M hBookM hBookFunc hα hFN hPre hCCC,
   fsIter_isCCC_mpr M hBookM hBookFunc hα hFN hPre hCCC⟩

/-- Base case `α = ∅` of CCC preservation: `P_∅ = {∅}` is countable, hence ccc. -/
private theorem fsIter_hasCCC_zero {book : ZFSet.{u}} (hBookM : book ∈ M)
    (hBookFunc : ZFSet.IsFunc (aleph2In M) (fsNicePreorders M) book) :
    HasCCC M (fsIterPoset M book hBookM hBookFunc ∅
      (ZFSet.mem_insert_of_mem _ (omega_subset_alephNatIn 2 (zfNat_mem_omega 0)))) := by
  intro A hAM hAnti
  have hSub : A ⊆ {∅} := fun p hp => by
    have hp0 := (mem_fsDomain (TransitiveModel.empty_mem M)).mp (hAnti.1 hp)
    have hEq : p = ∅ := by
      ext z; simp only [ZFSet.notMem_empty, iff_false]
      intro hz; obtain ⟨γ, hγ, _⟩ := ZFSet.mem_prod.mp (hp0.2.1 hz)
      exact ZFSet.notMem_empty γ hγ
    exact ZFSet.mem_singleton.mpr hEq
  exact isCountableIn_of_subset hAM
    (TransitiveModel.singleton_mem (TransitiveModel.empty_mem M)) hSub
    (isCountableIn_singleton (TransitiveModel.empty_mem M))

/-- Amalgamation at a successor stage `insert β β`: given `p₁, p₂ ∈ P_{β+1}` with `β ∈ dom p₁`,
`β ∈ dom p₂`, and `u ∈ P_β` below `restrict p₁ β` and `restrict p₂ β`, `insert (pair β ζ) u`
extends both `p₁` and `p₂` whenever either `¬ FSStageGood` at `β` (for any `ζ ∈ ω₁^M`) or
`FSStageGood` holds and `u` forces `ζ ≤ p₁(β)` and `ζ ≤ p₂(β)`. -/
private theorem fsIter_succ_amalgamate {book β p₁ p₂ u ζ : ZFSet.{u}}
    (hβ2 : β ∈ aleph2In M)
    (hp₁ : p₁ ∈ fsDomain M (insert β β)) (hp₂ : p₂ ∈ fsDomain M (insert β β))
    (hβp₁ : β ∈ dom p₁) (hβp₂ : β ∈ dom p₂) (hu : u ∈ fsDomain M β) (hζ : ζ ∈ aleph1In M)
    (hu₁ : ZFSet.pair u (restrict p₁ β) ∈ fsIterLe M book β)
    (hu₂ : ZFSet.pair u (restrict p₂ β) ∈ fsIterLe M book β)
    (hAtβ : FSStageGood M β (fsIterLe M book β) (apply book β) →
      FSNameMem (fsDomain M β) (fsIterLe M book β) (apply book β) u ζ (apply p₁ β) ∧
      FSNameMem (fsDomain M β) (fsIterLe M book β) (apply book β) u ζ (apply p₂ β)) :
    let r := insert (ZFSet.pair β ζ) u
    r ∈ fsDomain M (insert β β) ∧
      ZFSet.pair r p₁ ∈ fsIterLe M book (insert β β) ∧
      ZFSet.pair r p₂ ∈ fsIterLe M book (insert β β) := by
  have hω2M : aleph2In M ∈ M := aleph2In_mem
  have hω2Ord : ZFSet.IsOrdinal (aleph2In M) := isOrdinal_aleph2In
  have hβM : β ∈ M := TransitiveModel.trans hω2M hβ2
  have hInsM : insert β β ∈ M := TransitiveModel.insert_mem hβM hβM
  have hβSub : β ⊆ aleph2In M := fun γ hγ => hω2Ord.isTransitive _ hβ2 hγ
  have hInsSub : insert β β ⊆ aleph2In M := fun γ hγ => by
    rcases ZFSet.mem_insert_iff.mp hγ with rfl | h
    · exact hβ2
    · exact hβSub h
  have hβSubIns : β ⊆ insert β β := fun γ hγ => ZFSet.mem_insert_of_mem _ hγ
  have hβOrd : ZFSet.IsOrdinal β := hω2Ord.mem hβ2
  obtain ⟨huM, huSub, huFn, huFin⟩ := (mem_fsDomain hβM).mp hu
  let r := insert (ZFSet.pair β ζ) u
  have hrM : r ∈ M := TransitiveModel.insert_mem
    (TransitiveModel.pair_mem hβM (TransitiveModel.trans aleph1In_mem hζ)) huM
  have hrSub : r ⊆ ZFSet.prod (insert β β) (aleph1In M) := fun z hz => by
    rcases ZFSet.mem_insert_iff.mp hz with rfl | hzu
    · exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert _ _, hζ⟩
    · obtain ⟨γ, hγ, ξ, hξ, rfl⟩ := ZFSet.mem_prod.mp (huSub hzu)
      exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert_of_mem _ hγ, hξ⟩
  have hrFn : IsFunction r := by
    refine ⟨fun z hz => by
      obtain ⟨γ, _, ξ, _, rfl⟩ := ZFSet.mem_prod.mp (hrSub hz); exact ⟨γ, ξ, rfl⟩,
      fun γ ξ₁ ξ₂ h1 h2 => ?_⟩
    rcases ZFSet.mem_insert_iff.mp h1 with h1' | h1u <;>
      rcases ZFSet.mem_insert_iff.mp h2 with h2' | h2u
    · exact (ZFSet.pair_inj.mp (h1'.trans h2'.symm)).2
    · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp h1'
      exact (ZFSet.mem_irrefl γ (ZFSet.pair_mem_prod.mp (huSub h2u)).1).elim
    · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp h2'
      exact (ZFSet.mem_irrefl γ (ZFSet.pair_mem_prod.mp (huSub h1u)).1).elim
    · exact huFn.2 γ ξ₁ ξ₂ h1u h2u
  have hdomR : dom r = insert β (dom u) := by
    ext γ; simp only [mem_dom, ZFSet.mem_insert_iff]
    constructor
    · rintro ⟨ξ, hγξ⟩
      rcases ZFSet.mem_insert_iff.mp hγξ with hEq | hzu
      · exact Or.inl (ZFSet.pair_inj.mp hEq).1
      · exact Or.inr ⟨ξ, hzu⟩
    · rintro (rfl | ⟨ξ, hzu⟩)
      · exact ⟨ζ, ZFSet.mem_insert _ _⟩
      · exact ⟨ξ, ZFSet.mem_insert_of_mem _ hzu⟩
  have hrDom : r ∈ fsDomain M (insert β β) :=
    (mem_fsDomain hInsM).mpr ⟨hrM, hrSub, hrFn, hdomR ▸ isFiniteIn_insert hβM (dom_mem huM) huFin⟩
  have hRestrR : restrict r β = u := by
    ext z; constructor
    · intro hz; obtain ⟨hzr, γ, hγβ, ξ, rfl⟩ := mem_restrict.mp hz
      rcases ZFSet.mem_insert_iff.mp hzr with hEq | hzu
      · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp hEq; exact (ZFSet.mem_irrefl γ hγβ).elim
      · exact hzu
    · intro hzu; obtain ⟨γ, hγβ, ξ, _, rfl⟩ := ZFSet.mem_prod.mp (huSub hzu)
      exact mem_restrict.mpr ⟨ZFSet.mem_insert_of_mem _ hzu, γ, hγβ, ξ, rfl⟩
  have hAppRβ : apply r β = ζ := apply_eq_of_mem hrFn (ZFSet.mem_insert _ _)
  have hLe : ∀ p, p ∈ fsDomain M (insert β β) → β ∈ dom p →
      ZFSet.pair u (restrict p β) ∈ fsIterLe M book β →
      (FSStageGood M β (fsIterLe M book β) (apply book β) →
        FSNameMem (fsDomain M β) (fsIterLe M book β) (apply book β) u ζ (apply p β)) →
      ZFSet.pair r p ∈ fsIterLe M book (insert β β) := by
    intro p hp _ hup hβMem
    rw [mem_fsIterLe_iff hInsSub hInsM]
    obtain ⟨_, _, hdomu, hCondu⟩ := (mem_fsIterLe_iff hβSub hβM).mp hup
    have hpFn := ((mem_fsDomain hInsM).mp hp).2.2.1
    refine ⟨hrDom, hp, fun γ hγ => ?_, fun γ hγ hGood => ?_⟩
    · have hγIns := ((mem_fsDomain_iff_dom_subset hInsM hω2M hInsSub).mp hp).2 hγ
      rw [hdomR, ZFSet.mem_insert_iff]
      rcases ZFSet.mem_insert_iff.mp hγIns with rfl | hγβ
      · exact Or.inl rfl
      · exact Or.inr (hdomu (dom_restrict ▸ ZFSet.mem_inter.mpr ⟨hγ, hγβ⟩))
    · have hγIns := ((mem_fsDomain_iff_dom_subset hInsM hω2M hInsSub).mp hp).2 hγ
      rcases ZFSet.mem_insert_iff.mp hγIns with rfl | hγβ
      · rw [hRestrR, hAppRβ]; exact hβMem hGood
      · have hγSubβ : γ ⊆ β := fun δ hδ => hβOrd.isTransitive _ hγβ hδ
        have hγrp : γ ∈ dom (restrict p β) := dom_restrict ▸ ZFSet.mem_inter.mpr ⟨hγ, hγβ⟩
        have hγu : γ ∈ dom u := hdomu hγrp
        rw [← restrict_restrict_of_subset hγSubβ, hRestrR,
          ← apply_restrict hrFn (hdomR ▸ ZFSet.mem_insert_of_mem _ hγu) hγβ, hRestrR,
          ← apply_restrict hpFn hγ hγβ]
        exact hCondu γ hγrp hGood
  exact ⟨hrDom, hLe p₁ hp₁ hβp₁ hu₁ (fun h => (hAtβ h).1),
    hLe p₂ hp₂ hβp₂ hu₂ (fun h => (hAtβ h).2)⟩

/-- Boundedness of the stage-`β` antichain index set `I_K` in any `M`-generic extension `M[K]`. -/
private theorem fsIter_succ_good_bounded (M : CTM.{u}) {book β A₁ e f : ZFSet.{u}}
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
    (hβ2 : β ∈ aleph2In M.carrier)
    (hβIns : insert β β ∈ insert (aleph2In M.carrier) (aleph2In M.carrier))
    (hCCCβ : HasCCC M.carrier (fsIterPoset M.carrier book hBookM hBookFunc β
      (ZFSet.mem_insert_of_mem _ hβ2)))
    (hGood : FSStageGood M.carrier β (fsIterLe M.carrier book β) (apply book β))
    (hA₁M : A₁ ∈ M.carrier)
    (hA₁Anti : (fsIterPoset M.carrier book hBookM hBookFunc (insert β β) hβIns).IsAntichain A₁)
    (hA₁Dom : ∀ p ∈ A₁, β ∈ dom p)
    (heM : e ∈ M.carrier) (heInj : IsInjection (aleph1In M.carrier) A₁ e)
    (hfM : f ∈ M.carrier)
    (hfPair : ∀ ξ ∈ aleph1In M.carrier, ∀ q, ZFSet.pair ξ q ∈ f ↔ q = restrict (apply e ξ) β)
    (K : Set ZFSet.{u})
    (hK : IsGeneric (fsIterPoset M.carrier book hBookM hBookFunc β
      (ZFSet.mem_insert_of_mem _ hβ2)) K) :
    ∃ γ ∈ aleph1In M.carrier, ∀ ξ ∈ aleph1In M.carrier, γ ∈ ξ →
      restrict (apply e ξ) β ∉ K := by
  let Pβ := fsIterPoset M.carrier book hBookM hBookFunc β (ZFSet.mem_insert_of_mem _ hβ2)
  have hω1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hβM : β ∈ M.carrier := TransitiveModel.trans aleph2In_mem hβ2
  have hInsM : insert β β ∈ M.carrier := TransitiveModel.insert_mem hβM hβM
  have hFβN : apply book β ∈ fsNicePreorders M.carrier :=
    (ZFSet.pair_mem_prod.mp (hBookFunc.1 (pair_apply_mem (isFunction_of_isFunc hBookFunc)
      ((dom_eq_of_isFunc hBookFunc).symm ▸ hβ2)))).2
  let MK := (M.extend Pβ hK).carrier
  let Q := fsStagePoset M hBookM hBookFunc (ZFSet.mem_insert_of_mem _ hβ2) hFβN hGood.1 hK
  have hQCCC : HasCCC MK Q := (fsIter_isCCC_iff M hBookM hBookFunc (ZFSet.mem_insert_of_mem _ hβ2)
    hFβN hGood.1 hCCCβ).mp hGood.2 K hK
  let GSet := genericSet Pβ K
  have hGSetM : GSet ∈ MK := genericSet_mem_genericExtension Pβ hK.toIsFilter
  let IK := ZFSet.sep (fun ξ => ∃ q ∈ GSet, ZFSet.pair ξ q ∈ f) (aleph1In M.carrier)
  have hIKM : IK ∈ MK := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ∃ q ∈ ρ 1, ZFSet.pair (ρ 0) q ∈ ρ 2) :=
      PureDelta0.bex 1 (PureDelta0.pair_mem 1 0 3)
    have hD1 := hRaw.toDefinable1 (M := MK) [GSet, f] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl
      · exact hGSetM
      · exact subset_genericExtension Pβ hK.toIsFilter.one_mem hfM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ])
      (subset_genericExtension Pβ hK.toIsFilter.one_mem hω1M)
  have hMemIK : ∀ ξ, ξ ∈ IK ↔ ξ ∈ aleph1In M.carrier ∧ restrict (apply e ξ) β ∈ K := by
    intro ξ; simp only [IK, ZFSet.mem_sep]
    refine and_congr_right fun hξ => ?_
    exact ⟨fun ⟨q, hqG, hξq⟩ => ((hfPair ξ hξ q).mp hξq) ▸
        (mem_genericSet hK.toIsFilter.subset).mp hqG,
      fun hK' => ⟨restrict (apply e ξ) β, (mem_genericSet hK.toIsFilter.subset).mpr hK',
        (hfPair ξ hξ _).mpr rfl⟩⟩
  let proj := ZFSet.sep (fun pr => ∃ ξ ∈ IK, ∃ η ∈ aleph1In M.carrier, pr = ZFSet.pair ξ η ∧
      ∃ p ∈ A₁, ZFSet.pair ξ p ∈ e ∧ ZFSet.pair β η ∈ p) (ZFSet.prod IK (aleph1In M.carrier))
  have hProjM : proj ∈ MK := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ ξ ∈ ρ 1, ∃ η ∈ ρ 2, ρ 0 = ZFSet.pair ξ η ∧
          ∃ p ∈ ρ 3, ZFSet.pair ξ p ∈ ρ 4 ∧ ZFSet.pair (ρ 5) η ∈ p) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex 5 ((PureDelta0.pair_mem 2 0 7).and (PureDelta0.pair_mem 8 1 0)))))
    have hD1 := hRaw.toDefinable1 (M := MK)
      [IK, aleph1In M.carrier, A₁, e, β] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl
        · exact hIKM
        · exact subset_genericExtension Pβ hK.toIsFilter.one_mem hω1M
        · exact subset_genericExtension Pβ hK.toIsFilter.one_mem hA₁M
        · exact subset_genericExtension Pβ hK.toIsFilter.one_mem heM
        · exact subset_genericExtension Pβ hK.toIsFilter.one_mem hβM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.prod_mem hIKM (subset_genericExtension Pβ hK.toIsFilter.one_mem hω1M))
  have hNoComp : ∀ ξ₁ ∈ IK, ∀ ξ₂ ∈ IK, ξ₁ ≠ ξ₂ →
      ¬ Q.Compat (apply (apply e ξ₁) β) (apply (apply e ξ₂) β) := by
    intro ξ₁ hξ₁ ξ₂ hξ₂ hne ⟨ζ, hζ1, hζ1', hζ2'⟩
    obtain ⟨hξ₁1, hr₁K⟩ := (hMemIK ξ₁).mp hξ₁
    obtain ⟨hξ₂1, hr₂K⟩ := (hMemIK ξ₂).mp hξ₂
    obtain ⟨_, _, t₁, ht₁F, ht₁G⟩ := mem_fsEvalRel.mp hζ1'
    obtain ⟨_, _, t₂, ht₂F, ht₂G⟩ := mem_fsEvalRel.mp hζ2'
    have ht₁K := (mem_genericSet hK.toIsFilter.subset).mp ht₁G
    have ht₂K := (mem_genericSet hK.toIsFilter.subset).mp ht₂G
    obtain ⟨u₁, hu₁K, hu₁r₁, hu₁r₂⟩ := hK.toIsFilter.directed hr₁K hr₂K
    obtain ⟨u₂, hu₂K, hu₂u₁, hu₂t₁⟩ := hK.toIsFilter.directed hu₁K ht₁K
    obtain ⟨u, huK, huu₂, hut₂⟩ := hK.toIsFilter.directed hu₂K ht₂K
    have huP := hK.toIsFilter.subset huK
    have hur₁ := Pβ.le_trans huu₂ (Pβ.le_trans hu₂u₁ hu₁r₁)
    have hur₂ := Pβ.le_trans huu₂ (Pβ.le_trans hu₂u₁ hu₁r₂)
    have hut₁ := Pβ.le_trans huu₂ hu₂t₁
    have hξ₁e := pair_apply_mem (isFunction_of_isFunc heInj.1)
      ((dom_eq_of_isFunc heInj.1).symm ▸ hξ₁1)
    have hξ₂e := pair_apply_mem (isFunction_of_isFunc heInj.1)
      ((dom_eq_of_isFunc heInj.1).symm ▸ hξ₂1)
    have hp₁A : apply e ξ₁ ∈ A₁ := (ZFSet.pair_mem_prod.mp (heInj.1.1 hξ₁e)).2
    have hp₂A : apply e ξ₂ ∈ A₁ := (ZFSet.pair_mem_prod.mp (heInj.1.1 hξ₂e)).2
    obtain ⟨hrDom, hr1, hr2⟩ := fsIter_succ_amalgamate hβ2 (hA₁Anti.1 hp₁A) (hA₁Anti.1 hp₂A)
      (hA₁Dom _ hp₁A) (hA₁Dom _ hp₂A) huP hζ1 hur₁ hur₂ fun _ =>
      ⟨fun w hw hwu => ⟨w, hw, Pβ.le_refl w hw, t₁, ht₁F, hK.toIsFilter.subset ht₁K,
         Pβ.le_trans hwu hut₁⟩,
       fun w hw hwu => ⟨w, hw, Pβ.le_refl w hw, t₂, ht₂F, hK.toIsFilter.subset ht₂K,
         Pβ.le_trans hwu hut₂⟩⟩
    have hpNe : apply e ξ₁ ≠ apply e ξ₂ := fun hEq =>
      hne (heInj.2 ξ₁ hξ₁1 ξ₂ hξ₂1 (apply e ξ₁) hp₁A hξ₁e (hEq ▸ hξ₂e))
    exact hA₁Anti.2 _ hp₁A _ hp₂A hpNe ⟨_, hrDom, hr1, hr2⟩
  let BK := ran proj
  have hBKM : BK ∈ MK := ran_mem hProjM
  have hProjPair : ∀ ξ η, ZFSet.pair ξ η ∈ proj ↔ ξ ∈ IK ∧ η = apply (apply e ξ) β := by
    intro ξ η; simp only [proj, ZFSet.mem_sep, ZFSet.pair_mem_prod]
    constructor
    · rintro ⟨_, ξ', hξ'IK, η', _, hpq, p, hpA, hξ'p, hβη⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq
      have hξ1 := ((hMemIK ξ).mp hξ'IK).1
      have hpEq : p = apply e ξ := (isFunction_of_isFunc heInj.1).2 ξ p _ hξ'p
        (pair_apply_mem (isFunction_of_isFunc heInj.1) ((dom_eq_of_isFunc heInj.1).symm ▸ hξ1))
      subst hpEq
      exact ⟨hξ'IK, (apply_eq_of_mem ((mem_fsDomain hInsM).mp (hA₁Anti.1 hpA)).2.2.1 hβη).symm⟩
    · rintro ⟨hξIK, rfl⟩
      have hξ1 := ((hMemIK ξ).mp hξIK).1
      have hξp := pair_apply_mem (isFunction_of_isFunc heInj.1)
        ((dom_eq_of_isFunc heInj.1).symm ▸ hξ1)
      have hpA : apply e ξ ∈ A₁ := (ZFSet.pair_mem_prod.mp (heInj.1.1 hξp)).2
      have hβη := pair_apply_mem ((mem_fsDomain hInsM).mp (hA₁Anti.1 hpA)).2.2.1 (hA₁Dom _ hpA)
      have hη1 := (ZFSet.pair_mem_prod.mp
        (((mem_fsDomain hInsM).mp (hA₁Anti.1 hpA)).2.1 hβη)).2
      exact ⟨⟨hξIK, hη1⟩, ξ, hξIK, _, hη1, rfl, apply e ξ, hpA, hξp, hβη⟩
  have hProjInj : IsInjection IK BK proj := by
    refine ⟨⟨fun pr hpr => by
      obtain ⟨ξ, _, η, _, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.sep_subset hpr)
      exact ZFSet.pair_mem_prod.mpr ⟨((hProjPair ξ η).mp hpr).1, mem_ran.mpr ⟨ξ, hpr⟩⟩,
      fun ξ hξIK => ⟨apply (apply e ξ) β, (hProjPair ξ _).mpr ⟨hξIK, rfl⟩,
        fun η' hη' => ((hProjPair ξ η').mp hη').2⟩⟩, fun ξ₁ _ ξ₂ _ η _ h1 h2 => ?_⟩
    obtain ⟨hξ₁IK, rfl⟩ := (hProjPair ξ₁ η).mp h1
    obtain ⟨hξ₂IK, hEq⟩ := (hProjPair ξ₂ _).mp h2
    by_contra hne
    have hη1 : apply (apply e ξ₁) β ∈ aleph1In M.carrier :=
      (ZFSet.pair_mem_prod.mp (ZFSet.sep_subset h1)).2
    exact hNoComp ξ₁ hξ₁IK ξ₂ hξ₂IK hne
      ⟨apply (apply e ξ₁) β, hη1, Q.le_refl _ hη1, hEq ▸ Q.le_refl _ hη1⟩
  have hBKAnti : Q.IsAntichain BK := by
    refine ⟨fun η hη => by
      obtain ⟨ξ, hξη⟩ := mem_ran.mp hη
      exact (ZFSet.pair_mem_prod.mp (ZFSet.sep_subset hξη)).2,
      fun η₁ hη₁ η₂ hη₂ hne => ?_⟩
    obtain ⟨ξ₁, h1⟩ := mem_ran.mp hη₁; obtain ⟨ξ₂, h2⟩ := mem_ran.mp hη₂
    obtain ⟨hξ₁IK, rfl⟩ := (hProjPair ξ₁ η₁).mp h1
    obtain ⟨hξ₂IK, rfl⟩ := (hProjPair ξ₂ η₂).mp h2
    exact hNoComp ξ₁ hξ₁IK ξ₂ hξ₂IK (fun hEq => hne (hEq ▸ rfl))
  have hIKCnt : IsCountableIn MK IK :=
    isCountableIn_of_hasInjectionIn hIKM hBKM ⟨proj, hProjM, hProjInj⟩ (hQCCC BK hBKM hBKAnti)
  have hNotUnb : ¬ ∀ γ ∈ aleph1In M.carrier, ∃ ξ ∈ IK, γ ∈ ξ := fun hU =>
    (unbounded_aleph1_iff_not_isCountableIn_ext M Pβ hCCCβ hK hIKM
      (fun ξ hξ => ((hMemIK ξ).mp hξ).1)).mp hU hIKCnt
  push Not at hNotUnb
  obtain ⟨γ, hγ1, hNo⟩ := hNotUnb
  exact ⟨γ, hγ1, fun ξ hξ1 hγξ hInK => hNo ξ ((hMemIK ξ).mpr ⟨hξ1, hInK⟩) hγξ⟩

/-- Build the witness map `C ↠ B ⊆ ω₁^M` and derive a contradiction from `hEDense` in
`fsIter_hasCCC_succ_good`. -/
private theorem fsIter_succ_good_contradict {book β A₁ e f E : ZFSet.{u}}
    (hBookM : book ∈ M) (hBookFunc : ZFSet.IsFunc (aleph2In M) (fsNicePreorders M) book)
    (hβ2 : β ∈ aleph2In M)
    (hβIns : insert β β ∈ insert (aleph2In M) (aleph2In M))
    (hCCCβ : HasCCC M (fsIterPoset M book hBookM hBookFunc β (ZFSet.mem_insert_of_mem _ hβ2)))
    (hA₁Anti : (fsIterPoset M book hBookM hBookFunc (insert β β) hβIns).IsAntichain A₁)
    (heInj : IsInjection (aleph1In M) A₁ e) (hfM : f ∈ M)
    (hfPair : ∀ ξ ∈ aleph1In M, ∀ q, ZFSet.pair ξ q ∈ f ↔ q = restrict (apply e ξ) β)
    (hEM : E ∈ M)
    (hESub : E ⊆ (fsIterPoset M book hBookM hBookFunc β (ZFSet.mem_insert_of_mem _ hβ2)).P)
    (hEProp : ∀ q ∈ E, ∃ γ ∈ aleph1In M, ∀ ξ ∈ aleph1In M, γ ∈ ξ →
      ∀ p' ∈ (fsIterPoset M book hBookM hBookFunc β (ZFSet.mem_insert_of_mem _ hβ2)).P,
        ZFSet.pair ξ p' ∈ f →
        ∀ u ∈ (fsIterPoset M book hBookM hBookFunc β (ZFSet.mem_insert_of_mem _ hβ2)).P,
          ¬ (ZFSet.pair u q ∈ fsIterLe M book β ∧ ZFSet.pair u p' ∈ fsIterLe M book β))
    (hEDense : (fsIterPoset M book hBookM hBookFunc β (ZFSet.mem_insert_of_mem _ hβ2)).IsDense E) :
    False := by
  let Pβ := fsIterPoset M book hBookM hBookFunc β (ZFSet.mem_insert_of_mem _ hβ2)
  have hω1M : aleph1In M ∈ M := aleph1In_mem
  have hβM : β ∈ M := TransitiveModel.trans aleph2In_mem hβ2
  have hInsM : insert β β ∈ M := TransitiveModel.insert_mem hβM hβM
  have hβSubIns : β ⊆ insert β β := fun γ hγ => ZFSet.mem_insert_of_mem _ hγ
  obtain ⟨C, hCAnt, hCSubE, hCMax⟩ := exists_max_antichain_in_subset Pβ hEM hESub
  obtain ⟨hCM, hCAnti⟩ := (mem_antichainsIn (M := M) (poset := Pβ)).mp hCAnt
  have hCCnt : IsCountableIn M C := hCCCβ C hCM hCAnti
  let wit := ZFSet.sep (fun pr => ∃ q ∈ C, ∃ γ ∈ aleph1In M, pr = ZFSet.pair q γ ∧
      (∀ ξ ∈ aleph1In M, γ ∈ ξ → ∀ p' ∈ Pβ.P, ZFSet.pair ξ p' ∈ f →
        ∀ u ∈ Pβ.P, ¬ (ZFSet.pair u q ∈ Pβ.le ∧ ZFSet.pair u p' ∈ Pβ.le)) ∧
      ∀ γ' ∈ γ, ∃ ξ ∈ aleph1In M, γ' ∈ ξ ∧ ∃ p' ∈ Pβ.P, ZFSet.pair ξ p' ∈ f ∧
        ∃ u ∈ Pβ.P, ZFSet.pair u q ∈ Pβ.le ∧ ZFSet.pair u p' ∈ Pβ.le)
    (ZFSet.prod C (aleph1In M))
  have hWitM : wit ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ q ∈ ρ 1, ∃ γ ∈ ρ 2, ρ 0 = ZFSet.pair q γ ∧
          (∀ ξ ∈ ρ 2, γ ∈ ξ → ∀ p' ∈ ρ 3, ZFSet.pair ξ p' ∈ ρ 4 →
            ∀ u ∈ ρ 3, ¬ (ZFSet.pair u q ∈ ρ 5 ∧ ZFSet.pair u p' ∈ ρ 5)) ∧
          ∀ γ' ∈ γ, ∃ ξ ∈ ρ 2, γ' ∈ ξ ∧ ∃ p' ∈ ρ 3, ZFSet.pair ξ p' ∈ ρ 4 ∧
            ∃ u ∈ ρ 3, ZFSet.pair u q ∈ ρ 5 ∧ ZFSet.pair u p' ∈ ρ 5) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        ((PureDelta0.ball 4 ((PureDelta0.mem 1 0).imp (PureDelta0.ball 6
          ((PureDelta0.pair_mem 1 0 8).imp (PureDelta0.ball 7
            (((PureDelta0.pair_mem 0 4 10).and (PureDelta0.pair_mem 0 1 10)).not)))))).and
         (PureDelta0.ball 0 (PureDelta0.bex 5 ((PureDelta0.mem 1 0).and (PureDelta0.bex 7
          ((PureDelta0.pair_mem 1 0 9).and (PureDelta0.bex 8
            ((PureDelta0.pair_mem 0 5 11).and (PureDelta0.pair_mem 0 1 11)))))))))))
    have hD1 := hRaw.toDefinable1 (M := M) [C, aleph1In M, Pβ.P, f, Pβ.le] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl
      · exact hCM
      · exact hω1M
      · exact Pβ.P_mem
      · exact hfM
      · exact Pβ.le_mem)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem hCM hω1M)
  let B := ran wit
  have hBM : B ∈ M := ran_mem hWitM
  have hWitFunc : ZFSet.IsFunc C B wit := by
    refine ⟨fun pr hpr => by
      obtain ⟨q, hq, γ, _, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.sep_subset hpr)
      exact ZFSet.pair_mem_prod.mpr ⟨hq, mem_ran.mpr ⟨q, hpr⟩⟩, fun q hqC => ?_⟩
    obtain ⟨γ₀, hγ₀1, hγ₀⟩ := hEProp q (hCSubE hqC)
    let S : Set Ordinal.{u} := { o | ∃ γ ∈ aleph1In M, o = γ.rank ∧
      ∀ ξ ∈ aleph1In M, γ ∈ ξ → ∀ p' ∈ Pβ.P, ZFSet.pair ξ p' ∈ f →
        ∀ u ∈ Pβ.P, ¬ (ZFSet.pair u q ∈ Pβ.le ∧ ZFSet.pair u p' ∈ Pβ.le) }
    have hSne : S.Nonempty := ⟨γ₀.rank, γ₀, hγ₀1, rfl, hγ₀⟩
    obtain ⟨γ, hγ1, hγr, hγP⟩ := WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S hSne
    have hMin : ∀ γ' ∈ γ, ∃ ξ ∈ aleph1In M, γ' ∈ ξ ∧ ∃ p' ∈ Pβ.P, ZFSet.pair ξ p' ∈ f ∧
        ∃ u ∈ Pβ.P, ZFSet.pair u q ∈ Pβ.le ∧ ZFSet.pair u p' ∈ Pβ.le := by
      intro γ' hγ'
      by_contra hNo; push Not at hNo
      have hγ'1 : γ' ∈ aleph1In M := isOrdinal_aleph1In.isTransitive _ hγ1 hγ'
      have hLt : γ'.rank < γ.rank := ZFSet.rank_lt_of_mem hγ'
      exact WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) S
        (show γ'.rank ∈ S from ⟨γ', hγ'1, rfl, fun ξ hξ1 hγ'ξ p' hp' hξp' u hu ⟨h1, h2⟩ =>
          hNo ξ hξ1 hγ'ξ p' hp' hξp' u hu h1 h2⟩) (hγr ▸ hLt)
    refine ⟨γ, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hqC, hγ1⟩,
      q, hqC, γ, hγ1, rfl, hγP, hMin⟩, fun γ₂ hγ₂ => ?_⟩
    obtain ⟨_, _, _, _, hγ₂1, hp, hγ₂P, hγ₂Min⟩ := ZFSet.mem_sep.mp hγ₂
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph1In.mem hγ₂1)
      (isOrdinal_aleph1In.mem hγ1) with hlt | heq | hgt
    · obtain ⟨ξ, hξ1, hlt', p', hp', hξp', u, hu, h1, h2⟩ := hMin γ₂ hlt
      exact (hγ₂P ξ hξ1 hlt' p' hp' hξp' u hu ⟨h1, h2⟩).elim
    · exact heq
    · obtain ⟨ξ, hξ1, hgt', p', hp', hξp', u, hu, h1, h2⟩ := hγ₂Min γ hgt
      exact (hγP ξ hξ1 hgt' p' hp' hξp' u hu ⟨h1, h2⟩).elim
  have hBCnt : IsCountableIn M B :=
    isCountableIn_of_hasSurjectionIn hBM hCM ⟨wit, hWitM, hWitFunc, fun γ hγB =>
      let ⟨q, hqγ⟩ := mem_ran.mp hγB
      ⟨q, (ZFSet.pair_mem_prod.mp (ZFSet.sep_subset hqγ)).1, hqγ⟩⟩ hCCnt
  have hBSub : B ⊆ aleph1In M := fun γ hγB => by
    obtain ⟨q, hqγ⟩ := mem_ran.mp hγB; exact (ZFSet.pair_mem_prod.mp (ZFSet.sep_subset hqγ)).2
  have hUCM : B ∪ ZFSet.sUnion B ∈ M :=
    TransitiveModel.union_mem hBM (TransitiveModel.sUnion_mem hBM)
  have hUCnt : IsCountableIn M (B ∪ ZFSet.sUnion B) :=
    isCountableIn_union hBM (TransitiveModel.sUnion_mem hBM) hBCnt
      (isCountableIn_sUnion_of_isCountableIn hBM hBCnt fun γ hγ =>
        isCountableIn_of_mem_aleph1In (hBSub hγ))
  have hEx : ∃ ξ ∈ aleph1In M, ξ ∉ B ∪ ZFSet.sUnion B := by
    by_contra hAll; push Not at hAll
    exact not_isCountableIn_aleph1In (M := M) (isCountableIn_of_subset hω1M hUCM hAll hUCnt)
  obtain ⟨ξ, hξ1, hξNot⟩ := hEx
  have hp'P : restrict (apply e ξ) β ∈ Pβ.P := restrict_mem_fsDomain hInsM hβM hβSubIns
    (hA₁Anti.1 (ZFSet.pair_mem_prod.mp (heInj.1.1
      (pair_apply_mem (isFunction_of_isFunc heInj.1) ((dom_eq_of_isFunc heInj.1).symm ▸ hξ1)))).2)
  obtain ⟨w, hwE, hwp'⟩ := hEDense _ hp'P
  obtain ⟨q, hqC, u, huP, huw, huq⟩ := hCMax w hwE
  obtain ⟨γ, hqγ, _⟩ := hWitFunc.2 q hqC
  obtain ⟨_, _, _, _, hγ1, hp, hγP, _⟩ := ZFSet.mem_sep.mp hqγ
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
  have hγB : γ ∈ B := mem_ran.mpr ⟨q, hqγ⟩
  have hγξ : γ ∈ ξ := by
    rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph1In.mem hγ1)
      (isOrdinal_aleph1In.mem hξ1) with hlt | rfl | hgt
    · exact hlt
    · exact (hξNot (ZFSet.mem_union.mpr (Or.inl hγB))).elim
    · exact (hξNot (ZFSet.mem_union.mpr (Or.inr (ZFSet.mem_sUnion.mpr ⟨γ, hγB, hgt⟩)))).elim
  exact hγP ξ hξ1 hγξ _ hp'P ((hfPair ξ hξ1 _).mpr rfl) u huP ⟨huq, Pβ.le_trans huw hwp'⟩

/-- Helper for `fsIter_hasCCC_succ`: when `FSStageGood` holds at `β` and `P_β` is ccc, any
uncountable antichain `A₁ ⊆ { p ∈ P_{β+1} | β ∈ dom p }` yields a contradiction. -/
private theorem fsIter_hasCCC_succ_good (M : CTM.{u}) {book β A₁ : ZFSet.{u}}
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
    (hβ2 : β ∈ aleph2In M.carrier)
    (hβIns : insert β β ∈ insert (aleph2In M.carrier) (aleph2In M.carrier))
    (hCCCβ : HasCCC M.carrier (fsIterPoset M.carrier book hBookM hBookFunc β
      (ZFSet.mem_insert_of_mem _ hβ2)))
    (hGood : FSStageGood M.carrier β (fsIterLe M.carrier book β) (apply book β))
    (hA₁M : A₁ ∈ M.carrier) (hA₁Unc : ¬ IsCountableIn M.carrier A₁)
    (hA₁Anti : (fsIterPoset M.carrier book hBookM hBookFunc (insert β β) hβIns).IsAntichain A₁)
    (hA₁Dom : ∀ p ∈ A₁, β ∈ dom p) : False := by
  let Pβ := fsIterPoset M.carrier book hBookM hBookFunc β (ZFSet.mem_insert_of_mem _ hβ2)
  have hω1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hβM : β ∈ M.carrier := TransitiveModel.trans aleph2In_mem hβ2
  have hInsM : insert β β ∈ M.carrier := TransitiveModel.insert_mem hβM hβM
  have hβSubIns : β ⊆ insert β β := fun γ hγ => ZFSet.mem_insert_of_mem _ hγ
  obtain ⟨e, heM, heInj⟩ := hasInjectionIn_aleph1_of_not_isCountableIn hA₁M hA₁Unc
  let f := ZFSet.sep (fun pr => ∃ ξ ∈ aleph1In M.carrier, ∃ q ∈ Pβ.P, pr = ZFSet.pair ξ q ∧
      ∃ p ∈ A₁, ZFSet.pair ξ p ∈ e ∧
        (∀ z ∈ q, z ∈ p ∧ ∃ γ ∈ β, ∃ η ∈ aleph1In M.carrier, z = ZFSet.pair γ η) ∧
        (∀ z ∈ p, (∃ γ ∈ β, ∃ η ∈ aleph1In M.carrier, z = ZFSet.pair γ η) → z ∈ q))
    (ZFSet.prod (aleph1In M.carrier) Pβ.P)
  have hfM : f ∈ M.carrier := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ ξ ∈ ρ 1, ∃ q ∈ ρ 2, ρ 0 = ZFSet.pair ξ q ∧
          ∃ p ∈ ρ 3, ZFSet.pair ξ p ∈ ρ 4 ∧
            (∀ z ∈ q, z ∈ p ∧ ∃ γ ∈ ρ 5, ∃ η ∈ ρ 1, z = ZFSet.pair γ η) ∧
            (∀ z ∈ p, (∃ γ ∈ ρ 5, ∃ η ∈ ρ 1, z = ZFSet.pair γ η) → z ∈ q)) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex 5 ((PureDelta0.pair_mem 2 0 7).and
          ((PureDelta0.ball 1 ((PureDelta0.mem 0 1).and
            (PureDelta0.bex 9 (PureDelta0.bex 6 (PureDelta0.isPair 1 0 2))))).and
           (PureDelta0.ball 0 ((PureDelta0.bex 9 (PureDelta0.bex 6
             (PureDelta0.isPair 1 0 2))).imp (PureDelta0.mem 0 2))))))))
    have hD1 := hRaw.toDefinable1 (M := M.carrier)
      [aleph1In M.carrier, Pβ.P, A₁, e, β] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl
        · exact hω1M
        · exact Pβ.P_mem
        · exact hA₁M
        · exact heM
        · exact hβM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem hω1M Pβ.P_mem)
  have hfPair : ∀ ξ ∈ aleph1In M.carrier, ∀ q,
      ZFSet.pair ξ q ∈ f ↔ q = restrict (apply e ξ) β := by
    intro ξ hξ q
    have hξp := pair_apply_mem (isFunction_of_isFunc heInj.1) ((dom_eq_of_isFunc heInj.1).symm ▸ hξ)
    have hpA : apply e ξ ∈ A₁ := (ZFSet.pair_mem_prod.mp (heInj.1.1 hξp)).2
    have hpP : apply e ξ ∈ fsDomain M.carrier (insert β β) := hA₁Anti.1 hpA
    simp only [f, ZFSet.mem_sep, ZFSet.pair_mem_prod]
    constructor
    · rintro ⟨_, ξ', _, q', _, hpq, p, _, hξ'p, h1, h2⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq
      have hpEq : p = apply e ξ := (isFunction_of_isFunc heInj.1).2 ξ p _ hξ'p hξp
      subst hpEq
      ext z; constructor
      · intro hz; obtain ⟨hzp, γ, hγβ, η, _, rfl⟩ := h1 z hz
        exact mem_restrict.mpr ⟨hzp, γ, hγβ, η, rfl⟩
      · intro hz; obtain ⟨hzp, γ, hγβ, η, rfl⟩ := mem_restrict.mp hz
        exact h2 _ hzp ⟨γ, hγβ, η,
          (ZFSet.pair_mem_prod.mp (((mem_fsDomain hInsM).mp hpP).2.1 hzp)).2, rfl⟩
    · rintro rfl
      refine ⟨⟨hξ, restrict_mem_fsDomain hInsM hβM hβSubIns hpP⟩,
        ξ, hξ, restrict (apply e ξ) β, restrict_mem_fsDomain hInsM hβM hβSubIns hpP, rfl,
        apply e ξ, hpA, hξp, fun z hz => by
          obtain ⟨hzp, γ, hγβ, η, rfl⟩ := mem_restrict.mp hz
          exact ⟨hzp, γ, hγβ, η,
            (ZFSet.pair_mem_prod.mp (((mem_fsDomain hInsM).mp hpP).2.1 hzp)).2, rfl⟩,
        fun z hzp ⟨γ, hγβ, η, _, hzeq⟩ => mem_restrict.mpr ⟨hzp, γ, hγβ, η, hzeq⟩⟩
  let E := ZFSet.sep (fun q => ∃ γ ∈ aleph1In M.carrier, ∀ ξ ∈ aleph1In M.carrier, γ ∈ ξ →
      ∀ p' ∈ Pβ.P, ZFSet.pair ξ p' ∈ f → ∀ u ∈ Pβ.P,
        ¬ (ZFSet.pair u q ∈ Pβ.le ∧ ZFSet.pair u p' ∈ Pβ.le)) Pβ.P
  have hEM : E ∈ M.carrier := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ γ ∈ ρ 1, ∀ ξ ∈ ρ 1, γ ∈ ξ → ∀ p' ∈ ρ 2, ZFSet.pair ξ p' ∈ ρ 3 →
          ∀ u ∈ ρ 2, ¬ (ZFSet.pair u (ρ 0) ∈ ρ 4 ∧ ZFSet.pair u p' ∈ ρ 4)) :=
      PureDelta0.bex 1 (PureDelta0.ball 2 ((PureDelta0.mem 1 0).imp
        (PureDelta0.ball 4 ((PureDelta0.pair_mem 1 0 6).imp
          (PureDelta0.ball 5 (((PureDelta0.pair_mem 0 4 8).and
            (PureDelta0.pair_mem 0 1 8)).not))))))
    have hD1 := hRaw.toDefinable1 (M := M.carrier) [aleph1In M.carrier, Pβ.P, f, Pβ.le]
      (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl
        · exact hω1M
        · exact Pβ.P_mem
        · exact hfM
        · exact Pβ.le_mem)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) Pβ.P_mem
  have hEDense : Pβ.IsDense E := by
    intro w hw
    obtain ⟨K, hK, hwK⟩ := exists_generic M Pβ hw
    obtain ⟨γ, hγ1, hγOut⟩ := fsIter_succ_good_bounded M hBookM hBookFunc hβ2 hβIns hCCCβ hGood
      hA₁M hA₁Anti hA₁Dom heM heInj hfM hfPair K hK
    let Dγ := ZFSet.sep (fun q =>
        (∀ ξ ∈ aleph1In M.carrier, γ ∈ ξ → ∀ p' ∈ Pβ.P, ZFSet.pair ξ p' ∈ f →
          ∀ u ∈ Pβ.P, ¬ (ZFSet.pair u q ∈ Pβ.le ∧ ZFSet.pair u p' ∈ Pβ.le)) ∨
        (∃ ξ ∈ aleph1In M.carrier, γ ∈ ξ ∧ ∃ p' ∈ Pβ.P, ZFSet.pair ξ p' ∈ f ∧
          ZFSet.pair q p' ∈ Pβ.le)) Pβ.P
    have hDγM : Dγ ∈ M.carrier := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          (∀ ξ ∈ ρ 1, ρ 5 ∈ ξ → ∀ p' ∈ ρ 2, ZFSet.pair ξ p' ∈ ρ 3 →
            ∀ u ∈ ρ 2, ¬ (ZFSet.pair u (ρ 0) ∈ ρ 4 ∧ ZFSet.pair u p' ∈ ρ 4)) ∨
          (∃ ξ ∈ ρ 1, ρ 5 ∈ ξ ∧ ∃ p' ∈ ρ 2, ZFSet.pair ξ p' ∈ ρ 3 ∧
            ZFSet.pair (ρ 0) p' ∈ ρ 4)) :=
        (PureDelta0.ball 1 ((PureDelta0.mem 6 0).imp (PureDelta0.ball 3
          ((PureDelta0.pair_mem 1 0 5).imp (PureDelta0.ball 4
            (((PureDelta0.pair_mem 0 3 7).and (PureDelta0.pair_mem 0 1 7)).not)))))).or
        (PureDelta0.bex 1 ((PureDelta0.mem 6 0).and (PureDelta0.bex 3
          ((PureDelta0.pair_mem 1 0 5).and (PureDelta0.pair_mem 2 0 6)))))
      have hD1 := hRaw.toDefinable1 (M := M.carrier) [aleph1In M.carrier, Pβ.P, f, Pβ.le, γ]
        (fun z hz => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl | rfl | rfl | rfl
          · exact hω1M
          · exact Pβ.P_mem
          · exact hfM
          · exact Pβ.le_mem
          · exact TransitiveModel.trans hω1M hγ1)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList,
          List.getD_cons_zero, List.getD_cons_succ]) Pβ.P_mem
    have hDγDense : Pβ.IsDense Dγ := by
      intro v hv
      by_cases hHit : ∃ ξ ∈ aleph1In M.carrier, γ ∈ ξ ∧ ∃ p' ∈ Pβ.P, ZFSet.pair ξ p' ∈ f ∧
          ∃ u ∈ Pβ.P, ZFSet.pair u v ∈ Pβ.le ∧ ZFSet.pair u p' ∈ Pβ.le
      · obtain ⟨ξ, hξ1, hγξ, p', hp'P, hξp', u, huP, huv, hup'⟩ := hHit
        exact ⟨u, ZFSet.mem_sep.mpr ⟨huP, Or.inr ⟨ξ, hξ1, hγξ, p', hp'P, hξp', hup'⟩⟩, huv⟩
      · exact ⟨v, ZFSet.mem_sep.mpr ⟨hv, Or.inl fun ξ hξ1 hγξ p' hp'P hξp' u huP ⟨h1, h2⟩ =>
          hHit ⟨ξ, hξ1, hγξ, p', hp'P, hξp', u, huP, h1, h2⟩⟩, Pβ.le_refl v hv⟩
    obtain ⟨q₀, hq₀K, hq₀D⟩ := hK.meets_dense Dγ hDγM hDγDense
    rcases (ZFSet.mem_sep.mp hq₀D).2 with hIncomp | ⟨ξ, hξ1, hγξ, p', hp'P, hξp', hq₀p'⟩
    · obtain ⟨q, hqK, hqq₀, hqw⟩ := hK.toIsFilter.directed hq₀K hwK
      refine ⟨q, ZFSet.mem_sep.mpr ⟨hK.toIsFilter.subset hqK,
        γ, hγ1, fun ξ hξ1 hγξ p' hp'P hξp' u huP ⟨huq, hup'⟩ =>
          hIncomp ξ hξ1 hγξ p' hp'P hξp' u huP ⟨Pβ.le_trans huq hqq₀, hup'⟩⟩, hqw⟩
    · have hp'Eq := (hfPair ξ hξ1 p').mp hξp'
      exact (hγOut ξ hξ1 hγξ (hp'Eq ▸ hK.toIsFilter.upward hq₀K hp'P hq₀p')).elim
  exact fsIter_succ_good_contradict hBookM hBookFunc hβ2 hβIns hCCCβ hA₁Anti heInj hfM hfPair hEM
    ZFSet.sep_subset (fun q hq => (ZFSet.mem_sep.mp hq).2) hEDense

/-- Successor step of CCC preservation. -/
private theorem fsIter_hasCCC_succ (M : CTM.{u}) {book β : ZFSet.{u}}
    (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)
    (hβ2 : β ∈ aleph2In M.carrier)
    (hβIns : insert β β ∈ insert (aleph2In M.carrier) (aleph2In M.carrier))
    (hCCCβ : HasCCC M.carrier (fsIterPoset M.carrier book hBookM hBookFunc β
      (ZFSet.mem_insert_of_mem _ hβ2))) :
    HasCCC M.carrier (fsIterPoset M.carrier book hBookM hBookFunc (insert β β) hβIns) := by
  let Pβ := fsIterPoset M.carrier book hBookM hBookFunc β (ZFSet.mem_insert_of_mem _ hβ2)
  let Pβ1 := fsIterPoset M.carrier book hBookM hBookFunc (insert β β) hβIns
  have hβM : β ∈ M.carrier := TransitiveModel.trans aleph2In_mem hβ2
  have hInsM : insert β β ∈ M.carrier := TransitiveModel.insert_mem hβM hβM
  have hβSubIns : β ⊆ insert β β := fun γ hγ => ZFSet.mem_insert_of_mem _ hγ
  intro A hAM hAnti
  by_contra hUnc
  let A₀ := ZFSet.sep (fun p => β ∉ dom p) A
  let A₁ := ZFSet.sep (fun p => β ∈ dom p) A
  have hA₁M : A₁ ∈ M.carrier := by
    have hD1 := (PureDelta0.mem_dom 1 0).toDefinable1 (M := M.carrier) [β]
      (fun z hz => by simp only [List.mem_singleton] at hz; exact hz ▸ hβM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero]) hAM
  have hA₀M : A₀ ∈ M.carrier := by
    have hD1 := (PureDelta0.mem_dom 1 0).not.toDefinable1 (M := M.carrier) [β]
      (fun z hz => by simp only [List.mem_singleton] at hz; exact hz ▸ hβM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero]) hAM
  have hA₀Cnt : IsCountableIn M.carrier A₀ := by
    refine hCCCβ A₀ hA₀M ⟨fun p hp => ?_, fun p hp q hq hne ⟨u, huP, hup, huq⟩ => ?_⟩
    · obtain ⟨hpA, hβNot⟩ := ZFSet.mem_sep.mp hp
      have hpIns := hAnti.1 hpA
      have hdomSub : dom p ⊆ β := fun γ hγ => by
        have hγIns := ((mem_fsDomain_iff_dom_subset hInsM aleph2In_mem (fun δ hδ => by
          rcases ZFSet.mem_insert_iff.mp hδ with rfl | h
          · exact hβ2
          · exact isOrdinal_aleph2In.isTransitive _ hβ2 h)).mp hpIns).2 hγ
        rcases ZFSet.mem_insert_iff.mp hγIns with rfl | hγβ
        · exact (hβNot hγ).elim
        · exact hγβ
      exact (mem_fsDomain_iff_dom_subset hβM hInsM hβSubIns).mpr ⟨hpIns, hdomSub⟩
    · have hpβ : p ∈ Pβ.P := by
        obtain ⟨hpA, hβNot⟩ := ZFSet.mem_sep.mp hp
        refine (mem_fsDomain_iff_dom_subset hβM hInsM hβSubIns).mpr ⟨hAnti.1 hpA, fun γ hγ => ?_⟩
        rcases ZFSet.mem_insert_iff.mp (((mem_fsDomain_iff_dom_subset hInsM aleph2In_mem
          (fun δ hδ => by
            rcases ZFSet.mem_insert_iff.mp hδ with rfl | h
            · exact hβ2
            · exact isOrdinal_aleph2In.isTransitive _ hβ2 h)).mp (hAnti.1 hpA)).2 hγ) with
          rfl | hγβ
        · exact (hβNot hγ).elim
        · exact hγβ
      have hqβ : q ∈ Pβ.P := by
        obtain ⟨hqA, hβNot⟩ := ZFSet.mem_sep.mp hq
        refine (mem_fsDomain_iff_dom_subset hβM hInsM hβSubIns).mpr ⟨hAnti.1 hqA, fun γ hγ => ?_⟩
        rcases ZFSet.mem_insert_iff.mp (((mem_fsDomain_iff_dom_subset hInsM aleph2In_mem
          (fun δ hδ => by
            rcases ZFSet.mem_insert_iff.mp hδ with rfl | h
            · exact hβ2
            · exact isOrdinal_aleph2In.isTransitive _ hβ2 h)).mp (hAnti.1 hqA)).2 hγ) with
          rfl | hγβ
        · exact (hβNot hγ).elim
        · exact hγβ
      exact hAnti.2 p (ZFSet.mem_sep.mp hp).1 q (ZFSet.mem_sep.mp hq).1 hne
        ⟨u, fsDomain_mono hβM hInsM hβSubIns huP,
         (fsIter_le_iff_of_mem hβIns (ZFSet.mem_insert_of_mem _ hβ2) hβSubIns huP hpβ).mpr hup,
         (fsIter_le_iff_of_mem hβIns (ZFSet.mem_insert_of_mem _ hβ2) hβSubIns huP hqβ).mpr huq⟩
  have hA₁Unc : ¬ IsCountableIn M.carrier A₁ := fun hA₁Cnt => by
    have hSub : A ⊆ A₀ ∪ A₁ := fun p hp => by
      by_cases h : β ∈ dom p
      · exact ZFSet.mem_union.mpr (Or.inr (ZFSet.mem_sep.mpr ⟨hp, h⟩))
      · exact ZFSet.mem_union.mpr (Or.inl (ZFSet.mem_sep.mpr ⟨hp, h⟩))
    exact hUnc (isCountableIn_of_subset hAM (TransitiveModel.union_mem hA₀M hA₁M) hSub
      (isCountableIn_union hA₀M hA₁M hA₀Cnt hA₁Cnt))
  have hA₁Anti : Pβ1.IsAntichain A₁ :=
    ⟨fun p hp => hAnti.1 (ZFSet.mem_sep.mp hp).1,
     fun p hp q hq hne => hAnti.2 p (ZFSet.mem_sep.mp hp).1 q (ZFSet.mem_sep.mp hq).1 hne⟩
  by_cases hGood : FSStageGood M.carrier β (fsIterLe M.carrier book β) (apply book β)
  · exact fsIter_hasCCC_succ_good M hBookM hBookFunc hβ2 hβIns hCCCβ hGood hA₁M hA₁Unc hA₁Anti
      fun p hp => (ZFSet.mem_sep.mp hp).2
  · -- When `¬ FSStageGood`, restrictions `{ restrict p β | p ∈ A₁ }` form an uncountable antichain.
    let R := ZFSet.sep (fun q => ∃ p ∈ A₁,
        (∀ z ∈ q, z ∈ p ∧ ∃ γ ∈ β, ∃ η ∈ aleph1In M.carrier, z = ZFSet.pair γ η) ∧
        (∀ z ∈ p, (∃ γ ∈ β, ∃ η ∈ aleph1In M.carrier, z = ZFSet.pair γ η) → z ∈ q)) Pβ.P
    have hRM : R ∈ M.carrier := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ p ∈ ρ 1,
            (∀ z ∈ ρ 0, z ∈ p ∧ ∃ γ ∈ ρ 2, ∃ η ∈ ρ 3, z = ZFSet.pair γ η) ∧
            (∀ z ∈ p, (∃ γ ∈ ρ 2, ∃ η ∈ ρ 3, z = ZFSet.pair γ η) → z ∈ ρ 0)) :=
        PureDelta0.bex 1 ((PureDelta0.ball 1 ((PureDelta0.mem 0 1).and
          (PureDelta0.bex 4 (PureDelta0.bex 6 (PureDelta0.isPair 1 0 2))))).and
          (PureDelta0.ball 0 ((PureDelta0.bex 4 (PureDelta0.bex 6
            (PureDelta0.isPair 1 0 2))).imp (PureDelta0.mem 0 2))))
      have hD1 := hRaw.toDefinable1 (M := M.carrier) [A₁, β, aleph1In M.carrier] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl
        · exact hA₁M
        · exact hβM
        · exact aleph1In_mem)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList,
          List.getD_cons_zero, List.getD_cons_succ]) Pβ.P_mem
    have hMemR : ∀ q, q ∈ R ↔ ∃ p ∈ A₁, q = restrict p β := by
      intro q; simp only [R, ZFSet.mem_sep]
      constructor
      · rintro ⟨_, p, hpA₁, h1, h2⟩
        refine ⟨p, hpA₁, ?_⟩
        ext z; constructor
        · intro hz; obtain ⟨hzp, γ, hγβ, η, _, rfl⟩ := h1 z hz
          exact mem_restrict.mpr ⟨hzp, γ, hγβ, η, rfl⟩
        · intro hz; obtain ⟨hzp, γ, hγβ, η, rfl⟩ := mem_restrict.mp hz
          exact h2 _ hzp ⟨γ, hγβ, η,
            (ZFSet.pair_mem_prod.mp (((mem_fsDomain hInsM).mp (hA₁Anti.1 hpA₁)).2.1 hzp)).2, rfl⟩
      · rintro ⟨p, hpA₁, rfl⟩
        exact ⟨restrict_mem_fsDomain hInsM hβM hβSubIns (hA₁Anti.1 hpA₁), p, hpA₁,
          fun z hz => by
            obtain ⟨hzp, γ, hγβ, η, rfl⟩ := mem_restrict.mp hz
            exact ⟨hzp, γ, hγβ, η,
              (ZFSet.pair_mem_prod.mp (((mem_fsDomain hInsM).mp (hA₁Anti.1 hpA₁)).2.1 hzp)).2, rfl⟩,
          fun z hzp ⟨γ, hγβ, η, _, hzeq⟩ => mem_restrict.mpr ⟨hzp, γ, hγβ, η, hzeq⟩⟩
    have hNoComp : ∀ p₁ ∈ A₁, ∀ p₂ ∈ A₁, p₁ ≠ p₂ → ¬ Pβ.Compat (restrict p₁ β) (restrict p₂ β) := by
      intro p₁ hp₁ p₂ hp₂ hne ⟨u, huP, hu₁, hu₂⟩
      obtain ⟨hrDom, hr₁, hr₂⟩ := fsIter_succ_amalgamate hβ2 (hA₁Anti.1 hp₁) (hA₁Anti.1 hp₂)
        (ZFSet.mem_sep.mp hp₁).2 (ZFSet.mem_sep.mp hp₂).2 huP
        (omega_subset_alephNatIn 1 (zfNat_mem_omega 0)) hu₁ hu₂ (fun h => (hGood h).elim)
      exact hA₁Anti.2 p₁ hp₁ p₂ hp₂ hne ⟨_, hrDom, hr₁, hr₂⟩
    have hRAnti : Pβ.IsAntichain R := by
      refine ⟨ZFSet.sep_subset, fun q₁ hq₁ q₂ hq₂ hne => ?_⟩
      obtain ⟨p₁, hp₁, rfl⟩ := (hMemR q₁).mp hq₁
      obtain ⟨p₂, hp₂, rfl⟩ := (hMemR q₂).mp hq₂
      exact hNoComp p₁ hp₁ p₂ hp₂ (fun hEq => hne (hEq ▸ rfl))
    -- Build injection `A₁ ↪ R` via `p ↦ restrict p β`.
    let g := ZFSet.sep (fun pr => ∃ p ∈ A₁, ∃ q ∈ R, pr = ZFSet.pair p q ∧
        (∀ z ∈ q, z ∈ p ∧ ∃ γ ∈ β, ∃ η ∈ aleph1In M.carrier, z = ZFSet.pair γ η) ∧
        (∀ z ∈ p, (∃ γ ∈ β, ∃ η ∈ aleph1In M.carrier, z = ZFSet.pair γ η) → z ∈ q))
      (ZFSet.prod A₁ R)
    have hgM : g ∈ M.carrier := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ p ∈ ρ 1, ∃ q ∈ ρ 2, ρ 0 = ZFSet.pair p q ∧
            (∀ z ∈ q, z ∈ p ∧ ∃ γ ∈ ρ 3, ∃ η ∈ ρ 4, z = ZFSet.pair γ η) ∧
            (∀ z ∈ p, (∃ γ ∈ ρ 3, ∃ η ∈ ρ 4, z = ZFSet.pair γ η) → z ∈ q)) :=
        PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
          ((PureDelta0.ball 0 ((PureDelta0.mem 0 2).and
            (PureDelta0.bex 6 (PureDelta0.bex 8 (PureDelta0.isPair 1 0 2))))).and
           (PureDelta0.ball 1 ((PureDelta0.bex 6 (PureDelta0.bex 8
             (PureDelta0.isPair 1 0 2))).imp (PureDelta0.mem 0 1))))))
      have hD1 := hRaw.toDefinable1 (M := M.carrier) [A₁, R, β, aleph1In M.carrier] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl
        · exact hA₁M
        · exact hRM
        · exact hβM
        · exact aleph1In_mem)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList,
          List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem hA₁M hRM)
    have hgInj : HasInjectionIn M.carrier A₁ R := by
      refine ⟨g, hgM, ⟨ZFSet.sep_subset, fun p hp => ?_⟩, fun p₁ _ p₂ _ q _ h1 h2 => ?_⟩
      · have hqR : restrict p β ∈ R := (hMemR _).mpr ⟨p, hp, rfl⟩
        refine ⟨restrict p β, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp, hqR⟩,
          p, hp, restrict p β, hqR, rfl, fun z hz => by
            obtain ⟨hzp, γ, hγβ, η, rfl⟩ := mem_restrict.mp hz
            exact ⟨hzp, γ, hγβ, η,
              (ZFSet.pair_mem_prod.mp (((mem_fsDomain hInsM).mp (hA₁Anti.1 hp)).2.1 hzp)).2, rfl⟩,
          fun z hzp ⟨γ, hγβ, η, _, hzeq⟩ => mem_restrict.mpr ⟨hzp, γ, hγβ, η, hzeq⟩⟩,
          fun q' hq' => ?_⟩
        obtain ⟨_, _, _, _, _, hpq, h1, h2⟩ := ZFSet.mem_sep.mp hq'
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq
        ext z; constructor
        · intro hz; obtain ⟨hzp, γ, hγβ, η, _, rfl⟩ := h1 z hz
          exact mem_restrict.mpr ⟨hzp, γ, hγβ, η, rfl⟩
        · intro hz; obtain ⟨hzp, γ, hγβ, η, rfl⟩ := mem_restrict.mp hz
          exact h2 _ hzp ⟨γ, hγβ, η,
            (ZFSet.pair_mem_prod.mp (((mem_fsDomain hInsM).mp (hA₁Anti.1 hp)).2.1 hzp)).2, rfl⟩
      · obtain ⟨_, _, hp₁, _, _, hpq1, h1a, h1b⟩ := ZFSet.mem_sep.mp h1
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq1
        obtain ⟨_, _, hp₂, _, _, hpq2, h2a, h2b⟩ := ZFSet.mem_sep.mp h2
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq2
        have hEq1 : q = restrict p₁ β := by
          ext z; constructor
          · intro hz; obtain ⟨hzp, γ, hγβ, η, _, rfl⟩ := h1a z hz
            exact mem_restrict.mpr ⟨hzp, γ, hγβ, η, rfl⟩
          · intro hz; obtain ⟨hzp, γ, hγβ, η, rfl⟩ := mem_restrict.mp hz
            exact h1b _ hzp ⟨γ, hγβ, η,
              (ZFSet.pair_mem_prod.mp (((mem_fsDomain hInsM).mp (hA₁Anti.1 hp₁)).2.1 hzp)).2, rfl⟩
        have hEq2 : q = restrict p₂ β := by
          ext z; constructor
          · intro hz; obtain ⟨hzp, γ, hγβ, η, _, rfl⟩ := h2a z hz
            exact mem_restrict.mpr ⟨hzp, γ, hγβ, η, rfl⟩
          · intro hz; obtain ⟨hzp, γ, hγβ, η, rfl⟩ := mem_restrict.mp hz
            exact h2b _ hzp ⟨γ, hγβ, η,
              (ZFSet.pair_mem_prod.mp (((mem_fsDomain hInsM).mp (hA₁Anti.1 hp₂)).2.1 hzp)).2, rfl⟩
        by_contra hne
        have hqP : q ∈ Pβ.P := hEq1 ▸ restrict_mem_fsDomain hInsM hβM hβSubIns (hA₁Anti.1 hp₁)
        exact hNoComp p₁ hp₁ p₂ hp₂ hne ⟨q, hqP, hEq1 ▸ Pβ.le_refl q hqP, hEq2 ▸ Pβ.le_refl q hqP⟩
    exact hA₁Unc (isCountableIn_of_hasInjectionIn hA₁M hRM hgInj (hCCCβ R hRM hRAnti))

omit [TransitiveModel M] in
/-- Every finite subset `d` of a limit ordinal `α` is bounded below `α`. -/
private theorem exists_bound_finite_subset_limit {α d : ZFSet.{u}}
    (hαOrd : ZFSet.IsOrdinal α) (hαNe : α ≠ ∅) (hαLim : ∀ β ∈ α, insert β β ∈ α)
    (hdSub : d ⊆ α) (hdFin : IsFiniteIn M d) : ∃ β ∈ α, d ⊆ β := by
  obtain ⟨n, f, _, hfBij⟩ := hdFin
  have h0α : (∅ : ZFSet.{u}) ∈ α := by
    rcases ZFSet.IsOrdinal.mem_trichotomous ZFSet.isOrdinal_empty hαOrd with h | h | h
    · exact h
    · exact (hαNe h.symm).elim
    · exact (ZFSet.notMem_empty _ h).elim
  have hAux : ∀ k ≤ n, ∃ β ∈ α, ∀ j < k, apply f (zfNat.{u} j) ∈ β := by
    intro k; induction k with
    | zero => intro _; exact ⟨∅, h0α, fun _ hj => (Nat.not_lt_zero _ hj).elim⟩
    | succ k ih =>
      intro hkn
      obtain ⟨β₁, hβ₁α, hβ₁⟩ := ih (Nat.le_of_succ_le hkn)
      have hkMem : zfNat.{u} k ∈ zfNat.{u} n := (zfNat_mem_zfNat_iff k n).mpr hkn
      have hkf := pair_apply_mem (isFunction_of_isFunc hfBij.1.1)
        ((dom_eq_of_isFunc hfBij.1.1).symm ▸ hkMem)
      have hγα : apply f (zfNat.{u} k) ∈ α := hdSub (ZFSet.pair_mem_prod.mp (hfBij.1.1.1 hkf)).2
      have hγIns : insert (apply f (zfNat.{u} k)) (apply f (zfNat.{u} k)) ∈ α := hαLim _ hγα
      rcases ZFSet.IsOrdinal.mem_trichotomous (hαOrd.mem hβ₁α) (hαOrd.mem hγIns) with
        hlt | heq | hgt
      · refine ⟨insert (apply f (zfNat.{u} k)) (apply f (zfNat.{u} k)), hγIns, fun j hj => ?_⟩
        rcases Nat.lt_succ_iff_lt_or_eq.mp hj with hjk | rfl
        · exact (hαOrd.mem hγIns).isTransitive _ hlt (hβ₁ j hjk)
        · exact ZFSet.mem_insert _ _
      · refine ⟨β₁, hβ₁α, fun j hj => ?_⟩
        rcases Nat.lt_succ_iff_lt_or_eq.mp hj with hjk | rfl
        · exact hβ₁ j hjk
        · rw [heq]; exact ZFSet.mem_insert _ _
      · refine ⟨β₁, hβ₁α, fun j hj => ?_⟩
        rcases Nat.lt_succ_iff_lt_or_eq.mp hj with hjk | rfl
        · exact hβ₁ j hjk
        · exact (hαOrd.mem hβ₁α).isTransitive _ hgt (ZFSet.mem_insert _ _)
  obtain ⟨β, hβα, hβ⟩ := hAux n le_rfl
  refine ⟨β, hβα, fun x hx => ?_⟩
  obtain ⟨k, hk, hkx⟩ := hfBij.2.2 x hx
  have hkEx : ∃ j < n, k = zfNat.{u} j := by
    clear hkx hβ hAux hfBij
    induction n with
    | zero => exact (ZFSet.notMem_empty k hk).elim
    | succ m ihm =>
      rcases ZFSet.mem_insert_iff.mp hk with rfl | hkm
      · exact ⟨m, Nat.lt_succ_self m, rfl⟩
      · obtain ⟨j, hjm, rfl⟩ := ihm hkm; exact ⟨j, Nat.lt_succ_of_lt hjm, rfl⟩
  obtain ⟨j, hjn, rfl⟩ := hkEx
  rw [← apply_eq_of_mem (isFunction_of_isFunc hfBij.1.1) hkx]
  exact hβ j hjn

/-- Amalgamation at a limit stage `α`: if `p₁, p₂ ∈ P_α` have `dom p₁ ∩ dom p₂ ⊆ β` (`β ∈ α`)
and `u ∈ P_β` satisfies `u ≤_β restrict p₁ β` and `u ≤_β restrict p₂ β`, then
`w := u ∪ (p₁ \ restrict p₁ β) ∪ (p₂ \ restrict p₂ β) ∈ P_α` extends both `p₁` and `p₂`. -/
private theorem fsIter_limit_amalgamate {book α β p₁ p₂ u : ZFSet.{u}}
    (hα : α ∈ insert (aleph2In M) (aleph2In M)) (hβα : β ∈ α)
    (hp₁ : p₁ ∈ fsDomain M α) (hp₂ : p₂ ∈ fsDomain M α)
    (hDisj : ∀ γ, γ ∈ dom p₁ → γ ∈ dom p₂ → γ ∈ β) (hu : u ∈ fsDomain M β)
    (hu₁ : ZFSet.pair u (restrict p₁ β) ∈ fsIterLe M book β)
    (hu₂ : ZFSet.pair u (restrict p₂ β) ∈ fsIterLe M book β) :
    let w := (u ∪ (p₁ \ restrict p₁ β)) ∪ (p₂ \ restrict p₂ β)
    w ∈ fsDomain M α ∧
      ZFSet.pair w p₁ ∈ fsIterLe M book α ∧ ZFSet.pair w p₂ ∈ fsIterLe M book α := by
  have hω2M : aleph2In M ∈ M := aleph2In_mem
  have hω2Ord : ZFSet.IsOrdinal (aleph2In M) := isOrdinal_aleph2In
  have hαM : α ∈ M := by
    rcases ZFSet.mem_insert_iff.mp hα with rfl | h
    · exact hω2M
    · exact TransitiveModel.trans hω2M h
  have hαSub : α ⊆ aleph2In M := by
    rcases ZFSet.mem_insert_iff.mp hα with rfl | h
    · exact fun _ h => h
    · exact fun γ hγ => hω2Ord.isTransitive _ h hγ
  have hαOrd : ZFSet.IsOrdinal α := by
    rcases ZFSet.mem_insert_iff.mp hα with rfl | h
    · exact hω2Ord
    · exact hω2Ord.mem h
  have hβ2 : β ∈ aleph2In M := hαSub hβα
  have hβM : β ∈ M := TransitiveModel.trans hω2M hβ2
  have hβSub : β ⊆ aleph2In M := fun γ hγ => hω2Ord.isTransitive _ hβ2 hγ
  have hβSubα : β ⊆ α := fun γ hγ => hαOrd.isTransitive _ hβα hγ
  have hβOrd : ZFSet.IsOrdinal β := hω2Ord.mem hβ2
  obtain ⟨hp₁M, hp₁Sub, hp₁Fn, hp₁Fin⟩ := (mem_fsDomain hαM).mp hp₁
  obtain ⟨hp₂M, hp₂Sub, hp₂Fn, hp₂Fin⟩ := (mem_fsDomain hαM).mp hp₂
  obtain ⟨huM, huSub, huFn, huFin⟩ := (mem_fsDomain hβM).mp hu
  let w := (u ∪ (p₁ \ restrict p₁ β)) ∪ (p₂ \ restrict p₂ β)
  have hwM : w ∈ M := TransitiveModel.union_mem
    (TransitiveModel.union_mem huM (TransitiveModel.sdiff_mem hp₁M (restrict_mem hp₁M hβM)))
    (TransitiveModel.sdiff_mem hp₂M (restrict_mem hp₂M hβM))
  have hwSub : w ⊆ ZFSet.prod α (aleph1In M) := fun z hz => by
    rcases ZFSet.mem_union.mp hz with h1 | h2
    · rcases ZFSet.mem_union.mp h1 with hzu | hz1
      · obtain ⟨γ, hγ, ξ, hξ, rfl⟩ := ZFSet.mem_prod.mp (huSub hzu)
        exact ZFSet.pair_mem_prod.mpr ⟨hβSubα hγ, hξ⟩
      · exact hp₁Sub (ZFSet.mem_sdiff.mp hz1).1
    · exact hp₂Sub (ZFSet.mem_sdiff.mp h2).1
  have hNotβ : ∀ {p γ ξ}, ZFSet.pair γ ξ ∈ p \ restrict p β → γ ∉ β := fun {p γ ξ} h hγβ =>
    (ZFSet.mem_sdiff.mp h).2 (mem_restrict.mpr ⟨(ZFSet.mem_sdiff.mp h).1, γ, hγβ, ξ, rfl⟩)
  have hwFn : IsFunction w := by
    refine ⟨fun z hz => by
      obtain ⟨γ, _, ξ, _, rfl⟩ := ZFSet.mem_prod.mp (hwSub hz); exact ⟨γ, ξ, rfl⟩,
      fun γ ξ₁ ξ₂ h1 h2 => ?_⟩
    rcases ZFSet.mem_union.mp h1 with h1a | h1b <;>
      rcases ZFSet.mem_union.mp h2 with h2a | h2b
    · rcases ZFSet.mem_union.mp h1a with h1u | h1p <;>
        rcases ZFSet.mem_union.mp h2a with h2u | h2p
      · exact huFn.2 γ ξ₁ ξ₂ h1u h2u
      · exact (hNotβ h2p (ZFSet.pair_mem_prod.mp (huSub h1u)).1).elim
      · exact (hNotβ h1p (ZFSet.pair_mem_prod.mp (huSub h2u)).1).elim
      · exact hp₁Fn.2 γ ξ₁ ξ₂ (ZFSet.mem_sdiff.mp h1p).1 (ZFSet.mem_sdiff.mp h2p).1
    · rcases ZFSet.mem_union.mp h1a with h1u | h1p
      · exact (hNotβ h2b (ZFSet.pair_mem_prod.mp (huSub h1u)).1).elim
      · exact (hNotβ h1p (hDisj γ (mem_dom.mpr ⟨ξ₁, (ZFSet.mem_sdiff.mp h1p).1⟩)
          (mem_dom.mpr ⟨ξ₂, (ZFSet.mem_sdiff.mp h2b).1⟩))).elim
    · rcases ZFSet.mem_union.mp h2a with h2u | h2p
      · exact (hNotβ h1b (ZFSet.pair_mem_prod.mp (huSub h2u)).1).elim
      · exact (hNotβ h2p (hDisj γ (mem_dom.mpr ⟨ξ₂, (ZFSet.mem_sdiff.mp h2p).1⟩)
          (mem_dom.mpr ⟨ξ₁, (ZFSet.mem_sdiff.mp h1b).1⟩))).elim
    · exact hp₂Fn.2 γ ξ₁ ξ₂ (ZFSet.mem_sdiff.mp h1b).1 (ZFSet.mem_sdiff.mp h2b).1
  have hwDomSub : dom w ⊆ (dom u ∪ dom p₁) ∪ dom p₂ := fun γ hγ => by
    obtain ⟨ξ, hγξ⟩ := mem_dom.mp hγ
    rcases ZFSet.mem_union.mp hγξ with h1 | h2
    · rcases ZFSet.mem_union.mp h1 with hu' | hp1'
      · exact ZFSet.mem_union.mpr (Or.inl (ZFSet.mem_union.mpr (Or.inl (mem_dom.mpr ⟨ξ, hu'⟩))))
      · exact ZFSet.mem_union.mpr (Or.inl (ZFSet.mem_union.mpr
          (Or.inr (mem_dom.mpr ⟨ξ, (ZFSet.mem_sdiff.mp hp1').1⟩))))
    · exact ZFSet.mem_union.mpr (Or.inr (mem_dom.mpr ⟨ξ, (ZFSet.mem_sdiff.mp h2).1⟩))
  have hwDom : w ∈ fsDomain M α := (mem_fsDomain hαM).mpr ⟨hwM, hwSub, hwFn,
    isFiniteIn_of_subset (dom_mem hwM)
      (TransitiveModel.union_mem (TransitiveModel.union_mem (dom_mem huM) (dom_mem hp₁M))
        (dom_mem hp₂M)) hwDomSub
      (isFiniteIn_union (TransitiveModel.union_mem (dom_mem huM) (dom_mem hp₁M)) (dom_mem hp₂M)
        (isFiniteIn_union (dom_mem huM) (dom_mem hp₁M) huFin hp₁Fin) hp₂Fin)⟩
  have hRestrW : restrict w β = u := by
    ext z; constructor
    · intro hz; obtain ⟨hzw, γ, hγβ, ξ, rfl⟩ := mem_restrict.mp hz
      rcases ZFSet.mem_union.mp hzw with h1 | h2
      · rcases ZFSet.mem_union.mp h1 with hzu | hz1
        · exact hzu
        · exact (hNotβ hz1 hγβ).elim
      · exact (hNotβ h2 hγβ).elim
    · intro hzu; obtain ⟨γ, hγβ, ξ, _, rfl⟩ := ZFSet.mem_prod.mp (huSub hzu)
      exact mem_restrict.mpr ⟨ZFSet.mem_union.mpr (Or.inl (ZFSet.mem_union.mpr (Or.inl hzu))),
        γ, hγβ, ξ, rfl⟩
  have hLe : ∀ p, p ∈ fsDomain M α → ZFSet.pair u (restrict p β) ∈ fsIterLe M book β →
      (p \ restrict p β) ⊆ w → ZFSet.pair w p ∈ fsIterLe M book α := by
    intro p hp hup hSubW
    rw [mem_fsIterLe_iff hαSub hαM]
    obtain ⟨_, _, hdomu, hCondu⟩ := (mem_fsIterLe_iff hβSub hβM).mp hup
    have hpFn := ((mem_fsDomain hαM).mp hp).2.2.1
    refine ⟨hwDom, hp, fun γ hγ => ?_, fun γ hγ hGood => ?_⟩
    · by_cases hγβ : γ ∈ β
      · have hγu : γ ∈ dom u := hdomu (dom_restrict ▸ ZFSet.mem_inter.mpr ⟨hγ, hγβ⟩)
        obtain ⟨ξ, hγξ⟩ := mem_dom.mp hγu
        exact mem_dom.mpr ⟨ξ, ZFSet.mem_union.mpr (Or.inl (ZFSet.mem_union.mpr (Or.inl hγξ)))⟩
      · obtain ⟨ξ, hγξ⟩ := mem_dom.mp hγ
        refine mem_dom.mpr ⟨ξ, hSubW (ZFSet.mem_sdiff.mpr ⟨hγξ, fun h => ?_⟩)⟩
        obtain ⟨_, γ', hγ'β, _, hEq⟩ := mem_restrict.mp h
        obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp hEq; exact hγβ hγ'β
    · by_cases hγβ : γ ∈ β
      · have hγSubβ : γ ⊆ β := fun δ hδ => hβOrd.isTransitive _ hγβ hδ
        have hγrp : γ ∈ dom (restrict p β) := dom_restrict ▸ ZFSet.mem_inter.mpr ⟨hγ, hγβ⟩
        have hγu : γ ∈ dom u := hdomu hγrp
        have hγw : γ ∈ dom w := by
          obtain ⟨ξ, hγξ⟩ := mem_dom.mp hγu
          exact mem_dom.mpr ⟨ξ, ZFSet.mem_union.mpr (Or.inl (ZFSet.mem_union.mpr (Or.inl hγξ)))⟩
        rw [← restrict_restrict_of_subset hγSubβ, hRestrW,
          ← apply_restrict hwFn hγw hγβ, hRestrW, ← apply_restrict hpFn hγ hγβ]
        exact hCondu γ hγrp hGood
      · have hγα : γ ∈ α := ((mem_fsDomain_iff_dom_subset hαM hω2M hαSub).mp hp).2 hγ
        have hγ2 : γ ∈ aleph2In M := hαSub hγα
        have hγM : γ ∈ M := TransitiveModel.trans hω2M hγ2
        have hγSub : γ ⊆ aleph2In M := fun δ hδ => hω2Ord.isTransitive _ hγ2 hδ
        have hγSubα : γ ⊆ α := fun δ hδ => hαOrd.isTransitive _ hγα hδ
        have hγξ := pair_apply_mem hpFn hγ
        have hAppEq : apply w γ = apply p γ := apply_eq_of_mem hwFn
          (hSubW (ZFSet.mem_sdiff.mpr ⟨hγξ, fun h => by
            obtain ⟨_, γ', hγ'β, _, hEq⟩ := mem_restrict.mp h
            obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp hEq; exact hγβ hγ'β⟩))
        rw [hAppEq]
        have hξ1 := (ZFSet.pair_mem_prod.mp (((mem_fsDomain hαM).mp hp).2.1 hγξ)).2
        have hwγ : restrict w γ ∈ fsDomain M γ := restrict_mem_fsDomain hαM hγM hγSubα hwDom
        have h0le : ZFSet.pair (restrict w γ) ∅ ∈ fsIterLe M book γ := by
          rw [mem_fsIterLe_iff hγSub hγM]
          refine ⟨hwγ, empty_mem_fsDomain hγM, fun _ h => ?_, fun _ h => ?_⟩
          · obtain ⟨_, h0⟩ := mem_dom.mp h; exact (ZFSet.notMem_empty _ h0).elim
          · obtain ⟨_, h0⟩ := mem_dom.mp h; exact (ZFSet.notMem_empty _ h0).elim
        exact fsNameMem_of_le (fsIterLe_preorder_and_restrict (M := M) (book := book) γ
          (ZFSet.mem_insert_of_mem _ hγ2)).2.1 h0le (hGood.1.1 (apply p γ) hξ1)
  exact ⟨hwDom,
    hLe p₁ hp₁ hu₁ (fun z hz => ZFSet.mem_union.mpr (Or.inl (ZFSet.mem_union.mpr (Or.inr hz)))),
    hLe p₂ hp₂ hu₂ (fun z hz => ZFSet.mem_union.mpr (Or.inr hz))⟩

/-- Limit-stage subcase where `{ dom p | p ∈ A }` is countable: some fiber `{ p ∈ A | dom p = d }`
is uncountable and embeds in an earlier stage `P_β`. -/
private theorem fsIter_hasCCC_limit_cntDom {book α A D : ZFSet.{u}}
    (hBookM : book ∈ M) (hBookFunc : ZFSet.IsFunc (aleph2In M) (fsNicePreorders M) book)
    (hα : α ∈ insert (aleph2In M) (aleph2In M)) (hαNe : α ≠ ∅)
    (hαLim : ∀ β ∈ α, insert β β ∈ α)
    (hIH : ∀ β (hβα : β ∈ α), HasCCC M (fsIterPoset M book hBookM hBookFunc β
      (ZFSet.mem_insert_of_mem _ (by
        rcases ZFSet.mem_insert_iff.mp hα with rfl | h
        · exact hβα
        · exact isOrdinal_aleph2In.isTransitive _ h hβα))))
    (hAM : A ∈ M) (hUnc : ¬ IsCountableIn M A)
    (hAnti : (fsIterPoset M book hBookM hBookFunc α hα).IsAntichain A)
    (hDM : D ∈ M) (hMemD : ∀ d, d ∈ D ↔ ∃ p ∈ A, d = dom p) (hDCnt : IsCountableIn M D) :
    False := by
  have hω2M : aleph2In M ∈ M := aleph2In_mem
  have hω2Ord : ZFSet.IsOrdinal (aleph2In M) := isOrdinal_aleph2In
  have hαM : α ∈ M := by
    rcases ZFSet.mem_insert_iff.mp hα with rfl | h
    · exact hω2M
    · exact TransitiveModel.trans hω2M h
  have hαSub : α ⊆ aleph2In M := by
    rcases ZFSet.mem_insert_iff.mp hα with rfl | h
    · exact fun _ h => h
    · exact fun γ hγ => hω2Ord.isTransitive _ h hγ
  have hαOrd : ZFSet.IsOrdinal α := by
    rcases ZFSet.mem_insert_iff.mp hα with rfl | h
    · exact hω2Ord
    · exact hω2Ord.mem h
  have hExUnc : ∃ d ∈ D, ¬ IsCountableIn M (ZFSet.sep (fun p => dom p = d) A) := by
    by_contra hAllCnt; push Not at hAllCnt
    let F := ZFSet.sep (fun S => ∃ d ∈ D,
        (∀ p ∈ S, p ∈ A ∧ (∀ γ ∈ dom p, γ ∈ d) ∧ ∀ γ ∈ d, γ ∈ dom p) ∧
        (∀ p ∈ A, ((∀ γ ∈ dom p, γ ∈ d) ∧ ∀ γ ∈ d, γ ∈ dom p) → p ∈ S))
      (TransitiveModel.powersetIn M A)
    have hFM : F ∈ M := by
      have hDomEq : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          (∀ γ ∈ dom (ρ 0), γ ∈ ρ 1) ∧ ∀ γ ∈ ρ 1, γ ∈ dom (ρ 0)) :=
        (PureDelta0.ball_dom 0 (PureDelta0.mem 0 2)).and
          (PureDelta0.ball 1 (PureDelta0.mem_dom 0 1))
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ d ∈ ρ 1,
            (∀ p ∈ ρ 0, p ∈ ρ 2 ∧ (∀ γ ∈ dom p, γ ∈ d) ∧ ∀ γ ∈ d, γ ∈ dom p) ∧
            (∀ p ∈ ρ 2, ((∀ γ ∈ dom p, γ ∈ d) ∧ ∀ γ ∈ d, γ ∈ dom p) → p ∈ ρ 0)) :=
        PureDelta0.bex 1 ((PureDelta0.ball 1 ((PureDelta0.mem 0 4).and hDomEq)).and
          (PureDelta0.ball 3 (hDomEq.imp (PureDelta0.mem 0 2))))
      have hD1 := hRaw.toDefinable1 (M := M) [D, A] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl
        · exact hDM
        · exact hAM)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList,
          List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.powersetIn_mem hAM)
    have hMemF : ∀ S, S ∈ F ↔ ∃ d ∈ D, S = ZFSet.sep (fun p => dom p = d) A := by
      intro S; simp only [F, ZFSet.mem_sep, TransitiveModel.mem_powersetIn hAM]
      constructor
      · rintro ⟨_, d, hdD, h1, h2⟩
        refine ⟨d, hdD, ZFSet.ext fun p => ?_⟩
        rw [ZFSet.mem_sep]
        exact ⟨fun hpS => ⟨(h1 p hpS).1, ZFSet.ext fun γ =>
            ⟨fun h => (h1 p hpS).2.1 γ h, fun h => (h1 p hpS).2.2 γ h⟩⟩,
          fun ⟨hpA, hEq⟩ => h2 p hpA ⟨fun _ h => hEq ▸ h, fun _ h => hEq.symm ▸ h⟩⟩
      · rintro ⟨d, hdD, rfl⟩
        have hdM : d ∈ M := TransitiveModel.trans hDM hdD
        have hFibM : ZFSet.sep (fun p => dom p = d) A ∈ M := by
          have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
              (∀ γ ∈ dom (ρ 0), γ ∈ ρ 1) ∧ ∀ γ ∈ ρ 1, γ ∈ dom (ρ 0)) :=
            (PureDelta0.ball_dom 0 (PureDelta0.mem 0 2)).and
              (PureDelta0.ball 1 (PureDelta0.mem_dom 0 1))
          have hD1 := hRaw.toDefinable1 (M := M) [d]
            (fun z hz => by simp only [List.mem_singleton] at hz; exact hz ▸ hdM)
          exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun p _ => by
            simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero]
            exact ⟨fun ⟨h1, h2⟩ => ZFSet.ext fun γ => ⟨fun h => h1 γ h, fun h => h2 γ h⟩,
              fun hEq => ⟨fun _ h => hEq ▸ h, fun _ h => hEq.symm ▸ h⟩⟩) hAM
        exact ⟨⟨hFibM, ZFSet.sep_subset⟩, d, hdD,
          fun p hp => let ⟨hpA, hEq⟩ := ZFSet.mem_sep.mp hp
            ⟨hpA, fun _ h => hEq ▸ h, fun _ h => hEq.symm ▸ h⟩,
          fun p hpA ⟨h1, h2⟩ => ZFSet.mem_sep.mpr ⟨hpA, ZFSet.ext fun γ =>
            ⟨fun h => h1 γ h, fun h => h2 γ h⟩⟩⟩
    let sur := ZFSet.sep (fun pr => ∃ d ∈ D, ∃ S ∈ F, pr = ZFSet.pair d S ∧
        (∀ p ∈ S, p ∈ A ∧ (∀ γ ∈ dom p, γ ∈ d) ∧ ∀ γ ∈ d, γ ∈ dom p) ∧
        (∀ p ∈ A, ((∀ γ ∈ dom p, γ ∈ d) ∧ ∀ γ ∈ d, γ ∈ dom p) → p ∈ S)) (ZFSet.prod D F)
    have hSurM : sur ∈ M := by
      have hDomEq : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          (∀ γ ∈ dom (ρ 0), γ ∈ ρ 2) ∧ ∀ γ ∈ ρ 2, γ ∈ dom (ρ 0)) :=
        (PureDelta0.ball_dom 0 (PureDelta0.mem 0 3)).and
          (PureDelta0.ball 2 (PureDelta0.mem_dom 0 1))
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ d ∈ ρ 1, ∃ S ∈ ρ 2, ρ 0 = ZFSet.pair d S ∧
            (∀ p ∈ S, p ∈ ρ 3 ∧ (∀ γ ∈ dom p, γ ∈ d) ∧ ∀ γ ∈ d, γ ∈ dom p) ∧
            (∀ p ∈ ρ 3, ((∀ γ ∈ dom p, γ ∈ d) ∧ ∀ γ ∈ d, γ ∈ dom p) → p ∈ S)) :=
        PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
          ((PureDelta0.ball 0 ((PureDelta0.mem 0 6).and hDomEq)).and
           (PureDelta0.ball 5 (hDomEq.imp (PureDelta0.mem 0 1))))))
      have hD1 := hRaw.toDefinable1 (M := M) [D, F, A] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl
        · exact hDM
        · exact hFM
        · exact hAM)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList,
          List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem hDM hFM)
    have hFCnt : IsCountableIn M F := by
      refine isCountableIn_of_hasSurjectionIn hFM hDM ⟨sur, hSurM,
        ⟨ZFSet.sep_subset, fun d hdD => ?_⟩, fun S hSF => ?_⟩ hDCnt
      · have hSF : ZFSet.sep (fun p => dom p = d) A ∈ F := (hMemF _).mpr ⟨d, hdD, rfl⟩
        refine ⟨ZFSet.sep (fun p => dom p = d) A,
          ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hdD, hSF⟩,
            d, hdD, _, hSF, rfl,
            fun p hp => let ⟨hpA, hEq⟩ := ZFSet.mem_sep.mp hp
              ⟨hpA, fun _ h => hEq ▸ h, fun _ h => hEq.symm ▸ h⟩,
            fun p hpA ⟨h1, h2⟩ => ZFSet.mem_sep.mpr ⟨hpA, ZFSet.ext fun γ =>
              ⟨fun h => h1 γ h, fun h => h2 γ h⟩⟩⟩, fun S' hS' => ?_⟩
        obtain ⟨_, _, _, _, _, hpq, h1, h2⟩ := ZFSet.mem_sep.mp hS'
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq
        ext p; rw [ZFSet.mem_sep]
        exact ⟨fun hpS => ⟨(h1 p hpS).1, ZFSet.ext fun γ =>
            ⟨fun h => (h1 p hpS).2.1 γ h, fun h => (h1 p hpS).2.2 γ h⟩⟩,
          fun ⟨hpA, hEq⟩ => h2 p hpA ⟨fun _ h => hEq ▸ h, fun _ h => hEq.symm ▸ h⟩⟩
      · obtain ⟨d, hdD, rfl⟩ := (hMemF S).mp hSF
        exact ⟨d, hdD, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hdD, hSF⟩,
          d, hdD, _, hSF, rfl,
          fun p hp => let ⟨hpA, hEq⟩ := ZFSet.mem_sep.mp hp
            ⟨hpA, fun _ h => hEq ▸ h, fun _ h => hEq.symm ▸ h⟩,
          fun p hpA ⟨h1, h2⟩ => ZFSet.mem_sep.mpr ⟨hpA, ZFSet.ext fun γ =>
            ⟨fun h => h1 γ h, fun h => h2 γ h⟩⟩⟩⟩
    have hASubUF : A ⊆ ZFSet.sUnion F := fun p hpA =>
      ZFSet.mem_sUnion.mpr ⟨ZFSet.sep (fun q => dom q = dom p) A,
        (hMemF _).mpr ⟨dom p, (hMemD _).mpr ⟨p, hpA, rfl⟩, rfl⟩,
        ZFSet.mem_sep.mpr ⟨hpA, rfl⟩⟩
    exact hUnc (isCountableIn_of_subset hAM (TransitiveModel.sUnion_mem hFM) hASubUF
      (isCountableIn_sUnion_of_isCountableIn hFM hFCnt fun S hSF => by
        obtain ⟨d, hdD, rfl⟩ := (hMemF S).mp hSF; exact hAllCnt d hdD))
  obtain ⟨d, hdD, hFibUnc⟩ := hExUnc
  obtain ⟨p₀, hp₀A, rfl⟩ := (hMemD d).mp hdD
  have hp₀P := hAnti.1 hp₀A
  obtain ⟨β, hβα, hdomSub⟩ := exists_bound_finite_subset_limit hαOrd hαNe hαLim
    ((mem_fsDomain_iff_dom_subset hαM hω2M hαSub).mp hp₀P).2 ((mem_fsDomain hαM).mp hp₀P).2.2.2
  have hβ2 : β ∈ aleph2In M := hαSub hβα
  have hβM : β ∈ M := TransitiveModel.trans hω2M hβ2
  have hβSubα : β ⊆ α := fun γ hγ => hαOrd.isTransitive _ hβα hγ
  have hFibM : ZFSet.sep (fun p => dom p = dom p₀) A ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        (∀ γ ∈ dom (ρ 0), γ ∈ ρ 1) ∧ ∀ γ ∈ ρ 1, γ ∈ dom (ρ 0)) :=
      (PureDelta0.ball_dom 0 (PureDelta0.mem 0 2)).and
        (PureDelta0.ball 1 (PureDelta0.mem_dom 0 1))
    have hD1 := hRaw.toDefinable1 (M := M) [dom p₀] (fun z hz => by
      simp only [List.mem_singleton] at hz; exact hz ▸ TransitiveModel.trans hDM hdD)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun p _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero]
      exact ⟨fun ⟨h1, h2⟩ => ZFSet.ext fun γ => ⟨fun h => h1 γ h, fun h => h2 γ h⟩,
        fun hEq => ⟨fun _ h => hEq ▸ h, fun _ h => hEq.symm ▸ h⟩⟩) hAM
  have hFibAnti : (fsIterPoset M book hBookM hBookFunc β
      (ZFSet.mem_insert_of_mem _ hβ2)).IsAntichain (ZFSet.sep (fun p => dom p = dom p₀) A) := by
    refine ⟨fun p hp => ?_, fun p hp q hq hne ⟨u, huP, hup, huq⟩ => ?_⟩
    · obtain ⟨hpA, hEq⟩ := ZFSet.mem_sep.mp hp
      exact (mem_fsDomain_iff_dom_subset hβM hαM hβSubα).mpr ⟨hAnti.1 hpA, hEq ▸ hdomSub⟩
    · obtain ⟨hpA, hEqP⟩ := ZFSet.mem_sep.mp hp
      obtain ⟨hqA, hEqQ⟩ := ZFSet.mem_sep.mp hq
      have hpβ := (mem_fsDomain_iff_dom_subset hβM hαM hβSubα).mpr ⟨hAnti.1 hpA, hEqP ▸ hdomSub⟩
      have hqβ := (mem_fsDomain_iff_dom_subset hβM hαM hβSubα).mpr ⟨hAnti.1 hqA, hEqQ ▸ hdomSub⟩
      exact hAnti.2 p hpA q hqA hne ⟨u, fsDomain_mono hβM hαM hβSubα huP,
        (fsIter_le_iff_of_mem hα (ZFSet.mem_insert_of_mem _ hβ2) hβSubα huP hpβ).mpr hup,
        (fsIter_le_iff_of_mem hα (ZFSet.mem_insert_of_mem _ hβ2) hβSubα huP hqβ).mpr huq⟩
  exact hFibUnc (hIH β hβα _ hFibM hFibAnti)

/-- Limit-stage subcase where `{ dom p | p ∈ A }` is uncountable: apply `delta_system_lemma`
and push the `Δ`-system restrictions down to stage `β < α` above the finite root `r`. -/
private theorem fsIter_hasCCC_limit_delta {book α A D : ZFSet.{u}}
    (hBookM : book ∈ M) (hBookFunc : ZFSet.IsFunc (aleph2In M) (fsNicePreorders M) book)
    (hα : α ∈ insert (aleph2In M) (aleph2In M)) (hαNe : α ≠ ∅)
    (hαLim : ∀ β ∈ α, insert β β ∈ α)
    (hIH : ∀ β (hβα : β ∈ α), HasCCC M (fsIterPoset M book hBookM hBookFunc β
      (ZFSet.mem_insert_of_mem _ (by
        rcases ZFSet.mem_insert_iff.mp hα with rfl | h
        · exact hβα
        · exact isOrdinal_aleph2In.isTransitive _ h hβα))))
    (hAM : A ∈ M) (hAnti : (fsIterPoset M book hBookM hBookFunc α hα).IsAntichain A)
    (hDM : D ∈ M) (hMemD : ∀ d, d ∈ D ↔ ∃ p ∈ A, d = dom p) (hDUnc : ¬ IsCountableIn M D) :
    False := by
  have hω2M : aleph2In M ∈ M := aleph2In_mem
  have hω2Ord : ZFSet.IsOrdinal (aleph2In M) := isOrdinal_aleph2In
  have hαM : α ∈ M := by
    rcases ZFSet.mem_insert_iff.mp hα with rfl | h
    · exact hω2M
    · exact TransitiveModel.trans hω2M h
  have hαSub : α ⊆ aleph2In M := by
    rcases ZFSet.mem_insert_iff.mp hα with rfl | h
    · exact fun _ h => h
    · exact fun γ hγ => hω2Ord.isTransitive _ h hγ
  have hαOrd : ZFSet.IsOrdinal α := by
    rcases ZFSet.mem_insert_iff.mp hα with rfl | h
    · exact hω2Ord
    · exact hω2Ord.mem h
  have hDFin : ∀ d ∈ D, IsFiniteIn M d := fun d hd => by
    obtain ⟨p, hpA, rfl⟩ := (hMemD d).mp hd; exact ((mem_fsDomain hαM).mp (hAnti.1 hpA)).2.2.2
  obtain ⟨B, hBM, hBSubD, hBUnc, r, hrM, hDelta⟩ := delta_system_lemma hDM hDUnc hDFin
  have hTwo : ∃ d₁ ∈ B, ∃ d₂ ∈ B, d₁ ≠ d₂ := by
    by_contra hNo; push Not at hNo
    by_cases hNe : ∃ d₁, d₁ ∈ B
    · obtain ⟨d₁, hd₁⟩ := hNe
      exact hBUnc (isCountableIn_of_subset hBM
        (TransitiveModel.singleton_mem (TransitiveModel.trans hBM hd₁))
        (fun d hd => ZFSet.mem_singleton.mpr (hNo d hd d₁ hd₁))
        (isCountableIn_singleton (TransitiveModel.trans hBM hd₁)))
    · push Not at hNe
      exact hBUnc (isCountableIn_of_subset hBM (TransitiveModel.empty_mem M)
        (fun d hd => (hNe d hd).elim) isCountableIn_empty)
  obtain ⟨d₁, hd₁B, d₂, hd₂B, hdNe⟩ := hTwo
  have hrEq : r = d₁ ∩ d₂ := (hDelta d₁ hd₁B d₂ hd₂B hdNe).symm
  have hd₁Sub : d₁ ⊆ α := by
    obtain ⟨p, hpA, rfl⟩ := (hMemD d₁).mp (hBSubD hd₁B)
    exact ((mem_fsDomain_iff_dom_subset hαM hω2M hαSub).mp (hAnti.1 hpA)).2
  have hrSub : r ⊆ α := fun γ hγ => hd₁Sub (ZFSet.mem_inter.mp (hrEq ▸ hγ)).1
  have hrFin : IsFiniteIn M r := isFiniteIn_of_subset hrM (TransitiveModel.trans hBM hd₁B)
    (fun γ hγ => (ZFSet.mem_inter.mp (hrEq ▸ hγ)).1) (hDFin d₁ (hBSubD hd₁B))
  obtain ⟨β, hβα, hrSubβ⟩ := exists_bound_finite_subset_limit hαOrd hαNe hαLim hrSub hrFin
  have hβ2 : β ∈ aleph2In M := hαSub hβα
  have hβM : β ∈ M := TransitiveModel.trans hω2M hβ2
  have hβSubα : β ⊆ α := fun γ hγ => hαOrd.isTransitive _ hβα hγ
  let Pβ := fsIterPoset M book hBookM hBookFunc β (ZFSet.mem_insert_of_mem _ hβ2)
  obtain ⟨γ, hγM, hγOrd, e, heM, heFunc, heSurj⟩ := TransitiveModel.choice hAM
  let ch := ZFSet.sep (fun pr => ∃ d ∈ B, ∃ p ∈ A, pr = ZFSet.pair d p ∧
      ∃ ξ ∈ γ, ZFSet.pair ξ p ∈ e ∧
        ((∀ δ ∈ dom p, δ ∈ d) ∧ ∀ δ ∈ d, δ ∈ dom p) ∧
        ∀ η ∈ ξ, ∀ p' ∈ A, ZFSet.pair η p' ∈ e →
          ¬ ((∀ δ ∈ dom p', δ ∈ d) ∧ ∀ δ ∈ d, δ ∈ dom p')) (ZFSet.prod B A)
  have hChM : ch ∈ M := by
    have hDomEq (pIdx dIdx : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        (∀ δ ∈ dom (ρ pIdx), δ ∈ ρ dIdx) ∧ ∀ δ ∈ ρ dIdx, δ ∈ dom (ρ pIdx)) :=
      (PureDelta0.ball_dom pIdx (PureDelta0.mem 0 (dIdx + 1))).and
        (PureDelta0.ball dIdx (PureDelta0.mem_dom 0 (pIdx + 1)))
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ d ∈ ρ 1, ∃ p ∈ ρ 2, ρ 0 = ZFSet.pair d p ∧
          ∃ ξ ∈ ρ 3, ZFSet.pair ξ p ∈ ρ 4 ∧
            ((∀ δ ∈ dom p, δ ∈ d) ∧ ∀ δ ∈ d, δ ∈ dom p) ∧
            ∀ η ∈ ξ, ∀ p' ∈ ρ 2, ZFSet.pair η p' ∈ ρ 4 →
              ¬ ((∀ δ ∈ dom p', δ ∈ d) ∧ ∀ δ ∈ d, δ ∈ dom p')) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex 5 ((PureDelta0.pair_mem 0 1 7).and ((hDomEq 1 2).and
          (PureDelta0.ball 0 (PureDelta0.ball 6 ((PureDelta0.pair_mem 1 0 9).imp
            (hDomEq 0 4).not))))))))
    have hD1 := hRaw.toDefinable1 (M := M) [B, A, γ, e] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem hBM hAM)
  have hChFunc : ZFSet.IsFunc B A ch := by
    refine ⟨ZFSet.sep_subset, fun d hdB => ?_⟩
    let S : Set Ordinal.{u} :=
      { o | ∃ ξ ∈ γ, o = ξ.rank ∧ ∃ p ∈ A, ZFSet.pair ξ p ∈ e ∧ dom p = d }
    have hSne : S.Nonempty := by
      obtain ⟨p, hpA, hpDom⟩ := (hMemD d).mp (hBSubD hdB)
      obtain ⟨ξ, hξγ, hξp⟩ := heSurj p hpA
      exact ⟨ξ.rank, ξ, hξγ, rfl, p, hpA, hξp, hpDom.symm⟩
    obtain ⟨ξ₀, hξ₀γ, hξ₀r, p₀, hp₀A, hξ₀p₀, hp₀Dom⟩ :=
      WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S hSne
    have hMin : ∀ η ∈ ξ₀, ∀ p' ∈ A, ZFSet.pair η p' ∈ e →
        ¬ ((∀ δ ∈ dom p', δ ∈ d) ∧ ∀ δ ∈ d, δ ∈ dom p') := by
      intro η hη p' hp'A hηp' ⟨h1, h2⟩
      have hEq : dom p' = d := ZFSet.ext fun δ => ⟨fun h => h1 δ h, fun h => h2 δ h⟩
      exact WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) S
        (show η.rank ∈ S from ⟨η, hγOrd.isTransitive _ hξ₀γ hη, rfl, p', hp'A, hηp', hEq⟩)
        (hξ₀r ▸ ZFSet.rank_lt_of_mem hη)
    refine ⟨p₀, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hdB, hp₀A⟩,
      d, hdB, p₀, hp₀A, rfl, ξ₀, hξ₀γ, hξ₀p₀,
      ⟨fun _ h => hp₀Dom ▸ h, fun _ h => hp₀Dom.symm ▸ h⟩, hMin⟩, fun p' hp' => ?_⟩
    obtain ⟨_, _, _, _, hp'A, hpq, ξ', hξ'γ, hξ'p', ⟨h1', h2'⟩, hMin'⟩ := ZFSet.mem_sep.mp hp'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq
    rcases ZFSet.IsOrdinal.mem_trichotomous (hγOrd.mem hξ'γ) (hγOrd.mem hξ₀γ) with hlt | rfl | hgt
    · exact (hMin ξ' hlt p' hp'A hξ'p' ⟨h1', h2'⟩).elim
    · exact (isFunction_of_isFunc heFunc).2 ξ' p' p₀ hξ'p' hξ₀p₀
    · exact (hMin' ξ₀ hgt p₀ hp₀A hξ₀p₀ ⟨fun _ h => hp₀Dom ▸ h, fun _ h => hp₀Dom.symm ▸ h⟩).elim
  let proj := ZFSet.sep (fun pr => ∃ d ∈ B, ∃ q ∈ Pβ.P, pr = ZFSet.pair d q ∧
      ∃ p ∈ A, ZFSet.pair d p ∈ ch ∧
        (∀ z ∈ q, z ∈ p ∧ ∃ δ ∈ β, ∃ η ∈ aleph1In M, z = ZFSet.pair δ η) ∧
        (∀ z ∈ p, (∃ δ ∈ β, ∃ η ∈ aleph1In M, z = ZFSet.pair δ η) → z ∈ q))
    (ZFSet.prod B Pβ.P)
  have hProjM : proj ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ d ∈ ρ 1, ∃ q ∈ ρ 2, ρ 0 = ZFSet.pair d q ∧
          ∃ p ∈ ρ 3, ZFSet.pair d p ∈ ρ 4 ∧
            (∀ z ∈ q, z ∈ p ∧ ∃ δ ∈ ρ 5, ∃ η ∈ ρ 6, z = ZFSet.pair δ η) ∧
            (∀ z ∈ p, (∃ δ ∈ ρ 5, ∃ η ∈ ρ 6, z = ZFSet.pair δ η) → z ∈ q)) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex 5 ((PureDelta0.pair_mem 2 0 7).and
          ((PureDelta0.ball 1 ((PureDelta0.mem 0 1).and
            (PureDelta0.bex 9 (PureDelta0.bex 11 (PureDelta0.isPair 1 0 2))))).and
           (PureDelta0.ball 0 ((PureDelta0.bex 9 (PureDelta0.bex 11
             (PureDelta0.isPair 1 0 2))).imp (PureDelta0.mem 0 2))))))))
    have hD1 := hRaw.toDefinable1 (M := M) [B, Pβ.P, A, ch, β, aleph1In M] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl | rfl <;>
        first | assumption | exact Pβ.P_mem | exact aleph1In_mem)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem hBM Pβ.P_mem)
  have hChDom : ∀ d ∈ B, apply ch d ∈ A ∧ dom (apply ch d) = d := by
    intro d hdB
    have hdp := pair_apply_mem (isFunction_of_isFunc hChFunc)
      ((dom_eq_of_isFunc hChFunc).symm ▸ hdB)
    obtain ⟨_, _, _, _, hpA, hpq, _, _, _, ⟨h1, h2⟩, _⟩ := ZFSet.mem_sep.mp hdp
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq
    exact ⟨hpA, ZFSet.ext fun δ => ⟨fun h => h1 δ h, fun h => h2 δ h⟩⟩
  have hNoComp : ∀ d₁ ∈ B, ∀ d₂ ∈ B, d₁ ≠ d₂ →
      ¬ Pβ.Compat (restrict (apply ch d₁) β) (restrict (apply ch d₂) β) := by
    intro d₁ hd₁ d₂ hd₂ hne ⟨u, huP, hu₁, hu₂⟩
    obtain ⟨hp₁A, hp₁Dom⟩ := hChDom d₁ hd₁
    obtain ⟨hp₂A, hp₂Dom⟩ := hChDom d₂ hd₂
    obtain ⟨hwDom, hw₁, hw₂⟩ := fsIter_limit_amalgamate hα hβα (hAnti.1 hp₁A) (hAnti.1 hp₂A)
      (fun δ h1 h2 => hrSubβ (hDelta d₁ hd₁ d₂ hd₂ hne ▸
        ZFSet.mem_inter.mpr ⟨hp₁Dom ▸ h1, hp₂Dom ▸ h2⟩)) huP hu₁ hu₂
    have hpNe : apply ch d₁ ≠ apply ch d₂ := fun hEq => hne (by rw [← hp₁Dom, ← hp₂Dom, hEq])
    exact hAnti.2 _ hp₁A _ hp₂A hpNe ⟨_, hwDom, hw₁, hw₂⟩
  have hProjPair : ∀ d q, ZFSet.pair d q ∈ proj ↔ d ∈ B ∧ q = restrict (apply ch d) β := by
    intro d q; simp only [proj, ZFSet.mem_sep, ZFSet.pair_mem_prod]
    constructor
    · rintro ⟨_, d', hd'B, q', _, hpq, p, hpA, hdp, h1, h2⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq
      have hpEq : p = apply ch d := (apply_eq_of_mem (isFunction_of_isFunc hChFunc) hdp).symm
      subst hpEq
      refine ⟨hd'B, ZFSet.ext fun z => ?_⟩
      constructor
      · intro hz; obtain ⟨hzp, δ, hδβ, η, _, rfl⟩ := h1 z hz
        exact mem_restrict.mpr ⟨hzp, δ, hδβ, η, rfl⟩
      · intro hz; obtain ⟨hzp, δ, hδβ, η, rfl⟩ := mem_restrict.mp hz
        exact h2 _ hzp ⟨δ, hδβ, η,
          (ZFSet.pair_mem_prod.mp (((mem_fsDomain hαM).mp (hAnti.1 hpA)).2.1 hzp)).2, rfl⟩
    · rintro ⟨hdB, rfl⟩
      have hdp := pair_apply_mem (isFunction_of_isFunc hChFunc)
        ((dom_eq_of_isFunc hChFunc).symm ▸ hdB)
      have hpA := (hChDom d hdB).1
      have hqP := restrict_mem_fsDomain hαM hβM hβSubα (hAnti.1 hpA)
      exact ⟨⟨hdB, hqP⟩, d, hdB, _, hqP, rfl, apply ch d, hpA, hdp,
        fun z hz => by
          obtain ⟨hzp, δ, hδβ, η, rfl⟩ := mem_restrict.mp hz
          exact ⟨hzp, δ, hδβ, η,
            (ZFSet.pair_mem_prod.mp (((mem_fsDomain hαM).mp (hAnti.1 hpA)).2.1 hzp)).2, rfl⟩,
        fun z hzp ⟨δ, hδβ, η, _, hzeq⟩ => mem_restrict.mpr ⟨hzp, δ, hδβ, η, hzeq⟩⟩
  let R := ran proj
  have hRM : R ∈ M := ran_mem hProjM
  have hProjInj : HasInjectionIn M B R := by
    refine ⟨proj, hProjM, ⟨⟨fun pr hpr => by
      obtain ⟨d, _, q, _, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.sep_subset hpr)
      exact ZFSet.pair_mem_prod.mpr ⟨((hProjPair d q).mp hpr).1, mem_ran.mpr ⟨d, hpr⟩⟩,
      fun d hdB => ⟨restrict (apply ch d) β, (hProjPair d _).mpr ⟨hdB, rfl⟩,
        fun q' hq' => ((hProjPair d q').mp hq').2⟩⟩, fun d₁ _ d₂ _ q _ h1 h2 => ?_⟩⟩
    obtain ⟨hd₁, rfl⟩ := (hProjPair d₁ q).mp h1
    obtain ⟨hd₂, hEq⟩ := (hProjPair d₂ _).mp h2
    by_contra hne
    have hqP := restrict_mem_fsDomain hαM hβM hβSubα (hAnti.1 (hChDom d₁ hd₁).1)
    exact hNoComp d₁ hd₁ d₂ hd₂ hne ⟨_, hqP, Pβ.le_refl _ hqP, hEq ▸ Pβ.le_refl _ hqP⟩
  have hRAnti : Pβ.IsAntichain R := by
    refine ⟨fun q hq => by
      obtain ⟨d, hdq⟩ := mem_ran.mp hq
      exact (ZFSet.pair_mem_prod.mp (ZFSet.sep_subset hdq)).2,
      fun q₁ hq₁ q₂ hq₂ hne => ?_⟩
    obtain ⟨d₁, h1⟩ := mem_ran.mp hq₁; obtain ⟨d₂, h2⟩ := mem_ran.mp hq₂
    obtain ⟨hd₁, rfl⟩ := (hProjPair d₁ q₁).mp h1
    obtain ⟨hd₂, rfl⟩ := (hProjPair d₂ q₂).mp h2
    exact hNoComp d₁ hd₁ d₂ hd₂ (fun hEq => hne (hEq ▸ rfl))
  exact hBUnc (isCountableIn_of_hasInjectionIn hBM hRM hProjInj (hIH β hβα R hRM hRAnti))

/-- Limit step of CCC preservation (via `delta_system_lemma`). -/
private theorem fsIter_hasCCC_limit {book α : ZFSet.{u}}
    (hBookM : book ∈ M) (hBookFunc : ZFSet.IsFunc (aleph2In M) (fsNicePreorders M) book)
    (hα : α ∈ insert (aleph2In M) (aleph2In M)) (hαNe : α ≠ ∅)
    (hαLim : ∀ β ∈ α, insert β β ∈ α)
    (hIH : ∀ β (hβα : β ∈ α), HasCCC M (fsIterPoset M book hBookM hBookFunc β
      (ZFSet.mem_insert_of_mem _ (by
        rcases ZFSet.mem_insert_iff.mp hα with rfl | h
        · exact hβα
        · exact isOrdinal_aleph2In.isTransitive _ h hβα)))) :
    HasCCC M (fsIterPoset M book hBookM hBookFunc α hα) := by
  have hω2M : aleph2In M ∈ M := aleph2In_mem
  have hω2Ord : ZFSet.IsOrdinal (aleph2In M) := isOrdinal_aleph2In
  have hαM : α ∈ M := by
    rcases ZFSet.mem_insert_iff.mp hα with rfl | h
    · exact hω2M
    · exact TransitiveModel.trans hω2M h
  have hαSub : α ⊆ aleph2In M := by
    rcases ZFSet.mem_insert_iff.mp hα with rfl | h
    · exact fun _ h => h
    · exact fun γ hγ => hω2Ord.isTransitive _ h hγ
  intro A hAM hAnti
  by_contra hUnc
  let D := ZFSet.sep (fun d => ∃ p ∈ A, (∀ γ ∈ d, γ ∈ dom p) ∧ ∀ γ ∈ dom p, γ ∈ d)
    (TransitiveModel.powersetIn M α)
  have hDM : D ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ p ∈ ρ 1, (∀ γ ∈ ρ 0, γ ∈ dom p) ∧ ∀ γ ∈ dom p, γ ∈ ρ 0) :=
      PureDelta0.bex 1 ((PureDelta0.ball 1 (PureDelta0.mem_dom 0 1)).and
        (PureDelta0.ball_dom 0 (PureDelta0.mem 0 2)))
    have hD1 := hRaw.toDefinable1 (M := M) [A]
      (fun z hz => by simp only [List.mem_singleton] at hz; exact hz ▸ hAM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero])
      (TransitiveModel.powersetIn_mem hαM)
  have hMemD : ∀ d, d ∈ D ↔ ∃ p ∈ A, d = dom p := by
    intro d; simp only [D, ZFSet.mem_sep, TransitiveModel.mem_powersetIn hαM]
    constructor
    · rintro ⟨_, p, hpA, h1, h2⟩
      exact ⟨p, hpA, ZFSet.ext fun γ => ⟨fun h => h1 γ h, fun h => h2 γ h⟩⟩
    · rintro ⟨p, hpA, rfl⟩
      have hpP := hAnti.1 hpA
      exact ⟨⟨dom_mem (TransitiveModel.trans hAM hpA),
        ((mem_fsDomain_iff_dom_subset hαM hω2M hαSub).mp hpP).2⟩,
        p, hpA, fun _ h => h, fun _ h => h⟩
  by_cases hDCnt : IsCountableIn M D
  · exact fsIter_hasCCC_limit_cntDom hBookM hBookFunc hα hαNe hαLim hIH hAM hUnc hAnti hDM hMemD
      hDCnt
  · exact fsIter_hasCCC_limit_delta hBookM hBookFunc hα hαNe hαLim hIH hAM hAnti hDM hMemD hDCnt

/-- **Solovay–Tennenbaum CCC Preservation Theorem:** Every stage `α ≤ ω₂^M` of the finite-support
ccc iteration `fsIterPoset` has the countable chain condition in `M`. -/
theorem fsIter_hasCCC (M : CTM.{u}) {book : ZFSet.{u}} (hBookM : book ∈ M.carrier)
    (hBookFunc : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book) :
    ∀ (α : ZFSet.{u}) (hα : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier)),
      HasCCC M.carrier (fsIterPoset M.carrier book hBookM hBookFunc α hα) := by
  intro α hα
  refine ZFSet.mem_wf.induction
    (C := fun γ => ∀ hγ : γ ∈ insert (aleph2In M.carrier) (aleph2In M.carrier),
      HasCCC M.carrier (fsIterPoset M.carrier book hBookM hBookFunc γ hγ))
    α (fun γ ih hγ => ?_) hα
  have hω2Ord := isOrdinal_aleph2In (M := M.carrier)
  have hγOrd : ZFSet.IsOrdinal γ := by
    rcases ZFSet.mem_insert_iff.mp hγ with rfl | h
    · exact hω2Ord
    · exact hω2Ord.mem h
  by_cases hZero : γ = ∅
  · subst hZero; exact fsIter_hasCCC_zero hBookM hBookFunc
  · by_cases hLim : ∀ β ∈ γ, insert β β ∈ γ
    · exact fsIter_hasCCC_limit hBookM hBookFunc hγ hZero hLim fun β hβ => ih β hβ _
    · push Not at hLim
      obtain ⟨β, hβγ, hInsNot⟩ := hLim
      have hγEq : γ = insert β β := by
        have hβOrd : ZFSet.IsOrdinal β := hγOrd.mem hβγ
        have hInsOrd : ZFSet.IsOrdinal (insert β β) :=
          ZFSet.isOrdinal_iff_forall_mem_isOrdinal.mpr
            ⟨fun x hx y hy => by
              rcases ZFSet.mem_insert_iff.mp hx with rfl | h
              · exact ZFSet.mem_insert_of_mem _ hy
              · exact ZFSet.mem_insert_of_mem _ (hβOrd.isTransitive _ h hy),
             fun x hx => by
              rcases ZFSet.mem_insert_iff.mp hx with rfl | h
              · exact hβOrd
              · exact hβOrd.mem h⟩
        rcases ZFSet.IsOrdinal.mem_trichotomous hInsOrd hγOrd with hlt | heq | hgt
        · exact (hInsNot hlt).elim
        · exact heq.symm
        · rcases ZFSet.mem_insert_iff.mp hgt with hEq | hLt
          · exact (ZFSet.mem_irrefl β (hEq ▸ hβγ)).elim
          · exact (ZFSet.mem_irrefl γ (hγOrd.isTransitive _ hβγ hLt)).elim
      have hβ2 : β ∈ aleph2In M.carrier := by
        rcases ZFSet.mem_insert_iff.mp hγ with rfl | h
        · exact hβγ
        · exact hω2Ord.isTransitive _ h hβγ
      subst hγEq
      exact fsIter_hasCCC_succ M hBookM hBookFunc hβ2 hγ
        (ih β (ZFSet.mem_insert _ _) (ZFSet.mem_insert_of_mem _ hβ2))

end Forcing

end TopologyByExample
