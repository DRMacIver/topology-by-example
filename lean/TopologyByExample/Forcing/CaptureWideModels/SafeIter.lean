/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.SafePrefix
public import TopologyByExample.Forcing.CaptureWide.Limit

/-!
# `Prepared`, `Safe`, and `limit_ccc` from books in intermediate preparation models

At any cut `i ∈ M₀.carrier` with `i ⊆ D`, letting `d := Division.cut hD hi hsub`
split `D = i ∪ (D \ i)`, patterns supported inside `i` are identical in
`M₀[G]` and in `d.earlier hG = M₀[G ↾ i]`. Consequently:

1. `patterns_left_eq`: `s ∈ patterns M₀[G] D (anchors hG) true ∧ dom s ⊆ i ↔`
   `s ∈ anchors (d.first hG)`.
2. `pool_eq_earlier`: `(widePlanOfPrep hG hord).pool i` coincides with
   `P.P` for an internal `ForcingPoset (d.earlier hG).carrier`.
3. `prepared_of_book_in_earlier`: any `I : (widePlanOfPrep hG hord).Iter f i`
   with `restrict f i ∈ (d.earlier hG).carrier` satisfies `CaptureWide.Prepared I`.
4. `safe_of_book_in_earlier`: adding `HasCCC M₀[G] I.poset` gives
   `CaptureWide.Safe I`.
5. `wide_limit_ccc_of_books`: at any nonzero limit ordinal `δ ⊆ D`, if every
   earlier cut `j ∈ δ` has `restrict f j ∈ M₀[G ↾ j]` and ccc prefix order,
   `I.poset` has `HasCCC M₀[G]` by `CaptureWide.limit_ccc`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CapturePatterns CaptureWide CaptureIteration
open CaptureIteration.Plan

variable {M₀ : CTM.{u}} {G : Set ZFSet.{u}} {D i δ f : ZFSet.{u}}

/-- Patterns supported inside `i ⊆ D` coincide between `M₀[G]` and `M₀[G ↾ i]`. -/
theorem patterns_left_eq {hD : D ∈ M₀.carrier} (hG : IsGeneric (prep hD true) G)
    {hi : i ∈ M₀.carrier} (hsub : i ⊆ D) {s : ZFSet.{u}} :
    let d := Division.cut hD hi hsub
    s ∈ patterns (M₀.extend (prep hD true) hG).carrier D (anchors hG) true ∧ dom s ⊆ i ↔
      s ∈ anchors (d.first hG) := by
  intro d
  rw [patterns_eq_anchors hG, mem_anchors, mem_anchors]
  constructor
  · rintro ⟨⟨a, haG, hsa⟩, hdom⟩
    have haP := hG.subset haG
    have hs_D := (mem_assignments hD).mp ((mem_prep.mp haP).2.1 hsa)
    have hs_l : s ∈ assignments M₀.carrier i true :=
      (mem_assignments d.left).mpr ⟨hs_D.1, fun z hz ↦ by
        obtain ⟨k, v, rfl⟩ := hs_D.2.2.1.1 z hz
        exact ZFSet.pair_mem_prod.mpr
          ⟨hdom (mem_dom.mpr ⟨v, hz⟩), (ZFSet.pair_mem_prod.mp (hs_D.2.1 hz)).2⟩,
        hs_D.2.2.1, hs_D.2.2.2⟩
    have hsing_P : ({s} : ZFSet.{u}) ∈ (prep d.left true).P :=
      mem_prep.mpr ⟨singleton_mem hs_D.1,
        fun _ h ↦ (ZFSet.mem_singleton.mp h).symm ▸ hs_l,
        isCountableIn_singleton hs_D.1,
        fun _ h₁ _ h₂ ↦ by
          obtain rfl := ZFSet.mem_singleton.mp h₁
          obtain rfl := ZFSet.mem_singleton.mp h₂
          exact (mem_prep.mp haP).2.2.2 _ hsa _ hsa⟩
    have hle : (prep hD true).Le a {s} :=
      prep_le.mpr ⟨haP, prep_mono hD d.sub_left hsing_P,
        fun _ h ↦ (ZFSet.mem_singleton.mp h).symm ▸ hsa⟩
    exact ⟨{s}, ⟨hsing_P, hG.upward haG (prep_mono hD d.sub_left hsing_P) hle⟩,
      ZFSet.mem_singleton.mpr rfl⟩
  · rintro ⟨a, ha_l, hsa⟩
    exact ⟨⟨a, ha_l.2, hsa⟩, dom_sub d.left ((mem_prep.mp ha_l.1).2.1 hsa)⟩

