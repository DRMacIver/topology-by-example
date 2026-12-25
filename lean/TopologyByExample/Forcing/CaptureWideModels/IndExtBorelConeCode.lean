/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.IndExtBorelCodeRec
public import TopologyByExample.Forcing.CaptureWideModels.IndExtBorelExt

/-!
# `H_θ` membership and cone-condition reading into `N₀`

Completes the Case 2 Borel-cone code reading pipeline using `IndExtBorelCodeRec`:

1. `readMemTable_mem_and_eval` (`readMemTable` membership, `IsFunc`, `HasEval`, and
   outer-model `evalCodeOn` soundness).
2. `CodeHIdx` and `ht_isUnionOfPairSep_iff` (shared `H_θ` combinator for all
   `unionCode n (pairSep ... ω ...)` operators).
3. `ht_isReadMemEntry_iff`, `ht_isLeafStepCode_iff`, `ht_isNegStepCode_iff`,
   `ht_isUnStepCode_iff`, `ht_isBorelRecTable_iff`.
4. `readMemTable_mem_N0` and `borelRecTable_mem_N0`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CaptureVertices CaptureTraces CaptureStart CapturePatterns
open CaptureWide CaptureIteration CaptureIteration.Plan CaptureTheta CaptureFan
open CaptureBorelStep TagPartition Forcing
open TopologyByExample.Forcing.Tools (HThetaFormula HThetaTerm elem_witness_of_HTheta)

/-! ### 1. `readMemTable_mem_and_eval` -/

