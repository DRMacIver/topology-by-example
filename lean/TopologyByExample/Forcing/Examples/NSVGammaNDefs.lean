/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.AxiomConsistency

/-!
# Internal NSV Tower Definitions and First-Order Sentence

Extracted from `NSVGammaNModel` so OCA and PFA definitions do not wait on Model 6.

This file was written by Gemini (Google's AI model) and refactored by
Antigravity (Google's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula
/-! ### Section 1: Finite Subsets, Countability Helpers, and `2^{ℵ₁} = ℵ₂` Bookkeeping -/

section HelpersAndBookkeeping

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- The set of finite subsets of `A` inside `M`. -/
def nsvFinSubsetsIn (M : Set ZFSet.{u}) [TransitiveModel M] (A : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun s => IsFiniteIn M s) (TransitiveModel.powersetIn M A)

theorem mem_nsvFinSubsetsIn {A s : ZFSet.{u}} (hA : A ∈ M) :
    s ∈ nsvFinSubsetsIn M A ↔ s ∈ M ∧ s ⊆ A ∧ IsFiniteIn M s := by
  unfold nsvFinSubsetsIn
  rw [ZFSet.mem_sep, TransitiveModel.mem_powersetIn hA]
  exact ⟨fun ⟨⟨h1, h2⟩, h3⟩ => ⟨h1, h2, h3⟩, fun ⟨h1, h2, h3⟩ => ⟨⟨h1, h2⟩, h3⟩⟩

theorem nsvFinSubsetsIn_mem {A : ZFSet.{u}} (hA : A ∈ M) : nsvFinSubsetsIn M A ∈ M :=
  TransitiveModel.sep_mem_of_definable definable1_isFiniteIn (TransitiveModel.powersetIn_mem hA)

/-- Every `zfNat k` is finite in `M`. -/
theorem isFiniteIn_zfNat (k : ℕ) : IsFiniteIn M (zfNat.{u} k) :=
  ⟨k, idFunc (zfNat k), idFunc_mem (TransitiveModel.trans TransitiveModel.omega_mem
    (zfNat_mem_omega k)), isBijection_idFunc (zfNat k)⟩

/-- If `F ∈ M` injects into `zfNat k` in `M`, then `F` is finite in `M`. -/
theorem isFiniteIn_of_hasInjectionIn_zfNat {F : ZFSet.{u}} {k : ℕ} (hFM : F ∈ M)
    (hInj : HasInjectionIn M F (zfNat.{u} k)) : IsFiniteIn M F := by
  obtain ⟨e, heM, heInj⟩ := hInj
  have hRanM : ran e ∈ M := ran_mem heM
  have hkM : zfNat.{u} k ∈ M :=
    TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega k)
  have hRanSub : ran e ⊆ zfNat.{u} k := fun y hy => by
    obtain ⟨x, hxy⟩ := mem_ran.mp hy
    exact (ZFSet.pair_mem_prod.mp (heInj.1.1 hxy)).2
  obtain ⟨m, g, hgM, hgBij⟩ := isFiniteIn_of_subset hRanM hkM hRanSub (isFiniteIn_zfNat k)
  have heBij : HasBijectionIn M F (ran e) :=
    ⟨e, heM, ⟨⟨fun p hp => by
      obtain ⟨x, hx, y, _, rfl⟩ := ZFSet.mem_prod.mp (heInj.1.1 hp)
      exact ZFSet.pair_mem_prod.mpr ⟨hx, mem_ran.mpr ⟨x, hp⟩⟩, heInj.1.2⟩,
      fun x₁ hx₁ x₂ hx₂ y _ h1 h2 =>
        heInj.2 x₁ hx₁ x₂ hx₂ y (hRanSub (mem_ran.mpr ⟨x₁, h1⟩)) h1 h2⟩,
     ⟨fun p hp => by
      obtain ⟨x, hx, y, _, rfl⟩ := ZFSet.mem_prod.mp (heInj.1.1 hp)
      exact ZFSet.pair_mem_prod.mpr ⟨hx, mem_ran.mpr ⟨x, hp⟩⟩, heInj.1.2⟩,
     fun y hy => let ⟨x, hxy⟩ := mem_ran.mp hy
       ⟨x, (ZFSet.pair_mem_prod.mp (heInj.1.1 hxy)).1, hxy⟩⟩
  have hmM : zfNat.{u} m ∈ M :=
    TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega m)
  exact ⟨m, hasBijectionIn_trans hmM hRanM hFM ⟨g, hgM, hgBij⟩
    (hasBijectionIn_symm hFM hRanM heBij)⟩

/-- `IsFiniteIn M F` iff `F` injects into some `n ∈ ω` inside `M`. -/
theorem isFiniteIn_iff_exists_hasInjectionIn_omega {F : ZFSet.{u}} (hFM : F ∈ M) :
    IsFiniteIn M F ↔ ∃ n ∈ ZFSet.omega.{u}, HasInjectionIn M F n := by
  constructor
  · rintro ⟨k, hBij⟩
    have hkM : zfNat.{u} k ∈ M :=
      TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega k)
    obtain ⟨f, hfM, hfInj, _⟩ := hasBijectionIn_symm hkM hFM hBij
    exact ⟨zfNat k, zfNat_mem_omega k, f, hfM, hfInj⟩
  · rintro ⟨n, hnW, hInj⟩
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hnW
    exact isFiniteIn_of_hasInjectionIn_zfNat hFM hInj

/-- `finSeqs A` surjects onto `nsvFinSubsetsIn M A` inside `M` via `s ↦ ran s`. -/
theorem hasSurjectionIn_finSeqs_nsvFinSubsetsIn {A : ZFSet.{u}} (hA : A ∈ M) :
    HasSurjectionIn M (finSeqs A) (nsvFinSubsetsIn M A) := by
  have hFM := finSeqs_mem_of_mem (M := M) hA
  have hSM := nsvFinSubsetsIn_mem (M := M) hA
  let Φ := ZFSet.sep (fun pr => ∃ s ∈ finSeqs A, ∃ F ∈ nsvFinSubsetsIn M A,
      pr = ZFSet.pair s F ∧ (∀ z ∈ F, z ∈ ran s) ∧ (∀ z ∈ ran s, z ∈ F))
    (ZFSet.prod (finSeqs A) (nsvFinSubsetsIn M A))
  have hΦM : Φ ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ s ∈ ρ 1, ∃ F ∈ ρ 2, ρ 0 = ZFSet.pair s F ∧
          (∀ z ∈ F, z ∈ ran s) ∧ (∀ z ∈ ran s, z ∈ F)) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        ((PureDelta0.ball 0 (PureDelta0.mem_ran 0 2)).and
         (PureDelta0.ball_ran 1 (PureDelta0.mem 0 1)))))
    have hD1 := hRaw.toDefinable1 (M := M) [finSeqs A, nsvFinSubsetsIn M A] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.prod_mem hFM hSM)
  refine ⟨Φ, hΦM, ⟨ZFSet.sep_subset, fun s hs => ?_⟩, fun F hF => ?_⟩
  · obtain ⟨n, hnW, hsFunc⟩ := mem_finSeqs.mp hs
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hnW
    have hsM : s ∈ M := TransitiveModel.trans hFM hs
    have hRanM : ran s ∈ M := ran_mem hsM
    have hRanSub : ran s ⊆ A := fun z hz => by
      obtain ⟨i, hiz⟩ := mem_ran.mp hz
      exact (ZFSet.pair_mem_prod.mp (hsFunc.1 hiz)).2
    have hRanSurj : HasSurjectionIn M (zfNat.{u} k) (ran s) :=
      ⟨s, hsM, ⟨fun p hp => by
        obtain ⟨i, hi, z, _, rfl⟩ := ZFSet.mem_prod.mp (hsFunc.1 hp)
        exact ZFSet.pair_mem_prod.mpr ⟨hi, mem_ran.mpr ⟨i, hp⟩⟩, hsFunc.2⟩,
       fun z hz => let ⟨i, hiz⟩ := mem_ran.mp hz
        ⟨i, (ZFSet.pair_mem_prod.mp (hsFunc.1 hiz)).1, hiz⟩⟩
    have hRanFin : IsFiniteIn M (ran s) :=
      isFiniteIn_of_hasInjectionIn_zfNat hRanM
        (hasInjectionIn_of_hasSurjectionIn hRanM
          (TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega k)) hRanSurj)
    have hRanIn : ran s ∈ nsvFinSubsetsIn M A :=
      (mem_nsvFinSubsetsIn hA).mpr ⟨hRanM, hRanSub, hRanFin⟩
    refine ⟨ran s, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hs, hRanIn⟩, s, hs, ran s, hRanIn,
      rfl, fun _ h => h, fun _ h => h⟩, fun F' hF' => ?_⟩
    obtain ⟨_, _, _, _, _, hp, h1, h2⟩ := ZFSet.mem_sep.mp hF'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    exact ZFSet.ext fun z => ⟨h1 z, h2 z⟩
  · obtain ⟨_, hFSub, k, f, hfM, hfBij⟩ := (mem_nsvFinSubsetsIn hA).mp hF
    have hfIn : f ∈ finSeqs A := mem_finSeqs.mpr ⟨zfNat k, zfNat_mem_omega k,
      fun p hp => by
        obtain ⟨i, hi, z, hzF, rfl⟩ := ZFSet.mem_prod.mp (hfBij.1.1.1 hp)
        exact ZFSet.pair_mem_prod.mpr ⟨hi, hFSub hzF⟩, hfBij.1.1.2⟩
    have hRanEq : ran f = F := by
      ext z; rw [mem_ran]
      exact ⟨fun ⟨i, hiz⟩ => (ZFSet.pair_mem_prod.mp (hfBij.1.1.1 hiz)).2,
        fun hzF => let ⟨i, _, hiz⟩ := hfBij.2.2 z hzF; ⟨i, hiz⟩⟩
    exact ⟨f, hfIn, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hfIn, hF⟩,
      f, hfIn, F, hF, rfl, fun z hz => hRanEq.symm ▸ hz, fun z hz => hRanEq ▸ hz⟩⟩

/-- If `A ∈ M` injects into an infinite cardinal `κ ∈ M`, then `nsvFinSubsetsIn M A ↪ κ`. -/
theorem hasInjectionIn_nsvFinSubsetsIn {A κ : ZFSet.{u}} (hA : A ∈ M) (hκ : κ ∈ M)
    (hκCard : IsCardinalIn M κ) (hWκ : ZFSet.omega.{u} ⊆ κ) (hInj : HasInjectionIn M A κ) :
    HasInjectionIn M (nsvFinSubsetsIn M A) κ :=
  hasInjectionIn_trans (nsvFinSubsetsIn_mem hA) (finSeqs_mem_of_mem hA) hκ
    (hasInjectionIn_of_hasSurjectionIn (nsvFinSubsetsIn_mem hA) (finSeqs_mem_of_mem hA)
      (hasSurjectionIn_finSeqs_nsvFinSubsetsIn hA))
    (hasInjectionIn_trans (finSeqs_mem_of_mem hA) (finSeqs_mem_of_mem hκ) hκ
      (hasInjectionIn_finSeqs_map hA hκ hInj)
      (hasInjectionIn_finSeqs_card hκ hκCard hWκ (finSeqs_mem_of_mem hκ)))

/-- If `A ∈ M` is countable in `M`, then `nsvFinSubsetsIn M A` is countable in `M`. -/
theorem isCountableIn_nsvFinSubsetsIn {A : ZFSet.{u}} (hA : A ∈ M) (hACnt : IsCountableIn M A) :
    IsCountableIn M (nsvFinSubsetsIn M A) :=
  hasInjectionIn_nsvFinSubsetsIn hA TransitiveModel.omega_mem (isCardinalIn_alephNatIn 0)
    (fun _ h => h) hACnt

/-- The product of two countable sets in `M` is countable in `M`. -/
theorem isCountableIn_prod {a b : ZFSet.{u}} (ha : a ∈ M) (hb : b ∈ M)
    (haC : IsCountableIn M a) (hbC : IsCountableIn M b) :
    IsCountableIn M (ZFSet.prod a b) :=
  hasInjectionIn_trans (TransitiveModel.prod_mem ha hb)
    (TransitiveModel.prod_mem TransitiveModel.omega_mem TransitiveModel.omega_mem)
    TransitiveModel.omega_mem
    (hasInjectionIn_prod_map ha hb TransitiveModel.omega_mem TransitiveModel.omega_mem haC hbC)
    hasInjectionIn_omega_prod_omega

/-- If `R ∈ M` is finite and `C ∈ M` is countable, then `funsIn M R C` is countable in `M`. -/
theorem isCountableIn_funsIn_of_isFiniteIn {R C : ZFSet.{u}} (hRM : R ∈ M) (hCM : C ∈ M)
    (hRFin : IsFiniteIn M R) (hCCnt : IsCountableIn M C) :
    IsCountableIn M (TransitiveModel.funsIn M R C) := by
  obtain ⟨k, e, heM, heBij⟩ := hRFin
  have hkM : zfNat.{u} k ∈ M :=
    TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega k)
  have hFRC := TransitiveModel.funsIn_mem hRM hCM
  have hFkC := TransitiveModel.funsIn_mem hkM hCM
  -- Map `f ∈ funsIn M R C` to `compFunc (zfNat k) R C e f ∈ finSeqs C`.
  let Φ := ZFSet.sep (fun pr => ∃ f ∈ TransitiveModel.funsIn M R C,
      ∃ s ∈ finSeqs C, pr = ZFSet.pair f s ∧
        (∀ p ∈ s, ∃ i ∈ zfNat.{u} k, ∃ y ∈ C, p = ZFSet.pair i y ∧
          ∃ x ∈ R, ZFSet.pair i x ∈ e ∧ ZFSet.pair x y ∈ f) ∧
        (∀ i ∈ zfNat.{u} k, ∀ x ∈ R, ZFSet.pair i x ∈ e →
          ∀ y ∈ C, ZFSet.pair x y ∈ f → ZFSet.pair i y ∈ s))
    (ZFSet.prod (TransitiveModel.funsIn M R C) (finSeqs C))
  have hΦM : Φ ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        -- `0=pr, 1=FRC, 2=finSeqs C, 3=k, 4=C, 5=R, 6=e`
        ∃ f ∈ ρ 1, ∃ s ∈ ρ 2, ρ 0 = ZFSet.pair f s ∧
          (∀ p ∈ s, ∃ i ∈ ρ 3, ∃ y ∈ ρ 4, p = ZFSet.pair i y ∧
            ∃ x ∈ ρ 5, ZFSet.pair i x ∈ ρ 6 ∧ ZFSet.pair x y ∈ f) ∧
          (∀ i ∈ ρ 3, ∀ x ∈ ρ 5, ZFSet.pair i x ∈ ρ 6 →
            ∀ y ∈ ρ 4, ZFSet.pair x y ∈ f → ZFSet.pair i y ∈ s)) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        ((PureDelta0.ball 0 (PureDelta0.bex 6 (PureDelta0.bex 8 ((PureDelta0.isPair 1 0 2).and
          (PureDelta0.bex 10 ((PureDelta0.pair_mem 2 0 12).and
            (PureDelta0.pair_mem 0 1 5))))))).and
         (PureDelta0.ball 5 (PureDelta0.ball 8 ((PureDelta0.pair_mem 1 0 10).imp
          (PureDelta0.ball 8 ((PureDelta0.pair_mem 1 0 4).imp
            (PureDelta0.pair_mem 2 0 3)))))))))
    have hD1 := hRaw.toDefinable1 (M := M)
      [TransitiveModel.funsIn M R C, finSeqs C, zfNat k, C, R, e] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl | rfl
        · exact hFRC
        · exact finSeqs_mem_of_mem hCM
        · exact hkM
        · exact hCM
        · exact hRM
        · exact heM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.prod_mem hFRC (finSeqs_mem_of_mem hCM))
  have hToFin : HasInjectionIn M (TransitiveModel.funsIn M R C) (finSeqs C) := by
    refine ⟨Φ, hΦM, ⟨ZFSet.sep_subset, fun f hf => ?_⟩, fun f₁ hf₁ f₂ hf₂ s _ h1 h2 => ?_⟩
    · obtain ⟨_, hfFunc⟩ := (TransitiveModel.mem_funsIn hRM hCM).mp hf
      let s := compFunc (zfNat.{u} k) R C e f
      have hsIn : s ∈ finSeqs C :=
        mem_finSeqs.mpr ⟨zfNat k, zfNat_mem_omega k, isFunc_compFunc heBij.1.1 hfFunc⟩
      refine ⟨s, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hf, hsIn⟩, f, hf, s, hsIn, rfl,
        fun p hp => by
          obtain ⟨i, hi, y, hy, rfl⟩ := ZFSet.mem_prod.mp ((isFunc_compFunc heBij.1.1 hfFunc).1 hp)
          obtain ⟨_, _, x, hxR, hix, hxy⟩ := pair_mem_compFunc.mp hp
          exact ⟨i, hi, y, hy, rfl, x, hxR, hix, hxy⟩,
        fun i hi x hx hix y hy hxy => pair_mem_compFunc.mpr ⟨hi, hy, x, hx, hix, hxy⟩⟩,
        fun s' hs' => ?_⟩
      obtain ⟨_, _, _, _, _, hp, h1, h2⟩ := ZFSet.mem_sep.mp hs'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      ext p; constructor
      · intro hp'
        obtain ⟨i, hi, y, hy, rfl, x, hx, hix, hxy⟩ := h1 p hp'
        exact pair_mem_compFunc.mpr ⟨hi, hy, x, hx, hix, hxy⟩
      · intro hp'
        obtain ⟨i, hi, y, hy, rfl⟩ := ZFSet.mem_prod.mp ((isFunc_compFunc heBij.1.1 hfFunc).1 hp')
        obtain ⟨_, _, x, hx, hix, hxy⟩ := pair_mem_compFunc.mp hp'
        exact h2 i hi x hx hix y hy hxy
    · obtain ⟨_, _, _, _, _, hp1, _, h1b⟩ := ZFSet.mem_sep.mp h1
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1
      obtain ⟨_, _, _, _, _, hp2, _, h2b⟩ := ZFSet.mem_sep.mp h2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2
      have hsF : IsFunction s := by
        obtain ⟨_, _, hsFunc⟩ := mem_finSeqs.mp (ZFSet.pair_mem_prod.mp (ZFSet.sep_subset h1)).2
        exact isFunction_of_isFunc hsFunc
      have hf1F := ((TransitiveModel.mem_funsIn hRM hCM).mp hf₁).2
      have hf2F := ((TransitiveModel.mem_funsIn hRM hCM).mp hf₂).2
      ext p; constructor
      · intro hp
        obtain ⟨x, hxR, y₁, hy₁C, rfl⟩ := ZFSet.mem_prod.mp (hf1F.1 hp)
        obtain ⟨i, hi, hix⟩ := heBij.2.2 x hxR
        obtain ⟨y₂, hxy₂, _⟩ := hf2F.2 x hxR
        have hy₂C := (ZFSet.pair_mem_prod.mp (hf2F.1 hxy₂)).2
        have hEq := hsF.2 i y₁ y₂ (h1b i hi x hxR hix y₁ hy₁C hp) (h2b i hi x hxR hix y₂ hy₂C hxy₂)
        exact hEq ▸ hxy₂
      · intro hp
        obtain ⟨x, hxR, y₂, hy₂C, rfl⟩ := ZFSet.mem_prod.mp (hf2F.1 hp)
        obtain ⟨i, hi, hix⟩ := heBij.2.2 x hxR
        obtain ⟨y₁, hxy₁, _⟩ := hf1F.2 x hxR
        have hy₁C := (ZFSet.pair_mem_prod.mp (hf1F.1 hxy₁)).2
        have hEq := hsF.2 i y₂ y₁ (h2b i hi x hxR hix y₂ hy₂C hp) (h1b i hi x hxR hix y₁ hy₁C hxy₁)
        exact hEq ▸ hxy₁
  exact hasInjectionIn_trans hFRC (finSeqs_mem_of_mem hCM) TransitiveModel.omega_mem hToFin
    (hasInjectionIn_trans (finSeqs_mem_of_mem hCM) (finSeqs_mem_of_mem TransitiveModel.omega_mem)
      TransitiveModel.omega_mem (hasInjectionIn_finSeqs_map hCM TransitiveModel.omega_mem hCCnt)
      (hasInjectionIn_finSeqs_card TransitiveModel.omega_mem (isCardinalIn_alephNatIn 0)
        (fun _ h => h) (finSeqs_mem_of_mem TransitiveModel.omega_mem)))

/-- Pigeonhole principle in `M`: if `f : W → C` maps an uncountable set `W ∈ M` into a countable
set `C ∈ M`, then some fiber `{ γ ∈ W | (γ, c) ∈ f }` is uncountable in `M`. -/
theorem pigeonhole_uncountable_to_countable {W C f : ZFSet.{u}}
    (hWM : W ∈ M) (hCM : C ∈ M) (hfM : f ∈ M)
    (hWUnc : ¬ IsCountableIn M W) (hCCnt : IsCountableIn M C)
    (hfFunc : ZFSet.IsFunc W C f) :
    ∃ c ∈ C, ¬ IsCountableIn M (ZFSet.sep (fun γ => ZFSet.pair γ c ∈ f) W) := by
  by_contra hAll; push Not at hAll
  let Fibs := ZFSet.sep (fun S => ∃ c ∈ C,
      (∀ γ ∈ S, γ ∈ W ∧ ZFSet.pair γ c ∈ f) ∧ (∀ γ ∈ W, ZFSet.pair γ c ∈ f → γ ∈ S))
    (TransitiveModel.powersetIn M W)
  have hFibsM : Fibs ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ c ∈ ρ 1, (∀ γ ∈ ρ 0, γ ∈ ρ 2 ∧ ZFSet.pair γ c ∈ ρ 3) ∧
          (∀ γ ∈ ρ 2, ZFSet.pair γ c ∈ ρ 3 → γ ∈ ρ 0)) :=
      PureDelta0.bex 1 ((PureDelta0.ball 1 ((PureDelta0.mem 0 4).and
        (PureDelta0.pair_mem 0 1 5))).and
        (PureDelta0.ball 3 ((PureDelta0.pair_mem 0 1 5).imp (PureDelta0.mem 0 2))))
    have hD1 := hRaw.toDefinable1 (M := M) [C, W, f] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.powersetIn_mem hWM)
  have hMemFibs : ∀ S, S ∈ Fibs ↔ ∃ c ∈ C, S = ZFSet.sep (fun γ => ZFSet.pair γ c ∈ f) W := by
    intro S; simp only [Fibs, ZFSet.mem_sep, TransitiveModel.mem_powersetIn hWM]
    constructor
    · rintro ⟨_, c, hcC, h1, h2⟩
      exact ⟨c, hcC, ZFSet.ext fun γ => by
        rw [ZFSet.mem_sep]; exact ⟨h1 γ, fun ⟨hW, hfc⟩ => h2 γ hW hfc⟩⟩
    · rintro ⟨c, hcC, rfl⟩
      have hSepM : ZFSet.sep (fun γ => ZFSet.pair γ c ∈ f) W ∈ M := by
        have hD1 := (PureDelta0.pair_mem 0 1 2).toDefinable1 (M := M) [c, f] (fun z hz => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl
          · exact TransitiveModel.trans hCM hcC
          · exact hfM)
        exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
          simp only [envCons_zero, envCons_succ, envOfList,
            List.getD_cons_zero, List.getD_cons_succ]) hWM
      exact ⟨⟨hSepM, ZFSet.sep_subset⟩, c, hcC,
        fun γ hγ => ZFSet.mem_sep.mp hγ, fun γ hW hfc => ZFSet.mem_sep.mpr ⟨hW, hfc⟩⟩
  let surj := ZFSet.sep (fun pr => ∃ c ∈ C, ∃ S ∈ Fibs, pr = ZFSet.pair c S ∧
      (∀ γ ∈ S, γ ∈ W ∧ ZFSet.pair γ c ∈ f) ∧ (∀ γ ∈ W, ZFSet.pair γ c ∈ f → γ ∈ S))
    (ZFSet.prod C Fibs)
  have hSurjM : surj ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ c ∈ ρ 1, ∃ S ∈ ρ 2, ρ 0 = ZFSet.pair c S ∧
          (∀ γ ∈ S, γ ∈ ρ 3 ∧ ZFSet.pair γ c ∈ ρ 4) ∧
          (∀ γ ∈ ρ 3, ZFSet.pair γ c ∈ ρ 4 → γ ∈ S)) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        ((PureDelta0.ball 0 ((PureDelta0.mem 0 6).and (PureDelta0.pair_mem 0 2 7))).and
         (PureDelta0.ball 5 ((PureDelta0.pair_mem 0 2 7).imp (PureDelta0.mem 0 1))))))
    have hD1 := hRaw.toDefinable1 (M := M) [C, Fibs, W, f] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.prod_mem hCM hFibsM)
  have hFibsCnt : IsCountableIn M Fibs :=
    isCountableIn_of_hasSurjectionIn hFibsM hCM ⟨surj, hSurjM, ⟨ZFSet.sep_subset, fun c hc => by
      have hSF := (hMemFibs _).mpr ⟨c, hc, rfl⟩
      refine ⟨_, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hc, hSF⟩, c, hc, _, hSF, rfl,
        fun γ hγ => ZFSet.mem_sep.mp hγ, fun γ hW hfc => ZFSet.mem_sep.mpr ⟨hW, hfc⟩⟩,
        fun S' hS' => ?_⟩
      obtain ⟨_, _, _, _, _, hp, h1, h2⟩ := ZFSet.mem_sep.mp hS'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      exact ZFSet.ext fun γ => by rw [ZFSet.mem_sep]; exact ⟨h1 γ, fun ⟨hW, hfc⟩ => h2 γ hW hfc⟩⟩,
      fun S hS => by
        obtain ⟨c, hc, rfl⟩ := (hMemFibs S).mp hS
        exact ⟨c, hc, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hc, hS⟩, c, hc, _, hS, rfl,
          fun γ hγ => ZFSet.mem_sep.mp hγ, fun γ hW hfc => ZFSet.mem_sep.mpr ⟨hW, hfc⟩⟩⟩⟩ hCCnt
  have hWSub : W ⊆ ZFSet.sUnion Fibs := fun γ hγW => by
    obtain ⟨c, hγc, _⟩ := hfFunc.2 γ hγW
    have hcC := (ZFSet.pair_mem_prod.mp (hfFunc.1 hγc)).2
    exact ZFSet.mem_sUnion.mpr ⟨_, (hMemFibs _).mpr ⟨c, hcC, rfl⟩, ZFSet.mem_sep.mpr ⟨hγW, hγc⟩⟩
  exact hWUnc (isCountableIn_of_subset hWM (TransitiveModel.sUnion_mem hFibsM) hWSub
    (isCountableIn_sUnion_of_isCountableIn hFibsM hFibsCnt fun S hS => by
      obtain ⟨c, hcC, rfl⟩ := (hMemFibs S).mp hS; exact hAll c hcC))

