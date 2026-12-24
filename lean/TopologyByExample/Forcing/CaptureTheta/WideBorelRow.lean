/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureTheta.WideRows

/-!
# Unified entry-inclusion rows (`L`, `C_l ↾ B`) and `ω₂` `DirectSystem` equivalence

We supply two clean building blocks for the wide `ω₂`-length iteration:

1. `borelTest`, `borelTest_def`, `iter_pushBorel`: adds any coordinate
   whose entries `e ∈ entries M.carrier true` are interpreted via a `J.poset`-name
   `μ` as sets ordered by reverse inclusion (subsuming both Case 2 `C_l ↾ B`
   positive-filter guides and wide Laver-fan `L` coordinates via
   `CaptureIteration.mix`).
2. `iter_directSystem_generic_eq`: for `δ = aleph2In M.carrier`, every
   `I.poset`-generic filter `G` induces a canonically equivalent generic
   filter `G'` for `(directSystemOfIter I h0).poset` with identical generic
   extension and matching stage generics `stageFilter γ hγ G' = C.project γ G`,
   letting `CaptureWideModels.Endpoints.realised_qset_noTree_of_directSystem`
   apply directly to `I.poset`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureTheta

open TransitiveModel CaptureVertices CapturePatterns CaptureWide
open CaptureIteration CaptureIteration.Plan

variable {M : CTM.{u}} {C : Plan M.carrier true}
  {f δ j : ZFSet.{u}}

/-! ### 1. Unified entry-inclusion row (`L` and `C_l ↾ B`) -/

