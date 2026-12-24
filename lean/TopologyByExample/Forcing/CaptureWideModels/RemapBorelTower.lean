/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.WideStageRemap
public import TopologyByExample.Forcing.CaptureTheta.CodeReading

/-!
# Coherent `TagPartition`-indexed `BorelTable` towers for Case 2 (`C_l ↾ B`)

Provides the exact `hval`-free Case 2 Borel-table tower across extra-vertex
arities `n = 0, 1, 2, …`:

1. `ccc_covers_countable_subset`: in any ccc forcing extension `M[G]` of `M`,
   every countable subset `D ⊆ X` (`X ∈ M`) is covered by a countable subset
   `D' ⊆ X` in `M` (proved via `normPoset P` so `one = ∅`).
2. `positive_upward_of_ccc`, `borel_upward_of_sub`, and
   `positives_upward_of_ccc`: for any complete embedding `i : Q → P` with
   `HasCCC M P`, `positives M[i⁻¹ G] X l ⊆ positives M[G] X l`.
3. `remapBorelTable_base` and `remapBorelTable_step`: splice a previous
   table `T_old` on `sliceUpTo n` (mapped forward by `emb_norm.mapName`) with
   a fresh maximal-guide `BorelTable` on slice `n + 1` and the top cone `B_c`
   on all slices `> n + 1`, preserving `BorelTable`, `IsBorelUltra` guides,
   simultaneous mixing, and strict evaluation agreement on `sliceUpTo n`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CaptureVertices CaptureTraces CaptureStart CapturePatterns
open CaptureIteration CaptureIteration.Plan CaptureBorelStep CaptureTheta TreePoset

/-! ### 1. Upward absoluteness of `Positive`, `borel`, and `positives` -/

/-- Helper: forcing requirement `ZFSet.pair n x ∈ f`. -/
private def pairInReq : Requirement.{u} where
  test := fun _ _ x n f _ ↦ ZFSet.pair n x ∈ f
  uniform := by uform

/-- Helper: forcing requirement `ZFSet.IsFunc ω X f`. -/
private def isFuncToReq : Requirement.{u} where
  test := fun _ _ f X _ _ ↦ ZFSet.IsFunc ZFSet.omega.{u} X f
  uniform := by uform

