/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.GradedFull.CodeStep
public import TopologyByExample.Forcing.GradedFull.Successor
public import TopologyByExample.Forcing.OstaszewskiFull.Meets
public import TopologyByExample.Forcing.BoundedQSet.Spec
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# One step of the iteration

The coding forcing, and all posets which meet dense sets, have guarded generic conditions over
submodels all of whose members which meet all rows contain hits.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.GradedFull

open TransitiveModel PPointLimit SubOstaszewski BoundedQSet PartitionForcing

variable {M : CTM.{u}} {I J e H θ N q : ZFSet.{u}}

/-- If tables of the submodel are entered with hits by members of the submodel, then the condition
is generic and guarded. -/
theorem generic_guard {Q : ForcingPoset M.carrier} (h : Ctx M.carrier θ N I J e H)
    (hP : Q.P ∈ N) (hL : Q.le ∈ N) (hq : q ∈ Q.P)
    (hD : ∀ D ∈ N, Table I J e Q D → ∀ n ∈ ZFSet.omega, ∀ r, Q.Le r q → ∃ v, Q.Le v r ∧
      ∃ a ∈ N, Q.Le v a ∧ ∃ i ∈ I, ZFSet.pair a i ∈ D ∧ ZFSet.pair n i ∈ H) :
    IsNGenericIn M.carrier Q N q ∧ Guard I J e H Q N q := by
  refine ⟨⟨hq, fun D hDN hDs hDd v hv ↦ ?_⟩, fun D hDN hT n hn r _ hrq ↦ ?_⟩
  · obtain ⟨Z, hZ, hZT, hZs⟩ := exists_dense_table h hP hL hDN hDd
    obtain ⟨w, hw, a, haN, hwa, i, -, hi, -⟩ := hD Z hZ hZT _ (zfNat_mem_omega 0) v hv
    obtain ⟨d, hdN, hd⟩ := h.model.pick (h.model.sep hDN (P := fun d ↦ Q.Le a d)
      (PureDelta0.pair_mem 1 0 2) [a, Q.le] (by simp [haN, hL]) fun _ _ ↦ Iff.rfl) (by
        obtain ⟨d, hd, h⟩ := hZs _ _ hi
        exact ⟨d, ZFSet.mem_sep.mpr ⟨hd, h⟩⟩)
    obtain ⟨hd, had⟩ := ZFSet.mem_sep.mp hd
    exact ⟨d, ZFSet.mem_inter.mpr ⟨hd, hdN⟩, w, hw.mem_left, hw, hwa.trans had⟩
  · obtain ⟨v, hv, a, -, hva, h⟩ := hD D hDN hT n hn r hrq
    exact ⟨v, hv.mem_left, hv, a, hva.mem_right, hva, h⟩

