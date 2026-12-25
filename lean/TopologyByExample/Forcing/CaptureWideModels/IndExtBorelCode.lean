/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.IndExtFanMain
public import TopologyByExample.Forcing.CaptureWideModels.BorelTableRO
public import TopologyByExample.Forcing.CaptureTheta.FanLimits

/-!
# Borel-code helpers and cone conditions for Case 2 (`C_l ↾ B`) steps

Provides the foundational code and regular-open cone tools for
`IndExtState.step_borel`:

1. `padLeftIdx` / `padLeftCode`: shifts every leaf coordinate index of a
   deterministic Borel code `C` of arity `n` by `+ l` to obtain a code of
   arity `l + n` evaluating on `concatTuple l n z x` exactly as `C` on `x`
   (`padLeftCode_mem`, `hasEval_padLeftCode`, `evalCodeOn_padLeftCode`).
2. `def_eq_padLeftCode` and `def_eq_swapBlocksCode`: first-order definability
   of `padLeftCode` and `swapBlocksCode` inside any transitive model `V`.
3. `takeFirst`: extracts the first `l` entries of an `(l + n)`-tuple.
4. `coneCond`: builds the regular-open condition `q₀ ∈ (roPoset (S.iters l).poset).P`
   corresponding to a `BorelConeName` `B₀` over `normPoset (S.iters 0).poset`,
   with exact filter membership equivalences (`coneCond_mem_ro`,
   `coneCond_mem_roFilter_iff`, `coneCond_embed_mem_roFilter_iff`).
5. `pairInterCode_mem_eval` and `evalCodeOn_of_cone_sub`: convenient wrappers
   for combining Cantor Borel codes across extensions.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CaptureVertices CaptureTraces CaptureStart CapturePatterns
open CaptureWide CaptureIteration CaptureIteration.Plan CaptureTheta CaptureBorelStep

/-! ### 1. Helpers -/

private theorem cbMem_bc (V : Set ZFSet.{u}) [TransitiveModel V] (m : ℕ) :
    codeBase.{u} (zfNat m) ∈ V :=
  codeBase_mem (TransitiveModel.trans omega_mem (zfNat_mem_omega m))

private theorem tag_ne01_bc : zfNat.{u} 0 ≠ zfNat 1 := fun h ↦ by
  have := zfNat_injective h; omega

private theorem tag_ne02_bc {a : ZFSet.{u}} : zfNat.{u} 0 ≠ ZFSet.pair (zfNat 2) a := by
  intro h
  have hm : ({zfNat.{u} 2} : ZFSet.{u}) ∈ zfNat.{u} 0 :=
    h ▸ by unfold ZFSet.pair; exact ZFSet.mem_insert _ _
  simp [zfNat] at hm

private theorem tag_ne12_bc {a : ZFSet.{u}} : zfNat.{u} 1 ≠ ZFSet.pair (zfNat 2) a := by
  intro h
  have hm : ({zfNat.{u} 2} : ZFSet.{u}) ∈ zfNat.{u} 1 :=
    h ▸ by unfold ZFSet.pair; exact ZFSet.mem_insert _ _
  have heq : ({zfNat.{u} 2} : ZFSet.{u}) = ∅ := by simpa [zfNat] using hm
  exact ZFSet.notMem_empty _ (heq ▸ ZFSet.mem_singleton.mpr rfl)

private theorem codeLabel_mem_bc {V : Set ZFSet.{u}} [TransitiveModel V] (m : ℕ) :
    codeLabel (zfNat.{u} m) ∈ V := by
  have h0m : zfNat.{u} 0 ∈ V := TransitiveModel.trans (M := V) omega_mem (zfNat_mem_omega 0)
  have h1m : zfNat.{u} 1 ∈ V := TransitiveModel.trans (M := V) omega_mem (zfNat_mem_omega 1)
  have h2m : zfNat.{u} 2 ∈ V := TransitiveModel.trans (M := V) omega_mem (zfNat_mem_omega 2)
  have hnm : zfNat.{u} m ∈ V := TransitiveModel.trans (M := V) omega_mem (zfNat_mem_omega m)
  have hpm := prod_mem omega_mem (prod_mem hnm (prod_mem omega_mem omega_mem))
  have hd : Definable1 V fun y ↦
      ∃ i ∈ zfNat m, ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
        y = ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b)) := by zfdef
  exact union_mem (insert_mem h0m (singleton_mem h1m)) (sep_mem_of_definable hd hpm)

/-! ### 2. `padLeftCode`: shift leaf coordinates `i ↦ l + i` -/

/-- Index shift `i ↦ l + i` for `i ∈ zfNat n`. -/
def padLeftIdx (l n : ℕ) (i : ZFSet.{u}) : ZFSet.{u} := by
  classical
  exact if h : ∃ j : Fin n, i = zfNat j.val then zfNat (l + h.choose.val) else i

/-- `padLeftIdx l n (zfNat j) = zfNat (l + j)` for `j < n`. -/
theorem padLeftIdx_nat {l n j : ℕ} (hj : j < n) :
    padLeftIdx.{u} l n (zfNat j) = zfNat (l + j) := by
  have hex : ∃ a : Fin n, zfNat.{u} j = zfNat a.val := ⟨⟨j, hj⟩, rfl⟩
  unfold padLeftIdx; rw [dite_eq_left hex]
  have := zfNat_injective hex.choose_spec
  congr 1; omega

