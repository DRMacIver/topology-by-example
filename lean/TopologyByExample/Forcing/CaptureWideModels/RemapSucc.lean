/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.RemapLimit
public import TopologyByExample.Forcing.CaptureWideModels.WideStageRemap
public import TopologyByExample.Forcing.CaptureWideModels.WideStageSucc
public import TopologyByExample.Forcing.CaptureWideModels.WideStagePushAuto

/-!
# Universal successor-step preservation for `remapGraph`

Proves the coordinate-independent successor transition lemmas for the
guide-preserving remapping `remapGraph P_tag kinds (n + 1)`:

1. `incompat_push_remap`: incompatibility preservation along `remapGraph`
   across any successor step (`tree`, `fan`, `borel`) from prefix
   `incompat_pres` and `hcompat_new`.
2. `predense_push_remap`: maximal-antichain predensity preservation across
   any successor step from prefix `reduction_pres` and fiber-level
   compatibility (`hfiber`).
3. `completeEmbed_remap_succ`: packages `remapGraph`, `hmono`, `incompat`,
   and `reduction_of_predense_max_antichain` into a `CompleteEmbedding`.
4. `idCompleteEmbed`: identity `CompleteEmbedding P P` for the `k = 0` case.
5. `remap_comm_nat`: exact commutativity of `emb n k` across all `n, k, r : ℕ`
   when `emb n 0 = id` and `emb n (k + 1) = remapGraph P_tag kinds (n + 1)`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CaptureVertices CapturePatterns CaptureWide
open CaptureIteration CaptureIteration.Plan CaptureTheta TagPartition

/-! ### 1. Identity `CompleteEmbedding` for `k = 0` -/

/-- The identity `CompleteEmbedding P P` on any forcing poset `P`. -/
def idCompleteEmbed {M : CTM.{u}} (P : ForcingPoset M.carrier) : CompleteEmbedding P P where
  fn := ZFSet.pairSep (fun p q ↦ p = q) P.P P.P
  fn_mem := pairSep_mem (by zfdef) P.P_mem P.P_mem
  isFunc := ⟨Filling.pairSep_subset, fun p hp ↦
    ⟨p, Filling.pair_mem_pairSep.mpr ⟨hp, hp, rfl⟩,
      fun _ h ↦ (Filling.pair_mem_pairSep.mp h).2.2.symm⟩⟩
  map_one := by
    have hfun : IsFunction (ZFSet.pairSep (fun p q ↦ p = q) P.P P.P) :=
      isFunction_of_isFunc ⟨Filling.pairSep_subset, fun p hp ↦
        ⟨p, Filling.pair_mem_pairSep.mpr ⟨hp, hp, rfl⟩,
          fun _ h ↦ (Filling.pair_mem_pairSep.mp h).2.2.symm⟩⟩
    exact apply_eq_of_mem hfun (Filling.pair_mem_pairSep.mpr ⟨P.one_mem_P, P.one_mem_P, rfl⟩)
  mono := fun p hp q hq hle ↦ by
    have hfun : IsFunction (ZFSet.pairSep (fun p q ↦ p = q) P.P P.P) :=
      isFunction_of_isFunc ⟨Filling.pairSep_subset, fun r hr ↦
        ⟨r, Filling.pair_mem_pairSep.mpr ⟨hr, hr, rfl⟩,
          fun _ h ↦ (Filling.pair_mem_pairSep.mp h).2.2.symm⟩⟩
    rw [apply_eq_of_mem hfun (Filling.pair_mem_pairSep.mpr ⟨hp, hp, rfl⟩),
        apply_eq_of_mem hfun (Filling.pair_mem_pairSep.mpr ⟨hq, hq, rfl⟩)]
    exact hle
  incompat := fun p hp q hq hnc hc ↦ by
    have hfun : IsFunction (ZFSet.pairSep (fun p q ↦ p = q) P.P P.P) :=
      isFunction_of_isFunc ⟨Filling.pairSep_subset, fun r hr ↦
        ⟨r, Filling.pair_mem_pairSep.mpr ⟨hr, hr, rfl⟩,
          fun _ h ↦ (Filling.pair_mem_pairSep.mp h).2.2.symm⟩⟩
    rw [apply_eq_of_mem hfun (Filling.pair_mem_pairSep.mpr ⟨hp, hp, rfl⟩),
        apply_eq_of_mem hfun (Filling.pair_mem_pairSep.mpr ⟨hq, hq, rfl⟩)] at hc
    exact hnc hc
  reduction := fun p hp ↦ by
    have hfun : IsFunction (ZFSet.pairSep (fun p q ↦ p = q) P.P P.P) :=
      isFunction_of_isFunc ⟨Filling.pairSep_subset, fun r hr ↦
        ⟨r, Filling.pair_mem_pairSep.mpr ⟨hr, hr, rfl⟩,
          fun _ h ↦ (Filling.pair_mem_pairSep.mp h).2.2.symm⟩⟩
    refine ⟨p, hp, fun q hq hqp ↦ ?_⟩
    rw [apply_eq_of_mem hfun (Filling.pair_mem_pairSep.mpr ⟨hq, hq, rfl⟩)]
    exact ⟨q, hq, P.le_refl q hq, hqp⟩

