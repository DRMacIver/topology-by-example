/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.TowerPlan
public import TopologyByExample.Forcing.CaptureWideModels.SafeIter
public import TopologyByExample.Forcing.CaptureWideModels.TrivialBaseIter

/-!
# `PairIter.Prepared`, `PairIter.Safe`, and limit ccc from `M₀[G ↾ i]` books

Mirroring `CaptureWideModels/SafeIter.lean` for pattern-guided extra-vertex
iterations `PairIter (widePlanOfPrep hG hord) (B₀.lift hsub_ground) f i` over
a ground forcing poset `B₀ : ForcingPoset M₀.carrier` (specifically
`B₀ = extraZero c n`):

1. `pair_prepared_of_book_in_earlier`: whenever `restrict f i` already lies in
   `N = (Division.cut hD hi hsub |>.earlier hG).carrier = M₀[G ↾ i]`, `I.Prepared`
   holds with `N = M₀[G ↾ i]`.
2. `pair_safe_of_book_in_earlier`: combining with `HasCCC` yields `I.Safe`.
3. `pair_limit_ccc_of_earlier_books`: at any nonzero limit ordinal `δ ⊆ D`,
   if every earlier stage `j ∈ δ` has `restrict f j ∈ M₀[G ↾ j]` and `HasCCC`,
   then `I.poset` satisfies `HasCCC` directly via `I.limit_ccc_of_coverage`
   (even with `I₀` constructed automatically from a ground `I₀`).

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CapturePatterns CaptureWide CaptureIteration
open CaptureIteration.Plan

variable {M₀ : CTM.{u}} {G : Set ZFSet.{u}} {D i δ f : ZFSet.{u}}