/-- `padLeftIdx l n` maps `zfNat n` into `zfNat (l + n)`. -/
theorem padLeftIdx_mem {l n : ℕ} {i : ZFSet.{u}} (hi : i ∈ zfNat n) :
    padLeftIdx l n i ∈ zfNat (l + n) := by
  obtain ⟨j, rfl⟩ := index_cases hi
  rw [padLeftIdx_nat j.isLt]
  exact zfNat_mem_iff.mpr (by omega)

/-- First-order definability of `padLeftIdx l n`. -/
theorem def_padLeftIdx {V : Set ZFSet.{u}} [TransitiveModel V] (l n : ℕ) :
    Definable2 V fun i i' ↦ i ∈ zfNat.{u} n ∧ i' = padLeftIdx l n i := by
  have hstep : ∀ d : ℕ, d ≤ n →
      Definable2 V fun i i' ↦ ∃ j : ℕ, j < d ∧ i = zfNat j ∧ i' = zfNat (l + j) := by
    intro d; induction d with
    | zero =>
      intro _
      exact (by zfdef : Definable2 V fun _ _ ↦ False).of_iff
        fun _ _ ↦ ⟨False.elim, fun ⟨_, h, _⟩ ↦ (Nat.not_lt_zero _ h).elim⟩
    | succ d ih =>
      intro hd
      have hprev := ih (by omega)
      have _ : zfNat.{u} d ∈ V := TransitiveModel.trans (M := V) omega_mem (zfNat_mem_omega _)
      have _ : zfNat.{u} (l + d) ∈ V :=
        TransitiveModel.trans (M := V) omega_mem (zfNat_mem_omega _)
      have hone : Definable2 V fun i i' ↦ i = zfNat d ∧ i' = zfNat (l + d) := by zfdef
      exact (hprev.or hone).of_iff fun _ _ ↦
        ⟨fun h ↦ h.elim (fun ⟨j, hj, he⟩ ↦ ⟨j, by omega, he⟩) (fun he ↦ ⟨d, by omega, he⟩),
         fun ⟨j, hj, he⟩ ↦ by
           by_cases hlt : j < d
           · exact .inl ⟨j, hlt, he⟩
           · exact .inr ((by omega : j = d) ▸ he)⟩
  refine (hstep n (le_refl n)).of_iff fun ρ _ ↦ ?_
  constructor
  · rintro ⟨j, hj, h0, h1⟩
    rw [h0, h1]
    exact ⟨zfNat_mem_iff.mpr hj, (padLeftIdx_nat hj).symm⟩
  · rintro ⟨hi, h1⟩
    obtain ⟨j, hj⟩ := index_cases hi
    exact ⟨j.val, j.isLt, hj, by rw [h1, hj, padLeftIdx_nat j.isLt]⟩

/-- Relabel every leaf coordinate `i` of a deterministic Borel code `C` of arity `n`
to `l + i`, yielding a code of arity `l + n` ignoring the first `l` coordinates. -/
def padLeftCode (l n : ℕ) (C : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun w ↦
    ∃ s ∈ finSeqs ZFSet.omega.{u}, ∃ y ∈ codeLabel (zfNat n),
      ZFSet.pair s y ∈ C ∧
      ((y = zfNat 0 ∧ w = ZFSet.pair s y) ∨
       (y = zfNat 1 ∧ w = ZFSet.pair s y) ∨
       (∃ i ∈ zfNat n, ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
         y = ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b)) ∧
         w = ZFSet.pair s (ZFSet.pair (zfNat 2) (ZFSet.pair (padLeftIdx l n i) (ZFSet.pair j b))))))
    (codeBase (zfNat (l + n)))