/-- `idCompleteEmbed P` evaluates as the identity on `P.P`. -/
theorem apply_idCompleteEmbed {M : CTM.{u}} (P : ForcingPoset M.carrier)
    {p : ZFSet.{u}} (hp : p ∈ P.P) :
    apply (idCompleteEmbed P).fn p = p :=
  apply_eq_of_mem (isFunction_of_isFunc (idCompleteEmbed P).isFunc)
    (Filling.pair_mem_pairSep.mpr ⟨hp, hp, rfl⟩)

/-! ### 2. Helpers for `insert (pair δ e) u` and `restrict` -/

/-- Reconstruct a `Valid (insert δ δ)` condition `v` containing `δ` as
`insert (ZFSet.pair δ (apply v δ)) (restrict v δ)`. -/
theorem eq_insert_apply_restrict_rs {M : CTM.{u}} {C : Plan M.carrier true}
    {δ v : ZFSet.{u}} (hv : C.Valid (insert δ δ) v) (hδv : δ ∈ dom v) :
    v = insert (ZFSet.pair δ (apply v δ)) (restrict v δ) := by
  refine ZFSet.ext fun z ↦ ⟨fun hz ↦ ?_, fun hz ↦ ?_⟩
  · obtain ⟨l, y, rfl⟩ := hv.fn.1 z hz
    rcases ZFSet.mem_insert_iff.mp (hv.bound (mem_dom.mpr ⟨y, hz⟩)) with hl | hl
    · rw [hl] at hz ⊢
      rw [hv.fn.2 δ y (apply v δ) hz (pair_apply_mem hv.fn hδv)]
      exact ZFSet.mem_insert _ _
    · exact ZFSet.mem_insert_of_mem _ (pair_mem_restrict.mpr ⟨hz, hl⟩)
  · rcases ZFSet.mem_insert_iff.mp hz with rfl | hz
    · exact pair_apply_mem hv.fn hδv
    · exact (mem_restrict.mp hz).1

/-- `restrict (insert (pair δ e) u) δ = u` for `Valid δ u`. -/
theorem restrict_insert_eq_rs {M : CTM.{u}} {C : Plan M.carrier true}
    {δ u e : ZFSet.{u}} (hu : C.Valid δ u) :
    restrict (insert (ZFSet.pair δ e) u) δ = u := by
  refine ZFSet.ext fun z ↦ ⟨fun hz ↦ ?_, fun hz ↦ ?_⟩
  · obtain ⟨hz1, l, hl, y, heq⟩ := mem_restrict.mp hz
    rcases ZFSet.mem_insert_iff.mp hz1 with h | h
    · exact (ZFSet.mem_irrefl δ (((ZFSet.pair_inj.mp (heq.symm.trans h)).1) ▸ hl)).elim
    · exact h
  · obtain ⟨l, y, rfl⟩ := hu.fn.1 z hz
    exact pair_mem_restrict.mpr ⟨ZFSet.mem_insert_of_mem _ hz, hu.bound (mem_dom.mpr ⟨y, hz⟩)⟩

/-- `restrict (insert (pair δ e) u) l = restrict u l` for `l ∈ δ`. -/
theorem restrict_insert_lt_rs {δ u e l : ZFSet.{u}}
    (hord : ZFSet.IsOrdinal δ) (hl : l ∈ δ) :
    restrict (insert (ZFSet.pair δ e) u) l = restrict u l := by
  refine ZFSet.ext fun z ↦ ?_
  simp only [mem_restrict]
  constructor
  · rintro ⟨hz, m, hm, y, heq⟩
    rcases ZFSet.mem_insert_iff.mp hz with h | h
    · exact (ZFSet.mem_irrefl δ
        (((ZFSet.pair_inj.mp (heq.symm.trans h)).1) ▸ hord.isTransitive l hl hm)).elim
    · exact ⟨h, m, hm, y, heq⟩
  · rintro ⟨hz, m, hm, y, heq⟩
    exact ⟨ZFSet.mem_insert_of_mem _ hz, m, hm, y, heq⟩

