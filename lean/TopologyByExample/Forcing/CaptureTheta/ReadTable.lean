/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureTheta.ReadTableTower

/-!
# `ReadTableTower`: structure and successor constructors (`zero'`, `tree_step`, `shift_borel`)

We define `ReadTableTower M X`, enriching `ReadTupleTower M X` with the uniform
internal condition-reading table `read_tab` required by
`ReadTupleTower.fan_step` and `FanReadAll.exists_fan_read_table`, and lift it
across:
1. `ReadTableTower.zero'`: base constructor using `rectCode` and
   `def_eq_rectCode`.
2. `ReadTableTower.tree_step`: Case 1 Souslin tree step (`S`).
3. `ReadTableTower.shift_borel`: Case 2 `C_l ↾ B` shift using the explicit,
   first-order definable `substFirstCode` from `ReadTableTower.lean`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureTheta

open TransitiveModel CaptureVertices CaptureTraces CaptureStart CaptureWide
open CaptureBorelStep CaptureIteration CaptureGuides CaptureBranch

variable {M : CTM.{u}} {X : ZFSet.{u}}

/-! ### 1. Definability of `rectCode` -/

private theorem cbMem_rtab (V : Set ZFSet.{u}) [TransitiveModel V] (m : ℕ) :
    codeBase.{u} (zfNat m) ∈ V :=
  codeBase_mem (TransitiveModel.trans (M := V) omega_mem (zfNat_mem_omega m))

private theorem codeLabel_mem_rtab (V : Set ZFSet.{u}) [TransitiveModel V] (m : ℕ) :
    codeLabel.{u} (zfNat m) ∈ V := by
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  have h0m : zfNat.{u} 0 ∈ V := TransitiveModel.trans hω (zfNat_mem_omega 0)
  have h1m : zfNat.{u} 1 ∈ V := TransitiveModel.trans hω (zfNat_mem_omega 1)
  have h2m : zfNat.{u} 2 ∈ V := TransitiveModel.trans hω (zfNat_mem_omega 2)
  have hlm : zfNat.{u} m ∈ V := TransitiveModel.trans hω (zfNat_mem_omega m)
  have hpm := prod_mem hω (prod_mem hlm (prod_mem hω hω))
  have hdef : Definable1 V fun y ↦ ∃ i ∈ zfNat m, ∃ j ∈ ZFSet.omega.{u},
      ∃ k ∈ ZFSet.omega.{u}, y = ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j k)) := by
    zfdef
  exact union_mem (insert_mem h0m (singleton_mem h1m)) (sep_mem_of_definable hdef hpm)

private theorem mem_shiftRel_rtab {k R w : ZFSet.{u}} (hk : k ∈ ZFSet.omega.{u})
    (hdom : ∀ s y, ZFSet.pair s y ∈ R → s ∈ finSeqs ZFSet.omega.{u}) :
    w ∈ shiftRel k R ↔ ∃ s y, ZFSet.pair s y ∈ R ∧ w = ZFSet.pair (consSeq k s) y := by
  constructor
  · intro hw
    obtain ⟨_, _, _, _, rfl, s, hs, rfl, hsy⟩ := ZFSet.mem_pairSep.mp hw
    exact ⟨s, _, hsy, rfl⟩
  · rintro ⟨s, y, hsy, rfl⟩
    have hs := hdom s y hsy
    exact (mem_shiftTable hk).mpr
      ⟨consSeq_mem_finSeqs hs hk, mem_ran.mpr ⟨s, hsy⟩, s, hs, rfl, hsy⟩

private theorem mem_negCode_sub_rtab {n : ℕ} {D : ZFSet.{u}} (hD : D ⊆ codeBase (zfNat n)) :
    negCode D ⊆ codeBase (zfNat n) := by
  intro w hw
  rcases ZFSet.mem_insert_iff.mp hw with rfl | hsh
  · exact ZFSet.pair_mem_prod.mpr
      ⟨mem_finSeqs.mpr ⟨zfNat 0, zfNat_mem_omega 0,
        ⟨fun _ h ↦ (ZFSet.notMem_empty _ h).elim,
         fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩⟩,
       ZFSet.mem_union.mpr (.inl (ZFSet.mem_insert _ _))⟩
  · obtain ⟨s, y, hsy, rfl⟩ := (mem_shiftRel_rtab (zfNat_mem_omega 0)
      (fun _ _ hp ↦ (ZFSet.pair_mem_prod.mp (hD hp)).1)).mp hsh
    obtain ⟨hs, hy⟩ := ZFSet.pair_mem_prod.mp (hD hsy)
    exact ZFSet.pair_mem_prod.mpr ⟨consSeq_mem_finSeqs hs (zfNat_mem_omega 0), hy⟩

private theorem def_eq_negCode_rtab (V : Set ZFSet.{u}) [TransitiveModel V] (n : ℕ) :
    Definable2 V fun D C ↦ D ⊆ codeBase (zfNat n) ∧ C = negCode D := by
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  have h0m : (∅ : ZFSet.{u}) ∈ V := empty_mem V
  have h0n : zfNat.{u} 0 ∈ V := TransitiveModel.trans hω (zfNat_mem_omega 0)
  have hfm : finSeqs ZFSet.omega.{u} ∈ V := finSeqs_mem_of_mem hω
  have hlm : codeLabel.{u} (zfNat n) ∈ V := codeLabel_mem_rtab V n
  have hcbm : codeBase.{u} (zfNat n) ∈ V := cbMem_rtab V n
  have hcs : ∀ a ∈ V, ∀ b ∈ V, consSeq a b ∈ V :=
    fun _ ha _ hb ↦ CaptureBorelStep.consSeq_mem ha hb
  have h : Definable2 V fun D C ↦ D ⊆ codeBase (zfNat n) ∧ ∀ w ∈ V,
      w ∈ C ↔ w = ZFSet.pair ∅ (zfNat 0) ∨
        ∃ s ∈ finSeqs ZFSet.omega.{u}, ∃ y ∈ codeLabel (zfNat n),
          ZFSet.pair s y ∈ D ∧ w = ZFSet.pair (consSeq (zfNat 0) s) y := by
    zfdef [CaptureBorelStep.def_consSeq, hcs]
  refine h.of_iff fun ρ hρ ↦ and_congr_right fun hsub ↦ ?_
  have hmem_neg : ∀ w, w ∈ negCode (ρ 0) ↔ w = ZFSet.pair ∅ (zfNat 0) ∨
      ∃ s ∈ finSeqs ZFSet.omega.{u}, ∃ y ∈ codeLabel (zfNat n),
        ZFSet.pair s y ∈ ρ 0 ∧ w = ZFSet.pair (consSeq (zfNat 0) s) y := fun w ↦ by
    change w ∈ insert (ZFSet.pair ∅ (zfNat 0)) (shiftRel (zfNat 0) (ρ 0)) ↔ _
    rw [ZFSet.mem_insert_iff, mem_shiftRel_rtab (zfNat_mem_omega 0)
      (fun _ _ hp ↦ (ZFSet.pair_mem_prod.mp (hsub hp)).1)]
    exact or_congr_right
      ⟨fun ⟨s, y, hsy, hw⟩ ↦ by
          obtain ⟨hs, hy⟩ := ZFSet.pair_mem_prod.mp (hsub hsy)
          exact ⟨s, hs, y, hy, hsy, hw⟩,
       fun ⟨s, _, y, _, hsy, hw⟩ ↦ ⟨s, y, hsy, hw⟩⟩
  have hnm : negCode (ρ 0) ∈ V := negCode_mem (hρ 0)
  constructor
  · intro hall; exact ZFSet.ext fun w ↦ by
      by_cases hw : w ∈ V
      · exact (hall w hw).trans (hmem_neg w).symm
      · exact ⟨fun h1 ↦ (hw (TransitiveModel.trans (hρ 1) h1)).elim,
          fun h1 ↦ (hw (TransitiveModel.trans hnm h1)).elim⟩
  · intro he w _; rw [he]; exact hmem_neg w

private theorem def_eq_interCode_rtab (V : Set ZFSet.{u}) [TransitiveModel V] (n : ℕ) :
    Definable2 V fun F C ↦
      (∀ k ∈ ZFSet.omega.{u}, apply F k ⊆ codeBase (zfNat n)) ∧
      C = interCode V n F := by
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  have h0m : (∅ : ZFSet.{u}) ∈ V := empty_mem V
  have h0n : zfNat.{u} 0 ∈ V := TransitiveModel.trans hω (zfNat_mem_omega 0)
  have h1n : zfNat.{u} 1 ∈ V := TransitiveModel.trans hω (zfNat_mem_omega 1)
  have hfm : finSeqs ZFSet.omega.{u} ∈ V := finSeqs_mem_of_mem hω
  have hlm : codeLabel.{u} (zfNat n) ∈ V := codeLabel_mem_rtab V n
  have hcbm : codeBase.{u} (zfNat n) ∈ V := cbMem_rtab V n
  have hpcbm : powersetIn V (codeBase (zfNat n)) ∈ V := powersetIn_mem hcbm
  have hneg := def_eq_negCode_rtab V n
  have hcs : ∀ a ∈ V, ∀ b ∈ V, consSeq a b ∈ V :=
    fun _ ha _ hb ↦ CaptureBorelStep.consSeq_mem ha hb
  have h : Definable2 V fun F C ↦
      (∀ k ∈ ZFSet.omega.{u}, apply F k ⊆ codeBase (zfNat n)) ∧
      ∃ U ∈ powersetIn V (codeBase (zfNat n)),
        (∀ w ∈ V, w ∈ U ↔ w = ZFSet.pair ∅ (zfNat 1) ∨
          (w ∈ codeBase (zfNat n) ∧
            ∃ k ∈ ZFSet.omega.{u}, ∃ t ∈ finSeqs ZFSet.omega.{u},
            ∃ y ∈ codeLabel (zfNat n),
              ∃ D ∈ V, (apply F k ⊆ codeBase (zfNat n) ∧ D = negCode (apply F k)) ∧
              ZFSet.pair t y ∈ D ∧ w = ZFSet.pair (consSeq k t) y)) ∧
        (U ⊆ codeBase (zfNat n) ∧ C = negCode U) := by
    zfdef [def_app, app_mem, CaptureBorelStep.def_consSeq, hcs, hneg]
  refine h.of_iff fun ρ hρ ↦ and_congr_right fun hsub ↦ ?_
  let G := ZFSet.pairSep (fun k D ↦ k ∈ ZFSet.omega.{u} ∧ D = negCode (apply (ρ 0) k))
    ZFSet.omega.{u} (powersetIn V (codeBase (zfNat n)))
  have hdef_G : Definable2 V fun k D ↦
      k ∈ ZFSet.omega.{u} ∧ D = negCode (apply (ρ 0) k) := by
    have _ : ρ 0 ∈ V := hρ 0
    have h1 : Definable2 V fun k D ↦ k ∈ ZFSet.omega.{u} ∧
        ∃ a ∈ V, a = apply (ρ 0) k ∧ (a ⊆ codeBase (zfNat n) ∧ D = negCode a) := by
      zfdef [def_app, app_mem, hneg]
    exact h1.of_iff fun σ hσ ↦ and_congr_right fun hk ↦
      ⟨fun ⟨_, _, he, _, hD⟩ ↦ he ▸ hD,
       fun hD ↦ ⟨apply (ρ 0) (σ 0), apply_mem (hρ 0) (hσ 0), rfl, hsub (σ 0) hk, hD⟩⟩
  have hGW : G ∈ V := pairSep_mem hdef_G hω hpcbm
  have hGF : IsFunction G := ⟨fun z hz ↦ by
      obtain ⟨_, _, _, _, rfl, _⟩ := ZFSet.mem_pairSep.mp hz; exact ⟨_, _, rfl⟩,
    fun _ _ _ h1 h2 ↦ (Filling.pair_mem_pairSep.mp h1).2.2.2.trans
      (Filling.pair_mem_pairSep.mp h2).2.2.2.symm⟩
  have hG_app : ∀ k ∈ ZFSet.omega.{u}, apply G k = negCode (apply (ρ 0) k) := fun k hk ↦
    apply_eq_of_mem hGF (Filling.pair_mem_pairSep.mpr
      ⟨hk, (mem_powersetIn hcbm).mpr
        ⟨negCode_mem (apply_mem (hρ 0) (TransitiveModel.trans hω hk)),
         mem_negCode_sub_rtab (hsub k hk)⟩, hk, rfl⟩)
  have hU_mem : unionCode n G ∈ powersetIn V (codeBase (zfNat n)) :=
    (mem_powersetIn hcbm).mpr ⟨unionCode_mem n hGW, unionCode_sub_base n G⟩
  have hU_iff : ∀ w, w ∈ unionCode n G ↔ w = ZFSet.pair ∅ (zfNat 1) ∨
      (w ∈ codeBase (zfNat n) ∧
        ∃ k ∈ ZFSet.omega.{u}, ∃ t ∈ finSeqs ZFSet.omega.{u},
        ∃ y ∈ codeLabel (zfNat n),
          ∃ D ∈ V, (apply (ρ 0) k ⊆ codeBase (zfNat n) ∧ D = negCode (apply (ρ 0) k)) ∧
          ZFSet.pair t y ∈ D ∧ w = ZFSet.pair (consSeq k t) y) := fun w ↦ by
    rw [unionCode, ZFSet.mem_insert_iff, ZFSet.mem_sep]
    refine or_congr_right (and_congr_right fun _ ↦
      exists_congr fun k ↦ and_congr_right fun hk ↦ ?_)
    rw [hG_app k hk]
    exact exists_congr fun t ↦ and_congr_right fun _ ↦
      exists_congr fun y ↦ and_congr_right fun _ ↦
        ⟨fun ⟨hp, he⟩ ↦ ⟨negCode (apply (ρ 0) k),
            negCode_mem (apply_mem (hρ 0) (TransitiveModel.trans hω hk)),
            ⟨hsub k hk, rfl⟩, hp, he⟩,
         fun ⟨_, _, ⟨_, rfl⟩, hp, he⟩ ↦ ⟨hp, he⟩⟩
  constructor
  · rintro ⟨U, hUp, hall, -, hC⟩
    have hUeq : U = unionCode n G := ZFSet.ext fun w ↦ by
      by_cases hw : w ∈ V
      · exact (hall w hw).trans (hU_iff w).symm
      · exact ⟨fun h1 ↦ (hw (TransitiveModel.trans ((mem_powersetIn hcbm).mp hUp).1 h1)).elim,
          fun h1 ↦ (hw (TransitiveModel.trans ((mem_powersetIn hcbm).mp hU_mem).1 h1)).elim⟩
    rw [hC, hUeq]; rfl
  · intro hC
    exact ⟨unionCode n G, hU_mem, fun w _ ↦ hU_iff w, unionCode_sub_base n G, hC⟩

