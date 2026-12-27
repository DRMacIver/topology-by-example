/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Definability.Restrict
public import TopologyByExample.Forcing.Laver.Fusion
public import TopologyByExample.Forcing.Laver.InitialSuccessors
public import TopologyByExample.Forcing.Laver.Trees
public import TopologyByExample.Forcing.Proper.AlephOne
public import TopologyByExample.Forcing.Proper.AtomicFormulas
public import TopologyByExample.Forcing.Proper.AxiomA
public import TopologyByExample.Forcing.Proper.CheckNames
public import TopologyByExample.Forcing.Proper.Closed
public import TopologyByExample.Forcing.Proper.Decisions
public import TopologyByExample.Forcing.Proper.Definition
public import TopologyByExample.Forcing.Sequence.Append

/-!
# Laver forcing satisfies Axiom A

Let `A` be an antichain of Laver forcing in `M`. For every Laver tree `T` and every `n` there is a
tree `T' ≤ₙ T` which is compatible with only countably many members of `A`. So Laver forcing
satisfies Axiom A in `M`, and it is proper in `M`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.Forcing

universe u

variable {M : Set ZFSet.{u}} [TransitiveModel M]

section

theorem mem_of_union_mem_omega {a b c : ZFSet.{u}}
    (ha : a ∈ ZFSet.omega.{u}) (hb : b ∈ ZFSet.omega.{u}) (hc : c ∈ ZFSet.omega.{u})
    (h : a ∪ b ∈ c) : a ∈ c ∧ b ∈ c := by
  have hO := isOrdinal_omega.mem hc
  rcases (isOrdinal_omega.mem ha).mem_trichotomous (isOrdinal_omega.mem hb) with h1 | h2 | h3
  · have hEq : a ∪ b = b := ZFSet.ext fun x => by
      rw [ZFSet.mem_union]
      exact ⟨fun h' => h'.elim (fun hx => (isOrdinal_omega.mem hb).isTransitive _ h1 hx) id, Or.inr⟩
    rw [hEq] at h; exact ⟨hO.isTransitive _ h h1, h⟩
  · have hEq : a ∪ b = a := by
      rw [← h2]; ext x; rw [ZFSet.mem_union]; exact ⟨fun h' => h'.elim id id, Or.inl⟩
    rw [hEq] at h; exact ⟨h, h2 ▸ h⟩
  · have hEq : a ∪ b = a := ZFSet.ext fun x => by
      rw [ZFSet.mem_union]
      exact ⟨fun h' => h'.elim id (fun hx => (isOrdinal_omega.mem ha).isTransitive _ h3 hx), Or.inl⟩
    rw [hEq] at h; exact ⟨h, hO.isTransitive _ h h3⟩

/-- A node `t ∈ T` is *good* (for antichain `A`) if there is a Laver subtree `S ⊆ laverSubtree T t`
with stem `t` compatible with only countably many elements of `A`. -/
private def LaverGood (M : Set ZFSet.{u}) [TransitiveModel M] (T A t : ZFSet.{u}) : Prop :=
  ∃ S ∈ laverP M, S ⊆ laverSubtree T t ∧ IsLaverStem S t ∧
    IsCountableIn M (ZFSet.sep (fun a => (laverPoset M).Compat S a) A)

/-- `LaverGoodWit M T A t S` says `S ∈ laverP M` witnesses `LaverGood M T A t`. -/
private def LaverGoodWit (M : Set ZFSet.{u}) [TransitiveModel M] (T A t S : ZFSet.{u}) : Prop :=
  S ∈ laverP M ∧ S ⊆ laverSubtree T t ∧ IsLaverStem S t ∧
    IsCountableIn M (ZFSet.sep (fun a => (laverPoset M).Compat S a) A)

private theorem definable2_laverGoodWit {T A : ZFSet.{u}} (hT : IsLaverTree M T) (hAM : A ∈ M) :
    Definable2 M (fun t S => LaverGoodWit M T A t S) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  -- `0 = t, 1 = S`
  have hSMem : DefinablePred M (fun ρ => ρ 1 ∈ laverP M) :=
    (Delta0Pred.mem_const (laverP_mem (M := M)) 1).toDefinable
  have hSub : DefinablePred M (fun ρ => ρ 1 ⊆ T ∧ ∀ u ∈ ρ 1, u ⊆ ρ 0 ∨ ρ 0 ⊆ u) :=
    ((Delta0Pred.ball hTrans 1 (Delta0Pred.mem_const hT.1 0)).and
      (Delta0Pred.ball hTrans 1
        ((Delta0Pred.subset hTrans TransitiveModel.nonempty 0 1).or
          (Delta0Pred.subset hTrans TransitiveModel.nonempty 1 0)))).toDefinable.of_iff
      fun _ _ => by simp only [envCons_zero, envCons_succ, ZFSet.subset_def]
  -- `IsLaverStem (ρ 1) (ρ 0)` using `pureDelta0_isLaverStem`:
  -- params: `[ω]`, vars: `0 = t, 1 = S, 2 = ω`
  have hStemRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ρ 0 ∈ ρ 1 ∧ (∀ t ∈ ρ 1, t ⊆ ρ 0 ∨ ρ 0 ⊆ t) ∧
      ∀ t ∈ ρ 1, ρ 0 ⊆ t → ∀ N ∈ ρ 2, ∃ k ∈ ρ 2, N ∈ k ∧
        ∃ u ∈ ρ 1, ∃ d ∈ ρ 2, (∀ a ∈ d, a ∈ dom t) ∧ (∀ a ∈ dom t, a ∈ d) ∧
          (∀ x ∈ u, x = ZFSet.pair d k ∨ x ∈ t) ∧ ZFSet.pair d k ∈ u ∧ t ⊆ u) :=
    pureDelta0_isLaverStem 2 1 0
  have hStem : DefinablePred M (fun ρ =>
      ρ 0 ∈ ρ 1 ∧ (∀ t ∈ ρ 1, t ⊆ ρ 0 ∨ ρ 0 ⊆ t) ∧
      ∀ t ∈ ρ 1, ρ 0 ⊆ t → ∀ N ∈ ZFSet.omega.{u}, ∃ k ∈ ZFSet.omega.{u}, N ∈ k ∧
        ∃ u ∈ ρ 1, ∃ d ∈ ZFSet.omega.{u}, (∀ a ∈ d, a ∈ dom t) ∧ (∀ a ∈ dom t, a ∈ d) ∧
          (∀ x ∈ u, x = ZFSet.pair d k ∨ x ∈ t) ∧ ZFSet.pair d k ∈ u ∧ t ⊆ u) :=
    ((hStemRaw.toDefinablePred (M := M)).reindex (fun | 0 => 1 | 1 => 2 | _ => 0)).spec hW
      |>.of_iff fun _ _ => by simp only [Function.comp_apply, envCons_zero, envCons_succ]
  -- Countable compatibility: `∃ B ∈ M, B ⊆ A ∧ (∀ a ∈ A, a ∈ B ↔ Compat S a) ∧ IsCountableIn M B`
  have hBSpec : DefinablePred M (fun ρ =>
      -- `0 = B, 1 = t, 2 = S`
      ρ 0 ⊆ A ∧ (∀ a ∈ A, a ∈ ρ 0 ↔ (laverPoset M).Compat (ρ 2) a) ∧ IsCountableIn M (ρ 0)) :=
    (((Delta0Pred.ball hTrans 0 (Delta0Pred.mem_const hAM 0)).and
      (Delta0Pred.ball_const hTrans hAM
        ((Delta0Pred.mem TransitiveModel.nonempty 0 1).iff
          ((laverPoset M).delta0_compat 3 0)))).toDefinable.and
      (definable1_isCountableIn (M := M))).of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, ZFSet.subset_def, and_assoc]
  have hCnt : DefinablePred M (fun ρ =>
      ∃ B ∈ M, B ⊆ A ∧ (∀ a ∈ A, a ∈ B ↔ (laverPoset M).Compat (ρ 1) a) ∧ IsCountableIn M B) :=
    DefinablePred.ex hBSpec
  refine (hSMem.and (hSub.and (hStem.and hCnt))).of_iff fun ρ _ => ?_
  unfold LaverGoodWit
  refine and_congr_right fun hSP => ?_
  have hSSub := (mem_laverP.mp hSP).2.1
  have hSubIff : (ρ 1 ⊆ T ∧ ∀ u ∈ ρ 1, u ⊆ ρ 0 ∨ ρ 0 ⊆ u) ↔ ρ 1 ⊆ laverSubtree T (ρ 0) :=
    ⟨fun ⟨h1, h2⟩ u hu => ZFSet.mem_sep.mpr ⟨h1 hu, h2 u hu⟩,
     fun h => ⟨fun u hu => (ZFSet.mem_sep.mp (h hu)).1, fun u hu => (ZFSet.mem_sep.mp (h hu)).2⟩⟩
  have hCntIff : (∃ B ∈ M, B ⊆ A ∧ (∀ a ∈ A, a ∈ B ↔ (laverPoset M).Compat (ρ 1) a) ∧
      IsCountableIn M B) ↔
      IsCountableIn M (ZFSet.sep (fun a => (laverPoset M).Compat (ρ 1) a) A) := by
    constructor
    · rintro ⟨B, _, hBA, hBiff, hBCnt⟩
      have hEq : B = ZFSet.sep (fun a => (laverPoset M).Compat (ρ 1) a) A := by
        ext a; rw [ZFSet.mem_sep]; exact ⟨fun ha => ⟨hBA ha, (hBiff a (hBA ha)).mp ha⟩,
          fun ⟨haA, hc⟩ => (hBiff a haA).mpr hc⟩
      exact hEq ▸ hBCnt
    · intro hCnt
      have hBM : ZFSet.sep (fun a => (laverPoset M).Compat (ρ 1) a) A ∈ M := by
        have hP : Definable1 M (fun a => (laverPoset M).Compat (ρ 1) a) :=
          (((laverPoset M).delta0_compat 0 1).spec (hTrans laverP_mem hSP)).toDefinable.of_iff
            fun _ _ => by simp only [envCons_zero, envCons_succ]
        exact TransitiveModel.sep_mem_of_definable hP hAM
      exact ⟨_, hBM, ZFSet.sep_subset, fun a haA => by rw [ZFSet.mem_sep]; exact and_iff_right haA,
        hCnt⟩
  exact and_congr hSubIff (and_congr (isLaverStem_iff_pureDelta0 hSSub) hCntIff)

private theorem definable1_laverGood {T A : ZFSet.{u}} (hT : IsLaverTree M T) (hAM : A ∈ M) :
    Definable1 M (fun t => LaverGood M T A t) := by
  have hW2 := definable2_laverGoodWit hT hAM
  refine (DefinablePred.bex_const TransitiveModel.trans (laverP_mem (M := M))
    (hW2.reindex (fun | 0 => 1 | _ => 0))).of_iff fun ρ _ => ?_
  simp only [Function.comp_apply, envCons_zero, envCons_succ, LaverGood, LaverGoodWit]
  exact exists_congr fun S => ⟨fun ⟨hSP, _, h2, h3, h4⟩ => ⟨hSP, h2, h3, h4⟩,
    fun ⟨hSP, h2, h3, h4⟩ => ⟨hSP, hSP, h2, h3, h4⟩⟩

