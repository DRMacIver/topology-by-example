/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.IndExtBorelCone
public import TopologyByExample.Forcing.CaptureWideModels.IndExtFan
public import TopologyByExample.Forcing.CaptureWideModels.RemapStepBorel
public import TopologyByExample.Forcing.CaptureWideModels.PosExtPreserve
public import TopologyByExample.Forcing.CaptureBorelStep.Preserve

/-!
# Two-step decomposition and trace preservation for Case 2 (`C_l ↾ B`) steps

Provides:
1. `pair_borel_extension`: two-step decomposition
   `s.middle[G'] = s.middle[G][K]` where `K` is `(C_l ↾ B)^{s.middle[G]}`-generic.
2. `hasPosExt_borel_step`: code-based `HasPosExt` preservation across
   `C_l ↾ B` (using `HasPosExt` and `HasPosExt.pos_ext_swap` over `W`, with
   `evalCodeOn` on the generic `l`-tuple `z_g ∈ (2^ω)^l` rather than ground
   set membership!).
3. `sections_borel_step`: preservation of `CaptureTraces.Sections` across
   `C_l ↾ B` via `CaptureBorelStep.borel_step_sections` and ground reading.
4. `localizes_borel_step`: preservation of `LocalizesIn (widths M) (Bound M) M`
   across `C_l ↾ B` via Borel-map localization in `W₀` (from `extensions.md`
   lines 132–145) and finite-prefix adjustment.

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

/-! ### 1. Two-step decomposition `pair_borel_extension` -/

