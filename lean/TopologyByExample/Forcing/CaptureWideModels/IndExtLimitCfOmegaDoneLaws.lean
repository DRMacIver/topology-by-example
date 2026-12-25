/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.IndExtLimitCfOmegaFull
public import TopologyByExample.Forcing.CaptureTheta.FanLimits
public import TopologyByExample.Forcing.CaptureTheta.DetCodeRect

/-!
# Unconditional `n = 0` tuple-code laws from `isCodeRankNice_of_eval`

Step 1 of closing `IndExtState.limit_cf_omega_full`: removes all
`CodeDecRel`, `hsep_D₀`, `hsep_hit`, `hsep_wit`, and `hfull_iff` parameters from
`code_nonpos_false_zero_of_codeDec` and `code_pos_mem_quotient_zero_of_codeDec`
(in `IndExtLimitCfOmegaLaws.lean`) using `isCodeRankNice_of_eval` and
`buildCodeDec_of_isCodeRankNice` (from `IndExtReadTower.lean`).

1. `elem_sep_D₀_mem_N`, `elem_sep_hit_mem_N`, `elem_sep_wit_mem_N`:
   unconditional `H(θ)` separation helpers matching the exact signatures of
   `codeDec_sound_and_elem_iff`.
2. `code_nonpos_false_zero_done` and `code_pos_mem_quotient_zero_done`:
   prove `TowerRO.code_nonpos_false` and `TowerRO.code_pos_mem_quotient` at
   `n = 0` for any `k : ℕ` given only a `GoodCutModel` containing the nice
   code/rank/decider witnesses produced by `isCodeRankNice_of_eval` and
   `buildCodeDec_of_isCodeRankNice` (with zero `CodeDecRel`, `hsep_*`, or
   `hfull_iff` hypotheses).

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CaptureVertices CaptureTraces CaptureStart CapturePatterns
open CaptureWide CaptureIteration CaptureIteration.Plan CaptureTheta CaptureBorelStep
open Tools (HThetaFormula HThetaTerm elem_witness_of_HTheta envOfList_mem_N)

variable {s : WideSource.{u}} {c : Construction s.ground.carrier}
  {P_tag : TagPartition s.middle} {δ θ : ZFSet.{u}}

/-! ### 1. Local `H(θ)` separation helpers for `hsep_D₀`, `hsep_hit`, `hsep_wit` -/

private theorem hthetaTerm_snocSeq_l {M : Set ZFSet.{u}} [TransitiveModel M]
    {θ₀ : ZFSet.{u}} (hθM : θ₀ ∈ M) (hθReg : IsRegularCardinalIn M θ₀)
    (hωθ : ZFSet.omega.{u} ∈ θ₀)
    {ts tk : (ℕ → ZFSet.{u}) → ZFSet.{u}}
    (hs : HThetaTerm M θ₀ ts) (hk : HThetaTerm M θ₀ tk) :
    HThetaTerm M θ₀ (fun ρ ↦ snocSeq (ts ρ) (tk ρ)) :=
  HThetaTerm.insert hθM hθReg hωθ
    (HThetaTerm.pair hθM hθReg hωθ (HThetaTerm.dom hθM hθReg.1 hs) hk) hs

private theorem htheta_pair_mem_l {M : Set ZFSet.{u}} [TransitiveModel M]
    {θ₀ : ZFSet.{u}} (hθM : θ₀ ∈ M) (hθReg : IsRegularCardinalIn M θ₀)
    (hωθ : ZFSet.omega.{u} ∈ θ₀)
    {ta tb tc : (ℕ → ZFSet.{u}) → ZFSet.{u}}
    (ha : HThetaTerm M θ₀ ta) (hb : HThetaTerm M θ₀ tb) (hc : HThetaTerm M θ₀ tc) :
    HThetaFormula M θ₀ (fun ρ ↦ ZFSet.pair (ta ρ) (tb ρ) ∈ tc ρ) :=
  HThetaFormula.mem (HThetaTerm.pair hθM hθReg hωθ ha hb) hc

private theorem htheta_ball_l {M : Set ZFSet.{u}} [TransitiveModel M]
    {θ₀ : ZFSet.{u}} (hθM : θ₀ ∈ M) (hθReg : IsRegularCardinalIn M θ₀)
    {tA : (ℕ → ZFSet.{u}) → ZFSet.{u}} {P : (ℕ → ZFSet.{u}) → Prop}
    (hA : HThetaTerm M θ₀ tA) (hP : HThetaFormula M θ₀ P) :
    HThetaFormula M θ₀ (fun ρ ↦ ∀ x ∈ tA ρ, P (envCons x ρ)) :=
  (HThetaFormula.ex (hA.graph.and (HThetaFormula.ball hθM hθReg.1 0
    (hP.reindex fun | 0 => 0 | n + 1 => n + 2)))).of_iff fun ρ hρ ↦ by
    simp only [envCons_zero, envCons_succ]
    have heq : ∀ x, (envCons x (envCons (tA ρ) ρ) ∘ fun | 0 => 0 | n + 1 => n + 2) =
        envCons x ρ := fun _ ↦ funext fun | 0 => rfl | _ + 1 => rfl
    constructor
    · rintro ⟨_, _, rfl, h⟩ x hx; exact (heq x) ▸ h x hx
    · intro h; exact ⟨tA ρ, hA.mem ρ hρ, rfl, fun x hx ↦ (heq x).symm ▸ h x hx⟩

private theorem htheta_bex_l {M : Set ZFSet.{u}} [TransitiveModel M]
    {θ₀ : ZFSet.{u}} (hθM : θ₀ ∈ M) (hθReg : IsRegularCardinalIn M θ₀)
    {tA : (ℕ → ZFSet.{u}) → ZFSet.{u}} {P : (ℕ → ZFSet.{u}) → Prop}
    (hA : HThetaTerm M θ₀ tA) (hP : HThetaFormula M θ₀ P) :
    HThetaFormula M θ₀ (fun ρ ↦ ∃ x ∈ tA ρ, P (envCons x ρ)) :=
  (HThetaFormula.ex (hA.graph.and (HThetaFormula.bex hθM hθReg.1 0
    (hP.reindex fun | 0 => 0 | n + 1 => n + 2)))).of_iff fun ρ hρ ↦ by
    simp only [envCons_zero, envCons_succ]
    have heq : ∀ x, (envCons x (envCons (tA ρ) ρ) ∘ fun | 0 => 0 | n + 1 => n + 2) =
        envCons x ρ := fun _ ↦ funext fun | 0 => rfl | _ + 1 => rfl
    constructor
    · rintro ⟨_, _, rfl, x, hx, h⟩; exact ⟨x, hx, (heq x) ▸ h⟩
    · rintro ⟨x, hx, h⟩; exact ⟨tA ρ, hA.mem ρ hρ, rfl, x, hx, (heq x).symm ▸ h⟩

private theorem htheta_compat_l {M : Set ZFSet.{u}} [TransitiveModel M]
    {θ₀ : ZFSet.{u}} (hθM : θ₀ ∈ M) (hθReg : IsRegularCardinalIn M θ₀)
    (hωθ : ZFSet.omega.{u} ∈ θ₀)
    {ta tb tc td : (ℕ → ZFSet.{u}) → ZFSet.{u}}
    (ha : HThetaTerm M θ₀ ta) (hb : HThetaTerm M θ₀ tb)
    (hc : HThetaTerm M θ₀ tc) (hd : HThetaTerm M θ₀ td) :
    HThetaFormula M θ₀ fun ρ ↦
      ∃ z ∈ tc ρ, ZFSet.pair z (ta ρ) ∈ td ρ ∧ ZFSet.pair z (tb ρ) ∈ td ρ :=
  htheta_bex_l hθM hθReg hc
    ((htheta_pair_mem_l hθM hθReg hωθ (HThetaTerm.var 0) ha.shift hd.shift).and
      (htheta_pair_mem_l hθM hθReg hωθ (HThetaTerm.var 0) hb.shift hd.shift))

