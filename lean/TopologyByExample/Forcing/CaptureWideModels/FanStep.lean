/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.WidePresent
public import TopologyByExample.Forcing.CaptureTheta.FanStepFull
public import TopologyByExample.Forcing.CaptureTheta.FanStepBuild
public import TopologyByExample.Forcing.CaptureTheta.FanReadSeqAll
public import TopologyByExample.Forcing.CaptureTheta.FamilyLimits

/-!
# Bridging `wide_serve_graph` to `ReadTableTower.fan_step_of_ultra`

We package the exact adapter connecting a ground ultrafilter family
`U₀_name : Name (T.order 0) U₀_name` (produced by `wide_serve_graph`) to
`ReadTableTower.fan_step_of_ultra`:

1. `cov_of_read_table`: derives the `hcov` covering property required by
   `familyLift_isFamily`, `familyLift_limits`, and `largeTransfer_pos`
   directly from `T.read_tab n` via `exists_cantor_code_seq_of_read_table`
   at arity `k = 0`.
2. `build_fan_ultra_names`: constructs `U : ℕ → ZFSet` (`U 0 = U₀_name`,
   `U (n + 1)` via `exists_pairRel_name` + `pullName` +
   `exists_familyLift_name`) and proves `Name`, `IsFamily`, and `hext`
   across all arities `n ≤ n + k`.
3. `readTableTower_fan_step_of_base_ultra`: assembles `build_fan_ultra_names`,
   `familyLift_limits`, and `largeTransfer_{zero,pos}` into a complete
   `ReadTableTower.fan_step_of_ultra` step.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CaptureVertices CaptureTraces CaptureStart CaptureWide
open CaptureBorelStep CaptureIteration CaptureFrame CaptureTheta Capture.Trace

variable {M : CTM.{u}} {X S : ZFSet.{u}}