/-- Helper: definability of `PairExtends f a p q` inside any transitive model `N`
containing `f`. -/
private theorem def_pairExtends_in {N : Set ZFSet.{u}} [TransitiveModel N]
    {f : ZFSet.{u}} (hf : f ∈ N) :
    Definable3 N fun a p q ↦ PairExtends f a p q := by
  have h1 : Definable3 N fun a p q ↦
      (∀ j ∈ N, (∃ y ∈ N, ZFSet.pair j y ∈ q) → ∃ y ∈ N, ZFSet.pair j y ∈ p) ∧
      ∀ j ∈ N, (∃ y ∈ N, ZFSet.pair j y ∈ q) →
        ∃ r ∈ N, (∀ z ∈ N, z ∈ r ↔
          z ∈ p ∧ ∃ l ∈ j, ∃ y ∈ N, z = ZFSet.pair l y) ∧
        ZFSet.pair (ZFSet.pair a r) (ZFSet.pair (apply p j) (apply q j)) ∈ apply f j := by
    zfdef [CaptureVertices.def_app, CaptureVertices.app_mem]
  refine h1.of_iff fun ρ hρ ↦ ?_
  have hmem_dom_iff : ∀ x ∈ N, ∀ j ∈ N,
      j ∈ dom x ↔ ∃ y ∈ N, ZFSet.pair j y ∈ x := fun x hx j _ ↦ by
    rw [mem_dom]
    exact ⟨fun ⟨y, hy⟩ ↦ ⟨y, TransitiveModel.trans (ran_mem hx) (mem_ran.mpr ⟨j, hy⟩), hy⟩,
      fun ⟨y, _, hy⟩ ↦ ⟨y, hy⟩⟩
  have hres_iff : ∀ j ∈ N, ∀ r ∈ N,
      (∀ z ∈ N, z ∈ r ↔ z ∈ ρ 1 ∧ ∃ l ∈ j, ∃ y ∈ N, z = ZFSet.pair l y) ↔
      r = restrict (ρ 1) j := fun j _ r hr ↦ by
    have hrm := restrict_mem (hρ 1) ‹j ∈ N›
    constructor
    · intro hall; refine ZFSet.ext fun z ↦ ?_
      by_cases hz : z ∈ N
      · refine (hall z hz).trans ?_
        rw [mem_restrict]
        exact and_congr_right fun hzp ↦ exists_congr fun l ↦ and_congr_right fun _ ↦
          exists_congr fun y ↦ ⟨fun ⟨_, he⟩ ↦ he,
            fun he ↦ ⟨TransitiveModel.trans (ran_mem (hρ 1)) (mem_ran.mpr ⟨l, he ▸ hzp⟩), he⟩⟩
      · exact ⟨fun h ↦ (hz (TransitiveModel.trans hr h)).elim,
          fun h ↦ (hz (TransitiveModel.trans hrm h)).elim⟩
    · intro he z _; rw [he, mem_restrict]
      exact and_congr_right fun hzp ↦ exists_congr fun l ↦ and_congr_right fun _ ↦
        exists_congr fun y ↦
          ⟨fun he' ↦ ⟨TransitiveModel.trans (ran_mem (hρ 1)) (mem_ran.mpr ⟨l, he' ▸ hzp⟩), he'⟩,
           And.right⟩
  constructor
  · rintro ⟨hd, hall⟩
    refine ⟨fun j hj ↦ ?_, fun j hj ↦ ?_⟩
    · have hjm : j ∈ N := TransitiveModel.trans (dom_mem (hρ 2)) hj
      exact (hmem_dom_iff (ρ 1) (hρ 1) j hjm).mpr
        (hd j hjm ((hmem_dom_iff (ρ 2) (hρ 2) j hjm).mp hj))
    · have hjm : j ∈ N := TransitiveModel.trans (dom_mem (hρ 2)) hj
      obtain ⟨r, hrm, hriff, hmem⟩ :=
        hall j hjm ((hmem_dom_iff (ρ 2) (hρ 2) j hjm).mp hj)
      rw [← (hres_iff j hjm r hrm).mp hriff]
      exact hmem
  · rintro ⟨hd, hall⟩
    refine ⟨fun j hjm hj ↦ (hmem_dom_iff (ρ 1) (hρ 1) j hjm).mp
        (hd ((hmem_dom_iff (ρ 2) (hρ 2) j hjm).mpr hj)),
      fun j hjm hj ↦ ⟨restrict (ρ 1) j, restrict_mem (hρ 1) hjm,
        (hres_iff j hjm _ (restrict_mem (hρ 1) hjm)).mpr rfl,
        hall j ((hmem_dom_iff (ρ 2) (hρ 2) j hjm).mpr hj)⟩⟩

