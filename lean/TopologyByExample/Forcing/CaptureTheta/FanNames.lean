/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureTheta.NiceName
public import TopologyByExample.Forcing.CaptureTheta.BoolEval
public import TopologyByExample.Forcing.CaptureTheta.FamilyLift

/-!
# Names for lifted ultrafilter families without the maximal principle

We construct `T.order n`-names evaluating to
`familyLift M[G_n] z_n (pairOfUltraFam M[G₀] X (val G₀ U₀) n) n` in every
generic extension, using only `NiceName.niceSubNames` and the parameter-free
uniform formulas in `BoolEval`:

1. `IsSliceCode V S m C`: `C = { w | ⟨m, w⟩ ∈ S }`, representing an
   `ω`-sequence of Borel codes `C_seq : ω → P(codeBase n)` as a flat subset
   `S ⊆ ω × codeBase n`.
2. `PairOfUltraRel V X U₀ k t S Cp`: uniform predicate equivalent to the
   pair `(fun m ↦ slice m S, Cp)` belonging to
   `pairOfUltraC V X (fanAt U₀ t) n`.
3. `exists_pairRel_name`: builds a `P`-name `R_name ∈ M.carrier` for
   `{ ⟨t, ⟨S, Cp⟩⟩ | PairOfUltraRel M[G] X (val G U₀) (zfNat n) t S Cp }`
   directly from `niceSubNames P (ω × codeBase n)` and `niceSubNames P (codeBase n)`.
4. `exists_familyLift_name`: builds a `Q`-name `U_n ∈ M.carrier` evaluating
   to `familyLift M[G_Q] (val G_Q z_n) (pairOfUltraFam W₀ X (val G₀ U₀) n) n`
   using `NiceName.exists_family_name_of_uniform` and `BoolEval.boolEval_uniform`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureTheta

open TransitiveModel CaptureVertices CaptureTraces CaptureBorelStep
open CaptureFormula CaptureIteration TreePoset

variable {M : CTM.{u}}

/-! ### 1. Flat code sequences and uniform `PairOfUltraRel` -/

/-- `C` is the `m`-th slice `{ w | ZFSet.pair m w ∈ S }` of a flat relation `S`. -/
def IsSliceCode (V : Set ZFSet.{u}) (S m C : ZFSet.{u}) : Prop :=
  ∀ w ∈ V, w ∈ C ↔ ZFSet.pair m w ∈ S

/-- Uniformity of `IsSliceCode`. -/
theorem isSliceCode_uniform :
    Uniform.{u} fun V _ ρ ↦ IsSliceCode V (ρ 0) (ρ 1) (ρ 2) := by
  unfold IsSliceCode
  uform

/-- Existence and uniqueness of slice codes inside `V` for any
`S ⊆ ZFSet.prod ZFSet.omega.{u} (codeBase (zfNat n))`. -/
theorem exists_sliceCode {V : Set ZFSet.{u}} [TransitiveModel V] {n : ℕ}
    {S m : ZFSet.{u}} (hSm : S ∈ V)
    (hSsub : S ⊆ ZFSet.prod ZFSet.omega.{u} (codeBase (zfNat n)))
    (hm : m ∈ ZFSet.omega.{u}) :
    ∃ C ∈ V, C ⊆ codeBase (zfNat n) ∧ IsSliceCode V S m C := by
  have hmm : m ∈ V := TransitiveModel.trans (M := V) omega_mem hm
  have hcb : codeBase.{u} (zfNat n) ∈ V :=
    codeBase_mem (TransitiveModel.trans (M := V) omega_mem (zfNat_mem_omega n))
  have hdef : Definable1 V fun w ↦ ZFSet.pair m w ∈ S := by zfdef
  refine ⟨ZFSet.sep (fun w ↦ ZFSet.pair m w ∈ S) (codeBase (zfNat n)),
    sep_mem_of_definable hdef hcb, ZFSet.sep_subset, fun w _ ↦ ?_⟩
  rw [ZFSet.mem_sep]
  exact ⟨And.right, fun h ↦ ⟨(ZFSet.pair_mem_prod.mp (hSsub h)).2, h⟩⟩

/-- Every slice code of `S` agrees with the unique slice code in `V`. -/
theorem sliceCode_eq {V : Set ZFSet.{u}} [TransitiveModel V] {S m C₁ C₂ : ZFSet.{u}}
    (h1m : C₁ ∈ V) (h2m : C₂ ∈ V)
    (h1 : IsSliceCode V S m C₁) (h2 : IsSliceCode V S m C₂) : C₁ = C₂ :=
  ZFSet.ext fun w ↦ by
    by_cases hw : w ∈ V
    · exact (h1 w hw).trans (h2 w hw).symm
    · exact ⟨fun h ↦ (hw (TransitiveModel.trans h1m h)).elim,
        fun h ↦ (hw (TransitiveModel.trans h2m h)).elim⟩

/-- Flatten an `ω`-sequence of codes `C_seq : ω → P(codeBase n)` into a subset
of `ZFSet.prod ZFSet.omega.{u} (codeBase (zfNat n))`. -/
def flattenCodeSeq (n : ℕ) (C_seq : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun p ↦ ∃ m ∈ ZFSet.omega.{u}, ∃ w ∈ codeBase (zfNat n),
    p = ZFSet.pair m w ∧ w ∈ apply C_seq m)
    (ZFSet.prod ZFSet.omega.{u} (codeBase (zfNat n)))

/-- `flattenCodeSeq n C_seq ∈ V`. -/
theorem flattenCodeSeq_mem {V : Set ZFSet.{u}} [TransitiveModel V] {n : ℕ}
    {C_seq : ZFSet.{u}} (hCm : C_seq ∈ V) : flattenCodeSeq n C_seq ∈ V := by
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  have hcb : codeBase.{u} (zfNat n) ∈ V :=
    codeBase_mem (TransitiveModel.trans hω (zfNat_mem_omega n))
  have hdef : Definable1 V fun p ↦ ∃ m ∈ ZFSet.omega.{u}, ∃ w ∈ codeBase (zfNat n),
      p = ZFSet.pair m w ∧ w ∈ apply C_seq m := by zfdef [def_app, app_mem]
  exact sep_mem_of_definable hdef (prod_mem hω hcb)

/-- Each slice of `flattenCodeSeq n C_seq` equals `apply C_seq m`. -/
theorem isSliceCode_flattenCodeSeq {V : Set ZFSet.{u}} [TransitiveModel V] {n : ℕ}
    {C_seq m : ZFSet.{u}}
    (hCf : ZFSet.IsFunc ZFSet.omega.{u} (powersetIn V (codeBase (zfNat n))) C_seq)
    (hm : m ∈ ZFSet.omega.{u}) :
    IsSliceCode V (flattenCodeSeq n C_seq) m (apply C_seq m) := by
  have hcb : codeBase.{u} (zfNat n) ∈ V :=
    codeBase_mem (TransitiveModel.trans (M := V) omega_mem (zfNat_mem_omega n))
  have hsub := ((mem_powersetIn hcb).mp (apply_mem_codomain hCf hm)).2
  intro w _
  unfold flattenCodeSeq
  rw [ZFSet.mem_sep]
  constructor
  · intro hw
    exact ⟨ZFSet.pair_mem_prod.mpr ⟨hm, hsub hw⟩, m, hm, w, hsub hw, rfl, hw⟩
  · rintro ⟨-, m', _, w', _, hp, hw'⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    exact hw'

/-- Reconstruct an `ω`-sequence `ω → P(codeBase n)` from a flat subset
`S ⊆ ω × codeBase n`. -/
def unflattenCodeSeq (V : Set ZFSet.{u}) [TransitiveModel V] (n : ℕ) (S : ZFSet.{u}) :
    ZFSet.{u} :=
  ZFSet.pairSep (fun m C ↦ IsSliceCode V S m C) ZFSet.omega.{u}
    (powersetIn V (codeBase (zfNat n)))

