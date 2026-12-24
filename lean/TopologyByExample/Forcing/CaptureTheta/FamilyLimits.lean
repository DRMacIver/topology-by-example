/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureTheta.FanReadSeqAll
public import TopologyByExample.Forcing.CaptureEvents.Extension

/-!
# `CaptureRank.Limits` for lifted ultrafilter families

Using `FanReadSeqAll.exists_cantor_code_seq_of_read_table`,
`FanLiftUltra.borel_phi_mem`, `FanLimits.exists_substLastCode`, and
`DetCodeSub.exists_substFirstCode`, we prove:

- `familyLift_limits`: for any ccc forcing poset `P : ForcingPoset M.carrier`,
  reading table `f_read ∈ W₀` (`M.carrier ⊆ W₀ ⊆ M[G]`) at `z_n ∈ (2^ω)^n`
  (`0 < n`), and `tests W₀ X S`-measurable ground ultrafilter family `U₀ ∈ W₀`
  satisfying `hnonpos` and `hcov`, the lifted family
  `U_lift := familyLift M[G] z_n (pairOfUltraFam W₀ X U₀ n) n` satisfies
  `CaptureRank.Limits (familySystem hULm hULf) X (zfNat k)` for every `k : ℕ`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureTheta

open TransitiveModel CaptureVertices CaptureTraces CaptureBorelStep
open CaptureFrame CaptureIteration Capture.Trace CaptureEvents

variable {W₀ : Set ZFSet.{u}} [TransitiveModel W₀]
  {M : CTM.{u}} {P : ForcingPoset M.carrier}
  {X S U₀ f_read z_n : ZFSet.{u}} {n k : ℕ}

private theorem cbMem_fll (V : Set ZFSet.{u}) [TransitiveModel V] (m : ℕ) :
    codeBase.{u} (zfNat m) ∈ V :=
  codeBase_mem (TransitiveModel.trans (M := V) omega_mem (zfNat_mem_omega m))

private theorem test_zero_arity {W : Set ZFSet.{u}} [TransitiveModel W]
    (hX : X ∈ W) {Q : ZFSet.{u} → Prop} :
    CaptureTraces.Test W X (zfNat 0) Q := by
  have h0m : zfNat.{u} 0 ∈ W := TransitiveModel.trans (M := W) omega_mem (zfNat_mem_omega 0)
  have hT0 : tuples W X (zfNat 0) = {(∅ : ZFSet.{u})} := ZFSet.ext fun y ↦ by
    rw [mem_tuples hX (zfNat_mem_omega 0), ZFSet.mem_singleton]
    constructor
    · intro hyf
      exact ZFSet.ext fun w ↦ ⟨fun hw ↦ by
        obtain ⟨a, ha, _, _, _⟩ := ZFSet.mem_prod.mp (hyf.1 hw)
        exact (ZFSet.notMem_empty a (by simp [zfNat] at ha)).elim,
        fun hw ↦ (ZFSet.notMem_empty w hw).elim⟩
    · rintro rfl
      exact ⟨ZFSet.empty_subset _, fun a ha ↦ (ZFSet.notMem_empty a (by simp [zfNat] at ha)).elim⟩
  have hcl := borel_closed hX h0m
  by_cases hQ : Q ∅
  · have heq : ZFSet.sep Q (tuples W X (zfNat 0)) = tuples W X (zfNat 0) := by
      rw [hT0]; ext y; simp only [ZFSet.mem_sep, ZFSet.mem_singleton]
      exact ⟨And.left, fun hy ↦ ⟨hy, hy ▸ hQ⟩⟩
    change ZFSet.sep Q (tuples W X (zfNat 0)) ∈ borel W X (zfNat 0)
    rw [heq]
    have hneg : CaptureTraces.neg (tuples W X (zfNat 0)) ∅ = tuples W X (zfNat 0) := by
      ext y; simp only [CaptureTraces.mem_neg, ZFSet.notMem_empty, not_false_eq_true, and_true]
    rw [← hneg]
    exact hcl.compl ∅ (hcl.empty)
  · have heq : ZFSet.sep Q (tuples W X (zfNat 0)) = ∅ := by
      rw [hT0]; ext y; simp only [ZFSet.mem_sep, ZFSet.mem_singleton, ZFSet.notMem_empty, iff_false]
      rintro ⟨rfl, h⟩; exact hQ h
    change ZFSet.sep Q (tuples W X (zfNat 0)) ∈ borel W X (zfNat 0)
    rw [heq]; exact hcl.empty