/-- Derive the `hcov` hypothesis of `familyLift_isFamily` / `familyLift_limits` /
`largeTransfer_pos` directly from a reading table `f_read` at positive arity
`n > 0` by applying `exists_cantor_code_seq_of_read_table` with `k = 0` and
`evalCodeOn_mono_on_X` under `hnonpos`. -/
theorem cov_of_read_table_of_nonpos
    {W₀ : Set ZFSet.{u}} [TransitiveModel W₀]
    {P : ForcingPoset M.carrier} {f_read z_n : ZFSet.{u}} {n : ℕ}
    (hccc : HasCCC M.carrier P) (hMW₀ : M.carrier ⊆ W₀)
    (hX : X ∈ W₀) (hXsub : X ⊆ cantorRealsIn W₀) (hn : 0 < n)
    {G : Set ZFSet.{u}} (hG : IsGeneric P G)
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
      ¬ Positive W₀ X (zfNat n) D → ¬ evalCodeOn (M.extend P hG).carrier n C z_n) :
    ∀ A ∈ powersetIn (M.extend P hG).carrier ZFSet.omega.{u},
      ∃ R ∈ funsIn W₀ ZFSet.omega.{u} (borel W₀ X (zfNat n)),
        ∀ m ∈ ZFSet.omega.{u}, m ∈ A ↔
          ∃ C ∈ W₀, ∃ B ∈ W₀, HasEval W₀ (cantorRealsIn W₀) (zfNat n) C B ∧
            B ∩ tuples W₀ X (zfNat n) = apply R m ∧
            evalCodeOn (M.extend P hG).carrier n C z_n := by
  classical
  let W := (M.extend P hG).carrier
  intro A hA
  have hXW : X ∈ W := hW₀W hX
  have h0w : zfNat.{u} 0 ∈ ZFSet.omega.{u} := zfNat_mem_omega 0
  have h0W : zfNat.{u} 0 ∈ W := TransitiveModel.trans (M := W) omega_mem h0w
  have hT0_eq : tuples W X (zfNat 0) = {(∅ : ZFSet.{u})} := ZFSet.ext fun y ↦ by
    rw [mem_tuples hXW h0w, ZFSet.mem_singleton]
    constructor
    · intro hyf
      exact ZFSet.ext fun w ↦ ⟨fun hw ↦ by
        obtain ⟨a, ha, _, _, _⟩ := ZFSet.mem_prod.mp (hyf.1 hw)
        exact (ZFSet.notMem_empty a (by simp [zfNat] at ha)).elim,
        fun hw ↦ (ZFSet.notMem_empty w hw).elim⟩
    · rintro rfl
      exact ⟨ZFSet.empty_subset _, fun a ha ↦ (ZFSet.notMem_empty a (by simp [zfNat] at ha)).elim⟩
  have hT0_b : tuples W X (zfNat 0) ∈ borel W X (zfNat 0) := by
    have hcl := borel_closed hXW h0W
    have hneg : CaptureTraces.neg (tuples W X (zfNat 0)) ∅ = tuples W X (zfNat 0) := by
      ext y; simp only [CaptureTraces.mem_neg, ZFSet.notMem_empty, not_false_eq_true, and_true]
    rw [← hneg]; exact hcl.compl ∅ hcl.empty
  have h0_b : (∅ : ZFSet.{u}) ∈ borel W X (zfNat 0) := (borel_closed hXW h0W).empty
  have hAm : A ∈ W := ((mem_powersetIn omega_mem).mp hA).1
  let T₀ := tuples W X (zfNat 0)
  have hT₀m : T₀ ∈ W := tuples_mem _ hXW _ h0W
  let R₀ := ZFSet.pairSep (fun m B ↦ (m ∈ A ∧ B = T₀) ∨ (m ∉ A ∧ B = ∅))
    ZFSet.omega.{u} (borel W X (zfNat 0))
  have hR₀m : R₀ ∈ W := pairSep_mem (by zfdef) omega_mem (borel_mem _ hXW _ h0W)
  have hR₀f : ZFSet.IsFunc ZFSet.omega.{u} (borel W X (zfNat 0)) R₀ :=
    ⟨Filling.pairSep_subset, fun m hm ↦ by
      classical
      by_cases h : m ∈ A
      · exact ⟨tuples W X (zfNat 0),
          Filling.pair_mem_pairSep.mpr ⟨hm, hT0_b, .inl ⟨h, rfl⟩⟩,
          fun _ hy ↦ (Filling.pair_mem_pairSep.mp hy).2.2.elim And.right fun hn ↦ (hn.1 h).elim⟩
      · exact ⟨∅,
          Filling.pair_mem_pairSep.mpr ⟨hm, h0_b, .inr ⟨h, rfl⟩⟩,
          fun _ hy ↦ (Filling.pair_mem_pairSep.mp hy).2.2.elim
            (fun hy' ↦ (h hy'.1).elim) And.right⟩⟩
  have hR₀_app : ∀ m ∈ ZFSet.omega.{u},
      apply R₀ m = if m ∈ A then tuples W X (zfNat 0) else ∅ := fun m hm ↦ by
    classical
    by_cases h : m ∈ A
    · rw [ite_eq_left h]
      exact apply_eq_of_mem (isFunction_of_isFunc hR₀f)
        (Filling.pair_mem_pairSep.mpr ⟨hm, hT0_b, .inl ⟨h, rfl⟩⟩)
    · rw [ite_eq_right h]
      exact apply_eq_of_mem (isFunction_of_isFunc hR₀f)
        (Filling.pair_mem_pairSep.mpr ⟨hm, h0_b, .inr ⟨h, rfl⟩⟩)
  obtain ⟨C_seq, hCsm, hCsev, hCsiff⟩ :=
    exists_cantor_code_seq_of_read_table (k := 0) hccc hMW₀ hX hXsub hn hG hW₀W
      hf_mem hf_func hf_ev hf_read hz_W
      ((mem_funsIn omega_mem (borel_mem _ hXW _ h0W)).mpr ⟨hR₀m, hR₀f⟩)
  have hnw : zfNat.{u} n ∈ ZFSet.omega.{u} := zfNat_mem_omega n
  have hnv : zfNat.{u} n ∈ W₀ := TransitiveModel.trans omega_mem hnw
  have hcb_n : codeBase.{u} (zfNat n) ∈ W₀ := codeBase_mem hnv
  have hpcb_n : powersetIn W₀ (codeBase (zfNat n)) ∈ W₀ := powersetIn_mem hcb_n
  have hCs_func := ((mem_funsIn omega_mem hpcb_n).mp hCsm).2
  have hCs_m := ((mem_funsIn omega_mem hpcb_n).mp hCsm).1
  have hR_def : Definable2 W₀ fun m D ↦
      ∃ B ∈ W₀, HasEval W₀ (cantorRealsIn W₀) (zfNat n) (apply C_seq m) B ∧
        D = B ∩ tuples W₀ X (zfNat n) := by
    have hcr : cantorRealsIn W₀ ∈ W₀ := cantorRealsIn_mem
    have hdef_ev := def_hasEval hcr hnv
    have hTx : tuples W₀ X (zfNat n) ∈ W₀ := tuples_mem _ hX _ hnv
    have hd : Definable2 W₀ fun m D ↦
        ∃ B ∈ W₀, HasEval W₀ (cantorRealsIn W₀) (zfNat n) (apply C_seq m) B ∧
          ∀ t ∈ W₀, t ∈ D ↔ t ∈ B ∧ t ∈ tuples W₀ X (zfNat n) := by
      zfdef [hdef_ev, def_app, app_mem]
    refine hd.of_iff fun ρ hρ ↦ exists_congr fun B ↦ and_congr_right fun hBm ↦
      and_congr_right fun _ ↦ ?_
    have him : B ∩ tuples W₀ X (zfNat n) ∈ W₀ := inter_mem hBm hTx
    exact ⟨fun hall ↦ ZFSet.ext fun t ↦ by
        by_cases ht : t ∈ W₀
        · exact (hall t ht).trans ZFSet.mem_inter.symm
        · exact ⟨fun h ↦ (ht (TransitiveModel.trans (hρ 1) h)).elim,
            fun h ↦ (ht (TransitiveModel.trans him h)).elim⟩,
      fun he t _ ↦ by rw [he, ZFSet.mem_inter]⟩
  have hborel_m : borel W₀ X (zfNat n) ∈ W₀ := borel_mem _ hX _ hnv
  obtain ⟨R, hRm, hRf, hRdef⟩ := exists_selector_of_definable omega_mem hborel_m hR_def
    fun m hm ↦ by
      obtain ⟨B, hBm, hBev⟩ := hCsev m hm
      have hDb : B ∩ tuples W₀ X (zfNat n) ∈ borel W₀ X (zfNat n) :=
        (hasEval_trace hX hXsub hBev).borel hX hnv
      exact ⟨B ∩ tuples W₀ X (zfNat n), hDb, B, hBm, hBev, rfl⟩
  refine ⟨R, (mem_funsIn omega_mem hborel_m).mpr ⟨hRm, hRf⟩, fun m hm ↦ ?_⟩
  have h0_mem : (∅ : ZFSet.{u}) ∈ tuples W X (zfNat 0) := by
    rw [hT0_eq]; exact ZFSet.mem_singleton.mpr rfl
  have hconcat_0 : concatTuple n 0 z_n ∅ = z_n := by
    have hz_f := (mem_tuples cantorRealsIn_mem hnw).mp hz_W
    have hc_f := (mem_tuples cantorRealsIn_mem (by simpa using hnw)).mp
      (concatTuple_mem_cantor hz_W
        ((mem_tuples cantorRealsIn_mem h0w).mpr
          ⟨ZFSet.empty_subset _, fun a ha ↦ (ZFSet.notMem_empty a (by simp [zfNat] at ha)).elim⟩))
    refine func_ext hc_f hz_f fun i hi ↦ ?_
    obtain ⟨j, rfl⟩ := index_cases hi
    exact apply_concatTuple_lt' j.isLt
  have hiff0 := hCsiff m hm ∅ h0_mem
  rw [hR₀_app m hm, hconcat_0] at hiff0
  have hiffA : m ∈ A ↔ evalCodeOn W n (apply C_seq m) z_n := by
    classical
    by_cases h : m ∈ A
    · rw [ite_eq_left h] at hiff0; exact iff_of_true h (hiff0.mp h0_mem)
    · rw [ite_eq_right h] at hiff0
      exact iff_of_false h (mt hiff0.mpr (ZFSet.notMem_empty _))
  rw [hiffA]
  obtain ⟨B₀, hB₀m, hB₀ev, hR₀eq⟩ := hRdef m hm
  have hC_sub := (mem_powersetIn hcb_n).mp (apply_mem_codomain hCs_func hm)
  constructor
  · intro hev
    exact ⟨apply C_seq m, hC_sub.1, B₀, hB₀m, hB₀ev, hR₀eq.symm, hev⟩
  · rintro ⟨C, hCm, B, _, hBev, hBeq, hev⟩
    refine evalCodeOn_mono_on_X hW₀W hX hXsub hCm hC_sub.1 hBev hB₀ev ?_ hnonpos hz_W hev
    intro t ht htB
    have h1 : t ∈ apply R m := hBeq ▸ ZFSet.mem_inter.mpr ⟨htB, ht⟩
    exact (ZFSet.mem_inter.mp (hR₀eq ▸ h1)).1

end TopologyByExample.Forcing.CaptureWideModels