/-- `unflattenCodeSeq V n S` is a function `ω → P(codeBase n)` in `V` with
slices matching `S`. -/
theorem unflattenCodeSeq_spec {V : Set ZFSet.{u}} [TransitiveModel V] {n : ℕ}
    {S : ZFSet.{u}} (hSm : S ∈ V)
    (hSsub : S ⊆ ZFSet.prod ZFSet.omega.{u} (codeBase (zfNat n))) :
    let F := unflattenCodeSeq V n S
    F ∈ funsIn V ZFSet.omega.{u} (powersetIn V (codeBase (zfNat n))) ∧
      ∀ m ∈ ZFSet.omega.{u}, IsSliceCode V S m (apply F m) := by
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  have hcb : codeBase.{u} (zfNat n) ∈ V :=
    codeBase_mem (TransitiveModel.trans hω (zfNat_mem_omega n))
  have hpcb : powersetIn V (codeBase (zfNat n)) ∈ V := powersetIn_mem hcb
  have hdef : Definable2 V fun m C ↦ ∀ w ∈ V, w ∈ C ↔ ZFSet.pair m w ∈ S := by zfdef
  have hFm : unflattenCodeSeq V n S ∈ V := pairSep_mem hdef hω hpcb
  have hFf : ZFSet.IsFunc ZFSet.omega.{u} (powersetIn V (codeBase (zfNat n)))
      (unflattenCodeSeq V n S) := by
    refine ⟨Filling.pairSep_subset, fun m hm ↦ ?_⟩
    obtain ⟨C, hCm, hCsub, hCsl⟩ := exists_sliceCode hSm hSsub hm
    refine ⟨C, Filling.pair_mem_pairSep.mpr
        ⟨hm, (mem_powersetIn hcb).mpr ⟨hCm, hCsub⟩, hCsl⟩, fun C' hC' ↦ ?_⟩
    obtain ⟨-, hC'p, hC'sl⟩ := Filling.pair_mem_pairSep.mp hC'
    exact sliceCode_eq ((mem_powersetIn hcb).mp hC'p).1 hCm hC'sl hCsl
  refine ⟨(mem_funsIn hω hpcb).mpr ⟨hFm, hFf⟩, fun m hm ↦ ?_⟩
  obtain ⟨C, hCm, hCsub, hCsl⟩ := exists_sliceCode hSm hSsub hm
  have heq : apply (unflattenCodeSeq V n S) m = C :=
    apply_eq_of_mem (isFunction_of_isFunc hFf)
      (Filling.pair_mem_pairSep.mpr ⟨hm, (mem_powersetIn hcb).mpr ⟨hCm, hCsub⟩, hCsl⟩)
  exact heq ▸ hCsl

/-- Parameter-free uniform formula for `PairOfUltraRel V X U₀ k t S Cp`. -/
def PairOfUltraRel (V : Set ZFSet.{u}) [TransitiveModel V]
    (X U₀ k t S Cp : ZFSet.{u}) : Prop :=
  (∀ m ∈ ZFSet.omega.{u}, ∃ C ∈ V, IsSliceCode V S m C ∧ IsWFCode V C k) ∧
  IsWFCode V Cp k ∧
  ∀ y ∈ V, ZFSet.IsFunc k X y →
    (BoolEval V Cp y ↔
      (ZFSet.omega.{u} ∈ U₀ ∧ ∃ A ∈ U₀, ∀ m ∈ ZFSet.omega.{u},
        m ∈ A ↔ ∃ C ∈ V, IsSliceCode V S m C ∧ BoolEval V C y) ∨
      (ZFSet.omega.{u} ∉ U₀ ∧ ∃ U ∈ V, ZFSet.pair t U ∈ U₀ ∧
        ∃ A ∈ U, ∀ m ∈ ZFSet.omega.{u},
          m ∈ A ↔ ∃ C ∈ V, IsSliceCode V S m C ∧ BoolEval V C y))

/-- Uniformity of `PairOfUltraRel V (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) (ρ 5)`. -/
theorem pairOfUltraRel_uniform :
    Uniform.{u} fun V _ ρ ↦
      PairOfUltraRel V (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) (ρ 5) := by
  have h1 : Uniform.{u} fun V _ ρ ↦
      ∀ m ∈ ZFSet.omega.{u}, ∃ C ∈ V, IsSliceCode V (ρ 4) m C ∧ IsWFCode V C (ρ 2) := by
    uform [isSliceCode_uniform, isWFCode_uniform]
  have h2 : Uniform.{u} fun V _ ρ ↦ IsWFCode V (ρ 5) (ρ 2) :=
    app₂ isWFCode_uniform (.var 5) (.var 2)
  have h3 : Uniform.{u} fun V _ ρ ↦
      ∀ y ∈ V, ZFSet.IsFunc (ρ 2) (ρ 0) y →
        (BoolEval V (ρ 5) y ↔
          (ZFSet.omega.{u} ∈ ρ 1 ∧ ∃ A ∈ ρ 1, ∀ m ∈ ZFSet.omega.{u},
            m ∈ A ↔ ∃ C ∈ V, IsSliceCode V (ρ 4) m C ∧ BoolEval V C y) ∨
          (ZFSet.omega.{u} ∉ ρ 1 ∧ ∃ U ∈ V, ZFSet.pair (ρ 3) U ∈ ρ 1 ∧
            ∃ A ∈ U, ∀ m ∈ ZFSet.omega.{u},
              m ∈ A ↔ ∃ C ∈ V, IsSliceCode V (ρ 4) m C ∧ BoolEval V C y)) := by
    uform [isSliceCode_uniform, boolEval_uniform]
  exact (h1.and (h2.and h3))

/-- Exact equivalence between `PairOfUltraRel` and membership in `pairOfUltraC`. -/
theorem pairOfUltraRel_iff {V : Set ZFSet.{u}} [TransitiveModel V] {n : ℕ}
    {X U₀ t S Cp : ZFSet.{u}} (hX : X ∈ V) (hXsub : X ⊆ cantorRealsIn V)
    (hU₀m : U₀ ∈ V) (hU₀ : IsFamily V U₀) (hU₀f : ZFSet.omega.{u} ∈ U₀ ∨ IsFunction U₀)
    (ht : t ∈ finSeqs ZFSet.omega.{u})
    (hSm : S ∈ V) (hSsub : S ⊆ ZFSet.prod ZFSet.omega.{u} (codeBase (zfNat n)))
    (hCpm : Cp ∈ V) (hCpsub : Cp ⊆ codeBase (zfNat n)) :
    PairOfUltraRel V X U₀ (zfNat n) t S Cp ↔
      ZFSet.pair (unflattenCodeSeq V n S) Cp ∈ pairOfUltraC V X (fanAt U₀ t) n := by
  have hnw : zfNat.{u} n ∈ ZFSet.omega.{u} := zfNat_mem_omega n
  have hnv : zfNat.{u} n ∈ V := TransitiveModel.trans (M := V) omega_mem hnw
  have hcb : codeBase.{u} (zfNat n) ∈ V := codeBase_mem hnv
  have hpcb : powersetIn V (codeBase (zfNat n)) ∈ V := powersetIn_mem hcb
  obtain ⟨hFf, hFsl⟩ := unflattenCodeSeq_spec hSm hSsub
  have hF_func : ZFSet.IsFunc ZFSet.omega.{u} (powersetIn V (codeBase (zfNat n)))
      (unflattenCodeSeq V n S) := ((mem_funsIn omega_mem hpcb).mp hFf).2
  have hfan_iff : ∀ P : ZFSet.{u} → Prop,
      ((ZFSet.omega.{u} ∈ U₀ ∧ ∃ A ∈ U₀, P A) ∨
       (ZFSet.omega.{u} ∉ U₀ ∧ ∃ U ∈ V, ZFSet.pair t U ∈ U₀ ∧ ∃ A ∈ U, P A)) ↔
      ∃ A ∈ fanAt U₀ t, P A := fun P ↦ by
    by_cases hw : ZFSet.omega.{u} ∈ U₀
    · simp [fanAt, hw]
    · have hUf : IsFunction U₀ := hU₀f.resolve_left hw
      simp only [fanAt, hw, ite_false, false_and, false_or]
      constructor
      · rintro ⟨-, U, -, htu, A, hAU, hPA⟩
        rw [apply_eq_of_mem hUf htu]
        exact ⟨A, hAU, hPA⟩
      · rintro ⟨A, hA, hPA⟩
        have htd : t ∈ dom U₀ := by
          by_contra hnd
          have he := apply_eq_empty_of_notMem_dom hnd
          exact ZFSet.notMem_empty A (he ▸ hA)
        have htu := pair_apply_mem hUf htd
        exact ⟨not_false, apply U₀ t,
          apply_mem hU₀m (TransitiveModel.trans (finSeqs_mem_of_mem omega_mem) ht),
          htu, A, hA, hPA⟩
  have hTm : tuples V X (zfNat n) ∈ V := tuples_mem _ hX _ hnv
  unfold PairOfUltraRel pairOfUltraC
  rw [ZFSet.mem_sep]
  simp only [ZFSet.pair_mem_prod, Capture.Trace.unpack_pair, hFf,
    (mem_powersetIn hcb).mpr ⟨hCpm, hCpsub⟩, and_self, true_and]
  constructor
  · rintro ⟨h1, h2, h3⟩
    have h1' : ∀ m ∈ ZFSet.omega.{u}, ∃ B ∈ V,
        HasEval V (cantorRealsIn V) (zfNat n) (apply (unflattenCodeSeq V n S) m) B := by
      intro m hm
      obtain ⟨C, hCm, hCsl, hWF⟩ := h1 m hm
      have hAm := ((mem_powersetIn hcb).mp (apply_mem_codomain hF_func hm)).1
      rw [sliceCode_eq hAm hCm (hFsl m hm) hCsl]
      exact exists_hasEval_of_isWFCode hCm hWF
    obtain ⟨Bp, hBpm, hBp⟩ := exists_hasEval_of_isWFCode hCpm h2
    refine ⟨h1', Bp, hBpm, hBp, fun y hy ↦ ?_⟩
    have hyf : ZFSet.IsFunc (zfNat n) X y := (mem_tuples hX hnw).mp hy
    have hyc : y ∈ tuples V (cantorRealsIn V) (zfNat n) := tuples_sub_cantor hX hXsub _ hnw hy
    have hym : y ∈ V := TransitiveModel.trans hTm hy
    have hbe := (boolEval_iff_evalCodeOn hBp hyc).trans (evalCodeOn_iff_of_hasEval hBp)
    rw [← hbe, h3 y hym hyf, hfan_iff]
    constructor
    · rintro ⟨A, hA, hmA⟩
      have heq : A = ZFSet.sep
          (fun m ↦ evalCodeOn V n (apply (unflattenCodeSeq V n S) m) y) ZFSet.omega.{u} :=
        ZFSet.ext fun m ↦ by
          by_cases hm : m ∈ ZFSet.omega.{u}
          · rw [ZFSet.mem_sep, and_iff_right hm, hmA m hm]
            obtain ⟨Bm, _, hBm⟩ := h1' m hm
            have hAm := ((mem_powersetIn hcb).mp (apply_mem_codomain hF_func hm)).1
            constructor
            · rintro ⟨C, hCm, hCsl, hbc⟩
              rw [sliceCode_eq hCm hAm hCsl (hFsl m hm)] at hbc
              exact (boolEval_iff_evalCodeOn hBm hyc).mp hbc
            · intro hev
              exact ⟨_, hAm, hFsl m hm, (boolEval_iff_evalCodeOn hBm hyc).mpr hev⟩
          · exact ⟨fun h' ↦ (hm (((mem_powersetIn omega_mem).mp ((hU₀ t ht).sub hA)).2 h')).elim,
              fun h' ↦ (hm (ZFSet.mem_sep.mp h').1).elim⟩
      exact heq ▸ hA
    · intro hmem
      refine ⟨_, hmem, fun m hm ↦ ?_⟩
      rw [ZFSet.mem_sep, and_iff_right hm]
      obtain ⟨Bm, _, hBm⟩ := h1' m hm
      have hAm := ((mem_powersetIn hcb).mp (apply_mem_codomain hF_func hm)).1
      constructor
      · intro hev; exact ⟨_, hAm, hFsl m hm, (boolEval_iff_evalCodeOn hBm hyc).mpr hev⟩
      · rintro ⟨C, hCm, hCsl, hbc⟩
        rw [sliceCode_eq hCm hAm hCsl (hFsl m hm)] at hbc
        exact (boolEval_iff_evalCodeOn hBm hyc).mp hbc
  · rintro ⟨h1', Bp, hBpm, hBp, h3'⟩
    refine ⟨?_, (isWFCode_iff_exists_hasEval hCpm).mpr ⟨Bp, hBpm, hBp⟩, ?_⟩
    · intro m hm
      have hAm := ((mem_powersetIn hcb).mp (apply_mem_codomain hF_func hm)).1
      exact ⟨_, hAm, hFsl m hm, (isWFCode_iff_exists_hasEval hAm).mpr (h1' m hm)⟩
    · intro y _ hyf
      have hy : y ∈ tuples V X (zfNat n) := (mem_tuples hX hnw).mpr hyf
      have hyc : y ∈ tuples V (cantorRealsIn V) (zfNat n) := tuples_sub_cantor hX hXsub _ hnw hy
      rw [(boolEval_iff_evalCodeOn hBp hyc).trans (evalCodeOn_iff_of_hasEval hBp), h3' y hy,
        hfan_iff]
      constructor
      · intro hmem
        refine ⟨_, hmem, fun m hm ↦ ?_⟩
        rw [ZFSet.mem_sep, and_iff_right hm]
        obtain ⟨Bm, _, hBm⟩ := h1' m hm
        have hAm := ((mem_powersetIn hcb).mp (apply_mem_codomain hF_func hm)).1
        constructor
        · intro hev; exact ⟨_, hAm, hFsl m hm, (boolEval_iff_evalCodeOn hBm hyc).mpr hev⟩
        · rintro ⟨C, hCm, hCsl, hbc⟩
          rw [sliceCode_eq hCm hAm hCsl (hFsl m hm)] at hbc
          exact (boolEval_iff_evalCodeOn hBm hyc).mp hbc
      · rintro ⟨A, hA, hmA⟩
        have heq : A = ZFSet.sep
            (fun m ↦ evalCodeOn V n (apply (unflattenCodeSeq V n S) m) y) ZFSet.omega.{u} :=
          ZFSet.ext fun m ↦ by
            by_cases hm : m ∈ ZFSet.omega.{u}
            · rw [ZFSet.mem_sep, and_iff_right hm, hmA m hm]
              obtain ⟨Bm, _, hBm⟩ := h1' m hm
              have hAm := ((mem_powersetIn hcb).mp (apply_mem_codomain hF_func hm)).1
              constructor
              · rintro ⟨C, hCm, hCsl, hbc⟩
                rw [sliceCode_eq hCm hAm hCsl (hFsl m hm)] at hbc
                exact (boolEval_iff_evalCodeOn hBm hyc).mp hbc
              · intro hev
                exact ⟨_, hAm, hFsl m hm, (boolEval_iff_evalCodeOn hBm hyc).mpr hev⟩
            · exact ⟨fun h' ↦ (hm (((mem_powersetIn omega_mem).mp ((hU₀ t ht).sub hA)).2 h')).elim,
                fun h' ↦ (hm (ZFSet.mem_sep.mp h').1).elim⟩
        exact heq ▸ hA

