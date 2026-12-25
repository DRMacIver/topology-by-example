/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.IndExtFanComplete

/-!
# Final assembly of `IndExtState.step_fan` (Case 1 Laver-fan `L` successor step)

Completes the Case 1 Laver-fan (`L`) successor step on `IndExtState`, leaving
`IndExtFanComplete.lean` and all earlier committed files untouched:

1. Elementary and Laver-tree helpers (`finSeqs_sub_N_ff`, `restrict_self_pool_ff`,
   `fan_compat_iff_ff`, `cone_entry_in_gx`, `fan_generic_hit_max_antichain`).
2. `fan_winning_tree_hit` (`n = 0` and `n > 0` via `read_countable_set_name`,
   `CaptureRank.chain`/`stabilizes`/`sound`/`omitted`, `LargeTransfer`,
   `R.code_pos_mem_quotient`, and `avoids_nonpos_of_elem_ccc`),
   `coupleFanFilter_isElemGeneric`, and `G₀'_elem_eq_couple_fan`.
3. `indGenAt_fan_step`, `elemExtAt_fan_step`, `hasIndExt_fan_step`, and
   `IndExtState.step_fan` (taking `hpow_P0`, `hLift`, and `hmp_prev` including
   `U_ro 0 ∈ gm.middleSubmodel`, with no `hTrace` hypothesis).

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
  normElemFn dom_mem_heredCardLtIn_h)

variable {s : WideSource.{u}} {c : Construction s.ground.carrier}
  {P_tag : TagPartition s.middle} {δ θ : ZFSet.{u}}

/-! ### 1. Small elementary, Laver-tree, and full-generic helpers -/

/-- `finSeqs ZFSet.omega ⊆ N` whenever `N ≺ H(θ)^W` with `∅ ∈ N`. -/
theorem finSeqs_sub_N_ff {W : Set ZFSet.{u}} [TransitiveModel W]
    {θ N : ZFSet.{u}} (hθW : θ ∈ W) (hθReg : IsRegularCardinalIn W θ)
    (hωθ : ZFSet.omega.{u} ∈ θ)
    (hEl : IsElemSubmodel (heredCardLtIn W θ) N)
    (h0N : (∅ : ZFSet.{u}) ∈ N) :
    finSeqs ZFSet.omega.{u} ⊆ N := by
  have hωsub := elemSubmodel_omega_subset hθW hθReg hωθ hEl ⟨∅, h0N⟩
  have haux : ∀ k : ℕ, ∀ t, ZFSet.IsFunc (zfNat k) ZFSet.omega.{u} t → t ∈ N := by
    intro k; induction k with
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
      rw [heq]; exact elemSubmodel_insert_mem_h hθW hθReg hωθ hEl hpairN hsub
  intro t ht
  obtain ⟨m, hm, htf⟩ := mem_finSeqs.mp ht
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hm
  exact haux k t htf

/-- `restrict u δ = u` when `u ∈ s.base.pool δ`. -/
theorem restrict_self_pool_ff {u : ZFSet.{u}} (hu : u ∈ s.base.pool δ) :
    restrict u δ = u :=
  ZFSet.ext fun z ↦ ⟨fun hz ↦ (mem_restrict.mp hz).1, fun hz ↦ by
    obtain ⟨l, w, rfl⟩ := (mem_pool.mp hu).fn.1 z hz
    exact mem_restrict.mpr ⟨hz, l, (mem_pool.mp hu).bound (mem_dom.mpr ⟨w, hz⟩), w, rfl⟩⟩

/-- `s₀ ∈ finSeqs ω` comparability: if `s₁, s₂` are comparable to `s₀` or `s₁ ⊆ s₂`. -/
theorem finSeqs_func_ff {t : ZFSet.{u}} (ht : t ∈ finSeqs ZFSet.omega.{u}) :
    IsFunction t := by
  obtain ⟨m, _, htf⟩ := mem_finSeqs.mp ht; exact isFunction_of_isFunc htf

/-- If `T₁, T₂ ∈ F.poset.P` with `F.Stem T₁ s₁`, `F.Stem T₂ s₂`, and `s₁ ⊆ s₂`,
then `T = { v ∈ T₁ ∩ T₂ | v ⊆ s₂ ∨ s₂ ⊆ v } ∈ F.poset.P` witnesses `F.poset.Compat T₁ T₂`. -/
theorem fan_compat_of_stem_sub_ff {W : Set ZFSet.{u}} [TransitiveModel W]
    {F : CaptureFan.System W} {T₁ T₂ s₁ s₂ : ZFSet.{u}}
    (hT₁ : T₁ ∈ F.poset.P) (hT₂ : T₂ ∈ F.poset.P)
    (hs₁ : F.Stem T₁ s₁) (hs₂ : F.Stem T₂ s₂)
    (h12 : s₁ ⊆ s₂) (h2T₁ : s₂ ∈ T₁) :
    F.poset.Compat T₁ T₂ := by
  have hL₁ := (F.mem_poset.mp hT₁).1
  have hL₂ := (F.mem_poset.mp hT₂).1
  have hs₂f : s₂ ∈ finSeqs ZFSet.omega.{u} := hL₂.2.1 hs₂.1
  let T := ZFSet.sep (fun v ↦ v ∈ T₁ ∧ v ∈ T₂ ∧ (v ⊆ s₂ ∨ s₂ ⊆ v)) (finSeqs ZFSet.omega.{u})
  have hTm : T ∈ W := by
    have _ : T₁ ∈ W := hL₁.1; have _ : T₂ ∈ W := hL₂.1
    have _ : s₂ ∈ W := TransitiveModel.trans (finSeqs_mem_of_mem omega_mem) hs₂f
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
        (isOrdinal_omega.mem (finSeqs_dom_mem_omega hs₂f)) with hlt | heq | hgt
      · refine .inl fun z hz ↦ ?_
        obtain ⟨hzw, a, ha, y, rfl⟩ := mem_restrict.mp hz
        obtain ⟨y', hy'⟩ := mem_dom.mp
          ((isOrdinal_omega.mem (finSeqs_dom_mem_omega hs₂f)).isTransitive _ hlt ha)
        exact ((finSeqs_func_ff hvf).2 a y y' hzw (hsv hy')) ▸ hy'
      · refine .inl fun z hz ↦ ?_
        obtain ⟨hzw, a, ha, y, rfl⟩ := mem_restrict.mp hz
        obtain ⟨y', hy'⟩ := mem_dom.mp (heq ▸ ha)
        have hye := (finSeqs_func_ff hvf).2 a y y' hzw (hsv hy')
        have hp_eq : ZFSet.pair a y = ZFSet.pair a y' := congrArg (ZFSet.pair a) hye
        exact hp_eq ▸ hy'
      · refine .inr fun z hz ↦ ?_
        obtain ⟨m', _, hfm'⟩ := mem_finSeqs.mp hs₂f
        obtain ⟨a, ha, y, _, rfl⟩ := ZFSet.mem_prod.mp (hfm'.1 hz)
        have ha_d : a ∈ dom s₂ := by
          rwa [dom_eq_of_isFunc hfm']
        exact pair_mem_restrict.mpr ⟨hsv hz, (isOrdinal_omega.mem hrω).isTransitive _ hgt ha_d⟩
  have hstem : F.Stem T s₂ := by
    refine ⟨ZFSet.mem_sep.mpr ⟨hs₂f, h2T₁, hs₂.1, .inl fun _ h ↦ h⟩,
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
    exact (F.ultra v hvf).inter _ (hs₁.2.2 v hv₁ (h12.trans hsv)) _ (hs₂.2.2 v hv₂ hsv)
  have hTP : T ∈ F.poset.P :=
    F.mem_poset.mpr ⟨⟨hTm, hTsub, hpref, s₂, hstem.laver hTsub⟩, s₂, hstem⟩
  exact ⟨T, hTP,
    F.le_iff.mpr ⟨hTP, hT₁, fun _ h ↦ (ZFSet.mem_sep.mp h).2.1⟩,
    F.le_iff.mpr ⟨hTP, hT₂, fun _ h ↦ (ZFSet.mem_sep.mp h).2.2.1⟩⟩

/-- Prefix downward closure for a Laver tree in `F.poset.P`. -/
theorem fan_down_ff {W : Set ZFSet.{u}} [TransitiveModel W]
    {F : CaptureFan.System W} {A s t : ZFSet.{u}}
    (hA : A ∈ F.poset.P) (ht : t ∈ A) (hsf : s ∈ finSeqs ZFSet.omega.{u}) (hst : s ⊆ t) :
    s ∈ A := by
  obtain ⟨m, hm, hfm⟩ := mem_finSeqs.mp hsf
  obtain ⟨mt, _, hfmt⟩ := mem_finSeqs.mp ((F.mem_poset.mp hA).1.2.1 ht)
  have hres : restrict t m = s := ZFSet.ext fun z ↦ by
    rw [mem_restrict]; constructor
    · rintro ⟨hzt, i, hi, y, rfl⟩
      obtain ⟨y', hy', _⟩ := hfm.2 i hi
      exact ((isFunction_of_isFunc hfmt).2 i y y' hzt (hst hy')) ▸ hy'
    · intro hzs
      obtain ⟨i, hi, y, _, rfl⟩ := ZFSet.mem_prod.mp (hfm.1 hzs)
      exact ⟨hst hzs, i, hi, y, rfl⟩
  rcases (isOrdinal_omega.mem hm).mem_trichotomous
    (isOrdinal_omega.mem (finSeqs_dom_mem_omega ((F.mem_poset.mp hA).1.2.1 ht))) with
      hlt | heq | hgt
  · exact hres ▸ (F.mem_poset.mp hA).1.2.2.1 t ht m hlt
  · have hts : t = s := ZFSet.ext fun z ↦
      ⟨fun hzt ↦ by
        obtain ⟨i, hi, y, _, rfl⟩ := ZFSet.mem_prod.mp (hfmt.1 hzt)
        have hi' : i ∈ m := by
          rw [dom_eq_of_isFunc hfmt] at heq; exact heq ▸ hi
        obtain ⟨y', hy', _⟩ := hfm.2 i hi'
        have hye := (isFunction_of_isFunc hfmt).2 i y y' hzt (hst hy')
        exact congrArg (ZFSet.pair i) hye ▸ hy',
       fun hzs ↦ hst hzs⟩
    exact hts ▸ ht
  · have hgt' : mt ∈ m := by rwa [← dom_eq_of_isFunc hfmt]
    obtain ⟨y, hy, _⟩ := hfm.2 mt hgt'
    have hm_d : mt ∈ dom t := mem_dom.mpr ⟨y, hst hy⟩
    rw [dom_eq_of_isFunc hfmt] at hm_d
    exact (ZFSet.mem_irrefl mt hm_d).elim