/-- Any prefix `I : (widePlanOfPrep hG hord).Iter f i` whose book `restrict f i`
already lives in `d.earlier hG = M₀[G ↾ i]` satisfies `CaptureWide.Prepared I`. -/
theorem prepared_of_book_in_earlier {hD : D ∈ M₀.carrier} (hG : IsGeneric (prep hD true) G)
    (hord : D.IsOrdinal) {hi : i ∈ M₀.carrier} (hsub : i ⊆ D)
    (I : (widePlanOfPrep hG hord).Iter f i)
    (hbook : restrict f i ∈ (Division.cut hD hi hsub |>.earlier hG).carrier) :
    CaptureWide.Prepared I := by
  let d := Division.cut hD hi hsub
  let C := widePlanOfPrep hG hord
  let M := M₀.extend (prep hD true) hG
  let N := d.earlier hG
  have hover : ClosedOver N M := d.over hG
  have hfix : CaptureStart.FixedCounts N.carrier M.carrier := hover.fixed
  have hhi_N : i ∈ N.carrier := (d.earlier_fixed hG).sub hi
  have h_aleph1 : aleph1In N.carrier = aleph1In M.carrier := hfix.aleph1.symm
  have h_entries : CaptureIteration.entries N.carrier true =
      CaptureIteration.entries M.carrier true := by
    change ZFSet.prod (aleph1In N.carrier) (aleph1In N.carrier) =
      ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier)
    rw [h_aleph1]
  have h_guide_eq : ∀ p : ZFSet.{u},
      guide p (letters N.carrier true) = guide p (letters M.carrier true) := fun p ↦ by
    change guide p (aleph1In N.carrier) = guide p (aleph1In M.carrier)
    rw [h_aleph1]
  have h_pool_eq : C.pool i ∈ N.carrier ∧
      ∀ p, p ∈ C.pool i ↔ p ∈ N.carrier ∧
        p ⊆ ZFSet.prod i (CaptureIteration.entries N.carrier true) ∧
        IsFunction p ∧ IsCountableIn N.carrier (dom p) ∧
        guide p (letters N.carrier true) ∈ anchors (d.first hG) := by
    have hanc_N : anchors (d.first hG) ∈ N.carrier :=
      (generic_system (d.first hG)).mem
    have hE_N : CaptureIteration.entries N.carrier true ∈ N.carrier := entries_mem true
    have hprod_N : ZFSet.prod i (CaptureIteration.entries N.carrier true) ∈ N.carrier :=
      prod_mem hhi_N hE_N
    have hiff : ∀ p, p ∈ C.pool i ↔ p ∈ N.carrier ∧
        p ⊆ ZFSet.prod i (CaptureIteration.entries N.carrier true) ∧
        IsFunction p ∧ IsCountableIn N.carrier (dom p) ∧
        guide p (letters N.carrier true) ∈ anchors (d.first hG) := fun p ↦ by
      rw [mem_pool]
      constructor
      · intro hv
        have hp_sub : p ⊆ ZFSet.prod i (CaptureIteration.entries N.carrier true) := fun z hz ↦ by
          obtain ⟨k, e, rfl⟩ := hv.fn.1 z hz
          exact ZFSet.pair_mem_prod.mpr
            ⟨hv.bound (mem_dom.mpr ⟨e, hz⟩),
             h_entries.symm ▸ (ZFSet.pair_mem_prod.mp (hv.sub hz)).2⟩
        have hp_cnt : IsCountableIn M.carrier p := by
          obtain ⟨e, heM, he_inj⟩ := hv.countable
          have hpM : p ∈ M.carrier := hv.mem
          have hdm : dom p ∈ M.carrier := dom_mem hpM
          have hrm : ran p ∈ M.carrier := ran_mem hpM
          let g := ZFSet.pairSep (fun z w ↦ ∃ k ∈ dom p, ∃ v ∈ ran p, z = ZFSet.pair k v ∧
            ZFSet.pair k w ∈ e) p ZFSet.omega.{u}
          have hgM : g ∈ M.carrier := pairSep_mem (by zfdef) hpM omega_mem
          refine ⟨g, hgM, ⟨Filling.pairSep_subset, fun z hz ↦ ?_⟩, ?_⟩
          · obtain ⟨k, v, rfl⟩ := hv.fn.1 z hz
            have hk : k ∈ dom p := mem_dom.mpr ⟨v, hz⟩
            have hvr : v ∈ ran p := mem_ran.mpr ⟨k, hz⟩
            obtain ⟨w, hw, hu⟩ := he_inj.1.2 k hk
            exact ⟨w, Filling.pair_mem_pairSep.mpr ⟨hz,
              (ZFSet.pair_mem_prod.mp (he_inj.1.1 hw)).2, k, hk, v, hvr, rfl, hw⟩,
              fun w' hw' ↦ by
                obtain ⟨k', _, v', _, heq, hkw⟩ := (Filling.pair_mem_pairSep.mp hw').2.2
                obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
                exact hu w' hkw⟩
          · intro z₁ hz₁ z₂ hz₂ w hw h₁ h₂
            obtain ⟨k₁, hk₁, v₁, _, rfl, hkw₁⟩ := (Filling.pair_mem_pairSep.mp h₁).2.2
            obtain ⟨k₂, hk₂, v₂, _, rfl, hkw₂⟩ := (Filling.pair_mem_pairSep.mp h₂).2.2
            have hkeq := he_inj.2 k₁ hk₁ k₂ hk₂ w hw hkw₁ hkw₂
            subst hkeq
            rw [hv.fn.2 k₁ v₁ v₂ hz₁ hz₂]
        have hp_N : p ∈ N.carrier := hfix.old _ hprod_N p hv.mem hp_sub hp_cnt
        have hdom_N : IsCountableIn N.carrier (dom p) :=
          hfix.down (dom_mem hp_N) hv.countable
        have hpat : guide p (letters N.carrier true) ∈ anchors (d.first hG) := by
          rw [h_guide_eq p]
          exact (patterns_left_eq hG (hi := hi) hsub).mp
            ⟨hv.pattern, by rw [hv.dom_eq]; exact hv.bound⟩
        exact ⟨hp_N, hp_sub, hv.fn, hdom_N, hpat⟩
      · rintro ⟨hp_N, hp_sub, hp_fn, hp_cnt, hpat⟩
        have hpat_M := (patterns_left_eq hG (hi := hi) hsub).mpr (h_guide_eq p ▸ hpat)
        refine ⟨hfix.sub hp_N, fun z hz ↦ ?_, hp_fn, ?_, hpat_M.1⟩
        · obtain ⟨k, e, rfl⟩ := hp_fn.1 z hz
          obtain ⟨hk, he⟩ := ZFSet.pair_mem_prod.mp (hp_sub hz)
          exact ZFSet.pair_mem_prod.mpr ⟨hsub hk, h_entries ▸ he⟩
        · intro k hk
          obtain ⟨e, he⟩ := mem_dom.mp hk
          exact (ZFSet.pair_mem_prod.mp (hp_sub he)).1
    have hpool_N_eq : C.pool i = ZFSet.sep
        (fun p ↦ guide p (letters N.carrier true) ∈ anchors (d.first hG))
        (cntPartialFunsIn N.carrier i (CaptureIteration.entries N.carrier true)) := by
      ext p; rw [hiff p, ZFSet.mem_sep, mem_cntPartialFunsIn hhi_N hE_N]
      tauto
    refine ⟨?_, hiff⟩
    rw [hpool_N_eq]
    exact sep_mem_of_definable
      (by
        have hI := letters_mem (V := N.carrier) (wide := true)
        zfdef [guideOn_def hI, guideOn_internal hI])
      (cntPartialFunsIn_mem hhi_N hE_N)
  have hrel_eq : C.rel f i = C.rel (restrict f i) i := by
    ext z; unfold Plan.rel
    rw [ZFSet.mem_pairSep, ZFSet.mem_pairSep]
    refine exists_congr fun p ↦ and_congr_right fun hp ↦
      exists_congr fun q ↦ and_congr_right fun hq ↦
      and_congr_right fun _ ↦ extends_congr fun k hk ↦ ?_
    exact (apply_restrict I.fn (I.domain ((mem_pool.mp hq).bound hk))
      ((mem_pool.mp hq).bound hk)).symm
  have hrel_N : C.rel f i ∈ N.carrier := by
    rw [hrel_eq]
    have hPm := h_pool_eq.1
    have hdef : Definable2 N.carrier fun p q ↦ Extends (restrict f i) p q := by
      zfdef [extends_def (V := N.carrier)]
    exact pairSep_mem hdef hPm hPm
  let P_N : ForcingPoset N.carrier :=
    { P := C.pool i
      le := C.rel f i
      one := I.poset.one
      P_mem := h_pool_eq.1
      le_mem := hrel_N
      one_mem := empty_mem N.carrier
      one_mem_P := I.poset.one_mem_P
      le_subset := I.poset.le_subset
      le_refl := I.poset.le_refl
      le_trans := I.poset.le_trans
      le_one := I.poset.le_one }
  refine ⟨N, hover, P_N, CaptureWide.poset_eq rfl rfl rfl,
    fun H hH ↦ closedOver_earlier_tail hG hord (hi := hi) hsub hH⟩

/-- Combine `prepared_of_book_in_earlier` with `HasCCC` to obtain `CaptureWide.Safe I`. -/
theorem safe_of_book_in_earlier {hD : D ∈ M₀.carrier} (hG : IsGeneric (prep hD true) G)
    (hord : D.IsOrdinal) {hi : i ∈ M₀.carrier} (hsub : i ⊆ D)
    (I : (widePlanOfPrep hG hord).Iter f i)
    (hbook : restrict f i ∈ (Division.cut hD hi hsub |>.earlier hG).carrier)
    (hccc : HasCCC (M₀.extend (prep hD true) hG).carrier I.poset) :
    CaptureWide.Safe I :=
  ⟨prepared_of_book_in_earlier hG hord (hi := hi) hsub I hbook, hccc⟩

/-- At any nonzero limit cut `δ ⊆ D`, if every earlier stage `j ∈ δ` has its
restricted book in `M₀[G ↾ j]` and ccc prefix forcing, then `I.poset` has
`HasCCC` via `CaptureWide.limit_ccc`. -/
theorem wide_limit_ccc_of_books {hD : D ∈ M₀.carrier} (hG : IsGeneric (prep hD true) G)
    (hord : D.IsOrdinal) (I : (widePlanOfPrep hG hord).Iter f δ)
    (h0 : (∅ : ZFSet.{u}) ∈ δ) (hlim : ∀ j ∈ δ, insert j j ∈ δ)
    (hbooks : ∀ j (hj : j ∈ δ) (hj₀ : j ∈ M₀.carrier),
      restrict f j ∈ (Division.cut hD hj₀ (fun _ h ↦ I.sub (I.ord.isTransitive j hj h))
        |>.earlier hG).carrier)
    (hsub_M₀ : ∀ j ∈ δ, j ∈ M₀.carrier)
    (hcccs : ∀ j (hj : j ∈ δ),
      HasCCC (M₀.extend (prep hD true) hG).carrier (I.stage j hj).poset) :
    HasCCC (M₀.extend (prep hD true) hG).carrier I.poset :=
  CaptureWide.limit_ccc I h0 hlim fun j hj ↦
    safe_of_book_in_earlier hG hord (hi := hsub_M₀ j hj)
      (fun _ h ↦ I.sub (I.ord.isTransitive j hj h))
      (I.stage j hj) (hbooks j hj (hsub_M₀ j hj)) (hcccs j hj)

end TopologyByExample.Forcing.CaptureWideModels
