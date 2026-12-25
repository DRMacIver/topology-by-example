/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.IndExtFanStepDone
public import TopologyByExample.Forcing.CaptureIteration.MixEntry
public import TopologyByExample.Forcing.CaptureRank.Fan

/-!
# Completion of `IndExtState.step_fan` (Case 1 Laver-fan `L` successor step)

Finishes Sections 3–5 of the Case 1 Laver-fan (`L`) successor step on
`IndExtState`, leaving `IndExtFanStepDone.lean` and all earlier files
untouched:

1. `coupleFanFilter_directed`: directedness of `coupleFanFilter` via
   `CaptureIteration.mix`, `FanName.normalize`, and `H(θ)` reflection of a
   table entry `e ∈ entries M true ∩ N`.
2. `fan_winning_tree_hit` and `coupleFanFilter_isElemGeneric`: proves
   `N`-genericity of `coupleFanFilter` using `read_countable_set_name`,
   `CaptureRank.chain`/`stabilizes`/`sound`, `R.code_pos_mem_quotient`,
   `LargeTransfer`, and `Tools.couple_isElemGeneric_of_maxAntichain`.
3. `G₀'_elem_eq_couple_fan`, `indGenAt_fan_step`, `elemExtAt_fan_step`,
   `hasIndExt_fan_step`, and `IndExtState.step_fan` (taking `hpow_P0`,
   `hLift`, and `hmp_prev` including `U_ro 0 ∈ gm.middleSubmodel`, with no
   `hTrace` hypothesis).

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CaptureVertices CaptureTraces CaptureStart CapturePatterns
open CaptureWide CaptureIteration CaptureIteration.Plan CaptureTheta CaptureFan
open CaptureBorelStep CaptureRank TagPartition
open Tools (HThetaFormula HThetaTerm elem_witness_of_HTheta elem_sep_mem_of_HTheta_def
  normElemFn)

variable {s : WideSource.{u}} {c : Construction s.ground.carrier}
  {P_tag : TagPartition s.middle} {δ θ : ZFSet.{u}}

/-! ### 1. Small `H(θ)`, Laver-tree, and stage helpers -/

/-- `finSeqs ZFSet.omega ⊆ N` whenever `N ≺ H(θ)^{W}` with `∅, ω ∈ N`. -/
private theorem finSeqs_sub_N_fc {W : Set ZFSet.{u}} [TransitiveModel W]
    {θ N : ZFSet.{u}} (hθW : θ ∈ W) (hθReg : IsRegularCardinalIn W θ)
    (hωθ : ZFSet.omega.{u} ∈ θ)
    (hEl : IsElemSubmodel (heredCardLtIn W θ) N)
    (h0N : (∅ : ZFSet.{u}) ∈ N) (hωN : ZFSet.omega.{u} ∈ N) :
    finSeqs ZFSet.omega.{u} ⊆ N := by
  have hωsub := elemSubmodel_omega_subset hθW hθReg hωθ hEl ⟨∅, h0N⟩
  have haux : ∀ k : ℕ, ∀ t, ZFSet.IsFunc (zfNat k) ZFSet.omega.{u} t → t ∈ N := by
    intro k
    induction k with
    | zero =>
      intro t ht
      have hte : t = ∅ := ZFSet.ext fun z ↦
        ⟨fun hz ↦ by
            obtain ⟨i, hi, _, _, rfl⟩ := ZFSet.mem_prod.mp (ht.1 hz)
            exact (ZFSet.notMem_empty i hi).elim,
         fun hz ↦ (ZFSet.notMem_empty z hz).elim⟩
      exact hte ▸ h0N
    | succ k ih =>
      intro t ht
      have hsub : restrict t (zfNat k) ∈ N := by
        refine ih (restrict t (zfNat k)) ⟨fun z hz ↦ ?_, fun i hi ↦ ?_⟩
        · obtain ⟨hzt, l, hl, y, rfl⟩ := mem_restrict.mp hz
          exact ZFSet.pair_mem_prod.mpr ⟨hl, (ZFSet.pair_mem_prod.mp (ht.1 hzt)).2⟩
        · obtain ⟨y, hy, huniq⟩ := ht.2 i (ZFSet.mem_insert_of_mem _ hi)
          exact ⟨y, pair_mem_restrict.mpr ⟨hy, hi⟩,
            fun y' hy' ↦ huniq y' (mem_restrict.mp hy').1⟩
      have hnm : zfNat.{u} k ∈ zfNat (k + 1) := ZFSet.mem_insert (zfNat k) (zfNat k)
      obtain ⟨y, hy, huniq⟩ := ht.2 (zfNat k) hnm
      have hyN : y ∈ N := hωsub (ZFSet.pair_mem_prod.mp (ht.1 hy)).2
      have hpairN := elemSubmodel_pair_mem hθW hθReg hωθ hEl (hωsub (zfNat_mem_omega k)) hyN
      have heq : t = insert (ZFSet.pair (zfNat k) y) (restrict t (zfNat k)) :=
        ZFSet.ext fun z ↦ by
          constructor
          · intro hz
            obtain ⟨i, hi, w, _, rfl⟩ := ZFSet.mem_prod.mp (ht.1 hz)
            rcases ZFSet.mem_insert_iff.mp hi with rfl | hlt
            · rw [huniq w hz]; exact ZFSet.mem_insert _ _
            · exact ZFSet.mem_insert_of_mem _ (pair_mem_restrict.mpr ⟨hz, hlt⟩)
          · intro hz
            rcases ZFSet.mem_insert_iff.mp hz with rfl | hr
            · exact hy
            · exact (mem_restrict.mp hr).1
      rw [heq]
      exact elemSubmodel_insert_mem_h hθW hθReg hωθ hEl hpairN hsub
  intro t ht
  obtain ⟨m, hm, htf⟩ := mem_finSeqs.mp ht
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hm
  have _ := hωN
  exact haux k t htf

/-- `restrict u δ = u` for `u ∈ s.base.pool δ`. -/
private theorem restrict_self_pool_fc {u : ZFSet.{u}} (hu : u ∈ s.base.pool δ) :
    restrict u δ = u :=
  ZFSet.ext fun z ↦ ⟨fun hz ↦ (mem_restrict.mp hz).1, fun hz ↦ by
    obtain ⟨l, w, rfl⟩ := (mem_pool.mp hu).fn.1 z hz
    exact mem_restrict.mpr ⟨hz, l, (mem_pool.mp hu).bound (mem_dom.mpr ⟨w, hz⟩), w, rfl⟩⟩

/-- `normPoset P` membership of `P` and `le` in `N`, delegating to `IndExtTreeCheck`. -/
private theorem normPoset_mem_N_fc {M : CTM.{u}} {P : ForcingPoset M.carrier}
    {θ N : ZFSet.{u}} (hθM : θ ∈ M.carrier) (hθReg : IsRegularCardinalIn M.carrier θ)
    (hωθ : ZFSet.omega.{u} ∈ θ)
    (hEl : IsElemSubmodel (heredCardLtIn M.carrier θ) N)
    (hPN : P.P ∈ N) (hLeN : P.le ∈ N) (h1N : P.one ∈ N) :
    (normPoset P).P ∈ N ∧ (normPoset P).le ∈ N :=
  ⟨normPoset_P_mem_N hθM hθReg hωθ hEl P hPN h1N,
   normPoset_le_mem_N hθM hθReg hωθ hEl P hPN hLeN h1N⟩

/-- Every element of `finSeqs ZFSet.omega` is a function `dom s → ω`. -/
private theorem finSeqs_func_fc {s : ZFSet.{u}} (hs : s ∈ finSeqs ZFSet.omega.{u}) :
    ZFSet.IsFunc (dom s) ZFSet.omega.{u} s := by
  obtain ⟨k, _, hkf⟩ := mem_finSeqs.mp hs
  have hdeq : dom s = k := ZFSet.ext fun i ↦ by
    constructor
    · intro hi; obtain ⟨y, hy⟩ := mem_dom.mp hi; exact (ZFSet.pair_mem_prod.mp (hkf.1 hy)).1
    · intro hi; obtain ⟨y, hy, _⟩ := hkf.2 i hi; exact mem_dom.mpr ⟨y, hy⟩
  exact hdeq.symm ▸ hkf

/-- Any prefix `a ⊆ b` of a node `b ∈ T` in a Laver tree `T` belongs to `T`. -/
@[nolint unusedArguments]
private theorem mem_of_sub_laver {V : Set ZFSet.{u}} [TransitiveModel V]
    {T a b : ZFSet.{u}} (hL : IsLaverTree V T)
    (ha : a ∈ finSeqs ZFSet.omega.{u}) (hab : a ⊆ b) (hb : b ∈ T) : a ∈ T := by
  have hbf : b ∈ finSeqs ZFSet.omega.{u} := hL.2.1 hb
  have hda := finSeqs_dom_mem_omega ha
  have hdb := finSeqs_dom_mem_omega hbf
  have hsub_d : dom a ⊆ dom b := fun i hi ↦ by
    obtain ⟨y, hy⟩ := mem_dom.mp hi
    exact mem_dom.mpr ⟨y, hab hy⟩
  have hres : restrict b (dom a) = a := ZFSet.ext fun z ↦ by
    rw [mem_restrict]
    constructor
    · rintro ⟨hzb, i, hi, y, rfl⟩
      obtain ⟨y', hy'⟩ := mem_dom.mp hi
      exact ((isFunction_of_isFunc (finSeqs_func_fc hbf)).2 i y y' hzb (hab hy')) ▸ hy'
    · intro hza
      obtain ⟨i, hi, y, _, rfl⟩ := ZFSet.mem_prod.mp ((finSeqs_func_fc ha).1 hza)
      exact ⟨hab hza, i, hi, y, rfl⟩
  rcases (isOrdinal_omega.mem hda).mem_trichotomous (isOrdinal_omega.mem hdb) with hlt | heq | hgt
  · exact hres ▸ hL.2.2.1 b hb (dom a) hlt
  · have : a = b := ZFSet.ext fun z ↦
      ⟨fun hz ↦ hab hz, fun hz ↦ by
        obtain ⟨i, hi, y, _, rfl⟩ := ZFSet.mem_prod.mp ((finSeqs_func_fc hbf).1 hz)
        obtain ⟨y', hy'⟩ := mem_dom.mp (heq.symm ▸ hi)
        exact ((isFunction_of_isFunc (finSeqs_func_fc hbf)).2 i y y' hz (hab hy')) ▸ hy'⟩
    exact this ▸ hb
  · exact (ZFSet.mem_irrefl (dom b) (hsub_d hgt)).elim

/-- Cone-restricted intersection of two Laver trees `T₁, T₂ ∈ F.poset.P` at a
common node `st ∈ T₁ ∩ T₂` extending both stems. -/
private theorem cone_inter_mem_fanPoset {V : Set ZFSet.{u}} [TransitiveModel V]
    {F : CaptureFan.System V} {T₁ T₂ s₁ s₂ st : ZFSet.{u}}
    (hT₁ : T₁ ∈ F.poset.P) (hT₂ : T₂ ∈ F.poset.P)
    (hs₁ : F.Stem T₁ s₁) (hs₂ : F.Stem T₂ s₂)
    (hst₁ : st ∈ T₁) (hst₂ : st ∈ T₂) (h1st : s₁ ⊆ st) (h2st : s₂ ⊆ st) :
    let T := ZFSet.sep (fun v ↦ v ∈ T₁ ∧ v ∈ T₂ ∧ (v ⊆ st ∨ st ⊆ v)) (finSeqs ZFSet.omega.{u})
    T ∈ F.poset.P ∧ F.Stem T st := by
  intro T
  have hL₁ := (F.mem_poset.mp hT₁).1
  have hL₂ := (F.mem_poset.mp hT₂).1
  have hstf : st ∈ finSeqs ZFSet.omega.{u} := hL₁.2.1 hst₁
  have hTm : T ∈ V := by
    have _ : T₁ ∈ V := hL₁.1
    have _ : T₂ ∈ V := hL₂.1
    have _ : st ∈ V := TransitiveModel.trans (finSeqs_mem_of_mem omega_mem) hstf
    exact sep_mem_of_definable (by zfdef) (finSeqs_mem_of_mem omega_mem)
  have hTsub : T ⊆ finSeqs ZFSet.omega.{u} := ZFSet.sep_subset
  have hpref : ∀ v ∈ T, ∀ r ∈ dom v, restrict v r ∈ T := fun v hv r hr ↦ by
    obtain ⟨hvf, hv₁, hv₂, hcomp⟩ := ZFSet.mem_sep.mp hv
    have hrω : r ∈ ZFSet.omega.{u} :=
      isOrdinal_omega.isTransitive _ (finSeqs_dom_mem_omega hvf) hr
    have hsub_r : r ⊆ dom v := fun a ha ↦
      (isOrdinal_omega.mem (finSeqs_dom_mem_omega hvf)).isTransitive _ hr ha
    have hrf : restrict v r ∈ finSeqs ZFSet.omega.{u} := restrict_mem_finSeqs hvf hsub_r hrω
    refine ZFSet.mem_sep.mpr ⟨hrf, hL₁.2.2.1 v hv₁ r hr, hL₂.2.2.1 v hv₂ r hr, ?_⟩
    rcases hcomp with hvs | hsv
    · exact .inl fun z hz ↦ hvs (mem_restrict.mp hz).1
    · rcases (isOrdinal_omega.mem hrω).mem_trichotomous
        (isOrdinal_omega.mem (finSeqs_dom_mem_omega hstf)) with hlt | heq | hgt
      · refine .inl fun z hz ↦ ?_
        obtain ⟨hzw, a, ha, y, rfl⟩ := mem_restrict.mp hz
        obtain ⟨y', hy'⟩ := mem_dom.mp
          ((isOrdinal_omega.mem (finSeqs_dom_mem_omega hstf)).isTransitive _ hlt ha)
        exact ((isFunction_of_isFunc (finSeqs_func_fc hvf)).2 a y y' hzw (hsv hy')) ▸ hy'
      · refine .inl fun z hz ↦ ?_
        obtain ⟨hzw, a, ha, y, rfl⟩ := mem_restrict.mp hz
        obtain ⟨y', hy'⟩ := mem_dom.mp (heq ▸ ha)
        exact ((isFunction_of_isFunc (finSeqs_func_fc hvf)).2 a y y' hzw (hsv hy')) ▸ hy'
      · refine .inr fun z hz ↦ ?_
        obtain ⟨a, ha, y, _, rfl⟩ := ZFSet.mem_prod.mp ((finSeqs_func_fc hstf).1 hz)
        exact pair_mem_restrict.mpr ⟨hsv hz, (isOrdinal_omega.mem hrω).isTransitive _ hgt ha⟩
  have hstem : F.Stem T st := by
    refine ⟨ZFSet.mem_sep.mpr ⟨hstf, hst₁, hst₂, .inl fun _ h ↦ h⟩,
      fun v hv ↦ (ZFSet.mem_sep.mp hv).2.2.2, fun v hv hsv ↦ ?_⟩
    obtain ⟨hvf, hv₁, hv₂, _⟩ := ZFSet.mem_sep.mp hv
    have hlab_eq : CreatureQSet.lab T v =
        CreatureQSet.lab T₁ v ∩ CreatureQSet.lab T₂ v := ZFSet.ext fun j ↦ by
      simp only [CreatureQSet.lab, ZFSet.mem_inter, ZFSet.mem_sep, T]
      constructor
      · rintro ⟨hj, _, h1, h2, _⟩; exact ⟨⟨hj, h1⟩, ⟨hj, h2⟩⟩
      · rintro ⟨⟨hj, h1⟩, ⟨_, h2⟩⟩
        exact ⟨hj, snoc_mem_finSeqs hvf hj, h1, h2,
          .inr fun z hz ↦ ZFSet.mem_insert_of_mem _ (hsv hz)⟩
    rw [hlab_eq]
    exact (F.ultra v hvf).inter _ (hs₁.2.2 v hv₁ (h1st.trans hsv)) _
      (hs₂.2.2 v hv₂ (h2st.trans hsv))
  exact ⟨F.mem_poset.mpr ⟨⟨hTm, hTsub, hpref, st, hstem.laver hTsub⟩, st, hstem⟩, hstem⟩