/-- `PairExtends` for `insert (pair δ e₁) u₁` over `insert (pair δ e₂) u₂`
from prefix `PairExtends` and `PairTest` at `δ`. -/
theorem pairExtends_insert_rs {M : CTM.{u}} {C : Plan M.carrier true}
    {B : ForcingPoset M.carrier} {f δ a u₁ u₂ e₁ e₂ : ZFSet.{u}}
    (I : PairIter C B f (insert δ δ))
    (hu₁ : C.Valid δ u₁) (hu₂ : C.Valid δ u₂)
    (he₁ : e₁ ∈ entries M.carrier true) (he₂ : e₂ ∈ entries M.carrier true)
    (hpre : PairExtends f a u₁ u₂) (htop : PairTest f δ a u₁ e₁ e₂) :
    PairExtends f a (insert (ZFSet.pair δ e₁) u₁) (insert (ZFSet.pair δ e₂) u₂) := by
  have hδK : δ ∈ C.κ := I.sub (ZFSet.mem_insert δ δ)
  have hv₁ := PairStageData.valid_insert_entry_pub hδK hu₁ he₁
  have hv₂ := PairStageData.valid_insert_entry_pub hδK hu₂ he₂
  have hord_δ : ZFSet.IsOrdinal δ := I.ord.mem (ZFSet.mem_insert δ δ)
  refine ⟨fun l hl ↦ ?_, fun l hl ↦ ?_⟩
  · obtain ⟨y, hy⟩ := mem_dom.mp hl
    rcases ZFSet.mem_insert_iff.mp hy with h | h
    · rw [(ZFSet.pair_inj.mp h).1]; exact mem_dom.mpr ⟨e₁, ZFSet.mem_insert _ _⟩
    · obtain ⟨y', hy'⟩ := mem_dom.mp (hpre.1 (mem_dom.mpr ⟨y, h⟩))
      exact mem_dom.mpr ⟨y', ZFSet.mem_insert_of_mem _ hy'⟩
  · obtain ⟨y, hy⟩ := mem_dom.mp hl
    rcases ZFSet.mem_insert_iff.mp hy with h | h
    · have hlδ : l = δ := (ZFSet.pair_inj.mp h).1
      rw [hlδ, restrict_insert_eq_rs hu₁,
        apply_eq_of_mem hv₁.fn (ZFSet.mem_insert _ _),
        apply_eq_of_mem hv₂.fn (ZFSet.mem_insert _ _)]
      exact htop
    · have hlu : l ∈ dom u₂ := mem_dom.mpr ⟨y, h⟩
      have hlδ : l ∈ δ := hu₂.bound hlu
      rw [restrict_insert_lt_rs hord_δ hlδ,
        apply_eq_of_mem hv₁.fn (ZFSet.mem_insert_of_mem _ (pair_apply_mem hu₁.fn (hpre.1 hlu))),
        apply_eq_of_mem hv₂.fn (ZFSet.mem_insert_of_mem _ (pair_apply_mem hu₂.fn hlu))]
      exact hpre.2 l hlu

/-- Helper: `apply f l = apply g l` for `l ∈ δ` when `restrict f δ = restrict g δ`. -/
private theorem apply_eq_of_restrict_eq {f g δ l : ZFSet.{u}}
    (hf : IsFunction f) (hg : IsFunction g) (hfg : restrict f δ = restrict g δ) (hl : l ∈ δ) :
    apply f l = apply g l := by
  have hl' : l ∈ dom f ↔ l ∈ dom g := by
    constructor <;> intro h
    · obtain ⟨y, hy⟩ := mem_dom.mp h
      exact mem_dom.mpr ⟨y, (mem_restrict.mp (hfg ▸ mem_restrict.mpr ⟨hy, ⟨l, hl, y, rfl⟩⟩)).1⟩
    · obtain ⟨y, hy⟩ := mem_dom.mp h
      exact mem_dom.mpr ⟨y, (mem_restrict.mp (hfg.symm ▸ mem_restrict.mpr ⟨hy, ⟨l, hl, y, rfl⟩⟩)).1⟩
  by_cases hlf : l ∈ dom f
  · exact (apply_eq_of_mem hg (mem_restrict.mp
      (hfg ▸ mem_restrict.mpr ⟨pair_apply_mem hf hlf, ⟨l, hl, apply f l, rfl⟩⟩)).1).symm
  · have hlg : l ∉ dom g := mt hl'.mpr hlf
    exact (ZFSet.ext fun z ↦ ⟨fun hz ↦ by
        obtain ⟨y, hy, _⟩ := ZFSet.mem_sUnion.mp hz
        exact (hlf (mem_dom.mpr ⟨y, (ZFSet.mem_sep.mp hy).2⟩)).elim,
      fun hz ↦ (ZFSet.notMem_empty z hz).elim⟩).trans
      (ZFSet.ext fun z ↦ ⟨fun hz ↦ (ZFSet.notMem_empty z hz).elim, fun hz ↦ by
        obtain ⟨y, hy, _⟩ := ZFSet.mem_sUnion.mp hz
        exact (hlg (mem_dom.mpr ⟨y, (ZFSet.mem_sep.mp hy).2⟩)).elim⟩)

/-! ### 3. Universal `incompat_pres` preservation along `remapGraph` -/