/-- **Uncountable `Δ`-System Helper:** given an uncountable `W ∈ M` and a function `F : W → Fin(U)`
in `M`, there exist an uncountable `W' ⊆ W` (`W' ∈ M`) and a finite root `R ∈ M` such that
`apply F γ₁ ∩ apply F γ₂ = R` for all distinct `γ₁, γ₂ ∈ W'`. -/
theorem exists_uncountable_delta_subset {W U F : ZFSet.{u}}
    (hWM : W ∈ M) (hUM : U ∈ M) (hFM : F ∈ M) (hWUnc : ¬ IsCountableIn M W)
    (hFFunc : ZFSet.IsFunc W (nsvFinSubsetsIn M U) F) :
    ∃ W' ∈ M, W' ⊆ W ∧ ¬ IsCountableIn M W' ∧
      ∃ R ∈ M, IsFiniteIn M R ∧ R ⊆ U ∧
        ∀ γ₁ ∈ W', ∀ γ₂ ∈ W', γ₁ ≠ γ₂ → apply F γ₁ ∩ apply F γ₂ = R := by
  let A := ran F
  have hAM : A ∈ M := ran_mem hFM
  have hAFin : ∀ d ∈ A, IsFiniteIn M d := fun d hd => by
    obtain ⟨γ, hγd⟩ := mem_ran.mp hd
    exact ((mem_nsvFinSubsetsIn hUM).mp (ZFSet.pair_mem_prod.mp (hFFunc.1 hγd)).2).2.2
  by_cases hACnt : IsCountableIn M A
  · have hFToA : ZFSet.IsFunc W A F :=
      ⟨fun p hp => by
        obtain ⟨γ, hγ, d, _, rfl⟩ := ZFSet.mem_prod.mp (hFFunc.1 hp)
        exact ZFSet.pair_mem_prod.mpr ⟨hγ, mem_ran.mpr ⟨γ, hp⟩⟩, hFFunc.2⟩
    obtain ⟨R, hRA, hFibUnc⟩ := pigeonhole_uncountable_to_countable hWM hAM hFM hWUnc hACnt hFToA
    have hRM : R ∈ M := TransitiveModel.trans hAM hRA
    have hRSub : R ⊆ U := by
      obtain ⟨γ, hγR⟩ := mem_ran.mp hRA
      exact ((mem_nsvFinSubsetsIn hUM).mp (ZFSet.pair_mem_prod.mp (hFFunc.1 hγR)).2).2.1
    have hFibM : ZFSet.sep (fun γ => ZFSet.pair γ R ∈ F) W ∈ M := by
      have hD1 := (PureDelta0.pair_mem 0 1 2).toDefinable1 (M := M) [R, F] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl <;> assumption)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList,
          List.getD_cons_zero, List.getD_cons_succ]) hWM
    refine ⟨ZFSet.sep (fun γ => ZFSet.pair γ R ∈ F) W, hFibM, ZFSet.sep_subset, hFibUnc,
      R, hRM, hAFin R hRA, hRSub, fun γ₁ h₁ γ₂ h₂ _ => ?_⟩
    have h1 := apply_eq_of_mem (isFunction_of_isFunc hFFunc) (ZFSet.mem_sep.mp h₁).2
    have h2 := apply_eq_of_mem (isFunction_of_isFunc hFFunc) (ZFSet.mem_sep.mp h₂).2
    rw [h1, h2]; ext x; simp only [Std.le_refl, ZFSet.inter_eq_left_of_subset]
  · obtain ⟨B, hBM, hBSubA, hBUnc, R, hRM, hDelta⟩ := delta_system_lemma hAM hACnt hAFin
    obtain ⟨θ, hθM, hθOrd, e, heM, heFunc, heSurj⟩ := TransitiveModel.choice hWM
    let W' := ZFSet.sep (fun γ => ∃ d ∈ B, ZFSet.pair γ d ∈ F ∧
        ∃ ξ ∈ θ, ZFSet.pair ξ γ ∈ e ∧
          ∀ ξ' ∈ ξ, ∀ γ' ∈ W, ZFSet.pair ξ' γ' ∈ e → ZFSet.pair γ' d ∉ F) W
    have hW'M : W' ∈ M := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ d ∈ ρ 1, ZFSet.pair (ρ 0) d ∈ ρ 2 ∧ ∃ ξ ∈ ρ 3, ZFSet.pair ξ (ρ 0) ∈ ρ 4 ∧
            ∀ ξ' ∈ ξ, ∀ γ' ∈ ρ 5, ZFSet.pair ξ' γ' ∈ ρ 4 → ZFSet.pair γ' d ∉ ρ 2) :=
        PureDelta0.bex 1 ((PureDelta0.pair_mem 1 0 3).and (PureDelta0.bex 4
          ((PureDelta0.pair_mem 0 2 6).and (PureDelta0.ball 0 (PureDelta0.ball 8
            ((PureDelta0.pair_mem 1 0 8).imp (PureDelta0.pair_mem 0 3 6).not))))))
      have hD1 := hRaw.toDefinable1 (M := M) [B, F, θ, e, W] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl <;> assumption)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList,
          List.getD_cons_zero, List.getD_cons_succ]) hWM
    have hFInjOnW' : HasInjectionIn M B W' := by
      let g := ZFSet.sep (fun pr => ∃ d ∈ B, ∃ γ ∈ W', pr = ZFSet.pair d γ ∧ ZFSet.pair γ d ∈ F)
        (ZFSet.prod B W')
      have hgM : g ∈ M := by
        have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
            ∃ d ∈ ρ 1, ∃ γ ∈ ρ 2, ρ 0 = ZFSet.pair d γ ∧ ZFSet.pair γ d ∈ ρ 3) :=
          PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
            (PureDelta0.pair_mem 0 1 5)))
        have hD1 := hRaw.toDefinable1 (M := M) [B, W', F] (fun z hz => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl | rfl <;> assumption)
        exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
          simp only [envCons_zero, envCons_succ, envOfList,
            List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem hBM hW'M)
      refine ⟨g, hgM, ⟨ZFSet.sep_subset, fun d hdB => ?_⟩, fun d₁ _ d₂ _ γ _ h1 h2 => ?_⟩
      · let S : Set Ordinal.{u} :=
          { o | ∃ ξ ∈ θ, o = ξ.rank ∧ ∃ γ ∈ W, ZFSet.pair ξ γ ∈ e ∧ ZFSet.pair γ d ∈ F }
        have hSne : S.Nonempty := by
          obtain ⟨γ, hγd⟩ := mem_ran.mp (hBSubA hdB)
          have hγW := (ZFSet.pair_mem_prod.mp (hFFunc.1 hγd)).1
          obtain ⟨ξ, hξθ, hξγ⟩ := heSurj γ hγW
          exact ⟨ξ.rank, ξ, hξθ, rfl, γ, hγW, hξγ, hγd⟩
        obtain ⟨ξ₀, hξ₀θ, hξ₀r, γ₀, hγ₀W, hξ₀γ₀, hγ₀d⟩ :=
          WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S hSne
        have hMin : ∀ ξ' ∈ ξ₀, ∀ γ' ∈ W, ZFSet.pair ξ' γ' ∈ e → ZFSet.pair γ' d ∉ F :=
          fun ξ' hξ' γ' hγ' hξ'γ' hγ'd =>
            WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) S
              ⟨ξ', hθOrd.isTransitive _ hξ₀θ hξ', rfl, γ', hγ', hξ'γ', hγ'd⟩
              (hξ₀r ▸ ZFSet.rank_lt_of_mem hξ')
        have hγ₀W' : γ₀ ∈ W' :=
          ZFSet.mem_sep.mpr ⟨hγ₀W, d, hdB, hγ₀d, ξ₀, hξ₀θ, hξ₀γ₀, hMin⟩
        refine ⟨γ₀, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hdB, hγ₀W'⟩, d, hdB, γ₀, hγ₀W',
          rfl, hγ₀d⟩, fun γ₁ hγ₁ => ?_⟩
        obtain ⟨_, _, _, _, hγ₁W', hp, hγ₁d⟩ := ZFSet.mem_sep.mp hγ₁
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
        obtain ⟨hγ₁W, d', _, hγ₁d', ξ₁, hξ₁θ, hξ₁γ₁, hMin₁⟩ := ZFSet.mem_sep.mp hγ₁W'
        have hdEq : d' = d := (isFunction_of_isFunc hFFunc).2 γ₁ d' d hγ₁d' hγ₁d
        subst hdEq
        have hξEq : ξ₁ = ξ₀ := by
          rcases ZFSet.IsOrdinal.mem_trichotomous (hθOrd.mem hξ₁θ) (hθOrd.mem hξ₀θ) with
            hlt | heq | hgt
          · exact (hMin ξ₁ hlt γ₁ hγ₁W hξ₁γ₁ hγ₁d).elim
          · exact heq
          · exact (hMin₁ ξ₀ hgt γ₀ hγ₀W hξ₀γ₀ hγ₀d).elim
        exact (isFunction_of_isFunc heFunc).2 ξ₀ γ₁ γ₀ (hξEq ▸ hξ₁γ₁) hξ₀γ₀
      · obtain ⟨_, _, _, _, _, hp1, h1F⟩ := ZFSet.mem_sep.mp h1
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1
        obtain ⟨_, _, _, _, _, hp2, h2F⟩ := ZFSet.mem_sep.mp h2
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2
        exact (isFunction_of_isFunc hFFunc).2 γ d₁ d₂ h1F h2F
    have hW'Unc : ¬ IsCountableIn M W' := fun hCnt =>
      hBUnc (isCountableIn_of_hasInjectionIn hBM hW'M hFInjOnW' hCnt)
    -- `B` has at least two elements (since it is uncountable), so `R ⊆ d₀ ∈ B ⊆ A`.
    have hBNonempty : ∃ d₀ ∈ B, ∃ d₁ ∈ B, d₀ ≠ d₁ := by
      by_contra hNo; push Not at hNo
      by_cases hE : ∃ d₀, d₀ ∈ B
      · obtain ⟨d₀, hd₀B⟩ := hE
        exact hBUnc (isCountableIn_of_subset hBM
          (TransitiveModel.singleton_mem (TransitiveModel.trans hBM hd₀B))
          (fun d hd => ZFSet.mem_singleton.mpr (hNo d₀ hd₀B d hd).symm)
          (isCountableIn_singleton (TransitiveModel.trans hBM hd₀B)))
      · push Not at hE
        exact hBUnc (isCountableIn_of_subset hBM (TransitiveModel.empty_mem M)
          (fun d hd => (hE d hd).elim) isCountableIn_empty)
    obtain ⟨d₀, hd₀B, d₁, hd₁B, hdne⟩ := hBNonempty
    have hRSubD₀ : R ⊆ d₀ := fun x hx =>
      (ZFSet.mem_inter.mp ((hDelta d₀ hd₀B d₁ hd₁B hdne).symm ▸ hx)).1
    have hD₀SubU : d₀ ⊆ U := by
      obtain ⟨γ, hγd⟩ := mem_ran.mp (hBSubA hd₀B)
      exact ((mem_nsvFinSubsetsIn hUM).mp (ZFSet.pair_mem_prod.mp (hFFunc.1 hγd)).2).2.1
    refine ⟨W', hW'M, ZFSet.sep_subset, hW'Unc, R, hRM,
      isFiniteIn_of_subset hRM (TransitiveModel.trans hBM hd₀B) hRSubD₀ (hAFin d₀ (hBSubA hd₀B)),
      fun x hx => hD₀SubU (hRSubD₀ hx), fun γ₁ h₁ γ₂ h₂ hne => ?_⟩
    obtain ⟨hγ₁W, d₁', hd₁'B, hγ₁d₁', ξ₁, hξ₁θ, hξ₁γ₁, hMin₁⟩ := ZFSet.mem_sep.mp h₁
    obtain ⟨hγ₂W, d₂', hd₂'B, hγ₂d₂', ξ₂, hξ₂θ, hξ₂γ₂, hMin₂⟩ := ZFSet.mem_sep.mp h₂
    have h1Eq := apply_eq_of_mem (isFunction_of_isFunc hFFunc) hγ₁d₁'
    have h2Eq := apply_eq_of_mem (isFunction_of_isFunc hFFunc) hγ₂d₂'
    rw [h1Eq, h2Eq]
    refine hDelta d₁' hd₁'B d₂' hd₂'B fun hEq => hne ?_
    subst hEq
    have hξEq : ξ₁ = ξ₂ := by
      rcases ZFSet.IsOrdinal.mem_trichotomous (hθOrd.mem hξ₁θ) (hθOrd.mem hξ₂θ) with
        hlt | heq | hgt
      · exact (hMin₂ ξ₁ hlt γ₁ hγ₁W hξ₁γ₁ hγ₁d₁').elim
      · exact heq
      · exact (hMin₁ ξ₂ hgt γ₂ hγ₂W hξ₂γ₂ hγ₂d₂').elim
    exact (isFunction_of_isFunc heFunc).2 ξ₁ γ₁ γ₂ hξ₁γ₁ (hξEq ▸ hξ₂γ₂)

/-! #### Generalized Cardinal Bounds and Bookkeeping from `2^{ℵ₁} = ℵ₂` -/

/-- Pure ZFC: `ω₂^M ↪ 𝒫^M(ω₁^M)` (by Cantor's theorem `𝒫(ω₁) ⇮ ω₁`). -/
theorem hasInjectionIn_aleph2_powersetIn_aleph1 :
    HasInjectionIn M (aleph2In M) (TransitiveModel.powersetIn M (aleph1In M)) := by
  have hω1M : aleph1In M ∈ M := aleph1In_mem
  have hPow1M := TransitiveModel.powersetIn_mem (M := M) hω1M
  have hNot : ¬ HasInjectionIn M (TransitiveModel.powersetIn M (aleph1In M)) (aleph1In M) := by
    intro hInj
    have h0P : (∅ : ZFSet.{u}) ∈ TransitiveModel.powersetIn M (aleph1In M) :=
      (TransitiveModel.mem_powersetIn hω1M).mpr
        ⟨TransitiveModel.empty_mem M, ZFSet.empty_subset _⟩
    exact not_hasSurjectionIn_powersetIn hω1M
      (hasSurjectionIn_of_hasInjectionIn hPow1M hω1M h0P hInj)
  exact hasInjectionIn_cardSuccIn_of_not_hasInjectionIn hPow1M hω1M hNot

/-- Under `2^{ℵ₁} = ℵ₂` (`𝒫^M(ω₁^M) ↪ ω₂^M`), `funsIn M ω₁^M ω₂^M ↪ ω₂^M`. -/
theorem hasInjectionIn_funsIn_aleph1_aleph2_of_pow1To2
    (hPow1To2 : HasInjectionIn M (TransitiveModel.powersetIn M (aleph1In M)) (aleph2In M)) :
    HasInjectionIn M (TransitiveModel.funsIn M (aleph1In M) (aleph2In M)) (aleph2In M) := by
  have hω1M : aleph1In M ∈ M := aleph1In_mem
  have hω2M : aleph2In M ∈ M := aleph2In_mem
  have hPow1M := TransitiveModel.powersetIn_mem (M := M) hω1M
  have hP11M := TransitiveModel.prod_mem hω1M hω1M
  exact hasInjectionIn_trans (TransitiveModel.funsIn_mem hω1M hω2M)
    (TransitiveModel.funsIn_mem hω1M hPow1M) hω2M
    (hasInjectionIn_funsIn_of_codomain hω1M hω2M hPow1M hasInjectionIn_aleph2_powersetIn_aleph1)
    (hasInjectionIn_trans (TransitiveModel.funsIn_mem hω1M hPow1M)
      (TransitiveModel.powersetIn_mem hP11M) hω2M
      (hasInjectionIn_funsIn_powersetIn hω1M hω1M)
      (hasInjectionIn_trans (TransitiveModel.powersetIn_mem hP11M) hPow1M hω2M
        (hasInjectionIn_powersetIn_of_hasInjectionIn hP11M hω1M
          (hasInjectionIn_card_prod_self hω1M isCardinalIn_aleph1In (omega_subset_alephNatIn 1)))
        hPow1To2))

/-- Under `2^{ℵ₁} = ℵ₂`, `funsIn M ω ω₂^M ↪ ω₂^M`. -/
theorem hasInjectionIn_funsIn_omega_aleph2_of_pow1To2
    (hPow1To2 : HasInjectionIn M (TransitiveModel.powersetIn M (aleph1In M)) (aleph2In M)) :
    HasInjectionIn M (TransitiveModel.funsIn M ZFSet.omega.{u} (aleph2In M)) (aleph2In M) :=
  hasInjectionIn_trans (TransitiveModel.funsIn_mem TransitiveModel.omega_mem aleph2In_mem)
    (TransitiveModel.funsIn_mem aleph1In_mem aleph2In_mem) aleph2In_mem
    (hasInjectionIn_funsIn_of_domain_inj TransitiveModel.omega_mem aleph1In_mem aleph2In_mem
      (omega_subset_alephNatIn 2 ZFSet.omega_zero)
      (hasInjectionIn_of_subset TransitiveModel.omega_mem omega_subset_aleph1In))
    (hasInjectionIn_funsIn_aleph1_aleph2_of_pow1To2 hPow1To2)

/-- Under `2^{ℵ₁} = ℵ₂`, `cntSubsetsIn M P ↪ ω₂^M` for any nonempty `P ∈ M` with `P ↪ ω₂^M`. -/
theorem hasInjectionIn_cntSubsets_aleph2_of_pow1To2
    (hPow1To2 : HasInjectionIn M (TransitiveModel.powersetIn M (aleph1In M)) (aleph2In M))
    {P p₀ : ZFSet.{u}} (hPM : P ∈ M) (hp₀ : p₀ ∈ P)
    (hPInj : HasInjectionIn M P (aleph2In M)) :
    HasInjectionIn M (cntSubsetsIn M P) (aleph2In M) := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hω2M : aleph2In M ∈ M := aleph2In_mem
  have hCntM := cntSubsetsIn_mem hPM
  have hFPM := TransitiveModel.funsIn_mem hW hPM
  have hFunsPTo2 : HasInjectionIn M (TransitiveModel.funsIn M ZFSet.omega.{u} P) (aleph2In M) :=
    hasInjectionIn_trans hFPM (TransitiveModel.funsIn_mem hW hω2M) hω2M
      (hasInjectionIn_funsIn_of_codomain hW hPM hω2M hPInj)
      (hasInjectionIn_funsIn_omega_aleph2_of_pow1To2 hPow1To2)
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

/-- Under `2^{ℵ₁} = ℵ₂`, `fsNicePreorders M ↪ ω₂^M`. -/
theorem hasInjectionIn_fsNicePreorders_aleph2_of_pow1To2
    (hPow1To2 : HasInjectionIn M (TransitiveModel.powersetIn M (aleph1In M)) (aleph2In M)) :
    HasInjectionIn M (fsNicePreorders M) (aleph2In M) := by
  have hω1M : aleph1In M ∈ M := aleph1In_mem
  have hω2M : aleph2In M ∈ M := aleph2In_mem
  have hP11M := TransitiveModel.prod_mem hω1M hω1M
  have hDomM := fsDomain_mem (M := M) hω2M
  have hCntM := cntSubsetsIn_mem hDomM
  have hCntInj := hasInjectionIn_cntSubsets_aleph2_of_pow1To2 hPow1To2 hDomM
    (empty_mem_fsDomain hω2M) hasInjectionIn_fsDomain_aleph2
  have h0ω2 : (∅ : ZFSet.{u}) ∈ aleph2In M := omega_subset_alephNatIn 2 (zfNat_mem_omega 0)
  have h1 := hasInjectionIn_funsIn_of_codomain hP11M hCntM hω2M hCntInj
  have h2 := hasInjectionIn_funsIn_of_domain_inj hP11M hω1M hω2M h0ω2
    (hasInjectionIn_card_prod_self hω1M isCardinalIn_aleph1In (omega_subset_alephNatIn 1))
  exact hasInjectionIn_trans fsNicePreorders_mem (TransitiveModel.funsIn_mem hP11M hω2M) hω2M h1
    (hasInjectionIn_trans (TransitiveModel.funsIn_mem hP11M hω2M)
      (TransitiveModel.funsIn_mem hω1M hω2M) hω2M h2
      (hasInjectionIn_funsIn_aleph1_aleph2_of_pow1To2 hPow1To2))

/-- Under `2^{ℵ₁} = ℵ₂`, there exists a Solovay–Tennenbaum bookkeeping function
`book : ω₂^M → fsNicePreorders M` in `M` hitting every `F ∈ fsNicePreorders M` cofinally. -/
theorem exists_fsBookkeeping_of_pow1To2
    (hPow1To2 : HasInjectionIn M (TransitiveModel.powersetIn M (aleph1In M)) (aleph2In M)) :
    ∃ book ∈ M, ZFSet.IsFunc (aleph2In M) (fsNicePreorders M) book ∧
      ∀ F ∈ fsNicePreorders M, ∀ α₀ ∈ aleph2In M,
        ∃ α ∈ aleph2In M, α₀ ∈ α ∧ apply book α = F := by
  have hω1M : aleph1In M ∈ M := aleph1In_mem
  have hω2M : aleph2In M ∈ M := aleph2In_mem
  have hω2Ord : ZFSet.IsOrdinal (aleph2In M) := isOrdinal_aleph2In
  have hNiceM := fsNicePreorders_mem (M := M)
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
  obtain ⟨s, hsM, hsFunc, hsSurj⟩ := hasSurjectionIn_of_hasInjectionIn hNiceM hω2M hF₀In
    (hasInjectionIn_fsNicePreorders_aleph2_of_pow1To2 hPow1To2)
  have h0ω2 : (∅ : ZFSet.{u}) ∈ aleph2In M := omega_subset_alephNatIn 2 (zfNat_mem_omega 0)
  obtain ⟨π, hπM, hπFunc, hπSurj⟩ := hasSurjectionIn_of_hasInjectionIn
    (TransitiveModel.prod_mem hω2M hω2M) hω2M (ZFSet.pair_mem_prod.mpr ⟨h0ω2, h0ω2⟩)
    (hasInjectionIn_card_prod_self hω2M isCardinalIn_aleph2In (omega_subset_alephNatIn 2))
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
  by_contra hNo; push Not at hNo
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
        ∃ α δ, ρ 0 = ZFSet.pair α δ ∧ α ∈ ρ 1 ∧ δ ∈ ρ 2 ∧
          (ZFSet.pair α (ZFSet.pair (ρ 3) δ) ∈ ρ 4 ∨
           ((∀ δ' ∈ ρ 2, ZFSet.pair α (ZFSet.pair (ρ 3) δ') ∉ ρ 4) ∧ δ = ∅))) :=
      PureDelta0.bex_pair 0 ((PureDelta0.mem 1 3).and ((PureDelta0.mem 0 4).and
        ((hPairMem 1 5 0 6).or
          ((PureDelta0.ball 4 (hPairMem 2 6 0 7).not).and (PureDelta0.isEmpty 0)))))
    have hD1 := hRaw.toDefinable1 (M := M) [insert α₀ α₀, aleph2In M, γ, π] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl
      · exact hInsM
      · exact hω2M
      · exact TransitiveModel.trans hω2M hγ
      · exact hπM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem hInsM hω2M)
  have hSurj2 : HasSurjectionIn M (insert α₀ α₀) (aleph2In M) := by
    refine ⟨g, hgM, ⟨ZFSet.sep_subset, fun α hα => ?_⟩, fun δ hδ => ?_⟩
    · by_cases hHit : ∃ δ ∈ aleph2In M, ZFSet.pair α (ZFSet.pair γ δ) ∈ π
      · obtain ⟨δ, hδ, hαp⟩ := hHit
        refine ⟨δ, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hα, hδ⟩, α, δ, rfl, hα, hδ,
          Or.inl hαp⟩, fun δ' hδ' => ?_⟩
        obtain ⟨_, _, _, hp, _, _, hαp' | ⟨hNo', _⟩⟩ := ZFSet.mem_sep.mp hδ'
        · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
          exact (ZFSet.pair_inj.mp ((isFunction_of_isFunc hπFunc).2 α _ _ hαp' hαp)).2
        · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp hp; exact (hNo' δ hδ hαp).elim
      · push Not at hHit
        refine ⟨∅, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hα, h0ω2⟩, α, ∅, rfl, hα, h0ω2,
          Or.inr ⟨hHit, rfl⟩⟩, fun δ' hδ' => ?_⟩
        obtain ⟨_, _, _, hp, _, hδ'2, hαp' | ⟨_, rfl⟩⟩ := ZFSet.mem_sep.mp hδ'
        · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; exact (hHit δ' hδ'2 hαp').elim
        · exact (ZFSet.pair_inj.mp hp).2
    · obtain ⟨α, hα2, hαp⟩ := hπSurj (ZFSet.pair γ δ) (ZFSet.pair_mem_prod.mpr ⟨hγ, hδ⟩)
      have hαLe : α ∈ insert α₀ α₀ := by
        rcases ZFSet.IsOrdinal.mem_trichotomous (hω2Ord.mem hα2) (hω2Ord.mem hα₀) with
          hlt | rfl | hgt
        · exact ZFSet.mem_insert_of_mem _ hlt
        · exact ZFSet.mem_insert _ _
        · have hBookPair : ZFSet.pair α F ∈ book :=
            ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hα2, hFN⟩,
              α, F, rfl, hα2, hFN, γ, hγ, δ, hδ, hαp, hγF⟩
          exact (hNo α hα2 hgt (apply_eq_of_mem (isFunction_of_isFunc hBookFunc) hBookPair)).elim
      exact ⟨α, hαLe, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hαLe, hδ⟩, α, δ, rfl, hαLe, hδ,
        Or.inl hαp⟩⟩
  have hIns2 : insert α₀ α₀ ∈ aleph2In M := by
    have hLim := isSuccLimit_rank_of_isCardinalIn hω2M isCardinalIn_aleph2In
      (omega_subset_alephNatIn 2)
    have hLt : α₀.rank < (aleph2In M).rank := by
      rw [← Ordinal.toZFSet_mem_toZFSet_iff, (hω2Ord.mem hα₀).toZFSet_rank_eq,
        hω2Ord.toZFSet_rank_eq]; exact hα₀
    rw [← hω2Ord.toZFSet_rank_eq, ← (hω2Ord.mem hα₀).toZFSet_rank_eq, ← toZFSet_succ]
    exact Ordinal.toZFSet_mem_toZFSet_iff.mpr (hLim.succ_lt hLt)
  exact isCardinalIn_aleph2In.2 (insert α₀ α₀) hIns2
    (hasInjectionIn_of_hasSurjectionIn hω2M hInsM hSurj2)

/-- Forcing over any CTM `M` satisfying `2^{ℵ₁} = ℵ₂` with any ccc poset of size `≤ ℵ₂`
preserves `𝒫(ω) ↪ ω₂` and `𝒫(ω₁) ↪ ω₂`. -/
theorem ccc_aleph2_poset_pow1To2_of_pow1To2 (M : CTM.{u}) (poset : ForcingPoset M.carrier)
    (hccc : HasCCC M.carrier poset)
    (hPInj : HasInjectionIn M.carrier poset.P (aleph2In M.carrier))
    (hPow1To2 : HasInjectionIn M.carrier
      (TransitiveModel.powersetIn M.carrier (aleph1In M.carrier)) (aleph2In M.carrier))
    {G : Set ZFSet.{u}} (hG : IsGeneric poset G) :
    let MG := (M.extend poset hG).carrier
    HasInjectionIn MG (TransitiveModel.powersetIn MG ZFSet.omega) (aleph2In MG) ∧
    HasInjectionIn MG (TransitiveModel.powersetIn MG (aleph1In MG)) (aleph2In MG) := by
  let MG := (M.extend poset hG).carrier
  obtain ⟨fW, hfWM, hfWInj, f1, hf1M, hf1Inj, hFWM, hF1M⟩ :
      ∃ (fW : ZFSet.{u}), fW ∈ M.carrier ∧
        IsInjection (TransitiveModel.funsIn M.carrier ZFSet.omega (antichainsIn M.carrier poset))
          (aleph2In M.carrier) fW ∧
      ∃ (f1 : ZFSet.{u}), f1 ∈ M.carrier ∧
        IsInjection (TransitiveModel.funsIn M.carrier (aleph1In M.carrier)
          (antichainsIn M.carrier poset)) (aleph2In M.carrier) f1 ∧
      TransitiveModel.funsIn M.carrier ZFSet.omega (antichainsIn M.carrier poset) ∈ M.carrier ∧
      TransitiveModel.funsIn M.carrier (aleph1In M.carrier)
        (antichainsIn M.carrier poset) ∈ M.carrier := by
    have : TransitiveModel M.carrier := M.model
    have hAntTo2 : HasInjectionIn M.carrier (antichainsIn M.carrier poset) (aleph2In M.carrier) :=
      hasInjectionIn_trans (antichainsIn_mem poset) (cntSubsetsIn_mem poset.P_mem) aleph2In_mem
        (hasInjectionIn_of_subset (antichainsIn_mem poset) fun A hA =>
          let ⟨hAM, hAnti⟩ := (mem_antichainsIn poset).mp hA
          (mem_cntSubsetsIn poset.P_mem).mpr ⟨hAM, hAnti.1, hccc A hAM hAnti⟩)
        (hasInjectionIn_cntSubsets_aleph2_of_pow1To2 hPow1To2 poset.P_mem poset.one_mem_P hPInj)
    have hFWM := TransitiveModel.funsIn_mem TransitiveModel.omega_mem (antichainsIn_mem poset)
    have hF1M := TransitiveModel.funsIn_mem aleph1In_mem (antichainsIn_mem poset)
    obtain ⟨fW, hfWM, hfWInj⟩ := hasInjectionIn_trans hFWM
      (TransitiveModel.funsIn_mem TransitiveModel.omega_mem aleph2In_mem) aleph2In_mem
      (hasInjectionIn_funsIn_of_codomain TransitiveModel.omega_mem (antichainsIn_mem poset)
        aleph2In_mem hAntTo2)
      (hasInjectionIn_funsIn_omega_aleph2_of_pow1To2 hPow1To2)
    obtain ⟨f1, hf1M, hf1Inj⟩ := hasInjectionIn_trans hF1M
      (TransitiveModel.funsIn_mem aleph1In_mem aleph2In_mem) aleph2In_mem
      (hasInjectionIn_funsIn_of_codomain aleph1In_mem (antichainsIn_mem poset)
        aleph2In_mem hAntTo2)
      (hasInjectionIn_funsIn_aleph1_aleph2_of_pow1To2 hPow1To2)
    exact ⟨fW, hfWM, hfWInj, f1, hf1M, hf1Inj, hFWM, hF1M⟩
  have h1Eq : aleph1In MG = aleph1In M.carrier := ccc_aleph1In_eq M poset hccc hG
  have h2Eq : aleph2In MG = aleph2In M.carrier := ccc_aleph2In_eq M poset hccc hG
  have h1 := ccc_powersetIn_injects_funsIn_antichains M poset hG
    (TransitiveModel.omega_mem (M := M.carrier))
  have h2 := ccc_powersetIn_injects_funsIn_antichains M poset hG (aleph1In_mem (M := M.carrier))
  have : TransitiveModel MG := (M.extend poset hG).model
  have hPowWMG := TransitiveModel.powersetIn_mem (M := MG) TransitiveModel.omega_mem
  have hPow1MG := TransitiveModel.powersetIn_mem (M := MG) aleph1In_mem
  refine ⟨hasInjectionIn_trans hPowWMG (subset_genericExtension poset hG.one_mem hFWM) aleph2In_mem
    h1 ⟨fW, subset_genericExtension poset hG.one_mem hfWM, by rw [h2Eq]; exact hfWInj⟩, ?_⟩
  have hPow1M' : TransitiveModel.powersetIn MG (aleph1In M.carrier) ∈ MG := by
    rw [← h1Eq]; exact hPow1MG
  rw [h1Eq]
  exact hasInjectionIn_trans hPow1M' (subset_genericExtension poset hG.one_mem hF1M) aleph2In_mem h2
    ⟨f1, subset_genericExtension poset hG.one_mem hf1M, by rw [h2Eq]; exact hf1Inj⟩

end HelpersAndBookkeeping

/-! ### Section 2: NSV Tower, `nsvPoset`, `ExistsNSVTowerIn`, and `existsNSVTowerSentence` -/

section NSVDefinitions

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- An increasing `ω₁`-tower `A : ω₁^M → 𝒫^M(ω)` inside `M`: each `A(α)` is an infinite subset
of `ω`, and for `α < β < ω₁^M`, `A(α) \ A(β)` is finite (`AlmostSubset (A α) (A β)`) while
`A(β) \ A(α)` is infinite (`¬ AlmostSubset (A β) (A α)`). -/
def IsIncOmega1TowerIn (M : Set ZFSet.{u}) [TransitiveModel M] (A : ZFSet.{u}) : Prop :=
  ZFSet.IsFunc (aleph1In M) (TransitiveModel.powersetIn M ZFSet.omega) A ∧
  (∀ α ∈ aleph1In M, IsInfiniteSubOmega (apply A α)) ∧
  (∀ α ∈ aleph1In M, ∀ β ∈ aleph1In M, α ∈ β →
    AlmostSubset (apply A α) (apply A β) ∧ ¬ AlmostSubset (apply A β) (apply A α))

/-- Basic integer set `u_A(ξ, α, k) = (A(α) \ A(ξ)) \ k` for a triple `(ξ, α, k)`. -/
def nsvBasicSet (A ξ α k : ZFSet.{u}) : ZFSet.{u} :=
  (apply A α \ apply A ξ) \ k

/-- The set `S(C)` of triples `((ξ, α), k) ∈ (ω₁^M × ω₁^M) × ω` with `ξ < α` and
`(ξ, α] ∩ C = ∅` (Nyikos–Soukup–Veličković 1995, p. 15). -/
def nsvTriplesIn (M : Set ZFSet.{u}) [TransitiveModel M] (C : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun t => ∃ ξ ∈ aleph1In M, ∃ α ∈ aleph1In M, ∃ k ∈ ZFSet.omega,
      t = ZFSet.pair (ZFSet.pair ξ α) k ∧ ξ ∈ α ∧
      ∀ β ∈ C, ¬ (ξ ∈ β ∧ (β ∈ α ∨ β = α)))
    (ZFSet.prod (ZFSet.prod (aleph1In M) (aleph1In M)) ZFSet.omega)

theorem mem_nsvTriplesIn {C t : ZFSet.{u}} :
    t ∈ nsvTriplesIn M C ↔
      ∃ ξ ∈ aleph1In M, ∃ α ∈ aleph1In M, ∃ k ∈ ZFSet.omega,
        t = ZFSet.pair (ZFSet.pair ξ α) k ∧ ξ ∈ α ∧
        ∀ β ∈ C, ¬ (ξ ∈ β ∧ (β ∈ α ∨ β = α)) := by
  unfold nsvTriplesIn
  rw [ZFSet.mem_sep]
  constructor
  · exact And.right
  · rintro ⟨ξ, hξ, α, hα, k, hk, rfl, hξα, hDisj⟩
    exact ⟨ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, hα⟩, hk⟩,
      ξ, hξ, α, hα, k, hk, rfl, hξα, hDisj⟩

theorem nsvTriplesIn_mem {C : ZFSet.{u}} (hCM : C ∈ M) : nsvTriplesIn M C ∈ M := by
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ ξ ∈ ρ 1, ∃ α ∈ ρ 1, ∃ k ∈ ρ 2,
        (∃ p ∈ ρ 0, ∃ u ∈ p, ρ 0 = ZFSet.pair u k ∧ u = ZFSet.pair ξ α) ∧
        ξ ∈ α ∧ ∀ β ∈ ρ 3, ¬ (ξ ∈ β ∧ (β ∈ α ∨ β = α))) :=
    PureDelta0.bex 1 (PureDelta0.bex 2 (PureDelta0.bex 4
      ((PureDelta0.bex 3 (PureDelta0.bex 0
        ((PureDelta0.isPair 0 2 5).and (PureDelta0.isPair 4 3 0)))).and
       ((PureDelta0.mem 2 1).and (PureDelta0.ball 6
         ((PureDelta0.mem 3 0).and ((PureDelta0.mem 0 2).or (PureDelta0.eq 0 2))).not)))))
  have hD1 := hRaw.toDefinable1 (M := M) [aleph1In M, ZFSet.omega, C] (fun z hz => by
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
    rcases hz with rfl | rfl | rfl <;> assumption)
  exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
    refine exists_congr fun ξ => and_congr_right fun _ =>
      exists_congr fun α => and_congr_right fun _ =>
      exists_congr fun k => and_congr_right fun _ => and_congr ⟨?_, ?_⟩ Iff.rfl
    · rintro ⟨_, _, u, _, hp, rfl⟩; exact hp
    · intro hp
      exact ⟨{ZFSet.pair ξ α}, hp ▸ ZFSet.mem_pair.mpr (Or.inl rfl), ZFSet.pair ξ α,
        ZFSet.mem_singleton.mpr rfl, hp, rfl⟩)
    (TransitiveModel.prod_mem (TransitiveModel.prod_mem h1M h1M) hW)

theorem nsvTriplesIn_anti {C₀ C : ZFSet.{u}} (hSub : C₀ ⊆ C) :
    nsvTriplesIn M C ⊆ nsvTriplesIn M C₀ := fun t ht => by
  obtain ⟨ξ, hξ, α, hα, k, hk, rfl, hξα, hDisj⟩ := mem_nsvTriplesIn.mp ht
  exact mem_nsvTriplesIn.mpr ⟨ξ, hξ, α, hα, k, hk, rfl, hξα, fun β hβ => hDisj β (hSub hβ)⟩

/-- Pairwise disjointness of the basic sets indexed by `F₀` and `F₁`:
`(⋃_{t ∈ F₀} u_A(t)) ∩ (⋃_{t ∈ F₁} u_A(t)) = ∅`. -/
def NSVDisjoint (A F₀ F₁ : ZFSet.{u}) : Prop :=
  ∀ t₀ ∈ F₀, ∀ t₁ ∈ F₁,
    ∀ ξ₀ α₀ k₀, t₀ = ZFSet.pair (ZFSet.pair ξ₀ α₀) k₀ →
    ∀ ξ₁ α₁ k₁, t₁ = ZFSet.pair (ZFSet.pair ξ₁ α₁) k₁ →
    ∀ n, n ∈ nsvBasicSet A ξ₀ α₀ k₀ → n ∉ nsvBasicSet A ξ₁ α₁ k₁

theorem nsvBasicSet_mem_iff {A ξ α k n : ZFSet.{u}} :
    n ∈ nsvBasicSet A ξ α k ↔ n ∈ apply A α ∧ n ∉ apply A ξ ∧ n ∉ k := by
  simp only [nsvBasicSet, ZFSet.mem_sdiff, and_assoc]

/-- Underlying set of conditions of `nsvPoset M A C`. -/
def nsvPosetP (M : Set ZFSet.{u}) [TransitiveModel M] (A C : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun p =>
      ∃ F₀ ∈ nsvFinSubsetsIn M (nsvTriplesIn M C),
      ∃ F₁ ∈ nsvFinSubsetsIn M (nsvTriplesIn M C),
        p = ZFSet.pair F₀ F₁ ∧ NSVDisjoint A F₀ F₁)
    (ZFSet.prod (nsvFinSubsetsIn M (nsvTriplesIn M C)) (nsvFinSubsetsIn M (nsvTriplesIn M C)))

theorem nsvPosetP_mem {A C : ZFSet.{u}} (hAM : A ∈ M) (hCM : C ∈ M) :
    nsvPosetP M A C ∈ M := by
  have hSM := nsvTriplesIn_mem (M := M) hCM
  have hFinM := nsvFinSubsetsIn_mem (M := M) hSM
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hUM : ZFSet.sUnion (ran A) ∈ M := TransitiveModel.sUnion_mem (ran_mem hAM)
  have hMemApp (nI αI AI : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ a ∈ ran (ρ AI), ZFSet.pair (ρ αI) a ∈ ρ AI ∧ ρ nI ∈ a) :=
    PureDelta0.bex_ran AI ((PureDelta0.pair_mem (αI + 1) 0 (AI + 1)).and
      (PureDelta0.mem (nI + 1) 0))
  have hIsTriple (tI ξI αI kI : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ p ∈ ρ tI, ∃ u ∈ p, ρ tI = ZFSet.pair u (ρ kI) ∧ u = ZFSet.pair (ρ ξI) (ρ αI)) :=
    PureDelta0.bex tI (PureDelta0.bex 0
      ((PureDelta0.isPair 0 (kI + 2) (tI + 2)).and (PureDelta0.isPair (ξI + 2) (αI + 2) 0)))
  have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ F₀ ∈ ρ 1, ∃ F₁ ∈ ρ 1, ρ 0 = ZFSet.pair F₀ F₁ ∧
        ∀ t₀ ∈ F₀, ∀ t₁ ∈ F₁,
          ∀ ξ₀ ∈ ρ 2, ∀ α₀ ∈ ρ 2, ∀ k₀ ∈ ρ 3,
            (∃ q ∈ t₀, ∃ u ∈ q, t₀ = ZFSet.pair u k₀ ∧ u = ZFSet.pair ξ₀ α₀) →
          ∀ ξ₁ ∈ ρ 2, ∀ α₁ ∈ ρ 2, ∀ k₁ ∈ ρ 3,
            (∃ q ∈ t₁, ∃ u ∈ q, t₁ = ZFSet.pair u k₁ ∧ u = ZFSet.pair ξ₁ α₁) →
          ∀ n ∈ ρ 5,
            ((∃ a ∈ ran (ρ 4), ZFSet.pair α₀ a ∈ ρ 4 ∧ n ∈ a) ∧
             ¬ (∃ a ∈ ran (ρ 4), ZFSet.pair ξ₀ a ∈ ρ 4 ∧ n ∈ a) ∧ n ∉ k₀) →
            ¬ ((∃ a ∈ ran (ρ 4), ZFSet.pair α₁ a ∈ ρ 4 ∧ n ∈ a) ∧
               ¬ (∃ a ∈ ran (ρ 4), ZFSet.pair ξ₁ a ∈ ρ 4 ∧ n ∈ a) ∧ n ∉ k₁)) :=
    PureDelta0.bex 1 (PureDelta0.bex 2 ((PureDelta0.isPair 1 0 2).and
      (PureDelta0.ball 1 (PureDelta0.ball 1
        (PureDelta0.ball 6 (PureDelta0.ball 7 (PureDelta0.ball 9
          ((hIsTriple 4 2 1 0).imp
            (PureDelta0.ball 9 (PureDelta0.ball 10 (PureDelta0.ball 12
              ((hIsTriple 6 2 1 0).imp
                (PureDelta0.ball 15
                  (((hMemApp 0 5 15).and
                    ((hMemApp 0 6 15).not.and (PureDelta0.mem 0 4).not)).imp
                   ((hMemApp 0 2 15).and ((hMemApp 0 3 15).not.and
                     (PureDelta0.mem 0 1).not)).not))))))))))))))
  have hD1 := hRaw.toDefinable1 (M := M)
    [nsvFinSubsetsIn M (nsvTriplesIn M C), aleph1In M, ZFSet.omega, A, ZFSet.sUnion (ran A)]
    (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl <;> assumption)
  exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
    have hAppIff : ∀ α n, (∃ a ∈ ran A, ZFSet.pair α a ∈ A ∧ n ∈ a) ↔ n ∈ apply A α :=
      fun α n => by
        simp only [apply, ZFSet.mem_sUnion, ZFSet.mem_sep]
        exact ⟨fun ⟨a, ha, hαa, hna⟩ => ⟨a, ⟨ha, hαa⟩, hna⟩,
          fun ⟨a, ⟨ha, hαa⟩, hna⟩ => ⟨a, ha, hαa, hna⟩⟩
    have hTrIff : ∀ t ξ α k, (∃ q ∈ t, ∃ u ∈ q, t = ZFSet.pair u k ∧ u = ZFSet.pair ξ α) ↔
        t = ZFSet.pair (ZFSet.pair ξ α) k := fun t ξ α k =>
      ⟨fun ⟨_, _, u, _, ht, hu⟩ => hu ▸ ht,
       fun ht => ⟨{ZFSet.pair ξ α}, ht ▸ ZFSet.mem_pair.mpr (Or.inl rfl),
         ZFSet.pair ξ α, ZFSet.mem_singleton.mpr rfl, ht, rfl⟩⟩
    refine exists_congr fun F₀ => and_congr_right fun hF₀ =>
      exists_congr fun F₁ => and_congr_right fun hF₁ => and_congr_right fun _ => ?_
    have hF₀Sub := ((mem_nsvFinSubsetsIn hSM).mp hF₀).2.1
    have hF₁Sub := ((mem_nsvFinSubsetsIn hSM).mp hF₁).2.1
    simp only [hAppIff, NSVDisjoint, nsvBasicSet_mem_iff]
    constructor
    · intro h t₀ ht₀ t₁ ht₁ ξ₀ α₀ k₀ ht₀Eq ξ₁ α₁ k₁ ht₁Eq n hn₀ hn₁
      obtain ⟨ξ₀', hξ₀', α₀', hα₀', k₀', hk₀', ht₀', _, _⟩ := mem_nsvTriplesIn.mp (hF₀Sub ht₀)
      obtain ⟨ξ₁', hξ₁', α₁', hα₁', k₁', hk₁', ht₁', _, _⟩ := mem_nsvTriplesIn.mp (hF₁Sub ht₁)
      obtain ⟨h01, rfl⟩ := ZFSet.pair_inj.mp (ht₀Eq.symm.trans ht₀')
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h01
      obtain ⟨h11, rfl⟩ := ZFSet.pair_inj.mp (ht₁Eq.symm.trans ht₁')
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h11
      have hnU : n ∈ ZFSet.sUnion (ran A) := by
        obtain ⟨a, ha, hna⟩ := ZFSet.mem_sUnion.mp hn₀.1
        exact ZFSet.mem_sUnion.mpr ⟨a, (ZFSet.mem_sep.mp ha).1, hna⟩
      exact h t₀ ht₀ t₁ ht₁ ξ₀ hξ₀' α₀ hα₀' k₀ hk₀' ((hTrIff t₀ ξ₀ α₀ k₀).mpr ht₀Eq)
        ξ₁ hξ₁' α₁ hα₁' k₁ hk₁' ((hTrIff t₁ ξ₁ α₁ k₁).mpr ht₁Eq) n hnU hn₀ hn₁
    · intro h t₀ ht₀ t₁ ht₁ ξ₀ _ α₀ _ k₀ _ ht₀Eq ξ₁ _ α₁ _ k₁ _ ht₁Eq n _ hn₀ hn₁
      exact h t₀ ht₀ t₁ ht₁ ξ₀ α₀ k₀ ((hTrIff t₀ ξ₀ α₀ k₀).mp ht₀Eq)
        ξ₁ α₁ k₁ ((hTrIff t₁ ξ₁ α₁ k₁).mp ht₁Eq) n hn₀ hn₁)
    (TransitiveModel.prod_mem hFinM hFinM)

/-- The NSV forcing poset `P(A, C)` inside `M` (Nyikos–Soukup–Veličković 1995, p. 15):
conditions are pairs `(F₀, F₁)` of finite subsets of `S(C)` with `NSVDisjoint A F₀ F₁`,
ordered by coordinatewise reverse inclusion (`(F₀, F₁) ≤ (G₀, G₁) ↔ G₀ ⊆ F₀ ∧ G₁ ⊆ F₁`),
with top element `(∅, ∅)`. -/
def nsvPoset (M : Set ZFSet.{u}) [TransitiveModel M]
    (A C : ZFSet.{u}) (hAM : A ∈ M) (hCM : C ∈ M) : ForcingPoset M where
  P := nsvPosetP M A C
  le := ZFSet.sep (fun pr =>
      ∃ p ∈ nsvPosetP M A C, ∃ q ∈ nsvPosetP M A C, pr = ZFSet.pair p q ∧
        ∃ F₀ F₁, p = ZFSet.pair F₀ F₁ ∧ ∃ G₀ G₁, q = ZFSet.pair G₀ G₁ ∧ G₀ ⊆ F₀ ∧ G₁ ⊆ F₁)
    (ZFSet.prod (nsvPosetP M A C) (nsvPosetP M A C))
  one := ZFSet.pair ∅ ∅
  P_mem := nsvPosetP_mem hAM hCM
  le_mem := by
    have hPM := nsvPosetP_mem (M := M) hAM hCM
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ p ∈ ρ 1, ∃ q ∈ ρ 1, ρ 0 = ZFSet.pair p q ∧
          ∃ F₀ F₁, p = ZFSet.pair F₀ F₁ ∧ ∃ G₀ G₁, q = ZFSet.pair G₀ G₁ ∧ G₀ ⊆ F₀ ∧ G₁ ⊆ F₁) :=
      PureDelta0.bex 1 (PureDelta0.bex 2 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex_pair 1 (PureDelta0.bex_pair 2
          ((PureDelta0.subset 1 3).and (PureDelta0.subset 0 2))))))
    have hD1 := hRaw.toDefinable1 (M := M) [nsvPosetP M A C]
      (fun z hz => by simp only [List.mem_singleton] at hz; exact hz ▸ hPM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero])
      (TransitiveModel.prod_mem hPM hPM)
  one_mem := TransitiveModel.pair_mem (TransitiveModel.empty_mem M) (TransitiveModel.empty_mem M)
  one_mem_P := by
    have h0Fin : (∅ : ZFSet.{u}) ∈ nsvFinSubsetsIn M (nsvTriplesIn M C) :=
      (mem_nsvFinSubsetsIn (nsvTriplesIn_mem hCM)).mpr
        ⟨TransitiveModel.empty_mem M, ZFSet.empty_subset _, isFiniteIn_empty⟩
    exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨h0Fin, h0Fin⟩, ∅, h0Fin, ∅, h0Fin, rfl,
      fun _ h => (ZFSet.notMem_empty _ h).elim⟩
  le_subset := ZFSet.sep_subset
  le_refl := fun p hp => by
    obtain ⟨_, F₀, _, F₁, _, rfl, _⟩ := ZFSet.mem_sep.mp hp
    exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp, hp⟩, _, hp, _, hp, rfl,
      F₀, F₁, rfl, F₀, F₁, rfl, fun _ h => h, fun _ h => h⟩
  le_trans := fun p q r hpq hqr => by
    obtain ⟨_, _, hp, _, _, h1, F₀, F₁, rfl, G₀, G₁, rfl, hGF₀, hGF₁⟩ := ZFSet.mem_sep.mp hpq
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1
    obtain ⟨_, _, _, _, hr, h2, G₀', G₁', hGeq, H₀, H₁, rfl, hHG₀, hHG₁⟩ := ZFSet.mem_sep.mp hqr
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h2
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hGeq
    exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp, hr⟩, _, hp, _, hr, rfl,
      F₀, F₁, rfl, H₀, H₁, rfl, fun x hx => hGF₀ (hHG₀ hx), fun x hx => hGF₁ (hHG₁ hx)⟩
  le_one := fun p hp => by
    have h0Fin : (∅ : ZFSet.{u}) ∈ nsvFinSubsetsIn M (nsvTriplesIn M C) :=
      (mem_nsvFinSubsetsIn (nsvTriplesIn_mem hCM)).mpr
        ⟨TransitiveModel.empty_mem M, ZFSet.empty_subset _, isFiniteIn_empty⟩
    have hOneP : ZFSet.pair (∅ : ZFSet.{u}) ∅ ∈ nsvPosetP M A C :=
      ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨h0Fin, h0Fin⟩, ∅, h0Fin, ∅, h0Fin,
        rfl, fun _ h => (ZFSet.notMem_empty _ h).elim⟩
    obtain ⟨_, F₀, _, F₁, _, rfl, _⟩ := ZFSet.mem_sep.mp hp
    exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp, hOneP⟩, _, hp, _, hOneP, rfl,
      F₀, F₁, rfl, ∅, ∅, rfl, ZFSet.empty_subset _, ZFSet.empty_subset _⟩