/-- If `T ⊆ T₁` with `F.Stem T st` and `F.Stem T₁ s₁`, then `s₁ ⊆ st`. -/
private theorem stem_le_of_subset {V : Set ZFSet.{u}} [TransitiveModel V]
    {F : CaptureFan.System V} {T T₁ st s₁ : ZFSet.{u}}
    (hT : T ∈ F.poset.P) (hT₁ : T₁ ∈ F.poset.P)
    (hst : F.Stem T st) (hs₁ : F.Stem T₁ s₁) (hsub : T ⊆ T₁) : s₁ ⊆ st := by
  have hst₁ : st ∈ T₁ := hsub hst.1
  rcases hs₁.2.1 st hst₁ with hlt | hle
  · by_contra hns
    have hss : st ≠ s₁ := fun he ↦ hns (he ▸ fun _ h ↦ h)
    have hstf := (F.mem_poset.mp hT).1.2.1 hst.1
    have hs₁f := (F.mem_poset.mp hT₁).1.2.1 hs₁.1
    have hlt_d : dom st ∈ dom s₁ := by
      rcases (isOrdinal_omega.mem (finSeqs_dom_mem_omega hstf)).mem_trichotomous
          (isOrdinal_omega.mem (finSeqs_dom_mem_omega hs₁f)) with h | he | h
      · exact h
      · exfalso; apply hss; ext z; constructor
        · exact fun hz ↦ hlt hz
        · intro hz
          obtain ⟨a, ha, y, _, rfl⟩ := ZFSet.mem_prod.mp ((finSeqs_func_fc hs₁f).1 hz)
          obtain ⟨y', hy'⟩ := mem_dom.mp (he.symm ▸ ha)
          exact ((isFunction_of_isFunc (finSeqs_func_fc hs₁f)).2 a y y' hz (hlt hy')) ▸ hy'
      · exfalso
        have hsub_d : dom s₁ ⊆ dom st :=
          (isOrdinal_omega.mem (finSeqs_dom_mem_omega hstf)).isTransitive _ h
        exact hns fun z hz ↦ by
          obtain ⟨a, ha, y, _, rfl⟩ := ZFSet.mem_prod.mp ((finSeqs_func_fc hs₁f).1 hz)
          obtain ⟨y', hy'⟩ := mem_dom.mp (hsub_d ha)
          exact ((isFunction_of_isFunc (finSeqs_func_fc hs₁f)).2 a y y' hz (hlt hy')) ▸ hy'
    obtain ⟨k₀, hk₀⟩ := mem_dom.mp hlt_d
    have hsn_in : ∀ k ∈ CreatureQSet.lab T st, k = k₀ := fun k hk ↦ by
      obtain ⟨_, hsk⟩ := ZFSet.mem_sep.mp hk
      have hsk₁ : snoc st k ∈ T₁ := hsub hsk
      have hp_mem : ZFSet.pair (dom st) k ∈ snoc st k := by
        unfold snoc; exact ZFSet.mem_insert _ _
      rcases hs₁.2.1 (snoc st k) hsk₁ with h1 | h2
      · exact (isFunction_of_isFunc (finSeqs_func_fc hs₁f)).2 (dom st) k k₀ (h1 hp_mem) hk₀
      · exact (isFunction_of_isFunc (finSeqs_func_fc ((F.mem_poset.mp hT).1.2.1 hsk))).2
          (dom st) k k₀ hp_mem (h2 hk₀)
    have hL := hst.2.2 st hst.1 (fun _ h ↦ h)
    have hk₀ω : k₀ ∈ ZFSet.omega.{u} :=
      (ZFSet.pair_mem_prod.mp ((finSeqs_func_fc hs₁f).1 hk₀)).2
    obtain ⟨k₁, _, hlt_k, hk₁⟩ := (F.ultra st hstf).unbounded _ hL k₀ hk₀ω
    have h1 := hsn_in k₁ hk₁
    subst h1
    exact ZFSet.mem_irrefl k₁ hlt_k
  · exact hle

/-- Two Laver trees `T₁, T₂ ∈ F.poset.P` with stems `s₁, s₂` are compatible iff
`s₁ ∈ T₂` and `s₂ ∈ T₁`. -/
private theorem fan_compat_iff {V : Set ZFSet.{u}} [TransitiveModel V]
    {F : CaptureFan.System V} {T₁ T₂ s₁ s₂ : ZFSet.{u}}
    (hT₁ : T₁ ∈ F.poset.P) (hT₂ : T₂ ∈ F.poset.P)
    (hs₁ : F.Stem T₁ s₁) (hs₂ : F.Stem T₂ s₂) :
    F.poset.Compat T₁ T₂ ↔ s₁ ∈ T₂ ∧ s₂ ∈ T₁ := by
  constructor
  · rintro ⟨T, hT, hT1, hT2⟩
    obtain ⟨st, hst⟩ := (F.mem_poset.mp hT).2
    have h1 := stem_le_of_subset hT hT₁ hst hs₁ (F.le_iff.mp hT1).2.2
    have h2 := stem_le_of_subset hT hT₂ hst hs₂ (F.le_iff.mp hT2).2.2
    exact ⟨mem_of_sub_laver (F.mem_poset.mp hT₂).1 ((F.mem_poset.mp hT₁).1.2.1 hs₁.1) h1
        ((F.le_iff.mp hT2).2.2 hst.1),
      mem_of_sub_laver (F.mem_poset.mp hT₁).1 ((F.mem_poset.mp hT₂).1.2.1 hs₂.1) h2
        ((F.le_iff.mp hT1).2.2 hst.1)⟩
  · rintro ⟨hs₁₂, hs₂₁⟩
    rcases hs₁.2.1 s₂ hs₂₁ with h12 | h21
    · obtain ⟨hTP, _⟩ := cone_inter_mem_fanPoset hT₁ hT₂ hs₁ hs₂ hs₁.1 hs₁₂
        (fun _ h ↦ h) h12
      exact ⟨_, hTP, F.le_iff.mpr ⟨hTP, hT₁, fun _ h ↦ (ZFSet.mem_sep.mp h).2.1⟩,
        F.le_iff.mpr ⟨hTP, hT₂, fun _ h ↦ (ZFSet.mem_sep.mp h).2.2.1⟩⟩
    · obtain ⟨hTP, _⟩ := cone_inter_mem_fanPoset hT₁ hT₂ hs₁ hs₂ hs₂₁ hs₂.1
        h21 (fun _ h ↦ h)
      exact ⟨_, hTP, F.le_iff.mpr ⟨hTP, hT₁, fun _ h ↦ (ZFSet.mem_sep.mp h).2.1⟩,
        F.le_iff.mpr ⟨hTP, hT₂, fun _ h ↦ (ZFSet.mem_sep.mp h).2.2.1⟩⟩

