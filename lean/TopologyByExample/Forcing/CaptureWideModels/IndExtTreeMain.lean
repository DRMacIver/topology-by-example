/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.IndExtTreeCouple

/-!
# Statements 2 & 3 completion for Case 1 Souslin-tree (`S`) steps

Completes `coupleTreeFilter_isElemGeneric`, `coupleTreeFilter_extendsElem`,
`G₀'_elem_eq_couple`, `indGenAt_tree_step`, and `elemExtAt_tree_step` for a
Case 1 Souslin-tree (`S`) successor step `δ → insert δ δ` of
`RemapStageData.push_tree_remap`, preserving the forbidden vertex set
`V₀' = V₀`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CaptureVertices CaptureTraces CaptureStart CapturePatterns
open CaptureWide CaptureIteration CaptureIteration.Plan CaptureTheta CaptureBranch
open CreatureQSet TagPartition ZFFormula CaptureGuides

variable {s : WideSource.{u}} {c : Construction s.ground.carrier}
  {P_tag : TagPartition s.middle} {δ θ : ZFSet.{u}}

/-! ### 1. `coupleTreeFilter_isElemGeneric` -/

/-- Helper: `PairTest (S'.books n) δ a u e e` is reflexive. -/
private theorem pairTest_refl_tm {S : RemapStageData s c P_tag δ}
    {S' : RemapStageData s c P_tag (insert δ δ)} {U X : ℕ → ZFSet.{u}} {n : ℕ}
    (H : CaptureBranch.Table (normPoset (S.iters n).poset) (U n) (X n))
    (htest_iff : ∀ a ∈ (extraZeroLift s c n).P, ∀ u ∈ s.base.pool δ,
      ∀ e ∈ entries s.middle.carrier true, ∀ e' ∈ entries s.middle.carrier true,
      PairTest (S'.books n) δ a u e e' ↔
        ZFSet.pair (normElem (S.iters n).poset.one (ZFSet.pair a u)) (ZFSet.pair e e') ∈
          row s.middle.carrier (normPoset (S.iters n).poset).P
            (normPoset (S.iters n).poset).le (X n) true)
    {a u e : ZFSet.{u}} (ha : a ∈ (extraZeroLift s c n).P) (hu : u ∈ s.base.pool δ)
    (he : e ∈ entries s.middle.carrier true) :
    PairTest (S'.books n) δ a u e e :=
  (htest_iff a ha u hu e he e he).mpr
    ((H.row_iff (mem_normDom.mpr ⟨ZFSet.pair a u, ZFSet.pair_mem_prod.mpr ⟨ha, hu⟩, rfl⟩) he he).mpr
      fun _ _ _ _ h ↦ h)

/-- Helper: `node ∈ R` transfer along `down π α₁ α₂ k = l` for `G_x`. -/
private theorem forces_mem_up_gx {S : RemapStageData s c P_tag δ}
    {params : ZFSet.{u}} {gm : GoodCutModel s θ} (mp : ModelParams S params gm)
    {U X : ℕ → ZFSet.{u}} {n : ℕ}
    (H : ∀ m, CaptureBranch.Table (normPoset (S.iters m).poset) (U m) (X m))
    (horder_eq : ∀ m k, ∀ G, ∀ _hG : IsGeneric (S.iters (m + (k + 1))).poset G,
      val (normFilter (S.iters (m + (k + 1))).poset G) (U (m + (k + 1))) =
      val (normFilter (S.iters m).poset ((S.emb m (k + 1)).preimage G)) (U m))
    (hU0N : U 0 ∈ gm.middleSubmodel)
    {G₀ : Set ZFSet.{u}} (hG₀ : IsGeneric (S.iters 0).poset G₀)
    {G_x : Set ZFSet.{u}} (hGx : IsElemGeneric (S.iters n).poset gm.middleSubmodel G_x)
    (hExt : ExtendsElem S 0 n gm.middleSubmodel G₀ G_x)
    {r e α₁ l₁ γ m : ZFSet.{u}}
    (hr : r ∈ G_x) (he : e ∈ entries s.middle.carrier true)
    (hα₁ : α₁ ∈ aleph1In s.middle.carrier) (hα₁N : α₁ ∈ gm.middleSubmodel)
    (hl₁ : l₁ ∈ ZFSet.omega.{u})
    (hγ : γ ∈ aleph1In s.middle.carrier) (hγN : γ ∈ gm.middleSubmodel)
    (hm : m ∈ ZFSet.omega.{u}) (hle : α₁ ⊆ γ)
    (hd : down (apply (val (normFilter (S.iters 0).poset G₀) (U 0))
      (aleph1In s.middle.carrier)) γ α₁ m = l₁)
    (hfm : ForcesMem (normPoset (S.iters n).poset)
      (normElem (S.iters n).poset.one r)
      (check (normPoset (S.iters n).poset).one (ZFSet.pair α₁ l₁))
      (apply (X n) e)) :
    ∃ r' ∈ G_x, ForcesMem (normPoset (S.iters n).poset)
      (normElem (S.iters n).poset.one r')
      (check (normPoset (S.iters n).poset).one (ZFSet.pair γ m))
      (apply (X n) e) := by
  let P := (S.iters n).poset
  let PN := normPoset P
  let Ω := aleph1In s.middle.carrier
  obtain ⟨q_d, hq_dG, hf_d⟩ := elem_down_forced mp H horder_eq hU0N hG₀ hGx hExt
    hγ hγN hα₁ hα₁N hle hm hl₁ hd
  obtain ⟨r', hr'G, hr'r, hr'd⟩ := hGx.directed hr hq_dG
  have hr'P : r' ∈ P.P := (hGx.subset r' hr'G).1
  have hγM : γ ∈ s.middle.carrier := TransitiveModel.trans aleph1In_mem hγ
  have hmM : m ∈ s.middle.carrier := TransitiveModel.trans omega_mem hm
  have hα₁M : α₁ ∈ s.middle.carrier := TransitiveModel.trans aleph1In_mem hα₁
  have hl₁M : l₁ ∈ s.middle.carrier := TransitiveModel.trans omega_mem hl₁
  have hRM : apply (X n) e ∈ s.middle.carrier :=
    apply_mem (H n).mem (TransitiveModel.trans (entries_mem true) he)
  have hRN : IsName PN.P (apply (X n) e) := ((H n).name he).isName
  have hnr' : normElem P.one r' ∈ PN.P := mem_normDom.mpr ⟨r', hr'P, rfl⟩
  let ρ_d := envCons (check PN.one Ω) (envCons (U n) (envCons (check PN.one γ)
    (envCons (check PN.one α₁) (envCons (check PN.one m) (fun _ ↦ check PN.one l₁)))))
  have hρMd : ∀ i, ρ_d i ∈ s.middle.carrier := fun i ↦ by
    rcases i with _ | _ | _ | _ | _ | _
    · exact check_mem PN.one_mem aleph1In_mem
    · exact (H n).tree.mem
    · exact check_mem PN.one_mem hγM
    · exact check_mem PN.one_mem hα₁M
    · exact check_mem PN.one_mem hmM
    · exact check_mem PN.one_mem hl₁M
  have hρNd : ∀ i, IsName PN.P (ρ_d i) := fun i ↦ by
    rcases i with _ | _ | _ | _ | _ | _
    · exact isName_check PN.one_mem_P Ω
    · exact (H n).tree.isName
    · exact isName_check PN.one_mem_P γ
    · exact isName_check PN.one_mem_P α₁
    · exact isName_check PN.one_mem_P m
    · exact isName_check PN.one_mem_P l₁
  refine ⟨r', hr'G, ForcesMem.of_dense hnr' fun z hz hzr ↦ ?_⟩
  obtain ⟨t, ht, rfl⟩ := mem_normDom.mp hz
  have htr' : P.Le t r' := (normPoset_le ht hr'P).mp hzr
  obtain ⟨G, hG, htG⟩ := exists_generic s.middle P ht
  have hGn := normFilter_generic hG
  have hrG : normElem P.one r ∈ normFilter P G :=
    ⟨r, hG.upward htG (hGx.subset r hr).1 (htr'.trans hr'r), rfl⟩
  have hqdG : normElem P.one q_d ∈ normFilter P G :=
    ⟨q_d, hG.upward htG (hGx.subset q_d hq_dG).1 (htr'.trans hr'd), rfl⟩
  have hmem1 : ZFSet.pair α₁ l₁ ∈ val (normFilter P G) (apply (X n) e) := by
    have htr := truth_mem hGn (check_mem PN.one_mem (pair_mem hα₁M hl₁M)) hRM
      (isName_check PN.one_mem_P (ZFSet.pair α₁ l₁)) hRN
    rw [val_check hGn.one_mem] at htr; exact htr.mpr ⟨_, hrG, hfm⟩
  have hdown_G : down (apply (val (normFilter P G) (U n)) Ω) γ α₁ m = l₁ := by
    have hev := (D0F.truth_lemma hGn D0F.downRecordRel hρMd hρNd).mpr ⟨_, hqdG, hf_d⟩
    rw [D0F.eval_downRecordRel] at hev
    simp only [Function.comp_apply, ρ_d, envCons_zero, envCons_succ,
      val_check (one := PN.one) hGn.one_mem] at hev
    obtain ⟨π, hΩπ, g, hbg, hml⟩ := hev
    have hbg' : ZFSet.pair (ZFSet.pair γ α₁) g ∈ apply (val (normFilter P G) (U n)) Ω := by
      rw [apply, ZFSet.mem_sUnion]
      exact ⟨π, ZFSet.mem_sep.mpr ⟨mem_ran.mpr ⟨Ω, hΩπ⟩, hΩπ⟩, hbg⟩
    have hmem_g : ZFSet.pair m l₁ ∈
        apply (apply (val (normFilter P G) (U n)) Ω) (ZFSet.pair γ α₁) := by
      rw [apply, ZFSet.mem_sUnion]
      exact ⟨g, ZFSet.mem_sep.mpr ⟨mem_ran.mpr ⟨_, hbg'⟩, hbg'⟩, hml⟩
    exact apply_eq_of_mem (isFunction_of_isFunc
      (((H n).tree.system hGn).levels.func γ hγ α₁ hα₁ hle)) hmem_g
  obtain ⟨η, hη, ξ, hξ, he_eq⟩ := ZFSet.mem_prod.mp he
  have hReg : CaptureBranch.Region (aleph1In s.middle.carrier)
      (apply (val (normFilter P G) (U n)) (aleph1In s.middle.carrier))
      (val (normFilter P G) (apply (X n) e)) := by
    have h := (mem_regions ((H n).tree.system hGn).levels.indices).mp ((H n).valid hGn hη hξ).1
    rw [← he_eq] at h
    exact h.2.2
  have hmem2 := mem_region_up ((H n).tree.system hGn).levels hReg hα₁ hl₁ hγ hm hle hdown_G hmem1
  have htr2 := truth_mem hGn (check_mem PN.one_mem (pair_mem hγM hmM)) hRM
    (isName_check PN.one_mem_P (ZFSet.pair γ m)) hRN
  rw [val_check hGn.one_mem] at htr2
  obtain ⟨v, hvG, hvf⟩ := htr2.mp hmem2
  obtain ⟨w, hwG, hwt, hwv⟩ := hGn.directed ⟨t, htG, rfl⟩ hvG
  exact ⟨w, hGn.subset hwG, hwt, hvf.mono hwv⟩

set_option linter.longDeclaration false in
/-- `coupleTreeFilter` is an `N`-generic filter on `(S'.iters n).poset` whenever
`G_x` is an `N`-generic filter on `(S.iters n).poset` extending `G₀ ∩ N` and
`K` is a `CaptureBranch.order`-generic filter over `s.middle[G₀]`. -/
theorem coupleTreeFilter_isElemGeneric {S : RemapStageData s c P_tag δ}
    {S' : RemapStageData s c P_tag (insert δ δ)}
    {params : ZFSet.{u}} {gm : GoodCutModel s θ} (mp : ModelParams S params gm)
    (hδ : δ ∈ s.base.κ)
    (hres : ∀ n, restrict (S'.books n) δ = restrict (S.books n) δ)
    {U X : ℕ → ZFSet.{u}}
    (H : ∀ n, CaptureBranch.Table (normPoset (S.iters n).poset) (U n) (X n))
    (horder_eq : ∀ n k, ∀ G, ∀ _hG : IsGeneric (S.iters (n + (k + 1))).poset G,
      val (normFilter (S.iters (n + (k + 1))).poset G) (U (n + (k + 1))) =
      val (normFilter (S.iters n).poset ((S.emb n (k + 1)).preimage G)) (U n))
    (htest_iff : ∀ n, ∀ a ∈ (extraZeroLift s c n).P, ∀ u ∈ s.base.pool δ,
      ∀ e ∈ entries s.middle.carrier true, ∀ e' ∈ entries s.middle.carrier true,
      PairTest (S'.books n) δ a u e e' ↔
        ZFSet.pair (normElem (S.iters n).poset.one (ZFSet.pair a u)) (ZFSet.pair e e') ∈
          row s.middle.carrier (normPoset (S.iters n).poset).P
            (normPoset (S.iters n).poset).le (X n) true)
    (hccc' : ∀ n, HasCCC s.middle.carrier (S'.iters n).poset)
    (hUN : ∀ n, U n ∈ gm.middleSubmodel) (hXN : ∀ n, X n ∈ gm.middleSubmodel)
    (hiterP'N : ∀ n, (S'.iters n).poset.P ∈ gm.middleSubmodel)
    (hiterLe'N : ∀ n, (S'.iters n).poset.le ∈ gm.middleSubmodel)
    {G₀ : Set ZFSet.{u}} (hG₀ : IsGeneric (S.iters 0).poset G₀)
    {K : Set ZFSet.{u}}
    (hK : IsGeneric ((H 0).tree.poset (normFilter_generic hG₀)) K)
    {n : ℕ} {G_x : Set ZFSet.{u}}
    (hGx : IsElemGeneric (S.iters n).poset gm.middleSubmodel G_x)
    (hExt : ExtendsElem S 0 n gm.middleSubmodel G₀ G_x) :
    let Ω := aleph1In s.middle.carrier
    let π := apply (val (normFilter (S.iters 0).poset G₀) (U 0)) Ω
    IsElemGeneric (S'.iters n).poset gm.middleSubmodel
      (coupleTreeFilter S S' X n gm.middleSubmodel G_x (treeBranchNodes Ω π K)) := by
  intro Ω π
  let P := (S.iters n).poset
  let P' := (S'.iters n).poset
  let PN := normPoset P
  let N := gm.middleSubmodel
  let b_K := treeBranchNodes Ω π K
  let L := ((H 0).tree.system (normFilter_generic hG₀)).levels
  have hθM := s.ground_sub gm.theta_mem
  have hθReg := mp.theta_reg_M
  have h1θ := mp.aleph1_lt_theta
  have hωθ := omega_mem_of_aleph1_mem hθReg h1θ
  have hEl := mp.elem.2.2
  have h1θ_g : aleph1In s.ground.carrier ∈ θ := by
    have hfix := fixed_closed (chain_prep aleph2In_mem) s.generic
    rw [← hfix.aleph1]; exact h1θ
  have hδN : δ ∈ N := gm.M₀_subset_middleSubmodel h1θ_g mp.delta_mem
  have h0N := empty_mem_elem mp
  have hlt_eq : ∀ l ∈ δ, apply (S'.books n) l = apply (S.books n) l := fun l hl ↦ by
    have hm := pair_apply_mem (S.iters n).fn ((S.iters n).domain hl)
    have h2 : ZFSet.pair l (apply (S.books n) l) ∈ restrict (S'.books n) δ := by
      rw [hres n]; exact pair_mem_restrict.mpr ⟨hm, hl⟩
    exact apply_eq_of_mem (S'.iters n).fn (mem_restrict.mp h2).1
  refine ⟨fun p hp ↦ ⟨hp.1, hp.2.1⟩, ?_, ?_, ?_, ?_⟩
  · -- `one_mem`
    have h1_eq : P'.one = ZFSet.pair (extraZeroLift s c n).one ∅ := rfl
    have h1_eq0 : P.one = ZFSet.pair (extraZeroLift s c n).one ∅ := rfl
    have hre : restrict (∅ : ZFSet.{u}) δ = ∅ := by ext z; simp [mem_restrict]
    refine ⟨P'.one_mem_P, by rw [h1_eq, ← h1_eq0]; exact iter_one_mem_elem mp n,
      (extraZeroLift s c n).one, ∅, h1_eq,
      by rw [hre, ← h1_eq0]; exact hGx.one_mem,
      fun h ↦ by obtain ⟨y, hy⟩ := mem_dom.mp h; exact (ZFSet.notMem_empty _ hy).elim⟩
  · -- `upward`
    rintro p q ⟨hpP, -, a, u, rfl, hgx, hhit⟩ hqP hqN hle
    obtain ⟨b, _, v, _, rfl⟩ := ZFSet.mem_prod.mp hqP
    have h1 := (S'.iters n).le_iff.mp hle
    obtain ⟨hbN, hvN⟩ := elemSubmodel_pair_proj_mem hθM hθReg hEl hqN
    have hvrN := elemSubmodel_restrict_mem_h hθM hθReg hEl hvN hδN
    have hbrN := elemSubmodel_pair_mem hθM hθReg hωθ hEl hbN hvrN
    have hbrP : ZFSet.pair b (restrict v δ) ∈ P.P :=
      ZFSet.pair_mem_prod.mpr
        ⟨h1.2.2.1, mem_pool.mpr ((mem_pool.mp h1.2.2.2.1).cut (S.iters n).mem)⟩
    have hurP : restrict u δ ∈ s.base.pool δ :=
      mem_pool.mpr ((mem_pool.mp h1.2.1).cut (S.iters n).mem)
    have hle_res : P.Le (ZFSet.pair a (restrict u δ)) (ZFSet.pair b (restrict v δ)) := by
      refine (S.iters n).le_iff.mpr ⟨h1.1, hurP, h1.2.2.1,
        (ZFSet.pair_mem_prod.mp hbrP).2, h1.2.2.2.2.1,
        fun l hl ↦ ?_, fun l hl ↦ ?_⟩
      · obtain ⟨y, hy⟩ := mem_dom.mp hl
        obtain ⟨hyv, j, hj, v', he⟩ := mem_restrict.mp hy
        have hld : l ∈ δ := (ZFSet.pair_inj.mp he).1 ▸ hj
        obtain ⟨y', hy'⟩ := mem_dom.mp (h1.2.2.2.2.2.1 (mem_dom.mpr ⟨y, hyv⟩))
        exact mem_dom.mpr ⟨y', pair_mem_restrict.mpr ⟨hy', hld⟩⟩
      · obtain ⟨y, hy⟩ := mem_dom.mp hl
        obtain ⟨hyv, j, hj, v', he⟩ := mem_restrict.mp hy
        have hld : l ∈ δ := (ZFSet.pair_inj.mp he).1 ▸ hj
        have hlv : l ∈ dom v := mem_dom.mpr ⟨y, hyv⟩
        have hpt := h1.2.2.2.2.2.2 l hlv
        have hrl : restrict (restrict u δ) l = restrict u l := by
          ext z; simp only [mem_restrict]
          exact ⟨fun ⟨⟨h1, _⟩, j', hj', y', he'⟩ ↦ ⟨h1, j', hj', y', he'⟩,
            fun ⟨h1, j', hj', y', he'⟩ ↦
              ⟨⟨h1, j', (S.iters n).ord.isTransitive l hld hj', y', he'⟩, j', hj', y', he'⟩⟩
        have hal : apply (restrict u δ) l = apply u l :=
          apply_eq_of_mem (mem_pool.mp hurP).fn
            (pair_mem_restrict.mpr ⟨pair_apply_mem (mem_pool.mp h1.2.1).fn
              (h1.2.2.2.2.2.1 hlv), hld⟩)
        have hvl : apply (restrict v δ) l = apply v l :=
          apply_eq_of_mem (mem_pool.mp (ZFSet.pair_mem_prod.mp hbrP).2).fn
            (pair_mem_restrict.mpr ⟨pair_apply_mem (mem_pool.mp h1.2.2.2.1).fn hlv, hld⟩)
        rw [hrl, hal, hvl]; simpa only [PairTest, hlt_eq l hld] using hpt
    refine ⟨hqP, hqN, b, v, rfl, hGx.upward hgx hbrP hbrN hle_res, fun hδv ↦ ?_⟩
    have hδu : δ ∈ dom u := h1.2.2.2.2.2.1 hδv
    obtain ⟨node, hnb, hnN, r, hrG, hfm⟩ := hhit hδu
    obtain ⟨r₁, hr₁G, hr₁r, hr₁a⟩ := hGx.directed hrG hgx
    have hr₁P := (hGx.subset r₁ hr₁G).1
    have heu := (ZFSet.pair_mem_prod.mp ((mem_pool.mp h1.2.1).sub
      (pair_apply_mem (mem_pool.mp h1.2.1).fn hδu))).2
    have hev := (ZFSet.pair_mem_prod.mp ((mem_pool.mp h1.2.2.2.1).sub
      (pair_apply_mem (mem_pool.mp h1.2.2.2.1).fn hδv))).2
    have hpt := h1.2.2.2.2.2.2 δ hδv
    have hrow_a := (htest_iff n a h1.1 (restrict u δ) hurP (apply u δ) heu (apply v δ) hev).mp hpt
    have hnr₁ := mem_normDom (P := P) |>.mpr ⟨r₁, hr₁P, rfl⟩
    have hna := mem_normDom (P := P) |>.mpr ⟨ZFSet.pair a (restrict u δ),
      ZFSet.pair_mem_prod.mpr ⟨h1.1, hurP⟩, rfl⟩
    have hrow₁ := ((H n).row_iff hnr₁ heu hev).mpr fun G' hG' hm ↦
      ((H n).row_iff hna heu hev).mp hrow_a G' hG'
        (hG'.upward hm hna ((normPoset_le hr₁P (ZFSet.pair_mem_prod.mpr ⟨h1.1, hurP⟩)).mpr hr₁a))
    have hfm₁ := ForcesMem.mono hfm
      ((normPoset_le hr₁P (hGx.subset r hrG).1).mpr hr₁r)
    have hnodeM : node ∈ s.middle.carrier := by
      obtain ⟨_, α, hα, k, hk, rfl, -⟩ := hnb
      exact pair_mem (TransitiveModel.trans aleph1In_mem hα) (TransitiveModel.trans omega_mem hk)
    exact ⟨node, hnb, hnN, r₁, hr₁G, forces_mem_of_row (H n) hr₁P heu hev hnodeM hfm₁ hrow₁⟩
  · -- `directed`
    rintro p₁ p₂ ⟨hp₁P, hp₁N, a₁, u₁, rfl, hgx₁, hhit₁⟩ ⟨hp₂P, hp₂N, a₂, u₂, rfl, hgx₂, hhit₂⟩
    obtain ⟨ha₁, hu₁⟩ := ZFSet.pair_mem_prod.mp hp₁P
    obtain ⟨ha₂, hu₂⟩ := ZFSet.pair_mem_prod.mp hp₂P
    have hres_sub : ∀ {u}, u ∈ s.base.pool (insert δ δ) →
        δ ∉ dom u → restrict u δ = u := fun {u} hu hnd ↦ by
      ext z; constructor
      · intro hz; exact (mem_restrict.mp hz).1
      · intro hz
        obtain ⟨l, v, rfl⟩ := (mem_pool.mp hu).fn.1 z hz
        rcases ZFSet.mem_insert_iff.mp ((mem_pool.mp hu).bound (mem_dom.mpr ⟨v, hz⟩)) with rfl | h
        · exact (hnd (mem_dom.mpr ⟨v, hz⟩)).elim
        · exact pair_mem_restrict.mpr ⟨hz, h⟩
    by_cases h₁ : δ ∈ dom u₁ <;> by_cases h₂ : δ ∈ dom u₂
    · -- Both have `δ ∈ dom`: join branch nodes, intersect regions via `elem_entry_inter_in_gx`
      obtain ⟨node₁, hnb₁, hn₁N, r₁, hr₁G, hfm₁⟩ := hhit₁ h₁
      obtain ⟨node₂, hnb₂, hn₂N, r₂, hr₂G, hfm₂⟩ := hhit₂ h₂
      obtain ⟨α, hα, k, hk, hcαk, hdown_both⟩ := treeBranchNodes_common L hK hnb₁ hnb₂
      obtain ⟨_, α₁, hα₁, l₁, hl₁, rfl, hc₁⟩ := hnb₁
      obtain ⟨_, α₂, hα₂, l₂, hl₂, rfl, hc₂⟩ := hnb₂
      obtain ⟨hα₁α, hα₂α, hd₁, hd₂⟩ := hdown_both α₁ l₁ α₂ l₂ rfl rfl
      have ⟨hα₁N, hl₁N⟩ := elemSubmodel_pair_proj_mem hθM hθReg hEl hn₁N
      have ⟨hα₂N, hl₂N⟩ := elemSubmodel_pair_proj_mem hθM hθReg hEl hn₂N
      have he₁ := (ZFSet.pair_mem_prod.mp ((mem_pool.mp hu₁).sub
        (pair_apply_mem (mem_pool.mp hu₁).fn h₁))).2
      have he₂ := (ZFSet.pair_mem_prod.mp ((mem_pool.mp hu₂).sub
        (pair_apply_mem (mem_pool.mp hu₂).fn h₂))).2
      have ⟨_, hu₁N⟩ := elemSubmodel_pair_proj_mem hθM hθReg hEl hp₁N
      have ⟨_, hu₂N⟩ := elemSubmodel_pair_proj_mem hθM hθReg hEl hp₂N
      have he₁N := elemSubmodel_apply_mem_h hθM hθReg hEl hu₁N hδN
      have he₂N := elemSubmodel_apply_mem_h hθM hθReg hEl hu₂N hδN
      -- Pick the larger of `α₁, α₂` (already in `Ω ∩ N`!).
      have hmax : (α₁ ⊆ α₂ ∧ ∃ hnode : ZFSet.pair α₂ l₂ ∈ b_K,
          ZFSet.pair α₂ l₂ ∈ N ∧
          down π α₂ α₁ l₂ = l₁ ∧ down π α₂ α₂ l₂ = l₂) ∨
          (α₂ ⊆ α₁ ∧ ∃ hnode : ZFSet.pair α₁ l₁ ∈ b_K,
          ZFSet.pair α₁ l₁ ∈ N ∧
          down π α₁ α₁ l₁ = l₁ ∧ down π α₁ α₂ l₁ = l₂) := by
        rcases (isOrdinal_aleph1In.mem hα₁).mem_trichotomous (isOrdinal_aleph1In.mem hα₂) with
          hlt | heq | hgt
        · left
          have h12 : α₁ ⊆ α₂ := (isOrdinal_aleph1In.mem hα₂).isTransitive _ hlt
          refine ⟨h12, ⟨node_iff.mpr ⟨hα₂, hl₂⟩, α₂, hα₂, l₂, hl₂, rfl, hc₂⟩, hn₂N, ?_,
            L.refl α₂ hα₂ l₂ hl₂⟩
          rw [← hd₂, ← hd₁]; exact L.comp α hα α₂ hα₂ α₁ hα₁ h12 hα₂α k hk
        · left; subst heq
          have h12 : α₁ ⊆ α₁ := fun _ h ↦ h
          refine ⟨h12, ⟨node_iff.mpr ⟨hα₁, hl₂⟩, α₁, hα₁, l₂, hl₂, rfl, hc₂⟩, hn₂N, ?_,
            L.refl α₁ hα₁ l₂ hl₂⟩
          rw [← hd₂, ← hd₁]; exact L.comp α hα α₁ hα₁ α₁ hα₁ h12 hα₂α k hk
        · right
          have h21 : α₂ ⊆ α₁ := (isOrdinal_aleph1In.mem hα₁).isTransitive _ hgt
          refine ⟨h21, ⟨node_iff.mpr ⟨hα₁, hl₁⟩, α₁, hα₁, l₁, hl₁, rfl, hc₁⟩, hn₁N,
            L.refl α₁ hα₁ l₁ hl₁, ?_⟩
          rw [← hd₁, ← hd₂]; exact L.comp α hα α₁ hα₁ α₂ hα₂ h21 hα₁α k hk
      have hjoin : ∃ γ ∈ Ω, γ ∈ N ∧ ∃ m ∈ ZFSet.omega.{u},
          ZFSet.pair γ m ∈ b_K ∧ ZFSet.pair γ m ∈ N ∧
          α₁ ⊆ γ ∧ α₂ ⊆ γ ∧ down π γ α₁ m = l₁ ∧ down π γ α₂ m = l₂ := by
        rcases hmax with ⟨h12, hb, hn, d1, d2⟩ | ⟨h21, hb, hn, d1, d2⟩
        · exact ⟨α₂, hα₂, hα₂N, l₂, hl₂, hb, hn, h12, fun _ h ↦ h, d1, d2⟩
        · exact ⟨α₁, hα₁, hα₁N, l₁, hl₁, hb, hn, fun _ h ↦ h, h21, d1, d2⟩
      obtain ⟨γ, hγ, hγN, m, hm, hγmK, hγmN, h1γ, h2γ, hd1γ, hd2γ⟩ := hjoin
      obtain ⟨r₁', hr₁'G, hfm₁'⟩ := forces_mem_up_gx mp H horder_eq (hUN 0) hG₀ hGx hExt
        hr₁G he₁ hα₁ hα₁N hl₁ hγ hγN hm h1γ hd1γ hfm₁
      obtain ⟨r₂', hr₂'G, hfm₂'⟩ := forces_mem_up_gx mp H horder_eq (hUN 0) hG₀ hGx hExt
        hr₂G he₂ hα₂ hα₂N hl₂ hγ hγN hm h2γ hd2γ hfm₂
      have hγmM : ZFSet.pair γ m ∈ s.middle.carrier :=
        pair_mem (TransitiveModel.trans aleph1In_mem hγ) (TransitiveModel.trans omega_mem hm)
      obtain ⟨r'', hr''G, e₃, he₃, he₃N, hfm₃, hrow₁, hrow₂⟩ :=
        elem_entry_inter_in_gx mp (H n) (hXN n) hGx hr₁'G hr₂'G
          he₁ he₁N he₂ he₂N hγmM hγmN hfm₁' hfm₂'
      obtain ⟨q₀, hq₀G, hq₀1, hq₀2⟩ := hGx.directed hgx₁ hgx₂
      obtain ⟨r_fin, hrfG, hrfq, hrfr''⟩ := hGx.directed hq₀G hr''G
      obtain ⟨b, hb, v₀, hv₀, rfl⟩ := ZFSet.mem_prod.mp (hGx.subset r_fin hrfG).1
      have hrfN := (hGx.subset _ hrfG).2
      have ⟨hbN, hv₀N⟩ := elemSubmodel_pair_proj_mem hθM hθReg hEl hrfN
      have hpeN := elemSubmodel_pair_mem hθM hθReg hωθ hEl hδN he₃N
      have hinsN := elemSubmodel_insert_mem_h hθM hθReg hωθ hEl hpeN hv₀N
      have hfinN := elemSubmodel_pair_mem hθM hθReg hωθ hEl hbN hinsN
      have hfm_fin := ForcesMem.mono hfm₃
        ((normPoset_le (hGx.subset _ hrfG).1 (hGx.subset r'' hr''G).1).mpr hrfr'')
      have hrow_mono : ∀ {ea}, ea ∈ entries s.middle.carrier true →
          ZFSet.pair (normElem P.one r'') (ZFSet.pair e₃ ea) ∈
            row s.middle.carrier PN.P PN.le (X n) true →
          PairTest (S'.books n) δ b v₀ e₃ ea := fun {ea} hea hrow ↦
        (htest_iff n b hb v₀ hv₀ e₃ he₃ ea hea).mpr
          (((H n).row_iff (mem_normDom.mpr ⟨ZFSet.pair b v₀, (hGx.subset _ hrfG).1, rfl⟩)
            he₃ hea).mpr fun G' hG' hm' ↦
              ((H n).row_iff (mem_normDom.mpr ⟨r'', (hGx.subset r'' hr''G).1, rfl⟩)
                he₃ hea).mp hrow G' hG' (hG'.upward hm'
                (mem_normDom.mpr ⟨r'', (hGx.subset r'' hr''G).1, rfl⟩)
                ((normPoset_le (hGx.subset _ hrfG).1 (hGx.subset r'' hr''G).1).mpr hrfr'')))
      have hle1 := le_insert_of_pairTest_iet (S.iters n) (S'.iters n) hδ hlt_eq
        hb hv₀ ha₁ hu₁ he₃ (hrfq.trans hq₀1) (fun _ ↦ hrow_mono he₁ hrow₁)
      have hle2 := le_insert_of_pairTest_iet (S.iters n) (S'.iters n) hδ hlt_eq
        hb hv₀ ha₂ hu₂ he₃ (hrfq.trans hq₀2) (fun _ ↦ hrow_mono he₂ hrow₂)
      exact ⟨ZFSet.pair b (insert (ZFSet.pair δ e₃) v₀),
        ⟨hle1.mem_left, hfinN, b, insert (ZFSet.pair δ e₃) v₀, rfl,
          by rwa [restrict_insert_self_iet hv₀],
          fun _ ↦ ⟨ZFSet.pair γ m, hγmK, hγmN, ZFSet.pair b v₀, hrfG,
            by rwa [apply_insert_self_iet hv₀]⟩⟩, hle1, hle2⟩
    · -- Only `p₁` has `δ ∈ dom`
      obtain ⟨node₁, hnb₁, hn₁N, r₁, hr₁G, hfm₁⟩ := hhit₁ h₁
      obtain ⟨q₀, hq₀G, hq₀1, hq₀2⟩ := hGx.directed hgx₁ hgx₂
      obtain ⟨r_fin, hrfG, hrfq, hrfr₁⟩ := hGx.directed hq₀G hr₁G
      obtain ⟨b, hb, v₀, hv₀, rfl⟩ := ZFSet.mem_prod.mp (hGx.subset r_fin hrfG).1
      have ⟨hbN, hv₀N⟩ := elemSubmodel_pair_proj_mem hθM hθReg hEl (hGx.subset _ hrfG).2
      have ⟨_, hu₁N⟩ := elemSubmodel_pair_proj_mem hθM hθReg hEl hp₁N
      have he₁ := (ZFSet.pair_mem_prod.mp ((mem_pool.mp hu₁).sub
        (pair_apply_mem (mem_pool.mp hu₁).fn h₁))).2
      have he₁N := elemSubmodel_apply_mem_h hθM hθReg hEl hu₁N hδN
      have hinsN := elemSubmodel_insert_mem_h hθM hθReg hωθ hEl
        (elemSubmodel_pair_mem hθM hθReg hωθ hEl hδN he₁N) hv₀N
      have hfinN := elemSubmodel_pair_mem hθM hθReg hωθ hEl hbN hinsN
      have hle1 := le_insert_of_pairTest_iet (S.iters n) (S'.iters n) hδ hlt_eq hb hv₀ ha₁ hu₁
        he₁ (hrfq.trans hq₀1) (fun _ ↦ pairTest_refl_tm (H n) (htest_iff n) hb hv₀ he₁)
      have hle2 := le_insert_of_pairTest_iet (S.iters n) (S'.iters n) hδ hlt_eq
        hb hv₀ ha₂ hu₂ he₁ (hrfq.trans hq₀2) (fun h ↦ (h₂ h).elim)
      have hfm_fin := ForcesMem.mono hfm₁
        ((normPoset_le (hGx.subset _ hrfG).1 (hGx.subset r₁ hr₁G).1).mpr hrfr₁)
      exact ⟨ZFSet.pair b (insert (ZFSet.pair δ (apply u₁ δ)) v₀),
        ⟨hle1.mem_left, hfinN, b, insert (ZFSet.pair δ (apply u₁ δ)) v₀, rfl,
          by rwa [restrict_insert_self_iet hv₀],
          fun _ ↦ ⟨node₁, hnb₁, hn₁N, ZFSet.pair b v₀, hrfG,
            by rwa [apply_insert_self_iet hv₀]⟩⟩, hle1, hle2⟩
    · -- Only `p₂` has `δ ∈ dom`
      obtain ⟨node₂, hnb₂, hn₂N, r₂, hr₂G, hfm₂⟩ := hhit₂ h₂
      obtain ⟨q₀, hq₀G, hq₀1, hq₀2⟩ := hGx.directed hgx₁ hgx₂
      obtain ⟨r_fin, hrfG, hrfq, hrfr₂⟩ := hGx.directed hq₀G hr₂G
      obtain ⟨b, hb, v₀, hv₀, rfl⟩ := ZFSet.mem_prod.mp (hGx.subset r_fin hrfG).1
      have ⟨hbN, hv₀N⟩ := elemSubmodel_pair_proj_mem hθM hθReg hEl (hGx.subset _ hrfG).2
      have ⟨_, hu₂N⟩ := elemSubmodel_pair_proj_mem hθM hθReg hEl hp₂N
      have he₂ := (ZFSet.pair_mem_prod.mp ((mem_pool.mp hu₂).sub
        (pair_apply_mem (mem_pool.mp hu₂).fn h₂))).2
      have he₂N := elemSubmodel_apply_mem_h hθM hθReg hEl hu₂N hδN
      have hinsN := elemSubmodel_insert_mem_h hθM hθReg hωθ hEl
        (elemSubmodel_pair_mem hθM hθReg hωθ hEl hδN he₂N) hv₀N
      have hfinN := elemSubmodel_pair_mem hθM hθReg hωθ hEl hbN hinsN
      have hle1 := le_insert_of_pairTest_iet (S.iters n) (S'.iters n) hδ hlt_eq
        hb hv₀ ha₁ hu₁ he₂ (hrfq.trans hq₀1) (fun h ↦ (h₁ h).elim)
      have hle2 := le_insert_of_pairTest_iet (S.iters n) (S'.iters n) hδ hlt_eq hb hv₀ ha₂ hu₂
        he₂ (hrfq.trans hq₀2) (fun _ ↦ pairTest_refl_tm (H n) (htest_iff n) hb hv₀ he₂)
      have hfm_fin := ForcesMem.mono hfm₂
        ((normPoset_le (hGx.subset _ hrfG).1 (hGx.subset r₂ hr₂G).1).mpr hrfr₂)
      exact ⟨ZFSet.pair b (insert (ZFSet.pair δ (apply u₂ δ)) v₀),
        ⟨hle1.mem_left, hfinN, b, insert (ZFSet.pair δ (apply u₂ δ)) v₀, rfl,
          by rwa [restrict_insert_self_iet hv₀],
          fun _ ↦ ⟨node₂, hnb₂, hn₂N, ZFSet.pair b v₀, hrfG,
            by rwa [apply_insert_self_iet hv₀]⟩⟩, hle1, hle2⟩
    · -- Neither has `δ ∈ dom`
      obtain ⟨r_fin, hrfG, hr1, hr2⟩ := hGx.directed hgx₁ hgx₂
      obtain ⟨b, hb, v₀, hv₀, rfl⟩ := ZFSet.mem_prod.mp (hGx.subset r_fin hrfG).1
      have hv₀' : v₀ ∈ s.base.pool (insert δ δ) :=
        mem_pool.mpr ((mem_pool.mp hv₀).mono (fun _ h ↦ ZFSet.mem_insert_of_mem _ h))
      have hnd_v₀ : δ ∉ dom v₀ := fun h ↦ ZFSet.mem_irrefl δ ((mem_pool.mp hv₀).bound h)
      have hle_of_base : ∀ {a u}, a ∈ (extraZeroLift s c n).P →
          u ∈ s.base.pool (insert δ δ) → δ ∉ dom u →
          P.Le (ZFSet.pair b v₀) (ZFSet.pair a (restrict u δ)) →
          P'.Le (ZFSet.pair b v₀) (ZFSet.pair a u) := fun {a u} ha hu hnd hle ↦ by
        have ht := (S.iters n).le_iff.mp hle
        rw [hres_sub hu hnd] at ht
        refine (S'.iters n).le_iff.mpr ⟨hb, hv₀', ha, hu, ht.2.2.2.2.1, ht.2.2.2.2.2.1,
          fun l hl ↦ by
            have hld := (mem_pool.mp (mem_pool.mpr ((mem_pool.mp hu).cut (S.iters n).mem))).bound
              (by rw [← hres_sub hu hnd] at hl; exact hl)
            simpa only [PairTest, hlt_eq l hld] using ht.2.2.2.2.2.2 l hl⟩
      exact ⟨ZFSet.pair b v₀,
        ⟨ZFSet.pair_mem_prod.mpr ⟨hb, hv₀'⟩, (hGx.subset _ hrfG).2, b, v₀, rfl,
          by rwa [hres_sub hv₀' hnd_v₀], fun h ↦ (hnd_v₀ h).elim⟩,
        hle_of_base ha₁ hu₁ h₁ hr1, hle_of_base ha₂ hu₂ h₂ hr2⟩
  · -- `meets_dense`
    intro D hDN hDD
    let D' := D ∩ P'.P
    have hD'N : D' ∈ N := by
      have hHTrans := heredCardLtIn_isTransitive hθM hθReg.1
      have hDM : D ∈ s.middle.carrier := ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hDN)).1
      have hD'H : D' ∈ heredCardLtIn s.middle.carrier θ :=
        subset_mem_heredCardLtIn_of_mem hθM hθReg.1 (inter_mem hDM P'.P_mem)
          (hEl.1 (hiterP'N n)) (fun _ h ↦ (ZFSet.mem_inter.mp h).2)
      refine elemSubmodel_sep_mem hEl hHTrans (φ := .mem 0 1) (ρ := fun _ ↦ D)
        (fun _ ↦ hDN) (hiterP'N n) hD'H (fun _ h ↦ (ZFSet.mem_inter.mp h).2) fun z hz ↦ by
        simp only [D', ZFSet.mem_inter, realize_mem, envCons_zero, envCons_succ]
        exact ⟨fun h ↦ h.1, fun h ↦ ⟨h, hz⟩⟩
    have hD'D : P'.IsDense D' := fun p hp ↦ by
      obtain ⟨q, hqD, hqp⟩ := hDD p hp
      exact ⟨q, ZFSet.mem_inter.mpr ⟨hqD, hqp.mem_left⟩, hqp⟩
    obtain ⟨𝒜, h𝒜N, h𝒜D, -, h𝒜cnt, -, h𝒜max⟩ :=
      exists_elem_max_antichain_countable (hccc' n) hθM hθReg h1θ hEl
        (hiterP'N n) (hiterLe'N n) hD'N (fun _ h ↦ (ZFSet.mem_inter.mp h).2) hD'D
    have h𝒜sub : 𝒜 ⊆ P'.P := fun _ h ↦ (ZFSet.mem_inter.mp (h𝒜D h)).2
    obtain ⟨γ₀, hγ₀, hγ₀N, hbound⟩ :=
      exists_elem_from_bound mp (H n) (hUN n) (hXN n) h𝒜N h𝒜sub h𝒜cnt
    obtain ⟨l₀, hl₀, hnodeK⟩ := treeBranchNodes_exists_level L hK hγ₀
    obtain ⟨p, hp𝒜, hpc⟩ :=
      elem_dl_hit mp hδ hres (H n) (htest_iff n) (hUN n) (hXN n) hGx h𝒜N
        h𝒜sub h𝒜cnt h𝒜max hγ₀ hγ₀N hl₀ hnodeK hbound
    exact ⟨p, hpc, (ZFSet.mem_inter.mp (h𝒜D hp𝒜)).1⟩

end TopologyByExample.Forcing.CaptureWideModels
