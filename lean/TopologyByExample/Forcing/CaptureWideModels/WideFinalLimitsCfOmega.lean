/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.WideFinalLimitsGoodModel
public import TopologyByExample.Forcing.CaptureWideModels.WidePackConcreteCfOmega
public import TopologyByExample.Forcing.CaptureWideModels.WideRecursion

/-!
# Concrete `cf(δ) = ω` limit builder (`WideFinalLimitsCfOmega`)

Fixes both obstructions in `WidePackConcreteCfOmega.build_recChainInvariant_concrete`
and `IndExtState.limit_cf_omega_done` without editing any existing files:

1. Replaces `hgm_of_of_ground_params_auto` (which erroneously required
   `S.kinds ∈ s.ground`, `S.books n ∈ s.ground`, `params ∈ s.ground`) with
   `hgm_of_middle_stage_limit` (`WideFinalLimitsGoodModel.lean`).
2. Discharges `hstage_V0` unconditionally with the single shared countable
   forbidden set `V₀ = ∅` via `hstage_V0_empty_cf_omega` (and `hemb_appN` via
   `hemb_appN_of_emb_mem`).
3. Provides `limit_cf_omega_no_fixedCounts`, which calls
   `IndExtState.limit_cf_omega_full` directly with
   `hloc : LocalizesIn (widths s.middle.carrier) (Bound s.middle.carrier) s.middle.carrier W₀`,
   bypassing the mathematically false `FixedCounts s.middle.carrier W₀` premise
   inside `IndExtState.limit_cf_omega_done`'s `hloc_fam` and
   `StageSecLocData.loc_fam`.
4. Provides `limit_cf_omega_result` and `limit_cf_omega_concrete` matching the
   exact `limit_cf_omega` field shape of
   `WidePackConcrete.mkConcreteWideStepPack`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CaptureVertices CaptureTraces CaptureStart CapturePatterns
open CaptureWide CaptureIteration CaptureIteration.Plan CaptureTheta CaptureBorelStep
open CreatureQSet PartitionForcing PairIter
open Tools (HThetaFormula HThetaTerm elem_witness_of_HTheta
  exists_elem_max_antichain_countable)

variable {s : WideSource.{u}} {c : Construction s.ground.carrier}
  {P_tag : TagPartition s.middle} {δ θ : ZFSet.{u}}

/-! ### 1. Local `n = 0` helpers avoiding `FixedCounts` -/

/-- Every term of a cofinal `ω`-sequence in `gm.middleSubmodel` belongs to `gm.middleSubmodel`. -/
theorem seq_mem_N_wfl {S : RemapStageData s c P_tag δ}
    {params : ZFSet.{u}} {gm : GoodCutModel s θ} (mp : ModelParams S params gm)
    {seq : ℕ → ZFSet.{u}}
    (hseq_in_N : ∃ seq_zf ∈ gm.middleSubmodel,
      ZFSet.IsFunc ZFSet.omega.{u} δ seq_zf ∧ ∀ m, apply seq_zf (zfNat m) = seq m) :
    ∀ m, seq m ∈ gm.middleSubmodel := fun m ↦ by
  let N := gm.middleSubmodel
  have hθM := s.ground_sub gm.theta_mem
  have hθReg := mp.theta_reg_M
  have hωθ := omega_mem_of_aleph1_mem hθReg mp.aleph1_lt_theta
  have hEl := mp.elem.2.2
  have hδN : δ ∈ N := delta_mem_N' mp
  have h0N : (∅ : ZFSet.{u}) ∈ N := empty_mem_N' mp
  obtain ⟨seq_zf, hseq_zf_N, hseq_zf_f, hseq_zf_app⟩ := hseq_in_N
  rw [← hseq_zf_app m]
  have hωsub := elemSubmodel_omega_subset hθM hθReg hωθ hEl ⟨∅, h0N⟩
  have hmN := hωsub (zfNat_mem_omega m)
  have hfm := HThetaFormula.mem
    (HThetaTerm.pair hθM hθReg hωθ (HThetaTerm.var 1) (HThetaTerm.var 0)) (HThetaTerm.var 2)
  have hH := heredCardLtIn_isTransitive hθM hθReg.1
  obtain ⟨y, hyN, hpy⟩ := elem_witness_of_HTheta hθM hθReg hωθ hEl hfm
    (l := [zfNat m, seq_zf])
    (by intro w hw; rcases List.mem_cons.mp hw with rfl | hw
        · exact hmN
        · exact (List.mem_singleton.mp hw) ▸ hseq_zf_N)
    ⟨δ, hδN⟩
    ⟨apply seq_zf (zfNat m),
      hH _ (hEl.1 hδN) (apply_mem_codomain hseq_zf_f (zfNat_mem_omega m)),
      pair_apply_mem (isFunction_of_isFunc hseq_zf_f)
        ((dom_eq_of_isFunc hseq_zf_f).symm ▸ zfNat_mem_omega m)⟩
  exact (apply_eq_of_mem (isFunction_of_isFunc hseq_zf_f) hpy) ▸ hyN

private theorem cut_self_of_mem_stage_wfl {M : CTM.{u}} {C : Plan M.carrier true}
    {B : ForcingPoset M.carrier} {f : ZFSet.{u}}
    (I : PairIter C B f δ) {j p : ZFSet.{u}} (hj : j ∈ δ)
    (hp : p ∈ (I.stage j hj).poset.P) :
    apply (PairIter.cutGraph I (I.stage j hj)) p = p := by
  have hsub := I.ord.isTransitive j hj
  obtain ⟨a, ha, u, hu, rfl⟩ := ZFSet.mem_prod.mp hp
  rw [PairIter.apply_cutGraph I (I.stage j hj) hsub ha
      (mem_pool.mpr ((mem_pool.mp hu).mono hsub))]
  congr 1; ext z; simp only [mem_restrict]
  exact ⟨And.left, fun hz ↦ by
    obtain ⟨l, _, y, _, rfl⟩ := ZFSet.mem_prod.mp ((mem_pool.mp hu).sub hz)
    exact ⟨hz, l, (mem_pool.mp hu).bound (mem_dom.mpr ⟨y, hz⟩), y, rfl⟩⟩

private theorem lift_stage_mem_P_wfl {M : CTM.{u}} {C : Plan M.carrier true}
    {B : ForcingPoset M.carrier} {f : ZFSet.{u}}
    (I : PairIter C B f δ) {j p : ZFSet.{u}} (hj : j ∈ δ)
    (hp : p ∈ (I.stage j hj).poset.P) : p ∈ I.poset.P := by
  have hsub := I.ord.isTransitive j hj
  obtain ⟨a, ha, u, hu, rfl⟩ := ZFSet.mem_prod.mp hp
  exact ZFSet.pair_mem_prod.mpr ⟨ha, mem_pool.mpr ((mem_pool.mp hu).mono hsub)⟩

private theorem stage_le_0n_wfl {S : RemapStageData s c P_tag δ} {n : ℕ} {x y : ZFSet.{u}} :
    (S.iters (0 + n)).poset.Le x y ↔ (S.iters n).poset.Le x y := by
  have aux : ∀ r (_ : r = 0 + n),
      (S.iters (0 + n)).poset.Le x y ↔ (S.iters r).poset.Le x y := by
    rintro _ rfl; exact Iff.rfl
  exact aux n (Nat.zero_add n).symm

private theorem stage_emb0_mem_P_wfl {S : RemapStageData s c P_tag δ}
    {n : ℕ} {p : ZFSet.{u}} (hp : p ∈ (S.iters 0).poset.P) :
    apply (S.emb 0 n).fn p ∈ (S.iters n).poset.P := by
  have aux : ∀ r (_ : r = 0 + n), apply (S.emb 0 n).fn p ∈ (S.iters r).poset.P := by
    rintro _ rfl; exact (S.emb 0 n).apply_mem_P hp
  exact aux n (Nat.zero_add n).symm

private theorem restrict_extends_stage_wfl {S : RemapStageData s c P_tag δ}
    {j₀ : ZFSet.{u}} (hj₀ : j₀ ∈ δ) (Sj : RemapStageData s c P_tag j₀)
    (hk : restrict S.kinds j₀ = restrict Sj.kinds j₀)
    (hr : ∀ m, restrict (S.books m) j₀ = restrict (Sj.books m) j₀)
    {N : ZFSet.{u}} (hθM : θ ∈ s.middle.carrier) (hθReg : IsRegularCardinalIn s.middle.carrier θ)
    (h1θ : aleph1In s.middle.carrier ∈ θ)
    (hEl : IsElemSubmodel (heredCardLtIn s.middle.carrier θ) N) (hj₀N : j₀ ∈ N)
    {G₀ : Set ZFSet.{u}} (hG₀ : IsGeneric (S.iters 0).poset G₀)
    {m : ℕ} {G : Set ZFSet.{u}}
    (hG_el : IsElemGeneric (S.iters m).poset N G)
    (hG_ext : ExtendsElem S 0 m N G₀ G) :
    ExtendsElem Sj 0 m N ((S.iters 0).projFilter ((S.iters 0).stage j₀ hj₀) G₀)
      { p | p ∈ G ∧ p ∈ ((S.iters m).stage j₀ hj₀).poset.P } := by
  have hpeq_0 := pair_stage_poset_eq_of_res (S.iters 0) (Sj.iters 0) hj₀ (hr 0)
  have hpeq_m := pair_stage_poset_eq_of_res (S.iters m) (Sj.iters m) hj₀ (hr m)
  have hsub := (S.iters m).ord.isTransitive j₀ hj₀
  have hle_j : ∀ {a b}, a ∈ ((S.iters m).stage j₀ hj₀).poset.P →
      b ∈ ((S.iters m).stage j₀ hj₀).poset.P →
      ((Sj.iters m).poset.Le a b ↔ (S.iters m).poset.Le a b) := fun {a b} ha hb ↦
    (show ∀ {P₁ P₂ : ForcingPoset s.middle.carrier}, P₁ = P₂ →
      ∀ {x y}, P₁.Le x y ↔ P₂.Le x y from by rintro _ _ rfl _ _; exact Iff.rfl) hpeq_m.symm
    |>.trans (pair_stage_le_iff (S.iters m) hj₀ ha hb)
  intro p hpP hpN
  have hpS : p ∈ ((S.iters 0).stage j₀ hj₀).poset.P := hpeq_0.symm ▸ hpP
  have hpFull : p ∈ (S.iters 0).poset.P := lift_stage_mem_P_wfl (S.iters 0) hj₀ hpS
  have hemb_eq : apply (Sj.emb 0 m).fn p = apply (S.emb 0 m).fn p :=
    (apply_emb_stage_eq (S := S) (Sj := Sj) hj₀ hk hr 0 m hpS).symm
  have hamp_j : apply (S.emb 0 m).fn p ∈ ((S.iters m).stage j₀ hj₀).poset.P :=
    hemb_eq ▸ (hpeq_m.symm ▸ stage_emb0_mem_P_wfl hpP)
  have hamp_full : apply (S.emb 0 m).fn p ∈ (S.iters m).poset.P :=
    lift_stage_mem_P_wfl (S.iters m) hj₀ hamp_j
  rw [pair_projFilter_mem_iff (S.iters 0) hG₀ hj₀ hpS]
  refine (hG_ext p hpFull hpN).trans ⟨?_, ?_⟩
  · rintro ⟨r, hrG, hrl⟩
    have hrFull : r ∈ (S.iters m).poset.P := (hG_el.subset r hrG).1
    have hπ := (S.iters m).hasProjection_cut ((S.iters m).stage j₀ hj₀) hsub
    let rc := apply (PairIter.cutGraph (S.iters m) ((S.iters m).stage j₀ hj₀)) r
    have hrcP : rc ∈ ((S.iters m).stage j₀ hj₀).poset.P := apply_mem_codomain hπ.func hrFull
    have hrcN : rc ∈ N := cut_mem_elem (S.iters m) hj₀ hθM hθReg h1θ hEl hj₀N
      hrFull (hG_el.subset r hrG).2
    have hrc_G : rc ∈ G := hG_el.upward hrG (lift_stage_mem_P_wfl (S.iters m) hj₀ hrcP) hrcN (by
      obtain ⟨ar, har, ur, hur, hre⟩ := ZFSet.mem_prod.mp hrFull
      simp only [rc, hre, PairIter.apply_cutGraph _ _ hsub har hur]
      exact pair_le_cut (S.iters m) hsub (TransitiveModel.trans (S.iters m).mem hj₀)
        ((S.iters m).ord.mem hj₀) har hur)
    have hamp_fix := cut_self_of_mem_stage_wfl (S.iters m) hj₀ hamp_j
    have hrc_le : (Sj.iters (0 + m)).poset.Le rc (apply (Sj.emb 0 m).fn p) := by
      rw [hemb_eq]
      have hmono := hπ.mono r hrFull _ hamp_full ((stage_le_0n_wfl (S := S)).mp hrl)
      rw [hamp_fix] at hmono
      exact (stage_le_0n_wfl (S := Sj)).mpr
        ((show ∀ {P₁ P₂ : ForcingPoset s.middle.carrier}, P₁ = P₂ →
          ∀ {x y}, P₁.Le x y ↔ P₂.Le x y from by rintro _ _ rfl _ _; exact Iff.rfl) hpeq_m
        |>.mp hmono)
    exact ⟨rc, ⟨hrc_G, hrcP⟩, hrc_le⟩
  · rintro ⟨r, ⟨hrG, hrP⟩, hrl⟩
    rw [hemb_eq] at hrl
    exact ⟨r, hrG, (stage_le_0n_wfl (S := S)).mpr
      ((hle_j hrP hamp_j).mp ((stage_le_0n_wfl (S := Sj)).mp hrl))⟩