private theorem htheta_forcesInNice_l {M : Set ZFSet.{u}} [TransitiveModel M]
    {θ₀ : ZFSet.{u}} (hθM : θ₀ ∈ M) (hθReg : IsRegularCardinalIn M θ₀)
    (hωθ : ZFSet.omega.{u} ∈ θ₀)
    {tP tL tR tp tu : (ℕ → ZFSet.{u}) → ZFSet.{u}}
    (hP : HThetaTerm M θ₀ tP) (hL : HThetaTerm M θ₀ tL) (hR : HThetaTerm M θ₀ tR)
    (hp : HThetaTerm M θ₀ tp) (hu : HThetaTerm M θ₀ tu) :
    HThetaFormula M θ₀ fun ρ ↦
      tp ρ ∈ tP ρ ∧ ∀ q ∈ tP ρ, ZFSet.pair q (tp ρ) ∈ tL ρ →
        ∃ q' ∈ tP ρ, ZFSet.pair q' q ∈ tL ρ ∧
          ∃ w ∈ tP ρ, ZFSet.pair q' w ∈ tL ρ ∧ ZFSet.pair (tu ρ) w ∈ tR ρ := by
  have h1 := HThetaFormula.mem hp hP
  have h2 := htheta_ball_l hθM hθReg hP
    ((htheta_pair_mem_l hθM hθReg hωθ (HThetaTerm.var 0) hp.shift hL.shift).imp
      (htheta_bex_l hθM hθReg hP.shift
        ((htheta_pair_mem_l hθM hθReg hωθ
            (HThetaTerm.var 0) (HThetaTerm.var 1) (hL.shiftN 2)).and
          (htheta_bex_l hθM hθReg (hP.shiftN 2)
            ((htheta_pair_mem_l hθM hθReg hωθ
                (HThetaTerm.var 1) (HThetaTerm.var 0) (hL.shiftN 3)).and
              (htheta_pair_mem_l hθM hθReg hωθ
                (hu.shiftN 3) (HThetaTerm.var 0) (hR.shiftN 3)))))))
  exact (h1.and h2).of_iff fun _ _ ↦ Iff.rfl

private theorem definablePred_realize_set_l {M : Set ZFSet.{u}} [TransitiveModel M]
    {H : ZFSet.{u}} (hHm : H ∈ M) (φ : ZFFormula) :
    DefinablePred M fun ρ ↦ Realize { z | z ∈ H } φ ρ := by
  induction φ with
  | mem i j => exact DefinablePred.mem ⟨∅, empty_mem M⟩ i j
  | eq i j => exact DefinablePred.eq ⟨∅, empty_mem M⟩ i j
  | not _ ih => exact ih.not
  | and _ _ ih₁ ih₂ => exact ih₁.and ih₂
  | ex _ ih => exact DefinablePred.bex_const TransitiveModel.trans hHm ih

private theorem definable1_realize_set_l {M : Set ZFSet.{u}} [TransitiveModel M]
    {H : ZFSet.{u}} (hHm : H ∈ M) (φ : ZFFormula) {σ : ℕ → ZFSet.{u}} (hσ : ∀ i, σ i ∈ M) :
    Definable1 M fun p ↦ Realize { z | z ∈ H } φ (envCons p σ) := by
  obtain ⟨ψ, τ, hτ, hψ⟩ := definablePred_realize_set_l hHm φ
  let τ' : ℕ → ZFSet.{u} := fun i ↦ if i % 2 = 0 then σ (i / 2) else τ (i / 2)
  have hτ' : ∀ i, τ' i ∈ M := fun i ↦ by dsimp [τ']; split_ifs <;> [exact hσ _; exact hτ _]
  refine ⟨ψ.reindex fun i ↦ if i = 0 then 0 else if i % 2 = 0 then 2 * i - 3 else 2 * i + 1,
    τ', hτ', fun ρ hρ ↦ ?_⟩
  rw [hψ (envCons (ρ 0) σ) (fun i ↦ by cases i <;> [exact hρ 0; exact hσ _]), realize_reindex]
  have heq : (interleave ρ τ' ∘ fun i ↦
      if i = 0 then 0 else if i % 2 = 0 then 2 * i - 3 else 2 * i + 1) =
      interleave (envCons (ρ 0) σ) τ := funext fun i ↦ by
    cases i with
    | zero => rfl
    | succ m =>
      change interleave ρ τ' (if (m + 1) % 2 = 0 then 2 * (m + 1) - 3 else 2 * (m + 1) + 1) =
        interleave (envCons (ρ 0) σ) τ (m + 1)
      by_cases hp : (m + 1) % 2 = 0
      · have hk : ∃ j, m + 1 = 2 * j + 2 := ⟨m / 2, by omega⟩
        obtain ⟨j, hj⟩ := hk
        rw [hj, ite_eq_left (by omega : (2 * j + 2) % 2 = 0),
            show 2 * (2 * j + 2) - 3 = 2 * (2 * j) + 1 by omega,
            interleave_odd, show 2 * j + 2 = 2 * (j + 1) by omega, interleave_even]
        simp only [τ', ite_eq_left (by omega : (2 * j) % 2 = 0),
          show 2 * j / 2 = j by omega, envCons_succ]
      · have hk : ∃ j, m + 1 = 2 * j + 1 := ⟨m / 2, by omega⟩
        obtain ⟨j, hj⟩ := hk
        rw [hj, ite_eq_right (by omega : ¬ (2 * j + 1) % 2 = 0),
            show 2 * (2 * j + 1) + 1 = 2 * (2 * j + 1) + 1 from rfl,
            interleave_odd, interleave_odd]
        simp only [τ', ite_eq_right (by omega : ¬ (2 * j + 1) % 2 = 0),
          show (2 * j + 1) / 2 = j by omega]
  exact iff_of_eq (congrArg (Realize M ψ) heq.symm)

private theorem sep_of_ht_l {M : Set ZFSet.{u}} [TransitiveModel M]
    {θ₀ N A : ZFSet.{u}} (hθM : θ₀ ∈ M) (hθReg : IsRegularCardinalIn M θ₀)
    (hEl : IsElemSubmodel (heredCardLtIn M θ₀) N) (h0N : (∅ : ZFSet.{u}) ∈ N)
    (hAN : A ∈ N) (l : List ZFSet.{u}) (hl : ∀ x ∈ l, x ∈ N)
    (P : ZFSet.{u} → Prop) (φ : ZFFormula)
    (hiff : ∀ r ∈ A, P r ↔ Realize { z | z ∈ heredCardLtIn M θ₀ } φ (envCons r (envOfList l))) :
    ZFSet.sep P A ∈ N := by
  have hH := heredCardLtIn_isTransitive hθM hθReg.1
  have hPm : ZFSet.sep P A ∈ M := by
    have heq : ZFSet.sep P A = ZFSet.sep (fun r ↦ Realize { z | z ∈ heredCardLtIn M θ₀ } φ
        (envCons r (envOfList l))) A := ZFSet.ext fun r ↦ by
      simp only [ZFSet.mem_sep, and_congr_right_iff]; exact hiff r
    rw [heq]
    exact sep_mem_of_definable (definable1_realize_set_l (heredCardLtIn_mem hθM) φ
      fun k ↦ ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 (envOfList_mem_N h0N hl k))).1)
      ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hAN)).1
  exact elemSubmodel_sep_mem hEl hH (φ := φ) (envOfList_mem_N h0N hl) hAN
    (subset_mem_heredCardLtIn_of_mem hθM hθReg.1 hPm (hEl.1 hAN) ZFSet.sep_subset)
    ZFSet.sep_subset fun r hr ↦ by
      rw [ZFSet.mem_sep]; exact ⟨fun ⟨_, h⟩ ↦ (hiff r hr).mp h, fun h ↦ ⟨hr, (hiff r hr).mpr h⟩⟩