private theorem def_eq_prefixCode_rtab (V : Set ZFSet.{u}) [TransitiveModel V]
    {n i : ℕ} (hn : 0 < n) (hi : i < n) :
    Definable2 V fun s C ↦ s ∈ rndBinSeqs.{u} ∧ C = prefixCode V n i s := by
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  have h0m : (∅ : ZFSet.{u}) ∈ V := empty_mem V
  have h2m : zfNat.{u} 2 ∈ V := TransitiveModel.trans hω (zfNat_mem_omega 2)
  have him : zfNat.{u} i ∈ V := TransitiveModel.trans hω (zfNat_mem_omega i)
  have hcbm : codeBase.{u} (zfNat n) ∈ V := cbMem_rtab V n
  have hpcbm : powersetIn V (codeBase (zfNat n)) ∈ V := powersetIn_mem hcbm
  have htop_m : topCode V n ∈ V := topCode_mem n
  have htop_s : topCode V n ⊆ codeBase (zfNat n) := (hasEval_topCode cantorRealsIn_mem hn).1
  have hic := def_eq_interCode_rtab V n
  have hdef : Definable2 V fun s C ↦ s ∈ rndBinSeqs.{u} ∧
      ∃ F ∈ powersetIn V (ZFSet.prod ZFSet.omega.{u} (powersetIn V (codeBase (zfNat n)))),
        (∀ z ∈ F, ∃ k ∈ ZFSet.omega.{u}, ∃ D ∈ powersetIn V (codeBase (zfNat n)),
          z = ZFSet.pair k D ∧
          ((k ∈ dom s ∧ ∃ b ∈ zfNat 2, apply s k = b ∧
              D = {ZFSet.pair ∅ (ZFSet.pair (zfNat 2) (ZFSet.pair (zfNat i) (ZFSet.pair k b)))}) ∨
           (k ∉ dom s ∧ D = topCode V n))) ∧
        (∀ k ∈ ZFSet.omega.{u}, ∃ D ∈ powersetIn V (codeBase (zfNat n)),
          ZFSet.pair k D ∈ F) ∧
        ((∀ k ∈ ZFSet.omega.{u}, apply F k ⊆ codeBase (zfNat n)) ∧ C = interCode V n F) := by
    have _ := powersetIn_mem (prod_mem hω hpcbm)
    have _ : rndBinSeqs.{u} ∈ V := rndBinSeqs_mem
    have hdm : ∀ x ∈ V, dom x ∈ V := fun _ hx ↦ dom_mem hx
    have hdef_dm : Definable2 V fun k s ↦ k ∈ dom s := by
      have h : Definable2 V fun k s ↦ ∃ y ∈ V, ZFSet.pair k y ∈ s := by zfdef
      exact h.of_iff fun ρ hρ ↦ by
        dsimp only
        rw [mem_dom]
        exact ⟨fun ⟨y, _, hy⟩ ↦ ⟨y, hy⟩, fun ⟨y, hy⟩ ↦ ⟨y, by
          have hp := TransitiveModel.trans (hρ 1) hy
          exact TransitiveModel.trans (TransitiveModel.trans hp (by
            unfold ZFSet.pair; exact ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)))
            (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)), hy⟩⟩
    have hsng : ∀ x ∈ V, ({x} : ZFSet.{u}) ∈ V := fun _ hx ↦ singleton_mem hx
    have hdef_sng : Definable3 V fun D k b ↦
        D = {ZFSet.pair ∅ (ZFSet.pair (zfNat 2) (ZFSet.pair (zfNat i) (ZFSet.pair k b)))} := by
      have h : Definable3 V fun D k b ↦ ∀ w ∈ V,
          w ∈ D ↔ w = ZFSet.pair ∅ (ZFSet.pair (zfNat 2)
            (ZFSet.pair (zfNat i) (ZFSet.pair k b))) := by zfdef
      exact h.of_iff fun ρ hρ ↦ by
        have hsm : ({ZFSet.pair ∅ (ZFSet.pair (zfNat 2)
            (ZFSet.pair (zfNat i) (ZFSet.pair (ρ 1) (ρ 2))))} : ZFSet.{u}) ∈ V :=
          singleton_mem (pair_mem h0m (pair_mem h2m (pair_mem him (pair_mem (hρ 1) (hρ 2)))))
        exact ⟨fun hall ↦ ZFSet.ext fun w ↦ by
            by_cases hw : w ∈ V
            · exact (hall w hw).trans ZFSet.mem_singleton.symm
            · exact ⟨fun h1 ↦ (hw (TransitiveModel.trans (hρ 0) h1)).elim,
                fun h1 ↦ (hw (TransitiveModel.trans hsm h1)).elim⟩,
          fun he w _ ↦ by rw [he, ZFSet.mem_singleton]⟩
    zfdef [hic, hdef_dm, def_app, app_mem, hdef_sng]
  exact hdef.of_iff fun ρ hρ ↦ and_congr_right fun hs ↦ by
    obtain ⟨r, hr, hsf⟩ := mem_finSeqs.mp hs
    have hdom : dom (ρ 0) = r := dom_eq_of_isFunc hsf
    let F₀ := ZFSet.pairSep
      (fun k D ↦
        (k ∈ dom (ρ 0) ∧ ∃ b ∈ zfNat 2, apply (ρ 0) k = b ∧
          D = {ZFSet.pair ∅ (ZFSet.pair (zfNat 2) (ZFSet.pair (zfNat i) (ZFSet.pair k b)))}) ∨
        (k ∉ dom (ρ 0) ∧ D = topCode V n))
      ZFSet.omega.{u} (powersetIn V (codeBase (zfNat n)))
    have hF₀_def : Definable2 V fun k D ↦
        (k ∈ dom (ρ 0) ∧ ∃ b ∈ zfNat 2, apply (ρ 0) k = b ∧
          D = {ZFSet.pair ∅ (ZFSet.pair (zfNat 2) (ZFSet.pair (zfNat i) (ZFSet.pair k b)))}) ∨
        (k ∉ dom (ρ 0) ∧ D = topCode V n) := by
      have _ := dom_mem (hρ 0); have _ := hρ 0
      have hsng : Definable3 V fun D k b ↦
          D = {ZFSet.pair ∅ (ZFSet.pair (zfNat 2) (ZFSet.pair (zfNat i) (ZFSet.pair k b)))} := by
        have h : Definable3 V fun D k b ↦ ∀ w ∈ V,
            w ∈ D ↔ w = ZFSet.pair ∅ (ZFSet.pair (zfNat 2)
              (ZFSet.pair (zfNat i) (ZFSet.pair k b))) := by zfdef
        exact h.of_iff fun σ hσ ↦ by
          have hsm : ({ZFSet.pair ∅ (ZFSet.pair (zfNat 2)
              (ZFSet.pair (zfNat i) (ZFSet.pair (σ 1) (σ 2))))} : ZFSet.{u}) ∈ V :=
            singleton_mem (pair_mem h0m (pair_mem h2m (pair_mem him (pair_mem (hσ 1) (hσ 2)))))
          exact ⟨fun hall ↦ ZFSet.ext fun w ↦ by
              by_cases hw : w ∈ V
              · exact (hall w hw).trans ZFSet.mem_singleton.symm
              · exact ⟨fun h1 ↦ (hw (TransitiveModel.trans (hσ 0) h1)).elim,
                  fun h1 ↦ (hw (TransitiveModel.trans hsm h1)).elim⟩,
            fun he w _ ↦ by rw [he, ZFSet.mem_singleton]⟩
      zfdef [def_app, app_mem, hsng]
    have hF₀m : F₀ ∈ V := pairSep_mem hF₀_def hω hpcbm
    have hcyl_in : ∀ k ∈ dom (ρ 0),
        ({ZFSet.pair ∅ (ZFSet.pair (zfNat 2)
          (ZFSet.pair (zfNat i) (ZFSet.pair k (apply (ρ 0) k))))} : ZFSet.{u}) ∈
          powersetIn V (codeBase (zfNat n)) := fun k hk ↦ by
      have hkm : k ∈ V := TransitiveModel.trans hω
        (isOrdinal_omega.isTransitive r hr (hdom ▸ hk))
      have hbm : apply (ρ 0) k ∈ zfNat 2 := apply_mem_codomain hsf (hdom ▸ hk)
      have hkw : k ∈ ZFSet.omega.{u} := isOrdinal_omega.isTransitive r hr (hdom ▸ hk)
      have hbw : apply (ρ 0) k ∈ ZFSet.omega.{u} :=
        isOrdinal_omega.isTransitive _ (zfNat_mem_omega 2) hbm
      refine (mem_powersetIn hcbm).mpr ⟨singleton_mem (pair_mem h0m (pair_mem h2m
        (pair_mem him (pair_mem hkm (TransitiveModel.trans hω hbw))))), fun w hw ↦ ?_⟩
      rw [ZFSet.mem_singleton.mp hw]
      exact ZFSet.pair_mem_prod.mpr
        ⟨mem_finSeqs.mpr ⟨zfNat 0, zfNat_mem_omega 0, ZFSet.empty_subset _,
            fun _ h ↦ by simp [zfNat] at h⟩,
         ZFSet.mem_union.mpr (.inr (ZFSet.mem_sep.mpr
           ⟨ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega 2,
              ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_iff.mpr hi,
                ZFSet.pair_mem_prod.mpr ⟨hkw, hbw⟩⟩⟩,
            _, zfNat_mem_iff.mpr hi, _, hkw, _, hbw, rfl⟩))⟩
    have hF₀_ex : ∀ k ∈ ZFSet.omega.{u},
        ∃ D ∈ powersetIn V (codeBase (zfNat n)), ZFSet.pair k D ∈ F₀ := fun k hk ↦ by
      by_cases hkd : k ∈ dom (ρ 0)
      · exact ⟨_, hcyl_in k hkd, Filling.pair_mem_pairSep.mpr ⟨hk, hcyl_in k hkd,
          .inl ⟨hkd, apply (ρ 0) k, apply_mem_codomain hsf (hdom ▸ hkd), rfl, rfl⟩⟩⟩
      · exact ⟨topCode V n, (mem_powersetIn hcbm).mpr ⟨htop_m, htop_s⟩,
          Filling.pair_mem_pairSep.mpr ⟨hk, (mem_powersetIn hcbm).mpr ⟨htop_m, htop_s⟩,
            .inr ⟨hkd, rfl⟩⟩⟩
    have hF₀_sub : ∀ k ∈ ZFSet.omega.{u}, apply F₀ k ⊆ codeBase (zfNat n) := fun k hk ↦ by
      obtain ⟨D, hDp, hpair⟩ := hF₀_ex k hk
      have hfn : IsFunction F₀ := ⟨fun z hz ↦ by
          obtain ⟨_, _, _, _, rfl, _⟩ := ZFSet.mem_pairSep.mp hz; exact ⟨_, _, rfl⟩,
        fun _ _ _ h1 h2 ↦ by
          rcases (Filling.pair_mem_pairSep.mp h1).2.2 with ⟨hd, b1, _, e1, r1⟩ | ⟨hn1, r1⟩ <;>
          rcases (Filling.pair_mem_pairSep.mp h2).2.2 with ⟨hd2, b2, _, e2, r2⟩ | ⟨hn2, r2⟩
          · rw [r1, r2, ← e1, e2]
          · exact (hn2 hd).elim
          · exact (hn1 hd2).elim
          · exact r1.trans r2.symm⟩
      rw [apply_eq_of_mem hfn hpair]
      exact ((mem_powersetIn hcbm).mp hDp).2
    constructor
    · rintro ⟨F, _, hF1, hF2, -, hC⟩
      have hFeq : F = F₀ := ZFSet.ext fun z ↦ by
        constructor
        · intro hz
          obtain ⟨k, hk, D, hDp, rfl, hcond⟩ := hF1 z hz
          exact Filling.pair_mem_pairSep.mpr ⟨hk, hDp, hcond⟩
        · intro hz
          obtain ⟨k, hk, D, hDp, rfl, hcond⟩ := ZFSet.mem_pairSep.mp hz
          obtain ⟨D', _, hpair⟩ := hF2 k hk
          obtain ⟨_, _, D'', _, he, hcond'⟩ := hF1 _ hpair
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
          have hDeq : D = D' := by
            rcases hcond with ⟨hd, b1, _, e1, r1⟩ | ⟨hn1, r1⟩ <;>
            rcases hcond' with ⟨hd2, b2, _, e2, r2⟩ | ⟨hn2, r2⟩
            · rw [r1, r2, ← e1, e2]
            · exact (hn2 hd).elim
            · exact (hn1 hd2).elim
            · exact r1.trans r2.symm
          exact hDeq ▸ hpair
      rw [hC, hFeq]; rfl
    · intro hC
      exact ⟨F₀, (mem_powersetIn (prod_mem hω hpcbm)).mpr ⟨hF₀m, Filling.pairSep_subset⟩,
        fun z hz ↦ by
          obtain ⟨k, hk, D, hDp, rfl, hcond⟩ := ZFSet.mem_pairSep.mp hz
          exact ⟨k, hk, D, hDp, rfl, hcond⟩,
        hF₀_ex, hF₀_sub, hC⟩