/-- **Posets which meet dense sets.** -/
theorem oneStep_of_meetsDense {Q : ForcingPoset M.carrier} (hQ : MeetsDense M.carrier Q) :
    OneStep M.carrier Q θ N I J e H := by
  intro h hP hL _ hhit p hpN hp
  have hm := h.model
  have hN := hm.elem.1
  obtain ⟨f, hf, hfs⟩ := hasSurjectionIn_of_hasInjectionIn (prod_mem hN omega_mem) omega_mem
    (ZFSet.pair_mem_prod.mpr ⟨hpN, zfNat_mem_omega 0⟩)
    (isCountableIn_prod hN omega_mem hm.elem.2.1 isCountableIn_omega)
  have huniq {n D D' x x' : ZFSet.{u}} (h : ZFSet.pair n (ZFSet.pair D x) ∈ f)
      (h' : ZFSet.pair n (ZFSet.pair D' x') ∈ f) : D = D' ∧ x = x' :=
    ZFSet.pair_inj.mp ((isFunction_of_isFunc hfs.1).2 _ _ _ h h')
  let R n a := a ∈ N ∧ ∀ D ∈ N, ∀ x ∈ ZFSet.omega.{u}, ZFSet.pair n (ZFSet.pair D x) ∈ f →
    Table I J e Q D → ∃ i ∈ I, ZFSet.pair a i ∈ D ∧ ZFSet.pair x i ∈ H
  have h1 := hm.trans h.index
  have h2 := hm.trans h.rows
  have h3 := hm.trans h.rel
  have h4 := h.hits
  have h5 := Q.P_mem
  have hE : ZFSet.pairSep R ZFSet.omega Q.P ∈ M.carrier :=
    pairSep_mem (by unfold R Table; zfdef [definable_le Q]) omega_mem Q.P_mem
  have hEi {n a} : ZFSet.pair n a ∈ ZFSet.pairSep R ZFSet.omega Q.P ↔
      n ∈ ZFSet.omega ∧ a ∈ Q.P ∧ R n a := by
    constructor
    · intro h
      obtain ⟨_, hj, _, hs, heq, h⟩ := ZFSet.mem_pairSep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
      exact ⟨hj, hs, h⟩
    · rintro ⟨hj, hs, h⟩
      exact ZFSet.mem_pairSep.mpr ⟨_, hj, _, hs, rfl, h⟩
  obtain ⟨q, hq, hB⟩ := hQ θ N hm hP hL _ hE (fun n a hna ↦ by
    obtain ⟨-, ha, haN, -⟩ := hEi.mp hna
    exact ⟨haN, ha⟩) (fun n hn r hrN hr ↦ by
    obtain ⟨D, hD, x, hx, hfi⟩ := ZFSet.mem_prod.mp (apply_mem_codomain hfs.1 hn)
    have hfi' : ZFSet.pair n (ZFSet.pair D x) ∈ f := hfi ▸ pair_apply_mem
      (isFunction_of_isFunc hfs.1) ((dom_eq_of_isFunc hfs.1).symm ▸ hn)
    by_cases hT : Table I J e Q D
    · let W := ZFSet.sep (fun i ↦ ∃ a ∈ Q.P, Q.Le a r ∧ ZFSet.pair a i ∈ D) I
      have hW : W ∈ N := hm.sep h.index (.bex 1 ((PureDelta0.pair_mem 0 3 4).and
        (PureDelta0.pair_mem 0 1 5))) [Q.P, r, Q.le, D] (by simp [hP, hrN, hL, hD])
        fun _ _ ↦ Iff.rfl
      obtain ⟨i, hi, hxi⟩ := hhit W hW ⟨ZFSet.sep_subset, fun m hm' ↦ by
        obtain ⟨i, hi, hrow, a, ha, har, haD⟩ := hT r hr m hm'
        exact ⟨i, ZFSet.mem_sep.mpr ⟨hi, a, ha, har, haD⟩, hrow⟩⟩ x hx
      obtain ⟨hiI, hi⟩ := ZFSet.mem_sep.mp hi
      obtain ⟨a, haN, ha, har, haD⟩ := hm.witness hP (P := fun a ↦ Q.Le a r ∧ ZFSet.pair a i ∈ D)
        ((PureDelta0.pair_mem 0 1 2).and (PureDelta0.pair_mem 0 3 4)) [r, Q.le, i, D]
        (by simp [hrN, hL, hD, h.sub x i hxi]) (fun _ _ ↦ Iff.rfl) hi
      refine ⟨a, hEi.mpr ⟨hn, ha, haN, fun D' _ x' _ h' _ ↦ ?_⟩, har⟩
      obtain ⟨rfl, rfl⟩ := huniq h' hfi'
      exact ⟨i, hiI, haD, hxi⟩
    · refine ⟨r, hEi.mpr ⟨hn, hr, hrN, fun D' _ x' _ h' hT' ↦ ?_⟩, .refl hr⟩
      obtain ⟨rfl, rfl⟩ := huniq h' hfi'
      exact (hT hT').elim) p hpN hp
  refine ⟨q, hq, generic_guard h hP hL hq.mem_left fun D hD hT x hx r hr ↦ ?_⟩
  obtain ⟨n, hn, hnf⟩ := hfs.2 _ (ZFSet.pair_mem_prod.mpr ⟨hD, hx⟩)
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
  obtain ⟨a, ha, v, -, hvr, hva⟩ := hB n r hr
  obtain ⟨-, -, haN, ha⟩ := hEi.mp ha
  exact ⟨v, hvr, a, haN, hva, ha D hD x hx hnf hT⟩

/-- **The coding forcing.** -/
theorem oneStep_code {B A c Y T L : ZFSet.{u}} (S : Setting M.carrier B A c Y)
    (hT : T ∈ M.carrier) (hAN : A ∈ N) (hBN : B ∈ N) (hcN : c ∈ N) (hSN : rndBinSeqs ∈ N) :
    OneStep M.carrier (codePoset M.carrier aleph1In_mem S.memB S.memA S.meme S.memY) θ N
      (graded M.carrier) (rows M.carrier) (rel M.carrier T)
      (hitSet M.carrier T B N (Model.height M.carrier N) L) := by
  intro h hP hle _ hhit p hpN hp
  set Q := codePoset M.carrier aleph1In_mem S.memB S.memA S.meme S.memY with hQ
  have hm := h.model
  have hN := hm.elem.1
  obtain ⟨f, hf, hfs⟩ := hasSurjectionIn_of_hasInjectionIn (prod_mem hN omega_mem) omega_mem
    (ZFSet.pair_mem_prod.mpr ⟨hpN, zfNat_mem_omega 0⟩)
    (isCountableIn_prod hN omega_mem hm.elem.2.1 isCountableIn_omega)
  have huniq {n D D' x x' : ZFSet.{u}} (h : ZFSet.pair n (ZFSet.pair D x) ∈ f)
      (h' : ZFSet.pair n (ZFSet.pair D' x') ∈ f) : D = D' ∧ x = x' :=
    ZFSet.pair_inj.mp ((isFunction_of_isFunc hfs.1).2 _ _ _ h h')
  have hQP : Q.P = Cnd M.carrier B A c Y := rfl
  have hQle {s t : ZFSet.{u}} : Q.Le s t ↔ s ∈ Cnd M.carrier B A c Y ∧
      t ∈ Cnd M.carrier B A c Y ∧ s ⊆ t := codePoset_le
  have htable {D : ZFSet.{u}}
      (h : Table (graded M.carrier) (rows M.carrier) (rel M.carrier T) Q D) :
      CodeTable M.carrier T (Cnd M.carrier B A c Y) D := fun r hr m hm ↦ by
    obtain ⟨i, hi, hrow, a, ha, har, haD⟩ := h r hr m hm
    exact ⟨i, hi, hrow, a, ha, (hQle.mp har).2.2, haD⟩
  let H := hitSet M.carrier T B N (Model.height M.carrier N) L
  let R n s := ∀ D ∈ N, ∀ x ∈ ZFSet.omega.{u}, ZFSet.pair n (ZFSet.pair D x) ∈ f →
    CodeTable M.carrier T (Cnd M.carrier B A c Y) D → ∃ a ∈ N, a ∈ Cnd M.carrier B A c Y ∧ s ⊆ a ∧
      ∃ i ∈ graded M.carrier, ZFSet.pair a i ∈ D ∧ ZFSet.pair x i ∈ H
  have hC := S.memC
  have h1 := graded_mem (V := M.carrier)
  have h2 := rows_mem (V := M.carrier)
  have h3 := rel_mem hT
  have h4 : H ∈ M.carrier := h.hits
  have hE : ZFSet.pairSep R ZFSet.omega (Cnd M.carrier B A c Y) ∈ M.carrier :=
    pairSep_mem (by unfold R CodeTable; zfdef) omega_mem hC
  have hEi {n a} : ZFSet.pair n a ∈ ZFSet.pairSep R ZFSet.omega (Cnd M.carrier B A c Y) ↔
      n ∈ ZFSet.omega ∧ a ∈ Cnd M.carrier B A c Y ∧ R n a := by
    constructor
    · intro h
      obtain ⟨_, hj, _, hs, heq, h⟩ := ZFSet.mem_pairSep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
      exact ⟨hj, hs, h⟩
    · rintro ⟨hj, hs, h⟩
      exact ZFSet.mem_pairSep.mpr ⟨_, hj, _, hs, rfl, h⟩
  -- a table which is always available
  obtain ⟨Z, hZ, hZT, -⟩ := exists_dense_table h hP hle hP fun r hr ↦ ⟨r, hr, .refl hr⟩
  obtain ⟨q, hq, hqp, hfus⟩ := S.fusion_of_steps hm hE hp hpN fun n r hrN hr _ F hF m hFm hfr ↦ by
    intro l hl hlN
    obtain ⟨D, hD, x, hx, hfi⟩ := ZFSet.mem_prod.mp
      (apply_mem_codomain hfs.1 (zfNat_mem_omega n))
    have hfi' : ZFSet.pair (zfNat n) (ZFSet.pair D x) ∈ f := hfi ▸ pair_apply_mem
      (isFunction_of_isFunc hfs.1) ((dom_eq_of_isFunc hfs.1).symm ▸ zfNat_mem_omega n)
    by_cases hDT : CodeTable M.carrier T (Cnd M.carrier B A c Y) D
    · obtain ⟨k, hk⟩ := exists_step_table S hm hDT hhit hP hAN hBN hcN hSN hD hx hr hrN hF hFm hfr
        hl hlN
      refine ⟨k, fun t ht ↦ ?_⟩
      obtain ⟨r', hr'N, hr', g1, g2, g3, g4⟩ := hk t ht
      refine ⟨r', hr'N, hr', g1, g2, fun s hs hsr hsF ↦ hEi.mpr ⟨zfNat_mem_omega n, hs,
        fun D' _ x' _ h' _ ↦ ?_⟩, g4⟩
      obtain ⟨rfl, rfl⟩ := huniq h' hfi'
      exact g3 s hs hsr hsF
    · obtain ⟨k, hk⟩ := exists_step_table S hm (htable hZT) hhit hP hAN hBN hcN hSN hZ hx hr hrN hF
        hFm hfr hl hlN
      refine ⟨k, fun t ht ↦ ?_⟩
      obtain ⟨r', hr'N, hr', g1, g2, g3, g4⟩ := hk t ht
      refine ⟨r', hr'N, hr', g1, g2, fun s hs hsr hsF ↦ hEi.mpr ⟨zfNat_mem_omega n, hs,
        fun D' _ x' _ h' hT' ↦ ?_⟩, g4⟩
      obtain ⟨rfl, rfl⟩ := huniq h' hfi'
      exact (hDT hT').elim
  refine ⟨q, hQle.mpr ⟨hq, hp, hqp⟩, generic_guard h hP hle hq fun D hD hDT x hx r hr ↦ ?_⟩
  obtain ⟨n, hn, hnf⟩ := hfs.2 _ (ZFSet.pair_mem_prod.mpr ⟨hD, hx⟩)
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
  obtain ⟨F, hF, m, hFm, -, t, -, ht, hqt, -, hdec⟩ := hfus n
  obtain ⟨hr, -, hrq⟩ := hQle.mp hr
  obtain ⟨s, hs, hsr, hsF⟩ := S.exists_total hr m
  obtain ⟨a, haN, ha, hsa, h⟩ := (hEi.mp (hdec s hs (fun _ h ↦ hqt (hrq (hsr h)))
    fun k hk ↦ hsF k (hFm hk))).2.2 D hD x hx hnf (htable hDT)
  exact ⟨s, hQle.mpr ⟨hs, hr, hsr⟩, a, haN, hQle.mpr ⟨hs, ha, hsa⟩, h⟩

/-- **The forcings of the iteration.** -/
theorem oneStep_mix {B A c g x T L : ZFSet.{u}} {hB : B ∈ M.carrier} {hA : A ∈ M.carrier}
    {hc : c ∈ M.carrier} {hx : x ∈ M.carrier} {hg : g ∈ M.carrier} {I' : ZFSet.{u}}
    {hI : I' ∈ M.carrier} (hi : IsIndex M.carrier I')
    (hT : T ∈ M.carrier) (hAN : A ∈ N) (hBN : B ∈ N) (hcN : c ∈ N) (hSN : rndBinSeqs ∈ N) :
    OneStep M.carrier (mixPoset M.carrier hI hB hA hc hx hg) θ N
      (graded M.carrier) (rows M.carrier) (rel M.carrier T)
      (hitSet M.carrier T B N (Model.height M.carrier N) L) := by
  by_cases h : ∅ ∈ x
  · rw [mixPoset_code h]
    by_cases ht : IsCode c ∧ IsTower M.carrier I' B A
    · obtain rfl := ht.2.eq_aleph1 hI hB hi
      exact oneStep_code ⟨hB, hA, hc, target_mem hI hx hg, ht.1, ht.2⟩ hT hAN hBN hcN hSN
    · exact oneStep_of_meetsDense (meetsDense_of_finitelyDecisive (codePoset_single ht))
  · rw [mixPoset_thin h]
    exact oneStep_of_meetsDense (meetsDense_of_finitelyDecisive (thinPoset_finitelyDecisive _ _))

end TopologyByExample.Forcing.GradedFull