set_option linter.longDeclaration false in
/-- Every lifted family `familyLift M[G] z_n (pairOfUltraFam W₀ X U₀ n) n`
satisfies `CaptureRank.Limits` on `X` at every arity `k : ℕ`. -/
theorem familyLift_limits
    (hccc : HasCCC M.carrier P) (hMW₀ : M.carrier ⊆ W₀)
    (hBase : CaptureFrame.Base W₀ X S)
    (hXsub : X ⊆ cantorRealsIn W₀) (hsec : Sections W₀ X)
    (hU₀m : U₀ ∈ W₀) (hU₀ : IsFamily W₀ U₀)
    (hMeas : ∀ t ∈ finSeqs ZFSet.omega.{u}, Measurable S (tests W₀ X S) (fanAt U₀ t))
    (hn : 0 < n)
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
      ¬ Positive W₀ X (zfNat n) D → ¬ evalCodeOn (M.extend P hG).carrier n C z_n)
    (hcov : ∀ A ∈ powersetIn (M.extend P hG).carrier ZFSet.omega.{u},
      ∃ R ∈ funsIn W₀ ZFSet.omega.{u} (borel W₀ X (zfNat n)),
        ∀ m ∈ ZFSet.omega.{u}, m ∈ A ↔
          ∃ C ∈ W₀, ∃ B ∈ W₀, HasEval W₀ (cantorRealsIn W₀) (zfNat n) C B ∧
            B ∩ tuples W₀ X (zfNat n) = apply R m ∧
            evalCodeOn (M.extend P hG).carrier n C z_n)
    (k : ℕ) :
    let W := (M.extend P hG).carrier
    let U_lift := familyLift W z_n (pairOfUltraFam W₀ X U₀ n) n
    have hULm : U_lift ∈ W := familyLift_mem
      (TransitiveModel.trans (tuples_mem _ cantorRealsIn_mem _
        (TransitiveModel.trans (M := W) omega_mem (zfNat_mem_omega n))) hz_W)
      (hW₀W (pairOfUltraFam_mem hBase.mem_X hU₀m n)) n
    have hULf : IsFamily W U_lift :=
      familyLift_isFamily hW₀W hBase hXsub hsec hU₀m hU₀ hMeas hn hz_W hnonpos hcov
    CaptureRank.Limits (familySystem hULm hULf) X (zfNat k) := by
  intro W U_lift hULm hULf t ht E hE hEb
  by_cases hk0 : k = 0
  · subst hk0; exact test_zero_arity (hW₀W hBase.mem_X)
  have hk_pos : 0 < k := Nat.pos_of_ne_zero hk0
  have hX : X ∈ W₀ := hBase.mem_X
  have hXW : X ∈ W := hW₀W hX
  have hXsubW : X ⊆ cantorRealsIn W := fun r hr ↦ by
    obtain ⟨hrm, hrf⟩ := mem_cantorRealsIn.mp (hXsub hr)
    exact mem_cantorRealsIn.mpr ⟨hW₀W hrm, hrf⟩
  have hω₀ : ZFSet.omega.{u} ∈ W₀ := omega_mem
  have hωW : ZFSet.omega.{u} ∈ W := omega_mem
  have hcr₀ : cantorRealsIn W₀ ∈ W₀ := cantorRealsIn_mem
  have hcrW : cantorRealsIn W ∈ W := cantorRealsIn_mem
  have hnw : zfNat.{u} n ∈ ZFSet.omega.{u} := zfNat_mem_omega n
  have hkw : zfNat.{u} k ∈ ZFSet.omega.{u} := zfNat_mem_omega k
  have hnkw : zfNat.{u} (n + k) ∈ ZFSet.omega.{u} := zfNat_mem_omega (n + k)
  have hnv : zfNat.{u} n ∈ W₀ := TransitiveModel.trans hω₀ hnw
  have hkv : zfNat.{u} k ∈ W₀ := TransitiveModel.trans hω₀ hkw
  have hnkv : zfNat.{u} (n + k) ∈ W₀ := TransitiveModel.trans hω₀ hnkw
  have hTx_n : tuples W₀ X (zfNat n) ∈ W₀ := tuples_mem _ hX _ hnv
  have hTx_nk : tuples W₀ X (zfNat (n + k)) ∈ W₀ := tuples_mem _ hX _ hnkv
  have hTx_k_W : tuples W X (zfNat k) ∈ W := tuples_mem _ hXW _ (hW₀W hkv)
  have hTc_n : tuples W₀ (cantorRealsIn W₀) (zfNat n) ∈ W₀ := tuples_mem _ hcr₀ _ hnv
  have hcb_n : codeBase.{u} (zfNat n) ∈ W₀ := cbMem_fll W₀ n
  have hpcb_n : powersetIn W₀ (codeBase (zfNat n)) ∈ W₀ := powersetIn_mem hcb_n
  have hcb_nk : codeBase.{u} (zfNat (n + k)) ∈ W₀ := cbMem_fll W₀ (n + k)
  have hpcb_nk : powersetIn W₀ (codeBase (zfNat (n + k))) ∈ W₀ := powersetIn_mem hcb_nk
  have hBk_W : borel W X (zfNat k) ∈ W := borel_mem _ hXW _ (hW₀W hkv)
  have hBnk_0 : borel W₀ X (zfNat (n + k)) ∈ W₀ := borel_mem _ hX _ hnkv
  -- Step 1: Pack `j ↦ { y ∈ tuples W X k | E j y }` into `R ∈ funsIn W ω (borel W X k)`.
  have hdef_R : Definable2 W fun j B ↦
      ∀ y ∈ W, y ∈ B ↔ y ∈ tuples W X (zfNat k) ∧ E j y := by
    zfdef [hE]
  obtain ⟨R, hRm, hRf, hRr⟩ := exists_selector_of_definable hωW hBk_W hdef_R fun j hj ↦
    ⟨ZFSet.sep (E j) (tuples W X (zfNat k)), hEb j hj, fun y _ ↦ ZFSet.mem_sep⟩
  have hR_eval : ∀ j ∈ ZFSet.omega.{u}, ∀ y ∈ tuples W X (zfNat k),
      y ∈ apply R j ↔ E j y := fun j hj y hy ↦ by
    have := hRr j hj y (TransitiveModel.trans hTx_k_W hy)
    rwa [and_iff_right hy] at this
  have hR_mem : R ∈ funsIn W ZFSet.omega.{u} (borel W X (zfNat k)) :=
    (mem_funsIn hωW hBk_W).mpr ⟨hRm, hRf⟩
  -- Step 2: Lift `R` to a `W₀`-sequence of deterministic Cantor codes of arity `n + k`.
  obtain ⟨C_seq, hCsm_p, hCs_ev, hCs_iff⟩ :=
    exists_cantor_code_seq_of_read_table hccc hMW₀ hX hXsub hn hG hW₀W
      hf_mem hf_func hf_ev hf_read hz_W hR_mem
  obtain ⟨hCsm, hCsf⟩ := (mem_funsIn hω₀ hpcb_nk).mp hCsm_p
  -- Step 3: Trace `C_seq` onto `X` in `W₀` and apply `borel_phi_mem`.
  have hdef_R0 : Definable2 W₀ fun j B ↦
      ∃ A ∈ W₀, HasEval W₀ (cantorRealsIn W₀) (zfNat (n + k)) (apply C_seq j) A ∧
        ∀ u ∈ W₀, u ∈ B ↔ u ∈ A ∧ u ∈ tuples W₀ X (zfNat (n + k)) := by
    have hdef_ev := def_hasEval (V := W₀) hcr₀ hnkv
    zfdef [hdef_ev, def_app, app_mem]
  obtain ⟨R₀, hR₀m, hR₀f, hR₀r⟩ := exists_selector_of_definable hω₀ hBnk_0 hdef_R0 fun j hj ↦ by
    obtain ⟨A, hAm, hAE⟩ := hCs_ev j hj
    have htr := hasEval_trace hX hXsub hAE
    have htr_m : A ∩ tuples W₀ X (zfNat (n + k)) ∈ borel W₀ X (zfNat (n + k)) :=
      HasEval.borel hX hnkv htr
    exact ⟨A ∩ tuples W₀ X (zfNat (n + k)), htr_m, A, hAm, hAE, fun _ _ ↦ ZFSet.mem_inter⟩
  have hR₀_mem : R₀ ∈ funsIn W₀ ZFSet.omega.{u} (borel W₀ X (zfNat (n + k))) :=
    (mem_funsIn hω₀ hBnk_0).mpr ⟨hR₀m, hR₀f⟩
  have hUtm : fanAt U₀ t ∈ W₀ :=
    fanAt_mem hU₀m (TransitiveModel.trans (finSeqs_mem_of_mem hω₀) ht)
  have hBphi : ZFSet.sep (fun u ↦ ZFSet.sep (fun j ↦ u ∈ apply R₀ j) ZFSet.omega.{u} ∈ fanAt U₀ t)
      (tuples W₀ X (zfNat (n + k))) ∈ borel W₀ X (zfNat (n + k)) :=
    borel_phi_mem hBase hsec (hU₀ t ht) (hMeas t ht) (n + k) hR₀_mem
  obtain ⟨C_phi, hCphim, A_phi, -, hCphi_ev, hCphi_eq⟩ :=
    exists_cantor_code_of_borel hX hXsub (Nat.lt_of_lt_of_le hn (Nat.le_add_right n k)) hBphi
  -- Step 4: For every `y ∈ tuples W X k = tuples W₀ X k`, build a witness pair in `pairOfUltraC`.
  have hpair_eq : ∀ y ∈ tuples W X (zfNat k),
      Large ((familySystem hULm hULf).fan t) (fun j ↦ E j y) ↔
        evalCodeOn W (n + k) C_phi (concatTuple n k z_n y) := by
    intro y hy
    have hy₀ : y ∈ tuples W₀ X (zfNat k) := by rwa [← tuples_ext hW₀W hX hkw]
    have hy₀_cr : y ∈ tuples W₀ (cantorRealsIn W₀) (zfNat k) :=
      tuples_sub_cantor hX hXsub (zfNat k) hkw hy₀
    have hy₀_m : y ∈ W₀ := TransitiveModel.trans (tuples_mem _ hX _ hkv) hy₀
    have hsn : shiftNat.{u} n k ∈ W₀ := shiftNat_mem W₀ n k
    have hdef_sub : Definable2 W₀ fun u v ↦
        u ∈ tuples W₀ X (zfNat n) ∧ v ∈ tuples W₀ X (zfNat (n + k)) ∧
        (∀ i ∈ zfNat n, apply v i = apply u i) ∧
        (∀ i ∈ zfNat k, ∀ i' ∈ zfNat (n + k),
          ZFSet.pair i i' ∈ shiftNat n k → apply v i' = apply y i) := by
      zfdef [def_app, app_mem]
    have hsub_iff : ∀ u v, (u ∈ tuples W₀ X (zfNat n) ∧ v ∈ tuples W₀ X (zfNat (n + k)) ∧
        (∀ i ∈ zfNat n, apply v i = apply u i) ∧
        (∀ i ∈ zfNat k, ∀ i' ∈ zfNat (n + k),
          ZFSet.pair i i' ∈ shiftNat n k → apply v i' = apply y i)) ↔
        (u ∈ tuples W₀ X (zfNat n) ∧ v = concatTuple n k u y) := fun u v ↦
      and_congr_right fun hu ↦ by
        have hcy := concatTuple_mem_tuples hX hu hy₀
        constructor
        · rintro ⟨hv, h1, h2⟩
          exact func_ext ((mem_tuples hX hnkw).mp hv) ((mem_tuples hX hnkw).mp hcy) fun i hi ↦ by
            obtain ⟨j, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ hnkw hi)
            have hjl := zfNat_mem_iff.mp hi
            by_cases hjn : j < n
            · rw [h1 _ (zfNat_mem_iff.mpr hjn), apply_concatTuple_lt' hjn]
            · have hjk : j - n < k := by omega
              have hjeq : n + (j - n) = j := by omega
              rw [h2 _ (zfNat_mem_iff.mpr hjk) _ hi
                  (mem_shiftNat.mpr ⟨j - n, hjk, rfl, congrArg zfNat hjeq.symm⟩),
                show zfNat.{u} j = zfNat (n + (j - n)) from congrArg zfNat hjeq.symm,
                apply_concatTuple_add' hjk]
        · rintro rfl
          refine ⟨hcy, fun i hi ↦ ?_, fun i hi i' _ hsh ↦ ?_⟩
          · obtain ⟨j, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ hnw hi)
            exact apply_concatTuple_lt' (zfNat_mem_iff.mp hi)
          · obtain ⟨j, hjk, rfl, rfl⟩ := mem_shiftNat.mp hsh
            exact apply_concatTuple_add' hjk
    have hdef_sl : Definable2 W₀ fun j D ↦
        ∃ A ∈ W₀, ∃ B ∈ W₀,
          HasEval W₀ (cantorRealsIn W₀) (zfNat (n + k)) (apply C_seq j) A ∧
          HasEval W₀ (cantorRealsIn W₀) (zfNat n) D B ∧
          ∀ u ∈ tuples W₀ X (zfNat n), ∀ v ∈ tuples W₀ X (zfNat (n + k)),
            (u ∈ tuples W₀ X (zfNat n) ∧ v ∈ tuples W₀ X (zfNat (n + k)) ∧
              (∀ i ∈ zfNat n, apply v i = apply u i) ∧
              (∀ i ∈ zfNat k, ∀ i' ∈ zfNat (n + k),
                ZFSet.pair i i' ∈ shiftNat n k → apply v i' = apply y i)) →
            (u ∈ B ↔ v ∈ A) := by
      have hdef_e1 := def_hasEval (V := W₀) hcr₀ hnkv
      have hdef_e2 := def_hasEval (V := W₀) hcr₀ hnv
      zfdef [hdef_e1, hdef_e2, def_app, app_mem, hdef_sub]
    obtain ⟨C_y, hCym, hCyf, hCyr⟩ := exists_selector_of_definable hω₀ hpcb_n hdef_sl fun j hj ↦ by
      obtain ⟨Aj, hAjm, hAj⟩ := hCs_ev j hj
      have hCj_m : apply C_seq j ∈ W₀ :=
        TransitiveModel.trans hpcb_nk (apply_mem_codomain hCsf hj)
      obtain ⟨Dj, hDjm, hDjs, Bj, hBjm, hBj, hiffj⟩ :=
        exists_substLastCode hn hCj_m hy₀_cr hAj
      refine ⟨Dj, (mem_powersetIn hcb_n).mpr ⟨hDjm, hDjs⟩, Aj, hAjm, Bj, hBjm, hAj, hBj,
        fun u hu v hv hrel ↦ ?_⟩
      obtain ⟨-, hve⟩ := (hsub_iff u v).mp hrel
      subst hve
      have h1 := hiffj W₀ Set.Subset.rfl u (tuples_sub_cantor hX hXsub (zfNat n) hnw hu)
      rwa [evalCodeOn_iff_of_hasEval hBj, evalCodeOn_iff_of_hasEval hAj] at h1
    obtain ⟨Cpy, hCpym, hCpys, Bpy, hBpym, hBpy, hiff_p⟩ :=
      exists_substLastCode hn hCphim hy₀_cr hCphi_ev
    have hpr_mem : ZFSet.pair C_y Cpy ∈ pairOfUltraC W₀ X (fanAt U₀ t) n := by
      unfold pairOfUltraC
      refine ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
        ⟨(mem_funsIn hω₀ hpcb_n).mpr ⟨hCym, hCyf⟩, (mem_powersetIn hcb_n).mpr ⟨hCpym, hCpys⟩⟩,
        ?_, ?_⟩
      · intro j hj
        rw [unpack_pair]
        obtain ⟨_, _, Bj, hBjm, _, hBj, _⟩ := hCyr j hj
        exact ⟨Bj, hBjm, hBj⟩
      · rw [unpack_pair]
        refine ⟨Bpy, hBpym, hBpy, fun u hu ↦ ?_⟩
        have huc := tuples_sub_cantor hX hXsub (zfNat n) hnw hu
        have hcy := concatTuple_mem_tuples hX hu hy₀
        have h1 : u ∈ Bpy ↔ concatTuple n k u y ∈ A_phi := by
          have := hiff_p W₀ Set.Subset.rfl u huc
          rwa [evalCodeOn_iff_of_hasEval hBpy, evalCodeOn_iff_of_hasEval hCphi_ev] at this
        rw [h1, show concatTuple n k u y ∈ A_phi ↔ concatTuple n k u y ∈
            ZFSet.sep (fun w ↦ ZFSet.sep (fun j ↦ w ∈ apply R₀ j) ZFSet.omega.{u} ∈ fanAt U₀ t)
              (tuples W₀ X (zfNat (n + k))) from by
          rw [← hCphi_eq, ZFSet.mem_inter, and_iff_left hcy], ZFSet.mem_sep, and_iff_right hcy]
        have hset : ZFSet.sep (fun j ↦ concatTuple n k u y ∈ apply R₀ j) ZFSet.omega.{u} =
            ZFSet.sep (fun j ↦ evalCodeOn W₀ n (apply C_y j) u) ZFSet.omega.{u} := by
          ext j; simp only [ZFSet.mem_sep]
          refine and_congr_right fun hj ↦ ?_
          obtain ⟨Aj₀, hAj₀m, hAj₀, hR₀_eq⟩ := hR₀r j hj
          obtain ⟨Aj₁, _, Bj₁, _, hAj₁, hBj₁, hBA⟩ := hCyr j hj
          have hAeq : Aj₀ = Aj₁ := HasEval.unique hAj₀ hAj₁
          have h2 : concatTuple n k u y ∈ apply R₀ j ↔ concatTuple n k u y ∈ Aj₁ := by
            have := hR₀_eq _ (TransitiveModel.trans hTx_nk hcy)
            rw [and_iff_left hcy] at this; rwa [← hAeq]
          rw [h2, ← hBA u hu _ hcy ((hsub_iff u _).mpr ⟨hu, rfl⟩),
            ← evalCodeOn_iff_of_hasEval hBj₁]
        rw [hset]
    let A_set := ZFSet.sep (fun j ↦ E j y) ZFSet.omega.{u}
    have hAm : A_set ∈ powersetIn W ZFSet.omega.{u} :=
      (mem_powersetIn omega_mem).mpr
        ⟨sep_mem_of_definable (by
          have _ : y ∈ W := TransitiveModel.trans hTx_k_W hy
          zfdef [hE]) omega_mem, ZFSet.sep_subset⟩
    have hA_rep : ∀ j ∈ ZFSet.omega.{u}, j ∈ A_set ↔ evalCodeOn W n (apply C_y j) z_n := by
      intro j hj
      rw [ZFSet.mem_sep, and_iff_right hj, ← hR_eval j hj y hy, hCs_iff j hj y hy]
      obtain ⟨Aj, _, Bj, _, hAj, hBj, hBA⟩ := hCyr j hj
      have hCj_m : apply C_seq j ∈ W₀ :=
        TransitiveModel.trans hpcb_nk (apply_mem_codomain hCsf hj)
      have hCjy_m : apply C_y j ∈ W₀ :=
        TransitiveModel.trans hpcb_n (apply_mem_codomain hCyf hj)
      obtain ⟨Dj, hDjm, -, Bj', -, hBj', hiffj⟩ :=
        exists_substLastCode hn hCj_m hy₀_cr hAj
      have hagree : ∀ u ∈ tuples W₀ X (zfNat n), u ∈ Bj ↔ u ∈ Bj' := fun u hu ↦ by
        have hcy := concatTuple_mem_tuples hX hu hy₀
        have h1 := hiffj W₀ Set.Subset.rfl u (tuples_sub_cantor hX hXsub (zfNat n) hnw hu)
        rw [evalCodeOn_iff_of_hasEval hBj', evalCodeOn_iff_of_hasEval hAj] at h1
        exact (hBA u hu _ hcy ((hsub_iff u _).mpr ⟨hu, rfl⟩)).trans h1.symm
      rw [← hiffj W hW₀W z_n hz_W]
      exact evalCodeOn_eq_of_agree_on_X hW₀W hX hXsub hDjm hCjy_m hBj' hBj
        (fun u hu ↦ (hagree u hu).symm) hnonpos hz_W
    have hCp_eval : evalCodeOn W n Cpy z_n ↔ evalCodeOn W (n + k) C_phi (concatTuple n k z_n y) :=
      hiff_p W hW₀W z_n hz_W
    have hfan_eq : (familySystem hULm hULf).fan t =
        liftUltraOfPairs W z_n (pairOfUltraC W₀ X (fanAt U₀ t) n) n := by
      change fanAt U_lift t = _
      rw [fanAt_familyLift (TransitiveModel.trans (tuples_mem _ hcrW _ (hW₀W hnv)) hz_W)
        (hW₀W (pairOfUltraFam_mem hX hU₀m n)) n ht, apply_pairOfUltraFam hX hU₀m n ht]
    have hU_lift : Narrow.IsUltra W
        (liftUltraOfPairs W z_n (pairOfUltraC W₀ X (fanAt U₀ t) n) n) := by
      have := hULf t ht; rwa [show fanAt U_lift t = _ from hfan_eq] at this
    have hlarge_iff : Large ((familySystem hULm hULf).fan t) (fun j ↦ E j y) ↔
        A_set ∈ (familySystem hULm hULf).fan t :=
      ⟨fun ⟨a, ha, hall⟩ ↦ ((hULf t ht).ultra A_set hAm).resolve_right fun hcomp ↦ by
          obtain ⟨j, _, _, hj⟩ := (hULf t ht).unbounded _ ((hULf t ht).inter _ ha _ hcomp)
            ∅ ZFSet.omega_zero
          obtain ⟨hja, hjc⟩ := ZFSet.mem_inter.mp hj
          exact (ZFSet.mem_sdiff.mp hjc).2
            (ZFSet.mem_sep.mpr ⟨((mem_powersetIn hωW).mp ((hULf t ht).sub ha)).2 hja, hall j hja⟩),
       fun hA ↦ ⟨A_set, hA, fun j hj ↦ (ZFSet.mem_sep.mp hj).2⟩⟩
    rw [hlarge_iff, hfan_eq, ← hCp_eval]
    constructor
    · intro hin
      obtain ⟨-, pr', hpr', hrep', hC'ev⟩ := ZFSet.mem_sep.mp hin
      have hne_ev : evalCodeOn W n Cpy z_n := by
        by_contra hneg
        have hCpy_not : evalCodeOn W n (negCode Cpy) z_n := by
          obtain ⟨B', -, hB'⟩ := hasEval_cantor_lift hW₀W hCpym hBpy
          exact (evalCodeOn_negCode hB' hz_W).mpr hneg
        have hcomp_mem : ZFSet.omega.{u} \ A_set ∈
            liftUltraOfPairs W z_n (pairOfUltraC W₀ X (fanAt U₀ t) n) n := by
          have hdef_nc : Definable2 W₀ fun j D ↦
              apply C_y j ⊆ codeBase (zfNat n) ∧ D = negCode (apply C_y j) := by
            have hdn := def_negCode_sub (V := W₀) n
            zfdef [hdn, def_app, app_mem]
          obtain ⟨C_ny, hCnym, hCnyf, hCnyr⟩ :=
            exists_selector_of_definable hω₀ hpcb_n hdef_nc fun j hj ↦ by
              obtain ⟨_, _, Bj, -, _, hBj, _⟩ := hCyr j hj
              have hCjym : apply C_y j ∈ W₀ :=
                TransitiveModel.trans hpcb_n (apply_mem_codomain hCyf hj)
              have hn_ev := hasEval_negCode hcr₀ hBj
              exact ⟨negCode (apply C_y j), (mem_powersetIn hcb_n).mpr ⟨negCode_mem hCjym, hn_ev.1⟩,
                hBj.1, rfl⟩
          have hpr_n : ZFSet.pair C_ny (negCode Cpy) ∈ pairOfUltraC W₀ X (fanAt U₀ t) n := by
            unfold pairOfUltraC
            refine ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
              ⟨(mem_funsIn hω₀ hpcb_n).mpr ⟨hCnym, hCnyf⟩,
               (mem_powersetIn hcb_n).mpr ⟨negCode_mem hCpym, (hasEval_negCode hcr₀ hBpy).1⟩⟩,
              ?_, ?_⟩
            · intro j hj; rw [unpack_pair, (hCnyr j hj).2]
              obtain ⟨_, _, Bj, hBjm, _, hBj, _⟩ := hCyr j hj
              exact ⟨_, sdiff_mem hTc_n hBjm, hasEval_negCode hcr₀ hBj⟩
            · rw [unpack_pair]
              refine ⟨_, sdiff_mem hTc_n hBpym, hasEval_negCode hcr₀ hBpy, fun u hu ↦ ?_⟩
              have huc := tuples_sub_cantor hX hXsub (zfNat n) hnw hu
              rw [ZFSet.mem_sdiff, and_iff_right huc]
              dsimp only []
              have hpr_sep := hpr_mem
              unfold pairOfUltraC at hpr_sep
              obtain ⟨-, -, hU_ev⟩ := ZFSet.mem_sep.mp hpr_sep
              rw [unpack_pair] at hU_ev
              obtain ⟨Bpy', -, hBpy', hBiff⟩ := hU_ev
              have hBeq := HasEval.unique hBpy' hBpy
              have hcomp_s : ZFSet.sep (fun j ↦ evalCodeOn W₀ n (apply C_ny j) u) ZFSet.omega.{u} =
                  ZFSet.omega.{u} \
                    (ZFSet.sep (fun j ↦ evalCodeOn W₀ n (apply C_y j) u) ZFSet.omega.{u}) := by
                ext j; simp only [ZFSet.mem_sep, ZFSet.mem_sdiff]
                refine ⟨fun ⟨hj, hev⟩ ↦ ?_, fun ⟨hj, hno⟩ ↦ ?_⟩
                · rw [(hCnyr j hj).2] at hev
                  obtain ⟨_, _, Bj, -, _, hBj, _⟩ := hCyr j hj
                  exact ⟨hj, fun ⟨_, hc⟩ ↦ (evalCodeOn_negCode hBj huc).mp hev hc⟩
                · refine ⟨hj, ?_⟩
                  rw [(hCnyr j hj).2]
                  obtain ⟨_, _, Bj, -, _, hBj, _⟩ := hCyr j hj
                  exact (evalCodeOn_negCode hBj huc).mpr fun hc ↦ hno ⟨hj, hc⟩
              rw [hcomp_s]
              have hA_p : ZFSet.sep (fun j ↦ evalCodeOn W₀ n (apply C_y j) u) ZFSet.omega.{u} ∈
                  powersetIn W₀ ZFSet.omega.{u} :=
                (mem_powersetIn hω₀).mpr ⟨sep_mem_of_definable (by
                  have hdef_ev := def_hasEval (V := W₀) hcr₀ hnv
                  have _ : u ∈ W₀ := TransitiveModel.trans hTc_n huc
                  have _ : C_y ∈ W₀ := hCym
                  unfold evalCodeOn
                  zfdef [hdef_ev, def_app, app_mem]) hω₀, ZFSet.sep_subset⟩
              exact ⟨fun hnot ↦ ((hU₀ t ht).ultra _ hA_p).resolve_left (fun hm ↦
                  hnot (hBeq ▸ (hBiff u hu).mpr hm)),
                fun hmem hIn ↦ by
                  have hI := (hU₀ t ht).inter _ ((hBiff u hu).mp (hBeq ▸ hIn)) _ hmem
                  obtain ⟨j, _, _, hj⟩ := (hU₀ t ht).unbounded _ hI ∅ ZFSet.omega_zero
                  exact (ZFSet.mem_sdiff.mp (ZFSet.mem_inter.mp hj).2).2
                    (ZFSet.mem_inter.mp hj).1⟩
          refine ZFSet.mem_sep.mpr ⟨(mem_powersetIn hωW).mpr
            ⟨sdiff_mem hωW ((mem_powersetIn hωW).mp hAm).1, fun _ h ↦ (ZFSet.mem_sdiff.mp h).1⟩,
            ZFSet.pair C_ny (negCode Cpy), hpr_n, fun j hj ↦ ?_,
            by rw [unpack_pair]; exact hCpy_not⟩
          rw [unpack_pair, (hCnyr j hj).2, ZFSet.mem_sdiff, and_iff_right hj, hA_rep j hj]
          obtain ⟨_, _, Bj, -, _, hBj, _⟩ := hCyr j hj
          obtain ⟨BjW, -, hBjW⟩ := hasEval_cantor_lift hW₀W
            (TransitiveModel.trans hpcb_n (apply_mem_codomain hCyf hj)) hBj
          exact (evalCodeOn_negCode hBjW hz_W).symm
        obtain ⟨j, _, _, hj⟩ := hU_lift.unbounded _ (hU_lift.inter _ hin _ hcomp_mem)
          ∅ ZFSet.omega_zero
        exact (ZFSet.mem_sdiff.mp (ZFSet.mem_inter.mp hj).2).2 (ZFSet.mem_inter.mp hj).1
      exact hne_ev
    · intro hCp
      exact ZFSet.mem_sep.mpr ⟨hAm, ZFSet.pair C_y Cpy, hpr_mem,
        fun j hj ↦ by rw [unpack_pair]; exact hA_rep j hj, by rw [unpack_pair]; exact hCp⟩
  -- Step 5: Substitute `z_n` into `C_phi` via `DetCodeSub.exists_substFirstCode` in `W`.
  obtain ⟨C_phiW, -, hCphi_W⟩ := hasEval_cantor_lift hW₀W hCphim hCphi_ev
  obtain ⟨C_out, hCout_m, -, A_out, -, hCout_ev, hCout_iff⟩ :=
    exists_substFirstCode hk_pos (hW₀W hCphim) hz_W hCphi_W
  have hB_out : ZFSet.sep (fun y ↦ Large ((familySystem hULm hULf).fan t)
      (fun j ↦ E j y)) (tuples W X (zfNat k)) = A_out ∩ tuples W X (zfNat k) := by
    ext y; simp only [ZFSet.mem_sep, ZFSet.mem_inter]
    rw [and_comm (a := y ∈ A_out)]
    refine and_congr_right fun hy ↦ ?_
    rw [hpair_eq y hy, ← hCout_iff W Set.Subset.rfl y (tuples_sub_cantor hXW hXsubW _ hkw hy),
      evalCodeOn_iff_of_hasEval hCout_ev]
  change ZFSet.sep _ (tuples W X (zfNat k)) ∈ borel W X (zfNat k)
  rw [hB_out]
  exact HasEval.borel hXW (hW₀W hkv) (hasEval_trace hXW hXsubW hCout_ev)

end TopologyByExample.Forcing.CaptureTheta
