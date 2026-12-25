/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.IndExtBorelTowerMap
public import TopologyByExample.Forcing.CaptureWideModels.IndExtTreeRo

/-!
# Joint code lifting, non-positive fiber avoidance, and `towerRO_case2_borel_step`

Completes `TowerRO S'` for a Case 2 Borel-cone (`C_l ↾ B`) successor step
`S' : RemapStageData s c P_tag (insert δ δ)` over `S : RemapStageData s c P_tag δ`:

1. `exists_joint_code_of_read_table`: given `f_read ∈ W₀` reading `Rₙ` at `zₙ`
   (`0 < n`) and any `Wₙ`-Cantor code `C_E` of arity `l > 0`, builds a
   `W₀`-Cantor code `C_joint` of arity `n + l` evaluating in `W₀` such that in
   every transitive extension `W' ⊇ Wₙ` and every `y ∈ (2^ω)^l`,
   `evalCodeOn W' (n + l) C_joint (concatTuple n l zₙ y) ↔ evalCodeOn W' l C_E y`.
2. `nonpos_fiber_false_of_padLeft`: proves that every non-positive `Wₙ`-Borel
   code in `l` variables fails at `takeFirst l n z_{l+n}` using
   `HasPosExt.pos_ext_swap`, `hasEval_swapBlocksCode`, and `R.code_nonpos_false`.
3. `towerRO_case2_borel_step`: applies `towerRO_of_dense_roMap_tower` to
   `T_shift := R.toReadTableTower.shift_borel l hq₀` using `borelShiftEmb`,
   `read_tab_generic_of_padLeft`, and `nonpos_fiber_false_of_padLeft`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CaptureVertices CaptureTraces CaptureStart CapturePatterns
open CaptureWide CaptureIteration CaptureIteration.Plan CaptureTheta CaptureBorelStep
open CreatureQSet

variable {s : WideSource.{u}} {c : Construction s.ground.carrier}
  {P_tag : TagPartition s.middle} {δ : ZFSet.{u}}

/-! ### 1. Joint code lifting for arbitrary Cantor tuples `y ∈ (2^ω)^l` -/

private theorem tag2_ne0_tr {i j b : ZFSet.{u}} :
    ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b)) ≠ zfNat 0 := fun h ↦ by
  have hm := h ▸ (show {zfNat.{u} 2} ∈ ZFSet.pair (zfNat 2) _ from ZFSet.mem_insert _ _)
  exact ZFSet.notMem_empty _ hm

private theorem tag2_ne1_tr {i j b : ZFSet.{u}} :
    ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b)) ≠ zfNat 1 := fun h ↦ by
  have hm : {zfNat.{u} 2} ∈ (zfNat 1 : ZFSet.{u}) :=
    h ▸ ZFSet.mem_insert _ _
  change {zfNat.{u} 2} ∈ ({∅} : ZFSet.{u}) at hm
  have h0 : zfNat.{u} 2 ∈ ({zfNat.{u} 2} : ZFSet.{u}) := ZFSet.mem_singleton.mpr rfl
  exact ZFSet.notMem_empty _ (ZFSet.mem_singleton.mp hm ▸ h0)

private theorem codeLabel_mem_tr {V : Set ZFSet.{u}} [TransitiveModel V] (m : ℕ) :
    codeLabel (zfNat.{u} m) ∈ V := by
  have h0 : zfNat.{u} 0 ∈ V := TransitiveModel.trans omega_mem (zfNat_mem_omega 0)
  have h1 : zfNat.{u} 1 ∈ V := TransitiveModel.trans omega_mem (zfNat_mem_omega 1)
  have h2 : zfNat.{u} 2 ∈ V := TransitiveModel.trans omega_mem (zfNat_mem_omega 2)
  have hm : zfNat.{u} m ∈ V := TransitiveModel.trans omega_mem (zfNat_mem_omega m)
  have hpm := prod_mem (omega_mem (M := V)) (prod_mem hm (prod_mem omega_mem omega_mem))
  exact union_mem (insert_mem h0 (singleton_mem h1)) (sep_mem_of_definable (by zfdef) hpm)

private theorem evalCodeOn_mono_ext {W₁ W₂ : Set ZFSet.{u}}
    [TransitiveModel W₁] [TransitiveModel W₂] (hsub : W₁ ⊆ W₂)
    {m : ℕ} {C B y : ZFSet.{u}} (hCm : C ∈ W₁)
    (hEv : HasEval W₁ (cantorRealsIn W₁) (zfNat m) C B)
    (hy : y ∈ tuples W₁ (cantorRealsIn W₁) (zfNat m)) :
    evalCodeOn W₁ m C y ↔ evalCodeOn W₂ m C y := by
  obtain ⟨B₂, -, hEv₂⟩ := hasEval_cantor_lift hsub hCm hEv
  exact evalCodeOn_abs hsub hy ⟨B, hasEval_mem_val hEv, hEv⟩ ⟨B₂, hasEval_mem_val hEv₂, hEv₂⟩