/-! ### 2. `P`-name for `PairOfUltraRel` via `niceSubNames` -/

/-- `definable_forces` with 3 free name parameters `a, b, c` at slots `0, 1, 2`
and fixed names `f` at slots `3, ..., m + 2`. -/
private theorem definable4_forces_three (P : ForcingPoset M.carrier) (φ : ZFFormula)
    (m : ℕ) (f : ℕ → ZFSet.{u}) (hf : ∀ i, f i ∈ M.carrier) :
    DefinablePred M.carrier fun ρ ↦
      Forces P φ (ρ 0) (fun i ↦
        if i = 0 then ρ 1 else if i = 1 then ρ 2 else if i = 2 then ρ 3
        else if i < m + 3 then f (i - 3) else ∅) := by
  have hdf := definable_forces P φ
  have hspec : ∀ k : ℕ, DefinablePred M.carrier fun ρ ↦
      Forces P φ (ρ 0) (fun i ↦
        if i = 0 then ρ 1 else if i = 1 then ρ 2 else if i = 2 then ρ 3
        else if i < k + 3 then f (i - 3) else ρ (i - k + 1)) := by
    intro k
    induction k with
    | zero =>
      exact hdf.of_iff fun ρ _ ↦ by
        have heq : (fun i ↦ ρ (i + 1)) = (fun i ↦
            if i = 0 then ρ 1 else if i = 1 then ρ 2 else if i = 2 then ρ 3
            else if i < 3 then f (i - 3) else ρ (i + 1)) := by
          funext i; match i with | 0 | 1 | 2 | n + 3 => simp
        exact Iff.of_eq (congrArg (Forces P φ (ρ 0)) heq)
    | succ k ih =>
      have h1 := (ih.reindex fun
          | 0 => 1 | 1 => 2 | 2 => 3 | 3 => 4 | 4 => 0 | n + 5 => n + 5).spec (hf k)
      exact h1.of_iff fun ρ _ ↦ by
        have heq : (fun i ↦
            if i = 0 then ρ 1 else if i = 1 then ρ 2 else if i = 2 then ρ 3
            else if i < k + 3 then f (i - 3)
            else envCons (f k) ρ (match i - k + 1 with
              | 0 => 1 | 1 => 2 | 2 => 3 | 3 => 4 | 4 => 0 | n + 5 => n + 5)) =
            (fun i ↦
              if i = 0 then ρ 1 else if i = 1 then ρ 2 else if i = 2 then ρ 3
              else if i < k + 4 then f (i - 3) else ρ (i - (k + 1) + 1)) := by
          funext i; match i with
          | 0 | 1 | 2 => simp
          | i + 3 =>
            by_cases hlt : i < k
            · simp [show i + 3 < k + 3 by omega, show i + 3 < k + 4 by omega]
            · by_cases heq : i = k
              · subst heq; simp [envCons]
              · have hgt : ¬ i + 3 < k + 3 := by omega
                have hgt2 : ¬ i + 3 < k + 4 := by omega
                have hm : i + 3 - k + 1 = (i - (k + 1)) + 5 := by omega
                have hm2 : i + 3 - (k + 1) + 1 = (i - (k + 1)) + 4 := by omega
                rw [ite_eq_right (Nat.succ_ne_zero _), ite_eq_right (by omega),
                    ite_eq_right (by omega), ite_eq_right hgt, ite_eq_right hgt2, hm, hm2]
                simp [envCons]
        exact Iff.of_eq (congrArg (Forces P φ (ρ 0)) heq)
  have h1 := ((hspec m).reindex fun | 0 => 1 | 1 => 2 | 2 => 3 | 3 => 4 | _ => 0).spec
    (empty_mem M.carrier)
  exact h1.of_iff fun ρ _ ↦ by
    have heq : (fun i ↦
        if i = 0 then ρ 1 else if i = 1 then ρ 2 else if i = 2 then ρ 3
        else if i < m + 3 then f (i - 3)
        else envCons ∅ ρ (match i - m + 1 with
          | 0 => 1 | 1 => 2 | 2 => 3 | 3 => 4 | _ => 0)) =
        (fun i ↦
          if i = 0 then ρ 1 else if i = 1 then ρ 2 else if i = 2 then ρ 3
          else if i < m + 3 then f (i - 3) else ∅) := by
      funext i; match i with
      | 0 | 1 | 2 => simp
      | i + 3 =>
        by_cases hlt : i + 3 < m + 3
        · simp [hlt]
        · have hm : i + 3 - m + 1 ≥ 4 := by omega
          have he : (match i + 3 - m + 1 with
              | 0 => 1 | 1 => 2 | 2 => 3 | 3 => 4 | _ => 0) = 0 := by
            match h : i + 3 - m + 1 with | 0 | 1 | 2 | 3 => omega | _ + 4 => rfl
          simp [hlt, he, envCons]
    exact Iff.of_eq (congrArg (Forces P φ (ρ 0)) heq)