/-- `readMemTable` membership, `IsFunc`, `HasEval`, and outer-model `evalCodeOn`
characterization for every `u ∈ U`. -/
theorem readMemTable_mem_and_eval {W : Set ZFSet.{u}} [TransitiveModel W] {l m : ℕ}
    (hlm : 0 < l + m) {B G_val e_raw U : ZFSet.{u}}
    (hBm : B ∈ W) (hGm : G_val ∈ W) (her_m : e_raw ∈ W) (hUm : U ∈ W)
    (hGq_ev : ∀ q ∈ B,
      let Cq := ZFSet.sep (fun w ↦ ZFSet.pair q w ∈ G_val) (codeBase (zfNat m))
      Cq ∈ W ∧ ∃ A ∈ W, HasEval W (cantorRealsIn W) (zfNat m) Cq A) :
    let R := readMemTable W l m B G_val e_raw U
    R ∈ W ∧
    ZFSet.IsFunc U (powersetIn W (codeBase (zfNat (l + m)))) R ∧
    (∀ u ∈ U, apply R u = readMemEntry W l m B G_val e_raw u) ∧
    (∀ u ∈ U, apply R u ∈ W ∧
      ∃ A ∈ W, HasEval W (cantorRealsIn W) (zfNat (l + m)) (apply R u) A) ∧
    ∀ (W' : Set ZFSet.{u}) [TransitiveModel W'], W ⊆ W' →
      ∀ u ∈ U,
      ∀ z ∈ tuples W' (cantorRealsIn W') (zfNat l),
      ∀ x ∈ tuples W' (cantorRealsIn W') (zfNat m),
        evalCodeOn W' (l + m) (apply R u) (concatTuple l m z x) ↔
          ∃ k ∈ ZFSet.omega.{u}, ∃ q ∈ B, apply e_raw k = ZFSet.pair u q ∧
            evalCodeOn W' m (ZFSet.sep (fun w ↦ ZFSet.pair q w ∈ G_val)
              (codeBase (zfNat m))) x := by
  let n := l + m
  let P := powersetIn W (codeBase (zfNat n))
  let R := readMemTable W l m B G_val e_raw U
  have hcb_m : codeBase.{u} (zfNat n) ∈ W :=
    codeBase_mem (TransitiveModel.trans (M := W) omega_mem (zfNat_mem_omega n))
  have hcbm_m : codeBase.{u} (zfNat m) ∈ W :=
    codeBase_mem (TransitiveModel.trans (M := W) omega_mem (zfNat_mem_omega m))
  have hPm : P ∈ W := powersetIn_mem hcb_m
  have hRm : R ∈ W := by
    have _ := hBm; have _ := hGm; have _ := her_m; have _ := hUm; have _ := hPm
    have _ : ZFSet.omega.{u} ∈ W := omega_mem
    have _ : emptyCode W n ∈ W := emptyCode_mem n
    have _ : codeBase.{u} (zfNat m) ∈ W := hcbm_m
    have hdu := def_unionCode_cr (W := W) n
    have hdp := def_eq_padLeftCode (V := W) l m
    have her_d : Definable2 W fun y k ↦ y = apply e_raw k := by zfdef [def_app, app_mem]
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
    have h1d : Definable3 W fun u k C ↦
        ∃ q ∈ B, ∃ v ∈ W, v = apply e_raw k ∧ v = ZFSet.pair u q ∧
        ∃ Cq ∈ W, Cq = ZFSet.sep (fun w ↦ ZFSet.pair q w ∈ G_val) (codeBase (zfNat m)) ∧
          C = padLeftCode l m Cq := by zfdef [her_d, hdp, hsep_d]
    have h2d : Definable3 W fun u k C ↦
        (∀ q ∈ B, ∃ v ∈ W, v = apply e_raw k ∧ v ≠ ZFSet.pair u q) ∧ C = emptyCode W n := by
      zfdef [her_d]
    have hgd : Definable2 W fun u g ↦
        (∀ z ∈ g, ∃ k ∈ ZFSet.omega.{u}, ∃ C ∈ P, z = ZFSet.pair k C ∧
          ((∃ q ∈ B, ∃ v ∈ W, v = apply e_raw k ∧ v = ZFSet.pair u q ∧
              ∃ Cq ∈ W, Cq = ZFSet.sep (fun w ↦ ZFSet.pair q w ∈ G_val) (codeBase (zfNat m)) ∧
                C = padLeftCode l m Cq) ∨
           ((∀ q ∈ B, ∃ v ∈ W, v = apply e_raw k ∧ v ≠ ZFSet.pair u q) ∧
              C = emptyCode W n))) ∧
        (∀ k ∈ ZFSet.omega.{u}, ∀ C ∈ P,
          ((∃ q ∈ B, ∃ v ∈ W, v = apply e_raw k ∧ v = ZFSet.pair u q ∧
              ∃ Cq ∈ W, Cq = ZFSet.sep (fun w ↦ ZFSet.pair q w ∈ G_val) (codeBase (zfNat m)) ∧
                C = padLeftCode l m Cq) ∨
           ((∀ q ∈ B, ∃ v ∈ W, v = apply e_raw k ∧ v ≠ ZFSet.pair u q) ∧
              C = emptyCode W n)) →
          ZFSet.pair k C ∈ g) := by zfdef [h1d, h2d]
    have hd : Definable2 W fun u C ↦ u ∈ U ∧ ∃ g ∈ W,
        ((∀ z ∈ g, ∃ k ∈ ZFSet.omega.{u}, ∃ C' ∈ P, z = ZFSet.pair k C' ∧
            ((∃ q ∈ B, ∃ v ∈ W, v = apply e_raw k ∧ v = ZFSet.pair u q ∧
                ∃ Cq ∈ W, Cq = ZFSet.sep (fun w ↦ ZFSet.pair q w ∈ G_val) (codeBase (zfNat m)) ∧
                  C' = padLeftCode l m Cq) ∨
             ((∀ q ∈ B, ∃ v ∈ W, v = apply e_raw k ∧ v ≠ ZFSet.pair u q) ∧
                C' = emptyCode W n))) ∧
          (∀ k ∈ ZFSet.omega.{u}, ∀ C' ∈ P,
            ((∃ q ∈ B, ∃ v ∈ W, v = apply e_raw k ∧ v = ZFSet.pair u q ∧
                ∃ Cq ∈ W, Cq = ZFSet.sep (fun w ↦ ZFSet.pair q w ∈ G_val) (codeBase (zfNat m)) ∧
                  C' = padLeftCode l m Cq) ∨
             ((∀ q ∈ B, ∃ v ∈ W, v = apply e_raw k ∧ v ≠ ZFSet.pair u q) ∧
                C' = emptyCode W n)) →
            ZFSet.pair k C' ∈ g)) ∧
        C = unionCode n g := by zfdef [hgd, hdu]
    have heq : R = ZFSet.pairSep (fun u C ↦ u ∈ U ∧ C = readMemEntry W l m B G_val e_raw u)
        U P := by
      ext z; simp only [R, readMemTable, ZFSet.mem_pairSep]
      exact exists_congr fun u ↦ and_congr_right fun hu ↦
        exists_congr fun C ↦ and_congr_right fun _ ↦
        and_congr_right fun _ ↦ ⟨fun h ↦ ⟨hu, h⟩, (·.2)⟩
    rw [heq]
    refine pairSep_mem (hd.of_iff fun τ hτ ↦ and_congr_right fun _ ↦ ?_) hUm hPm
    let g0 := ZFSet.pairSep (fun k C' ↦
        (∃ q ∈ B, apply e_raw k = ZFSet.pair (τ 0) q ∧
          C' = padLeftCode l m (ZFSet.sep (fun w ↦ ZFSet.pair q w ∈ G_val)
            (codeBase (zfNat m)))) ∨
        ((∀ q ∈ B, apply e_raw k ≠ ZFSet.pair (τ 0) q) ∧ C' = emptyCode W n))
      ZFSet.omega.{u} P
    have hbi : ∀ k ∈ ZFSet.omega.{u}, ∀ C',
        ((∃ q ∈ B, ∃ v ∈ W, v = apply e_raw k ∧ v = ZFSet.pair (τ 0) q ∧
            ∃ Cq ∈ W, Cq = ZFSet.sep (fun w ↦ ZFSet.pair q w ∈ G_val) (codeBase (zfNat m)) ∧
              C' = padLeftCode l m Cq) ∨
         ((∀ q ∈ B, ∃ v ∈ W, v = apply e_raw k ∧ v ≠ ZFSet.pair (τ 0) q) ∧
            C' = emptyCode W n)) ↔
        ((∃ q ∈ B, apply e_raw k = ZFSet.pair (τ 0) q ∧
            C' = padLeftCode l m (ZFSet.sep (fun w ↦ ZFSet.pair q w ∈ G_val)
              (codeBase (zfNat m)))) ∨
         ((∀ q ∈ B, apply e_raw k ≠ ZFSet.pair (τ 0) q) ∧ C' = emptyCode W n)) := fun k hk _ ↦
      or_congr
        (exists_congr fun q ↦ and_congr_right fun hq ↦
          ⟨fun ⟨_, _, rfl, he, _, _, hCq, hC⟩ ↦ ⟨he, hCq ▸ hC⟩,
           fun ⟨he, hC⟩ ↦ ⟨_, apply_mem her_m (TransitiveModel.trans (M := W) omega_mem hk),
             rfl, he, _, (hGq_ev q hq).1, rfl, hC⟩⟩)
        (and_congr_left fun _ ↦
          ⟨fun h q hq ↦ let ⟨_, _, rfl, hne⟩ := h q hq; hne,
           fun h q hq ↦ ⟨_, apply_mem her_m (TransitiveModel.trans (M := W) omega_mem hk),
             rfl, h q hq⟩⟩)
    have hg0_m : g0 ∈ W := by
      have _ : τ 0 ∈ W := hτ 0
      have h1' : Definable2 W fun k C' ↦ k ∈ ZFSet.omega.{u} ∧
          ∃ q ∈ B, ∃ v ∈ W, v = apply e_raw k ∧ v = ZFSet.pair (τ 0) q ∧
          ∃ Cq ∈ W, Cq = ZFSet.sep (fun w ↦ ZFSet.pair q w ∈ G_val) (codeBase (zfNat m)) ∧
            C' = padLeftCode l m Cq := by zfdef [her_d, hdp, hsep_d]
      have h2' : Definable2 W fun k C' ↦ k ∈ ZFSet.omega.{u} ∧
          (∀ q ∈ B, ∃ v ∈ W, v = apply e_raw k ∧ v ≠ ZFSet.pair (τ 0) q) ∧
            C' = emptyCode W n := by zfdef [her_d]
      have hg_eq : g0 = ZFSet.pairSep (fun k C' ↦ k ∈ ZFSet.omega.{u} ∧
          ((∃ q ∈ B, apply e_raw k = ZFSet.pair (τ 0) q ∧
              C' = padLeftCode l m (ZFSet.sep (fun w ↦ ZFSet.pair q w ∈ G_val)
                (codeBase (zfNat m)))) ∨
           ((∀ q ∈ B, apply e_raw k ≠ ZFSet.pair (τ 0) q) ∧ C' = emptyCode W n)))
        ZFSet.omega.{u} P := by
        ext z; rw [ZFSet.mem_pairSep, ZFSet.mem_pairSep]
        exact exists_congr fun k ↦ and_congr_right fun hk ↦
          exists_congr fun C' ↦ and_congr_right fun _ ↦
          and_congr_right fun _ ↦ ⟨fun h ↦ ⟨hk, h⟩, (·.2)⟩
      rw [hg_eq]; exact pairSep_mem ((h1'.or h2').of_iff fun σ _ ↦ by
        constructor
        · rintro (⟨hk, h⟩ | ⟨hk, h⟩)
          · exact ⟨hk, (hbi (σ 0) hk (σ 1)).mp (.inl h)⟩
          · exact ⟨hk, (hbi (σ 0) hk (σ 1)).mp (.inr h)⟩
        · rintro ⟨hk, h⟩
          exact ((hbi (σ 0) hk (σ 1)).mpr h).elim (fun h1 ↦ .inl ⟨hk, h1⟩)
            (fun h2 ↦ .inr ⟨hk, h2⟩)) omega_mem hPm
    constructor
    · rintro ⟨g, _, ⟨h1, h2⟩, hC⟩
      have he : g = g0 := ZFSet.ext fun z ↦
        ⟨fun hz ↦ by
          obtain ⟨k, hk, C', hCp, rfl, hb⟩ := h1 z hz
          exact Filling.pair_mem_pairSep.mpr ⟨hk, hCp, (hbi k hk C').mp hb⟩,
         fun hz ↦ by
          obtain ⟨k, hk, C', hCp, rfl, hb⟩ := ZFSet.mem_pairSep.mp hz
          exact h2 k hk C' hCp ((hbi k hk C').mpr hb)⟩
      exact hC.trans (by unfold readMemEntry; rw [he])
    · intro hC
      exact ⟨g0, hg0_m,
        ⟨fun z hz ↦ by
          obtain ⟨k, hk, C', hCp, rfl, hb⟩ := ZFSet.mem_pairSep.mp hz
          exact ⟨k, hk, C', hCp, rfl, (hbi k hk C').mpr hb⟩,
         fun k hk C' hCp hb ↦ Filling.pair_mem_pairSep.mpr ⟨hk, hCp, (hbi k hk C').mp hb⟩⟩, hC⟩
  have hRf : ZFSet.IsFunc U P R := ⟨Filling.pairSep_subset, fun u hu ↦ by
    have hme := hasEval_readMemEntry hlm hBm hGm her_m (TransitiveModel.trans hUm hu) hGq_ev
    exact ⟨readMemEntry W l m B G_val e_raw u,
      Filling.pair_mem_pairSep.mpr ⟨hu, (mem_powersetIn hcb_m).mpr ⟨hme.1, readMemEntry_sub⟩, rfl⟩,
      fun _ hC' ↦ (Filling.pair_mem_pairSep.mp hC').2.2⟩⟩
  have hRapp : ∀ u ∈ U, apply R u = readMemEntry W l m B G_val e_raw u := fun u hu ↦
    apply_eq_of_mem (isFunction_of_isFunc hRf) (Filling.pair_mem_pairSep.mpr
      ⟨hu, (mem_powersetIn hcb_m).mpr
        ⟨(hasEval_readMemEntry hlm hBm hGm her_m (TransitiveModel.trans hUm hu) hGq_ev).1,
         readMemEntry_sub⟩, rfl⟩)
  refine ⟨hRm, hRf, hRapp, fun u hu ↦ ?_, fun W' _ hWW' u hu z hz x hx ↦ ?_⟩
  · rw [hRapp u hu]
    have hme := hasEval_readMemEntry hlm hBm hGm her_m (TransitiveModel.trans hUm hu) hGq_ev
    exact ⟨hme.1, hme.2.1⟩
  · rw [hRapp u hu]
    exact (hasEval_readMemEntry hlm hBm hGm her_m (TransitiveModel.trans hUm hu) hGq_ev).2.2
      W' hWW' z hz x hx

/-! ### 2. Shared `H_θ` combinators for `unionCode n (pairSep ... ω ...)` -/

/-- Relativize a `ZFFormula` to the set stored at variable index `h`. -/
private def relH (h : ℕ) : ZFFormula → ZFFormula
  | .mem i j => .mem i j
  | .eq i j => .eq i j
  | .not φ => .not (relH h φ)
  | .and φ ψ => .and (relH h φ) (relH h ψ)
  | .ex φ => .ex (.and (.mem 0 (h + 1)) (relH (h + 1) φ))

/-- `Realize W (relH h φ) ρ ↔ Realize { z | z ∈ ρ h } φ ρ` when `ρ h ⊆ W`. -/
private theorem realize_relH {W : Set ZFSet.{u}} {H : ZFSet.{u}}
    (hsub : ∀ z ∈ H, z ∈ W) (φ : ZFFormula) (h : ℕ) (ρ : ℕ → ZFSet.{u})
    (hρ : ρ h = H) :
    Realize W (relH h φ) ρ ↔ Realize { z | z ∈ H } φ ρ := by
  induction φ generalizing h ρ with
  | mem i j => exact Iff.rfl
  | eq i j => exact Iff.rfl
  | not φ ih => exact not_congr (ih h ρ hρ)
  | and φ ψ ih₁ ih₂ => exact and_congr (ih₁ h ρ hρ) (ih₂ h ρ hρ)
  | ex φ ih =>
    simp only [relH, realize_ex, realize_and, realize_mem, envCons_zero, envCons_succ,
      Set.mem_ofPred_eq]
    constructor
    · rintro ⟨x, _, hxH, hrel⟩
      exact ⟨x, hρ ▸ hxH, (ih (h + 1) (envCons x ρ) hρ).mp hrel⟩
    · rintro ⟨x, hxH, hrel⟩
      exact ⟨x, hsub x hxH, hρ ▸ hxH, (ih (h + 1) (envCons x ρ) hρ).mpr hrel⟩

/-- Helper: every `D ⊆ codeBase (zfNat n)` in `W` belongs to `heredCardLtIn W θ`. -/
theorem codeSub_mem_H {W : Set ZFSet.{u}} [TransitiveModel W] {θ D : ZFSet.{u}} {n : ℕ}
    (hθW : θ ∈ W) (hθReg : IsRegularCardinalIn W θ) (hωθ : ZFSet.omega.{u} ∈ θ)
    (hDm : D ∈ W) (hDs : D ⊆ codeBase (zfNat n)) :
    D ∈ heredCardLtIn W θ :=
  subset_mem_heredCardLtIn_of_mem hθW hθReg.1 hDm (codeBase_mem_H_cr hθW hθReg hωθ n) hDs

/-- Bundled indices of the constant parameters used by all `HThetaFormula` characterizations
of Borel evaluation code recursion. -/
structure CodeHIdx where
  /-- Index of `ZFSet.omega`. -/
  iω : ℕ
  /-- Index of `zfNat 0`. -/
  i0 : ℕ
  /-- Index of `zfNat 1`. -/
  i1 : ℕ
  /-- Index of `zfNat 2`. -/
  i2 : ℕ
  /-- Index of `finSeqs ZFSet.omega`. -/
  ifsq : ℕ
  /-- Index of `zfNat l`. -/
  izl : ℕ
  /-- Index of `zfNat m`. -/
  izm : ℕ
  /-- Index of `codeLabel (zfNat l)`. -/
  icll : ℕ
  /-- Index of `codeLabel (zfNat m)`. -/
  iclm : ℕ
  /-- Index of `shiftIdxMap l m`. -/
  ish : ℕ
  /-- Index of `codeBase (zfNat (l + m))`. -/
  icbn : ℕ
  /-- Index of `codeBase (zfNat m)`. -/
  icbm : ℕ

/-- Shift every constant index by `d` (when binding `d` variables in front of `ρ`). -/
def CodeHIdx.shift (c : CodeHIdx) (d : ℕ) : CodeHIdx where
  iω := c.iω + d
  i0 := c.i0 + d
  i1 := c.i1 + d
  i2 := c.i2 + d
  ifsq := c.ifsq + d
  izl := c.izl + d
  izm := c.izm + d
  icll := c.icll + d
  iclm := c.iclm + d
  ish := c.ish + d
  icbn := c.icbn + d
  icbm := c.icbm + d

/-- Semantic invariant asserting `ρ` stores the exact standard constants at `c`. -/
structure CodeHIdx.Valid (c : CodeHIdx) (l m : ℕ) (ρ : ℕ → ZFSet.{u}) : Prop where
  /-- `ρ c.iω = ZFSet.omega`. -/
  hω : ρ c.iω = ZFSet.omega.{u}
  /-- `ρ c.i0 = zfNat 0`. -/
  h0 : ρ c.i0 = zfNat 0
  /-- `ρ c.i1 = zfNat 1`. -/
  h1 : ρ c.i1 = zfNat 1
  /-- `ρ c.i2 = zfNat 2`. -/
  h2 : ρ c.i2 = zfNat 2
  /-- `ρ c.ifsq = finSeqs ZFSet.omega`. -/
  hfs : ρ c.ifsq = finSeqs ZFSet.omega.{u}
  /-- `ρ c.izl = zfNat l`. -/
  hl : ρ c.izl = zfNat l
  /-- `ρ c.izm = zfNat m`. -/
  hm : ρ c.izm = zfNat m
  /-- `ρ c.icll = codeLabel (zfNat l)`. -/
  hcll : ρ c.icll = codeLabel (zfNat l)
  /-- `ρ c.iclm = codeLabel (zfNat m)`. -/
  hclm : ρ c.iclm = codeLabel (zfNat m)
  /-- `ρ c.ish = shiftIdxMap l m`. -/
  hsh : ρ c.ish = shiftIdxMap l m
  /-- `ρ c.icbn = codeBase (zfNat (l + m))`. -/
  hcbn : ρ c.icbn = codeBase (zfNat (l + m))
  /-- `ρ c.icbm = codeBase (zfNat m)`. -/
  hcbm : ρ c.icbm = codeBase (zfNat m)

set_option linter.longDeclaration false in
/-- Shared `HThetaFormula` asserting `ρ iout = unionCode (l + m) g` where `g` is the
unique function `ω → {D ∈ W | D ⊆ codeBase (zfNat (l + m))}` defined by `P` under a guard `G`. -/
theorem ht_isUnionOfPairSep_iff' {W : Set ZFSet.{u}} [TransitiveModel W] {θ : ZFSet.{u}}
    (hθW : θ ∈ W) (hθReg : IsRegularCardinalIn W θ) (hωθ : ZFSet.omega.{u} ∈ θ)
    {l m : ℕ} (c : CodeHIdx) (iout : ℕ)
    (G : (ℕ → ZFSet.{u}) → Prop)
    (P : (ℕ → ZFSet.{u}) → ZFSet.{u} → ZFSet.{u} → Prop)
    (φP : ZFFormula)
    (hφP : ∀ ρ : ℕ → ZFSet.{u}, (∀ i, ρ i ∈ heredCardLtIn W θ) → c.Valid l m ρ → G ρ →
      ∀ k ∈ ZFSet.omega.{u}, ∀ D ∈ heredCardLtIn W θ, D ⊆ codeBase (zfNat (l + m)) →
        (Realize { z | z ∈ heredCardLtIn W θ } φP (envCons D (envCons k ρ)) ↔ P ρ k D))
    (hP_ex : ∀ ρ : ℕ → ZFSet.{u}, (∀ i, ρ i ∈ heredCardLtIn W θ) → c.Valid l m ρ → G ρ →
      ∀ k ∈ ZFSet.omega.{u}, ∃ D ∈ W, D ⊆ codeBase (zfNat (l + m)) ∧ P ρ k D ∧
        ∀ D', D' ⊆ codeBase (zfNat (l + m)) → P ρ k D' → D' = D) :
    ∃ φ : ZFFormula, ∀ ρ : ℕ → ZFSet.{u}, (∀ i, ρ i ∈ heredCardLtIn W θ) → c.Valid l m ρ → G ρ →
      (Realize { z | z ∈ heredCardLtIn W θ } φ ρ ↔
        ρ iout = unionCode (l + m) (ZFSet.pairSep (P ρ)
          ZFSet.omega.{u} (powersetIn W (codeBase (zfNat (l + m)))))) := by
  let n := l + m
  have hH := heredCardLtIn_isTransitive hθW hθReg.1
  have hHW : ∀ x ∈ heredCardLtIn W θ, x ∈ W := fun _ hx ↦
    ((mem_heredCardLtIn hθW hθReg.1).mp hx).1
  have hcb_m : codeBase.{u} (zfNat n) ∈ W :=
    codeBase_mem (TransitiveModel.trans (M := W) omega_mem (zfNat_mem_omega n))
  have hωH : ZFSet.omega.{u} ∈ heredCardLtIn W θ := omega_mem_heredCardLtIn hθW hθReg.1 hωθ
  have hH_m : heredCardLtIn W θ ∈ W := heredCardLtIn_mem hθW
  obtain ⟨φu, hφu⟩ := ht_isUnionCode_iff hθW hθReg hωθ n (iout + 1) 0
    (c.iω + 1) (c.i0 + 1) (c.i1 + 1) (c.ifsq + 1)
  have hspec : HThetaFormula W θ fun σ ↦
      (∀ z ∈ σ 0, ∃ k ∈ σ (c.iω + 1), ∃ D ∈ heredCardLtIn W θ,
        z = ZFSet.pair k D ∧ D ⊆ σ (c.icbn + 1) ∧
        Realize { z | z ∈ heredCardLtIn W θ } φP
          (envCons D (envCons k (fun i ↦ σ (i + 1))))) ∧
      (∀ k ∈ σ (c.iω + 1), ∀ D ∈ heredCardLtIn W θ, D ⊆ σ (c.icbn + 1) →
        Realize { z | z ∈ heredCardLtIn W θ } φP
          (envCons D (envCons k (fun i ↦ σ (i + 1)))) →
        ZFSet.pair k D ∈ σ 0) := by
    let hsub : ∀ i j, HThetaFormula W θ fun τ ↦ τ i ⊆ τ j := fun i j ↦
      (HThetaFormula.all ((HThetaFormula.mem (.var 0) (.var (i + 1))).imp
        (HThetaFormula.mem (.var 0) (.var (j + 1))))).of_iff fun τ hτ ↦
        ⟨fun h x hx ↦ h x (hH _ (hτ i) hx) hx, fun h x _ hx ↦ h hx⟩
    let φP_ha : ZFFormula := φP.reindex fun | 0 => 0 | 1 => 1 | i + 2 => i + 4
    let φP_hb : ZFFormula := φP.reindex fun | 0 => 0 | 1 => 1 | i + 2 => i + 3
    have ha : HThetaFormula W θ fun σ ↦
        ∀ z ∈ σ 0, ∃ k ∈ σ (c.iω + 1), ∃ D ∈ heredCardLtIn W θ,
          z = ZFSet.pair k D ∧ D ⊆ σ (c.icbn + 1) ∧
          Realize { z | z ∈ heredCardLtIn W θ } φP
            (envCons D (envCons k (fun i ↦ σ (i + 1)))) :=
      (HThetaFormula.all ((HThetaFormula.mem (.var 0) (.var 1)).imp
        (HThetaFormula.ex ((HThetaFormula.mem (.var 0) (.var (c.iω + 3))).and
          (HThetaFormula.ex
            ((HThetaFormula.eq (.var 2)
                (HThetaTerm.pair hθW hθReg hωθ (.var 1) (.var 0))).and
             ((hsub 0 (c.icbn + 4)).and
              ⟨φP_ha, fun _ _ ↦ Iff.rfl⟩))))))).of_iff fun σ hσ ↦ by
        simp only [envCons_zero, envCons_succ, φP_ha, realize_reindex]
        have hren : ∀ z k D : ZFSet.{u},
            (envCons D (envCons k (envCons z σ)) ∘
                fun x ↦ match x with | 0 => 0 | 1 => 1 | i + 2 => i + 4) =
              envCons D (envCons k (fun i ↦ σ (i + 1))) := fun _ _ _ ↦
          funext fun i ↦ by rcases i with _ | _ | j <;> simp [envCons_zero, envCons_succ]
        exact ⟨fun h z hz ↦ by
            obtain ⟨k, _, hk, D, hDH, he, hDs, hfr⟩ := h z (hH _ (hσ 0) hz) hz
            rw [hren] at hfr
            exact ⟨k, hk, D, hDH, he, hDs, hfr⟩,
          fun h z _ hz ↦ by
            obtain ⟨k, hk, D, hDH, he, hDs, hfr⟩ := h z hz
            exact ⟨k, hH _ (hσ (c.iω + 1)) hk, hk, D, hDH, he, hDs, by rwa [hren]⟩⟩
    have hb : HThetaFormula W θ fun σ ↦
        ∀ k ∈ σ (c.iω + 1), ∀ D ∈ heredCardLtIn W θ, D ⊆ σ (c.icbn + 1) →
          Realize { z | z ∈ heredCardLtIn W θ } φP
            (envCons D (envCons k (fun i ↦ σ (i + 1)))) →
          ZFSet.pair k D ∈ σ 0 :=
      (HThetaFormula.all ((HThetaFormula.mem (.var 0) (.var (c.iω + 2))).imp
        (HThetaFormula.all ((hsub 0 (c.icbn + 3)).imp
          ((⟨φP_hb, fun _ _ ↦ Iff.rfl⟩ : HThetaFormula W θ _).imp
            (HThetaFormula.mem
              (HThetaTerm.pair hθW hθReg hωθ (.var 1) (.var 0)) (.var 2))))))).of_iff fun σ hσ ↦ by
        simp only [envCons_zero, envCons_succ, φP_hb, realize_reindex]
        have hren : ∀ k D : ZFSet.{u},
            (envCons D (envCons k σ) ∘
                fun x ↦ match x with | 0 => 0 | 1 => 1 | i + 2 => i + 3) =
              envCons D (envCons k (fun i ↦ σ (i + 1))) := fun _ _ ↦
          funext fun i ↦ by rcases i with _ | _ | j <;> simp [envCons_zero, envCons_succ]
        exact ⟨fun h k hk D hDH hDs hfr ↦
            h k (hH _ (hσ (c.iω + 1)) hk) hk D hDH hDs (by rwa [hren]),
          fun h k _ hk D hDH hDs hfr ↦ by
            rw [hren] at hfr; exact h k hk D hDH hDs hfr⟩
    exact ha.and hb
  obtain ⟨φs, hφs⟩ := hspec
  let φ : ZFFormula := .ex (.and φs φu)
  refine ⟨φ, fun ρ hρ hc hG ↦ ?_⟩
  let g0 := ZFSet.pairSep (P ρ) ZFSet.omega.{u} (powersetIn W (codeBase (zfNat n)))
  have hg0_eq_mem : ∀ z, z ∈ g0 ↔
      ∃ k ∈ ZFSet.omega.{u}, ∃ D ∈ heredCardLtIn W θ,
        z = ZFSet.pair k D ∧ D ⊆ codeBase (zfNat n) ∧ P ρ k D := fun z ↦ by
    rw [ZFSet.mem_pairSep]
    refine exists_congr fun k ↦ and_congr_right fun _ ↦
      exists_congr fun D ↦ ⟨fun ⟨hDp, hz, hP⟩ ↦ by
        obtain ⟨hDm, hDs⟩ := (mem_powersetIn hcb_m).mp hDp
        exact ⟨codeSub_mem_H hθW hθReg hωθ hDm hDs, hz, hDs, hP⟩,
       fun ⟨hDH, hz, hDs, hP⟩ ↦
        ⟨(mem_powersetIn hcb_m).mpr ⟨hHW _ hDH, hDs⟩, hz, hP⟩⟩
  have hg0_f : ZFSet.IsFunc ZFSet.omega.{u} (heredCardLtIn W θ) g0 :=
    ⟨fun z hz ↦ by
      obtain ⟨k, hk, D, hDH, rfl, _, _⟩ := (hg0_eq_mem z).mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨hk, hDH⟩,
     fun k hk ↦ by
      obtain ⟨D, hDm, hDs, hP, huniq⟩ := hP_ex ρ hρ hc hG k hk
      refine ⟨D, (hg0_eq_mem _).mpr ⟨k, hk, D, codeSub_mem_H hθW hθReg hωθ hDm hDs, rfl, hDs, hP⟩,
        fun D' hD' ↦ ?_⟩
      obtain ⟨k', _, D'', _, he, hD's, hP'⟩ := (hg0_eq_mem _).mp hD'
      obtain ⟨hk_eq, hD_eq⟩ := ZFSet.pair_inj.mp he
      exact huniq D' (hD_eq ▸ hD's) (hk_eq ▸ hD_eq ▸ hP')⟩
  have hg0_sub : ∀ k ∈ ZFSet.omega.{u}, apply g0 k ⊆ codeBase (zfNat n) := fun k hk ↦ by
    obtain ⟨D, hDm, _⟩ := hg0_f.2 k hk
    have happ := apply_eq_of_mem (isFunction_of_isFunc hg0_f) hDm
    obtain ⟨_, _, _, _, he, hDs, _⟩ := (hg0_eq_mem _).mp hDm
    exact happ ▸ (ZFSet.pair_inj.mp he).2 ▸ hDs
  have hg0_m : g0 ∈ W := by
    let φpair : ZFFormula :=
      .not (.ex (.not (.iff (.mem 0 3)
        (.or (.not (.ex (.not (.iff (.mem 0 1) (.eq 0 3)))))
          (.not (.ex (.not (.iff (.mem 0 1) (.or (.eq 0 3) (.eq 0 2))))))))))
    have hφpair_iff : ∀ τ : ℕ → ZFSet.{u}, (∀ i, τ i ∈ W) →
        (Realize W φpair τ ↔ τ 2 = ZFSet.pair (τ 1) (τ 0)) := fun τ hτ ↦ by
      simp only [φpair, realize_not, realize_ex, realize_iff, realize_mem, realize_or,
        realize_eq, envCons_zero, envCons_succ]
      push Not
      constructor
      · intro h
        refine ZFSet.ext fun u ↦ ?_
        by_cases hu : u ∈ W
        · rw [h u hu, ZFSet.pair, ZFSet.mem_insert_iff, ZFSet.mem_singleton]
          exact or_congr
            ⟨fun h1 ↦ ZFSet.ext fun v ↦
                ⟨fun hv ↦ ZFSet.mem_singleton.mpr ((h1 v (TransitiveModel.trans hu hv)).mp hv),
                 fun hv ↦ (h1 v (ZFSet.mem_singleton.mp hv ▸ hτ 1)).mpr
                   (ZFSet.mem_singleton.mp hv)⟩,
             fun h1 v _ ↦ by rw [h1, ZFSet.mem_singleton]⟩
            ⟨fun h2 ↦ ZFSet.ext fun v ↦
                ⟨fun hv ↦ ZFSet.mem_insert_iff.mpr
                   (((h2 v (TransitiveModel.trans hu hv)).mp hv).imp id ZFSet.mem_singleton.mpr),
                 fun hv ↦ by
                   rcases ZFSet.mem_insert_iff.mp hv with rfl | hv'
                   · exact (h2 (τ 1) (hτ 1)).mpr (.inl rfl)
                   · rw [ZFSet.mem_singleton.mp hv']; exact (h2 (τ 0) (hτ 0)).mpr (.inr rfl)⟩,
             fun h2 v _ ↦ by rw [h2, ZFSet.mem_insert_iff, ZFSet.mem_singleton]⟩
        · exact ⟨fun h' ↦ (hu (TransitiveModel.trans (hτ 2) h')).elim,
            fun h' ↦ (hu (TransitiveModel.trans (pair_mem (hτ 1) (hτ 0)) h')).elim⟩
      · intro he u hu
        rw [he, ZFSet.pair, ZFSet.mem_insert_iff, ZFSet.mem_singleton]
        exact or_congr
          ⟨fun h1 v _ ↦ by rw [h1, ZFSet.mem_singleton],
           fun h1 ↦ ZFSet.ext fun v ↦
              ⟨fun hv ↦ ZFSet.mem_singleton.mpr ((h1 v (TransitiveModel.trans hu hv)).mp hv),
               fun hv ↦ (h1 v (ZFSet.mem_singleton.mp hv ▸ hτ 1)).mpr (ZFSet.mem_singleton.mp hv)⟩⟩
          ⟨fun h2 v _ ↦ by rw [h2, ZFSet.mem_insert_iff, ZFSet.mem_singleton],
           fun h2 ↦ ZFSet.ext fun v ↦
              ⟨fun hv ↦ (ZFSet.mem_insert_iff.mpr ((h2 v (TransitiveModel.trans hu hv)).mp hv |>.imp
                  id ZFSet.mem_singleton.mpr)),
               fun hv ↦ by
                 rcases ZFSet.mem_insert_iff.mp hv with rfl | hv'
                 · exact (h2 (τ 1) (hτ 1)).mpr (.inl rfl)
                 · rw [ZFSet.mem_singleton.mp hv']; exact (h2 (τ 0) (hτ 0)).mpr (.inr rfl)⟩⟩
    let φP_sh : ZFFormula := φP.reindex fun | 0 => 0 | 1 => 1 | i + 2 => i + 6
    let φ_sep : ZFFormula :=
      .ex (.and (.mem 0 2) (.ex (.and (.mem 0 3)
        (.and φpair
          (.and (.not (.ex (.and (.mem 0 1) (.not (.mem 0 6)))))
            (relH 3 φP_sh))))))
    let σ : ℕ → ZFSet.{u} :=
      envCons (heredCardLtIn W θ) (envCons ZFSet.omega.{u} (envCons (codeBase (zfNat n)) ρ))
    have hσW : ∀ i, σ i ∈ W := fun i ↦ by
      rcases i with _ | _ | _ | j
      · exact hH_m
      · exact omega_mem
      · exact hcb_m
      · exact hHW _ (hρ j)
    have hsep_eq : g0 = ZFSet.sep (fun z ↦ Realize W φ_sep (envCons z σ))
        (ZFSet.prod ZFSet.omega.{u} (heredCardLtIn W θ)) := by
      ext z
      rw [ZFSet.mem_sep, ZFSet.mem_prod]
      have hbody_iff : ∀ k D,
          Realize W (relH 3 φP_sh) (envCons D (envCons k (envCons z σ))) ↔
            Realize { x | x ∈ heredCardLtIn W θ } φP (envCons D (envCons k ρ)) := fun k D ↦ by
        refine (realize_relH hHW φP_sh 3 (envCons D (envCons k (envCons z σ))) rfl).trans ?_
        rw [realize_reindex]
        refine iff_of_eq (congrArg (Realize { x | x ∈ heredCardLtIn W θ } φP) (funext fun i ↦ ?_))
        rcases i with _ | _ | j <;> simp [envCons_zero, envCons_succ, σ]
      constructor
      · intro hz
        obtain ⟨k, hk, D, hDH, rfl, hDs, hP⟩ := (hg0_eq_mem z).mp hz
        refine ⟨⟨k, hk, D, hDH, rfl⟩, ?_⟩
        simp only [φ_sep, realize_ex, realize_and, realize_mem, realize_not,
          envCons_zero, envCons_succ, σ]
        have hkW : k ∈ W := TransitiveModel.trans (M := W) omega_mem hk
        have hDW : D ∈ W := hHW _ hDH
        have hτW : ∀ i, envCons D (envCons k (envCons (ZFSet.pair k D) σ)) i ∈ W := fun i ↦ by
          rcases i with _ | _ | _ | j
          · exact hDW
          · exact hkW
          · exact pair_mem hkW hDW
          · exact hσW j
        refine ⟨k, hkW, hH _ hωH hk, D, hDW, hDH,
          (hφpair_iff _ hτW).mpr (by simp [envCons_zero, envCons_succ]),
          ?_, (hbody_iff k D).mpr ((hφP ρ hρ hc hG k hk D hDH hDs).mpr hP)⟩
        rintro ⟨w, _, hwD, hwn⟩; exact hwn (hDs hwD)
      · rintro ⟨⟨k0, hk0, D0, hD0H, hze0⟩, hreal⟩
        simp only [φ_sep, realize_ex, realize_and, realize_mem, realize_not,
          envCons_zero, envCons_succ, σ] at hreal
        obtain ⟨k, hkW, hkH, D, hDW, hDH, hpr, hsubD, hP⟩ := hreal
        have hzW : z ∈ W := hze0 ▸ pair_mem (TransitiveModel.trans omega_mem hk0) (hHW _ hD0H)
        have hτW : ∀ i, envCons D (envCons k (envCons z σ)) i ∈ W := fun i ↦ by
          rcases i with _ | _ | _ | j
          · exact hDW
          · exact hkW
          · exact hzW
          · exact hσW j
        have hze : z = ZFSet.pair k D := (hφpair_iff _ hτW).mp hpr
        have hk : k ∈ ZFSet.omega.{u} := (ZFSet.pair_inj.mp (hze.symm.trans hze0)).1 ▸ hk0
        have hDs : D ⊆ codeBase (zfNat n) := fun w hw ↦ by
          by_contra hwn; exact hsubD ⟨w, TransitiveModel.trans hDW hw, hw, hwn⟩
        exact (hg0_eq_mem z).mpr ⟨k, hk, D, hDH, hze, hDs,
          (hφP ρ hρ hc hG k hk D hDH hDs).mp ((hbody_iff k D).mp hP)⟩
    rw [hsep_eq]
    exact TransitiveModel.sep_mem hσW (prod_mem omega_mem hH_m)
  have hg0_H : g0 ∈ heredCardLtIn W θ :=
    func_mem_heredCardLtIn_of_countable hθW hθReg hωθ hωH
      (isCountableIn_omega (M := W)) hg0_m hg0_f
  simp only [φ, realize_ex, realize_and, Set.mem_ofPred_eq]
  constructor
  · rintro ⟨g, hgH, hgs, hgu⟩
    have hσH : ∀ i, envCons g ρ i ∈ heredCardLtIn W θ := fun i ↦ by
      cases i with | zero => exact hgH | succ j => exact hρ j
    obtain ⟨h1, h2⟩ := (hφs (envCons g ρ) hσH).mp hgs
    have hge : g = g0 := ZFSet.ext fun z ↦
      ⟨fun hz ↦ by
        obtain ⟨k, hk, D, hDH, rfl, hDs, hfr⟩ := h1 z hz
        simp only [envCons_succ, hc.hω] at hk
        simp only [envCons_succ, hc.hcbn] at hDs
        exact (hg0_eq_mem _).mpr ⟨k, hk, D, hDH, rfl, hDs,
          (hφP ρ hρ hc hG k hk D hDH hDs).mp (by simpa [envCons_zero, envCons_succ] using hfr)⟩,
       fun hz ↦ by
        obtain ⟨k, hk, D, hDH, rfl, hDs, hP⟩ := (hg0_eq_mem z).mp hz
        exact h2 k (by simpa [envCons_succ, hc.hω] using hk) D hDH
          (by simpa [envCons_succ, hc.hcbn] using hDs)
          (by simpa [envCons_zero, envCons_succ] using (hφP ρ hρ hc hG k hk D hDH hDs).mpr hP)⟩
    subst hge
    exact (hφu (envCons g0 ρ) hσH hc.hω hc.h0 hc.h1 hc.hfs hg0_sub hg0_f).mp hgu
  · intro hout
    have hσH : ∀ i, envCons g0 ρ i ∈ heredCardLtIn W θ := fun i ↦ by
      cases i with | zero => exact hg0_H | succ j => exact hρ j
    refine ⟨g0, hg0_H, (hφs (envCons g0 ρ) hσH).mpr ⟨?_, ?_⟩,
      (hφu (envCons g0 ρ) hσH hc.hω hc.h0 hc.h1 hc.hfs hg0_sub hg0_f).mpr hout⟩
    · intro z hz
      obtain ⟨k, hk, D, hDH, rfl, hDs, hP⟩ := (hg0_eq_mem z).mp hz
      exact ⟨k, by simpa [envCons_succ, hc.hω] using hk, D, hDH, rfl,
        by simpa [envCons_succ, hc.hcbn] using hDs,
        by simpa [envCons_zero, envCons_succ] using (hφP ρ hρ hc hG k hk D hDH hDs).mpr hP⟩
    · intro k hk D hDH hDs hfr
      simp only [envCons_succ, hc.hω] at hk
      simp only [envCons_succ, hc.hcbn] at hDs
      exact (hg0_eq_mem _).mpr ⟨k, hk, D, hDH, rfl, hDs,
        (hφP ρ hρ hc hG k hk D hDH hDs).mp (by simpa [envCons_zero, envCons_succ] using hfr)⟩

/-- Unguarded specialization of `ht_isUnionOfPairSep_iff'`. -/
theorem ht_isUnionOfPairSep_iff {W : Set ZFSet.{u}} [TransitiveModel W] {θ : ZFSet.{u}}
    (hθW : θ ∈ W) (hθReg : IsRegularCardinalIn W θ) (hωθ : ZFSet.omega.{u} ∈ θ)
    {l m : ℕ} (c : CodeHIdx) (iout : ℕ)
    (P : (ℕ → ZFSet.{u}) → ZFSet.{u} → ZFSet.{u} → Prop)
    (φP : ZFFormula)
    (hφP : ∀ ρ : ℕ → ZFSet.{u}, (∀ i, ρ i ∈ heredCardLtIn W θ) → c.Valid l m ρ →
      ∀ k ∈ ZFSet.omega.{u}, ∀ D ∈ heredCardLtIn W θ, D ⊆ codeBase (zfNat (l + m)) →
        (Realize { z | z ∈ heredCardLtIn W θ } φP (envCons D (envCons k ρ)) ↔ P ρ k D))
    (hP_ex : ∀ ρ : ℕ → ZFSet.{u}, (∀ i, ρ i ∈ heredCardLtIn W θ) → c.Valid l m ρ →
      ∀ k ∈ ZFSet.omega.{u}, ∃ D ∈ W, D ⊆ codeBase (zfNat (l + m)) ∧ P ρ k D ∧
        ∀ D', D' ⊆ codeBase (zfNat (l + m)) → P ρ k D' → D' = D) :
    ∃ φ : ZFFormula, ∀ ρ : ℕ → ZFSet.{u}, (∀ i, ρ i ∈ heredCardLtIn W θ) → c.Valid l m ρ →
      (Realize { z | z ∈ heredCardLtIn W θ } φ ρ ↔
        ρ iout = unionCode (l + m) (ZFSet.pairSep (P ρ)
          ZFSet.omega.{u} (powersetIn W (codeBase (zfNat (l + m)))))) := by
  obtain ⟨φ, hφ⟩ := ht_isUnionOfPairSep_iff' hθW hθReg hωθ c iout (fun _ ↦ True) P φP
    (fun ρ hρ hc _ ↦ hφP ρ hρ hc) (fun ρ hρ hc _ ↦ hP_ex ρ hρ hc)
  exact ⟨φ, fun ρ hρ hc ↦ hφ ρ hρ hc trivial⟩

/-! ### 3. `ht_isReadMemEntry_iff` and `ht_isLeafStepCode_iff` -/

/-- `HThetaFormula` asserting `ρ iout = readMemEntry W l m (ρ iB) (ρ iG) (ρ ier) (ρ iu)`. -/
theorem ht_isReadMemEntry_iff {W : Set ZFSet.{u}} [TransitiveModel W] {θ : ZFSet.{u}}
    (hθW : θ ∈ W) (hθReg : IsRegularCardinalIn W θ) (hωθ : ZFSet.omega.{u} ∈ θ)
    {l m : ℕ} (hlm : 0 < l + m) (c : CodeHIdx)
    (iout iB iG ier iu : ℕ)
    (hGq_m : ∀ ρ : ℕ → ZFSet.{u}, (∀ i, ρ i ∈ heredCardLtIn W θ) → c.Valid l m ρ →
      ∀ q ∈ ρ iB, ZFSet.sep (fun w ↦ ZFSet.pair q w ∈ ρ iG) (codeBase (zfNat m)) ∈ W)
    (hpair_eq : ∀ ρ : ℕ → ZFSet.{u}, (∀ i, ρ i ∈ heredCardLtIn W θ) → c.Valid l m ρ →
      ∀ k ∈ ZFSet.omega.{u}, ∀ q ∈ ρ iB,
        apply (ρ ier) k = ZFSet.pair (ρ iu) q ↔
          ZFSet.pair k (ZFSet.pair (ρ iu) q) ∈ ρ ier) :
    ∃ φ : ZFFormula, ∀ ρ : ℕ → ZFSet.{u}, (∀ i, ρ i ∈ heredCardLtIn W θ) → c.Valid l m ρ →
      (Realize { z | z ∈ heredCardLtIn W θ } φ ρ ↔
        ρ iout = readMemEntry W l m (ρ iB) (ρ iG) (ρ ier) (ρ iu)) := by
  have hH := heredCardLtIn_isTransitive hθW hθReg.1
  have hcbm_H : codeBase.{u} (zfNat m) ∈ heredCardLtIn W θ := codeBase_mem_H_cr hθW hθReg hωθ m
  obtain ⟨φp, hφp⟩ := ht_isPadLeftCode_iff hθW hθReg hωθ l m 2 0
    (c.iω + 4) (c.i0 + 4) (c.i1 + 4) (c.i2 + 4) (c.ifsq + 4) (c.izm + 4) (c.iclm + 4) (c.ish + 4)
  obtain ⟨φe, hφe⟩ := ht_isEmptyCode_iff hθW hθReg hωθ hlm 0
    (c.iω + 2) (c.i0 + 2) (c.i1 + 2) (c.i2 + 2) (c.ifsq + 2)
  have h_pos : HThetaFormula W θ fun τ ↦
      ∃ q ∈ τ (iB + 2),
        ZFSet.pair (τ 1) (ZFSet.pair (τ (iu + 2)) q) ∈ τ (ier + 2) ∧
        ∃ Cq ∈ heredCardLtIn W θ,
          (∀ w ∈ heredCardLtIn W θ, w ∈ Cq ↔
            w ∈ τ (c.icbm + 2) ∧ ZFSet.pair q w ∈ τ (iG + 2)) ∧
          Realize { z | z ∈ heredCardLtIn W θ } φp (envCons Cq (envCons q τ)) :=
    have hf := HThetaFormula.ex ((HThetaFormula.mem (.var 0) (.var (iB + 3))).and
      ((HThetaFormula.mem
          (HThetaTerm.pair hθW hθReg hωθ (.var 2)
            (HThetaTerm.pair hθW hθReg hωθ (.var (iu + 3)) (.var 0)))
          (.var (ier + 3))).and
       (HThetaFormula.ex
         ((HThetaFormula.all (HThetaFormula.iff
            (HThetaFormula.mem (.var 0) (.var 1))
            ((HThetaFormula.mem (.var 0) (.var (c.icbm + 5))).and
             (HThetaFormula.mem
               (HThetaTerm.pair hθW hθReg hωθ (.var 2) (.var 0)) (.var (iG + 5)))))).and
          ⟨φp, fun _ _ ↦ Iff.rfl⟩))))
    hf.of_iff fun τ hτ ↦ by
      simp only [envCons_zero, envCons_succ]
      exact exists_congr fun q ↦
        ⟨fun ⟨_, hq, hp, h⟩ ↦ ⟨hq, hp, h⟩,
         fun ⟨hq, hp, h⟩ ↦ ⟨hH _ (hτ (iB + 2)) hq, hq, hp, h⟩⟩
  have h_neg : HThetaFormula W θ fun τ ↦
      (∀ q ∈ τ (iB + 2),
        ZFSet.pair (τ 1) (ZFSet.pair (τ (iu + 2)) q) ∉ τ (ier + 2)) ∧
      Realize { z | z ∈ heredCardLtIn W θ } φe τ :=
    have hf := (HThetaFormula.all ((HThetaFormula.mem (.var 0) (.var (iB + 3))).imp
      (HThetaFormula.not (HThetaFormula.mem
        (HThetaTerm.pair hθW hθReg hωθ (.var 2)
          (HThetaTerm.pair hθW hθReg hωθ (.var (iu + 3)) (.var 0)))
        (.var (ier + 3)))))).and
      ⟨φe, fun _ _ ↦ Iff.rfl⟩
    hf.of_iff fun τ hτ ↦ by
      simp only [envCons_zero, envCons_succ]
      exact and_congr_left fun _ ↦
        ⟨fun h q hq ↦ h q (hH _ (hτ (iB + 2)) hq) hq,
         fun h q _ hq ↦ h q hq⟩
  obtain ⟨φP, hφP_raw⟩ := h_pos.or h_neg
  let P : (ℕ → ZFSet.{u}) → ZFSet.{u} → ZFSet.{u} → Prop := fun ρ k D ↦
    (∃ q ∈ ρ iB, apply (ρ ier) k = ZFSet.pair (ρ iu) q ∧
      D = padLeftCode l m (ZFSet.sep (fun w ↦ ZFSet.pair q w ∈ ρ iG) (codeBase (zfNat m)))) ∨
    ((∀ q ∈ ρ iB, apply (ρ ier) k ≠ ZFSet.pair (ρ iu) q) ∧ D = emptyCode W (l + m))
  refine ht_isUnionOfPairSep_iff hθW hθReg hωθ c iout P φP ?_ ?_
  · intro ρ hρ hc k hk D hDH _
    have hτH : ∀ i, envCons D (envCons k ρ) i ∈ heredCardLtIn W θ := fun i ↦ by
      rcases i with _ | _ | j
      · exact hDH
      · exact hH _ (hc.hω ▸ hρ c.iω) hk
      · exact hρ j
    refine (hφP_raw _ hτH).trans (or_congr ?_ ?_)
    · refine exists_congr fun q ↦ and_congr_right fun hq ↦ ?_
      have hqH := hH _ (hρ iB) hq
      have hCq_m := hGq_m ρ hρ hc q hq
      have hCq_s : ZFSet.sep (fun w ↦ ZFSet.pair q w ∈ ρ iG) (codeBase (zfNat m)) ⊆
          codeBase (zfNat m) := fun _ hw ↦ (ZFSet.mem_sep.mp hw).1
      have hCq_H := codeSub_mem_H hθW hθReg hωθ hCq_m hCq_s
      refine and_congr (hpair_eq ρ hρ hc k hk q hq).symm ?_
      constructor
      · rintro ⟨Cq, hCq'H, hiff, hpad⟩
        have hCq_eq : Cq = ZFSet.sep (fun w ↦ ZFSet.pair q w ∈ ρ iG) (codeBase (zfNat m)) :=
          ZFSet.ext fun w ↦ by
            by_cases hw : w ∈ heredCardLtIn W θ
            · exact (hiff w hw).trans (by
                have := hc.hcbm; simp only [envCons_succ] at *; rw [this]
                exact ZFSet.mem_sep (p := fun w ↦ ZFSet.pair q w ∈ ρ iG) |>.symm)
            · exact ⟨fun h' ↦ (hw (hH _ hCq'H h')).elim,
                fun h' ↦ (hw (hH _ hcbm_H (ZFSet.mem_sep.mp h').1)).elim⟩
        have hpad' := (hφp (envCons Cq (envCons q (envCons D (envCons k ρ))))
          (fun i ↦ by rcases i with _ | _ | i <;> [exact hCq'H; exact hqH; exact hτH i])
          hc.hω hc.h0 hc.h1 hc.h2 hc.hfs hc.hm hc.hclm hc.hsh
          (by simpa [envCons_zero, envCons_succ, hCq_eq] using hCq_s)).mp hpad
        exact hpad'.trans (congrArg (padLeftCode l m) hCq_eq)
      · intro hD
        refine ⟨_, hCq_H, fun w _ ↦ by
          simp only [envCons_succ, hc.hcbm]; exact ZFSet.mem_sep,
          (hφp (envCons _ (envCons q (envCons D (envCons k ρ))))
            (fun i ↦ by rcases i with _ | _ | i <;> [exact hCq_H; exact hqH; exact hτH i])
            hc.hω hc.h0 hc.h1 hc.h2 hc.hfs hc.hm hc.hclm hc.hsh hCq_s).mpr hD⟩
    · refine and_congr
        (forall₂_congr fun q hq ↦ not_congr (hpair_eq ρ hρ hc k hk q hq).symm)
        (hφe _ hτH hc.hω hc.h0 hc.h1 hc.h2 hc.hfs)
  · intro ρ hρ hc k hk
    by_cases hex : ∃ q ∈ ρ iB, apply (ρ ier) k = ZFSet.pair (ρ iu) q
    · obtain ⟨q, hq, he⟩ := hex
      have hCq_m := hGq_m ρ hρ hc q hq
      have hpad_sub : padLeftCode l m (ZFSet.sep (fun w ↦ ZFSet.pair q w ∈ ρ iG)
          (codeBase (zfNat m))) ⊆ codeBase (zfNat (l + m)) :=
        fun _ hw ↦ (ZFSet.mem_sep.mp hw).1
      refine ⟨_, padLeftCode_mem hCq_m, hpad_sub, .inl ⟨q, hq, he, rfl⟩, fun D' _ hP' ↦ ?_⟩
      rcases hP' with ⟨q', _, he', hD'⟩ | ⟨hn, _⟩
      · obtain ⟨_, rfl⟩ := ZFSet.pair_inj.mp (he.symm.trans he'); exact hD'
      · exact (hn q hq he).elim
    · push Not at hex
      refine ⟨emptyCode W (l + m), emptyCode_mem (l + m), emptyCode_sub,
        .inr ⟨hex, rfl⟩, fun D' _ hP' ↦ ?_⟩
      rcases hP' with ⟨q, hq, he, _⟩ | ⟨_, hD'⟩
      · exact (hex q hq he).elim
      · exact hD'

/-- `HThetaFormula` asserting `ρ iout = leafStepCode W l m (ρ iel) (ρ iRC) (ρ is)`. -/
theorem ht_isLeafStepCode_iff {W : Set ZFSet.{u}} [TransitiveModel W] {θ : ZFSet.{u}}
    (hθW : θ ∈ W) (hθReg : IsRegularCardinalIn W θ) (hωθ : ZFSet.omega.{u} ∈ θ)
    {l m : ℕ} (hlm : 0 < l + m) (c : CodeHIdx)
    (iout iel iRC is : ℕ)
    (hel_cod : ∀ ρ : ℕ → ZFSet.{u}, (∀ i, ρ i ∈ heredCardLtIn W θ) → c.Valid l m ρ →
      ∀ k ∈ ZFSet.omega.{u}, ZFSet.pair k (apply (ρ iel) k) ∈ ρ iel ∧
        ∀ y, ZFSet.pair k y ∈ ρ iel → y = apply (ρ iel) k)
    (hRC_sub : ∀ ρ : ℕ → ZFSet.{u}, (∀ i, ρ i ∈ heredCardLtIn W θ) → c.Valid l m ρ →
      ∀ y ∈ codeLabel (zfNat l), apply (ρ iRC) (ZFSet.pair (ρ is) y) ∈ W ∧
        apply (ρ iRC) (ZFSet.pair (ρ is) y) ⊆ codeBase (zfNat (l + m)) ∧
        ZFSet.pair (ZFSet.pair (ρ is) y) (apply (ρ iRC) (ZFSet.pair (ρ is) y)) ∈ ρ iRC ∧
        ∀ c', ZFSet.pair (ZFSet.pair (ρ is) y) c' ∈ ρ iRC →
          c' = apply (ρ iRC) (ZFSet.pair (ρ is) y)) :
    ∃ φ : ZFFormula, ∀ ρ : ℕ → ZFSet.{u}, (∀ i, ρ i ∈ heredCardLtIn W θ) → c.Valid l m ρ →
      (Realize { z | z ∈ heredCardLtIn W θ } φ ρ ↔
        ρ iout = leafStepCode W l m (ρ iel) (ρ iRC) (ρ is)) := by
  let n := l + m
  have hH := heredCardLtIn_isTransitive hθW hθReg.1
  obtain ⟨φcy, hφcy⟩ := ht_isCylCodeSet_iff hθW hθReg hωθ 0 5 4 3 (c.i0 + 8) (c.i2 + 8)
  obtain ⟨φpi, hφpi⟩ := ht_isPairInterCode_iff hθW hθReg hωθ n 6 1 0
    (c.iω + 8) (c.i0 + 8) (c.i1 + 8) (c.ifsq + 8)
  obtain ⟨φe, hφe⟩ := ht_isEmptyCode_iff hθW hθReg hωθ hlm 0
    (c.iω + 2) (c.i0 + 2) (c.i1 + 2) (c.i2 + 2) (c.ifsq + 2)
  have h_pos : HThetaFormula W θ fun τ ↦
      ∃ i ∈ τ (c.izl + 2), ∃ j ∈ τ (c.iω + 2), ∃ b ∈ τ (c.iω + 2),
      ∃ y ∈ heredCardLtIn W θ, ZFSet.pair (τ 1) y ∈ τ (iel + 2) ∧
        y = ZFSet.pair (τ (c.i2 + 2)) (ZFSet.pair i (ZFSet.pair j b)) ∧
        ∃ c1 ∈ heredCardLtIn W θ, ZFSet.pair (ZFSet.pair (τ (is + 2)) y) c1 ∈ τ (iRC + 2) ∧
        ∃ c2 ∈ heredCardLtIn W θ,
          Realize { z | z ∈ heredCardLtIn W θ } φcy
            (envCons c2 (envCons c1 (envCons y (envCons b (envCons j (envCons i τ)))))) ∧
          Realize { z | z ∈ heredCardLtIn W θ } φpi
            (envCons c2 (envCons c1 (envCons y (envCons b (envCons j (envCons i τ)))))) := by
    have hf := HThetaFormula.ex ((HThetaFormula.mem (.var 0) (.var (c.izl + 3))).and
      (HThetaFormula.ex ((HThetaFormula.mem (.var 0) (.var (c.iω + 4))).and
        (HThetaFormula.ex ((HThetaFormula.mem (.var 0) (.var (c.iω + 5))).and
          (HThetaFormula.ex ((HThetaFormula.mem
              (HThetaTerm.pair hθW hθReg hωθ (.var 5) (.var 0)) (.var (iel + 6))).and
            ((HThetaFormula.eq (.var 0)
                (HThetaTerm.pair hθW hθReg hωθ (.var (c.i2 + 6))
                  (HThetaTerm.pair hθW hθReg hωθ (.var 3)
                    (HThetaTerm.pair hθW hθReg hωθ (.var 2) (.var 1))))).and
             (HThetaFormula.ex ((HThetaFormula.mem
                 (HThetaTerm.pair hθW hθReg hωθ
                   (HThetaTerm.pair hθW hθReg hωθ (.var (is + 7)) (.var 1)) (.var 0))
                 (.var (iRC + 7))).and
               (HThetaFormula.ex
                 ((⟨φcy, fun _ _ ↦ Iff.rfl⟩ : HThetaFormula W θ _).and
                  ⟨φpi, fun _ _ ↦ Iff.rfl⟩))))))))))))
    exact hf.of_iff fun τ hτ ↦ by
      simp only [envCons_zero, envCons_succ]
      exact exists_congr fun i ↦
        ⟨fun ⟨_, hi, j, _, hj, b, _, hb, h⟩ ↦ ⟨hi, j, hj, b, hb, h⟩,
         fun ⟨hi, j, hj, b, hb, h⟩ ↦
          ⟨hH _ (hτ (c.izl + 2)) hi, hi, j, hH _ (hτ (c.iω + 2)) hj, hj,
           b, hH _ (hτ (c.iω + 2)) hb, hb, h⟩⟩
  have h_neg : HThetaFormula W θ fun τ ↦
      (∀ i ∈ τ (c.izl + 2), ∀ j ∈ τ (c.iω + 2), ∀ b ∈ τ (c.iω + 2),
        ∀ y ∈ heredCardLtIn W θ, ZFSet.pair (τ 1) y ∈ τ (iel + 2) →
          y ≠ ZFSet.pair (τ (c.i2 + 2)) (ZFSet.pair i (ZFSet.pair j b))) ∧
      Realize { z | z ∈ heredCardLtIn W θ } φe τ :=
    ((HThetaFormula.all ((HThetaFormula.mem (.var 0) (.var (c.izl + 3))).imp
      (HThetaFormula.all ((HThetaFormula.mem (.var 0) (.var (c.iω + 4))).imp
        (HThetaFormula.all ((HThetaFormula.mem (.var 0) (.var (c.iω + 5))).imp
          (HThetaFormula.all ((HThetaFormula.mem
              (HThetaTerm.pair hθW hθReg hωθ (.var 5) (.var 0)) (.var (iel + 6))).imp
            (HThetaFormula.not (HThetaFormula.eq (.var 0)
              (HThetaTerm.pair hθW hθReg hωθ (.var (c.i2 + 6))
                (HThetaTerm.pair hθW hθReg hωθ (.var 3)
                  (HThetaTerm.pair hθW hθReg hωθ (.var 2) (.var 1)))))))))))))).and
    ⟨φe, fun _ _ ↦ Iff.rfl⟩).of_iff fun τ hτ ↦ by
      simp only [envCons_zero, envCons_succ]
      exact and_congr_left fun _ ↦
        ⟨fun h i hi j hj b hb ↦
          h i (hH _ (hτ (c.izl + 2)) hi) hi j (hH _ (hτ (c.iω + 2)) hj) hj
            b (hH _ (hτ (c.iω + 2)) hb) hb,
         fun h i _ hi j _ hj b _ hb ↦ h i hi j hj b hb⟩
  obtain ⟨φP, hφP_raw⟩ := h_pos.or h_neg
  let P : (ℕ → ZFSet.{u}) → ZFSet.{u} → ZFSet.{u} → Prop := fun ρ k D ↦
    (∃ i ∈ zfNat l, ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
      apply (ρ iel) k = ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b)) ∧
      D = pairInterCode W n (apply (ρ iRC) (ZFSet.pair (ρ is) (apply (ρ iel) k)))
        (cylCodeSet i j b)) ∨
    ((∀ i ∈ zfNat l, ∀ j ∈ ZFSet.omega.{u}, ∀ b ∈ ZFSet.omega.{u},
      apply (ρ iel) k ≠ ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b))) ∧
      D = emptyCode W n)
  refine ht_isUnionOfPairSep_iff hθW hθReg hωθ c iout P φP ?_ ?_
  · intro ρ hρ hc k hk D hDH _
    have hτH : ∀ i, envCons D (envCons k ρ) i ∈ heredCardLtIn W θ := fun i ↦ by
      rcases i with _ | _ | j
      · exact hDH
      · exact hH _ (hc.hω ▸ hρ c.iω) hk
      · exact hρ j
    obtain ⟨hel_m, hel_u⟩ := hel_cod ρ hρ hc k hk
    have hyH : apply (ρ iel) k ∈ heredCardLtIn W θ :=
      hH _ (hH _ (hH _ (hρ iel) hel_m) (ZFSet.mem_pair.mpr (.inr rfl)))
        (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl))
    refine (hφP_raw _ hτH).trans (or_congr ?_ ?_)
    · simp only [envCons_succ, hc.hl, hc.hω, hc.h2]
      refine exists_congr fun i ↦ and_congr_right fun hi ↦
        exists_congr fun j ↦ and_congr_right fun hj ↦
        exists_congr fun b ↦ and_congr_right fun hb ↦ ?_
      have hiH := hH _ (hc.hl ▸ hρ c.izl) hi
      have hjH := hH _ (hc.hω ▸ hρ c.iω) hj
      have hbH := hH _ (hc.hω ▸ hρ c.iω) hb
      obtain ⟨i', hi'_eq⟩ := index_cases hi
      have hin : i ∈ zfNat n := hi'_eq ▸ zfNat_mem_iff.mpr (by omega)
      have hyl : ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b)) ∈ codeLabel (zfNat l) :=
        ZFSet.mem_union.mpr (.inr (ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
          ⟨zfNat_mem_omega 2, ZFSet.pair_mem_prod.mpr ⟨hi, ZFSet.pair_mem_prod.mpr ⟨hj, hb⟩⟩⟩,
          i, hi, j, hj, b, hb, rfl⟩))
      constructor
      · rintro ⟨y, _, hye, hyl', c1, _, hc1m, c2, hc2H, hcy, hpi⟩
        have hy_eq : y = apply (ρ iel) k := hel_u y hye
        subst hy_eq
        obtain ⟨hc1_m, hc1_s, _, hc1_u⟩ := hRC_sub ρ hρ hc _ (hyl'.symm ▸ hyl)
        have hc1_eq : c1 = apply (ρ iRC) (ZFSet.pair (ρ is) (apply (ρ iel) k)) := hc1_u c1 hc1m
        subst hc1_eq
        have hσH : ∀ idx, envCons c2
            (envCons (apply (ρ iRC) (ZFSet.pair (ρ is) (apply (ρ iel) k)))
              (envCons (apply (ρ iel) k) (envCons b (envCons j
                (envCons i (envCons D (envCons k ρ))))))) idx ∈ heredCardLtIn W θ := fun idx ↦ by
          rcases idx with _ | _ | _ | _ | _ | _ | idx
          · exact hc2H
          · exact codeSub_mem_H hθW hθReg hωθ hc1_m hc1_s
          · exact hyH
          · exact hbH
          · exact hjH
          · exact hiH
          · exact hτH idx
        have hc2_eq : c2 = cylCodeSet i j b := (hφcy _ hσH hc.h0 hc.h2).mp hcy
        subst hc2_eq
        exact ⟨hyl', (hφpi _ hσH hc.hω hc.h0 hc.h1 hc.hfs hc1_s
          (cylCodeSet_sub hin hj hb)).mp hpi⟩
      · rintro ⟨hy_eq, hD⟩
        obtain ⟨hc1_m, hc1_s, hc1_mem, _⟩ := hRC_sub ρ hρ hc _ (hy_eq.symm ▸ hyl)
        have hc1_H := codeSub_mem_H hθW hθReg hωθ hc1_m hc1_s
        have hc2_m : cylCodeSet i j b ∈ W := singleton_mem (pair_mem (empty_mem W)
          (pair_mem (TransitiveModel.trans (M := W) omega_mem (zfNat_mem_omega 2))
            (pair_mem (TransitiveModel.trans (M := W) omega_mem
                (hi'_eq ▸ zfNat_mem_omega i'.val))
              (pair_mem (TransitiveModel.trans (M := W) omega_mem hj)
                (TransitiveModel.trans (M := W) omega_mem hb)))))
        have hc2_H := codeSub_mem_H hθW hθReg hωθ hc2_m (cylCodeSet_sub hin hj hb)
        have hσH : ∀ idx, envCons (cylCodeSet i j b)
            (envCons (apply (ρ iRC) (ZFSet.pair (ρ is) (apply (ρ iel) k)))
              (envCons (apply (ρ iel) k) (envCons b (envCons j
                (envCons i (envCons D (envCons k ρ))))))) idx ∈ heredCardLtIn W θ := fun idx ↦ by
          rcases idx with _ | _ | _ | _ | _ | _ | idx
          · exact hc2_H
          · exact hc1_H
          · exact hyH
          · exact hbH
          · exact hjH
          · exact hiH
          · exact hτH idx
        exact ⟨_, hyH, hel_m, hy_eq, _, hc1_H, hc1_mem, _, hc2_H,
          (hφcy _ hσH hc.h0 hc.h2).mpr rfl,
          (hφpi _ hσH hc.hω hc.h0 hc.h1 hc.hfs hc1_s
            (cylCodeSet_sub hin hj hb)).mpr hD⟩
    · simp only [envCons_succ, hc.hl, hc.hω, hc.h2]
      exact and_congr
        ⟨fun h i hi j hj b hb ↦ h i hi j hj b hb _ hyH hel_m,
         fun h i hi j hj b hb y _ hye ↦ by rw [hel_u y hye]; exact h i hi j hj b hb⟩
        (hφe _ hτH hc.hω hc.h0 hc.h1 hc.h2 hc.hfs)
  · intro ρ hρ hc k hk
    by_cases hex : ∃ i ∈ zfNat l, ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
        apply (ρ iel) k = ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b))
    · obtain ⟨i, hi, j, hj, b, hb, hy⟩ := hex
      obtain ⟨i', hi'_eq⟩ := index_cases hi
      have hyl : ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b)) ∈ codeLabel (zfNat l) :=
        ZFSet.mem_union.mpr (.inr (ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
          ⟨zfNat_mem_omega 2, ZFSet.pair_mem_prod.mpr ⟨hi, ZFSet.pair_mem_prod.mpr ⟨hj, hb⟩⟩⟩,
          i, hi, j, hj, b, hb, rfl⟩))
      obtain ⟨hc1_m, _, _, _⟩ := hRC_sub ρ hρ hc _ (hy.symm ▸ hyl)
      have hc2_m : cylCodeSet i j b ∈ W := singleton_mem (pair_mem (empty_mem W)
        (pair_mem (TransitiveModel.trans (M := W) omega_mem (zfNat_mem_omega 2))
          (pair_mem (TransitiveModel.trans (M := W) omega_mem
              (hi'_eq ▸ zfNat_mem_omega i'.val))
            (pair_mem (TransitiveModel.trans (M := W) omega_mem hj)
              (TransitiveModel.trans (M := W) omega_mem hb)))))
      refine ⟨_, pairInterCode_mem hc1_m hc2_m, pairInterCode_sub,
        .inl ⟨i, hi, j, hj, b, hb, hy, rfl⟩, fun D' _ hP' ↦ ?_⟩
      rcases hP' with ⟨i', _, j', _, b', _, hy', hD'⟩ | ⟨hn, _⟩
      · obtain ⟨_, hp1⟩ := ZFSet.pair_inj.mp (hy.symm.trans hy')
        obtain ⟨rfl, hp2⟩ := ZFSet.pair_inj.mp hp1
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2
        exact hD'
      · exact (hn i hi j hj b hb hy).elim
    · push Not at hex
      refine ⟨emptyCode W n, emptyCode_mem n, emptyCode_sub, .inr ⟨hex, rfl⟩, fun D' _ hP' ↦ ?_⟩
      rcases hP' with ⟨i, hi, j, hj, b, hb, hy, _⟩ | ⟨_, hD'⟩
      · exact (hex i hi j hj b hb hy).elim
      · exact hD'

/-! ### 4. `ht_isNegStepCode_iff`, `ht_isUnStepCode_iff`, `ht_isBorelRecTable_iff` -/

private theorem isFunc_apply_spec_cc {W : Set ZFSet.{u}} [TransitiveModel W] {n : ℕ}
    {dom f x : ZFSet.{u}}
    (hf : ZFSet.IsFunc dom (powersetIn W (codeBase (zfNat n))) f) (hx : x ∈ dom) :
    apply f x ∈ W ∧ apply f x ⊆ codeBase (zfNat n) ∧
      ZFSet.pair x (apply f x) ∈ f ∧ ∀ c', ZFSet.pair x c' ∈ f → c' = apply f x := by
  have hcb_m : codeBase.{u} (zfNat n) ∈ W :=
    codeBase_mem (TransitiveModel.trans (M := W) omega_mem (zfNat_mem_omega n))
  obtain ⟨c, hcm, hcu⟩ := hf.2 x hx
  have happ : apply f x = c := apply_eq_of_mem (isFunction_of_isFunc hf) hcm
  have hcp := ZFSet.pair_mem_prod.mp (hf.1 hcm)
  obtain ⟨hcW, hcs⟩ := (mem_powersetIn hcb_m).mp hcp.2
  rw [happ]
  exact ⟨hcW, hcs, hcm, fun c' hc' ↦ hcu c' hc'⟩

private theorem isFunc_pair_iff_cc {dom cod f x y : ZFSet.{u}}
    (hf : ZFSet.IsFunc dom cod f) (hx : x ∈ dom) :
    ZFSet.pair x y ∈ f ↔ y = apply f x := by
  obtain ⟨b, hbm, hbu⟩ := hf.2 x hx
  have happ : apply f x = b := apply_eq_of_mem (isFunction_of_isFunc hf) hbm
  rw [happ]
  exact ⟨fun h ↦ hbu y h, fun h ↦ h ▸ hbm⟩

private theorem negCode_sub_cc {n : ℕ} {C : ZFSet.{u}} (hC : C ⊆ codeBase (zfNat n)) :
    negCode C ⊆ codeBase (zfNat n) := fun w hw ↦ by
  unfold negCode at hw
  rcases ZFSet.mem_insert_iff.mp hw with rfl | hsh
  · exact ZFSet.pair_mem_prod.mpr ⟨empty_mem_finSeqs_cr_cr,
      ZFSet.mem_union.mpr (.inl (ZFSet.mem_insert _ _))⟩
  · obtain ⟨_, _, _, _, rfl, s, hs, rfl, hsy⟩ := ZFSet.mem_pairSep.mp hsh
    exact ZFSet.pair_mem_prod.mpr ⟨consSeq_mem_finSeqs hs (zfNat_mem_omega 0),
      (ZFSet.pair_mem_prod.mp (hC hsy)).2⟩

private theorem pairInterCode_mem_H_cc {W : Set ZFSet.{u}} [TransitiveModel W] {θ : ZFSet.{u}}
    (hθW : θ ∈ W) (hθReg : IsRegularCardinalIn W θ) (hωθ : ZFSet.omega.{u} ∈ θ)
    {n : ℕ} {C₁ C₂ : ZFSet.{u}} (h1m : C₁ ∈ W) (h2m : C₂ ∈ W) :
    pairInterCode W n C₁ C₂ ∈ heredCardLtIn W θ :=
  codeSub_mem_H hθW hθReg hωθ (pairInterCode_mem h1m h2m) pairInterCode_sub

private theorem unionCode_sub_cc {n : ℕ} {F : ZFSet.{u}} :
    unionCode n F ⊆ codeBase (zfNat n) := fun _ hw ↦ by
  rcases ZFSet.mem_insert_iff.mp hw with rfl | hsh
  · exact ZFSet.pair_mem_prod.mpr ⟨empty_mem_finSeqs_cr_cr,
      ZFSet.mem_union.mpr (.inl (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)))⟩
  · exact (ZFSet.mem_sep.mp hsh).1

