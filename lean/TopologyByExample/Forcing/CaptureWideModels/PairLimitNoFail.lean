/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.PairPureLimit

/-!
# Pure failure propagation and `limit_answers` for `PairIter`

Mirroring `CapturePure/{Negation,Answers}.lean` for pattern-guided
extra-vertex iterations `PairIter C B f i`:

1. `PairIter.neg`, `PairIter.rho_def`, `PairIter.failure`: uniform
   definability of complement events and pure-truth failure inside `M.carrier`.
2. `PairIter.seen_rho` and `PairIter.seen_failure`: seeing `rho` at cut `i`
   is equivalent to `Witness` from `i` to `j`, and seeing `failure` is its
   exact negation.
3. `PairIter.PairMixing.failure_step` and `failure_propagates`: pure failure
   propagates across any `Cuts M.carrier i δ x` whenever all proper segments
   satisfy `Answers`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CapturePatterns CaptureEvents CaptureVertices CaptureStart
open CaptureIteration CaptureIteration.Plan CaptureTheta

variable {M : CTM.{u}} {C : Plan M.carrier true} {B : ForcingPoset M.carrier}
  {i j k δ f p q r a b u v w s t T E F x : ZFSet.{u}} {G : Set ZFSet.{u}}

namespace PairIter

/-! ### 1. Negation, `rho_def`, and `failure` for `PairIter` -/

/-- The opposite event in `PairIter.augmented`, uniformly over all cuts. -/
def neg (C : Plan M.carrier true) (B : ForcingPoset M.carrier) (f i T E : ZFSet.{u}) :=
  ZFSet.pairSep (fun p t ↦ ∀ q ∈ augP C B i, augLe C B f i q p → ¬ At E q t)
    (augP C B i) T

/-- At a valid cut of `PairIter`, `neg` agrees with `opposite I.augmented`. -/
theorem neg_eq (I : PairIter C B f i) :
    neg C B f i T E = opposite I.augmented T E := by
  unfold neg opposite Refutes
  simp only [I.augP_eq, I.augLe_iff]

/-- `neg` belongs to `M.carrier`. -/
theorem neg_mem (hf : f ∈ M.carrier) (hi : i ∈ M.carrier) (hT : T ∈ M.carrier)
    (hE : E ∈ M.carrier) : neg C B f i T E ∈ M.carrier := by
  refine pairSep_mem ?_ (augP_mem (C := C) (B := B) hi) hT
  zfdef [def_augP C B, fun i hi ↦ augP_mem (C := C) (B := B) hi, def_augLe hf, def_at]

/-- Uniform definability of `neg` inside `M.carrier`. -/
theorem neg_def (hf : f ∈ M.carrier) :
    Def4 M.carrier (fun A i T E ↦ A = neg C B f i T E) := by
  have h : Def4 M.carrier (fun A i T E ↦ ∀ z ∈ M.carrier, z ∈ A ↔
      ∃ p ∈ augP C B i, ∃ t ∈ T, z = ZFSet.pair p t ∧
        ∀ q ∈ augP C B i, augLe C B f i q p → ¬ At E q t) := by
    bookdef [def_augP C B, fun i hi ↦ augP_mem (C := C) (B := B) hi, def_augLe hf, def_at]
  unfold Def4 at h ⊢
  refine h.of_iff fun ρ hρ ↦ ?_
  change _ ↔ ρ 0 = neg C B f (ρ 1) (ρ 2) (ρ 3)
  rw [internal_ext (hρ 0) (neg_mem hf (hρ 1) (hρ 2) (hρ 3))]
  exact forall₂_congr fun _ _ ↦ iff_congr Iff.rfl ZFSet.mem_pairSep.symm

