/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Symmetry.Chain

/-!
# Invariance of pattern orders, discrete lifts, and horizontal support bounds

Under a ground bijection `π : κ ↔ κ` fixing a limit ordinal `a < κ` pointwise:

1. For every `i ⊆ a`, the token image of `tailSet κ i` is literally unchanged under
   `actTok V κ π`, and the token-indexed pattern family `Bij.relabelSet tok B` is
   literally unchanged under `actSym V κ π`. Hence `record (d.patPoset hi)` is equal
   for all `i ⊆ a`.
2. If `π` maps a ground subset `C ⊆ κ \ a` into `oddSet κ \ oddSet a`, then sending
   each pattern `t` supported in `C` to `pack ∅ (relabel π (relabel (inv tok) t))`
   gives a compatibility-reflecting lift into the rearranged horizontal quotient.
3. For any family of `ChainData` indexed by `symPrep`-generics with a single `R`-name
   for `E_table`, CH and `symPrep_noNew` bound each proper horizontal cut inside a
   ground pool of size at most `ℵ₁`, so `exists_deciding_bound` produces a ground
   function `f : κ → κ` such that agreement on `symSupport p ⊆ a` at any long limit
   `a < κ` closed under `f` forces `record (d.horPoset hi) = record (d'.horPoset hi')`
   for all `i ⊆ a`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureSymmetry

open TransitiveModel TreePoset CapturePatterns CaptureHorizontal
open CaptureStages CaptureMixed

