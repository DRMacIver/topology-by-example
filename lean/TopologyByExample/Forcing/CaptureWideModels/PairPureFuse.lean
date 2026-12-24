/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.PairPureProj
public import TopologyByExample.Forcing.CapturePure.Spanning

/-!
# Segment fusion and `PairIter.Mixing.realize`

We lift `CapturePure/{Support,Spanning,Route,Choice,Tasks,Advance,Fuse,Composition}.lean`
to pattern-guided extra-vertex iterations `PairIter C B f i`, reusing
`CapturePatterns.{Matches, Spans, support, spans_of_cover}` and
`PairMixGuide.PairMixing.mix_guide`:

1. `PairIter.supported_iff`: under `I.Safe`, `Supported` is equivalent to
   `Seen` in every generic extension containing the condition.
2. `PairIter.Route`, `PairIter.Route.Decisions`, `PairIter.Route.Choices`,
   `PairIter.Route.Tasks`, and `PairIter.Route.instructions`: simultaneous
   ground choices on disjoint segments.
3. `PairIter.PairMixing.fuse`: mixes all chosen continuations along a single
   prescribed tail pattern `s` without modifying the prefix condition `(a, u)`.
4. `PairIter.PairMixing.realize`: lifts any condition supporting
   `PairIter.rho` to a matching condition supporting the upper event.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CapturePatterns CaptureEvents CaptureVertices CaptureStart
open CaptureIteration CaptureIteration.Plan CaptureTheta

variable {M : CTM.{u}} {C : Plan M.carrier true} {B : ForcingPoset M.carrier}
  {i j k δ f p q r a b u v w s t T E F A L y X : ZFSet.{u}} {G : Set ZFSet.{u}}

namespace PairIter

/-! ### 1. Support from cone truth and generic implications -/

/-- A condition supporting an event is never refuted by a compatible condition
with an agreeing tail pattern. -/
theorem Supported.not_refuted {I : PairIter C B f i} (h : I.Supported s E p t)
    (hs : IsFunction s) (hc : I.poset.Compat p q)
    (hw : w ∈ (C.sys.tail I.mem).P) (hws : w ⊆ s) :
    ¬ Refutes I.augmented E (ZFSet.pair q w) t := by
  rintro hr
  obtain ⟨v, hv, hvs, hf⟩ := h
  obtain ⟨x, hx, hxp, hxq⟩ := hc
  obtain ⟨z, hz, hzv, hzw⟩ := tail_compat_of_sub hs hv hw hvs hws
  obtain ⟨c, hc', hcx, hct⟩ := hf (ZFSet.pair x z) (ZFSet.pair_mem_prod.mpr ⟨hx, hz⟩)
    (prodPoset_le_iff.mpr ⟨hxp, hzv⟩)
  exact hr c hc' (hcx.trans (prodPoset_le_iff.mpr ⟨hxq, hzw⟩)) hct