/-- Every element of `finSeqs ZFSet.omega` lies in `N`. -/
theorem finSeq_mem_N_of_elem {M : Set ZFSet.{u}} [TransitiveModel M]
    {θ₀ N : ZFSet.{u}} (hθM : θ₀ ∈ M) (hθReg : IsRegularCardinalIn M θ₀)
    (hωθ : ZFSet.omega.{u} ∈ θ₀) (hEl : IsElemSubmodel (heredCardLtIn M θ₀) N)
    (h0N : (∅ : ZFSet.{u}) ∈ N) {t : ZFSet.{u}} (ht : t ∈ finSeqs ZFSet.omega.{u}) :
    t ∈ N := by
  have hωS := elemSubmodel_omega_subset hθM hθReg hωθ hEl ⟨∅, h0N⟩
  have haux : ∀ m : ℕ, ∀ t, ZFSet.IsFunc (zfNat m) ZFSet.omega.{u} t → t ∈ N := fun m ↦ by
    induction m with
    | zero =>
      intro t ht
      have he : t = ∅ := ZFSet.ext fun z ↦
        ⟨fun hz ↦ by
          obtain ⟨i, hi, _, _, rfl⟩ := ZFSet.mem_prod.mp (ht.1 hz)
          exact (ZFSet.notMem_empty i hi).elim,
         fun hz ↦ (ZFSet.notMem_empty z hz).elim⟩
      exact he ▸ h0N
    | succ m ih =>
      intro t ht
      have hm : zfNat.{u} m ∈ zfNat.{u} (m + 1) := ZFSet.mem_insert (zfNat m) (zfNat m)
      obtain ⟨y, hy, huniq⟩ := ht.2 _ hm
      have hyN : y ∈ N := hωS (ZFSet.pair_mem_prod.mp (ht.1 hy)).2
      have hpairN := elemSubmodel_pair_mem hθM hθReg hωθ hEl (hωS (zfNat_mem_omega m)) hyN
      have hsub : restrict t (zfNat m) ∈ N := ih _ ⟨fun z hz ↦ by
          obtain ⟨hz1, i, hi, w, rfl⟩ := mem_restrict.mp hz
          exact ZFSet.pair_mem_prod.mpr ⟨hi, (ZFSet.pair_mem_prod.mp (ht.1 hz1)).2⟩,
        fun i hi ↦ by
          obtain ⟨w, hw, hu⟩ := ht.2 i (ZFSet.mem_insert_of_mem _ hi)
          exact ⟨w, pair_mem_restrict.mpr ⟨hw, hi⟩,
            fun w' hw' ↦ hu w' (mem_restrict.mp hw').1⟩⟩
      have heq : t = insert (ZFSet.pair (zfNat m) y) (restrict t (zfNat m)) :=
        ZFSet.ext fun z ↦ by
          constructor
          · intro hz
            obtain ⟨i, hi, w, _, rfl⟩ := ZFSet.mem_prod.mp (ht.1 hz)
            rcases ZFSet.mem_insert_iff.mp hi with rfl | hlt
            · rw [huniq w hz]; exact ZFSet.mem_insert _ _
            · exact ZFSet.mem_insert_of_mem _ (pair_mem_restrict.mpr ⟨hz, hlt⟩)
          · intro hz
            rcases ZFSet.mem_insert_iff.mp hz with rfl | hr
            · exact hy
            · exact (mem_restrict.mp hr).1
      rw [heq]; exact elemSubmodel_insert_mem hθM hθReg hωθ hEl hpairN hsub
  obtain ⟨m, hm, htf⟩ := mem_finSeqs.mp ht
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hm
  exact haux k t htf

