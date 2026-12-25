/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.WideCfOmegaBridgesCode
public import TopologyByExample.Forcing.CaptureWideModels.IndExtLimitCfOmegaDoneLaws

/-!
# Concrete `PullbackCodeDec` reflection from `build_codeDec_bundle_zero`

Closes the gap between `IndExtLimitCfOmegaDoneLaws.build_codeDec_bundle_zero`
and `WideCfOmegaBridgesCode.PullbackCodeDec` (and therefore
`WideHooksPrepCfOmega.RecChainInvariant.hpos_ext_ext`):

1. `codeBase_mem_H_wpc`: `codeBase (zfNat m) ∈ heredCardLtIn M θ₀`.
2. `codeDecRel_of_nameOfNice_wpc`: public lift of `CodeDecRel` from `C_nice`
   to `niceOfCodeName`.
3. `pullbackCodeDec_of_nice_in_N`: constructs `PullbackCodeDec` directly from
   `build_codeDec_bundle_zero`'s `(C_nice, p₀, Hpos, Hneg)` once those four
   parameters lie in `gm.middleSubmodel`, discharging all three internal
   separation obligations (`hsD`, `hsH`, `hsW`) via `elem_sep_D₀_mem_N`,
   `elem_sep_hit_mem_N`, and `elem_sep_wit_mem_N`.
4. `exists_pullbackCodeDec_of_codeEval`: reflects any `W₀`-code `C_pb`
   evaluating to `B_pb` into a `GoodCutModel s θ` via `hgm_of` and returns
   a `PullbackCodeDec` witness unconditionally.
5. `hasPosExt_ext_of_pullback_codes`: composes
   `hasPosExt_ext_of_towerRO_codeDec` with `pullbackCodeDec_of_nice_in_N` to
   produce the exact `hpos_ext_ext` premise of
   `IndExtState.limit_cf_omega_done` / `RecChainInvariant`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CaptureVertices CaptureTraces CaptureStart CapturePatterns
open CaptureWide CaptureIteration CaptureIteration.Plan CaptureTheta CaptureBorelStep

variable {s : WideSource.{u}} {c : Construction s.ground.carrier}
  {P_tag : TagPartition s.middle} {δ : ZFSet.{u}}

/-! ### 1. `codeBase` membership in `H(θ₀)` and `nameOfNice` lift -/

/-- `codeBase (zfNat m)` lies in `heredCardLtIn M θ₀` for any regular
uncountable cardinal `θ₀ ∈ M`. -/
theorem codeBase_mem_H_wpc {M : Set ZFSet.{u}} [TransitiveModel M]
    {θ₀ : ZFSet.{u}} (hθM : θ₀ ∈ M) (hθReg : IsRegularCardinalIn M θ₀)
    (hωθ : ZFSet.omega.{u} ∈ θ₀) (m : ℕ) :
    codeBase (zfNat m) ∈ heredCardLtIn M θ₀ := by
  have hH := heredCardLtIn_isTransitive hθM hθReg.1
  have hωH := omega_mem_heredCardLtIn hθM hθReg.1 hωθ
  have hfsH := finSeqs_mem_heredCardLtIn hθM hθReg hωθ hωH
  have h01H := insert_mem_heredCardLtIn hθM hθReg hωθ
    (hH _ hωH (zfNat_mem_omega 0))
    (insert_mem_heredCardLtIn hθM hθReg hωθ (hH _ hωH (zfNat_mem_omega 1))
      (empty_mem_heredCardLtIn hθM hθReg.1 hωθ))
  have hprodH := prod_mem_heredCardLtIn hθM hθReg hωθ hωH
    (prod_mem_heredCardLtIn hθM hθReg hωθ (hH _ hωH (zfNat_mem_omega m))
      (prod_mem_heredCardLtIn hθM hθReg hωθ hωH hωH))
  have hsub_m : ZFSet.sep (fun w ↦ ∃ i ∈ zfNat m, ∃ j ∈ ZFSet.omega.{u},
      ∃ b ∈ ZFSet.omega.{u},
      w = ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b)))
      (ZFSet.prod ZFSet.omega.{u}
        (ZFSet.prod (zfNat m) (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}))) ∈ M := by
    have _ : zfNat.{u} 2 ∈ M := TransitiveModel.trans omega_mem (zfNat_mem_omega 2)
    have _ : zfNat.{u} m ∈ M := TransitiveModel.trans omega_mem (zfNat_mem_omega m)
    exact sep_mem_of_definable (by zfdef)
      (prod_mem omega_mem (prod_mem (TransitiveModel.trans omega_mem (zfNat_mem_omega m))
        (prod_mem omega_mem omega_mem)))
  exact prod_mem_heredCardLtIn hθM hθReg hωθ hfsH
    (union_mem_heredCardLtIn hθM hθReg hωθ h01H
      (subset_mem_heredCardLtIn_of_mem hθM hθReg.1 hsub_m hprodH ZFSet.sep_subset))