theorem mem_nsvPoset_P {A C p : ZFSet.{u}} (hAM : A ∈ M) (hCM : C ∈ M) :
    p ∈ (nsvPoset M A C hAM hCM).P ↔
      ∃ F₀ ∈ nsvFinSubsetsIn M (nsvTriplesIn M C),
      ∃ F₁ ∈ nsvFinSubsetsIn M (nsvTriplesIn M C),
        p = ZFSet.pair F₀ F₁ ∧ NSVDisjoint A F₀ F₁ := by
  dsimp only [nsvPoset, nsvPosetP]
  rw [ZFSet.mem_sep]
  exact ⟨And.right, fun ⟨F₀, h0, F₁, h1, hp, hd⟩ =>
    ⟨hp ▸ ZFSet.pair_mem_prod.mpr ⟨h0, h1⟩, F₀, h0, F₁, h1, hp, hd⟩⟩

theorem nsvPoset_le_iff {A C F₀ F₁ G₀ G₁ : ZFSet.{u}} (hAM : A ∈ M) (hCM : C ∈ M)
    (hp : ZFSet.pair F₀ F₁ ∈ (nsvPoset M A C hAM hCM).P)
    (hq : ZFSet.pair G₀ G₁ ∈ (nsvPoset M A C hAM hCM).P) :
    (nsvPoset M A C hAM hCM).Le (ZFSet.pair F₀ F₁) (ZFSet.pair G₀ G₁) ↔
      G₀ ⊆ F₀ ∧ G₁ ⊆ F₁ := by
  change ZFSet.pair (ZFSet.pair F₀ F₁) (ZFSet.pair G₀ G₁) ∈ (nsvPoset M A C hAM hCM).le ↔ _
  dsimp only [nsvPoset]
  rw [ZFSet.mem_sep]
  constructor
  · rintro ⟨_, _, _, _, _, heq, F₀', F₁', hF, G₀', G₁', hG, h0, h1⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hF
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hG
    exact ⟨h0, h1⟩
  · rintro ⟨h0, h1⟩
    exact ⟨ZFSet.pair_mem_prod.mpr ⟨hp, hq⟩, _, hp, _, hq, rfl, F₀, F₁, rfl, G₀, G₁, rfl, h0, h1⟩

