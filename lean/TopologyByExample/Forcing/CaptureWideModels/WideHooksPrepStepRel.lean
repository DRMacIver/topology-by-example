/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.WideRecursion
public import TopologyByExample.Forcing.CaptureWideModels.WideHooksPrepCfOmega
public import TopologyByExample.Forcing.FormulaMeta.ElemTactic

/-!
# Concrete definable recursion relation `stepRel` for `WideStepHooks`

Provides the concrete `Definable3` recursion relation `stepRel`, together with
`stepRel_def`, `stepRel_total`, `stepRel_state`, and the `WideStepHooks`
assembler matching `WideRecursion.WideStepHooks` and
`WideRecursionCalendar.wide_book_recursion`, parameterized cleanly over the
successor constructors (`step_fan`, `step_tree`, and `step_borel` from
`IndExtBorelStep.lean`):

1. `packWideRec`: packs `(kd, rowSeq, param)` into `wideRecSpace s c paramSpace`,
   with exact projection and prefix-extension lemmas (`recFst_packWideRec`,
   `recSnd_packWideRec`, `unpackKinds_insert_rec`, `unpackBook_insert_rec`,
   `matchesRec_zero`, `matchesRec_of_succ`, `matchesRec_of_limit`).
2. `def_recFst_eq_auto` / `def_recSnd_eq_auto`: `Definable2` lemmas for
   `recFst` / `recSnd` synthesized cleanly via `FormulaMeta` (`zfdef_auto`).
3. `wideStepRel`: the concrete calendar-dispatched `Definable3` relation on
   `(δ, r, y)` classifying `apply cal δ` into:
   - `.fan` (`speeds ∨ aleph1In s.middle.carrier`),
   - `.tree` / `.borel` (`CaptureBranch.slots (aleph1In s.middle.carrier)`),
   - filler (`∉ requestsWide s.middle.carrier`, mapped to `defaultWideRec s c`).
4. `wideStepRel_def`: proved via `zfdef_auto`.
5. `wideStepRel_total`: proves totality on every valid partial record
   `r : δ → wideRecSpace s c paramSpace`.
6. `wideStepRel_state`: proves by `ZFSet.inductionOn` (and
   `ordinal_zero_succ_limit` + `ordinal_cof_dichotomy` + `RecChainInvariant`)
   that every valid prefix `r : δ → wideRecSpace s c paramSpace` satisfying
   `wideStepRel` is realized by an `IndExtState s c P_tag δ T.θ` matching `r`.
7. `buildWideStepHooks`: assembles the complete `WideStepHooks s c P_tag T cal`
   driving `WideStepHooks.build_omega2_state` and `wide_book_recursion`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CaptureVertices CaptureTraces CaptureStart CapturePatterns
open CaptureWide CaptureIteration CaptureIteration.Plan CaptureTheta

/-! ### 1. Record packing and `MatchesRec` preservation lemmas -/

/-- Pack `(kd, rowSeq, param)` into a single element of `wideRecSpace s c paramSpace`. -/
def packWideRec (kd : CoordKind) (rowSeq param : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pair kd.toZF (ZFSet.pair rowSeq param)

/-- `packWideRec kd rowSeq param ∈ wideRecSpace s c paramSpace`. -/
theorem packWideRec_mem {s : WideSource.{u}} {c : Construction s.ground.carrier}
    {paramSpace : ZFSet.{u}} (kd : CoordKind) {rowSeq param : ZFSet.{u}}
    (hr : rowSeq ∈ wideBookRowSeqSpace s c) (hp : param ∈ paramSpace) :
    packWideRec kd rowSeq param ∈ wideRecSpace s c paramSpace :=
  ZFSet.pair_mem_prod.mpr ⟨coordKind_toZF_mem kd, ZFSet.pair_mem_prod.mpr ⟨hr, hp⟩⟩

/-- First projection of `packWideRec`. -/
@[simp] theorem recFst_packWideRec (kd : CoordKind) (rowSeq param : ZFSet.{u}) :
    recFst (packWideRec kd rowSeq param) = kd.toZF :=
  recFst_pair _ _

/-- Second projection of `packWideRec`. -/
@[simp] theorem recSnd_packWideRec (kd : CoordKind) (rowSeq param : ZFSet.{u}) :
    recSnd (packWideRec kd rowSeq param) = ZFSet.pair rowSeq param :=
  recSnd_pair _ _

/-- Extending a function `r : δ → A` by `(δ, y)` yields a function
`insert δ δ → A` (when `δ` is an ordinal, so `δ ∉ δ`). -/
theorem isFunc_insert_ord {δ A r y : ZFSet.{u}} (hord : δ.IsOrdinal)
    (hr : ZFSet.IsFunc δ A r) (hy : y ∈ A) :
    ZFSet.IsFunc (insert δ δ) A (insert (ZFSet.pair δ y) r) := by
  refine ⟨fun z hz ↦ ?_, fun l hl ↦ ?_⟩
  · rcases ZFSet.mem_insert_iff.mp hz with rfl | hzr
    · exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert _ _, hy⟩
    · obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hr.1 hzr)
      exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert_of_mem _ ha, hb⟩
  · rcases ZFSet.mem_insert_iff.mp hl with hld | hlδ
    · subst hld; refine ⟨y, ZFSet.mem_insert _ _, fun b hb ↦ ?_⟩
      rcases ZFSet.mem_insert_iff.mp hb with heq | hbr
      · exact (ZFSet.pair_inj.mp heq).2
      · exact (ZFSet.mem_irrefl _ (by
          obtain ⟨a, ha, _, _, heq⟩ := ZFSet.mem_prod.mp (hr.1 hbr)
          have h1 : a = l := (ZFSet.pair_inj.mp heq).1.symm
          exact h1 ▸ ha)).elim
    · obtain ⟨b, hbr, hbu⟩ := hr.2 l hlδ
      refine ⟨b, ZFSet.mem_insert_of_mem _ hbr, fun b' hb' ↦ ?_⟩
      rcases ZFSet.mem_insert_iff.mp hb' with heq | hbr'
      · exact (ZFSet.mem_irrefl _ ((ZFSet.pair_inj.mp heq).1 ▸ hlδ)).elim
      · exact hbu b' hbr'

/-- `restrict (insert (ZFSet.pair δ y) r) δ = r` for an ordinal `δ` and `r : δ → A`. -/
theorem restrict_insert_ord {δ A r y : ZFSet.{u}} (_hord : δ.IsOrdinal)
    (hr : ZFSet.IsFunc δ A r) :
    restrict (insert (ZFSet.pair δ y) r) δ = r := by
  refine ZFSet.ext fun z ↦ ⟨fun hz ↦ ?_, fun hz ↦ ?_⟩
  · obtain ⟨hzm, l, hl, b, rfl⟩ := mem_restrict.mp hz
    rcases ZFSet.mem_insert_iff.mp hzm with heq | hzr
    · exact (ZFSet.mem_irrefl _ ((ZFSet.pair_inj.mp heq).1 ▸ hl)).elim
    · exact hzr
  · obtain ⟨l, hl, b, _, rfl⟩ := ZFSet.mem_prod.mp (hr.1 hz)
    exact pair_mem_restrict.mpr ⟨ZFSet.mem_insert_of_mem _ hz, hl⟩