set_option linter.longDeclaration false in
/-- Construct a `P`-name `R_name ∈ M.carrier` evaluating in every `P`-generic
`G` to the set of all triples `⟨t, ⟨S, Cp⟩⟩` with `t ∈ finSeqs ω`,
`S ⊆ ω × codeBase n`, `Cp ⊆ codeBase n`, and
`PairOfUltraRel M[G] X (val G U₀) (zfNat n) t S Cp`. -/
theorem exists_pairRel_name (P : ForcingPoset M.carrier)
    {X U₀ : ZFSet.{u}} (hX : X ∈ M.carrier) (hU₀ : Name P U₀) (n : ℕ) :
    ∃ R_name ∈ M.carrier, Name P R_name ∧
      ∀ G, ∀ hG : IsGeneric P G,
        let W := (M.extend P hG).carrier
        val G R_name = ZFSet.sep (fun z ↦
          ∃ t ∈ finSeqs ZFSet.omega.{u},
          ∃ S ∈ powersetIn W (ZFSet.prod ZFSet.omega.{u} (codeBase (zfNat n))),
          ∃ Cp ∈ powersetIn W (codeBase (zfNat n)),
            z = ZFSet.pair t (ZFSet.pair S Cp) ∧
            PairOfUltraRel W X (val G U₀) (zfNat n) t S Cp)
          (ZFSet.prod (finSeqs ZFSet.omega.{u})
            (ZFSet.prod (powersetIn W (ZFSet.prod ZFSet.omega.{u} (codeBase (zfNat n))))
              (powersetIn W (codeBase (zfNat n))))) := by
  have hnw : zfNat.{u} n ∈ ZFSet.omega.{u} := zfNat_mem_omega n
  have hnv : zfNat.{u} n ∈ M.carrier := TransitiveModel.trans omega_mem hnw
  have hcb : codeBase.{u} (zfNat n) ∈ M.carrier := codeBase_mem hnv
  have hBseq : ZFSet.prod ZFSet.omega.{u} (codeBase (zfNat n)) ∈ M.carrier :=
    prod_mem omega_mem hcb
  have hfm : finSeqs ZFSet.omega.{u} ∈ M.carrier := finSeqs_mem_of_mem omega_mem
  have hSseq : niceSubNames P (ZFSet.prod ZFSet.omega.{u} (codeBase (zfNat n))) ∈ M.carrier :=
    niceSubNames_mem P hBseq
  have hSp : niceSubNames P (codeBase (zfNat n)) ∈ M.carrier := niceSubNames_mem P hcb
  -- `φ` expresses `PairOfUltraRel V (ρ 3) (ρ 4) (ρ 5) (ρ 0) (ρ 1) (ρ 2)`.
  have hU : Uniform.{u} fun V _ ρ ↦
      PairOfUltraRel V (ρ 3) (ρ 4) (ρ 5) (ρ 0) (ρ 1) (ρ 2) :=
    pairOfUltraRel_uniform.reindex fun
      | 0 => 3 | 1 => 4 | 2 => 5 | 3 => 0 | 4 => 1 | 5 => 2 | n => n
  obtain ⟨φ, hφ⟩ := hU
  let f : ℕ → ZFSet.{u} := fun
    | 0 => check P.one X
    | 1 => U₀
    | 2 => check P.one (zfNat n)
    | _ => ∅
  have hfM : ∀ i, f i ∈ M.carrier := fun
    | 0 => check_mem P.one_mem hX
    | 1 => hU₀.mem
    | 2 => check_mem P.one_mem hnv
    | _ + 3 => empty_mem M.carrier
  have hfN : ∀ i, IsName P.P (f i) := fun
    | 0 => isName_check P.one_mem_P X
    | 1 => hU₀.isName
    | 2 => isName_check P.one_mem_P (zfNat n)
    | _ + 3 => isName_iff.mpr fun _ h ↦ (ZFSet.notMem_empty _ h).elim
  have hchk := definable2_check (M := M.carrier) P.one_mem
  have hdef_op := definable3_opairName (M := M.carrier) P.one_mem
  have hdef_triple : DefinablePred M.carrier fun ρ ↦
      ρ 3 = opairName P.one (check P.one (ρ 0)) (opairName P.one (ρ 1) (ρ 2)) := by
    have h1 : DefinablePred M.carrier fun ρ ↦
        ∃ c ∈ M.carrier, c = check P.one (ρ 0) ∧
        ∃ u ∈ M.carrier, u = opairName P.one (ρ 1) (ρ 2) ∧
          ρ 3 = opairName P.one c u := by zfdef [hchk, hdef_op]
    exact h1.of_iff fun ρ hρ ↦
      ⟨fun ⟨_, _, hc, _, _, hu, hr⟩ ↦ by rwa [← hc, ← hu],
       fun hr ↦ ⟨check P.one (ρ 0), check_mem P.one_mem (hρ 0), rfl,
         opairName P.one (ρ 1) (ρ 2), opairName_mem P.one_mem (hρ 1) (hρ 2), rfl, hr⟩⟩
  have hdom3 := prod_mem hfm (prod_mem hSseq hSp)
  have hdef_pool : Definable2 M.carrier fun z w ↦
      ∃ t ∈ finSeqs ZFSet.omega.{u},
      ∃ τS ∈ niceSubNames P (ZFSet.prod ZFSet.omega.{u} (codeBase (zfNat n))),
      ∃ τp ∈ niceSubNames P (codeBase (zfNat n)),
        z = ZFSet.pair t (ZFSet.pair τS τp) ∧
        w = opairName P.one (check P.one t) (opairName P.one τS τp) := by
    have _ := hfm; have _ := hSseq; have _ := hSp
    have htr_eq : DefinablePred M.carrier fun ρ ↦
        ρ 3 = ZFSet.pair (ρ 2) (ZFSet.pair (ρ 1) (ρ 0)) ∧
        ρ 4 = opairName P.one (check P.one (ρ 2)) (opairName P.one (ρ 1) (ρ 0)) := by
      have hp : DefinablePred M.carrier fun ρ ↦
          ρ 3 = ZFSet.pair (ρ 2) (ZFSet.pair (ρ 1) (ρ 0)) := by zfdef
      exact hp.and (hdef_triple.reindex fun | 0 => 2 | 1 => 1 | 2 => 0 | 3 => 4 | k => k)
    have h1 := DefinablePred.bex_const TransitiveModel.trans hSp htr_eq
    have h2 := DefinablePred.bex_const TransitiveModel.trans hSseq h1
    have h3 := DefinablePred.bex_const TransitiveModel.trans hfm h2
    exact h3.of_iff fun _ _ ↦ by simp only [envCons]
  obtain ⟨pool, hpool_m, hpool_iff⟩ := replacement_of_definable hdef_pool hdom3 fun z hz ↦ by
    obtain ⟨t, ht, pr, hpr, rfl⟩ := ZFSet.mem_prod.mp hz
    obtain ⟨τS, hτS, τp, hτp, rfl⟩ := ZFSet.mem_prod.mp hpr
    have htm := TransitiveModel.trans hfm ht
    have hSm := (isName_of_mem_niceSubNames hBseq hτS).1
    have hpm := (isName_of_mem_niceSubNames hcb hτp).1
    refine ⟨opairName P.one (check P.one t) (opairName P.one τS τp),
      ⟨opairName_mem P.one_mem (check_mem P.one_mem htm) (opairName_mem P.one_mem hSm hpm),
       t, ht, τS, hτS, τp, hτp, rfl, rfl⟩, ?_⟩
    rintro w' ⟨-, t', _, τS', _, τp', _, hp, hw⟩
    obtain ⟨rfl, hp'⟩ := ZFSet.pair_inj.mp hp
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
    exact hw
  have hdef_f := definable4_forces_three P φ 3 f hfM
  let R_name := ZFSet.sep (fun z ↦
      ∃ t ∈ finSeqs ZFSet.omega.{u},
      ∃ τS ∈ niceSubNames P (ZFSet.prod ZFSet.omega.{u} (codeBase (zfNat n))),
      ∃ τp ∈ niceSubNames P (codeBase (zfNat n)),
      ∃ p ∈ P.P,
        z = ZFSet.pair (opairName P.one (check P.one t) (opairName P.one τS τp)) p ∧
        Forces P φ p (fun i ↦
          if i = 0 then check P.one t else if i = 1 then τS else if i = 2 then τp
          else if i < 6 then f (i - 3) else ∅))
    (ZFSet.prod pool P.P)
  have hRm : R_name ∈ M.carrier := by
    have _ := P.P_mem
    have hinner : DefinablePred M.carrier fun ρ ↦
        ∃ p ∈ P.P, ∃ w ∈ M.carrier,
          w = opairName P.one (check P.one (ρ 2)) (opairName P.one (ρ 1) (ρ 0)) ∧
        ∃ c ∈ M.carrier, c = check P.one (ρ 2) ∧
          ρ 3 = ZFSet.pair w p ∧
          Forces P φ p (fun i ↦
            if i = 0 then c else if i = 1 then ρ 1 else if i = 2 then ρ 0
            else if i < 6 then f (i - 3) else ∅) := by
      have htr : DefinablePred M.carrier fun ρ ↦
          ρ 0 = opairName P.one (check P.one (ρ 4)) (opairName P.one (ρ 3) (ρ 2)) :=
        hdef_triple.reindex fun | 0 => 4 | 1 => 3 | 2 => 2 | 3 => 0 | k => k
      have hfc : DefinablePred M.carrier fun ρ ↦
          ∃ c ∈ M.carrier, c = check P.one (ρ 4) ∧
          ρ 5 = ZFSet.pair (ρ 0) (ρ 1) ∧
          Forces P φ (ρ 1) (fun i ↦
            if i = 0 then c else if i = 1 then ρ 3 else if i = 2 then ρ 2
            else if i < 6 then f (i - 3) else ∅) := by
        have h1 : DefinablePred M.carrier fun ρ ↦
            ρ 0 = check P.one (ρ 5) ∧ ρ 6 = ZFSet.pair (ρ 1) (ρ 2) := by zfdef [hchk]
        have h2 : DefinablePred M.carrier fun ρ ↦
            Forces P φ (ρ 2) (fun i ↦
              if i = 0 then ρ 0 else if i = 1 then ρ 4 else if i = 2 then ρ 3
              else if i < 6 then f (i - 3) else ∅) :=
          hdef_f.reindex fun | 0 => 2 | 1 => 0 | 2 => 4 | 3 => 3 | k => k
        exact (DefinablePred.ex (h1.and h2)).of_iff fun _ _ ↦ by simp only [envCons, and_assoc]
      exact (DefinablePred.bex_const TransitiveModel.trans P.P_mem
        (DefinablePred.ex (htr.and hfc))).of_iff fun _ _ ↦ by simp only [envCons]
    have h1 := DefinablePred.bex_const TransitiveModel.trans hSp hinner
    have h2 := DefinablePred.bex_const TransitiveModel.trans hSseq h1
    have h3 := DefinablePred.bex_const TransitiveModel.trans hfm h2
    exact sep_mem_of_definable (h3.of_iff fun _ _ ↦
      exists_congr fun t ↦ and_congr_right fun ht ↦
        exists_congr fun τS ↦ and_congr_right fun hτS ↦
          exists_congr fun τp ↦ and_congr_right fun hτp ↦
            exists_congr fun p ↦ and_congr_right fun _ ↦
              ⟨fun ⟨_, _, hw, _, _, hc, hz, hf⟩ ↦ ⟨hw ▸ hz, hc ▸ hf⟩,
               fun ⟨hz, hf⟩ ↦
                 ⟨_, opairName_mem P.one_mem
                     (check_mem P.one_mem (TransitiveModel.trans (M := M.carrier) hfm ht))
                     (opairName_mem P.one_mem (isName_of_mem_niceSubNames hBseq hτS).1
                       (isName_of_mem_niceSubNames hcb hτp).1), rfl,
                  _, check_mem P.one_mem (TransitiveModel.trans (M := M.carrier) hfm ht),
                  rfl, hz, hf⟩⟩)
      (prod_mem hpool_m P.P_mem)
  have hRN : IsName P.P R_name := isName_iff.mpr fun z hz ↦ by
    obtain ⟨_, t, _, τS, hτS, τp, hτp, p, hp, rfl, -⟩ := ZFSet.mem_sep.mp hz
    exact ⟨_, p, rfl, hp, isName_opairName P.one_mem_P (isName_check P.one_mem_P t)
      (isName_opairName P.one_mem_P
        (isName_of_mem_niceSubNames hBseq hτS).2 (isName_of_mem_niceSubNames hcb hτp).2)⟩
  refine ⟨R_name, hRm, ⟨hRm, hRN⟩, fun G hG ↦ ?_⟩
  let W := (M.extend P hG).carrier
  have hsub : M.carrier ⊆ W := subset_genericExtension P hG.one_mem
  refine ZFSet.ext fun w ↦ ?_
  rw [mem_val, ZFSet.mem_sep]
  have hnice_mem : ∀ {B τ : ZFSet.{u}}, B ∈ M.carrier → τ ∈ niceSubNames P B →
      val G τ ∈ powersetIn W B := fun {B τ} hBm hτ ↦ by
    obtain ⟨hτm, hτN⟩ := isName_of_mem_niceSubNames hBm hτ
    refine (mem_powersetIn (hsub hBm)).mpr ⟨⟨τ, hτm, hτN, rfl⟩, fun x hx ↦ ?_⟩
    obtain ⟨μ, q, hμq, _, rfl⟩ := mem_val.mp hx
    obtain ⟨a, ha, b, hb, he_p⟩ := ZFSet.mem_prod.mp
      (((mem_powersetIn (prod_mem (checkImg_mem P hBm) P.P_mem)).mp hτ).2 hμq)
    obtain ⟨hμa, -⟩ := ZFSet.pair_inj.mp he_p
    obtain ⟨⟨c, hc⟩, rfl⟩ := ZFSet.mem_range.mp ha
    rw [hμa, val_check hG.one_mem]; exact hc
  constructor
  · rintro ⟨σ, p, hsp, hpG, rfl⟩
    obtain ⟨_, t, ht, τS, hτS, τp, hτp, p', _, he, hf⟩ := ZFSet.mem_sep.mp hsp
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    have htm := TransitiveModel.trans hfm ht
    obtain ⟨hτSm, hτSN⟩ := isName_of_mem_niceSubNames hBseq hτS
    obtain ⟨hτpm, hτpN⟩ := isName_of_mem_niceSubNames hcb hτp
    let ρ : ℕ → ZFSet.{u} := fun i ↦
      if i = 0 then check P.one t else if i = 1 then τS else if i = 2 then τp
      else if i < 6 then f (i - 3) else ∅
    have hρM : ∀ i, ρ i ∈ M.carrier := fun i ↦ by
      dsimp only [ρ]; match i with
      | 0 => exact check_mem P.one_mem htm
      | 1 => exact hτSm
      | 2 => exact hτpm
      | 3 => exact hfM 0
      | 4 => exact hfM 1
      | 5 => exact hfM 2
      | _ + 6 => exact empty_mem M.carrier
    have hρN : ∀ i, IsName P.P (ρ i) := fun i ↦ by
      dsimp only [ρ]; match i with
      | 0 => exact isName_check P.one_mem_P t
      | 1 => exact hτSN
      | 2 => exact hτpN
      | 3 => exact hfN 0
      | 4 => exact hfN 1
      | 5 => exact hfN 2
      | _ + 6 => exact isName_iff.mpr fun _ h ↦ (ZFSet.notMem_empty _ h).elim
    have hrel := (truth_lemma hG φ hρM hρN).mpr ⟨p, hpG, hf⟩
    have hR := (hφ W (val G ∘ ρ) fun i ↦ ⟨ρ i, hρM i, hρN i, rfl⟩).mp hrel
    have hval_eq : val G (opairName P.one (check P.one t) (opairName P.one τS τp)) =
        ZFSet.pair t (ZFSet.pair (val G τS) (val G τp)) := by
      rw [val_opairName hG.one_mem, val_check hG.one_mem, val_opairName hG.one_mem]
    have hSm := hnice_mem hBseq hτS
    have hpm := hnice_mem hcb hτp
    refine ⟨hval_eq ▸ ZFSet.pair_mem_prod.mpr ⟨ht, ZFSet.pair_mem_prod.mpr ⟨hSm, hpm⟩⟩,
      t, ht, val G τS, hSm, val G τp, hpm, hval_eq, ?_⟩
    simpa [ρ, f, val_check hG.one_mem] using hR
  · rintro ⟨-, t, ht, S, hS, Cp, hCp, rfl, hrel_W⟩
    obtain ⟨τS, hτS, hτSval⟩ := exists_niceSubName hG hBseq hS
    obtain ⟨τp, hτp, hτpval⟩ := exists_niceSubName hG hcb hCp
    have htm := TransitiveModel.trans hfm ht
    obtain ⟨hτSm, hτSN⟩ := isName_of_mem_niceSubNames hBseq hτS
    obtain ⟨hτpm, hτpN⟩ := isName_of_mem_niceSubNames hcb hτp
    let ρ : ℕ → ZFSet.{u} := fun i ↦
      if i = 0 then check P.one t else if i = 1 then τS else if i = 2 then τp
      else if i < 6 then f (i - 3) else ∅
    have hρM : ∀ i, ρ i ∈ M.carrier := fun i ↦ by
      dsimp only [ρ]; match i with
      | 0 => exact check_mem P.one_mem htm
      | 1 => exact hτSm
      | 2 => exact hτpm
      | 3 => exact hfM 0
      | 4 => exact hfM 1
      | 5 => exact hfM 2
      | _ + 6 => exact empty_mem M.carrier
    have hρN : ∀ i, IsName P.P (ρ i) := fun i ↦ by
      dsimp only [ρ]; match i with
      | 0 => exact isName_check P.one_mem_P t
      | 1 => exact hτSN
      | 2 => exact hτpN
      | 3 => exact hfN 0
      | 4 => exact hfN 1
      | 5 => exact hfN 2
      | _ + 6 => exact isName_iff.mpr fun _ h ↦ (ZFSet.notMem_empty _ h).elim
    have hrel : Realize (genericExtension M.carrier P.P G) φ (val G ∘ ρ) :=
      (hφ W (val G ∘ ρ) fun i ↦ ⟨ρ i, hρM i, hρN i, rfl⟩).mpr
        (by simpa [ρ, f, val_check hG.one_mem, hτSval, hτpval] using hrel_W)
    obtain ⟨p, hpG, hf⟩ := (truth_lemma hG φ hρM hρN).mp hrel
    have hmem_pool : opairName P.one (check P.one t) (opairName P.one τS τp) ∈ pool :=
      (hpool_iff _).mpr
        ⟨opairName_mem P.one_mem (check_mem P.one_mem htm) (opairName_mem P.one_mem hτSm hτpm),
         ZFSet.pair t (ZFSet.pair τS τp),
         ZFSet.mem_prod.mpr ⟨t, ht, ZFSet.pair τS τp, ZFSet.mem_prod.mpr ⟨τS, hτS, τp, hτp, rfl⟩,
           rfl⟩,
         t, ht, τS, hτS, τp, hτp, rfl, rfl⟩
    have hmem_R : ZFSet.pair (opairName P.one (check P.one t) (opairName P.one τS τp)) p ∈
        R_name :=
      ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hmem_pool, hG.subset hpG⟩,
        t, ht, τS, hτS, τp, hτp, p, hG.subset hpG, rfl, hf⟩
    exact ⟨_, p, hmem_R, hpG, by
      rw [val_opairName hG.one_mem, val_check hG.one_mem, val_opairName hG.one_mem, hτSval, hτpval]⟩