/-- Uniform definability of `rho` inside `M.carrier`. -/
theorem rho_def (hf : f ∈ M.carrier) :
    Def5 M.carrier (fun A i j T E ↦ A = rho C B f i j T E) := by
  have h : Def5 M.carrier (fun A i j T E ↦ ∀ z ∈ M.carrier, z ∈ A ↔
      ∃ p ∈ augP C B i, ∃ t ∈ T, z = ZFSet.pair p t ∧ canMatch C B f i j E p t) := by
    bookdef [def_augP C B, fun i hi ↦ augP_mem (C := C) (B := B) hi, def_canMatch hf]
  unfold Def5 at h ⊢
  refine h.of_iff fun ρ hρ ↦ ?_
  change _ ↔ ρ 0 = rho C B f (ρ 1) (ρ 2) (ρ 3) (ρ 4)
  rw [internal_ext (hρ 0) (rho_mem hf (hρ 1) (hρ 2) (hρ 3) (hρ 4))]
  exact forall₂_congr fun _ _ ↦ iff_congr Iff.rfl ZFSet.mem_pairSep.symm

/-- Definability of `rho` with fixed upper cut, domain, and event. -/
theorem rho_below_def (hf : f ∈ M.carrier) (hj : j ∈ M.carrier) (hT : T ∈ M.carrier)
    (hE : E ∈ M.carrier) :
    Definable2 M.carrier (fun A i ↦ A = rho C B f i j T E) := by
  unfold Definable2
  refine Def5.app (rho_def hf) (.var 0) (.var 1) ?_ ?_ ?_ <;> zfdef

/-- Failure of pure matching truth from cut `i` to cut `δ`. -/
def failure (C : Plan M.carrier true) (B : ForcingPoset M.carrier) (f δ T E i : ZFSet.{u}) :=
  neg C B f i T (rho C B f i δ T E)

/-- `failure` belongs to `M.carrier`. -/
theorem failure_mem (hf : f ∈ M.carrier) (hδ : δ ∈ M.carrier) (hT : T ∈ M.carrier)
    (hE : E ∈ M.carrier) : ∀ i ∈ M.carrier, failure C B f δ T E i ∈ M.carrier :=
  fun _ hi ↦ neg_mem hf hi hT (rho_mem hf hi hδ hT hE)

/-- Definability of `failure` as a function of the lower cut `i`. -/
theorem failure_def (hf : f ∈ M.carrier) (hδ : δ ∈ M.carrier) (hT : T ∈ M.carrier)
    (hE : E ∈ M.carrier) :
    Definable2 M.carrier (fun A i ↦ A = failure C B f δ T E i) := by
  have hr : ∀ i ∈ M.carrier, rho C B f i δ T E ∈ M.carrier :=
    fun _ hi ↦ rho_mem hf hi hδ hT hE
  unfold Definable2 failure
  refine Def4.app (neg_def hf) (.var 0) (.var 1) ?_ ?_ <;>
    zfdef [rho_below_def hf hδ hT hE, hr]

/-- `failure` is an open code for `I.augmented`. -/
theorem failure_code (I : PairIter C B f i) (K : PairIter C B f δ)
    (hT : T ∈ M.carrier) (hE : E ∈ M.carrier) :
    Code I.augmented T (failure C B f δ T E i) := by
  rw [failure, I.neg_eq]
  exact opposite_code _ hT (I.rho_code K hT hE).mem

/-! ### 2. `seen_rho`, `seen_failure`, and `failure_step` -/