private theorem def_eq_coordBodyCode_rtab (V : Set ZFSet.{u}) [TransitiveModel V]
    {e : ZFSet.{u}} {n i : ℕ} (hn : 0 < n) (hi : i < n)
    (heV : e ∈ V) (he_inj : IsInjection rndBinSeqs.{u} ZFSet.omega.{u} e) :
    Definable2 V fun T C ↦ T ∈ V ∧ C = coordBodyCode V e n i T := by
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  have hrb : rndBinSeqs.{u} ∈ V := rndBinSeqs_mem
  have hcbm : codeBase.{u} (zfNat n) ∈ V := cbMem_rtab V n
  have hpcbm : powersetIn V (codeBase (zfNat n)) ∈ V := powersetIn_mem hcbm
  have htop_m : topCode V n ∈ V := topCode_mem n
  have htop_s : topCode V n ⊆ codeBase (zfNat n) := (hasEval_topCode cantorRealsIn_mem hn).1
  have hic := def_eq_interCode_rtab V n
  have hneg := def_eq_negCode_rtab V n
  have hpref := def_eq_prefixCode_rtab V hn hi
  have hdef : Definable2 V fun T C ↦
      ∃ F ∈ powersetIn V (ZFSet.prod ZFSet.omega.{u} (powersetIn V (codeBase (zfNat n)))),
        (∀ z ∈ F, ∃ k ∈ ZFSet.omega.{u}, ∃ D ∈ powersetIn V (codeBase (zfNat n)),
          z = ZFSet.pair k D ∧
          ((∃ s ∈ rndBinSeqs.{u}, s ∉ T ∧ ZFSet.pair s k ∈ e ∧
              ∃ P ∈ V, (s ∈ rndBinSeqs.{u} ∧ P = prefixCode V n i s) ∧
                (P ⊆ codeBase (zfNat n) ∧ D = negCode P)) ∨
           ((∀ s ∈ rndBinSeqs.{u}, s ∉ T → ZFSet.pair s k ∉ e) ∧ D = topCode V n))) ∧
        (∀ k ∈ ZFSet.omega.{u}, ∃ D ∈ powersetIn V (codeBase (zfNat n)),
          ZFSet.pair k D ∈ F) ∧
        ((∀ k ∈ ZFSet.omega.{u}, apply F k ⊆ codeBase (zfNat n)) ∧ C = interCode V n F) := by
    have _ := powersetIn_mem (prod_mem hω hpcbm)
    zfdef [hic, hneg, hpref]
  exact hdef.of_iff fun ρ hρ ↦ by
    have hBadV : rndBinSeqs.{u} \ ρ 0 ∈ V := sdiff_mem rndBinSeqs_mem (hρ 0)
    let P₀ : ZFSet.{u} → ZFSet.{u} → Prop := fun k D ↦
      (∃ s ∈ rndBinSeqs.{u} \ ρ 0, ZFSet.pair s k ∈ e ∧
        D = negCode (prefixCode V n i s)) ∨
      ((∀ s ∈ rndBinSeqs.{u} \ ρ 0, ZFSet.pair s k ∉ e) ∧ D = topCode V n)
    let F₀ := ZFSet.pairSep P₀ ZFSet.omega.{u} (powersetIn V (codeBase (zfNat n)))
    have hP₀_def : Definable2 V P₀ := by
      have _ := hBadV; have _ := heV
      have h1 : Definable2 V fun k D ↦
          (∃ s ∈ rndBinSeqs.{u} \ ρ 0, ZFSet.pair s k ∈ e ∧ ∃ P ∈ V,
            (s ∈ rndBinSeqs.{u} ∧ P = prefixCode V n i s) ∧
            (P ⊆ codeBase (zfNat n) ∧ D = negCode P)) ∨
          ((∀ s ∈ rndBinSeqs.{u} \ ρ 0, ZFSet.pair s k ∉ e) ∧ D = topCode V n) := by
        zfdef [hpref, hneg]
      exact h1.of_iff fun _ _ ↦ or_congr_left
        (exists_congr fun s ↦ and_congr_right fun hs ↦ and_congr_right fun _ ↦
          ⟨fun ⟨_, _, ⟨_, rfl⟩, ⟨_, hD⟩⟩ ↦ hD,
           fun hD ↦ ⟨_, (prefixCode_mem_sub hn hi (ZFSet.mem_sdiff.mp hs).1).1,
             ⟨(ZFSet.mem_sdiff.mp hs).1, rfl⟩,
             ⟨(prefixCode_mem_sub hn hi (ZFSet.mem_sdiff.mp hs).1).2, hD⟩⟩⟩)
    have hF₀m : F₀ ∈ V := pairSep_mem hP₀_def hω hpcbm
    have huniq : ∀ k D₁ D₂, P₀ k D₁ → P₀ k D₂ → D₁ = D₂ := by
      intro k D₁ D₂ h1 h2
      rcases h1 with ⟨s₁, hs₁, e₁, rfl⟩ | ⟨n₁, rfl⟩ <;>
      rcases h2 with ⟨s₂, hs₂, e₂, rfl⟩ | ⟨n₂, rfl⟩
      · have hkw := (ZFSet.pair_mem_prod.mp (he_inj.1.1 e₁)).2
        rw [he_inj.2 s₁ (ZFSet.mem_sdiff.mp hs₁).1 s₂ (ZFSet.mem_sdiff.mp hs₂).1 k hkw e₁ e₂]
      · exact (n₂ s₁ hs₁ e₁).elim
      · exact (n₁ s₂ hs₂ e₂).elim
      · rfl
    have hF₀_ex : ∀ k ∈ ZFSet.omega.{u},
        ∃ D ∈ powersetIn V (codeBase (zfNat n)), ZFSet.pair k D ∈ F₀ := fun k hk ↦ by
      by_cases hex : ∃ s ∈ rndBinSeqs.{u} \ ρ 0, ZFSet.pair s k ∈ e
      · obtain ⟨s, hs, hsk⟩ := hex
        have hpm := prefixCode_mem_sub (V := V) hn hi (ZFSet.mem_sdiff.mp hs).1
        have hns := mem_negCode_sub_rtab hpm.2
        exact ⟨_, (mem_powersetIn hcbm).mpr ⟨negCode_mem hpm.1, hns⟩,
          Filling.pair_mem_pairSep.mpr ⟨hk, (mem_powersetIn hcbm).mpr ⟨negCode_mem hpm.1, hns⟩,
            .inl ⟨s, hs, hsk, rfl⟩⟩⟩
      · push Not at hex
        exact ⟨topCode V n, (mem_powersetIn hcbm).mpr ⟨htop_m, htop_s⟩,
          Filling.pair_mem_pairSep.mpr ⟨hk, (mem_powersetIn hcbm).mpr ⟨htop_m, htop_s⟩,
            .inr ⟨hex, rfl⟩⟩⟩
    have hF₀_sub : ∀ k ∈ ZFSet.omega.{u}, apply F₀ k ⊆ codeBase (zfNat n) := fun k hk ↦ by
      obtain ⟨D, hDp, hp⟩ := hF₀_ex k hk
      have hfn : IsFunction F₀ := ⟨fun z hz ↦ by
          obtain ⟨_, _, _, _, rfl, _⟩ := ZFSet.mem_pairSep.mp hz; exact ⟨_, _, rfl⟩,
        fun _ _ _ h1 h2 ↦ huniq _ _ _ (Filling.pair_mem_pairSep.mp h1).2.2
          (Filling.pair_mem_pairSep.mp h2).2.2⟩
      rw [apply_eq_of_mem hfn hp]; exact ((mem_powersetIn hcbm).mp hDp).2
    have hiff_cond : ∀ k D,
        ((∃ s ∈ rndBinSeqs.{u}, s ∉ ρ 0 ∧ ZFSet.pair s k ∈ e ∧
            ∃ P ∈ V, (s ∈ rndBinSeqs.{u} ∧ P = prefixCode V n i s) ∧
              (P ⊆ codeBase (zfNat n) ∧ D = negCode P)) ∨
         ((∀ s ∈ rndBinSeqs.{u}, s ∉ ρ 0 → ZFSet.pair s k ∉ e) ∧ D = topCode V n)) ↔ P₀ k D := by
      intro k D
      exact or_congr
        (exists_congr fun s ↦ ⟨fun ⟨hs, hnt, hsk, _, _, ⟨_, rfl⟩, ⟨_, hD⟩⟩ ↦
            ⟨ZFSet.mem_sdiff.mpr ⟨hs, hnt⟩, hsk, hD⟩,
          fun ⟨hs, hsk, hD⟩ ↦
            ⟨(ZFSet.mem_sdiff.mp hs).1, (ZFSet.mem_sdiff.mp hs).2, hsk,
             _, (prefixCode_mem_sub hn hi (ZFSet.mem_sdiff.mp hs).1).1,
             ⟨(ZFSet.mem_sdiff.mp hs).1, rfl⟩,
             ⟨(prefixCode_mem_sub hn hi (ZFSet.mem_sdiff.mp hs).1).2, hD⟩⟩⟩)
        (and_congr_left fun _ ↦
          ⟨fun h s hs ↦ h s (ZFSet.mem_sdiff.mp hs).1 (ZFSet.mem_sdiff.mp hs).2,
           fun h s hs hnt ↦ h s (ZFSet.mem_sdiff.mpr ⟨hs, hnt⟩)⟩)
    constructor
    · rintro ⟨F, _, hF1, hF2, -, hC⟩
      have hFeq : F = F₀ := ZFSet.ext fun z ↦ by
        constructor
        · intro hz
          obtain ⟨k, hk, D, hDp, rfl, hc⟩ := hF1 z hz
          exact Filling.pair_mem_pairSep.mpr ⟨hk, hDp, (hiff_cond k D).mp hc⟩
        · intro hz
          obtain ⟨k, hk, D, hDp, rfl, hc⟩ := ZFSet.mem_pairSep.mp hz
          obtain ⟨D', _, hp⟩ := hF2 k hk
          obtain ⟨_, _, D'', _, he, hc'⟩ := hF1 _ hp
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
          exact (huniq k D D' hc ((hiff_cond k D').mp hc')) ▸ hp
      exact ⟨hρ 0, hC.trans (congrArg (interCode V n) hFeq)⟩
    · rintro ⟨-, hC⟩
      exact ⟨F₀, (mem_powersetIn (prod_mem hω hpcbm)).mpr ⟨hF₀m, Filling.pairSep_subset⟩,
        fun z hz ↦ by
          obtain ⟨k, hk, D, hDp, rfl, hc⟩ := ZFSet.mem_pairSep.mp hz
          exact ⟨k, hk, D, hDp, rfl, (hiff_cond k D).mpr hc⟩,
        hF₀_ex, hF₀_sub, hC⟩