/-- `ElemExtAt` conclusion without the trailing `ExtendsElem S 0 k` field, at
`n = 0, x = ∅`, requiring no `TowerRO S` at the limit cut `δ`. -/
private theorem elemExtAt_zero_no_ext_wfl (S : RemapStageData s c P_tag δ)
    {params : ZFSet.{u}} {gm : GoodCutModel s θ} (mp : ModelParams S params gm)
    (h0_mem_δ : (∅ : ZFSet.{u}) ∈ δ) (hlim : ∀ j ∈ δ, insert j j ∈ δ)
    (seq : ℕ → ZFSet.{u}) (hseq : ∀ m, seq m ∈ δ) (hcof : ∀ l ∈ δ, ∃ m, l ∈ seq m)
    (stm : ∀ m, IndExtState s c P_tag (seq m) θ)
    (hkinds : ∀ m, restrict S.kinds (seq m) = restrict (stm m).stage.kinds (seq m))
    (hres : ∀ m k, restrict (S.books k) (seq m) = restrict ((stm m).stage.books k) (seq m))
    (hpow_P0 : powersetIn s.middle.carrier (S.iters 0).poset.P ∈
      heredCardLtIn s.middle.carrier θ)
    (hmp_prev : ∀ m,
      ModelParams (stm m).stage (stm m).params gm ∧
      (∀ n, ((stm m).stage.emb 0 n).fn ∈ gm.middleSubmodel) ∧
      (∀ n, ∀ p ∈ ((stm m).stage.iters 0).poset.P, p ∈ gm.middleSubmodel →
        apply ((stm m).stage.emb 0 n).fn p ∈ gm.middleSubmodel))
    {G₀ : Set ZFSet.{u}} (hG₀ : IsGeneric (S.iters 0).poset G₀)
    {V₀ : ZFSet.{u}} (hind_δ : IndGenAt S gm G₀ hG₀ V₀)
    (hseq_N : ∀ m, seq m ∈ gm.middleSubmodel)
    (hV₀_ind : ∀ m, IndGenAt (stm m).stage gm
      ((S.iters 0).projFilter ((S.iters 0).stage (seq m) (hseq m)) G₀)
      (isGeneric_congr_poset
        (pair_stage_poset_eq_of_res (S.iters 0) ((stm m).stage.iters 0) (hseq m) (hres m 0))
        ((S.iters 0).projFilter_generic _
          ((S.iters 0).ord.isTransitive (seq m) (hseq m)) hG₀)) V₀)
    (hV₀_ext : ∀ m, ElemExtAt (stm m).stage gm
      ((S.iters 0).projFilter ((S.iters 0).stage (seq m) (hseq m)) G₀)
      (isGeneric_congr_poset
        (pair_stage_poset_eq_of_res (S.iters 0) ((stm m).stage.iters 0) (hseq m) (hres m 0))
        ((S.iters 0).projFilter_generic _
          ((S.iters 0).ord.isTransitive (seq m) (hseq m)) hG₀)) V₀)
    (hq_lift : ∀ (n k : ℕ) (q : ZFSet.{u}),
      q ∈ (S.iters (n + k)).poset.P → q ∈ gm.middleSubmodel →
      ∀ (x : ZFSet.{u}), x ∈ tuples s.middle.carrier c.X (zfNat n) →
      Distinct (zfNat n) x →
      CaptureVertices.Avoids (zfNat n) x gm.middleSubmodel →
      CaptureVertices.Avoids (zfNat n) x V₀ →
      ∀ (G_x : Set ZFSet.{u}),
        IsElemGeneric (S.iters n).poset gm.middleSubmodel G_x →
        MatchesBase S n gm.middleSubmodel x G_x →
        ExtendsElem S 0 n gm.middleSubmodel G₀ G_x →
        (∀ r ∈ G_x, (S.iters (n + k)).poset.Compat (apply (S.emb n k).fn r) q) →
        ∃ m : ℕ, ∀ (y : ZFSet.{u}),
          y ∈ tuples s.middle.carrier c.X (zfNat k) →
          Distinct (zfNat k) y →
          CaptureVertices.Avoids (zfNat k) y gm.middleSubmodel →
          CaptureVertices.Avoids (zfNat k) y V₀ →
          (∀ i ∈ zfNat n, ∀ j ∈ zfNat k, apply x i ≠ apply y j) →
          ∀ (G_xy : Set ZFSet.{u}),
            IsElemGeneric (S.iters (n + k)).poset gm.middleSubmodel G_xy →
            MatchesBase S (n + k) gm.middleSubmodel (concatTuple n k x y) G_xy →
            ExtendsElem S 0 (n + k) gm.middleSubmodel G₀ G_xy →
            apply (PairIter.cutGraph (S.iters (n + k))
              ((S.iters (n + k)).stage (seq m) (hseq m))) q ∈ G_xy →
            q ∈ G_xy)
    (k : ℕ) (q : ZFSet.{u}) (hqP : q ∈ (S.iters (0 + k)).poset.P) (hqN : q ∈ gm.middleSubmodel)
    (G_x : Set ZFSet.{u})
    (hGx_el : IsElemGeneric (S.iters 0).poset gm.middleSubmodel G_x)
    (hGx_mb : MatchesBase S 0 gm.middleSubmodel ∅ G_x)
    (hGx_ext : ExtendsElem S 0 0 gm.middleSubmodel G₀ G_x)
    (hcomp : ∀ r ∈ G_x, (S.iters (0 + k)).poset.Compat (apply (S.emb 0 k).fn r) q)
    (E₀ : ZFSet.{u}) (hE₀M : E₀ ∈ s.middle.carrier) (hE₀X : E₀ ⊆ c.X)
    (hE₀c : IsCountableIn s.middle.carrier E₀) :
    ∃ y ∈ tuples s.middle.carrier c.X (zfNat k),
      Distinct (zfNat k) y ∧ CaptureVertices.Avoids (zfNat k) y E₀ ∧
      CaptureVertices.Avoids (zfNat k) y gm.middleSubmodel ∧
      CaptureVertices.Avoids (zfNat k) y V₀ ∧
      ∃ G_xy : Set ZFSet.{u},
        IsElemGeneric (S.iters (0 + k)).poset gm.middleSubmodel G_xy ∧
        MatchesBase S (0 + k) gm.middleSubmodel (concatTuple 0 k ∅ y) G_xy ∧
        ExtendsElem S 0 (0 + k) gm.middleSubmodel G₀ G_xy ∧
        q ∈ G_xy := by
  let N := gm.middleSubmodel
  have hθM := s.ground_sub gm.theta_mem
  have hθReg := mp.theta_reg_M
  have h1θ := mp.aleph1_lt_theta
  have hEl := mp.elem.2.2
  have hXM : c.X ∈ s.middle.carrier := s.ground_sub c.mem_X
  have _ := h0_mem_δ; have _ := hlim; have _ := hcof
  have h0_tup : (∅ : ZFSet.{u}) ∈ tuples s.middle.carrier c.X (zfNat 0) :=
    (mem_tuples hXM (zfNat_mem_omega 0)).mpr
      ⟨ZFSet.empty_subset _, fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩
  have h0_d : Distinct (zfNat 0) ∅ := fun _ h ↦ (ZFSet.notMem_empty _ h).elim
  have h0_N : CaptureVertices.Avoids (zfNat 0) ∅ N := fun _ h ↦ (ZFSet.notMem_empty _ h).elim
  have h0_V : CaptureVertices.Avoids (zfNat 0) ∅ V₀ := fun _ h ↦ (ZFSet.notMem_empty _ h).elim
  obtain ⟨m, hq_from_cut⟩ :=
    hq_lift 0 k q hqP hqN ∅ h0_tup h0_d h0_N h0_V G_x hGx_el hGx_mb hGx_ext hcomp
  obtain ⟨mp_m, hEmb0_m, hemb_app_m⟩ := hmp_prev m
  have hpeq_0 := pair_stage_poset_eq_of_res (S.iters 0) ((stm m).stage.iters 0) (hseq m) (hres m 0)
  have hpeq_k := pair_stage_poset_eq_of_res (S.iters (0 + k)) ((stm m).stage.iters (0 + k))
    (hseq m) (hres m (0 + k))
  let G₀m := (S.iters 0).projFilter ((S.iters 0).stage (seq m) (hseq m)) G₀
  have hG₀m : IsGeneric ((stm m).stage.iters 0).poset G₀m :=
    isGeneric_congr_poset hpeq_0
      ((S.iters 0).projFilter_generic _ ((S.iters 0).ord.isTransitive (seq m) (hseq m)) hG₀)
  have hpow_m : powersetIn s.middle.carrier ((stm m).stage.iters 0).poset.P ∈
      heredCardLtIn s.middle.carrier θ := by
    refine subset_mem_heredCardLtIn_of_mem hθM hθReg.1
      (powersetIn_mem ((stm m).stage.iters 0).poset.P_mem) hpow_P0 fun z hz ↦ ?_
    obtain ⟨hzm, hzs⟩ := (mem_powersetIn ((stm m).stage.iters 0).poset.P_mem).mp hz
    exact (mem_powersetIn (S.iters 0).poset.P_mem).mpr
      ⟨hzm, fun p hp ↦ lift_stage_mem_P_wfl (S.iters 0) (hseq m) (hpeq_0.symm ▸ hzs hp)⟩
  let Gxm : Set ZFSet.{u} := { p | p ∈ G_x ∧ p ∈ ((S.iters 0).stage (seq m) (hseq m)).poset.P }
  have hGxm_res := restrict_elemGeneric_top (S.iters 0) (S.cccs 0) (hseq m)
    hθM hθReg h1θ hEl (hpeq_0 ▸ mp_m.iterP_mem 0) (hpeq_0 ▸ mp_m.iterLe_mem 0)
    (mp.iterP_mem 0) (mp.iterLe_mem 0) (hseq_N m) hGx_el
  have hGxm_el : IsElemGeneric ((stm m).stage.iters 0).poset N Gxm := hpeq_0 ▸ hGxm_res
  have hGxm_mb : MatchesBase (stm m).stage 0 N ∅ Gxm := fun a ha haN ↦
    (and_iff_left (ZFSet.pair_mem_prod.mpr ⟨ha, mem_pool.mpr (s.base.empty_valid (seq m))⟩)).trans
      (hGx_mb a ha haN)
  have hGxm_ext : ExtendsElem (stm m).stage 0 0 N G₀m Gxm :=
    restrict_extends_stage_wfl (hseq m) (stm m).stage (hkinds m) (hres m)
      hθM hθReg h1θ hEl (hseq_N m) hG₀ hGx_el hGx_ext
  obtain ⟨Gxm', hGxm'_m, hGxm'_el, hGxm'_mb, hGxm'_ext⟩ := hV₀_ind m 0 ∅ h0_tup h0_d h0_N h0_V
  have hGxm'_ext' : ExtendsElem (stm m).stage 0 0 N G₀m Gxm' :=
    fun p hpP hpN ↦ (hGxm'_ext p hpP hpN).trans
      (exists_congr fun w ↦ and_congr_right fun _ ↦ (stage_le_0n_wfl (S := (stm m).stage)).symm)
  have hGxm_eq : Gxm = Gxm' :=
    elemUnique_of_towerRO mp_m (stm m).towerRO hpow_m hEmb0_m hemb_app_m hG₀m
      h0_tup h0_d h0_N hGxm_el hGxm'_el hGxm_mb hGxm'_mb hGxm_ext hGxm'_ext'
  have hsub_m := (S.iters (0 + k)).ord.isTransitive (seq m) (hseq m)
  have hπnk := (S.iters (0 + k)).hasProjection_cut ((S.iters (0 + k)).stage (seq m) (hseq m)) hsub_m
  let qm := apply (PairIter.cutGraph (S.iters (0 + k)) ((S.iters (0 + k)).stage (seq m) (hseq m))) q
  have hqm_S : qm ∈ ((S.iters (0 + k)).stage (seq m) (hseq m)).poset.P :=
    apply_mem_codomain hπnk.func hqP
  have hqm_N : qm ∈ N := cut_mem_elem (S.iters (0 + k)) (hseq m) hθM hθReg h1θ hEl
    (hseq_N m) hqP hqN
  have hcomp_m : ∀ r ∈ Gxm, ((stm m).stage.iters (0 + k)).poset.Compat
      (apply ((stm m).stage.emb 0 k).fn r) qm := by
    intro r ⟨hrG, hrP⟩
    have hemb_rk : apply ((stm m).stage.emb 0 k).fn r = apply (S.emb 0 k).fn r :=
      (apply_emb_stage_eq (S := S) (Sj := (stm m).stage) (hseq m) (hkinds m) (hres m)
        0 k hrP).symm
    rw [hemb_rk]
    have h1 : apply (S.emb 0 k).fn r ∈ ((S.iters (0 + k)).stage (seq m) (hseq m)).poset.P :=
      hemb_rk ▸ (hpeq_k.symm ▸ ((stm m).stage.emb 0 k).apply_mem_P (hpeq_0 ▸ hrP))
    have hq_le_qm : (S.iters (0 + k)).poset.Le q qm := by
      obtain ⟨aq, haq, uq, huq, hqe⟩ := ZFSet.mem_prod.mp hqP
      simp only [qm, hqe, PairIter.apply_cutGraph _ _ hsub_m haq huq]
      exact pair_le_cut (S.iters (0 + k)) hsub_m
        (TransitiveModel.trans (S.iters (0 + k)).mem (hseq m))
        ((S.iters (0 + k)).ord.mem (hseq m)) haq huq
    obtain ⟨w, hwP, hwr, hwq⟩ := hcomp r hrG
    exact hpeq_k ▸ pair_stage_compat_of_compat (S.iters (0 + k)) (hseq m) h1 hqm_S
      ⟨w, hwP, hwr, hwq.trans hq_le_qm⟩
  obtain ⟨y, hy, hyd, hyE, hyN, hyV, hdisj, Gxym, _, hGxym_el, hGxym_mb, hGxym_ext, hqm_in, _⟩ :=
    hV₀_ext m 0 k qm (hpeq_k ▸ hqm_S) hqm_N ∅ h0_tup h0_d h0_N h0_V Gxm (hGxm_eq ▸ hGxm'_m)
      hGxm_el hGxm_mb hGxm_ext hcomp_m E₀ hE₀M hE₀X hE₀c
  have hy_concat : concatTuple 0 k ∅ y = y := by
    have hyf := (mem_tuples hXM (zfNat_mem_omega k)).mp hy
    have hcf : ZFSet.IsFunc (zfNat (0 + k)) c.X (concatTuple 0 k ∅ y) :=
      ⟨fun z hz ↦ by
        obtain ⟨i, rfl⟩ := mem_zfFinSeq_iff.mp hz
        refine ZFSet.pair_mem_prod.mpr ⟨index_mem i, ?_⟩
        rw [ite_eq_right (Nat.not_lt_zero _)]
        exact apply_mem_codomain hyf (index_mem ⟨i.val - 0, by omega⟩),
       fun i hi ↦ by
        obtain ⟨j, rfl⟩ := index_cases hi
        refine ⟨_, mem_zfFinSeq_iff.mpr ⟨j, rfl⟩, fun w hw ↦ ?_⟩
        obtain ⟨j', he⟩ := mem_zfFinSeq_iff.mp hw
        obtain ⟨hje, rfl⟩ := ZFSet.pair_inj.mp he
        rw [Fin.ext (zfNat_injective hje.symm)]⟩
    exact func_ext (by simpa only [Nat.zero_add] using hcf) hyf fun i hi ↦ by
      obtain ⟨j, rfl⟩ := index_cases hi
      have := tuple_apply (f := fun r : Fin (0 + k) ↦
        if r.val < 0 then apply ∅ (zfNat r.val) else apply y (zfNat (r.val - 0)))
        ⟨j.val, by omega⟩
      simpa only [concatTuple, Nat.not_lt_zero, ↓reduceIte, Nat.sub_zero] using this
  have hxy_mem : concatTuple 0 k ∅ y ∈ tuples s.middle.carrier c.X (zfNat (0 + k)) := by
    rw [hy_concat]; simpa only [Nat.zero_add] using hy
  have hxy_d : Distinct (zfNat (0 + k)) (concatTuple 0 k ∅ y) := by
    rw [hy_concat]; simpa only [Nat.zero_add] using hyd
  have hxy_N : CaptureVertices.Avoids (zfNat (0 + k)) (concatTuple 0 k ∅ y) N := by
    rw [hy_concat]; simpa only [Nat.zero_add] using hyN
  have hxy_V : CaptureVertices.Avoids (zfNat (0 + k)) (concatTuple 0 k ∅ y) V₀ := by
    rw [hy_concat]; simpa only [Nat.zero_add] using hyV
  obtain ⟨G_xy, _, hGxy_el, hGxy_mb, hGxy_ext⟩ :=
    hind_δ (0 + k) (concatTuple 0 k ∅ y) hxy_mem hxy_d hxy_N hxy_V
  have hGxy_ext' : ExtendsElem S 0 (0 + k) N G₀ G_xy :=
    fun p hpP hpN ↦ (hGxy_ext p hpP hpN).trans
      (exists_congr fun w ↦ and_congr_right fun _ ↦ (stage_le_0n_wfl (S := S)).symm)
  have hqm_Gxy : qm ∈ G_xy := by
    have hres_xy := restrict_elemGeneric_top (S.iters (0 + k)) (S.cccs (0 + k)) (hseq m)
      hθM hθReg h1θ hEl (hpeq_k ▸ mp_m.iterP_mem (0 + k)) (hpeq_k ▸ mp_m.iterLe_mem (0 + k))
      (mp.iterP_mem (0 + k)) (mp.iterLe_mem (0 + k)) (hseq_N m) hGxy_el
    let Gxym' : Set ZFSet.{u} :=
      { p | p ∈ G_xy ∧ p ∈ ((S.iters (0 + k)).stage (seq m) (hseq m)).poset.P }
    have hGxym'_el : IsElemGeneric ((stm m).stage.iters (0 + k)).poset N Gxym' := hpeq_k ▸ hres_xy
    have hGxym'_mb : MatchesBase (stm m).stage (0 + k) N (concatTuple 0 k ∅ y) Gxym' :=
      fun a ha haN ↦ (and_iff_left (ZFSet.pair_mem_prod.mpr
        ⟨ha, mem_pool.mpr (s.base.empty_valid (seq m))⟩)).trans (hGxy_mb a ha haN)
    have hGxym'_ext : ExtendsElem (stm m).stage 0 (0 + k) N G₀m Gxym' :=
      restrict_extends_stage_wfl (hseq m) (stm m).stage (hkinds m) (hres m)
        hθM hθReg h1θ hEl (hseq_N m) hG₀ hGxy_el hGxy_ext'
    have hEq := elemUnique_of_towerRO mp_m (stm m).towerRO hpow_m hEmb0_m hemb_app_m hG₀m
      hxy_mem hxy_d hxy_N hGxym'_el hGxym_el hGxym'_mb hGxym_mb hGxym'_ext hGxym_ext
    have hq_in : qm ∈ Gxym' := hEq ▸ hqm_in
    exact hq_in.1
  have hqGxy : q ∈ G_xy :=
    hq_from_cut y hy hyd hyN hyV hdisj G_xy hGxy_el hGxy_mb hGxy_ext' hqm_Gxy
  exact ⟨y, hy, hyd, hyE, hyN, hyV, G_xy, hGxy_el, hGxy_mb, hGxy_ext', hqGxy⟩

set_option linter.longDeclaration false in
/-- Proof of `TowerRO.code_nonpos_false` at `n = 0, k : ℕ` from a `CodeDecRel`
witness `(Hpos, Hneg) ∈ N` and the `ExtendsElem`-free `n = 0` extension
witness. -/
private theorem code_nonpos_false_zero_no_ext_wfl (S : RemapStageData s c P_tag δ)
    {params : ZFSet.{u}} {gm : GoodCutModel s θ} (mp : ModelParams S params gm)
    (h0N : (∅ : ZFSet.{u}) ∈ gm.middleSubmodel)
    {k : ℕ} {G₀ : Set ZFSet.{u}} (hG₀ : IsGeneric (roPoset (S.iters 0).poset) G₀)
    {V₀ : ZFSet.{u}}
    (hExt0 : ∀ (q : ZFSet.{u}), q ∈ (S.iters (0 + k)).poset.P → q ∈ gm.middleSubmodel →
      ∀ (G_x : Set ZFSet.{u}),
        IsElemGeneric (S.iters 0).poset gm.middleSubmodel G_x →
        MatchesBase S 0 gm.middleSubmodel ∅ G_x →
        ExtendsElem S 0 0 gm.middleSubmodel (roPreFilter (S.iters 0).poset G₀) G_x →
        (∀ r ∈ G_x, (S.iters (0 + k)).poset.Compat (apply (S.emb 0 k).fn r) q) →
        ∀ E₀ ∈ s.middle.carrier, E₀ ⊆ c.X → IsCountableIn s.middle.carrier E₀ →
        ∃ y ∈ tuples s.middle.carrier c.X (zfNat k),
          Distinct (zfNat k) y ∧ CaptureVertices.Avoids (zfNat k) y E₀ ∧
          CaptureVertices.Avoids (zfNat k) y gm.middleSubmodel ∧
          CaptureVertices.Avoids (zfNat k) y V₀ ∧
          ∃ G_xy : Set ZFSet.{u},
            IsElemGeneric (S.iters (0 + k)).poset gm.middleSubmodel G_xy ∧
            MatchesBase S (0 + k) gm.middleSubmodel (concatTuple 0 k ∅ y) G_xy ∧
            ExtendsElem S 0 (0 + k) gm.middleSubmodel (roPreFilter (S.iters 0).poset G₀) G_xy ∧
            q ∈ G_xy)
    {C B : ZFSet.{u}}
    (hEv : HasEval (s.middle.extend (roPoset (S.iters 0).poset) hG₀).carrier
      c.X (zfNat k) C B)
    (hnp : ¬ Positive (s.middle.extend (roPoset (S.iters 0).poset) hG₀).carrier
      c.X (zfNat k) B)
    {G₁ : Set ZFSet.{u}} (hG₁ : IsGeneric (roPoset (S.iters (0 + k)).poset) G₁)
    (hproj : projImage (roPoset (S.iters 0).poset) (roProjGraph (S.emb 0 k)) G₁ = G₀)
    {C_name p₀ Hpos Hneg E₀ α rk : ZFSet.{u}}
    (hCN : C_name ∈ gm.middleSubmodel) (hCName : IsName (S.iters 0).poset.P C_name)
    (hval_C : val (roPreFilter (S.iters 0).poset G₀) C_name = C)
    (hp₀G : p₀ ∈ roPreFilter (S.iters 0).poset G₀) (hp₀N : p₀ ∈ gm.middleSubmodel)
    (hEmb0N : (S.emb 0 k).fn ∈ gm.middleSubmodel)
    (hDec : CodeDecRel s c δ (S.emb 0 k) (0 + k)
      (niceOfCodeName (S.iters 0).poset (0 + k) C_name) p₀ Hpos Hneg)
    (hHposN : Hpos ∈ gm.middleSubmodel) (hHnegN : Hneg ∈ gm.middleSubmodel)
    (hEval_c : IsCodeEval (s.middle.extend (S.iters 0).poset (roPreFilter_generic hG₀).1).carrier
      (cantorRealsIn (s.middle.extend (S.iters 0).poset (roPreFilter_generic hG₀).1).carrier)
      (zfNat (0 + k)) C E₀ α rk)
    (hE₀m : E₀ ∈ (s.middle.extend (S.iters 0).poset (roPreFilter_generic hG₀).1).carrier)
    (hαm : α ∈ (s.middle.extend (S.iters 0).poset (roPreFilter_generic hG₀).1).carrier)
    (hrkm : rk ∈ (s.middle.extend (S.iters 0).poset (roPreFilter_generic hG₀).1).carrier)
    (hdom0 : ∅ ∈ dom E₀) (hC_sub : C ⊆ codeBase (zfNat (0 + k)))
    (hmem_tag_N : ∀ u ∈ C, u ∈ gm.middleSubmodel)
    (hsep_D₀ : ∀ u ∈ gm.middleSubmodel,
      ZFSet.sep (fun q ↦ (S.iters 0).poset.Le q p₀ ∧
        (ForcesInNice (S.iters 0).poset (niceOfCodeName (S.iters 0).poset (0 + k) C_name) q u ∨
         ∀ q' ∈ (S.iters 0).poset.P, (S.iters 0).poset.Le q' q →
           ¬ ForcesInNice (S.iters 0).poset
             (niceOfCodeName (S.iters 0).poset (0 + k) C_name) q' u) ∨
        ¬ (S.iters 0).poset.Compat q p₀) (S.iters 0).poset.P ∈ gm.middleSubmodel)
    (hsep_hit : ∀ t ∈ finSeqs ZFSet.omega.{u}, ∀ ep ∈ gm.middleSubmodel,
      ZFSet.sep (fun r ↦ ¬ (S.iters (0 + k)).poset.Compat r ep ∨
        ZFSet.pair t r ∈ Hpos ∨ ZFSet.pair t r ∈ Hneg) (S.iters (0 + k)).poset.P ∈
        gm.middleSubmodel)
    (hsep_wit : ∀ t ∈ finSeqs ZFSet.omega.{u}, ∀ w₀ ∈ gm.middleSubmodel,
      ZFSet.sep (fun q ↦ ¬ (S.iters (0 + k)).poset.Compat q w₀ ∨
        ∃ j ∈ ZFSet.omega.{u}, ZFSet.pair (snocSeq t j) q ∈ Hpos) (S.iters (0 + k)).poset.P ∈
        gm.middleSubmodel)
    (hfull_iff : ∀ (F₁ : Set ZFSet.{u}) (hF₁ : IsGeneric (S.iters (0 + k)).poset F₁),
      (S.emb 0 k).preimage F₁ = roPreFilter (S.iters 0).poset G₀ →
      (evalCodeOn (s.middle.extend (S.iters (0 + k)).poset hF₁).carrier k C
        (dropFirst 0 k (val (roFilter (S.iters (0 + k)).poset F₁) (iterZName S (0 + k)))) ↔
       ∃ r ∈ F₁, ZFSet.pair ∅ r ∈ Hpos))
    (hev : evalCodeOn (s.middle.extend (roPoset (S.iters (0 + k)).poset) hG₁).carrier k C
      (dropFirst 0 k (val G₁ (iterZName S (0 + k))))) : False := by
  let N := gm.middleSubmodel
  let P₀ := (S.iters 0).poset
  let Pₖ := (S.iters (0 + k)).poset
  let F₀ := roPreFilter P₀ G₀
  obtain ⟨hF₀, hF₀ro, hCE₀⟩ := roPreFilter_generic hG₀
  let F₁ := roPreFilter Pₖ G₁
  obtain ⟨hF₁, hF₁ro, hCE₁⟩ := roPreFilter_generic hG₁
  have hθM := s.ground_sub gm.theta_mem
  have hθReg := mp.theta_reg_M
  have h1θ := mp.aleph1_lt_theta
  have hωθ := omega_mem_of_aleph1_mem hθReg h1θ
  have hEl := mp.elem.2.2
  have hH := heredCardLtIn_isTransitive hθM hθReg.1
  have hpre : (S.emb 0 k).preimage F₁ = F₀ := by
    have h1 := roProjImage_eq_roFilter_preimage (S.emb 0 k) hG₁
    rw [hproj, ← hF₀ro] at h1
    have h2 := congrArg (roPreFilter P₀) h1
    rw [roPreFilter_roFilter_eq ((S.emb 0 k).preimage_isGeneric hF₁),
        roPreFilter_roFilter_eq hF₀] at h2
    exact h2.symm
  obtain ⟨D₀, hD₀m, hD₀X, hD₀c, hmiss⟩ :
      ∃ D₀ ∈ (s.middle.extend (roPoset P₀) hG₀).carrier, D₀ ⊆ c.X ∧
        IsCountableIn (s.middle.extend (roPoset P₀) hG₀).carrier D₀ ∧
        ∀ y ∈ tuples (s.middle.extend (roPoset P₀) hG₀).carrier c.X (zfNat k),
          Distinct (zfNat k) y → CaptureVertices.Avoids (zfNat k) y D₀ → y ∉ B := by
    by_contra hno; push Not at hno
    exact hnp fun D₀ hD₀m hD₀X hD₀c ↦ hno D₀ hD₀m hD₀X hD₀c
  have hXM : c.X ∈ s.middle.carrier := s.ground_sub c.mem_X
  obtain ⟨E₁, hE₁M, hD₀E₁, hE₁X, hE₁c⟩ :=
    hasCCC_cover_countable_subset (S.cccs 0) hF₀ hXM (hCE₀.symm ▸ hD₀m) hD₀X
      (by obtain ⟨f, hfm, hf⟩ := hD₀c; exact ⟨f, hCE₀.symm ▸ hfm, hf⟩)
  have hev_F₁ : evalCodeOn (s.middle.extend Pₖ hF₁).carrier k C
      (dropFirst 0 k (val (roFilter Pₖ F₁) (iterZName S (0 + k)))) := by
    rw [hF₁ro]
    exact (show ∀ {V₁ V₂ : Set ZFSet.{u}} [TransitiveModel V₁] [TransitiveModel V₂],
      V₁ = V₂ → ∀ z, evalCodeOn V₁ k C z ↔ evalCodeOn V₂ k C z from
        by rintro _ _ _ _ rfl _; exact Iff.rfl) hCE₁.symm _ |>.mp hev
  obtain ⟨r₀, hr₀F, hr₀P⟩ := (hfull_iff F₁ hF₁ hpre).mp hev_F₁
  let D_below := ZFSet.sep (fun r ↦ ¬ Pₖ.Compat r (apply (S.emb 0 k).fn p₀) ∨
      ZFSet.pair ∅ r ∈ Hpos ∨ ZFSet.pair ∅ r ∈ Hneg) Pₖ.P
  have hDbel_m : D_below ∈ s.middle.carrier := by
    have _ : (∅ : ZFSet.{u}) ∈ s.middle.carrier := empty_mem _
    have _ : Hpos ∈ s.middle.carrier := ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hHposN)).1
    have _ : Hneg ∈ s.middle.carrier := ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hHnegN)).1
    have _ : apply (S.emb 0 k).fn p₀ ∈ s.middle.carrier :=
      TransitiveModel.trans Pₖ.P_mem ((S.emb 0 k).apply_mem_P (hF₀.subset hp₀G))
    exact sep_mem_of_definable (by zfdef [compat_def Pₖ]) Pₖ.P_mem
  have hDbel_D : Pₖ.IsDense D_below := fun r hr ↦ by
    by_cases hc : Pₖ.Compat r (apply (S.emb 0 k).fn p₀)
    · obtain ⟨w, hw, hwr, hwp⟩ := hc
      obtain ⟨r', hr', hr'w, hor⟩ := hDec.dense_root w hw hwp
      exact ⟨r', ZFSet.mem_sep.mpr ⟨hr', .inr hor⟩, hr'w.trans hwr⟩
    · exact ⟨r, ZFSet.mem_sep.mpr ⟨hr, .inl hc⟩, Pₖ.le_refl r hr⟩
  have hep₀_N : apply (S.emb 0 k).fn p₀ ∈ N := by
    have hp₀P := hF₀.subset hp₀G
    have hfm := HThetaFormula.mem
      (HThetaTerm.pair hθM hθReg hωθ (HThetaTerm.var 1) (HThetaTerm.var 0)) (HThetaTerm.var 2)
    obtain ⟨y, hyN, hpy⟩ := elem_witness_of_HTheta hθM hθReg hωθ hEl hfm
      (l := [p₀, (S.emb 0 k).fn])
      (by intro w hw; rcases List.mem_cons.mp hw with rfl | hw
          · exact hp₀N
          · exact (List.mem_singleton.mp hw) ▸ hEmb0N)
      ⟨Pₖ.P, mp.iterP_mem (0 + k)⟩
      ⟨apply (S.emb 0 k).fn p₀,
        hH _ (hEl.1 (mp.iterP_mem (0 + k))) ((S.emb 0 k).apply_mem_P hp₀P),
        pair_apply_mem (isFunction_of_isFunc (S.emb 0 k).isFunc)
          ((dom_eq_of_isFunc (S.emb 0 k).isFunc).symm ▸ hp₀P)⟩
    exact (apply_eq_of_mem (isFunction_of_isFunc (S.emb 0 k).isFunc) hpy) ▸ hyN
  have hDbel_H := subset_mem_heredCardLtIn_of_mem hθM hθReg.1 hDbel_m (hEl.1 (mp.iterP_mem (0 + k)))
    ZFSet.sep_subset
  have hDbel_N : D_below ∈ N := by
    have hfm := HThetaFormula.all (HThetaFormula.iff
      (HThetaFormula.mem (HThetaTerm.var 0) (HThetaTerm.var 1))
      ((HThetaFormula.mem (HThetaTerm.var 0) (HThetaTerm.var 2)).and
        ((HThetaFormula.not (HThetaFormula.ex
          ((HThetaFormula.mem (HThetaTerm.var 0) (HThetaTerm.var 3)).and
            ((HThetaFormula.mem
                (HThetaTerm.pair hθM hθReg hωθ (HThetaTerm.var 0) (HThetaTerm.var 1))
                (HThetaTerm.var 4)).and
              (HThetaFormula.mem
                (HThetaTerm.pair hθM hθReg hωθ (HThetaTerm.var 0) (HThetaTerm.var 5))
                (HThetaTerm.var 4)))))).or
          ((HThetaFormula.mem
              (HThetaTerm.pair hθM hθReg hωθ (HThetaTerm.var 5) (HThetaTerm.var 0))
              (HThetaTerm.var 6)).or
            (HThetaFormula.mem
              (HThetaTerm.pair hθM hθReg hωθ (HThetaTerm.var 5) (HThetaTerm.var 0))
              (HThetaTerm.var 7))))))
    obtain ⟨D', hD'N, hD'R⟩ := elem_witness_of_HTheta hθM hθReg hωθ hEl hfm
      (l := [Pₖ.P, Pₖ.le, apply (S.emb 0 k).fn p₀, ∅, Hpos, Hneg])
      (by intro z hz; simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl | rfl | rfl | rfl | rfl
          · exact mp.iterP_mem (0 + k)
          · exact mp.iterLe_mem (0 + k)
          · exact hep₀_N
          · exact h0N
          · exact hHposN
          · exact hHnegN)
      ⟨Pₖ.P, mp.iterP_mem (0 + k)⟩
      ⟨D_below, hDbel_H, fun r _ ↦ by
        dsimp only [envCons, envOfList]; rw [ZFSet.mem_sep]
        refine and_congr_right fun _ ↦ or_congr_left (not_congr ?_)
        exact ⟨fun ⟨w, hw, h1, h2⟩ ↦ ⟨w, hH _ (hEl.1 (mp.iterP_mem (0 + k))) hw, hw, h1, h2⟩,
               fun ⟨w, _, hw, h1, h2⟩ ↦ ⟨w, hw, h1, h2⟩⟩⟩
    have hEq : D' = D_below := ZFSet.ext fun r ↦ by
      by_cases hr : r ∈ heredCardLtIn s.middle.carrier θ
      · have h := hD'R r hr; dsimp only [envCons, envOfList] at h
        rw [h, ZFSet.mem_sep]
        refine and_congr_right fun _ ↦ or_congr_left (not_congr ?_)
        exact ⟨fun ⟨w, _, hw, h1, h2⟩ ↦ ⟨w, hw, h1, h2⟩,
               fun ⟨w, hw, h1, h2⟩ ↦ ⟨w, hH _ (hEl.1 (mp.iterP_mem (0 + k))) hw, hw, h1, h2⟩⟩
      · exact ⟨fun h ↦ (hr (hH _ (hEl.1 hD'N) h)).elim,
          fun h ↦ (hr (hH _ hDbel_H h)).elim⟩
    exact hEq ▸ hD'N
  let G_empty : Set ZFSet.{u} := { p | p ∈ F₀ ∧ p ∈ N }
  have hGe_el : IsElemGeneric P₀ N G_empty :=
    elem_generic_inter hθM hθReg h1θ hEl (S.cccs 0)
      (mp.iterP_mem 0) (mp.iterLe_mem 0) (iter_one_mem_elem mp 0) hF₀
  have hGe_mb : MatchesBase S 0 N ∅ G_empty := by
    intro a ha haN
    refine iff_of_true ?_ (fun _ h ↦ (ZFSet.notMem_empty _ h).elim)
    have hp0_N : ZFSet.pair a ∅ ∈ N := elemSubmodel_pair_mem hθM hθReg hωθ hEl haN h0N
    refine ⟨?_, hp0_N⟩
    have ha_one : a = ∅ := by
      have haf := c.forest.mem_power.mp ha
      exact ZFSet.ext fun z ↦
        ⟨fun hz ↦ by
          obtain ⟨i, hi, _, _, rfl⟩ := ZFSet.mem_prod.mp (haf.1 hz)
          exact (ZFSet.notMem_empty i hi).elim,
         fun hz ↦ (ZFSet.notMem_empty z hz).elim⟩
    subst ha_one; exact hF₀.one_mem
  have hGe_ext : ExtendsElem S 0 0 N F₀ G_empty := fun p hpP hpN ↦ by
    rw [S.apply_emb_zero 0 hpP]
    exact ⟨fun hpF ↦ ⟨p, ⟨hpF, hpN⟩, P₀.le_refl p hpP⟩,
      fun ⟨w, hw, hwp⟩ ↦ hF₀.upward hw.1 hpP hwp⟩
  obtain ⟨r_hit, hr_hit_N, hr_hit_F, hr_hit_pos⟩ :
      ∃ r ∈ N, r ∈ F₁ ∧ ZFSet.pair ∅ r ∈ Hpos := by
    obtain ⟨A, hAN, hAsub, hAsubN, _, hAmax⟩ :=
      exists_elem_max_antichain_countable (S.cccs (0 + k)) hθM hθReg h1θ hEl
        (mp.iterP_mem (0 + k)) (mp.iterLe_mem (0 + k)) hDbel_N ZFSet.sep_subset hDbel_D
    let D_A := ZFSet.sep (fun w ↦ ∃ a ∈ A, Pₖ.Le w a) Pₖ.P
    have hDAm : D_A ∈ s.middle.carrier := by
      have _ : A ∈ s.middle.carrier := ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hAN)).1
      exact sep_mem_of_definable (by zfdef [CapturePatterns.le_def Pₖ]) Pₖ.P_mem
    obtain ⟨w, hwF, hwD⟩ := hF₁.meets_dense D_A hDAm fun u hu ↦ by
      obtain ⟨a, haA, z, hz, hzu, hza⟩ := hAmax.2 u hu
      exact ⟨z, ZFSet.mem_sep.mpr ⟨hz, a, haA, hza⟩, hzu⟩
    obtain ⟨_, a, haA, hwa⟩ := ZFSet.mem_sep.mp hwD
    have haP : a ∈ Pₖ.P := ZFSet.sep_subset (hAsub haA)
    have haF : a ∈ F₁ := hF₁.upward hwF haP hwa
    have haN : a ∈ N := hAsubN haA
    have hep₀_F : apply (S.emb 0 k).fn p₀ ∈ F₁ :=
      (show p₀ ∈ (S.emb 0 k).preimage F₁ from hpre.symm ▸ hp₀G).2
    rcases (ZFSet.mem_sep.mp (hAsub haA)).2 with hnc | hpos | hneg
    · obtain ⟨z, hzF, hza, hzp⟩ := hF₁.directed haF hep₀_F
      exact (hnc ⟨z, hF₁.subset hzF, hza, hzp⟩).elim
    · exact ⟨a, haN, haF, hpos⟩
    · exfalso
      obtain ⟨z, hzF, hza, hzr₀⟩ := hF₁.directed haF hr₀F
      exact hDec.disj (ZFSet.pair ∅ z)
        (hDec.pos_down ∅ r₀ z hr₀P (hF₁.subset hzF) hzr₀)
        (hDec.neg_down ∅ a z hneg (hF₁.subset hzF) hza)
  have hcomp_hit : ∀ p ∈ G_empty, Pₖ.Compat (apply (S.emb 0 k).fn p) r_hit := fun p hp ↦ by
    have hep : apply (S.emb 0 k).fn p ∈ F₁ := (hpre.symm ▸ hp.1).2
    obtain ⟨w, hwF, hwp, hwr⟩ := hF₁.directed hep hr_hit_F
    exact ⟨w, hF₁.subset hwF, hwp, hwr⟩
  obtain ⟨y, hy, hyd, hyE, hyN, _, G_y, hGy_el, hGy_mb, hGy_ext, hr_Gy⟩ :=
    hExt0 r_hit (hF₁.subset hr_hit_F) hr_hit_N G_empty hGe_el hGe_mb hGe_ext hcomp_hit
      E₁ hE₁M hE₁X hE₁c
  have hy_concat : concatTuple 0 k ∅ y = y := by
    have hyf := (mem_tuples hXM (zfNat_mem_omega k)).mp hy
    have hcf : ZFSet.IsFunc (zfNat (0 + k)) c.X (concatTuple 0 k ∅ y) :=
      ⟨fun z hz ↦ by
        obtain ⟨i, rfl⟩ := mem_zfFinSeq_iff.mp hz
        refine ZFSet.pair_mem_prod.mpr ⟨index_mem i, ?_⟩
        rw [ite_eq_right (Nat.not_lt_zero _)]
        exact apply_mem_codomain hyf (index_mem ⟨i.val - 0, by omega⟩),
       fun i hi ↦ by
        obtain ⟨j, rfl⟩ := index_cases hi
        refine ⟨_, mem_zfFinSeq_iff.mpr ⟨j, rfl⟩, fun w hw ↦ ?_⟩
        obtain ⟨j', he⟩ := mem_zfFinSeq_iff.mp hw
        obtain ⟨hje, rfl⟩ := ZFSet.pair_inj.mp he
        rw [Fin.ext (zfNat_injective hje.symm)]⟩
    exact func_ext (by simpa only [Nat.zero_add] using hcf) hyf fun i hi ↦ by
      obtain ⟨j, rfl⟩ := index_cases hi
      have := tuple_apply (f := fun r : Fin (0 + k) ↦
        if r.val < 0 then apply ∅ (zfNat r.val) else apply y (zfNat (r.val - 0)))
        ⟨j.val, by omega⟩
      simpa only [concatTuple, Nat.not_lt_zero, ↓reduceIte, Nat.sub_zero] using this
  have hGy_mb' : MatchesBase S (0 + k) N y G_y := by simpa only [hy_concat] using hGy_mb
  have hGy_ext' : ∀ p ∈ P₀.P, p ∈ N →
      (p ∈ F₀ ↔ ∃ w ∈ G_y, (S.iters (0 + k)).poset.Le w (apply (S.emb 0 k).fn p)) := by
    intro p hpP hpN
    have h1 := hGy_ext p hpP hpN
    have haux : ∀ {a b : ℕ} (_ : a = 0 + k) (_ : b = k),
        (p ∈ F₀ ↔ ∃ w ∈ G_y, (S.iters a).poset.Le w (apply (S.emb 0 b).fn p)) →
        (p ∈ F₀ ↔ ∃ w ∈ G_y, (S.iters (0 + k)).poset.Le w (apply (S.emb 0 k).fn p)) := by
      rintro _ _ rfl rfl h; exact h
    exact haux (Nat.zero_add (0 + k)) (Nat.zero_add k) h1
  have hEval_c' : IsCodeEval (s.middle.extend P₀ hF₀).carrier
      (cantorRealsIn (s.middle.extend P₀ hF₀).carrier)
      (zfNat (0 + k)) (val F₀ C_name) E₀ α rk := hval_C.symm ▸ hEval_c
  have hy_0k : y ∈ tuples s.middle.carrier c.X (zfNat (0 + k)) := by
    simpa only [Nat.zero_add] using hy
  obtain ⟨hpos_iff, _⟩ :=
    codeDec_sound_and_elem_iff mp (iter_one_mem_elem mp 0) h0N hF₀ hy_0k hGy_el hGy_mb' hGy_ext'
      hCN hCName hp₀G hDec hEval_c' (hval_C.symm ▸ hC_sub) (hval_C.symm ▸ hmem_tag_N)
      hsep_D₀ hsep_hit hsep_wit ∅ hdom0 ⟨r_hit, hr_Gy, .inl hr_hit_pos⟩
  have hy_in_E0 : y ∈ apply E₀ ∅ := hpos_iff.mpr ⟨r_hit, hr_Gy, hr_hit_pos⟩
  have hEv_E0 : HasEval (s.middle.extend P₀ hF₀).carrier
      (cantorRealsIn (s.middle.extend P₀ hF₀).carrier) (zfNat k) C (apply E₀ ∅) :=
    ⟨by simpa only [Nat.zero_add] using hC_sub, hEv.2.1, E₀, hE₀m, α, hαm,
      rk, hrkm, by simpa only [Nat.zero_add] using hEval_c, hdom0, rfl⟩
  have hy_in_B : y ∈ B := by
    have hX_F : c.X ∈ (s.middle.extend P₀ hF₀).carrier :=
      subset_genericExtension P₀ hF₀.one_mem hXM
    have hEv_B_X : HasEval (s.middle.extend P₀ hF₀).carrier c.X (zfNat k) C B :=
      (show ∀ {V₁ V₂ : Set ZFSet.{u}} [TransitiveModel V₁] [TransitiveModel V₂],
        V₁ = V₂ → HasEval V₁ c.X (zfNat k) C B → HasEval V₂ c.X (zfNat k) C B from
          by rintro _ _ _ _ rfl h; exact h) hCE₀.symm hEv
    have hEv_E0_X := hasEval_trace hX_F
      (fun z hz ↦ by
        obtain ⟨hzm, hzf⟩ := mem_cantorRealsIn.mp ((baseTowerLift s c).X_sub_cantor hz)
        exact mem_cantorRealsIn.mpr ⟨subset_genericExtension P₀ hF₀.one_mem hzm, hzf⟩) hEv_E0
    rw [HasEval.unique hEv_B_X hEv_E0_X]
    exact ZFSet.mem_inter.mpr ⟨hy_in_E0,
      (mem_tuples hX_F (zfNat_mem_omega k)).mpr ((mem_tuples hXM (zfNat_mem_omega k)).mp hy)⟩
  have hX_R : c.X ∈ (s.middle.extend (roPoset P₀) hG₀).carrier :=
    subset_genericExtension (roPoset P₀) hG₀.one_mem hXM
  have hy_tW : y ∈ tuples (s.middle.extend (roPoset P₀) hG₀).carrier c.X (zfNat k) :=
    (mem_tuples (V := (s.middle.extend (roPoset P₀) hG₀).carrier) hX_R (zfNat_mem_omega k)).mpr
      ((mem_tuples hXM (zfNat_mem_omega k)).mp hy)
  exact hmiss y hy_tW hyd (fun i hi hm ↦ hyE i hi (hD₀E₁ hm)) hy_in_B

/-! ### 2. `build_recChainInvariant_middle` (fixing `S.kinds ∈ s.ground` + `hstage_V0`) -/

/-- Corrected `RecChainInvariant` builder replacing `hgm_of_of_ground_params_auto`
with `hgm_of_middle_stage_limit` (no unprovable `S.kinds ∈ s.ground` premise)
and discharging `hstage_V0` unconditionally with `V₀ = ∅` via
`hstage_V0_empty_cf_omega` (and `hemb_appN` via `hemb_appN_of_emb_mem`). -/
@[nolint defsWithUnderscore]
def build_recChainInvariant_middle
    (T : WideThetaChoice s c)
    (S : RemapStageData s c P_tag δ) (params : ZFSet.{u})
    (hparams : params ∈ s.middle.carrier)
    (hδ_ord : δ.IsOrdinal) (hδ_sub : δ ⊆ s.base.κ)
    (h0_mem_δ : (∅ : ZFSet.{u}) ∈ δ)
    (hlim : ∀ j ∈ δ, insert j j ∈ δ)
    (seq : ℕ → ZFSet.{u}) (hseq : ∀ m, seq m ∈ δ)
    (hcof : ∀ l ∈ δ, ∃ m, l ∈ seq m)
    (hseq_in_N : ∀ gm : GoodCutModel s T.θ, ModelParams S params gm →
      ∃ seq_zf ∈ gm.middleSubmodel,
        ZFSet.IsFunc ZFSet.omega.{u} δ seq_zf ∧ ∀ m, apply seq_zf (zfNat m) = seq m)
    (stm : ∀ m, IndExtState s c P_tag (seq m) T.θ)
    (hkinds : ∀ m, restrict S.kinds (seq m) = restrict (stm m).stage.kinds (seq m))
    (hres : ∀ m k, restrict (S.books k) (seq m) = restrict ((stm m).stage.books k) (seq m))
    (hEmbN : ∀ gm : GoodCutModel s T.θ, ModelParams S params gm →
      ∀ n k, (S.emb n k).fn ∈ gm.middleSubmodel)
    (hprev_N : ∀ gm : GoodCutModel s T.θ, ModelParams S params gm →
      ∀ m, (stm m).stage.kinds ∈ gm.middleSubmodel ∧
        (∀ n, (stm m).stage.books n ∈ gm.middleSubmodel) ∧
        (stm m).params ∈ gm.middleSubmodel ∧
        (∀ a b, ((stm m).stage.emb a b).fn ∈ gm.middleSubmodel))
    (hMset : ∃ Mset ∈ s.middle.carrier, Mset ⊆ heredCardLtIn s.middle.carrier T.θ ∧
      IsCountableIn s.middle.carrier Mset ∧
      S.kinds ∈ Mset ∧ params ∈ Mset ∧ (∀ n, S.books n ∈ Mset) ∧
      (∀ n, (S.iters n).poset.P ∈ Mset ∧ (S.iters n).poset.le ∈ Mset ∧
        (extraZeroLift s c n).P ∈ Mset ∧ (extraZeroLift s c n).le ∈ Mset) ∧
      (∀ n k, (S.emb n k).fn ∈ Mset))
    (hcode_data : ∀ (G₀ : Set ZFSet.{u}) (hG₀ : IsGeneric (S.iters 0).poset G₀),
      ∀ r l B,
        B ∈ borel (s.middle.extend (S.iters 0).poset hG₀).carrier c.X (zfNat (r + l)) →
        ∃ (gm : GoodCutModel s T.θ) (_mp : ModelParams S params gm)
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
              (∀ t ∈ tuples (s.middle.extend (S.iters 0).poset hG₀).carrier c.X
                  (zfNat (m + l)),
                t ∈ pullbackSpec (s.middle.extend (S.iters 0).poset hG₀).carrier
                  c.X B r l m spec ↔ t ∈ apply E₀ ∅))
    (hsecloc : StageSecLocData S seq hseq)
    (hfusion : ChainFusionInvariant S params T.θ seq hseq) :
    RecChainInvariant T S params :=
  let hmp_full : ∀ gm : GoodCutModel s T.θ, ModelParams S params gm →
      ∀ m, ModelParams (stm m).stage (stm m).params gm ∧
        (∀ a b, ((stm m).stage.emb a b).fn ∈ gm.middleSubmodel) :=
    fun gm mp m ↦
      have hmN := seq_mem_N_wfl mp (hseq_in_N gm mp) m
      have hmM₀ : seq m ∈ gm.M₀ :=
        ord_mem_M₀_of_mem_middleSubmodel T gm (hδ_ord.mem (hseq m))
          (fun _ h ↦ hδ_sub (hδ_ord.isTransitive (seq m) (hseq m) h)) hmN
      let ⟨hkm, hbm, hpm, hEm⟩ := hprev_N gm mp m
      ⟨modelParams_of_restrict_stage mp (hseq m) hmM₀ hmN (stm m).stage (hres m) hkm hbm hpm,
        hEm⟩
  { hparams := hparams
    h0_mem_δ := h0_mem_δ
    hlim := hlim
    seq := seq
    hseq := hseq
    hcof := hcof
    hseq_in_N := hseq_in_N
    stm := stm
    hkinds := hkinds
    hres := hres
    hEmbN := hEmbN
    hemb_appN := fun gm mp n _ hp hpN ↦ hemb_appN_of_emb_mem mp (hEmbN gm mp 0 n) hp hpN
    hmp_prev := fun gm mp m ↦
      let ⟨mp_m, hEmb_m⟩ := hmp_full gm mp m
      ⟨mp_m, hEmb_m 0, fun n _ hp hpN ↦ hemb_appN_of_emb_mem mp_m (hEmb_m 0 n) hp hpN⟩
    hgm_of := hgm_of_middle_stage_limit T S params hδ_ord hδ_sub hMset
    hpos_ext_ext := fun G₀ hG₀ ↦
      hasPosExt_ext_of_nice_bundles (T.pow_P0_H S) G₀ hG₀ (hcode_data G₀ hG₀)
    hsec_cov := hsecloc.to_hsec_cov
    hloc_fam := hsecloc.loc_fam
    hshared := fun gm mp G₀ hG₀ ↦ by
      obtain ⟨V₀, hV₀m, hV₀X, hV₀c, hIG, hEE⟩ :=
        hstage_V0_empty_cf_omega T S params seq hseq stm hres hmp_full gm mp G₀ hG₀
      exact ⟨V₀, hV₀m, hV₀X, hV₀c, hIG, hEE,
        fun n x hx hxd hxN hxV G_seq hGel hGmb hGext A hAN hAs hAc hAm ↦
          hfusion.meet_ranks gm mp G₀ hG₀ V₀ stm hres n x hx hxd hxN hxV
            G_seq hGel hGmb hGext A hAN hAs hAc hAm,
        fun n k q hqP hqN x _ _ _ _ _ _ _ _ _ ↦ by
          obtain ⟨m, hm⟩ := hfusion.hq_lift mp hG₀ V₀ hqP hqN
          exact ⟨m, fun y hy hyd hyN hyV hdisj G_xy hGel hGmb hGext hcut ↦
            hm y hy hyd hyN hyV x hdisj G_xy hGel hGmb hGext hcut⟩⟩ }

/-! ### 3. `limit_cf_omega_no_fixedCounts` (eliminating false `FixedCounts`) -/

set_option linter.longDeclaration false in
/-- Complete `cf(δ) = ω` limit step on `IndExtState` that bypasses BOTH:
1. the unprovable `S.kinds ∈ s.ground` bug (via `hgm_of_middle_stage_limit`), AND
2. the mathematically false `FixedCounts s.middle.carrier W₀` premise of
   `IndExtState.limit_cf_omega_done`'s `hloc_fam` (calling
   `IndExtState.limit_cf_omega_full` directly with `hloc : LocalizesIn ...`), AND