theorem nsvPoset_compat_iff {A C F₀ F₁ G₀ G₁ : ZFSet.{u}} (hAM : A ∈ M) (hCM : C ∈ M)
    (hp : ZFSet.pair F₀ F₁ ∈ (nsvPoset M A C hAM hCM).P)
    (hq : ZFSet.pair G₀ G₁ ∈ (nsvPoset M A C hAM hCM).P) :
    (nsvPoset M A C hAM hCM).Compat (ZFSet.pair F₀ F₁) (ZFSet.pair G₀ G₁) ↔
      NSVDisjoint A F₀ G₁ ∧ NSVDisjoint A G₀ F₁ := by
  obtain ⟨F₀', hF₀, F₁', hF₁, hpeq, hDisjP⟩ := (mem_nsvPoset_P hAM hCM).mp hp
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpeq
  obtain ⟨G₀', hG₀, G₁', hG₁, hqeq, hDisjQ⟩ := (mem_nsvPoset_P hAM hCM).mp hq
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hqeq
  constructor
  · rintro ⟨r, hrP, hrp, hrq⟩
    obtain ⟨H₀, _, H₁, _, rfl, hDisjH⟩ := (mem_nsvPoset_P hAM hCM).mp hrP
    obtain ⟨hFH₀, hFH₁⟩ := (nsvPoset_le_iff hAM hCM hrP hp).mp hrp
    obtain ⟨hGH₀, hGH₁⟩ := (nsvPoset_le_iff hAM hCM hrP hq).mp hrq
    exact ⟨fun t₀ ht₀ t₁ ht₁ => hDisjH t₀ (hFH₀ ht₀) t₁ (hGH₁ ht₁),
      fun t₀ ht₀ t₁ ht₁ => hDisjH t₀ (hGH₀ ht₀) t₁ (hFH₁ ht₁)⟩
  · rintro ⟨hFG, hGF⟩
    have hSM := nsvTriplesIn_mem (M := M) hCM
    obtain ⟨hF₀M, hF₀S, hF₀Fin⟩ := (mem_nsvFinSubsetsIn hSM).mp hF₀
    obtain ⟨hF₁M, hF₁S, hF₁Fin⟩ := (mem_nsvFinSubsetsIn hSM).mp hF₁
    obtain ⟨hG₀M, hG₀S, hG₀Fin⟩ := (mem_nsvFinSubsetsIn hSM).mp hG₀
    obtain ⟨hG₁M, hG₁S, hG₁Fin⟩ := (mem_nsvFinSubsetsIn hSM).mp hG₁
    have hU0 : F₀ ∪ G₀ ∈ nsvFinSubsetsIn M (nsvTriplesIn M C) :=
      (mem_nsvFinSubsetsIn hSM).mpr ⟨TransitiveModel.union_mem hF₀M hG₀M,
        fun t ht => (ZFSet.mem_union.mp ht).elim (fun h => hF₀S h) (fun h => hG₀S h),
        isFiniteIn_union hF₀M hG₀M hF₀Fin hG₀Fin⟩
    have hU1 : F₁ ∪ G₁ ∈ nsvFinSubsetsIn M (nsvTriplesIn M C) :=
      (mem_nsvFinSubsetsIn hSM).mpr ⟨TransitiveModel.union_mem hF₁M hG₁M,
        fun t ht => (ZFSet.mem_union.mp ht).elim (fun h => hF₁S h) (fun h => hG₁S h),
        isFiniteIn_union hF₁M hG₁M hF₁Fin hG₁Fin⟩
    have hrP : ZFSet.pair (F₀ ∪ G₀) (F₁ ∪ G₁) ∈ (nsvPoset M A C hAM hCM).P :=
      (mem_nsvPoset_P hAM hCM).mpr ⟨F₀ ∪ G₀, hU0, F₁ ∪ G₁, hU1, rfl, fun t₀ ht₀ t₁ ht₁ => by
        rcases ZFSet.mem_union.mp ht₀ with h0 | h0 <;>
          rcases ZFSet.mem_union.mp ht₁ with h1 | h1
        · exact hDisjP t₀ h0 t₁ h1
        · exact hFG t₀ h0 t₁ h1
        · exact hGF t₀ h0 t₁ h1
        · exact hDisjQ t₀ h0 t₁ h1⟩
    exact ⟨ZFSet.pair (F₀ ∪ G₀) (F₁ ∪ G₁), hrP,
      (nsvPoset_le_iff hAM hCM hrP hp).mpr ⟨fun _ h => ZFSet.mem_union.mpr (Or.inl h),
        fun _ h => ZFSet.mem_union.mpr (Or.inl h)⟩,
      (nsvPoset_le_iff hAM hCM hrP hq).mpr ⟨fun _ h => ZFSet.mem_union.mpr (Or.inr h),
        fun _ h => ZFSet.mem_union.mpr (Or.inr h)⟩⟩