/-- `apply (insert (ZFSet.pair δ y) r) δ = y` for an ordinal `δ` and `r : δ → A`. -/
theorem apply_insert_ord {δ A r y : ZFSet.{u}} (hord : δ.IsOrdinal)
    (hr : ZFSet.IsFunc δ A r) (hy : y ∈ A) :
    apply (insert (ZFSet.pair δ y) r) δ = y :=
  apply_eq_of_mem (isFunction_of_isFunc (isFunc_insert_ord hord hr hy)) (ZFSet.mem_insert _ _)

/-- `MatchesRec` holds unconditionally for `IndExtState.zero` and `∅`. -/
theorem matchesRec_zero {s : WideSource.{u}} {c : Construction s.ground.carrier}
    {P_tag : TagPartition s.middle} {θ : ZFSet.{u}} :
    MatchesRec (IndExtState.zero s c P_tag θ) ∅ := by
  refine ⟨?_, fun _ ↦ ?_⟩ <;>
    exact ZFSet.ext fun z ↦
      ⟨fun hz ↦ (ZFSet.notMem_empty _ (mem_restrict.mp hz).2.choose_spec.1).elim,
       fun hz ↦ (ZFSet.notMem_empty _ (ZFSet.mem_pairSep.mp hz).choose_spec.1).elim⟩