/-! ### 3. `Q`-name for the `familyLift` graph via `niceSubNames` -/

set_option linter.longDeclaration false in
/-- Build a `Q`-name `U_n ∈ M.carrier` evaluating in every `Q`-generic `G` to
the internal graph `finSeqs ω → P(P(ω))` mapping `t ↦ { A ∈ P(ω) |
R M[G] (t, A, val G ∘ f) }`. No maximal principle is needed because each
fiber `U_t` has an explicit definable `Q`-name built from `niceSubNames Q ω`. -/
theorem exists_family_graph_name_of_uniform (Q : ForcingPoset M.carrier)
    {R : ∀ (V : Set ZFSet.{u}) [TransitiveModel V], (ℕ → ZFSet.{u}) → Prop}
    (hR : Uniform.{u} R) (m : ℕ) (f : ℕ → ZFSet.{u})
    (hfM : ∀ i, f i ∈ M.carrier) (hfN : ∀ i, IsName Q.P (f i)) :
    ∃ U_name ∈ M.carrier, Name Q U_name ∧
      ∀ G, ∀ hG : IsGeneric Q G,
        let W := (M.extend Q hG).carrier
        U_name ∈ M.carrier ∧
        val G U_name = ZFSet.pairSep (fun t U ↦
          U = ZFSet.sep (fun A ↦
            R W (fun i ↦
              if i = 0 then t else if i = 1 then A
              else if i < m + 2 then val G (f (i - 2)) else ∅))
            (powersetIn W ZFSet.omega.{u}))
          (finSeqs ZFSet.omega.{u}) (powersetIn W (powersetIn W ZFSet.omega.{u})) := by
  obtain ⟨φ, hφ⟩ := hR
  have hωm : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hfm : finSeqs ZFSet.omega.{u} ∈ M.carrier := finSeqs_mem_of_mem hωm
  have hnn : niceSubNames Q ZFSet.omega.{u} ∈ M.carrier := niceSubNames_mem Q hωm
  have hchk := definable2_check (M := M.carrier) Q.one_mem
  have hdef_f := definable3_forces_two Q φ m f hfM
  let fiber (t : ZFSet.{u}) : ZFSet.{u} :=
    ZFSet.sep (fun z ↦ ∃ τ ∈ niceSubNames Q ZFSet.omega.{u}, ∃ p ∈ Q.P,
      z = ZFSet.pair τ p ∧
      Forces Q φ p (fun i ↦
        if i = 0 then check Q.one t else if i = 1 then τ
        else if i < m + 2 then f (i - 2) else ∅))
      (ZFSet.prod (niceSubNames Q ZFSet.omega.{u}) Q.P)
  have hfib_mem : ∀ t ∈ finSeqs ZFSet.omega.{u}, fiber t ∈ M.carrier := fun t ht ↦ by
    have _ := Q.P_mem
    have hct : check Q.one t ∈ M.carrier :=
      check_mem Q.one_mem (TransitiveModel.trans hfm ht)
    have hdef_z : Definable1 M.carrier fun z ↦
        ∃ τ ∈ niceSubNames Q ZFSet.omega.{u}, ∃ p ∈ Q.P,
          z = ZFSet.pair τ p ∧
          Forces Q φ p (fun i ↦
            if i = 0 then check Q.one t else if i = 1 then τ
            else if i < m + 2 then f (i - 2) else ∅) := by
      zfdef [hdef_f]
    exact sep_mem_of_definable hdef_z (prod_mem hnn Q.P_mem)
  have hfib_isName : ∀ t ∈ finSeqs ZFSet.omega.{u}, IsName Q.P (fiber t) := fun t _ ↦
    isName_iff.mpr fun z hz ↦ by
      obtain ⟨_, τ, hτ, p, hp, rfl, -⟩ := ZFSet.mem_sep.mp hz
      exact ⟨τ, p, rfl, hp, (isName_of_mem_niceSubNames hωm hτ).2⟩
  have hdef_fib : Definable2 M.carrier fun t σ ↦
      t ∈ finSeqs ZFSet.omega.{u} ∧ σ = fiber t := by
    have _ := Q.P_mem
    have hdef_in : Definable2 M.carrier fun t z ↦
        ∃ c ∈ M.carrier, c = check Q.one t ∧
        ∃ τ ∈ niceSubNames Q ZFSet.omega.{u}, ∃ p ∈ Q.P,
          z = ZFSet.pair τ p ∧
          Forces Q φ p (fun i ↦
            if i = 0 then c else if i = 1 then τ
            else if i < m + 2 then f (i - 2) else ∅) := by
      zfdef [hchk, hdef_f]
    have hdef_all : Definable2 M.carrier fun t σ ↦
        t ∈ finSeqs ZFSet.omega.{u} ∧ ∀ z ∈ M.carrier,
          z ∈ σ ↔ z ∈ ZFSet.prod (niceSubNames Q ZFSet.omega.{u}) Q.P ∧
            ∃ c ∈ M.carrier, c = check Q.one t ∧
            ∃ τ ∈ niceSubNames Q ZFSet.omega.{u}, ∃ p ∈ Q.P,
              z = ZFSet.pair τ p ∧
              Forces Q φ p (fun i ↦
                if i = 0 then c else if i = 1 then τ
                else if i < m + 2 then f (i - 2) else ∅) := by
      have _ := prod_mem hnn Q.P_mem
      zfdef [hdef_in]
    exact hdef_all.of_iff fun ρ hρ ↦ and_congr_right fun ht ↦ by
      have hfm' := hfib_mem (ρ 0) ht
      have hct : check Q.one (ρ 0) ∈ M.carrier :=
        check_mem Q.one_mem (TransitiveModel.trans hfm ht)
      constructor
      · intro hall; exact ZFSet.ext fun z ↦ by
          by_cases hz : z ∈ M.carrier
          · refine (hall z hz).trans ?_
            dsimp only [fiber]; rw [ZFSet.mem_sep]
            exact and_congr_right fun _ ↦
              ⟨fun ⟨_, _, hc, h⟩ ↦ hc ▸ h, fun h ↦ ⟨_, hct, rfl, h⟩⟩
          · exact ⟨fun h1 ↦ (hz (TransitiveModel.trans (hρ 1) h1)).elim,
              fun h1 ↦ (hz (TransitiveModel.trans hfm' h1)).elim⟩
      · intro he z _; rw [he]; dsimp only [fiber]; rw [ZFSet.mem_sep]
        exact and_congr_right fun _ ↦
          ⟨fun h ↦ ⟨_, hct, rfl, h⟩, fun ⟨_, _, hc, h⟩ ↦ hc ▸ h⟩
  have hdef_op := definable3_opairName (M := M.carrier) Q.one_mem
  have hdef_pair : Definable2 M.carrier fun t w ↦
      ∃ σ ∈ M.carrier, (t ∈ finSeqs ZFSet.omega.{u} ∧ σ = fiber t) ∧
        w = opairName Q.one (check Q.one t) σ := by
    have h1 : Definable2 M.carrier fun t w ↦
        ∃ c ∈ M.carrier, c = check Q.one t ∧
        ∃ σ ∈ M.carrier, (t ∈ finSeqs ZFSet.omega.{u} ∧ σ = fiber t) ∧
          w = opairName Q.one c σ := by zfdef [hchk, hdef_fib, hdef_op]
    exact h1.of_iff fun ρ hρ ↦
      ⟨fun ⟨_, _, hc, σ, hσm, hσ, hw⟩ ↦ ⟨σ, hσm, hσ, by rwa [← hc]⟩,
       fun ⟨σ, hσm, hσ, hw⟩ ↦ ⟨_, check_mem Q.one_mem (hρ 0), rfl, σ, hσm, hσ, hw⟩⟩
  obtain ⟨pool, hpool_m, hpool_iff⟩ := replacement_of_definable hdef_pair hfm fun t ht ↦ by
    have htm := TransitiveModel.trans hfm ht
    refine ⟨opairName Q.one (check Q.one t) (fiber t),
      ⟨opairName_mem Q.one_mem (check_mem Q.one_mem htm) (hfib_mem t ht),
       fiber t, hfib_mem t ht, ⟨ht, rfl⟩, rfl⟩, ?_⟩
    rintro w' ⟨-, σ, _, ⟨-, rfl⟩, hw⟩; exact hw
  let U_name := ZFSet.prod pool (singleton Q.one)
  -- Actually attach `Q.one` as the forcing condition for every pair `⟨check t, fiber t⟩`.
  have hUm : U_name ∈ M.carrier := prod_mem hpool_m (singleton_mem Q.one_mem)
  have hUN : IsName Q.P U_name := isName_iff.mpr fun z hz ↦ by
    obtain ⟨w, hw, p, hp, rfl⟩ := ZFSet.mem_prod.mp hz
    rw [ZFSet.mem_singleton] at hp; subst hp
    obtain ⟨-, t, ht, σ, -, ⟨-, rfl⟩, rfl⟩ := (hpool_iff w).mp hw
    exact ⟨_, Q.one, rfl, Q.one_mem_P,
      isName_opairName Q.one_mem_P (isName_check Q.one_mem_P t) (hfib_isName t ht)⟩
  refine ⟨U_name, hUm, ⟨hUm, hUN⟩, fun G hG ↦ ⟨hUm, ?_⟩⟩
  let W := (M.extend Q hG).carrier
  have hsub : M.carrier ⊆ W := subset_genericExtension Q hG.one_mem
  have hfib_val : ∀ t ∈ finSeqs ZFSet.omega.{u},
      val G (fiber t) = ZFSet.sep (fun A ↦
        R W (fun i ↦
          if i = 0 then t else if i = 1 then A
          else if i < m + 2 then val G (f (i - 2)) else ∅))
        (powersetIn W ZFSet.omega.{u}) := fun t ht ↦ ZFSet.ext fun A ↦ by
    have htm := TransitiveModel.trans hfm ht
    rw [mem_val, ZFSet.mem_sep]
    constructor
    · rintro ⟨τ, p, hτp, hpG, rfl⟩
      obtain ⟨_, τ', hτ', p', _, he, hf⟩ := ZFSet.mem_sep.mp hτp
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      obtain ⟨hτm, hτN⟩ := isName_of_mem_niceSubNames hωm hτ'
      let ρ : ℕ → ZFSet.{u} := fun i ↦
        if i = 0 then check Q.one t else if i = 1 then τ
        else if i < m + 2 then f (i - 2) else ∅
      have hρM : ∀ i, ρ i ∈ M.carrier := fun i ↦ by
        dsimp only [ρ]; split
        · exact check_mem Q.one_mem htm
        · split
          · exact hτm
          · split <;> [exact hfM _; exact empty_mem M.carrier]
      have hρN : ∀ i, IsName Q.P (ρ i) := fun i ↦ by
        dsimp only [ρ]; split
        · exact isName_check Q.one_mem_P t
        · split
          · exact hτN
          · split
            · exact hfN _
            · exact isName_iff.mpr fun _ h ↦ (ZFSet.notMem_empty _ h).elim
      have hrel := (truth_lemma hG φ hρM hρN).mpr ⟨p, hpG, hf⟩
      have hRW := (hφ W (val G ∘ ρ) fun i ↦ ⟨ρ i, hρM i, hρN i, rfl⟩).mp hrel
      have hAm : val G τ ∈ powersetIn W ZFSet.omega.{u} := by
        refine (mem_powersetIn omega_mem).mpr ⟨⟨τ, hτm, hτN, rfl⟩, fun x hx ↦ ?_⟩
        obtain ⟨μ, q, hμq, _, rfl⟩ := mem_val.mp hx
        obtain ⟨a, ha, b, hb, he_p⟩ := ZFSet.mem_prod.mp
          (((mem_powersetIn (prod_mem (checkImg_mem Q hωm) Q.P_mem)).mp hτ').2 hμq)
        obtain ⟨hμa, -⟩ := ZFSet.pair_inj.mp he_p
        obtain ⟨⟨c, hc⟩, rfl⟩ := ZFSet.mem_range.mp ha
        rw [hμa, val_check hG.one_mem]; exact hc
      refine ⟨hAm, ?_⟩
      convert hRW using 1; funext i
      dsimp only [Function.comp_apply, ρ]
      match i with
      | 0 => simp [val_check hG.one_mem]
      | 1 => simp
      | i + 2 => by_cases hlt : i + 2 < m + 2 <;> simp [hlt, val_empty]
    · rintro ⟨hAm, hRA⟩
      obtain ⟨τ, hτ, hτval⟩ := exists_niceSubName hG hωm hAm
      obtain ⟨hτm, hτN⟩ := isName_of_mem_niceSubNames hωm hτ
      let ρ : ℕ → ZFSet.{u} := fun i ↦
        if i = 0 then check Q.one t else if i = 1 then τ
        else if i < m + 2 then f (i - 2) else ∅
      have hρM : ∀ i, ρ i ∈ M.carrier := fun i ↦ by
        dsimp only [ρ]; split
        · exact check_mem Q.one_mem htm
        · split
          · exact hτm
          · split <;> [exact hfM _; exact empty_mem M.carrier]
      have hρN : ∀ i, IsName Q.P (ρ i) := fun i ↦ by
        dsimp only [ρ]; split
        · exact isName_check Q.one_mem_P t
        · split
          · exact hτN
          · split
            · exact hfN _
            · exact isName_iff.mpr fun _ h ↦ (ZFSet.notMem_empty _ h).elim
      have hrel : Realize (genericExtension M.carrier Q.P G) φ (val G ∘ ρ) :=
        (hφ W (val G ∘ ρ) fun i ↦ ⟨ρ i, hρM i, hρN i, rfl⟩).mpr (by
          convert hRA using 1; funext i
          dsimp only [Function.comp_apply, ρ]
          match i with
          | 0 => simp [val_check hG.one_mem]
          | 1 => simp [hτval]
          | i + 2 => by_cases hlt : i + 2 < m + 2 <;> simp [hlt, val_empty])
      obtain ⟨p, hpG, hf⟩ := (truth_lemma hG φ hρM hρN).mp hrel
      exact ⟨τ, p, ZFSet.mem_sep.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨hτ, hG.subset hpG⟩, τ, hτ, p, hG.subset hpG, rfl, hf⟩,
        hpG, hτval⟩
  refine ZFSet.ext fun z ↦ ?_
  rw [mem_val]
  constructor
  · rintro ⟨w, p, hwp, -, rfl⟩
    obtain ⟨w', hw, p', hp, he_wp⟩ := ZFSet.mem_prod.mp hwp
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he_wp
    rw [ZFSet.mem_singleton] at hp; subst hp
    obtain ⟨-, t, ht, σ, -, ⟨-, rfl⟩, rfl⟩ := (hpool_iff w).mp hw
    rw [val_opairName hG.one_mem, val_check hG.one_mem, hfib_val t ht]
    refine Filling.pair_mem_pairSep.mpr ⟨ht, ?_, rfl⟩
    refine (mem_powersetIn (powersetIn_mem omega_mem)).mpr ⟨?_, ZFSet.sep_subset⟩
    rw [← hfib_val t ht]; exact ⟨fiber t, hfib_mem t ht, hfib_isName t ht, rfl⟩
  · intro hz
    obtain ⟨t, ht, U, -, rfl, rfl⟩ := ZFSet.mem_pairSep.mp hz
    have htm := TransitiveModel.trans hfm ht
    have hwp : opairName Q.one (check Q.one t) (fiber t) ∈ pool :=
      (hpool_iff _).mpr
        ⟨opairName_mem Q.one_mem (check_mem Q.one_mem htm) (hfib_mem t ht),
         t, ht, fiber t, hfib_mem t ht, ⟨ht, rfl⟩, rfl⟩
    exact ⟨_, Q.one, ZFSet.pair_mem_prod.mpr ⟨hwp, ZFSet.mem_singleton.mpr rfl⟩, hG.one_mem,
      by rw [val_opairName hG.one_mem, val_check hG.one_mem, hfib_val t ht]⟩

/-- Construct a `Q`-name `U_n ∈ M.carrier` evaluating to the exact function
`familyLift M[G] (val G z_n) (pairOfUltraFam V X U₀ n) n` whenever `val G R_n`
is the `PairOfUltraRel` set of `(V, X, U₀, n)`. -/
theorem exists_familyLift_name (Q : ForcingPoset M.carrier)
    {z_n R_n : ZFSet.{u}} (hz : Name Q z_n) (hR : Name Q R_n) :
    ∃ U_n ∈ M.carrier, Name Q U_n ∧
      ∀ G, ∀ hG : IsGeneric Q G,
        let W := (M.extend Q hG).carrier
        val G U_n = ZFSet.pairSep (fun t U ↦
          U = ZFSet.sep (fun A ↦
            ∃ S ∈ W, ∃ Cp ∈ W, ZFSet.pair t (ZFSet.pair S Cp) ∈ val G R_n ∧
              (∀ m ∈ ZFSet.omega.{u}, m ∈ A ↔
                ∃ C ∈ W, IsSliceCode W S m C ∧ BoolEval W C (val G z_n)) ∧
              BoolEval W Cp (val G z_n))
            (powersetIn W ZFSet.omega.{u}))
          (finSeqs ZFSet.omega.{u}) (powersetIn W (powersetIn W ZFSet.omega.{u})) := by
  have hU : Uniform.{u} fun W _ ρ ↦
      ∃ S ∈ W, ∃ Cp ∈ W, ZFSet.pair (ρ 0) (ZFSet.pair S Cp) ∈ ρ 3 ∧
        (∀ m ∈ ZFSet.omega.{u}, m ∈ ρ 1 ↔
          ∃ C ∈ W, IsSliceCode W S m C ∧ BoolEval W C (ρ 2)) ∧
        BoolEval W Cp (ρ 2) := by
    uform [isSliceCode_uniform, boolEval_uniform]
  let f : ℕ → ZFSet.{u} := fun | 0 => z_n | 1 => R_n | _ => ∅
  have hfM : ∀ i, f i ∈ M.carrier := fun
    | 0 => hz.mem | 1 => hR.mem | _ + 2 => empty_mem M.carrier
  have hfN : ∀ i, IsName Q.P (f i) := fun
    | 0 => hz.isName | 1 => hR.isName
    | _ + 2 => isName_iff.mpr fun _ h ↦ (ZFSet.notMem_empty _ h).elim
  obtain ⟨U_n, hUm, hUN, hval⟩ := exists_family_graph_name_of_uniform Q hU 2 f hfM hfN
  exact ⟨U_n, hUm, hUN, fun G hG ↦ by
    have := (hval G hG).2
    simpa [f] using this⟩

/-- Exact equality between the `exists_familyLift_name` evaluation and
`familyLift W x (pairOfUltraFam V X U₀ n) n`. -/
theorem familyLift_eq_of_pairRel {V W : Set ZFSet.{u}}
    [TransitiveModel V] [TransitiveModel W]
    (hVW : V ⊆ W) {X U₀ x R_val U_val : ZFSet.{u}} {n : ℕ}
    (hX : X ∈ V) (hXsub : X ⊆ cantorRealsIn V) (hU₀m : U₀ ∈ V) (hU₀ : IsFamily V U₀)
    (hU₀f : ZFSet.omega.{u} ∈ U₀ ∨ IsFunction U₀)
    (hx : x ∈ tuples W (cantorRealsIn W) (zfNat n))
    (hR : R_val = ZFSet.sep (fun z ↦
        ∃ t' ∈ finSeqs ZFSet.omega.{u},
        ∃ S ∈ powersetIn V (ZFSet.prod ZFSet.omega.{u} (codeBase (zfNat n))),
        ∃ Cp ∈ powersetIn V (codeBase (zfNat n)),
          z = ZFSet.pair t' (ZFSet.pair S Cp) ∧
          PairOfUltraRel V X U₀ (zfNat n) t' S Cp)
        (ZFSet.prod (finSeqs ZFSet.omega.{u})
          (ZFSet.prod (powersetIn V (ZFSet.prod ZFSet.omega.{u} (codeBase (zfNat n))))
            (powersetIn V (codeBase (zfNat n))))))
    (hU : U_val = ZFSet.pairSep (fun t U ↦
        U = ZFSet.sep (fun A ↦
          ∃ S ∈ W, ∃ Cp ∈ W, ZFSet.pair t (ZFSet.pair S Cp) ∈ R_val ∧
            (∀ m ∈ ZFSet.omega.{u}, m ∈ A ↔
              ∃ C ∈ W, IsSliceCode W S m C ∧ BoolEval W C x) ∧
            BoolEval W Cp x)
          (powersetIn W ZFSet.omega.{u}))
        (finSeqs ZFSet.omega.{u}) (powersetIn W (powersetIn W ZFSet.omega.{u}))) :
    U_val = familyLift W x (pairOfUltraFam V X U₀ n) n := by
  have hnw : zfNat.{u} n ∈ ZFSet.omega.{u} := zfNat_mem_omega n
  have hnv : zfNat.{u} n ∈ V := TransitiveModel.trans (M := V) omega_mem hnw
  have hcb : codeBase.{u} (zfNat n) ∈ V := codeBase_mem hnv
  have hpcb : powersetIn V (codeBase (zfNat n)) ∈ V := powersetIn_mem hcb
  have hBseq : ZFSet.prod ZFSet.omega.{u} (codeBase (zfNat n)) ∈ V := prod_mem omega_mem hcb
  have hpair_eq : ∀ t ∈ finSeqs ZFSet.omega.{u},
      ZFSet.sep (fun A ↦
        ∃ S ∈ W, ∃ Cp ∈ W, ZFSet.pair t (ZFSet.pair S Cp) ∈ R_val ∧
          (∀ m ∈ ZFSet.omega.{u}, m ∈ A ↔
            ∃ C ∈ W, IsSliceCode W S m C ∧ BoolEval W C x) ∧
          BoolEval W Cp x)
        (powersetIn W ZFSet.omega.{u}) =
      liftUltraOfPairs W x (apply (pairOfUltraFam V X U₀ n) t) n := by
    intro t ht
    rw [apply_pairOfUltraFam hX hU₀m n ht]
    ext A; unfold liftUltraOfPairs
    rw [ZFSet.mem_sep, ZFSet.mem_sep]
    refine and_congr_right fun _ ↦ ?_
    constructor
    · rintro ⟨S, -, Cp, -, hmemR, hmA, hbp⟩
      rw [hR, ZFSet.mem_sep] at hmemR
      obtain ⟨-, t', _, S', hS'p, Cp', hCp'p, heq, hrel⟩ := hmemR
      obtain ⟨rfl, hp'⟩ := ZFSet.pair_inj.mp heq
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
      obtain ⟨hS'm, hS'sub⟩ := (mem_powersetIn hBseq).mp hS'p
      obtain ⟨hCp'm, hCp'sub⟩ := (mem_powersetIn hcb).mp hCp'p
      have hpr := (pairOfUltraRel_iff hX hXsub hU₀m hU₀ hU₀f ht hS'm hS'sub hCp'm hCp'sub).mp hrel
      obtain ⟨hFf, hFsl⟩ := unflattenCodeSeq_spec hS'm hS'sub
      have hF_func := ((mem_funsIn omega_mem hpcb).mp hFf).2
      have hpr' : (∀ m ∈ ZFSet.omega.{u}, ∃ B ∈ V,
          HasEval V (cantorRealsIn V) (zfNat n) (apply (unflattenCodeSeq V n S) m) B) ∧
          ∃ Bp ∈ V, HasEval V (cantorRealsIn V) (zfNat n) Cp Bp ∧
            ∀ y ∈ tuples V X (zfNat n), y ∈ Bp ↔
              ZFSet.sep (fun m ↦ evalCodeOn V n (apply (unflattenCodeSeq V n S) m) y)
                ZFSet.omega.{u} ∈ fanAt U₀ t := by
        unfold pairOfUltraC at hpr
        simpa only [Capture.Trace.unpack_pair] using (ZFSet.mem_sep.mp hpr).2
      obtain ⟨h1', Bp, _, hBp, -⟩ := hpr'
      have ⟨_, _, hBpW⟩ := hasEval_cantor_lift hVW hCp'm hBp
      refine ⟨ZFSet.pair (unflattenCodeSeq V n S) Cp, hpr, ?_, ?_⟩
      · intro m hm
        rw [Capture.Trace.unpack_pair, hmA m hm]
        obtain ⟨Bm, -, hBm⟩ := h1' m hm
        have hAm := ((mem_powersetIn hcb).mp (apply_mem_codomain hF_func hm)).1
        have hAsub := ((mem_powersetIn hcb).mp (apply_mem_codomain hF_func hm)).2
        have ⟨_, _, hBmW⟩ := hasEval_cantor_lift hVW hAm hBm
        have hsliceW : IsSliceCode W S m (apply (unflattenCodeSeq V n S) m) := fun w _ ↦ by
          by_cases hw : w ∈ codeBase (zfNat n)
          · by_cases hv : w ∈ V
            · exact hFsl m hm w hv
            · exact ⟨fun h ↦ (hv (TransitiveModel.trans hAm h)).elim,
                fun h ↦ (hv (TransitiveModel.trans
                  (TransitiveModel.trans (TransitiveModel.trans hS'm h)
                    (by unfold ZFSet.pair
                        exact ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)))
                  (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)))).elim⟩
          · exact ⟨fun h ↦ (hw (hAsub h)).elim,
              fun h ↦ (hw (ZFSet.pair_mem_prod.mp (hS'sub h)).2).elim⟩
        constructor
        · rintro ⟨C, hCm, hCsl, hbc⟩
          rw [sliceCode_eq hCm (hVW hAm) hCsl hsliceW] at hbc
          exact (boolEval_iff_evalCodeOn hBmW hx).mp hbc
        · intro hev
          exact ⟨_, hVW hAm, hsliceW, (boolEval_iff_evalCodeOn hBmW hx).mpr hev⟩
      · rw [Capture.Trace.unpack_pair]
        exact (boolEval_iff_evalCodeOn hBpW hx).mp hbp
    · rintro ⟨pr, hpr, hmA, hbp⟩
      have hpr_mem : pr ∈
          ZFSet.prod (funsIn V ZFSet.omega.{u} (powersetIn V (codeBase (zfNat n))))
            (powersetIn V (codeBase (zfNat n))) := by
        unfold pairOfUltraC at hpr; exact ZFSet.sep_subset hpr
      obtain ⟨C_seq, hCseq, Cp, hCp, rfl⟩ := ZFSet.mem_prod.mp hpr_mem
      rw [Capture.Trace.unpack_pair] at hmA hbp
      have hCf := ((mem_funsIn omega_mem hpcb).mp hCseq).2
      have hCseq_m := ((mem_funsIn omega_mem hpcb).mp hCseq).1
      obtain ⟨hCpm, hCpsub⟩ := (mem_powersetIn hcb).mp hCp
      let S := flattenCodeSeq n C_seq
      have hSm : S ∈ V := flattenCodeSeq_mem hCseq_m
      have hSsub : S ⊆ ZFSet.prod ZFSet.omega.{u} (codeBase (zfNat n)) := ZFSet.sep_subset
      have hunf_eq : unflattenCodeSeq V n S = C_seq := by
        obtain ⟨hUf, hUsl⟩ := unflattenCodeSeq_spec hSm hSsub
        have hUfunc := ((mem_funsIn omega_mem hpcb).mp hUf).2
        refine func_ext hUfunc hCf fun m hm ↦ ?_
        have h1m := ((mem_powersetIn hcb).mp (apply_mem_codomain hUfunc hm)).1
        have h2m := ((mem_powersetIn hcb).mp (apply_mem_codomain hCf hm)).1
        exact sliceCode_eq h1m h2m (hUsl m hm) (isSliceCode_flattenCodeSeq hCf hm)
      have hrel : PairOfUltraRel V X U₀ (zfNat n) t S Cp :=
        (pairOfUltraRel_iff hX hXsub hU₀m hU₀ hU₀f ht hSm hSsub hCpm hCpsub).mpr (hunf_eq ▸ hpr)
      obtain ⟨h1', Bp, _, hBp, -⟩ : (∀ m ∈ ZFSet.omega.{u}, ∃ B ∈ V,
          HasEval V (cantorRealsIn V) (zfNat n) (apply C_seq m) B) ∧
          ∃ Bp ∈ V, HasEval V (cantorRealsIn V) (zfNat n) Cp Bp ∧
            ∀ y ∈ tuples V X (zfNat n), y ∈ Bp ↔
              ZFSet.sep (fun m ↦ evalCodeOn V n (apply C_seq m) y)
                ZFSet.omega.{u} ∈ fanAt U₀ t := by
        unfold pairOfUltraC at hpr
        have := (ZFSet.mem_sep.mp hpr).2
        simpa only [Capture.Trace.unpack_pair] using this
      have ⟨_, _, hBpW⟩ := hasEval_cantor_lift hVW hCpm hBp
      refine ⟨S, hVW hSm, Cp, hVW hCpm, ?_, ?_, (boolEval_iff_evalCodeOn hBpW hx).mpr hbp⟩
      · rw [hR, ZFSet.mem_sep]
        exact ⟨ZFSet.pair_mem_prod.mpr ⟨ht, ZFSet.pair_mem_prod.mpr
            ⟨(mem_powersetIn hBseq).mpr ⟨hSm, hSsub⟩, hCp⟩⟩,
          t, ht, S, (mem_powersetIn hBseq).mpr ⟨hSm, hSsub⟩, Cp, hCp, rfl, hrel⟩
      · intro m hm
        rw [hmA m hm]
        obtain ⟨Bm, -, hBm⟩ := h1' m hm
        have hAm := ((mem_powersetIn hcb).mp (apply_mem_codomain hCf hm)).1
        have hAsub := ((mem_powersetIn hcb).mp (apply_mem_codomain hCf hm)).2
        have ⟨_, _, hBmW⟩ := hasEval_cantor_lift hVW hAm hBm
        have hsliceW : IsSliceCode W S m (apply C_seq m) := fun w _ ↦ by
          by_cases hw : w ∈ codeBase (zfNat n)
          · by_cases hv : w ∈ V
            · exact isSliceCode_flattenCodeSeq hCf hm w hv
            · exact ⟨fun h ↦ (hv (TransitiveModel.trans hAm h)).elim,
                fun h ↦ (hv (TransitiveModel.trans
                  (TransitiveModel.trans (TransitiveModel.trans hSm h)
                    (by unfold ZFSet.pair
                        exact ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)))
                  (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)))).elim⟩
          · exact ⟨fun h ↦ (hw (hAsub h)).elim,
              fun h ↦ (hw (ZFSet.pair_mem_prod.mp (hSsub h)).2).elim⟩
        constructor
        · intro hev
          exact ⟨_, hVW hAm, hsliceW, (boolEval_iff_evalCodeOn hBmW hx).mpr hev⟩
        · rintro ⟨C, hCm, hCsl, hbc⟩
          rw [sliceCode_eq hCm (hVW hAm) hCsl hsliceW] at hbc
          exact (boolEval_iff_evalCodeOn hBmW hx).mp hbc
  rw [hU]; unfold familyLift
  ext z
  simp only [ZFSet.mem_pairSep]
  exact exists_congr fun t ↦ and_congr_right fun ht ↦
    exists_congr fun U ↦ and_congr_right fun _ ↦
      and_congr_right fun _ ↦ by rw [hpair_eq t ht]

end TopologyByExample.Forcing.CaptureTheta