/-- If `T ⊆ T'` with `F.Stem T s` and `F.Stem T' s'`, then `s' ⊆ s`. -/
theorem fan_stem_mono_ff {W : Set ZFSet.{u}} [TransitiveModel W]
    {F : CaptureFan.System W} {T T' s s' : ZFSet.{u}}
    (hT : T ∈ F.poset.P) (hT' : T' ∈ F.poset.P)
    (hs : F.Stem T s) (hs' : F.Stem T' s') (hsub : T ⊆ T') : s' ⊆ s := by
  have hsf := (F.mem_poset.mp hT).1.2.1 hs.1
  have hs'f := (F.mem_poset.mp hT').1.2.1 hs'.1
  rcases hs'.2.1 s (hsub hs.1) with hlt | hle
  · have hss_d : dom s ⊆ dom s' := fun i hi ↦
      let ⟨y, hy⟩ := mem_dom.mp hi; mem_dom.mpr ⟨y, hlt hy⟩
    have hds := finSeqs_dom_mem_omega hsf
    have hds' := finSeqs_dom_mem_omega hs'f
    rcases (isOrdinal_omega.mem hds).mem_trichotomous (isOrdinal_omega.mem hds') with
        hlt_d | heq_d | hgt_d
    · exfalso
      have hsplit := hs.2.2 s hs.1 (fun _ h ↦ h)
      have hpair_m := pair_apply_mem (finSeqs_func_ff hs'f) hlt_d
      obtain ⟨m', _, hfm'⟩ := mem_finSeqs.mp hs'f
      have hval_ω : apply s' (dom s) ∈ ZFSet.omega.{u} :=
        (ZFSet.pair_mem_prod.mp (hfm'.1 hpair_m)).2
      obtain ⟨k, hk, hgt, hkm⟩ := (F.ultra s hsf).unbounded _ hsplit (apply s' (dom s)) hval_ω
      have hsj : snoc s k ∈ T' := hsub (ZFSet.mem_sep.mp hkm).2
      have hpair : ZFSet.pair (dom s) k ∈ s' := by
        rcases hs'.2.1 (snoc s k) hsj with h1 | h2
        · exact h1 (ZFSet.mem_insert _ _)
        · exfalso
          rcases ZFSet.mem_insert_iff.mp (h2 hpair_m) with heq | hmem
          · have hkeq : apply s' (dom s) = k := (ZFSet.pair_inj.mp heq).2
            exact ZFSet.mem_irrefl k (hkeq ▸ hgt)
          · exact ZFSet.mem_irrefl (dom s) (mem_dom.mpr ⟨_, hmem⟩)
      exact ZFSet.mem_irrefl _ ((apply_eq_of_mem (finSeqs_func_ff hs'f) hpair).symm ▸ hgt)
    · intro z hz
      obtain ⟨m', _, hfm'⟩ := mem_finSeqs.mp hs'f
      obtain ⟨i, hi, y, _, rfl⟩ := ZFSet.mem_prod.mp (hfm'.1 hz)
      have hi_d : i ∈ dom s := heq_d.symm ▸ (dom_eq_of_isFunc hfm' ▸ hi)
      obtain ⟨y', hy'⟩ := mem_dom.mp hi_d
      have hye := (finSeqs_func_ff hs'f).2 i y y' hz (hlt hy')
      exact congrArg (ZFSet.pair i) hye ▸ hy'
    · exact (ZFSet.mem_irrefl (dom s') (hss_d hgt_d)).elim
  · exact hle

/-- Two Laver trees `T₁, T₂` with stems `s₁, s₂` are compatible iff `s₁ ⊆ s₂ ∧ s₂ ∈ T₁`
or `s₂ ⊆ s₁ ∧ s₁ ∈ T₂`. -/
theorem fan_compat_iff_ff {W : Set ZFSet.{u}} [TransitiveModel W]
    {F : CaptureFan.System W} {T₁ T₂ s₁ s₂ : ZFSet.{u}}
    (hT₁ : T₁ ∈ F.poset.P) (hT₂ : T₂ ∈ F.poset.P)
    (hs₁ : F.Stem T₁ s₁) (hs₂ : F.Stem T₂ s₂) :
    F.poset.Compat T₁ T₂ ↔ (s₁ ⊆ s₂ ∧ s₂ ∈ T₁) ∨ (s₂ ⊆ s₁ ∧ s₁ ∈ T₂) := by
  constructor
  · rintro ⟨T, hT, hle₁, hle₂⟩
    obtain ⟨st, hst⟩ := (F.mem_poset.mp hT).2
    have h1 := (F.le_iff.mp hle₁).2.2 hst.1
    have h2 := (F.le_iff.mp hle₂).2.2 hst.1
    have hs₁_sub : s₁ ⊆ st := fan_stem_mono_ff hT hT₁ hst hs₁ (F.le_iff.mp hle₁).2.2
    have hs₂_sub : s₂ ⊆ st := fan_stem_mono_ff hT hT₂ hst hs₂ (F.le_iff.mp hle₂).2.2
    have h1f := (F.mem_poset.mp hT₁).1.2.1 hs₁.1
    have h2f := (F.mem_poset.mp hT₂).1.2.1 hs₂.1
    have hstf := (F.mem_poset.mp hT).1.2.1 hst.1
    obtain ⟨m₁, hm₁, hf₁⟩ := mem_finSeqs.mp h1f
    obtain ⟨m₂, hm₂, hf₂⟩ := mem_finSeqs.mp h2f
    rcases (isOrdinal_omega.mem hm₁).mem_trichotomous (isOrdinal_omega.mem hm₂) with
        hlt | heq | hgt
    · have hsub : s₁ ⊆ s₂ := fun z hz ↦ by
        obtain ⟨i, hi, y, _, rfl⟩ := ZFSet.mem_prod.mp (hf₁.1 hz)
        obtain ⟨y', hy', _⟩ := hf₂.2 i ((isOrdinal_omega.mem hm₂).isTransitive m₁ hlt hi)
        have hye := (finSeqs_func_ff hstf).2 i y y' (hs₁_sub hz) (hs₂_sub hy')
        exact congrArg (ZFSet.pair i) hye ▸ hy'
      exact Or.inl ⟨hsub, fan_down_ff hT₁ h1 h2f hs₂_sub⟩
    · have hsub : s₁ ⊆ s₂ := fun z hz ↦ by
        obtain ⟨i, hi, y, _, rfl⟩ := ZFSet.mem_prod.mp (hf₁.1 hz)
        obtain ⟨y', hy', _⟩ := hf₂.2 i (heq ▸ hi)
        have hye := (finSeqs_func_ff hstf).2 i y y' (hs₁_sub hz) (hs₂_sub hy')
        exact congrArg (ZFSet.pair i) hye ▸ hy'
      have heqs : s₁ = s₂ := ZFSet.ext fun z ↦
        ⟨fun hz ↦ hsub hz, fun hz ↦ by
          obtain ⟨i, hi, y, _, rfl⟩ := ZFSet.mem_prod.mp (hf₂.1 hz)
          obtain ⟨y', hy', _⟩ := hf₁.2 i (heq.symm ▸ hi)
          have hye := (finSeqs_func_ff hstf).2 i y y' (hs₂_sub hz) (hs₁_sub hy')
          exact congrArg (ZFSet.pair i) hye ▸ hy'⟩
      exact Or.inl ⟨hsub, heqs ▸ hs₁.1⟩
    · have hsub : s₂ ⊆ s₁ := fun z hz ↦ by
        obtain ⟨i, hi, y, _, rfl⟩ := ZFSet.mem_prod.mp (hf₂.1 hz)
        obtain ⟨y', hy', _⟩ := hf₁.2 i ((isOrdinal_omega.mem hm₁).isTransitive m₂ hgt hi)
        have hye := (finSeqs_func_ff hstf).2 i y y' (hs₂_sub hz) (hs₁_sub hy')
        exact congrArg (ZFSet.pair i) hye ▸ hy'
      exact Or.inr ⟨hsub, fan_down_ff hT₂ h2 h1f hs₁_sub⟩
  · rintro (⟨h12, h2T₁⟩ | ⟨h21, h1T₂⟩)
    · exact fan_compat_of_stem_sub_ff hT₁ hT₂ hs₁ hs₂ h12 h2T₁
    · obtain ⟨T, hTP, h1, h2⟩ := fan_compat_of_stem_sub_ff hT₂ hT₁ hs₂ hs₁ h21 h1T₂
      exact ⟨T, hTP, h2, h1⟩

/-- Every `s₀ ∈ finSeqs ω` has a canonical cone entry `e ∈ entries M true ∩ N`
whose name evaluates to `laverSubtree (finSeqs ω) s₀` in every extension. -/
theorem exists_cone_entry_in_N {M : CTM.{u}} {P : ForcingPoset M.carrier}
    {m U X θ N : ZFSet.{u}}
    (L : CaptureIteration.Table P m U X true)
    (hθM : θ ∈ M.carrier) (hθReg : IsRegularCardinalIn M.carrier θ)
    (h1θ : aleph1In M.carrier ∈ θ)
    (hEl : IsElemSubmodel (heredCardLtIn M.carrier θ) N)
    (h0N : (∅ : ZFSet.{u}) ∈ N)
    (hXN : X ∈ N) (hPN : P.P ∈ N) (hLN : P.le ∈ N) (h1N : P.one ∈ N)
    {s₀ : ZFSet.{u}} (hs₀ : s₀ ∈ finSeqs ZFSet.omega.{u}) :
    ∃ e ∈ entries M.carrier true, e ∈ N ∧
      apply m (Capture.Trace.unpack e).1 = s₀ ∧
      ∀ G, ∀ _hG : IsGeneric P G,
        val G (apply X e) = laverSubtree (finSeqs ZFSet.omega.{u}) s₀ := by
  have hωθ := omega_mem_of_aleph1_mem hθReg h1θ
  have hH := heredCardLtIn_isTransitive hθM hθReg.1
  have hS_m := finSeqs_mem_of_mem (omega_mem (M := M.carrier))
  have hs₀N : s₀ ∈ N := finSeqs_sub_N_ff hθM hθReg hωθ hEl h0N hs₀
  have hκN : aleph1In M.carrier ∈ N := elemSubmodel_aleph1In_mem hθM hθReg h1θ hEl ⟨∅, h0N⟩
  have hsub_m := laverSubtree_mem hS_m (TransitiveModel.trans hS_m hs₀)
  have hτ_cone := check_name L.top hsub_m
  have hck := nice_check L.top hsub_m (laverSubtree_subset _ _)
  obtain ⟨idx, hidx_ω, hidx_eq⟩ := L.numbering.onto s₀ hs₀
  have hidx_let : idx ∈ letters M.carrier true :=
    isOrdinal_aleph1In.isTransitive _ omega_mem_aleph1In hidx_ω
  have hidxN : idx ∈ N := elemSubmodel_omega_subset hθM hθReg hωθ hEl ⟨∅, h0N⟩ hidx_ω
  have hgood_ck : Good M.carrier P.P P.le U (apply m idx)
      (check ∅ (laverSubtree (finSeqs ZFSet.omega.{u}) s₀)) := by
    rw [hidx_eq]
    refine (good_iff L.top L.fan hs₀ hτ_cone).mpr fun G hG ↦ ?_
    rw [val_check (show (∅ : ZFSet.{u}) ∈ G from L.top ▸ hG.one_mem)]
    let F := L.fan.system hG
    obtain ⟨hl, ht⟩ := F.stem_full.cone F.poset.one_mem_P hs₀ (ZFSet.empty_subset s₀)
    exact ⟨hl.mem_left, ht⟩
  obtain ⟨ξ₀, hξ₀, hξ₀_eq⟩ := L.indexes.2.2 idx hidx_let _ hck hgood_ck
  -- Reflect `ξ ∈ aleph1In M` with `apply X (idx, ξ) = check ∅ (laverSubtree _ s₀)` into `N`.
  have hck_N : check ∅ (laverSubtree (finSeqs ZFSet.omega.{u}) s₀) ∈ N := by
    have hωN := elemSubmodel_omega_mem hθM hθReg hωθ hEl ⟨∅, h0N⟩
    have hfsN : finSeqs ZFSet.omega.{u} ∈ N := by
      have hfsH := finSeqs_mem_heredCardLtIn hθM hθReg hωθ (hEl.1 hωN)
      have hfm : HThetaFormula M.carrier θ fun ρ ↦
          ∀ t ∈ heredCardLtIn M.carrier θ, t ∈ ρ 0 ↔ ∃ n ∈ ρ 1, ZFSet.IsFunc n (ρ 1) t := by
        have hfn : HThetaFormula M.carrier θ fun ρ ↦ ZFSet.IsFunc (ρ 0) (ρ 3) (ρ 1) := by
          have hb : HThetaFormula M.carrier θ fun ρ ↦
              (∀ p ∈ ρ 1, ∃ a ∈ ρ 0, ∃ b ∈ ρ 3, p = ZFSet.pair a b) ∧
              (∀ a ∈ ρ 0, ∃ b ∈ ρ 3, ZFSet.pair a b ∈ ρ 1 ∧
                ∀ b' ∈ ρ 3, ZFSet.pair a b' ∈ ρ 1 → b' = b) := by htheta_auto
          exact hb.of_iff fun ρ _ ↦ ⟨fun ⟨hs, hf⟩ ↦
              ⟨fun p hp ↦ let ⟨a, ha, b, hb, e⟩ := hs p hp; e ▸ ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩,
               fun a ha ↦ let ⟨b, hb, hm, hu⟩ := hf a ha
                 ⟨b, hm, fun b' hb' ↦ hu b'
                   (ZFSet.pair_mem_prod.mp (by
                     obtain ⟨a', ha', b'', hb'', e⟩ := hs _ hb'
                     obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e
                     exact ZFSet.pair_mem_prod.mpr ⟨ha', hb''⟩)).2 hb'⟩⟩,
            fun h ↦ ⟨fun p hp ↦ by
                obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (h.1 hp)
                exact ⟨a, ha, b, hb, rfl⟩,
              fun a ha ↦ let ⟨b, hb, hu⟩ := h.2 a ha
                ⟨b, (ZFSet.pair_mem_prod.mp (h.1 hb)).2, hb, fun b' _ hb' ↦ hu b' hb'⟩⟩⟩
        exact (HThetaFormula.all (HThetaFormula.iff
          (HThetaFormula.mem (HThetaTerm.var 0) (HThetaTerm.var 1))
          (HThetaFormula.ex ((HThetaFormula.mem (HThetaTerm.var 0) (HThetaTerm.var 3)).and
            (hfn.reindex fun | 0 => 0 | 1 => 1 | _ => 3))))).of_iff
          fun ρ hρ ↦ forall_congr' fun t ↦ imp_congr_right fun _ ↦ iff_congr Iff.rfl <| by
            simp only [envCons_zero, envCons_succ]
            exact ⟨fun ⟨n, _, hn, hfn⟩ ↦ ⟨n, hn, hfn⟩,
              fun ⟨n, hn, hfn⟩ ↦ ⟨n, hH _ (hρ 1) hn, hn, hfn⟩⟩
      obtain ⟨fs, hfsN', hfsR⟩ := elem_witness_of_HTheta hθM hθReg hωθ hEl hfm
        (l := [ZFSet.omega.{u}]) (by simp [hωN]) ⟨∅, h0N⟩
        ⟨finSeqs ZFSet.omega.{u}, hfsH, fun t _ ↦ by simpa using mem_finSeqs⟩
      exact (ZFSet.ext fun t ↦ by
        by_cases ht : t ∈ heredCardLtIn M.carrier θ
        · exact (hfsR t ht).trans (mem_finSeqs).symm
        · exact ⟨fun h ↦ (ht (hH _ (hEl.1 hfsN') h)).elim,
            fun h ↦ (ht (hH _ hfsH h)).elim⟩) ▸ hfsN'
    have hsubN : laverSubtree (finSeqs ZFSet.omega.{u}) s₀ ∈ N := by
      have hfm : HThetaFormula M.carrier θ fun ρ ↦ ρ 0 ⊆ ρ 1 ∨ ρ 1 ⊆ ρ 0 := by htheta_auto
      have hdef : Definable1 M.carrier fun t ↦ t ⊆ s₀ ∨ s₀ ⊆ t := by
        have hs₀M : s₀ ∈ M.carrier :=
          ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hs₀N)).1
        zfdef
      exact elem_sep_mem_of_HTheta_def hθM hθReg hωθ hEl hfsN hfm hdef [s₀] (by simp [hs₀N])
        fun _ _ ↦ by dsimp only [envCons_zero, envCons_succ, envOfList]; rfl
    have hcH := check_mem_heredCardLtIn hθM hθReg hωθ (hEl.1 h0N) (hEl.1 hsubN)
    have hfc : HThetaFormula M.carrier θ fun ρ ↦ ρ 0 = check (ρ 1) (ρ 2) :=
      HThetaFormula.eq (HThetaTerm.var 0)
        (HThetaTerm.check hθM hθReg hωθ (HThetaTerm.var 1) (HThetaTerm.var 2))
    obtain ⟨c, hcN, hce⟩ := elem_witness_of_HTheta hθM hθReg hωθ hEl hfc
      (l := [∅, laverSubtree (finSeqs ZFSet.omega.{u}) s₀]) (by simp [h0N, hsubN])
      ⟨∅, h0N⟩ ⟨check ∅ (laverSubtree (finSeqs ZFSet.omega.{u}) s₀), hcH, rfl⟩
    exact hce ▸ hcN
  have hfm_ξ : HThetaFormula M.carrier θ fun ρ ↦
      ρ 0 ∈ ρ 1 ∧ ZFSet.pair (ZFSet.pair (ρ 2) (ρ 0)) (ρ 3) ∈ ρ 4 := by htheta_auto
  have hξ₀H : ξ₀ ∈ heredCardLtIn M.carrier θ := hH _ (hEl.1 hκN) hξ₀
  have hpair_mem : ZFSet.pair (ZFSet.pair idx ξ₀)
      (check ∅ (laverSubtree (finSeqs ZFSet.omega.{u}) s₀)) ∈ X := by
    rw [← hξ₀_eq]
    exact pair_apply_mem (isFunction_of_isFunc L.indexes.1)
      (let ⟨y, hy, _⟩ := L.indexes.1.2 _ (mem_entries.mpr ⟨hidx_let, hξ₀⟩); mem_dom.mpr ⟨y, hy⟩)
  obtain ⟨ξ, hξN, hξ, hξp⟩ := elem_witness_of_HTheta hθM hθReg hωθ hEl hfm_ξ
    (l := [aleph1In M.carrier, idx, check ∅ (laverSubtree (finSeqs ZFSet.omega.{u}) s₀), X])
    (by simp [hκN, hidxN, hck_N, hXN]) ⟨∅, h0N⟩ ⟨ξ₀, hξ₀H, hξ₀, hpair_mem⟩
  have _ := hPN; have _ := hLN; have _ := h1N
  have he_m : ZFSet.pair idx ξ ∈ entries M.carrier true := mem_entries.mpr ⟨hidx_let, hξ⟩
  have he_N : ZFSet.pair idx ξ ∈ N := elemSubmodel_pair_mem hθM hθReg hωθ hEl hidxN hξN
  have hval_eq := (apply_eq_of_mem (isFunction_of_isFunc L.indexes.1)
    (by simpa only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
      List.getD_cons_succ] using hξp)).symm
  refine ⟨ZFSet.pair idx ξ, he_m, he_N, by rw [Capture.Trace.unpack_pair, hidx_eq],
    fun G hG ↦ by
      rw [← hval_eq, val_check (show (∅ : ZFSet.{u}) ∈ G from L.top ▸ hG.one_mem)]⟩

/-- `def_normElem_eq_ff`: definability of `ne = normElem one r`. -/
theorem def_normElem_eq_ff {W : Set ZFSet.{u}} [TransitiveModel W] {one : ZFSet.{u}}
    (hone : one ∈ W) : Definable2 W fun ne r ↦ ne = normElem one r := by
  have _ : (∅ : ZFSet.{u}) ∈ W := empty_mem W
  have hsing : Definable2 W fun x p ↦ ∀ z ∈ W, z ∈ x ↔ z = p := by zfdef
  have hd : Definable2 W fun x p ↦
      (p = one ∧ x = ∅) ∨ (p ≠ one ∧ ∀ z ∈ W, z ∈ x ↔ z = p) := by zfdef [hsing]
  exact hd.of_iff fun ρ hρ ↦ by
    have hs_iff : (∀ z ∈ W, z ∈ ρ 0 ↔ z = ρ 1) ↔ ρ 0 = {ρ 1} := by
      constructor
      · intro h; refine ZFSet.ext fun z ↦ ?_
        by_cases hz : z ∈ W
        · rw [ZFSet.mem_singleton]; exact h z hz
        · exact ⟨fun hm ↦ (hz (TransitiveModel.trans (hρ 0) hm)).elim,
            fun hm ↦ (hz ((ZFSet.mem_singleton.mp hm) ▸ hρ 1)).elim⟩
      · intro he z _; rw [he, ZFSet.mem_singleton]
    change (_ ∨ _) ↔ ρ 0 = normElem one (ρ 1)
    unfold normElem
    by_cases h1 : ρ 1 = one <;> simp [h1, hs_iff]

set_option linter.longDeclaration false in
/-- Full-generic hit lemma for a Laver-fan successor step: given any full `M`-generic `G₁`
on `Pₙ`, any `T_bad ∈ F₁.poset.P`, and any maximal antichain `𝒜` of `Pₙ'`, there exists
`a = (b, u) ∈ 𝒜` with `(b, restrict u δ) ∈ G₁` and
`(δ ∈ dom u → F₁.poset.Compat T_bad (val (normFilter Pₙ G₁) (apply (X n) (apply u δ))))`. -/
theorem fan_generic_hit_max_antichain
    {S : RemapStageData s c P_tag δ} {S' : RemapStageData s c P_tag (insert δ δ)}
    (hδ : δ ∈ s.base.κ)
    (hres : ∀ k, restrict (S'.books k) δ = restrict (S.books k) δ)
    {m : ZFSet.{u}} {U X : ℕ → ZFSet.{u}}
    (L : ∀ k, CaptureIteration.Table (normPoset (S.iters k).poset) m (U k) (X k) true)
    (htest_iff : ∀ k, ∀ a ∈ (extraZeroLift s c k).P, ∀ u ∈ s.base.pool δ,
      ∀ e ∈ entries s.middle.carrier true, ∀ e' ∈ entries s.middle.carrier true,
      PairTest (S'.books k) δ a u e e' ↔
        ZFSet.pair (normElem (S.iters k).poset.one (ZFSet.pair a u)) (ZFSet.pair e e') ∈
          row s.middle.carrier (normPoset (S.iters k).poset).P
            (normPoset (S.iters k).poset).le (X k) true)
    (n : ℕ) {G₁ : Set ZFSet.{u}} (hG₁ : IsGeneric (S.iters n).poset G₁)
    {T_bad : ZFSet.{u}} (hT_bad : T_bad ∈ ((L n).fan.system (normFilter_generic hG₁)).poset.P)
    {𝒜 : ZFSet.{u}} (h𝒜_m : 𝒜 ∈ s.middle.carrier) (h𝒜_max : (S'.iters n).poset.IsMaxAntichain 𝒜) :
    ∃ a ∈ 𝒜, ∃ b u, a = ZFSet.pair b u ∧
      ZFSet.pair b (restrict u δ) ∈ G₁ ∧
      (δ ∈ dom u → ((L n).fan.system (normFilter_generic hG₁)).poset.Compat T_bad
        (val (normFilter (S.iters n).poset G₁) (apply (X n) (apply u δ)))) := by
  let P := (S.iters n).poset
  let P' := (S'.iters n).poset
  let PN := normPoset P
  let hGn := normFilter_generic hG₁
  let F₁ := (L n).fan.system hGn
  let W₁ := (s.middle.extend P hG₁).carrier
  have hW₁_eq : (s.middle.extend PN hGn).carrier = W₁ := genericExtension_normFilter_eq hG₁
  have hlt_eq : ∀ l ∈ δ, apply (S'.books n) l = apply (S.books n) l := fun l hl ↦ by
    have hm := pair_apply_mem (S.iters n).fn ((S.iters n).domain hl)
    have h2 : ZFSet.pair l (apply (S.books n) l) ∈ restrict (S'.books n) δ := by
      rw [hres n]; exact pair_mem_restrict.mpr ⟨hm, hl⟩
    exact apply_eq_of_mem (S'.iters n).fn (mem_restrict.mp h2).1
  -- Build a globally valid nice name `τ₀` with stem `st` matching `T_bad` in `normFilter P G₁`.
  obtain ⟨st, hst⟩ := (F₁.mem_poset.mp hT_bad).2
  have hst_f : st ∈ finSeqs ZFSet.omega.{u} := (F₁.mem_poset.mp hT_bad).1.2.1 hst.1
  have hT₀_W : T_bad ∈ (s.middle.extend PN hGn).carrier :=
    hW₁_eq ▸ TransitiveModel.trans (hW₁_eq ▸ F₁.poset.P_mem) hT_bad
  obtain ⟨σ₀, hσ₀_m, hσ₀_name, hσ₀_val⟩ := hT₀_W
  have hforce_st : ∃ p₀ ∈ normFilter P G₁, ∀ H, ∀ hH : IsGeneric PN H, p₀ ∈ H →
      val H σ₀ ∈ ((L n).fan.system hH).poset.P ∧ ((L n).fan.system hH).Stem (val H σ₀) st := by
    have hS := finSeqs_mem_of_mem (omega_mem (M := s.middle.carrier))
    have hσ₀_nm : Name PN σ₀ := ⟨hσ₀_m, hσ₀_name⟩
    have ht := CaptureIteration.treeTest.truth hσ₀_nm
      (check_name (L n).top (s.middle.model.trans hS hst_f))
      (L n).fan.toName (check_name (L n).top hS) hGn
    have h0_gn : (∅ : ZFSet.{u}) ∈ normFilter P G₁ := normPoset_one P ▸ hGn.one_mem
    have hok : CaptureIteration.treeTest.test (s.middle.extend PN hGn).carrier
        (val (normFilter P G₁) σ₀) (val (normFilter P G₁) (check ∅ st))
        (val (normFilter P G₁) (U n)) (val (normFilter P G₁) (check ∅ (finSeqs ZFSet.omega))) := by
      rw [val_check h0_gn, val_check h0_gn]
      exact (tree_iff ((L n).fan.toName.value hGn) ((L n).fan.filters _ hGn)
        (hσ₀_nm.value hGn)).mpr ⟨hσ₀_val.symm ▸ hT_bad, hσ₀_val.symm ▸ hst⟩
    obtain ⟨p₀, hp₀, hpf⟩ := ht.mp hok
    refine ⟨p₀, hp₀, fun H hH hp₀H ↦ ?_⟩
    have h0H : (∅ : ZFSet.{u}) ∈ H := normPoset_one P ▸ hH.one_mem
    have hv := (CaptureIteration.treeTest.forced_iff hσ₀_nm
      (check_name (L n).top (s.middle.model.trans hS hst_f))
      (L n).fan.toName (check_name (L n).top hS) (hGn.subset hp₀)).mp hpf H hH hp₀H
    rw [val_check h0H, val_check h0H] at hv
    exact (tree_iff ((L n).fan.toName.value hH) ((L n).fan.filters _ hH)
      (hσ₀_nm.value hH)).mp hv
  obtain ⟨p₀, hp₀_gn, hp₀_f⟩ := hforce_st
  obtain ⟨ct, hct_nice, hct_good⟩ := (L n).fan.cone (L n).top hst_f
  have hct_name := nice_name (L n).top hct_nice
  let R_mix : ZFSet.{u} → ZFSet.{u} → Prop := fun q a ↦
    (PN.Le q p₀ ∧ a = σ₀) ∨ (PN.Incompat q p₀ ∧ a = ct)
  have hR_mix : Definable2 s.middle.carrier R_mix := by
    have hp₀m : p₀ ∈ s.middle.carrier := s.middle.model.trans PN.P_mem (hGn.subset hp₀_gn)
    have hctm : ct ∈ s.middle.carrier := ((mem_laverNiceB PN.P_mem).mp hct_nice).1
    have _ := PN.P_mem; have _ := PN.le_mem; have _ := hσ₀_m; have _ := hp₀m; have _ := hctm
    have hi : Definable2 s.middle.carrier PN.Incompat := by
      unfold ForcingPoset.Incompat ForcingPoset.Compat
      have _ := PN.P_mem; have _ := PN.le_mem
      zfdef [CapturePatterns.le_def PN]
    unfold R_mix; zfdef [CapturePatterns.le_def PN, hi]
  obtain ⟨b₀, hb₀_name, hb₀_eq⟩ := CaptureIteration.mix (P := PN) hR_mix fun q hq ↦ by
    by_cases hc : PN.Compat q p₀
    · obtain ⟨r, _, hrq, hrp⟩ := hc
      exact ⟨r, hrq, σ₀, ⟨hσ₀_m, hσ₀_name⟩, Or.inl ⟨hrp, rfl⟩⟩
    · exact ⟨q, PN.le_refl q hq, ct, hct_name, Or.inr ⟨hc, rfl⟩⟩
  have hb₀_good : ∀ H, ∀ hH : IsGeneric PN H,
      val H b₀ ∈ ((L n).fan.system hH).poset.P ∧ ((L n).fan.system hH).Stem (val H b₀) st := by
    intro H hH
    obtain ⟨q, _, a, _, hR, hv⟩ := hb₀_eq H hH
    rw [hv]
    rcases hR with ⟨hqle, rfl⟩ | ⟨_, rfl⟩
    · exact hp₀_f H hH (hH.upward ‹q ∈ H› (hGn.subset hp₀_gn) hqle)
    · exact (good_iff (L n).top (L n).fan hst_f hct_name).mp hct_good H hH
  obtain ⟨τ₀, hτ₀_nice, hτ₀_good, hτ₀_val⟩ := (L n).fan.normalize (L n).top hst_f hb₀_name hb₀_good
  have hτ₀_Tbad : val (normFilter P G₁) τ₀ = T_bad := by
    rw [hτ₀_val _ hGn]
    obtain ⟨q, hq, a, _, hR, hv⟩ := hb₀_eq _ hGn
    rw [hv]
    rcases hR with ⟨_, rfl⟩ | ⟨hinc, _⟩
    · exact hσ₀_val
    · exact (hinc (hGn.compat hq hp₀_gn)).elim
  obtain ⟨idx, hidx_ω, hidx_eq⟩ := (L n).numbering.onto st hst_f
  have hidx_let : idx ∈ letters s.middle.carrier true :=
    isOrdinal_aleph1In.isTransitive _ omega_mem_aleph1In hidx_ω
  obtain ⟨ξ₀, hξ₀, hξ₀_eq⟩ := (L n).indexes.2.2 idx hidx_let τ₀ hτ₀_nice (hidx_eq ▸ hτ₀_good)
  let e₀ := ZFSet.pair idx ξ₀
  have he₀ : e₀ ∈ entries s.middle.carrier true := mem_entries.mpr ⟨hidx_let, hξ₀⟩
  -- Meet the dense set `E_m` in `P` extending hits of `𝒜` below `(b_r, insert (δ, e₀) u_r)`.
  let E_m := ZFSet.sep (fun r ↦ ∃ a ∈ 𝒜, ∃ b u, a = ZFSet.pair b u ∧
    P.Le r (ZFSet.pair b (restrict u δ)) ∧
    (δ ∈ dom u → ∃ e_w ∈ entries s.middle.carrier true,
      ForcedSub s.middle.carrier PN.P PN.le
        (normElem P.one r) (apply (X n) e_w) (apply (X n) (apply u δ)) ∧
      ForcedSub s.middle.carrier PN.P PN.le
        (normElem P.one r) (apply (X n) e_w) τ₀)) P.P
  have hEm_m : E_m ∈ s.middle.carrier := by
    have _ := h𝒜_m; have _ := P.P_mem; have _ := P.le_mem; have _ := (L n).mem
    have _ : τ₀ ∈ s.middle.carrier := ((mem_laverNiceB PN.P_mem).mp hτ₀_nice).1
    have _ := PN.P_mem; have _ := PN.le_mem
    have h1_m := s.middle.model.trans P.P_mem P.one_mem_P
    have _ : entries s.middle.carrier true ∈ s.middle.carrier := entries_mem true
    have hδM : δ ∈ s.middle.carrier := s.middle.model.trans s.base.sys.coords hδ
    have hfs := sub_def (V := s.middle.carrier)
    have hne : Definable2 s.middle.carrier fun x p ↦ x = normElem P.one p :=
      definable2_normElem_tg P.one (TransitiveModel.trans P.P_mem P.one_mem_P)
    exact sep_mem_of_definable (by
      have hd : Definable1 s.middle.carrier fun r ↦ ∃ a ∈ 𝒜, ∃ b ∈ s.middle.carrier,
          ∃ u ∈ s.middle.carrier, a = ZFSet.pair b u ∧
          ZFSet.pair r (ZFSet.pair b (restrict u δ)) ∈ P.le ∧
          (δ ∈ dom u → ∃ e_w ∈ entries s.middle.carrier true,
            ∃ nr ∈ s.middle.carrier, nr = normElem P.one r ∧
            ∃ t1 ∈ s.middle.carrier, t1 = apply (X n) e_w ∧
            ∃ t2 ∈ s.middle.carrier, t2 = apply (X n) (apply u δ) ∧
            ForcedSub s.middle.carrier PN.P PN.le nr t1 t2 ∧
            ForcedSub s.middle.carrier PN.P PN.le nr t1 τ₀) := by
        have hfs1 : Definable3 s.middle.carrier fun nr t1 t2 ↦
            ForcedSub s.middle.carrier PN.P PN.le nr t1 t2 :=
          subTest.forced_term (.const PN.P_mem) (.const PN.le_mem) (.var 0) (.var 1) (.var 2)
            (.var 1) (.var 2)
        have hfs2 : Definable2 s.middle.carrier fun nr t1 ↦
            ForcedSub s.middle.carrier PN.P PN.le nr t1 τ₀ := by
          have hτ₀m : τ₀ ∈ s.middle.carrier := ((mem_laverNiceB PN.P_mem).mp hτ₀_nice).1
          exact subTest.forced_term (.const PN.P_mem) (.const PN.le_mem) (.var 0) (.var 1)
            (.const hτ₀m) (.var 1) (.const hτ₀m)
        zfdef [hne, hfs1, hfs2, def_app, app_mem]
      exact hd.of_iff fun ρ hρ ↦ exists_congr fun a ↦ and_congr_right fun ha ↦ by
        constructor
        · rintro ⟨b, _, u, _, heq, hle, himp⟩
          exact ⟨b, u, heq, hle, fun hδu ↦
            let ⟨e_w, hew, _, _, hne', _, _, ht1, _, _, ht2, h1, h2⟩ := himp hδu
            ⟨e_w, hew, hne' ▸ ht1 ▸ ht2 ▸ h1, hne' ▸ ht1 ▸ h2⟩⟩
        · rintro ⟨b, u, heq, hle, himp⟩
          have hab : ZFSet.pair b u ∈ s.middle.carrier := heq ▸ TransitiveModel.trans h𝒜_m ha
          have hbM := TransitiveModel.trans (TransitiveModel.trans hab
            (ZFSet.mem_pair.mpr (.inl rfl))) (ZFSet.mem_singleton.mpr rfl)
          have huM := TransitiveModel.trans (TransitiveModel.trans hab
            (ZFSet.mem_pair.mpr (.inr rfl)))
            (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl))
          refine ⟨b, hbM, u, huM, heq, hle, fun hδu ↦ ?_⟩
          obtain ⟨e_w, hew, h1, h2⟩ := himp hδu
          refine ⟨e_w, hew, normElem P.one (ρ 0), ?_, rfl,
            apply (X n) e_w,
            apply_mem (L n).mem
              (TransitiveModel.trans (entries_mem true) hew), rfl,
            apply (X n) (apply u δ),
            apply_mem (L n).mem (apply_mem huM hδM), rfl, h1, h2⟩
          unfold normElem; split_ifs
          · exact empty_mem _
          · exact singleton_mem (hρ 0)) P.P_mem
  have hEm_den : P.IsDense E_m := fun r₀ hr₀ ↦ by
    obtain ⟨b₀', hb₀', u₀', hu₀', rfl⟩ := ZFSet.mem_prod.mp hr₀
    have hnd₀ : δ ∉ dom u₀' := fun h ↦ ZFSet.mem_irrefl δ ((mem_pool.mp hu₀').bound h)
    have hins₀ : insert (ZFSet.pair δ e₀) u₀' ∈ s.base.pool (insert δ δ) :=
      mem_pool.mpr (PairStageData.valid_insert_entry_pub hδ (mem_pool.mp hu₀') he₀)
    have hq₀P : ZFSet.pair b₀' (insert (ZFSet.pair δ e₀) u₀') ∈ P'.P :=
      ZFSet.pair_mem_prod.mpr ⟨hb₀', hins₀⟩
    obtain ⟨a, ha𝒜, w, hwP, hwq₀, hwa⟩ := h𝒜_max.2 _ hq₀P
    obtain ⟨b_w, hb_w, u_w, hu_w, rfl⟩ := ZFSet.mem_prod.mp hwP
    obtain ⟨b_a, hb_a, u_a, hu_a, heq_a⟩ := ZFSet.mem_prod.mp (h𝒜_max.1.1 ha𝒜)
    have hres_q₀ : restrict (insert (ZFSet.pair δ e₀) u₀') δ = u₀' := ZFSet.ext fun z ↦ by
      rw [mem_restrict]; constructor
      · rintro ⟨hz, l, hl, v, rfl⟩
        rcases ZFSet.mem_insert_iff.mp hz with heq | hmem
        · exact (ZFSet.mem_irrefl l ((ZFSet.pair_inj.mp heq).1 ▸ hl)).elim
        · exact hmem
      · intro hz
        obtain ⟨l, v, rfl⟩ := (mem_pool.mp hu₀').fn.1 z hz
        exact ⟨ZFSet.mem_insert_of_mem _ hz, l, (mem_pool.mp hu₀').bound (mem_dom.mpr ⟨v, hz⟩),
          v, rfl⟩
    have hle_r0 : P.Le (ZFSet.pair b_w (restrict u_w δ)) (ZFSet.pair b₀' u₀') := by
      rw [← hres_q₀]; exact pair_le_res_fan (hres n) hwq₀
    have hle_a : P.Le (ZFSet.pair b_w (restrict u_w δ)) (ZFSet.pair b_a (restrict u_a δ)) :=
      pair_le_res_fan (hres n) (heq_a ▸ hwa)
    have hsub_cond : δ ∈ dom u_a → ∃ e_w ∈ entries s.middle.carrier true,
        ForcedSub s.middle.carrier PN.P PN.le
          (normElem P.one (ZFSet.pair b_w (restrict u_w δ)))
          (apply (X n) e_w) (apply (X n) (apply u_a δ)) ∧
        ForcedSub s.middle.carrier PN.P PN.le
          (normElem P.one (ZFSet.pair b_w (restrict u_w δ))) (apply (X n) e_w) τ₀ := fun hδa ↦ by
      have hδw : δ ∈ dom u_w := ((S'.iters n).le_iff.mp (heq_a ▸ hwa)).2.2.2.2.2.1 hδa
      have hδ0 : δ ∈ dom (insert (ZFSet.pair δ e₀) u₀') := mem_dom.mpr ⟨e₀, ZFSet.mem_insert _ _⟩
      have hpt1 := ((S'.iters n).le_iff.mp hwq₀).2.2.2.2.2.2 δ hδ0
      have hpt2 := ((S'.iters n).le_iff.mp (heq_a ▸ hwa)).2.2.2.2.2.2 δ hδa
      have hap0 : apply (insert (ZFSet.pair δ e₀) u₀') δ = e₀ :=
        apply_eq_of_mem (mem_pool.mp hins₀).fn (ZFSet.mem_insert _ _)
      rw [hap0] at hpt1
      have hew := (ZFSet.pair_mem_prod.mp ((mem_pool.mp hu_w).sub
        (pair_apply_mem (mem_pool.mp hu_w).fn hδw))).2
      have hea := (ZFSet.pair_mem_prod.mp ((mem_pool.mp hu_a).sub
        (pair_apply_mem (mem_pool.mp hu_a).fn hδa))).2
      have hwr_p := mem_pool.mpr ((mem_pool.mp hu_w).cut (S.iters n).mem)
      have hr1 := (htest_iff n b_w hb_w (restrict u_w δ) hwr_p _ hew _ he₀).mp hpt1
      have hr2 := (htest_iff n b_w hb_w (restrict u_w δ) hwr_p _ hew _ hea).mp hpt2
      have hw_pn : normElem P.one (ZFSet.pair b_w (restrict u_w δ)) ∈ PN.P :=
        mem_normDom.mpr ⟨_, hle_r0.mem_left, rfl⟩
      refine ⟨apply u_w δ, hew,
        (sub_iff (nice_name (L n).top (apply_mem_codomain (L n).indexes.1 hew))
          (nice_name (L n).top (apply_mem_codomain (L n).indexes.1 hea)) hw_pn).mpr
          fun H hH hwH ↦ ((L n).row_iff hw_pn hew hea).mp hr2 H hH hwH,
        (sub_iff (nice_name (L n).top (apply_mem_codomain (L n).indexes.1 hew))
          (nice_name (L n).top hτ₀_nice) hw_pn).mpr fun H hH hwH ↦ by
            rw [← hξ₀_eq]; exact ((L n).row_iff hw_pn hew he₀).mp hr1 H hH hwH⟩
    exact ⟨ZFSet.pair b_w (restrict u_w δ),
      ZFSet.mem_sep.mpr ⟨hle_r0.mem_left, a, ha𝒜, b_a, u_a, heq_a, hle_a, hsub_cond⟩, hle_r0⟩
  obtain ⟨r, hrG, hrE⟩ := hG₁.meets_dense E_m hEm_m hEm_den
  obtain ⟨_, a, ha𝒜, b, u, heq_a, hle_a, hsub_a⟩ := ZFSet.mem_sep.mp hrE
  have haG : ZFSet.pair b (restrict u δ) ∈ G₁ := hG₁.upward hrG hle_a.mem_right hle_a
  refine ⟨a, ha𝒜, b, u, heq_a, haG, fun hδu ↦ ?_⟩
  obtain ⟨e_w, hew, hf1, hf2⟩ := hsub_a hδu
  have hea := (ZFSet.pair_mem_prod.mp ((mem_pool.mp (ZFSet.pair_mem_prod.mp
    (heq_a.symm ▸ h𝒜_max.1.1 ha𝒜)).2).sub (pair_apply_mem (mem_pool.mp (ZFSet.pair_mem_prod.mp
    (heq_a.symm ▸ h𝒜_max.1.1 ha𝒜)).2).fn hδu))).2
  have hr_pn : normElem P.one r ∈ PN.P := mem_normDom.mpr ⟨r, hG₁.subset hrG, rfl⟩
  have hsub1 : val (normFilter P G₁) (apply (X n) e_w) ⊆
      val (normFilter P G₁) (apply (X n) (apply u δ)) :=
    (sub_iff (nice_name (L n).top (apply_mem_codomain (L n).indexes.1 hew))
      (nice_name (L n).top (apply_mem_codomain (L n).indexes.1 hea)) hr_pn).mp hf1
      (normFilter P G₁) hGn ⟨r, hrG, rfl⟩
  have hsub2 : val (normFilter P G₁) (apply (X n) e_w) ⊆ T_bad := by
    rw [← hτ₀_Tbad]
    exact (sub_iff (nice_name (L n).top (apply_mem_codomain (L n).indexes.1 hew))
      (nice_name (L n).top hτ₀_nice) hr_pn).mp hf2 (normFilter P G₁) hGn ⟨r, hrG, rfl⟩
  obtain ⟨ηw, hηw, ξw, hξw, hw_eq⟩ := ZFSet.mem_prod.mp hew
  have hTwP : val (normFilter P G₁) (apply (X n) e_w) ∈ F₁.poset.P := by
    have h := ((L n).tree hGn hηw hξw).1; rwa [← hw_eq] at h
  obtain ⟨ηa, hηa, ξa, hξa, ha_eq⟩ := ZFSet.mem_prod.mp hea
  have hTaP : val (normFilter P G₁) (apply (X n) (apply u δ)) ∈ F₁.poset.P := by
    have h := ((L n).tree hGn hηa hξa).1; rwa [← ha_eq] at h
  exact ⟨val (normFilter P G₁) (apply (X n) e_w), hTwP,
    F₁.le_iff.mpr ⟨hTwP, hT_bad, hsub2⟩,
    F₁.le_iff.mpr ⟨hTwP, hTaP, hsub1⟩⟩

/-! ### 2. `fan_winning_tree_hit`, `coupleFanFilter_isElemGeneric`, `G₀'_elem_eq_couple_fan` -/

/-- Helper: `HasEval` for a slice code `C_q = { u ∈ codeBase | (q, u) ∈ G_eval }`
and its trace onto `tuples W₀ c.X (zfNat n)`. -/
private theorem slice_code_trace {W₀ : Set ZFSet.{u}} [TransitiveModel W₀]
    {X C_q A_q : ZFSet.{u}} {n : ℕ}
    (hX : X ∈ W₀) (hXsub : X ⊆ cantorRealsIn W₀)
    (hEv : HasEval W₀ (cantorRealsIn W₀) (zfNat n) C_q A_q) :
    HasEval W₀ X (zfNat n) C_q (A_q ∩ tuples W₀ X (zfNat n)) :=
  hasEval_trace hX hXsub hEv

/-- Helper: if `T_bad ∈ F.poset.P` and `T_a ∈ F.poset.P` are compatible, there is a
common lower bound `T' ∈ F.poset.P` with `T' ≤ T_bad` and `T' ⊆ T_a`. -/
theorem compat_witness_sub {W : Set ZFSet.{u}} [TransitiveModel W]
    {F : CaptureFan.System W} {T_bad T_a : ZFSet.{u}}
    (hc : F.poset.Compat T_bad T_a) :
    ∃ T' ∈ F.poset.P, F.poset.Le T' T_bad ∧ T' ⊆ T_a := by
  obtain ⟨T', hT', h1, h2⟩ := hc
  exact ⟨T', hT', h1, (F.le_iff.mp h2).2.2⟩

/-- Countable union of non-positive sets (indexed by a countable `I ∈ W`) is
non-positive in `W`. -/
theorem not_positive_bex_ff {W : Set ZFSet.{u}} [TransitiveModel W]
    {X m I : ZFSet.{u}} {Q : ZFSet.{u} → ZFSet.{u} → Prop}
    (hXm : X ∈ W) (hmω : m ∈ ZFSet.omega.{u}) (hIm : I ∈ W) (hIc : IsCountableIn W I)
    (hQd : Definable2 W Q)
    (hnp : ∀ i ∈ I, ¬ Positive W X m (ZFSet.sep (Q i) (tuples W X m))) :
    ¬ Positive W X m (ZFSet.sep (fun t ↦ ∃ i ∈ I, Q i t) (tuples W X m)) := by
  intro hpos
  let R (i D : ZFSet.{u}) : Prop :=
    IsCountableIn W D ∧ ∀ t ∈ tuples W X m, Distinct m t →
      CaptureVertices.Avoids m t D → ¬ Q i t
  have hRd : Definable2 W R := by
    have hmW : m ∈ W := TransitiveModel.trans (M := W) omega_mem hmω
    have _ := hXm; have _ := tuples_mem X hXm m hmW; have _ := hmW
    unfold R; zfdef [hQd, definable1_isCountableIn, definable_distinct, definable_avoids]
  have htot : ∀ i ∈ I, ∃ D ∈ powersetIn W X, R i D := fun i hi ↦ by
    have hni := hnp i hi
    unfold Positive at hni; push Not at hni
    obtain ⟨D, hDm, hDX, hDc, hno⟩ := hni
    exact ⟨D, (mem_powersetIn hXm).mpr ⟨hDm, hDX⟩, hDc, fun t ht htd hta hq ↦
      hno t ht htd hta (ZFSet.mem_sep.mpr ⟨ht, hq⟩)⟩
  obtain ⟨f, hfm, hff, hfr⟩ := exists_selector_of_definable hIm (powersetIn_mem hXm) hRd htot
  let D := ZFSet.sUnion (ran f)
  have hDm : D ∈ W := sUnion_mem (ran_mem hfm)
  have hDX : D ⊆ X := fun x hx ↦ by
    obtain ⟨d, hd, hxd⟩ := ZFSet.mem_sUnion.mp hx
    obtain ⟨i, hi⟩ := mem_ran.mp hd
    have hiI := (ZFSet.pair_mem_prod.mp (hff.1 hi)).1
    have heq := apply_eq_of_mem (isFunction_of_isFunc hff) hi
    exact ((mem_powersetIn hXm).mp (heq ▸ apply_mem_codomain hff hiI)).2 hxd
  have hDc : IsCountableIn W D := by
    refine isCountableIn_sUnion_of_isCountableIn (ran_mem hfm) ?_ fun d hd ↦ ?_
    · obtain ⟨inj, hinjM, hinjF, hinjI⟩ := hIc
      exact hasInjectionIn_trans (ran_mem hfm) hIm omega_mem
        (hasInjectionIn_of_surjection_in_M (ran_mem hfm) hIm hfm
          ⟨fun p hp ↦ by
              obtain ⟨i, d, rfl⟩ := (isFunction_of_isFunc hff).1 p hp
              exact ZFSet.pair_mem_prod.mpr
                ⟨(ZFSet.pair_mem_prod.mp (hff.1 hp)).1, mem_ran.mpr ⟨i, hp⟩⟩, hff.2⟩
          fun d hd ↦ let ⟨i, hi⟩ := mem_ran.mp hd
            ⟨i, (ZFSet.pair_mem_prod.mp (hff.1 hi)).1, hi⟩)
        ⟨inj, hinjM, hinjF, hinjI⟩
    · obtain ⟨i, hi⟩ := mem_ran.mp hd
      have hiI := (ZFSet.pair_mem_prod.mp (hff.1 hi)).1
      exact (apply_eq_of_mem (isFunction_of_isFunc hff) hi) ▸ (hfr i hiI).1
  obtain ⟨t, ht, htd, hta, hmem⟩ := hpos D hDm hDX hDc
  obtain ⟨_, i, hi, hqi⟩ := ZFSet.mem_sep.mp hmem
  exact (hfr i hi).2 t ht htd (fun j hj hjm ↦
    hta j hj (ZFSet.mem_sUnion.mpr ⟨apply f i,
      mem_ran.mpr ⟨i, pair_apply_mem (isFunction_of_isFunc hff) (dom_eq_of_isFunc hff ▸ hi)⟩,
      hjm⟩)) hqi

/-- Graph predicate for pulling a `normPoset P`-name back to a `P`-name by
replacing `∅` with `P.one` and `{p}` with `p`. -/
private def IsUnnormGraph {M : Set ZFSet.{u}} [TransitiveModel M]
    (P : ForcingPoset M) (F : ZFSet.{u}) : Prop :=
  IsFunction F ∧ (∀ x ∈ dom F, ∀ σ ∈ dom x, σ ∈ dom F) ∧
  (∀ x ∈ dom F, ∀ z, z ∈ apply F x ↔
    ∃ σ q, ZFSet.pair σ q ∈ x ∧
      ((q = ∅ ∧ z = ZFSet.pair (apply F σ) P.one) ∨
       (q ≠ ∅ ∧ ∃ p ∈ q, z = ZFSet.pair (apply F σ) p)))

private theorem unnormGraph_agree {M : Set ZFSet.{u}} [TransitiveModel M]
    (P : ForcingPoset M) {F₁ F₂ : ZFSet.{u}}
    (h₁ : IsUnnormGraph P F₁) (h₂ : IsUnnormGraph P F₂)
    {x : ZFSet.{u}} (hx₁ : x ∈ dom F₁) (hx₂ : x ∈ dom F₂) :
    apply F₁ x = apply F₂ x := by
  induction hr : x.rank using WellFoundedLT.induction generalizing x with
  | ind α ih =>
    refine ZFSet.ext fun z ↦ (h₁.2.2 x hx₁ z).trans ((exists_congr fun σ ↦ exists_congr fun q ↦
      and_congr_right fun hσq ↦ by
        have hσd := mem_dom.mpr ⟨q, hσq⟩
        rw [ih σ.rank (hr ▸ rank_lt_of_mem_dom hσd) (h₁.2.1 x hx₁ σ hσd)
          (h₂.2.1 x hx₂ σ hσd) rfl]).trans
      (h₂.2.2 x hx₂ z).symm)

private theorem unnormGraph_isName_val {M : CTM.{u}}
    (P : ForcingPoset M.carrier) {F : ZFSet.{u}} (hF : IsUnnormGraph P F)
    {x : ZFSet.{u}} (hx : x ∈ dom F) (hxn : IsName (normPoset P).P x) :
    IsName P.P (apply F x) ∧
      ∀ G, IsGeneric P G → val G (apply F x) = val (normFilter P G) x := by
  induction hr : x.rank using WellFoundedLT.induction generalizing x with
  | ind α ih =>
    have hstep : ∀ σ q, ZFSet.pair σ q ∈ x →
        IsName P.P (apply F σ) ∧
        (∀ G, IsGeneric P G → val G (apply F σ) = val (normFilter P G) σ) ∧
        IsName (normPoset P).P σ ∧ q ∈ (normPoset P).P := fun σ q hσq ↦ by
      have hσd := mem_dom.mpr ⟨q, hσq⟩
      obtain ⟨hσn, hqp⟩ := hxn.of_pair_mem hσq
      have hrec := ih σ.rank (hr ▸ rank_lt_of_mem_dom hσd) (hF.2.1 x hx σ hσd) hσn rfl
      exact ⟨hrec.1, hrec.2, hσn, hqp⟩
    refine ⟨isName_iff.mpr fun z hz ↦ ?_, fun G hG ↦ ZFSet.ext fun y ↦ ?_⟩
    · obtain ⟨σ, q, hσq, hc⟩ := (hF.2.2 x hx z).mp hz
      obtain ⟨hσn', _, _, hqp⟩ := hstep σ q hσq
      rcases hc with ⟨_, rfl⟩ | ⟨hne, p, hp, rfl⟩
      · exact ⟨_, _, rfl, P.one_mem_P, hσn'⟩
      · obtain ⟨p', hp', rfl⟩ := mem_normDom.mp hqp
        unfold normElem at hne hp
        by_cases h1 : p' = P.one
        · simp [h1] at hne
        · simp only [h1, ite_false, ZFSet.mem_singleton] at hp
          exact ⟨_, _, rfl, hp ▸ hp', hσn'⟩
    · constructor
      · intro hy
        obtain ⟨ρ, p, hρp, hpG, rfl⟩ := mem_val.mp hy
        obtain ⟨σ, q, hσq, hc⟩ := (hF.2.2 x hx _).mp hρp
        obtain ⟨_, hvσ, _, hqp⟩ := hstep σ q hσq
        rcases hc with ⟨rfl, he⟩ | ⟨hne, p', hp', he⟩
        · exact mem_val.mpr ⟨σ, ∅, hσq, normPoset_one P ▸ (normFilter_generic hG).one_mem,
            by rw [(ZFSet.pair_inj.mp he).1, hvσ G hG]⟩
        · obtain ⟨p₀, _, hqp_eq⟩ := mem_normDom.mp hqp
          unfold normElem at hqp_eq
          by_cases h1 : p₀ = P.one
          · simp only [h1, ite_true] at hqp_eq; exact (hne hqp_eq).elim
          · simp only [h1, ite_false] at hqp_eq
            subst hqp_eq
            rw [ZFSet.mem_singleton] at hp'
            have hp_eq : p = p₀ := (ZFSet.pair_inj.mp he).2.trans hp'
            exact mem_val.mpr ⟨σ, {p₀}, hσq,
              ⟨p₀, hp_eq ▸ hpG, by unfold normElem; simp [h1]⟩,
              by rw [(ZFSet.pair_inj.mp he).1, hvσ G hG]⟩
      · intro hy
        obtain ⟨σ, q, hσq, hqG, rfl⟩ := mem_val.mp hy
        obtain ⟨_, hvσ, _, _⟩ := hstep σ q hσq
        by_cases h0 : q = ∅
        · exact mem_val.mpr ⟨apply F σ, P.one,
            (hF.2.2 x hx _).mpr ⟨σ, q, hσq, .inl ⟨h0, rfl⟩⟩, hG.one_mem, hvσ G hG⟩
        · obtain ⟨p, hpG, hqp_eq⟩ := hqG
          unfold normElem at hqp_eq
          by_cases h1 : p = P.one
          · simp only [h1, ite_true] at hqp_eq; exact (h0 hqp_eq).elim
          · simp only [h1, ite_false] at hqp_eq
            subst hqp_eq
            exact mem_val.mpr ⟨apply F σ, p,
              (hF.2.2 x hx _).mpr ⟨σ, {p}, hσq,
                .inr ⟨h0, p, ZFSet.mem_singleton.mpr rfl, rfl⟩⟩, hpG, hvσ G hG⟩

set_option linter.longDeclaration false in
/-- Every `normPoset P`-name `τ ∈ N` (`N ≺ H(θ)^M`) has a `P`-name `u ∈ N`
with `val G u = val (normFilter P G) τ` for every `M`-generic `G`. -/
theorem exists_unnormName_in_N_ff {M : CTM.{u}} {P : ForcingPoset M.carrier}
    {θ N τ : ZFSet.{u}} (hθM : θ ∈ M.carrier) (hθReg : IsRegularCardinalIn M.carrier θ)
    (hωθ : ZFSet.omega.{u} ∈ θ) (hEl : IsElemSubmodel (heredCardLtIn M.carrier θ) N)
    (h1N : P.one ∈ N) (h0N : (∅ : ZFSet.{u}) ∈ N)
    (hτN : τ ∈ N) (hτn : IsName (normPoset P).P τ) :
    ∃ u ∈ N, IsName P.P u ∧
      ∀ G, IsGeneric P G → val G u = val (normFilter P G) τ := by
  have h1M : P.one ∈ M.carrier := TransitiveModel.trans P.P_mem P.one_mem_P
  have hH := heredCardLtIn_isTransitive hθM hθReg.1
  have hdef_G : Definable1 M.carrier (IsUnnormGraph P) := by
    have _ := h1M; have _ := empty_mem M.carrier
    have hdm : ∀ {a f : ZFSet.{u}}, f ∈ M.carrier →
        ((∃ b ∈ M.carrier, ZFSet.pair a b ∈ f) ↔ a ∈ dom f) := fun {a f} hf ↦ by
      rw [mem_dom]
      exact ⟨fun ⟨b, _, hb⟩ ↦ ⟨b, hb⟩,
        fun ⟨b, hb⟩ ↦ ⟨b, TransitiveModel.trans (ran_mem hf) (mem_ran.mpr ⟨a, hb⟩), hb⟩⟩
    have hfn_d : Definable1 M.carrier IsFunction := by
      have h : Definable1 M.carrier fun G ↦
          (∀ p ∈ G, ∃ a ∈ M.carrier, ∃ b ∈ M.carrier, p = ZFSet.pair a b) ∧
          (∀ a ∈ M.carrier, ∀ b₁ ∈ M.carrier, ∀ b₂ ∈ M.carrier,
            ZFSet.pair a b₁ ∈ G → ZFSet.pair a b₂ ∈ G → b₁ = b₂) := by zfdef
      exact h.of_iff fun ρ hρ ↦ by
        unfold IsFunction
        refine and_congr (forall₂_congr fun p hp ↦ ?_) ?_
        · exact ⟨fun ⟨a, _, b, _, hab⟩ ↦ ⟨a, b, hab⟩, fun ⟨a, b, hab⟩ ↦
            have hab' := hab ▸ TransitiveModel.trans (hρ 0) hp
            ⟨a, TransitiveModel.trans (TransitiveModel.trans hab' (ZFSet.mem_pair.mpr (.inl rfl)))
              (ZFSet.mem_singleton.mpr rfl),
             b, TransitiveModel.trans (TransitiveModel.trans hab' (ZFSet.mem_pair.mpr (.inr rfl)))
              (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)), hab⟩⟩
        · exact ⟨fun hh a b₁ b₂ h1 h2 ↦
              have ha := TransitiveModel.trans (TransitiveModel.trans (TransitiveModel.trans
                (hρ 0) h1) (ZFSet.mem_pair.mpr (.inl rfl))) (ZFSet.mem_singleton.mpr rfl)
              have hb1 := TransitiveModel.trans (TransitiveModel.trans (TransitiveModel.trans
                (hρ 0) h1) (ZFSet.mem_pair.mpr (.inr rfl)))
                (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl))
              have hb2 := TransitiveModel.trans (TransitiveModel.trans (TransitiveModel.trans
                (hρ 0) h2) (ZFSet.mem_pair.mpr (.inr rfl)))
                (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl))
              hh a ha b₁ hb1 b₂ hb2 h1 h2,
            fun hh a _ b₁ _ b₂ _ h1 h2 ↦ hh a b₁ b₂ h1 h2⟩
    have hcl_d : Definable1 M.carrier fun G ↦ ∀ x ∈ dom G, ∀ σ ∈ dom x, σ ∈ dom G := by
      have h : Definable1 M.carrier fun G ↦
          ∀ x ∈ M.carrier, (∃ y ∈ M.carrier, ZFSet.pair x y ∈ G) →
            ∀ σ ∈ M.carrier, (∃ A ∈ M.carrier, ZFSet.pair σ A ∈ x) →
              ∃ u ∈ M.carrier, ZFSet.pair σ u ∈ G := by zfdef
      exact h.of_iff fun ρ hρ ↦
        ⟨fun hh x hx σ hσ ↦ (hdm (hρ 0)).mp (hh x (TransitiveModel.trans (dom_mem (hρ 0)) hx)
            ((hdm (hρ 0)).mpr hx) σ (TransitiveModel.trans (dom_mem (TransitiveModel.trans
              (dom_mem (hρ 0)) hx)) hσ) ((hdm (TransitiveModel.trans (dom_mem (hρ 0)) hx)).mpr hσ)),
         fun hh x hxm hx σ hσm hσ ↦ (hdm (hρ 0)).mpr
            (hh x ((hdm (hρ 0)).mp hx) σ ((hdm hxm).mp hσ))⟩
    have heq_d : Definable1 M.carrier fun G ↦
        ∀ x ∈ M.carrier, ∀ ux ∈ M.carrier, ZFSet.pair x ux ∈ G →
          ∀ z ∈ M.carrier, z ∈ ux ↔
            ∃ σ ∈ M.carrier, ∃ q ∈ M.carrier, ZFSet.pair σ q ∈ x ∧
              ∃ uσ ∈ M.carrier, ZFSet.pair σ uσ ∈ G ∧
                ((q = ∅ ∧ z = ZFSet.pair uσ P.one) ∨
                 (q ≠ ∅ ∧ ∃ p ∈ q, z = ZFSet.pair uσ p)) := by zfdef
    exact (hfn_d.and (hcl_d.and heq_d)).of_iff fun ρ hρ ↦
      and_congr_right fun hfn ↦ and_congr_right fun hcl ↦ by
        constructor
        · intro hall x hx z
          have hxm := TransitiveModel.trans (dom_mem (hρ 0)) hx
          have huxm := apply_mem (hρ 0) hxm
          by_cases hzm : z ∈ M.carrier
          · rw [hall x hxm (apply (ρ 0) x) huxm (pair_apply_mem hfn hx) z hzm]
            exact ⟨fun ⟨σ, _, q, _, hσq, uσ, _, hσu, hc⟩ ↦
                ⟨σ, q, hσq, by rw [apply_eq_of_mem hfn hσu]; exact hc⟩,
              fun ⟨σ, q, hσq, hc⟩ ↦
                have hσd := mem_dom.mpr ⟨q, hσq⟩
                have hσm := TransitiveModel.trans (dom_mem hxm) hσd
                ⟨σ, hσm, q, TransitiveModel.trans (ran_mem hxm) (mem_ran.mpr ⟨σ, hσq⟩), hσq,
                 apply (ρ 0) σ, apply_mem (hρ 0) hσm, pair_apply_mem hfn (hcl x hx σ hσd), hc⟩⟩
          · exact ⟨fun h ↦ (hzm (TransitiveModel.trans huxm h)).elim, fun ⟨σ, q, hσq, hc⟩ ↦ by
              have hσd := mem_dom.mpr ⟨q, hσq⟩
              have hσm := TransitiveModel.trans (dom_mem hxm) hσd
              have hqm := TransitiveModel.trans (ran_mem hxm) (mem_ran.mpr ⟨σ, hσq⟩)
              rcases hc with ⟨_, rfl⟩ | ⟨_, p, hp, rfl⟩
              · exact (hzm (pair_mem (apply_mem (hρ 0) hσm) h1M)).elim
              · exact (hzm (pair_mem (apply_mem (hρ 0) hσm) (TransitiveModel.trans hqm hp))).elim⟩
        · intro hall x hxm ux huxm hxu z _
          have hx := mem_dom.mpr ⟨ux, hxu⟩
          rw [← apply_eq_of_mem hfn hxu, hall x hx z]
          exact ⟨fun ⟨σ, q, hσq, hc⟩ ↦
              have hσd := mem_dom.mpr ⟨q, hσq⟩
              have hσm := TransitiveModel.trans (dom_mem hxm) hσd
              ⟨σ, hσm, q, TransitiveModel.trans (ran_mem hxm) (mem_ran.mpr ⟨σ, hσq⟩), hσq,
               apply (ρ 0) σ, apply_mem (hρ 0) hσm, pair_apply_mem hfn (hcl x hx σ hσd), hc⟩,
            fun ⟨σ, _, q, _, hσq, uσ, _, hσu, hc⟩ ↦
              ⟨σ, q, hσq, by rw [apply_eq_of_mem hfn hσu]; exact hc⟩⟩
  have hEx_M : ∀ x ∈ M.carrier, ∃ F ∈ M.carrier, IsUnnormGraph P F ∧ x ∈ dom F := by
    intro x hxM
    induction hr : x.rank using WellFoundedLT.induction generalizing x with
    | ind α ih =>
      have hPD : Definable2 M.carrier fun σ G ↦ IsUnnormGraph P G ∧ σ ∈ dom G := by
        have hd : Definable2 M.carrier fun σ G ↦
            IsUnnormGraph P G ∧ ∃ u ∈ M.carrier, ZFSet.pair σ u ∈ G := by zfdef [hdef_G]
        exact hd.of_iff fun ρ hρ ↦ and_congr_right fun _ ↦
          ⟨fun ⟨u, _, hu⟩ ↦ mem_dom.mpr ⟨u, hu⟩,
           fun h ↦ let ⟨u, hu⟩ := mem_dom.mp h
             ⟨u, TransitiveModel.trans (ran_mem (hρ 1)) (mem_ran.mpr ⟨ρ 0, hu⟩), hu⟩⟩
      obtain ⟨B, hBM, hB⟩ := collection_of_definable hPD (dom_mem hxM) fun σ hσ ↦
        ih σ.rank (hr ▸ rank_lt_of_mem_dom hσ) σ (TransitiveModel.trans (dom_mem hxM) hσ) rfl
      let B' := ZFSet.sep (IsUnnormGraph P) B
      let F₀ := ZFSet.sUnion B'
      have hB'M : B' ∈ M.carrier := sep_mem_of_definable hdef_G hBM
      have hF₀M : F₀ ∈ M.carrier := sUnion_mem hB'M
      have hF₀fn : IsFunction F₀ :=
        ⟨fun p hp ↦ let ⟨G, hG, hpG⟩ := ZFSet.mem_sUnion.mp hp
            (ZFSet.mem_sep.mp hG).2.1.1 p hpG,
         fun a b₁ b₂ h1 h2 ↦ by
            obtain ⟨G₁, hG₁, hp₁⟩ := ZFSet.mem_sUnion.mp h1
            obtain ⟨G₂, hG₂, hp₂⟩ := ZFSet.mem_sUnion.mp h2
            rw [← apply_eq_of_mem (ZFSet.mem_sep.mp hG₁).2.1 hp₁,
                ← apply_eq_of_mem (ZFSet.mem_sep.mp hG₂).2.1 hp₂,
                unnormGraph_agree P (ZFSet.mem_sep.mp hG₁).2 (ZFSet.mem_sep.mp hG₂).2
                  (mem_dom.mpr ⟨b₁, hp₁⟩) (mem_dom.mpr ⟨b₂, hp₂⟩)]⟩
      have hF₀_cl : ∀ a ∈ dom F₀, ∀ σ ∈ dom a, σ ∈ dom F₀ := fun a ha σ hσ ↦ by
        obtain ⟨b, hb⟩ := mem_dom.mp ha
        obtain ⟨G, hG, hbG⟩ := ZFSet.mem_sUnion.mp hb
        obtain ⟨c, hc⟩ := mem_dom.mp ((ZFSet.mem_sep.mp hG).2.2.1 a (mem_dom.mpr ⟨b, hbG⟩) σ hσ)
        exact mem_dom.mpr ⟨c, ZFSet.mem_sUnion.mpr ⟨G, hG, hc⟩⟩
      have hF₀_app : ∀ a ∈ dom F₀, ∀ G ∈ B', a ∈ dom G → apply F₀ a = apply G a :=
        fun a ha G hG haG ↦ by
          obtain ⟨b, hb⟩ := mem_dom.mp ha
          obtain ⟨G', hG', hbG'⟩ := ZFSet.mem_sUnion.mp hb
          rw [apply_eq_of_mem hF₀fn hb, ← apply_eq_of_mem (ZFSet.mem_sep.mp hG').2.1 hbG',
            unnormGraph_agree P (ZFSet.mem_sep.mp hG').2 (ZFSet.mem_sep.mp hG).2
              (mem_dom.mpr ⟨b, hbG'⟩) haG]
      have hF₀_eq : ∀ a ∈ dom F₀, ∀ z, z ∈ apply F₀ a ↔
          ∃ σ q, ZFSet.pair σ q ∈ a ∧
            ((q = ∅ ∧ z = ZFSet.pair (apply F₀ σ) P.one) ∨
             (q ≠ ∅ ∧ ∃ p ∈ q, z = ZFSet.pair (apply F₀ σ) p)) := fun a ha z ↦ by
        obtain ⟨b, hb⟩ := mem_dom.mp ha
        obtain ⟨G, hG, hbG⟩ := ZFSet.mem_sUnion.mp hb
        have haG := mem_dom.mpr ⟨b, hbG⟩
        rw [hF₀_app a ha G hG haG, (ZFSet.mem_sep.mp hG).2.2.2 a haG z]
        exact exists_congr fun σ ↦ exists_congr fun q ↦ and_congr_right fun hσq ↦ by
          have hσd := mem_dom.mpr ⟨q, hσq⟩
          rw [hF₀_app σ (hF₀_cl a ha σ hσd) G hG ((ZFSet.mem_sep.mp hG).2.2.1 a haG σ hσd)]
      by_cases hxF : x ∈ dom F₀
      · exact ⟨F₀, hF₀M, ⟨hF₀fn, hF₀_cl, hF₀_eq⟩, hxF⟩
      · have hdom_x : ∀ σ ∈ dom x, σ ∈ dom F₀ := fun σ hσ ↦ by
          obtain ⟨G, hGB, hGa, hσG⟩ := hB σ hσ
          obtain ⟨c, hc⟩ := mem_dom.mp hσG
          exact mem_dom.mpr ⟨c, ZFSet.mem_sUnion.mpr ⟨G, ZFSet.mem_sep.mpr ⟨hGB, hGa⟩, hc⟩⟩
        let ux := ZFSet.sep (fun z ↦ ∃ σ ∈ dom x, ∃ q ∈ ran x, ZFSet.pair σ q ∈ x ∧
          ((q = ∅ ∧ z = ZFSet.pair (apply F₀ σ) P.one) ∨
           (q ≠ ∅ ∧ ∃ p ∈ q, z = ZFSet.pair (apply F₀ σ) p)))
          (ZFSet.prod (ran F₀) (insert P.one (ZFSet.sUnion (ran x))))
        have huxM : ux ∈ M.carrier := sep_mem_of_definable (by
          have _ := dom_mem hxM; have _ := ran_mem hxM
          have _ := hF₀M; have _ := empty_mem M.carrier
          zfdef [def_app, app_mem])
          (prod_mem (ran_mem hF₀M) (insert_mem h1M (sUnion_mem (ran_mem hxM))))
        have hFn' : IsFunction (insert (ZFSet.pair x ux) F₀) :=
          ⟨fun p hp ↦ by
              rcases ZFSet.mem_insert_iff.mp hp with rfl | hp'
              · exact ⟨x, ux, rfl⟩
              · exact hF₀fn.1 p hp',
           fun a' b₁ b₂ h1 h2 ↦ by
              rcases ZFSet.mem_insert_iff.mp h1 with e1 | h1' <;>
              rcases ZFSet.mem_insert_iff.mp h2 with e2 | h2'
              · exact (ZFSet.pair_inj.mp e1).2.trans (ZFSet.pair_inj.mp e2).2.symm
              · exact (hxF ((ZFSet.pair_inj.mp e1).1 ▸ mem_dom.mpr ⟨b₂, h2'⟩)).elim
              · exact (hxF ((ZFSet.pair_inj.mp e2).1 ▸ mem_dom.mpr ⟨b₁, h1'⟩)).elim
              · exact hF₀fn.2 a' b₁ b₂ h1' h2'⟩
        have hap_old : ∀ σ ∈ dom F₀, apply (insert (ZFSet.pair x ux) F₀) σ = apply F₀ σ :=
          fun σ hσ ↦ apply_eq_of_mem hFn' (ZFSet.mem_insert_of_mem _ (pair_apply_mem hF₀fn hσ))
        refine ⟨insert (ZFSet.pair x ux) F₀, insert_mem (pair_mem hxM huxM) hF₀M,
          ⟨hFn', fun a ha σ hσ ↦ by
              obtain ⟨b, hb⟩ := mem_dom.mp ha
              rcases ZFSet.mem_insert_iff.mp hb with he | hb'
              · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp he
                obtain ⟨c, hc⟩ := mem_dom.mp (hdom_x σ hσ)
                exact mem_dom.mpr ⟨c, ZFSet.mem_insert_of_mem _ hc⟩
              · obtain ⟨c, hc⟩ := mem_dom.mp (hF₀_cl a (mem_dom.mpr ⟨b, hb'⟩) σ hσ)
                exact mem_dom.mpr ⟨c, ZFSet.mem_insert_of_mem _ hc⟩,
           fun a ha z ↦ by
              obtain ⟨b, hb⟩ := mem_dom.mp ha
              rcases ZFSet.mem_insert_iff.mp hb with he | hb'
              · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
                rw [apply_eq_of_mem hFn' (ZFSet.mem_insert_iff.mpr (.inl rfl)), ZFSet.mem_sep]
                constructor
                · rintro ⟨_, σ, hσd, q, _, hσq, hc⟩
                  exact ⟨σ, q, hσq, by rw [hap_old σ (hdom_x σ hσd)]; exact hc⟩
                · rintro ⟨σ, q, hσq, hc⟩
                  have hσd := mem_dom.mpr ⟨q, hσq⟩
                  have hqr := mem_ran.mpr ⟨σ, hσq⟩
                  rw [hap_old σ (hdom_x σ hσd)] at hc
                  rcases hc with ⟨h0, rfl⟩ | ⟨hne, p, hp, rfl⟩
                  · exact ⟨ZFSet.pair_mem_prod.mpr
                      ⟨mem_ran.mpr ⟨σ, pair_apply_mem hF₀fn (hdom_x σ hσd)⟩, ZFSet.mem_insert _ _⟩,
                      σ, hσd, q, hqr, hσq, .inl ⟨h0, rfl⟩⟩
                  · exact ⟨ZFSet.pair_mem_prod.mpr
                      ⟨mem_ran.mpr ⟨σ, pair_apply_mem hF₀fn (hdom_x σ hσd)⟩,
                        ZFSet.mem_insert_of_mem _ (ZFSet.mem_sUnion.mpr ⟨q, hqr, hp⟩)⟩,
                      σ, hσd, q, hqr, hσq, .inr ⟨hne, p, hp, rfl⟩⟩
              · have haF := mem_dom.mpr ⟨b, hb'⟩
                rw [apply_eq_of_mem hFn' (ZFSet.mem_insert_of_mem _ hb'),
                  ← apply_eq_of_mem hF₀fn hb', hF₀_eq a haF z]
                exact exists_congr fun σ ↦ exists_congr fun q ↦ and_congr_right fun hσq ↦ by
                  rw [hap_old σ (hF₀_cl a haF σ (mem_dom.mpr ⟨q, hσq⟩))]⟩,
          mem_dom.mpr ⟨ux, ZFSet.mem_insert_iff.mpr (.inl rfl)⟩⟩
  have hτH := hEl.1 hτN
  obtain ⟨G, hGm, hGua, hτG⟩ := hEx_M τ ((mem_heredCardLtIn hθM hθReg.1).mp hτH).1
  have htcH : tc {τ} ∈ heredCardLtIn M.carrier θ :=
    tc_mem_heredCardLtIn hθM hθReg.1 (singleton_mem_heredCardLtIn hθM hθReg hωθ hτH)
  have htc_m : tc {τ} ∈ M.carrier := ((mem_heredCardLtIn hθM hθReg.1).mp htcH).1
  have hτ_tc : τ ∈ tc {τ} := subset_tc {τ} (ZFSet.mem_singleton.mpr rfl)
  -- Restrict `G` to `tc {τ}` and bound `apply G x ∈ heredCardLtIn M θ` on `(normPoset P)`-names.
  have hval_H : ∀ x ∈ tc {τ}, x ∈ dom G → IsName (normPoset P).P x →
      apply G x ∈ heredCardLtIn M.carrier θ := by
    have hmem_tc_fst : ∀ {a x σ q : ZFSet.{u}}, x ∈ tc a → ZFSet.pair σ q ∈ x → σ ∈ tc a := by
      intro a x σ q hx hσq
      have h1 := isTransitive_tc a x hx hσq
      have h2 := isTransitive_tc a _ h1 (ZFSet.mem_pair.mpr (.inl rfl))
      exact isTransitive_tc a _ h2 (ZFSet.mem_singleton.mpr rfl)
    have hmem_tc_snd : ∀ {a x σ q : ZFSet.{u}}, x ∈ tc a → ZFSet.pair σ q ∈ x → q ∈ tc a := by
      intro a x σ q hx hσq
      have h1 := isTransitive_tc a x hx hσq
      have h2 := isTransitive_tc a _ h1 (ZFSet.mem_pair.mpr (.inr rfl))
      exact isTransitive_tc a _ h2 (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl))
    intro x hx hxd hxn
    induction hr : x.rank using WellFoundedLT.induction generalizing x with
    | ind α ih =>
      have hxH := hH _ htcH hx
      have hxM := ((mem_heredCardLtIn hθM hθReg.1).mp hxH).1
      have hsub_u : ∀ z ∈ apply G x, z ∈ heredCardLtIn M.carrier θ := by
        intro z hz
        obtain ⟨σ, q, hσq, hc⟩ := (hGua.2.2 x hxd z).mp hz
        have hσd := mem_dom.mpr ⟨q, hσq⟩
        have hσn : IsName (normPoset P).P σ := (hxn.of_pair_mem hσq).1
        have hσH := ih σ.rank (hr ▸ rank_lt_of_mem_dom hσd) σ (hmem_tc_fst hx hσq)
          (hGua.2.1 x hxd σ hσd) hσn rfl
        rcases hc with ⟨_, rfl⟩ | ⟨_, p, hp, rfl⟩
        · exact pair_mem_heredCardLtIn hθM hθReg hωθ hσH (hEl.1 h1N)
        · exact pair_mem_heredCardLtIn hθM hθReg hωθ hσH
            (hH _ (hH _ htcH (hmem_tc_snd hx hσq)) hp)
      have hlt_x : ∃ κ ∈ θ, HasInjectionIn M.carrier (apply G x) κ := by
        obtain ⟨κ, hκθ, hinj_tc⟩ := ((mem_heredCardLtIn hθM hθReg.1).mp hxH).2
        have hinj : HasInjectionIn M.carrier x κ :=
          hasInjectionIn_trans hxM (tc_mem hxM) (TransitiveModel.trans hθM hκθ)
            (hasInjectionIn_of_subset hxM (subset_tc x)) hinj_tc
        let surj := ZFSet.sep (fun pr ↦ ∃ σ q, ZFSet.pair σ q ∈ x ∧
          ((q = ∅ ∧ pr = ZFSet.pair (ZFSet.pair σ q) (ZFSet.pair (apply G σ) P.one)) ∨
           (q ≠ ∅ ∧ ∃ p ∈ q, pr = ZFSet.pair (ZFSet.pair σ q) (ZFSet.pair (apply G σ) p))))
          (ZFSet.prod x (apply G x))
        have hsurjM : surj ∈ M.carrier := sep_mem_of_definable (by
          have _ := hGm; have _ := empty_mem M.carrier; have _ := h1M
          have hd : Definable1 M.carrier fun pr ↦ ∃ σ ∈ dom x, ∃ q ∈ ran x, ZFSet.pair σ q ∈ x ∧
              ((q = ∅ ∧ pr = ZFSet.pair (ZFSet.pair σ q) (ZFSet.pair (apply G σ) P.one)) ∨
               (q ≠ ∅ ∧ ∃ p ∈ q, pr = ZFSet.pair (ZFSet.pair σ q) (ZFSet.pair (apply G σ) p))) := by
            have _ := dom_mem hxM; have _ := ran_mem hxM; zfdef [def_app, app_mem]
          exact hd.of_iff fun _ _ ↦ exists_congr fun σ ↦
            ⟨fun ⟨_, q, _, hσq, hc⟩ ↦ ⟨q, hσq, hc⟩,
             fun ⟨q, hσq, hc⟩ ↦ ⟨mem_dom.mpr ⟨q, hσq⟩, q, mem_ran.mpr ⟨σ, hσq⟩, hσq, hc⟩⟩)
          (prod_mem hxM (apply_mem hGm hxM))
        have hsurjF : ZFSet.IsFunc x (apply G x) surj := ⟨ZFSet.sep_subset, fun w hw ↦ by
          obtain ⟨σ, q, rfl, hqp, hσn⟩ := isName_iff.mp hxn w hw
          by_cases h0 : q = ∅
          · have hz_in : ZFSet.pair (apply G σ) P.one ∈ apply G x :=
              (hGua.2.2 x hxd _).mpr ⟨σ, q, hw, .inl ⟨h0, rfl⟩⟩
            refine ⟨ZFSet.pair (apply G σ) P.one,
              ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hw, hz_in⟩,
                σ, q, hw, .inl ⟨h0, rfl⟩⟩, fun z' hz' ↦ ?_⟩
            obtain ⟨_, σ', q', _, hc'⟩ := ZFSet.mem_sep.mp hz'
            rcases hc' with ⟨_, he'⟩ | ⟨hne', p', _, he'⟩
            · obtain ⟨he1, he2⟩ := ZFSet.pair_inj.mp he'
              obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he1; exact he2
            · obtain ⟨he1, _⟩ := ZFSet.pair_inj.mp he'
              exact (hne' ((ZFSet.pair_inj.mp he1).2.symm.trans h0)).elim
          · obtain ⟨p, hp, hqp_eq⟩ := mem_normDom.mp hqp
            unfold normElem at hqp_eq
            by_cases h1 : p = P.one
            · simp only [h1, ite_true] at hqp_eq; exact (h0 hqp_eq).elim
            · simp only [h1, ite_false] at hqp_eq
              subst hqp_eq
              have hne_s : ({p} : ZFSet.{u}) ≠ ∅ := h0
              have hw' : ZFSet.pair σ {p} ∈ x := by simpa [normElem, h1] using hw
              have hz_in : ZFSet.pair (apply G σ) p ∈ apply G x :=
                (hGua.2.2 x hxd _).mpr ⟨σ, {p}, hw',
                  .inr ⟨hne_s, p, ZFSet.mem_singleton.mpr rfl, rfl⟩⟩
              refine ⟨ZFSet.pair (apply G σ) p,
                ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hw, hz_in⟩,
                  σ, {p}, hw', .inr ⟨hne_s, p, ZFSet.mem_singleton.mpr rfl, rfl⟩⟩,
                fun z' hz' ↦ ?_⟩
              obtain ⟨_, σ', q', _, hc'⟩ := ZFSet.mem_sep.mp hz'
              rcases hc' with ⟨h0', he'⟩ | ⟨_, p', hp', he'⟩
              · obtain ⟨he1, _⟩ := ZFSet.pair_inj.mp he'
                have hq'_eq : q' = {p} := by
                  have := (ZFSet.pair_inj.mp he1).2
                  simpa [normElem, h1] using this.symm
                exact (hne_s (hq'_eq.symm.trans h0')).elim
              · obtain ⟨he1, he2⟩ := ZFSet.pair_inj.mp he'
                have hq'_eq : q' = {p} := by
                  have := (ZFSet.pair_inj.mp he1).2
                  simpa [normElem, h1] using this.symm
                have hσ'_eq : σ' = σ := (ZFSet.pair_inj.mp he1).1.symm
                subst hσ'_eq; subst hq'_eq
                rw [ZFSet.mem_singleton.mp hp'] at he2; exact he2⟩
        have hsurjO : ∀ z ∈ apply G x, ∃ w ∈ x, ZFSet.pair w z ∈ surj := fun z hz ↦ by
          obtain ⟨σ, q, hσq, hc⟩ := (hGua.2.2 x hxd z).mp hz
          exact ⟨ZFSet.pair σ q, hσq, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hσq, hz⟩,
            σ, q, hσq, by
              rcases hc with ⟨h0, rfl⟩ | ⟨hn, p, hp, rfl⟩
              · exact .inl ⟨h0, rfl⟩
              · exact .inr ⟨hn, p, hp, rfl⟩⟩⟩
        exact ⟨κ, hκθ, hasInjectionIn_trans (apply_mem hGm hxM) hxM (TransitiveModel.trans hθM hκθ)
          (hasInjectionIn_of_surjection_in_M (apply_mem hGm hxM) hxM hsurjM hsurjF hsurjO) hinj⟩
      exact mem_heredCardLtIn_of_subset hθM hθReg hωθ (apply_mem hGm hxM) hsub_u hlt_x
  -- Reflect `(u, F)` into `N` via `elem_witness_of_HTheta`.
  let F := ZFSet.sep (fun pr ↦ ∃ x ∈ tc {τ}, ∃ u ∈ ran G,
    pr = ZFSet.pair x u ∧ ZFSet.pair x u ∈ G ∧ IsName (normPoset P).P x)
    (ZFSet.prod (tc {τ}) (ran G))
  have hF_dom : ∀ x, x ∈ dom F ↔ x ∈ tc {τ} ∧ x ∈ dom G ∧ IsName (normPoset P).P x := fun x ↦ by
    constructor
    · intro hx; obtain ⟨u, hu⟩ := mem_dom.mp hx
      obtain ⟨_, x', hx', _, _, he, hmem, hxn⟩ := ZFSet.mem_sep.mp hu
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨hx', mem_dom.mpr ⟨u, hmem⟩, hxn⟩
    · rintro ⟨hx, hxd, hxn⟩; obtain ⟨u, hu⟩ := mem_dom.mp hxd
      exact mem_dom.mpr ⟨u, ZFSet.mem_sep.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨hx, mem_ran.mpr ⟨x, hu⟩⟩, x, hx, u, mem_ran.mpr ⟨x, hu⟩,
         rfl, hu, hxn⟩⟩
  have hF_m : F ∈ M.carrier := by
    have _ := hGm; have _ := ran_mem hGm; have _ := (normPoset P).P_mem
    have hnd := definable1_isName (normPoset P).P_mem
    exact sep_mem_of_definable (by zfdef [hnd]) (prod_mem htc_m (ran_mem hGm))
  have hFf : IsFunction F :=
    ⟨fun pr hp ↦ let ⟨_, x, _, u, _, he, _, _⟩ := ZFSet.mem_sep.mp hp; ⟨x, u, he⟩,
     fun a b₁ b₂ h1 h2 ↦ by
        obtain ⟨_, x1, _, u1, _, e1, m1, _⟩ := ZFSet.mem_sep.mp h1
        obtain ⟨_, x2, _, u2, _, e2, m2, _⟩ := ZFSet.mem_sep.mp h2
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e1
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e2
        exact hGua.1.2 a b₁ b₂ m1 m2⟩
  have hF_app : ∀ x ∈ dom F, apply F x = apply G x := fun x hx ↦ by
    obtain ⟨u, hu⟩ := mem_dom.mp hx
    obtain ⟨_, x', _, u', _, he, hm, _⟩ := ZFSet.mem_sep.mp hu
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact (apply_eq_of_mem hFf hu).trans (apply_eq_of_mem hGua.1 hm).symm
  have hF_H : F ∈ heredCardLtIn M.carrier θ := by
    have hsub : F ⊆ heredCardLtIn M.carrier θ := fun pr hpr ↦ by
      obtain ⟨_, x, hx, u, _, rfl, hm, hxn⟩ := ZFSet.mem_sep.mp hpr
      have hxd := mem_dom.mpr ⟨u, hm⟩
      rw [← apply_eq_of_mem hGua.1 hm]
      exact pair_mem_heredCardLtIn hθM hθReg hωθ (hH _ htcH hx) (hval_H x hx hxd hxn)
    obtain ⟨κ, hκθ, hinj_tc⟩ := ((mem_heredCardLtIn hθM hθReg.1).mp htcH).2
    have hinj : HasInjectionIn M.carrier (tc {τ}) κ :=
      hasInjectionIn_trans htc_m (tc_mem htc_m) (TransitiveModel.trans hθM hκθ)
        (hasInjectionIn_of_subset htc_m (subset_tc (tc {τ}))) hinj_tc
    have hdom_sub : dom F ⊆ tc {τ} := fun x hx ↦ ((hF_dom x).mp hx).1
    have hF_inj : HasInjectionIn M.carrier F κ := by
      let g := ZFSet.sep (fun pr ↦ ∃ x ∈ dom F, ∃ u ∈ ran F,
        ZFSet.pair x u ∈ F ∧ ∃ c ∈ κ, ZFSet.pair x c ∈ hinj.choose ∧
          pr = ZFSet.pair (ZFSet.pair x u) c) (ZFSet.prod F κ)
      exact ⟨g, sep_mem_of_definable (by
          have _ := hF_m; have _ := dom_mem hF_m; have _ := ran_mem hF_m
          have _ := M.model.trans hθM hκθ; have _ := hinj.choose_spec.1
          zfdef) (prod_mem hF_m (M.model.trans hθM hκθ)),
        ⟨ZFSet.sep_subset, fun pr hpr ↦ by
          obtain ⟨x, u, rfl⟩ := hFf.1 pr hpr
          have hx := mem_dom.mpr ⟨u, hpr⟩
          obtain ⟨c, hc, hcu⟩ := hinj.choose_spec.2.1.2 x (hdom_sub hx)
          exact ⟨c, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
            ⟨hpr, (ZFSet.pair_mem_prod.mp (hinj.choose_spec.2.1.1 hc)).2⟩,
            x, hx, u, mem_ran.mpr ⟨x, hpr⟩, hpr, c,
            (ZFSet.pair_mem_prod.mp (hinj.choose_spec.2.1.1 hc)).2, hc, rfl⟩,
            fun c' hc' ↦ by
              obtain ⟨_, x', _, u', _, _, c'', _, hc'', he⟩ := ZFSet.mem_sep.mp hc'
              obtain ⟨he1, he2⟩ := ZFSet.pair_inj.mp he
              obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he1
              exact he2.trans (hcu c'' hc'')⟩⟩,
        fun p1 _ p2 _ c _ h1 h2 ↦ by
          obtain ⟨_, x1, _, u1, _, m1, c1, _, hc1, e1⟩ := ZFSet.mem_sep.mp h1
          obtain ⟨_, x2, _, u2, _, m2, c2, _, hc2, e2⟩ := ZFSet.mem_sep.mp h2
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e1
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e2
          have hxeq := hinj.choose_spec.2.2 x1 (hdom_sub (mem_dom.mpr ⟨u1, m1⟩))
            x2 (hdom_sub (mem_dom.mpr ⟨u2, m2⟩)) c ‹_› hc1 hc2
          subst hxeq; rw [hFf.2 x1 u1 u2 m1 m2]⟩
    exact mem_heredCardLtIn_of_subset hθM hθReg hωθ hF_m hsub ⟨κ, hκθ, hF_inj⟩
  have hmem_tc_fst' : ∀ {a x σ q : ZFSet.{u}}, x ∈ tc a → ZFSet.pair σ q ∈ x → σ ∈ tc a := by
    intro a x σ q hx hσq
    exact isTransitive_tc a _ (isTransitive_tc a _ (isTransitive_tc a x hx hσq)
      (ZFSet.mem_pair.mpr (.inl rfl))) (ZFSet.mem_singleton.mpr rfl)
  have hF_ua : IsUnnormGraph P F :=
    ⟨hFf, fun x hx σ hσ ↦ by
        obtain ⟨hxtc, hxd, hxn⟩ := (hF_dom x).mp hx
        obtain ⟨q, hσq⟩ := mem_dom.mp hσ
        exact (hF_dom σ).mpr ⟨hmem_tc_fst' hxtc hσq, hGua.2.1 x hxd σ hσ, (hxn.of_pair_mem hσq).1⟩,
     fun x hx z ↦ by
        obtain ⟨hxtc, hxd, hxn⟩ := (hF_dom x).mp hx
        rw [hF_app x hx, hGua.2.2 x hxd z]
        exact exists_congr fun σ ↦ exists_congr fun q ↦ and_congr_right fun hσq ↦ by
          have hσd := mem_dom.mpr ⟨q, hσq⟩
          have hσF : σ ∈ dom F := (hF_dom σ).mpr ⟨hmem_tc_fst' hxtc hσq,
            hGua.2.1 x hxd σ hσd, (hxn.of_pair_mem hσq).1⟩
          rw [hF_app σ hσF]⟩
  have hτF : τ ∈ dom F := (hF_dom τ).mpr ⟨hτ_tc, hτG, hτn⟩
  have hfm : HThetaFormula M.carrier θ fun ρ ↦
      ∃ F' ∈ heredCardLtIn M.carrier θ, IsFunction F' ∧ ρ 1 ∈ dom F' ∧ apply F' (ρ 1) = ρ 0 ∧
        (∀ x ∈ dom F', ∀ σ ∈ dom x, σ ∈ dom F') ∧
        (∀ x ∈ dom F', ∀ z ∈ heredCardLtIn M.carrier θ, z ∈ apply F' x ↔
          ∃ σ ∈ dom x, ∃ q ∈ heredCardLtIn M.carrier θ, ZFSet.pair σ q ∈ x ∧
            ((q = ρ 2 ∧ z = ZFSet.pair (apply F' σ) (ρ 3)) ∨
             (q ≠ ρ 2 ∧ ∃ p ∈ q, z = ZFSet.pair (apply F' σ) p))) := by
    have hfn' : HThetaFormula M.carrier θ fun ρ ↦ IsFunction (ρ 0) := by
      have hp_fm : HThetaFormula M.carrier θ fun ρ ↦
          ∀ p ∈ ρ 0, ∃ a ∈ heredCardLtIn M.carrier θ, ∃ b ∈ heredCardLtIn M.carrier θ,
            p = ZFSet.pair a b :=
        (HThetaFormula.all ((HThetaFormula.mem (HThetaTerm.var 0) (HThetaTerm.var 1)).imp
          (HThetaFormula.ex (HThetaFormula.ex
            (HThetaFormula.eq (HThetaTerm.var 2)
              (HThetaTerm.pair hθM hθReg hωθ (HThetaTerm.var 1) (HThetaTerm.var 0))))))).of_iff
          fun ρ hρ ↦ ⟨fun h p hp ↦ h p (hH _ (hρ 0) hp) hp, fun h p _ hp ↦ h p hp⟩
      have hu_fm : HThetaFormula M.carrier θ fun ρ ↦
          ∀ a ∈ heredCardLtIn M.carrier θ, ∀ b₁ ∈ heredCardLtIn M.carrier θ,
            ∀ b₂ ∈ heredCardLtIn M.carrier θ,
              ZFSet.pair a b₁ ∈ ρ 0 → ZFSet.pair a b₂ ∈ ρ 0 → b₁ = b₂ :=
        HThetaFormula.all (HThetaFormula.all (HThetaFormula.all
          ((HThetaFormula.mem
              (HThetaTerm.pair hθM hθReg hωθ (HThetaTerm.var 2) (HThetaTerm.var 1))
              (HThetaTerm.var 3)).imp
           ((HThetaFormula.mem
              (HThetaTerm.pair hθM hθReg hωθ (HThetaTerm.var 2) (HThetaTerm.var 0))
              (HThetaTerm.var 3)).imp
            (HThetaFormula.eq (HThetaTerm.var 1) (HThetaTerm.var 0))))))
      exact (hp_fm.and hu_fm).of_iff fun ρ hρ ↦ by
        have hmem_fst : ∀ {a b : ZFSet.{u}}, ZFSet.pair a b ∈ ρ 0 →
            a ∈ heredCardLtIn M.carrier θ ∧ b ∈ heredCardLtIn M.carrier θ := fun h ↦
          ⟨hH _ (hH _ (hH _ (hρ 0) h) (ZFSet.mem_pair.mpr (.inl rfl)))
              (ZFSet.mem_singleton.mpr rfl),
           hH _ (hH _ (hH _ (hρ 0) h) (ZFSet.mem_pair.mpr (.inr rfl)))
              (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl))⟩
        exact ⟨fun ⟨hp, hf⟩ ↦ ⟨fun p hpm ↦ let ⟨a, _, b, _, e⟩ := hp p hpm; ⟨a, b, e⟩,
            fun a b₁ b₂ h1 h2 ↦ hf a (hmem_fst h1).1 b₁ (hmem_fst h1).2 b₂ (hmem_fst h2).2 h1 h2⟩,
          fun ⟨hp, hf⟩ ↦ ⟨fun p hpm ↦ let ⟨a, b, e⟩ := hp p hpm; by
              rw [e] at hpm ⊢
              exact ⟨a, (hmem_fst hpm).1, b, (hmem_fst hpm).2, rfl⟩,
            fun a _ b₁ _ b₂ _ h1 h2 ↦ hf a b₁ b₂ h1 h2⟩⟩
    have hdomF' := HThetaTerm.dom hθM hθReg.1 (HThetaTerm.var 0)
    have happF' := HThetaTerm.apply hθM hθReg.1 (HThetaTerm.var 0) (HThetaTerm.var 2)
    have hcl_fm : HThetaFormula M.carrier θ fun ρ ↦
        ∀ x ∈ heredCardLtIn M.carrier θ, x ∈ dom (ρ 0) →
          ∀ σ ∈ heredCardLtIn M.carrier θ, σ ∈ dom x → σ ∈ dom (ρ 0) :=
      HThetaFormula.all ((HThetaFormula.mem (HThetaTerm.var 0) hdomF'.shift).imp
        (HThetaFormula.all ((HThetaFormula.mem (HThetaTerm.var 0)
            (HThetaTerm.dom hθM hθReg.1 (HThetaTerm.var 1))).imp
          (HThetaFormula.mem (HThetaTerm.var 0) (hdomF'.shiftN 2)))))
    have hbody_rhs : HThetaFormula M.carrier θ fun ρ ↦
        ∃ σ ∈ heredCardLtIn M.carrier θ, σ ∈ dom (ρ 1) ∧
          ∃ q ∈ heredCardLtIn M.carrier θ, ZFSet.pair σ q ∈ ρ 1 ∧
            ((q = ρ 5 ∧ ρ 0 = ZFSet.pair (apply (ρ 2) σ) (ρ 6)) ∨
             (q ≠ ρ 5 ∧ ∃ p ∈ q, ρ 0 = ZFSet.pair (apply (ρ 2) σ) p)) := by
      have hpair_σq := HThetaTerm.pair hθM hθReg hωθ (HThetaTerm.var 1) (HThetaTerm.var 0)
      have happ_σ1 := HThetaTerm.apply hθM hθReg.1 (HThetaTerm.var 4) (HThetaTerm.var 1)
      have happ_σ2 := HThetaTerm.apply hθM hθReg.1 (HThetaTerm.var 5) (HThetaTerm.var 2)
      have hbr1 := (HThetaFormula.eq (HThetaTerm.var 0) (HThetaTerm.var 7)).and
        (HThetaFormula.eq (HThetaTerm.var 2)
          (HThetaTerm.pair hθM hθReg hωθ happ_σ1 (HThetaTerm.var 8)))
      have hbr2 := (HThetaFormula.eq (HThetaTerm.var 0) (HThetaTerm.var 7)).not.and
        (HThetaFormula.ex ((HThetaFormula.mem (HThetaTerm.var 0) (HThetaTerm.var 1)).and
          (HThetaFormula.eq (HThetaTerm.var 3)
            (HThetaTerm.pair hθM hθReg hωθ happ_σ2 (HThetaTerm.var 0)))))
      exact (HThetaFormula.ex ((HThetaFormula.mem (HThetaTerm.var 0)
          (HThetaTerm.dom hθM hθReg.1 (HThetaTerm.var 2))).and
        (HThetaFormula.ex ((HThetaFormula.mem hpair_σq (HThetaTerm.var 3)).and
          (hbr1.or hbr2))))).of_iff fun _ _ ↦ by
        simp only [envCons_zero, envCons_succ, ne_eq]
        refine exists_congr fun σ ↦ and_congr_right fun _ ↦
          and_congr_right fun _ ↦ exists_congr fun q ↦
          and_congr_right fun hqH ↦ and_congr_right fun _ ↦
          or_congr_right (and_congr_right fun _ ↦ ?_)
        exact ⟨fun ⟨p, _, hp, he⟩ ↦ ⟨p, hp, he⟩, fun ⟨p, hp, he⟩ ↦ ⟨p, hH _ hqH hp, hp, he⟩⟩
    have hspec_fm : HThetaFormula M.carrier θ fun ρ ↦
        ∀ x ∈ heredCardLtIn M.carrier θ, x ∈ dom (ρ 0) →
          ∀ z ∈ heredCardLtIn M.carrier θ, z ∈ apply (ρ 0) x ↔
            ∃ σ ∈ heredCardLtIn M.carrier θ, σ ∈ dom x ∧
              ∃ q ∈ heredCardLtIn M.carrier θ, ZFSet.pair σ q ∈ x ∧
                ((q = ρ 3 ∧ z = ZFSet.pair (apply (ρ 0) σ) (ρ 4)) ∨
                 (q ≠ ρ 3 ∧ ∃ p ∈ q, z = ZFSet.pair (apply (ρ 0) σ) p)) :=
      (HThetaFormula.all ((HThetaFormula.mem (HThetaTerm.var 0) hdomF'.shift).imp
        (HThetaFormula.all (HThetaFormula.iff
          (HThetaFormula.mem (HThetaTerm.var 0)
            (HThetaTerm.apply hθM hθReg.1 (HThetaTerm.var 2) (HThetaTerm.var 1)))
          hbody_rhs)))).of_iff fun _ _ ↦ by simp only [envCons_zero, envCons_succ]
    have hfm_body := hfn'.and ((HThetaFormula.mem (HThetaTerm.var 2) hdomF').and
      ((HThetaFormula.eq happF' (HThetaTerm.var 1)).and (hcl_fm.and hspec_fm)))
    exact (HThetaFormula.ex hfm_body).of_iff fun ρ _ ↦
      exists_congr fun F' ↦ and_congr_right fun hF'H ↦ by
        simp only [envCons_zero, envCons_succ]
        refine and_congr_right fun _ ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦
          and_congr ?_ ?_
        · constructor
          · intro h x hx σ hσ
            have hxH := hH _ (dom_mem_heredCardLtIn_h hθM hθReg.1 hF'H) hx
            exact h x hxH hx σ (hH _ (dom_mem_heredCardLtIn_h hθM hθReg.1 hxH) hσ) hσ
          · intro h x _ hx σ _ hσ; exact h x hx σ hσ
        · constructor
          · intro h x hx z hz
            have hxH := hH _ (dom_mem_heredCardLtIn_h hθM hθReg.1 hF'H) hx
            refine (h x hxH hx z hz).trans <| exists_congr fun σ ↦
              ⟨fun ⟨_, hσd, q, hqH, hσq, hc⟩ ↦ ⟨hσd, q, hqH, hσq, hc⟩,
               fun ⟨hσd, q, hqH, hσq, hc⟩ ↦
                 ⟨hH _ (dom_mem_heredCardLtIn_h hθM hθReg.1 hxH) hσd, hσd, q, hqH, hσq, hc⟩⟩
          · intro h x _ hx z hz
            have hxH := hH _ (dom_mem_heredCardLtIn_h hθM hθReg.1 hF'H) hx
            refine (h x hx z hz).trans <| exists_congr fun σ ↦
              ⟨fun ⟨hσd, q, hqH, hσq, hc⟩ ↦
                 ⟨hH _ (dom_mem_heredCardLtIn_h hθM hθReg.1 hxH) hσd, hσd, q, hqH, hσq, hc⟩,
               fun ⟨_, hσd, q, hqH, hσq, hc⟩ ↦ ⟨hσd, q, hqH, hσq, hc⟩⟩
  obtain ⟨u, huN, F', hF'H, hF'f, hτF', hF'u, hF'cl, hF'eq⟩ :=
    elem_witness_of_HTheta hθM hθReg hωθ hEl hfm (l := [τ, ∅, P.one])
      (by simp [hτN, h0N, h1N]) ⟨∅, h0N⟩
      ⟨apply F τ, hF_app τ hτF ▸ hval_H τ hτ_tc hτG hτn, F, hF_H, hFf, hτF, rfl, hF_ua.2.1,
        fun x hx z _ ↦ (hF_ua.2.2 x hx z).trans <| by
          have hxH := hH _ (dom_mem_heredCardLtIn_h hθM hθReg.1 hF_H) hx
          constructor
          · rintro ⟨σ, q, hσq, hc⟩
            have hqH := hH _ (hH _ (hH _ hxH hσq) (ZFSet.mem_pair.mpr (.inr rfl)))
              (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl))
            exact ⟨σ, mem_dom.mpr ⟨q, hσq⟩, q, hqH, hσq, hc⟩
          · rintro ⟨σ, _, q, _, hσq, hc⟩
            exact ⟨σ, q, hσq, hc⟩⟩
  have hF'_ua : IsUnnormGraph P F' :=
    ⟨hF'f, hF'cl, fun x hx z ↦ by
      have hxH := hH _ (dom_mem_heredCardLtIn_h hθM hθReg.1 hF'H) hx
      have hFxH := Tools.apply_mem_heredCardLtIn_h hθM hθReg.1 hF'H hxH
      by_cases hz : z ∈ heredCardLtIn M.carrier θ
      · rw [hF'eq x hx z hz]
        exact ⟨fun ⟨σ, _, q, _, hσq, hc⟩ ↦ ⟨σ, q, hσq, hc⟩,
          fun ⟨σ, q, hσq, hc⟩ ↦ ⟨σ, mem_dom.mpr ⟨q, hσq⟩, q,
            hH _ (hH _ (hH _ hxH hσq) (ZFSet.mem_pair.mpr (.inr rfl)))
              (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)), hσq, hc⟩⟩
      · exact ⟨fun h ↦ (hz (hH _ hFxH h)).elim, fun ⟨σ, q, hσq, hc⟩ ↦ by
          have hσH := hH _ (hH _ (hH _ hxH hσq) (ZFSet.mem_pair.mpr (.inl rfl)))
            (ZFSet.mem_singleton.mpr rfl)
          have hFσH := Tools.apply_mem_heredCardLtIn_h hθM hθReg.1 hF'H hσH
          rcases hc with ⟨_, rfl⟩ | ⟨_, p, hp, rfl⟩
          · exact (hz (pair_mem_heredCardLtIn hθM hθReg hωθ hFσH (hEl.1 h1N))).elim
          · exact (hz (pair_mem_heredCardLtIn hθM hθReg hωθ hFσH
              (hH _ (hH _ (hH _ (hH _ hxH hσq) (ZFSet.mem_pair.mpr (.inr rfl)))
                (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl))) hp))).elim⟩⟩
  simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero]
    at hτF' hF'u
  rw [← hF'u] at huN
  exact ⟨apply F' τ, huN, unnormGraph_isName_val P hF'_ua hτF' hτn⟩

/-- Quotient-lifting bridge: if `C, A ∈ W₀` evaluate on `cantorRealsIn W₀` and
`¬ evalCodeOn W₁ n C z_n` holds in every full generic `G₁` projecting to `G₀`,
then `A ∩ tuples W₀ c.X (zfNat n)` is non-positive in `W₀`. -/
theorem lift_nonpos_W0_ff
    {S : RemapStageData s c P_tag δ} (R : TowerRO S)
    {G₀ : Set ZFSet.{u}} (hG₀ : IsGeneric (S.iters 0).poset G₀)
    {n : ℕ} {C A : ZFSet.{u}}
    (hCm : C ∈ (s.middle.extend (S.iters 0).poset hG₀).carrier)
    (hEv : HasEval (s.middle.extend (S.iters 0).poset hG₀).carrier
      (cantorRealsIn (s.middle.extend (S.iters 0).poset hG₀).carrier) (zfNat n) C A)
    (hno : ∀ G₁, ∀ hG₁ : IsGeneric (S.iters (0 + n)).poset G₁,
      (S.emb 0 n).preimage G₁ = G₀ →
      ¬ evalCodeOn (s.middle.extend (S.iters (0 + n)).poset hG₁).carrier n C
          (val (CaptureTheta.roFilter (S.iters (0 + n)).poset G₁)
            (iterZName S (0 + n)))) :
    ¬ Positive (s.middle.extend (S.iters 0).poset hG₀).carrier c.X (zfNat n)
        (A ∩ tuples (s.middle.extend (S.iters 0).poset hG₀).carrier c.X (zfNat n)) := by
  intro hpos
  let P₀ := (S.iters 0).poset
  let G₀_ro := CaptureTheta.roFilter P₀ G₀
  have hG₀_ro : IsGeneric (CaptureTheta.roPoset P₀) G₀_ro := (Tools.ro_generic_of hG₀).1
  have hW₀_eq : (s.middle.extend (CaptureTheta.roPoset P₀) hG₀_ro).carrier =
      (s.middle.extend P₀ hG₀).carrier := (Tools.ro_generic_of hG₀).2
  have hX_W0 : c.X ∈ (s.middle.extend P₀ hG₀).carrier :=
    subset_genericExtension P₀ hG₀.one_mem (s.ground_sub c.mem_X)
  have hXsub_W0 : c.X ⊆ cantorRealsIn (s.middle.extend P₀ hG₀).carrier := fun a ha ↦
    mem_cantorRealsIn.mpr ⟨subset_genericExtension P₀ hG₀.one_mem
      (mem_cantorRealsIn.mp ((baseTowerLift s c).X_sub_cantor ha)).1,
      (mem_cantorRealsIn.mp ((baseTowerLift s c).X_sub_cantor ha)).2⟩
  have hEvX := hasEval_trace hX_W0 hXsub_W0 hEv
  have hEvX' : HasEval (s.middle.extend (CaptureTheta.roPoset P₀) hG₀_ro).carrier c.X (zfNat n)
      C (A ∩ tuples (s.middle.extend P₀ hG₀).carrier c.X (zfNat n)) := by
    have aux : ∀ {V₁ V₂ : Set ZFSet.{u}} [TransitiveModel V₁] [TransitiveModel V₂],
        V₁ = V₂ → ∀ B, HasEval V₁ c.X (zfNat n) C B → HasEval V₂ c.X (zfNat n) C B := by
      rintro _ _ _ _ rfl _ h; exact h
    exact aux hW₀_eq.symm _ hEvX
  have hpos' : Positive (s.middle.extend (CaptureTheta.roPoset P₀) hG₀_ro).carrier c.X (zfNat n)
      (A ∩ tuples (s.middle.extend P₀ hG₀).carrier c.X (zfNat n)) := by
    have aux : ∀ {V₁ V₂ : Set ZFSet.{u}} [TransitiveModel V₁] [TransitiveModel V₂],
        V₁ = V₂ → ∀ B, Positive V₁ c.X (zfNat n) B → Positive V₂ c.X (zfNat n) B := by
      rintro _ _ _ _ rfl _ h; exact h
    exact aux hW₀_eq.symm _ hpos
  obtain ⟨rq, hrq, hlift⟩ := R.code_pos_mem_quotient 0 n G₀_ro hG₀_ro C _
    (hW₀_eq.symm ▸ hCm) hEvX' hpos'
  obtain ⟨G₁_ro, hG₁_ro, hrqG₁, hproj⟩ :=
    exists_generic_of_mem_quotient (R.toReadTableTower.proj 0 n) hG₀_ro hrq
  let G₁ := roPreFilter (S.iters (0 + n)).poset G₁_ro
  obtain ⟨hG₁, hG₁_ro_eq, hW₁_eq⟩ := roPreFilter_generic hG₁_ro
  have hproj0 : (S.emb 0 n).preimage G₁ = G₀ := by
    have hG₁_n : IsGeneric (S.iters n).poset G₁ :=
      (congrArg (fun j ↦ IsGeneric (S.iters j).poset G₁) (Nat.zero_add n)).mp hG₁
    have hp := projImage_roFilter_eq S n hG₁_n
    have hG₁_f : CaptureTheta.roFilter (S.iters n).poset G₁ = G₁_ro := by
      have aux : ∀ {a b : ℕ} (hab : a = b)
          (hg : CaptureTheta.roFilter (S.iters a).poset G₁ = G₁_ro),
          CaptureTheta.roFilter (S.iters b).poset G₁ = G₁_ro := by rintro _ _ rfl; exact id
      exact aux (Nat.zero_add n) hG₁_ro_eq
    change projImage (CaptureTheta.roPoset P₀) (roProjGraph (S.emb 0 n))
      (CaptureTheta.roFilter (S.iters n).poset G₁) =
      CaptureTheta.roFilter P₀ ((S.emb 0 n).preimage G₁) at hp
    change projImage (CaptureTheta.roPoset P₀) (roProjGraph (S.emb 0 n)) G₁_ro = G₀_ro at hproj
    rw [hG₁_f, hproj] at hp
    have hpre := congrArg (roPreFilter P₀) hp
    rw [roPreFilter_roFilter_eq hG₀,
      roPreFilter_roFilter_eq ((S.emb 0 n).preimage_isGeneric hG₁)] at hpre
    exact hpre.symm
  have hev1 := hlift G₁_ro hG₁_ro hrqG₁ hproj
  have hz_eq_drop : dropFirst 0 n (val G₁_ro (iterZName S (0 + n))) =
      val G₁_ro (iterZName S (0 + n)) := by
    let v := val G₁_ro (iterZName S (0 + n))
    have hz_m : v ∈ tuples (s.middle.extend (CaptureTheta.roPoset (S.iters (0 + n)).poset)
        hG₁_ro).carrier (cantorRealsIn (s.middle.extend
          (CaptureTheta.roPoset (S.iters (0 + n)).poset) hG₁_ro).carrier) (zfNat (0 + n)) :=
      iterZName_mem_tuples S (0 + n) hG₁_ro
    have hf := (mem_tuples cantorRealsIn_mem (zfNat_mem_omega (0 + n))).mp hz_m
    have hvf := isFunction_of_isFunc hf
    have hvd : dom v = zfNat n := by rw [dom_eq_of_isFunc hf, Nat.zero_add]
    have hzf_mem : ∀ (j : ℕ) (f : Fin j → ZFSet.{u}) (z : ZFSet.{u}),
        z ∈ zfFinSeq j f ↔ ∃ i : Fin j, z = ZFSet.pair (zfNat i.val) (f i) := by
      intro j; induction j with
      | zero => intro f z; simp [zfFinSeq]
      | succ j ih =>
        intro f z; rw [zfFinSeq, ZFSet.mem_insert_iff, ih]
        constructor
        · rintro (rfl | ⟨i, rfl⟩)
          · exact ⟨Fin.last j, rfl⟩
          · exact ⟨i.castSucc, rfl⟩
        · rintro ⟨i, rfl⟩
          rcases Fin.eq_castSucc_or_eq_last i with ⟨k, rfl⟩ | rfl
          · exact .inr ⟨k, rfl⟩
          · exact .inl rfl
    refine ZFSet.ext fun z ↦ ?_
    rw [dropFirst, hzf_mem]
    constructor
    · rintro ⟨i, rfl⟩
      have hi : zfNat.{u} i.val ∈ dom v := by rw [hvd]; exact zfNat_mem_iff.mpr i.isLt
      have hp := pair_apply_mem hvf hi
      dsimp only [v] at hp
      simpa only [Nat.zero_add] using hp
    · intro hz
      obtain ⟨i, hi, y, _, rfl⟩ := ZFSet.mem_prod.mp (hf.1 hz)
      have hi' : i ∈ zfNat n := by simpa only [Nat.zero_add] using hi
      obtain ⟨k, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega n) hi')
      refine ⟨⟨k, zfNat_mem_iff.mp hi'⟩, ?_⟩
      have heq := congrArg (ZFSet.pair (zfNat k)) (apply_eq_of_mem hvf hz).symm
      dsimp only [v] at heq
      simpa only [Nat.zero_add] using heq
  rw [hz_eq_drop] at hev1
  have hcast : evalCodeOn (s.middle.extend (S.iters (0 + n)).poset hG₁).carrier n C
      (val (CaptureTheta.roFilter (S.iters (0 + n)).poset G₁) (iterZName S (0 + n))) := by
    have hro_eq : CaptureTheta.roFilter (S.iters (0 + n)).poset G₁ = G₁_ro := hG₁_ro_eq
    rw [hro_eq]
    have aux : ∀ {V₁ V₂ : Set ZFSet.{u}} [TransitiveModel V₁] [TransitiveModel V₂],
        V₁ = V₂ → evalCodeOn V₁ n C (val G₁_ro (iterZName S (0 + n))) →
        evalCodeOn V₂ n C (val G₁_ro (iterZName S (0 + n))) := by
      rintro _ _ _ _ rfl; exact id
    exact aux hW₁_eq.symm hev1
  exact hno G₁ hG₁ hproj0 hcast

set_option linter.longDeclaration false in
/-- `n = 0` case of `fan_winning_tree_hit` (no `x` or `MatchesBase` needed). -/
theorem fan_winning_tree_hit_zero
    {S : RemapStageData s c P_tag δ} {S' : RemapStageData s c P_tag (insert δ δ)}
    {params : ZFSet.{u}} {gm : GoodCutModel s θ} (mp : ModelParams S params gm)
    (hδ : δ ∈ s.base.κ)
    (hres : ∀ k, restrict (S'.books k) δ = restrict (S.books k) δ)
    {m : ZFSet.{u}} {U X : ℕ → ZFSet.{u}}
    (L : ∀ k, CaptureIteration.Table (normPoset (S.iters k).poset) m (U k) (X k) true)
    (htest_iff : ∀ k, ∀ a ∈ (extraZeroLift s c k).P, ∀ u ∈ s.base.pool δ,
      ∀ e ∈ entries s.middle.carrier true, ∀ e' ∈ entries s.middle.carrier true,
      PairTest (S'.books k) δ a u e e' ↔
        ZFSet.pair (normElem (S.iters k).poset.one (ZFSet.pair a u)) (ZFSet.pair e e') ∈
          row s.middle.carrier (normPoset (S.iters k).poset).P
            (normPoset (S.iters k).poset).le (X k) true)
    (hXN : ∀ k, X k ∈ gm.middleSubmodel)
    {G₀ : Set ZFSet.{u}} (hG₀ : IsGeneric (S.iters 0).poset G₀)
    {K : Set ZFSet.{u}} (hK : IsGeneric ((L 0).fan.system (normFilter_generic hG₀)).poset K)
    {𝒜 : ZFSet.{u}} (h𝒜N : 𝒜 ∈ gm.middleSubmodel) (h𝒜subN : 𝒜 ⊆ gm.middleSubmodel)
    (h𝒜max : (S'.iters 0).poset.IsMaxAntichain 𝒜) :
    ∃ a ∈ coupleFanFilter S S' X 0 gm.middleSubmodel
        { p | p ∈ G₀ ∧ p ∈ gm.middleSubmodel } K, a ∈ 𝒜 := by
  let M := s.middle.carrier
  let N := gm.middleSubmodel
  let P₀ := (S.iters 0).poset
  let F₀ := (L 0).fan.system (normFilter_generic hG₀)
  let W₀ := (s.middle.extend P₀ hG₀).carrier
  have hθM := s.ground_sub gm.theta_mem
  have hθReg := mp.theta_reg_M
  have h1θ := mp.aleph1_lt_theta
  have hωθ := omega_mem_of_aleph1_mem hθReg h1θ
  have hEl := mp.elem.2.2
  have h1_0N := iter_one_mem_elem mp 0
  have h𝒜_m : 𝒜 ∈ M := ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 h𝒜N)).1
  have hsub_W0 : M ⊆ W₀ := subset_genericExtension P₀ hG₀.one_mem
  have hW₀_eq_n : (s.middle.extend (normPoset P₀) (normFilter_generic hG₀)).carrier = W₀ :=
    genericExtension_normFilter_eq hG₀
  have hδM : δ ∈ M := s.middle.model.trans s.base.sys.coords hδ
  have h1θ_g : aleph1In s.ground.carrier ∈ θ := by
    have hfix := fixed_closed (chain_prep aleph2In_mem) s.generic
    rw [← hfix.aleph1]; exact h1θ
  have hδN : δ ∈ N := gm.M₀_subset_middleSubmodel h1θ_g mp.delta_mem
  let D_K := ZFSet.sep (fun T ↦ ∃ a ∈ 𝒜, ∃ b u, a = ZFSet.pair b u ∧
    ZFSet.pair b (restrict u δ) ∈ G₀ ∧
    (δ ∈ dom u → T ⊆ val (normFilter P₀ G₀) (apply (X 0) (apply u δ)))) F₀.poset.P
  have hDK_m : D_K ∈ W₀ := by
    let g₀_val := genericSet P₀ G₀
    have hg₀_mem : g₀_val ∈ W₀ := genericSet_mem_genericExtension P₀ hG₀.toIsFilter
    have hg₀ : ∀ p, p ∈ g₀_val ↔ p ∈ G₀ := fun _ ↦ mem_genericSet hG₀.subset
    have hFPm : F₀.poset.P ∈ W₀ := hW₀_eq_n ▸ F₀.poset.P_mem
    have _ := hsub_W0 h𝒜_m; have _ := hsub_W0 (L 0).mem; have _ := hsub_W0 hδM
    have _ := hsub_W0 P₀.one_mem; have _ := hg₀_mem
    have hne_d := def_normElem_eq_ff (W := W₀) (hsub_W0 P₀.one_mem)
    have hck_d : Definable2 W₀ fun ck t ↦ ck = check ∅ t :=
      (definable2_check (M := W₀) (empty_mem W₀)).reindex fun | 0 => 1 | _ => 0
    have _ : finSeqs ZFSet.omega.{u} ∈ W₀ := finSeqs_mem_of_mem omega_mem
    have hseq : D_K = ZFSet.sep (fun T ↦ T ∈ F₀.poset.P ∧
        ∃ a ∈ 𝒜, ∃ b u, a = ZFSet.pair b u ∧
          ZFSet.pair b (restrict u δ) ∈ G₀ ∧
          (δ ∈ dom u → T ⊆ val (normFilter P₀ G₀) (apply (X 0) (apply u δ)))) F₀.poset.P :=
      ZFSet.ext fun z ↦ by
        simp only [D_K, ZFSet.mem_sep]
        exact ⟨fun ⟨h1, h2⟩ ↦ ⟨h1, h1, h2⟩, fun ⟨h1, _, h2⟩ ↦ ⟨h1, h2⟩⟩
    rw [hseq]
    refine sep_mem_of_definable (by
      have hd : Definable1 W₀ fun T ↦ T ∈ F₀.poset.P ∧
          ∃ a ∈ 𝒜, ∃ b ∈ W₀, ∃ u ∈ W₀, a = ZFSet.pair b u ∧
          ZFSet.pair b (restrict u δ) ∈ g₀_val ∧
          (δ ∈ dom u → ∀ t ∈ T, ∃ r ∈ g₀_val, ∃ ck ∈ W₀, ck = check ∅ t ∧
            ∃ nr ∈ W₀, nr = normElem P₀.one r ∧
              ZFSet.pair ck nr ∈ apply (X 0) (apply u δ)) := by
        zfdef [hck_d, hne_d, def_app, app_mem]
      exact hd.of_iff fun ρ _ ↦ and_congr_right fun hTP ↦
        exists_congr fun a ↦ and_congr_right fun ha ↦ by
        have haP : a ∈ (S'.iters 0).poset.P := h𝒜max.1.1 ha
        constructor
        · rintro ⟨b, _, u, _, heq, hbg, himp⟩
          refine ⟨b, u, heq, (hg₀ _).mp hbg, fun hδu t ht ↦ ?_⟩
          obtain ⟨r, hr, _, _, rfl, _, _, rfl, hm⟩ := himp hδu t ht
          have hu_p := (ZFSet.pair_mem_prod.mp (heq ▸ haP)).2
          have heu := (ZFSet.pair_mem_prod.mp ((mem_pool.mp hu_p).sub
            (pair_apply_mem (mem_pool.mp hu_p).fn hδu))).2
          have hτ := apply_mem_codomain (L 0).indexes.1 heu
          rw [← evalLaverNice_eq_val hG₀ hτ]
          exact mem_evalLaverNice.mpr
            ⟨(F₀.mem_poset.mp hTP).1.2.1 ht, r, (hg₀ r).mp hr, hm⟩
        · rintro ⟨b, u, heq, hbg, himp⟩
          have hab : ZFSet.pair b u ∈ W₀ := heq ▸ hsub_W0 (TransitiveModel.trans h𝒜_m ha)
          have hbW := TransitiveModel.trans (TransitiveModel.trans hab
            (ZFSet.mem_pair.mpr (.inl rfl))) (ZFSet.mem_singleton.mpr rfl)
          have huW := TransitiveModel.trans (TransitiveModel.trans hab
            (ZFSet.mem_pair.mpr (.inr rfl)))
            (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl))
          refine ⟨b, hbW, u, huW, heq, (hg₀ _).mpr hbg, fun hδu t ht ↦ ?_⟩
          have hu_p := (ZFSet.pair_mem_prod.mp (heq ▸ haP)).2
          have heu := (ZFSet.pair_mem_prod.mp ((mem_pool.mp hu_p).sub
            (pair_apply_mem (mem_pool.mp hu_p).fn hδu))).2
          have hτ := apply_mem_codomain (L 0).indexes.1 heu
          have hm := himp hδu ht
          rw [← evalLaverNice_eq_val hG₀ hτ] at hm
          obtain ⟨htf, r, hrG, hp⟩ := mem_evalLaverNice.mp hm
          refine ⟨r, (hg₀ r).mpr hrG, check ∅ t, check_mem (empty_mem W₀)
            (TransitiveModel.trans (finSeqs_mem_of_mem omega_mem) htf), rfl,
            normElem P₀.one r, ?_, rfl, hp⟩
          unfold normElem; split_ifs
          · exact empty_mem W₀
          · exact singleton_mem (TransitiveModel.trans hg₀_mem ((hg₀ r).mpr hrG))) hFPm
  have hDK_den : F₀.poset.IsDense D_K := fun T_bad hT_bad ↦ by
    obtain ⟨a, ha𝒜, b, u, heq_a, hbG, hcomp⟩ :=
      fan_generic_hit_max_antichain hδ hres L htest_iff 0 hG₀ hT_bad h𝒜_m h𝒜max
    by_cases hδu : δ ∈ dom u
    · obtain ⟨T', hT'P, hT'le, hT'sub⟩ := compat_witness_sub (hcomp hδu)
      exact ⟨T', ZFSet.mem_sep.mpr ⟨hT'P, a, ha𝒜, b, u, heq_a, hbG, fun _ ↦ hT'sub⟩, hT'le⟩
    · exact ⟨T_bad, ZFSet.mem_sep.mpr ⟨hT_bad, a, ha𝒜, b, u, heq_a, hbG,
        fun h ↦ (hδu h).elim⟩, F₀.poset.le_refl T_bad hT_bad⟩
  obtain ⟨T_hit, hThit_K, hThit_D⟩ := hK.meets_dense D_K (hW₀_eq_n.symm ▸ hDK_m) hDK_den
  obtain ⟨hThit_P, a, ha𝒜, b, u, heq_a, hbG, hsub_a⟩ := ZFSet.mem_sep.mp hThit_D
  subst heq_a
  have haN := h𝒜subN ha𝒜
  have ⟨hbN, huN⟩ := elemSubmodel_pair_proj_mem hθM hθReg hEl haN
  have hbrN := elemSubmodel_pair_mem hθM hθReg hωθ hEl hbN
    (elemSubmodel_restrict_mem_h hθM hθReg hEl huN hδN)
  refine ⟨ZFSet.pair b u, ⟨h𝒜max.1.1 ha𝒜, haN, b, u, rfl, ⟨hbG, hbrN⟩, fun hδu ↦ ?_⟩, ha𝒜⟩
  have hu_p := (ZFSet.pair_mem_prod.mp (h𝒜max.1.1 ha𝒜)).2
  have heu := (ZFSet.pair_mem_prod.mp ((mem_pool.mp hu_p).sub
    (pair_apply_mem (mem_pool.mp hu_p).fn hδu))).2
  have hτ := apply_mem_codomain (L 0).indexes.1 heu
  have hτN := elemSubmodel_apply_mem_h hθM hθReg hEl (hXN 0)
    (elemSubmodel_apply_mem_h hθM hθReg hEl huN hδN)
  rw [evalLaverNice_eq_val_zero (S.cccs 0) hθM hθReg h1θ hEl h1_0N hτN hτ hG₀]
  obtain ⟨η, hη, ξ, hξ, he_eq⟩ := ZFSet.mem_prod.mp heu
  have hTaP : val (normFilter P₀ G₀) (apply (X 0) (apply u δ)) ∈ F₀.poset.P := by
    have h := ((L 0).tree (normFilter_generic hG₀) hη hξ).1; rwa [← he_eq] at h
  exact hK.upward hThit_K hTaP (F₀.le_iff.mpr ⟨hThit_P, hTaP, hsub_a hδu⟩)

end TopologyByExample.Forcing.CaptureWideModels
