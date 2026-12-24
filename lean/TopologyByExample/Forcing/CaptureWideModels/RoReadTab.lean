/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureTheta.FanReadAll
public import TopologyByExample.Forcing.CaptureTheta.ReadTable

/-!
# Converting between raw and regular-open reading tables

Two tiny, reusable bridges for assembling `ReadTableTower.read_tab` at
`cf(δ) = ω` limit cuts:

1. `rawReadTab_of_roReadTab`: restricts a reading table on `(roPoset Q).P`
   to `Q.P` via `q ↦ roCone Q q`.
2. `roReadTab_of_rawReadTab`: upgrades a reading table on a ccc poset `Q.P`
   to `(roPoset Q).P` using `exists_ro_antichain_table`, `unionCode`, and
   `ro_generic_mem_iff_antichain`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CaptureVertices CaptureTraces CaptureTheta CaptureBorelStep

variable {M : CTM.{u}} {W₀ : Set ZFSet.{u}} [TransitiveModel W₀]

/-- Restrict a reading table on `(roPoset Q).P` to `Q.P` via `q ↦ roCone Q q`. -/
theorem rawReadTab_of_roReadTab {Q : ForcingPoset M.carrier} {n : ℕ}
    (hMW₀ : M.carrier ⊆ W₀) {f_ro : ZFSet.{u}}
    (hfm : f_ro ∈ W₀)
    (hff : ZFSet.IsFunc (roPoset Q).P (powersetIn W₀ (codeBase (zfNat n))) f_ro)
    (hfev : ∀ A ∈ (roPoset Q).P,
      ∃ B ∈ W₀, HasEval W₀ (cantorRealsIn W₀) (zfNat n) (apply f_ro A) B) :
    ∃ f_raw ∈ W₀,
      ZFSet.IsFunc Q.P (powersetIn W₀ (codeBase (zfNat n))) f_raw ∧
      (∀ q ∈ Q.P,
        ∃ B ∈ W₀, HasEval W₀ (cantorRealsIn W₀) (zfNat n) (apply f_raw q) B) ∧
      ∀ q ∈ Q.P, apply f_raw q = apply f_ro (roCone Q q) := by
  have hcb_m : codeBase.{u} (zfNat n) ∈ W₀ :=
    codeBase_mem (TransitiveModel.trans (M := W₀) omega_mem (zfNat_mem_omega n))
  have hpcb_m : powersetIn W₀ (codeBase (zfNat n)) ∈ W₀ := powersetIn_mem hcb_m
  have hQm : Q.P ∈ W₀ := hMW₀ Q.P_mem
  have hQlm : Q.le ∈ W₀ := hMW₀ Q.le_mem
  have hRm : (roPoset Q).P ∈ W₀ := hMW₀ (roPoset Q).P_mem
  have hdef_cone : Definable2 W₀ fun q A ↦ q ∈ Q.P ∧ A = roCone Q q := by
    have hle_W : Definable2 W₀ Q.Le := by
      have h : Definable2 W₀ fun a b ↦ ZFSet.pair a b ∈ Q.le := by zfdef
      exact h
    have h : Definable2 W₀ fun q A ↦ q ∈ Q.P ∧ ∀ r ∈ W₀,
        r ∈ A ↔ r ∈ Q.P ∧ ∀ r' ∈ Q.P, Q.Le r' r → ∃ w ∈ Q.P, Q.Le w r' ∧ Q.Le w q := by
      zfdef [hle_W]
    refine h.of_iff fun ρ hρ ↦ and_congr_right fun hq ↦ ?_
    have hcm : roCone Q (ρ 0) ∈ W₀ := hMW₀ (TransitiveModel.trans (roPoset Q).P_mem
      (roCone_mem_ro hq))
    have hmem : ∀ r, r ∈ roCone Q (ρ 0) ↔
        r ∈ Q.P ∧ ∀ r' ∈ Q.P, Q.Le r' r → ∃ w ∈ Q.P, Q.Le w r' ∧ Q.Le w (ρ 0) := fun r ↦ by
      change r ∈ roClose Q {ρ 0} ↔ _
      rw [mem_roClose]
      exact and_congr_right fun _ ↦ forall₂_congr fun r' _ ↦ forall_congr' fun _ ↦
        ⟨fun ⟨a, ha, w, hw, h1, h2⟩ ↦ ⟨w, hw, h1, ZFSet.mem_singleton.mp ha ▸ h2⟩,
         fun ⟨w, hw, h1, h2⟩ ↦ ⟨ρ 0, ZFSet.mem_singleton.mpr rfl, w, hw, h1, h2⟩⟩
    constructor
    · intro hall; exact ZFSet.ext fun r ↦ by
        by_cases hr : r ∈ W₀
        · exact (hall r hr).trans (hmem r).symm
        · exact ⟨fun h1 ↦ (hr (TransitiveModel.trans (hρ 1) h1)).elim,
            fun h1 ↦ (hr (TransitiveModel.trans hcm h1)).elim⟩
    · intro he r _; rw [he]; exact hmem r
  let f_raw := ZFSet.pairSep (fun q C ↦ ∃ A ∈ (roPoset Q).P,
      (q ∈ Q.P ∧ A = roCone Q q) ∧ C = apply f_ro A) Q.P (powersetIn W₀ (codeBase (zfNat n)))
  have hdef : Definable2 W₀ fun q C ↦ ∃ A ∈ (roPoset Q).P,
      (q ∈ Q.P ∧ A = roCone Q q) ∧ C = apply f_ro A := by
    zfdef [hdef_cone, def_app, app_mem]
  have hf_m : f_raw ∈ W₀ := pairSep_mem hdef hQm hpcb_m
  have hf_f : ZFSet.IsFunc Q.P (powersetIn W₀ (codeBase (zfNat n))) f_raw :=
    ⟨Filling.pairSep_subset, fun q hq ↦
      ⟨apply f_ro (roCone Q q),
       Filling.pair_mem_pairSep.mpr ⟨hq, apply_mem_codomain hff (roCone_mem_ro hq),
         roCone Q q, roCone_mem_ro hq, ⟨hq, rfl⟩, rfl⟩,
       fun _ h ↦ by
         obtain ⟨_, _, ⟨_, rfl⟩, rfl⟩ := (Filling.pair_mem_pairSep.mp h).2.2
         rfl⟩⟩
  have hf_app : ∀ q ∈ Q.P, apply f_raw q = apply f_ro (roCone Q q) := fun q hq ↦
    apply_eq_of_mem (isFunction_of_isFunc hf_f)
      (Filling.pair_mem_pairSep.mpr ⟨hq, apply_mem_codomain hff (roCone_mem_ro hq),
        roCone Q q, roCone_mem_ro hq, ⟨hq, rfl⟩, rfl⟩)
  exact ⟨f_raw, hf_m, hf_f, fun q hq ↦ by rw [hf_app q hq]; exact hfev _ (roCone_mem_ro hq), hf_app⟩