/-- Anti-monotonicity of ccc for `nsvPoset`: if `C₀ ⊆ C` and `nsvPoset M A C₀` has ccc, then
`nsvPoset M A C` has ccc. -/
theorem nsvPoset_hasCCC_of_subset {A C₀ C : ZFSet.{u}} (hAM : A ∈ M) (hC₀M : C₀ ∈ M) (hCM : C ∈ M)
    (hSub : C₀ ⊆ C) (hCCC₀ : HasCCC M (nsvPoset M A C₀ hAM hC₀M)) :
    HasCCC M (nsvPoset M A C hAM hCM) := by
  intro U hUM hAnti
  have hPSub : (nsvPoset M A C hAM hCM).P ⊆ (nsvPoset M A C₀ hAM hC₀M).P := fun p hp => by
    obtain ⟨F₀, hF₀, F₁, hF₁, rfl, hDisj⟩ := (mem_nsvPoset_P hAM hCM).mp hp
    obtain ⟨hF₀M, hF₀S, hF₀Fin⟩ := (mem_nsvFinSubsetsIn (nsvTriplesIn_mem hCM)).mp hF₀
    obtain ⟨hF₁M, hF₁S, hF₁Fin⟩ := (mem_nsvFinSubsetsIn (nsvTriplesIn_mem hCM)).mp hF₁
    exact (mem_nsvPoset_P hAM hC₀M).mpr
      ⟨F₀, (mem_nsvFinSubsetsIn (nsvTriplesIn_mem hC₀M)).mpr
        ⟨hF₀M, fun t ht => nsvTriplesIn_anti hSub (hF₀S ht), hF₀Fin⟩,
       F₁, (mem_nsvFinSubsetsIn (nsvTriplesIn_mem hC₀M)).mpr
        ⟨hF₁M, fun t ht => nsvTriplesIn_anti hSub (hF₁S ht), hF₁Fin⟩, rfl, hDisj⟩
  refine hCCC₀ U hUM ⟨fun p hp => hPSub (hAnti.1 hp), fun p hp q hq hne hComp => ?_⟩
  obtain ⟨F₀, _, F₁, _, rfl, _⟩ := (mem_nsvPoset_P hAM hCM).mp (hAnti.1 hp)
  obtain ⟨G₀, _, G₁, _, rfl, _⟩ := (mem_nsvPoset_P hAM hCM).mp (hAnti.1 hq)
  exact hAnti.2 _ hp _ hq hne
    ((nsvPoset_compat_iff hAM hCM (hAnti.1 hp) (hAnti.1 hq)).mpr
      ((nsvPoset_compat_iff hAM hC₀M (hPSub (hAnti.1 hp)) (hPSub (hAnti.1 hq))).mp hComp))

/-- `σ`-centredness of a forcing poset inside `M`: `poset.P` admits a map `f : P → ω` in `M`
whose fibers are centred (every finite subset of a fiber has a common lower bound in `poset.P`). -/
def nsvIsSigmaCentredIn (M : Set ZFSet.{u}) [TransitiveModel M] (poset : ForcingPoset M) : Prop :=
  ∃ f ∈ M, ZFSet.IsFunc poset.P ZFSet.omega f ∧
    ∀ n ∈ ZFSet.omega, ∀ F ∈ nsvFinSubsetsIn M poset.P,
      (∀ p ∈ F, ZFSet.pair p n ∈ f) → ∃ r ∈ poset.P, ∀ p ∈ F, poset.Le r p

/-- Every `σ`-centred forcing poset in `M` satisfies the countable chain condition in `M`. -/
theorem nsvIsSigmaCentredIn_implies_hasCCC {poset : ForcingPoset M}
    (hSC : nsvIsSigmaCentredIn M poset) : HasCCC M poset := by
  obtain ⟨f, hfM, hfFunc, hCent⟩ := hSC
  intro A hAM hAnti
  let g := ZFSet.sep (fun pr => ∃ p ∈ A, ∃ n ∈ ZFSet.omega, pr = ZFSet.pair p n ∧ pr ∈ f)
    (ZFSet.prod A ZFSet.omega)
  have hgM : g ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ p ∈ ρ 1, ∃ n ∈ ρ 2, ρ 0 = ZFSet.pair p n ∧ ρ 0 ∈ ρ 3) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and (PureDelta0.mem 2 5)))
    have hD1 := hRaw.toDefinable1 (M := M) [A, ZFSet.omega, f] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl
      · exact hAM
      · exact TransitiveModel.omega_mem
      · exact hfM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.prod_mem hAM TransitiveModel.omega_mem)
  refine ⟨g, hgM, ⟨ZFSet.sep_subset, fun p hp => ?_⟩, fun p₁ hp₁ p₂ hp₂ n hnW h1 h2 => ?_⟩
  · obtain ⟨n, hpn, hU⟩ := hfFunc.2 p (hAnti.1 hp)
    have hnW := (ZFSet.pair_mem_prod.mp (hfFunc.1 hpn)).2
    refine ⟨n, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp, hnW⟩, p, hp, n, hnW, rfl, hpn⟩,
      fun n' hn' => by
        obtain ⟨_, _, _, _, _, _, hpf'⟩ := ZFSet.mem_sep.mp hn'
        exact hU n' hpf'⟩
  · by_contra hne
    obtain ⟨_, _, _, _, _, _, h1f⟩ := ZFSet.mem_sep.mp h1
    obtain ⟨_, _, _, _, _, _, h2f⟩ := ZFSet.mem_sep.mp h2
    have hp₁M := TransitiveModel.trans hAM hp₁
    have hp₂M := TransitiveModel.trans hAM hp₂
    have hPairFin : ({p₁, p₂} : ZFSet.{u}) ∈ nsvFinSubsetsIn M poset.P :=
      (mem_nsvFinSubsetsIn poset.P_mem).mpr
        ⟨TransitiveModel.upair_mem hp₁M hp₂M,
         fun p hp => (ZFSet.mem_pair.mp hp).elim (fun h => h ▸ hAnti.1 hp₁)
           (fun h => h ▸ hAnti.1 hp₂),
         isFiniteIn_insert hp₁M (TransitiveModel.singleton_mem hp₂M)
           (isFiniteIn_insert hp₂M (TransitiveModel.empty_mem M) isFiniteIn_empty)⟩
    obtain ⟨r, hrP, hrLe⟩ := hCent n hnW {p₁, p₂} hPairFin fun p hp =>
      (ZFSet.mem_pair.mp hp).elim (fun h => h ▸ h1f) (fun h => h ▸ h2f)
    exact hAnti.2 p₁ hp₁ p₂ hp₂ hne
      ⟨r, hrP, hrLe p₁ (ZFSet.mem_pair.mpr (Or.inl rfl)),
        hrLe p₂ (ZFSet.mem_pair.mpr (Or.inr rfl))⟩

/-- Predicate expressing that `XSeq(n)` separates condition `p = (F₀, F₁)` in `nsvPoset M A C`. -/
private def NSVSepGood (A XSeq p n : ZFSet.{u}) : Prop :=
  ∃ F₀ F₁, p = ZFSet.pair F₀ F₁ ∧
    (∀ t ∈ F₀, ∀ ξ α k, t = ZFSet.pair (ZFSet.pair ξ α) k →
      ∀ m ∈ nsvBasicSet A ξ α k, m ∈ apply XSeq n) ∧
    (∀ t ∈ F₁, ∀ ξ α k, t = ZFSet.pair (ZFSet.pair ξ α) k →
      ∀ m ∈ nsvBasicSet A ξ α k, m ∉ apply XSeq n)