/-- Given a countable index set `I ∈ M` and a function `F : I → laverP M` in `M` such that each
`F(i)` is compatible with only countably many elements of `A`, the union of their compatible
subsets in `A` is countable in `M`. -/
private theorem isCountableIn_compat_union {A I F : ZFSet.{u}}
    (hAM : A ∈ M) (hIM : I ∈ M) (hICnt : IsCountableIn M I)
    (hFM : F ∈ M) (hFFunc : ZFSet.IsFunc I (laverP M) F)
    (hEach : ∀ i ∈ I,
      IsCountableIn M (ZFSet.sep (fun a => (laverPoset M).Compat (apply F i) a) A)) :
    IsCountableIn M (ZFSet.sep (fun a => ∃ i ∈ I, (laverPoset M).Compat (apply F i) a) A) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hPowA : TransitiveModel.powersetIn M A ∈ M := TransitiveModel.powersetIn_mem hAM
  -- Build the family `𝒞 = { {a ∈ A | Compat (F i) a} | i ∈ I } ∈ M`.
  let 𝒞 := ZFSet.sep (fun B => ∃ i ∈ I, ∃ S ∈ ran F, ZFSet.pair i S ∈ F ∧
      B ⊆ A ∧ ∀ a ∈ A, a ∈ B ↔ (laverPoset M).Compat S a) (TransitiveModel.powersetIn M A)
  have h𝒞M : 𝒞 ∈ M := by
    have hD1 : Definable1 M (fun B => ∃ i ∈ I, ∃ S ∈ ran F, ZFSet.pair i S ∈ F ∧
        B ⊆ A ∧ ∀ a ∈ A, a ∈ B ↔ (laverPoset M).Compat S a) :=
      (Delta0Pred.bex_const hTrans hIM
        (Delta0Pred.bex_const hTrans (ran_mem hFM)
          ((Delta0Pred.pair_mem_const hTrans TransitiveModel.nonempty hFM 1 0).and
            ((Delta0Pred.ball hTrans 2 (Delta0Pred.mem_const hAM 0)).and
              (Delta0Pred.ball_const hTrans hAM
                ((Delta0Pred.mem TransitiveModel.nonempty 0 3).iff
                  ((laverPoset M).delta0_compat 1 0))))))).toDefinable.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, ZFSet.subset_def]
    exact TransitiveModel.sep_mem_of_definable hD1 hPowA
  have h𝒞Cnt : IsCountableIn M 𝒞 := by
    rcases ZFSet.eq_empty_or_nonempty I with rfl | ⟨i₀, hi₀I⟩
    · have h𝒞0 : 𝒞 = ∅ := by
        ext B; simp only [𝒞, ZFSet.mem_sep, ZFSet.notMem_empty, iff_false, not_and]
        intro _; rintro ⟨_, hi, _⟩; exact hi
      rw [h𝒞0]; exact isCountableIn_empty
    · -- Surjection `g : I → 𝒞` mapping `i ↦ {a ∈ A | Compat (F i) a}`.
      let g := ZFSet.sep (fun pr => ∃ i ∈ I, ∃ B ∈ 𝒞, pr = ZFSet.pair i B ∧
          ∃ S ∈ ran F, ZFSet.pair i S ∈ F ∧
            ∀ a ∈ A, a ∈ B ↔ (laverPoset M).Compat S a) (ZFSet.prod I 𝒞)
      have hgM : g ∈ M := by
        have hD1 : Definable1 M (fun pr => ∃ i ∈ I, ∃ B ∈ 𝒞, pr = ZFSet.pair i B ∧
            ∃ S ∈ ran F, ZFSet.pair i S ∈ F ∧
              ∀ a ∈ A, a ∈ B ↔ (laverPoset M).Compat S a) :=
          (Delta0Pred.bex_const hTrans hIM (Delta0Pred.bex_const hTrans h𝒞M
            ((Delta0Pred.isPair hTrans TransitiveModel.nonempty 1 0 2).and
              (Delta0Pred.bex_const hTrans (ran_mem hFM)
                ((Delta0Pred.pair_mem_const hTrans TransitiveModel.nonempty hFM 2 0).and
                  (Delta0Pred.ball_const hTrans hAM
                    ((Delta0Pred.mem TransitiveModel.nonempty 0 2).iff
                      ((laverPoset M).delta0_compat 1 0)))))))).toDefinable.of_iff fun _ _ => by
            simp only [envCons_zero, envCons_succ]
        exact TransitiveModel.sep_mem_of_definable hD1 (TransitiveModel.prod_mem hIM h𝒞M)
      have hgSurj : HasSurjectionIn M I 𝒞 := by
        refine ⟨g, hgM, ⟨ZFSet.sep_subset, fun i hi => ?_⟩, fun B hB => ?_⟩
        · let Bi := ZFSet.sep (fun a => (laverPoset M).Compat (apply F i) a) A
          have hBiM : Bi ∈ M := by
            have hP : Definable1 M (fun a => (laverPoset M).Compat (apply F i) a) :=
              (((laverPoset M).delta0_compat 0 1).spec
                (hTrans laverP_mem (apply_mem_codomain hFFunc hi))).toDefinable.of_iff
                fun _ _ => by simp only [envCons_zero, envCons_succ]
            exact TransitiveModel.sep_mem_of_definable hP hAM
          have hip : ZFSet.pair i (apply F i) ∈ F :=
            pair_apply_mem (isFunction_of_isFunc hFFunc) ((dom_eq_of_isFunc hFFunc).symm ▸ hi)
          have hBi𝒞 : Bi ∈ 𝒞 := ZFSet.mem_sep.mpr
            ⟨(TransitiveModel.mem_powersetIn hAM).mpr ⟨hBiM, ZFSet.sep_subset⟩,
              i, hi, apply F i, mem_ran.mpr ⟨i, hip⟩, hip, ZFSet.sep_subset,
              fun a haA => by simp only [Bi, ZFSet.mem_sep]; exact and_iff_right haA⟩
          refine ⟨Bi, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hi, hBi𝒞⟩, i, hi, Bi, hBi𝒞,
            rfl, apply F i, mem_ran.mpr ⟨i, hip⟩, hip,
            fun a haA => by simp only [Bi, ZFSet.mem_sep]; exact and_iff_right haA⟩,
            fun B' hB' => ?_⟩
          obtain ⟨_, i', _, B'', hB''𝒞, heq, S', _, hi'S', hiff⟩ := ZFSet.mem_sep.mp hB'
          obtain ⟨hiEq, hBEq⟩ := ZFSet.pair_inj.mp heq
          subst hiEq; subst hBEq
          have hS'Eq : S' = apply F i :=
            (isFunction_of_isFunc hFFunc).2 i S' (apply F i) hi'S' hip
          subst hS'Eq
          have hB'Sub : B' ⊆ A := ((TransitiveModel.mem_powersetIn hAM).mp
            (ZFSet.mem_sep.mp hB''𝒞).1).2
          ext a; simp only [Bi, ZFSet.mem_sep]
          exact ⟨fun ha => ⟨hB'Sub ha, (hiff a (hB'Sub ha)).mp ha⟩,
            fun ⟨haA, hc⟩ => (hiff a haA).mpr hc⟩
        · obtain ⟨_, i, hi, S, hSran, hiS, _, hiff⟩ := ZFSet.mem_sep.mp hB
          exact ⟨i, hi, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hi, hB⟩, i, hi, B, hB, rfl,
            S, hSran, hiS, hiff⟩⟩
      have hSurjW : HasSurjectionIn M ZFSet.omega.{u} 𝒞 := by
        obtain ⟨h, hhM, hhSurj⟩ :=
          hasSurjectionIn_of_hasInjectionIn hIM TransitiveModel.omega_mem hi₀I hICnt
        obtain ⟨g', hg'M, hg'Surj⟩ := hgSurj
        exact hasSurjectionIn_trans TransitiveModel.omega_mem hIM h𝒞M
          ⟨h, hhM, hhSurj⟩ ⟨g', hg'M, hg'Surj⟩
      exact hasInjectionIn_of_hasSurjectionIn h𝒞M TransitiveModel.omega_mem hSurjW
  have hEach𝒞 : ∀ B ∈ 𝒞, IsCountableIn M B := by
    intro B hB
    obtain ⟨hBPow, i, hi, S, _, hiS, hBA, hiff⟩ := ZFSet.mem_sep.mp hB
    have hSEq : S = apply F i := (apply_eq_of_mem (isFunction_of_isFunc hFFunc) hiS).symm
    subst hSEq
    have hBEq : B = ZFSet.sep (fun a => (laverPoset M).Compat (apply F i) a) A := by
      ext a; rw [ZFSet.mem_sep]
      exact ⟨fun ha => ⟨hBA ha, (hiff a (hBA ha)).mp ha⟩, fun ⟨haA, hc⟩ => (hiff a haA).mpr hc⟩
    exact hBEq ▸ hEach i hi
  have hUnionCnt : IsCountableIn M (ZFSet.sUnion 𝒞) :=
    isCountableIn_sUnion_of_isCountableIn h𝒞M h𝒞Cnt hEach𝒞
  have hEq : ZFSet.sep (fun a => ∃ i ∈ I, (laverPoset M).Compat (apply F i) a) A =
      ZFSet.sUnion 𝒞 := by
    ext a; rw [ZFSet.mem_sep, ZFSet.mem_sUnion]
    constructor
    · rintro ⟨haA, i, hi, hComp⟩
      let Bi := ZFSet.sep (fun x => (laverPoset M).Compat (apply F i) x) A
      have hBiM : Bi ∈ M := by
        have hP : Definable1 M (fun x => (laverPoset M).Compat (apply F i) x) :=
          (((laverPoset M).delta0_compat 0 1).spec
            (hTrans laverP_mem (apply_mem_codomain hFFunc hi))).toDefinable.of_iff
            fun _ _ => by simp only [envCons_zero, envCons_succ]
        exact TransitiveModel.sep_mem_of_definable hP hAM
      have hip := pair_apply_mem (isFunction_of_isFunc hFFunc)
        ((dom_eq_of_isFunc hFFunc).symm ▸ hi)
      refine ⟨Bi, ZFSet.mem_sep.mpr ⟨(TransitiveModel.mem_powersetIn hAM).mpr
        ⟨hBiM, ZFSet.sep_subset⟩, i, hi, apply F i, mem_ran.mpr ⟨i, hip⟩, hip, ZFSet.sep_subset,
        fun x hx => by simp only [Bi, ZFSet.mem_sep]; exact and_iff_right hx⟩,
        ZFSet.mem_sep.mpr ⟨haA, hComp⟩⟩
    · rintro ⟨B, hB𝒞, haB⟩
      obtain ⟨_, i, hi, S, _, hiS, hBA, hiff⟩ := ZFSet.mem_sep.mp hB𝒞
      have hSEq : S = apply F i := (apply_eq_of_mem (isFunction_of_isFunc hFFunc) hiS).symm
      exact ⟨hBA haB, i, hi, hSEq ▸ (hiff a (hBA haB)).mp haB⟩
  exact hEq ▸ hUnionCnt