/-- `padLeftCode l n C ∈ V` whenever `C ∈ V`. -/
theorem padLeftCode_mem {V : Set ZFSet.{u}} [TransitiveModel V] {l n : ℕ} {C : ZFSet.{u}}
    (hC : C ∈ V) : padLeftCode l n C ∈ V := by
  have hdef_p := def_padLeftIdx (V := V) l n
  have _ : codeLabel (zfNat.{u} n) ∈ V := codeLabel_mem_bc n
  have _ : zfNat.{u} 0 ∈ V := TransitiveModel.trans (M := V) omega_mem (zfNat_mem_omega 0)
  have _ : zfNat.{u} 1 ∈ V := TransitiveModel.trans (M := V) omega_mem (zfNat_mem_omega 1)
  have _ : zfNat.{u} 2 ∈ V := TransitiveModel.trans (M := V) omega_mem (zfNat_mem_omega 2)
  have _ : zfNat.{u} n ∈ V := TransitiveModel.trans (M := V) omega_mem (zfNat_mem_omega n)
  have _ : zfNat.{u} (l + n) ∈ V :=
    TransitiveModel.trans (M := V) omega_mem (zfNat_mem_omega (l + n))
  have _ : finSeqs ZFSet.omega.{u} ∈ V := finSeqs_mem_of_mem (M := V) omega_mem
  have _ : ZFSet.omega.{u} ∈ V := omega_mem
  have hd : Definable1 V fun w ↦
      ∃ s ∈ finSeqs ZFSet.omega.{u}, ∃ y ∈ codeLabel (zfNat n),
        ZFSet.pair s y ∈ C ∧
        ((y = zfNat 0 ∧ w = ZFSet.pair s y) ∨
         (y = zfNat 1 ∧ w = ZFSet.pair s y) ∨
         (∃ i ∈ zfNat n, ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
           y = ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b)) ∧
           ∃ i' ∈ zfNat (l + n), (i ∈ zfNat n ∧ i' = padLeftIdx l n i) ∧
           w = ZFSet.pair s (ZFSet.pair (zfNat 2) (ZFSet.pair i' (ZFSet.pair j b))))) := by
    zfdef [hdef_p]
  refine sep_mem_of_definable (hd.of_iff fun _ _ ↦ exists_congr fun _ ↦
    and_congr_right fun _ ↦ exists_congr fun _ ↦ and_congr_right fun _ ↦
      and_congr_right fun _ ↦ or_congr_right (or_congr_right
        (exists_congr fun i ↦ and_congr_right fun hi ↦
          exists_congr fun _ ↦ and_congr_right fun _ ↦
            exists_congr fun _ ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦
              ⟨fun ⟨_, _, ⟨_, he⟩, hw⟩ ↦ he ▸ hw,
               fun hw ↦ ⟨padLeftIdx l n i, padLeftIdx_mem hi, ⟨hi, rfl⟩, hw⟩⟩)))
    (cbMem_bc V (l + n))

set_option linter.longDeclaration false in
/-- `padLeftCode l n C` preserves `HasEval` on Cantor space and evaluates as `C`
on the last `n` coordinates. -/
theorem hasEval_padLeftCode {V : Set ZFSet.{u}} [TransitiveModel V] {l n : ℕ}
    {C A : ZFSet.{u}} (_hC : C ∈ V)
    (he : HasEval V (cantorRealsIn V) (zfNat n) C A) :
    ∃ A' ∈ V, HasEval V (cantorRealsIn V) (zfNat (l + n)) (padLeftCode l n C) A' ∧
      ∀ z ∈ tuples V (cantorRealsIn V) (zfNat l),
      ∀ x ∈ tuples V (cantorRealsIn V) (zfNat n),
        concatTuple l n z x ∈ A' ↔ x ∈ A := by
  have hcr : cantorRealsIn V ∈ V := cantorRealsIn_mem
  have hln_w : zfNat.{u} (l + n) ∈ ZFSet.omega.{u} := zfNat_mem_omega _
  have hn_w : zfNat.{u} n ∈ ZFSet.omega.{u} := zfNat_mem_omega _
  have hTln : tuples V (cantorRealsIn V) (zfNat (l + n)) ∈ V :=
    tuples_mem _ hcr _ (TransitiveModel.trans (M := V) omega_mem hln_w)
  have hTn : tuples V (cantorRealsIn V) (zfNat n) ∈ V :=
    tuples_mem _ hcr _ (TransitiveModel.trans (M := V) omega_mem hn_w)
  obtain ⟨hCsub, hdet, E, hEm, α, hαm, r, hrm, hce, hd0, hA⟩ := he
  have hdomE : dom E ∈ V := dom_mem hEm
  have hdrop_tup : ∀ u ∈ tuples V (cantorRealsIn V) (zfNat (l + n)),
      ∃ v ∈ tuples V (cantorRealsIn V) (zfNat n),
        ∀ i ∈ zfNat n, apply v i = apply u (padLeftIdx l n i) := by
    intro u hu
    have huf := (mem_tuples hcr hln_w).mp hu
    have _ : zfNat.{u} n ∈ V := TransitiveModel.trans (M := V) omega_mem hn_w
    have _ : zfNat.{u} (l + n) ∈ V := TransitiveModel.trans (M := V) omega_mem hln_w
    have _ := TransitiveModel.trans hTln hu
    have hrel : Definable2 V fun i a ↦ ∃ i' ∈ zfNat (l + n),
        (i ∈ zfNat n ∧ i' = padLeftIdx l n i) ∧ a = apply u i' := by
      zfdef [def_padLeftIdx (V := V) l n, def_app, app_mem]
    obtain ⟨v, _, hvf, hveq⟩ := exists_selector_of_definable
      (TransitiveModel.trans (M := V) omega_mem hn_w) hcr hrel fun i hi ↦
        ⟨apply u (padLeftIdx l n i), apply_mem_codomain huf (padLeftIdx_mem hi),
         padLeftIdx l n i, padLeftIdx_mem hi, ⟨hi, rfl⟩, rfl⟩
    refine ⟨v, (mem_tuples hcr hn_w).mpr hvf, fun i hi ↦ ?_⟩
    obtain ⟨_, _, ⟨_, rfl⟩, heq⟩ := hveq i hi; exact heq
  have hdef_map : Definable2 V fun u v ↦
      ∀ i ∈ zfNat n, ∃ i' ∈ zfNat (l + n),
        (i ∈ zfNat n ∧ i' = padLeftIdx l n i) ∧ apply v i = apply u i' := by
    have _ : zfNat.{u} n ∈ V := TransitiveModel.trans (M := V) omega_mem hn_w
    have _ : zfNat.{u} (l + n) ∈ V := TransitiveModel.trans (M := V) omega_mem hln_w
    zfdef [def_padLeftIdx (V := V) l n, def_app, app_mem]
  have hrel_E : Definable2 V fun s B ↦
      B = ZFSet.sep (fun u ↦ ∃ v ∈ tuples V (cantorRealsIn V) (zfNat n),
        (∀ i ∈ zfNat n, apply v i = apply u (padLeftIdx l n i)) ∧ v ∈ apply E s)
        (tuples V (cantorRealsIn V) (zfNat (l + n))) := by
    have h : Definable2 V fun s B ↦ ∀ u ∈ V, u ∈ B ↔
        u ∈ tuples V (cantorRealsIn V) (zfNat (l + n)) ∧
        ∃ v ∈ tuples V (cantorRealsIn V) (zfNat n),
          (∀ i ∈ zfNat n, ∃ i' ∈ zfNat (l + n),
            (i ∈ zfNat n ∧ i' = padLeftIdx l n i) ∧ apply v i = apply u i') ∧
          v ∈ apply E s := by
      zfdef [hdef_map, def_app, app_mem]
    refine h.of_iff fun ρ hρ ↦ ⟨fun hall ↦ ZFSet.ext fun u ↦ ?_, fun heq u _ ↦ ?_⟩
    · by_cases hu : u ∈ V
      · refine (hall u hu).trans ?_; rw [ZFSet.mem_sep]
        exact and_congr_right fun _ ↦ exists_congr fun _ ↦ and_congr_right fun _ ↦
          and_congr_left fun _ ↦ forall₂_congr fun i hi ↦
            ⟨fun ⟨_, _, ⟨_, rfl⟩, ha⟩ ↦ ha,
             fun ha ↦ ⟨padLeftIdx l n i, padLeftIdx_mem hi, ⟨hi, rfl⟩, ha⟩⟩
      · exact ⟨fun h1 ↦ (hu (TransitiveModel.trans (hρ 1) h1)).elim,
          fun h1 ↦ (hu (TransitiveModel.trans hTln (ZFSet.mem_sep.mp h1).1)).elim⟩
    · rw [heq, ZFSet.mem_sep]
      exact and_congr_right fun _ ↦ exists_congr fun _ ↦ and_congr_right fun _ ↦
        and_congr_left fun _ ↦ forall₂_congr fun i hi ↦
          ⟨fun ha ↦ ⟨padLeftIdx l n i, padLeftIdx_mem hi, ⟨hi, rfl⟩, ha⟩,
           fun ⟨_, _, ⟨_, rfl⟩, ha⟩ ↦ ha⟩
  obtain ⟨E', hE'm, hE'f, hE'eq⟩ := exists_selector_of_definable hdomE (powersetIn_mem hTln) hrel_E
    fun s hs ↦ by
      have _ := apply_mem hEm (TransitiveModel.trans hdomE hs)
      have hd : Definable1 V fun u ↦
          ∃ v ∈ tuples V (cantorRealsIn V) (zfNat n),
            (∀ i ∈ zfNat n, ∃ i' ∈ zfNat (l + n),
              (i ∈ zfNat n ∧ i' = padLeftIdx l n i) ∧ apply v i = apply u i') ∧
            v ∈ apply E s := by zfdef [hdef_map]
      have hS := sep_mem_of_definable hd hTln
      have hS_eq : ZFSet.sep (fun u ↦ ∃ v ∈ tuples V (cantorRealsIn V) (zfNat n),
            (∀ i ∈ zfNat n, ∃ i' ∈ zfNat (l + n),
              (i ∈ zfNat n ∧ i' = padLeftIdx l n i) ∧ apply v i = apply u i') ∧
            v ∈ apply E s) (tuples V (cantorRealsIn V) (zfNat (l + n))) =
          ZFSet.sep (fun u ↦ ∃ v ∈ tuples V (cantorRealsIn V) (zfNat n),
            (∀ i ∈ zfNat n, apply v i = apply u (padLeftIdx l n i)) ∧
            v ∈ apply E s) (tuples V (cantorRealsIn V) (zfNat (l + n))) := by
        ext u; simp only [ZFSet.mem_sep]
        exact and_congr_right fun _ ↦ exists_congr fun _ ↦ and_congr_right fun _ ↦
          and_congr_left fun _ ↦ forall₂_congr fun i hi ↦
            ⟨fun ⟨_, _, ⟨_, rfl⟩, ha⟩ ↦ ha,
             fun ha ↦ ⟨padLeftIdx l n i, padLeftIdx_mem hi, ⟨hi, rfl⟩, ha⟩⟩
      rw [← hS_eq]
      exact ⟨_, (mem_powersetIn hTln).mpr ⟨hS, ZFSet.sep_subset⟩, rfl⟩
  have hdet' : ∀ s y₁ y₂, ZFSet.pair s y₁ ∈ padLeftCode l n C →
      ZFSet.pair s y₂ ∈ padLeftCode l n C → y₁ = y₂ := by
    intro s y₁ y₂ h1 h2
    obtain ⟨_, s₁, _, z₁, _, hp₁, hcase₁⟩ := ZFSet.mem_sep.mp h1
    obtain ⟨_, s₂, _, z₂, _, hp₂, hcase₂⟩ := ZFSet.mem_sep.mp h2
    have hmap : ∀ {y z s' : ZFSet.{u}},
        ((z = zfNat 0 ∧ ZFSet.pair s y = ZFSet.pair s' z) ∨
         (z = zfNat 1 ∧ ZFSet.pair s y = ZFSet.pair s' z) ∨
         (∃ i ∈ zfNat n, ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
           z = ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b)) ∧
           ZFSet.pair s y =
             ZFSet.pair s' (ZFSet.pair (zfNat 2)
               (ZFSet.pair (padLeftIdx l n i) (ZFSet.pair j b))))) →
        s' = s ∧ ((z = zfNat 0 ∧ y = zfNat 0) ∨ (z = zfNat 1 ∧ y = zfNat 1) ∨
          ∃ i j b, z = ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b)) ∧
            y = ZFSet.pair (zfNat 2) (ZFSet.pair (padLeftIdx l n i) (ZFSet.pair j b))) := by
      rintro y z s' (⟨hz, he⟩ | ⟨hz, he⟩ | ⟨i, _, j, _, b, _, hz, he⟩)
      · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he; exact ⟨rfl, .inl ⟨hz, hz⟩⟩
      · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he; exact ⟨rfl, .inr (.inl ⟨hz, hz⟩)⟩
      · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he; exact ⟨rfl, .inr (.inr ⟨i, j, b, hz, rfl⟩)⟩
    obtain ⟨rfl, hc₁⟩ := hmap hcase₁
    obtain ⟨rfl, hc₂⟩ := hmap hcase₂
    have hze := hdet _ z₁ z₂ hp₁ hp₂; subst hze
    rcases hc₁ with ⟨hz, hy1⟩ | ⟨hz, hy1⟩ | ⟨i₁, j₁, b₁, hz1, hy1⟩
    · rcases hc₂ with ⟨_, hy2⟩ | ⟨hz2, _⟩ | ⟨_, _, _, hz2, _⟩
      · exact hy1.trans hy2.symm
      · exact (tag_ne01_bc (hz.symm.trans hz2)).elim
      · exact (tag_ne02_bc (hz.symm.trans hz2)).elim
    · rcases hc₂ with ⟨hz2, _⟩ | ⟨_, hy2⟩ | ⟨_, _, _, hz2, _⟩
      · exact (tag_ne01_bc (hz2.symm.trans hz)).elim
      · exact hy1.trans hy2.symm
      · exact (tag_ne12_bc (hz.symm.trans hz2)).elim
    · rcases hc₂ with ⟨hz2, _⟩ | ⟨hz2, _⟩ | ⟨i₂, j₂, b₂, hz2, hy2⟩
      · exact (tag_ne02_bc (hz2.symm.trans hz1)).elim
      · exact (tag_ne12_bc (hz2.symm.trans hz1)).elim
      · obtain ⟨_, hp⟩ := ZFSet.pair_inj.mp (hz1.symm.trans hz2)
        obtain ⟨rfl, hp'⟩ := ZFSet.pair_inj.mp hp
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
        exact hy1.trans hy2.symm
  have hdom_eq : dom E' = dom E := dom_eq_of_isFunc hE'f
  have hmem_pl : ∀ {s y : ZFSet.{u}}, ZFSet.pair s y ∈ C →
      (y = zfNat 0 → ZFSet.pair s y ∈ padLeftCode l n C) ∧
      (y = zfNat 1 → ZFSet.pair s y ∈ padLeftCode l n C) ∧
      (∀ i ∈ zfNat n, ∀ j ∈ ZFSet.omega.{u}, ∀ b ∈ ZFSet.omega.{u},
        y = ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b)) →
        ZFSet.pair s (ZFSet.pair (zfNat 2) (ZFSet.pair (padLeftIdx l n i) (ZFSet.pair j b))) ∈
          padLeftCode l n C) := by
    intro s y hsy
    obtain ⟨hs, hy⟩ := ZFSet.pair_mem_prod.mp (hCsub hsy)
    have hlbl : ∀ z ∈ codeLabel (zfNat (l + n)), ZFSet.pair s z ∈ codeBase (zfNat (l + n)) :=
      fun _ hz ↦ ZFSet.pair_mem_prod.mpr ⟨hs, hz⟩
    have h0l : zfNat.{u} 0 ∈ codeLabel (zfNat (l + n)) :=
      ZFSet.mem_union.mpr (.inl (ZFSet.mem_insert _ _))
    have h1l : zfNat.{u} 1 ∈ codeLabel (zfNat (l + n)) :=
      ZFSet.mem_union.mpr (.inl (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)))
    refine ⟨fun h ↦ ZFSet.mem_sep.mpr ⟨hlbl _ (h ▸ h0l), s, hs, y, hy, hsy, .inl ⟨h, rfl⟩⟩,
      fun h ↦ ZFSet.mem_sep.mpr ⟨hlbl _ (h ▸ h1l), s, hs, y, hy, hsy, .inr (.inl ⟨h, rfl⟩)⟩,
      fun i hi j hj b hb h ↦ ZFSet.mem_sep.mpr
        ⟨hlbl _ (ZFSet.mem_union.mpr (.inr (ZFSet.mem_sep.mpr
          ⟨ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega 2,
            ZFSet.pair_mem_prod.mpr ⟨padLeftIdx_mem hi, ZFSet.pair_mem_prod.mpr ⟨hj, hb⟩⟩⟩,
           _, padLeftIdx_mem hi, j, hj, b, hb, rfl⟩))),
         s, hs, y, hy, hsy, .inr (.inr ⟨i, hi, j, hj, b, hb, h, rfl⟩)⟩⟩
  have huniq_v : ∀ {u v₁ v₂ : ZFSet.{u}},
      v₁ ∈ tuples V (cantorRealsIn V) (zfNat n) →
      v₂ ∈ tuples V (cantorRealsIn V) (zfNat n) →
      (∀ i ∈ zfNat n, apply v₁ i = apply u (padLeftIdx l n i)) →
      (∀ i ∈ zfNat n, apply v₂ i = apply u (padLeftIdx l n i)) → v₁ = v₂ :=
    fun hv₁ hv₂ h1 h2 ↦ func_ext ((mem_tuples hcr hn_w).mp hv₁) ((mem_tuples hcr hn_w).mp hv₂)
      fun i hi ↦ (h1 i hi).trans (h2 i hi).symm
  have hce' : IsCodeEval V (cantorRealsIn V) (zfNat (l + n)) (padLeftCode l n C) E' α r := by
    refine ⟨hce.ord, isFunction_of_isFunc hE'f, hce.rFun, hce.dom_eq.trans hdom_eq.symm,
      fun s hs ↦ by rw [hdom_eq] at hs; exact hce.rank_mem s hs, fun s hs ↦ ?_⟩
    rw [hdom_eq] at hs
    rcases hce.node s hs with ⟨i, hi, j, hj, b, hb, hCs, hEs⟩ |
        ⟨hCs, hsn, hr, hEs⟩ | ⟨hCs, hsn, hEs⟩
    · refine .inl ⟨padLeftIdx l n i, padLeftIdx_mem hi, j, hj, b, hb,
        (hmem_pl hCs).2.2 i hi j hj b hb rfl, ?_⟩
      rw [hE'eq s hs, hEs]; ext u; simp only [ZFSet.mem_sep, cylSet]
      refine and_congr_right fun hu ↦ ?_
      obtain ⟨v, hv, hveq⟩ := hdrop_tup u hu
      exact ⟨fun ⟨v', hv', hv'eq, _, h⟩ ↦ by
          have := huniq_v hv' hv hv'eq hveq; subst this; rwa [← hveq i hi],
        fun h ↦ ⟨v, hv, hveq, hv, by rwa [hveq i hi]⟩⟩
    · refine .inr (.inl ⟨(hmem_pl hCs).1 rfl, by rwa [hdom_eq], hr, ?_⟩)
      rw [hE'eq s hs, hEs]; ext u; simp only [ZFSet.mem_sep, CaptureTraces.mem_neg]
      rw [hE'eq _ hsn, ZFSet.mem_sep]
      refine and_congr_right fun hu ↦ ?_
      obtain ⟨v, hv, hveq⟩ := hdrop_tup u hu
      constructor
      · rintro ⟨v', hv', hv'eq, _, hnot⟩ ⟨_, v'', hv'', hv''eq, hmem⟩
        exact hnot ((huniq_v hv' hv hv'eq hveq) ▸ (huniq_v hv'' hv hv''eq hveq) ▸ hmem)
      · intro hnot
        exact ⟨v, hv, hveq, hv, fun hm ↦ hnot ⟨hu, v, hv, hveq, hm⟩⟩
    · refine .inr (.inr ⟨(hmem_pl hCs).2.1 rfl, by rwa [hdom_eq], ?_⟩)
      rw [hE'eq s hs, hEs]; ext u; simp only [ZFSet.mem_sep]
      refine and_congr_right fun hu ↦ ?_
      obtain ⟨v, hv, hveq⟩ := hdrop_tup u hu
      constructor
      · rintro ⟨v', hv', hv'eq, _, m, hm, hvm⟩
        exact ⟨m, hm, by rw [hE'eq _ (hsn m hm).1, ZFSet.mem_sep]; exact ⟨hu, v', hv', hv'eq, hvm⟩⟩
      · rintro ⟨m, hm, hum⟩
        rw [hE'eq _ (hsn m hm).1, ZFSet.mem_sep] at hum
        obtain ⟨_, v', hv', hv'eq, hvm⟩ := hum
        exact ⟨v', hv', hv'eq, hv', m, hm, hvm⟩
  have hEv' : HasEval V (cantorRealsIn V) (zfNat (l + n)) (padLeftCode l n C) (apply E' ∅) :=
    ⟨ZFSet.sep_subset, hdet', E', hE'm, α, hαm, r, hrm, hce', hdom_eq.symm ▸ hd0, rfl⟩
  refine ⟨apply E' ∅, apply_mem hE'm (empty_mem V), hEv', fun z hz x hx ↦ ?_⟩
  rw [hE'eq ∅ hd0, ZFSet.mem_sep, hA]
  have hzx := concatTuple_mem_cantor hz hx
  have hpl : ∀ i ∈ zfNat n,
      apply x i = apply (concatTuple l n z x) (padLeftIdx l n i) := by
    intro i hi; obtain ⟨j, rfl⟩ := index_cases hi
    rw [padLeftIdx_nat j.isLt, apply_concatTuple_add' j.isLt]
  constructor
  · rintro ⟨_, v, hv, hveq, hvA⟩
    exact (huniq_v hv hx hveq hpl) ▸ hvA
  · intro hA'
    exact ⟨hzx, x, hx, hpl, hA'⟩

/-- `evalCodeOn` form of `hasEval_padLeftCode` across any extension `W ⊇ V`. -/
theorem evalCodeOn_padLeftCode {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
    (hVW : V ⊆ W) {l n : ℕ} {C A z x : ZFSet.{u}}
    (hC : C ∈ V) (he : HasEval V (cantorRealsIn V) (zfNat n) C A)
    (hz : z ∈ tuples W (cantorRealsIn W) (zfNat l))
    (hx : x ∈ tuples W (cantorRealsIn W) (zfNat n)) :
    evalCodeOn W (l + n) (padLeftCode l n C) (concatTuple l n z x) ↔ evalCodeOn W n C x := by
  obtain ⟨AW, -, heW⟩ := hasEval_cantor_lift hVW hC he
  obtain ⟨A', -, he', hiff⟩ := hasEval_padLeftCode (hVW hC) heW
  rw [evalCodeOn_iff_of_hasEval he', evalCodeOn_iff_of_hasEval heW]
  exact hiff z hz x hx

/-- First-order definability of `D = padLeftCode l n C` in any transitive model `V`. -/
theorem def_eq_padLeftCode {V : Set ZFSet.{u}} [TransitiveModel V] (l n : ℕ) :
    Definable2 V fun D C ↦ D = padLeftCode l n C := by
  have _ : codeBase.{u} (zfNat (l + n)) ∈ V := cbMem_bc V (l + n)
  have _ : codeLabel (zfNat.{u} n) ∈ V := codeLabel_mem_bc n
  have _ : zfNat.{u} 0 ∈ V := TransitiveModel.trans (M := V) omega_mem (zfNat_mem_omega 0)
  have _ : zfNat.{u} 1 ∈ V := TransitiveModel.trans (M := V) omega_mem (zfNat_mem_omega 1)
  have _ : zfNat.{u} 2 ∈ V := TransitiveModel.trans (M := V) omega_mem (zfNat_mem_omega 2)
  have _ : zfNat.{u} n ∈ V := TransitiveModel.trans (M := V) omega_mem (zfNat_mem_omega n)
  have _ : zfNat.{u} (l + n) ∈ V :=
    TransitiveModel.trans (M := V) omega_mem (zfNat_mem_omega (l + n))
  have _ : finSeqs ZFSet.omega.{u} ∈ V := finSeqs_mem_of_mem (M := V) omega_mem
  have _ : ZFSet.omega.{u} ∈ V := omega_mem
  have hdef_p := def_padLeftIdx (V := V) l n
  refine definable_op₁ (padLeftCode l n) (fun _ hC ↦ padLeftCode_mem hC) ?_
  have hd : Definable2 V fun w C ↦ w ∈ codeBase (zfNat (l + n)) ∧
      ∃ s ∈ finSeqs ZFSet.omega.{u}, ∃ y ∈ codeLabel (zfNat n),
        ZFSet.pair s y ∈ C ∧
        ((y = zfNat 0 ∧ w = ZFSet.pair s y) ∨
         (y = zfNat 1 ∧ w = ZFSet.pair s y) ∨
         (∃ i ∈ zfNat n, ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
           y = ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b)) ∧
           ∃ i' ∈ zfNat (l + n), (i ∈ zfNat n ∧ i' = padLeftIdx l n i) ∧
           w = ZFSet.pair s (ZFSet.pair (zfNat 2) (ZFSet.pair i' (ZFSet.pair j b))))) := by
    zfdef [hdef_p]
  exact hd.of_iff fun _ _ ↦ by
    dsimp only; unfold padLeftCode; rw [ZFSet.mem_sep]
    exact and_congr_right fun _ ↦ exists_congr fun _ ↦
      and_congr_right fun _ ↦ exists_congr fun _ ↦ and_congr_right fun _ ↦
        and_congr_right fun _ ↦ or_congr_right (or_congr_right
          (exists_congr fun i ↦ and_congr_right fun hi ↦
            exists_congr fun _ ↦ and_congr_right fun _ ↦
              exists_congr fun _ ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦
                ⟨fun ⟨_, _, ⟨_, he⟩, hw⟩ ↦ he ▸ hw,
                 fun hw ↦ ⟨padLeftIdx l n i, padLeftIdx_mem hi, ⟨hi, rfl⟩, hw⟩⟩))

/-- First-order definability of `D = swapBlocksCode n k C` in any transitive model `V`. -/
theorem def_eq_swapBlocksCode {V : Set ZFSet.{u}} [TransitiveModel V] (n k : ℕ) :
    Definable2 V fun D C ↦ D = swapBlocksCode n k C := by
  have _ : codeBase.{u} (zfNat (k + n)) ∈ V := cbMem_bc V (k + n)
  have _ : codeLabel (zfNat.{u} (n + k)) ∈ V := codeLabel_mem_bc (n + k)
  have _ : zfNat.{u} 0 ∈ V := TransitiveModel.trans (M := V) omega_mem (zfNat_mem_omega 0)
  have _ : zfNat.{u} 1 ∈ V := TransitiveModel.trans (M := V) omega_mem (zfNat_mem_omega 1)
  have _ : zfNat.{u} 2 ∈ V := TransitiveModel.trans (M := V) omega_mem (zfNat_mem_omega 2)
  have _ : zfNat.{u} (n + k) ∈ V :=
    TransitiveModel.trans (M := V) omega_mem (zfNat_mem_omega (n + k))
  have _ : zfNat.{u} (k + n) ∈ V :=
    TransitiveModel.trans (M := V) omega_mem (zfNat_mem_omega (k + n))
  have _ : finSeqs ZFSet.omega.{u} ∈ V := finSeqs_mem_of_mem (M := V) omega_mem
  have _ : ZFSet.omega.{u} ∈ V := omega_mem
  have hdef_sw := def_swapIdx (V := V) n k
  refine definable_op₁ (swapBlocksCode n k) (fun _ hC ↦ swapBlocksCode_mem hC) ?_
  have hd : Definable2 V fun w C ↦ w ∈ codeBase (zfNat (k + n)) ∧
      ∃ s ∈ finSeqs ZFSet.omega.{u}, ∃ y ∈ codeLabel (zfNat (n + k)),
        ZFSet.pair s y ∈ C ∧
        ((y = zfNat 0 ∧ w = ZFSet.pair s y) ∨
         (y = zfNat 1 ∧ w = ZFSet.pair s y) ∨
         (∃ i ∈ zfNat (n + k), ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
           y = ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b)) ∧
           ∃ i' ∈ zfNat (k + n), (i ∈ zfNat (n + k) ∧ i' = swapIdx n k i) ∧
           w = ZFSet.pair s (ZFSet.pair (zfNat 2) (ZFSet.pair i' (ZFSet.pair j b))))) := by
    zfdef [hdef_sw]
  exact hd.of_iff fun _ _ ↦ by
    dsimp only; unfold swapBlocksCode; rw [ZFSet.mem_sep]
    exact and_congr_right fun _ ↦ exists_congr fun _ ↦
      and_congr_right fun _ ↦ exists_congr fun _ ↦ and_congr_right fun _ ↦
        and_congr_right fun _ ↦ or_congr_right (or_congr_right
          (exists_congr fun i ↦ and_congr_right fun hi ↦
            exists_congr fun _ ↦ and_congr_right fun _ ↦
              exists_congr fun _ ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦
                ⟨fun ⟨_, _, ⟨_, he⟩, hw⟩ ↦ he ▸ hw,
                 fun hw ↦ ⟨swapIdx n k i, swapIdx_mem hi, ⟨hi, rfl⟩, hw⟩⟩))

/-! ### 3. `takeFirst` and regular-open cone condition `coneCond` -/

/-- Extract the first `l` entries of an `(l + n)`-tuple. -/
def takeFirst (l _n : ℕ) (z : ZFSet.{u}) : ZFSet.{u} :=
  zfFinSeq l fun i : Fin l ↦ apply z (zfNat i.val)

/-- `takeFirst l n (concatTuple l n z x) = z` for tuples `z, x`. -/
theorem takeFirst_concatTuple {V : Set ZFSet.{u}} [TransitiveModel V] {X : ZFSet.{u}}
    (hX : X ∈ V) {l n : ℕ} {z x : ZFSet.{u}}
    (hz : z ∈ tuples V X (zfNat l)) (_hx : x ∈ tuples V X (zfNat n)) :
    takeFirst l n (concatTuple l n z x) = z := by
  have hzf := (mem_tuples hX (zfNat_mem_omega l)).mp hz
  have htf : ZFSet.IsFunc (zfNat l) X (takeFirst l n (concatTuple l n z x)) :=
    tuple_func fun i ↦ by
      rw [apply_concatTuple_lt' i.isLt]
      exact apply_mem_codomain hzf (index_mem i)
  refine func_ext htf hzf fun idx hidx ↦ ?_
  obtain ⟨i, rfl⟩ := index_cases hidx
  change apply (zfFinSeq l fun j : Fin l ↦ apply (concatTuple l n z x) (zfNat j.val))
    (zfNat i.val) = _
  rw [tuple_apply, apply_concatTuple_lt' i.isLt]

/-- `concatTuple l n (takeFirst l n w) (dropFirst l n w) = w` for an `(l + n)`-tuple `w`. -/
theorem concatTuple_takeFirst_dropFirst {V : Set ZFSet.{u}} [TransitiveModel V] {X : ZFSet.{u}}
    (hX : X ∈ V) {l n : ℕ} {w : ZFSet.{u}} (hw : w ∈ tuples V X (zfNat (l + n))) :
    concatTuple l n (takeFirst l n w) (dropFirst l n w) = w := by
  have hwf := (mem_tuples hX (zfNat_mem_omega (l + n))).mp hw
  have htf : takeFirst l n w ∈ tuples V X (zfNat l) :=
    (mem_tuples hX (zfNat_mem_omega l)).mpr (tuple_func fun i ↦
      apply_mem_codomain hwf (index_mem ⟨i.val, by omega⟩))
  have hdf : dropFirst l n w ∈ tuples V X (zfNat n) :=
    (mem_tuples hX (zfNat_mem_omega n)).mpr (tuple_func fun i ↦
      apply_mem_codomain hwf (index_mem ⟨l + i.val, by omega⟩))
  refine func_ext ((mem_tuples hX (zfNat_mem_omega (l + n))).mp
      (concatTuple_mem_tuples hX htf hdf)) hwf fun idx hidx ↦ ?_
  obtain ⟨i, rfl⟩ := index_cases hidx
  by_cases hi : i.val < l
  · rw [apply_concatTuple_lt' hi]
    exact tuple_apply (f := fun j : Fin l ↦ apply w (zfNat j.val)) ⟨i.val, hi⟩
  · have he : i.val = l + (i.val - l) := by omega
    rw [he, apply_concatTuple_add' (by omega)]
    exact tuple_apply (f := fun j : Fin n ↦ apply w (zfNat (l + j.val))) ⟨i.val - l, by omega⟩


end TopologyByExample.Forcing.CaptureWideModels
