/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.IndExtBorelCodeRead

/-!
# Borel evaluation code recursion and cone-condition reading into `N₀`

Finishes the construction of deterministic Cantor codes `C_p ∈ N₀` (and their
`P₀`-names `σ_p ∈ N`) reading any Case 2 Borel-cone condition
`p = (a_p, u_p) ∈ (S'.iters m).poset.P ∩ N` with `δ ∈ dom u_p`:

1. `hasEval_negStepCode`, `hasEval_unStepCode`, `hasEval_borelRecStepCode`.
2. `exists_unique_borelRecTable` (transfinite recursion on ordinal `α` in `W₀`).
3. `borelRecTable_sound` (transfinite induction on `γ ∈ α`).
4. `readMemEntry`, `readMemTable`, `readMemEntry_sub`, `hasEval_readMemEntry`.

(The `H_θ` membership lemmas and `exists_cone_cond_code_in_N0` follow in
`IndExtBorelConeCode.lean`.)

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CaptureVertices CaptureTraces CaptureStart CapturePatterns
open CaptureWide CaptureIteration CaptureIteration.Plan CaptureTheta CaptureFan
open CaptureBorelStep TagPartition
open Tools (HThetaFormula HThetaTerm elem_witness_of_HTheta)

/-! ### 1. Definability and `HasEval` of `negStepCode`, `unStepCode`, `borelRecStepCode` -/