private theorem nsvSepMap_mem {A C XSeq : ZFSet.{u}}
    (hAM : A ∈ M) (hCM : C ∈ M) (hXM : XSeq ∈ M) :
    ZFSet.sep (fun pr => ∃ p ∈ (nsvPoset M A C hAM hCM).P, ∃ n ∈ ZFSet.omega,
        pr = ZFSet.pair p n ∧ NSVSepGood A XSeq p n ∧ ∀ n' ∈ n, ¬ NSVSepGood A XSeq p n')
      (ZFSet.prod (nsvPoset M A C hAM hCM).P ZFSet.omega) ∈ M := by
  let P := (nsvPoset M A C hAM hCM).P
  have hPM : P ∈ M := (nsvPoset M A C hAM hCM).P_mem
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have hUM : ZFSet.sUnion (ran A) ∈ M := TransitiveModel.sUnion_mem (ran_mem hAM)
  have hMemApp (nI αI AI : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ a ∈ ran (ρ AI), ZFSet.pair (ρ αI) a ∈ ρ AI ∧ ρ nI ∈ a) :=
    PureDelta0.bex_ran AI ((PureDelta0.pair_mem (αI + 1) 0 (AI + 1)).and
      (PureDelta0.mem (nI + 1) 0))
  have hIsTriple (tI ξI αI kI : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ q ∈ ρ tI, ∃ u ∈ q, ρ tI = ZFSet.pair u (ρ kI) ∧ u = ZFSet.pair (ρ ξI) (ρ αI)) :=
    PureDelta0.bex tI (PureDelta0.bex 0
      ((PureDelta0.isPair 0 (kI + 2) (tI + 2)).and (PureDelta0.isPair (ξI + 2) (αI + 2) 0)))
  have hGoodRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ F₀ F₁, ρ 0 = ZFSet.pair F₀ F₁ ∧
        (∀ t ∈ F₀, ∀ ξ ∈ ρ 2, ∀ α ∈ ρ 2, ∀ k ∈ ρ 3,
          (∃ q ∈ t, ∃ u ∈ q, t = ZFSet.pair u k ∧ u = ZFSet.pair ξ α) →
          ∀ m ∈ ρ 5,
            ((∃ a ∈ ran (ρ 4), ZFSet.pair α a ∈ ρ 4 ∧ m ∈ a) ∧
             ¬ (∃ a ∈ ran (ρ 4), ZFSet.pair ξ a ∈ ρ 4 ∧ m ∈ a) ∧ m ∉ k) →
            ∃ x ∈ ran (ρ 6), ZFSet.pair (ρ 1) x ∈ ρ 6 ∧ m ∈ x) ∧
        (∀ t ∈ F₁, ∀ ξ ∈ ρ 2, ∀ α ∈ ρ 2, ∀ k ∈ ρ 3,
          (∃ q ∈ t, ∃ u ∈ q, t = ZFSet.pair u k ∧ u = ZFSet.pair ξ α) →
          ∀ m ∈ ρ 5,
            ((∃ a ∈ ran (ρ 4), ZFSet.pair α a ∈ ρ 4 ∧ m ∈ a) ∧
             ¬ (∃ a ∈ ran (ρ 4), ZFSet.pair ξ a ∈ ρ 4 ∧ m ∈ a) ∧ m ∉ k) →
            ¬ ∃ x ∈ ran (ρ 6), ZFSet.pair (ρ 1) x ∈ ρ 6 ∧ m ∈ x)) :=
    PureDelta0.bex_pair 0
      ((PureDelta0.ball 1 (PureDelta0.ball 5 (PureDelta0.ball 6 (PureDelta0.ball 8
        ((hIsTriple 3 2 1 0).imp (PureDelta0.ball 11
          (((hMemApp 0 2 11).and ((hMemApp 0 3 11).not.and (PureDelta0.mem 0 1).not)).imp
            (hMemApp 0 8 13)))))))).and
       (PureDelta0.ball 0 (PureDelta0.ball 5 (PureDelta0.ball 6 (PureDelta0.ball 8
        ((hIsTriple 3 2 1 0).imp (PureDelta0.ball 11
          (((hMemApp 0 2 11).and ((hMemApp 0 3 11).not.and (PureDelta0.mem 0 1).not)).imp
            (hMemApp 0 8 13).not))))))))
  let idx1 : ℕ → ℕ | 0 => 1 | 1 => 0 | 2 => 5 | 3 => 4 | 4 => 6 | 5 => 7 | _ => 8
  let idx2 : ℕ → ℕ | 0 => 2 | 1 => 0 | 2 => 6 | 3 => 5 | 4 => 7 | 5 => 8 | _ => 9
  have hRaw : PureDelta0 _ :=
    PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
      ((hGoodRaw.reindex idx1).and (PureDelta0.ball 0 (hGoodRaw.reindex idx2).not))))
  have hD1 := hRaw.toDefinable1 (M := M)
    [P, ZFSet.omega, aleph1In M, A, ZFSet.sUnion (ran A), XSeq] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl | rfl <;> assumption)
  have hGoodIff : ∀ p ∈ P, ∀ n,
      (∃ F₀ F₁, p = ZFSet.pair F₀ F₁ ∧
        (∀ t ∈ F₀, ∀ ξ ∈ aleph1In M, ∀ α ∈ aleph1In M, ∀ k ∈ ZFSet.omega,
          (∃ q ∈ t, ∃ u ∈ q, t = ZFSet.pair u k ∧ u = ZFSet.pair ξ α) →
          ∀ m ∈ ZFSet.sUnion (ran A),
            ((∃ a ∈ ran A, ZFSet.pair α a ∈ A ∧ m ∈ a) ∧
             ¬ (∃ a ∈ ran A, ZFSet.pair ξ a ∈ A ∧ m ∈ a) ∧ m ∉ k) →
            ∃ x ∈ ran XSeq, ZFSet.pair n x ∈ XSeq ∧ m ∈ x) ∧
        (∀ t ∈ F₁, ∀ ξ ∈ aleph1In M, ∀ α ∈ aleph1In M, ∀ k ∈ ZFSet.omega,
          (∃ q ∈ t, ∃ u ∈ q, t = ZFSet.pair u k ∧ u = ZFSet.pair ξ α) →
          ∀ m ∈ ZFSet.sUnion (ran A),
            ((∃ a ∈ ran A, ZFSet.pair α a ∈ A ∧ m ∈ a) ∧
             ¬ (∃ a ∈ ran A, ZFSet.pair ξ a ∈ A ∧ m ∈ a) ∧ m ∉ k) →
            ¬ ∃ x ∈ ran XSeq, ZFSet.pair n x ∈ XSeq ∧ m ∈ x)) ↔ NSVSepGood A XSeq p n := by
    intro p hpP n
    obtain ⟨F₀', hF₀', F₁', hF₁', hpEq, _⟩ := (mem_nsvPoset_P hAM hCM).mp hpP
    have hF₀Sub := ((mem_nsvFinSubsetsIn (nsvTriplesIn_mem hCM)).mp hF₀').2.1
    have hF₁Sub := ((mem_nsvFinSubsetsIn (nsvTriplesIn_mem hCM)).mp hF₁').2.1
    have hAppIff : ∀ B α m, (∃ a ∈ ran B, ZFSet.pair α a ∈ B ∧ m ∈ a) ↔ m ∈ apply B α :=
      fun B α m => by
        simp only [apply, ZFSet.mem_sUnion, ZFSet.mem_sep]
        exact ⟨fun ⟨a, ha, hαa, hma⟩ => ⟨a, ⟨ha, hαa⟩, hma⟩,
          fun ⟨a, ⟨ha, hαa⟩, hma⟩ => ⟨a, ha, hαa, hma⟩⟩
    have hTrIff : ∀ t ξ α k, (∃ q ∈ t, ∃ u ∈ q, t = ZFSet.pair u k ∧ u = ZFSet.pair ξ α) ↔
        t = ZFSet.pair (ZFSet.pair ξ α) k := fun t ξ α k =>
      ⟨fun ⟨_, _, u, _, ht, hu⟩ => hu ▸ ht,
       fun ht => ⟨{ZFSet.pair ξ α}, ht ▸ ZFSet.mem_pair.mpr (Or.inl rfl),
         ZFSet.pair ξ α, ZFSet.mem_singleton.mpr rfl, ht, rfl⟩⟩
    simp only [NSVSepGood, nsvBasicSet_mem_iff]
    refine exists_congr fun F₀ => exists_congr fun F₁ => and_congr_right fun hEq => ?_
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hEq.symm.trans hpEq)
    refine and_congr
      ⟨fun h t ht ξ α k htEq m hm => ?_,
       fun h t ht ξ _ α _ k _ htEq m _ hm => (hAppIff XSeq n m).mpr
         (h t ht ξ α k ((hTrIff t ξ α k).mp htEq) m
           ⟨(hAppIff A α m).mp hm.1, fun h' => hm.2.1 ((hAppIff A ξ m).mpr h'), hm.2.2⟩)⟩
      ⟨fun h t ht ξ α k htEq m hm => ?_,
       fun h t ht ξ _ α _ k _ htEq m _ hm hx =>
         h t ht ξ α k ((hTrIff t ξ α k).mp htEq) m
           ⟨(hAppIff A α m).mp hm.1, fun h' => hm.2.1 ((hAppIff A ξ m).mpr h'), hm.2.2⟩
           ((hAppIff XSeq n m).mp hx)⟩
    · obtain ⟨ξ', hξ', α', hα', k', hk', ht', _, _⟩ := mem_nsvTriplesIn.mp (hF₀Sub ht)
      obtain ⟨h01, rfl⟩ := ZFSet.pair_inj.mp (htEq.symm.trans ht')
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h01
      have hmU : m ∈ ZFSet.sUnion (ran A) := by
        obtain ⟨a, ha, hma⟩ := ZFSet.mem_sUnion.mp hm.1
        exact ZFSet.mem_sUnion.mpr ⟨a, (ZFSet.mem_sep.mp ha).1, hma⟩
      exact (hAppIff XSeq n m).mp (h t ht ξ hξ' α hα' k hk' ((hTrIff t ξ α k).mpr htEq) m hmU
        ⟨(hAppIff A α m).mpr hm.1, fun h' => hm.2.1 ((hAppIff A ξ m).mp h'), hm.2.2⟩)
    · obtain ⟨ξ', hξ', α', hα', k', hk', ht', _, _⟩ := mem_nsvTriplesIn.mp (hF₁Sub ht)
      obtain ⟨h01, rfl⟩ := ZFSet.pair_inj.mp (htEq.symm.trans ht')
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h01
      have hmU : m ∈ ZFSet.sUnion (ran A) := by
        obtain ⟨a, ha, hma⟩ := ZFSet.mem_sUnion.mp hm.1
        exact ZFSet.mem_sUnion.mpr ⟨a, (ZFSet.mem_sep.mp ha).1, hma⟩
      exact fun hx => h t ht ξ hξ' α hα' k hk' ((hTrIff t ξ α k).mpr htEq) m hmU
        ⟨(hAppIff A α m).mpr hm.1, fun h' => hm.2.1 ((hAppIff A ξ m).mp h'), hm.2.2⟩
        ((hAppIff XSeq n m).mpr hx)
  exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ,
      Function.comp_apply, idx1, idx2]
    exact exists_congr fun p => and_congr_right fun hpP => exists_congr fun n =>
      and_congr_right fun _ => and_congr_right fun _ =>
      and_congr (hGoodIff p hpP n)
        (forall_congr' fun n' => imp_congr_right fun _ => not_congr (hGoodIff p hpP n')))
    (TransitiveModel.prod_mem hPM hW)

/-- If `XSeq ∈ M` is a sequence `ω → 𝒫^M(ω)` separating every condition `(F₀, F₁) ∈ P(A, C)`
(i.e. some `XSeq(n)` contains all `u_A(t)` for `t ∈ F₀` and is disjoint from all `u_A(t)` for
`t ∈ F₁`), then `nsvPoset M A C` is `σ`-centred (hence ccc) in `M`. -/
theorem nsvPoset_isSigmaCentredIn_of_separating_seq {A C XSeq : ZFSet.{u}}
    (hAM : A ∈ M) (hCM : C ∈ M) (hXM : XSeq ∈ M)
    (hSep : ∀ F₀ F₁, ZFSet.pair F₀ F₁ ∈ (nsvPoset M A C hAM hCM).P →
      ∃ n ∈ ZFSet.omega,
        (∀ t ∈ F₀, ∀ ξ α k, t = ZFSet.pair (ZFSet.pair ξ α) k →
          ∀ m ∈ nsvBasicSet A ξ α k, m ∈ apply XSeq n) ∧
        (∀ t ∈ F₁, ∀ ξ α k, t = ZFSet.pair (ZFSet.pair ξ α) k →
          ∀ m ∈ nsvBasicSet A ξ α k, m ∉ apply XSeq n)) :
    nsvIsSigmaCentredIn M (nsvPoset M A C hAM hCM) := by
  let P := (nsvPoset M A C hAM hCM).P
  have hPM : P ∈ M := (nsvPoset M A C hAM hCM).P_mem
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  let f := ZFSet.sep (fun pr => ∃ p ∈ P, ∃ n ∈ ZFSet.omega, pr = ZFSet.pair p n ∧
      NSVSepGood A XSeq p n ∧ ∀ n' ∈ n, ¬ NSVSepGood A XSeq p n') (ZFSet.prod P ZFSet.omega)
  have hfM : f ∈ M := nsvSepMap_mem hAM hCM hXM
  refine ⟨f, hfM, ⟨ZFSet.sep_subset, fun p hp => ?_⟩, fun n _ F hFFin hAllF => ?_⟩
  · obtain ⟨F₀, _, F₁, _, rfl, _⟩ := (mem_nsvPoset_P hAM hCM).mp hp
    let S : Set Ordinal.{u} :=
      { o | ∃ n ∈ ZFSet.omega, o = n.rank ∧ NSVSepGood A XSeq (ZFSet.pair F₀ F₁) n }
    have hSne : S.Nonempty := by
      obtain ⟨n, hnW, h0, h1⟩ := hSep F₀ F₁ hp
      exact ⟨n.rank, n, hnW, rfl, F₀, F₁, rfl, h0, h1⟩
    obtain ⟨n₀, hn₀W, hn₀r, hG₀⟩ := WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S hSne
    have hMin : ∀ n' ∈ n₀, ¬ NSVSepGood A XSeq (ZFSet.pair F₀ F₁) n' := fun n' hn' hGn' =>
      WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) S
        ⟨n', isOrdinal_omega.isTransitive _ hn₀W hn', rfl, hGn'⟩
        (hn₀r ▸ ZFSet.rank_lt_of_mem hn')
    refine ⟨n₀, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp, hn₀W⟩, _, hp, n₀, hn₀W, rfl,
      hG₀, hMin⟩, fun n₁ hn₁ => ?_⟩
    obtain ⟨_, _, _, _, hn₁W, hpEq, hG₁, hMin₁⟩ := ZFSet.mem_sep.mp hn₁
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpEq
    rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_omega.mem hn₁W)
        (isOrdinal_omega.mem hn₀W) with hlt | heq | hgt
    · exact (hMin n₁ hlt hG₁).elim
    · exact heq
    · exact (hMin₁ n₀ hgt hG₀).elim
  · -- Take coordinatewise union over the finite set `F ⊆ P`!
    obtain ⟨hFM, hFSub, k, g, hgM, hgBij⟩ := (mem_nsvFinSubsetsIn hPM).mp hFFin
    have hSM := nsvTriplesIn_mem (M := M) hCM
    let U₀ := ZFSet.sep (fun t => ∃ p ∈ F, ∃ F₀ F₁, p = ZFSet.pair F₀ F₁ ∧ t ∈ F₀)
      (nsvTriplesIn M C)
    let U₁ := ZFSet.sep (fun t => ∃ p ∈ F, ∃ F₀ F₁, p = ZFSet.pair F₀ F₁ ∧ t ∈ F₁)
      (nsvTriplesIn M C)
    have hU₀M : U₀ ∈ M := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ p ∈ ρ 1, ∃ F₀ F₁, p = ZFSet.pair F₀ F₁ ∧ ρ 0 ∈ F₀) :=
        PureDelta0.bex 1 (PureDelta0.bex_pair 0 (PureDelta0.mem 3 1))
      have hD1 := hRaw.toDefinable1 (M := M) [F] (fun z hz => by
        simp only [List.mem_singleton] at hz; exact hz ▸ hFM)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero]) hSM
    have hU₁M : U₁ ∈ M := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ p ∈ ρ 1, ∃ F₀ F₁, p = ZFSet.pair F₀ F₁ ∧ ρ 0 ∈ F₁) :=
        PureDelta0.bex 1 (PureDelta0.bex_pair 0 (PureDelta0.mem 3 0))
      have hD1 := hRaw.toDefinable1 (M := M) [F] (fun z hz => by
        simp only [List.mem_singleton] at hz; exact hz ▸ hFM)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero]) hSM
    -- Prove `U₀` and `U₁` are finite by induction on `k : ℕ` (enumerating `F`).
    have hFinInd : ∀ m : ℕ, m ≤ k →
        IsFiniteIn M (ZFSet.sep (fun t => ∃ j ∈ zfNat.{u} m,
          ∃ F₀ F₁, ZFSet.pair j (ZFSet.pair F₀ F₁) ∈ g ∧ t ∈ F₀) (nsvTriplesIn M C)) ∧
        IsFiniteIn M (ZFSet.sep (fun t => ∃ j ∈ zfNat.{u} m,
          ∃ F₀ F₁, ZFSet.pair j (ZFSet.pair F₀ F₁) ∈ g ∧ t ∈ F₁) (nsvTriplesIn M C)) := by
      intro m hm; induction m with
      | zero =>
        have hE : ∀ Q : ZFSet.{u} → ZFSet.{u} → Prop,
            ZFSet.sep (fun t => ∃ j ∈ zfNat.{u} 0, Q t j) (nsvTriplesIn M C) = ∅ := fun _ => by
          ext t; simp [zfNat]
        exact ⟨by rw [hE (fun t j => ∃ F₀ F₁, ZFSet.pair j (ZFSet.pair F₀ F₁) ∈ g ∧ t ∈ F₀)]
                  exact isFiniteIn_empty,
               by rw [hE (fun t j => ∃ F₀ F₁, ZFSet.pair j (ZFSet.pair F₀ F₁) ∈ g ∧ t ∈ F₁)]
                  exact isFiniteIn_empty⟩
      | succ m ih =>
        obtain ⟨ih0, ih1⟩ := ih (by omega)
        have hmMem : zfNat.{u} m ∈ zfNat.{u} k := zfNat_mem_iff.mpr (by omega)
        obtain ⟨p, hmp, _⟩ := hgBij.1.1.2 (zfNat m) hmMem
        have hpF : p ∈ F := (ZFSet.pair_mem_prod.mp (hgBij.1.1.1 hmp)).2
        obtain ⟨F₀, hF₀, F₁, hF₁, rfl, _⟩ := (mem_nsvPoset_P hAM hCM).mp (hFSub hpF)
        obtain ⟨hF₀M, hF₀S, hF₀Fin⟩ := (mem_nsvFinSubsetsIn hSM).mp hF₀
        obtain ⟨hF₁M, hF₁S, hF₁Fin⟩ := (mem_nsvFinSubsetsIn hSM).mp hF₁
        have hEq0 : ZFSet.sep (fun t => ∃ j ∈ zfNat.{u} (m + 1),
              ∃ G₀ G₁, ZFSet.pair j (ZFSet.pair G₀ G₁) ∈ g ∧ t ∈ G₀) (nsvTriplesIn M C) =
            ZFSet.sep (fun t => ∃ j ∈ zfNat.{u} m,
              ∃ G₀ G₁, ZFSet.pair j (ZFSet.pair G₀ G₁) ∈ g ∧ t ∈ G₀) (nsvTriplesIn M C) ∪ F₀ := by
          ext t; simp only [ZFSet.mem_sep, ZFSet.mem_union, zfNat, ZFSet.mem_insert_iff]
          constructor
          · rintro ⟨htS, j, rfl | hj, G₀, G₁, hjg, htG⟩
            · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp
                ((isFunction_of_isFunc hgBij.1.1).2 (zfNat m) _ _ hjg hmp)
              exact Or.inr htG
            · exact Or.inl ⟨htS, j, hj, G₀, G₁, hjg, htG⟩
          · rintro (⟨htS, j, hj, G₀, G₁, hjg, htG⟩ | htF)
            · exact ⟨htS, j, Or.inr hj, G₀, G₁, hjg, htG⟩
            · exact ⟨hF₀S htF, zfNat m, Or.inl rfl, F₀, F₁, hmp, htF⟩
        have hEq1 : ZFSet.sep (fun t => ∃ j ∈ zfNat.{u} (m + 1),
              ∃ G₀ G₁, ZFSet.pair j (ZFSet.pair G₀ G₁) ∈ g ∧ t ∈ G₁) (nsvTriplesIn M C) =
            ZFSet.sep (fun t => ∃ j ∈ zfNat.{u} m,
              ∃ G₀ G₁, ZFSet.pair j (ZFSet.pair G₀ G₁) ∈ g ∧ t ∈ G₁) (nsvTriplesIn M C) ∪ F₁ := by
          ext t; simp only [ZFSet.mem_sep, ZFSet.mem_union, zfNat, ZFSet.mem_insert_iff]
          constructor
          · rintro ⟨htS, j, rfl | hj, G₀, G₁, hjg, htG⟩
            · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp
                ((isFunction_of_isFunc hgBij.1.1).2 (zfNat m) _ _ hjg hmp)
              exact Or.inr htG
            · exact Or.inl ⟨htS, j, hj, G₀, G₁, hjg, htG⟩
          · rintro (⟨htS, j, hj, G₀, G₁, hjg, htG⟩ | htF)
            · exact ⟨htS, j, Or.inr hj, G₀, G₁, hjg, htG⟩
            · exact ⟨hF₁S htF, zfNat m, Or.inl rfl, F₀, F₁, hmp, htF⟩
        have hSepM0 : ZFSet.sep (fun t => ∃ j ∈ zfNat.{u} m,
            ∃ G₀ G₁, ZFSet.pair j (ZFSet.pair G₀ G₁) ∈ g ∧ t ∈ G₀) (nsvTriplesIn M C) ∈ M := by
          have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
              ∃ j ∈ ρ 1, ∃ p ∈ ran (ρ 2), ZFSet.pair j p ∈ ρ 2 ∧
                ∃ G₀ G₁, p = ZFSet.pair G₀ G₁ ∧ ρ 0 ∈ G₀) :=
            PureDelta0.bex 1 (PureDelta0.bex_ran 3 ((PureDelta0.pair_mem 1 0 4).and
              (PureDelta0.bex_pair 0 (PureDelta0.mem 4 1))))
          have hD1 := hRaw.toDefinable1 (M := M) [zfNat m, g] (fun z hz => by
            simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
            rcases hz with rfl | rfl
            · exact TransitiveModel.trans hW (zfNat_mem_omega m)
            · exact hgM)
          exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
            simp only [envCons_zero, envCons_succ, envOfList,
              List.getD_cons_zero, List.getD_cons_succ]
            exact exists_congr fun j => and_congr_right fun _ =>
              ⟨fun ⟨p, _, hjp, G₀, G₁, hp, ht⟩ => ⟨G₀, G₁, hp ▸ hjp, ht⟩,
               fun ⟨G₀, G₁, hjp, ht⟩ => ⟨ZFSet.pair G₀ G₁, mem_ran.mpr ⟨j, hjp⟩, hjp,
                 G₀, G₁, rfl, ht⟩⟩) hSM
        have hSepM1 : ZFSet.sep (fun t => ∃ j ∈ zfNat.{u} m,
            ∃ G₀ G₁, ZFSet.pair j (ZFSet.pair G₀ G₁) ∈ g ∧ t ∈ G₁) (nsvTriplesIn M C) ∈ M := by
          have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
              ∃ j ∈ ρ 1, ∃ p ∈ ran (ρ 2), ZFSet.pair j p ∈ ρ 2 ∧
                ∃ G₀ G₁, p = ZFSet.pair G₀ G₁ ∧ ρ 0 ∈ G₁) :=
            PureDelta0.bex 1 (PureDelta0.bex_ran 3 ((PureDelta0.pair_mem 1 0 4).and
              (PureDelta0.bex_pair 0 (PureDelta0.mem 4 0))))
          have hD1 := hRaw.toDefinable1 (M := M) [zfNat m, g] (fun z hz => by
            simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
            rcases hz with rfl | rfl
            · exact TransitiveModel.trans hW (zfNat_mem_omega m)
            · exact hgM)
          exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
            simp only [envCons_zero, envCons_succ, envOfList,
              List.getD_cons_zero, List.getD_cons_succ]
            exact exists_congr fun j => and_congr_right fun _ =>
              ⟨fun ⟨p, _, hjp, G₀, G₁, hp, ht⟩ => ⟨G₀, G₁, hp ▸ hjp, ht⟩,
               fun ⟨G₀, G₁, hjp, ht⟩ => ⟨ZFSet.pair G₀ G₁, mem_ran.mpr ⟨j, hjp⟩, hjp,
                 G₀, G₁, rfl, ht⟩⟩) hSM
        rw [hEq0, hEq1]
        exact ⟨isFiniteIn_union hSepM0 hF₀M ih0 hF₀Fin, isFiniteIn_union hSepM1 hF₁M ih1 hF₁Fin⟩
    have hU₀Eq : U₀ = ZFSet.sep (fun t => ∃ j ∈ zfNat.{u} k,
        ∃ G₀ G₁, ZFSet.pair j (ZFSet.pair G₀ G₁) ∈ g ∧ t ∈ G₀) (nsvTriplesIn M C) := by
      ext t; simp only [U₀, ZFSet.mem_sep]
      refine and_congr_right fun _ => ⟨?_, fun ⟨j, _, G₀, G₁, hjg, ht⟩ =>
          ⟨ZFSet.pair G₀ G₁, (ZFSet.pair_mem_prod.mp (hgBij.1.1.1 hjg)).2, G₀, G₁, rfl, ht⟩⟩
      rintro ⟨p, hpF, G₀, G₁, rfl, ht⟩
      obtain ⟨j, hj, hjp⟩ := hgBij.2.2 _ hpF
      exact ⟨j, hj, G₀, G₁, hjp, ht⟩
    have hU₁Eq : U₁ = ZFSet.sep (fun t => ∃ j ∈ zfNat.{u} k,
        ∃ G₀ G₁, ZFSet.pair j (ZFSet.pair G₀ G₁) ∈ g ∧ t ∈ G₁) (nsvTriplesIn M C) := by
      ext t; simp only [U₁, ZFSet.mem_sep]
      refine and_congr_right fun _ => ⟨?_, fun ⟨j, _, G₀, G₁, hjg, ht⟩ =>
          ⟨ZFSet.pair G₀ G₁, (ZFSet.pair_mem_prod.mp (hgBij.1.1.1 hjg)).2, G₀, G₁, rfl, ht⟩⟩
      rintro ⟨p, hpF, G₀, G₁, rfl, ht⟩
      obtain ⟨j, hj, hjp⟩ := hgBij.2.2 _ hpF
      exact ⟨j, hj, G₀, G₁, hjp, ht⟩
    obtain ⟨hU₀Fin, hU₁Fin⟩ := hFinInd k le_rfl
    have hrP : ZFSet.pair U₀ U₁ ∈ P := (mem_nsvPoset_P hAM hCM).mpr
      ⟨U₀, (mem_nsvFinSubsetsIn hSM).mpr ⟨hU₀M, ZFSet.sep_subset, hU₀Eq ▸ hU₀Fin⟩,
       U₁, (mem_nsvFinSubsetsIn hSM).mpr ⟨hU₁M, ZFSet.sep_subset, hU₁Eq ▸ hU₁Fin⟩, rfl,
       fun t₀ ht₀ t₁ ht₁ ξ₀ α₀ k₀ ht₀Eq ξ₁ α₁ k₁ ht₁Eq m hm₀ hm₁ => by
        obtain ⟨_, p₀, hp₀F, F₀, F₁, hp₀Eq, ht₀F⟩ := ZFSet.mem_sep.mp ht₀
        obtain ⟨_, p₁, hp₁F, G₀, G₁, hp₁Eq, ht₁G⟩ := ZFSet.mem_sep.mp ht₁
        obtain ⟨_, _, _, _, _, hEq0, ⟨F₀', F₁', hP0, h0Good, _⟩, _⟩ :=
          ZFSet.mem_sep.mp (hAllF p₀ hp₀F)
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq0
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hP0.symm.trans hp₀Eq)
        obtain ⟨_, _, _, _, _, hEq1, ⟨G₀', G₁', hP1, _, h1Good⟩, _⟩ :=
          ZFSet.mem_sep.mp (hAllF p₁ hp₁F)
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq1
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hP1.symm.trans hp₁Eq)
        exact h1Good t₁ ht₁G ξ₁ α₁ k₁ ht₁Eq m hm₁ (h0Good t₀ ht₀F ξ₀ α₀ k₀ ht₀Eq m hm₀)⟩
    refine ⟨ZFSet.pair U₀ U₁, hrP, fun p hpF => ?_⟩
    obtain ⟨F₀, hF₀, F₁, hF₁, rfl, _⟩ := (mem_nsvPoset_P hAM hCM).mp (hFSub hpF)
    have hF₀S := ((mem_nsvFinSubsetsIn hSM).mp hF₀).2.1
    have hF₁S := ((mem_nsvFinSubsetsIn hSM).mp hF₁).2.1
    exact (nsvPoset_le_iff hAM hCM hrP (hFSub hpF)).mpr
      ⟨fun t ht => ZFSet.mem_sep.mpr ⟨hF₀S ht, ZFSet.pair F₀ F₁, hpF, F₀, F₁, rfl, ht⟩,
       fun t ht => ZFSet.mem_sep.mpr ⟨hF₁S ht, ZFSet.pair F₀ F₁, hpF, F₀, F₁, rfl, ht⟩⟩