set_option linter.longDeclaration false in
/-- Given a `W₀`-Cantor reading table `f_read` reading a ccc poset `P` at `zₙ`
(`0 < n`) and a `Wₙ`-Cantor code `C_E` of arity `l > 0`, builds a `W₀`-Cantor
code `C_joint` of arity `n + l` evaluating in `W₀` such that in EVERY
transitive extension `W' ⊇ Wₙ` and for EVERY `y ∈ (2^ω)^l`,
`evalCodeOn W' (n + l) C_joint (concatTuple n l zₙ y) ↔ evalCodeOn W' l C_E y`. -/
theorem exists_joint_code_of_read_table {M : CTM.{u}} {P : ForcingPoset M.carrier}
    {W₀ : Set ZFSet.{u}} [TransitiveModel W₀]
    (hccc : HasCCC M.carrier P) (hMW₀ : M.carrier ⊆ W₀)
    {n l : ℕ} (hn : 0 < n) (hl : 0 < l)
    {G : Set ZFSet.{u}} (hG : IsGeneric P G)
    (hW₀W : W₀ ⊆ (M.extend P hG).carrier)
    {f_read zₙ C_E B_E : ZFSet.{u}}
    (hf_mem : f_read ∈ W₀)
    (hf_func : ZFSet.IsFunc P.P (powersetIn W₀ (codeBase (zfNat n))) f_read)
    (hf_ev : ∀ q ∈ P.P,
      ∃ B ∈ W₀, HasEval W₀ (cantorRealsIn W₀) (zfNat n) (apply f_read q) B)
    (hf_read : ∀ q ∈ P.P, q ∈ G ↔
      evalCodeOn (M.extend P hG).carrier n (apply f_read q) zₙ)
    (hz_W : zₙ ∈ tuples (M.extend P hG).carrier
      (cantorRealsIn (M.extend P hG).carrier) (zfNat n))
    (hCE_m : C_E ∈ (M.extend P hG).carrier)
    (hCE_ev : HasEval (M.extend P hG).carrier
      (cantorRealsIn (M.extend P hG).carrier) (zfNat l) C_E B_E) :
    let W := (M.extend P hG).carrier
    ∃ C_joint ∈ W₀, C_joint ⊆ codeBase (zfNat (n + l)) ∧
      (∃ B ∈ W₀, HasEval W₀ (cantorRealsIn W₀) (zfNat (n + l)) C_joint B) ∧
      ∀ (W' : Set ZFSet.{u}) [TransitiveModel W'], W ⊆ W' →
        ∀ y ∈ tuples W' (cantorRealsIn W') (zfNat l),
          evalCodeOn W' (n + l) C_joint (concatTuple n l zₙ y) ↔
            evalCodeOn W' l C_E y := by
  intro W
  let m := n + l
  have hm_pos : 0 < m := Nat.lt_of_lt_of_le hn (Nat.le_add_right n l)
  have hMW : M.carrier ⊆ W := hMW₀.trans hW₀W
  have hω₀ : ZFSet.omega.{u} ∈ W₀ := omega_mem
  have hfsM : finSeqs ZFSet.omega.{u} ∈ M.carrier := finSeqs_mem_of_mem omega_mem
  have hfs₀ : finSeqs ZFSet.omega.{u} ∈ W₀ := finSeqs_mem_of_mem hω₀
  have hcr₀ : cantorRealsIn W₀ ∈ W₀ := cantorRealsIn_mem
  have hcb_n : codeBase.{u} (zfNat n) ∈ W₀ :=
    codeBase_mem (TransitiveModel.trans hω₀ (zfNat_mem_omega n))
  have hcb_m : codeBase.{u} (zfNat m) ∈ W₀ :=
    codeBase_mem (TransitiveModel.trans hω₀ (zfNat_mem_omega m))
  have hcl_l_M : codeLabel (zfNat.{u} l) ∈ M.carrier := codeLabel_mem_tr l
  have ha1_M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have ha1_eq : aleph1In W = aleph1In M.carrier := ccc_aleph1In_eq M P hccc hG
  have hα_m : aleph1In M.carrier ∈ W₀ := hMW₀ ha1_M
  have hα_ord : (aleph1In M.carrier).IsOrdinal := isOrdinal_aleph1In
  let K := ZFSet.prod ZFSet.omega.{u} (finSeqs ZFSet.omega.{u})
  let L := ZFSet.prod (codeLabel (zfNat.{u} l)) (aleph1In M.carrier)
  have hKm : K ∈ M.carrier := prod_mem omega_mem hfsM
  have hLm : L ∈ M.carrier := prod_mem hcl_l_M ha1_M
  have hKW₀ : K ∈ W₀ := hMW₀ hKm
  have h0w : zfNat.{u} 0 ∈ ZFSet.omega.{u} := zfNat_mem_omega 0
  have h0m₀ : zfNat.{u} 0 ∈ W₀ := TransitiveModel.trans hω₀ h0w
  have hf_sub_m : ∀ q ∈ P.P, apply f_read q ⊆ codeBase (zfNat m) := fun q hq ↦
    ((mem_powersetIn hcb_n).mp (apply_mem_codomain hf_func hq)).2.trans (codeBase_mono_add n l)
  have hf_ev_m : ∀ q ∈ P.P, ∃ B ∈ W₀,
      HasEval W₀ (cantorRealsIn W₀) (zfNat m) (apply f_read q) B := fun q hq ↦ by
    obtain ⟨B, -, hB⟩ := hf_ev q hq
    have hBp := hasEval_padRight hcr₀ l hB
    exact ⟨_, hasEval_mem_val hBp, hBp⟩
  have hf_read_ext : ∀ (W' : Set ZFSet.{u}) [TransitiveModel W'], W ⊆ W' →
      ∀ q ∈ P.P, ∀ y ∈ tuples W' (cantorRealsIn W') (zfNat l),
        q ∈ G ↔ evalCodeOn W' m (apply f_read q) (concatTuple n l zₙ y) := by
    intro W' _ hWW' q hq y hy
    obtain ⟨B, -, hB⟩ := hf_ev q hq
    have hfq_m0 : apply f_read q ∈ W₀ :=
      apply_mem hf_mem (hMW₀ (TransitiveModel.trans P.P_mem hq))
    have hfq_m : apply f_read q ∈ W := hW₀W hfq_m0
    obtain ⟨BW', -, hBW'⟩ := hasEval_cantor_lift (hW₀W.trans hWW') hfq_m0 hB
    have hz' := cantor_tuples_sub hWW' n hz_W
    have hcy : concatTuple n l zₙ y ∈ tuples W' (cantorRealsIn W') (zfNat m) :=
      concatTuple_mem_cantor (W := W') hz' hy
    rw [evalCodeOn_padRight l hBW' hcy, dropLast_concatTuple (V := W') cantorRealsIn_mem hz' hy,
      hf_read q hq]
    exact evalCodeOn_mono_ext hWW' hfq_m
      (hasEval_cantor_lift hW₀W hfq_m0 hB).choose_spec.2 hz_W
  -- Countable-rank evaluation witness for `C_E` in `W`.
  have hCsub : C_E ⊆ codeBase (zfNat l) := hCE_ev.1
  have hdet : IsDetCode C_E := hCE_ev.2.1
  obtain ⟨E, hEm, α, hαa1, r, hrm, hce, hd0, hEval⟩ := hasEval_countable_rank hCE_ev
  let F_flat := ZFSet.sep (fun p ↦
    ∃ s ∈ finSeqs ZFSet.omega.{u}, ∃ lbl ∈ codeLabel (zfNat l), ∃ β ∈ aleph1In M.carrier,
      p = ZFSet.pair (ZFSet.pair (zfNat 0) s) (ZFSet.pair lbl β) ∧
      s ∈ dom E ∧ ZFSet.pair s lbl ∈ C_E ∧ ZFSet.pair s β ∈ r)
    (ZFSet.prod K L)
  have hFm : F_flat ∈ (M.extend P hG).carrier := by
    have _ := hMW hKm; have _ := hMW hLm; have _ := hMW ha1_M
    have _ := hMW hcl_l_M; have _ := hMW hfsM; have _ := hCE_m
    have _ := hEm; have _ := hrm; have _ := dom_mem hEm
    have _ : zfNat.{u} 0 ∈ (M.extend P hG).carrier := TransitiveModel.trans omega_mem h0w
    have _ : zfNat.{u} l ∈ (M.extend P hG).carrier :=
      TransitiveModel.trans omega_mem (zfNat_mem_omega l)
    exact sep_mem_of_definable (by zfdef) (prod_mem (hMW hKm) (hMW hLm))
  have hF_uniq : ∀ x ∈ K, ∀ y₁ ∈ L, ∀ y₂ ∈ L,
      ZFSet.pair x y₁ ∈ F_flat → ZFSet.pair x y₂ ∈ F_flat → y₁ = y₂ := by
    intro x _ y₁ _ y₂ _ h1 h2
    obtain ⟨s₁, _, l₁, _, β₁, -, he1, -, hC1, hr1⟩ := (ZFSet.mem_sep.mp h1).2
    obtain ⟨s₂, _, l₂, _, β₂, -, he2, -, hC2, hr2⟩ := (ZFSet.mem_sep.mp h2).2
    have hse := (ZFSet.pair_inj.mp ((ZFSet.pair_inj.mp he1).1.symm.trans
      (ZFSet.pair_inj.mp he2).1)).2
    subst hse
    have hβe : β₁ = β₂ := (apply_eq_of_mem hce.rFun hr1).symm.trans (apply_eq_of_mem hce.rFun hr2)
    rw [(ZFSet.pair_inj.mp he1).2, (ZFSet.pair_inj.mp he2).2,
      hdet s₁ l₁ l₂ hC1 hC2, hβe]
  have hF_name : ∃ σ ∈ M.carrier, IsName P.P σ ∧ val G σ = F_flat := hFm
  obtain ⟨σ, hσm, hσN, hσval⟩ := hF_name
  obtain ⟨D_tab, hDM, Y_tab, hYM, E_tab, hEM, hDp, -, hEj, hDf, hDhit⟩ :=
    exists_flat_antichain_table hccc hKm hLm hσm hσN
  have hDW₀ : D_tab ∈ W₀ := hMW₀ hDM
  have hYW₀ : Y_tab ∈ W₀ := hMW₀ hYM
  have hEW₀ : E_tab ∈ W₀ := hMW₀ hEM
  have hDP : ∀ x ∈ K, apply D_tab x ⊆ P.P := fun x hx ↦ ((mem_powersetIn P.P_mem).mp (hDp x hx)).2
  obtain ⟨H, hHm, hHf, hH_func, hH_ev, hH_eval⟩ :=
    exists_read_code_rec hn hl hMW₀ hα_m hα_ord hf_mem hDW₀ hYW₀ hEW₀ hf_sub_m hf_ev_m hDP hEj
  have hsound_G : ∀ s ∈ finSeqs ZFSet.omega.{u},
      ∀ q ∈ apply D_tab (ZFSet.pair (zfNat 0) s), q ∈ G →
      ZFSet.pair (ZFSet.pair (zfNat 0) s) (apply (apply Y_tab (ZFSet.pair (zfNat 0) s)) q) ∈
        F_flat := by
    intro s hs q hq hqG
    have hxK : ZFSet.pair (zfNat 0) s ∈ K := ZFSet.pair_mem_prod.mpr ⟨h0w, hs⟩
    have hxM : ZFSet.pair (zfNat 0) s ∈ M.carrier := TransitiveModel.trans hKm hxK
    have hfm_q := hDf _ hxK q hq
    have hmem := (truth_mem hG (check_mem P.one_mem (pair_mem hxM
      (apply_mem (apply_mem hYM hxM) (TransitiveModel.trans (apply_mem hDM hxM) hq))))
      hσm (isName_check P.one_mem_P _) hσN).mpr ⟨q, hqG, hfm_q⟩
    rwa [val_check hG.one_mem _, hσval] at hmem
  -- Pull `evalCodeOn W' l C_E y` to `IsCodeEval` at node `s` in any `W' ⊇ W`.
  have hget_lbl : ∀ s ∈ dom E, ∃ lbl ∈ codeLabel (zfNat l), ZFSet.pair s lbl ∈ C_E :=
    fun s hsE ↦ by
      rcases hce.node s hsE with ⟨i, hi, j, hj, b, hb, hC', _⟩ | ⟨hC', _⟩ | ⟨hC', _⟩
      · exact ⟨_, ZFSet.mem_union.mpr (.inr (ZFSet.mem_sep.mpr
          ⟨ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega 2,
            ZFSet.pair_mem_prod.mpr ⟨hi, ZFSet.pair_mem_prod.mpr ⟨hj, hb⟩⟩⟩,
           i, hi, j, hj, b, hb, rfl⟩)), hC'⟩
      · exact ⟨zfNat 0, ZFSet.mem_union.mpr (.inl (ZFSet.mem_insert _ _)), hC'⟩
      · exact ⟨zfNat 1, ZFSet.mem_union.mpr
          (.inl (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl))), hC'⟩
  -- For any `W' ⊇ W`, let `E'` be the evaluation of `C_E` in `W'`.
  have hrec_sound : ∀ (W' : Set ZFSet.{u}) [TransitiveModel W'], W ⊆ W' →
      ∀ E' α' r', E' ∈ W' → α' ∈ W' → r' ∈ W' →
        IsCodeEval W' (cantorRealsIn W') (zfNat l) C_E E' α' r' →
      ∀ β ∈ aleph1In M.carrier, ∀ s ∈ dom E, s ∈ dom E' → ZFSet.pair s β ∈ r →
        ∀ y ∈ tuples W' (cantorRealsIn W') (zfNat l),
          evalCodeOn W' m (apply (apply H β) (ZFSet.pair (zfNat 0) s))
            (concatTuple n l zₙ y) ↔ y ∈ apply E' s := by
    intro W' _ hWW' E' α' r' hE'm _ _ hce' β
    induction β using ZFSet.inductionOn with
    | h β ih =>
      intro hβ s hsE hsE' hsr y hy
      have hβm : β ∈ W₀ := TransitiveModel.trans hα_m hβ
      have hrm_b : restrict H β ∈ W₀ := restrict_mem hHm hβm
      have hsf : s ∈ finSeqs ZFSet.omega.{u} := by
        rcases hce.node s hsE with ⟨_, _, _, _, _, _, h, _⟩ | ⟨h, _, _, _⟩ | ⟨h, _, _⟩ <;>
          exact (ZFSet.pair_mem_prod.mp (hCsub h)).1
      have hxK : ZFSet.pair (zfNat 0) s ∈ K := ZFSet.pair_mem_prod.mpr ⟨h0w, hsf⟩
      have hcy : concatTuple n l zₙ y ∈ tuples W' (cantorRealsIn W') (zfNat m) :=
        concatTuple_mem_cantor (W := W') (cantor_tuples_sub hWW' n hz_W) hy
      have hchild_iff : ∀ s' ∈ finSeqs ZFSet.omega.{u},
          s' ∈ dom E' →
          (∀ β', ZFSet.pair s' β' ∈ r → β' ∈ β) →
          (evalCodeOn W' m (childCode W₀ m f_read D_tab Y_tab E_tab (restrict H β) β (zfNat 0) s')
            (concatTuple n l zₙ y) ↔ s' ∈ dom E ∧ y ∈ apply E' s') := by
        intro s' hs'f hs'E' hlt
        have hx'K : ZFSet.pair (zfNat 0) s' ∈ K := ZFSet.pair_mem_prod.mpr ⟨h0w, hs'f⟩
        have hx'W₀ : ZFSet.pair (zfNat 0) s' ∈ W₀ := TransitiveModel.trans hKW₀ hx'K
        have hch := childCode_spec hm_pos hf_mem
          (fun q hq ↦ hf_sub_m q (hDP _ hx'K hq)) (fun q hq ↦ hf_ev_m q (hDP _ hx'K hq))
          (apply_mem hDW₀ hx'W₀) (apply_mem hYW₀ hx'W₀) (apply_mem hEW₀ hx'W₀)
          hrm_b hβm h0m₀ (TransitiveModel.trans hfs₀ hs'f) (hEj _ hx'K)
          (fun β' hβ' ↦ by
            have hβ'a := hα_ord.isTransitive β hβ hβ'
            rw [apply_restrict (isFunction_of_isFunc hHf) ((dom_eq_of_isFunc hHf).symm ▸ hβ'a) hβ']
            exact ((mem_powersetIn hcb_m).mp (apply_mem_codomain (hH_func β' hβ'a) hx'K)).2)
          (fun β' hβ' ↦ by
            have hβ'a := hα_ord.isTransitive β hβ hβ'
            rw [apply_restrict (isFunction_of_isFunc hHf) ((dom_eq_of_isFunc hHf).symm ▸ hβ'a) hβ']
            exact hH_ev β' hβ'a _ hx'K)
        rw [hch.2.2.2 W' (hW₀W.trans hWW') _ hcy]
        constructor
        · rintro ⟨q, hqD, lbl', β', hβ'β, hYq, hfq, hHev⟩
          have hqG : q ∈ G := (hf_read_ext W' hWW' q (hDP _ hx'K hqD) y hy).mpr hfq
          have hmemF := hsound_G s' hs'f q hqD hqG
          rw [hYq] at hmemF
          obtain ⟨s'', _, _, _, _, _, heqF, hs''E, _, hs''r⟩ := (ZFSet.mem_sep.mp hmemF).2
          have hs_e := (ZFSet.pair_inj.mp (ZFSet.pair_inj.mp heqF).1).2
          have hβ_e := (ZFSet.pair_inj.mp (ZFSet.pair_inj.mp heqF).2).2
          subst hs_e; subst hβ_e
          have hβ'a := hα_ord.isTransitive β hβ hβ'β
          rw [apply_restrict (isFunction_of_isFunc hHf)
            ((dom_eq_of_isFunc hHf).symm ▸ hβ'a) hβ'β] at hHev
          exact ⟨hs''E, (ih β' hβ'β hβ'a s' hs''E hs'E' hs''r y hy).mp hHev⟩
        · rintro ⟨hs'E, hys'⟩
          obtain ⟨β', hs'β'⟩ := mem_dom.mp (hce.dom_eq.symm ▸ hs'E)
          have hβ'β : β' ∈ β := hlt β' hs'β'
          have hβ'a := hα_ord.isTransitive β hβ hβ'β
          obtain ⟨lbl, hlbl, hC'lbl⟩ := hget_lbl s' hs'E
          have hmemF : ZFSet.pair (ZFSet.pair (zfNat 0) s') (ZFSet.pair lbl β') ∈ F_flat :=
            ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
              ⟨hx'K, ZFSet.pair_mem_prod.mpr ⟨hlbl, hβ'a⟩⟩,
              s', hs'f, lbl, hlbl, β', hβ'a, rfl, hs'E, hC'lbl, hs'β'⟩
          obtain ⟨q, hqD, hqG, hYq⟩ := hDhit _ hx'K G hG (by simpa [hσval] using hF_uniq _ hx'K)
            (ZFSet.pair lbl β') (ZFSet.pair_mem_prod.mpr ⟨hlbl, hβ'a⟩) (by rwa [hσval])
          refine ⟨q, hqD, lbl, β', hβ'β, hYq,
            (hf_read_ext W' hWW' q (hDP _ hx'K hqD) y hy).mp hqG, ?_⟩
          rw [apply_restrict (isFunction_of_isFunc hHf)
            ((dom_eq_of_isFunc hHf).symm ▸ hβ'a) hβ'β]
          exact (ih β' hβ'β hβ'a s' hs'E hs'E' hs'β' y hy).mpr hys'
      have hβ_eq : apply r s = β := apply_eq_of_mem hce.rFun hsr
      have hget_q : ∀ lbl ∈ codeLabel (zfNat l), ZFSet.pair s lbl ∈ C_E →
          ∃ q ∈ apply D_tab (ZFSet.pair (zfNat 0) s), q ∈ G ∧
            apply (apply Y_tab (ZFSet.pair (zfNat 0) s)) q = ZFSet.pair lbl β :=
        fun lbl hlbl hC' ↦ by
          have hmemF : ZFSet.pair (ZFSet.pair (zfNat 0) s) (ZFSet.pair lbl β) ∈ F_flat :=
            ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hxK, ZFSet.pair_mem_prod.mpr ⟨hlbl, hβ⟩⟩,
              s, hsf, lbl, hlbl, β, hβ, rfl, hsE, hC', hsr⟩
          exact hDhit _ hxK G hG (by simpa [hσval] using hF_uniq _ hxK) (ZFSet.pair lbl β)
            (ZFSet.pair_mem_prod.mpr ⟨hlbl, hβ⟩) (by rwa [hσval])
      rw [hH_eval W' (hW₀W.trans hWW') β hβ (zfNat 0) h0w s hsf _ hcy]
      constructor
      · rintro ⟨q, hqD, hfq, hdisj⟩
        have hqG : q ∈ G := (hf_read_ext W' hWW' q (hDP _ hxK hqD) y hy).mpr hfq
        have hmemF := hsound_G s hsf q hqD hqG
        rcases hdisj with ⟨hY0, hnot⟩ | ⟨hY1, j, hj, hevj⟩ | ⟨i, hil, j, b, hY2, hcyl⟩
        · rw [hY0] at hmemF
          obtain ⟨_, _, _, _, _, _, heqF, _, hC0, _⟩ := (ZFSet.mem_sep.mp hmemF).2
          have := (ZFSet.pair_inj.mp (ZFSet.pair_inj.mp heqF).1).2; subst this
          have h0l := (ZFSet.pair_inj.mp (ZFSet.pair_inj.mp heqF).2).1
          rcases hce.node s hsE with ⟨_, _, _, _, _, _, hC2, _⟩ | ⟨_, hs0E, hr0, _⟩ | ⟨hC1, _⟩
          · exact (tag2_ne0_tr (hdet s _ _ hC2 (h0l ▸ hC0))).elim
          · rcases hce'.node s hsE' with
              ⟨_, _, _, _, _, _, hC2', _⟩ | ⟨_, hs0E', _, hEs'⟩ | ⟨hC1', _⟩
            · exact (tag2_ne0_tr (hdet s _ _ hC2' (h0l ▸ hC0))).elim
            · rw [hEs', CaptureTraces.mem_neg]
              exact ⟨hy, fun hy0 ↦ hnot ((hchild_iff _ (snocSeq_mem_finSeqs hsf h0w) hs0E'
                fun β' hβ' ↦ by
                  rw [← apply_eq_of_mem hce.rFun hβ', ← hβ_eq]; exact hr0).mpr
                ⟨hs0E, hy0⟩)⟩
            · exact (zfNat_injective (hdet s _ _ (h0l ▸ hC0) hC1') |> Nat.noConfusion)
          · exact (zfNat_injective (hdet s _ _ (h0l ▸ hC0) hC1) |> Nat.noConfusion)
        · rw [hY1] at hmemF
          obtain ⟨_, _, _, _, _, _, heqF, _, hC1, _⟩ := (ZFSet.mem_sep.mp hmemF).2
          have := (ZFSet.pair_inj.mp (ZFSet.pair_inj.mp heqF).1).2; subst this
          have h1l := (ZFSet.pair_inj.mp (ZFSet.pair_inj.mp heqF).2).1
          rcases hce.node s hsE with ⟨_, _, _, _, _, _, hC2, _⟩ | ⟨hC0, _⟩ | ⟨_, hsn, _⟩
          · exact (tag2_ne1_tr (hdet s _ _ hC2 (h1l ▸ hC1))).elim
          · exact (zfNat_injective (hdet s _ _ hC0 (h1l ▸ hC1)) |> Nat.noConfusion)
          · rcases hce'.node s hsE' with
              ⟨_, _, _, _, _, _, hC2', _⟩ | ⟨hC0', _⟩ | ⟨_, hsn', hEs'⟩
            · exact (tag2_ne1_tr (hdet s _ _ hC2' (h1l ▸ hC1))).elim
            · exact (zfNat_injective (hdet s _ _ hC0' (h1l ▸ hC1)) |> Nat.noConfusion)
            · have hch' := (hchild_iff _ (snocSeq_mem_finSeqs hsf hj) (hsn' j hj).1
                fun β' hβ' ↦ by
                  rw [← apply_eq_of_mem hce.rFun hβ', ← hβ_eq]; exact (hsn j hj).2).mp hevj
              rw [hEs', ZFSet.mem_sep]; exact ⟨hy, j, hj, hch'.2⟩
        · rw [hY2] at hmemF
          obtain ⟨_, _, _, _, _, _, heqF, _, hC2, _⟩ := (ZFSet.mem_sep.mp hmemF).2
          have := (ZFSet.pair_inj.mp (ZFSet.pair_inj.mp heqF).1).2; subst this
          have h2l := (ZFSet.pair_inj.mp (ZFSet.pair_inj.mp heqF).2).1
          rcases hce'.node s hsE' with
            ⟨i', hi', j', hj', b', hb', hC2', hEs'⟩ | ⟨hC0', _⟩ | ⟨hC1', _⟩
          · have hp := ZFSet.pair_inj.mp (hdet s _ _ hC2' (h2l ▸ hC2))
            have hp1 := ZFSet.pair_inj.mp hp.2
            have hp2 := ZFSet.pair_inj.mp hp1.2
            rw [hEs', cylSet, ZFSet.mem_sep, hp1.1, hp2.1, hp2.2]
            refine ⟨hy, ?_⟩
            have hadd := apply_concatTuple_add' (l := n) (n := l) (z_l := zₙ) (v := y) hil
            rwa [hadd] at hcyl
          · exact (tag2_ne0_tr (hdet s _ _ (h2l ▸ hC2) hC0')).elim
          · exact (tag2_ne1_tr (hdet s _ _ (h2l ▸ hC2) hC1')).elim
      · intro hys
        rcases hce.node s hsE with ⟨i, hi, j, hj, b, hb, hC2, _⟩ |
            ⟨hC0, hs0E, hr0, _⟩ | ⟨hC1, hsn, _⟩
        · obtain ⟨i', rfl⟩ := index_cases hi
          obtain ⟨j', rfl⟩ := mem_omega_iff.mp hj
          obtain ⟨b', rfl⟩ := mem_omega_iff.mp hb
          have hlbl : ZFSet.pair (zfNat 2) (ZFSet.pair (zfNat i'.val)
              (ZFSet.pair (zfNat j') (zfNat b'))) ∈ codeLabel (zfNat l) :=
            ZFSet.mem_union.mpr (.inr (ZFSet.mem_sep.mpr
              ⟨ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega 2,
                ZFSet.pair_mem_prod.mpr ⟨hi, ZFSet.pair_mem_prod.mpr ⟨hj, hb⟩⟩⟩,
               _, hi, _, hj, _, hb, rfl⟩))
          obtain ⟨q, hqD, hqG, hYq⟩ := hget_q _ hlbl hC2
          rcases hce'.node s hsE' with ⟨i₂, _, j₂, _, b₂, _, hC2', hEs'⟩ | ⟨hC0', _⟩ | ⟨hC1', _⟩
          · have hp := ZFSet.pair_inj.mp (hdet s _ _ hC2' hC2)
            have hp1 := ZFSet.pair_inj.mp hp.2; have hp2 := ZFSet.pair_inj.mp hp1.2
            rw [hEs', cylSet, ZFSet.mem_sep, hp1.1, hp2.1, hp2.2] at hys
            refine ⟨q, hqD, (hf_read_ext W' hWW' q (hDP _ hxK hqD) y hy).mp hqG,
              .inr (.inr ⟨i'.val, i'.isLt, j', b', hYq, ?_⟩)⟩
            rw [apply_concatTuple_add' (l := n) (n := l) (z_l := zₙ) (v := y) i'.isLt]
            exact hys.2
          · exact (tag2_ne0_tr (hdet s _ _ hC2 hC0')).elim
          · exact (tag2_ne1_tr (hdet s _ _ hC2 hC1')).elim
        · have hlbl : zfNat.{u} 0 ∈ codeLabel (zfNat l) :=
            ZFSet.mem_union.mpr (.inl (ZFSet.mem_insert _ _))
          obtain ⟨q, hqD, hqG, hYq⟩ := hget_q _ hlbl hC0
          rcases hce'.node s hsE' with ⟨_, _, _, _, _, _, hC2', _⟩ |
              ⟨_, hs0E', _, hEs'⟩ | ⟨hC1', _⟩
          · exact (tag2_ne0_tr (hdet s _ _ hC2' hC0)).elim
          · rw [hEs', CaptureTraces.mem_neg] at hys
            refine ⟨q, hqD, (hf_read_ext W' hWW' q (hDP _ hxK hqD) y hy).mp hqG,
              .inl ⟨hYq, fun hch ↦ hys.2 ((hchild_iff _ (snocSeq_mem_finSeqs hsf h0w) hs0E'
                fun β' hβ' ↦ by
                  rw [← apply_eq_of_mem hce.rFun hβ', ← hβ_eq]; exact hr0).mp hch).2⟩⟩
          · exact (zfNat_injective (hdet s _ _ hC0 hC1') |> Nat.noConfusion)
        · have hlbl : zfNat.{u} 1 ∈ codeLabel (zfNat l) :=
            ZFSet.mem_union.mpr (.inl (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)))
          obtain ⟨q, hqD, hqG, hYq⟩ := hget_q _ hlbl hC1
          rcases hce'.node s hsE' with ⟨_, _, _, _, _, _, hC2', _⟩ |
              ⟨hC0', _⟩ | ⟨_, hsn', hEs'⟩
          · exact (tag2_ne1_tr (hdet s _ _ hC2' hC1)).elim
          · exact (zfNat_injective (hdet s _ _ hC0' hC1) |> Nat.noConfusion)
          · rw [hEs', ZFSet.mem_sep] at hys
            obtain ⟨_, j, hj, hyj⟩ := hys
            refine ⟨q, hqD, (hf_read_ext W' hWW' q (hDP _ hxK hqD) y hy).mp hqG,
              .inr (.inl ⟨hYq, j, hj, (hchild_iff _ (snocSeq_mem_finSeqs hsf hj) (hsn' j hj).1
                fun β' hβ' ↦ by
                  rw [← apply_eq_of_mem hce.rFun hβ', ← hβ_eq]; exact (hsn j hj).2).mpr
                ⟨(hsn j hj).1, hyj⟩⟩)⟩
  let C_joint := childCode W₀ m f_read D_tab Y_tab E_tab H (aleph1In M.carrier) (zfNat 0) ∅
  have hx0K : ZFSet.pair (zfNat 0) ∅ ∈ K :=
    ZFSet.pair_mem_prod.mpr ⟨h0w, empty_mem_finSeqs_omega⟩
  have hx0W₀ : ZFSet.pair (zfNat 0) ∅ ∈ W₀ := TransitiveModel.trans hKW₀ hx0K
  have hsp := childCode_spec hm_pos hf_mem
    (fun q hq ↦ hf_sub_m q (hDP _ hx0K hq)) (fun q hq ↦ hf_ev_m q (hDP _ hx0K hq))
    (apply_mem hDW₀ hx0W₀) (apply_mem hYW₀ hx0W₀) (apply_mem hEW₀ hx0W₀)
    hHm hα_m h0m₀ (empty_mem W₀) (hEj _ hx0K)
    (fun β' hβ' ↦ ((mem_powersetIn hcb_m).mp (apply_mem_codomain (hH_func β' hβ') hx0K)).2)
    (fun β' hβ' ↦ hH_ev β' hβ' _ hx0K)
  refine ⟨C_joint, hsp.1, hsp.2.1, hsp.2.2.1, fun W' _ hWW' y hy ↦ ?_⟩
  have hcy : concatTuple n l zₙ y ∈ tuples W' (cantorRealsIn W') (zfNat m) :=
    concatTuple_mem_cantor (W := W') (cantor_tuples_sub hWW' n hz_W) hy
  rw [hsp.2.2.2 W' (hW₀W.trans hWW') _ hcy]
  obtain ⟨B', -, hEv'⟩ := hasEval_cantor_lift hWW' hCE_m hCE_ev
  obtain ⟨_, _, E', hE'm, α', hα'm, r', hr'm, hce', hd0', hA'⟩ := hEv'
  rw [evalCodeOn_iff_of_hasEval ⟨hCsub, hdet, E', hE'm, α', hα'm, r', hr'm, hce', hd0', hA'⟩]
  constructor
  · rintro ⟨q, hqD, lbl', β', hβ'a, hYq, hfq, hHev⟩
    have hqG : q ∈ G := (hf_read_ext W' hWW' q (hDP _ hx0K hqD) y hy).mpr hfq
    have hmemF := hsound_G ∅ empty_mem_finSeqs_omega q hqD hqG
    rw [hYq] at hmemF
    obtain ⟨_, _, _, _, _, _, heqF, _, _, h0r⟩ := (ZFSet.mem_sep.mp hmemF).2
    have hse := (ZFSet.pair_inj.mp (ZFSet.pair_inj.mp heqF).1).2
    have hβe := (ZFSet.pair_inj.mp (ZFSet.pair_inj.mp heqF).2).2
    subst hse; subst hβe
    exact hA' ▸
      (hrec_sound W' hWW' E' α' r' hE'm hα'm hr'm hce' β' hβ'a ∅ hd0 hd0' h0r y hy).mp hHev
  · intro hy'
    obtain ⟨β', h0β'⟩ := mem_dom.mp (hce.dom_eq.symm ▸ hd0)
    have hβ'a : β' ∈ aleph1In M.carrier := by
      rw [← ha1_eq, ← apply_eq_of_mem hce.rFun h0β']
      exact isOrdinal_aleph1In.isTransitive α hαa1 (hce.rank_mem ∅ hd0)
    obtain ⟨lbl, hlbl, hC0⟩ := hget_lbl ∅ hd0
    have hmemF : ZFSet.pair (ZFSet.pair (zfNat 0) ∅) (ZFSet.pair lbl β') ∈ F_flat :=
      ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hx0K, ZFSet.pair_mem_prod.mpr ⟨hlbl, hβ'a⟩⟩,
        ∅, empty_mem_finSeqs_omega, lbl, hlbl, β', hβ'a, rfl, hd0, hC0, h0β'⟩
    obtain ⟨q, hqD, hqG, hYq⟩ := hDhit _ hx0K G hG (by simpa [hσval] using hF_uniq _ hx0K)
      (ZFSet.pair lbl β') (ZFSet.pair_mem_prod.mpr ⟨hlbl, hβ'a⟩) (by rwa [hσval])
    exact ⟨q, hqD, lbl, β', hβ'a, hYq,
      (hf_read_ext W' hWW' q (hDP _ hx0K hqD) y hy).mp hqG,
      (hrec_sound W' hWW' E' α' r' hE'm hα'm hr'm hce' β' hβ'a ∅ hd0 hd0' h0β' y hy).mpr
        (hA'.symm ▸ hy')⟩

end TopologyByExample.Forcing.CaptureWideModels
