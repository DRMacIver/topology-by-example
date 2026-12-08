/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Iteration.CountableSupport
public import TopologyByExample.Forcing.Proper.Laver
public import TopologyByExample.Forcing.Examples.CohenCardinals
public import TopologyByExample.Forcing.Examples.CountablyClosedAndCardinals
public import TopologyByExample.Forcing.Constructible.Axioms

/-!
# Model 11: The Laver Model (Pure `Con(ZFC)`)

This file builds **Model 11 (the Laver model)** as a length-`ω₂^L` countable-support iteration of
Laver forcing over a countable transitive model `M_L ⊨ ZFC + V = L` (pure `Con(ZFC)`), using the
general countable-support iteration framework in `CountableSupportIteration.lean` and the properness
of Laver forcing in `LaverProper.lean`.

## Main definitions

- `laverRealName M`: canonical `laverPoset M`-name for the generic Laver real `ω → ω`.
- `laverNiceB M P le`: nice antichain `P`-names for subsets of `ω^{<ω}`.
- `laverIterSpec M`: countable-support iteration specification of length `ω₂^M` with Laver forcing
  at every stage.
- `laverIterPoset M`: the length-`ω₂^M` countable-support Laver iteration poset.

## Main theorems

- `laverReal_dominates_ground`: a single Laver real eventually dominates every ground-model
  function `f ∈ ω^ω`.
- `laverIterPoset_isProper`: `laverIterPoset M` is proper (by Shelah's preservation theorem).
- `laverIterPoset_hasAleph2CC`: under `CH`, `laverIterPoset M` has the `ℵ₂`-chain condition
  (by Shelah's `ℵ₂`-p.i.c. theorem).
- `exists_ctm_model11_laver`: existence of a countable transitive model `M₁₁` of ZFC satisfying
  `𝔠 = ℵ₂`, `2^{ℵ₁} = 𝔠`, `¬ CH`, `¬ (𝔟 = ℵ₁)` (hence `𝔟 = 𝔠 = ℵ₂`), and `¬ (2^𝔠 ≥ ℵ_ω)`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.Forcing

universe u

/-! ## Section 1: Single-Step Laver Real and Ground-Model Domination -/

section SingleStepLaverReal

/-- `PureDelta0` predicate for `r = restrict t m` (indices `tIdx, mIdx, rIdx`). -/
private theorem lm_pureDelta0_isRestrict (tIdx mIdx rIdx : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ρ rIdx = restrict (ρ tIdx) (ρ mIdx)) := by
  have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      (∀ pr ∈ ρ rIdx, pr ∈ ρ tIdx ∧ ∃ a b, pr = ZFSet.pair a b ∧ a ∈ ρ mIdx) ∧
      (∀ pr ∈ ρ tIdx, ∀ a b, pr = ZFSet.pair a b → a ∈ ρ mIdx → pr ∈ ρ rIdx)) :=
    (PureDelta0.ball rIdx ((PureDelta0.mem 0 (tIdx + 1)).and
      (PureDelta0.bex_pair 0 (PureDelta0.mem 1 (mIdx + 3))))).and
    (PureDelta0.ball tIdx (PureDelta0.ball_pair 0
      ((PureDelta0.mem 1 (mIdx + 3)).imp (PureDelta0.mem 2 (rIdx + 3)))))
  refine h.of_iff fun ρ => ⟨fun ⟨h1, h2⟩ => ZFSet.ext fun pr => ?_, fun heq => heq ▸ ⟨?_, ?_⟩⟩
  · rw [mem_restrict]
    exact ⟨fun hpr => let ⟨hprt, a, b, hEq, ham⟩ := h1 pr hpr; ⟨hprt, a, ham, b, hEq⟩,
      fun ⟨hprt, a, ham, b, hEq⟩ => h2 pr hprt a b hEq ham⟩
  · intro pr hpr; obtain ⟨hprt, a, ham, b, hEq⟩ := mem_restrict.mp hpr; exact ⟨hprt, a, b, hEq, ham⟩
  · intro pr hprt a b hEq ham; exact mem_restrict.mpr ⟨hprt, a, ham, b, hEq⟩

/-- `PureDelta0` predicate for `u = snoc t k` when `dom t ∈ ρ wIdx`. -/
private theorem lm_pureDelta0_isSnoc (wIdx tIdx kIdx uIdx : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ d ∈ ρ wIdx, (∀ a ∈ d, a ∈ dom (ρ tIdx)) ∧ (∀ a ∈ dom (ρ tIdx), a ∈ d) ∧
        (∀ x ∈ ρ uIdx, x = ZFSet.pair d (ρ kIdx) ∨ x ∈ ρ tIdx) ∧
        ZFSet.pair d (ρ kIdx) ∈ ρ uIdx ∧ ρ tIdx ⊆ ρ uIdx) :=
  PureDelta0.bex wIdx
    ((PureDelta0.ball 0 (PureDelta0.mem_dom 0 (tIdx + 2))).and
      ((PureDelta0.ball_dom (tIdx + 1) (PureDelta0.mem 0 1)).and
        ((PureDelta0.ball (uIdx + 1)
            ((PureDelta0.isPair 1 (kIdx + 2) 0).or (PureDelta0.mem 0 (tIdx + 2)))).and
          ((PureDelta0.pair_mem 0 (kIdx + 1) (uIdx + 1)).and
            (PureDelta0.subset (tIdx + 1) (uIdx + 1))))))

private theorem lm_isSnoc_iff {t k u : ZFSet.{u}} (ht : t ∈ finSeqs ZFSet.omega.{u}) :
    (∃ d ∈ ZFSet.omega.{u}, (∀ a ∈ d, a ∈ dom t) ∧ (∀ a ∈ dom t, a ∈ d) ∧
      (∀ x ∈ u, x = ZFSet.pair d k ∨ x ∈ t) ∧ ZFSet.pair d k ∈ u ∧ t ⊆ u) ↔
    u = snoc t k := by
  constructor
  · rintro ⟨d, _, hd1, hd2, hu1, hu2, hu3⟩
    have hd : d = dom t := ZFSet.ext fun a => ⟨hd1 a, hd2 a⟩
    subst hd; ext x; rw [mem_snoc]
    exact ⟨hu1 x, fun h => h.elim (fun heq => heq ▸ hu2) (fun hxt => hu3 hxt)⟩
  · rintro rfl
    exact ⟨dom t, finSeqs_dom_mem_omega ht, fun _ h => h, fun _ h => h,
      fun _ hx => mem_snoc.mp hx, mem_snoc.mpr (Or.inl rfl), subset_snoc t k⟩

/-- `PureDelta0` predicate for `IsLaverStem (ρ tIdx) (ρ sIdx)` (when `ρ tIdx ⊆ finSeqs ω`,
`ρ wIdx = ω`). -/
private theorem lm_pureDelta0_isLaverStem (wIdx tIdx sIdx : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ρ sIdx ∈ ρ tIdx ∧
      (∀ t ∈ ρ tIdx, t ⊆ ρ sIdx ∨ ρ sIdx ⊆ t) ∧
      (∀ t ∈ ρ tIdx, ρ sIdx ⊆ t → ∀ N ∈ ρ wIdx, ∃ k ∈ ρ wIdx, N ∈ k ∧
        ∃ u ∈ ρ tIdx, ∃ d ∈ ρ wIdx, (∀ a ∈ d, a ∈ dom t) ∧ (∀ a ∈ dom t, a ∈ d) ∧
          (∀ x ∈ u, x = ZFSet.pair d k ∨ x ∈ t) ∧ ZFSet.pair d k ∈ u ∧ t ⊆ u)) :=
  (PureDelta0.mem sIdx tIdx).and
    ((PureDelta0.ball tIdx
        ((PureDelta0.subset 0 (sIdx + 1)).or (PureDelta0.subset (sIdx + 1) 0))).and
      (PureDelta0.ball tIdx ((PureDelta0.subset (sIdx + 1) 0).imp
        (PureDelta0.ball (wIdx + 1) (PureDelta0.bex (wIdx + 2) ((PureDelta0.mem 1 0).and
          (PureDelta0.bex (tIdx + 3) (lm_pureDelta0_isSnoc (wIdx + 4) 3 1 0))))))))

private theorem lm_isLaverStem_iff {T s : ZFSet.{u}} (hSub : T ⊆ finSeqs ZFSet.omega.{u}) :
    (s ∈ T ∧ (∀ t ∈ T, t ⊆ s ∨ s ⊆ t) ∧
      (∀ t ∈ T, s ⊆ t → ∀ N ∈ ZFSet.omega.{u}, ∃ k ∈ ZFSet.omega.{u}, N ∈ k ∧
        ∃ u ∈ T, ∃ d ∈ ZFSet.omega.{u}, (∀ a ∈ d, a ∈ dom t) ∧ (∀ a ∈ dom t, a ∈ d) ∧
          (∀ x ∈ u, x = ZFSet.pair d k ∨ x ∈ t) ∧ ZFSet.pair d k ∈ u ∧ t ⊆ u)) ↔
    IsLaverStem T s := by
  unfold IsLaverStem
  refine and_congr_right fun _ => and_congr_right fun _ =>
    forall_congr' fun t => imp_congr_right fun htT => imp_congr_right fun _ =>
    forall_congr' fun N => imp_congr_right fun _ => exists_congr fun k =>
    and_congr_right fun _ => and_congr_right fun _ =>
    ⟨fun ⟨u, huT, hsn⟩ => (lm_isSnoc_iff (hSub htT)).mp hsn ▸ huT,
      fun hsnT => ⟨snoc t k, hsnT, (lm_isSnoc_iff (hSub htT)).mpr rfl⟩⟩

/-- Helper: `opairName one (check one n) (check one k)` mapped over `ω × ω` inside `M`. -/
theorem exists_omegaOpairNameMap {M : Set ZFSet.{u}} [TransitiveModel M]
    {one : ZFSet.{u}} (hone : one ∈ M) :
    ∃ Φ ∈ M, ZFSet.IsFunc (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}) (ran Φ) Φ ∧
      ∀ n ∈ ZFSet.omega.{u}, ∀ k ∈ ZFSet.omega.{u},
        ZFSet.pair (ZFSet.pair n k) (opairName one (check one n) (check one k)) ∈ Φ := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hWW : ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u} ∈ M := TransitiveModel.prod_mem hW hW
  have hCk := definable2_check (M := M) hone
  have hUpairDef : DefinablePred M (fun ρ => ρ 0 = upairName one (ρ 1) (ρ 2)) := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        (∀ z ∈ ρ 0, z = ZFSet.pair (ρ 1) (ρ 3) ∨ z = ZFSet.pair (ρ 2) (ρ 3)) ∧
        ZFSet.pair (ρ 1) (ρ 3) ∈ ρ 0 ∧ ZFSet.pair (ρ 2) (ρ 3) ∈ ρ 0) :=
      (PureDelta0.ball 0 ((PureDelta0.isPair 2 4 0).or (PureDelta0.isPair 3 4 0))).and
        ((PureDelta0.pair_mem 1 3 0).and (PureDelta0.pair_mem 2 3 0))
    refine ((hRaw.toDefinablePred.reindex (fun | 0 => 1 | 1 => 2 | 2 => 3 | _ => 0)).spec hone
      |>.of_iff fun ρ _ => ?_)
    simp only [Function.comp_apply, envCons_zero, envCons_succ]
    refine ⟨fun ⟨h1, h2, h3⟩ => ZFSet.ext fun z => ?_, fun hEq => hEq ▸ ⟨?_, ?_, ?_⟩⟩
    · rw [upairName, ZFSet.mem_pair]
      exact ⟨h1 z, fun h => h.elim (· ▸ h2) (· ▸ h3)⟩
    · intro z hz; exact ZFSet.mem_pair.mp hz
    · exact ZFSet.mem_pair.mpr (Or.inl rfl)
    · exact ZFSet.mem_pair.mpr (Or.inr rfl)
  -- Under `ex` (`u₁ = env 1`, `u₂ = env 0`): `env 2 = ρ 0, env 3 = ρ 1, env 4 = ρ 2`.
  have hOpairDef : DefinablePred M (fun ρ => ρ 0 = opairName one (ρ 1) (ρ 2)) :=
    (DefinablePred.ex (DefinablePred.ex
      ((hUpairDef.reindex (fun | 0 => 1 | 1 => 3 | _ => 3)).and
        ((hUpairDef.reindex (fun | 0 => 0 | 1 => 3 | _ => 4)).and
          (hUpairDef.reindex (fun | 0 => 2 | 1 => 1 | _ => 0)))))).of_iff fun ρ hρ => by
      simp only [Function.comp_apply, envCons_zero, envCons_succ]
      exact ⟨fun ⟨u₁, _, u₂, _, h1, h2, h3⟩ => h3.trans (by rw [h1, h2]; rfl),
        fun hEq => ⟨upairName one (ρ 1) (ρ 1), TransitiveModel.upair_mem
            (TransitiveModel.pair_mem (hρ 1) hone) (TransitiveModel.pair_mem (hρ 1) hone),
          upairName one (ρ 1) (ρ 2), TransitiveModel.upair_mem
            (TransitiveModel.pair_mem (hρ 1) hone) (TransitiveModel.pair_mem (hρ 2) hone),
          rfl, rfl, hEq⟩⟩
  let P (pr y : ZFSet.{u}) : Prop :=
    ∃ n ∈ ZFSet.omega.{u}, ∃ k ∈ ZFSet.omega.{u}, pr = ZFSet.pair n k ∧
      y = opairName one (check one n) (check one k)
  -- Under `bex n`, `bex k`, `ex c1`, `ex c2`: `0=c2, 1=c1, 2=k, 3=n, 4=pr, 5=y`.
  have hPDef : Definable2 M P :=
    (DefinablePred.bex_const hTrans hW (DefinablePred.bex_const hTrans hW
      ((Delta0Pred.isPair hTrans hNe 1 0 2).toDefinable.and
        (DefinablePred.ex (DefinablePred.ex
          ((hCk.reindex (fun | 0 => 3 | _ => 1)).and
            ((hCk.reindex (fun | 0 => 2 | _ => 0)).and
              (hOpairDef.reindex (fun | 0 => 5 | 1 => 1 | _ => 0))))))))).of_iff fun ρ _ => by
      simp only [P, Function.comp_apply, envCons_zero, envCons_succ]
      refine exists_congr fun n => and_congr_right fun hn => exists_congr fun k =>
        and_congr_right fun hk => and_congr_right fun _ =>
        ⟨fun ⟨c1, _, c2, _, h1, h2, h3⟩ => h3.trans (by rw [h1, h2]),
          fun hEq => ⟨check one n, check_mem hone (hTrans hW hn),
            check one k, check_mem hone (hTrans hW hk), rfl, rfl, hEq⟩⟩
  obtain ⟨S, hSM, hSMem⟩ := TransitiveModel.replacement_of_definable hPDef hWW fun pr hpr => by
    obtain ⟨n, hn, k, hk, rfl⟩ := ZFSet.mem_prod.mp hpr
    exact ⟨opairName one (check one n) (check one k),
      ⟨opairName_mem hone (check_mem hone (hTrans hW hn)) (check_mem hone (hTrans hW hk)),
        n, hn, k, hk, rfl, rfl⟩,
      fun y' ⟨_, n', _, k', _, hEq, hy'⟩ => by
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq; exact hy'⟩
  let Φ := ZFSet.sep (fun z => ∃ pr ∈ ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u},
    ∃ y ∈ S, z = ZFSet.pair pr y ∧ P pr y)
    (ZFSet.prod (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}) S)
  have hΦM : Φ ∈ M := TransitiveModel.sep_mem_of_definable
    ((DefinablePred.bex_const hTrans hWW (DefinablePred.bex_const hTrans hSM
      ((Delta0Pred.isPair hTrans hNe 1 0 2).toDefinable.and
        (hPDef.reindex (fun | 0 => 1 | _ => 0))))).of_iff fun _ _ => by
      simp only [Function.comp_apply, envCons_zero, envCons_succ])
    (TransitiveModel.prod_mem hWW hSM)
  have hΦFunc : ZFSet.IsFunc (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}) (ran Φ) Φ := by
    refine ⟨fun z hz => by
        obtain ⟨hPr, pr, hpr, y, _, rfl, _⟩ := ZFSet.mem_sep.mp hz
        exact ZFSet.pair_mem_prod.mpr ⟨hpr, mem_ran.mpr ⟨pr, hz⟩⟩,
      fun pr hpr => ?_⟩
    obtain ⟨n, hn, k, hk, rfl⟩ := ZFSet.mem_prod.mp hpr
    let y := opairName one (check one n) (check one k)
    have hyM : y ∈ M :=
      opairName_mem hone (check_mem hone (hTrans hW hn)) (check_mem hone (hTrans hW hk))
    have hyS : y ∈ S := (hSMem y).mpr ⟨hyM, ZFSet.pair n k, hpr, n, hn, k, hk, rfl, rfl⟩
    refine ⟨y, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hpr, hyS⟩,
      ZFSet.pair n k, hpr, y, hyS, rfl, n, hn, k, hk, rfl, rfl⟩, fun y' hy' => ?_⟩
    obtain ⟨_, _, _, _, _, hEq, n', _, k', _, hEq', hy'Eq⟩ := ZFSet.mem_sep.mp hy'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq'; exact hy'Eq
  refine ⟨Φ, hΦM, hΦFunc, fun n hn k hk => ?_⟩
  have hpr : ZFSet.pair n k ∈ ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u} :=
    ZFSet.pair_mem_prod.mpr ⟨hn, hk⟩
  have hyM : opairName one (check one n) (check one k) ∈ M :=
    opairName_mem hone (check_mem hone (hTrans hW hn)) (check_mem hone (hTrans hW hk))
  have hyS : opairName one (check one n) (check one k) ∈ S :=
    (hSMem _).mpr ⟨hyM, ZFSet.pair n k, hpr, n, hn, k, hk, rfl, rfl⟩
  exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hpr, hyS⟩, ZFSet.pair n k, hpr, _, hyS, rfl,
    n, hn, k, hk, rfl, rfl⟩

/-- Canonical `laverPoset M`-name for the generic Laver real `ω → ω` (union of stems of trees in
the generic filter `G`). -/
noncomputable def laverRealName (M : Set ZFSet.{u}) [TransitiveModel M] : ZFSet.{u} :=
  let Φ := (exists_omegaOpairNameMap (M := M)
    (finSeqs_mem_of_mem TransitiveModel.omega_mem)).choose
  ZFSet.sep (fun pr => ∃ n ∈ ZFSet.omega.{u}, ∃ k ∈ ZFSet.omega.{u},
    ∃ T ∈ laverP M,
      pr = ZFSet.pair (opairName (finSeqs ZFSet.omega.{u})
        (check (finSeqs ZFSet.omega.{u}) n) (check (finSeqs ZFSet.omega.{u}) k)) T ∧
      ∃ s ∈ T, IsLaverStem T s ∧ ZFSet.pair n k ∈ s)
    (ZFSet.prod (ran Φ) (laverP M))

theorem laverRealName_mem (M : Set ZFSet.{u}) [TransitiveModel M] : laverRealName M ∈ M := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hFS : finSeqs ZFSet.omega.{u} ∈ M := finSeqs_mem_of_mem hW
  have hSpec := (exists_omegaOpairNameMap (M := M) hFS).choose_spec
  set Φ := (exists_omegaOpairNameMap (M := M) hFS).choose
  obtain ⟨hΦM, hΦFunc, hΦApp⟩ := hSpec
  have hRaw2 : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ n ∈ ρ 1, ∃ k ∈ ρ 1, ∃ T ∈ ρ 2, ∃ c ∈ ρ 4,
        (∃ nk ∈ ρ 5, nk = ZFSet.pair n k ∧ ZFSet.pair nk c ∈ ρ 3) ∧
        ρ 0 = ZFSet.pair c T ∧
        ∃ s ∈ T, (s ∈ T ∧ (∀ t ∈ T, t ⊆ s ∨ s ⊆ t) ∧
          (∀ t ∈ T, s ⊆ t → ∀ N ∈ ρ 1, ∃ m ∈ ρ 1, N ∈ m ∧
            ∃ u ∈ T, ∃ d ∈ ρ 1, (∀ a ∈ d, a ∈ dom t) ∧ (∀ a ∈ dom t, a ∈ d) ∧
              (∀ x ∈ u, x = ZFSet.pair d m ∨ x ∈ t) ∧ ZFSet.pair d m ∈ u ∧ t ⊆ u)) ∧
          ZFSet.pair n k ∈ s) :=
    PureDelta0.bex 1 (PureDelta0.bex 2 (PureDelta0.bex 4 (PureDelta0.bex 7
      ((PureDelta0.bex 9 ((PureDelta0.isPair 4 3 0).and (PureDelta0.pair_mem 0 1 8))).and
        ((PureDelta0.isPair 0 1 4).and
          (PureDelta0.bex 1 ((lm_pureDelta0_isLaverStem 6 2 0).and
            (PureDelta0.pair_mem 4 3 0))))))))
  have hD1 := hRaw2.toDefinable1 (M := M)
    [ZFSet.omega.{u}, laverP M, Φ, ran Φ, ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}]
    fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl
      · exact hW
      · exact laverP_mem
      · exact hΦM
      · exact ran_mem hΦM
      · exact TransitiveModel.prod_mem hW hW
  unfold laverRealName
  refine TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => ?_)
    (TransitiveModel.prod_mem (ran_mem hΦM) laverP_mem)
  simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
  refine exists_congr fun n => and_congr_right fun hn => exists_congr fun k =>
    and_congr_right fun hk => exists_congr fun T => and_congr_right fun hT => ?_
  have hTSub := (mem_laverP.mp hT).2.1
  constructor
  · rintro ⟨c, _, ⟨nk, _, rfl, hnk⟩, hpr, s, hsT, hSt, hMem⟩
    have hcEq : c = opairName (finSeqs ZFSet.omega.{u})
        (check (finSeqs ZFSet.omega.{u}) n) (check (finSeqs ZFSet.omega.{u}) k) :=
      (isFunction_of_isFunc hΦFunc).2 _ c _ hnk (hΦApp n hn k hk)
    exact ⟨hcEq ▸ hpr, s, hsT, (lm_isLaverStem_iff hTSub).mp hSt, hMem⟩
  · rintro ⟨hpr, s, hsT, hSt, hMem⟩
    have hPair := hΦApp n hn k hk
    exact ⟨_, mem_ran.mpr ⟨_, hPair⟩, ⟨ZFSet.pair n k, ZFSet.pair_mem_prod.mpr ⟨hn, hk⟩,
      rfl, hPair⟩, hpr, s, hsT, (lm_isLaverStem_iff hTSub).mpr hSt, hMem⟩

theorem isName_laverRealName (M : Set ZFSet.{u}) [TransitiveModel M] :
    IsName (laverPoset M).P (laverRealName M) := by
  rw [isName_iff]; intro pr hpr
  unfold laverRealName at hpr
  obtain ⟨_, n, _, k, _, T, hT, rfl, _⟩ := ZFSet.mem_sep.mp hpr
  exact ⟨_, T, rfl, hT, isName_opairName (laverPoset M).one_mem_P
    (isName_check (laverPoset M).one_mem_P n) (isName_check (laverPoset M).one_mem_P k)⟩

theorem mem_val_laverRealName {M : Set ZFSet.{u}} [TransitiveModel M]
    {G : Set ZFSet.{u}} (hG : IsGeneric (laverPoset M) G) {x : ZFSet.{u}} :
    x ∈ val G (laverRealName M) ↔
      ∃ n ∈ ZFSet.omega.{u}, ∃ k ∈ ZFSet.omega.{u}, x = ZFSet.pair n k ∧
        ∃ T ∈ G, ∃ s ∈ T, IsLaverStem T s ∧ ZFSet.pair n k ∈ s := by
  have hFS : finSeqs ZFSet.omega.{u} ∈ M := finSeqs_mem_of_mem TransitiveModel.omega_mem
  have hSpec := (exists_omegaOpairNameMap (M := M) hFS).choose_spec
  have hOneG : finSeqs ZFSet.omega.{u} ∈ G := hG.one_mem
  rw [mem_val]
  constructor
  · rintro ⟨σ, T, hMem, hTG, rfl⟩
    unfold laverRealName at hMem
    obtain ⟨_, n, hn, k, hk, T', _, hEq, s, hsT, hSt, hnk⟩ := ZFSet.mem_sep.mp hMem
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
    refine ⟨n, hn, k, hk, ?_, T, hTG, s, hsT, hSt, hnk⟩
    rw [val_opairName hOneG, val_check hOneG, val_check hOneG]
  · rintro ⟨n, hn, k, hk, rfl, T, hTG, s, hsT, hSt, hnk⟩
    have hTP : T ∈ laverP M := hG.subset hTG
    refine ⟨opairName (finSeqs ZFSet.omega.{u}) (check (finSeqs ZFSet.omega.{u}) n)
        (check (finSeqs ZFSet.omega.{u}) k), T, ?_, hTG, ?_⟩
    · unfold laverRealName
      exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
        ⟨mem_ran.mpr ⟨_, hSpec.2.2 n hn k hk⟩, hTP⟩,
        n, hn, k, hk, T, hTP, rfl, s, hsT, hSt, hnk⟩
    · rw [val_opairName hOneG, val_check hOneG, val_check hOneG]

/-- Helper: in any Laver tree `T` with stem `s`, for any `n : ℕ` there is a node `t ∈ T` extending
`s` with `zfNat n ∈ dom t`. -/
private theorem laver_exists_ext_length {M : Set ZFSet.{u}}
    {T s : ZFSet.{u}} (hT : IsLaverTree M T) (hs : IsLaverStem T s) (n : ℕ) :
    ∃ t ∈ T, s ⊆ t ∧ zfNat.{u} n ∈ dom t := by
  induction n with
  | zero =>
    by_cases h0 : (∅ : ZFSet.{u}) ∈ dom s
    · exact ⟨s, hs.1, fun _ h => h, h0⟩
    · obtain ⟨k, hkW, _, hsn⟩ := hs.2.2 s hs.1 (fun _ h => h) ∅ ZFSet.omega_zero
      refine ⟨snoc s k, hsn, subset_snoc s k, ?_⟩
      rw [dom_snoc (hT.2.1 hs.1) hkW]
      have hd0 : dom s = ∅ := by
        rcases ZFSet.eq_empty_or_nonempty (dom s) with hEq | ⟨z, hz⟩
        · exact hEq
        · have hO := isOrdinal_omega.mem (finSeqs_dom_mem_omega (hT.2.1 hs.1))
          rcases ZFSet.IsOrdinal.mem_trichotomous ZFSet.isOrdinal_empty hO with h | h | h
          · exact (h0 h).elim
          · exact (ZFSet.notMem_empty z (h ▸ hz)).elim
          · exact (ZFSet.notMem_empty _ h).elim
      rw [hd0]; exact ZFSet.mem_insert _ _
  | succ m ih =>
    obtain ⟨t, htT, hst, hm⟩ := ih
    by_cases hS : zfNat.{u} (m + 1) ∈ dom t
    · exact ⟨t, htT, hst, hS⟩
    · obtain ⟨k, hkW, _, hsn⟩ := hs.2.2 t htT hst ∅ ZFSet.omega_zero
      refine ⟨snoc t k, hsn, fun z hz => subset_snoc t k (hst hz), ?_⟩
      rw [dom_snoc (hT.2.1 htT) hkW]
      have hOt := isOrdinal_omega.mem (finSeqs_dom_mem_omega (hT.2.1 htT))
      have hOm1 := isOrdinal_omega.mem (zfNat_mem_omega (m + 1))
      rcases hOm1.mem_trichotomous hOt with hlt | heq | hgt
      · exact (hS hlt).elim
      · rw [← heq]; exact ZFSet.mem_insert _ _
      · rcases ZFSet.mem_insert_iff.mp hgt with hEq | hlt
        · exact (ZFSet.mem_irrefl _ (hEq ▸ hm)).elim
        · exact (ZFSet.mem_irrefl _ (hOt.isTransitive _ hm hlt)).elim

/-- The generic Laver real belongs to `omegaFunsIn M[G]`. -/
theorem laverReal_mem_omegaFunsIn (M : CTM.{u}) {G : Set ZFSet.{u}}
    (hG : IsGeneric (laverPoset M.carrier) G) :
    let MG := (M.extend (laverPoset M.carrier) hG).carrier
    haveI : TransitiveModel MG := (M.extend (laverPoset M.carrier) hG).model
    val G (laverRealName M.carrier) ∈ omegaFunsIn MG := by
  have : TransitiveModel M.carrier := M.model
  let MG := (M.extend (laverPoset M.carrier) hG).carrier
  have : TransitiveModel MG := (M.extend (laverPoset M.carrier) hG).model
  have hW : ZFSet.omega.{u} ∈ M.carrier := TransitiveModel.omega_mem
  have hValMG : val G (laverRealName M.carrier) ∈ MG :=
    ⟨laverRealName M.carrier, laverRealName_mem M.carrier, isName_laverRealName M.carrier, rfl⟩
  refine mem_omegaFunsIn.mpr ⟨hValMG, fun x hx => ?_, fun n hn => ?_⟩
  · obtain ⟨n, hn, k, hk, rfl, _⟩ := (mem_val_laverRealName hG).mp hx
    exact ZFSet.pair_mem_prod.mpr ⟨hn, hk⟩
  · -- Density for domain containing `n`:
    let Dn := ZFSet.sep (fun T => ∃ s ∈ T, IsLaverStem T s ∧ n ∈ dom s) (laverP M.carrier)
    have hnM : n ∈ M.carrier := TransitiveModel.trans hW hn
    have hDnM : Dn ∈ M.carrier := by
      have hRaw' : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ρ 0 ⊆ ρ 3 ∧ ∃ s ∈ ρ 0, (s ∈ ρ 0 ∧ (∀ t ∈ ρ 0, t ⊆ s ∨ s ⊆ t) ∧
            (∀ t ∈ ρ 0, s ⊆ t → ∀ N ∈ ρ 1, ∃ m ∈ ρ 1, N ∈ m ∧
              ∃ u ∈ ρ 0, ∃ d ∈ ρ 1, (∀ a ∈ d, a ∈ dom t) ∧ (∀ a ∈ dom t, a ∈ d) ∧
                (∀ x ∈ u, x = ZFSet.pair d m ∨ x ∈ t) ∧ ZFSet.pair d m ∈ u ∧ t ⊆ u)) ∧
            ρ 2 ∈ dom s) :=
        (PureDelta0.subset 0 3).and (PureDelta0.bex 0
          ((lm_pureDelta0_isLaverStem 2 1 0).and (PureDelta0.mem_dom 3 0)))
      have hD1' := hRaw'.toDefinable1 (M := M.carrier)
        [ZFSet.omega.{u}, n, finSeqs ZFSet.omega.{u}] fun z hz => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl | rfl
          · exact hW
          · exact hnM
          · exact finSeqs_mem_of_mem hW
      have hEq : Dn = ZFSet.sep (fun T => T ⊆ finSeqs ZFSet.omega.{u} ∧
          ∃ s ∈ T, IsLaverStem T s ∧ n ∈ dom s) (laverP M.carrier) := ZFSet.ext fun T => by
        simp only [Dn, ZFSet.mem_sep]
        exact ⟨fun ⟨hT, h⟩ => ⟨hT, (mem_laverP.mp hT).2.1, h⟩, fun ⟨hT, _, h⟩ => ⟨hT, h⟩⟩
      rw [hEq]
      exact TransitiveModel.sep_mem_of_definable (hD1'.of_iff fun ρ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
          List.getD_cons_succ]
        exact and_congr_right fun hSub => exists_congr fun s => and_congr_right fun _ =>
          and_congr (lm_isLaverStem_iff hSub) Iff.rfl) laverP_mem
    have hDnDense : (laverPoset M.carrier).IsDense Dn := fun T hTP => by
      have hT := mem_laverP.mp hTP
      obtain ⟨s, hs⟩ := hT.2.2.2
      obtain ⟨m, rfl⟩ := mem_omega_iff.mp hn
      obtain ⟨t, htT, hst, hmt⟩ := laver_exists_ext_length hT hs m
      obtain ⟨hSubT, hSubSt⟩ := isLaverTree_laverSubtree hT hs htT hst
      exact ⟨laverSubtree T t, ZFSet.mem_sep.mpr ⟨mem_laverP.mpr hSubT, t, hSubSt.1, hSubSt, hmt⟩,
        laverPoset_le_iff.mpr ⟨hSubT, hT, laverSubtree_subset T t⟩⟩
    obtain ⟨T, hTG, hTDn⟩ := hG.meets_dense Dn hDnM hDnDense
    obtain ⟨hTP, s, hsT, hSt, hns⟩ := ZFSet.mem_sep.mp hTDn
    have hsFin := (mem_laverP.mp hTP).2.1 hsT
    have hkW : apply s n ∈ ZFSet.omega.{u} := finSeqs_apply_mem_omega hsFin hns
    refine ⟨apply s n, (mem_val_laverRealName hG).mpr ⟨n, hn, apply s n, hkW, rfl, T, hTG, s, hsT,
      hSt, pair_apply_mem (finSeqs_isFunction hsFin) hns⟩, fun k' hk' => ?_⟩
    obtain ⟨n', _, k'', _, hEq, T', hT'G, s', hs'T', hSt', hnk'⟩ :=
      (mem_val_laverRealName hG).mp hk'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
    obtain ⟨T₃, hT₃G, h31, h32⟩ := hG.directed hTG hT'G
    have hT₃ := mem_laverP.mp (hG.subset hT₃G)
    obtain ⟨s₃, hSt₃⟩ := hT₃.2.2.2
    have hs13 :=
      hSt₃.subset_of_tree_subset (mem_laverP.mp hTP).2.1 (laverPoset_le_iff.mp h31).2.2 hSt
    have hs23 := hSt₃.subset_of_tree_subset (mem_laverP.mp (hG.subset hT'G)).2.1
      (laverPoset_le_iff.mp h32).2.2 hSt'
    exact (finSeqs_isFunction (hT₃.2.1 hSt₃.1)).2 n k' (apply s n)
      (hs23 hnk') (hs13 (pair_apply_mem (finSeqs_isFunction hsFin) hns))

/-- **Laver Domination Theorem**: the generic Laver real eventually dominates every ground-model
function `f ∈ omegaFunsIn M`. -/
theorem laverReal_dominates_ground (M : CTM.{u}) {G : Set ZFSet.{u}}
    (hG : IsGeneric (laverPoset M.carrier) G) {f : ZFSet.{u}} (hf : f ∈ omegaFunsIn M.carrier) :
    EventuallyLe f (val G (laverRealName M.carrier)) := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have hW : ZFSet.omega.{u} ∈ M.carrier := TransitiveModel.omega_mem
  have hFS : finSeqs ZFSet.omega.{u} ∈ M.carrier := finSeqs_mem_of_mem hW
  obtain ⟨hfM, hfFunc⟩ := mem_omegaFunsIn.mp hf
  -- Dense set `Df` of Laver trees whose nodes above the stem dominate `f`.
  let DomAbove (T s : ZFSet.{u}) : Prop :=
    ∀ t ∈ T, s ⊆ t → ∀ m ∈ dom t, dom s ⊆ m →
      ∀ y ∈ ZFSet.omega.{u}, ZFSet.pair m y ∈ f →
        ∀ z ∈ ZFSet.omega.{u}, ZFSet.pair m z ∈ t → y ⊆ z
  let Df := ZFSet.sep (fun T => T ⊆ finSeqs ZFSet.omega.{u} ∧
    ∃ s ∈ T, IsLaverStem T s ∧ DomAbove T s) (laverP M.carrier)
  have hDfM : Df ∈ M.carrier := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        -- `0=T, 1=ω, 2=finSeqs ω, 3=f`
        ρ 0 ⊆ ρ 2 ∧ ∃ s ∈ ρ 0,
          (s ∈ ρ 0 ∧ (∀ t ∈ ρ 0, t ⊆ s ∨ s ⊆ t) ∧
            (∀ t ∈ ρ 0, s ⊆ t → ∀ N ∈ ρ 1, ∃ m ∈ ρ 1, N ∈ m ∧
              ∃ u ∈ ρ 0, ∃ d ∈ ρ 1, (∀ a ∈ d, a ∈ dom t) ∧ (∀ a ∈ dom t, a ∈ d) ∧
                (∀ x ∈ u, x = ZFSet.pair d m ∨ x ∈ t) ∧ ZFSet.pair d m ∈ u ∧ t ⊆ u)) ∧
          ∀ t ∈ ρ 0, s ⊆ t → ∀ m ∈ dom t, (∀ a ∈ dom s, a ∈ m) →
            ∀ y ∈ ρ 1, ZFSet.pair m y ∈ ρ 3 → ∀ z ∈ ρ 1, ZFSet.pair m z ∈ t → y ⊆ z) :=
      (PureDelta0.subset 0 2).and (PureDelta0.bex 0 ((lm_pureDelta0_isLaverStem 2 1 0).and
        (PureDelta0.ball 1 ((PureDelta0.subset 1 0).imp (PureDelta0.ball_dom 0
          ((PureDelta0.ball_dom 2 (PureDelta0.mem 0 1)).imp
            (PureDelta0.ball 4 ((PureDelta0.pair_mem 1 0 7).imp
              (PureDelta0.ball 5 ((PureDelta0.pair_mem 2 0 3).imp (PureDelta0.subset 1 0)))))))))))
    have hD1 := hRaw.toDefinable1 (M := M.carrier) [ZFSet.omega.{u}, finSeqs ZFSet.omega.{u}, f]
      fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl <;> assumption
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
      simp only [DomAbove, envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
        List.getD_cons_succ]
      exact and_congr_right fun hSub => exists_congr fun s => and_congr_right fun _ =>
        and_congr (lm_isLaverStem_iff hSub) Iff.rfl) laverP_mem
  have hDfDense : (laverPoset M.carrier).IsDense Df := fun T hTP => by
    have hT := mem_laverP.mp hTP
    obtain ⟨s, hs⟩ := hT.2.2.2
    have hdsM : dom s ∈ M.carrier := hTrans hW (finSeqs_dom_mem_omega (hT.2.1 hs.1))
    let T' := ZFSet.sep (fun t => ∀ m ∈ dom t, dom s ⊆ m →
      ∀ y ∈ ZFSet.omega.{u}, ZFSet.pair m y ∈ f →
        ∀ z ∈ ZFSet.omega.{u}, ZFSet.pair m z ∈ t → y ⊆ z) T
    have hT'M : T' ∈ M.carrier := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          -- `0=t, 1=dom s, 2=ω, 3=f`
          ∀ m ∈ dom (ρ 0), ρ 1 ⊆ m →
            ∀ y ∈ ρ 2, ZFSet.pair m y ∈ ρ 3 → ∀ z ∈ ρ 2, ZFSet.pair m z ∈ ρ 0 → y ⊆ z) :=
        PureDelta0.ball_dom 0 ((PureDelta0.subset 2 0).imp (PureDelta0.ball 3
          ((PureDelta0.pair_mem 1 0 5).imp (PureDelta0.ball 4
            ((PureDelta0.pair_mem 2 0 3).imp (PureDelta0.subset 1 0))))))
      have hD1 := hRaw.toDefinable1 (M := M.carrier) [dom s, ZFSet.omega.{u}, f] fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl <;> assumption
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
          List.getD_cons_succ]) hT.1
    have hsT' : s ∈ T' := ZFSet.mem_sep.mpr ⟨hs.1, fun m hm hds =>
      (ZFSet.mem_irrefl m (hds hm)).elim⟩
    have hSt' : IsLaverStem T' s := by
      refine ⟨hsT', fun t ht => hs.2.1 t (ZFSet.mem_sep.mp ht).1, fun t ht hst N hNW => ?_⟩
      obtain ⟨htT, htDom⟩ := ZFSet.mem_sep.mp ht
      have htFin := hT.2.1 htT
      have hdtW : dom t ∈ ZFSet.omega.{u} := finSeqs_dom_mem_omega htFin
      have hftW : apply f (dom t) ∈ ZFSet.omega.{u} := apply_mem_codomain hfFunc hdtW
      let M₀ := N ∪ apply f (dom t)
      have hM₀W : M₀ ∈ ZFSet.omega.{u} := by
        rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_omega.mem hNW)
            (isOrdinal_omega.mem hftW) with h | h | h
        · have : M₀ = apply f (dom t) := ZFSet.ext fun x => ⟨fun hx => (ZFSet.mem_union.mp hx).elim
            (fun h1 => (isOrdinal_omega.mem hftW).isTransitive _ h h1) id,
            fun h1 => ZFSet.mem_union.mpr (Or.inr h1)⟩
          rwa [this]
        · have : M₀ = N := ZFSet.ext fun x => by simp [M₀, h, ZFSet.mem_union]
          rwa [this]
        · have : M₀ = N := ZFSet.ext fun x => ⟨fun hx => (ZFSet.mem_union.mp hx).elim id
            (fun h1 => (isOrdinal_omega.mem hNW).isTransitive _ h h1),
            fun h1 => ZFSet.mem_union.mpr (Or.inl h1)⟩
          rwa [this]
      obtain ⟨k, hkW, hM₀k, hsnT⟩ := hs.2.2 t htT hst M₀ hM₀W
      have hNk : N ∈ k := by
        rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_omega.mem hNW)
            (isOrdinal_omega.mem hM₀W) with h | h | h
        · exact (isOrdinal_omega.mem hkW).isTransitive _ hM₀k h
        · exact h ▸ hM₀k
        · exact (ZFSet.mem_irrefl _ (ZFSet.mem_union.mpr (Or.inl h) : M₀ ∈ M₀)).elim
      have hfSubk : apply f (dom t) ⊆ k := fun x hx =>
        (isOrdinal_omega.mem hkW).isTransitive _ hM₀k (ZFSet.mem_union.mpr (Or.inr hx))
      refine ⟨k, hkW, hNk, ZFSet.mem_sep.mpr ⟨hsnT, fun m hm hds y hyW hmy z hzW hmz => ?_⟩⟩
      rw [dom_snoc htFin hkW] at hm
      rcases ZFSet.mem_insert_iff.mp hm with rfl | hmt
      · have hyEq : y = apply f (dom t) := (apply_eq_of_mem (isFunction_of_isFunc hfFunc) hmy).symm
        have hzEq : z = k := by
          rcases mem_snoc.mp hmz with hEq | hzt
          · exact (ZFSet.pair_inj.mp hEq).2
          · exact (ZFSet.mem_irrefl (dom t) (mem_dom.mpr ⟨z, hzt⟩)).elim
        rw [hyEq, hzEq]; exact hfSubk
      · have hzt : ZFSet.pair m z ∈ t := by
          rcases mem_snoc.mp hmz with hEq | hzt
          · exact (ZFSet.mem_irrefl (dom t) ((ZFSet.pair_inj.mp hEq).1 ▸ hmt)).elim
          · exact hzt
        exact htDom m hmt hds y hyW hmy z hzW hzt
    have hT'Tree : IsLaverTree M.carrier T' := by
      refine ⟨hT'M, fun _ ht => hT.2.1 (ZFSet.mem_sep.mp ht).1, fun t ht m hm => ?_, s, hSt'⟩
      obtain ⟨htT, htDom⟩ := ZFSet.mem_sep.mp ht
      refine ZFSet.mem_sep.mpr ⟨hT.2.2.1 t htT m hm, fun m' hm' hds y hyW hmy z hzW hmz => ?_⟩
      obtain ⟨hmt, _⟩ := mem_restrict.mp hmz
      exact htDom m' (mem_dom.mpr ⟨z, hmt⟩) hds y hyW hmy z hzW hmt
    exact ⟨T', ZFSet.mem_sep.mpr ⟨mem_laverP.mpr hT'Tree, hT'Tree.2.1, s, hsT', hSt',
      fun t ht _ => (ZFSet.mem_sep.mp ht).2⟩, laverPoset_le_iff.mpr ⟨hT'Tree, hT, ZFSet.sep_subset⟩⟩
  obtain ⟨T, hTG, hTDf⟩ := hG.meets_dense Df hDfM hDfDense
  obtain ⟨hTP, _, s, hsT, hSt, hDomAbove⟩ := ZFSet.mem_sep.mp hTDf
  have hT := mem_laverP.mp hTP
  let MG := (M.extend (laverPoset M.carrier) hG).carrier
  have : TransitiveModel MG := (M.extend (laverPoset M.carrier) hG).model
  have hLFunc := (mem_omegaFunsIn.mp (laverReal_mem_omegaFunsIn M hG)).2
  refine ⟨dom s, finSeqs_dom_mem_omega (hT.2.1 hsT), fun n hn hds => ?_⟩
  have hnl := pair_apply_mem (isFunction_of_isFunc hLFunc) (dom_eq_of_isFunc hLFunc ▸ hn)
  obtain ⟨n', _, k, hkW, hEq, T₁, hT₁G, s₁, hs₁T₁, hSt₁, hnk⟩ := (mem_val_laverRealName hG).mp hnl
  obtain ⟨rfl, hkEq⟩ := ZFSet.pair_inj.mp hEq
  obtain ⟨T₂, hT₂G, h20, h21⟩ := hG.directed hTG hT₁G
  have hT₂ := mem_laverP.mp (hG.subset hT₂G)
  obtain ⟨s₂, hSt₂⟩ := hT₂.2.2.2
  have hs2Sub := (laverPoset_le_iff.mp h20).2.2
  have hss₂ := hSt₂.subset_of_tree_subset hT.2.1 hs2Sub hSt
  have hs₁s₂ := hSt₂.subset_of_tree_subset (mem_laverP.mp (hG.subset hT₁G)).2.1
    (laverPoset_le_iff.mp h21).2.2 hSt₁
  rw [hkEq]
  exact hDomAbove s₂ (hs2Sub hSt₂.1) hss₂ n (mem_dom.mpr ⟨k, hs₁s₂ hnk⟩) hds
    (apply f n) (apply_mem_codomain hfFunc hn)
    (pair_apply_mem (isFunction_of_isFunc hfFunc) (dom_eq_of_isFunc hfFunc ▸ hn))
    k hkW (hs₁s₂ hnk)

/-- A generic Laver real does not belong to the ground model `M`. -/
theorem laverReal_not_mem_ground (M : CTM.{u}) {G : Set ZFSet.{u}}
    (hG : IsGeneric (laverPoset M.carrier) G) :
    val G (laverRealName M.carrier) ∉ M.carrier := by
  have : TransitiveModel M.carrier := M.model
  have hW : ZFSet.omega.{u} ∈ M.carrier := TransitiveModel.omega_mem
  let g := val G (laverRealName M.carrier)
  intro hgM
  let MG := (M.extend (laverPoset M.carrier) hG).carrier
  have : TransitiveModel MG := (M.extend (laverPoset M.carrier) hG).model
  have hgFunc : ZFSet.IsFunc ZFSet.omega.{u} ZFSet.omega.{u} g :=
    (mem_omegaFunsIn.mp (laverReal_mem_omegaFunsIn M hG)).2
  -- Define `f(n) := insert (g n) (g n) ∈ omegaFunsIn M`.
  let f := ZFSet.sep (fun pr => ∃ n ∈ ZFSet.omega.{u}, ∃ y ∈ ZFSet.omega.{u},
    ∃ z ∈ ZFSet.omega.{u}, ZFSet.pair n y ∈ g ∧ z = insert y y ∧ pr = ZFSet.pair n z)
    (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u})
  have hfM : f ∈ M.carrier := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ n ∈ ρ 1, ∃ y ∈ ρ 1, ∃ z ∈ ρ 1, ZFSet.pair n y ∈ ρ 2 ∧
          (∀ x ∈ z, x = y ∨ x ∈ y) ∧ y ∈ z ∧ y ⊆ z ∧ ρ 0 = ZFSet.pair n z) :=
      PureDelta0.bex 1 (PureDelta0.bex 2 (PureDelta0.bex 3
        ((PureDelta0.pair_mem 2 1 5).and
          ((PureDelta0.ball 0 ((PureDelta0.eq 0 2).or (PureDelta0.mem 0 2))).and
            ((PureDelta0.mem 1 0).and ((PureDelta0.subset 1 0).and
              (PureDelta0.isPair 2 0 3)))))))
    have hD1 := hRaw.toDefinable1 (M := M.carrier) [ZFSet.omega.{u}, g] fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl <;> assumption
    refine TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => ?_)
      (TransitiveModel.prod_mem hW hW)
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
    refine exists_congr fun n => and_congr_right fun _ => exists_congr fun y =>
      and_congr_right fun _ => exists_congr fun z => and_congr_right fun _ =>
      and_congr_right fun _ => ?_
    constructor
    · rintro ⟨h1, h2, h3, h4⟩
      exact ⟨ZFSet.ext fun x => by
        rw [ZFSet.mem_insert_iff]; exact ⟨h1 x, fun h => h.elim (· ▸ h2) (fun hx => h3 hx)⟩, h4⟩
    · rintro ⟨rfl, h4⟩
      exact ⟨fun x hx => ZFSet.mem_insert_iff.mp hx, ZFSet.mem_insert _ _,
        fun _ hx => ZFSet.mem_insert_of_mem _ hx, h4⟩
  have hfFunc : ZFSet.IsFunc ZFSet.omega.{u} ZFSet.omega.{u} f := by
    refine ⟨ZFSet.sep_subset, fun n hn => ?_⟩
    have hyW : apply g n ∈ ZFSet.omega.{u} := apply_mem_codomain hgFunc hn
    have hny : ZFSet.pair n (apply g n) ∈ g :=
      pair_apply_mem (isFunction_of_isFunc hgFunc) (dom_eq_of_isFunc hgFunc ▸ hn)
    refine ⟨insert (apply g n) (apply g n), ZFSet.mem_sep.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨hn, ZFSet.omega_succ hyW⟩,
        n, hn, apply g n, hyW, insert (apply g n) (apply g n), ZFSet.omega_succ hyW,
        hny, rfl, rfl⟩, fun z' hz' => ?_⟩
    obtain ⟨_, n', _, y', _, z'', _, hn'y', rfl, hEq⟩ := ZFSet.mem_sep.mp hz'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
    rw [(isFunction_of_isFunc hgFunc).2 n y' (apply g n) hn'y' hny]
  obtain ⟨N, hNW, hDom⟩ := laverReal_dominates_ground M hG (mem_omegaFunsIn.mpr ⟨hfM, hfFunc⟩)
  have hAppf : apply f N = insert (apply g N) (apply g N) := apply_eq_of_mem
    (isFunction_of_isFunc hfFunc) (ZFSet.mem_sep.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨hNW, ZFSet.omega_succ (apply_mem_codomain hgFunc hNW)⟩,
        N, hNW, apply g N, apply_mem_codomain hgFunc hNW, insert (apply g N) (apply g N),
        ZFSet.omega_succ (apply_mem_codomain hgFunc hNW),
        pair_apply_mem (isFunction_of_isFunc hgFunc) (dom_eq_of_isFunc hgFunc ▸ hNW), rfl, rfl⟩)
  have hSub := hDom N hNW (fun _ h => h)
  rw [hAppf] at hSub
  exact ZFSet.mem_irrefl (apply g N) (hSub (ZFSet.mem_insert _ _))

end SingleStepLaverReal

/-! ## Section 2: Countable-Support Laver Iteration `laverIterSpec`, Properness & `ℵ₂`-cc -/

section LaverIterationSpec

/-- Precomputed map `s ↦ check ∅ s` on `finSeqs ω` inside `M`. -/
theorem exists_finSeqsCkMap (M : Set ZFSet.{u}) [TransitiveModel M] :
    ∃ Φ ∈ M, ZFSet.IsFunc (finSeqs ZFSet.omega.{u}) (ran Φ) Φ ∧
      ∀ s ∈ finSeqs ZFSet.omega.{u}, ZFSet.pair s (check (∅ : ZFSet.{u}) s) ∈ Φ := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have h0M : (∅ : ZFSet.{u}) ∈ M := TransitiveModel.empty_mem M
  have hFS : finSeqs ZFSet.omega.{u} ∈ M := finSeqs_mem_of_mem TransitiveModel.omega_mem
  have hCk := definable2_check (M := M) h0M
  obtain ⟨S, hSM, hSMem⟩ := TransitiveModel.replacement_of_definable hCk hFS fun s hs =>
    ⟨check ∅ s, ⟨check_mem h0M (hTrans hFS hs), rfl⟩, fun _ ⟨_, h⟩ => h⟩
  let Φ := ZFSet.sep (fun z => ∃ s ∈ finSeqs ZFSet.omega.{u}, ∃ c ∈ S,
    z = ZFSet.pair s c ∧ c = check (∅ : ZFSet.{u}) s) (ZFSet.prod (finSeqs ZFSet.omega.{u}) S)
  have hΦM : Φ ∈ M := TransitiveModel.sep_mem_of_definable
    ((DefinablePred.bex_const hTrans hFS (DefinablePred.bex_const hTrans hSM
      ((Delta0Pred.isPair hTrans hNe 1 0 2).toDefinable.and
        (hCk.reindex (fun | 0 => 1 | _ => 0))))).of_iff fun _ _ => by
      simp only [Function.comp_apply, envCons_zero, envCons_succ])
    (TransitiveModel.prod_mem hFS hSM)
  refine ⟨Φ, hΦM, ⟨fun z hz => by
      obtain ⟨_, s, hs, _, _, rfl, _⟩ := ZFSet.mem_sep.mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨hs, mem_ran.mpr ⟨s, hz⟩⟩,
    fun s hs => by
      have hcS : check ∅ s ∈ S := (hSMem _).mpr ⟨check_mem h0M (hTrans hFS hs), s, hs, rfl⟩
      refine ⟨check ∅ s, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hs, hcS⟩,
        s, hs, check ∅ s, hcS, rfl, rfl⟩, fun c' hc' => ?_⟩
      obtain ⟨_, _, _, _, _, hEq, hc'Eq⟩ := ZFSet.mem_sep.mp hc'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq; exact hc'Eq⟩,
    fun s hs => by
      have hcS : check ∅ s ∈ S := (hSMem _).mpr ⟨check_mem h0M (hTrans hFS hs), s, hs, rfl⟩
      exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hs, hcS⟩, s, hs, check ∅ s, hcS, rfl, rfl⟩⟩

/-- Lookup map `s ↦ check ∅ s` on `finSeqs ω`. -/
noncomputable def finSeqsCkMap (M : Set ZFSet.{u}) [TransitiveModel M] : ZFSet.{u} :=
  (exists_finSeqsCkMap M).choose

/-- Image `{ check ∅ s | s ∈ finSeqs ω }`. -/
noncomputable def finSeqsCkImg (M : Set ZFSet.{u}) [TransitiveModel M] : ZFSet.{u} :=
  ran (finSeqsCkMap M)

theorem finSeqsCkMap_mem (M : Set ZFSet.{u}) [TransitiveModel M] : finSeqsCkMap M ∈ M :=
  (exists_finSeqsCkMap M).choose_spec.1

theorem finSeqsCkImg_mem (M : Set ZFSet.{u}) [TransitiveModel M] : finSeqsCkImg M ∈ M :=
  ran_mem (finSeqsCkMap_mem M)

theorem finSeqsCkMap_isFunc (M : Set ZFSet.{u}) [TransitiveModel M] :
    ZFSet.IsFunc (finSeqs ZFSet.omega.{u}) (finSeqsCkImg M) (finSeqsCkMap M) :=
  (exists_finSeqsCkMap M).choose_spec.2.1

theorem pair_mem_finSeqsCkMap {M : Set ZFSet.{u}} [TransitiveModel M] {s c : ZFSet.{u}} :
    ZFSet.pair s c ∈ finSeqsCkMap M ↔ s ∈ finSeqs ZFSet.omega.{u} ∧ c = check (∅ : ZFSet.{u}) s :=
  ⟨fun h => let hs := (ZFSet.pair_mem_prod.mp ((finSeqsCkMap_isFunc M).1 h)).1
      ⟨hs, (isFunction_of_isFunc (finSeqsCkMap_isFunc M)).2 s c _ h
        ((exists_finSeqsCkMap M).choose_spec.2.2 s hs)⟩,
    fun ⟨hs, hc⟩ => hc ▸ (exists_finSeqsCkMap M).choose_spec.2.2 s hs⟩

theorem mem_finSeqsCkImg {M : Set ZFSet.{u}} [TransitiveModel M] {c : ZFSet.{u}} :
    c ∈ finSeqsCkImg M ↔ ∃ s ∈ finSeqs ZFSet.omega.{u}, c = check (∅ : ZFSet.{u}) s := by
  simp only [finSeqsCkImg, mem_ran, pair_mem_finSeqsCkMap]

/-- Precomputed map `(t, m) ↦ check ∅ (restrict t m)` for `t ∈ finSeqs ω, m ∈ dom t`. -/
noncomputable def finSeqsRestrCkMap (M : Set ZFSet.{u}) [TransitiveModel M] : ZFSet.{u} :=
  ZFSet.sep (fun z => ∃ tm ∈ ZFSet.prod (finSeqs ZFSet.omega.{u}) ZFSet.omega.{u},
    ∃ c ∈ finSeqsCkImg M, z = ZFSet.pair tm c ∧
      ∃ t ∈ finSeqs ZFSet.omega.{u}, ∃ m ∈ ZFSet.omega.{u}, tm = ZFSet.pair t m ∧ m ∈ dom t ∧
        ∃ r ∈ finSeqs ZFSet.omega.{u}, r = restrict t m ∧ ZFSet.pair r c ∈ finSeqsCkMap M)
    (ZFSet.prod (ZFSet.prod (finSeqs ZFSet.omega.{u}) ZFSet.omega.{u}) (finSeqsCkImg M))

theorem finSeqsRestrCkMap_mem (M : Set ZFSet.{u}) [TransitiveModel M] :
    finSeqsRestrCkMap M ∈ M := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hFS : finSeqs ZFSet.omega.{u} ∈ M := finSeqs_mem_of_mem hW
  have hFSW : ZFSet.prod (finSeqs ZFSet.omega.{u}) ZFSet.omega.{u} ∈ M :=
    TransitiveModel.prod_mem hFS hW
  have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      -- `0=z, 1=FS×ω, 2=CkImg, 3=FS, 4=ω, 5=CkMap`
      ∃ tm ∈ ρ 1, ∃ c ∈ ρ 2, ρ 0 = ZFSet.pair tm c ∧
        ∃ t ∈ ρ 3, ∃ m ∈ ρ 4, tm = ZFSet.pair t m ∧ m ∈ dom t ∧
          ∃ r ∈ ρ 3, r = restrict t m ∧ ZFSet.pair r c ∈ ρ 5) :=
    PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
      (PureDelta0.bex 5 (PureDelta0.bex 7 ((PureDelta0.isPair 1 0 3).and
        ((PureDelta0.mem_dom 0 1).and (PureDelta0.bex 7
          ((lm_pureDelta0_isRestrict 2 1 0).and (PureDelta0.pair_mem 0 3 10)))))))))
  have hD1 := hRaw.toDefinable1 (M := M) [ZFSet.prod (finSeqs ZFSet.omega.{u}) ZFSet.omega.{u},
    finSeqsCkImg M, finSeqs ZFSet.omega.{u}, ZFSet.omega.{u}, finSeqsCkMap M] fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl
      · exact hFSW
      · exact finSeqsCkImg_mem M
      · exact hFS
      · exact hW
      · exact finSeqsCkMap_mem M
  exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
    (TransitiveModel.prod_mem hFSW (finSeqsCkImg_mem M))

theorem pair_mem_finSeqsRestrCkMap {M : Set ZFSet.{u}} [TransitiveModel M]
    {t m c : ZFSet.{u}} :
    ZFSet.pair (ZFSet.pair t m) c ∈ finSeqsRestrCkMap M ↔
      t ∈ finSeqs ZFSet.omega.{u} ∧ m ∈ dom t ∧ c = check (∅ : ZFSet.{u}) (restrict t m) := by
  simp only [finSeqsRestrCkMap, ZFSet.mem_sep, ZFSet.pair_mem_prod]
  constructor
  · rintro ⟨_, tm, _, c', _, hEq, t', ht', m', _, htm, hmt, r, _, rfl, hrc⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp htm
    exact ⟨ht', hmt, (pair_mem_finSeqsCkMap.mp hrc).2⟩
  · rintro ⟨ht, hmt, rfl⟩
    have hmW : m ∈ ZFSet.omega.{u} :=
      isOrdinal_omega.isTransitive _ (finSeqs_dom_mem_omega ht) hmt
    have hO := isOrdinal_omega.mem (finSeqs_dom_mem_omega ht)
    have hrFS : restrict t m ∈ finSeqs ZFSet.omega.{u} :=
      restrict_mem_finSeqs ht (fun _ hx => hO.isTransitive _ hmt hx) hmW
    have hcImg : check (∅ : ZFSet.{u}) (restrict t m) ∈ finSeqsCkImg M :=
      mem_finSeqsCkImg.mpr ⟨_, hrFS, rfl⟩
    exact ⟨⟨⟨ht, hmW⟩, hcImg⟩, ZFSet.pair t m, ZFSet.pair_mem_prod.mpr ⟨ht, hmW⟩, _, hcImg, rfl,
      t, ht, m, hmW, rfl, hmt, restrict t m, hrFS, rfl, pair_mem_finSeqsCkMap.mpr ⟨hrFS, rfl⟩⟩

/-- Precomputed map `(t, k) ↦ check ∅ (snoc t k)` for `t ∈ finSeqs ω, k ∈ ω`. -/
noncomputable def finSeqsSnocCkMap (M : Set ZFSet.{u}) [TransitiveModel M] : ZFSet.{u} :=
  ZFSet.sep (fun z => ∃ tk ∈ ZFSet.prod (finSeqs ZFSet.omega.{u}) ZFSet.omega.{u},
    ∃ c ∈ finSeqsCkImg M, z = ZFSet.pair tk c ∧
      ∃ t ∈ finSeqs ZFSet.omega.{u}, ∃ k ∈ ZFSet.omega.{u}, tk = ZFSet.pair t k ∧
        ∃ u ∈ finSeqs ZFSet.omega.{u}, u = snoc t k ∧ ZFSet.pair u c ∈ finSeqsCkMap M)
    (ZFSet.prod (ZFSet.prod (finSeqs ZFSet.omega.{u}) ZFSet.omega.{u}) (finSeqsCkImg M))

theorem finSeqsSnocCkMap_mem (M : Set ZFSet.{u}) [TransitiveModel M] :
    finSeqsSnocCkMap M ∈ M := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hFS : finSeqs ZFSet.omega.{u} ∈ M := finSeqs_mem_of_mem hW
  have hFSW : ZFSet.prod (finSeqs ZFSet.omega.{u}) ZFSet.omega.{u} ∈ M :=
    TransitiveModel.prod_mem hFS hW
  have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ tk ∈ ρ 1, ∃ c ∈ ρ 2, ρ 0 = ZFSet.pair tk c ∧
        ∃ t ∈ ρ 3, ∃ k ∈ ρ 4, tk = ZFSet.pair t k ∧
          ∃ u ∈ ρ 3, (∃ d ∈ ρ 4, (∀ a ∈ d, a ∈ dom t) ∧ (∀ a ∈ dom t, a ∈ d) ∧
            (∀ x ∈ u, x = ZFSet.pair d k ∨ x ∈ t) ∧ ZFSet.pair d k ∈ u ∧ t ⊆ u) ∧
            ZFSet.pair u c ∈ ρ 5) :=
    PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
      (PureDelta0.bex 5 (PureDelta0.bex 7 ((PureDelta0.isPair 1 0 3).and
        (PureDelta0.bex 7 ((lm_pureDelta0_isSnoc 9 2 1 0).and (PureDelta0.pair_mem 0 3 10))))))))
  have hD1 := hRaw.toDefinable1 (M := M) [ZFSet.prod (finSeqs ZFSet.omega.{u}) ZFSet.omega.{u},
    finSeqsCkImg M, finSeqs ZFSet.omega.{u}, ZFSet.omega.{u}, finSeqsCkMap M] fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl
      · exact hFSW
      · exact finSeqsCkImg_mem M
      · exact hFS
      · exact hW
      · exact finSeqsCkMap_mem M
  refine TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => ?_)
    (TransitiveModel.prod_mem hFSW (finSeqsCkImg_mem M))
  simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
  exact exists_congr fun tk => and_congr_right fun _ => exists_congr fun c =>
    and_congr_right fun _ => and_congr_right fun _ => exists_congr fun t =>
    and_congr_right fun ht => exists_congr fun k => and_congr_right fun _ =>
    and_congr_right fun _ => exists_congr fun u => and_congr_right fun _ =>
    and_congr (lm_isSnoc_iff ht) Iff.rfl

theorem pair_mem_finSeqsSnocCkMap {M : Set ZFSet.{u}} [TransitiveModel M]
    {t k c : ZFSet.{u}} :
    ZFSet.pair (ZFSet.pair t k) c ∈ finSeqsSnocCkMap M ↔
      t ∈ finSeqs ZFSet.omega.{u} ∧ k ∈ ZFSet.omega.{u} ∧ c = check (∅ : ZFSet.{u}) (snoc t k) := by
  simp only [finSeqsSnocCkMap, ZFSet.mem_sep, ZFSet.pair_mem_prod]
  constructor
  · rintro ⟨_, tk, _, c', _, hEq, t', ht', k', hk', htk, u, _, rfl, huc⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp htk
    exact ⟨ht', hk', (pair_mem_finSeqsCkMap.mp huc).2⟩
  · rintro ⟨ht, hk, rfl⟩
    have huFS := snoc_mem_finSeqs ht hk
    have hcImg : check (∅ : ZFSet.{u}) (snoc t k) ∈ finSeqsCkImg M :=
      mem_finSeqsCkImg.mpr ⟨_, huFS, rfl⟩
    exact ⟨⟨⟨ht, hk⟩, hcImg⟩, ZFSet.pair t k, ZFSet.pair_mem_prod.mpr ⟨ht, hk⟩, _, hcImg, rfl,
      t, ht, k, hk, rfl, snoc t k, huFS, rfl, pair_mem_finSeqsCkMap.mpr ⟨huFS, rfl⟩⟩

/-- **Nice Antichain `P`-Names for Subsets of `finSeqs ω`**: subsets `τ ⊆ finSeqsCkImg M × P`
whose fibers `{ q ∈ P | (c, q) ∈ τ }` are antichains with respect to `(P, le)`. -/
noncomputable def laverNiceB (M : Set ZFSet.{u}) [TransitiveModel M] (P le : ZFSet.{u}) :
    ZFSet.{u} :=
  ZFSet.sep (fun τ => ∀ c ∈ finSeqsCkImg M, ∀ p₁ ∈ P, ∀ p₂ ∈ P,
    ZFSet.pair c p₁ ∈ τ → ZFSet.pair c p₂ ∈ τ → p₁ ≠ p₂ →
      ¬ ∃ r ∈ P, ZFSet.pair r p₁ ∈ le ∧ ZFSet.pair r p₂ ∈ le)
    (TransitiveModel.powersetIn M (ZFSet.prod (finSeqsCkImg M) P))

theorem laverNiceB_mem {M : Set ZFSet.{u}} [TransitiveModel M] {P le : ZFSet.{u}}
    (hPM : P ∈ M) (hleM : le ∈ M) : laverNiceB M P le ∈ M := by
  have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∀ c ∈ ρ 1, ∀ p₁ ∈ ρ 2, ∀ p₂ ∈ ρ 2,
        ZFSet.pair c p₁ ∈ ρ 0 → ZFSet.pair c p₂ ∈ ρ 0 → p₁ ≠ p₂ →
          ¬ ∃ r ∈ ρ 2, ZFSet.pair r p₁ ∈ ρ 3 ∧ ZFSet.pair r p₂ ∈ ρ 3) :=
    PureDelta0.ball 1 (PureDelta0.ball 3 (PureDelta0.ball 4
      ((PureDelta0.pair_mem 2 1 3).imp ((PureDelta0.pair_mem 2 0 3).imp
        ((PureDelta0.eq 1 0).not.imp
          (PureDelta0.bex 5 ((PureDelta0.pair_mem 0 2 7).and (PureDelta0.pair_mem 0 1 7))).not)))))
  have hD1 := hRaw.toDefinable1 (M := M) [finSeqsCkImg M, P, le] fun z hz => by
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
    rcases hz with rfl | rfl | rfl
    · exact finSeqsCkImg_mem M
    · exact hPM
    · exact hleM
  exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
    (TransitiveModel.powersetIn_mem (TransitiveModel.prod_mem (finSeqsCkImg_mem M) hPM))

theorem mem_laverNiceB {M : Set ZFSet.{u}} [TransitiveModel M] {P le τ : ZFSet.{u}}
    (hPM : P ∈ M) :
    τ ∈ laverNiceB M P le ↔
      τ ∈ M ∧ τ ⊆ ZFSet.prod (finSeqsCkImg M) P ∧
      ∀ c ∈ finSeqsCkImg M, ∀ p₁ ∈ P, ∀ p₂ ∈ P,
        ZFSet.pair c p₁ ∈ τ → ZFSet.pair c p₂ ∈ τ → p₁ ≠ p₂ →
          ¬ ∃ r ∈ P, ZFSet.pair r p₁ ∈ le ∧ ZFSet.pair r p₂ ∈ le := by
  unfold laverNiceB
  rw [ZFSet.mem_sep,
    TransitiveModel.mem_powersetIn (TransitiveModel.prod_mem (finSeqsCkImg_mem M) hPM)]
  exact ⟨fun ⟨⟨h1, h2⟩, h3⟩ => ⟨h1, h2, h3⟩, fun ⟨h1, h2, h3⟩ => ⟨⟨h1, h2⟩, h3⟩⟩

theorem definable_laverNiceB (M : Set ZFSet.{u}) [TransitiveModel M] :
    DefinablePred M (fun ρ => ρ 2 = laverNiceB M (ρ 0) (ρ 1)) := by
  have hCkImgM : finSeqsCkImg M ∈ M := finSeqsCkImg_mem M
  have hSubRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      -- `0=τ, 1=P, 2=le, 3=CkImg`
      (∀ z ∈ ρ 0, ∃ c ∈ ρ 3, ∃ p ∈ ρ 1, z = ZFSet.pair c p) ∧
      (∀ c ∈ ρ 3, ∀ p₁ ∈ ρ 1, ∀ p₂ ∈ ρ 1,
        ZFSet.pair c p₁ ∈ ρ 0 → ZFSet.pair c p₂ ∈ ρ 0 → p₁ ≠ p₂ →
          ¬ ∃ r ∈ ρ 1, ZFSet.pair r p₁ ∈ ρ 2 ∧ ZFSet.pair r p₂ ∈ ρ 2)) :=
    (PureDelta0.ball 0 (PureDelta0.bex 4 (PureDelta0.bex 3 (PureDelta0.isPair 1 0 2)))).and
    (PureDelta0.ball 3 (PureDelta0.ball 2 (PureDelta0.ball 3
      ((PureDelta0.pair_mem 2 1 3).imp ((PureDelta0.pair_mem 2 0 3).imp
        ((PureDelta0.eq 1 0).not.imp
          (PureDelta0.bex 4 ((PureDelta0.pair_mem 0 2 6).and (PureDelta0.pair_mem 0 1 6))).not))))))
  have hMemB : DefinablePred M (fun ρ => ρ 0 ∈ laverNiceB M (ρ 1) (ρ 2)) :=
    ((hSubRaw.toDefinablePred.reindex (fun | 0 => 1 | 1 => 2 | 2 => 3 | _ => 0)).spec hCkImgM
      |>.of_iff fun ρ hρ => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ]
        rw [mem_laverNiceB (hρ 1), and_iff_right (hρ 0)]
        refine and_congr ⟨fun h z hz => let ⟨c, hc, p, hp, hEq⟩ := h z hz
            hEq ▸ ZFSet.pair_mem_prod.mpr ⟨hc, hp⟩,
          fun h z hz => let ⟨c, hc, p, hp, hEq⟩ := ZFSet.mem_prod.mp (h hz)
            ⟨c, hc, p, hp, hEq⟩⟩ Iff.rfl)
  refine (DefinablePred.all ((PureDelta0.mem 0 3).toPureFormula.toDefinablePred.iff
    (hMemB.reindex (fun | 0 => 0 | 1 => 1 | _ => 2)))).of_iff fun ρ hρ => ?_
  simp only [Function.comp_apply, envCons_zero, envCons_succ]
  constructor
  · intro hAll
    ext τ; constructor
    · intro hτ; exact (hAll τ (TransitiveModel.trans (hρ 2) hτ)).mp hτ
    · intro hτ; exact (hAll τ (TransitiveModel.trans (laverNiceB_mem (hρ 0) (hρ 1)) hτ)).mpr hτ
  · rintro hEq τ _; rw [hEq]

/-- `LaverForcedIn P le p τ c`: `p` forces `c ∈ τ` for a nice name `τ ⊆ finSeqsCkImg × P`. -/
def LaverForcedIn (P le p τ c : ZFSet.{u}) : Prop :=
  ∀ r ∈ P, ZFSet.pair r p ∈ le →
    ∃ u ∈ P, ZFSet.pair u r ∈ le ∧ ∃ q ∈ P, ZFSet.pair u q ∈ le ∧ ZFSet.pair c q ∈ τ

/-- `LaverForcesStem M P le w τ s`: `w` forces `s` to be the stem of the Laver tree `val G τ`. -/
def LaverForcesStem (M : Set ZFSet.{u}) [TransitiveModel M] (P le w τ s : ZFSet.{u}) : Prop :=
  (∃ c ∈ finSeqsCkImg M, ZFSet.pair s c ∈ finSeqsCkMap M ∧ LaverForcedIn P le w τ c) ∧
  (∀ t ∈ finSeqs ZFSet.omega.{u}, ∀ c ∈ finSeqsCkImg M, ZFSet.pair t c ∈ finSeqsCkMap M →
    ∀ u ∈ P, ZFSet.pair u w ∈ le →
      (∃ q ∈ P, ZFSet.pair u q ∈ le ∧ ZFSet.pair c q ∈ τ) → t ⊆ s ∨ s ⊆ t) ∧
  (∀ t ∈ finSeqs ZFSet.omega.{u}, s ⊆ t → ∀ c ∈ finSeqsCkImg M, ZFSet.pair t c ∈ finSeqsCkMap M →
    ∀ r ∈ P, ZFSet.pair r w ∈ le →
      (∃ q ∈ P, ZFSet.pair r q ∈ le ∧ ZFSet.pair c q ∈ τ) →
      ∀ N ∈ ZFSet.omega.{u}, ∃ u ∈ P, ZFSet.pair u r ∈ le ∧
        ∃ k ∈ ZFSet.omega.{u}, N ∈ k ∧
          ∃ c' ∈ finSeqsCkImg M, ZFSet.pair (ZFSet.pair t k) c' ∈ finSeqsSnocCkMap M ∧
            ∃ q' ∈ P, ZFSet.pair u q' ∈ le ∧ ZFSet.pair c' q' ∈ τ)

/-- `LaverForcesTree M P le p τ`: `p` forces `val G τ` to be a Laver tree (for nice `τ`). -/
def LaverForcesTree (M : Set ZFSet.{u}) [TransitiveModel M] (P le p τ : ZFSet.{u}) : Prop :=
  (∀ t ∈ finSeqs ZFSet.omega.{u}, ∀ c ∈ finSeqsCkImg M, ZFSet.pair t c ∈ finSeqsCkMap M →
    ∀ m ∈ dom t, ∀ c' ∈ finSeqsCkImg M, ZFSet.pair (ZFSet.pair t m) c' ∈ finSeqsRestrCkMap M →
      ∀ r ∈ P, ZFSet.pair r p ∈ le →
        (∃ q ∈ P, ZFSet.pair r q ∈ le ∧ ZFSet.pair c q ∈ τ) →
        ∃ u ∈ P, ZFSet.pair u r ∈ le ∧ ∃ q' ∈ P, ZFSet.pair u q' ∈ le ∧ ZFSet.pair c' q' ∈ τ) ∧
  (∀ r ∈ P, ZFSet.pair r p ∈ le →
    ∃ w ∈ P, ZFSet.pair w r ∈ le ∧ ∃ s ∈ finSeqs ZFSet.omega.{u}, LaverForcesStem M P le w τ s)

/-- `LaverForcesSub M P le p τ₁ τ₂`: `p` forces `val G τ₁ ⊆ val G τ₂` (for nice `τ₁, τ₂`). -/
def LaverForcesSub (M : Set ZFSet.{u}) [TransitiveModel M] (P le p τ₁ τ₂ : ZFSet.{u}) : Prop :=
  ∀ c ∈ finSeqsCkImg M, ∀ r ∈ P, ZFSet.pair r p ∈ le →
    (∃ q ∈ P, ZFSet.pair r q ∈ le ∧ ZFSet.pair c q ∈ τ₁) →
    ∃ u ∈ P, ZFSet.pair u r ∈ le ∧ ∃ q' ∈ P, ZFSet.pair u q' ∈ le ∧ ZFSet.pair c q' ∈ τ₂

private theorem pureDelta0_laverForcedIn (pIdx leIdx condIdx τIdx cIdx : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      LaverForcedIn (ρ pIdx) (ρ leIdx) (ρ condIdx) (ρ τIdx) (ρ cIdx)) :=
  PureDelta0.ball pIdx ((PureDelta0.pair_mem 0 (condIdx + 1) (leIdx + 1)).imp
    (PureDelta0.bex (pIdx + 1) ((PureDelta0.pair_mem 0 1 (leIdx + 2)).and
      (PureDelta0.bex (pIdx + 2) ((PureDelta0.pair_mem 1 0 (leIdx + 3)).and
        (PureDelta0.pair_mem (cIdx + 3) 0 (τIdx + 3)))))))

private theorem definable_laverForcesStem (M : Set ZFSet.{u}) [TransitiveModel M] :
    DefinablePred M (fun ρ => LaverForcesStem M (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4)) := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hFS : finSeqs ZFSet.omega.{u} ∈ M := finSeqs_mem_of_mem hW
  have hFSW : ZFSet.prod (finSeqs ZFSet.omega.{u}) ZFSet.omega.{u} ∈ M :=
    TransitiveModel.prod_mem hFS hW
  -- Indices: `0=P, 1=le, 2=w, 3=τ, 4=s, 5=FS, 6=ω, 7=CkImg, 8=CkMap, 9=FS×ω, 10=SnocCkMap`
  have hPart1 : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ c ∈ ρ 7, ZFSet.pair (ρ 4) c ∈ ρ 8 ∧ LaverForcedIn (ρ 0) (ρ 1) (ρ 2) (ρ 3) c) :=
    PureDelta0.bex 7 ((PureDelta0.pair_mem 5 0 9).and (pureDelta0_laverForcedIn 1 2 3 4 0))
  have hPart2 : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∀ t ∈ ρ 5, ∀ c ∈ ρ 7, ZFSet.pair t c ∈ ρ 8 → ∀ u ∈ ρ 0, ZFSet.pair u (ρ 2) ∈ ρ 1 →
        (∃ q ∈ ρ 0, ZFSet.pair u q ∈ ρ 1 ∧ ZFSet.pair c q ∈ ρ 3) → t ⊆ ρ 4 ∨ ρ 4 ⊆ t) :=
    PureDelta0.ball 5 (PureDelta0.ball 8 ((PureDelta0.pair_mem 1 0 10).imp
      (PureDelta0.ball 2 ((PureDelta0.pair_mem 0 5 4).imp
        ((PureDelta0.bex 3 ((PureDelta0.pair_mem 1 0 5).and (PureDelta0.pair_mem 2 0 7))).imp
          ((PureDelta0.subset 2 7).or (PureDelta0.subset 7 2)))))))
  have hPart3 : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∀ t ∈ ρ 5, ρ 4 ⊆ t → ∀ c ∈ ρ 7, ZFSet.pair t c ∈ ρ 8 →
        ∀ r ∈ ρ 0, ZFSet.pair r (ρ 2) ∈ ρ 1 →
          (∃ q ∈ ρ 0, ZFSet.pair r q ∈ ρ 1 ∧ ZFSet.pair c q ∈ ρ 3) →
          ∀ N ∈ ρ 6, ∃ u ∈ ρ 0, ZFSet.pair u r ∈ ρ 1 ∧ ∃ k ∈ ρ 6, N ∈ k ∧
            ∃ tk ∈ ρ 9, tk = ZFSet.pair t k ∧ ∃ c' ∈ ρ 7, ZFSet.pair tk c' ∈ ρ 10 ∧
              ∃ q' ∈ ρ 0, ZFSet.pair u q' ∈ ρ 1 ∧ ZFSet.pair c' q' ∈ ρ 3) :=
    PureDelta0.ball 5 ((PureDelta0.subset 5 0).imp (PureDelta0.ball 8
      ((PureDelta0.pair_mem 1 0 10).imp (PureDelta0.ball 2 ((PureDelta0.pair_mem 0 5 4).imp
        ((PureDelta0.bex 3 ((PureDelta0.pair_mem 1 0 5).and (PureDelta0.pair_mem 2 0 7))).imp
          (PureDelta0.ball 9 (PureDelta0.bex 4 ((PureDelta0.pair_mem 0 2 6).and
            (PureDelta0.bex 11 ((PureDelta0.mem 2 0).and
              (PureDelta0.bex 15 ((PureDelta0.isPair 6 1 0).and
                (PureDelta0.bex 14 ((PureDelta0.pair_mem 1 0 18).and
                  (PureDelta0.bex 8 ((PureDelta0.pair_mem 4 0 10).and
                    (PureDelta0.pair_mem 1 0 12))))))))))))))))))
  have hRaw := hPart1.and (hPart2.and hPart3)
  let rot : ℕ → ℕ
    | 0 => 1 | 1 => 2 | 2 => 3 | 3 => 4 | 4 => 5 | 5 => 0 | n => n
  have h0 := hRaw.toDefinablePred (M := M)
  have h1 := (h0.reindex rot).spec hFS
  have h2 := (h1.reindex rot).spec hW
  have h3 := (h2.reindex rot).spec (finSeqsCkImg_mem M)
  have h4 := (h3.reindex rot).spec (finSeqsCkMap_mem M)
  have h5 := (h4.reindex rot).spec hFSW
  have h6 := (h5.reindex rot).spec (finSeqsSnocCkMap_mem M)
  refine h6.of_iff fun ρ _ => ?_
  simp only [LaverForcesStem, Function.comp_apply, envCons_zero, envCons_succ, rot]
  refine and_congr_right fun _ => and_congr_right fun _ =>
    forall_congr' fun t => imp_congr_right fun ht => imp_congr_right fun _ =>
    forall_congr' fun c => imp_congr_right fun _ => imp_congr_right fun _ =>
    forall_congr' fun r => imp_congr_right fun _ => imp_congr_right fun _ =>
    imp_congr_right fun _ => forall_congr' fun N => imp_congr_right fun _ =>
    exists_congr fun u => and_congr_right fun _ => and_congr_right fun _ =>
    exists_congr fun k => and_congr_right fun hk => and_congr_right fun _ =>
    ⟨fun ⟨tk, _, hEq, rest⟩ => hEq ▸ rest,
      fun rest => ⟨ZFSet.pair t k, ZFSet.pair_mem_prod.mpr ⟨ht, hk⟩, rfl, rest⟩⟩

private theorem definable_laverForcesTree (M : Set ZFSet.{u}) [TransitiveModel M] :
    DefinablePred M (fun ρ => LaverForcesTree M (ρ 0) (ρ 1) (ρ 2) (ρ 3)) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hFS : finSeqs ZFSet.omega.{u} ∈ M := finSeqs_mem_of_mem hW
  have hFSW : ZFSet.prod (finSeqs ZFSet.omega.{u}) ZFSet.omega.{u} ∈ M :=
    TransitiveModel.prod_mem hFS hW
  -- Part 1: prefix closure (`0=P, 1=le, 2=p, 3=τ, 4=FS, 5=CkImg, 6=CkMap, 7=FS×ω, 8=RestrCkMap`).
  have hPrefRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∀ t ∈ ρ 4, ∀ c ∈ ρ 5, ZFSet.pair t c ∈ ρ 6 → ∀ m ∈ dom t,
        ∀ tm ∈ ρ 7, tm = ZFSet.pair t m → ∀ c' ∈ ρ 5, ZFSet.pair tm c' ∈ ρ 8 →
          ∀ r ∈ ρ 0, ZFSet.pair r (ρ 2) ∈ ρ 1 →
            (∃ q ∈ ρ 0, ZFSet.pair r q ∈ ρ 1 ∧ ZFSet.pair c q ∈ ρ 3) →
            ∃ u ∈ ρ 0, ZFSet.pair u r ∈ ρ 1 ∧ ∃ q' ∈ ρ 0, ZFSet.pair u q' ∈ ρ 1 ∧
              ZFSet.pair c' q' ∈ ρ 3) :=
    PureDelta0.ball 4 (PureDelta0.ball 6 ((PureDelta0.pair_mem 1 0 8).imp
      (PureDelta0.ball_dom 1 (PureDelta0.ball 10 ((PureDelta0.isPair 3 1 0).imp
        (PureDelta0.ball 9 ((PureDelta0.pair_mem 1 0 13).imp
          (PureDelta0.ball 5 ((PureDelta0.pair_mem 0 8 7).imp
            ((PureDelta0.bex 6 ((PureDelta0.pair_mem 1 0 8).and
              (PureDelta0.pair_mem 5 0 10))).imp
              (PureDelta0.bex 6 ((PureDelta0.pair_mem 0 1 8).and
                (PureDelta0.bex 7 ((PureDelta0.pair_mem 1 0 9).and
                  (PureDelta0.pair_mem 3 0 11)))))))))))))))
  let rot : ℕ → ℕ
    | 0 => 1 | 1 => 2 | 2 => 3 | 3 => 4 | 4 => 0 | n => n
  have hPrefDef : DefinablePred M (fun ρ =>
      ∀ t ∈ finSeqs ZFSet.omega.{u}, ∀ c ∈ finSeqsCkImg M, ZFSet.pair t c ∈ finSeqsCkMap M →
        ∀ m ∈ dom t, ∀ c' ∈ finSeqsCkImg M, ZFSet.pair (ZFSet.pair t m) c' ∈ finSeqsRestrCkMap M →
          ∀ r ∈ ρ 0, ZFSet.pair r (ρ 2) ∈ ρ 1 →
            (∃ q ∈ ρ 0, ZFSet.pair r q ∈ ρ 1 ∧ ZFSet.pair c q ∈ ρ 3) →
            ∃ u ∈ ρ 0, ZFSet.pair u r ∈ ρ 1 ∧ ∃ q' ∈ ρ 0, ZFSet.pair u q' ∈ ρ 1 ∧
              ZFSet.pair c' q' ∈ ρ 3) := by
    have h0 := hPrefRaw.toDefinablePred (M := M)
    have h1 := (h0.reindex rot).spec hFS
    have h2 := (h1.reindex rot).spec (finSeqsCkImg_mem M)
    have h3 := (h2.reindex rot).spec (finSeqsCkMap_mem M)
    have h4 := (h3.reindex rot).spec hFSW
    have h5 := (h4.reindex rot).spec (finSeqsRestrCkMap_mem M)
    refine h5.of_iff fun ρ _ => ?_
    simp only [Function.comp_apply, envCons_zero, envCons_succ, rot]
    refine forall_congr' fun t => imp_congr_right fun ht => forall_congr' fun c =>
      imp_congr_right fun _ => imp_congr_right fun _ => forall_congr' fun m =>
      imp_congr_right fun hm => ?_
    have hmW : m ∈ ZFSet.omega.{u} :=
      isOrdinal_omega.isTransitive _ (finSeqs_dom_mem_omega ht) hm
    exact ⟨fun h c' hc' hrc =>
        h (ZFSet.pair t m) (ZFSet.pair_mem_prod.mpr ⟨ht, hmW⟩) rfl c' hc' hrc,
      fun h tm _ hEq c' hc' hrc => h c' hc' (hEq ▸ hrc)⟩
  -- Part 2: dense existence of a stem (`0=P, 1=le, 2=p, 3=τ`).
  have hStemDef : DefinablePred M (fun ρ =>
      ∀ r ∈ ρ 0, ZFSet.pair r (ρ 2) ∈ ρ 1 →
        ∃ w ∈ ρ 0, ZFSet.pair w r ∈ ρ 1 ∧
          ∃ s ∈ finSeqs ZFSet.omega.{u}, LaverForcesStem M (ρ 0) (ρ 1) w (ρ 3) s) :=
    (DefinablePred.ball hTrans 0
      ((PureDelta0.pair_mem 0 3 2).toPureFormula.toDefinablePred.imp
        (DefinablePred.bex hTrans 1
          ((PureDelta0.pair_mem 0 1 3).toPureFormula.toDefinablePred.and
            (DefinablePred.bex_const hTrans hFS
              ((definable_laverForcesStem M).reindex
                (fun | 0 => 3 | 1 => 4 | 2 => 1 | 3 => 6 | _ => 0))))))).of_iff fun _ _ => by
      simp only [Function.comp_apply, envCons_zero, envCons_succ]
  exact (hPrefDef.and hStemDef).of_iff fun _ _ => Iff.rfl

private theorem definable_laverForcesSub (M : Set ZFSet.{u}) [TransitiveModel M] :
    DefinablePred M (fun ρ => LaverForcesSub M (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4)) := by
  have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      -- `0=CkImg, 1=P, 2=le, 3=p, 4=τ₁, 5=τ₂`
      ∀ c ∈ ρ 0, ∀ r ∈ ρ 1, ZFSet.pair r (ρ 3) ∈ ρ 2 →
        (∃ q ∈ ρ 1, ZFSet.pair r q ∈ ρ 2 ∧ ZFSet.pair c q ∈ ρ 4) →
        ∃ u ∈ ρ 1, ZFSet.pair u r ∈ ρ 2 ∧ ∃ q' ∈ ρ 1, ZFSet.pair u q' ∈ ρ 2 ∧
          ZFSet.pair c q' ∈ ρ 5) :=
    PureDelta0.ball 0 (PureDelta0.ball 2 ((PureDelta0.pair_mem 0 5 4).imp
      ((PureDelta0.bex 3 ((PureDelta0.pair_mem 1 0 5).and (PureDelta0.pair_mem 2 0 7))).imp
        (PureDelta0.bex 3 ((PureDelta0.pair_mem 0 1 5).and
          (PureDelta0.bex 4 ((PureDelta0.pair_mem 1 0 6).and (PureDelta0.pair_mem 3 0 9))))))))
  exact (hRaw.toDefinablePred.spec (finSeqsCkImg_mem M)).of_iff fun _ _ => by
    simp only [LaverForcesSub, envCons_zero, envCons_succ]

/-- `PureDelta0` predicate for `z = opairName ∅ a b` (indices `zIdx, aIdx, bIdx, zeroIdx`). -/
private theorem lm_pureDelta0_isOpairName0 (zIdx aIdx bIdx zeroIdx : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ρ zIdx = opairName (ρ zeroIdx) (ρ aIdx) (ρ bIdx)) := by
  have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ u₁ ∈ ρ zIdx, ∃ u₂ ∈ ρ zIdx, (∀ x ∈ ρ zIdx, x = u₁ ∨ x = u₂) ∧
        ∃ s₁ ∈ dom (ρ zIdx), u₁ = ZFSet.pair s₁ (ρ zeroIdx) ∧
          (∀ y ∈ s₁, y = ZFSet.pair (ρ aIdx) (ρ zeroIdx)) ∧
          ZFSet.pair (ρ aIdx) (ρ zeroIdx) ∈ s₁ ∧
        ∃ s₂ ∈ dom (ρ zIdx), u₂ = ZFSet.pair s₂ (ρ zeroIdx) ∧
          (∀ y ∈ s₂, y = ZFSet.pair (ρ aIdx) (ρ zeroIdx) ∨ y = ZFSet.pair (ρ bIdx) (ρ zeroIdx)) ∧
          ZFSet.pair (ρ aIdx) (ρ zeroIdx) ∈ s₂ ∧ ZFSet.pair (ρ bIdx) (ρ zeroIdx) ∈ s₂) :=
    PureDelta0.bex zIdx (PureDelta0.bex (zIdx + 1)
      ((PureDelta0.ball (zIdx + 2) ((PureDelta0.eq 0 2).or (PureDelta0.eq 0 1))).and
        (PureDelta0.bex_dom (zIdx + 2)
          ((PureDelta0.isPair 0 (zeroIdx + 3) 2).and
            ((PureDelta0.ball 0 (PureDelta0.isPair (aIdx + 4) (zeroIdx + 4) 0)).and
              ((PureDelta0.pair_mem (aIdx + 3) (zeroIdx + 3) 0).and
                (PureDelta0.bex_dom (zIdx + 3)
                  ((PureDelta0.isPair 0 (zeroIdx + 4) 2).and
                    ((PureDelta0.ball 0 ((PureDelta0.isPair (aIdx + 5) (zeroIdx + 5) 0).or
                        (PureDelta0.isPair (bIdx + 5) (zeroIdx + 5) 0))).and
                      ((PureDelta0.pair_mem (aIdx + 4) (zeroIdx + 4) 0).and
                        (PureDelta0.pair_mem (bIdx + 4) (zeroIdx + 4) 0)))))))))))
  refine hRaw.of_iff fun ρ => ⟨?_, ?_⟩
  · rintro ⟨u₁, hu₁, u₂, hu₂, hAll, s₁, _, rfl, hs₁All, hs₁a, s₂, _, rfl, hs₂All, hs₂a, hs₂b⟩
    have hs₁Eq : s₁ = upairName (ρ zeroIdx) (ρ aIdx) (ρ aIdx) := ZFSet.ext fun y => by
      rw [upairName, ZFSet.mem_pair]
      exact ⟨fun hy => Or.inl (hs₁All y hy), fun h => h.elim (· ▸ hs₁a) (· ▸ hs₁a)⟩
    have hs₂Eq : s₂ = upairName (ρ zeroIdx) (ρ aIdx) (ρ bIdx) := ZFSet.ext fun y => by
      rw [upairName, ZFSet.mem_pair]
      exact ⟨hs₂All y, fun h => h.elim (· ▸ hs₂a) (· ▸ hs₂b)⟩
    ext x; rw [opairName, upairName, ZFSet.mem_pair, ← hs₁Eq, ← hs₂Eq]
    exact ⟨hAll x, fun h => h.elim (· ▸ hu₁) (· ▸ hu₂)⟩
  · intro hEq; rw [hEq]
    let s₁ := upairName (ρ zeroIdx) (ρ aIdx) (ρ aIdx)
    let s₂ := upairName (ρ zeroIdx) (ρ aIdx) (ρ bIdx)
    have h1 : ZFSet.pair s₁ (ρ zeroIdx) ∈ opairName (ρ zeroIdx) (ρ aIdx) (ρ bIdx) :=
      ZFSet.mem_pair.mpr (Or.inl rfl)
    have h2 : ZFSet.pair s₂ (ρ zeroIdx) ∈ opairName (ρ zeroIdx) (ρ aIdx) (ρ bIdx) :=
      ZFSet.mem_pair.mpr (Or.inr rfl)
    refine ⟨_, h1, _, h2, fun x hx => ZFSet.mem_pair.mp hx,
      s₁, mem_dom.mpr ⟨_, h1⟩, rfl,
      fun y hy => (ZFSet.mem_pair.mp hy).elim id id, ZFSet.mem_pair.mpr (Or.inl rfl),
      s₂, mem_dom.mpr ⟨_, h2⟩, rfl,
      fun y hy => ZFSet.mem_pair.mp hy, ZFSet.mem_pair.mpr (Or.inl rfl),
      ZFSet.mem_pair.mpr (Or.inr rfl)⟩

/-- Stage `Q_P` name for Laver forcing over `(P, le)` (with top element `∅`). -/
noncomputable def laverStageQP (M : Set ZFSet.{u}) [TransitiveModel M] (P le : ZFSet.{u}) :
    ZFSet.{u} :=
  ZFSet.sep (fun z => ∃ τ ∈ laverNiceB M P le, ∃ p ∈ P,
    z = ZFSet.pair τ p ∧ LaverForcesTree M P le p τ) (ZFSet.prod (laverNiceB M P le) P)

/-- Ambient set of all `opairName ∅ τ₁ τ₂` for `τ₁, τ₂ ∈ B`. -/
noncomputable def opairNameAmbient (M : Set ZFSet.{u}) [TransitiveModel M]
    (B : ZFSet.{u}) : ZFSet.{u} :=
  let s0 : ZFSet.{u} := {∅}
  TransitiveModel.powersetIn M (ZFSet.prod (TransitiveModel.powersetIn M (ZFSet.prod B s0)) s0)

private theorem opairNameAmbient_mem {M : Set ZFSet.{u}} [TransitiveModel M] {B : ZFSet.{u}}
    (hBM : B ∈ M) : opairNameAmbient M B ∈ M := by
  have h0M : (∅ : ZFSet.{u}) ∈ M := TransitiveModel.empty_mem M
  have hs0M : ({∅} : ZFSet.{u}) ∈ M := TransitiveModel.singleton_mem h0M
  exact TransitiveModel.powersetIn_mem (TransitiveModel.prod_mem
    (TransitiveModel.powersetIn_mem (TransitiveModel.prod_mem hBM hs0M)) hs0M)

private theorem opairName_mem_ambient {M : Set ZFSet.{u}} [TransitiveModel M]
    {B τ₁ τ₂ : ZFSet.{u}} (hBM : B ∈ M) (h1 : τ₁ ∈ B) (h2 : τ₂ ∈ B) :
    opairName (∅ : ZFSet.{u}) τ₁ τ₂ ∈ opairNameAmbient M B := by
  have hTrans := TransitiveModel.trans (M := M)
  have h0M : (∅ : ZFSet.{u}) ∈ M := TransitiveModel.empty_mem M
  have hs0M : ({∅} : ZFSet.{u}) ∈ M := TransitiveModel.singleton_mem h0M
  have h1M := hTrans hBM h1; have h2M := hTrans hBM h2
  have hu1 : upairName ∅ τ₁ τ₁ ∈ TransitiveModel.powersetIn M (ZFSet.prod B {∅}) :=
    (TransitiveModel.mem_powersetIn (TransitiveModel.prod_mem hBM hs0M)).mpr
      ⟨TransitiveModel.upair_mem (TransitiveModel.pair_mem h1M h0M)
        (TransitiveModel.pair_mem h1M h0M),
        fun z hz => by
          rcases ZFSet.mem_pair.mp hz with rfl | rfl <;>
            exact ZFSet.pair_mem_prod.mpr ⟨h1, ZFSet.mem_singleton.mpr rfl⟩⟩
  have hu2 : upairName ∅ τ₁ τ₂ ∈ TransitiveModel.powersetIn M (ZFSet.prod B {∅}) :=
    (TransitiveModel.mem_powersetIn (TransitiveModel.prod_mem hBM hs0M)).mpr
      ⟨TransitiveModel.upair_mem (TransitiveModel.pair_mem h1M h0M)
        (TransitiveModel.pair_mem h2M h0M),
        fun z hz => by
          rcases ZFSet.mem_pair.mp hz with rfl | rfl
          · exact ZFSet.pair_mem_prod.mpr ⟨h1, ZFSet.mem_singleton.mpr rfl⟩
          · exact ZFSet.pair_mem_prod.mpr ⟨h2, ZFSet.mem_singleton.mpr rfl⟩⟩
  refine (TransitiveModel.mem_powersetIn (TransitiveModel.prod_mem
    (TransitiveModel.powersetIn_mem (TransitiveModel.prod_mem hBM hs0M)) hs0M)).mpr
    ⟨opairName_mem h0M h1M h2M, fun z hz => ?_⟩
  rcases ZFSet.mem_pair.mp hz with rfl | rfl
  · exact ZFSet.pair_mem_prod.mpr ⟨hu1, ZFSet.mem_singleton.mpr rfl⟩
  · exact ZFSet.pair_mem_prod.mpr ⟨hu2, ZFSet.mem_singleton.mpr rfl⟩

/-- Stage `Q_le` name for Laver forcing over `(P, le)` (with top element `∅`). -/
noncomputable def laverStageQle (M : Set ZFSet.{u}) [TransitiveModel M] (P le : ZFSet.{u}) :
    ZFSet.{u} :=
  ZFSet.sep (fun z => ∃ τ₁ ∈ laverNiceB M P le, ∃ τ₂ ∈ laverNiceB M P le, ∃ p ∈ P,
    z = ZFSet.pair (opairName (∅ : ZFSet.{u}) τ₁ τ₂) p ∧
    LaverForcesTree M P le p τ₁ ∧ LaverForcesTree M P le p τ₂ ∧
    LaverForcesSub M P le p τ₁ τ₂)
    (ZFSet.prod (opairNameAmbient M (laverNiceB M P le)) P)

theorem laverStageQP_mem {M : Set ZFSet.{u}} [TransitiveModel M] {P le : ZFSet.{u}}
    (hPM : P ∈ M) (hleM : le ∈ M) : laverStageQP M P le ∈ M := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hBM := laverNiceB_mem hPM hleM
  have hFT := ((definable_laverForcesTree M).spec hPM).spec hleM
  have hD1 : Definable1 M (fun z => ∃ τ ∈ laverNiceB M P le, ∃ p ∈ P,
      z = ZFSet.pair τ p ∧ LaverForcesTree M P le p τ) :=
    (DefinablePred.bex_const hTrans hBM (DefinablePred.bex_const hTrans hPM
      ((Delta0Pred.isPair hTrans hNe 1 0 2).toDefinable.and
        (hFT.reindex (fun | 0 => 0 | _ => 1))))).of_iff fun _ _ => by
      simp only [Function.comp_apply, envCons_zero, envCons_succ]
  exact TransitiveModel.sep_mem_of_definable hD1 (TransitiveModel.prod_mem hBM hPM)

theorem laverStageQle_mem {M : Set ZFSet.{u}} [TransitiveModel M] {P le : ZFSet.{u}}
    (hPM : P ∈ M) (hleM : le ∈ M) : laverStageQle M P le ∈ M := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have h0M : (∅ : ZFSet.{u}) ∈ M := TransitiveModel.empty_mem M
  have hBM := laverNiceB_mem hPM hleM
  have hAmbM := opairNameAmbient_mem hBM
  have hFT := ((definable_laverForcesTree M).spec hPM).spec hleM
  have hFS := ((definable_laverForcesSub M).spec hPM).spec hleM
  have hOp := ((lm_pureDelta0_isOpairName0 0 1 2 3).toDefinablePred.reindex
    (fun | 0 => 1 | 1 => 2 | 2 => 3 | _ => 0)).spec h0M
  have hD1 : Definable1 M (fun z => ∃ τ₁ ∈ laverNiceB M P le, ∃ τ₂ ∈ laverNiceB M P le, ∃ p ∈ P,
      (∃ o ∈ opairNameAmbient M (laverNiceB M P le),
        o = opairName (∅ : ZFSet.{u}) τ₁ τ₂ ∧ z = ZFSet.pair o p) ∧
      LaverForcesTree M P le p τ₁ ∧ LaverForcesTree M P le p τ₂ ∧
      LaverForcesSub M P le p τ₁ τ₂) :=
    (DefinablePred.bex_const hTrans hBM (DefinablePred.bex_const hTrans hBM
      (DefinablePred.bex_const hTrans hPM
        ((DefinablePred.bex_const hTrans hAmbM
            ((hOp.reindex (fun | 0 => 0 | 1 => 3 | _ => 2)).and
              (Delta0Pred.isPair hTrans hNe 0 1 4).toDefinable)).and
          ((hFT.reindex (fun | 0 => 0 | _ => 2)).and
            ((hFT.reindex (fun | 0 => 0 | _ => 1)).and
              (hFS.reindex (fun | 0 => 0 | 1 => 2 | _ => 1)))))))).of_iff fun _ _ => by
      simp only [Function.comp_apply, envCons_zero, envCons_succ]
  refine TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => ?_)
    (TransitiveModel.prod_mem hAmbM hPM)
  refine exists_congr fun τ₁ => and_congr_right fun h1 => exists_congr fun τ₂ =>
    and_congr_right fun h2 => exists_congr fun p => and_congr_right fun _ =>
    and_congr ⟨fun ⟨o, _, hEq, hz⟩ => hEq ▸ hz,
      fun hz => ⟨opairName ∅ τ₁ τ₂, opairName_mem_ambient hBM h1 h2, rfl, hz⟩⟩ Iff.rfl

theorem definable_laverStageQP (M : Set ZFSet.{u}) [TransitiveModel M] :
    DefinablePred M (fun ρ => ρ 2 = laverStageQP M (ρ 0) (ρ 1)) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hBDef := definable_laverNiceB M
  have hFT := definable_laverForcesTree M
  -- `z ∈ laverStageQP M P le ↔ ∃ B ∈ M, B = laverNiceB M P le ∧ ∃ τ ∈ B, ∃ p ∈ P, z = (τ, p) ∧ ...`
  have hMemQP : DefinablePred M (fun ρ => ρ 0 ∈ laverStageQP M (ρ 1) (ρ 2)) :=
    (DefinablePred.ex ((hBDef.reindex (fun | 0 => 2 | 1 => 3 | _ => 0)).and
      (DefinablePred.bex hTrans 0 (DefinablePred.bex hTrans 3
        ((Delta0Pred.isPair hTrans hNe 1 0 3).toDefinable.and
          (hFT.reindex (fun | 0 => 4 | 1 => 5 | 2 => 0 | _ => 1))))))).of_iff fun ρ hρ => by
      simp only [Function.comp_apply, envCons_zero, envCons_succ, laverStageQP, ZFSet.mem_sep]
      constructor
      · rintro ⟨B, _, rfl, τ, hτ, p, hp, hEq, hF⟩
        exact ⟨hEq ▸ ZFSet.pair_mem_prod.mpr ⟨hτ, hp⟩, τ, hτ, p, hp, hEq, hF⟩
      · rintro ⟨_, τ, hτ, p, hp, hEq, hF⟩
        exact ⟨laverNiceB M (ρ 1) (ρ 2), laverNiceB_mem (hρ 1) (hρ 2), rfl, τ, hτ, p, hp, hEq, hF⟩
  refine (DefinablePred.all ((PureDelta0.mem 0 3).toPureFormula.toDefinablePred.iff
    (hMemQP.reindex (fun | 0 => 0 | 1 => 1 | _ => 2)))).of_iff fun ρ hρ => ?_
  simp only [Function.comp_apply, envCons_zero, envCons_succ]
  constructor
  · intro hAll; ext z; constructor
    · intro hz; exact (hAll z (hTrans (hρ 2) hz)).mp hz
    · intro hz; exact (hAll z (hTrans (laverStageQP_mem (hρ 0) (hρ 1)) hz)).mpr hz
  · rintro hEq z _; rw [hEq]

theorem definable_laverStageQle (M : Set ZFSet.{u}) [TransitiveModel M] :
    DefinablePred M (fun ρ => ρ 2 = laverStageQle M (ρ 0) (ρ 1)) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have h0M : (∅ : ZFSet.{u}) ∈ M := TransitiveModel.empty_mem M
  have hBDef := definable_laverNiceB M
  have hFT := definable_laverForcesTree M
  have hFS := definable_laverForcesSub M
  have hOp := ((lm_pureDelta0_isOpairName0 0 1 2 3).toDefinablePred.reindex
    (fun | 0 => 1 | 1 => 2 | 2 => 3 | _ => 0)).spec h0M
  have hMemQle : DefinablePred M (fun ρ => ρ 0 ∈ laverStageQle M (ρ 1) (ρ 2)) :=
    (DefinablePred.ex ((hBDef.reindex (fun | 0 => 2 | 1 => 3 | _ => 0)).and
      (DefinablePred.bex hTrans 0 (DefinablePred.bex hTrans 1 (DefinablePred.bex hTrans 4
        ((DefinablePred.ex ((hOp.reindex (fun | 0 => 0 | 1 => 3 | _ => 2)).and
            (Delta0Pred.isPair hTrans hNe 0 1 5).toDefinable)).and
          ((hFT.reindex (fun | 0 => 5 | 1 => 6 | 2 => 0 | _ => 2)).and
            ((hFT.reindex (fun | 0 => 5 | 1 => 6 | 2 => 0 | _ => 1)).and
              (hFS.reindex (fun | 0 => 5 | 1 => 6 | 2 => 0 | 3 => 2 | _ => 1)))))))))).of_iff
      fun ρ hρ => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ, laverStageQle, ZFSet.mem_sep]
        constructor
        · rintro ⟨B, _, rfl, τ₁, h1, τ₂, h2, p, hp, ⟨o, _, rfl, hEq⟩, hF1, hF2, hSub⟩
          exact ⟨hEq ▸ ZFSet.pair_mem_prod.mpr ⟨opairName_mem_ambient (laverNiceB_mem (hρ 1) (hρ 2))
            h1 h2, hp⟩, τ₁, h1, τ₂, h2, p, hp, hEq, hF1, hF2, hSub⟩
        · rintro ⟨_, τ₁, h1, τ₂, h2, p, hp, hEq, hF1, hF2, hSub⟩
          have hBM := laverNiceB_mem (hρ 1) (hρ 2)
          exact ⟨laverNiceB M (ρ 1) (ρ 2), hBM, rfl, τ₁, h1, τ₂, h2, p, hp,
            ⟨opairName ∅ τ₁ τ₂, opairName_mem h0M (hTrans hBM h1) (hTrans hBM h2), rfl, hEq⟩,
            hF1, hF2, hSub⟩
  refine (DefinablePred.all ((PureDelta0.mem 0 3).toPureFormula.toDefinablePred.iff
    (hMemQle.reindex (fun | 0 => 0 | 1 => 1 | _ => 2)))).of_iff fun ρ hρ => ?_
  simp only [Function.comp_apply, envCons_zero, envCons_succ]
  constructor
  · intro hAll; ext z; constructor
    · intro hz; exact (hAll z (hTrans (hρ 2) hz)).mp hz
    · intro hz; exact (hAll z (hTrans (laverStageQle_mem (hρ 0) (hρ 1)) hz)).mpr hz
  · rintro hEq z _; rw [hEq]

/-- Helper: valuation of any nice name `τ ∈ laverNiceB M P.P P.le` under `G`. -/
private theorem mem_val_laverNiceB {M : Set ZFSet.{u}} [TransitiveModel M]
    (P : ForcingPoset M) (hOne : P.one = ∅) {G : Set ZFSet.{u}} (hG : IsGeneric P G)
    {τ : ZFSet.{u}} (hτB : τ ∈ laverNiceB M P.P P.le) {x : ZFSet.{u}} :
    x ∈ val G τ ↔ x ∈ finSeqs ZFSet.omega.{u} ∧
      ∃ q ∈ G, ZFSet.pair (check (∅ : ZFSet.{u}) x) q ∈ τ := by
  have hSub := ((mem_laverNiceB P.P_mem).mp hτB).2.1
  have h0G : (∅ : ZFSet.{u}) ∈ G := hOne ▸ hG.one_mem
  rw [mem_val]
  constructor
  · rintro ⟨c, q, hcq, hqG, rfl⟩
    obtain ⟨hcImg, _⟩ := ZFSet.pair_mem_prod.mp (hSub hcq)
    obtain ⟨s, hsFS, rfl⟩ := mem_finSeqsCkImg.mp hcImg
    rw [val_check h0G s]
    exact ⟨hsFS, q, hqG, hcq⟩
  · rintro ⟨hxFS, q, hqG, hcq⟩
    exact ⟨check ∅ x, q, hcq, hqG, val_check h0G x⟩

/-- Helper: `LaverForcedIn` characterizes forcing membership for nice names. -/
private theorem laverForcedIn_iff_forall_generic {M : CTM.{u}} (P : ForcingPoset M.carrier)
    (hOne : P.one = ∅) {p τ s : ZFSet.{u}} (hp : p ∈ P.P)
    (hτB : τ ∈ laverNiceB M.carrier P.P P.le) (hs : s ∈ finSeqs ZFSet.omega.{u}) :
    LaverForcedIn P.P P.le p τ (check (∅ : ZFSet.{u}) s) ↔
      ∀ (G : Set ZFSet.{u}), IsGeneric P G → p ∈ G → s ∈ val G τ := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have hτM := ((mem_laverNiceB P.P_mem).mp hτB).1
  have hsM := hTrans (finSeqs_mem_of_mem TransitiveModel.omega_mem) hs
  have hCkM := check_mem (TransitiveModel.empty_mem M.carrier) hsM
  constructor
  · intro hF G hG hpG
    let D := ZFSet.sep (fun u => ∃ q ∈ P.P, P.Le u q ∧ ZFSet.pair (check ∅ s) q ∈ τ) P.P
    have hDM : D ∈ M.carrier := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ q ∈ ρ 1, ZFSet.pair (ρ 0) q ∈ ρ 2 ∧ ZFSet.pair (ρ 3) q ∈ ρ 4) :=
        PureDelta0.bex 1 ((PureDelta0.pair_mem 1 0 3).and (PureDelta0.pair_mem 4 0 5))
      exact TransitiveModel.sep_mem_of_definable ((hRaw.toDefinable1 (M := M.carrier)
        [P.P, P.le, check ∅ s, τ] fun z hz => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl | rfl | rfl
          · exact P.P_mem
          · exact P.le_mem
          · exact hCkM
          · exact hτM).of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
          List.getD_cons_succ]; rfl) P.P_mem
    have hDense : P.IsDenseBelow p D := fun r hrP hrp => by
      obtain ⟨u, huP, hur, q, hqP, huq, hcq⟩ := hF r hrP hrp
      exact ⟨u, ZFSet.mem_sep.mpr ⟨huP, q, hqP, huq, hcq⟩, hur⟩
    obtain ⟨u, huG, huD, _⟩ := hG.meets_denseBelow hpG hDM hDense
    obtain ⟨_, q, hqP, huq, hcq⟩ := ZFSet.mem_sep.mp huD
    exact (mem_val_laverNiceB P hOne hG hτB).mpr ⟨hs, q, hG.upward huG hqP huq, hcq⟩
  · intro hAll r hrP hrp
    obtain ⟨G, hG, hrG⟩ := exists_generic M P hrP
    have hpG : p ∈ G := hG.upward hrG hp hrp
    obtain ⟨_, q, hqG, hcq⟩ := (mem_val_laverNiceB P hOne hG hτB).mp (hAll G hG hpG)
    obtain ⟨u, huG, hur, huq⟩ := hG.directed hrG hqG
    exact ⟨u, hG.subset huG, hur, q, hG.subset hqG, huq, hcq⟩

/-- Helper: `LaverForcesStem` characterizes forcing `IsLaverStem (val G τ) s` for nice `τ`. -/
private theorem laverForcesStem_iff_forall_generic {M : CTM.{u}} (P : ForcingPoset M.carrier)
    (hOne : P.one = ∅) {w τ s : ZFSet.{u}} (hw : w ∈ P.P)
    (hτB : τ ∈ laverNiceB M.carrier P.P P.le) (hs : s ∈ finSeqs ZFSet.omega.{u}) :
    LaverForcesStem M.carrier P.P P.le w τ s ↔
      ∀ (G : Set ZFSet.{u}), IsGeneric P G → w ∈ G → IsLaverStem (val G τ) s := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have hW : ZFSet.omega.{u} ∈ M.carrier := TransitiveModel.omega_mem
  have hFS : finSeqs ZFSet.omega.{u} ∈ M.carrier := finSeqs_mem_of_mem hW
  have hτM := ((mem_laverNiceB P.P_mem).mp hτB).1
  constructor
  · rintro ⟨⟨cs, hcsImg, hscs, hFs⟩, hComp, hBranch⟩ G hG hwG
    have hcsEq : cs = check ∅ s := (pair_mem_finSeqsCkMap.mp hscs).2
    refine ⟨(laverForcedIn_iff_forall_generic P hOne hw hτB hs).mp (hcsEq ▸ hFs) G hG hwG,
      fun t ht => ?_, fun t ht hst N hNW => ?_⟩
    · obtain ⟨htFS, q, hqG, hcq⟩ := (mem_val_laverNiceB P hOne hG hτB).mp ht
      obtain ⟨u, huG, huw, huq⟩ := hG.directed hwG hqG
      exact hComp t htFS _ (mem_finSeqsCkImg.mpr ⟨t, htFS, rfl⟩)
        (pair_mem_finSeqsCkMap.mpr ⟨htFS, rfl⟩) u (hG.subset huG) huw ⟨q, hG.subset hqG, huq, hcq⟩
    · obtain ⟨htFS, q, hqG, hcq⟩ := (mem_val_laverNiceB P hOne hG hτB).mp ht
      obtain ⟨r₀, hr₀G, hr₀w, hr₀q⟩ := hG.directed hwG hqG
      have htM := hTrans hFS htFS; have hNM := hTrans hW hNW
      let D := ZFSet.sep (fun u => ∃ k ∈ ZFSet.omega.{u}, N ∈ k ∧
        ∃ tk ∈ ZFSet.prod (finSeqs ZFSet.omega.{u}) ZFSet.omega.{u}, tk = ZFSet.pair t k ∧
        ∃ c' ∈ finSeqsCkImg M.carrier, ZFSet.pair tk c' ∈ finSeqsSnocCkMap M.carrier ∧
          ∃ q' ∈ P.P, P.Le u q' ∧ ZFSet.pair c' q' ∈ τ) P.P
      have hDM : D ∈ M.carrier := by
        have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
            -- `0=u, 1=ω, 2=N, 3=FS×ω, 4=t, 5=CkImg, 6=SnocCkMap, 7=P, 8=le, 9=τ`
            ∃ k ∈ ρ 1, ρ 2 ∈ k ∧ ∃ tk ∈ ρ 3, tk = ZFSet.pair (ρ 4) k ∧
              ∃ c' ∈ ρ 5, ZFSet.pair tk c' ∈ ρ 6 ∧
                ∃ q' ∈ ρ 7, ZFSet.pair (ρ 0) q' ∈ ρ 8 ∧ ZFSet.pair c' q' ∈ ρ 9) :=
          PureDelta0.bex 1 ((PureDelta0.mem 3 0).and (PureDelta0.bex 4
            ((PureDelta0.isPair 6 1 0).and (PureDelta0.bex 7 ((PureDelta0.pair_mem 1 0 9).and
              (PureDelta0.bex 10 ((PureDelta0.pair_mem 4 0 12).and
                (PureDelta0.pair_mem 1 0 13))))))))
        exact TransitiveModel.sep_mem_of_definable ((hRaw.toDefinable1 (M := M.carrier)
          [ZFSet.omega.{u}, N, ZFSet.prod (finSeqs ZFSet.omega.{u}) ZFSet.omega.{u}, t,
            finSeqsCkImg M.carrier, finSeqsSnocCkMap M.carrier, P.P, P.le, τ] fun z hz => by
            simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
            rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
            · exact hW
            · exact hNM
            · exact TransitiveModel.prod_mem hFS hW
            · exact htM
            · exact finSeqsCkImg_mem M.carrier
            · exact finSeqsSnocCkMap_mem M.carrier
            · exact P.P_mem
            · exact P.le_mem
            · exact hτM).of_iff fun _ _ => by
          simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
            List.getD_cons_succ]; rfl) P.P_mem
      have hDense : P.IsDenseBelow r₀ D := fun r hrP hrr₀ => by
        obtain ⟨u, huP, hur, k, hkW, hNk, c', hc'Img, hSn, q', hq'P, huq', hc'q'⟩ :=
          hBranch t htFS hst _ (mem_finSeqsCkImg.mpr ⟨t, htFS, rfl⟩)
            (pair_mem_finSeqsCkMap.mpr ⟨htFS, rfl⟩) r hrP (hrr₀.trans hr₀w)
            ⟨q, hG.subset hqG, hrr₀.trans hr₀q, hcq⟩ N hNW
        exact ⟨u, ZFSet.mem_sep.mpr ⟨huP, k, hkW, hNk, ZFSet.pair t k,
          ZFSet.pair_mem_prod.mpr ⟨htFS, hkW⟩, rfl, c', hc'Img, hSn, q', hq'P, huq', hc'q'⟩, hur⟩
      obtain ⟨u, huG, huD, _⟩ := hG.meets_denseBelow hr₀G hDM hDense
      obtain ⟨_, k, hkW, hNk, tk, _, rfl, c', _, hSn, q', hq'P, huq', hc'q'⟩ := ZFSet.mem_sep.mp huD
      have hc'Eq : c' = check ∅ (snoc t k) := (pair_mem_finSeqsSnocCkMap.mp hSn).2.2
      exact ⟨k, hkW, hNk, (mem_val_laverNiceB P hOne hG hτB).mpr
        ⟨snoc_mem_finSeqs htFS hkW, q', hG.upward huG hq'P huq', hc'Eq ▸ hc'q'⟩⟩
  · intro hAll
    refine ⟨⟨check ∅ s, mem_finSeqsCkImg.mpr ⟨s, hs, rfl⟩,
        pair_mem_finSeqsCkMap.mpr ⟨hs, rfl⟩,
        (laverForcedIn_iff_forall_generic P hOne hw hτB hs).mpr fun G hG hwG => (hAll G hG hwG).1⟩,
      fun t htFS c _ htc u huP huw ⟨q, hqP, huq, hcq⟩ => ?_,
      fun t htFS hst c _ htc r hrP hrw ⟨q, hqP, hrq, hcq⟩ N hNW => ?_⟩
    · have hcEq := (pair_mem_finSeqsCkMap.mp htc).2
      obtain ⟨G, hG, huG⟩ := exists_generic M P huP
      have htVal : t ∈ val G τ := (mem_val_laverNiceB P hOne hG hτB).mpr
        ⟨htFS, q, hG.upward huG hqP huq, hcEq ▸ hcq⟩
      exact (hAll G hG (hG.upward huG hw huw)).2.1 t htVal
    · have hcEq := (pair_mem_finSeqsCkMap.mp htc).2
      obtain ⟨G, hG, hrG⟩ := exists_generic M P hrP
      have htVal : t ∈ val G τ := (mem_val_laverNiceB P hOne hG hτB).mpr
        ⟨htFS, q, hG.upward hrG hqP hrq, hcEq ▸ hcq⟩
      obtain ⟨k, hkW, hNk, hsnVal⟩ := (hAll G hG (hG.upward hrG hw hrw)).2.2 t htVal hst N hNW
      obtain ⟨_, q', hq'G, hcq'⟩ := (mem_val_laverNiceB P hOne hG hτB).mp hsnVal
      obtain ⟨u, huG, hur, huq'⟩ := hG.directed hrG hq'G
      exact ⟨u, hG.subset huG, hur, k, hkW, hNk, check ∅ (snoc t k),
        mem_finSeqsCkImg.mpr ⟨_, snoc_mem_finSeqs htFS hkW, rfl⟩,
        pair_mem_finSeqsSnocCkMap.mpr ⟨htFS, hkW, rfl⟩, q', hG.subset hq'G, huq', hcq'⟩

/-- `LaverForcesTree` characterizes forcing `IsLaverTree M[G] (val G τ)` for nice `τ`. -/
private theorem laverForcesTree_iff_forall_generic {M : CTM.{u}} (P : ForcingPoset M.carrier)
    (hOne : P.one = ∅) {p τ : ZFSet.{u}} (hp : p ∈ P.P)
    (hτB : τ ∈ laverNiceB M.carrier P.P P.le) :
    LaverForcesTree M.carrier P.P P.le p τ ↔
      ∀ (G : Set ZFSet.{u}) (hG : IsGeneric P G), p ∈ G →
        IsLaverTree (M.extend P hG).carrier (val G τ) := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have hW : ZFSet.omega.{u} ∈ M.carrier := TransitiveModel.omega_mem
  have hFS : finSeqs ZFSet.omega.{u} ∈ M.carrier := finSeqs_mem_of_mem hW
  have hτM := ((mem_laverNiceB P.P_mem).mp hτB).1
  have hτName : IsName P.P τ := by
    rw [isName_iff]; intro z hz
    obtain ⟨c, hcImg, q, hqP, rfl⟩ := ZFSet.mem_prod.mp (((mem_laverNiceB P.P_mem).mp hτB).2.1 hz)
    obtain ⟨s, _, rfl⟩ := mem_finSeqsCkImg.mp hcImg
    exact ⟨_, q, rfl, hqP, isName_check (hOne ▸ P.one_mem_P) s⟩
  constructor
  · rintro ⟨hPref, hStemD⟩ G hG hpG
    refine ⟨⟨τ, hτM, hτName, rfl⟩, fun x hx => ((mem_val_laverNiceB P hOne hG hτB).mp hx).1,
      fun t ht m hm => ?_, ?_⟩
    · obtain ⟨htFS, q, hqG, hcq⟩ := (mem_val_laverNiceB P hOne hG hτB).mp ht
      obtain ⟨r₀, hr₀G, hr₀p, hr₀q⟩ := hG.directed hpG hqG
      have hO := isOrdinal_omega.mem (finSeqs_dom_mem_omega htFS)
      have hmW := isOrdinal_omega.isTransitive _ (finSeqs_dom_mem_omega htFS) hm
      have hrFS := restrict_mem_finSeqs htFS (fun _ hx => hO.isTransitive _ hm hx) hmW
      have hF : LaverForcedIn P.P P.le r₀ τ (check ∅ (restrict t m)) := fun r hrP hrr₀ =>
        hPref t htFS _ (mem_finSeqsCkImg.mpr ⟨t, htFS, rfl⟩)
          (pair_mem_finSeqsCkMap.mpr ⟨htFS, rfl⟩) m hm _ (mem_finSeqsCkImg.mpr ⟨_, hrFS, rfl⟩)
          (pair_mem_finSeqsRestrCkMap.mpr ⟨htFS, hm, rfl⟩) r hrP (P.le_trans hrr₀ hr₀p)
          ⟨q, hG.subset hqG, P.le_trans hrr₀ hr₀q, hcq⟩
      exact (laverForcedIn_iff_forall_generic P hOne (hG.subset hr₀G) hτB hrFS).mp hF G hG hr₀G
    · let D := ZFSet.sep (fun w => ∃ s ∈ finSeqs ZFSet.omega.{u},
          LaverForcesStem M.carrier P.P P.le w τ s) P.P
      have hDM : D ∈ M.carrier := TransitiveModel.sep_mem_of_definable
        ((DefinablePred.bex_const hTrans hFS
          (((((definable_laverForcesStem M.carrier).spec P.P_mem).spec P.le_mem).reindex
            (fun | 0 => 1 | 1 => 0 | _ => 2)).spec hτM |>.reindex
            (fun | 0 => 1 | _ => 0))).of_iff fun _ _ => by
          simp only [Function.comp_apply, envCons_zero, envCons_succ]) P.P_mem
      have hDense : P.IsDenseBelow p D := fun r hrP hrp => by
        obtain ⟨w, hwP, hwr, s, hsFS, hSt⟩ := hStemD r hrP hrp
        exact ⟨w, ZFSet.mem_sep.mpr ⟨hwP, s, hsFS, hSt⟩, hwr⟩
      obtain ⟨w, hwG, hwD, _⟩ := hG.meets_denseBelow hpG hDM hDense
      obtain ⟨hwP, s, hsFS, hSt⟩ := ZFSet.mem_sep.mp hwD
      exact ⟨s, (laverForcesStem_iff_forall_generic P hOne hwP hτB hsFS).mp hSt G hG hwG⟩
  · intro hAll
    refine ⟨fun t htFS c _ htc m hm c' _ htm r hrP hrp ⟨q, hqP, hrq, hcq⟩ => ?_,
      fun r hrP hrp => ?_⟩
    · have hcEq := (pair_mem_finSeqsCkMap.mp htc).2
      have hc'Eq := (pair_mem_finSeqsRestrCkMap.mp htm).2.2
      obtain ⟨G, hG, hrG⟩ := exists_generic M P hrP
      have htVal : t ∈ val G τ := (mem_val_laverNiceB P hOne hG hτB).mpr
        ⟨htFS, q, hG.upward hrG hqP hrq, hcEq ▸ hcq⟩
      have hResVal : restrict t m ∈ val G τ := (hAll G hG (hG.upward hrG hp hrp)).2.2.1 t htVal m hm
      obtain ⟨_, q', hq'G, hc'q'⟩ := (mem_val_laverNiceB P hOne hG hτB).mp hResVal
      obtain ⟨u, huG, hur, huq'⟩ := hG.directed hrG hq'G
      exact ⟨u, hG.subset huG, hur, q', hG.subset hq'G, huq', hc'Eq.symm ▸ hc'q'⟩
    · obtain ⟨G, hG, hrG⟩ := exists_generic M P hrP
      have hTree := hAll G hG (hG.upward hrG hp hrp)
      obtain ⟨s, hSt⟩ := hTree.2.2.2
      have hsFS : s ∈ finSeqs ZFSet.omega.{u} := hTree.2.1 hSt.1
      have hsM := hTrans hFS hsFS
      -- Use `truth_lemma` on `lm_pureDelta0_isLaverStem` to find `w ∈ G` forcing `IsLaverStem τ s`!
      obtain ⟨φSt, _, hφSt⟩ := lm_pureDelta0_isLaverStem.{u} 0 1 2
      let σs : ℕ → ZFSet.{u} := fun | 0 => check ∅ ZFSet.omega.{u} | 1 => τ | _ => check ∅ s
      have hσM : ∀ i, σs i ∈ M.carrier := fun i => by
        rcases i with _ | _ | _
        · exact check_mem (TransitiveModel.empty_mem M.carrier) hW
        · exact hτM
        · exact check_mem (TransitiveModel.empty_mem M.carrier) hsM
      have hσName : ∀ i, IsName P.P (σs i) := fun i => by
        rcases i with _ | _ | _
        · exact isName_check (hOne ▸ P.one_mem_P) _
        · exact hτName
        · exact isName_check (hOne ▸ P.one_mem_P) _
      have hMGTrans := TransitiveModel.trans (M := (M.extend P hG).carrier)
      have hReal : Realize (M.extend P hG).carrier φSt (val G ∘ σs) := by
        rw [show val G ∘ σs = fun i => val G (σs i) from rfl,
          hφSt (M.extend P hG).carrier hMGTrans _ fun i => ⟨σs i, hσM i, hσName i, rfl⟩]
        simp only [σs, val_check (hOne ▸ hG.one_mem)]
        exact (lm_isLaverStem_iff hTree.2.1).mpr hSt
      obtain ⟨q₀, hq₀G, hq₀F⟩ := (truth_lemma hG φSt hσM hσName).mp hReal
      obtain ⟨w, hwG, hwr, hwq₀⟩ := hG.directed hrG hq₀G
      refine ⟨w, hG.subset hwG, hwr, s, hsFS,
        (laverForcesStem_iff_forall_generic P hOne (hG.subset hwG) hτB hsFS).mpr
          fun H hH hwH => ?_⟩
      have hHTrans := TransitiveModel.trans (M := (M.extend P hH).carrier)
      have hRealH : Realize (M.extend P hH).carrier φSt (val H ∘ σs) :=
        (truth_lemma hH φSt hσM hσName).mpr ⟨q₀, hH.upward hwH (hG.subset hq₀G) hwq₀, hq₀F⟩
      rw [show val H ∘ σs = fun i => val H (σs i) from rfl,
        hφSt (M.extend P hH).carrier hHTrans _ fun i => ⟨σs i, hσM i, hσName i, rfl⟩] at hRealH
      simp only [σs, val_check (hOne ▸ hH.one_mem)] at hRealH
      exact (lm_isLaverStem_iff fun _ hx => ((mem_val_laverNiceB P hOne hH hτB).mp hx).1).mp hRealH

/-- `LaverForcesSub` characterizes forcing `val G τ₁ ⊆ val G τ₂` for nice `τ₁, τ₂`. -/
private theorem laverForcesSub_iff_forall_generic {M : CTM.{u}} (P : ForcingPoset M.carrier)
    (hOne : P.one = ∅) {p τ₁ τ₂ : ZFSet.{u}} (hp : p ∈ P.P)
    (h1 : τ₁ ∈ laverNiceB M.carrier P.P P.le) (h2 : τ₂ ∈ laverNiceB M.carrier P.P P.le) :
    LaverForcesSub M.carrier P.P P.le p τ₁ τ₂ ↔
      ∀ (G : Set ZFSet.{u}), IsGeneric P G → p ∈ G → val G τ₁ ⊆ val G τ₂ := by
  constructor
  · intro hSub G hG hpG t ht
    obtain ⟨htFS, q, hqG, hcq⟩ := (mem_val_laverNiceB P hOne hG h1).mp ht
    obtain ⟨r₀, hr₀G, hr₀p, hr₀q⟩ := hG.directed hpG hqG
    have hF : LaverForcedIn P.P P.le r₀ τ₂ (check ∅ t) := fun r hrP hrr₀ =>
      hSub (check ∅ t) (mem_finSeqsCkImg.mpr ⟨t, htFS, rfl⟩) r hrP (P.le_trans hrr₀ hr₀p)
        ⟨q, hG.subset hqG, P.le_trans hrr₀ hr₀q, hcq⟩
    exact (laverForcedIn_iff_forall_generic P hOne (hG.subset hr₀G) h2 htFS).mp hF G hG hr₀G
  · intro hAll c hcImg r hrP hrp ⟨q, hqP, hrq, hcq⟩
    obtain ⟨t, htFS, rfl⟩ := mem_finSeqsCkImg.mp hcImg
    obtain ⟨G, hG, hrG⟩ := exists_generic M P hrP
    have ht1 : t ∈ val G τ₁ :=
      (mem_val_laverNiceB P hOne hG h1).mpr ⟨htFS, q, hG.upward hrG hqP hrq, hcq⟩
    obtain ⟨_, q', hq'G, hcq'⟩ :=
      (mem_val_laverNiceB P hOne hG h2).mp (hAll G hG (hG.upward hrG hp hrp) ht1)
    obtain ⟨u, huG, hur, huq'⟩ := hG.directed hrG hq'G
    exact ⟨u, hG.subset huG, hur, q', hG.subset hq'G, huq', hcq'⟩

/-- Nice antichain name conversion: any `P`-name `σ` in `M` has an equivalent nice name
`τ ∈ laverNiceB M P.P P.le` agreeing with `val G σ ∩ finSeqs ω` in every `M`-generic extension. -/
theorem exists_laverNiceB_equiv (M : CTM.{u}) (P : ForcingPoset M.carrier) (hOne : P.one = ∅)
    {σ : ZFSet.{u}} (hσM : σ ∈ M.carrier) (hσName : IsName P.P σ) :
    ∃ τ ∈ laverNiceB M.carrier P.P P.le, ∀ (G : Set ZFSet.{u}), IsGeneric P G →
      val G τ = val G σ ∩ finSeqs ZFSet.omega.{u} := by
  have : TransitiveModel M.carrier := M.model
  have hFS : finSeqs ZFSet.omega.{u} ∈ M.carrier := finSeqs_mem_of_mem TransitiveModel.omega_mem
  obtain ⟨F, hFFuns, _, hFVal⟩ := ccc_nice_antichain_map M P hFS hσM hσName
  obtain ⟨hFM, hFFunc⟩ := (TransitiveModel.mem_funsIn hFS (antichainsIn_mem P)).mp hFFuns
  let τ := ZFSet.sep (fun z => ∃ s ∈ finSeqs ZFSet.omega.{u}, ∃ c ∈ finSeqsCkImg M.carrier,
    ∃ A ∈ antichainsIn M.carrier P, ∃ q ∈ P.P,
      ZFSet.pair s c ∈ finSeqsCkMap M.carrier ∧ ZFSet.pair s A ∈ F ∧ q ∈ A ∧ z = ZFSet.pair c q)
    (ZFSet.prod (finSeqsCkImg M.carrier) P.P)
  have hτM : τ ∈ M.carrier := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        -- `0=z, 1=FS, 2=CkImg, 3=Ant, 4=P, 5=CkMap, 6=F`
        ∃ s ∈ ρ 1, ∃ c ∈ ρ 2, ∃ A ∈ ρ 3, ∃ q ∈ ρ 4,
          ZFSet.pair s c ∈ ρ 5 ∧ ZFSet.pair s A ∈ ρ 6 ∧ q ∈ A ∧ ρ 0 = ZFSet.pair c q) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 (PureDelta0.bex 5 (PureDelta0.bex 7
        ((PureDelta0.pair_mem 3 2 9).and ((PureDelta0.pair_mem 3 1 10).and
          ((PureDelta0.mem 0 1).and (PureDelta0.isPair 2 0 4)))))))
    exact TransitiveModel.sep_mem_of_definable ((hRaw.toDefinable1 (M := M.carrier)
      [finSeqs ZFSet.omega.{u}, finSeqsCkImg M.carrier, antichainsIn M.carrier P, P.P,
        finSeqsCkMap M.carrier, F] fun z hz => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl | rfl | rfl | rfl | rfl
          · exact hFS
          · exact finSeqsCkImg_mem M.carrier
          · exact antichainsIn_mem P
          · exact P.P_mem
          · exact finSeqsCkMap_mem M.carrier
          · exact hFM).of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.prod_mem (finSeqsCkImg_mem M.carrier) P.P_mem)
  have hτPair : ∀ s ∈ finSeqs ZFSet.omega.{u}, ∀ q ∈ P.P,
      ZFSet.pair (check ∅ s) q ∈ τ ↔ q ∈ apply F s := fun s hs q hq => by
    simp only [τ, ZFSet.mem_sep, ZFSet.pair_mem_prod]
    constructor
    · rintro ⟨_, s', hs', c', _, A', _, q', _, hs'c, hs'A, hq'A, hEq⟩
      obtain ⟨hcEq, rfl⟩ := ZFSet.pair_inj.mp hEq
      have hss' : s' = s := by
        have h1 := (pair_mem_finSeqsCkMap.mp hs'c).2
        rw [← hcEq] at h1
        have hV1 := val_check (G := {(∅ : ZFSet.{u})}) (Set.mem_singleton ∅) s'
        have hV2 := val_check (G := {(∅ : ZFSet.{u})}) (Set.mem_singleton ∅) s
        rw [← hV1, ← h1, hV2]
      subst hss'
      have hAEq : A' = apply F s' := (apply_eq_of_mem (isFunction_of_isFunc hFFunc) hs'A).symm
      exact hAEq ▸ hq'A
    · intro hqF
      have hAF := pair_apply_mem (isFunction_of_isFunc hFFunc) (dom_eq_of_isFunc hFFunc ▸ hs)
      exact ⟨⟨mem_finSeqsCkImg.mpr ⟨s, hs, rfl⟩, hq⟩, s, hs, check ∅ s,
        mem_finSeqsCkImg.mpr ⟨s, hs, rfl⟩, apply F s, apply_mem_codomain hFFunc hs, q, hq,
        pair_mem_finSeqsCkMap.mpr ⟨hs, rfl⟩, hAF, hqF, rfl⟩
  have hτB : τ ∈ laverNiceB M.carrier P.P P.le := by
    refine (mem_laverNiceB P.P_mem).mpr
      ⟨hτM, ZFSet.sep_subset, fun c hc p₁ hp₁ p₂ hp₂ h1 h2 hne => ?_⟩
    obtain ⟨s, hsFS, rfl⟩ := mem_finSeqsCkImg.mp hc
    have hAnti := ((mem_antichainsIn P).mp (apply_mem_codomain hFFunc hsFS)).2
    exact hAnti.2 p₁ ((hτPair s hsFS p₁ hp₁).mp h1) p₂ ((hτPair s hsFS p₂ hp₂).mp h2) hne
  refine ⟨τ, hτB, fun G hG => ZFSet.ext fun x => ?_⟩
  rw [mem_val_laverNiceB P hOne hG hτB, ZFSet.mem_inter]
  constructor
  · rintro ⟨hxFS, q, hqG, hcq⟩
    exact ⟨(hFVal x hxFS G hG).mpr ⟨q, (hτPair x hxFS q (hG.subset hqG)).mp hcq, hqG⟩, hxFS⟩
  · rintro ⟨hxVal, hxFS⟩
    obtain ⟨q, hqF, hqG⟩ := (hFVal x hxFS G hG).mp hxVal
    exact ⟨hxFS, q, hqG, (hτPair x hxFS q (hG.subset hqG)).mpr hqF⟩

/-- Helper: `check ∅ (finSeqs ω) ∈ laverNiceB M P.P P.le` when `P.one = ∅`. -/
theorem check_finSeqs_mem_laverNiceB {M : Set ZFSet.{u}} [TransitiveModel M]
    (P : ForcingPoset M) (hOne : P.one = ∅) :
    check (∅ : ZFSet.{u}) (finSeqs ZFSet.omega.{u}) ∈ laverNiceB M P.P P.le := by
  have h0M : (∅ : ZFSet.{u}) ∈ M := TransitiveModel.empty_mem M
  have h0P : (∅ : ZFSet.{u}) ∈ P.P := hOne ▸ P.one_mem_P
  have hFS : finSeqs ZFSet.omega.{u} ∈ M := finSeqs_mem_of_mem TransitiveModel.omega_mem
  refine (mem_laverNiceB P.P_mem).mpr ⟨check_mem h0M hFS, fun z hz => ?_,
    fun c _ p₁ _ p₂ _ h1 h2 hne => ?_⟩
  · obtain ⟨s, hs, rfl⟩ := mem_check.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨mem_finSeqsCkImg.mpr ⟨s, hs, rfl⟩, h0P⟩
  · obtain ⟨_, _, hE1⟩ := mem_check.mp h1
    obtain ⟨_, _, hE2⟩ := mem_check.mp h2
    exact (hne ((ZFSet.pair_inj.mp hE1).2.trans (ZFSet.pair_inj.mp hE2).2.symm)).elim

/-- Helper: every element of `laverNiceB M P.P P.le` is a `P`-name (when `P.one = ∅`). -/
theorem isName_of_mem_laverNiceB {M : Set ZFSet.{u}} [TransitiveModel M]
    (P : ForcingPoset M) (hOne : P.one = ∅) {τ : ZFSet.{u}}
    (hτ : τ ∈ laverNiceB M P.P P.le) : IsName P.P τ := by
  rw [isName_iff]; intro z hz
  obtain ⟨c, hcImg, q, hqP, rfl⟩ := ZFSet.mem_prod.mp (((mem_laverNiceB P.P_mem).mp hτ).2.1 hz)
  obtain ⟨s, _, rfl⟩ := mem_finSeqsCkImg.mp hcImg
  exact ⟨_, q, rfl, hqP, isName_check (hOne ▸ P.one_mem_P) s⟩

/-- Helper: every Laver tree `T ∈ laverP M[G]` has a nice name `τ ∈ laverNiceB M P.P P.le` and a
condition `p ∈ G` forcing `LaverForcesTree M P.P P.le p τ` with `val G τ = T`. -/
private theorem exists_niceName_laverForcesTree (M : CTM.{u}) (P : ForcingPoset M.carrier)
    (hOne : P.one = ∅) {G : Set ZFSet.{u}} (hG : IsGeneric P G) {T : ZFSet.{u}}
    (hT : IsLaverTree (M.extend P hG).carrier T) :
    ∃ τ ∈ laverNiceB M.carrier P.P P.le, ∃ p ∈ G,
      LaverForcesTree M.carrier P.P P.le p τ ∧ val G τ = T := by
  have : TransitiveModel M.carrier := M.model
  let MG := (M.extend P hG).carrier
  have : TransitiveModel MG := (M.extend P hG).model
  obtain ⟨σ, hσM, hσName, rfl⟩ := hT.1
  obtain ⟨τ, hτB, hτEq⟩ := exists_laverNiceB_equiv M P hOne hσM hσName
  have hτVal : val G τ = val G σ := (hτEq G hG).trans (ZFSet.ext fun x => by
    rw [ZFSet.mem_inter]; exact ⟨fun h => h.1, fun hx => ⟨hx, hT.2.1 hx⟩⟩)
  have hτM := ((mem_laverNiceB P.P_mem).mp hτB).1
  have hτName := isName_of_mem_laverNiceB P hOne hτB
  obtain ⟨φTr, _, hφTr⟩ := (PureDelta0.subset 0 1).and
    ((PureDelta0.ball 0 (PureDelta0.ball_dom 0
        (PureDelta0.bex 2 (lm_pureDelta0_isRestrict 2 1 0)))).and
      (PureDelta0.bex 0 (lm_pureDelta0_isLaverStem 3 1 0)))
  let ρ : ℕ → ZFSet.{u} := fun
    | 0 => τ | 1 => check ∅ (finSeqs ZFSet.omega.{u}) | _ => check ∅ ZFSet.omega.{u}
  have hρM : ∀ i, ρ i ∈ M.carrier := fun i => by
    rcases i with _ | _ | _
    · exact hτM
    · exact check_mem (TransitiveModel.empty_mem M.carrier)
        (finSeqs_mem_of_mem TransitiveModel.omega_mem)
    · exact check_mem (TransitiveModel.empty_mem M.carrier) TransitiveModel.omega_mem
  have hρName : ∀ i, IsName P.P (ρ i) := fun i => by
    rcases i with _ | _ | _
    · exact hτName
    · exact isName_check (hOne ▸ P.one_mem_P) _
    · exact isName_check (hOne ▸ P.one_mem_P) _
  have hRealG : Realize MG φTr (val G ∘ ρ) := by
    rw [show val G ∘ ρ = fun i => val G (ρ i) from rfl,
      hφTr MG (TransitiveModel.trans (M := MG)) _ fun i => ⟨ρ i, hρM i, hρName i, rfl⟩]
    simp only [ρ, envCons_zero, envCons_succ, val_check (hOne ▸ hG.one_mem), hτVal]
    obtain ⟨s, hSt⟩ := hT.2.2.2
    exact ⟨hT.2.1, fun t ht m hm => ⟨restrict t m, hT.2.2.1 t ht m hm, rfl⟩,
      s, hSt.1, (lm_isLaverStem_iff hT.2.1).mpr hSt⟩
  obtain ⟨p, hpG, hpF⟩ := (truth_lemma hG φTr hρM hρName).mp hRealG
  refine ⟨τ, hτB, p, hpG,
    (laverForcesTree_iff_forall_generic P hOne (hG.subset hpG) hτB).mpr fun H hH hpH => ?_, hτVal⟩
  have hRealH : Realize (M.extend P hH).carrier φTr (fun i => val H (ρ i)) :=
    (truth_lemma hH φTr hρM hρName).mpr ⟨p, hpH, hpF⟩
  rw [hφTr (M.extend P hH).carrier (TransitiveModel.trans (M := (M.extend P hH).carrier)) _
    fun i => ⟨ρ i, hρM i, hρName i, rfl⟩] at hRealH
  simp only [ρ, envCons_zero, envCons_succ, val_check (hOne ▸ hH.one_mem)] at hRealH
  obtain ⟨hSubH, hPrefH, s, _, hStH⟩ := hRealH
  exact ⟨⟨τ, hτM, hτName, rfl⟩, hSubH, fun t ht m hm =>
    let ⟨r, hr, hEq⟩ := hPrefH t ht m hm; hEq ▸ hr, s, (lm_isLaverStem_iff hSubH).mp hStH⟩

theorem val_laverStageQP (M : CTM.{u}) (P : ForcingPoset M.carrier) (hOne : P.one = ∅)
    {G : Set ZFSet.{u}} (hG : IsGeneric P G) :
    haveI : TransitiveModel (M.extend P hG).carrier := (M.extend P hG).model
    val G (laverStageQP M.carrier P.P P.le) = laverP (M.extend P hG).carrier := by
  have : TransitiveModel M.carrier := M.model
  have : TransitiveModel (M.extend P hG).carrier := (M.extend P hG).model
  ext T; rw [mem_val, mem_laverP]; constructor
  · rintro ⟨τ, p, hMem, hpG, rfl⟩
    obtain ⟨_, τ', hτB, p', hpP, hEq, hFT⟩ := ZFSet.mem_sep.mp hMem
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
    exact (laverForcesTree_iff_forall_generic P hOne hpP hτB).mp hFT G hG hpG
  · intro hT
    obtain ⟨τ, hτB, p, hpG, hpF, hVal⟩ := exists_niceName_laverForcesTree M P hOne hG hT
    exact ⟨τ, p, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hτB, hG.subset hpG⟩,
      τ, hτB, p, hG.subset hpG, rfl, hpF⟩, hpG, hVal⟩

theorem val_laverStageQle (M : CTM.{u}) (P : ForcingPoset M.carrier) (hOne : P.one = ∅)
    {G : Set ZFSet.{u}} (hG : IsGeneric P G) :
    haveI : TransitiveModel (M.extend P hG).carrier := (M.extend P hG).model
    val G (laverStageQle M.carrier P.P P.le) = laverLe (M.extend P hG).carrier := by
  have : TransitiveModel M.carrier := M.model
  let MG := (M.extend P hG).carrier
  have : TransitiveModel MG := (M.extend P hG).model
  ext pr; rw [mem_val]; constructor
  · rintro ⟨o, p, hMem, hpG, rfl⟩
    obtain ⟨_, τ₁, h1B, τ₂, h2B, p', hpP, hEq, hF1, hF2, hSub⟩ := ZFSet.mem_sep.mp hMem
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
    rw [val_opairName (hOne ▸ hG.one_mem)]
    exact laverPoset_le_iff.mpr
      ⟨(laverForcesTree_iff_forall_generic P hOne hpP h1B).mp hF1 G hG hpG,
        (laverForcesTree_iff_forall_generic P hOne hpP h2B).mp hF2 G hG hpG,
        (laverForcesSub_iff_forall_generic P hOne hpP h1B h2B).mp hSub G hG hpG⟩
  · intro hpr
    obtain ⟨hProd, T₁, T₂, rfl, hSub⟩ := ZFSet.mem_sep.mp hpr
    obtain ⟨hT₁, hT₂⟩ := ZFSet.pair_mem_prod.mp hProd
    obtain ⟨τ₁, h1B, p₁, hp₁G, hp₁F, hVal₁⟩ :=
      exists_niceName_laverForcesTree M P hOne hG (mem_laverP.mp hT₁)
    obtain ⟨τ₂, h2B, p₂, hp₂G, hp₂F, hVal₂⟩ :=
      exists_niceName_laverForcesTree M P hOne hG (mem_laverP.mp hT₂)
    obtain ⟨φSub, _, hφSub⟩ := PureDelta0.subset.{u} 0 1
    let ρs : ℕ → ZFSet.{u} := fun | 0 => τ₁ | _ => τ₂
    have hρsM : ∀ i, ρs i ∈ M.carrier := fun i => by
      cases i <;> [exact ((mem_laverNiceB P.P_mem).mp h1B).1;
        exact ((mem_laverNiceB P.P_mem).mp h2B).1]
    have hρsName : ∀ i, IsName P.P (ρs i) := fun i => by
      cases i <;> [exact isName_of_mem_laverNiceB P hOne h1B;
        exact isName_of_mem_laverNiceB P hOne h2B]
    have hRealSub : Realize MG φSub (val G ∘ ρs) := by
      rw [show val G ∘ ρs = fun i => val G (ρs i) from rfl,
        hφSub MG (TransitiveModel.trans (M := MG)) _ fun i => ⟨ρs i, hρsM i, hρsName i, rfl⟩]
      simpa [ρs, hVal₁, hVal₂] using hSub
    obtain ⟨p₃, hp₃G, hp₃F⟩ := (truth_lemma hG φSub hρsM hρsName).mp hRealSub
    obtain ⟨p₁₂, hp₁₂G, h12_1, h12_2⟩ := hG.directed hp₁G hp₂G
    obtain ⟨p, hpG, hp12, hp3⟩ := hG.directed hp₁₂G hp₃G
    have hpP := hG.subset hpG
    have hpF1 : LaverForcesTree M.carrier P.P P.le p τ₁ :=
      (laverForcesTree_iff_forall_generic P hOne hpP h1B).mpr fun H hH hpH =>
        (laverForcesTree_iff_forall_generic P hOne (hG.subset hp₁G) h1B).mp hp₁F H hH
          (hH.upward hpH (hG.subset hp₁G) (hp12.trans h12_1))
    have hpF2 : LaverForcesTree M.carrier P.P P.le p τ₂ :=
      (laverForcesTree_iff_forall_generic P hOne hpP h2B).mpr fun H hH hpH =>
        (laverForcesTree_iff_forall_generic P hOne (hG.subset hp₂G) h2B).mp hp₂F H hH
          (hH.upward hpH (hG.subset hp₂G) (hp12.trans h12_2))
    have hpSub : LaverForcesSub M.carrier P.P P.le p τ₁ τ₂ :=
      (laverForcesSub_iff_forall_generic P hOne hpP h1B h2B).mpr fun H hH hpH => by
        have hR : Realize (M.extend P hH).carrier φSub (fun i => val H (ρs i)) :=
          (truth_lemma hH φSub hρsM hρsName).mpr ⟨p₃, hH.upward hpH (hG.subset hp₃G) hp3, hp₃F⟩
        rw [hφSub (M.extend P hH).carrier (TransitiveModel.trans (M := (M.extend P hH).carrier))
          _ fun i => ⟨ρs i, hρsM i, hρsName i, rfl⟩] at hR
        exact hR
    refine ⟨opairName ∅ τ₁ τ₂, p, ZFSet.mem_sep.mpr
      ⟨ZFSet.pair_mem_prod.mpr
        ⟨opairName_mem_ambient (laverNiceB_mem P.P_mem P.le_mem) h1B h2B, hpP⟩,
        τ₁, h1B, τ₂, h2B, p, hpP, rfl, hpF1, hpF2, hpSub⟩, hpG, ?_⟩
    rw [val_opairName (hOne ▸ hG.one_mem), hVal₁, hVal₂]

/-- Stage `ForcedPosetData` for Laver forcing over any `P : ForcingPoset M.carrier`
(`P.one = ∅`). -/
noncomputable def laverStageForced (M : CTM.{u}) (P : ForcingPoset M.carrier) (hOne : P.one = ∅) :
    ForcedPosetData M P where
  B := laverNiceB M.carrier P.P P.le
  qP := laverStageQP M.carrier P.P P.le
  qLe := laverStageQle M.carrier P.P P.le
  qOne := check (∅ : ZFSet.{u}) (finSeqs ZFSet.omega.{u})
  B_mem := laverNiceB_mem P.P_mem P.le_mem
  Q_P_mem := laverStageQP_mem P.P_mem P.le_mem
  Q_le_mem := laverStageQle_mem P.P_mem P.le_mem
  Q_one_mem := by
    have : TransitiveModel M.carrier := M.model
    exact check_mem (TransitiveModel.empty_mem M.carrier)
      (finSeqs_mem_of_mem TransitiveModel.omega_mem)
  B_names := fun _ hτ => isName_of_mem_laverNiceB P hOne hτ
  Q_P_name := by
    rw [isName_iff]; intro z hz
    obtain ⟨_, τ, hτ, p, hp, rfl, _⟩ := ZFSet.mem_sep.mp hz
    exact ⟨τ, p, rfl, hp, isName_of_mem_laverNiceB P hOne hτ⟩
  Q_le_name := by
    rw [isName_iff]; intro z hz
    obtain ⟨_, τ₁, h1, τ₂, h2, p, hp, rfl, _⟩ := ZFSet.mem_sep.mp hz
    exact ⟨_, p, rfl, hp, isName_opairName (hOne ▸ P.one_mem_P)
      (isName_of_mem_laverNiceB P hOne h1) (isName_of_mem_laverNiceB P hOne h2)⟩
  Q_one_name := isName_check (hOne ▸ P.one_mem_P) (finSeqs ZFSet.omega.{u})
  Q_one_mem_B := check_finSeqs_mem_laverNiceB P hOne
  evalPoset := fun {G} hG => by
    have : TransitiveModel (M.extend P hG).carrier := (M.extend P hG).model
    exact ⟨laverPoset (M.extend P hG).carrier, (val_laverStageQP M P hOne hG).symm,
      (val_laverStageQle M P hOne hG).symm,
      (val_check (hOne ▸ hG.one_mem) (finSeqs ZFSet.omega.{u})).symm⟩
  B_full := fun r hrP σ hσM hσName hFM => by
    have : TransitiveModel M.carrier := M.model
    obtain ⟨τ, hτB, hτEq⟩ := exists_laverNiceB_equiv M P hOne hσM hσName
    have hτM := ((mem_laverNiceB P.P_mem).mp hτB).1
    have hτName := isName_of_mem_laverNiceB P hOne hτB
    refine ⟨τ, hτB, (forcesEq_iff_forall_generic M P hrP hτM hσM hτName hσName).mpr
      fun G hG hrG => ?_⟩
    have : TransitiveModel (M.extend P hG).carrier := (M.extend P hG).model
    have hMemQP : val G σ ∈ val G (laverStageQP M.carrier P.P P.le) :=
      (truth_mem hG hσM (laverStageQP_mem P.P_mem P.le_mem) hσName (by
        rw [isName_iff]; intro z hz
        obtain ⟨_, τ', hτ', p', hp', rfl, _⟩ := ZFSet.mem_sep.mp hz
        exact ⟨τ', p', rfl, hp', isName_of_mem_laverNiceB P hOne hτ'⟩)).mpr ⟨r, hrG, hFM⟩
    rw [val_laverStageQP M P hOne hG, mem_laverP] at hMemQP
    rw [hτEq G hG]; ext x; rw [ZFSet.mem_inter]
    exact ⟨fun h => h.1, fun hx => ⟨hx, hMemQP.2.1 hx⟩⟩

/-- **The Length-`ω₂^M` Countable-Support Laver Iteration Specification (`laverIterSpec M`)**. -/
noncomputable def laverIterSpec (M : CTM.{u}) : CSIterSpec M (aleph2In M.carrier) where
  κ_mem := by have : TransitiveModel M.carrier := M.model; exact aleph2In_mem
  κ_ord := by have : TransitiveModel M.carrier := M.model; exact isOrdinal_aleph2In
  stageB := fun _ P le =>
    haveI : TransitiveModel M.carrier := M.model; laverNiceB M.carrier P le
  stageQP := fun _ P le =>
    haveI : TransitiveModel M.carrier := M.model; laverStageQP M.carrier P le
  stageQle := fun _ P le =>
    haveI : TransitiveModel M.carrier := M.model; laverStageQle M.carrier P le
  stageQone := fun _ _ _ => check (∅ : ZFSet.{u}) (finSeqs ZFSet.omega.{u})
  stageB_mem := fun _ _ _ _ hP hle =>
    haveI : TransitiveModel M.carrier := M.model; laverNiceB_mem hP hle
  stageQP_mem := fun _ _ _ _ hP hle =>
    haveI : TransitiveModel M.carrier := M.model; laverStageQP_mem hP hle
  stageQle_mem := fun _ _ _ _ hP hle =>
    haveI : TransitiveModel M.carrier := M.model; laverStageQle_mem hP hle
  stageQone_mem := fun _ _ _ _ _ _ => by
    have : TransitiveModel M.carrier := M.model
    exact check_mem (TransitiveModel.empty_mem M.carrier)
      (finSeqs_mem_of_mem TransitiveModel.omega_mem)
  stageB_def := by
    have : TransitiveModel M.carrier := M.model
    exact ((definable_laverNiceB M.carrier).reindex (fun | 0 => 1 | 1 => 2 | _ => 3)).of_iff
      fun _ _ => Iff.rfl
  stageQP_def := by
    have : TransitiveModel M.carrier := M.model
    exact ((definable_laverStageQP M.carrier).reindex (fun | 0 => 1 | 1 => 2 | _ => 3)).of_iff
      fun _ _ => Iff.rfl
  stageQle_def := by
    have : TransitiveModel M.carrier := M.model
    exact ((definable_laverStageQle M.carrier).reindex (fun | 0 => 1 | 1 => 2 | _ => 3)).of_iff
      fun _ _ => Iff.rfl
  stage_forced := fun _ _ P hOne => ⟨laverStageForced M P hOne, rfl, rfl, rfl, rfl⟩

/-- The length-`ω₂^M` countable-support Laver iteration poset `laverIterPoset M`. -/
noncomputable def laverIterPoset (M : CTM.{u}) : ForcingPoset M.carrier :=
  csIterPoset M (laverIterSpec M) (ZFSet.mem_insert _ _)

/-- Every stage of `laverIterSpec M` evaluates to `laverPoset M[K]`. -/
theorem laverIterStageQ_eval (M : CTM.{u}) {γ : ZFSet.{u}} (hγ : γ ∈ aleph2In M.carrier)
    {K : Set ZFSet.{u}}
    (hK : IsGeneric (csIterPoset M (laverIterSpec M) (ZFSet.mem_insert_of_mem _ hγ)) K) :
    let Q := (csIterStageQ M (laverIterSpec M) hγ).eval hK
    let MK := (M.extend (csIterPoset M (laverIterSpec M) (ZFSet.mem_insert_of_mem _ hγ)) hK).carrier
    haveI : TransitiveModel MK :=
      (M.extend (csIterPoset M (laverIterSpec M) (ZFSet.mem_insert_of_mem _ hγ)) hK).model
    Q.P = laverP MK ∧ Q.le = laverLe MK ∧ Q.one = finSeqs ZFSet.omega.{u} := by
  let Pγ := csIterPoset M (laverIterSpec M) (ZFSet.mem_insert_of_mem _ hγ)
  let Qγ := csIterStageQ M (laverIterSpec M) hγ
  have hQP := csIterStageQ_QP (laverIterSpec M) hγ
  have hQle := csIterStageQ_Qle (laverIterSpec M) hγ
  have hQone := csIterStageQ_Qone (laverIterSpec M) hγ
  have h0K : (∅ : ZFSet.{u}) ∈ K := hK.one_mem
  refine ⟨by rw [Qγ.eval_P hK, hQP]; exact val_laverStageQP M Pγ rfl hK,
    by rw [Qγ.eval_le hK, hQle]; exact val_laverStageQle M Pγ rfl hK,
    by rw [Qγ.eval_one hK, hQone]; exact val_check h0K (finSeqs ZFSet.omega.{u})⟩

/-- Every iterand of `laverIterSpec M` is forced to be proper! -/
theorem laverIterSpec_allProper (M : CTM.{u}) : CSIterAllProper M (laverIterSpec M) := by
  intro γ hγ K hK
  let Pγ := csIterPoset M (laverIterSpec M) (ZFSet.mem_insert_of_mem _ hγ)
  let MK := (M.extend Pγ hK).carrier
  have : TransitiveModel MK := (M.extend Pγ hK).model
  obtain ⟨hQP, hQle, hQone⟩ := laverIterStageQ_eval M hγ hK
  have hEq : (csIterStageQ M (laverIterSpec M) hγ).eval hK = laverPoset MK := by
    cases hQ : (csIterStageQ M (laverIterSpec M) hγ).eval hK with
    | mk P le one _ _ _ _ _ _ _ _ =>
      simp only [hQ] at hQP hQle hQone
      subst hQP; subst hQle; subst hQone; rfl
  rw [hEq]
  exact laverPoset_isProper

/-- Helper: in any `N ≺ H(θ)^M` (`ω ∈ θ`), `check ∅ (finSeqs ω) ∈ N` and every `s ∈ finSeqs ω`
satisfies `check ∅ s ∈ N`. -/
private theorem elemSubmodel_check_finSeqs {M : Set ZFSet.{u}} [TransitiveModel M]
    {θ N : ZFSet.{u}} (hθM : θ ∈ M) (hθReg : IsRegularCardinalIn M θ) (hWθ : ZFSet.omega.{u} ∈ θ)
    (hEl : IsCountableElemSubmodel M N (heredCardLtIn M θ)) (hNNe : ∃ x, x ∈ N) :
    check (∅ : ZFSet.{u}) (finSeqs ZFSet.omega.{u}) ∈ N ∧
    ∀ s ∈ finSeqs ZFSet.omega.{u}, check (∅ : ZFSet.{u}) s ∈ N := by
  have hTrans := TransitiveModel.trans (M := M)
  have hHTrans := heredCardLtIn_isTransitive hθM hθReg.1
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hFS : finSeqs ZFSet.omega.{u} ∈ M := finSeqs_mem_of_mem hW
  have h0N : (∅ : ZFSet.{u}) ∈ N := elemSubmodel_empty_mem hθM hθReg hWθ hEl.2.2 hNNe
  have h0H : (∅ : ZFSet.{u}) ∈ heredCardLtIn M θ := hEl.2.2.1 h0N
  have hWH : ZFSet.omega.{u} ∈ heredCardLtIn M θ := omega_mem_heredCardLtIn hθM hθReg.1 hWθ
  have hWN : ZFSet.omega.{u} ∈ N := elemSubmodel_omega_mem hθM hθReg hWθ hEl.2.2 hNNe
  -- `finSeqs ω ∈ H(θ)^M` and `finSeqs ω ∈ N`.
  have hFSH : finSeqs ZFSet.omega.{u} ∈ heredCardLtIn M θ := by
    refine mem_heredCardLtIn_of_subset hθM hθReg hWθ hFS (fun s hs => ?_)
      ⟨ZFSet.omega.{u}, hWθ, isCountableIn_finSeqs_omega⟩
    have hsM := hTrans hFS hs
    have hsSub : s ⊆ ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u} := fun z hz => by
      obtain ⟨n, hn, hF⟩ := mem_finSeqs.mp hs
      obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hF.1 hz)
      exact ZFSet.pair_mem_prod.mpr ⟨isOrdinal_omega.isTransitive _ hn ha, hb⟩
    refine mem_heredCardLtIn_of_subset hθM hθReg hWθ hsM (fun z hz => ?_)
      ⟨ZFSet.omega.{u}, hWθ, hasInjectionIn_trans hsM (TransitiveModel.prod_mem hW hW) hW
        (hasInjectionIn_of_subset hsM hsSub) hasInjectionIn_omega_prod_omega⟩
    obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hsSub hz)
    exact pair_mem_heredCardLtIn hθM hθReg hWθ (hHTrans _ hWH ha) (hHTrans _ hWH hb)
  have hFSN : finSeqs ZFSet.omega.{u} ∈ N := by
    have hIsFnRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        -- `0=t, 1=ω`
        ∃ n ∈ ρ 1, (∀ pr ∈ ρ 0, ∃ a ∈ n, ∃ b ∈ ρ 1, pr = ZFSet.pair a b) ∧
          (∀ a ∈ n, ∃ b ∈ ρ 1, ZFSet.pair a b ∈ ρ 0 ∧
            ∀ b' ∈ ρ 1, ZFSet.pair a b' ∈ ρ 0 → b' = b)) :=
      PureDelta0.bex 1 ((PureDelta0.ball 1 (PureDelta0.bex 1 (PureDelta0.bex 4
          (PureDelta0.isPair 1 0 2)))).and
        (PureDelta0.ball 0 (PureDelta0.bex 3 ((PureDelta0.pair_mem 1 0 3).and
          (PureDelta0.ball 4 ((PureDelta0.pair_mem 2 0 4).imp (PureDelta0.eq 0 1)))))))
    obtain ⟨φFS, hφFS⟩ := PureFormula.all ((PureDelta0.mem 0 1).toPureFormula.iff
      (hIsFnRaw.toPureFormula.reindex (fun | 0 => 0 | _ => 2)))
    refine elemSubmodel_mem_of_unique_def hEl.2.2 (φ := φFS) (ρ := fun _ => ZFSet.omega.{u})
      (fun _ => hWN) hFSH fun F hFH => ?_
    rw [hφFS { z | z ∈ heredCardLtIn M θ } (fun _ _ ha hb => hHTrans _ ha hb) _
      fun i => by cases i <;> [exact hFH; exact hWH]]
    simp only [Function.comp_apply, envCons_zero, envCons_succ]
    have hIffT : ∀ t, (∃ n ∈ ZFSet.omega.{u},
        (∀ pr ∈ t, ∃ a ∈ n, ∃ b ∈ ZFSet.omega.{u}, pr = ZFSet.pair a b) ∧
        (∀ a ∈ n, ∃ b ∈ ZFSet.omega.{u}, ZFSet.pair a b ∈ t ∧
          ∀ b' ∈ ZFSet.omega.{u}, ZFSet.pair a b' ∈ t → b' = b)) ↔ t ∈ finSeqs ZFSet.omega.{u} :=
      fun t => by
        rw [mem_finSeqs]; refine exists_congr fun n => and_congr_right fun _ => ?_
        constructor
        · rintro ⟨h1, h2⟩
          refine ⟨fun pr hpr => let ⟨a, ha, b, hb, hEq⟩ := h1 pr hpr
              hEq ▸ ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩, fun a ha => ?_⟩
          obtain ⟨b, _, hab, huniq⟩ := h2 a ha
          exact ⟨b, hab, fun b' hb' =>
            let ⟨_, _, _, hb'W, hEq⟩ := h1 _ hb'
            huniq b' ((ZFSet.pair_inj.mp hEq).2 ▸ hb'W) hb'⟩
        · rintro ⟨h1, h2⟩
          refine ⟨fun pr hpr => ZFSet.mem_prod.mp (h1 hpr), fun a ha => ?_⟩
          obtain ⟨b, hab, huniq⟩ := h2 a ha
          exact ⟨b, (ZFSet.pair_mem_prod.mp (h1 hab)).2, hab, fun b' _ hb' => huniq b' hb'⟩
    constructor
    · intro hAll; ext t; constructor
      · intro htF; exact (hIffT t).mp ((hAll t (hHTrans _ hFH htF)).mp htF)
      · intro htFS; exact (hAll t (hHTrans _ hFSH htFS)).mpr ((hIffT t).mpr htFS)
    · rintro rfl t _; exact (hIffT t).symm
  -- Helper: `x ∈ N → check ∅ x ∈ N` (via `pureFormula_isCheck`).
  have hCkOf : ∀ x ∈ N, check (∅ : ZFSet.{u}) x ∈ N := fun x hxN => by
    have hCkH := check_mem_heredCardLtIn hθM hθReg hWθ h0H (hEl.2.2.1 hxN)
    obtain ⟨φCk, hφCk⟩ := pureFormula_isCheck.reindex (fun | 0 => 1 | 1 => 2 | _ => 0)
    refine elemSubmodel_mem_of_unique_def hEl.2.2 (φ := φCk)
      (ρ := fun | 0 => ∅ | _ => x) (fun i => by cases i <;> [exact h0N; exact hxN]) hCkH
      fun c hcH => ?_
    rw [hφCk { z | z ∈ heredCardLtIn M θ } (fun _ _ ha hb => hHTrans _ ha hb) _
      fun i => by rcases i with _ | _ | _ <;> [exact hcH; exact h0H; exact hEl.2.2.1 hxN]]
    simp only [Function.comp_apply, envCons_zero, envCons_succ]
    exact ⟨fun ⟨f, _, hfA, hxd, hxc⟩ => (apply_eq_of_mem hfA.1 hxc).symm.trans (hfA.apply_eq hxd),
      fun hEq => hEq ▸ exists_checkApprox_mem_heredCardLtIn hθM hθReg hWθ h0H (hEl.2.2.1 hxN)⟩
  -- Every `s ∈ finSeqs ω` belongs to `N` since `finSeqs ω ∈ N` is countable!
  have hSubN : finSeqs ZFSet.omega.{u} ⊆ N := by
    have h1M : aleph1In M ∈ M := aleph1In_mem
    have hInj := isCountableIn_finSeqs_omega (M := M)
    obtain ⟨e, heM, heFunc, heSurj⟩ :=
      hasSurjectionIn_of_hasInjectionIn hFS hW empty_mem_finSeqs_omega hInj
    have heH : e ∈ heredCardLtIn M θ := by
      refine mem_heredCardLtIn_of_subset hθM hθReg hWθ heM (fun z hz => ?_)
        ⟨ZFSet.omega.{u}, hWθ, hasInjectionIn_trans heM (TransitiveModel.prod_mem hW hFS) hW
          (hasInjectionIn_of_subset heM heFunc.1)
          (hasInjectionIn_trans (TransitiveModel.prod_mem hW hFS)
            (TransitiveModel.prod_mem hW hW) hW
            (hasInjectionIn_prod_map hW hFS hW hW (hasInjectionIn_refl hW) hInj)
            hasInjectionIn_omega_prod_omega)⟩
      obtain ⟨n, hn, s, hs, rfl⟩ := ZFSet.mem_prod.mp (heFunc.1 hz)
      exact pair_mem_heredCardLtIn hθM hθReg hWθ (hHTrans _ hWH hn) (hHTrans _ hFSH hs)
    have hSurjRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        -- `0=e, 1=ω, 2=FS`
        (∀ pr ∈ ρ 0, ∃ n ∈ ρ 1, ∃ s ∈ ρ 2, pr = ZFSet.pair n s) ∧
        (∀ n ∈ ρ 1, ∃ s ∈ ρ 2, ZFSet.pair n s ∈ ρ 0 ∧
          ∀ s' ∈ ρ 2, ZFSet.pair n s' ∈ ρ 0 → s' = s) ∧
        ∀ s ∈ ρ 2, ∃ n ∈ ρ 1, ZFSet.pair n s ∈ ρ 0) :=
      (PureDelta0.ball 0 (PureDelta0.bex 2 (PureDelta0.bex 4 (PureDelta0.isPair 1 0 2)))).and
        ((PureDelta0.ball 1 (PureDelta0.bex 3 ((PureDelta0.pair_mem 1 0 2).and
            (PureDelta0.ball 4 ((PureDelta0.pair_mem 2 0 3).imp (PureDelta0.eq 0 1)))))).and
          (PureDelta0.ball 2 (PureDelta0.bex 2 (PureDelta0.pair_mem 0 1 2))))
    obtain ⟨φSurj, _, hφSurj⟩ := hSurjRaw
    have hExH : ∃ e' ∈ heredCardLtIn M θ,
        Realize { z | z ∈ heredCardLtIn M θ } φSurj
          (envCons e' (fun | 0 => ZFSet.omega.{u} | _ => finSeqs ZFSet.omega.{u})) := by
      refine ⟨e, heH, ?_⟩
      rw [hφSurj { z | z ∈ heredCardLtIn M θ } (fun _ _ ha hb => hHTrans _ ha hb) _
        fun i => by rcases i with _ | _ | _ <;> [exact heH; exact hWH; exact hFSH]]
      simp only [envCons_zero, envCons_succ]
      exact ⟨fun pr hpr => ZFSet.mem_prod.mp (heFunc.1 hpr),
        fun n hn => let ⟨s, hns, hu⟩ := heFunc.2 n hn
          ⟨s, (ZFSet.pair_mem_prod.mp (heFunc.1 hns)).2, hns, fun s' _ hns' => hu s' hns'⟩,
        fun s hs => let ⟨n, hn, hns⟩ := heSurj s hs; ⟨n, hn, hns⟩⟩
    obtain ⟨e', he'N, he'R⟩ := elemSubmodel_witness hEl.2.2
      (fun i => by cases i <;> [exact hWN; exact hFSN]) hExH
    rw [hφSurj { z | z ∈ heredCardLtIn M θ } (fun _ _ ha hb => hHTrans _ ha hb) _
      fun i => by rcases i with _ | _ | _ <;> [exact hEl.2.2.1 he'N; exact hWH; exact hFSH]] at he'R
    simp only [envCons_zero, envCons_succ] at he'R
    have he'Fn : IsFunction e' :=
      ⟨fun pr hpr => let ⟨n, _, s, _, hE⟩ := he'R.1 pr hpr; ⟨n, s, hE⟩,
      fun n s₁ s₂ h1 h2 => by
        obtain ⟨n', hn', s', hs', hE1⟩ := he'R.1 _ h1; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE1
        obtain ⟨_, _, s'', hs'', hE2⟩ := he'R.1 _ h2; obtain ⟨_, rfl⟩ := ZFSet.pair_inj.mp hE2
        obtain ⟨_, _, _, hu⟩ := he'R.2.1 n hn'
        exact (hu s₁ hs' h1).trans (hu s₂ hs'' h2).symm⟩
    have hNatN : ∀ n : ℕ, zfNat.{u} n ∈ N := fun n => by
      induction n with
      | zero => exact h0N
      | succ m ih =>
        obtain ⟨φS, _, hφS⟩ := (PureDelta0.ball 0 ((PureDelta0.eq 0 2).or (PureDelta0.mem 0 2))).and
          ((PureDelta0.mem 1 0).and (PureDelta0.subset 1 0))
        refine elemSubmodel_mem_of_unique_def hEl.2.2 (φ := φS) (ρ := fun _ => zfNat.{u} m)
          (fun _ => ih) (hHTrans _ hWH (zfNat_mem_omega (m + 1))) fun u huH => ?_
        rw [hφS { z | z ∈ heredCardLtIn M θ } (fun _ _ ha hb => hHTrans _ ha hb) _
          fun i => by cases i <;> [exact huH; exact hEl.2.2.1 ih]]
        simp only [envCons_zero, envCons_succ]
        exact ⟨fun ⟨h1, h2, h3⟩ => ZFSet.ext fun z => by
            change z ∈ u ↔ z ∈ insert (zfNat m) (zfNat m)
            rw [ZFSet.mem_insert_iff]; exact ⟨h1 z, fun h => h.elim (· ▸ h2) (fun hz => h3 hz)⟩,
          fun hEq => hEq ▸ ⟨fun z hz => ZFSet.mem_insert_iff.mp hz, ZFSet.mem_insert _ _,
            fun _ hz => ZFSet.mem_insert_of_mem _ hz⟩⟩
    intro s hs
    obtain ⟨n, hnW, hns⟩ := he'R.2.2 s hs
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hnW
    obtain ⟨φApp, _, hφApp⟩ := PureDelta0.pair_mem.{u} 1 0 2
    refine elemSubmodel_mem_of_unique_def hEl.2.2 (φ := φApp)
      (ρ := fun | 0 => zfNat.{u} m | _ => e')
      (fun i => by cases i <;> [exact hNatN m; exact he'N]) (hHTrans _ hFSH hs) fun v hvH => ?_
    rw [hφApp { z | z ∈ heredCardLtIn M θ } (fun _ _ ha hb => hHTrans _ ha hb) _
      fun i => by rcases i with _ | _ | _ <;>
        [exact hvH; exact hEl.2.2.1 (hNatN m); exact hEl.2.2.1 he'N]]
    simp only [envCons_zero, envCons_succ]
    exact ⟨fun hv => he'Fn.2 _ v s hv hns, fun hEq => hEq ▸ hns⟩
  exact ⟨hCkOf _ hFSN, fun s hs => hCkOf s (hSubN hs)⟩

/-- `laverIterSpec M` satisfies Shelah's `CSIterStageIsoFixed`! -/
theorem laverIterSpec_isoFixed (M : CTM.{u}) : CSIterStageIsoFixed M (laverIterSpec M) := by
  intro γ hγ K hK θ N₁ N₂ h hθM hθReg hWθ hPowH hEl₁ hEl₂ hIso hFix hPγN₁ hLeγN₁ hhP hhLe
    ⟨r, hrK, hrGen₁, hrGen₂⟩ hAgree τ hτN₁ hτName hτQP
  let Pγ := csIterPoset M (laverIterSpec M) (ZFSet.mem_insert_of_mem _ hγ)
  let MK := (M.extend Pγ hK).carrier
  have : TransitiveModel M.carrier := M.model
  have : TransitiveModel MK := (M.extend Pγ hK).model
  have h0K : (∅ : ZFSet.{u}) ∈ K := hK.one_mem
  have hAppMem : ∀ x ∈ N₁, apply h x ∈ N₂ := fun x hx => apply_mem_codomain hIso.1.1.1 hx
  have hPγN₂ : Pγ.P ∈ N₂ := by
    change csIterP M (laverIterSpec M) γ ∈ N₂; rw [← hhP]; exact hAppMem _ hPγN₁
  have hLeγN₂ : Pγ.le ∈ N₂ := by
    change csIterLe M (laverIterSpec M) γ ∈ N₂; rw [← hhLe]; exact hAppMem _ hLeγN₁
  obtain ⟨hCkFSN₁, hCkSN₁⟩ := elemSubmodel_check_finSeqs hθM hθReg hWθ hEl₁ ⟨_, hPγN₁⟩
  obtain ⟨hCkFSN₂, hCkSN₂⟩ := elemSubmodel_check_finSeqs hθM hθReg hWθ hEl₂ ⟨_, hPγN₂⟩
  obtain ⟨hPresName, hIsoVal⟩ := genericSubmodel_iso_eq_and_mem M Pγ hθM hθReg hWθ hPowH
    hEl₁ hEl₂ hIso hPγN₁ hLeγN₁ hhP hhLe hrGen₁ hrGen₂ hK hrK hAgree
  have hSub1 : val K τ ⊆ finSeqs ZFSet.omega.{u} := by
    rw [(laverIterStageQ_eval M hγ hK).1, mem_laverP] at hτQP
    exact hτQP.2.1
  -- Show `val K (apply h τ) ⊆ finSeqs ω` using `N₁[K] ≺ H(θ)^{M[K]}` and `N₂[K] ≺ H(θ)^{M[K]}`!
  have hSub2 : val K (apply h τ) ⊆ finSeqs ZFSet.omega.{u} := by
    have hElG₂ := elemSubmodel_generic_extension M Pγ hθM hθReg hWθ hPowH hEl₂ hPγN₂ hLeγN₂ hrGen₂
      hK hrK
    have hθMK : θ ∈ MK := subset_genericExtension Pγ hK.one_mem hθM
    have hθRegMK : IsRegularCardinalIn MK θ :=
      isRegularCardinalIn_of_mem_heredCardLtIn M Pγ hθM hθReg hWθ (hEl₁.2.2.1 hPγN₁) hK
    have hHTransMK := heredCardLtIn_isTransitive hθMK hθRegMK.1
    have hValτ₂NG : val K (apply h τ) ∈ genericSubmodel Pγ N₂ K :=
      (mem_genericSubmodel_iff Pγ hK.one_mem).mpr
        ⟨apply h τ, hAppMem τ hτN₁, hPresName τ hτN₁ hτName, rfl⟩
    have hFSNG₂ : finSeqs ZFSet.omega.{u} ∈ genericSubmodel Pγ N₂ K :=
      (mem_genericSubmodel_iff Pγ hK.one_mem).mpr
        ⟨check ∅ (finSeqs ZFSet.omega.{u}), hCkFSN₂, isName_check Pγ.one_mem_P _, val_check h0K _⟩
    let φSub : ZFFormula := .not (.ex (.and (.mem 0 1) (.not (.mem 0 2))))
    have hRealN₂ : Realize { z | z ∈ genericSubmodel Pγ N₂ K } φSub
        (fun | 0 => val K (apply h τ) | _ => finSeqs ZFSet.omega.{u}) := by
      simp only [φSub, realize_not, realize_ex, realize_and, realize_mem, envCons_zero,
        envCons_succ, Set.mem_ofPred_eq, not_exists, not_and, not_not]
      intro z hzNG hzMem
      obtain ⟨σ₂, hσ₂N₂, hσ₂Name, rfl⟩ := (mem_genericSubmodel_iff Pγ hK.one_mem).mp hzNG
      obtain ⟨σ₁, hσ₁N₁, hσ₁Eq⟩ := hIso.1.2.2 σ₂ hσ₂N₂
      have hhσ₁ : apply h σ₁ = σ₂ := apply_eq_of_mem (isFunction_of_isFunc hIso.1.1.1) hσ₁Eq
      have hσ₁Name : IsName Pγ.P σ₁ := by
        obtain ⟨φNm, hφNm⟩ := exists_formula_isName_heredCardLtIn (M := M.carrier)
        let ρ₁ : ℕ → ZFSet.{u} := fun | 0 => Pγ.P | _ => σ₁
        have hρ₁ : ∀ i, ρ₁ i ∈ N₁ := fun i => by cases i <;> [exact hPγN₁; exact hσ₁N₁]
        have hR2H : Realize { z | z ∈ heredCardLtIn M.carrier θ } φNm
            (fun i => apply h (ρ₁ i)) :=
          (hφNm hθM hθReg hWθ (hEl₂.2.2.1 hPγN₂) (hEl₂.2.2.1 hσ₂N₂) _ hhP hhσ₁
            fun i => hEl₂.2.2.1 (hAppMem _ (hρ₁ i))).mpr hσ₂Name
        have hR1H : Realize { z | z ∈ heredCardLtIn M.carrier θ } φNm ρ₁ :=
          (hEl₁.2.2.2 φNm ρ₁ hρ₁).mp ((hIso.realize_iff φNm ρ₁ hρ₁).mpr
            ((hEl₂.2.2.2 φNm _ fun i => hAppMem _ (hρ₁ i)).mpr hR2H))
        exact (hφNm hθM hθReg hWθ (hEl₁.2.2.1 hPγN₁) (hEl₁.2.2.1 hσ₁N₁) _ rfl rfl
          fun i => hEl₁.2.2.1 (hρ₁ i)).mp hR1H
      have hMem1 : val K σ₁ ∈ val K τ :=
        (hIsoVal σ₁ hσ₁N₁ τ hτN₁ hσ₁Name hτName).2.mpr (hhσ₁.symm ▸ hzMem)
      have hMemFS1 : val K σ₁ ∈ val K (check ∅ (finSeqs ZFSet.omega.{u})) := by
        rw [val_check h0K]; exact hSub1 hMem1
      have hMemFS2 := (hIsoVal σ₁ hσ₁N₁ (check ∅ (finSeqs ZFSet.omega.{u})) hCkFSN₁ hσ₁Name
        (isName_check Pγ.one_mem_P _)).2.mp hMemFS1
      rw [hhσ₁, hFix _ hCkFSN₁ hCkFSN₂, val_check h0K] at hMemFS2
      exact hMemFS2
    have hRealH₂ : Realize { z | z ∈ heredCardLtIn MK θ } φSub
        (fun | 0 => val K (apply h τ) | _ => finSeqs ZFSet.omega.{u}) :=
      (hElG₂.2.2.2 φSub _ fun i => by cases i <;> [exact hValτ₂NG; exact hFSNG₂]).mp hRealN₂
    simp only [φSub, realize_not, realize_ex, realize_and, realize_mem, envCons_zero,
      envCons_succ, Set.mem_ofPred_eq, not_exists, not_and, not_not] at hRealH₂
    intro z hz
    exact hRealH₂ z (hHTransMK _ (hElG₂.2.2.1 hValτ₂NG) hz) hz
  ext s; constructor
  · intro hs
    have hsFS : s ∈ finSeqs ZFSet.omega.{u} := hSub2 hs
    have hFixS : apply h (check ∅ s) = check ∅ s := hFix _ (hCkSN₁ s hsFS) (hCkSN₂ s hsFS)
    have hMem := (hIsoVal (check ∅ s) (hCkSN₁ s hsFS) τ hτN₁ (isName_check Pγ.one_mem_P s)
      hτName).2.mpr (by rw [hFixS, val_check h0K s]; exact hs)
    rwa [val_check h0K s] at hMem
  · intro hs
    have hsFS : s ∈ finSeqs ZFSet.omega.{u} := hSub1 hs
    have hFixS : apply h (check ∅ s) = check ∅ s := hFix _ (hCkSN₁ s hsFS) (hCkSN₂ s hsFS)
    have hMem := (hIsoVal (check ∅ s) (hCkSN₁ s hsFS) τ hτN₁ (isName_check Pγ.one_mem_P s)
      hτName).2.mp (by rw [val_check h0K s]; exact hs)
    rwa [hFixS, val_check h0K s] at hMem

/-- **Properness of the Laver Iteration**: `laverIterPoset M` is proper in `M`. -/
theorem laverIterPoset_isProper (M : CTM.{u}) : IsProperIn M.carrier (laverIterPoset M) :=
  csIter_isProper (laverIterSpec M) (laverIterSpec_allProper M)

/-- **`ℵ₂`-cc of the Laver Iteration Under `CH`**: `laverIterPoset M` satisfies `HasAleph2CC`. -/
theorem laverIterPoset_hasAleph2CC (M : CTM.{u}) (hCH : CHIn M.carrier) :
    HasAleph2CC M.carrier (laverIterPoset M) :=
  (hasKappaCC_aleph2In_iff (laverIterPoset M)).mp
    (csIter_hasAleph2CC_of_ch (laverIterSpec M) hCH
      (laverIterSpec_allProper M) (laverIterSpec_isoFixed M))

end LaverIterationSpec

/-! ## Section 3: Cardinal Preservation, `|P_α| ≤ ℵ₂` Under `GCH`, and Nice-Name Counting -/

section CardinalsAndSize

/-- Proper + `ℵ₂`-cc forcing preserves `cardSuccIn M κ` for any cardinal `κ ≥ ℵ₁^M`. -/
theorem aleph2CC_preserves_cardSuccIn_ge_aleph1 (M : CTM.{u}) (poset : ForcingPoset M.carrier)
    (hcc : HasAleph2CC M.carrier poset) {G : Set ZFSet.{u}} (hG : IsGeneric poset G)
    {κ : ZFSet.{u}} (hκM : κ ∈ M.carrier) (hκCard : IsCardinalIn M.carrier κ)
    (h1Sub : aleph1In M.carrier ⊆ κ) :
    cardSuccIn (M.extend poset hG).carrier κ = cardSuccIn M.carrier κ := by
  let MG := (M.extend poset hG).carrier
  have : TransitiveModel M.carrier := M.model
  have : TransitiveModel MG := (M.extend poset hG).model
  have hκMG : κ ∈ MG := subset_genericExtension poset hG.one_mem hκM
  have h2Sub : aleph2In M.carrier ⊆ cardSuccIn M.carrier κ := by
    rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_cardSuccIn (M := M.carrier) aleph1In_mem)
        (isOrdinal_cardSuccIn (M := M.carrier) hκM) with hlt | heq | hgt
    · exact (isOrdinal_cardSuccIn hκM).isTransitive _ hlt
    · change cardSuccIn M.carrier (aleph1In M.carrier) ⊆ cardSuccIn M.carrier κ; rw [heq]
    · exfalso
      have hInj := hasInjectionIn_of_mem_cardSuccIn (M := M.carrier) aleph1In_mem hgt
      exact not_hasInjectionIn_cardSuccIn (M := M.carrier) hκM
        (hasInjectionIn_trans (cardSuccIn_mem hκM) aleph1In_mem hκM hInj
          (hasInjectionIn_of_subset aleph1In_mem h1Sub))
  have hSuccCard := aleph2CC_preserves_cardinals_ge_aleph2 M poset hcc hG (cardSuccIn_mem hκM)
    (isCardinalIn_cardSuccIn hκM) h2Sub
  rcases ZFSet.IsOrdinal.mem_trichotomous
      (isOrdinal_cardSuccIn (M := MG) hκMG) (isOrdinal_cardSuccIn (M := M.carrier) hκM) with
    hlt | heq | hgt
  · exfalso
    obtain ⟨f, hfM, hfI⟩ := hasInjectionIn_of_mem_cardSuccIn (M := M.carrier) hκM hlt
    exact not_hasInjectionIn_cardSuccIn (M := MG) hκMG
      ⟨f, subset_genericExtension poset hG.one_mem hfM, hfI⟩
  · exact heq
  · exact (hSuccCard.2 κ (mem_cardSuccIn_of_isOrdinal hκM hκCard.1)
      (hasInjectionIn_of_mem_cardSuccIn (M := MG) hκMG hgt)).elim

/-- Proper + `ℵ₂`-cc forcing preserves `alephNatIn M n` for every `n : ℕ`. -/
theorem proper_and_aleph2CC_preserves_alephNat (M : CTM.{u}) (poset : ForcingPoset M.carrier)
    (hProp : IsProperIn M.carrier poset) (hcc : HasAleph2CC M.carrier poset)
    {G : Set ZFSet.{u}} (hG : IsGeneric poset G) (n : ℕ) :
    alephNatIn (M.extend poset hG).carrier n = alephNatIn M.carrier n := by
  induction n with
  | zero => rfl
  | succ k ih =>
    cases k with
    | zero => exact proper_preserves_aleph1 M poset hProp hG
    | succ m =>
      have : TransitiveModel M.carrier := M.model
      change cardSuccIn (M.extend poset hG).carrier
          (alephNatIn (M.extend poset hG).carrier (m + 1)) =
        cardSuccIn M.carrier (alephNatIn M.carrier (m + 1))
      rw [ih]
      have h1Sub : aleph1In M.carrier ⊆ alephNatIn M.carrier (m + 1) := by
        clear ih
        induction m with
        | zero => exact fun _ h => h
        | succ r ihr =>
          exact fun z hz => (isOrdinal_alephNatIn (M := M.carrier) (r + 2)).isTransitive _
            (mem_cardSuccIn_of_isOrdinal (alephNatIn_mem (M := M.carrier) (r + 1))
              (isOrdinal_alephNatIn (M := M.carrier) (r + 1))) (ihr hz)
      exact aleph2CC_preserves_cardSuccIn_ge_aleph1 M poset hcc hG
        (alephNatIn_mem (m + 1)) (isCardinalIn_alephNatIn (m + 1)) h1Sub

/-- Proper + `ℵ₂`-cc forcing preserves `alephOmegaIn M`. -/
theorem proper_and_aleph2CC_preserves_alephOmega (M : CTM.{u}) (poset : ForcingPoset M.carrier)
    (hProp : IsProperIn M.carrier poset) (hcc : HasAleph2CC M.carrier poset)
    {G : Set ZFSet.{u}} (hG : IsGeneric poset G) :
    alephOmegaIn (M.extend poset hG).carrier = alephOmegaIn M.carrier := by
  have : TransitiveModel M.carrier := M.model
  have : TransitiveModel (M.extend poset hG).carrier := (M.extend poset hG).model
  ext x; rw [mem_alephOmegaIn_iff, mem_alephOmegaIn_iff]
  exact exists_congr fun n => by
    rw [proper_and_aleph2CC_preserves_alephNat M poset hProp hcc hG n]

/-- Under `GCH`, any set `S ∈ M` of subsets of `X` (`|X| ≤ ℵ₂`) each of size `≤ ℵ₁` has size
`|S| ≤ ℵ₂`. (Universal engine for `|antichains| ≤ ℵ₂`, `|ω₁ → ω₂| ≤ ℵ₂`, `|B_γ| ≤ ℵ₂`, and
`|P_α| ≤ ℵ₂`!) -/
theorem hasInjectionIn_aleph2_of_small_subsets_of_gch {M : Set ZFSet.{u}} [TransitiveModel M]
    (hGCH : GCHIn M) {S X : ZFSet.{u}} (hSM : S ∈ M) (hXM : X ∈ M)
    (hX2 : HasInjectionIn M X (aleph2In M))
    (hSub : S ⊆ TransitiveModel.powersetIn M X)
    (hSmall : ∀ A ∈ S, HasInjectionIn M A (aleph1In M)) :
    HasInjectionIn M S (aleph2In M) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have h2M : aleph2In M ∈ M := aleph2In_mem
  have hW2 : ZFSet.omega.{u} ∈ aleph2In M :=
    isOrdinal_aleph2In.isTransitive _ aleph1In_mem_aleph2In
      (mem_cardSuccIn_of_isOrdinal hW isOrdinal_omega)
  have h2Reg : IsRegularCardinalIn M (aleph2In M) :=
    (isRegularCardinalIn_cardSuccIn h1M isCardinalIn_aleph1In (omega_subset_alephNatIn 1)).1
  obtain ⟨e, heM, heInj⟩ := hX2
  -- Build the family `F_pow : β ↦ powersetIn M β` for `β ∈ ω₂`, whose union `U` has size `≤ ℵ₂`.
  have hPowDef : Definable2 M (fun β P => P = TransitiveModel.powersetIn M β) := by
    refine (DefinablePred.all ((PureDelta0.mem 0 2).toPureFormula.toDefinablePred.iff
      (PureDelta0.subset 0 1).toPureFormula.toDefinablePred)).of_iff fun ρ hρ => ?_
    simp only [envCons_zero, envCons_succ]
    constructor
    · intro hAll; ext A; rw [TransitiveModel.mem_powersetIn (hρ 0)]
      exact ⟨fun hA => ⟨hTrans (hρ 1) hA, (hAll A (hTrans (hρ 1) hA)).mp hA⟩,
        fun ⟨hAM, hASub⟩ => (hAll A hAM).mpr hASub⟩
    · intro hEq A hAM; rw [hEq, TransitiveModel.mem_powersetIn (hρ 0), and_iff_right hAM]
  obtain ⟨SPow, hSPowM, hSPowMem⟩ := TransitiveModel.replacement_of_definable hPowDef h2M
    fun β hβ => ⟨TransitiveModel.powersetIn M β,
      ⟨TransitiveModel.powersetIn_mem (hTrans h2M hβ), rfl⟩, fun _ ⟨_, h⟩ => h⟩
  let FPow := ZFSet.sep (fun pr => ∃ β ∈ aleph2In M, ∃ P ∈ SPow,
    pr = ZFSet.pair β P ∧ P = TransitiveModel.powersetIn M β) (ZFSet.prod (aleph2In M) SPow)
  have hFPowM : FPow ∈ M := TransitiveModel.sep_mem_of_definable
    ((DefinablePred.bex_const hTrans h2M (DefinablePred.bex_const hTrans hSPowM
      ((Delta0Pred.isPair hTrans hNe 1 0 2).toDefinable.and
        (hPowDef.reindex (fun | 0 => 1 | _ => 0))))).of_iff fun _ _ => by
      simp only [Function.comp_apply, envCons_zero, envCons_succ])
    (TransitiveModel.prod_mem h2M hSPowM)
  have hFPowFunc : ZFSet.IsFunc (aleph2In M) SPow FPow := by
    refine ⟨ZFSet.sep_subset, fun β hβ => ?_⟩
    have hPM := TransitiveModel.powersetIn_mem (hTrans h2M hβ)
    have hPS : TransitiveModel.powersetIn M β ∈ SPow := (hSPowMem _).mpr ⟨hPM, β, hβ, rfl⟩
    refine ⟨TransitiveModel.powersetIn M β, ZFSet.mem_sep.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨hβ, hPS⟩, β, hβ, _, hPS, rfl, rfl⟩, fun P' hP' => ?_⟩
    obtain ⟨_, _, _, _, _, hEq, hP'Eq⟩ := ZFSet.mem_sep.mp hP'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq; exact hP'Eq
  let U := ZFSet.sUnion (ran FPow)
  have hUM : U ∈ M := TransitiveModel.sUnion_mem (ran_mem hFPowM)
  have hUInj2 : HasInjectionIn M U (aleph2In M) := by
    refine hasInjectionIn_sUnion_of_indexed_card h2M isCardinalIn_aleph2In
      (omega_subset_alephNatIn 2) h2M (hasInjectionIn_refl h2M) hFPowM
      (isFunction_of_isFunc hFPowFunc) (dom_eq_of_isFunc hFPowFunc) fun β hβ => ?_
    have hApp : apply FPow β = TransitiveModel.powersetIn M β := apply_eq_of_mem
      (isFunction_of_isFunc hFPowFunc) (ZFSet.mem_sep.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨hβ, (hSPowMem _).mpr
          ⟨TransitiveModel.powersetIn_mem (hTrans h2M hβ), β, hβ, rfl⟩⟩,
          β, hβ, _, (hSPowMem _).mpr ⟨TransitiveModel.powersetIn_mem (hTrans h2M hβ), β, hβ, rfl⟩,
          rfl, rfl⟩)
    rw [hApp]
    exact hasInjectionIn_trans (TransitiveModel.powersetIn_mem (hTrans h2M hβ))
      (TransitiveModel.powersetIn_mem h1M) h2M
      (hasInjectionIn_powersetIn_of_hasInjectionIn (hTrans h2M hβ) h1M
        (hasInjectionIn_of_mem_cardSuccIn h1M hβ))
      (hGCH (aleph1In M) h1M isCardinalIn_aleph1In (omega_subset_alephNatIn 1))
  -- Map `A ∈ S` injectively into `U` via `A ↦ e[A]`!
  let Φ := ZFSet.sep (fun pr => ∃ A ∈ S, ∃ B ∈ U, pr = ZFSet.pair A B ∧
    (∀ y ∈ B, ∃ x ∈ A, ZFSet.pair x y ∈ e) ∧ ∀ x ∈ A, ∀ y ∈ aleph2In M, ZFSet.pair x y ∈ e → y ∈ B)
    (ZFSet.prod S U)
  have hΦM : Φ ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        -- `0=pr, 1=S, 2=U, 3=e, 4=ω₂`
        ∃ A ∈ ρ 1, ∃ B ∈ ρ 2, ρ 0 = ZFSet.pair A B ∧
          (∀ y ∈ B, ∃ x ∈ A, ZFSet.pair x y ∈ ρ 3) ∧
          ∀ x ∈ A, ∀ y ∈ ρ 4, ZFSet.pair x y ∈ ρ 3 → y ∈ B) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        ((PureDelta0.ball 0 (PureDelta0.bex 2 (PureDelta0.pair_mem 0 1 7))).and
          (PureDelta0.ball 1 (PureDelta0.ball 7 ((PureDelta0.pair_mem 1 0 7).imp
            (PureDelta0.mem 0 2)))))))
    exact TransitiveModel.sep_mem_of_definable ((hRaw.toDefinable1 (M := M)
      [S, U, e, aleph2In M] fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl <;> assumption).of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.prod_mem hSM hUM)
  have hSInjU : HasInjectionIn M S U := by
    refine ⟨Φ, hΦM, ⟨ZFSet.sep_subset, fun A hAS => ?_⟩, fun A₁ hA₁ A₂ hA₂ B _ h1 h2 => ?_⟩
    · have hAX := (TransitiveModel.mem_powersetIn hXM).mp (hSub hAS)
      let B := ran (restrict e A)
      have hBM : B ∈ M := ran_mem (restrict_mem heM hAX.1)
      have hBMem : ∀ y, y ∈ B ↔ ∃ x ∈ A, ZFSet.pair x y ∈ e := fun y => by
        simp only [B, mem_ran, mem_restrict]
        exact ⟨fun ⟨x, hxe, x', hx'A, y', hEq⟩ =>
            let ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq; ⟨x, hx'A, hxe⟩,
          fun ⟨x, hxA, hxe⟩ => ⟨x, hxe, x, hxA, y, rfl⟩⟩
      have hBSub2 : B ⊆ aleph2In M := fun y hy =>
        let ⟨_, _, hxe⟩ := (hBMem y).mp hy; (ZFSet.pair_mem_prod.mp (heInj.1.1 hxe)).2
      have hBInj1 : HasInjectionIn M B (aleph1In M) := by
        refine hasInjectionIn_trans hBM hAX.1 h1M (hasInjectionIn_of_hasSurjectionIn hBM hAX.1
          ⟨restrict e A, restrict_mem heM hAX.1, ⟨fun z hz => by
              obtain ⟨hze, x, hxA, y, rfl⟩ := mem_restrict.mp hz
              exact ZFSet.pair_mem_prod.mpr ⟨hxA, (hBMem y).mpr ⟨x, hxA, hze⟩⟩,
            fun x hxA => let ⟨y, hxy, hu⟩ := heInj.1.2 x (hAX.2 hxA)
              ⟨y, pair_mem_restrict.mpr ⟨hxy, hxA⟩, fun y' hy' => hu y' (mem_restrict.mp hy').1⟩⟩,
            fun y hy => let ⟨x, hxA, hxe⟩ := (hBMem y).mp hy
              ⟨x, hxA, pair_mem_restrict.mpr ⟨hxe, hxA⟩⟩⟩) (hSmall A hAS)
      obtain ⟨β, hβ2, hβBnd⟩ := exists_bound_lt_of_regular h2M h2Reg hW2 hBM hBSub2
        ⟨aleph1In M, aleph1In_mem_aleph2In, hBInj1⟩
      have hBU : B ∈ U := ZFSet.mem_sUnion.mpr ⟨TransitiveModel.powersetIn M β,
        mem_ran.mpr ⟨β, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
          ⟨hβ2, (hSPowMem _).mpr ⟨TransitiveModel.powersetIn_mem (hTrans h2M hβ2), β, hβ2, rfl⟩⟩,
          β, hβ2, _, (hSPowMem _).mpr
            ⟨TransitiveModel.powersetIn_mem (hTrans h2M hβ2), β, hβ2, rfl⟩,
          rfl, rfl⟩⟩,
        (TransitiveModel.mem_powersetIn (hTrans h2M hβ2)).mpr ⟨hBM, hβBnd⟩⟩
      refine ⟨B, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hAS, hBU⟩, A, hAS, B, hBU, rfl,
        fun y hy => (hBMem y).mp hy, fun x hxA y _ hxy => (hBMem y).mpr ⟨x, hxA, hxy⟩⟩,
        fun B' hB' => ?_⟩
      obtain ⟨_, _, _, _, _, hEq, hB'1, hB'2⟩ := ZFSet.mem_sep.mp hB'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
      ext y; rw [hBMem y]
      exact ⟨hB'1 y, fun ⟨x, hxA, hxy⟩ =>
        hB'2 x hxA y (ZFSet.pair_mem_prod.mp (heInj.1.1 hxy)).2 hxy⟩
    · obtain ⟨_, _, _, _, _, hEq1, h1a, h1b⟩ := ZFSet.mem_sep.mp h1
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq1
      obtain ⟨_, _, _, _, _, hEq2, h2a, h2b⟩ := ZFSet.mem_sep.mp h2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq2
      have hX1 := ((TransitiveModel.mem_powersetIn hXM).mp (hSub hA₁)).2
      have hX2' := ((TransitiveModel.mem_powersetIn hXM).mp (hSub hA₂)).2
      ext x; constructor
      · intro hx1
        obtain ⟨y, hxy, _⟩ := heInj.1.2 x (hX1 hx1)
        have hy2 := (ZFSet.pair_mem_prod.mp (heInj.1.1 hxy)).2
        obtain ⟨x', hx'2, hx'y⟩ := h2a y (h1b x hx1 y hy2 hxy)
        exact (heInj.2 x (hX1 hx1) x' (hX2' hx'2) y hy2 hxy hx'y) ▸ hx'2
      · intro hx2
        obtain ⟨y, hxy, _⟩ := heInj.1.2 x (hX2' hx2)
        have hy2 := (ZFSet.pair_mem_prod.mp (heInj.1.1 hxy)).2
        obtain ⟨x', hx'1, hx'y⟩ := h1a y (h2b x hx2 y hy2 hxy)
        exact (heInj.2 x (hX2' hx2) x' (hX1 hx'1) y hy2 hxy hx'y) ▸ hx'1
  exact hasInjectionIn_trans hSM hUM h2M hSInjU hUInj2

/-- Under `GCH`, `|funsIn M ω₂ ω₂| ≤ ℵ₃`. -/
theorem hasInjectionIn_funsIn_aleph2_aleph2_of_gch {M : Set ZFSet.{u}} [TransitiveModel M]
    (hGCH : GCHIn M) :
    HasInjectionIn M (TransitiveModel.funsIn M (aleph2In M) (aleph2In M)) (aleph3In M) := by
  have h2M : aleph2In M ∈ M := aleph2In_mem
  have h3M : aleph3In M ∈ M := aleph3In_mem
  have hProdM := TransitiveModel.prod_mem h2M h2M
  exact hasInjectionIn_trans (TransitiveModel.funsIn_mem h2M h2M)
    (TransitiveModel.powersetIn_mem hProdM) h3M
    (hasInjectionIn_of_subset (TransitiveModel.funsIn_mem h2M h2M) fun f hf =>
      let ⟨hfM, hfFunc⟩ := (TransitiveModel.mem_funsIn h2M h2M).mp hf
      (TransitiveModel.mem_powersetIn hProdM).mpr ⟨hfM, hfFunc.1⟩)
    (hasInjectionIn_trans (TransitiveModel.powersetIn_mem hProdM)
      (TransitiveModel.powersetIn_mem h2M) h3M
      (hasInjectionIn_powersetIn_of_hasInjectionIn hProdM h2M
        (hasInjectionIn_card_prod_self h2M isCardinalIn_aleph2In (omega_subset_alephNatIn 2)))
      (hGCH (aleph2In M) h2M isCardinalIn_aleph2In (omega_subset_alephNatIn 2)))

/-- Every initial stage `P_γ` (`γ ≤ ω₂^M`) inherits `HasAleph2CC` from `laverIterPoset M`. -/
theorem laverIter_stage_hasAleph2CC (M : CTM.{u}) (hCH : CHIn M.carrier)
    {γ : ZFSet.{u}} (hγ : γ ∈ insert (aleph2In M.carrier) (aleph2In M.carrier)) :
    HasAleph2CC M.carrier (csIterPoset M (laverIterSpec M) hγ) := by
  have : TransitiveModel M.carrier := M.model
  have h2In : aleph2In M.carrier ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
    ZFSet.mem_insert _ _
  have hγSub : γ ⊆ aleph2In M.carrier := csIter_subset_kappa (laverIterSpec M) hγ
  have hγM := csIter_mem_M (laverIterSpec M) hγ
  have h2M : aleph2In M.carrier ∈ M.carrier := aleph2In_mem
  intro A hAM hAAnti
  refine laverIterPoset_hasAleph2CC M hCH A hAM ⟨fun p hp =>
      csIterP_mono (laverIterSpec M) hγM h2M hγSub (hAAnti.1 hp),
    fun p hp q hq hne ⟨u, huP, hup, huq⟩ => ?_⟩
  have hrP := csIterP_restrict_mem (laverIterSpec M) (csIter_isOrdinal (laverIterSpec M) hγ)
    hγM h2M huP
  have hRestrSelf : ∀ {x}, x ∈ (csIterPoset M (laverIterSpec M) hγ).P → restrict x γ = x := by
    intro x hx
    have hxS := (mem_csIterP (laverIterSpec M) hγ).mp hx
    ext z; rw [mem_restrict]
    exact ⟨fun h => h.1, fun hz => let ⟨δ, v, hE⟩ := hxS.2.1.1 z hz
      ⟨hz, δ, hxS.2.2.1 (mem_dom.mpr ⟨v, hE ▸ hz⟩), v, hE⟩⟩
  have hRestrP : restrict p γ = p := hRestrSelf (hAAnti.1 hp)
  have hRestrQ : restrict q γ = q := hRestrSelf (hAAnti.1 hq)
  exact hAAnti.2 p hp q hq hne ⟨restrict u γ, hrP,
    hRestrP ▸ csIter_le_restrict (laverIterSpec M) hγ h2In hup,
    hRestrQ ▸ csIter_le_restrict (laverIterSpec M) hγ h2In huq⟩

private theorem lm_isFunction_wfRecGraph (G : ZFSet.{u} → ZFSet.{u} → ZFSet.{u}) (a : ZFSet.{u}) :
    IsFunction (wfRecGraph G a) := by
  refine ⟨fun z hz => let ⟨x, _, hEq⟩ := mem_wfRecGraph.mp hz; ⟨x, wfRec G x, hEq⟩,
    fun x y₁ y₂ h1 h2 => ?_⟩
  obtain ⟨x₁, _, hE1⟩ := mem_wfRecGraph.mp h1; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE1
  obtain ⟨x₂, _, hE2⟩ := mem_wfRecGraph.mp h2; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE2
  rfl

/-- Helper for `hasInjectionIn_laverIterP_aleph2`: under `GCH`, if stage `P_γ` has size `≤ ℵ₂`
and `HasAleph2CC`, then `laverNiceB M P_γ le_γ` has size `≤ ℵ₂`. -/
private theorem hasInjectionIn_laverNiceB_aleph2 (M : CTM.{u}) (hGCH : GCHIn M.carrier)
    {γ : ZFSet.{u}} (hγ2 : γ ∈ aleph2In M.carrier)
    (hPγ2 : HasInjectionIn M.carrier (csIterP M (laverIterSpec M) γ) (aleph2In M.carrier)) :
    HasInjectionIn M.carrier
      (laverNiceB M.carrier (csIterP M (laverIterSpec M) γ) (csIterLe M (laverIterSpec M) γ))
      (aleph2In M.carrier) := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have hW : ZFSet.omega.{u} ∈ M.carrier := TransitiveModel.omega_mem
  have h1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have h2M : aleph2In M.carrier ∈ M.carrier := aleph2In_mem
  have hCH : CHIn M.carrier := gchIn_implies_chIn hGCH
  have hγIn : γ ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) := ZFSet.mem_insert_of_mem _ hγ2
  let Pγ := csIterPoset M (laverIterSpec M) hγIn
  have hccγ : HasAleph2CC M.carrier Pγ := laverIter_stage_hasAleph2CC M hCH hγIn
  have hCkImgCnt : IsCountableIn M.carrier (finSeqsCkImg M.carrier) :=
    isCountableIn_of_hasSurjectionIn (finSeqsCkImg_mem M.carrier)
      (finSeqs_mem_of_mem hW) ⟨finSeqsCkMap M.carrier, finSeqsCkMap_mem M.carrier,
        finSeqsCkMap_isFunc M.carrier, fun c hc => let ⟨s, hs, hcs⟩ := mem_finSeqsCkImg.mp hc
          ⟨s, hs, pair_mem_finSeqsCkMap.mpr ⟨hs, hcs⟩⟩⟩ isCountableIn_finSeqs_omega
  have hProdM := TransitiveModel.prod_mem (finSeqsCkImg_mem M.carrier) Pγ.P_mem
  have hProd2 : HasInjectionIn M.carrier (ZFSet.prod (finSeqsCkImg M.carrier) Pγ.P)
      (aleph2In M.carrier) :=
    hasInjectionIn_trans hProdM (TransitiveModel.prod_mem h2M h2M) h2M
      (hasInjectionIn_prod_map (finSeqsCkImg_mem M.carrier) Pγ.P_mem h2M h2M
        (hasInjectionIn_trans (finSeqsCkImg_mem M.carrier) hW h2M hCkImgCnt
          (hasInjectionIn_of_subset hW (omega_subset_alephNatIn 2))) hPγ2)
      (hasInjectionIn_card_prod_self h2M isCardinalIn_aleph2In (omega_subset_alephNatIn 2))
  refine hasInjectionIn_aleph2_of_small_subsets_of_gch hGCH
    (laverNiceB_mem Pγ.P_mem Pγ.le_mem) hProdM hProd2
    (fun τ hτ => let ⟨hτM, hτSub, _⟩ := (mem_laverNiceB Pγ.P_mem).mp hτ
      (TransitiveModel.mem_powersetIn hProdM).mpr ⟨hτM, hτSub⟩)
    fun τ hτ => ?_
  obtain ⟨hτM, hτSub, hτAnti⟩ := (mem_laverNiceB Pγ.P_mem).mp hτ
  let Fib := ZFSet.sep (fun pr => ∃ c ∈ finSeqsCkImg M.carrier,
    ∃ B ∈ TransitiveModel.powersetIn M.carrier τ, pr = ZFSet.pair c B ∧
      (∀ z ∈ B, z ∈ τ ∧ ∃ q ∈ Pγ.P, z = ZFSet.pair c q) ∧
      ∀ q ∈ Pγ.P, ZFSet.pair c q ∈ τ → ZFSet.pair c q ∈ B)
    (ZFSet.prod (finSeqsCkImg M.carrier) (TransitiveModel.powersetIn M.carrier τ))
  have hFibM : Fib ∈ M.carrier := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ c ∈ ρ 1, ∃ B ∈ ρ 2, ρ 0 = ZFSet.pair c B ∧
          (∀ z ∈ B, z ∈ ρ 3 ∧ ∃ q ∈ ρ 4, z = ZFSet.pair c q) ∧
          ∀ q ∈ ρ 4, ZFSet.pair c q ∈ ρ 3 → ZFSet.pair c q ∈ B) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        ((PureDelta0.ball 0 ((PureDelta0.mem 0 6).and
          (PureDelta0.bex 7 (PureDelta0.isPair 3 0 1)))).and
          (PureDelta0.ball 6 ((PureDelta0.pair_mem 2 0 6).imp (PureDelta0.pair_mem 2 0 1))))))
    exact TransitiveModel.sep_mem_of_definable ((hRaw.toDefinable1 (M := M.carrier)
      [finSeqsCkImg M.carrier, TransitiveModel.powersetIn M.carrier τ, τ, Pγ.P] fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl
        · exact finSeqsCkImg_mem M.carrier
        · exact TransitiveModel.powersetIn_mem hτM
        · exact hτM
        · exact Pγ.P_mem).of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
        List.getD_cons_succ])
      (TransitiveModel.prod_mem (finSeqsCkImg_mem M.carrier)
        (TransitiveModel.powersetIn_mem hτM))
  have hFibFunc : ZFSet.IsFunc (finSeqsCkImg M.carrier)
      (TransitiveModel.powersetIn M.carrier τ) Fib := by
    refine ⟨ZFSet.sep_subset, fun c hc => ?_⟩
    let Bc := ZFSet.sep (fun z => ∃ q ∈ Pγ.P, z = ZFSet.pair c q) τ
    have hBcM : Bc ∈ M.carrier := TransitiveModel.sep_mem_of_definable
      (((PureDelta0.bex 1 (PureDelta0.isPair 3 0 1)).toDefinable1 [Pγ.P, c] fun z hz => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl
          · exact Pγ.P_mem
          · exact hTrans (finSeqsCkImg_mem M.carrier) hc).of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
          List.getD_cons_succ]) hτM
    have hBcP : Bc ∈ TransitiveModel.powersetIn M.carrier τ :=
      (TransitiveModel.mem_powersetIn hτM).mpr ⟨hBcM, ZFSet.sep_subset⟩
    refine ⟨Bc, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hc, hBcP⟩, c, hc, Bc, hBcP, rfl,
      fun z hz => ZFSet.mem_sep.mp hz,
      fun q hq hcq => ZFSet.mem_sep.mpr ⟨hcq, q, hq, rfl⟩⟩, fun B' hB' => ?_⟩
    obtain ⟨_, _, _, _, _, hEq, hB'1, hB'2⟩ := ZFSet.mem_sep.mp hB'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
    ext z; rw [ZFSet.mem_sep]
    exact ⟨hB'1 z, fun ⟨hzτ, q, hq, hE⟩ => hE ▸ hB'2 q hq (hE ▸ hzτ)⟩
  have hτSubU : τ ⊆ ZFSet.sUnion (ran Fib) := fun z hz => by
    obtain ⟨c, hc, q, hq, rfl⟩ := ZFSet.mem_prod.mp (hτSub hz)
    have hApp := pair_apply_mem (isFunction_of_isFunc hFibFunc)
      (dom_eq_of_isFunc hFibFunc ▸ hc)
    obtain ⟨_, _, _, _, _, hEq, _, hB2⟩ := ZFSet.mem_sep.mp hApp
    obtain ⟨rfl, hBEq⟩ := ZFSet.pair_inj.mp hEq
    exact ZFSet.mem_sUnion.mpr ⟨apply Fib c, mem_ran.mpr ⟨c, hApp⟩, hBEq ▸ hB2 q hq hz⟩
  refine hasInjectionIn_trans hτM (TransitiveModel.sUnion_mem (ran_mem hFibM)) h1M
    (hasInjectionIn_of_subset hτM hτSubU)
    (hasInjectionIn_sUnion_of_indexed_card h1M isCardinalIn_aleph1In
      (omega_subset_alephNatIn 1) (finSeqsCkImg_mem M.carrier)
      (hasInjectionIn_trans (finSeqsCkImg_mem M.carrier) hW h1M hCkImgCnt
        (hasInjectionIn_of_subset hW (omega_subset_alephNatIn 1)))
      hFibM (isFunction_of_isFunc hFibFunc) (dom_eq_of_isFunc hFibFunc) fun c hc => ?_)
  have hApp := pair_apply_mem (isFunction_of_isFunc hFibFunc) (dom_eq_of_isFunc hFibFunc ▸ hc)
  obtain ⟨_, _, _, B, hBP, hEq, hB1, _⟩ := ZFSet.mem_sep.mp hApp
  obtain ⟨rfl, hBEq⟩ := ZFSet.pair_inj.mp hEq
  have hBM := ((TransitiveModel.mem_powersetIn hτM).mp hBP).1
  rw [hBEq]
  have hRanAnti : Pγ.IsAntichain (ran B) := by
    refine ⟨fun q hq => by
        obtain ⟨c', hc'q⟩ := mem_ran.mp hq
        obtain ⟨_, q', hq'P, hE⟩ := hB1 _ hc'q
        exact (ZFSet.pair_inj.mp hE).2 ▸ hq'P,
      fun p₁ hp₁ p₂ hp₂ hne => ?_⟩
    obtain ⟨c₁, hc₁⟩ := mem_ran.mp hp₁; obtain ⟨hc₁τ, q₁, hq₁, hE1⟩ := hB1 _ hc₁
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE1.symm
    obtain ⟨c₂, hc₂⟩ := mem_ran.mp hp₂; obtain ⟨hc₂τ, q₂, hq₂, hE2⟩ := hB1 _ hc₂
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE2.symm
    exact hτAnti c hc q₁ hq₁ q₂ hq₂ hc₁τ hc₂τ hne
  have hBInjRan : HasInjectionIn M.carrier B (ran B) := by
    let g := ZFSet.sep (fun pr => ∃ z ∈ B, ∃ q ∈ ran B, pr = ZFSet.pair z q ∧
      z = ZFSet.pair c q) (ZFSet.prod B (ran B))
    have hgM : g ∈ M.carrier := TransitiveModel.sep_mem_of_definable
      (((PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
          (PureDelta0.isPair 5 0 1)))).toDefinable1 [B, ran B, c] fun z hz => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl | rfl
          · exact hBM
          · exact ran_mem hBM
          · exact hTrans (finSeqsCkImg_mem M.carrier) hc).of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
          List.getD_cons_succ]) (TransitiveModel.prod_mem hBM (ran_mem hBM))
    refine ⟨g, hgM, ⟨ZFSet.sep_subset, fun z hz => ?_⟩, fun z₁ _ z₂ _ q _ h1 h2 => ?_⟩
    · obtain ⟨_, q, hq, rfl⟩ := hB1 z hz
      have hqR : q ∈ ran B := mem_ran.mpr ⟨c, hz⟩
      refine ⟨q, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hz, hqR⟩,
        _, hz, q, hqR, rfl, rfl⟩, fun q' hq' => ?_⟩
      obtain ⟨_, _, _, _, _, hE1, hE2⟩ := ZFSet.mem_sep.mp hq'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE1
      exact (ZFSet.pair_inj.mp hE2).2.symm
    · obtain ⟨_, _, _, _, _, hE1, hz1⟩ := ZFSet.mem_sep.mp h1
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE1
      obtain ⟨_, _, _, _, _, hE2, hz2⟩ := ZFSet.mem_sep.mp h2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE2
      exact hz1.trans hz2.symm
  exact hasInjectionIn_trans hBM (ran_mem hBM) h1M hBInjRan
    (hccγ (ran B) (ran_mem hBM) hRanAnti)

/-- Under `GCH`, every stage `csIterP M (laverIterSpec M) α` (`α ≤ ω₂^M`) has size `≤ ℵ₂`. -/
theorem hasInjectionIn_laverIterP_aleph2 (M : CTM.{u}) (hGCH : GCHIn M.carrier)
    {α : ZFSet.{u}} (hα : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier)) :
    HasInjectionIn M.carrier (csIterP M (laverIterSpec M) α) (aleph2In M.carrier) := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have hW : ZFSet.omega.{u} ∈ M.carrier := TransitiveModel.omega_mem
  have h1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have h2M : aleph2In M.carrier ∈ M.carrier := aleph2In_mem
  induction hrk : α.rank using WellFoundedLT.induction generalizing α with
  | ind rk ih =>
    have hαM := csIter_mem_M (laverIterSpec M) hα
    have hαSub2 := csIter_subset_kappa (laverIterSpec M) hα
    have hPαM := csIterP_mem (laverIterSpec M) hαM
    have hStageB2 : ∀ γ ∈ α,
        HasInjectionIn M.carrier
          (laverNiceB M.carrier (csIterP M (laverIterSpec M) γ) (csIterLe M (laverIterSpec M) γ))
          (aleph2In M.carrier) := fun γ hγα =>
      hasInjectionIn_laverNiceB_aleph2 M hGCH (hαSub2 hγα)
        (ih γ.rank (hrk ▸ ZFSet.rank_lt_of_mem hγα) (ZFSet.mem_insert_of_mem _ (hαSub2 hγα)) rfl)
    -- Now `Uα := ⋃_{γ ∈ α} laverNiceB M P_γ le_γ` has size `≤ ℵ₂`, and `P_α` is small subsets!
    let rα := wfRecGraph (csIterStep M (laverIterSpec M)) α
    have hrαM : rα ∈ M.carrier := wfRecGraph_mem
      (fun _ hx _ hr => csIterStep_mem (laverIterSpec M) hx hr)
      (definable3_csIterStep (laverIterSpec M)) hαM
    obtain ⟨Uα, hUαM, hUαMem⟩ := exists_csIterStepU (laverIterSpec M) hαM hrαM
    -- Map `γ ∈ α` to `laverNiceB M P_γ le_γ`!
    let BMap := ZFSet.sep (fun pr => ∃ γ ∈ α, ∃ B ∈ TransitiveModel.powersetIn M.carrier Uα,
      pr = ZFSet.pair γ B ∧ ∃ Pγ leγ, ZFSet.pair γ (ZFSet.pair Pγ leγ) ∈ rα ∧
        B = laverNiceB M.carrier Pγ leγ)
      (ZFSet.prod α (TransitiveModel.powersetIn M.carrier Uα))
    have hBMapM : BMap ∈ M.carrier := by
      have hBDef := definable_laverNiceB M.carrier
      have hD1 : Definable1 M.carrier (fun pr => ∃ γ ∈ α,
          ∃ B ∈ TransitiveModel.powersetIn M.carrier Uα, pr = ZFSet.pair γ B ∧
            ∃ pairPL ∈ ran rα, ZFSet.pair γ pairPL ∈ rα ∧
              ∃ Pγ ∈ M.carrier, ∃ leγ ∈ M.carrier,
                pairPL = ZFSet.pair Pγ leγ ∧ B = laverNiceB M.carrier Pγ leγ) :=
        (DefinablePred.bex_const hTrans hαM
          (DefinablePred.bex_const hTrans (TransitiveModel.powersetIn_mem hUαM)
            ((Delta0Pred.isPair hTrans TransitiveModel.nonempty 1 0 2).toDefinable.and
              (DefinablePred.bex_const hTrans (ran_mem hrαM)
                ((Delta0Pred.pair_mem_const hTrans TransitiveModel.nonempty hrαM
                  2 0).toDefinable.and
                  (DefinablePred.ex (DefinablePred.ex
                    ((Delta0Pred.isPair hTrans TransitiveModel.nonempty 1 0 2).toDefinable.and
                      (hBDef.reindex (fun | 0 => 1 | 1 => 0 | _ => 3)))))))))).of_iff fun _ _ => by
          simp only [Function.comp_apply, envCons_zero, envCons_succ]
      refine TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => ?_)
        (TransitiveModel.prod_mem hαM (TransitiveModel.powersetIn_mem hUαM))
      refine exists_congr fun γ => and_congr_right fun hγα => exists_congr fun B =>
        and_congr_right fun _ => and_congr_right fun _ =>
        ⟨fun ⟨pr, _, hγpr, Pγ, _, leγ, _, hEq, hB⟩ => ⟨Pγ, leγ, hEq ▸ hγpr, hB⟩,
          fun ⟨Pγ, leγ, hγpr, hB⟩ => by
            obtain ⟨_, rfl, rfl⟩ := (pair_mem_wfRecGraph_csIter (laverIterSpec M)).mp hγpr
            exact ⟨ZFSet.pair _ _, mem_ran.mpr ⟨γ, hγpr⟩, hγpr,
              _, csIterP_mem (laverIterSpec M) (hTrans hαM hγα),
              _, csIterLe_mem (laverIterSpec M) (hTrans hαM hγα), rfl, hB⟩⟩
    have hrαFn : IsFunction rα := lm_isFunction_wfRecGraph (csIterStep M (laverIterSpec M)) α
    have hBMapFunc : ZFSet.IsFunc α (TransitiveModel.powersetIn M.carrier Uα) BMap := by
      refine ⟨ZFSet.sep_subset, fun γ hγα => ?_⟩
      have hγPair : ZFSet.pair γ (ZFSet.pair (csIterP M (laverIterSpec M) γ)
          (csIterLe M (laverIterSpec M) γ)) ∈ rα :=
        (pair_mem_wfRecGraph_csIter (laverIterSpec M)).mpr ⟨hγα, rfl, rfl⟩
      let Bγ := laverNiceB M.carrier (csIterP M (laverIterSpec M) γ)
        (csIterLe M (laverIterSpec M) γ)
      have hBγM : Bγ ∈ M.carrier := laverNiceB_mem
        (csIterP_mem (laverIterSpec M) (hTrans hαM hγα))
        (csIterLe_mem (laverIterSpec M) (hTrans hαM hγα))
      have hBγP : Bγ ∈ TransitiveModel.powersetIn M.carrier Uα :=
        (TransitiveModel.mem_powersetIn hUαM).mpr ⟨hBγM, fun x hx =>
          (hUαMem x).mpr ⟨hrαFn, γ, hγα, _, _, hγPair, hx⟩⟩
      refine ⟨Bγ, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hγα, hBγP⟩, γ, hγα, Bγ, hBγP, rfl,
        _, _, hγPair, rfl⟩, fun B' hB' => ?_⟩
      obtain ⟨_, _, _, _, _, hEq, P', le', hγP', hB'Eq⟩ := ZFSet.mem_sep.mp hB'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hrαFn.2 γ _ _ hγP' hγPair)
      exact hB'Eq
    have hUαSub : Uα ⊆ ZFSet.sUnion (ran BMap) := fun x hx => by
      obtain ⟨_, γ, hγα, Pγ, leγ, hγP, hxB⟩ := (hUαMem x).mp hx
      have hγPair : ZFSet.pair γ (ZFSet.pair (csIterP M (laverIterSpec M) γ)
          (csIterLe M (laverIterSpec M) γ)) ∈ rα :=
        (pair_mem_wfRecGraph_csIter (laverIterSpec M)).mpr ⟨hγα, rfl, rfl⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hrαFn.2 γ _ _ hγP hγPair)
      have hApp := pair_apply_mem (isFunction_of_isFunc hBMapFunc)
        (dom_eq_of_isFunc hBMapFunc ▸ hγα)
      obtain ⟨_, _, _, _, _, hEq, P', le', hγP', hBEq⟩ := ZFSet.mem_sep.mp hApp
      obtain ⟨rfl, hAEq⟩ := ZFSet.pair_inj.mp hEq
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hrαFn.2 γ _ _ hγP' hγPair)
      exact ZFSet.mem_sUnion.mpr ⟨apply BMap γ, mem_ran.mpr ⟨γ, hApp⟩, hAEq ▸ hBEq.symm ▸ hxB⟩
    have hUα2 : HasInjectionIn M.carrier Uα (aleph2In M.carrier) := by
      refine hasInjectionIn_trans hUαM (TransitiveModel.sUnion_mem (ran_mem hBMapM)) h2M
        (hasInjectionIn_of_subset hUαM hUαSub)
        (hasInjectionIn_sUnion_of_indexed_card h2M isCardinalIn_aleph2In
          (omega_subset_alephNatIn 2) hαM (hasInjectionIn_of_subset hαM hαSub2)
          hBMapM (isFunction_of_isFunc hBMapFunc) (dom_eq_of_isFunc hBMapFunc) fun γ hγα => ?_)
      have hApp := pair_apply_mem (isFunction_of_isFunc hBMapFunc)
        (dom_eq_of_isFunc hBMapFunc ▸ hγα)
      obtain ⟨_, _, _, _, _, hEq, P', le', hγP', hBEq⟩ := ZFSet.mem_sep.mp hApp
      obtain ⟨rfl, hAEq⟩ := ZFSet.pair_inj.mp hEq
      have hγPair : ZFSet.pair γ (ZFSet.pair (csIterP M (laverIterSpec M) γ)
          (csIterLe M (laverIterSpec M) γ)) ∈ rα :=
        (pair_mem_wfRecGraph_csIter (laverIterSpec M)).mpr ⟨hγα, rfl, rfl⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hrαFn.2 γ _ _ hγP' hγPair)
      rw [hAEq, hBEq]; exact hStageB2 γ hγα
    -- Finally, `P_α ⊆ powersetIn M (α × Uα)` and every `p ∈ P_α` has size `≤ ℵ₀ ≤ ℵ₁`!
    have hProdM := TransitiveModel.prod_mem hαM hUαM
    have hProd2 : HasInjectionIn M.carrier (ZFSet.prod α Uα) (aleph2In M.carrier) :=
      hasInjectionIn_trans hProdM (TransitiveModel.prod_mem h2M h2M) h2M
        (hasInjectionIn_prod_map hαM hUαM h2M h2M (hasInjectionIn_of_subset hαM hαSub2) hUα2)
        (hasInjectionIn_card_prod_self h2M isCardinalIn_aleph2In (omega_subset_alephNatIn 2))
    refine hasInjectionIn_aleph2_of_small_subsets_of_gch hGCH hPαM hProdM hProd2 (fun p hp => ?_)
      fun p hp => ?_
    · have hpS := (mem_csIterP (laverIterSpec M) hα).mp hp
      refine (TransitiveModel.mem_powersetIn hProdM).mpr ⟨hpS.1, fun z hz => ?_⟩
      obtain ⟨γ, v, rfl⟩ := hpS.2.1.1 z hz
      have hγd : γ ∈ dom p := mem_dom.mpr ⟨v, hz⟩
      have hγα : γ ∈ α := hpS.2.2.1 hγd
      have hvEq : v = apply p γ := (apply_eq_of_mem hpS.2.1 hz).symm
      have hvB : v ∈ (laverIterSpec M).stageB γ (csIterP M (laverIterSpec M) γ)
          (csIterLe M (laverIterSpec M) γ) :=
        (csIterStageQ_B (laverIterSpec M) (hαSub2 hγα)) ▸ (hvEq ▸ (hpS.2.2.2.2 γ hγα hγd).1)
      exact ZFSet.pair_mem_prod.mpr ⟨hγα, (hUαMem v).mpr ⟨hrαFn, γ, hγα, _, _,
        (pair_mem_wfRecGraph_csIter (laverIterSpec M)).mpr ⟨hγα, rfl, rfl⟩, hvB⟩⟩
    · have hpS := (mem_csIterP (laverIterSpec M) hα).mp hp
      -- `p` bijects with `dom p`, which is countable, hence injects into `ω₁`!
      let π := ZFSet.sep (fun pr => ∃ z ∈ p, ∃ γ ∈ dom p, ∃ v ∈ Uα,
        z = ZFSet.pair γ v ∧ pr = ZFSet.pair z γ) (ZFSet.prod p (dom p))
      have hπM : π ∈ M.carrier := TransitiveModel.sep_mem_of_definable
        (((PureDelta0.bex 1 (PureDelta0.bex 3 (PureDelta0.bex 5
            ((PureDelta0.isPair 1 0 2).and (PureDelta0.isPair 2 1 3))))).toDefinable1
          [p, dom p, Uα] fun z hz => by
            simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
            rcases hz with rfl | rfl | rfl
            · exact hpS.1
            · exact dom_mem hpS.1
            · exact hUαM).of_iff fun _ _ => by
          simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
            List.getD_cons_succ]) (TransitiveModel.prod_mem hpS.1 (dom_mem hpS.1))
      have hpInjDom : HasInjectionIn M.carrier p (dom p) := by
        refine ⟨π, hπM, ⟨ZFSet.sep_subset, fun z hz => ?_⟩, fun z₁ hz₁ z₂ hz₂ γ _ h1 h2 => ?_⟩
        · obtain ⟨γ, v, rfl⟩ := hpS.2.1.1 z hz
          have hγd : γ ∈ dom p := mem_dom.mpr ⟨v, hz⟩
          have hγα : γ ∈ α := hpS.2.2.1 hγd
          have hvB : v ∈ (laverIterSpec M).stageB γ (csIterP M (laverIterSpec M) γ)
              (csIterLe M (laverIterSpec M) γ) :=
            (csIterStageQ_B (laverIterSpec M) (hαSub2 hγα)) ▸
              ((apply_eq_of_mem hpS.2.1 hz).symm ▸ (hpS.2.2.2.2 γ hγα hγd).1)
          have hvU : v ∈ Uα := (hUαMem v).mpr ⟨hrαFn, γ, hγα, _, _,
            (pair_mem_wfRecGraph_csIter (laverIterSpec M)).mpr ⟨hγα, rfl, rfl⟩, hvB⟩
          refine ⟨γ, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hz, hγd⟩,
            _, hz, γ, hγd, v, hvU, rfl, rfl⟩, fun γ' hγ' => ?_⟩
          obtain ⟨_, _, _, γ'', _, v'', _, hzEq, hEq⟩ := ZFSet.mem_sep.mp hγ'
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
          exact (ZFSet.pair_inj.mp hzEq).1.symm
        · obtain ⟨_, _, _, _, _, v₁, _, hz1, hE1⟩ := ZFSet.mem_sep.mp h1
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE1
          obtain ⟨_, _, _, _, _, v₂, _, hz2, hE2⟩ := ZFSet.mem_sep.mp h2
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE2
          rw [hz1, hz2, hpS.2.1.2 γ v₁ v₂ (hz1 ▸ hz₁) (hz2 ▸ hz₂)]
      exact hasInjectionIn_trans hpS.1 (dom_mem hpS.1) h1M hpInjDom
        (hasInjectionIn_trans (dom_mem hpS.1) hW h1M hpS.2.2.2.1
          (hasInjectionIn_of_subset hW (omega_subset_alephNatIn 1)))

/-- Cardinal upper bounds in `M[G]` for `G` generic for `laverIterPoset M` under `GCH`:
`𝒫^{M[G]}(ω₁) ↪ ω₂`, `𝒫^{M[G]}(ω) ↪ ω₂`, and `𝒫^{M[G]}(ω₂) ↪ ω₃`. -/
theorem laverIter_cardinal_upper_bounds (M : CTM.{u}) (hGCH : GCHIn M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric (laverIterPoset M) G) :
    let MG := (M.extend (laverIterPoset M) hG).carrier
    haveI : TransitiveModel MG := (M.extend (laverIterPoset M) hG).model
    HasInjectionIn MG (TransitiveModel.powersetIn MG (aleph1In MG)) (aleph2In MG) ∧
    HasInjectionIn MG (TransitiveModel.powersetIn MG ZFSet.omega.{u}) (aleph2In MG) ∧
    HasInjectionIn MG (TransitiveModel.powersetIn MG (aleph2In MG)) (aleph3In MG) := by
  have : TransitiveModel M.carrier := M.model
  let P2 := laverIterPoset M
  let MG := (M.extend P2 hG).carrier
  have : TransitiveModel MG := (M.extend P2 hG).model
  have hCH : CHIn M.carrier := gchIn_implies_chIn hGCH
  have hProp := laverIterPoset_isProper M
  have hcc := laverIterPoset_hasAleph2CC M hCH
  have h1Eq : aleph1In MG = aleph1In M.carrier :=
    proper_and_aleph2CC_preserves_alephNat M P2 hProp hcc hG 1
  have h2Eq : aleph2In MG = aleph2In M.carrier :=
    proper_and_aleph2CC_preserves_alephNat M P2 hProp hcc hG 2
  have h3Eq : aleph3In MG = aleph3In M.carrier :=
    proper_and_aleph2CC_preserves_alephNat M P2 hProp hcc hG 3
  have hP2Size : HasInjectionIn M.carrier P2.P (aleph2In M.carrier) :=
    hasInjectionIn_laverIterP_aleph2 M hGCH (ZFSet.mem_insert _ _)
  have hAnt2 : HasInjectionIn M.carrier (antichainsIn M.carrier P2) (aleph2In M.carrier) :=
    hasInjectionIn_aleph2_of_small_subsets_of_gch hGCH (antichainsIn_mem P2) P2.P_mem hP2Size
      (fun A hA => let ⟨hAM, hAAnti⟩ := (mem_antichainsIn P2).mp hA
        (TransitiveModel.mem_powersetIn P2.P_mem).mpr ⟨hAM, hAAnti.1⟩)
      fun A hA => let ⟨hAM, hAAnti⟩ := (mem_antichainsIn P2).mp hA; hcc A hAM hAAnti
  have hLift : ∀ {A B}, HasInjectionIn M.carrier A B → HasInjectionIn MG A B :=
    fun ⟨f, hfM, hfI⟩ => ⟨f, subset_genericExtension P2 hG.one_mem hfM, hfI⟩
  have hPow1 : HasInjectionIn MG (TransitiveModel.powersetIn MG (aleph1In MG)) (aleph2In MG) := by
    rw [h1Eq, h2Eq]
    have hF1Ant := ccc_powersetIn_injects_funsIn_antichains M P2 hG aleph1In_mem
    have hAntTo2 := hasInjectionIn_funsIn_of_codomain aleph1In_mem (antichainsIn_mem P2)
      aleph2In_mem hAnt2
    exact hasInjectionIn_trans (TransitiveModel.powersetIn_mem (h1Eq ▸ aleph1In_mem))
      (subset_genericExtension P2 hG.one_mem
        (TransitiveModel.funsIn_mem aleph1In_mem (antichainsIn_mem P2)))
      (subset_genericExtension P2 hG.one_mem aleph2In_mem) hF1Ant
      (hLift (hasInjectionIn_trans
        (TransitiveModel.funsIn_mem aleph1In_mem (antichainsIn_mem P2))
        (TransitiveModel.funsIn_mem aleph1In_mem aleph2In_mem) aleph2In_mem hAntTo2
        (hasInjectionIn_funsIn_aleph1_aleph2_of_gch hGCH)))
  have hPowW : HasInjectionIn MG (TransitiveModel.powersetIn MG ZFSet.omega.{u}) (aleph2In MG) :=
    hasInjectionIn_trans (TransitiveModel.powersetIn_mem TransitiveModel.omega_mem)
      (TransitiveModel.powersetIn_mem aleph1In_mem) aleph2In_mem
      (hasInjectionIn_powersetIn_of_hasInjectionIn TransitiveModel.omega_mem aleph1In_mem
        (hasInjectionIn_of_subset TransitiveModel.omega_mem (omega_subset_alephNatIn 1))) hPow1
  have hPow2 : HasInjectionIn MG (TransitiveModel.powersetIn MG (aleph2In MG)) (aleph3In MG) := by
    rw [h2Eq, h3Eq]
    have hF2Ant := ccc_powersetIn_injects_funsIn_antichains M P2 hG aleph2In_mem
    have hAntTo2 := hasInjectionIn_funsIn_of_codomain aleph2In_mem (antichainsIn_mem P2)
      aleph2In_mem hAnt2
    exact hasInjectionIn_trans (TransitiveModel.powersetIn_mem (h2Eq ▸ aleph2In_mem))
      (subset_genericExtension P2 hG.one_mem
        (TransitiveModel.funsIn_mem aleph2In_mem (antichainsIn_mem P2)))
      (subset_genericExtension P2 hG.one_mem aleph3In_mem) hF2Ant
      (hLift (hasInjectionIn_trans
        (TransitiveModel.funsIn_mem aleph2In_mem (antichainsIn_mem P2))
        (TransitiveModel.funsIn_mem aleph2In_mem aleph2In_mem) aleph3In_mem hAntTo2
        (hasInjectionIn_funsIn_aleph2_aleph2_of_gch hGCH)))
  exact ⟨hPow1, hPowW, hPow2⟩

end CardinalsAndSize

/-! ## Section 4: Stage-`α` Laver Reals, Catching Lemma, and Model 11 -/

section Model11Laver

/-- Restricted generic filter `G_α := G ∩ P_α` for `α ≤ ω₂^M`. -/
def laverStageGeneric (M : CTM.{u}) {α : ZFSet.{u}}
    (hα : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier)) (G : Set ZFSet.{u}) :
    Set ZFSet.{u} :=
  { p | p ∈ (csIterPoset M (laverIterSpec M) hα).P ∧ p ∈ G }

theorem laverStageGeneric_isGeneric (M : CTM.{u}) {α : ZFSet.{u}}
    (hα : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier))
    {G : Set ZFSet.{u}} (hG : IsGeneric (laverIterPoset M) G) :
    IsGeneric (csIterPoset M (laverIterSpec M) hα) (laverStageGeneric M hα G) :=
  csIter_generic_restrict (laverIterSpec M) hα (ZFSet.mem_insert _ _)
    (csIter_subset_kappa (laverIterSpec M) hα) hG

/-- The stage-`α` Laver generic filter `H_α` over `M[G_α]` extracted from `G_{α+1}`. -/
def stageLaverFilter (M : CTM.{u}) {α : ZFSet.{u}} (hα : α ∈ aleph2In M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric (laverIterPoset M) G) : Set ZFSet.{u} :=
  let hαIn := ZFSet.mem_insert_of_mem (aleph2In M.carrier) hα
  let hα1In : insert α α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
    ZFSet.mem_insert_of_mem _ (by
      have : TransitiveModel M.carrier := M.model
      exact isLimitOrdinal_aleph2In.2.2 α hα)
  let Gα := laverStageGeneric M hαIn G
  let Gα1 := laverStageGeneric M hα1In G
  let hGα := laverStageGeneric_isGeneric M hαIn hG
  haveI : TransitiveModel (M.extend (csIterPoset M (laverIterSpec M) hαIn) hGα).carrier :=
    (M.extend (csIterPoset M (laverIterSpec M) hαIn) hGα).model
  { T | T ∈ laverP (M.extend (csIterPoset M (laverIterSpec M) hαIn) hGα).carrier ∧
      ∃ p ∈ Gα1, (α ∈ dom p ∧ val Gα (apply p α) ⊆ T) ∨
        (α ∉ dom p ∧ T = finSeqs ZFSet.omega.{u}) }

/-- Helper for `stageLaverFilter_meets_dense`: the decision set `E` for `D_dot` lies in `M`. -/
private theorem stageLaverFilter_decideSet_mem (M : CTM.{u}) {α D_dot : ZFSet.{u}}
    (hα : α ∈ aleph2In M.carrier) (hDdotM : D_dot ∈ M.carrier) :
    let hαIn := ZFSet.mem_insert_of_mem (aleph2In M.carrier) hα
    let hα1In : insert α α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
      ZFSet.mem_insert_of_mem _ (by
        have : TransitiveModel M.carrier := M.model; exact isLimitOrdinal_aleph2In.2.2 α hα)
    let Pα := csIterPoset M (laverIterSpec M) hαIn
    let Pα1 := csIterPoset M (laverIterSpec M) hα1In
    let Qα := csIterStageQ M (laverIterSpec M) hα
    ZFSet.sep (fun q =>
      (α ∈ dom q ∧ ForcesMem Pα (restrict q α) (apply q α) D_dot) ∨
      ∀ r ∈ Pα.P, Pα.Le r (restrict q α) → ∀ τ ∈ Qα.B, ForcesMem Pα r τ Qα.qP →
        (α ∈ dom q → ForcesMem Pα r (opairName ∅ τ (apply q α)) Qα.qLe) →
        ¬ ForcesMem Pα r τ D_dot) Pα1.P ∈ M.carrier := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have h2M : aleph2In M.carrier ∈ M.carrier := aleph2In_mem
  have hαM : α ∈ M.carrier := hTrans h2M hα
  have hα1 : insert α α ∈ aleph2In M.carrier := isLimitOrdinal_aleph2In.2.2 α hα
  have hαIn : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) := ZFSet.mem_insert_of_mem _ hα
  have hα1In : insert α α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
    ZFSet.mem_insert_of_mem _ hα1
  let Pα := csIterPoset M (laverIterSpec M) hαIn
  let Pα1 := csIterPoset M (laverIterSpec M) hα1In
  let Qα := csIterStageQ M (laverIterSpec M) hα
  have hFM := definable3_forcesMem Pα
  have hFM_D : Definable2 M.carrier (fun r τ => ForcesMem Pα r τ D_dot) :=
    ((hFM.reindex (fun | 0 => 1 | 1 => 2 | _ => 0)).spec hDdotM).of_iff fun _ _ => by
      simp only [Function.comp_apply, envCons_zero, envCons_succ]
  have hFM_QP : Definable2 M.carrier (fun r τ => ForcesMem Pα r τ Qα.qP) :=
    ((hFM.reindex (fun | 0 => 1 | 1 => 2 | _ => 0)).spec Qα.Q_P_mem).of_iff fun _ _ => by
      simp only [Function.comp_apply, envCons_zero, envCons_succ]
  have hFM_Qle : Definable3 M.carrier (fun r τ₁ τ₂ =>
      ForcesMem Pα r (opairName ∅ τ₁ τ₂) Qα.qLe) := by
    have h0M : (∅ : ZFSet.{u}) ∈ M.carrier := TransitiveModel.empty_mem M.carrier
    have hOp := ((lm_pureDelta0_isOpairName0 0 1 2 3).toDefinablePred.reindex
      (fun | 0 => 1 | 1 => 2 | 2 => 3 | _ => 0)).spec h0M
    have hQle2 : Definable2 M.carrier (fun r o => ForcesMem Pα r o Qα.qLe) :=
      ((hFM.reindex (fun | 0 => 1 | 1 => 2 | _ => 0)).spec Qα.Q_le_mem).of_iff fun _ _ => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ]
    exact (DefinablePred.ex ((hOp.reindex (fun | 0 => 0 | 1 => 2 | _ => 3)).and
      (hQle2.reindex (fun | 0 => 1 | _ => 0)))).of_iff fun ρ hρ => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ]
        exact ⟨fun ⟨o, _, hEq, hF⟩ => hEq ▸ hF,
          fun hF => ⟨opairName ∅ (ρ 1) (ρ 2), opairName_mem h0M (hρ 1) (hρ 2), rfl, hF⟩⟩
  have hRestrDef : Definable2 M.carrier (fun q w => w = restrict q α) :=
    (((lm_pureDelta0_isRestrict 0 1 2).toDefinablePred.reindex
      (fun | 0 => 1 | 1 => 0 | _ => 2)).spec hαM |>.reindex (fun | 0 => 0 | _ => 1)).of_iff
      fun _ _ => by simp only [Function.comp_apply, envCons_zero, envCons_succ]
  have hPart1 : Definable1 M.carrier (fun q =>
      ∃ w ∈ Pα.P, w = restrict q α ∧ ∃ τ ∈ Qα.B, ZFSet.pair α τ ∈ q ∧ ForcesMem Pα w τ D_dot) :=
    (DefinablePred.bex_const hTrans Pα.P_mem
      ((hRestrDef.reindex (fun | 0 => 1 | _ => 0)).and
        (DefinablePred.bex_const hTrans Qα.B_mem
          (((PureDelta0.pair_mem 0 1 2).toDefinablePred.spec hαM |>.reindex
            (fun | 0 => 0 | _ => 2)).and
            (hFM_D.reindex (fun | 0 => 1 | _ => 0)))))).of_iff fun _ _ => by
      simp only [Function.comp_apply, envCons_zero, envCons_succ]
  have hPart2 : Definable1 M.carrier (fun q =>
      ∃ w ∈ Pα.P, w = restrict q α ∧
        ∀ r ∈ Pα.P, Pα.Le r w → ∀ τ ∈ Qα.B, ForcesMem Pα r τ Qα.qP →
          (∀ τ₀ ∈ Qα.B, ZFSet.pair α τ₀ ∈ q → ForcesMem Pα r (opairName ∅ τ τ₀) Qα.qLe) →
          ¬ ForcesMem Pα r τ D_dot) :=
    (DefinablePred.bex_const hTrans Pα.P_mem
      ((hRestrDef.reindex (fun | 0 => 1 | _ => 0)).and
        (DefinablePred.ball_const hTrans Pα.P_mem
          ((Pα.delta0_le 0 1).toDefinable.imp
            (DefinablePred.ball_const hTrans Qα.B_mem
              ((hFM_QP.reindex (fun | 0 => 1 | _ => 0)).imp
                ((DefinablePred.ball_const hTrans Qα.B_mem
                  (((PureDelta0.pair_mem 0 1 2).toDefinablePred.spec hαM |>.reindex
                    (fun | 0 => 0 | _ => 4)).imp
                    (hFM_Qle.reindex (fun | 0 => 2 | 1 => 1 | _ => 0)))).imp
                  (hFM_D.reindex (fun | 0 => 1 | _ => 0)).not))))))).of_iff fun _ _ => by
      simp only [Function.comp_apply, envCons_zero, envCons_succ]
  dsimp only
  have hEq : ZFSet.sep (fun q =>
      (α ∈ dom q ∧ ForcesMem Pα (restrict q α) (apply q α) D_dot) ∨
      ∀ r ∈ Pα.P, Pα.Le r (restrict q α) → ∀ τ ∈ Qα.B, ForcesMem Pα r τ Qα.qP →
        (α ∈ dom q → ForcesMem Pα r (opairName ∅ τ (apply q α)) Qα.qLe) →
        ¬ ForcesMem Pα r τ D_dot) Pα1.P = ZFSet.sep (fun q =>
      (∃ w ∈ Pα.P, w = restrict q α ∧ ∃ τ ∈ Qα.B, ZFSet.pair α τ ∈ q ∧ ForcesMem Pα w τ D_dot) ∨
      (∃ w ∈ Pα.P, w = restrict q α ∧
        ∀ r ∈ Pα.P, Pα.Le r w → ∀ τ ∈ Qα.B, ForcesMem Pα r τ Qα.qP →
          (∀ τ₀ ∈ Qα.B, ZFSet.pair α τ₀ ∈ q → ForcesMem Pα r (opairName ∅ τ τ₀) Qα.qLe) →
          ¬ ForcesMem Pα r τ D_dot)) Pα1.P := by
    ext q; simp only [ZFSet.mem_sep]; refine and_congr_right fun hqP => ?_
    have hqS := (mem_csIterP (laverIterSpec M) hα1In).mp hqP
    have hRestrP : restrict q α ∈ Pα.P := csIterP_restrict_mem (laverIterSpec M)
      (isOrdinal_aleph2In.mem hα) hαM (hTrans h2M hα1) hqP
    refine or_congr ?_ ?_
    · constructor
      · rintro ⟨hαd, hF⟩
        exact ⟨restrict q α, hRestrP, rfl, apply q α,
          (hqS.2.2.2.2 α (ZFSet.mem_insert α α) hαd).1, pair_apply_mem hqS.2.1 hαd, hF⟩
      · rintro ⟨w, _, rfl, τ, _, hατ, hF⟩
        have hEqτ : τ = apply q α := (apply_eq_of_mem hqS.2.1 hατ).symm
        exact ⟨mem_dom.mpr ⟨τ, hατ⟩, hEqτ ▸ hF⟩
    · constructor
      · intro hAll
        refine ⟨restrict q α, hRestrP, rfl, fun r hrP hrw τ hτB hQP hLe =>
          hAll r hrP hrw τ hτB hQP fun hαd =>
            hLe (apply q α) (hqS.2.2.2.2 α (ZFSet.mem_insert α α) hαd).1
              (pair_apply_mem hqS.2.1 hαd)⟩
      · rintro ⟨w, _, rfl, hAll⟩ r hrP hrw τ hτB hQP hLe
        refine hAll r hrP hrw τ hτB hQP fun τ₀ _ hατ₀ => ?_
        have hEqτ : τ₀ = apply q α := (apply_eq_of_mem hqS.2.1 hατ₀).symm
        exact hEqτ.symm ▸ hLe (mem_dom.mpr ⟨τ₀, hατ₀⟩)
  rw [hEq]
  exact TransitiveModel.sep_mem_of_definable ((hPart1.or hPart2).of_iff fun _ _ => Iff.rfl)
    Pα1.P_mem

/-- Helper for `stageLaverFilter_isGeneric`: `stageLaverFilter` meets every dense `D ∈ M[G_α]`. -/
private theorem stageLaverFilter_meets_dense (M : CTM.{u}) {α : ZFSet.{u}}
    (hα : α ∈ aleph2In M.carrier) {G : Set ZFSet.{u}} (hG : IsGeneric (laverIterPoset M) G) :
    let hαIn := ZFSet.mem_insert_of_mem (aleph2In M.carrier) hα
    let hGα := laverStageGeneric_isGeneric M hαIn hG
    haveI : TransitiveModel (M.extend (csIterPoset M (laverIterSpec M) hαIn) hGα).carrier :=
      (M.extend (csIterPoset M (laverIterSpec M) hαIn) hGα).model
    ∀ D ∈ (M.extend (csIterPoset M (laverIterSpec M) hαIn) hGα).carrier,
      (laverPoset (M.extend (csIterPoset M (laverIterSpec M) hαIn) hGα).carrier).IsDense D →
      ∃ T ∈ stageLaverFilter M hα hG, T ∈ D := by
  dsimp only; intro D hDM hDDense
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have h2M : aleph2In M.carrier ∈ M.carrier := aleph2In_mem
  have hαM : α ∈ M.carrier := hTrans h2M hα
  have hα1 : insert α α ∈ aleph2In M.carrier := isLimitOrdinal_aleph2In.2.2 α hα
  have hαIn : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) := ZFSet.mem_insert_of_mem _ hα
  have hα1In : insert α α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
    ZFSet.mem_insert_of_mem _ hα1
  let Pα := csIterPoset M (laverIterSpec M) hαIn
  let Pα1 := csIterPoset M (laverIterSpec M) hα1In
  let Qα := csIterStageQ M (laverIterSpec M) hα
  let Gα := laverStageGeneric M hαIn G
  let Gα1 := laverStageGeneric M hα1In G
  have hGα : IsGeneric Pα Gα := laverStageGeneric_isGeneric M hαIn hG
  have hGα1 : IsGeneric Pα1 Gα1 := laverStageGeneric_isGeneric M hα1In hG
  let Mα := (M.extend Pα hGα).carrier
  have : TransitiveModel Mα := (M.extend Pα hGα).model
  have hRestrInGα : ∀ {p}, p ∈ Gα1 → restrict p α ∈ Gα := fun {p} hp => by
    have hrP : restrict p α ∈ Pα.P := csIterP_restrict_mem (laverIterSpec M)
      (isOrdinal_aleph2In.mem hα) hαM (hTrans h2M hα1) hp.1
    exact ⟨hrP, (hGα1.upward hp (csIterP_mono (laverIterSpec M) hαM (hTrans h2M hα1)
      (fun _ hx => ZFSet.mem_insert_of_mem α hx) hrP)
      (csIter_le_restrict_self (laverIterSpec M) hαIn hα1In
        (fun _ hx => ZFSet.mem_insert_of_mem α hx) hp.1)).2⟩
  have hCoordMem : ∀ {p}, p ∈ Gα1 → α ∈ dom p → val Gα (apply p α) ∈ laverP Mα :=
    fun {p} hp hαd => by
      have hpS := (mem_csIterP (laverIterSpec M) hα1In).mp hp.1
      have hτB := (hpS.2.2.2.2 α (ZFSet.mem_insert α α) hαd).1
      have hFM := (hpS.2.2.2.2 α (ZFSet.mem_insert α α) hαd).2
      rw [← (laverIterStageQ_eval M hα hGα).1, Qα.eval_P hGα]
      exact (truth_mem hGα (hTrans Qα.B_mem hτB) Qα.Q_P_mem (Qα.B_names _ hτB) Qα.Q_P_name).mpr
        ⟨restrict p α, hRestrInGα hp, hFM⟩
  obtain ⟨D_dot, hDdotM, hDdotName, hDdotVal⟩ := hDM
  let E := ZFSet.sep (fun q =>
    (α ∈ dom q ∧ ForcesMem Pα (restrict q α) (apply q α) D_dot) ∨
    ∀ r ∈ Pα.P, Pα.Le r (restrict q α) → ∀ τ ∈ Qα.B, ForcesMem Pα r τ Qα.qP →
      (α ∈ dom q → ForcesMem Pα r (opairName ∅ τ (apply q α)) Qα.qLe) →
      ¬ ForcesMem Pα r τ D_dot) Pα1.P
  have hEM : E ∈ M.carrier := stageLaverFilter_decideSet_mem M hα hDdotM
  have hEDense : Pα1.IsDense E := fun p hpP => by
    by_cases hHit : ∃ r ∈ Pα.P, Pα.Le r (restrict p α) ∧ ∃ τ ∈ Qα.B, ForcesMem Pα r τ Qα.qP ∧
        (α ∈ dom p → ForcesMem Pα r (opairName ∅ τ (apply p α)) Qα.qLe) ∧ ForcesMem Pα r τ D_dot
    · obtain ⟨r, hrP, hrp, τ, hτB, hQP, hLeα, hFD⟩ := hHit
      have hrτ : ZFSet.pair r τ ∈ twoStepP M Pα Qα := mem_twoStepP.mpr ⟨hrP, hτB, hQP⟩
      obtain ⟨hqP, hqRestr, hqApp⟩ := csIter_succ_insert (laverIterSpec M) hα hα1In hrτ
      let q := insert (ZFSet.pair α τ) r
      have hqLeP : Pα1.Le q p := by
        refine (csIterPoset_le_iff (laverIterSpec M) hα1In).mpr ⟨hqP, hpP, fun δ hδ => ?_,
          fun δ hδ1 hδp => ?_⟩
        · rcases ZFSet.mem_insert_iff.mp (((mem_csIterP (laverIterSpec M) hα1In).mp hpP).2.2.1 hδ)
            with rfl | hδα
          · exact mem_dom.mpr ⟨τ, ZFSet.mem_insert _ _⟩
          · have hδr : δ ∈ dom r := ((csIterPoset_le_iff (laverIterSpec M) hαIn).mp hrp).2.2.1
              (let ⟨v, hv⟩ := mem_dom.mp hδ; mem_dom.mpr ⟨v, pair_mem_restrict.mpr ⟨hv, hδα⟩⟩)
            obtain ⟨v, hv⟩ := mem_dom.mp hδr
            exact mem_dom.mpr ⟨v, ZFSet.mem_insert_of_mem _ hv⟩
        · rcases ZFSet.mem_insert_iff.mp hδ1 with rfl | hδα
          · rw [hqRestr, hqApp]; exact hLeα hδp
          · have hδrp : δ ∈ dom (restrict p α) :=
              let ⟨v, hv⟩ := mem_dom.mp hδp; mem_dom.mpr ⟨v, pair_mem_restrict.mpr ⟨hv, hδα⟩⟩
            have hF := ((csIterPoset_le_iff (laverIterSpec M) hαIn).mp hrp).2.2.2 δ hδα hδrp
            have hRq : restrict q δ = restrict r δ := by
              rw [← restrict_restrict_of_subset ((isOrdinal_aleph2In.mem hα).isTransitive δ hδα),
                hqRestr]
            have hAppQ : apply q δ = apply r δ := apply_eq_of_mem
              ((mem_csIterP (laverIterSpec M) hα1In).mp hqP).2.1
              (ZFSet.mem_insert_of_mem _ (pair_apply_mem
                ((mem_csIterP (laverIterSpec M) hαIn).mp hrP).2.1
                (((csIterPoset_le_iff (laverIterSpec M) hαIn).mp hrp).2.2.1 hδrp)))
            have hAppP : apply (restrict p α) δ = apply p δ := (apply_eq_of_mem
              ((mem_csIterP (laverIterSpec M) hα1In).mp hpP).2.1
              (mem_restrict.mp (pair_apply_mem ((mem_csIterP (laverIterSpec M) hαIn).mp
                hrp.mem_right).2.1 hδrp)).1).symm
            rw [hRq, hAppQ, ← hAppP]; exact hF
      exact ⟨q, ZFSet.mem_sep.mpr ⟨hqP, Or.inl ⟨mem_dom.mpr ⟨τ, ZFSet.mem_insert _ _⟩,
        by rw [hqRestr, hqApp]; exact hFD⟩⟩, hqLeP⟩
    · push Not at hHit
      exact ⟨p, ZFSet.mem_sep.mpr ⟨hpP, Or.inr hHit⟩, Pα1.le_refl p hpP⟩
  obtain ⟨q, hqG1, hqE⟩ := hGα1.meets_dense E hEM hEDense
  rcases (ZFSet.mem_sep.mp hqE).2 with ⟨hαq, hFD⟩ | hFail
  · have hτB := (((mem_csIterP (laverIterSpec M) hα1In).mp hqG1.1).2.2.2.2 α
      (ZFSet.mem_insert α α) hαq).1
    have hInD : val Gα (apply q α) ∈ D := hDdotVal ▸
      (truth_mem hGα (hTrans Qα.B_mem hτB) hDdotM (Qα.B_names _ hτB) hDdotName).mpr
        ⟨restrict q α, hRestrInGα hqG1, hFD⟩
    exact ⟨val Gα (apply q α), ⟨hCoordMem hqG1 hαq, q, hqG1, Or.inl ⟨hαq, fun _ h => h⟩⟩, hInD⟩
  · exfalso; classical
    let T₀ : ZFSet.{u} := if h : α ∈ dom q then val Gα (apply q α) else finSeqs ZFSet.omega.{u}
    have hT₀P : T₀ ∈ laverP Mα := by
      dsimp only [T₀]; split
      · next h => exact hCoordMem hqG1 h
      · exact mem_laverP.mpr finSeqs_omega_isLaverTree
    obtain ⟨T₁, hT₁D, hT₁Le⟩ := hDDense T₀ hT₀P
    have hT₁Tree := mem_laverP.mp hT₁Le.mem_left
    obtain ⟨τ, hτB, p₁, hp₁Gα, _, hτVal⟩ :=
      exists_niceName_laverForcesTree M Pα rfl hGα hT₁Tree
    have hτB' : τ ∈ Qα.B := (csIterStageQ_B (laverIterSpec M) hα).symm ▸ hτB
    have hτM := hTrans Qα.B_mem hτB'
    have hτName := Qα.B_names τ hτB'
    have hτQP : val Gα τ ∈ val Gα Qα.qP := by
      rw [← Qα.eval_P hGα, (laverIterStageQ_eval M hα hGα).1, hτVal]; exact mem_laverP.mpr hT₁Tree
    obtain ⟨r₁, hr₁Gα, hr₁QP⟩ :=
      (truth_mem hGα hτM Qα.Q_P_mem hτName Qα.Q_P_name).mp hτQP
    obtain ⟨r₂, hr₂Gα, hr₂D⟩ :=
      (truth_mem hGα hτM hDdotM hτName hDdotName).mp (hDdotVal.symm ▸ hτVal.symm ▸ hT₁D)
    obtain ⟨r₁₂, hr₁₂Gα, h12_1, h12_2⟩ := hGα.directed hr₁Gα hr₂Gα
    obtain ⟨r₀, hr₀Gα, hr₀12, hr₀q⟩ := hGα.directed hr₁₂Gα (hRestrInGα hqG1)
    by_cases hαq : α ∈ dom q
    · have hqB := (((mem_csIterP (laverIterSpec M) hα1In).mp hqG1.1).2.2.2.2 α
        (ZFSet.mem_insert α α) hαq).1
      have hLeVal : val Gα (opairName ∅ τ (apply q α)) ∈ val Gα Qα.qLe := by
        rw [val_opairName (show (∅ : ZFSet.{u}) ∈ Gα from hGα.one_mem), ← Qα.eval_le hGα,
          (laverIterStageQ_eval M hα hGα).2.1, hτVal]
        have hT₀Eq : T₀ = val Gα (apply q α) := by simp [T₀, hαq]
        exact hT₀Eq ▸ hT₁Le
      obtain ⟨r₃, hr₃Gα, hr₃Le⟩ := (truth_mem hGα
        (opairName_mem Pα.one_mem hτM (hTrans Qα.B_mem hqB)) Qα.Q_le_mem
        (isName_opairName Pα.one_mem_P hτName (Qα.B_names _ hqB)) Qα.Q_le_name).mp hLeVal
      obtain ⟨r, hrGα, hrr₀, hrr₃⟩ := hGα.directed hr₀Gα hr₃Gα
      exact hFail r (hGα.subset hrGα) (hrr₀.trans hr₀q) τ hτB'
        (ForcesMem.mono hr₁QP ((hrr₀.trans hr₀12).trans h12_1))
        (fun _ => ForcesMem.mono hr₃Le hrr₃)
        (ForcesMem.mono hr₂D ((hrr₀.trans hr₀12).trans h12_2))
    · exact hFail r₀ (hGα.subset hr₀Gα) hr₀q τ hτB'
        (ForcesMem.mono hr₁QP (hr₀12.trans h12_1))
        (fun h => (hαq h).elim)
        (ForcesMem.mono hr₂D (hr₀12.trans h12_2))

/-- Helper: `stageLaverFilter M hα hG` is `laverPoset M[G_α]`-generic over `M[G_α]`. -/
theorem stageLaverFilter_isGeneric (M : CTM.{u}) {α : ZFSet.{u}} (hα : α ∈ aleph2In M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric (laverIterPoset M) G) :
    let hαIn := ZFSet.mem_insert_of_mem (aleph2In M.carrier) hα
    let hGα := laverStageGeneric_isGeneric M hαIn hG
    haveI : TransitiveModel (M.extend (csIterPoset M (laverIterSpec M) hαIn) hGα).carrier :=
      (M.extend (csIterPoset M (laverIterSpec M) hαIn) hGα).model
    IsGeneric (laverPoset (M.extend (csIterPoset M (laverIterSpec M) hαIn) hGα).carrier)
      (stageLaverFilter M hα hG) := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have h2M : aleph2In M.carrier ∈ M.carrier := aleph2In_mem
  have hαM : α ∈ M.carrier := hTrans h2M hα
  have hα1 : insert α α ∈ aleph2In M.carrier := isLimitOrdinal_aleph2In.2.2 α hα
  have hαIn : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) := ZFSet.mem_insert_of_mem _ hα
  have hα1In : insert α α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
    ZFSet.mem_insert_of_mem _ hα1
  let Pα := csIterPoset M (laverIterSpec M) hαIn
  let Pα1 := csIterPoset M (laverIterSpec M) hα1In
  let Qα := csIterStageQ M (laverIterSpec M) hα
  let Gα := laverStageGeneric M hαIn G
  let Gα1 := laverStageGeneric M hα1In G
  have hGα : IsGeneric Pα Gα := laverStageGeneric_isGeneric M hαIn hG
  have hGα1 : IsGeneric Pα1 Gα1 := laverStageGeneric_isGeneric M hα1In hG
  let Mα := (M.extend Pα hGα).carrier
  have : TransitiveModel Mα := (M.extend Pα hGα).model
  have hRestrInGα : ∀ {p}, p ∈ Gα1 → restrict p α ∈ Gα := fun {p} hp => by
    have hrP : restrict p α ∈ Pα.P := csIterP_restrict_mem (laverIterSpec M)
      (isOrdinal_aleph2In.mem hα) hαM (hTrans h2M hα1) hp.1
    have hpLeR : Pα1.Le p (restrict p α) := csIter_le_restrict_self (laverIterSpec M) hαIn hα1In
      (fun _ hx => ZFSet.mem_insert_of_mem α hx) hp.1
    exact ⟨hrP, (hGα1.upward hp (csIterP_mono (laverIterSpec M) hαM (hTrans h2M hα1)
      (fun _ hx => ZFSet.mem_insert_of_mem α hx) hrP) hpLeR).2⟩
  have hCoordMem : ∀ {p}, p ∈ Gα1 → α ∈ dom p → val Gα (apply p α) ∈ laverP Mα :=
    fun {p} hp hαd => by
      have hpS := (mem_csIterP (laverIterSpec M) hα1In).mp hp.1
      have hτB := (hpS.2.2.2.2 α (ZFSet.mem_insert α α) hαd).1
      have hFM := (hpS.2.2.2.2 α (ZFSet.mem_insert α α) hαd).2
      rw [← (laverIterStageQ_eval M hα hGα).1, Qα.eval_P hGα]
      exact (truth_mem hGα (hTrans Qα.B_mem hτB) Qα.Q_P_mem (Qα.B_names _ hτB) Qα.Q_P_name).mpr
        ⟨restrict p α, hRestrInGα hp, hFM⟩
  have hCoordLe : ∀ {p q}, p ∈ Gα1 → q ∈ Gα1 → Pα1.Le p q → α ∈ dom q →
      val Gα (apply p α) ⊆ val Gα (apply q α) := fun {p q} hp hq hpq hαq => by
    have hLe := (csIterPoset_le_iff (laverIterSpec M) hα1In).mp hpq
    have hαp : α ∈ dom p := hLe.2.2.1 hαq
    have hFLe := hLe.2.2.2 α (ZFSet.mem_insert α α) hαq
    have hpB := (((mem_csIterP (laverIterSpec M) hα1In).mp hp.1).2.2.2.2 α
      (ZFSet.mem_insert α α) hαp).1
    have hqB := (((mem_csIterP (laverIterSpec M) hα1In).mp hq.1).2.2.2.2 α
      (ZFSet.mem_insert α α) hαq).1
    have hMemLe : ZFSet.pair (val Gα (apply p α)) (val Gα (apply q α)) ∈ laverLe Mα := by
      rw [← (laverIterStageQ_eval M hα hGα).2.1, Qα.eval_le hGα, ← val_opairName hGα.one_mem]
      exact (truth_mem hGα (opairName_mem Pα.one_mem (hTrans Qα.B_mem hpB) (hTrans Qα.B_mem hqB))
        Qα.Q_le_mem (isName_opairName Pα.one_mem_P (Qα.B_names _ hpB) (Qα.B_names _ hqB))
        Qα.Q_le_name).mpr ⟨restrict p α, hRestrInGα hp, hFLe⟩
    exact (laverPoset_le_iff.mp hMemLe).2.2
  refine ⟨⟨fun _ h => h.1, ⟨mem_laverP.mpr finSeqs_omega_isLaverTree, ∅, hGα1.one_mem,
      Or.inr ⟨fun h => let ⟨v, hv⟩ := mem_dom.mp h; ZFSet.notMem_empty _ hv, rfl⟩⟩,
    fun T' T hT' hTP hLe => ?_, fun T₁ T₂ h1 h2 => ?_⟩, stageLaverFilter_meets_dense M hα hG⟩
  · have hSub := (laverPoset_le_iff.mp hLe).2.2
    obtain ⟨_, p, hp, ⟨hαp, hpSub⟩ | ⟨hαnp, rfl⟩⟩ := hT'
    · exact ⟨hTP, p, hp, Or.inl ⟨hαp, fun _ hx => hSub (hpSub hx)⟩⟩
    · refine ⟨hTP, p, hp, Or.inr ⟨hαnp, ZFSet.ext fun x =>
        ⟨fun hx => (mem_laverP.mp hTP).2.1 hx, fun hx => hSub hx⟩⟩⟩
  · obtain ⟨hT₁P, p₁, hp₁, hC₁⟩ := h1; obtain ⟨hT₂P, p₂, hp₂, hC₂⟩ := h2
    obtain ⟨p₃, hp₃, h31, h32⟩ := hGα1.directed hp₁ hp₂
    by_cases hα3 : α ∈ dom p₃
    · have hT₃P : val Gα (apply p₃ α) ∈ laverP Mα := hCoordMem hp₃ hα3
      have hSub1 : val Gα (apply p₃ α) ⊆ T₁ := by
        rcases hC₁ with ⟨hα1d, h1Sub⟩ | ⟨_, rfl⟩
        · exact fun _ hx => h1Sub (hCoordLe hp₃ hp₁ h31 hα1d hx)
        · exact (mem_laverP.mp hT₃P).2.1
      have hSub2 : val Gα (apply p₃ α) ⊆ T₂ := by
        rcases hC₂ with ⟨hα2d, h2Sub⟩ | ⟨_, rfl⟩
        · exact fun _ hx => h2Sub (hCoordLe hp₃ hp₂ h32 hα2d hx)
        · exact (mem_laverP.mp hT₃P).2.1
      exact ⟨val Gα (apply p₃ α), ⟨hT₃P, p₃, hp₃, Or.inl ⟨hα3, fun _ h => h⟩⟩,
        laverPoset_le_iff.mpr ⟨mem_laverP.mp hT₃P, mem_laverP.mp hT₁P, hSub1⟩,
        laverPoset_le_iff.mpr ⟨mem_laverP.mp hT₃P, mem_laverP.mp hT₂P, hSub2⟩⟩
    · have hT1Eq : T₁ = finSeqs ZFSet.omega.{u} := hC₁.elim
        (fun ⟨hα1d, _⟩ =>
          (hα3 (((csIterPoset_le_iff (laverIterSpec M) hα1In).mp h31).2.2.1 hα1d)).elim)
        (fun h => h.2)
      have hT2Eq : T₂ = finSeqs ZFSet.omega.{u} := hC₂.elim
        (fun ⟨hα2d, _⟩ =>
          (hα3 (((csIterPoset_le_iff (laverIterSpec M) hα1In).mp h32).2.2.1 hα2d)).elim)
        (fun h => h.2)
      refine ⟨finSeqs ZFSet.omega.{u}, ⟨mem_laverP.mpr finSeqs_omega_isLaverTree, p₃, hp₃,
          Or.inr ⟨hα3, rfl⟩⟩, ?_, ?_⟩
      · rw [hT1Eq]; exact (laverPoset Mα).le_refl _ (mem_laverP.mpr finSeqs_omega_isLaverTree)
      · rw [hT2Eq]; exact (laverPoset Mα).le_refl _ (mem_laverP.mpr finSeqs_omega_isLaverTree)

/-- Helper: build the set `{ opairName ∅ (check ∅ α) (opairName ∅ (check ∅ n) (check ∅ k)) |
α ∈ ω₂, n ∈ ω, k ∈ ω }` in `M`. -/
theorem exists_laverTriplesNameMap (M : CTM.{u}) :
    ∃ Ψ ∈ M.carrier,
      ZFSet.IsFunc (ZFSet.prod (aleph2In M.carrier) (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}))
        (ran Ψ) Ψ ∧
      ∀ α ∈ aleph2In M.carrier, ∀ n ∈ ZFSet.omega.{u}, ∀ k ∈ ZFSet.omega.{u},
        ZFSet.pair (ZFSet.pair α (ZFSet.pair n k))
          (opairName ∅ (check ∅ α) (opairName ∅ (check ∅ n) (check ∅ k))) ∈ Ψ := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have hNe := TransitiveModel.nonempty (M := M.carrier)
  have h0M : (∅ : ZFSet.{u}) ∈ M.carrier := TransitiveModel.empty_mem M.carrier
  have hW : ZFSet.omega.{u} ∈ M.carrier := TransitiveModel.omega_mem
  have h2M : aleph2In M.carrier ∈ M.carrier := aleph2In_mem
  have hWW := TransitiveModel.prod_mem hW hW
  have hDomM := TransitiveModel.prod_mem h2M hWW
  obtain ⟨Φ, hΦM, hΦFunc, hΦApp⟩ := exists_omegaOpairNameMap (M := M.carrier) h0M
  have hCk := definable2_check (M := M.carrier) h0M
  have hOp := ((lm_pureDelta0_isOpairName0 0 1 2 3).toDefinablePred.reindex
    (fun | 0 => 1 | 1 => 2 | 2 => 3 | _ => 0)).spec h0M
  let P (t y : ZFSet.{u}) : Prop :=
    ∃ α ∈ aleph2In M.carrier, ∃ nk ∈ ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u},
      t = ZFSet.pair α nk ∧ ∃ cα ∈ M.carrier, cα = check ∅ α ∧
        ∃ cnk ∈ ran Φ, ZFSet.pair nk cnk ∈ Φ ∧ y = opairName ∅ cα cnk
  have hPDef : Definable2 M.carrier P :=
    (DefinablePred.bex_const hTrans h2M (DefinablePred.bex_const hTrans hWW
      ((Delta0Pred.isPair hTrans hNe 1 0 2).toDefinable.and
        (DefinablePred.ex ((hCk.reindex (fun | 0 => 2 | _ => 0)).and
          (DefinablePred.bex_const hTrans (ran_mem hΦM)
            ((Delta0Pred.pair_mem_const hTrans hNe hΦM 2 0).toDefinable.and
              (hOp.reindex (fun | 0 => 5 | 1 => 1 | _ => 0))))))))).of_iff fun _ _ => by
      simp only [P, Function.comp_apply, envCons_zero, envCons_succ]
  obtain ⟨S, hSM, hSMem⟩ := TransitiveModel.replacement_of_definable hPDef hDomM fun t ht => by
    obtain ⟨α, hα, nk, hnk, rfl⟩ := ZFSet.mem_prod.mp ht
    obtain ⟨n, hn, k, hk, rfl⟩ := ZFSet.mem_prod.mp hnk
    let cnk := opairName ∅ (check ∅ n) (check ∅ k)
    have hcnkΦ := hΦApp n hn k hk
    have hyM : opairName ∅ (check ∅ α) cnk ∈ M.carrier :=
      opairName_mem h0M (check_mem h0M (hTrans h2M hα))
        (opairName_mem h0M (check_mem h0M (hTrans hW hn)) (check_mem h0M (hTrans hW hk)))
    refine ⟨opairName ∅ (check ∅ α) cnk, ⟨hyM, α, hα, ZFSet.pair n k, hnk, rfl,
        check ∅ α, check_mem h0M (hTrans h2M hα), rfl, cnk, mem_ran.mpr ⟨_, hcnkΦ⟩, hcnkΦ, rfl⟩,
      fun y' ⟨_, α', _, nk', _, hEq, cα', _, hcα', cnk', _, hnk'Φ, hy'⟩ => ?_⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
    rw [hy', hcα', (isFunction_of_isFunc hΦFunc).2 _ cnk' cnk hnk'Φ hcnkΦ]
  let Ψ := ZFSet.sep (fun z => ∃ t ∈ ZFSet.prod (aleph2In M.carrier)
      (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}), ∃ y ∈ S, z = ZFSet.pair t y ∧ P t y)
    (ZFSet.prod (ZFSet.prod (aleph2In M.carrier) (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u})) S)
  have hΨM : Ψ ∈ M.carrier := TransitiveModel.sep_mem_of_definable
    ((DefinablePred.bex_const hTrans hDomM (DefinablePred.bex_const hTrans hSM
      ((Delta0Pred.isPair hTrans hNe 1 0 2).toDefinable.and
        (hPDef.reindex (fun | 0 => 1 | _ => 0))))).of_iff fun _ _ => by
      simp only [Function.comp_apply, envCons_zero, envCons_succ])
    (TransitiveModel.prod_mem hDomM hSM)
  refine ⟨Ψ, hΨM, ⟨fun z hz => by
      obtain ⟨_, t, ht, _, _, rfl, _⟩ := ZFSet.mem_sep.mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨ht, mem_ran.mpr ⟨t, hz⟩⟩,
    fun t ht => by
      obtain ⟨α, hα, nk, hnk, rfl⟩ := ZFSet.mem_prod.mp ht
      obtain ⟨n, hn, k, hk, rfl⟩ := ZFSet.mem_prod.mp hnk
      let cnk := opairName ∅ (check ∅ n) (check ∅ k)
      let y := opairName ∅ (check ∅ α) cnk
      have hyM : y ∈ M.carrier := opairName_mem h0M (check_mem h0M (hTrans h2M hα))
        (opairName_mem h0M (check_mem h0M (hTrans hW hn)) (check_mem h0M (hTrans hW hk)))
      have hyP : P (ZFSet.pair α (ZFSet.pair n k)) y :=
        ⟨α, hα, ZFSet.pair n k, hnk, rfl, check ∅ α, check_mem h0M (hTrans h2M hα), rfl,
          cnk, mem_ran.mpr ⟨_, hΦApp n hn k hk⟩, hΦApp n hn k hk, rfl⟩
      have hyS : y ∈ S := (hSMem y).mpr ⟨hyM, _, ht, hyP⟩
      refine ⟨y, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨ht, hyS⟩, _, ht, y, hyS, rfl, hyP⟩,
        fun y' hy' => ?_⟩
      obtain ⟨_, _, _, _, _, hEq, α', _, nk', _, hEq', cα', _, rfl, cnk', _, hnk'Φ, hy'Eq⟩ :=
        ZFSet.mem_sep.mp hy'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq'
      rw [hy'Eq, (isFunction_of_isFunc hΦFunc).2 _ cnk' cnk hnk'Φ (hΦApp n hn k hk)]⟩,
    fun α hα n hn k hk => by
      let cnk := opairName ∅ (check ∅ n) (check ∅ k)
      let y := opairName ∅ (check ∅ α) cnk
      have ht : ZFSet.pair α (ZFSet.pair n k) ∈
          ZFSet.prod (aleph2In M.carrier) (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}) :=
        ZFSet.pair_mem_prod.mpr ⟨hα, ZFSet.pair_mem_prod.mpr ⟨hn, hk⟩⟩
      have hyM : y ∈ M.carrier := opairName_mem h0M (check_mem h0M (hTrans h2M hα))
        (opairName_mem h0M (check_mem h0M (hTrans hW hn)) (check_mem h0M (hTrans hW hk)))
      have hyP : P (ZFSet.pair α (ZFSet.pair n k)) y :=
        ⟨α, hα, ZFSet.pair n k, ZFSet.pair_mem_prod.mpr ⟨hn, hk⟩, rfl,
          check ∅ α, check_mem h0M (hTrans h2M hα), rfl,
          cnk, mem_ran.mpr ⟨_, hΦApp n hn k hk⟩, hΦApp n hn k hk, rfl⟩
      have hyS : y ∈ S := (hSMem y).mpr ⟨hyM, _, ht, hyP⟩
      exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨ht, hyS⟩, _, ht, y, hyS, rfl, hyP⟩⟩

/-- Clean `laverIterPoset M`-name for the relation `R = { (α, (n, k)) | (n, k) ∈ ℓ_α }`. -/
noncomputable def laverAllRealsName (M : CTM.{u}) : ZFSet.{u} :=
  let Ψ := (exists_laverTriplesNameMap M).choose
  ZFSet.sep (fun z => ∃ α ∈ aleph2In M.carrier, ∃ n ∈ ZFSet.omega.{u}, ∃ k ∈ ZFSet.omega.{u},
    ∃ p ∈ (laverIterPoset M).P,
      z = ZFSet.pair (opairName ∅ (check ∅ α) (opairName ∅ (check ∅ n) (check ∅ k))) p ∧
      α ∈ dom p ∧ ∃ s ∈ finSeqs ZFSet.omega.{u}, ZFSet.pair n k ∈ s ∧
        haveI : TransitiveModel M.carrier := M.model
        LaverForcesStem M.carrier (csIterP M (laverIterSpec M) α) (csIterLe M (laverIterSpec M) α)
          (restrict p α) (apply p α) s)
    (ZFSet.prod (ran Ψ) (laverIterPoset M).P)

theorem laverAllRealsName_mem (M : CTM.{u}) : laverAllRealsName M ∈ M.carrier := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have hNe := TransitiveModel.nonempty (M := M.carrier)
  have hW : ZFSet.omega.{u} ∈ M.carrier := TransitiveModel.omega_mem
  have h2M : aleph2In M.carrier ∈ M.carrier := aleph2In_mem
  have hFS : finSeqs ZFSet.omega.{u} ∈ M.carrier := finSeqs_mem_of_mem hW
  have hWW := TransitiveModel.prod_mem hW hW
  have hDomM := TransitiveModel.prod_mem h2M hWW
  obtain ⟨hΨM, hΨFunc, hΨApp⟩ := (exists_laverTriplesNameMap M).choose_spec
  set Ψ := (exists_laverTriplesNameMap M).choose
  let r2 := wfRecGraph (csIterStep M (laverIterSpec M)) (aleph2In M.carrier)
  have hr2M : r2 ∈ M.carrier := wfRecGraph_mem
    (fun _ hx _ hr => csIterStep_mem (laverIterSpec M) hx hr)
    (definable3_csIterStep (laverIterSpec M)) h2M
  have hr2Fn := lm_isFunction_wfRecGraph (csIterStep M (laverIterSpec M)) (aleph2In M.carrier)
  have hLFS := definable_laverForcesStem M.carrier
  -- `LaverForcesStem M Pα leα w τ s` for `(α, (Pα, leα)) ∈ r2`, `w = restrict p α`, `(α, τ) ∈ p`!
  have hD1 : Definable1 M.carrier (fun z =>
      ∃ α ∈ aleph2In M.carrier, ∃ n ∈ ZFSet.omega.{u}, ∃ k ∈ ZFSet.omega.{u},
        ∃ p ∈ (laverIterPoset M).P, ∃ c ∈ ran Ψ,
          (∃ nk ∈ ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}, nk = ZFSet.pair n k ∧
            ∃ t ∈ ZFSet.prod (aleph2In M.carrier) (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}),
              t = ZFSet.pair α nk ∧ ZFSet.pair t c ∈ Ψ) ∧
          z = ZFSet.pair c p ∧
          ∃ pl ∈ ran r2, ZFSet.pair α pl ∈ r2 ∧
            ∃ Pα ∈ M.carrier, ∃ leα ∈ M.carrier, pl = ZFSet.pair Pα leα ∧
            ∃ w ∈ Pα, w = restrict p α ∧ ∃ τ ∈ M.carrier, ZFSet.pair α τ ∈ p ∧
              ∃ s ∈ finSeqs ZFSet.omega.{u}, ZFSet.pair n k ∈ s ∧
                LaverForcesStem M.carrier Pα leα w τ s) := by
    refine (DefinablePred.bex_const hTrans h2M (DefinablePred.bex_const hTrans hW
      (DefinablePred.bex_const hTrans hW (DefinablePred.bex_const hTrans (laverIterPoset M).P_mem
        (DefinablePred.bex_const hTrans (ran_mem hΨM)
          ((DefinablePred.bex_const hTrans hWW
              ((Delta0Pred.isPair hTrans hNe 4 3 0).toDefinable.and
                (DefinablePred.bex_const hTrans hDomM
                  ((Delta0Pred.isPair hTrans hNe 6 1 0).toDefinable.and
                    (Delta0Pred.pair_mem_const hTrans hNe hΨM 0 2).toDefinable)))).and
            ((Delta0Pred.isPair hTrans hNe 0 1 5).toDefinable.and
              (DefinablePred.bex_const hTrans (ran_mem hr2M)
                ((Delta0Pred.pair_mem_const hTrans hNe hr2M 5 0).toDefinable.and
                  (DefinablePred.ex (DefinablePred.ex
                    ((Delta0Pred.isPair hTrans hNe 1 0 2).toDefinable.and
                      (DefinablePred.bex hTrans 1
                        (((lm_pureDelta0_isRestrict 5 8 0).toDefinablePred).and
                          (DefinablePred.ex
                            ((Delta0Pred.pair_mem hTrans hNe 9 0 6).toDefinable.and
                              (DefinablePred.bex_const hTrans hFS
                                ((Delta0Pred.pair_mem hTrans hNe 9 8 0).toDefinable.and
                                  (hLFS.reindex (fun
                                    | 0 => 4 | 1 => 3 | 2 => 2 | 3 => 1
                                    | _ => 0)))))))))))))))))))).of_iff
      fun _ _ => by simp only [Function.comp_apply, envCons_zero, envCons_succ]
  unfold laverAllRealsName
  refine TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => ?_)
    (TransitiveModel.prod_mem (ran_mem hΨM) (laverIterPoset M).P_mem)
  refine exists_congr fun α => and_congr_right fun hα => exists_congr fun n =>
    and_congr_right fun hn => exists_congr fun k => and_congr_right fun hk =>
    exists_congr fun p => and_congr_right fun hpP => ?_
  have hpS := (mem_csIterP (laverIterSpec M) (ZFSet.mem_insert _ _)).mp hpP
  have hαPair : ZFSet.pair α (ZFSet.pair (csIterP M (laverIterSpec M) α)
      (csIterLe M (laverIterSpec M) α)) ∈ r2 :=
    (pair_mem_wfRecGraph_csIter (laverIterSpec M)).mpr ⟨hα, rfl, rfl⟩
  have hrP : restrict p α ∈ csIterP M (laverIterSpec M) α := csIterP_restrict_mem (laverIterSpec M)
    (isOrdinal_aleph2In.mem hα) (hTrans h2M hα) h2M hpP
  constructor
  · rintro ⟨c, _, ⟨nk, _, rfl, t, _, rfl, htΨ⟩, hEq, pl, _, hαpl, Pα, _, leα, _, rfl, w, _, rfl,
      τ, _, hατ, s, hsFS, hnk, hSt⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hr2Fn.2 α _ _ hαpl hαPair)
    have hcEq : c = opairName ∅ (check ∅ α) (opairName ∅ (check ∅ n) (check ∅ k)) :=
      (isFunction_of_isFunc hΨFunc).2 _ c _ htΨ (hΨApp α hα n hn k hk)
    have hτEq : τ = apply p α := (apply_eq_of_mem hpS.2.1 hατ).symm
    exact ⟨hcEq ▸ hEq, mem_dom.mpr ⟨τ, hατ⟩, s, hsFS, hnk, hτEq ▸ hSt⟩
  · rintro ⟨hEq, hαd, s, hsFS, hnk, hSt⟩
    have hΨp := hΨApp α hα n hn k hk
    have hατ := pair_apply_mem hpS.2.1 hαd
    refine ⟨_, mem_ran.mpr ⟨_, hΨp⟩, ⟨ZFSet.pair n k, ZFSet.pair_mem_prod.mpr ⟨hn, hk⟩, rfl,
      _, ZFSet.pair_mem_prod.mpr ⟨hα, ZFSet.pair_mem_prod.mpr ⟨hn, hk⟩⟩, rfl, hΨp⟩, hEq,
      _, mem_ran.mpr ⟨α, hαPair⟩, hαPair, _, csIterP_mem (laverIterSpec M) (hTrans h2M hα),
      _, csIterLe_mem (laverIterSpec M) (hTrans h2M hα), rfl, restrict p α, hrP, rfl,
      apply p α, apply_mem hpS.1 (hTrans h2M hα), hατ, s, hsFS, hnk, hSt⟩

theorem isName_laverAllRealsName (M : CTM.{u}) :
    IsName (laverIterPoset M).P (laverAllRealsName M) := by
  rw [isName_iff]; intro z hz
  unfold laverAllRealsName at hz
  obtain ⟨_, α, _, n, _, k, _, p, hpP, rfl, _⟩ := ZFSet.mem_sep.mp hz
  have h0P : (∅ : ZFSet.{u}) ∈ (laverIterPoset M).P := (laverIterPoset M).one_mem_P
  exact ⟨_, p, rfl, hpP, isName_opairName h0P (isName_check h0P α)
    (isName_opairName h0P (isName_check h0P n) (isName_check h0P k))⟩

/-- The stage-`α` Laver real `ℓ_α` added at coordinate `α < ω₂^M`. -/
noncomputable def stageLaverReal (M : CTM.{u}) {α : ZFSet.{u}} (hα : α ∈ aleph2In M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric (laverIterPoset M) G) : ZFSet.{u} :=
  haveI : TransitiveModel
      (M.extend (csIterPoset M (laverIterSpec M) (ZFSet.mem_insert_of_mem _ hα))
        (laverStageGeneric_isGeneric M (ZFSet.mem_insert_of_mem _ hα) hG)).carrier :=
    (M.extend _ _).model
  val (stageLaverFilter M hα hG)
    (laverRealName (M.extend (csIterPoset M (laverIterSpec M) (ZFSet.mem_insert_of_mem _ hα))
      (laverStageGeneric_isGeneric M (ZFSet.mem_insert_of_mem _ hα) hG)).carrier)

/-- Each slice `{ (n, k) | (α, (n, k)) ∈ val G (laverAllRealsName M) }` equals
`stageLaverReal M hα hG`! -/
theorem mem_val_laverAllRealsName (M : CTM.{u}) {G : Set ZFSet.{u}}
    (hG : IsGeneric (laverIterPoset M) G) {α : ZFSet.{u}} (hα : α ∈ aleph2In M.carrier)
    {z : ZFSet.{u}} :
    ZFSet.pair α z ∈ val G (laverAllRealsName M) ↔ z ∈ stageLaverReal M hα hG := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have h2M : aleph2In M.carrier ∈ M.carrier := aleph2In_mem
  have hαM : α ∈ M.carrier := hTrans h2M hα
  have hα1 : insert α α ∈ aleph2In M.carrier := isLimitOrdinal_aleph2In.2.2 α hα
  have hαIn : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) := ZFSet.mem_insert_of_mem _ hα
  have hα1In : insert α α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
    ZFSet.mem_insert_of_mem _ hα1
  have h2In : aleph2In M.carrier ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) :=
    ZFSet.mem_insert _ _
  let Pα := csIterPoset M (laverIterSpec M) hαIn
  let Pα1 := csIterPoset M (laverIterSpec M) hα1In
  let Gα := laverStageGeneric M hαIn G
  let Gα1 := laverStageGeneric M hα1In G
  have hGα : IsGeneric Pα Gα := laverStageGeneric_isGeneric M hαIn hG
  have hGα1 : IsGeneric Pα1 Gα1 := laverStageGeneric_isGeneric M hα1In hG
  have hHα := stageLaverFilter_isGeneric M hα hG
  let Mα := (M.extend Pα hGα).carrier
  have : TransitiveModel Mα := (M.extend Pα hGα).model
  have h0G : (∅ : ZFSet.{u}) ∈ G := hG.one_mem
  unfold stageLaverReal
  rw [mem_val, mem_val_laverRealName hHα]
  constructor
  · rintro ⟨σ, p, hMem, hpG, hValEq⟩
    unfold laverAllRealsName at hMem
    obtain ⟨_, α', hα', n, hn, k, hk, p', hp'P, hEq, hα'd, s, hsFS, hnk, hSt⟩ :=
      ZFSet.mem_sep.mp hMem
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
    rw [val_opairName h0G, val_check h0G, val_opairName h0G, val_check h0G, val_check h0G] at hValEq
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hValEq.symm
    have hp1P : restrict p (insert α α) ∈ Pα1.P := csIterP_restrict_mem (laverIterSpec M)
      (isOrdinal_aleph2In.mem hα1) (hTrans h2M hα1) h2M hp'P
    have hp1G1 : restrict p (insert α α) ∈ Gα1 :=
      ⟨hp1P, hG.upward hpG (csIterP_mono (laverIterSpec M) (hTrans h2M hα1) h2M
        (isOrdinal_aleph2In.isTransitive _ hα1) hp1P)
        (csIter_le_restrict_self (laverIterSpec M) hα1In h2In
          (isOrdinal_aleph2In.isTransitive _ hα1) hp'P)⟩
    have hpαP : restrict p α ∈ Pα.P :=
      csIterP_restrict_mem (laverIterSpec M) (isOrdinal_aleph2In.mem hα) hαM h2M hp'P
    have hpαGα : restrict p α ∈ Gα :=
      ⟨hpαP, hG.upward hpG (csIterP_mono (laverIterSpec M) hαM h2M
        (isOrdinal_aleph2In.isTransitive _ hα) hpαP)
        (csIter_le_restrict_self (laverIterSpec M) hαIn h2In
          (isOrdinal_aleph2In.isTransitive _ hα) hp'P)⟩
    have hτB : apply p α ∈ laverNiceB M.carrier Pα.P Pα.le := by
      change apply p α ∈ (laverIterSpec M).stageB α
        (csIterP M (laverIterSpec M) α) (csIterLe M (laverIterSpec M) α)
      rw [← csIterStageQ_B (laverIterSpec M) hα]
      exact (((mem_csIterP (laverIterSpec M) h2In).mp hp'P).2.2.2.2 α hα hα'd).1
    have hStVal : IsLaverStem (val Gα (apply p α)) s :=
      (laverForcesStem_iff_forall_generic Pα rfl hpαP hτB hsFS).mp hSt Gα hGα hpαGα
    have hTP : val Gα (apply p α) ∈ laverP Mα := by
      have hFM := (((mem_csIterP (laverIterSpec M) h2In).mp hp'P).2.2.2.2 α hα hα'd).2
      have hτB' := (((mem_csIterP (laverIterSpec M) h2In).mp hp'P).2.2.2.2 α hα hα'd).1
      rw [← (laverIterStageQ_eval M hα hGα).1, (csIterStageQ M (laverIterSpec M) hα).eval_P hGα]
      exact (truth_mem hGα (hTrans (csIterStageQ M (laverIterSpec M) hα).B_mem hτB')
        (csIterStageQ M (laverIterSpec M) hα).Q_P_mem
        ((csIterStageQ M (laverIterSpec M) hα).B_names _ hτB')
        (csIterStageQ M (laverIterSpec M) hα).Q_P_name).mpr ⟨restrict p α, hpαGα, hFM⟩
    have hApp1 : apply (restrict p (insert α α)) α = apply p α := apply_eq_of_mem
      ((mem_csIterP (laverIterSpec M) hα1In).mp hp1P).2.1
      (pair_mem_restrict.mpr ⟨pair_apply_mem
        ((mem_csIterP (laverIterSpec M) h2In).mp hp'P).2.1 hα'd, ZFSet.mem_insert α α⟩)
    have hαd1 : α ∈ dom (restrict p (insert α α)) := mem_dom.mpr ⟨apply p α,
      pair_mem_restrict.mpr ⟨pair_apply_mem ((mem_csIterP (laverIterSpec M) h2In).mp hp'P).2.1 hα'd,
        ZFSet.mem_insert α α⟩⟩
    exact ⟨n, hn, k, hk, rfl, val Gα (apply p α),
      ⟨hTP, restrict p (insert α α), hp1G1, Or.inl ⟨hαd1, hApp1 ▸ fun _ h => h⟩⟩,
      s, hStVal.1, hStVal, hnk⟩
  · rintro ⟨n, hn, k, hk, rfl, T, ⟨hTP, p, hpG1, hC⟩, s, _, hSt, hnk⟩
    rcases hC with ⟨hαp, hpSub⟩ | ⟨_, rfl⟩
    · -- `val Gα (apply p α) ⊆ T`, so its stem `s'` extends `s` and contains `(n, k)`!
      have hτB' := (((mem_csIterP (laverIterSpec M) hα1In).mp hpG1.1).2.2.2.2 α
        (ZFSet.mem_insert α α) hαp).1
      have hτB : apply p α ∈ laverNiceB M.carrier Pα.P Pα.le := by
        change apply p α ∈ (laverIterSpec M).stageB α
          (csIterP M (laverIterSpec M) α) (csIterLe M (laverIterSpec M) α)
        rw [← csIterStageQ_B (laverIterSpec M) hα]
        exact hτB'
      have hτM := hTrans (csIterStageQ M (laverIterSpec M) hα).B_mem hτB'
      have hτName := (csIterStageQ M (laverIterSpec M) hα).B_names _ hτB'
      have hpαP : restrict p α ∈ Pα.P := csIterP_restrict_mem (laverIterSpec M)
        (isOrdinal_aleph2In.mem hα) hαM (hTrans h2M hα1) hpG1.1
      have hpαGα : restrict p α ∈ Gα :=
        ⟨hpαP, hG.upward hpG1.2 (csIterP_mono (laverIterSpec M) hαM h2M
          (isOrdinal_aleph2In.isTransitive _ hα) hpαP)
          (csIter_le_restrict_self (laverIterSpec M) hαIn h2In
            (isOrdinal_aleph2In.isTransitive _ hα)
            (csIterP_mono (laverIterSpec M) (hTrans h2M hα1) h2M
              (isOrdinal_aleph2In.isTransitive _ hα1) hpG1.1))⟩
      have hT'Tree : IsLaverTree Mα (val Gα (apply p α)) := by
        rw [← mem_laverP, ← (laverIterStageQ_eval M hα hGα).1,
          (csIterStageQ M (laverIterSpec M) hα).eval_P hGα]
        exact (truth_mem hGα hτM (csIterStageQ M (laverIterSpec M) hα).Q_P_mem hτName
          (csIterStageQ M (laverIterSpec M) hα).Q_P_name).mpr ⟨restrict p α, hpαGα,
            (((mem_csIterP (laverIterSpec M) hα1In).mp hpG1.1).2.2.2.2 α
              (ZFSet.mem_insert α α) hαp).2⟩
      obtain ⟨s', hSt'⟩ := hT'Tree.2.2.2
      have hss' : s ⊆ s' := hSt'.subset_of_tree_subset (mem_laverP.mp hTP).2.1 hpSub hSt
      have hs'FS : s' ∈ finSeqs ZFSet.omega.{u} := hT'Tree.2.1 hSt'.1
      have hs'M : s' ∈ M.carrier := hTrans (finSeqs_mem_of_mem TransitiveModel.omega_mem) hs'FS
      -- Force `IsLaverStem (apply p α) s'` by `r ∈ Gα` below `restrict p α`!
      obtain ⟨φSt, _, hφSt⟩ := lm_pureDelta0_isLaverStem.{u} 0 1 2
      let σs : ℕ → ZFSet.{u} := fun
        | 0 => check ∅ ZFSet.omega.{u}
        | 1 => apply p α
        | _ => check ∅ s'
      have hσM : ∀ i, σs i ∈ M.carrier := fun i => by
        rcases i with _ | _ | _
        · exact check_mem (TransitiveModel.empty_mem M.carrier) TransitiveModel.omega_mem
        · exact hτM
        · exact check_mem (TransitiveModel.empty_mem M.carrier) hs'M
      have hσName : ∀ i, IsName Pα.P (σs i) := fun i => by
        rcases i with _ | _ | _
        · exact isName_check Pα.one_mem_P _
        · exact hτName
        · exact isName_check Pα.one_mem_P _
      have hReal : Realize Mα φSt (val Gα ∘ σs) := by
        rw [show val Gα ∘ σs = fun i => val Gα (σs i) from rfl,
          hφSt Mα (TransitiveModel.trans (M := Mα)) _ fun i => ⟨σs i, hσM i, hσName i, rfl⟩]
        simp only [σs, val_check (show (∅ : ZFSet.{u}) ∈ Gα from hGα.one_mem)]
        exact (lm_isLaverStem_iff hT'Tree.2.1).mpr hSt'
      obtain ⟨r₀, hr₀Gα, hr₀F⟩ := (truth_lemma hGα φSt hσM hσName).mp hReal
      obtain ⟨r, hrGα, hrr₀, hrpα⟩ := hGα.directed hr₀Gα hpαGα
      have hrLFS : LaverForcesStem M.carrier Pα.P Pα.le r (apply p α) s' :=
        (laverForcesStem_iff_forall_generic Pα rfl (hGα.subset hrGα) hτB hs'FS).mpr
          fun H hH hrH => by
            have hRH : Realize (M.extend Pα hH).carrier φSt (fun i => val H (σs i)) :=
              (truth_lemma hH φSt hσM hσName).mpr ⟨r₀, hH.upward hrH (hGα.subset hr₀Gα) hrr₀, hr₀F⟩
            rw [hφSt (M.extend Pα hH).carrier
              (TransitiveModel.trans (M := (M.extend Pα hH).carrier))
              _ fun i => ⟨σs i, hσM i, hσName i, rfl⟩] at hRH
            simp only [σs, val_check (show (∅ : ZFSet.{u}) ∈ H from hH.one_mem)] at hRH
            exact (lm_isLaverStem_iff fun _ hx =>
              ((mem_val_laverNiceB Pα rfl hH hτB).mp hx).1).mp hRH
      -- Build `q := insert (α, apply p α) r ∈ Gα1 ⊆ G`!
      have hrτ : ZFSet.pair r (apply p α) ∈ twoStepP M Pα (csIterStageQ M (laverIterSpec M) hα) :=
        mem_twoStepP.mpr ⟨hGα.subset hrGα, hτB', ForcesMem.mono
          (((mem_csIterP (laverIterSpec M) hα1In).mp hpG1.1).2.2.2.2 α (ZFSet.mem_insert α α) hαp).2
          hrpα⟩
      obtain ⟨hqP1, hqRestr, hqApp⟩ := csIter_succ_insert (laverIterSpec M) hα hα1In hrτ
      let q := insert (ZFSet.pair α (apply p α)) r
      have hqP2 : q ∈ (laverIterPoset M).P := csIterP_mono (laverIterSpec M) (hTrans h2M hα1) h2M
        (isOrdinal_aleph2In.isTransitive _ hα1) hqP1
      -- Since `r ∈ G` and `p ∈ G`, pick `w ∈ G` below both `r` and `p`; then `w ≤ q`, so `q ∈ G`!
      obtain ⟨w, hwG, hwr, hwp⟩ := hG.directed hrGα.2 hpG1.2
      have hwLeQ : (laverIterPoset M).Le w q := by
        refine (csIterPoset_le_iff (laverIterSpec M) h2In).mpr ⟨hG.subset hwG, hqP2,
          fun δ hδ => ?_, fun δ hδ2 hδq => ?_⟩
        · obtain ⟨v, hv⟩ := mem_dom.mp hδ
          rcases ZFSet.mem_insert_iff.mp hv with hEq | hvr
          · have hδα : δ = α := (ZFSet.pair_inj.mp hEq).1
            exact hδα ▸ ((csIterPoset_le_iff (laverIterSpec M) h2In).mp hwp).2.2.1 hαp
          · exact ((csIterPoset_le_iff (laverIterSpec M) h2In).mp hwr).2.2.1 (mem_dom.mpr ⟨v, hvr⟩)
        · obtain ⟨v, hv⟩ := mem_dom.mp hδq
          rcases ZFSet.mem_insert_iff.mp hv with hEq | hvr
          · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq.symm
            rw [hqApp]; exact ((csIterPoset_le_iff (laverIterSpec M) h2In).mp hwp).2.2.2 α hα hαp
          · have hAppQ : apply q δ = apply r δ :=
              (apply_eq_of_mem ((mem_csIterP (laverIterSpec M) hα1In).mp hqP1).2.1
                (ZFSet.mem_insert_of_mem _ hvr)).trans (apply_eq_of_mem
                  ((mem_csIterP (laverIterSpec M) hαIn).mp (hGα.subset hrGα)).2.1 hvr).symm
            rw [hAppQ]
            exact ((csIterPoset_le_iff (laverIterSpec M) h2In).mp hwr).2.2.2 δ hδ2
              (mem_dom.mpr ⟨v, hvr⟩)
      have hqG : q ∈ G := hG.upward hwG hqP2 hwLeQ
      have hSpec := (exists_laverTriplesNameMap M).choose_spec
      refine ⟨opairName ∅ (check ∅ α) (opairName ∅ (check ∅ n) (check ∅ k)), q, ?_, hqG, ?_⟩
      · unfold laverAllRealsName
        exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
          ⟨mem_ran.mpr ⟨_, hSpec.2.2 α hα n hn k hk⟩, hqP2⟩,
          α, hα, n, hn, k, hk, q, hqP2, rfl, mem_dom.mpr ⟨apply p α, ZFSet.mem_insert _ _⟩,
          s', hs'FS, hss' hnk, by rw [hqRestr, hqApp]; exact hrLFS⟩
      · rw [val_opairName h0G, val_check h0G, val_opairName h0G, val_check h0G, val_check h0G]
    · -- `T = finSeqs ω` has stem `∅`, contradicting `(n, k) ∈ s`!
      have hEmpty : IsLaverStem (finSeqs ZFSet.omega.{u}) ∅ :=
        ⟨empty_mem_finSeqs_omega, fun _ _ => Or.inr (fun _ h => (ZFSet.notMem_empty _ h).elim),
          fun t ht _ N hNW => ⟨insert N N, ZFSet.omega_succ hNW, ZFSet.mem_insert _ _,
            snoc_mem_finSeqs ht (ZFSet.omega_succ hNW)⟩⟩
      have hs0 : s = ∅ := hSt.unique (fun _ h => h) hEmpty
      exact (ZFSet.notMem_empty _ (hs0 ▸ hnk)).elim

/-- Helper for `laverIter_aleph2_injects_powerset_omega`: for `α ∈ β ∈ ω₂^M`,
`stageLaverReal M hα hG` already belongs to the intermediate model `M[G_β]`. -/
private theorem stageLaverReal_mem_later (M : CTM.{u}) {G : Set ZFSet.{u}}
    (hG : IsGeneric (laverIterPoset M) G) {α β : ZFSet.{u}}
    (hα : α ∈ aleph2In M.carrier) (hβ : β ∈ aleph2In M.carrier) (hαβ : α ∈ β) :
    let hβIn := ZFSet.mem_insert_of_mem (aleph2In M.carrier) hβ
    let hGβ := laverStageGeneric_isGeneric M hβIn hG
    stageLaverReal M hα hG ∈
      (M.extend (csIterPoset M (laverIterSpec M) hβIn) hGβ).carrier := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  let P2 := laverIterPoset M
  have hβIn := ZFSet.mem_insert_of_mem (aleph2In M.carrier) hβ
  have hGβ := laverStageGeneric_isGeneric M hβIn hG
  let Pβ := csIterPoset M (laverIterSpec M) hβIn
  let Gβ := laverStageGeneric M hβIn G
  obtain ⟨Φ, hΦM, hΦFunc, hΦApp⟩ := exists_omegaOpairNameMap (M := M.carrier)
    (TransitiveModel.empty_mem M.carrier)
  let τ := ZFSet.sep (fun z => ∃ n ∈ ZFSet.omega.{u}, ∃ k ∈ ZFSet.omega.{u},
    ∃ p ∈ Pβ.P, z = ZFSet.pair (opairName ∅ (check ∅ n) (check ∅ k)) p ∧
      ZFSet.pair (opairName ∅ (check ∅ α) (opairName ∅ (check ∅ n) (check ∅ k))) p ∈
        laverAllRealsName M)
    (ZFSet.prod (ran Φ) Pβ.P)
  have hτM : τ ∈ M.carrier := by
    obtain ⟨hΨM, hΨFunc, hΨApp⟩ := (exists_laverTriplesNameMap M).choose_spec
    set Ψ := (exists_laverTriplesNameMap M).choose
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ n ∈ ρ 1, ∃ k ∈ ρ 1, ∃ p ∈ ρ 2, ∃ cnk ∈ ρ 3,
          (∃ nk ∈ ρ 5, nk = ZFSet.pair n k ∧ ZFSet.pair nk cnk ∈ ρ 4 ∧
            ∃ t ∈ ρ 6, t = ZFSet.pair (ρ 10) nk ∧
              ∃ c ∈ ρ 7, ZFSet.pair t c ∈ ρ 8 ∧ ZFSet.pair c p ∈ ρ 9) ∧
          ρ 0 = ZFSet.pair cnk p) :=
      PureDelta0.bex 1 (PureDelta0.bex 2 (PureDelta0.bex 4 (PureDelta0.bex 6
        ((PureDelta0.bex 9 ((PureDelta0.isPair 4 3 0).and ((PureDelta0.pair_mem 0 1 9).and
          (PureDelta0.bex 11 ((PureDelta0.isPair 16 1 0).and
            (PureDelta0.bex 13 ((PureDelta0.pair_mem 1 0 15).and
              (PureDelta0.pair_mem 0 4 16)))))))).and (PureDelta0.isPair 0 1 4)))))
    have hD1 := hRaw.toDefinable1 (M := M.carrier)
      [ZFSet.omega.{u}, Pβ.P, ran Φ, Φ, ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u},
        ZFSet.prod (aleph2In M.carrier) (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}),
        ran Ψ, Ψ, laverAllRealsName M, α] fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
        · exact TransitiveModel.omega_mem
        · exact Pβ.P_mem
        · exact ran_mem hΦM
        · exact hΦM
        · exact TransitiveModel.prod_mem TransitiveModel.omega_mem TransitiveModel.omega_mem
        · exact TransitiveModel.prod_mem aleph2In_mem
            (TransitiveModel.prod_mem TransitiveModel.omega_mem TransitiveModel.omega_mem)
        · exact ran_mem hΨM
        · exact hΨM
        · exact laverAllRealsName_mem M
        · exact hTrans aleph2In_mem hα
    refine TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => ?_)
      (TransitiveModel.prod_mem (ran_mem hΦM) Pβ.P_mem)
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
    refine exists_congr fun n => and_congr_right fun hn => exists_congr fun k =>
      and_congr_right fun hk => exists_congr fun p => and_congr_right fun _ => ?_
    constructor
    · rintro ⟨cnk, _, ⟨nk, _, rfl, hnkΦ, t, _, rfl, c, _, htΨ, hcp⟩, hEq⟩
      have hcEq : c = opairName ∅ (check ∅ α) (opairName ∅ (check ∅ n) (check ∅ k)) :=
        (isFunction_of_isFunc hΨFunc).2 _ c _ htΨ (hΨApp α hα n hn k hk)
      have hcnkEq : cnk = opairName ∅ (check ∅ n) (check ∅ k) :=
        (isFunction_of_isFunc hΦFunc).2 _ cnk _ hnkΦ (hΦApp n hn k hk)
      exact ⟨hcnkEq ▸ hEq, hcEq ▸ hcp⟩
    · rintro ⟨hEq, hMem⟩
      have hΦp := hΦApp n hn k hk; have hΨp := hΨApp α hα n hn k hk
      exact ⟨_, mem_ran.mpr ⟨_, hΦp⟩, ⟨ZFSet.pair n k, ZFSet.pair_mem_prod.mpr ⟨hn, hk⟩, rfl,
        hΦp, ZFSet.pair α (ZFSet.pair n k), ZFSet.pair_mem_prod.mpr ⟨hα,
          ZFSet.pair_mem_prod.mpr ⟨hn, hk⟩⟩, rfl, _, mem_ran.mpr ⟨_, hΨp⟩, hΨp, hMem⟩, hEq⟩
  have hτName : IsName Pβ.P τ := by
    rw [isName_iff]; intro z hz
    obtain ⟨_, n, _, k, _, p, hpP, rfl, _⟩ := ZFSet.mem_sep.mp hz
    exact ⟨_, p, rfl, hpP, isName_opairName Pβ.one_mem_P (isName_check Pβ.one_mem_P n)
      (isName_check Pβ.one_mem_P k)⟩
  refine ⟨τ, hτM, hτName, ?_⟩
  ext z; rw [mem_val, ← mem_val_laverAllRealsName M hG hα, mem_val]
  have h0Gβ : (∅ : ZFSet.{u}) ∈ Gβ := hGβ.one_mem
  have h0G : (∅ : ZFSet.{u}) ∈ G := hG.one_mem
  constructor
  · rintro ⟨σ, p, hMem, hpGβ, rfl⟩
    obtain ⟨_, n, hn, k, hk, p', _, hEq, hAll⟩ := ZFSet.mem_sep.mp hMem
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
    refine ⟨opairName ∅ (check ∅ α) (opairName ∅ (check ∅ n) (check ∅ k)), p, hAll, hpGβ.2, ?_⟩
    rw [val_opairName h0G, val_check h0G, val_opairName h0G, val_check h0G, val_check h0G,
      val_opairName h0Gβ, val_check h0Gβ, val_check h0Gβ]
  · rintro ⟨σ, p, hMem, hpG, hValEq⟩
    unfold laverAllRealsName at hMem
    obtain ⟨_, α', hα', n, hn, k, hk, p', hp'P, hEq, hα'd, s, hsFS, hnk, hSt⟩ :=
      ZFSet.mem_sep.mp hMem
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
    rw [val_opairName h0G, val_check h0G, val_opairName h0G, val_check h0G,
      val_check h0G] at hValEq
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hValEq.symm
    let pβ := restrict p β
    have hpβP : pβ ∈ Pβ.P := csIterP_restrict_mem (laverIterSpec M) (isOrdinal_aleph2In.mem hβ)
      (hTrans aleph2In_mem hβ) aleph2In_mem hp'P
    have hpβGβ : pβ ∈ Gβ :=
      ⟨hpβP, hG.upward hpG (csIterP_mono (laverIterSpec M) (hTrans aleph2In_mem hβ)
        aleph2In_mem (isOrdinal_aleph2In.isTransitive _ hβ) hpβP)
        (csIter_le_restrict_self (laverIterSpec M) hβIn (ZFSet.mem_insert _ _)
          (isOrdinal_aleph2In.isTransitive _ hβ) hp'P)⟩
    have hRestrEq : restrict pβ α = restrict p α :=
      restrict_restrict_of_subset ((isOrdinal_aleph2In.mem hβ).isTransitive α hαβ)
    have hAppEq : apply pβ α = apply p α := apply_eq_of_mem
      ((mem_csIterP (laverIterSpec M) hβIn).mp hpβP).2.1
      (pair_mem_restrict.mpr ⟨pair_apply_mem
        ((mem_csIterP (laverIterSpec M) (ZFSet.mem_insert _ _)).mp hp'P).2.1 hα'd, hαβ⟩)
    have hαdβ : α ∈ dom pβ := mem_dom.mpr ⟨apply p α, pair_mem_restrict.mpr ⟨pair_apply_mem
      ((mem_csIterP (laverIterSpec M) (ZFSet.mem_insert _ _)).mp hp'P).2.1 hα'd, hαβ⟩⟩
    have hpβP2 : pβ ∈ P2.P := csIterP_mono (laverIterSpec M) (hTrans aleph2In_mem hβ)
      aleph2In_mem (isOrdinal_aleph2In.isTransitive _ hβ) hpβP
    have hSpecΨ := (exists_laverTriplesNameMap M).choose_spec
    have hInAll : ZFSet.pair (opairName ∅ (check ∅ α) (opairName ∅ (check ∅ n) (check ∅ k))) pβ ∈
        laverAllRealsName M := by
      unfold laverAllRealsName
      exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
        ⟨mem_ran.mpr ⟨_, hSpecΨ.2.2 α hα n hn k hk⟩, hpβP2⟩,
        α, hα, n, hn, k, hk, pβ, hpβP2, rfl, hαdβ, s, hsFS, hnk,
        by rw [hRestrEq, hAppEq]; exact hSt⟩
    refine ⟨opairName ∅ (check ∅ n) (check ∅ k), pβ, ZFSet.mem_sep.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨mem_ran.mpr ⟨_, hΦApp n hn k hk⟩, hpβP⟩,
        n, hn, k, hk, pβ, hpβP, rfl, hInAll⟩, hpβGβ, ?_⟩
    rw [val_opairName h0Gβ, val_check h0Gβ, val_check h0Gβ]

/-- **Lower Bound `ℵ₂ ≤ 𝔠` in the Laver Model**: the `ω₂`-many stage Laver reals are pairwise
distinct and form an injection `ω₂ ↪ 𝒫^{M[G]}(ω)` inside `M[G]`. -/
theorem laverIter_aleph2_injects_powerset_omega (M : CTM.{u}) (hCH : CHIn M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric (laverIterPoset M) G) :
    let MG := (M.extend (laverIterPoset M) hG).carrier
    haveI : TransitiveModel MG := (M.extend (laverIterPoset M) hG).model
    HasInjectionIn MG (aleph2In MG) (TransitiveModel.powersetIn MG ZFSet.omega.{u}) := by
  have : TransitiveModel M.carrier := M.model
  let P2 := laverIterPoset M
  let MG := (M.extend P2 hG).carrier
  have : TransitiveModel MG := (M.extend P2 hG).model
  have h2Eq : aleph2In MG = aleph2In M.carrier := proper_and_aleph2CC_preserves_alephNat M P2
    (laverIterPoset_isProper M) (laverIterPoset_hasAleph2CC M hCH) hG 2
  let R := val G (laverAllRealsName M)
  have hRMG : R ∈ MG := ⟨laverAllRealsName M, laverAllRealsName_mem M,
    isName_laverAllRealsName M, rfl⟩
  have hW : ZFSet.omega.{u} ∈ MG := TransitiveModel.omega_mem
  have hWW : ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u} ∈ MG := TransitiveModel.prod_mem hW hW
  have hPWW : TransitiveModel.powersetIn MG (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}) ∈ MG :=
    TransitiveModel.powersetIn_mem hWW
  have h2MG : aleph2In M.carrier ∈ MG := h2Eq ▸ aleph2In_mem
  let f := ZFSet.sep (fun pr => ∃ α ∈ aleph2In M.carrier,
    ∃ L ∈ TransitiveModel.powersetIn MG (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}),
      pr = ZFSet.pair α L ∧
      (∀ z ∈ L, z ∈ ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u} ∧ ZFSet.pair α z ∈ R) ∧
      ∀ z ∈ ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}, ZFSet.pair α z ∈ R → z ∈ L)
    (ZFSet.prod (aleph2In M.carrier)
      (TransitiveModel.powersetIn MG (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u})))
  have hfMG : f ∈ MG := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ α ∈ ρ 1, ∃ L ∈ ρ 2, ρ 0 = ZFSet.pair α L ∧
          (∀ z ∈ L, z ∈ ρ 3 ∧ ZFSet.pair α z ∈ ρ 4) ∧
          ∀ z ∈ ρ 3, ZFSet.pair α z ∈ ρ 4 → z ∈ L) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        ((PureDelta0.ball 0 ((PureDelta0.mem 0 6).and (PureDelta0.pair_mem 2 0 7))).and
          (PureDelta0.ball 5 ((PureDelta0.pair_mem 2 0 7).imp (PureDelta0.mem 0 1))))))
    exact TransitiveModel.sep_mem_of_definable ((hRaw.toDefinable1 (M := MG)
      [aleph2In M.carrier,
        TransitiveModel.powersetIn MG (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}),
        ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}, R] fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl <;> assumption).of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.prod_mem h2MG hPWW)
  have hSliceEq : ∀ {α} (hα : α ∈ aleph2In M.carrier),
      ZFSet.sep (fun z => ZFSet.pair α z ∈ R) (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}) =
        stageLaverReal M hα hG := by
    intro α hα; ext z
    rw [ZFSet.mem_sep, mem_val_laverAllRealsName M hG hα]
    have hαIn := ZFSet.mem_insert_of_mem (aleph2In M.carrier) hα
    have hGα := laverStageGeneric_isGeneric M hαIn hG
    have : TransitiveModel (M.extend (csIterPoset M (laverIterSpec M) hαIn) hGα).carrier :=
      (M.extend (csIterPoset M (laverIterSpec M) hαIn) hGα).model
    exact ⟨fun h => h.2, fun h => by
      obtain ⟨n, hn, k, hk, rfl, _⟩ :=
        (mem_val_laverRealName (stageLaverFilter_isGeneric M hα hG)).mp h
      exact ⟨ZFSet.pair_mem_prod.mpr ⟨hn, hk⟩, h⟩⟩
  have hfInj : HasInjectionIn MG (aleph2In M.carrier)
      (TransitiveModel.powersetIn MG (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u})) := by
    refine ⟨f, hfMG, ⟨ZFSet.sep_subset, fun α hα => ?_⟩, fun α₁ hα₁ α₂ hα₂ L _ h1 h2 => ?_⟩
    · let L := ZFSet.sep (fun z => ZFSet.pair α z ∈ R) (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u})
      have hLMG : L ∈ MG := TransitiveModel.sep_mem_of_definable
        (((PureDelta0.pair_mem 1 0 2).toDefinable1 [α, R] fun z hz => by
            simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
            rcases hz with rfl | rfl
            · exact TransitiveModel.trans h2MG hα
            · exact hRMG).of_iff fun _ _ => by
          simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
            List.getD_cons_succ]) hWW
      have hLP : L ∈ TransitiveModel.powersetIn MG (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}) :=
        (TransitiveModel.mem_powersetIn hWW).mpr ⟨hLMG, ZFSet.sep_subset⟩
      refine ⟨L, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hα, hLP⟩, α, hα, L, hLP, rfl,
        fun z hz => ZFSet.mem_sep.mp hz, fun z hz hR => ZFSet.mem_sep.mpr ⟨hz, hR⟩⟩,
        fun L' hL' => ?_⟩
      obtain ⟨_, _, _, _, _, hEq, hL'1, hL'2⟩ := ZFSet.mem_sep.mp hL'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
      ext z; rw [ZFSet.mem_sep]; exact ⟨hL'1 z, fun ⟨h1, h2⟩ => hL'2 z h1 h2⟩
    · obtain ⟨_, _, _, _, _, hEq1, h1a, h1b⟩ := ZFSet.mem_sep.mp h1
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq1
      obtain ⟨_, _, _, _, _, hEq2, h2a, h2b⟩ := ZFSet.mem_sep.mp h2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq2
      have hL1 : L = ZFSet.sep (fun z => ZFSet.pair α₁ z ∈ R)
          (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}) := ZFSet.ext fun z =>
        by rw [ZFSet.mem_sep]; exact ⟨h1a z, fun ⟨hz, hR⟩ => h1b z hz hR⟩
      have hL2 : L = ZFSet.sep (fun z => ZFSet.pair α₂ z ∈ R)
          (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}) := ZFSet.ext fun z =>
        by rw [ZFSet.mem_sep]; exact ⟨h2a z, fun ⟨hz, hR⟩ => h2b z hz hR⟩
      have hEqReal : ZFSet.sep (fun z => ZFSet.pair α₁ z ∈ R)
            (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}) =
          ZFSet.sep (fun z => ZFSet.pair α₂ z ∈ R)
            (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}) := hL1.symm.trans hL2
      rw [hSliceEq hα₁, hSliceEq hα₂] at hEqReal
      rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph2In.mem hα₁)
          (isOrdinal_aleph2In.mem hα₂) with hlt | heq | hgt
      · have hIn2 : stageLaverReal M hα₂ hG ∈ _ :=
          hEqReal ▸ stageLaverReal_mem_later M hG hα₁ hα₂ hlt
        exact (laverReal_not_mem_ground _ (stageLaverFilter_isGeneric M hα₂ hG) hIn2).elim
      · exact heq
      · have hIn1 : stageLaverReal M hα₁ hG ∈ _ :=
          hEqReal.symm ▸ stageLaverReal_mem_later M hG hα₂ hα₁ hgt
        exact (laverReal_not_mem_ground _ (stageLaverFilter_isGeneric M hα₁ hG) hIn1).elim
  dsimp only; rw [h2Eq]
  exact hasInjectionIn_trans h2MG hPWW (TransitiveModel.powersetIn_mem hW) hfInj
    (hasInjectionIn_powersetIn_of_hasInjectionIn hWW hW hasInjectionIn_omega_prod_omega)

/-- Helper for `laverIter_catch_aleph1_family`: any `≤ ℵ₁`-sized set
`AllConds ⊆ (laverIterPoset M).P` in `M` is contained in `csIterP M (laverIterSpec M) α` for some
`α ∈ ω₂^M`. -/
private theorem laverIter_exists_stage_containing_aleph1_conds (M : CTM.{u})
    {AllConds : ZFSet.{u}} (hAllCondsM : AllConds ∈ M.carrier)
    (hAllSubP2 : AllConds ⊆ (laverIterPoset M).P)
    (hAllCondsInj1 : haveI : TransitiveModel M.carrier := M.model
      HasInjectionIn M.carrier AllConds (aleph1In M.carrier)) :
    ∃ (α : ZFSet.{u}), α ∈ aleph2In M.carrier ∧ AllConds ⊆ csIterP M (laverIterSpec M) α := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  have hW : ZFSet.omega.{u} ∈ M.carrier := TransitiveModel.omega_mem
  have h1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have h2M : aleph2In M.carrier ∈ M.carrier := aleph2In_mem
  let DomMap := ZFSet.sep (fun pr => ∃ p ∈ AllConds, ∃ d ∈ TransitiveModel.powersetIn M.carrier
      (aleph2In M.carrier), pr = ZFSet.pair p d ∧ (∀ γ ∈ d, γ ∈ dom p) ∧ ∀ γ ∈ dom p, γ ∈ d)
    (ZFSet.prod AllConds (TransitiveModel.powersetIn M.carrier (aleph2In M.carrier)))
  have hDomMapM : DomMap ∈ M.carrier := TransitiveModel.sep_mem_of_definable
    (((PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        ((PureDelta0.ball 0 (PureDelta0.mem_dom 0 2)).and
          (PureDelta0.ball_dom 1 (PureDelta0.mem 0 1)))))).toDefinable1
      [AllConds, TransitiveModel.powersetIn M.carrier (aleph2In M.carrier)] fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl
        · exact hAllCondsM
        · exact TransitiveModel.powersetIn_mem h2M).of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
    (TransitiveModel.prod_mem hAllCondsM (TransitiveModel.powersetIn_mem h2M))
  have hDomMapFunc : ZFSet.IsFunc AllConds
      (TransitiveModel.powersetIn M.carrier (aleph2In M.carrier)) DomMap := by
    refine ⟨ZFSet.sep_subset, fun p hp => ?_⟩
    have hpS := (mem_csIterP (laverIterSpec M) (ZFSet.mem_insert _ _)).mp (hAllSubP2 hp)
    have hdP : dom p ∈ TransitiveModel.powersetIn M.carrier (aleph2In M.carrier) :=
      (TransitiveModel.mem_powersetIn h2M).mpr ⟨dom_mem hpS.1, hpS.2.2.1⟩
    refine ⟨dom p, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp, hdP⟩, p, hp, dom p, hdP, rfl,
      fun _ h => h, fun _ h => h⟩, fun d' hd' => ?_⟩
    obtain ⟨_, _, _, _, _, hEq, h1, h2⟩ := ZFSet.mem_sep.mp hd'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
    exact ZFSet.ext fun γ => ⟨h1 γ, h2 γ⟩
  let S := ZFSet.sUnion (ran DomMap)
  have hSM : S ∈ M.carrier := TransitiveModel.sUnion_mem (ran_mem hDomMapM)
  have hSInj1 : HasInjectionIn M.carrier S (aleph1In M.carrier) := by
    refine hasInjectionIn_sUnion_of_indexed_card h1M isCardinalIn_aleph1In
      (omega_subset_alephNatIn 1) hAllCondsM hAllCondsInj1 hDomMapM
      (isFunction_of_isFunc hDomMapFunc) (dom_eq_of_isFunc hDomMapFunc) fun p hp => ?_
    have hpS := (mem_csIterP (laverIterSpec M) (ZFSet.mem_insert _ _)).mp (hAllSubP2 hp)
    have hApp : apply DomMap p = dom p := apply_eq_of_mem (isFunction_of_isFunc hDomMapFunc)
      (ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp,
        (TransitiveModel.mem_powersetIn h2M).mpr ⟨dom_mem hpS.1, hpS.2.2.1⟩⟩, p, hp, dom p,
        (TransitiveModel.mem_powersetIn h2M).mpr ⟨dom_mem hpS.1, hpS.2.2.1⟩, rfl,
        fun _ h => h, fun _ h => h⟩)
    rw [hApp]
    exact hasInjectionIn_trans (dom_mem hpS.1) hW h1M hpS.2.2.2.1
      (hasInjectionIn_of_subset hW (omega_subset_alephNatIn 1))
  have hSSub2 : S ⊆ aleph2In M.carrier := fun γ hγ => by
    obtain ⟨d, hdR, hγd⟩ := ZFSet.mem_sUnion.mp hγ
    obtain ⟨p, hpd⟩ := mem_ran.mp hdR
    exact ((TransitiveModel.mem_powersetIn h2M).mp
      (ZFSet.pair_mem_prod.mp (hDomMapFunc.1 hpd)).2).2 hγd
  have hW2 : ZFSet.omega.{u} ∈ aleph2In M.carrier :=
    isOrdinal_aleph2In.isTransitive _ aleph1In_mem_aleph2In
      (mem_cardSuccIn_of_isOrdinal hW isOrdinal_omega)
  have h2Reg : IsRegularCardinalIn M.carrier (aleph2In M.carrier) :=
    (isRegularCardinalIn_cardSuccIn h1M isCardinalIn_aleph1In (omega_subset_alephNatIn 1)).1
  obtain ⟨α, hα2, hαBnd⟩ := exists_bound_lt_of_regular h2M h2Reg hW2 hSM hSSub2
    ⟨aleph1In M.carrier, aleph1In_mem_aleph2In, hSInj1⟩
  refine ⟨α, hα2, fun p hp => ?_⟩
  have hp2 := hAllSubP2 hp
  have hpS := (mem_csIterP (laverIterSpec M) (ZFSet.mem_insert _ _)).mp hp2
  have hDomSubα : dom p ⊆ α := fun γ hγ => hαBnd γ (ZFSet.mem_sUnion.mpr ⟨dom p,
    mem_ran.mpr ⟨p, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp,
      (TransitiveModel.mem_powersetIn h2M).mpr ⟨dom_mem hpS.1, hpS.2.2.1⟩⟩, p, hp, dom p,
      (TransitiveModel.mem_powersetIn h2M).mpr ⟨dom_mem hpS.1, hpS.2.2.1⟩, rfl,
      fun _ h => h, fun _ h => h⟩⟩, hγ⟩)
  have hRestrEq : restrict p α = p := by
    ext z; rw [mem_restrict]
    exact ⟨fun h => h.1, fun hz => let ⟨γ, v, hE⟩ := hpS.2.1.1 z hz
      ⟨hz, γ, hDomSubα (mem_dom.mpr ⟨v, hE ▸ hz⟩), v, hE⟩⟩
  exact hRestrEq ▸ csIterP_restrict_mem (laverIterSpec M) (isOrdinal_aleph2In.mem hα2)
    (hTrans h2M hα2) h2M hp2

/-- **Catching Lemma**: every `ℵ₁`-sized family `F ⊆ omegaFunsIn M[G]` in the Laver extension is
contained in `omegaFunsIn M[G_α]` for some stage `α ∈ ω₂^M`. -/
theorem laverIter_catch_aleph1_family (M : CTM.{u}) (hCH : CHIn M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric (laverIterPoset M) G)
    {F : ZFSet.{u}}
    (hFMG : F ∈ (M.extend (laverIterPoset M) hG).carrier)
    (hFSub : haveI : TransitiveModel (M.extend (laverIterPoset M) hG).carrier :=
        (M.extend (laverIterPoset M) hG).model
      F ⊆ omegaFunsIn (M.extend (laverIterPoset M) hG).carrier)
    (hFInj1 : haveI : TransitiveModel (M.extend (laverIterPoset M) hG).carrier :=
        (M.extend (laverIterPoset M) hG).model
      HasInjectionIn (M.extend (laverIterPoset M) hG).carrier F
        (aleph1In (M.extend (laverIterPoset M) hG).carrier)) :
    ∃ (α : ZFSet.{u}) (hα : α ∈ aleph2In M.carrier),
      let hαIn := ZFSet.mem_insert_of_mem (aleph2In M.carrier) hα
      let hGα := laverStageGeneric_isGeneric M hαIn hG
      haveI : TransitiveModel (M.extend (csIterPoset M (laverIterSpec M) hαIn) hGα).carrier :=
        (M.extend (csIterPoset M (laverIterSpec M) hαIn) hGα).model
      F ⊆ omegaFunsIn (M.extend (csIterPoset M (laverIterSpec M) hαIn) hGα).carrier := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  let P2 := laverIterPoset M
  let MG := (M.extend P2 hG).carrier
  have : TransitiveModel MG := (M.extend P2 hG).model
  have hW : ZFSet.omega.{u} ∈ M.carrier := TransitiveModel.omega_mem
  have h1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hWW : ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u} ∈ M.carrier :=
    TransitiveModel.prod_mem hW hW
  have hDomM : ZFSet.prod (aleph1In M.carrier) (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}) ∈
      M.carrier := TransitiveModel.prod_mem h1M hWW
  rcases ZFSet.eq_empty_or_nonempty F with rfl | ⟨f₀, hf₀⟩
  · exact ⟨∅, isOrdinal_aleph2In.isTransitive _ aleph1In_mem_aleph2In
      (isOrdinal_aleph1In.isTransitive _ (mem_cardSuccIn_of_isOrdinal hW isOrdinal_omega)
        ZFSet.omega_zero), fun _ h => (ZFSet.notMem_empty _ h).elim⟩
  have h1Eq : aleph1In MG = aleph1In M.carrier :=
    proper_and_aleph2CC_preserves_alephNat M P2 (laverIterPoset_isProper M)
      (laverIterPoset_hasAleph2CC M hCH) hG 1
  have h1MG : aleph1In M.carrier ∈ MG := h1Eq ▸ aleph1In_mem
  obtain ⟨e, heMG, heFunc, heSurj⟩ :=
    hasSurjectionIn_of_hasInjectionIn hFMG h1MG hf₀ (h1Eq ▸ hFInj1)
  let Erel := ZFSet.sep (fun z => ∃ ξ ∈ aleph1In M.carrier,
    ∃ nk ∈ ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}, z = ZFSet.pair ξ nk ∧
      ∃ f ∈ F, ZFSet.pair ξ f ∈ e ∧ nk ∈ f)
    (ZFSet.prod (aleph1In M.carrier) (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}))
  have hErelMG : Erel ∈ MG := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ ξ ∈ ρ 1, ∃ nk ∈ ρ 2, ρ 0 = ZFSet.pair ξ nk ∧ ∃ f ∈ ρ 3, ZFSet.pair ξ f ∈ ρ 4 ∧ nk ∈ f) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex 5 ((PureDelta0.pair_mem 2 0 7).and (PureDelta0.mem 1 0)))))
    exact TransitiveModel.sep_mem_of_definable ((hRaw.toDefinable1 (M := MG)
      [aleph1In M.carrier, ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}, F, e] fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl
        · exact h1MG
        · exact subset_genericExtension P2 hG.one_mem hWW
        · exact hFMG
        · exact heMG).of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      (subset_genericExtension P2 hG.one_mem hDomM)
  obtain ⟨σ, hσM, hσName, hσVal⟩ := hErelMG
  obtain ⟨Fmap, hFmapFuns, _, hFmapVal⟩ := ccc_nice_antichain_map M P2 hDomM hσM hσName
  obtain ⟨hFmapM, hFmapFunc⟩ :=
    (TransitiveModel.mem_funsIn hDomM (antichainsIn_mem P2)).mp hFmapFuns
  let AllConds := ZFSet.sUnion (ran Fmap)
  have hAllCondsM : AllConds ∈ M.carrier := TransitiveModel.sUnion_mem (ran_mem hFmapM)
  have hcc := laverIterPoset_hasAleph2CC M hCH
  have hDomInj1 : HasInjectionIn M.carrier
      (ZFSet.prod (aleph1In M.carrier) (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}))
      (aleph1In M.carrier) :=
    hasInjectionIn_trans hDomM (TransitiveModel.prod_mem h1M h1M) h1M
      (hasInjectionIn_prod_map h1M hWW h1M h1M (hasInjectionIn_refl h1M)
        (hasInjectionIn_trans hWW hW h1M hasInjectionIn_omega_prod_omega
          (hasInjectionIn_of_subset hW (omega_subset_alephNatIn 1))))
      (hasInjectionIn_card_prod_self h1M isCardinalIn_aleph1In (omega_subset_alephNatIn 1))
  have hAllCondsInj1 : HasInjectionIn M.carrier AllConds (aleph1In M.carrier) :=
    hasInjectionIn_sUnion_of_indexed_card h1M isCardinalIn_aleph1In (omega_subset_alephNatIn 1)
      hDomM hDomInj1 hFmapM (isFunction_of_isFunc hFmapFunc)
      (dom_eq_of_isFunc hFmapFunc) fun z hz =>
        let ⟨hAM, hAAnti⟩ := (mem_antichainsIn P2).mp (apply_mem_codomain hFmapFunc hz)
        hcc _ hAM hAAnti
  have hAllSubP2 : AllConds ⊆ P2.P := fun p hp => by
    obtain ⟨A, hAR, hpA⟩ := ZFSet.mem_sUnion.mp hp
    obtain ⟨z, hzA⟩ := mem_ran.mp hAR
    exact ((mem_antichainsIn P2).mp (ZFSet.pair_mem_prod.mp (hFmapFunc.1 hzA)).2).2.1 hpA
  obtain ⟨α, hα2, hAllSubPα⟩ := laverIter_exists_stage_containing_aleph1_conds M hAllCondsM
    hAllSubP2 hAllCondsInj1
  have hαIn : α ∈ insert (aleph2In M.carrier) (aleph2In M.carrier) := ZFSet.mem_insert_of_mem _ hα2
  let Pα := csIterPoset M (laverIterSpec M) hαIn
  let Gα := laverStageGeneric M hαIn G
  have hGα : IsGeneric Pα Gα := laverStageGeneric_isGeneric M hαIn hG
  have : TransitiveModel (M.extend Pα hGα).carrier := (M.extend Pα hGα).model
  refine ⟨α, hα2, fun f hfF => ?_⟩
  obtain ⟨ξ, hξ1, hξf⟩ := heSurj f hfF
  have hfFunc : ZFSet.IsFunc ZFSet.omega.{u} ZFSet.omega.{u} f := (mem_omegaFunsIn.mp (hFSub hfF)).2
  -- Build a `P_α`-name `τ_ξ` for `f`!
  have h0M : (∅ : ZFSet.{u}) ∈ M.carrier := TransitiveModel.empty_mem M.carrier
  have hCkDef := definable2_check (M := M.carrier) h0M
  obtain ⟨CkWW, hCkWWM, hCkWWMem⟩ := TransitiveModel.replacement_of_definable hCkDef hWW fun x hx =>
    ⟨check ∅ x, ⟨check_mem h0M (hTrans hWW hx), rfl⟩, fun _ ⟨_, h⟩ => h⟩
  let τ := ZFSet.sep (fun z => ∃ nk ∈ ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u},
    ∃ c ∈ CkWW, ∃ p ∈ Pα.P, c = check ∅ nk ∧ p ∈ apply Fmap (ZFSet.pair ξ nk) ∧ z = ZFSet.pair c p)
    (ZFSet.prod CkWW Pα.P)
  have hτM : τ ∈ M.carrier := by
    have hD1 : Definable1 M.carrier (fun z =>
        ∃ nk ∈ ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}, ∃ c ∈ CkWW, ∃ p ∈ Pα.P,
          c = check ∅ nk ∧
          (∃ pr ∈ ZFSet.prod (aleph1In M.carrier) (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}),
            pr = ZFSet.pair ξ nk ∧ ∃ A ∈ antichainsIn M.carrier P2,
              ZFSet.pair pr A ∈ Fmap ∧ p ∈ A) ∧ z = ZFSet.pair c p) :=
      (DefinablePred.bex_const hTrans hWW (DefinablePred.bex_const hTrans hCkWWM
        (DefinablePred.bex_const hTrans Pα.P_mem
          ((hCkDef.reindex (fun | 0 => 2 | _ => 1)).and
            ((DefinablePred.bex_const hTrans hDomM
              (((Delta0Pred.isPair hTrans TransitiveModel.nonempty 0 4 1).spec (hTrans h1M hξ1)
                  |>.toDefinable).and
                (DefinablePred.bex_const hTrans (antichainsIn_mem P2)
                  ((Delta0Pred.pair_mem_const hTrans TransitiveModel.nonempty hFmapM
                    1 0).toDefinable.and
                    (PureDelta0.mem 2 0).toPureFormula.toDefinablePred)))).and
              (Delta0Pred.isPair hTrans TransitiveModel.nonempty 1 0 3).toDefinable))))).of_iff
        fun _ _ => by simp only [Function.comp_apply, envCons_zero, envCons_succ]
    refine TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => ?_)
      (TransitiveModel.prod_mem hCkWWM Pα.P_mem)
    refine exists_congr fun nk => and_congr_right fun hnk => exists_congr fun c =>
      and_congr_right fun _ => exists_congr fun p => and_congr_right fun _ =>
      and_congr_right fun _ => and_congr ?_ Iff.rfl
    constructor
    · rintro ⟨pr, _, rfl, A, _, hprA, hpA⟩
      exact (apply_eq_of_mem (isFunction_of_isFunc hFmapFunc) hprA).symm ▸ hpA
    · intro hpA
      have hpr := ZFSet.pair_mem_prod.mpr ⟨hξ1, hnk⟩
      exact ⟨_, hpr, rfl, apply Fmap _, apply_mem_codomain hFmapFunc hpr,
        pair_apply_mem (isFunction_of_isFunc hFmapFunc) (dom_eq_of_isFunc hFmapFunc ▸ hpr), hpA⟩
  have hτName : IsName Pα.P τ := by
    rw [isName_iff]; intro z hz
    obtain ⟨_, nk, _, c, _, p, hpP, rfl, _, rfl⟩ := ZFSet.mem_sep.mp hz
    exact ⟨_, p, rfl, hpP, isName_check Pα.one_mem_P nk⟩
  refine mem_omegaFunsIn.mpr ⟨⟨τ, hτM, hτName, ?_⟩, hfFunc⟩
  have h0Gα : (∅ : ZFSet.{u}) ∈ Gα := hGα.one_mem
  ext nk; rw [mem_val]
  constructor
  · rintro ⟨c, p, hMem, hpGα, rfl⟩
    obtain ⟨_, nk', hnk', c', _, p', _, rfl, hpF, hEq⟩ := ZFSet.mem_sep.mp hMem
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
    rw [val_check h0Gα nk']
    have hInE : ZFSet.pair ξ nk' ∈ Erel := by
      rw [← hσVal]
      exact (hFmapVal _ (ZFSet.pair_mem_prod.mpr ⟨hξ1, hnk'⟩) G hG).mpr ⟨p, hpF, hpGα.2⟩
    obtain ⟨_, _, _, _, _, hE, f', _, hξf', hnkf'⟩ := ZFSet.mem_sep.mp hInE
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE
    exact (isFunction_of_isFunc heFunc).2 ξ f' f hξf' hξf ▸ hnkf'
  · intro hnkf
    have hnkWW : nk ∈ ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u} := hfFunc.1 hnkf
    have hInE : ZFSet.pair ξ nk ∈ val G σ := by
      rw [hσVal]
      exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ1, hnkWW⟩, ξ, hξ1, nk, hnkWW, rfl,
        f, hfF, hξf, hnkf⟩
    obtain ⟨p, hpF, hpG⟩ := (hFmapVal _ (ZFSet.pair_mem_prod.mpr ⟨hξ1, hnkWW⟩) G hG).mp hInE
    have hpAll : p ∈ AllConds := ZFSet.mem_sUnion.mpr ⟨apply Fmap (ZFSet.pair ξ nk),
      mem_ran.mpr ⟨_, pair_apply_mem (isFunction_of_isFunc hFmapFunc)
        (dom_eq_of_isFunc hFmapFunc ▸ ZFSet.pair_mem_prod.mpr ⟨hξ1, hnkWW⟩)⟩, hpF⟩
    have hpPα : p ∈ Pα.P := hAllSubPα hpAll
    have hcCk : check ∅ nk ∈ CkWW :=
      (hCkWWMem _).mpr ⟨check_mem h0M (hTrans hWW hnkWW), nk, hnkWW, rfl⟩
    exact ⟨check ∅ nk, p, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hcCk, hpPα⟩,
      nk, hnkWW, check ∅ nk, hcCk, p, hpPα, rfl, hpF, rfl⟩, ⟨hpPα, hpG⟩, val_check h0Gα nk⟩

/-- **Model 11 (The Laver Model, Pure `Con(ZFC)`)**:
forcing over a countable transitive model `M_L ⊨ ZFC + V = L` with the length-`ω₂^L`
countable-support iteration of Laver forcing produces a countable transitive model `M₁₁` of ZFC
satisfying:
- `𝔠 = ℵ₂` (`ContinuumEqAleph2In`),
- `2^{ℵ₁} = 𝔠` (`PowerAleph1EqContinuumIn`),
- `¬ CH` (`¬ CHIn`),
- `𝔟 > ℵ₁` (`¬ BoundingNumberEqAleph1In`, hence `𝔟 = 𝔠 = ℵ₂`), and
- `¬ (2^𝔠 ≥ ℵ_ω)` (`¬ PowerContinuumGeAlephOmegaIn`, in fact `2^𝔠 = ℵ₃ < ℵ_ω`). -/
theorem exists_ctm_model11_laver :
    ∃ M₁₁ : CTM.{u},
      ContinuumEqAleph2In M₁₁.carrier ∧
      PowerAleph1EqContinuumIn M₁₁.carrier ∧
      ¬ CHIn M₁₁.carrier ∧
      ¬ BoundingNumberEqAleph1In M₁₁.carrier ∧
      ¬ PowerContinuumGeAlephOmegaIn M₁₁.carrier := by
  obtain ⟨M, _, hGCH, _, _⟩ := exists_ctm_constructible.{u}
  have : TransitiveModel M.carrier := M.model
  have hCH : CHIn M.carrier := gchIn_implies_chIn hGCH
  let P2 := laverIterPoset M
  obtain ⟨G, hG, _⟩ := exists_generic M P2 P2.one_mem_P
  let M₁₁ := M.extend P2 hG
  have : TransitiveModel M₁₁.carrier := M₁₁.model
  have hProp := laverIterPoset_isProper M
  have hcc := laverIterPoset_hasAleph2CC M hCH
  obtain ⟨hPow1, hPowW, hPow2⟩ := laverIter_cardinal_upper_bounds M hGCH hG
  have h2ToPowW := laverIter_aleph2_injects_powerset_omega M hCH hG
  -- 1. `ContinuumEqAleph2In M₁₁.carrier`
  have hCont : ContinuumEqAleph2In M₁₁.carrier := ⟨h2ToPowW, hPowW⟩
  -- 2. `PowerAleph1EqContinuumIn M₁₁.carrier`
  have hPow1Eq : PowerAleph1EqContinuumIn M₁₁.carrier :=
    hasInjectionIn_trans (TransitiveModel.powersetIn_mem aleph1In_mem) aleph2In_mem
      (TransitiveModel.powersetIn_mem TransitiveModel.omega_mem) hPow1 h2ToPowW
  -- 3. `¬ CHIn M₁₁.carrier`
  have hNotCH : ¬ CHIn M₁₁.carrier := fun hCH11 =>
    not_hasInjectionIn_cardSuccIn (M := M₁₁.carrier) aleph1In_mem
      (hasInjectionIn_trans aleph2In_mem (TransitiveModel.powersetIn_mem TransitiveModel.omega_mem)
        aleph1In_mem h2ToPowW hCH11)
  -- 4. `¬ BoundingNumberEqAleph1In M₁₁.carrier`
  have hNotB : ¬ BoundingNumberEqAleph1In M₁₁.carrier := by
    rintro ⟨F, hFM, hFInj1, hFSub, hFUnb⟩
    obtain ⟨α, hα2, hFCatch⟩ := laverIter_catch_aleph1_family M hCH hG hFM hFSub hFInj1
    have hαIn := ZFSet.mem_insert_of_mem (aleph2In M.carrier) hα2
    have hGα := laverStageGeneric_isGeneric M hαIn hG
    let Mα := M.extend (csIterPoset M (laverIterSpec M) hαIn) hGα
    have : TransitiveModel Mα.carrier := Mα.model
    have hHα := stageLaverFilter_isGeneric M hα2 hG
    let ℓ := stageLaverReal M hα2 hG
    -- `ℓ ∈ omegaFunsIn M₁₁.carrier` (via `val G (laverAllRealsName M)` slice at `α`!)
    have hℓFunc : ZFSet.IsFunc ZFSet.omega.{u} ZFSet.omega.{u} ℓ :=
      (mem_omegaFunsIn.mp (laverReal_mem_omegaFunsIn Mα hHα)).2
    have hℓMG : ℓ ∈ M₁₁.carrier := by
      let R := val G (laverAllRealsName M)
      have hRMG : R ∈ M₁₁.carrier := ⟨laverAllRealsName M, laverAllRealsName_mem M,
        isName_laverAllRealsName M, rfl⟩
      have hαMG : α ∈ M₁₁.carrier :=
        subset_genericExtension P2 hG.one_mem (TransitiveModel.trans aleph2In_mem hα2)
      have hWW := TransitiveModel.prod_mem (M := M₁₁.carrier)
        TransitiveModel.omega_mem TransitiveModel.omega_mem
      have hEq : ℓ = ZFSet.sep (fun z => ZFSet.pair α z ∈ R)
          (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}) := by
        ext z; rw [ZFSet.mem_sep, mem_val_laverAllRealsName M hG hα2]
        exact ⟨fun hz => ⟨hℓFunc.1 hz, hz⟩, fun h => h.2⟩
      rw [hEq]
      exact TransitiveModel.sep_mem_of_definable
        (((PureDelta0.pair_mem 1 0 2).toDefinable1 [α, R] fun z hz => by
            simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
            rcases hz with rfl | rfl <;> assumption).of_iff fun _ _ => by
          simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
            List.getD_cons_succ]) hWW
    obtain ⟨f, hfF, hNotDom⟩ := hFUnb ℓ (mem_omegaFunsIn.mpr ⟨hℓMG, hℓFunc⟩)
    exact hNotDom (laverReal_dominates_ground Mα hHα (hFCatch hfF))
  -- 5. `¬ PowerContinuumGeAlephOmegaIn M₁₁.carrier`
  have hNotPow : ¬ PowerContinuumGeAlephOmegaIn M₁₁.carrier := by
    intro hGe
    have hPowContTo3 : HasInjectionIn M₁₁.carrier
        (TransitiveModel.powersetIn M₁₁.carrier
          (TransitiveModel.powersetIn M₁₁.carrier ZFSet.omega.{u})) (aleph3In M₁₁.carrier) :=
      hasInjectionIn_trans
        (TransitiveModel.powersetIn_mem (TransitiveModel.powersetIn_mem TransitiveModel.omega_mem))
        (TransitiveModel.powersetIn_mem aleph2In_mem) aleph3In_mem
        (hasInjectionIn_powersetIn_of_hasInjectionIn
          (TransitiveModel.powersetIn_mem TransitiveModel.omega_mem) aleph2In_mem hPowW) hPow2
    exact (isCardinalIn_alephOmegaIn (M := M₁₁.carrier)).2 (aleph3In M₁₁.carrier)
      (alephNatIn_mem_alephOmegaIn 3)
      (hasInjectionIn_trans alephOmegaIn_mem
        (TransitiveModel.powersetIn_mem (TransitiveModel.powersetIn_mem TransitiveModel.omega_mem))
        aleph3In_mem hGe hPowContTo3)
  exact ⟨M₁₁, hCont, hPow1Eq, hNotCH, hNotB, hNotPow⟩

end Model11Laver

end TopologyByExample.Forcing