private theorem def_eq_rectCode_rtab (V : Set ZFSet.{u}) [TransitiveModel V]
    {e : ZFSet.{u}} {n : ℕ} (hn : 0 < n)
    (heV : e ∈ V) (he_inj : IsInjection rndBinSeqs.{u} ZFSet.omega.{u} e) :
    Definable2 V fun p C ↦ C = rectCode V e n p := by
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  have hnm : zfNat.{u} n ∈ V := TransitiveModel.trans hω (zfNat_mem_omega n)
  have hcbm : codeBase.{u} (zfNat n) ∈ V := cbMem_rtab V n
  have hpcbm : powersetIn V (codeBase (zfNat n)) ∈ V := powersetIn_mem hcbm
  have htop_m : topCode V n ∈ V := topCode_mem n
  have htop_s : topCode V n ⊆ codeBase (zfNat n) := (hasEval_topCode cantorRealsIn_mem hn).1
  have hic := def_eq_interCode_rtab V n
  have hcb_ms : ∀ (i : Fin n) (T : ZFSet.{u}), T ∈ V →
      coordBodyCode V e n i.val T ∈ V ∧ coordBodyCode V e n i.val T ⊆ codeBase (zfNat n) := by
    intro i T hT
    have hev := hasEval_coordBodyCode_of_sub (V := V) (W := V) (fun _ h ↦ h) hn i.isLt heV he_inj hT
    refine ⟨?_, hev.1⟩
    have hBadV : rndBinSeqs.{u} \ T ∈ V := sdiff_mem rndBinSeqs_mem hT
    have hpref_d := def_eq_prefixCode_rtab V hn i.isLt
    have hneg_d := def_eq_negCode_rtab V n
    have hP_def : Definable2 V fun k C ↦
        (∃ s ∈ rndBinSeqs.{u} \ T, ZFSet.pair s k ∈ e ∧
          C = negCode (prefixCode V n i.val s)) ∨
        ((∀ s ∈ rndBinSeqs.{u} \ T, ZFSet.pair s k ∉ e) ∧ C = topCode V n) := by
      have h : Definable2 V fun k C ↦
          (∃ s ∈ rndBinSeqs.{u} \ T, ZFSet.pair s k ∈ e ∧ ∃ P ∈ V,
            (s ∈ rndBinSeqs.{u} ∧ P = prefixCode V n i.val s) ∧
            (P ⊆ codeBase (zfNat n) ∧ C = negCode P)) ∨
          ((∀ s ∈ rndBinSeqs.{u} \ T, ZFSet.pair s k ∉ e) ∧ C = topCode V n) := by
        zfdef [hpref_d, hneg_d]
      exact h.of_iff fun _ _ ↦ or_congr_left
        (exists_congr fun s ↦ and_congr_right fun hs ↦ and_congr_right fun _ ↦
          ⟨fun ⟨_, _, ⟨_, rfl⟩, ⟨_, hC⟩⟩ ↦ hC,
           fun hC ↦ ⟨_, (prefixCode_mem_sub (V := V) hn i.isLt (ZFSet.mem_sdiff.mp hs).1).1,
             ⟨(ZFSet.mem_sdiff.mp hs).1, rfl⟩,
             ⟨(prefixCode_mem_sub (V := V) hn i.isLt (ZFSet.mem_sdiff.mp hs).1).2, hC⟩⟩⟩)
    let F := ZFSet.pairSep
      (fun k C ↦
        (∃ s ∈ rndBinSeqs.{u} \ T, ZFSet.pair s k ∈ e ∧
          C = negCode (prefixCode V n i.val s)) ∨
        ((∀ s ∈ rndBinSeqs.{u} \ T, ZFSet.pair s k ∉ e) ∧ C = topCode V n))
      ZFSet.omega.{u} (powersetIn V (codeBase (zfNat n)))
    have hFm : F ∈ V := pairSep_mem hP_def hω hpcbm
    have hFn : IsFunction F := ⟨fun z hz ↦ by
        obtain ⟨_, _, _, _, rfl, _⟩ := ZFSet.mem_pairSep.mp hz; exact ⟨_, _, rfl⟩,
      fun _ _ _ h1 h2 ↦ by
        rcases (Filling.pair_mem_pairSep.mp h1).2.2 with ⟨s₁, hs₁, e₁, r₁⟩ | ⟨n₁, r₁⟩ <;>
        rcases (Filling.pair_mem_pairSep.mp h2).2.2 with ⟨s₂, hs₂, e₂, r₂⟩ | ⟨n₂, r₂⟩
        · have hkw := (ZFSet.pair_mem_prod.mp (he_inj.1.1 e₁)).2
          rw [r₁, r₂,
            he_inj.2 s₁ (ZFSet.mem_sdiff.mp hs₁).1 s₂ (ZFSet.mem_sdiff.mp hs₂).1 _ hkw e₁ e₂]
        · exact (n₂ s₁ hs₁ e₁).elim
        · exact (n₁ s₂ hs₂ e₂).elim
        · exact r₁.trans r₂.symm⟩
    refine interCode_mem n hFm fun k hk _ _ hw ↦ ?_
    by_cases hex : ∃ s ∈ rndBinSeqs.{u} \ T, ZFSet.pair s k ∈ e
    · obtain ⟨s, hs, hsk⟩ := hex
      have hpm := prefixCode_mem_sub (V := V) hn i.isLt (ZFSet.mem_sdiff.mp hs).1
      have hns := mem_negCode_sub_rtab hpm.2
      have heq := apply_eq_of_mem hFn (Filling.pair_mem_pairSep.mpr
        ⟨hk, (mem_powersetIn hcbm).mpr ⟨negCode_mem hpm.1, hns⟩, .inl ⟨s, hs, hsk, rfl⟩⟩)
      exact (ZFSet.pair_mem_prod.mp (hns (heq ▸ hw))).1
    · push Not at hex
      have heq := apply_eq_of_mem hFn (Filling.pair_mem_pairSep.mpr
        ⟨hk, (mem_powersetIn hcbm).mpr ⟨htop_m, htop_s⟩, .inr ⟨hex, rfl⟩⟩)
      exact (ZFSet.pair_mem_prod.mp (htop_s (heq ▸ hw))).1
  have hfin : ∀ (m : ℕ), (∀ i : Fin m, i.val < n) →
      Definable3 V fun p k D ↦
        ∃ i : Fin m, k = zfNat i.val ∧ D = coordBodyCode V e n i.val (apply p k) := by
    intro m
    induction m with
    | zero =>
      intro _
      exact (by zfdef : Definable3 V fun _ _ _ ↦ False).of_iff
        fun _ _ ↦ ⟨False.elim, fun ⟨i, _⟩ ↦ Fin.elim0 i⟩
    | succ m ih =>
      intro hm
      have hprev := ih (fun i ↦ hm i.castSucc)
      have hcb_d := def_eq_coordBodyCode_rtab V hn (hm ⟨m, Nat.lt_succ_self m⟩) heV he_inj
      have _ : zfNat.{u} m ∈ V := TransitiveModel.trans hω (zfNat_mem_omega m)
      have hone : Definable3 V fun p k D ↦
          k = zfNat m ∧ D = coordBodyCode V e n m (apply p k) := by
        have h : Definable3 V fun p k D ↦
            k = zfNat m ∧ ∃ T ∈ V, T = apply p k ∧
              (T ∈ V ∧ D = coordBodyCode V e n m T) := by
          zfdef [def_app, app_mem, hcb_d]
        exact h.of_iff fun ρ hρ ↦ and_congr_right fun _ ↦
          ⟨fun ⟨_, _, he, _, hD⟩ ↦ he ▸ hD,
           fun hD ↦ ⟨apply (ρ 0) (ρ 1), apply_mem (hρ 0) (hρ 1), rfl,
             apply_mem (hρ 0) (hρ 1), hD⟩⟩
      exact (hone.or hprev).of_iff fun ρ _ ↦
        ⟨fun h ↦ h.elim (fun ⟨h1, h2⟩ ↦ ⟨⟨m, Nat.lt_succ_self m⟩, h1, h2⟩)
            (fun ⟨i, h1, h2⟩ ↦ ⟨i.castSucc, h1, h2⟩),
         fun ⟨i, h1, h2⟩ ↦ by
           by_cases hi : i.val = m
           · exact .inl ⟨by rwa [hi] at h1, by rwa [hi] at h2⟩
           · exact .inr ⟨⟨i.val, by omega⟩, h1, h2⟩⟩
  have hfin_n := hfin n (fun i ↦ i.isLt)
  have hdef : Definable2 V fun p C ↦
      ∃ F ∈ powersetIn V (ZFSet.prod ZFSet.omega.{u} (powersetIn V (codeBase (zfNat n)))),
        (∀ z ∈ F, ∃ k ∈ ZFSet.omega.{u}, ∃ D ∈ powersetIn V (codeBase (zfNat n)),
          z = ZFSet.pair k D ∧
          ((∃ i : Fin n, k = zfNat i.val ∧ D = coordBodyCode V e n i.val (apply p k)) ∨
           (k ∉ zfNat n ∧ D = topCode V n))) ∧
        (∀ k ∈ ZFSet.omega.{u}, ∃ D ∈ powersetIn V (codeBase (zfNat n)),
          ZFSet.pair k D ∈ F) ∧
        ((∀ k ∈ ZFSet.omega.{u}, apply F k ⊆ codeBase (zfNat n)) ∧ C = interCode V n F) := by
    have _ := powersetIn_mem (prod_mem hω hpcbm)
    zfdef [hic, hfin_n]
  exact hdef.of_iff fun ρ hρ ↦ by
    let P₀ : ZFSet.{u} → ZFSet.{u} → Prop := fun k D ↦
      (∃ i : Fin n, k = zfNat i.val ∧ D = coordBodyCode V e n i.val (apply (ρ 0) k)) ∨
      (k ∉ zfNat n ∧ D = topCode V n)
    let F₀ := ZFSet.pairSep P₀ ZFSet.omega.{u} (powersetIn V (codeBase (zfNat n)))
    have hP₀_d : Definable2 V P₀ := by
      have _ := hρ 0
      zfdef [hfin_n]
    have hF₀m : F₀ ∈ V := pairSep_mem hP₀_d hω hpcbm
    have huniq : ∀ k D₁ D₂, P₀ k D₁ → P₀ k D₂ → D₁ = D₂ := by
      intro k D₁ D₂ h1 h2
      rcases h1 with ⟨i₁, rfl, rfl⟩ | ⟨n₁, rfl⟩ <;>
      rcases h2 with ⟨i₂, he, rfl⟩ | ⟨n₂, rfl⟩
      · have : i₁ = i₂ := Fin.ext (zfNat_injective he); subst this; rfl
      · exact (n₂ (zfNat_mem_iff.mpr i₁.isLt)).elim
      · exact (n₁ (he ▸ zfNat_mem_iff.mpr i₂.isLt)).elim
      · rfl
    have hF₀_ex : ∀ k ∈ ZFSet.omega.{u},
        ∃ D ∈ powersetIn V (codeBase (zfNat n)), ZFSet.pair k D ∈ F₀ := fun k hk ↦ by
      by_cases hkn : k ∈ zfNat n
      · obtain ⟨i, rfl⟩ := index_cases hkn
        have hTm := apply_mem (hρ 0) (TransitiveModel.trans hω (zfNat_mem_omega i.val))
        exact ⟨_, (mem_powersetIn hcbm).mpr (hcb_ms i _ hTm),
          Filling.pair_mem_pairSep.mpr ⟨hk, (mem_powersetIn hcbm).mpr (hcb_ms i _ hTm),
            .inl ⟨i, rfl, rfl⟩⟩⟩
      · exact ⟨topCode V n, (mem_powersetIn hcbm).mpr ⟨htop_m, htop_s⟩,
          Filling.pair_mem_pairSep.mpr ⟨hk, (mem_powersetIn hcbm).mpr ⟨htop_m, htop_s⟩,
            .inr ⟨hkn, rfl⟩⟩⟩
    have hF₀_sub : ∀ k ∈ ZFSet.omega.{u}, apply F₀ k ⊆ codeBase (zfNat n) := fun k hk ↦ by
      obtain ⟨D, hDp, hp⟩ := hF₀_ex k hk
      have hfn : IsFunction F₀ := ⟨fun z hz ↦ by
          obtain ⟨_, _, _, _, rfl, _⟩ := ZFSet.mem_pairSep.mp hz; exact ⟨_, _, rfl⟩,
        fun _ _ _ h1 h2 ↦ huniq _ _ _ (Filling.pair_mem_pairSep.mp h1).2.2
          (Filling.pair_mem_pairSep.mp h2).2.2⟩
      rw [apply_eq_of_mem hfn hp]; exact ((mem_powersetIn hcbm).mp hDp).2
    constructor
    · rintro ⟨F, _, hF1, hF2, -, hC⟩
      have hFeq : F = F₀ := ZFSet.ext fun z ↦ by
        constructor
        · intro hz
          obtain ⟨k, hk, D, hDp, rfl, hc⟩ := hF1 z hz
          exact Filling.pair_mem_pairSep.mpr ⟨hk, hDp, hc⟩
        · intro hz
          obtain ⟨k, hk, D, hDp, rfl, hc⟩ := ZFSet.mem_pairSep.mp hz
          obtain ⟨D', _, hp⟩ := hF2 k hk
          obtain ⟨_, _, D'', _, he, hc'⟩ := hF1 _ hp
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
          exact (huniq k D D' hc hc') ▸ hp
      exact hC.trans (congrArg (interCode V n) hFeq)
    · intro hC
      exact ⟨F₀, (mem_powersetIn (prod_mem hω hpcbm)).mpr ⟨hF₀m, Filling.pairSep_subset⟩,
        fun z hz ↦ by
          obtain ⟨k, hk, D, hDp, rfl, hc⟩ := ZFSet.mem_pairSep.mp hz
          exact ⟨k, hk, D, hDp, rfl, hc⟩,
        hF₀_ex, hF₀_sub, hC⟩

