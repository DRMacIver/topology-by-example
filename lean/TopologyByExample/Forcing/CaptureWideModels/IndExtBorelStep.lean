/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.IndExtBorelExt
public import TopologyByExample.Forcing.CaptureWideModels.IndExtBorelRead
public import TopologyByExample.Forcing.CaptureWideModels.IndExtBorelTowerMain
public import TopologyByExample.Forcing.CaptureWideModels.IndExtBorelTraces
public import TopologyByExample.Forcing.CaptureWideModels.IndExtFanMain
public import TopologyByExample.Forcing.CaptureWideModels.IndExtBorelCodeRec
public import TopologyByExample.Forcing.CaptureWideModels.BorelChoice
public import TopologyByExample.Forcing.CaptureBorelStep.CodeComplete
public import TopologyByExample.Forcing.CaptureTheta.DetCodeRect
public import TopologyByExample.Forcing.CaptureTheta.FanReadLift
public import TopologyByExample.Forcing.CaptureTheta.FanStepCodePos
public import TopologyByExample.Forcing.CaptureTheta.BoolEval
public import TopologyByExample.Forcing.CaptureFinal.FinalCutHelpers

/-!
# Case 2 Borel-cone (`C_l ↾ B`) successor step `IndExtState.step_borel`

Completes the Case 2 Borel-cone successor step on `IndExtState`:

1. `readMatches_both_forall_of_tower`: produces a single `P₀`-name `C_name ∈ N`
   reading `q ∈ (S.iters (0 + n)).poset.P ∩ N` uniformly for all `N`-generic
   filters `G_x` matching `x` and extending `G₀ ∩ N`, as well as all full
   generic extensions `G₁` projecting to `G₀`.
2. `elemExtAt_of_towerRO_hasPosExt`: proves `ElemExtAt` for any stage `S'`
   equipped with `R' : TowerRO S'`, `HasPosExt`, `Sections`, and `hpow_P0'`,
   using `readMatches_both_forall_of_tower`, `positive_fiber_borel_of_ext`,
   `elemSubmodel_W0`, `genericSubmodel_inter_HTheta`, `indGenAt_borel_step`,
   `extendsElem_of_elemUnique`, `R'.code_pos_mem_quotient`, and
   `R'.code_nonpos_false`.
3. `hasIndExt_borel_step`: combines `indGenAt_borel_step` and
   `elemExtAt_of_towerRO_hasPosExt` (with `V₀' = ∅`).