/-- `PairTest` is reflexive on any entry `e ∈ entries M true`. -/
private theorem pairTest_refl_fc {S : RemapStageData s c P_tag δ}
    {S' : RemapStageData s c P_tag (insert δ δ)} {m : ZFSet.{u}} {U X : ℕ → ZFSet.{u}} {n : ℕ}
    (L : CaptureIteration.Table (normPoset (S.iters n).poset) m (U n) (X n) true)
    (htest_iff : ∀ a ∈ (extraZeroLift s c n).P, ∀ u ∈ s.base.pool δ,
      ∀ e ∈ entries s.middle.carrier true, ∀ e' ∈ entries s.middle.carrier true,
      PairTest (S'.books n) δ a u e e' ↔
        ZFSet.pair (normElem (S.iters n).poset.one (ZFSet.pair a u)) (ZFSet.pair e e') ∈
          row s.middle.carrier (normPoset (S.iters n).poset).P
            (normPoset (S.iters n).poset).le (X n) true)
    {a u e : ZFSet.{u}} (ha : a ∈ (extraZeroLift s c n).P) (hu : u ∈ s.base.pool δ)
    (he : e ∈ entries s.middle.carrier true) :
    PairTest (S'.books n) δ a u e e := by
  have h1 := ZFSet.pair_mem_prod.mpr ⟨ha, hu⟩
  exact (htest_iff a ha u hu e he e he).mpr
    ((L.row_iff (show normElem (S.iters n).poset.one (ZFSet.pair a u) ∈
        (normPoset (S.iters n).poset).P from mem_normDom.mpr ⟨ZFSet.pair a u, h1, rfl⟩)
      he he).mpr fun _ _ _ _ h ↦ h)

/-- Helper: `ZFSet.pair (t₁ ρ) (t₂ ρ) ∈ t₃ ρ` as an `HThetaFormula`. -/
private theorem ht_pm_fc {W : Set ZFSet.{u}} [TransitiveModel W] {θ : ZFSet.{u}}
    (hθW : θ ∈ W) (hθReg : IsRegularCardinalIn W θ) (hωθ : ZFSet.omega.{u} ∈ θ)
    {t₁ t₂ t₃ : (ℕ → ZFSet.{u}) → ZFSet.{u}}
    (ht₁ : HThetaTerm W θ t₁) (ht₂ : HThetaTerm W θ t₂) (ht₃ : HThetaTerm W θ t₃) :
    HThetaFormula W θ fun ρ ↦ ZFSet.pair (t₁ ρ) (t₂ ρ) ∈ t₃ ρ :=
  HThetaFormula.mem (HThetaTerm.pair hθW hθReg hωθ ht₁ ht₂) ht₃

/-- Helper: bounded `∀ x ∈ t, P` as an `HThetaFormula`. -/
private theorem ht_ball_fc {W : Set ZFSet.{u}} [TransitiveModel W] {θ : ZFSet.{u}}
    (hθW : θ ∈ W) (hθReg : IsRegularCardinalIn W θ)
    {t : (ℕ → ZFSet.{u}) → ZFSet.{u}} (ht : HThetaTerm W θ t)
    {P : (ℕ → ZFSet.{u}) → Prop} (hP : HThetaFormula W θ P) :
    HThetaFormula W θ fun ρ ↦ ∀ x ∈ t ρ, P (envCons x ρ) :=
  (HThetaFormula.all ((HThetaFormula.mem (HThetaTerm.var 0) ht.shift).imp hP)).of_iff fun ρ hρ ↦
    ⟨fun h x hx ↦ h x (heredCardLtIn_isTransitive hθW hθReg.1 _ (ht.mem ρ hρ) hx) hx,
     fun h x _ hx ↦ h x hx⟩

/-- Helper: bounded `∃ x ∈ t, P` as an `HThetaFormula`. -/
private theorem ht_bex_fc {W : Set ZFSet.{u}} [TransitiveModel W] {θ : ZFSet.{u}}
    (hθW : θ ∈ W) (hθReg : IsRegularCardinalIn W θ)
    {t : (ℕ → ZFSet.{u}) → ZFSet.{u}} (ht : HThetaTerm W θ t)
    {P : (ℕ → ZFSet.{u}) → Prop} (hP : HThetaFormula W θ P) :
    HThetaFormula W θ fun ρ ↦ ∃ x ∈ t ρ, P (envCons x ρ) :=
  (HThetaFormula.ex ((HThetaFormula.mem (HThetaTerm.var 0) ht.shift).and hP)).of_iff fun ρ hρ ↦
    ⟨fun ⟨x, _, hx, hp⟩ ↦ ⟨x, hx, hp⟩,
     fun ⟨x, hx, hp⟩ ↦ ⟨x, heredCardLtIn_isTransitive hθW hθReg.1 _ (ht.mem ρ hρ) hx, hx, hp⟩⟩

/-- Helper: `t₁ ρ ⊆ t₂ ρ` as an `HThetaFormula`. -/
private theorem ht_sub_fc {W : Set ZFSet.{u}} [TransitiveModel W] {θ : ZFSet.{u}}
    (hθW : θ ∈ W) (hθReg : IsRegularCardinalIn W θ)
    {t₁ t₂ : (ℕ → ZFSet.{u}) → ZFSet.{u}}
    (ht₁ : HThetaTerm W θ t₁) (ht₂ : HThetaTerm W θ t₂) :
    HThetaFormula W θ fun ρ ↦ t₁ ρ ⊆ t₂ ρ :=
  ht_ball_fc hθW hθReg ht₁ (HThetaFormula.mem (HThetaTerm.var 0) ht₂.shift)

/-- Helper: `∃ w₁ ∈ P, (w, w₁) ∈ l ∧ (check ∅ v, w₁) ∈ τ` as an `HThetaFormula`. -/
private theorem ht_forcesInNice {W : Set ZFSet.{u}} [TransitiveModel W] {θ : ZFSet.{u}}
    (hθW : θ ∈ W) (hθReg : IsRegularCardinalIn W θ) (hωθ : ZFSet.omega.{u} ∈ θ)
    {tP tl tw t0 tv tτ : (ℕ → ZFSet.{u}) → ZFSet.{u}}
    (hP : HThetaTerm W θ tP) (hl : HThetaTerm W θ tl) (hw : HThetaTerm W θ tw)
    (h0 : HThetaTerm W θ t0) (hv : HThetaTerm W θ tv) (hτ : HThetaTerm W θ tτ) :
    HThetaFormula W θ fun ρ ↦
      ∃ w₁ ∈ tP ρ, ZFSet.pair (tw ρ) w₁ ∈ tl ρ ∧
        ZFSet.pair (check (t0 ρ) (tv ρ)) w₁ ∈ tτ ρ :=
  ht_bex_fc hθW hθReg hP
    ((ht_pm_fc hθW hθReg hωθ hw.shift (HThetaTerm.var 0) hl.shift).and
     (ht_pm_fc hθW hθReg hωθ
       (HThetaTerm.check hθW hθReg hωθ h0.shift hv.shift) (HThetaTerm.var 0) hτ.shift))

/-- Helper: `laverNiceB` forced inclusion `∀ v ∈ FS, ∀ w₀ ∈ P, w₀ ≤ r → (w₀ ⊩ v ∈ a) →
∀ w' ∈ P, w' ≤ w₀ → ∃ w'' ∈ P, w'' ≤ w' ∧ (w'' ⊩ v ∈ b)` holds iff `ForcedSub`. -/
private theorem forcedSub_iff_nice {M : CTM.{u}} {P : ForcingPoset M.carrier}
    {r a b : ZFSet.{u}} (ho : P.one = ∅) (hr : r ∈ P.P)
    (ha : a ∈ laverNiceB M.carrier P.P P.le) (hb : b ∈ laverNiceB M.carrier P.P P.le) :
    ForcedSub M.carrier P.P P.le r a b ↔
      ∀ v ∈ finSeqs ZFSet.omega.{u}, ∀ w₀ ∈ P.P, P.Le w₀ r →
        (∃ w₁ ∈ P.P, P.Le w₀ w₁ ∧ ZFSet.pair (check ∅ v) w₁ ∈ a) →
        ∀ w' ∈ P.P, P.Le w' w₀ →
          ∃ w'' ∈ P.P, P.Le w'' w' ∧
            ∃ w₂ ∈ P.P, P.Le w'' w₂ ∧ ZFSet.pair (check ∅ v) w₂ ∈ b := by
  have han := nice_name ho ha
  have hbn := nice_name ho hb
  have hasub := ((mem_laverNiceB P.P_mem).mp ha).2.1
  have hbsub := ((mem_laverNiceB P.P_mem).mp hb).2.1
  rw [sub_iff han hbn hr]
  constructor
  · intro hall v hv w₀ hw₀ hwr ⟨w₁, hw₁, hw01, hmem⟩ w' hw' hww'
    by_contra hno
    push Not at hno
    obtain ⟨G, hG, hw'G⟩ := exists_generic M P hw'
    have hw₀G := hG.upward hw'G hw₀ hww'
    have hrG := hG.upward hw₀G hr hwr
    have hw₁G := hG.upward hw₀G hw₁ hw01
    have h1G : (∅ : ZFSet.{u}) ∈ G := ho ▸ hG.one_mem
    have hva : v ∈ val G a := mem_val.mpr ⟨check ∅ v, w₁, hmem, hw₁G, val_check h1G v⟩
    have hvb : v ∈ val G b := hall G hG hrG hva
    obtain ⟨σ, w₂, hm2, hw₂G, he⟩ := mem_val.mp hvb
    obtain ⟨hσc, hw₂P⟩ := ZFSet.pair_mem_prod.mp (hbsub hm2)
    obtain ⟨v', _, rfl⟩ := mem_finSeqsCkImg.mp hσc
    rw [val_check h1G v'] at he; subst he
    obtain ⟨w'', hw''G, hw''1, hw''2⟩ := hG.directed hw'G hw₂G
    exact hno w'' (hG.subset hw''G) hw''1 w₂ hw₂P hw''2 hm2
  · intro hall G hG hrG v hva
    obtain ⟨σ, w₁, hm1, hw₁G, he⟩ := mem_val.mp hva
    obtain ⟨hσc, hw₁P⟩ := ZFSet.pair_mem_prod.mp (hasub hm1)
    obtain ⟨v', hv', rfl⟩ := mem_finSeqsCkImg.mp hσc
    have h1G : (∅ : ZFSet.{u}) ∈ G := ho ▸ hG.one_mem
    rw [val_check h1G v'] at he; subst he
    obtain ⟨w₀, hw₀G, hw0r, hw01⟩ := hG.directed hrG hw₁G
    let D := ZFSet.sep (fun w'' ↦ ¬ P.Compat w'' w₀ ∨
      ∃ w₂ ∈ P.P, P.Le w'' w₂ ∧ ZFSet.pair (check ∅ v') w₂ ∈ b) P.P
    have hDm : D ∈ M.carrier := by
      have _ := P.P_mem; have _ := P.le_mem
      have _ := check_mem (empty_mem M.carrier)
        (M.model.trans (finSeqs_mem_of_mem omega_mem) hv')
      have _ := hbn.mem
      have hleP := CapturePatterns.le_def P
      have hck_m : check ∅ v' ∈ M.carrier :=
        check_mem (empty_mem M.carrier) (M.model.trans (finSeqs_mem_of_mem omega_mem) hv')
      have _ := hck_m
      have hd1 : Definable1 M.carrier fun w'' ↦ ¬ P.Compat w'' w₀ := by
        have _ : w₀ ∈ M.carrier := M.model.trans P.P_mem (hG.subset hw₀G)
        have _ := P.P_mem; have _ := P.le_mem
        unfold ForcingPoset.Compat
        zfdef [hleP]
      have hd2 : Definable1 M.carrier fun w'' ↦
          ∃ w₂ ∈ P.P, P.Le w'' w₂ ∧ ZFSet.pair (check ∅ v') w₂ ∈ b := by
        have _ := P.P_mem; have _ := P.le_mem; have _ := hbn.mem
        zfdef [hleP]
      exact sep_mem_of_definable
        (show Definable1 M.carrier fun w'' ↦
            ¬ P.Compat w'' w₀ ∨ ∃ w₂ ∈ P.P, P.Le w'' w₂ ∧ ZFSet.pair (check ∅ v') w₂ ∈ b from
          DefinablePred.or hd1 hd2) P.P_mem
    have hDd : P.IsDense D := fun w' hw' ↦ by
      by_cases hc : P.Compat w' w₀
      · obtain ⟨u, hu, huw', huw₀⟩ := hc
        obtain ⟨w'', hw'', hwu, w₂, hw₂, hw2, hm2⟩ :=
          hall v' hv' w₀ (hG.subset hw₀G) hw0r ⟨w₁, hw₁P, hw01, hm1⟩ u hu huw₀
        exact ⟨w'', ZFSet.mem_sep.mpr ⟨hw'', .inr ⟨w₂, hw₂, hw2, hm2⟩⟩, hwu.trans huw'⟩
      · exact ⟨w', ZFSet.mem_sep.mpr ⟨hw', .inl hc⟩, P.le_refl w' hw'⟩
    obtain ⟨w'', hw''G, hw''D⟩ := hG.meets_dense D hDm hDd
    rcases (ZFSet.mem_sep.mp hw''D).2 with hnc | ⟨w₂, hw₂P, hw2, hm2⟩
    · exact (hnc (hG.compat hw''G hw₀G)).elim
    · exact mem_val.mpr ⟨check ∅ v', w₂, hm2, hG.upward hw''G hw₂P hw2, val_check h1G v'⟩

/-- Helper: `ZFSet.IsFunc (t₁ ρ) (t₂ ρ) (t₃ ρ)` as an `HThetaFormula`. -/
private theorem ht_isFunc_fc {W : Set ZFSet.{u}} [TransitiveModel W] {θ : ZFSet.{u}}
    (hθW : θ ∈ W) (hθReg : IsRegularCardinalIn W θ) (hωθ : ZFSet.omega.{u} ∈ θ)
    {t₁ t₂ t₃ : (ℕ → ZFSet.{u}) → ZFSet.{u}}
    (h₁ : HThetaTerm W θ t₁) (h₂ : HThetaTerm W θ t₂) (h₃ : HThetaTerm W θ t₃) :
    HThetaFormula W θ fun ρ ↦ ZFSet.IsFunc (t₁ ρ) (t₂ ρ) (t₃ ρ) :=
  ((ht_ball_fc hθW hθReg h₃
      (ht_bex_fc hθW hθReg h₁.shift
        (ht_bex_fc hθW hθReg h₂.shift.shift
          (HThetaFormula.eq (HThetaTerm.var 2)
            (HThetaTerm.pair hθW hθReg hωθ (HThetaTerm.var 1) (HThetaTerm.var 0)))))).and
    (ht_ball_fc hθW hθReg h₁
      (ht_bex_fc hθW hθReg h₂.shift
        ((ht_pm_fc hθW hθReg hωθ (HThetaTerm.var 1) (HThetaTerm.var 0) h₃.shift.shift).and
         (ht_ball_fc hθW hθReg h₂.shift.shift
           ((ht_pm_fc hθW hθReg hωθ (HThetaTerm.var 2) (HThetaTerm.var 0)
               h₃.shift.shift.shift).imp
             (HThetaFormula.eq (HThetaTerm.var 0) (HThetaTerm.var 1)))))))).of_iff fun ρ _ ↦ by
    simp only [ZFSet.IsFunc, ZFSet.subset_def, envCons_zero, envCons_succ]
    refine ⟨fun ⟨hsub, htot⟩ ↦ ⟨fun z hz ↦ ZFSet.mem_prod.mpr (hsub z hz), fun a ha ↦ ?_⟩,
      fun ⟨hsub, htot⟩ ↦ ⟨fun z hz ↦ ZFSet.mem_prod.mp (hsub hz), fun a ha ↦ ?_⟩⟩
    · obtain ⟨b, hb, hab, huniq⟩ := htot a ha
      exact ⟨b, hab, fun b' hb' ↦ huniq b'
        (let ⟨_, _, y, hy, he⟩ := hsub _ hb'; (ZFSet.pair_inj.mp he).2 ▸ hy) hb'⟩
    · obtain ⟨b, hab, huniq⟩ := htot a ha
      obtain ⟨_, _, b', hb', he⟩ := ZFSet.mem_prod.mp (hsub hab)
      exact ⟨b, (ZFSet.pair_inj.mp he).2 ▸ hb', hab, fun b'' _ hb'' ↦ huniq b'' hb''⟩

set_option linter.longDeclaration false in
/-- Helper: `elem_witness` of a table entry `e = pair idx ξ ∈ entries M true ∩ N`
below `τ₁, τ₂` at condition `r_n ∈ PN.P ∩ N` and containing their cone intersection
above `st`. -/
private theorem elem_entry_cone_inter_fan {S : RemapStageData s c P_tag δ}
    {params : ZFSet.{u}} {gm : GoodCutModel s θ} (mp : ModelParams S params gm)
    {m : ZFSet.{u}} {U X : ℕ → ZFSet.{u}} {n : ℕ}
    (L : CaptureIteration.Table (normPoset (S.iters n).poset) m (U n) (X n) true)
    (hXN : X n ∈ gm.middleSubmodel)
    (h0N : (∅ : ZFSet.{u}) ∈ gm.middleSubmodel)
    {r e₁ e₂ st : ZFSet.{u}}
    (hrP : r ∈ (S.iters n).poset.P) (hrN : r ∈ gm.middleSubmodel)
    (he₁ : e₁ ∈ entries s.middle.carrier true) (he₁N : e₁ ∈ gm.middleSubmodel)
    (he₂ : e₂ ∈ entries s.middle.carrier true) (he₂N : e₂ ∈ gm.middleSubmodel)
    (hstf : st ∈ finSeqs ZFSet.omega.{u}) (hstN : st ∈ gm.middleSubmodel)
    (hr_good : ∀ G, ∀ hG : IsGeneric (S.iters n).poset G, r ∈ G →
      let F := L.fan.system (normFilter_generic hG)
      let T₁ := val (normFilter (S.iters n).poset G) (apply (X n) e₁)
      let T₂ := val (normFilter (S.iters n).poset G) (apply (X n) e₂)
      let T := ZFSet.sep (fun v ↦ v ∈ T₁ ∧ v ∈ T₂ ∧ (v ⊆ st ∨ st ⊆ v)) (finSeqs ZFSet.omega.{u})
      T ∈ F.poset.P ∧ F.Stem T st) :
    let PN := normPoset (S.iters n).poset
    let r_n := normElem (S.iters n).poset.one r
    ∃ e ∈ entries s.middle.carrier true, e ∈ gm.middleSubmodel ∧
      apply m (Capture.Trace.unpack e).1 = st ∧
      ForcedSub s.middle.carrier PN.P PN.le r_n (apply (X n) e) (apply (X n) e₁) ∧
      ForcedSub s.middle.carrier PN.P PN.le r_n (apply (X n) e) (apply (X n) e₂) ∧
      ∀ v ∈ finSeqs ZFSet.omega.{u}, (v ⊆ st ∨ st ⊆ v) →
        ∀ w₀ ∈ PN.P, PN.Le w₀ r_n →
          (∃ w₁ ∈ PN.P, PN.Le w₀ w₁ ∧ ZFSet.pair (check ∅ v) w₁ ∈ apply (X n) e₁) →
          (∃ w₂ ∈ PN.P, PN.Le w₀ w₂ ∧ ZFSet.pair (check ∅ v) w₂ ∈ apply (X n) e₂) →
          ∀ w' ∈ PN.P, PN.Le w' w₀ →
            ∃ w'' ∈ PN.P, PN.Le w'' w' ∧
              ∃ w₃ ∈ PN.P, PN.Le w'' w₃ ∧ ZFSet.pair (check ∅ v) w₃ ∈ apply (X n) e := by
  intro PN r_n
  let M := s.middle.carrier
  let N := gm.middleSubmodel
  have hθM := s.ground_sub gm.theta_mem
  have hθReg := mp.theta_reg_M
  have h1θ := mp.aleph1_lt_theta
  have hωθ := omega_mem_of_aleph1_mem hθReg h1θ
  have hEl := mp.elem.2.2
  have hH := heredCardLtIn_isTransitive hθM hθReg.1
  have hPₙN := mp.iterP_mem n
  have hLₙN := mp.iterLe_mem n
  have h1ₙN := iter_one_mem_elem mp n
  obtain ⟨hPN_N, hLN_N⟩ := normPoset_mem_N_fc hθM hθReg hωθ hEl hPₙN hLₙN h1ₙN
  have hrnP : r_n ∈ PN.P := mem_normDom.mpr ⟨r, hrP, rfl⟩
  have hrnN : r_n ∈ N := normElem_mem_N hθM hθReg hωθ hEl h1ₙN hrN
  have hτ₁N : apply (X n) e₁ ∈ N := elemSubmodel_apply_mem_h hθM hθReg hEl hXN he₁N
  have hτ₂N : apply (X n) e₂ ∈ N := elemSubmodel_apply_mem_h hθM hθReg hEl hXN he₂N
  have hωN : ZFSet.omega.{u} ∈ N := elemSubmodel_omega_mem hθM hθReg hωθ hEl ⟨∅, h0N⟩
  have hfsN : finSeqs ZFSet.omega.{u} ∈ N := by
    have hfsH := finSeqs_mem_heredCardLtIn hθM hθReg hωθ (hEl.1 hωN)
    have hfm : HThetaFormula M θ (fun ρ ↦
        ∀ t ∈ heredCardLtIn M θ, t ∈ ρ 0 ↔
          ∃ k ∈ ρ 1, ZFSet.IsFunc k (ρ 1) t) :=
      HThetaFormula.all ((HThetaFormula.mem (HThetaTerm.var 0) (HThetaTerm.var 1)).iff
        (ht_bex_fc hθM hθReg (HThetaTerm.var 2)
          (ht_isFunc_fc hθM hθReg hωθ (HThetaTerm.var 0) (HThetaTerm.var 3) (HThetaTerm.var 1))))
    obtain ⟨F, hFN, hFR⟩ := elem_witness_of_HTheta hθM hθReg hωθ hEl hfm
      (l := [ZFSet.omega.{u}]) (by
        intro z hz; exact (List.mem_singleton.mp hz) ▸ hωN) ⟨∅, h0N⟩
      ⟨finSeqs ZFSet.omega.{u}, hfsH, fun t _ ↦ mem_finSeqs⟩
    exact (ZFSet.ext fun t ↦ by
      by_cases ht : t ∈ heredCardLtIn M θ
      · exact (hFR t ht).trans mem_finSeqs.symm
      · exact ⟨fun h ↦ (ht (hH _ (hEl.1 hFN) h)).elim,
          fun h ↦ (ht (hH _ hfsH h)).elim⟩) ▸ hFN
  have hωsub := elemSubmodel_omega_subset hθM hθReg hωθ hEl ⟨∅, h0N⟩
  obtain ⟨idx, hidxω, hidx_eq⟩ := L.numbering.onto st hstf
  have hidx_let : idx ∈ letters M true :=
    isOrdinal_aleph1In.isTransitive _ (show ZFSet.omega.{u} ∈ aleph1In M from
      omega_mem_aleph1In) hidxω
  have hidxN : idx ∈ N := hωsub hidxω
  have hκN : aleph1In M ∈ N :=
    elemSubmodel_aleph1In_mem hθM hθReg h1θ hEl ⟨(S.iters 0).poset.P, mp.iterP_mem 0⟩
  have hentN : entries M true ∈ N := entries_mem_elem mp
  -- Build the witness `e₀ = pair idx ξ₀` in `M` via `CaptureIteration.mix` + `L.fan.normalize`.
  obtain ⟨t_cone, ht_c, ht_cg⟩ := L.fan.cone L.top hstf
  have ht_cn := nice_name L.top ht_c
  let τ₁ := apply (X n) e₁
  let τ₂ := apply (X n) e₂
  have hτ₁_sub := ((mem_laverNiceB PN.P_mem).mp (apply_mem_codomain L.indexes.1 he₁)).2.1
  have hτ₂_sub := ((mem_laverNiceB PN.P_mem).mp (apply_mem_codomain L.indexes.1 he₂)).2.1
  let c_cone := ZFSet.sep (fun p ↦ ∃ v ∈ finSeqs ZFSet.omega.{u}, (v ⊆ st ∨ st ⊆ v) ∧
      ∃ w ∈ PN.P, p = ZFSet.pair (check ∅ v) w ∧
        (∃ w₁ ∈ PN.P, PN.Le w w₁ ∧ ZFSet.pair (check ∅ v) w₁ ∈ τ₁) ∧
        (∃ w₂ ∈ PN.P, PN.Le w w₂ ∧ ZFSet.pair (check ∅ v) w₂ ∈ τ₂))
    (ZFSet.prod (finSeqsCkImg M) PN.P)
  have hc_cone_m : c_cone ∈ M := by
    have _ : finSeqs ZFSet.omega.{u} ∈ M := finSeqs_mem_of_mem omega_mem
    have _ : st ∈ M := TransitiveModel.trans (finSeqs_mem_of_mem omega_mem) hstf
    have _ : τ₁ ∈ M := (L.name he₁).mem
    have _ : τ₂ ∈ M := (L.name he₂).mem
    have _ : PN.P ∈ M := PN.P_mem
    have _ : PN.le ∈ M := PN.le_mem
    have hchk : Definable2 M fun c v ↦ c = check ∅ v :=
      (definable2_check (M := M) (empty_mem M)).reindex fun | 0 => 1 | _ => 0
    have hleP := CapturePatterns.le_def PN
    exact sep_mem_of_definable (by
      have hbody : Definable1 M fun p ↦ ∃ v ∈ finSeqs ZFSet.omega.{u}, (v ⊆ st ∨ st ⊆ v) ∧
          ∃ c ∈ M, c = check ∅ v ∧ ∃ w ∈ PN.P, p = ZFSet.pair c w ∧
            (∃ w₁ ∈ PN.P, PN.Le w w₁ ∧ ZFSet.pair c w₁ ∈ τ₁) ∧
            (∃ w₂ ∈ PN.P, PN.Le w w₂ ∧ ZFSet.pair c w₂ ∈ τ₂) := by zfdef [hchk, hleP]
      exact hbody.of_iff fun ρ _ ↦ exists_congr fun v ↦ and_congr_right fun hv ↦
        and_congr_right fun _ ↦
          ⟨fun ⟨_, _, rfl, h'⟩ ↦ h',
           fun h' ↦ ⟨check ∅ v,
             check_mem (empty_mem M) (TransitiveModel.trans (finSeqs_mem_of_mem omega_mem) hv),
             rfl, h'⟩⟩)
      (prod_mem (finSeqsCkImg_mem M) PN.P_mem)
  have hc_cone_n : Name PN c_cone :=
    ⟨hc_cone_m, by
      rw [IsName]
      intro p hp
      obtain ⟨_, v, _, _, w, hw, heq, _, _⟩ := ZFSet.mem_sep.mp hp
      exact ⟨⟨check ∅ v, mem_dom.mpr ⟨w, heq ▸ hp⟩⟩, w, hw, heq,
        isName_check (L.top ▸ PN.one_mem_P) v⟩⟩
  have hc_cone_val : ∀ G, IsGeneric PN G →
      val G c_cone = ZFSet.sep (fun v ↦ v ∈ val G τ₁ ∧ v ∈ val G τ₂ ∧ (v ⊆ st ∨ st ⊆ v))
        (finSeqs ZFSet.omega.{u}) := by
    intro G hG
    have h0G : (∅ : ZFSet.{u}) ∈ G := L.top ▸ hG.one_mem
    ext v; rw [ZFSet.mem_sep]
    constructor
    · intro hv
      obtain ⟨σ, w, hm, hwG, rfl⟩ := mem_val.mp hv
      obtain ⟨_, v', hv'f, hcomp, w', hw', heq, ⟨w₁, hw₁, hw1, hm1⟩, ⟨w₂, hw₂, hw2, hm2⟩⟩ :=
        ZFSet.mem_sep.mp hm
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
      rw [val_check h0G v']
      exact ⟨hv'f,
        mem_val.mpr ⟨check ∅ v', w₁, hm1, hG.upward hwG hw₁ hw1, val_check h0G v'⟩,
        mem_val.mpr ⟨check ∅ v', w₂, hm2, hG.upward hwG hw₂ hw2, val_check h0G v'⟩,
        hcomp⟩
    · rintro ⟨hvf, h1, h2, hcomp⟩
      obtain ⟨σ₁, w₁, hm1, hw₁G, he₁v⟩ := mem_val.mp h1
      obtain ⟨hσ₁c, hw₁P⟩ := ZFSet.pair_mem_prod.mp (hτ₁_sub hm1)
      obtain ⟨v₁, _, rfl⟩ := mem_finSeqsCkImg.mp hσ₁c
      rw [val_check h0G v₁] at he₁v; subst v₁
      obtain ⟨σ₂, w₂, hm2, hw₂G, he₂v⟩ := mem_val.mp h2
      obtain ⟨hσ₂c, hw₂P⟩ := ZFSet.pair_mem_prod.mp (hτ₂_sub hm2)
      obtain ⟨v₂, _, rfl⟩ := mem_finSeqsCkImg.mp hσ₂c
      rw [val_check h0G v₂] at he₂v; subst v₂
      obtain ⟨w, hwG, hw1, hw2⟩ := hG.directed hw₁G hw₂G
      refine mem_val.mpr ⟨check ∅ v, w, ZFSet.mem_sep.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨mem_finSeqsCkImg.mpr ⟨v, hvf, rfl⟩, hG.subset hwG⟩,
         v, hvf, hcomp, w, hG.subset hwG, rfl,
         ⟨w₁, hw₁P, hw1, hm1⟩, ⟨w₂, hw₂P, hw2, hm2⟩⟩, hwG, val_check h0G v⟩
  obtain ⟨b_mix, hb_mix, hb_mix'⟩ := CaptureIteration.mix (P := PN) (R := fun q a ↦
      (PN.Le q r_n ∧ a = c_cone) ∨ (PN.Incompat q r_n ∧ a = t_cone))
    (by
      have hi : Definable2 M PN.Incompat := (PN.delta0_incompat 0 1).toDefinable
      have _ : r_n ∈ M := TransitiveModel.trans PN.P_mem hrnP
      have _ : c_cone ∈ M := hc_cone_n.mem
      have _ : t_cone ∈ M := ht_cn.mem
      zfdef [CapturePatterns.le_def PN, hi])
    fun q hq ↦ by
      by_cases hc : PN.Compat q r_n
      · obtain ⟨u, _, huq, hur⟩ := hc
        exact ⟨u, huq, c_cone, hc_cone_n, .inl ⟨hur, rfl⟩⟩
      · exact ⟨q, PN.le_refl q hq, t_cone, ht_cn, .inr ⟨hc, rfl⟩⟩
  have hb_good : ∀ G, ∀ hG : IsGeneric PN G,
      val G b_mix ∈ (L.fan.system hG).poset.P ∧ (L.fan.system hG).Stem (val G b_mix) st := by
    intro G hG
    obtain ⟨q, hqG, a, _, hr_case, hv_eq⟩ := hb_mix' G hG
    rw [hv_eq]
    rcases hr_case with ⟨hle, rfl⟩ | ⟨_, rfl⟩
    · rw [hc_cone_val G hG]
      have hrG : r_n ∈ G := hG.upward hqG hrnP hle
      have hG₀ := unnormFilter_generic hG
      have hnf := normFilter_unnormFilter hG
      have hr_n' : r_n ∈ normFilter (S.iters n).poset (unnormFilter (S.iters n).poset G) := by
        rw [hnf]; exact hrG
      obtain ⟨u, huG₀, hue⟩ := hr_n'
      have hres := hr_good _ hG₀ ((normElem_inj hue) ▸ huG₀)
      have haux : ∀ {H₁ H₂ : Set ZFSet.{u}} (h₁ : IsGeneric PN H₁) (h₂ : IsGeneric PN H₂),
          H₁ = H₂ →
          (ZFSet.sep (fun v ↦ v ∈ val H₁ τ₁ ∧ v ∈ val H₁ τ₂ ∧ (v ⊆ st ∨ st ⊆ v))
            (finSeqs ZFSet.omega.{u}) ∈ (L.fan.system h₁).poset.P ∧
           (L.fan.system h₁).Stem
            (ZFSet.sep (fun v ↦ v ∈ val H₁ τ₁ ∧ v ∈ val H₁ τ₂ ∧ (v ⊆ st ∨ st ⊆ v))
              (finSeqs ZFSet.omega.{u})) st) →
          (ZFSet.sep (fun v ↦ v ∈ val H₂ τ₁ ∧ v ∈ val H₂ τ₂ ∧ (v ⊆ st ∨ st ⊆ v))
            (finSeqs ZFSet.omega.{u}) ∈ (L.fan.system h₂).poset.P ∧
           (L.fan.system h₂).Stem
            (ZFSet.sep (fun v ↦ v ∈ val H₂ τ₁ ∧ v ∈ val H₂ τ₂ ∧ (v ⊆ st ∨ st ⊆ v))
              (finSeqs ZFSet.omega.{u})) st) := by
        rintro _ _ _ _ rfl; exact id
      exact haux (normFilter_generic hG₀) hG hnf hres
    · exact (good_iff L.top L.fan hstf ht_cn).mp ht_cg G hG
  obtain ⟨τ_star, hτs_b, hτs_g, hτs_v⟩ := L.fan.normalize L.top hstf hb_mix hb_good
  obtain ⟨ξ₀, hξ₀, hξ₀_eq⟩ := L.indexes.2.2 idx hidx_let τ_star hτs_b
    (by rw [hidx_eq]; exact hτs_g)
  have hτs_sub1 : ForcedSub M PN.P PN.le r_n (apply (X n) (ZFSet.pair idx ξ₀)) τ₁ := by
    rw [hξ₀_eq]
    refine (sub_iff (nice_name L.top hτs_b) (L.name he₁) hrnP).mpr fun G hG hrG v hv ↦ ?_
    rw [hτs_v G hG] at hv
    obtain ⟨q, hqG, a, -, hr_case, hv_eq⟩ := hb_mix' G hG
    rw [hv_eq] at hv
    rcases hr_case with ⟨-, rfl⟩ | ⟨hinc, -⟩
    · rw [hc_cone_val G hG] at hv; exact (ZFSet.mem_sep.mp hv).2.1
    · exact (hinc (hG.compat hqG hrG)).elim
  have hτs_sub2 : ForcedSub M PN.P PN.le r_n (apply (X n) (ZFSet.pair idx ξ₀)) τ₂ := by
    rw [hξ₀_eq]
    refine (sub_iff (nice_name L.top hτs_b) (L.name he₂) hrnP).mpr fun G hG hrG v hv ↦ ?_
    rw [hτs_v G hG] at hv
    obtain ⟨q, hqG, a, -, hr_case, hv_eq⟩ := hb_mix' G hG
    rw [hv_eq] at hv
    rcases hr_case with ⟨-, rfl⟩ | ⟨hinc, -⟩
    · rw [hc_cone_val G hG] at hv; exact (ZFSet.mem_sep.mp hv).2.2.1
    · exact (hinc (hG.compat hqG hrG)).elim
  have hτs_cov : ∀ v ∈ finSeqs ZFSet.omega.{u}, (v ⊆ st ∨ st ⊆ v) →
      ∀ w₀ ∈ PN.P, PN.Le w₀ r_n →
        (∃ w₁ ∈ PN.P, PN.Le w₀ w₁ ∧ ZFSet.pair (check ∅ v) w₁ ∈ τ₁) →
        (∃ w₂ ∈ PN.P, PN.Le w₀ w₂ ∧ ZFSet.pair (check ∅ v) w₂ ∈ τ₂) →
        ∀ w' ∈ PN.P, PN.Le w' w₀ →
          ∃ w'' ∈ PN.P, PN.Le w'' w' ∧
            ∃ w₃ ∈ PN.P, PN.Le w'' w₃ ∧
              ZFSet.pair (check ∅ v) w₃ ∈ apply (X n) (ZFSet.pair idx ξ₀) := by
    intro v hvf hcomp w₀ hw₀ hwr ⟨w₁, hw₁, hw01, hm1⟩ ⟨w₂, hw₂, hw02, hm2⟩ w' hw' hww'
    rw [hξ₀_eq]
    by_contra hno; push Not at hno
    obtain ⟨G, hG, hw'G⟩ := exists_generic s.middle PN hw'
    have hw₀G := hG.upward hw'G hw₀ hww'
    have hrG := hG.upward hw₀G hrnP hwr
    have h0G : (∅ : ZFSet.{u}) ∈ G := L.top ▸ hG.one_mem
    have hv1 : v ∈ val G τ₁ :=
      mem_val.mpr ⟨check ∅ v, w₁, hm1, hG.upward hw₀G hw₁ hw01, val_check h0G v⟩
    have hv2 : v ∈ val G τ₂ :=
      mem_val.mpr ⟨check ∅ v, w₂, hm2, hG.upward hw₀G hw₂ hw02, val_check h0G v⟩
    have hvt : v ∈ val G τ_star := by
      rw [hτs_v G hG]
      obtain ⟨q, hqG, a, -, hr_case, hv_eq⟩ := hb_mix' G hG
      rw [hv_eq]
      rcases hr_case with ⟨-, rfl⟩ | ⟨hinc, -⟩
      · rw [hc_cone_val G hG]; exact ZFSet.mem_sep.mpr ⟨hvf, hv1, hv2, hcomp⟩
      · exact (hinc (hG.compat hqG hrG)).elim
    obtain ⟨σ, w₃, hm3, hw₃G, hev⟩ := mem_val.mp hvt
    have htsub := ((mem_laverNiceB PN.P_mem).mp hτs_b).2.1
    obtain ⟨hσc, hw₃P⟩ := ZFSet.pair_mem_prod.mp (htsub hm3)
    obtain ⟨v', _, rfl⟩ := mem_finSeqsCkImg.mp hσc
    rw [val_check h0G v'] at hev; subst hev
    obtain ⟨w'', hw''G, hww'', hw''3⟩ := hG.directed hw'G hw₃G
    exact hno w'' (hG.subset hw''G) hww'' w₃ hw₃P hw''3 hm3
  -- Reflect `ξ₀ ∈ aleph1In M` into `N` via `elem_witness_of_HTheta`.
  -- Inside `HThetaFormula.ex` (binding `τ` at `0`, `ξ` at `1`):
  --   `ρ 2 = aleph1In M`, `ρ 3 = idx`, `ρ 4 = X n`, `ρ 5 = FS`,
  --   `ρ 6 = PN.P`, `ρ 7 = r_n`, `ρ 8 = PN.le`, `ρ 9 = ∅`,
  --   `ρ 10 = τ₁`, `ρ 11 = τ₂`, `ρ 12 = st`.
  have hfm_sub : ∀ {ti : ℕ},
      HThetaFormula M θ fun ρ ↦
        ∀ v ∈ ρ 5, ∀ w₀ ∈ ρ 6, ZFSet.pair w₀ (ρ 7) ∈ ρ 8 →
          (∃ w₁ ∈ ρ 6, ZFSet.pair w₀ w₁ ∈ ρ 8 ∧ ZFSet.pair (check (ρ 9) v) w₁ ∈ ρ 0) →
          ∀ w' ∈ ρ 6, ZFSet.pair w' w₀ ∈ ρ 8 →
            ∃ w'' ∈ ρ 6, ZFSet.pair w'' w' ∈ ρ 8 ∧
              ∃ w₂ ∈ ρ 6, ZFSet.pair w'' w₂ ∈ ρ 8 ∧
                ZFSet.pair (check (ρ 9) v) w₂ ∈ ρ ti := fun {ti} ↦
    ht_ball_fc hθM hθReg (HThetaTerm.var 5) <|
    ht_ball_fc hθM hθReg (HThetaTerm.var 7) <|
    (ht_pm_fc hθM hθReg hωθ (HThetaTerm.var 0) (HThetaTerm.var 9) (HThetaTerm.var 10)).imp <|
    (ht_forcesInNice hθM hθReg hωθ (HThetaTerm.var 8) (HThetaTerm.var 10) (HThetaTerm.var 0)
      (HThetaTerm.var 11) (HThetaTerm.var 1) (HThetaTerm.var 2)).imp <|
    ht_ball_fc hθM hθReg (HThetaTerm.var 8) <|
    (ht_pm_fc hθM hθReg hωθ (HThetaTerm.var 0) (HThetaTerm.var 1) (HThetaTerm.var 11)).imp <|
    ht_bex_fc hθM hθReg (HThetaTerm.var 9) <|
    (ht_pm_fc hθM hθReg hωθ (HThetaTerm.var 0) (HThetaTerm.var 1) (HThetaTerm.var 12)).and <|
    ht_forcesInNice hθM hθReg hωθ (HThetaTerm.var 10) (HThetaTerm.var 12) (HThetaTerm.var 0)
      (HThetaTerm.var 13) (HThetaTerm.var 3) (HThetaTerm.var (ti + 4))
  have hfm_cov : HThetaFormula M θ fun ρ ↦
      ∀ v ∈ ρ 5, (v ⊆ ρ 12 ∨ ρ 12 ⊆ v) →
        ∀ w₀ ∈ ρ 6, ZFSet.pair w₀ (ρ 7) ∈ ρ 8 →
          (∃ w₁ ∈ ρ 6, ZFSet.pair w₀ w₁ ∈ ρ 8 ∧ ZFSet.pair (check (ρ 9) v) w₁ ∈ ρ 10) →
          (∃ w₂ ∈ ρ 6, ZFSet.pair w₀ w₂ ∈ ρ 8 ∧ ZFSet.pair (check (ρ 9) v) w₂ ∈ ρ 11) →
          ∀ w' ∈ ρ 6, ZFSet.pair w' w₀ ∈ ρ 8 →
            ∃ w'' ∈ ρ 6, ZFSet.pair w'' w' ∈ ρ 8 ∧
              ∃ w₃ ∈ ρ 6, ZFSet.pair w'' w₃ ∈ ρ 8 ∧
                ZFSet.pair (check (ρ 9) v) w₃ ∈ ρ 0 :=
    ht_ball_fc hθM hθReg (HThetaTerm.var 5) <|
    ((ht_sub_fc hθM hθReg (HThetaTerm.var 0) (HThetaTerm.var 13)).or
     (ht_sub_fc hθM hθReg (HThetaTerm.var 13) (HThetaTerm.var 0))).imp <|
    ht_ball_fc hθM hθReg (HThetaTerm.var 7) <|
    (ht_pm_fc hθM hθReg hωθ (HThetaTerm.var 0) (HThetaTerm.var 9) (HThetaTerm.var 10)).imp <|
    (ht_forcesInNice hθM hθReg hωθ (HThetaTerm.var 8) (HThetaTerm.var 10) (HThetaTerm.var 0)
      (HThetaTerm.var 11) (HThetaTerm.var 1) (HThetaTerm.var 12)).imp <|
    (ht_forcesInNice hθM hθReg hωθ (HThetaTerm.var 8) (HThetaTerm.var 10) (HThetaTerm.var 0)
      (HThetaTerm.var 11) (HThetaTerm.var 1) (HThetaTerm.var 13)).imp <|
    ht_ball_fc hθM hθReg (HThetaTerm.var 8) <|
    (ht_pm_fc hθM hθReg hωθ (HThetaTerm.var 0) (HThetaTerm.var 1) (HThetaTerm.var 11)).imp <|
    ht_bex_fc hθM hθReg (HThetaTerm.var 9) <|
    (ht_pm_fc hθM hθReg hωθ (HThetaTerm.var 0) (HThetaTerm.var 1) (HThetaTerm.var 12)).and <|
    ht_forcesInNice hθM hθReg hωθ (HThetaTerm.var 10) (HThetaTerm.var 12) (HThetaTerm.var 0)
      (HThetaTerm.var 13) (HThetaTerm.var 3) (HThetaTerm.var 4)
  have hfm_ξ : HThetaFormula M θ fun ρ ↦
      ρ 0 ∈ ρ 1 ∧ ∃ τ ∈ heredCardLtIn M θ,
        ZFSet.pair (ZFSet.pair (ρ 2) (ρ 0)) τ ∈ ρ 3 ∧
        (∀ v ∈ ρ 4, ∀ w₀ ∈ ρ 5, ZFSet.pair w₀ (ρ 6) ∈ ρ 7 →
          (∃ w₁ ∈ ρ 5, ZFSet.pair w₀ w₁ ∈ ρ 7 ∧ ZFSet.pair (check (ρ 8) v) w₁ ∈ τ) →
          ∀ w' ∈ ρ 5, ZFSet.pair w' w₀ ∈ ρ 7 →
            ∃ w'' ∈ ρ 5, ZFSet.pair w'' w' ∈ ρ 7 ∧
              ∃ w₂ ∈ ρ 5, ZFSet.pair w'' w₂ ∈ ρ 7 ∧
                ZFSet.pair (check (ρ 8) v) w₂ ∈ ρ 9) ∧
        (∀ v ∈ ρ 4, ∀ w₀ ∈ ρ 5, ZFSet.pair w₀ (ρ 6) ∈ ρ 7 →
          (∃ w₁ ∈ ρ 5, ZFSet.pair w₀ w₁ ∈ ρ 7 ∧ ZFSet.pair (check (ρ 8) v) w₁ ∈ τ) →
          ∀ w' ∈ ρ 5, ZFSet.pair w' w₀ ∈ ρ 7 →
            ∃ w'' ∈ ρ 5, ZFSet.pair w'' w' ∈ ρ 7 ∧
              ∃ w₂ ∈ ρ 5, ZFSet.pair w'' w₂ ∈ ρ 7 ∧
                ZFSet.pair (check (ρ 8) v) w₂ ∈ ρ 10) ∧
        (∀ v ∈ ρ 4, (v ⊆ ρ 11 ∨ ρ 11 ⊆ v) →
          ∀ w₀ ∈ ρ 5, ZFSet.pair w₀ (ρ 6) ∈ ρ 7 →
            (∃ w₁ ∈ ρ 5, ZFSet.pair w₀ w₁ ∈ ρ 7 ∧ ZFSet.pair (check (ρ 8) v) w₁ ∈ ρ 9) →
            (∃ w₂ ∈ ρ 5, ZFSet.pair w₀ w₂ ∈ ρ 7 ∧ ZFSet.pair (check (ρ 8) v) w₂ ∈ ρ 10) →
            ∀ w' ∈ ρ 5, ZFSet.pair w' w₀ ∈ ρ 7 →
              ∃ w'' ∈ ρ 5, ZFSet.pair w'' w' ∈ ρ 7 ∧
                ∃ w₃ ∈ ρ 5, ZFSet.pair w'' w₃ ∈ ρ 7 ∧
                  ZFSet.pair (check (ρ 8) v) w₃ ∈ τ) :=
    (HThetaFormula.mem (HThetaTerm.var 0) (HThetaTerm.var 1)).and <|
    HThetaFormula.ex <|
    (ht_pm_fc hθM hθReg hωθ
      (HThetaTerm.pair hθM hθReg hωθ (HThetaTerm.var 3) (HThetaTerm.var 1))
      (HThetaTerm.var 0) (HThetaTerm.var 4)).and <|
    (hfm_sub (ti := 10)).and <|
    (hfm_sub (ti := 11)).and <|
    hfm_cov
  have hξ₀H : ξ₀ ∈ heredCardLtIn M θ := hH _ (hEl.1 hκN) hξ₀
  have he₀_m : ZFSet.pair idx ξ₀ ∈ entries M true := mem_entries.mpr ⟨hidx_let, hξ₀⟩
  have hτs_H : apply (X n) (ZFSet.pair idx ξ₀) ∈ heredCardLtIn M θ :=
    Tools.apply_mem_heredCardLtIn_h hθM hθReg.1 (hEl.1 hXN)
      (hH _ (hEl.1 hentN) he₀_m)
  obtain ⟨ξ', hξ'N, hξ', τ', _, hτ'p, hsub1', hsub2', hcov'⟩ :=
    elem_witness_of_HTheta hθM hθReg hωθ hEl hfm_ξ
      (l := [aleph1In M, idx, X n, finSeqs ZFSet.omega.{u}, PN.P, r_n, PN.le, ∅, τ₁, τ₂, st])
      (by intro z hz
          rcases List.mem_cons.mp hz with rfl | hz; · exact hκN
          rcases List.mem_cons.mp hz with rfl | hz; · exact hidxN
          rcases List.mem_cons.mp hz with rfl | hz; · exact hXN
          rcases List.mem_cons.mp hz with rfl | hz; · exact hfsN
          rcases List.mem_cons.mp hz with rfl | hz; · exact hPN_N
          rcases List.mem_cons.mp hz with rfl | hz; · exact hrnN
          rcases List.mem_cons.mp hz with rfl | hz; · exact hLN_N
          rcases List.mem_cons.mp hz with rfl | hz; · exact h0N
          rcases List.mem_cons.mp hz with rfl | hz; · exact hτ₁N
          rcases List.mem_cons.mp hz with rfl | hz; · exact hτ₂N
          exact (List.mem_singleton.mp hz) ▸ hstN)
      ⟨∅, h0N⟩
      ⟨ξ₀, hξ₀H, hξ₀, apply (X n) (ZFSet.pair idx ξ₀), hτs_H,
        pair_apply_mem (isFunction_of_isFunc L.indexes.1)
          (let ⟨y, hy, _⟩ := L.indexes.1.2 _ he₀_m; mem_dom.mpr ⟨y, hy⟩),
        (forcedSub_iff_nice L.top hrnP (apply_mem_codomain L.indexes.1 he₀_m)
          (apply_mem_codomain L.indexes.1 he₁)).mp hτs_sub1,
        (forcedSub_iff_nice L.top hrnP (apply_mem_codomain L.indexes.1 he₀_m)
          (apply_mem_codomain L.indexes.1 he₂)).mp hτs_sub2,
        hτs_cov⟩
  have he'_m : ZFSet.pair idx ξ' ∈ entries M true := mem_entries.mpr ⟨hidx_let, hξ'⟩
  have he'_N : ZFSet.pair idx ξ' ∈ N := elemSubmodel_pair_mem hθM hθReg hωθ hEl hidxN hξ'N
  have hτ'_eq : τ' = apply (X n) (ZFSet.pair idx ξ') :=
    (apply_eq_of_mem (isFunction_of_isFunc L.indexes.1) hτ'p).symm
  subst hτ'_eq
  refine ⟨ZFSet.pair idx ξ', he'_m, he'_N, by rw [Capture.Trace.unpack_pair, hidx_eq],
    (forcedSub_iff_nice L.top hrnP (apply_mem_codomain L.indexes.1 he'_m)
      (apply_mem_codomain L.indexes.1 he₁)).mpr (by
        change ∀ v ∈ finSeqs ZFSet.omega.{u}, ∀ w₀ ∈ PN.P, ZFSet.pair w₀ r_n ∈ PN.le →
          (∃ w₁ ∈ PN.P, ZFSet.pair w₀ w₁ ∈ PN.le ∧ ZFSet.pair (check ∅ v) w₁ ∈ _) →
          ∀ w' ∈ PN.P, ZFSet.pair w' w₀ ∈ PN.le →
            ∃ w'' ∈ PN.P, ZFSet.pair w'' w' ∈ PN.le ∧
              ∃ w₂ ∈ PN.P, ZFSet.pair w'' w₂ ∈ PN.le ∧ ZFSet.pair (check ∅ v) w₂ ∈ τ₁
        simpa only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
          List.getD_cons_succ] using hsub1'),
    (forcedSub_iff_nice L.top hrnP (apply_mem_codomain L.indexes.1 he'_m)
      (apply_mem_codomain L.indexes.1 he₂)).mpr (by
        change ∀ v ∈ finSeqs ZFSet.omega.{u}, ∀ w₀ ∈ PN.P, ZFSet.pair w₀ r_n ∈ PN.le →
          (∃ w₁ ∈ PN.P, ZFSet.pair w₀ w₁ ∈ PN.le ∧ ZFSet.pair (check ∅ v) w₁ ∈ _) →
          ∀ w' ∈ PN.P, ZFSet.pair w' w₀ ∈ PN.le →
            ∃ w'' ∈ PN.P, ZFSet.pair w'' w' ∈ PN.le ∧
              ∃ w₂ ∈ PN.P, ZFSet.pair w'' w₂ ∈ PN.le ∧ ZFSet.pair (check ∅ v) w₂ ∈ τ₂
        simpa only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
          List.getD_cons_succ] using hsub2'),
    by
      change ∀ v ∈ finSeqs ZFSet.omega.{u}, (v ⊆ st ∨ st ⊆ v) →
        ∀ w₀ ∈ PN.P, ZFSet.pair w₀ r_n ∈ PN.le →
          (∃ w₁ ∈ PN.P, ZFSet.pair w₀ w₁ ∈ PN.le ∧ ZFSet.pair (check ∅ v) w₁ ∈ τ₁) →
          (∃ w₂ ∈ PN.P, ZFSet.pair w₀ w₂ ∈ PN.le ∧ ZFSet.pair (check ∅ v) w₂ ∈ τ₂) →
          ∀ w' ∈ PN.P, ZFSet.pair w' w₀ ∈ PN.le →
            ∃ w'' ∈ PN.P, ZFSet.pair w'' w' ∈ PN.le ∧
              ∃ w₃ ∈ PN.P, ZFSet.pair w'' w₃ ∈ PN.le ∧ ZFSet.pair (check ∅ v) w₃ ∈ _
      simpa only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
        List.getD_cons_succ] using hcov'⟩

set_option linter.longDeclaration false in
/-- Directedness of `coupleFanFilter` over `N`. -/
theorem coupleFanFilter_directed {S : RemapStageData s c P_tag δ}
    {S' : RemapStageData s c P_tag (insert δ δ)}
    {params : ZFSet.{u}} {gm : GoodCutModel s θ} (mp : ModelParams S params gm)
    (R : TowerRO S)
    (hpow_P0 : TransitiveModel.powersetIn s.middle.carrier (S.iters 0).poset.P ∈
      heredCardLtIn s.middle.carrier θ)
    (hres : ∀ m, restrict (S'.books m) δ = restrict (S.books m) δ)
    {m : ZFSet.{u}} {U U_ro X : ℕ → ZFSet.{u}}
    (L : ∀ k, CaptureIteration.Table (normPoset (S.iters k).poset) m (U k) (X k) true)
    (hUn : ∀ k, Name (roPoset (S.iters k).poset) (U_ro k))
    (hfam : ∀ k, ∀ G, ∀ hG : IsGeneric (roPoset (S.iters k).poset) G,
      IsFamily (s.middle.extend (roPoset (S.iters k).poset) hG).carrier (val G (U_ro k)))
    (hU_eq : ∀ k, ∀ G, ∀ _hG : IsGeneric (S.iters k).poset G,
      val (normFilter (S.iters k).poset G) (U k) =
        val (roFilter (S.iters k).poset G) (U_ro k))
    (hLim : ∀ k, ∀ G, ∀ hG : IsGeneric (roPoset (S.iters k).poset) G, ∀ j : ℕ,
      CaptureRank.Limits (familySystem ((hUn k).value hG) (hfam k G hG)) c.X (zfNat j))
    (hLift : ∀ k, 0 < k → ∀ G₁, ∀ hG₁ : IsGeneric (S.iters k).poset G₁,
      let G₀ := (S.emb 0 k).preimage G₁
      let hG₀ : IsGeneric (S.iters 0).poset G₀ := (S.emb 0 k).preimage_isGeneric
        (by simpa [Nat.zero_add] using hG₁)
      val (roFilter (S.iters k).poset G₁) (U_ro k) =
        familyLift (s.middle.extend (S.iters k).poset hG₁).carrier
          (val (roFilter (S.iters k).poset G₁) (iterZName S k))
          (pairOfUltraFam (s.middle.extend (S.iters 0).poset hG₀).carrier
            c.X (val (roFilter (S.iters 0).poset G₀) (U_ro 0)) k) k)
    (htest_iff : ∀ k, ∀ a ∈ (extraZeroLift s c k).P, ∀ u ∈ s.base.pool δ,
      ∀ e ∈ entries s.middle.carrier true, ∀ e' ∈ entries s.middle.carrier true,
      PairTest (S'.books k) δ a u e e' ↔
        ZFSet.pair (normElem (S.iters k).poset.one (ZFSet.pair a u)) (ZFSet.pair e e') ∈
          row s.middle.carrier (normPoset (S.iters k).poset).P
            (normPoset (S.iters k).poset).le (X k) true)
    (hδ : δ ∈ s.base.κ)
    (hU0N : U_ro 0 ∈ gm.middleSubmodel)
    (hXN : ∀ k, X k ∈ gm.middleSubmodel)
    (hEmb0N : ∀ k, (S.emb 0 k).fn ∈ gm.middleSubmodel)
    (hemb_appN : ∀ k, ∀ p ∈ (S.iters 0).poset.P, p ∈ gm.middleSubmodel →
      apply (S.emb 0 k).fn p ∈ gm.middleSubmodel)
    {G₀ : Set ZFSet.{u}} (hG₀ : IsGeneric (S.iters 0).poset G₀)
    {K : Set ZFSet.{u}} (hK : IsGeneric ((L 0).fan.system (normFilter_generic hG₀)).poset K)
    {n : ℕ} {x : ZFSet.{u}} (hx : x ∈ tuples s.middle.carrier c.X (zfNat n))
    (hxd : Distinct (zfNat n) x) (hxN : CaptureVertices.Avoids (zfNat n) x gm.middleSubmodel)
    {G_x : Set ZFSet.{u}} (hGx : IsElemGeneric (S.iters n).poset gm.middleSubmodel G_x)
    (hbase : MatchesBase S n gm.middleSubmodel x G_x)
    (hext : ExtendsElem S 0 n gm.middleSubmodel G₀ G_x)
    (hGx_m : ∃ g ∈ (s.middle.extend (S.iters 0).poset hG₀).carrier, ∀ p, p ∈ G_x ↔ p ∈ g)
    {p₁ p₂ : ZFSet.{u}}
    (hp₁ : p₁ ∈ coupleFanFilter S S' X n gm.middleSubmodel G_x K)
    (hp₂ : p₂ ∈ coupleFanFilter S S' X n gm.middleSubmodel G_x K) :
    ∃ q ∈ coupleFanFilter S S' X n gm.middleSubmodel G_x K,
      (S'.iters n).poset.Le q p₁ ∧ (S'.iters n).poset.Le q p₂ := by
  let N := gm.middleSubmodel
  let P := (S.iters n).poset
  let P' := (S'.iters n).poset
  let PN := normPoset P
  let F₀ := (L 0).fan.system (normFilter_generic hG₀)
  have hθM := s.ground_sub gm.theta_mem
  have hθReg := mp.theta_reg_M
  have h1θ := mp.aleph1_lt_theta
  have hωθ := omega_mem_of_aleph1_mem hθReg h1θ
  have hEl := mp.elem.2.2
  have h0N := empty_mem_elem mp
  have h1θ_g : aleph1In s.ground.carrier ∈ θ := by
    have hfix := fixed_closed (chain_prep aleph2In_mem) s.generic
    rw [← hfix.aleph1]; exact h1θ
  have hδN : δ ∈ N := gm.M₀_subset_middleSubmodel h1θ_g mp.delta_mem
  have hωN := elemSubmodel_omega_mem hθM hθReg hωθ hEl ⟨∅, h0N⟩
  have hfs_sub : finSeqs ZFSet.omega.{u} ⊆ N := finSeqs_sub_N_fc hθM hθReg hωθ hEl h0N hωN
  have hlt_eq : ∀ l ∈ δ, apply (S'.books n) l = apply (S.books n) l := fun l hl ↦ by
    have hm := pair_apply_mem (S.iters n).fn ((S.iters n).domain hl)
    have h2 : ZFSet.pair l (apply (S.books n) l) ∈ restrict (S'.books n) δ := by
      rw [hres n]; exact pair_mem_restrict.mpr ⟨hm, hl⟩
    exact apply_eq_of_mem (S'.iters n).fn (mem_restrict.mp h2).1
  obtain ⟨hp₁P, hp₁N, a₁, u₁, rfl, hgx₁, hhit₁⟩ := hp₁
  obtain ⟨hp₂P, hp₂N, a₂, u₂, rfl, hgx₂, hhit₂⟩ := hp₂
  obtain ⟨ha₁, hu₁⟩ := ZFSet.pair_mem_prod.mp hp₁P
  obtain ⟨ha₂, hu₂⟩ := ZFSet.pair_mem_prod.mp hp₂P
  have ⟨_, hu₁N⟩ := elemSubmodel_pair_proj_mem hθM hθReg hEl hp₁N
  have ⟨_, hu₂N⟩ := elemSubmodel_pair_proj_mem hθM hθReg hEl hp₂N
  by_cases h₁ : δ ∈ dom u₁ <;> by_cases h₂ : δ ∈ dom u₂
  · -- Both `u₁` and `u₂` mention `δ`.
    have he₁ := (ZFSet.pair_mem_prod.mp ((mem_pool.mp hu₁).sub
      (pair_apply_mem (mem_pool.mp hu₁).fn h₁))).2
    have he₂ := (ZFSet.pair_mem_prod.mp ((mem_pool.mp hu₂).sub
      (pair_apply_mem (mem_pool.mp hu₂).fn h₂))).2
    have he₁N := elemSubmodel_apply_mem_h hθM hθReg hEl hu₁N hδN
    have he₂N := elemSubmodel_apply_mem_h hθM hθReg hEl hu₂N hδN
    have hT₁K := hhit₁ h₁
    have hT₂K := hhit₂ h₂
    obtain ⟨T, hTK, hTT₁, hTT₂⟩ := hK.directed hT₁K hT₂K
    have hTsub₁ := (F₀.le_iff.mp hTT₁).2.2
    have hTsub₂ := (F₀.le_iff.mp hTT₂).2.2
    obtain ⟨st, hst⟩ := (F₀.mem_poset.mp (hK.subset hTK)).2
    have hstf : st ∈ finSeqs ZFSet.omega.{u} := (F₀.mem_poset.mp (hK.subset hTK)).1.2.1 hst.1
    have hstN : st ∈ N := hfs_sub hstf
    obtain ⟨_, r₁, hr₁G, hpr₁⟩ := mem_evalLaverNice.mp (hTsub₁ hst.1)
    obtain ⟨_, r₂, hr₂G, hpr₂⟩ := mem_evalLaverNice.mp (hTsub₂ hst.1)
    obtain ⟨q₀, hq₀G, hq₀1, hq₀2⟩ := hGx.directed hgx₁ hgx₂
    obtain ⟨q₁, hq₁G, hq₁0, hq₁r₁⟩ := hGx.directed hq₀G hr₁G
    obtain ⟨r_fin, hrfG, hrfq₁, hrfr₂⟩ := hGx.directed hq₁G hr₂G
    have hrfP := (hGx.subset _ hrfG).1
    have hrfN := (hGx.subset _ hrfG).2
    obtain ⟨b, hb, w, hw, rfl⟩ := ZFSet.mem_prod.mp hrfP
    have ⟨hbN, hwN⟩ := elemSubmodel_pair_proj_mem hθM hθReg hEl hrfN
    have hr_good : ∀ G, ∀ hG : IsGeneric P G, ZFSet.pair b w ∈ G →
        let F := (L n).fan.system (normFilter_generic hG)
        let T₁' := val (normFilter P G) (apply (X n) (apply u₁ δ))
        let T₂' := val (normFilter P G) (apply (X n) (apply u₂ δ))
        let T' := ZFSet.sep (fun v ↦ v ∈ T₁' ∧ v ∈ T₂' ∧ (v ⊆ st ∨ st ⊆ v))
          (finSeqs ZFSet.omega.{u})
        T' ∈ F.poset.P ∧ F.Stem T' st := by
      intro G hG hrG
      have h0G : (∅ : ZFSet.{u}) ∈ normFilter P G := (L n).top ▸ (normFilter_generic hG).one_mem
      have hst₁' : st ∈ val (normFilter P G) (apply (X n) (apply u₁ δ)) :=
        mem_val.mpr ⟨check ∅ st, normElem P.one r₁, hpr₁,
          ⟨r₁, hG.upward hrG (hGx.subset _ hr₁G).1 (hrfq₁.trans hq₁r₁), rfl⟩, val_check h0G st⟩
      have hst₂' : st ∈ val (normFilter P G) (apply (X n) (apply u₂ δ)) :=
        mem_val.mpr ⟨check ∅ st, normElem P.one r₂, hpr₂,
          ⟨r₂, hG.upward hrG (hGx.subset _ hr₂G).1 hrfr₂, rfl⟩, val_check h0G st⟩
      obtain ⟨hT₁P, hT₁s⟩ := evalLaverNice_mem_fanPoset mp R hpow_P0 L hUn hfam hU_eq hLim hLift
        hU0N hXN hEmb0N hemb_appN h0N hG₀ he₁ he₁N hx hxd hxN hGx hbase hext hGx_m
      obtain ⟨hT₂P, hT₂s⟩ := evalLaverNice_mem_fanPoset mp R hpow_P0 L hUn hfam hU_eq hLim hLift
        hU0N hXN hEmb0N hemb_appN h0N hG₀ he₂ he₂N hx hxd hxN hGx hbase hext hGx_m
      have h1st := stem_le_of_subset (hK.subset hTK) hT₁P hst hT₁s hTsub₁
      have h2st := stem_le_of_subset (hK.subset hTK) hT₂P hst hT₂s hTsub₂
      obtain ⟨idx₁, hi₁, ξ₁, hξ₁, heq₁⟩ := ZFSet.mem_prod.mp he₁
      obtain ⟨idx₂, hi₂, ξ₂, hξ₂, heq₂⟩ := ZFSet.mem_prod.mp he₂
      have hu1 : (Capture.Trace.unpack (apply u₁ δ)).1 = idx₁ := by
        rw [heq₁, Capture.Trace.unpack_pair]
      have hu2 : (Capture.Trace.unpack (apply u₂ δ)).1 = idx₂ := by
        rw [heq₂, Capture.Trace.unpack_pair]
      rw [hu1] at h1st; rw [hu2] at h2st
      obtain ⟨hT₁'P, hT₁'s⟩ := (L n).tree (normFilter_generic hG) hi₁ hξ₁
      obtain ⟨hT₂'P, hT₂'s⟩ := (L n).tree (normFilter_generic hG) hi₂ hξ₂
      rw [← heq₁] at hT₁'P hT₁'s; rw [← heq₂] at hT₂'P hT₂'s
      exact cone_inter_mem_fanPoset hT₁'P hT₂'P hT₁'s hT₂'s hst₁' hst₂' h1st h2st
    obtain ⟨e₃, he₃, he₃N, -, hsub₁, hsub₂, hcov⟩ :=
      elem_entry_cone_inter_fan mp (L n) (hXN n) h0N hrfP hrfN he₁ he₁N he₂ he₂N hstf hstN
        hr_good
    have hrow₁ : PairTest (S'.books n) δ b w e₃ (apply u₁ δ) :=
      (htest_iff n b hb w hw e₃ he₃ _ he₁).mpr
        ((L n).row_iff (mem_normDom.mpr ⟨ZFSet.pair b w, hrfP, rfl⟩) he₃ he₁ |>.mpr
          ((sub_iff (L n |>.name he₃) (L n |>.name he₁)
            (mem_normDom.mpr ⟨ZFSet.pair b w, hrfP, rfl⟩)).mp hsub₁))
    have hrow₂ : PairTest (S'.books n) δ b w e₃ (apply u₂ δ) :=
      (htest_iff n b hb w hw e₃ he₃ _ he₂).mpr
        ((L n).row_iff (mem_normDom.mpr ⟨ZFSet.pair b w, hrfP, rfl⟩) he₃ he₂ |>.mpr
          ((sub_iff (L n |>.name he₃) (L n |>.name he₂)
            (mem_normDom.mpr ⟨ZFSet.pair b w, hrfP, rfl⟩)).mp hsub₂))
    have hle₁ := le_insert_of_pairTest_iet (S.iters n) (S'.iters n) hδ hlt_eq hb hw ha₁ hu₁
      he₃ ((hrfq₁.trans hq₁0).trans hq₀1) (fun _ ↦ hrow₁)
    have hle₂ := le_insert_of_pairTest_iet (S.iters n) (S'.iters n) hδ hlt_eq hb hw ha₂ hu₂
      he₃ ((hrfq₁.trans hq₁0).trans hq₀2) (fun _ ↦ hrow₂)
    have hinsN := elemSubmodel_insert_mem_h hθM hθReg hωθ hEl
      (elemSubmodel_pair_mem hθM hθReg hωθ hEl hδN he₃N) hwN
    have hqN := elemSubmodel_pair_mem hθM hθReg hωθ hEl hbN hinsN
    have hTsub_e : T ⊆ evalLaverNice P G_x (apply (X n) e₃) := fun v hv ↦ by
      have hvf := (F₀.mem_poset.mp (hK.subset hTK)).1.2.1 hv
      have hcomp := hst.2.1 v hv
      obtain ⟨_, w₁, hw₁G, hm₁⟩ := mem_evalLaverNice.mp (hTsub₁ hv)
      obtain ⟨_, w₂, hw₂G, hm₂⟩ := mem_evalLaverNice.mp (hTsub₂ hv)
      obtain ⟨z0, hz0G, hz0r, hz01⟩ := hGx.directed hrfG hw₁G
      obtain ⟨z1, hz1G, hz10, hz12⟩ := hGx.directed hz0G hw₂G
      have h1_0N := iter_one_mem_elem mp n
      have hPN_N := normPoset_P_mem_N hθM hθReg hωθ hEl P (mp.iterP_mem n) h1_0N
      have hLN_N :=
        normPoset_le_mem_N hθM hθReg hωθ hEl P (mp.iterP_mem n) (mp.iterLe_mem n) h1_0N
      have hcktN := check_mem_N hθM hθReg hωθ hEl h0N (hfs_sub hvf)
      have hτ₃N := elemSubmodel_apply_mem_h hθM hθReg hEl (hXN n) he₃N
      have hD_den : PN.IsDense (ZFSet.sep (fun w' ↦
          ¬ PN.Compat w' (normElem P.one z1) ∨
            ∃ w₃ ∈ PN.P, PN.Le w' w₃ ∧ ZFSet.pair (check ∅ v) w₃ ∈ apply (X n) e₃) PN.P) :=
        fun w' hw' ↦ by
          by_cases hc : PN.Compat w' (normElem P.one z1)
          · obtain ⟨u, hu, huw', huz⟩ := hc
            have hz1_le_r : PN.Le (normElem P.one z1) (normElem P.one (ZFSet.pair b w)) :=
              (normPoset_le (hGx.subset _ hz1G).1 hrfP).mpr (hz10.trans hz0r)
            have hw₁_n := (normPoset_le (hGx.subset _ hz1G).1 (hGx.subset _ hw₁G).1).mpr
              (hz10.trans hz01)
            have hw₂_n := (normPoset_le (hGx.subset _ hz1G).1 (hGx.subset _ hw₂G).1).mpr hz12
            obtain ⟨w'', hw'', hwu, w₃, hw₃, hw3, hm₃⟩ := hcov v hvf hcomp
              (normElem P.one z1) (mem_normDom.mpr ⟨z1, (hGx.subset _ hz1G).1, rfl⟩) hz1_le_r
              ⟨normElem P.one w₁, mem_normDom.mpr ⟨w₁, (hGx.subset _ hw₁G).1, rfl⟩, hw₁_n, hm₁⟩
              ⟨normElem P.one w₂, mem_normDom.mpr ⟨w₂, (hGx.subset _ hw₂G).1, rfl⟩, hw₂_n, hm₂⟩
              u hu huz
            exact ⟨w'', ZFSet.mem_sep.mpr ⟨hw'', .inr ⟨w₃, hw₃, hw3, hm₃⟩⟩, hwu.trans huw'⟩
          · exact ⟨w', ZFSet.mem_sep.mpr ⟨hw', .inl hc⟩, PN.le_refl w' hw'⟩
      have hD_N : ZFSet.sep (fun w' ↦
          ¬ PN.Compat w' (normElem P.one z1) ∨
            ∃ w₃ ∈ PN.P, PN.Le w' w₃ ∧ ZFSet.pair (check ∅ v) w₃ ∈ apply (X n) e₃) PN.P ∈ N := by
        have hz1nN := normElem_mem_N hθM hθReg hωθ hEl h1_0N (hGx.subset _ hz1G).2
        have hH := heredCardLtIn_isTransitive hθM hθReg.1
        have hfm : HThetaFormula s.middle.carrier θ fun ρ ↦
            (¬ ∃ z ∈ ρ 1, ZFSet.pair z (ρ 0) ∈ ρ 2 ∧ ZFSet.pair z (ρ 3) ∈ ρ 2) ∨
            (∃ w₃ ∈ ρ 1, ZFSet.pair (ρ 0) w₃ ∈ ρ 2 ∧ ZFSet.pair (ρ 4) w₃ ∈ ρ 5) := by
          htheta_auto
        have hdef : Definable1 s.middle.carrier fun w' ↦
            ¬ PN.Compat w' (normElem P.one z1) ∨
              ∃ w₃ ∈ PN.P, PN.Le w' w₃ ∧ ZFSet.pair (check ∅ v) w₃ ∈ apply (X n) e₃ := by
          have _ := PN.P_mem; have _ := PN.le_mem
          have _ := TransitiveModel.trans PN.P_mem
            (mem_normDom.mpr ⟨z1, (hGx.subset _ hz1G).1, rfl⟩)
          have _ := check_mem (empty_mem s.middle.carrier)
            (TransitiveModel.trans (finSeqs_mem_of_mem omega_mem) hvf)
          have _ := ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hτ₃N)).1
          have hcp := compat_def PN; have hleP := CapturePatterns.le_def PN
          zfdef [hcp, hleP]
        exact elem_sep_mem_of_HTheta_def hθM hθReg hωθ hEl hPN_N hfm hdef
          [PN.P, PN.le, normElem P.one z1, check ∅ v, apply (X n) e₃]
          (by intro z hz; rcases List.mem_cons.mp hz with rfl | hz
              · exact hPN_N
              rcases List.mem_cons.mp hz with rfl | hz
              · exact hLN_N
              rcases List.mem_cons.mp hz with rfl | hz
              · exact hz1nN
              rcases List.mem_cons.mp hz with rfl | hz
              · exact hcktN
              · exact (List.mem_singleton.mp hz) ▸ hτ₃N) fun _ _ ↦ by
            dsimp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
              List.getD_cons_succ, ForcingPoset.Compat, ForcingPoset.Le]
            rfl
      -- Pull `D` back to `P` and meet it in `G_x`.
      have hP_den : P.IsDense (ZFSet.sep (fun p ↦
          normElem P.one p ∈ ZFSet.sep (fun w' ↦
            ¬ PN.Compat w' (normElem P.one z1) ∨
              ∃ w₃ ∈ PN.P, PN.Le w' w₃ ∧ ZFSet.pair (check ∅ v) w₃ ∈ apply (X n) e₃) PN.P)
          P.P) := fun p hp ↦ by
        obtain ⟨w', hw'D, hw'p⟩ := hD_den (normElem P.one p) (mem_normDom.mpr ⟨p, hp, rfl⟩)
        obtain ⟨p', hp', rfl⟩ := mem_normDom.mp (ZFSet.mem_sep.mp hw'D).1
        exact ⟨p', ZFSet.mem_sep.mpr ⟨hp', hw'D⟩, (normPoset_le hp' hp).mp hw'p⟩
      let D_set := ZFSet.sep (fun w' ↦
          ¬ PN.Compat w' (normElem P.one z1) ∨
            ∃ w₃ ∈ PN.P, PN.Le w' w₃ ∧ ZFSet.pair (check ∅ v) w₃ ∈ apply (X n) e₃) PN.P
      have hP_DN : ZFSet.sep (fun p ↦ normElem P.one p ∈ D_set) P.P ∈ N := by
        have hfm : HThetaFormula s.middle.carrier θ fun ρ ↦
            normElemFn (ρ 1) (ρ 0) ∈ ρ 2 := by htheta_auto
        have hdef : Definable1 s.middle.carrier fun p ↦ normElem P.one p ∈ D_set := by
          have _ : P.one ∈ s.middle.carrier := TransitiveModel.trans P.P_mem P.one_mem_P
          have _ : D_set ∈ s.middle.carrier :=
            ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hD_N)).1
          have hne_d : Definable2 s.middle.carrier fun x p ↦ x = normElem P.one p :=
            definable2_normElem_tg P.one (TransitiveModel.trans P.P_mem P.one_mem_P)
          have h1 : Definable1 s.middle.carrier fun p ↦
              ∃ x ∈ s.middle.carrier, x = normElem P.one p ∧ x ∈ D_set := by zfdef [hne_d]
          refine h1.of_iff fun ρ hρ ↦
            ⟨fun ⟨_, _, he, hm⟩ ↦ by change normElem P.one (ρ 0) ∈ D_set; rw [← he]; exact hm,
             fun hm ↦ ⟨normElem P.one (ρ 0), ?_, rfl, hm⟩⟩
          unfold normElem; split_ifs
          · exact empty_mem _
          · exact singleton_mem (hρ 0)
        exact elem_sep_mem_of_HTheta_def hθM hθReg hωθ hEl (mp.iterP_mem n) hfm hdef
          [P.one, D_set] (by
            intro z hz
            rcases List.mem_cons.mp hz with rfl | hz
            · exact h1_0N
            · exact (List.mem_singleton.mp hz) ▸ hD_N) fun _ _ ↦ by
              dsimp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
                List.getD_cons_succ, normElemFn, normElem]
              rfl
      obtain ⟨p', hp'G, hp'D⟩ := hGx.meets_dense _ hP_DN hP_den
      have hp'n := (ZFSet.mem_sep.mp hp'D).2
      rcases (ZFSet.mem_sep.mp hp'n).2 with hnc | ⟨w₃, hw₃P, hw3, hm₃⟩
      · obtain ⟨u, huG, hup', huz⟩ := hGx.directed hp'G hz1G
        exact (hnc ⟨normElem P.one u, mem_normDom.mpr ⟨u, (hGx.subset _ huG).1, rfl⟩,
          (normPoset_le (hGx.subset _ huG).1 (hGx.subset _ hp'G).1).mpr hup',
          (normPoset_le (hGx.subset _ huG).1 (hGx.subset _ hz1G).1).mpr huz⟩).elim
      · obtain ⟨p₃, hp₃P, rfl⟩ := mem_normDom.mp hw₃P
        have hp₃N : ∃ p₃' ∈ N, p₃' ∈ P.P ∧ P.Le p' p₃' ∧
            ZFSet.pair (check ∅ v) (normElem P.one p₃') ∈ apply (X n) e₃ := by
          have hH := heredCardLtIn_isTransitive hθM hθReg.1
          have hfm : HThetaFormula s.middle.carrier θ fun ρ ↦
              ρ 0 ∈ ρ 1 ∧ ZFSet.pair (ρ 2) (ρ 0) ∈ ρ 3 ∧
                ZFSet.pair (ρ 4) (normElemFn (ρ 5) (ρ 0)) ∈ ρ 6 := by htheta_auto
          obtain ⟨q, hqN, hqP, hqp', hqm⟩ := elem_witness_of_HTheta hθM hθReg hωθ hEl hfm
            (l := [P.P, p', P.le, check ∅ v, P.one, apply (X n) e₃])
            (by intro z hz; rcases List.mem_cons.mp hz with rfl | hz
                · exact mp.iterP_mem n
                rcases List.mem_cons.mp hz with rfl | hz
                · exact (hGx.subset _ hp'G).2
                rcases List.mem_cons.mp hz with rfl | hz
                · exact mp.iterLe_mem n
                rcases List.mem_cons.mp hz with rfl | hz
                · exact hcktN
                rcases List.mem_cons.mp hz with rfl | hz
                · exact h1_0N
                · exact (List.mem_singleton.mp hz) ▸ hτ₃N)
            ⟨p', (hGx.subset _ hp'G).2⟩
            ⟨p₃, hH _ (hEl.1 (mp.iterP_mem n)) hp₃P, hp₃P,
              (normPoset_le (hGx.subset _ hp'G).1 hp₃P).mp hw3, hm₃⟩
          exact ⟨q, hqN, hqP, hqp', hqm⟩
        obtain ⟨q, hqN, hqP, hqp', hqm⟩ := hp₃N
        exact mem_evalLaverNice.mpr ⟨hvf, q, hGx.upward hp'G hqP hqN hqp', hqm⟩
    obtain ⟨hT₃P, _⟩ := evalLaverNice_mem_fanPoset mp R hpow_P0 L hUn hfam hU_eq hLim hLift
      hU0N hXN hEmb0N hemb_appN h0N hG₀ he₃ he₃N hx hxd hxN hGx hbase hext hGx_m
    have hev_K : evalLaverNice P G_x (apply (X n) e₃) ∈ K :=
      hK.upward hTK hT₃P (F₀.le_iff.mpr ⟨hK.subset hTK, hT₃P, hTsub_e⟩)
    exact ⟨ZFSet.pair b (insert (ZFSet.pair δ e₃) w),
      ⟨hle₁.mem_left, hqN, b, insert (ZFSet.pair δ e₃) w, rfl,
        by rwa [restrict_insert_self_iet hw],
        fun _ ↦ by rwa [apply_insert_self_iet hw]⟩, hle₁, hle₂⟩
  · -- Only `u₁` mentions `δ`.
    have he₁ := (ZFSet.pair_mem_prod.mp ((mem_pool.mp hu₁).sub
      (pair_apply_mem (mem_pool.mp hu₁).fn h₁))).2
    have he₁N := elemSubmodel_apply_mem_h hθM hθReg hEl hu₁N hδN
    obtain ⟨r_fin, hrfG, hr1, hr2⟩ := hGx.directed hgx₁ hgx₂
    obtain ⟨b, hb, w, hw, rfl⟩ := ZFSet.mem_prod.mp (hGx.subset _ hrfG).1
    have ⟨hbN, hwN⟩ := elemSubmodel_pair_proj_mem hθM hθReg hEl (hGx.subset _ hrfG).2
    have hinsN := elemSubmodel_insert_mem_h hθM hθReg hωθ hEl
      (elemSubmodel_pair_mem hθM hθReg hωθ hEl hδN he₁N) hwN
    have hqN := elemSubmodel_pair_mem hθM hθReg hωθ hEl hbN hinsN
    have hle₁ := le_insert_of_pairTest_iet (S.iters n) (S'.iters n) hδ hlt_eq hb hw ha₁ hu₁
      he₁ hr1 (fun _ ↦ pairTest_refl_fc (L n) (htest_iff n) hb hw he₁)
    have hle₂ := le_insert_of_pairTest_iet (S.iters n) (S'.iters n) hδ hlt_eq hb hw ha₂ hu₂
      he₁ hr2 (fun h ↦ (h₂ h).elim)
    exact ⟨ZFSet.pair b (insert (ZFSet.pair δ (apply u₁ δ)) w),
      ⟨hle₁.mem_left, hqN, b, insert (ZFSet.pair δ (apply u₁ δ)) w, rfl,
        by rwa [restrict_insert_self_iet hw],
        fun _ ↦ by rw [apply_insert_self_iet hw]; exact hhit₁ h₁⟩, hle₁, hle₂⟩
  · -- Only `u₂` mentions `δ`.
    have he₂ := (ZFSet.pair_mem_prod.mp ((mem_pool.mp hu₂).sub
      (pair_apply_mem (mem_pool.mp hu₂).fn h₂))).2
    have he₂N := elemSubmodel_apply_mem_h hθM hθReg hEl hu₂N hδN
    obtain ⟨r_fin, hrfG, hr1, hr2⟩ := hGx.directed hgx₁ hgx₂
    obtain ⟨b, hb, w, hw, rfl⟩ := ZFSet.mem_prod.mp (hGx.subset _ hrfG).1
    have ⟨hbN, hwN⟩ := elemSubmodel_pair_proj_mem hθM hθReg hEl (hGx.subset _ hrfG).2
    have hinsN := elemSubmodel_insert_mem_h hθM hθReg hωθ hEl
      (elemSubmodel_pair_mem hθM hθReg hωθ hEl hδN he₂N) hwN
    have hqN := elemSubmodel_pair_mem hθM hθReg hωθ hEl hbN hinsN
    have hle₁ := le_insert_of_pairTest_iet (S.iters n) (S'.iters n) hδ hlt_eq hb hw ha₁ hu₁
      he₂ hr1 (fun h ↦ (h₁ h).elim)
    have hle₂ := le_insert_of_pairTest_iet (S.iters n) (S'.iters n) hδ hlt_eq hb hw ha₂ hu₂
      he₂ hr2 (fun _ ↦ pairTest_refl_fc (L n) (htest_iff n) hb hw he₂)
    exact ⟨ZFSet.pair b (insert (ZFSet.pair δ (apply u₂ δ)) w),
      ⟨hle₁.mem_left, hqN, b, insert (ZFSet.pair δ (apply u₂ δ)) w, rfl,
        by rwa [restrict_insert_self_iet hw],
        fun _ ↦ by rw [apply_insert_self_iet hw]; exact hhit₂ h₂⟩, hle₁, hle₂⟩
  · -- Neither mentions `δ`.
    obtain ⟨r_fin, hrfG, hr1, hr2⟩ := hGx.directed hgx₁ hgx₂
    obtain ⟨b, hb, w, hw, rfl⟩ := ZFSet.mem_prod.mp (hGx.subset _ hrfG).1
    have hw' : w ∈ s.base.pool (insert δ δ) :=
      mem_pool.mpr ((mem_pool.mp hw).mono fun _ h ↦ ZFSet.mem_insert_of_mem _ h)
    have hnd_w : δ ∉ dom w := fun h ↦ ZFSet.mem_irrefl δ ((mem_pool.mp hw).bound h)
    have hle_of_base : ∀ {a u}, a ∈ (extraZeroLift s c n).P →
        u ∈ s.base.pool (insert δ δ) → δ ∉ dom u →
        P.Le (ZFSet.pair b w) (ZFSet.pair a (restrict u δ)) →
        P'.Le (ZFSet.pair b w) (ZFSet.pair a u) := fun {a u} ha hu hnd hle ↦ by
      have hru : restrict u δ = u := ZFSet.ext fun z ↦
        ⟨fun hz ↦ (mem_restrict.mp hz).1, fun hz ↦ by
          obtain ⟨l, v, rfl⟩ := (mem_pool.mp hu).fn.1 z hz
          have hl := (mem_pool.mp hu).bound (mem_dom.mpr ⟨v, hz⟩)
          rcases ZFSet.mem_insert_iff.mp hl with rfl | hlt
          · exact (hnd (mem_dom.mpr ⟨v, hz⟩)).elim
          · exact mem_restrict.mpr ⟨hz, l, hlt, v, rfl⟩⟩
      have ht := (S.iters n).le_iff.mp hle
      rw [hru] at ht
      exact (S'.iters n).le_iff.mpr ⟨hb, hw', ha, hu, ht.2.2.2.2.1, ht.2.2.2.2.2.1,
        fun l hl ↦ by
          have hld := (mem_pool.mp (mem_pool.mpr ((mem_pool.mp hu).cut (S.iters n).mem))).bound
            (by rw [hru]; exact hl)
          simpa only [PairTest, hlt_eq l hld] using ht.2.2.2.2.2.2 l hl⟩
    exact ⟨ZFSet.pair b w,
      ⟨ZFSet.pair_mem_prod.mpr ⟨hb, hw'⟩, (hGx.subset _ hrfG).2, b, w, rfl,
        by rwa [restrict_self_pool_fc hw], fun h ↦ (hnd_w h).elim⟩,
      hle_of_base ha₁ hu₁ h₁ hr1, hle_of_base ha₂ hu₂ h₂ hr2⟩

end TopologyByExample.Forcing.CaptureWideModels