/-- `MatchesRec` is preserved across any successor step `δ → insert δ δ`
whose new `kinds` and `books n` match `y`. -/
theorem matchesRec_of_succ {s : WideSource.{u}} {c : Construction s.ground.carrier}
    {P_tag : TagPartition s.middle} {δ θ paramSpace : ZFSet.{u}}
    (hord : δ.IsOrdinal)
    {st : IndExtState s c P_tag δ θ}
    {st' : IndExtState s c P_tag (insert δ δ) θ}
    {r y : ZFSet.{u}} (hr : ZFSet.IsFunc δ (wideRecSpace s c paramSpace) r)
    (hy : y ∈ wideRecSpace s c paramSpace)
    (hm : MatchesRec st r)
    (hres : ∀ n, restrict (st'.stage.books n) δ = restrict (st.stage.books n) δ)
    (hkinds : st'.stage.kinds =
      insert (ZFSet.pair δ (recFst y)) (restrict st.stage.kinds δ))
    (hbooks_at : ∀ n, apply (st'.stage.books n) δ = apply (recFst (recSnd y)) (zfNat n)) :
    MatchesRec st' (insert (ZFSet.pair δ y) r) := by
  let r' := insert (ZFSet.pair δ y) r
  have hr' : ZFSet.IsFunc (insert δ δ) (wideRecSpace s c paramSpace) r' :=
    isFunc_insert_ord hord hr hy
  have hres_r : restrict r' δ = r := restrict_insert_ord hord hr
  have happ_r : apply r' δ = y := apply_insert_ord hord hr hy
  refine ⟨?_, fun n ↦ ?_⟩
  · refine ZFSet.ext fun z ↦ ?_
    rw [mem_restrict, hkinds]
    constructor
    · rintro ⟨hzm, l, hl, k, rfl⟩
      rcases ZFSet.mem_insert_iff.mp hzm with heq | hzr
      · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
        refine Filling.pair_mem_pairSep.mpr ⟨ZFSet.mem_insert _ _, ?_, ?_⟩
        · obtain ⟨k', hk', _, _, hye⟩ := ZFSet.mem_prod.mp hy
          rw [hye, recFst_pair]; exact hk'
        · rw [happ_r]
      · have hzr' : ZFSet.pair l k ∈ restrict st.stage.kinds δ := hzr
        rw [hm.kinds_eq] at hzr'
        obtain ⟨l', hl', k', hk', hpe, hke⟩ := ZFSet.mem_pairSep.mp hzr'
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpe
        have hap : apply r' l = apply r l := by
          rw [← hres_r]
          exact (apply_restrict (isFunction_of_isFunc hr')
            (by rw [dom_eq_of_isFunc hr']; exact ZFSet.mem_insert_of_mem _ hl') hl').symm
        exact Filling.pair_mem_pairSep.mpr ⟨hl, hk', by rw [hap, hke]⟩
    · intro hz
      obtain ⟨l, hl, k, hk, rfl, hke⟩ := ZFSet.mem_pairSep.mp hz
      rcases ZFSet.mem_insert_iff.mp hl with heq | hlδ
      · subst heq; rw [happ_r] at hke
        refine ⟨?_, l, ZFSet.mem_insert _ _, k, by rw [hke]⟩
        rw [hke]; exact ZFSet.mem_insert _ _
      · have hap : apply r' l = apply r l := by
          rw [← hres_r]
          exact (apply_restrict (isFunction_of_isFunc hr')
            (by rw [dom_eq_of_isFunc hr']; exact ZFSet.mem_insert_of_mem _ hlδ) hlδ).symm
        have hz_old : ZFSet.pair l k ∈ restrict st.stage.kinds δ := by
          rw [hm.kinds_eq]
          exact Filling.pair_mem_pairSep.mpr ⟨hlδ, hk, by rw [← hap, hke]⟩
        exact ⟨ZFSet.mem_insert_of_mem _ hz_old, l, hl, k, rfl⟩
  · refine ZFSet.ext fun z ↦ ?_
    rw [mem_restrict]
    constructor
    · rintro ⟨hzm, l, hl, row, rfl⟩
      rcases ZFSet.mem_insert_iff.mp hl with heq | hlδ
      · subst heq
        have hrow_eq : row = apply (st'.stage.books n) l :=
          (apply_eq_of_mem (st'.stage.iters n).fn hzm).symm
        obtain ⟨_, _, p, hp, hye⟩ := ZFSet.mem_prod.mp hy
        obtain ⟨bseq, hbseq, _, _, hpe⟩ := ZFSet.mem_prod.mp hp
        have hrow_in : apply (recFst (recSnd y)) (zfNat n) ∈ wideRowSpace s c := by
          rw [hye, recSnd_pair, hpe, recFst_pair]
          exact apply_mem_codomain
            ((mem_funsIn omega_mem (wideRowSpace_mem s c)).mp hbseq).2 (zfNat_mem_omega n)
        exact Filling.pair_mem_pairSep.mpr
          ⟨ZFSet.mem_insert _ _, (hrow_eq.trans (hbooks_at n)) ▸ hrow_in,
           by rw [happ_r, hrow_eq, hbooks_at n]⟩
      · have hzl : ZFSet.pair l row ∈ restrict (st'.stage.books n) δ :=
          pair_mem_restrict.mpr ⟨hzm, hlδ⟩
        rw [hres n, hm.books_eq n] at hzl
        obtain ⟨l', hl', row', hrow', hpe, hre⟩ := ZFSet.mem_pairSep.mp hzl
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpe
        have hap : apply r' l = apply r l := by
          rw [← hres_r]
          exact (apply_restrict (isFunction_of_isFunc hr')
            (by rw [dom_eq_of_isFunc hr']; exact ZFSet.mem_insert_of_mem _ hl') hl').symm
        exact Filling.pair_mem_pairSep.mpr ⟨hl, hrow', by rw [hap, hre]⟩
    · intro hz
      obtain ⟨l, hl, row, hrow, rfl, hre⟩ := ZFSet.mem_pairSep.mp hz
      rcases ZFSet.mem_insert_iff.mp hl with heq | hlδ
      · subst heq; rw [happ_r, ← hbooks_at n] at hre
        have hm_at := pair_apply_mem (st'.stage.iters n).fn
          ((st'.stage.iters n).domain (ZFSet.mem_insert _ _))
        exact ⟨hre ▸ hm_at, l, ZFSet.mem_insert _ _, row, rfl⟩
      · have hap : apply r' l = apply r l := by
          rw [← hres_r]
          exact (apply_restrict (isFunction_of_isFunc hr')
            (by rw [dom_eq_of_isFunc hr']; exact ZFSet.mem_insert_of_mem _ hlδ) hlδ).symm
        have hzl : ZFSet.pair l row ∈ restrict (st.stage.books n) δ := by
          rw [hm.books_eq n]
          exact Filling.pair_mem_pairSep.mpr ⟨hlδ, hrow, by rw [← hap, hre]⟩
        rw [← hres n] at hzl
        exact ⟨(mem_restrict.mp hzl).1, l, hl, row, rfl⟩

/-- `MatchesRec` holds at any limit cut `δ` whenever `st` agrees with every
proper prefix `prev j hj` matching `restrict r j`. -/
theorem matchesRec_of_limit {s : WideSource.{u}} {c : Construction s.ground.carrier}
    {P_tag : TagPartition s.middle} {δ θ paramSpace : ZFSet.{u}}
    (hord : δ.IsOrdinal) (hlim : ∀ j ∈ δ, insert j j ∈ δ)
    {r : ZFSet.{u}} (hr : ZFSet.IsFunc δ (wideRecSpace s c paramSpace) r)
    {prev : ∀ j (_hj : j ∈ δ), IndExtState s c P_tag j θ}
    (hprev : ∀ j hj, MatchesRec (prev j hj) (restrict r j))
    {st : IndExtState s c P_tag δ θ}
    (hres_b : ∀ j hj n,
      restrict (st.stage.books n) j = restrict ((prev j hj).stage.books n) j)
    (hres_k : ∀ j hj,
      restrict st.stage.kinds j = restrict (prev j hj).stage.kinds j) :
    MatchesRec st r := by
  refine ⟨?_, fun n ↦ ?_⟩
  · refine ZFSet.ext fun z ↦ ?_
    rw [mem_restrict]
    constructor
    · rintro ⟨hzm, l, hl, k, rfl⟩
      have hj := hlim l hl
      have hlj : l ∈ insert l l := ZFSet.mem_insert _ _
      have hsub : insert l l ⊆ δ := hord.isTransitive _ hj
      have hz' : ZFSet.pair l k ∈ restrict st.stage.kinds (insert l l) :=
        pair_mem_restrict.mpr ⟨hzm, hlj⟩
      rw [hres_k _ hj, (hprev _ hj).kinds_eq] at hz'
      obtain ⟨l', hl', k', hk', hpe, hke⟩ := ZFSet.mem_pairSep.mp hz'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpe
      have hap : apply (restrict r (insert l l)) l = apply r l :=
        apply_restrict (isFunction_of_isFunc hr) (by rw [dom_eq_of_isFunc hr]; exact hl) hlj
      exact Filling.pair_mem_pairSep.mpr ⟨hl, hk', by rw [← hap, hke]⟩
    · intro hz
      obtain ⟨l, hl, k, hk, rfl, hke⟩ := ZFSet.mem_pairSep.mp hz
      have hj := hlim l hl
      have hlj : l ∈ insert l l := ZFSet.mem_insert _ _
      have hap : apply (restrict r (insert l l)) l = apply r l :=
        apply_restrict (isFunction_of_isFunc hr) (by rw [dom_eq_of_isFunc hr]; exact hl) hlj
      have hz' : ZFSet.pair l k ∈ restrict (prev _ hj).stage.kinds (insert l l) := by
        rw [(hprev _ hj).kinds_eq]
        exact Filling.pair_mem_pairSep.mpr ⟨hlj, hk, by rw [hap, hke]⟩
      rw [← hres_k _ hj] at hz'
      exact ⟨(mem_restrict.mp hz').1, l, hl, k, rfl⟩
  · refine ZFSet.ext fun z ↦ ?_
    rw [mem_restrict]
    constructor
    · rintro ⟨hzm, l, hl, row, rfl⟩
      have hj := hlim l hl
      have hlj : l ∈ insert l l := ZFSet.mem_insert _ _
      have hz' : ZFSet.pair l row ∈ restrict (st.stage.books n) (insert l l) :=
        pair_mem_restrict.mpr ⟨hzm, hlj⟩
      rw [hres_b _ hj n, (hprev _ hj).books_eq n] at hz'
      obtain ⟨l', hl', row', hrow', hpe, hre⟩ := ZFSet.mem_pairSep.mp hz'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpe
      have hap : apply (restrict r (insert l l)) l = apply r l :=
        apply_restrict (isFunction_of_isFunc hr) (by rw [dom_eq_of_isFunc hr]; exact hl) hlj
      exact Filling.pair_mem_pairSep.mpr ⟨hl, hrow', by rw [← hap, hre]⟩
    · intro hz
      obtain ⟨l, hl, row, hrow, rfl, hre⟩ := ZFSet.mem_pairSep.mp hz
      have hj := hlim l hl
      have hlj : l ∈ insert l l := ZFSet.mem_insert _ _
      have hap : apply (restrict r (insert l l)) l = apply r l :=
        apply_restrict (isFunction_of_isFunc hr) (by rw [dom_eq_of_isFunc hr]; exact hl) hlj
      have hz' : ZFSet.pair l row ∈ restrict ((prev _ hj).stage.books n) (insert l l) := by
        rw [(hprev _ hj).books_eq n]
        exact Filling.pair_mem_pairSep.mpr ⟨hlj, hrow, by rw [hap, hre]⟩
      rw [← hres_b _ hj n] at hz'
      exact ⟨(mem_restrict.mp hz').1, l, hl, row, rfl⟩

/-! ### 2. Definability helpers synthesized via `FormulaMeta` (`zfdef_auto`) -/

/-- `Definable2 M (fun y p ↦ y = recFst p)` proved using `zfdef_auto`. -/
theorem def_recFst_eq_auto {M : Set ZFSet.{u}} [TransitiveModel M] :
    Definable2 M fun y p ↦ y = recFst p := by
  have h : Definable2 M fun y p ↦
      ((∃ a ∈ M, ∃ b ∈ M, p = ZFSet.pair a b) → ∃ b ∈ M, p = ZFSet.pair y b) ∧
      ((¬ ∃ a ∈ M, ∃ b ∈ M, p = ZFSet.pair a b) → y = ∅) := by
    have _ : (∅ : ZFSet.{u}) ∈ M := empty_mem M
    zfdef_auto
  refine h.of_iff fun ρ hρ ↦ ?_
  change _ ↔ ρ 0 = recFst (ρ 1)
  by_cases hp : ∃ a b, ρ 1 = ZFSet.pair a b
  · obtain ⟨a, b, hab⟩ := hp
    have h1 : ({a} : ZFSet.{u}) ∈ ρ 1 := by rw [hab]; exact ZFSet.mem_pair.mpr (.inl rfl)
    have h2 : ({a, b} : ZFSet.{u}) ∈ ρ 1 := by rw [hab]; exact ZFSet.mem_pair.mpr (.inr rfl)
    have ha : a ∈ M :=
      TransitiveModel.trans (TransitiveModel.trans (hρ 1) h1) (ZFSet.mem_singleton.mpr rfl)
    have hb : b ∈ M :=
      TransitiveModel.trans (TransitiveModel.trans (hρ 1) h2) (ZFSet.mem_pair.mpr (.inr rfl))
    rw [hab, recFst_pair]
    constructor
    · rintro ⟨h1, _⟩
      obtain ⟨b', _, hEq⟩ := h1 ⟨a, ha, b, hb, rfl⟩
      exact (ZFSet.pair_inj.mp hEq.symm).1
    · intro h0; rw [h0]
      exact ⟨fun _ ↦ ⟨b, hb, rfl⟩, fun hno ↦ (hno ⟨a, ha, b, hb, rfl⟩).elim⟩
  · have hno : ¬ ∃ a ∈ M, ∃ b ∈ M, ρ 1 = ZFSet.pair a b := fun ⟨a, _, b, _, hab⟩ ↦
      hp ⟨a, b, hab⟩
    rw [recFst, dite_eq_right hp]
    exact ⟨fun ⟨_, h2⟩ ↦ h2 hno, fun h0 ↦ ⟨fun h ↦ (hno h).elim, fun _ ↦ h0⟩⟩

/-- `Definable2 M (fun y p ↦ y = recSnd p)` proved using `zfdef_auto`. -/
theorem def_recSnd_eq_auto {M : Set ZFSet.{u}} [TransitiveModel M] :
    Definable2 M fun y p ↦ y = recSnd p := by
  have h : Definable2 M fun y p ↦
      ((∃ a ∈ M, ∃ b ∈ M, p = ZFSet.pair a b) → ∃ a ∈ M, p = ZFSet.pair a y) ∧
      ((¬ ∃ a ∈ M, ∃ b ∈ M, p = ZFSet.pair a b) → y = ∅) := by
    have _ : (∅ : ZFSet.{u}) ∈ M := empty_mem M
    zfdef_auto
  refine h.of_iff fun ρ hρ ↦ ?_
  change _ ↔ ρ 0 = recSnd (ρ 1)
  by_cases hp : ∃ a b, ρ 1 = ZFSet.pair a b
  · obtain ⟨a, b, hab⟩ := hp
    have h1 : ({a} : ZFSet.{u}) ∈ ρ 1 := by rw [hab]; exact ZFSet.mem_pair.mpr (.inl rfl)
    have h2 : ({a, b} : ZFSet.{u}) ∈ ρ 1 := by rw [hab]; exact ZFSet.mem_pair.mpr (.inr rfl)
    have ha : a ∈ M :=
      TransitiveModel.trans (TransitiveModel.trans (hρ 1) h1) (ZFSet.mem_singleton.mpr rfl)
    have hb : b ∈ M :=
      TransitiveModel.trans (TransitiveModel.trans (hρ 1) h2) (ZFSet.mem_pair.mpr (.inr rfl))
    rw [hab, recSnd_pair]
    constructor
    · rintro ⟨h1, _⟩
      obtain ⟨a', _, hEq⟩ := h1 ⟨a, ha, b, hb, rfl⟩
      exact (ZFSet.pair_inj.mp hEq.symm).2
    · intro h0; rw [h0]
      exact ⟨fun _ ↦ ⟨a, ha, rfl⟩, fun hno ↦ (hno ⟨a, ha, b, hb, rfl⟩).elim⟩
  · have hno : ¬ ∃ a ∈ M, ∃ b ∈ M, ρ 1 = ZFSet.pair a b := fun ⟨a, _, b, _, hab⟩ ↦
      hp ⟨a, b, hab⟩
    rw [recSnd, dite_eq_right hp]
    exact ⟨fun ⟨_, h2⟩ ↦ h2 hno, fun h0 ↦ ⟨fun h ↦ (hno h).elim, fun _ ↦ h0⟩⟩

/-! ### 3. Concrete calendar-dispatched `wideStepRel` and `stepRel_def` -/

/-- Concrete definable recursion relation on `(δ, r, y)` for
`WideRecursionCalendar.wide_book_recursion`, dispatching on `apply cal δ`:
- `speeds ∨ aleph1In s.middle.carrier` → `CoordKind.fan` (`R_fan`)
- `CaptureBranch.slots (aleph1In s.middle.carrier)` →
  `CoordKind.tree` (`R_tree`) or `CoordKind.borel` (`R_borel`)
- non-request filler stage → `defaultWideRec s c`. -/
def wideStepRel (s : WideSource.{u}) (c : Construction s.ground.carrier)
    (paramSpace cal : ZFSet.{u})
    (R_fan R_tree R_borel : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop)
    (δ r y : ZFSet.{u}) : Prop :=
  y ∈ wideRecSpace s c paramSpace ∧
  (((apply cal δ ∈ speeds ∨ apply cal δ ∈ aleph1In s.middle.carrier) ∧
      recFst y = CoordKind.fan.toZF ∧ R_fan δ r y) ∨
   (apply cal δ ∈ CaptureBranch.slots (aleph1In s.middle.carrier) ∧
      ((recFst y = CoordKind.tree.toZF ∧ R_tree δ r y) ∨
       (recFst y = CoordKind.borel.toZF ∧ R_borel δ r y))) ∨
   (apply cal δ ∉ requestsWide s.middle.carrier ∧ y = defaultWideRec s c))

/-- `wideStepRel` is `Definable3` inside `s.middle.carrier`, proved using
`FormulaMeta` (`zfdef_auto`). -/
theorem wideStepRel_def (s : WideSource.{u}) (c : Construction s.ground.carrier)
    {paramSpace cal : ZFSet.{u}}
    (hp : paramSpace ∈ s.middle.carrier) (hcal : cal ∈ s.middle.carrier)
    (h0 : (∅ : ZFSet.{u}) ∈ paramSpace)
    {R_fan R_tree R_borel : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    (hFan : Definable3 s.middle.carrier R_fan)
    (hTree : Definable3 s.middle.carrier R_tree)
    (hBorel : Definable3 s.middle.carrier R_borel) :
    Definable3 s.middle.carrier (wideStepRel s c paramSpace cal R_fan R_tree R_borel) := by
  have _ : wideRecSpace s c paramSpace ∈ s.middle.carrier := wideRecSpace_mem s c hp
  have _ : speeds.{u} ∈ s.middle.carrier := speeds_mem
  have _ : aleph1In s.middle.carrier ∈ s.middle.carrier := aleph1In_mem
  have _ : CaptureBranch.slots (aleph1In s.middle.carrier) ∈ s.middle.carrier :=
    CaptureBranch.slots_mem aleph1In_mem
  have _ : requestsWide s.middle.carrier ∈ s.middle.carrier := requestsWide_mem
  have _ : CoordKind.fan.toZF ∈ s.middle.carrier :=
    TransitiveModel.trans omega_mem (zfNat_mem_omega 1)
  have _ : CoordKind.tree.toZF ∈ s.middle.carrier :=
    TransitiveModel.trans omega_mem (zfNat_mem_omega 0)
  have _ : CoordKind.borel.toZF ∈ s.middle.carrier :=
    TransitiveModel.trans omega_mem (zfNat_mem_omega 2)
  have _ : defaultWideRec s c ∈ s.middle.carrier :=
    TransitiveModel.trans (wideRecSpace_mem s c hp) (defaultWideRec_mem s c h0)
  have hfst : Definable2 s.middle.carrier fun y k ↦ recFst y = k :=
    (def_recFst_eq_auto (M := s.middle.carrier)).reindex (fun | 0 => 1 | _ => 0) |>.of_iff
      fun _ _ ↦ eq_comm
  unfold wideStepRel
  zfdef_auto [hFan, hTree, hBorel, hfst]

/-- Totality of `wideStepRel` on every valid prefix
`r : δ → wideRecSpace s c paramSpace` satisfying `wideStepRel` below `δ`. -/
theorem wideStepRel_total (s : WideSource.{u}) (c : Construction s.ground.carrier)
    {paramSpace cal : ZFSet.{u}} (h0 : (∅ : ZFSet.{u}) ∈ paramSpace)
    {R_fan R_tree R_borel : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    (htot_fan : ∀ δ ∈ s.base.κ, ∀ r ∈ s.middle.carrier,
      ZFSet.IsFunc δ (wideRecSpace s c paramSpace) r →
      (∀ β ∈ δ, wideStepRel s c paramSpace cal R_fan R_tree R_borel β
        (restrict r β) (apply r β)) →
      (apply cal δ ∈ speeds ∨ apply cal δ ∈ aleph1In s.middle.carrier) →
      ∃ y ∈ wideRecSpace s c paramSpace, recFst y = CoordKind.fan.toZF ∧ R_fan δ r y)
    (htot_slot : ∀ δ ∈ s.base.κ, ∀ r ∈ s.middle.carrier,
      ZFSet.IsFunc δ (wideRecSpace s c paramSpace) r →
      (∀ β ∈ δ, wideStepRel s c paramSpace cal R_fan R_tree R_borel β
        (restrict r β) (apply r β)) →
      apply cal δ ∈ CaptureBranch.slots (aleph1In s.middle.carrier) →
      ∃ y ∈ wideRecSpace s c paramSpace,
        (recFst y = CoordKind.tree.toZF ∧ R_tree δ r y) ∨
        (recFst y = CoordKind.borel.toZF ∧ R_borel δ r y)) :
    ∀ δ ∈ s.base.κ, ∀ r ∈ s.middle.carrier,
      ZFSet.IsFunc δ (wideRecSpace s c paramSpace) r →
      (∀ β ∈ δ, wideStepRel s c paramSpace cal R_fan R_tree R_borel β
        (restrict r β) (apply r β)) →
      ∃ y ∈ wideRecSpace s c paramSpace,
        wideStepRel s c paramSpace cal R_fan R_tree R_borel δ r y := by
  intro δ hδ r hrM hrF hprev
  by_cases hf : apply cal δ ∈ speeds ∨ apply cal δ ∈ aleph1In s.middle.carrier
  · obtain ⟨y, hy, hkd, hr⟩ := htot_fan δ hδ r hrM hrF hprev hf
    exact ⟨y, hy, hy, .inl ⟨hf, hkd, hr⟩⟩
  · by_cases hs : apply cal δ ∈ CaptureBranch.slots (aleph1In s.middle.carrier)
    · obtain ⟨y, hy, hor⟩ := htot_slot δ hδ r hrM hrF hprev hs
      exact ⟨y, hy, hy, .inr (.inl ⟨hs, hor⟩)⟩
    · have hnot : apply cal δ ∉ requestsWide s.middle.carrier := fun hmem ↦ by
        rcases mem_requestsWide_iff.mp hmem with h1 | h2 | h3
        · exact hf (.inl h1)
        · exact hf (.inr h2)
        · exact hs h3
      exact ⟨defaultWideRec s c, defaultWideRec_mem s c h0,
        defaultWideRec_mem s c h0, .inr (.inr ⟨hnot, rfl⟩)⟩

/-! ### 4. Realization bundle and `stepRel_state` / `buildWideStepHooks` -/

/-- Bundles the concrete successor constructors (`step_fan`, `step_tree`,
and the Case 2 `step_borel` constructor from `IndExtBorelStep.lean`),
their `Definable3` record relations, and the two limit constructors
(`RecChainInvariant.to_limit_cf_omega_state` and `limit_uncountable_cof`). -/
structure WideStepPack (s : WideSource.{u}) (c : Construction s.ground.carrier)
    (P_tag : TagPartition s.middle) (T : WideThetaChoice s c) (cal : ZFSet.{u}) :
    Type (u + 1) where
  /-- `cal ∈ s.middle.carrier`. -/
  cal_mem : cal ∈ s.middle.carrier
  /-- Internal parameter space for per-stage auxiliary records. -/
  paramSpace : ZFSet.{u}
  /-- `paramSpace ∈ s.middle.carrier`. -/
  paramSpace_mem : paramSpace ∈ s.middle.carrier
  /-- `∅ ∈ paramSpace`. -/
  empty_mem_paramSpace : (∅ : ZFSet.{u}) ∈ paramSpace
  /-- Classifies the request at stage `δ` into `.fan`, `.tree`, or `.borel`. -/
  classify : ∀ (δ : ZFSet.{u}) (_hδ : δ ∈ s.base.κ),
    IndExtState s c P_tag δ T.θ → CoordKind
  /-- `L` (ultrafilter Laver fan) successor step constructor (`IndExtState.step_fan`). -/
  step_fan : ∀ (δ : ZFSet.{u}) (hδ : δ ∈ s.base.κ)
    (st : IndExtState s c P_tag δ T.θ),
    classify δ hδ st = .fan →
    Σ' (S' : RemapStageData s c P_tag (insert δ δ)) (params' : ZFSet.{u}),
      FanStepArgs T st S' params'
  /-- Case 1 `S` (Souslin tree) successor step constructor (`IndExtState.step_tree`). -/
  step_tree : ∀ (δ : ZFSet.{u}) (hδ : δ ∈ s.base.κ)
    (st : IndExtState s c P_tag δ T.θ),
    classify δ hδ st = .tree →
    Σ' (S' : RemapStageData s c P_tag (insert δ δ)) (params' : ZFSet.{u}),
      TreeStepArgs st S' params'
  /-- Case 2 `C_l ↾ B` successor step constructor (supplied by `IndExtBorelStep.lean`). -/
  step_borel : ∀ (δ : ZFSet.{u}) (hδ : δ ∈ s.base.κ)
    (st : IndExtState s c P_tag δ T.θ),
    classify δ hδ st = .borel →
    BorelStepResult st
  /-- Definable relation characterizing valid `.fan` records `(δ, r, y)`. -/
  R_fan : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop
  /-- Definable relation characterizing valid `.tree` records `(δ, r, y)`. -/
  R_tree : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop
  /-- Definable relation characterizing valid `.borel` records `(δ, r, y)`. -/
  R_borel : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop
  /-- `Definable3 s.middle.carrier R_fan`. -/
  R_fan_def : Definable3 s.middle.carrier R_fan
  /-- `Definable3 s.middle.carrier R_tree`. -/
  R_tree_def : Definable3 s.middle.carrier R_tree
  /-- `Definable3 s.middle.carrier R_borel`. -/
  R_borel_def : Definable3 s.middle.carrier R_borel
  /-- Totality of `R_fan` on speed/graph requests. -/
  htot_fan : ∀ δ ∈ s.base.κ, ∀ r ∈ s.middle.carrier,
    ZFSet.IsFunc δ (wideRecSpace s c paramSpace) r →
    (∀ β ∈ δ, wideStepRel s c paramSpace cal R_fan R_tree R_borel β
      (restrict r β) (apply r β)) →
    (apply cal δ ∈ speeds ∨ apply cal δ ∈ aleph1In s.middle.carrier) →
    ∃ y ∈ wideRecSpace s c paramSpace, recFst y = CoordKind.fan.toZF ∧ R_fan δ r y
  /-- Totality of `R_tree ∨ R_borel` on Souslin-slot requests. -/
  htot_slot : ∀ δ ∈ s.base.κ, ∀ r ∈ s.middle.carrier,
    ZFSet.IsFunc δ (wideRecSpace s c paramSpace) r →
    (∀ β ∈ δ, wideStepRel s c paramSpace cal R_fan R_tree R_borel β
      (restrict r β) (apply r β)) →
    apply cal δ ∈ CaptureBranch.slots (aleph1In s.middle.carrier) →
    ∃ y ∈ wideRecSpace s c paramSpace,
      (recFst y = CoordKind.tree.toZF ∧ R_tree δ r y) ∨
      (recFst y = CoordKind.borel.toZF ∧ R_borel δ r y)
  /-- Realizing a valid `.fan` record `y` over an `IndExtState` matching `r`
  via `IndExtState.step_fan`. -/
  realize_fan : ∀ {δ} (_hδ : δ ∈ s.base.κ) (st : IndExtState s c P_tag δ T.θ)
    {r y : ZFSet.{u}}, ZFSet.IsFunc δ (wideRecSpace s c paramSpace) r →
    MatchesRec st r → y ∈ wideRecSpace s c paramSpace →
    recFst y = CoordKind.fan.toZF → R_fan δ r y →
    Σ' (S' : RemapStageData s c P_tag (insert δ δ)) (params' : ZFSet.{u})
      (_A : FanStepArgs T st S' params'),
      ∀ n, apply (S'.books n) δ = apply (recFst (recSnd y)) (zfNat n)
  /-- Realizing a valid `.tree` record `y` over an `IndExtState` matching `r`
  via `IndExtState.step_tree`. -/
  realize_tree : ∀ {δ} (_hδ : δ ∈ s.base.κ) (st : IndExtState s c P_tag δ T.θ)
    {r y : ZFSet.{u}}, ZFSet.IsFunc δ (wideRecSpace s c paramSpace) r →
    MatchesRec st r → y ∈ wideRecSpace s c paramSpace →
    recFst y = CoordKind.tree.toZF → R_tree δ r y →
    Σ' (S' : RemapStageData s c P_tag (insert δ δ)) (params' : ZFSet.{u})
      (_A : TreeStepArgs st S' params'),
      ∀ n, apply (S'.books n) δ = apply (recFst (recSnd y)) (zfNat n)
  /-- Realizing a valid `.borel` record `y` over an `IndExtState` matching `r`
  via `step_borel` (`IndExtBorelStep.lean`). -/
  realize_borel : ∀ {δ} (_hδ : δ ∈ s.base.κ) (st : IndExtState s c P_tag δ T.θ)
    {r y : ZFSet.{u}}, ZFSet.IsFunc δ (wideRecSpace s c paramSpace) r →
    MatchesRec st r → y ∈ wideRecSpace s c paramSpace →
    recFst y = CoordKind.borel.toZF → R_borel δ r y →
    Σ' (R : BorelStepResult st),
      ∀ n, apply (R.next.stage.books n) δ = apply (recFst (recSnd y)) (zfNat n)
  /-- Realizing a non-request filler record `defaultWideRec s c`. -/
  realize_filler : ∀ {δ} (_hδ : δ ∈ s.base.κ) (st : IndExtState s c P_tag δ T.θ)
    {r : ZFSet.{u}}, ZFSet.IsFunc δ (wideRecSpace s c paramSpace) r →
    MatchesRec st r → apply cal δ ∉ requestsWide s.middle.carrier →
    Σ' (S' : RemapStageData s c P_tag (insert δ δ)) (params' : ZFSet.{u})
      (_A : TreeStepArgs st S' params'),
      ∀ n, apply (S'.books n) δ = ∅
  /-- `cf(δ) = ω` limit step constructor (via `RecChainInvariant.to_limit_cf_omega_state`). -/
  limit_cf_omega : ∀ (δ : ZFSet.{u}) (_hδ_sub : δ ⊆ s.base.κ) (_hδ_ord : δ.IsOrdinal)
    (_hzero : (∅ : ZFSet.{u}) ∈ δ) (_hlim : ∀ j ∈ δ, insert j j ∈ δ)
    (_hZ : ∃ Z ∈ s.middle.carrier, Z ⊆ δ ∧ IsCountableIn s.middle.carrier Z ∧
      ∀ l ∈ δ, ∃ z ∈ Z, l ∈ z)
    (prev : ∀ j (_hj : j ∈ δ), IndExtState s c P_tag j T.θ),
    CoherentChain prev → LimitStepResult prev
  /-- Uncountable-cofinality limit step constructor (including `δ = s.base.κ = ω₂`). -/
  limit_uncountable_cof :
    ∀ (δ : ZFSet.{u}) (_hδ_sub : δ ⊆ s.base.κ) (_hδ_ord : δ.IsOrdinal)
    (_hzero : (∅ : ZFSet.{u}) ∈ δ) (_hlim : ∀ j ∈ δ, insert j j ∈ δ)
    (_hcof : ∀ Z ∈ s.middle.carrier, Z ⊆ δ → IsCountableIn s.middle.carrier Z →
      ∃ j ∈ δ, ∀ z ∈ Z, z ∈ j)
    (prev : ∀ j (_hj : j ∈ δ), IndExtState s c P_tag j T.θ),
    CoherentChain prev → LimitStepResult prev

attribute [nolint defsWithUnderscore]
  WideStepPack.step_fan WideStepPack.step_tree WideStepPack.step_borel
  WideStepPack.R_fan WideStepPack.R_tree WideStepPack.R_borel
  WideStepPack.realize_fan WideStepPack.realize_tree WideStepPack.realize_borel
  WideStepPack.realize_filler WideStepPack.limit_cf_omega WideStepPack.limit_uncountable_cof

/-- Exact `stepRel_state` proved by `ZFSet.inductionOn` over ordinals `δ ⊆ s.base.κ`,
dispatching zero to `IndExtState.zero`, successors to `realize_fan`/`realize_tree`/
`realize_borel`/`realize_filler`, and limits to `ordinal_cof_dichotomy`. -/
theorem WideStepPack.stepRel_state_nonempty
    {s : WideSource.{u}} {c : Construction s.ground.carrier}
    {P_tag : TagPartition s.middle} {T : WideThetaChoice s c} {cal : ZFSet.{u}}
    (P : WideStepPack s c P_tag T cal) :
    ∀ δ, δ ⊆ s.base.κ → δ.IsOrdinal →
      ∀ r ∈ s.middle.carrier, ZFSet.IsFunc δ (wideRecSpace s c P.paramSpace) r →
      (∀ β ∈ δ, wideStepRel s c P.paramSpace cal P.R_fan P.R_tree P.R_borel
        β (restrict r β) (apply r β)) →
      Nonempty (Σ' st : IndExtState s c P_tag δ T.θ, MatchesRec st r) := by
  intro δ
  induction δ using ZFSet.inductionOn with
  | h δ ih =>
    intro hδ_sub hδ_ord r hrM hrF hprev
    have hrestrict_ok : ∀ j ∈ δ,
        ZFSet.IsFunc j (wideRecSpace s c P.paramSpace) (restrict r j) ∧
        (∀ β ∈ j, wideStepRel s c P.paramSpace cal P.R_fan P.R_tree P.R_borel
          β (restrict (restrict r j) β) (apply (restrict r j) β)) := fun j hj ↦ by
      have hj_sub : j ⊆ δ := hδ_ord.isTransitive j hj
      refine ⟨⟨fun z hz ↦ by
          obtain ⟨hzm, l, hl, y, rfl⟩ := mem_restrict.mp hz
          exact ZFSet.pair_mem_prod.mpr ⟨hl, (ZFSet.pair_mem_prod.mp (hrF.1 hzm)).2⟩,
        fun l hl ↦ by
          obtain ⟨y, hy, hu⟩ := hrF.2 l (hj_sub hl)
          exact ⟨y, pair_mem_restrict.mpr ⟨hy, hl⟩,
            fun _ hy' ↦ hu _ (mem_restrict.mp hy').1⟩⟩,
        fun β hβ ↦ by
          have h1 : restrict (restrict r j) β = restrict r β :=
            ZFSet.ext fun z ↦ ⟨fun hz ↦ by
                obtain ⟨hzm, l, hl, y, rfl⟩ := mem_restrict.mp hz
                exact pair_mem_restrict.mpr ⟨(mem_restrict.mp hzm).1, hl⟩,
              fun hz ↦ by
                obtain ⟨hzm, l, hl, y, rfl⟩ := mem_restrict.mp hz
                exact pair_mem_restrict.mpr
                  ⟨pair_mem_restrict.mpr
                    ⟨hzm, (hδ_ord.mem hj).isTransitive β hβ hl⟩, hl⟩⟩
          have h2 : apply (restrict r j) β = apply r β :=
            apply_restrict (isFunction_of_isFunc hrF)
              (by rw [dom_eq_of_isFunc hrF]; exact hj_sub hβ) hβ
          rw [h1, h2]; exact hprev β (hj_sub hβ)⟩
    rcases ordinal_zero_succ_limit hδ_ord with rfl | ⟨α, hα, rfl⟩ | ⟨hzero, hlim⟩
    · have hr0 : r = ∅ := ZFSet.ext fun z ↦
        ⟨fun hz ↦ (ZFSet.notMem_empty _ (ZFSet.mem_prod.mp (hrF.1 hz)).choose_spec.1).elim,
         fun hz ↦ (ZFSet.notMem_empty z hz).elim⟩
      subst hr0
      exact ⟨⟨IndExtState.zero s c P_tag T.θ, matchesRec_zero⟩⟩
    · have hα_sub : α ⊆ s.base.κ := fun x hx ↦ hδ_sub (ZFSet.mem_insert_of_mem _ hx)
      have hα_ord : α.IsOrdinal := hδ_ord.mem hα
      have hα_m : α ∈ s.middle.carrier := TransitiveModel.trans s.base.sys.coords (hδ_sub hα)
      obtain ⟨hαF, hαP⟩ := hrestrict_ok α hα
      obtain ⟨⟨stα, hmα⟩⟩ :=
        ih α hα hα_sub hα_ord (restrict r α) (restrict_mem hrM hα_m) hαF hαP
      let y := apply r α
      have hr_eq : r = insert (ZFSet.pair α y) (restrict r α) := by
        refine ZFSet.ext fun z ↦ ⟨fun hz ↦ ?_, fun hz ↦ ?_⟩
        · obtain ⟨l, hl, b, _, rfl⟩ := ZFSet.mem_prod.mp (hrF.1 hz)
          rcases ZFSet.mem_insert_iff.mp hl with rfl | hlα
          · have hb : b = y := (apply_eq_of_mem (isFunction_of_isFunc hrF) hz).symm
            rw [hb]; exact ZFSet.mem_insert _ _
          · exact ZFSet.mem_insert_of_mem _ (pair_mem_restrict.mpr ⟨hz, hlα⟩)
        · rcases ZFSet.mem_insert_iff.mp hz with rfl | hzr
          · exact pair_apply_mem (isFunction_of_isFunc hrF)
              ((dom_eq_of_isFunc hrF).symm ▸ ZFSet.mem_insert _ _)
          · exact (mem_restrict.mp hzr).1
      obtain ⟨hy_in, hcase⟩ := hprev α hα
      rw [hr_eq]
      rcases hcase with
          ⟨_, hkd, hr_fan⟩ | ⟨_, ⟨hkd, hr_tr⟩ | ⟨hkd, hr_bo⟩⟩ | ⟨hnot, hdef⟩
      · obtain ⟨S', p', A, hba⟩ := P.realize_fan (hδ_sub hα) stα hαF hmα hy_in hkd hr_fan
        exact ⟨⟨A.run, matchesRec_of_succ hα_ord hαF hy_in hmα A.hres
          (show S'.kinds = _ by rw [A.hkinds', hkd]) hba⟩⟩
      · obtain ⟨S', p', A, hba⟩ := P.realize_tree (hδ_sub hα) stα hαF hmα hy_in hkd hr_tr
        exact ⟨⟨A.run, matchesRec_of_succ hα_ord hαF hy_in hmα A.hres
          (show S'.kinds = _ by rw [A.hkinds', hkd]) hba⟩⟩
      · obtain ⟨R, hba⟩ := P.realize_borel (hδ_sub hα) stα hαF hmα hy_in hkd hr_bo
        exact ⟨⟨R.next, matchesRec_of_succ hα_ord hαF hy_in hmα R.hres
          (by rw [R.hkinds, hkd]) hba⟩⟩
      · obtain ⟨S', p', A, hba⟩ := P.realize_filler (hδ_sub hα) stα hαF hmα hnot
        refine ⟨⟨A.run, matchesRec_of_succ hα_ord hαF hy_in hmα A.hres ?_ ?_⟩⟩
        · change S'.kinds = _; rw [A.hkinds']; dsimp only [y]
          rw [hdef, defaultWideRec, recFst_pair]
        · intro n; change apply (S'.books n) α = _; rw [hba n]; dsimp only [y]
          rw [hdef, defaultWideRec, recSnd_pair, recFst_pair]
          exact (apply_eq_of_mem (isFunction_of_isFunc
            ((mem_funsIn omega_mem (wideRowSpace_mem s c)).mp (emptyBookRowSeq_mem s c)).2)
            (Filling.pair_mem_pairSep.mpr
              ⟨zfNat_mem_omega n, empty_mem_wideRowSpace s c, rfl⟩)).symm
    · have hex_prev : ∀ j (hj : j ∈ δ),
          Σ' st : IndExtState s c P_tag j T.θ, MatchesRec st (restrict r j) := fun j hj ↦
        Classical.choice (ih j hj
          (fun _ h ↦ hδ_sub (hδ_ord.isTransitive j hj h)) (hδ_ord.mem hj)
          (restrict r j) (restrict_mem hrM (TransitiveModel.trans s.base.sys.coords (hδ_sub hj)))
          (hrestrict_ok j hj).1 (hrestrict_ok j hj).2)
      let prev := fun j hj ↦ (hex_prev j hj).1
      have hpm : ∀ j hj, MatchesRec (prev j hj) (restrict r j) := fun j hj ↦ (hex_prev j hj).2
      have hcoh : CoherentChain prev := fun j₁ h₁ j₂ h₂ hsub ↦ by
        have hrr : restrict (restrict r j₂) j₁ = restrict r j₁ :=
          ZFSet.ext fun z ↦ ⟨fun hz ↦ by
              obtain ⟨hzm, l, hl, y, rfl⟩ := mem_restrict.mp hz
              exact pair_mem_restrict.mpr ⟨(mem_restrict.mp hzm).1, hl⟩,
            fun hz ↦ by
              obtain ⟨hzm, l, hl, y, rfl⟩ := mem_restrict.mp hz
              exact pair_mem_restrict.mpr ⟨pair_mem_restrict.mpr ⟨hzm, hsub hl⟩, hl⟩⟩
        have hsub_δ : ∀ j ∈ δ, j ⊆ δ := fun j hj ↦ hδ_ord.isTransitive j hj
        have hsub_12 : j₁ ⊆ δ := hsub_δ j₁ h₁
        have hsub_2 : j₂ ⊆ δ := hsub_δ j₂ h₂
        refine ⟨fun n ↦ ?_, ?_⟩
        · calc restrict ((prev j₂ h₂).stage.books n) j₁
              = restrict (restrict ((prev j₂ h₂).stage.books n) j₂) j₁ := by
                ext z; simp only [mem_restrict]
                exact ⟨fun ⟨hz, l, hl, y, he⟩ ↦
                    ⟨⟨hz, l, hsub hl, y, he⟩, l, hl, y, he⟩,
                  fun ⟨⟨hz, _⟩, l, hl, y, he⟩ ↦ ⟨hz, l, hl, y, he⟩⟩
            _ = restrict (unpackBook s c j₂ (restrict r j₂) n) j₁ := by
                rw [(hpm j₂ h₂).books_eq n]
            _ = unpackBook s c j₁ (restrict (restrict r j₂) j₁) n :=
                restrict_unpackBook (hrestrict_ok j₂ h₂).1 hsub n
            _ = unpackBook s c j₁ (restrict r j₁) n := by rw [hrr]
            _ = restrict ((prev j₁ h₁).stage.books n) j₁ := ((hpm j₁ h₁).books_eq n).symm
        · calc restrict (prev j₂ h₂).stage.kinds j₁
              = restrict (restrict (prev j₂ h₂).stage.kinds j₂) j₁ := by
                ext z; simp only [mem_restrict]
                exact ⟨fun ⟨hz, l, hl, y, he⟩ ↦
                    ⟨⟨hz, l, hsub hl, y, he⟩, l, hl, y, he⟩,
                  fun ⟨⟨hz, _⟩, l, hl, y, he⟩ ↦ ⟨hz, l, hl, y, he⟩⟩
            _ = restrict (unpackKinds j₂ (restrict r j₂)) j₁ := by
                rw [(hpm j₂ h₂).kinds_eq]
            _ = unpackKinds j₁ (restrict (restrict r j₂) j₁) :=
                restrict_unpackKinds (hrestrict_ok j₂ h₂).1 hsub
            _ = unpackKinds j₁ (restrict r j₁) := by rw [hrr]
            _ = restrict (prev j₁ h₁).stage.kinds j₁ := (hpm j₁ h₁).kinds_eq.symm
      let res : LimitStepResult prev := open Classical in
        if hZ : ∃ Z ∈ s.middle.carrier, Z ⊆ δ ∧ IsCountableIn s.middle.carrier Z ∧
            ∀ l ∈ δ, ∃ z ∈ Z, l ∈ z then
          P.limit_cf_omega δ hδ_sub hδ_ord hzero hlim hZ prev hcoh
        else
          P.limit_uncountable_cof δ hδ_sub hδ_ord hzero hlim
            ((ordinal_cof_dichotomy hδ_ord hlim).resolve_left hZ) prev hcoh
      exact ⟨⟨res.state,
        matchesRec_of_limit hδ_ord hlim hrF hpm res.hres_books res.hres_kinds⟩⟩

/-- Assemble the complete `WideStepHooks s c P_tag T cal` from `WideStepPack`,
driving `WideStepHooks.build_omega2_state` and
`WideRecursionCalendar.wide_book_recursion`. -/
def WideStepPack.toWideStepHooks
    {s : WideSource.{u}} {c : Construction s.ground.carrier}
    {P_tag : TagPartition s.middle} {T : WideThetaChoice s c} {cal : ZFSet.{u}}
    (P : WideStepPack s c P_tag T cal) : WideStepHooks s c P_tag T cal where
  paramSpace := P.paramSpace
  paramSpace_mem := P.paramSpace_mem
  empty_mem_paramSpace := P.empty_mem_paramSpace
  classify := P.classify
  step_fan := P.step_fan
  step_tree := P.step_tree
  step_borel := P.step_borel
  limit_cf_omega := P.limit_cf_omega
  limit_uncountable_cof := P.limit_uncountable_cof
  stepRel := wideStepRel s c P.paramSpace cal P.R_fan P.R_tree P.R_borel
  stepRel_def := wideStepRel_def s c P.paramSpace_mem P.cal_mem P.empty_mem_paramSpace
    P.R_fan_def P.R_tree_def P.R_borel_def
  stepRel_total := wideStepRel_total s c P.empty_mem_paramSpace P.htot_fan P.htot_slot
  stepRel_state := fun δ hsub hord r hrM hrF hprev ↦
    Classical.choice (P.stepRel_state_nonempty δ hsub hord r hrM hrF hprev)

end TopologyByExample.Forcing.CaptureWideModels
