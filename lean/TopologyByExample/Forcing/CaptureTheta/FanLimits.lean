/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureTheta.FanUltraProps
public import TopologyByExample.Forcing.CaptureRank.Borel

/-!
# Reading tables, block substitution, and `CaptureRank.Limits` for lifted families

We prepare the core ingredients for constructing a Laver-fan (`L`) step over
a `ReadTupleTower M X`:

1. `swapBlocksCode`, `exists_substLastCode`: swap blocks `[0, n)` and `[n, n+k)`
   in a deterministic Borel code of arity `n + k` and apply
   `DetCodeSub.exists_substFirstCode` to substitute a fixed tuple `y ∈ (2^ω)^k`
   into the last `k` coordinates.
2. `exists_cantor_code_of_name`: from a reading table `f_read ∈ W₀` on `P.P`
   (for ccc `P`), every `A ∈ powersetIn W ω` is covered by an internal sequence
   `R ∈ funsIn W₀ ω (borel W₀ X n)` matching `hcov` of `FanUltraProps`.
3. `familyLift`: lifts a `CaptureIteration.IsFamily` `U₀` (encoded by its
   `pairOfUltraC` family) across `n` extra vertices, proving `familyLift_isFamily`,
   `familyLift_extends`, `familyLift_ext_iff`, and `familyLift_limits`
   (`CaptureRank.Limits` in every `M[G_n]`).

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureTheta

open TransitiveModel CaptureVertices CaptureTraces CaptureBorelStep
open CaptureFrame CaptureIteration CaptureFan

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {M : CTM.{u}} {P : ForcingPoset M.carrier}
  {X S U₀ C A B x y z : ZFSet.{u}} {n k : ℕ}

/-! ### 1. Helpers -/

private theorem cbMem' (V : Set ZFSet.{u}) [TransitiveModel V] (m : ℕ) :
    codeBase.{u} (zfNat m) ∈ V :=
  codeBase_mem (TransitiveModel.trans omega_mem (zfNat_mem_omega m))

private theorem tag_ne01' : zfNat.{u} 0 ≠ zfNat 1 := fun h ↦ by
  have := zfNat_injective h; omega

private theorem tag_ne02' {a : ZFSet.{u}} : zfNat.{u} 0 ≠ ZFSet.pair (zfNat 2) a := by
  intro h
  have hm : ({zfNat.{u} 2} : ZFSet.{u}) ∈ zfNat.{u} 0 :=
    h ▸ by unfold ZFSet.pair; exact ZFSet.mem_insert _ _
  simp [zfNat] at hm

private theorem tag_ne12' {a : ZFSet.{u}} : zfNat.{u} 1 ≠ ZFSet.pair (zfNat 2) a := by
  intro h
  have hm : ({zfNat.{u} 2} : ZFSet.{u}) ∈ zfNat.{u} 1 :=
    h ▸ by unfold ZFSet.pair; exact ZFSet.mem_insert _ _
  have heq : ({zfNat.{u} 2} : ZFSet.{u}) = ∅ := by simpa [zfNat] using hm
  exact ZFSet.notMem_empty _ (heq ▸ ZFSet.mem_singleton.mpr rfl)

private theorem pair_lr_mem' {a b : ZFSet.{u}} (hp : ZFSet.pair a b ∈ V) : a ∈ V ∧ b ∈ V :=
  ⟨TransitiveModel.trans (TransitiveModel.trans hp (by
      unfold ZFSet.pair; exact ZFSet.mem_insert _ _)) (ZFSet.mem_singleton.mpr rfl),
   TransitiveModel.trans (TransitiveModel.trans hp (by
      unfold ZFSet.pair; exact ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)))
      (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl))⟩

/-- Swap index `i ∈ zfNat (n + k)` between blocks `[0, n)` and `[n, n + k)`. -/
def swapIdx (n k : ℕ) (i : ZFSet.{u}) : ZFSet.{u} := by
  classical
  exact if i ∈ zfNat.{u} n then
    if h : ∃ j : Fin n, i = zfNat j.val then zfNat (k + h.choose.val) else i
  else
    if h : ∃ j : Fin k, i = zfNat (n + j.val) then zfNat h.choose.val else i

/-- `swapIdx n k (zfNat a) = zfNat (k + a)` for `a < n`. -/
theorem swapIdx_lt {a : ℕ} (ha : a < n) :
    swapIdx.{u} n k (zfNat a) = zfNat (k + a) := by
  have h1 : zfNat.{u} a ∈ zfNat n := zfNat_mem_iff.mpr ha
  have h2 : ∃ j : Fin n, zfNat.{u} a = zfNat j.val := ⟨⟨a, ha⟩, rfl⟩
  unfold swapIdx
  simp only [ite_eq_left h1, dite_eq_left h2]
  have := zfNat_injective h2.choose_spec
  congr 1; omega

/-- `swapIdx n k (zfNat (n + b)) = zfNat b` for `b < k`. -/
theorem swapIdx_add {b : ℕ} (hb : b < k) :
    swapIdx.{u} n k (zfNat (n + b)) = zfNat b := by
  have h1 : zfNat.{u} (n + b) ∉ zfNat n := fun h ↦ by
    have := zfNat_mem_iff.mp h; omega
  have h2 : ∃ j : Fin k, zfNat.{u} (n + b) = zfNat (n + j.val) := ⟨⟨b, hb⟩, rfl⟩
  unfold swapIdx
  simp only [ite_eq_right h1, dite_eq_left h2]
  have := zfNat_injective h2.choose_spec
  congr 1; omega

/-- `swapIdx n k` maps `zfNat (n + k)` into `zfNat (k + n)`. -/
theorem swapIdx_mem {i : ZFSet.{u}} (hi : i ∈ zfNat (n + k)) :
    swapIdx n k i ∈ zfNat (k + n) := by
  obtain ⟨j, rfl⟩ := index_cases hi
  by_cases hj : j.val < n
  · rw [swapIdx_lt hj]; exact zfNat_mem_iff.mpr (by omega)
  · have he : j.val = n + (j.val - n) := by omega
    rw [he, swapIdx_add (by omega)]; exact zfNat_mem_iff.mpr (by omega)

/-- `swapIdx n k` is definable in any transitive model `V`. -/
theorem def_swapIdx (n k : ℕ) :
    Definable2 V fun i i' ↦ i ∈ zfNat.{u} (n + k) ∧ i' = swapIdx n k i := by
  have hstep : ∀ d : ℕ,
      Definable2 V fun i i' ↦ ∃ m : ℕ, m < d ∧
        i = zfNat m ∧ i' = swapIdx n k (zfNat m) := by
    intro d
    induction d with
    | zero =>
      exact (by zfdef : Definable2 V fun _ _ ↦ False).of_iff
        fun _ _ ↦ ⟨False.elim, fun ⟨_, hm, _⟩ ↦ (Nat.not_lt_zero _ hm).elim⟩
    | succ d ih =>
      have hdm : zfNat.{u} d ∈ V := TransitiveModel.trans (M := V) omega_mem (zfNat_mem_omega d)
      have hsm : swapIdx.{u} n k (zfNat d) ∈ V := by
        by_cases hlt : d < n
        · rw [swapIdx_lt hlt]
          exact TransitiveModel.trans (M := V) omega_mem (zfNat_mem_omega _)
        · by_cases hlt2 : d < n + k
          · have he : d = n + (d - n) := by omega
            rw [he, swapIdx_add (by omega)]
            exact TransitiveModel.trans (M := V) omega_mem (zfNat_mem_omega _)
          · have h1 : zfNat.{u} d ∉ zfNat n := fun h ↦ hlt (zfNat_mem_iff.mp h)
            have h2 : ¬ ∃ j : Fin k, zfNat.{u} d = zfNat (n + j.val) := fun ⟨j, hj⟩ ↦ by
              have := zfNat_injective hj; omega
            unfold swapIdx; simp only [ite_eq_right h1, dite_eq_right h2]; exact hdm
      have hone : Definable2 V fun i i' ↦
          i = zfNat d ∧ i' = swapIdx n k (zfNat d) := by zfdef
      exact (ih.or hone).of_iff fun ρ _ ↦
        ⟨fun h ↦ h.elim (fun ⟨m, hm, he⟩ ↦ ⟨m, by omega, he⟩) (fun he ↦ ⟨d, by omega, he⟩),
         fun ⟨m, hm, he⟩ ↦ by
           by_cases hlt : m < d
           · exact .inl ⟨m, hlt, he⟩
           · have hmd : m = d := by omega
             exact .inr (hmd ▸ he)⟩
  exact (hstep (n + k)).of_iff fun ρ _ ↦ by
    constructor
    · rintro ⟨m, hm, h0, h1⟩
      exact ⟨h0 ▸ zfNat_mem_iff.mpr hm, h0 ▸ h1⟩
    · rintro ⟨hi, h1⟩
      obtain ⟨j, hj⟩ := index_cases hi
      exact ⟨j.val, j.isLt, hj, hj ▸ h1⟩

/-- Relabel every leaf coordinate of a deterministic code `C` of arity `n + k`
by swapping blocks `[0, n)` and `[n, n + k)`. -/
def swapBlocksCode (n k : ℕ) (C : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun w ↦
    ∃ s ∈ finSeqs ZFSet.omega.{u}, ∃ y ∈ codeLabel (zfNat (n + k)),
      ZFSet.pair s y ∈ C ∧
      ((y = zfNat 0 ∧ w = ZFSet.pair s y) ∨
       (y = zfNat 1 ∧ w = ZFSet.pair s y) ∨
       (∃ i ∈ zfNat (n + k), ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
         y = ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b)) ∧
         w = ZFSet.pair s (ZFSet.pair (zfNat 2) (ZFSet.pair (swapIdx n k i) (ZFSet.pair j b))))))
    (codeBase (zfNat (k + n)))