/-- Upgrade a reading table on a ccc poset `Q.P` to a reading table on
`(roPoset Q).P` via `exists_ro_antichain_table`, `unionCode`, and
`ro_generic_mem_iff_antichain`. -/
theorem roReadTab_of_rawReadTab {Q : ForcingPoset M.carrier} {n : ℕ}
    (hccc : HasCCC M.carrier Q) (hMW₀ : M.carrier ⊆ W₀) {f_raw : ZFSet.{u}}
    (hfm : f_raw ∈ W₀)
    (hff : ZFSet.IsFunc Q.P (powersetIn W₀ (codeBase (zfNat n))) f_raw)
    (hfev : ∀ q ∈ Q.P,
      ∃ B ∈ W₀, HasEval W₀ (cantorRealsIn W₀) (zfNat n) (apply f_raw q) B) :
    ∃ f_ro ∈ W₀,
      ZFSet.IsFunc (roPoset Q).P (powersetIn W₀ (codeBase (zfNat n))) f_ro ∧
      (∀ A ∈ (roPoset Q).P,
        ∃ B ∈ W₀, HasEval W₀ (cantorRealsIn W₀) (zfNat n) (apply f_ro A) B) ∧
      ∀ G, ∀ hG : IsGeneric Q G, W₀ ⊆ (M.extend Q hG).carrier →
        ∀ z ∈ tuples (M.extend Q hG).carrier
          (cantorRealsIn (M.extend Q hG).carrier) (zfNat n),
        (∀ q ∈ Q.P, q ∈ G ↔
          evalCodeOn (M.extend Q hG).carrier n (apply f_raw q) z) →
        ∀ A ∈ (roPoset Q).P,
          A ∈ roFilter Q G ↔ evalCodeOn (M.extend Q hG).carrier n (apply f_ro A) z := by
  have hω : ZFSet.omega.{u} ∈ W₀ := omega_mem
  have hcb_m : codeBase.{u} (zfNat n) ∈ W₀ :=
    codeBase_mem (TransitiveModel.trans hω (zfNat_mem_omega n))
  have hpcb_m : powersetIn W₀ (codeBase (zfNat n)) ∈ W₀ := powersetIn_mem hcb_m
  have hRm : (roPoset Q).P ∈ W₀ := hMW₀ (roPoset Q).P_mem
  obtain ⟨H_tab, hHm, hHF, hHR⟩ := exists_ro_antichain_table hccc
  have hHmW : H_tab ∈ W₀ := hMW₀ hHm
  let seqFor (A : ZFSet.{u}) : ZFSet.{u} :=
    ZFSet.pairSep (fun k C ↦ C = apply f_raw (apply (apply H_tab A) k))
      ZFSet.omega.{u} (powersetIn W₀ (codeBase (zfNat n)))
  have hseq_props : ∀ A ∈ (roPoset Q).P,
      seqFor A ∈ W₀ ∧
      ZFSet.IsFunc ZFSet.omega.{u} (powersetIn W₀ (codeBase (zfNat n))) (seqFor A) ∧
      (∀ k ∈ ZFSet.omega.{u},
        apply (seqFor A) k = apply f_raw (apply (apply H_tab A) k)) := by
    intro A hA
    obtain ⟨_, _, _, hhF, hhA, _, _⟩ := hHR A hA
    have hAm : apply H_tab A ∈ W₀ := apply_mem hHmW (TransitiveModel.trans hRm hA)
    have hdef_s : Definable2 W₀ fun k C ↦ C = apply f_raw (apply (apply H_tab A) k) := by
      zfdef [def_app, app_mem]
    have hsm : seqFor A ∈ W₀ := pairSep_mem hdef_s hω hpcb_m
    have hsf : ZFSet.IsFunc ZFSet.omega.{u} (powersetIn W₀ (codeBase (zfNat n))) (seqFor A) :=
      ⟨Filling.pairSep_subset, fun k hk ↦
        ⟨apply f_raw (apply (apply H_tab A) k),
         Filling.pair_mem_pairSep.mpr ⟨hk,
           apply_mem_codomain hff ((mem_roCarrier.mp hA).2.1 (hhA k hk)), rfl⟩,
         fun _ h ↦ (Filling.pair_mem_pairSep.mp h).2.2⟩⟩
    exact ⟨hsm, hsf, fun k hk ↦ apply_eq_of_mem (isFunction_of_isFunc hsf)
      (Filling.pair_mem_pairSep.mpr ⟨hk,
        apply_mem_codomain hff ((mem_roCarrier.mp hA).2.1 (hhA k hk)), rfl⟩)⟩
  have hdef_uc : Definable2 W₀ fun F C ↦ C = unionCode n F := by
    have h0m : (∅ : ZFSet.{u}) ∈ W₀ := empty_mem W₀
    have h1m : zfNat.{u} 1 ∈ W₀ := TransitiveModel.trans hω (zfNat_mem_omega 1)
    have hnv : zfNat.{u} n ∈ W₀ := TransitiveModel.trans hω (zfNat_mem_omega n)
    have hlm : codeLabel (zfNat.{u} n) ∈ W₀ := by
      have h2m : zfNat.{u} 2 ∈ W₀ := TransitiveModel.trans hω (zfNat_mem_omega 2)
      have hpm := prod_mem hω (prod_mem hnv (prod_mem hω hω))
      have hd : Definable1 W₀ fun y ↦ ∃ i ∈ zfNat n, ∃ j ∈ ZFSet.omega.{u},
          ∃ b ∈ ZFSet.omega.{u},
            y = ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b)) := by zfdef
      exact union_mem (insert_mem (TransitiveModel.trans hω (zfNat_mem_omega 0))
        (singleton_mem h1m)) (sep_mem_of_definable hd hpm)
    have hcs_m : ∀ a ∈ W₀, ∀ b ∈ W₀, consSeq a b ∈ W₀ :=
      fun _ ha _ hb ↦ CaptureBorelStep.consSeq_mem (V := W₀) ha hb
    have _ := finSeqs_mem_of_mem hω
    have h : Definable2 W₀ fun F C ↦ ∀ w ∈ W₀, w ∈ C ↔ w = ZFSet.pair ∅ (zfNat 1) ∨
        (w ∈ codeBase (zfNat n) ∧ ∃ k ∈ ZFSet.omega.{u}, ∃ t ∈ finSeqs ZFSet.omega.{u},
          ∃ y ∈ codeLabel (zfNat n),
            ZFSet.pair t y ∈ apply F k ∧ w = ZFSet.pair (consSeq k t) y) := by
      zfdef [def_app, app_mem, CaptureBorelStep.def_consSeq, hcs_m]
    refine h.of_iff fun ρ hρ ↦ ⟨fun hall ↦ ZFSet.ext fun w ↦ ?_, fun he w _ ↦ ?_⟩
    · by_cases hw : w ∈ W₀
      · exact (hall w hw).trans (by unfold unionCode; rw [ZFSet.mem_insert_iff, ZFSet.mem_sep])
      · exact ⟨fun h1 ↦ (hw (TransitiveModel.trans (hρ 1) h1)).elim,
          fun h1 ↦ (hw (TransitiveModel.trans (unionCode_mem (V := W₀) n (hρ 0)) h1)).elim⟩
    · rw [he]; unfold unionCode; rw [ZFSet.mem_insert_iff, ZFSet.mem_sep]
  let f_ro := ZFSet.pairSep (fun A C ↦
    ∃ F ∈ powersetIn W₀ (ZFSet.prod ZFSet.omega.{u} (powersetIn W₀ (codeBase (zfNat n)))),
      (∀ k ∈ ZFSet.omega.{u}, ∀ D ∈ powersetIn W₀ (codeBase (zfNat n)),
        ZFSet.pair k D ∈ F ↔ D = apply f_raw (apply (apply H_tab A) k)) ∧
      C = unionCode n F) (roPoset Q).P (powersetIn W₀ (codeBase (zfNat n)))
  have hdef_ro : Definable2 W₀ fun A C ↦
      ∃ F ∈ powersetIn W₀ (ZFSet.prod ZFSet.omega.{u} (powersetIn W₀ (codeBase (zfNat n)))),
        (∀ k ∈ ZFSet.omega.{u}, ∀ D ∈ powersetIn W₀ (codeBase (zfNat n)),
          ZFSet.pair k D ∈ F ↔ D = apply f_raw (apply (apply H_tab A) k)) ∧
        C = unionCode n F := by
    have _ := powersetIn_mem (prod_mem hω hpcb_m)
    zfdef [def_app, app_mem, hdef_uc]
  have hf_m : f_ro ∈ W₀ := pairSep_mem hdef_ro hRm hpcb_m
  have hf_spec : ∀ A ∈ (roPoset Q).P,
      unionCode n (seqFor A) ∈ powersetIn W₀ (codeBase (zfNat n)) ∧
      (∀ F, F ⊆ ZFSet.prod ZFSet.omega.{u} (powersetIn W₀ (codeBase (zfNat n))) →
        (∀ k ∈ ZFSet.omega.{u}, ∀ D ∈ powersetIn W₀ (codeBase (zfNat n)),
          ZFSet.pair k D ∈ F ↔ D = apply f_raw (apply (apply H_tab A) k)) →
        F = seqFor A) := by
    intro A hA
    obtain ⟨hsm, hsf, _⟩ := hseq_props A hA
    refine ⟨(mem_powersetIn hcb_m).mpr ⟨unionCode_mem n hsm, unionCode_sub_base n _⟩,
      fun F hFsub hFiff ↦ ZFSet.ext fun z ↦ ?_⟩
    constructor
    · intro hz
      obtain ⟨k, hk, D, hDp, rfl⟩ := ZFSet.mem_prod.mp (hFsub hz)
      exact Filling.pair_mem_pairSep.mpr ⟨hk, hDp, (hFiff k hk D hDp).mp hz⟩
    · intro hz
      obtain ⟨k, hk, D, hDp, rfl, hD⟩ := ZFSet.mem_pairSep.mp hz
      exact (hFiff k hk D hDp).mpr hD
  have hf_f : ZFSet.IsFunc (roPoset Q).P (powersetIn W₀ (codeBase (zfNat n))) f_ro := by
    refine ⟨Filling.pairSep_subset, fun A hA ↦ ?_⟩
    obtain ⟨hsm, hsf, hsapp⟩ := hseq_props A hA
    obtain ⟨huc_p, huniq⟩ := hf_spec A hA
    have hwit : ZFSet.pair A (unionCode n (seqFor A)) ∈ f_ro :=
      Filling.pair_mem_pairSep.mpr ⟨hA, huc_p, seqFor A,
        (mem_powersetIn (prod_mem hω hpcb_m)).mpr ⟨hsm, hsf.1⟩,
        fun k hk D hDp ↦ ⟨fun h ↦ (Filling.pair_mem_pairSep.mp h).2.2,
          fun h ↦ Filling.pair_mem_pairSep.mpr ⟨hk, hDp, h⟩⟩, rfl⟩
    refine ⟨unionCode n (seqFor A), hwit, fun C hC ↦ ?_⟩
    obtain ⟨F, hFp, hFiff, hCeq⟩ := (Filling.pair_mem_pairSep.mp hC).2.2
    rw [hCeq, huniq F ((mem_powersetIn (prod_mem hω hpcb_m)).mp hFp).2 hFiff]
  have hf_app : ∀ A ∈ (roPoset Q).P, apply f_ro A = unionCode n (seqFor A) := fun A hA ↦ by
    obtain ⟨hsm, hsf, _⟩ := hseq_props A hA
    obtain ⟨huc_p, _⟩ := hf_spec A hA
    exact apply_eq_of_mem (isFunction_of_isFunc hf_f)
      (Filling.pair_mem_pairSep.mpr ⟨hA, huc_p, seqFor A,
        (mem_powersetIn (prod_mem hω hpcb_m)).mpr ⟨hsm, hsf.1⟩,
        fun k hk D hDp ↦ ⟨fun h ↦ (Filling.pair_mem_pairSep.mp h).2.2,
          fun h ↦ Filling.pair_mem_pairSep.mpr ⟨hk, hDp, h⟩⟩, rfl⟩)
  refine ⟨f_ro, hf_m, hf_f, fun A hA ↦ ?_, fun G hG hW₀W z hz hread A hA ↦ ?_⟩
  · obtain ⟨hsm, hsf, hsapp⟩ := hseq_props A hA
    obtain ⟨_, _, _, _, hhA, _, _⟩ := hHR A hA
    rw [hf_app A hA]
    exact (exists_eval_unionCode_of_sub hsm
      (fun k hk ↦ ((mem_powersetIn hcb_m).mp (apply_mem_codomain hsf hk)).2)
      (fun k hk ↦ by rw [hsapp k hk]; exact hfev _ ((mem_roCarrier.mp hA).2.1 (hhA k hk)))).2.2.1
  · obtain ⟨hsm, hsf, hsapp⟩ := hseq_props A hA
    obtain ⟨D, hDA, hDm, hhF, hhA, hhS, hhmax⟩ := hHR A hA
    have hu := (exists_eval_unionCode_of_sub hsm
      (fun k hk ↦ ((mem_powersetIn hcb_m).mp (apply_mem_codomain hsf hk)).2)
      (fun k hk ↦ by rw [hsapp k hk]; exact hfev _ ((mem_roCarrier.mp hA).2.1 (hhA k hk)))).2.2.2
    rw [hf_app A hA, hu _ hW₀W z hz, ro_generic_mem_iff_antichain Q hG hA hDm hDA
      (fun q hq ↦ by obtain ⟨k, hk, hc⟩ := hhmax q hq; exact ⟨_, apply_mem_codomain hhF hk, hc⟩)]
    constructor
    · rintro ⟨d, hdD, hdG⟩
      obtain ⟨k, hk, hkd⟩ := hhS d hdD
      refine ⟨k, hk, ?_⟩
      rw [hsapp k hk, hkd]
      exact (hread d ((mem_roCarrier.mp hA).2.1 (hDA hdD))).mp hdG
    · rintro ⟨k, hk, hev⟩
      rw [hsapp k hk] at hev
      exact ⟨apply (apply H_tab A) k, apply_mem_codomain hhF hk,
        (hread _ ((mem_roCarrier.mp hA).2.1 (hhA k hk))).mpr hev⟩

end TopologyByExample.Forcing.CaptureWideModels