4. `IndExtState.step_borel`: assembles `towerRO_case2_borel_step`,
   `hasPosExt_borel_step'` (with `hread` internalized and `hccc` discharged via
   `BorelConeName.poset_ccc`), `sections_borel_step'` (`hread` internalized),
   `localizes_borel_step` (with `hloc_cone` matching `step_fan`'s `hlists`),
   and `hasIndExt_borel_step`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CaptureVertices CaptureTraces CaptureStart CapturePatterns
open CaptureWide CaptureIteration CaptureIteration.Plan CaptureTheta CaptureFan
open CaptureBorelStep TagPartition CreatureQSet CaptureTheta
open Tools (HThetaFormula HThetaTerm elem_witness_of_HTheta elem_sep_mem_of_HTheta_def
  envOfList_mem_N)

variable {s : WideSource.{u}} {c : Construction s.ground.carrier}
  {P_tag : TagPartition s.middle} {δ θ : ZFSet.{u}}

/-! ### 1. Regularity, `H(θ)` membership, and Cantor-code helpers -/

private theorem isCountableIn_mono_st {W W' : Set ZFSet.{u}} (hWW' : W ⊆ W') {A : ZFSet.{u}}
    (h : IsCountableIn W A) : IsCountableIn W' A :=
  let ⟨f, hfm, hff, hfs⟩ := h; ⟨f, hWW' hfm, hff, hfs⟩

private theorem zfNat_subset_omega_st (n : ℕ) : zfNat.{u} n ⊆ ZFSet.omega.{u} := fun _ h ↦ by
  obtain ⟨m, rfl⟩ := index_cases h; exact zfNat_mem_omega m.val

private theorem tuples_eq_of_sub_ext_st {M W : Set ZFSet.{u}} [TransitiveModel M]
    [TransitiveModel W] (hMW : M ⊆ W) {X : ZFSet.{u}} (hXM : X ∈ M) (k : ℕ) :
    tuples W X (zfNat k) = tuples M X (zfNat k) :=
  ZFSet.ext fun t ↦ by
    rw [mem_tuples (hMW hXM) (zfNat_mem_omega k), mem_tuples hXM (zfNat_mem_omega k)]

private theorem distinct_concatTuple_st {n k : ℕ} {x y : ZFSet.{u}}
    (hx : Distinct (zfNat n) x) (hy : Distinct (zfNat k) y)
    (hxy : ∀ i ∈ zfNat n, ∀ j ∈ zfNat k, apply x i ≠ apply y j) :
    Distinct (zfNat (n + k)) (concatTuple n k x y) := by
  intro i hi j hj heq
  obtain ⟨a, rfl⟩ := index_cases hi
  obtain ⟨b, rfl⟩ := index_cases hj
  by_cases ha : a.val < n <;> by_cases hb : b.val < n
  · rw [apply_concatTuple_lt' ha, apply_concatTuple_lt' hb] at heq
    exact hx _ (zfNat_mem_iff.mpr ha) _ (zfNat_mem_iff.mpr hb) heq
  · have hb' : b.val - n < k := by omega
    rw [apply_concatTuple_lt' ha,
      show b.val = n + (b.val - n) by omega, apply_concatTuple_add' hb'] at heq
    exact (hxy _ (zfNat_mem_iff.mpr ha) _ (zfNat_mem_iff.mpr hb') heq).elim
  · have ha' : a.val - n < k := by omega
    rw [show a.val = n + (a.val - n) by omega, apply_concatTuple_add' ha',
      apply_concatTuple_lt' hb] at heq
    exact (hxy _ (zfNat_mem_iff.mpr hb) _ (zfNat_mem_iff.mpr ha') heq.symm).elim
  · have ha' : a.val - n < k := by omega
    have hb' : b.val - n < k := by omega
    rw [show a.val = n + (a.val - n) by omega, apply_concatTuple_add' ha',
      show b.val = n + (b.val - n) by omega, apply_concatTuple_add' hb'] at heq
    have := zfNat_injective (hy _ (zfNat_mem_iff.mpr ha') _ (zfNat_mem_iff.mpr hb') heq)
    exact congrArg zfNat (by omega)

private theorem avoids_concatTuple_st {n k : ℕ} {x y N : ZFSet.{u}}
    (hxN : CaptureVertices.Avoids (zfNat n) x N)
    (hyN : CaptureVertices.Avoids (zfNat k) y N) :
    CaptureVertices.Avoids (zfNat (n + k)) (concatTuple n k x y) N := by
  intro i hi; obtain ⟨i', rfl⟩ := index_cases hi
  by_cases h1 : i'.val < n
  · rw [apply_concatTuple_lt' h1]; exact hxN _ (zfNat_mem_iff.mpr h1)
  · have h2 : i'.val - n < k := by omega
    rw [show i'.val = n + (i'.val - n) by omega, apply_concatTuple_add' h2]
    exact hyN _ (zfNat_mem_iff.mpr h2)

private theorem elemSubmodel_succ_mem_st {M : Set ZFSet.{u}} [TransitiveModel M]
    {θ N a : ZFSet.{u}} (hθM : θ ∈ M) (hθReg : IsRegularCardinalIn M θ)
    (hωθ : ZFSet.omega.{u} ∈ θ) (hEl : IsElemSubmodel (heredCardLtIn M θ) N)
    (haN : a ∈ N) : insert a a ∈ N :=
  elemSubmodel_insert_mem hθM hθReg hωθ hEl haN haN

private theorem projImage_roFilter_eq_emb_st {M : CTM.{u}} {Q P : ForcingPoset M.carrier}
    (i : CompleteEmbedding Q P) {G : Set ZFSet.{u}} (hG : IsGeneric P G) :
    projImage (roPoset Q) (roProjGraph i) (roFilter P G) = roFilter Q (i.preimage G) := by
  ext A; constructor
  · rintro ⟨hA, B, hBG, hle⟩
    have hB : B ∈ roCarrier P := (ro_generic_of hG).1.subset hBG
    rw [roProjGraph_apply i hB] at hle
    obtain ⟨_, p, hpG, hpB⟩ := hBG
    have hpP := hG.subset hpG
    let D := ZFSet.sep (fun q ↦ (∀ q' ∈ Q.P, Q.Le q' q → P.Compat (apply i.fn q') p) ∨
      P.Incompat (apply i.fn q) p) Q.P
    have hDm : D ∈ M.carrier := sep_mem_of_definable (by
      have _ := Q.P_mem; have _ := Q.le_mem; have _ := P.P_mem; have _ := P.le_mem
      have _ := i.fn_mem; have _ : p ∈ M.carrier := TransitiveModel.trans P.P_mem hpP
      have hcd : Definable1 M.carrier fun q' ↦ P.Compat (apply i.fn q') p := by
        have hd : Definable1 M.carrier fun q' ↦
            ∃ v ∈ P.P, v = apply i.fn q' ∧
              ∃ z ∈ P.P, ZFSet.pair z v ∈ P.le ∧ ZFSet.pair z p ∈ P.le := by
          zfdef [def_app, app_mem]
        exact hd.of_iff fun _ _ ↦
          ⟨fun ⟨_, _, he, z, hz, h1, h2⟩ ↦ ⟨z, hz, he ▸ h1, h2⟩,
           fun ⟨z, hz, h1, h2⟩ ↦ ⟨_, h1.mem_right, rfl, z, hz, h1, h2⟩⟩
      unfold ForcingPoset.Le ForcingPoset.Incompat
      zfdef [hcd]) Q.P_mem
    have hDd : Q.IsDense D := fun q hq ↦ by
      by_cases hc : P.Compat (apply i.fn q) p
      · obtain ⟨w, hwP, hwq, hwp⟩ := hc
        obtain ⟨q₀, hq₀Q, hred⟩ := i.reduction w hwP
        obtain ⟨z₀, hz₀P, hz₀0, hz₀w⟩ := hred q₀ hq₀Q (Q.le_refl q₀ hq₀Q)
        have hcm : Q.Compat q₀ q := by
          by_contra hinc
          exact i.incompat q₀ hq₀Q q hq hinc ⟨z₀, hz₀P, hz₀0, hz₀w.trans hwq⟩
        obtain ⟨q₁, hq₁Q, hq₁0, hq₁q⟩ := hcm
        refine ⟨q₁, ZFSet.mem_sep.mpr ⟨hq₁Q, .inl fun q' hq' hq'1 ↦ ?_⟩, hq₁q⟩
        obtain ⟨z, hzP, hzq', hzw⟩ := hred q' hq' (hq'1.trans hq₁0)
        exact ⟨z, hzP, hzq', hzw.trans hwp⟩
      · exact ⟨q, ZFSet.mem_sep.mpr ⟨hq, .inr hc⟩, Q.le_refl q hq⟩
    obtain ⟨q, hqG, hqD⟩ := (i.preimage_isGeneric hG).meets_dense D hDm hDd
    have hqR : q ∈ roProjFn i B := by
      rcases (ZFSet.mem_sep.mp hqD).2 with hall | hinc
      · exact (mem_roProjFn i).mpr ⟨hqG.1, fun q' hq' hq'q ↦ ⟨p, hpB, hall q' hq' hq'q⟩⟩
      · obtain ⟨z, hzG, hzq, hzp⟩ := hG.directed hqG.2 hpG
        exact (hinc ⟨z, hG.subset hzG, hzq, hzp⟩).elim
    exact ⟨hA, q, hqG, (roPoset_le.mp hle).2.2 hqR⟩
  · rintro ⟨hA, q, hqG, hqA⟩
    have hiqP := i.apply_mem_P hqG.1
    refine ⟨hA, roElem P (apply i.fn q),
      ⟨roElem_mem_ro P hiqP, apply i.fn q, hqG.2,
        mem_roElem.mpr ⟨hiqP, fun t ht htp ↦ ⟨t, ht, P.le_refl t ht, htp⟩⟩⟩, ?_⟩
    rw [roProjGraph_apply i (roElem_mem_ro P hiqP)]
    refine roPoset_le.mpr ⟨roProjFn_mem_ro i (roElem_mem_ro P hiqP), hA, fun w hw ↦ ?_⟩
    have hmem_ro : w ∈ roElem Q q := by
      obtain ⟨hwQ, hwr⟩ := (mem_roProjFn i).mp hw
      refine mem_roElem.mpr ⟨hwQ, fun w' hw'Q hw'w ↦ ?_⟩
      obtain ⟨b, hb, hcw⟩ := hwr w' hw'Q hw'w
      obtain ⟨z, hzP, hzw', hzb⟩ := hcw
      have hzb' : P.Compat z (apply i.fn q) := by
        obtain ⟨t, ht, h1, h2⟩ := (mem_roElem.mp hb).2 z hzP hzb
        exact ⟨t, ht, h1, h2⟩
      obtain ⟨t, htP, htw', htq⟩ : ∃ t ∈ P.P, P.Le t (apply i.fn w') ∧ P.Le t (apply i.fn q) := by
        obtain ⟨t, ht, h1, h2⟩ := hzb'
        exact ⟨t, ht, h1.trans hzw', h2⟩
      by_contra hnc
      obtain ⟨q₀, hq₀Q, hred⟩ := i.reduction t htP
      obtain ⟨u, huP, hu0, hut⟩ := hred q₀ hq₀Q (Q.le_refl q₀ hq₀Q)
      have hc1 : Q.Compat q₀ w' := by
        by_contra hinc
        exact i.incompat q₀ hq₀Q w' hw'Q hinc ⟨u, huP, hu0, hut.trans htw'⟩
      obtain ⟨q₁, hq₁Q, hq₁0, hq₁w⟩ := hc1
      have hc2 : Q.Compat q₁ q := by
        by_contra hinc
        obtain ⟨v, hvP, hv1, hv0⟩ := hred q₁ hq₁Q hq₁0
        exact i.incompat q₁ hq₁Q q hqG.1 hinc ⟨v, hvP, hv1, hv0.trans htq⟩
      obtain ⟨q₂, hq₂Q, hq₂1, hq₂q⟩ := hc2
      exact hnc ⟨q₂, hq₂Q, hq₂1.trans hq₁w, hq₂q⟩
    exact (mem_roCarrier.mp hA).2.2.2 w (mem_roElem.mp hmem_ro).1 fun w' hw'Q hw'w ↦
      let ⟨t, htQ, htw', htq⟩ := (mem_roElem.mp hmem_ro).2 w' hw'Q hw'w
      ⟨q, hqA, t, htQ, htw', htq⟩

set_option linter.longDeclaration false in
/-- Regularity of `θ` is preserved by ccc forcing. -/
private theorem isRegularCardinalIn_of_ccc_st {M : CTM.{u}} {P : ForcingPoset M.carrier}
    {θ : ZFSet.{u}} (hθM : θ ∈ M.carrier) (hθReg : IsRegularCardinalIn M.carrier θ)
    (hωθ : ZFSet.omega.{u} ∈ θ) (hccc : HasCCC M.carrier P)
    {G : Set ZFSet.{u}} (hG : IsGeneric P G) :
    IsRegularCardinalIn (M.extend P hG).carrier θ := by
  have hθCard := ccc_preserves_cardinals M P hccc hG hθM hθReg.1
  refine ⟨hθCard, hθReg.2.1, fun α hα f hfM hfFunc ↦ ?_⟩
  have hαM : α ∈ M.carrier := TransitiveModel.trans hθM hα
  obtain ⟨F, hFM, hFf, hFdom, hFc, hFmem⟩ := ccc_countable_approx M P hccc hG hαM hθM hfM hfFunc
  classical
  have hord_succ : ∀ γ ∈ θ, insert γ γ ∈ θ := fun γ hγ ↦ by
    have hγo : γ.IsOrdinal := hθReg.1.1.mem hγ
    have hso : (insert γ γ).IsOrdinal := ZFSet.isOrdinal_succ hγo
    rcases ZFSet.IsOrdinal.mem_trichotomous hso hθReg.1.1 with h | he | h
    · exact h
    · exfalso
      have hω_le : ZFSet.omega.{u} ⊆ γ := fun n hn ↦ by
        rcases ZFSet.mem_insert_iff.mp (he ▸ hωθ) with hωγ | hωγ
        · exact hωγ ▸ hn
        · exact (hθReg.1.1.mem hγ).isTransitive _ hωγ hn
      let g := ZFSet.pairSep (fun x y ↦
          (x = γ ∧ y = zfNat 0) ∨
          (x ∈ ZFSet.omega.{u} ∧ y = insert x x) ∨
          (x ≠ γ ∧ x ∉ ZFSet.omega.{u} ∧ y = x)) (insert γ γ) γ
      have hgf : ZFSet.IsFunc (insert γ γ) γ g := ⟨Filling.pairSep_subset, fun x hx ↦ by
        by_cases hxγ : x = γ
        · refine ⟨zfNat 0, Filling.pair_mem_pairSep.mpr
            ⟨hx, hω_le (zfNat_mem_omega 0), .inl ⟨hxγ, rfl⟩⟩, fun y hy ↦ ?_⟩
          obtain ⟨_, _, _, _, he', hd⟩ := ZFSet.mem_pairSep.mp hy
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'
          rcases hd with ⟨_, h⟩ | ⟨hw, _⟩ | ⟨hn', _, _⟩
          · exact h
          · exact (ZFSet.mem_irrefl _ (hxγ ▸ hω_le hw)).elim
          · exact (hn' hxγ).elim
        · have hxγm : x ∈ γ := (ZFSet.mem_insert_iff.mp hx).resolve_left hxγ
          by_cases hxw : x ∈ ZFSet.omega.{u}
          · obtain ⟨k, rfl⟩ := mem_omega_iff.mp hxw
            refine ⟨zfNat (k + 1), Filling.pair_mem_pairSep.mpr
              ⟨hx, hω_le (zfNat_mem_omega (k + 1)), .inr (.inl ⟨hxw, rfl⟩)⟩, fun y hy ↦ ?_⟩
            obtain ⟨_, _, _, _, he', hd⟩ := ZFSet.mem_pairSep.mp hy
            obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'
            rcases hd with ⟨h', _⟩ | ⟨_, h⟩ | ⟨_, hn', _⟩
            · exact (hxγ h').elim
            · exact h
            · exact (hn' hxw).elim
          · refine ⟨x, Filling.pair_mem_pairSep.mpr
              ⟨hx, hxγm, .inr (.inr ⟨hxγ, hxw, rfl⟩)⟩, fun y hy ↦ ?_⟩
            obtain ⟨_, _, _, _, he', hd⟩ := ZFSet.mem_pairSep.mp hy
            obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'
            rcases hd with ⟨h', _⟩ | ⟨hw, _⟩ | ⟨_, _, h⟩
            · exact (hxγ h').elim
            · exact (hxw hw).elim
            · exact h⟩
      have hinj : IsInjection (insert γ γ) γ g := ⟨hgf, fun x1 _ x2 _ y _ h1 h2 ↦ by
        obtain ⟨_, _, _, _, e1, d1⟩ := ZFSet.mem_pairSep.mp h1
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e1
        obtain ⟨_, _, _, _, e2, d2⟩ := ZFSet.mem_pairSep.mp h2
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e2
        rcases d1 with ⟨rfl, rfl⟩ | ⟨hw1, rfl⟩ | ⟨_, hn1, rfl⟩ <;>
        rcases d2 with ⟨rfl, h⟩ | ⟨hw2, h⟩ | ⟨_, hn2, h⟩
        · rfl
        · obtain ⟨k, rfl⟩ := mem_omega_iff.mp hw2
          have : zfNat k ∈ zfNat 0 := by
            change zfNat k ∈ (∅ : ZFSet.{u})
            rw [show (∅ : ZFSet.{u}) = zfNat 0 from rfl, h]
            exact ZFSet.mem_insert_iff.mpr (.inl rfl)
          exact (ZFSet.notMem_empty _ this).elim
        · exact (hn2 (h ▸ zfNat_mem_omega 0)).elim
        · obtain ⟨k, rfl⟩ := mem_omega_iff.mp hw1
          have : zfNat k ∈ zfNat 0 := by
            change zfNat k ∈ (∅ : ZFSet.{u})
            rw [show (∅ : ZFSet.{u}) = zfNat 0 from rfl, h.symm]
            exact ZFSet.mem_insert_iff.mpr (.inl rfl)
          exact (ZFSet.notMem_empty _ this).elim
        · obtain ⟨k1, rfl⟩ := mem_omega_iff.mp hw1
          obtain ⟨k2, rfl⟩ := mem_omega_iff.mp hw2
          have h1 : zfNat.{u} (k1 + 1) = zfNat.{u} (k2 + 1) := h
          exact congrArg zfNat (Nat.succ.inj (zfNat_injective h1))
        · obtain ⟨k, rfl⟩ := mem_omega_iff.mp hw1
          exact (hn2 (h.symm ▸ zfNat_mem_omega (k + 1))).elim
        · exact (hn1 (h.symm ▸ zfNat_mem_omega 0)).elim
        · obtain ⟨k, rfl⟩ := mem_omega_iff.mp hw2
          exact (hn1 (h ▸ zfNat_mem_omega (k + 1))).elim
        · exact h⟩
      have hgm : g ∈ M.carrier := by
        have hsm : insert γ γ ∈ M.carrier := by rw [he]; exact hθM
        have _ := hsm; have _ := TransitiveModel.trans (M := M.carrier) hθM hγ
        have _ := omega_mem (M := M.carrier)
        exact pairSep_mem (by zfdef) hsm (TransitiveModel.trans (M := M.carrier) hθM hγ)
      exact hθReg.1.2 γ hγ ⟨g, hgm, by rwa [he] at hinj⟩
    · exfalso
      rcases ZFSet.mem_insert_iff.mp h with rfl | h'
      · exact ZFSet.mem_irrefl _ hγ
      · exact ZFSet.mem_irrefl _ (hθReg.1.1.isTransitive γ hγ h')
  have hbdd : ∀ x ∈ α, ∃ β ∈ θ, ∀ y ∈ apply F x, y ∈ β := fun x hx ↦ by
    have ⟨hsub, hcnt⟩ := hFc x hx
    by_cases he : apply F x = ∅
    · exact ⟨zfNat 0, hθReg.1.1.isTransitive _ hωθ (zfNat_mem_omega 0),
        fun y hy ↦ by rw [he] at hy; exact (ZFSet.notMem_empty _ hy).elim⟩
    · have hex : ∃ y₀, y₀ ∈ apply F x := by
        by_contra h
        exact he (ZFSet.ext fun y ↦ ⟨fun hy ↦ (h ⟨y, hy⟩).elim,
          fun hy ↦ (ZFSet.notMem_empty _ hy).elim⟩)
      obtain ⟨y₀, hy₀⟩ := hex
      obtain ⟨e, hem, hef, heinj⟩ := hcnt
      let g := ZFSet.pairSep (fun k y ↦
          ZFSet.pair y k ∈ e ∨ ((∀ z ∈ apply F x, ZFSet.pair z k ∉ e) ∧ y = y₀))
        ZFSet.omega.{u} θ
      have hgm : g ∈ M.carrier := by
        have _ := hem; have _ := hθM; have _ := omega_mem (M := M.carrier)
        have hFxm : apply F x ∈ M.carrier := apply_mem hFM (TransitiveModel.trans hαM hx)
        have _ := hFxm
        have _ := TransitiveModel.trans (M := M.carrier) hFxm hy₀
        exact pairSep_mem (by zfdef) omega_mem hθM
      have hgf : ZFSet.IsFunc ZFSet.omega.{u} θ g := ⟨Filling.pairSep_subset, fun k hk ↦ by
        by_cases hhit : ∃ z ∈ apply F x, ZFSet.pair z k ∈ e
        · obtain ⟨z, hzF, hzk⟩ := hhit
          refine ⟨z, Filling.pair_mem_pairSep.mpr ⟨hk, hsub hzF, .inl hzk⟩, fun y hy ↦ ?_⟩
          obtain ⟨_, _, _, _, he', hd⟩ := ZFSet.mem_pairSep.mp hy
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'
          rcases hd with hyk | ⟨hn, _⟩
          · exact heinj y (ZFSet.pair_mem_prod.mp (hef.1 hyk)).1 z hzF k hk hyk hzk
          · exact (hn z hzF hzk).elim
        · have hn : ∀ z ∈ apply F x, ZFSet.pair z k ∉ e := fun z hz h ↦ hhit ⟨z, hz, h⟩
          refine ⟨y₀, Filling.pair_mem_pairSep.mpr ⟨hk, hsub hy₀, .inr ⟨hn, rfl⟩⟩, fun y hy ↦ ?_⟩
          obtain ⟨_, _, _, _, he', hd⟩ := ZFSet.mem_pairSep.mp hy
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'
          rcases hd with hyk | ⟨_, h⟩
          · exact (hn y (ZFSet.pair_mem_prod.mp (hef.1 hyk)).1 hyk).elim
          · exact h⟩
      obtain ⟨β, hβθ, hβ⟩ := hθReg.2.2 ZFSet.omega.{u} hωθ g hgm hgf
      refine ⟨β, hβθ, fun y hy ↦ ?_⟩
      obtain ⟨k, hyk, _⟩ := hef.2 y hy
      have hkw : k ∈ ZFSet.omega.{u} := (ZFSet.pair_mem_prod.mp (hef.1 hyk)).2
      have hgk : apply g k = y := apply_eq_of_mem (isFunction_of_isFunc hgf)
        (Filling.pair_mem_pairSep.mpr ⟨hkw, hsub hy, .inl hyk⟩)
      exact hgk ▸ hβ k hkw
  have hb_ex : ∀ x ∈ α, ZFSet.sUnion (apply F x) ∈ θ := fun x hx ↦ by
    obtain ⟨β, hβθ, hβ⟩ := hbdd x hx
    have hsub : ZFSet.sUnion (apply F x) ⊆ β := fun z hz ↦ by
      obtain ⟨y, hyF, hzy⟩ := ZFSet.mem_sUnion.mp hz
      exact (hθReg.1.1.mem hβθ).isTransitive y (hβ y hyF) hzy
    have hord_u : (ZFSet.sUnion (apply F x)).IsOrdinal :=
      isOrdinal_sUnion fun y hy ↦ hθReg.1.1.mem ((hFc x hx).1 hy)
    rcases ZFSet.IsOrdinal.mem_trichotomous hord_u (hθReg.1.1.mem hβθ) with h | he | h
    · exact hθReg.1.1.isTransitive β hβθ h
    · exact he ▸ hβθ
    · exact (ZFSet.mem_irrefl β (hsub h)).elim
  let b := ZFSet.pairSep (fun x γ ↦ γ = insert (ZFSet.sUnion (apply F x))
      (ZFSet.sUnion (apply F x))) α θ
  have hbm : b ∈ M.carrier := by
    have hdef : Definable2 M.carrier fun x γ ↦
        γ = insert (ZFSet.sUnion (apply F x)) (ZFSet.sUnion (apply F x)) := by
      have _ := hFM
      have h : Definable2 M.carrier fun x γ ↦
          ∃ fx ∈ M.carrier, fx = apply F x ∧
            ∃ u ∈ M.carrier, (∀ z ∈ M.carrier, z ∈ u ↔ ∃ y ∈ fx, z ∈ y) ∧
              ∀ w ∈ M.carrier, w ∈ γ ↔ w = u ∨ w ∈ u := by zfdef [def_app, app_mem]
      exact h.of_iff fun ρ hρ ↦ by
        have hfxm : ∀ x ∈ M.carrier, apply F x ∈ M.carrier := fun x hx ↦
          by_cases (fun _ : x ∈ dom F ↦ apply_mem hFM hx) fun hxd ↦ by
            rw [apply_eq_empty_of_notMem_dom hxd]; exact empty_mem M.carrier
        constructor
        · rintro ⟨fx, _, rfl, u, huM, hu_iff, hγ_iff⟩
          have hu_eq : u = ZFSet.sUnion (apply F (ρ 0)) := ZFSet.ext fun z ↦ by
            by_cases hz : z ∈ M.carrier
            · rw [hu_iff z hz, ZFSet.mem_sUnion]
            · exact ⟨fun h1 ↦ (hz (TransitiveModel.trans huM h1)).elim, fun h1 ↦ by
                obtain ⟨y, hy, hzy⟩ := ZFSet.mem_sUnion.mp h1
                exact (hz (TransitiveModel.trans
                  (TransitiveModel.trans (hfxm _ (hρ 0)) hy) hzy)).elim⟩
          have heq' : ρ 1 = insert u u := ZFSet.ext fun w ↦ by
            by_cases hw : w ∈ M.carrier
            · rw [hγ_iff w hw, ZFSet.mem_insert_iff]
            · exact ⟨fun h1 ↦ (hw (TransitiveModel.trans (hρ 1) h1)).elim, fun h1 ↦ by
                rcases ZFSet.mem_insert_iff.mp h1 with rfl | hw'
                · exact (hw huM).elim
                · exact (hw (TransitiveModel.trans huM hw')).elim⟩
          rw [hu_eq] at heq'; exact heq'
        · intro he
          have hfxM := hfxm _ (hρ 0)
          have huM := sUnion_mem hfxM
          refine ⟨apply F (ρ 0), hfxM, rfl, ZFSet.sUnion (apply F (ρ 0)), huM,
            fun z _ ↦ ZFSet.mem_sUnion, fun w _ ↦ by rw [he, ZFSet.mem_insert_iff]⟩
    exact pairSep_mem hdef hαM hθM
  have hbf : ZFSet.IsFunc α θ b := ⟨Filling.pairSep_subset, fun x hx ↦
    ⟨_, Filling.pair_mem_pairSep.mpr ⟨hx, hord_succ _ (hb_ex x hx), rfl⟩,
      fun y hy ↦ by
        obtain ⟨_, _, _, _, he, hd⟩ := ZFSet.mem_pairSep.mp hy
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he; exact hd⟩⟩
  obtain ⟨β, hβθ, hβ⟩ := hθReg.2.2 α hα b hbm hbf
  refine ⟨β, hβθ, fun x hx ↦ ?_⟩
  have hfx := hFmem x hx
  have hbapp : apply b x = insert (ZFSet.sUnion (apply F x)) (ZFSet.sUnion (apply F x)) :=
    apply_eq_of_mem (isFunction_of_isFunc hbf)
      (Filling.pair_mem_pairSep.mpr ⟨hx, hord_succ _ (hb_ex x hx), rfl⟩)
  have hmem_s : apply f x ∈ insert (ZFSet.sUnion (apply F x)) (ZFSet.sUnion (apply F x)) := by
    by_cases h1 : apply f x = ZFSet.sUnion (apply F x)
    · rw [h1]; exact ZFSet.mem_insert_iff.mpr (.inl rfl)
    · have hsub : apply f x ⊆ ZFSet.sUnion (apply F x) := fun z hz ↦
        ZFSet.mem_sUnion.mpr ⟨apply f x, hfx, hz⟩
      refine ZFSet.mem_insert_iff.mpr (.inr ?_)
      rcases ZFSet.IsOrdinal.mem_trichotomous (hθReg.1.1.mem (apply_mem_codomain hfFunc hx))
        (hθReg.1.1.mem (hb_ex x hx)) with h | he | h
      · exact h
      · exact (h1 he).elim
      · exact (ZFSet.mem_irrefl _ (hsub h)).elim
  exact (hθReg.1.1.mem hβθ).isTransitive (apply b x) (hβ x hx) (hbapp ▸ hmem_s)

/-- `heredCardLtIn M θ ⊆ heredCardLtIn M[G] θ` under ccc forcing. -/
private theorem heredCardLtIn_mono_ccc {M : CTM.{u}} {P : ForcingPoset M.carrier}
    {θ : ZFSet.{u}} (hθM : θ ∈ M.carrier) (hθReg : IsRegularCardinalIn M.carrier θ)
    (hccc : HasCCC M.carrier P) {G : Set ZFSet.{u}} (hG : IsGeneric P G) :
    heredCardLtIn M.carrier θ ⊆ heredCardLtIn (M.extend P hG).carrier θ := by
  have hθCard := ccc_preserves_cardinals M P hccc hG hθM hθReg.1
  have hMW : M.carrier ⊆ (M.extend P hG).carrier := subset_genericExtension P hG.one_mem
  intro x hx
  obtain ⟨hxM, γ, hγ, hinj⟩ := (mem_heredCardLtIn hθM hθReg.1).mp hx
  obtain ⟨f, hfm, hff, hfi⟩ := hinj
  exact (mem_heredCardLtIn (hMW hθM) hθCard).mpr ⟨hMW hxM, γ, hγ, f, hMW hfm, hff, hfi⟩

/-- Every `tuples W X (zfNat n)` lies in `heredCardLtIn W θ` when `X ∈ heredCardLtIn W θ`. -/
private theorem tuples_mem_heredCardLtIn {W : Set ZFSet.{u}} [TransitiveModel W] {θ X : ZFSet.{u}}
    (hθW : θ ∈ W) (hθReg : IsRegularCardinalIn W θ) (hωθ : ZFSet.omega.{u} ∈ θ)
    (hXH : X ∈ heredCardLtIn W θ) (n : ℕ) :
    tuples W X (zfNat n) ∈ heredCardLtIn W θ :=
  subset_mem_heredCardLtIn_of_mem hθW hθReg.1
    (tuples_mem _ ((mem_heredCardLtIn hθW hθReg.1).mp hXH).1 _
      (TransitiveModel.trans omega_mem (zfNat_mem_omega n)))
    (finSeqs_mem_heredCardLtIn hθW hθReg hωθ hXH)
    fun _ ht ↦ mem_finSeqs.mpr ⟨zfNat n, zfNat_mem_omega n,
      (mem_tuples ((mem_heredCardLtIn hθW hθReg.1).mp hXH).1 (zfNat_mem_omega n)).mp ht⟩

/-- Every `HasEval W X (zfNat n) C B` with `C ∈ W` yields a Cantor-space evaluation
`HasEval W (cantorRealsIn W) (zfNat n) C A` with `A ∩ tuples W X (zfNat n) = B`. -/
private theorem hasEval_cantor_of_X' {W : Set ZFSet.{u}} [TransitiveModel W] {n : ℕ}
    {X C B : ZFSet.{u}} (hXm : X ∈ W) (hXsub : X ⊆ cantorRealsIn W) (hCm : C ∈ W)
    (he : HasEval W X (zfNat n) C B) :
    ∃ A ∈ W, HasEval W (cantorRealsIn W) (zfNat n) C A ∧
      A ∩ tuples W X (zfNat n) = B := by
  have he0 := he
  obtain ⟨hCsub, hdet, E, hEm, α, hαm, r, hrm, hce, hd0, _⟩ := he
  obtain ⟨A, hAm, hAev⟩ := exists_hasEval_of_isWFCode hCm
    ⟨fun s _ y₁ _ y₂ _ h1 h2 ↦ hdet s y₁ y₂ h1 h2,
    fun w hw ↦ by
      obtain ⟨s, hs, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hCsub hw)
      obtain ⟨d, hd, hsf⟩ := mem_finSeqs.mp hs
      have hdeq : dom s = d := dom_eq_of_isFunc hsf
      refine ⟨s, TransitiveModel.trans (finSeqs_mem_of_mem omega_mem) hs,
        y, TransitiveModel.trans (codeLabel_mem_as W n) hy, rfl, hdeq.symm ▸ hsf,
        hdeq.symm ▸ hd, ?_⟩
      rcases ZFSet.mem_union.mp hy with h01 | h2
      · rcases ZFSet.mem_insert_iff.mp h01 with rfl | h1
        · exact Or.inl rfl
        · exact Or.inr (Or.inl (ZFSet.mem_singleton.mp h1))
      · obtain ⟨_, i, hi, j, hj, b, hb, rfl⟩ := ZFSet.mem_sep.mp h2
        exact Or.inr (Or.inr ⟨i, hi, j, hj, b, hb, rfl⟩),
    dom E, dom_mem hEm, α, hαm, r, hrm, hce.ord,
    ⟨fun z hz ↦ by
        obtain ⟨a, b, rfl⟩ := hce.rFun.1 z hz
        have ha : a ∈ dom E := hce.dom_eq ▸ mem_dom.mpr ⟨b, hz⟩
        exact ZFSet.pair_mem_prod.mpr ⟨ha, apply_eq_of_mem hce.rFun hz ▸ hce.rank_mem a ha⟩,
     fun a ha ↦ by
        obtain ⟨b, hb⟩ := mem_dom.mp (hce.dom_eq.symm ▸ ha)
        exact ⟨b, hb, fun b' hb' ↦ hce.rFun.2 a b' b hb' hb⟩⟩,
    hd0, fun s hs ↦ by
      rcases hce.node s hs with ⟨i, hi, j, hj, b, hb, hc, _⟩ | ⟨hc, hs0, hlt, _⟩ | ⟨hc, hch, _⟩
      · exact Or.inl ⟨i, hi, j, hj, b, hb, hc⟩
      · exact Or.inr (Or.inl ⟨hc, snocSeq s (zfNat 0), hs0, rfl, apply r s, hce.rank_mem s hs,
          apply r (snocSeq s (zfNat 0)), hlt,
          pair_apply_mem hce.rFun (hce.dom_eq.symm ▸ hs),
          pair_apply_mem hce.rFun (hce.dom_eq.symm ▸ hs0)⟩)
      · exact Or.inr (Or.inr ⟨hc, fun k hk ↦ let ⟨hsk, hlt⟩ := hch k hk
          ⟨snocSeq s k, hsk, rfl, apply r s, hce.rank_mem s hs, apply r (snocSeq s k), hlt,
            pair_apply_mem hce.rFun (hce.dom_eq.symm ▸ hs),
            pair_apply_mem hce.rFun (hce.dom_eq.symm ▸ hsk)⟩⟩)⟩
  exact ⟨A, hAm, hAev, HasEval.unique (hasEval_trace hXm hXsub hAev) he0⟩

/-- `evalCodeOn` of `pairInterCode` splits into a conjunction of `evalCodeOn`. -/
private theorem evalCodeOn_pairInterCode_iff {W W' : Set ZFSet.{u}}
    [TransitiveModel W] [TransitiveModel W'] (hWW' : W ⊆ W') {n : ℕ}
    {C₁ C₂ A₁ A₂ z : ZFSet.{u}} (hC₁ : C₁ ∈ W) (hC₂ : C₂ ∈ W)
    (he₁ : HasEval W (cantorRealsIn W) (zfNat n) C₁ A₁)
    (he₂ : HasEval W (cantorRealsIn W) (zfNat n) C₂ A₂)
    (_hz : z ∈ tuples W' (cantorRealsIn W') (zfNat n)) :
    evalCodeOn W' n (pairInterCode W n C₁ C₂) z ↔
      evalCodeOn W' n C₁ z ∧ evalCodeOn W' n C₂ z := by
  have hpi := hasEval_pairInterCode cantorRealsIn_mem hC₁ hC₂ he₁ he₂
  obtain ⟨A₁', _, he₁'⟩ := hasEval_cantor_lift hWW' hC₁ he₁
  obtain ⟨A₂', _, he₂'⟩ := hasEval_cantor_lift hWW' hC₂ he₂
  obtain ⟨Api', _, hpi'⟩ := hasEval_cantor_lift hWW' (pairInterCode_mem hC₁ hC₂) hpi
  have hpi_eq : pairInterCode W' n C₁ C₂ = pairInterCode W n C₁ C₂ := by
    have hpu : ∀ {D₁ D₂ : ZFSet.{u}}, D₁ ∈ W → D₂ ∈ W →
        pairUnionCode W' n D₁ D₂ = pairUnionCode W n D₁ D₂ := fun {D₁ D₂} h1 h2 ↦ by
      unfold pairUnionCode unionCode
      have hfm : ZFSet.pairSep (fun k C ↦ (k = zfNat 0 ∧ C = D₁) ∨ (k ≠ zfNat 0 ∧ C = D₂))
            ZFSet.omega.{u} (powersetIn W' (codeBase (zfNat n))) =
          ZFSet.pairSep (fun k C ↦ (k = zfNat 0 ∧ C = D₁) ∨ (k ≠ zfNat 0 ∧ C = D₂))
            ZFSet.omega.{u} (powersetIn W (codeBase (zfNat n))) := by
        have hcb := codeBase_mem (V := W) (TransitiveModel.trans omega_mem (zfNat_mem_omega n))
        have hcb' := codeBase_mem (V := W') (TransitiveModel.trans omega_mem (zfNat_mem_omega n))
        ext z; simp only [ZFSet.mem_pairSep]; constructor
        · rintro ⟨k, hk, C, hC, rfl, hd⟩
          exact ⟨k, hk, C, (mem_powersetIn hcb).mpr (by
            rcases hd with ⟨_, rfl⟩ | ⟨_, rfl⟩
            · exact ⟨h1, ((mem_powersetIn hcb').mp hC).2⟩
            · exact ⟨h2, ((mem_powersetIn hcb').mp hC).2⟩), rfl, hd⟩
        · rintro ⟨k, hk, C, hC, rfl, hd⟩
          exact ⟨k, hk, C, (mem_powersetIn hcb').mpr
            ⟨hWW' ((mem_powersetIn hcb).mp hC).1, ((mem_powersetIn hcb).mp hC).2⟩, rfl, hd⟩
      rw [hfm]
    unfold pairInterCode
    rw [hpu (negCode_mem hC₁) (negCode_mem hC₂)]
  have hpi'' := hasEval_pairInterCode cantorRealsIn_mem (hWW' hC₁) (hWW' hC₂) he₁' he₂'
  rw [hpi_eq] at hpi''
  have hAeq : Api' = A₁' ∩ A₂' := HasEval.unique hpi' hpi''
  rw [evalCodeOn_iff_of_hasEval hpi', hAeq, ZFSet.mem_inter,
    evalCodeOn_iff_of_hasEval he₁', evalCodeOn_iff_of_hasEval he₂']

/-- `evalCodeOn` on `padRight` equals `evalCodeOn` on `dropLast n`. -/
private theorem evalCodeOn_padRight_iff {W W' : Set ZFSet.{u}}
    [TransitiveModel W] [TransitiveModel W'] (hWW' : W ⊆ W') {n k : ℕ}
    {C A z : ZFSet.{u}} (hCm : C ∈ W)
    (he : HasEval W (cantorRealsIn W) (zfNat n) C A)
    (hz : z ∈ tuples W' (cantorRealsIn W') (zfNat (n + k))) :
    evalCodeOn W' (n + k) C z ↔ evalCodeOn W' n C (dropLast n z) := by
  obtain ⟨A', _, he'⟩ := hasEval_cantor_lift hWW' hCm he
  have hpr := hasEval_padRight (V := W') cantorRealsIn_mem k he'
  rw [evalCodeOn_iff_of_hasEval hpr, ZFSet.mem_sep, evalCodeOn_iff_of_hasEval he']
  exact ⟨And.right, fun h ↦ ⟨hz, h⟩⟩

/-! ### 2. Uniform `readMatches_both_forall_of_tower` -/

private theorem htheta_pair_mem_st {M : Set ZFSet.{u}} [TransitiveModel M]
    (hθM : θ ∈ M) (hθReg : IsRegularCardinalIn M θ) (hωθ : ZFSet.omega.{u} ∈ θ)
    {a b c : (ℕ → ZFSet.{u}) → ZFSet.{u}}
    (ha : HThetaTerm M θ a) (hb : HThetaTerm M θ b) (hc : HThetaTerm M θ c) :
    HThetaFormula M θ fun ρ ↦ ZFSet.pair (a ρ) (b ρ) ∈ c ρ :=
  HThetaFormula.mem (HThetaTerm.pair hθM hθReg hωθ ha hb) hc

private theorem htheta_ball_st {M : Set ZFSet.{u}} [TransitiveModel M]
    (hθM : θ ∈ M) (hθReg : IsRegularCardinalIn M θ)
    {a : (ℕ → ZFSet.{u}) → ZFSet.{u}} {P : (ℕ → ZFSet.{u}) → Prop}
    (ha : HThetaTerm M θ a) (hP : HThetaFormula M θ P) :
    HThetaFormula M θ fun ρ ↦ ∀ z ∈ a ρ, P (envCons z ρ) :=
  (HThetaFormula.all ((HThetaFormula.mem (HThetaTerm.var 0) ha.shift).imp hP)).of_iff
    fun ρ hρ ↦ forall_congr' fun _ ↦
      ⟨fun h hz ↦ h (heredCardLtIn_isTransitive hθM hθReg.1 _ (ha.mem ρ hρ) hz) hz,
       fun h _ hz ↦ h hz⟩

private theorem htheta_bex_st {M : Set ZFSet.{u}} [TransitiveModel M]
    (hθM : θ ∈ M) (hθReg : IsRegularCardinalIn M θ)
    {a : (ℕ → ZFSet.{u}) → ZFSet.{u}} {P : (ℕ → ZFSet.{u}) → Prop}
    (ha : HThetaTerm M θ a) (hP : HThetaFormula M θ P) :
    HThetaFormula M θ fun ρ ↦ ∃ z ∈ a ρ, P (envCons z ρ) :=
  (HThetaFormula.ex ((HThetaFormula.mem (HThetaTerm.var 0) ha.shift).and hP)).of_iff
    fun ρ hρ ↦ exists_congr fun _ ↦
      ⟨fun ⟨_, hz, hp⟩ ↦ ⟨hz, hp⟩,
       fun ⟨hz, hp⟩ ↦ ⟨heredCardLtIn_isTransitive hθM hθReg.1 _ (ha.mem ρ hρ) hz, hz, hp⟩⟩

private theorem htheta_forcesInNice_st {M : Set ZFSet.{u}} [TransitiveModel M]
    (hθM : θ ∈ M) (hθReg : IsRegularCardinalIn M θ) (hωθ : ZFSet.omega.{u} ∈ θ)
    {tP tL tR tp tu : (ℕ → ZFSet.{u}) → ZFSet.{u}}
    (hP : HThetaTerm M θ tP) (hL : HThetaTerm M θ tL) (hR : HThetaTerm M θ tR)
    (hp : HThetaTerm M θ tp) (hu : HThetaTerm M θ tu) :
    HThetaFormula M θ fun ρ ↦
      tp ρ ∈ tP ρ ∧ ∀ q ∈ tP ρ, ZFSet.pair q (tp ρ) ∈ tL ρ →
        ∃ r ∈ tP ρ, ZFSet.pair r q ∈ tL ρ ∧
          ∃ w ∈ tP ρ, ZFSet.pair r w ∈ tL ρ ∧ ZFSet.pair (tu ρ) w ∈ tR ρ :=
  (HThetaFormula.mem hp hP).and
    (htheta_ball_st hθM hθReg hP
      ((htheta_pair_mem_st hθM hθReg hωθ (HThetaTerm.var 0) hp.shift hL.shift).imp
        (htheta_bex_st hθM hθReg hP.shift
          ((htheta_pair_mem_st hθM hθReg hωθ
              (HThetaTerm.var 0) (HThetaTerm.var 1) hL.shift.shift).and
            (htheta_bex_st hθM hθReg hP.shift.shift
              ((htheta_pair_mem_st hθM hθReg hωθ
                  (HThetaTerm.var 1) (HThetaTerm.var 0) hL.shift.shift.shift).and
                (htheta_pair_mem_st hθM hθReg hωθ
                  hu.shift.shift.shift (HThetaTerm.var 0) hR.shift.shift.shift)))))))

private theorem hthetaTerm_snocSeq_st {M : Set ZFSet.{u}} [TransitiveModel M]
    (hθM : θ ∈ M) (hθReg : IsRegularCardinalIn M θ) (hωθ : ZFSet.omega.{u} ∈ θ)
    {tt tk : (ℕ → ZFSet.{u}) → ZFSet.{u}}
    (ht : HThetaTerm M θ tt) (hk : HThetaTerm M θ tk) :
    HThetaTerm M θ (fun ρ ↦ snocSeq (tt ρ) (tk ρ)) :=
  (HThetaTerm.insert hθM hθReg hωθ
    (HThetaTerm.pair hθM hθReg hωθ (HThetaTerm.dom hθM hθReg.1 ht) hk) ht).of_eq
    fun _ _ ↦ rfl

private theorem definable1_realize_set_st {M : Set ZFSet.{u}} [TransitiveModel M]
    {H : ZFSet.{u}} (hHm : H ∈ M) (φ : ZFFormula) {σ : ℕ → ZFSet.{u}} (hσ : ∀ i, σ i ∈ M) :
    Definable1 M fun p ↦ Realize { z | z ∈ H } φ (envCons p σ) := by
  have hrel : ∀ ψ : ZFFormula, DefinablePred M fun ρ ↦ Realize { z | z ∈ H } ψ ρ := by
    intro ψ; induction ψ with
    | mem i j => exact DefinablePred.mem ⟨∅, empty_mem M⟩ i j
    | eq i j => exact DefinablePred.eq ⟨∅, empty_mem M⟩ i j
    | not _ ih => exact ih.not
    | and _ _ ih₁ ih₂ => exact ih₁.and ih₂
    | ex _ ih => exact DefinablePred.bex_const TransitiveModel.trans hHm ih
  obtain ⟨ψ, τ, hτ, hψ⟩ := hrel φ
  let τ' : ℕ → ZFSet.{u} := fun i ↦ if i % 2 = 0 then σ (i / 2) else τ (i / 2)
  refine ⟨ψ.reindex fun i ↦ if i = 0 then 0 else if i % 2 = 0 then 2 * i - 3 else 2 * i + 1,
    τ', fun i ↦ by dsimp [τ']; split_ifs <;> [exact hσ _; exact hτ _], fun ρ hρ ↦ ?_⟩
  rw [realize_reindex]
  have heq : (interleave ρ τ' ∘ fun i ↦
      if i = 0 then 0 else if i % 2 = 0 then 2 * i - 3 else 2 * i + 1) =
      interleave (envCons (ρ 0) σ) τ := funext fun i ↦ by
    cases i with
    | zero => rfl
    | succ m =>
      change interleave ρ τ' (if (m + 1) % 2 = 0 then 2 * (m + 1) - 3 else 2 * (m + 1) + 1) = _
      by_cases he : (m + 1) % 2 = 0
      · obtain ⟨k, hk⟩ : ∃ k, m + 1 = 2 * (k + 1) := ⟨m / 2, by omega⟩
        simp only [hk, Nat.mul_mod_right, ↓reduceIte]
        have hidx : 2 * (2 * (k + 1)) - 3 = 2 * (2 * k) + 1 := by omega
        rw [hidx, interleave_odd, interleave_even]
        simp [τ', envCons_succ]
      · obtain ⟨k, hk⟩ : ∃ k, m + 1 = 2 * k + 1 := ⟨m / 2, by omega⟩
        simp only [hk, Nat.add_mod, Nat.mul_mod_right, Nat.zero_add,
          show (1 : ℕ) % 2 ≠ 0 by omega, ↓reduceIte]
        rw [interleave_odd, interleave_odd]
        simp [τ', Nat.add_div_of_dvd_right (by omega : 2 ∣ 2 * k)]
  rw [heq]
  exact hψ (envCons (ρ 0) σ) fun i ↦ by cases i <;> [exact hρ 0; exact hσ _]

private theorem sep_mem_N_of_realize_st {M : CTM.{u}} {θ N A : ZFSet.{u}}
    (hθM : θ ∈ M.carrier) (hθReg : IsRegularCardinalIn M.carrier θ)
    (hEl : IsElemSubmodel (heredCardLtIn M.carrier θ) N) (h0N : (∅ : ZFSet.{u}) ∈ N)
    (hAN : A ∈ N) {l : List ZFSet.{u}} (hl : ∀ x ∈ l, x ∈ N)
    {P : ZFSet.{u} → Prop} {φ : ZFFormula}
    (hiff : ∀ r ∈ A, P r ↔ Realize { z | z ∈ heredCardLtIn M.carrier θ } φ
      (envCons r (envOfList l))) :
    ZFSet.sep P A ∈ N := by
  have hPm : ZFSet.sep P A ∈ M.carrier := by
    have heq : ZFSet.sep P A = ZFSet.sep (fun r ↦
        Realize { z | z ∈ heredCardLtIn M.carrier θ } φ (envCons r (envOfList l))) A :=
      ZFSet.ext fun r ↦ by simp only [ZFSet.mem_sep, and_congr_right_iff]; exact hiff r
    rw [heq]
    exact sep_mem_of_definable (definable1_realize_set_st (heredCardLtIn_mem hθM) φ
      fun k ↦ ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 (envOfList_mem_N h0N hl k))).1)
      ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hAN)).1
  exact elemSubmodel_sep_mem hEl (heredCardLtIn_isTransitive hθM hθReg.1)
    (φ := φ) (envOfList_mem_N h0N hl) hAN
    (subset_mem_heredCardLtIn_of_mem hθM hθReg.1 hPm (hEl.1 hAN) ZFSet.sep_subset)
    ZFSet.sep_subset fun r hr ↦ by
      rw [ZFSet.mem_sep]; exact ⟨fun ⟨_, h⟩ ↦ (hiff r hr).mp h, fun h ↦ ⟨hr, (hiff r hr).mpr h⟩⟩


private theorem leaf_sound_on_st {W : Set ZFSet.{u}} [TransitiveModel W]
    {n : ℕ} {i j k y a : ZFSet.{u}}
    (hi : i ∈ zfNat.{u} n) (hj : j ∈ ZFSet.omega.{u})
    (hy : y ∈ tuples W (cantorRealsIn W) (zfNat n))
    (hon : CaptureVertices.On (zfNat n) y a) :
    (a ∈ leafPos s c n i j k → apply (apply y i) j = k) ∧
    (a ∈ leafNeg s c n i j k → apply (apply y i) j ≠ k) := by
  have hyi : apply y i ∈ cantorRealsIn W :=
    apply_mem_codomain ((mem_tuples (cantorRealsIn_mem (M := W)) (zfNat_mem_omega n)).mp hy) hi
  obtain ⟨_, hyd⟩ := mem_cantorRealsIn.mp hyi
  obtain ⟨m, rfl⟩ := mem_omega_iff.mp hj
  let t := restrict (apply y i) (zfNat (m + 1))
  have ht_sub : t ⊆ apply y i := fun _ hz ↦ (mem_restrict.mp hz).1
  have ht_mem : t ∈ rndBinSeqs.{u} :=
    mem_finSeqs.mpr ⟨zfNat (m + 1), zfNat_mem_omega (m + 1),
      ⟨fun z hz ↦ by
        obtain ⟨hzx, l, hl, w, rfl⟩ := mem_restrict.mp hz
        exact ZFSet.pair_mem_prod.mpr ⟨hl, (ZFSet.pair_mem_prod.mp (hyd.1 hzx)).2⟩,
       fun l hl ↦ by
        have hlω : l ∈ ZFSet.omega.{u} :=
          let ⟨r', _, he⟩ := mem_zfNat_nat_iff.mp hl; he ▸ zfNat_mem_omega r'
        obtain ⟨w, hw, hwu⟩ := hyd.2 l hlω
        exact ⟨w, mem_restrict.mpr ⟨hw, l, hl, w, rfl⟩,
          fun w' hw' ↦ hwu w' (mem_restrict.mp hw').1⟩⟩⟩
  have ht_a := hon i hi t ht_mem ht_sub
  obtain ⟨w, hw, _⟩ := hyd.2 (zfNat m) (zfNat_mem_omega m)
  have hwt : ZFSet.pair (zfNat m) w ∈ t :=
    mem_restrict.mpr ⟨hw, zfNat m, mem_zfNat_nat_iff.mpr ⟨m, Nat.lt_succ_self m, rfl⟩, w, rfl⟩
  have hval_eq : apply t (zfNat m) = apply (apply y i) (zfNat m) :=
    (apply_eq_of_mem (isFunction_restrict (isFunction_of_isFunc hyd)) hwt).trans
      (apply_eq_of_mem (isFunction_of_isFunc hyd) hw).symm
  exact ⟨fun hp ↦ hval_eq ▸ (ZFSet.mem_sep.mp hp).2.2 t ht_a (mem_dom.mpr ⟨w, hwt⟩),
    fun hn ↦ hval_eq ▸ (ZFSet.mem_sep.mp hn).2.2 t ht_a (mem_dom.mpr ⟨w, hwt⟩)⟩

set_option linter.longDeclaration false in
/-- Soundness of `CodeDecRel` in any full `M`-generic extension `W₁ = M[G₁]`
with `emb.preimage G₁ = G₀` and `p₀ ∈ G₀`. -/
private theorem codeDec_sound_full_st
    {S : RemapStageData s c P_tag δ} {n : ℕ}
    {C_name C_nice p₀ Hpos Hneg A q : ZFSet.{u}}
    (hCN : C_name ∈ s.middle.carrier) (hCName : IsName (S.iters 0).poset.P C_name)
    (hCnm : C_nice ∈ s.middle.carrier)
    (hHpos_m : Hpos ∈ s.middle.carrier) (hHneg_m : Hneg ∈ s.middle.carrier)
    {G₀ : Set ZFSet.{u}} (hG₀ : IsGeneric (S.iters 0).poset G₀) (hp₀G : p₀ ∈ G₀)
    (hC_eq : val G₀ C_name = evalNicePair G₀ (codeBase (zfNat (0 + n))) C_nice)
    (hC_rsub : C_nice ⊆ ZFSet.prod (codeBase (zfNat (0 + n))) (S.iters 0).poset.P)
    (hDec : CodeDecRel s c δ (S.emb 0 n) (0 + n) C_nice p₀ Hpos Hneg)
    (hEv : HasEval (s.middle.extend (S.iters 0).poset hG₀).carrier
      (cantorRealsIn (s.middle.extend (S.iters 0).poset hG₀).carrier)
      (zfNat (0 + n)) (val G₀ C_name) A)
    (hroot : ∀ r ∈ (S.iters (0 + n)).poset.P,
      (S.iters (0 + n)).poset.Le r (apply (S.emb 0 n).fn p₀) →
      ((S.iters (0 + n)).poset.Le r q → ZFSet.pair ∅ r ∉ Hneg) ∧
      (¬ (S.iters (0 + n)).poset.Compat r q → ZFSet.pair ∅ r ∉ Hpos))
    (hqP : q ∈ (S.iters (0 + n)).poset.P)
    {G₁ : Set ZFSet.{u}} (hG₁ : IsGeneric (S.iters (0 + n)).poset G₁)
    (hproj : (S.emb 0 n).preimage G₁ = G₀) :
    let W₁ := (s.middle.extend (S.iters (0 + n)).poset hG₁).carrier
    let y := val (roFilter (S.iters (0 + n)).poset G₁) (iterZName S (0 + n))
    q ∈ G₁ ↔ evalCodeOn W₁ (0 + n) (val G₀ C_name) y := by
  intro W₁ y
  let M := s.middle.carrier
  let P₀ := (S.iters 0).poset
  let Pₙ := (S.iters (0 + n)).poset
  let emb := S.emb 0 n
  let W₀ := (s.middle.extend P₀ hG₀).carrier
  have hW₀W₁ : W₀ ⊆ W₁ := fun x hx ↦ by
    obtain ⟨σ, hσm, hσn, rfl⟩ := hx
    refine ⟨emb.mapName σ, emb.mapName_mem hσm, emb.isName_mapName hσn, ?_⟩
    exact (emb.val_mapName hσn).trans (by rw [hproj])
  have hC_m : val G₀ C_name ∈ W₀ := ⟨C_name, hCN, hCName, rfl⟩
  have hBCm : codeBase (zfNat (0 + n)) ∈ M :=
    codeBase_mem (TransitiveModel.trans omega_mem (zfNat_mem_omega (0 + n)))
  have hC_sub : val G₀ C_name ⊆ codeBase (zfNat (0 + n)) := hEv.1
  have hlift_tag : ∀ {u}, u ∈ val G₀ C_name →
      ∃ p ∈ G₀, P₀.Le p p₀ ∧ ForcesInNice P₀ C_nice p u := fun hu ↦ by
    obtain ⟨p₁, hp₁G, hF₁⟩ :=
      (mem_evalNicePair_iff_forcesInNice hG₀ hBCm hCnm hC_rsub (hC_sub hu)).mp (hC_eq ▸ hu)
    obtain ⟨p, hpG, hpp₁, hpp₀⟩ := hG₀.directed hp₁G hp₀G
    exact ⟨p, hpG, hpp₀, hF₁.mono (hG₀.subset hpG) hpp₁⟩
  have hproj_mem : ∀ {p}, p ∈ G₀ → apply emb.fn p ∈ G₁ := fun hp ↦
    (hproj.symm ▸ hp : _ ∈ emb.preimage G₁).2
  have hp₀_G1 : apply emb.fn p₀ ∈ G₁ := hproj_mem hp₀G
  have hy_tup : y ∈ tuples W₁ (cantorRealsIn W₁) (zfNat (0 + n)) := by
    have ⟨hH₁, hW₁⟩ := ro_generic_of hG₁
    have hz := iterZName_mem_tuples S (0 + n) hH₁
    have hcast : ∀ {U₁ U₂ : Set ZFSet.{u}} [TransitiveModel U₁] [TransitiveModel U₂]
        {z : ZFSet.{u}}, U₁ = U₂ →
        z ∈ tuples U₁ (cantorRealsIn U₁) (zfNat (0 + n)) →
        z ∈ tuples U₂ (cantorRealsIn U₂) (zfNat (0 + n)) := by rintro _ _ _ _ _ rfl; exact id
    exact hcast hW₁ hz
  have hy_on : ∀ a ∈ (extraZeroLift s c (0 + n)).P,
      a ∈ (baseEmbedIter S (0 + n)).preimage G₁ → CaptureVertices.On (zfNat (0 + n)) y a := by
    intro a _ haG i hi
    have hGb := generic_down_ground ((baseEmbedIter S (0 + n)).preimage_isGeneric hG₁)
    have hv : y = val ((baseEmbedIter S (0 + n)).preimage G₁) (sacksTupleName c (0 + n)) :=
      val_iterZName S (0 + n) hG₁
    rw [hv, apply_val_sacksTupleName c hGb hi]
    exact inTreeBody_of_generic c hGb hi haG
  have hbase_mem : ∀ {a u}, a ∈ (extraZeroLift s c (0 + n)).P → u ∈ s.base.pool δ →
      ZFSet.pair a u ∈ G₁ → a ∈ (baseEmbedIter S (0 + n)).preimage G₁ := fun {a u} ha hu hwG ↦
    ⟨ha, by
      rw [apply_baseEmbedIter S (0 + n) ha]
      exact hG₁.upward hwG (ZFSet.pair_mem_prod.mpr ⟨ha, mem_pool.mpr (s.base.empty_valid δ)⟩)
        ((S.iters (0 + n)).le_iff.mpr ⟨ha, hu, ha, mem_pool.mpr (s.base.empty_valid δ),
          (extraZeroLift s c (0 + n)).le_refl a ha,
          (S.iters (0 + n)).extends_of_subset ha (mem_pool.mp hu) (s.base.empty_valid δ)
            fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩)⟩
  obtain ⟨A₁, hA₁m, hEv₁⟩ := hasEval_cantor_lift hW₀W₁ hC_m hEv
  have hEv₁_keep := hEv₁
  obtain ⟨_, _, E, hEm₁, α', hα'₁, rk', hrk'₁, hce, hdom0, hEA₁⟩ := hEv₁
  have hmain : ∀ β, ∀ nd ∈ dom E, apply rk' nd = β →
      (∃ r ∈ G₁, ZFSet.pair nd r ∈ Hpos ∨ ZFSet.pair nd r ∈ Hneg) →
      (y ∈ apply E nd ↔ ∃ r ∈ G₁, ZFSet.pair nd r ∈ Hpos) ∧
      (y ∉ apply E nd ↔ ∃ r ∈ G₁, ZFSet.pair nd r ∈ Hneg) := by
    intro β; induction β using ZFSet.inductionOn with
    | h β ih =>
      intro nd hnd hβ ⟨r_h, hr_hG, hr_h⟩
      have hsf : nd ∈ finSeqs ZFSet.omega.{u} := by
        rcases hce.node nd hnd with ⟨_, _, _, _, _, _, hc, _⟩ | ⟨hc, _, _, _⟩ | ⟨hc, _, _⟩ <;>
          exact (ZFSet.pair_mem_prod.mp (hC_sub hc)).1
      rcases hce.node nd hnd with ⟨i, hi, j, hj, k, hk, hc, hEs⟩ |
        ⟨hc, hch, hrk, hEs⟩ | ⟨hc, hch, hEs⟩
      · obtain ⟨p, hpG, _, hFp⟩ := hlift_tag hc
        have hcyl : y ∈ apply E nd ↔ apply (apply y i) j = k := by
          rw [hEs, cylSet, ZFSet.mem_sep]; exact ⟨And.right, fun h ↦ ⟨hy_tup, h⟩⟩
        have hpos_i : ∀ r ∈ G₁, ZFSet.pair nd r ∈ Hpos → y ∈ apply E nd := fun r hrG hrH ↦ by
          obtain ⟨w, hwG, hwr, hwp⟩ := hG₁.directed hrG (hproj_mem hpG)
          obtain ⟨a, ha, u, hu, rfl⟩ := ZFSet.mem_prod.mp (hG₁.subset hwG)
          have hwp' := hDec.pos_down nd r _ hrH (hG₁.subset hwG) hwr
          have ha_l := (hDec.leaf nd hsf i hi j hj k hk p (hG₀.subset hpG) hFp
            a ha u hu (hG₁.subset hwG) hwp (Or.inl hwp')).1 hwp'
          exact hcyl.mpr ((leaf_sound_on_st hi hj hy_tup
            (hy_on a ha (hbase_mem ha hu hwG))).1 ha_l)
        have hneg_i : ∀ r ∈ G₁, ZFSet.pair nd r ∈ Hneg → y ∉ apply E nd := fun r hrG hrH hm ↦ by
          obtain ⟨w, hwG, hwr, hwp⟩ := hG₁.directed hrG (hproj_mem hpG)
          obtain ⟨a, ha, u, hu, rfl⟩ := ZFSet.mem_prod.mp (hG₁.subset hwG)
          have hwn' := hDec.neg_down nd r _ hrH (hG₁.subset hwG) hwr
          have ha_l := (hDec.leaf nd hsf i hi j hj k hk p (hG₀.subset hpG) hFp
            a ha u hu (hG₁.subset hwG) hwp (Or.inr hwn')).2 hwn'
          exact (leaf_sound_on_st hi hj hy_tup
            (hy_on a ha (hbase_mem ha hu hwG))).2 ha_l (hcyl.mp hm)
        exact ⟨⟨fun hm ↦ hr_h.elim (fun h ↦ ⟨r_h, hr_hG, h⟩)
            (fun h ↦ (hneg_i r_h hr_hG h hm).elim), fun ⟨r, hrG, hrH⟩ ↦ hpos_i r hrG hrH⟩,
          ⟨fun hnm ↦ hr_h.elim (fun h ↦ (hnm (hpos_i r_h hr_hG h)).elim)
            (fun h ↦ ⟨r_h, hr_hG, h⟩), fun ⟨r, hrG, hrH⟩ ↦ hneg_i r hrG hrH⟩⟩
      · obtain ⟨p, hpG, _, hFp⟩ := hlift_tag hc
        obtain ⟨w₀, hw₀G, hw₀h, hw₀p⟩ := hG₁.directed hr_hG (hproj_mem hpG)
        have hch_dec : ∃ r ∈ G₁, ZFSet.pair (snocSeq nd (zfNat 0)) r ∈ Hpos ∨
            ZFSet.pair (snocSeq nd (zfNat 0)) r ∈ Hneg :=
          hr_h.elim
            (fun h ↦ ⟨w₀, hw₀G, Or.inr
              ((hDec.compl nd hsf p (hG₀.subset hpG) hFp w₀ (hG₁.subset hw₀G) hw₀p).1
                (hDec.pos_down nd r_h w₀ h (hG₁.subset hw₀G) hw₀h))⟩)
            (fun h ↦ ⟨w₀, hw₀G, Or.inl
              ((hDec.compl nd hsf p (hG₀.subset hpG) hFp w₀ (hG₁.subset hw₀G) hw₀p).2.1
                (hDec.neg_down nd r_h w₀ h (hG₁.subset hw₀G) hw₀h))⟩)
        obtain ⟨ihp, ihn⟩ := ih _ (hβ ▸ hrk) _ hch rfl hch_dec
        have hcmp : y ∈ apply E nd ↔ y ∉ apply E (snocSeq nd (zfNat 0)) := by
          rw [hEs, mem_neg]; exact ⟨And.right, fun h ↦ ⟨hy_tup, h⟩⟩
        refine ⟨⟨fun hm ↦ ?_, fun ⟨r, hrG, hrH⟩ ↦ ?_⟩,
          ⟨fun hnm ↦ ?_, fun ⟨r, hrG, hrH⟩ ↦ ?_⟩⟩
        · obtain ⟨r, hrG, hrN⟩ := ihn.mp (hcmp.mp hm)
          obtain ⟨w, hwG, hwr, hww₀⟩ := hG₁.directed hrG hw₀G
          exact ⟨w, hwG, ((hDec.compl nd hsf p (hG₀.subset hpG) hFp w (hG₁.subset hwG)
              (hww₀.trans hw₀p)).2.2
            (hr_h.imp
              (fun h ↦ hDec.pos_down nd r_h w h (hG₁.subset hwG) (hww₀.trans hw₀h))
              (fun h ↦ hDec.neg_down nd r_h w h (hG₁.subset hwG) (hww₀.trans hw₀h)))).1
            (hDec.neg_down _ r w hrN (hG₁.subset hwG) hwr)⟩
        · obtain ⟨w, hwG, hwr, hwp⟩ := hG₁.directed hrG (hproj_mem hpG)
          exact hcmp.mpr (ihn.mpr ⟨w, hwG,
            (hDec.compl nd hsf p (hG₀.subset hpG) hFp w (hG₁.subset hwG) hwp).1
              (hDec.pos_down nd r w hrH (hG₁.subset hwG) hwr)⟩)
        · obtain ⟨r, hrG, hrP⟩ := ihp.mp (not_not.mp (hcmp.not.mp hnm))
          obtain ⟨w, hwG, hwr, hww₀⟩ := hG₁.directed hrG hw₀G
          exact ⟨w, hwG, ((hDec.compl nd hsf p (hG₀.subset hpG) hFp w (hG₁.subset hwG)
              (hww₀.trans hw₀p)).2.2
            (hr_h.imp
              (fun h ↦ hDec.pos_down nd r_h w h (hG₁.subset hwG) (hww₀.trans hw₀h))
              (fun h ↦ hDec.neg_down nd r_h w h (hG₁.subset hwG) (hww₀.trans hw₀h)))).2
            (hDec.pos_down _ r w hrP (hG₁.subset hwG) hwr)⟩
        · obtain ⟨w, hwG, hwr, hwp⟩ := hG₁.directed hrG (hproj_mem hpG)
          exact fun hm ↦ hcmp.mp hm (ihp.mpr ⟨w, hwG,
            (hDec.compl nd hsf p (hG₀.subset hpG) hFp w (hG₁.subset hwG) hwp).2.1
              (hDec.neg_down nd r w hrH (hG₁.subset hwG) hwr)⟩)
      · obtain ⟨p, hpG, hpp₀, hFp⟩ := hlift_tag hc
        have hu_iff : y ∈ apply E nd ↔ ∃ k ∈ ZFSet.omega.{u}, y ∈ apply E (snocSeq nd k) := by
          rw [hEs, ZFSet.mem_sep]; exact ⟨And.right, fun h ↦ ⟨hy_tup, h⟩⟩
        have hpos_i : ∀ r ∈ G₁, ZFSet.pair nd r ∈ Hpos → y ∈ apply E nd := fun r hrG hrH ↦ by
          obtain ⟨w₀, hw₀G, hw₀r, hw₀p⟩ := hG₁.directed hrG (hproj_mem hpG)
          have hpos_w := hDec.pos_down nd r w₀ hrH (hG₁.subset hw₀G) hw₀r
          let Dw := ZFSet.sep (fun q' ↦ ¬ Pₙ.Compat q' w₀ ∨
            ∃ k ∈ ZFSet.omega.{u}, ZFSet.pair (snocSeq nd k) q' ∈ Hpos) Pₙ.P
          have hDw_den : Pₙ.IsDense Dw := fun q' hq' ↦ by
            by_cases hc' : Pₙ.Compat q' w₀
            · obtain ⟨w₁, hw₁, hw₁q', hw₁w₀⟩ := hc'
              obtain ⟨r₁, hr₁, hr₁w₁, k, hk, hr₁H⟩ :=
                (hDec.union nd hsf p (hG₀.subset hpG) hFp w₀ (hG₁.subset hw₀G) hw₀p).1 hpos_w
                  w₁ hw₁ hw₁w₀
              exact ⟨r₁, ZFSet.mem_sep.mpr ⟨hr₁, Or.inr ⟨k, hk, hr₁H⟩⟩, hr₁w₁.trans hw₁q'⟩
            · exact ⟨q', ZFSet.mem_sep.mpr ⟨hq', Or.inl hc'⟩, Pₙ.le_refl q' hq'⟩
          have hDw_m : Dw ∈ M := sep_mem_of_definable (by
            have _ := Pₙ.P_mem; have _ := Pₙ.le_mem
            have _ : Hpos ∈ M := hHpos_m
            have hndm : nd ∈ M := TransitiveModel.trans (finSeqs_mem_of_mem omega_mem) hsf
            have _ : w₀ ∈ M := TransitiveModel.trans Pₙ.P_mem (hG₁.subset hw₀G)
            have _ : ZFSet.omega.{u} ∈ M := omega_mem
            have hdom_d : Definable1 M fun x ↦ x = dom nd := by
              have hd : Definable1 M fun x ↦ ∀ i ∈ M, i ∈ x ↔ ∃ y' ∈ M, ZFSet.pair i y' ∈ nd := by
                zfdef
              exact hd.of_iff fun ρ hρ ↦ by
                dsimp only
                rw [internal_ext (hρ 0) (dom_mem hndm)]
                exact forall₂_congr fun i _ ↦ iff_congr Iff.rfl (by
                  rw [mem_dom]; exact exists_congr fun y' ↦
                    ⟨fun ⟨_, h⟩ ↦ h, fun h ↦
                      ⟨TransitiveModel.trans (ran_mem hndm) (mem_ran.mpr ⟨i, h⟩), h⟩⟩)
            have hsn_d : Definable2 M fun a' b ↦ a' = snocSeq nd b := by
              have hd : Definable2 M fun a' b ↦
                  ∃ d ∈ M, d = dom nd ∧ ∀ z ∈ M, z ∈ a' ↔ z = ZFSet.pair d b ∨ z ∈ nd := by
                zfdef [hdom_d]
              exact hd.of_iff fun ρ hρ ↦ by
                constructor
                · rintro ⟨d, _, rfl, hall⟩
                  exact ZFSet.ext fun z ↦ by
                    by_cases hz : z ∈ M
                    · exact (hall z hz).trans ZFSet.mem_insert_iff.symm
                    · exact ⟨fun h ↦ (hz (TransitiveModel.trans (hρ 0) h)).elim,
                        fun h ↦ (hz (TransitiveModel.trans (snocSeq_mem hndm (hρ 1)) h)).elim⟩
                · intro he
                  exact ⟨dom nd, dom_mem hndm, rfl, fun z _ ↦ by
                    rw [he]; exact ZFSet.mem_insert_iff⟩
            have hd : Definable1 M fun q' ↦
                ¬ (∃ z ∈ Pₙ.P, ZFSet.pair z q' ∈ Pₙ.le ∧ ZFSet.pair z w₀ ∈ Pₙ.le) ∨
                ∃ k ∈ ZFSet.omega.{u}, ∃ sk ∈ M, sk = snocSeq nd k ∧
                  ZFSet.pair sk q' ∈ Hpos := by zfdef [hsn_d]
            exact hd.of_iff fun ρ _ ↦ or_congr Iff.rfl
              (exists_congr fun k ↦ and_congr_right fun hk ↦
                ⟨fun ⟨_, _, he, hm⟩ ↦ he ▸ hm,
                 fun hm ↦ ⟨_, snocSeq_mem hndm (TransitiveModel.trans (M := M) omega_mem hk),
                   rfl, hm⟩⟩))
            Pₙ.P_mem
          obtain ⟨q', hq'G, hq'D⟩ := hG₁.meets_dense Dw hDw_m hDw_den
          rcases (ZFSet.mem_sep.mp hq'D).2 with hnc | ⟨k, hk, hr₁H⟩
          · obtain ⟨z, hzG, hzq', hzw₀⟩ := hG₁.directed hq'G hw₀G
            exact (hnc ⟨z, hG₁.subset hzG, hzq', hzw₀⟩).elim
          · obtain ⟨hck, hrk⟩ := hch k hk
            obtain ⟨ihp, _⟩ := ih _ (hβ ▸ hrk) _ hck rfl ⟨q', hq'G, Or.inl hr₁H⟩
            exact hu_iff.mpr ⟨k, hk, ihp.mpr ⟨q', hq'G, hr₁H⟩⟩
        have hneg_i : ∀ r ∈ G₁, ZFSet.pair nd r ∈ Hneg → y ∉ apply E nd := fun r hrG hrH hm ↦ by
          obtain ⟨k, hk, hyk⟩ := hu_iff.mp hm
          obtain ⟨w₀, hw₀G, hw₀r, hw₀p⟩ := hG₁.directed hrG (hproj_mem hpG)
          have hneg_w := hDec.neg_down nd r w₀ hrH (hG₁.subset hw₀G) hw₀r
          have hDk_den : Pₙ.IsDense (ZFSet.sep (fun q' ↦ ¬ Pₙ.Compat q' w₀ ∨
              ZFSet.pair (snocSeq nd k) q' ∈ Hpos ∨
              ZFSet.pair (snocSeq nd k) q' ∈ Hneg) Pₙ.P) := fun q' hq' ↦ by
            by_cases hc' : Pₙ.Compat q' w₀
            · obtain ⟨w₁, hw₁, hw₁q', hw₁w₀⟩ := hc'
              obtain ⟨r₁, hr₁, hr₁w₁, hor⟩ :=
                hDec.dense_union_child nd hsf w₀ (hG₁.subset hw₀G) (Or.inr hneg_w) k hk
                  p (hG₀.subset hpG) hpp₀ hw₀p hFp w₁ hw₁ hw₁w₀
              exact ⟨r₁, ZFSet.mem_sep.mpr ⟨hr₁, Or.inr hor⟩, hr₁w₁.trans hw₁q'⟩
            · exact ⟨q', ZFSet.mem_sep.mpr ⟨hq', Or.inl hc'⟩, Pₙ.le_refl q' hq'⟩
          have hndm : nd ∈ M := TransitiveModel.trans (finSeqs_mem_of_mem omega_mem) hsf
          have hDk_m : ZFSet.sep (fun q' ↦ ¬ Pₙ.Compat q' w₀ ∨
              ZFSet.pair (snocSeq nd k) q' ∈ Hpos ∨
              ZFSet.pair (snocSeq nd k) q' ∈ Hneg) Pₙ.P ∈ M :=
            sep_mem_of_definable (by
              have _ := Pₙ.P_mem; have _ := Pₙ.le_mem
              have _ : Hpos ∈ M := hHpos_m; have _ : Hneg ∈ M := hHneg_m
              have _ : w₀ ∈ M := TransitiveModel.trans Pₙ.P_mem (hG₁.subset hw₀G)
              have _ : snocSeq nd k ∈ M :=
                snocSeq_mem hndm (TransitiveModel.trans (M := M) omega_mem hk)
              unfold ForcingPoset.Compat ForcingPoset.Le; zfdef) Pₙ.P_mem
          obtain ⟨q', hq'G, hq'D⟩ := hG₁.meets_dense _ hDk_m hDk_den
          obtain ⟨w, hwG, hww₀, hwq'⟩ := hG₁.directed hw₀G hq'G
          have hdec_k : ZFSet.pair (snocSeq nd k) w ∈ Hpos ∨
              ZFSet.pair (snocSeq nd k) w ∈ Hneg := by
            rcases (ZFSet.mem_sep.mp hq'D).2 with hnc | h | h
            · exact (hnc ⟨w, hG₁.subset hwG, hwq', hww₀⟩).elim
            · exact Or.inl (hDec.pos_down _ q' w h (hG₁.subset hwG) hwq')
            · exact Or.inr (hDec.neg_down _ q' w h (hG₁.subset hwG) hwq')
          have hck_neg : ZFSet.pair (snocSeq nd k) w ∈ Hneg :=
            hdec_k.resolve_left ((hDec.union nd hsf p (hG₀.subset hpG) hFp w₀
              (hG₁.subset hw₀G) hw₀p).2.2 hneg_w k hk w (hG₁.subset hwG) hww₀)
          obtain ⟨hck, hrk⟩ := hch k hk
          obtain ⟨_, ihn⟩ := ih _ (hβ ▸ hrk) _ hck rfl ⟨w, hwG, Or.inr hck_neg⟩
          exact ihn.mpr ⟨w, hwG, hck_neg⟩ hyk
        refine ⟨⟨fun hm ↦ ?_, fun ⟨r, hrG, hrH⟩ ↦ hpos_i r hrG hrH⟩,
          ⟨fun hnm ↦ hr_h.elim (fun h ↦ (hnm (hpos_i r_h hr_hG h)).elim)
            (fun h ↦ ⟨r_h, hr_hG, h⟩), fun ⟨r, hrG, hrH⟩ ↦ hneg_i r hrG hrH⟩⟩
        obtain ⟨k, hk, hyk⟩ := hu_iff.mp hm
        obtain ⟨w₀, hw₀G, hw₀h, hw₀p⟩ := hG₁.directed hr_hG (hproj_mem hpG)
        have hor₀ := hr_h.imp
          (fun h ↦ hDec.pos_down nd r_h w₀ h (hG₁.subset hw₀G) hw₀h)
          (fun h ↦ hDec.neg_down nd r_h w₀ h (hG₁.subset hw₀G) hw₀h)
        have hDk_den : Pₙ.IsDense (ZFSet.sep (fun q' ↦ ¬ Pₙ.Compat q' w₀ ∨
            ZFSet.pair (snocSeq nd k) q' ∈ Hpos ∨
            ZFSet.pair (snocSeq nd k) q' ∈ Hneg) Pₙ.P) := fun q' hq' ↦ by
          by_cases hc' : Pₙ.Compat q' w₀
          · obtain ⟨w₁, hw₁, hw₁q', hw₁w₀⟩ := hc'
            obtain ⟨r₁, hr₁, hr₁w₁, hor⟩ :=
              hDec.dense_union_child nd hsf w₀ (hG₁.subset hw₀G) hor₀ k hk
                p (hG₀.subset hpG) hpp₀ hw₀p hFp w₁ hw₁ hw₁w₀
            exact ⟨r₁, ZFSet.mem_sep.mpr ⟨hr₁, Or.inr hor⟩, hr₁w₁.trans hw₁q'⟩
          · exact ⟨q', ZFSet.mem_sep.mpr ⟨hq', Or.inl hc'⟩, Pₙ.le_refl q' hq'⟩
        have hndm : nd ∈ M := TransitiveModel.trans (finSeqs_mem_of_mem omega_mem) hsf
        have hDk_m : ZFSet.sep (fun q' ↦ ¬ Pₙ.Compat q' w₀ ∨
            ZFSet.pair (snocSeq nd k) q' ∈ Hpos ∨
            ZFSet.pair (snocSeq nd k) q' ∈ Hneg) Pₙ.P ∈ M :=
          sep_mem_of_definable (by
            have _ := Pₙ.P_mem; have _ := Pₙ.le_mem
            have _ : Hpos ∈ M := hHpos_m; have _ : Hneg ∈ M := hHneg_m
            have _ : w₀ ∈ M := TransitiveModel.trans Pₙ.P_mem (hG₁.subset hw₀G)
            have _ : snocSeq nd k ∈ M :=
              snocSeq_mem hndm (TransitiveModel.trans (M := M) omega_mem hk)
            unfold ForcingPoset.Compat ForcingPoset.Le; zfdef) Pₙ.P_mem
        obtain ⟨q', hq'G, hq'D⟩ := hG₁.meets_dense _ hDk_m hDk_den
        obtain ⟨w, hwG, hww₀, hwq'⟩ := hG₁.directed hw₀G hq'G
        have hdec_k : ZFSet.pair (snocSeq nd k) w ∈ Hpos ∨
            ZFSet.pair (snocSeq nd k) w ∈ Hneg := by
          rcases (ZFSet.mem_sep.mp hq'D).2 with hnc | h | h
          · exact (hnc ⟨w, hG₁.subset hwG, hwq', hww₀⟩).elim
          · exact Or.inl (hDec.pos_down _ q' w h (hG₁.subset hwG) hwq')
          · exact Or.inr (hDec.neg_down _ q' w h (hG₁.subset hwG) hwq')
        obtain ⟨hck, hrk⟩ := hch k hk
        obtain ⟨ihp, _⟩ := ih _ (hβ ▸ hrk) _ hck rfl ⟨w, hwG, hdec_k⟩
        obtain ⟨r₁, hr₁G, hr₁H⟩ := ihp.mp hyk
        obtain ⟨z, hzG, hzw, hzr₁⟩ := hG₁.directed hwG hr₁G
        have hor_z := hor₀.imp
          (fun h ↦ hDec.pos_down nd w₀ z h (hG₁.subset hzG) (hzw.trans hww₀))
          (fun h ↦ hDec.neg_down nd w₀ z h (hG₁.subset hzG) (hzw.trans hww₀))
        exact ⟨z, hzG, (hDec.union nd hsf p (hG₀.subset hpG) hFp z (hG₁.subset hzG)
          ((hzw.trans hww₀).trans hw₀p)).2.1 hor_z
          ⟨k, hk, hDec.pos_down _ r₁ z hr₁H (hG₁.subset hzG) hzr₁⟩⟩
  -- Root decision
  have hDr_den : Pₙ.IsDense (ZFSet.sep (fun r ↦ ¬ Pₙ.Compat r (apply emb.fn p₀) ∨
      ZFSet.pair ∅ r ∈ Hpos ∨ ZFSet.pair ∅ r ∈ Hneg) Pₙ.P) := fun r hr ↦ by
    by_cases hc' : Pₙ.Compat r (apply emb.fn p₀)
    · obtain ⟨w, hw, hwr, hwp⟩ := hc'
      obtain ⟨w', hw', hw'w, hor⟩ := hDec.dense_root w hw hwp
      exact ⟨w', ZFSet.mem_sep.mpr ⟨hw', Or.inr hor⟩, hw'w.trans hwr⟩
    · exact ⟨r, ZFSet.mem_sep.mpr ⟨hr, Or.inl hc'⟩, Pₙ.le_refl r hr⟩
  have hDr_m : ZFSet.sep (fun r ↦ ¬ Pₙ.Compat r (apply emb.fn p₀) ∨
      ZFSet.pair ∅ r ∈ Hpos ∨ ZFSet.pair ∅ r ∈ Hneg) Pₙ.P ∈ M :=
    sep_mem_of_definable (by
      have _ := Pₙ.P_mem; have _ := Pₙ.le_mem
      have _ : apply emb.fn p₀ ∈ M := TransitiveModel.trans Pₙ.P_mem (hG₁.subset hp₀_G1)
      have _ : (∅ : ZFSet.{u}) ∈ M := empty_mem M
      have _ := hHpos_m; have _ := hHneg_m
      unfold ForcingPoset.Compat ForcingPoset.Le
      zfdef) Pₙ.P_mem
  obtain ⟨r₀, hr₀G, hr₀D⟩ := hG₁.meets_dense _ hDr_m hDr_den
  have hdec0 : ZFSet.pair ∅ r₀ ∈ Hpos ∨ ZFSet.pair ∅ r₀ ∈ Hneg := by
    rcases (ZFSet.mem_sep.mp hr₀D).2 with hnc | hor
    · obtain ⟨z, hzG, hzr₀, hzp₀⟩ := hG₁.directed hr₀G hp₀_G1
      exact (hnc ⟨z, hG₁.subset hzG, hzr₀, hzp₀⟩).elim
    · exact hor
  obtain ⟨hpos0, hneg0⟩ := hmain (apply rk' ∅) ∅ hdom0 rfl ⟨r₀, hr₀G, hdec0⟩
  have hev_iff : evalCodeOn W₁ (0 + n) (val G₀ C_name) y ↔ y ∈ apply E ∅ := by
    have hE0 : HasEval W₁ (cantorRealsIn W₁) (zfNat (0 + n)) (val G₀ C_name) (apply E ∅) :=
      ⟨hC_sub, hEv₁_keep.2.1, E, hEm₁, α', hα'₁, rk', hrk'₁, hce, hdom0, rfl⟩
    refine ⟨fun ⟨B, _, hB, hyB⟩ ↦
      (hasEval_mem_iff (fun _ h ↦ h) (cantorRealsIn_mem (M := W₁))
        (zfNat_mem_omega (0 + n)) hE0 hB y hy_tup).mpr hyB,
      fun hm ↦ ⟨apply E ∅, apply_mem hEm₁ (empty_mem W₁), hE0, hm⟩⟩
  rw [hev_iff]
  constructor
  · intro hqG
    obtain ⟨w, hwG, hwq, hwp⟩ := hG₁.directed hqG hp₀_G1
    by_contra hny
    obtain ⟨r, hrG, hrH⟩ := hneg0.mp hny
    obtain ⟨z, hzG, hzw, hzr⟩ := hG₁.directed hwG hrG
    exact (hroot z (hG₁.subset hzG) (hzw.trans hwp)).1 (hzw.trans hwq)
      (hDec.neg_down ∅ r z hrH (hG₁.subset hzG) hzr)
  · intro hyE
    obtain ⟨r, hrG, hrH⟩ := hpos0.mp hyE
    by_contra hnq
    let Dq := ZFSet.sep (fun w ↦ Pₙ.Le w q ∨ ¬ Pₙ.Compat w q) Pₙ.P
    have hDq_m : Dq ∈ M := sep_mem_of_definable (by
      have _ := Pₙ.P_mem; have _ := Pₙ.le_mem
      have _ : q ∈ M := TransitiveModel.trans Pₙ.P_mem hqP
      unfold ForcingPoset.Compat ForcingPoset.Le; zfdef) Pₙ.P_mem
    obtain ⟨w, hwG, hwD⟩ := hG₁.meets_dense Dq hDq_m fun w hw ↦ by
      by_cases hc' : Pₙ.Compat w q
      · obtain ⟨z, hz, hzw, hzq⟩ := hc'
        exact ⟨z, ZFSet.mem_sep.mpr ⟨hz, Or.inl hzq⟩, hzw⟩
      · exact ⟨w, ZFSet.mem_sep.mpr ⟨hw, Or.inr hc'⟩, Pₙ.le_refl w hw⟩
    rcases (ZFSet.mem_sep.mp hwD).2 with hwq | hnc
    · exact hnq (hG₁.upward hwG hqP hwq)
    · obtain ⟨z, hzG, hzw, hzr⟩ := hG₁.directed hwG hrG
      obtain ⟨z', hz'G, hz'z, hz'p⟩ := hG₁.directed hzG hp₀_G1
      have hnc' : ¬ Pₙ.Compat z' q := fun ⟨u, hu, huz', huq⟩ ↦
        hnc ⟨u, hu, huz'.trans (hz'z.trans hzw), huq⟩
      exact (hroot z' (hG₁.subset hz'G) hz'p).2 hnc'
        (hDec.pos_down ∅ r z' hrH (hG₁.subset hz'G) (hz'z.trans hzr))

set_option linter.longDeclaration false in
/-- Uniform dual `ReadMatches`: produces a single `P₀`-name `C_name ∈ N` reading
`q ∈ (S.iters (0 + n)).poset.P ∩ N` for every `N`-generic `G_x` matching `x` and
extending `G₀ ∩ N`, and for every full generic `G₁` projecting to `G₀`. -/
theorem readMatches_both_forall_of_tower
    {S : RemapStageData s c P_tag δ}
    {params : ZFSet.{u}} {gm : GoodCutModel s θ} (mp : ModelParams S params gm)
    (R : TowerRO S)
    (h1_0N : (S.iters 0).poset.one ∈ gm.middleSubmodel)
    (h0N : (∅ : ZFSet.{u}) ∈ gm.middleSubmodel)
    {n : ℕ} (hn : 0 < n)
    (hEmb0N : (S.emb 0 n).fn ∈ gm.middleSubmodel)
    (hemb_appN : ∀ p ∈ (S.iters 0).poset.P, p ∈ gm.middleSubmodel →
      apply (S.emb 0 n).fn p ∈ gm.middleSubmodel)
    {G₀ : Set ZFSet.{u}} (hG₀ : IsGeneric (S.iters 0).poset G₀)
    {q : ZFSet.{u}} (hqP : q ∈ (S.iters (0 + n)).poset.P) (hqN : q ∈ gm.middleSubmodel) :
    ∃ C_name ∈ gm.middleSubmodel, IsName (S.iters 0).poset.P C_name ∧
      ∃ A ∈ (s.middle.extend (S.iters 0).poset hG₀).carrier,
        HasEval (s.middle.extend (S.iters 0).poset hG₀).carrier
          (cantorRealsIn (s.middle.extend (S.iters 0).poset hG₀).carrier)
          (zfNat (0 + n)) (val G₀ C_name) A ∧
        (∀ x ∈ tuples s.middle.carrier c.X (zfNat (0 + n)),
          ∀ G_x, IsElemGeneric (S.iters (0 + n)).poset gm.middleSubmodel G_x →
            MatchesBase S (0 + n) gm.middleSubmodel x G_x →
            (∀ p ∈ (S.iters 0).poset.P, p ∈ gm.middleSubmodel →
              (p ∈ G₀ ↔ ∃ r ∈ G_x, (S.iters (0 + n)).poset.Le r (apply (S.emb 0 n).fn p))) →
            (q ∈ G_x ↔ x ∈ A)) ∧
        (∀ G₁, ∀ hG₁ : IsGeneric (S.iters (0 + n)).poset G₁,
          (S.emb 0 n).preimage G₁ = G₀ →
          (q ∈ G₁ ↔ evalCodeOn (s.middle.extend (S.iters (0 + n)).poset hG₁).carrier
            (0 + n) (val G₀ C_name)
            (val (roFilter (S.iters (0 + n)).poset G₁) (iterZName S (0 + n))))) := by
  let M := s.middle.carrier
  let P₀ := (S.iters 0).poset
  let Pₙ := (S.iters (0 + n)).poset
  let emb := S.emb 0 n
  let N := gm.middleSubmodel
  have hθM := s.ground_sub gm.theta_mem
  have hθReg := mp.theta_reg_M
  have h1θ := mp.aleph1_lt_theta
  have hωθ := omega_mem_of_aleph1_mem hθReg h1θ
  have hEl := mp.elem.2.2
  have hH := heredCardLtIn_isTransitive hθM hθReg.1
  have hP₀N := mp.iterP_mem 0
  have hL₀N := mp.iterLe_mem 0
  have hPₙN := mp.iterP_mem (0 + n)
  have hLₙN := mp.iterLe_mem (0 + n)
  have hωN : ZFSet.omega.{u} ∈ N := elemSubmodel_omega_mem hθM hθReg hωθ hEl ⟨∅, h0N⟩
  have hcbN : codeBase (zfNat (0 + n)) ∈ N := codeBase_mem_N hθM hθReg hωθ hEl hωN (0 + n)
  obtain ⟨p₀, hp₀N, hp₀G, C_nice, hCN, rk_nice, hrkN, Hpos, hHpN, Hneg, hHnN, hGood⟩ :=
    exists_goodCodeDec_in_N mp R h1_0N h0N hn hEmb0N hG₀ hqP hqN
  have hCnm : C_nice ∈ M := ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hCN)).1
  have hrknm : rk_nice ∈ M := ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hrkN)).1
  have hHpm : Hpos ∈ M := ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hHpN)).1
  have hHnm : Hneg ∈ M := ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hHnN)).1
  let C_name := nameOfNice P₀.one (codeBase (zfNat (0 + n))) P₀.P C_nice
  have hCname_N : C_name ∈ N := nameOfNice_mem_N hθM hθReg hωθ hEl h1_0N hcbN hP₀N hCN
  have hCname_M : C_name ∈ M := ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hCname_N)).1
  have hCname_is : IsName P₀.P C_name := isName_nameOfNice P₀.one_mem_P
  have hC_val : val G₀ C_name = evalNicePair G₀ (codeBase (zfNat (0 + n))) C_nice :=
    val_nameOfNice hG₀ hGood.1.2.1
  have hC_sub : val G₀ C_name ⊆ codeBase (zfNat (0 + n)) := hC_val ▸ ZFSet.sep_subset
  obtain ⟨A, hAm, hEv⟩ := hasEval_of_isCodeRankNice hG₀ hp₀G hCnm hrknm hGood.1
  obtain ⟨E, _, α₀, _, rk, _, hce, hdom0, hEA⟩ := hasEval_countable_rank hEv
  have hfin_iff : ∀ {p u}, u ∈ codeBase (zfNat (0 + n)) → p ∈ P₀.P →
      (ForcesInNice P₀ (niceOfCodeName P₀ (0 + n) C_name) p u ↔ ForcesInNice P₀ C_nice p u) :=
    fun {p u} hu hp ↦ by
      have h1m : P₀.one ∈ M := TransitiveModel.trans P₀.P_mem P₀.one_mem_P
      have hum : u ∈ M := TransitiveModel.trans
        (codeBase_mem (TransitiveModel.trans omega_mem (zfNat_mem_omega (0 + n)))) hu
      exact (forcesInNice_niceOfCodeName_iff P₀ hCname_M hCname_is hu hp).trans
        ((forcesMem_iff_forall_generic s.middle P₀ hp (check_mem h1m hum) hCname_M
          (isName_check P₀.one_mem_P u) hCname_is).trans
          ((forall_congr' fun G₀' ↦ imp_congr_right fun hG₀' ↦ imp_congr_right fun _ ↦ by
            rw [val_check hG₀'.one_mem u]).trans
            (forcesInNice_niceOfCodeName_nameOfNice_iff P₀ hCnm hGood.1.2.1 hu hp)))
  have hDec : CodeDecRel s c δ emb (0 + n) (niceOfCodeName P₀ (0 + n) C_name) p₀ Hpos Hneg :=
    ⟨hGood.2.1.pos_sub, hGood.2.1.neg_sub, hGood.2.1.disj, hGood.2.1.pos_down, hGood.2.1.neg_down,
      fun t ht i hi j hj k hk p hp hF ↦ hGood.2.1.leaf t ht i hi j hj k hk p hp
        ((hfin_iff (ZFSet.pair_mem_prod.mpr ⟨ht, ZFSet.mem_union.mpr (Or.inr (ZFSet.mem_sep.mpr
          ⟨ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega 2,
            ZFSet.pair_mem_prod.mpr ⟨hi, ZFSet.pair_mem_prod.mpr ⟨hj, hk⟩⟩⟩,
            i, hi, j, hj, k, hk, rfl⟩))⟩) hp).mp hF),
      fun t ht p hp hF ↦ hGood.2.1.compl t ht p hp
        ((hfin_iff (ZFSet.pair_mem_prod.mpr ⟨ht, ZFSet.mem_union.mpr
          (Or.inl (ZFSet.mem_pair.mpr (Or.inl rfl)))⟩) hp).mp hF),
      fun t ht p hp hF ↦ hGood.2.1.union t ht p hp
        ((hfin_iff (ZFSet.pair_mem_prod.mpr ⟨ht, ZFSet.mem_union.mpr
          (Or.inl (ZFSet.mem_pair.mpr (Or.inr rfl)))⟩) hp).mp hF),
      hGood.2.1.dense_root,
      fun t ht r hr hor k hk p hp hpp₀ hrp hF ↦ hGood.2.1.dense_union_child t ht r hr hor k hk p hp
        hpp₀ hrp ((hfin_iff (ZFSet.pair_mem_prod.mpr ⟨ht, ZFSet.mem_union.mpr
          (Or.inl (ZFSet.mem_pair.mpr (Or.inr rfl)))⟩) hp).mp hF)⟩
  have hnice_N : niceOfCodeName P₀ (0 + n) C_name ∈ N :=
    niceOfCodeName_mem_N hθM hθReg hωθ hEl hP₀N hL₀N h1_0N hcbN hCname_N
  have hmem_cb_N : ∀ u ∈ val G₀ C_name, u ∈ N := fun u hu ↦
    elemSubmodel_countable_subset hθM hθReg hωθ hEl hcbN
      (codeBase_countable (zfNat_mem_omega (0 + n))) (hC_sub hu)
  have ht_sub_N := finSeqs_omega_sub_N' mp
  have hcm_ht : ∀ {a b c d : (ℕ → ZFSet.{u}) → ZFSet.{u}},
      HThetaTerm M θ a → HThetaTerm M θ b → HThetaTerm M θ c → HThetaTerm M θ d →
      HThetaFormula M θ fun ρ ↦ ∃ z ∈ c ρ, ZFSet.pair z (a ρ) ∈ d ρ ∧ ZFSet.pair z (b ρ) ∈ d ρ :=
    fun ha hb hc hd ↦ htheta_bex_st hθM hθReg hc
      ((htheta_pair_mem_st hθM hθReg hωθ (HThetaTerm.var 0) ha.shift hd.shift).and
        (htheta_pair_mem_st hθM hθReg hωθ (HThetaTerm.var 0) hb.shift hd.shift))
  have hsep_D₀ : ∀ u ∈ N, ZFSet.sep (fun q' ↦ P₀.Le q' p₀ ∧
      (ForcesInNice P₀ (niceOfCodeName P₀ (0 + n) C_name) q' u ∨
       ∀ q'' ∈ P₀.P, P₀.Le q'' q' →
         ¬ ForcesInNice P₀ (niceOfCodeName P₀ (0 + n) C_name) q'' u) ∨
      ¬ P₀.Compat q' p₀) P₀.P ∈ N := fun u huN ↦ by
    obtain ⟨φ, hφ⟩ :=
      ((htheta_pair_mem_st hθM hθReg hωθ (HThetaTerm.var 0) (HThetaTerm.var 3)
          (HThetaTerm.var 2)).and
        ((htheta_forcesInNice_st hθM hθReg hωθ (HThetaTerm.var 1) (HThetaTerm.var 2)
            (HThetaTerm.var 4) (HThetaTerm.var 0) (HThetaTerm.var 5)).or
          (htheta_ball_st hθM hθReg (HThetaTerm.var 1)
            ((htheta_pair_mem_st hθM hθReg hωθ (HThetaTerm.var 0) (HThetaTerm.var 1)
                (HThetaTerm.var 3)).imp
              (htheta_forcesInNice_st hθM hθReg hωθ (HThetaTerm.var 2) (HThetaTerm.var 3)
                (HThetaTerm.var 5) (HThetaTerm.var 0) (HThetaTerm.var 6)).not)))).or
        (hcm_ht (HThetaTerm.var 0) (HThetaTerm.var 3) (HThetaTerm.var 1) (HThetaTerm.var 2)).not
    let l : List ZFSet.{u} := [P₀.P, P₀.le, p₀, niceOfCodeName P₀ (0 + n) C_name, u]
    have hl : ∀ x ∈ l, x ∈ N := by
      intro x hx; simp only [l, List.mem_cons, List.not_mem_nil, or_false] at hx
      rcases hx with rfl | rfl | rfl | rfl | rfl <;> assumption
    refine sep_mem_N_of_realize_st hθM hθReg hEl h0N hP₀N hl (φ := φ) fun r hr ↦
      (by simp [ForcesInNice, ForcingPoset.Compat, ForcingPoset.Le, l,
        envCons_zero, envCons_succ] : _ ↔ _).trans
        (hφ _ fun i ↦ by cases i with
          | zero => exact hH _ (hEl.1 hP₀N) hr
          | succ j => exact hEl.1 (envOfList_mem_N h0N hl j)).symm
  have hsep_hit : ∀ t ∈ finSeqs ZFSet.omega.{u}, ∀ ep ∈ N,
      ZFSet.sep (fun r ↦ ¬ Pₙ.Compat r ep ∨ ZFSet.pair t r ∈ Hpos ∨ ZFSet.pair t r ∈ Hneg) Pₙ.P ∈
        N := fun t ht ep hepN ↦ by
    obtain ⟨φ, hφ⟩ :=
      (hcm_ht (HThetaTerm.var 0) (HThetaTerm.var 3) (HThetaTerm.var 1) (HThetaTerm.var 2)).not.or
        ((htheta_pair_mem_st hθM hθReg hωθ (HThetaTerm.var 4) (HThetaTerm.var 0)
            (HThetaTerm.var 5)).or
          (htheta_pair_mem_st hθM hθReg hωθ (HThetaTerm.var 4) (HThetaTerm.var 0)
            (HThetaTerm.var 6)))
    let l : List ZFSet.{u} := [Pₙ.P, Pₙ.le, ep, t, Hpos, Hneg]
    have htN : t ∈ N := ht_sub_N ht
    have hl : ∀ x ∈ l, x ∈ N := by
      intro x hx; simp only [l, List.mem_cons, List.not_mem_nil, or_false] at hx
      rcases hx with rfl | rfl | rfl | rfl | rfl | rfl <;> assumption
    refine sep_mem_N_of_realize_st hθM hθReg hEl h0N hPₙN hl (φ := φ) fun r hr ↦
      (by simp [ForcingPoset.Compat, ForcingPoset.Le, l, envCons_zero, envCons_succ] : _ ↔ _).trans
        (hφ _ fun i ↦ by cases i with
          | zero => exact hH _ (hEl.1 hPₙN) hr
          | succ j => exact hEl.1 (envOfList_mem_N h0N hl j)).symm
  have hsep_wit : ∀ t ∈ finSeqs ZFSet.omega.{u}, ∀ w₀ ∈ N,
      ZFSet.sep (fun q' ↦ ¬ Pₙ.Compat q' w₀ ∨
        ∃ k ∈ ZFSet.omega.{u}, ZFSet.pair (snocSeq t k) q' ∈ Hpos) Pₙ.P ∈ N :=
    fun t ht w₀ hw₀N ↦ by
      obtain ⟨φ, hφ⟩ :=
        (hcm_ht (HThetaTerm.var 0) (HThetaTerm.var 3) (HThetaTerm.var 1) (HThetaTerm.var 2)).not.or
          (htheta_bex_st hθM hθReg (HThetaTerm.var 4)
            (htheta_pair_mem_st hθM hθReg hωθ
              (hthetaTerm_snocSeq_st hθM hθReg hωθ (HThetaTerm.var 6) (HThetaTerm.var 0))
              (HThetaTerm.var 1) (HThetaTerm.var 7)))
      let l : List ZFSet.{u} := [Pₙ.P, Pₙ.le, w₀, ZFSet.omega.{u}, t, Hpos]
      have htN : t ∈ N := ht_sub_N ht
      have hl : ∀ x ∈ l, x ∈ N := by
        intro x hx; simp only [l, List.mem_cons, List.not_mem_nil, or_false] at hx
        rcases hx with rfl | rfl | rfl | rfl | rfl | rfl <;> assumption
      refine sep_mem_N_of_realize_st hθM hθReg hEl h0N hPₙN hl (φ := φ) fun r hr ↦
        (by simp [ForcingPoset.Compat, ForcingPoset.Le, l,
          envCons_zero, envCons_succ] : _ ↔ _).trans
          (hφ _ fun i ↦ by cases i with
            | zero => exact hH _ (hEl.1 hPₙN) hr
            | succ j => exact hEl.1 (envOfList_mem_N h0N hl j)).symm
  have hsep_q : ZFSet.sep (fun p ↦ ¬ P₀.Compat p p₀ ∨
      (P₀.Le p p₀ ∧ ∀ r ∈ Pₙ.P, Pₙ.Le r (apply emb.fn p) →
        (Pₙ.Le r q → ZFSet.pair ∅ r ∉ Hneg) ∧
        (¬ Pₙ.Compat r q → ZFSet.pair ∅ r ∉ Hpos))) P₀.P ∈ N := by
    obtain ⟨φ, hφ⟩ :=
      (hcm_ht (HThetaTerm.var 0) (HThetaTerm.var 3) (HThetaTerm.var 1) (HThetaTerm.var 2)).not.or
        ((htheta_pair_mem_st hθM hθReg hωθ (HThetaTerm.var 0) (HThetaTerm.var 3)
            (HThetaTerm.var 2)).and
          (htheta_ball_st hθM hθReg (HThetaTerm.var 4)
            ((htheta_pair_mem_st hθM hθReg hωθ (HThetaTerm.var 0)
              (HThetaTerm.apply hθM hθReg.1 (HThetaTerm.var 7) (HThetaTerm.var 1))
              (HThetaTerm.var 6)).imp
              (((htheta_pair_mem_st hθM hθReg hωθ (HThetaTerm.var 0) (HThetaTerm.var 8)
                  (HThetaTerm.var 6)).imp
                (htheta_pair_mem_st hθM hθReg hωθ (HThetaTerm.var 9) (HThetaTerm.var 0)
                  (HThetaTerm.var 10)).not).and
               ((hcm_ht (HThetaTerm.var 0) (HThetaTerm.var 8) (HThetaTerm.var 5)
                  (HThetaTerm.var 6)).not.imp
                (htheta_pair_mem_st hθM hθReg hωθ (HThetaTerm.var 9) (HThetaTerm.var 0)
                  (HThetaTerm.var 11)).not)))))
    let l : List ZFSet.{u} := [P₀.P, P₀.le, p₀, Pₙ.P, Pₙ.le, emb.fn, q, ∅, Hneg, Hpos]
    have hl : ∀ x ∈ l, x ∈ N := by
      intro x hx; simp only [l, List.mem_cons, List.not_mem_nil, or_false] at hx
      rcases hx with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> assumption
    refine sep_mem_N_of_realize_st hθM hθReg hEl h0N hP₀N hl (φ := φ) fun p hp ↦
      (by simp [ForcingPoset.Compat, ForcingPoset.Le, l, envCons_zero, envCons_succ] : _ ↔ _).trans
        (hφ _ fun i ↦ by cases i with
          | zero => exact hH _ (hEl.1 hP₀N) hp
          | succ j => exact hEl.1 (envOfList_mem_N h0N hl j)).symm
  have hsep_decq : ZFSet.sep (fun r ↦ Pₙ.Le r q ∨ ¬ Pₙ.Compat r q) Pₙ.P ∈ N := by
    obtain ⟨φ, hφ⟩ :=
      (htheta_pair_mem_st hθM hθReg hωθ (HThetaTerm.var 0) (HThetaTerm.var 3)
          (HThetaTerm.var 2)).or
        (hcm_ht (HThetaTerm.var 0) (HThetaTerm.var 3) (HThetaTerm.var 1) (HThetaTerm.var 2)).not
    let l : List ZFSet.{u} := [Pₙ.P, Pₙ.le, q]
    have hl : ∀ x ∈ l, x ∈ N := by
      intro x hx; simp only [l, List.mem_cons, List.not_mem_nil, or_false] at hx
      rcases hx with rfl | rfl | rfl <;> assumption
    refine sep_mem_N_of_realize_st hθM hθReg hEl h0N hPₙN hl (φ := φ) fun r hr ↦
      (by simp [ForcingPoset.Compat, ForcingPoset.Le, l, envCons_zero, envCons_succ] : _ ↔ _).trans
        (hφ _ fun i ↦ by cases i with
          | zero => exact hH _ (hEl.1 hPₙN) hr
          | succ j => exact hEl.1 (envOfList_mem_N h0N hl j)).symm
  refine ⟨C_name, hCname_N, hCname_is, A, hAm, hC_val ▸ hEv,
    fun x hx G_x hGx hBase hExt ↦
      readMatches_any_code mp h1_0N h0N hG₀ hx hGx hBase hExt hCname_N hCname_is
        hp₀G hqP hqN hDec (hC_val ▸ hce) hdom0 hEA hC_sub hmem_cb_N hsep_D₀ hsep_hit hsep_wit
        hsep_q hsep_decq hemb_appN
        (fun r hr hrp hrq ↦ (hGood.2.2 r hr hrp).1 hrq)
        (fun r hr hrp hnc ↦ (hGood.2.2 r hr hrp).2 hnc),
    fun G₁ hG₁ hproj ↦
      codeDec_sound_full_st hCname_M hCname_is hCnm hHpm hHnm hG₀ hp₀G hC_val hGood.1.2.1
        hGood.2.1 (hC_val ▸ hEv) hGood.2.2 hqP hG₁ hproj⟩

/-! ### 3. `HThetaFormula`s for `evalCodeOn` and `Positive` -/

/-- `HasEval W (cantorRealsIn W) (zfNat n) C A` makes `evalCodeOn W n C y`
equivalent to an `HThetaFormula` in `H(θ)^W`. -/
private theorem evalCodeOn_iff_htheta {W : Set ZFSet.{u}} [TransitiveModel W] {θ : ZFSet.{u}}
    (hθW : θ ∈ W) (hθReg : IsRegularCardinalIn W θ) (h1θ : aleph1In W ∈ θ)
    {n : ℕ} {C A y : ZFSet.{u}} (he : HasEval W (cantorRealsIn W) (zfNat n) C A)
    (hy : y ∈ tuples W (cantorRealsIn W) (zfNat n)) :
    evalCodeOn W n C y ↔
      ∃ D ∈ heredCardLtIn W θ, ∃ α ∈ heredCardLtIn W θ,
      ∃ f ∈ heredCardLtIn W θ, ∃ rk ∈ heredCardLtIn W θ,
        α.IsOrdinal ∧
        D ⊆ finSeqs ZFSet.omega.{u} ∧ (zfNat 0 : ZFSet.{u}) ∈ D ∧
        ZFSet.IsFunc D (zfNat 2) f ∧ ZFSet.IsFunc D α rk ∧
        ZFSet.pair (zfNat 0) (zfNat 1) ∈ f ∧
        ∀ t ∈ D,
          (∃ i ∈ zfNat n, ∃ j ∈ ZFSet.omega.{u}, ∃ v ∈ ZFSet.omega.{u},
            ZFSet.pair t (ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j v))) ∈ C ∧
            ((apply (apply y i) j = v ∧ ZFSet.pair t (zfNat 1) ∈ f) ∨
             (apply (apply y i) j ≠ v ∧ ZFSet.pair t (zfNat 0) ∈ f))) ∨
          (ZFSet.pair t (zfNat 0) ∈ C ∧ snocSeq t (zfNat 0) ∈ D ∧
            (∃ γ ∈ α, ∃ γ' ∈ γ, ZFSet.pair t γ ∈ rk ∧ ZFSet.pair (snocSeq t (zfNat 0)) γ' ∈ rk) ∧
            ((ZFSet.pair t (zfNat 1) ∈ f ∧ ZFSet.pair (snocSeq t (zfNat 0)) (zfNat 0) ∈ f) ∨
             (ZFSet.pair t (zfNat 0) ∈ f ∧ ZFSet.pair (snocSeq t (zfNat 0)) (zfNat 1) ∈ f))) ∨
          (ZFSet.pair t (zfNat 1) ∈ C ∧
            (∀ m ∈ ZFSet.omega.{u}, snocSeq t m ∈ D ∧
              ∃ γ ∈ α, ∃ γ' ∈ γ, ZFSet.pair t γ ∈ rk ∧ ZFSet.pair (snocSeq t m) γ' ∈ rk) ∧
            ((ZFSet.pair t (zfNat 1) ∈ f ∧
                ∃ m ∈ ZFSet.omega.{u}, ZFSet.pair (snocSeq t m) (zfNat 1) ∈ f) ∨
             (ZFSet.pair t (zfNat 0) ∈ f ∧
                ∀ m ∈ ZFSet.omega.{u}, ZFSet.pair (snocSeq t m) (zfNat 0) ∈ f))) := by
  have hωθ := omega_mem_of_aleph1_mem hθReg h1θ
  have hfsH : finSeqs ZFSet.omega.{u} ∈ heredCardLtIn W θ :=
    finSeqs_mem_heredCardLtIn hθW hθReg hωθ (omega_mem_heredCardLtIn hθW hθReg.1 hωθ)
  have h2H : zfNat.{u} 2 ∈ heredCardLtIn W θ :=
    heredCardLtIn_isTransitive hθW hθReg.1 _ (omega_mem_heredCardLtIn hθW hθReg.1 hωθ)
      (zfNat_mem_omega 2)
  have hα1H : aleph1In W ∈ heredCardLtIn W θ := aleph1In_mem_heredCardLtIn hθW hθReg.1 h1θ
  constructor
  · intro hev
    have hyA : y ∈ A := (evalCodeOn_iff_of_hasEval he).mp hev
    obtain ⟨E, hEm, α, hα1, rk, hrkm, hce, hd0, hEA⟩ := hasEval_countable_rank he
    have hDsub : dom E ⊆ finSeqs ZFSet.omega.{u} := fun s hs ↦ by
      rcases hce.node s hs with ⟨_, _, _, _, _, _, hc, _⟩ | ⟨hc, _, _, _⟩ | ⟨hc, _, _⟩ <;>
        exact (ZFSet.pair_mem_prod.mp (he.1 hc)).1
    have hDH : dom E ∈ heredCardLtIn W θ :=
      subset_mem_heredCardLtIn_of_mem hθW hθReg.1 (dom_mem hEm) hfsH hDsub
    have hαH : α ∈ heredCardLtIn W θ := heredCardLtIn_isTransitive hθW hθReg.1 _ hα1H hα1
    have hrk_f : ZFSet.IsFunc (dom E) α rk :=
      ⟨fun z hz ↦ by
          obtain ⟨a, b, rfl⟩ := hce.rFun.1 z hz
          have ha : a ∈ dom E := hce.dom_eq ▸ mem_dom.mpr ⟨b, hz⟩
          exact ZFSet.pair_mem_prod.mpr ⟨ha, apply_eq_of_mem hce.rFun hz ▸ hce.rank_mem a ha⟩,
       fun a ha ↦ by
          obtain ⟨b, hb⟩ := mem_dom.mp (hce.dom_eq.symm ▸ ha)
          exact ⟨b, hb, fun b' hb' ↦ hce.rFun.2 a b' b hb' hb⟩⟩
    have hrkH : rk ∈ heredCardLtIn W θ :=
      subset_mem_heredCardLtIn_of_mem hθW hθReg.1 hrkm
        (prod_mem_heredCardLtIn hθW hθReg hωθ hfsH hα1H)
        fun z hz ↦ let ⟨a, ha, b, hb, hze⟩ := ZFSet.mem_prod.mp (hrk_f.1 hz)
          hze ▸ ZFSet.pair_mem_prod.mpr ⟨hDsub ha, isOrdinal_aleph1In.isTransitive _ hα1 hb⟩
    let f := ZFSet.sep (fun p ↦ ∃ t ∈ dom E,
      (y ∈ apply E t ∧ p = ZFSet.pair t (zfNat 1)) ∨
      (y ∉ apply E t ∧ p = ZFSet.pair t (zfNat 0))) (ZFSet.prod (dom E) (zfNat 2))
    have hfm : f ∈ W := by
      have _ := dom_mem hEm; have _ := hEm
      have _ : y ∈ W := TransitiveModel.trans
        (tuples_mem _ cantorRealsIn_mem _ (TransitiveModel.trans omega_mem (zfNat_mem_omega n))) hy
      have _ : zfNat.{u} 0 ∈ W := TransitiveModel.trans omega_mem (zfNat_mem_omega 0)
      have _ : zfNat.{u} 1 ∈ W := TransitiveModel.trans omega_mem (zfNat_mem_omega 1)
      exact sep_mem_of_definable (by zfdef [def_app, app_mem])
        (prod_mem (dom_mem hEm) (TransitiveModel.trans omega_mem (zfNat_mem_omega 2)))
    have hfH : f ∈ heredCardLtIn W θ :=
      subset_mem_heredCardLtIn_of_mem hθW hθReg.1 hfm
        (prod_mem_heredCardLtIn hθW hθReg hωθ hfsH h2H)
        fun _ hz ↦ let ⟨a, ha, b, hb, hze⟩ := ZFSet.mem_prod.mp (ZFSet.mem_sep.mp hz).1
          hze ▸ ZFSet.pair_mem_prod.mpr ⟨hDsub ha, hb⟩
    have h02 : zfNat.{u} 0 ∈ zfNat.{u} 2 := zfNat_mem_iff.mpr (by decide)
    have h12 : zfNat.{u} 1 ∈ zfNat.{u} 2 := zfNat_mem_iff.mpr (by decide)
    have hne01 : zfNat.{u} 0 ≠ zfNat.{u} 1 := fun h ↦ by have := zfNat_injective h; omega
    have hf_f : ZFSet.IsFunc (dom E) (zfNat 2) f :=
      ⟨ZFSet.sep_subset, fun t ht ↦ by
        by_cases hyt : y ∈ apply E t
        · refine ⟨zfNat 1, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨ht, h12⟩,
            t, ht, Or.inl ⟨hyt, rfl⟩⟩, fun b hb ↦ ?_⟩
          obtain ⟨_, _, _, h⟩ := ZFSet.mem_sep.mp hb
          rcases h with ⟨_, he'⟩ | ⟨hn, he'⟩
          · exact (ZFSet.pair_inj.mp he').2
          · exact (hn ((ZFSet.pair_inj.mp he').1 ▸ hyt)).elim
        · refine ⟨zfNat 0, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨ht, h02⟩,
            t, ht, Or.inr ⟨hyt, rfl⟩⟩, fun b hb ↦ ?_⟩
          obtain ⟨_, _, _, h⟩ := ZFSet.mem_sep.mp hb
          rcases h with ⟨hp, he'⟩ | ⟨_, he'⟩
          · exact (hyt ((ZFSet.pair_inj.mp he').1 ▸ hp)).elim
          · exact (ZFSet.pair_inj.mp he').2⟩
    have h1_mem : ∀ {t}, t ∈ dom E → (ZFSet.pair t (zfNat 1) ∈ f ↔ y ∈ apply E t) :=
      fun {t} ht ↦ ⟨fun h ↦ by
          obtain ⟨_, _, _, hc⟩ := ZFSet.mem_sep.mp h
          rcases hc with ⟨hy', he'⟩ | ⟨_, he'⟩
          · exact (ZFSet.pair_inj.mp he').1 ▸ hy'
          · exact (hne01 (ZFSet.pair_inj.mp he').2.symm).elim,
        fun h ↦ ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨ht, h12⟩,
          t, ht, Or.inl ⟨h, rfl⟩⟩⟩
    have h0_mem : ∀ {t}, t ∈ dom E → (ZFSet.pair t (zfNat 0) ∈ f ↔ y ∉ apply E t) :=
      fun {t} ht ↦ ⟨fun h ↦ by
          obtain ⟨_, _, _, hc⟩ := ZFSet.mem_sep.mp h
          rcases hc with ⟨_, he'⟩ | ⟨hy', he'⟩
          · exact (hne01 (ZFSet.pair_inj.mp he').2).elim
          · exact (ZFSet.pair_inj.mp he').1 ▸ hy',
        fun h ↦ ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨ht, h02⟩,
          t, ht, Or.inr ⟨h, rfl⟩⟩⟩
    refine ⟨dom E, hDH, α, hαH, f, hfH, rk, hrkH, hce.ord, hDsub, hd0, hf_f, hrk_f,
      (h1_mem hd0).mpr (hEA.symm ▸ hyA), fun t ht ↦ ?_⟩
    rcases hce.node t ht with ⟨i, hi, j, hj, v, hv, hc, hEt⟩ | ⟨hc, hs0, hlt, hEt⟩ | ⟨hc, hch, hEt⟩
    · refine Or.inl ⟨i, hi, j, hj, v, hv, hc, ?_⟩
      by_cases heq : apply (apply y i) j = v
      · exact Or.inl ⟨heq, (h1_mem ht).mpr
          (hEt.symm ▸ by rw [cylSet, ZFSet.mem_sep]; exact ⟨hy, heq⟩)⟩
      · exact Or.inr ⟨heq, (h0_mem ht).mpr fun hm ↦ by
          rw [hEt] at hm
          rw [cylSet, ZFSet.mem_sep] at hm
          exact heq hm.2⟩
    · refine Or.inr (Or.inl ⟨hc, hs0, ⟨apply rk t, hce.rank_mem t ht,
        apply rk (snocSeq t (zfNat 0)), hlt,
        pair_apply_mem (isFunction_of_isFunc hrk_f) (by rw [dom_eq_of_isFunc hrk_f]; exact ht),
        pair_apply_mem (isFunction_of_isFunc hrk_f) (by rw [dom_eq_of_isFunc hrk_f]; exact hs0)⟩,
        ?_⟩)
      by_cases hys : y ∈ apply E (snocSeq t (zfNat 0))
      · exact Or.inr ⟨(h0_mem ht).mpr fun hm ↦ (ZFSet.mem_sdiff.mp (hEt ▸ hm)).2 hys,
          (h1_mem hs0).mpr hys⟩
      · exact Or.inl ⟨(h1_mem ht).mpr (hEt.symm ▸ ZFSet.mem_sdiff.mpr ⟨hy, hys⟩),
          (h0_mem hs0).mpr hys⟩
    · refine Or.inr (Or.inr ⟨hc, fun m hm ↦ ⟨(hch m hm).1, apply rk t, hce.rank_mem t ht,
        apply rk (snocSeq t m), (hch m hm).2,
        pair_apply_mem (isFunction_of_isFunc hrk_f) (by rw [dom_eq_of_isFunc hrk_f]; exact ht),
        pair_apply_mem (isFunction_of_isFunc hrk_f)
          (by rw [dom_eq_of_isFunc hrk_f]; exact (hch m hm).1)⟩, ?_⟩)
      by_cases hex : ∃ m ∈ ZFSet.omega.{u}, y ∈ apply E (snocSeq t m)
      · obtain ⟨m, hm, hym⟩ := hex
        exact Or.inl ⟨(h1_mem ht).mpr (hEt.symm ▸ ZFSet.mem_sep.mpr ⟨hy, m, hm, hym⟩),
          m, hm, (h1_mem (hch m hm).1).mpr hym⟩
      · push Not at hex
        exact Or.inr ⟨(h0_mem ht).mpr fun hmem ↦
            let ⟨m, hm, hym⟩ := (ZFSet.mem_sep.mp (hEt ▸ hmem)).2
            hex m hm hym,
          fun m hm ↦ (h0_mem (hch m hm).1).mpr (hex m hm)⟩
  · rintro ⟨D, hDH, α, hαH, f, hfH, rk, hrkH, hαo, _, hd0, hff, hrkf, hroot, hnode⟩
    refine (evalCodeOn_iff_pointwiseEvalRk he hy).mpr
      ⟨D, ((mem_heredCardLtIn hθW hθReg.1).mp hDH).1,
       α, ((mem_heredCardLtIn hθW hθReg.1).mp hαH).1,
       f, ((mem_heredCardLtIn hθW hθReg.1).mp hfH).1,
       rk, ((mem_heredCardLtIn hθW hθReg.1).mp hrkH).1,
       hαo, hff, hrkf, hd0, hroot, fun t ht ↦ ?_⟩
    rcases hnode t ht with hl | ⟨hc, hs0, hrk, hv⟩ | ⟨hc, hch, hv⟩
    · exact Or.inl hl
    · exact Or.inr (Or.inl ⟨hc, snocSeq t (zfNat 0), hs0, rfl, hrk, hv⟩)
    · exact Or.inr (Or.inr ⟨hc, fun m hm ↦ ⟨snocSeq t m, (hch m hm).1, rfl, (hch m hm).2⟩, hv⟩)

set_option maxHeartbeats 800000 in
-- Combines `ht_isSnocSeq_iff` and `htheta_auto` over all three Borel-code evaluation cases.
set_option linter.longDeclaration false in
/-- `HThetaFormula` asserting `evalCodeOn W n C y` (given `HasEval` for `C`). -/
private theorem ht_evalCodeOn {W : Set ZFSet.{u}} [TransitiveModel W] {θ : ZFSet.{u}}
    (hθW : θ ∈ W) (hθReg : IsRegularCardinalIn W θ) (h1θ : aleph1In W ∈ θ)
    (n : ℕ) :
    ∃ φ : ZFFormula, ∀ ρ : ℕ → ZFSet.{u}, (∀ i, ρ i ∈ heredCardLtIn W θ) →
      ρ 0 = ZFSet.omega.{u} → ρ 1 = zfNat 0 → ρ 2 = zfNat 1 → ρ 3 = zfNat 2 →
      ρ 4 = finSeqs ZFSet.omega.{u} → ρ 5 = zfNat n →
      (∃ A ∈ W, HasEval W (cantorRealsIn W) (zfNat n) (ρ 6) A) →
      ρ 7 ∈ tuples W (cantorRealsIn W) (zfNat n) →
      (Realize { z | z ∈ heredCardLtIn W θ } φ ρ ↔ evalCodeOn W n (ρ 6) (ρ 7)) := by
  have hωθ := omega_mem_of_aleph1_mem hθReg h1θ
  have hH := heredCardLtIn_isTransitive hθW hθReg.1
  have hpm : ∀ a b c : (ℕ → ZFSet.{u}) → ZFSet.{u},
      HThetaTerm W θ a → HThetaTerm W θ b → HThetaTerm W θ c →
      HThetaFormula W θ fun σ ↦ ZFSet.pair (a σ) (b σ) ∈ c σ :=
    fun _ _ _ ha hb hc ↦ HThetaFormula.mem (HThetaTerm.pair hθW hθReg hωθ ha hb) hc
  have hord : HThetaFormula W θ fun σ ↦ (σ 2).IsOrdinal :=
    ⟨⟨ZFFormula.isOrdinal 2, fun ρ hρ ↦
      ZFFormula.realize_isOrdinal (fun _ _ hx hy ↦ hH _ hx hy) (hρ 2)⟩⟩
  have hfunc : ∀ (id ic iff' : ℕ), HThetaFormula W θ fun σ ↦
      ZFSet.IsFunc (σ id) (σ ic) (σ iff') := fun id ic iff' ↦ by
    have h1 : HThetaFormula W θ fun σ ↦
        ∀ p ∈ σ iff', ∃ a ∈ σ id, ∃ b ∈ σ ic, p = ZFSet.pair a b := by htheta_auto
    have h2 : HThetaFormula W θ fun σ ↦
        ∀ a ∈ σ id, ∃ b ∈ σ ic, ZFSet.pair a b ∈ σ iff' ∧
          ∀ b' ∈ σ ic, ZFSet.pair a b' ∈ σ iff' → b' = b := by htheta_auto
    exact (h1.and h2).of_iff fun _ _ ↦
      ⟨fun ⟨ha, hb⟩ ↦ ⟨fun p hp ↦ by
          obtain ⟨a, ha', b, hb', rfl⟩ := ha p hp
          exact ZFSet.pair_mem_prod.mpr ⟨ha', hb'⟩,
        fun a ha' ↦ by
          obtain ⟨b, hb', hmem, huniq⟩ := hb a ha'
          exact ⟨b, hmem, fun b' hb'' ↦ huniq b'
            (by obtain ⟨_, _, b'', hb'', he⟩ := ha _ hb''
                exact (ZFSet.pair_inj.mp he).2 ▸ hb'') hb''⟩⟩,
       fun ⟨hs, hu⟩ ↦ ⟨fun p hp ↦ let ⟨a, ha', b, hb', he⟩ := ZFSet.mem_prod.mp (hs hp)
          ⟨a, ha', b, hb', he⟩,
        fun a ha' ↦ let ⟨b, hmem, huniq⟩ := hu a ha'
          ⟨b, (ZFSet.pair_mem_prod.mp (hs hmem)).2, hmem, fun b' _ hb'' ↦ huniq b' hb''⟩⟩⟩
  obtain ⟨φsn_neg, hφsn_neg⟩ := ht_isSnocSeq_iff hθW hθReg hωθ 0 1 7 6
  obtain ⟨φsn_un, hφsn_un⟩ := ht_isSnocSeq_iff hθW hθReg hωθ 0 2 1 7
  have hleaf_c : HThetaFormula W θ fun τ ↦
      ∃ i ∈ τ 10, ∃ j ∈ τ 5, ∃ v ∈ τ 5,
        ZFSet.pair (τ 0) (ZFSet.pair (τ 8) (ZFSet.pair i (ZFSet.pair j v))) ∈ τ 11 ∧
        (((∃ fx ∈ heredCardLtIn W θ, ZFSet.pair i fx ∈ τ 12 ∧ ZFSet.pair j v ∈ fx) ∧
            ZFSet.pair (τ 0) (τ 7) ∈ τ 2) ∨
         ((¬ ∃ fx ∈ heredCardLtIn W θ, ZFSet.pair i fx ∈ τ 12 ∧ ZFSet.pair j v ∈ fx) ∧
            ZFSet.pair (τ 0) (τ 6) ∈ τ 2)) := by
    htheta_auto
  have hneg_c : HThetaFormula W θ fun τ ↦
      ZFSet.pair (τ 0) (τ 6) ∈ τ 11 ∧
      ∃ s' ∈ τ 4,
        Realize { z | z ∈ heredCardLtIn W θ } φsn_neg (envCons s' τ) ∧
        (∃ γ ∈ τ 3, ∃ γ' ∈ γ, ZFSet.pair (τ 0) γ ∈ τ 1 ∧ ZFSet.pair s' γ' ∈ τ 1) ∧
        ((ZFSet.pair (τ 0) (τ 7) ∈ τ 2 ∧ ZFSet.pair s' (τ 6) ∈ τ 2) ∨
         (ZFSet.pair (τ 0) (τ 6) ∈ τ 2 ∧ ZFSet.pair s' (τ 7) ∈ τ 2)) := by
    let p_rk : HThetaFormula W θ fun σ ↦
        ∃ γ ∈ σ 4, ∃ γ' ∈ γ, ZFSet.pair (σ 1) γ ∈ σ 2 ∧ ZFSet.pair (σ 0) γ' ∈ σ 2 := by
      htheta_auto
    let p_val : HThetaFormula W θ fun σ ↦
        (ZFSet.pair (σ 1) (σ 8) ∈ σ 3 ∧ ZFSet.pair (σ 0) (σ 7) ∈ σ 3) ∨
        (ZFSet.pair (σ 1) (σ 7) ∈ σ 3 ∧ ZFSet.pair (σ 0) (σ 8) ∈ σ 3) := by
      htheta_auto
    have hsn : HThetaFormula W θ fun σ ↦
        Realize { z | z ∈ heredCardLtIn W θ } φsn_neg σ := ⟨⟨φsn_neg, fun _ _ ↦ Iff.rfl⟩⟩
    have hex := HThetaFormula.ex ((HThetaFormula.mem (.var 0) (.var 5)).and
      (hsn.and (p_rk.and p_val)))
    exact (hpm _ _ _ (.var 0) (.var 6) (.var 11)).and (hex.of_iff fun τ hτ ↦ by
      simp only [envCons_zero, envCons_succ]
      exact ⟨fun ⟨x, _, hx4, rest⟩ ↦ ⟨x, hx4, rest⟩,
             fun ⟨x, hx4, rest⟩ ↦ ⟨x, hH _ (hτ 4) hx4, hx4, rest⟩⟩)
  have hun_c : HThetaFormula W θ fun τ ↦
      ZFSet.pair (τ 0) (τ 7) ∈ τ 11 ∧
      (∀ m ∈ τ 5, ∃ s' ∈ τ 4,
        Realize { z | z ∈ heredCardLtIn W θ } φsn_un (envCons s' (envCons m τ)) ∧
        ∃ γ ∈ τ 3, ∃ γ' ∈ γ, ZFSet.pair (τ 0) γ ∈ τ 1 ∧ ZFSet.pair s' γ' ∈ τ 1) ∧
      ((ZFSet.pair (τ 0) (τ 7) ∈ τ 2 ∧
          ∃ m ∈ τ 5, ∃ s' ∈ τ 4,
            Realize { z | z ∈ heredCardLtIn W θ } φsn_un (envCons s' (envCons m τ)) ∧
            ZFSet.pair s' (τ 7) ∈ τ 2) ∨
       (ZFSet.pair (τ 0) (τ 6) ∈ τ 2 ∧
          ∀ m ∈ τ 5, ∃ s' ∈ τ 4,
            Realize { z | z ∈ heredCardLtIn W θ } φsn_un (envCons s' (envCons m τ)) ∧
            ZFSet.pair s' (τ 6) ∈ τ 2)) := by
    let p_rk2 : HThetaFormula W θ fun σ ↦
        ∃ γ ∈ σ 5, ∃ γ' ∈ γ, ZFSet.pair (σ 2) γ ∈ σ 3 ∧ ZFSet.pair (σ 0) γ' ∈ σ 3 := by
      htheta_auto
    have hsu : HThetaFormula W θ fun σ ↦
        Realize { z | z ∈ heredCardLtIn W θ } φsn_un σ := ⟨⟨φsn_un, fun _ _ ↦ Iff.rfl⟩⟩
    let p_m1 : HThetaFormula W θ fun σ ↦
        ∃ s' ∈ σ 5,
          Realize { z | z ∈ heredCardLtIn W θ } φsn_un (envCons s' σ) ∧
          ZFSet.pair s' (σ 8) ∈ σ 3 :=
      (HThetaFormula.ex ((HThetaFormula.mem (.var 0) (.var 6)).and
        (hsu.and (hpm _ _ _ (.var 0) (.var 9) (.var 4))))).of_iff fun σ hσ ↦ by
        simp only [envCons_zero, envCons_succ]
        exact ⟨fun ⟨x, _, hx5, rest⟩ ↦ ⟨x, hx5, rest⟩,
               fun ⟨x, hx5, rest⟩ ↦ ⟨x, hH _ (hσ 5) hx5, hx5, rest⟩⟩
    let p_m0 : HThetaFormula W θ fun σ ↦
        ∃ s' ∈ σ 5,
          Realize { z | z ∈ heredCardLtIn W θ } φsn_un (envCons s' σ) ∧
          ZFSet.pair s' (σ 7) ∈ σ 3 :=
      (HThetaFormula.ex ((HThetaFormula.mem (.var 0) (.var 6)).and
        (hsu.and (hpm _ _ _ (.var 0) (.var 8) (.var 4))))).of_iff fun σ hσ ↦ by
        simp only [envCons_zero, envCons_succ]
        exact ⟨fun ⟨x, _, hx5, rest⟩ ↦ ⟨x, hx5, rest⟩,
               fun ⟨x, hx5, rest⟩ ↦ ⟨x, hH _ (hσ 5) hx5, hx5, rest⟩⟩
    have h1 : HThetaFormula W θ fun τ ↦
        ∀ m ∈ τ 5, ∃ s' ∈ τ 4,
          Realize { z | z ∈ heredCardLtIn W θ } φsn_un (envCons s' (envCons m τ)) ∧
          ∃ γ ∈ τ 3, ∃ γ' ∈ γ, ZFSet.pair (τ 0) γ ∈ τ 1 ∧ ZFSet.pair s' γ' ∈ τ 1 :=
      (HThetaFormula.all ((HThetaFormula.mem (.var 0) (.var 6)).imp
        (HThetaFormula.ex ((HThetaFormula.mem (.var 0) (.var 6)).and
          (hsu.and p_rk2))))).of_iff fun τ hτ ↦ by
        simp only [envCons_zero, envCons_succ]
        exact ⟨fun h m hm ↦ let ⟨s', _, hs', rest⟩ := h m (hH _ (hτ 5) hm) hm; ⟨s', hs', rest⟩,
               fun h m _ hm ↦ let ⟨s', hs', rest⟩ := h m hm; ⟨s', hH _ (hτ 4) hs', hs', rest⟩⟩
    have h2l : HThetaFormula W θ fun τ ↦
        ZFSet.pair (τ 0) (τ 7) ∈ τ 2 ∧ ∃ m ∈ τ 5, ∃ s' ∈ τ 4,
          Realize { z | z ∈ heredCardLtIn W θ } φsn_un (envCons s' (envCons m τ)) ∧
          ZFSet.pair s' (τ 7) ∈ τ 2 :=
      (hpm _ _ _ (.var 0) (.var 7) (.var 2)).and
        ((HThetaFormula.ex ((HThetaFormula.mem (.var 0) (.var 6)).and p_m1)).of_iff fun τ hτ ↦ by
          simp only [envCons_zero, envCons_succ]
          exact ⟨fun ⟨m, _, hm, rest⟩ ↦ ⟨m, hm, rest⟩,
                 fun ⟨m, hm, rest⟩ ↦ ⟨m, hH _ (hτ 5) hm, hm, rest⟩⟩)
    have h2r : HThetaFormula W θ fun τ ↦
        ZFSet.pair (τ 0) (τ 6) ∈ τ 2 ∧ ∀ m ∈ τ 5, ∃ s' ∈ τ 4,
          Realize { z | z ∈ heredCardLtIn W θ } φsn_un (envCons s' (envCons m τ)) ∧
          ZFSet.pair s' (τ 6) ∈ τ 2 :=
      (hpm _ _ _ (.var 0) (.var 6) (.var 2)).and
        ((HThetaFormula.all ((HThetaFormula.mem (.var 0) (.var 6)).imp p_m0)).of_iff fun τ hτ ↦ by
          simp only [envCons_zero, envCons_succ]
          exact ⟨fun h m hm ↦ h m (hH _ (hτ 5) hm) hm,
                 fun h m _ hm ↦ h m hm⟩)
    exact (hpm _ _ _ (.var 0) (.var 7) (.var 11)).and (h1.and (h2l.or h2r))
  have hDsub_f : HThetaFormula W θ fun σ ↦ ∀ t ∈ σ 3, t ∈ σ 8 := by htheta_auto
  let hfull := HThetaFormula.ex (HThetaFormula.ex (HThetaFormula.ex (HThetaFormula.ex
    (hord.and (hDsub_f.and ((HThetaFormula.mem (.var 5) (.var 3)).and
      ((hfunc 3 7 1).and ((hfunc 3 2 0).and
        ((hpm _ _ _ (.var 5) (.var 6) (.var 1)).and
          (HThetaFormula.all ((HThetaFormula.mem (.var 0) (.var 4)).imp
            (hleaf_c.or (hneg_c.or hun_c)))))))))))))
  obtain ⟨φfull, hφfull⟩ := hfull.exists_formula
  refine ⟨φfull, fun ρ hρ hω h0 h1 h2 hfs hn he hy ↦ ?_⟩
  obtain ⟨A, _, hA⟩ := he
  rw [hφfull ρ hρ, evalCodeOn_iff_htheta hθW hθReg h1θ hA hy]
  have h0w : zfNat.{u} 0 ∈ ZFSet.omega.{u} := zfNat_mem_omega 0
  have hpair_eq : ∀ {i j v : ZFSet.{u}}, i ∈ zfNat n → j ∈ ZFSet.omega.{u} →
      ((∃ fx ∈ heredCardLtIn W θ, ZFSet.pair i fx ∈ ρ 7 ∧ ZFSet.pair j v ∈ fx) ↔
       apply (apply (ρ 7) i) j = v) := fun {i j v} hi hj ↦ by
    have huf := (mem_tuples cantorRealsIn_mem (zfNat_mem_omega n)).mp hy
    have hfi := (mem_cantorRealsIn.mp (apply_mem_codomain huf hi)).2
    constructor
    · rintro ⟨fx, _, hifx, hjv⟩
      have hfx : fx = apply (ρ 7) i := (apply_eq_of_mem (isFunction_of_isFunc huf) hifx).symm
      exact apply_eq_of_mem (isFunction_of_isFunc hfi) (hfx ▸ hjv)
    · intro happ
      have hifx := pair_apply_mem (isFunction_of_isFunc huf) ((dom_eq_of_isFunc huf).symm ▸ hi)
      have hfxH := hH _ (hH _ (hH _ (hρ 7) hifx) (ZFSet.mem_pair.mpr (.inr rfl)))
        (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl))
      exact ⟨apply (ρ 7) i, hfxH, hifx,
        happ ▸ pair_apply_mem (isFunction_of_isFunc hfi) ((dom_eq_of_isFunc hfi).symm ▸ hj)⟩
  refine exists_congr fun D ↦ and_congr_right fun hDH ↦
    exists_congr fun α ↦ and_congr_right fun hαH ↦
    exists_congr fun f ↦ and_congr_right fun hfH ↦
    exists_congr fun rk ↦ and_congr_right fun hrkH ↦ ?_
  have hσH : ∀ i, envCons rk (envCons f (envCons α (envCons D ρ))) i ∈ heredCardLtIn W θ :=
    fun i ↦ by rcases i with _ | _ | _ | _ | j <;> simp [envCons_zero, envCons_succ, *]
  simp only [envCons_zero, envCons_succ, hω, h0, h1, h2, hfs, hn]
  refine and_congr_right fun _ ↦ and_congr_right fun hDsub ↦
    and_congr_right fun _ ↦ and_congr_right fun _ ↦
    and_congr_right fun _ ↦ and_congr_right fun _ ↦ ?_
  constructor
  · intro hall t ht
    have htD := hDsub t ht
    have htH := hH _ hDH ht
    have hτH : ∀ i, envCons t (envCons rk (envCons f (envCons α (envCons D ρ)))) i ∈
        heredCardLtIn W θ :=
      fun i ↦ by rcases i with _ | j <;> simp [envCons_zero, envCons_succ, htH, hσH]
    rcases hall t htH ht with hl | hn' | hu
    · obtain ⟨i, hi, j, hj, v, hv, hc, hval⟩ := hl
      exact Or.inl ⟨i, hi, j, hj, v, hv, hc,
        hval.imp (And.imp_left (hpair_eq hi hj).mp)
          (And.imp_left fun hne he' ↦ hne ((hpair_eq hi hj).mpr he'))⟩
    · obtain ⟨hc, s', hs', hsn, hrk, hval⟩ := hn'
      let τenv := envCons t (envCons rk (envCons f (envCons α (envCons D ρ))))
      have hs'eq : envCons s' τenv 0 = snocSeq (envCons s' τenv 1) (envCons s' τenv 7) :=
        (hφsn_neg (envCons s' τenv)
          (fun i ↦ by
            cases i with
            | zero => exact hH _ hDH hs'
            | succ j => exact hτH j)
          (by change ρ 0 = _; exact hω)
          (by change t ∈ _; exact htD)
          (by change ρ 1 ∈ _; rw [h0]; exact h0w)).mp hsn
      have hs'eq' : s' = snocSeq t (zfNat 0) := by
        change s' = snocSeq t (ρ 1) at hs'eq; rwa [h0] at hs'eq
      subst hs'eq'
      exact Or.inr (Or.inl ⟨hc, hs', hrk, hval⟩)
    · obtain ⟨hc, hch, hval⟩ := hu
      let τenv := envCons t (envCons rk (envCons f (envCons α (envCons D ρ))))
      have hch' : ∀ m ∈ ZFSet.omega.{u}, snocSeq t m ∈ D ∧
          ∃ γ ∈ α, ∃ γ' ∈ γ, ZFSet.pair t γ ∈ rk ∧ ZFSet.pair (snocSeq t m) γ' ∈ rk :=
        fun m hm ↦ by
          have hmH := hH _ (by rw [← hω]; exact hρ 0) hm
          obtain ⟨s', hs', hsn, hrk⟩ := hch m hm
          have hs'eq : envCons s' (envCons m τenv) 0 =
              snocSeq (envCons s' (envCons m τenv) 2) (envCons s' (envCons m τenv) 1) :=
            (hφsn_un (envCons s' (envCons m τenv))
              (fun i ↦ by
                cases i with
                | zero => exact hH _ hDH hs'
                | succ i' => cases i' with
                  | zero => exact hmH
                  | succ j => exact hτH j)
              (by change ρ 0 = _; exact hω)
              (by change t ∈ _; exact htD)
              (by change m ∈ _; exact hm)).mp hsn
          change s' = snocSeq t m at hs'eq
          subst hs'eq; exact ⟨hs', hrk⟩
      refine Or.inr (Or.inr ⟨hc, hch', ?_⟩)
      rcases hval with ⟨hf1, m, hm, s', hs', hsn, hs1⟩ | ⟨hf0, hall0⟩
      · have hmH := hH _ (by rw [← hω]; exact hρ 0) hm
        have hs'eq : envCons s' (envCons m τenv) 0 =
            snocSeq (envCons s' (envCons m τenv) 2) (envCons s' (envCons m τenv) 1) :=
          (hφsn_un (envCons s' (envCons m τenv))
            (fun i ↦ by
              cases i with
              | zero => exact hH _ hDH hs'
              | succ i' => cases i' with
                | zero => exact hmH
                | succ j => exact hτH j)
            (by change ρ 0 = _; exact hω)
            (by change t ∈ _; exact htD)
            (by change m ∈ _; exact hm)).mp hsn
        change s' = snocSeq t m at hs'eq
        subst hs'eq; exact Or.inl ⟨hf1, m, hm, hs1⟩
      · refine Or.inr ⟨hf0, fun m hm ↦ ?_⟩
        have hmH := hH _ (by rw [← hω]; exact hρ 0) hm
        obtain ⟨s', hs', hsn, hs0⟩ := hall0 m hm
        have hs'eq : envCons s' (envCons m τenv) 0 =
            snocSeq (envCons s' (envCons m τenv) 2) (envCons s' (envCons m τenv) 1) :=
          (hφsn_un (envCons s' (envCons m τenv))
            (fun i ↦ by
              cases i with
              | zero => exact hH _ hDH hs'
              | succ i' => cases i' with
                | zero => exact hmH
                | succ j => exact hτH j)
            (by change ρ 0 = _; exact hω)
            (by change t ∈ _; exact htD)
            (by change m ∈ _; exact hm)).mp hsn
        change s' = snocSeq t m at hs'eq
        subst hs'eq; exact hs0
  · intro hall t htH ht
    have htD := hDsub t ht
    let τenv := envCons t (envCons rk (envCons f (envCons α (envCons D ρ))))
    have hτH : ∀ i, τenv i ∈ heredCardLtIn W θ :=
      fun i ↦ by
        cases i with
        | zero => exact htH
        | succ j => exact hσH j
    rcases hall t ht with hl | hn' | hu
    · obtain ⟨i, hi, j, hj, v, hv, hc, hval⟩ := hl
      exact Or.inl ⟨i, hi, j, hj, v, hv, hc,
        hval.imp (And.imp_left (hpair_eq hi hj).mpr)
          (And.imp_left fun hne he' ↦ hne ((hpair_eq hi hj).mp he'))⟩
    · obtain ⟨hc, hs0, hrk, hval⟩ := hn'
      have hs'H := hH _ hDH hs0
      exact Or.inr (Or.inl ⟨hc, snocSeq t (zfNat 0), hs0,
        (hφsn_neg (envCons (snocSeq t (zfNat 0)) τenv)
          (fun i ↦ by
            cases i with
            | zero => exact hs'H
            | succ j => exact hτH j)
          (by change ρ 0 = _; exact hω)
          (by change t ∈ _; exact htD)
          (by change ρ 1 ∈ _; rw [h0]; exact h0w)).mpr
          (by change snocSeq t (zfNat 0) = snocSeq t (ρ 1); rw [h0]),
        hrk, hval⟩)
    · obtain ⟨hc, hch, hval⟩ := hu
      have hch' : ∀ m ∈ ZFSet.omega.{u},
          ∃ s' ∈ D, Realize { z | z ∈ heredCardLtIn W θ } φsn_un
              (envCons s' (envCons m τenv)) ∧
            ∃ γ ∈ α, ∃ γ' ∈ γ, ZFSet.pair t γ ∈ rk ∧ ZFSet.pair s' γ' ∈ rk :=
        fun m hm ↦ by
          have hmH := hH _ (by rw [← hω]; exact hρ 0) hm
          obtain ⟨hsm, hrk⟩ := hch m hm
          have hs'H := hH _ hDH hsm
          exact ⟨snocSeq t m, hsm,
            (hφsn_un (envCons (snocSeq t m) (envCons m τenv))
              (fun i ↦ by
                cases i with
                | zero => exact hs'H
                | succ i' => cases i' with
                  | zero => exact hmH
                  | succ j => exact hτH j)
              (by change ρ 0 = _; exact hω)
              (by change t ∈ _; exact htD)
              (by change m ∈ _; exact hm)).mpr rfl, hrk⟩
      refine Or.inr (Or.inr ⟨hc, hch', ?_⟩)
      rcases hval with ⟨hf1, m, hm, hm1⟩ | ⟨hf0, hall0⟩
      · have hmH := hH _ (by rw [← hω]; exact hρ 0) hm
        have hsm := (hch m hm).1
        have hs'H := hH _ hDH hsm
        exact Or.inl ⟨hf1, m, hm, snocSeq t m, hsm,
          (hφsn_un (envCons (snocSeq t m) (envCons m τenv))
            (fun i ↦ by
              cases i with
              | zero => exact hs'H
              | succ i' => cases i' with
                | zero => exact hmH
                | succ j => exact hτH j)
            (by change ρ 0 = _; exact hω)
            (by change t ∈ _; exact htD)
            (by change m ∈ _; exact hm)).mpr rfl, hm1⟩
      · refine Or.inr ⟨hf0, fun m hm ↦ ?_⟩
        have hmH := hH _ (by rw [← hω]; exact hρ 0) hm
        have hsm := (hch m hm).1
        have hs'H := hH _ hDH hsm
        exact ⟨snocSeq t m, hsm,
          (hφsn_un (envCons (snocSeq t m) (envCons m τenv))
            (fun i ↦ by
              cases i with
              | zero => exact hs'H
              | succ i' => cases i' with
                | zero => exact hmH
                | succ j => exact hτH j)
            (by change ρ 0 = _; exact hω)
            (by change t ∈ _; exact htD)
            (by change m ∈ _; exact hm)).mpr rfl, hall0 m hm⟩

/-- Every countable subset of `X ∈ H(θ)^W` in `W` lies in `H(θ)^W`,
together with any witnessing injection into `ω`. -/
private theorem countable_sub_mem_H {W : Set ZFSet.{u}} [TransitiveModel W] {θ X D : ZFSet.{u}}
    (hθW : θ ∈ W) (hθReg : IsRegularCardinalIn W θ) (hωθ : ZFSet.omega.{u} ∈ θ)
    (hXH : X ∈ heredCardLtIn W θ) (hDm : D ∈ W) (hDX : D ⊆ X) (hDc : IsCountableIn W D) :
    D ∈ heredCardLtIn W θ ∧ ∃ f ∈ heredCardLtIn W θ, ZFSet.IsFunc D ZFSet.omega.{u} f ∧
      IsInjection D ZFSet.omega.{u} f := by
  have hDH := subset_mem_heredCardLtIn_of_mem hθW hθReg.1 hDm hXH hDX
  obtain ⟨f, hfm, hff, hfi⟩ := hDc
  have hωH := omega_mem_heredCardLtIn hθW hθReg.1 hωθ
  have hfH := subset_mem_heredCardLtIn_of_mem hθW hθReg.1 hfm
    (prod_mem_heredCardLtIn hθW hθReg hωθ hXH hωH)
    fun _ hz ↦ let ⟨a, ha, b, hb, he⟩ := ZFSet.mem_prod.mp (hff.1 hz)
      he ▸ ZFSet.pair_mem_prod.mpr ⟨hDX ha, hb⟩
  exact ⟨hDH, f, hfH, hff, ⟨hff, hfi⟩⟩

/-- `HThetaFormula` asserting `Positive W X (zfNat m) A`. -/
private theorem ht_positive_nat {W : Set ZFSet.{u}} [TransitiveModel W] {θ : ZFSet.{u}}
    (hθW : θ ∈ W) (hθReg : IsRegularCardinalIn W θ) (hωθ : ZFSet.omega.{u} ∈ θ)
    (m : ℕ) (iX im iA iT iω : ℕ) :
    ∃ φ : ZFFormula, ∀ ρ : ℕ → ZFSet.{u}, (∀ i, ρ i ∈ heredCardLtIn W θ) →
      ρ iω = ZFSet.omega.{u} → ρ im = zfNat m → ρ iX ∈ heredCardLtIn W θ →
      ρ iT = tuples W (ρ iX) (zfNat m) →
      (Realize { z | z ∈ heredCardLtIn W θ } φ ρ ↔ Positive W (ρ iX) (zfNat m) (ρ iA)) := by
  have hH := heredCardLtIn_isTransitive hθW hθReg.1
  have hinj : HThetaFormula W θ fun τ ↦
      ∃ f ∈ heredCardLtIn W θ,
        (∀ p ∈ f, ∃ a ∈ τ 0, ∃ b ∈ τ (iω + 1), p = ZFSet.pair a b) ∧
        (∀ a ∈ τ 0, ∃ b ∈ τ (iω + 1), ZFSet.pair a b ∈ f ∧
          ∀ b' ∈ τ (iω + 1), ZFSet.pair a b' ∈ f → b' = b) ∧
        ∀ a₁ ∈ τ 0, ∀ a₂ ∈ τ 0, ∀ b ∈ τ (iω + 1),
          ZFSet.pair a₁ b ∈ f → ZFSet.pair a₂ b ∈ f → a₁ = a₂ := by
    htheta_auto
  have hdist : HThetaFormula W θ fun υ ↦
      ∀ i ∈ υ (im + 2), ∀ j ∈ υ (im + 2),
        (∃ y ∈ heredCardLtIn W θ, ZFSet.pair i y ∈ υ 0 ∧ ZFSet.pair j y ∈ υ 0) → i = j := by
    htheta_auto
  have hav : HThetaFormula W θ fun υ ↦
      ∀ i ∈ υ (im + 2), ¬ ∃ d ∈ υ 1, ZFSet.pair i d ∈ υ 0 := by
    htheta_auto
  have hsub : HThetaFormula W θ fun τ ↦ ∀ d ∈ τ 0, d ∈ τ (iX + 1) := by htheta_auto
  let hbody := HThetaFormula.all ((hsub.and hinj).imp
    (HThetaFormula.ex ((HThetaFormula.mem (.var 0) (.var (iT + 2))).and
      (hdist.and (hav.and (HThetaFormula.mem (.var 0) (.var (iA + 2))))))))
  obtain ⟨φbody, hφbody⟩ := hbody.exists_formula
  refine ⟨φbody, fun ρ hρ hω hm hXH hTeq ↦ ?_⟩
  rw [hφbody ρ hρ]
  unfold Positive
  have hXm := ((mem_heredCardLtIn hθW hθReg.1).mp hXH).1
  have htp_pair : ∀ {t i : ZFSet.{u}}, t ∈ tuples W (ρ iX) (zfNat m) → i ∈ zfNat m →
      (∀ d, ZFSet.pair i d ∈ t ↔ d = apply t i) := fun {t i} ht hi d ↦ by
    have htf := (mem_tuples hXm (zfNat_mem_omega m)).mp ht
    exact ⟨fun hd ↦ (apply_eq_of_mem (isFunction_of_isFunc htf) hd).symm,
      fun he ↦ he ▸ pair_apply_mem (isFunction_of_isFunc htf) ((dom_eq_of_isFunc htf).symm ▸ hi)⟩
  constructor
  · intro hall D hDm hDX hDc
    obtain ⟨hDH, f, hfH, hff, hfi⟩ := countable_sub_mem_H hθW hθReg hωθ hXH hDm hDX hDc
    obtain ⟨t, htH, htT, hd, hav', htA⟩ := hall D hDH ⟨hDX, f, hfH,
      fun p hp ↦ by
        obtain ⟨a, ha, b, hb, he⟩ := ZFSet.mem_prod.mp (hff.1 hp)
        exact ⟨a, ha, b, by simp only [envCons_succ]; rw [hω]; exact hb, he⟩,
      fun a ha ↦ by
        obtain ⟨b, hm', hu⟩ := hff.2 a ha
        exact ⟨b, by simp only [envCons_succ]; rw [hω]
                     exact (ZFSet.pair_mem_prod.mp (hff.1 hm')).2, hm',
          fun b' _ hm'' ↦ hu b' hm''⟩,
      fun a₁ ha₁ a₂ ha₂ b hb hm₁ hm₂ ↦
        hfi.2 a₁ ha₁ a₂ ha₂ b (by simp only [envCons_succ] at hb; rwa [hω] at hb) hm₁ hm₂⟩
    simp only [envCons_zero, envCons_succ] at htT hd hav' htA
    rw [hTeq] at htT
    refine ⟨t, htT, fun i hi j hj heq ↦ hd i (hm ▸ hi) j (hm ▸ hj) ?_,
      fun i hi hmem ↦ hav' i (hm ▸ hi) ⟨apply t i, hmem, (htp_pair htT hi (apply t i)).mpr rfl⟩,
      htA⟩
    have h1 := (htp_pair htT hi (apply t i)).mpr rfl
    have h2 := (htp_pair htT hj (apply t i)).mpr heq
    have hyH := hH _ (hH _ (hH _ htH h1) (ZFSet.mem_pair.mpr (.inr rfl)))
      (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl))
    exact ⟨apply t i, hyH, h1, h2⟩
  · intro hall D hDH ⟨hDX, ⟨f, hfH, h1, h2, h3⟩⟩
    have hDc : IsCountableIn W D :=
      ⟨f, ((mem_heredCardLtIn hθW hθReg.1).mp hfH).1,
        ⟨fun p hp ↦ let ⟨a, ha, b, hb, he⟩ := h1 p hp
          he ▸ ZFSet.pair_mem_prod.mpr ⟨ha, hω ▸ hb⟩,
         fun a ha ↦ let ⟨b, hb, hm', hu⟩ := h2 a ha
          ⟨b, hm', fun b' hm'' ↦ hu b' (by
            obtain ⟨_, _, b'', hb'', he⟩ := h1 _ hm''
            exact (ZFSet.pair_inj.mp he).2 ▸ hb'') hm''⟩⟩,
        fun a₁ ha₁ a₂ ha₂ b hb hm₁ hm₂ ↦
          h3 a₁ ha₁ a₂ ha₂ b (by simp only [envCons_succ]; rwa [hω]) hm₁ hm₂⟩
    obtain ⟨t, htT, hd, hav', htA⟩ := hall D ((mem_heredCardLtIn hθW hθReg.1).mp hDH).1 hDX hDc
    have htr : t ∈ ρ iT := by rwa [hTeq]
    have htH : t ∈ heredCardLtIn W θ := hH _ (hρ iT) htr
    refine ⟨t, htH, ?_, ?_, ?_, ?_⟩
    · simp only [envCons_zero, envCons_succ]; exact htr
    · simp only [envCons_zero, envCons_succ]
      intro i hi j hj ⟨y, _, hy1, hy2⟩
      exact hd i (hm ▸ hi) j (hm ▸ hj) (((htp_pair htT (hm ▸ hi) y).mp hy1).symm.trans
        ((htp_pair htT (hm ▸ hj) y).mp hy2))
    · simp only [envCons_zero, envCons_succ]
      intro i hi ⟨d, hd', hyd⟩
      exact hav' i (hm ▸ hi) (((htp_pair htT (hm ▸ hi) d).mp hyd) ▸ hd')
    · simp only [envCons_zero, envCons_succ]; exact htA

/-! ### 4. `elemExtAt_of_towerRO_hasPosExt` and `hasIndExt_borel_step` -/

set_option maxHeartbeats 800000 in
-- Combines `elemSubmodel_W0`, `ht_evalCodeOn`, `ht_positive_nat`, and `R'.code_pos_mem_quotient`.
set_option linter.longDeclaration false in
/-- Statement 3 (`ElemExtAt`) holds for any stage `S'` equipped with `R' : TowerRO S'`,
`HasPosExt`, `Sections`, and `hpow_P0'`, with arbitrary countable `V₀ ⊆ c.X` in `s.middle`. -/
theorem elemExtAt_of_towerRO_hasPosExt
    {δ' : ZFSet.{u}} {S' : RemapStageData s c P_tag δ'}
    {params' : ZFSet.{u}} {gm : GoodCutModel s θ} (mp' : ModelParams S' params' gm)
    (R' : TowerRO S')
    (hpow_P0' : TransitiveModel.powersetIn s.middle.carrier (S'.iters 0).poset.P ∈
      heredCardLtIn s.middle.carrier θ)
    (hEmbN' : ∀ n k, (S'.emb n k).fn ∈ gm.middleSubmodel)
    (hpair_emb_N' : ∀ n k, ∀ p ∈ (S'.iters n).poset.P, p ∈ gm.middleSubmodel →
      apply (S'.emb n k).fn p ∈ gm.middleSubmodel)
    {G₀' : Set ZFSet.{u}} (hG₀' : IsGeneric (S'.iters 0).poset G₀')
    (hpe₀' : HasPosExt (s.middle.extend (S'.iters 0).poset hG₀').carrier c.X)
    (hsec₀' : CaptureTraces.Sections (s.middle.extend (S'.iters 0).poset hG₀').carrier c.X)
    {V₀ : ZFSet.{u}} (hV₀M : V₀ ∈ s.middle.carrier) (hV₀sub : V₀ ⊆ c.X)
    (hV₀cnt : IsCountableIn s.middle.carrier V₀) :
    ElemExtAt S' gm G₀' hG₀' V₀ := by
  let M := s.middle
  let N := gm.middleSubmodel
  let P₀' := (S'.iters 0).poset
  let W₀' := (M.extend P₀' hG₀').carrier
  let N₀' := genericSubmodel P₀' N G₀'
  have hθM := s.ground_sub gm.theta_mem
  have hθReg := mp'.theta_reg_M
  have h1θ := mp'.aleph1_lt_theta
  have hωθ := omega_mem_of_aleph1_mem hθReg h1θ
  have hEl := mp'.elem.2.2
  have hH_M := heredCardLtIn_isTransitive hθM hθReg.1
  have hMW₀' : M.carrier ⊆ W₀' := subset_genericExtension P₀' hG₀'.one_mem
  have h1θ_g : aleph1In s.ground.carrier ∈ θ := by
    have hfix0 := fixed_closed (chain_prep aleph2In_mem) s.generic
    rw [← hfix0.aleph1]; exact h1θ
  have hXN : c.X ∈ N := gm.M₀_subset_middleSubmodel h1θ_g mp'.X_mem
  have hXm : c.X ∈ M.carrier := s.ground_sub c.mem_X
  have hXW₀' : c.X ∈ W₀' := hMW₀' hXm
  have hXsub₀ : c.X ⊆ cantorRealsIn W₀' :=
    (baseTowerLift s c).X_sub_cantor.trans (cantorRealsIn_sub_of_subset hMW₀')
  have h1_0N := iter_one_mem_elem mp' 0
  have h0N := empty_mem_N' mp'
  have hωN : ZFSet.omega.{u} ∈ N := elemSubmodel_omega_mem hθM hθReg hωθ hEl ⟨∅, h0N⟩
  have hEmb0N' : ∀ j, (S'.emb 0 j).fn ∈ N := fun j ↦ hEmbN' 0 j
  have hemb_appN' : ∀ j, ∀ p ∈ P₀'.P, p ∈ N → apply (S'.emb 0 j).fn p ∈ N :=
    fun j p hp hpN ↦ hpair_emb_N' 0 j p hp hpN
  have hEl₀' := (elemSubmodel_W0 mp' hpow_P0' hG₀').2.2
  have hθReg₀' := isRegularCardinalIn_of_ccc_st hθM hθReg hωθ (S'.cccs 0) hG₀'
  have h1θ₀' : aleph1In W₀' ∈ θ := by
    have hEq := CaptureFinal.ccc_preserves_aleph1 P₀' (S'.cccs 0) hG₀'
    rw [hEq]; exact h1θ
  have hH_sub := heredCardLtIn_mono_ccc hθM hθReg (S'.cccs 0) hG₀'
  have hN_sub_N₀' : ∀ z ∈ N, z ∈ N₀' := fun z hz ↦ by
    have hchN : check P₀'.one z ∈ N := by
      have hcH := check_mem_heredCardLtIn hθM hθReg hωθ (hEl.1 h1_0N) (hEl.1 hz)
      have hfc : HThetaFormula M.carrier θ (fun ρ ↦ ρ 0 = check (ρ 1) (ρ 2)) :=
        HThetaFormula.eq (.var 0) (HThetaTerm.check hθM hθReg hωθ (.var 1) (.var 2))
      obtain ⟨ch, hchN, hche⟩ := elem_witness_of_HTheta hθM hθReg hωθ hEl hfc
        (l := [P₀'.one, z])
        (by intro w hw; simp only [List.mem_cons, List.not_mem_nil, or_false] at hw
            rcases hw with rfl | rfl
            · exact h1_0N
            · exact hz)
        ⟨∅, h0N⟩ ⟨check P₀'.one z, hcH, rfl⟩
      exact hche ▸ hchN
    exact (mem_genericSubmodel_iff P₀' hG₀'.one_mem).mpr
      ⟨check P₀'.one z, hchN, isName_check P₀'.one_mem_P z, val_check hG₀'.one_mem z⟩
  have hN₀'_inter : ∀ z ∈ heredCardLtIn M.carrier θ, z ∈ N₀' → z ∈ N := fun z hzH hzN₀ ↦
    genericSubmodel_inter_HTheta hθM hθReg h1θ hEl (S'.cccs 0) (mp'.iterP_mem 0)
      (mp'.iterLe_mem 0) h1_0N hG₀' hzH hzN₀
  have hH₀' := heredCardLtIn_isTransitive (hMW₀' hθM) hθReg₀'.1
  have h0N₀' : (∅ : ZFSet.{u}) ∈ N₀' := hN_sub_N₀' ∅ h0N
  have hωN₀' : ZFSet.omega.{u} ∈ N₀' := hN_sub_N₀' ZFSet.omega.{u} hωN
  have hXN₀' : c.X ∈ N₀' := hN_sub_N₀' c.X hXN
  have hfsN₀' : finSeqs ZFSet.omega.{u} ∈ N₀' :=
    hN_sub_N₀' _ (finSeqs_mem_N_fa hθM hθReg hωθ hEl h0N hωN)
  have hnat_N₀' : ∀ m : ℕ, zfNat.{u} m ∈ N₀' := fun m ↦ by
    induction m with
    | zero => exact h0N₀'
    | succ m ih => exact hN_sub_N₀' _ (elemSubmodel_succ_mem_st hθM hθReg hωθ hEl
        (by
          have : zfNat m ∈ N := hN₀'_inter _
            (hH_M _ (omega_mem_heredCardLtIn hθM hθReg.1 hωθ) (zfNat_mem_omega m)) ih
          exact this))
  have hω_H_M := omega_mem_heredCardLtIn hθM hθReg.1 hωθ
  have htupl_N₀' : ∀ m : ℕ, tuples W₀' c.X (zfNat m) ∈ N₀' := fun m ↦ by
    have htm := tuples_mem_heredCardLtIn hθM hθReg hωθ (hEl.1 hXN) m
    have heq : tuples W₀' c.X (zfNat m) = tuples M.carrier c.X (zfNat m) :=
      tuples_eq_of_sub_ext_st hMW₀' hXm m
    rw [heq]
    have hmH_M : zfNat.{u} m ∈ heredCardLtIn M.carrier θ :=
      hH_M _ hω_H_M (zfNat_mem_omega m)
    have hfm : HThetaFormula M.carrier θ fun ρ ↦
        (∀ p ∈ ρ 0, ∃ i ∈ ρ 2, ∃ y ∈ ρ 1, p = ZFSet.pair i y) ∧
        (∀ i ∈ ρ 2, ∃ y ∈ ρ 1, ZFSet.pair i y ∈ ρ 0 ∧
          ∀ y' ∈ ρ 1, ZFSet.pair i y' ∈ ρ 0 → y' = y) := by htheta_auto
    obtain ⟨φfm, hφfm⟩ := hfm.exists_formula
    have hspec : ∀ t ∈ heredCardLtIn M.carrier θ,
        Realize { z | z ∈ heredCardLtIn M.carrier θ } φfm
          (envCons t (envCons c.X (fun _ ↦ zfNat m))) ↔
          t ∈ tuples M.carrier c.X (zfNat m) := fun t ht ↦ by
      have hXH_M : c.X ∈ heredCardLtIn M.carrier θ := hEl.1 hXN
      rw [hφfm _ (fun i ↦ by rcases i with _ | _ | j <;>
          simp [envCons_zero, envCons_succ, ht, hXH_M, hmH_M]),
        mem_tuples hXm (zfNat_mem_omega m)]
      simp only [envCons_zero, envCons_succ]
      constructor
      · rintro ⟨ha, hb⟩
        exact ⟨fun p hp ↦ let ⟨i, hi, y, hy, he⟩ := ha p hp
            he ▸ ZFSet.pair_mem_prod.mpr ⟨hi, hy⟩,
          fun i hi ↦ let ⟨y, hy, hm, hu⟩ := hb i hi
            ⟨y, hm, fun y' hm' ↦ hu y' (by
              obtain ⟨_, _, _, hy', he⟩ := ha _ hm'
              exact (ZFSet.pair_inj.mp he).2 ▸ hy') hm'⟩⟩
      · rintro ⟨hs, hu⟩
        exact ⟨fun p hp ↦ let ⟨i, hi, y, hy, he⟩ := ZFSet.mem_prod.mp (hs hp); ⟨i, hi, y, hy, he⟩,
          fun i hi ↦ let ⟨y, hm, hu'⟩ := hu i hi
            ⟨y, (ZFSet.pair_mem_prod.mp (hs hm)).2, hm, fun y' _ hm' ↦ hu' y' hm'⟩⟩
    have huniq : ∀ T ∈ heredCardLtIn M.carrier θ,
        (∀ t ∈ heredCardLtIn M.carrier θ, t ∈ T ↔
          Realize { z | z ∈ heredCardLtIn M.carrier θ } φfm
            (envCons t (envCons c.X (fun _ ↦ zfNat m)))) →
        T = tuples M.carrier c.X (zfNat m) := fun T hTH hall ↦ ZFSet.ext fun t ↦ by
      by_cases htH : t ∈ heredCardLtIn M.carrier θ
      · rw [hall t htH, hspec t htH]
      · exact ⟨fun h ↦ (htH (hH_M _ hTH h)).elim, fun h ↦ (htH (hH_M _ htm h)).elim⟩
    have hmN : zfNat m ∈ N := hN₀'_inter _
      (hH_M _ (omega_mem_heredCardLtIn hθM hθReg.1 hωθ) (zfNat_mem_omega m)) (hnat_N₀' m)
    obtain ⟨T, hTN, hTR⟩ := elem_witness_of_HTheta hθM hθReg hωθ hEl
      (HThetaFormula.all (HThetaFormula.iff (.mem (.var 0) (.var 1))
        ⟨⟨φfm.reindex fun | 0 => 0 | 1 => 2 | _ => 3, fun _ _ ↦ Iff.rfl⟩⟩))
      (l := [c.X, zfNat m])
      (by intro z hz; simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl <;> assumption)
      ⟨c.X, hXN⟩ ⟨tuples M.carrier c.X (zfNat m), htm, fun t htH ↦ by
        rw [realize_reindex]
        have hcomp : envCons t (envCons (tuples M.carrier c.X (zfNat m))
            (envOfList [c.X, zfNat m])) ∘ (fun | 0 => 0 | 1 => 2 | _ => 3) =
            envCons t (envCons c.X (fun _ ↦ zfNat m)) := by
          funext i; rcases i with _ | _ | j <;> rfl
        rw [hcomp]; exact (hspec t htH).symm⟩
    have hTeq := huniq T (hEl.1 hTN) fun t htH ↦ by
      have := hTR t htH
      rw [realize_reindex] at this
      have hcomp : envCons t (envCons T (envOfList [c.X, zfNat m])) ∘
          (fun | 0 => 0 | 1 => 2 | _ => 3) =
          envCons t (envCons c.X (fun _ ↦ zfNat m)) := by
        funext i; rcases i with _ | _ | j <;> rfl
      rw [hcomp] at this; exact this
    exact hN_sub_N₀' _ (hTeq ▸ hTN)
  intro n k q hqP hqN x hx hxd hxN hxV G_x' hGx'_m hGx'_gen hGx'_base hGx'_ext hcomp_q
    E₀ hE₀M hE₀sub hE₀cnt
  -- Case `k = 0`: take `y = ∅` and `G_xy' = G_x'`.
  cases k with
  | zero =>
    have hy : (∅ : ZFSet.{u}) ∈ tuples M.carrier c.X (zfNat 0) :=
      (mem_tuples hXm (zfNat_mem_omega 0)).mpr
        ⟨fun _ h ↦ (ZFSet.notMem_empty _ h).elim, fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩
    have hct : concatTuple n 0 x ∅ = x :=
      func_ext
        ((mem_tuples hXm (zfNat_mem_omega (n + 0))).mp (concatTuple_mem_tuples hXm hx hy))
        ((mem_tuples hXm (zfNat_mem_omega n)).mp hx)
        fun idx hi ↦ by obtain ⟨i, rfl⟩ := index_cases hi; exact apply_concatTuple_lt' i.isLt
    let D_q := ZFSet.sep (fun r ↦ (S'.iters n).poset.Le r q ∨
      ¬ (S'.iters n).poset.Compat r q) (S'.iters n).poset.P
    have hDq_N : D_q ∈ N := by
      have hPnN := mp'.iterP_mem n; have hLnN := mp'.iterLe_mem n
      have hfm : HThetaFormula M.carrier θ fun ρ ↦
          ZFSet.pair (ρ 0) (ρ 1) ∈ ρ 2 ∨
          ¬ ∃ z ∈ ρ 3, ZFSet.pair z (ρ 0) ∈ ρ 2 ∧ ZFSet.pair z (ρ 1) ∈ ρ 2 := by htheta_auto
      have hdef : Definable1 M.carrier fun r ↦
          (S'.iters n).poset.Le r q ∨ ¬ (S'.iters n).poset.Compat r q := by
        have _ := (S'.iters n).poset.P_mem; have _ := (S'.iters n).poset.le_mem
        have _ : q ∈ M.carrier := TransitiveModel.trans (S'.iters n).poset.P_mem hqP
        have hle1 : DefinablePred M.carrier fun ρ ↦ (S'.iters n).poset.Le (ρ 0) (ρ 1) := by
          unfold ForcingPoset.Le; zfdef
        have hle2 : DefinablePred M.carrier fun ρ ↦ (S'.iters n).poset.Le (ρ 0) q := by
          unfold ForcingPoset.Le; zfdef
        unfold ForcingPoset.Compat
        zfdef [hle1, hle2]
      exact elem_sep_mem_of_HTheta_def hθM hθReg hωθ hEl hPnN hfm hdef
        [q, (S'.iters n).poset.le, (S'.iters n).poset.P]
        (by intro z hz; simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
            rcases hz with rfl | rfl | rfl <;> assumption)
        fun _ _ ↦ by dsimp only [envCons_zero, envCons_succ, envOfList]; rfl
    have hDq_den : (S'.iters n).poset.IsDense D_q := fun r hrP ↦ by
      by_cases hc : (S'.iters n).poset.Compat r q
      · obtain ⟨w, hwP, hwr, hwq⟩ := hc
        exact ⟨w, ZFSet.mem_sep.mpr ⟨hwP, Or.inl hwq⟩, hwr⟩
      · exact ⟨r, ZFSet.mem_sep.mpr ⟨hrP, Or.inr hc⟩, (S'.iters n).poset.le_refl r hrP⟩
    obtain ⟨r, hrG, hrD⟩ := hGx'_gen.meets_dense D_q hDq_N hDq_den
    have hqG : q ∈ G_x' := by
      rcases (ZFSet.mem_sep.mp hrD).2 with hle | hnc
      · exact hGx'_gen.upward hrG hqP hqN hle
      · have hc := hcomp_q r hrG
        rw [S'.apply_emb_zero n (hGx'_gen.subset r hrG).1] at hc
        exact (hnc hc).elim
    refine ⟨∅, hy, fun _ h ↦ (ZFSet.notMem_empty _ h).elim,
      fun _ h ↦ (ZFSet.notMem_empty _ h).elim,
      fun _ h ↦ (ZFSet.notMem_empty _ h).elim,
      fun _ h ↦ (ZFSet.notMem_empty _ h).elim,
      fun _ _ _ h ↦ (ZFSet.notMem_empty _ h).elim,
      G_x', hGx'_m, hGx'_gen, hct.symm ▸ hGx'_base, hGx'_ext, hqG, fun p hpP hpN ↦ ?_⟩
    constructor
    · intro hpG
      exact ⟨p, hpG, by rw [S'.apply_emb_zero n hpP]; exact (S'.iters n).poset.le_refl p hpP⟩
    · rintro ⟨r', hr'G, hr'le⟩
      rw [S'.apply_emb_zero n hpP] at hr'le
      exact hGx'_gen.upward hr'G hpP hpN hr'le
  | succ k' =>
    let k := k' + 1
    have hnk_pos : 0 < n + k := by omega
    obtain ⟨C_q, hCqN, hCq_is, A_q, hAq_m, hAq_ev, hAq_iff, hAq_full⟩ :=
      readMatches_both_forall_of_tower mp' R' h1_0N h0N hnk_pos (hEmb0N' (n + k))
        (hemb_appN' (n + k)) hG₀' (by simpa only [Nat.zero_add] using hqP) hqN
    have hCq_val_N₀' : val G₀' C_q ∈ N₀' :=
      (mem_genericSubmodel_iff P₀' hG₀'.one_mem).mpr ⟨C_q, hCqN, hCq_is, rfl⟩
    let S_q := A_q ∩ tuples W₀' c.X (zfNat (n + k))
    have hSq_bor : S_q ∈ borel W₀' c.X (zfNat (n + k)) :=
      HasEval.borel hXW₀' (TransitiveModel.trans omega_mem (zfNat_mem_omega (n + k)))
        (hasEval_trace hXW₀' hXsub₀ (by simpa only [Nat.zero_add] using hAq_ev))
    let F_x := ZFSet.sep (fun y ↦ concatTuple n k x y ∈ S_q) (tuples W₀' c.X (zfNat k))
    by_cases hposFx : Positive W₀' c.X (zfNat k) F_x
    · -- Positive fiber: pick `y` avoiding `E₀ ∪ V₀ ∪ (N ∩ c.X) ∪ ran x` and apply `indGenAt`.
      let D := E₀ ∪ V₀ ∪ (N ∩ c.X) ∪ ran x
      have hNx_eq : N ∩ c.X = ZFSet.sep (fun z ↦ z ∈ N) c.X :=
        ZFSet.ext fun _ ↦ by simp [ZFSet.mem_inter, and_comm]
      have hNxM : N ∩ c.X ∈ M.carrier :=
        hNx_eq ▸ sep_mem_of_definable (by have _ := mp'.elem.1; zfdef) hXm
      have hxm : x ∈ M.carrier := TransitiveModel.trans
        (tuples_mem _ hXm _ (TransitiveModel.trans omega_mem (zfNat_mem_omega n))) hx
      have hDM : D ∈ M.carrier := union_mem (union_mem (union_mem hE₀M hV₀M) hNxM) (ran_mem hxm)
      have hDX : D ⊆ c.X := fun z hz ↦ by
        rcases ZFSet.mem_union.mp hz with h1 | hrx
        · rcases ZFSet.mem_union.mp h1 with h2 | hNx
          · rcases ZFSet.mem_union.mp h2 with he0 | hv0
            · exact hE₀sub he0
            · exact hV₀sub hv0
          · exact (ZFSet.mem_inter.mp hNx).2
        · obtain ⟨i, hi⟩ := mem_ran.mp hrx
          have hxf := (mem_tuples hXm (zfNat_mem_omega n)).mp hx
          exact (apply_eq_of_mem (isFunction_of_isFunc hxf) hi) ▸
            apply_mem_codomain hxf (dom_eq_of_isFunc hxf ▸ mem_dom.mpr ⟨z, hi⟩)
      have hDc : IsCountableIn M.carrier D := by
        have h1 := isCountableIn_union hE₀M hV₀M hE₀cnt hV₀cnt
        have hNxc : IsCountableIn M.carrier (N ∩ c.X) :=
          isCountableIn_of_subset hNxM mp'.elem.1 (fun _ hz ↦ (ZFSet.mem_inter.mp hz).1)
            mp'.elem.2.1
        have hxf := (mem_tuples hXm (zfNat_mem_omega n)).mp hx
        have hrxc : IsCountableIn M.carrier (ran x) :=
          countable_range (TransitiveModel.trans omega_mem (zfNat_mem_omega n))
            (isCountableIn_of_subset (TransitiveModel.trans omega_mem (zfNat_mem_omega n))
              omega_mem (fun _ h ↦ zfNat_subset_omega_st n h) isCountableIn_omega) hxm hxf
        exact isCountableIn_union (union_mem (union_mem hE₀M hV₀M) hNxM) (ran_mem hxm)
          (isCountableIn_union (union_mem hE₀M hV₀M) hNxM h1 hNxc) hrxc
      obtain ⟨y, hyW, hyd, hyD, hyF⟩ := hposFx D (hMW₀' hDM) hDX (isCountableIn_mono_st hMW₀' hDc)
      have hyM : y ∈ tuples M.carrier c.X (zfNat k) := by
        rwa [← tuples_eq_of_sub_ext_st hMW₀' hXm k]
      have hyE : CaptureVertices.Avoids (zfNat k) y E₀ := fun j hj hm ↦
        hyD j hj (ZFSet.mem_union.mpr (.inl (ZFSet.mem_union.mpr (.inl (ZFSet.mem_union.mpr
          (.inl hm))))))
      have hyV : CaptureVertices.Avoids (zfNat k) y V₀ := fun j hj hm ↦
        hyD j hj (ZFSet.mem_union.mpr (.inl (ZFSet.mem_union.mpr (.inl (ZFSet.mem_union.mpr
          (.inr hm))))))
      have hyN : CaptureVertices.Avoids (zfNat k) y N := fun j hj hm ↦
        hyD j hj (ZFSet.mem_union.mpr (.inl (ZFSet.mem_union.mpr (.inr
          (ZFSet.mem_inter.mpr ⟨hm, apply_mem_codomain
            ((mem_tuples hXm (zfNat_mem_omega k)).mp hyM) hj⟩)))))
      have hxy : ∀ i ∈ zfNat n, ∀ j ∈ zfNat k, apply x i ≠ apply y j := fun i hi j hj heq ↦
        hyD j hj (ZFSet.mem_union.mpr (.inr (mem_ran.mpr ⟨i, heq ▸ pair_apply_mem
          (isFunction_of_isFunc ((mem_tuples hXm (zfNat_mem_omega n)).mp hx))
          ((dom_eq_of_isFunc ((mem_tuples hXm (zfNat_mem_omega n)).mp hx)).symm ▸ hi)⟩)))
      have hxy_t := concatTuple_mem_tuples hXm hx hyM
      have hxy_d := distinct_concatTuple_st hxd hyd hxy
      have hxy_aN := avoids_concatTuple_st hxN hyN
      have hxy_aV := avoids_concatTuple_st hxV hyV
      obtain ⟨G_xy', hGxy'_m, hGxy'_gen, hGxy'_base, hGxy'_ext0⟩ :=
        indGenAt_of_towerRO mp' R' hpow_P0' hEmb0N' hemb_appN' hG₀' V₀
          (n + k) (concatTuple n k x y) hxy_t hxy_d hxy_aN hxy_aV
      have hxy_Aq : concatTuple n k x y ∈ A_q :=
        (ZFSet.mem_inter.mp (ZFSet.mem_sep.mp hyF).2).1
      have hq_in_Gxy' : q ∈ G_xy' := by
        have h := hAq_iff (concatTuple n k x y)
          (show concatTuple n k x y ∈ tuples s.middle.carrier c.X (zfNat (0 + (n + k))) by
            simpa only [Nat.zero_add] using hxy_t)
          G_xy'
          (show IsElemGeneric (S'.iters (0 + (n + k))).poset gm.middleSubmodel G_xy' by
            simpa only [Nat.zero_add] using hGxy'_gen)
          (show MatchesBase S' (0 + (n + k)) gm.middleSubmodel (concatTuple n k x y) G_xy' by
            simpa only [Nat.zero_add] using hGxy'_base)
          (show ∀ p ∈ (S'.iters 0).poset.P, p ∈ gm.middleSubmodel →
              (p ∈ G₀' ↔ ∃ r ∈ G_xy', (S'.iters (0 + (n + k))).poset.Le r
                (apply (S'.emb 0 (n + k)).fn p)) by
            simpa only [Nat.zero_add] using hGxy'_ext0)
        exact h.mpr hxy_Aq
      have hGxy'_ext0' : ExtendsElem S' 0 (n + k) gm.middleSubmodel G₀' G_xy' := by
        simpa only [ExtendsElem, Nat.zero_add] using hGxy'_ext0
      have hExtn := extendsElem_of_elemUnique mp' R' hpow_P0' hEmb0N' hemb_appN' hG₀'
        (hEmbN' n k) (hpair_emb_N' n k) hx hxd hxN hyM hGx'_gen hGxy'_gen hGx'_base
        hGxy'_base hGx'_ext hGxy'_ext0'
      exact ⟨y, hyM, hyd, hyE, hyN, hyV, hxy, G_xy', hGxy'_m, hGxy'_gen, hGxy'_base,
        hGxy'_ext0', hq_in_Gxy', hExtn⟩
    · -- Non-positive fiber: derive `False` via `positive_fiber_borel_of_ext`,
      -- `elemSubmodel_W0`, `genericSubmodel_inter_HTheta`, `R'.code_pos_mem_quotient`,
      -- and `R'.code_nonpos_false`.
      exfalso
      -- Step 1: find `r₀' ∈ G_x' ∩ N` such that `∀ r'' ≤ r₀', Compat (emb' r'') q`.
      let D_split := ZFSet.sep (fun r' ↦
        (∀ r'' ∈ (S'.iters n).poset.P, (S'.iters n).poset.Le r'' r' →
          (S'.iters (n + k)).poset.Compat (apply (S'.emb n k).fn r'') q) ∨
        ¬ (S'.iters (n + k)).poset.Compat (apply (S'.emb n k).fn r') q) (S'.iters n).poset.P
      have hDs_N : D_split ∈ N := by
        have hPnN := mp'.iterP_mem n; have hLnN := mp'.iterLe_mem n
        have hPnkN := mp'.iterP_mem (n + k); have hLnkN := mp'.iterLe_mem (n + k)
        have hEmb_nkN := hEmbN' n k
        have hfm : HThetaFormula M.carrier θ fun ρ ↦
            (∀ r'' ∈ ρ 1, ZFSet.pair r'' (ρ 0) ∈ ρ 2 →
              ∃ z ∈ ρ 3, ZFSet.pair z (apply (ρ 4) r'') ∈ ρ 5 ∧ ZFSet.pair z (ρ 6) ∈ ρ 5) ∨
            ¬ ∃ z ∈ ρ 3, ZFSet.pair z (apply (ρ 4) (ρ 0)) ∈ ρ 5 ∧ ZFSet.pair z (ρ 6) ∈ ρ 5 := by
          htheta_auto
        have hdef : Definable1 M.carrier fun r' ↦
            (∀ r'' ∈ (S'.iters n).poset.P, (S'.iters n).poset.Le r'' r' →
              (S'.iters (n + k)).poset.Compat (apply (S'.emb n k).fn r'') q) ∨
            ¬ (S'.iters (n + k)).poset.Compat (apply (S'.emb n k).fn r') q := by
          have _ := (S'.iters n).poset.P_mem; have _ := (S'.iters n).poset.le_mem
          have _ := (S'.iters (n + k)).poset.P_mem; have _ := (S'.iters (n + k)).poset.le_mem
          have _ := (S'.emb n k).fn_mem
          have _ : q ∈ M.carrier := TransitiveModel.trans (S'.iters (n + k)).poset.P_mem hqP
          have hcd : Definable2 M.carrier fun r'' w ↦
              ∃ v ∈ (S'.iters (n + k)).poset.P, v = apply (S'.emb n k).fn r'' ∧
                ∃ z ∈ (S'.iters (n + k)).poset.P,
                  ZFSet.pair z v ∈ (S'.iters (n + k)).poset.le ∧
                  ZFSet.pair z w ∈ (S'.iters (n + k)).poset.le := by
            zfdef [def_app, app_mem]
          have hcd' : Definable2 M.carrier fun r'' w ↦
              (S'.iters (n + k)).poset.Compat (apply (S'.emb n k).fn r'') w :=
            hcd.of_iff fun _ _ ↦
              ⟨fun ⟨_, _, he, z, hz, h1, h2⟩ ↦ ⟨z, hz, he ▸ h1, h2⟩,
               fun ⟨z, hz, h1, h2⟩ ↦ ⟨_, h1.mem_right, rfl, z, hz, h1, h2⟩⟩
          unfold ForcingPoset.Le
          zfdef [hcd']
        exact elem_sep_mem_of_HTheta_def hθM hθReg hωθ hEl hPnN hfm hdef
          [(S'.iters n).poset.P, (S'.iters n).poset.le, (S'.iters (n + k)).poset.P,
           (S'.emb n k).fn, (S'.iters (n + k)).poset.le, q]
          (by intro z hz; simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
              rcases hz with rfl | rfl | rfl | rfl | rfl | rfl <;> assumption)
          fun _ _ ↦ by dsimp only [envCons_zero, envCons_succ, envOfList]; rfl
      have hDs_den : (S'.iters n).poset.IsDense D_split := fun r hrP ↦ by
        by_cases hc : (S'.iters (n + k)).poset.Compat (apply (S'.emb n k).fn r) q
        · obtain ⟨w, hwP, hwr, hwq⟩ := hc
          obtain ⟨r₀, hr₀P, hred⟩ := (S'.emb n k).reduction w hwP
          obtain ⟨z₀, hz₀P, hz₀0, hz₀w⟩ := hred r₀ hr₀P ((S'.iters n).poset.le_refl r₀ hr₀P)
          have hr0_cr : (S'.iters n).poset.Compat r₀ r := by
            by_contra hinc
            exact (S'.emb n k).incompat r₀ hr₀P r hrP hinc
              ⟨z₀, hz₀P, hz₀0, (S'.iters (n + k)).poset.le_trans hz₀w hwr⟩
          obtain ⟨r', hr'P, hr'0, hr'r⟩ := hr0_cr
          refine ⟨r', ZFSet.mem_sep.mpr ⟨hr'P, Or.inl fun r'' hr''P hle'' ↦ ?_⟩, hr'r⟩
          obtain ⟨z, hzP, hzr'', hzw⟩ := hred r'' hr''P ((S'.iters n).poset.le_trans hle'' hr'0)
          exact ⟨z, hzP, hzr'', (S'.iters (n + k)).poset.le_trans hzw hwq⟩
        · exact ⟨r, ZFSet.mem_sep.mpr ⟨hrP, Or.inr hc⟩, (S'.iters n).poset.le_refl r hrP⟩
      obtain ⟨r₀', hr₀'G, hr₀'D⟩ := hGx'_gen.meets_dense D_split hDs_N hDs_den
      have hr₀'P := (hGx'_gen.subset r₀' hr₀'G).1
      have hr₀'N := (hGx'_gen.subset r₀' hr₀'G).2
      have hcompat_all : ∀ r'' ∈ (S'.iters n).poset.P, (S'.iters n).poset.Le r'' r₀' →
          (S'.iters (n + k)).poset.Compat (apply (S'.emb n k).fn r'') q :=
        (ZFSet.mem_sep.mp hr₀'D).2.resolve_right fun hnc ↦ hnc (hcomp_q r₀' hr₀'G)
      -- Helper: lift any `G_n'` containing `r₀'` to `G_nk'` containing `q`.
      have hlift_q : ∀ G_n', ∀ hGn' : IsGeneric (S'.iters n).poset G_n',
          r₀' ∈ G_n' →
          ∃ G_nk', ∃ _ : IsGeneric (S'.iters (n + k)).poset G_nk',
            q ∈ G_nk' ∧ (S'.emb n k).preimage G_nk' = G_n' := fun G_n' hGn' hr₀Gn ↦ by
        let H_n' := roFilter (S'.iters n).poset G_n'
        have hHn' : IsGeneric (roPoset (S'.iters n).poset) H_n' := (ro_generic_of hGn').1
        have hsub_ro : roElem (S'.iters n).poset r₀' ⊆
            roProjFn (S'.emb n k) (roElem (S'.iters (n + k)).poset q) := fun s hs ↦ by
          obtain ⟨hsP, hsr⟩ := (mem_roElem.mp hs)
          refine (mem_roProjFn (S'.emb n k)).mpr ⟨hsP, fun s' hs'P hs's ↦ ?_⟩
          obtain ⟨r'', hr''P, hr''s', hr''r0⟩ := hsr s' hs'P hs's
          obtain ⟨z, hzP, hzr'', hzq⟩ := hcompat_all r'' hr''P hr''r0
          exact ⟨q, (mem_roElem.mpr ⟨hqP, fun t htP htq ↦ ⟨t, htP,
              (S'.iters (n + k)).poset.le_refl t htP, htq⟩⟩),
            z, hzP, hzr''.trans ((S'.emb n k).mono r'' hr''P s' hs'P hr''s'), hzq⟩
        have hq_quot : roElem (S'.iters (n + k)).poset q ∈
            quotientCarrier (roPoset (S'.iters n).poset) (roPoset (S'.iters (n + k)).poset)
              (roProjGraph (S'.emb n k)) H_n' :=
          (mem_quotientCarrier (hπ := hasProjection_roProj (S'.emb n k)) hHn').mpr
            ⟨roElem_mem_ro _ hqP, by
              have happ : apply (roProjGraph (S'.emb n k)) (roElem (S'.iters (n + k)).poset q) =
                  roProjFn (S'.emb n k) (roElem (S'.iters (n + k)).poset q) :=
                roProjGraph_apply (S'.emb n k) (roElem_mem_ro _ hqP)
              rw [happ]
              exact hHn'.upward ⟨roElem_mem_ro _ hr₀'P, r₀', hr₀Gn,
                  mem_roElem.mpr ⟨hr₀'P, fun t htP htr ↦
                    ⟨t, htP, (S'.iters n).poset.le_refl t htP, htr⟩⟩⟩
                (roProjFn_mem_ro (S'.emb n k) (roElem_mem_ro _ hqP))
                (roPoset_le.mpr ⟨roElem_mem_ro _ hr₀'P,
                  roProjFn_mem_ro (S'.emb n k) (roElem_mem_ro _ hqP), hsub_ro⟩)⟩
        obtain ⟨H_nk', hHnk', hqHnk, hproj_nk⟩ :=
          exists_generic_of_mem_quotient (hasProjection_roProj (S'.emb n k)) hHn' hq_quot
        obtain ⟨hGnk', hHnk_eq, _⟩ := roPreFilter_generic hHnk'
        have hpre : (S'.emb n k).preimage (roPreFilter (S'.iters (n + k)).poset H_nk') = G_n' := by
          have hp := projImage_roFilter_eq_emb_st (S'.emb n k) hGnk'
          rw [hHnk_eq, hproj_nk] at hp
          have h1 := congrArg (roPreFilter (S'.iters n).poset) hp
          change roPreFilter (S'.iters n).poset (roFilter (S'.iters n).poset G_n') =
            roPreFilter (S'.iters n).poset
              (roFilter (S'.iters n).poset ((S'.emb n k).preimage _)) at h1
          rw [roPreFilter_roFilter_eq hGn',
            roPreFilter_roFilter_eq ((S'.emb n k).preimage_isGeneric hGnk')] at h1
          exact h1.symm
        exact ⟨_, hGnk', (roElem_mem_roFilter_iff _ hGnk' hqP).mp (by rwa [hHnk_eq]), hpre⟩
      -- Helper: any `val G₀' C_name`'s trace on `tuples W₀' c.X (zfNat m)` lies in `N₀'`.
      have htrace_N₀' : ∀ (m : ℕ) {C_nm A_nm : ZFSet.{u}},
          C_nm ∈ N → IsName P₀'.P C_nm → A_nm ∈ W₀' →
          HasEval W₀' (cantorRealsIn W₀') (zfNat m) (val G₀' C_nm) A_nm →
          A_nm ∩ tuples W₀' c.X (zfNat m) ∈ N₀' :=
        fun m {C_nm A_nm} hCN' hCis' hAm' hEv' ↦ by
          have hCv_N₀' : val G₀' C_nm ∈ N₀' :=
            (mem_genericSubmodel_iff P₀' hG₀'.one_mem).mpr ⟨C_nm, hCN', hCis', rfl⟩
          obtain ⟨φe, hφe⟩ := ht_evalCodeOn (hMW₀' hθM) hθReg₀' h1θ₀' m
          have hTm_N₀' := htupl_N₀' m
          have hTm_H := hEl₀'.1 hTm_N₀'
          have htr_m : A_nm ∩ tuples W₀' c.X (zfNat m) ∈ W₀' := by
            have heq : A_nm ∩ tuples W₀' c.X (zfNat m) =
                ZFSet.sep (fun z ↦ z ∈ A_nm) (tuples W₀' c.X (zfNat m)) :=
              ZFSet.ext fun _ ↦ by simp [ZFSet.mem_inter, and_comm]
            rw [heq]
            have hdef_a : Definable1 W₀' fun z ↦ z ∈ A_nm := by
              have _ := hAm'; zfdef
            exact sep_mem_of_definable hdef_a
              (tuples_mem _ hXW₀' _ (TransitiveModel.trans omega_mem (zfNat_mem_omega m)))
          have htr_H : A_nm ∩ tuples W₀' c.X (zfNat m) ∈ heredCardLtIn W₀' θ :=
            subset_mem_heredCardLtIn_of_mem (hMW₀' hθM) hθReg₀'.1 htr_m hTm_H
              fun _ h ↦ (ZFSet.mem_inter.mp h).2
          let idx : ℕ → ℕ := fun j ↦ match j with
            | 0 => 2 | 1 => 3 | 2 => 4 | 3 => 5 | 4 => 6 | 5 => 7 | 6 => 8 | _ => 0
          have hfm : HThetaFormula W₀' θ fun σ ↦
              σ 0 ∈ σ 1 ∧ Realize { z | z ∈ heredCardLtIn W₀' θ } φe
                (envCons (σ 2) (envCons (σ 3) (envCons (σ 4) (envCons (σ 5)
                  (envCons (σ 6) (envCons (σ 7) (envCons (σ 8) (fun _ ↦ σ 0)))))))) :=
            (HThetaFormula.mem (.var 0) (.var 1)).and
              ⟨⟨φe.reindex idx,
                fun σ _ ↦ by
                  rw [realize_reindex]
                  have hc : σ ∘ idx =
                      envCons (σ 2) (envCons (σ 3) (envCons (σ 4) (envCons (σ 5)
                        (envCons (σ 6) (envCons (σ 7) (envCons (σ 8) (fun _ ↦ σ 0))))))) := by
                    funext i; rcases i with _ | _ | _ | _ | _ | _ | _ | j <;> rfl
                  rw [hc]⟩⟩
          obtain ⟨φfm, hφfm⟩ := hfm.exists_formula
          have hiff : ∀ u ∈ heredCardLtIn W₀' θ,
              u ∈ A_nm ∩ tuples W₀' c.X (zfNat m) ↔
                Realize { z | z ∈ heredCardLtIn W₀' θ } φfm
                  (envCons u (envOfList [tuples W₀' c.X (zfNat m), ZFSet.omega.{u}, zfNat 0,
                    zfNat 1, zfNat 2, finSeqs ZFSet.omega.{u}, zfNat m, val G₀' C_nm])) :=
            fun u huH ↦ by
              rw [hφfm _ (fun i ↦ by
                cases i with
                | zero => exact huH
                | succ j => rcases j with _ | _ | _ | _ | _ | _ | _ | _ | _
                            · exact hEl₀'.1 hTm_N₀'
                            · exact hEl₀'.1 hωN₀'
                            · exact hEl₀'.1 (hnat_N₀' 0)
                            · exact hEl₀'.1 (hnat_N₀' 1)
                            · exact hEl₀'.1 (hnat_N₀' 2)
                            · exact hEl₀'.1 hfsN₀'
                            · exact hEl₀'.1 (hnat_N₀' m)
                            · exact hEl₀'.1 hCv_N₀'
                            · simpa [envCons_zero, envCons_succ, envOfList] using hEl₀'.1 h0N₀')]
              simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
                List.getD_cons_succ]
              constructor
              · intro huS
                have huT := (ZFSet.mem_inter.mp huS).2
                have huCR := tuples_sub_cantor hXW₀' hXsub₀ _ (zfNat_mem_omega m) huT
                refine ⟨huT, (hφe _ (fun i ↦ by
                  rcases i with _ | _ | _ | _ | _ | _ | _ | _ | _
                  · exact hEl₀'.1 hωN₀'
                  · exact hEl₀'.1 (hnat_N₀' 0)
                  · exact hEl₀'.1 (hnat_N₀' 1)
                  · exact hEl₀'.1 (hnat_N₀' 2)
                  · exact hEl₀'.1 hfsN₀'
                  · exact hEl₀'.1 (hnat_N₀' m)
                  · exact hEl₀'.1 hCv_N₀'
                  · exact huH
                  · exact huH)
                  rfl rfl rfl rfl rfl rfl ⟨A_nm, hAm', hEv'⟩ huCR).mpr
                  ((evalCodeOn_iff_of_hasEval hEv').mpr (ZFSet.mem_inter.mp huS).1)⟩
              · rintro ⟨huT, hrev⟩
                have huCR := tuples_sub_cantor hXW₀' hXsub₀ _ (zfNat_mem_omega m) huT
                have h1 := (hφe _ (fun i ↦ by
                  rcases i with _ | _ | _ | _ | _ | _ | _ | _ | _
                  · exact hEl₀'.1 hωN₀'
                  · exact hEl₀'.1 (hnat_N₀' 0)
                  · exact hEl₀'.1 (hnat_N₀' 1)
                  · exact hEl₀'.1 (hnat_N₀' 2)
                  · exact hEl₀'.1 hfsN₀'
                  · exact hEl₀'.1 (hnat_N₀' m)
                  · exact hEl₀'.1 hCv_N₀'
                  · exact huH
                  · exact huH)
                  rfl rfl rfl rfl rfl rfl ⟨A_nm, hAm', hEv'⟩ huCR).mp hrev
                exact ZFSet.mem_inter.mpr ⟨(evalCodeOn_iff_of_hasEval hEv').mp h1, huT⟩
          let skip1 : ℕ → ℕ := fun j ↦ match j with | 0 => 0 | j' + 1 => j' + 2
          obtain ⟨S', hS'N₀, hS'R⟩ := elem_witness_of_HTheta (hMW₀' hθM) hθReg₀'
            (omega_mem_of_aleph1_mem hθReg₀' h1θ₀') hEl₀'
            (HThetaFormula.all (HThetaFormula.iff (.mem (.var 0) (.var 1))
              ⟨⟨φfm.reindex skip1, fun _ _ ↦ Iff.rfl⟩⟩))
            (l := [tuples W₀' c.X (zfNat m), ZFSet.omega.{u}, zfNat 0, zfNat 1, zfNat 2,
              finSeqs ZFSet.omega.{u}, zfNat m, val G₀' C_nm])
            (by intro z hz; simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
                rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
                · exact hTm_N₀'
                · exact hωN₀'
                · exact hnat_N₀' 0
                · exact hnat_N₀' 1
                · exact hnat_N₀' 2
                · exact hfsN₀'
                · exact hnat_N₀' m
                · exact hCv_N₀')
            ⟨ZFSet.omega.{u}, hωN₀'⟩
            ⟨A_nm ∩ tuples W₀' c.X (zfNat m), htr_H, fun u huH ↦ by
              rw [realize_reindex]
              have hc : envCons u (envCons (A_nm ∩ tuples W₀' c.X (zfNat m))
                  (envOfList [tuples W₀' c.X (zfNat m), ZFSet.omega.{u}, zfNat 0,
                    zfNat 1, zfNat 2, finSeqs ZFSet.omega.{u}, zfNat m, val G₀' C_nm])) ∘ skip1 =
                  envCons u (envOfList [tuples W₀' c.X (zfNat m), ZFSet.omega.{u}, zfNat 0,
                    zfNat 1, zfNat 2, finSeqs ZFSet.omega.{u}, zfNat m, val G₀' C_nm]) := by
                funext i; cases i <;> rfl
              rw [hc]; exact hiff u huH⟩
          have hS'eq : S' = A_nm ∩ tuples W₀' c.X (zfNat m) := ZFSet.ext fun u ↦ by
            by_cases huH : u ∈ heredCardLtIn W₀' θ
            · have hR := hS'R u huH
              rw [realize_reindex] at hR
              have hc : envCons u (envCons S'
                  (envOfList [tuples W₀' c.X (zfNat m), ZFSet.omega.{u}, zfNat 0,
                    zfNat 1, zfNat 2, finSeqs ZFSet.omega.{u}, zfNat m, val G₀' C_nm])) ∘ skip1 =
                  envCons u (envOfList [tuples W₀' c.X (zfNat m), ZFSet.omega.{u}, zfNat 0,
                    zfNat 1, zfNat 2, finSeqs ZFSet.omega.{u}, zfNat m, val G₀' C_nm]) := by
                funext i; cases i <;> rfl
              rw [hc] at hR
              simp only [envCons_zero, envCons_succ] at hR
              exact hR.trans (hiff u huH).symm
            · exact ⟨fun h ↦ (huH (hH₀' _ (hEl₀'.1 hS'N₀) h)).elim,
                fun h ↦ (huH (hH₀' _ htr_H h)).elim⟩
          exact hS'eq ▸ hS'N₀
      -- Step 2: `S_q ∈ N₀'` and `B_pos, B_neg ∈ N₀'`.
      have hSq_N₀' : S_q ∈ N₀' :=
        htrace_N₀' (n + k) hCqN hCq_is hAq_m (by simpa only [Nat.zero_add] using hAq_ev)
      obtain ⟨D₀, hD₀m, hD₀X, hD₀c, hD₀_iff⟩ := hpe₀' n k S_q hSq_bor
      let B_pos := ZFSet.sep (fun x' ↦
        Positive W₀' c.X (zfNat k) (ZFSet.sep (fun y ↦ concatTuple n k x' y ∈ S_q)
          (tuples W₀' c.X (zfNat k)))) (tuples W₀' c.X (zfNat n))
      let B_neg := neg (tuples W₀' c.X (zfNat n)) B_pos
      have hBpos_bor : B_pos ∈ borel W₀' c.X (zfNat n) :=
        positive_fiber_borel_of_ext hXW₀'
          (fun _ hv ↦ by
            obtain ⟨hm, hf, hd⟩ := mem_cantorRealsIn.mp (hXsub₀ hv)
            exact mem_omegaFunsIn.mpr ⟨hm, fun z hz ↦ by
              obtain ⟨i, hi, j, hj, rfl⟩ := ZFSet.mem_prod.mp (hf hz)
              exact ZFSet.pair_mem_prod.mpr ⟨hi, zfNat_subset_omega_st 2 hj⟩, hd⟩)
          hsec₀' hD₀m hD₀X hD₀c hSq_bor hD₀_iff
      have hBneg_bor : B_neg ∈ borel W₀' c.X (zfNat n) :=
        (borel_closed hXW₀' (TransitiveModel.trans omega_mem (zfNat_mem_omega n))).compl
          B_pos hBpos_bor
      have hx_W₀' : x ∈ tuples W₀' c.X (zfNat n) := by
        rwa [tuples_eq_of_sub_ext_st hMW₀' hXm n]
      have hx_Bneg : x ∈ B_neg := mem_neg.mpr ⟨hx_W₀', fun hp ↦ hposFx (ZFSet.mem_sep.mp hp).2⟩
      have hsh_N₀' : shiftIdxMap.{u} n k ∈ N₀' := by
        have hsum_N : ∀ m : ℕ, zfNat m ∈ N := fun m ↦
          hN₀'_inter _ (hH_M _ (omega_mem_heredCardLtIn hθM hθReg.1 hωθ) (zfNat_mem_omega m))
            (hnat_N₀' m)
        have hsh_ind : ∀ m : ℕ, shiftIdxMap.{u} n m ∈ N := fun m ↦ by
          induction m with
          | zero =>
            have : shiftIdxMap.{u} n 0 = ∅ := ZFSet.ext fun w ↦
              ⟨fun hw ↦ let ⟨i, _⟩ := mem_zfFinSeq_iff.mp hw; i.elim0,
               fun hw ↦ (ZFSet.notMem_empty _ hw).elim⟩
            exact this ▸ h0N
          | succ m ih =>
            have hpair_eq : shiftIdxMap.{u} n (m + 1) =
                insert (ZFSet.pair (zfNat m) (zfNat (n + m))) (shiftIdxMap.{u} n m) :=
              ZFSet.ext fun w ↦ by
                unfold shiftIdxMap
                rw [mem_zfFinSeq_iff, ZFSet.mem_insert_iff, mem_zfFinSeq_iff]
                constructor
                · rintro ⟨a, rfl⟩
                  by_cases hlt : a.val = m
                  · exact Or.inl (by simp [hlt])
                  · exact Or.inr ⟨⟨a.val, by omega⟩, rfl⟩
                · rintro (rfl | ⟨a, rfl⟩)
                  · exact ⟨⟨m, Nat.lt_succ_self m⟩, rfl⟩
                  · exact ⟨⟨a.val, Nat.lt_succ_of_lt a.isLt⟩, rfl⟩
            rw [hpair_eq]
            exact elemSubmodel_insert_mem hθM hθReg hωθ hEl
              (elemSubmodel_pair_mem hθM hθReg hωθ hEl (hsum_N m) (hsum_N (n + m))) ih
        exact hN_sub_N₀' _ (hsh_ind k)
      have hBneg_N₀' : B_neg ∈ N₀' := by
        have hTn_N₀' := htupl_N₀' n
        have hTk_N₀' := htupl_N₀' k
        have hTnk_N₀' := htupl_N₀' (n + k)
        have hBneg_m : B_neg ∈ W₀' :=
          TransitiveModel.trans
            (borel_mem _ hXW₀' _ (TransitiveModel.trans omega_mem (zfNat_mem_omega n))) hBneg_bor
        have hBneg_H : B_neg ∈ heredCardLtIn W₀' θ :=
          subset_mem_heredCardLtIn_of_mem (hMW₀' hθM) hθReg₀'.1 hBneg_m (hEl₀'.1 hTn_N₀')
            fun _ hz ↦ (mem_neg.mp hz).1
        -- Inline `Positive` with `concatTuple` directly in `H(θ)^{W₀'}` (no `powersetIn` needed).
        have hpos_inline : HThetaFormula W₀' θ fun ρ ↦
            ∀ D ∈ heredCardLtIn W₀' θ, D ⊆ ρ 1 →
              (∃ f ∈ heredCardLtIn W₀' θ,
                (∀ p ∈ f, ∃ a ∈ D, ∃ b ∈ ρ 2, p = ZFSet.pair a b) ∧
                (∀ a ∈ D, ∃ b ∈ ρ 2, ZFSet.pair a b ∈ f ∧
                  ∀ b' ∈ ρ 2, ZFSet.pair a b' ∈ f → b' = b) ∧
                ∀ a₁ ∈ D, ∀ a₂ ∈ D, ∀ b ∈ ρ 2,
                  ZFSet.pair a₁ b ∈ f → ZFSet.pair a₂ b ∈ f → a₁ = a₂) →
              ∃ y ∈ ρ 3,
                (∀ i ∈ ρ 4, ∀ j ∈ ρ 4,
                  (∃ w ∈ heredCardLtIn W₀' θ, ZFSet.pair i w ∈ y ∧ ZFSet.pair j w ∈ y) → i = j) ∧
                (∀ i ∈ ρ 4, ¬ ∃ d ∈ D, ZFSet.pair i d ∈ y) ∧
                ∃ z ∈ ρ 5,
                  (∀ p ∈ ρ 0, p ∈ z) ∧
                  (∀ q ∈ ρ 6, ∀ r ∈ y, ∀ i ∈ ρ 2, ∀ j ∈ ρ 2, ∀ w ∈ heredCardLtIn W₀' θ,
                    q = ZFSet.pair i j → r = ZFSet.pair i w → ZFSet.pair j w ∈ z) ∧
                  z ∈ ρ 7 := by
          have _ := hMW₀' hθM
          have _ := omega_mem_of_aleph1_mem hθReg₀' h1θ₀'
          have hinj : HThetaFormula W₀' θ fun τ ↦
              ∃ f ∈ heredCardLtIn W₀' θ,
                (∀ p ∈ f, ∃ a ∈ τ 0, ∃ b ∈ τ 3, p = ZFSet.pair a b) ∧
                (∀ a ∈ τ 0, ∃ b ∈ τ 3, ZFSet.pair a b ∈ f ∧
                  ∀ b' ∈ τ 3, ZFSet.pair a b' ∈ f → b' = b) ∧
                ∀ a₁ ∈ τ 0, ∀ a₂ ∈ τ 0, ∀ b ∈ τ 3,
                  ZFSet.pair a₁ b ∈ f → ZFSet.pair a₂ b ∈ f → a₁ = a₂ := by
            htheta_auto
          have hsub : HThetaFormula W₀' θ fun τ ↦ ∀ d ∈ τ 0, d ∈ τ 2 := by htheta_auto
          have hdist : HThetaFormula W₀' θ fun υ ↦
              ∀ i ∈ υ 6, ∀ j ∈ υ 6,
                (∃ w ∈ heredCardLtIn W₀' θ, ZFSet.pair i w ∈ υ 0 ∧ ZFSet.pair j w ∈ υ 0) →
                i = j := by htheta_auto
          have hav : HThetaFormula W₀' θ fun υ ↦
              ∀ i ∈ υ 6, ¬ ∃ d ∈ υ 1, ZFSet.pair i d ∈ υ 0 := by htheta_auto
          have hcat : HThetaFormula W₀' θ fun υ ↦
              ∃ z ∈ υ 7,
                (∀ p ∈ υ 2, p ∈ z) ∧
                (∀ q ∈ υ 8, ∀ r ∈ υ 0, ∀ i ∈ υ 4, ∀ j ∈ υ 4, ∀ w ∈ heredCardLtIn W₀' θ,
                  q = ZFSet.pair i j → r = ZFSet.pair i w → ZFSet.pair j w ∈ z) ∧
                z ∈ υ 9 := by htheta_auto
          exact (HThetaFormula.all ((hsub.and hinj).imp
            (HThetaFormula.ex ((HThetaFormula.mem (.var 0) (.var 5)).and
              (hdist.and (hav.and hcat)))))).of_iff fun ρ hρ ↦ by
            simp only [envCons_zero, envCons_succ]
            refine forall_congr' fun D ↦ imp_congr_right fun _ ↦ ?_
            constructor
            · intro h hsub' hinj'
              obtain ⟨y, _, hy, rest⟩ := h ⟨hsub', hinj'⟩
              exact ⟨y, hy, rest⟩
            · intro h ⟨hsub', hinj'⟩
              obtain ⟨y, hy, rest⟩ := h hsub' hinj'
              exact ⟨y, hH₀' _ (hρ 3) hy, hy, rest⟩
        have hcat_eq : ∀ {x' y' : ZFSet.{u}},
            x' ∈ tuples W₀' c.X (zfNat n) → y' ∈ tuples W₀' c.X (zfNat k) →
            ((∃ z ∈ tuples W₀' c.X (zfNat (n + k)),
                (∀ p ∈ x', p ∈ z) ∧
                (∀ q ∈ shiftIdxMap.{u} n k, ∀ r ∈ y', ∀ i ∈ ZFSet.omega.{u},
                  ∀ j ∈ ZFSet.omega.{u}, ∀ w ∈ heredCardLtIn W₀' θ,
                    q = ZFSet.pair i j → r = ZFSet.pair i w → ZFSet.pair j w ∈ z) ∧
                z ∈ S_q) ↔ concatTuple n k x' y' ∈ S_q) := fun {x' y'} hx' hy' ↦ by
          have hxf := (mem_tuples hXW₀' (zfNat_mem_omega n)).mp hx'
          have hyf := (mem_tuples hXW₀' (zfNat_mem_omega k)).mp hy'
          have hct_t := concatTuple_mem_tuples hXW₀' hx' hy'
          have hctf := (mem_tuples hXW₀' (zfNat_mem_omega (n + k))).mp hct_t
          constructor
          · rintro ⟨z, hzT, h1, h2, hzS⟩
            have hzf := (mem_tuples hXW₀' (zfNat_mem_omega (n + k))).mp hzT
            have hzeq : z = concatTuple n k x' y' :=
              func_ext hzf hctf fun idx hi ↦ by
                obtain ⟨j, rfl⟩ := index_cases hi
                by_cases hj : j.val < n
                · rw [apply_concatTuple_lt' hj]
                  exact apply_eq_of_mem (isFunction_of_isFunc hzf)
                    (h1 _ (pair_apply_mem (isFunction_of_isFunc hxf)
                      ((dom_eq_of_isFunc hxf).symm ▸ zfNat_mem_iff.mpr hj)))
                · have hja : j.val - n < k := by omega
                  have h' := apply_concatTuple_add' (l := n) (n := k) (z_l := x') (v := y') hja
                  have hj_eq : n + (j.val - n) = j.val := by omega
                  rw [hj_eq] at h'
                  rw [h']
                  have hpw := pair_apply_mem (isFunction_of_isFunc hyf)
                    ((dom_eq_of_isFunc hyf).symm ▸ zfNat_mem_iff.mpr hja)
                  have hwH := hH₀' _ (hH₀' _ (hH₀' _ (hH₀' _ (hEl₀'.1 hTk_N₀') hy') hpw)
                    (ZFSet.mem_pair.mpr (.inr rfl)))
                    (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl))
                  exact apply_eq_of_mem (isFunction_of_isFunc hzf)
                    (h2 _ (mem_shiftIdxMap.mpr ⟨⟨j.val - n, hja⟩, rfl,
                        congrArg zfNat hj_eq.symm⟩)
                      _ hpw _ (zfNat_mem_omega (j.val - n)) _ (zfNat_mem_omega j.val)
                      _ hwH rfl rfl)
            exact hzeq ▸ hzS
          · intro hS
            refine ⟨concatTuple n k x' y', hct_t, fun p hp ↦ ?_,
              fun q hq r hr i _ j _ w _ hqe hre ↦ ?_, hS⟩
            · obtain ⟨idx, _, v, _, rfl⟩ := ZFSet.mem_prod.mp (hxf.1 hp)
              obtain ⟨a, rfl⟩ := index_cases ((dom_eq_of_isFunc hxf) ▸ mem_dom.mpr ⟨v, hp⟩)
              have hv := apply_eq_of_mem (isFunction_of_isFunc hxf) hp
              have hca : apply (concatTuple n k x' y') (zfNat a.val) = v := by
                rw [apply_concatTuple_lt' a.isLt, ← hv]
              exact hca ▸ pair_apply_mem (isFunction_of_isFunc hctf)
                ((dom_eq_of_isFunc hctf).symm ▸
                  zfNat_mem_iff.mpr (show a.val < n + k by omega))
            · rw [hqe] at hq; rw [hre] at hr
              obtain ⟨a, ha1, ha2⟩ := mem_shiftIdxMap.mp hq
              have hv := apply_eq_of_mem (isFunction_of_isFunc hyf) (ha1 ▸ hr)
              have hca : apply (concatTuple n k x' y') (zfNat (n + a.val)) = w := by
                rw [apply_concatTuple_add' a.isLt, ← hv]
              have hpair_mem := pair_apply_mem (isFunction_of_isFunc hctf)
                ((dom_eq_of_isFunc hctf).symm ▸
                  zfNat_mem_iff.mpr (show n + a.val < n + k by omega))
              rw [hca, ← ha2] at hpair_mem
              exact hpair_mem
        obtain ⟨φpi, hφpi⟩ := hpos_inline.exists_formula
        have hBneg_iff : ∀ x' ∈ heredCardLtIn W₀' θ,
            x' ∈ B_neg ↔ x' ∈ tuples W₀' c.X (zfNat n) ∧
              ¬ Realize { z | z ∈ heredCardLtIn W₀' θ } φpi
                (envCons x' (envOfList [c.X, ZFSet.omega.{u}, tuples W₀' c.X (zfNat k), zfNat k,
                  tuples W₀' c.X (zfNat (n + k)), shiftIdxMap.{u} n k, S_q])) :=
          fun x' hx'H ↦ by
            have hρH : ∀ i, envCons x' (envOfList [c.X, ZFSet.omega.{u}, tuples W₀' c.X (zfNat k),
                zfNat k, tuples W₀' c.X (zfNat (n + k)), shiftIdxMap.{u} n k, S_q]) i ∈
                heredCardLtIn W₀' θ := fun i ↦ by
              have h0H' := hEl₀'.1 h0N₀'
              have hX' := hEl₀'.1 hXN₀'
              have hω' := hEl₀'.1 hωN₀'
              have hTk' := hEl₀'.1 hTk_N₀'
              have hnk' := hEl₀'.1 (hnat_N₀' k)
              have hTnk' := hEl₀'.1 hTnk_N₀'
              have hsh' := hEl₀'.1 hsh_N₀'
              have hSq' := hEl₀'.1 hSq_N₀'
              rcases i with _ | _ | _ | _ | _ | _ | _ | _ | j
              · exact hx'H
              · exact hX'
              · exact hω'
              · exact hTk'
              · exact hnk'
              · exact hTnk'
              · exact hsh'
              · exact hSq'
              · simpa [envCons_zero, envCons_succ, envOfList] using h0H'
            simp only [B_neg, mem_neg, B_pos, ZFSet.mem_sep]
            refine and_congr_right fun hx'T ↦ not_congr ?_
            rw [hφpi _ hρH]
            simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
              List.getD_cons_succ]
            unfold Positive
            constructor
            · rintro ⟨_, hall⟩ D hDH hDX ⟨f, hfH, h1, h2, h3⟩
              have hDc : IsCountableIn W₀' D :=
                ⟨f, ((mem_heredCardLtIn (hMW₀' hθM) hθReg₀'.1).mp hfH).1,
                  ⟨fun p hp ↦ let ⟨a, ha, b, hb, he⟩ := h1 p hp
                    he ▸ ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩,
                   fun a ha ↦ let ⟨b, hb, hm, hu⟩ := h2 a ha
                    ⟨b, hm, fun b' hm' ↦ hu b' (by
                      obtain ⟨_, _, b'', hb'', he⟩ := h1 _ hm'
                      exact (ZFSet.pair_inj.mp he).2 ▸ hb'') hm'⟩⟩,
                  fun a₁ ha₁ a₂ ha₂ b hb hm₁ hm₂ ↦
                    h3 a₁ ha₁ a₂ ha₂ b hb hm₁ hm₂⟩
              obtain ⟨y, hyT, hd, hav, hyF⟩ :=
                hall D ((mem_heredCardLtIn (hMW₀' hθM) hθReg₀'.1).mp hDH).1 hDX hDc
              have hyf := (mem_tuples hXW₀' (zfNat_mem_omega k)).mp hyT
              refine ⟨y, hyT, fun i hi j hj ⟨w, _, hw1, hw2⟩ ↦ hd i hi j hj
                  ((apply_eq_of_mem (isFunction_of_isFunc hyf) hw1).trans
                    (apply_eq_of_mem (isFunction_of_isFunc hyf) hw2).symm),
                fun i hi ⟨d, hd', hwd⟩ ↦ hav i hi
                  ((apply_eq_of_mem (isFunction_of_isFunc hyf) hwd) ▸ hd'),
                (hcat_eq hx'T hyT).mpr (ZFSet.mem_sep.mp hyF).2⟩
            · intro hall
              refine ⟨hx'T, fun D hDm hDX hDc ↦ ?_⟩
              obtain ⟨hDH, f, hfH, hff, hfi⟩ := countable_sub_mem_H (hMW₀' hθM) hθReg₀'
                (omega_mem_of_aleph1_mem hθReg₀' h1θ₀') (hEl₀'.1 hXN₀') hDm hDX hDc
              obtain ⟨y, hyT, hd, hav, hcz⟩ := hall D hDH hDX ⟨f, hfH,
                fun p hp ↦ let ⟨a, ha, b, hb, he⟩ := ZFSet.mem_prod.mp (hff.1 hp)
                  ⟨a, ha, b, hb, he⟩,
                fun a ha ↦ let ⟨b, hm, hu⟩ := hff.2 a ha
                  ⟨b, (ZFSet.pair_mem_prod.mp (hff.1 hm)).2, hm, fun b' _ hm' ↦ hu b' hm'⟩,
                fun a₁ ha₁ a₂ ha₂ b hb hm₁ hm₂ ↦ hfi.2 a₁ ha₁ a₂ ha₂ b hb hm₁ hm₂⟩
              have hyf := (mem_tuples hXW₀' (zfNat_mem_omega k)).mp hyT
              refine ⟨y, hyT, fun i hi j hj heq ↦ hd i hi j hj ⟨apply y i,
                  hH₀' _ (hH₀' _ (hH₀' _ (hH₀' _ (hEl₀'.1 hTk_N₀') hyT)
                    (pair_apply_mem (isFunction_of_isFunc hyf)
                      ((dom_eq_of_isFunc hyf).symm ▸ hi))) (ZFSet.mem_pair.mpr (.inr rfl)))
                    (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)),
                  pair_apply_mem (isFunction_of_isFunc hyf) ((dom_eq_of_isFunc hyf).symm ▸ hi),
                  heq ▸ pair_apply_mem (isFunction_of_isFunc hyf)
                    ((dom_eq_of_isFunc hyf).symm ▸ hj)⟩,
                fun i hi hm ↦ hav i hi ⟨apply y i, hm,
                  pair_apply_mem (isFunction_of_isFunc hyf) ((dom_eq_of_isFunc hyf).symm ▸ hi)⟩,
                ZFSet.mem_sep.mpr ⟨hyT, (hcat_eq hx'T hyT).mp hcz⟩⟩
        obtain ⟨B', hB'N₀, hB'R⟩ := elem_witness_of_HTheta (hMW₀' hθM) hθReg₀'
          (omega_mem_of_aleph1_mem hθReg₀' h1θ₀') hEl₀'
          (HThetaFormula.all (HThetaFormula.iff (.mem (.var 0) (.var 1))
            ((HThetaFormula.mem (.var 0) (.var 2)).and
              (⟨⟨φpi.reindex fun
                | 0 => 0 | 1 => 3 | 2 => 4 | 3 => 5 | 4 => 6 | 5 => 7 | 6 => 8 | 7 => 9 | _ => 10,
                fun _ _ ↦ Iff.rfl⟩⟩ : HThetaFormula W₀' θ _).not)))
          (l := [tuples W₀' c.X (zfNat n), c.X, ZFSet.omega.{u}, tuples W₀' c.X (zfNat k),
            zfNat k, tuples W₀' c.X (zfNat (n + k)), shiftIdxMap.{u} n k, S_q])
          (by intro z hz; simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
              rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
              · exact hTn_N₀'
              · exact hXN₀'
              · exact hωN₀'
              · exact hTk_N₀'
              · exact hnat_N₀' k
              · exact hTnk_N₀'
              · exact hsh_N₀'
              · exact hSq_N₀')
          ⟨c.X, hXN₀'⟩
          ⟨B_neg, hBneg_H, fun x' hx'H ↦ by
            rw [realize_reindex]
            have hcomp : envCons x' (envCons B_neg (envOfList [tuples W₀' c.X (zfNat n), c.X,
                ZFSet.omega.{u}, tuples W₀' c.X (zfNat k), zfNat k,
                tuples W₀' c.X (zfNat (n + k)), shiftIdxMap.{u} n k, S_q])) ∘
                (fun | 0 => 0 | 1 => 3 | 2 => 4 | 3 => 5 | 4 => 6 | 5 => 7 | 6 => 8 | 7 => 9
                     | _ => 10) =
                envCons x' (envOfList [c.X, ZFSet.omega.{u}, tuples W₀' c.X (zfNat k), zfNat k,
                  tuples W₀' c.X (zfNat (n + k)), shiftIdxMap.{u} n k, S_q]) := by
              funext i
              rcases i with _ | _ | _ | _ | _ | _ | _ | _ | j <;>
                simp [envCons_zero, envCons_succ, envOfList]
            rw [hcomp]; exact hBneg_iff x' hx'H⟩
        have hB'eq : B' = B_neg := ZFSet.ext fun x' ↦ by
          by_cases hx'H : x' ∈ heredCardLtIn W₀' θ
          · have hR := hB'R x' hx'H
            rw [realize_reindex] at hR
            have hcomp : envCons x' (envCons B' (envOfList [tuples W₀' c.X (zfNat n), c.X,
                ZFSet.omega.{u}, tuples W₀' c.X (zfNat k), zfNat k,
                tuples W₀' c.X (zfNat (n + k)), shiftIdxMap.{u} n k, S_q])) ∘
                (fun | 0 => 0 | 1 => 3 | 2 => 4 | 3 => 5 | 4 => 6 | 5 => 7 | 6 => 8 | 7 => 9
                     | _ => 10) =
                envCons x' (envOfList [c.X, ZFSet.omega.{u}, tuples W₀' c.X (zfNat k), zfNat k,
                  tuples W₀' c.X (zfNat (n + k)), shiftIdxMap.{u} n k, S_q]) := by
              funext i
              rcases i with _ | _ | _ | _ | _ | _ | _ | _ | j <;>
                simp [envCons_zero, envCons_succ, envOfList]
            rw [hcomp] at hR
            simp only [envCons_zero, envCons_succ] at hR
            exact hR.trans (hBneg_iff x' hx'H).symm
          · exact ⟨fun h ↦ (hx'H (hH₀' _ (hEl₀'.1 hB'N₀) h)).elim,
              fun h ↦ (hx'H (hH₀' _ hBneg_H h)).elim⟩
        exact hB'eq ▸ hB'N₀
      -- Step 3: `A_bad := (A_r ∩ tuples W₀' c.X (zfNat n)) ∩ B_neg ∈ N₀'` and `x ∈ A_bad`.
      have hbad_contra : False := by
        cases n with
        | zero =>
          have h0_eq : (S'.emb 0 0).preimage G₀' = G₀' := by
            ext p; constructor
            · rintro ⟨hp, h⟩; rw [S'.apply_emb_zero 0 hp] at h; exact h
            · intro h; exact ⟨hG₀'.subset h, by rw [S'.apply_emb_zero 0 (hG₀'.subset h)]; exact h⟩
          have hr₀'_G₀' : r₀' ∈ G₀' := by
            have h := (hGx'_ext r₀' hr₀'P hr₀'N).mpr ⟨r₀', hr₀'G, by
              rw [S'.apply_emb_zero 0 hr₀'P]; exact (S'.iters 0).poset.le_refl r₀' hr₀'P⟩
            exact h
          obtain ⟨G_k', hGk', hqGk', hpre_k⟩ := hlift_q G₀' hG₀' hr₀'_G₀'
          have hnp_Sq : ¬ Positive W₀' c.X (zfNat (0 + k)) S_q := fun hp ↦ by
            refine hposFx fun D hDm hDX hDc ↦ ?_
            obtain ⟨t, htT, htd, htD, htS⟩ := hp D hDm hDX hDc
            have htTk : t ∈ tuples W₀' c.X (zfNat k) := by simpa only [Nat.zero_add] using htT
            have hct_f : ZFSet.IsFunc (zfNat k) c.X (concatTuple 0 k x t) := by
              have h := (mem_tuples hXW₀' (zfNat_mem_omega (0 + k))).mp
                (concatTuple_mem_tuples hXW₀' hx_W₀' htTk)
              rwa [Nat.zero_add] at h
            have hct : concatTuple 0 k x t = t :=
              func_ext hct_f ((mem_tuples hXW₀' (zfNat_mem_omega k)).mp htTk)
                fun idx hi ↦ by
                  obtain ⟨j, rfl⟩ := index_cases hi
                  have h' := apply_concatTuple_add' (l := 0) (n := k) (z_l := x) (v := t) j.isLt
                  simpa only [Nat.zero_add] using h'
            exact ⟨t, htTk, by simpa only [Nat.zero_add] using htd,
              by simpa only [Nat.zero_add] using htD,
              ZFSet.mem_sep.mpr ⟨htTk, hct.symm ▸ htS⟩⟩
          have hpre_0k : (S'.emb 0 (0 + k)).preimage G_k' = G₀' := by
            have aux : ∀ {a b : ℕ} (_ : a = b) (G : Set ZFSet.{u}),
                (S'.emb 0 a).preimage G = G₀' → (S'.emb 0 b).preimage G = G₀' := by
              rintro _ _ rfl _ h; exact h
            exact aux (Nat.zero_add k).symm G_k' hpre_k
          have hev_k := (hAq_full G_k' (by simpa only [Nat.zero_add] using hGk') hpre_0k).mp hqGk'
          have hG₀r : IsGeneric (roPoset P₀') (roFilter P₀' G₀') := (ro_generic_of hG₀').1
          have hW₀r : (M.extend (roPoset P₀') hG₀r).carrier = W₀' := (ro_generic_of hG₀').2
          have hGkr : IsGeneric (roPoset (S'.iters (0 + k)).poset)
              (roFilter (S'.iters (0 + k)).poset G_k') := (ro_generic_of hGk').1
          have hWkr : (M.extend (roPoset (S'.iters (0 + k)).poset) hGkr).carrier =
              (M.extend (S'.iters (0 + k)).poset hGk').carrier := (ro_generic_of hGk').2
          have hproj_ro : projImage (roPoset P₀') (roProjGraph (S'.emb 0 k))
              (roFilter (S'.iters (0 + k)).poset G_k') = roFilter P₀' G₀' := by
            rw [← hpre_k]; exact projImage_roFilter_eq_emb_st (S'.emb 0 k) hGk'
          have hCq_m : val G₀' C_q ∈ W₀' :=
            (Name.mk ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hCqN)).1 hCq_is).value hG₀'
          have hSq_tr : HasEval W₀' c.X (zfNat (0 + k)) (val G₀' C_q) S_q :=
            hasEval_trace hXW₀' hXsub₀ (by simpa only [Nat.zero_add] using hAq_ev)
          have hcast : ∀ {V₁ V₂ : Set ZFSet.{u}} [TransitiveModel V₁] [TransitiveModel V₂]
              (_ : V₁ = V₂),
              val G₀' C_q ∈ V₁ → HasEval V₁ c.X (zfNat (0 + k)) (val G₀' C_q) S_q →
              ¬ Positive V₁ c.X (zfNat (0 + k)) S_q →
              val G₀' C_q ∈ V₂ ∧ HasEval V₂ c.X (zfNat (0 + k)) (val G₀' C_q) S_q ∧
              ¬ Positive V₂ c.X (zfNat (0 + k)) S_q := by
            intro _ _ _ _ he; subst he; intro h1 h2 h3; exact ⟨h1, h2, h3⟩
          obtain ⟨hCqr, hSq_trr, hnp_r⟩ := hcast hW₀r.symm hCq_m hSq_tr hnp_Sq
          have hno := R'.code_nonpos_false 0 k (roFilter P₀' G₀') hG₀r (val G₀' C_q) S_q
            hCqr (by simpa only [Nat.zero_add] using hSq_trr)
            (by simpa only [Nat.zero_add] using hnp_r)
            (roFilter (S'.iters (0 + k)).poset G_k') hGkr hproj_ro
          have hz_t := iterZName_mem_tuples S' (0 + k) hGkr
          have hdz_t := dropFirst_mem_tuples cantorRealsIn_mem hz_t
          have hdrop0 : dropFirst 0 k (val (roFilter (S'.iters (0 + k)).poset G_k')
              (iterZName S' (0 + k))) =
              val (roFilter (S'.iters (0 + k)).poset G_k') (iterZName S' (0 + k)) := by
            have h1 := (mem_tuples (V := (M.extend (roPoset (S'.iters (0 + k)).poset) hGkr).carrier)
              cantorRealsIn_mem (zfNat_mem_omega k)).mp hdz_t
            have h2 := (mem_tuples (V := (M.extend (roPoset (S'.iters (0 + k)).poset) hGkr).carrier)
              cantorRealsIn_mem (zfNat_mem_omega (0 + k))).mp hz_t
            have h2' : ZFSet.IsFunc (zfNat k)
                (cantorRealsIn (M.extend (roPoset (S'.iters (0 + k)).poset) hGkr).carrier)
                (val (roFilter (S'.iters (0 + k)).poset G_k') (iterZName S' (0 + k))) := by
              rw [show zfNat k = zfNat (0 + k) from congrArg zfNat (Nat.zero_add k).symm]; exact h2
            exact func_ext h1 h2' fun idx hi ↦ by
              obtain ⟨i, rfl⟩ := index_cases hi; rw [apply_dropFirst]; simp
          have hcast_ev : ∀ {V₁ V₂ : Set ZFSet.{u}} [TransitiveModel V₁] [TransitiveModel V₂]
              {m₁ m₂ : ℕ} (_ : V₁ = V₂) (_ : m₁ = m₂) {C z},
              evalCodeOn V₁ m₁ C z → evalCodeOn V₂ m₂ C z := by
            intro _ _ _ _ _ _ he hm; subst he hm; exact id
          have hcast_g : ∀ {m₁ m₂ : ℕ} (_ : m₁ = m₂) (G : Set ZFSet.{u})
              (h1 : IsGeneric (S'.iters m₁).poset G) (h2 : IsGeneric (S'.iters m₂).poset G),
              (M.extend (S'.iters m₁).poset h1).carrier =
              (M.extend (S'.iters m₂).poset h2).carrier := by rintro _ _ rfl _ _ _; rfl
          have hev_k' := hcast_ev ((hcast_g (Nat.zero_add (0 + k)) G_k' _ hGk').trans hWkr.symm)
            (by omega : 0 + (0 + k) = k) hev_k
          have hiz_eq : iterZName S' (0 + (0 + k)) = iterZName S' (0 + k) := by
            have aux : ∀ {m₁ m₂ : ℕ} (_ : m₁ = m₂), iterZName S' m₁ = iterZName S' m₂ := by
              rintro _ _ rfl; rfl
            exact aux (Nat.zero_add (0 + k))
          have hrf_eq : roFilter (S'.iters (0 + (0 + k))).poset G_k' =
              roFilter (S'.iters (0 + k)).poset G_k' := by
            have aux : ∀ {m₁ m₂ : ℕ} (_ : m₁ = m₂),
                roFilter (S'.iters m₁).poset G_k' = roFilter (S'.iters m₂).poset G_k' := by
              rintro _ _ rfl; rfl
            exact aux (Nat.zero_add (0 + k))
          rw [hrf_eq, hiz_eq] at hev_k'
          exact hno (hdrop0.symm ▸ hev_k')
        | succ n' =>
          let n := n' + 1
          have hn_pos : 0 < n := Nat.succ_pos n'
          obtain ⟨C_r, hCrN, hCr_is, A_r, hAr_m, hAr_ev, hAr_iff, hAr_full⟩ :=
            readMatches_both_forall_of_tower mp' R' h1_0N h0N hn_pos (hEmb0N' n)
              (hemb_appN' n) hG₀' (by simpa only [Nat.zero_add] using hr₀'P) hr₀'N
          have hx_Ar : x ∈ A_r :=
            (hAr_iff x (by simpa only [Nat.zero_add] using hx)
              G_x' (by simpa only [Nat.zero_add] using hGx'_gen)
              (by simpa only [Nat.zero_add] using hGx'_base)
              (by simpa only [ExtendsElem, Nat.zero_add] using hGx'_ext)).mp hr₀'G
          let A_bad := (A_r ∩ tuples W₀' c.X (zfNat n)) ∩ B_neg
          have hpos_bad : Positive W₀' c.X (zfNat n) A_bad := by
            by_contra hnp
            have hAbad_N₀' : A_bad ∈ N₀' := by
              have hAr_tr_N₀' : A_r ∩ tuples W₀' c.X (zfNat n) ∈ N₀' :=
                htrace_N₀' n hCrN hCr_is hAr_m (by simpa only [Nat.zero_add] using hAr_ev)
              have hAbad_m : A_bad ∈ W₀' :=
                inter_mem
                  ((ZFSet.ext fun _ ↦ by simp [ZFSet.mem_inter, and_comm] :
                    A_r ∩ tuples W₀' c.X (zfNat n) =
                      ZFSet.sep (fun z ↦ z ∈ A_r) (tuples W₀' c.X (zfNat n))) ▸
                    sep_mem_of_definable (by have _ := hAr_m; zfdef)
                      (tuples_mem _ hXW₀' _ (TransitiveModel.trans omega_mem (zfNat_mem_omega n))))
                  (TransitiveModel.trans
                    (borel_mem _ hXW₀' _ (TransitiveModel.trans omega_mem (zfNat_mem_omega n)))
                    hBneg_bor)
              have hAbad_H : A_bad ∈ heredCardLtIn W₀' θ :=
                subset_mem_heredCardLtIn_of_mem (hMW₀' hθM) hθReg₀'.1 hAbad_m
                  (hEl₀'.1 (htupl_N₀' n))
                  fun _ hz ↦ (ZFSet.mem_inter.mp (ZFSet.mem_inter.mp hz).1).2
              obtain ⟨A', hA'N₀, hA'R⟩ := elem_witness_of_HTheta (hMW₀' hθM) hθReg₀'
                (omega_mem_of_aleph1_mem hθReg₀' h1θ₀') hEl₀'
                (HThetaFormula.all (HThetaFormula.iff (.mem (.var 0) (.var 1))
                  ((HThetaFormula.mem (.var 0) (.var 2)).and
                    (HThetaFormula.mem (.var 0) (.var 3)))))
                (l := [A_r ∩ tuples W₀' c.X (zfNat n), B_neg])
                (by intro z hz; simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
                    rcases hz with rfl | rfl <;> assumption)
                ⟨B_neg, hBneg_N₀'⟩
                ⟨A_bad, hAbad_H, fun u _ ↦ ZFSet.mem_inter⟩
              have hA'eq : A' = A_bad := ZFSet.ext fun u ↦ by
                by_cases huH : u ∈ heredCardLtIn W₀' θ
                · have hR := hA'R u huH
                  simp only [envCons_zero, envCons_succ] at hR
                  rw [hR, ZFSet.mem_inter]
                  simp only [envOfList, List.getD_cons_zero, List.getD_cons_succ]
                · exact ⟨fun h ↦ (huH (hH₀' _ (hEl₀'.1 hA'N₀) h)).elim,
                    fun h ↦ (huH (hH₀' _ hAbad_H h)).elim⟩
              exact hA'eq ▸ hA'N₀
            obtain ⟨φp, hφp⟩ := ht_positive_nat (hMW₀' hθM) hθReg₀'
              (omega_mem_of_aleph1_mem hθReg₀' h1θ₀') n 0 1 2 3 4
            have hTn_N₀' := htupl_N₀' n
            have hnp_r : ¬ Realize { z | z ∈ heredCardLtIn W₀' θ } φp
                (envOfList [c.X, zfNat n, A_bad, tuples W₀' c.X (zfNat n), ZFSet.omega.{u}]) :=
              fun h ↦ hnp ((hφp _ (fun i ↦ by
                rcases i with _ | _ | _ | _ | _ | _
                · exact hEl₀'.1 hXN₀'
                · exact hEl₀'.1 (hnat_N₀' n)
                · exact hEl₀'.1 hAbad_N₀'
                · exact hEl₀'.1 hTn_N₀'
                · exact hEl₀'.1 hωN₀'
                · exact hEl₀'.1 h0N₀')
                rfl rfl (hEl₀'.1 hXN₀') rfl).mp h)
            have hD_ex : ∃ D ∈ N₀', D ⊆ c.X ∧ IsCountableIn W₀' D ∧
                ∀ z ∈ tuples W₀' c.X (zfNat n), Distinct (zfNat n) z →
                  CaptureVertices.Avoids (zfNat n) z D → z ∉ A_bad := by
              unfold Positive at hnp; push Not at hnp
              obtain ⟨D, hDm, hDX, hDc, hDno⟩ := hnp
              obtain ⟨hDH, f, hfH, hff, hfi⟩ := countable_sub_mem_H (hMW₀' hθM) hθReg₀'
                (omega_mem_of_aleph1_mem hθReg₀' h1θ₀') (hEl₀'.1 hXN₀') hDm hDX hDc
              have hfm : HThetaFormula W₀' θ fun ρ ↦
                  (∀ d ∈ ρ 0, d ∈ ρ 1) ∧
                  (∃ f ∈ heredCardLtIn W₀' θ,
                    (∀ p ∈ f, ∃ a ∈ ρ 0, ∃ b ∈ ρ 2, p = ZFSet.pair a b) ∧
                    (∀ a ∈ ρ 0, ∃ b ∈ ρ 2, ZFSet.pair a b ∈ f ∧
                      ∀ b' ∈ ρ 2, ZFSet.pair a b' ∈ f → b' = b) ∧
                    ∀ a₁ ∈ ρ 0, ∀ a₂ ∈ ρ 0, ∀ b ∈ ρ 2,
                      ZFSet.pair a₁ b ∈ f → ZFSet.pair a₂ b ∈ f → a₁ = a₂) ∧
                  ∀ z ∈ ρ 3,
                    (∀ i ∈ ρ 4, ∀ j ∈ ρ 4,
                      (∃ w ∈ heredCardLtIn W₀' θ, ZFSet.pair i w ∈ z ∧ ZFSet.pair j w ∈ z) →
                      i = j) →
                    (∀ i ∈ ρ 4, ¬ ∃ d ∈ ρ 0, ZFSet.pair i d ∈ z) → z ∉ ρ 5 := by
                have _ := hMW₀' hθM
                have _ := omega_mem_of_aleph1_mem hθReg₀' h1θ₀'
                have h1 : HThetaFormula W₀' θ fun ρ ↦ ∀ d ∈ ρ 0, d ∈ ρ 1 := by htheta_auto
                have h2 : HThetaFormula W₀' θ fun ρ ↦
                    ∃ f ∈ heredCardLtIn W₀' θ,
                      (∀ p ∈ f, ∃ a ∈ ρ 0, ∃ b ∈ ρ 2, p = ZFSet.pair a b) ∧
                      (∀ a ∈ ρ 0, ∃ b ∈ ρ 2, ZFSet.pair a b ∈ f ∧
                        ∀ b' ∈ ρ 2, ZFSet.pair a b' ∈ f → b' = b) ∧
                      ∀ a₁ ∈ ρ 0, ∀ a₂ ∈ ρ 0, ∀ b ∈ ρ 2,
                        ZFSet.pair a₁ b ∈ f → ZFSet.pair a₂ b ∈ f → a₁ = a₂ := by htheta_auto
                have h3 : HThetaFormula W₀' θ fun σ ↦
                    ∀ i ∈ σ 5, ∀ j ∈ σ 5,
                      (∃ w ∈ heredCardLtIn W₀' θ, ZFSet.pair i w ∈ σ 0 ∧ ZFSet.pair j w ∈ σ 0) →
                      i = j := by htheta_auto
                have h4 : HThetaFormula W₀' θ fun σ ↦
                    ∀ i ∈ σ 5, ¬ ∃ d ∈ σ 1, ZFSet.pair i d ∈ σ 0 := by htheta_auto
                have h5 : HThetaFormula W₀' θ fun ρ ↦
                    ∀ z ∈ ρ 3,
                      (∀ i ∈ ρ 4, ∀ j ∈ ρ 4,
                        (∃ w ∈ heredCardLtIn W₀' θ, ZFSet.pair i w ∈ z ∧ ZFSet.pair j w ∈ z) →
                        i = j) →
                      (∀ i ∈ ρ 4, ¬ ∃ d ∈ ρ 0, ZFSet.pair i d ∈ z) → z ∉ ρ 5 :=
                  (HThetaFormula.all ((HThetaFormula.mem (.var 0) (.var 4)).imp
                    ((h3.and h4).imp (HThetaFormula.mem (.var 0) (.var 6)).not))).of_iff
                    fun ρ hρ ↦ by
                      simp only [envCons_zero, envCons_succ]
                      constructor
                      · intro h z hz hd hav; exact h z (hH₀' _ (hρ 3) hz) hz ⟨hd, hav⟩
                      · intro h z _ hz ⟨hd, hav⟩; exact h z hz hd hav
                exact h1.and (h2.and h5)
              obtain ⟨D', hD'N₀, hD'R⟩ := elem_witness_of_HTheta (hMW₀' hθM) hθReg₀'
                (omega_mem_of_aleph1_mem hθReg₀' h1θ₀') hEl₀' hfm
                (l := [c.X, ZFSet.omega.{u}, tuples W₀' c.X (zfNat n), zfNat n, A_bad])
                (by intro z hz; simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
                    rcases hz with rfl | rfl | rfl | rfl | rfl
                    · exact hXN₀'
                    · exact hωN₀'
                    · exact hTn_N₀'
                    · exact hnat_N₀' n
                    · exact hAbad_N₀')
                ⟨c.X, hXN₀'⟩
                ⟨D, hDH, hDX, ⟨f, hfH,
                  fun p hp ↦ let ⟨a, ha, b, hb, he⟩ := ZFSet.mem_prod.mp (hff.1 hp)
                    ⟨a, ha, b, hb, he⟩,
                  fun a ha ↦ let ⟨b, hm, hu⟩ := hff.2 a ha
                    ⟨b, (ZFSet.pair_mem_prod.mp (hff.1 hm)).2, hm, fun b' _ hm' ↦ hu b' hm'⟩,
                  fun a₁ ha₁ a₂ ha₂ b hb hm₁ hm₂ ↦ hfi.2 a₁ ha₁ a₂ ha₂ b hb hm₁ hm₂⟩,
                  fun z hzT hd ha hzA ↦ by
                    have hzf := (mem_tuples hXW₀' (zfNat_mem_omega n)).mp hzT
                    exact hDno z hzT
                      (fun i hi j hj heq ↦ hd i hi j hj ⟨apply z i,
                        hH₀' _ (hH₀' _ (hH₀' _ (hEl₀'.1 hTn_N₀') hzT |>
                          fun h ↦ hH₀' _ h (pair_apply_mem (isFunction_of_isFunc hzf)
                            ((dom_eq_of_isFunc hzf).symm ▸ hi))) (ZFSet.mem_pair.mpr (.inr rfl)))
                          (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)),
                        pair_apply_mem (isFunction_of_isFunc hzf)
                          ((dom_eq_of_isFunc hzf).symm ▸ hi),
                        heq ▸ pair_apply_mem (isFunction_of_isFunc hzf)
                          ((dom_eq_of_isFunc hzf).symm ▸ hj)⟩)
                      (fun i hi hm ↦ ha i hi ⟨apply z i, hm,
                        pair_apply_mem (isFunction_of_isFunc hzf)
                          ((dom_eq_of_isFunc hzf).symm ▸ hi)⟩) hzA⟩
              obtain ⟨hD'X, ⟨f', hf'H, h1, h2, h3⟩, hD'no⟩ := hD'R
              refine ⟨D', hD'N₀, hD'X, ⟨f', ((mem_heredCardLtIn (hMW₀' hθM) hθReg₀'.1).mp hf'H).1,
                ⟨fun p hp ↦ let ⟨a, ha, b, hb, he⟩ := h1 p hp
                  he ▸ ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩,
                 fun a ha ↦ let ⟨b, hb, hm, hu⟩ := h2 a ha
                  ⟨b, hm, fun b' hm' ↦ hu b' (by
                    obtain ⟨_, _, b'', hb'', he⟩ := h1 _ hm'
                    exact (ZFSet.pair_inj.mp he).2 ▸ hb'') hm'⟩⟩,
                fun a₁ ha₁ a₂ ha₂ b hb hm₁ hm₂ ↦
                  h3 a₁ ha₁ a₂ ha₂ b hb hm₁ hm₂⟩,
                fun z hzT hd ha ↦ by
                  have hzf := (mem_tuples hXW₀' (zfNat_mem_omega n)).mp hzT
                  exact hD'no z hzT
                    (fun i hi j hj ⟨w, _, h1', h2'⟩ ↦ hd i hi j hj
                      ((apply_eq_of_mem (isFunction_of_isFunc hzf) h1').trans
                        (apply_eq_of_mem (isFunction_of_isFunc hzf) h2').symm))
                    (fun i hi ⟨d, hd', hzd⟩ ↦ ha i hi
                      ((apply_eq_of_mem (isFunction_of_isFunc hzf) hzd) ▸ hd'))⟩
            obtain ⟨D', hD'N₀, hD'X, hD'c, hD'no⟩ := hD_ex
            have hD'subN₀ : D' ⊆ N₀' := elemSubmodel_countable_subset (hMW₀' hθM) hθReg₀'
              (omega_mem_of_aleph1_mem hθReg₀' h1θ₀') hEl₀' hD'N₀ hD'c
            have hD'subN : D' ⊆ N := fun z hz ↦
              hN₀'_inter z (hH_M _ (hEl.1 hXN) (hD'X hz)) (hD'subN₀ hz)
            exact hD'no x hx_W₀' hxd (fun i hi hm ↦ hxN i hi (hD'subN hm))
              (ZFSet.mem_inter.mpr ⟨ZFSet.mem_inter.mpr ⟨hx_Ar, hx_W₀'⟩, hx_Bneg⟩)
          -- Obtain Cantor codes `C_neg` for `B_neg` and `C_bad := pairInterCode C_r C_neg`.
          obtain ⟨C_neg, hCneg_m, hCneg_evX⟩ := exists_code_of_borel hXW₀' (zfNat_mem_omega n)
            (zfNat_mem_iff.mpr hn_pos)
            (fun t ht ↦ by
              have htf := (mem_tuples hXW₀' (zfNat_mem_omega n)).mp ht
              have h0 := mem_cantorRealsIn.mp (hXsub₀ (apply_mem_codomain htf
                (zfNat_mem_iff.mpr hn_pos)))
              exact zfNat_subset_omega_st 2 (apply_mem_codomain h0.2 (zfNat_mem_omega 0))) hBneg_bor
          obtain ⟨A_neg, _, hAneg_ev, hAneg_eq⟩ := hasEval_cantor_of_X' hXW₀' hXsub₀ hCneg_m
            hCneg_evX
          have hCr_m : val G₀' C_r ∈ W₀' :=
            (Name.mk ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hCrN)).1 hCr_is).value hG₀'
          let C_bad := pairInterCode W₀' n (val G₀' C_r) C_neg
          have hCbad_ev : HasEval W₀' (cantorRealsIn W₀') (zfNat n) C_bad (A_r ∩ A_neg) :=
            hasEval_pairInterCode cantorRealsIn_mem hCr_m hCneg_m
              (by simpa only [Nat.zero_add] using hAr_ev) hAneg_ev
          have hCbad_tr : HasEval W₀' c.X (zfNat n) C_bad A_bad := by
            have ht := hasEval_trace hXW₀' hXsub₀ hCbad_ev
            have heq : (A_r ∩ A_neg) ∩ tuples W₀' c.X (zfNat n) = A_bad := by
              change (A_r ∩ A_neg) ∩ tuples W₀' c.X (zfNat n) =
                (A_r ∩ tuples W₀' c.X (zfNat n)) ∩ B_neg
              rw [← hAneg_eq]; ext z; simp only [ZFSet.mem_inter]; tauto
            rwa [heq] at ht
          have hG₀r : IsGeneric (roPoset P₀') (roFilter P₀' G₀') := (ro_generic_of hG₀').1
          have hW₀r : (M.extend (roPoset P₀') hG₀r).carrier = W₀' := (ro_generic_of hG₀').2
          have hcast_b : ∀ {V₁ V₂ : Set ZFSet.{u}} [TransitiveModel V₁] [TransitiveModel V₂]
              (_ : V₁ = V₂), C_bad ∈ V₁ → HasEval V₁ c.X (zfNat n) C_bad A_bad →
              Positive V₁ c.X (zfNat n) A_bad →
              C_bad ∈ V₂ ∧ HasEval V₂ c.X (zfNat n) C_bad A_bad ∧
              Positive V₂ c.X (zfNat n) A_bad := by
            intro _ _ _ _ he; subst he; intro h1 h2 h3; exact ⟨h1, h2, h3⟩
          obtain ⟨hCbad_r, hCbad_tr_r, hpos_bad_r⟩ := hcast_b hW₀r.symm
            (pairInterCode_mem hCr_m hCneg_m) hCbad_tr hpos_bad
          obtain ⟨r_b, hr_b, hr_hit⟩ := R'.code_pos_mem_quotient 0 n (roFilter P₀' G₀') hG₀r
            C_bad A_bad hCbad_r (by simpa only [Nat.zero_add] using hCbad_tr_r)
            (by simpa only [Nat.zero_add] using hpos_bad_r)
          obtain ⟨H_n', hH_n', hr_bH, hpr_n⟩ :=
            exists_generic_of_mem_quotient (R'.toReadTableTower.proj 0 n) hG₀r hr_b
          let G_n' : Set ZFSet.{u} := roPreFilter (S'.iters (0 + n)).poset H_n'
          obtain ⟨hGn', hHn'_eq, hWn'⟩ := roPreFilter_generic hH_n'
          have hpre_n : (S'.emb 0 n).preimage G_n' = G₀' := by
            have hp := projImage_roFilter_eq_emb_st (S'.emb 0 n) hGn'
            have h1 : projImage (roPoset P₀') (roProjGraph (S'.emb 0 n))
                (roFilter (S'.iters (0 + n)).poset G_n') = roFilter P₀' G₀' := by
              rw [hHn'_eq]; exact hpr_n
            rw [h1] at hp
            have h2 := congrArg (roPreFilter P₀') hp.symm
            change roPreFilter P₀' (roFilter P₀' ((S'.emb 0 n).preimage G_n')) =
              roPreFilter P₀' (roFilter P₀' G₀') at h2
            rwa [roPreFilter_roFilter_eq ((S'.emb 0 n).preimage_isGeneric hGn'),
              roPreFilter_roFilter_eq hG₀'] at h2
          have hz_n_bad : evalCodeOn (M.extend (S'.iters (0 + n)).poset hGn').carrier n C_bad
              (val H_n' (iterZName S' (0 + n))) := by
            have hraw := hr_hit H_n' hH_n' hr_bH hpr_n
            have hzt := iterZName_mem_tuples S' (0 + n) hH_n'
            have hdzt := dropFirst_mem_tuples cantorRealsIn_mem hzt
            have hdrop0 : dropFirst 0 n (val H_n' (iterZName S' (0 + n))) =
                val H_n' (iterZName S' (0 + n)) := by
              have h1 := (mem_tuples
                (V := (M.extend (roPoset (S'.iters (0 + n)).poset) hH_n').carrier)
                cantorRealsIn_mem (zfNat_mem_omega n)).mp hdzt
              have h2 := (mem_tuples
                (V := (M.extend (roPoset (S'.iters (0 + n)).poset) hH_n').carrier)
                cantorRealsIn_mem (zfNat_mem_omega (0 + n))).mp hzt
              have h2' : ZFSet.IsFunc (zfNat n)
                  (cantorRealsIn (M.extend (roPoset (S'.iters (0 + n)).poset) hH_n').carrier)
                  (val H_n' (iterZName S' (0 + n))) := by
                rw [show zfNat n = zfNat (0 + n) from congrArg zfNat (Nat.zero_add n).symm]
                exact h2
              exact func_ext h1 h2' fun idx hi ↦ by
                obtain ⟨i, rfl⟩ := index_cases hi; rw [apply_dropFirst]; simp
            rw [hdrop0] at hraw
            have hcast_n : ∀ {V₁ V₂ : Set ZFSet.{u}} [TransitiveModel V₁] [TransitiveModel V₂]
                (_ : V₁ = V₂) {z}, evalCodeOn V₁ n C_bad z → evalCodeOn V₂ n C_bad z := by
              intro _ _ _ _ he; subst he; exact id
            exact hcast_n hWn'.symm hraw
          have hzn_t : val H_n' (iterZName S' (0 + n)) ∈
              tuples (M.extend (S'.iters (0 + n)).poset hGn').carrier
                (cantorRealsIn (M.extend (S'.iters (0 + n)).poset hGn').carrier)
                (zfNat n) := by
            have hzt := iterZName_mem_tuples S' (0 + n) hH_n'
            rw [show zfNat n = zfNat (0 + n) from congrArg zfNat (Nat.zero_add n).symm]
            have hcast_t : ∀ {V₁ V₂ : Set ZFSet.{u}} [TransitiveModel V₁] [TransitiveModel V₂]
                (_ : V₁ = V₂) {z}, z ∈ tuples V₁ (cantorRealsIn V₁) (zfNat (0 + n)) →
                z ∈ tuples V₂ (cantorRealsIn V₂) (zfNat (0 + n)) := by
              intro _ _ _ _ he; subst he; exact id
            exact hcast_t hWn'.symm hzt
          have hW₀_Wn' : W₀' ⊆ (M.extend (S'.iters (0 + n)).poset hGn').carrier := by
            have h := projImage_ext_sub (R'.toReadTableTower.proj 0 n) hH_n'
            have aux : ∀ {F₁ F₂ : Set ZFSet.{u}} (_ : F₁ = F₂)
                (a : IsGeneric (roPoset P₀') F₁) (b : IsGeneric (roPoset P₀') F₂),
                (M.extend (roPoset P₀') a).carrier = (M.extend (roPoset P₀') b).carrier := by
              rintro _ _ rfl _ _; rfl
            have hW₀_eq := (aux hpr_n (projImage_generic (R'.toReadTableTower.proj 0 n) hH_n')
              hG₀r).trans hW₀r
            rw [← hW₀_eq, hWn']; exact h
          have hcast_gen : ∀ {m₁ m₂ : ℕ} (_ : m₁ = m₂) {G : Set ZFSet.{u}},
              IsGeneric (S'.iters m₁).poset G → IsGeneric (S'.iters m₂).poset G := by
            rintro _ _ rfl _ h; exact h
          have hGn'_n : IsGeneric (S'.iters n).poset G_n' := hcast_gen (Nat.zero_add n) hGn'
          have hWn'_eq : (M.extend (S'.iters (0 + n)).poset hGn').carrier =
              (M.extend (S'.iters n).poset hGn'_n).carrier := by
            have aux : ∀ {m₁ m₂ : ℕ} (_ : m₁ = m₂) (h1 : IsGeneric (S'.iters m₁).poset G_n')
                (h2 : IsGeneric (S'.iters m₂).poset G_n'),
                (M.extend (S'.iters m₁).poset h1).carrier =
                (M.extend (S'.iters m₂).poset h2).carrier := by rintro _ _ rfl _ _; rfl
            exact aux (Nat.zero_add n) hGn' hGn'_n
          obtain ⟨hev_r, hev_neg⟩ := (evalCodeOn_pairInterCode_iff hW₀_Wn' hCr_m hCneg_m
            (by simpa only [Nat.zero_add] using hAr_ev) hAneg_ev hzn_t).mp hz_n_bad
          have hr₀'_Gn' : r₀' ∈ G_n' := (hAr_full G_n' hGn' hpre_n).mpr
            (by
              have hcast_ev : ∀ {V₁ V₂ : Set ZFSet.{u}} [TransitiveModel V₁] [TransitiveModel V₂]
                  {m₁ m₂ : ℕ} (_ : V₁ = V₂) (_ : m₁ = m₂) {C z},
                  evalCodeOn V₁ m₁ C z → evalCodeOn V₂ m₂ C z := by
                intro _ _ _ _ _ _ he hm; subst he hm; exact id
              have hHn_eq_n : roFilter (S'.iters (0 + n)).poset G_n' = H_n' := hHn'_eq
              rw [show roFilter (S'.iters (0 + n)).poset G_n' = H_n' from hHn_eq_n]
              exact hcast_ev rfl (Nat.zero_add n).symm hev_r)
          obtain ⟨G_nk', hGnk', hqGnk', hpre_nk⟩ := hlift_q G_n' hGn'_n hr₀'_Gn'
          have hpre_0nk : (S'.emb 0 (n + k)).preimage G_nk' = G₀' := by
            rw [← hpre_n, ← hpre_nk]
            ext p; constructor
            · rintro ⟨hp, hpG⟩
              have hc : apply (S'.emb (0 + n) k).fn (apply (S'.emb 0 n).fn p) =
                  apply (S'.emb 0 (n + k)).fn p := by
                have h := S'.emb_comm 0 n k hp
                simpa only [Nat.zero_add] using h.symm
              have hmem_m : apply (S'.emb (0 + n) k).fn (apply (S'.emb 0 n).fn p) ∈ G_nk' := by
                rw [hc]; exact hpG
              have hmem_n : apply (S'.emb n k).fn (apply (S'.emb 0 n).fn p) ∈ G_nk' := by
                have aux : ∀ {m₁ m₂ : ℕ} (_ : m₁ = m₂)
                    (_ : apply (S'.emb m₁ k).fn (apply (S'.emb 0 n).fn p) ∈ G_nk'),
                    apply (S'.emb m₂ k).fn (apply (S'.emb 0 n).fn p) ∈ G_nk' := by
                  rintro _ _ rfl h; exact h
                exact aux (Nat.zero_add n) hmem_m
              have hmem_P : apply (S'.emb 0 n).fn p ∈ (S'.iters n).poset.P := by
                have h := (S'.emb 0 n).apply_mem_P hp
                have aux : ∀ {m₁ m₂ : ℕ} (_ : m₁ = m₂)
                    (_ : apply (S'.emb 0 n).fn p ∈ (S'.iters m₁).poset.P),
                    apply (S'.emb 0 n).fn p ∈ (S'.iters m₂).poset.P := by
                  rintro _ _ rfl h'; exact h'
                exact aux (Nat.zero_add n) h
              exact ⟨hp, hmem_P, hmem_n⟩
            · rintro ⟨hp, _, hpG⟩
              have hc : apply (S'.emb (0 + n) k).fn (apply (S'.emb 0 n).fn p) =
                  apply (S'.emb 0 (n + k)).fn p := by
                have h := S'.emb_comm 0 n k hp
                simpa only [Nat.zero_add] using h.symm
              refine ⟨hp, ?_⟩
              rw [← hc]
              have aux : ∀ {m₁ m₂ : ℕ} (_ : m₁ = m₂)
                  (_ : apply (S'.emb m₁ k).fn (apply (S'.emb 0 n).fn p) ∈ G_nk'),
                  apply (S'.emb m₂ k).fn (apply (S'.emb 0 n).fn p) ∈ G_nk' := by
                rintro _ _ rfl h; exact h
              exact aux (Nat.zero_add n).symm hpG
          have hev_q := (hAq_full G_nk' (by simpa only [Nat.zero_add] using hGnk')
            hpre_0nk).mp hqGnk'
          let H_nk' := roFilter (S'.iters (n + k)).poset G_nk'
          have hHnk' : IsGeneric (roPoset (S'.iters (n + k)).poset) H_nk' := (ro_generic_of hGnk').1
          have hWnk' : (M.extend (roPoset (S'.iters (n + k)).poset) hHnk').carrier =
              (M.extend (S'.iters (n + k)).poset hGnk').carrier := (ro_generic_of hGnk').2
          have hWn_Wnk : (M.extend (S'.iters (0 + n)).poset hGn').carrier ⊆
              (M.extend (S'.iters (n + k)).poset hGnk').carrier := by
            have hsub := projImage_ext_sub (R'.toReadTableTower.proj n k) hHnk'
            have hp := projImage_roFilter_eq_emb_st (S'.emb n k) hGnk'
            rw [hpre_nk] at hp
            rw [hWn'_eq, ← (ro_generic_of hGn'_n).2, ← hWnk']
            exact fun z hz ↦ hsub (by
              have aux : ∀ {F₁ F₂ : Set ZFSet.{u}} (_ : F₁ = F₂)
                  (a : IsGeneric (roPoset (S'.iters n).poset) F₁)
                  (b : IsGeneric (roPoset (S'.iters n).poset) F₂),
                  (M.extend (roPoset (S'.iters n).poset) a).carrier =
                  (M.extend (roPoset (S'.iters n).poset) b).carrier := by
                rintro _ _ rfl _ _; rfl
              exact (aux hp.symm _ _).subset hz)
          have hW₀_Wnk' : W₀' ⊆ (M.extend (S'.iters (n + k)).poset hGnk').carrier :=
            hW₀_Wn'.trans hWn_Wnk
          have hdl_eq : dropLast n (val H_nk' (iterZName S' (n + k))) =
              val H_n' (iterZName S' (0 + n)) := by
            have hH_n'_eq_n : roFilter (S'.iters n).poset G_n' = H_n' := by
              have aux : ∀ {m₁ m₂ : ℕ} (_ : m₁ = m₂)
                  (h : roFilter (S'.iters m₁).poset G_n' = H_n'),
                  roFilter (S'.iters m₂).poset G_n' = H_n' := by rintro _ _ rfl h; exact h
              exact aux (Nat.zero_add n) hHn'_eq
            have heq_n : iterZName S' n = iterZName S' (0 + n) := by
              have aux : ∀ {m₁ m₂ : ℕ} (_ : m₁ = m₂), iterZName S' m₁ = iterZName S' m₂ := by
                rintro _ _ rfl; rfl
              exact aux (Nat.zero_add n).symm
            rw [← heq_n, ← hH_n'_eq_n, ← hpre_nk, ← projImage_roFilter_eq_emb_st (S'.emb n k) hGnk']
            exact iterZName_dropLast S' n k hHnk'
          have hev_neg_nk : evalCodeOn (M.extend (S'.iters (n + k)).poset hGnk').carrier (n + k)
              C_neg (val H_nk' (iterZName S' (n + k))) := by
            have hz_nk_t : val H_nk' (iterZName S' (n + k)) ∈
                tuples (M.extend (S'.iters (n + k)).poset hGnk').carrier
                  (cantorRealsIn (M.extend (S'.iters (n + k)).poset hGnk').carrier)
                  (zfNat (n + k)) := by
              have hzt := iterZName_mem_tuples S' (n + k) hHnk'
              have hcast_t : ∀ {V₁ V₂ : Set ZFSet.{u}} [TransitiveModel V₁] [TransitiveModel V₂]
                  (_ : V₁ = V₂) {z}, z ∈ tuples V₁ (cantorRealsIn V₁) (zfNat (n + k)) →
                  z ∈ tuples V₂ (cantorRealsIn V₂) (zfNat (n + k)) := by
                intro _ _ _ _ he; subst he; exact id
              exact hcast_t hWnk' hzt
            refine (evalCodeOn_padRight_iff hW₀_Wnk' hCneg_m hAneg_ev hz_nk_t).mpr ?_
            rw [hdl_eq]
            obtain ⟨A1, hA1m, hA1⟩ := hasEval_cantor_lift hW₀_Wn' hCneg_m hAneg_ev
            obtain ⟨A2, hA2m, hA2⟩ := hasEval_cantor_lift hW₀_Wnk' hCneg_m hAneg_ev
            have hzn_cr : val H_n' (iterZName S' (0 + n)) ∈
                tuples (M.extend (S'.iters (0 + n)).poset hGn').carrier
                  (cantorRealsIn (M.extend (S'.iters (0 + n)).poset hGn').carrier)
                  (zfNat n) := hzn_t
            exact (evalCodeOn_abs hWn_Wnk hzn_cr ⟨A1, hA1m, hA1⟩ ⟨A2, hA2m, hA2⟩).mp hev_neg
          let C_sbad := pairInterCode W₀' (n + k) (val G₀' C_q) C_neg
          have hCneg_pr : HasEval W₀' (cantorRealsIn W₀') (zfNat (n + k)) C_neg
              (ZFSet.sep (fun z ↦ dropLast n z ∈ A_neg)
                (tuples W₀' (cantorRealsIn W₀') (zfNat (n + k)))) :=
            hasEval_padRight cantorRealsIn_mem k hAneg_ev
          have hCq_m : val G₀' C_q ∈ W₀' :=
            (Name.mk ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hCqN)).1 hCq_is).value hG₀'
          have hCsbad_ev := hasEval_pairInterCode cantorRealsIn_mem hCq_m hCneg_m
            (by simpa only [Nat.zero_add] using hAq_ev) hCneg_pr
          let S_bad := S_q ∩ ZFSet.sep (fun z ↦ dropLast n z ∈ B_neg)
            (tuples W₀' c.X (zfNat (n + k)))
          have hCsbad_tr : HasEval W₀' c.X (zfNat (n + k)) C_sbad S_bad := by
            have ht := hasEval_trace hXW₀' hXsub₀ hCsbad_ev
            have heq : (A_q ∩ ZFSet.sep (fun z ↦ dropLast n z ∈ A_neg)
                (tuples W₀' (cantorRealsIn W₀') (zfNat (n + k)))) ∩
                tuples W₀' c.X (zfNat (n + k)) = S_bad := by
              ext z; simp only [S_bad, S_q, ZFSet.mem_inter, ZFSet.mem_sep]
              constructor
              · rintro ⟨⟨hq', ⟨hzcr, hdl⟩⟩, hzX⟩
                have hdlX : dropLast n z ∈ tuples W₀' c.X (zfNat n) :=
                  (mem_tuples hXW₀' (zfNat_mem_omega n)).mpr
                    (dropLast_func ((mem_tuples hXW₀' (zfNat_mem_omega (n + k))).mp hzX))
                exact ⟨⟨hq', hzX⟩, hzX, hAneg_eq ▸ ZFSet.mem_inter.mpr ⟨hdl, hdlX⟩⟩
              · rintro ⟨⟨hq', hzX⟩, ⟨_, hdl⟩⟩
                exact ⟨⟨hq', tuples_sub_cantor hXW₀' hXsub₀ _ (zfNat_mem_omega (n + k)) hzX,
                  (ZFSet.mem_inter.mp (hAneg_eq.symm ▸ hdl)).1⟩, hzX⟩
            rwa [heq] at ht
          have hnp_Sbad : ¬ Positive W₀' c.X (zfNat (n + k)) S_bad := fun hp ↦ by
            obtain ⟨z, hzT, hzd, hzD, hzS⟩ := hp D₀ hD₀m hD₀X hD₀c
            have hzf := (mem_tuples hXW₀' (zfNat_mem_omega (n + k))).mp hzT
            let x' := dropLast n z
            let y' := dropFirst n k z
            have hx'T : x' ∈ tuples W₀' c.X (zfNat n) :=
              (mem_tuples hXW₀' (zfNat_mem_omega n)).mpr (dropLast_func hzf)
            have hy'T : y' ∈ tuples W₀' c.X (zfNat k) :=
              dropFirst_mem_tuples hXW₀' hzT
            have hct_z : concatTuple n k x' y' = z :=
              func_ext
                ((mem_tuples hXW₀' (zfNat_mem_omega (n + k))).mp
                  (concatTuple_mem_tuples hXW₀' hx'T hy'T)) hzf
                fun idx hi ↦ by
                  obtain ⟨j, rfl⟩ := index_cases hi
                  by_cases hj : j.val < n
                  · rw [apply_concatTuple_lt' hj, apply_dropLast hzf (zfNat_mem_iff.mpr hj)]
                  · have hja : j.val - n < k := by omega
                    have h' := apply_concatTuple_add' (l := n) (n := k) (z_l := x') (v := y') hja
                    rw [show n + (j.val - n) = j.val by omega] at h'
                    rw [h', apply_dropFirst (i := ⟨j.val - n, hja⟩)]
                    exact congrArg (apply z)
                      (congrArg zfNat (Nat.add_sub_of_le (Nat.le_of_not_lt hj)))
            have hy'd : Distinct (zfNat k) y' := fun i hi j hj heq ↦ by
              obtain ⟨a, rfl⟩ := index_cases hi
              obtain ⟨b, rfl⟩ := index_cases hj
              rw [apply_dropFirst (i := a), apply_dropFirst (i := b)] at heq
              have := zfNat_injective (hzd _ (zfNat_mem_iff.mpr (by omega))
                _ (zfNat_mem_iff.mpr (by omega)) heq)
              exact congrArg zfNat (by omega)
            have hy'D : CaptureVertices.Avoids (zfNat k) y' D₀ := fun i hi ↦ by
              obtain ⟨a, rfl⟩ := index_cases hi
              rw [apply_dropFirst (i := a)]; exact hzD _ (zfNat_mem_iff.mpr (by omega))
            have hdisj : ∀ i ∈ zfNat n, ∀ j ∈ zfNat k, apply x' i ≠ apply y' j :=
              fun i hi j hj heq ↦ by
                obtain ⟨a, rfl⟩ := index_cases hi
                obtain ⟨b, rfl⟩ := index_cases hj
                rw [apply_dropLast hzf (zfNat_mem_iff.mpr a.isLt),
                  apply_dropFirst (i := b)] at heq
                have := zfNat_injective (hzd _ (zfNat_mem_iff.mpr (by omega))
                  _ (zfNat_mem_iff.mpr (by omega)) heq)
                omega
            have hx'_pos : Positive W₀' c.X (zfNat k)
                (ZFSet.sep (fun y ↦ concatTuple n k x' y ∈ S_q) (tuples W₀' c.X (zfNat k))) :=
              (hD₀_iff x' hx'T).mpr ⟨y', hy'T, hy'd, hy'D, hdisj,
                hct_z.symm ▸ (ZFSet.mem_inter.mp hzS).1⟩
            exact (mem_neg.mp (ZFSet.mem_sep.mp (ZFSet.mem_inter.mp hzS).2).2).2
              (ZFSet.mem_sep.mpr ⟨hx'T, hx'_pos⟩)
          have hz_nk_t' : val H_nk' (iterZName S' (n + k)) ∈
              tuples (M.extend (S'.iters (n + k)).poset hGnk').carrier
                (cantorRealsIn (M.extend (S'.iters (n + k)).poset hGnk').carrier)
                (zfNat (n + k)) := by
            have hzt := iterZName_mem_tuples S' (n + k) hHnk'
            have hcast_t : ∀ {V₁ V₂ : Set ZFSet.{u}} [TransitiveModel V₁] [TransitiveModel V₂]
                (_ : V₁ = V₂) {z}, z ∈ tuples V₁ (cantorRealsIn V₁) (zfNat (n + k)) →
                z ∈ tuples V₂ (cantorRealsIn V₂) (zfNat (n + k)) := by
              intro _ _ _ _ he; subst he; exact id
            exact hcast_t hWnk' hzt
          have hev_sbad := (evalCodeOn_pairInterCode_iff hW₀_Wnk'
            hCq_m hCneg_m (by simpa only [Nat.zero_add] using hAq_ev) hCneg_pr hz_nk_t').mpr
            ⟨by simpa only [Nat.zero_add] using hev_q, hev_neg_nk⟩
          have hcast_s : ∀ {V₁ V₂ : Set ZFSet.{u}} [TransitiveModel V₁] [TransitiveModel V₂]
              (_ : V₁ = V₂), C_sbad ∈ V₁ → HasEval V₁ c.X (zfNat (n + k)) C_sbad S_bad →
              ¬ Positive V₁ c.X (zfNat (n + k)) S_bad →
              C_sbad ∈ V₂ ∧ HasEval V₂ c.X (zfNat (n + k)) C_sbad S_bad ∧
              ¬ Positive V₂ c.X (zfNat (n + k)) S_bad := by
            intro _ _ _ _ he; subst he; intro h1 h2 h3; exact ⟨h1, h2, h3⟩
          obtain ⟨hCs_r, hCs_tr_r, hnp_r⟩ := hcast_s hW₀r.symm
            (pairInterCode_mem hCq_m hCneg_m) hCsbad_tr hnp_Sbad
          have hproj_ro : projImage (roPoset P₀') (roProjGraph (S'.emb 0 (n + k))) H_nk' =
              roFilter P₀' G₀' := by
            have hGnk'_0 : IsGeneric (S'.iters (0 + (n + k))).poset G_nk' :=
              hcast_gen (Nat.zero_add (n + k)).symm hGnk'
            have hp := projImage_roFilter_eq_emb_st (S'.emb 0 (n + k)) hGnk'_0
            have aux_rf : ∀ {m₁ m₂ : ℕ} (_ : m₁ = m₂),
                roFilter (S'.iters m₁).poset G_nk' = roFilter (S'.iters m₂).poset G_nk' := by
              rintro _ _ rfl; rfl
            rw [aux_rf (Nat.zero_add (n + k))] at hp
            rw [← hpre_0nk]; exact hp
          have hno := R'.code_nonpos_false 0 (n + k) (roFilter P₀' G₀') hG₀r C_sbad S_bad
            hCs_r (by simpa only [Nat.zero_add] using hCs_tr_r)
            (by simpa only [Nat.zero_add] using hnp_r)
            H_nk' (by simpa only [Nat.zero_add] using hHnk') hproj_ro
          have hdrop0 : dropFirst 0 (n + k) (val H_nk' (iterZName S' (0 + (n + k)))) =
              val H_nk' (iterZName S' (0 + (n + k))) := by
            have hHnk_0 : IsGeneric (roPoset (S'.iters (0 + (n + k))).poset) H_nk' := by
              have aux : ∀ {m₁ m₂ : ℕ} (_ : m₁ = m₂)
                  (_ : IsGeneric (roPoset (S'.iters m₁).poset) H_nk'),
                  IsGeneric (roPoset (S'.iters m₂).poset) H_nk' := by rintro _ _ rfl h; exact h
              exact aux (Nat.zero_add (n + k)).symm hHnk'
            have hzt := iterZName_mem_tuples S' (0 + (n + k)) hHnk_0
            have hdzt := dropFirst_mem_tuples cantorRealsIn_mem hzt
            have h1 := (mem_tuples
              (V := (M.extend (roPoset (S'.iters (0 + (n + k))).poset) hHnk_0).carrier)
              cantorRealsIn_mem (zfNat_mem_omega (n + k))).mp hdzt
            have h2 := (mem_tuples
              (V := (M.extend (roPoset (S'.iters (0 + (n + k))).poset) hHnk_0).carrier)
              cantorRealsIn_mem (zfNat_mem_omega (0 + (n + k)))).mp hzt
            have h2' : ZFSet.IsFunc (zfNat (n + k))
                (cantorRealsIn
                  (M.extend (roPoset (S'.iters (0 + (n + k))).poset) hHnk_0).carrier)
                (val H_nk' (iterZName S' (0 + (n + k)))) := by
              rw [show zfNat (n + k) = zfNat (0 + (n + k)) from
                congrArg zfNat (Nat.zero_add (n + k)).symm]
              exact h2
            exact func_ext h1 h2' fun idx hi ↦ by
              obtain ⟨i, rfl⟩ := index_cases hi; rw [apply_dropFirst]; simp
          have hcast_ev : ∀ {V₁ V₂ : Set ZFSet.{u}} [TransitiveModel V₁] [TransitiveModel V₂]
              (_ : V₁ = V₂) {C z}, evalCodeOn V₁ (n + k) C z → evalCodeOn V₂ (n + k) C z := by
            intro _ _ _ _ he; subst he; exact id
          have hiz_nk : iterZName S' (0 + (n + k)) = iterZName S' (n + k) := by
            have aux : ∀ {m₁ m₂ : ℕ} (_ : m₁ = m₂), iterZName S' m₁ = iterZName S' m₂ := by
              rintro _ _ rfl; rfl
            exact aux (Nat.zero_add (n + k))
          have hW_nk0 : (M.extend (S'.iters (n + k)).poset hGnk').carrier =
              (M.extend (roPoset (S'.iters (0 + (n + k))).poset)
                (by have aux : ∀ {m₁ m₂ : ℕ} (_ : m₁ = m₂)
                        (_ : IsGeneric (roPoset (S'.iters m₁).poset) H_nk'),
                        IsGeneric (roPoset (S'.iters m₂).poset) H_nk' := by
                      rintro _ _ rfl h; exact h
                    exact aux (Nat.zero_add (n + k)).symm hHnk')).carrier := by
            rw [← hWnk']
            have aux : ∀ {m₁ m₂ : ℕ} (_ : m₁ = m₂)
                (a : IsGeneric (roPoset (S'.iters m₁).poset) H_nk')
                (b : IsGeneric (roPoset (S'.iters m₂).poset) H_nk'),
                (M.extend (roPoset (S'.iters m₁).poset) a).carrier =
                (M.extend (roPoset (S'.iters m₂).poset) b).carrier := by rintro _ _ rfl _ _; rfl
            exact aux (Nat.zero_add (n + k)).symm hHnk' _
          rw [hdrop0, hiz_nk] at hno
          exact hno (hcast_ev hW_nk0 hev_sbad)
      exact hbad_contra

set_option linter.longDeclaration false in
/-- Combined Statements 2 & 3 preservation across a Case 2 Borel-cone step (with `V₀' = ∅`). -/
theorem hasIndExt_borel_step
    {S' : RemapStageData s c P_tag (insert δ δ)} {params' : ZFSet.{u}}
    (R' : TowerRO S')
    (hpow_P0' : TransitiveModel.powersetIn s.middle.carrier (S'.iters 0).poset.P ∈
      heredCardLtIn s.middle.carrier θ)
    (hpe' : ∀ G₀', ∀ hG₀' : IsGeneric (S'.iters 0).poset G₀',
      HasPosExt (s.middle.extend (S'.iters 0).poset hG₀').carrier c.X)
    (hsec' : ∀ G₀', ∀ hG₀' : IsGeneric (S'.iters 0).poset G₀',
      CaptureTraces.Sections (s.middle.extend (S'.iters 0).poset hG₀').carrier c.X)
    (hmp_prev : ∀ (gm : GoodCutModel s θ), ModelParams S' params' gm →
      (∀ n k, (S'.emb n k).fn ∈ gm.middleSubmodel) ∧
      (∀ n k, ∀ p ∈ (S'.iters n).poset.P, p ∈ gm.middleSubmodel →
        apply (S'.emb n k).fn p ∈ gm.middleSubmodel)) :
    HasIndExt S' params' θ := by
  intro gm mp' G₀' hG₀'
  obtain ⟨hEmbN', hpair_emb_N'⟩ := hmp_prev gm mp'
  exact ⟨∅, empty_mem _, fun _ h ↦ (ZFSet.notMem_empty _ h).elim,
    ⟨∅, empty_mem _,
      ⟨fun _ h ↦ (ZFSet.notMem_empty _ h).elim, fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩,
      fun _ _ _ h ↦ (ZFSet.notMem_empty _ h).elim⟩,
    indGenAt_borel_step mp' R' hpow_P0' (fun j ↦ hEmbN' 0 j) (fun j ↦ hpair_emb_N' 0 j) hG₀' ∅,
    elemExtAt_of_towerRO_hasPosExt mp' R' hpow_P0' hEmbN' hpair_emb_N' hG₀'
      (hpe' G₀' hG₀') (hsec' G₀' hG₀') (empty_mem _) (fun _ h ↦ (ZFSet.notMem_empty _ h).elim)
      ⟨∅, empty_mem _,
        ⟨fun _ h ↦ (ZFSet.notMem_empty _ h).elim, fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩,
        fun _ _ _ h ↦ (ZFSet.notMem_empty _ h).elim⟩⟩

/-! ### 5. `IndExtState.step_borel` -/

set_option linter.longDeclaration false in
/-- Complete Case 2 Borel-cone (`C_l ↾ B`) successor step on `IndExtState`, preserving
`TowerRO`, `HasPosExt`, `Sections`, `LocalizesIn`, and `HasIndExt`.
- `hread` is internalized via `hasPosExt_borel_step'` and `sections_borel_step'`.
- `hccc` of the cone forcing is discharged via `BorelConeName.poset_ccc`.
- `hloc_cone` matches `IndExtState.step_fan`'s `hlists` hypothesis. -/
@[nolint defsWithUnderscore]
def IndExtState.step_borel {s : WideSource.{u}} {c : Construction s.ground.carrier}
    {P_tag : TagPartition s.middle} {δ θ : ZFSet.{u}}
    (st : IndExtState s c P_tag δ θ)
    (S' : RemapStageData s c P_tag (insert δ δ))
    (params' : ZFSet.{u}) (hparams' : params' ∈ s.middle.carrier)
    (hpow_P0' : TransitiveModel.powersetIn s.middle.carrier (S'.iters 0).poset.P ∈
      heredCardLtIn s.middle.carrier θ)
    {l : ℕ} (hl : 0 < l)
    {B₀ C_B : ZFSet.{u}} (hCB : IsConeCodeName st.stage l B₀ C_B)
    (hq₀ : coneCond st.stage l C_B ∈ (roPoset (st.stage.iters l).poset).P)
    {B T : ℕ → ZFSet.{u}} (hδ : δ ∈ s.base.κ)
    (hres : ∀ n, restrict (S'.books n) δ = restrict (st.stage.books n) δ)
    (tbl : ∀ n, BorelTable (normPoset (st.stage.iters n).poset) c.X (zfNat l) (B n) (T n))
    (hB_eval : ∀ n, ∀ Gₙ, ∀ hGₙ : IsGeneric (st.stage.iters n).poset Gₙ,
      let G₀ := (st.stage.emb 0 n).preimage Gₙ
      ∀ u ∈ tuples (s.middle.extend (st.stage.iters n).poset hGₙ).carrier c.X (zfNat l),
        u ∈ val (normFilter (st.stage.iters n).poset Gₙ) (B n) ↔
          evalCodeOn (s.middle.extend (st.stage.iters n).poset hGₙ).carrier l
            (val (normFilter (st.stage.iters 0).poset G₀) C_B) u)
    (htest_iff : ∀ n, ∀ a ∈ (extraZeroLift s c n).P, ∀ u ∈ s.base.pool δ,
      ∀ e ∈ entries s.middle.carrier true, ∀ e' ∈ entries s.middle.carrier true,
      PairTest (S'.books n) δ a u e e' ↔
        ZFSet.pair (normElem (st.stage.iters n).poset.one (ZFSet.pair a u)) (ZFSet.pair e e') ∈
          row s.middle.carrier (normPoset (st.stage.iters n).poset).P
            (normPoset (st.stage.iters n).poset).le (T n) true)
    (hemb_fst : ∀ n k, ∀ a ∈ (extraZeroLift s c n).P, ∀ u ∈ s.base.pool (insert δ δ),
      ZFSet.pair a u ∈ (S'.iters n).poset.P →
      ∃ a' u',
        apply (S'.emb n k).fn (ZFSet.pair a u) = ZFSet.pair a' u' ∧
        ZFSet.pair a' (restrict u' δ) = apply (st.stage.emb n k).fn (ZFSet.pair a (restrict u δ)) ∧
        (δ ∈ dom u' ↔ δ ∈ dom u))
    (hval_emb : ∀ n k, ∀ a ∈ (extraZeroLift s c n).P, ∀ u ∈ s.base.pool (insert δ δ),
      ZFSet.pair a u ∈ (S'.iters n).poset.P → δ ∈ dom u →
      ∀ a' u', apply (S'.emb n k).fn (ZFSet.pair a u) = ZFSet.pair a' u' →
      ∀ G, ∀ _hG : IsGeneric (st.stage.iters (n + k)).poset G,
        val (normFilter (st.stage.iters (n + k)).poset G) (apply (T (n + k)) (apply u' δ)) =
        val (normFilter (st.stage.iters n).poset ((st.stage.emb n k).preimage G))
          (apply (T n) (apply u δ)))
    (hloc_cone : ∀ G', ∀ _hG' : IsGeneric (S'.iters 0).poset G',
      let G := { p | p ∈ (st.stage.iters 0).poset.P ∧ p ∈ G' }
      ∀ (hG : IsGeneric (st.stage.iters 0).poset G),
      let hGn := normFilter_generic hG
      let Q := (tbl 0).cone.poset hGn
      let K := { A | A ∈ Q.P ∧ ∃ a u, ZFSet.pair a u ∈ G' ∧ δ ∈ dom u ∧
        val (normFilter (st.stage.iters 0).poset G) (apply (T 0) (apply u δ)) ⊆ A }
      ∀ (hK : IsGeneric Q K),
      LocalizesIn (widths s.middle.carrier) (Bound s.middle.carrier)
        (s.middle.extend (normPoset (st.stage.iters 0).poset) hGn).carrier
        ((s.middle.extend (normPoset (st.stage.iters 0).poset) hGn).extend Q hK).carrier)
    (hmp_prev : ∀ (gm : GoodCutModel s θ), ModelParams S' params' gm →
      (∀ n k, (S'.emb n k).fn ∈ gm.middleSubmodel) ∧
      (∀ n k, ∀ p ∈ (S'.iters n).poset.P, p ∈ gm.middleSubmodel →
        apply (S'.emb n k).fn p ∈ gm.middleSubmodel)) :
    IndExtState s c P_tag (insert δ δ) θ :=
  let R' := towerRO_case2_borel_step S' st.towerRO hl hCB hq₀ hδ hres tbl hB_eval
    st.hasPosExt htest_iff hemb_fst hval_emb
  let hpe' : ∀ G₀', ∀ hG₀' : IsGeneric (S'.iters 0).poset G₀',
      HasPosExt (s.middle.extend (S'.iters 0).poset hG₀').carrier c.X :=
    fun _ hG' ↦ hasPosExt_borel_step' rfl hδ hres tbl htest_iff rfl st.hasPosExt
      (fun _ hG ↦ (tbl 0).cone.poset_ccc (normFilter_generic hG)) hG'
  let hsec' : ∀ G₀', ∀ hG₀' : IsGeneric (S'.iters 0).poset G₀',
      CaptureTraces.Sections (s.middle.extend (S'.iters 0).poset hG₀').carrier c.X :=
    fun _ hG' ↦ sections_borel_step' rfl hδ hres tbl htest_iff rfl st.sections
      (fun _ hG ↦ (tbl 0).cone.poset_ccc (normFilter_generic hG)) hG'
  { stage := S'
    params := params'
    params_mem := hparams'
    towerRO := R'
    hasPosExt := hpe'
    sections := hsec'
    localizes := fun _ hG' ↦ localizes_borel_step hδ hres tbl htest_iff st.localizes hloc_cone hG'
    ind_ext := hasIndExt_borel_step R' hpow_P0' hpe' hsec' hmp_prev }

end TopologyByExample.Forcing.CaptureWideModels
