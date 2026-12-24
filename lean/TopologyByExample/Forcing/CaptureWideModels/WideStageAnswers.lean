/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.WideStageReduction

/-!
# Generic `Answers` preservation across successor steps for `PairIter`

We prove that `PairIter.Answers` holds unconditionally across **every**
single successor step `j → insert j j` (`L` fan, Case 1 `S` tree, and
Case 2 `C_l ↾ B` Borel) and composes across intermediate cuts:

1. `PairIter.answers_compose`: `Answers I J → Answers J K → Answers I K`
   directly via `I.supported_iff`, `seen_failure`, `seen_rho`, and
   `PairMixing.witness_compose`.
2. `PairIter.answers_step`: for any `K : PairIter C B f (insert j j)` extending
   `I = K.stage j hj` with `I.Safe`, `K.Safe`, and `GuideFixed K`, we have
   `Answers I K` (by inserting `(j, (n, ∅))` using `valid_insert_entry_pub`
   and hitting a deciding antichain spanned by a tail `y ⊆ s \ {j}`).
3. `PairIter.answers_succ`: lifts `∀ m ⊆ j, Answers J I` to
   `∀ m ⊆ insert j j, Answers J K` in a few lines.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CaptureVertices CapturePatterns CaptureEvents CaptureStart
open CaptureIteration CaptureIteration.Plan CaptureTheta

variable {M : CTM.{u}} {C : Plan M.carrier true} {B : ForcingPoset M.carrier}
  {i j k f s t T E : ZFSet.{u}} {G : Set ZFSet.{u}}

namespace PairIter

/-! ### 1. Composition of `Answers` across an intermediate cut -/

/-- Composition of pure answers across `i ⊆ j ⊆ k`, using `PairMixing.witness_compose`,
`seen_failure`, `seen_rho`, and `supported_iff`. -/
theorem answers_compose {K : PairIter C B f k} (mix : PairMixing K)
    (I : PairIter C B f i) (J : PairIter C B f j) (hij : i ⊆ j) (hjk : j ⊆ k)
    (hSafeJ : J.Safe) (hSafeK : K.Safe)
    (hIJ : Answers I J) (hJK : Answers J K) :
    Answers I K := by
  intro s hs G hG T E t hT ht hE
  by_cases hpos : K.Witness i G s E t
  · exact .inl hpos
  right
  have hρ_code : Code J.augmented T (rho C B f j k T E) := J.rho_code K hT hE.mem
  have hneg : J.Witness i G s (opposite J.augmented T (rho C B f j k T E)) t :=
    (hIJ hs hG hT ht hρ_code).resolve_left fun hw ↦
      hpos ((PairMixing.witness_compose mix I J hij hjk hSafeJ hSafeK hT ht hE hs).mp hw)
  have hneg_eq : opposite J.augmented T (rho C B f j k T E) = failure C B f k T E j := by
    rw [failure, J.neg_eq]
  rw [hneg_eq] at hneg
  have hρ_opp : Code J.augmented T (rho C B f j k T (opposite K.augmented T E)) :=
    J.rho_code K hT (opposite_code K.augmented hT hE.mem).mem
  have hs_j : C.Pattern j s := hs.tail I.mem J.mem hij
  obtain ⟨a, ha, u, hu, hresG, hmt, hsup⟩ := hneg
  have hsup' : J.Supported s (rho C B f j k T (opposite K.augmented T E)) (ZFSet.pair a u) t :=
    (J.supported_iff hSafeJ (ZFSet.pair_mem_prod.mpr ⟨ha, hu⟩) hs_j
      (TransitiveModel.trans hT ht) hρ_opp).mpr fun L hL hapL ↦ by
      have hfail_L : J.Seen s (failure C B f k T E j) L t := ⟨ZFSet.pair a u, hapL, hsup⟩
      have hnK := (J.seen_failure K hjk hSafeJ hL hs_j hT ht hE.mem).mp hfail_L
      have hKopp := (hJK hs_j hL hT ht hE).resolve_left hnK
      exact (J.seen_rho K hjk hSafeJ hL hs_j hT ht (opposite_code K.augmented hT hE.mem).mem).mpr
        hKopp
  have hJw : J.Witness i G s (rho C B f j k T (opposite K.augmented T E)) t :=
    ⟨a, ha, u, hu, hresG, hmt, hsup'⟩
  exact (PairMixing.witness_compose mix I J hij hjk hSafeJ hSafeK hT ht
    (opposite_code K.augmented hT hE.mem) hs).mp hJw

/-! ### 2. Single-step `Answers` across `j → insert j j` -/