/-! ### 2. `ReadTableTower` structure -/

/-- A `ReadTupleTower M X` equipped with a uniform internal condition-reading
table `f_read ∈ M[G₀]` over every `order 0`-generic `G₀`. -/
structure ReadTableTower (M : CTM.{u}) (X : ZFSet.{u}) extends ReadTupleTower M X where
  /-- Uniform internal reading table on `(order n).P` in every `order 0`-extension. -/
  read_tab : ∀ n, 0 < n → ∀ G₀, ∀ hG₀ : IsGeneric (order 0) G₀,
    ∃ f_read ∈ (M.extend (order 0) hG₀).carrier,
      ZFSet.IsFunc (order n).P
        (powersetIn (M.extend (order 0) hG₀).carrier (codeBase (zfNat n))) f_read ∧
      (∀ q ∈ (order n).P,
        ∃ B ∈ (M.extend (order 0) hG₀).carrier,
          HasEval (M.extend (order 0) hG₀).carrier
            (cantorRealsIn (M.extend (order 0) hG₀).carrier) (zfNat n)
            (apply f_read q) B) ∧
      ∀ G, ∀ hG : IsGeneric (order n) G,
        projImage (order 0) (forget 0 n) G = G₀ →
        ∀ q ∈ (order n).P, q ∈ G ↔
          evalCodeOn (M.extend (order n) hG).carrier n (apply f_read q) (val G (z_name n))

/-! ### 3. Base constructor: `ReadTableTower.zero'` -/