private theorem pairUnionCode_sub_cc {W : Set ZFSet.{u}} [TransitiveModel W] {n : ℕ}
    {C₁ C₂ : ZFSet.{u}} : pairUnionCode W n C₁ C₂ ⊆ codeBase (zfNat n) :=
  unionCode_sub_cc

private theorem pairSep_mem_with_dom {W : Set ZFSet.{u}} [TransitiveModel W]
    {P : ZFSet.{u} → ZFSet.{u} → Prop} {A B : ZFSet.{u}}
    (hdef : Definable2 W fun a b ↦ a ∈ A ∧ P a b) (hA : A ∈ W) (hB : B ∈ W) :
    ZFSet.pairSep P A B ∈ W := by
  have heq : ZFSet.pairSep P A B = ZFSet.pairSep (fun a b ↦ a ∈ A ∧ P a b) A B := by
    ext z; simp only [ZFSet.mem_pairSep]
    exact exists_congr fun a ↦ and_congr_right fun ha ↦
      exists_congr fun b ↦ and_congr_right fun _ ↦
      and_congr_right fun _ ↦ ⟨fun h ↦ ⟨ha, h⟩, (·.2)⟩
  rw [heq]; exact pairSep_mem hdef hA hB

set_option linter.longDeclaration false in
/-- `HThetaFormula` asserting
`ρ iout = negStepCode W l m (ρ ieα) (ρ iRC) (ρ iRrk) (ρ iF) (ρ iγ) (ρ is)`. -/
theorem ht_isNegStepCode_iff {W : Set ZFSet.{u}} [TransitiveModel W] {θ : ZFSet.{u}}
    (hθW : θ ∈ W) (hθReg : IsRegularCardinalIn W θ) (hωθ : ZFSet.omega.{u} ∈ θ)
    {l m : ℕ} (hlm : 0 < l + m) (c : CodeHIdx)
    (iout ieα iRC iRrk iF iγ is : ℕ)
    (hdom : ∀ ρ : ℕ → ZFSet.{u}, (∀ i, ρ i ∈ heredCardLtIn W θ) → c.Valid l m ρ →
      ρ is ∈ finSeqs ZFSet.omega.{u} ∧
      (∀ k ∈ ZFSet.omega.{u}, ZFSet.pair k (apply (ρ ieα) k) ∈ ρ ieα ∧
        ∀ a, ZFSet.pair k a ∈ ρ ieα → a = apply (ρ ieα) k) ∧
      (∀ k ∈ ZFSet.omega.{u}, ∀ a, ZFSet.pair k a ∈ ρ ieα → a ∈ ρ iγ →
        (apply (ρ iRrk) (ZFSet.pair (snocSeq (ρ is) (zfNat 0)) a) ∈ W ∧
          apply (ρ iRrk) (ZFSet.pair (snocSeq (ρ is) (zfNat 0)) a) ⊆ codeBase (zfNat (l + m)) ∧
          (∀ r, ZFSet.pair (ZFSet.pair (snocSeq (ρ is) (zfNat 0)) a) r ∈ ρ iRrk ↔
            r = apply (ρ iRrk) (ZFSet.pair (snocSeq (ρ is) (zfNat 0)) a))) ∧
        (apply (ρ iF) (ZFSet.pair a (snocSeq (ρ is) (zfNat 0))) ∈ W ∧
          apply (ρ iF) (ZFSet.pair a (snocSeq (ρ is) (zfNat 0))) ⊆ codeBase (zfNat (l + m)) ∧
          (∀ f, ZFSet.pair (ZFSet.pair a (snocSeq (ρ is) (zfNat 0))) f ∈ ρ iF ↔
            f = apply (ρ iF) (ZFSet.pair a (snocSeq (ρ is) (zfNat 0)))))) ∧
      (apply (ρ iRC) (ZFSet.pair (ρ is) (zfNat 0)) ∈ W ∧
        apply (ρ iRC) (ZFSet.pair (ρ is) (zfNat 0)) ⊆ codeBase (zfNat (l + m)) ∧
        (∀ c1, ZFSet.pair (ZFSet.pair (ρ is) (zfNat 0)) c1 ∈ ρ iRC ↔
          c1 = apply (ρ iRC) (ZFSet.pair (ρ is) (zfNat 0))))) :
    ∃ φ : ZFFormula, ∀ ρ : ℕ → ZFSet.{u}, (∀ i, ρ i ∈ heredCardLtIn W θ) → c.Valid l m ρ →
      (Realize { z | z ∈ heredCardLtIn W θ } φ ρ ↔
        ρ iout = negStepCode W l m (ρ ieα) (ρ iRC) (ρ iRrk) (ρ iF) (ρ iγ) (ρ is)) := by
  let n := l + m
  have hH := heredCardLtIn_isTransitive hθW hθReg.1
  let c3 := c.shift 3
  obtain ⟨φsn, hφsn⟩ := ht_isSnocSeq_iff hθW hθReg hωθ 2 (is + 3) (c.i0 + 3) (c.iω + 3)
  obtain ⟨φpi_out, hφpi_out⟩ := ht_isPairInterCode_iff hθW hθReg hωθ n
    (iout + 3) 1 0 (c.iω + 3) (c.i0 + 3) (c.i1 + 3) (c.ifsq + 3)
  obtain ⟨φneg, hφneg⟩ := ht_isNegCode_iff hθW hθReg hωθ n 0 1
    (c.iω + 9) (c.i0 + 9) (c.ifsq + 9)
  obtain ⟨φpi_in, hφpi_in⟩ := ht_isPairInterCode_iff hθW hθReg hωθ n 4 2 0
    (c.iω + 9) (c.i0 + 9) (c.i1 + 9) (c.ifsq + 9)
  obtain ⟨φe, hφe⟩ := ht_isEmptyCode_iff hθW hθReg hωθ hlm 1
    (c.iω + 6) (c.i0 + 6) (c.i1 + 6) (c.i2 + 6) (c.ifsq + 6)
  have h_pos : HThetaFormula W θ fun σ ↦
      ∃ a ∈ heredCardLtIn W θ, ZFSet.pair (σ 1) a ∈ σ (ieα + 5) ∧ a ∈ σ (iγ + 5) ∧
      ∃ r ∈ heredCardLtIn W θ, ZFSet.pair (ZFSet.pair (σ 4) a) r ∈ σ (iRrk + 5) ∧
      ∃ f ∈ heredCardLtIn W θ, ZFSet.pair (ZFSet.pair a (σ 4)) f ∈ σ (iF + 5) ∧
      ∃ nf ∈ heredCardLtIn W θ,
        Realize { z | z ∈ heredCardLtIn W θ } φneg
          (envCons nf (envCons f (envCons r (envCons a σ)))) ∧
        Realize { z | z ∈ heredCardLtIn W θ } φpi_in
          (envCons nf (envCons f (envCons r (envCons a σ)))) := by
    have hf := HThetaFormula.ex
      ((HThetaFormula.mem (HThetaTerm.pair hθW hθReg hωθ (.var 2) (.var 0))
          (.var (ieα + 6))).and
       ((HThetaFormula.mem (.var 0) (.var (iγ + 6))).and
        (HThetaFormula.ex
          ((HThetaFormula.mem
              (HThetaTerm.pair hθW hθReg hωθ
                (HThetaTerm.pair hθW hθReg hωθ (.var 6) (.var 1)) (.var 0))
              (.var (iRrk + 7))).and
           (HThetaFormula.ex
             ((HThetaFormula.mem
                 (HThetaTerm.pair hθW hθReg hωθ
                   (HThetaTerm.pair hθW hθReg hωθ (.var 2) (.var 7)) (.var 0))
                 (.var (iF + 8))).and
              (HThetaFormula.ex
                ((⟨φneg, fun _ _ ↦ Iff.rfl⟩ : HThetaFormula W θ _).and
                 ⟨φpi_in, fun _ _ ↦ Iff.rfl⟩))))))))
    exact hf.of_iff fun _ _ ↦ by simp only [envCons_zero, envCons_succ]
  have h_neg : HThetaFormula W θ fun σ ↦
      ∃ a ∈ heredCardLtIn W θ, ZFSet.pair (σ 1) a ∈ σ (ieα + 5) ∧ a ∉ σ (iγ + 5) ∧
        Realize { z | z ∈ heredCardLtIn W θ } φe (envCons a σ) := by
    have hf := HThetaFormula.ex
      ((HThetaFormula.mem (HThetaTerm.pair hθW hθReg hωθ (.var 2) (.var 0))
          (.var (ieα + 6))).and
       ((HThetaFormula.not (HThetaFormula.mem (.var 0) (.var (iγ + 6)))).and
        ⟨φe, fun _ _ ↦ Iff.rfl⟩))
    exact hf.of_iff fun _ _ ↦ by simp only [envCons_zero, envCons_succ]
  obtain ⟨φP, hφP_raw⟩ := h_pos.or h_neg
  let P : (ℕ → ZFSet.{u}) → ZFSet.{u} → ZFSet.{u} → Prop := fun τ k D ↦
    (apply (τ (ieα + 3)) k ∈ τ (iγ + 3) ∧
      D = pairInterCode W n
        (apply (τ (iRrk + 3)) (ZFSet.pair (τ 2) (apply (τ (ieα + 3)) k)))
        (negCode (apply (τ (iF + 3)) (ZFSet.pair (apply (τ (ieα + 3)) k) (τ 2))))) ∨
    (apply (τ (ieα + 3)) k ∉ τ (iγ + 3) ∧ D = emptyCode W n)
  let G : (ℕ → ZFSet.{u}) → Prop := fun τ ↦
    τ 2 = snocSeq (τ (is + 3)) (zfNat 0) ∧
    τ (is + 3) ∈ finSeqs ZFSet.omega.{u} ∧
    (∀ k ∈ ZFSet.omega.{u}, ZFSet.pair k (apply (τ (ieα + 3)) k) ∈ τ (ieα + 3) ∧
      ∀ a, ZFSet.pair k a ∈ τ (ieα + 3) → a = apply (τ (ieα + 3)) k) ∧
    (∀ k ∈ ZFSet.omega.{u}, ∀ a, ZFSet.pair k a ∈ τ (ieα + 3) → a ∈ τ (iγ + 3) →
      (apply (τ (iRrk + 3)) (ZFSet.pair (snocSeq (τ (is + 3)) (zfNat 0)) a) ∈ W ∧
        apply (τ (iRrk + 3)) (ZFSet.pair (snocSeq (τ (is + 3)) (zfNat 0)) a) ⊆
          codeBase (zfNat n) ∧
        (∀ r, ZFSet.pair (ZFSet.pair (snocSeq (τ (is + 3)) (zfNat 0)) a) r ∈ τ (iRrk + 3) ↔
          r = apply (τ (iRrk + 3)) (ZFSet.pair (snocSeq (τ (is + 3)) (zfNat 0)) a))) ∧
      (apply (τ (iF + 3)) (ZFSet.pair a (snocSeq (τ (is + 3)) (zfNat 0))) ∈ W ∧
        apply (τ (iF + 3)) (ZFSet.pair a (snocSeq (τ (is + 3)) (zfNat 0))) ⊆
          codeBase (zfNat n) ∧
        (∀ f, ZFSet.pair (ZFSet.pair a (snocSeq (τ (is + 3)) (zfNat 0))) f ∈ τ (iF + 3) ↔
          f = apply (τ (iF + 3)) (ZFSet.pair a (snocSeq (τ (is + 3)) (zfNat 0))))))
  obtain ⟨φu, hφu⟩ := ht_isUnionOfPairSep_iff' hθW hθReg hωθ (l := l) (m := m) c3 0 G P φP
    (fun τ hτ hc3 ⟨hs0, _, heα, hrf⟩ k hk D hDH _ ↦ by
      have hσH : ∀ i, envCons D (envCons k τ) i ∈ heredCardLtIn W θ := fun i ↦ by
        rcases i with _ | _ | j
        · exact hDH
        · exact hH _ (hc3.hω ▸ hτ c3.iω) hk
        · exact hτ j
      obtain ⟨ha_m, ha_u⟩ := heα k hk
      have haH : apply (τ (ieα + 3)) k ∈ heredCardLtIn W θ :=
        hH _ (hH _ (hH _ (hτ (ieα + 3)) ha_m) (ZFSet.mem_pair.mpr (.inr rfl)))
          (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl))
      refine (hφP_raw _ hσH).trans (or_congr ?_ ?_)
      · constructor
        · rintro ⟨a, _, ha_mem, ha_γ, r, _, hr_mem, f, _, hf_mem, nf, hnfH, hnf, hpi⟩
          have ha_eq := ha_u a ha_mem; subst ha_eq
          obtain ⟨⟨hrW, hrs, hru⟩, ⟨hfW, hfs, hfu⟩⟩ := hrf k hk _ ha_mem ha_γ
          have hr_eq := (hru r).mp (hs0 ▸ hr_mem); subst hr_eq
          have hf_eq := (hfu f).mp (hs0 ▸ hf_mem); subst hf_eq
          have henvH : ∀ i, envCons nf
              (envCons (apply (τ (iF + 3)) (ZFSet.pair (apply (τ (ieα + 3)) k) (τ 2)))
              (envCons (apply (τ (iRrk + 3)) (ZFSet.pair (τ 2) (apply (τ (ieα + 3)) k)))
              (envCons (apply (τ (ieα + 3)) k) (envCons D (envCons k τ))))) i ∈
              heredCardLtIn W θ := fun i ↦ by
            rcases i with _ | _ | _ | _ | j
            · exact hnfH
            · exact hs0.symm ▸ codeSub_mem_H hθW hθReg hωθ hfW hfs
            · exact hs0.symm ▸ codeSub_mem_H hθW hθReg hωθ hrW hrs
            · exact haH
            · exact hσH j
          have hnf_eq := (hφneg _ henvH hc3.hω hc3.h0 hc3.hfs (hs0.symm ▸ hfs)).mp (hs0 ▸ hnf)
          have hnf_eq' : nf = negCode (apply (τ (iF + 3))
              (ZFSet.pair (apply (τ (ieα + 3)) k) (τ 2))) := by
            simpa [envCons_zero, envCons_succ] using hnf_eq
          subst hnf_eq'
          exact ⟨ha_γ, (hφpi_in _ henvH hc3.hω hc3.h0 hc3.h1 hc3.hfs (hs0.symm ▸ hrs)
            (negCode_sub_cc (hs0.symm ▸ hfs))).mp (hs0 ▸ hpi)⟩
        · rintro ⟨ha_γ, hD⟩
          obtain ⟨⟨hrW, hrs, hru⟩, ⟨hfW, hfs, hfu⟩⟩ := hrf k hk _ ha_m ha_γ
          have hnfW : negCode (apply (τ (iF + 3)) (ZFSet.pair (apply (τ (ieα + 3)) k)
              (snocSeq (τ (is + 3)) (zfNat 0)))) ∈ W := negCode_mem hfW
          have hnfH := codeSub_mem_H hθW hθReg hωθ hnfW (negCode_sub_cc hfs)
          have henvH : ∀ i, envCons (negCode (apply (τ (iF + 3))
              (ZFSet.pair (apply (τ (ieα + 3)) k) (τ 2))))
              (envCons (apply (τ (iF + 3)) (ZFSet.pair (apply (τ (ieα + 3)) k) (τ 2)))
              (envCons (apply (τ (iRrk + 3)) (ZFSet.pair (τ 2) (apply (τ (ieα + 3)) k)))
              (envCons (apply (τ (ieα + 3)) k) (envCons D (envCons k τ))))) i ∈
              heredCardLtIn W θ := fun i ↦ by
            rcases i with _ | _ | _ | _ | j
            · exact hs0.symm ▸ hnfH
            · exact hs0.symm ▸ codeSub_mem_H hθW hθReg hωθ hfW hfs
            · exact hs0.symm ▸ codeSub_mem_H hθW hθReg hωθ hrW hrs
            · exact haH
            · exact hσH j
          exact ⟨_, haH, ha_m, ha_γ,
            _, hs0.symm ▸ codeSub_mem_H hθW hθReg hωθ hrW hrs,
            by simp only [envCons_succ]; rw [hs0]; exact (hru _).mpr rfl,
            _, hs0.symm ▸ codeSub_mem_H hθW hθReg hωθ hfW hfs,
            by simp only [envCons_succ]; rw [hs0]; exact (hfu _).mpr rfl,
            _, hs0.symm ▸ hnfH,
            (hφneg _ henvH hc3.hω hc3.h0 hc3.hfs (hs0.symm ▸ hfs)).mpr rfl,
            (hφpi_in _ henvH hc3.hω hc3.h0 hc3.h1 hc3.hfs (hs0.symm ▸ hrs)
              (negCode_sub_cc (hs0.symm ▸ hfs))).mpr hD⟩
      · constructor
        · rintro ⟨a, _, ha_mem, ha_ng, hDe⟩
          have ha_eq := ha_u a ha_mem; subst ha_eq
          exact ⟨ha_ng, (hφe (envCons _ (envCons D (envCons k τ)))
            (fun i ↦ by cases i with | zero => exact haH | succ j => exact hσH j)
            hc3.hω hc3.h0 hc3.h1 hc3.h2 hc3.hfs).mp hDe⟩
        · rintro ⟨ha_ng, hD⟩
          exact ⟨_, haH, ha_m, ha_ng,
            (hφe (envCons _ (envCons D (envCons k τ)))
              (fun i ↦ by cases i with | zero => exact haH | succ j => exact hσH j)
              hc3.hω hc3.h0 hc3.h1 hc3.h2 hc3.hfs).mpr hD⟩)
    (fun τ _ _ ⟨hs0, _, heα, hrf⟩ k hk ↦ by
      by_cases ha_γ : apply (τ (ieα + 3)) k ∈ τ (iγ + 3)
      · obtain ⟨⟨hrW, _, _⟩, ⟨hfW, _, _⟩⟩ := hrf k hk _ (heα k hk).1 ha_γ
        refine ⟨_, pairInterCode_mem (hs0.symm ▸ hrW) (negCode_mem (hs0.symm ▸ hfW)),
          pairInterCode_sub, .inl ⟨ha_γ, rfl⟩, fun D' _ hP' ↦ ?_⟩
        exact hP'.elim (·.2) fun ⟨hn, _⟩ ↦ (hn ha_γ).elim
      · refine ⟨emptyCode W n, emptyCode_mem n, emptyCode_sub, .inr ⟨ha_γ, rfl⟩,
          fun D' _ hP' ↦ hP'.elim (fun ⟨hy, _⟩ ↦ (ha_γ hy).elim) (·.2)⟩)
  have hmem_rc : HThetaFormula W θ fun τ ↦
      ZFSet.pair (ZFSet.pair (τ (is + 3)) (τ (c.i0 + 3))) (τ 1) ∈ τ (iRC + 3) :=
    HThetaFormula.mem
      (HThetaTerm.pair hθW hθReg hωθ
        (HThetaTerm.pair hθW hθReg hωθ (.var (is + 3)) (.var (c.i0 + 3))) (.var 1))
      (.var (iRC + 3))
  obtain ⟨φrc, hφrc⟩ := hmem_rc
  let φ_all : ZFFormula :=
    .ex (.ex (.ex (.and φsn (.and φrc (.and φu φpi_out)))))
  refine ⟨φ_all, fun ρ hρ hc ↦ ?_⟩
  obtain ⟨hs_fs, heα, hrf, hc1W, hc1s, hc1u⟩ := hdom ρ hρ hc
  let s0 := snocSeq (ρ is) (zfNat 0)
  let c1 := apply (ρ iRC) (ZFSet.pair (ρ is) (zfNat 0))
  let g0 := ZFSet.pairSep (fun k D ↦
      (apply (ρ ieα) k ∈ ρ iγ ∧
        D = pairInterCode W n (apply (ρ iRrk) (ZFSet.pair s0 (apply (ρ ieα) k)))
          (negCode (apply (ρ iF) (ZFSet.pair (apply (ρ ieα) k) s0)))) ∨
      (apply (ρ ieα) k ∉ ρ iγ ∧ D = emptyCode W n))
    ZFSet.omega.{u} (powersetIn W (codeBase (zfNat n)))
  let u0 := unionCode n g0
  have hs0_fs : s0 ∈ finSeqs ZFSet.omega.{u} := snocSeq_mem_finSeqs hs_fs (zfNat_mem_omega 0)
  have hs0_H : s0 ∈ heredCardLtIn W θ :=
    hH _ (hc.hfs ▸ hρ c.ifsq) hs0_fs
  have hc1_H : c1 ∈ heredCardLtIn W θ := codeSub_mem_H hθW hθReg hωθ hc1W hc1s
  have hg0_m : g0 ∈ W := by
    have hcb_m : codeBase.{u} (zfNat n) ∈ W :=
      codeBase_mem (TransitiveModel.trans (M := W) omega_mem (zfNat_mem_omega n))
    have _ : ρ ieα ∈ W := ((mem_heredCardLtIn hθW hθReg.1).mp (hρ ieα)).1
    have _ : ρ iγ ∈ W := ((mem_heredCardLtIn hθW hθReg.1).mp (hρ iγ)).1
    have _ : ρ iRrk ∈ W := ((mem_heredCardLtIn hθW hθReg.1).mp (hρ iRrk)).1
    have _ : ρ iF ∈ W := ((mem_heredCardLtIn hθW hθReg.1).mp (hρ iF)).1
    have _ : s0 ∈ W := ((mem_heredCardLtIn hθW hθReg.1).mp hs0_H).1
    have _ : emptyCode W n ∈ W := emptyCode_mem n
    have _ : powersetIn W (codeBase (zfNat n)) ∈ W := powersetIn_mem hcb_m
    have _ : ZFSet.omega.{u} ∈ W := omega_mem
    have hdn := def_negCode_cr (W := W) n
    have hdpi := def_pairInterCode_cr (W := W) n
    have h1d : Definable2 W fun k D ↦ k ∈ ZFSet.omega.{u} ∧
        ∃ a ∈ ρ iγ, ZFSet.pair k a ∈ ρ ieα ∧
        ∃ r ∈ powersetIn W (codeBase (zfNat n)), ZFSet.pair (ZFSet.pair s0 a) r ∈ ρ iRrk ∧
        ∃ f ∈ powersetIn W (codeBase (zfNat n)), ZFSet.pair (ZFSet.pair a s0) f ∈ ρ iF ∧
        ∃ nf ∈ powersetIn W (codeBase (zfNat n)),
          (f ⊆ codeBase (zfNat n) ∧ nf = negCode f) ∧
          (r ⊆ codeBase (zfNat n) ∧ nf ⊆ codeBase (zfNat n) ∧
            D = pairInterCode W n r nf) := by zfdef [hdn, hdpi]
    have h2d : Definable2 W fun k D ↦ k ∈ ZFSet.omega.{u} ∧
        (∃ a ∈ W, ZFSet.pair k a ∈ ρ ieα ∧ a ∉ ρ iγ) ∧ D = emptyCode W n := by zfdef
    refine pairSep_mem_with_dom ((h1d.or h2d).of_iff fun σ _ ↦ ?_) omega_mem (powersetIn_mem hcb_m)
    constructor
    · rintro (⟨hk, a, haγ, ham, r, _, hrm, f, _, hfm, nf, _, ⟨hfs, rfl⟩, ⟨_, _, hD⟩⟩ |
        ⟨hk, ⟨a, _, ham, hang⟩, hD⟩)
      · have ha_eq := (heα (σ 0) hk).2 a ham; subst ha_eq
        obtain ⟨⟨_, _, hru⟩, ⟨_, _, hfu⟩⟩ := hrf (σ 0) hk _ ham haγ
        exact ⟨hk, .inl ⟨haγ, by rw [← (hru r).mp hrm, ← (hfu f).mp hfm]; exact hD⟩⟩
      · have ha_eq := (heα (σ 0) hk).2 a ham; subst ha_eq
        exact ⟨hk, .inr ⟨hang, hD⟩⟩
    · rintro ⟨hk, ⟨haγ, hD⟩ | ⟨hang, hD⟩⟩
      · obtain ⟨ha_m, _⟩ := heα (σ 0) hk
        obtain ⟨⟨hrW, hrs, hru⟩, ⟨hfW, hfs, hfu⟩⟩ := hrf (σ 0) hk _ ha_m haγ
        exact .inl ⟨hk, _, haγ, ha_m,
          _, (mem_powersetIn hcb_m).mpr ⟨hrW, hrs⟩, (hru _).mpr rfl,
          _, (mem_powersetIn hcb_m).mpr ⟨hfW, hfs⟩, (hfu _).mpr rfl,
          _, (mem_powersetIn hcb_m).mpr ⟨negCode_mem hfW, negCode_sub_cc hfs⟩,
          ⟨hfs, rfl⟩, ⟨hrs, negCode_sub_cc hfs, hD⟩⟩
      · obtain ⟨ha_m, _⟩ := heα (σ 0) hk
        have haW : apply (ρ ieα) (σ 0) ∈ W :=
          ((mem_heredCardLtIn hθW hθReg.1).mp
            (hH _ (hH _ (hH _ (hρ ieα) ha_m) (ZFSet.mem_pair.mpr (.inr rfl)))
              (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)))).1
        exact .inr ⟨hk, ⟨_, haW, ha_m, hang⟩, hD⟩
  have hu0_sub : u0 ⊆ codeBase (zfNat n) := unionCode_sub_cc
  have hu0_m : u0 ∈ W := unionCode_mem n hg0_m
  have hu0_H : u0 ∈ heredCardLtIn W θ := codeSub_mem_H hθW hθReg hωθ hu0_m hu0_sub
  simp only [φ_all, realize_ex, realize_and, Set.mem_ofPred_eq]
  constructor
  · rintro ⟨s0', hs0'H, c1', hc1'H, u0', hu0'H, hsn, hrc, hu, hpi⟩
    have hτH : ∀ i, envCons u0' (envCons c1' (envCons s0' ρ)) i ∈ heredCardLtIn W θ := fun i ↦ by
      rcases i with _ | _ | _ | j
      · exact hu0'H
      · exact hc1'H
      · exact hs0'H
      · exact hρ j
    have hs0'_eq : s0' = s0 := by
      have := (hφsn _ hτH hc.hω hs_fs (by simp [envCons_succ, hc.h0, zfNat_mem_omega])).mp hsn
      simpa [envCons_zero, envCons_succ, hc.h0] using this
    subst hs0'_eq
    have hc1'_eq : c1' = c1 := by
      have := (hφrc _ hτH).mp hrc
      simp only [envCons_zero, envCons_succ, hc.h0] at this
      exact (hc1u c1').mp this
    subst hc1'_eq
    have hGτ : G (envCons u0' (envCons c1 (envCons s0 ρ))) :=
      ⟨rfl, hs_fs, heα, hrf⟩
    have hc3τ : c3.Valid l m (envCons u0' (envCons c1 (envCons s0 ρ))) :=
      ⟨hc.hω, hc.h0, hc.h1, hc.h2, hc.hfs, hc.hl, hc.hm,
       hc.hcll, hc.hclm, hc.hsh, hc.hcbn, hc.hcbm⟩
    have hu0'_eq : u0' = u0 :=
      (hφu _ hτH hc3τ hGτ).mp hu
    subst hu0'_eq
    exact (hφpi_out _ hτH hc.hω hc.h0 hc.h1 hc.hfs hc1s hu0_sub).mp hpi
  · intro hout
    have hτH : ∀ i, envCons u0 (envCons c1 (envCons s0 ρ)) i ∈ heredCardLtIn W θ := fun i ↦ by
      rcases i with _ | _ | _ | j
      · exact hu0_H
      · exact hc1_H
      · exact hs0_H
      · exact hρ j
    have hc3τ : c3.Valid l m (envCons u0 (envCons c1 (envCons s0 ρ))) :=
      ⟨hc.hω, hc.h0, hc.h1, hc.h2, hc.hfs, hc.hl, hc.hm,
       hc.hcll, hc.hclm, hc.hsh, hc.hcbn, hc.hcbm⟩
    refine ⟨s0, hs0_H, c1, hc1_H, u0, hu0_H,
      (hφsn _ hτH hc.hω hs_fs (by simp [envCons_succ, hc.h0, zfNat_mem_omega])).mpr
        (by simp [envCons_zero, envCons_succ, hc.h0, s0]),
      (hφrc _ hτH).mpr (by
        simp only [envCons_succ, envCons_zero, hc.h0]
        exact (hc1u c1).mpr rfl),
      (hφu _ hτH hc3τ ⟨rfl, hs_fs, heα, hrf⟩).mpr rfl,
      (hφpi_out _ hτH hc.hω hc.h0 hc.h1 hc.hfs hc1s hu0_sub).mpr hout⟩

end TopologyByExample.Forcing.CaptureWideModels