/-- Public lift of `CodeDecRel` from `C_nice` to `niceOfCodeName`. -/
theorem codeDecRel_of_nameOfNice_wpc (S : RemapStageData s c P_tag δ) {k : ℕ}
    {C_nice p₀ Hpos Hneg : ZFSet.{u}}
    (hCnm : C_nice ∈ s.middle.carrier)
    (hC_rsub : C_nice ⊆ ZFSet.prod (codeBase (zfNat (0 + k))) (S.iters 0).poset.P)
    (hDec : CodeDecRel s c δ (S.emb 0 k) (0 + k) C_nice p₀ Hpos Hneg) :
    let P₀ := (S.iters 0).poset
    let C_name := nameOfNice P₀.one (codeBase (zfNat (0 + k))) P₀.P C_nice
    CodeDecRel s c δ (S.emb 0 k) (0 + k) (niceOfCodeName P₀ (0 + k) C_name) p₀ Hpos Hneg := by
  intro P₀ C_name
  let cb := codeBase (zfNat (0 + k))
  have h1m : P₀.one ∈ s.middle.carrier := TransitiveModel.trans P₀.P_mem P₀.one_mem_P
  have hcbm : cb ∈ s.middle.carrier :=
    codeBase_mem (TransitiveModel.trans omega_mem (zfNat_mem_omega (0 + k)))
  have hCname_M : C_name ∈ s.middle.carrier := nameOfNice_mem h1m hcbm P₀.P_mem hCnm
  have hCname_is : IsName P₀.P C_name := isName_nameOfNice P₀.one_mem_P
  have hfin_iff : ∀ {p u}, u ∈ cb → p ∈ P₀.P →
      (ForcesInNice P₀ (niceOfCodeName P₀ (0 + k) C_name) p u ↔
        ForcesInNice P₀ C_nice p u) := fun {p u} hu hp ↦ by
    have hum : u ∈ s.middle.carrier := TransitiveModel.trans hcbm hu
    exact (forcesInNice_niceOfCodeName_iff P₀ hCname_M hCname_is hu hp).trans
      ((forcesMem_iff_forall_generic s.middle P₀ hp (check_mem h1m hum) hCname_M
        (isName_check P₀.one_mem_P u) hCname_is).trans
        ((forall_congr' fun G₀' ↦ imp_congr_right fun hG₀' ↦ imp_congr_right fun _ ↦ by
          rw [val_check hG₀'.one_mem u]).trans
          (forcesInNice_niceOfCodeName_nameOfNice_iff P₀ hCnm hC_rsub hu hp)))
  exact ⟨hDec.pos_sub, hDec.neg_sub, hDec.disj, hDec.pos_down, hDec.neg_down,
    fun t ht i hi j hj b hb p hp hF ↦ hDec.leaf t ht i hi j hj b hb p hp
      ((hfin_iff (ZFSet.pair_mem_prod.mpr ⟨ht, ZFSet.mem_union.mpr (.inr (ZFSet.mem_sep.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega 2,
          ZFSet.pair_mem_prod.mpr ⟨hi, ZFSet.pair_mem_prod.mpr ⟨hj, hb⟩⟩⟩,
         i, hi, j, hj, b, hb, rfl⟩))⟩) hp).mp hF),
    fun t ht p hp hF ↦ hDec.compl t ht p hp
      ((hfin_iff (ZFSet.pair_mem_prod.mpr ⟨ht, ZFSet.mem_union.mpr
        (.inl (ZFSet.mem_pair.mpr (.inl rfl)))⟩) hp).mp hF),
    fun t ht p hp hF ↦ hDec.union t ht p hp
      ((hfin_iff (ZFSet.pair_mem_prod.mpr ⟨ht, ZFSet.mem_union.mpr
        (.inl (ZFSet.mem_pair.mpr (.inr rfl)))⟩) hp).mp hF),
    hDec.dense_root,
    fun t ht r hr hor b hb p hp hpp₀ hrp hF ↦ hDec.dense_union_child t ht r hr hor b hb p hp
      hpp₀ hrp ((hfin_iff (ZFSet.pair_mem_prod.mpr ⟨ht, ZFSet.mem_union.mpr
        (.inl (ZFSet.mem_pair.mpr (.inr rfl)))⟩) hp).mp hF)⟩

/-! ### 2. `PullbackCodeDec` reflection from `build_codeDec_bundle_zero` -/

set_option linter.longDeclaration false in
/-- Construct a `PullbackCodeDec` witness inside `gm.middleSubmodel` directly
from a `build_codeDec_bundle_zero` bundle `(C_nice, p₀, Hpos, Hneg)` whose four
components lie in `gm.middleSubmodel`, discharging `hsD`, `hsH`, and `hsW`
unconditionally via `elem_sep_D₀_mem_N`, `elem_sep_hit_mem_N`, and
`elem_sep_wit_mem_N`. -/
theorem pullbackCodeDec_of_nice_in_N {S : RemapStageData s c P_tag δ}
    {params θ : ZFSet.{u}} {gm : GoodCutModel s θ}
    (mp : ModelParams S params gm)
    (hEmb0N : ∀ k, (S.emb 0 k).fn ∈ gm.middleSubmodel)
    {k : ℕ} {G₀ : Set ZFSet.{u}} (hG₀ : IsGeneric (S.iters 0).poset G₀)
    {C_pb B_pb C_nice p₀ Hpos Hneg E₀ α rk : ZFSet.{u}}
    (hCnm : C_nice ∈ s.middle.carrier)
    (hC_rsub : C_nice ⊆ ZFSet.prod (codeBase (zfNat (0 + k))) (S.iters 0).poset.P)
    (hp₀G : p₀ ∈ G₀)
    (hCniceN : C_nice ∈ gm.middleSubmodel)
    (hp₀N : p₀ ∈ gm.middleSubmodel)
    (hHposN : Hpos ∈ gm.middleSubmodel)
    (hHnegN : Hneg ∈ gm.middleSubmodel)
    (hval_C : val G₀ (nameOfNice (S.iters 0).poset.one (codeBase (zfNat (0 + k)))
      (S.iters 0).poset.P C_nice) = C_pb)
    (hDec : CodeDecRel s c δ (S.emb 0 k) (0 + k) C_nice p₀ Hpos Hneg)
    (hce : IsCodeEval (s.middle.extend (S.iters 0).poset hG₀).carrier
      (cantorRealsIn (s.middle.extend (S.iters 0).poset hG₀).carrier)
      (zfNat (0 + k)) C_pb E₀ α rk)
    (hE₀m : E₀ ∈ (s.middle.extend (S.iters 0).poset hG₀).carrier)
    (hαm : α ∈ (s.middle.extend (S.iters 0).poset hG₀).carrier)
    (hrkm : rk ∈ (s.middle.extend (S.iters 0).poset hG₀).carrier)
    (hdom0 : ∅ ∈ dom E₀)
    (hC_sub : C_pb ⊆ codeBase (zfNat (0 + k)))
    (hB_iff : ∀ t ∈ tuples (s.middle.extend (S.iters 0).poset hG₀).carrier c.X (zfNat k),
      t ∈ B_pb ↔ t ∈ apply E₀ ∅) :
    PullbackCodeDec (params := params) S gm G₀ hG₀ k B_pb := by
  let P₀ := (S.iters 0).poset
  let N := gm.middleSubmodel
  let C_name := nameOfNice P₀.one (codeBase (zfNat (0 + k))) P₀.P C_nice
  have hθM := s.ground_sub gm.theta_mem
  have hθReg := mp.theta_reg_M
  have h1θ := mp.aleph1_lt_theta
  have hωθ := omega_mem_of_aleph1_mem hθReg h1θ
  have hEl := mp.elem.2.2
  have h0N : (∅ : ZFSet.{u}) ∈ N := empty_mem_N' mp
  have hωN : ZFSet.omega.{u} ∈ N := elemSubmodel_omega_mem hθM hθReg hωθ hEl ⟨∅, h0N⟩
  have h1_0N : P₀.one ∈ N := iter_one_mem_elem mp 0
  have hcbN : codeBase (zfNat (0 + k)) ∈ N := codeBase_mem_N hθM hθReg hωθ hEl hωN (0 + k)
  have hCN : C_name ∈ N :=
    nameOfNice_mem_N hθM hθReg hωθ hEl h1_0N hcbN (mp.iterP_mem 0) hCniceN
  have hniceN : niceOfCodeName P₀ (0 + k) C_name ∈ N :=
    niceOfCodeName_mem_N hθM hθReg hωθ hEl (mp.iterP_mem 0) (mp.iterLe_mem 0) h1_0N hcbN hCN
  have hDec_nice := codeDecRel_of_nameOfNice_wpc S hCnm hC_rsub hDec
  have hmem_tag_N : ∀ u ∈ C_pb, u ∈ N := fun u hu ↦
    elemSubmodel_countable_subset hθM hθReg hωθ hEl hcbN
      (codeBase_countable (zfNat_mem_omega (0 + k))) (hC_sub hu)
  exact ⟨⟨C_pb, C_name, p₀, Hpos, Hneg, E₀, α, rk,
    hCN, isName_nameOfNice P₀.one_mem_P, hval_C, hp₀G, hp₀N, hEmb0N k,
    hDec_nice, hHposN, hHnegN, hce, hE₀m, hαm, hrkm, hdom0, hC_sub, hmem_tag_N,
    elem_sep_D₀_mem_N hθM hθReg hωθ hEl h0N (mp.iterP_mem 0) (mp.iterLe_mem 0) hp₀N hniceN,
    elem_sep_hit_mem_N hθM hθReg hωθ hEl h0N (mp.iterP_mem (0 + k)) (mp.iterLe_mem (0 + k))
      hHposN hHnegN,
    elem_sep_wit_mem_N hθM hθReg hωθ hEl h0N (mp.iterP_mem (0 + k)) (mp.iterLe_mem (0 + k))
      hHposN,
    hB_iff⟩⟩

set_option linter.longDeclaration false in
/-- Reflect any Borel code `C_pb ∈ W₀` evaluating to `B_pb` directly into a
`GoodCutModel s θ` (obtained via `hgm_of`), returning a `PullbackCodeDec`
witness with zero manual `CodeDecRel` or separation-set hypotheses. -/
theorem exists_pullbackCodeDec_of_codeEval {S : RemapStageData s c P_tag δ}
    {params θ : ZFSet.{u}}
    (hgm_of : ∀ (extra : ZFSet.{u}), extra ∈ s.middle.carrier →
      extra ⊆ heredCardLtIn s.middle.carrier θ → IsCountableIn s.middle.carrier extra →
      ∃ gm : GoodCutModel s θ, ModelParams S params gm ∧
        (∀ n k, (S.emb n k).fn ∈ gm.middleSubmodel) ∧
        extra ⊆ gm.middleSubmodel)
    (hP_H : ∀ n, (S.iters n).poset.P ∈ heredCardLtIn s.middle.carrier θ)
    (h1θ : aleph1In s.middle.carrier ∈ θ)
    (hθM : θ ∈ s.middle.carrier) (hθReg : IsRegularCardinalIn s.middle.carrier θ)
    {k : ℕ} {G₀ : Set ZFSet.{u}} (hG₀ : IsGeneric (S.iters 0).poset G₀)
    {C_pb B_pb : ZFSet.{u}}
    (hCm : C_pb ∈ (s.middle.extend (S.iters 0).poset hG₀).carrier)
    (hEv : HasEval (s.middle.extend (S.iters 0).poset hG₀).carrier
      c.X (zfNat k) C_pb B_pb)
    (hB_iff_eval : ∀ E₀ α rk,
      IsCodeEval (s.middle.extend (S.iters 0).poset hG₀).carrier
        (cantorRealsIn (s.middle.extend (S.iters 0).poset hG₀).carrier)
        (zfNat (0 + k)) C_pb E₀ α rk →
      ∅ ∈ dom E₀ →
      ∀ t ∈ tuples (s.middle.extend (S.iters 0).poset hG₀).carrier c.X (zfNat k),
        t ∈ B_pb ↔ t ∈ apply E₀ ∅) :
    ∃ gm : GoodCutModel s θ, ModelParams S params gm ∧
      PullbackCodeDec (params := params) S gm G₀ hG₀ k B_pb := by
  let P₀ := (S.iters 0).poset
  obtain ⟨hGro, hCE⟩ := Tools.ro_generic_of hG₀
  have hpre : roPreFilter P₀ (roFilter P₀ G₀) = G₀ :=
    roPreFilter_roFilter_eq hG₀
  have hCE' : (s.middle.extend (roPoset P₀) hGro).carrier =
      (s.middle.extend P₀ hG₀).carrier := hCE
  have hCm_ro : C_pb ∈ (s.middle.extend (roPoset P₀) hGro).carrier := hCE'.symm ▸ hCm
  have hEv_ro : HasEval (s.middle.extend (roPoset P₀) hGro).carrier c.X (zfNat k) C_pb B_pb :=
    (show ∀ {V₁ V₂ : Set ZFSet.{u}} [TransitiveModel V₁] [TransitiveModel V₂],
      V₁ = V₂ → HasEval V₁ c.X (zfNat k) C_pb B_pb →
        HasEval V₂ c.X (zfNat k) C_pb B_pb from
        by rintro _ _ _ _ rfl h; exact h) hCE'.symm hEv
  obtain ⟨C_nice, hCnm, _, _, p₀, hp₀F, Hpos, hHpos_m, Hneg, hHneg_m,
    E₀, α, rk, hC_rsub, _, hval_C, hDec, hce, hE₀m, hαm, hrkm, hdom0,
    hC_sub, _⟩ := build_codeDec_bundle_zero S hGro hCm_ro hEv_ro
  have hωθ := omega_mem_of_aleph1_mem hθReg h1θ
  have hH := heredCardLtIn_isTransitive hθM hθReg.1
  have hp₀G : p₀ ∈ G₀ := hpre ▸ hp₀F
  have hcb_H := codeBase_mem_H_wpc hθM hθReg hωθ (0 + k)
  have hfs_H :=
    finSeqs_mem_heredCardLtIn hθM hθReg hωθ (omega_mem_heredCardLtIn hθM hθReg.1 hωθ)
  have hCnice_H : C_nice ∈ heredCardLtIn s.middle.carrier θ :=
    subset_mem_heredCardLtIn_of_mem hθM hθReg.1 hCnm
      (prod_mem_heredCardLtIn hθM hθReg hωθ hcb_H (hP_H 0)) hC_rsub
  have hp₀_H : p₀ ∈ heredCardLtIn s.middle.carrier θ := hH _ (hP_H 0) (hG₀.subset hp₀G)
  have hHpos_H : Hpos ∈ heredCardLtIn s.middle.carrier θ :=
    subset_mem_heredCardLtIn_of_mem hθM hθReg.1 hHpos_m
      (prod_mem_heredCardLtIn hθM hθReg hωθ hfs_H (hP_H (0 + k))) hDec.pos_sub
  have hHneg_H : Hneg ∈ heredCardLtIn s.middle.carrier θ :=
    subset_mem_heredCardLtIn_of_mem hθM hθReg.1 hHneg_m
      (prod_mem_heredCardLtIn hθM hθReg hωθ hfs_H (hP_H (0 + k))) hDec.neg_sub
  let extra : ZFSet.{u} := {C_nice, p₀, Hpos, Hneg}
  have hp₀m : p₀ ∈ s.middle.carrier := TransitiveModel.trans P₀.P_mem (hG₀.subset hp₀G)
  have hex_m : extra ∈ s.middle.carrier :=
    insert_mem hCnm (insert_mem hp₀m (upair_mem hHpos_m hHneg_m))
  have hex_H : extra ⊆ heredCardLtIn s.middle.carrier θ := fun z hz ↦ by
    rcases ZFSet.mem_insert_iff.mp hz with rfl | hz
    · exact hCnice_H
    · rcases ZFSet.mem_insert_iff.mp hz with rfl | hz
      · exact hp₀_H
      · rcases ZFSet.mem_insert_iff.mp hz with rfl | hz
        · exact hHpos_H
        · rw [ZFSet.mem_singleton.mp hz]; exact hHneg_H
  have hex_c : IsCountableIn s.middle.carrier extra :=
    isCountableIn_insert hCnm (insert_mem hp₀m (upair_mem hHpos_m hHneg_m))
      (isCountableIn_insert hp₀m (upair_mem hHpos_m hHneg_m)
        (isCountableIn_insert hHpos_m (singleton_mem hHneg_m) (isCountableIn_singleton hHneg_m)))
  obtain ⟨gm, mp, hEmbN, hexN⟩ := hgm_of extra hex_m hex_H hex_c
  have hCE_pre : (s.middle.extend P₀ (roPreFilter_generic hGro).1).carrier =
      (s.middle.extend P₀ hG₀).carrier := by
    have aux : ∀ {F₁ F₂ : Set ZFSet.{u}} (_ : F₁ = F₂)
        (h1 : IsGeneric P₀ F₁) (h2 : IsGeneric P₀ F₂),
        (s.middle.extend P₀ h1).carrier = (s.middle.extend P₀ h2).carrier := by
      rintro _ _ rfl _ _; rfl
    exact aux hpre _ _
  have hce' : IsCodeEval (s.middle.extend P₀ hG₀).carrier
      (cantorRealsIn (s.middle.extend P₀ hG₀).carrier) (zfNat (0 + k)) C_pb E₀ α rk :=
    (show ∀ {V₁ V₂ : Set ZFSet.{u}} [TransitiveModel V₁] [TransitiveModel V₂],
      V₁ = V₂ →
      IsCodeEval V₁ (cantorRealsIn V₁) (zfNat (0 + k)) C_pb E₀ α rk →
      IsCodeEval V₂ (cantorRealsIn V₂) (zfNat (0 + k)) C_pb E₀ α rk from
        by rintro _ _ _ _ rfl h; exact h) hCE_pre hce
  refine ⟨gm, mp, pullbackCodeDec_of_nice_in_N mp (hEmbN 0) hG₀ hCnm hC_rsub hp₀G
    (hexN (ZFSet.mem_insert _ _))
    (hexN (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert _ _)))
    (hexN (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert _ _))))
    (hexN (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _
      (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)))))
    (hpre ▸ hval_C) hDec hce' (hCE_pre ▸ hE₀m) (hCE_pre ▸ hαm) (hCE_pre ▸ hrkm)
    hdom0 hC_sub (hB_iff_eval E₀ α rk hce' hdom0)⟩

set_option linter.longDeclaration false in
/-- Compose `hasPosExt_ext_of_towerRO_codeDec` with `pullbackCodeDec_of_nice_in_N`
to discharge `RecChainInvariant.hpos_ext_ext` / `IndExtState.limit_cf_omega_done`
from nice `CodeDecRel` bundles in `gm.middleSubmodel`. -/
theorem hasPosExt_ext_of_nice_bundles {S : RemapStageData s c P_tag δ}
    {params θ : ZFSet.{u}}
    (hpow_P0 : powersetIn s.middle.carrier (S.iters 0).poset.P ∈
      heredCardLtIn s.middle.carrier θ)
    (G₀ : Set ZFSet.{u}) (hG₀ : IsGeneric (S.iters 0).poset G₀)
    (hdata : ∀ r l B,
      B ∈ borel (s.middle.extend (S.iters 0).poset hG₀).carrier c.X (zfNat (r + l)) →
      ∃ (gm : GoodCutModel s θ) (_mp : ModelParams S params gm)
        (_R : TowerRO S) (V₀ : ZFSet.{u}),
        (∀ a b, (S.emb a b).fn ∈ gm.middleSubmodel) ∧
        (∀ a b, ∀ p ∈ (S.iters a).poset.P, p ∈ gm.middleSubmodel →
          apply (S.emb a b).fn p ∈ gm.middleSubmodel) ∧
        V₀ ∈ s.middle.carrier ∧ V₀ ⊆ c.X ∧ IsCountableIn s.middle.carrier V₀ ∧
        V₀ ⊆ genericSubmodel (S.iters 0).poset gm.middleSubmodel G₀ ∧
        c.X ∈ genericSubmodel (S.iters 0).poset gm.middleSubmodel G₀ ∧
        B ∈ genericSubmodel (S.iters 0).poset gm.middleSubmodel G₀ ∧
        ElemExtAt S gm G₀ hG₀ V₀ ∧
        ∀ (m : ℕ) (spec : Fin r → Sum ZFSet.{u} (Fin m)),
          (∀ i a, spec i = .inl a →
            a ∈ genericSubmodel (S.iters 0).poset gm.middleSubmodel G₀ ∧ a ∈ c.X) →
          ∃ C_pb C_nice p₀ Hpos Hneg E₀ α rk : ZFSet.{u},
            C_nice ∈ s.middle.carrier ∧
            C_nice ⊆ ZFSet.prod (codeBase (zfNat (0 + (m + l)))) (S.iters 0).poset.P ∧
            p₀ ∈ G₀ ∧ C_nice ∈ gm.middleSubmodel ∧ p₀ ∈ gm.middleSubmodel ∧
            Hpos ∈ gm.middleSubmodel ∧ Hneg ∈ gm.middleSubmodel ∧
            val G₀ (nameOfNice (S.iters 0).poset.one (codeBase (zfNat (0 + (m + l))))
              (S.iters 0).poset.P C_nice) = C_pb ∧
            CodeDecRel s c δ (S.emb 0 (m + l)) (0 + (m + l)) C_nice p₀ Hpos Hneg ∧
            IsCodeEval (s.middle.extend (S.iters 0).poset hG₀).carrier
              (cantorRealsIn (s.middle.extend (S.iters 0).poset hG₀).carrier)
              (zfNat (0 + (m + l))) C_pb E₀ α rk ∧
            E₀ ∈ (s.middle.extend (S.iters 0).poset hG₀).carrier ∧
            α ∈ (s.middle.extend (S.iters 0).poset hG₀).carrier ∧
            rk ∈ (s.middle.extend (S.iters 0).poset hG₀).carrier ∧
            ∅ ∈ dom E₀ ∧ C_pb ⊆ codeBase (zfNat (0 + (m + l))) ∧
            (∀ t ∈ tuples (s.middle.extend (S.iters 0).poset hG₀).carrier c.X (zfNat (m + l)),
              t ∈ pullbackSpec (s.middle.extend (S.iters 0).poset hG₀).carrier
                c.X B r l m spec ↔ t ∈ apply E₀ ∅)) :
    ∀ r l B,
      B ∈ borel (s.middle.extend (S.iters 0).poset hG₀).carrier c.X (zfNat (r + l)) →
      ∃ θ₀ ∈ (s.middle.extend (S.iters 0).poset hG₀).carrier,
        IsRegularCardinalIn (s.middle.extend (S.iters 0).poset hG₀).carrier θ₀ ∧
      ∃ N ∈ (s.middle.extend (S.iters 0).poset hG₀).carrier,
        IsCountableElemSubmodel (s.middle.extend (S.iters 0).poset hG₀).carrier N
          (heredCardLtIn (s.middle.extend (S.iters 0).poset hG₀).carrier θ₀) ∧
        c.X ∈ N ∧ B ∈ N ∧
        ∀ (m : ℕ) (spec : Fin r → Sum ZFSet.{u} (Fin m)),
          (∀ i a, spec i = .inl a → a ∈ N ∧ a ∈ c.X) →
          ∀ x_out ∈ tuples (s.middle.extend (S.iters 0).poset hG₀).carrier c.X (zfNat m),
            Distinct (zfNat m) x_out →
            (∀ j : Fin m, apply x_out (zfNat j.val) ∉ N) →
            ∀ y ∈ tuples (s.middle.extend (S.iters 0).poset hG₀).carrier c.X (zfNat l),
              Distinct (zfNat l) y →
              (∀ q : Fin l, apply y (zfNat q.val) ∉ N) →
              (∀ j : Fin m, ∀ q : Fin l,
                apply x_out (zfNat j.val) ≠ apply y (zfNat q.val)) →
              concatTuple m l x_out y ∈
                pullbackSpec (s.middle.extend (S.iters 0).poset hG₀).carrier c.X B r l m spec →
              Positive (s.middle.extend (S.iters 0).poset hG₀).carrier c.X (zfNat l)
                (ZFSet.sep (fun z ↦
                  concatTuple m l x_out z ∈
                    pullbackSpec (s.middle.extend (S.iters 0).poset hG₀).carrier
                      c.X B r l m spec)
                  (tuples (s.middle.extend (S.iters 0).poset hG₀).carrier c.X (zfNat l))) :=
  hasPosExt_ext_of_towerRO_codeDec hpow_P0 G₀ hG₀ fun r l B hB ↦ by
    obtain ⟨gm, mp, R, V₀, hEmbN, hemb_appN, hV₀m, hV₀X, hV₀c, hV₀N₀, hXN₀, hBN₀,
      hExt, hpb⟩ := hdata r l B hB
    refine ⟨gm, mp, R, V₀, hEmbN, hemb_appN, hV₀m, hV₀X, hV₀c, hV₀N₀, hXN₀, hBN₀,
      hExt, fun m spec hconst ↦ ?_⟩
    obtain ⟨_, C_nice, p₀, Hpos, Hneg, E₀, α, rk, hCnm, hCrsub, hp₀G, hCniceN, hp₀N,
      hHposN, hHnegN, hvalC, hDec, hce, hE₀m, hαm, hrkm, hdom0, hCsub, hiff⟩ :=
      hpb m spec hconst
    exact pullbackCodeDec_of_nice_in_N mp (hEmbN 0) hG₀ hCnm hCrsub hp₀G
      hCniceN hp₀N hHposN hHnegN hvalC hDec hce hE₀m hαm hrkm hdom0 hCsub hiff

end TopologyByExample.Forcing.CaptureWideModels