/-- Helper: `ev ∈ W` mapping every `e ∈ entries s.middle.carrier true` to
`val (normFilter (S.iters n).poset G) (apply (T n) e)`. -/
theorem exists_val_map_borel {S : RemapStageData s c P_tag δ}
    {X_b l : ZFSet.{u}} {B T : ℕ → ZFSet.{u}} {n : ℕ}
    (tbl : BorelTable (normPoset (S.iters n).poset) X_b l (B n) (T n))
    {G : Set ZFSet.{u}} (hG : IsGeneric (S.iters n).poset G) :
    let hGn := normFilter_generic hG
    let W := (s.middle.extend (normPoset (S.iters n).poset) hGn).carrier
    ∃ ev ∈ W, ZFSet.IsFunc (entries s.middle.carrier true) (tbl.cone.poset hGn).P ev ∧
      ∀ e ∈ entries s.middle.carrier true,
        apply ev e = val (normFilter (S.iters n).poset G) (apply (T n) e) := by
  intro hGn W
  let PN := normPoset (S.iters n).poset
  have hsub : s.middle.carrier ⊆ W := subset_genericExtension PN hGn.one_mem
  have hEm : entries s.middle.carrier true ∈ W := hsub (entries_mem true)
  have hQm : (tbl.cone.poset hGn).P ∈ W := (tbl.cone.poset hGn).P_mem
  have hDm : tuples s.middle.carrier X_b l ∈ W :=
    hsub (tuples_mem _ tbl.cone.hx _ (TransitiveModel.trans omega_mem tbl.cone.hl))
  have hTm : T n ∈ W := hsub tbl.mem
  have hGm : genericSet PN (normFilter (S.iters n).poset G) ∈ W :=
    genericSet_mem_genericExtension PN hGn.toIsFilter
  have h0m : (∅ : ZFSet.{u}) ∈ W := empty_mem W
  have hck : Definable2 W fun y x ↦ y = check ∅ x :=
    ((definable2_check (M := W) h0m).reindex (fun | 0 => 1 | _ => 0)).of_iff fun _ _ ↦ Iff.rfl
  have hcm : ∀ x ∈ W, check ∅ x ∈ W := fun _ hx ↦ check_mem h0m hx
  have hdef : Definable2 W fun e A ↦
      e ∈ entries s.middle.carrier true ∧ A ∈ (tbl.cone.poset hGn).P ∧
      ∀ x ∈ W, x ∈ A ↔ ∃ u ∈ genericSet PN (normFilter (S.iters n).poset G),
        ZFSet.pair (check ∅ x) u ∈ apply (T n) e := by
    zfdef [hck, hcm, def_app, app_mem]
  have hval_iff : ∀ e ∈ entries s.middle.carrier true, ∀ x,
      x ∈ val (normFilter (S.iters n).poset G) (apply (T n) e) ↔
        ∃ u ∈ genericSet PN (normFilter (S.iters n).poset G),
          ZFSet.pair (check ∅ x) u ∈ apply (T n) e := by
    intro e he x
    have h0 : (∅ : ZFSet.{u}) ∈ normFilter (S.iters n).poset G :=
      tbl.cone.top ▸ hGn.one_mem
    have hD_m := tuples_mem _ tbl.cone.hx _
      (TransitiveModel.trans omega_mem tbl.cone.hl)
    have hsub_c := ((mem_powersetIn (prod_mem (RandomGuess.checks_mem (empty_mem _) hD_m)
      PN.P_mem)).mp (tbl.in_checks he)).2
    constructor
    · intro hm
      obtain ⟨c', u, hcu, hug, hce⟩ := Forcing.mem_val.mp hm
      obtain ⟨t, _, rfl⟩ := RandomGuess.mem_checks.mp (ZFSet.pair_mem_prod.mp (hsub_c hcu)).1
      rw [val_check h0] at hce
      exact ⟨u, (mem_genericSet hGn.subset).mpr hug, hce ▸ hcu⟩
    · rintro ⟨u, hug, hcu⟩
      exact Forcing.mem_val.mpr ⟨check ∅ x, u, hcu, (mem_genericSet hGn.subset).mp hug,
        val_check h0 x⟩
  let ev := ZFSet.pairSep (fun e A ↦
      e ∈ entries s.middle.carrier true ∧ A ∈ (tbl.cone.poset hGn).P ∧
      ∀ x ∈ W, x ∈ A ↔ ∃ u ∈ genericSet PN (normFilter (S.iters n).poset G),
        ZFSet.pair (check ∅ x) u ∈ apply (T n) e)
    (entries s.middle.carrier true) (tbl.cone.poset hGn).P
  have hevm : ev ∈ W := pairSep_mem hdef hEm hQm
  have hevf : ZFSet.IsFunc (entries s.middle.carrier true) (tbl.cone.poset hGn).P ev := by
    refine ⟨Filling.pairSep_subset, fun e he ↦ ?_⟩
    have hAP := tbl.cond _ hGn he
    have hAW : val (normFilter (S.iters n).poset G) (apply (T n) e) ∈ W :=
      (tbl.name he).value hGn
    refine ⟨val (normFilter (S.iters n).poset G) (apply (T n) e),
      Filling.pair_mem_pairSep.mpr ⟨he, hAP, he, hAP, fun x _ ↦ hval_iff e he x⟩,
      fun A hA ↦ ZFSet.ext fun x ↦ ?_⟩
    obtain ⟨_, hAP', _, _, hiff⟩ := Filling.pair_mem_pairSep.mp hA
    have hAW' : A ∈ W := TransitiveModel.trans hQm hAP'
    by_cases hx : x ∈ W
    · exact (hiff x hx).trans (hval_iff e he x).symm
    · exact ⟨fun h ↦ (hx (TransitiveModel.trans hAW' h)).elim,
        fun h ↦ (hx (TransitiveModel.trans hAW h)).elim⟩
  exact ⟨ev, hevm, hevf, fun e he ↦ apply_eq_of_mem (isFunction_of_isFunc hevf)
    (Filling.pair_mem_pairSep.mpr ⟨he, tbl.cond _ hGn he, he, tbl.cond _ hGn he,
      fun x _ ↦ hval_iff e he x⟩)⟩

/-- Helper: `val G (apply T e₁) ⊆ val G (apply T e₂)` from `PairTest`. -/
theorem borel_sub_of_pairTest {S : RemapStageData s c P_tag δ}
    {S' : RemapStageData s c P_tag (insert δ δ)}
    {X_b l : ZFSet.{u}} {B T : ℕ → ZFSet.{u}}
    (tbl : ∀ n, BorelTable (normPoset (S.iters n).poset) X_b l (B n) (T n))
    (htest_iff : ∀ n, ∀ a ∈ (extraZeroLift s c n).P, ∀ u ∈ s.base.pool δ,
      ∀ e ∈ entries s.middle.carrier true, ∀ e' ∈ entries s.middle.carrier true,
      PairTest (S'.books n) δ a u e e' ↔
        ZFSet.pair (normElem (S.iters n).poset.one (ZFSet.pair a u)) (ZFSet.pair e e') ∈
          row s.middle.carrier (normPoset (S.iters n).poset).P
            (normPoset (S.iters n).poset).le (T n) true)
    (n : ℕ) {G : Set ZFSet.{u}} (hG : IsGeneric (S.iters n).poset G)
    {a u e e' : ZFSet.{u}} (ha : a ∈ (extraZeroLift s c n).P) (hu : u ∈ s.base.pool δ)
    (he : e ∈ entries s.middle.carrier true) (he' : e' ∈ entries s.middle.carrier true)
    (hpG : ZFSet.pair a u ∈ G) (hpt : PairTest (S'.books n) δ a u e e') :
    val (normFilter (S.iters n).poset G) (apply (T n) e) ⊆
      val (normFilter (S.iters n).poset G) (apply (T n) e') :=
  ((tbl n).row_iff (mem_normDom.mpr ⟨_, hG.subset hpG, rfl⟩) he he').mp
    ((htest_iff n a ha u hu e he e' he').mp hpt) _ (normFilter_generic hG) ⟨_, hpG, rfl⟩

/-- Helper: `Forces` formula for density of a `PN`-name `τ` inside `((tbl n).cone.poset)`. -/
private def borelDenseFormula : ZFFormula :=
  -- `∀ A ∈ ρ 0, ∃ A' ∈ ρ 1, A' ∈ ρ 0 ∧ A' ⊆ A` (`0=Q.P, 1=τ`).
  .all (.imp (.mem 0 1) (.ex (.and (.mem 0 3) (.and (.mem 0 2)
    (.all (.imp (.mem 0 1) (.mem 0 2)))))))

private theorem realize_borelDenseFormula {W : Set ZFSet.{u}} [TransitiveModel W]
    {QP D : ZFSet.{u}} (hQP : QP ∈ W) (_hD : D ∈ W) :
    Realize W borelDenseFormula (envOfList [QP, D]) ↔
      ∀ A ∈ QP, ∃ A' ∈ D, A' ∈ QP ∧ A' ⊆ A := by
  unfold borelDenseFormula
  simp only [realize_all, realize_imp, realize_mem, realize_ex, realize_and,
    envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
  exact ⟨fun h A hA ↦ by
      obtain ⟨A', _, hA'D, hA'Q, hsub⟩ := h A (TransitiveModel.trans hQP hA) hA
      exact ⟨A', hA'D, hA'Q, fun x hx ↦
        hsub x (TransitiveModel.trans (TransitiveModel.trans hQP hA'Q) hx) hx⟩,
    fun h A _ hA ↦ by
      obtain ⟨A', hA'D, hA'Q, hsub⟩ := h A hA
      exact ⟨A', TransitiveModel.trans hQP hA'Q, hA'D, hA'Q, fun x _ hx ↦ hsub hx⟩⟩

/-- Helper: `Forces` formula for `IsDense Q D` in `PN`, with `ρ = [Q.P, D]`. -/
private theorem cone_dense_name {S : RemapStageData s c P_tag δ}
    {X_b l : ZFSet.{u}} {B T : ℕ → ZFSet.{u}} {n : ℕ}
    (tbl : BorelTable (normPoset (S.iters n).poset) X_b l (B n) (T n)) :
    ∃ σ_QP, Name (normPoset (S.iters n).poset) σ_QP ∧
      ∀ G, ∀ hG : IsGeneric (S.iters n).poset G,
        val (normFilter (S.iters n).poset G) σ_QP =
          (tbl.cone.poset (normFilter_generic hG)).P := by
  let PN := normPoset (S.iters n).poset
  let σ_QP := ZFSet.sep (fun pr ↦
      ∃ e ∈ entries s.middle.carrier true, ∃ p ∈ PN.P, pr = ZFSet.pair (apply (T n) e) p)
    (ZFSet.prod (ran (T n)) PN.P)
  have hTm := tbl.mem
  have hEm := entries_mem (V := s.middle.carrier) true
  have hP := PN.P_mem
  have hσm : σ_QP ∈ s.middle.carrier := by
    have _ := prod_mem (ran_mem hTm) hP
    exact sep_mem_of_definable (by zfdef [def_app, app_mem]) (prod_mem (ran_mem hTm) hP)
  have hσn : IsName PN.P σ_QP := isName_iff.mpr fun pr hpr ↦ by
    obtain ⟨_, e, he, p, hp, rfl⟩ := ZFSet.mem_sep.mp hpr
    exact ⟨apply (T n) e, p, rfl, hp, (tbl.name he).isName⟩
  refine ⟨σ_QP, ⟨hσm, hσn⟩, fun G hG ↦ ZFSet.ext fun A ↦ ?_⟩
  have hGn := normFilter_generic hG
  constructor
  · intro hA
    obtain ⟨τ, p, hτp, _, rfl⟩ := Forcing.mem_val.mp hA
    obtain ⟨_, e, he, _, _, hpair⟩ := ZFSet.mem_sep.mp hτp
    rw [(ZFSet.pair_inj.mp hpair).1]
    exact tbl.cond _ hGn he
  · intro hA
    obtain ⟨e, he, rfl⟩ := tbl.entry _ hGn A hA
    have he_dom : e ∈ dom (T n) := by
      by_contra hnd
      have h0 : val (normFilter (S.iters n).poset G) (apply (T n) e) = ∅ := by
        rw [apply_eq_empty_of_notMem_dom hnd, val_empty]
      have hpos := (mem_positives.mp (mem_restrictBelow.mp (h0 ▸ tbl.cond _ hGn he)).1).2
      obtain ⟨y, _, _, _, hy⟩ := hpos ∅ (empty_mem _) (ZFSet.empty_subset _) isCountableIn_empty
      exact ZFSet.notMem_empty y hy
    exact Forcing.mem_val.mpr ⟨apply (T n) e, PN.one,
      ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
        ⟨mem_ran.mpr ⟨e, pair_apply_mem tbl.func he_dom⟩, PN.one_mem_P⟩,
        e, he, PN.one, PN.one_mem_P, rfl⟩,
      hGn.one_mem, rfl⟩

set_option linter.longDeclaration false in
/-- Decomposing a generic `G'` of `(S'.iters n).poset` after a Case 2
`C_l ↾ B` successor step as a two-step generic `(G, K)` with
`s.middle[G'] = s.middle[G][K]`. -/
theorem pair_borel_extension {S : RemapStageData s c P_tag δ}
    {S' : RemapStageData s c P_tag (insert δ δ)}
    {X_b l : ZFSet.{u}} {B T : ℕ → ZFSet.{u}}
    (hδ : δ ∈ s.base.κ)
    (hres : ∀ n, restrict (S'.books n) δ = restrict (S.books n) δ)
    (tbl : ∀ n, BorelTable (normPoset (S.iters n).poset) X_b l (B n) (T n))
    (htest_iff : ∀ n, ∀ a ∈ (extraZeroLift s c n).P, ∀ u ∈ s.base.pool δ,
      ∀ e ∈ entries s.middle.carrier true, ∀ e' ∈ entries s.middle.carrier true,
      PairTest (S'.books n) δ a u e e' ↔
        ZFSet.pair (normElem (S.iters n).poset.one (ZFSet.pair a u)) (ZFSet.pair e e') ∈
          row s.middle.carrier (normPoset (S.iters n).poset).P
            (normPoset (S.iters n).poset).le (T n) true)
    (n : ℕ) {G' : Set ZFSet.{u}} (hG' : IsGeneric (S'.iters n).poset G') :
    let G : Set ZFSet.{u} := { p | p ∈ (S.iters n).poset.P ∧ p ∈ G' }
    ∃ hG : IsGeneric (S.iters n).poset G,
      let hGn := normFilter_generic hG
      let Q := (tbl n).cone.poset hGn
      let K : Set ZFSet.{u} :=
        { A | A ∈ Q.P ∧
          ∃ a u, ZFSet.pair a u ∈ G' ∧ δ ∈ dom u ∧
            val (normFilter (S.iters n).poset G) (apply (T n) (apply u δ)) ⊆ A }
      ∃ hK : IsGeneric Q K,
        (s.middle.extend (S'.iters n).poset hG').carrier =
          ((s.middle.extend (normPoset (S.iters n).poset) hGn).extend Q hK).carrier := by
  intro G
  obtain ⟨hG, _⟩ := pair_succ_proj_generic (S.iters n) (S'.iters n) (hres n) hG'
  let PN := normPoset (S.iters n).poset
  let hGn := normFilter_generic hG
  let Q := (tbl n).cone.poset hGn
  let W := (s.middle.extend PN hGn).carrier
  let K : Set ZFSet.{u} :=
    { A | A ∈ Q.P ∧
      ∃ a u, ZFSet.pair a u ∈ G' ∧ δ ∈ dom u ∧
        val (normFilter (S.iters n).poset G) (apply (T n) (apply u δ)) ⊆ A }
  have hEqN : W = (s.middle.extend (S.iters n).poset hG).carrier :=
    genericExtension_normFilter_eq hG
  have hδM : δ ∈ s.middle.carrier := s.middle.model.trans s.base.sys.coords hδ
  have hlt_eq : ∀ r ∈ δ, apply (S'.books n) r = apply (S.books n) r := fun r hr ↦ by
    have hm := pair_apply_mem (S.iters n).fn ((S.iters n).domain hr)
    have h2 : ZFSet.pair r (apply (S.books n) r) ∈ restrict (S'.books n) δ := by
      rw [hres n]; exact pair_mem_restrict.mpr ⟨hm, hr⟩
    exact apply_eq_of_mem (S'.iters n).fn (mem_restrict.mp h2).1
  have hG_of_G' : ∀ {a u}, ZFSet.pair a u ∈ G' →
      a ∈ (extraZeroLift s c n).P ∧ restrict u δ ∈ s.base.pool δ ∧
      ZFSet.pair a (restrict u δ) ∈ G := fun {a u} hpG' ↦ by
    obtain ⟨ha, hu⟩ := ZFSet.pair_mem_prod.mp (hG'.subset hpG')
    have hur : restrict u δ ∈ s.base.pool δ := mem_pool.mpr ((mem_pool.mp hu).cut (S.iters n).mem)
    have hsub_d : δ ⊆ insert δ δ := fun _ h ↦ ZFSet.mem_insert_of_mem _ h
    exact ⟨ha, hur, ZFSet.pair_mem_prod.mpr ⟨ha, hur⟩,
      hG'.upward hpG' (ZFSet.pair_mem_prod.mpr ⟨ha, mem_pool.mpr ((mem_pool.mp hur).mono hsub_d)⟩)
        ((S'.iters n).le_iff.mpr ⟨ha, hu, ha, mem_pool.mpr ((mem_pool.mp hur).mono hsub_d),
          (extraZeroLift s c n).le_refl a ha,
          (S'.iters n).extends_of_subset ha (mem_pool.mp hu)
            ((mem_pool.mp hur).mono hsub_d) fun _ h ↦ (mem_restrict.mp h).1⟩)⟩
  have hle_res : ∀ {a₁ u₁ a₂ u₂},
      (S'.iters n).poset.Le (ZFSet.pair a₁ u₁) (ZFSet.pair a₂ u₂) →
      (S.iters n).poset.Le (ZFSet.pair a₁ (restrict u₁ δ)) (ZFSet.pair a₂ (restrict u₂ δ)) :=
    fun hle ↦ pair_le_res_fan (hres n) hle
  have hK_filt : IsFilter Q K := by
    refine ⟨fun _ h ↦ h.1, ?_, ?_, ?_⟩
    · have hD : ZFSet.sep (fun p ↦ ∃ a ∈ (extraZeroLift s c n).P,
          ∃ u ∈ s.base.pool (insert δ δ), p = ZFSet.pair a u ∧ δ ∈ dom u) (S'.iters n).poset.P ∈
          s.middle.carrier := by
        have _ := (extraZeroLift s c n).P_mem
        have _ := s.base.pool_mem (S'.iters n).mem
        exact sep_mem_of_definable (by zfdef_auto [def_mem_dom_fan hδM]) (S'.iters n).poset.P_mem
      have hden : (S'.iters n).poset.IsDense
          (ZFSet.sep (fun p ↦ ∃ a ∈ (extraZeroLift s c n).P,
            ∃ u ∈ s.base.pool (insert δ δ), p = ZFSet.pair a u ∧ δ ∈ dom u)
            (S'.iters n).poset.P) := by
        intro p hp
        obtain ⟨a, ha, u, hu, rfl⟩ := ZFSet.mem_prod.mp hp
        by_cases hδu : δ ∈ dom u
        · exact ⟨ZFSet.pair a u, ZFSet.mem_sep.mpr ⟨hp, a, ha, u, hu, rfl, hδu⟩,
            (S'.iters n).poset.le_refl _ hp⟩
        · obtain ⟨e, he, _⟩ := (tbl n).entry _ hGn Q.one Q.one_mem_P
          have hur : u ∈ s.base.pool δ := mem_pool.mpr ⟨(mem_pool.mp hu).mem,
            (mem_pool.mp hu).sub, (mem_pool.mp hu).fn,
            fun r hr ↦ (ZFSet.mem_insert_iff.mp ((mem_pool.mp hu).bound hr)).resolve_left
              fun h ↦ hδu (h ▸ hr), (mem_pool.mp hu).pattern⟩
          obtain ⟨hm, hle⟩ := le_insert_entry_iet (S'.iters n) hδ ha hur he
          exact ⟨_, ZFSet.mem_sep.mpr ⟨hm, a, ha, _, (ZFSet.pair_mem_prod.mp hm).2, rfl,
            mem_dom.mpr ⟨e, ZFSet.mem_insert _ _⟩⟩, hle⟩
      obtain ⟨p, hpG', hpD⟩ := hG'.meets_dense _ hD hden
      obtain ⟨_, a, _, u, _, rfl, hδu⟩ := ZFSet.mem_sep.mp hpD
      have hu := (ZFSet.pair_mem_prod.mp (hG'.subset hpG')).2
      have heu := (ZFSet.pair_mem_prod.mp ((mem_pool.mp hu).sub
        (pair_apply_mem (mem_pool.mp hu).fn hδu))).2
      exact ⟨Q.one_mem_P, a, u, hpG', hδu,
        (mem_restrictBelow.mp ((tbl n).cond _ hGn heu)).2⟩
    · rintro A₁ A₂ ⟨hA₁, a, u, hau, hδu, hsub⟩ hA₂ hle
      exact ⟨hA₂, a, u, hau, hδu, hsub.trans (((tbl n).cone.poset_le hGn).mp hle).2.2⟩
    · rintro A₁ A₂ ⟨hA₁, a₁, u₁, hp₁, hδ₁, hsub₁⟩ ⟨hA₂, a₂, u₂, hp₂, hδ₂, hsub₂⟩
      obtain ⟨w, hwG', hw₁, hw₂⟩ := hG'.directed hp₁ hp₂
      obtain ⟨a, ha, u, hu, rfl⟩ := ZFSet.mem_prod.mp (hG'.subset hwG')
      have hδu : δ ∈ dom u := ((S'.iters n).le_iff.mp hw₁).2.2.2.2.2.1 hδ₁
      have hur : restrict u δ ∈ s.base.pool δ := mem_pool.mpr ((mem_pool.mp hu).cut (S.iters n).mem)
      have heu := (ZFSet.pair_mem_prod.mp ((mem_pool.mp hu).sub
        (pair_apply_mem (mem_pool.mp hu).fn hδu))).2
      have he₁ := (ZFSet.pair_mem_prod.mp ((mem_pool.mp (ZFSet.pair_mem_prod.mp
        (hG'.subset hp₁)).2).sub
        (pair_apply_mem (mem_pool.mp (ZFSet.pair_mem_prod.mp (hG'.subset hp₁)).2).fn hδ₁))).2
      have he₂ := (ZFSet.pair_mem_prod.mp ((mem_pool.mp (ZFSet.pair_mem_prod.mp
        (hG'.subset hp₂)).2).sub
        (pair_apply_mem (mem_pool.mp (ZFSet.pair_mem_prod.mp (hG'.subset hp₂)).2).fn hδ₂))).2
      have hwG : ZFSet.pair a (restrict u δ) ∈ G := (hG_of_G' hwG').2.2
      have hrow₁ := (htest_iff n a ha (restrict u δ) hur _ heu _ he₁).mp
        (((S'.iters n).le_iff.mp hw₁).2.2.2.2.2.2 δ hδ₁)
      have hrow₂ := (htest_iff n a ha (restrict u δ) hur _ heu _ he₂).mp
        (((S'.iters n).le_iff.mp hw₂).2.2.2.2.2.2 δ hδ₂)
      have hs1 := ((tbl n).row_iff (mem_normDom.mpr ⟨_, hwG.1, rfl⟩) heu he₁).mp hrow₁ _ hGn
        ⟨_, hwG, rfl⟩
      have hs2 := ((tbl n).row_iff (mem_normDom.mpr ⟨_, hwG.1, rfl⟩) heu he₂).mp hrow₂ _ hGn
        ⟨_, hwG, rfl⟩
      have hAP : val (normFilter (S.iters n).poset G) (apply (T n) (apply u δ)) ∈ Q.P :=
        (tbl n).cond _ hGn heu
      exact ⟨_, ⟨hAP, a, u, hwG', hδu, fun _ h ↦ h⟩,
        ((tbl n).cone.poset_le hGn).mpr ⟨hAP, hA₁, hs1.trans hsub₁⟩,
        ((tbl n).cone.poset_le hGn).mpr ⟨hAP, hA₂, hs2.trans hsub₂⟩⟩
  have hK : IsGeneric Q K := by
    refine ⟨hK_filt, fun D hDW hDden ↦ ?_⟩
    obtain ⟨τ, hτM, hτn, hτval⟩ := hDW
    obtain ⟨σ_QP, ⟨hσm, hσn⟩, hσval⟩ := cone_dense_name (tbl n)
    have hρM : ∀ i, envOfList [σ_QP, τ] i ∈ s.middle.carrier := fun i ↦ by
      cases i with
      | zero => exact hσm
      | succ i => cases i with
        | zero => exact hτM
        | succ _ => exact empty_mem _
    have hρN : ∀ i, IsName PN.P (envOfList [σ_QP, τ] i) := fun i ↦ by
      cases i with
      | zero => exact hσn
      | succ i => cases i with
        | zero => exact hτn
        | succ _ => exact isName_empty PN.P
    have hval_env : ∀ G₁, ∀ hG₁ : IsGeneric (S.iters n).poset G₁,
        val (normFilter (S.iters n).poset G₁) ∘ envOfList [σ_QP, τ] =
          envOfList [((tbl n).cone.poset (normFilter_generic hG₁)).P,
                     val (normFilter (S.iters n).poset G₁) τ] := fun G₁ hG₁ ↦ by
      funext i; cases i with
      | zero => exact hσval G₁ hG₁
      | succ i => cases i with
        | zero => rfl
        | succ _ => exact val_empty _
    have hreal_D : ∀ G₁, ∀ hG₁ : IsGeneric (S.iters n).poset G₁,
        Realize (genericExtension s.middle.carrier PN.P (normFilter (S.iters n).poset G₁))
          borelDenseFormula (val (normFilter (S.iters n).poset G₁) ∘ envOfList [σ_QP, τ]) ↔
          ∀ A ∈ ((tbl n).cone.poset (normFilter_generic hG₁)).P,
            ∃ A' ∈ val (normFilter (S.iters n).poset G₁) τ,
              A' ∈ ((tbl n).cone.poset (normFilter_generic hG₁)).P ∧ A' ⊆ A := fun G₁ hG₁ ↦ by
      have : TransitiveModel (genericExtension s.middle.carrier PN.P
          (normFilter (S.iters n).poset G₁)) :=
        (s.middle.extend PN (normFilter_generic hG₁)).model
      rw [hval_env G₁ hG₁]
      exact realize_borelDenseFormula
        ((tbl n).cone.poset (normFilter_generic hG₁)).P_mem
        (Name.value ⟨hτM, hτn⟩ (normFilter_generic hG₁))
    obtain ⟨q₀, hq₀G, hfq₀⟩ :=
      (truth_lemma hGn borelDenseFormula hρM hρN).mp ((hreal_D G hG).mpr (by
        intro A hA
        obtain ⟨A', hA'D, hA'le⟩ := hDden A hA
        exact ⟨A', hτval.symm ▸ hA'D, hA'le.mem_left,
          (((tbl n).cone.poset_le hGn).mp hA'le).2.2⟩))
    obtain ⟨p₀, hp₀G, rfl⟩ := hq₀G
    have hp₀P := hG.subset hp₀G
    have hres_d := def_restrict_eq_fan hδM
    have hdom_d := def_mem_dom_fan hδM
    let E_D := ZFSet.sep (fun p ↦ ∃ a ∈ (extraZeroLift s c n).P,
      ∃ u ∈ s.base.pool (insert δ δ), p = ZFSet.pair a u ∧
      (¬ (S.iters n).poset.Compat (ZFSet.pair a (restrict u δ)) p₀ ∨
       ((S.iters n).poset.Le (ZFSet.pair a (restrict u δ)) p₀ ∧ δ ∈ dom u ∧
        ∃ e ∈ entries s.middle.carrier true, ZFSet.pair δ e ∈ u ∧
          ForcesMem PN (normElem (S.iters n).poset.one (ZFSet.pair a (restrict u δ)))
            (apply (T n) e) τ))) (S'.iters n).poset.P
    have hED_m : E_D ∈ s.middle.carrier := by
      have _ := (extraZeroLift s c n).P_mem; have _ := s.base.pool_mem (S'.iters n).mem
      have _ := s.base.pool_mem (S.iters n).mem
      have _ := (S.iters n).poset.P_mem; have _ := (S.iters n).poset.le_mem
      have _ := (S.iters n).poset.one_mem; have _ := PN.P_mem
      have _ := TransitiveModel.trans (S.iters n).poset.P_mem hp₀P
      have _ := entries_mem (V := s.middle.carrier) true
      have _ := (tbl n).mem; have _ := hτM
      have hfm := definable3_forcesMem PN
      have hne := def_normElem_eq_rf (S.iters n).poset.one (S.iters n).poset.one_mem
      have hcp := compat_def (S.iters n).poset
      have hleS := CapturePatterns.le_def (S.iters n).poset
      have hfm_part : Definable3 s.middle.carrier fun a ur u ↦
          δ ∈ dom u ∧ ∃ e ∈ entries s.middle.carrier true, ZFSet.pair δ e ∈ u ∧
            ∃ q ∈ PN.P, q = normElem (S.iters n).poset.one (ZFSet.pair a ur) ∧
              ∃ σ ∈ s.middle.carrier, σ = apply (T n) e ∧ ForcesMem PN q σ τ := by
        zfdef [hdom_d, hne, hfm, def_app, app_mem]
      have hd_raw : Definable1 s.middle.carrier fun p ↦
          ∃ a ∈ (extraZeroLift s c n).P, ∃ u ∈ s.base.pool (insert δ δ),
            p = ZFSet.pair a u ∧ ∃ ur ∈ s.base.pool δ, ur = restrict u δ ∧
              (¬ (S.iters n).poset.Compat (ZFSet.pair a ur) p₀ ∨
               ((S.iters n).poset.Le (ZFSet.pair a ur) p₀ ∧
                (δ ∈ dom u ∧ ∃ e ∈ entries s.middle.carrier true, ZFSet.pair δ e ∈ u ∧
                  ∃ q ∈ PN.P, q = normElem (S.iters n).poset.one (ZFSet.pair a ur) ∧
                    ∃ σ ∈ s.middle.carrier, σ = apply (T n) e ∧ ForcesMem PN q σ τ))) := by
        zfdef [hres_d, hcp, hleS, hfm_part]
      exact sep_mem_of_definable (hd_raw.of_iff fun _ _ ↦
        exists_congr fun a ↦ and_congr_right fun ha ↦
        exists_congr fun u ↦ and_congr_right fun hu ↦ and_congr_right fun _ ↦ by
          have hur := mem_pool.mpr ((mem_pool.mp hu).cut (S.iters n).mem)
          have hnm : normElem (S.iters n).poset.one (ZFSet.pair a (restrict u δ)) ∈ PN.P :=
            mem_normDom.mpr ⟨ZFSet.pair a (restrict u δ),
              ZFSet.pair_mem_prod.mpr ⟨ha, hur⟩, rfl⟩
          exact ⟨fun ⟨ur, _, hreq, hr⟩ ↦ hreq ▸ hr.imp id
              fun ⟨hle, hδu, e, he, hpe, _, _, hq, _, _, hσ, hf⟩ ↦
                ⟨hle, hδu, e, he, hpe, hq ▸ hσ ▸ hf⟩,
            fun hr ↦ ⟨restrict u δ, hur, rfl, hr.imp id
              fun ⟨hle, hδu, e, he, hpe, hf⟩ ↦
                ⟨hle, hδu, e, he, hpe, _, hnm, rfl, apply (T n) e,
                  ((tbl n).name he).mem, rfl, hf⟩⟩⟩)
        (S'.iters n).poset.P_mem
    have hED_d : (S'.iters n).poset.IsDense E_D := fun p hp ↦ by
      obtain ⟨a, ha, u, hu, rfl⟩ := ZFSet.mem_prod.mp hp
      by_cases hc : (S.iters n).poset.Compat (ZFSet.pair a (restrict u δ)) p₀
      · obtain ⟨p₁, hp₁, hp₁u, hp₁0⟩ := hc
        obtain ⟨G₁, hG₁, hp₁G₁⟩ := exists_generic s.middle (S.iters n).poset hp₁
        have hG₁n := normFilter_generic hG₁
        have hdense₁ := (hreal_D G₁ hG₁).mp
          ((truth_lemma hG₁n borelDenseFormula hρM hρN).mpr
            ⟨_, ⟨p₀, hG₁.upward hp₁G₁ hp₀P hp₁0, rfl⟩, hfq₀⟩)
        have hA_init : ∃ A_i ∈ ((tbl n).cone.poset hG₁n).P,
            (δ ∈ dom u →
              A_i = val (normFilter (S.iters n).poset G₁) (apply (T n) (apply u δ))) := by
          by_cases hδu : δ ∈ dom u
          · have heu := (ZFSet.pair_mem_prod.mp ((mem_pool.mp hu).sub
              (pair_apply_mem (mem_pool.mp hu).fn hδu))).2
            exact ⟨_, (tbl n).cond _ hG₁n heu, fun _ ↦ rfl⟩
          · exact ⟨_, ((tbl n).cone.poset hG₁n).one_mem_P, fun h ↦ (hδu h).elim⟩
        obtain ⟨A_i, hAi, hAi_eq⟩ := hA_init
        obtain ⟨A', hA'τ, hA'P, hA'sub⟩ := hdense₁ A_i hAi
        obtain ⟨e', he', he'_val⟩ := (tbl n).entry _ hG₁n A' hA'P
        have htr_m := truth_mem hG₁n ((tbl n).name he').mem hτM ((tbl n).name he').isName hτn
        rw [he'_val] at htr_m
        obtain ⟨q₁, hq₁G, hf_mem⟩ := htr_m.mp hA'τ
        obtain ⟨r_mem, hr_memG, rfl⟩ := hq₁G
        obtain ⟨r_sub, hr_subG, hr_sub_row⟩ : ∃ r_s ∈ G₁,
            ∀ hδu : δ ∈ dom u,
              ZFSet.pair (normElem (S.iters n).poset.one r_s)
                (ZFSet.pair e' (apply u δ)) ∈
                row s.middle.carrier PN.P PN.le (T n) true := by
          by_cases hδu : δ ∈ dom u
          · have heu := (ZFSet.pair_mem_prod.mp ((mem_pool.mp hu).sub
              (pair_apply_mem (mem_pool.mp hu).fn hδu))).2
            have hsub_ev : val (normFilter (S.iters n).poset G₁) (apply (T n) e') ⊆
                val (normFilter (S.iters n).poset G₁) (apply (T n) (apply u δ)) := by
              rw [he'_val, ← hAi_eq hδu]; exact hA'sub
            obtain ⟨x_s, hx_sG, hx_row⟩ := ((tbl n).row_truth hG₁n he' heu).mp hsub_ev
            obtain ⟨r_s, hr_sG, rfl⟩ := hx_sG
            exact ⟨r_s, hr_sG, fun _ ↦ hx_row⟩
          · exact ⟨p₁, hp₁G₁, fun h ↦ (hδu h).elim⟩
        obtain ⟨r₁, hr₁G, hr₁a, hr₁b⟩ := hG₁.directed hp₁G₁ hr_memG
        obtain ⟨r₂, hr₂G, hr₂a, hr₂b⟩ := hG₁.directed hr₁G hr_subG
        obtain ⟨b, hb, v₀, hv₀, rfl⟩ := ZFSet.mem_prod.mp (hG₁.subset hr₂G)
        have hfm_b := ForcesMem.mono hf_mem
          ((normPoset_le (hG₁.subset hr₂G) (hG₁.subset hr_memG)).mpr (hr₂a.trans hr₁b))
        have hle_b := le_insert_of_pairTest_iet (S.iters n) (S'.iters n) hδ hlt_eq
          hb hv₀ ha hu he' ((hr₂a.trans hr₁a).trans hp₁u)
          fun hδu ↦ by
            have heu := (ZFSet.pair_mem_prod.mp ((mem_pool.mp hu).sub
              (pair_apply_mem (mem_pool.mp hu).fn hδu))).2
            have hnb := mem_normDom.mpr ⟨ZFSet.pair b v₀, hG₁.subset hr₂G, rfl⟩
            have hns := mem_normDom.mpr ⟨r_sub, hG₁.subset hr_subG, rfl⟩
            exact (htest_iff n b hb v₀ hv₀ e' he' _ heu).mpr
              (((tbl n).row_iff hnb he' heu).mpr fun G₂ hG₂ hm ↦
                ((tbl n).row_iff hns he' heu).mp (hr_sub_row hδu) G₂ hG₂
                  (hG₂.upward hm hns ((normPoset_le (hG₁.subset hr₂G)
                    (hG₁.subset hr_subG)).mpr hr₂b)))
        refine ⟨_, ZFSet.mem_sep.mpr ⟨hle_b.mem_left, b, hb, _,
          (ZFSet.pair_mem_prod.mp hle_b.mem_left).2, rfl,
          .inr ⟨by rw [restrict_insert_self_iet hv₀]; exact (hr₂a.trans hr₁a).trans hp₁0,
            mem_dom.mpr ⟨e', ZFSet.mem_insert _ _⟩, e', he', ZFSet.mem_insert _ _,
            by rw [restrict_insert_self_iet hv₀]; exact hfm_b⟩⟩, hle_b⟩
      · exact ⟨_, ZFSet.mem_sep.mpr ⟨hp, a, ha, u, hu, rfl, .inl hc⟩,
          (S'.iters n).poset.le_refl _ hp⟩
    obtain ⟨p, hpG', hpD⟩ := hG'.meets_dense E_D hED_m hED_d
    obtain ⟨_, a, ha, u, hu, rfl, hcase⟩ := ZFSet.mem_sep.mp hpD
    obtain ⟨_, hur, hprG⟩ := hG_of_G' hpG'
    rcases hcase with hnc | ⟨-, hδu, e, he, hpe, hfm⟩
    · obtain ⟨w, hwG, hw1, hw2⟩ := hG.directed hprG hp₀G
      exact (hnc ⟨w, hG.subset hwG, hw1, hw2⟩).elim
    · have heq_e : e = apply u δ := (apply_eq_of_mem (mem_pool.mp hu).fn hpe).symm
      subst heq_e
      have htr := truth_mem hGn ((tbl n).name he).mem hτM ((tbl n).name he).isName hτn
      rw [hτval] at htr
      exact ⟨_, ⟨(tbl n).cond _ hGn he, a, u, hpG', hδu, fun _ h ↦ h⟩,
        htr.mpr ⟨_, ⟨ZFSet.pair a (restrict u δ), hprG, rfl⟩, hfm⟩⟩
  refine ⟨hG, hK, ?_⟩
  have hsub1 : (s.middle.extend (S'.iters n).poset hG').carrier ⊆
      ((s.middle.extend PN hGn).extend Q hK).carrier := by
    have hMsub : s.middle.carrier ⊆ ((s.middle.extend PN hGn).extend Q hK).carrier :=
      (subset_genericExtension PN hGn.one_mem).trans (subset_genericExtension Q hK.one_mem)
    refine genericExtension_subset_of_mem (S'.iters n).poset hG'.subset hMsub ?_
    have hGW := genericSet_mem_genericExtension PN hGn.toIsFilter
    have hKW := genericSet_mem_genericExtension Q hK.toIsFilter
    have hsubW : W ⊆ ((s.middle.extend PN hGn).extend Q hK).carrier :=
      subset_genericExtension Q hK.one_mem
    have hrow_eq : ZFSet.sep (fun p ↦ ∃ a u, p = ZFSet.pair a u ∧
        ZFSet.pair a (restrict u δ) ∈ G ∧
        (δ ∈ dom u → val (normFilter (S.iters n).poset G) (apply (T n) (apply u δ)) ∈ K))
        (S'.iters n).poset.P = genericSet (S'.iters n).poset G' := by
      ext p; rw [ZFSet.mem_sep, mem_genericSet hG'.subset]
      constructor
      · rintro ⟨hpP, a, u, rfl, harG, hhit⟩
        by_cases hδu : δ ∈ dom u
        · obtain ⟨_, b, v, hbvG', hδv, hsub⟩ := hhit hδu
          obtain ⟨ha, hu⟩ := ZFSet.pair_mem_prod.mp hpP
          have heu := (ZFSet.pair_mem_prod.mp ((mem_pool.mp hu).sub
            (pair_apply_mem (mem_pool.mp hu).fn hδu))).2
          obtain ⟨rb, hrb, hsub_row⟩ := ((tbl n).row_truth hGn
            ((ZFSet.pair_mem_prod.mp ((mem_pool.mp (ZFSet.pair_mem_prod.mp
              (hG'.subset hbvG')).2).sub
              (pair_apply_mem (mem_pool.mp (ZFSet.pair_mem_prod.mp
                (hG'.subset hbvG')).2).fn hδv))).2) heu).mp hsub
          obtain ⟨r₀, hr₀G, rfl⟩ := hrb
          obtain ⟨w1, hw1G', hw1r, hw1b⟩ := hG'.directed hr₀G.2 hbvG'
          obtain ⟨w, hwG', hw1, hwa⟩ := hG'.directed hw1G' harG.2
          obtain ⟨c₀, hc₀, z, hz, rfl⟩ := ZFSet.mem_prod.mp (hG'.subset hwG')
          have hzr : restrict z δ ∈ s.base.pool δ :=
            mem_pool.mpr ((mem_pool.mp hz).cut (S.iters n).mem)
          have hδz : δ ∈ dom z := ((S'.iters n).le_iff.mp (hw1.trans hw1b)).2.2.2.2.2.1 hδv
          have hez := (ZFSet.pair_mem_prod.mp ((mem_pool.mp hz).sub
            (pair_apply_mem (mem_pool.mp hz).fn hδz))).2
          have hwr_le_b := hle_res (hw1.trans hw1b)
          have hwr_le_a := hle_res hwa
          have hrow_zb := (htest_iff n c₀ hc₀ (restrict z δ) hzr _ hez _
            ((ZFSet.pair_mem_prod.mp ((mem_pool.mp (ZFSet.pair_mem_prod.mp
              (hG'.subset hbvG')).2).sub
              (pair_apply_mem (mem_pool.mp (ZFSet.pair_mem_prod.mp
                (hG'.subset hbvG')).2).fn hδv))).2)).mp
            (((S'.iters n).le_iff.mp (hw1.trans hw1b)).2.2.2.2.2.2 δ hδv)
          have hev := (ZFSet.pair_mem_prod.mp ((mem_pool.mp (ZFSet.pair_mem_prod.mp
            (hG'.subset hbvG')).2).sub
            (pair_apply_mem (mem_pool.mp (ZFSet.pair_mem_prod.mp
              (hG'.subset hbvG')).2).fn hδv))).2
          have hrow_zu := ((tbl n).row_iff
            (mem_normDom.mpr ⟨_, hwr_le_a.mem_left, rfl⟩) hez heu).mpr fun G₁ hG₁ hwm ↦ by
              have h1' := ((tbl n).row_iff
                (mem_normDom.mpr ⟨_, hwr_le_a.mem_left, rfl⟩) hez hev).mp hrow_zb G₁ hG₁ hwm
              have h2' := ((tbl n).row_iff (mem_normDom.mpr ⟨_, hG.subset hr₀G, rfl⟩) hev heu).mp
                hsub_row G₁ hG₁ (by
                  obtain ⟨r₁, hr₁, r₂, hr₂, rfl⟩ := ZFSet.mem_prod.mp (hG.subset hr₀G)
                  have hle_r := hle_res (hw1.trans hw1r)
                  have hreq : restrict r₂ δ = r₂ := ZFSet.ext fun y ↦
                    ⟨fun hy ↦ (mem_restrict.mp hy).1, fun hy ↦ by
                      obtain ⟨l', _, _, _, rfl⟩ := ZFSet.mem_prod.mp ((mem_pool.mp hr₂).sub hy)
                      exact pair_mem_restrict.mpr ⟨hy, (mem_pool.mp hr₂).bound
                        (mem_dom.mpr ⟨_, hy⟩)⟩⟩
                  rw [hreq] at hle_r
                  exact hG₁.upward hwm (mem_normDom.mpr ⟨_, hle_r.mem_right, rfl⟩)
                    ((normPoset_le hle_r.mem_left hle_r.mem_right).mpr hle_r))
              exact h1'.trans h2'
          have hpt_zu := (htest_iff n c₀ hc₀ (restrict z δ) hzr _ hez _ heu).mpr hrow_zu
          have hwa_full : (S'.iters n).poset.Le (ZFSet.pair c₀ z) (ZFSet.pair a u) := by
            have ha1 := (S.iters n).le_iff.mp hwr_le_a
            have ha0 := (S'.iters n).le_iff.mp hwa
            refine (S'.iters n).le_iff.mpr ⟨hc₀, hz, ha, hu, ha1.2.2.2.2.1,
              fun r hr ↦ ?_, fun r hr ↦ ?_⟩
            · rcases ZFSet.mem_insert_iff.mp ((mem_pool.mp hu).bound hr) with rfl | hld
              · exact hδz
              · obtain ⟨y, hy⟩ := mem_dom.mp hr
                have hrl : r ∈ dom (restrict (restrict u δ) δ) :=
                  mem_dom.mpr ⟨y, pair_mem_restrict.mpr ⟨pair_mem_restrict.mpr ⟨hy, hld⟩, hld⟩⟩
                obtain ⟨w', hw'⟩ := mem_dom.mp (ha1.2.2.2.2.2.1 hrl)
                exact mem_dom.mpr ⟨w', (mem_restrict.mp hw').1⟩
            · rcases ZFSet.mem_insert_iff.mp ((mem_pool.mp hu).bound hr) with rfl | hld
              · exact hpt_zu
              · have hpt := ha0.2.2.2.2.2.2 r (by
                  obtain ⟨y, hy⟩ := mem_dom.mp hr
                  exact mem_dom.mpr ⟨y, pair_mem_restrict.mpr ⟨hy, hld⟩⟩)
                have hrl : restrict (restrict z δ) r = restrict z r := ZFSet.ext fun y ↦ by
                  simp only [mem_restrict]
                  exact ⟨fun ⟨⟨h1', _⟩, j', hj', y', e⟩ ↦ ⟨h1', j', hj', y', e⟩,
                    fun ⟨h1', j', hj', y', e⟩ ↦
                      ⟨⟨h1', j', (S.iters n).ord.isTransitive r hld hj', y', e⟩, j', hj', y', e⟩⟩
                have hrz : r ∈ dom z := by
                  obtain ⟨y, hy⟩ := mem_dom.mp hr
                  have hrl' : r ∈ dom (restrict (restrict u δ) δ) :=
                    mem_dom.mpr ⟨y, pair_mem_restrict.mpr ⟨pair_mem_restrict.mpr ⟨hy, hld⟩, hld⟩⟩
                  obtain ⟨w', hw'⟩ := mem_dom.mp (ha1.2.2.2.2.2.1 hrl')
                  exact mem_dom.mpr ⟨w', (mem_restrict.mp hw').1⟩
                have hzl := apply_eq_of_mem (mem_pool.mp hzr).fn
                  (pair_mem_restrict.mpr ⟨pair_apply_mem (mem_pool.mp hz).fn hrz, hld⟩)
                have hul := apply_eq_of_mem
                  (mem_pool.mp (mem_pool.mpr ((mem_pool.mp hu).cut (S.iters n).mem))).fn
                  (pair_mem_restrict.mpr ⟨pair_apply_mem (mem_pool.mp hu).fn hr, hld⟩)
                simpa only [PairTest, hlt_eq r hld, hzl, hul, hrl] using hpt
          exact hG'.upward hwG' hpP hwa_full
        · have hru : restrict u δ = u := ZFSet.ext fun y ↦
            ⟨fun hy ↦ (mem_restrict.mp hy).1, fun hy ↦ by
              obtain ⟨r, _, _, _, rfl⟩ :=
                ZFSet.mem_prod.mp ((mem_pool.mp (ZFSet.pair_mem_prod.mp hpP).2).sub hy)
              have hld := (ZFSet.mem_insert_iff.mp
                ((mem_pool.mp (ZFSet.pair_mem_prod.mp hpP).2).bound
                  (mem_dom.mpr ⟨_, hy⟩))).resolve_left
                fun he ↦ hδu (he ▸ mem_dom.mpr ⟨_, hy⟩)
              exact pair_mem_restrict.mpr ⟨hy, hld⟩⟩
          rw [hru] at harG; exact harG.2
      · intro hpG'
        obtain ⟨a, ha, u, hu, rfl⟩ := ZFSet.mem_prod.mp (hG'.subset hpG')
        refine ⟨hG'.subset hpG', a, u, rfl, (hG_of_G' hpG').2.2, fun hδu ↦ ?_⟩
        have heu := (ZFSet.pair_mem_prod.mp ((mem_pool.mp hu).sub
          (pair_apply_mem (mem_pool.mp hu).fn hδu))).2
        exact ⟨(tbl n).cond _ hGn heu, a, u, hpG', hδu, fun _ h ↦ h⟩
    have hgm : genericSet (S'.iters n).poset G' ∈
        ((s.middle.extend PN hGn).extend Q hK).carrier := by
      obtain ⟨ev, hevm, _, hevp⟩ := exists_val_map_borel (tbl n) hG
      let WK := ((s.middle.extend PN hGn).extend Q hK).carrier
      have hG_in : genericSet (S.iters n).poset G ∈ WK :=
        hsubW (hEqN.symm ▸ genericSet_mem_genericExtension _ hG.toIsFilter)
      have hev_in : ev ∈ WK := hsubW hevm
      have hK_in : genericSet Q K ∈ WK := genericSet_mem_genericExtension Q hK.toIsFilter
      have hrow_eq2 : genericSet (S'.iters n).poset G' =
          ZFSet.sep (fun p ↦ ∃ a ∈ (extraZeroLift s c n).P,
            ∃ u ∈ s.base.pool (insert δ δ), p = ZFSet.pair a u ∧
              ZFSet.pair a (restrict u δ) ∈ genericSet (S.iters n).poset G ∧
              (δ ∈ dom u → apply ev (apply u δ) ∈ genericSet Q K))
            (S'.iters n).poset.P := by
        ext p; rw [mem_genericSet hG'.subset, ZFSet.mem_sep]
        constructor
        · intro hpG'
          obtain ⟨a, ha, u, hu, rfl⟩ := ZFSet.mem_prod.mp (hG'.subset hpG')
          refine ⟨hG'.subset hpG', a, ha, u, hu, rfl,
            (mem_genericSet hG.subset).mpr (hG_of_G' hpG').2.2, fun hδu ↦ ?_⟩
          have heu := (ZFSet.pair_mem_prod.mp ((mem_pool.mp hu).sub
            (pair_apply_mem (mem_pool.mp hu).fn hδu))).2
          rw [hevp _ heu, mem_genericSet hK.subset]
          exact ⟨(tbl n).cond _ hGn heu, a, u, hpG', hδu, fun _ h ↦ h⟩
        · rintro ⟨hpP, a, ha, u, hu, rfl, hprG, hhit⟩
          rw [← mem_genericSet hG'.subset, ← hrow_eq, ZFSet.mem_sep]
          refine ⟨hpP, a, u, rfl, (mem_genericSet hG.subset).mp hprG, fun hδu ↦ ?_⟩
          have heu := (ZFSet.pair_mem_prod.mp ((mem_pool.mp hu).sub
            (pair_apply_mem (mem_pool.mp hu).fn hδu))).2
          have h := hhit hδu; rwa [hevp _ heu, mem_genericSet hK.subset] at h
      rw [hrow_eq2]
      have hPm := hsubW (subset_genericExtension PN hGn.one_mem (S'.iters n).poset.P_mem)
      have hBPm := hsubW (subset_genericExtension PN hGn.one_mem (extraZeroLift s c n).P_mem)
      have hpoolm := hsubW (subset_genericExtension PN hGn.one_mem
        (s.base.pool_mem (S'.iters n).mem))
      have hδWK : δ ∈ WK := hsubW (subset_genericExtension PN hGn.one_mem hδM)
      have : TransitiveModel WK := ((s.middle.extend PN hGn).extend Q hK).model
      exact sep_mem_of_definable ((by zfdef_auto [def_restrict_eq_fan hδWK, def_mem_dom_fan hδWK] :
        Definable1 WK fun p ↦ ∃ a ∈ (extraZeroLift s c n).P,
          ∃ u ∈ s.base.pool (insert δ δ), p = ZFSet.pair a u ∧
            (∃ ur ∈ WK, ur = restrict u δ ∧ ZFSet.pair a ur ∈ genericSet (S.iters n).poset G) ∧
            (δ ∈ dom u → apply ev (apply u δ) ∈ genericSet Q K)).of_iff fun _ _ ↦
        exists_congr fun a ↦ and_congr_right fun _ ↦
        exists_congr fun u ↦ and_congr_right fun hu ↦ and_congr_right fun _ ↦
        and_congr_left fun _ ↦
          ⟨fun ⟨ur, _, hreq, hm⟩ ↦ hreq ▸ hm,
           fun hm ↦ ⟨restrict u δ, restrict_mem (TransitiveModel.trans hpoolm hu) hδWK, rfl, hm⟩⟩)
        hPm
    exact hgm
  have hsub2 : ((s.middle.extend PN hGn).extend Q hK).carrier ⊆
      (s.middle.extend (S'.iters n).poset hG').carrier := by
    let V := (s.middle.extend (S'.iters n).poset hG').carrier
    have hWsub : W ⊆ V := by
      rw [hEqN]
      exact (pair_succ_proj_generic (S.iters n) (S'.iters n) (hres n) hG').2
    refine genericExtension_subset_of_mem Q hK.subset hWsub ?_
    obtain ⟨ev, hevm, _, hevp⟩ := exists_val_map_borel (tbl n) hG
    have hG'_in : genericSet (S'.iters n).poset G' ∈ V :=
      genericSet_mem_genericExtension (S'.iters n).poset hG'.toIsFilter
    have hQPm : Q.P ∈ V := hWsub Q.P_mem
    have hBPm : (extraZeroLift s c n).P ∈ V :=
      subset_genericExtension _ hG'.one_mem (extraZeroLift s c n).P_mem
    have hpoolm : s.base.pool (insert δ δ) ∈ V :=
      subset_genericExtension _ hG'.one_mem (s.base.pool_mem (S'.iters n).mem)
    have hevV : ev ∈ V := hWsub hevm
    have hδV : δ ∈ V := subset_genericExtension _ hG'.one_mem hδM
    have heq_K : genericSet Q K =
        ZFSet.sep (fun A ↦ ∃ a ∈ (extraZeroLift s c n).P,
          ∃ u ∈ s.base.pool (insert δ δ),
            ZFSet.pair a u ∈ genericSet (S'.iters n).poset G' ∧
            δ ∈ dom u ∧ apply ev (apply u δ) ⊆ A) Q.P := by
      ext A; rw [mem_genericSet hK.subset, ZFSet.mem_sep]
      refine ⟨fun ⟨hAP, a, u, hau, hδu, hsub⟩ ↦ ?_,
        fun ⟨hAP, a, ha, u, hu, hau, hδu, hsub⟩ ↦ ?_⟩
      · obtain ⟨ha, hu⟩ := ZFSet.pair_mem_prod.mp (hG'.subset hau)
        have heu := (ZFSet.pair_mem_prod.mp ((mem_pool.mp hu).sub
          (pair_apply_mem (mem_pool.mp hu).fn hδu))).2
        exact ⟨hAP, a, ha, u, hu, (mem_genericSet hG'.subset).mpr hau, hδu, by rwa [hevp _ heu]⟩
      · have heu := (ZFSet.pair_mem_prod.mp ((mem_pool.mp hu).sub
          (pair_apply_mem (mem_pool.mp hu).fn hδu))).2
        exact ⟨hAP, a, u, (mem_genericSet hG'.subset).mp hau, hδu, by rwa [← hevp _ heu]⟩
    rw [heq_K]; exact sep_mem_of_definable (by zfdef_auto [def_mem_dom_fan hδV]) hQPm
  exact Set.Subset.antisymm hsub1 hsub2

/-! ### 2. Code-based `HasPosExt`, `Sections`, and `LocalizesIn` preservation -/

/-- Fixing the left `r`-tuple `x ∈ tuples V X (zfNat r)` in a Borel set
`S ∈ borel V X (zfNat (r + l))` produces a Borel subset of `tuples V X (zfNat l)`. -/
private theorem borel_fix_left_bt {V : Set ZFSet.{u}} [TransitiveModel V] {X : ZFSet.{u}}
    (hx : X ∈ V) {r l : ℕ} {S x : ZFSet.{u}}
    (hS : S ∈ borel V X (zfNat (r + l))) (hx_t : x ∈ tuples V X (zfNat r)) :
    ZFSet.sep (fun z ↦ concatTuple r l x z ∈ S) (tuples V X (zfNat l)) ∈
      borel V X (zfNat l) := by
  let m_sw : Fin (r + l) → Fin (l + r) := fun i ↦
    if h : i.val < r then ⟨l + i.val, by omega⟩ else ⟨i.val - r, by omega⟩
  let S_sw := ZFSet.sep (fun t ↦ reindexTuple (l + r) (r + l) m_sw t ∈ S)
    (tuples V X (zfNat (l + r)))
  have hfib := borel_fix_right hx (borel_reindex hx m_sw hS) hx_t
  have heq : ZFSet.sep (fun z ↦ concatTuple r l x z ∈ S) (tuples V X (zfNat l)) =
      ZFSet.sep (fun z ↦ concatTuple l r z x ∈ S_sw) (tuples V X (zfNat l)) := by
    ext z; simp only [S_sw, ZFSet.mem_sep]
    refine and_congr_right fun hz ↦ ?_
    have hsw : reindexTuple (l + r) (r + l) m_sw (concatTuple l r z x) =
        concatTuple r l x z := func_ext
      ((mem_tuples hx (zfNat_mem_omega (r + l))).mp
        (reindexTuple_mem_tuples hx m_sw (concatTuple_mem_tuples hx hz hx_t)))
      ((mem_tuples hx (zfNat_mem_omega (r + l))).mp
        (concatTuple_mem_tuples hx hx_t hz)) fun idx hidx ↦ by
          obtain ⟨i, rfl⟩ := index_cases hidx
          rw [apply_reindexTuple]
          by_cases hi : i.val < r
          · have hm : (m_sw i).val = l + i.val := by simp [m_sw, hi]
            rw [hm, apply_concatTuple_add' (by omega), apply_concatTuple_lt' hi]
          · have hm : (m_sw i).val = i.val - r := by simp [m_sw, hi]
            have he : i.val = r + (i.val - r) := by omega
            rw [hm, apply_concatTuple_lt' (by omega), he, apply_concatTuple_add' (by omega),
              Nat.add_sub_cancel_left]
    exact ⟨fun h ↦ ⟨concatTuple_mem_tuples hx hz hx_t, hsw.symm ▸ h⟩,
      fun ⟨_, h⟩ ↦ hsw ▸ h⟩
  rw [heq]; exact hfib

/-- Helper: range of a finite tuple over `X` is a countable subset of `X`. -/
private theorem ran_tuple_countable_bt {V : Set ZFSet.{u}} [TransitiveModel V] {X u : ZFSet.{u}}
    (hx : X ∈ V) {m : ℕ} (hu : u ∈ tuples V X (zfNat m)) :
    ran u ∈ V ∧ ran u ⊆ X ∧ IsCountableIn V (ran u) := by
  have huf := (mem_tuples hx (zfNat_mem_omega m)).mp hu
  have hnm : zfNat.{u} m ∈ V := TransitiveModel.trans omega_mem (zfNat_mem_omega m)
  have hum : u ∈ V := TransitiveModel.trans (tuples_mem _ hx _ hnm) hu
  have hcnt_m : IsCountableIn V (zfNat m) :=
    isCountableIn_of_subset hnm omega_mem
      (fun z hz ↦ let ⟨j, hj⟩ := index_cases hz; hj ▸ zfNat_mem_omega j.val)
      (isCountableIn_omega (M := V))
  refine ⟨ran_mem hum, fun a ha ↦ by
      obtain ⟨i, hi⟩ := mem_ran.mp ha
      exact (ZFSet.pair_mem_prod.mp (huf.1 hi)).2,
    countable_range hnm hcnt_m hum huf⟩

/-- Helper: associativity of `concatTuple`. -/
private theorem concatTuple_assoc_bt {V : Set ZFSet.{u}} [TransitiveModel V] {X : ZFSet.{u}}
    (hx : X ∈ V) {a b d : ℕ} {x y z : ZFSet.{u}}
    (hxt : x ∈ tuples V X (zfNat a)) (hyt : y ∈ tuples V X (zfNat b))
    (hzt : z ∈ tuples V X (zfNat d)) :
    concatTuple a (b + d) x (concatTuple b d y z) =
      concatTuple (a + b) d (concatTuple a b x y) z := by
  have hf1 := (mem_tuples hx (zfNat_mem_omega (a + (b + d)))).mp
    (concatTuple_mem_tuples hx hxt (concatTuple_mem_tuples hx hyt hzt))
  have hf2 : ZFSet.IsFunc (zfNat (a + (b + d))) X
      (concatTuple (a + b) d (concatTuple a b x y) z) := by
    rw [show a + (b + d) = (a + b) + d by omega]
    exact (mem_tuples hx (zfNat_mem_omega ((a + b) + d))).mp
      (concatTuple_mem_tuples hx (concatTuple_mem_tuples hx hxt hyt) hzt)
  refine func_ext hf1 hf2 fun i hi ↦ ?_
  obtain ⟨i', rfl⟩ := index_cases hi
  by_cases h1 : i'.val < a
  · rw [apply_concatTuple_lt' h1, apply_concatTuple_lt' (by omega), apply_concatTuple_lt' h1]
  · by_cases h2 : i'.val < a + b
    · have he : i'.val = a + (i'.val - a) := by omega
      rw [he, apply_concatTuple_add' (by omega), apply_concatTuple_lt' (by omega),
        show a + (i'.val - a) = i'.val by omega, apply_concatTuple_lt' h2, he,
        apply_concatTuple_add' (by omega), Nat.add_sub_cancel_left]
    · have he1 : i'.val = a + (i'.val - a) := by omega
      have he2 : i'.val - a = b + (i'.val - (a + b)) := by omega
      have he3 : i'.val = (a + b) + (i'.val - (a + b)) := by omega
      rw [he1, apply_concatTuple_add' (by omega), he2, apply_concatTuple_add' (by omega),
        ← he2, ← he1, he3, apply_concatTuple_add' (by omega), Nat.add_sub_cancel_left]

/-- Helper: a single-pair diagonal `{ t ∈ tuples V X n | apply t i = apply t j }` is Borel. -/
private theorem borel_diag_bt {V : Set ZFSet.{u}} [TransitiveModel V] {X : ZFSet.{u}}
    (hx : X ∈ V) (hXsub : X ⊆ cantorRealsIn V) {n : ℕ} (i j : Fin n) :
    ZFSet.sep (fun t ↦ apply t (zfNat i.val) = apply t (zfNat j.val))
      (tuples V X (zfNat n)) ∈ borel V X (zfNat n) := by
  have hnm : zfNat.{u} n ∈ V := TransitiveModel.trans omega_mem (zfNat_mem_omega n)
  have hTm : tuples V X (zfNat n) ∈ V := tuples_mem _ hx _ hnm
  have hsc := borel_closed hx hnm
  have hdiff : ∀ {S₁ S₂}, S₁ ∈ borel V X (zfNat n) → S₂ ∈ borel V X (zfNat n) →
      S₁ \ S₂ ∈ borel V X (zfNat n) := fun {S₁ S₂} h1 h2 ↦ by
    have heq : S₁ \ S₂ = S₁ ∩ neg (tuples V X (zfNat n)) S₂ := ZFSet.ext fun t ↦ by
      simp only [ZFSet.mem_sdiff, ZFSet.mem_inter, mem_neg]
      exact ⟨fun ⟨a, b⟩ ↦ ⟨a, hsc.sub _ h1 a, b⟩, fun ⟨a, _, b⟩ ↦ ⟨a, b⟩⟩
    rw [heq]; exact borel_inter hx hnm h1 (hsc.compl _ h2)
  have hunion2 : ∀ {S₁ S₂}, S₁ ∈ borel V X (zfNat n) → S₂ ∈ borel V X (zfNat n) →
      S₁ ∪ S₂ ∈ borel V X (zfNat n) := fun h1 h2 ↦
    hsc.union (borel_mem X hx _ hnm) h1 h2
  have hcyl : ∀ (idx : Fin n) (k : ℕ) (b : ZFSet.{u}), b ∈ ZFSet.omega.{u} →
      ZFSet.sep (fun t ↦ apply (apply t (zfNat idx.val)) (zfNat k) = b)
        (tuples V X (zfNat n)) ∈ borel V X (zfNat n) := fun idx k b hb ↦
    CaptureTraces.coordinate hx hnm (index_mem idx) (zfNat_mem_omega k) hb
  have hbit : ∀ k : ℕ, ZFSet.sep (fun t ↦
      apply (apply t (zfNat i.val)) (zfNat k) = apply (apply t (zfNat j.val)) (zfNat k))
      (tuples V X (zfNat n)) ∈ borel V X (zfNat n) := fun k ↦ by
    have hu := hunion2
      (borel_inter hx hnm (hcyl i k (zfNat 0) (zfNat_mem_omega 0))
        (hcyl j k (zfNat 0) (zfNat_mem_omega 0)))
      (borel_inter hx hnm (hcyl i k (zfNat 1) (zfNat_mem_omega 1))
        (hcyl j k (zfNat 1) (zfNat_mem_omega 1)))
    have heq : ZFSet.sep (fun t ↦
        apply (apply t (zfNat i.val)) (zfNat k) = apply (apply t (zfNat j.val)) (zfNat k))
        (tuples V X (zfNat n)) =
        (ZFSet.sep (fun t ↦ apply (apply t (zfNat i.val)) (zfNat k) = zfNat 0)
            (tuples V X (zfNat n)) ∩
          ZFSet.sep (fun t ↦ apply (apply t (zfNat j.val)) (zfNat k) = zfNat 0)
            (tuples V X (zfNat n))) ∪
        (ZFSet.sep (fun t ↦ apply (apply t (zfNat i.val)) (zfNat k) = zfNat 1)
            (tuples V X (zfNat n)) ∩
          ZFSet.sep (fun t ↦ apply (apply t (zfNat j.val)) (zfNat k) = zfNat 1)
            (tuples V X (zfNat n))) := ZFSet.ext fun t ↦ by
      simp only [ZFSet.mem_sep, ZFSet.mem_union, ZFSet.mem_inter]
      constructor
      · rintro ⟨ht, he⟩
        have htf := (mem_tuples hx (zfNat_mem_omega n)).mp ht
        have hfj := (mem_cantorRealsIn.mp (hXsub (apply_mem_codomain htf (index_mem j)))).2
        have hbj := apply_mem_codomain hfj (zfNat_mem_omega k)
        rcases ZFSet.mem_insert_iff.mp hbj with h | h
        · exact .inr ⟨⟨ht, he ▸ h⟩, ⟨ht, h⟩⟩
        · exact .inl ⟨⟨ht, he ▸ ZFSet.mem_singleton.mp h⟩, ⟨ht, ZFSet.mem_singleton.mp h⟩⟩
      · rintro (⟨⟨ht, h1'⟩, ⟨_, h2'⟩⟩ | ⟨⟨ht, h1'⟩, ⟨_, h2'⟩⟩) <;>
          exact ⟨ht, h1'.trans h2'.symm⟩
    exact heq ▸ hu
  let S_fam := ZFSet.sep (fun A ↦ ∃ k ∈ ZFSet.omega.{u},
      A = tuples V X (zfNat n) \ ZFSet.sep (fun t ↦
        apply (apply t (zfNat i.val)) k = apply (apply t (zfNat j.val)) k)
        (tuples V X (zfNat n)))
    (powersetIn V (tuples V X (zfNat n)))
  have hS_eq : S_fam = ZFSet.sep (fun A ↦ ∃ k ∈ ZFSet.omega.{u},
      ∀ t ∈ tuples V X (zfNat n), t ∈ A ↔
        apply (apply t (zfNat i.val)) k ≠ apply (apply t (zfNat j.val)) k)
      (powersetIn V (tuples V X (zfNat n))) := ZFSet.ext fun A ↦ by
    simp only [S_fam, ZFSet.mem_sep]
    refine and_congr_right fun hAp ↦ exists_congr fun k ↦ and_congr_right fun _ ↦ ?_
    constructor
    · rintro rfl t htT; rw [ZFSet.mem_sdiff, ZFSet.mem_sep]
      exact ⟨fun ⟨_, hno⟩ he ↦ hno ⟨htT, he⟩, fun hne ↦ ⟨htT, fun ⟨_, he⟩ ↦ hne he⟩⟩
    · intro hall; ext t; rw [ZFSet.mem_sdiff, ZFSet.mem_sep]
      constructor
      · intro htA
        have htT := ((mem_powersetIn hTm).mp hAp).2 htA
        exact ⟨htT, fun ⟨_, he⟩ ↦ (hall t htT).mp htA he⟩
      · rintro ⟨htT, hno⟩; exact (hall t htT).mpr fun he ↦ hno ⟨htT, he⟩
  have hSm : S_fam ∈ V := by
    rw [hS_eq]
    have _ := hTm; have _ := omega_mem (M := V)
    have _ := TransitiveModel.trans hnm (index_mem i)
    have _ := TransitiveModel.trans hnm (index_mem j)
    exact sep_mem_of_definable (by zfdef [def_app, app_mem]) (powersetIn_mem hTm)
  have hScnt : IsCountableIn V S_fam := by
    have hdef : Definable2 V fun k A ↦
        k ∈ ZFSet.omega.{u} ∧ ∀ t ∈ tuples V X (zfNat n), t ∈ A ↔
          apply (apply t (zfNat i.val)) k ≠ apply (apply t (zfNat j.val)) k := by
      have _ := hTm; have _ := omega_mem (M := V)
      have _ := TransitiveModel.trans hnm (index_mem i)
      have _ := TransitiveModel.trans hnm (index_mem j)
      zfdef [def_app, app_mem]
    have hsub : ∀ k ∈ ZFSet.omega.{u},
        tuples V X (zfNat n) \ ZFSet.sep (fun t ↦
          apply (apply t (zfNat i.val)) k = apply (apply t (zfNat j.val)) k)
          (tuples V X (zfNat n)) ∈ S_fam := fun k hk ↦ by
      obtain ⟨m, rfl⟩ := mem_omega_iff.mp hk
      have hb := hdiff hsc.full (hbit m)
      exact ZFSet.mem_sep.mpr ⟨(mem_powersetIn hTm).mpr
        ⟨TransitiveModel.trans (borel_mem X hx _ hnm) hb, hsc.sub _ hb⟩, zfNat m, hk, rfl⟩
    obtain ⟨g, hgm, hgf, hgr⟩ := exists_selector_of_definable omega_mem hSm hdef fun k hk ↦
      ⟨_, hsub k hk, hk, fun t htT ↦ by
        rw [ZFSet.mem_sdiff, ZFSet.mem_sep]
        exact ⟨fun ⟨_, hno⟩ he ↦ hno ⟨htT, he⟩, fun hne ↦ ⟨htT, fun ⟨_, he⟩ ↦ hne he⟩⟩⟩
    have hsurj : ran g = S_fam := ZFSet.ext fun A ↦ by
      constructor
      · intro hA; obtain ⟨k, hk⟩ := mem_ran.mp hA
        exact (ZFSet.pair_mem_prod.mp (hgf.1 hk)).2
      · intro hA; obtain ⟨hAp, k, hk, hAeq⟩ := ZFSet.mem_sep.mp hA
        refine mem_ran.mpr ⟨k, ?_⟩
        have heq : apply g k = A := ZFSet.ext fun t ↦ by
          by_cases htT : t ∈ tuples V X (zfNat n)
          · rw [(hgr k hk).2 t htT, hAeq, ZFSet.mem_sdiff, ZFSet.mem_sep]
            exact ⟨fun hne ↦ ⟨htT, fun ⟨_, he⟩ ↦ hne he⟩,
              fun ⟨_, hno⟩ he ↦ hno ⟨htT, he⟩⟩
          · exact ⟨fun h ↦ (htT (((mem_powersetIn hTm).mp
                ((mem_powersetIn hTm).mpr (let h := ZFSet.mem_sep.mp (apply_mem_codomain hgf hk)
                  ⟨((mem_powersetIn hTm).mp h.1).1, ((mem_powersetIn hTm).mp h.1).2⟩))).2 h)).elim,
              fun h ↦ (htT (((mem_powersetIn hTm).mp hAp).2 h)).elim⟩
        exact heq ▸ pair_apply_mem (isFunction_of_isFunc hgf) ((dom_eq_of_isFunc hgf).symm ▸ hk)
    exact hsurj ▸ countable_range omega_mem (isCountableIn_omega (M := V)) hgm hgf
  have hSsub : ∀ A ∈ S_fam, A ∈ borel V X (zfNat n) := fun A hA ↦ by
    obtain ⟨_, k, hk, rfl⟩ := ZFSet.mem_sep.mp hA
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hk
    exact hdiff hsc.full (hbit m)
  have hcompl := hdiff hsc.full (hsc.join _ hSm hSsub hScnt)
  convert hcompl using 1
  ext t; simp only [ZFSet.mem_sep, ZFSet.mem_sdiff, ZFSet.mem_sUnion, S_fam]
  refine and_congr_right fun ht ↦ ?_
  have htf := (mem_tuples hx (zfNat_mem_omega n)).mp ht
  have hfi := (mem_cantorRealsIn.mp (hXsub (apply_mem_codomain htf (index_mem i)))).2
  have hfj := (mem_cantorRealsIn.mp (hXsub (apply_mem_codomain htf (index_mem j)))).2
  constructor
  · rintro he ⟨A, hAm, htA⟩
    obtain ⟨_, k, hk, rfl⟩ := hAm
    rw [ZFSet.mem_sdiff, ZFSet.mem_sep] at htA
    exact htA.2 ⟨ht, by rw [he]⟩
  · intro hno
    refine func_ext hfi hfj fun k hk ↦ ?_
    by_contra hne
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hk
    have hb := hdiff hsc.full (hbit m)
    exact hno ⟨_, ⟨(mem_powersetIn hTm).mpr
      ⟨TransitiveModel.trans (borel_mem X hx _ hnm) hb, hsc.sub _ hb⟩, zfNat m, hk, rfl⟩,
      ZFSet.mem_sdiff.mpr ⟨ht, fun h ↦ hne (ZFSet.mem_sep.mp h).2⟩⟩

set_option linter.longDeclaration false in
/-- Filter-based Case 2 `C_k ↾ B` preservation of `HasPosExt` (no `z_g ∈ tuples W X k`
required!). -/
theorem hasPosExt_of_borel_cone_filter {W : CTM.{u}} {X B : ZFSet.{u}} {k : ℕ}
    (hx : X ∈ W.carrier) (hB : B ∈ positives W.carrier X (zfNat k))
    (hpe : HasPosExt W.carrier X)
    {G : Set ZFSet.{u}}
    (hG : IsGeneric (restrictBelow hx (TransitiveModel.trans omega_mem (zfNat_mem_omega k)) hB) G)
    (hccc : HasCCC W.carrier
      (restrictBelow hx (TransitiveModel.trans omega_mem (zfNat_mem_omega k)) hB))
    (htuples_eq : ∀ m : ℕ,
      tuples (W.extend (restrictBelow hx
        (TransitiveModel.trans omega_mem (zfNat_mem_omega k)) hB) hG).carrier
        X (zfNat m) = tuples W.carrier X (zfNat m))
    (hread_borel : ∀ m : ℕ, ∀ S ∈ borel
        (W.extend (restrictBelow hx
          (TransitiveModel.trans omega_mem (zfNat_mem_omega k)) hB) hG).carrier
        X (zfNat m),
      ∃ R ∈ borel W.carrier X (zfNat (k + m)),
        ∀ t ∈ tuples W.carrier X (zfNat m),
          t ∈ S ↔ ZFSet.sep (fun z ↦ concatTuple k m z t ∈ R) B ∈ G) :
    HasPosExt (W.extend (restrictBelow hx
      (TransitiveModel.trans omega_mem (zfNat_mem_omega k)) hB) hG).carrier X := by
  let Q := restrictBelow hx (TransitiveModel.trans omega_mem (zfNat_mem_omega k)) hB
  let W' := (W.extend Q hG).carrier
  have hWW' : W.carrier ⊆ W' := subset_genericExtension Q hG.one_mem
  have hkm : zfNat.{u} k ∈ W.carrier := TransitiveModel.trans omega_mem (zfNat_mem_omega k)
  have hBsub : B ⊆ tuples W.carrier X (zfNat k) :=
    borel_sub hx hkm (mem_positives.mp hB).1
  intro r l S hS
  have hrm : zfNat.{u} r ∈ W.carrier := TransitiveModel.trans omega_mem (zfNat_mem_omega r)
  have hlm : zfNat.{u} l ∈ W.carrier := TransitiveModel.trans omega_mem (zfNat_mem_omega l)
  obtain ⟨R, hRb, hRiff⟩ := hread_borel (r + l) S hS
  let R' := ZFSet.sep (fun t ↦
      reindexTuple ((k + r) + l) (k + (r + l)) (fun i ↦ ⟨i.val, by omega⟩) t ∈ R)
    (tuples W.carrier X (zfNat ((k + r) + l)))
  have hR'b : R' ∈ borel W.carrier X (zfNat ((k + r) + l)) :=
    borel_reindex hx (fun i ↦ ⟨i.val, by omega⟩) hRb
  obtain ⟨D₀, hD₀m, hD₀X, hD₀c, hext⟩ := hpe (k + r) l R' hR'b
  have hD₀c' : IsCountableIn W' D₀ := let ⟨f, hfm, hfi⟩ := hD₀c; ⟨f, hWW' hfm, hfi⟩
  refine ⟨D₀, hWW' hD₀m, hD₀X, hD₀c', fun x hx_t ↦ ?_⟩
  have hx_t0 : x ∈ tuples W.carrier X (zfNat r) := by rwa [← htuples_eq r]
  have hrx := ran_tuple_countable_bt hx hx_t0
  have hrx' : IsCountableIn W' (ran x) := let ⟨f, hfm, hfi⟩ := hrx.2.2; ⟨f, hWW' hfm, hfi⟩
  constructor
  · intro hpos
    obtain ⟨y, hyt, hyd, hya, hyS⟩ := hpos (D₀ ∪ ran x) (union_mem (hWW' hD₀m) (hWW' hrx.1))
      (fun a ha ↦ (ZFSet.mem_union.mp ha).elim (hD₀X ·) (hrx.2.1 ·))
      (isCountableIn_union (hWW' hD₀m) (hWW' hrx.1) hD₀c' hrx')
    obtain ⟨_, hyS'⟩ := ZFSet.mem_sep.mp hyS
    refine ⟨y, hyt, hyd,
      fun i hi ha ↦ hya i hi (ZFSet.mem_union.mpr (.inl ha)),
      fun i hi j hj heq ↦ hya j hj (ZFSet.mem_union.mpr (.inr
        (mem_ran.mpr ⟨i, heq ▸ pair_apply_mem
          (isFunction_of_isFunc ((mem_tuples hx (zfNat_mem_omega r)).mp hx_t0))
          ((dom_eq_of_isFunc ((mem_tuples hx (zfNat_mem_omega r)).mp hx_t0)).symm ▸ hi)⟩))),
      hyS'⟩
  · rintro ⟨y, hyt, hyd, hya, hdisj, hyS⟩
    have hyt0 : y ∈ tuples W.carrier X (zfNat l) := by rwa [← htuples_eq l]
    have hct_xy : concatTuple r l x y ∈ tuples W.carrier X (zfNat (r + l)) :=
      concatTuple_mem_tuples hx hx_t0 hyt0
    let Q_y := ZFSet.sep (fun z ↦ concatTuple k (r + l) z (concatTuple r l x y) ∈ R) B
    have hQ_y_in : Q_y ∈ G := (hRiff _ hct_xy).mp hyS
    have hQ_y_pos : Q_y ∈ positives W.carrier X (zfNat k) :=
      (mem_restrictBelow.mp (hG.subset hQ_y_in)).1
    intro E hEm hEX hEc
    obtain ⟨E', hE'm, hEE', hE'X, hE'c⟩ := hasCCC_cover_countable_subset hccc hG hx hEm hEX hEc
    let m_rx : Fin (k + (r + l)) → Fin ((k + l) + r) := fun i ↦
      if h1 : i.val < k then ⟨i.val, by omega⟩
      else if h2 : i.val < k + r then ⟨(k + l) + (i.val - k), by omega⟩
      else ⟨k + (i.val - (k + r)), by omega⟩
    let R_x := ZFSet.sep (fun t ↦ reindexTuple ((k + l) + r) (k + (r + l)) m_rx t ∈ R)
      (tuples W.carrier X (zfNat ((k + l) + r)))
    let R_xy := ZFSet.sep (fun t ↦ concatTuple (k + l) r t x ∈ R_x)
      (tuples W.carrier X (zfNat (k + l)))
    have hRxy_b : R_xy ∈ borel W.carrier X (zfNat (k + l)) := by
      have hRxb := borel_reindex hx m_rx hRb
      let m_sw : Fin ((k + l) + r) → Fin (r + (k + l)) := fun i ↦
        if h : i.val < k + l then ⟨r + i.val, by omega⟩ else ⟨i.val - (k + l), by omega⟩
      have hfib := borel_fix_left_bt hx (borel_reindex hx m_sw hRxb) hx_t0
      have heq : R_xy = ZFSet.sep (fun t ↦ concatTuple r (k + l) x t ∈
          ZFSet.sep (fun u ↦ reindexTuple (r + (k + l)) ((k + l) + r) m_sw u ∈ R_x)
            (tuples W.carrier X (zfNat (r + (k + l))))) (tuples W.carrier X (zfNat (k + l))) := by
        ext t; simp only [R_xy, ZFSet.mem_sep]
        refine and_congr_right fun ht ↦ ?_
        have hsw : reindexTuple (r + (k + l)) ((k + l) + r) m_sw
            (concatTuple r (k + l) x t) = concatTuple (k + l) r t x := func_ext
          ((mem_tuples hx (zfNat_mem_omega ((k + l) + r))).mp
            (reindexTuple_mem_tuples hx m_sw (concatTuple_mem_tuples hx hx_t0 ht)))
          ((mem_tuples hx (zfNat_mem_omega ((k + l) + r))).mp
            (concatTuple_mem_tuples hx ht hx_t0)) fun idx hidx ↦ by
              obtain ⟨i, rfl⟩ := index_cases hidx
              rw [apply_reindexTuple]
              by_cases hi : i.val < k + l
              · have hm : (m_sw i).val = r + i.val := by simp [m_sw, hi]
                rw [hm, apply_concatTuple_add' (by omega), apply_concatTuple_lt' hi]
              · have hm : (m_sw i).val = i.val - (k + l) := by simp [m_sw, hi]
                have he : i.val = (k + l) + (i.val - (k + l)) := by omega
                rw [hm, apply_concatTuple_lt' (by omega), he,
                  apply_concatTuple_add' (by omega), Nat.add_sub_cancel_left]
        exact ⟨fun h ↦ ⟨concatTuple_mem_tuples hx hx_t0 ht, hsw.symm ▸ h⟩,
          fun ⟨_, h⟩ ↦ hsw ▸ h⟩
      rw [heq]; exact hfib
    let D_hit := ZFSet.sep (fun A ↦ ∃ y' ∈ tuples W.carrier X (zfNat l),
      Distinct (zfNat l) y' ∧ CaptureVertices.Avoids (zfNat l) y' (E' ∪ ran x) ∧
      ∀ z ∈ A, concatTuple k (r + l) z (concatTuple r l x y') ∈ R) Q.P
    have hDhit_m : D_hit ∈ W.carrier := by
      have _ := Q.P_mem; have _ := tuples_mem _ hx _ hlm; have _ := union_mem hE'm hrx.1
      have hkm' : zfNat.{u} (k + (r + l)) ∈ W.carrier :=
        TransitiveModel.trans omega_mem (zfNat_mem_omega (k + (r + l)))
      have hRm : R ∈ W.carrier := TransitiveModel.trans (borel_mem X hx _ hkm') hRb
      have hTklm : tuples W.carrier X (zfNat (k + (r + l))) ∈ W.carrier := tuples_mem _ hx _ hkm'
      have hTkm : tuples W.carrier X (zfNat k) ∈ W.carrier := tuples_mem _ hx _ hkm
      have hTlm : tuples W.carrier X (zfNat l) ∈ W.carrier := tuples_mem _ hx _ hlm
      have hxm : x ∈ W.carrier := TransitiveModel.trans (tuples_mem _ hx _ hrm) hx_t0
      have hnat : ∀ j : ℕ, zfNat.{u} j ∈ W.carrier := fun j ↦
        TransitiveModel.trans (M := W.carrier) omega_mem (zfNat_mem_omega j)
      have hfin_k : Definable3 W.carrier fun t y' z ↦
          ∀ i ∈ zfNat k, apply t i = apply z i := by zfdef [def_app, app_mem]
      have hfin_r : ∀ m : ℕ, Definable1 W.carrier fun t ↦
          ∀ i : Fin m, apply t (zfNat (k + i.val)) = apply x (zfNat i.val) := fun m ↦ by
        induction m with
        | zero =>
          have h0 : Definable1 W.carrier fun _ ↦ True := by zfdef
          exact h0.of_iff fun _ _ ↦ ⟨fun _ i ↦ i.elim0, fun _ ↦ trivial⟩
        | succ m ih =>
          have hlast : Definable1 W.carrier fun t ↦
              apply t (zfNat (k + m)) = apply x (zfNat m) := by
            have _ := hnat (k + m); have _ := hnat m; zfdef [def_app, app_mem]
          exact (ih.and hlast).of_iff fun _ _ ↦
            ⟨fun ⟨h1, h2⟩ i ↦ (Nat.lt_or_eq_of_le (Nat.le_of_lt_succ i.isLt)).elim
                (fun hlt ↦ h1 ⟨i.val, hlt⟩)
                (fun he ↦ (Fin.ext he : i = ⟨m, Nat.lt_succ_self m⟩) ▸ h2),
             fun h ↦ ⟨fun i ↦ h ⟨i.val, Nat.lt_succ_of_lt i.isLt⟩, h ⟨m, Nat.lt_succ_self m⟩⟩⟩
      have hfin_l : ∀ m : ℕ, Definable2 W.carrier fun t y' ↦
          ∀ j : Fin m, apply t (zfNat (k + r + j.val)) = apply y' (zfNat j.val) := fun m ↦ by
        induction m with
        | zero =>
          have h0 : Definable2 W.carrier fun _ _ ↦ True := by zfdef
          exact h0.of_iff fun _ _ ↦ ⟨fun _ j ↦ j.elim0, fun _ ↦ trivial⟩
        | succ m ih =>
          have hlast : Definable2 W.carrier fun t y' ↦
              apply t (zfNat (k + r + m)) = apply y' (zfNat m) := by
            have _ := hnat (k + r + m); have _ := hnat m; zfdef [def_app, app_mem]
          exact (ih.and hlast).of_iff fun _ _ ↦
            ⟨fun ⟨h1, h2⟩ j ↦ (Nat.lt_or_eq_of_le (Nat.le_of_lt_succ j.isLt)).elim
                (fun hlt ↦ h1 ⟨j.val, hlt⟩)
                (fun he ↦ (Fin.ext he : j = ⟨m, Nat.lt_succ_self m⟩) ▸ h2),
             fun h ↦ ⟨fun j ↦ h ⟨j.val, Nat.lt_succ_of_lt j.isLt⟩, h ⟨m, Nat.lt_succ_self m⟩⟩⟩
      have hmemR : Definable2 W.carrier fun y' z ↦
          z ∈ tuples W.carrier X (zfNat k) ∧ y' ∈ tuples W.carrier X (zfNat l) →
          concatTuple k (r + l) z (concatTuple r l x y') ∈ R := by
        have hfr := hfin_r r; have hfl := hfin_l l
        have hd : Definable2 W.carrier fun y' z ↦
            z ∈ tuples W.carrier X (zfNat k) ∧ y' ∈ tuples W.carrier X (zfNat l) →
            ∃ t ∈ R, t ∈ tuples W.carrier X (zfNat (k + (r + l))) ∧
              (∀ i ∈ zfNat k, apply t i = apply z i) ∧
              (∀ i : Fin r, apply t (zfNat (k + i.val)) = apply x (zfNat i.val)) ∧
              (∀ j : Fin l, apply t (zfNat (k + r + j.val)) = apply y' (zfNat j.val)) := by
          zfdef [hfin_k, hfr, hfl]
        exact hd.of_iff fun ρ _ ↦ imp_congr_right fun ⟨hz, hy'⟩ ↦ by
          have hct := concatTuple_mem_tuples hx hz (concatTuple_mem_tuples hx hx_t0 hy')
          constructor
          · rintro ⟨t, htR, htt, h1, h2, h3⟩
            have heq : t = concatTuple k (r + l) (ρ 1) (concatTuple r l x (ρ 0)) :=
              func_ext ((mem_tuples hx (zfNat_mem_omega (k + (r + l)))).mp htt)
                ((mem_tuples hx (zfNat_mem_omega (k + (r + l)))).mp hct) fun idx hidx ↦ by
                  obtain ⟨i, rfl⟩ := index_cases hidx
                  by_cases hi1 : i.val < k
                  · rw [apply_concatTuple_lt' hi1]; exact h1 _ (zfNat_mem_iff.mpr hi1)
                  · by_cases hi2 : i.val < k + r
                    · rw [show i.val = k + (i.val - k) by omega,
                        apply_concatTuple_add' (by omega), apply_concatTuple_lt' (by omega)]
                      exact h2 ⟨i.val - k, by omega⟩
                    · rw [show i.val = k + (i.val - k) by omega,
                        apply_concatTuple_add' (by omega),
                        show i.val - k = r + (i.val - k - r) by omega,
                        apply_concatTuple_add' (by omega)]
                      have := h3 ⟨i.val - k - r, by omega⟩
                      simpa [show k + r + (i.val - k - r) = k + (r + (i.val - k - r)) by omega]
                        using this
            rwa [← heq]
          · intro hm
            refine ⟨_, hm, hct,
              fun i hi ↦ by obtain ⟨q, rfl⟩ := index_cases hi; exact apply_concatTuple_lt' q.isLt,
              fun i ↦ by rw [apply_concatTuple_add' (by omega), apply_concatTuple_lt' i.isLt],
              fun j ↦ by
                rw [show k + r + j.val = k + (r + j.val) by omega,
                  apply_concatTuple_add' (by omega), apply_concatTuple_add' j.isLt]⟩
      have hd : Definable1 W.carrier fun A ↦
          A ∈ Q.P ∧ ∃ y' ∈ tuples W.carrier X (zfNat l),
            Distinct (zfNat l) y' ∧ CaptureVertices.Avoids (zfNat l) y' (E' ∪ ran x) ∧
            ∀ z ∈ A, z ∈ tuples W.carrier X (zfNat k) ∧ y' ∈ tuples W.carrier X (zfNat l) →
              concatTuple k (r + l) z (concatTuple r l x y') ∈ R := by
        unfold Distinct CaptureVertices.Avoids; zfdef [hmemR, def_app, app_mem]
      have heq : D_hit = ZFSet.sep (fun A ↦
          A ∈ Q.P ∧ ∃ y' ∈ tuples W.carrier X (zfNat l),
            Distinct (zfNat l) y' ∧ CaptureVertices.Avoids (zfNat l) y' (E' ∪ ran x) ∧
            ∀ z ∈ A, z ∈ tuples W.carrier X (zfNat k) ∧ y' ∈ tuples W.carrier X (zfNat l) →
              concatTuple k (r + l) z (concatTuple r l x y') ∈ R) Q.P :=
        ZFSet.ext fun A ↦ by
          simp only [D_hit, ZFSet.mem_sep]
          exact and_congr_right fun hA ↦
            ⟨fun ⟨y', hy', hd', ha', hall⟩ ↦ ⟨hA, y', hy', hd', ha', fun z hz _ ↦ hall z hz⟩,
             fun ⟨_, y', hy', hd', ha', hall⟩ ↦
              ⟨y', hy', hd', ha', fun z hz ↦
                hall z hz ⟨hBsub ((mem_restrictBelow.mp hA).2 hz), hy'⟩⟩⟩
      rw [heq]; exact sep_mem_of_definable hd Q.P_mem
    have hDhit_dense : ∀ A ∈ Q.P, Q.Le A Q_y → ∃ A' ∈ D_hit, Q.Le A' A := by
      intro A hA hAQ
      obtain ⟨hAp, hAB⟩ := mem_restrictBelow.mp hA
      have hAQsub : A ⊆ Q_y := (restrictBelow_le.mp hAQ).2.2.2.2
      let R_A := R_xy ∩ ZFSet.sep (fun t ↦
          reindexTuple (k + l) k (Fin.castLE (Nat.le_add_right k l)) t ∈ A)
        (tuples W.carrier X (zfNat (k + l)))
      have hRA_b : R_A ∈ borel W.carrier X (zfNat (k + l)) :=
        borel_inter hx (TransitiveModel.trans omega_mem (zfNat_mem_omega (k + l)))
          hRxy_b (borel_reindex hx _ (mem_positives.mp hAp).1)
      obtain ⟨D₁, hD₁m, hD₁X, hD₁c, hsw⟩ := hpe.pos_ext_swap hx k l hRA_b
      have hry := ran_tuple_countable_bt hx hyt0
      obtain ⟨z₀, hz₀t, hz₀d, hz₀a, hz₀A⟩ := (mem_positives.mp hAp).2
        (((D₀ ∪ D₁) ∪ ran x) ∪ ran y)
        (union_mem (union_mem (union_mem hD₀m hD₁m) hrx.1) hry.1)
        (fun a ha ↦ by
          rcases ZFSet.mem_union.mp ha with h1 | h2
          · rcases ZFSet.mem_union.mp h1 with h1' | h2'
            · exact (ZFSet.mem_union.mp h1').elim (hD₀X ·) (hD₁X ·)
            · exact hrx.2.1 h2'
          · exact hry.2.1 h2)
        (isCountableIn_union (union_mem (union_mem hD₀m hD₁m) hrx.1) hry.1
          (isCountableIn_union (union_mem hD₀m hD₁m) hrx.1
            (isCountableIn_union hD₀m hD₁m hD₀c hD₁c) hrx.2.2) hry.2.2)
      have hz₀R : concatTuple k (r + l) z₀ (concatTuple r l x y) ∈ R :=
        (ZFSet.mem_sep.mp (hAQsub hz₀A)).2
      have hz₀R' : concatTuple (k + r) l (concatTuple k r z₀ x) y ∈ R' := by
        refine ZFSet.mem_sep.mpr ⟨concatTuple_mem_tuples hx
          (concatTuple_mem_tuples hx hz₀t hx_t0) hyt0, ?_⟩
        have hre : reindexTuple ((k + r) + l) (k + (r + l)) (fun i ↦ ⟨i.val, by omega⟩)
            (concatTuple (k + r) l (concatTuple k r z₀ x) y) =
            concatTuple k (r + l) z₀ (concatTuple r l x y) :=
          func_ext ((mem_tuples hx (zfNat_mem_omega (k + (r + l)))).mp
            (reindexTuple_mem_tuples hx _ (concatTuple_mem_tuples hx
              (concatTuple_mem_tuples hx hz₀t hx_t0) hyt0)))
            ((mem_tuples hx (zfNat_mem_omega (k + (r + l)))).mp
              (concatTuple_mem_tuples hx hz₀t (concatTuple_mem_tuples hx hx_t0 hyt0)))
            fun idx hidx ↦ by
              obtain ⟨i, rfl⟩ := index_cases hidx; rw [apply_reindexTuple]; dsimp only
              by_cases h1 : i.val < k
              · rw [apply_concatTuple_lt' (Nat.lt_of_lt_of_le h1 (Nat.le_add_right k r)),
                  apply_concatTuple_lt' h1, apply_concatTuple_lt' h1]
              · by_cases h2 : i.val < k + r
                · rw [apply_concatTuple_lt' h2, show i.val = k + (i.val - k) by omega,
                    apply_concatTuple_add' (by omega), apply_concatTuple_add' (by omega),
                    apply_concatTuple_lt' (by omega)]
                · rw [show i.val = (k + r) + (i.val - (k + r)) by omega,
                    apply_concatTuple_add' (by omega),
                    show (k + r) + (i.val - (k + r)) = k + (r + (i.val - (k + r))) by omega,
                    apply_concatTuple_add' (by omega), apply_concatTuple_add' (by omega)]
        rwa [hre]
      have hfib_pos : Positive W.carrier X (zfNat l)
          (ZFSet.sep (fun w ↦ concatTuple (k + r) l (concatTuple k r z₀ x) w ∈ R')
            (tuples W.carrier X (zfNat l))) := by
        have hdisj_zxy : ∀ i ∈ zfNat (k + r), ∀ j ∈ zfNat l,
            apply (concatTuple k r z₀ x) i ≠ apply y j := by
          intro i hi j hj heq
          obtain ⟨q, rfl⟩ := index_cases hi
          by_cases hq : q.val < k
          · rw [apply_concatTuple_lt' hq] at heq
            have hmem_ry : apply z₀ (zfNat q.val) ∈ ran y :=
              mem_ran.mpr ⟨j, heq.symm ▸ pair_apply_mem
                (isFunction_of_isFunc ((mem_tuples hx (zfNat_mem_omega l)).mp hyt0))
                ((dom_eq_of_isFunc ((mem_tuples hx (zfNat_mem_omega l)).mp hyt0)).symm ▸ hj)⟩
            exact hz₀a _ (zfNat_mem_iff.mpr hq)
              (ZFSet.mem_union.mpr (.inr hmem_ry))
          · rw [show q.val = k + (q.val - k) by omega, apply_concatTuple_add' (by omega)] at heq
            exact hdisj _ (zfNat_mem_iff.mpr (by omega)) j hj heq
        exact (hext (concatTuple k r z₀ x) (concatTuple_mem_tuples hx hz₀t hx_t0)).mpr
          ⟨y, hyt0, hyd, hya, hdisj_zxy, hz₀R'⟩
      have hrz₀ := ran_tuple_countable_bt hx hz₀t
      obtain ⟨y', hy't, hy'd, hy'a, hy'mem⟩ := hfib_pos
        (((E' ∪ D₁) ∪ ran x) ∪ ran z₀)
        (union_mem (union_mem (union_mem hE'm hD₁m) hrx.1) hrz₀.1)
        (fun a ha ↦ by
          rcases ZFSet.mem_union.mp ha with h1 | h2
          · rcases ZFSet.mem_union.mp h1 with h1' | h2'
            · exact (ZFSet.mem_union.mp h1').elim (hE'X ·) (hD₁X ·)
            · exact hrx.2.1 h2'
          · exact hrz₀.2.1 h2)
        (isCountableIn_union (union_mem (union_mem hE'm hD₁m) hrx.1) hrz₀.1
          (isCountableIn_union (union_mem hE'm hD₁m) hrx.1
            (isCountableIn_union hE'm hD₁m hE'c hD₁c) hrx.2.2) hrz₀.2.2)
      have hz₀_RA : concatTuple k l z₀ y' ∈ R_A := by
        have hmemR' := (ZFSet.mem_sep.mp (ZFSet.mem_sep.mp hy'mem).2).2
        have hct := concatTuple_mem_tuples hx hz₀t hy't
        refine ZFSet.mem_inter.mpr ⟨ZFSet.mem_sep.mpr ⟨hct, ZFSet.mem_sep.mpr
          ⟨concatTuple_mem_tuples hx hct hx_t0, ?_⟩⟩, ZFSet.mem_sep.mpr ⟨hct, ?_⟩⟩
        · convert hmemR' using 1
          refine func_ext
            ((mem_tuples hx (zfNat_mem_omega (k + (r + l)))).mp
              (reindexTuple_mem_tuples hx _ (concatTuple_mem_tuples hx hct hx_t0)))
            ((mem_tuples hx (zfNat_mem_omega (k + (r + l)))).mp
              (reindexTuple_mem_tuples hx _
                (concatTuple_mem_tuples hx (concatTuple_mem_tuples hx hz₀t hx_t0) hy't)))
            fun idx hidx ↦ by
              obtain ⟨i, rfl⟩ := index_cases hidx
              rw [apply_reindexTuple, apply_reindexTuple]
              by_cases h1 : i.val < k
              · simp only [m_rx, h1, ↓reduceDIte]
                rw [apply_concatTuple_lt' (Nat.lt_of_lt_of_le h1 (Nat.le_add_right k l)),
                  apply_concatTuple_lt' h1,
                  apply_concatTuple_lt' (Nat.lt_of_lt_of_le h1 (Nat.le_add_right k r)),
                  apply_concatTuple_lt' h1]
              · by_cases h2 : i.val < k + r
                · simp only [m_rx, h1, h2, ↓reduceDIte]
                  rw [apply_concatTuple_add' (by omega), apply_concatTuple_lt' h2,
                    show i.val = k + (i.val - k) by omega,
                    apply_concatTuple_add' (by omega), Nat.add_sub_cancel_left]
                · simp only [m_rx, h1, h2, ↓reduceDIte]
                  rw [apply_concatTuple_lt' (by omega), apply_concatTuple_add' (by omega),
                    show i.val = (k + r) + (i.val - (k + r)) by omega,
                    apply_concatTuple_add' (by omega), Nat.add_sub_cancel_left]
        · have hdl_eq : reindexTuple (k + l) k (Fin.castLE (Nat.le_add_right k l))
              (concatTuple k l z₀ y') = z₀ := func_ext
            ((mem_tuples hx (zfNat_mem_omega k)).mp
              (reindexTuple_mem_tuples hx _ (concatTuple_mem_tuples hx hz₀t hy't)))
            ((mem_tuples hx (zfNat_mem_omega k)).mp hz₀t) fun idx hidx ↦ by
              obtain ⟨i, rfl⟩ := index_cases hidx
              rw [apply_reindexTuple]; exact apply_concatTuple_lt' i.isLt
          rwa [hdl_eq]
      let A' := ZFSet.sep (fun z ↦ concatTuple k l z y' ∈ R_A) (tuples W.carrier X (zfNat k))
      have hA'_pos : Positive W.carrier X (zfNat k) A' :=
        (hsw y' hy't).mpr ⟨z₀, hz₀t, hz₀d,
          fun i hi ha ↦ hz₀a i hi (ZFSet.mem_union.mpr (.inl (ZFSet.mem_union.mpr
            (.inl (ZFSet.mem_union.mpr (.inr ha)))))),
          fun q hq i hi heq ↦ hy'a q hq (ZFSet.mem_union.mpr (.inr
            (mem_ran.mpr ⟨i, heq.symm ▸ pair_apply_mem
              (isFunction_of_isFunc ((mem_tuples hx (zfNat_mem_omega k)).mp hz₀t))
              ((dom_eq_of_isFunc ((mem_tuples hx (zfNat_mem_omega k)).mp hz₀t)).symm ▸ hi)⟩))),
          hz₀_RA⟩
      have hA'_b : A' ∈ borel W.carrier X (zfNat k) := by
        let m_sw2 : Fin (k + l) → Fin (l + k) := fun i ↦
          if h : i.val < k then ⟨l + i.val, by omega⟩ else ⟨i.val - k, by omega⟩
        have hfib := borel_fix_left_bt hx (borel_reindex hx m_sw2 hRA_b) hy't
        have heq : A' = ZFSet.sep (fun z ↦ concatTuple l k y' z ∈
            ZFSet.sep (fun t ↦ reindexTuple (l + k) (k + l) m_sw2 t ∈ R_A)
              (tuples W.carrier X (zfNat (l + k)))) (tuples W.carrier X (zfNat k)) := by
          ext z; simp only [A', ZFSet.mem_sep]
          refine and_congr_right fun hzt ↦ ?_
          have hsw_eq : reindexTuple (l + k) (k + l) m_sw2 (concatTuple l k y' z) =
              concatTuple k l z y' := func_ext
            ((mem_tuples hx (zfNat_mem_omega (k + l))).mp
              (reindexTuple_mem_tuples hx m_sw2 (concatTuple_mem_tuples hx hy't hzt)))
            ((mem_tuples hx (zfNat_mem_omega (k + l))).mp
              (concatTuple_mem_tuples hx hzt hy't)) fun idx hidx ↦ by
                obtain ⟨i, rfl⟩ := index_cases hidx
                rw [apply_reindexTuple]
                by_cases hi : i.val < k
                · have hm : (m_sw2 i).val = l + i.val := by simp [m_sw2, hi]
                  rw [hm, apply_concatTuple_add' (by omega), apply_concatTuple_lt' hi]
                · have hm : (m_sw2 i).val = i.val - k := by simp [m_sw2, hi]
                  have he : i.val = k + (i.val - k) := by omega
                  rw [hm, apply_concatTuple_lt' (by omega), he,
                    apply_concatTuple_add' (by omega), Nat.add_sub_cancel_left]
          exact ⟨fun h ↦ ⟨concatTuple_mem_tuples hx hy't hzt, hsw_eq.symm ▸ h⟩,
            fun ⟨_, h⟩ ↦ hsw_eq ▸ h⟩
        rw [heq]; exact hfib
      have hA'_subA : A' ⊆ A := fun z hz ↦ by
        have hct := (ZFSet.mem_sep.mp (ZFSet.mem_inter.mp (ZFSet.mem_sep.mp hz).2).2).2
        have hzt := (ZFSet.mem_sep.mp hz).1
        have hdl_eq : reindexTuple (k + l) k (Fin.castLE (Nat.le_add_right k l))
            (concatTuple k l z y') = z := func_ext
          ((mem_tuples hx (zfNat_mem_omega k)).mp
            (reindexTuple_mem_tuples hx _ (concatTuple_mem_tuples hx hzt hy't)))
          ((mem_tuples hx (zfNat_mem_omega k)).mp hzt) fun idx hidx ↦ by
            obtain ⟨i, rfl⟩ := index_cases hidx
            rw [apply_reindexTuple]; exact apply_concatTuple_lt' i.isLt
        rwa [hdl_eq] at hct
      refine ⟨A', ZFSet.mem_sep.mpr ⟨mem_restrictBelow.mpr
        ⟨mem_positives.mpr ⟨hA'_b, hA'_pos⟩, fun _ hz ↦ hAB (hA'_subA hz)⟩,
        y', hy't, hy'd,
        fun i hi ha ↦ hy'a i hi ((ZFSet.mem_union.mp ha).elim
          (fun h ↦ ZFSet.mem_union.mpr (.inl (ZFSet.mem_union.mpr
            (.inl (ZFSet.mem_union.mpr (.inl h))))))
          (fun h ↦ ZFSet.mem_union.mpr (.inl (ZFSet.mem_union.mpr (.inr h))))), ?_⟩,
        restrictBelow_le.mpr ⟨mem_positives.mpr ⟨hA'_b, hA'_pos⟩,
          fun _ hz ↦ hAB (hA'_subA hz), hAp, hAB, hA'_subA⟩⟩
      intro z hz
      have hzt := (ZFSet.mem_sep.mp hz).1
      have hmemR := (ZFSet.mem_sep.mp
        (ZFSet.mem_sep.mp (ZFSet.mem_inter.mp (ZFSet.mem_sep.mp hz).2).1).2).2
      convert hmemR using 1
      refine func_ext
        ((mem_tuples hx (zfNat_mem_omega (k + (r + l)))).mp
          (concatTuple_mem_tuples hx hzt (concatTuple_mem_tuples hx hx_t0 hy't)))
        ((mem_tuples hx (zfNat_mem_omega (k + (r + l)))).mp
          (reindexTuple_mem_tuples hx _
            (concatTuple_mem_tuples hx (concatTuple_mem_tuples hx hzt hy't) hx_t0)))
        fun idx hidx ↦ by
          obtain ⟨i, rfl⟩ := index_cases hidx
          rw [apply_reindexTuple]
          by_cases h1 : i.val < k
          · simp only [m_rx, h1, ↓reduceDIte]
            rw [apply_concatTuple_lt' h1,
              apply_concatTuple_lt' (Nat.lt_of_lt_of_le h1 (Nat.le_add_right k l)),
              apply_concatTuple_lt' h1]
          · by_cases h2 : i.val < k + r
            · simp only [m_rx, h1, h2, ↓reduceDIte]
              rw [show i.val = k + (i.val - k) by omega,
                apply_concatTuple_add' (by omega), apply_concatTuple_lt' (by omega),
                apply_concatTuple_add' (by omega), Nat.add_sub_cancel_left]
            · simp only [m_rx, h1, h2, ↓reduceDIte]
              rw [show i.val = k + (i.val - k) by omega,
                apply_concatTuple_add' (by omega),
                show i.val - k = r + (i.val - k - r) by omega,
                apply_concatTuple_add' (by omega),
                apply_concatTuple_lt' (by omega),
                apply_concatTuple_add' (by omega)]
              congr 2; omega
    have hD_full_m : (D_hit ∪ ZFSet.sep (fun A ↦ ¬ Q.Compat A Q_y) Q.P) ∈ W.carrier :=
      union_mem hDhit_m (sep_mem_of_definable
        (by
          have _ := Q.P_mem; have _ := Q.le_mem
          have _ : Q_y ∈ W.carrier := TransitiveModel.trans (positives_mem hx hkm) hQ_y_pos
          zfdef [compat_def Q]) Q.P_mem)
    obtain ⟨A, hAG, hAD⟩ := hG.meets_dense _ hD_full_m fun A hA ↦ by
      by_cases hc : Q.Compat A Q_y
      · obtain ⟨w, hw, hwA, hwQ⟩ := hc
        obtain ⟨A', hA'D, hA'w⟩ := hDhit_dense w hw hwQ
        exact ⟨A', ZFSet.mem_union.mpr (.inl hA'D), hA'w.trans hwA⟩
      · exact ⟨A, ZFSet.mem_union.mpr (.inr (ZFSet.mem_sep.mpr ⟨hA, hc⟩)), Q.le_refl A hA⟩
    have hAD' : A ∈ D_hit := (ZFSet.mem_union.mp hAD).elim id fun hinc ↦
      ((ZFSet.mem_sep.mp hinc).2 (let ⟨w, hw, hwa, hwq⟩ := hG.directed hAG hQ_y_in
        ⟨w, hG.subset hw, hwa, hwq⟩)).elim
    obtain ⟨hAQ, y', hy't, hy'd, hy'a, hy'A⟩ := ZFSet.mem_sep.mp hAD'
    have hct_xy' := concatTuple_mem_tuples hx hx_t0 hy't
    have hQ_y'_b : ZFSet.sep (fun z ↦ concatTuple k (r + l) z (concatTuple r l x y') ∈ R) B ∈
        borel W.carrier X (zfNat k) := by
      let m_perm : Fin (k + (r + l)) → Fin ((r + l) + k) := fun i ↦
        if h : i.val < k then ⟨(r + l) + i.val, by omega⟩ else ⟨i.val - k, by omega⟩
      have hfib := borel_fix_left_bt hx (borel_reindex hx m_perm hRb) hct_xy'
      have heq : ZFSet.sep (fun z ↦ concatTuple k (r + l) z (concatTuple r l x y') ∈ R) B =
          B ∩ ZFSet.sep (fun z ↦ concatTuple (r + l) k (concatTuple r l x y') z ∈
            ZFSet.sep (fun t ↦ reindexTuple ((r + l) + k) (k + (r + l)) m_perm t ∈ R)
              (tuples W.carrier X (zfNat ((r + l) + k)))) (tuples W.carrier X (zfNat k)) := by
        ext z; simp only [ZFSet.mem_sep, ZFSet.mem_inter]
        constructor
        · rintro ⟨hzB, hzR⟩
          have hzt := hBsub hzB
          have hsw : reindexTuple ((r + l) + k) (k + (r + l)) m_perm
              (concatTuple (r + l) k (concatTuple r l x y') z) =
              concatTuple k (r + l) z (concatTuple r l x y') := func_ext
            ((mem_tuples hx (zfNat_mem_omega (k + (r + l)))).mp
              (reindexTuple_mem_tuples hx m_perm (concatTuple_mem_tuples hx hct_xy' hzt)))
            ((mem_tuples hx (zfNat_mem_omega (k + (r + l)))).mp
              (concatTuple_mem_tuples hx hzt hct_xy')) fun idx hidx ↦ by
                obtain ⟨i, rfl⟩ := index_cases hidx
                rw [apply_reindexTuple]
                by_cases hi : i.val < k
                · have hm : (m_perm i).val = (r + l) + i.val := by simp [m_perm, hi]
                  rw [hm, apply_concatTuple_add' (by omega), apply_concatTuple_lt' hi]
                · have hm : (m_perm i).val = i.val - k := by simp [m_perm, hi]
                  have he : i.val = k + (i.val - k) := by omega
                  rw [hm, apply_concatTuple_lt' (by omega), he,
                    apply_concatTuple_add' (by omega), Nat.add_sub_cancel_left]
          exact ⟨hzB, hzt, concatTuple_mem_tuples hx hct_xy' hzt, hsw.symm ▸ hzR⟩
        · rintro ⟨hzB, hzt, _, hzR⟩
          have hsw : reindexTuple ((r + l) + k) (k + (r + l)) m_perm
              (concatTuple (r + l) k (concatTuple r l x y') z) =
              concatTuple k (r + l) z (concatTuple r l x y') := func_ext
            ((mem_tuples hx (zfNat_mem_omega (k + (r + l)))).mp
              (reindexTuple_mem_tuples hx m_perm (concatTuple_mem_tuples hx hct_xy' hzt)))
            ((mem_tuples hx (zfNat_mem_omega (k + (r + l)))).mp
              (concatTuple_mem_tuples hx hzt hct_xy')) fun idx hidx ↦ by
                obtain ⟨i, rfl⟩ := index_cases hidx
                rw [apply_reindexTuple]
                by_cases hi : i.val < k
                · have hm : (m_perm i).val = (r + l) + i.val := by simp [m_perm, hi]
                  rw [hm, apply_concatTuple_add' (by omega), apply_concatTuple_lt' hi]
                · have hm : (m_perm i).val = i.val - k := by simp [m_perm, hi]
                  have he : i.val = k + (i.val - k) := by omega
                  rw [hm, apply_concatTuple_lt' (by omega), he,
                    apply_concatTuple_add' (by omega), Nat.add_sub_cancel_left]
          exact ⟨hzB, hsw ▸ hzR⟩
      rw [heq]; exact borel_inter hx hkm (mem_positives.mp hB).1 hfib
    have hA_sub : A ⊆ ZFSet.sep (fun z ↦ concatTuple k (r + l) z (concatTuple r l x y') ∈ R) B :=
      fun z hz ↦ ZFSet.mem_sep.mpr ⟨(mem_restrictBelow.mp hAQ).2 hz, hy'A z hz⟩
    have hQ_y'_pos : ZFSet.sep (fun z ↦ concatTuple k (r + l) z (concatTuple r l x y') ∈ R) B ∈
        positives W.carrier X (zfNat k) :=
      mem_positives.mpr ⟨hQ_y'_b, fun F hFm hFX hFc ↦
        let ⟨z, hz1, hz2, hz3, hz4⟩ :=
          (mem_positives.mp (mem_restrictBelow.mp hAQ).1).2 F hFm hFX hFc
        ⟨z, hz1, hz2, hz3, hA_sub hz4⟩⟩
    have hQ_y'_mem : ZFSet.sep (fun z ↦ concatTuple k (r + l) z (concatTuple r l x y') ∈ R) B ∈ G :=
      hG.upward hAG (mem_restrictBelow.mpr ⟨hQ_y'_pos, ZFSet.sep_subset⟩)
        (restrictBelow_le.mpr ⟨(mem_restrictBelow.mp hAQ).1, (mem_restrictBelow.mp hAQ).2,
          hQ_y'_pos, ZFSet.sep_subset, hA_sub⟩)
    exact ⟨y', by rwa [htuples_eq l], hy'd,
      fun i hi ha ↦ hy'a i hi (ZFSet.mem_union.mpr (.inl (hEE' ha))),
      ZFSet.mem_sep.mpr ⟨by rwa [htuples_eq l], (hRiff _ hct_xy').mpr hQ_y'_mem⟩⟩

/-- Preservation of `HasPosExt` across a Case 2 `C_l ↾ B` successor step. -/
theorem hasPosExt_borel_step {S : RemapStageData s c P_tag δ}
    {S' : RemapStageData s c P_tag (insert δ δ)}
    {X_b l_z : ZFSet.{u}} {k : ℕ} (hl_z : l_z = zfNat k) {B T : ℕ → ZFSet.{u}}
    (hδ : δ ∈ s.base.κ)
    (hres : ∀ n, restrict (S'.books n) δ = restrict (S.books n) δ)
    (tbl : ∀ n, BorelTable (normPoset (S.iters n).poset) X_b l_z (B n) (T n))
    (htest_iff : ∀ n, ∀ a ∈ (extraZeroLift s c n).P, ∀ u ∈ s.base.pool δ,
      ∀ e ∈ entries s.middle.carrier true, ∀ e' ∈ entries s.middle.carrier true,
      PairTest (S'.books n) δ a u e e' ↔
        ZFSet.pair (normElem (S.iters n).poset.one (ZFSet.pair a u)) (ZFSet.pair e e') ∈
          row s.middle.carrier (normPoset (S.iters n).poset).P
            (normPoset (S.iters n).poset).le (T n) true)
    (hXb : X_b = c.X)
    (hpe : ∀ G, ∀ hG : IsGeneric (S.iters 0).poset G,
      HasPosExt (s.middle.extend (S.iters 0).poset hG).carrier c.X)
    (hccc : ∀ G, ∀ hG : IsGeneric (S.iters 0).poset G,
      HasCCC (s.middle.extend (normPoset (S.iters 0).poset) (normFilter_generic hG)).carrier
        ((tbl 0).cone.poset (normFilter_generic hG)))
    (hread : ∀ G', ∀ _hG' : IsGeneric (S'.iters 0).poset G',
      let G := { p | p ∈ (S.iters 0).poset.P ∧ p ∈ G' }
      ∀ (hG : IsGeneric (S.iters 0).poset G),
      let hGn := normFilter_generic hG
      let Q := (tbl 0).cone.poset hGn
      let K := { A | A ∈ Q.P ∧ ∃ a u, ZFSet.pair a u ∈ G' ∧ δ ∈ dom u ∧
        val (normFilter (S.iters 0).poset G) (apply (T 0) (apply u δ)) ⊆ A }
      ∀ (hK : IsGeneric Q K),
      ∀ m : ℕ, ∀ S_b ∈ borel
        ((s.middle.extend (normPoset (S.iters 0).poset) hGn).extend Q hK).carrier
        c.X (zfNat m),
      ∃ R ∈ borel (s.middle.extend (normPoset (S.iters 0).poset) hGn).carrier c.X (zfNat (k + m)),
        ∀ t ∈ tuples (s.middle.extend (normPoset (S.iters 0).poset) hGn).carrier c.X (zfNat m),
          t ∈ S_b ↔
            ZFSet.sep (fun z ↦ concatTuple k m z t ∈ R)
              (val (normFilter (S.iters 0).poset G) (B 0)) ∈ K)
    {G' : Set ZFSet.{u}} (hG' : IsGeneric (S'.iters 0).poset G') :
    HasPosExt (s.middle.extend (S'.iters 0).poset hG').carrier c.X := by
  subst hXb; subst hl_z
  obtain ⟨hG, hK, heq⟩ := pair_borel_extension hδ hres tbl htest_iff 0 hG'
  have hEn := genericExtension_normFilter_eq hG
  let hW := s.middle.extend (normPoset (S.iters 0).poset) (normFilter_generic hG)
  have hxW : c.X ∈ hW.carrier := subset_genericExtension _ (normFilter_generic hG).one_mem
    (s.ground_sub c.mem_X)
  have hBpos := (tbl 0).cone.pos _ (normFilter_generic hG)
  let hW' := hW.extend ((tbl 0).cone.poset (normFilter_generic hG)) hK
  have hxW' : c.X ∈ hW'.carrier := subset_genericExtension _ hK.one_mem hxW
  have hres' := hasPosExt_of_borel_cone_filter (W := hW) hxW hBpos
    (cast_hasPosExt_ies hEn.symm (hpe _ hG)) hK (hccc _ hG)
    (fun m ↦ (tuples_eq hxW' (zfNat_mem_omega m)).trans (tuples_eq hxW (zfNat_mem_omega m)).symm)
    (hread G' hG' hG hK)
  exact cast_hasPosExt_ies heq.symm hres'

set_option linter.longDeclaration false in
/-- Filter-based Case 2 `C_k ↾ B` preservation of `CaptureTraces.Sections`. -/
theorem sections_of_borel_cone_filter {W : CTM.{u}} {X B : ZFSet.{u}} {k : ℕ}
    (hx : X ∈ W.carrier) (hXsub : X ⊆ cantorRealsIn W.carrier)
    (hB : B ∈ positives W.carrier X (zfNat k))
    (hsec : CaptureTraces.Sections W.carrier X)
    {G : Set ZFSet.{u}}
    (hG : IsGeneric (restrictBelow hx (TransitiveModel.trans omega_mem (zfNat_mem_omega k)) hB) G)
    (htuples_eq : ∀ m : ℕ,
      tuples (W.extend (restrictBelow hx
        (TransitiveModel.trans omega_mem (zfNat_mem_omega k)) hB) hG).carrier
        X (zfNat m) = tuples W.carrier X (zfNat m))
    (hread_borel : ∀ m : ℕ, ∀ S ∈ borel
        (W.extend (restrictBelow hx
          (TransitiveModel.trans omega_mem (zfNat_mem_omega k)) hB) hG).carrier
        X (zfNat m),
      ∃ R ∈ borel W.carrier X (zfNat (k + m)),
        ∀ t ∈ tuples W.carrier X (zfNat m),
          t ∈ S ↔ ZFSet.sep (fun z ↦ concatTuple k m z t ∈ R) B ∈ G) :
    CaptureTraces.Sections (W.extend (restrictBelow hx
      (TransitiveModel.trans omega_mem (zfNat_mem_omega k)) hB) hG).carrier X := by
  let Q := restrictBelow hx (TransitiveModel.trans omega_mem (zfNat_mem_omega k)) hB
  let W' := (W.extend Q hG).carrier
  have hWW' : W.carrier ⊆ W' := subset_genericExtension Q hG.one_mem
  have hkm : zfNat.{u} k ∈ W.carrier := TransitiveModel.trans omega_mem (zfNat_mem_omega k)
  have hBsub : B ⊆ tuples W.carrier X (zfNat k) := borel_sub hx hkm (mem_positives.mp hB).1
  intro n hn S hS
  obtain ⟨r, rfl⟩ := mem_omega_iff.mp hn
  have hrm : zfNat.{u} r ∈ W.carrier := TransitiveModel.trans omega_mem (zfNat_mem_omega r)
  have hkr1_m : zfNat.{u} (k + (r + 1)) ∈ W.carrier :=
    TransitiveModel.trans omega_mem (zfNat_mem_omega (k + (r + 1)))
  have hmore : more (zfNat.{u} r) = zfNat.{u} (r + 1) := rfl
  rw [hmore] at hS
  obtain ⟨R, hRb, hRiff⟩ := hread_borel (r + 1) S hS
  -- Exclude the diagonals `t_{k+r} = t_i` for `i < k`.
  have hR1b : ZFSet.sep (fun t ↦ t ∈ R ∧
      ∀ i : Fin k, apply t (zfNat (k + r)) ≠ apply t (zfNat i.val))
      (tuples W.carrier X (zfNat (k + (r + 1)))) ∈
      borel W.carrier X (zfNat (k + (r + 1))) := by
    have haux : ∀ m : ℕ, m ≤ k →
        ZFSet.sep (fun t ↦ t ∈ R ∧
          ∀ i : Fin m, apply t (zfNat (k + r)) ≠ apply t (zfNat i.val))
          (tuples W.carrier X (zfNat (k + (r + 1)))) ∈
        borel W.carrier X (zfNat (k + (r + 1))) := fun m ↦ by
      induction m with
      | zero =>
        intro _
        convert hRb using 1
        ext t; simp only [ZFSet.mem_sep]
        exact ⟨fun ⟨_, h, _⟩ ↦ h, fun h ↦ ⟨borel_sub hx hkr1_m hRb h, h, fun i ↦ i.elim0⟩⟩
      | succ m ih =>
        intro hle
        have hdiag := borel_diag_bt hx hXsub (n := k + (r + 1))
          ⟨k + r, by omega⟩ ⟨m, by omega⟩
        have hsc := borel_closed hx hkr1_m
        have hsub : ZFSet.sep (fun t ↦ t ∈ R ∧
            ∀ i : Fin m, apply t (zfNat (k + r)) ≠ apply t (zfNat i.val))
            (tuples W.carrier X (zfNat (k + (r + 1)))) ∩
            neg (tuples W.carrier X (zfNat (k + (r + 1))))
              (ZFSet.sep (fun t ↦ apply t (zfNat (k + r)) = apply t (zfNat m))
                (tuples W.carrier X (zfNat (k + (r + 1))))) ∈
            borel W.carrier X (zfNat (k + (r + 1))) :=
          borel_inter hx hkr1_m (ih (Nat.le_of_succ_le hle)) (hsc.compl _ hdiag)
        convert hsub using 1
        ext t; simp only [ZFSet.mem_sep, ZFSet.mem_inter, mem_neg]
        exact ⟨fun ⟨ht, hR, hall⟩ ↦ ⟨⟨ht, hR, fun i ↦ hall ⟨i.val, Nat.lt_succ_of_lt i.isLt⟩⟩,
            ht, fun h ↦ hall ⟨m, Nat.lt_succ_self m⟩ h.2⟩,
          fun ⟨⟨ht, hR, hall⟩, _, hne⟩ ↦ ⟨ht, hR, fun i ↦
            (Nat.lt_or_eq_of_le (Nat.le_of_lt_succ i.isLt)).elim
              (fun hlt ↦ hall ⟨i.val, hlt⟩)
              (fun he h ↦ hne ⟨ht, by simpa [he] using h⟩)⟩⟩
    exact haux k (le_refl k)
  let R1 := ZFSet.sep (fun t ↦ t ∈ R ∧
      ∀ i : Fin k, apply t (zfNat (k + r)) ≠ apply t (zfNat i.val))
    (tuples W.carrier X (zfNat (k + (r + 1))))
  have hR1' : R1 ∈ borel W.carrier X (more (zfNat.{u} (k + r))) := by
    have heq : more (zfNat.{u} (k + r)) = zfNat.{u} (k + (r + 1)) := by
      change insert (zfNat (k + r)) (zfNat (k + r)) = zfNat (k + (r + 1))
      rw [show k + (r + 1) = (k + r) + 1 by omega]; rfl
    rwa [heq]
  obtain ⟨Y, hYm, hYX, hYc, hhits⟩ :=
    hsec (zfNat (k + r)) (zfNat_mem_omega (k + r)) R1 hR1'
  refine ⟨Y, hWW' hYm, hYX, let ⟨f, hfm, hfi⟩ := hYc; ⟨f, hWW' hfm, hfi⟩, fun t htS ↦ ?_⟩
  have ht_t0 : t ∈ tuples W.carrier X (zfNat (r + 1)) := by
    have ht' := borel_sub (hWW' hx)
      (TransitiveModel.trans omega_mem (zfNat_mem_omega (r + 1))) hS htS
    rwa [htuples_eq (r + 1)] at ht'
  have htf := (mem_tuples hx (zfNat_mem_omega (r + 1))).mp ht_t0
  have hQt_in : ZFSet.sep (fun z ↦ concatTuple k (r + 1) z t ∈ R) B ∈ G := (hRiff t ht_t0).mp htS
  let y := apply t (zfNat r)
  have hyX : y ∈ X := apply_mem_codomain htf (index_mem ⟨r, Nat.lt_succ_self r⟩)
  have hym : y ∈ W.carrier := TransitiveModel.trans hx hyX
  let x_pref := ZFSet.sep (fun p ↦ ∃ i ∈ zfNat r, p = ZFSet.pair i (apply t i))
    (ZFSet.prod (zfNat r) X)
  have hx_t0 : x_pref ∈ tuples W.carrier X (zfNat r) := by
    have ht_fn := isFunction_of_isFunc htf
    have hx_sub : x_pref ⊆ ZFSet.prod (zfNat r) X := ZFSet.sep_subset
    have hx_m : x_pref ∈ W.carrier := by
      have _ := hrm; have _ := hx
      have _ : t ∈ W.carrier := TransitiveModel.trans
        (tuples_mem _ hx _ (TransitiveModel.trans omega_mem (zfNat_mem_omega (r + 1)))) ht_t0
      exact sep_mem_of_definable (by zfdef [def_app, app_mem]) (prod_mem hrm hx)
    refine (mem_tuples hx (zfNat_mem_omega r)).mpr ⟨hx_sub, fun i hi ↦ ?_⟩
    obtain ⟨j, rfl⟩ := index_cases hi
    refine ⟨apply t (zfNat j.val), ZFSet.mem_sep.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨hi, apply_mem_codomain htf (index_mem ⟨j.val, by omega⟩)⟩,
       zfNat j.val, hi, rfl⟩, fun v hv ↦ ?_⟩
    obtain ⟨_, i', _, hpair⟩ := ZFSet.mem_sep.mp hv
    obtain ⟨hi_eq, hv_eq⟩ := ZFSet.pair_inj.mp hpair; rw [hv_eq, ← hi_eq]
  have hrt : ran x_pref ⊆ X := fun a ha ↦ by
    obtain ⟨i, hi⟩ := mem_ran.mp ha
    exact (ZFSet.pair_mem_prod.mp (ZFSet.sep_subset hi)).2
  let Z := Y ∪ ran x_pref
  have hx_m : x_pref ∈ W.carrier := TransitiveModel.trans (tuples_mem _ hx _ hrm) hx_t0
  have hZm : Z ∈ W.carrier := union_mem hYm (ran_mem hx_m)
  have hZc : IsCountableIn W.carrier Z :=
    isCountableIn_union hYm (ran_mem hx_m) hYc (ran_tuple_countable_bt hx hx_t0).2.2
  -- Define `mkTuple y' := concatTuple r 1 x_pref (singleTuple y')`.
  let mkT (y' : ZFSet.{u}) : ZFSet.{u} := insert (ZFSet.pair (zfNat r) y') x_pref
  let Q_y' (y' : ZFSet.{u}) : ZFSet.{u} :=
    ZFSet.sep (fun z ↦ concatTuple k (r + 1) z (mkT y') ∈ R) B
  have hmkT_mem : ∀ y' ∈ X, mkT y' ∈ tuples W.carrier X (zfNat (r + 1)) := fun y' hy' ↦ by
    refine (mem_tuples hx (zfNat_mem_omega (r + 1))).mpr ⟨?_, ?_⟩
    · intro z hz
      rcases ZFSet.mem_insert_iff.mp hz with rfl | hzx
      · exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert _ _, hy'⟩
      · obtain ⟨i, hi, v, hv, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.sep_subset hzx)
        exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert_of_mem _ hi, hv⟩
    · intro i hi
      rcases ZFSet.mem_insert_iff.mp hi with rfl | hir
      · refine ⟨y', ZFSet.mem_insert _ _, fun v hv ↦ ?_⟩
        rcases ZFSet.mem_insert_iff.mp hv with he | hzx
        · exact (ZFSet.pair_inj.mp he).2
        · exact (ZFSet.mem_irrefl (zfNat r) (ZFSet.pair_mem_prod.mp (ZFSet.sep_subset hzx)).1).elim
      · obtain ⟨j, rfl⟩ := index_cases hir
        refine ⟨apply t (zfNat j.val), ZFSet.mem_insert_of_mem _ (ZFSet.mem_sep.mpr
          ⟨ZFSet.pair_mem_prod.mpr ⟨hir, apply_mem_codomain htf (index_mem ⟨j.val, by omega⟩)⟩,
           zfNat j.val, hir, rfl⟩), fun v hv ↦ ?_⟩
        rcases ZFSet.mem_insert_iff.mp hv with he | hzx
        · exact (ZFSet.mem_irrefl (zfNat r) ((ZFSet.pair_inj.mp he).1 ▸ hir)).elim
        · obtain ⟨_, i', _, hpair⟩ := ZFSet.mem_sep.mp hzx
          have := (ZFSet.pair_inj.mp hpair).1
          exact this ▸ (ZFSet.pair_inj.mp hpair).2
  have hQ_y'_b : ∀ y' ∈ X, Q_y' y' ∈ borel W.carrier X (zfNat k) := fun y' hy' ↦ by
    let m_perm : Fin (k + (r + 1)) → Fin ((r + 1) + k) := fun i ↦
      if h : i.val < k then ⟨(r + 1) + i.val, by omega⟩ else ⟨i.val - k, by omega⟩
    have hfib := borel_fix_left_bt hx (borel_reindex hx m_perm hRb) (hmkT_mem y' hy')
    have heq : Q_y' y' = B ∩ ZFSet.sep (fun z ↦ concatTuple (r + 1) k (mkT y') z ∈
        ZFSet.sep (fun u ↦ reindexTuple ((r + 1) + k) (k + (r + 1)) m_perm u ∈ R)
          (tuples W.carrier X (zfNat ((r + 1) + k)))) (tuples W.carrier X (zfNat k)) := by
      ext z; simp only [Q_y', ZFSet.mem_sep, ZFSet.mem_inter]
      constructor
      · rintro ⟨hzB, hzR⟩
        have hzt := hBsub hzB
        have hsw : reindexTuple ((r + 1) + k) (k + (r + 1)) m_perm
            (concatTuple (r + 1) k (mkT y') z) = concatTuple k (r + 1) z (mkT y') :=
          func_ext ((mem_tuples hx (zfNat_mem_omega (k + (r + 1)))).mp
            (reindexTuple_mem_tuples hx m_perm (concatTuple_mem_tuples hx (hmkT_mem y' hy') hzt)))
            ((mem_tuples hx (zfNat_mem_omega (k + (r + 1)))).mp
              (concatTuple_mem_tuples hx hzt (hmkT_mem y' hy'))) fun idx hidx ↦ by
              obtain ⟨i, rfl⟩ := index_cases hidx; rw [apply_reindexTuple]
              by_cases hi : i.val < k
              · simp [m_perm, hi, apply_concatTuple_add', apply_concatTuple_lt']
              · simp only [m_perm, hi, ↓reduceDIte]
                rw [apply_concatTuple_lt' (by omega),
                  show i.val = k + (i.val - k) by omega,
                  apply_concatTuple_add' (by omega), Nat.add_sub_cancel_left]
        exact ⟨hzB, hzt, concatTuple_mem_tuples hx (hmkT_mem y' hy') hzt, hsw.symm ▸ hzR⟩
      · rintro ⟨hzB, hzt, _, hzR⟩
        have hsw : reindexTuple ((r + 1) + k) (k + (r + 1)) m_perm
            (concatTuple (r + 1) k (mkT y') z) = concatTuple k (r + 1) z (mkT y') :=
          func_ext ((mem_tuples hx (zfNat_mem_omega (k + (r + 1)))).mp
            (reindexTuple_mem_tuples hx m_perm (concatTuple_mem_tuples hx (hmkT_mem y' hy') hzt)))
            ((mem_tuples hx (zfNat_mem_omega (k + (r + 1)))).mp
              (concatTuple_mem_tuples hx hzt (hmkT_mem y' hy'))) fun idx hidx ↦ by
              obtain ⟨i, rfl⟩ := index_cases hidx; rw [apply_reindexTuple]
              by_cases hi : i.val < k
              · simp [m_perm, hi, apply_concatTuple_add', apply_concatTuple_lt']
              · simp only [m_perm, hi, ↓reduceDIte]
                rw [apply_concatTuple_lt' (by omega),
                  show i.val = k + (i.val - k) by omega,
                  apply_concatTuple_add' (by omega), Nat.add_sub_cancel_left]
        exact ⟨hzB, hsw ▸ hzR⟩
    rw [heq]; exact borel_inter hx hkm (mem_positives.mp hB).1 hfib
  -- `z ∈ Q_y' y'` is definable on `y' ∈ Z` (`Z ⊆ X`).
  have hQy_def : Definable2 W.carrier fun y' z ↦ y' ∈ Z ∧ z ∈ Q_y' y' := by
    have _ : R ∈ W.carrier := TransitiveModel.trans (borel_mem X hx _ hkr1_m) hRb
    have _ : B ∈ W.carrier := TransitiveModel.trans (positives_mem hx hkm) hB
    have _ := hZm; have _ := hx_m
    have hnat : ∀ j : ℕ, zfNat.{u} j ∈ W.carrier := fun j ↦
      TransitiveModel.trans (M := W.carrier) omega_mem (zfNat_mem_omega j)
    have hmk_d : Definable2 W.carrier fun t' y' ↦ t' = mkT y' := by
      have _ := hnat r
      have hsub : Definable2 W.carrier fun t' y' ↦
          ∀ z ∈ W.carrier, z ∈ t' ↔ z = ZFSet.pair (zfNat r) y' ∨ z ∈ x_pref := by zfdef
      exact hsub.of_iff fun ρ hρ ↦ by
        change (∀ z ∈ W.carrier, z ∈ ρ 0 ↔ z = ZFSet.pair (zfNat r) (ρ 1) ∨ z ∈ x_pref) ↔
          ρ 0 = insert (ZFSet.pair (zfNat r) (ρ 1)) x_pref
        rw [internal_ext (hρ 0) (insert_mem (pair_mem (hnat r) (hρ 1)) hx_m)]
        exact forall₂_congr fun z _ ↦ by rw [ZFSet.mem_insert_iff]
    have hfl : ∀ m : ℕ, Definable2 W.carrier fun u t' ↦
        ∀ j : Fin m, apply u (zfNat (k + j.val)) = apply t' (zfNat j.val) := fun m ↦ by
      induction m with
      | zero =>
        have h0 : Definable2 W.carrier fun _ _ ↦ True := by zfdef
        exact h0.of_iff fun _ _ ↦ ⟨fun _ j ↦ j.elim0, fun _ ↦ trivial⟩
      | succ m ih =>
        have hlast : Definable2 W.carrier fun u t' ↦
            apply u (zfNat (k + m)) = apply t' (zfNat m) := by
          have _ := hnat (k + m); have _ := hnat m; zfdef [def_app, app_mem]
        exact (ih.and hlast).of_iff fun _ _ ↦
          ⟨fun ⟨h1, h2⟩ j ↦ (Nat.lt_or_eq_of_le (Nat.le_of_lt_succ j.isLt)).elim
              (fun hlt ↦ h1 ⟨j.val, hlt⟩)
              (fun he ↦ (Fin.ext he : j = ⟨m, Nat.lt_succ_self m⟩) ▸ h2),
           fun h ↦ ⟨fun j ↦ h ⟨j.val, Nat.lt_succ_of_lt j.isLt⟩, h ⟨m, Nat.lt_succ_self m⟩⟩⟩
    have hfr := hfl (r + 1)
    have _ := tuples_mem _ hx _ (hnat (r + 1))
    have _ := tuples_mem _ hx _ hkr1_m
    have hd : Definable2 W.carrier fun y' z ↦ y' ∈ Z ∧ z ∈ B ∧
        ∃ t' ∈ tuples W.carrier X (zfNat (r + 1)), t' = mkT y' ∧
          ∃ u ∈ R, u ∈ tuples W.carrier X (zfNat (k + (r + 1))) ∧
            (∀ i ∈ zfNat k, apply u i = apply z i) ∧
            (∀ j : Fin (r + 1), apply u (zfNat (k + j.val)) = apply t' (zfNat j.val)) := by
      zfdef [hmk_d, hfr, def_app, app_mem]
    exact hd.of_iff fun ρ _ ↦ by
      simp only [Q_y', ZFSet.mem_sep]
      refine and_congr_right fun hy'Z ↦ and_congr_right fun hzB ↦ ?_
      have hy'X : ρ 0 ∈ X := (ZFSet.mem_union.mp hy'Z).elim (hYX ·) (hrt ·)
      constructor
      · rintro ⟨t', ht', rfl, u, huR, hut, h1, h2⟩
        have heq : u = concatTuple k (r + 1) (ρ 1) (mkT (ρ 0)) :=
          func_ext ((mem_tuples hx (zfNat_mem_omega (k + (r + 1)))).mp hut)
            ((mem_tuples hx (zfNat_mem_omega (k + (r + 1)))).mp
              (concatTuple_mem_tuples hx (hBsub hzB) ht')) fun idx hidx ↦ by
                obtain ⟨i, rfl⟩ := index_cases hidx
                by_cases hi : i.val < k
                · rw [apply_concatTuple_lt' hi]; exact h1 _ (zfNat_mem_iff.mpr hi)
                · rw [show i.val = k + (i.val - k) by omega,
                    apply_concatTuple_add' (by omega)]
                  exact h2 ⟨i.val - k, by omega⟩
        rwa [← heq]
      · intro hmem
        exact ⟨mkT (ρ 0), hmkT_mem (ρ 0) hy'X, rfl, _, hmem,
          borel_sub hx hkr1_m hRb hmem,
          fun i hi ↦ by obtain ⟨q, rfl⟩ := index_cases hi; exact apply_concatTuple_lt' q.isLt,
          fun j ↦ apply_concatTuple_add' j.isLt⟩
  -- Density on `Q` deciding `∃ y' ∈ Z, A ⊆ Q_y'`.
  let D_sec := ZFSet.sep (fun A ↦
      (∃ y' ∈ Z, A ⊆ Q_y' y') ∨ ∀ y' ∈ Z, ¬ Positive W.carrier X (zfNat k) (A ∩ Q_y' y')) Q.P
  have hDsec_m : D_sec ∈ W.carrier := by
    have _ := Q.P_mem; have _ := hZm
    have _ : tuples W.carrier X (zfNat k) ∈ W.carrier := tuples_mem _ hx _ hkm
    have hpos_d : Definable1 W.carrier (Positive W.carrier X (zfNat k)) := by
      have hcnt := definable1_isCountableIn (M := W.carrier)
      unfold Positive Distinct CaptureVertices.Avoids; zfdef [hcnt, def_app, app_mem]
    have hD_d : Definable1 W.carrier fun A ↦
        (∃ y' ∈ Z, ∀ z ∈ A, y' ∈ Z ∧ z ∈ Q_y' y') ∨
        ∀ y' ∈ Z, ¬ ∃ C ∈ W.carrier, (∀ z ∈ W.carrier, z ∈ C ↔ z ∈ A ∧ (y' ∈ Z ∧ z ∈ Q_y' y')) ∧
          Positive W.carrier X (zfNat k) C := by zfdef [hQy_def, hpos_d]
    have hD_eq : ZFSet.sep (fun A ↦
        (∃ y' ∈ Z, ∀ z ∈ A, y' ∈ Z ∧ z ∈ Q_y' y') ∨
        ∀ y' ∈ Z, ¬ ∃ C ∈ W.carrier, (∀ z ∈ W.carrier, z ∈ C ↔ z ∈ A ∧ (y' ∈ Z ∧ z ∈ Q_y' y')) ∧
          Positive W.carrier X (zfNat k) C) Q.P = D_sec := by
      ext A; simp only [D_sec, ZFSet.mem_sep]
      refine and_congr_right fun hAP ↦ or_congr
        (exists_congr fun y' ↦ and_congr_right fun hy' ↦
          forall₂_congr fun z _ ↦ ⟨And.right, fun h ↦ ⟨hy', h⟩⟩)
        (forall₂_congr fun y' hy' ↦ not_congr ?_)
      have hy'X : y' ∈ X := (ZFSet.mem_union.mp hy').elim (hYX ·) (hrt ·)
      have hAm : A ∈ W.carrier := TransitiveModel.trans Q.P_mem hAP
      have hQm : Q_y' y' ∈ W.carrier :=
        TransitiveModel.trans (borel_mem X hx _ hkm) (hQ_y'_b y' hy'X)
      constructor
      · rintro ⟨C, hCm, hiff, hCp⟩
        have heq : C = A ∩ Q_y' y' := ZFSet.ext fun z ↦
          ⟨fun hz ↦ let ⟨h1, _, h2⟩ := (hiff z (TransitiveModel.trans hCm hz)).mp hz
            ZFSet.mem_inter.mpr ⟨h1, h2⟩,
           fun hz ↦ (hiff z (TransitiveModel.trans hAm (ZFSet.mem_inter.mp hz).1)).mpr
            ⟨(ZFSet.mem_inter.mp hz).1, hy', (ZFSet.mem_inter.mp hz).2⟩⟩
        exact heq ▸ hCp
      · intro hCp
        exact ⟨A ∩ Q_y' y', inter_mem hAm hQm, fun _ _ ↦ by
          simp only [ZFSet.mem_inter, hy', true_and], hCp⟩
    rw [← hD_eq]; exact sep_mem_of_definable hD_d Q.P_mem
  obtain ⟨A, hAG, hAD⟩ := hG.meets_dense D_sec hDsec_m fun A hA ↦ by
    by_cases hex : ∃ y' ∈ Z, Positive W.carrier X (zfNat k) (A ∩ Q_y' y')
    · obtain ⟨y', hy', hp⟩ := hex
      have hAB := (mem_restrictBelow.mp hA).2
      have hsubB : A ∩ Q_y' y' ⊆ B := fun _ hz ↦ hAB (ZFSet.mem_inter.mp hz).1
      have hAQ_pos : A ∩ Q_y' y' ∈ positives W.carrier X (zfNat k) :=
        mem_positives.mpr ⟨borel_inter hx hkm (mem_positives.mp (mem_restrictBelow.mp hA).1).1
          (hQ_y'_b y' ((ZFSet.mem_union.mp hy').elim (hYX ·) (hrt ·))), hp⟩
      exact ⟨A ∩ Q_y' y', ZFSet.mem_sep.mpr ⟨mem_restrictBelow.mpr ⟨hAQ_pos, hsubB⟩,
        .inl ⟨y', hy', fun _ hz ↦ (ZFSet.mem_inter.mp hz).2⟩⟩,
        restrictBelow_le.mpr ⟨hAQ_pos, hsubB, (mem_restrictBelow.mp hA).1, hAB,
          fun _ hz ↦ (ZFSet.mem_inter.mp hz).1⟩⟩
    · push Not at hex
      exact ⟨A, ZFSet.mem_sep.mpr ⟨hA, .inr hex⟩, Q.le_refl A hA⟩
  rcases (ZFSet.mem_sep.mp hAD).2 with ⟨y', hy', hsubQ⟩ | hno
  · have hy'X : y' ∈ X := (ZFSet.mem_union.mp hy').elim (hYX ·) (hrt ·)
    have hQpos : Q_y' y' ∈ positives W.carrier X (zfNat k) :=
      mem_positives.mpr ⟨hQ_y'_b y' hy'X, fun F hFm hFX hFc ↦
        let ⟨z, hz1, hz2, hz3, hz4⟩ :=
          (mem_positives.mp (mem_restrictBelow.mp (hG.subset hAG)).1).2 F hFm hFX hFc
        ⟨z, hz1, hz2, hz3, hsubQ hz4⟩⟩
    have hQin : Q_y' y' ∈ G := hG.upward hAG (mem_restrictBelow.mpr ⟨hQpos, ZFSet.sep_subset⟩)
      (restrictBelow_le.mpr ⟨(mem_restrictBelow.mp (hG.subset hAG)).1,
        (mem_restrictBelow.mp (hG.subset hAG)).2, hQpos, ZFSet.sep_subset, hsubQ⟩)
    have hmemS : mkT y' ∈ S := (hRiff (mkT y') (hmkT_mem y' hy'X)).mpr hQin
    refine ⟨mkT y', hmemS, fun i hi ↦ ?_, ?_⟩
    · obtain ⟨j, rfl⟩ := index_cases hi
      have hp : ZFSet.pair (zfNat j.val) (apply t (zfNat j.val)) ∈ mkT y' :=
        ZFSet.mem_insert_of_mem _ (ZFSet.mem_sep.mpr
          ⟨ZFSet.pair_mem_prod.mpr ⟨hi, apply_mem_codomain htf (index_mem ⟨j.val, by omega⟩)⟩,
           zfNat j.val, hi, rfl⟩)
      exact (apply_eq_of_mem (isFunction_of_isFunc
        ((mem_tuples hx (zfNat_mem_omega (r + 1))).mp (hmkT_mem y' hy'X))) hp).symm
    · have hval : apply (mkT y') (zfNat r) = y' :=
        apply_eq_of_mem (isFunction_of_isFunc
          ((mem_tuples hx (zfNat_mem_omega (r + 1))).mp (hmkT_mem y' hy'X))) (ZFSet.mem_insert _ _)
      rw [hval]
      rcases ZFSet.mem_union.mp hy' with hyY | hyx
      · exact .inl hyY
      · obtain ⟨i, hi⟩ := mem_ran.mp hyx
        obtain ⟨_, i', hi', hpair⟩ := ZFSet.mem_sep.mp hi
        obtain ⟨_, he⟩ := ZFSet.pair_inj.mp hpair
        exact .inr ⟨i', hi', he⟩
  · exfalso
    obtain ⟨w, hwG, hwa, hwq⟩ := hG.directed hAG hQt_in
    have hwpos := (mem_positives.mp (mem_restrictBelow.mp (hG.subset hwG)).1).2
    have hbad_def : Definable2 W.carrier fun y' E ↦
        E ⊆ X ∧ IsCountableIn W.carrier E ∧
        ∀ z ∈ A, (y' ∈ Z ∧ z ∈ Q_y' y') → z ∈ tuples W.carrier X (zfNat k) → Distinct (zfNat k) z →
          ¬ CaptureVertices.Avoids (zfNat k) z E := by
      have hcnt := definable1_isCountableIn (M := W.carrier)
      have _ : A ∈ W.carrier := TransitiveModel.trans Q.P_mem (hG.subset hAG)
      have _ : zfNat.{u} k ∈ W.carrier := hkm
      have _ : tuples W.carrier X (zfNat k) ∈ W.carrier := tuples_mem _ hx _ hkm
      have hd : Definable2 W.carrier fun y' E ↦
          E ⊆ X ∧ IsCountableIn W.carrier E ∧
          ∀ z ∈ A, (y' ∈ Z ∧ z ∈ Q_y' y') → z ∈ tuples W.carrier X (zfNat k) →
            (∀ i ∈ zfNat k, ∀ j ∈ zfNat k, apply z i = apply z j → i = j) →
            ¬ ∀ i ∈ zfNat k, apply z i ∉ E := by
        zfdef [hcnt, hQy_def, def_app, app_mem]
      exact hd
    obtain ⟨sel, hselm, hself, hselr⟩ := exists_selector_of_definable hZm (powersetIn_mem hx)
      hbad_def fun y' hy' ↦ by
        have hnp := hno y' hy'
        unfold Positive at hnp; push Not at hnp
        obtain ⟨E, hEm, hEX, hEc, hno'⟩ := hnp
        exact ⟨E, (mem_powersetIn hx).mpr ⟨hEm, hEX⟩, hEX, hEc,
          fun z hzA ⟨_, hzQ⟩ hzt hzd hza ↦ hno' z hzt hzd hza (ZFSet.mem_inter.mpr ⟨hzA, hzQ⟩)⟩
    let E := insert y (ZFSet.sUnion (ran sel))
    have hEm : E ∈ W.carrier := insert_mem hym (sUnion_mem (ran_mem hselm))
    have hEX : E ⊆ X := fun a ha ↦ (ZFSet.mem_insert_iff.mp ha).elim (· ▸ hyX) fun ha' ↦ by
      obtain ⟨F, hF, haF⟩ := ZFSet.mem_sUnion.mp ha'
      obtain ⟨y', hy'⟩ := mem_ran.mp hF
      exact ((mem_powersetIn hx).mp (ZFSet.pair_mem_prod.mp (hself.1 hy')).2).2 haF
    have hEc : IsCountableIn W.carrier E :=
      isCountableIn_insert hym (sUnion_mem (ran_mem hselm))
        (isCountableIn_sUnion_of_isCountableIn (ran_mem hselm)
          (countable_range hZm hZc hselm hself) fun F hF ↦ by
            obtain ⟨y', hy'⟩ := mem_ran.mp hF
            exact (apply_eq_of_mem (isFunction_of_isFunc hself) hy').symm ▸
              (hselr y' (ZFSet.pair_mem_prod.mp (hself.1 hy')).1).2.1)
    obtain ⟨z₀, hz₀t, hz₀d, hz₀a, hz₀w⟩ := hwpos E hEm hEX hEc
    have hz₀R : concatTuple k (r + 1) z₀ t ∈ R :=
      (ZFSet.mem_sep.mp ((restrictBelow_le.mp hwq).2.2.2.2 hz₀w)).2
    have hz₀R1 : concatTuple k (r + 1) z₀ t ∈ R1 := by
      refine ZFSet.mem_sep.mpr ⟨concatTuple_mem_tuples hx hz₀t ht_t0, hz₀R, fun i ↦ ?_⟩
      rw [show k + r = k + r from rfl, apply_concatTuple_add' (by omega),
        apply_concatTuple_lt' i.isLt]
      exact fun he ↦ hz₀a _ (zfNat_mem_iff.mpr i.isLt) (he ▸ ZFSet.mem_insert _ _)
    obtain ⟨u, huR1, hsame, hlast⟩ := hhits _ hz₀R1
    have hut := (ZFSet.mem_sep.mp huR1).1
    have huf := (mem_tuples hx (zfNat_mem_omega (k + (r + 1)))).mp hut
    have hlast_ne : ∀ i : Fin k, apply u (zfNat (k + r)) ≠ apply u (zfNat i.val) :=
      (ZFSet.mem_sep.mp huR1).2.2
    let y' := apply u (zfNat (k + r))
    have hy'Z : y' ∈ Z := by
      rcases hlast with hY | ⟨i, hi, heq⟩
      · exact ZFSet.mem_union.mpr (.inl hY)
      · obtain ⟨j, rfl⟩ := index_cases hi
        by_cases hj : j.val < k
        · exact (hlast_ne ⟨j.val, hj⟩ (by
            rw [heq, hsame _ (zfNat_mem_iff.mpr (by omega)),
              ← hsame _ (zfNat_mem_iff.mpr (by omega))])).elim
        · refine ZFSet.mem_union.mpr (.inr (mem_ran.mpr ⟨zfNat (j.val - k), ?_⟩))
          have hjk_lt : j.val - k < r := by omega
          have hu_eq : apply u (zfNat (k + r)) = apply t (zfNat (j.val - k)) := by
            rw [heq, show j.val = k + (j.val - k) by omega,
              apply_concatTuple_add' (Nat.lt_succ_of_lt hjk_lt), Nat.add_sub_cancel_left]
          exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_iff.mpr hjk_lt,
            by change apply u (zfNat (k + r)) ∈ X; rw [hu_eq]
               exact apply_mem_codomain htf (zfNat_mem_iff.mpr (Nat.lt_succ_of_lt hjk_lt))⟩,
            zfNat (j.val - k), zfNat_mem_iff.mpr hjk_lt, by rw [← hu_eq]⟩
    have hu_eq_ct : u = concatTuple k (r + 1) z₀ (mkT y') :=
      func_ext huf ((mem_tuples hx (zfNat_mem_omega (k + (r + 1)))).mp
        (concatTuple_mem_tuples hx hz₀t (hmkT_mem y' ((ZFSet.mem_union.mp hy'Z).elim
          (hYX ·) (hrt ·))))) fun idx hidx ↦ by
        obtain ⟨i, rfl⟩ := index_cases hidx
        by_cases hi : i.val < k
        · rw [apply_concatTuple_lt' hi, ← hsame _ (zfNat_mem_iff.mpr (by omega)),
            apply_concatTuple_lt' hi]
        · by_cases hr' : i.val < k + r
          · have hsub_lt : i.val - k < r := by omega
            have hadd_eq : i.val = k + (i.val - k) := by omega
            have h1 := apply_concatTuple_add' (l := k) (n := r + 1)
              (z_l := z₀) (v := mkT y') (Nat.lt_succ_of_lt hsub_lt)
            have h2 := apply_concatTuple_add' (l := k) (n := r + 1)
              (z_l := z₀) (v := t) (Nat.lt_succ_of_lt hsub_lt)
            rw [← hsame _ (zfNat_mem_iff.mpr (by omega)), hadd_eq, h1, h2]
            exact (apply_eq_of_mem (isFunction_of_isFunc
              ((mem_tuples hx (zfNat_mem_omega (r + 1))).mp
                (hmkT_mem y' ((ZFSet.mem_union.mp hy'Z).elim (hYX ·) (hrt ·)))))
              (ZFSet.mem_insert_of_mem _ (ZFSet.mem_sep.mpr
                ⟨ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_iff.mpr hsub_lt,
                  apply_mem_codomain htf (zfNat_mem_iff.mpr (Nat.lt_succ_of_lt hsub_lt))⟩,
                 zfNat (i.val - k), zfNat_mem_iff.mpr hsub_lt, rfl⟩))).symm
          · have he : i.val = k + r := by omega
            rw [he, apply_concatTuple_add' (Nat.lt_succ_self r)]
            exact (apply_eq_of_mem (isFunction_of_isFunc
              ((mem_tuples hx (zfNat_mem_omega (r + 1))).mp
                (hmkT_mem y' ((ZFSet.mem_union.mp hy'Z).elim (hYX ·) (hrt ·)))))
              (ZFSet.mem_insert _ _)).symm
    exact (hselr y' hy'Z).2.2 z₀ ((restrictBelow_le.mp hwa).2.2.2.2 hz₀w)
      ⟨hy'Z, ZFSet.mem_sep.mpr ⟨(mem_restrictBelow.mp (hG.subset hwG)).2 hz₀w,
        hu_eq_ct ▸ (ZFSet.mem_sep.mp huR1).2.1⟩⟩ hz₀t hz₀d fun i hi ha ↦
      hz₀a i hi (ZFSet.mem_insert_of_mem _ (ZFSet.mem_sUnion.mpr
        ⟨apply sel y', mem_ran.mpr ⟨y', pair_apply_mem (isFunction_of_isFunc hself)
          ((dom_eq_of_isFunc hself).symm ▸ hy'Z)⟩, ha⟩))

/-- Preservation of `CaptureTraces.Sections` across a Case 2 `C_l ↾ B` successor step. -/
theorem sections_borel_step {S : RemapStageData s c P_tag δ}
    {S' : RemapStageData s c P_tag (insert δ δ)}
    {X_b l_z : ZFSet.{u}} {k : ℕ} (hl_z : l_z = zfNat k) {B T : ℕ → ZFSet.{u}}
    (hδ : δ ∈ s.base.κ)
    (hres : ∀ n, restrict (S'.books n) δ = restrict (S.books n) δ)
    (tbl : ∀ n, BorelTable (normPoset (S.iters n).poset) X_b l_z (B n) (T n))
    (htest_iff : ∀ n, ∀ a ∈ (extraZeroLift s c n).P, ∀ u ∈ s.base.pool δ,
      ∀ e ∈ entries s.middle.carrier true, ∀ e' ∈ entries s.middle.carrier true,
      PairTest (S'.books n) δ a u e e' ↔
        ZFSet.pair (normElem (S.iters n).poset.one (ZFSet.pair a u)) (ZFSet.pair e e') ∈
          row s.middle.carrier (normPoset (S.iters n).poset).P
            (normPoset (S.iters n).poset).le (T n) true)
    (hXb : X_b = c.X)
    (hsec : ∀ G, ∀ hG : IsGeneric (S.iters 0).poset G,
      CaptureTraces.Sections (s.middle.extend (S.iters 0).poset hG).carrier c.X)
    (hread : ∀ G', ∀ _hG' : IsGeneric (S'.iters 0).poset G',
      let G := { p | p ∈ (S.iters 0).poset.P ∧ p ∈ G' }
      ∀ (hG : IsGeneric (S.iters 0).poset G),
      let hGn := normFilter_generic hG
      let Q := (tbl 0).cone.poset hGn
      let K := { A | A ∈ Q.P ∧ ∃ a u, ZFSet.pair a u ∈ G' ∧ δ ∈ dom u ∧
        val (normFilter (S.iters 0).poset G) (apply (T 0) (apply u δ)) ⊆ A }
      ∀ (hK : IsGeneric Q K),
      ∀ m : ℕ, ∀ S_b ∈ borel
        ((s.middle.extend (normPoset (S.iters 0).poset) hGn).extend Q hK).carrier
        c.X (zfNat m),
      ∃ R ∈ borel (s.middle.extend (normPoset (S.iters 0).poset) hGn).carrier c.X (zfNat (k + m)),
        ∀ t ∈ tuples (s.middle.extend (normPoset (S.iters 0).poset) hGn).carrier c.X (zfNat m),
          t ∈ S_b ↔
            ZFSet.sep (fun z ↦ concatTuple k m z t ∈ R)
              (val (normFilter (S.iters 0).poset G) (B 0)) ∈ K)
    {G' : Set ZFSet.{u}} (hG' : IsGeneric (S'.iters 0).poset G') :
    CaptureTraces.Sections (s.middle.extend (S'.iters 0).poset hG').carrier c.X := by
  subst hXb; subst hl_z
  obtain ⟨hG, hK, heq⟩ := pair_borel_extension hδ hres tbl htest_iff 0 hG'
  have hEn := genericExtension_normFilter_eq hG
  let hW := s.middle.extend (normPoset (S.iters 0).poset) (normFilter_generic hG)
  have hxW : c.X ∈ hW.carrier := subset_genericExtension _ (normFilter_generic hG).one_mem
    (s.ground_sub c.mem_X)
  have hXsubW : c.X ⊆ cantorRealsIn hW.carrier := fun v hv ↦ by
    obtain ⟨hvm, hvf⟩ := mem_cantorRealsIn.mp ((baseTowerLift s c).X_sub_cantor hv)
    exact mem_cantorRealsIn.mpr ⟨subset_genericExtension _ (normFilter_generic hG).one_mem hvm, hvf⟩
  have hBpos := (tbl 0).cone.pos _ (normFilter_generic hG)
  let hW' := hW.extend ((tbl 0).cone.poset (normFilter_generic hG)) hK
  have hxW' : c.X ∈ hW'.carrier := subset_genericExtension _ hK.one_mem hxW
  have hres' := sections_of_borel_cone_filter (W := hW) hxW hXsubW hBpos
    (cast_sections_ies hEn.symm (hsec _ hG)) hK
    (fun m ↦ (tuples_eq hxW' (zfNat_mem_omega m)).trans (tuples_eq hxW (zfNat_mem_omega m)).symm)
    (hread G' hG' hG hK)
  exact cast_sections_ies heq.symm hres'

/-- Preservation of `LocalizesIn` across a Case 2 `C_l ↾ B` successor step
(given localization of the cone forcing `C_l ↾ B` over `s.middle[G]`,
matching `extensions.md` lines 132–145 and `step_fan`'s `hlists`). -/
theorem localizes_borel_step {S : RemapStageData s c P_tag δ}
    {S' : RemapStageData s c P_tag (insert δ δ)}
    {X_b l_z : ZFSet.{u}} {B T : ℕ → ZFSet.{u}}
    (hδ : δ ∈ s.base.κ)
    (hres : ∀ n, restrict (S'.books n) δ = restrict (S.books n) δ)
    (tbl : ∀ n, BorelTable (normPoset (S.iters n).poset) X_b l_z (B n) (T n))
    (htest_iff : ∀ n, ∀ a ∈ (extraZeroLift s c n).P, ∀ u ∈ s.base.pool δ,
      ∀ e ∈ entries s.middle.carrier true, ∀ e' ∈ entries s.middle.carrier true,
      PairTest (S'.books n) δ a u e e' ↔
        ZFSet.pair (normElem (S.iters n).poset.one (ZFSet.pair a u)) (ZFSet.pair e e') ∈
          row s.middle.carrier (normPoset (S.iters n).poset).P
            (normPoset (S.iters n).poset).le (T n) true)
    (hloc : ∀ G, ∀ hG : IsGeneric (S.iters 0).poset G,
      LocalizesIn (widths s.middle.carrier) (Bound s.middle.carrier) s.middle.carrier
        (s.middle.extend (S.iters 0).poset hG).carrier)
    (hloc_cone : ∀ G', ∀ _hG' : IsGeneric (S'.iters 0).poset G',
      let G := { p | p ∈ (S.iters 0).poset.P ∧ p ∈ G' }
      ∀ (hG : IsGeneric (S.iters 0).poset G),
      let hGn := normFilter_generic hG
      let Q := (tbl 0).cone.poset hGn
      let K := { A | A ∈ Q.P ∧ ∃ a u, ZFSet.pair a u ∈ G' ∧ δ ∈ dom u ∧
        val (normFilter (S.iters 0).poset G) (apply (T 0) (apply u δ)) ⊆ A }
      ∀ (hK : IsGeneric Q K),
      LocalizesIn (widths s.middle.carrier) (Bound s.middle.carrier)
        (s.middle.extend (normPoset (S.iters 0).poset) hGn).carrier
        ((s.middle.extend (normPoset (S.iters 0).poset) hGn).extend Q hK).carrier)
    {G' : Set ZFSet.{u}} (hG' : IsGeneric (S'.iters 0).poset G') :
    LocalizesIn (widths s.middle.carrier) (Bound s.middle.carrier) s.middle.carrier
      (s.middle.extend (S'.iters 0).poset hG').carrier := by
  obtain ⟨hG, hK, heq⟩ := pair_borel_extension hδ hres tbl htest_iff 0 hG'
  have hEn := genericExtension_normFilter_eq hG
  have hloc1 := cast_localizesIn_ies hEn.symm (hloc _ hG)
  have hloc2 := hloc_cone G' hG' hG hK
  let hW := s.middle.extend (normPoset (S.iters 0).poset) (normFilter_generic hG)
  exact cast_localizesIn_ies heq.symm
    (LocalizesIn.trans (W := hW.carrier) (W' := (hW.extend _ hK).carrier)
      (fun _ h ↦ h) (subset_genericExtension _ (normFilter_generic hG).one_mem)
      (fun _ hb ↦ hb.pow) hloc1 hloc2)

end TopologyByExample.Forcing.CaptureWideModels