/-- Under `I.Safe`, `Supported` coincides with `Seen` across all generics
containing the condition. -/
theorem supported_iff (I : PairIter C B f i) (hSafe : I.Safe)
    (hp : p ∈ I.poset.P) (hs : C.Pattern i s) (ht : t ∈ M.carrier)
    (hE : Code I.augmented T E) :
    I.Supported s E p t ↔ ∀ G, IsGeneric I.poset G → p ∈ G → I.Seen s E G t := by
  refine ⟨fun h _ _ hg ↦ ⟨p, hg, h⟩, fun h ↦ ?_⟩
  obtain ⟨A, D⟩ := I.decision hE.mem ht
  obtain ⟨y, hy, hys, hd⟩ := hSafe.spans hs D
  refine ⟨y, hy, hys, fun v hv hl ↦ ?_⟩
  obtain ⟨x, hx, z, hz, h1, h2⟩ := D.max.2 v hv
  obtain ⟨q, hq, w, hw, rfl⟩ := ZFSet.mem_prod.mp (D.max.1.1 hx)
  obtain ⟨c, hc, d, hd', rfl⟩ := ZFSet.mem_prod.mp hz
  obtain ⟨h1', hy'⟩ := prodPoset_le_iff.mp (h1.trans hl)
  obtain ⟨h2', hw'⟩ := prodPoset_le_iff.mp h2
  have hwy : w ⊆ y := hd w (mem_ran.mpr ⟨q, hx⟩)
    ((System.compat_iff hy hw).mp ⟨d, hd', hy', hw'⟩)
  obtain ⟨G, hG, hg⟩ := exists_generic M I.poset hc
  obtain ⟨u, hu, hu'⟩ := h G hG (hG.upward hg hp h1')
  have hcomp_uq : I.poset.Compat u q :=
    let ⟨z', hz'G, hz'u, hz'q⟩ := hG.directed hu (hG.upward hg hq h2')
    ⟨z', hG.subset hz'G, hz'u, hz'q⟩
  have hpos : At E (ZFSet.pair q w) t :=
    (D.verdict _ hx).resolve_right (Supported.not_refuted hu' hs.fn hcomp_uq hw (hwy.trans hys))
  exact ⟨ZFSet.pair c d, hz, h1, hE.down h2 hpos⟩

/-- A generic implication between augmented events preserves support. -/
theorem Supported.imp {I : PairIter C B f i} (h : I.Supported s E p t) (ht : t ∈ M.carrier)
    (hE : Code I.augmented T E) (hF : Code I.augmented T F)
    (hi : ∀ K, IsGeneric I.augmented K → Happens E K t → Happens F K t) :
    I.Supported s F p t := by
  obtain ⟨b, hb, hbs, hf⟩ := h
  exact ⟨b, hb, hbs, (CaptureEvents.forces_iff hF ht).mpr
    fun K hK hp ↦ hi K hK (hf.truth hE.mem ht hK hp)⟩

/-! ### 2. Splicing a mixed segment onto a prefix condition -/

/-- If a stronger prefix `c ≤ a` and `r ≤ restrict v i` sits below a condition
`p ∈ C.pool j` whose tail entries satisfy `PairTest` against `v` on `j \ i`,
then `PairIter` extends `(b, v)` by `(c, splice j i p r)`. -/
theorem mem_by_segment (I : PairIter C B f i) (J : PairIter C B f j) (hij : i ⊆ j)
    {c r : ZFSet.{u}} (hca : B.Le c a) (hab : B.Le a b)
    (hr : C.Valid i r) (hp : C.Valid j p) (hv : C.Valid j v)
    (hru : PairExtends f c r (restrict v i))
    (hrp : PairExtends f c r (restrict p i))
    (hseg : ∀ l ∈ dom v, l ∉ i →
      l ∈ dom p ∧ PairTest f l a (restrict p l) (apply p l) (apply v l)) :
    J.poset.Le (ZFSet.pair c (splice j i p r)) (ZFSet.pair b v) := by
  have hsp : C.Valid j (splice j i p r) := hp.splice hr J.mem I.mem hij
  refine J.le_iff.mpr ⟨hca.mem_left, mem_pool.mpr hsp, hab.mem_right, mem_pool.mpr hv,
    hca.trans hab, fun l hl ↦ ?_, fun l hl ↦ ?_⟩
  · by_cases hli : l ∈ i
    · have hl' : l ∈ dom (restrict v i) := by
        rw [dom_restrict]; exact ZFSet.mem_inter.mpr ⟨hl, hli⟩
      obtain ⟨y, hy⟩ := mem_dom.mp (hru.1 hl')
      exact mem_dom.mpr ⟨y, ZFSet.mem_union.mpr (.inl hy)⟩
    · obtain ⟨y, hy⟩ := mem_dom.mp (hseg l hl hli).1
      exact mem_dom.mpr ⟨y, ZFSet.mem_union.mpr (.inr
        (pair_mem_restrict.mpr ⟨hy, ZFSet.mem_sdiff.mpr ⟨hv.bound hl, hli⟩⟩))⟩
  · by_cases hli : l ∈ i
    · have hcut : restrict (splice j i p r) l = restrict r l := by
        ext z; simp only [mem_restrict]
        refine ⟨fun ⟨hz, m, hm, y, he⟩ ↦ ?_, fun ⟨hz, m, hm, y, he⟩ ↦
          ⟨ZFSet.mem_union.mpr (.inl hz), m, hm, y, he⟩⟩
        rcases ZFSet.mem_union.mp hz with hzr | hzp
        · exact ⟨hzr, m, hm, y, he⟩
        · obtain ⟨_, m', hm', _, he'⟩ := mem_restrict.mp hzp
          obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp (he.symm.trans he')
          exact ((ZFSet.mem_sdiff.mp hm').2 (I.ord.isTransitive l hli hm)).elim
      have hl' : l ∈ dom (restrict v i) := by
        rw [dom_restrict]; exact ZFSet.mem_inter.mpr ⟨hl, hli⟩
      have happ : apply (splice j i p r) l = apply r l :=
        apply_eq_of_mem hsp.fn (ZFSet.mem_union.mpr (.inl (pair_apply_mem hr.fn (hru.1 hl'))))
      rw [hcut, happ]
      have h1 := hru.2 l hl'
      rwa [apply_restrict hv.fn hl hli] at h1
    · have hpl : l ∈ dom p := (hseg l hl hli).1
      have happ : apply (splice j i p r) l = apply p l :=
        apply_eq_of_mem hsp.fn (ZFSet.mem_union.mpr (.inr
          (pair_mem_restrict.mpr ⟨pair_apply_mem hp.fn hpl,
            ZFSet.mem_sdiff.mpr ⟨hv.bound hl, hli⟩⟩)))
      rw [happ]
      have hsub_ext : PairExtends f c (restrict (splice j i p r) l) (restrict p l) := by
        have hsp_ext : PairExtends f c (splice j i p r) p :=
          (J.splice_le I hij hca.mem_left hp hrp hr).2
        have hc' := hsp_ext.cut hsp.fn hp.fn (J.ord.mem (hv.bound hl))
        exact hc'
      exact (J.laws l (hv.bound hl)).mono hca
        (hsp.cut (TransitiveModel.trans J.mem (hv.bound hl)))
        (hp.cut (TransitiveModel.trans J.mem (hv.bound hl)))
        hsub_ext (hp.entry hpl) (hv.entry hl) (hseg l hl hli).2

/-! ### 3. Disjoint-segment fusion for `PairIter` -/

/-- A single-segment `PairIter` route from `i` to `j` with event `E`. -/
structure SingleSegment (I : PairIter C B f i) (J : PairIter C B f j)
    (T E : ZFSet.{u}) : Prop where
  /-- Prefix order `i ⊆ j`. -/
  sub : i ⊆ j
  /-- Open code for `J.augmented`. -/
  code : Code J.augmented T E

set_option linter.longDeclaration false in
/-- Single-segment realization for `PairIter`: any condition `(a, u)` supporting
`PairIter.rho` along `s` extends (keeping `(a, u)` unchanged!) to a matching
condition `(a, q)` supporting `E` along `s`, given `PairMixing J`. -/
theorem PairMixing.realize {J : PairIter C B f j} (mix : PairMixing J)
    (I : PairIter C B f i) (h : i ⊆ j)
    (hSafeI : I.Safe) (hSafeJ : J.Safe)
    (hT : T ∈ M.carrier) (ht : t ∈ T) (hE : Code J.augmented T E)
    (hs : C.Pattern i s)
    (ha : a ∈ B.P) (hu : u ∈ C.pool i)
    (hf : I.Supported s (rho C B f i j T E) (ZFSet.pair a u) t) :
    ∃ q ∈ C.pool j, restrict q i = u ∧
      CaptureIteration.Plan.Matches i j s q C.indices ∧
      J.Supported s E (ZFSet.pair a q) t := by
  let P_rho := rho C B f i j T E
  have hP_code : Code I.augmented T P_rho := I.rho_code J hT hE.mem
  obtain ⟨A, D⟩ := I.decision hP_code.mem (TransitiveModel.trans hT ht)
  obtain ⟨y, hy, hys, hd⟩ := hSafeI.spans hs D
  have hhy_on : y ∈ (C.sys.tail I.mem).P := hy
  have hy_pat : y ∈ patterns M.carrier C.κ C.B true := (System.mem_poset.mp hhy_on).1
  have hy_fn : IsFunction y := C.sys.function hy_pat
  let PickPred (z v : ZFSet.{u}) : Prop :=
    ∃ b ∈ B.P, ∃ r ∈ C.pool i, ∃ w ∈ C.tails i,
      z = ZFSet.pair (ZFSet.pair b r) w ∧
      (At P_rho (ZFSet.pair (ZFSet.pair b r) w) t →
        ∃ c ∈ B.P, ∃ w' ∈ C.tails j,
          v ∈ C.pool j ∧
          augForces C B f j E (ZFSet.pair (ZFSet.pair c v) w') t ∧
          I.poset.Le (ZFSet.pair b r) (ZFSet.pair c (restrict v i)) ∧
          w' ⊆ w ∧ CaptureIteration.Plan.Matches i j w v C.indices)
  have hPick_def : Definable2 M.carrier PickPred := by
    have _ := B.P_mem; have _ := C.pool_mem I.mem; have _ := C.pool_mem J.mem
    have _ := C.tails_internal i I.mem; have _ := C.tails_internal j J.mem
    have _ := hP_code.mem; have _ := hE.mem; have _ := TransitiveModel.trans hT ht
    have hAF : Definable1 M.carrier fun q ↦ augForces C B f j E q t :=
      (by zfdef [def_forces J.augmented] :
        Definable1 M.carrier fun q ↦ CaptureEvents.Forces J.augmented E q t).of_iff
        fun _ _ ↦ (J.augForces_iff).symm
    have hdef_mt : Definable2 M.carrier fun w v ↦
        CaptureIteration.Plan.Matches i j w v C.indices := by
      have _ := I.mem; have _ := J.mem
      have h : Definable2 M.carrier fun w v ↦
          ∀ z ∈ M.carrier, (z ∈ guide v C.indices ∧ ∃ k ∈ j, k ∉ i ∧ ∃ e ∈ M.carrier,
            z = ZFSet.pair k e) → z ∈ w := by
        zfdef [guideOn_def C.indices_mem, guideOn_internal C.indices_mem]
      refine h.of_iff fun ρ hρ ↦ ?_
      have hgm : guide (ρ 1) C.indices ∈ M.carrier :=
        guideOn_internal C.indices_mem (ρ 1) (hρ 1)
      have hrm : restrict (guide (ρ 1) C.indices) (j \ i) ∈ M.carrier :=
        restrict_mem hgm (sdiff_mem J.mem I.mem)
      constructor
      · intro hall z hz
        have hzm : z ∈ M.carrier := TransitiveModel.trans hrm hz
        refine hall z hzm ?_
        obtain ⟨hzg, k, hk, e, he⟩ := mem_restrict.mp hz
        obtain ⟨hkj, hki⟩ := ZFSet.mem_sdiff.mp hk
        exact ⟨hzg, k, hkj, hki, e,
          TransitiveModel.trans (ran_mem hgm) (mem_ran.mpr ⟨k, he ▸ hzg⟩), he⟩
      · intro hsub z _ ⟨hzg, k, hkj, hki, e, _, he⟩
        exact hsub (mem_restrict.mpr ⟨hzg, k, ZFSet.mem_sdiff.mpr ⟨hkj, hki⟩, e, he⟩)
    unfold PickPred
    have hle_res : Definable3 M.carrier fun p' c v ↦
        I.poset.Le p' (ZFSet.pair c (restrict v i)) := by
      have h : Definable3 M.carrier fun p' c v ↦
          ∃ r' ∈ M.carrier, (∀ z ∈ M.carrier, z ∈ r' ↔
            z ∈ v ∧ ∃ k ∈ i, ∃ e ∈ M.carrier, z = ZFSet.pair k e) ∧
          I.poset.Le p' (ZFSet.pair c r') := by
        have _ := I.mem
        zfdef [CapturePatterns.le_def I.poset]
      refine h.of_iff fun ρ hρ ↦ ?_
      have hrm := restrict_mem (hρ 2) I.mem
      have hiff : ∀ r' ∈ M.carrier,
          (∀ z ∈ M.carrier, z ∈ r' ↔
            z ∈ ρ 2 ∧ ∃ k ∈ i, ∃ e ∈ M.carrier, z = ZFSet.pair k e) ↔
          r' = restrict (ρ 2) i := fun r' hr' ↦ by
        constructor
        · intro hall; refine ZFSet.ext fun z ↦ ?_
          by_cases hz : z ∈ M.carrier
          · refine (hall z hz).trans ?_; rw [mem_restrict]
            exact and_congr_right fun hzv ↦ exists_congr fun k ↦ and_congr_right fun _ ↦
              exists_congr fun e ↦ ⟨fun ⟨_, he⟩ ↦ he, fun he ↦
                ⟨TransitiveModel.trans (ran_mem (hρ 2)) (mem_ran.mpr ⟨k, he ▸ hzv⟩), he⟩⟩
          · exact ⟨fun hx ↦ (hz (TransitiveModel.trans hr' hx)).elim,
              fun hx ↦ (hz (TransitiveModel.trans hrm hx)).elim⟩
        · intro he z _; rw [he, mem_restrict]
          exact and_congr_right fun hzv ↦ exists_congr fun k ↦ and_congr_right fun _ ↦
            exists_congr fun e ↦ ⟨fun he' ↦
              ⟨TransitiveModel.trans (ran_mem (hρ 2)) (mem_ran.mpr ⟨k, he' ▸ hzv⟩), he'⟩,
              And.right⟩
      constructor
      · rintro ⟨r', hr', hriff, hle⟩; rwa [← (hiff r' hr').mp hriff]
      · intro hle
        exact ⟨restrict (ρ 2) i, hrm, (hiff _ hrm).mpr rfl, hle⟩
    zfdef [def_at, hAF, hle_res, hdef_mt]
  have htot : ∀ z ∈ I.augmented.P, ∃ v ∈ C.pool j, PickPred z v := by
    intro z hz
    obtain ⟨p', hp', w, hw, rfl⟩ := ZFSet.mem_prod.mp hz
    obtain ⟨b, hb, r, hr, rfl⟩ := ZFSet.mem_prod.mp hp'
    by_cases hat : At P_rho (ZFSet.pair (ZFSet.pair b r) w) t
    · obtain ⟨c, hc, v, hv, w', hw', hforc, hle, hsub, hgd⟩ :=
        (I.at_rho J hz ht).mp hat
      exact ⟨v, hv, b, hb, r, hr, w, hw, rfl,
        fun _ ↦ ⟨c, hc, w', hw', hv, J.augForces_iff.mpr hforc, hle, hsub, hgd⟩⟩
    · exact ⟨∅, mem_pool.mpr (C.empty_valid j), b, hb, r, hr, w, hw, rfl,
        fun ha' ↦ (hat ha').elim⟩
  obtain ⟨Ltbl, hL_m, hL_f, hL_spec⟩ :=
    exists_selector_of_definable I.augmented.P_mem (C.pool_mem J.mem) hPick_def htot
  let Tasks (l p' e : ZFSet.{u}) : Prop :=
    l ∈ j \ i ∧ ∃ b ∈ B.P, ∃ r' ∈ C.pool l, p' = ZFSet.pair b r' ∧
      ∃ b₀ ∈ B.P, ∃ r₀ ∈ C.pool i, ∃ w ∈ C.tails i,
        ZFSet.pair (ZFSet.pair b₀ r₀) w ∈ A ∧ w ⊆ y ∧
        At P_rho (ZFSet.pair (ZFSet.pair b₀ r₀) w) t ∧
        I.poset.Le (ZFSet.pair b (restrict r' i)) (ZFSet.pair b₀ r₀) ∧
        ZFSet.pair l e ∈ apply Ltbl (ZFSet.pair (ZFSet.pair b₀ r₀) w)
  have hTasks_def : Definable3 M.carrier Tasks := by
    have _ := J.mem; have _ := I.mem; have _ := C.tails_internal i I.mem
    have _ := D.mem; have _ := C.sys.internal hy_pat; have _ := B.P_mem
    have _ := C.pool_mem I.mem
    have _ := hP_code.mem; have _ := TransitiveModel.trans hT ht; have _ := hL_m
    have hdiff : Definable1 M.carrier fun l ↦ l ∈ j \ i :=
      (by zfdef : Definable1 M.carrier fun l ↦ l ∈ j ∧ l ∉ i).of_iff fun _ _ ↦ ZFSet.mem_sdiff.symm
    have hle_ri : Definable3 M.carrier fun b r' p₀ ↦
        I.poset.Le (ZFSet.pair b (restrict r' i)) p₀ := by
      have h : Definable3 M.carrier fun b r' p₀ ↦
          ∃ rr ∈ M.carrier, (∀ z ∈ M.carrier, z ∈ rr ↔
            z ∈ r' ∧ ∃ k ∈ i, ∃ e ∈ M.carrier, z = ZFSet.pair k e) ∧
          I.poset.Le (ZFSet.pair b rr) p₀ := by
        zfdef [CapturePatterns.le_def I.poset]
      refine h.of_iff fun ρ hρ ↦ ?_
      have hrm := restrict_mem (hρ 1) I.mem
      have hiff : ∀ rr ∈ M.carrier,
          (∀ z ∈ M.carrier, z ∈ rr ↔
            z ∈ ρ 1 ∧ ∃ k ∈ i, ∃ e ∈ M.carrier, z = ZFSet.pair k e) ↔
          rr = restrict (ρ 1) i := fun rr hrr ↦ by
        constructor
        · intro hall; refine ZFSet.ext fun z ↦ ?_
          by_cases hz : z ∈ M.carrier
          · refine (hall z hz).trans ?_; rw [mem_restrict]
            exact and_congr_right fun hzv ↦ exists_congr fun k ↦ and_congr_right fun _ ↦
              exists_congr fun e ↦ ⟨fun ⟨_, he⟩ ↦ he, fun he ↦
                ⟨TransitiveModel.trans (ran_mem (hρ 1)) (mem_ran.mpr ⟨k, he ▸ hzv⟩), he⟩⟩
          · exact ⟨fun hx ↦ (hz (TransitiveModel.trans hrr hx)).elim,
              fun hx ↦ (hz (TransitiveModel.trans hrm hx)).elim⟩
        · intro he z _; rw [he, mem_restrict]
          exact and_congr_right fun hzv ↦ exists_congr fun k ↦ and_congr_right fun _ ↦
            exists_congr fun e ↦ ⟨fun he' ↦
              ⟨TransitiveModel.trans (ran_mem (hρ 1)) (mem_ran.mpr ⟨k, he' ▸ hzv⟩), he'⟩,
              And.right⟩
      constructor
      · rintro ⟨rr, hrr, hri, hle⟩; rwa [← (hiff rr hrr).mp hri]
      · intro hle; exact ⟨restrict (ρ 1) i, hrm, (hiff _ hrm).mpr rfl, hle⟩
    unfold Tasks
    zfdef [hdiff, C.pool_def, C.pool_internal, def_at, hle_ri,
      CaptureVertices.def_app, CaptureVertices.app_mem]
  have hy_res : restrict y j ∈ (C.sys.poset J.mem).P :=
    C.sys.restriction (E := C.κ) (F := j) (hE := C.sys.coords) (hF := J.mem)
      (System.mem_poset.mpr ⟨hy_pat, fun _ hk ↦ C.sys.dom_subset hy_pat hk⟩)
  have hInst : PairInstructions J (restrict y j) Tasks := by
    refine ⟨hTasks_def, ?_, ?_⟩
    · intro l m hlm b hb r hr e he
        ⟨hlji, b', _, _, _, hpe, b₀, _, r₀, _, w, _, hwA, hwy, hat, _, hle⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpe
      have hpwA := D.max.1.1 hwA
      obtain ⟨b₁', _, r', _, w', _, heq, hspec⟩ := hL_spec _ hpwA
      obtain ⟨hbr, rfl⟩ := ZFSet.pair_inj.mp heq
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hbr
      obtain ⟨_, _, _, _, hvp, _, _, _, hmg⟩ := hspec hat
      have hvv := mem_pool.mp hvp
      obtain ⟨m', _, ξ, hξ, hlm', hve⟩ := hvv.parts (mem_dom.mpr ⟨_, hle⟩)
      have hmy : ZFSet.pair l m ∈ y := (mem_restrict.mp hlm).1
      have hmy' : ZFSet.pair l m' ∈ y := hwy (hmg (pair_mem_restrict.mpr ⟨hlm', hlji⟩))
      have hmm : m' = m := hy_fn.2 l m' m hmy' hmy
      exact ⟨ξ, hξ, hmm ▸ (apply_eq_of_mem hvv.fn hle).symm.trans hve⟩
    · intro l hlj _ b₁ hb₁ r₁ hr₁ b₂ hb₂ r₂ hr₂ hcomp e₁ he₁ e₂ he₂
        ⟨hlji, b₁', _, _, _, hpe₁, b₀₁, _, r₀₁, _, w₁, hw₁, hw₁A, hw₁y, hat₁, hle_r₁, hle₁⟩
        ⟨_, b₂', _, _, _, hpe₂, b₀₂, _, r₀₂, _, w₂, hw₂, hw₂A, hw₂y, _, hle_r₂, hle₂⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpe₁
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpe₂
      have hsub_lj : i ⊆ l := by
        by_contra hnl
        rcases (J.ord.mem hlj).mem_trichotomous I.ord with hlt | heq | hgt
        · exact (ZFSet.mem_sdiff.mp hlji).2 hlt
        · exact hnl (heq ▸ fun _ hx ↦ hx)
        · exact hnl ((J.ord.mem hlj).isTransitive i hgt)
      have hcomp_i : I.poset.Compat (ZFSet.pair b₀₁ r₀₁) (ZFSet.pair b₀₂ r₀₂) := by
        obtain ⟨z, hz, h1, h2⟩ := hcomp
        obtain ⟨c, hc, s', hs', rfl⟩ := ZFSet.mem_prod.mp hz
        have h1' := (J.stage l hlj).le_iff.mp h1
        have h2' := (J.stage l hlj).le_iff.mp h2
        have hsi : restrict s' i ∈ C.pool i :=
          mem_pool.mpr ((mem_pool.mp hs').cut I.mem)
        have hce1 : PairExtends f c (restrict s' i) (restrict r₁ i) :=
          h1'.2.2.2.2.2.cut (mem_pool.mp hs').fn (mem_pool.mp hr₁).fn I.ord
        have hce2 : PairExtends f c (restrict s' i) (restrict r₂ i) :=
          h2'.2.2.2.2.2.cut (mem_pool.mp hs').fn (mem_pool.mp hr₂).fn I.ord
        have hle1_i : I.poset.Le (ZFSet.pair c (restrict s' i)) (ZFSet.pair b₁ (restrict r₁ i)) :=
          I.le_iff.mpr ⟨hc, hsi, hb₁, mem_pool.mpr ((mem_pool.mp hr₁).cut I.mem),
            h1'.2.2.2.2.1, hce1⟩
        have hle2_i : I.poset.Le (ZFSet.pair c (restrict s' i)) (ZFSet.pair b₂ (restrict r₂ i)) :=
          I.le_iff.mpr ⟨hc, hsi, hb₂, mem_pool.mpr ((mem_pool.mp hr₂).cut I.mem),
            h2'.2.2.2.2.1, hce2⟩
        exact ⟨ZFSet.pair c (restrict s' i), ZFSet.pair_mem_prod.mpr ⟨hc, hsi⟩,
          hle1_i.trans hle_r₁, hle2_i.trans hle_r₂⟩
      obtain ⟨w₀, hw₀, hw01, hw02⟩ := tail_compat_of_sub hy_fn hw₁ hw₂ hw₁y hw₂y
      obtain ⟨z₀, hz₀, hz01, hz02⟩ := hcomp_i
      have haug_comp : I.augmented.Compat
          (ZFSet.pair (ZFSet.pair b₀₁ r₀₁) w₁) (ZFSet.pair (ZFSet.pair b₀₂ r₀₂) w₂) :=
        ⟨ZFSet.pair z₀ w₀, ZFSet.pair_mem_prod.mpr ⟨hz₀, hw₀⟩,
          prodPoset_le_iff.mpr ⟨hz01, hw01⟩, prodPoset_le_iff.mpr ⟨hz02, hw02⟩⟩
      have heqA : ZFSet.pair (ZFSet.pair b₀₁ r₀₁) w₁ = ZFSet.pair (ZFSet.pair b₀₂ r₀₂) w₂ := by
        by_contra hne
        exact D.max.1.2 _ hw₁A _ hw₂A hne haug_comp
      obtain ⟨hbr, rfl⟩ := ZFSet.pair_inj.mp heqA
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hbr
      have hpwA := D.max.1.1 hw₁A
      obtain ⟨_, _, _, _, _, _, heq, hspec⟩ := hL_spec _ hpwA
      obtain ⟨_, _, _, _, hvp, _, _, _, _⟩ := hspec (by rw [← heq]; exact hat₁)
      exact (mem_pool.mp hvp).fn.2 l e₁ e₂ hle₁ hle₂
  obtain ⟨rseg, hrseg_v, hgrseg, hful⟩ := mix.mix_guide hy_res hInst
  have hseg_sub : dom rseg ⊆ j \ i := by
    rw [← hrseg_v.dom_eq, hgrseg, dom_restrict]
    intro l hl
    obtain ⟨hl1, hl2⟩ := ZFSet.mem_inter.mp hl
    exact ZFSet.mem_sdiff.mpr ⟨hl2, (ZFSet.mem_sdiff.mp ((System.mem_poset.mp hy).2 hl1)).2⟩
  have hq_v : C.Valid j (splice j i rseg u) := hrseg_v.splice (mem_pool.mp hu) J.mem I.mem h
  refine ⟨splice j i rseg u, mem_pool.mpr hq_v, splice_cut (mem_pool.mp hu), ?_, ?_⟩
  · intro z hz
    obtain ⟨hz1, l, hl, m, he⟩ := mem_restrict.mp hz
    obtain ⟨hm, ξ, hξ⟩ := pair_mem_guide.mp (he ▸ hz1)
    change ZFSet.pair l (ZFSet.pair m ξ) ∈ u ∪ restrict rseg (j \ i) at hξ
    have hgr_eq : ZFSet.pair l m ∈ guide rseg C.indices := by
      rcases ZFSet.mem_union.mp hξ with h1 | h2
      · exact ((ZFSet.mem_sdiff.mp hl).2 ((mem_pool.mp hu).bound (mem_dom.mpr ⟨_, h1⟩))).elim
      · exact pair_mem_guide.mpr ⟨hm, ξ, (mem_restrict.mp h2).1⟩
    rw [hgrseg] at hgr_eq
    exact hys (he ▸ (mem_restrict.mp hgr_eq).1)
  · refine (J.supported_iff hSafeJ (ZFSet.pair_mem_prod.mpr ⟨ha, mem_pool.mpr hq_v⟩)
      (hs.tail I.mem J.mem h) (TransitiveModel.trans hT ht) hE).mpr ?_
    intro K hK haqK
    have hπ := J.hasProjection_cut I h
    have hGi : IsGeneric I.poset (projImage I.poset (PairIter.cutGraph J I) K) :=
      projImage_generic hπ hK
    have hpred : ∀ q' ∈ I.poset.P, ∃ r' ∈ I.poset.P, I.poset.Le r' q' ∧
        ∃ p' ∈ I.poset.P, ∃ w ∈ (C.sys.tail I.mem).P,
          ZFSet.pair p' w ∈ A ∧ w ⊆ y ∧ I.poset.Le r' p' := by
      intro q' hq'
      obtain ⟨x, hx, z, hz, h1, h2⟩ := D.max.2 (ZFSet.pair q' y) (ZFSet.pair_mem_prod.mpr ⟨hq', hy⟩)
      obtain ⟨p', hp', w, hw, rfl⟩ := ZFSet.mem_prod.mp (D.max.1.1 hx)
      obtain ⟨r', hr', v', hv', rfl⟩ := ZFSet.mem_prod.mp hz
      obtain ⟨hr'q, hv'y⟩ := prodPoset_le_iff.mp h1
      obtain ⟨hr'p, hv'w⟩ := prodPoset_le_iff.mp h2
      have hwy : w ⊆ y := hd w (mem_ran.mpr ⟨p', hx⟩)
        ((System.compat_iff hy hw).mp ⟨v', hv', hv'y, hv'w⟩)
      exact ⟨r', hr', hr'q, p', hp', w, hw, hx, hwy, hr'p⟩
    have hDm : ZFSet.sep (fun q' ↦ ∃ p' ∈ I.poset.P, ∃ w ∈ (C.sys.tail I.mem).P,
        ZFSet.pair p' w ∈ A ∧ w ⊆ y ∧ I.poset.Le q' p') I.poset.P ∈ M.carrier := by
      have _ := I.poset.P_mem; have _ := (C.sys.tail I.mem).P_mem
      have _ := D.mem; have _ := TransitiveModel.trans (C.sys.tail I.mem).P_mem hy
      exact sep_mem_of_definable (by zfdef [CapturePatterns.le_def I.poset]) I.poset.P_mem
    obtain ⟨q', hq'G, hq'D⟩ := hGi.meets_dense _ hDm fun r' hr' ↦ by
      obtain ⟨r'', hr'', hr''r, h1⟩ := hpred r' hr'
      exact ⟨r'', ZFSet.mem_sep.mpr ⟨hr'', h1⟩, hr''r⟩
    obtain ⟨p', hp', w, hw, hpwA, hwy, hq'p⟩ := (ZFSet.mem_sep.mp hq'D).2
    have hp'G := hGi.upward hq'G hp' hq'p
    have hauG : ZFSet.pair a u ∈ projImage I.poset (PairIter.cutGraph J I) K := by
      refine ⟨ZFSet.pair_mem_prod.mpr ⟨ha, hu⟩, ZFSet.pair a (splice j i rseg u), haqK, ?_⟩
      rw [PairIter.apply_cutGraph J I h ha (mem_pool.mpr hq_v), splice_cut (mem_pool.mp hu)]
      exact I.poset.le_refl _ (ZFSet.pair_mem_prod.mpr ⟨ha, hu⟩)
    have hpos_rho : At P_rho (ZFSet.pair p' w) t :=
      (D.verdict _ hpwA).resolve_right (hf.not_refuted hs.fn
        (let ⟨z', hz'G, hz'a, hz'p⟩ := hGi.directed hauG hp'G
         ⟨z', hGi.subset hz'G, hz'a, hz'p⟩) hw (hwy.trans hys))
    obtain ⟨b₀, hb₀, r₀, hr₀, rfl⟩ := ZFSet.mem_prod.mp hp'
    obtain ⟨b', _, r', _, w', _, heq, hspec⟩ := hL_spec _ (D.max.1.1 hpwA)
    obtain ⟨hbr, rfl⟩ := ZFSet.pair_inj.mp heq
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hbr
    obtain ⟨c₀, hc₀, w₀, hw₀, hvp, hf₀, hle₀, hw0w, hmt₀⟩ := hspec hpos_rho
    let v := apply Ltbl (ZFSet.pair (ZFSet.pair b₀ r₀) w)
    obtain ⟨z', hz'G, hz'p, hz'a⟩ := hGi.directed hp'G hauG
    obtain ⟨c, hc, r, hr, rfl⟩ := ZFSet.mem_prod.mp (hGi.subset hz'G)
    have hcb : B.Le c b₀ := (I.le_iff.mp hz'p).2.2.2.2.1
    have hca : B.Le c a := (I.le_iff.mp hz'a).2.2.2.2.1
    have hbb' : B.Le b₀ c₀ := (I.le_iff.mp hle₀).2.2.2.2.1
    have hcr_v : PairExtends f c r (restrict v i) :=
      (I.le_iff.mp (hz'p.trans hle₀)).2.2.2.2.2
    have hcr_u : PairExtends f c r u := (I.le_iff.mp hz'a).2.2.2.2.2
    have hsp_K : ZFSet.pair c (splice j i (splice j i rseg u) r) ∈ K := by
      obtain ⟨_, x, hxK, hxeq⟩ := hz'G
      obtain ⟨c₁, hc₁, r₁, hr₁, rfl⟩ := ZFSet.mem_prod.mp (hK.subset hxK)
      rw [PairIter.apply_cutGraph J I h hc₁ hr₁] at hxeq
      obtain ⟨w₁, hw₁K, hw₁x, hw₁a⟩ := hK.directed hxK haqK
      obtain ⟨d₁, hd₁, s₁, hs₁, rfl⟩ := ZFSet.mem_prod.mp (hK.subset hw₁K)
      have h1 := J.le_iff.mp hw₁x
      have h2 := J.le_iff.mp hw₁a
      have hsd : I.poset.Le (ZFSet.pair d₁ (restrict s₁ i)) (ZFSet.pair c r) :=
        I.le_iff.mpr ⟨hd₁, mem_pool.mpr ((mem_pool.mp hs₁).cut I.mem),
          hc, hr, h1.2.2.2.2.1.trans (I.le_iff.mp hxeq).2.2.2.2.1,
          I.extends_trans h1.2.2.2.2.1
            ((mem_pool.mp hs₁).cut I.mem) ((mem_pool.mp hr₁).cut I.mem) (mem_pool.mp hr)
            (h1.2.2.2.2.2.cut (mem_pool.mp hs₁).fn (mem_pool.mp hr₁).fn I.ord)
            (I.le_iff.mp hxeq).2.2.2.2.2⟩
      have hsp_v : C.Valid j (splice j i (splice j i rseg u) r) :=
        hq_v.splice (mem_pool.mp hr) J.mem I.mem h
      have hd₁_sp : J.poset.Le (ZFSet.pair d₁ s₁)
          (ZFSet.pair c (splice j i (splice j i rseg u) r)) := by
        refine J.le_iff.mpr ⟨hd₁, hs₁, hc, mem_pool.mpr hsp_v,
          (I.le_iff.mp hsd).2.2.2.2.1, fun l hl ↦ ?_, fun l hl ↦ ?_⟩
        · by_cases hli : l ∈ i
          · have hrl : l ∈ dom r := by
              obtain ⟨y, hy⟩ := mem_dom.mp hl
              rcases ZFSet.mem_union.mp hy with hyr | hys'
              · exact mem_dom.mpr ⟨y, hyr⟩
              · obtain ⟨_, m, hm, _, he⟩ := mem_restrict.mp hys'
                exact ((ZFSet.mem_sdiff.mp hm).2 ((ZFSet.pair_inj.mp he).1 ▸ hli)).elim
            exact (mem_dom.mp ((I.le_iff.mp hsd).2.2.2.2.2.1 hrl)).elim fun y hy ↦
              mem_dom.mpr ⟨y, (mem_restrict.mp hy).1⟩
          · have hql : l ∈ dom (splice j i rseg u) := by
              obtain ⟨y, hy⟩ := mem_dom.mp hl
              rcases ZFSet.mem_union.mp hy with hyr | hys'
              · exact (hli ((mem_pool.mp hr).bound (mem_dom.mpr ⟨y, hyr⟩))).elim
              · exact mem_dom.mpr ⟨y, (mem_restrict.mp hys').1⟩
            exact h2.2.2.2.2.2.1 hql
        · by_cases hli : l ∈ i
          · have hrl : l ∈ dom r := by
              obtain ⟨y, hy⟩ := mem_dom.mp hl
              rcases ZFSet.mem_union.mp hy with hyr | hys'
              · exact mem_dom.mpr ⟨y, hyr⟩
              · obtain ⟨_, m, hm, _, he⟩ := mem_restrict.mp hys'
                exact ((ZFSet.mem_sdiff.mp hm).2 ((ZFSet.pair_inj.mp he).1 ▸ hli)).elim
            have happ : apply (splice j i (splice j i rseg u) r) l = apply r l :=
              apply_eq_of_mem hsp_v.fn
                (ZFSet.mem_union.mpr (.inl (pair_apply_mem (mem_pool.mp hr).fn hrl)))
            have hcut : restrict s₁ l = restrict (restrict s₁ i) l := by
              ext z; simp only [mem_restrict]
              constructor
              · rintro ⟨hz, m, hm, y, he⟩
                exact ⟨⟨hz, m, I.ord.isTransitive l hli hm, y, he⟩, m, hm, y, he⟩
              · rintro ⟨⟨hz, _⟩, m, hm, y, he⟩; exact ⟨hz, m, hm, y, he⟩
            rw [happ, hcut]
            have hs1_l : l ∈ dom s₁ :=
              (mem_dom.mp ((I.le_iff.mp hsd).2.2.2.2.2.1 hrl)).elim fun y hy ↦
                mem_dom.mpr ⟨y, (mem_restrict.mp hy).1⟩
            rw [← apply_restrict (mem_pool.mp hs₁).fn hs1_l hli]
            exact (I.le_iff.mp hsd).2.2.2.2.2.2 l hrl
          · have hql : l ∈ dom (splice j i rseg u) := by
              obtain ⟨y, hy⟩ := mem_dom.mp hl
              rcases ZFSet.mem_union.mp hy with hyr | hys'
              · exact (hli ((mem_pool.mp hr).bound (mem_dom.mpr ⟨y, hyr⟩))).elim
              · exact mem_dom.mpr ⟨y, (mem_restrict.mp hys').1⟩
            have happ : apply (splice j i (splice j i rseg u) r) l = apply (splice j i rseg u) l :=
              apply_eq_of_mem hsp_v.fn (ZFSet.mem_union.mpr (.inr
                (pair_mem_restrict.mpr ⟨pair_apply_mem hq_v.fn hql,
                  ZFSet.mem_sdiff.mpr ⟨hq_v.bound hql, hli⟩⟩)))
            rw [happ]
            exact h2.2.2.2.2.2.2 l hql
      exact hK.upward hw₁K (ZFSet.pair_mem_prod.mpr ⟨hc, mem_pool.mpr hsp_v⟩) hd₁_sp
    have hsp_v : C.Valid j (splice j i (splice j i rseg u) r) :=
      hq_v.splice (mem_pool.mp hr) J.mem I.mem h
    have hsp_to_v : J.poset.Le (ZFSet.pair c (splice j i (splice j i rseg u) r))
        (ZFSet.pair c₀ v) := by
      refine J.le_iff.mpr ⟨hc, mem_pool.mpr hsp_v, hc₀, hvp, hcb.trans hbb',
        fun l hl ↦ ?_, fun l hl ↦ ?_⟩
      · by_cases hli : l ∈ i
        · have hl' : l ∈ dom (restrict v i) := by
            rw [dom_restrict]; exact ZFSet.mem_inter.mpr ⟨hl, hli⟩
          obtain ⟨e, he⟩ := mem_dom.mp (hcr_v.1 hl')
          exact mem_dom.mpr ⟨e, ZFSet.mem_union.mpr (.inl he)⟩
        · have hlji : l ∈ j \ i := ZFSet.mem_sdiff.mpr ⟨(mem_pool.mp hvp).bound hl, hli⟩
          obtain ⟨m, _, ξ, _, hlm, _⟩ := (mem_pool.mp hvp).parts hl
          have hmy : ZFSet.pair l m ∈ y := hwy (hmt₀ (pair_mem_restrict.mpr ⟨hlm, hlji⟩))
          have hld : l ∈ dom (restrict y j) :=
            mem_dom.mpr ⟨m, pair_mem_restrict.mpr ⟨hmy, (mem_pool.mp hvp).bound hl⟩⟩
          rw [← hgrseg, hrseg_v.dom_eq] at hld
          obtain ⟨e, he⟩ := mem_dom.mp hld
          exact mem_dom.mpr ⟨e, ZFSet.mem_union.mpr (.inr
            (pair_mem_restrict.mpr ⟨ZFSet.mem_union.mpr (.inr
              (pair_mem_restrict.mpr ⟨he, hlji⟩)), hlji⟩))⟩
      · by_cases hli : l ∈ i
        · have hl' : l ∈ dom (restrict v i) := by
            rw [dom_restrict]; exact ZFSet.mem_inter.mpr ⟨hl, hli⟩
          have hcut : restrict (splice j i (splice j i rseg u) r) l = restrict r l := by
            ext z; simp only [mem_restrict]
            refine ⟨fun ⟨hz, m, hm, y, he⟩ ↦ ?_, fun ⟨hz, m, hm, y, he⟩ ↦
              ⟨ZFSet.mem_union.mpr (.inl hz), m, hm, y, he⟩⟩
            rcases ZFSet.mem_union.mp hz with hzr | hzq
            · exact ⟨hzr, m, hm, y, he⟩
            · obtain ⟨_, m', hm', _, he'⟩ := mem_restrict.mp hzq
              obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp (he.symm.trans he')
              exact ((ZFSet.mem_sdiff.mp hm').2 (I.ord.isTransitive l hli hm)).elim
          have happ : apply (splice j i (splice j i rseg u) r) l = apply r l :=
            apply_eq_of_mem hsp_v.fn
              (ZFSet.mem_union.mpr (.inl (pair_apply_mem (mem_pool.mp hr).fn (hcr_v.1 hl'))))
          rw [hcut, happ]
          have h1 := hcr_v.2 l hl'
          rwa [apply_restrict (mem_pool.mp hvp).fn hl hli] at h1
        · have hlji : l ∈ j \ i := ZFSet.mem_sdiff.mpr ⟨(mem_pool.mp hvp).bound hl, hli⟩
          obtain ⟨m, _, ξ, _, hlm, _⟩ := (mem_pool.mp hvp).parts hl
          have hmy : ZFSet.pair l m ∈ y := hwy (hmt₀ (pair_mem_restrict.mpr ⟨hlm, hlji⟩))
          have hld : l ∈ dom (restrict y j) :=
            mem_dom.mpr ⟨m, pair_mem_restrict.mpr ⟨hmy, (mem_pool.mp hvp).bound hl⟩⟩
          have hsub_il : i ⊆ l := by
            by_contra hnl
            rcases (J.ord.mem ((mem_pool.mp hvp).bound hl)).mem_trichotomous I.ord
              with hlt | heq | hgt
            · exact hli hlt
            · exact hnl (heq ▸ fun _ hx ↦ hx)
            · exact hnl ((J.ord.mem ((mem_pool.mp hvp).bound hl)).isTransitive i hgt)
          have hres_i : restrict (restrict (splice j i (splice j i rseg u) r) l) i = r := by
            ext z; simp only [mem_restrict]
            constructor
            · rintro ⟨⟨hz, _⟩, m', hm', y', he'⟩
              rcases ZFSet.mem_union.mp hz with hzr | hzq
              · exact hzr
              · obtain ⟨_, m'', hm'', _, he''⟩ := mem_restrict.mp hzq
                obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp (he'.symm.trans he'')
                exact ((ZFSet.mem_sdiff.mp hm'').2 hm').elim
            · intro hzr
              obtain ⟨m', y', rfl⟩ := (mem_pool.mp hr).fn.1 z hzr
              have hm' : m' ∈ i := (mem_pool.mp hr).bound (mem_dom.mpr ⟨y', hzr⟩)
              exact ⟨⟨ZFSet.mem_union.mpr (.inl hzr), m', hsub_il hm', y', rfl⟩, m', hm', y', rfl⟩
          have htask : Tasks l (ZFSet.pair c (restrict (splice j i (splice j i rseg u) r) l))
              (apply v l) :=
            ⟨hlji, c, hc, _, mem_pool.mpr (hsp_v.cut
                (TransitiveModel.trans J.mem ((mem_pool.mp hvp).bound hl))), rfl,
              b₀, hb₀, r₀, hr₀, w, hw, hpwA, hwy, hpos_rho,
              by rwa [hres_i],
              pair_apply_mem (mem_pool.mp hvp).fn hl⟩
          have happ_eq : apply (splice j i (splice j i rseg u) r) l = apply rseg l :=
            apply_eq_of_mem hsp_v.fn (ZFSet.mem_union.mpr (.inr
              (pair_mem_restrict.mpr ⟨ZFSet.mem_union.mpr (.inr
                (pair_mem_restrict.mpr ⟨pair_apply_mem hrseg_v.fn (by
                  rw [← hrseg_v.dom_eq, hgrseg]; exact hld), hlji⟩)), hlji⟩)))
          rw [happ_eq]
          exact (hful l hld c hc (restrict (splice j i (splice j i rseg u) r) l)
            (mem_pool.mpr (hsp_v.cut (TransitiveModel.trans J.mem ((mem_pool.mp hvp).bound hl))))
            (apply v l) ((mem_pool.mp hvp).entry hl) htask).1
    exact ⟨ZFSet.pair c₀ v, hK.upward hsp_K (ZFSet.pair_mem_prod.mpr ⟨hc₀, hvp⟩) hsp_to_v,
      w₀, hw₀, hw0w.trans (hwy.trans hys), J.augForces_iff.mp hf₀⟩

end PairIter

end TopologyByExample.Forcing.CaptureWideModels