/-- Canonical choice of a `LaverGoodWit` function `F : I → laverP M` in `M` for any `I ∈ M`
whose elements `u ∈ I` all satisfy `LaverGood M T A u`. -/
private theorem exists_laverGood_selector {T A I : ZFSet.{u}} (hT : IsLaverTree M T)
    (hAM : A ∈ M) (hIM : I ∈ M) (hAll : ∀ u ∈ I, LaverGood M T A u) :
    ∃ F ∈ M, ZFSet.IsFunc I (laverP M) F ∧
      ∀ u ∈ I, LaverGoodWit M T A u (apply F u) := by
  have hTrans := TransitiveModel.trans (M := M)
  obtain ⟨γ, hγM, hγOrd, e, heM, heFunc, heSurj⟩ := TransitiveModel.choice (laverP_mem (M := M))
  have hW2 := definable2_laverGoodWit hT hAM
  let F := ZFSet.sep (fun pr => ∃ u ∈ I, ∃ S ∈ laverP M, pr = ZFSet.pair u S ∧
      LaverGoodWit M T A u S ∧ ∃ ξ ∈ γ, ZFSet.pair ξ S ∈ e ∧
        ∀ η ∈ ξ, ∀ S' ∈ laverP M, ZFSet.pair η S' ∈ e → ¬ LaverGoodWit M T A u S')
    (ZFSet.prod I (laverP M))
  have hFM : F ∈ M := by
    have hD1 : Definable1 M (fun pr => ∃ u ∈ I, ∃ S ∈ laverP M, pr = ZFSet.pair u S ∧
        LaverGoodWit M T A u S ∧ ∃ ξ ∈ γ, ZFSet.pair ξ S ∈ e ∧
          ∀ η ∈ ξ, ∀ S' ∈ laverP M, ZFSet.pair η S' ∈ e → ¬ LaverGoodWit M T A u S') :=
      (DefinablePred.bex_const hTrans hIM (DefinablePred.bex_const hTrans laverP_mem
        ((Delta0Pred.isPair hTrans TransitiveModel.nonempty 1 0 2).toDefinable.and
          ((hW2.reindex (fun | 0 => 1 | _ => 0)).and
            (DefinablePred.bex_const hTrans hγM
              ((Delta0Pred.pair_mem_const hTrans TransitiveModel.nonempty heM 0 1).toDefinable.and
                (DefinablePred.ball hTrans 0 (DefinablePred.ball_const hTrans laverP_mem
                  ((Delta0Pred.pair_mem_const hTrans TransitiveModel.nonempty
                      heM 1 0).toDefinable.imp
                    (hW2.reindex (fun | 0 => 4 | _ => 0)).not))))))))).of_iff fun _ _ => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ]
    exact TransitiveModel.sep_mem_of_definable hD1 (TransitiveModel.prod_mem hIM laverP_mem)
  have hFFunc : ZFSet.IsFunc I (laverP M) F := by
    refine ⟨ZFSet.sep_subset, fun u hu => ?_⟩
    obtain ⟨S₁, hS₁P, hS₁Sub, hS₁St, hS₁Cnt⟩ := hAll u hu
    obtain ⟨ξ₁, hξ₁γ, hξ₁S₁⟩ := heSurj S₁ hS₁P
    let R : Set Ordinal.{u} :=
      { rk | ∃ ξ ∈ γ, rk = ξ.rank ∧ ∃ S ∈ laverP M, ZFSet.pair ξ S ∈ e ∧ LaverGoodWit M T A u S }
    obtain ⟨ξ, hξγ, hξrk, S₀, hS₀P, hξS₀, hS₀Wit⟩ :=
      WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) R
        ⟨ξ₁.rank, ξ₁, hξ₁γ, rfl, S₁, hS₁P, hξ₁S₁, hS₁P, hS₁Sub, hS₁St, hS₁Cnt⟩
    have hMin : ∀ η ∈ ξ, ∀ S' ∈ laverP M, ZFSet.pair η S' ∈ e → ¬ LaverGoodWit M T A u S' :=
      fun η hη S' hS' hηS' hW' =>
        WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) R
          ⟨η, hγOrd.isTransitive _ hξγ hη, rfl, S', hS', hηS', hW'⟩
          (hξrk ▸ ZFSet.rank_lt_of_mem hη)
    refine ⟨S₀, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hu, hS₀P⟩,
      u, hu, S₀, hS₀P, rfl, hS₀Wit, ξ, hξγ, hξS₀, hMin⟩, fun S' hS' => ?_⟩
    obtain ⟨_, u', _, S'', hS''P, heq, hW'', ξ', hξ'γ, hξ'S'', hMin'⟩ := ZFSet.mem_sep.mp hS'
    obtain ⟨huEq, hSEq⟩ := ZFSet.pair_inj.mp heq
    subst huEq; subst hSEq
    have hξEq : ξ' = ξ := by
      rcases (hγOrd.mem hξ'γ).mem_trichotomous (hγOrd.mem hξγ) with h1 | h2 | h3
      · exact (hMin ξ' h1 S' hS''P hξ'S'' hW'').elim
      · exact h2
      · exact (hMin' ξ h3 S₀ hS₀P hξS₀ hS₀Wit).elim
    subst hξEq
    exact (isFunction_of_isFunc heFunc).2 ξ' S' S₀ hξ'S'' hξS₀
  refine ⟨F, hFM, hFFunc, fun u hu => ?_⟩
  have hp := pair_apply_mem (isFunction_of_isFunc hFFunc) ((dom_eq_of_isFunc hFFunc).symm ▸ hu)
  obtain ⟨_, u', _, S', _, heq, hWit, _⟩ := ZFSet.mem_sep.mp hp
  obtain ⟨rfl, hSEq⟩ := ZFSet.pair_inj.mp heq
  exact hSEq ▸ hWit

/-- If `t ∈ T` has infinitely many good immediate successors in `T`, then `t` is good. -/
private theorem laver_good_of_inf_good_succs {T A t : ZFSet.{u}}
    (hT : IsLaverTree M T) (hAM : A ∈ M) (htT : t ∈ T)
    (hInf : ∀ N ∈ ZFSet.omega.{u}, ∃ k ∈ ZFSet.omega.{u}, N ∈ k ∧
      snoc t k ∈ T ∧ LaverGood M T A (snoc t k)) :
    LaverGood M T A t := by
  have hTrans := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have htFin := hT.2.1 htT
  have htM : t ∈ M := hTrans hT.1 htT
  let I := ZFSet.sep (fun u => (∃ k ∈ ZFSet.omega.{u}, u = snoc t k) ∧ LaverGood M T A u) T
  have hIM : I ∈ M := by
    have hDGood := definable1_laverGood hT hAM
    have hDSnoc : Definable1 M (fun u => ∃ k ∈ ZFSet.omega.{u},
        ∃ d ∈ ZFSet.omega.{u}, (∀ a ∈ d, a ∈ dom t) ∧ (∀ a ∈ dom t, a ∈ d) ∧
          (∀ x ∈ u, x = ZFSet.pair d k ∨ x ∈ t) ∧ ZFSet.pair d k ∈ u ∧ t ⊆ u) :=
      ((PureDelta0.bex 1 (pureDelta0_isSnoc 2 3 0 1)).toDefinable1 (M := M)
        [ZFSet.omega.{u}, t] (fun z hz => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl <;> assumption)).of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
    refine TransitiveModel.sep_mem_of_definable ((hDSnoc.and hDGood).of_iff fun ρ _ => ?_) hT.1
    refine and_congr_left fun _ => exists_congr fun k => and_congr_right fun _ => ?_
    exact isSnoc_iff_pureDelta0 htFin
  have hICnt : IsCountableIn M I :=
    isCountableIn_of_subset hIM (finSeqs_mem_of_mem hW)
      (fun u hu => hT.2.1 (ZFSet.mem_sep.mp hu).1) isCountableIn_finSeqs_omega
  obtain ⟨F, hFM, hFFunc, hFWit⟩ :=
    exists_laverGood_selector hT hAM hIM (fun u hu => (ZFSet.mem_sep.mp hu).2.2)
  let Base := ZFSet.sep (fun u => u ⊆ t) T
  have hBaseM : Base ∈ M := by
    have hD1 : Definable1 M (fun u => u ⊆ t) :=
      ((PureDelta0.subset 0 1).toDefinable1 (M := M) [t] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz; exact hz ▸ htM)).of_iff
        fun _ _ => by simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero]
    exact TransitiveModel.sep_mem_of_definable hD1 hT.1
  let S := Base ∪ ZFSet.sUnion (ran F)
  have hSM : S ∈ M :=
    TransitiveModel.union_mem hBaseM (TransitiveModel.sUnion_mem (ran_mem hFM))
  have hMemS : ∀ v, v ∈ S ↔ (v ∈ T ∧ v ⊆ t) ∨ ∃ u ∈ I, v ∈ apply F u := by
    intro v; simp only [S, Base, ZFSet.mem_union, ZFSet.mem_sep, ZFSet.mem_sUnion]
    refine or_congr Iff.rfl ⟨?_, ?_⟩
    · rintro ⟨W, hWran, hvW⟩
      obtain ⟨u, huW⟩ := mem_ran.mp hWran
      have huI : u ∈ I := (ZFSet.pair_mem_prod.mp (hFFunc.1 huW)).1
      have hWEq : W = apply F u := (apply_eq_of_mem (isFunction_of_isFunc hFFunc) huW).symm
      exact ⟨u, huI, hWEq ▸ hvW⟩
    · rintro ⟨u, huI, hvF⟩
      exact ⟨apply F u, mem_ran.mpr ⟨u, pair_apply_mem (isFunction_of_isFunc hFFunc)
        ((dom_eq_of_isFunc hFFunc).symm ▸ huI)⟩, hvF⟩
  have hSSub : S ⊆ laverSubtree T t := by
    intro v hv
    rcases (hMemS v).mp hv with ⟨hvT, hvt⟩ | ⟨u, huI, hvF⟩
    · exact ZFSet.mem_sep.mpr ⟨hvT, Or.inl hvt⟩
    · obtain ⟨_, ⟨k, hkW, rfl⟩, _⟩ := ZFSet.mem_sep.mp huI
      obtain ⟨hvT, hcomp⟩ := ZFSet.mem_sep.mp ((hFWit (snoc t k) huI).2.1 hvF)
      refine ZFSet.mem_sep.mpr ⟨hvT, ?_⟩
      rcases hcomp with hle | hge
      · rcases (subset_snoc_iff (hT.2.1 hvT) htFin hkW).mp hle with rfl | hvt
        · exact Or.inr (subset_snoc t k)
        · exact Or.inl hvt
      · exact Or.inr (fun x hx => hge (subset_snoc t k hx))
  have hStemS : IsLaverStem S t := by
    refine ⟨(hMemS t).mpr (Or.inl ⟨htT, fun _ h => h⟩),
      fun v hv => (ZFSet.mem_sep.mp (hSSub hv)).2, fun v hv htv N hNW => ?_⟩
    by_cases hEq : v = t
    · subst hEq
      obtain ⟨k, hkW, hNk, hsnT, hsnGood⟩ := hInf N hNW
      have huI : snoc v k ∈ I := ZFSet.mem_sep.mpr ⟨hsnT, ⟨k, hkW, rfl⟩, hsnGood⟩
      exact ⟨k, hkW, hNk, (hMemS _).mpr (Or.inr ⟨snoc v k, huI, (hFWit _ huI).2.2.1.1⟩)⟩
    · rcases (hMemS v).mp hv with ⟨_, hvt⟩ | ⟨u, huI, hvF⟩
      · exact (hEq (ZFSet.ext fun x => ⟨fun hx => hvt hx, fun hx => htv hx⟩)).elim
      · obtain ⟨_, ⟨k, hkW, rfl⟩, _⟩ := ZFSet.mem_sep.mp huI
        have hcomp := (hFWit _ huI).2.2.1.2.1 v hvF
        have huv : snoc t k ⊆ v := by
          rcases hcomp with hle | hge
          · rcases (subset_snoc_iff (hT.2.1 (laverSubtree_subset T t (hSSub hv))) htFin hkW).mp hle
              with rfl | hvt
            · exact fun _ h => h
            · exact (hEq (ZFSet.ext fun x => ⟨fun hx => hvt hx, fun hx => htv hx⟩)).elim
          · exact hge
        obtain ⟨k', hk'W, hNk', hsnF⟩ := (hFWit _ huI).2.2.1.2.2 v hvF huv N hNW
        exact ⟨k', hk'W, hNk', (hMemS _).mpr (Or.inr ⟨snoc t k, huI, hsnF⟩)⟩
  have hSTree : IsLaverTree M S := by
    refine ⟨hSM, fun v hv => hT.2.1 (laverSubtree_subset T t (hSSub hv)), fun v hv m hm => ?_,
      t, hStemS⟩
    rcases (hMemS v).mp hv with ⟨hvT, hvt⟩ | ⟨u, huI, hvF⟩
    · exact (hMemS _).mpr (Or.inl ⟨hT.2.2.1 v hvT m hm, fun x hx => hvt (ZFSet.sep_subset hx)⟩)
    · have hFTree := mem_laverP.mp (hFWit u huI).1
      exact (hMemS _).mpr (Or.inr ⟨u, huI, hFTree.2.2.1 v hvF m hm⟩)
  -- Show `{a ∈ A | Compat S a} ⊆ {a ∈ A | ∃ u ∈ I, Compat (F u) a}`!
  have hCompatSub : ZFSet.sep (fun a => (laverPoset M).Compat S a) A ⊆
      ZFSet.sep (fun a => ∃ u ∈ I, (laverPoset M).Compat (apply F u) a) A := by
    intro a ha
    obtain ⟨haA, W, hWP, hWS, hWa⟩ := ZFSet.mem_sep.mp ha
    have hWT := mem_laverP.mp hWP
    have hWSSub : W ⊆ S := (laverPoset_le_iff.mp hWS).2.2
    have hWaSub : W ⊆ a := (laverPoset_le_iff.mp hWa).2.2
    obtain ⟨w, hwSt⟩ := hWT.2.2.2
    have htw : t ⊆ w := hwSt.subset_of_tree_subset hSTree.2.1 hWSSub hStemS
    -- Pick a node `v ∈ W` extending `w` and strictly extending `t`:
    have ⟨v, hvW, hwv, htv, hvne⟩ : ∃ v ∈ W, w ⊆ v ∧ t ⊆ v ∧ v ≠ t := by
      by_cases hEq : w = t
      · subst hEq
        obtain ⟨k, hkW, _, hsnW⟩ := hwSt.2.2 w hwSt.1 (fun _ h => h) ∅ ZFSet.omega_zero
        refine ⟨snoc w k, hsnW, subset_snoc w k, subset_snoc w k, fun heq => ?_⟩
        have hdom := congrArg dom heq
        rw [dom_snoc (hWT.2.1 hwSt.1) hkW] at hdom
        have hmem : dom w ∈ insert (dom w) (dom w) := ZFSet.mem_insert _ _
        rw [hdom] at hmem
        exact ZFSet.mem_irrefl (dom w) hmem
      · exact ⟨w, hwSt.1, fun _ h => h, htw, hEq⟩
    have ⟨hdomt, hsnSubV⟩ := exists_snoc_subset_of_ssubset htFin (hWT.2.1 hvW) htv hvne.symm
    let k₀ := apply v (dom t)
    have hk₀W : k₀ ∈ ZFSet.omega.{u} := finSeqs_apply_mem_omega (hWT.2.1 hvW) hdomt
    -- Show `v ∈ apply F (snoc t k₀)` with `snoc t k₀ ∈ I`!
    have hvNotLe : ¬ v ⊆ t := fun hvt => hvne (ZFSet.ext fun x => ⟨fun h => hvt h, fun h => htv h⟩)
    obtain ⟨u, huI, hvFu⟩ : ∃ u ∈ I, v ∈ apply F u :=
      ((hMemS v).mp (hWSSub hvW)).resolve_left fun h => hvNotLe h.2
    obtain ⟨_, ⟨k₁, hk₁W, rfl⟩, _⟩ := ZFSet.mem_sep.mp huI
    have hk₁Eq : k₁ = k₀ := by
      have hcomp := (hFWit _ huI).2.2.1.2.1 v hvFu
      rcases hcomp with hle | hge
      · rcases (subset_snoc_iff (hWT.2.1 hvW) htFin hk₁W).mp hle with rfl | hvt
        · exact (apply_snoc_dom htFin hk₁W).symm
        · exact (hvNotLe hvt).elim
      · exact (apply_eq_of_mem (finSeqs_isFunction (hWT.2.1 hvW))
          (hge (mem_snoc.mpr (Or.inl rfl)))).symm
    subst hk₁Eq
    -- Now `laverSubtree W v ⊆ apply F (snoc t k₀) ∩ a`!
    have hSubW : IsLaverTree M (laverSubtree W v) :=
      (isLaverTree_laverSubtree hWT hwSt hvW hwv).1
    have hSubF : laverSubtree W v ⊆ apply F (snoc t k₀) := by
      intro x hx
      obtain ⟨hxW, hcomp⟩ := ZFSet.mem_sep.mp hx
      rcases hcomp with hxv | hvx
      · exact (mem_laverP.mp (hFWit _ huI).1).prefix_mem hvFu (hWT.2.1 hxW) hxv
      · have hxNotLe : ¬ x ⊆ t := fun hxt => hvNotLe (fun z hz => hxt (hvx hz))
        obtain ⟨u', hu'I, hxFu'⟩ := ((hMemS x).mp (hWSSub hxW)).resolve_left fun h => hxNotLe h.2
        obtain ⟨_, ⟨k', hk'W, rfl⟩, _⟩ := ZFSet.mem_sep.mp hu'I
        have hk'Eq : k' = k₀ := by
          rcases (hFWit _ hu'I).2.2.1.2.1 x hxFu' with hle | hge
          · rcases (subset_snoc_iff (hWT.2.1 hxW) htFin hk'W).mp hle with rfl | hxt
            · have hp : ZFSet.pair (dom t) k₀ ∈ snoc t k' :=
                hvx (hsnSubV (mem_snoc.mpr (Or.inl rfl)))
              exact (apply_snoc_dom htFin hk'W).symm.trans
                (apply_eq_of_mem (finSeqs_isFunction (snoc_mem_finSeqs htFin hk'W)) hp)
            · exact (hxNotLe hxt).elim
          · have h1 := apply_eq_of_mem (finSeqs_isFunction (hWT.2.1 hxW))
              (hge (mem_snoc.mpr (Or.inl rfl)))
            have h2 := apply_eq_of_mem (finSeqs_isFunction (hWT.2.1 hxW))
              (hvx (hsnSubV (mem_snoc.mpr (Or.inl rfl))))
            exact h1.symm.trans h2
        exact hk'Eq ▸ hxFu'
    exact ZFSet.mem_sep.mpr ⟨haA, snoc t k₀, huI, laverSubtree W v, mem_laverP.mpr hSubW,
      laverPoset_le_iff.mpr ⟨hSubW, mem_laverP.mp (hFWit _ huI).1, hSubF⟩,
      laverPoset_le_iff.mpr ⟨hSubW, (laverPoset_le_iff.mp hWa).2.1,
        fun z hz => hWaSub (laverSubtree_subset W v hz)⟩⟩
  have hUnionCnt := isCountableIn_compat_union hAM hIM hICnt hFM hFFunc
    (fun u hu => (hFWit u hu).2.2.2)
  have hSCntM : ZFSet.sep (fun a => (laverPoset M).Compat S a) A ∈ M := by
    have hP : Definable1 M (fun a => (laverPoset M).Compat S a) :=
      (((laverPoset M).delta0_compat 0 1).spec hSM).toDefinable.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ]
    exact TransitiveModel.sep_mem_of_definable hP hAM
  have hUnionM : ZFSet.sep (fun a => ∃ u ∈ I, (laverPoset M).Compat (apply F u) a) A ∈ M := by
    have hP : Definable1 M (fun a => ∃ u ∈ I, ∃ W ∈ ran F, ZFSet.pair u W ∈ F ∧
        (laverPoset M).Compat W a) :=
      (Delta0Pred.bex_const hTrans hIM (Delta0Pred.bex_const hTrans (ran_mem hFM)
        ((Delta0Pred.pair_mem_const hTrans TransitiveModel.nonempty hFM 1 0).and
          ((laverPoset M).delta0_compat 0 2)))).toDefinable.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ]
    have hP' : Definable1 M (fun a => ∃ u ∈ I, (laverPoset M).Compat (apply F u) a) :=
      hP.of_iff fun _ _ => exists_congr fun u => and_congr_right fun hu =>
        ⟨fun ⟨W, _, huW, hC⟩ => (apply_eq_of_mem (isFunction_of_isFunc hFFunc) huW) ▸ hC,
         fun hC => ⟨apply F u, mem_ran.mpr ⟨u, pair_apply_mem (isFunction_of_isFunc hFFunc)
           ((dom_eq_of_isFunc hFFunc).symm ▸ hu)⟩,
           pair_apply_mem (isFunction_of_isFunc hFFunc) ((dom_eq_of_isFunc hFFunc).symm ▸ hu), hC⟩⟩
    exact TransitiveModel.sep_mem_of_definable hP' hAM
  exact ⟨S, mem_laverP.mpr hSTree, hSSub, hStemS,
    isCountableIn_of_subset hSCntM hUnionM hCompatSub hUnionCnt⟩

/-- For every Laver tree `T` with stem `s` and every antichain `A ∈ M`, there is `S ≤_0 T`
compatible with only countably many elements of `A`. -/
private theorem laver_axiomA_zero {T s A : ZFSet.{u}} (hT : IsLaverTree M T)
    (hs : IsLaverStem T s) (hAM : A ∈ M) (hAnti : (laverPoset M).IsAntichain A) :
    LaverGood M T A s := by
  by_contra hNotGood
  have hTrans := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hsM : s ∈ M := hTrans hT.1 hs.1
  let Bad := ZFSet.sep (fun u => ¬ LaverGood M T A u) T
  have hBadM : Bad ∈ M :=
    TransitiveModel.sep_mem_of_definable
      ((definable1_laverGood hT hAM).not.of_iff fun _ _ => Iff.rfl) hT.1
  -- Build `Tbad = { u ∈ T | u ⊆ s ∨ (s ⊆ u ∧ u ∈ Bad ∧ ∀ m ∈ dom u, dom s ⊆ m → u|m ∈ Bad) }`.
  let Tbad := ZFSet.sep (fun u => u ⊆ s ∨
      (s ⊆ u ∧ u ∈ Bad ∧ ∀ m ∈ dom u, dom s ⊆ m → restrict u m ∈ Bad)) T
  have hTbadM : Tbad ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ρ 0 ⊆ ρ 1 ∨ (ρ 1 ⊆ ρ 0 ∧ ρ 0 ∈ ρ 2 ∧
          ∀ m ∈ dom (ρ 0), (∀ a ∈ dom (ρ 1), a ∈ m) → ∃ r ∈ ρ 2, r = restrict (ρ 0) m)) :=
      (PureDelta0.subset 0 1).or
        ((PureDelta0.subset 1 0).and ((PureDelta0.mem 0 2).and
          (PureDelta0.ball_dom 0 ((PureDelta0.ball_dom 2 (PureDelta0.mem 0 1)).imp
            (PureDelta0.bex 3 (pureDelta0_isRestrict 0 2 1))))))
    have hD1 := hRaw.toDefinable1 (M := M) [s, Bad] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl <;> assumption)
    refine TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => ?_) hT.1
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
    refine or_congr Iff.rfl (and_congr_right fun _ => and_congr_right fun _ =>
      forall_congr' fun m => imp_congr_right fun _ => imp_congr_right fun _ => ?_)
    exact ⟨fun ⟨r, hr, hEq⟩ => hEq ▸ hr, fun hr => ⟨restrict (ρ 0) m, hr, rfl⟩⟩
  have hStemBad : IsLaverStem Tbad s := by
    refine ⟨ZFSet.mem_sep.mpr ⟨hs.1, Or.inl (fun _ h => h)⟩,
      fun u hu => hs.2.1 u (ZFSet.mem_sep.mp hu).1, fun u hu hsu N hNW => ?_⟩
    obtain ⟨huT, hcase⟩ := ZFSet.mem_sep.mp hu
    have huBad : u ∈ Bad := by
      rcases hcase with hus | ⟨_, huB, _⟩
      · have heq : u = s := ZFSet.ext fun x => ⟨fun h => hus h, fun h => hsu h⟩
        exact heq ▸ ZFSet.mem_sep.mpr ⟨hs.1, hNotGood⟩
      · exact huB
    have huNotGood : ¬ LaverGood M T A u := (ZFSet.mem_sep.mp huBad).2
    have hNotInf : ¬ ∀ M_bd ∈ ZFSet.omega.{u}, ∃ k ∈ ZFSet.omega.{u}, M_bd ∈ k ∧
        snoc u k ∈ T ∧ LaverGood M T A (snoc u k) :=
      fun hInf => huNotGood (laver_good_of_inf_good_succs hT hAM huT hInf)
    push Not at hNotInf
    obtain ⟨M₀, hM₀W, hAllBad⟩ := hNotInf
    -- Pick `k > max N M₀` with `snoc u k ∈ T`.
    let B := N ∪ M₀
    have hBW : B ∈ ZFSet.omega.{u} :=
      union_mem_of_isOrdinal isOrdinal_omega hNW hM₀W
    obtain ⟨k, hkW, hBk, hsnT⟩ := hs.2.2 u huT hsu B hBW
    obtain ⟨hNk, hM₀k⟩ := mem_of_union_mem_omega hNW hM₀W hkW hBk
    have hsnNotGood : ¬ LaverGood M T A (snoc u k) := hAllBad k hkW hM₀k hsnT
    refine ⟨k, hkW, hNk, ZFSet.mem_sep.mpr ⟨hsnT, Or.inr ⟨fun z hz => subset_snoc u k (hsu hz),
      ZFSet.mem_sep.mpr ⟨hsnT, hsnNotGood⟩, fun m hm hsm => ?_⟩⟩⟩
    rw [dom_snoc (hT.2.1 huT) hkW] at hm
    rcases ZFSet.mem_insert_iff.mp hm with rfl | hmu
    · rwa [restrict_snoc_dom (hT.2.1 huT) hkW]
    · have hResEq : restrict (snoc u k) m = restrict u m := by
        ext pr; rw [mem_restrict, mem_restrict]
        constructor
        · rintro ⟨hprs, a, ham, b, rfl⟩
          rcases mem_snoc.mp hprs with heq | hpru
          · have haEq : a = dom u := (ZFSet.pair_inj.mp heq).1
            exact (ZFSet.mem_irrefl (dom u)
              ((isOrdinal_omega.mem (finSeqs_dom_mem_omega (hT.2.1 huT))).isTransitive _ hmu
                (haEq ▸ ham))).elim
          · exact ⟨hpru, a, ham, b, rfl⟩
        · rintro ⟨hpru, a, ham, b, rfl⟩; exact ⟨subset_snoc u k hpru, a, ham, b, rfl⟩
      rw [hResEq]
      rcases hcase with hus | ⟨_, _, hPrev⟩
      · have hdu : dom u ⊆ dom s := finSeqs_subset_dom_of_subset hus
        exact (ZFSet.mem_irrefl m (hsm (hdu hmu))).elim
      · exact hPrev m hmu hsm
  have hTbadTree : IsLaverTree M Tbad := by
    refine ⟨hTbadM, fun u hu => hT.2.1 (ZFSet.mem_sep.mp hu).1, fun u hu m hm => ?_, s, hStemBad⟩
    obtain ⟨huT, hcase⟩ := ZFSet.mem_sep.mp hu
    have hResT : restrict u m ∈ T := hT.2.2.1 u huT m hm
    refine ZFSet.mem_sep.mpr ⟨hResT, ?_⟩
    rcases hcase with hus | ⟨hsu, _, hPrev⟩
    · exact Or.inl fun z hz => hus (ZFSet.sep_subset hz)
    · have hOs := isOrdinal_omega.mem (finSeqs_dom_mem_omega (hT.2.1 hs.1))
      have hOm := isOrdinal_omega.mem (isOrdinal_omega.isTransitive _
        (finSeqs_dom_mem_omega (hT.2.1 huT)) hm)
      rcases hOs.subset_total hOm with hsm | hms
      · refine Or.inr ⟨fun pr hpr => ?_, hPrev m hm hsm, fun j hj hsj => ?_⟩
        · obtain ⟨a, b, rfl⟩ := (finSeqs_isFunction (hT.2.1 hs.1)).1 pr hpr
          exact pair_mem_restrict.mpr ⟨hsu hpr, hsm (mem_dom.mpr ⟨b, hpr⟩)⟩
        · have hjInM : j ∈ m := (ZFSet.mem_inter.mp (dom_restrict ▸ hj)).2
          have hjInU : j ∈ dom u := (ZFSet.mem_inter.mp (dom_restrict ▸ hj)).1
          have hRR : restrict (restrict u m) j = restrict u j := by
            ext pr; rw [mem_restrict, mem_restrict, mem_restrict]
            constructor
            · rintro ⟨⟨hpru, _⟩, a, haj, b, rfl⟩; exact ⟨hpru, a, haj, b, rfl⟩
            · rintro ⟨hpru, a, haj, b, rfl⟩
              exact ⟨⟨hpru, a, hOm.isTransitive _ hjInM haj, b, rfl⟩, a, haj, b, rfl⟩
          rw [hRR]; exact hPrev j hjInU hsj
      · exact Or.inl fun pr hpr => by
          obtain ⟨hpru, a, ham, b, rfl⟩ := mem_restrict.mp hpr
          have haS : a ∈ dom s := hms ham
          obtain ⟨b', hab'⟩ := mem_dom.mp haS
          have hbb : b = b' := (finSeqs_isFunction (hT.2.1 huT)).2 a b b' hpru (hsu hab')
          rwa [hbb]
  -- Now consider `{a ∈ A | Compat Tbad a}`:
  by_cases hEx : ∃ a ∈ A, (laverPoset M).Compat Tbad a
  · obtain ⟨a, haA, W, hWP, hWTbad, hWa⟩ := hEx
    have hWT := mem_laverP.mp hWP
    have hWSubBad : W ⊆ Tbad := (laverPoset_le_iff.mp hWTbad).2.2
    obtain ⟨t, htSt⟩ := hWT.2.2.2
    have hst : s ⊆ t := htSt.subset_of_tree_subset hTbadTree.2.1 hWSubBad hStemBad
    have htNotGood : ¬ LaverGood M T A t := by
      obtain ⟨_, hcase⟩ := ZFSet.mem_sep.mp (hWSubBad htSt.1)
      rcases hcase with hts | ⟨_, htBad, _⟩
      · have heq : t = s := ZFSet.ext fun x => ⟨fun h => hts h, fun h => hst h⟩
        exact heq ▸ hNotGood
      · exact (ZFSet.mem_sep.mp htBad).2
    -- Yet `W` witnesses `LaverGood M T A t`!
    have hWSubTree : W ⊆ laverSubtree T t := fun u hu =>
      ZFSet.mem_sep.mpr ⟨(ZFSet.mem_sep.mp (hWSubBad hu)).1, htSt.2.1 u hu⟩
    have hOnlyA : ZFSet.sep (fun a' => (laverPoset M).Compat W a') A ⊆ ({a} : ZFSet.{u}) := by
      intro a' ha'
      obtain ⟨ha'A, W', hW'P, hW'W, hW'a'⟩ := ZFSet.mem_sep.mp ha'
      rw [ZFSet.mem_singleton]
      by_contra hne
      exact hAnti.2 a' ha'A a haA hne ⟨W', hW'P, hW'a', hW'W.trans hWa⟩
    have hSepM : ZFSet.sep (fun a' => (laverPoset M).Compat W a') A ∈ M := by
      have hP : Definable1 M (fun a' => (laverPoset M).Compat W a') :=
        (((laverPoset M).delta0_compat 0 1).spec hWT.1).toDefinable.of_iff fun _ _ => by
          simp only [envCons_zero, envCons_succ]
      exact TransitiveModel.sep_mem_of_definable hP hAM
    have hWCnt : IsCountableIn M (ZFSet.sep (fun a' => (laverPoset M).Compat W a') A) :=
      isCountableIn_of_subset hSepM (TransitiveModel.singleton_mem (hTrans hAM haA))
        hOnlyA (isCountableIn_singleton (hTrans hAM haA))
    exact htNotGood ⟨W, hWP, hWSubTree, htSt, hWCnt⟩
  · -- Empty compatible set -> `Tbad` witnesses `LaverGood M T A s`!
    have hEmpty : ZFSet.sep (fun a => (laverPoset M).Compat Tbad a) A = ∅ := by
      ext a; simp only [ZFSet.mem_sep, ZFSet.notMem_empty, iff_false, not_and]
      intro haA hComp; exact hEx ⟨a, haA, hComp⟩
    have hTbadSub : Tbad ⊆ laverSubtree T s := fun u hu =>
      ZFSet.mem_sep.mpr ⟨(ZFSet.mem_sep.mp hu).1, hs.2.1 u (ZFSet.mem_sep.mp hu).1⟩
    exact hNotGood ⟨Tbad, mem_laverP.mpr hTbadTree, hTbadSub, hStemBad,
      hEmpty ▸ isCountableIn_empty⟩

omit [TransitiveModel M] in
/-- Unique frontier ancestor of any node `v ∈ T \ KeepNodes T s n` extending `s`. -/
private theorem laver_unique_frontier_ancestor {T s n v : ZFSet.{u}}
    (hT : IsLaverTree M T) (hs : IsLaverStem T s) (hnW : n ∈ ZFSet.omega.{u})
    (hsK : s ∈ KeepNodes T s n) (hvT : v ∈ T) (hsv : s ⊆ v) (hvNotK : v ∉ KeepNodes T s n) :
    let K := KeepNodes T s n
    let Fr := ZFSet.sep (fun u => u ∉ K ∧
      ∃ m ∈ dom u, dom u = insert m m ∧ restrict u m ∈ K) T
    ∃ u ∈ Fr, u ⊆ v ∧ ∀ u' ∈ Fr, u' ⊆ v → u' = u := by
  intro K Fr
  have hvFin := hT.2.1 hvT
  have hsFin := hT.2.1 hs.1
  obtain ⟨ds, hds⟩ := mem_omega_iff.mp (finSeqs_dom_mem_omega hsFin)
  obtain ⟨dv, hdv⟩ := mem_omega_iff.mp (finSeqs_dom_mem_omega hvFin)
  have hdsLeDv : ds ≤ dv :=
    zfNat_subset_iff.mp (hds ▸ hdv ▸ finSeqs_subset_dom_of_subset hsv)
  let P : Set ℕ := { d | ds ≤ d ∧ d ≤ dv ∧ restrict v (zfNat.{u} d) ∉ K }
  have hPNon : P.Nonempty := ⟨dv, hdsLeDv, Nat.le_refl dv, by
    rwa [← hdv, finSeqs_restrict_self hvFin]⟩
  let d₀ := WellFounded.min (wellFounded_lt (α := ℕ)) P hPNon
  obtain ⟨hdsLe, hd₀Le, hd₀NotK⟩ := WellFounded.min_mem (wellFounded_lt (α := ℕ)) P hPNon
  have hd₀Min : ∀ d < d₀, ¬ (ds ≤ d ∧ d ≤ dv ∧ restrict v (zfNat.{u} d) ∉ K) :=
    fun d hd hP => WellFounded.not_lt_min (wellFounded_lt (α := ℕ)) P hP hd
  have hdsLt : ds < d₀ := by
    rcases Nat.eq_or_lt_of_le hdsLe with hEq | hlt
    · exfalso; apply hd₀NotK
      rw [← hEq, ← hds, finSeqs_restrict_subset hsFin hvFin hsv]; exact hsK
    · exact hlt
  obtain ⟨m, hm⟩ : ∃ m, d₀ = m + 1 := Nat.exists_eq_succ_of_ne_zero (Nat.ne_zero_of_lt hdsLt)
  change d₀ ≤ dv at hd₀Le
  change restrict v (zfNat.{u} d₀) ∉ K at hd₀NotK
  rw [hm] at hdsLt hd₀Le hd₀NotK hd₀Min
  have hdsLeM : ds ≤ m := Nat.le_of_lt_succ hdsLt
  have hmLeDv : m ≤ dv := Nat.le_of_lt (Nat.lt_of_succ_le hd₀Le)
  have hmInK : restrict v (zfNat.{u} m) ∈ K := by
    by_contra hnot
    exact hd₀Min m (Nat.lt_succ_self m) ⟨hdsLeM, hmLeDv, hnot⟩
  let u := restrict v (zfNat.{u} (m + 1))
  have huSubDom : zfNat.{u} (m + 1) ⊆ dom v := hdv.symm ▸ zfNat_subset_iff.mpr hd₀Le
  have huFin : u ∈ finSeqs ZFSet.omega.{u} :=
    restrict_mem_finSeqs hvFin huSubDom (zfNat_mem_omega (m + 1))
  have huT : u ∈ T := hT.prefix_mem hvT huFin ZFSet.sep_subset
  have hdomu : dom u = insert (zfNat.{u} m) (zfNat.{u} m) := dom_restrict_of_subset huSubDom
  have hResU : restrict u (zfNat.{u} m) = restrict v (zfNat.{u} m) := by
    ext pr; rw [mem_restrict, mem_restrict, mem_restrict]
    constructor
    · rintro ⟨⟨hpv, _⟩, a, ham, b, rfl⟩; exact ⟨hpv, a, ham, b, rfl⟩
    · rintro ⟨hpv, a, ham, b, rfl⟩
      exact ⟨⟨hpv, a, ZFSet.mem_insert_of_mem _ ham, b, rfl⟩, a, ham, b, rfl⟩
  have huFr : u ∈ Fr := ZFSet.mem_sep.mpr ⟨huT, hd₀NotK, zfNat m,
    hdomu.symm ▸ ZFSet.mem_insert _ _, hdomu, hResU ▸ hmInK⟩
  refine ⟨u, huFr, ZFSet.sep_subset, fun u' hu'Fr hu'v => ?_⟩
  obtain ⟨hu'T, hu'NotK, m', hm', hdomu', hres'K⟩ := ZFSet.mem_sep.mp hu'Fr
  have hsu' : s ⊆ u' := fun z hz => ZFSet.sep_subset ((ZFSet.mem_sep.mp hres'K).2.1 hz)
  have hsu : s ⊆ u := fun z hz => ZFSet.sep_subset (hResU ▸ (ZFSet.mem_sep.mp hmInK).2.1 hz)
  rcases finSeqs_prefix_linear (hT.2.1 hu'T) huFin hvFin hu'v ZFSet.sep_subset with hle | hge
  · by_cases hEq : u' = u
    · exact hEq
    · have ⟨hdomu', _⟩ := exists_snoc_subset_of_ssubset (hT.2.1 hu'T) huFin hle hEq
      have hdu'Sub : dom u' ⊆ zfNat.{u} m := by
        rw [hdomu] at hdomu'
        rcases ZFSet.mem_insert_iff.mp hdomu' with hEq' | hlt
        · exact hEq' ▸ fun _ h => h
        · exact fun z hz => (isOrdinal_omega.mem (zfNat_mem_omega m)).isTransitive _ hlt hz
      have hu'm : u' ⊆ restrict v (zfNat.{u} m) := fun pr hpr => by
        obtain ⟨a, b, rfl⟩ := (finSeqs_isFunction (hT.2.1 hu'T)).1 pr hpr
        exact pair_mem_restrict.mpr ⟨hu'v hpr, hdu'Sub (mem_dom.mpr ⟨b, hpr⟩)⟩
      exact (hu'NotK (KeepNodes.prefix_mem hT hnW hmInK (hT.2.1 hu'T) hsu' hu'm)).elim
  · by_cases hEq : u = u'
    · exact hEq.symm
    · have ⟨hdomu, _⟩ := exists_snoc_subset_of_ssubset huFin (hT.2.1 hu'T) hge hEq
      have hduSub : dom u ⊆ m' := by
        rw [hdomu'] at hdomu
        rcases ZFSet.mem_insert_iff.mp hdomu with hEq' | hlt
        · exact hEq' ▸ fun _ h => h
        · exact fun z hz => (isOrdinal_omega.mem (isOrdinal_omega.isTransitive _
            (finSeqs_dom_mem_omega (hT.2.1 hu'T)) hm')).isTransitive _ hlt hz
      have hum' : u ⊆ restrict u' m' := fun pr hpr => by
        obtain ⟨a, b, rfl⟩ := (finSeqs_isFunction huFin).1 pr hpr
        exact pair_mem_restrict.mpr ⟨hge hpr, hduSub (mem_dom.mpr ⟨b, hpr⟩)⟩
      exact (hd₀NotK (KeepNodes.prefix_mem hT hnW hres'K huFin hsu hum')).elim

omit [TransitiveModel M] in
private theorem laver_extend_past_length {W w : ZFSet.{u}} (hW : IsLaverTree M W)
    (hw : IsLaverStem W w) :
    ∀ d : ℕ, ∃ v ∈ W, w ⊆ v ∧ zfNat.{u} d ⊆ dom v := by
  intro d; induction d with
  | zero => exact ⟨w, hw.1, fun _ h => h, fun _ h => (ZFSet.notMem_empty _ h).elim⟩
  | succ m ih =>
    obtain ⟨v, hvW, hwv, hmv⟩ := ih
    by_cases hmIn : zfNat.{u} m ∈ dom v
    · exact ⟨v, hvW, hwv, fun z hz => by
        rcases ZFSet.mem_insert_iff.mp hz with rfl | hzm
        · exact hmIn
        · exact hmv hzm⟩
    · obtain ⟨k, hkW, _, hsnW⟩ := hw.2.2 v hvW hwv ∅ ZFSet.omega_zero
      have hdvEq : dom v = zfNat.{u} m := by
        have hOv := isOrdinal_omega.mem (finSeqs_dom_mem_omega (hW.2.1 hvW))
        have hOm := isOrdinal_omega.mem (zfNat_mem_omega m)
        rcases hOv.mem_trichotomous hOm with h1 | h2 | h3
        · exact (ZFSet.mem_irrefl _ (hmv h1)).elim
        · exact h2
        · exact (hmIn h3).elim
      refine ⟨snoc v k, hsnW, fun z hz => subset_snoc v k (hwv hz), ?_⟩
      rw [dom_snoc (hW.2.1 hvW) hkW, hdvEq]; exact fun _ h => h

omit [TransitiveModel M] in
private theorem laver_proper_prefix_of_frontier_in_K {T s n u v : ZFSet.{u}}
    (hT : IsLaverTree M T) (hnW : n ∈ ZFSet.omega.{u})
    (huFr : u ∈ ZFSet.sep (fun x => x ∉ KeepNodes T s n ∧
      ∃ m ∈ dom x, dom x = insert m m ∧ restrict x m ∈ KeepNodes T s n) T)
    (hvFin : v ∈ finSeqs ZFSet.omega.{u}) (hsv : s ⊆ v) (hvu : v ⊆ u) (hne : v ≠ u) :
    v ∈ KeepNodes T s n := by
  obtain ⟨huT, _, m, hm, hdomu, hresK⟩ := ZFSet.mem_sep.mp huFr
  have ⟨hdomv, _⟩ := exists_snoc_subset_of_ssubset hvFin (hT.2.1 huT) hvu hne
  have hdvSub : dom v ⊆ m := by
    rw [hdomu] at hdomv
    rcases ZFSet.mem_insert_iff.mp hdomv with hEq' | hlt
    · exact hEq' ▸ fun _ h => h
    · exact fun z hz => (isOrdinal_omega.mem (isOrdinal_omega.isTransitive _
        (finSeqs_dom_mem_omega (hT.2.1 huT)) hm)).isTransitive _ hlt hz
  have hvm : v ⊆ restrict u m := fun pr hpr => by
    obtain ⟨a, b, rfl⟩ := (finSeqs_isFunction hvFin).1 pr hpr
    exact pair_mem_restrict.mpr ⟨hvu hpr, hdvSub (mem_dom.mpr ⟨b, hpr⟩)⟩
  exact KeepNodes.prefix_mem hT hnW hresK hvFin hsv hvm

private theorem laver_frontier_mem {T s n : ZFSet.{u}} (hT : IsLaverTree M T)
    (hsM : s ∈ M) (hnM : n ∈ M) :
    let K := KeepNodes T s n
    ZFSet.sep (fun u => u ∉ K ∧
      ∃ m ∈ dom u, dom u = insert m m ∧ restrict u m ∈ K) T ∈ M := by
  intro K
  have hKM : K ∈ M := KeepNodes.mem_M hT hsM hnM
  have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ρ 0 ∉ ρ 1 ∧ ∃ m ∈ dom (ρ 0),
        (∀ a ∈ dom (ρ 0), a = m ∨ a ∈ m) ∧ m ∈ dom (ρ 0) ∧ (∀ a ∈ m, a ∈ dom (ρ 0)) ∧
        ∃ r ∈ ρ 1, r = restrict (ρ 0) m) :=
    (PureDelta0.mem 0 1).not.and (PureDelta0.bex_dom 0
      ((PureDelta0.ball_dom 1 ((PureDelta0.eq 0 1).or (PureDelta0.mem 0 1))).and
        ((PureDelta0.mem_dom 0 1).and
          ((PureDelta0.ball 0 (PureDelta0.mem_dom 0 2)).and
            (PureDelta0.bex 2 (pureDelta0_isRestrict 0 2 1))))))
  have hD1 := hRaw.toDefinable1 (M := M) [K] (fun z hz => by
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hz; exact hz ▸ hKM)
  refine TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => ?_) hT.1
  simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero]
  refine and_congr_right fun _ => exists_congr fun m => and_congr_right fun hm => ?_
  constructor
  · rintro ⟨h1, h2, h3, r, hrK, hEq⟩
    exact ⟨ZFSet.ext fun a => by
      rw [ZFSet.mem_insert_iff]
      exact ⟨h1 a, fun h => h.elim (fun ha => ha ▸ h2) (h3 a)⟩, hEq ▸ hrK⟩
  · rintro ⟨hdom, hrK⟩
    refine ⟨fun a ha => ZFSet.mem_insert_iff.mp (hdom ▸ ha), hm,
      fun a ha => hdom.symm ▸ ZFSet.mem_insert_of_mem _ ha, restrict (ρ 0) m, hrK, rfl⟩

private theorem laver_compat_subset_frontier {T s n A Fr F T' : ZFSet.{u}}
    (hT : IsLaverTree M T) (hs : IsLaverStem T s) (hnW : n ∈ ZFSet.omega.{u})
    (hsK : s ∈ KeepNodes T s n)
    (hFrEq : Fr = ZFSet.sep (fun u => u ∉ KeepNodes T s n ∧
      ∃ m ∈ dom u, dom u = insert m m ∧ restrict u m ∈ KeepNodes T s n) T)
    (hFWit : ∀ u ∈ Fr, LaverGoodWit M T A u (apply F u))
    (hT'Tree : IsLaverTree M T') (hStemT' : IsLaverStem T' s) (hT'Sub : T' ⊆ T)
    (hMemT' : ∀ v, v ∈ T' ↔ (v ∈ T ∧ v ⊆ s) ∨ v ∈ KeepNodes T s n ∨
      ∃ u ∈ Fr, v ∈ apply F u) :
    ZFSet.sep (fun a => (laverPoset M).Compat T' a) A ⊆
      ZFSet.sep (fun a => ∃ u ∈ Fr, (laverPoset M).Compat (apply F u) a) A := by
  let K := KeepNodes T s n
  intro a ha
  obtain ⟨haA, W, hWP, hWT', hWa⟩ := ZFSet.mem_sep.mp ha
  have hWT := mem_laverP.mp hWP
  have hWT'Sub : W ⊆ T' := (laverPoset_le_iff.mp hWT').2.2
  have hWaSub : W ⊆ a := (laverPoset_le_iff.mp hWa).2.2
  obtain ⟨w, hwSt⟩ := hWT.2.2.2
  have hsw : s ⊆ w := hwSt.subset_of_tree_subset hT'Tree.2.1 hWT'Sub hStemT'
  obtain ⟨N, rfl⟩ := mem_omega_iff.mp hnW
  obtain ⟨v, hvW, hwv, hvLong⟩ := laver_extend_past_length hWT hwSt (N + 1)
  have hvNotK : v ∉ K := fun hvK =>
    ZFSet.mem_irrefl (dom v) (hvLong (ZFSet.mem_sep.mp hvK).2.2.1)
  have hsv : s ⊆ v := fun z hz => hwv (hsw hz)
  obtain ⟨u, huFr, huv, huUniq⟩ :=
    laver_unique_frontier_ancestor hT hs (zfNat_mem_omega N) hsK
      (hT'Sub (hWT'Sub hvW)) hsv hvNotK
  rw [← hFrEq] at huFr huUniq
  have hvNotS : ¬ v ⊆ s := fun hvs =>
    hvNotK (ZFSet.ext (fun z => ⟨fun h => hvs h, fun h => hsv h⟩) ▸ hsK)
  have hvInFu : v ∈ apply F u := by
    obtain ⟨u', hu'Fr, hvFu'⟩ := ((hMemT' v).mp (hWT'Sub hvW)).resolve_left
      (fun h => hvNotS h.2) |>.resolve_left hvNotK
    have hu'v : u' ⊆ v := by
      rcases (hFWit u' hu'Fr).2.2.1.2.1 v hvFu' with hvu' | hu'v
      · by_cases hEq : v = u'
        · exact hEq ▸ fun _ h => h
        · exact (hvNotK (laver_proper_prefix_of_frontier_in_K hT (zfNat_mem_omega N)
            (hFrEq ▸ hu'Fr) (hWT.2.1 hvW) hsv hvu' hEq)).elim
      · exact hu'v
    exact (huUniq u' hu'Fr hu'v) ▸ hvFu'
  have hSubW := (isLaverTree_laverSubtree hWT hwSt hvW hwv).1
  have hSubFu : laverSubtree W v ⊆ apply F u := by
    intro x hx
    obtain ⟨hxW, hcomp⟩ := ZFSet.mem_sep.mp hx
    rcases hcomp with hxv | hvx
    · exact (mem_laverP.mp (hFWit u huFr).1).prefix_mem hvInFu (hWT.2.1 hxW) hxv
    · have hxNotK : x ∉ K := fun hxK =>
        hvNotK (KeepNodes.prefix_mem hT (zfNat_mem_omega N) hxK (hWT.2.1 hvW) hsv hvx)
      have hxNotS : ¬ x ⊆ s := fun hxs => hvNotS (fun z hz => hxs (hvx hz))
      obtain ⟨u', hu'Fr, hxFu'⟩ := ((hMemT' x).mp (hWT'Sub hxW)).resolve_left
        (fun h => hxNotS h.2) |>.resolve_left hxNotK
      have hu'x : u' ⊆ x := by
        rcases (hFWit u' hu'Fr).2.2.1.2.1 x hxFu' with hxu' | hu'x
        · by_cases hEq : x = u'
          · exact hEq ▸ fun _ h => h
          · exact (hxNotK (laver_proper_prefix_of_frontier_in_K hT (zfNat_mem_omega N)
              (hFrEq ▸ hu'Fr) (hWT.2.1 hxW) (fun z hz => hvx (hsv hz)) hxu' hEq)).elim
        · exact hu'x
      have hu'Eq : u' = u := by
        rcases finSeqs_prefix_linear (hT.2.1 (ZFSet.mem_sep.mp (hFrEq ▸ hu'Fr)).1)
            (hT.2.1 (ZFSet.mem_sep.mp (hFrEq ▸ huFr)).1) (hWT.2.1 hxW) hu'x
            (fun z hz => hvx (huv hz)) with hle | hge
        · exact huUniq u' hu'Fr (fun z hz => huv (hle hz))
        · by_cases hEq : u = u'
          · exact hEq.symm
          · obtain ⟨_, _, _, _, _, hresK⟩ := ZFSet.mem_sep.mp (hFrEq ▸ huFr)
            have hsu : s ⊆ u := fun z hz => ZFSet.sep_subset ((ZFSet.mem_sep.mp hresK).2.1 hz)
            exact ((ZFSet.mem_sep.mp (hFrEq ▸ huFr)).2.1
              (laver_proper_prefix_of_frontier_in_K hT (zfNat_mem_omega N) (hFrEq ▸ hu'Fr)
                (hT.2.1 (ZFSet.mem_sep.mp (hFrEq ▸ huFr)).1) hsu hge hEq)).elim
      exact hu'Eq ▸ hxFu'
  exact ZFSet.mem_sep.mpr ⟨haA, u, huFr, laverSubtree W v, mem_laverP.mpr hSubW,
    laverPoset_le_iff.mpr ⟨hSubW, mem_laverP.mp (hFWit u huFr).1, hSubFu⟩,
    laverPoset_le_iff.mpr ⟨hSubW, (laverPoset_le_iff.mp hWa).2.1,
      fun z hz => hWaSub (laverSubtree_subset W v hz)⟩⟩

/-- For any `T ∈ laverP M`, `n ∈ ω`, and antichain `A ∈ M`, there is `T' ≤_n T` compatible with
only countably many `a ∈ A`. -/
theorem laver_axiomA_compat {T n A : ZFSet.{u}} (hT : IsLaverTree M T)
    (hnW : n ∈ ZFSet.omega.{u}) (hAM : A ∈ M) (hAnti : (laverPoset M).IsAntichain A) :
    ∃ T' ∈ laverP M, LaverLeAt M n T' T ∧
      IsCountableIn M (ZFSet.sep (fun a => (laverPoset M).Compat T' a) A) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  obtain ⟨s, hs⟩ := hT.2.2.2
  have hsM : s ∈ M := hTrans hT.1 hs.1
  have hnM : n ∈ M := hTrans hW hnW
  by_cases hdomLt : dom s ∈ insert n n
  · let K := KeepNodes T s n
    have hKM : K ∈ M := KeepNodes.mem_M hT hsM hnM
    have hsK : s ∈ K := ZFSet.mem_sep.mpr ⟨hs.1, fun _ h => h, hdomLt,
      fun m hm hsm => (ZFSet.mem_irrefl m (hsm hm)).elim⟩
    let Fr := ZFSet.sep (fun u => u ∉ K ∧
        ∃ m ∈ dom u, dom u = insert m m ∧ restrict u m ∈ K) T
    have hFrM : Fr ∈ M := laver_frontier_mem hT hsM hnM
    have hFrCnt : IsCountableIn M Fr :=
      isCountableIn_of_subset hFrM (finSeqs_mem_of_mem hW)
        (fun u hu => hT.2.1 (ZFSet.mem_sep.mp hu).1) isCountableIn_finSeqs_omega
    have hFrGood : ∀ u ∈ Fr, LaverGood M T A u := by
      intro u hu
      obtain ⟨huT, _, m, hm, _, hresK⟩ := ZFSet.mem_sep.mp hu
      have hsu : s ⊆ u := fun z hz => ZFSet.sep_subset ((ZFSet.mem_sep.mp hresK).2.1 hz)
      have ⟨hSubT, hSubSt⟩ := isLaverTree_laverSubtree hT hs huT hsu
      obtain ⟨S, hSP, hSSub, hSSt, hSCnt⟩ := laver_axiomA_zero hSubT hSubSt hAM hAnti
      have hSubSub : laverSubtree (laverSubtree T u) u ⊆ laverSubtree T u := fun z hz =>
        ZFSet.mem_sep.mpr ⟨(ZFSet.mem_sep.mp (ZFSet.mem_sep.mp hz).1).1, (ZFSet.mem_sep.mp hz).2⟩
      exact ⟨S, hSP, fun z hz => hSubSub (hSSub hz), hSSt, hSCnt⟩
    obtain ⟨F, hFM, hFFunc, hFWit⟩ := exists_laverGood_selector hT hAM hFrM hFrGood
    let Base := ZFSet.sep (fun v => v ⊆ s) T
    have hBaseM : Base ∈ M := by
      have hD1 : Definable1 M (fun v => v ⊆ s) :=
        ((PureDelta0.subset 0 1).toDefinable1 (M := M) [s] (fun z hz => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz; exact hz ▸ hsM)).of_iff
          fun _ _ => by simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero]
      exact TransitiveModel.sep_mem_of_definable hD1 hT.1
    let T' := (Base ∪ K) ∪ ZFSet.sUnion (ran F)
    have hT'M : T' ∈ M :=
      TransitiveModel.union_mem (TransitiveModel.union_mem hBaseM hKM)
        (TransitiveModel.sUnion_mem (ran_mem hFM))
    have hMemT' : ∀ v, v ∈ T' ↔ (v ∈ T ∧ v ⊆ s) ∨ v ∈ K ∨ ∃ u ∈ Fr, v ∈ apply F u := by
      intro v
      simp only [T', Base, ZFSet.mem_union, ZFSet.mem_sep, ZFSet.mem_sUnion, or_assoc]
      refine or_congr Iff.rfl (or_congr Iff.rfl ⟨?_, ?_⟩)
      · rintro ⟨W, hWran, hvW⟩
        obtain ⟨u, huW⟩ := mem_ran.mp hWran
        have huFr : u ∈ Fr := (ZFSet.pair_mem_prod.mp (hFFunc.1 huW)).1
        have hWEq : W = apply F u := (apply_eq_of_mem (isFunction_of_isFunc hFFunc) huW).symm
        exact ⟨u, huFr, hWEq ▸ hvW⟩
      · rintro ⟨u, huFr, hvF⟩
        exact ⟨apply F u, mem_ran.mpr ⟨u, pair_apply_mem (isFunction_of_isFunc hFFunc)
          ((dom_eq_of_isFunc hFFunc).symm ▸ huFr)⟩, hvF⟩
    have hT'Sub : T' ⊆ T := by
      intro v hv
      rcases (hMemT' v).mp hv with ⟨hvT, _⟩ | hvK | ⟨u, huFr, hvF⟩
      · exact hvT
      · exact KeepNodes.subset T s n hvK
      · exact laverSubtree_subset T u ((hFWit u huFr).2.1 hvF)
    have hStemT' : IsLaverStem T' s := by
      refine ⟨(hMemT' s).mpr (Or.inr (Or.inl hsK)),
        fun v hv => hs.2.1 v (hT'Sub hv), fun v hv hsv N hNW => ?_⟩
      by_cases hvK : v ∈ K
      · obtain ⟨B, hBW, hBBd⟩ := FirstK.bounded hs (hT'Sub hv) hsv hnW
        let M_bd := N ∪ B
        have hM_bdW : M_bd ∈ ZFSet.omega.{u} := union_mem_of_isOrdinal isOrdinal_omega hNW hBW
        obtain ⟨k, hkW, hMk, hsnT⟩ := hs.2.2 v (hT'Sub hv) hsv M_bd hM_bdW
        obtain ⟨hNk, hBk⟩ := mem_of_union_mem_omega hNW hBW hkW hMk
        have hsnNotK : snoc v k ∉ K := by
          intro hsnK
          have hdomV : dom v ∈ dom (snoc v k) := by
            rw [dom_snoc (hT.2.1 (hT'Sub hv)) hkW]; exact ZFSet.mem_insert _ _
          have hFK := (ZFSet.mem_sep.mp hsnK).2.2.2 (dom v) hdomV
            (finSeqs_subset_dom_of_subset hsv)
          rw [restrict_snoc_dom (hT.2.1 (hT'Sub hv)) hkW,
            apply_snoc_dom (hT.2.1 (hT'Sub hv)) hkW] at hFK
          exact ZFSet.mem_irrefl B ((isOrdinal_omega.mem hBW).isTransitive k (hBBd k hFK) hBk)
        have hsnFr : snoc v k ∈ Fr := ZFSet.mem_sep.mpr ⟨hsnT, hsnNotK,
          dom v, by rw [dom_snoc (hT.2.1 (hT'Sub hv)) hkW]; exact ZFSet.mem_insert _ _,
          dom_snoc (hT.2.1 (hT'Sub hv)) hkW,
          by rwa [restrict_snoc_dom (hT.2.1 (hT'Sub hv)) hkW]⟩
        exact ⟨k, hkW, hNk, (hMemT' _).mpr (Or.inr (Or.inr ⟨snoc v k, hsnFr,
          (hFWit _ hsnFr).2.2.1.1⟩))⟩
      · have hvNotLe : ¬ v ⊆ s := fun hvs =>
          hvK (ZFSet.ext (fun x => ⟨fun h => hvs h, fun h => hsv h⟩) ▸ hsK)
        obtain ⟨u, huFr, hvFu⟩ := ((hMemT' v).mp hv).resolve_left (fun h => hvNotLe h.2)
          |>.resolve_left hvK
        have huv : u ⊆ v := by
          rcases (hFWit u huFr).2.2.1.2.1 v hvFu with hvu | huv
          · by_cases hEq : v = u
            · exact hEq ▸ fun _ h => h
            · exact (hvK (laver_proper_prefix_of_frontier_in_K hT hnW huFr
                (hT.2.1 (hT'Sub hv)) hsv hvu hEq)).elim
          · exact huv
        obtain ⟨k, hkW, hNk, hsnFu⟩ := (hFWit u huFr).2.2.1.2.2 v hvFu huv N hNW
        exact ⟨k, hkW, hNk, (hMemT' _).mpr (Or.inr (Or.inr ⟨u, huFr, hsnFu⟩))⟩
    have hT'Tree : IsLaverTree M T' := by
      refine ⟨hT'M, fun v hv => hT.2.1 (hT'Sub hv), fun v hv m hm => ?_, s, hStemT'⟩
      rcases (hMemT' v).mp hv with ⟨hvT, hvs⟩ | hvK | ⟨u, huFr, hvFu⟩
      · exact (hMemT' _).mpr (Or.inl ⟨hT.2.2.1 v hvT m hm, fun z hz => hvs (ZFSet.sep_subset hz)⟩)
      · have hvT := KeepNodes.subset T s n hvK
        have hResT := hT.2.2.1 v hvT m hm
        rcases finSeqs_prefix_linear (hT.2.1 hs.1) (hT.2.1 hResT) (hT.2.1 hvT)
            (ZFSet.mem_sep.mp hvK).2.1 ZFSet.sep_subset with hsRes | hResS
        · exact (hMemT' _).mpr (Or.inr (Or.inl
            (KeepNodes.prefix_mem hT hnW hvK (hT.2.1 hResT) hsRes ZFSet.sep_subset)))
        · exact (hMemT' _).mpr (Or.inl ⟨hResT, hResS⟩)
      · exact (hMemT' _).mpr (Or.inr (Or.inr
          ⟨u, huFr, (mem_laverP.mp (hFWit u huFr).1).2.2.1 v hvFu m hm⟩))
    have hLeAt : LaverLeAt M n T' T :=
      ⟨hT'Tree, hT, hT'Sub, s, hs, hStemT', fun t ht => (hMemT' t).mpr (Or.inr (Or.inl ht))⟩
    have hCompatSub := laver_compat_subset_frontier hT hs hnW hsK rfl hFWit
      hT'Tree hStemT' hT'Sub hMemT'
    have hUnionCnt := isCountableIn_compat_union hAM hFrM hFrCnt hFM hFFunc
      (fun u hu => (hFWit u hu).2.2.2)
    have hT'CntM : ZFSet.sep (fun a => (laverPoset M).Compat T' a) A ∈ M := by
      have hP : Definable1 M (fun a => (laverPoset M).Compat T' a) :=
        (((laverPoset M).delta0_compat 0 1).spec hT'M).toDefinable.of_iff fun _ _ => by
          simp only [envCons_zero, envCons_succ]
      exact TransitiveModel.sep_mem_of_definable hP hAM
    have hUnionM : ZFSet.sep (fun a => ∃ u ∈ Fr, (laverPoset M).Compat (apply F u) a) A ∈ M := by
      have hP : Definable1 M (fun a => ∃ u ∈ Fr, ∃ W ∈ ran F, ZFSet.pair u W ∈ F ∧
          (laverPoset M).Compat W a) :=
        (Delta0Pred.bex_const hTrans hFrM (Delta0Pred.bex_const hTrans (ran_mem hFM)
          ((Delta0Pred.pair_mem_const hTrans TransitiveModel.nonempty hFM 1 0).and
            ((laverPoset M).delta0_compat 0 2)))).toDefinable.of_iff fun _ _ => by
          simp only [envCons_zero, envCons_succ]
      have hP' : Definable1 M (fun a => ∃ u ∈ Fr, (laverPoset M).Compat (apply F u) a) :=
        hP.of_iff fun _ _ => exists_congr fun u => and_congr_right fun hu =>
          ⟨fun ⟨W, _, huW, hC⟩ => (apply_eq_of_mem (isFunction_of_isFunc hFFunc) huW) ▸ hC,
           fun hC => ⟨apply F u, mem_ran.mpr ⟨u, pair_apply_mem (isFunction_of_isFunc hFFunc)
             ((dom_eq_of_isFunc hFFunc).symm ▸ hu)⟩,
             pair_apply_mem (isFunction_of_isFunc hFFunc)
               ((dom_eq_of_isFunc hFFunc).symm ▸ hu), hC⟩⟩
      exact TransitiveModel.sep_mem_of_definable hP' hAM
    exact ⟨T', mem_laverP.mpr hT'Tree, hLeAt,
      isCountableIn_of_subset hT'CntM hUnionM hCompatSub hUnionCnt⟩
  · obtain ⟨S, hSP, hSSub, hSSt, hSCnt⟩ := laver_axiomA_zero hT hs hAM hAnti
    have hK0 : KeepNodes T s n ⊆ S := fun t ht => by
      obtain ⟨htT, hst, hdomt, _⟩ := ZFSet.mem_sep.mp ht
      have hds := finSeqs_subset_dom_of_subset hst
      have hOs := isOrdinal_omega.mem (finSeqs_dom_mem_omega (hT.2.1 hs.1))
      have hOt := isOrdinal_omega.mem (finSeqs_dom_mem_omega (hT.2.1 htT))
      rcases hOs.mem_trichotomous hOt with hlt | heq | hgt
      · exact (hdomLt ((isOrdinal_omega.mem (ZFSet.omega_succ hnW)).isTransitive _ hdomt hlt)).elim
      · exact (hdomLt (heq ▸ hdomt)).elim
      · exact (ZFSet.mem_irrefl _ (hds hgt)).elim
    exact ⟨S, hSP, ⟨mem_laverP.mp hSP, hT, fun z hz => laverSubtree_subset T s (hSSub hz),
      s, hs, hSSt, hK0⟩, hSCnt⟩

end

/-! ## Laver forcing satisfies Axiom A and is proper -/

section

/-- Laver forcing satisfies Baumgartner's Axiom A in any transitive model `M` of ZFC. -/
theorem laverPoset_isAxiomA : IsAxiomAIn M (laverPoset M) := by
  obtain ⟨hFn, hDom, hApp⟩ := laverLeSeq_isFunction (M := M)
  refine ⟨laverLeSeq M, laverLeSeq_mem, hFn, hDom, ?_, ?_, ?_⟩
  · intro n hnW
    rw [hApp n hnW, hApp (insert n n) (ZFSet.omega_succ hnW)]
    refine ⟨ZFSet.sep_subset, fun T hTP => pair_mem_laverLeAtSet.mpr
        (LaverLeAt.refl (mem_laverP.mp hTP)),
      fun T₂ T₁ T₀ h21 h10 => pair_mem_laverLeAtSet.mpr
        ((pair_mem_laverLeAtSet.mp h21).trans hnW (pair_mem_laverLeAtSet.mp h10)),
      fun T' T hLe => ?_, fun T' T hLe => pair_mem_laverLeAtSet.mpr
        ((pair_mem_laverLeAtSet.mp hLe).mono hnW (ZFSet.omega_succ hnW)
          (fun _ hx => ZFSet.mem_insert_of_mem _ hx))⟩
    obtain ⟨hT', hT, hSub, _⟩ := pair_mem_laverLeAtSet.mp hLe
    exact laverPoset_le_iff.mpr ⟨hT', hT, hSub⟩
  · intro seq hseqM hseqF hDesc
    obtain ⟨Tinf, hTinfP, hTinfLe⟩ := laver_fusion hseqM hseqF fun n hnW => by
      have h := hDesc n hnW
      rw [hApp n hnW] at h
      exact pair_mem_laverLeAtSet.mp h
    exact ⟨Tinf, hTinfP, fun n hnW => by
      rw [hApp n hnW]; exact pair_mem_laverLeAtSet.mpr (hTinfLe n hnW)⟩
  · intro T hTP n hnW A hAM hAnti
    obtain ⟨T', hT'P, hLe, hCnt⟩ := laver_axiomA_compat (mem_laverP.mp hTP) hnW hAM hAnti
    exact ⟨T', hT'P, by rw [hApp n hnW]; exact pair_mem_laverLeAtSet.mpr hLe, hCnt⟩

/-- Laver forcing is proper in any transitive model `M` of ZFC. -/
theorem laverPoset_isProper : IsProperIn M (laverPoset M) :=
  isProperIn_of_isAxiomA (laverPoset M) laverPoset_isAxiomA

end

end TopologyByExample.Forcing