/-- Unconditional `hsep_D₀` helper for `codeDec_sound_and_elem_iff`. -/
theorem elem_sep_D₀_mem_N {P₀ : ForcingPoset s.middle.carrier}
    {θ₀ N R p₀ : ZFSet.{u}}
    (hθM : θ₀ ∈ s.middle.carrier) (hθReg : IsRegularCardinalIn s.middle.carrier θ₀)
    (hωθ : ZFSet.omega.{u} ∈ θ₀)
    (hEl : IsElemSubmodel (heredCardLtIn s.middle.carrier θ₀) N)
    (h0N : (∅ : ZFSet.{u}) ∈ N)
    (hP₀N : P₀.P ∈ N) (hL₀N : P₀.le ∈ N) (hp₀N : p₀ ∈ N) (hRN : R ∈ N) :
    ∀ u ∈ N, ZFSet.sep (fun q ↦ P₀.Le q p₀ ∧
      (ForcesInNice P₀ R q u ∨
       ∀ q' ∈ P₀.P, P₀.Le q' q → ¬ ForcesInNice P₀ R q' u) ∨
      ¬ P₀.Compat q p₀) P₀.P ∈ N := fun u huN ↦ by
  have hH := heredCardLtIn_isTransitive hθM hθReg.1
  obtain ⟨φ, hφ⟩ :=
    ((htheta_pair_mem_l hθM hθReg hωθ (HThetaTerm.var 0) (HThetaTerm.var 3)
        (HThetaTerm.var 2)).and
      ((htheta_forcesInNice_l hθM hθReg hωθ (HThetaTerm.var 1) (HThetaTerm.var 2)
          (HThetaTerm.var 4) (HThetaTerm.var 0) (HThetaTerm.var 5)).or
        (htheta_ball_l hθM hθReg (HThetaTerm.var 1)
          ((htheta_pair_mem_l hθM hθReg hωθ (HThetaTerm.var 0) (HThetaTerm.var 1)
              (HThetaTerm.var 3)).imp
            (htheta_forcesInNice_l hθM hθReg hωθ (HThetaTerm.var 2) (HThetaTerm.var 3)
              (HThetaTerm.var 5) (HThetaTerm.var 0) (HThetaTerm.var 6)).not)))).or
      (htheta_compat_l hθM hθReg hωθ (HThetaTerm.var 0) (HThetaTerm.var 3)
        (HThetaTerm.var 1) (HThetaTerm.var 2)).not
  let l : List ZFSet.{u} := [P₀.P, P₀.le, p₀, R, u]
  have hl : ∀ x ∈ l, x ∈ N := fun x hx ↦ by
    simp only [l, List.mem_cons, List.not_mem_nil, or_false] at hx
    rcases hx with rfl | rfl | rfl | rfl | rfl <;> assumption
  refine sep_of_ht_l hθM hθReg hEl h0N hP₀N l hl _ φ fun r hr ↦ ?_
  have hR := hφ (envCons r (envOfList l)) fun i ↦ by
    cases i <;> [exact hH _ (hEl.1 hP₀N) hr; exact hEl.1 (envOfList_mem_N h0N hl _)]
  exact (by simp [ForcesInNice, ForcingPoset.Compat, ForcingPoset.Le, l,
    envCons_zero, envCons_succ] : _ ↔ _).trans hR.symm

/-- Unconditional `hsep_hit` helper for `codeDec_sound_and_elem_iff`. -/
theorem elem_sep_hit_mem_N {Pₙ : ForcingPoset s.middle.carrier}
    {θ₀ N Hpos Hneg : ZFSet.{u}}
    (hθM : θ₀ ∈ s.middle.carrier) (hθReg : IsRegularCardinalIn s.middle.carrier θ₀)
    (hωθ : ZFSet.omega.{u} ∈ θ₀)
    (hEl : IsElemSubmodel (heredCardLtIn s.middle.carrier θ₀) N)
    (h0N : (∅ : ZFSet.{u}) ∈ N)
    (hPₙN : Pₙ.P ∈ N) (hLₙN : Pₙ.le ∈ N) (hHpN : Hpos ∈ N) (hHnN : Hneg ∈ N) :
    ∀ t ∈ finSeqs ZFSet.omega.{u}, ∀ ep ∈ N,
      ZFSet.sep (fun r ↦ ¬ Pₙ.Compat r ep ∨ ZFSet.pair t r ∈ Hpos ∨ ZFSet.pair t r ∈ Hneg) Pₙ.P ∈
        N := fun t ht ep hepN ↦ by
  have hH := heredCardLtIn_isTransitive hθM hθReg.1
  have htN := finSeq_mem_N_of_elem hθM hθReg hωθ hEl h0N ht
  obtain ⟨φ, hφ⟩ :=
    (htheta_compat_l hθM hθReg hωθ (HThetaTerm.var 0) (HThetaTerm.var 3)
      (HThetaTerm.var 1) (HThetaTerm.var 2)).not.or
      ((htheta_pair_mem_l hθM hθReg hωθ (HThetaTerm.var 4) (HThetaTerm.var 0)
          (HThetaTerm.var 5)).or
        (htheta_pair_mem_l hθM hθReg hωθ (HThetaTerm.var 4) (HThetaTerm.var 0)
          (HThetaTerm.var 6)))
  let l : List ZFSet.{u} := [Pₙ.P, Pₙ.le, ep, t, Hpos, Hneg]
  have hl : ∀ x ∈ l, x ∈ N := fun x hx ↦ by
    simp only [l, List.mem_cons, List.not_mem_nil, or_false] at hx
    rcases hx with rfl | rfl | rfl | rfl | rfl | rfl <;> assumption
  refine sep_of_ht_l hθM hθReg hEl h0N hPₙN l hl _ φ fun r hr ↦ ?_
  have hR := hφ (envCons r (envOfList l)) fun i ↦ by
    cases i <;> [exact hH _ (hEl.1 hPₙN) hr; exact hEl.1 (envOfList_mem_N h0N hl _)]
  exact (by simp [ForcingPoset.Compat, ForcingPoset.Le, l,
    envCons_zero, envCons_succ] : _ ↔ _).trans hR.symm

/-- Unconditional `hsep_wit` helper for `codeDec_sound_and_elem_iff`. -/
theorem elem_sep_wit_mem_N {Pₙ : ForcingPoset s.middle.carrier}
    {θ₀ N Hpos : ZFSet.{u}}
    (hθM : θ₀ ∈ s.middle.carrier) (hθReg : IsRegularCardinalIn s.middle.carrier θ₀)
    (hωθ : ZFSet.omega.{u} ∈ θ₀)
    (hEl : IsElemSubmodel (heredCardLtIn s.middle.carrier θ₀) N)
    (h0N : (∅ : ZFSet.{u}) ∈ N)
    (hPₙN : Pₙ.P ∈ N) (hLₙN : Pₙ.le ∈ N) (hHpN : Hpos ∈ N) :
    ∀ t ∈ finSeqs ZFSet.omega.{u}, ∀ w₀ ∈ N,
      ZFSet.sep (fun q ↦ ¬ Pₙ.Compat q w₀ ∨
        ∃ j ∈ ZFSet.omega.{u}, ZFSet.pair (snocSeq t j) q ∈ Hpos) Pₙ.P ∈ N :=
  fun t ht w₀ hw₀N ↦ by
    have hH := heredCardLtIn_isTransitive hθM hθReg.1
    have htN := finSeq_mem_N_of_elem hθM hθReg hωθ hEl h0N ht
    have hωN := elemSubmodel_omega_mem hθM hθReg hωθ hEl ⟨∅, h0N⟩
    obtain ⟨φ, hφ⟩ :=
      (htheta_compat_l hθM hθReg hωθ (HThetaTerm.var 0) (HThetaTerm.var 3)
        (HThetaTerm.var 1) (HThetaTerm.var 2)).not.or
        (htheta_bex_l hθM hθReg (HThetaTerm.var 4)
          (htheta_pair_mem_l hθM hθReg hωθ
            (hthetaTerm_snocSeq_l hθM hθReg hωθ (HThetaTerm.var 6) (HThetaTerm.var 0))
            (HThetaTerm.var 1) (HThetaTerm.var 7)))
    let l : List ZFSet.{u} := [Pₙ.P, Pₙ.le, w₀, ZFSet.omega.{u}, t, Hpos]
    have hl : ∀ x ∈ l, x ∈ N := fun x hx ↦ by
      simp only [l, List.mem_cons, List.not_mem_nil, or_false] at hx
      rcases hx with rfl | rfl | rfl | rfl | rfl | rfl <;> assumption
    refine sep_of_ht_l hθM hθReg hEl h0N hPₙN l hl _ φ fun r hr ↦ ?_
    have hR := hφ (envCons r (envOfList l)) fun i ↦ by
      cases i <;> [exact hH _ (hEl.1 hPₙN) hr; exact hEl.1 (envOfList_mem_N h0N hl _)]
    exact (by simp [ForcingPoset.Compat, ForcingPoset.Le, l,
      envCons_zero, envCons_succ] : _ ↔ _).trans hR.symm

/-! ### 2. Discharging `CodeDecRel`, `hsep_*`, and `hfull_iff` at `n = 0` -/

/-- Cast helper: `val G (iterZName S n) = val (roPreFilter Pₙ G) (mapName z_name)`. -/
private theorem val_iterZName_eq_roPre (S : RemapStageData s c P_tag δ) (k : ℕ)
    {F₁ : Set ZFSet.{u}} (hF₁ : IsGeneric (S.iters (0 + k)).poset F₁) :
    val F₁ ((baseEmbedIter S (0 + k)).mapName ((baseTowerLift s c).z_name (0 + k))) =
      val (roFilter (S.iters (0 + k)).poset F₁) (iterZName S (0 + k)) := by
  rw [(baseEmbedIter S (0 + k)).val_mapName ((baseTowerLift s c).z_isName (0 + k)).isName,
    ← val_iterZName S (0 + k) hF₁]

/-- Helper: lift `CodeDecRel` from `C_nice` to `niceOfCodeName`. -/
private theorem codeDecRel_of_nameOfNice (S : RemapStageData s c P_tag δ) {k : ℕ}
    {C_nice p₀ Hpos Hneg : ZFSet.{u}}
    (hCnm : C_nice ∈ s.middle.carrier)
    (hC_rsub : C_nice ⊆ ZFSet.prod (codeBase (zfNat (0 + k))) (S.iters 0).poset.P)
    (hDec : CodeDecRel s c δ (S.emb 0 k) (0 + k) C_nice p₀ Hpos Hneg) :
    let P₀ := (S.iters 0).poset
    let C_name := nameOfNice P₀.one (codeBase (zfNat (0 + k))) P₀.P C_nice
    CodeDecRel s c δ (S.emb 0 k) (0 + k) (niceOfCodeName P₀ (0 + k) C_name) p₀ Hpos Hneg := by
  intro P₀ C_name
  let cb := codeBase (zfNat (0 + k))
  have h1m : P₀.one ∈ s.middle.carrier := TransitiveModel.trans P₀.P_mem P₀.one_mem_P
  have hcbm : cb ∈ s.middle.carrier :=
    codeBase_mem (TransitiveModel.trans omega_mem (zfNat_mem_omega (0 + k)))
  have hCname_M : C_name ∈ s.middle.carrier := nameOfNice_mem h1m hcbm P₀.P_mem hCnm
  have hCname_is : IsName P₀.P C_name := isName_nameOfNice P₀.one_mem_P
  have hfin_iff : ∀ {p u}, u ∈ cb → p ∈ P₀.P →
      (ForcesInNice P₀ (niceOfCodeName P₀ (0 + k) C_name) p u ↔ ForcesInNice P₀ C_nice p u) :=
    fun {p u} hu hp ↦ by
      have hum : u ∈ s.middle.carrier := TransitiveModel.trans hcbm hu
      exact (forcesInNice_niceOfCodeName_iff P₀ hCname_M hCname_is hu hp).trans
        ((forcesMem_iff_forall_generic s.middle P₀ hp (check_mem h1m hum) hCname_M
          (isName_check P₀.one_mem_P u) hCname_is).trans
          ((forall_congr' fun G₀' ↦ imp_congr_right fun hG₀' ↦ imp_congr_right fun _ ↦ by
            rw [val_check hG₀'.one_mem u]).trans
            (forcesInNice_niceOfCodeName_nameOfNice_iff P₀ hCnm hC_rsub hu hp)))
  exact ⟨hDec.pos_sub, hDec.neg_sub, hDec.disj, hDec.pos_down, hDec.neg_down,
    fun t ht i hi j hj b hb p hp hF ↦ hDec.leaf t ht i hi j hj b hb p hp
      ((hfin_iff (ZFSet.pair_mem_prod.mpr ⟨ht, ZFSet.mem_union.mpr (Or.inr (ZFSet.mem_sep.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega 2,
          ZFSet.pair_mem_prod.mpr ⟨hi, ZFSet.pair_mem_prod.mpr ⟨hj, hb⟩⟩⟩,
         i, hi, j, hj, b, hb, rfl⟩))⟩) hp).mp hF),
    fun t ht p hp hF ↦ hDec.compl t ht p hp
      ((hfin_iff (ZFSet.pair_mem_prod.mpr ⟨ht, ZFSet.mem_union.mpr
        (Or.inl (ZFSet.mem_pair.mpr (Or.inl rfl)))⟩) hp).mp hF),
    fun t ht p hp hF ↦ hDec.union t ht p hp
      ((hfin_iff (ZFSet.pair_mem_prod.mpr ⟨ht, ZFSet.mem_union.mpr
        (Or.inl (ZFSet.mem_pair.mpr (Or.inr rfl)))⟩) hp).mp hF),
    hDec.dense_root,
    fun t ht r hr hor b hb p hp hpp₀ hrp hF ↦ hDec.dense_union_child t ht r hr hor b hb p hp
      hpp₀ hrp ((hfin_iff (ZFSet.pair_mem_prod.mpr ⟨ht, ZFSet.mem_union.mpr
        (Or.inl (ZFSet.mem_pair.mpr (Or.inr rfl)))⟩) hp).mp hF)⟩

set_option linter.longDeclaration false in
/-- Helper: from `C ∈ W₀` evaluating to `B` on `c.X^k`, produce the nice code,
rank nice name, `p₀ ∈ F₀`, and `(Hpos, Hneg) ∈ s.middle.carrier` with
`CodeDecRel` and full `W₁` soundness via `isCodeRankNice_of_eval` and
`buildCodeDec_of_isCodeRankNice`. -/
theorem build_codeDec_bundle_zero (S : RemapStageData s c P_tag δ)
    {k : ℕ} {G₀ : Set ZFSet.{u}} (hG₀ : IsGeneric (roPoset (S.iters 0).poset) G₀)
    {C B : ZFSet.{u}}
    (hCm : C ∈ (s.middle.extend (roPoset (S.iters 0).poset) hG₀).carrier)
    (hEv : HasEval (s.middle.extend (roPoset (S.iters 0).poset) hG₀).carrier
      c.X (zfNat k) C B) :
    let P₀ := (S.iters 0).poset
    let F₀ := roPreFilter P₀ G₀
    let hF₀ := (roPreFilter_generic hG₀).1
    ∃ C_nice ∈ s.middle.carrier, ∃ rk_nice ∈ s.middle.carrier, ∃ p₀ ∈ F₀,
      ∃ Hpos ∈ s.middle.carrier, ∃ Hneg ∈ s.middle.carrier,
      ∃ E₀ α rk : ZFSet.{u},
      let C_name := nameOfNice P₀.one (codeBase (zfNat (0 + k))) P₀.P C_nice
      C_nice ⊆ ZFSet.prod (codeBase (zfNat (0 + k))) P₀.P ∧
      IsName P₀.P C_name ∧
      val F₀ C_name = C ∧
      CodeDecRel s c δ (S.emb 0 k) (0 + k) C_nice p₀ Hpos Hneg ∧
      IsCodeEval (s.middle.extend P₀ hF₀).carrier
        (cantorRealsIn (s.middle.extend P₀ hF₀).carrier)
        (zfNat (0 + k)) C E₀ α rk ∧
      E₀ ∈ (s.middle.extend P₀ hF₀).carrier ∧
      α ∈ (s.middle.extend P₀ hF₀).carrier ∧
      rk ∈ (s.middle.extend P₀ hF₀).carrier ∧
      ∅ ∈ dom E₀ ∧
      C ⊆ codeBase (zfNat (0 + k)) ∧
      (∀ (F₁ : Set ZFSet.{u}) (hF₁ : IsGeneric (S.iters (0 + k)).poset F₁),
        (S.emb 0 k).preimage F₁ = F₀ →
        (evalCodeOn (s.middle.extend (S.iters (0 + k)).poset hF₁).carrier k C
          (dropFirst 0 k (val (roFilter (S.iters (0 + k)).poset F₁) (iterZName S (0 + k)))) ↔
         ∃ r ∈ F₁, ZFSet.pair ∅ r ∈ Hpos)) := by
  intro P₀ F₀ hF₀
  have hCE₀ : (s.middle.extend P₀ hF₀).carrier =
      (s.middle.extend (roPoset P₀) hG₀).carrier := (roPreFilter_generic hG₀).2.2
  have hMW₀ : s.middle.carrier ⊆ (s.middle.extend P₀ hF₀).carrier :=
    subset_genericExtension P₀ hF₀.one_mem
  have hX₀ : c.X ∈ (s.middle.extend P₀ hF₀).carrier := hMW₀ (s.ground_sub c.mem_X)
  have hXsub₀ : c.X ⊆ cantorRealsIn (s.middle.extend P₀ hF₀).carrier := fun z hz ↦ by
    obtain ⟨hzm, hzf⟩ := mem_cantorRealsIn.mp ((baseTowerLift s c).X_sub_cantor hz)
    exact mem_cantorRealsIn.mpr ⟨hMW₀ hzm, hzf⟩
  have hCm_F : C ∈ (s.middle.extend P₀ hF₀).carrier := hCE₀.symm ▸ hCm
  have hEv_F : HasEval (s.middle.extend P₀ hF₀).carrier c.X (zfNat k) C B :=
    (show ∀ {V₁ V₂ : Set ZFSet.{u}} [TransitiveModel V₁] [TransitiveModel V₂],
      V₁ = V₂ → HasEval V₁ c.X (zfNat k) C B → HasEval V₂ c.X (zfNat k) C B from
        by rintro _ _ _ _ rfl h; exact h) hCE₀.symm hEv
  obtain ⟨Bc, _, hEc, _⟩ := hasEval_lift_to_cantor hX₀ hXsub₀ hCm_F hEv_F
  obtain ⟨E₀, hE₀m, α, hαa1, rk, hrkm, hce, hdom0, _⟩ := hasEval_countable_rank hEc
  have ha1_eq := CaptureFinal.ccc_preserves_aleph1 P₀ (S.cccs 0) hF₀
  have hα_M : α ∈ aleph1In s.middle.carrier := ha1_eq ▸ hαa1
  have hα_m : α ∈ (s.middle.extend P₀ hF₀).carrier :=
    hMW₀ (TransitiveModel.trans aleph1In_mem hα_M)
  obtain ⟨C_nice, hCnm, rk_nice, hrknm, p₀, hp₀F, hEC, hRN⟩ :=
    isCodeRankNice_of_eval hF₀ hEc.1 hEc.2.1 hce hdom0 hα_M hCm_F hrkm
  have hcast_RN : IsCodeRankNice P₀ (0 + k) C_nice rk_nice p₀ := by
    simpa only [Nat.zero_add] using hRN
  have hcast_Csub : C_nice ⊆ ZFSet.prod (codeBase (zfNat (0 + k))) P₀.P := by
    simpa only [Nat.zero_add] using hRN.2.1
  have hcast_C : C ⊆ codeBase (zfNat (0 + k)) := by
    simpa only [Nat.zero_add] using hEc.1
  have hcast_ce : IsCodeEval (s.middle.extend P₀ hF₀).carrier
      (cantorRealsIn (s.middle.extend P₀ hF₀).carrier) (zfNat (0 + k)) C E₀ α rk := by
    simpa only [Nat.zero_add] using hce
  obtain ⟨Hpos, hHpos_m, Hneg, hHneg_m, hDec, hsound⟩ :=
    buildCodeDec_of_isCodeRankNice (S.emb 0 k) hCnm hrknm hcast_RN
  have hval_name : val F₀ (nameOfNice P₀.one (codeBase (zfNat (0 + k))) P₀.P C_nice) = C := by
    rw [val_nameOfNice hF₀ hcast_Csub]; simpa only [Nat.zero_add] using hEC
  refine ⟨C_nice, hCnm, rk_nice, hrknm, p₀, hp₀F, Hpos, hHpos_m, Hneg, hHneg_m,
    E₀, α, rk, hcast_Csub, isName_nameOfNice P₀.one_mem_P, hval_name, hDec,
    hcast_ce, hE₀m, hα_m, hrkm, hdom0, hcast_C, fun F₁ hF₁ hpre ↦ ?_⟩
  have hsub01 : (s.middle.extend P₀ hF₀).carrier ⊆
      (s.middle.extend (S.iters (0 + k)).poset hF₁).carrier := by
    have hπ := hasProjection_roProj (S.emb 0 k)
    obtain ⟨hG₁, hCE₁⟩ := ro_generic_of hF₁
    have hproj : projImage (roPoset P₀) (roProjGraph (S.emb 0 k))
        (roFilter (S.iters (0 + k)).poset F₁) = G₀ := by
      rw [roProjImage_eq_roFilter_preimage (S.emb 0 k) hG₁,
        roPreFilter_roFilter_eq hF₁, hpre]
      exact (roPreFilter_generic hG₀).2.1
    obtain ⟨hK, hCEk⟩ := quotient_generic_of_proj hπ hG₁
    have hsub := subset_genericExtension
      (quotientPoset (roPoset P₀) (roPoset (S.iters (0 + k)).poset)
        (roProjGraph (S.emb 0 k)) hπ (projImage_generic hπ hG₁)) hK.one_mem
    have hEq : (s.middle.extend (roPoset P₀) hG₀).carrier =
        (s.middle.extend (roPoset P₀) (projImage_generic hπ hG₁)).carrier := by
      have aux : ∀ {H' : Set ZFSet.{u}}, H' = G₀ →
          ∀ (h1g : IsGeneric (roPoset P₀) H') (h2g : IsGeneric (roPoset P₀) G₀),
          (s.middle.extend (roPoset P₀) h2g).carrier =
            (s.middle.extend (roPoset P₀) h1g).carrier := by
        rintro _ rfl _ _; rfl
      exact aux hproj (projImage_generic hπ hG₁) hG₀
    intro z hz; exact hCE₁ ▸ hCEk ▸ hsub (hEq ▸ (hCE₀ ▸ hz))
  obtain ⟨E₁, hE₁m, hce₁, hdom₁⟩ :=
    isCodeEval_cantor_lift hsub01 hEc.2.1 hCm_F hE₀m hα_m hrkm hcast_ce
  have hce1_nice : IsCodeEval (s.middle.extend (S.iters (0 + k)).poset hF₁).carrier
      (cantorRealsIn (s.middle.extend (S.iters (0 + k)).poset hF₁).carrier) (zfNat (0 + k))
      (evalNicePair F₀ (codeBase (zfNat (0 + k))) C_nice) E₁ α rk := by
    rwa [show evalNicePair F₀ (codeBase (zfNat (0 + k))) C_nice = C from by
      simpa only [Nat.zero_add] using hEC]
  have habs := hsound F₀ hF₀ F₁ hF₁ hpre hp₀F E₁ α rk hce1_nice (hdom₁.symm ▸ hdom0)
  have hEv1 : HasEval (s.middle.extend (S.iters (0 + k)).poset hF₁).carrier
      (cantorRealsIn (s.middle.extend (S.iters (0 + k)).poset hF₁).carrier) (zfNat k)
      C (apply E₁ ∅) :=
    ⟨hEc.1, hEc.2.1, E₁, hE₁m, α, hsub01 hα_m, rk, hsub01 hrkm,
      by simpa only [Nat.zero_add] using hce₁, hdom₁.symm ▸ hdom0, rfl⟩
  have hz_eq := val_iterZName_eq_roPre S k hF₁
  have hz_mem : val (roFilter (S.iters (0 + k)).poset F₁) (iterZName S (0 + k)) ∈
      tuples (s.middle.extend (S.iters (0 + k)).poset hF₁).carrier
        (cantorRealsIn (s.middle.extend (S.iters (0 + k)).poset hF₁).carrier) (zfNat (0 + k)) := by
    have hCE₁ := (ro_generic_of hF₁).2
    have hmem₀ := iterZName_mem_tuples S (0 + k) (ro_generic_of hF₁).1
    exact (show ∀ {V₁ V₂ : Set ZFSet.{u}} [TransitiveModel V₁] [TransitiveModel V₂],
      V₁ = V₂ → ∀ z, z ∈ tuples V₁ (cantorRealsIn V₁) (zfNat (0 + k)) →
        z ∈ tuples V₂ (cantorRealsIn V₂) (zfNat (0 + k)) from
      by rintro _ _ _ _ rfl _ h; exact h) hCE₁ _ hmem₀
  have hdrop : dropFirst 0 k (val (roFilter (S.iters (0 + k)).poset F₁) (iterZName S (0 + k))) =
      val (roFilter (S.iters (0 + k)).poset F₁) (iterZName S (0 + k)) := by
    have hzf := (mem_tuples cantorRealsIn_mem (zfNat_mem_omega (0 + k))).mp hz_mem
    have hdf : ZFSet.IsFunc (zfNat k)
        (cantorRealsIn (s.middle.extend (S.iters (0 + k)).poset hF₁).carrier)
        (dropFirst 0 k (val (roFilter (S.iters (0 + k)).poset F₁) (iterZName S (0 + k)))) :=
      ⟨fun w hw ↦ by
        obtain ⟨j, rfl⟩ := mem_zfFinSeq_iff.mp hw
        exact ZFSet.pair_mem_prod.mpr ⟨index_mem j,
          apply_mem_codomain hzf (index_mem (⟨0 + j.val, by omega⟩ : Fin (0 + k)))⟩,
       fun a ha ↦ by
        obtain ⟨j, rfl⟩ := index_cases ha
        refine ⟨_, mem_zfFinSeq_iff.mpr ⟨j, rfl⟩, fun w hw ↦ ?_⟩
        obtain ⟨j', he⟩ := mem_zfFinSeq_iff.mp hw
        obtain ⟨hje, rfl⟩ := ZFSet.pair_inj.mp he
        rw [Fin.ext (zfNat_injective hje.symm)]⟩
    refine func_ext hdf (by simpa only [Nat.zero_add] using hzf) fun i hi ↦ ?_
    obtain ⟨j, rfl⟩ := index_cases hi
    simpa only [Nat.zero_add] using apply_dropFirst
        (p := val (roFilter (S.iters (0 + k)).poset F₁) (iterZName S (0 + k)))
        (l := 0) (n := k) (i := j)
  rw [hdrop, evalCodeOn_iff_of_hasEval hEv1, ← hz_eq]
  exact habs.1

private theorem codeBase_mem_H_l {M : Set ZFSet.{u}} [TransitiveModel M]
    {θ₀ : ZFSet.{u}} (hθM : θ₀ ∈ M) (hθReg : IsRegularCardinalIn M θ₀)
    (hωθ : ZFSet.omega.{u} ∈ θ₀) (m : ℕ) :
    codeBase (zfNat m) ∈ heredCardLtIn M θ₀ := by
  have hH := heredCardLtIn_isTransitive hθM hθReg.1
  have hωH := omega_mem_heredCardLtIn hθM hθReg.1 hωθ
  have hfsH := finSeqs_mem_heredCardLtIn hθM hθReg hωθ hωH
  have h01H := insert_mem_heredCardLtIn hθM hθReg hωθ
    (hH _ hωH (zfNat_mem_omega 0))
    (insert_mem_heredCardLtIn hθM hθReg hωθ (hH _ hωH (zfNat_mem_omega 1))
      (empty_mem_heredCardLtIn hθM hθReg.1 hωθ))
  have hprodH := prod_mem_heredCardLtIn hθM hθReg hωθ hωH
    (prod_mem_heredCardLtIn hθM hθReg hωθ (hH _ hωH (zfNat_mem_omega m))
      (prod_mem_heredCardLtIn hθM hθReg hωθ hωH hωH))
  have hsub_m : ZFSet.sep (fun w ↦ ∃ i ∈ zfNat m, ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
      w = ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b)))
      (ZFSet.prod ZFSet.omega.{u}
        (ZFSet.prod (zfNat m) (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}))) ∈ M := by
    have _ : zfNat.{u} 2 ∈ M := TransitiveModel.trans omega_mem (zfNat_mem_omega 2)
    have _ : zfNat.{u} m ∈ M := TransitiveModel.trans omega_mem (zfNat_mem_omega m)
    exact sep_mem_of_definable (by zfdef)
      (prod_mem omega_mem (prod_mem (TransitiveModel.trans omega_mem (zfNat_mem_omega m))
        (prod_mem omega_mem omega_mem)))
  exact prod_mem_heredCardLtIn hθM hθReg hωθ hfsH
    (union_mem_heredCardLtIn hθM hθReg hωθ h01H
      (subset_mem_heredCardLtIn_of_mem hθM hθReg.1 hsub_m hprodH ZFSet.sep_subset))

set_option linter.longDeclaration false in
/-- `TowerRO.code_nonpos_false` at `n = 0, k : ℕ`, with ALL `CodeDecRel`,
`hsep_*`, and `hfull_iff` hypotheses discharged unconditionally via
`isCodeRankNice_of_eval` and `buildCodeDec_of_isCodeRankNice`. -/
theorem code_nonpos_false_zero_done (S : RemapStageData s c P_tag δ)
    {params : ZFSet.{u}}
    (hgm_of : ∀ (extra : ZFSet.{u}), extra ∈ s.middle.carrier →
      extra ⊆ heredCardLtIn s.middle.carrier θ → IsCountableIn s.middle.carrier extra →
      ∃ gm : GoodCutModel s θ, ModelParams S params gm ∧
        (∀ n k, (S.emb n k).fn ∈ gm.middleSubmodel) ∧
        extra ⊆ gm.middleSubmodel)
    (hind_ext : HasIndExt S params θ)
    (hP_H : ∀ n, (S.iters n).poset.P ∈ heredCardLtIn s.middle.carrier θ)
    (h1θ : aleph1In s.middle.carrier ∈ θ)
    (hθM : θ ∈ s.middle.carrier) (hθReg : IsRegularCardinalIn s.middle.carrier θ)
    (k : ℕ) {G₀ : Set ZFSet.{u}} (hG₀ : IsGeneric (roPoset (S.iters 0).poset) G₀)
    {C B : ZFSet.{u}}
    (hCm : C ∈ (s.middle.extend (roPoset (S.iters 0).poset) hG₀).carrier)
    (hEv : HasEval (s.middle.extend (roPoset (S.iters 0).poset) hG₀).carrier
      c.X (zfNat k) C B)
    (hnp : ¬ Positive (s.middle.extend (roPoset (S.iters 0).poset) hG₀).carrier
      c.X (zfNat k) B)
    {G₁ : Set ZFSet.{u}} (hG₁ : IsGeneric (roPoset (S.iters (0 + k)).poset) G₁)
    (hproj : projImage (roPoset (S.iters 0).poset) (roProjGraph (S.emb 0 k)) G₁ = G₀) :
    ¬ evalCodeOn (s.middle.extend (roPoset (S.iters (0 + k)).poset) hG₁).carrier k C
      (dropFirst 0 k (val G₁ (iterZName S (0 + k)))) := by
  let P₀ := (S.iters 0).poset
  let Pₖ := (S.iters (0 + k)).poset
  let F₀ := roPreFilter P₀ G₀
  have hF₀ := (roPreFilter_generic hG₀).1
  have hωθ := omega_mem_of_aleph1_mem hθReg h1θ
  have hH := heredCardLtIn_isTransitive hθM hθReg.1
  obtain ⟨C_nice, hCnm, rk_nice, hrknm, p₀, hp₀F, Hpos, hHpos_m, Hneg, hHneg_m,
    E₀, α, rk, hC_rsub, hCname_is, hval_C, hDec, hce, hE₀m, hαm, hrkm, hdom0,
    hC_sub, hfull_iff⟩ := build_codeDec_bundle_zero S hG₀ hCm hEv
  let C_name := nameOfNice P₀.one (codeBase (zfNat (0 + k))) P₀.P C_nice
  have h1m : P₀.one ∈ s.middle.carrier := TransitiveModel.trans P₀.P_mem P₀.one_mem_P
  have hcb_m : codeBase (zfNat (0 + k)) ∈ s.middle.carrier :=
    codeBase_mem (TransitiveModel.trans omega_mem (zfNat_mem_omega (0 + k)))
  have hcb_H : codeBase (zfNat (0 + k)) ∈ heredCardLtIn s.middle.carrier θ :=
    codeBase_mem_H_l hθM hθReg hωθ (0 + k)
  have hfs_H : finSeqs ZFSet.omega.{u} ∈ heredCardLtIn s.middle.carrier θ :=
    finSeqs_mem_heredCardLtIn hθM hθReg hωθ (omega_mem_heredCardLtIn hθM hθReg.1 hωθ)
  have hCnice_H : C_nice ∈ heredCardLtIn s.middle.carrier θ :=
    subset_mem_heredCardLtIn_of_mem hθM hθReg.1 hCnm
      (prod_mem_heredCardLtIn hθM hθReg hωθ hcb_H (hP_H 0)) hC_rsub
  have hp₀_H : p₀ ∈ heredCardLtIn s.middle.carrier θ :=
    hH _ (hP_H 0) (hF₀.subset hp₀F)
  have hHpos_H : Hpos ∈ heredCardLtIn s.middle.carrier θ :=
    subset_mem_heredCardLtIn_of_mem hθM hθReg.1 hHpos_m
      (prod_mem_heredCardLtIn hθM hθReg hωθ hfs_H (hP_H (0 + k))) hDec.pos_sub
  have hHneg_H : Hneg ∈ heredCardLtIn s.middle.carrier θ :=
    subset_mem_heredCardLtIn_of_mem hθM hθReg.1 hHneg_m
      (prod_mem_heredCardLtIn hθM hθReg hωθ hfs_H (hP_H (0 + k))) hDec.neg_sub
  have hCname_m : C_name ∈ s.middle.carrier := nameOfNice_mem h1m hcb_m P₀.P_mem hCnm
  let extra : ZFSet.{u} := {C_nice, p₀, Hpos, Hneg}
  have hex_m : extra ∈ s.middle.carrier :=
    insert_mem hCnm (insert_mem (TransitiveModel.trans P₀.P_mem (hF₀.subset hp₀F))
      (upair_mem hHpos_m hHneg_m))
  have hex_H : extra ⊆ heredCardLtIn s.middle.carrier θ := fun z hz ↦ by
    rcases ZFSet.mem_insert_iff.mp hz with rfl | hz
    · exact hCnice_H
    · rcases ZFSet.mem_insert_iff.mp hz with rfl | hz
      · exact hp₀_H
      · rcases ZFSet.mem_insert_iff.mp hz with rfl | hz
        · exact hHpos_H
        · rw [ZFSet.mem_singleton.mp hz]; exact hHneg_H
  have hex_c : IsCountableIn s.middle.carrier extra := by
    have h1 := isCountableIn_singleton hHneg_m
    have h2 := isCountableIn_insert hHpos_m (singleton_mem hHneg_m) h1
    have h3 := isCountableIn_insert (TransitiveModel.trans P₀.P_mem (hF₀.subset hp₀F))
      (upair_mem hHpos_m hHneg_m) h2
    exact isCountableIn_insert hCnm
      (insert_mem (TransitiveModel.trans P₀.P_mem (hF₀.subset hp₀F)) (upair_mem hHpos_m hHneg_m)) h3
  obtain ⟨gm, mp, hEmbN, hexN⟩ := hgm_of extra hex_m hex_H hex_c
  let N := gm.middleSubmodel
  have hEl := mp.elem.2.2
  have h0N : (∅ : ZFSet.{u}) ∈ N := empty_mem_N' mp
  have hωN : ZFSet.omega.{u} ∈ N := elemSubmodel_omega_mem hθM hθReg hωθ hEl ⟨∅, h0N⟩
  have h1_0N : P₀.one ∈ N := iter_one_mem_elem mp 0
  have hcbN : codeBase (zfNat (0 + k)) ∈ N := codeBase_mem_N hθM hθReg hωθ hEl hωN (0 + k)
  have hCniceN : C_nice ∈ N := hexN (ZFSet.mem_insert _ _)
  have hp₀N : p₀ ∈ N := hexN (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert _ _))
  have hHposN : Hpos ∈ N :=
    hexN (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert _ _)))
  have hHnegN : Hneg ∈ N :=
    hexN (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _
      (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl))))
  have hCN : C_name ∈ N := nameOfNice_mem_N hθM hθReg hωθ hEl h1_0N hcbN (mp.iterP_mem 0) hCniceN
  have hniceN : niceOfCodeName P₀ (0 + k) C_name ∈ N :=
    niceOfCodeName_mem_N hθM hθReg hωθ hEl (mp.iterP_mem 0) (mp.iterLe_mem 0) h1_0N hcbN hCN
  have hDec_nice := codeDecRel_of_nameOfNice S hCnm hC_rsub hDec
  have hmem_tag_N : ∀ u ∈ C, u ∈ N := fun u hu ↦
    elemSubmodel_countable_subset hθM hθReg hωθ hEl hcbN
      (codeBase_countable (zfNat_mem_omega (0 + k))) (hC_sub hu)
  obtain ⟨V₀, _, _, _, _, hExt_at⟩ := hind_ext gm mp F₀ hF₀
  exact code_nonpos_false_zero_of_codeDec S mp h0N hG₀ hExt_at hCm hEv hnp hG₁ hproj
    hCN hCname_is hval_C hp₀F hp₀N (hEmbN 0 k) hDec_nice hHposN hHnegN
    hce hE₀m hαm hrkm hdom0 hC_sub hmem_tag_N
    (elem_sep_D₀_mem_N hθM hθReg hωθ hEl h0N (mp.iterP_mem 0) (mp.iterLe_mem 0) hp₀N hniceN)
    (elem_sep_hit_mem_N hθM hθReg hωθ hEl h0N (mp.iterP_mem (0 + k)) (mp.iterLe_mem (0 + k))
      hHposN hHnegN)
    (elem_sep_wit_mem_N hθM hθReg hωθ hEl h0N (mp.iterP_mem (0 + k)) (mp.iterLe_mem (0 + k))
      hHposN)
    hfull_iff