variable {M : CTM.{u}} {G G' : Set ZFSet.{u}}

/-! ### Token-image and pattern-order invariance -/

/-- If `π` fixes a limit ordinal `a ⊆ κ` pointwise, then `π` fixes `tailSet κ i` setwise
for every `i ⊆ a`, so `tok'` and `tok` produce the exact same image on `tailSet κ i`. -/
theorem img_tok_tailSet_eq {κ a i π : ZFSet.{u}} {H : Set ZFSet.{u}}
    (hκ : κ ∈ M.carrier) (_hκ_lim : IsLimitOrdinal κ)
    (ha_lim : IsLimitOrdinal a) (_ha_sub : a ⊆ κ) (hia : i ⊆ a)
    (hπ : Bij M.carrier κ κ π) (hfix : ∀ α ∈ a, ZFSet.pair α α ∈ π)
    (hH : IsGeneric (tokPoset M.carrier κ hκ) H)
    (hH' : IsGeneric (tokPoset M.carrier κ hκ) (actTok M.carrier κ π '' H)) :
    Bij.img (tokGraph M.carrier κ (actTok M.carrier κ π '' H)) (tailSet κ i) =
      Bij.img (tokGraph M.carrier κ H) (tailSet κ i) := by
  have ht := tokGraph_bij hH
  have ht' := tokGraph_bij hH'
  have hused_sub : usedSet i ⊆ a := fun x hx ↦
    usedSet_limit ha_lim ▸ usedSet_mono hia hx
  have hπ_tail {ξ η : ZFSet.{u}} (hp : ZFSet.pair ξ η ∈ π) :
      ξ ∈ tailSet κ i ↔ η ∈ tailSet κ i := by
    have hξκ := (ZFSet.pair_mem_prod.mp (hπ.inj.1.1 hp)).1
    have hηκ := (ZFSet.pair_mem_prod.mp (hπ.inj.1.1 hp)).2
    constructor
    · intro hξ
      obtain ⟨-, hni⟩ := ZFSet.mem_sdiff.mp hξ
      refine ZFSet.mem_sdiff.mpr ⟨hηκ, fun hηi ↦ hni ?_⟩
      have he := hπ.inj.2 ξ hξκ η hηκ η hηκ hp (hfix η (hused_sub hηi))
      exact he ▸ hηi
    · intro hη
      obtain ⟨-, hni⟩ := ZFSet.mem_sdiff.mp hη
      refine ZFSet.mem_sdiff.mpr ⟨hξκ, fun hξi ↦ hni ?_⟩
      have he := (isFunction_of_isFunc hπ.inj.1).2 ξ η ξ hp (hfix ξ (hused_sub hξi))
      exact he ▸ hξi
  ext t
  rw [ht'.mem_img, ht.mem_img]
  constructor
  · rintro ⟨η, hη, hηt⟩
    obtain ⟨ξ, -, hξη⟩ := hπ.onto η (ZFSet.mem_sdiff.mp hη).1
    have he := (pair_mem_tokGraph.mp hηt).2.trans (tokVal_actTok (hκ := hκ) hπ hξη)
    exact ⟨ξ, (hπ_tail hξη).mpr hη, pair_mem_tokGraph.mpr
      ⟨(ZFSet.pair_mem_prod.mp (hπ.inj.1.1 hξη)).1, he⟩⟩
  · rintro ⟨ξ, hξ, hξt⟩
    obtain ⟨η, hξη, -⟩ := hπ.inj.1.2 ξ (ZFSet.mem_sdiff.mp hξ).1
    have he := (pair_mem_tokGraph.mp hξt).2.trans (tokVal_actTok (hκ := hκ) hπ hξη).symm
    exact ⟨η, (hπ_tail hξη).mp hξ, pair_mem_tokGraph.mpr
      ⟨(ZFSet.pair_mem_prod.mp (hπ.inj.1.1 hξη)).2, he⟩⟩

/-- When `d` and `d'` live in the same universe and share `κ`, `tokSet`, `tokSys`'s anchor
family, and `img tok (tailSet κ i)`, their `patPoset` records at `i` are literally equal. -/
@[nolint unusedArguments]
theorem pat_record_eq {V : Set ZFSet.{u}} [TransitiveModel V] {N : CTM.{u}}
    (_hN : N.carrier = V) (d d' : ChainData N)
    {i : ZFSet.{u}} (hi : i ∈ d.δ) (hi' : i ∈ d'.δ)
    (htS : d.tokSet = d'.tokSet)
    (htB : Bij.relabelSet d.tok d.B = Bij.relabelSet d'.tok d'.B)
    (himg : Bij.img d.tok (tailSet d.κ i) = Bij.img d'.tok (tailSet d'.κ i)) :
    record (d.patPoset hi) = record (d'.patPoset hi') := by
  have hP : (d.patPoset hi).P = (d'.patPoset hi').P := by
    ext s
    change s ∈ (d.tokSys.poset _).P ↔ s ∈ (d'.tokSys.poset _).P
    rw [System.mem_poset, System.mem_poset, htS, htB, himg]
  have hL : (d.patPoset hi).le = (d'.patPoset hi').le := by
    ext z
    change z ∈ ZFSet.pairSep (fun s t ↦ t ⊆ s) (d.patPoset hi).P (d.patPoset hi).P ↔
      z ∈ ZFSet.pairSep (fun s t ↦ t ⊆ s) (d'.patPoset hi').P (d'.patPoset hi').P
    rw [hP]
  have h1 : (d.patPoset hi).one = (d'.patPoset hi').one := rfl
  change triple (d.patPoset hi).P (d.patPoset hi).le (d.patPoset hi).one =
    triple (d'.patPoset hi').P (d'.patPoset hi').le (d'.patPoset hi').one
  rw [hP, hL, h1]

/-! ### Discrete lift into the rearranged quotient -/

/-- Compatibility reflection from `patPoset a` (restricted to patterns supported in `C`)
into the rearranged horizontal quotient via `pack ∅ (relabel π (relabel (inv tok) t))`. -/
theorem discrete_lift {κ a C π B : ZFSet.{u}}
    (hκ : κ ∈ M.carrier) (hκ_lim : IsLimitOrdinal κ)
    (hG : IsGeneric (symPrep M.carrier κ hκ) G)
    (hπ : Bij M.carrier κ κ π)
    (ha : a ∈ κ)
    (hπ_move : ∀ c ∈ C, ∃ β ∈ oddSet κ \ oddSet a, ZFSet.pair c β ∈ π)
    (d d' : ChainData (M.extend _ hG))
    (hd_κ : d.κ = κ) (hd'_κ : d'.κ = κ)
    (hd_B : d.B = B) (hd'_B : d'.B = Bij.relabelSet π B)
    (haδ : a ∈ d.δ) (haδ' : a ∈ d'.δ) (hκδ' : κ ∈ d'.δ)
    (I : Set ZFSet.{u}) (hi : IsGeneric (d'.horPoset haδ') I) :
    let Q := quotient (d'.hor_cut haδ' hκδ' (hκ_lim.1.subset_of_mem ha)) hi
    let T := d.patPoset haδ
    ∃ f ∈ ((M.extend _ hG).extend _ hi).carrier,
      (∀ t ∈ T.P, Bij.img (Bij.inv d.tok) (dom t) ⊆ C → apply f t ∈ Q.P) ∧
      ∀ t ∈ T.P, Bij.img (Bij.inv d.tok) (dom t) ⊆ C →
        ∀ u ∈ T.P, Bij.img (Bij.inv d.tok) (dom u) ⊆ C →
          Q.Compat (apply f t) (apply f u) → T.Compat t u := by
  let N := M.extend _ hG
  let : TransitiveModel N.carrier := N.model
  let W := (N.extend _ hi).carrier
  let : TransitiveModel W := (N.extend _ hi).model
  have hMN : M.carrier ⊆ N.carrier := subset_genericExtension _ hG.one_mem
  have hNW : N.carrier ⊆ W := subset_genericExtension _ hi.one_mem
  have hπN : Bij N.carrier κ κ π := bij_lift hMN hπ
  let Q := quotient (d'.hor_cut haδ' hκδ' (hκ_lim.1.subset_of_mem ha)) hi
  let T := d.patPoset haδ
  let mapT (t : ZFSet.{u}) : ZFSet.{u} :=
    CaptureJoint.pack ∅ (Bij.relabel π (Bij.relabel (Bij.inv d.tok) t))
  have hre_mem (t : ZFSet.{u}) (ht : t ∈ T.P) :
      Bij.relabel (Bij.inv d.tok) t ∈
        (d.S.poset (tailSet_mem d.κ_mem (TransitiveModel.trans d.δ_mem haδ))).P := by
    have hm := d.pat_orderMatch haδ
    obtain ⟨s, ⟨hs, he⟩, -⟩ := hm.backward t ht
    have hsp := (System.mem_poset.mp hs).1
    have hsd := d.S.dom_subset hsp
    have hsf := (d.S.function hsp).1
    have hinv := d.tok_bij.relabel_inv_relabel hsd hsf
    rwa [he, hinv]
  have hrel_π_mem (s : ZFSet.{u}) (hs : s ∈ patterns N.carrier d.κ d.B false) :
      Bij.relabel π s ∈ patterns N.carrier d'.κ d'.B false := by
    obtain ⟨dκ, dB, dS⟩ := (⟨hd_κ, hd_B, d.S⟩ : d.κ = κ ∧ d.B = B ∧ System N.carrier d.κ d.B false)
    rw [dκ, dB] at hs dS
    rw [hd'_κ, hd'_B]
    have hm := hπN.map_orderMatch dS (hMN hκ) (fun _ h ↦ h)
    have h_pat_mem : s ∈ (dS.poset (hMN hκ)).P :=
      System.mem_poset.mpr ⟨hs, dS.dom_subset hs⟩
    obtain ⟨q, ⟨hq, rfl⟩, -⟩ := hm.forward s h_pat_mem
    exact (System.mem_poset.mp hq).1
  have hmapT_Q (t : ZFSet.{u}) (ht : t ∈ T.P)
      (hC : Bij.img (Bij.inv d.tok) (dom t) ⊆ C) : mapT t ∈ Q.P := by
    have hs := hre_mem t ht
    have hsp := (System.mem_poset.mp hs).1
    have hsd : dom (Bij.relabel (Bij.inv d.tok) t) ⊆ C := by
      have htd := d.tokSys.dom_subset (System.mem_poset.mp ht).1
      rwa [d.tok_bij.symm.dom_relabel htd]
    have hsd_κ : dom (Bij.relabel (Bij.inv d.tok) t) ⊆ κ :=
      fun x hx ↦ hd_κ ▸ d.S.dom_subset hsp hx
    have hq_dom : dom (Bij.relabel π (Bij.relabel (Bij.inv d.tok) t)) ⊆
        oddSet κ \ oddSet a := by
      rw [hπN.dom_relabel hsd_κ]
      intro β hβ
      obtain ⟨c, hc, hcβ⟩ := hπN.mem_img.mp hβ
      obtain ⟨β', hβ', hcβ'⟩ := hπ_move c (hsd hc)
      have heq := (isFunction_of_isFunc hπN.inj.1).2 c β β' hcβ hcβ'
      exact heq ▸ hβ'
    have hq_pat : Bij.relabel π (Bij.relabel (Bij.inv d.tok) t) ∈
        (d'.discPoset hκδ').P := by
      refine System.mem_poset.mpr ⟨d'.S.mem_patterns.mpr ?_, fun β hβ ↦ ?_⟩
      · exact d'.S.mem_patterns.mp (hrel_π_mem _ hsp)
      · exact hd'_κ.symm ▸ (ZFSet.mem_sdiff.mp (hq_dom hβ)).1
    have hq_res : restrict (Bij.relabel π (Bij.relabel (Bij.inv d.tok) t)) (oddSet a) = ∅ := by
      ext z
      refine ⟨fun hz ↦ ?_, fun hz ↦ (ZFSet.notMem_empty _ hz).elim⟩
      obtain ⟨hzq, β, hβa, v, rfl⟩ := mem_restrict.mp hz
      have hβd : β ∈ Bij.img π (dom (Bij.relabel (Bij.inv d.tok) t)) := by
        rw [← hπN.dom_relabel hsd_κ]
        exact mem_dom.mpr ⟨v, hzq⟩
      obtain ⟨c, hc, hcβ⟩ := hπN.mem_img.mp hβd
      obtain ⟨β', hβ', hcβ'⟩ := hπ_move c (hsd hc)
      have heq := (isFunction_of_isFunc hπN.inj.1).2 c β β' hcβ hcβ'
      exact ((ZFSet.mem_sdiff.mp hβ').2 (heq ▸ hβa)).elim
    obtain ⟨I₁, I₂, hI₁, hI₂, -, -, hsplit⟩ := CaptureJoint.split_generic hi
    refine (d'.mem_quotient_iff haδ' hκδ' (hκ_lim.1.subset_of_mem ha) hi hsplit
      (d'.realIter hκδ').poset.one_mem_P hq_pat).mpr ?_
    have hr1 : restrict (d'.realIter hκδ').poset.one a = (d'.realIter haδ').poset.one := by
      ext z; simp [restrict, CaptureIteration.Plan.Iter.poset]
    rw [hq_res, hr1]
    exact ⟨hI₁.one_mem, hI₂.one_mem⟩
  -- Build the graph `f` inside `W`.
  have hdef_map : Definable2 W (fun t y ↦
      ∃ s ∈ W, s = Bij.relabel (Bij.inv d.tok) t ∧
      ∃ q ∈ W, q = Bij.relabel π s ∧ y = CaptureJoint.pack ∅ q) := by
    have hinvW : Bij W d.tokSet d.κ (Bij.inv d.tok) := bij_lift hNW d.tok_bij.symm
    have hπW : Bij W κ κ π := bij_lift hNW hπN
    have hd1 := hinvW.definable_relabel
    have hd2 := hπW.definable_relabel
    have hem : (∅ : ZFSet.{u}) ∈ W := empty_mem _
    zfdef [hd1, hd2, CaptureJoint.pack_def (V := W), CaptureJoint.pack_internal (V := W)]
  let f := ZFSet.pairSep (fun t y ↦ y = mapT t) T.P Q.P
  have hf_def : Definable2 W (fun t y ↦ y = mapT t) := hdef_map.of_iff fun ρ hρ ↦ by
    have hinvW : Bij W d.tokSet d.κ (Bij.inv d.tok) := bij_lift hNW d.tok_bij.symm
    have hπW : Bij W κ κ π := bij_lift hNW hπN
    constructor
    · rintro ⟨_, -, rfl, _, -, rfl, hy⟩; exact hy
    · intro hy
      have hs := hinvW.relabel_mem (hρ 0)
      exact ⟨_, hs, rfl, _, hπW.relabel_mem hs, rfl, hy⟩
  have hfm : f ∈ W := pairSep_mem hf_def (hNW T.P_mem) Q.P_mem
  have happ {t : ZFSet.{u}} (ht : t ∈ T.P) (hC : Bij.img (Bij.inv d.tok) (dom t) ⊆ C) :
      apply f t = mapT t :=
    apply_eq_of_mem
      ⟨fun z hz ↦ by
          obtain ⟨a, -, b, -, he, -⟩ := ZFSet.mem_pairSep.mp hz
          exact ⟨a, b, he⟩,
       fun _ _ _ h₁ h₂ ↦ (Filling.pair_mem_pairSep.mp h₁).2.2.trans
         (Filling.pair_mem_pairSep.mp h₂).2.2.symm⟩
      (Filling.pair_mem_pairSep.mpr ⟨ht, hmapT_Q t ht hC, rfl⟩)
  refine ⟨f, hfm, fun t ht hC ↦ (happ ht hC).symm ▸ hmapT_Q t ht hC,
    fun t ht hCt u hu hCu hcompat ↦ ?_⟩
  rw [happ ht hCt, happ hu hCu] at hcompat
  obtain ⟨w, hwQ, hwt, hwu⟩ := hcompat
  have hwt' := (CaptureMixed.quotient_le (d'.hor_cut haδ' hκδ' (hκ_lim.1.subset_of_mem ha))
    hi).mp hwt
  have hwu' := (CaptureMixed.quotient_le (d'.hor_cut haδ' hκδ' (hκ_lim.1.subset_of_mem ha))
    hi).mp hwu
  obtain ⟨p, hp, q, hq, rfl⟩ := CaptureJoint.mem_points.mp ((mem_quotient _ hi).mp hwt'.1).1
  have hqt := (CaptureJoint.product_le.mp hwt'.2.2).2
  have hqu := (CaptureJoint.product_le.mp hwu'.2.2).2
  -- Pull compatibility back along `π⁻¹` and then `tok`.
  have hst := hre_mem t ht
  have hsu := hre_mem u hu
  have hst_p := (System.mem_poset.mp hst).1
  have hsu_p := (System.mem_poset.mp hsu).1
  have hqt_sub : Bij.relabel π (Bij.relabel (Bij.inv d.tok) t) ⊆ q := (System.le_iff.mp hqt).2.2
  have hqu_sub : Bij.relabel π (Bij.relabel (Bij.inv d.tok) u) ⊆ q := (System.le_iff.mp hqu).2.2
  have hagree_s : Agree (Bij.relabel (Bij.inv d.tok) t) (Bij.relabel (Bij.inv d.tok) u) := by
    intro c v₁ v₂ h₁ h₂
    have hcκ : c ∈ κ := hd_κ ▸ d.S.dom_subset hst_p (mem_dom.mpr ⟨v₁, h₁⟩)
    obtain ⟨β, hcβ, -⟩ := hπN.inj.1.2 c hcκ
    exact (d'.S.function (System.mem_poset.mp hq).1).2 β v₁ v₂
      (hqt_sub (hπN.pair_mem_relabel.mpr ⟨c, hcβ, h₁⟩))
      (hqu_sub (hπN.pair_mem_relabel.mpr ⟨c, hcβ, h₂⟩))
  have hsu_u := d.S.union hst_p hsu_p hagree_s
  have hdom_u : dom (Bij.relabel (Bij.inv d.tok) t ∪ Bij.relabel (Bij.inv d.tok) u) ⊆
      tailSet d.κ a := by
    intro c hc
    obtain ⟨v, hv⟩ := mem_dom.mp hc
    exact (ZFSet.mem_union.mp hv).elim
      (fun h ↦ (System.mem_poset.mp hst).2 (mem_dom.mpr ⟨v, h⟩))
      (fun h ↦ (System.mem_poset.mp hsu).2 (mem_dom.mpr ⟨v, h⟩))
  have hcomp_s : (d.S.poset (tailSet_mem d.κ_mem (TransitiveModel.trans d.δ_mem haδ))).Compat
      (Bij.relabel (Bij.inv d.tok) t) (Bij.relabel (Bij.inv d.tok) u) :=
    ⟨_, System.mem_poset.mpr ⟨hsu_u, hdom_u⟩,
      System.le_iff.mpr ⟨System.mem_poset.mpr ⟨hsu_u, hdom_u⟩, hst,
        fun _ h ↦ ZFSet.mem_union.mpr (.inl h)⟩,
      System.le_iff.mpr ⟨System.mem_poset.mpr ⟨hsu_u, hdom_u⟩, hsu,
        fun _ h ↦ ZFSet.mem_union.mpr (.inr h)⟩⟩
  obtain ⟨r, hr, hrt, hru⟩ := hcomp_s
  have hm := d.pat_orderMatch haδ
  obtain ⟨rt, ⟨hrt_P, hrt_R⟩, -⟩ := hm.forward r hr
  have ht_eq : Bij.relabel d.tok (Bij.relabel (Bij.inv d.tok) t) = t := by
    have h := d.tok_bij.symm.relabel_inv_relabel (d.tokSys.dom_subset (System.mem_poset.mp ht).1)
      (d.tokSys.function (System.mem_poset.mp ht).1).1
    rwa [inv_inv d.tok_bij] at h
  have hu_eq : Bij.relabel d.tok (Bij.relabel (Bij.inv d.tok) u) = u := by
    have h := d.tok_bij.symm.relabel_inv_relabel (d.tokSys.dom_subset (System.mem_poset.mp hu).1)
      (d.tokSys.function (System.mem_poset.mp hu).1).1
    rwa [inv_inv d.tok_bij] at h
  exact ⟨rt, hrt_P,
    (hm.order r hr _ hst rt hrt_P t ht hrt_R ht_eq.symm).mp hrt,
    (hm.order r hr _ hsu rt hrt_P u hu hrt_R hu_eq.symm).mp hru⟩

/-! ### Support bound for proper horizontal cuts -/

/-- Under CH in `M`, for any `j ∈ ω₂^M`, every condition in `d.horPoset j` lies in a fixed
ground pool `U_j ∈ M` of size at most `ℵ₁` (because `symPrep` adds no new countable subsets). -/
theorem exists_ground_hor_pool (hCH : CHIn M.carrier) {κ j : ZFSet.{u}}
    (hκ : κ ∈ M.carrier) (hj : j ∈ aleph2In M.carrier) :
    ∃ U ∈ M.carrier, HasInjectionIn M.carrier U (aleph1In M.carrier) ∧
      ∀ G (hG : IsGeneric (symPrep M.carrier κ hκ) G) (d : ChainData (M.extend _ hG)),
        ∀ hjδ : j ∈ d.δ, (d.horPoset hjδ).P ⊆ U := by
  have hjm := TransitiveModel.trans aleph2In_mem hj
  have ha1 := aleph1In_mem (M := M.carrier)
  have hj_sz : HasInjectionIn M.carrier j (aleph1In M.carrier) :=
    hasInjectionIn_of_mem_cardSuccIn ha1 hj
  have h_real_cod := prod_mem ha1 ha1
  have h_real_dom := prod_mem hjm h_real_cod
  have h_real_sz : HasInjectionIn M.carrier (ZFSet.prod j (ZFSet.prod (aleph1In M.carrier)
      (aleph1In M.carrier))) (aleph1In M.carrier) :=
    size_product 1 hjm h_real_cod hj_sz (size_product 1 ha1 ha1
      (hasInjectionIn_refl ha1) (hasInjectionIn_refl ha1))
  let U_r := TreePoset.ctbl M.carrier
    (ZFSet.prod j (ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier)))
  have hUr_m : U_r ∈ M.carrier := TreePoset.ctbl_mem h_real_dom
  have hUr_sz : HasInjectionIn M.carrier U_r (aleph1In M.carrier) :=
    size_countable_subsets 0 hCH h_real_dom h_real_sz
  have h_disc_dom := prod_mem (oddSet_mem hjm) ha1
  have h_odd_sz : HasInjectionIn M.carrier (oddSet j) (aleph1In M.carrier) := by
    have hod : Definable2 M.carrier (fun y α ↦ y = oddIdx α) :=
      (definable_oddIdx (V := M.carrier)).reindex (fun | 0 => 1 | 1 => 0 | _ => 0)
    let inv_o := ZFSet.pairSep (fun y α ↦ y = oddIdx α) (oddSet j) j
    refine hasInjectionIn_trans (oddSet_mem hjm) hjm ha1
      ⟨inv_o, pairSep_mem hod (oddSet_mem hjm) hjm,
        ⟨Filling.pairSep_subset, fun y hy ↦ by
          obtain ⟨α, hα, rfl⟩ := mem_oddSet.mp hy
          exact ⟨α, Filling.pair_mem_pairSep.mpr ⟨hy, hα, rfl⟩, fun β hβ ↦
            oddIdx_inj (isOrdinal_aleph2In.mem (isOrdinal_aleph2In.mem_trans
              (Filling.pair_mem_pairSep.mp hβ).2.1 hj))
              (isOrdinal_aleph2In.mem (isOrdinal_aleph2In.mem_trans hα hj))
              (Filling.pair_mem_pairSep.mp hβ).2.2.symm⟩⟩,
        fun _ _ _ _ _ _ h₁ h₂ ↦
          (Filling.pair_mem_pairSep.mp h₁).2.2.trans (Filling.pair_mem_pairSep.mp h₂).2.2.symm⟩
      hj_sz
  let U_d := TreePoset.ctbl M.carrier (ZFSet.prod (oddSet j) (aleph1In M.carrier))
  have hUd_m : U_d ∈ M.carrier := TreePoset.ctbl_mem h_disc_dom
  have hUd_sz : HasInjectionIn M.carrier U_d (aleph1In M.carrier) :=
    size_countable_subsets 0 hCH h_disc_dom
      (size_product 1 (oddSet_mem hjm) ha1 h_odd_sz (hasInjectionIn_refl ha1))
  let U := insert (∅ : ZFSet.{u}) (ZFSet.prod U_r U_d)
  have hUm : U ∈ M.carrier := insert_mem (empty_mem _) (prod_mem hUr_m hUd_m)
  have hUsz : HasInjectionIn M.carrier U (aleph1In M.carrier) := by
    have hp := size_product 1 hUr_m hUd_m hUr_sz hUd_sz
    have hsing : U = {∅} ∪ ZFSet.prod U_r U_d := by
      ext z; simp [U, ZFSet.mem_insert_iff, ZFSet.mem_union]
    rw [hsing]
    exact hasInjectionIn_union_of_card ha1 isCardinalIn_aleph1In omega_subset_aleph1In
      (singleton_mem (empty_mem _)) (prod_mem hUr_m hUd_m)
      (hasInjectionIn_trans (singleton_mem (empty_mem _)) omega_mem ha1
        (isCountableIn_singleton (empty_mem _))
        (hasInjectionIn_of_subset omega_mem omega_subset_aleph1In)) hp
  refine ⟨U, hUm, hUsz, fun G hG d hjδ x hx ↦ ?_⟩
  let W := (M.extend _ hG).carrier
  let : TransitiveModel W := (M.extend _ hG).model
  have h1_eq : aleph1In W = aleph1In M.carrier :=
    countablyClosed_aleph1In_eq M _ (symPrep_closed hκ) hG
  obtain ⟨r, hr, q, hq, rfl⟩ := CaptureJoint.mem_points.mp hx
  have hrv := (d.realIter hjδ).mem_iff.mp hr
  have hqp := (System.mem_poset.mp hq).1
  have hr_sub : r ⊆ ZFSet.prod j (ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier)) :=
    fun z hz ↦ by
      obtain ⟨α, _, e, he, rfl⟩ := ZFSet.mem_prod.mp (hrv.sub hz)
      obtain ⟨n, hn, ξ, hξ, rfl⟩ := ZFSet.mem_prod.mp he
      rw [h1_eq] at hξ
      exact ZFSet.pair_mem_prod.mpr ⟨hrv.bound (mem_dom.mpr ⟨ZFSet.pair n ξ, hz⟩),
        ZFSet.pair_mem_prod.mpr ⟨omega_subset_aleph1In hn, hξ⟩⟩
  have hr_cnt : IsCountableIn W r := by
    let g := ZFSet.pairSep (fun z α ↦ ∃ e ∈ W, z = ZFSet.pair α e) r (dom r)
    have hgm : g ∈ W := pairSep_mem (by
      have hd := dom_mem hrv.mem; zfdef) hrv.mem (dom_mem hrv.mem)
    refine isCountableIn_of_hasInjectionIn hrv.mem (dom_mem hrv.mem) ⟨g, hgm, ?_⟩ hrv.countable
    refine ⟨⟨Filling.pairSep_subset, fun z hz ↦ ?_⟩, fun z₁ hz₁ z₂ hz₂ α _ h₁ h₂ ↦ ?_⟩
    · obtain ⟨α, e, rfl⟩ := hrv.fn.1 z hz
      exact ⟨α, Filling.pair_mem_pairSep.mpr
        ⟨hz, mem_dom.mpr ⟨e, hz⟩, e, snd_pair α e ▸ snd_mem (TransitiveModel.trans hrv.mem hz),
          rfl⟩,
        fun α' hα' ↦ by
          obtain ⟨e', -, he'⟩ := (Filling.pair_mem_pairSep.mp hα').2.2
          exact (ZFSet.pair_inj.mp he').1.symm⟩
    · obtain ⟨e₁, -, rfl⟩ := (Filling.pair_mem_pairSep.mp h₁).2.2
      obtain ⟨e₂, -, rfl⟩ := (Filling.pair_mem_pairSep.mp h₂).2.2
      exact congrArg (ZFSet.pair α) (hrv.fn.2 α e₁ e₂ hz₁ hz₂)
  have hr_M : r ∈ M.carrier := symPrep_noNew hκ G hG _ h_real_dom r hrv.mem hr_sub hr_cnt
  have hq_sub : q ⊆ ZFSet.prod (oddSet j) (aleph1In M.carrier) := fun z hz ↦ by
    obtain ⟨α, _, n, hn, rfl⟩ := ZFSet.mem_prod.mp
      (((mem_assignments d.κ_mem).mp (d.S.mem_patterns.mp hqp).1).2.1 hz)
    exact ZFSet.pair_mem_prod.mpr
      ⟨(System.mem_poset.mp hq).2 (mem_dom.mpr ⟨n, hz⟩), omega_subset_aleph1In hn⟩
  have hq_cnt : IsCountableIn W q :=
    assignment_countable d.κ_mem (d.S.mem_patterns.mp hqp).1
  have hq_M : q ∈ M.carrier :=
    symPrep_noNew hκ G hG _ h_disc_dom q (d.S.internal hqp) hq_sub hq_cnt
  have hrc : IsCountableIn M.carrier r :=
    (old_countable (symPrep_closed hκ) hG h_real_dom hrv.mem hr_sub hr_cnt).2
  have hqc : IsCountableIn M.carrier q :=
    (old_countable (symPrep_closed hκ) hG h_disc_dom (d.S.internal hqp) hq_sub hq_cnt).2
  unfold CaptureJoint.pack
  split_ifs
  · exact ZFSet.mem_insert _ _
  · exact ZFSet.mem_insert_of_mem _ (ZFSet.pair_mem_prod.mpr
      ⟨(TreePoset.mem_ctbl h_real_dom).mpr ⟨hr_M, hr_sub, hrc⟩,
       (TreePoset.mem_ctbl h_disc_dom).mpr ⟨hq_M, hq_sub, hqc⟩⟩)

end TopologyByExample.Forcing.CaptureSymmetry