/-- Helper: `pairInterCode W n C₁ C₂ = pairInterCode W' n C₁ C₂` when `W ⊆ W'`. -/
theorem pairInterCode_eq_of_sub {W W' : Set ZFSet.{u}} [TransitiveModel W] [TransitiveModel W']
    (hWW' : W ⊆ W') {n : ℕ} {C₁ C₂ : ZFSet.{u}}
    (hC₁ : C₁ ∈ W) (hC₂ : C₂ ∈ W)
    (hC₁s : C₁ ⊆ codeBase (zfNat n)) (hC₂s : C₂ ⊆ codeBase (zfNat n)) :
    pairInterCode W n C₁ C₂ = pairInterCode W' n C₁ C₂ := by
  have hcbm : codeBase.{u} (zfNat n) ∈ W :=
    codeBase_mem (TransitiveModel.trans (M := W) omega_mem (zfNat_mem_omega n))
  unfold pairInterCode pairUnionCode
  have hps : ZFSet.pairSep (fun k' C' ↦
        (k' = zfNat 0 ∧ C' = negCode C₁) ∨ (k' ≠ zfNat 0 ∧ C' = negCode C₂))
      ZFSet.omega.{u} (powersetIn W (codeBase (zfNat n))) =
    ZFSet.pairSep (fun k' C' ↦
        (k' = zfNat 0 ∧ C' = negCode C₁) ∨ (k' ≠ zfNat 0 ∧ C' = negCode C₂))
      ZFSet.omega.{u} (powersetIn W' (codeBase (zfNat n))) := by
    ext w; rw [ZFSet.mem_pairSep, ZFSet.mem_pairSep]
    refine exists_congr fun k' ↦ and_congr_right fun _ ↦ exists_congr fun C' ↦ ?_
    constructor
    · rintro ⟨hCp, hw, he⟩; exact ⟨(mem_powersetIn (hWW' hcbm)).mpr
        ⟨hWW' ((mem_powersetIn hcbm).mp hCp).1, ((mem_powersetIn hcbm).mp hCp).2⟩, hw, he⟩
    · rintro ⟨_, hw, he⟩; refine ⟨(mem_powersetIn hcbm).mpr ⟨?_, ?_⟩, hw, he⟩
      · rcases he with ⟨_, rfl⟩ | ⟨_, rfl⟩ <;> [exact negCode_mem hC₁; exact negCode_mem hC₂]
      · rcases he with ⟨_, rfl⟩ | ⟨_, rfl⟩ <;> [exact negCode_sub hC₁s; exact negCode_sub hC₂s]
  rw [hps]

/-- Helper: `pairUnionCode W n C₁ C₂ = pairUnionCode W' n C₁ C₂` when `W ⊆ W'`. -/
theorem pairUnionCode_eq_of_sub {W W' : Set ZFSet.{u}} [TransitiveModel W] [TransitiveModel W']
    (hWW' : W ⊆ W') {n : ℕ} {C₁ C₂ : ZFSet.{u}}
    (hC₁ : C₁ ∈ W) (hC₂ : C₂ ∈ W) (hC₁s : C₁ ⊆ codeBase (zfNat n))
    (hC₂s : C₂ ⊆ codeBase (zfNat n)) :
    pairUnionCode W n C₁ C₂ = pairUnionCode W' n C₁ C₂ := by
  have hcbm : codeBase.{u} (zfNat n) ∈ W :=
    codeBase_mem (TransitiveModel.trans (M := W) omega_mem (zfNat_mem_omega n))
  unfold pairUnionCode
  have hps : ZFSet.pairSep (fun k' C' ↦ (k' = zfNat 0 ∧ C' = C₁) ∨ (k' ≠ zfNat 0 ∧ C' = C₂))
      ZFSet.omega.{u} (powersetIn W (codeBase (zfNat n))) =
    ZFSet.pairSep (fun k' C' ↦ (k' = zfNat 0 ∧ C' = C₁) ∨ (k' ≠ zfNat 0 ∧ C' = C₂))
      ZFSet.omega.{u} (powersetIn W' (codeBase (zfNat n))) := by
    ext w; rw [ZFSet.mem_pairSep, ZFSet.mem_pairSep]
    refine exists_congr fun k' ↦ and_congr_right fun _ ↦ exists_congr fun C' ↦ ?_
    constructor
    · rintro ⟨hCp, hw, he⟩; exact ⟨(mem_powersetIn (hWW' hcbm)).mpr
        ⟨hWW' ((mem_powersetIn hcbm).mp hCp).1, ((mem_powersetIn hcbm).mp hCp).2⟩, hw, he⟩
    · rintro ⟨_, hw, he⟩; refine ⟨(mem_powersetIn hcbm).mpr ⟨?_, ?_⟩, hw, he⟩
      · rcases he with ⟨_, rfl⟩ | ⟨_, rfl⟩ <;> assumption
      · rcases he with ⟨_, rfl⟩ | ⟨_, rfl⟩ <;> assumption
  rw [hps]

/-- Helper: `emptyCode W n = emptyCode W' n` when `W ⊆ W'` and `0 < n`. -/
theorem emptyCode_eq_of_sub {W W' : Set ZFSet.{u}} [TransitiveModel W] [TransitiveModel W']
    (hWW' : W ⊆ W') {n : ℕ} (hn : 0 < n) :
    emptyCode W n = emptyCode W' n :=
  pairInterCode_eq_of_sub hWW' (cylCode_mem 0 0 0) (cylCode_mem 0 0 1)
    (cylCode_sub hn) (cylCode_sub hn)

/-- Helper: `HasEval` and `evalCodeOn` for `negStepCode`. -/
theorem hasEval_negStepCode {W : Set ZFSet.{u}} [TransitiveModel W] {l m : ℕ}
    (hlm : 0 < l + m) {e_α R_C R_rk F γ s : ZFSet.{u}}
    (he_m : e_α ∈ W) (_hRC_m : R_C ∈ W) (hRrk_m : R_rk ∈ W) (hF_m : F ∈ W)
    (hγ_m : γ ∈ W) (hs_m : s ∈ W)
    (hRC_0 : apply R_C (ZFSet.pair s (zfNat 0)) ∈ W ∧
      ∃ A ∈ W, HasEval W (cantorRealsIn W) (zfNat (l + m)) (apply R_C (ZFSet.pair s (zfNat 0))) A)
    (hRrk_ev : ∀ k ∈ ZFSet.omega.{u}, apply e_α k ∈ γ →
      apply R_rk (ZFSet.pair (snocSeq s (zfNat 0)) (apply e_α k)) ∈ W ∧
      ∃ A ∈ W, HasEval W (cantorRealsIn W) (zfNat (l + m))
        (apply R_rk (ZFSet.pair (snocSeq s (zfNat 0)) (apply e_α k))) A)
    (hF_ev : ∀ k ∈ ZFSet.omega.{u}, apply e_α k ∈ γ →
      apply F (ZFSet.pair (apply e_α k) (snocSeq s (zfNat 0))) ∈ W ∧
      ∃ A ∈ W, HasEval W (cantorRealsIn W) (zfNat (l + m))
        (apply F (ZFSet.pair (apply e_α k) (snocSeq s (zfNat 0)))) A) :
    negStepCode W l m e_α R_C R_rk F γ s ∈ W ∧
    (∃ A ∈ W, HasEval W (cantorRealsIn W) (zfNat (l + m))
      (negStepCode W l m e_α R_C R_rk F γ s) A) ∧
    ∀ (W' : Set ZFSet.{u}) [TransitiveModel W'], W ⊆ W' →
      ∀ z ∈ tuples W' (cantorRealsIn W') (zfNat (l + m)),
        evalCodeOn W' (l + m) (negStepCode W l m e_α R_C R_rk F γ s) z ↔
          evalCodeOn W' (l + m) (apply R_C (ZFSet.pair s (zfNat 0))) z ∧
          ∃ k ∈ ZFSet.omega.{u}, apply e_α k ∈ γ ∧
            evalCodeOn W' (l + m)
              (apply R_rk (ZFSet.pair (snocSeq s (zfNat 0)) (apply e_α k))) z ∧
            ¬ evalCodeOn W' (l + m)
              (apply F (ZFSet.pair (apply e_α k) (snocSeq s (zfNat 0)))) z := by
  let n := l + m
  let s0 := snocSeq s (zfNat 0)
  have hs0_m : s0 ∈ W := snocSeq_mem hs_m (TransitiveModel.trans omega_mem (zfNat_mem_omega 0))
  let P_g : ZFSet.{u} → ZFSet.{u} → Prop := fun k C ↦
    (apply e_α k ∈ γ ∧
      C = pairInterCode W n (apply R_rk (ZFSet.pair s0 (apply e_α k)))
        (negCode (apply F (ZFSet.pair (apply e_α k) s0)))) ∨
    (apply e_α k ∉ γ ∧ C = emptyCode W n)
  let g := ZFSet.pairSep P_g ZFSet.omega.{u} (powersetIn W (codeBase (zfNat n)))
  have hgm : g ∈ W := by
    have _ : emptyCode W n ∈ W := emptyCode_mem n
    have _ : ZFSet.omega.{u} ∈ W := omega_mem
    have hdef : Definable2 W fun k C ↦ k ∈ ZFSet.omega.{u} ∧ P_g k C := by
      have hdn : Definable2 W fun C D ↦ C ⊆ codeBase (zfNat n) ∧ D = negCode C :=
        def_negCode_cr (W := W) n
      have hdpi : Definable3 W fun C₁ C₂ D ↦
          C₁ ⊆ codeBase (zfNat n) ∧ C₂ ⊆ codeBase (zfNat n) ∧ D = pairInterCode W n C₁ C₂ :=
        def_pairInterCode_cr (W := W) n
      have h1 : Definable2 W fun k C ↦
          k ∈ ZFSet.omega.{u} ∧ ∃ β ∈ γ, β = apply e_α k ∧
          ∃ c1 ∈ W, c1 = apply R_rk (ZFSet.pair s0 β) ∧
          ∃ f1 ∈ W, f1 = apply F (ZFSet.pair β s0) ∧
          ∃ n1 ∈ W, (f1 ⊆ codeBase (zfNat n) ∧ n1 = negCode f1) ∧
          (c1 ⊆ codeBase (zfNat n) ∧ n1 ⊆ codeBase (zfNat n) ∧
            C = pairInterCode W n c1 n1) := by
        zfdef [def_app, app_mem, hdn, hdpi]
      have h2 : Definable2 W fun k C ↦
          k ∈ ZFSet.omega.{u} ∧
          (∃ β ∈ W, β = apply e_α k ∧ β ∉ γ) ∧ C = emptyCode W n := by
        zfdef [def_app, app_mem]
      exact (h1.or h2).of_iff fun ρ _ ↦ by
        constructor
        · rintro (⟨hk, β, hβγ, hβe, _, _, rfl, _, _, rfl, _, _, ⟨_, rfl⟩, ⟨_, _, hC⟩⟩ |
            ⟨hk, ⟨_, _, rfl, hnot⟩, hC⟩)
          · exact ⟨hk, .inl ⟨hβe ▸ hβγ, hβe ▸ hC⟩⟩
          · exact ⟨hk, .inr ⟨hnot, hC⟩⟩
        · rintro ⟨hk, ⟨hβγ, hC⟩ | ⟨hnot, hC⟩⟩
          · obtain ⟨hc1m, _, _, hc1ev⟩ := hRrk_ev (ρ 0) hk hβγ
            obtain ⟨hf1m, _, _, hf1ev⟩ := hF_ev (ρ 0) hk hβγ
            exact .inl ⟨hk, apply e_α (ρ 0), hβγ, rfl, _, hc1m, rfl, _, hf1m, rfl,
              negCode (apply F (ZFSet.pair (apply e_α (ρ 0)) s0)), negCode_mem hf1m,
              ⟨hf1ev.1, rfl⟩, ⟨hc1ev.1, negCode_sub hf1ev.1, hC⟩⟩
          · exact .inr ⟨hk, ⟨_, apply_mem he_m (TransitiveModel.trans omega_mem hk), rfl, hnot⟩,
              hC⟩
    have heq_g : g = ZFSet.pairSep (fun k C ↦ k ∈ ZFSet.omega.{u} ∧ P_g k C)
        ZFSet.omega.{u} (powersetIn W (codeBase (zfNat n))) :=
      ZFSet.ext fun z ↦ by
        simp only [g, ZFSet.mem_pairSep]
        exact exists_congr fun k ↦ and_congr_right fun hk ↦
          exists_congr fun C ↦ and_congr_right fun _ ↦
          and_congr_right fun _ ↦ ⟨fun h ↦ ⟨hk, h⟩, (·.2)⟩
    rw [heq_g]
    exact pairSep_mem hdef omega_mem
      (powersetIn_mem (codeBase_mem (TransitiveModel.trans (M := W) omega_mem (zfNat_mem_omega n))))
  have hgf : IsFunction g := ⟨fun z hz ↦ by
      obtain ⟨_, _, _, _, rfl, _⟩ := ZFSet.mem_pairSep.mp hz; exact ⟨_, _, rfl⟩,
    fun _ _ _ h1 h2 ↦ by
      rcases (Filling.pair_mem_pairSep.mp h1).2.2 with ⟨h1g, hC1⟩ | ⟨h1n, hC1⟩ <;>
      rcases (Filling.pair_mem_pairSep.mp h2).2.2 with ⟨h2g, hC2⟩ | ⟨h2n, hC2⟩
      · rw [hC1, hC2]
      · exact (h2n h1g).elim
      · exact (h1n h2g).elim
      · rw [hC1, hC2]⟩
  have hg_ev : ∀ k ∈ ZFSet.omega.{u},
      ∃ A ∈ W, HasEval W (cantorRealsIn W) (zfNat n) (apply g k) A ∧
        ∀ (W' : Set ZFSet.{u}) [TransitiveModel W'], W ⊆ W' →
          ∀ z ∈ tuples W' (cantorRealsIn W') (zfNat n),
            evalCodeOn W' n (apply g k) z ↔
              apply e_α k ∈ γ ∧
              evalCodeOn W' n (apply R_rk (ZFSet.pair s0 (apply e_α k))) z ∧
              ¬ evalCodeOn W' n (apply F (ZFSet.pair (apply e_α k) s0)) z := fun k hk ↦ by
    by_cases hkg : apply e_α k ∈ γ
    · obtain ⟨hc1m, A1, hA1m, hA1ev⟩ := hRrk_ev k hk hkg
      obtain ⟨hf1m, A2, hA2m, hA2ev⟩ := hF_ev k hk hkg
      have hn1m : negCode (apply F (ZFSet.pair (apply e_α k) s0)) ∈ W := negCode_mem hf1m
      have hcb_m' := codeBase_mem (V := W)
        (TransitiveModel.trans (M := W) omega_mem (zfNat_mem_omega n))
      have happ : apply g k = pairInterCode W n (apply R_rk (ZFSet.pair s0 (apply e_α k)))
          (negCode (apply F (ZFSet.pair (apply e_α k) s0))) :=
        apply_eq_of_mem hgf (Filling.pair_mem_pairSep.mpr
          ⟨hk, (mem_powersetIn hcb_m').mpr
            ⟨pairInterCode_mem hc1m hn1m, pairInterCode_sub⟩, .inl ⟨hkg, rfl⟩⟩)
      have hEv := hasEval_pairInterCode cantorRealsIn_mem hc1m hn1m hA1ev
        (hasEval_negCode cantorRealsIn_mem hA2ev)
      refine ⟨A1 ∩ (tuples W (cantorRealsIn W) (zfNat n) \ A2),
        inter_mem hA1m (sdiff_mem (tuples_mem (cantorRealsIn W) (cantorRealsIn_mem (M := W))
          (zfNat n) (TransitiveModel.trans (M := W) omega_mem (zfNat_mem_omega n))) hA2m),
        happ ▸ hEv, fun W' _ hWW' z hz ↦ ?_⟩
      obtain ⟨_, _, hA1'ev⟩ := hasEval_cantor_lift hWW' hc1m hA1ev
      obtain ⟨_, _, hA2'ev⟩ := hasEval_cantor_lift hWW' hf1m hA2ev
      rw [happ, pairInterCode_eq_of_sub hWW' hc1m hn1m hA1ev.1 (negCode_sub hA2ev.1),
        evalCodeOn_pairInterCode (hWW' hc1m) (hWW' hn1m) hA1'ev
          (hasEval_negCode cantorRealsIn_mem hA2'ev),
        evalCodeOn_negCode hA2'ev hz]
      exact ⟨fun ⟨h1, h2⟩ ↦ ⟨hkg, h1, h2⟩, fun ⟨_, h1, h2⟩ ↦ ⟨h1, h2⟩⟩
    · have hcb_m' := codeBase_mem (V := W)
        (TransitiveModel.trans (M := W) omega_mem (zfNat_mem_omega n))
      have happ : apply g k = emptyCode W n :=
        apply_eq_of_mem hgf (Filling.pair_mem_pairSep.mpr
          ⟨hk, (mem_powersetIn hcb_m').mpr ⟨emptyCode_mem n, emptyCode_sub⟩, .inr ⟨hkg, rfl⟩⟩)
      obtain ⟨A0, hA0m, hA0ev⟩ := hasEval_emptyCode' (W := W) hlm
      refine ⟨A0, hA0m, happ ▸ hA0ev, fun W' _ hWW' _ _ ↦ ?_⟩
      rw [happ, emptyCode_eq_of_sub hWW' hlm]
      exact ⟨fun h ↦ (evalCodeOn_emptyCode hlm h).elim, fun ⟨hkg', _⟩ ↦ (hkg hkg').elim⟩
  have hgsub : ∀ k ∈ ZFSet.omega.{u}, apply g k ⊆ codeBase (zfNat n) := fun k hk ↦
    (hg_ev k hk).choose_spec.2.1.1
  obtain ⟨AU, hAUm, hAUev⟩ := exists_hasEval_unionCode_cr hgm hgsub
    (fun k hk ↦ ⟨(hg_ev k hk).choose, (hg_ev k hk).choose_spec.1, (hg_ev k hk).choose_spec.2.1⟩)
  obtain ⟨hc0m, A0, hA0m, hA0ev⟩ := hRC_0
  have hUm : unionCode n g ∈ W := unionCode_mem n hgm
  refine ⟨pairInterCode_mem hc0m hUm, ⟨A0 ∩ AU, inter_mem hA0m hAUm,
      hasEval_pairInterCode cantorRealsIn_mem hc0m hUm hA0ev hAUev⟩,
    fun W' _ hWW' z hz ↦ ?_⟩
  obtain ⟨_, _, hA0'ev⟩ := hasEval_cantor_lift hWW' hc0m hA0ev
  obtain ⟨_, _, hAU'ev⟩ := hasEval_cantor_lift hWW' hUm hAUev
  let A'_fn : ZFSet.{u} → ZFSet.{u} := fun k ↦
    @dite _ (k ∈ ZFSet.omega.{u}) (Classical.propDecidable _)
      (fun hk ↦ (hasEval_cantor_lift hWW' (apply_mem hgm
        (TransitiveModel.trans (M := W) omega_mem hk))
        (hg_ev k hk).choose_spec.2.1).choose)
      (fun _ ↦ ∅)
  have hA_ev' : ∀ k ∈ ZFSet.omega.{u},
      HasEval W' (cantorRealsIn W') (zfNat n) (apply g k) (A'_fn k) := fun k hk ↦ by
    dsimp only [A'_fn]; rw [dite_eq_left hk]
    exact (hasEval_cantor_lift hWW' (apply_mem hgm (TransitiveModel.trans (M := W) omega_mem hk))
      (hg_ev k hk).choose_spec.2.1).choose_spec.2
  change evalCodeOn W' n (pairInterCode W n (apply R_C (ZFSet.pair s (zfNat 0)))
    (unionCode n g)) z ↔ _
  rw [pairInterCode_eq_of_sub hWW' hc0m hUm hA0ev.1 unionCode_sub,
    evalCodeOn_pairInterCode (hWW' hc0m) (hWW' hUm) hA0'ev hAU'ev,
    evalCodeOn_unionCode (hWW' hgm) hgsub hA_ev' hz]
  exact and_congr_right fun _ ↦ exists_congr fun k ↦ and_congr_right fun hk ↦
    (hg_ev k hk).choose_spec.2.2 W' hWW' z hz

set_option linter.longDeclaration false in
/-- Helper: `HasEval` and `evalCodeOn` for `unStepCode`. -/
theorem hasEval_unStepCode {W : Set ZFSet.{u}} [TransitiveModel W] {l m : ℕ}
    (hlm : 0 < l + m) {e_α R_C R_rk F γ s : ZFSet.{u}}
    (he_m : e_α ∈ W) (_hRC_m : R_C ∈ W) (hRrk_m : R_rk ∈ W) (hF_m : F ∈ W)
    (hγ_m : γ ∈ W) (hs_m : s ∈ W)
    (hRC_1 : apply R_C (ZFSet.pair s (zfNat 1)) ∈ W ∧
      ∃ A ∈ W, HasEval W (cantorRealsIn W) (zfNat (l + m)) (apply R_C (ZFSet.pair s (zfNat 1))) A)
    (hRrk_ev : ∀ k ∈ ZFSet.omega.{u}, ∀ j ∈ ZFSet.omega.{u}, apply e_α j ∈ γ →
      apply R_rk (ZFSet.pair (snocSeq s k) (apply e_α j)) ∈ W ∧
      ∃ A ∈ W, HasEval W (cantorRealsIn W) (zfNat (l + m))
        (apply R_rk (ZFSet.pair (snocSeq s k) (apply e_α j))) A)
    (hF_ev : ∀ k ∈ ZFSet.omega.{u}, ∀ j ∈ ZFSet.omega.{u}, apply e_α j ∈ γ →
      apply F (ZFSet.pair (apply e_α j) (snocSeq s k)) ∈ W ∧
      ∃ A ∈ W, HasEval W (cantorRealsIn W) (zfNat (l + m))
        (apply F (ZFSet.pair (apply e_α j) (snocSeq s k))) A) :
    unStepCode W l m e_α R_C R_rk F γ s ∈ W ∧
    (∃ A ∈ W, HasEval W (cantorRealsIn W) (zfNat (l + m))
      (unStepCode W l m e_α R_C R_rk F γ s) A) ∧
    ∀ (W' : Set ZFSet.{u}) [TransitiveModel W'], W ⊆ W' →
      ∀ z ∈ tuples W' (cantorRealsIn W') (zfNat (l + m)),
        evalCodeOn W' (l + m) (unStepCode W l m e_α R_C R_rk F γ s) z ↔
          evalCodeOn W' (l + m) (apply R_C (ZFSet.pair s (zfNat 1))) z ∧
          ∃ k ∈ ZFSet.omega.{u}, ∃ j ∈ ZFSet.omega.{u}, apply e_α j ∈ γ ∧
            evalCodeOn W' (l + m)
              (apply R_rk (ZFSet.pair (snocSeq s k) (apply e_α j))) z ∧
            evalCodeOn W' (l + m)
              (apply F (ZFSet.pair (apply e_α j) (snocSeq s k))) z := by
  let n := l + m
  let hOf : ZFSet.{u} → ZFSet.{u} := fun k ↦
    ZFSet.pairSep (fun j C' ↦
        (apply e_α j ∈ γ ∧
          C' = pairInterCode W n (apply R_rk (ZFSet.pair (snocSeq s k) (apply e_α j)))
            (apply F (ZFSet.pair (apply e_α j) (snocSeq s k)))) ∨
        (apply e_α j ∉ γ ∧ C' = emptyCode W n))
      ZFSet.omega.{u} (powersetIn W (codeBase (zfNat n)))
  have hh_mem : ∀ k ∈ ZFSet.omega.{u}, hOf k ∈ W := fun k hk ↦ by
    have hsk_m : snocSeq s k ∈ W := snocSeq_mem hs_m (TransitiveModel.trans omega_mem hk)
    have _ : emptyCode W n ∈ W := emptyCode_mem n
    have _ : ZFSet.omega.{u} ∈ W := omega_mem
    have hdef : Definable2 W fun j C' ↦ j ∈ ZFSet.omega.{u} ∧
        ((apply e_α j ∈ γ ∧
          C' = pairInterCode W n (apply R_rk (ZFSet.pair (snocSeq s k) (apply e_α j)))
            (apply F (ZFSet.pair (apply e_α j) (snocSeq s k)))) ∨
        (apply e_α j ∉ γ ∧ C' = emptyCode W n)) := by
      have hdpi : Definable3 W fun C₁ C₂ D ↦
          C₁ ⊆ codeBase (zfNat n) ∧ C₂ ⊆ codeBase (zfNat n) ∧ D = pairInterCode W n C₁ C₂ :=
        def_pairInterCode_cr (W := W) n
      have h1 : Definable2 W fun j C' ↦
          j ∈ ZFSet.omega.{u} ∧ ∃ β ∈ γ, β = apply e_α j ∧
          ∃ c1 ∈ W, c1 = apply R_rk (ZFSet.pair (snocSeq s k) β) ∧
          ∃ f1 ∈ W, f1 = apply F (ZFSet.pair β (snocSeq s k)) ∧
          (c1 ⊆ codeBase (zfNat n) ∧ f1 ⊆ codeBase (zfNat n) ∧
            C' = pairInterCode W n c1 f1) := by
        zfdef [def_app, app_mem, hdpi]
      have h2 : Definable2 W fun j C' ↦
          j ∈ ZFSet.omega.{u} ∧
          (∃ β ∈ W, β = apply e_α j ∧ β ∉ γ) ∧ C' = emptyCode W n := by
        zfdef [def_app, app_mem]
      exact (h1.or h2).of_iff fun ρ _ ↦ by
        constructor
        · rintro (⟨hj, β, hβγ, hβe, _, _, rfl, _, _, rfl, ⟨_, _, hC⟩⟩ |
            ⟨hj, ⟨_, _, rfl, hnot⟩, hC⟩)
          · exact ⟨hj, .inl ⟨hβe ▸ hβγ, hβe ▸ hC⟩⟩
          · exact ⟨hj, .inr ⟨hnot, hC⟩⟩
        · rintro ⟨hj, ⟨hβγ, hC⟩ | ⟨hnot, hC⟩⟩
          · obtain ⟨hc1m, _, _, hc1ev⟩ := hRrk_ev k hk (ρ 0) hj hβγ
            obtain ⟨hf1m, _, _, hf1ev⟩ := hF_ev k hk (ρ 0) hj hβγ
            exact .inl ⟨hj, apply e_α (ρ 0), hβγ, rfl, _, hc1m, rfl, _, hf1m, rfl,
              ⟨hc1ev.1, hf1ev.1, hC⟩⟩
          · exact .inr ⟨hj, ⟨_, apply_mem he_m (TransitiveModel.trans omega_mem hj), rfl, hnot⟩,
              hC⟩
    have heq : hOf k = ZFSet.pairSep (fun j C' ↦ j ∈ ZFSet.omega.{u} ∧
        ((apply e_α j ∈ γ ∧
          C' = pairInterCode W n (apply R_rk (ZFSet.pair (snocSeq s k) (apply e_α j)))
            (apply F (ZFSet.pair (apply e_α j) (snocSeq s k)))) ∨
        (apply e_α j ∉ γ ∧ C' = emptyCode W n)))
      ZFSet.omega.{u} (powersetIn W (codeBase (zfNat n))) :=
      ZFSet.ext fun z ↦ by
        simp only [hOf, ZFSet.mem_pairSep]
        exact exists_congr fun j ↦ and_congr_right fun hj ↦
          exists_congr fun C' ↦ and_congr_right fun _ ↦
          and_congr_right fun _ ↦ ⟨fun h ↦ ⟨hj, h⟩, (·.2)⟩
    rw [heq]
    exact pairSep_mem hdef omega_mem
      (powersetIn_mem (codeBase_mem (TransitiveModel.trans (M := W) omega_mem (zfNat_mem_omega n))))
  have hh_ev : ∀ k ∈ ZFSet.omega.{u},
      ∃ A ∈ W, HasEval W (cantorRealsIn W) (zfNat n) (unionCode n (hOf k)) A ∧
        ∀ (W' : Set ZFSet.{u}) [TransitiveModel W'], W ⊆ W' →
          ∀ z ∈ tuples W' (cantorRealsIn W') (zfNat n),
            evalCodeOn W' n (unionCode n (hOf k)) z ↔
              ∃ j ∈ ZFSet.omega.{u}, apply e_α j ∈ γ ∧
                evalCodeOn W' n (apply R_rk (ZFSet.pair (snocSeq s k) (apply e_α j))) z ∧
                evalCodeOn W' n (apply F (ZFSet.pair (apply e_α j) (snocSeq s k))) z :=
    fun k hk ↦ by
      have hhf : IsFunction (hOf k) := ⟨fun z hz ↦ by
          obtain ⟨_, _, _, _, rfl, _⟩ := ZFSet.mem_pairSep.mp hz; exact ⟨_, _, rfl⟩,
        fun _ _ _ h1 h2 ↦ by
          rcases (Filling.pair_mem_pairSep.mp h1).2.2 with ⟨h1g, hC1⟩ | ⟨h1n, hC1⟩ <;>
          rcases (Filling.pair_mem_pairSep.mp h2).2.2 with ⟨h2g, hC2⟩ | ⟨h2n, hC2⟩
          · rw [hC1, hC2]
          · exact (h2n h1g).elim
          · exact (h1n h2g).elim
          · rw [hC1, hC2]⟩
      have hterm : ∀ j ∈ ZFSet.omega.{u},
          ∃ A ∈ W, HasEval W (cantorRealsIn W) (zfNat n) (apply (hOf k) j) A ∧
            ∀ (W' : Set ZFSet.{u}) [TransitiveModel W'], W ⊆ W' →
              ∀ z ∈ tuples W' (cantorRealsIn W') (zfNat n),
                evalCodeOn W' n (apply (hOf k) j) z ↔
                  apply e_α j ∈ γ ∧
                  evalCodeOn W' n (apply R_rk (ZFSet.pair (snocSeq s k) (apply e_α j))) z ∧
                  evalCodeOn W' n (apply F (ZFSet.pair (apply e_α j) (snocSeq s k))) z :=
        fun j hj ↦ by
          by_cases hjg : apply e_α j ∈ γ
          · obtain ⟨hc1m, A1, hA1m, hA1ev⟩ := hRrk_ev k hk j hj hjg
            obtain ⟨hf1m, A2, hA2m, hA2ev⟩ := hF_ev k hk j hj hjg
            have hcb_m' := codeBase_mem (V := W)
              (TransitiveModel.trans (M := W) omega_mem (zfNat_mem_omega n))
            have happ : apply (hOf k) j = pairInterCode W n
                (apply R_rk (ZFSet.pair (snocSeq s k) (apply e_α j)))
                (apply F (ZFSet.pair (apply e_α j) (snocSeq s k))) :=
              apply_eq_of_mem hhf (Filling.pair_mem_pairSep.mpr
                ⟨hj, (mem_powersetIn hcb_m').mpr
                  ⟨pairInterCode_mem hc1m hf1m, pairInterCode_sub⟩, .inl ⟨hjg, rfl⟩⟩)
            refine ⟨A1 ∩ A2, inter_mem hA1m hA2m,
              happ ▸ hasEval_pairInterCode cantorRealsIn_mem hc1m hf1m hA1ev hA2ev,
              fun W' _ hWW' z _ ↦ ?_⟩
            obtain ⟨_, _, hA1'ev⟩ := hasEval_cantor_lift hWW' hc1m hA1ev
            obtain ⟨_, _, hA2'ev⟩ := hasEval_cantor_lift hWW' hf1m hA2ev
            rw [happ, pairInterCode_eq_of_sub hWW' hc1m hf1m hA1ev.1 hA2ev.1,
              evalCodeOn_pairInterCode (hWW' hc1m) (hWW' hf1m) hA1'ev hA2'ev]
            exact ⟨fun ⟨h1, h2⟩ ↦ ⟨hjg, h1, h2⟩, fun ⟨_, h1, h2⟩ ↦ ⟨h1, h2⟩⟩
          · have hcb_m' := codeBase_mem (V := W)
              (TransitiveModel.trans (M := W) omega_mem (zfNat_mem_omega n))
            have happ : apply (hOf k) j = emptyCode W n :=
              apply_eq_of_mem hhf (Filling.pair_mem_pairSep.mpr
                ⟨hj, (mem_powersetIn hcb_m').mpr ⟨emptyCode_mem n, emptyCode_sub⟩,
                 .inr ⟨hjg, rfl⟩⟩)
            obtain ⟨A0, hA0m, hA0ev⟩ := hasEval_emptyCode' (W := W) hlm
            refine ⟨A0, hA0m, happ ▸ hA0ev, fun W' _ hWW' _ _ ↦ ?_⟩
            rw [happ, emptyCode_eq_of_sub hWW' hlm]
            exact ⟨fun h ↦ (evalCodeOn_emptyCode hlm h).elim, fun ⟨h', _⟩ ↦ (hjg h').elim⟩
      have hsub : ∀ j ∈ ZFSet.omega.{u}, apply (hOf k) j ⊆ codeBase (zfNat n) := fun j hj ↦
        (hterm j hj).choose_spec.2.1.1
      obtain ⟨AU, hAUm, hAUev⟩ := exists_hasEval_unionCode_cr (hh_mem k hk) hsub
        (fun j hj ↦ ⟨(hterm j hj).choose, (hterm j hj).choose_spec.1,
          (hterm j hj).choose_spec.2.1⟩)
      refine ⟨AU, hAUm, hAUev, fun W' _ hWW' z hz ↦ ?_⟩
      let A'_fn : ZFSet.{u} → ZFSet.{u} := fun j ↦
        @dite _ (j ∈ ZFSet.omega.{u}) (Classical.propDecidable _)
          (fun hj ↦ (hasEval_cantor_lift hWW' (apply_mem (hh_mem k hk)
            (TransitiveModel.trans (M := W) omega_mem hj))
            (hterm j hj).choose_spec.2.1).choose)
          (fun _ ↦ ∅)
      have hev' : ∀ j ∈ ZFSet.omega.{u},
          HasEval W' (cantorRealsIn W') (zfNat n) (apply (hOf k) j) (A'_fn j) := fun j hj ↦ by
        dsimp only [A'_fn]; rw [dite_eq_left hj]
        exact (hasEval_cantor_lift hWW' (apply_mem (hh_mem k hk)
          (TransitiveModel.trans (M := W) omega_mem hj)) (hterm j hj).choose_spec.2.1).choose_spec.2
      rw [evalCodeOn_unionCode (hWW' (hh_mem k hk)) hsub hev' hz]
      exact exists_congr fun j ↦ and_congr_right fun hj ↦
        (hterm j hj).choose_spec.2.2 W' hWW' z hz
  let g := ZFSet.pairSep (fun k C ↦ C = unionCode n (hOf k))
    ZFSet.omega.{u} (powersetIn W (codeBase (zfNat n)))
  have hgm : g ∈ W := by
    have _ : emptyCode W n ∈ W := emptyCode_mem n
    have _ : ZFSet.omega.{u} ∈ W := omega_mem
    have _ : powersetIn W (codeBase (zfNat n)) ∈ W :=
      powersetIn_mem (codeBase_mem (TransitiveModel.trans (M := W) omega_mem (zfNat_mem_omega n)))
    have hdef : Definable2 W fun k C ↦ k ∈ ZFSet.omega.{u} ∧ C = unionCode n (hOf k) := by
      have hfm : Definable2 W fun k C ↦ k ∈ ZFSet.omega.{u} ∧ ∃ h ∈ W,
          (∀ z ∈ h, ∃ j ∈ ZFSet.omega.{u}, ∃ C' ∈ powersetIn W (codeBase (zfNat n)),
            z = ZFSet.pair j C' ∧
            ((∃ β ∈ γ, β = apply e_α j ∧
              ∃ c1 ∈ W, c1 = apply R_rk (ZFSet.pair (snocSeq s k) β) ∧
              ∃ f1 ∈ W, f1 = apply F (ZFSet.pair β (snocSeq s k)) ∧
              (c1 ⊆ codeBase (zfNat n) ∧ f1 ⊆ codeBase (zfNat n) ∧
                C' = pairInterCode W n c1 f1)) ∨
             ((∃ β ∈ W, β = apply e_α j ∧ β ∉ γ) ∧ C' = emptyCode W n))) ∧
          (∀ j ∈ ZFSet.omega.{u}, ∀ C' ∈ powersetIn W (codeBase (zfNat n)),
            ((∃ β ∈ γ, β = apply e_α j ∧
              ∃ c1 ∈ W, c1 = apply R_rk (ZFSet.pair (snocSeq s k) β) ∧
              ∃ f1 ∈ W, f1 = apply F (ZFSet.pair β (snocSeq s k)) ∧
              (c1 ⊆ codeBase (zfNat n) ∧ f1 ⊆ codeBase (zfNat n) ∧
                C' = pairInterCode W n c1 f1)) ∨
             ((∃ β ∈ W, β = apply e_α j ∧ β ∉ γ) ∧ C' = emptyCode W n)) →
            ZFSet.pair j C' ∈ h) ∧
          C = unionCode n h := by
        have hsn_m : ∀ a ∈ W, ∀ b ∈ W, snocSeq a b ∈ W := fun _ ha _ hb ↦ snocSeq_mem ha hb
        have hdpi : Definable3 W fun C₁ C₂ D ↦
            C₁ ⊆ codeBase (zfNat n) ∧ C₂ ⊆ codeBase (zfNat n) ∧ D = pairInterCode W n C₁ C₂ :=
          def_pairInterCode_cr (W := W) n
        have hdu : Definable2 W fun F D ↦ D = unionCode n F := def_unionCode_cr (W := W) n
        zfdef [def_app, app_mem, hdpi, hdu, CaptureBorelStep.def_snocSeq, hsn_m]
      exact hfm.of_iff fun ρ _ ↦ and_congr_right fun hk ↦ by
        have hbody : ∀ j ∈ ZFSet.omega.{u}, ∀ C',
            ((∃ β ∈ γ, β = apply e_α j ∧
              ∃ c1 ∈ W, c1 = apply R_rk (ZFSet.pair (snocSeq s (ρ 0)) β) ∧
              ∃ f1 ∈ W, f1 = apply F (ZFSet.pair β (snocSeq s (ρ 0))) ∧
              (c1 ⊆ codeBase (zfNat n) ∧ f1 ⊆ codeBase (zfNat n) ∧
                C' = pairInterCode W n c1 f1)) ∨
             ((∃ β ∈ W, β = apply e_α j ∧ β ∉ γ) ∧ C' = emptyCode W n)) ↔
            ((apply e_α j ∈ γ ∧
              C' = pairInterCode W n (apply R_rk (ZFSet.pair (snocSeq s (ρ 0)) (apply e_α j)))
                (apply F (ZFSet.pair (apply e_α j) (snocSeq s (ρ 0))))) ∨
             (apply e_α j ∉ γ ∧ C' = emptyCode W n)) := fun j hj C' ↦
          or_congr
            ⟨fun ⟨β, hβγ, hβe, _, _, rfl, _, _, rfl, _, _, hC'⟩ ↦
              ⟨hβe ▸ hβγ, hβe ▸ hC'⟩,
             fun ⟨hβγ, hC'⟩ ↦
              let ⟨hc1m, _, _, hc1ev⟩ := hRrk_ev (ρ 0) hk j hj hβγ
              let ⟨hf1m, _, _, hf1ev⟩ := hF_ev (ρ 0) hk j hj hβγ
              ⟨apply e_α j, hβγ, rfl, _, hc1m, rfl, _, hf1m, rfl, hc1ev.1, hf1ev.1, hC'⟩⟩
            (and_congr_left fun _ ↦
              ⟨fun ⟨_, _, rfl, hnot⟩ ↦ hnot,
               fun hnot ↦ ⟨apply e_α j, apply_mem he_m (TransitiveModel.trans omega_mem hj),
                 rfl, hnot⟩⟩)
        constructor
        · rintro ⟨h, _, h1, h2, hC⟩
          have heq : h = hOf (ρ 0) := ZFSet.ext fun z ↦
            ⟨fun hz ↦ by
              obtain ⟨j, hj, C', hC'p, rfl, hb⟩ := h1 z hz
              exact Filling.pair_mem_pairSep.mpr ⟨hj, hC'p, (hbody j hj C').mp hb⟩,
             fun hz ↦ by
              obtain ⟨j, hj, C', hC'p, rfl, hb⟩ := ZFSet.mem_pairSep.mp hz
              exact h2 j hj C' hC'p ((hbody j hj C').mpr hb)⟩
          exact heq ▸ hC
        · intro hC
          exact ⟨hOf (ρ 0), hh_mem (ρ 0) hk,
            fun z hz ↦ by
              obtain ⟨j, hj, C', hC'p, rfl, hb⟩ := ZFSet.mem_pairSep.mp hz
              exact ⟨j, hj, C', hC'p, rfl, (hbody j hj C').mpr hb⟩,
            fun j hj C' hC'p hb ↦ Filling.pair_mem_pairSep.mpr ⟨hj, hC'p, (hbody j hj C').mp hb⟩,
            hC⟩
    have heq : g = ZFSet.pairSep (fun k C ↦ k ∈ ZFSet.omega.{u} ∧ C = unionCode n (hOf k))
        ZFSet.omega.{u} (powersetIn W (codeBase (zfNat n))) :=
      ZFSet.ext fun z ↦ by
        simp only [g, ZFSet.mem_pairSep]
        exact exists_congr fun k ↦ and_congr_right fun hk ↦
          exists_congr fun C ↦ and_congr_right fun _ ↦
          and_congr_right fun _ ↦ ⟨fun h ↦ ⟨hk, h⟩, (·.2)⟩
    rw [heq]
    exact pairSep_mem hdef omega_mem
      (powersetIn_mem (codeBase_mem (TransitiveModel.trans (M := W) omega_mem (zfNat_mem_omega n))))
  have hgf : IsFunction g := ⟨fun z hz ↦ by
      obtain ⟨_, _, _, _, rfl, _⟩ := ZFSet.mem_pairSep.mp hz; exact ⟨_, _, rfl⟩,
    fun _ _ _ h1 h2 ↦
      (Filling.pair_mem_pairSep.mp h1).2.2.trans (Filling.pair_mem_pairSep.mp h2).2.2.symm⟩
  have hgapp : ∀ k ∈ ZFSet.omega.{u}, apply g k = unionCode n (hOf k) := fun k hk ↦ by
    have hcb_m' := codeBase_mem (V := W)
      (TransitiveModel.trans (M := W) omega_mem (zfNat_mem_omega n))
    exact apply_eq_of_mem hgf (Filling.pair_mem_pairSep.mpr
      ⟨hk, (mem_powersetIn hcb_m').mpr ⟨unionCode_mem n (hh_mem k hk), unionCode_sub⟩, rfl⟩)
  have hgsub : ∀ k ∈ ZFSet.omega.{u}, apply g k ⊆ codeBase (zfNat n) := fun k hk ↦ by
    rw [hgapp k hk]; exact unionCode_sub
  obtain ⟨AU, hAUm, hAUev⟩ := exists_hasEval_unionCode_cr hgm hgsub
    (fun k hk ↦ by
      rw [hgapp k hk]
      exact ⟨(hh_ev k hk).choose, (hh_ev k hk).choose_spec.1, (hh_ev k hk).choose_spec.2.1⟩)
  obtain ⟨hc1m, A1, hA1m, hA1ev⟩ := hRC_1
  have hUm : unionCode n g ∈ W := unionCode_mem n hgm
  refine ⟨pairInterCode_mem hc1m hUm, ⟨A1 ∩ AU, inter_mem hA1m hAUm,
      hasEval_pairInterCode cantorRealsIn_mem hc1m hUm hA1ev hAUev⟩,
    fun W' _ hWW' z hz ↦ ?_⟩
  obtain ⟨_, _, hA1'ev⟩ := hasEval_cantor_lift hWW' hc1m hA1ev
  obtain ⟨_, _, hAU'ev⟩ := hasEval_cantor_lift hWW' hUm hAUev
  let A'_fn : ZFSet.{u} → ZFSet.{u} := fun k ↦
    @dite _ (k ∈ ZFSet.omega.{u}) (Classical.propDecidable _)
      (fun hk ↦ (hasEval_cantor_lift hWW' (apply_mem hgm
        (TransitiveModel.trans (M := W) omega_mem hk))
        (by rw [hgapp k hk]; exact (hh_ev k hk).choose_spec.2.1)).choose)
      (fun _ ↦ ∅)
  have hev' : ∀ k ∈ ZFSet.omega.{u},
      HasEval W' (cantorRealsIn W') (zfNat n) (apply g k) (A'_fn k) := fun k hk ↦ by
    dsimp only [A'_fn]; rw [dite_eq_left hk]
    exact (hasEval_cantor_lift hWW' (apply_mem hgm (TransitiveModel.trans (M := W) omega_mem hk))
      (by rw [hgapp k hk]; exact (hh_ev k hk).choose_spec.2.1)).choose_spec.2
  change evalCodeOn W' n (pairInterCode W n (apply R_C (ZFSet.pair s (zfNat 1)))
    (unionCode n g)) z ↔ _
  rw [pairInterCode_eq_of_sub hWW' hc1m hUm hA1ev.1 unionCode_sub,
    evalCodeOn_pairInterCode (hWW' hc1m) (hWW' hUm) hA1'ev hAU'ev,
    evalCodeOn_unionCode (hWW' hgm) hgsub hev' hz]
  exact and_congr_right fun _ ↦ exists_congr fun k ↦ and_congr_right fun hk ↦ by
    rw [hgapp k hk]; exact (hh_ev k hk).choose_spec.2.2 W' hWW' z hz

/-- Helper: `HasEval` and `evalCodeOn` for `borelRecStepCode`. -/
theorem hasEval_borelRecStepCode {W : Set ZFSet.{u}} [TransitiveModel W] {l m : ℕ}
    (hlm : 0 < l + m) {e_α e_lbl R_C R_rk F γ s : ZFSet.{u}}
    (heα_m : e_α ∈ W) (hel_m : e_lbl ∈ W) (hRC_m : R_C ∈ W) (hRrk_m : R_rk ∈ W) (hF_m : F ∈ W)
    (hγ_m : γ ∈ W) (hs_m : s ∈ W)
    (he_cod : ∀ k ∈ ZFSet.omega.{u}, apply e_lbl k ∈ codeLabel (zfNat l))
    (hRC_ev : ∀ y ∈ codeLabel (zfNat l),
      apply R_C (ZFSet.pair s y) ∈ W ∧
      ∃ A ∈ W, HasEval W (cantorRealsIn W) (zfNat (l + m)) (apply R_C (ZFSet.pair s y)) A)
    (hRrk_ev : ∀ k ∈ ZFSet.omega.{u}, ∀ j ∈ ZFSet.omega.{u}, apply e_α j ∈ γ →
      apply R_rk (ZFSet.pair (snocSeq s k) (apply e_α j)) ∈ W ∧
      ∃ A ∈ W, HasEval W (cantorRealsIn W) (zfNat (l + m))
        (apply R_rk (ZFSet.pair (snocSeq s k) (apply e_α j))) A)
    (hF_ev : ∀ k ∈ ZFSet.omega.{u}, ∀ j ∈ ZFSet.omega.{u}, apply e_α j ∈ γ →
      apply F (ZFSet.pair (apply e_α j) (snocSeq s k)) ∈ W ∧
      ∃ A ∈ W, HasEval W (cantorRealsIn W) (zfNat (l + m))
        (apply F (ZFSet.pair (apply e_α j) (snocSeq s k))) A) :
    borelRecStepCode W l m e_α e_lbl R_C R_rk F γ s ∈ W ∧
    (∃ A ∈ W, HasEval W (cantorRealsIn W) (zfNat (l + m))
      (borelRecStepCode W l m e_α e_lbl R_C R_rk F γ s) A) ∧
    ∀ (W' : Set ZFSet.{u}) [TransitiveModel W'], W ⊆ W' →
      ∀ z ∈ tuples W' (cantorRealsIn W') (zfNat (l + m)),
        evalCodeOn W' (l + m) (borelRecStepCode W l m e_α e_lbl R_C R_rk F γ s) z ↔
          evalCodeOn W' (l + m) (leafStepCode W l m e_lbl R_C s) z ∨
          evalCodeOn W' (l + m) (negStepCode W l m e_α R_C R_rk F γ s) z ∨
          evalCodeOn W' (l + m) (unStepCode W l m e_α R_C R_rk F γ s) z := by
  let n := l + m
  have h0l : zfNat.{u} 0 ∈ codeLabel (zfNat l) := ZFSet.mem_union.mpr (.inl (ZFSet.mem_insert _ _))
  have h1l : zfNat.{u} 1 ∈ codeLabel (zfNat l) :=
    ZFSet.mem_union.mpr (.inl (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)))
  obtain ⟨hLm, ⟨AL, hALm, hALev⟩, _⟩ := hasEval_leafStepCode hlm hel_m hRC_m hs_m hRC_ev he_cod
  obtain ⟨hNm, ⟨AN, hANm, hANev⟩, _⟩ := hasEval_negStepCode hlm heα_m hRC_m hRrk_m hF_m hγ_m hs_m
    (hRC_ev _ h0l) (fun k hk ↦ hRrk_ev (zfNat 0) (zfNat_mem_omega 0) k hk)
    (fun k hk ↦ hF_ev (zfNat 0) (zfNat_mem_omega 0) k hk)
  obtain ⟨hUm, ⟨AU, hAUm, hAUev⟩, _⟩ := hasEval_unStepCode hlm heα_m hRC_m hRrk_m hF_m hγ_m hs_m
    (hRC_ev _ h1l) hRrk_ev hF_ev
  have hNUm : pairUnionCode W n (negStepCode W l m e_α R_C R_rk F γ s)
      (unStepCode W l m e_α R_C R_rk F γ s) ∈ W := pairUnionCode_mem hNm hUm
  have hNUev : HasEval W (cantorRealsIn W) (zfNat n)
      (pairUnionCode W n (negStepCode W l m e_α R_C R_rk F γ s)
        (unStepCode W l m e_α R_C R_rk F γ s)) (AN ∪ AU) :=
    hasEval_pairUnionCode cantorRealsIn_mem hNm hUm hANev hAUev
  refine ⟨pairUnionCode_mem hLm hNUm,
    ⟨AL ∪ (AN ∪ AU), union_mem hALm (union_mem hANm hAUm),
      hasEval_pairUnionCode cantorRealsIn_mem hLm hNUm hALev hNUev⟩,
    fun W' _ hWW' z hz ↦ ?_⟩
  obtain ⟨_, _, hAL'ev⟩ := hasEval_cantor_lift hWW' hLm hALev
  obtain ⟨_, _, hAN'ev⟩ := hasEval_cantor_lift hWW' hNm hANev
  obtain ⟨_, _, hAU'ev⟩ := hasEval_cantor_lift hWW' hUm hAUev
  obtain ⟨_, _, hNU'ev⟩ := hasEval_cantor_lift hWW' hNUm hNUev
  rw [borelRecStepCode,
    pairUnionCode_eq_of_sub hWW' hLm hNUm hALev.1 hNUev.1,
    evalCodeOn_pairUnionCode (hWW' hLm) (hWW' hNUm) hAL'ev hNU'ev,
    pairUnionCode_eq_of_sub hWW' hNm hUm hANev.1 hAUev.1,
    evalCodeOn_pairUnionCode (hWW' hNm) (hWW' hUm) hAN'ev hAU'ev]

/-! ### 2. Congruence, uniqueness, existence, and soundness of `IsBorelRecTable` -/

/-- `HThetaFormula` asserting `ρ iout = snocSeq (ρ is) (ρ ik)` given `ρ is ∈ finSeqs ω`,
`ρ iω = ω`, and `ρ ik ∈ ω`. -/
theorem ht_isSnocSeq_iff {W : Set ZFSet.{u}} [TransitiveModel W] {θ : ZFSet.{u}}
    (hθW : θ ∈ W) (hθReg : IsRegularCardinalIn W θ) (hωθ : ZFSet.omega.{u} ∈ θ)
    (iout is ik iω : ℕ) :
    ∃ φ : ZFFormula, ∀ ρ : ℕ → ZFSet.{u}, (∀ i, ρ i ∈ heredCardLtIn W θ) →
      ρ iω = ZFSet.omega.{u} → ρ is ∈ finSeqs ZFSet.omega.{u} → ρ ik ∈ ZFSet.omega.{u} →
      (Realize { z | z ∈ heredCardLtIn W θ } φ ρ ↔ ρ iout = snocSeq (ρ is) (ρ ik)) := by
  have hH := heredCardLtIn_isTransitive hθW hθReg.1
  let f : HThetaFormula W θ fun ρ ↦
      ∃ d ∈ ρ iω, (∀ j ∈ heredCardLtIn W θ, j ∈ d ↔ ∃ y ∈ ρ iω, ZFSet.pair j y ∈ ρ is) ∧
        ∀ w ∈ heredCardLtIn W θ, w ∈ ρ iout ↔ w = ZFSet.pair d (ρ ik) ∨ w ∈ ρ is := by
    let raw := HThetaFormula.ex ((HThetaFormula.mem (.var 0) (.var (iω + 1))).and
      ((HThetaFormula.all (HThetaFormula.iff
          (HThetaFormula.mem (.var 0) (.var 1))
          (HThetaFormula.ex ((HThetaFormula.mem (.var 0) (.var (iω + 3))).and
            (HThetaFormula.mem
              (HThetaTerm.pair hθW hθReg hωθ (.var 1) (.var 0)) (.var (is + 3))))))).and
       (HThetaFormula.all (HThetaFormula.iff
          (HThetaFormula.mem (.var 0) (.var (iout + 2)))
          ((HThetaFormula.eq (.var 0)
              (HThetaTerm.pair hθW hθReg hωθ (.var 1) (.var (ik + 2)))).or
           (HThetaFormula.mem (.var 0) (.var (is + 2))))))))
    exact raw.of_iff fun ρ hρ ↦ by
      simp only [envCons_zero, envCons_succ]
      refine exists_congr fun d ↦ ⟨fun ⟨_, hd, h1, h2⟩ ↦ ⟨hd, fun j hj ↦ ?_, fun w hw ↦ h2 w hw⟩,
        fun ⟨hd, h1, h2⟩ ↦ ⟨hH _ (hρ iω) hd, hd, fun j hj ↦ ?_, fun w hw ↦ h2 w hw⟩⟩
      · exact (h1 j hj).trans (exists_congr fun y ↦
          ⟨fun ⟨_, hy, hp⟩ ↦ ⟨hy, hp⟩, fun ⟨hy, hp⟩ ↦ ⟨hH _ (hρ iω) hy, hy, hp⟩⟩)
      · exact (h1 j hj).trans (exists_congr fun y ↦
          ⟨fun ⟨hy, hp⟩ ↦ ⟨hH _ (hρ iω) hy, hy, hp⟩, fun ⟨_, hy, hp⟩ ↦ ⟨hy, hp⟩⟩)
  obtain ⟨φ, hφ⟩ := f
  refine ⟨φ, fun ρ hρ hωe hse hke ↦ (hφ ρ hρ).trans ?_⟩
  rw [hωe]
  have hωH := omega_mem_heredCardLtIn hθW hθReg.1 hωθ
  obtain ⟨m, hm, hsf⟩ := mem_finSeqs.mp hse
  have hdm : dom (ρ is) = m := dom_eq_of_isFunc hsf
  have hsm_H : snocSeq (ρ is) (ρ ik) ∈ heredCardLtIn W θ := by
    have hsn_sub : snocSeq (ρ is) (ρ ik) ∈ finSeqs ZFSet.omega.{u} :=
      snocSeq_mem_finSeqs hse hke
    exact hH _ (finSeqs_mem_heredCardLtIn hθW hθReg hωθ hωH) hsn_sub
  constructor
  · rintro ⟨d, hdω, h1, h2⟩
    have hdeq : d = dom (ρ is) := ZFSet.ext fun j ↦ by
      by_cases hj : j ∈ heredCardLtIn W θ
      · rw [h1 j hj, mem_dom]
        exact ⟨fun ⟨y, _, hjy⟩ ↦ ⟨y, hjy⟩,
          fun ⟨y, hjy⟩ ↦ ⟨y, (ZFSet.pair_mem_prod.mp (hsf.1 hjy)).2, hjy⟩⟩
      · exact ⟨fun h ↦ (hj (hH _ (hH _ hωH hdω) h)).elim,
          fun h ↦ (hj (hH _ (hH _ hωH (hdm ▸ hm)) (hdm ▸ h))).elim⟩
    ext w
    by_cases hw : w ∈ heredCardLtIn W θ
    · rw [h2 w hw, hdeq]; exact ZFSet.mem_insert_iff.symm
    · exact ⟨fun h ↦ (hw (hH _ (hρ iout) h)).elim, fun h ↦ (hw (hH _ hsm_H h)).elim⟩
  · intro he
    refine ⟨dom (ρ is), hdm ▸ hm, fun j _ ↦ ?_, fun w _ ↦ ?_⟩
    · rw [mem_dom]
      exact ⟨fun ⟨y, hjy⟩ ↦ ⟨y, (ZFSet.pair_mem_prod.mp (hsf.1 hjy)).2, hjy⟩,
        fun ⟨y, _, hjy⟩ ↦ ⟨y, hjy⟩⟩
    · rw [he]; exact ZFSet.mem_insert_iff

/-- `borelRecStepCode` depends only on `apply F (β, t)` for `β ∈ γ` and `t ∈ finSeqs ω`. -/
theorem borelRecStepCode_congr {W : Set ZFSet.{u}} [TransitiveModel W] {l m : ℕ}
    {e_α e_lbl R_C R_rk F₁ F₂ γ s : ZFSet.{u}}
    (_hs : s ∈ finSeqs ZFSet.omega.{u})
    (hagree : ∀ k ∈ ZFSet.omega.{u}, apply e_α k ∈ γ →
      ∀ j ∈ ZFSet.omega.{u},
        apply F₁ (ZFSet.pair (apply e_α k) (snocSeq s j)) =
        apply F₂ (ZFSet.pair (apply e_α k) (snocSeq s j))) :
    borelRecStepCode W l m e_α e_lbl R_C R_rk F₁ γ s =
    borelRecStepCode W l m e_α e_lbl R_C R_rk F₂ γ s := by
  have hneg : negStepCode W l m e_α R_C R_rk F₁ γ s =
      negStepCode W l m e_α R_C R_rk F₂ γ s := by
    unfold negStepCode
    have hps : ZFSet.pairSep (fun k C ↦
          (apply e_α k ∈ γ ∧
            C = pairInterCode W (l + m)
              (apply R_rk (ZFSet.pair (snocSeq s (zfNat 0)) (apply e_α k)))
              (negCode (apply F₁ (ZFSet.pair (apply e_α k) (snocSeq s (zfNat 0)))))) ∨
          (apply e_α k ∉ γ ∧ C = emptyCode W (l + m)))
        ZFSet.omega.{u} (powersetIn W (codeBase (zfNat (l + m)))) =
      ZFSet.pairSep (fun k C ↦
          (apply e_α k ∈ γ ∧
            C = pairInterCode W (l + m)
              (apply R_rk (ZFSet.pair (snocSeq s (zfNat 0)) (apply e_α k)))
              (negCode (apply F₂ (ZFSet.pair (apply e_α k) (snocSeq s (zfNat 0)))))) ∨
          (apply e_α k ∉ γ ∧ C = emptyCode W (l + m)))
        ZFSet.omega.{u} (powersetIn W (codeBase (zfNat (l + m)))) := by
      ext w; rw [ZFSet.mem_pairSep, ZFSet.mem_pairSep]
      refine exists_congr fun k ↦ and_congr_right fun hk ↦
        exists_congr fun C ↦ and_congr_right fun _ ↦
        and_congr_right fun _ ↦ or_congr_left (and_congr_right fun hkg ↦ ?_)
      rw [hagree k hk hkg (zfNat 0) (zfNat_mem_omega 0)]
    dsimp only []; rw [hps]
  have hun : unStepCode W l m e_α R_C R_rk F₁ γ s =
      unStepCode W l m e_α R_C R_rk F₂ γ s := by
    unfold unStepCode
    have hps : ZFSet.pairSep (fun k C ↦
          let h := ZFSet.pairSep (fun j C' ↦
              (apply e_α j ∈ γ ∧
                C' = pairInterCode W (l + m) (apply R_rk (ZFSet.pair (snocSeq s k) (apply e_α j)))
                  (apply F₁ (ZFSet.pair (apply e_α j) (snocSeq s k)))) ∨
              (apply e_α j ∉ γ ∧ C' = emptyCode W (l + m)))
            ZFSet.omega.{u} (powersetIn W (codeBase (zfNat (l + m))))
          C = unionCode (l + m) h)
        ZFSet.omega.{u} (powersetIn W (codeBase (zfNat (l + m)))) =
      ZFSet.pairSep (fun k C ↦
          let h := ZFSet.pairSep (fun j C' ↦
              (apply e_α j ∈ γ ∧
                C' = pairInterCode W (l + m) (apply R_rk (ZFSet.pair (snocSeq s k) (apply e_α j)))
                  (apply F₂ (ZFSet.pair (apply e_α j) (snocSeq s k)))) ∨
              (apply e_α j ∉ γ ∧ C' = emptyCode W (l + m)))
            ZFSet.omega.{u} (powersetIn W (codeBase (zfNat (l + m))))
          C = unionCode (l + m) h)
        ZFSet.omega.{u} (powersetIn W (codeBase (zfNat (l + m)))) := by
      ext w; rw [ZFSet.mem_pairSep, ZFSet.mem_pairSep]
      refine exists_congr fun k ↦ and_congr_right fun hk ↦
        exists_congr fun C ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦ ?_
      have hheq : ZFSet.pairSep (fun j C' ↦
            (apply e_α j ∈ γ ∧
              C' = pairInterCode W (l + m) (apply R_rk (ZFSet.pair (snocSeq s k) (apply e_α j)))
                (apply F₁ (ZFSet.pair (apply e_α j) (snocSeq s k)))) ∨
            (apply e_α j ∉ γ ∧ C' = emptyCode W (l + m)))
          ZFSet.omega.{u} (powersetIn W (codeBase (zfNat (l + m)))) =
        ZFSet.pairSep (fun j C' ↦
            (apply e_α j ∈ γ ∧
              C' = pairInterCode W (l + m) (apply R_rk (ZFSet.pair (snocSeq s k) (apply e_α j)))
                (apply F₂ (ZFSet.pair (apply e_α j) (snocSeq s k)))) ∨
            (apply e_α j ∉ γ ∧ C' = emptyCode W (l + m)))
          ZFSet.omega.{u} (powersetIn W (codeBase (zfNat (l + m)))) := by
        ext z; rw [ZFSet.mem_pairSep, ZFSet.mem_pairSep]
        refine exists_congr fun j ↦ and_congr_right fun hj ↦
          exists_congr fun C' ↦ and_congr_right fun _ ↦
          and_congr_right fun _ ↦ or_congr_left (and_congr_right fun hjg ↦ ?_)
        rw [hagree j hj hjg k hk]
      dsimp only []; rw [hheq]
    dsimp only []; rw [hps]
  unfold borelRecStepCode; rw [hneg, hun]

/-- Any two `IsBorelRecTable` tables on ordinals `α₁, α₂` agree on `(α₁ ∩ α₂) × finSeqs ω`. -/
theorem borelRecTable_eq_of_sub {W : Set ZFSet.{u}} [TransitiveModel W] {l m : ℕ}
    {α₁ α₂ e_α e_lbl R_C R_rk F₁ F₂ : ZFSet.{u}}
    (hα₁ : α₁.IsOrdinal) (hα₂ : α₂.IsOrdinal)
    (h₁ : IsBorelRecTable W l m α₁ e_α e_lbl R_C R_rk F₁)
    (h₂ : IsBorelRecTable W l m α₂ e_α e_lbl R_C R_rk F₂) :
    ∀ γ ∈ α₁, γ ∈ α₂ → ∀ s ∈ finSeqs ZFSet.omega.{u},
      apply F₁ (ZFSet.pair γ s) = apply F₂ (ZFSet.pair γ s) := by
  intro γ
  induction γ using ZFSet.inductionOn with
  | h γ ih =>
    intro hγ₁ hγ₂ s hs
    rw [h₁.2 γ hγ₁ s hs, h₂.2 γ hγ₂ s hs]
    exact borelRecStepCode_congr hs fun k _ hkg j hj ↦
      ih _ hkg (hα₁.isTransitive _ hγ₁ hkg) (hα₂.isTransitive _ hγ₂ hkg)
        (snocSeq s j) (snocSeq_mem_finSeqs hs hj)

/-- Helper: `leafStepCode` is definable in `W` for `s ∈ finSeqs ω` under `hRC_ev` / `he_cod`. -/
theorem def_leafStepCode_cr {W : Set ZFSet.{u}} [TransitiveModel W] {l m : ℕ}
    (_hlm : 0 < l + m) {e_lbl R_C : ZFSet.{u}}
    (he_m : e_lbl ∈ W) (hRC_m : R_C ∈ W)
    (he_cod : ∀ k ∈ ZFSet.omega.{u}, apply e_lbl k ∈ codeLabel (zfNat l))
    (hRC_ev : ∀ s ∈ finSeqs ZFSet.omega.{u}, ∀ y ∈ codeLabel (zfNat l),
      apply R_C (ZFSet.pair s y) ∈ W ∧
      ∃ A ∈ W, HasEval W (cantorRealsIn W) (zfNat (l + m)) (apply R_C (ZFSet.pair s y)) A) :
    Definable2 W fun s C ↦ s ∈ finSeqs ZFSet.omega.{u} ∧ C = leafStepCode W l m e_lbl R_C s := by
  let n := l + m
  have _ : zfNat.{u} l ∈ W := TransitiveModel.trans (M := W) omega_mem (zfNat_mem_omega l)
  have _ : zfNat.{u} 2 ∈ W := TransitiveModel.trans (M := W) omega_mem (zfNat_mem_omega 2)
  have _ : ZFSet.omega.{u} ∈ W := omega_mem
  have _ : finSeqs ZFSet.omega.{u} ∈ W := finSeqs_mem_of_mem omega_mem
  have _ : powersetIn W (codeBase (zfNat n)) ∈ W :=
    powersetIn_mem (codeBase_mem (TransitiveModel.trans (M := W) omega_mem (zfNat_mem_omega n)))
  have _ : emptyCode W n ∈ W := emptyCode_mem n
  have hdu : Definable2 W fun F D ↦ D = unionCode n F := def_unionCode_cr (W := W) n
  have hdpi : Definable3 W fun C₁ C₂ D ↦
      C₁ ⊆ codeBase (zfNat n) ∧ C₂ ⊆ codeBase (zfNat n) ∧ D = pairInterCode W n C₁ C₂ :=
    def_pairInterCode_cr (W := W) n
  have hdcyl : Definable2 W fun y D ↦ D = {ZFSet.pair (∅ : ZFSet.{u}) y} :=
    def_cylOfLabel_cr (W := W)
  have hd : Definable2 W fun s C ↦ s ∈ finSeqs ZFSet.omega.{u} ∧
      ∃ g ∈ W,
        (∀ z ∈ g, ∃ k ∈ ZFSet.omega.{u}, ∃ D ∈ powersetIn W (codeBase (zfNat n)),
          z = ZFSet.pair k D ∧
          ((∃ i ∈ zfNat l, ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
              ∃ y ∈ W, y = apply e_lbl k ∧
              y = ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b)) ∧
              ∃ c1 ∈ W, c1 = apply R_C (ZFSet.pair s y) ∧
              ∃ c2 ∈ W, c2 = {ZFSet.pair (∅ : ZFSet.{u}) y} ∧
              (c1 ⊆ codeBase (zfNat n) ∧ c2 ⊆ codeBase (zfNat n) ∧
                D = pairInterCode W n c1 c2)) ∨
           ((∀ i ∈ zfNat l, ∀ j ∈ ZFSet.omega.{u}, ∀ b ∈ ZFSet.omega.{u},
              ∃ y ∈ W, y = apply e_lbl k ∧
              y ≠ ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b))) ∧
            D = emptyCode W n))) ∧
        (∀ k ∈ ZFSet.omega.{u}, ∀ D ∈ powersetIn W (codeBase (zfNat n)),
          ((∃ i ∈ zfNat l, ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
              ∃ y ∈ W, y = apply e_lbl k ∧
              y = ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b)) ∧
              ∃ c1 ∈ W, c1 = apply R_C (ZFSet.pair s y) ∧
              ∃ c2 ∈ W, c2 = {ZFSet.pair (∅ : ZFSet.{u}) y} ∧
              (c1 ⊆ codeBase (zfNat n) ∧ c2 ⊆ codeBase (zfNat n) ∧
                D = pairInterCode W n c1 c2)) ∨
           ((∀ i ∈ zfNat l, ∀ j ∈ ZFSet.omega.{u}, ∀ b ∈ ZFSet.omega.{u},
              ∃ y ∈ W, y = apply e_lbl k ∧
              y ≠ ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b))) ∧
            D = emptyCode W n)) → ZFSet.pair k D ∈ g) ∧
        C = unionCode n g := by
    zfdef [def_app, app_mem, hdcyl, hdpi, hdu]
  refine hd.of_iff fun ρ hρ ↦ and_congr_right fun hs ↦ ?_
  have hbody : ∀ k ∈ ZFSet.omega.{u}, ∀ D,
      ((∃ i ∈ zfNat l, ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
          ∃ y ∈ W, y = apply e_lbl k ∧
          y = ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b)) ∧
          ∃ c1 ∈ W, c1 = apply R_C (ZFSet.pair (ρ 0) y) ∧
          ∃ c2 ∈ W, c2 = {ZFSet.pair (∅ : ZFSet.{u}) y} ∧
          (c1 ⊆ codeBase (zfNat n) ∧ c2 ⊆ codeBase (zfNat n) ∧
            D = pairInterCode W n c1 c2)) ∨
       ((∀ i ∈ zfNat l, ∀ j ∈ ZFSet.omega.{u}, ∀ b ∈ ZFSet.omega.{u},
          ∃ y ∈ W, y = apply e_lbl k ∧
          y ≠ ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b))) ∧
        D = emptyCode W n)) ↔
      ((∃ i ∈ zfNat l, ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
          apply e_lbl k = ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b)) ∧
          D = pairInterCode W n (apply R_C (ZFSet.pair (ρ 0) (apply e_lbl k)))
            (cylCodeSet i j b)) ∨
       ((∀ i ∈ zfNat l, ∀ j ∈ ZFSet.omega.{u}, ∀ b ∈ ZFSet.omega.{u},
          apply e_lbl k ≠ ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b))) ∧
        D = emptyCode W n)) := fun k hk D ↦
    or_congr
      (exists_congr fun i ↦ and_congr_right fun hi ↦
       exists_congr fun j ↦ and_congr_right fun hj ↦
       exists_congr fun b ↦ and_congr_right fun hb ↦
       ⟨fun ⟨_, _, rfl, hy, _, _, rfl, _, _, hc2, _, _, hD⟩ ↦
          ⟨hy, by have : {ZFSet.pair (∅ : ZFSet.{u}) (apply e_lbl k)} = cylCodeSet i j b := by
                    rw [hy]; rfl
                  exact this ▸ hc2 ▸ hD⟩,
        fun ⟨hy, hD⟩ ↦ by
          have hc1m := (hRC_ev (ρ 0) hs _ (he_cod k hk)).1
          have hc1s := (hRC_ev (ρ 0) hs _ (he_cod k hk)).2.choose_spec.2.1
          have hc2m : cylCodeSet i j b ∈ W := singleton_mem (pair_mem (empty_mem W)
            (pair_mem (TransitiveModel.trans (M := W) omega_mem (zfNat_mem_omega 2))
              (pair_mem (TransitiveModel.trans
                (TransitiveModel.trans (M := W) omega_mem (zfNat_mem_omega l)) hi)
                (pair_mem (TransitiveModel.trans (M := W) omega_mem hj)
                  (TransitiveModel.trans (M := W) omega_mem hb)))))
          have hil : i ∈ zfNat n := by
            obtain ⟨i', rfl⟩ := index_cases hi; exact zfNat_mem_iff.mpr (by omega)
          have hce : cylCodeSet i j b = {ZFSet.pair (∅ : ZFSet.{u}) (apply e_lbl k)} := by
            rw [hy]; rfl
          exact ⟨_, apply_mem he_m (TransitiveModel.trans (M := W) omega_mem hk), rfl, hy,
            _, hc1m, rfl, _, hc2m, hce, hc1s, cylCodeSet_sub hil hj hb, hD⟩⟩)
      (and_congr_left fun _ ↦
        ⟨fun h i hi j hj b hb ↦ let ⟨_, _, rfl, hne⟩ := h i hi j hj b hb; hne,
         fun h i hi j hj b hb ↦
           ⟨_, apply_mem he_m (TransitiveModel.trans (M := W) omega_mem hk), rfl,
            h i hi j hj b hb⟩⟩)
  let g0 := ZFSet.pairSep (fun k D ↦
      (∃ i ∈ zfNat l, ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
        apply e_lbl k = ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b)) ∧
        D = pairInterCode W n (apply R_C (ZFSet.pair (ρ 0) (apply e_lbl k))) (cylCodeSet i j b)) ∨
      ((∀ i ∈ zfNat l, ∀ j ∈ ZFSet.omega.{u}, ∀ b ∈ ZFSet.omega.{u},
        apply e_lbl k ≠ ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b))) ∧
        D = emptyCode W n))
    ZFSet.omega.{u} (powersetIn W (codeBase (zfNat n)))
  have hg0_m : g0 ∈ W := by
    have hdcyl' : Definable2 W fun y D ↦ D = {ZFSet.pair (∅ : ZFSet.{u}) y} :=
      def_cylOfLabel_cr (W := W)
    have hdpi' : Definable3 W fun C₁ C₂ D ↦
        C₁ ⊆ codeBase (zfNat n) ∧ C₂ ⊆ codeBase (zfNat n) ∧ D = pairInterCode W n C₁ C₂ :=
      def_pairInterCode_cr (W := W) n
    have _ : ρ 0 ∈ W := hρ 0
    have h1 : Definable2 W fun k D ↦ k ∈ ZFSet.omega.{u} ∧
        ∃ i ∈ zfNat l, ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
          ∃ y ∈ W, y = apply e_lbl k ∧
          y = ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b)) ∧
          ∃ c1 ∈ W, c1 = apply R_C (ZFSet.pair (ρ 0) y) ∧
          ∃ c2 ∈ W, c2 = {ZFSet.pair (∅ : ZFSet.{u}) y} ∧
          (c1 ⊆ codeBase (zfNat n) ∧ c2 ⊆ codeBase (zfNat n) ∧
            D = pairInterCode W n c1 c2) := by zfdef [def_app, app_mem, hdcyl', hdpi']
    have h2 : Definable2 W fun k D ↦ k ∈ ZFSet.omega.{u} ∧
        (∀ i ∈ zfNat l, ∀ j ∈ ZFSet.omega.{u}, ∀ b ∈ ZFSet.omega.{u},
          ∃ y ∈ W, y = apply e_lbl k ∧
          y ≠ ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b))) ∧
        D = emptyCode W n := by zfdef [def_app, app_mem]
    have heq : g0 = ZFSet.pairSep (fun k D ↦ k ∈ ZFSet.omega.{u} ∧
        ((∃ i ∈ zfNat l, ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
          apply e_lbl k = ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b)) ∧
          D = pairInterCode W n (apply R_C (ZFSet.pair (ρ 0) (apply e_lbl k)))
            (cylCodeSet i j b)) ∨
         ((∀ i ∈ zfNat l, ∀ j ∈ ZFSet.omega.{u}, ∀ b ∈ ZFSet.omega.{u},
          apply e_lbl k ≠ ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b))) ∧
          D = emptyCode W n))) ZFSet.omega.{u} (powersetIn W (codeBase (zfNat n))) :=
      ZFSet.ext fun z ↦ by
        simp only [g0, ZFSet.mem_pairSep]
        exact exists_congr fun k ↦ and_congr_right fun hk ↦
          exists_congr fun D ↦ and_congr_right fun _ ↦
          and_congr_right fun _ ↦ ⟨fun h ↦ ⟨hk, h⟩, (·.2)⟩
    rw [heq]; exact pairSep_mem ((h1.or h2).of_iff fun τ _ ↦ by
      constructor
      · rintro (h | h)
        · exact ⟨h.1, (hbody (τ 0) h.1 (τ 1)).mp (.inl h.2)⟩
        · exact ⟨h.1, (hbody (τ 0) h.1 (τ 1)).mp (.inr h.2)⟩
      · rintro ⟨hk, hb⟩
        exact ((hbody (τ 0) hk (τ 1)).mpr hb).elim (fun h ↦ .inl ⟨hk, h⟩) (fun h ↦ .inr ⟨hk, h⟩))
      omega_mem (powersetIn_mem (codeBase_mem (TransitiveModel.trans (M := W) omega_mem
        (zfNat_mem_omega n))))
  constructor
  · rintro ⟨g, _, h1, h2, hC⟩
    have he : g = g0 := ZFSet.ext fun z ↦
      ⟨fun hz ↦ by
        obtain ⟨k, hk, D, hDp, rfl, hb⟩ := h1 z hz
        exact Filling.pair_mem_pairSep.mpr ⟨hk, hDp, (hbody k hk D).mp hb⟩,
       fun hz ↦ by
        obtain ⟨k, hk, D, hDp, rfl, hb⟩ := ZFSet.mem_pairSep.mp hz
        exact h2 k hk D hDp ((hbody k hk D).mpr hb)⟩
    exact hC.trans (by unfold leafStepCode; dsimp only []; rw [he])
  · intro hC
    exact ⟨g0, hg0_m,
      fun z hz ↦ by
        obtain ⟨k, hk, D, hDp, rfl, hb⟩ := ZFSet.mem_pairSep.mp hz
        exact ⟨k, hk, D, hDp, rfl, (hbody k hk D).mpr hb⟩,
      fun k hk D hDp hb ↦ Filling.pair_mem_pairSep.mpr ⟨hk, hDp, (hbody k hk D).mp hb⟩, hC⟩

/-- Helper: `HasEval`-enriched `IsBorelRecTable`. -/
def IsBorelRecTableEv (W : Set ZFSet.{u}) [TransitiveModel W] (l m : ℕ)
    (α e_α e_lbl R_C R_rk F : ZFSet.{u}) : Prop :=
  IsBorelRecTable W l m α e_α e_lbl R_C R_rk F ∧
  ∀ γ ∈ α, ∀ s ∈ finSeqs ZFSet.omega.{u},
    ∃ A ∈ W, HasEval W (cantorRealsIn W) (zfNat (l + m)) (apply F (ZFSet.pair γ s)) A

/-- Helper: `negStepCode` is `Definable3 W` on `(F, (γ, s), C)` when `F` takes values in
`powersetIn W (codeBase (zfNat (l + m)))`. -/
theorem def_negStepCode_cr {W : Set ZFSet.{u}} [TransitiveModel W] {l m : ℕ}
    {α e_α R_C R_rk : ZFSet.{u}}
    (hα_m : α ∈ W) (heα_m : e_α ∈ W) (hRC_m : R_C ∈ W) (hRrk_m : R_rk ∈ W)
    (_heα_cod : ∀ k ∈ ZFSet.omega.{u}, apply e_α k ∈ α)
    (hRC_0 : ∀ s ∈ finSeqs ZFSet.omega.{u},
      apply R_C (ZFSet.pair s (zfNat 0)) ⊆ codeBase (zfNat (l + m)))
    (hRrk_sub : ∀ s ∈ finSeqs ZFSet.omega.{u}, ∀ k ∈ ZFSet.omega.{u},
      apply R_rk (ZFSet.pair s (apply e_α k)) ⊆ codeBase (zfNat (l + m))) :
    Definable3 W fun F p C ↦
      ∃ γ ∈ α, ∃ s ∈ finSeqs ZFSet.omega.{u}, p = ZFSet.pair γ s ∧
        (∀ β ∈ γ, ∀ t ∈ finSeqs ZFSet.omega.{u},
          apply F (ZFSet.pair β t) ⊆ codeBase (zfNat (l + m))) ∧
        C = negStepCode W l m e_α R_C R_rk F γ s := by
  let n := l + m
  have _ : zfNat.{u} 0 ∈ W := TransitiveModel.trans (M := W) omega_mem (zfNat_mem_omega 0)
  have _ : ZFSet.omega.{u} ∈ W := omega_mem
  have _ : finSeqs ZFSet.omega.{u} ∈ W := finSeqs_mem_of_mem omega_mem
  have _ : codeBase.{u} (zfNat n) ∈ W :=
    codeBase_mem (TransitiveModel.trans (M := W) omega_mem (zfNat_mem_omega n))
  have _ : powersetIn W (codeBase (zfNat n)) ∈ W :=
    powersetIn_mem (codeBase_mem (TransitiveModel.trans (M := W) omega_mem (zfNat_mem_omega n)))
  have _ : emptyCode W n ∈ W := emptyCode_mem n
  have hdn : Definable2 W fun C D ↦ C ⊆ codeBase (zfNat n) ∧ D = negCode C :=
    def_negCode_cr (W := W) n
  have hdu : Definable2 W fun G D ↦ D = unionCode n G := def_unionCode_cr (W := W) n
  have hdpi : Definable3 W fun C₁ C₂ D ↦
      C₁ ⊆ codeBase (zfNat n) ∧ C₂ ⊆ codeBase (zfNat n) ∧ D = pairInterCode W n C₁ C₂ :=
    def_pairInterCode_cr (W := W) n
  have hsn_m : ∀ a ∈ W, ∀ b ∈ W, snocSeq a b ∈ W := fun _ ha _ hb ↦ snocSeq_mem ha hb
  have hd : Definable3 W fun F p C ↦
      ∃ γ ∈ α, ∃ s ∈ finSeqs ZFSet.omega.{u}, p = ZFSet.pair γ s ∧
        (∀ β ∈ γ, ∀ t ∈ finSeqs ZFSet.omega.{u},
          ∀ f1 ∈ W, f1 = apply F (ZFSet.pair β t) → f1 ⊆ codeBase (zfNat n)) ∧
        ∃ g ∈ W,
          (∀ z ∈ g, ∃ k ∈ ZFSet.omega.{u}, ∃ D ∈ powersetIn W (codeBase (zfNat n)),
            z = ZFSet.pair k D ∧
            ((∃ β ∈ γ, β = apply e_α k ∧
                ∃ c1 ∈ W, c1 = apply R_rk (ZFSet.pair (snocSeq s (zfNat 0)) β) ∧
                ∃ f1 ∈ W, f1 = apply F (ZFSet.pair β (snocSeq s (zfNat 0))) ∧
                ∃ n1 ∈ W, (f1 ⊆ codeBase (zfNat n) ∧ n1 = negCode f1) ∧
                (c1 ⊆ codeBase (zfNat n) ∧ n1 ⊆ codeBase (zfNat n) ∧
                  D = pairInterCode W n c1 n1)) ∨
             ((∃ β ∈ W, β = apply e_α k ∧ β ∉ γ) ∧ D = emptyCode W n))) ∧
          (∀ k ∈ ZFSet.omega.{u}, ∀ D ∈ powersetIn W (codeBase (zfNat n)),
            ((∃ β ∈ γ, β = apply e_α k ∧
                ∃ c1 ∈ W, c1 = apply R_rk (ZFSet.pair (snocSeq s (zfNat 0)) β) ∧
                ∃ f1 ∈ W, f1 = apply F (ZFSet.pair β (snocSeq s (zfNat 0))) ∧
                ∃ n1 ∈ W, (f1 ⊆ codeBase (zfNat n) ∧ n1 = negCode f1) ∧
                (c1 ⊆ codeBase (zfNat n) ∧ n1 ⊆ codeBase (zfNat n) ∧
                  D = pairInterCode W n c1 n1)) ∨
             ((∃ β ∈ W, β = apply e_α k ∧ β ∉ γ) ∧ D = emptyCode W n)) →
            ZFSet.pair k D ∈ g) ∧
          ∃ c0 ∈ W, c0 = apply R_C (ZFSet.pair s (zfNat 0)) ∧
          ∃ u ∈ W, u = unionCode n g ∧
          (c0 ⊆ codeBase (zfNat n) ∧ u ⊆ codeBase (zfNat n) ∧
            C = pairInterCode W n c0 u) := by
    zfdef [def_app, app_mem, hdn, hdu, hdpi, CaptureBorelStep.def_snocSeq, hsn_m]
  refine hd.of_iff fun ρ hρ ↦ exists_congr fun γ ↦ and_congr_right fun hγα ↦
    exists_congr fun s ↦ and_congr_right fun hs ↦ and_congr_right fun _ ↦ ?_
  have hγ_m : γ ∈ W := TransitiveModel.trans hα_m hγα
  have hs_m : s ∈ W := TransitiveModel.trans (finSeqs_mem_of_mem omega_mem) hs
  have hs0 : snocSeq s (zfNat 0) ∈ finSeqs ZFSet.omega.{u} :=
    snocSeq_mem_finSeqs hs (zfNat_mem_omega 0)
  have hs0_m : snocSeq s (zfNat 0) ∈ W :=
    snocSeq_mem hs_m (TransitiveModel.trans (M := W) omega_mem (zfNat_mem_omega 0))
  have hF_iff : (∀ β ∈ γ, ∀ t ∈ finSeqs ZFSet.omega.{u},
        ∀ f1 ∈ W, f1 = apply (ρ 0) (ZFSet.pair β t) → f1 ⊆ codeBase (zfNat n)) ↔
      (∀ β ∈ γ, ∀ t ∈ finSeqs ZFSet.omega.{u},
        apply (ρ 0) (ZFSet.pair β t) ⊆ codeBase (zfNat n)) :=
    forall₂_congr fun β hβ ↦ forall₂_congr fun t ht ↦
      ⟨fun h ↦ h _ (apply_mem (hρ 0) (pair_mem (TransitiveModel.trans hγ_m hβ)
          (TransitiveModel.trans (finSeqs_mem_of_mem omega_mem) ht))) rfl,
       fun h _ _ he ↦ he ▸ h⟩
  refine ⟨fun ⟨hFsub', hrest⟩ ↦ ⟨hF_iff.mp hFsub', ?_⟩,
    fun ⟨hFsub, hrest⟩ ↦ ⟨hF_iff.mpr hFsub, ?_⟩⟩
  · have hFsub := hF_iff.mp hFsub'
    rcases hrest with ⟨g, _, h1, h2, c0, _, hc0e, u, _, hue, _, _, hC⟩
    have heq : g = ZFSet.pairSep (fun k D ↦
        (apply e_α k ∈ γ ∧
          D = pairInterCode W n (apply R_rk (ZFSet.pair (snocSeq s (zfNat 0)) (apply e_α k)))
            (negCode (apply (ρ 0) (ZFSet.pair (apply e_α k) (snocSeq s (zfNat 0)))))) ∨
        (apply e_α k ∉ γ ∧ D = emptyCode W n))
      ZFSet.omega.{u} (powersetIn W (codeBase (zfNat n))) := ZFSet.ext fun z ↦ by
      constructor
      · intro hz
        obtain ⟨k, hk, D, hDp, rfl, hb⟩ := h1 z hz
        refine Filling.pair_mem_pairSep.mpr ⟨hk, hDp, ?_⟩
        rcases hb with ⟨β, hβγ, hβe, _, _, rfl, _, _, rfl, _, _, ⟨_, rfl⟩, ⟨_, _, hD⟩⟩ |
          ⟨⟨_, _, rfl, hn⟩, hD⟩
        · exact .inl ⟨hβe ▸ hβγ, hβe ▸ hD⟩
        · exact .inr ⟨hn, hD⟩
      · intro hz
        obtain ⟨k, hk, D, hDp, rfl, hb⟩ := ZFSet.mem_pairSep.mp hz
        refine h2 k hk D hDp ?_
        rcases hb with ⟨hkg, hD⟩ | ⟨hn, hD⟩
        · have hβm := TransitiveModel.trans hγ_m hkg
          exact .inl ⟨apply e_α k, hkg, rfl,
            _, apply_mem hRrk_m (pair_mem hs0_m hβm), rfl,
            _, apply_mem (hρ 0) (pair_mem hβm hs0_m), rfl,
            _, negCode_mem (apply_mem (hρ 0) (pair_mem hβm hs0_m)),
            ⟨hFsub _ hkg _ hs0, rfl⟩,
            ⟨hRrk_sub _ hs0 k hk, negCode_sub (hFsub _ hkg _ hs0), hD⟩⟩
        · exact .inr ⟨⟨apply e_α k,
            apply_mem heα_m (TransitiveModel.trans (M := W) omega_mem hk), rfl, hn⟩, hD⟩
    rw [hc0e, hue, heq] at hC; exact hC
  · have hC := hrest
    let g0 := ZFSet.pairSep (fun k D ↦
        (apply e_α k ∈ γ ∧
          D = pairInterCode W n (apply R_rk (ZFSet.pair (snocSeq s (zfNat 0)) (apply e_α k)))
            (negCode (apply (ρ 0) (ZFSet.pair (apply e_α k) (snocSeq s (zfNat 0)))))) ∨
        (apply e_α k ∉ γ ∧ D = emptyCode W n))
      ZFSet.omega.{u} (powersetIn W (codeBase (zfNat n)))
    have hg0_m : g0 ∈ W := by
      have _ : ρ 0 ∈ W := hρ 0
      have h1 : Definable2 W fun k D ↦ k ∈ ZFSet.omega.{u} ∧
          ∃ β ∈ γ, β = apply e_α k ∧
          ∃ c1 ∈ W, c1 = apply R_rk (ZFSet.pair (snocSeq s (zfNat 0)) β) ∧
          ∃ f1 ∈ W, f1 = apply (ρ 0) (ZFSet.pair β (snocSeq s (zfNat 0))) ∧
          ∃ n1 ∈ W, (f1 ⊆ codeBase (zfNat n) ∧ n1 = negCode f1) ∧
          (c1 ⊆ codeBase (zfNat n) ∧ n1 ⊆ codeBase (zfNat n) ∧
            D = pairInterCode W n c1 n1) := by zfdef [def_app, app_mem, hdn, hdpi]
      have h2 : Definable2 W fun k D ↦ k ∈ ZFSet.omega.{u} ∧
          (∃ β ∈ W, β = apply e_α k ∧ β ∉ γ) ∧ D = emptyCode W n := by
        zfdef [def_app, app_mem]
      have heq : g0 = ZFSet.pairSep (fun k D ↦ k ∈ ZFSet.omega.{u} ∧
          ((apply e_α k ∈ γ ∧
            D = pairInterCode W n (apply R_rk (ZFSet.pair (snocSeq s (zfNat 0)) (apply e_α k)))
              (negCode (apply (ρ 0) (ZFSet.pair (apply e_α k) (snocSeq s (zfNat 0)))))) ∨
           (apply e_α k ∉ γ ∧ D = emptyCode W n)))
        ZFSet.omega.{u} (powersetIn W (codeBase (zfNat n))) := ZFSet.ext fun z ↦ by
        simp only [g0, ZFSet.mem_pairSep]
        exact exists_congr fun k ↦ and_congr_right fun hk ↦
          exists_congr fun D ↦ and_congr_right fun _ ↦
          and_congr_right fun _ ↦ ⟨fun h ↦ ⟨hk, h⟩, (·.2)⟩
      rw [heq]; exact pairSep_mem ((h1.or h2).of_iff fun τ _ ↦ by
        constructor
        · rintro (⟨hk, β, hβγ, hβe, _, _, rfl, _, _, rfl, _, _, ⟨_, rfl⟩, ⟨_, _, hD⟩⟩ |
            ⟨hk, ⟨_, _, rfl, hn⟩, hD⟩)
          · exact ⟨hk, .inl ⟨hβe ▸ hβγ, hβe ▸ hD⟩⟩
          · exact ⟨hk, .inr ⟨hn, hD⟩⟩
        · rintro ⟨hk, ⟨hkg, hD⟩ | ⟨hn, hD⟩⟩
          · have hβm := TransitiveModel.trans hγ_m hkg
            exact .inl ⟨hk, apply e_α (τ 0), hkg, rfl,
              _, apply_mem hRrk_m (pair_mem hs0_m hβm), rfl,
              _, apply_mem (hρ 0) (pair_mem hβm hs0_m), rfl,
              _, negCode_mem (apply_mem (hρ 0) (pair_mem hβm hs0_m)),
              ⟨hFsub _ hkg _ hs0, rfl⟩,
              ⟨hRrk_sub _ hs0 (τ 0) hk, negCode_sub (hFsub _ hkg _ hs0), hD⟩⟩
          · exact .inr ⟨hk, ⟨apply e_α (τ 0),
              apply_mem heα_m (TransitiveModel.trans (M := W) omega_mem hk), rfl, hn⟩, hD⟩)
        omega_mem (powersetIn_mem (codeBase_mem (TransitiveModel.trans (M := W) omega_mem
          (zfNat_mem_omega n))))
    refine ⟨g0, hg0_m, fun z hz ↦ ?_, fun k hk D hDp hb ↦ ?_,
      apply R_C (ZFSet.pair s (zfNat 0)),
      apply_mem hRC_m (pair_mem hs_m
        (TransitiveModel.trans (M := W) omega_mem (zfNat_mem_omega 0))),
      rfl, unionCode n g0, unionCode_mem n hg0_m, rfl, hRC_0 s hs, unionCode_sub, hC⟩
    · obtain ⟨k, hk, D, hDp, rfl, hb⟩ := ZFSet.mem_pairSep.mp hz
      refine ⟨k, hk, D, hDp, rfl, ?_⟩
      rcases hb with ⟨hkg, hD⟩ | ⟨hn, hD⟩
      · have hβm := TransitiveModel.trans hγ_m hkg
        exact .inl ⟨apply e_α k, hkg, rfl,
          _, apply_mem hRrk_m (pair_mem hs0_m hβm), rfl,
          _, apply_mem (hρ 0) (pair_mem hβm hs0_m), rfl,
          _, negCode_mem (apply_mem (hρ 0) (pair_mem hβm hs0_m)),
          ⟨hFsub _ hkg _ hs0, rfl⟩,
          ⟨hRrk_sub _ hs0 k hk, negCode_sub (hFsub _ hkg _ hs0), hD⟩⟩
      · exact .inr ⟨⟨apply e_α k,
          apply_mem heα_m (TransitiveModel.trans (M := W) omega_mem hk), rfl, hn⟩, hD⟩
    · refine Filling.pair_mem_pairSep.mpr ⟨hk, hDp, ?_⟩
      rcases hb with ⟨β, hβγ, hβe, _, _, rfl, _, _, rfl, _, _, ⟨_, rfl⟩, ⟨_, _, hD⟩⟩ |
        ⟨⟨_, _, rfl, hn⟩, hD⟩
      · exact .inl ⟨hβe ▸ hβγ, hβe ▸ hD⟩
      · exact .inr ⟨hn, hD⟩

set_option linter.longDeclaration false in
/-- Helper: `unStepCode` is `Definable3 W` on `(F, (γ, s), C)` when `F` takes values in
`powersetIn W (codeBase (zfNat (l + m)))`. -/
theorem def_unStepCode_cr {W : Set ZFSet.{u}} [TransitiveModel W] {l m : ℕ}
    {α e_α R_C R_rk : ZFSet.{u}}
    (hα_m : α ∈ W) (heα_m : e_α ∈ W) (hRC_m : R_C ∈ W) (hRrk_m : R_rk ∈ W)
    (hRC_1 : ∀ s ∈ finSeqs ZFSet.omega.{u},
      apply R_C (ZFSet.pair s (zfNat 1)) ⊆ codeBase (zfNat (l + m)))
    (hRrk_sub : ∀ s ∈ finSeqs ZFSet.omega.{u}, ∀ k ∈ ZFSet.omega.{u},
      apply R_rk (ZFSet.pair s (apply e_α k)) ⊆ codeBase (zfNat (l + m))) :
    Definable3 W fun F p C ↦
      ∃ γ ∈ α, ∃ s ∈ finSeqs ZFSet.omega.{u}, p = ZFSet.pair γ s ∧
        (∀ β ∈ γ, ∀ t ∈ finSeqs ZFSet.omega.{u},
          apply F (ZFSet.pair β t) ⊆ codeBase (zfNat (l + m))) ∧
        C = unStepCode W l m e_α R_C R_rk F γ s := by
  let n := l + m
  have _ : zfNat.{u} 1 ∈ W := TransitiveModel.trans (M := W) omega_mem (zfNat_mem_omega 1)
  have _ : ZFSet.omega.{u} ∈ W := omega_mem
  have _ : finSeqs ZFSet.omega.{u} ∈ W := finSeqs_mem_of_mem omega_mem
  have _ : codeBase.{u} (zfNat n) ∈ W :=
    codeBase_mem (TransitiveModel.trans (M := W) omega_mem (zfNat_mem_omega n))
  have _ : powersetIn W (codeBase (zfNat n)) ∈ W :=
    powersetIn_mem (codeBase_mem (TransitiveModel.trans (M := W) omega_mem (zfNat_mem_omega n)))
  have _ : emptyCode W n ∈ W := emptyCode_mem n
  have hdu : Definable2 W fun G D ↦ D = unionCode n G := def_unionCode_cr (W := W) n
  have hdpi : Definable3 W fun C₁ C₂ D ↦
      C₁ ⊆ codeBase (zfNat n) ∧ C₂ ⊆ codeBase (zfNat n) ∧ D = pairInterCode W n C₁ C₂ :=
    def_pairInterCode_cr (W := W) n
  have hsn_m : ∀ a ∈ W, ∀ b ∈ W, snocSeq a b ∈ W := fun _ ha _ hb ↦ snocSeq_mem ha hb
  have hd : Definable3 W fun F p C ↦
      ∃ γ ∈ α, ∃ s ∈ finSeqs ZFSet.omega.{u}, p = ZFSet.pair γ s ∧
        (∀ β ∈ γ, ∀ t ∈ finSeqs ZFSet.omega.{u},
          ∀ f1 ∈ W, f1 = apply F (ZFSet.pair β t) → f1 ⊆ codeBase (zfNat n)) ∧
        ∃ g ∈ W,
          (∀ z ∈ g, ∃ k ∈ ZFSet.omega.{u}, ∃ D ∈ powersetIn W (codeBase (zfNat n)),
            z = ZFSet.pair k D ∧
            ∃ h ∈ W,
              (∀ w ∈ h, ∃ j ∈ ZFSet.omega.{u}, ∃ D' ∈ powersetIn W (codeBase (zfNat n)),
                w = ZFSet.pair j D' ∧
                ((∃ β ∈ γ, β = apply e_α j ∧
                    ∃ c1 ∈ W, c1 = apply R_rk (ZFSet.pair (snocSeq s k) β) ∧
                    ∃ f1 ∈ W, f1 = apply F (ZFSet.pair β (snocSeq s k)) ∧
                    (c1 ⊆ codeBase (zfNat n) ∧ f1 ⊆ codeBase (zfNat n) ∧
                      D' = pairInterCode W n c1 f1)) ∨
                 ((∃ β ∈ W, β = apply e_α j ∧ β ∉ γ) ∧ D' = emptyCode W n))) ∧
              (∀ j ∈ ZFSet.omega.{u}, ∀ D' ∈ powersetIn W (codeBase (zfNat n)),
                ((∃ β ∈ γ, β = apply e_α j ∧
                    ∃ c1 ∈ W, c1 = apply R_rk (ZFSet.pair (snocSeq s k) β) ∧
                    ∃ f1 ∈ W, f1 = apply F (ZFSet.pair β (snocSeq s k)) ∧
                    (c1 ⊆ codeBase (zfNat n) ∧ f1 ⊆ codeBase (zfNat n) ∧
                      D' = pairInterCode W n c1 f1)) ∨
                 ((∃ β ∈ W, β = apply e_α j ∧ β ∉ γ) ∧ D' = emptyCode W n)) →
                ZFSet.pair j D' ∈ h) ∧
              D = unionCode n h) ∧
          (∀ k ∈ ZFSet.omega.{u}, ∀ D ∈ powersetIn W (codeBase (zfNat n)),
            (∃ h ∈ W,
              (∀ w ∈ h, ∃ j ∈ ZFSet.omega.{u}, ∃ D' ∈ powersetIn W (codeBase (zfNat n)),
                w = ZFSet.pair j D' ∧
                ((∃ β ∈ γ, β = apply e_α j ∧
                    ∃ c1 ∈ W, c1 = apply R_rk (ZFSet.pair (snocSeq s k) β) ∧
                    ∃ f1 ∈ W, f1 = apply F (ZFSet.pair β (snocSeq s k)) ∧
                    (c1 ⊆ codeBase (zfNat n) ∧ f1 ⊆ codeBase (zfNat n) ∧
                      D' = pairInterCode W n c1 f1)) ∨
                 ((∃ β ∈ W, β = apply e_α j ∧ β ∉ γ) ∧ D' = emptyCode W n))) ∧
              (∀ j ∈ ZFSet.omega.{u}, ∀ D' ∈ powersetIn W (codeBase (zfNat n)),
                ((∃ β ∈ γ, β = apply e_α j ∧
                    ∃ c1 ∈ W, c1 = apply R_rk (ZFSet.pair (snocSeq s k) β) ∧
                    ∃ f1 ∈ W, f1 = apply F (ZFSet.pair β (snocSeq s k)) ∧
                    (c1 ⊆ codeBase (zfNat n) ∧ f1 ⊆ codeBase (zfNat n) ∧
                      D' = pairInterCode W n c1 f1)) ∨
                 ((∃ β ∈ W, β = apply e_α j ∧ β ∉ γ) ∧ D' = emptyCode W n)) →
                ZFSet.pair j D' ∈ h) ∧
              D = unionCode n h) → ZFSet.pair k D ∈ g) ∧
          ∃ c1 ∈ W, c1 = apply R_C (ZFSet.pair s (zfNat 1)) ∧
          ∃ u ∈ W, u = unionCode n g ∧
          (c1 ⊆ codeBase (zfNat n) ∧ u ⊆ codeBase (zfNat n) ∧
            C = pairInterCode W n c1 u) := by
    zfdef [def_app, app_mem, hdu, hdpi, CaptureBorelStep.def_snocSeq, hsn_m]
  refine hd.of_iff fun ρ hρ ↦ exists_congr fun γ ↦ and_congr_right fun hγα ↦
    exists_congr fun s ↦ and_congr_right fun hs ↦ and_congr_right fun _ ↦ ?_
  have hγ_m : γ ∈ W := TransitiveModel.trans hα_m hγα
  have hs_m : s ∈ W := TransitiveModel.trans (finSeqs_mem_of_mem omega_mem) hs
  have hF_iff : (∀ β ∈ γ, ∀ t ∈ finSeqs ZFSet.omega.{u},
        ∀ f1 ∈ W, f1 = apply (ρ 0) (ZFSet.pair β t) → f1 ⊆ codeBase (zfNat n)) ↔
      (∀ β ∈ γ, ∀ t ∈ finSeqs ZFSet.omega.{u},
        apply (ρ 0) (ZFSet.pair β t) ⊆ codeBase (zfNat n)) :=
    forall₂_congr fun β hβ ↦ forall₂_congr fun t ht ↦
      ⟨fun h ↦ h _ (apply_mem (hρ 0) (pair_mem (TransitiveModel.trans hγ_m hβ)
          (TransitiveModel.trans (finSeqs_mem_of_mem omega_mem) ht))) rfl,
       fun h _ _ he ↦ he ▸ h⟩
  let hOf : ZFSet.{u} → ZFSet.{u} := fun k ↦
    ZFSet.pairSep (fun j D' ↦
        (apply e_α j ∈ γ ∧
          D' = pairInterCode W n (apply R_rk (ZFSet.pair (snocSeq s k) (apply e_α j)))
            (apply (ρ 0) (ZFSet.pair (apply e_α j) (snocSeq s k)))) ∨
        (apply e_α j ∉ γ ∧ D' = emptyCode W n))
      ZFSet.omega.{u} (powersetIn W (codeBase (zfNat n)))
  have hinner : ∀ (hFsub : ∀ β ∈ γ, ∀ t ∈ finSeqs ZFSet.omega.{u},
        apply (ρ 0) (ZFSet.pair β t) ⊆ codeBase (zfNat n)),
      ∀ k ∈ ZFSet.omega.{u}, ∀ j ∈ ZFSet.omega.{u}, ∀ D',
        ((∃ β ∈ γ, β = apply e_α j ∧
            ∃ c1 ∈ W, c1 = apply R_rk (ZFSet.pair (snocSeq s k) β) ∧
            ∃ f1 ∈ W, f1 = apply (ρ 0) (ZFSet.pair β (snocSeq s k)) ∧
            (c1 ⊆ codeBase (zfNat n) ∧ f1 ⊆ codeBase (zfNat n) ∧
              D' = pairInterCode W n c1 f1)) ∨
         ((∃ β ∈ W, β = apply e_α j ∧ β ∉ γ) ∧ D' = emptyCode W n)) ↔
        ((apply e_α j ∈ γ ∧
            D' = pairInterCode W n (apply R_rk (ZFSet.pair (snocSeq s k) (apply e_α j)))
              (apply (ρ 0) (ZFSet.pair (apply e_α j) (snocSeq s k)))) ∨
         (apply e_α j ∉ γ ∧ D' = emptyCode W n)) := fun hFsub k hk j hj D' ↦ by
    have hsk : snocSeq s k ∈ finSeqs ZFSet.omega.{u} := snocSeq_mem_finSeqs hs hk
    have hsk_m : snocSeq s k ∈ W := snocSeq_mem hs_m (TransitiveModel.trans (M := W) omega_mem hk)
    exact or_congr
      ⟨fun ⟨β, hβγ, hβe, _, _, rfl, _, _, rfl, _, _, hD'⟩ ↦ ⟨hβe ▸ hβγ, hβe ▸ hD'⟩,
       fun ⟨hjg, hD'⟩ ↦ by
         have hβm := TransitiveModel.trans hγ_m hjg
         exact ⟨apply e_α j, hjg, rfl,
           _, apply_mem hRrk_m (pair_mem hsk_m hβm), rfl,
           _, apply_mem (hρ 0) (pair_mem hβm hsk_m), rfl,
           hRrk_sub _ hsk j hj, hFsub _ hjg _ hsk, hD'⟩⟩
      (and_congr_left fun _ ↦
        ⟨fun ⟨_, _, rfl, hn⟩ ↦ hn,
         fun hn ↦ ⟨apply e_α j, apply_mem heα_m (TransitiveModel.trans (M := W) omega_mem hj),
           rfl, hn⟩⟩)
  have hh_mem : ∀ (hFsub : ∀ β ∈ γ, ∀ t ∈ finSeqs ZFSet.omega.{u},
        apply (ρ 0) (ZFSet.pair β t) ⊆ codeBase (zfNat n)),
      ∀ k ∈ ZFSet.omega.{u}, hOf k ∈ W := fun hFsub k hk ↦ by
    have _ : ρ 0 ∈ W := hρ 0
    have hsk_m : snocSeq s k ∈ W := snocSeq_mem hs_m (TransitiveModel.trans (M := W) omega_mem hk)
    have h1 : Definable2 W fun j D' ↦ j ∈ ZFSet.omega.{u} ∧
        ∃ β ∈ γ, β = apply e_α j ∧
        ∃ c1 ∈ W, c1 = apply R_rk (ZFSet.pair (snocSeq s k) β) ∧
        ∃ f1 ∈ W, f1 = apply (ρ 0) (ZFSet.pair β (snocSeq s k)) ∧
        (c1 ⊆ codeBase (zfNat n) ∧ f1 ⊆ codeBase (zfNat n) ∧
          D' = pairInterCode W n c1 f1) := by zfdef [def_app, app_mem, hdpi]
    have h2 : Definable2 W fun j D' ↦ j ∈ ZFSet.omega.{u} ∧
        (∃ β ∈ W, β = apply e_α j ∧ β ∉ γ) ∧ D' = emptyCode W n := by
      zfdef [def_app, app_mem]
    have heq : hOf k = ZFSet.pairSep (fun j D' ↦ j ∈ ZFSet.omega.{u} ∧
        ((apply e_α j ∈ γ ∧
            D' = pairInterCode W n (apply R_rk (ZFSet.pair (snocSeq s k) (apply e_α j)))
              (apply (ρ 0) (ZFSet.pair (apply e_α j) (snocSeq s k)))) ∨
         (apply e_α j ∉ γ ∧ D' = emptyCode W n)))
      ZFSet.omega.{u} (powersetIn W (codeBase (zfNat n))) := ZFSet.ext fun z ↦ by
      simp only [hOf, ZFSet.mem_pairSep]
      exact exists_congr fun j ↦ and_congr_right fun hj ↦
        exists_congr fun D' ↦ and_congr_right fun _ ↦
        and_congr_right fun _ ↦ ⟨fun h ↦ ⟨hj, h⟩, (·.2)⟩
    rw [heq]; exact pairSep_mem ((h1.or h2).of_iff fun τ _ ↦ by
      constructor
      · rintro (⟨hj, hb⟩ | ⟨hj, hb⟩)
        · exact ⟨hj, (hinner hFsub k hk (τ 0) hj (τ 1)).mp (.inl hb)⟩
        · exact ⟨hj, (hinner hFsub k hk (τ 0) hj (τ 1)).mp (.inr hb)⟩
      · rintro ⟨hj, hb⟩
        exact ((hinner hFsub k hk (τ 0) hj (τ 1)).mpr hb).elim
          (fun h ↦ .inl ⟨hj, h⟩) (fun h ↦ .inr ⟨hj, h⟩))
      omega_mem (powersetIn_mem (codeBase_mem (TransitiveModel.trans (M := W) omega_mem
        (zfNat_mem_omega n))))
  have houter : ∀ (hFsub : ∀ β ∈ γ, ∀ t ∈ finSeqs ZFSet.omega.{u},
        apply (ρ 0) (ZFSet.pair β t) ⊆ codeBase (zfNat n)),
      ∀ k ∈ ZFSet.omega.{u}, ∀ D,
        (∃ h ∈ W,
          (∀ w ∈ h, ∃ j ∈ ZFSet.omega.{u}, ∃ D' ∈ powersetIn W (codeBase (zfNat n)),
            w = ZFSet.pair j D' ∧
            ((∃ β ∈ γ, β = apply e_α j ∧
                ∃ c1 ∈ W, c1 = apply R_rk (ZFSet.pair (snocSeq s k) β) ∧
                ∃ f1 ∈ W, f1 = apply (ρ 0) (ZFSet.pair β (snocSeq s k)) ∧
                (c1 ⊆ codeBase (zfNat n) ∧ f1 ⊆ codeBase (zfNat n) ∧
                  D' = pairInterCode W n c1 f1)) ∨
             ((∃ β ∈ W, β = apply e_α j ∧ β ∉ γ) ∧ D' = emptyCode W n))) ∧
          (∀ j ∈ ZFSet.omega.{u}, ∀ D' ∈ powersetIn W (codeBase (zfNat n)),
            ((∃ β ∈ γ, β = apply e_α j ∧
                ∃ c1 ∈ W, c1 = apply R_rk (ZFSet.pair (snocSeq s k) β) ∧
                ∃ f1 ∈ W, f1 = apply (ρ 0) (ZFSet.pair β (snocSeq s k)) ∧
                (c1 ⊆ codeBase (zfNat n) ∧ f1 ⊆ codeBase (zfNat n) ∧
                  D' = pairInterCode W n c1 f1)) ∨
             ((∃ β ∈ W, β = apply e_α j ∧ β ∉ γ) ∧ D' = emptyCode W n)) →
            ZFSet.pair j D' ∈ h) ∧
          D = unionCode n h) ↔ D = unionCode n (hOf k) := fun hFsub k hk D ↦ by
    constructor
    · rintro ⟨h, _, h1, h2, hD⟩
      have he : h = hOf k := ZFSet.ext fun w ↦
        ⟨fun hw ↦ by
          obtain ⟨j, hj, D', hDp, rfl, hb⟩ := h1 w hw
          exact Filling.pair_mem_pairSep.mpr ⟨hj, hDp, (hinner hFsub k hk j hj D').mp hb⟩,
         fun hw ↦ by
          obtain ⟨j, hj, D', hDp, rfl, hb⟩ := ZFSet.mem_pairSep.mp hw
          exact h2 j hj D' hDp ((hinner hFsub k hk j hj D').mpr hb)⟩
      exact he ▸ hD
    · intro hD
      exact ⟨hOf k, hh_mem hFsub k hk,
        fun w hw ↦ by
          obtain ⟨j, hj, D', hDp, rfl, hb⟩ := ZFSet.mem_pairSep.mp hw
          exact ⟨j, hj, D', hDp, rfl, (hinner hFsub k hk j hj D').mpr hb⟩,
        fun j hj D' hDp hb ↦ Filling.pair_mem_pairSep.mpr
          ⟨hj, hDp, (hinner hFsub k hk j hj D').mp hb⟩, hD⟩
  refine ⟨fun ⟨hFsub', hrest⟩ ↦ ⟨hF_iff.mp hFsub', ?_⟩,
    fun ⟨hFsub, hrest⟩ ↦ ⟨hF_iff.mpr hFsub, ?_⟩⟩
  · have hFsub := hF_iff.mp hFsub'
    rcases hrest with ⟨g, _, h1, h2, c1, _, hc1e, u, _, hue, _, _, hC⟩
    have he : g = ZFSet.pairSep (fun k D ↦ D = unionCode n (hOf k))
        ZFSet.omega.{u} (powersetIn W (codeBase (zfNat n))) := ZFSet.ext fun z ↦
      ⟨fun hz ↦ by
        obtain ⟨k, hk, D, hDp, rfl, hb⟩ := h1 z hz
        exact Filling.pair_mem_pairSep.mpr ⟨hk, hDp, (houter hFsub k hk D).mp hb⟩,
       fun hz ↦ by
        obtain ⟨k, hk, D, hDp, rfl, hb⟩ := ZFSet.mem_pairSep.mp hz
        exact h2 k hk D hDp ((houter hFsub k hk D).mpr hb)⟩
    rw [hc1e, hue, he] at hC; exact hC
  · have hC := hrest
    let g0 := ZFSet.pairSep (fun k D ↦ D = unionCode n (hOf k))
      ZFSet.omega.{u} (powersetIn W (codeBase (zfNat n)))
    have hg0_m : g0 ∈ W := by
      have _ : ρ 0 ∈ W := hρ 0
      have hd_g : Definable2 W fun k D ↦ k ∈ ZFSet.omega.{u} ∧
          ∃ h ∈ W,
            (∀ w ∈ h, ∃ j ∈ ZFSet.omega.{u}, ∃ D' ∈ powersetIn W (codeBase (zfNat n)),
              w = ZFSet.pair j D' ∧
              ((∃ β ∈ γ, β = apply e_α j ∧
                  ∃ c1 ∈ W, c1 = apply R_rk (ZFSet.pair (snocSeq s k) β) ∧
                  ∃ f1 ∈ W, f1 = apply (ρ 0) (ZFSet.pair β (snocSeq s k)) ∧
                  (c1 ⊆ codeBase (zfNat n) ∧ f1 ⊆ codeBase (zfNat n) ∧
                    D' = pairInterCode W n c1 f1)) ∨
               ((∃ β ∈ W, β = apply e_α j ∧ β ∉ γ) ∧ D' = emptyCode W n))) ∧
            (∀ j ∈ ZFSet.omega.{u}, ∀ D' ∈ powersetIn W (codeBase (zfNat n)),
              ((∃ β ∈ γ, β = apply e_α j ∧
                  ∃ c1 ∈ W, c1 = apply R_rk (ZFSet.pair (snocSeq s k) β) ∧
                  ∃ f1 ∈ W, f1 = apply (ρ 0) (ZFSet.pair β (snocSeq s k)) ∧
                  (c1 ⊆ codeBase (zfNat n) ∧ f1 ⊆ codeBase (zfNat n) ∧
                    D' = pairInterCode W n c1 f1)) ∨
               ((∃ β ∈ W, β = apply e_α j ∧ β ∉ γ) ∧ D' = emptyCode W n)) →
              ZFSet.pair j D' ∈ h) ∧
            D = unionCode n h := by
        have hds_cr : Definable3 W fun y s' k' ↦ y = snocSeq s' k' :=
          CaptureBorelStep.def_snocSeq
        have ham_cr : ∀ f ∈ W, ∀ x ∈ W, apply f x ∈ W := fun _ hf _ hx ↦ apply_mem hf hx
        exact (by zfdef [def_app, ham_cr, hdu, hdpi, hds_cr, hsn_m] :
          Definable2 W fun k D ↦ k ∈ ZFSet.omega.{u} ∧
            ∃ h ∈ W,
              (∀ w ∈ h, ∃ j ∈ ZFSet.omega.{u}, ∃ D' ∈ powersetIn W (codeBase (zfNat n)),
                w = ZFSet.pair j D' ∧
                ((∃ β ∈ γ, β = apply e_α j ∧
                    ∃ c1 ∈ W, c1 = apply R_rk (ZFSet.pair (snocSeq s k) β) ∧
                    ∃ f1 ∈ W, f1 = apply (ρ 0) (ZFSet.pair β (snocSeq s k)) ∧
                    (c1 ⊆ codeBase (zfNat n) ∧ f1 ⊆ codeBase (zfNat n) ∧
                      D' = pairInterCode W n c1 f1)) ∨
                 ((∃ β ∈ W, β = apply e_α j ∧ β ∉ γ) ∧ D' = emptyCode W n))) ∧
              (∀ j ∈ ZFSet.omega.{u}, ∀ D' ∈ powersetIn W (codeBase (zfNat n)),
                ((∃ β ∈ γ, β = apply e_α j ∧
                    ∃ c1 ∈ W, c1 = apply R_rk (ZFSet.pair (snocSeq s k) β) ∧
                    ∃ f1 ∈ W, f1 = apply (ρ 0) (ZFSet.pair β (snocSeq s k)) ∧
                    (c1 ⊆ codeBase (zfNat n) ∧ f1 ⊆ codeBase (zfNat n) ∧
                      D' = pairInterCode W n c1 f1)) ∨
                 ((∃ β ∈ W, β = apply e_α j ∧ β ∉ γ) ∧ D' = emptyCode W n)) →
                ZFSet.pair j D' ∈ h) ∧
              D = unionCode n h)
      have heq : g0 = ZFSet.pairSep (fun k D ↦ k ∈ ZFSet.omega.{u} ∧ D = unionCode n (hOf k))
          ZFSet.omega.{u} (powersetIn W (codeBase (zfNat n))) := ZFSet.ext fun z ↦ by
        simp only [g0, ZFSet.mem_pairSep]
        exact exists_congr fun k ↦ and_congr_right fun hk ↦
          exists_congr fun D ↦ and_congr_right fun _ ↦
          and_congr_right fun _ ↦ ⟨fun h ↦ ⟨hk, h⟩, (·.2)⟩
      rw [heq]; exact pairSep_mem (hd_g.of_iff fun τ _ ↦
          and_congr_right fun hk ↦ houter hFsub (τ 0) hk (τ 1))
        omega_mem (powersetIn_mem (codeBase_mem (TransitiveModel.trans (M := W) omega_mem
          (zfNat_mem_omega n))))
    refine ⟨g0, hg0_m,
      fun z hz ↦ by
        obtain ⟨k, hk, D, hDp, rfl, hb⟩ := ZFSet.mem_pairSep.mp hz
        exact ⟨k, hk, D, hDp, rfl, (houter hFsub k hk D).mpr hb⟩,
      fun k hk D hDp hb ↦ Filling.pair_mem_pairSep.mpr
        ⟨hk, hDp, (houter hFsub k hk D).mp hb⟩,
      apply R_C (ZFSet.pair s (zfNat 1)),
      apply_mem hRC_m (pair_mem hs_m
        (TransitiveModel.trans (M := W) omega_mem (zfNat_mem_omega 1))),
      rfl, unionCode n g0, unionCode_mem n hg0_m, rfl, hRC_1 s hs, unionCode_sub, hC⟩

set_option linter.longDeclaration false in
/-- Helper: `borelRecStepCode` is `Definable3 W` on `(F, (γ, s), C)` when `F` takes values in
`powersetIn W (codeBase (zfNat (l + m)))`. -/
theorem def_borelRecStepCode_cr {W : Set ZFSet.{u}} [TransitiveModel W] {l m : ℕ}
    (hlm : 0 < l + m) {α e_α e_lbl R_C R_rk : ZFSet.{u}}
    (hα_m : α ∈ W) (heα_m : e_α ∈ W) (hel_m : e_lbl ∈ W) (hRC_m : R_C ∈ W) (hRrk_m : R_rk ∈ W)
    (heα_cod : ∀ k ∈ ZFSet.omega.{u}, apply e_α k ∈ α)
    (he_cod : ∀ k ∈ ZFSet.omega.{u}, apply e_lbl k ∈ codeLabel (zfNat l))
    (hRC_ev : ∀ s ∈ finSeqs ZFSet.omega.{u}, ∀ y ∈ codeLabel (zfNat l),
      apply R_C (ZFSet.pair s y) ∈ W ∧
      ∃ A ∈ W, HasEval W (cantorRealsIn W) (zfNat (l + m)) (apply R_C (ZFSet.pair s y)) A)
    (hRrk_sub : ∀ s ∈ finSeqs ZFSet.omega.{u}, ∀ k ∈ ZFSet.omega.{u},
      apply R_rk (ZFSet.pair s (apply e_α k)) ⊆ codeBase (zfNat (l + m))) :
    Definable3 W fun F p C ↦
      ∃ γ ∈ α, ∃ s ∈ finSeqs ZFSet.omega.{u}, p = ZFSet.pair γ s ∧
        (∀ β ∈ γ, ∀ t ∈ finSeqs ZFSet.omega.{u},
          apply F (ZFSet.pair β t) ⊆ codeBase (zfNat (l + m))) ∧
        C = borelRecStepCode W l m e_α e_lbl R_C R_rk F γ s := by
  let n := l + m
  have h0l : zfNat.{u} 0 ∈ codeLabel (zfNat l) := ZFSet.mem_union.mpr (.inl (ZFSet.mem_insert _ _))
  have h1l : zfNat.{u} 1 ∈ codeLabel (zfNat l) :=
    ZFSet.mem_union.mpr (.inl (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)))
  have hRC_0 : ∀ s ∈ finSeqs ZFSet.omega.{u},
      apply R_C (ZFSet.pair s (zfNat 0)) ⊆ codeBase (zfNat n) := fun s hs ↦
    (hRC_ev s hs _ h0l).2.choose_spec.2.1
  have hRC_1 : ∀ s ∈ finSeqs ZFSet.omega.{u},
      apply R_C (ZFSet.pair s (zfNat 1)) ⊆ codeBase (zfNat n) := fun s hs ↦
    (hRC_ev s hs _ h1l).2.choose_spec.2.1
  have hdL := def_leafStepCode_cr hlm hel_m hRC_m he_cod hRC_ev
  have hdN := def_negStepCode_cr hα_m heα_m hRC_m hRrk_m heα_cod hRC_0 hRrk_sub
  have hdU := def_unStepCode_cr hα_m heα_m hRC_m hRrk_m hRC_1 hRrk_sub
  have hdpu : Definable3 W fun C₁ C₂ D ↦ D = pairUnionCode W n C₁ C₂ :=
    def_pairUnionCode_cr (W := W) n
  have _ : α ∈ W := hα_m
  have _ : finSeqs ZFSet.omega.{u} ∈ W := finSeqs_mem_of_mem omega_mem
  have hd : Definable3 W fun F p C ↦
      ∃ γ ∈ α, ∃ s ∈ finSeqs ZFSet.omega.{u}, p = ZFSet.pair γ s ∧
        ∃ cL ∈ W, (s ∈ finSeqs ZFSet.omega.{u} ∧ cL = leafStepCode W l m e_lbl R_C s) ∧
        ∃ cN ∈ W, (∃ γ' ∈ α, ∃ s' ∈ finSeqs ZFSet.omega.{u}, p = ZFSet.pair γ' s' ∧
          (∀ β ∈ γ', ∀ t ∈ finSeqs ZFSet.omega.{u},
            apply F (ZFSet.pair β t) ⊆ codeBase (zfNat n)) ∧
          cN = negStepCode W l m e_α R_C R_rk F γ' s') ∧
        ∃ cU ∈ W, (∃ γ' ∈ α, ∃ s' ∈ finSeqs ZFSet.omega.{u}, p = ZFSet.pair γ' s' ∧
          (∀ β ∈ γ', ∀ t ∈ finSeqs ZFSet.omega.{u},
            apply F (ZFSet.pair β t) ⊆ codeBase (zfNat n)) ∧
          cU = unStepCode W l m e_α R_C R_rk F γ' s') ∧
        ∃ cNU ∈ W, cNU = pairUnionCode W n cN cU ∧
        C = pairUnionCode W n cL cNU := by
    zfdef [hdL, hdN, hdU, hdpu]
  refine hd.of_iff fun ρ hρ ↦ exists_congr fun γ ↦ and_congr_right fun hγα ↦
    exists_congr fun s ↦ and_congr_right fun hs ↦ and_congr_right fun hpe ↦ ?_
  constructor
  · rintro ⟨cL, _, ⟨_, rfl⟩, cN, _, ⟨γ₁, _, s₁, _, hp₁, hFsub, rfl⟩,
      cU, _, ⟨γ₂, _, s₂, _, hp₂, _, rfl⟩, cNU, _, rfl, hC⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hpe.symm.trans hp₁)
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hpe.symm.trans hp₂)
    exact ⟨hFsub, hC⟩
  · rintro ⟨hFsub, hC⟩
    have hLm : leafStepCode W l m e_lbl R_C s ∈ W :=
      (hasEval_leafStepCode hlm hel_m hRC_m
        (TransitiveModel.trans (finSeqs_mem_of_mem omega_mem) hs)
        (hRC_ev s hs) he_cod).1
    have hcb_m : codeBase.{u} (zfNat n) ∈ W :=
      codeBase_mem (TransitiveModel.trans (M := W) omega_mem (zfNat_mem_omega n))
    have hγ_m : γ ∈ W := TransitiveModel.trans hα_m hγα
    have hs_m : s ∈ W := TransitiveModel.trans (finSeqs_mem_of_mem omega_mem) hs
    have hNm : negStepCode W l m e_α R_C R_rk (ρ 0) γ s ∈ W := by
      have hs0 := snocSeq_mem_finSeqs hs (zfNat_mem_omega 0)
      have hs0_m : snocSeq s (zfNat 0) ∈ W :=
        snocSeq_mem hs_m (TransitiveModel.trans (M := W) omega_mem (zfNat_mem_omega 0))
      have _ : zfNat.{u} 0 ∈ W := TransitiveModel.trans (M := W) omega_mem (zfNat_mem_omega 0)
      have _ : ZFSet.omega.{u} ∈ W := omega_mem
      have _ : emptyCode W n ∈ W := emptyCode_mem n
      have _ : ρ 0 ∈ W := hρ 0
      have hdn := def_negCode_cr (W := W) n
      have hdpi := def_pairInterCode_cr (W := W) n
      have h1 : Definable2 W fun k D ↦ k ∈ ZFSet.omega.{u} ∧
          ∃ β ∈ γ, β = apply e_α k ∧
          ∃ c1 ∈ W, c1 = apply R_rk (ZFSet.pair (snocSeq s (zfNat 0)) β) ∧
          ∃ f1 ∈ W, f1 = apply (ρ 0) (ZFSet.pair β (snocSeq s (zfNat 0))) ∧
          ∃ n1 ∈ W, (f1 ⊆ codeBase (zfNat n) ∧ n1 = negCode f1) ∧
          (c1 ⊆ codeBase (zfNat n) ∧ n1 ⊆ codeBase (zfNat n) ∧
            D = pairInterCode W n c1 n1) := by zfdef [def_app, app_mem, hdn, hdpi]
      have h2 : Definable2 W fun k D ↦ k ∈ ZFSet.omega.{u} ∧
          (∃ β ∈ W, β = apply e_α k ∧ β ∉ γ) ∧ D = emptyCode W n := by zfdef [def_app, app_mem]
      refine pairInterCode_mem (hRC_ev s hs _ h0l).1 (unionCode_mem n ?_)
      have heq : ZFSet.pairSep (fun k D ↦
            (apply e_α k ∈ γ ∧
              D = pairInterCode W n (apply R_rk (ZFSet.pair (snocSeq s (zfNat 0)) (apply e_α k)))
                (negCode (apply (ρ 0) (ZFSet.pair (apply e_α k) (snocSeq s (zfNat 0)))))) ∨
            (apply e_α k ∉ γ ∧ D = emptyCode W n))
          ZFSet.omega.{u} (powersetIn W (codeBase (zfNat n))) =
        ZFSet.pairSep (fun k D ↦ k ∈ ZFSet.omega.{u} ∧
            ((apply e_α k ∈ γ ∧
              D = pairInterCode W n (apply R_rk (ZFSet.pair (snocSeq s (zfNat 0)) (apply e_α k)))
                (negCode (apply (ρ 0) (ZFSet.pair (apply e_α k) (snocSeq s (zfNat 0)))))) ∨
             (apply e_α k ∉ γ ∧ D = emptyCode W n)))
          ZFSet.omega.{u} (powersetIn W (codeBase (zfNat n))) := by
        ext z; rw [ZFSet.mem_pairSep, ZFSet.mem_pairSep]
        exact exists_congr fun k ↦ and_congr_right fun hk ↦
          exists_congr fun D ↦ and_congr_right fun _ ↦
          and_congr_right fun _ ↦ ⟨fun h ↦ ⟨hk, h⟩, (·.2)⟩
      rw [heq]; exact pairSep_mem ((h1.or h2).of_iff fun τ _ ↦ by
        constructor
        · rintro (⟨hk, β, hβγ, hβe, _, _, rfl, _, _, rfl, _, _, ⟨_, rfl⟩, ⟨_, _, hD⟩⟩ |
            ⟨hk, ⟨_, _, rfl, hn⟩, hD⟩)
          · exact ⟨hk, .inl ⟨hβe ▸ hβγ, hβe ▸ hD⟩⟩
          · exact ⟨hk, .inr ⟨hn, hD⟩⟩
        · rintro ⟨hk, ⟨hkg, hD⟩ | ⟨hn, hD⟩⟩
          · have hβm := TransitiveModel.trans hγ_m hkg
            exact .inl ⟨hk, apply e_α (τ 0), hkg, rfl,
              _, apply_mem hRrk_m (pair_mem hs0_m hβm), rfl,
              _, apply_mem (hρ 0) (pair_mem hβm hs0_m), rfl,
              _, negCode_mem (apply_mem (hρ 0) (pair_mem hβm hs0_m)),
              ⟨hFsub _ hkg _ hs0, rfl⟩,
              ⟨hRrk_sub _ hs0 (τ 0) hk, negCode_sub (hFsub _ hkg _ hs0), hD⟩⟩
          · exact .inr ⟨hk, ⟨apply e_α (τ 0),
              apply_mem heα_m (TransitiveModel.trans (M := W) omega_mem hk), rfl, hn⟩, hD⟩)
        omega_mem (powersetIn_mem hcb_m)
    have hUm : unStepCode W l m e_α R_C R_rk (ρ 0) γ s ∈ W := by
      have _ : ZFSet.omega.{u} ∈ W := omega_mem
      have _ : emptyCode W n ∈ W := emptyCode_mem n
      have _ : ρ 0 ∈ W := hρ 0
      have hdu := def_unionCode_cr (W := W) n
      have hdpi := def_pairInterCode_cr (W := W) n
      have hsn_m : ∀ a ∈ W, ∀ b ∈ W, snocSeq a b ∈ W := fun _ ha _ hb ↦ snocSeq_mem ha hb
      let hOf : ZFSet.{u} → ZFSet.{u} := fun k ↦
        ZFSet.pairSep (fun j D' ↦
            (apply e_α j ∈ γ ∧
              D' = pairInterCode W n (apply R_rk (ZFSet.pair (snocSeq s k) (apply e_α j)))
                (apply (ρ 0) (ZFSet.pair (apply e_α j) (snocSeq s k)))) ∨
            (apply e_α j ∉ γ ∧ D' = emptyCode W n))
          ZFSet.omega.{u} (powersetIn W (codeBase (zfNat n)))
      have hh_m : ∀ k ∈ ZFSet.omega.{u}, hOf k ∈ W := fun k hk ↦ by
        have hsk := snocSeq_mem_finSeqs hs hk
        have hsk_m : snocSeq s k ∈ W :=
          snocSeq_mem hs_m (TransitiveModel.trans (M := W) omega_mem hk)
        have h1 : Definable2 W fun j D' ↦ j ∈ ZFSet.omega.{u} ∧
            ∃ β ∈ γ, β = apply e_α j ∧
            ∃ c1 ∈ W, c1 = apply R_rk (ZFSet.pair (snocSeq s k) β) ∧
            ∃ f1 ∈ W, f1 = apply (ρ 0) (ZFSet.pair β (snocSeq s k)) ∧
            (c1 ⊆ codeBase (zfNat n) ∧ f1 ⊆ codeBase (zfNat n) ∧
              D' = pairInterCode W n c1 f1) := by zfdef [def_app, app_mem, hdpi]
        have h2 : Definable2 W fun j D' ↦ j ∈ ZFSet.omega.{u} ∧
            (∃ β ∈ W, β = apply e_α j ∧ β ∉ γ) ∧ D' = emptyCode W n := by zfdef [def_app, app_mem]
        have heq : hOf k = ZFSet.pairSep (fun j D' ↦ j ∈ ZFSet.omega.{u} ∧
            ((apply e_α j ∈ γ ∧
              D' = pairInterCode W n (apply R_rk (ZFSet.pair (snocSeq s k) (apply e_α j)))
                (apply (ρ 0) (ZFSet.pair (apply e_α j) (snocSeq s k)))) ∨
             (apply e_α j ∉ γ ∧ D' = emptyCode W n)))
          ZFSet.omega.{u} (powersetIn W (codeBase (zfNat n))) := by
          ext z; rw [ZFSet.mem_pairSep, ZFSet.mem_pairSep]
          exact exists_congr fun j ↦ and_congr_right fun hj ↦
            exists_congr fun D' ↦ and_congr_right fun _ ↦
            and_congr_right fun _ ↦ ⟨fun h ↦ ⟨hj, h⟩, (·.2)⟩
        rw [heq]; exact pairSep_mem ((h1.or h2).of_iff fun τ _ ↦ by
          constructor
          · rintro (⟨hj, β, hβγ, hβe, _, _, rfl, _, _, rfl, _, _, hD'⟩ |
              ⟨hj, ⟨_, _, rfl, hn⟩, hD'⟩)
            · exact ⟨hj, .inl ⟨hβe ▸ hβγ, hβe ▸ hD'⟩⟩
            · exact ⟨hj, .inr ⟨hn, hD'⟩⟩
          · rintro ⟨hj, ⟨hjg, hD'⟩ | ⟨hn, hD'⟩⟩
            · have hβm := TransitiveModel.trans hγ_m hjg
              exact .inl ⟨hj, apply e_α (τ 0), hjg, rfl,
                _, apply_mem hRrk_m (pair_mem hsk_m hβm), rfl,
                _, apply_mem (hρ 0) (pair_mem hβm hsk_m), rfl,
                hRrk_sub _ hsk (τ 0) hj, hFsub _ hjg _ hsk, hD'⟩
            · exact .inr ⟨hj, ⟨apply e_α (τ 0),
                apply_mem heα_m (TransitiveModel.trans (M := W) omega_mem hj), rfl, hn⟩, hD'⟩)
          omega_mem (powersetIn_mem hcb_m)
      refine pairInterCode_mem (hRC_ev s hs _ h1l).1 (unionCode_mem n ?_)
      let P_in : ZFSet.{u} → ZFSet.{u} → Prop := fun k h ↦
        (∀ w ∈ h, ∃ j ∈ ZFSet.omega.{u}, ∃ D' ∈ powersetIn W (codeBase (zfNat n)),
          w = ZFSet.pair j D' ∧
          ((∃ β ∈ γ, β = apply e_α j ∧
              ∃ c1 ∈ W, c1 = apply R_rk (ZFSet.pair (snocSeq s k) β) ∧
              ∃ f1 ∈ W, f1 = apply (ρ 0) (ZFSet.pair β (snocSeq s k)) ∧
              (c1 ⊆ codeBase (zfNat n) ∧ f1 ⊆ codeBase (zfNat n) ∧
                D' = pairInterCode W n c1 f1)) ∨
           ((∃ β ∈ W, β = apply e_α j ∧ β ∉ γ) ∧ D' = emptyCode W n))) ∧
        (∀ j ∈ ZFSet.omega.{u}, ∀ D' ∈ powersetIn W (codeBase (zfNat n)),
          ((∃ β ∈ γ, β = apply e_α j ∧
              ∃ c1 ∈ W, c1 = apply R_rk (ZFSet.pair (snocSeq s k) β) ∧
              ∃ f1 ∈ W, f1 = apply (ρ 0) (ZFSet.pair β (snocSeq s k)) ∧
              (c1 ⊆ codeBase (zfNat n) ∧ f1 ⊆ codeBase (zfNat n) ∧
                D' = pairInterCode W n c1 f1)) ∨
           ((∃ β ∈ W, β = apply e_α j ∧ β ∉ γ) ∧ D' = emptyCode W n)) →
          ZFSet.pair j D' ∈ h)
      have hdg : Definable2 W fun k D ↦ k ∈ ZFSet.omega.{u} ∧
          ∃ h ∈ W, P_in k h ∧ D = unionCode n h := by
        have h_pow_m : powersetIn W (codeBase (zfNat n)) ∈ W := powersetIn_mem hcb_m
        have _ := h_pow_m
        have hds_cr : Definable3 W fun y s' k' ↦ y = snocSeq s' k' :=
          CaptureBorelStep.def_snocSeq
        have h_eα_d : Definable2 W fun β j ↦ β = apply e_α j := by
          zfdef [def_app, app_mem]
        have h_rrk_d : Definable3 W fun c1 a β ↦ c1 = apply R_rk (ZFSet.pair a β) := by
          zfdef [def_app, app_mem]
        have h_f_d : Definable3 W fun f1 β a ↦ f1 = apply (ρ 0) (ZFSet.pair β a) := by
          zfdef [def_app, app_mem]
        have h1d : Definable3 W fun k j D' ↦
            ∃ β ∈ γ, β = apply e_α j ∧
            ∃ a ∈ W, a = snocSeq s k ∧
            ∃ c1 ∈ W, c1 = apply R_rk (ZFSet.pair a β) ∧
            ∃ f1 ∈ W, f1 = apply (ρ 0) (ZFSet.pair β a) ∧
            (c1 ⊆ codeBase (zfNat n) ∧ f1 ⊆ codeBase (zfNat n) ∧
              D' = pairInterCode W n c1 f1) := by
          zfdef [h_eα_d, h_rrk_d, h_f_d, hdpi, hds_cr, hsn_m]
        have h1d' : Definable3 W fun k j D' ↦
            ∃ β ∈ γ, β = apply e_α j ∧
            ∃ c1 ∈ W, c1 = apply R_rk (ZFSet.pair (snocSeq s k) β) ∧
            ∃ f1 ∈ W, f1 = apply (ρ 0) (ZFSet.pair β (snocSeq s k)) ∧
            (c1 ⊆ codeBase (zfNat n) ∧ f1 ⊆ codeBase (zfNat n) ∧
              D' = pairInterCode W n c1 f1) :=
          h1d.of_iff fun τ hτ ↦ exists_congr fun β ↦ and_congr_right fun _ ↦
            and_congr_right fun _ ↦
            ⟨fun ⟨_, _, he, rest⟩ ↦ he ▸ rest,
             fun rest ↦ ⟨snocSeq s (τ 0), snocSeq_mem hs_m (hτ 0), rfl, rest⟩⟩
        have h2d : Definable2 W fun j D' ↦
            (∃ β ∈ W, β = apply e_α j ∧ β ∉ γ) ∧ D' = emptyCode W n := by
          zfdef [h_eα_d]
        have hinner_d : Definable2 W P_in := by
          dsimp only [P_in]; zfdef [h1d', h2d]
        zfdef [hinner_d, hdu]
      have hiff : ∀ k ∈ ZFSet.omega.{u}, ∀ D,
          (∃ h ∈ W,
            (∀ w ∈ h, ∃ j ∈ ZFSet.omega.{u}, ∃ D' ∈ powersetIn W (codeBase (zfNat n)),
              w = ZFSet.pair j D' ∧
              ((∃ β ∈ γ, β = apply e_α j ∧
                  ∃ c1 ∈ W, c1 = apply R_rk (ZFSet.pair (snocSeq s k) β) ∧
                  ∃ f1 ∈ W, f1 = apply (ρ 0) (ZFSet.pair β (snocSeq s k)) ∧
                  (c1 ⊆ codeBase (zfNat n) ∧ f1 ⊆ codeBase (zfNat n) ∧
                    D' = pairInterCode W n c1 f1)) ∨
               ((∃ β ∈ W, β = apply e_α j ∧ β ∉ γ) ∧ D' = emptyCode W n))) ∧
            (∀ j ∈ ZFSet.omega.{u}, ∀ D' ∈ powersetIn W (codeBase (zfNat n)),
              ((∃ β ∈ γ, β = apply e_α j ∧
                  ∃ c1 ∈ W, c1 = apply R_rk (ZFSet.pair (snocSeq s k) β) ∧
                  ∃ f1 ∈ W, f1 = apply (ρ 0) (ZFSet.pair β (snocSeq s k)) ∧
                  (c1 ⊆ codeBase (zfNat n) ∧ f1 ⊆ codeBase (zfNat n) ∧
                    D' = pairInterCode W n c1 f1)) ∨
               ((∃ β ∈ W, β = apply e_α j ∧ β ∉ γ) ∧ D' = emptyCode W n)) →
              ZFSet.pair j D' ∈ h) ∧
            D = unionCode n h) ↔ D = unionCode n (hOf k) := fun k hk D ↦ by
        have hsk := snocSeq_mem_finSeqs hs hk
        have hsk_m : snocSeq s k ∈ W :=
          snocSeq_mem hs_m (TransitiveModel.trans (M := W) omega_mem hk)
        have hbi : ∀ j ∈ ZFSet.omega.{u}, ∀ D',
            ((∃ β ∈ γ, β = apply e_α j ∧
                ∃ c1 ∈ W, c1 = apply R_rk (ZFSet.pair (snocSeq s k) β) ∧
                ∃ f1 ∈ W, f1 = apply (ρ 0) (ZFSet.pair β (snocSeq s k)) ∧
                (c1 ⊆ codeBase (zfNat n) ∧ f1 ⊆ codeBase (zfNat n) ∧
                  D' = pairInterCode W n c1 f1)) ∨
             ((∃ β ∈ W, β = apply e_α j ∧ β ∉ γ) ∧ D' = emptyCode W n)) ↔
            ((apply e_α j ∈ γ ∧
                D' = pairInterCode W n (apply R_rk (ZFSet.pair (snocSeq s k) (apply e_α j)))
                  (apply (ρ 0) (ZFSet.pair (apply e_α j) (snocSeq s k)))) ∨
             (apply e_α j ∉ γ ∧ D' = emptyCode W n)) := fun j hj D' ↦
          or_congr
            ⟨fun ⟨β, hβγ, hβe, _, _, rfl, _, _, rfl, _, _, hD'⟩ ↦ ⟨hβe ▸ hβγ, hβe ▸ hD'⟩,
             fun ⟨hjg, hD'⟩ ↦ by
               have hβm := TransitiveModel.trans hγ_m hjg
               exact ⟨apply e_α j, hjg, rfl,
                 _, apply_mem hRrk_m (pair_mem hsk_m hβm), rfl,
                 _, apply_mem (hρ 0) (pair_mem hβm hsk_m), rfl,
                 hRrk_sub _ hsk j hj, hFsub _ hjg _ hsk, hD'⟩⟩
            (and_congr_left fun _ ↦
              ⟨fun ⟨_, _, rfl, hn⟩ ↦ hn,
               fun hn ↦ ⟨apply e_α j,
                 apply_mem heα_m (TransitiveModel.trans (M := W) omega_mem hj), rfl, hn⟩⟩)
        constructor
        · rintro ⟨h, _, h1, h2, hD⟩
          have he : h = hOf k := ZFSet.ext fun w ↦
            ⟨fun hw ↦ by
              obtain ⟨j, hj, D', hDp, rfl, hb⟩ := h1 w hw
              exact Filling.pair_mem_pairSep.mpr ⟨hj, hDp, (hbi j hj D').mp hb⟩,
             fun hw ↦ by
              obtain ⟨j, hj, D', hDp, rfl, hb⟩ := ZFSet.mem_pairSep.mp hw
              exact h2 j hj D' hDp ((hbi j hj D').mpr hb)⟩
          exact he ▸ hD
        · intro hD
          exact ⟨hOf k, hh_m k hk,
            fun w hw ↦ by
              obtain ⟨j, hj, D', hDp, rfl, hb⟩ := ZFSet.mem_pairSep.mp hw
              exact ⟨j, hj, D', hDp, rfl, (hbi j hj D').mpr hb⟩,
            fun j hj D' hDp hb ↦ Filling.pair_mem_pairSep.mpr ⟨hj, hDp, (hbi j hj D').mp hb⟩, hD⟩
      have heq_g : ZFSet.pairSep (fun k D ↦ D = unionCode n (hOf k))
          ZFSet.omega.{u} (powersetIn W (codeBase (zfNat n))) =
        ZFSet.pairSep (fun k D ↦ k ∈ ZFSet.omega.{u} ∧ D = unionCode n (hOf k))
          ZFSet.omega.{u} (powersetIn W (codeBase (zfNat n))) := by
        ext z; rw [ZFSet.mem_pairSep, ZFSet.mem_pairSep]
        exact exists_congr fun k ↦ and_congr_right fun hk ↦
          exists_congr fun D ↦ and_congr_right fun _ ↦
          and_congr_right fun _ ↦ ⟨fun h ↦ ⟨hk, h⟩, (·.2)⟩
      exact heq_g ▸ pairSep_mem (hdg.of_iff fun τ _ ↦
        and_congr_right fun hk ↦
          (exists_congr fun h ↦ and_congr_right fun _ ↦ by
            dsimp only [P_in]; exact and_assoc).trans (hiff (τ 0) hk (τ 1)))
        omega_mem (powersetIn_mem hcb_m)
    exact ⟨leafStepCode W l m e_lbl R_C s, hLm, ⟨hs, rfl⟩,
      negStepCode W l m e_α R_C R_rk (ρ 0) γ s, hNm, ⟨γ, hγα, s, hs, hpe, hFsub, rfl⟩,
      unStepCode W l m e_α R_C R_rk (ρ 0) γ s, hUm, ⟨γ, hγα, s, hs, hpe, hFsub, rfl⟩,
      pairUnionCode W n (negStepCode W l m e_α R_C R_rk (ρ 0) γ s)
        (unStepCode W l m e_α R_C R_rk (ρ 0) γ s), pairUnionCode_mem hNm hUm, rfl, hC⟩

set_option linter.longDeclaration false in
/-- Transfinite recursion existence (and `HasEval`) of `IsBorelRecTable` on an ordinal `α ∈ W`. -/
theorem exists_borelRecTable {W : Set ZFSet.{u}} [TransitiveModel W] {l m : ℕ}
    (hlm : 0 < l + m) {α e_α e_lbl R_C R_rk : ZFSet.{u}}
    (hα_m : α ∈ W) (hα_o : α.IsOrdinal)
    (heα_m : e_α ∈ W) (hel_m : e_lbl ∈ W) (hRC_m : R_C ∈ W) (hRrk_m : R_rk ∈ W)
    (heα_cod : ∀ k ∈ ZFSet.omega.{u}, apply e_α k ∈ α)
    (he_cod : ∀ k ∈ ZFSet.omega.{u}, apply e_lbl k ∈ codeLabel (zfNat l))
    (hRC_ev : ∀ s ∈ finSeqs ZFSet.omega.{u}, ∀ y ∈ codeLabel (zfNat l),
      apply R_C (ZFSet.pair s y) ∈ W ∧
      ∃ A ∈ W, HasEval W (cantorRealsIn W) (zfNat (l + m)) (apply R_C (ZFSet.pair s y)) A)
    (hRrk_ev : ∀ s ∈ finSeqs ZFSet.omega.{u}, ∀ k ∈ ZFSet.omega.{u}, apply e_α k ∈ α →
      apply R_rk (ZFSet.pair s (apply e_α k)) ∈ W ∧
      ∃ A ∈ W, HasEval W (cantorRealsIn W) (zfNat (l + m))
        (apply R_rk (ZFSet.pair s (apply e_α k))) A) :
    ∃ F ∈ W, IsBorelRecTable W l m α e_α e_lbl R_C R_rk F ∧
      ∀ γ ∈ α, ∀ s ∈ finSeqs ZFSet.omega.{u},
        apply F (ZFSet.pair γ s) ∈ W ∧
        ∃ A ∈ W, HasEval W (cantorRealsIn W) (zfNat (l + m)) (apply F (ZFSet.pair γ s)) A := by
  let n := l + m
  let P := powersetIn W (codeBase (zfNat n))
  have hcb_m : codeBase.{u} (zfNat n) ∈ W :=
    codeBase_mem (TransitiveModel.trans (M := W) omega_mem (zfNat_mem_omega n))
  have hPm : P ∈ W := powersetIn_mem hcb_m
  have hfs_m : finSeqs ZFSet.omega.{u} ∈ W := finSeqs_mem_of_mem omega_mem
  have hRrk_sub : ∀ s ∈ finSeqs ZFSet.omega.{u}, ∀ k ∈ ZFSet.omega.{u},
      apply R_rk (ZFSet.pair s (apply e_α k)) ⊆ codeBase (zfNat n) := fun s hs k hk ↦
    (hRrk_ev s hs k hk (heα_cod k hk)).2.choose_spec.2.1
  have hstep_def := def_borelRecStepCode_cr hlm hα_m heα_m hel_m hRC_m hRrk_m
    heα_cod he_cod hRC_ev hRrk_sub
  have hrec : ∀ β, β ∈ W → β.IsOrdinal → β ⊆ α →
      ∃ F ∈ W, IsBorelRecTable W l m β e_α e_lbl R_C R_rk F ∧
        ∀ γ ∈ β, ∀ s ∈ finSeqs ZFSet.omega.{u},
          apply F (ZFSet.pair γ s) ∈ W ∧
          ∃ A ∈ W, HasEval W (cantorRealsIn W) (zfNat n) (apply F (ZFSet.pair γ s)) A := by
    intro β
    induction β using ZFSet.inductionOn with
    | h β ih =>
      intro hβm hβo hβsub
      have hdom_m : ZFSet.prod β (finSeqs ZFSet.omega.{u}) ∈ W := prod_mem hβm hfs_m
      have hF_is_def : Definable2 W fun γ G ↦
          γ ∈ β ∧ (∀ z ∈ G, ∃ δ ∈ γ, ∃ t ∈ finSeqs ZFSet.omega.{u}, ∃ D ∈ P,
            z = ZFSet.pair (ZFSet.pair δ t) D) ∧
          (∀ δ ∈ γ, ∀ t ∈ finSeqs ZFSet.omega.{u}, ∃ D ∈ P, ZFSet.pair (ZFSet.pair δ t) D ∈ G ∧
            ∀ D' ∈ P, ZFSet.pair (ZFSet.pair δ t) D' ∈ G → D' = D) ∧
          ∀ δ ∈ γ, ∀ t ∈ finSeqs ZFSet.omega.{u},
            ∃ D ∈ W, D = apply G (ZFSet.pair δ t) ∧
              ∃ δ' ∈ α, ∃ t' ∈ finSeqs ZFSet.omega.{u}, ZFSet.pair δ t = ZFSet.pair δ' t' ∧
                (∀ η ∈ δ', ∀ u ∈ finSeqs ZFSet.omega.{u},
                  apply G (ZFSet.pair η u) ⊆ codeBase (zfNat n)) ∧
                D = borelRecStepCode W l m e_α e_lbl R_C R_rk G δ' t' := by
        zfdef [def_app, app_mem, hstep_def]
      let pred : ZFSet.{u} → ZFSet.{u} → Prop := fun p C ↦
        ∃ γ ∈ β, ∃ s ∈ finSeqs ZFSet.omega.{u}, p = ZFSet.pair γ s ∧
          ∃ G ∈ W, IsBorelRecTable W l m γ e_α e_lbl R_C R_rk G ∧
            C = borelRecStepCode W l m e_α e_lbl R_C R_rk G γ s
      let F := ZFSet.pairSep pred (ZFSet.prod β (finSeqs ZFSet.omega.{u})) P
      have hFm : F ∈ W := by
        have hd : Definable2 W fun p C ↦
            ∃ γ ∈ β, ∃ s ∈ finSeqs ZFSet.omega.{u}, p = ZFSet.pair γ s ∧
              ∃ G ∈ W, (γ ∈ β ∧ (∀ z ∈ G, ∃ δ ∈ γ, ∃ t ∈ finSeqs ZFSet.omega.{u}, ∃ D ∈ P,
                z = ZFSet.pair (ZFSet.pair δ t) D) ∧
                (∀ δ ∈ γ, ∀ t ∈ finSeqs ZFSet.omega.{u}, ∃ D ∈ P,
                  ZFSet.pair (ZFSet.pair δ t) D ∈ G ∧
                  ∀ D' ∈ P, ZFSet.pair (ZFSet.pair δ t) D' ∈ G → D' = D) ∧
                ∀ δ ∈ γ, ∀ t ∈ finSeqs ZFSet.omega.{u},
                  ∃ D ∈ W, D = apply G (ZFSet.pair δ t) ∧
                    ∃ δ' ∈ α, ∃ t' ∈ finSeqs ZFSet.omega.{u}, ZFSet.pair δ t = ZFSet.pair δ' t' ∧
                      (∀ η ∈ δ', ∀ u ∈ finSeqs ZFSet.omega.{u},
                        apply G (ZFSet.pair η u) ⊆ codeBase (zfNat n)) ∧
                      D = borelRecStepCode W l m e_α e_lbl R_C R_rk G δ' t') ∧
                ∃ γ' ∈ α, ∃ s' ∈ finSeqs ZFSet.omega.{u}, p = ZFSet.pair γ' s' ∧
                  (∀ η ∈ γ', ∀ u ∈ finSeqs ZFSet.omega.{u},
                    apply G (ZFSet.pair η u) ⊆ codeBase (zfNat n)) ∧
                  C = borelRecStepCode W l m e_α e_lbl R_C R_rk G γ' s' := by
          zfdef [hF_is_def, hstep_def]
        have htable_iff : ∀ γ ∈ β, ∀ G ∈ W,
            ((γ ∈ β ∧ (∀ z ∈ G, ∃ δ ∈ γ, ∃ t ∈ finSeqs ZFSet.omega.{u}, ∃ D ∈ P,
                z = ZFSet.pair (ZFSet.pair δ t) D) ∧
              (∀ δ ∈ γ, ∀ t ∈ finSeqs ZFSet.omega.{u}, ∃ D ∈ P,
                ZFSet.pair (ZFSet.pair δ t) D ∈ G ∧
                ∀ D' ∈ P, ZFSet.pair (ZFSet.pair δ t) D' ∈ G → D' = D) ∧
              ∀ δ ∈ γ, ∀ t ∈ finSeqs ZFSet.omega.{u},
                ∃ D ∈ W, D = apply G (ZFSet.pair δ t) ∧
                  ∃ δ' ∈ α, ∃ t' ∈ finSeqs ZFSet.omega.{u}, ZFSet.pair δ t = ZFSet.pair δ' t' ∧
                    (∀ η ∈ δ', ∀ u ∈ finSeqs ZFSet.omega.{u},
                      apply G (ZFSet.pair η u) ⊆ codeBase (zfNat n)) ∧
                    D = borelRecStepCode W l m e_α e_lbl R_C R_rk G δ' t') ↔
             IsBorelRecTable W l m γ e_α e_lbl R_C R_rk G) := fun γ hγ G hGm ↦ by
          have hγ_o := hβo.mem hγ
          have hγ_sub : γ ⊆ α := fun δ hδ ↦ hβsub (hβo.isTransitive _ hγ hδ)
          constructor
          · rintro ⟨_, h1, h2, h3⟩
            have hGf : ZFSet.IsFunc (ZFSet.prod γ (finSeqs ZFSet.omega.{u})) P G :=
              ⟨fun z hz ↦ by
                obtain ⟨δ, hδ, t, ht, D, hDp, rfl⟩ := h1 z hz
                exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hδ, ht⟩, hDp⟩,
               fun p hp ↦ by
                obtain ⟨δ, hδ, t, ht, rfl⟩ := ZFSet.mem_prod.mp hp
                obtain ⟨D, hDp, hm, hu⟩ := h2 δ hδ t ht
                exact ⟨D, hm, fun D' hm' ↦ by
                  obtain ⟨_, _, _, _, D'', hD''p, he⟩ := h1 _ hm'
                  exact hu D' ((ZFSet.pair_inj.mp he).2 ▸ hD''p) hm'⟩⟩
            exact ⟨hGf, fun δ hδ t ht ↦ by
              obtain ⟨_, _, rfl, δ', _, t', _, hp, _, he⟩ := h3 δ hδ t ht
              obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
              exact he⟩
          · rintro ⟨hGf, heq⟩
            refine ⟨hγ,
              fun z hz ↦ by
                obtain ⟨p, hp, D, hDp, rfl⟩ := ZFSet.mem_prod.mp (hGf.1 hz)
                obtain ⟨δ, hδ, t, ht, rfl⟩ := ZFSet.mem_prod.mp hp
                exact ⟨δ, hδ, t, ht, D, hDp, rfl⟩,
              fun δ hδ t ht ↦ by
                obtain ⟨D, hm, hu⟩ := hGf.2 (ZFSet.pair δ t) (ZFSet.pair_mem_prod.mpr ⟨hδ, ht⟩)
                exact ⟨D, (ZFSet.pair_mem_prod.mp (hGf.1 hm)).2, hm, fun D' _ hm' ↦ hu D' hm'⟩,
              fun δ hδ t ht ↦ by
                have hdm := TransitiveModel.trans (TransitiveModel.trans hβm hγ) hδ
                have htm := TransitiveModel.trans hfs_m ht
                exact ⟨apply G (ZFSet.pair δ t), apply_mem hGm (pair_mem hdm htm), rfl,
                  δ, hγ_sub hδ, t, ht, rfl,
                  fun η hη u hu ↦ (mem_powersetIn hcb_m).mp
                    (apply_mem_codomain hGf (ZFSet.pair_mem_prod.mpr
                      ⟨hγ_o.isTransitive _ hδ hη, hu⟩)) |>.2,
                  heq δ hδ t ht⟩⟩
        have hF_eq : F = ZFSet.pairSep (fun p C ↦
            ∃ γ ∈ β, ∃ s ∈ finSeqs ZFSet.omega.{u}, p = ZFSet.pair γ s ∧
              ∃ G ∈ W, (γ ∈ β ∧ (∀ z ∈ G, ∃ δ ∈ γ, ∃ t ∈ finSeqs ZFSet.omega.{u}, ∃ D ∈ P,
                z = ZFSet.pair (ZFSet.pair δ t) D) ∧
                (∀ δ ∈ γ, ∀ t ∈ finSeqs ZFSet.omega.{u}, ∃ D ∈ P,
                  ZFSet.pair (ZFSet.pair δ t) D ∈ G ∧
                  ∀ D' ∈ P, ZFSet.pair (ZFSet.pair δ t) D' ∈ G → D' = D) ∧
                ∀ δ ∈ γ, ∀ t ∈ finSeqs ZFSet.omega.{u},
                  ∃ D ∈ W, D = apply G (ZFSet.pair δ t) ∧
                    ∃ δ' ∈ α, ∃ t' ∈ finSeqs ZFSet.omega.{u}, ZFSet.pair δ t = ZFSet.pair δ' t' ∧
                      (∀ η ∈ δ', ∀ u ∈ finSeqs ZFSet.omega.{u},
                        apply G (ZFSet.pair η u) ⊆ codeBase (zfNat n)) ∧
                      D = borelRecStepCode W l m e_α e_lbl R_C R_rk G δ' t') ∧
                ∃ γ' ∈ α, ∃ s' ∈ finSeqs ZFSet.omega.{u}, p = ZFSet.pair γ' s' ∧
                  (∀ η ∈ γ', ∀ u ∈ finSeqs ZFSet.omega.{u},
                    apply G (ZFSet.pair η u) ⊆ codeBase (zfNat n)) ∧
                  C = borelRecStepCode W l m e_α e_lbl R_C R_rk G γ' s')
            (ZFSet.prod β (finSeqs ZFSet.omega.{u})) P := by
          ext z; rw [ZFSet.mem_pairSep, ZFSet.mem_pairSep]
          refine exists_congr fun p ↦ and_congr_right fun _ ↦
            exists_congr fun C ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦
            exists_congr fun γ ↦ and_congr_right fun hγ ↦
            exists_congr fun s ↦ and_congr_right fun hs ↦ and_congr_right fun hpe ↦
            exists_congr fun G ↦ and_congr_right fun hGm ↦
            ⟨fun ⟨hGt, hC⟩ ↦ ⟨(htable_iff γ hγ G hGm).mpr hGt, γ, hβsub hγ, s, hs, hpe,
                fun η hη u hu ↦ ((mem_powersetIn hcb_m).mp
                  (apply_mem_codomain hGt.1 (ZFSet.pair_mem_prod.mpr ⟨hη, hu⟩))).2, hC⟩,
             fun ⟨hGt', γ', _, s', _, hp', _, hC⟩ ↦ by
              obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hpe.symm.trans hp')
              exact ⟨(htable_iff γ hγ G hGm).mp hGt', hC⟩⟩
        exact hF_eq ▸ pairSep_mem hd hdom_m hPm
      have hFf : ZFSet.IsFunc (ZFSet.prod β (finSeqs ZFSet.omega.{u})) P F :=
        ⟨Filling.pairSep_subset, fun p hp ↦ by
          obtain ⟨γ, hγ, s, hs, rfl⟩ := ZFSet.mem_prod.mp hp
          obtain ⟨G, hGm, hGt, hGev⟩ := ih γ hγ (TransitiveModel.trans hβm hγ) (hβo.mem hγ)
            (fun δ hδ ↦ hβsub (hβo.isTransitive _ hγ hδ))
          have hst := hasEval_borelRecStepCode hlm heα_m hel_m hRC_m hRrk_m hGm
            (TransitiveModel.trans hβm hγ)
            (TransitiveModel.trans hfs_m hs) he_cod (hRC_ev s hs)
            (fun k hk j hj hjg ↦ hRrk_ev (snocSeq s k) (snocSeq_mem_finSeqs hs hk) j hj
              (hα_o.isTransitive _ (hβsub hγ) hjg))
            (fun k hk j hj hjg ↦ hGev (apply e_α j) hjg (snocSeq s k) (snocSeq_mem_finSeqs hs hk))
          refine ⟨borelRecStepCode W l m e_α e_lbl R_C R_rk G γ s,
            Filling.pair_mem_pairSep.mpr
              ⟨hp, (mem_powersetIn hcb_m).mpr ⟨hst.1, pairUnionCode_sub⟩,
               γ, hγ, s, hs, rfl, G, hGm, hGt, rfl⟩,
            fun C' hC' ↦ ?_⟩
          obtain ⟨γ', hγ', s', hs', hp', G', _, hG't, rfl⟩ :=
            (Filling.pair_mem_pairSep.mp hC').2.2
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
          exact borelRecStepCode_congr hs' fun k _ hkg j hj ↦
            borelRecTable_eq_of_sub (hβo.mem hγ') (hβo.mem hγ') hG't hGt
              (apply e_α k) hkg hkg (snocSeq s j) (snocSeq_mem_finSeqs hs' hj)⟩
      have hF_tab : IsBorelRecTable W l m β e_α e_lbl R_C R_rk F :=
        ⟨hFf, fun γ hγ s hs ↦ by
          obtain ⟨C, hCm, _⟩ := hFf.2 (ZFSet.pair γ s) (ZFSet.pair_mem_prod.mpr ⟨hγ, hs⟩)
          have hCe : apply F (ZFSet.pair γ s) = C := apply_eq_of_mem (isFunction_of_isFunc hFf) hCm
          obtain ⟨γ', hγ', s', hs', hp', G, _, hGt, hCeq⟩ :=
            (Filling.pair_mem_pairSep.mp hCm).2.2
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
          rw [hCe, hCeq]
          refine borelRecStepCode_congr hs' fun k _ hkg j hj ↦ ?_
          have hδβ : apply e_α k ∈ β := hβo.isTransitive _ hγ' hkg
          have htj := snocSeq_mem_finSeqs hs' hj
          obtain ⟨D, hDm, _⟩ := hFf.2 (ZFSet.pair (apply e_α k) (snocSeq s j))
            (ZFSet.pair_mem_prod.mpr ⟨hδβ, htj⟩)
          have hDe := apply_eq_of_mem (isFunction_of_isFunc hFf) hDm
          obtain ⟨δ', _, t', _, hp'', G', _, hG't, hDeq⟩ :=
            (Filling.pair_mem_pairSep.mp hDm).2.2
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp''
          rw [hDe, hDeq, hGt.2 (apply e_α k) hkg (snocSeq s j) htj]
          exact (borelRecStepCode_congr htj fun k' _ hk' j' hj' ↦
            borelRecTable_eq_of_sub (hβo.mem hδβ) (hβo.mem hγ') hG't hGt
              (apply e_α k') hk' (hβo.mem hγ' |>.isTransitive _ hkg hk')
              (snocSeq (snocSeq s j) j') (snocSeq_mem_finSeqs htj hj')).symm⟩
      have hF_ev : ∀ γ ∈ β, ∀ s ∈ finSeqs ZFSet.omega.{u},
          apply F (ZFSet.pair γ s) ∈ W ∧
          ∃ A ∈ W, HasEval W (cantorRealsIn W) (zfNat n) (apply F (ZFSet.pair γ s)) A := by
        intro γ
        induction γ using ZFSet.inductionOn with
        | h γ ihγ =>
          intro hγ s hs
          rw [hF_tab.2 γ hγ s hs]
          obtain ⟨hm, hev, _⟩ := hasEval_borelRecStepCode hlm heα_m hel_m hRC_m hRrk_m hFm
            (TransitiveModel.trans hβm hγ) (TransitiveModel.trans hfs_m hs) he_cod (hRC_ev s hs)
            (fun k hk j hj hjg ↦ hRrk_ev (snocSeq s k) (snocSeq_mem_finSeqs hs hk) j hj
              (hα_o.isTransitive _ (hβsub hγ) hjg))
            (fun k hk j hj hjg ↦ ihγ (apply e_α j) hjg (hβo.isTransitive _ hγ hjg)
              (snocSeq s k) (snocSeq_mem_finSeqs hs hk))
          exact ⟨hm, hev⟩
      exact ⟨F, hFm, hF_tab, hF_ev⟩
  exact hrec α hα_m hα_o (fun _ h ↦ h)

/-! ### 4. Soundness of `IsBorelRecTable` against `IsBorelEvalData` -/

/-- Soundness of `IsBorelRecTable` against `IsBorelEvalData` in any outer transitive model
`W' ⊇ W`, proved by transfinite induction on the rank ordinal `γ ∈ α`. -/
theorem borelRecTable_sound {W W' : Set ZFSet.{u}} [TransitiveModel W] [TransitiveModel W']
    (hWW' : W ⊆ W') {l m : ℕ} (hlm : 0 < l + m)
    {α e_α e_lbl R_C R_rk F X C D rk E B_set z : ZFSet.{u}}
    (hα_m : α ∈ W) (hα_o : α.IsOrdinal)
    (heα_m : e_α ∈ W) (hel_m : e_lbl ∈ W) (hRC_m : R_C ∈ W) (hRrk_m : R_rk ∈ W) (hF_m : F ∈ W)
    (heα_surj : ∀ β ∈ α, ∃ k ∈ ZFSet.omega.{u}, apply e_α k = β)
    (hel_surj : ∀ y ∈ codeLabel (zfNat l), ∃ k ∈ ZFSet.omega.{u}, apply e_lbl k = y)
    (he_cod : ∀ k ∈ ZFSet.omega.{u}, apply e_lbl k ∈ codeLabel (zfNat l))
    (hRC_ev : ∀ s ∈ finSeqs ZFSet.omega.{u}, ∀ y ∈ codeLabel (zfNat l),
      apply R_C (ZFSet.pair s y) ∈ W ∧
      ∃ A ∈ W, HasEval W (cantorRealsIn W) (zfNat (l + m)) (apply R_C (ZFSet.pair s y)) A)
    (hRrk_ev : ∀ s ∈ finSeqs ZFSet.omega.{u}, ∀ k ∈ ZFSet.omega.{u}, apply e_α k ∈ α →
      apply R_rk (ZFSet.pair s (apply e_α k)) ∈ W ∧
      ∃ A ∈ W, HasEval W (cantorRealsIn W) (zfNat (l + m))
        (apply R_rk (ZFSet.pair s (apply e_α k))) A)
    (hF_tab : IsBorelRecTable W l m α e_α e_lbl R_C R_rk F)
    (hF_ev : ∀ γ ∈ α, ∀ s ∈ finSeqs ZFSet.omega.{u},
      apply F (ZFSet.pair γ s) ∈ W ∧
      ∃ A ∈ W, HasEval W (cantorRealsIn W) (zfNat (l + m)) (apply F (ZFSet.pair γ s)) A)
    (hX_sub : X ⊆ cantorRealsIn W')
    (hz_cr : z ∈ tuples W' (cantorRealsIn W') (zfNat (l + m)))
    (hzk_X : takeFirst l m z ∈ tuples W' X (zfNat l))
    (hzk_eq : ∀ i : Fin l, apply (takeFirst l m z) (zfNat i.val) = apply z (zfNat i.val))
    (hBD : IsBorelEvalData (W := W') l X C D rk E B_set α)
    (hRC_snd : ∀ s ∈ finSeqs ZFSet.omega.{u}, ∀ y ∈ codeLabel (zfNat l),
      evalCodeOn W' (l + m) (apply R_C (ZFSet.pair s y)) z ↔ ZFSet.pair s y ∈ C)
    (hRrk_snd : ∀ s ∈ finSeqs ZFSet.omega.{u}, ∀ k ∈ ZFSet.omega.{u}, apply e_α k ∈ α →
      (evalCodeOn W' (l + m) (apply R_rk (ZFSet.pair s (apply e_α k))) z ↔
        ZFSet.pair s (apply e_α k) ∈ rk)) :
    ∀ γ ∈ α, ∀ s ∈ D, ZFSet.pair s γ ∈ rk →
      (evalCodeOn W' (l + m) (apply F (ZFSet.pair γ s)) z ↔
        ZFSet.pair s (takeFirst l m z) ∈ E) := by
  have hfs_m : finSeqs ZFSet.omega.{u} ∈ W := finSeqs_mem_of_mem omega_mem
  have _ := hX_sub
  have hdet := hBD.2.2.2.1
  have hrkf := hBD.2.2.2.2.1
  intro γ
  induction γ using ZFSet.inductionOn with
  | h γ ih =>
    intro hγ s hsD hsrk
    have hs : s ∈ finSeqs ZFSet.omega.{u} := hBD.2.1 hsD
    have hst := (hasEval_borelRecStepCode hlm heα_m hel_m hRC_m hRrk_m hF_m
      (TransitiveModel.trans hα_m hγ) (TransitiveModel.trans hfs_m hs) he_cod (hRC_ev s hs)
      (fun k hk j hj hjg ↦ hRrk_ev (snocSeq s k) (snocSeq_mem_finSeqs hs hk) j hj
        (hα_o.isTransitive _ hγ hjg))
      (fun k hk j hj hjg ↦ hF_ev (apply e_α j) (hα_o.isTransitive _ hγ hjg)
        (snocSeq s k) (snocSeq_mem_finSeqs hs hk))).2.2 W' hWW' z hz_cr
    have hl_st := (hasEval_leafStepCode hlm hel_m hRC_m (TransitiveModel.trans hfs_m hs)
      (hRC_ev s hs) he_cod).2.2 W' hWW' z hz_cr
    have h0l : zfNat.{u} 0 ∈ codeLabel (zfNat l) :=
      ZFSet.mem_union.mpr (.inl (ZFSet.mem_insert _ _))
    have h1l : zfNat.{u} 1 ∈ codeLabel (zfNat l) :=
      ZFSet.mem_union.mpr (.inl (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)))
    have hn_st := (hasEval_negStepCode hlm heα_m hRC_m hRrk_m hF_m
      (TransitiveModel.trans hα_m hγ) (TransitiveModel.trans hfs_m hs) (hRC_ev s hs _ h0l)
      (fun k hk hkg ↦ hRrk_ev (snocSeq s (zfNat 0)) (snocSeq_mem_finSeqs hs (zfNat_mem_omega 0))
        k hk (hα_o.isTransitive _ hγ hkg))
      (fun k hk hkg ↦ hF_ev (apply e_α k) (hα_o.isTransitive _ hγ hkg)
        (snocSeq s (zfNat 0)) (snocSeq_mem_finSeqs hs (zfNat_mem_omega 0)))).2.2 W' hWW' z hz_cr
    have hu_st := (hasEval_unStepCode hlm heα_m hRC_m hRrk_m hF_m
      (TransitiveModel.trans hα_m hγ) (TransitiveModel.trans hfs_m hs) (hRC_ev s hs _ h1l)
      (fun k hk j hj hjg ↦ hRrk_ev (snocSeq s k) (snocSeq_mem_finSeqs hs hk)
        j hj (hα_o.isTransitive _ hγ hjg))
      (fun k hk j hj hjg ↦ hF_ev (apply e_α j) (hα_o.isTransitive _ hγ hjg)
        (snocSeq s k) (snocSeq_mem_finSeqs hs hk))).2.2 W' hWW' z hz_cr
    rw [hF_tab.2 γ hγ s hs, hst, hl_st, hn_st, hu_st]
    have h0ne1 : zfNat.{u} 0 ≠ zfNat.{u} 1 := fun h ↦ by
      have := zfNat_injective h; omega
    have h0ne2 : ∀ a, zfNat.{u} 0 ≠ ZFSet.pair (zfNat 2) a := fun a h ↦ by
      have hm : ({zfNat.{u} 2} : ZFSet.{u}) ∈ ZFSet.pair (zfNat.{u} 2) a :=
        ZFSet.mem_pair.mpr (.inl rfl)
      rw [← h] at hm; exact ZFSet.notMem_empty _ hm
    have h1ne2 : ∀ a, zfNat.{u} 1 ≠ ZFSet.pair (zfNat 2) a := fun a h ↦ by
      have h1 : zfNat.{u} 1 = {∅} := rfl
      have hm : ({zfNat.{u} 2} : ZFSet.{u}) ∈ ZFSet.pair (zfNat.{u} 2) a :=
        ZFSet.mem_pair.mpr (.inl rfl)
      rw [← h, h1, ZFSet.mem_singleton] at hm
      have h2m : zfNat.{u} 2 ∈ ({zfNat.{u} 2} : ZFSet.{u}) := ZFSet.mem_singleton.mpr rfl
      rw [hm] at h2m; exact ZFSet.notMem_empty _ h2m
    rcases hBD.2.2.2.2.2.2.1 s hsD with
      ⟨i, hi, j, hj, b, hb, hsC, heval⟩ |
      ⟨hsC, hsnD, ⟨γ₀, _, γ', hγ'g, hsγ0, hsnrk⟩, heval⟩ |
      ⟨hsC, hall, heval⟩
    · have hyl : ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b)) ∈ codeLabel (zfNat l) :=
        ZFSet.mem_union.mpr (.inr (ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
          ⟨zfNat_mem_omega 2, ZFSet.pair_mem_prod.mpr ⟨hi, ZFSet.pair_mem_prod.mpr ⟨hj, hb⟩⟩⟩,
          i, hi, j, hj, b, hb, rfl⟩))
      have hn0 : ¬ evalCodeOn W' (l + m) (apply R_C (ZFSet.pair s (zfNat 0))) z := fun h ↦
        h0ne2 _ (hdet s _ _ ((hRC_snd s hs _ h0l).mp h) hsC)
      have hn1 : ¬ evalCodeOn W' (l + m) (apply R_C (ZFSet.pair s (zfNat 1))) z := fun h ↦
        h1ne2 _ (hdet s _ _ ((hRC_snd s hs _ h1l).mp h) hsC)
      rw [show (∃ k ∈ ZFSet.omega.{u}, ∃ i' ∈ zfNat l, ∃ j' ∈ ZFSet.omega.{u},
            ∃ b' ∈ ZFSet.omega.{u},
            apply e_lbl k = ZFSet.pair (zfNat 2) (ZFSet.pair i' (ZFSet.pair j' b')) ∧
            evalCodeOn W' (l + m) (apply R_C (ZFSet.pair s (apply e_lbl k))) z ∧
            apply (apply z i') j' = b') ∨ _ ∨ _ ↔ apply (apply z i) j = b by
        constructor
        · rintro (⟨k, hk, i', hi', j', hj', b', hb', hke, hrc, happ⟩ | ⟨h, _⟩ | ⟨h, _⟩)
          · have hye := hdet s _ _ ((hRC_snd s hs _ (he_cod k hk)).mp hrc) hsC
            rw [hke] at hye
            obtain ⟨_, hp1⟩ := ZFSet.pair_inj.mp hye
            obtain ⟨rfl, hp2⟩ := ZFSet.pair_inj.mp hp1
            obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2
            exact happ
          · exact (hn0 h).elim
          · exact (hn1 h).elim
        · intro happ
          obtain ⟨k, hk, hke⟩ := hel_surj _ hyl
          exact .inl ⟨k, hk, i, hi, j, hj, b, hb, hke,
            (hRC_snd s hs _ (hke.symm ▸ hyl)).mpr (hke.symm ▸ hsC), happ⟩]
      rw [heval _ hzk_X]
      obtain ⟨i', rfl⟩ := index_cases hi
      rw [hzk_eq i']
    · have hγ0_eq : γ₀ = γ := apply_eq_of_mem (isFunction_of_isFunc hrkf) hsγ0 |>.symm.trans
        (apply_eq_of_mem (isFunction_of_isFunc hrkf) hsrk)
      subst hγ0_eq
      have hnl : ¬ ∃ k ∈ ZFSet.omega.{u}, ∃ i' ∈ zfNat l, ∃ j' ∈ ZFSet.omega.{u},
          ∃ b' ∈ ZFSet.omega.{u},
          apply e_lbl k = ZFSet.pair (zfNat 2) (ZFSet.pair i' (ZFSet.pair j' b')) ∧
          evalCodeOn W' (l + m) (apply R_C (ZFSet.pair s (apply e_lbl k))) z ∧
          apply (apply z i') j' = b' := fun ⟨k, hk, _, _, _, _, _, _, hke, hrc, _⟩ ↦
        h0ne2 _ (hdet s _ _ hsC (hke ▸ (hRC_snd s hs _ (he_cod k hk)).mp hrc))
      have hn1 : ¬ evalCodeOn W' (l + m) (apply R_C (ZFSet.pair s (zfNat 1))) z := fun h ↦
        h0ne1 (hdet s _ _ hsC ((hRC_snd s hs _ h1l).mp h))
      have hs0 := snocSeq_mem_finSeqs hs (zfNat_mem_omega 0)
      have hγ'_α : γ' ∈ α := hα_o.isTransitive _ hγ hγ'g
      rw [heval _ hzk_X]
      constructor
      · rintro (hlf | ⟨_, k, hk, hkg, hrkk, hnf⟩ | ⟨h1, _⟩)
        · exact (hnl hlf).elim
        · have heq : apply e_α k = γ' :=
            (apply_eq_of_mem (isFunction_of_isFunc hrkf)
              ((hRrk_snd _ hs0 k hk (hα_o.isTransitive _ hγ hkg)).mp hrkk)).symm.trans
            (apply_eq_of_mem (isFunction_of_isFunc hrkf) hsnrk)
          intro hm
          exact hnf (by
            rw [heq]; exact (ih γ' hγ'g hγ'_α (snocSeq s (zfNat 0)) hsnD hsnrk).mpr hm)
        · exact (hn1 h1).elim
      · intro hnm
        obtain ⟨k, hk, hke⟩ := heα_surj γ' hγ'_α
        refine .inr (.inl ⟨(hRC_snd s hs _ h0l).mpr hsC, k, hk, hke.symm ▸ hγ'g,
          (hRrk_snd _ hs0 k hk (hke.symm ▸ hγ'_α)).mpr (hke.symm ▸ hsnrk), ?_⟩)
        intro hev
        exact hnm ((ih γ' hγ'g hγ'_α (snocSeq s (zfNat 0)) hsnD hsnrk).mp (by rwa [hke] at hev))
    · have hnl : ¬ ∃ k ∈ ZFSet.omega.{u}, ∃ i' ∈ zfNat l, ∃ j' ∈ ZFSet.omega.{u},
          ∃ b' ∈ ZFSet.omega.{u},
          apply e_lbl k = ZFSet.pair (zfNat 2) (ZFSet.pair i' (ZFSet.pair j' b')) ∧
          evalCodeOn W' (l + m) (apply R_C (ZFSet.pair s (apply e_lbl k))) z ∧
          apply (apply z i') j' = b' := fun ⟨k, hk, _, _, _, _, _, _, hke, hrc, _⟩ ↦
        h1ne2 _ (hdet s _ _ hsC (hke ▸ (hRC_snd s hs _ (he_cod k hk)).mp hrc))
      have hn0 : ¬ evalCodeOn W' (l + m) (apply R_C (ZFSet.pair s (zfNat 0))) z := fun h ↦
        h0ne1 (hdet s _ _ ((hRC_snd s hs _ h0l).mp h) hsC)
      rw [heval _ hzk_X]
      constructor
      · rintro (hlf | ⟨h0, _⟩ | ⟨_, k, hk, j, hj, hjg, hrkj, hfj⟩)
        · exact (hnl hlf).elim
        · exact (hn0 h0).elim
        · obtain ⟨hsnD, γ₀, _, γ', hγ'g, hsγ0, hsnrk⟩ := hall k hk
          have hγ0_eq : γ₀ = γ := (apply_eq_of_mem (isFunction_of_isFunc hrkf) hsγ0).symm.trans
            (apply_eq_of_mem (isFunction_of_isFunc hrkf) hsrk)
          subst hγ0_eq
          have hsn := snocSeq_mem_finSeqs hs hk
          have heq : apply e_α j = γ' :=
            (apply_eq_of_mem (isFunction_of_isFunc hrkf)
              ((hRrk_snd _ hsn j hj (hα_o.isTransitive _ hγ hjg)).mp hrkj)).symm.trans
            (apply_eq_of_mem (isFunction_of_isFunc hrkf) hsnrk)
          have hγ'_α : γ' ∈ α := hα_o.isTransitive _ hγ hγ'g
          exact ⟨k, hk, (ih γ' hγ'g hγ'_α (snocSeq s k) hsnD hsnrk).mp (by rwa [heq] at hfj)⟩
      · rintro ⟨k, hk, hmem⟩
        obtain ⟨hsnD, γ₀, _, γ', hγ'g, hsγ0, hsnrk⟩ := hall k hk
        have hγ0_eq : γ₀ = γ := (apply_eq_of_mem (isFunction_of_isFunc hrkf) hsγ0).symm.trans
          (apply_eq_of_mem (isFunction_of_isFunc hrkf) hsrk)
        subst hγ0_eq
        have hsn := snocSeq_mem_finSeqs hs hk
        have hγ'_α : γ' ∈ α := hα_o.isTransitive _ hγ hγ'g
        obtain ⟨j, hj, hje⟩ := heα_surj γ' hγ'_α
        refine .inr (.inr ⟨(hRC_snd s hs _ h1l).mpr hsC, k, hk, j, hj, hje.symm ▸ hγ'g,
          (hRrk_snd _ hsn j hj (hje.symm ▸ hγ'_α)).mpr (hje.symm ▸ hsnrk), ?_⟩)
        exact (by rw [hje]; exact (ih γ' hγ'g hγ'_α (snocSeq s k) hsnD hsnrk).mpr hmem)

/-! ### 5. `readMemEntry` and `readMemTable` -/

/-- Code evaluating membership of `u` in `val G_m σ` via a countable enumeration `e_raw` of
`σ_raw ⊆ U × B` and `G_val` from `read_countable_set_name_all`. -/
def readMemEntry (W : Set ZFSet.{u}) [TransitiveModel W] (l m : ℕ)
    (B G_val e_raw u : ZFSet.{u}) : ZFSet.{u} :=
  unionCode (l + m) (ZFSet.pairSep (fun k C ↦
      (∃ q ∈ B, apply e_raw k = ZFSet.pair u q ∧
        C = padLeftCode l m (ZFSet.sep (fun w ↦ ZFSet.pair q w ∈ G_val)
          (codeBase (zfNat m)))) ∨
      ((∀ q ∈ B, apply e_raw k ≠ ZFSet.pair u q) ∧ C = emptyCode W (l + m)))
    ZFSet.omega.{u} (powersetIn W (codeBase (zfNat (l + m)))))

/-- Table mapping every `u ∈ U` to `readMemEntry W l m B G_val e_raw u`. -/
def readMemTable (W : Set ZFSet.{u}) [TransitiveModel W] (l m : ℕ)
    (B G_val e_raw U : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pairSep (fun u C ↦ C = readMemEntry W l m B G_val e_raw u)
    U (powersetIn W (codeBase (zfNat (l + m))))

/-- `readMemEntry` is a subset of `codeBase (zfNat (l + m))`. -/
theorem readMemEntry_sub {W : Set ZFSet.{u}} [TransitiveModel W] {l m : ℕ}
    {B G_val e_raw u : ZFSet.{u}} :
    readMemEntry W l m B G_val e_raw u ⊆ codeBase (zfNat (l + m)) :=
  unionCode_sub

/-- `readMemEntry` membership, `HasEval`, and outer-model `evalCodeOn` characterization. -/
theorem hasEval_readMemEntry {W : Set ZFSet.{u}} [TransitiveModel W] {l m : ℕ}
    (hlm : 0 < l + m) {B G_val e_raw u : ZFSet.{u}}
    (hBm : B ∈ W) (hGm : G_val ∈ W) (her_m : e_raw ∈ W) (hum : u ∈ W)
    (hGq_ev : ∀ q ∈ B,
      let Cq := ZFSet.sep (fun w ↦ ZFSet.pair q w ∈ G_val) (codeBase (zfNat m))
      Cq ∈ W ∧ ∃ A ∈ W, HasEval W (cantorRealsIn W) (zfNat m) Cq A) :
    readMemEntry W l m B G_val e_raw u ∈ W ∧
    (∃ A ∈ W, HasEval W (cantorRealsIn W) (zfNat (l + m))
      (readMemEntry W l m B G_val e_raw u) A) ∧
    ∀ (W' : Set ZFSet.{u}) [TransitiveModel W'], W ⊆ W' →
      ∀ z ∈ tuples W' (cantorRealsIn W') (zfNat l),
      ∀ x ∈ tuples W' (cantorRealsIn W') (zfNat m),
        evalCodeOn W' (l + m) (readMemEntry W l m B G_val e_raw u) (concatTuple l m z x) ↔
          ∃ k ∈ ZFSet.omega.{u}, ∃ q ∈ B, apply e_raw k = ZFSet.pair u q ∧
            evalCodeOn W' m (ZFSet.sep (fun w ↦ ZFSet.pair q w ∈ G_val)
              (codeBase (zfNat m))) x := by
  let n := l + m
  have hcb_m : codeBase.{u} (zfNat n) ∈ W :=
    codeBase_mem (TransitiveModel.trans (M := W) omega_mem (zfNat_mem_omega n))
  have hcbm_m : codeBase.{u} (zfNat m) ∈ W :=
    codeBase_mem (TransitiveModel.trans (M := W) omega_mem (zfNat_mem_omega m))
  let g := ZFSet.pairSep (fun k C ↦
      (∃ q ∈ B, apply e_raw k = ZFSet.pair u q ∧
        C = padLeftCode l m (ZFSet.sep (fun w ↦ ZFSet.pair q w ∈ G_val)
          (codeBase (zfNat m)))) ∨
      ((∀ q ∈ B, apply e_raw k ≠ ZFSet.pair u q) ∧ C = emptyCode W n))
    ZFSet.omega.{u} (powersetIn W (codeBase (zfNat n)))
  have hgm : g ∈ W := by
    have _ := hBm; have _ := hGm; have _ := her_m; have _ := hum
    have _ : codeBase.{u} (zfNat m) ∈ W := hcbm_m
    have _ : emptyCode W n ∈ W := emptyCode_mem n
    have _ : ZFSet.omega.{u} ∈ W := omega_mem
    have hdp := def_eq_padLeftCode (V := W) l m
    have hsep_d : Definable2 W fun Cq q ↦
        Cq = ZFSet.sep (fun w ↦ ZFSet.pair q w ∈ G_val) (codeBase (zfNat m)) := by
      have hd : Definable2 W fun Cq q ↦ ∀ w ∈ W,
          w ∈ Cq ↔ w ∈ codeBase (zfNat m) ∧ ZFSet.pair q w ∈ G_val := by zfdef
      exact hd.of_iff fun τ hτ ↦
        ⟨fun h ↦ ZFSet.ext fun w ↦
           ⟨fun hw ↦ ZFSet.mem_sep.mpr ((h w (TransitiveModel.trans (hτ 0) hw)).mp hw),
            fun hw ↦ (h w (TransitiveModel.trans hcbm_m (ZFSet.mem_sep.mp hw).1)).mpr
              (ZFSet.mem_sep.mp hw)⟩,
         fun he w _ ↦ he ▸ ZFSet.mem_sep⟩
    have h1 : Definable2 W fun k C ↦ k ∈ ZFSet.omega.{u} ∧
        ∃ q ∈ B, apply e_raw k = ZFSet.pair u q ∧
        ∃ Cq ∈ W, Cq = ZFSet.sep (fun w ↦ ZFSet.pair q w ∈ G_val) (codeBase (zfNat m)) ∧
          C = padLeftCode l m Cq := by zfdef [def_app, app_mem, hdp, hsep_d]
    have h2 : Definable2 W fun k C ↦ k ∈ ZFSet.omega.{u} ∧
        (∀ q ∈ B, apply e_raw k ≠ ZFSet.pair u q) ∧ C = emptyCode W n := by
      zfdef [def_app, app_mem]
    have heq : g = ZFSet.pairSep (fun k C ↦ k ∈ ZFSet.omega.{u} ∧
        ((∃ q ∈ B, apply e_raw k = ZFSet.pair u q ∧
            C = padLeftCode l m (ZFSet.sep (fun w ↦ ZFSet.pair q w ∈ G_val)
              (codeBase (zfNat m)))) ∨
         ((∀ q ∈ B, apply e_raw k ≠ ZFSet.pair u q) ∧ C = emptyCode W n)))
      ZFSet.omega.{u} (powersetIn W (codeBase (zfNat n))) := by
      ext z; rw [ZFSet.mem_pairSep, ZFSet.mem_pairSep]
      exact exists_congr fun k ↦ and_congr_right fun hk ↦
        exists_congr fun C ↦ and_congr_right fun _ ↦
        and_congr_right fun _ ↦ ⟨fun h ↦ ⟨hk, h⟩, (·.2)⟩
    rw [heq]; exact pairSep_mem ((h1.or h2).of_iff fun τ hτ ↦ by
      constructor
      · rintro (⟨hk, q, hq, he, _, _, hCq, hC⟩ | ⟨hk, hne, hC⟩)
        · exact ⟨hk, .inl ⟨q, hq, he, hCq ▸ hC⟩⟩
        · exact ⟨hk, .inr ⟨hne, hC⟩⟩
      · rintro ⟨hk, ⟨q, hq, he, hC⟩ | ⟨hne, hC⟩⟩
        · exact .inl ⟨hk, q, hq, he, _, (hGq_ev q hq).1, rfl, hC⟩
        · exact .inr ⟨hk, hne, hC⟩) omega_mem (powersetIn_mem hcb_m)
  have hgf : IsFunction g := ⟨fun z hz ↦ by
      obtain ⟨_, _, _, _, rfl, _⟩ := ZFSet.mem_pairSep.mp hz; exact ⟨_, _, rfl⟩,
    fun _ _ _ h1 h2 ↦ by
      rcases (Filling.pair_mem_pairSep.mp h1).2.2 with ⟨q1, _, he1, hC1⟩ | ⟨hn1, hC1⟩ <;>
      rcases (Filling.pair_mem_pairSep.mp h2).2.2 with ⟨q2, hq2, he2, hC2⟩ | ⟨hn2, hC2⟩
      · obtain ⟨_, rfl⟩ := ZFSet.pair_inj.mp (he1.symm.trans he2); rw [hC1, hC2]
      · exact (hn2 q1 (by assumption) he1).elim
      · exact (hn1 q2 hq2 he2).elim
      · rw [hC1, hC2]⟩
  have hg_ev : ∀ k ∈ ZFSet.omega.{u},
      ∃ A ∈ W, HasEval W (cantorRealsIn W) (zfNat n) (apply g k) A ∧
        ∀ (W' : Set ZFSet.{u}) [TransitiveModel W'], W ⊆ W' →
          ∀ z ∈ tuples W' (cantorRealsIn W') (zfNat l),
          ∀ x ∈ tuples W' (cantorRealsIn W') (zfNat m),
            evalCodeOn W' n (apply g k) (concatTuple l m z x) ↔
              ∃ q ∈ B, apply e_raw k = ZFSet.pair u q ∧
                evalCodeOn W' m (ZFSet.sep (fun w ↦ ZFSet.pair q w ∈ G_val)
                  (codeBase (zfNat m))) x := fun k hk ↦ by
    by_cases hex : ∃ q ∈ B, apply e_raw k = ZFSet.pair u q
    · obtain ⟨q, hq, he⟩ := hex
      obtain ⟨hCq_m, Aq, _, hAq_ev⟩ := hGq_ev q hq
      obtain ⟨Ap, hAp_m, hAp_ev, _⟩ := hasEval_padLeftCode hCq_m hAq_ev
      have happ : apply g k = padLeftCode l m (ZFSet.sep (fun w ↦ ZFSet.pair q w ∈ G_val)
          (codeBase (zfNat m))) :=
        apply_eq_of_mem hgf (Filling.pair_mem_pairSep.mpr
          ⟨hk, (mem_powersetIn hcb_m).mpr ⟨padLeftCode_mem hCq_m, hAp_ev.1⟩,
           .inl ⟨q, hq, he, rfl⟩⟩)
      refine ⟨Ap, hAp_m, happ ▸ hAp_ev, fun W' _ hWW' z hz x hx ↦ ?_⟩
      rw [happ, evalCodeOn_padLeftCode hWW' hCq_m hAq_ev hz hx]
      constructor
      · intro h; exact ⟨q, hq, he, h⟩
      · rintro ⟨q', _, he', h⟩
        obtain ⟨_, rfl⟩ := ZFSet.pair_inj.mp (he.symm.trans he'); exact h
    · push Not at hex
      have happ : apply g k = emptyCode W n :=
        apply_eq_of_mem hgf (Filling.pair_mem_pairSep.mpr
          ⟨hk, (mem_powersetIn hcb_m).mpr ⟨emptyCode_mem n, emptyCode_sub⟩, .inr ⟨hex, rfl⟩⟩)
      obtain ⟨A0, hA0_m, hA0_ev⟩ := hasEval_emptyCode' (W := W) hlm
      refine ⟨A0, hA0_m, happ ▸ hA0_ev, fun W' _ hWW' _ _ _ _ ↦ ?_⟩
      rw [happ, emptyCode_eq_of_sub hWW' hlm]
      exact ⟨fun h ↦ (evalCodeOn_emptyCode hlm h).elim, fun ⟨q, hq, he, _⟩ ↦ (hex q hq he).elim⟩
  have hgsub : ∀ k ∈ ZFSet.omega.{u}, apply g k ⊆ codeBase (zfNat n) := fun k hk ↦
    (hg_ev k hk).choose_spec.2.1.1
  obtain ⟨AU, hAU_m, hAU_ev⟩ := exists_hasEval_unionCode_cr hgm hgsub
    (fun k hk ↦ ⟨(hg_ev k hk).choose, (hg_ev k hk).choose_spec.1, (hg_ev k hk).choose_spec.2.1⟩)
  refine ⟨unionCode_mem n hgm, ⟨AU, hAU_m, hAU_ev⟩, fun W' _ hWW' z hz x hx ↦ ?_⟩
  let A'_fn : ZFSet.{u} → ZFSet.{u} := fun k ↦
    @dite _ (k ∈ ZFSet.omega.{u}) (Classical.propDecidable _)
      (fun hk ↦ (hasEval_cantor_lift hWW' (apply_mem hgm
        (TransitiveModel.trans (M := W) omega_mem hk))
        (hg_ev k hk).choose_spec.2.1).choose)
      (fun _ ↦ ∅)
  have hev' : ∀ k ∈ ZFSet.omega.{u},
      HasEval W' (cantorRealsIn W') (zfNat n) (apply g k) (A'_fn k) := fun k hk ↦ by
    dsimp only [A'_fn]; rw [dite_eq_left hk]
    exact (hasEval_cantor_lift hWW' (apply_mem hgm (TransitiveModel.trans (M := W) omega_mem hk))
      (hg_ev k hk).choose_spec.2.1).choose_spec.2
  have hct_cr : concatTuple l m z x ∈ tuples W' (cantorRealsIn W') (zfNat n) :=
    concatTuple_mem_tuples cantorRealsIn_mem hz hx
  change evalCodeOn W' n (unionCode n g) (concatTuple l m z x) ↔ _
  rw [evalCodeOn_unionCode (hWW' hgm) hgsub hev' hct_cr]
  exact exists_congr fun k ↦ and_congr_right fun hk ↦
    (hg_ev k hk).choose_spec.2.2 W' hWW' z hz x hx

end TopologyByExample.Forcing.CaptureWideModels