/-- Upgrade `ReadTupleTower.zero' c` to `ReadTableTower M c.X` using `rectCode`. -/
def ReadTableTower.zero' (c : Construction M.carrier) : ReadTableTower M c.X where
  toReadTupleTower := ReadTupleTower.zero' c
  read_tab := by
    intro n hn G₀ hG₀
    let e := ProperIteration.binCode M
    have heM : e ∈ M.carrier := ProperIteration.binCode_mem M
    have he_inj : IsInjection rndBinSeqs.{u} ZFSet.omega.{u} e :=
      ProperIteration.isInjection_binCode M
    have hMG₀ : M.carrier ⊆ (M.extend (extraZero c 0) hG₀).carrier :=
      subset_genericExtension (extraZero c 0) hG₀.one_mem
    let W₀ := (M.extend (extraZero c 0) hG₀).carrier
    have hcbM : codeBase.{u} (zfNat n) ∈ M.carrier := cbMem_rtab M.carrier n
    have hcbW : codeBase.{u} (zfNat n) ∈ W₀ := cbMem_rtab W₀ n
    have hpcbM : powersetIn M.carrier (codeBase (zfNat n)) ∈ M.carrier := powersetIn_mem hcbM
    have hdef := def_eq_rectCode_rtab M.carrier hn heM he_inj
    obtain ⟨f_read, hfM, hfF, hfR⟩ := exists_selector_of_definable
      (extraZero c n).P_mem hpcbM hdef fun p hp ↦
        ⟨rectCode M.carrier e n p,
         (mem_powersetIn hcbM).mpr (rectCode_mem_sub (V := M.carrier) hn heM he_inj
           (TransitiveModel.trans (extraZero c n).P_mem hp)), rfl⟩
    have hfW_func : ZFSet.IsFunc (extraZero c n).P (powersetIn W₀ (codeBase (zfNat n))) f_read :=
      ⟨fun z hz ↦ by
          obtain ⟨p, hp, C, hCp, rfl⟩ := ZFSet.mem_prod.mp (hfF.1 hz)
          obtain ⟨hCM, hCsub⟩ := (mem_powersetIn hcbM).mp hCp
          exact ZFSet.pair_mem_prod.mpr ⟨hp, (mem_powersetIn hcbW).mpr ⟨hMG₀ hCM, hCsub⟩⟩,
        hfF.2⟩
    refine ⟨f_read, hMG₀ hfM, hfW_func, fun p hp ↦ ?_, fun G hG _ p hp ↦ ?_⟩
    · rw [hfR p hp]
      have hpM := TransitiveModel.trans (extraZero c n).P_mem hp
      have hev := hasEval_rectCode_of_sub (V := M.carrier) (W := W₀) hMG₀ hn heM he_inj hpM
      have ⟨_, _, E, hEm, _, _, _, _, _, _, hA⟩ := hev
      exact ⟨_, hA ▸ apply_mem hEm (empty_mem W₀), hev⟩
    · rw [hfR p hp]
      have hMG : M.carrier ⊆ (M.extend (extraZero c n) hG).carrier :=
        subset_genericExtension (extraZero c n) hG.one_mem
      have hpM := TransitiveModel.trans (extraZero c n).P_mem hp
      have hzM := (TupleTower.zero' c).z_mem_tuples n G hG
      change p ∈ G ↔ evalCodeOn (M.extend (extraZero c n) hG).carrier n
        (rectCode M.carrier e n p) (val G ((TupleTower.zero' c).z_name n))
      rw [evalCodeOn_rectCode hMG hn heM he_inj hpM hzM]
      constructor
      · intro hpG i hi
        change InTreeBody (apply (val G (sacksTupleName c n)) i) (apply p i)
        rw [apply_val_sacksTupleName c hG hi]
        exact inTreeBody_of_generic c hG hi hpG
      · intro hall
        by_contra hnot
        let D := ZFSet.sep (fun r ↦ (extraZero c n).Le r p ∨
          ∃ i ∈ zfNat n, ∃ s ∈ apply r i, s ∉ apply p i ∧
            ∀ t ∈ apply r i, t ⊆ s ∨ s ⊆ t) (extraZero c n).P
        have hDm : D ∈ M.carrier := sep_mem_of_definable
          (by
            have _ : zfNat.{u} n ∈ M.carrier :=
              TransitiveModel.trans omega_mem (zfNat_mem_omega n)
            zfdef [CapturePatterns.le_def (extraZero c n), def_app (V := M.carrier),
              app_mem (V := M.carrier)]) (extraZero c n).P_mem
        have hDd : (extraZero c n).IsDense D := by
          intro q hq
          by_cases hsub : ∀ i ∈ zfNat n, apply q i ⊆ apply p i
          · exact ⟨q, ZFSet.mem_sep.mpr ⟨hq, .inl (c.forest.le_iff.mpr
              ⟨c.forest.mem_power.mp hq, c.forest.mem_power.mp hp, hsub⟩)⟩,
              (extraZero c n).le_refl q hq⟩
          · push Not at hsub
            obtain ⟨i, hi, hns⟩ := hsub
            have hex : ∃ s ∈ apply q i, s ∉ apply p i := by
              by_contra h; push Not at h; exact hns h
            obtain ⟨s, hs, hsn⟩ := hex
            have hqf := c.forest.mem_power.mp hq
            have hTi := apply_mem_codomain hqf hi
            have hcone := c.forest.cone _ hTi s hs
            let r := insert (ZFSet.pair i (sacksSubtree (apply q i) s))
              (ZFSet.sep (fun w ↦ ∃ j ∈ zfNat n, j ≠ i ∧ w = ZFSet.pair j (apply q j)) q)
            have hrf : ZFSet.IsFunc (zfNat n) c.J r := by
              refine ⟨fun w hw ↦ ?_, fun a ha ↦ ?_⟩
              · rcases ZFSet.mem_insert_iff.mp hw with rfl | hw'
                · exact ZFSet.pair_mem_prod.mpr ⟨hi, hcone⟩
                · obtain ⟨_, j, hj, _, rfl⟩ := ZFSet.mem_sep.mp hw'
                  exact ZFSet.pair_mem_prod.mpr ⟨hj, apply_mem_codomain hqf hj⟩
              · by_cases hai : a = i
                · subst hai
                  refine ⟨sacksSubtree (apply q a) s, ZFSet.mem_insert _ _, fun y hy ↦ ?_⟩
                  rcases ZFSet.mem_insert_iff.mp hy with he | hy'
                  · exact (ZFSet.pair_inj.mp he).2
                  · obtain ⟨_, j, _, hjne, he⟩ := ZFSet.mem_sep.mp hy'
                    exact (hjne (ZFSet.pair_inj.mp he).1.symm).elim
                · refine ⟨apply q a, ZFSet.mem_insert_of_mem _ (ZFSet.mem_sep.mpr
                    ⟨pair_apply_mem (isFunction_of_isFunc hqf) ((dom_eq_of_isFunc hqf).symm ▸ ha),
                     a, ha, hai, rfl⟩), fun y hy ↦ ?_⟩
                  rcases ZFSet.mem_insert_iff.mp hy with he | hy'
                  · exact (hai (ZFSet.pair_inj.mp he).1).elim
                  · obtain ⟨_, j, _, _, he⟩ := ZFSet.mem_sep.mp hy'
                    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he; rfl
            have hrP : r ∈ (extraZero c n).P := c.forest.mem_power.mpr hrf
            have hri : apply r i = sacksSubtree (apply q i) s :=
              apply_eq_of_mem (isFunction_of_isFunc hrf) (ZFSet.mem_insert _ _)
            have hrj : ∀ j ∈ zfNat n, j ≠ i → apply r j = apply q j := fun j hj hne ↦
              apply_eq_of_mem (isFunction_of_isFunc hrf) (ZFSet.mem_insert_of_mem _
                (ZFSet.mem_sep.mpr ⟨pair_apply_mem (isFunction_of_isFunc hqf)
                  ((dom_eq_of_isFunc hqf).symm ▸ hj), j, hj, hne, rfl⟩))
            have hrq : (extraZero c n).Le r q := c.forest.le_iff.mpr ⟨hrf, hqf, fun j hj ↦ by
              by_cases hji : j = i
              · subst hji; rw [hri]; exact fun _ h ↦ (ZFSet.mem_sep.mp h).1
              · rw [hrj j hj hji]⟩
            have hsr : s ∈ apply r i := by
              rw [hri]; exact ZFSet.mem_sep.mpr ⟨hs, .inl fun _ h ↦ h⟩
            exact ⟨r, ZFSet.mem_sep.mpr ⟨hrP, .inr ⟨i, hi, s, hsr, hsn,
              fun t ht ↦ (ZFSet.mem_sep.mp (hri ▸ ht)).2⟩⟩, hrq⟩
        obtain ⟨r, hrG, hrD⟩ := hG.meets_dense D hDm hDd
        rcases (ZFSet.mem_sep.mp hrD).2 with hrp | ⟨i, hi, s, hsr, hsn, hcone⟩
        · exact hnot (hG.upward hrG hp hrp)
        · have hrf := c.forest.mem_power.mp (hG.subset hrG)
          have hTi_M : IsSacksTree M.carrier (apply r i) :=
            mem_sacksP.mp (c.forest.sub (apply_mem_codomain hrf hi))
          have hTi_G : IsSacksTree (M.extend (extraZero c n) hG).carrier (apply r i) :=
            ⟨hMG hTi_M.1, hTi_M.2⟩
          have hzf := (mem_tuples cantorRealsIn_mem (zfNat_mem_omega n)).mp hzM
          have hbody : InTreeBody (apply (val G ((TupleTower.zero' c).z_name n)) i)
              (apply r i) := by
            change InTreeBody (apply (val G (sacksTupleName c n)) i) (apply r i)
            rw [apply_val_sacksTupleName c hG hi]
            exact inTreeBody_of_generic c hG hi hrG
          have : ¬ InTreeBody (apply (val G ((TupleTower.zero' c).z_name n)) i) (apply p i) := by
            intro hb
            obtain ⟨m, hm, hsf⟩ := mem_finSeqs.mp (hTi_G.2.1 hsr)
            obtain ⟨k, rfl⟩ := mem_omega_iff.mp hm
            have hxf := (mem_cantorRealsIn.mp (apply_mem_codomain hzf hi)).2
            have hrf' : ZFSet.IsFunc (zfNat k) (zfNat.{u} 2)
                (restrict (apply (val G ((TupleTower.zero' c).z_name n)) i) (zfNat k)) :=
              ⟨fun z hz ↦ by
                  obtain ⟨hzm, a, ha, y, rfl⟩ := mem_restrict.mp hz
                  exact ZFSet.pair_mem_prod.mpr ⟨ha, (ZFSet.pair_mem_prod.mp (hxf.1 hzm)).2⟩,
                fun a ha ↦ by
                  obtain ⟨y, hy, hu⟩ := hxf.2 a
                    (isOrdinal_omega.isTransitive _ (zfNat_mem_omega k) ha)
                  exact ⟨y, pair_mem_restrict.mpr ⟨hy, ha⟩,
                    fun y' hy' ↦ hu y' (pair_mem_restrict.mp hy').1⟩⟩
            have hmr := hbody _ (mem_finSeqs.mpr ⟨zfNat k, zfNat_mem_omega k, hrf'⟩)
              (fun _ hz ↦ (mem_restrict.mp hz).1)
            have heq : restrict (apply (val G ((TupleTower.zero' c).z_name n)) i) (zfNat k) =
                s := by
              rcases hcone _ hmr with h1 | h2
              · refine ZFSet.ext fun w ↦ ⟨fun hw ↦ h1 hw, fun hw ↦ ?_⟩
                obtain ⟨a, ha, y, _, rfl⟩ := ZFSet.mem_prod.mp (hsf.1 hw)
                obtain ⟨y', hy'⟩ := mem_dom.mp ((dom_eq_of_isFunc hrf').symm ▸ ha)
                have hye := (isFunction_of_isFunc hsf).2 a y' y (h1 hy') hw
                exact hye ▸ hy'
              · refine ZFSet.ext fun w ↦ ⟨fun hw ↦ ?_, fun hw ↦ h2 hw⟩
                obtain ⟨hws, a, ha, y, rfl⟩ := mem_restrict.mp hw
                obtain ⟨y', hy'⟩ := mem_dom.mp ((dom_eq_of_isFunc hsf).symm ▸ ha)
                have hye := (isFunction_of_isFunc hxf).2 a y y' hws (mem_restrict.mp (h2 hy')).1
                exact hye ▸ hy'
            exact hsn (hb s (mem_finSeqs.mpr ⟨zfNat k, zfNat_mem_omega k, hsf⟩)
              (heq ▸ fun _ hz ↦ (mem_restrict.mp hz).1))
          exact this (hall i hi)

/-! ### 4. Case 1 `S` tree step: `ReadTableTower.tree_step` -/

set_option linter.longDeclaration false in
/-- Lift `ReadTableTower` across a Case 1 Souslin tree step (`S`). -/
@[nolint defsWithUnderscore]
def ReadTableTower.tree_step (T : ReadTableTower M X)
    (π_name : ZFSet.{u}) (hπn : Name (T.order 0) π_name)
    (hlev : ∀ G₀, ∀ hG₀ : IsGeneric (T.order 0) G₀,
      LevelData (M.extend (T.order 0) hG₀).carrier (aleph1In M.carrier) (val G₀ π_name))
    (hTall : ∀ n, ∀ (G : Set ZFSet.{u}) (hG : IsGeneric (T.order n) G),
      LevelData (M.extend (T.order n) hG).carrier (aleph1In M.carrier)
        (val (projImage (T.order 0) (T.forget 0 n) G) π_name) →
      Tall (M.extend (T.order n) hG).carrier (aleph1In M.carrier)
        (val (projImage (T.order 0) (T.forget 0 n) G) π_name)) :
    ReadTableTower M X :=
  let Rt := ReadTupleTower.tree_step T.toReadTupleTower π_name hπn hlev hTall
  { toReadTupleTower := Rt
    read_tab := by
      intro n hn H₀ hH₀
      have hG₀ := treeProd_fst_generic (hπ₀ := proj0_cast T.toStrongThetaTower 0)
        (hπn := hπn) (hlev := hlev) hH₀
      have hsub₀ : (M.extend (T.order 0) hG₀).carrier ⊆ (M.extend (Rt.order 0) hH₀).carrier :=
        fun x hx ↦ projImage_ext_sub (hasProjection_treeProdFst
          (proj0_cast T.toStrongThetaTower 0) hπn hlev) hH₀ (by
          change x ∈ genericExtension _ _ _ at hx ⊢
          rwa [projImage_treeProdFst_eq_treeFst _ hπn hlev hH₀])
      let W₀ := (M.extend (Rt.order 0) hH₀).carrier
      obtain ⟨f_read, hfM₀, hfF₀, hfEv₀, hfRead⟩ := T.read_tab n hn (treeFst H₀) hG₀
      have hcb₀ : codeBase.{u} (zfNat n) ∈ (M.extend (T.order 0) hG₀).carrier :=
        cbMem_rtab _ n
      have hcbW₀ : codeBase.{u} (zfNat n) ∈ W₀ := cbMem_rtab W₀ n
      have hpcbW₀ : powersetIn W₀ (codeBase (zfNat n)) ∈ W₀ := powersetIn_mem hcbW₀
      have hH₀_mem : genericSet (Rt.order 0) H₀ ∈ W₀ :=
        genericSet_mem_genericExtension (Rt.order 0) hH₀.toIsFilter
      have hfW₀ : f_read ∈ W₀ := hsub₀ hfM₀
      have hTnP : (T.order n).P ∈ W₀ :=
        hsub₀ (subset_genericExtension _ hG₀.one_mem (T.order n).P_mem)
      have hT0P : (T.order 0).P ∈ W₀ :=
        hsub₀ (subset_genericExtension _ hG₀.one_mem (T.order 0).P_mem)
      have hdef_f : Definable2 W₀ fun pr C ↦
          ∃ p ∈ (T.order n).P, ∃ u ∈ W₀, pr = ZFSet.pair p u ∧
            (((∃ q₀ ∈ (T.order 0).P, ZFSet.pair q₀ u ∈ genericSet (Rt.order 0) H₀) ∧
                C = apply f_read p) ∨
             ((¬ ∃ q₀ ∈ (T.order 0).P, ZFSet.pair q₀ u ∈ genericSet (Rt.order 0) H₀) ∧
                C = emptyCode W₀ n)) := by
        have _ : emptyCode W₀ n ∈ W₀ := emptyCode_mem n
        zfdef [def_app, app_mem]
      obtain ⟨f_read', hf'W₀, hf'F, hf'R⟩ := exists_selector_of_definable
        (hsub₀ (subset_genericExtension _ hG₀.one_mem (Rt.order n).P_mem)) hpcbW₀ hdef_f
        fun pr hpr ↦ by
          obtain ⟨p, hp, u, hu, rfl⟩ := ZFSet.mem_prod.mp hpr
          have huW : u ∈ W₀ := by
            have hpm : ZFSet.pair p u ∈ W₀ :=
              TransitiveModel.trans
                (hsub₀ (subset_genericExtension _ hG₀.one_mem (Rt.order n).P_mem)) hpr
            exact TransitiveModel.trans (TransitiveModel.trans hpm (by
              unfold ZFSet.pair
              exact ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)))
              (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl))
          by_cases huH : ∃ q₀ ∈ (T.order 0).P, ZFSet.pair q₀ u ∈ genericSet (Rt.order 0) H₀
          · obtain ⟨hCM₀, hCsub⟩ := (mem_powersetIn hcb₀).mp (apply_mem_codomain hfF₀ hp)
            exact ⟨apply f_read p, (mem_powersetIn hcbW₀).mpr ⟨hsub₀ hCM₀, hCsub⟩,
              p, hp, u, huW, rfl, .inl ⟨huH, rfl⟩⟩
          · exact ⟨emptyCode W₀ n, (mem_powersetIn hcbW₀).mpr
              ⟨emptyCode_mem n, (hasEval_emptyCode cantorRealsIn_mem hn).1⟩,
              p, hp, u, huW, rfl, .inr ⟨huH, rfl⟩⟩
      refine ⟨f_read', hf'W₀, hf'F, fun pr hpr ↦ ?_, fun H hH hproj pr hpr ↦ ?_⟩
      · obtain ⟨p, hp, u, -, rfl, hcases⟩ := hf'R pr hpr
        rcases hcases with ⟨-, hC⟩ | ⟨-, hC⟩
        · rw [hC]
          obtain ⟨B, hBM₀, hBE⟩ := hfEv₀ p hp
          exact hasEval_cantor_lift hsub₀
            ((mem_powersetIn hcb₀).mp (apply_mem_codomain hfF₀ hp)).1 hBE
            |> fun ⟨B', hB'W₀, hB'E⟩ ↦ ⟨B', hB'W₀, hB'E⟩
        · rw [hC]; exact ⟨∅, empty_mem W₀, hasEval_emptyCode cantorRealsIn_mem hn⟩
      · obtain ⟨p, hp, u, hu, rfl⟩ := ZFSet.mem_prod.mp hpr
        obtain ⟨p', -, u', -, hpe, hcases⟩ := hf'R (ZFSet.pair p u) hpr
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpe
        have hG := treeProd_fst_generic (hπ₀ := proj0_cast T.toStrongThetaTower n)
          (hπn := hπn) (hlev := hlev) hH
        have hW₀W : W₀ ⊆ (M.extend (Rt.order n) hH).carrier := fun x hx ↦ by
          have hHn : IsGeneric (Rt.order (0 + n)) H := by simpa [Nat.zero_add] using hH
          have h' := projImage_ext_sub (Rt.proj 0 n) hHn
            (show x ∈ (M.extend (Rt.order 0) (projImage_generic (Rt.proj 0 n) hHn)).carrier from by
              change x ∈ genericExtension _ _ _ at hx ⊢; rwa [hproj])
          simpa [Nat.zero_add] using h'
        have hGW : (M.extend (T.order n) hG).carrier ⊆ (M.extend (Rt.order n) hH).carrier :=
          fun x hx ↦ projImage_ext_sub (hasProjection_treeProdFst
            (proj0_cast T.toStrongThetaTower n) hπn hlev) hH (by
            change x ∈ genericExtension _ _ _ at hx ⊢
            rwa [projImage_treeProdFst_eq_treeFst _ hπn hlev hH])
        have hc_proj : projImage (T.order 0) (T.forget 0 n) (treeFst H) = treeFst H₀ := by
          have hHn : IsGeneric (Rt.order (0 + n)) H := by simpa [Nat.zero_add] using hH
          have h0c : ∀ x ∈ (T.order (0 + n)).P,
              apply (T.forget 0 0) (apply (T.forget 0 n) x) = apply (T.forget 0 (0 + n)) x := by
            intro x hx
            have h := T.forget_comp 0 0 n x (by simpa [Nat.zero_add] using hx)
            simpa [Nat.zero_add] using h.symm
          have := treeFst_projImage_left (T.proj 0 n)
            (proj0_cast T.toStrongThetaTower (0 + n)) (proj0_cast T.toStrongThetaTower 0)
            h0c hπn hlev hHn
          have hproj_c : projImage (Rt.order 0) (Rt.forget 0 n) H = H₀ := by
            simpa [Nat.zero_add] using hproj
          rw [← this]; exact congrArg treeFst hproj_c
        have hG₀G : (M.extend (T.order 0) hG₀).carrier ⊆ (M.extend (T.order n) hG).carrier :=
          fun x hx ↦ by
            have hGn : IsGeneric (T.order (0 + n)) (treeFst H) := by simpa [Nat.zero_add] using hG
            have h' := projImage_ext_sub (T.proj 0 n) hGn
              (show x ∈ (M.extend (T.order 0) (projImage_generic (T.proj 0 n) hGn)).carrier from by
                change x ∈ genericExtension _ _ _ at hx ⊢; rwa [hc_proj])
            simpa [Nat.zero_add] using h'
        have hz_eq : val H (Rt.z_name n) = val (treeFst H) (T.z_name n) := by
          have h := val_pullName
            (P := treeProdPoset (T.order n) (T.order 0) (T.forget 0 n) π_name
              (proj0_cast T.toStrongThetaTower n) hπn hlev)
            (P₀ := T.order n)
            (g₀ := treeProdFstGraph (T.order n) (T.order 0) (T.forget 0 n) π_name
              (proj0_cast T.toStrongThetaTower n) hπn hlev) hH (T.z_isName n).isName
          rw [projImage_treeProdFst_eq_treeFst _ hπn hlev hH] at h
          exact h
        rcases hcases with ⟨huH, hC⟩ | ⟨hnuH, hC⟩
        · obtain ⟨q₀, hq₀, hq₀g⟩ := huH
          have hq₀u : ZFSet.pair q₀ u ∈ H₀ := (mem_genericSet hH₀.subset).mp hq₀g
          have hpu_iff : ZFSet.pair p u ∈ H ↔ p ∈ treeFst H := by
            refine ⟨fun hm ↦ ⟨u, hm⟩, fun ⟨v, hv⟩ ↦ ?_⟩
            have hq₀u_img : ZFSet.pair q₀ u ∈ projImage (Rt.order 0) (Rt.forget 0 n) H :=
              hproj.symm ▸ hq₀u
            obtain ⟨-, pr', hpr'H, hpr'le⟩ := hq₀u_img
            obtain ⟨p₁, hp₁, u₁, hu₁, rfl⟩ := ZFSet.mem_prod.mp (hH.subset hpr'H)
            have h0c : ∀ x ∈ (T.order (0 + n)).P,
                apply (T.forget 0 0) (apply (T.forget 0 n) x) = apply (T.forget 0 (0 + n)) x := by
              intro x hx
              have h := T.forget_comp 0 0 n x (by simpa [Nat.zero_add] using hx)
              simpa [Nat.zero_add] using h.symm
            have hLn := hasProjection_treeProd_left (T.proj 0 n)
              (proj0_cast T.toStrongThetaTower (0 + n)) (proj0_cast T.toStrongThetaTower 0)
              h0c hπn hlev
            have hp₁_0n : p₁ ∈ (T.order (0 + n)).P := by simpa [Nat.zero_add] using hp₁
            have hpr₁_0n : ZFSet.pair p₁ u₁ ∈
                (treeProdPoset (T.order (0 + n)) (T.order 0) (T.forget 0 (0 + n)) π_name
                  (proj0_cast T.toStrongThetaTower (0 + n)) hπn hlev).P :=
              mem_treeProd_iff.mpr ⟨hp₁_0n, hu₁⟩
            have happ := apply_eq_of_mem (isFunction_of_isFunc hLn.func)
              (Filling.pair_mem_pairSep.mpr
                ⟨hpr₁_0n, mem_treeProd_iff.mpr ⟨apply_mem_codomain (T.proj 0 n).func hp₁_0n, hu₁⟩,
                 p₁, hp₁_0n, u₁, hu₁, rfl, rfl⟩)
            have hpr₁_le' : (Rt.order 0).Le (ZFSet.pair (apply (T.forget 0 n) p₁) u₁)
                (ZFSet.pair q₀ u) := by
              change (Rt.order 0).Le (apply (treeProdLeftGraph (T.order 0) (T.order (0 + n))
                (T.order 0) (T.forget 0 n) (T.forget 0 (0 + n)) (T.forget 0 0) π_name
                _ _ hπn hlev) (ZFSet.pair p₁ u₁)) (ZFSet.pair q₀ u) at hpr'le
              rwa [happ] at hpr'le
            obtain ⟨w, hwH, hw1, hw2⟩ := hH.directed hv hpr'H
            obtain ⟨r, hr, s, hs, rfl⟩ := ZFSet.mem_prod.mp (hH.subset hwH)
            have hle1 := (treeProd_le_iff (hπ₀ := proj0_cast T.toStrongThetaTower n)
              (hπn := hπn) (hlev := hlev).mp hw1).2.2.2.2
            have hle2 := (treeProd_le_iff (hπ₀ := proj0_cast T.toStrongThetaTower n)
              (hπn := hπn) (hlev := hlev).mp hw2).2.2.2.2
            exact hH.upward hwH hpr
              (treeProd_le_iff (hπ₀ := proj0_cast T.toStrongThetaTower n)
                (hπn := hπn) (hlev := hlev).mpr ⟨hr, hs, hp, hu, hle1.1,
                treeNodeLe_trans hπn hlev
                  (apply_mem_codomain (proj0_cast T.toStrongThetaTower n).func hr)
                  ((T.order 0).le_refl _
                    (apply_mem_codomain (proj0_cast T.toStrongThetaTower n).func hr))
                  ((proj0_cast T.toStrongThetaTower n).mono r hr p₁ hp₁ hle2.1)
                  hle2.2 (by
                    have h := (treeProd_le_iff (hπ₀ := proj0_cast T.toStrongThetaTower 0)
                      (hπn := hπn) (hlev := hlev).mp hpr₁_le').2.2.2.2.2
                    rwa [T.forget_add_zero 0 _
                      (apply_mem_codomain (proj0_cast T.toStrongThetaTower n).func hp₁)] at h)⟩)
          rw [hC, hpu_iff, hfRead (treeFst H) hG hc_proj p hp, hz_eq]
          have hCM₀ := ((mem_powersetIn hcb₀).mp (apply_mem_codomain hfF₀ hp)).1
          obtain ⟨AG, hAG, hevG⟩ := hasEval_cantor_lift hG₀G hCM₀ (hfEv₀ p hp).choose_spec.2
          obtain ⟨AH, hAH, hevH⟩ :=
            hasEval_cantor_lift (hG₀G.trans hGW) hCM₀ (hfEv₀ p hp).choose_spec.2
          exact evalCodeOn_abs hGW (T.z_mem_tuples n (treeFst H) hG) ⟨AG, hAG, hevG⟩ ⟨AH, hAH, hevH⟩
        · rw [hC, evalCodeOn_iff_of_hasEval (hasEval_emptyCode_of_sub hW₀W hn)]
          refine ⟨fun hmem ↦ ?_, fun h ↦ (ZFSet.notMem_empty _ h).elim⟩
          have hLn := hasProjection_treeProd_left (T.proj 0 n)
            (proj0_cast T.toStrongThetaTower (0 + n)) (proj0_cast T.toStrongThetaTower 0)
            (fun x hx ↦ by
              have h := T.forget_comp 0 0 n x (by simpa [Nat.zero_add] using hx)
              simpa [Nat.zero_add] using h.symm) hπn hlev
          have hp_0n : p ∈ (T.order (0 + n)).P := by simpa [Nat.zero_add] using hp
          have hpr_0n : ZFSet.pair p u ∈ (treeProdPoset (T.order (0 + n)) (T.order 0)
              (T.forget 0 (0 + n)) π_name (proj0_cast T.toStrongThetaTower (0 + n)) hπn hlev).P :=
            mem_treeProd_iff.mpr ⟨hp_0n, hu⟩
          have happ := apply_eq_of_mem (isFunction_of_isFunc hLn.func)
            (Filling.pair_mem_pairSep.mpr
              ⟨hpr_0n, mem_treeProd_iff.mpr ⟨apply_mem_codomain (T.proj 0 n).func hp_0n, hu⟩,
               p, hp_0n, u, hu, rfl, rfl⟩)
          have hmem₀ : ZFSet.pair (apply (T.forget 0 n) p) u ∈ H₀ := by
            rw [← hproj]
            have hmemP : ZFSet.pair (apply (T.forget 0 n) p) u ∈ (Rt.order 0).P :=
              mem_treeProd_iff (hπ₀ := proj0_cast T.toStrongThetaTower 0)
                (hπn := hπn) (hlev := hlev).mpr
                ⟨apply_mem_codomain (T.proj 0 n).func hp_0n, hu⟩
            exact ⟨hmemP, ZFSet.pair p u, hmem, by
              change (Rt.order 0).Le (apply (treeProdLeftGraph (T.order 0) (T.order (0 + n))
                (T.order 0) (T.forget 0 n) (T.forget 0 (0 + n)) (T.forget 0 0) π_name
                _ _ hπn hlev) (ZFSet.pair p u)) _
              rw [happ]; exact (Rt.order 0).le_refl _ hmemP⟩
          exact (hnuH ⟨_, apply_mem_codomain (T.proj 0 n).func hp_0n,
            (mem_genericSet hH₀.subset).mpr hmem₀⟩).elim }

/-! ### 5. Case 2 `C_l ↾ B` shift: `ReadTableTower.shift_borel` -/

set_option linter.longDeclaration false in
/-- Shift a `ReadTableTower M X` across a Case 2 `C_l ↾ B` step below any
condition `q₀ ∈ (T.order l).P`, using the explicit definable `substFirstCode`. -/
@[nolint defsWithUnderscore]
def ReadTableTower.shift_borel (T : ReadTableTower M X) (l : ℕ)
    {q₀ : ZFSet.{u}} (hq₀ : q₀ ∈ (T.order l).P) : ReadTableTower M X :=
  let Rs := ReadTupleTower.shift_borel T.toReadTupleTower l hq₀
  { toReadTupleTower := Rs
    read_tab := by
      intro n hn G₀ hG₀
      obtain ⟨hG₀', -, hM₀⟩ := below_to_generic (P := T.order (l + 0))
        (hB := T.embed_mem l 0 q₀ hq₀) hG₀
      have hG₀_l : IsGeneric (T.order l) (projImage (T.order l) (T.forget l 0)
          (upwardBelow (T.order (l + 0)) G₀)) :=
        projImage_generic (T.proj l 0) hG₀'
      have hG₀_0 : IsGeneric (T.order 0) (projImage (T.order 0) (T.forget 0 (l + 0))
          (upwardBelow (T.order (l + 0)) G₀)) :=
        projImage_generic (T.proj 0 (l + 0)) (by simpa [Nat.zero_add] using hG₀')
      obtain ⟨f_read, hfM₀, hfF₀, hfEv₀, hfRead⟩ := T.read_tab (l + n) (by omega) _ hG₀_0
      have hsub₀ : (M.extend (T.order 0) hG₀_0).carrier ⊆ (M.extend (Rs.order 0) hG₀).carrier := by
        intro x hx
        have hM₀' : (M.extend (Rs.order 0) hG₀).carrier =
            (M.extend (T.order (l + 0)) hG₀').carrier := hM₀
        rw [hM₀']
        have hG₀'c : IsGeneric (T.order (0 + (l + 0))) (upwardBelow (T.order (l + 0)) G₀) := by
          simpa [Nat.zero_add] using hG₀'
        have hx' := projImage_ext_sub (T.proj 0 (l + 0)) hG₀'c hx
        have hcast : ∀ {a b : ℕ} (h : a = b) (hb : IsGeneric (T.order a)
            (upwardBelow (T.order (l + 0)) G₀)),
            (M.extend (T.order a) hb).carrier = (M.extend (T.order b) (h ▸ hb)).carrier := by
          intro a b h hb; subst h; rfl
        exact hcast (Nat.zero_add (l + 0)) hG₀'c ▸ hx'
      let W₀ := (M.extend (Rs.order 0) hG₀).carrier
      let Gl := projImage (T.order l) (T.forget l 0) (upwardBelow (T.order (l + 0)) G₀)
      let z_l := val Gl (T.z_name l)
      have hzl_M : z_l ∈ tuples W₀ (cantorRealsIn W₀) (zfNat l) := by
        have h := T.z_mem_tuples l Gl hG₀_l
        have hsub_l : (M.extend (T.order l) hG₀_l).carrier ⊆ W₀ := fun x hx ↦ by
          change x ∈ (M.extend (Rs.order 0) hG₀).carrier
          have hM₀' : (M.extend (Rs.order 0) hG₀).carrier =
              (M.extend (T.order (l + 0)) hG₀').carrier := hM₀
          rw [hM₀']; exact projImage_ext_sub (T.proj l 0) hG₀' hx
        exact cantor_tuples_sub hsub_l l h
      have hzl_W₀ : z_l ∈ W₀ := TransitiveModel.trans
        (tuples_mem _ cantorRealsIn_mem _ (TransitiveModel.trans omega_mem (zfNat_mem_omega l)))
        hzl_M
      have hcb₀ : codeBase.{u} (zfNat (l + n)) ∈ (M.extend (T.order 0) hG₀_0).carrier :=
        cbMem_rtab _ (l + n)
      have hcbW₀ : codeBase.{u} (zfNat n) ∈ W₀ := cbMem_rtab W₀ n
      have hpcbW₀ : powersetIn W₀ (codeBase (zfNat n)) ∈ W₀ := powersetIn_mem hcbW₀
      have hdef_sub := def_eq_substFirstCode (V := W₀) l n hzl_W₀
      have hdef_p : Definable2 W₀ fun p C' ↦
          ∃ C ∈ W₀, C = apply f_read p ∧ C' = substFirstCode l n z_l C := by
        have _ := hsub₀ hfM₀
        zfdef [def_app, app_mem, hdef_sub]
      have hp_mem : (Rs.order n).P ∈ W₀ :=
        hsub₀ (subset_genericExtension _ hG₀_0.one_mem (Rs.order n).P_mem)
      obtain ⟨f_read', hf'W₀, hf'F, hf'R⟩ := exists_selector_of_definable hp_mem hpcbW₀ hdef_p
        fun p hp ↦ by
          have hp_sep : p ∈ (T.order (l + n)).P ∧ (T.order (l + n)).Le p (T.embed l n q₀) :=
            ZFSet.mem_sep.mp (by
              change p ∈ ZFSet.sep (fun r ↦ (T.order (l + n)).Le r _) _ at hp; exact hp)
          have hCM₀ := ((mem_powersetIn hcb₀).mp (apply_mem_codomain hfF₀ hp_sep.1)).1
          obtain ⟨A, -, hAE⟩ := hfEv₀ p hp_sep.1
          obtain ⟨AW, -, hAEW⟩ := hasEval_cantor_lift hsub₀ hCM₀ hAE
          obtain ⟨hC'm, hC'sub, -, -⟩ := hasEval_substFirstCode hn (hsub₀ hCM₀) hzl_M hAEW
          exact ⟨substFirstCode l n z_l (apply f_read p), (mem_powersetIn hcbW₀).mpr ⟨hC'm, hC'sub⟩,
            apply f_read p, hsub₀ hCM₀, rfl, rfl⟩
      refine ⟨f_read', hf'W₀, hf'F, fun p hp ↦ ?_, fun G₁ hG₁ hproj p hp ↦ ?_⟩
      · obtain ⟨_, _, rfl, hC'eq⟩ := hf'R p hp
        have hp_sep : p ∈ (T.order (l + n)).P ∧ (T.order (l + n)).Le p (T.embed l n q₀) :=
          ZFSet.mem_sep.mp (by
            change p ∈ ZFSet.sep (fun r ↦ (T.order (l + n)).Le r _) _ at hp; exact hp)
        have hCM₀ := ((mem_powersetIn hcb₀).mp (apply_mem_codomain hfF₀ hp_sep.1)).1
        obtain ⟨A, -, hAE⟩ := hfEv₀ p hp_sep.1
        obtain ⟨AW, -, hAEW⟩ := hasEval_cantor_lift hsub₀ hCM₀ hAE
        rw [hC'eq]
        exact (hasEval_substFirstCode hn (hsub₀ hCM₀) hzl_M hAEW).2.2.1
      · obtain ⟨_, _, rfl, hC'eq⟩ := hf'R p hp
        rw [hC'eq]
        obtain ⟨hG₁', -, hM₁⟩ := below_to_generic (P := T.order (l + n))
          (hB := T.embed_mem l n q₀ hq₀) hG₁
        have hp_sep : p ∈ (T.order (l + n)).P ∧ (T.order (l + n)).Le p (T.embed l n q₀) :=
          ZFSet.mem_sep.mp (by
            change p ∈ ZFSet.sep (fun r ↦ (T.order (l + n)).Le r _) _ at hp; exact hp)
        have hW₀W₁ : W₀ ⊆ (M.extend (Rs.order n) hG₁).carrier := fun x hx ↦ by
          have hG₁n : IsGeneric (Rs.order (0 + n)) G₁ := by simpa [Nat.zero_add] using hG₁
          have h' := projImage_ext_sub (Rs.proj 0 n) hG₁n
            (show x ∈ (M.extend (Rs.order 0) (projImage_generic (Rs.proj 0 n) hG₁n)).carrier from by
              change x ∈ genericExtension _ _ _ at hx ⊢; rwa [hproj])
          simpa [Nat.zero_add] using h'
        have hG₁_0n : IsGeneric (Rs.order (0 + n)) G₁ := by simpa [Nat.zero_add] using hG₁
        have hproj_l : projImage (T.order l) (T.forget l n) (upwardBelow (T.order (l + n)) G₁) =
            upwardBelow (T.order l) G₀ := by
          have h1 := shift_borel_projImage T.toTupleTower l 0 n hq₀ hG₁_0n
          change projImage (T.order (l + 0)) (T.forget (l + 0) n)
              (upwardBelow (T.order ((l + 0) + n)) G₁) =
            upwardBelow (T.order (l + 0)) (projImage (Rs.order 0) (Rs.forget 0 n) G₁) at h1
          exact h1.trans (congrArg (upwardBelow (T.order l)) hproj)
        have hGl_eq : projImage (T.order l) (T.forget l 0) (upwardBelow (T.order (l + 0)) G₀) =
            upwardBelow (T.order l) G₀ := by
          ext x; constructor
          · rintro ⟨hxP, q, hq, hqle⟩
            rw [T.forget_add_zero l q (hG₀'.subset hq)] at hqle
            exact hG₀'.upward hq hxP hqle
          · intro hx
            exact ⟨hG₀'.subset hx, x, hx, by
              rw [T.forget_add_zero l x (hG₀'.subset hx)]
              exact (T.order l).le_refl x (hG₀'.subset hx)⟩
        have hproj_0 : projImage (T.order 0) (T.forget 0 (l + n))
            (upwardBelow (T.order (l + n)) G₁) =
            projImage (T.order 0) (T.forget 0 (l + 0)) (upwardBelow (T.order (l + 0)) G₀) := by
          have h0_c : ∀ {m : ℕ} (H : Set ZFSet.{u}) (hH : IsGeneric (T.order (l + m)) H),
              projImage (T.order 0) (T.forget 0 (l + m)) H =
                projImage (T.order 0) (T.forget 0 l) (projImage (T.order l) (T.forget l m) H) := by
            intro m H hH
            ext x; constructor
            · rintro ⟨hxP, q, hqH, hqle⟩
              have hq_0 := T.forget_comp 0 l m q (by simpa [Nat.zero_add] using hH.subset hqH)
              have h0_l : HasProjection (T.order 0) (T.order l) (T.forget 0 l) :=
                by simpa [Nat.zero_add] using T.proj 0 l
              have hql : apply (T.forget l m) q ∈ (T.order l).P :=
                apply_mem_codomain (T.proj l m).func (hH.subset hqH)
              refine ⟨hxP, apply (T.forget l m) q,
                ⟨hql, q, hqH, (T.order l).le_refl _ hql⟩, ?_⟩
              rw [Nat.zero_add] at hq_0; rwa [← hq_0]
            · rintro ⟨hxP, q, ⟨hqP, q₁, hq₁H, hq₁le⟩, hqle⟩
              have hq_0 := T.forget_comp 0 l m q₁ (by simpa [Nat.zero_add] using hH.subset hq₁H)
              have h0_l : HasProjection (T.order 0) (T.order l) (T.forget 0 l) :=
                by simpa [Nat.zero_add] using T.proj 0 l
              have hq₁l : apply (T.forget l m) q₁ ∈ (T.order l).P :=
                apply_mem_codomain (T.proj l m).func (hH.subset hq₁H)
              rw [Nat.zero_add] at hq_0
              exact ⟨hxP, q₁, hq₁H, (hq_0.symm ▸ h0_l.mono _ hq₁l q hqP hq₁le).trans hqle⟩
          rw [h0_c _ hG₁', hproj_l]
          have h0_l0 := h0_c (upwardBelow (T.order (l + 0)) G₀) hG₀'
          rw [h0_l0, hGl_eq]
        have hmem_iff : p ∈ G₁ ↔ p ∈ upwardBelow (T.order (l + n)) G₁ := by
          constructor
          · intro h; exact ⟨hp_sep.1, p, h, (T.order (l + n)).le_refl p hp_sep.1⟩
          · rintro ⟨_, c, hc, hcp⟩
            have hcP := hG₁.subset hc
            have hc_sep := ZFSet.mem_sep.mp (by
              change c ∈ ZFSet.sep (fun r ↦ (T.order (l + n)).Le r _) _ at hcP; exact hcP)
            exact hG₁.upward hc hp
              (belowPoset_le (hB := T.embed_mem l n q₀ hq₀).mpr ⟨hcp, hc_sep.2, hp_sep.2⟩)
        have hz_eq : val (upwardBelow (T.order (l + n)) G₁) (T.z_name (l + n)) =
            concatTuple l n z_l (val G₁ (Rs.z_name n)) := by
          have hdrop_l : dropLast l (val (upwardBelow (T.order (l + n)) G₁) (T.z_name (l + n))) =
              z_l := by
            rw [T.z_dropLast l n _ hG₁', hproj_l]
            change val (upwardBelow (T.order l) G₀) (T.z_name l) =
              val (projImage (T.order l) (T.forget l 0) (upwardBelow (T.order (l + 0)) G₀))
                (T.z_name l)
            rw [hGl_eq]
          have hdrop_r : dropFirst l n (val (upwardBelow (T.order (l + n)) G₁) (T.z_name (l + n))) =
              val G₁ (Rs.z_name n) :=
            (val_dropFirstBelowName (T.order (l + n)) (T.embed_mem l n q₀ hq₀)
              hG₁ (T.z_isName (l + n)) hG₁' (T.z_mem_tuples (l + n) _ hG₁')).symm
          have htf := (mem_tuples cantorRealsIn_mem (zfNat_mem_omega (l + n))).mp
            (T.z_mem_tuples (l + n) _ hG₁')
          have hcf := (mem_tuples cantorRealsIn_mem (zfNat_mem_omega (l + n))).mp
            (concatTuple_mem_cantor (cantor_tuples_sub hW₀W₁ l hzl_M) (Rs.z_mem_tuples n G₁ hG₁))
          refine func_ext htf hcf fun i hi ↦ ?_
          obtain ⟨j, rfl⟩ := index_cases hi
          by_cases hj : j.val < l
          · rw [apply_concatTuple_lt' hj, ← hdrop_l, apply_dropLast htf (zfNat_mem_iff.mpr hj)]
          · have heq_j : j.val = l + (j.val - l) := by omega
            rw [heq_j, apply_concatTuple_add' (by omega), ← hdrop_r,
              apply_dropFirst (l := l) (n := n) (i := ⟨j.val - l, by omega⟩)]
        have hCM₀ := ((mem_powersetIn hcb₀).mp (apply_mem_codomain hfF₀ hp_sep.1)).1
        obtain ⟨A, -, hAE⟩ := hfEv₀ p hp_sep.1
        obtain ⟨AW, -, hAEW⟩ := hasEval_cantor_lift hsub₀ hCM₀ hAE
        have hiff := (hasEval_substFirstCode hn (hsub₀ hCM₀) hzl_M hAEW).2.2.2
          (M.extend (Rs.order n) hG₁).carrier hW₀W₁ _ (Rs.z_mem_tuples n G₁ hG₁)
        rw [hmem_iff, hfRead _ hG₁' hproj_0 p hp_sep.1]
        have htr : ∀ (V₁ V₂ : Set ZFSet.{u}) [TransitiveModel V₁] [TransitiveModel V₂],
            V₁ = V₂ → ∀ C x, evalCodeOn V₁ (l + n) C x ↔ evalCodeOn V₂ (l + n) C x := by
          intro V₁ V₂ _ _ he; subst he; intros; exact Iff.rfl
        have hM₁' : (M.extend (Rs.order n) hG₁).carrier =
            (M.extend (T.order (l + n)) hG₁').carrier := hM₁
        rw [← htr _ _ hM₁', hz_eq, ← hiff] }

end TopologyByExample.Forcing.CaptureTheta