/-- `swapBlocksCode n k C ∈ V` whenever `C ∈ V`. -/
theorem swapBlocksCode_mem (hC : C ∈ V) : swapBlocksCode n k C ∈ V := by
  have hdef_sw := def_swapIdx (V := V) n k
  have hnm : zfNat.{u} (n + k) ∈ V := TransitiveModel.trans (M := V) omega_mem (zfNat_mem_omega _)
  have hlm : codeLabel (zfNat.{u} (n + k)) ∈ V := by
    have h0m : zfNat.{u} 0 ∈ V := TransitiveModel.trans (M := V) omega_mem (zfNat_mem_omega 0)
    have h1m : zfNat.{u} 1 ∈ V := TransitiveModel.trans (M := V) omega_mem (zfNat_mem_omega 1)
    have h2m : zfNat.{u} 2 ∈ V := TransitiveModel.trans (M := V) omega_mem (zfNat_mem_omega 2)
    have hpm := prod_mem omega_mem (prod_mem hnm (prod_mem omega_mem omega_mem))
    have hd : Definable1 V fun y ↦
        ∃ i ∈ zfNat (n + k), ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
          y = ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b)) := by zfdef
    exact union_mem (insert_mem h0m (singleton_mem h1m)) (sep_mem_of_definable hd hpm)
  have h0m : zfNat.{u} 0 ∈ V := TransitiveModel.trans (M := V) omega_mem (zfNat_mem_omega 0)
  have h1m : zfNat.{u} 1 ∈ V := TransitiveModel.trans (M := V) omega_mem (zfNat_mem_omega 1)
  have h2m : zfNat.{u} 2 ∈ V := TransitiveModel.trans (M := V) omega_mem (zfNat_mem_omega 2)
  have hknm : zfNat.{u} (k + n) ∈ V := TransitiveModel.trans (M := V) omega_mem (zfNat_mem_omega _)
  have hdef : Definable1 V fun w ↦
      ∃ s ∈ finSeqs ZFSet.omega.{u}, ∃ y ∈ codeLabel (zfNat (n + k)),
        ZFSet.pair s y ∈ C ∧
        ((y = zfNat 0 ∧ w = ZFSet.pair s y) ∨
         (y = zfNat 1 ∧ w = ZFSet.pair s y) ∨
         (∃ i ∈ zfNat (n + k), ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
           y = ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b)) ∧
           ∃ i' ∈ zfNat (k + n), (i ∈ zfNat (n + k) ∧ i' = swapIdx n k i) ∧
           w = ZFSet.pair s (ZFSet.pair (zfNat 2) (ZFSet.pair i' (ZFSet.pair j b))))) := by
    have h1 : Definable1 V fun w ↦
        ∃ s ∈ finSeqs ZFSet.omega.{u}, ∃ y ∈ codeLabel (zfNat (n + k)),
          ZFSet.pair s y ∈ C ∧
          ((y = zfNat 0 ∧ w = ZFSet.pair s y) ∨
           (y = zfNat 1 ∧ w = ZFSet.pair s y) ∨
           (∃ i ∈ zfNat (n + k), ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
             y = ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b)) ∧
             ∃ i' ∈ zfNat (k + n), (i ∈ zfNat (n + k) ∧ i' = swapIdx n k i) ∧
             w = ZFSet.pair s (ZFSet.pair (zfNat 2) (ZFSet.pair i' (ZFSet.pair j b))))) := by
      have _ := finSeqs_mem_of_mem (M := V) omega_mem
      have _ := omega_mem (M := V)
      zfdef [hdef_sw]
    exact h1
  refine sep_mem_of_definable (hdef.of_iff fun _ _ ↦ exists_congr fun s ↦
    and_congr_right fun _ ↦ exists_congr fun y ↦ and_congr_right fun _ ↦
      and_congr_right fun _ ↦ or_congr_right (or_congr_right
        (exists_congr fun i ↦ and_congr_right fun hi ↦
          exists_congr fun j ↦ and_congr_right fun _ ↦
            exists_congr fun b ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦
              ⟨fun ⟨_, _, ⟨_, he⟩, hw⟩ ↦ he ▸ hw,
               fun hw ↦ ⟨swapIdx n k i, swapIdx_mem hi, ⟨hi, rfl⟩, hw⟩⟩)))
    (cbMem' V (k + n))

set_option linter.longDeclaration false in
/-- `swapBlocksCode` preserves `HasEval` on Cantor space and swaps the two blocks. -/
theorem hasEval_swapBlocksCode (_hC : C ∈ V)
    (he : HasEval V (cantorRealsIn V) (zfNat (n + k)) C A) :
    ∃ A' ∈ V, HasEval V (cantorRealsIn V) (zfNat (k + n)) (swapBlocksCode n k C) A' ∧
      ∀ x ∈ tuples V (cantorRealsIn V) (zfNat k),
      ∀ y ∈ tuples V (cantorRealsIn V) (zfNat n),
        concatTuple k n x y ∈ A' ↔ concatTuple n k y x ∈ A := by
  have hcr : cantorRealsIn V ∈ V := cantorRealsIn_mem
  have hkn_w : zfNat.{u} (k + n) ∈ ZFSet.omega.{u} := zfNat_mem_omega _
  have hnk_w : zfNat.{u} (n + k) ∈ ZFSet.omega.{u} := zfNat_mem_omega _
  have hTkn : tuples V (cantorRealsIn V) (zfNat (k + n)) ∈ V :=
    tuples_mem _ hcr _ (TransitiveModel.trans (M := V) omega_mem hkn_w)
  obtain ⟨hCsub, hdet, E, hEm, α, hαm, r, hrm, hce, hd0, hA⟩ := he
  have hdomE : dom E ∈ V := dom_mem hEm
  have hswap_tup : ∀ u ∈ tuples V (cantorRealsIn V) (zfNat (k + n)),
      ∃ v ∈ tuples V (cantorRealsIn V) (zfNat (n + k)),
        ∀ i ∈ zfNat (n + k), apply v i = apply u (swapIdx n k i) := by
    intro u hu
    have huf := (mem_tuples hcr hkn_w).mp hu
    have hdef_sw := def_swapIdx (V := V) n k
    have hrel : Definable2 V fun i a ↦ ∃ i' ∈ zfNat (k + n),
        (i ∈ zfNat (n + k) ∧ i' = swapIdx n k i) ∧ a = apply u i' := by
      have _ := TransitiveModel.trans hTkn hu
      have _ : zfNat.{u} (k + n) ∈ V := TransitiveModel.trans (M := V) omega_mem hkn_w
      have _ : zfNat.{u} (n + k) ∈ V := TransitiveModel.trans (M := V) omega_mem hnk_w
      zfdef [hdef_sw, def_app, app_mem]
    obtain ⟨v, hvm, hvf, hveq⟩ := exists_selector_of_definable
      (TransitiveModel.trans (M := V) omega_mem hnk_w) hcr hrel fun i hi ↦
        ⟨apply u (swapIdx n k i), apply_mem_codomain huf (swapIdx_mem hi),
         swapIdx n k i, swapIdx_mem hi, ⟨hi, rfl⟩, rfl⟩
    refine ⟨v, (mem_tuples hcr hnk_w).mpr hvf, fun i hi ↦ ?_⟩
    obtain ⟨_, _, ⟨_, rfl⟩, heq⟩ := hveq i hi
    exact heq
  have hdef_map : Definable2 V fun u v ↦
      ∀ i ∈ zfNat (n + k), ∃ i' ∈ zfNat (k + n),
        (i ∈ zfNat (n + k) ∧ i' = swapIdx n k i) ∧ apply v i = apply u i' := by
    have _ : zfNat.{u} (n + k) ∈ V := TransitiveModel.trans omega_mem hnk_w
    have _ : zfNat.{u} (k + n) ∈ V := TransitiveModel.trans omega_mem hkn_w
    zfdef [def_swapIdx (V := V) n k, def_app, app_mem]
  have hrel_E : Definable2 V fun s B ↦
      B = ZFSet.sep (fun u ↦ ∃ v ∈ tuples V (cantorRealsIn V) (zfNat (n + k)),
        (∀ i ∈ zfNat (n + k), apply v i = apply u (swapIdx n k i)) ∧ v ∈ apply E s)
        (tuples V (cantorRealsIn V) (zfNat (k + n))) := by
    have hTn : tuples V (cantorRealsIn V) (zfNat (n + k)) ∈ V :=
      tuples_mem _ hcr _ (TransitiveModel.trans omega_mem hnk_w)
    have h : Definable2 V fun s B ↦ ∀ u ∈ V, u ∈ B ↔
        u ∈ tuples V (cantorRealsIn V) (zfNat (k + n)) ∧
        ∃ v ∈ tuples V (cantorRealsIn V) (zfNat (n + k)),
          (∀ i ∈ zfNat (n + k), ∃ i' ∈ zfNat (k + n),
            (i ∈ zfNat (n + k) ∧ i' = swapIdx n k i) ∧ apply v i = apply u i') ∧
          v ∈ apply E s := by
      zfdef [hdef_map, def_app, app_mem]
    refine h.of_iff fun ρ hρ ↦ ⟨fun hall ↦ ZFSet.ext fun u ↦ ?_, fun heq u _ ↦ ?_⟩
    · by_cases hu : u ∈ V
      · refine (hall u hu).trans ?_
        rw [ZFSet.mem_sep]
        exact and_congr_right fun _ ↦ exists_congr fun v ↦ and_congr_right fun _ ↦
          and_congr_left fun _ ↦ forall₂_congr fun i hi ↦
            ⟨fun ⟨_, _, ⟨_, rfl⟩, ha⟩ ↦ ha, fun ha ↦ ⟨swapIdx n k i, swapIdx_mem hi, ⟨hi, rfl⟩, ha⟩⟩
      · exact ⟨fun h1 ↦ (hu (TransitiveModel.trans (hρ 1) h1)).elim,
          fun h1 ↦ (hu (TransitiveModel.trans hTkn (ZFSet.mem_sep.mp h1).1)).elim⟩
    · rw [heq, ZFSet.mem_sep]
      exact and_congr_right fun _ ↦ exists_congr fun v ↦ and_congr_right fun _ ↦
        and_congr_left fun _ ↦ forall₂_congr fun i hi ↦
          ⟨fun ha ↦ ⟨swapIdx n k i, swapIdx_mem hi, ⟨hi, rfl⟩, ha⟩,
           fun ⟨_, _, ⟨_, rfl⟩, ha⟩ ↦ ha⟩
  obtain ⟨E', hE'm, hE'f, hE'eq⟩ := exists_selector_of_definable hdomE (powersetIn_mem hTkn) hrel_E
    fun s hs ↦ by
      have hsm : apply E s ∈ V := apply_mem hEm (TransitiveModel.trans hdomE hs)
      have hTn : tuples V (cantorRealsIn V) (zfNat (n + k)) ∈ V :=
        tuples_mem _ hcr _ (TransitiveModel.trans omega_mem hnk_w)
      have hdef_u : Definable1 V fun u ↦
          ∃ v ∈ tuples V (cantorRealsIn V) (zfNat (n + k)),
            (∀ i ∈ zfNat (n + k), ∃ i' ∈ zfNat (k + n),
              (i ∈ zfNat (n + k) ∧ i' = swapIdx n k i) ∧ apply v i = apply u i') ∧
            v ∈ apply E s := by
        zfdef [hdef_map]
      have hS := sep_mem_of_definable hdef_u hTkn
      have hS_eq : ZFSet.sep (fun u ↦ ∃ v ∈ tuples V (cantorRealsIn V) (zfNat (n + k)),
            (∀ i ∈ zfNat (n + k), ∃ i' ∈ zfNat (k + n),
              (i ∈ zfNat (n + k) ∧ i' = swapIdx n k i) ∧ apply v i = apply u i') ∧
            v ∈ apply E s) (tuples V (cantorRealsIn V) (zfNat (k + n))) =
          ZFSet.sep (fun u ↦ ∃ v ∈ tuples V (cantorRealsIn V) (zfNat (n + k)),
            (∀ i ∈ zfNat (n + k), apply v i = apply u (swapIdx n k i)) ∧
            v ∈ apply E s) (tuples V (cantorRealsIn V) (zfNat (k + n))) := by
        ext u; simp only [ZFSet.mem_sep]
        exact and_congr_right fun _ ↦ exists_congr fun v ↦ and_congr_right fun _ ↦
          and_congr_left fun _ ↦ forall₂_congr fun i hi ↦
            ⟨fun ⟨_, _, ⟨_, rfl⟩, ha⟩ ↦ ha, fun ha ↦ ⟨swapIdx n k i, swapIdx_mem hi, ⟨hi, rfl⟩, ha⟩⟩
      rw [← hS_eq]
      exact ⟨_, (mem_powersetIn hTkn).mpr ⟨hS, ZFSet.sep_subset⟩, rfl⟩
  have hdet' : ∀ s y₁ y₂, ZFSet.pair s y₁ ∈ swapBlocksCode n k C →
      ZFSet.pair s y₂ ∈ swapBlocksCode n k C → y₁ = y₂ := by
    intro s y₁ y₂ h1 h2
    obtain ⟨_, s₁, _, z₁, _, hp₁, hcase₁⟩ := ZFSet.mem_sep.mp h1
    obtain ⟨_, s₂, _, z₂, _, hp₂, hcase₂⟩ := ZFSet.mem_sep.mp h2
    have hmap : ∀ {y z s' : ZFSet.{u}},
        ((z = zfNat 0 ∧ ZFSet.pair s y = ZFSet.pair s' z) ∨
         (z = zfNat 1 ∧ ZFSet.pair s y = ZFSet.pair s' z) ∨
         (∃ i ∈ zfNat (n + k), ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
           z = ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b)) ∧
           ZFSet.pair s y =
             ZFSet.pair s' (ZFSet.pair (zfNat 2) (ZFSet.pair (swapIdx n k i) (ZFSet.pair j b))))) →
        s' = s ∧ ((z = zfNat 0 ∧ y = zfNat 0) ∨ (z = zfNat 1 ∧ y = zfNat 1) ∨
          ∃ i j b, z = ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b)) ∧
            y = ZFSet.pair (zfNat 2) (ZFSet.pair (swapIdx n k i) (ZFSet.pair j b))) := by
      rintro y z s' (⟨hz, he⟩ | ⟨hz, he⟩ | ⟨i, _, j, _, b, _, hz, he⟩)
      · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he; exact ⟨rfl, .inl ⟨hz, hz⟩⟩
      · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he; exact ⟨rfl, .inr (.inl ⟨hz, hz⟩)⟩
      · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he; exact ⟨rfl, .inr (.inr ⟨i, j, b, hz, rfl⟩)⟩
    obtain ⟨rfl, hc₁⟩ := hmap hcase₁
    obtain ⟨rfl, hc₂⟩ := hmap hcase₂
    have hze := hdet _ z₁ z₂ hp₁ hp₂
    subst hze
    rcases hc₁ with ⟨hz, hy1⟩ | ⟨hz, hy1⟩ | ⟨i₁, j₁, b₁, hz1, hy1⟩
    · rcases hc₂ with ⟨_, hy2⟩ | ⟨hz2, _⟩ | ⟨_, _, _, hz2, _⟩
      · exact hy1.trans hy2.symm
      · exact (tag_ne01' (hz.symm.trans hz2)).elim
      · exact (tag_ne02' (hz.symm.trans hz2)).elim
    · rcases hc₂ with ⟨hz2, _⟩ | ⟨_, hy2⟩ | ⟨_, _, _, hz2, _⟩
      · exact (tag_ne01' (hz2.symm.trans hz)).elim
      · exact hy1.trans hy2.symm
      · exact (tag_ne12' (hz.symm.trans hz2)).elim
    · rcases hc₂ with ⟨hz2, _⟩ | ⟨hz2, _⟩ | ⟨i₂, j₂, b₂, hz2, hy2⟩
      · exact (tag_ne02' (hz2.symm.trans hz1)).elim
      · exact (tag_ne12' (hz2.symm.trans hz1)).elim
      · obtain ⟨_, hp⟩ := ZFSet.pair_inj.mp (hz1.symm.trans hz2)
        obtain ⟨rfl, hp'⟩ := ZFSet.pair_inj.mp hp
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
        exact hy1.trans hy2.symm
  have hdom_eq : dom E' = dom E := dom_eq_of_isFunc hE'f
  have hmem_sw : ∀ {s y : ZFSet.{u}}, ZFSet.pair s y ∈ C →
      (y = zfNat 0 → ZFSet.pair s y ∈ swapBlocksCode n k C) ∧
      (y = zfNat 1 → ZFSet.pair s y ∈ swapBlocksCode n k C) ∧
      (∀ i ∈ zfNat (n + k), ∀ j ∈ ZFSet.omega.{u}, ∀ b ∈ ZFSet.omega.{u},
        y = ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b)) →
        ZFSet.pair s (ZFSet.pair (zfNat 2) (ZFSet.pair (swapIdx n k i) (ZFSet.pair j b))) ∈
          swapBlocksCode n k C) := by
    intro s y hsy
    obtain ⟨hs, hy⟩ := ZFSet.pair_mem_prod.mp (hCsub hsy)
    have hlbl : ∀ z ∈ codeLabel (zfNat (k + n)), ZFSet.pair s z ∈ codeBase (zfNat (k + n)) :=
      fun _ hz ↦ ZFSet.pair_mem_prod.mpr ⟨hs, hz⟩
    have h0l : zfNat.{u} 0 ∈ codeLabel (zfNat (k + n)) :=
      ZFSet.mem_union.mpr (.inl (ZFSet.mem_insert _ _))
    have h1l : zfNat.{u} 1 ∈ codeLabel (zfNat (k + n)) :=
      ZFSet.mem_union.mpr (.inl (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)))
    refine ⟨fun h ↦ ZFSet.mem_sep.mpr ⟨hlbl _ (h ▸ h0l), s, hs, y, hy, hsy, .inl ⟨h, rfl⟩⟩,
      fun h ↦ ZFSet.mem_sep.mpr ⟨hlbl _ (h ▸ h1l), s, hs, y, hy, hsy, .inr (.inl ⟨h, rfl⟩)⟩,
      fun i hi j hj b hb h ↦ ZFSet.mem_sep.mpr
        ⟨hlbl _ (ZFSet.mem_union.mpr (.inr (ZFSet.mem_sep.mpr
          ⟨ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega 2,
            ZFSet.pair_mem_prod.mpr ⟨swapIdx_mem hi, ZFSet.pair_mem_prod.mpr ⟨hj, hb⟩⟩⟩,
           _, swapIdx_mem hi, j, hj, b, hb, rfl⟩))),
         s, hs, y, hy, hsy, .inr (.inr ⟨i, hi, j, hj, b, hb, h, rfl⟩)⟩⟩
  have huniq_v : ∀ {u v₁ v₂ : ZFSet.{u}},
      v₁ ∈ tuples V (cantorRealsIn V) (zfNat (n + k)) →
      v₂ ∈ tuples V (cantorRealsIn V) (zfNat (n + k)) →
      (∀ i ∈ zfNat (n + k), apply v₁ i = apply u (swapIdx n k i)) →
      (∀ i ∈ zfNat (n + k), apply v₂ i = apply u (swapIdx n k i)) → v₁ = v₂ :=
    fun hv₁ hv₂ h1 h2 ↦ func_ext ((mem_tuples hcr hnk_w).mp hv₁) ((mem_tuples hcr hnk_w).mp hv₂)
      fun i hi ↦ (h1 i hi).trans (h2 i hi).symm
  have hce' : IsCodeEval V (cantorRealsIn V) (zfNat (k + n)) (swapBlocksCode n k C) E' α r := by
    refine ⟨hce.ord, isFunction_of_isFunc hE'f, hce.rFun, hce.dom_eq.trans hdom_eq.symm,
      fun s hs ↦ by rw [hdom_eq] at hs; exact hce.rank_mem s hs, fun s hs ↦ ?_⟩
    rw [hdom_eq] at hs
    rcases hce.node s hs with ⟨i, hi, j, hj, b, hb, hCs, hEs⟩ |
        ⟨hCs, hsn, hr, hEs⟩ | ⟨hCs, hsn, hEs⟩
    · refine .inl ⟨swapIdx n k i, swapIdx_mem hi, j, hj, b, hb,
        (hmem_sw hCs).2.2 i hi j hj b hb rfl, ?_⟩
      rw [hE'eq s hs, hEs]
      ext u; simp only [ZFSet.mem_sep, cylSet]
      refine and_congr_right fun hu ↦ ?_
      obtain ⟨v, hv, hveq⟩ := hswap_tup u hu
      exact ⟨fun ⟨v', hv', hv'eq, _, h⟩ ↦ by
          have := huniq_v hv' hv hv'eq hveq; subst this; rwa [← hveq i hi],
        fun h ↦ ⟨v, hv, hveq, hv, by rwa [hveq i hi]⟩⟩
    · refine .inr (.inl ⟨(hmem_sw hCs).1 rfl, by rwa [hdom_eq], hr, ?_⟩)
      rw [hE'eq s hs, hEs]
      ext u; simp only [ZFSet.mem_sep, CaptureTraces.mem_neg]
      rw [hE'eq _ hsn, ZFSet.mem_sep]
      refine and_congr_right fun hu ↦ ?_
      obtain ⟨v, hv, hveq⟩ := hswap_tup u hu
      constructor
      · rintro ⟨v', hv', hv'eq, _, hnot⟩ ⟨_, v'', hv'', hv''eq, hmem⟩
        have e1 := huniq_v hv' hv hv'eq hveq
        have e2 := huniq_v hv'' hv hv''eq hveq
        exact hnot (e1 ▸ e2 ▸ hmem)
      · intro hnot
        exact ⟨v, hv, hveq, hv, fun hm ↦ hnot ⟨hu, v, hv, hveq, hm⟩⟩
    · refine .inr (.inr ⟨(hmem_sw hCs).2.1 rfl, by rwa [hdom_eq], ?_⟩)
      rw [hE'eq s hs, hEs]
      ext u; simp only [ZFSet.mem_sep]
      refine and_congr_right fun hu ↦ ?_
      obtain ⟨v, hv, hveq⟩ := hswap_tup u hu
      constructor
      · rintro ⟨v', hv', hv'eq, _, m, hm, hvm⟩
        exact ⟨m, hm, by
          rw [hE'eq _ (hsn m hm).1, ZFSet.mem_sep]
          exact ⟨hu, v', hv', hv'eq, hvm⟩⟩
      · rintro ⟨m, hm, hum⟩
        rw [hE'eq _ (hsn m hm).1, ZFSet.mem_sep] at hum
        obtain ⟨_, v', hv', hv'eq, hvm⟩ := hum
        exact ⟨v', hv', hv'eq, hv', m, hm, hvm⟩
  have hEv' : HasEval V (cantorRealsIn V) (zfNat (k + n)) (swapBlocksCode n k C) (apply E' ∅) :=
    ⟨ZFSet.sep_subset, hdet', E', hE'm, α, hαm, r, hrm, hce', hdom_eq.symm ▸ hd0, rfl⟩
  refine ⟨apply E' ∅, apply_mem hE'm (empty_mem V), hEv', fun x hx y hy ↦ ?_⟩
  rw [hE'eq ∅ hd0, ZFSet.mem_sep, hA]
  have hxy := concatTuple_mem_cantor hx hy
  have hyx := concatTuple_mem_cantor hy hx
  have hsw : ∀ i ∈ zfNat (n + k),
      apply (concatTuple n k y x) i = apply (concatTuple k n x y) (swapIdx n k i) := by
    intro i hi
    obtain ⟨j, rfl⟩ := index_cases hi
    by_cases hj : j.val < n
    · rw [swapIdx_lt hj, apply_concatTuple_lt' hj, apply_concatTuple_add' hj]
    · have he : j.val = n + (j.val - n) := by omega
      rw [he, swapIdx_add (by omega), apply_concatTuple_add' (by omega),
        apply_concatTuple_lt' (by omega)]
  constructor
  · rintro ⟨_, v, hv, hveq, hvA⟩
    exact (huniq_v hv hyx hveq hsw) ▸ hvA
  · intro hA'
    exact ⟨hxy, concatTuple n k y x, hyx, hsw, hA'⟩

/-- Substitute a fixed tuple `y ∈ (2^ω)^k` into the LAST `k` coordinates of a
deterministic Borel code `C ∈ V` of arity `n + k` (`0 < n`), producing a
deterministic Borel code `C' ∈ V` of arity `n`. -/
theorem exists_substLastCode (hn : 0 < n) (hC : C ∈ V)
    (hy : y ∈ tuples V (cantorRealsIn V) (zfNat k))
    (he : HasEval V (cantorRealsIn V) (zfNat (n + k)) C A) :
    ∃ C' ∈ V, C' ⊆ codeBase (zfNat n) ∧
      ∃ A' ∈ V, HasEval V (cantorRealsIn V) (zfNat n) C' A' ∧
      ∀ (W : Set ZFSet.{u}) [TransitiveModel W], V ⊆ W →
        ∀ x ∈ tuples W (cantorRealsIn W) (zfNat n),
          evalCodeOn W n C' x ↔ evalCodeOn W (n + k) C (concatTuple n k x y) := by
  obtain ⟨A_sw, _, hEv_sw, hiff_sw⟩ := hasEval_swapBlocksCode hC he
  have hsw_m := swapBlocksCode_mem (n := n) (k := k) hC
  obtain ⟨C', hC'm, hC'sub, A', hA'm, hEv', hiff'⟩ :=
    exists_substFirstCode hn hsw_m hy hEv_sw
  refine ⟨C', hC'm, hC'sub, A', hA'm, hEv', fun W _ hVW x hx ↦ ?_⟩
  rw [hiff' W hVW x hx]
  obtain ⟨A_swW, _, hEv_swW⟩ := hasEval_cantor_lift hVW hsw_m hEv_sw
  obtain ⟨AW, _, hEvW⟩ := hasEval_cantor_lift hVW hC he
  have hyW := cantor_tuples_sub hVW k hy
  rw [evalCodeOn_iff_of_hasEval hEv_swW, evalCodeOn_iff_of_hasEval hEvW]
  -- Evaluate the swap directly in W!
  have hsw_W : ∀ u ∈ tuples W (cantorRealsIn W) (zfNat (k + n)),
      u ∈ A_swW ↔ ∃ v ∈ tuples W (cantorRealsIn W) (zfNat (n + k)),
        (∀ i ∈ zfNat (n + k), apply v i = apply u (swapIdx n k i)) ∧ v ∈ AW := by
    have hcrW : cantorRealsIn W ∈ W := cantorRealsIn_mem
    have hkn_w : zfNat.{u} (k + n) ∈ ZFSet.omega.{u} := zfNat_mem_omega _
    have hnk_w : zfNat.{u} (n + k) ∈ ZFSet.omega.{u} := zfNat_mem_omega _
    obtain ⟨_, hdet_C, E_C, hE_Cm, α_C, hα_Cm, r_C, hr_Cm, hce_C, hd0_C, hAC_eq⟩ := hEvW
    obtain ⟨_, _, E_S, hE_Sm, α_S, hα_Sm, r_S, hr_Sm, hce_S, hd0_S, hAS_eq⟩ := hEv_swW
    rw [← hAC_eq, ← hAS_eq]
    have hswap_tupW : ∀ u ∈ tuples W (cantorRealsIn W) (zfNat (k + n)),
        ∃ v ∈ tuples W (cantorRealsIn W) (zfNat (n + k)),
          ∀ i ∈ zfNat (n + k), apply v i = apply u (swapIdx n k i) := by
      intro u hu
      have huf := (mem_tuples hcrW hkn_w).mp hu
      have hrel : Definable2 W fun i a ↦ ∃ i' ∈ zfNat (k + n),
          (i ∈ zfNat (n + k) ∧ i' = swapIdx n k i) ∧ a = apply u i' := by
        have _ := TransitiveModel.trans (tuples_mem _ hcrW _
          (TransitiveModel.trans (M := W) omega_mem hkn_w)) hu
        have _ : zfNat.{u} (k + n) ∈ W := TransitiveModel.trans (M := W) omega_mem hkn_w
        have _ : zfNat.{u} (n + k) ∈ W := TransitiveModel.trans (M := W) omega_mem hnk_w
        zfdef [def_swapIdx (V := W) n k, def_app, app_mem]
      obtain ⟨v, _, hvf, hveq⟩ := exists_selector_of_definable
        (TransitiveModel.trans (M := W) omega_mem hnk_w) hcrW hrel fun i hi ↦
          ⟨apply u (swapIdx n k i), apply_mem_codomain huf (swapIdx_mem hi),
           swapIdx n k i, swapIdx_mem hi, ⟨hi, rfl⟩, rfl⟩
      exact ⟨v, (mem_tuples hcrW hnk_w).mpr hvf, fun i hi ↦ by
        obtain ⟨_, _, ⟨_, rfl⟩, heq⟩ := hveq i hi; exact heq⟩
    have huniqW : ∀ {u v₁ v₂ : ZFSet.{u}},
        v₁ ∈ tuples W (cantorRealsIn W) (zfNat (n + k)) →
        v₂ ∈ tuples W (cantorRealsIn W) (zfNat (n + k)) →
        (∀ i ∈ zfNat (n + k), apply v₁ i = apply u (swapIdx n k i)) →
        (∀ i ∈ zfNat (n + k), apply v₂ i = apply u (swapIdx n k i)) → v₁ = v₂ :=
      fun hv₁ hv₂ h1 h2 ↦ func_ext ((mem_tuples hcrW hnk_w).mp hv₁) ((mem_tuples hcrW hnk_w).mp hv₂)
        fun i hi ↦ (h1 i hi).trans (h2 i hi).symm
    have hmain : ∀ β, ∀ s ∈ dom E_C, apply r_C s = β → s ∈ dom E_S →
        ∀ u ∈ tuples W (cantorRealsIn W) (zfNat (k + n)),
        ∀ v ∈ tuples W (cantorRealsIn W) (zfNat (n + k)),
          (∀ i ∈ zfNat (n + k), apply v i = apply u (swapIdx n k i)) →
          (u ∈ apply E_S s ↔ v ∈ apply E_C s) := by
      intro β
      induction β using ZFSet.inductionOn with
      | h β ih =>
        intro s hsC hβ hsS u hu v hv hveq
        rcases hce_C.node s hsC with ⟨i, hi, j, hj, b, hb, hCs, hEC⟩ |
            ⟨hCs, hsnC, hrC, hEC⟩ | ⟨hCs, hsnC, hEC⟩
        · rcases hce_S.node s hsS with ⟨i', _, j', _, b', _, hSs, hES⟩ |
              ⟨hSs, _, _, _⟩ | ⟨hSs, _, _⟩
          · obtain ⟨_, s₁, _, z₁, _, hp₁, hc₁⟩ := ZFSet.mem_sep.mp hSs
            have hsw_lbl : i' = swapIdx n k i ∧ j' = j ∧ b' = b := by
              rcases hc₁ with ⟨hz, he⟩ | ⟨hz, he⟩ | ⟨i₁, _, j₁, _, b₁, _, hz, he⟩
              · obtain ⟨rfl, hy⟩ := ZFSet.pair_inj.mp he
                exact (tag_ne02' (hz.symm.trans (hdet_C s _ _ hp₁ hCs)) |>.elim)
              · obtain ⟨rfl, hy⟩ := ZFSet.pair_inj.mp he
                exact (tag_ne12' (hz.symm.trans (hdet_C s _ _ hp₁ hCs)) |>.elim)
              · obtain ⟨rfl, hy⟩ := ZFSet.pair_inj.mp he
                obtain ⟨_, hp⟩ := ZFSet.pair_inj.mp (hz.symm.trans (hdet_C s _ _ hp₁ hCs))
                obtain ⟨rfl, hp'⟩ := ZFSet.pair_inj.mp hp
                obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
                obtain ⟨_, hpy⟩ := ZFSet.pair_inj.mp hy
                obtain ⟨rfl, hpy'⟩ := ZFSet.pair_inj.mp hpy
                obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpy'
                exact ⟨rfl, rfl, rfl⟩
            obtain ⟨hi', hj', hb'⟩ := hsw_lbl
            rw [hES, hEC, hi', hj', hb']
            change u ∈ ZFSet.sep (fun w ↦ apply (apply w (swapIdx n k i)) j = b) _ ↔
              v ∈ ZFSet.sep (fun w ↦ apply (apply w i) j = b) _
            simp only [ZFSet.mem_sep, hu, hv, true_and, hveq i hi]
          · exfalso
            obtain ⟨_, s₁, _, z₁, _, hp₁, hc₁⟩ := ZFSet.mem_sep.mp hSs
            rcases hc₁ with ⟨hz, he⟩ | ⟨hz, he⟩ | ⟨_, _, _, _, _, _, hz, he⟩
            · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp he
              exact tag_ne02' (hz.symm.trans (hdet_C s _ _ hp₁ hCs))
            · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp he
              exact tag_ne12' (hz.symm.trans (hdet_C s _ _ hp₁ hCs))
            · obtain ⟨_, hy⟩ := ZFSet.pair_inj.mp he; exact tag_ne02' hy
          · exfalso
            obtain ⟨_, s₁, _, z₁, _, hp₁, hc₁⟩ := ZFSet.mem_sep.mp hSs
            rcases hc₁ with ⟨hz, he⟩ | ⟨hz, he⟩ | ⟨_, _, _, _, _, _, hz, he⟩
            · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp he
              exact tag_ne02' (hz.symm.trans (hdet_C s _ _ hp₁ hCs))
            · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp he
              exact tag_ne12' (hz.symm.trans (hdet_C s _ _ hp₁ hCs))
            · obtain ⟨_, hy⟩ := ZFSet.pair_inj.mp he; exact tag_ne12' hy
        · rcases hce_S.node s hsS with ⟨_, _, _, _, _, _, hSs, _⟩ |
              ⟨_, hsnS, _, hES⟩ | ⟨hSs, _, _⟩
          · exfalso
            obtain ⟨_, s₁, _, z₁, _, hp₁, hc₁⟩ := ZFSet.mem_sep.mp hSs
            rcases hc₁ with ⟨hz, he⟩ | ⟨hz, he⟩ | ⟨_, _, _, _, _, _, hz, he⟩
            · obtain ⟨_, hy⟩ := ZFSet.pair_inj.mp he; exact tag_ne02' (hz.symm.trans hy.symm)
            · obtain ⟨_, hy⟩ := ZFSet.pair_inj.mp he; exact tag_ne12' (hz.symm.trans hy.symm)
            · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp he
              exact tag_ne02' ((hdet_C s _ _ hCs hp₁).trans hz)
          · rw [hES, hEC]
            change u ∈ tuples W (cantorRealsIn W) (zfNat (k + n)) \
                apply E_S (snocSeq s (zfNat 0)) ↔
              v ∈ tuples W (cantorRealsIn W) (zfNat (n + k)) \
                apply E_C (snocSeq s (zfNat 0))
            simp only [ZFSet.mem_sdiff, hu, hv, true_and]
            exact not_congr (ih _ (hβ ▸ hrC) _ hsnC rfl hsnS u hu v hv hveq)
          · exfalso
            obtain ⟨_, s₁, _, z₁, _, hp₁, hc₁⟩ := ZFSet.mem_sep.mp hSs
            rcases hc₁ with ⟨hz, he⟩ | ⟨hz, he⟩ | ⟨_, _, _, _, _, _, hz, he⟩
            · obtain ⟨rfl, hy⟩ := ZFSet.pair_inj.mp he
              exact tag_ne01' ((hdet_C s _ _ hCs hp₁).trans hy.symm)
            · obtain ⟨rfl, hy⟩ := ZFSet.pair_inj.mp he
              exact tag_ne01' ((hdet_C s _ _ hCs hp₁).trans hz)
            · obtain ⟨_, hy⟩ := ZFSet.pair_inj.mp he; exact tag_ne12' hy
        · rcases hce_S.node s hsS with ⟨_, _, _, _, _, _, hSs, _⟩ |
              ⟨hSs, _, _, _⟩ | ⟨_, hsnS, hES⟩
          · exfalso
            obtain ⟨_, s₁, _, z₁, _, hp₁, hc₁⟩ := ZFSet.mem_sep.mp hSs
            rcases hc₁ with ⟨hz, he⟩ | ⟨hz, he⟩ | ⟨_, _, _, _, _, _, hz, he⟩
            · obtain ⟨_, hy⟩ := ZFSet.pair_inj.mp he; exact tag_ne02' (hz.symm.trans hy.symm)
            · obtain ⟨_, hy⟩ := ZFSet.pair_inj.mp he; exact tag_ne12' (hz.symm.trans hy.symm)
            · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp he
              exact tag_ne12' ((hdet_C s _ _ hCs hp₁).trans hz)
          · exfalso
            obtain ⟨_, s₁, _, z₁, _, hp₁, hc₁⟩ := ZFSet.mem_sep.mp hSs
            rcases hc₁ with ⟨hz, he⟩ | ⟨hz, he⟩ | ⟨_, _, _, _, _, _, hz, he⟩
            · obtain ⟨rfl, hy⟩ := ZFSet.pair_inj.mp he
              exact tag_ne01' ((hdet_C s _ _ hCs hp₁).trans hz).symm
            · obtain ⟨rfl, hy⟩ := ZFSet.pair_inj.mp he
              exact tag_ne01' ((hdet_C s _ _ hCs hp₁).trans hy.symm).symm
            · obtain ⟨_, hy⟩ := ZFSet.pair_inj.mp he; exact tag_ne02' hy
          · rw [hES, hEC]
            simp only [ZFSet.mem_sep, hu, hv, true_and]
            exact exists_congr fun m ↦ and_congr_right fun hm ↦
              ih _ (hβ ▸ (hsnC m hm).2) _ (hsnC m hm).1 rfl (hsnS m hm).1 u hu v hv hveq
    intro u hu
    obtain ⟨v, hv, hveq⟩ := hswap_tupW u hu
    constructor
    · intro h; exact ⟨v, hv, hveq, (hmain _ ∅ hd0_C rfl hd0_S u hu v hv hveq).mp h⟩
    · rintro ⟨v', hv', hv'eq, hm⟩
      exact (hmain _ ∅ hd0_C rfl hd0_S u hu v hv hveq).mpr (huniqW hv' hv hv'eq hveq ▸ hm)
  have hsw : ∀ i ∈ zfNat (n + k),
      apply (concatTuple n k x y) i = apply (concatTuple k n y x) (swapIdx n k i) := by
    intro i hi
    obtain ⟨j, rfl⟩ := index_cases hi
    by_cases hj : j.val < n
    · rw [swapIdx_lt hj, apply_concatTuple_lt' hj, apply_concatTuple_add' hj]
    · have he : j.val = n + (j.val - n) := by omega
      rw [he, swapIdx_add (by omega), apply_concatTuple_add' (by omega),
        apply_concatTuple_lt' (by omega)]
  have hxy := concatTuple_mem_cantor hx hyW
  have hyx := concatTuple_mem_cantor hyW hx
  rw [hsw_W _ hyx]
  constructor
  · rintro ⟨v, hv, hveq, hm⟩
    have hv_eq := func_ext ((mem_tuples cantorRealsIn_mem (zfNat_mem_omega _)).mp hv)
      ((mem_tuples cantorRealsIn_mem (zfNat_mem_omega _)).mp hxy)
      fun i hi ↦ (hveq i hi).trans (hsw i hi).symm
    exact hv_eq ▸ hm
  · intro hm; exact ⟨_, hxy, hsw, hm⟩

/-! ### 2. Reading-table coverage of `powersetIn W ω` -/

set_option linter.longDeclaration false in
/-- From a ccc poset `P` and a reading table `f_read ∈ W₀` over `M[G₀]`, every
`A ∈ powersetIn M[G] ω` (for any `P`-generic `G` with `M[G₀] ⊆ M[G]`) is
covered by a Borel sequence `R ∈ funsIn W₀ ω (borel W₀ X n)` matching `hcov`
of `FanUltraProps.liftUltraOfPairs_isUltra`. -/
theorem exists_borel_cov_of_read_table {W₀ : Set ZFSet.{u}} [TransitiveModel W₀]
    (hccc : HasCCC M.carrier P) (hMW₀ : M.carrier ⊆ W₀) (hX : X ∈ W₀)
    (hXsub : X ⊆ cantorRealsIn W₀) (hn : 0 < n)
    {f_read z_n : ZFSet.{u}} {G : Set ZFSet.{u}} (hG : IsGeneric P G)
    (hW₀W : W₀ ⊆ (M.extend P hG).carrier)
    (hf_mem : f_read ∈ W₀)
    (hf_func : ZFSet.IsFunc P.P (powersetIn W₀ (codeBase (zfNat n))) f_read)
    (hf_ev : ∀ q ∈ P.P,
      ∃ B ∈ W₀, HasEval W₀ (cantorRealsIn W₀) (zfNat n) (apply f_read q) B)
    (hf_read : ∀ q ∈ P.P, q ∈ G ↔
      evalCodeOn (M.extend P hG).carrier n (apply f_read q) z_n)
    (hz_W : z_n ∈ tuples (M.extend P hG).carrier
      (cantorRealsIn (M.extend P hG).carrier) (zfNat n))
    (hnonpos : ∀ C D, C ∈ W₀ → HasEval W₀ X (zfNat n) C D →
      ¬ Positive W₀ X (zfNat n) D → ¬ evalCodeOn (M.extend P hG).carrier n C z_n)
    {A : ZFSet.{u}} (hA : A ∈ powersetIn (M.extend P hG).carrier ZFSet.omega.{u}) :
    ∃ R ∈ funsIn W₀ ZFSet.omega.{u} (borel W₀ X (zfNat n)),
      ∀ m ∈ ZFSet.omega.{u}, m ∈ A ↔
        ∃ C ∈ W₀, ∃ B ∈ W₀, HasEval W₀ (cantorRealsIn W₀) (zfNat n) C B ∧
          B ∩ tuples W₀ X (zfNat n) = apply R m ∧
          evalCodeOn (M.extend P hG).carrier n C z_n := by
  let W := (M.extend P hG).carrier
  have hnw : zfNat.{u} n ∈ ZFSet.omega.{u} := zfNat_mem_omega n
  have hnv : zfNat.{u} n ∈ W₀ := TransitiveModel.trans omega_mem hnw
  have hcr : cantorRealsIn W₀ ∈ W₀ := cantorRealsIn_mem
  have hcb_m : codeBase.{u} (zfNat n) ∈ W₀ := cbMem' W₀ n
  have hcb_W₀ : powersetIn W₀ (codeBase (zfNat n)) ∈ W₀ := powersetIn_mem hcb_m
  have hBm : borel W₀ X (zfNat n) ∈ W₀ := borel_mem _ hX _ hnv
  have hBc : borel W₀ (cantorRealsIn W₀) (zfNat n) ∈ W₀ := borel_mem _ hcr _ hnv
  have hTx : tuples W₀ X (zfNat n) ∈ W₀ := tuples_mem _ hX _ hnv
  have hPm : P.P ∈ M.carrier := P.P_mem
  -- Pull a `P`-name `σ ∈ M.carrier` for `A` and build maximal antichains of
  -- conditions forcing `check P.one m ∈ σ`.
  obtain ⟨hAm, hAsub⟩ := (mem_powersetIn omega_mem).mp hA
  obtain ⟨σ, hσm, hσN, hσval⟩ := hAm
  have hfm_c := definable3_forcesMem P
  have hchk := definable2_check (M := M.carrier) P.one_mem
  have hdef_sl : Definable2 M.carrier fun m q ↦ q ∈ P.P ∧ ForcesMem P q (check P.one m) σ := by
    have h : Definable2 M.carrier fun m q ↦ q ∈ P.P ∧
        ∃ c ∈ M.carrier, c = check P.one m ∧ ForcesMem P q c σ := by
      zfdef [hfm_c, hchk]
    exact h.of_iff fun ρ hρ ↦ and_congr_right fun _ ↦
      ⟨fun ⟨_, _, he, hf⟩ ↦ he ▸ hf,
       fun hf ↦ ⟨check P.one (ρ 0), check_mem P.one_mem (hρ 0), rfl, hf⟩⟩
  have hdef_isFunc_ω : Definable2 M.carrier fun g D ↦ ZFSet.IsFunc ZFSet.omega.{u} D g := by
    have h : Definable2 M.carrier fun g D ↦
        (∀ z ∈ g, ∃ a ∈ ZFSet.omega.{u}, ∃ b ∈ D, z = ZFSet.pair a b) ∧
        (∀ a ∈ ZFSet.omega.{u}, ∃ b ∈ D, ZFSet.pair a b ∈ g ∧
          ∀ b' ∈ D, ZFSet.pair a b' ∈ g → b' = b) := by zfdef
    refine h.of_iff fun _ _ ↦ ⟨fun ⟨h1, h2⟩ ↦ ⟨fun z hz ↦ ?_, fun a ha ↦ ?_⟩,
      fun ⟨h1, h2⟩ ↦ ⟨fun z hz ↦ ?_, fun a ha ↦ ?_⟩⟩
    · obtain ⟨a, ha, b, hb, rfl⟩ := h1 z hz; exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩
    · obtain ⟨b, hb, hab, hu⟩ := h2 a ha
      exact ⟨b, hab, fun b' hb' ↦ by
        obtain ⟨_, _, b'', hb'', he⟩ := h1 _ hb'
        obtain ⟨_, hbe⟩ := ZFSet.pair_inj.mp he; subst hbe
        exact hu b' hb'' hb'⟩
    · obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (h1 hz); exact ⟨a, ha, b, hb, rfl⟩
    · obtain ⟨b, hab, hu⟩ := h2 a ha
      exact ⟨b, (ZFSet.pair_mem_prod.mp (h1 hab)).2, hab, fun b' _ hb' ↦ hu b' hb'⟩
  have hdef_rel : Definable2 M.carrier fun m g ↦
      ((∀ q ∈ P.P, ¬ (q ∈ P.P ∧ ForcesMem P q (check P.one m) σ)) ∧ g = ∅) ∨
      (∃ D ∈ powersetIn M.carrier P.P,
        (∀ q ∈ D, q ∈ P.P ∧ ForcesMem P q (check P.one m) σ) ∧
        ZFSet.IsFunc ZFSet.omega.{u} D g ∧
        (∀ q ∈ P.P, (q ∈ P.P ∧ ForcesMem P q (check P.one m) σ) →
          ∃ k ∈ ZFSet.omega.{u}, P.Compat q (apply g k))) := by
    have _ := powersetIn_mem hPm
    zfdef [hdef_sl, hdef_isFunc_ω, def_app, app_mem, compat_def P]
  have hω_M : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  obtain ⟨G_tab, hGM, hGF, hGR⟩ := exists_selector_of_definable hω_M
    (powersetIn_mem (prod_mem hω_M hPm)) hdef_rel fun m hm ↦ by
      have hmm : m ∈ M.carrier := TransitiveModel.trans hω_M hm
      let Sm := ZFSet.sep (fun q ↦ ForcesMem P q (check P.one m) σ) P.P
      have hSm_m : Sm ∈ M.carrier := sep_mem_of_definable
        (by have _ := check_mem P.one_mem hmm; zfdef [hfm_c]) hPm
      obtain ⟨D, hDM, hDS, hDc, hDmax⟩ :=
        exists_countable_max_antichain hccc hSm_m ZFSet.sep_subset
      by_cases hne : ∃ d₀ ∈ D, True
      · obtain ⟨d₀, hd₀, -⟩ := hne
        obtain ⟨g, hgM, hgF, hgS⟩ := exists_surj_of_countable_ne hDM hDc d₀ hd₀
        have hgsub : g ⊆ ZFSet.prod ZFSet.omega.{u} P.P := fun z hz ↦ by
          obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hgF.1 hz)
          exact ZFSet.pair_mem_prod.mpr ⟨ha, (ZFSet.sep_subset (hDS hb))⟩
        refine ⟨g, (mem_powersetIn (prod_mem hω_M hPm)).mpr ⟨hgM, hgsub⟩,
          .inr ⟨D, (mem_powersetIn hPm).mpr ⟨hDM, hDS.trans ZFSet.sep_subset⟩,
            fun q hq ↦ ⟨ZFSet.sep_subset (hDS hq), (ZFSet.mem_sep.mp (hDS hq)).2⟩,
            hgF, fun q hqP ⟨_, hqf⟩ ↦ ?_⟩⟩
        obtain ⟨d, hd, hcompat⟩ := hDmax q (ZFSet.mem_sep.mpr ⟨hqP, hqf⟩)
        obtain ⟨k, hk, hke⟩ := hgS d hd
        exact ⟨k, hk, hke.symm ▸ hcompat⟩
      · push Not at hne
        refine ⟨∅, (mem_powersetIn (prod_mem hω_M hPm)).mpr
            ⟨empty_mem M.carrier, ZFSet.empty_subset _⟩, .inl ⟨fun q hqP ⟨_, hqf⟩ ↦ ?_, rfl⟩⟩
        obtain ⟨d, hd, -⟩ := hDmax q (ZFSet.mem_sep.mpr ⟨hqP, hqf⟩)
        exact hne d hd
  -- Map each `m ∈ ω` to `unionCode n (k ↦ if g_m = ∅ then emptyCode else apply f_read (g_m k))`.
  have hGW₀ : G_tab ∈ W₀ := hMW₀ hGM
  have hPW₀ : P.P ∈ W₀ := hMW₀ hPm
  let cbW := powersetIn W₀ (codeBase (zfNat n))
  have hdef_C : Definable2 W₀ fun m C ↦
      ∃ F ∈ powersetIn W₀ (ZFSet.prod ZFSet.omega.{u} cbW),
        ZFSet.IsFunc ZFSet.omega.{u} cbW F ∧
        (∀ k ∈ ZFSet.omega.{u},
          (apply G_tab m = ∅ ∧ apply F k = emptyCode W₀ n) ∨
          (apply G_tab m ≠ ∅ ∧ apply F k = apply f_read (apply (apply G_tab m) k))) ∧
        C = unionCode n F := by
    have _ := powersetIn_mem (prod_mem omega_mem hcb_W₀)
    have hdef_uc : Definable2 W₀ fun F C ↦ C = unionCode n F := by
      have h0m : (∅ : ZFSet.{u}) ∈ W₀ := empty_mem W₀
      have h1m : zfNat.{u} 1 ∈ W₀ := TransitiveModel.trans (M := W₀) omega_mem (zfNat_mem_omega 1)
      have hlm : codeLabel (zfNat.{u} n) ∈ W₀ := by
        have h2m : zfNat.{u} 2 ∈ W₀ := TransitiveModel.trans (M := W₀) omega_mem (zfNat_mem_omega 2)
        have hpm := prod_mem omega_mem (prod_mem hnv (prod_mem omega_mem omega_mem))
        have hd : Definable1 W₀ fun y ↦ ∃ i ∈ zfNat n, ∃ j ∈ ZFSet.omega.{u},
            ∃ b ∈ ZFSet.omega.{u},
              y = ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b)) := by zfdef
        exact union_mem (insert_mem (TransitiveModel.trans (M := W₀) omega_mem (zfNat_mem_omega 0))
          (singleton_mem h1m)) (sep_mem_of_definable hd hpm)
      have hcs_m : ∀ a ∈ W₀, ∀ b ∈ W₀, consSeq a b ∈ W₀ :=
        fun _ ha _ hb ↦ CaptureBorelStep.consSeq_mem (V := W₀) ha hb
      have h : Definable2 W₀ fun F C ↦ ∀ w ∈ W₀, w ∈ C ↔ w = ZFSet.pair ∅ (zfNat 1) ∨
          (w ∈ codeBase (zfNat n) ∧ ∃ k ∈ ZFSet.omega.{u}, ∃ t ∈ finSeqs ZFSet.omega.{u},
            ∃ y ∈ codeLabel (zfNat n),
              ZFSet.pair t y ∈ apply F k ∧ w = ZFSet.pair (consSeq k t) y) := by
        have _ := cbMem' W₀ n
        have _ := finSeqs_mem_of_mem (M := W₀) omega_mem
        have _ := omega_mem (M := W₀)
        zfdef [def_app, app_mem, CaptureBorelStep.def_consSeq, hcs_m]
      refine h.of_iff fun ρ hρ ↦ ⟨fun hall ↦ ZFSet.ext fun w ↦ ?_, fun he w _ ↦ ?_⟩
      · by_cases hw : w ∈ W₀
        · exact (hall w hw).trans (by unfold unionCode; rw [ZFSet.mem_insert_iff, ZFSet.mem_sep])
        · exact ⟨fun h1 ↦ (hw (TransitiveModel.trans (hρ 1) h1)).elim,
            fun h1 ↦ (hw (TransitiveModel.trans (unionCode_mem (V := W₀) n (hρ 0)) h1)).elim⟩
      · rw [he]; unfold unionCode; rw [ZFSet.mem_insert_iff, ZFSet.mem_sep]
    have hdef_if : Definable2 W₀ fun g D ↦ ZFSet.IsFunc ZFSet.omega.{u} D g := by
      have h : Definable2 W₀ fun g D ↦
          (∀ z ∈ g, ∃ a ∈ ZFSet.omega.{u}, ∃ b ∈ D, z = ZFSet.pair a b) ∧
          (∀ a ∈ ZFSet.omega.{u}, ∃ b ∈ D, ZFSet.pair a b ∈ g ∧
            ∀ b' ∈ D, ZFSet.pair a b' ∈ g → b' = b) := by zfdef
      refine h.of_iff fun _ _ ↦ ⟨fun ⟨h1, h2⟩ ↦ ⟨fun z hz ↦ ?_, fun a ha ↦ ?_⟩,
        fun ⟨h1, h2⟩ ↦ ⟨fun z hz ↦ ?_, fun a ha ↦ ?_⟩⟩
      · obtain ⟨a, ha, b, hb, rfl⟩ := h1 z hz; exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩
      · obtain ⟨b, hb, hab, hu⟩ := h2 a ha
        exact ⟨b, hab, fun b' hb' ↦ by
          obtain ⟨_, _, b'', hb'', he⟩ := h1 _ hb'
          obtain ⟨_, hbe⟩ := ZFSet.pair_inj.mp he; subst hbe
          exact hu b' hb'' hb'⟩
      · obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (h1 hz); exact ⟨a, ha, b, hb, rfl⟩
      · obtain ⟨b, hab, hu⟩ := h2 a ha
        exact ⟨b, (ZFSet.pair_mem_prod.mp (h1 hab)).2, hab, fun b' _ hb' ↦ hu b' hb'⟩
    have _ : emptyCode W₀ n ∈ W₀ := emptyCode_mem n
    zfdef [def_app, app_mem, hdef_uc, hdef_if]
  have hC_ex : ∀ m ∈ ZFSet.omega.{u},
      ∃ C ∈ powersetIn W₀ (codeBase (zfNat n)),
        (∃ F ∈ powersetIn W₀ (ZFSet.prod ZFSet.omega.{u} cbW),
          ZFSet.IsFunc ZFSet.omega.{u} cbW F ∧
          (∀ k ∈ ZFSet.omega.{u},
            (apply G_tab m = ∅ ∧ apply F k = emptyCode W₀ n) ∨
            (apply G_tab m ≠ ∅ ∧ apply F k = apply f_read (apply (apply G_tab m) k))) ∧
          C = unionCode n F) := by
    intro m hm
    by_cases he : apply G_tab m = ∅
    · have hrel_k : Definable2 W₀ fun _ D ↦ D = emptyCode W₀ n := by
        have _ : emptyCode W₀ n ∈ W₀ := emptyCode_mem n
        zfdef
      obtain ⟨F, hFW₀, hFF, hFR⟩ := exists_selector_of_definable omega_mem hcb_W₀ hrel_k
        fun _ _ ↦ ⟨emptyCode W₀ n, (mem_powersetIn hcb_m).mpr
          ⟨emptyCode_mem n, (hasEval_emptyCode hcr hn).1⟩, rfl⟩
      exact ⟨unionCode n F, (mem_powersetIn hcb_m).mpr
          ⟨unionCode_mem n hFW₀, unionCode_sub_base n F⟩,
        F, (mem_powersetIn (prod_mem omega_mem hcb_W₀)).mpr ⟨hFW₀, hFF.1⟩, hFF,
        fun k hk ↦ .inl ⟨he, hFR k hk⟩, rfl⟩
    · have hrel_k : Definable2 W₀ fun k D ↦ D = apply f_read (apply (apply G_tab m) k) := by
        have _ : apply G_tab m ∈ W₀ := apply_mem hGW₀ (TransitiveModel.trans omega_mem hm)
        zfdef [def_app, app_mem]
      have hgm_P : ∀ k ∈ ZFSet.omega.{u}, apply (apply G_tab m) k ∈ P.P := fun k hk ↦ by
        rcases hGR m hm with ⟨-, h0⟩ | ⟨D, hDp, -, hgF, -⟩
        · exact (he h0).elim
        · exact ((mem_powersetIn hPm).mp hDp).2 (apply_mem_codomain hgF hk)
      obtain ⟨F, hFW₀, hFF, hFR⟩ := exists_selector_of_definable omega_mem hcb_W₀ hrel_k
        fun k hk ↦ ⟨apply f_read (apply (apply G_tab m) k),
          apply_mem_codomain hf_func (hgm_P k hk), rfl⟩
      exact ⟨unionCode n F, (mem_powersetIn hcb_m).mpr
          ⟨unionCode_mem n hFW₀, unionCode_sub_base n F⟩,
        F, (mem_powersetIn (prod_mem omega_mem hcb_W₀)).mpr ⟨hFW₀, hFF.1⟩, hFF,
        fun k hk ↦ .inr ⟨he, hFR k hk⟩, rfl⟩
  -- Build `C_seq` and `R` inside `W₀`!
  obtain ⟨C_seq, hCsm, hCsf, hCsr⟩ := exists_selector_of_definable omega_mem hcb_W₀ hdef_C hC_ex
  have hC_ev : ∀ m ∈ ZFSet.omega.{u},
      ∃ B ∈ W₀, HasEval W₀ (cantorRealsIn W₀) (zfNat n) (apply C_seq m) B := by
    intro m hm
    obtain ⟨F, hFp, hFF, hFk, hCeq⟩ := hCsr m hm
    have hFW₀ : F ∈ W₀ := ((mem_powersetIn (prod_mem omega_mem hcb_W₀)).mp hFp).1
    have hFsub : ∀ k ∈ ZFSet.omega.{u}, apply F k ⊆ codeBase (zfNat n) := fun k hk ↦
      ((mem_powersetIn hcb_m).mp (apply_mem_codomain hFF hk)).2
    have hFev : ∀ k ∈ ZFSet.omega.{u},
        ∃ B ∈ W₀, HasEval W₀ (cantorRealsIn W₀) (zfNat n) (apply F k) B := fun k hk ↦ by
      rcases hFk k hk with ⟨-, he⟩ | ⟨hne, he⟩
      · rw [he]; exact ⟨∅, empty_mem W₀, hasEval_emptyCode hcr hn⟩
      · rw [he]
        rcases hGR m hm with ⟨-, h0⟩ | ⟨D, hDp, -, hgF, -⟩
        · exact (hne h0).elim
        · exact hf_ev _ (((mem_powersetIn hPm).mp hDp).2 (apply_mem_codomain hgF hk))
    rw [hCeq]
    exact (exists_eval_unionCode_of_sub hFW₀ hFsub hFev).2.2.1
  have hdef_R : Definable2 W₀ fun m B ↦
      ∃ E ∈ borel W₀ (cantorRealsIn W₀) (zfNat n),
        HasEval W₀ (cantorRealsIn W₀) (zfNat n) (apply C_seq m) E ∧
        B = E ∩ tuples W₀ X (zfNat n) := by
    have h : Definable2 W₀ fun m B ↦
        ∃ E ∈ borel W₀ (cantorRealsIn W₀) (zfNat n),
          HasEval W₀ (cantorRealsIn W₀) (zfNat n) (apply C_seq m) E ∧
          ∀ y ∈ W₀, y ∈ B ↔ y ∈ E ∧ y ∈ tuples W₀ X (zfNat n) := by
      zfdef [def_hasEval hcr hnv, def_app, app_mem]
    refine h.of_iff fun ρ hρ ↦ exists_congr fun E ↦ and_congr_right fun hEb ↦
      and_congr_right fun _ ↦ ⟨fun hall ↦ ZFSet.ext fun y ↦ ?_, fun he y _ ↦ ?_⟩
    · by_cases hy : y ∈ W₀
      · exact (hall y hy).trans (by rw [ZFSet.mem_inter])
      · exact ⟨fun h1 ↦ (hy (TransitiveModel.trans (hρ 1) h1)).elim,
          fun h1 ↦ (hy (TransitiveModel.trans hTx (ZFSet.mem_inter.mp h1).2)).elim⟩
    · rw [he, ZFSet.mem_inter]
  have hR_ex : ∀ m ∈ ZFSet.omega.{u}, ∃ B ∈ borel W₀ X (zfNat n),
      ∃ E ∈ borel W₀ (cantorRealsIn W₀) (zfNat n),
        HasEval W₀ (cantorRealsIn W₀) (zfNat n) (apply C_seq m) E ∧
        B = E ∩ tuples W₀ X (zfNat n) := by
    intro m hm
    obtain ⟨E, hEm, hCE⟩ := hC_ev m hm
    have hEb : E ∈ borel W₀ (cantorRealsIn W₀) (zfNat n) :=
      HasEval.borel hcr hnv hCE
    have hBb : E ∩ tuples W₀ X (zfNat n) ∈ borel W₀ X (zfNat n) :=
      HasEval.borel hX hnv (hasEval_trace hX hXsub hCE)
    exact ⟨_, hBb, E, hEb, hCE, rfl⟩
  obtain ⟨R, hRm, hRf, hRr⟩ := exists_selector_of_definable omega_mem hBm hdef_R hR_ex
  refine ⟨R, (mem_funsIn omega_mem hBm).mpr ⟨hRm, hRf⟩, fun m hm ↦ ?_⟩
  obtain ⟨E, hEb, hCE, hRe⟩ := hRr m hm
  have hEm : E ∈ W₀ := TransitiveModel.trans hBc hEb
  have hCm : apply C_seq m ∈ W₀ :=
    TransitiveModel.trans hcb_W₀ (apply_mem_codomain hCsf hm)
  obtain ⟨F, hFp, hFF, hFk, hCeq⟩ := hCsr m hm
  have hFW₀ : F ∈ W₀ := ((mem_powersetIn (prod_mem omega_mem hcb_W₀)).mp hFp).1
  have hFsub : ∀ k ∈ ZFSet.omega.{u}, apply F k ⊆ codeBase (zfNat n) := fun k hk ↦
    ((mem_powersetIn hcb_m).mp (apply_mem_codomain hFF hk)).2
  have hFev : ∀ k ∈ ZFSet.omega.{u},
      ∃ B ∈ W₀, HasEval W₀ (cantorRealsIn W₀) (zfNat n) (apply F k) B := fun k hk ↦ by
    rcases hFk k hk with ⟨-, he⟩ | ⟨hne, he⟩
    · rw [he]; exact ⟨∅, empty_mem W₀, hasEval_emptyCode hcr hn⟩
    · rw [he]
      rcases hGR m hm with ⟨-, h0⟩ | ⟨D, hDp, -, hgF, -⟩
      · exact (hne h0).elim
      · exact hf_ev _ (((mem_powersetIn hPm).mp hDp).2 (apply_mem_codomain hgF hk))
  have hC_iff : evalCodeOn W n (apply C_seq m) z_n ↔ m ∈ A := by
    rw [hCeq, (exists_eval_unionCode_of_sub hFW₀ hFsub hFev).2.2.2 W hW₀W z_n hz_W]
    constructor
    · rintro ⟨k, hk, hev_k⟩
      rcases hFk k hk with ⟨-, he⟩ | ⟨hne, he⟩
      · rw [he] at hev_k
        have hemp_eq : emptyCode W₀ n = emptyCode W n := by
          unfold emptyCode pairInterCode pairUnionCode; congr 1; congr 1
          ext z; simp only [ZFSet.mem_pairSep]
          have h0s := (hasEval_negCode (V := W₀) hcr (hasEval_cylCode hcr hn 0 0)).1
          have h1s := (hasEval_negCode (V := W₀) hcr (hasEval_cylCode hcr hn 0 1)).1
          have h0m : negCode (cylCode 0 0 0) ∈ W₀ := negCode_mem (cylCode_mem 0 0 0)
          have h1m : negCode (cylCode 0 0 1) ∈ W₀ := negCode_mem (cylCode_mem 0 0 1)
          constructor
          · rintro ⟨a, ha, b, hb, rfl, hr⟩
            exact ⟨a, ha, b, (mem_powersetIn (cbMem' W n)).mpr
              ⟨hW₀W ((mem_powersetIn hcb_m).mp hb).1,
               ((mem_powersetIn hcb_m).mp hb).2⟩, rfl, hr⟩
          · rintro ⟨a, ha, b, _, rfl, hr⟩
            rcases hr with ⟨h0, rfl⟩ | ⟨hne, rfl⟩
            · exact ⟨a, ha, _, (mem_powersetIn hcb_m).mpr ⟨h0m, h0s⟩, rfl, .inl ⟨h0, rfl⟩⟩
            · exact ⟨a, ha, _, (mem_powersetIn hcb_m).mpr ⟨h1m, h1s⟩, rfl, .inr ⟨hne, rfl⟩⟩
        rw [hemp_eq] at hev_k
        exact (evalCodeOn_emptyCode hn hev_k).elim
      · rw [he] at hev_k
        rcases hGR m hm with ⟨-, h0⟩ | ⟨D, hDp, hDf, hgF, -⟩
        · exact (hne h0).elim
        · have hdD := apply_mem_codomain hgF hk
          have hdP := ((mem_powersetIn hPm).mp hDp).2 hdD
          have hdG : apply (apply G_tab m) k ∈ G := (hf_read _ hdP).mpr hev_k
          rw [← hσval]
          have := (truth_mem hG (check_mem P.one_mem (TransitiveModel.trans hω_M hm)) hσm
            (isName_check P.one_mem_P m) hσN).mpr ⟨_, hdG, (hDf _ hdD).2⟩
          rwa [val_check hG.one_mem m] at this
    · intro hmA
      rw [← hσval] at hmA
      obtain ⟨p, hpG, hpf⟩ := (truth_mem hG
        (check_mem P.one_mem (TransitiveModel.trans hω_M hm)) hσm
        (isName_check P.one_mem_P m) hσN).mp (by rwa [val_check hG.one_mem m])
      rcases hGR m hm with ⟨hno, -⟩ | ⟨D, hDp, hDf, hgF, hmax⟩
      · exact (hno p (hG.subset hpG) ⟨hG.subset hpG, hpf⟩).elim
      · have hd_k : ∃ k ∈ ZFSet.omega.{u}, apply (apply G_tab m) k ∈ G := by
          have hdef_k : Definable1 M.carrier fun r ↦
              (∃ k ∈ ZFSet.omega.{u}, P.Le r (apply (apply G_tab m) k)) ∨ ¬ P.Compat r p := by
            have _ := apply_mem hGM (TransitiveModel.trans hω_M hm)
            have _ := TransitiveModel.trans hPm (hG.subset hpG)
            zfdef [CapturePatterns.le_def P, compat_def P, def_app, app_mem]
          have hdk : P.IsDense (ZFSet.sep (fun r ↦
              (∃ k ∈ ZFSet.omega.{u}, P.Le r (apply (apply G_tab m) k)) ∨
              ¬ P.Compat r p) P.P) := by
            intro r hr
            by_cases hc : P.Compat r p
            · obtain ⟨w, hw, hwr, hwp⟩ := hc
              obtain ⟨k', hk', u', hu', hu'w, hu'g⟩ := hmax w hw ⟨hw, ForcesMem.mono hpf hwp⟩
              exact ⟨u', ZFSet.mem_sep.mpr ⟨hu', .inl ⟨k', hk', hu'g⟩⟩, hu'w.trans hwr⟩
            · exact ⟨r, ZFSet.mem_sep.mpr ⟨hr, .inr hc⟩, P.le_refl r hr⟩
          obtain ⟨r, hrG, hrE⟩ := hG.meets_dense _ (sep_mem_of_definable hdef_k hPm) hdk
          rcases (ZFSet.mem_sep.mp hrE).2 with ⟨k', hk', hrg⟩ | hinc
          · exact ⟨k', hk', hG.upward hrG
              (((mem_powersetIn hPm).mp hDp).2 (apply_mem_codomain hgF hk')) hrg⟩
          · obtain ⟨w, hwG, hwr, hwp⟩ := hG.directed hrG hpG
            exact (hinc ⟨w, hG.subset hwG, hwr, hwp⟩).elim
        obtain ⟨k', hk', hgkG⟩ := hd_k
        have hne : apply G_tab m ≠ ∅ := by
          intro h0
          have hp := pair_apply_mem (isFunction_of_isFunc hgF)
            ((dom_eq_of_isFunc hgF).symm ▸ hk')
          rw [h0] at hp
          exact ZFSet.notMem_empty _ hp
        refine ⟨k', hk', ?_⟩
        rcases hFk k' hk' with ⟨he, -⟩ | ⟨-, he⟩
        · exact (hne he).elim
        · rw [he]
          exact (hf_read _ (((mem_powersetIn hPm).mp hDp).2 (apply_mem_codomain hgF hk'))).mp hgkG
  constructor
  · intro hmA
    exact ⟨apply C_seq m, hCm, E, hEm, hCE, hRe.symm, hC_iff.mpr hmA⟩
  · rintro ⟨C, hCm', B', hB'm, hCB', hBe, hevC⟩
    have hagree : ∀ y ∈ tuples W₀ X (zfNat n), y ∈ B' ↔ y ∈ E := fun y hy ↦ by
      have h1 := congrArg (y ∈ ·) hBe
      have h2 := congrArg (y ∈ ·) hRe
      rw [ZFSet.mem_inter, and_iff_left hy] at h1 h2
      exact Iff.of_eq (h1.trans h2)
    exact hC_iff.mp ((evalCodeOn_eq_of_agree_on_X hW₀W hX hXsub hCm' hCm hCB' hCE
      hagree hnonpos hz_W).mp hevC)

end TopologyByExample.Forcing.CaptureTheta