/-- **Existence of an NSV Tower inside `M`** (Nyikos–Soukup–Veličković 1995, Lemma 2.1(d)):
there exists an increasing `ω₁`-tower `A ∈ M` such that for every club `C ⊆ ω₁^M` in `M`,
the NSV poset `nsvPoset M A C` satisfies the countable chain condition in `M`. -/
def ExistsNSVTowerIn (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  ∃ (A : ZFSet.{u}) (hAM : A ∈ M), IsIncOmega1TowerIn M A ∧
    ∀ (C : ZFSet.{u}) (hCM : C ∈ M), IsClubIn M C →
      HasCCC M (nsvPoset M A C hAM hCM)

/-! #### First-Order Sentence `existsNSVTowerSentence` -/

/-- `IsIncOmega1TowerIn M v_A` (assuming `ρ w = ω`, `ρ pw = 𝒫^M(ω)`, `ρ w1 = ω₁^M`). -/
def ZFFormula.isIncOmega1TowerF (w pw w1 A : ℕ) : ZFFormula :=
  .and (isFunc w1 pw A)
    (.and (ball w1 (ball (pw + 1) ((pairMemF 1 0 (A + 2)).imp (isInfSubOmegaF (w + 2) 0))))
      (ball w1 (ball (w1 + 1) ((ZFFormula.mem 1 0).imp
        (ball (pw + 2) ((pairMemF 2 0 (A + 3)).imp
          (ball (pw + 3) ((pairMemF 2 0 (A + 4)).imp
            (.and (almostSubsetF (w + 4) 1 0) (.not (almostSubsetF (w + 4) 0 1)))))))))))

theorem realize_isIncOmega1TowerF {w pw w1 A : ℕ} {ρ : ℕ → ZFSet.{u}}
    (hw : ρ w = ZFSet.omega) (hpw : ρ pw = TransitiveModel.powersetIn M ZFSet.omega)
    (hw1 : ρ w1 = aleph1In M) (hAM : ρ A ∈ M) :
    Realize M (isIncOmega1TowerF w pw w1 A) ρ ↔ IsIncOmega1TowerIn M (ρ A) := by
  have hT := TransitiveModel.trans (M := M)
  have hpwM : ρ pw ∈ M := hpw ▸ TransitiveModel.powersetIn_mem TransitiveModel.omega_mem
  have hw1M : ρ w1 ∈ M := hw1 ▸ aleph1In_mem
  rw [isIncOmega1TowerF, realize_and, realize_and, realize_isFunc hT hw1M hpwM hAM,
    IsIncOmega1TowerIn, hw1, hpw]
  refine and_congr_right fun hAF => ?_
  have hAppMem : ∀ α ∈ aleph1In M, apply (ρ A) α ∈ TransitiveModel.powersetIn M ZFSet.omega :=
    fun α hα => (ZFSet.pair_mem_prod.mp (hAF.1 (pair_apply_mem (isFunction_of_isFunc hAF)
      ((dom_eq_of_isFunc hAF).symm ▸ hα)))).2
  have hAppPair : ∀ α ∈ aleph1In M, ZFSet.pair α (apply (ρ A) α) ∈ ρ A := fun α hα =>
    pair_apply_mem (isFunction_of_isFunc hAF) ((dom_eq_of_isFunc hAF).symm ▸ hα)
  refine and_congr ?_ ?_
  · rw [realize_ball_of_transitive hT hw1M, hw1]
    refine forall_congr' fun α => imp_congr_right fun hα => ?_
    rw [realize_ball_of_transitive hT (by simpa only [envCons_succ] using hpwM)]
    simp only [envCons_succ, hpw]
    constructor
    · intro h
      have h1 := h (apply (ρ A) α) (hAppMem α hα)
      rw [realize_imp, realize_pairMemF (by simpa only [envCons_succ] using hAM),
        realize_isInfSubOmegaF (by simpa using hw) (hT hpwM (hpw ▸ hAppMem α hα))] at h1
      exact h1 (hAppPair α hα)
    · intro hInf a ha
      rw [realize_imp, realize_pairMemF (by simpa only [envCons_succ] using hAM),
        realize_isInfSubOmegaF (by simpa only [envCons_succ] using hw) (hT hpwM (hpw ▸ ha))]
      intro hαa
      exact (apply_eq_of_mem (isFunction_of_isFunc hAF) hαa).symm ▸ hInf
  · rw [realize_ball_of_transitive hT hw1M, hw1]
    refine forall_congr' fun α => imp_congr_right fun hα => ?_
    rw [realize_ball_of_transitive hT (by simpa only [envCons_succ] using hw1M)]
    simp only [envCons_succ, hw1]
    refine forall_congr' fun β => imp_congr_right fun hβ => ?_
    rw [realize_imp, realize_mem, realize_ball_of_transitive hT (by simpa using hpwM)]
    simp only [envCons_succ, hpw]
    refine imp_congr_right fun _ => ?_
    constructor
    · intro h
      have h1 := h (apply (ρ A) α) (hAppMem α hα)
      rw [realize_imp, realize_pairMemF (by simpa only [envCons_succ] using hAM),
        realize_ball_of_transitive hT (by simpa only [envCons_succ] using hpwM)] at h1
      simp only [envCons_succ, hpw] at h1
      have h2 := h1 (hAppPair α hα) (apply (ρ A) β) (hAppMem β hβ)
      rw [realize_imp, realize_pairMemF (by simpa using hAM), realize_and, realize_not,
        realize_almostSubsetF (by simpa using hw) (by simpa using hT hpwM (hpw ▸ hAppMem α hα)),
        realize_almostSubsetF (by simpa using hw) (hT hpwM (hpw ▸ hAppMem β hβ))] at h2
      exact h2 (hAppPair β hβ)
    · intro hInc a ha
      rw [realize_imp, realize_pairMemF (by simpa only [envCons_succ] using hAM),
        realize_ball_of_transitive hT (by simpa only [envCons_succ] using hpwM)]
      intro hαa b hb
      rw [realize_imp, realize_pairMemF (by simpa using hAM), realize_and, realize_not,
        realize_almostSubsetF (by simpa using hw) (by simpa using hT hpwM (hpw ▸ ha)),
        realize_almostSubsetF (by simpa only [envCons_succ] using hw) (hT hpwM hb)]
      intro hβb
      have hae : a = apply (ρ A) α := (apply_eq_of_mem (isFunction_of_isFunc hAF) hαa).symm
      have hbe : b = apply (ρ A) β := (apply_eq_of_mem (isFunction_of_isFunc hAF) hβb).symm
      exact hae ▸ hbe ▸ hInc

/-- `v_t = ZFSet.pair (ZFSet.pair v_ξ v_α) v_k`. -/
def ZFFormula.isTripleF (ξ α k t : ℕ) : ZFFormula :=
  bex t (bex 0 (.and (isPair 0 (k + 2) (t + 2)) (isPair (ξ + 2) (α + 2) 0)))

theorem realize_isTripleF {ξ α k t : ℕ} {ρ : ℕ → ZFSet.{u}} (ht : ρ t ∈ M) :
    Realize M (isTripleF ξ α k t) ρ ↔ ρ t = ZFSet.pair (ZFSet.pair (ρ ξ) (ρ α)) (ρ k) := by
  have hT := TransitiveModel.trans (M := M)
  rw [isTripleF, realize_bex_of_transitive hT ht]
  constructor
  · rintro ⟨q, hqt, hq⟩
    rw [realize_bex_of_transitive hT (hT ht hqt)] at hq
    obtain ⟨u, huq, hu⟩ := hq
    rw [realize_and, realize_isPair hT (by simpa only [envCons_succ] using ht),
      realize_isPair hT (hT (hT ht hqt) huq)] at hu
    simp only [envCons_zero, envCons_succ] at hu
    exact hu.2 ▸ hu.1
  · intro heq
    refine ⟨{ZFSet.pair (ρ ξ) (ρ α)}, heq ▸ ZFSet.mem_pair.mpr (Or.inl rfl), ?_⟩
    rw [realize_bex_of_transitive hT (hT ht (heq ▸ ZFSet.mem_pair.mpr (Or.inl rfl)))]
    refine ⟨ZFSet.pair (ρ ξ) (ρ α), ZFSet.mem_singleton.mpr rfl, ?_⟩
    rw [realize_and, realize_isPair hT (by simpa only [envCons_succ] using ht),
      realize_isPair hT (hT (hT ht (heq ▸ ZFSet.mem_pair.mpr (Or.inl rfl)))
        (ZFSet.mem_singleton.mpr rfl))]
    exact ⟨heq, rfl⟩

/-- `v_t ∈ nsvTriplesIn M v_C` (assuming `ρ w = ω`, `ρ w1 = ω₁^M`, `ρ C ∈ M`, `ρ t ∈ M`). -/
def ZFFormula.memNSVTriplesF (w w1 C t : ℕ) : ZFFormula :=
  bex w1 (bex (w1 + 1) (bex (w + 2)
    (.and (isTripleF 2 1 0 (t + 3))
      (.and (.mem 2 1)
        (ball (C + 3) (.not (.and (.mem 3 0) (.or (.mem 0 2) (.eq 0 2)))))))))

theorem realize_memNSVTriplesF {w w1 C t : ℕ} {ρ : ℕ → ZFSet.{u}}
    (hw : ρ w = ZFSet.omega) (hw1 : ρ w1 = aleph1In M) (hCM : ρ C ∈ M) (htM : ρ t ∈ M) :
    Realize M (memNSVTriplesF w w1 C t) ρ ↔ ρ t ∈ nsvTriplesIn M (ρ C) := by
  have hT := TransitiveModel.trans (M := M)
  have hwM : ρ w ∈ M := hw ▸ TransitiveModel.omega_mem
  have hw1M : ρ w1 ∈ M := hw1 ▸ aleph1In_mem
  rw [memNSVTriplesF, mem_nsvTriplesIn, realize_bex_of_transitive hT hw1M, hw1]
  refine exists_congr fun ξ => and_congr_right fun _ => ?_
  rw [realize_bex_of_transitive hT (by simpa only [envCons_succ] using hw1M)]
  simp only [envCons_succ, hw1]
  refine exists_congr fun α => and_congr_right fun _ => ?_
  rw [realize_bex_of_transitive hT (by simpa only [envCons_succ] using hwM)]
  simp only [envCons_succ, hw]
  refine exists_congr fun k => and_congr_right fun _ => ?_
  rw [realize_and, realize_and, realize_isTripleF (by simpa using htM), realize_mem,
    realize_ball_of_transitive hT (by simpa only [envCons_succ] using hCM)]
  simp only [realize_not, realize_and, realize_or, realize_mem, realize_eq,
    envCons_zero, envCons_succ]

/-- `v_n ∈ nsvBasicSet v_A v_ξ v_α v_k` (assuming `A : ω₁ → 𝒫(ω)` and `ξ, α ∈ ω₁`). -/
def ZFFormula.memNSVBasicF (pw A ξ α k n : ℕ) : ZFFormula :=
  .and (bex pw (.and (pairMemF (α + 1) 0 (A + 1)) (.mem (n + 1) 0)))
    (.and (ball pw ((pairMemF (ξ + 1) 0 (A + 1)).imp (.not (.mem (n + 1) 0))))
      (.not (.mem n k)))

theorem realize_memNSVBasicF {pw A ξ α k n : ℕ} {ρ : ℕ → ZFSet.{u}}
    (hpw : ρ pw = TransitiveModel.powersetIn M ZFSet.omega) (hAM : ρ A ∈ M)
    (hAF : ZFSet.IsFunc (aleph1In M) (TransitiveModel.powersetIn M ZFSet.omega) (ρ A))
    (hξ : ρ ξ ∈ aleph1In M) (hα : ρ α ∈ aleph1In M) :
    Realize M (memNSVBasicF pw A ξ α k n) ρ ↔
      ρ n ∈ nsvBasicSet (ρ A) (ρ ξ) (ρ α) (ρ k) := by
  have hT := TransitiveModel.trans (M := M)
  have hpwM : ρ pw ∈ M := hpw ▸ TransitiveModel.powersetIn_mem TransitiveModel.omega_mem
  have hαp := pair_apply_mem (isFunction_of_isFunc hAF) ((dom_eq_of_isFunc hAF).symm ▸ hα)
  have hξp := pair_apply_mem (isFunction_of_isFunc hAF) ((dom_eq_of_isFunc hAF).symm ▸ hξ)
  rw [memNSVBasicF, nsvBasicSet_mem_iff, realize_and, realize_and,
    realize_bex_of_transitive hT hpwM, realize_ball_of_transitive hT hpwM, realize_not,
    realize_mem, hpw]
  refine and_congr ?_ (and_congr ?_ Iff.rfl)
  · constructor
    · rintro ⟨a, _, ha⟩
      rw [realize_and, realize_pairMemF (by simpa only [envCons_succ] using hAM), realize_mem] at ha
      exact (apply_eq_of_mem (isFunction_of_isFunc hAF) ha.1).symm ▸ ha.2
    · intro hn
      refine ⟨apply (ρ A) (ρ α), (ZFSet.pair_mem_prod.mp (hAF.1 hαp)).2, ?_⟩
      rw [realize_and, realize_pairMemF (by simpa only [envCons_succ] using hAM), realize_mem]
      exact ⟨hαp, hn⟩
  · constructor
    · intro h
      have h1 := h (apply (ρ A) (ρ ξ)) (ZFSet.pair_mem_prod.mp (hAF.1 hξp)).2
      rw [realize_imp, realize_pairMemF (by simpa using hAM), realize_not, realize_mem] at h1
      exact h1 hξp
    · intro hNot a _
      rw [realize_imp, realize_pairMemF (by simpa using hAM), realize_not, realize_mem]
      intro hξa
      exact (apply_eq_of_mem (isFunction_of_isFunc hAF) hξa).symm ▸ hNot

/-- `NSVDisjoint v_A v_F0 v_F1` (assuming `F₀, F₁ ⊆ nsvTriplesIn M C`, `A : ω₁ → 𝒫(ω)`). -/
def ZFFormula.nsvDisjointF (w pw w1 A F0 F1 : ℕ) : ZFFormula :=
  ball F0 (ball (F1 + 1)
    (ball (w1 + 2) (ball (w1 + 3) (ball (w + 4) ((isTripleF 2 1 0 4).imp
      (ball (w1 + 5) (ball (w1 + 6) (ball (w + 7) ((isTripleF 2 1 0 6).imp
        (ball (w + 8) ((memNSVBasicF (pw + 9) (A + 9) 6 5 4 0).imp
          (.not (memNSVBasicF (pw + 9) (A + 9) 3 2 1 0)))))))))))))

theorem realize_nsvDisjointF {w pw w1 A F0 F1 : ℕ} {ρ : ℕ → ZFSet.{u}}
    (hw : ρ w = ZFSet.omega) (hpw : ρ pw = TransitiveModel.powersetIn M ZFSet.omega)
    (hw1 : ρ w1 = aleph1In M) (hAM : ρ A ∈ M) (hF0M : ρ F0 ∈ M) (hF1M : ρ F1 ∈ M)
    (hAF : ZFSet.IsFunc (aleph1In M) (TransitiveModel.powersetIn M ZFSet.omega) (ρ A))
    {C : ZFSet.{u}} (hF0Sub : ρ F0 ⊆ nsvTriplesIn M C) (hF1Sub : ρ F1 ⊆ nsvTriplesIn M C) :
    Realize M (nsvDisjointF w pw w1 A F0 F1) ρ ↔ NSVDisjoint (ρ A) (ρ F0) (ρ F1) := by
  have hT := TransitiveModel.trans (M := M)
  have hwM : ρ w ∈ M := hw ▸ TransitiveModel.omega_mem
  have hw1M : ρ w1 ∈ M := hw1 ▸ aleph1In_mem
  rw [nsvDisjointF, realize_ball_of_transitive hT hF0M, NSVDisjoint]
  refine forall_congr' fun t₀ => imp_congr_right fun ht₀ => ?_
  rw [realize_ball_of_transitive hT (by simpa only [envCons_succ] using hF1M)]
  refine forall_congr' fun t₁ => imp_congr_right fun ht₁ => ?_
  obtain ⟨ξ₀', hξ₀', α₀', hα₀', k₀', hk₀', ht₀', _, _⟩ := mem_nsvTriplesIn.mp (hF0Sub ht₀)
  obtain ⟨ξ₁', hξ₁', α₁', hα₁', k₁', hk₁', ht₁', _, _⟩ := mem_nsvTriplesIn.mp (hF1Sub ht₁)
  rw [realize_ball_of_transitive hT (by simpa only [envCons_succ] using hw1M)]
  simp only [envCons_succ, hw1]
  constructor
  · intro h ξ₀ α₀ k₀ ht₀Eq ξ₁ α₁ k₁ ht₁Eq n hn₀ hn₁
    obtain ⟨h01, rfl⟩ := ZFSet.pair_inj.mp (ht₀Eq.symm.trans ht₀')
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h01
    obtain ⟨h11, rfl⟩ := ZFSet.pair_inj.mp (ht₁Eq.symm.trans ht₁')
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h11
    have h1 := h ξ₀ hξ₀'
    rw [realize_ball_of_transitive hT (by simpa only [envCons_succ] using hw1M)] at h1
    have h2 := h1 α₀ (by simpa only [envCons_succ, hw1] using hα₀')
    rw [realize_ball_of_transitive hT (by simpa only [envCons_succ] using hwM)] at h2
    have h3 := h2 k₀ (by simpa only [envCons_succ, hw] using hk₀')
    rw [realize_imp, realize_isTripleF (by simpa using hT hF0M ht₀),
      realize_ball_of_transitive hT (by simpa only [envCons_succ] using hw1M)] at h3
    have h4 := h3 ht₀Eq ξ₁ (by simpa only [envCons_succ, hw1] using hξ₁')
    rw [realize_ball_of_transitive hT (by simpa only [envCons_succ] using hw1M)] at h4
    have h5 := h4 α₁ (by simpa only [envCons_succ, hw1] using hα₁')
    rw [realize_ball_of_transitive hT (by simpa only [envCons_succ] using hwM)] at h5
    have h6 := h5 k₁ (by simpa only [envCons_succ, hw] using hk₁')
    rw [realize_imp, realize_isTripleF (by simpa using hT hF1M ht₁),
      realize_ball_of_transitive hT (by simpa only [envCons_succ] using hwM)] at h6
    have hnW : n ∈ ZFSet.omega := by
      have hαp := pair_apply_mem (isFunction_of_isFunc hAF) ((dom_eq_of_isFunc hAF).symm ▸ hα₀')
      exact ((TransitiveModel.mem_powersetIn TransitiveModel.omega_mem).mp
        (ZFSet.pair_mem_prod.mp (hAF.1 hαp)).2).2 (nsvBasicSet_mem_iff.mp hn₀).1
    have h7 := h6 ht₁Eq n (by simpa only [envCons_succ, hw] using hnW)
    rw [realize_imp, realize_not,
      realize_memNSVBasicF (by simpa using hpw) (by simpa using hAM) (by simpa using hAF)
        (by simpa using hξ₀') (by simpa using hα₀'),
      realize_memNSVBasicF (by simpa using hpw) (by simpa using hAM) (by simpa using hAF)
        (by simpa using hξ₁') (by simpa using hα₁')] at h7
    exact h7 hn₀ hn₁
  · intro h ξ₀ hξ₀
    rw [realize_ball_of_transitive hT (by simpa only [envCons_succ] using hw1M)]
    intro α₀ hα₀
    rw [realize_ball_of_transitive hT (by simpa only [envCons_succ] using hwM)]
    intro k₀ _
    rw [realize_imp, realize_isTripleF (by simpa using hT hF0M ht₀),
      realize_ball_of_transitive hT (by simpa only [envCons_succ] using hw1M)]
    intro ht₀Eq ξ₁ hξ₁
    rw [realize_ball_of_transitive hT (by simpa only [envCons_succ] using hw1M)]
    intro α₁ hα₁
    rw [realize_ball_of_transitive hT (by simpa only [envCons_succ] using hwM)]
    intro k₁ _
    rw [realize_imp, realize_isTripleF (by simpa using hT hF1M ht₁),
      realize_ball_of_transitive hT (by simpa only [envCons_succ] using hwM)]
    intro ht₁Eq n _
    rw [realize_imp, realize_not,
      realize_memNSVBasicF (by simpa using hpw) (by simpa using hAM) (by simpa using hAF)
        (by simpa using hξ₀) (by simpa using (hw1 ▸ hα₀)),
      realize_memNSVBasicF (by simpa using hpw) (by simpa using hAM) (by simpa using hAF)
        (by simpa using (hw1 ▸ hξ₁)) (by simpa using (hw1 ▸ hα₁))]
    exact h ξ₀ α₀ k₀ ht₀Eq ξ₁ α₁ k₁ ht₁Eq n

/-- `IsFiniteIn M v_F` (assuming `ρ w = ω`). -/
def ZFFormula.nsvIsFiniteF (w F : ℕ) : ZFFormula :=
  bex w (hasInjectionF (F + 1) 0)

theorem realize_nsvIsFiniteF {w F : ℕ} {ρ : ℕ → ZFSet.{u}}
    (hw : ρ w = ZFSet.omega) (hFM : ρ F ∈ M) :
    Realize M (nsvIsFiniteF w F) ρ ↔ IsFiniteIn M (ρ F) := by
  have hT := TransitiveModel.trans (M := M)
  have hwM : ρ w ∈ M := hw ▸ TransitiveModel.omega_mem
  rw [nsvIsFiniteF, realize_bex_of_transitive hT hwM,
    isFiniteIn_iff_exists_hasInjectionIn_omega hFM, hw]
  refine exists_congr fun n => and_congr_right fun hn => ?_
  rw [realize_hasInjectionF hT (by simpa using hFM) (hT TransitiveModel.omega_mem hn)]
  rfl

/-- `v_p ∈ (nsvPoset M v_A v_C).P`. -/
def ZFFormula.memNSVPosetPF (w pw w1 A C p : ℕ) : ZFFormula :=
  bex p (bex (p + 1) (bex 1 (bex 1
    (.and (isPair 1 0 (p + 4))
      (.and (ball 1 (memNSVTriplesF (w + 5) (w1 + 5) (C + 5) 0))
        (.and (ball 0 (memNSVTriplesF (w + 5) (w1 + 5) (C + 5) 0))
          (.and (nsvIsFiniteF (w + 4) 1)
            (.and (nsvIsFiniteF (w + 4) 0)
              (nsvDisjointF (w + 4) (pw + 4) (w1 + 4) (A + 4) 1 0)))))))))

theorem realize_memNSVPosetPF {w pw w1 A C p : ℕ} {ρ : ℕ → ZFSet.{u}}
    (hw : ρ w = ZFSet.omega) (hpw : ρ pw = TransitiveModel.powersetIn M ZFSet.omega)
    (hw1 : ρ w1 = aleph1In M) (hAM : ρ A ∈ M) (hCM : ρ C ∈ M) (hpM : ρ p ∈ M)
    (hAF : ZFSet.IsFunc (aleph1In M) (TransitiveModel.powersetIn M ZFSet.omega) (ρ A)) :
    Realize M (memNSVPosetPF w pw w1 A C p) ρ ↔
      ρ p ∈ (nsvPoset M (ρ A) (ρ C) hAM hCM).P := by
  have hT := TransitiveModel.trans (M := M)
  rw [memNSVPosetPF, mem_nsvPoset_P hAM hCM, realize_bex_of_transitive hT hpM]
  constructor
  · rintro ⟨a, hap, ha⟩
    rw [realize_bex_of_transitive hT (by simpa only [envCons_succ] using hpM)] at ha
    obtain ⟨b, hbp, hb⟩ := ha
    rw [realize_bex_of_transitive hT (by simpa using hT hpM hap)] at hb
    obtain ⟨F₀, hF₀a, hF₀⟩ := hb
    rw [realize_bex_of_transitive hT (by simpa using hT hpM hbp)] at hF₀
    obtain ⟨F₁, hF₁b, hF₁⟩ := hF₀
    have hF₀M : F₀ ∈ M := hT (hT hpM hap) hF₀a
    have hF₁M : F₁ ∈ M := hT (hT hpM hbp) hF₁b
    rw [realize_and, realize_and, realize_and, realize_and, realize_and,
      realize_isPair hT (by simpa only [envCons_succ] using hpM),
      realize_ball_of_transitive hT (by simpa only [envCons_succ, envCons_zero] using hF₀M),
      realize_ball_of_transitive hT hF₁M,
      realize_nsvIsFiniteF (by simpa using hw) (by simpa using hF₀M),
      realize_nsvIsFiniteF (by simpa only [envCons_succ] using hw) hF₁M] at hF₁
    obtain ⟨hpEq, h0S, h1S, h0Fin, h1Fin, hDisj⟩ := hF₁
    have h0Sub : F₀ ⊆ nsvTriplesIn M (ρ C) := fun t ht =>
      (realize_memNSVTriplesF (by simpa using hw) (by simpa using hw1) (by simpa using hCM)
        (hT hF₀M ht)).mp (h0S t ht)
    have h1Sub : F₁ ⊆ nsvTriplesIn M (ρ C) := fun t ht =>
      (realize_memNSVTriplesF (by simpa using hw) (by simpa using hw1) (by simpa using hCM)
        (hT hF₁M ht)).mp (h1S t ht)
    rw [realize_nsvDisjointF (by simpa using hw) (by simpa using hpw) (by simpa using hw1)
      (by simpa using hAM) (by simpa using hF₀M) hF₁M (by simpa using hAF) h0Sub h1Sub] at hDisj
    exact ⟨F₀, (mem_nsvFinSubsetsIn (nsvTriplesIn_mem hCM)).mpr ⟨hF₀M, h0Sub, h0Fin⟩,
      F₁, (mem_nsvFinSubsetsIn (nsvTriplesIn_mem hCM)).mpr ⟨hF₁M, h1Sub, h1Fin⟩, hpEq, hDisj⟩
  · rintro ⟨F₀, hF₀, F₁, hF₁, hpEq, hDisj⟩
    obtain ⟨hF₀M, h0Sub, h0Fin⟩ := (mem_nsvFinSubsetsIn (nsvTriplesIn_mem hCM)).mp hF₀
    obtain ⟨hF₁M, h1Sub, h1Fin⟩ := (mem_nsvFinSubsetsIn (nsvTriplesIn_mem hCM)).mp hF₁
    have haP : ({F₀} : ZFSet.{u}) ∈ ρ p := hpEq ▸ ZFSet.mem_pair.mpr (Or.inl rfl)
    have hbP : ({F₀, F₁} : ZFSet.{u}) ∈ ρ p := hpEq ▸ ZFSet.mem_pair.mpr (Or.inr rfl)
    refine ⟨{F₀}, haP, ?_⟩
    rw [realize_bex_of_transitive hT (by simpa only [envCons_succ] using hpM)]
    refine ⟨{F₀, F₁}, hbP, ?_⟩
    rw [realize_bex_of_transitive hT (by simpa only [envCons_succ, envCons_zero] using hT hpM haP)]
    refine ⟨F₀, ZFSet.mem_singleton.mpr rfl, ?_⟩
    rw [realize_bex_of_transitive hT (by simpa only [envCons_succ, envCons_zero] using hT hpM hbP)]
    refine ⟨F₁, ZFSet.mem_pair.mpr (Or.inr rfl), ?_⟩
    rw [realize_and, realize_and, realize_and, realize_and, realize_and,
      realize_isPair hT (by simpa only [envCons_succ] using hpM),
      realize_ball_of_transitive hT (by simpa only [envCons_succ, envCons_zero] using hF₀M),
      realize_ball_of_transitive hT hF₁M,
      realize_nsvIsFiniteF (by simpa using hw) (by simpa using hF₀M),
      realize_nsvIsFiniteF (by simpa only [envCons_succ] using hw) hF₁M,
      realize_nsvDisjointF (by simpa using hw) (by simpa using hpw) (by simpa using hw1)
        (by simpa using hAM) (by simpa using hF₀M) hF₁M (by simpa using hAF) h0Sub h1Sub]
    exact ⟨hpEq,
      fun t ht => (realize_memNSVTriplesF (by simpa using hw) (by simpa using hw1)
        (by simpa only [envCons_succ] using hCM) (hT hF₀M ht)).mpr (h0Sub ht),
      fun t ht => (realize_memNSVTriplesF (by simpa using hw) (by simpa using hw1)
        (by simpa only [envCons_succ] using hCM) (hT hF₁M ht)).mpr (h1Sub ht),
      h0Fin, h1Fin, hDisj⟩

/-- Compatibility of `v_p` and `v_q` in `nsvPoset M v_A v_C` (assuming `p, q ∈ P`). -/
def ZFFormula.nsvCompatF (w pw w1 A p q : ℕ) : ZFFormula :=
  bex p (bex (p + 1) (bex 1 (bex 1 (.and (isPair 1 0 (p + 4))
    (bex (q + 4) (bex (q + 5) (bex 1 (bex 1 (.and (isPair 1 0 (q + 8))
      (.and (nsvDisjointF (w + 8) (pw + 8) (w1 + 8) (A + 8) 5 0)
        (nsvDisjointF (w + 8) (pw + 8) (w1 + 8) (A + 8) 1 4)))))))))))

theorem realize_nsvCompatF {w pw w1 A p q : ℕ} {ρ : ℕ → ZFSet.{u}}
    {A₀ C p₀ q₀ : ZFSet.{u}}
    (hw : ρ w = ZFSet.omega) (hpw : ρ pw = TransitiveModel.powersetIn M ZFSet.omega)
    (hw1 : ρ w1 = aleph1In M) (hA : ρ A = A₀) (hp : ρ p = p₀) (hq : ρ q = q₀)
    (hAM : A₀ ∈ M) (hCM : C ∈ M)
    (hAF : ZFSet.IsFunc (aleph1In M) (TransitiveModel.powersetIn M ZFSet.omega) A₀)
    (hpP : p₀ ∈ (nsvPoset M A₀ C hAM hCM).P)
    (hqP : q₀ ∈ (nsvPoset M A₀ C hAM hCM).P) :
    Realize M (nsvCompatF w pw w1 A p q) ρ ↔
      (nsvPoset M A₀ C hAM hCM).Compat p₀ q₀ := by
  have hT := TransitiveModel.trans (M := M)
  have hpM : p₀ ∈ M := hT (nsvPoset M A₀ C hAM hCM).P_mem hpP
  have hqM : q₀ ∈ M := hT (nsvPoset M A₀ C hAM hCM).P_mem hqP
  have hpM' : ρ p ∈ M := hp ▸ hpM
  have hqM' : ρ q ∈ M := hq ▸ hqM
  obtain ⟨F₀, hF₀, F₁, hF₁, hpEq, _⟩ := (mem_nsvPoset_P hAM hCM).mp hpP
  obtain ⟨G₀, hG₀, G₁, hG₁, hqEq, _⟩ := (mem_nsvPoset_P hAM hCM).mp hqP
  obtain ⟨hF₀M, hF₀S, _⟩ := (mem_nsvFinSubsetsIn (nsvTriplesIn_mem hCM)).mp hF₀
  obtain ⟨hF₁M, hF₁S, _⟩ := (mem_nsvFinSubsetsIn (nsvTriplesIn_mem hCM)).mp hF₁
  obtain ⟨hG₀M, hG₀S, _⟩ := (mem_nsvFinSubsetsIn (nsvTriplesIn_mem hCM)).mp hG₀
  obtain ⟨hG₁M, hG₁S, _⟩ := (mem_nsvFinSubsetsIn (nsvTriplesIn_mem hCM)).mp hG₁
  have hCompatRhs : (nsvPoset M A₀ C hAM hCM).Compat p₀ q₀ ↔
      NSVDisjoint A₀ F₀ G₁ ∧ NSVDisjoint A₀ G₀ F₁ := by
    rw [hpEq, hqEq]
    exact nsvPoset_compat_iff hAM hCM (hpEq ▸ hpP) (hqEq ▸ hqP)
  rw [hCompatRhs, nsvCompatF, realize_bex_of_transitive hT hpM']
  constructor
  · rintro ⟨a, hap, ha⟩
    rw [realize_bex_of_transitive hT (by simpa only [envCons_succ] using hpM')] at ha
    obtain ⟨b, hbp, hb⟩ := ha
    rw [realize_bex_of_transitive hT (by simpa using hT hpM' hap)] at hb
    obtain ⟨F₀', hF₀'a, hF₀'⟩ := hb
    rw [realize_bex_of_transitive hT (by simpa using hT hpM' hbp)] at hF₀'
    obtain ⟨F₁', hF₁'b, hF₁'⟩ := hF₀'
    rw [realize_and, realize_isPair hT (by simpa only [envCons_succ] using hpM'),
      realize_bex_of_transitive hT (by simpa only [envCons_succ] using hqM')] at hF₁'
    obtain ⟨hpEq', c, hcq, hc⟩ := hF₁'
    simp only [envCons_zero, envCons_succ, hp] at hpEq'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hpEq'.symm.trans hpEq)
    rw [realize_bex_of_transitive hT (by simpa only [envCons_succ] using hqM')] at hc
    obtain ⟨d, hdq, hd⟩ := hc
    rw [realize_bex_of_transitive hT (by simpa using hT hqM' hcq)] at hd
    obtain ⟨G₀', hG₀'c, hG₀'⟩ := hd
    rw [realize_bex_of_transitive hT (by simpa using hT hqM' hdq)] at hG₀'
    obtain ⟨G₁', hG₁'d, hG₁'⟩ := hG₀'
    rw [realize_and, realize_isPair hT (by simpa using hqM'), realize_and] at hG₁'
    obtain ⟨hqEq', hD1, hD2⟩ := hG₁'
    simp only [envCons_zero, envCons_succ, hq] at hqEq'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hqEq'.symm.trans hqEq)
    rw [realize_nsvDisjointF (w := w + 8) (pw := pw + 8) (w1 := w1 + 8) (A := A + 8)
      (F0 := 5) (F1 := 0) (by simpa using hw) (by simpa using hpw) (by simpa using hw1)
      (by simpa [hA] using hAM) (by simpa using hF₀M) hG₁M (by simpa [hA] using hAF) hF₀S hG₁S]
      at hD1
    rw [realize_nsvDisjointF (w := w + 8) (pw := pw + 8) (w1 := w1 + 8) (A := A + 8)
      (F0 := 1) (F1 := 4) (by simpa using hw) (by simpa using hpw) (by simpa using hw1)
      (by simpa [hA] using hAM) (by simpa using hG₀M) (by simpa using hF₁M)
      (by simpa only [envCons_succ, hA] using hAF) hG₀S hF₁S] at hD2
    simp only [envCons_zero, envCons_succ, hA] at hD1 hD2
    exact ⟨hD1, hD2⟩
  · rintro ⟨hD1, hD2⟩
    have haP : ({F₀} : ZFSet.{u}) ∈ ρ p := (hp.trans hpEq) ▸ ZFSet.mem_pair.mpr (Or.inl rfl)
    have hbP : ({F₀, F₁} : ZFSet.{u}) ∈ ρ p := (hp.trans hpEq) ▸ ZFSet.mem_pair.mpr (Or.inr rfl)
    have hcQ : ({G₀} : ZFSet.{u}) ∈ ρ q := (hq.trans hqEq) ▸ ZFSet.mem_pair.mpr (Or.inl rfl)
    have hdQ : ({G₀, G₁} : ZFSet.{u}) ∈ ρ q := (hq.trans hqEq) ▸ ZFSet.mem_pair.mpr (Or.inr rfl)
    refine ⟨{F₀}, haP, ?_⟩
    rw [realize_bex_of_transitive hT (by simpa only [envCons_succ] using hpM')]
    refine ⟨{F₀, F₁}, hbP, ?_⟩
    rw [realize_bex_of_transitive hT (by simpa only [envCons_succ, envCons_zero] using hT hpM' haP)]
    refine ⟨F₀, ZFSet.mem_singleton.mpr rfl, ?_⟩
    rw [realize_bex_of_transitive hT (by simpa only [envCons_succ, envCons_zero] using hT hpM' hbP)]
    refine ⟨F₁, ZFSet.mem_pair.mpr (Or.inr rfl), ?_⟩
    rw [realize_and, realize_isPair hT (by simpa only [envCons_succ] using hpM'),
      realize_bex_of_transitive hT (by simpa only [envCons_succ] using hqM')]
    refine ⟨by simpa only [envCons_succ, hp, envCons_zero] using hpEq, {G₀}, hcQ, ?_⟩
    rw [realize_bex_of_transitive hT (by simpa only [envCons_succ] using hqM')]
    refine ⟨{G₀, G₁}, hdQ, ?_⟩
    rw [realize_bex_of_transitive hT (by simpa only [envCons_succ, envCons_zero] using hT hqM' hcQ)]
    refine ⟨G₀, ZFSet.mem_singleton.mpr rfl, ?_⟩
    rw [realize_bex_of_transitive hT (by simpa only [envCons_succ, envCons_zero] using hT hqM' hdQ)]
    refine ⟨G₁, ZFSet.mem_pair.mpr (Or.inr rfl), ?_⟩
    rw [realize_and, realize_isPair hT (by simpa only [envCons_succ] using hqM'), realize_and,
      realize_nsvDisjointF (w := w + 8) (pw := pw + 8) (w1 := w1 + 8) (A := A + 8)
        (F0 := 5) (F1 := 0) (by simpa using hw) (by simpa using hpw) (by simpa using hw1)
        (by simpa [hA] using hAM) (by simpa using hF₀M) hG₁M (by simpa [hA] using hAF) hF₀S hG₁S,
      realize_nsvDisjointF (w := w + 8) (pw := pw + 8) (w1 := w1 + 8) (A := A + 8)
        (F0 := 1) (F1 := 4) (by simpa using hw) (by simpa using hpw) (by simpa using hw1)
        (by simpa [hA] using hAM) (by simpa using hG₀M) (by simpa using hF₁M)
        (by simpa only [envCons_succ, hA] using hAF) hG₀S hF₁S]
    simp only [envCons_zero, envCons_succ, hA, hq]
    exact ⟨hqEq, hD1, hD2⟩

/-- Closed first-order ZF sentence asserting `ExistsNSVTowerIn`. -/
def existsNSVTowerSentence : ZFFormula :=
  -- `3=w, 2=w1, 1=pw, 0=A`; inside `∀ C, ...`: `4=w, 3=w1, 2=pw, 1=A, 0=C`;
  -- inside `∀ U, ...`: `5=w, 4=w1, 3=pw, 2=A, 1=C, 0=U`.
  .ex (.and (isOmega 0)
    (.ex (.and (isCardSuccF 1 0)
      (.ex (.and (isPowersetF 2 0)
        (.ex (.and (isIncOmega1TowerF 3 1 2 0)
          (.all ((isClubF 3 0).imp
            (.all ((ZFFormula.and (ball 0 (memNSVPosetPF 6 4 5 3 2 0))
              (ball 0 (ball 1 ((ZFFormula.not (.eq 1 0)).imp
                (.not (nsvCompatF 7 5 6 4 1 0)))))).imp
              (hasInjectionF 0 5))))))))))))

theorem isSentence_existsNSVTowerSentence : existsNSVTowerSentence.IsSentence := by
  have h0 : (isOmega 0).freeBound ≤ 1 := by decide
  have h1 : (isCardSuccF 1 0).freeBound ≤ 2 := by decide
  have h2 : (isPowersetF 2 0).freeBound ≤ 3 := by decide
  have h3 : (isIncOmega1TowerF 3 1 2 0).freeBound ≤ 4 := by decide
  have h4 : (isClubF 3 0).freeBound ≤ 5 := by decide
  have h5 : (memNSVPosetPF 6 4 5 3 2 0).freeBound ≤ 7 := by decide
  have h6 : (nsvCompatF 7 5 6 4 1 0).freeBound ≤ 8 := by decide
  have h7 : (hasInjectionF 0 5).freeBound ≤ 6 := by decide
  unfold IsSentence existsNSVTowerSentence
  simp only [ZFFormula.all, ZFFormula.imp, ZFFormula.ball, ZFFormula.bex, freeBound]
  omega

theorem satisfies_existsNSVTowerSentence {M : Set ZFSet.{u}} [TransitiveModel M] :
    Satisfies M existsNSVTowerSentence ↔ ExistsNSVTowerIn M := by
  have hT := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hPW : TransitiveModel.powersetIn M ZFSet.omega ∈ M := TransitiveModel.powersetIn_mem hW
  unfold Satisfies existsNSVTowerSentence ExistsNSVTowerIn
  constructor
  · rintro ⟨w, hwM, hΩ, w1, hw1M, hW1, pw, hpwM, hPW', A, hAM, hTower, hAllC⟩
    rw [realize_isOmega_iff hT hwM] at hΩ; simp only [envCons_zero] at hΩ; subst hΩ
    rw [realize_isCardSuccF_omega rfl hw1M] at hW1
    simp only [envCons_zero] at hW1; subst hW1
    rw [realize_isPowersetF (by simpa only [envCons_succ, envCons_zero] using hW) hpwM] at hPW'
    simp only [envCons_zero, envCons_succ] at hPW'; subst hPW'
    rw [realize_isIncOmega1TowerF (w := 3) (pw := 1) (w1 := 2) (A := 0) rfl rfl rfl hAM] at hTower
    rw [realize_all] at hAllC
    refine ⟨A, hAM, hTower, fun C hCM hClub U hUM hAnti => ?_⟩
    have hC := hAllC C hCM
    rw [realize_imp, realize_isClubF (w1 := 3) (C := 0) rfl hCM, realize_all] at hC
    have hU := hC hClub U hUM
    rw [realize_imp, realize_and, realize_ball_of_transitive hT hUM,
      realize_ball_of_transitive hT hUM,
      realize_hasInjectionF hT hUM (by simpa only [envCons_succ, envCons_zero] using hW)] at hU
    refine hU ⟨fun p hp => (realize_memNSVPosetPF (w := 6) (pw := 4) (w1 := 5) (A := 3) (C := 2)
        (p := 0) rfl rfl rfl hAM hCM (hT hUM hp) hTower.1).mpr (hAnti.1 hp), fun p hp => ?_⟩
    rw [realize_ball_of_transitive hT (by simpa only [envCons_succ, envCons_zero] using hUM)]
    intro q hq
    rw [realize_imp, realize_not, realize_eq, realize_not]
    have hComp := realize_nsvCompatF (M := M) (w := 7) (pw := 5) (w1 := 6) (A := 4) (p := 1)
      (q := 0) (ρ := envCons q (envCons p (envCons U (envCons C (envCons A
        (envCons (TransitiveModel.powersetIn M ZFSet.omega)
          (envCons (aleph1In M) (envCons ZFSet.omega (fun _ => ∅)))))))))
      (A₀ := A) (C := C) (p₀ := p) (q₀ := q)
      rfl rfl rfl rfl rfl rfl hAM hCM hTower.1 (hAnti.1 hp) (hAnti.1 hq)
    rw [hComp]
    exact fun hne => hAnti.2 p hp q hq hne
  · rintro ⟨A, hAM, hTower, hAllC⟩
    refine ⟨ZFSet.omega, hW, (realize_isOmega_iff hT hW).mpr rfl,
      aleph1In M, aleph1In_mem, (realize_isCardSuccF_omega rfl aleph1In_mem).mpr rfl,
      TransitiveModel.powersetIn M ZFSet.omega, hPW,
      (realize_isPowersetF (by simpa only [envCons_succ, envCons_zero] using hW) hPW).mpr rfl,
      A, hAM,
      (realize_isIncOmega1TowerF (w := 3) (pw := 1) (w1 := 2) (A := 0) rfl rfl rfl hAM).mpr hTower,
      ?_⟩
    rw [realize_all]
    intro C hCM
    rw [realize_imp, realize_isClubF (w1 := 3) (C := 0) rfl hCM, realize_all]
    intro hClub U hUM
    rw [realize_imp, realize_and, realize_ball_of_transitive hT hUM,
      realize_ball_of_transitive hT hUM,
      realize_hasInjectionF hT hUM (by simpa only [envCons_succ, envCons_zero] using hW)]
    rintro ⟨hSub, hIncomp⟩
    have hSubP : U ⊆ (nsvPoset M A C hAM hCM).P := fun p hp =>
      (realize_memNSVPosetPF (M := M) (w := 6) (pw := 4) (w1 := 5) (A := 3) (C := 2) (p := 0)
        (ρ := envCons p (envCons U (envCons C (envCons A
          (envCons (TransitiveModel.powersetIn M ZFSet.omega)
            (envCons (aleph1In M) (envCons ZFSet.omega (fun _ => ∅))))))))
        rfl rfl rfl hAM hCM (hT hUM hp) hTower.1).mp (hSub p hp)
    refine hAllC C hCM hClub U hUM ⟨hSubP, fun p hp q hq hne => ?_⟩
    have h1 := hIncomp p hp
    rw [realize_ball_of_transitive hT (by simpa only [envCons_succ, envCons_zero] using hUM)] at h1
    have h2 := h1 q hq
    rw [realize_imp, realize_not, realize_eq, realize_not] at h2
    have hComp := realize_nsvCompatF (M := M) (w := 7) (pw := 5) (w1 := 6) (A := 4) (p := 1)
      (q := 0) (ρ := envCons q (envCons p (envCons U (envCons C (envCons A
        (envCons (TransitiveModel.powersetIn M ZFSet.omega)
          (envCons (aleph1In M) (envCons ZFSet.omega (fun _ => ∅)))))))))
      (A₀ := A) (C := C) (p₀ := p) (q₀ := q)
      rfl rfl rfl rfl rfl rfl hAM hCM hTower.1 (hSubP hp) (hSubP hq)
    rw [hComp] at h2
    exact h2 hne

end NSVDefinitions

end TopologyByExample.Forcing