/-- Seeing `rho C B f i j T E` at cut `i` is equivalent to `K.Witness i G s E t`. -/
theorem seen_rho (I : PairIter C B f i) (K : PairIter C B f j) (h : i ⊆ j)
    (hSafeI : I.Safe) (hG : IsGeneric I.poset G) (hs : C.Pattern i s)
    (hT : T ∈ M.carrier) (ht : t ∈ T) (hE : E ∈ M.carrier) :
    I.Seen s (rho C B f i j T E) G t ↔ K.Witness i G s E t := by
  have hcode := I.rho_code K hT hE
  constructor
  · rintro ⟨p, hpG, w, hw, hws, hf⟩
    obtain ⟨A, D⟩ := I.decision hcode.mem (TransitiveModel.trans hT ht)
    obtain ⟨y, hy, hys, hd⟩ := hSafeI.spans hs D
    have hpred : ∀ q ∈ I.poset.P, ∃ r ∈ I.poset.P, I.poset.Le r q ∧
        ∃ u ∈ I.poset.P, ∃ w' ∈ (C.sys.tail I.mem).P,
          ZFSet.pair u w' ∈ A ∧ w' ⊆ y ∧ I.poset.Le r u := by
      intro q hq
      obtain ⟨x', hx', z, hz, h1, h2⟩ := D.max.2 (ZFSet.pair q y)
        (ZFSet.pair_mem_prod.mpr ⟨hq, hy⟩)
      obtain ⟨u, hu, w', hw', rfl⟩ := ZFSet.mem_prod.mp (D.max.1.1 hx')
      obtain ⟨r, hr, v', hv', rfl⟩ := ZFSet.mem_prod.mp hz
      obtain ⟨hrq, hvy⟩ := prodPoset_le_iff.mp h1
      obtain ⟨hru, hvw'⟩ := prodPoset_le_iff.mp h2
      have hwy : w' ⊆ y := hd w' (mem_ran.mpr ⟨u, hx'⟩)
        ((System.compat_iff hy hw').mp ⟨v', hv', hvy, hvw'⟩)
      exact ⟨r, hr, hrq, u, hu, w', hw', hx', hwy, hru⟩
    have hDm : ZFSet.sep (fun q ↦ ∃ u ∈ I.poset.P, ∃ w' ∈ (C.sys.tail I.mem).P,
        ZFSet.pair u w' ∈ A ∧ w' ⊆ y ∧ I.poset.Le q u) I.poset.P ∈ M.carrier := by
      have _ := I.poset.P_mem; have _ := (C.sys.tail I.mem).P_mem
      have _ := D.mem; have _ := TransitiveModel.trans (C.sys.tail I.mem).P_mem hy
      exact sep_mem_of_definable (by zfdef [CapturePatterns.le_def I.poset]) I.poset.P_mem
    obtain ⟨q, hqG, hqD⟩ := hG.meets_dense _ hDm fun r hr ↦ by
      obtain ⟨r', hr', hr'r, h'⟩ := hpred r hr
      exact ⟨r', ZFSet.mem_sep.mpr ⟨hr', h'⟩, hr'r⟩
    obtain ⟨u, hu, w', hw', haw, hwy, hqu⟩ := (ZFSet.mem_sep.mp hqD).2
    have huG := hG.upward hqG hu hqu
    have hcomp : I.poset.Compat p u :=
      let ⟨z', hz'G, hz'p, hz'u⟩ := hG.directed hpG huG
      ⟨z', hG.subset hz'G, hz'p, hz'u⟩
    have hpos : At (rho C B f i j T E) (ZFSet.pair u w') t :=
      (D.verdict _ haw).resolve_right
        (Supported.not_refuted ⟨w, hw, hws, hf⟩ hs.fn hcomp hw' (hwy.trans hys))
    obtain ⟨a, ha, v, hv, w₁, hw₁, hf₁, hle₁, hsub₁, hgd₁⟩ :=
      (I.at_rho K (D.max.1.1 haw) ht).mp hpos
    have hresG : ZFSet.pair a (restrict v i) ∈ G := hG.upward huG
      (ZFSet.pair_mem_prod.mpr ⟨ha, mem_pool.mpr ((mem_pool.mp hv).cut I.mem)⟩) hle₁
    have hmt : CaptureIteration.Plan.Matches i j s v C.indices :=
      fun _ hz ↦ hys (hwy (hgd₁ hz))
    exact ⟨a, ha, v, hv, hresG, hmt, w₁, hw₁, hsub₁.trans (hwy.trans hys), hf₁⟩
  · rintro ⟨a, ha, v, hv, hresG, hmt, w₁, hw₁, hws₁, hf₁⟩
    let seg := dom (restrict (guide v C.indices) (j \ i))
    have hseg_m : seg ∈ M.carrier :=
      dom_mem (restrict_mem (guideOn_internal C.indices_mem v (mem_pool.mp hv).mem)
        (sdiff_mem K.mem I.mem))
    have hseg_sub : seg ⊆ C.κ \ i := fun l hl ↦ by
      obtain ⟨y, hy⟩ := mem_dom.mp hl
      obtain ⟨_, m, hm, _, he⟩ := mem_restrict.mp hy
      obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp he
      exact ZFSet.mem_sdiff.mpr ⟨K.sub (ZFSet.mem_sdiff.mp hm).1, (ZFSet.mem_sdiff.mp hm).2⟩
    have hseg_cnt : IsCountableIn M.carrier seg :=
      isCountableIn_of_subset hseg_m (dom_mem (mem_pool.mp hv).mem)
        (fun l hl ↦ by
          obtain ⟨y, hy⟩ := mem_dom.mp hl
          obtain ⟨hz1, m, _, y', he⟩ := mem_restrict.mp hy
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
          obtain ⟨_, ξ, hξ⟩ := pair_mem_guide.mp hz1
          exact mem_dom.mpr ⟨_, hξ⟩)
        (mem_pool.mp hv).countable
    obtain ⟨y₁, hy₁, hy₁s, hy₁c⟩ := hs.covers seg hseg_m hseg_sub hseg_cnt
    have hy₁p : y₁ ∈ (C.sys.tail I.mem).P := hy₁
    have hw₁_i : restrict w₁ (C.κ \ i) ∈ (C.sys.tail I.mem).P :=
      C.sys.restriction (E := C.κ) (F := C.κ \ i) (hE := C.sys.coords)
        (hF := sdiff_mem C.sys.coords I.mem)
        (System.mem_poset.mpr ⟨(System.mem_poset.mp hw₁).1,
          fun l hl ↦ C.sys.dom_subset (System.mem_poset.mp hw₁).1 hl⟩)
    have hw₁s_i : restrict w₁ (C.κ \ i) ⊆ s := fun _ hz ↦ hws₁ (mem_restrict.mp hz).1
    let w_u := restrict w₁ (C.κ \ i) ∪ y₁
    have hwu_m : w_u ∈ (C.sys.tail I.mem).P :=
      System.mem_poset.mpr
        ⟨patterns_union_of_agree (System.mem_poset.mp hw₁_i).1 (System.mem_poset.mp hy₁p).1
            (fun l x₁ x₂ h1 h2 ↦ hs.fn.2 l x₁ x₂ (hw₁s_i h1) (hy₁s h2)),
         fun l hl ↦ by
           obtain ⟨y, hy⟩ := mem_dom.mp hl
           rcases ZFSet.mem_union.mp hy with h1 | h2
           · exact (System.mem_poset.mp hw₁_i).2 (mem_dom.mpr ⟨y, h1⟩)
           · exact (System.mem_poset.mp hy₁p).2 (mem_dom.mpr ⟨y, h2⟩)⟩
    have hwu_s : w_u ⊆ s := fun _ hz ↦ (ZFSet.mem_union.mp hz).elim (hw₁s_i ·) (hy₁s ·)
    have hsub_w : w₁ ⊆ w_u := fun z hz ↦ by
      obtain ⟨l, y, rfl⟩ := (C.sys.function (System.mem_poset.mp hw₁).1).1 z hz
      have hl : l ∈ C.κ \ j := (System.mem_poset.mp hw₁).2 (mem_dom.mpr ⟨y, hz⟩)
      exact ZFSet.mem_union.mpr (.inl (pair_mem_restrict.mpr ⟨hz,
        ZFSet.mem_sdiff.mpr ⟨(ZFSet.mem_sdiff.mp hl).1,
          fun hli ↦ (ZFSet.mem_sdiff.mp hl).2 (h hli)⟩⟩))
    have hgd : restrict (guide v C.indices) (j \ i) ⊆ w_u := fun z hz ↦ by
      obtain ⟨_, l, hl, y, he⟩ := mem_restrict.mp hz
      have hzs : z ∈ s := hmt hz
      have hld : l ∈ seg := mem_dom.mpr ⟨y, he ▸ hz⟩
      obtain ⟨y', hy'⟩ := mem_dom.mp (hy₁c hld)
      have heq : y' = y := hs.fn.2 l y' y (hy₁s hy') (he ▸ hzs)
      exact ZFSet.mem_union.mpr (.inr (he ▸ heq ▸ hy'))
    have hv_res : ZFSet.pair a (restrict v i) ∈ I.poset.P :=
      ZFSet.pair_mem_prod.mpr ⟨ha, mem_pool.mpr ((mem_pool.mp hv).cut I.mem)⟩
    exact ⟨ZFSet.pair a (restrict v i), hresG, w_u, hwu_m, hwu_s,
      hcode.forces ((I.at_rho K (ZFSet.pair_mem_prod.mpr ⟨hv_res, hwu_m⟩) ht).mpr
        ⟨a, ha, v, hv, w₁, hw₁, hf₁, I.poset.le_refl _ hv_res, hsub_w, hgd⟩)⟩

/-- Seeing `failure` at cut `i` is equivalent to `¬ K.Witness i G s E t`. -/
theorem seen_failure (I : PairIter C B f i) (K : PairIter C B f δ) (h : i ⊆ δ)
    (hSafeI : I.Safe) (hG : IsGeneric I.poset G) (hs : C.Pattern i s)
    (hT : T ∈ M.carrier) (ht : t ∈ T) (hE : E ∈ M.carrier) :
    I.Seen s (failure C B f δ T E i) G t ↔ ¬ K.Witness i G s E t := by
  rw [failure, I.neg_eq, I.seen_opposite_of_not_seen hSafeI hG hs hT ht (I.rho_code K hT hE),
    I.seen_rho K h hSafeI hG hs hT ht hE]

/-- Pure failure propagates from cut `i` to `rho i j (failure δ j)` whenever
`Answers I J` holds. -/
theorem PairMixing.failure_step {K₀ : PairIter C B f δ} (mix : PairMixing K₀)
    (I : PairIter C B f i) (J : PairIter C B f j) (hij : i ⊆ j) (hδ : j ⊆ δ)
    (hSafeI : I.Safe) (hSafeJ : J.Safe) (hSafeK : K₀.Safe)
    (ha : Answers I J) (hs : C.Pattern i s) (hG : IsGeneric I.poset G)
    (hT : T ∈ M.carrier) (ht : t ∈ T) (hE : Code K₀.augmented T E)
    (h : I.Seen s (failure C B f δ T E i) G t) :
    I.Seen s (rho C B f i j T (failure C B f δ T E j)) G t := by
  have hn := (I.seen_failure K₀ (fun _ hx ↦ hδ (hij hx)) hSafeI hG hs hT ht hE.mem).mp h
  rw [I.seen_rho J hij hSafeI hG hs hT ht (J.failure_code K₀ hT hE.mem).mem,
    failure, J.neg_eq]
  exact (ha hs hG hT ht (J.rho_code K₀ hT hE.mem)).resolve_left fun hw ↦
    hn ((PairMixing.witness_compose mix I J hij hδ hSafeJ hSafeK hT ht hE hs).mp hw)

/-- If all proper segments satisfy `Answers`, pure failure propagates along
every `Cuts M.carrier i δ x`. -/
theorem PairMixing.failure_propagates {K₀ : PairIter C B f δ} (mix : PairMixing K₀)
    (H : Cuts M.carrier i δ x) (I : PairIter C B f i)
    (hSafeK : K₀.Safe)
    (hSafe : ∀ j, ∀ hj : j ∈ δ, (K₀.stage j hj).Safe)
    (ha : ∀ j, ∀ hj : j ∈ δ, ∀ k, ∀ J : PairIter C B f k, k ⊆ j →
      Answers J (K₀.stage j hj))
    (hs : C.Pattern i s) (hT : T ∈ M.carrier) (ht : t ∈ T) (hE : Code K₀.augmented T E) :
    ∀ n, ∀ hn : n ∈ ZFSet.omega.{u},
      ∀ G, IsGeneric (K₀.stage _ (H.inside n hn)).poset G →
        (K₀.stage _ (H.inside n hn)).Seen s (failure C B f δ T E (apply x n)) G t →
        (K₀.stage _ (H.inside n hn)).Seen s
          (rho C B f (apply x n) (apply x (insert n n)) T
            (failure C B f δ T E (apply x (insert n n)))) G t := by
  intro n hn G hG h
  have h1 := H.inside n hn
  have h2 := H.inside _ (next_nat hn)
  exact PairMixing.failure_step mix (K₀.stage _ h1) (K₀.stage _ h2) (H.step n hn)
    (K₀.ord.isTransitive _ h2) (hSafe _ h1) (hSafe _ h2) hSafeK
    (ha _ h2 _ (K₀.stage _ h1) (H.step n hn))
    (hs.tail I.mem (K₀.stage _ h1).mem (H.lower hn)) hG hT ht hE h

end PairIter

end TopologyByExample.Forcing.CaptureWideModels