/-- Any prefix `I : PairIter (widePlanOfPrep hG hord) (B₀.lift hsub_ground) f i`
over a ground forcing poset `B₀ : ForcingPoset M₀.carrier` whose book
`restrict f i` already lies in `d.earlier hG = M₀[G ↾ i]` satisfies `I.Prepared`. -/
theorem pair_prepared_of_book_in_earlier {hD : D ∈ M₀.carrier}
    (hG : IsGeneric (prep hD true) G) (hord : D.IsOrdinal)
    {B₀ : ForcingPoset M₀.carrier}
    {hi : i ∈ M₀.carrier} (hsub : i ⊆ D)
    (I : PairIter (widePlanOfPrep hG hord)
      (B₀.lift (subset_genericExtension (prep hD true) hG.one_mem)) f i)
    (hbook : restrict f i ∈ (Division.cut hD hi hsub |>.earlier hG).carrier) :
    I.Prepared := by
  let d := Division.cut hD hi hsub
  let C := widePlanOfPrep hG hord
  let M := M₀.extend (prep hD true) hG
  let N := d.earlier hG
  have hover : ClosedOver N M := d.over hG
  have hfix : CaptureStart.FixedCounts N.carrier M.carrier := hover.fixed
  have hM₀N : M₀.carrier ⊆ N.carrier := (d.earlier_fixed hG).sub
  have hhi_N : i ∈ N.carrier := hM₀N hi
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
    have hanc_N : anchors (d.first hG) ∈ N.carrier := (generic_system (d.first hG)).mem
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
        have hdom_N : IsCountableIn N.carrier (dom p) := hfix.down (dom_mem hp_N) hv.countable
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
  have hrel_eq : I.rel = ZFSet.pairSep (fun x y ↦
      ∃ a ∈ B₀.P, ∃ p ∈ C.pool i, ∃ b ∈ B₀.P, ∃ q ∈ C.pool i,
        x = ZFSet.pair a p ∧ y = ZFSet.pair b q ∧ (B₀.lift hM₀N).Le a b ∧
        PairExtends (restrict f i) a p q)
      (ZFSet.prod B₀.P (C.pool i)) (ZFSet.prod B₀.P (C.pool i)) := by
    ext z; change z ∈ ZFSet.pairSep _ _ _ ↔ z ∈ ZFSet.pairSep _ _ _
    simp only [ZFSet.mem_pairSep]
    refine exists_congr fun x ↦ and_congr_right fun _ ↦
      exists_congr fun y ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦
      exists_congr fun a ↦ and_congr_right fun _ ↦
      exists_congr fun p ↦ and_congr_right fun _ ↦
      exists_congr fun b ↦ and_congr_right fun _ ↦
      exists_congr fun q ↦ and_congr_right fun hq ↦
      and_congr_right fun _ ↦ and_congr_right fun _ ↦
      and_congr_right fun _ ↦ pairExtends_congr fun k hk ↦ ?_
    exact (apply_restrict I.fn (I.domain ((mem_pool.mp hq).bound hk))
      ((mem_pool.mp hq).bound hk)).symm
  have hBN : B₀.P ∈ N.carrier := hM₀N B₀.P_mem
  have hBleN : B₀.le ∈ N.carrier := hM₀N B₀.le_mem
  have hProdN : ZFSet.prod B₀.P (C.pool i) ∈ N.carrier := prod_mem hBN h_pool_eq.1
  have hrel_N : I.rel ∈ N.carrier := by
    rw [hrel_eq]
    have _ := h_pool_eq.1
    have hld := CapturePatterns.le_def (B₀.lift hM₀N)
    have hpd := def_pairExtends_in hbook
    exact pairSep_mem (by zfdef [hld, hpd]) hProdN hProdN
  let P_N : ForcingPoset N.carrier :=
    { P := ZFSet.prod B₀.P (C.pool i)
      le := I.rel
      one := I.poset.one
      P_mem := hProdN
      le_mem := hrel_N
      one_mem := pair_mem (hM₀N B₀.one_mem) (empty_mem N.carrier)
      one_mem_P := I.poset.one_mem_P
      le_subset := I.poset.le_subset
      le_refl := I.poset.le_refl
      le_trans := I.poset.le_trans
      le_one := I.poset.le_one }
  refine ⟨N, hover, P_N, CaptureWide.poset_eq rfl rfl rfl,
    fun H hH ↦ closedOver_earlier_tail hG hord (hi := hi) hsub hH⟩

/-- Combine `pair_prepared_of_book_in_earlier` with `HasCCC` to obtain `I.Safe`. -/
theorem pair_safe_of_book_in_earlier {hD : D ∈ M₀.carrier}
    (hG : IsGeneric (prep hD true) G) (hord : D.IsOrdinal)
    {B₀ : ForcingPoset M₀.carrier}
    {hi : i ∈ M₀.carrier} (hsub : i ⊆ D)
    (I : PairIter (widePlanOfPrep hG hord)
      (B₀.lift (subset_genericExtension (prep hD true) hG.one_mem)) f i)
    (hbook : restrict f i ∈ (Division.cut hD hi hsub |>.earlier hG).carrier)
    (hccc : HasCCC (M₀.extend (prep hD true) hG).carrier I.poset) :
    I.Safe :=
  ⟨pair_prepared_of_book_in_earlier hG hord (hi := hi) hsub I hbook, hccc⟩