set_option linter.longDeclaration false in
/-- Preservation of incompatibility along `remapGraph P_tag kinds m` across
any successor step `δ → insert δ δ` (`tree`, `fan`, or `borel`). -/
theorem incompat_push_remap {M : CTM.{u}} {C : Plan M.carrier true}
    {B₀ B₁ : ForcingPoset M.carrier} {δ f₀ f₁ f₀' f₁' kinds : ZFSet.{u}}
    (P_tag : TagPartition M) (hkm : kinds ∈ M.carrier) (m : ℕ)
    (emb : CompleteEmbedding B₀ B₁)
    (I₀ : PairIter C B₀ f₀ δ) (I₁ : PairIter C B₁ f₁ δ)
    (I₀' : PairIter C B₀ f₀' (insert δ δ)) (I₁' : PairIter C B₁ f₁' (insert δ δ))
    (hres₀ : restrict f₀' δ = restrict f₀ δ)
    (hres₁ : restrict f₁' δ = restrict f₁ δ)
    (hincompat_pre : ∀ x ∈ I₀.poset.P, ∀ y ∈ I₀.poset.P, ¬ I₀.poset.Compat x y →
      ¬ I₁.poset.Compat (apply (remapGraph P_tag kinds m I₀ I₁ emb.fn) x)
        (apply (remapGraph P_tag kinds m I₀ I₁ emb.fn) y))
    (hcompat_new : ∀ a ∈ B₀.P, ∀ u ∈ C.pool δ, ∀ b ∈ B₀.P, ∀ v ∈ C.pool δ,
      ∀ e₁ ∈ entries M.carrier true, ∀ e₂ ∈ entries M.carrier true,
      ∀ c₁ ∈ B₁.P, ∀ w₁ ∈ C.pool δ, ∀ e_w,
        I₁.poset.Le (ZFSet.pair c₁ w₁) (ZFSet.pair (apply emb.fn a) (remapCondAt P_tag kinds m u)) →
        I₁.poset.Le (ZFSet.pair c₁ w₁) (ZFSet.pair (apply emb.fn b) (remapCondAt P_tag kinds m v)) →
        PairTest f₁' δ c₁ w₁ e_w (remapEntryAt P_tag kinds m δ e₁) →
        PairTest f₁' δ c₁ w₁ e_w (remapEntryAt P_tag kinds m δ e₂) →
        ∃ c₀ ∈ B₀.P, ∃ w₀ ∈ C.pool δ, ∃ e₃ ∈ entries M.carrier true,
          I₀.poset.Le (ZFSet.pair c₀ w₀) (ZFSet.pair a u) ∧
          I₀.poset.Le (ZFSet.pair c₀ w₀) (ZFSet.pair b v) ∧
          PairTest f₀' δ c₀ w₀ e₃ e₁ ∧
          PairTest f₀' δ c₀ w₀ e₃ e₂) :
    ∀ x ∈ I₀'.poset.P, ∀ y ∈ I₀'.poset.P, ¬ I₀'.poset.Compat x y →
      ¬ I₁'.poset.Compat (apply (remapGraph P_tag kinds m I₀' I₁' emb.fn) x)
        (apply (remapGraph P_tag kinds m I₀' I₁' emb.fn) y) := by
  intro x hx y hy hnc hcomp₁
  obtain ⟨a, ha, u, hu, rfl⟩ := ZFSet.mem_prod.mp hx
  obtain ⟨b, hb, v, hv, rfl⟩ := ZFSet.mem_prod.mp hy
  have huv := mem_pool.mp hu
  have hvv := mem_pool.mp hv
  have hδM : δ ∈ M.carrier := TransitiveModel.trans I₀'.mem (ZFSet.mem_insert δ δ)
  have hδK : δ ∈ C.κ := I₀'.sub (ZFSet.mem_insert δ δ)
  have huδ : restrict u δ ∈ C.pool δ := mem_pool.mpr (huv.cut hδM)
  have hvδ : restrict v δ ∈ C.pool δ := mem_pool.mpr (hvv.cut hδM)
  have hrem_u := mem_pool.mpr (valid_remapCondAt P_tag hkm m huv I₀'.mem)
  have hrem_v := mem_pool.mpr (valid_remapCondAt P_tag hkm m hvv I₀'.mem)
  have hres_ru : restrict (remapCondAt P_tag kinds m u) δ =
      remapCondAt P_tag kinds m (restrict u δ) := restrict_remapCondAt P_tag kinds m huv.fn
  have hres_rv : restrict (remapCondAt P_tag kinds m v) δ =
      remapCondAt P_tag kinds m (restrict v δ) := restrict_remapCondAt P_tag kinds m hvv.fn
  rw [apply_remapGraph P_tag hkm m I₀' I₁' emb ha hu,
      apply_remapGraph P_tag hkm m I₀' I₁' emb hb hv] at hcomp₁
  obtain ⟨z₁, hz₁, hz₁x, hz₁y⟩ := hcomp₁
  obtain ⟨c₁, hc₁, w₁, hw₁, rfl⟩ := ZFSet.mem_prod.mp hz₁
  have h1 := I₁'.le_iff.mp hz₁x
  have h2 := I₁'.le_iff.mp hz₁y
  have hw₁δ : restrict w₁ δ ∈ C.pool δ := mem_pool.mpr ((mem_pool.mp hw₁).cut hδM)
  have hlt₀ : ∀ l ∈ δ, apply f₀' l = apply f₀ l :=
    fun l hl ↦ apply_eq_of_restrict_eq I₀'.fn I₀.fn hres₀ hl
  have hlt₁ : ∀ l ∈ δ, apply f₁' l = apply f₁ l :=
    fun l hl ↦ apply_eq_of_restrict_eq I₁'.fn I₁.fn hres₁ hl
  have hle₁ : I₁.poset.Le (ZFSet.pair c₁ (restrict w₁ δ))
      (ZFSet.pair (apply emb.fn a) (remapCondAt P_tag kinds m (restrict u δ))) :=
    I₁.le_iff.mpr ⟨hc₁, hw₁δ, emb.apply_mem_P ha,
      by rw [← hres_ru]; exact mem_pool.mpr ((mem_pool.mp hrem_u).cut hδM), h1.2.2.2.2.1,
      by rw [← hres_ru]
         exact (pairExtends_congr_lt hlt₁
           (mem_pool.mp (mem_pool.mpr ((mem_pool.mp hrem_u).cut hδM)))).mp
           (h1.2.2.2.2.2.cut (mem_pool.mp hw₁).fn (mem_pool.mp hrem_u).fn I₀.ord)⟩
  have hle₂ : I₁.poset.Le (ZFSet.pair c₁ (restrict w₁ δ))
      (ZFSet.pair (apply emb.fn b) (remapCondAt P_tag kinds m (restrict v δ))) :=
    I₁.le_iff.mpr ⟨hc₁, hw₁δ, emb.apply_mem_P hb,
      by rw [← hres_rv]; exact mem_pool.mpr ((mem_pool.mp hrem_v).cut hδM), h2.2.2.2.2.1,
      by rw [← hres_rv]
         exact (pairExtends_congr_lt hlt₁
           (mem_pool.mp (mem_pool.mpr ((mem_pool.mp hrem_v).cut hδM)))).mp
           (h2.2.2.2.2.2.cut (mem_pool.mp hw₁).fn (mem_pool.mp hrem_v).fn I₀.ord)⟩
  have hcomp_δ₀ : I₀.poset.Compat (ZFSet.pair a (restrict u δ)) (ZFSet.pair b (restrict v δ)) := by
    by_contra hnc₀
    refine hincompat_pre _ (ZFSet.pair_mem_prod.mpr ⟨ha, huδ⟩)
      _ (ZFSet.pair_mem_prod.mpr ⟨hb, hvδ⟩) hnc₀ ?_
    rw [apply_remapGraph P_tag hkm m I₀ I₁ emb ha huδ,
        apply_remapGraph P_tag hkm m I₀ I₁ emb hb hvδ]
    exact ⟨ZFSet.pair c₁ (restrict w₁ δ), ZFSet.pair_mem_prod.mpr ⟨hc₁, hw₁δ⟩, hle₁, hle₂⟩
  have hlift_pre : ∀ {c₀ w₀ : ZFSet.{u}},
      I₀.poset.Le (ZFSet.pair c₀ w₀) (ZFSet.pair a (restrict u δ)) →
      I₀.poset.Le (ZFSet.pair c₀ w₀) (ZFSet.pair b (restrict v δ)) →
      c₀ ∈ B₀.P ∧ w₀ ∈ C.pool δ ∧
      PairExtends f₀' c₀ w₀ (restrict u δ) ∧ PairExtends f₀' c₀ w₀ (restrict v δ) ∧
      B₀.Le c₀ a ∧ B₀.Le c₀ b := fun hL1 hL2 ↦ by
    have p1 := I₀.le_iff.mp hL1
    have p2 := I₀.le_iff.mp hL2
    exact ⟨p1.1, p1.2.1,
      (pairExtends_congr_lt hlt₀ (mem_pool.mp huδ)).mpr p1.2.2.2.2.2,
      (pairExtends_congr_lt hlt₀ (mem_pool.mp hvδ)).mpr p2.2.2.2.2.2,
      p1.2.2.2.2.1, p2.2.2.2.2.1⟩
  have hentry_mem : ∀ {w : ZFSet.{u}}, C.Valid (insert δ δ) w → δ ∈ dom w →
      apply w δ ∈ entries M.carrier true := fun hw hd ↦
    (ZFSet.pair_mem_prod.mp (hw.sub (pair_apply_mem hw.fn hd))).2
  by_cases hδu : δ ∈ dom u
  · by_cases hδv : δ ∈ dom v
    · have hδru : δ ∈ dom (remapCondAt P_tag kinds m u) :=
        by rwa [dom_remapCondAt P_tag kinds m huv.fn]
      have hδrv : δ ∈ dom (remapCondAt P_tag kinds m v) :=
        by rwa [dom_remapCondAt P_tag kinds m hvv.fn]
      have hδw : δ ∈ dom w₁ := h1.2.2.2.2.2.1 hδru
      have ht₁ := h1.2.2.2.2.2.2 δ hδru
      have ht₂ := h2.2.2.2.2.2.2 δ hδrv
      rw [apply_remapCondAt P_tag kinds m huv.fn hδu] at ht₁
      rw [apply_remapCondAt P_tag kinds m hvv.fn hδv] at ht₂
      obtain ⟨c₀, hc₀, w₀, hw₀, e₃, he₃, hL1, hL2, hT1, hT2⟩ :=
        hcompat_new a ha (restrict u δ) huδ b hb (restrict v δ) hvδ
          (apply u δ) (hentry_mem huv hδu) (apply v δ) (hentry_mem hvv hδv)
          c₁ hc₁ (restrict w₁ δ) hw₁δ (apply w₁ δ) hle₁ hle₂ ht₁ ht₂
      obtain ⟨_, _, hE1, hE2, hca, hcb⟩ := hlift_pre hL1 hL2
      have hwf := PairStageData.valid_insert_entry_pub hδK (mem_pool.mp hw₀) he₃
      refine hnc ⟨ZFSet.pair c₀ (insert (ZFSet.pair δ e₃) w₀),
        ZFSet.pair_mem_prod.mpr ⟨hc₀, mem_pool.mpr hwf⟩,
        I₀'.le_iff.mpr ⟨hc₀, mem_pool.mpr hwf, ha, hu, hca, by
          conv_rhs => rw [eq_insert_apply_restrict_rs huv hδu]
          exact pairExtends_insert_rs I₀' (mem_pool.mp hw₀) (mem_pool.mp huδ)
            he₃ (hentry_mem huv hδu) hE1 hT1⟩,
        I₀'.le_iff.mpr ⟨hc₀, mem_pool.mpr hwf, hb, hv, hcb, by
          conv_rhs => rw [eq_insert_apply_restrict_rs hvv hδv]
          exact pairExtends_insert_rs I₀' (mem_pool.mp hw₀) (mem_pool.mp hvδ)
            he₃ (hentry_mem hvv hδv) hE2 hT2⟩⟩
    · have hv_eq : v = restrict v δ := by
        refine ZFSet.ext fun z ↦ ⟨fun hz ↦ ?_, fun hz ↦ (mem_restrict.mp hz).1⟩
        obtain ⟨l, η, rfl⟩ := hvv.fn.1 z hz
        rcases ZFSet.mem_insert_iff.mp (hvv.bound (mem_dom.mpr ⟨η, hz⟩)) with hl | hl
        · exact (hδv (hl ▸ mem_dom.mpr ⟨η, hz⟩)).elim
        · exact pair_mem_restrict.mpr ⟨hz, hl⟩
      obtain ⟨z₀, hz₀, hL1, hL2⟩ := hcomp_δ₀
      obtain ⟨c₀, hc₀, w₀, hw₀, rfl⟩ := ZFSet.mem_prod.mp hz₀
      obtain ⟨_, _, hE1, hE2, hca, hcb⟩ := hlift_pre hL1 hL2
      have he₁ := hentry_mem huv hδu
      have hwf := PairStageData.valid_insert_entry_pub hδK (mem_pool.mp hw₀) he₁
      refine hnc ⟨ZFSet.pair c₀ (insert (ZFSet.pair δ (apply u δ)) w₀),
        ZFSet.pair_mem_prod.mpr ⟨hc₀, mem_pool.mpr hwf⟩,
        I₀'.le_iff.mpr ⟨hc₀, mem_pool.mpr hwf, ha, hu, hca, by
          conv_rhs => rw [eq_insert_apply_restrict_rs huv hδu]
          exact pairExtends_insert_rs I₀' (mem_pool.mp hw₀) (mem_pool.mp huδ)
            he₁ he₁ hE1 ((I₀'.laws δ (ZFSet.mem_insert δ δ)).refl hc₀ (mem_pool.mp hw₀) he₁)⟩,
        I₀'.le_iff.mpr ⟨hc₀, mem_pool.mpr hwf, hb, hv, hcb, by
          rw [hv_eq]
          exact ⟨fun l hl ↦ mem_dom.mpr ⟨_, ZFSet.mem_insert_of_mem _
              (pair_apply_mem (mem_pool.mp hw₀).fn (hE2.1 hl))⟩,
            fun l hl ↦ by
              have hlδ : l ∈ δ := (mem_pool.mp hvδ).bound hl
              rw [restrict_insert_lt_rs (I₀'.ord.mem (ZFSet.mem_insert δ δ)) hlδ,
                apply_eq_of_mem hwf.fn (ZFSet.mem_insert_of_mem _
                  (pair_apply_mem (mem_pool.mp hw₀).fn (hE2.1 hl)))]
              exact hE2.2 l hl⟩⟩⟩
  · have hu_eq : u = restrict u δ := by
      refine ZFSet.ext fun z ↦ ⟨fun hz ↦ ?_, fun hz ↦ (mem_restrict.mp hz).1⟩
      obtain ⟨l, η, rfl⟩ := huv.fn.1 z hz
      rcases ZFSet.mem_insert_iff.mp (huv.bound (mem_dom.mpr ⟨η, hz⟩)) with hl | hl
      · exact (hδu (hl ▸ mem_dom.mpr ⟨η, hz⟩)).elim
      · exact pair_mem_restrict.mpr ⟨hz, hl⟩
    by_cases hδv : δ ∈ dom v
    · obtain ⟨z₀, hz₀, hL1, hL2⟩ := hcomp_δ₀
      obtain ⟨c₀, hc₀, w₀, hw₀, rfl⟩ := ZFSet.mem_prod.mp hz₀
      obtain ⟨_, _, hE1, hE2, hca, hcb⟩ := hlift_pre hL1 hL2
      have he₂ := hentry_mem hvv hδv
      have hwf := PairStageData.valid_insert_entry_pub hδK (mem_pool.mp hw₀) he₂
      refine hnc ⟨ZFSet.pair c₀ (insert (ZFSet.pair δ (apply v δ)) w₀),
        ZFSet.pair_mem_prod.mpr ⟨hc₀, mem_pool.mpr hwf⟩,
        I₀'.le_iff.mpr ⟨hc₀, mem_pool.mpr hwf, ha, hu, hca, by
          rw [hu_eq]
          exact ⟨fun l hl ↦ mem_dom.mpr ⟨_, ZFSet.mem_insert_of_mem _
              (pair_apply_mem (mem_pool.mp hw₀).fn (hE1.1 hl))⟩,
            fun l hl ↦ by
              have hlδ : l ∈ δ := (mem_pool.mp huδ).bound hl
              rw [restrict_insert_lt_rs (I₀'.ord.mem (ZFSet.mem_insert δ δ)) hlδ,
                apply_eq_of_mem hwf.fn (ZFSet.mem_insert_of_mem _
                  (pair_apply_mem (mem_pool.mp hw₀).fn (hE1.1 hl)))]
              exact hE1.2 l hl⟩⟩,
        I₀'.le_iff.mpr ⟨hc₀, mem_pool.mpr hwf, hb, hv, hcb, by
          conv_rhs => rw [eq_insert_apply_restrict_rs hvv hδv]
          exact pairExtends_insert_rs I₀' (mem_pool.mp hw₀) (mem_pool.mp hvδ)
            he₂ he₂ hE2 ((I₀'.laws δ (ZFSet.mem_insert δ δ)).refl hc₀ (mem_pool.mp hw₀) he₂)⟩⟩
    · have hv_eq : v = restrict v δ := by
        refine ZFSet.ext fun z ↦ ⟨fun hz ↦ ?_, fun hz ↦ (mem_restrict.mp hz).1⟩
        obtain ⟨l, η, rfl⟩ := hvv.fn.1 z hz
        rcases ZFSet.mem_insert_iff.mp (hvv.bound (mem_dom.mpr ⟨η, hz⟩)) with hl | hl
        · exact (hδv (hl ▸ mem_dom.mpr ⟨η, hz⟩)).elim
        · exact pair_mem_restrict.mpr ⟨hz, hl⟩
      obtain ⟨z₀, hz₀, hL1, hL2⟩ := hcomp_δ₀
      obtain ⟨c₀, hc₀, w₀, hw₀, rfl⟩ := ZFSet.mem_prod.mp hz₀
      obtain ⟨_, _, hE1, hE2, hca, hcb⟩ := hlift_pre hL1 hL2
      have hwf : w₀ ∈ C.pool (insert δ δ) :=
        mem_pool.mpr ((mem_pool.mp hw₀).mono (fun _ h ↦ ZFSet.mem_insert_of_mem _ h))
      exact hnc ⟨ZFSet.pair c₀ w₀, ZFSet.pair_mem_prod.mpr ⟨hc₀, hwf⟩,
        I₀'.le_iff.mpr ⟨hc₀, hwf, ha, hu, hca, hu_eq.symm ▸ hE1⟩,
        I₀'.le_iff.mpr ⟨hc₀, hwf, hb, hv, hcb, hv_eq.symm ▸ hE2⟩⟩

/-! ### 4. Complete embedding at successor step via `remapGraph` -/

/-- Exact commutativity of a family of `CompleteEmbedding (Q n) (Q (n + k))`
with `emb n 0 = idCompleteEmbed (Q n)` and
`emb n (k + 1) = remapGraph P_tag kinds (n + 1)` for all `n, k, r : ℕ`. -/
theorem remap_comm_nat {M : CTM.{u}} {C : Plan M.carrier true}
    {B : ℕ → ForcingPoset M.carrier} {δ : ZFSet.{u}} {f : ℕ → ZFSet.{u}}
    (P_tag : TagPartition M) {kinds : ZFSet.{u}} (hkm : kinds ∈ M.carrier)
    (I : ∀ n, PairIter C (B n) (f n) δ)
    (eb : ∀ n k, CompleteEmbedding (B n) (B (n + k)))
    (heb0 : ∀ n, ∀ a ∈ (B n).P, apply (eb n 0).fn a = a)
    (heb_comm : ∀ n k r, ∀ a ∈ (B n).P,
      apply (eb n (k + r)).fn a = apply (eb (n + k) r).fn (apply (eb n k).fn a))
    (emb : ∀ n k, CompleteEmbedding (I n).poset (I (n + k)).poset)
    (h0 : ∀ n, ∀ p ∈ (I n).poset.P, apply (emb n 0).fn p = p)
    (hsucc : ∀ n k, ∀ p ∈ (I n).poset.P,
      apply (emb n (k + 1)).fn p =
        apply (remapGraph P_tag kinds (n + 1) (I n) (I (n + (k + 1))) (eb n (k + 1)).fn) p)
    (n k r : ℕ) {p : ZFSet.{u}} (hp : p ∈ (I n).poset.P) :
    apply (emb n (k + r)).fn p = apply (emb (n + k) r).fn (apply (emb n k).fn p) := by
  let _ := heb0
  cases k with
  | zero =>
    rw [h0 n p hp]
    rw [show 0 + r = r by omega]
    have hcast : ∀ (a b : ℕ), a = b → apply (emb a r).fn p = apply (emb b r).fn p := by
      intro a b hab; subst hab; rfl
    exact hcast n (n + 0) (Nat.add_zero n).symm
  | succ k =>
    cases r with
    | zero =>
      have hp' := (emb n (k + 1)).apply_mem_P hp
      rw [h0 (n + (k + 1)) _ hp']
    | succ r =>
      have hp1 := (emb n (k + 1)).apply_mem_P hp
      have hRHS := hsucc (n + (k + 1)) r _ hp1
      rw [hsucc n k p hp] at hRHS ⊢
      rw [hRHS]
      have hLHS := hsucc n (k + 1 + r) p hp
      rw [show k + 1 + (r + 1) = (k + 1 + r) + 1 by omega, hLHS]
      -- Normalize `n + (k + 1) + (r + 1)` to `n + ((k + 1) + (r + 1))`.
      obtain ⟨a, ha, u, hu, rfl⟩ := ZFSet.mem_prod.mp hp
      have hrem := mem_pool.mpr (valid_remapCondAt P_tag hkm (n + 1) (mem_pool.mp hu) (I n).mem)
      have hM : apply (remapGraph P_tag kinds (n + 1) (I n) (I (n + (k + 1)))
          (eb n (k + 1)).fn) (ZFSet.pair a u) =
          ZFSet.pair (apply (eb n (k + 1)).fn a)
            (remapCondAt P_tag kinds (n + 1) u) :=
        apply_remapGraph P_tag hkm (n + 1) (I n) (I (n + (k + 1))) (eb n (k + 1)) ha hu
      have hR : apply (remapGraph P_tag kinds (n + (k + 1) + 1) (I (n + (k + 1)))
          (I (n + (k + 1) + (r + 1))) (eb (n + (k + 1)) (r + 1)).fn)
          (ZFSet.pair (apply (eb n (k + 1)).fn a) (remapCondAt P_tag kinds (n + 1) u)) =
          ZFSet.pair (apply (eb (n + (k + 1)) (r + 1)).fn (apply (eb n (k + 1)).fn a))
            (remapCondAt P_tag kinds (n + (k + 1) + 1) (remapCondAt P_tag kinds (n + 1) u)) :=
        apply_remapGraph P_tag hkm (n + (k + 1) + 1) (I (n + (k + 1)))
          (I (n + (k + 1) + (r + 1))) (eb (n + (k + 1)) (r + 1))
          ((eb n (k + 1)).apply_mem_P ha) hrem
      have hL_raw := apply_remapGraph P_tag hkm (n + 1) (I n)
        (I (n + (k + 1 + r + 1))) (eb n (k + 1 + r + 1)) ha hu
      have hL : apply (remapGraph P_tag kinds (n + 1) (I n)
          (I (n + (k + 1 + r + 1))) (eb n (k + 1 + r + 1)).fn) (ZFSet.pair a u) =
          ZFSet.pair (apply (eb n (k + 1 + (r + 1))).fn a)
            (remapCondAt P_tag kinds (n + 1) u) := by
        rw [hL_raw]
        have hcast : ∀ (m₁ m₂ : ℕ), m₁ = m₂ →
            apply (eb n m₁).fn a = apply (eb n m₂).fn a := by
          intro m₁ m₂ hm; subst hm; rfl
        rw [hcast (k + 1 + r + 1) (k + 1 + (r + 1)) (by omega)]
      rw [hM, hR, hL,
          heb_comm n (k + 1) (r + 1) a ha,
          (remapCondAt_absorb_left P_tag kinds (by omega : n + 1 ≤ n + (k + 1) + 1)
            (mem_pool.mp hu).fn).symm,
          remapCondAt_idem P_tag kinds (n + (k + 1) + 1)
            (isFunction_remapCondAt P_tag kinds (n + 1) (mem_pool.mp hu).fn)]

end TopologyByExample.Forcing.CaptureWideModels