set_option linter.longDeclaration false in
/-- Internal version of `ccc_covers_countable_subset` assuming `P.one = ∅`. -/
private theorem ccc_covers_countable_subset_one {M : CTM.{u}} (P : ForcingPoset M.carrier)
    (ho : P.one = ∅) (hccc : HasCCC M.carrier P) {G : Set ZFSet.{u}} (hG : IsGeneric P G)
    {X D : ZFSet.{u}} (hXM : X ∈ M.carrier)
    (hDm : D ∈ (M.extend P hG).carrier) (hDX : D ⊆ X)
    (hDc : IsCountableIn (M.extend P hG).carrier D) :
    ∃ D' ∈ M.carrier, D' ⊆ X ∧ IsCountableIn M.carrier D' ∧ D ⊆ D' := by
  by_cases hne : ∃ d, d ∈ D
  · obtain ⟨d₀, hd₀⟩ := hne
    obtain ⟨f, hfm, hfr⟩ := exists_funsIn_ran_eq_of_isCountableIn hDm hDm (fun _ h ↦ h) hDc hd₀
    obtain ⟨hfW, hff⟩ := (mem_funsIn omega_mem hDm).mp hfm
    obtain ⟨fName, hfNm, hfNn, rfl⟩ := hfW
    have hfN : Name P fName := ⟨hfNm, hfNn⟩
    have hPm := P.P_mem
    have hlem := P.le_mem
    have hωm : ZFSet.omega.{u} ∈ M.carrier := omega_mem
    have h0m : (∅ : ZFSet.{u}) ∈ M.carrier := empty_mem _
    have h0N : Name P ∅ :=
      ⟨h0m, isName_iff.mpr fun z hz ↦ (ZFSet.notMem_empty z hz).elim⟩
    have hXN : Name P (check ∅ X) := check_name ho hXM
    have h0G : (∅ : ZFSet.{u}) ∈ G := ho ▸ hG.one_mem
    have hX_func : ZFSet.IsFunc ZFSet.omega.{u} X (val G fName) := by
      refine ⟨fun z hz ↦ ?_, hff.2⟩
      obtain ⟨k, hk, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hff.1 hz)
      exact ZFSet.pair_mem_prod.mpr ⟨hk, hDX (hfr ▸ mem_ran.mpr ⟨k, hz⟩)⟩
    have hfunc_test : isFuncToReq.test (M.extend P hG).carrier
        (val G fName) (val G (check ∅ X)) (val G ∅) (val G ∅) := by
      change ZFSet.IsFunc ZFSet.omega.{u} (val G (check ∅ X)) (val G fName)
      rwa [val_check h0G]
    obtain ⟨q₀, hq₀G, hq₀f⟩ := (isFuncToReq.truth hfN hXN h0N h0N hG).mp hfunc_test
    have hq₀P : q₀ ∈ P.P := hG.subset hq₀G
    have hq₀m : q₀ ∈ M.carrier := TransitiveModel.trans hPm hq₀P
    have hck : Definable2 M.carrier fun c x ↦ c = check ∅ x :=
      ((definable2_check (M := M.carrier) h0m).reindex
        (fun | 0 => 1 | _ => 0)).of_iff fun _ _ ↦ Iff.rfl
    have hcm : ∀ x ∈ M.carrier, check ∅ x ∈ M.carrier := fun _ hx ↦ check_mem h0m hx
    have hforc : Definable3 M.carrier fun p cx ck ↦
        pairInReq.Forced M.carrier P.P P.le p cx ck fName ∅ :=
      pairInReq.forced_term (.const hPm) (.const hlem) (.var 0) (.var 1) (.var 2)
        (.const hfNm) (.const h0m)
    let Decides (k p : ZFSet.{u}) : Prop :=
      P.Le p q₀ ∧ ∃ x ∈ X, pairInReq.Forced M.carrier P.P P.le p (check ∅ x) (check ∅ k) fName ∅
    have hDec_def : Definable2 M.carrier Decides := by
      have h : Definable2 M.carrier fun k p ↦
          P.Le p q₀ ∧ ∃ x ∈ X, ∃ cx ∈ M.carrier, cx = check ∅ x ∧
            ∃ ck ∈ M.carrier, ck = check ∅ k ∧
              pairInReq.Forced M.carrier P.P P.le p cx ck fName ∅ := by
        zfdef [CapturePatterns.le_def P, hck, hcm, hforc]
      exact h.of_iff fun ρ hρ ↦ and_congr_right fun _ ↦
        exists_congr fun x ↦ and_congr_right fun hx ↦
          ⟨fun ⟨_, _, hcx, _, _, hck', hf⟩ ↦ by rwa [← hcx, ← hck'],
           fun hf ↦ ⟨_, hcm x (TransitiveModel.trans hXM hx), rfl,
             _, hcm (ρ 0) (hρ 0), rfl, hf⟩⟩
    have hDec_uniq : ∀ {k p x₁ x₂ : ZFSet.{u}}, k ∈ ZFSet.omega.{u} →
        p ∈ P.P → P.Le p q₀ → x₁ ∈ X → x₂ ∈ X →
        pairInReq.Forced M.carrier P.P P.le p (check ∅ x₁) (check ∅ k) fName ∅ →
        pairInReq.Forced M.carrier P.P P.le p (check ∅ x₂) (check ∅ k) fName ∅ →
        x₁ = x₂ := by
      intro k p x₁ x₂ hk hp hle hx₁ hx₂ hf₁ hf₂
      obtain ⟨H, hH, hpH⟩ := exists_generic M P hp
      have h0H : (∅ : ZFSet.{u}) ∈ H := ho ▸ hH.one_mem
      have hq₀H : q₀ ∈ H := hH.upward hpH hq₀P hle
      have hfuncH : ZFSet.IsFunc ZFSet.omega.{u} X (val H fName) := by
        have ht := (isFuncToReq.forced_iff hfN hXN h0N h0N hq₀P).mp hq₀f H hH hq₀H
        change ZFSet.IsFunc ZFSet.omega.{u} (val H (check ∅ X)) (val H fName) at ht
        rwa [val_check h0H] at ht
      have h1 := (pairInReq.forced_iff (check_name ho (TransitiveModel.trans hXM hx₁))
        (check_name ho (TransitiveModel.trans hωm hk)) hfN h0N hp).mp hf₁ H hH hpH
      have h2 := (pairInReq.forced_iff (check_name ho (TransitiveModel.trans hXM hx₂))
        (check_name ho (TransitiveModel.trans hωm hk)) hfN h0N hp).mp hf₂ H hH hpH
      change ZFSet.pair (val H (check ∅ k)) (val H (check ∅ x₁)) ∈ val H fName at h1
      change ZFSet.pair (val H (check ∅ k)) (val H (check ∅ x₂)) ∈ val H fName at h2
      rw [val_check h0H, val_check h0H] at h1
      rw [val_check h0H, val_check h0H] at h2
      exact (isFunction_of_isFunc hfuncH).2 k x₁ x₂ h1 h2
    have hAC_def : Definable2 M.carrier fun k A ↦
        A ∈ antichainsIn M.carrier P ∧
        (∀ p ∈ A, Decides k p) ∧
        (∀ p ∈ P.P, Decides k p → ∃ q ∈ A, ∃ w ∈ P.P, P.Le w p ∧ P.Le w q) := by
      have _ : antichainsIn M.carrier P ∈ M.carrier := antichainsIn_mem P
      zfdef [hDec_def, CapturePatterns.le_def P]
    obtain ⟨𝒜, h𝒜m, h𝒜f, h𝒜spec⟩ :=
      exists_selector_of_definable hωm (antichainsIn_mem P) hAC_def fun k hk ↦ by
        let S := ZFSet.sep (Decides k) P.P
        have hSm : S ∈ M.carrier :=
          sep_mem_of_definable (by
            have _ := TransitiveModel.trans hωm hk; zfdef [hDec_def]) hPm
        obtain ⟨A, hAa, hAS, hAmax⟩ := exists_max_antichain_in_subset P hSm ZFSet.sep_subset
        exact ⟨A, hAa, hAa, fun p hp ↦ (ZFSet.mem_sep.mp (hAS hp)).2,
          fun p hp hd ↦ hAmax p (ZFSet.mem_sep.mpr ⟨hp, hd⟩)⟩
    let slice (k : ZFSet.{u}) : ZFSet.{u} :=
      ZFSet.sep (fun x ↦ ∃ p ∈ apply 𝒜 k,
        pairInReq.Forced M.carrier P.P P.le p (check ∅ x) (check ∅ k) fName ∅) X
    have hslice_mem : ∀ k ∈ ZFSet.omega.{u}, slice k ∈ M.carrier := fun k hk ↦ by
      have _ : apply 𝒜 k ∈ M.carrier :=
        TransitiveModel.trans (antichainsIn_mem P) (apply_mem_codomain h𝒜f hk)
      have _ := TransitiveModel.trans hωm hk
      have h : Definable1 M.carrier fun x ↦
          ∃ p ∈ apply 𝒜 k, ∃ cx ∈ M.carrier, cx = check ∅ x ∧
            ∃ ck ∈ M.carrier, ck = check ∅ k ∧
              pairInReq.Forced M.carrier P.P P.le p cx ck fName ∅ := by
        zfdef [hck, hcm, hforc]
      exact sep_mem_of_definable (h.of_iff fun ρ hρ ↦ exists_congr fun p ↦
        and_congr_right fun _ ↦
          ⟨fun ⟨_, _, hcx, _, _, hck', hf⟩ ↦ by rwa [← hcx, ← hck'],
           fun hf ↦ ⟨_, hcm (ρ 0) (hρ 0), rfl, _, hcm k (TransitiveModel.trans hωm hk), rfl, hf⟩⟩)
        hXM
    have hslice_cnt : ∀ k ∈ ZFSet.omega.{u}, IsCountableIn M.carrier (slice k) := fun k hk ↦ by
      obtain ⟨hAm, hAanti⟩ := (mem_antichainsIn P).mp (apply_mem_codomain h𝒜f hk)
      have hAcnt : IsCountableIn M.carrier (apply 𝒜 k) := hccc _ hAm hAanti
      have _ := TransitiveModel.trans hωm hk
      have hsel_d : Definable2 M.carrier fun p x ↦
          pairInReq.Forced M.carrier P.P P.le p (check ∅ x) (check ∅ k) fName ∅ := by
        have h : Definable2 M.carrier fun p x ↦
            ∃ cx ∈ M.carrier, cx = check ∅ x ∧
              ∃ ck ∈ M.carrier, ck = check ∅ k ∧
                pairInReq.Forced M.carrier P.P P.le p cx ck fName ∅ := by
          zfdef [hck, hcm, hforc]
        exact h.of_iff fun ρ hρ ↦
          ⟨fun ⟨_, _, hcx, _, _, hck', hf⟩ ↦ by dsimp only; rwa [← hcx, ← hck'],
           fun hf ↦ ⟨_, hcm (ρ 1) (hρ 1), rfl, _, hcm k (TransitiveModel.trans hωm hk), rfl, hf⟩⟩
      obtain ⟨e, hem, hef, her⟩ := exists_selector_of_definable hAm hXM hsel_d fun p hp ↦ by
        obtain ⟨-, x, hx, hf⟩ := (h𝒜spec k hk).2.1 p hp
        exact ⟨x, hx, hf⟩
      have hsurj : HasSurjectionIn M.carrier (apply 𝒜 k) (slice k) := by
        refine ⟨e, hem, ⟨fun z hz ↦ ?_, hef.2⟩, fun x hx ↦ ?_⟩
        · obtain ⟨p, hp, y, _, rfl⟩ := ZFSet.mem_prod.mp (hef.1 hz)
          have hyeq : y = apply e p := (apply_eq_of_mem (isFunction_of_isFunc hef) hz).symm
          exact ZFSet.pair_mem_prod.mpr ⟨hp, ZFSet.mem_sep.mpr
            ⟨apply_mem_codomain hef hp |> (hyeq ▸ ·), p, hp, hyeq ▸ her p hp⟩⟩
        · obtain ⟨hxX, p, hp, hf⟩ := ZFSet.mem_sep.mp hx
          have hx_eq : apply e p = x := hDec_uniq hk (hAanti.1 hp) ((h𝒜spec k hk).2.1 p hp).1
            (apply_mem_codomain hef hp) hxX (her p hp) hf
          exact ⟨p, hp, hx_eq ▸ CaptureVertices.graph hef hp⟩
      exact isCountableIn_of_hasSurjectionIn (hslice_mem k hk) hAm hsurj hAcnt
    let g := ZFSet.pairSep (fun k S ↦ k ∈ ZFSet.omega.{u} ∧ S = slice k)
      ZFSet.omega.{u} (powersetIn M.carrier X)
    have hgm : g ∈ M.carrier := by
      have _ := h𝒜m; have _ : antichainsIn M.carrier P ∈ M.carrier := antichainsIn_mem P
      have hd : Definable2 M.carrier fun k S ↦
          k ∈ ZFSet.omega.{u} ∧
          ∀ x ∈ M.carrier, x ∈ S ↔ x ∈ X ∧
            ∃ A ∈ antichainsIn M.carrier P, ZFSet.pair k A ∈ 𝒜 ∧
            ∃ p ∈ A, ∃ cx ∈ M.carrier, cx = check ∅ x ∧
              ∃ ck ∈ M.carrier, ck = check ∅ k ∧
                pairInReq.Forced M.carrier P.P P.le p cx ck fName ∅ := by
        zfdef [hck, hcm, hforc]
      exact pairSep_mem (hd.of_iff fun ρ hρ ↦ and_congr_right fun hkω ↦ by
        have hAm : apply 𝒜 (ρ 0) ∈ M.carrier :=
          TransitiveModel.trans (antichainsIn_mem P) (apply_mem_codomain h𝒜f hkω)
        constructor
        · intro h
          refine ZFSet.ext fun x ↦ ?_
          by_cases hxm : x ∈ M.carrier
          · rw [h x hxm]; simp only [slice, ZFSet.mem_sep]
            exact and_congr_right fun _ ↦
              ⟨fun ⟨A, _, hkA, p, hp, _, _, hcx, _, _, hck', hf⟩ ↦
                ⟨p, (apply_eq_of_mem (isFunction_of_isFunc h𝒜f) hkA) ▸ hp, by rwa [← hcx, ← hck']⟩,
               fun ⟨p, hp, hf⟩ ↦
                ⟨apply 𝒜 (ρ 0), apply_mem_codomain h𝒜f hkω, CaptureVertices.graph h𝒜f hkω,
                  p, hp, _, hcm x hxm, rfl, _, hcm (ρ 0) (hρ 0), rfl, hf⟩⟩
          · exact ⟨fun hx ↦ (hxm (TransitiveModel.trans (hρ 1) hx)).elim,
              fun hx ↦ (hxm (TransitiveModel.trans (hslice_mem (ρ 0) hkω) hx)).elim⟩
        · intro he x hxm
          rw [he]; simp only [slice, ZFSet.mem_sep]
          exact and_congr_right fun _ ↦
            ⟨fun ⟨p, hp, hf⟩ ↦
              ⟨apply 𝒜 (ρ 0), apply_mem_codomain h𝒜f hkω, CaptureVertices.graph h𝒜f hkω,
                p, hp, _, hcm x hxm, rfl, _, hcm (ρ 0) (hρ 0), rfl, hf⟩,
             fun ⟨A, _, hkA, p, hp, _, _, hcx, _, _, hck', hf⟩ ↦
              ⟨p, (apply_eq_of_mem (isFunction_of_isFunc h𝒜f) hkA) ▸ hp, by rwa [← hcx, ← hck']⟩⟩)
        hωm (powersetIn_mem hXM)
    let D' := ZFSet.sUnion (ran g)
    have hD'm : D' ∈ M.carrier := sUnion_mem (ran_mem hgm)
    have hD'sub : D' ⊆ X := fun x hx ↦ by
      obtain ⟨S, hS, hxS⟩ := ZFSet.mem_sUnion.mp hx
      obtain ⟨k, hk⟩ := mem_ran.mp hS
      exact ((mem_powersetIn hXM).mp (ZFSet.pair_mem_prod.mp (Filling.pairSep_subset hk)).2).2 hxS
    have hD'cnt : IsCountableIn M.carrier D' := by
      have hgf : ZFSet.IsFunc ZFSet.omega.{u} (powersetIn M.carrier X) g :=
        ⟨Filling.pairSep_subset, fun k hk ↦ ⟨slice k,
          Filling.pair_mem_pairSep.mpr ⟨hk, (mem_powersetIn hXM).mpr
            ⟨hslice_mem k hk, ZFSet.sep_subset⟩, hk, rfl⟩,
          fun _ h ↦ (Filling.pair_mem_pairSep.mp h).2.2.2⟩⟩
      exact hasInjectionIn_sUnion_of_indexed_countable hωm hasInjectionIn_omega_prod_omega hgm
        (isFunction_of_isFunc hgf) (dom_eq_of_isFunc hgf) fun k hk ↦ by
          have heq : apply g k = slice k := apply_eq_of_mem (isFunction_of_isFunc hgf)
            (Filling.pair_mem_pairSep.mpr ⟨hk, (mem_powersetIn hXM).mpr
              ⟨hslice_mem k hk, ZFSet.sep_subset⟩, hk, rfl⟩)
          rw [heq]; exact hslice_cnt k hk
    refine ⟨D', hD'm, hD'sub, hD'cnt, fun x hxD ↦ ?_⟩
    have hx_ran : x ∈ ran (val G fName) := hfr.symm ▸ hxD
    obtain ⟨k, hkf⟩ := mem_ran.mp hx_ran
    have hkω : k ∈ ZFSet.omega.{u} := (ZFSet.pair_mem_prod.mp (hff.1 hkf)).1
    let E_k := ZFSet.sep (fun p ↦ ∃ q ∈ apply 𝒜 k, P.Le p q) P.P
    have hEk_m : E_k ∈ M.carrier := by
      have _ := (mem_antichainsIn P).mp (apply_mem_codomain h𝒜f hkω) |>.1
      exact sep_mem_of_definable (by zfdef [CapturePatterns.le_def P]) hPm
    have hEk_d : P.IsDenseBelow q₀ E_k := fun p₀ hp₀ hle₀ ↦ by
      obtain ⟨G', hG', hp₀G'⟩ := exists_generic M P hp₀
      have h0G' : (∅ : ZFSet.{u}) ∈ G' := ho ▸ hG'.one_mem
      have hq₀G' : q₀ ∈ G' := hG'.upward hp₀G' hq₀P hle₀
      have hfuncG' : ZFSet.IsFunc ZFSet.omega.{u} X (val G' fName) := by
        have ht := (isFuncToReq.forced_iff hfN hXN h0N h0N hq₀P).mp hq₀f G' hG' hq₀G'
        change ZFSet.IsFunc ZFSet.omega.{u} (val G' (check ∅ X)) (val G' fName) at ht
        rwa [val_check h0G'] at ht
      let x' := apply (val G' fName) k
      have hx'X : x' ∈ X := apply_mem_codomain hfuncG' hkω
      have hpair_in : pairInReq.test (M.extend P hG').carrier
          (val G' (check ∅ x')) (val G' (check ∅ k)) (val G' fName) (val G' ∅) := by
        change ZFSet.pair (val G' (check ∅ k)) (val G' (check ∅ x')) ∈ val G' fName
        rw [val_check h0G', val_check h0G']
        exact CaptureVertices.graph hfuncG' hkω
      obtain ⟨p₁, hp₁G', hf₁⟩ := (pairInReq.truth
        (check_name ho (TransitiveModel.trans hXM hx'X))
        (check_name ho (TransitiveModel.trans hωm hkω)) hfN h0N hG').mp hpair_in
      obtain ⟨p₂, hp₂G', h20, h21⟩ := hG'.directed hp₀G' hp₁G'
      have hd : Decides k p₂ := ⟨h20.trans hle₀, x', hx'X,
        (pairInReq.forced_iff (check_name ho (TransitiveModel.trans hXM hx'X))
          (check_name ho (TransitiveModel.trans hωm hkω)) hfN h0N (hG'.subset hp₂G')).mpr
          fun H hH hpH ↦ (pairInReq.forced_iff (check_name ho (TransitiveModel.trans hXM hx'X))
            (check_name ho (TransitiveModel.trans hωm hkω)) hfN h0N (hG'.subset hp₁G')).mp hf₁
            H hH (hH.upward hpH (hG'.subset hp₁G') h21)⟩
      obtain ⟨q, hqA, w, hw, hwp₂, hwq⟩ := (h𝒜spec k hkω).2.2 p₂ (hG'.subset hp₂G') hd
      exact ⟨w, ZFSet.mem_sep.mpr ⟨hw, q, hqA, hwq⟩, hwp₂.trans h20⟩
    obtain ⟨p, hpG, hpE, _⟩ := hG.meets_denseBelow hq₀G hEk_m hEk_d
    obtain ⟨q, hqA, hpq⟩ := (ZFSet.mem_sep.mp hpE).2
    have hqG : q ∈ G :=
      hG.upward hpG (((mem_antichainsIn P).mp (apply_mem_codomain h𝒜f hkω)).2.1 hqA) hpq
    obtain ⟨-, y, hyX, hfy⟩ := (h𝒜spec k hkω).2.1 q hqA
    have hy_pair := (pairInReq.forced_iff (check_name ho (TransitiveModel.trans hXM hyX))
      (check_name ho (TransitiveModel.trans hωm hkω)) hfN h0N
      (((mem_antichainsIn P).mp (apply_mem_codomain h𝒜f hkω)).2.1 hqA)).mp hfy G hG hqG
    change ZFSet.pair (val G (check ∅ k)) (val G (check ∅ y)) ∈ val G fName at hy_pair
    rw [val_check h0G, val_check h0G] at hy_pair
    have hxy : y = x := (isFunction_of_isFunc hX_func).2 k y x hy_pair hkf
    subst hxy
    have hgf : ZFSet.IsFunc ZFSet.omega.{u} (powersetIn M.carrier X) g :=
      ⟨Filling.pairSep_subset, fun k' hk' ↦ ⟨slice k',
        Filling.pair_mem_pairSep.mpr ⟨hk', (mem_powersetIn hXM).mpr
          ⟨hslice_mem k' hk', ZFSet.sep_subset⟩, hk', rfl⟩,
        fun _ h ↦ (Filling.pair_mem_pairSep.mp h).2.2.2⟩⟩
    exact ZFSet.mem_sUnion.mpr ⟨slice k, mem_ran.mpr ⟨k, Filling.pair_mem_pairSep.mpr
      ⟨hkω, (mem_powersetIn hXM).mpr ⟨hslice_mem k hkω, ZFSet.sep_subset⟩, hkω, rfl⟩⟩,
      ZFSet.mem_sep.mpr ⟨hyX, q, hqA, hfy⟩⟩
  · push Not at hne
    have hD0 : D = ∅ := ZFSet.ext fun z ↦
      ⟨fun h ↦ (hne z h).elim, fun h ↦ (ZFSet.notMem_empty z h).elim⟩
    exact ⟨∅, empty_mem _, ZFSet.empty_subset _, isCountableIn_empty, hD0 ▸ fun _ h ↦ h⟩

/-- In any ccc forcing extension `M[G]` of `M`, every countable subset
`D ⊆ X` (`X ∈ M`) is covered by a countable subset `D' ⊆ X` in `M`. -/
theorem ccc_covers_countable_subset {M : CTM.{u}} (P : ForcingPoset M.carrier)
    (hccc : HasCCC M.carrier P) {G : Set ZFSet.{u}} (hG : IsGeneric P G)
    {X D : ZFSet.{u}} (hXM : X ∈ M.carrier)
    (hDm : D ∈ (M.extend P hG).carrier) (hDX : D ⊆ X)
    (hDc : IsCountableIn (M.extend P hG).carrier D) :
    ∃ D' ∈ M.carrier, D' ⊆ X ∧ IsCountableIn M.carrier D' ∧ D ⊆ D' := by
  have heq := genericExtension_normFilter_eq hG
  have hDm' : D ∈ (M.extend (normPoset P) (normFilter_generic hG)).carrier := heq.symm ▸ hDm
  have hDc' : IsCountableIn (M.extend (normPoset P) (normFilter_generic hG)).carrier D := by
    obtain ⟨g, hgm, hgi⟩ := hDc; exact ⟨g, heq.symm ▸ hgm, hgi⟩
  exact ccc_covers_countable_subset_one (normPoset P) (normPoset_one P)
    (normPoset_ccc hccc) (normFilter_generic hG) hXM hDm' hDX hDc'

/-- Upward absoluteness of `Positive` along any complete embedding `i : Q → P`
when `HasCCC M P` and `X ∈ M`. -/
theorem positive_upward_of_ccc {M : CTM.{u}} {Q P : ForcingPoset M.carrier}
    (i : CompleteEmbedding Q P) (hccc : HasCCC M.carrier P)
    {G : Set ZFSet.{u}} (hG : IsGeneric P G)
    {X l A : ZFSet.{u}} (hXM : X ∈ M.carrier) (hl : l ∈ ZFSet.omega.{u})
    (hp : Positive (M.extend Q (i.preimage_isGeneric hG)).carrier X l A) :
    Positive (M.extend P hG).carrier X l A := by
  intro D hDm hDX hDc
  obtain ⟨D', hD'm, hD'X, hD'c, hDD'⟩ :=
    ccc_covers_countable_subset P hccc hG hXM hDm hDX hDc
  have hsubM₀ : M.carrier ⊆ (M.extend Q (i.preimage_isGeneric hG)).carrier :=
    subset_genericExtension Q (i.preimage_isGeneric hG).one_mem
  have hsub₀₁ : (M.extend Q (i.preimage_isGeneric hG)).carrier ⊆ (M.extend P hG).carrier :=
    i.genericExtension_subset G
  have hD'c₀ : IsCountableIn (M.extend Q (i.preimage_isGeneric hG)).carrier D' := by
    obtain ⟨g, hgm, hgi⟩ := hD'c; exact ⟨g, hsubM₀ hgm, hgi⟩
  obtain ⟨z, hzt, hzd, hza, hzA⟩ := hp D' (hsubM₀ hD'm) hD'X hD'c₀
  have hzt₁ : z ∈ tuples (M.extend P hG).carrier X l := by
    have hlv : l ∈ (M.extend Q (i.preimage_isGeneric hG)).carrier :=
      TransitiveModel.trans omega_mem hl
    have hzf := (mem_tuples (hsubM₀ hXM) hl).mp hzt
    exact (mem_tuples (hsub₀₁ (hsubM₀ hXM)) hl).mpr hzf
  exact ⟨z, hzt₁, hzd, fun k hk hx ↦ hza k hk (hDD' hx), hzA⟩

/-- Upward absoluteness of `borel` between transitive models `W₀ ⊆ W₁`
for fixed `X ∈ W₀`, `l ∈ ω`, `∅ ∈ l`, `X ⊆ ω^ω`. -/
theorem borel_upward_of_sub {W₀ W₁ : Set ZFSet.{u}} [TransitiveModel W₀] [TransitiveModel W₁]
    (hsub : W₀ ⊆ W₁) {X l A : ZFSet.{u}} (hx₀ : X ∈ W₀)
    (hl : l ∈ ZFSet.omega.{u}) (h0l : (∅ : ZFSet.{u}) ∈ l)
    (hreals : ∀ x ∈ X, x ∈ ZFSet.funs ZFSet.omega.{u} ZFSet.omega.{u})
    (hAb : A ∈ CaptureTraces.borel W₀ X l) :
    A ∈ CaptureTraces.borel W₁ X l := by
  have hreal : ∀ t ∈ tuples W₀ X l, apply (apply t ∅) ∅ ∈ ZFSet.omega.{u} := fun t ht ↦ by
    have htf := (mem_tuples hx₀ hl).mp ht
    exact apply_mem_codomain (ZFSet.mem_funs.mp (hreals _ (apply_mem_codomain htf h0l)))
      (zfNat_mem_omega 0)
  obtain ⟨C, hCm, hEv⟩ := exists_code_of_borel hx₀ hl h0l hreal hAb
  have hlv : l ∈ W₀ := TransitiveModel.trans omega_mem hl
  obtain ⟨A', -, hEv₁, hiff⟩ := hasEval_lift hsub hx₀ hl hCm hEv
  have hAA' : A = A' := ZFSet.ext fun z ↦ by
    have hA_sub : A ⊆ tuples W₀ X l := borel_sub hx₀ hlv hAb
    have hA'_sub : A' ⊆ tuples W₁ X l :=
      borel_sub (hsub hx₀) (hsub hlv) (hEv₁.borel (hsub hx₀) (hsub hlv))
    constructor
    · intro hz; exact (hiff z (hA_sub hz)).mp hz
    · intro hz
      have hzt₀ : z ∈ tuples W₀ X l :=
        (mem_tuples hx₀ hl).mpr ((mem_tuples (hsub hx₀) hl).mp (hA'_sub hz))
      exact (hiff z hzt₀).mpr hz
  rw [hAA']
  exact hEv₁.borel (hsub hx₀) (hsub hlv)

/-- Upward absoluteness of `positives` along any complete embedding
`i : Q → P` when `HasCCC M P`, `X ∈ M`, `l ∈ ω`, `∅ ∈ l`, `X ⊆ ω^ω`. -/
theorem positives_upward_of_ccc {M : CTM.{u}} {Q P : ForcingPoset M.carrier}
    (i : CompleteEmbedding Q P) (hccc : HasCCC M.carrier P)
    {G : Set ZFSet.{u}} (hG : IsGeneric P G)
    {X l A : ZFSet.{u}} (hXM : X ∈ M.carrier) (hl : l ∈ ZFSet.omega.{u})
    (h0l : (∅ : ZFSet.{u}) ∈ l)
    (hreals : ∀ x ∈ X, x ∈ ZFSet.funs ZFSet.omega.{u} ZFSet.omega.{u})
    (hAp : A ∈ positives (M.extend Q (i.preimage_isGeneric hG)).carrier X l) :
    A ∈ positives (M.extend P hG).carrier X l := by
  let W₀ := (M.extend Q (i.preimage_isGeneric hG)).carrier
  have hsubM₀ : M.carrier ⊆ W₀ := subset_genericExtension Q (i.preimage_isGeneric hG).one_mem
  have hsub₀₁ : W₀ ⊆ (M.extend P hG).carrier := i.genericExtension_subset G
  obtain ⟨hb, hp⟩ := mem_positives.mp hAp
  exact mem_positives.mpr
    ⟨borel_upward_of_sub hsub₀₁ (hsubM₀ hXM) hl h0l hreals hb,
     positive_upward_of_ccc i hccc hG hXM hl hp⟩

end TopologyByExample.Forcing.CaptureWideModels