/-- Test relation for an entry-inclusion coordinate (`L` fan or `C_l ↾ B`):
`u` forces `apply μ e ⊆ apply μ e'` (so `e` is stronger than `e'`). -/
def borelTest (P : ForcingPoset M.carrier) (μ : ZFSet.{u})
    (u e e' : ZFSet.{u}) : Prop :=
  u ∈ P.P ∧ ∀ G, IsGeneric P G → u ∈ G →
    apply (val G μ) e ⊆ apply (val G μ) e'

/-- Uniform formula expressing `apply (ρ 2) (ρ 0) ⊆ apply (ρ 2) (ρ 1)`. -/
private theorem uniform_apply_sub_br :
    ∃ φ : ZFFormula, ∀ (V : Set ZFSet.{u}) [TransitiveModel V] (ρ : ℕ → ZFSet.{u}),
      (∀ i, ρ i ∈ V) →
      (Realize V φ ρ ↔ apply (ρ 2) (ρ 0) ⊆ apply (ρ 2) (ρ 1)) := by
  have hmem_app : ∀ (V : Set ZFSet.{u}) [TransitiveModel V] (x f i : ZFSet.{u}),
      f ∈ V → i ∈ V → x ∈ V →
      (x ∈ apply f i ↔ ∃ b ∈ V, ZFSet.pair i b ∈ f ∧ x ∈ b) :=
    fun V _ x f i hf _ _ ↦ by
      rw [apply, ZFSet.mem_sUnion]
      exact ⟨fun ⟨b, hb, hx⟩ ↦ ⟨b, trans (ran_mem hf) (ZFSet.mem_sep.mp hb).1,
          (ZFSet.mem_sep.mp hb).2, hx⟩,
        fun ⟨b, _, hb, hx⟩ ↦ ⟨b, ZFSet.mem_sep.mpr ⟨mem_ran.mpr ⟨i, hb⟩, hb⟩, hx⟩⟩
  let φ : ZFFormula :=
    .all (.imp
      (.ex (.and (.ex (.and (ZFFormula.isPair 3 1 0) (.mem 0 5))) (.mem 1 0)))
      (.ex (.and (.ex (.and (ZFFormula.isPair 4 1 0) (.mem 0 5))) (.mem 1 0))))
  refine ⟨φ, fun V _ ρ hρ ↦ ?_⟩
  have hVtr : IsTransitiveClass V := fun _ _ hx hy ↦ trans hx hy
  have hiff : ∀ (i x : ZFSet.{u}), i ∈ V → x ∈ V →
      ((∃ b ∈ V, (∃ pr ∈ V, pr = ZFSet.pair i b ∧ pr ∈ ρ 2) ∧ x ∈ b) ↔
        x ∈ apply (ρ 2) i) := fun i x hi hx ↦ by
    rw [hmem_app V x (ρ 2) i (hρ 2) hi hx]
    refine exists_congr fun b ↦ and_congr_right fun hb ↦ and_congr_left fun _ ↦ ?_
    exact ⟨fun ⟨_, _, he, hm⟩ ↦ he ▸ hm,
      fun hm ↦ ⟨ZFSet.pair i b, pair_mem hi hb, rfl, hm⟩⟩
  have hreal : Realize V φ ρ ↔ ∀ x ∈ V,
      (∃ b ∈ V, (∃ pr ∈ V, pr = ZFSet.pair (ρ 0) b ∧ pr ∈ ρ 2) ∧ x ∈ b) →
      (∃ b ∈ V, (∃ pr ∈ V, pr = ZFSet.pair (ρ 1) b ∧ pr ∈ ρ 2) ∧ x ∈ b) := by
    simp only [φ, realize_all, realize_imp, realize_ex, realize_and, realize_mem]
    refine forall₂_congr fun x _ ↦ imp_congr ?_ ?_ <;>
      refine exists_congr fun b ↦ and_congr_right fun _ ↦
        and_congr (exists_congr fun pr ↦ and_congr_right fun hpr ↦
          and_congr_left fun _ ↦ ZFFormula.realize_isPair hVtr hpr) Iff.rfl
  rw [hreal]
  constructor
  · intro h x hx
    have hxV := trans (apply_mem (hρ 2) (hρ 0)) hx
    exact (hiff (ρ 1) x (hρ 1) hxV).mp (h x hxV ((hiff (ρ 0) x (hρ 0) hxV).mpr hx))
  · intro h x hxV hx
    exact (hiff (ρ 1) x (hρ 1) hxV).mpr (h ((hiff (ρ 0) x (hρ 0) hxV).mp hx))

/-- `borelTest` is definable in `M.carrier` via the forcing relation. -/
theorem borelTest_def (P : ForcingPoset M.carrier) {μ : ZFSet.{u}} (hμ : Name P μ) :
    Definable3 M.carrier (borelTest P μ) := by
  obtain ⟨φ, hφ⟩ := uniform_apply_sub_br.{u}
  have hdef_chk := definable2_check (M := M.carrier) P.one_mem
  have hdef_f := definable3_forces_two P φ 1 (fun _ ↦ μ) (fun _ ↦ hμ.mem)
  have hPm := P.P_mem
  have hdef : Definable3 M.carrier fun u e e' ↦
      u ∈ P.P ∧ ∃ ce ∈ M.carrier, ce = check P.one e ∧
      ∃ ce' ∈ M.carrier, ce' = check P.one e' ∧
      Forces P φ u (fun i ↦ if i = 0 then ce else if i = 1 then ce'
        else if i < 1 + 2 then μ else ∅) := by
    zfdef [hdef_chk, hdef_f]
  refine hdef.of_iff fun ρ hρ ↦ ?_
  let u := ρ 0; let e := ρ 1; let e' := ρ 2
  let r : ℕ → ZFSet.{u} := fun i ↦ if i = 0 then check P.one e
    else if i = 1 then check P.one e' else if i < 1 + 2 then μ else ∅
  have hrm : ∀ i, r i ∈ M.carrier := fun
    | 0 => check_mem P.one_mem (hρ 1)
    | 1 => check_mem P.one_mem (hρ 2)
    | 2 => hμ.mem
    | _ + 3 => empty_mem M.carrier
  have hrN : ∀ i, IsName P.P (r i) := fun
    | 0 => isName_check P.one_mem_P e
    | 1 => isName_check P.one_mem_P e'
    | 2 => hμ.isName
    | _ + 3 => isName_empty P.P
  have h0 : r 0 = check P.one e := by simp [r]
  have h1 : r 1 = check P.one e' := by simp [r]
  have h2 : r 2 = μ := by simp [r]
  constructor
  · rintro ⟨hu, ce, _, hce, ce', _, hce', hf⟩
    subst hce; subst hce'
    refine ⟨hu, fun G hG huG ↦ ?_⟩
    have htr := (forces_iff_forall_generic M P φ hu hrm hrN).mp hf G hG huG
    have hval := (hφ (M.extend P hG).carrier (val G ∘ r)
      fun i ↦ ⟨r i, hrm i, hrN i, rfl⟩).mp htr
    simp only [Function.comp_apply, h0, h1, h2, val_check hG.one_mem] at hval
    exact hval
  · rintro ⟨hu, hall⟩
    refine ⟨hu, check P.one e, check_mem P.one_mem (hρ 1), rfl,
      check P.one e', check_mem P.one_mem (hρ 2), rfl, ?_⟩
    refine (forces_iff_forall_generic M P φ hu hrm hrN).mpr fun G hG huG ↦ ?_
    refine (hφ (M.extend P hG).carrier (val G ∘ r)
      fun i ↦ ⟨r i, hrm i, hrN i, rfl⟩).mpr ?_
    simp only [Function.comp_apply, h0, h1, h2, val_check hG.one_mem]
    exact hall G hG huG

/-- Extend `J : C.Iter f j` by an entry-inclusion coordinate (`L` fan or
`C_l ↾ B` Borel step) given a `J.poset`-name `μ` whose fibers under each
guide `n ∈ C.indices` are closed under forced binary meets. -/
theorem iter_pushBorel (J : C.Iter f j) (hj : j ∈ C.κ)
    {μ : ZFSet.{u}} (hμ : Name J.poset μ)
    (hmeet : ∀ n ∈ C.indices, ∀ ξ ∈ aleph1In M.carrier, ∀ η ∈ aleph1In M.carrier,
      ∃ ζ ∈ aleph1In M.carrier, ∀ u ∈ C.pool j,
        borelTest J.poset μ u (ZFSet.pair n ζ) (ZFSet.pair n ξ) ∧
        borelTest J.poset μ u (ZFSet.pair n ζ) (ZFSet.pair n η)) :
    ∃ y ∈ wideRows C,
      C.Iter (insert (ZFSet.pair j y) (restrict f j)) (insert j j) ∧
      ∀ u ∈ C.pool j, ∀ e ∈ CaptureIteration.entries M.carrier true,
        ∀ e' ∈ CaptureIteration.entries M.carrier true,
        Test (insert (ZFSet.pair j y) (restrict f j)) j u e e' ↔
          borelTest J.poset μ u e e' := by
  have hT_def := borelTest_def J.poset hμ
  let y := rowOfTest C j (borelTest J.poset μ)
  have hlaw : C.Law (insert (ZFSet.pair j y) (restrict f j)) j :=
    law_of_test_row J
      (fun u hu _ _ ↦ ⟨hu, fun _ _ _ _ hx ↦ hx⟩)
      (fun u _ _ _ _ _ _ _ h1 h2 ↦
        ⟨h1.1, fun G hG huG x hx ↦ h2.2 G hG huG (h1.2 G hG huG hx)⟩)
      (fun u hu v hv huv _ _ _ _ h1 ↦
        ⟨hu, fun G hG huG ↦ h1.2 G hG
          (hG.upward huG hv (CaptureIteration.Plan.mem_rel.mpr
            ⟨mem_pool.mp hu, mem_pool.mp hv, huv⟩))⟩)
      (fun n hn ξ hξ η hη ↦ by
        obtain ⟨ζ, hζ, h⟩ := hmeet n hn ξ hξ η hη
        exact ⟨ζ, hζ, fun u hu ↦ ⟨(h u hu).1, (h u hu).2⟩⟩)
  exact ⟨y, rowOfTest_mem_rows J hT_def,
    iter_pushLaw J hj (rowOfTest_mem J hT_def) hlaw, fun u hu e he e' he' ↦ by
      change ZFSet.pair u (ZFSet.pair e e') ∈ apply _ j ↔ _
      rw [apply_insert_restrict_self J, mem_rowOfTest]
      exact ⟨fun h ↦ h.2.2.2, fun h ↦ ⟨hu, he, he', h⟩⟩⟩

/-! ### 2. Forcing equivalence between `I.poset` and `(directSystemOfIter I h0).poset` at `ω₂` -/

/-- Canonical image of an `I.poset`-filter inside `(directSystemOfIter I h0).poset`. -/
def iterToDS (I : C.Iter f δ) (h0 : (∅ : ZFSet.{u}) ∈ δ)
    (G : Set ZFSet.{u}) : Set ZFSet.{u} :=
  { z ∈ (directSystemOfIter I h0).poset.P |
    ∃ i ∈ δ, ∃ p ∈ G, p ∈ C.pool i ∧ z = ZFSet.pair i p }

/-- Helper: ordering on `(directSystemOfIter I h0).poset` matches `I.poset.Le`. -/
theorem directSystemOfIter_le_iff (I : C.Iter f δ) (h0 : (∅ : ZFSet.{u}) ∈ δ)
    {i j p q : ZFSet.{u}} (hi : i ∈ δ) (hj : j ∈ δ)
    (hp : p ∈ C.pool i) (hq : q ∈ C.pool j) :
    (directSystemOfIter I h0).poset.Le (ZFSet.pair i p) (ZFSet.pair j q) ↔
      I.poset.Le p q := by
  let S := directSystemOfIter I h0
  rw [S.poset_le]
  constructor
  · rintro ⟨_, _, i₁, hi₁, p₁, hp₁, j₁, hj₁, q₁, hq₁, he₁, he₂, k, hk, hik, hjk, hle⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he₁
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he₂
    change (I.stage k hk).poset.Le (apply (idFunc (C.pool i)) p)
      (apply (idFunc (C.pool j)) q) at hle
    rw [CapturePatterns.System.eval_id hp, CapturePatterns.System.eval_id hq] at hle
    exact I.lift_le (I.stage k hk) (I.ord.isTransitive k hk) hle
  · intro hle
    obtain ⟨k, hk, hik, hjk⟩ := S.ord_max hi hj
    have hpk : p ∈ C.pool k := mem_pool.mpr ((mem_pool.mp hp).mono hik)
    have hqk : q ∈ C.pool k := mem_pool.mpr ((mem_pool.mp hq).mono hjk)
    refine ⟨S.mem_carrier.mpr ⟨i, hi, p, hp, rfl⟩, S.mem_carrier.mpr ⟨j, hj, q, hq, rfl⟩,
      i, hi, p, hp, j, hj, q, hq, rfl, rfl, k, hk, hik, hjk, ?_⟩
    change (I.stage k hk).poset.Le (apply (idFunc (C.pool i)) p)
      (apply (idFunc (C.pool j)) q)
    rw [CapturePatterns.System.eval_id hp, CapturePatterns.System.eval_id hq]
    have hl := I.cut_le (I.stage k hk) hle
    rw [(mem_pool.mp hp).cut_eq hik, (mem_pool.mp hq).cut_eq hjk] at hl
    exact hl

/-- Every `I.poset`-generic filter `G` at `δ = aleph2In M.carrier` induces a
generic filter `G' = iterToDS I h0 G` for `(directSystemOfIter I h0).poset`
with identical generic extension and matching stage generics! -/
theorem iter_directSystem_generic_eq (I : C.Iter f δ)
    (hδ : δ = aleph2In M.carrier) (h0 : (∅ : ZFSet.{u}) ∈ δ)
    {G : Set ZFSet.{u}} (hG : IsGeneric I.poset G) :
    let S := directSystemOfIter I h0
    let G' := iterToDS I h0 G
    ∃ hG' : IsGeneric S.poset G',
      (M.extend S.poset hG').carrier = (M.extend I.poset hG).carrier ∧
      ∀ γ (hγ : γ ∈ δ), S.stageFilter γ hγ G' = C.project γ G := by
  intro S G'
  have hG'_filt : IsFilter S.poset G' := by
    refine ⟨fun _ h ↦ h.1, ?_, ?_, ?_⟩
    · refine ⟨S.poset.one_mem_P, ∅, h0, I.poset.one, hG.one_mem,
        (I.stage ∅ h0).poset.one_mem_P, rfl⟩
    · intro a b ha hbS hab
      obtain ⟨_, i, hi, p, hpG, hpP, rfl⟩ := ha
      obtain ⟨j, hj, q, hqP, rfl⟩ := S.mem_carrier.mp hbS
      have hle := (directSystemOfIter_le_iff I h0 hi hj hpP hqP).mp hab
      exact ⟨hbS, j, hj, q, hG.upward hpG (I.mem_iff.mpr ((mem_pool.mp hqP).mono
        (I.ord.isTransitive j hj))) hle, hqP, rfl⟩
    · intro a b ha hb
      obtain ⟨_, i, hi, p, hpG, hpP, rfl⟩ := ha
      obtain ⟨_, j, hj, q, hqG, hqP, rfl⟩ := hb
      obtain ⟨r, hrG, hrp, hrq⟩ := hG.directed hpG hqG
      obtain ⟨k, hk, hrk⟩ := iter_support_bounded_omega2 I hδ (hG.subset hrG)
      have hrm : ZFSet.pair k r ∈ G' :=
        ⟨S.mem_carrier.mpr ⟨k, hk, r, hrk, rfl⟩, k, hk, r, hrG, hrk, rfl⟩
      exact ⟨ZFSet.pair k r, hrm,
        (directSystemOfIter_le_iff I h0 hk hi hrk hpP).mpr hrp,
        (directSystemOfIter_le_iff I h0 hk hj hrk hqP).mpr hrq⟩
  have hG'_gen : IsGeneric S.poset G' := by
    refine ⟨hG'_filt, fun D hDm hDd ↦ ?_⟩
    let D₀ := ZFSet.sep (fun p ↦ ∃ i ∈ δ, p ∈ C.pool i ∧ ZFSet.pair i p ∈ D) I.poset.P
    have hD₀m : D₀ ∈ M.carrier := by
      have _ := I.mem; have _ := C.reservoir_mem
      exact sep_mem_of_definable (by zfdef [C.pool_def, C.pool_internal]) I.poset.P_mem
    have hD₀d : I.poset.IsDense D₀ := fun p hp ↦ by
      obtain ⟨i, hi, hpi⟩ := iter_support_bounded_omega2 I hδ hp
      obtain ⟨z, hzD, hzp⟩ := hDd (ZFSet.pair i p)
        (S.mem_carrier.mpr ⟨i, hi, p, hpi, rfl⟩)
      obtain ⟨j, hj, q, hqj, rfl⟩ := S.mem_carrier.mp (hzp.mem_left)
      have hqp := (directSystemOfIter_le_iff I h0 hj hi hqj hpi).mp hzp
      exact ⟨q, ZFSet.mem_sep.mpr ⟨hqp.mem_left, j, hj, hqj, hzD⟩, hqp⟩
    obtain ⟨p, hpG, hpD₀⟩ := hG.meets_dense D₀ hD₀m hD₀d
    obtain ⟨_, i, hi, hpi, hipD⟩ := ZFSet.mem_sep.mp hpD₀
    exact ⟨ZFSet.pair i p, ⟨S.mem_carrier.mpr ⟨i, hi, p, hpi, rfl⟩,
      i, hi, p, hpG, hpi, rfl⟩, hipD⟩
  have hstage : ∀ γ (hγ : γ ∈ δ), S.stageFilter γ hγ G' = C.project γ G := by
    intro γ hγ; ext p
    constructor
    · intro hp
      have hpP : p ∈ C.pool γ := hp.1
      rw [S.mem_stageFilter_iff γ hγ hG'_gen hpP] at hp
      obtain ⟨_, i, hi, q, hqG, hqP, heq⟩ := hp
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
      exact ⟨hpP, hqG⟩
    · rintro ⟨hpP, hpG⟩
      rw [S.mem_stageFilter_iff γ hγ hG'_gen hpP]
      exact ⟨S.mem_carrier.mpr ⟨γ, hγ, p, hpP, rfl⟩, γ, hγ, p, hpG, hpP, rfl⟩
  -- Equality of extensions via mutual translation of names:
  have hsub1 : (M.extend S.poset hG'_gen).carrier ⊆ (M.extend I.poset hG).carrier := by
    have hG_set : genericSet I.poset G ∈ (M.extend I.poset hG).carrier :=
      genericSet_mem_genericExtension I.poset hG.toIsFilter
    have hG'_in : genericSet S.poset G' ∈ (M.extend I.poset hG).carrier := by
      let W := (M.extend I.poset hG).carrier
      have hWm_S : S.poset.P ∈ W := subset_genericExtension I.poset hG.one_mem S.poset.P_mem
      have hWm_δ : δ ∈ W := subset_genericExtension I.poset hG.one_mem I.mem
      have hWm_R : C.reservoir ∈ W := subset_genericExtension I.poset hG.one_mem C.reservoir_mem
      have hWm_G : genericSet I.poset G ∈ W := hG_set
      have h_eq : genericSet S.poset G' = ZFSet.sep
          (fun z ↦ ∃ i ∈ δ, ∃ p ∈ genericSet I.poset G,
            p ∈ C.reservoir ∧ dom p ⊆ i ∧ z = ZFSet.pair i p) S.poset.P := by
        ext z; rw [mem_genericSet hG'_gen.subset, ZFSet.mem_sep]
        exact and_congr_right fun _ ↦ exists_congr fun i ↦ and_congr_right fun _ ↦
          exists_congr fun p ↦ ⟨fun ⟨hp, hpi, hz⟩ ↦
            ⟨(mem_genericSet hG.subset).mpr hp, (ZFSet.mem_sep.mp hpi).1,
              (ZFSet.mem_sep.mp hpi).2, hz⟩,
            fun ⟨hp, hres, hdom, hz⟩ ↦
              ⟨(mem_genericSet hG.subset).mp hp, ZFSet.mem_sep.mpr ⟨hres, hdom⟩, hz⟩⟩
      rw [h_eq]
      have hdef : Definable1 W fun z ↦
          ∃ i ∈ δ, ∃ p ∈ genericSet I.poset G,
            p ∈ C.reservoir ∧ dom p ⊆ i ∧ z = ZFSet.pair i p := by
        have hdom_sub : Definable2 W fun p i ↦ ∀ x ∈ W, (∃ y ∈ W, ZFSet.pair x y ∈ p) → x ∈ i := by
          zfdef
        have hdef' : Definable1 W fun z ↦
            ∃ i ∈ δ, ∃ p ∈ genericSet I.poset G,
              p ∈ C.reservoir ∧ (∀ x ∈ W, (∃ y ∈ W, ZFSet.pair x y ∈ p) → x ∈ i) ∧
              z = ZFSet.pair i p := by
          zfdef [hdom_sub]
        refine hdef'.of_iff fun ρ _ ↦
          exists_congr fun i ↦ and_congr_right fun hi ↦
          exists_congr fun p ↦ and_congr_right fun hp ↦
          and_congr_right fun _ ↦ and_congr_left fun _ ↦ ?_
        have hpm := trans hWm_G hp
        constructor
        · intro hall x hx
          obtain ⟨y, hy⟩ := mem_dom.mp hx
          have hxm := TransitiveModel.trans (TransitiveModel.trans hpm hy)
            (ZFSet.mem_pair.mpr (.inl rfl))
          exact hall x (TransitiveModel.trans hxm (ZFSet.mem_singleton.mpr rfl))
            ⟨y, TransitiveModel.trans (TransitiveModel.trans (TransitiveModel.trans hpm hy)
              (ZFSet.mem_pair.mpr (.inr rfl))) (ZFSet.mem_pair.mpr (.inr rfl)), hy⟩
        · intro hsub x _ ⟨y, _, hy⟩
          exact hsub (mem_dom.mpr ⟨y, hy⟩)
      exact sep_mem_of_definable hdef hWm_S
    rintro x ⟨τ, hτM, _, rfl⟩
    exact val_mem_of_transitiveModel hG'_in (fun p ↦ mem_genericSet hG'_gen.subset)
      (subset_genericExtension I.poset hG.one_mem hτM)
  have hsub2 : (M.extend I.poset hG).carrier ⊆ (M.extend S.poset hG'_gen).carrier := by
    have hG_in : genericSet I.poset G ∈ (M.extend S.poset hG'_gen).carrier := by
      let W := (M.extend S.poset hG'_gen).carrier
      have hWm_δ : δ ∈ W := subset_genericExtension S.poset hG'_gen.one_mem I.mem
      have hWm_I : I.poset.P ∈ W := subset_genericExtension S.poset hG'_gen.one_mem I.poset.P_mem
      have hWm_G' : genericSet S.poset G' ∈ W :=
        genericSet_mem_genericExtension S.poset hG'_gen.toIsFilter
      have h_eq : genericSet I.poset G = ZFSet.sep
          (fun p ↦ ∃ i ∈ δ, ZFSet.pair i p ∈ genericSet S.poset G') I.poset.P := by
        ext p; rw [mem_genericSet hG.subset, ZFSet.mem_sep]
        constructor
        · intro hp
          obtain ⟨i, hi, hpi⟩ := iter_support_bounded_omega2 I hδ (hG.subset hp)
          exact ⟨hG.subset hp, i, hi, (mem_genericSet hG'_gen.subset).mpr
            ⟨S.mem_carrier.mpr ⟨i, hi, p, hpi, rfl⟩, i, hi, p, hp, hpi, rfl⟩⟩
        · rintro ⟨_, i, hi, hmem⟩
          obtain ⟨_, _, _, q, hqG, _, heq⟩ := (mem_genericSet hG'_gen.subset).mp hmem
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
          exact hqG
      rw [h_eq]
      have hdef : Definable1 W fun p ↦ ∃ i ∈ δ, ZFSet.pair i p ∈ genericSet S.poset G' := by
        have hpair : Definable3 W fun i p z ↦ z = ZFSet.pair i p := by zfdef
        have hdef' : Definable1 W fun p ↦
            ∃ i ∈ δ, ∃ z ∈ genericSet S.poset G', z = ZFSet.pair i p := by
          zfdef [hpair]
        exact hdef'.of_iff fun ρ _ ↦
          exists_congr fun i ↦ and_congr_right fun _ ↦
          ⟨fun ⟨z, hz, he⟩ ↦ he ▸ hz, fun hm ↦ ⟨_, hm, rfl⟩⟩
      exact sep_mem_of_definable hdef hWm_I
    rintro x ⟨τ, hτM, _, rfl⟩
    exact val_mem_of_transitiveModel hG_in (fun p ↦ mem_genericSet hG.subset)
      (subset_genericExtension S.poset hG'_gen.one_mem hτM)
  exact ⟨hG'_gen, Set.Subset.antisymm hsub1 hsub2, hstage⟩

end TopologyByExample.Forcing.CaptureTheta