/-- Helper: extending a `Valid j` condition `v` by a single entry `(j, e)` gives
a `Valid (insert j j)` condition extending `v` in `K.poset` whenever `v` is in
`I.poset`. -/
private theorem extend_one_le (K : PairIter C B f (insert j j)) (hj : j ∈ C.κ)
    {a v e : ZFSet.{u}} (ha : a ∈ B.P) (hv : v ∈ C.pool j) (he : e ∈ entries M.carrier true) :
    let v' := insert (ZFSet.pair j e) v
    v' ∈ C.pool (insert j j) ∧
    K.poset.Le (ZFSet.pair a v') (ZFSet.pair a v) ∧
    restrict v' j = v := by
  have hvv := mem_pool.mp hv
  have hord_j : ZFSet.IsOrdinal j := (K.ord.mem (ZFSet.mem_insert j j))
  have hnot_dom : j ∉ dom v := fun hd ↦ ZFSet.mem_irrefl j (hvv.bound hd)
  have hsub_j : j ⊆ insert j j := fun _ h ↦ ZFSet.mem_insert_of_mem _ h
  have hv'_v : C.Valid (insert j j) (insert (ZFSet.pair j e) v) :=
    PairStageData.valid_insert_entry_pub hj hvv he
  have hres : restrict (insert (ZFSet.pair j e) v) j = v := by
    ext z; constructor
    · intro hz
      obtain ⟨hz1, l, hl, y, heq⟩ := mem_restrict.mp hz
      rcases ZFSet.mem_insert_iff.mp hz1 with hz1 | hz1
      · have hlj : l = j := (ZFSet.pair_inj.mp (heq.symm.trans hz1)).1
        exact (ZFSet.mem_irrefl j (hlj ▸ hl)).elim
      · exact hz1
    · intro hz
      obtain ⟨l, y, rfl⟩ := hvv.fn.1 z hz
      exact pair_mem_restrict.mpr ⟨ZFSet.mem_insert_of_mem _ hz, hvv.bound (mem_dom.mpr ⟨y, hz⟩)⟩
  have hle : K.poset.Le (ZFSet.pair a (insert (ZFSet.pair j e) v)) (ZFSet.pair a v) := by
    refine K.le_iff.mpr ⟨ha, mem_pool.mpr hv'_v, ha, mem_pool.mpr (hvv.mono hsub_j),
      B.le_refl a ha, fun l hl ↦ ?_, fun l hl ↦ ?_⟩
    · obtain ⟨y, hy⟩ := mem_dom.mp hl
      exact mem_dom.mpr ⟨y, ZFSet.mem_insert_of_mem _ hy⟩
    · have hlj : l ∈ j := hvv.bound hl
      have hres_l : restrict (insert (ZFSet.pair j e) v) l = restrict v l := by
        ext z; simp only [mem_restrict]
        constructor
        · rintro ⟨hz, m, hm, y, heq⟩
          rcases ZFSet.mem_insert_iff.mp hz with h | h
          · have hmj : m = j := (ZFSet.pair_inj.mp (heq.symm.trans h)).1
            exact (ZFSet.mem_irrefl j (hmj ▸ hord_j.isTransitive l hlj hm)).elim
          · exact ⟨h, m, hm, y, heq⟩
        · rintro ⟨hz, m, hm, y, heq⟩
          exact ⟨ZFSet.mem_insert_of_mem _ hz, m, hm, y, heq⟩
      have happ_l : apply (insert (ZFSet.pair j e) v) l = apply v l :=
        apply_eq_of_mem hv'_v.fn (ZFSet.mem_insert_of_mem _ (pair_apply_mem hvv.fn hl))
      rw [hres_l, happ_l]
      exact (K.laws l (hsub_j hlj)).refl ha
        (hvv.cut (TransitiveModel.trans K.mem (hsub_j hlj))) (hvv.entry hl)
  exact ⟨mem_pool.mpr hv'_v, hle, hres⟩

set_option linter.longDeclaration false in
/-- Pure answers hold across **every** single successor step `j → insert j j`
(`L` fan, Case 1 `S` tree, or Case 2 `C_l ↾ B` Borel), using only `I.Safe`,
`K.Safe`, and `GuideFixed K`. -/
theorem answers_step (K : PairIter C B f (insert j j)) (hj : j ∈ insert j j)
    (hSafeI : (K.stage j hj).Safe) (hSafeK : K.Safe) (hg : GuideFixed K) :
    Answers (K.stage j hj) K := by
  let I := K.stage j hj
  have hsub : j ⊆ insert j j := fun _ h ↦ ZFSet.mem_insert_of_mem _ h
  have hjK : j ∈ C.κ := K.sub hj
  intro s hs G hG T E t hT ht hE
  by_cases hpos : K.Witness j G s E t
  · exact .inl hpos
  right
  have hfail : I.Seen s (failure C B f (insert j j) T E j) G t :=
    (I.seen_failure K hsub hSafeI hG hs hT ht hE.mem).mpr hpos
  obtain ⟨p₀, hp₀G, w₀, hw₀, hw₀s, hf₀⟩ := hfail
  obtain ⟨a₀, ha₀, u₀, hu₀, rfl⟩ := ZFSet.mem_prod.mp (hG.subset hp₀G)
  obtain ⟨n, hn, hns⟩ := hs.value hjK (ZFSet.mem_irrefl j)
  have h0_mem : (∅ : ZFSet.{u}) ∈ aleph1In M.carrier := omega_subset_aleph1In ZFSet.omega_zero
  have he₀ : ZFSet.pair n ∅ ∈ entries M.carrier true := ZFSet.pair_mem_prod.mpr ⟨hn, h0_mem⟩
  obtain ⟨A, D⟩ := K.decision hE.mem (TransitiveModel.trans hT ht)
  obtain ⟨y, hy, hys, hd⟩ := hSafeK.spans (hs.tail I.mem K.mem hsub) D
  let oppE := opposite K.augmented T E
  have hoppE_mem : oppE ∈ M.carrier := (opposite_code K.augmented hT hE.mem).mem
  let E_d := ZFSet.sep (fun p ↦ ∃ a ∈ B.P, ∃ v ∈ C.pool j, p = ZFSet.pair a v ∧
    ∃ w ∈ C.tails (insert j j), w ⊆ y ∧ ∃ ξ ∈ aleph1In M.carrier,
      CaptureEvents.Forces K.augmented oppE
        (ZFSet.pair (ZFSet.pair a (insert (ZFSet.pair j (ZFSet.pair n ξ)) v)) w) t)
    I.poset.P
  have hEd_mem : E_d ∈ M.carrier := by
    have _ := I.poset.P_mem; have _ := B.P_mem; have _ := C.pool_mem I.mem
    have _ := aleph1In_mem (M := M.carrier); have _ := C.tails_internal (insert j j) K.mem
    have _ := TransitiveModel.trans (C.sys.tail K.mem).P_mem hy
    have _ := TransitiveModel.trans C.indices_mem hn
    have _ := hoppE_mem
    have _ := TransitiveModel.trans hT ht
    have hfor : Definable3 M.carrier fun w v a ↦
        ∃ ξ ∈ aleph1In M.carrier,
          CaptureEvents.Forces K.augmented oppE
            (ZFSet.pair (ZFSet.pair a (insert (ZFSet.pair j (ZFSet.pair n ξ)) v)) w) t := by
      have _ := K.mem
      have _ := TransitiveModel.trans C.sys.coords hjK
      have _ := TransitiveModel.trans C.indices_mem hn
      have h_ins : Definable3 M.carrier fun v' ξ v ↦
          ∀ z ∈ M.carrier, z ∈ v' ↔ z = ZFSet.pair j (ZFSet.pair n ξ) ∨ z ∈ v := by zfdef
      have h_ins' : Definable3 M.carrier fun v' ξ v ↦
          v' = insert (ZFSet.pair j (ZFSet.pair n ξ)) v :=
        h_ins.of_iff fun ρ hρ ↦ by
          have hm : insert (ZFSet.pair j (ZFSet.pair n (ρ 1))) (ρ 2) ∈ M.carrier :=
            insert_mem (pair_mem (TransitiveModel.trans C.sys.coords hjK)
              (pair_mem (TransitiveModel.trans C.indices_mem hn) (hρ 1))) (hρ 2)
          dsimp only
          rw [internal_ext (hρ 0) hm]
          exact forall₂_congr fun _ _ ↦ iff_congr Iff.rfl ZFSet.mem_insert_iff.symm
      have hF : Definable1 M.carrier fun q ↦
          CaptureEvents.Forces K.augmented oppE q t := by
        zfdef [def_forces K.augmented]
      exact (by zfdef [h_ins', hF] :
        Definable3 M.carrier fun w v a ↦
          ∃ ξ ∈ aleph1In M.carrier, ∃ v' ∈ M.carrier,
            v' = insert (ZFSet.pair j (ZFSet.pair n ξ)) v ∧
            CaptureEvents.Forces K.augmented oppE (ZFSet.pair (ZFSet.pair a v') w) t
        ).of_iff fun ρ hρ ↦ exists_congr fun ξ ↦ and_congr_right fun hξ ↦
          ⟨fun ⟨_, _, he, hf⟩ ↦ he ▸ hf,
           fun hf ↦ ⟨_, insert_mem (pair_mem (TransitiveModel.trans C.sys.coords hjK)
             (pair_mem (TransitiveModel.trans C.indices_mem hn)
               (TransitiveModel.trans (aleph1In_mem (M := M.carrier)) hξ))) (hρ 1), rfl, hf⟩⟩
    exact sep_mem_of_definable (by zfdef [hfor]) I.poset.P_mem
  have hbelow : ∀ p ∈ I.poset.P, I.poset.Le p (ZFSet.pair a₀ u₀) →
      ∃ q ∈ E_d, I.poset.Le q p := by
    intro p hp hpp₀
    obtain ⟨b, hb, v, hv, rfl⟩ := ZFSet.mem_prod.mp hp
    obtain ⟨hv'_mem, hle_v, hres_v⟩ := extend_one_le K hjK hb hv he₀
    have hv'_K : ZFSet.pair b (insert (ZFSet.pair j (ZFSet.pair n ∅)) v) ∈ K.poset.P :=
      ZFSet.pair_mem_prod.mpr ⟨hb, hv'_mem⟩
    obtain ⟨x, hxA, z, hzK, h1, h2⟩ := D.max.2 (ZFSet.pair
      (ZFSet.pair b (insert (ZFSet.pair j (ZFSet.pair n ∅)) v)) y)
      (ZFSet.pair_mem_prod.mpr ⟨hv'_K, hy⟩)
    obtain ⟨p_x, hp_x, w_x, hw_x, rfl⟩ := ZFSet.mem_prod.mp (D.max.1.1 hxA)
    obtain ⟨p_z, hp_z, w_z, hw_z, rfl⟩ := ZFSet.mem_prod.mp hzK
    obtain ⟨c, hc, v₁, hv₁, rfl⟩ := ZFSet.mem_prod.mp hp_z
    obtain ⟨h1', h1y⟩ := prodPoset_le_iff.mp h1
    obtain ⟨h2', h2w⟩ := prodPoset_le_iff.mp h2
    obtain ⟨a_x, ha_x, u_x, hu_x, rfl⟩ := ZFSet.mem_prod.mp hp_x
    have hwx_y : w_x ⊆ y := hd w_x (mem_ran.mpr ⟨ZFSet.pair a_x u_x, hxA⟩)
      ((System.compat_iff hy hw_x).mp ⟨w_z, hw_z, h1y, h2w⟩)
    have hv₁_v' : K.poset.Le (ZFSet.pair c v₁)
        (ZFSet.pair b (insert (ZFSet.pair j (ZFSet.pair n ∅)) v)) := h1'
    have hdom_j : j ∈ dom v₁ := (K.le_iff.mp hv₁_v').2.2.2.2.2.1
      (mem_dom.mpr ⟨ZFSet.pair n ∅, ZFSet.mem_insert _ _⟩)
    have hent_j := (mem_pool.mp hv₁).entry hdom_j
    obtain ⟨n₁, hn₁, ξ, hξ, heq_j⟩ := ZFSet.mem_prod.mp hent_j
    have hpair_eq : ZFSet.pair j (ZFSet.pair n₁ ξ) = ZFSet.pair j (ZFSet.pair n ∅) →
        n₁ = n := fun h ↦ (ZFSet.pair_inj.mp (ZFSet.pair_inj.mp h).2).1
    have hpt_j : PairTest f j c (restrict v₁ j) (ZFSet.pair n₁ ξ) (ZFSet.pair n ∅) := by
      have h := (K.le_iff.mp hv₁_v').2.2.2.2.2.2 j
        (mem_dom.mpr ⟨ZFSet.pair n ∅, ZFSet.mem_insert _ _⟩)
      have happ_r : apply (insert (ZFSet.pair j (ZFSet.pair n ∅)) v) j = ZFSet.pair n ∅ :=
        apply_eq_of_mem (mem_pool.mp hv'_mem).fn (ZFSet.mem_insert _ _)
      rw [happ_r, heq_j] at h; exact h
    obtain ⟨m_g, ξ₁, ξ₂, he1, he2⟩ := hg j hj c hc (restrict v₁ j)
      (mem_pool.mpr ((mem_pool.mp hv₁).cut I.mem)) _ _ hpt_j
    have hn_eq : n₁ = n :=
      (ZFSet.pair_inj.mp he1).1.trans (ZFSet.pair_inj.mp he2).1.symm
    rw [hn_eq] at heq_j
    have hv₁_eq : v₁ = insert (ZFSet.pair j (ZFSet.pair n ξ)) (restrict v₁ j) := by
      refine ZFSet.ext fun z' ↦ ?_
      constructor
      · intro hz'
        obtain ⟨l, e, rfl⟩ := (mem_pool.mp hv₁).fn.1 z' hz'
        rcases ZFSet.mem_insert_iff.mp ((mem_pool.mp hv₁).bound (mem_dom.mpr ⟨e, hz'⟩)) with
          hlj | hlj
        · rw [hlj] at hz' ⊢
          have he_eq : e = ZFSet.pair n ξ :=
            (mem_pool.mp hv₁).fn.2 j e (ZFSet.pair n ξ) hz' (heq_j ▸ pair_apply_mem
              (mem_pool.mp hv₁).fn hdom_j)
          rw [he_eq]; exact ZFSet.mem_insert _ _
        · exact ZFSet.mem_insert_of_mem _ (pair_mem_restrict.mpr ⟨hz', hlj⟩)
      · intro hz'
        rcases ZFSet.mem_insert_iff.mp hz' with rfl | hz'
        · exact heq_j ▸ pair_apply_mem (mem_pool.mp hv₁).fn hdom_j
        · exact (mem_restrict.mp hz').1
    have hcv₁_res_le : I.poset.Le (ZFSet.pair c (restrict v₁ j)) (ZFSet.pair b v) := by
      have h1_res := (K.le_iff.mp hv₁_v').2.2.2.2.2.cut (mem_pool.mp hv₁).fn
        (mem_pool.mp hv'_mem).fn I.ord
      rw [hres_v] at h1_res
      exact I.le_iff.mpr ⟨hc, mem_pool.mpr ((mem_pool.mp hv₁).cut I.mem), hb, hv,
        (K.le_iff.mp hv₁_v').2.2.2.2.1, h1_res⟩
    have hmt_v₁ : CaptureIteration.Plan.Matches j (insert j j) s v₁ C.indices := by
      intro z' hz'
      obtain ⟨hzg, l, hl, m', he'⟩ := mem_restrict.mp hz'
      have hlj : l = j := by
        obtain ⟨hl1, hl2⟩ := ZFSet.mem_sdiff.mp hl
        exact (ZFSet.mem_insert_iff.mp hl1).resolve_right hl2
      rw [hlj] at he'
      obtain ⟨_, η, hη⟩ := pair_mem_guide.mp (he' ▸ hzg)
      have happ_v₁ : apply v₁ j = ZFSet.pair m' η := apply_eq_of_mem (mem_pool.mp hv₁).fn hη
      have hm_eq : m' = n := (ZFSet.pair_inj.mp (happ_v₁.symm.trans heq_j)).1
      exact (he' ▸ hm_eq ▸ hns)
    have hnot_pos : ¬ At E (ZFSet.pair (ZFSet.pair a_x u_x) w_x) t := by
      intro hpos_E
      have hwx_s : w_x ⊆ s := hwx_y.trans hys
      have hres_p0 : I.poset.Le (ZFSet.pair c (restrict v₁ j)) (ZFSet.pair a₀ u₀) :=
        hcv₁_res_le.trans hpp₀
      have h_zero_m : zfNat.{u} 0 ∈ M.carrier :=
        TransitiveModel.trans (TransitiveModel.omega_mem (M := M.carrier)) (zfNat_mem_omega 0)
      have hsing_cnt : IsCountableIn M.carrier {j} :=
        isCountableIn_of_hasInjectionIn (singleton_mem (TransitiveModel.trans C.sys.coords hjK))
          omega_mem
          ⟨ZFSet.pairSep (fun _ y ↦ y = zfNat 0) {j} ZFSet.omega.{u},
            pairSep_mem (by zfdef)
              (singleton_mem (TransitiveModel.trans C.sys.coords hjK)) omega_mem,
            ⟨Filling.pairSep_subset, fun z' hz' ↦ ⟨zfNat 0,
              Filling.pair_mem_pairSep.mpr ⟨hz', zfNat_mem_omega 0, rfl⟩,
              fun _ hy' ↦ (Filling.pair_mem_pairSep.mp hy').2.2⟩⟩,
            fun x₁ hx₁ x₂ hx₂ _ _ _ _ ↦
              (ZFSet.mem_singleton.mp hx₁).trans (ZFSet.mem_singleton.mp hx₂).symm⟩
          isCountableIn_omega
      obtain ⟨y_j, hy_j, hy_js, hy_jc⟩ := hs.covers {j}
        (singleton_mem (TransitiveModel.trans C.sys.coords hjK))
        (fun z' hz' ↦ by
          rw [ZFSet.mem_singleton.mp hz']
          exact ZFSet.mem_sdiff.mpr ⟨hjK, ZFSet.mem_irrefl j⟩)
        hsing_cnt
      have hjn_yj : ZFSet.pair j n ∈ y_j := by
        obtain ⟨n', hn'⟩ := mem_dom.mp (hy_jc (ZFSet.mem_singleton.mpr rfl))
        have heq_n : n' = n := hs.fn.2 j n' n (hy_js hn') hns
        exact heq_n ▸ hn'
      have hf_neg : ∀ q ∈ I.augmented.P, I.augmented.Le q (ZFSet.pair (ZFSet.pair a₀ u₀) w₀) →
          ¬ At (rho C B f j (insert j j) T E) q t := fun q hq hqle hq_rho ↦ by
        obtain ⟨r_f, hr_f, hr_fq, hrf_at⟩ := hf₀ q hq hqle
        rw [failure, I.neg_eq] at hrf_at
        exact (at_opposite.mp hrf_at).2.2 r_f hr_f (I.augmented.le_refl _ hr_f)
          ((I.rho_code K hT hE.mem).down hr_fq hq_rho)
      let w_u := restrict w_x (C.κ \ j)
      have hw_u_m : w_u ∈ (C.sys.tail I.mem).P :=
        C.sys.restriction (hE := C.sys.coords) (hF := sdiff_mem C.sys.coords I.mem)
          (System.mem_poset.mpr ⟨(System.mem_poset.mp hw_x).1,
            fun l hl ↦ C.sys.dom_subset (System.mem_poset.mp hw_x).1 hl⟩)
      have hwu_s : w_u ⊆ s := fun _ h ↦ hwx_s (mem_restrict.mp h).1
      have hw_0u : w₀ ∪ w_u ∈ (C.sys.tail I.mem).P :=
        System.mem_poset.mpr
          ⟨patterns_union_of_agree (System.mem_poset.mp hw₀).1 (System.mem_poset.mp hw_u_m).1
              (fun l x₁ x₂ h1 h2 ↦ hs.fn.2 l x₁ x₂ (hw₀s h1) (hwu_s h2)),
           fun l hl ↦ by
             obtain ⟨y', hy'⟩ := mem_dom.mp hl
             rcases ZFSet.mem_union.mp hy' with h1 | h2
             · exact (System.mem_poset.mp hw₀).2 (mem_dom.mpr ⟨y', h1⟩)
             · exact (System.mem_poset.mp hw_u_m).2 (mem_dom.mpr ⟨y', h2⟩)⟩
      have hy_j' : y_j ∈ (C.sys.tail I.mem).P := hy_j
      have hw_c : (w₀ ∪ w_u) ∪ y_j ∈ (C.sys.tail I.mem).P :=
        System.mem_poset.mpr
          ⟨patterns_union_of_agree (System.mem_poset.mp hw_0u).1 (System.mem_poset.mp hy_j').1
              (fun l x₁ x₂ h1 h2 ↦ hs.fn.2 l x₁ x₂
                ((ZFSet.mem_union.mp h1).elim (hw₀s ·) (hwu_s ·)) (hy_js h2)),
           fun l hl ↦ by
             obtain ⟨y', hy'⟩ := mem_dom.mp hl
             rcases ZFSet.mem_union.mp hy' with h1 | h2
             · exact (System.mem_poset.mp hw_0u).2 (mem_dom.mpr ⟨y', h1⟩)
             · exact (System.mem_poset.mp hy_j').2 (mem_dom.mpr ⟨y', h2⟩)⟩
      have hsub_wx : w_x ⊆ (w₀ ∪ w_u) ∪ y_j := fun z' hz' ↦ by
        obtain ⟨l, y', rfl⟩ := (C.sys.function (System.mem_poset.mp hw_x).1).1 z' hz'
        have hl := (System.mem_poset.mp hw_x).2 (mem_dom.mpr ⟨y', hz'⟩)
        exact ZFSet.mem_union.mpr (.inl (ZFSet.mem_union.mpr (.inr (pair_mem_restrict.mpr ⟨hz',
          ZFSet.mem_sdiff.mpr ⟨(ZFSet.mem_sdiff.mp hl).1,
            fun hlj ↦ (ZFSet.mem_sdiff.mp hl).2 (hsub hlj)⟩⟩))))
      have hle_aug : I.augmented.Le (ZFSet.pair (ZFSet.pair c (restrict v₁ j)) ((w₀ ∪ w_u) ∪ y_j))
          (ZFSet.pair (ZFSet.pair a₀ u₀) w₀) :=
        prodPoset_le_iff.mpr ⟨hres_p0,
          System.le_iff.mpr ⟨hw_c, hw₀,
            fun _ h ↦ ZFSet.mem_union.mpr (.inl (ZFSet.mem_union.mpr (.inl h)))⟩⟩
      exact hf_neg _ (ZFSet.pair_mem_prod.mpr
          ⟨ZFSet.pair_mem_prod.mpr ⟨hc, mem_pool.mpr ((mem_pool.mp hv₁).cut I.mem)⟩, hw_c⟩)
        hle_aug ((I.at_rho K (ZFSet.pair_mem_prod.mpr
          ⟨ZFSet.pair_mem_prod.mpr ⟨hc, mem_pool.mpr ((mem_pool.mp hv₁).cut I.mem)⟩, hw_c⟩) ht).mpr
          ⟨c, hc, v₁, hv₁, w_x, hw_x,
            hE.forces (hE.down (prodPoset_le_iff.mpr ⟨h2', (C.sys.tail K.mem).le_refl _ hw_x⟩)
              hpos_E),
            I.poset.le_refl _ (ZFSet.pair_mem_prod.mpr
              ⟨hc, mem_pool.mpr ((mem_pool.mp hv₁).cut I.mem)⟩),
            hsub_wx, fun z' hz' ↦ by
              have hzs : z' ∈ s := hmt_v₁ hz'
              obtain ⟨_, l, hl, m', he'⟩ := mem_restrict.mp hz'
              have hlj : l = j := (ZFSet.mem_insert_iff.mp (ZFSet.mem_sdiff.mp hl).1).resolve_right
                (ZFSet.mem_sdiff.mp hl).2
              rw [hlj] at he'
              have hm_eq : m' = n := hs.fn.2 j m' n (he' ▸ hzs) hns
              exact ZFSet.mem_union.mpr (.inr (he' ▸ hm_eq ▸ hjn_yj))⟩)
    have hopp : At oppE (ZFSet.pair (ZFSet.pair a_x u_x) w_x) t :=
      at_opposite.mpr ⟨D.max.1.1 hxA, ht, (D.verdict _ hxA).resolve_left hnot_pos⟩
    have hle_y : K.augmented.Le (ZFSet.pair (ZFSet.pair c v₁) y)
        (ZFSet.pair (ZFSet.pair a_x u_x) w_x) :=
      prodPoset_le_iff.mpr ⟨h2', System.le_iff.mpr ⟨hy, hw_x, hwx_y⟩⟩
    have hfor_opp : CaptureEvents.Forces K.augmented oppE
        (ZFSet.pair (ZFSet.pair c v₁) y) t :=
      (opposite_code K.augmented hT hE.mem).forces
        ((opposite_code K.augmented hT hE.mem).down hle_y hopp)
    refine ⟨ZFSet.pair c (restrict v₁ j), ZFSet.mem_sep.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨hc, mem_pool.mpr ((mem_pool.mp hv₁).cut I.mem)⟩,
        c, hc, restrict v₁ j, mem_pool.mpr ((mem_pool.mp hv₁).cut I.mem), rfl,
        y, hy, fun _ h ↦ h, ξ, hξ, hv₁_eq ▸ hfor_opp⟩, hcv₁_res_le⟩
  have hD_dense : I.poset.IsDense
      (E_d ∪ ZFSet.sep (fun p ↦ ¬ I.poset.Compat p (ZFSet.pair a₀ u₀)) I.poset.P) := by
    intro p hp
    by_cases hcomp : I.poset.Compat p (ZFSet.pair a₀ u₀)
    · obtain ⟨q, hq, hqp, hq0⟩ := hcomp
      obtain ⟨r, hrE, hrq⟩ := hbelow q hq hq0
      exact ⟨r, ZFSet.mem_union.mpr (.inl hrE), hrq.trans hqp⟩
    · exact ⟨p, ZFSet.mem_union.mpr (.inr (ZFSet.mem_sep.mpr ⟨hp, hcomp⟩)), I.poset.le_refl _ hp⟩
  have hD_mem : E_d ∪ ZFSet.sep (fun p ↦ ¬ I.poset.Compat p (ZFSet.pair a₀ u₀)) I.poset.P ∈
      M.carrier := by
    have _ := I.poset.P_mem
    have _ := TransitiveModel.trans I.poset.P_mem (hG.subset hp₀G)
    have hc_def : Definable1 M.carrier fun p ↦ I.poset.Compat p (ZFSet.pair a₀ u₀) :=
      (by zfdef [CapturePatterns.le_def I.poset] :
        Definable1 M.carrier fun p ↦ ∃ z ∈ I.poset.P,
          I.poset.Le z p ∧ I.poset.Le z (ZFSet.pair a₀ u₀))
    exact union_mem hEd_mem (sep_mem_of_definable (by zfdef [hc_def]) I.poset.P_mem)
  obtain ⟨q, hqG, hqD⟩ := hG.meets_dense _ hD_mem hD_dense
  rcases ZFSet.mem_union.mp hqD with hqE | hqNC
  · obtain ⟨_, c, hc, v, hv, rfl, w, hw, hwy, ξ, hξ, hf⟩ := ZFSet.mem_sep.mp hqE
    have hξe : ZFSet.pair n ξ ∈ entries M.carrier true := ZFSet.pair_mem_prod.mpr ⟨hn, hξ⟩
    obtain ⟨hv'_mem, -, hres_v⟩ := extend_one_le K hjK hc hv hξe
    refine ⟨c, hc, insert (ZFSet.pair j (ZFSet.pair n ξ)) v, hv'_mem,
      hres_v.symm ▸ hqG, ?_, w, hw, hwy.trans hys, hf⟩
    intro z' hz'
    obtain ⟨hzg, l, hl, m', he'⟩ := mem_restrict.mp hz'
    have hlj : l = j := by
      obtain ⟨hl1, hl2⟩ := ZFSet.mem_sdiff.mp hl
      exact (ZFSet.mem_insert_iff.mp hl1).resolve_right hl2
    subst hlj
    obtain ⟨_, η, hη⟩ := pair_mem_guide.mp (he' ▸ hzg)
    rcases ZFSet.mem_insert_iff.mp hη with h | h
    · obtain ⟨_, hp⟩ := ZFSet.pair_inj.mp h
      obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp hp
      exact he' ▸ hns
    · exact (ZFSet.mem_irrefl l ((mem_pool.mp hv).bound (mem_dom.mpr ⟨ZFSet.pair m' η, h⟩))).elim
  · exact ((ZFSet.mem_sep.mp hqNC).2
      (let ⟨z', hz'G, hz'q, hz'0⟩ := hG.directed hqG hp₀G
       ⟨z', hG.subset hz'G, hz'q, hz'0⟩)).elim

/-- Lift `Answers` for all proper prefix cuts `m ⊆ j` across a single
successor step `j → insert j j`. -/
theorem answers_succ (K : PairIter C B f (insert j j)) (hj : j ∈ insert j j)
    (mix : PairMixing K)
    (hSafeI : (K.stage j hj).Safe) (hSafeK : K.Safe) (hg : GuideFixed K)
    (hIH : ∀ m, ∀ J : PairIter C B f m, m ⊆ j → Answers J (K.stage j hj)) :
    ∀ m, ∀ J : PairIter C B f m, m ⊆ insert j j → Answers J K := by
  intro m J hm
  by_cases hmj : m ⊆ j
  · exact answers_compose mix J (K.stage j hj) hmj (fun _ h ↦ ZFSet.mem_insert_of_mem _ h)
      hSafeI hSafeK (hIH m J hmj) (answers_step K hj hSafeI hSafeK hg)
  · have hm_eq : m = insert j j := by
      refine ZFSet.ext fun x ↦ ⟨fun hx ↦ hm hx, fun hx ↦ ?_⟩
      rcases ZFSet.mem_insert_iff.mp hx with rfl | hxj
      · by_contra hnj
        exact hmj fun y hy ↦ (ZFSet.mem_insert_iff.mp (hm hy)).resolve_left
          fun he ↦ hnj (he ▸ hy)
      · by_contra hnx
        have hj_in_m : j ∈ m := by
          by_contra hnj
          exact hmj fun y hy ↦ (ZFSet.mem_insert_iff.mp (hm hy)).resolve_left
            fun he ↦ hnj (he ▸ hy)
        exact hnx (J.ord.isTransitive j hj_in_m hxj)
    subst hm_eq
    have hJK : J.poset = K.poset := rfl
    exact answers_self K hSafeK

end PairIter

end TopologyByExample.Forcing.CaptureWideModels