set_option linter.longDeclaration false in
/-- `TowerRO.code_pos_mem_quotient` at `n = 0, k : ℕ`, with ALL `CodeDecRel`,
`hsep_*`, and `hfull_iff` hypotheses discharged unconditionally via
`isCodeRankNice_of_eval` and `buildCodeDec_of_isCodeRankNice`. -/
theorem code_pos_mem_quotient_zero_done (S : RemapStageData s c P_tag δ)
    {params : ZFSet.{u}}
    (hgm_of : ∀ (extra : ZFSet.{u}), extra ∈ s.middle.carrier →
      extra ⊆ heredCardLtIn s.middle.carrier θ → IsCountableIn s.middle.carrier extra →
      ∃ gm : GoodCutModel s θ, ModelParams S params gm ∧
        (∀ n k, (S.emb n k).fn ∈ gm.middleSubmodel) ∧
        extra ⊆ gm.middleSubmodel)
    (hind_ext : HasIndExt S params θ)
    (hP_H : ∀ n, (S.iters n).poset.P ∈ heredCardLtIn s.middle.carrier θ)
    (h1θ : aleph1In s.middle.carrier ∈ θ)
    (hθM : θ ∈ s.middle.carrier) (hθReg : IsRegularCardinalIn s.middle.carrier θ)
    (k : ℕ) {G₀ : Set ZFSet.{u}} (hG₀ : IsGeneric (roPoset (S.iters 0).poset) G₀)
    {C B : ZFSet.{u}}
    (hCm : C ∈ (s.middle.extend (roPoset (S.iters 0).poset) hG₀).carrier)
    (hEv : HasEval (s.middle.extend (roPoset (S.iters 0).poset) hG₀).carrier
      c.X (zfNat k) C B)
    (hpos : Positive (s.middle.extend (roPoset (S.iters 0).poset) hG₀).carrier
      c.X (zfNat k) B) :
    ∃ r ∈ quotientCarrier (roPoset (S.iters 0).poset) (roPoset (S.iters (0 + k)).poset)
        (roProjGraph (S.emb 0 k)) G₀,
      ∀ (G₁ : Set ZFSet.{u}) (hG₁ : IsGeneric (roPoset (S.iters (0 + k)).poset) G₁),
        r ∈ G₁ →
        projImage (roPoset (S.iters 0).poset) (roProjGraph (S.emb 0 k)) G₁ = G₀ →
        evalCodeOn (s.middle.extend (roPoset (S.iters (0 + k)).poset) hG₁).carrier k C
          (dropFirst 0 k (val G₁ (iterZName S (0 + k)))) := by
  let P₀ := (S.iters 0).poset
  let F₀ := roPreFilter P₀ G₀
  have hF₀ := (roPreFilter_generic hG₀).1
  have hωθ := omega_mem_of_aleph1_mem hθReg h1θ
  have hH := heredCardLtIn_isTransitive hθM hθReg.1
  obtain ⟨C_nice, hCnm, rk_nice, hrknm, p₀, hp₀F, Hpos, hHpos_m, Hneg, hHneg_m,
    E₀, α, rk, hC_rsub, hCname_is, hval_C, hDec, hce, hE₀m, hαm, hrkm, hdom0,
    hC_sub, hfull_iff⟩ := build_codeDec_bundle_zero S hG₀ hCm hEv
  let C_name := nameOfNice P₀.one (codeBase (zfNat (0 + k))) P₀.P C_nice
  have hcb_H : codeBase (zfNat (0 + k)) ∈ heredCardLtIn s.middle.carrier θ :=
    codeBase_mem_H_l hθM hθReg hωθ (0 + k)
  have hfs_H : finSeqs ZFSet.omega.{u} ∈ heredCardLtIn s.middle.carrier θ :=
    finSeqs_mem_heredCardLtIn hθM hθReg hωθ (omega_mem_heredCardLtIn hθM hθReg.1 hωθ)
  have hCnice_H : C_nice ∈ heredCardLtIn s.middle.carrier θ :=
    subset_mem_heredCardLtIn_of_mem hθM hθReg.1 hCnm
      (prod_mem_heredCardLtIn hθM hθReg hωθ hcb_H (hP_H 0)) hC_rsub
  have hp₀_H : p₀ ∈ heredCardLtIn s.middle.carrier θ := hH _ (hP_H 0) (hF₀.subset hp₀F)
  have hHpos_H : Hpos ∈ heredCardLtIn s.middle.carrier θ :=
    subset_mem_heredCardLtIn_of_mem hθM hθReg.1 hHpos_m
      (prod_mem_heredCardLtIn hθM hθReg hωθ hfs_H (hP_H (0 + k))) hDec.pos_sub
  have hHneg_H : Hneg ∈ heredCardLtIn s.middle.carrier θ :=
    subset_mem_heredCardLtIn_of_mem hθM hθReg.1 hHneg_m
      (prod_mem_heredCardLtIn hθM hθReg hωθ hfs_H (hP_H (0 + k))) hDec.neg_sub
  let extra : ZFSet.{u} := {C_nice, p₀, Hpos, Hneg}
  have hex_m : extra ∈ s.middle.carrier :=
    insert_mem hCnm (insert_mem (TransitiveModel.trans P₀.P_mem (hF₀.subset hp₀F))
      (upair_mem hHpos_m hHneg_m))
  have hex_H : extra ⊆ heredCardLtIn s.middle.carrier θ := fun z hz ↦ by
    rcases ZFSet.mem_insert_iff.mp hz with rfl | hz
    · exact hCnice_H
    · rcases ZFSet.mem_insert_iff.mp hz with rfl | hz
      · exact hp₀_H
      · rcases ZFSet.mem_insert_iff.mp hz with rfl | hz
        · exact hHpos_H
        · rw [ZFSet.mem_singleton.mp hz]; exact hHneg_H
  have hex_c : IsCountableIn s.middle.carrier extra := by
    have h1 := isCountableIn_singleton hHneg_m
    have h2 := isCountableIn_insert hHpos_m (singleton_mem hHneg_m) h1
    have h3 := isCountableIn_insert (TransitiveModel.trans P₀.P_mem (hF₀.subset hp₀F))
      (upair_mem hHpos_m hHneg_m) h2
    exact isCountableIn_insert hCnm
      (insert_mem (TransitiveModel.trans P₀.P_mem (hF₀.subset hp₀F)) (upair_mem hHpos_m hHneg_m)) h3
  obtain ⟨gm, mp, hEmbN, hexN⟩ := hgm_of extra hex_m hex_H hex_c
  let N := gm.middleSubmodel
  have hEl := mp.elem.2.2
  have h0N : (∅ : ZFSet.{u}) ∈ N := empty_mem_N' mp
  have hωN : ZFSet.omega.{u} ∈ N := elemSubmodel_omega_mem hθM hθReg hωθ hEl ⟨∅, h0N⟩
  have h1_0N : P₀.one ∈ N := iter_one_mem_elem mp 0
  have hcbN : codeBase (zfNat (0 + k)) ∈ N := codeBase_mem_N hθM hθReg hωθ hEl hωN (0 + k)
  have hCniceN : C_nice ∈ N := hexN (ZFSet.mem_insert _ _)
  have hp₀N : p₀ ∈ N := hexN (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert _ _))
  have hHposN : Hpos ∈ N :=
    hexN (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert _ _)))
  have hHnegN : Hneg ∈ N :=
    hexN (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _
      (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl))))
  have hCN : C_name ∈ N := nameOfNice_mem_N hθM hθReg hωθ hEl h1_0N hcbN (mp.iterP_mem 0) hCniceN
  have hniceN : niceOfCodeName P₀ (0 + k) C_name ∈ N :=
    niceOfCodeName_mem_N hθM hθReg hωθ hEl (mp.iterP_mem 0) (mp.iterLe_mem 0) h1_0N hcbN hCN
  have hDec_nice := codeDecRel_of_nameOfNice S hCnm hC_rsub hDec
  have hmem_tag_N : ∀ u ∈ C, u ∈ N := fun u hu ↦
    elemSubmodel_countable_subset hθM hθReg hωθ hEl hcbN
      (codeBase_countable (zfNat_mem_omega (0 + k))) (hC_sub hu)
  obtain ⟨V₀, hV₀m, hV₀X, hV₀c, hInd_at, _⟩ := hind_ext gm mp F₀ hF₀
  exact code_pos_mem_quotient_zero_of_codeDec S mp h0N hG₀ hV₀m hV₀X hV₀c hInd_at hEv hpos
    hCN hCname_is hval_C hp₀F hp₀N (hEmbN 0 k) hDec_nice hHposN hHnegN
    hce hE₀m hαm hrkm hdom0 hC_sub hmem_tag_N
    (elem_sep_D₀_mem_N hθM hθReg hωθ hEl h0N (mp.iterP_mem 0) (mp.iterLe_mem 0) hp₀N hniceN)
    (elem_sep_hit_mem_N hθM hθReg hωθ hEl h0N (mp.iterP_mem (0 + k)) (mp.iterLe_mem (0 + k))
      hHposN hHnegN)
    (elem_sep_wit_mem_N hθM hθReg hωθ hEl h0N (mp.iterP_mem (0 + k)) (mp.iterLe_mem (0 + k))
      hHposN)
    hfull_iff

end TopologyByExample.Forcing.CaptureWideModels