3. `hstage_V0` (discharged unconditionally with `V₀ = ∅` via
   `hstage_V0_empty_cf_omega`) and `hemb_appN` (via `hemb_appN_of_emb_mem`). -/
@[nolint defsWithUnderscore]
def limit_cf_omega_no_fixedCounts
    (T : WideThetaChoice s c)
    (S : RemapStageData s c P_tag δ) (params : ZFSet.{u})
    (hparams : params ∈ s.middle.carrier)
    (hδ_ord : δ.IsOrdinal) (hδ_sub : δ ⊆ s.base.κ)
    (h0_mem_δ : (∅ : ZFSet.{u}) ∈ δ)
    (hlim : ∀ j ∈ δ, insert j j ∈ δ)
    (seq : ℕ → ZFSet.{u}) (hseq : ∀ m, seq m ∈ δ)
    (hcof : ∀ l ∈ δ, ∃ m, l ∈ seq m)
    (hseq_in_N : ∀ gm : GoodCutModel s T.θ, ModelParams S params gm →
      ∃ seq_zf ∈ gm.middleSubmodel,
        ZFSet.IsFunc ZFSet.omega.{u} δ seq_zf ∧ ∀ m, apply seq_zf (zfNat m) = seq m)
    (stm : ∀ m, IndExtState s c P_tag (seq m) T.θ)
    (hkinds : ∀ m, restrict S.kinds (seq m) = restrict (stm m).stage.kinds (seq m))
    (hres : ∀ m k, restrict (S.books k) (seq m) = restrict ((stm m).stage.books k) (seq m))
    (hEmbN : ∀ gm : GoodCutModel s T.θ, ModelParams S params gm →
      ∀ n k, (S.emb n k).fn ∈ gm.middleSubmodel)
    (hprev_N : ∀ gm : GoodCutModel s T.θ, ModelParams S params gm →
      ∀ m, (stm m).stage.kinds ∈ gm.middleSubmodel ∧
        (∀ n, (stm m).stage.books n ∈ gm.middleSubmodel) ∧
        (stm m).params ∈ gm.middleSubmodel ∧
        (∀ a b, ((stm m).stage.emb a b).fn ∈ gm.middleSubmodel))
    (hMset : ∃ Mset ∈ s.middle.carrier, Mset ⊆ heredCardLtIn s.middle.carrier T.θ ∧
      IsCountableIn s.middle.carrier Mset ∧
      S.kinds ∈ Mset ∧ params ∈ Mset ∧ (∀ n, S.books n ∈ Mset) ∧
      (∀ n, (S.iters n).poset.P ∈ Mset ∧ (S.iters n).poset.le ∈ Mset ∧
        (extraZeroLift s c n).P ∈ Mset ∧ (extraZeroLift s c n).le ∈ Mset) ∧
      (∀ n k, (S.emb n k).fn ∈ Mset))
    (hpos_ext_ext : ∀ (G₀ : Set ZFSet.{u}) (hG₀ : IsGeneric (S.iters 0).poset G₀),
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
                    (tuples (s.middle.extend (S.iters 0).poset hG₀).carrier c.X (zfNat l))))
    (hsec_cov : ∀ (G₀ : Set ZFSet.{u}) (hG₀ : IsGeneric (S.iters 0).poset G₀),
      ∃ J ∈ (s.middle.extend (S.iters 0).poset hG₀).carrier,
        IsCountableIn (s.middle.extend (S.iters 0).poset hG₀).carrier J ∧
        ∀ n ∈ ZFSet.omega.{u},
          ∀ A ∈ borel (s.middle.extend (S.iters 0).poset hG₀).carrier c.X (more n),
            ∃ Y : ZFSet.{u} → ZFSet.{u},
              (∀ k ∈ J, Y k ∈ (s.middle.extend (S.iters 0).poset hG₀).carrier) ∧
              Definable2 (s.middle.extend (S.iters 0).poset hG₀).carrier (fun k y ↦ y = Y k) ∧
              (∀ k ∈ J, Y k ⊆ c.X) ∧
              (∀ k ∈ J, IsCountableIn (s.middle.extend (S.iters 0).poset hG₀).carrier (Y k)) ∧
              ∀ t ∈ tuples (s.middle.extend (S.iters 0).poset hG₀).carrier c.X (more n),
                t ∈ A →
                ∃ k ∈ J, ∃ u ∈ A, Same n t u ∧
                  (apply u n ∈ Y k ∨ ∃ r ∈ n, apply u n = apply t r))
    (hloc : ∀ (G₀ : Set ZFSet.{u}) (hG₀ : IsGeneric (S.iters 0).poset G₀),
      LocalizesIn (widths s.middle.carrier) (Bound s.middle.carrier) s.middle.carrier
        (s.middle.extend (S.iters 0).poset hG₀).carrier)
    (hfusion : ChainFusionInvariant S params T.θ seq hseq) :
    IndExtState s c P_tag δ T.θ :=
  let hpow_P0 := T.pow_P0_H S
  let hP_H := T.iterP_mem_H S
  let h1θ := T.aleph1_lt
  let hθM := T.mem_middle
  let hθReg := T.reg_middle
  let hgm_of := hgm_of_middle_stage_limit T S params hδ_ord hδ_sub hMset
  let hemb_appN : ∀ gm : GoodCutModel s T.θ, ModelParams S params gm →
      ∀ n, ∀ p ∈ (S.iters 0).poset.P, p ∈ gm.middleSubmodel →
        apply (S.emb 0 n).fn p ∈ gm.middleSubmodel :=
    fun gm mp n _ hp hpN ↦ hemb_appN_of_emb_mem mp (hEmbN gm mp 0 n) hp hpN
  let hmp_full : ∀ gm : GoodCutModel s T.θ, ModelParams S params gm →
      ∀ m, ModelParams (stm m).stage (stm m).params gm ∧
        (∀ a b, ((stm m).stage.emb a b).fn ∈ gm.middleSubmodel) :=
    fun gm mp m ↦
      have hmN := seq_mem_N_wfl mp (hseq_in_N gm mp) m
      have hmM₀ : seq m ∈ gm.M₀ :=
        ord_mem_M₀_of_mem_middleSubmodel T gm (hδ_ord.mem (hseq m))
          (fun _ h ↦ hδ_sub (hδ_ord.isTransitive (seq m) (hseq m) h)) hmN
      let ⟨hkm, hbm, hpm, hEm⟩ := hprev_N gm mp m
      ⟨modelParams_of_restrict_stage mp (hseq m) hmM₀ hmN (stm m).stage (hres m) hkm hbm hpm,
        hEm⟩
  let hmp_prev : ∀ gm : GoodCutModel s T.θ, ModelParams S params gm →
      ∀ m, ModelParams (stm m).stage (stm m).params gm ∧
        (∀ n, ((stm m).stage.emb 0 n).fn ∈ gm.middleSubmodel) ∧
        (∀ n, ∀ p ∈ ((stm m).stage.iters 0).poset.P, p ∈ gm.middleSubmodel →
          apply ((stm m).stage.emb 0 n).fn p ∈ gm.middleSubmodel) :=
    fun gm mp m ↦
      let ⟨mp_m, hEmb_m⟩ := hmp_full gm mp m
      ⟨mp_m, hEmb_m 0, fun n _ hp hpN ↦ hemb_appN_of_emb_mem mp_m (hEmb_m 0 n) hp hpN⟩
  let hshared := fun gm mp G₀ hG₀ ↦ by
    obtain ⟨V₀, hV₀m, hV₀X, hV₀c, hIG, hEE⟩ :=
      hstage_V0_empty_cf_omega T S params seq hseq stm hres hmp_full gm mp G₀ hG₀
    exact ⟨V₀, hV₀m, hV₀X, hV₀c, hIG, hEE,
      fun n x hx hxd hxN hxV G_seq hGel hGmb hGext A hAN hAs hAc hAm ↦
        hfusion.meet_ranks gm mp G₀ hG₀ V₀ stm hres n x hx hxd hxN hxV
          G_seq hGel hGmb hGext A hAN hAs hAc hAm,
      fun n k q hqP hqN x _ _ _ _ _ _ _ _ _ ↦ by
        obtain ⟨m, hm⟩ := hfusion.hq_lift mp hG₀ V₀ hqP hqN
        exact ⟨m, fun y hy hyd hyN hyV hdisj G_xy hGel hGmb hGext hcut ↦
          hm y hy hyd hyN hyV x hdisj G_xy hGel hGmb hGext hcut⟩⟩
  let hread_tab := read_tab_limit_cf_omega S hlim seq hseq hcof
    (fun m ↦ (stm m).stage) (fun m ↦ (stm m).towerRO) hkinds hres
  let hpos_ext : ∀ (G₀ : Set ZFSet.{u}) (hG₀ : IsGeneric (S.iters 0).poset G₀),
      HasPosExt (s.middle.extend (S.iters 0).poset hG₀).carrier c.X :=
    fun G₀ hG₀ ↦ hasPosExt_limit_cf_omega S G₀ hG₀ (hpos_ext_ext G₀ hG₀)
  let hsec : ∀ (G₀ : Set ZFSet.{u}) (hG₀ : IsGeneric (S.iters 0).poset G₀),
      CaptureTraces.Sections (s.middle.extend (S.iters 0).poset hG₀).carrier c.X :=
    fun G₀ hG₀ ↦ by
      obtain ⟨J, hJ, hJc, hcov⟩ := hsec_cov G₀ hG₀
      exact sections_limit_cf_omega S hG₀ hJ hJc hcov
  let hmk_gm : ∀ (k : ℕ) {G₀ : Set ZFSet.{u}} (hG₀ : IsGeneric (roPoset (S.iters 0).poset) G₀)
      {C B : ZFSet.{u}},
      C ∈ (s.middle.extend (roPoset (S.iters 0).poset) hG₀).carrier →
      HasEval (s.middle.extend (roPoset (S.iters 0).poset) hG₀).carrier c.X (zfNat k) C B →
      ∃ (gm : GoodCutModel s T.θ) (mp : ModelParams S params gm),
        (∅ : ZFSet.{u}) ∈ gm.middleSubmodel ∧
        ∃ V₀ ∈ s.middle.carrier, V₀ ⊆ c.X ∧ IsCountableIn s.middle.carrier V₀ ∧
          (∀ m, IndGenAt (stm m).stage gm
            ((S.iters 0).projFilter ((S.iters 0).stage (seq m) (hseq m))
              (roPreFilter (S.iters 0).poset G₀))
            (isGeneric_congr_poset
              (pair_stage_poset_eq_of_res (S.iters 0) ((stm m).stage.iters 0) (hseq m) (hres m 0))
              ((S.iters 0).projFilter_generic _
                ((S.iters 0).ord.isTransitive (seq m) (hseq m)) (roPreFilter_generic hG₀).1)) V₀) ∧
          (∀ m, ElemExtAt (stm m).stage gm
            ((S.iters 0).projFilter ((S.iters 0).stage (seq m) (hseq m))
              (roPreFilter (S.iters 0).poset G₀))
            (isGeneric_congr_poset
              (pair_stage_poset_eq_of_res (S.iters 0) ((stm m).stage.iters 0) (hseq m) (hres m 0))
              ((S.iters 0).projFilter_generic _
                ((S.iters 0).ord.isTransitive (seq m) (hseq m)) (roPreFilter_generic hG₀).1)) V₀) ∧
          (∀ (n k' : ℕ) (q : ZFSet.{u}),
            q ∈ (S.iters (n + k')).poset.P → q ∈ gm.middleSubmodel →
            ∀ (x : ZFSet.{u}), x ∈ tuples s.middle.carrier c.X (zfNat n) →
            Distinct (zfNat n) x →
            CaptureVertices.Avoids (zfNat n) x gm.middleSubmodel →
            CaptureVertices.Avoids (zfNat n) x V₀ →
            ∀ (G_x : Set ZFSet.{u}),
              IsElemGeneric (S.iters n).poset gm.middleSubmodel G_x →
              MatchesBase S n gm.middleSubmodel x G_x →
              ExtendsElem S 0 n gm.middleSubmodel (roPreFilter (S.iters 0).poset G₀) G_x →
              (∀ r ∈ G_x, (S.iters (n + k')).poset.Compat (apply (S.emb n k').fn r) q) →
              ∃ m : ℕ, ∀ (y : ZFSet.{u}),
                y ∈ tuples s.middle.carrier c.X (zfNat k') →
                Distinct (zfNat k') y →
                CaptureVertices.Avoids (zfNat k') y gm.middleSubmodel →
                CaptureVertices.Avoids (zfNat k') y V₀ →
                (∀ i ∈ zfNat n, ∀ j ∈ zfNat k', apply x i ≠ apply y j) →
                ∀ (G_xy : Set ZFSet.{u}),
                  IsElemGeneric (S.iters (n + k')).poset gm.middleSubmodel G_xy →
                  MatchesBase S (n + k') gm.middleSubmodel (concatTuple n k' x y) G_xy →
                  ExtendsElem S 0 (n + k') gm.middleSubmodel
                    (roPreFilter (S.iters 0).poset G₀) G_xy →
                  apply (PairIter.cutGraph (S.iters (n + k'))
                    ((S.iters (n + k')).stage (seq m) (hseq m))) q ∈ G_xy →
                  q ∈ G_xy) ∧
          IndGenAt S gm (roPreFilter (S.iters 0).poset G₀) (roPreFilter_generic hG₀).1 V₀ ∧
          ∃ (C_name p₀ Hpos Hneg E₀ α rk : ZFSet.{u}),
            C_name ∈ gm.middleSubmodel ∧ IsName (S.iters 0).poset.P C_name ∧
            val (roPreFilter (S.iters 0).poset G₀) C_name = C ∧
            p₀ ∈ roPreFilter (S.iters 0).poset G₀ ∧ p₀ ∈ gm.middleSubmodel ∧
            (S.emb 0 k).fn ∈ gm.middleSubmodel ∧
            CodeDecRel s c δ (S.emb 0 k) (0 + k)
              (niceOfCodeName (S.iters 0).poset (0 + k) C_name) p₀ Hpos Hneg ∧
            Hpos ∈ gm.middleSubmodel ∧ Hneg ∈ gm.middleSubmodel ∧
            IsCodeEval (s.middle.extend (S.iters 0).poset (roPreFilter_generic hG₀).1).carrier
              (cantorRealsIn (s.middle.extend (S.iters 0).poset
                (roPreFilter_generic hG₀).1).carrier)
              (zfNat (0 + k)) C E₀ α rk ∧
            E₀ ∈ (s.middle.extend (S.iters 0).poset (roPreFilter_generic hG₀).1).carrier ∧
            α ∈ (s.middle.extend (S.iters 0).poset (roPreFilter_generic hG₀).1).carrier ∧
            rk ∈ (s.middle.extend (S.iters 0).poset (roPreFilter_generic hG₀).1).carrier ∧
            ∅ ∈ dom E₀ ∧ C ⊆ codeBase (zfNat (0 + k)) ∧
            (∀ u ∈ C, u ∈ gm.middleSubmodel) ∧
            (∀ u ∈ gm.middleSubmodel,
              ZFSet.sep (fun q ↦ (S.iters 0).poset.Le q p₀ ∧
                (ForcesInNice (S.iters 0).poset
                    (niceOfCodeName (S.iters 0).poset (0 + k) C_name) q u ∨
                 ∀ q' ∈ (S.iters 0).poset.P, (S.iters 0).poset.Le q' q →
                   ¬ ForcesInNice (S.iters 0).poset
                     (niceOfCodeName (S.iters 0).poset (0 + k) C_name) q' u) ∨
                ¬ (S.iters 0).poset.Compat q p₀) (S.iters 0).poset.P ∈ gm.middleSubmodel) ∧
            (∀ t ∈ finSeqs ZFSet.omega.{u}, ∀ ep ∈ gm.middleSubmodel,
              ZFSet.sep (fun r ↦ ¬ (S.iters (0 + k)).poset.Compat r ep ∨
                ZFSet.pair t r ∈ Hpos ∨ ZFSet.pair t r ∈ Hneg) (S.iters (0 + k)).poset.P ∈
                gm.middleSubmodel) ∧
            (∀ t ∈ finSeqs ZFSet.omega.{u}, ∀ w₀ ∈ gm.middleSubmodel,
              ZFSet.sep (fun q ↦ ¬ (S.iters (0 + k)).poset.Compat q w₀ ∨
                ∃ j ∈ ZFSet.omega.{u}, ZFSet.pair (snocSeq t j) q ∈ Hpos)
                (S.iters (0 + k)).poset.P ∈ gm.middleSubmodel) ∧
            (∀ (F₁ : Set ZFSet.{u}) (hF₁ : IsGeneric (S.iters (0 + k)).poset F₁),
              (S.emb 0 k).preimage F₁ = roPreFilter (S.iters 0).poset G₀ →
              (evalCodeOn (s.middle.extend (S.iters (0 + k)).poset hF₁).carrier k C
                (dropFirst 0 k (val (roFilter (S.iters (0 + k)).poset F₁)
                  (iterZName S (0 + k)))) ↔
               ∃ r ∈ F₁, ZFSet.pair ∅ r ∈ Hpos)) :=
      fun k {G₀} hG₀ {C B} hCm hEv ↦ by
    let P₀ := (S.iters 0).poset
    let F₀ := roPreFilter P₀ G₀
    have hF₀ := (roPreFilter_generic hG₀).1
    have hωθ := omega_mem_of_aleph1_mem hθReg h1θ
    have hH := heredCardLtIn_isTransitive hθM hθReg.1
    obtain ⟨C_nice, hCnm, _, _, p₀, hp₀F, Hpos, hHpos_m, Hneg, hHneg_m,
      E₀, α, rk, hC_rsub, hCname_is, hval_C, hDec, hce, hE₀m, hαm, hrkm, hdom0,
      hC_sub, hfull_iff⟩ := build_codeDec_bundle_zero S hG₀ hCm hEv
    let C_name := nameOfNice P₀.one (codeBase (zfNat (0 + k))) P₀.P C_nice
    have hcb_H := codeBase_mem_H_wpc hθM hθReg hωθ (0 + k)
    have hfs_H := finSeqs_mem_heredCardLtIn hθM hθReg hωθ
      (omega_mem_heredCardLtIn hθM hθReg.1 hωθ)
    have hCnice_H := subset_mem_heredCardLtIn_of_mem hθM hθReg.1 hCnm
      (prod_mem_heredCardLtIn hθM hθReg hωθ hcb_H (hP_H 0)) hC_rsub
    have hp₀_H := hH _ (hP_H 0) (hF₀.subset hp₀F)
    have hHpos_H := subset_mem_heredCardLtIn_of_mem hθM hθReg.1 hHpos_m
      (prod_mem_heredCardLtIn hθM hθReg hωθ hfs_H (hP_H (0 + k))) hDec.pos_sub
    have hHneg_H := subset_mem_heredCardLtIn_of_mem hθM hθReg.1 hHneg_m
      (prod_mem_heredCardLtIn hθM hθReg hωθ hfs_H (hP_H (0 + k))) hDec.neg_sub
    let extra : ZFSet.{u} := {C_nice, p₀, Hpos, Hneg}
    have hex_m : extra ∈ s.middle.carrier :=
      insert_mem hCnm (insert_mem (TransitiveModel.trans P₀.P_mem (hF₀.subset hp₀F))
        (upair_mem hHpos_m hHneg_m))
    have hex_H : extra ⊆ heredCardLtIn s.middle.carrier T.θ := fun z hz ↦ by
      rcases ZFSet.mem_insert_iff.mp hz with rfl | hz
      · exact hCnice_H
      · rcases ZFSet.mem_insert_iff.mp hz with rfl | hz
        · exact hp₀_H
        · rcases ZFSet.mem_insert_iff.mp hz with rfl | hz
          · exact hHpos_H
          · rw [ZFSet.mem_singleton.mp hz]; exact hHneg_H
    have hex_c : IsCountableIn s.middle.carrier extra :=
      isCountableIn_insert hCnm
        (insert_mem (TransitiveModel.trans P₀.P_mem (hF₀.subset hp₀F))
          (upair_mem hHpos_m hHneg_m))
        (isCountableIn_insert (TransitiveModel.trans P₀.P_mem (hF₀.subset hp₀F))
          (upair_mem hHpos_m hHneg_m)
          (isCountableIn_insert hHpos_m (singleton_mem hHneg_m) (isCountableIn_singleton hHneg_m)))
    obtain ⟨gm, mp, hEmbN_gm, hexN⟩ := hgm_of extra hex_m hex_H hex_c
    let N := gm.middleSubmodel
    have hEl := mp.elem.2.2
    have h0N : (∅ : ZFSet.{u}) ∈ N := empty_mem_N' mp
    have hωN := elemSubmodel_omega_mem hθM hθReg hωθ hEl ⟨∅, h0N⟩
    have h1_0N := iter_one_mem_elem mp 0
    have hcbN := codeBase_mem_N hθM hθReg hωθ hEl hωN (0 + k)
    have hCniceN : C_nice ∈ N := hexN (ZFSet.mem_insert _ _)
    have hp₀N : p₀ ∈ N := hexN (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert _ _))
    have hHposN : Hpos ∈ N :=
      hexN (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert _ _)))
    have hHnegN : Hneg ∈ N :=
      hexN (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _
        (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl))))
    have hCN := nameOfNice_mem_N hθM hθReg hωθ hEl h1_0N hcbN (mp.iterP_mem 0) hCniceN
    have hniceN := niceOfCodeName_mem_N hθM hθReg hωθ hEl (mp.iterP_mem 0) (mp.iterLe_mem 0)
      h1_0N hcbN hCN
    have hDec_nice := codeDecRel_of_nameOfNice_wpc S hCnm hC_rsub hDec
    have hmem_tag_N : ∀ u ∈ C, u ∈ N := fun u hu ↦
      elemSubmodel_countable_subset hθM hθReg hωθ hEl hcbN
        (codeBase_countable (zfNat_mem_omega (0 + k))) (hC_sub hu)
    obtain ⟨V₀, hV₀m, hV₀X, hV₀c, hV₀_ind, hV₀_ext, hmeet, hq_lift⟩ := hshared gm mp F₀ hF₀
    have hInd_at := indGenAt_limit_cf_omega S mp h0_mem_δ hlim seq hseq hcof
      (hseq_in_N gm mp) stm hkinds hres hpow_P0 (hemb_appN gm mp) (hmp_prev gm mp)
      hF₀ hV₀_ind hmeet
    exact ⟨gm, mp, h0N, V₀, hV₀m, hV₀X, hV₀c, hV₀_ind, hV₀_ext, hq_lift, hInd_at,
      C_name, p₀, Hpos, Hneg, E₀, α, rk, hCN, hCname_is, hval_C, hp₀F, hp₀N,
      hEmbN_gm 0 k, hDec_nice, hHposN, hHnegN, hce, hE₀m, hαm, hrkm, hdom0,
      hC_sub, hmem_tag_N,
      elem_sep_D₀_mem_N hθM hθReg hωθ hEl h0N (mp.iterP_mem 0) (mp.iterLe_mem 0) hp₀N hniceN,
      elem_sep_hit_mem_N hθM hθReg hωθ hEl h0N (mp.iterP_mem (0 + k)) (mp.iterLe_mem (0 + k))
        hHposN hHnegN,
      elem_sep_wit_mem_N hθM hθReg hωθ hEl h0N (mp.iterP_mem (0 + k)) (mp.iterLe_mem (0 + k))
        hHposN,
      hfull_iff⟩
  let hnp_zero := fun k G₀ hG₀ C B hCm hEv hnp G₁ hG₁ hproj ↦ by
    obtain ⟨gm, mp, h0N, V₀, _, _, _, hV₀_ind, hV₀_ext, hq_lift, hInd_at,
      C_name, p₀, Hpos, Hneg, E₀, α, rk, hCN, hCname_is, hval_C, hp₀F, hp₀N,
      hEmb0N, hDec_nice, hHposN, hHnegN, hce, hE₀m, hαm, hrkm, hdom0,
      hC_sub, hmem_tag_N, hsD, hsH, hsW, hfull_iff⟩ := hmk_gm k hG₀ hCm hEv
    have hExt0 := elemExtAt_zero_no_ext_wfl S mp h0_mem_δ hlim seq hseq hcof stm hkinds hres
      hpow_P0 (hmp_prev gm mp) (roPreFilter_generic hG₀).1 hInd_at
      (seq_mem_N_wfl mp (hseq_in_N gm mp)) hV₀_ind hV₀_ext hq_lift k
    exact code_nonpos_false_zero_no_ext_wfl S mp h0N hG₀ hExt0 hEv hnp hG₁ hproj
      hCN hCname_is hval_C hp₀F hp₀N hEmb0N hDec_nice hHposN hHnegN
      hce hE₀m hαm hrkm hdom0 hC_sub hmem_tag_N hsD hsH hsW hfull_iff
  let hpq_zero := fun k G₀ hG₀ C B hCm hEv hpos ↦ by
    obtain ⟨gm, mp, h0N, V₀, hV₀m, hV₀X, hV₀c, _, _, _, hInd_at,
      C_name, p₀, Hpos, Hneg, E₀, α, rk, hCN, hCname_is, hval_C, hp₀F, hp₀N,
      hEmb0N, hDec_nice, hHposN, hHnegN, hce, hE₀m, hαm, hrkm, hdom0,
      hC_sub, hmem_tag_N, hsD, hsH, hsW, hfull_iff⟩ := hmk_gm k hG₀ hCm hEv
    exact code_pos_mem_quotient_zero_of_codeDec S mp h0N hG₀ hV₀m hV₀X hV₀c hInd_at hEv hpos
      hCN hCname_is hval_C hp₀F hp₀N hEmb0N hDec_nice hHposN hHnegN
      hce hE₀m hαm hrkm hdom0 hC_sub hmem_tag_N hsD hsH hsW hfull_iff
  let hnonpos_pos : ∀ (n k : ℕ), 0 < k → ∀ (G₀ : Set ZFSet.{u})
      (hG₀ : IsGeneric (roPoset (S.iters n).poset) G₀) (C B : ZFSet.{u}),
      C ∈ (s.middle.extend (roPoset (S.iters n).poset) hG₀).carrier →
      HasEval (s.middle.extend (roPoset (S.iters n).poset) hG₀).carrier c.X (zfNat k) C B →
      ¬ Positive (s.middle.extend (roPoset (S.iters n).poset) hG₀).carrier c.X (zfNat k) B →
      ∀ (G₁ : Set ZFSet.{u}) (hG₁ : IsGeneric (roPoset (S.iters (n + k)).poset) G₁),
        projImage (roPoset (S.iters n).poset) (roProjGraph (S.emb n k)) G₁ = G₀ →
        ¬ evalCodeOn (s.middle.extend (roPoset (S.iters (n + k)).poset) hG₁).carrier k C
          (dropFirst n k (val G₁ (iterZName S (n + k)))) :=
    fun n k hk G₀ hG₀ C B hCm hEv hnp G₁ hG₁ hproj ↦ by
      cases n with
      | zero => exact hnp_zero k G₀ hG₀ C B hCm hEv hnp G₁ hG₁ hproj
      | succ n' =>
        exact code_nonpos_false_pos_of_zero S hread_tab hpos_ext hnp_zero hpq_zero
          (Nat.succ_pos n') hk hG₀ hCm hEv hnp hG₁ hproj
  let hpos_q_pos : ∀ (n k : ℕ), 0 < k → ∀ (G₀ : Set ZFSet.{u})
      (hG₀ : IsGeneric (roPoset (S.iters n).poset) G₀) (C B : ZFSet.{u}),
      C ∈ (s.middle.extend (roPoset (S.iters n).poset) hG₀).carrier →
      HasEval (s.middle.extend (roPoset (S.iters n).poset) hG₀).carrier c.X (zfNat k) C B →
      Positive (s.middle.extend (roPoset (S.iters n).poset) hG₀).carrier c.X (zfNat k) B →
      ∃ r ∈ quotientCarrier (roPoset (S.iters n).poset) (roPoset (S.iters (n + k)).poset)
          (roProjGraph (S.emb n k)) G₀,
        ∀ (G₁ : Set ZFSet.{u}) (hG₁ : IsGeneric (roPoset (S.iters (n + k)).poset) G₁),
          r ∈ G₁ →
          projImage (roPoset (S.iters n).poset) (roProjGraph (S.emb n k)) G₁ = G₀ →
          evalCodeOn (s.middle.extend (roPoset (S.iters (n + k)).poset) hG₁).carrier k C
            (dropFirst n k (val G₁ (iterZName S (n + k)))) :=
    fun n k hk G₀ hG₀ C B hCm hEv hpos ↦ by
      cases n with
      | zero => exact hpq_zero k G₀ hG₀ C B hCm hEv hpos
      | succ n' =>
        exact code_pos_mem_quotient_pos_of_zero S hread_tab hnp_zero hpq_zero
          (Nat.succ_pos n') hk hG₀ hCm hEv hpos
  IndExtState.limit_cf_omega_full S params hparams h0_mem_δ hlim seq hseq hcof
    hseq_in_N stm hkinds hres hpow_P0 hEmbN hemb_appN hmp_prev
    hnonpos_pos hpos_q_pos hpos_ext hsec hloc hshared

/-! ### 4. `LimitStepResult` and `mkConcreteWideStepPack` adapters -/

/-- Package `limit_cf_omega_no_fixedCounts` into `LimitStepResult prev`. -/
@[nolint defsWithUnderscore]
def limit_cf_omega_result (T : WideThetaChoice s c)
    {δ : ZFSet.{u}} (hδ_sub : δ ⊆ s.base.κ) (hδ_ord : δ.IsOrdinal)
    (hzero : (∅ : ZFSet.{u}) ∈ δ) (hlim : ∀ j ∈ δ, insert j j ∈ δ)
    (prev : ∀ j (_hj : j ∈ δ), IndExtState s c P_tag j T.θ)
    (S : RemapStageData s c P_tag δ) (params : ZFSet.{u})
    (hparams : params ∈ s.middle.carrier)
    (seq : ℕ → ZFSet.{u}) (hseq : ∀ m, seq m ∈ δ) (hcof : ∀ l ∈ δ, ∃ m, l ∈ seq m)
    (hseq_in_N : ∀ gm : GoodCutModel s T.θ, ModelParams S params gm →
      ∃ seq_zf ∈ gm.middleSubmodel,
        ZFSet.IsFunc ZFSet.omega.{u} δ seq_zf ∧ ∀ m, apply seq_zf (zfNat m) = seq m)
    (hkinds : ∀ j, ∀ hj : j ∈ δ, restrict S.kinds j = restrict (prev j hj).stage.kinds j)
    (hres : ∀ j, ∀ hj : j ∈ δ, ∀ m, restrict (S.books m) j = restrict ((prev j hj).stage.books m) j)
    (hEmbN : ∀ gm : GoodCutModel s T.θ, ModelParams S params gm →
      ∀ n k, (S.emb n k).fn ∈ gm.middleSubmodel)
    (hprev_N : ∀ gm : GoodCutModel s T.θ, ModelParams S params gm →
      ∀ m, (prev (seq m) (hseq m)).stage.kinds ∈ gm.middleSubmodel ∧
        (∀ n, (prev (seq m) (hseq m)).stage.books n ∈ gm.middleSubmodel) ∧
        (prev (seq m) (hseq m)).params ∈ gm.middleSubmodel ∧
        (∀ a b, ((prev (seq m) (hseq m)).stage.emb a b).fn ∈ gm.middleSubmodel))
    (hMset : ∃ Mset ∈ s.middle.carrier, Mset ⊆ heredCardLtIn s.middle.carrier T.θ ∧
      IsCountableIn s.middle.carrier Mset ∧
      S.kinds ∈ Mset ∧ params ∈ Mset ∧ (∀ n, S.books n ∈ Mset) ∧
      (∀ n, (S.iters n).poset.P ∈ Mset ∧ (S.iters n).poset.le ∈ Mset ∧
        (extraZeroLift s c n).P ∈ Mset ∧ (extraZeroLift s c n).le ∈ Mset) ∧
      (∀ n k, (S.emb n k).fn ∈ Mset))
    (hcode_data : ∀ (G₀ : Set ZFSet.{u}) (hG₀ : IsGeneric (S.iters 0).poset G₀),
      ∀ r l B,
        B ∈ borel (s.middle.extend (S.iters 0).poset hG₀).carrier c.X (zfNat (r + l)) →
        ∃ (gm : GoodCutModel s T.θ) (_mp : ModelParams S params gm)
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
              (∀ t ∈ tuples (s.middle.extend (S.iters 0).poset hG₀).carrier c.X
                  (zfNat (m + l)),
                t ∈ pullbackSpec (s.middle.extend (S.iters 0).poset hG₀).carrier
                  c.X B r l m spec ↔ t ∈ apply E₀ ∅))
    (hsec_cov : ∀ (G₀ : Set ZFSet.{u}) (hG₀ : IsGeneric (S.iters 0).poset G₀),
      ∃ J ∈ (s.middle.extend (S.iters 0).poset hG₀).carrier,
        IsCountableIn (s.middle.extend (S.iters 0).poset hG₀).carrier J ∧
        ∀ n ∈ ZFSet.omega.{u},
          ∀ A ∈ borel (s.middle.extend (S.iters 0).poset hG₀).carrier c.X (more n),
            ∃ Y : ZFSet.{u} → ZFSet.{u},
              (∀ k ∈ J, Y k ∈ (s.middle.extend (S.iters 0).poset hG₀).carrier) ∧
              Definable2 (s.middle.extend (S.iters 0).poset hG₀).carrier (fun k y ↦ y = Y k) ∧
              (∀ k ∈ J, Y k ⊆ c.X) ∧
              (∀ k ∈ J, IsCountableIn (s.middle.extend (S.iters 0).poset hG₀).carrier (Y k)) ∧
              ∀ t ∈ tuples (s.middle.extend (S.iters 0).poset hG₀).carrier c.X (more n),
                t ∈ A →
                ∃ k ∈ J, ∃ u ∈ A, Same n t u ∧
                  (apply u n ∈ Y k ∨ ∃ r ∈ n, apply u n = apply t r))
    (hloc : ∀ (G₀ : Set ZFSet.{u}) (hG₀ : IsGeneric (S.iters 0).poset G₀),
      LocalizesIn (widths s.middle.carrier) (Bound s.middle.carrier) s.middle.carrier
        (s.middle.extend (S.iters 0).poset hG₀).carrier)
    (hfusion : ChainFusionInvariant S params T.θ seq hseq) :
    LimitStepResult prev where
  state := limit_cf_omega_no_fixedCounts T S params hparams hδ_ord hδ_sub hzero hlim
    seq hseq hcof hseq_in_N (fun m ↦ prev (seq m) (hseq m))
    (fun m ↦ hkinds (seq m) (hseq m)) (fun m ↦ hres (seq m) (hseq m))
    hEmbN hprev_N hMset
    (fun G₀ hG₀ ↦ hasPosExt_ext_of_nice_bundles (T.pow_P0_H S) G₀ hG₀ (hcode_data G₀ hG₀))
    hsec_cov hloc hfusion
  hres_books := fun j hj n ↦ hres j hj n
  hres_kinds := fun j hj ↦ hkinds j hj

/-- Concrete `cf(δ) = ω` limit builder matching the exact `limit_cf_omega`
field shape of `WidePackConcrete.mkConcreteWideStepPack` (with NO
`FixedCounts s.middle.carrier W₀` premise, NO `S.kinds ∈ s.ground` premise,
and `hstage_V0` discharged unconditionally with `V₀ = ∅`). -/
@[nolint defsWithUnderscore]
def limit_cf_omega_concrete (T : WideThetaChoice s c)
    (hassemble : ∀ (δ : ZFSet.{u}) (_hδ_sub : δ ⊆ s.base.κ) (_hδ_ord : δ.IsOrdinal)
      (_hzero : (∅ : ZFSet.{u}) ∈ δ) (_hlim : ∀ j ∈ δ, insert j j ∈ δ)
      (_hZ : ∃ Z ∈ s.middle.carrier, Z ⊆ δ ∧ IsCountableIn s.middle.carrier Z ∧
        ∀ l ∈ δ, ∃ z ∈ Z, l ∈ z)
      (prev : ∀ j (_hj : j ∈ δ), IndExtState s c P_tag j T.θ),
      CoherentChain prev →
      Σ' (S : RemapStageData s c P_tag δ) (params : ZFSet.{u})
         (seq : ℕ → ZFSet.{u}) (hseq : ∀ m, seq m ∈ δ),
        params ∈ s.middle.carrier ∧
        (∀ l ∈ δ, ∃ m, l ∈ seq m) ∧
        (∀ gm : GoodCutModel s T.θ, ModelParams S params gm →
          ∃ seq_zf ∈ gm.middleSubmodel,
            ZFSet.IsFunc ZFSet.omega.{u} δ seq_zf ∧ ∀ m, apply seq_zf (zfNat m) = seq m) ∧
        (∀ j, ∀ hj : j ∈ δ, restrict S.kinds j = restrict (prev j hj).stage.kinds j) ∧
        (∀ j, ∀ hj : j ∈ δ, ∀ m,
          restrict (S.books m) j = restrict ((prev j hj).stage.books m) j) ∧
        (∀ gm : GoodCutModel s T.θ, ModelParams S params gm →
          ∀ n k, (S.emb n k).fn ∈ gm.middleSubmodel) ∧
        (∀ gm : GoodCutModel s T.θ, ModelParams S params gm →
          ∀ m, (prev (seq m) (hseq m)).stage.kinds ∈ gm.middleSubmodel ∧
            (∀ n, (prev (seq m) (hseq m)).stage.books n ∈ gm.middleSubmodel) ∧
            (prev (seq m) (hseq m)).params ∈ gm.middleSubmodel ∧
            (∀ a b, ((prev (seq m) (hseq m)).stage.emb a b).fn ∈ gm.middleSubmodel)) ∧
        (∃ Mset ∈ s.middle.carrier, Mset ⊆ heredCardLtIn s.middle.carrier T.θ ∧
          IsCountableIn s.middle.carrier Mset ∧
          S.kinds ∈ Mset ∧ params ∈ Mset ∧ (∀ n, S.books n ∈ Mset) ∧
          (∀ n, (S.iters n).poset.P ∈ Mset ∧ (S.iters n).poset.le ∈ Mset ∧
            (extraZeroLift s c n).P ∈ Mset ∧ (extraZeroLift s c n).le ∈ Mset) ∧
          (∀ n k, (S.emb n k).fn ∈ Mset)) ∧
        (∀ (G₀ : Set ZFSet.{u}) (hG₀ : IsGeneric (S.iters 0).poset G₀),
          ∀ r l B,
            B ∈ borel (s.middle.extend (S.iters 0).poset hG₀).carrier c.X (zfNat (r + l)) →
            ∃ (gm : GoodCutModel s T.θ) (_mp : ModelParams S params gm)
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
                  (∀ t ∈ tuples (s.middle.extend (S.iters 0).poset hG₀).carrier c.X
                      (zfNat (m + l)),
                    t ∈ pullbackSpec (s.middle.extend (S.iters 0).poset hG₀).carrier
                      c.X B r l m spec ↔ t ∈ apply E₀ ∅)) ∧
        (∀ (G₀ : Set ZFSet.{u}) (hG₀ : IsGeneric (S.iters 0).poset G₀),
          ∃ J ∈ (s.middle.extend (S.iters 0).poset hG₀).carrier,
            IsCountableIn (s.middle.extend (S.iters 0).poset hG₀).carrier J ∧
            ∀ n ∈ ZFSet.omega.{u},
              ∀ A ∈ borel (s.middle.extend (S.iters 0).poset hG₀).carrier c.X (more n),
                ∃ Y : ZFSet.{u} → ZFSet.{u},
                  (∀ k ∈ J, Y k ∈ (s.middle.extend (S.iters 0).poset hG₀).carrier) ∧
                  Definable2 (s.middle.extend (S.iters 0).poset hG₀).carrier (fun k y ↦ y = Y k) ∧
                  (∀ k ∈ J, Y k ⊆ c.X) ∧
                  (∀ k ∈ J, IsCountableIn (s.middle.extend (S.iters 0).poset hG₀).carrier (Y k)) ∧
                  ∀ t ∈ tuples (s.middle.extend (S.iters 0).poset hG₀).carrier c.X (more n),
                    t ∈ A →
                    ∃ k ∈ J, ∃ u ∈ A, Same n t u ∧
                      (apply u n ∈ Y k ∨ ∃ r ∈ n, apply u n = apply t r)) ∧
        (∀ (G₀ : Set ZFSet.{u}) (hG₀ : IsGeneric (S.iters 0).poset G₀),
          LocalizesIn (widths s.middle.carrier) (Bound s.middle.carrier) s.middle.carrier
            (s.middle.extend (S.iters 0).poset hG₀).carrier) ∧
        ChainFusionInvariant S params T.θ seq hseq) :
    ∀ (δ : ZFSet.{u}) (_hδ_sub : δ ⊆ s.base.κ) (_hδ_ord : δ.IsOrdinal)
      (_hzero : (∅ : ZFSet.{u}) ∈ δ) (_hlim : ∀ j ∈ δ, insert j j ∈ δ)
      (_hZ : ∃ Z ∈ s.middle.carrier, Z ⊆ δ ∧ IsCountableIn s.middle.carrier Z ∧
        ∀ l ∈ δ, ∃ z ∈ Z, l ∈ z)
      (prev : ∀ j (_hj : j ∈ δ), IndExtState s c P_tag j T.θ),
      CoherentChain prev → LimitStepResult prev :=
  fun δ hδ_sub hδ_ord hzero hlim hZ prev hcoh ↦
    let ⟨S, params, seq, hseq, hparams, hcof, hseq_in_N, hkinds, hres,
      hEmbN, hprev_N, hMset, hcode_data, hsec_cov, hloc, hfusion⟩ :=
      hassemble δ hδ_sub hδ_ord hzero hlim hZ prev hcoh
    limit_cf_omega_result T hδ_sub hδ_ord hzero hlim prev S params hparams
      seq hseq hcof hseq_in_N hkinds hres hEmbN hprev_N hMset hcode_data hsec_cov hloc hfusion

end TopologyByExample.Forcing.CaptureWideModels