/-- At any nonzero limit cut `δ ⊆ D`, if every earlier stage `j ∈ δ` has its
restricted book in `M₀[G ↾ j]` and ccc prefix forcing, then `I.poset` has
`HasCCC` via `I.limit_ccc_of_coverage`. -/
theorem pair_limit_ccc_of_earlier_books {hD : D ∈ M₀.carrier}
    (hG : IsGeneric (prep hD true) G) (hord : D.IsOrdinal)
    {B₀ : ForcingPoset M₀.carrier} {f₀ : ZFSet.{u}}
    (I : PairIter (widePlanOfPrep hG hord)
      (B₀.lift (subset_genericExtension (prep hD true) hG.one_mem)) f δ)
    (I₀ : (widePlanOfPrep hG hord).Iter f₀ δ)
    (h0 : (∅ : ZFSet.{u}) ∈ δ) (hlim : ∀ j ∈ δ, insert j j ∈ δ)
    (hbook₀ : restrict f₀ ∅ ∈ (Division.cut hD (empty_mem M₀.carrier)
      (ZFSet.empty_subset D) |>.earlier hG).carrier)
    (hbooks : ∀ j (hj : j ∈ δ) (hj₀ : j ∈ M₀.carrier),
      restrict f j ∈ (Division.cut hD hj₀ (fun _ h ↦ I.sub (I.ord.isTransitive j hj h))
        |>.earlier hG).carrier)
    (hsub_M₀ : ∀ j ∈ δ, j ∈ M₀.carrier)
    (hcccs : ∀ j (hj : j ∈ δ),
      HasCCC (M₀.extend (prep hD true) hG).carrier (I.stage j hj).poset) :
    HasCCC (M₀.extend (prep hD true) hG).carrier I.poset :=
  I.limit_ccc_of_coverage I₀ h0 hlim
    (prepared_of_book_in_earlier hG hord (hi := empty_mem M₀.carrier) (ZFSet.empty_subset D)
      (I₀.stage ∅ h0) hbook₀)
    fun j hj ↦ pair_safe_of_book_in_earlier hG hord (hi := hsub_M₀ j hj)
      (fun _ h ↦ I.sub (I.ord.isTransitive j hj h))
      (I.stage j hj) (hbooks j hj (hsub_M₀ j hj)) (hcccs j hj)

/-- Variant of `pair_limit_ccc_of_earlier_books` that automatically constructs
the indiscrete base iteration `I₀` via `exists_trivialBaseIter`. -/
theorem pair_limit_ccc_of_earlier_books' {hD : D ∈ M₀.carrier}
    (hG : IsGeneric (prep hD true) G) (hord : D.IsOrdinal)
    {B₀ : ForcingPoset M₀.carrier}
    (I : PairIter (widePlanOfPrep hG hord)
      (B₀.lift (subset_genericExtension (prep hD true) hG.one_mem)) f δ)
    (h0 : (∅ : ZFSet.{u}) ∈ δ) (hlim : ∀ j ∈ δ, insert j j ∈ δ)
    (hbooks : ∀ j (hj : j ∈ δ) (hj₀ : j ∈ M₀.carrier),
      restrict f j ∈ (Division.cut hD hj₀ (fun _ h ↦ I.sub (I.ord.isTransitive j hj h))
        |>.earlier hG).carrier)
    (hsub_M₀ : ∀ j ∈ δ, j ∈ M₀.carrier)
    (hcccs : ∀ j (hj : j ∈ δ),
      HasCCC (M₀.extend (prep hD true) hG).carrier (I.stage j hj).poset) :
    HasCCC (M₀.extend (prep hD true) hG).carrier I.poset := by
  obtain ⟨f₀, I₀, hres₀⟩ := exists_trivialBaseIter I.mem I.ord I.sub
  have hbook₀ : restrict f₀ ∅ ∈ (Division.cut hD (empty_mem M₀.carrier)
      (ZFSet.empty_subset D) |>.earlier hG).carrier := by
    rw [hres₀]; exact empty_mem _
  exact pair_limit_ccc_of_earlier_books hG hord I I₀ h0 hlim hbook₀ hbooks hsub_M₀ hcccs

end TopologyByExample.Forcing.CaptureWideModels
