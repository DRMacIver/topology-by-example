/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.RemapSuccSteps

/-!
# Universal maximal-antichain predensity across `remapGraph` successor steps

Proves the unified fiber-to-iteration predensity transfer lemma covering all
three coordinate kinds (`tree`, `fan`, `borel`):

1. `predense_stays_predense_of_max_antichain`: if every maximal antichain of
   `Q₀` in `W₀` stays predense in `Q₁` (in `W₁ ⊇ W₀`), then every predense
   subset `D ∈ W₀` of `Q₀` stays predense in `Q₁`.
2. `predense_push_remap_of_fiber`: lifts fiber-level predensity preservation
   (from `tree_max_antichain_stays_max`, `fan_max_antichain_stays_max`, or
   `borel_max_antichain_stays_max`) to full maximal-antichain predensity for
   `remapGraph P_tag kinds' (n + 1)` across any successor step `δ → insert δ δ`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CaptureVertices CapturePatterns CaptureWide
open CaptureIteration CaptureIteration.Plan CaptureTheta TagPartition

/-! ### 1. Predensity preservation from maximal-antichain preservation -/

/-- If every maximal antichain of `Q₀` in `W₀` stays predense in `Q₁`
(`W₀ ⊆ W₁`, order-preserving on `Q₀.P`), then every predense subset `D ∈ W₀`
of `Q₀` stays predense in `Q₁`. -/
theorem predense_stays_predense_of_max_antichain
    {W₀ W₁ : Set ZFSet.{u}} [TransitiveModel W₀] [TransitiveModel W₁]
    {Q₀ : ForcingPoset W₀} {Q₁ : ForcingPoset W₁}
    (_hsub_Q : Q₀.P ⊆ Q₁.P)
    (hle_up : ∀ q ∈ Q₀.P, ∀ r ∈ Q₀.P, Q₀.Le q r → Q₁.Le q r)
    (hmax : ∀ 𝒜 ∈ W₀, Q₀.IsAntichain 𝒜 →
      (∀ q ∈ Q₀.P, ∃ r ∈ 𝒜, Q₀.Compat q r) →
      ∀ p ∈ Q₁.P, ∃ r ∈ 𝒜, Q₁.Compat r p)
    {D : ZFSet.{u}} (hDm : D ∈ W₀)
    (hD_pred : ∀ q ∈ Q₀.P, ∃ d ∈ D, Q₀.Compat q d) :
    ∀ p ∈ Q₁.P, ∃ d ∈ D, Q₁.Compat d p := by
  let E := ZFSet.sep (fun q ↦ ∃ d ∈ D, Q₀.Le q d) Q₀.P
  have hEm : E ∈ W₀ := by
    have _ := hDm; have _ := Q₀.P_mem; have _ := Q₀.le_mem
    exact sep_mem_of_definable (by zfdef [CapturePatterns.le_def Q₀]) Q₀.P_mem
  obtain ⟨𝒜, h𝒜a, h𝒜E, h𝒜max⟩ := exists_max_antichain_in_subset Q₀ hEm ZFSet.sep_subset
  obtain ⟨h𝒜m, h𝒜ac⟩ := (mem_antichainsIn Q₀).mp h𝒜a
  have h𝒜_all : ∀ q ∈ Q₀.P, ∃ r ∈ 𝒜, Q₀.Compat q r := by
    intro q hq
    obtain ⟨d, hd, w, hw, hwq, hwd⟩ := hD_pred q hq
    have hwE : w ∈ E := ZFSet.mem_sep.mpr ⟨hw, d, hd, hwd⟩
    obtain ⟨r, hr𝒜, z, hz, hzw, hzr⟩ := h𝒜max w hwE
    exact ⟨r, hr𝒜, z, hz, hzw.trans hwq, hzr⟩
  intro p hp
  obtain ⟨r, hr𝒜, w, hw, hwr, hwp⟩ := hmax 𝒜 h𝒜m h𝒜ac h𝒜_all p hp
  obtain ⟨hrQ, d, hd, hrd⟩ := ZFSet.mem_sep.mp (h𝒜E hr𝒜)
  have hdQ : d ∈ Q₀.P := hrd.mem_right
  exact ⟨d, hd, w, hw, hwr.trans (hle_up r hrQ d hdQ hrd), hwp⟩

/-! ### 2. Universal successor-step predensity along `remapGraph` -/

set_option linter.longDeclaration false in
/-- Lift fiber-level predensity preservation to full maximal-antichain
predensity for `remapGraph P_tag kinds' (n + 1)` across any successor step
`δ → insert δ δ` (`tree`, `fan`, or `borel`). -/
theorem predense_push_remap_of_fiber
    {M : CTM.{u}} {C : Plan M.carrier true}
    {B₀ B₁ : ForcingPoset M.carrier} {δ f₀ f₁ f₀' f₁' kinds : ZFSet.{u}}
    (P_tag : TagPartition M) (hkm : kinds ∈ M.carrier) (m : ℕ)
    (emb : CompleteEmbedding B₀ B₁)
    (I₀ : PairIter C B₀ f₀ δ) (I₁ : PairIter C B₁ f₁ δ)
    (I₀' : PairIter C B₀ f₀' (insert δ δ)) (I₁' : PairIter C B₁ f₁' (insert δ δ))
    (hkind_fn : IsFunction kinds) (kd : CoordKind)
    (hres₀ : restrict f₀' δ = restrict f₀ δ)
    (hres₁ : restrict f₁' δ = restrict f₁ δ)
    (hred_pre : ∀ y ∈ I₁.poset.P, ∃ x ∈ I₀.poset.P, ∀ z ∈ I₀.poset.P, I₀.poset.Le z x →
      I₁.poset.Compat (apply (remapGraph P_tag kinds m I₀ I₁ emb.fn) z) y)
    (hemb_pre : CompleteEmbedding I₀.poset I₁.poset)
    (hemb_fn : hemb_pre.fn = remapGraph P_tag kinds m I₀ I₁ emb.fn)
    (hmono_new : ∀ a ∈ B₀.P, ∀ u ∈ C.pool δ,
      ∀ e ∈ entries M.carrier true, ∀ e' ∈ entries M.carrier true,
      PairTest f₀' δ a u e e' →
      PairTest f₁' δ (apply emb.fn a) (remapCondAt P_tag kinds m u)
        (remapEntryAt P_tag (insert (ZFSet.pair δ kd.toZF) (restrict kinds δ)) m δ e)
        (remapEntryAt P_tag (insert (ZFSet.pair δ kd.toZF) (restrict kinds δ)) m δ e'))
    (hpt_dom_new : ∀ a ∈ B₀.P, ∀ u ∈ C.pool δ, ∀ e e',
      PairTest f₀' δ a u e e' →
        e ∈ entries M.carrier true ∧ e' ∈ entries M.carrier true)
    (hfiber_compat : ∀ (𝒜 : ZFSet.{u}), 𝒜 ∈ M.carrier → I₀'.poset.IsAntichain 𝒜 →
      (∀ x ∈ I₀'.poset.P, ∃ d ∈ 𝒜, I₀'.poset.Compat x d) →
      ∀ (G₁ : Set ZFSet.{u}), IsGeneric I₁.poset G₁ →
      let G₀ := hemb_pre.preimage G₁
      (∀ d ∈ 𝒜, ∀ a ∈ B₀.P, ∀ u ∈ C.pool δ, d = ZFSet.pair a u → ZFSet.pair a u ∉ G₀) →
      ∀ e_tgt ∈ entries M.carrier true,
      ∃ a ∈ B₀.P, ∃ u ∈ C.pool (insert δ δ), ZFSet.pair a u ∈ 𝒜 ∧
        δ ∈ dom u ∧ ZFSet.pair a (restrict u δ) ∈ G₀ ∧
        ∃ c₁ ∈ B₁.P, ∃ w₁ ∈ C.pool δ, ZFSet.pair c₁ w₁ ∈ G₁ ∧
          ∃ e₃ ∈ entries M.carrier true,
            PairTest f₁' δ c₁ w₁ e₃
              (remapEntryAt P_tag (insert (ZFSet.pair δ kd.toZF) (restrict kinds δ)) m δ
                (apply u δ)) ∧
            PairTest f₁' δ c₁ w₁ e₃ e_tgt) :
    ∀ 𝒜 ∈ M.carrier, I₀'.poset.IsAntichain 𝒜 →
      (∀ x ∈ I₀'.poset.P, ∃ d ∈ 𝒜, I₀'.poset.Compat x d) →
      ∀ y ∈ I₁'.poset.P, ∃ d ∈ 𝒜,
        I₁'.poset.Compat
          (apply (remapGraph P_tag (insert (ZFSet.pair δ kd.toZF) (restrict kinds δ)) m
            I₀' I₁' emb.fn) d) y := by
  let kinds' := insert (ZFSet.pair δ kd.toZF) (restrict kinds δ)
  have hδM : δ ∈ M.carrier := TransitiveModel.trans I₀'.mem (ZFSet.mem_insert δ δ)
  have hδK : δ ∈ C.κ := I₀'.sub (ZFSet.mem_insert δ δ)
  have hk'm : kinds' ∈ M.carrier := RemapStageData.insert_kind_mem hkm hδM kd
  have hlt_eq₀ : ∀ l ∈ δ, apply f₀' l = apply f₀ l := fun l hl ↦ by
    have hm := pair_apply_mem I₀.fn (I₀.domain hl)
    have h2 : ZFSet.pair l (apply f₀ l) ∈ restrict f₀' δ := by
      rw [hres₀]; exact pair_mem_restrict.mpr ⟨hm, hl⟩
    exact apply_eq_of_mem I₀'.fn (mem_restrict.mp h2).1
  have hlt_eq₁ : ∀ l ∈ δ, apply f₁' l = apply f₁ l := fun l hl ↦ by
    have hm := pair_apply_mem I₁.fn (I₁.domain hl)
    have h2 : ZFSet.pair l (apply f₁ l) ∈ restrict f₁' δ := by
      rw [hres₁]; exact pair_mem_restrict.mpr ⟨hm, hl⟩
    exact apply_eq_of_mem I₁'.fn (mem_restrict.mp h2).1
  have hentry_mem : ∀ {w : ZFSet.{u}}, C.Valid (insert δ δ) w → δ ∈ dom w →
      apply w δ ∈ entries M.carrier true := fun hw hd ↦
    (ZFSet.pair_mem_prod.mp (hw.sub (pair_apply_mem hw.fn hd))).2
  intro 𝒜 h𝒜m h𝒜ac h𝒜max y hy
  obtain ⟨b, hb, v, hv, rfl⟩ := ZFSet.mem_prod.mp hy
  have hvv := mem_pool.mp hv
  have hvδ : restrict v δ ∈ C.pool δ := mem_pool.mpr (hvv.cut hδM)
  by_cases hδv : δ ∈ dom v
  · -- Case 1: `δ ∈ dom v`. Pick a generic `G₁` containing `(b, restrict v δ)`.
    have hp_b : ZFSet.pair b (restrict v δ) ∈ I₁.poset.P := ZFSet.pair_mem_prod.mpr ⟨hb, hvδ⟩
    obtain ⟨G₁, hG₁, hbvG⟩ := exists_generic M I₁.poset hp_b
    let G₀ := hemb_pre.preimage G₁
    have hG₀ : IsGeneric I₀.poset G₀ := hemb_pre.preimage_isGeneric hG₁
    by_cases hnoδ : ∃ d ∈ 𝒜, ∃ a ∈ B₀.P, ∃ u ∈ C.pool δ,
        d = ZFSet.pair a u ∧ ZFSet.pair a u ∈ G₀
    · -- A member `d = (a, u) ∈ 𝒜` has `δ ∉ dom u` and `(a, u) ∈ G₀`: extend trivially at `δ`!
      obtain ⟨d, hd𝒜, a, ha, u, hu, rfl, hauG⟩ := hnoδ
      have hu' : u ∈ C.pool (insert δ δ) :=
        mem_pool.mpr ((mem_pool.mp hu).mono fun _ h ↦ ZFSet.mem_insert_of_mem _ h)
      have hrem_in : ZFSet.pair (apply emb.fn a) (remapCondAt P_tag kinds m u) ∈ G₁ := by
        have h := hauG.2; rw [hemb_fn, apply_remapGraph P_tag hkm m I₀ I₁ emb ha hu] at h
        exact h
      obtain ⟨q, hqG, hq1, hq2⟩ := hG₁.directed hrem_in hbvG
      obtain ⟨c₁, hc₁, w₁, hw₁, rfl⟩ := ZFSet.mem_prod.mp (hG₁.subset hqG)
      have he_v := hentry_mem hvv hδv
      have hwf := PairStageData.valid_insert_entry_pub hδK (mem_pool.mp hw₁) he_v
      have p1 := I₁.le_iff.mp hq1
      have p2 := I₁.le_iff.mp hq2
      refine ⟨ZFSet.pair a u, hd𝒜, ?_⟩
      rw [apply_remapGraph P_tag hk'm m I₀' I₁' emb ha hu',
          RemapStageData.remapCondAt_insert_lt P_tag hkind_fn (mem_pool.mp hu) kd m]
      refine ⟨ZFSet.pair c₁ (insert (ZFSet.pair δ (apply v δ)) w₁),
        ZFSet.pair_mem_prod.mpr ⟨hc₁, mem_pool.mpr hwf⟩,
        I₁'.le_iff.mpr ⟨hc₁, mem_pool.mpr hwf, emb.apply_mem_P ha,
          mem_pool.mpr ((mem_pool.mp (mem_pool.mpr
            (valid_remapCondAt P_tag hkm m (mem_pool.mp hu) I₀.mem))).mono
            fun _ h ↦ ZFSet.mem_insert_of_mem _ h),
          p1.2.2.2.2.1,
          ⟨fun l hl ↦ mem_dom.mpr ⟨_, ZFSet.mem_insert_of_mem _
              (pair_apply_mem (mem_pool.mp hw₁).fn (p1.2.2.2.2.2.1 hl))⟩,
           fun l hl ↦ by
             have hlv := (valid_remapCondAt P_tag hkm m (mem_pool.mp hu) I₀.mem).bound hl
             rw [restrict_insert_lt_rs (I₁'.ord.mem (ZFSet.mem_insert δ δ)) hlv,
                 apply_eq_of_mem hwf.fn (ZFSet.mem_insert_of_mem _
                   (pair_apply_mem (mem_pool.mp hw₁).fn (p1.2.2.2.2.2.1 hl)))]
             exact ((pairExtends_congr_lt hlt_eq₁
               (valid_remapCondAt P_tag hkm m (mem_pool.mp hu) I₀.mem)).mpr
               p1.2.2.2.2.2).2 l hl⟩⟩,
        I₁'.le_iff.mpr ⟨hc₁, mem_pool.mpr hwf, hb, hv, p2.2.2.2.2.1, by
          conv_rhs => rw [eq_insert_apply_restrict_rs hvv hδv]
          exact pairExtends_insert_rs I₁' (mem_pool.mp hw₁) (mem_pool.mp hvδ) he_v he_v
            ((pairExtends_congr_lt hlt_eq₁ (mem_pool.mp hvδ)).mpr p2.2.2.2.2.2)
            ((I₁'.laws δ (ZFSet.mem_insert δ δ)).refl hc₁ (mem_pool.mp hw₁) he_v)⟩⟩
    · -- Every `d ∈ 𝒜` compatible with `G₀` has `δ ∈ dom d.2`: use `hfiber_compat`!
      push Not at hnoδ
      obtain ⟨a, ha, u, hu, hdu𝒜, hδu, hauG, c₁, hc₁, w₁, hw₁, hcwG, e₃, he₃, ht1, ht2⟩ :=
        hfiber_compat 𝒜 h𝒜m h𝒜ac h𝒜max G₁ hG₁ hnoδ (apply v δ) (hentry_mem hvv hδv)
      have huδ : restrict u δ ∈ C.pool δ := mem_pool.mpr ((mem_pool.mp hu).cut hδM)
      have hrem_in : ZFSet.pair (apply emb.fn a)
          (remapCondAt P_tag kinds m (restrict u δ)) ∈ G₁ := by
        have h := hauG.2; rw [hemb_fn, apply_remapGraph P_tag hkm m I₀ I₁ emb ha huδ] at h
        exact h
      obtain ⟨q₁, hq₁G, hq₁a, hq₁b⟩ := hG₁.directed hrem_in hbvG
      obtain ⟨q, hqG, hq1, hq2⟩ := hG₁.directed hq₁G hcwG
      obtain ⟨d₁, hd₁, t₁, ht₁_p, rfl⟩ := ZFSet.mem_prod.mp (hG₁.subset hqG)
      have hdt_c : I₁.poset.Le (ZFSet.pair d₁ t₁) (ZFSet.pair c₁ w₁) := hq2
      have h1 := I₁.le_iff.mp (hq1.trans hq₁a)
      have h2 := I₁.le_iff.mp (hq1.trans hq₁b)
      have htf := PairStageData.valid_insert_entry_pub hδK (mem_pool.mp ht₁_p) he₃
      have hru_eq : remapCondAt P_tag kinds' m u =
          insert (ZFSet.pair δ (remapEntryAt P_tag kinds' m δ (apply u δ)))
            (remapCondAt P_tag kinds m (restrict u δ)) := by
        conv_lhs => rw [eq_insert_apply_restrict_rs (mem_pool.mp hu) hδu]
        exact RemapStageData.remapCondAt_insert_eq P_tag hkind_fn (mem_pool.mp huδ) kd m
      have hlt_c := (I₁.le_iff.mp hdt_c)
      have hT1 := (I₁'.laws δ (ZFSet.mem_insert δ δ)).mono hlt_c.2.2.2.2.1
        (mem_pool.mp ht₁_p) (mem_pool.mp hw₁)
        ((pairExtends_congr_lt hlt_eq₁ (mem_pool.mp hw₁)).mpr hlt_c.2.2.2.2.2)
        he₃ (remapEntryAt_mem P_tag kinds' m δ (hentry_mem (mem_pool.mp hu) hδu)) ht1
      have hT2 := (I₁'.laws δ (ZFSet.mem_insert δ δ)).mono hlt_c.2.2.2.2.1
        (mem_pool.mp ht₁_p) (mem_pool.mp hw₁)
        ((pairExtends_congr_lt hlt_eq₁ (mem_pool.mp hw₁)).mpr hlt_c.2.2.2.2.2)
        he₃ (hentry_mem hvv hδv) ht2
      refine ⟨ZFSet.pair a u, hdu𝒜, ?_⟩
      rw [apply_remapGraph P_tag hk'm m I₀' I₁' emb ha hu, hru_eq]
      exact ⟨ZFSet.pair d₁ (insert (ZFSet.pair δ e₃) t₁),
        ZFSet.pair_mem_prod.mpr ⟨hd₁, mem_pool.mpr htf⟩,
        I₁'.le_iff.mpr ⟨hd₁, mem_pool.mpr htf, emb.apply_mem_P ha,
          mem_pool.mpr (hru_eq ▸ valid_remapCondAt P_tag hk'm m (mem_pool.mp hu) I₀'.mem),
          h1.2.2.2.2.1,
          pairExtends_insert_rs I₁' (mem_pool.mp ht₁_p)
            (valid_remapCondAt P_tag hkm m (mem_pool.mp huδ) I₀.mem)
            he₃ (remapEntryAt_mem P_tag kinds' m δ (hentry_mem (mem_pool.mp hu) hδu))
            ((pairExtends_congr_lt hlt_eq₁
              (valid_remapCondAt P_tag hkm m (mem_pool.mp huδ) I₀.mem)).mpr h1.2.2.2.2.2) hT1⟩,
        I₁'.le_iff.mpr ⟨hd₁, mem_pool.mpr htf, hb, hv, h2.2.2.2.2.1, by
          conv_rhs => rw [eq_insert_apply_restrict_rs hvv hδv]
          exact pairExtends_insert_rs I₁' (mem_pool.mp ht₁_p) (mem_pool.mp hvδ)
            he₃ (hentry_mem hvv hδv)
            ((pairExtends_congr_lt hlt_eq₁ (mem_pool.mp hvδ)).mpr h2.2.2.2.2.2) hT2⟩⟩
  · -- Case 2: `δ ∉ dom v`. Reduce directly via `hred_pre` and extend trivially at `δ`!
    have hv_eq : v = restrict v δ := by
      refine ZFSet.ext fun z ↦ ⟨fun hz ↦ ?_, fun hz ↦ (mem_restrict.mp hz).1⟩
      obtain ⟨l, η, rfl⟩ := hvv.fn.1 z hz
      rcases ZFSet.mem_insert_iff.mp (hvv.bound (mem_dom.mpr ⟨η, hz⟩)) with hl | hl
      · exact (hδv (hl ▸ mem_dom.mpr ⟨η, hz⟩)).elim
      · exact pair_mem_restrict.mpr ⟨hz, hl⟩
    obtain ⟨x, hx, hred⟩ := hred_pre (ZFSet.pair b (restrict v δ))
      (ZFSet.pair_mem_prod.mpr ⟨hb, hvδ⟩)
    obtain ⟨a, ha, u, hu, rfl⟩ := ZFSet.mem_prod.mp hx
    have hu' : u ∈ C.pool (insert δ δ) :=
      mem_pool.mpr ((mem_pool.mp hu).mono fun _ h ↦ ZFSet.mem_insert_of_mem _ h)
    obtain ⟨d, hd𝒜, z₀, hz₀, hz₀x, hz₀d⟩ := h𝒜max (ZFSet.pair a u)
      (ZFSet.pair_mem_prod.mpr ⟨ha, hu'⟩)
    obtain ⟨c₀, hc₀, w₀, hw₀, rfl⟩ := ZFSet.mem_prod.mp hz₀
    obtain ⟨e, he, t, ht, rfl⟩ := ZFSet.mem_prod.mp (h𝒜ac.1 hd𝒜)
    have hw₀δ : restrict w₀ δ ∈ C.pool δ := mem_pool.mpr ((mem_pool.mp hw₀).cut hδM)
    have hzx_pre : I₀.poset.Le (ZFSet.pair c₀ (restrict w₀ δ)) (ZFSet.pair a u) := by
      have p := I₀'.le_iff.mp hz₀x
      refine I₀.le_iff.mpr ⟨hc₀, hw₀δ, ha, hu, p.2.2.2.2.1, ?_⟩
      have hres_u : restrict u δ = u :=
        ZFSet.ext fun z ↦ ⟨fun hz ↦ (mem_restrict.mp hz).1, fun hz ↦ by
          obtain ⟨l, η, rfl⟩ := (mem_pool.mp hu).fn.1 z hz
          exact pair_mem_restrict.mpr ⟨hz, (mem_pool.mp hu).bound (mem_dom.mpr ⟨η, hz⟩)⟩⟩
      exact (pairExtends_congr_lt hlt_eq₀ (mem_pool.mp hu)).mp
        (hres_u ▸ p.2.2.2.2.2.cut (mem_pool.mp hw₀).fn (mem_pool.mp hu).fn I₀.ord)
    obtain ⟨q, hq, hq1, hq2⟩ := hred (ZFSet.pair c₀ (restrict w₀ δ))
      (ZFSet.pair_mem_prod.mpr ⟨hc₀, hw₀δ⟩) hzx_pre
    rw [apply_remapGraph P_tag hkm m I₀ I₁ emb hc₀ hw₀δ] at hq1
    obtain ⟨c₁, hc₁, w₁, hw₁, rfl⟩ := ZFSet.mem_prod.mp hq
    have h1 := I₁.le_iff.mp hq1
    have h2 := I₁.le_iff.mp hq2
    have hzd := I₀'.le_iff.mp hz₀d
    have htδ : restrict t δ ∈ C.pool δ := mem_pool.mpr ((mem_pool.mp ht).cut hδM)
    have hzd_pre : I₀.poset.Le (ZFSet.pair c₀ (restrict w₀ δ)) (ZFSet.pair e (restrict t δ)) :=
      I₀.le_iff.mpr ⟨hc₀, hw₀δ, he, htδ, hzd.2.2.2.2.1,
        (pairExtends_congr_lt hlt_eq₀ (mem_pool.mp htδ)).mp
          (hzd.2.2.2.2.2.cut (mem_pool.mp hw₀).fn (mem_pool.mp ht).fn I₀.ord)⟩
    have hrem_zd := hemb_pre.mono _ (ZFSet.pair_mem_prod.mpr ⟨hc₀, hw₀δ⟩)
      _ (ZFSet.pair_mem_prod.mpr ⟨he, htδ⟩) hzd_pre
    rw [hemb_fn, apply_remapGraph P_tag hkm m I₀ I₁ emb hc₀ hw₀δ,
        apply_remapGraph P_tag hkm m I₀ I₁ emb he htδ] at hrem_zd
    have h1t := I₁.le_iff.mp (hq1.trans hrem_zd)
    refine ⟨ZFSet.pair e t, hd𝒜, ?_⟩
    rw [apply_remapGraph P_tag hk'm m I₀' I₁' emb he ht]
    by_cases hδt : δ ∈ dom t
    · have hδw₀ : δ ∈ dom w₀ := hzd.2.2.2.2.2.1 hδt
      have htest := hzd.2.2.2.2.2.2 δ hδt
      obtain ⟨he_w, he_t⟩ := hpt_dom_new c₀ hc₀ (restrict w₀ δ) hw₀δ _ _ htest
      have htest₁ := hmono_new c₀ hc₀ (restrict w₀ δ) hw₀δ _ he_w _ he_t htest
      have hT₁ := (I₁'.laws δ (ZFSet.mem_insert δ δ)).mono h1.2.2.2.2.1
        (mem_pool.mp hw₁) (valid_remapCondAt P_tag hkm m (mem_pool.mp hw₀δ) I₀.mem)
        ((pairExtends_congr_lt hlt_eq₁
          (valid_remapCondAt P_tag hkm m (mem_pool.mp hw₀δ) I₀.mem)).mpr h1.2.2.2.2.2)
        (remapEntryAt_mem P_tag kinds' m δ he_w) (remapEntryAt_mem P_tag kinds' m δ he_t) htest₁
      have hwf := PairStageData.valid_insert_entry_pub hδK (mem_pool.mp hw₁)
        (remapEntryAt_mem P_tag kinds' m δ he_w)
      have hrt_eq : remapCondAt P_tag kinds' m t =
          insert (ZFSet.pair δ (remapEntryAt P_tag kinds' m δ (apply t δ)))
            (remapCondAt P_tag kinds m (restrict t δ)) := by
        conv_lhs => rw [eq_insert_apply_restrict_rs (mem_pool.mp ht) hδt]
        exact RemapStageData.remapCondAt_insert_eq P_tag hkind_fn (mem_pool.mp htδ) kd m
      exact ⟨ZFSet.pair c₁ (insert (ZFSet.pair δ (remapEntryAt P_tag kinds' m δ (apply w₀ δ))) w₁),
        ZFSet.pair_mem_prod.mpr ⟨hc₁, mem_pool.mpr hwf⟩,
        I₁'.le_iff.mpr ⟨hc₁, mem_pool.mpr hwf, emb.apply_mem_P he,
          mem_pool.mpr (hrt_eq ▸ valid_remapCondAt P_tag hk'm m (mem_pool.mp ht) I₀'.mem),
          h1t.2.2.2.2.1, by
            rw [hrt_eq]
            exact pairExtends_insert_rs I₁' (mem_pool.mp hw₁)
              (valid_remapCondAt P_tag hkm m (mem_pool.mp htδ) I₀.mem)
              (remapEntryAt_mem P_tag kinds' m δ he_w) (remapEntryAt_mem P_tag kinds' m δ he_t)
              ((pairExtends_congr_lt hlt_eq₁
                (valid_remapCondAt P_tag hkm m (mem_pool.mp htδ) I₀.mem)).mpr h1t.2.2.2.2.2) hT₁⟩,
        I₁'.le_iff.mpr ⟨hc₁, mem_pool.mpr hwf, hb, hv, h2.2.2.2.2.1, by
          rw [hv_eq]
          exact ⟨fun l hl ↦ mem_dom.mpr ⟨_, ZFSet.mem_insert_of_mem _
              (pair_apply_mem (mem_pool.mp hw₁).fn (h2.2.2.2.2.2.1 hl))⟩,
            fun l hl ↦ by
              have hlv := (mem_pool.mp hvδ).bound hl
              rw [restrict_insert_lt_rs (I₁'.ord.mem (ZFSet.mem_insert δ δ)) hlv,
                  apply_eq_of_mem hwf.fn (ZFSet.mem_insert_of_mem _
                    (pair_apply_mem (mem_pool.mp hw₁).fn (h2.2.2.2.2.2.1 hl)))]
              exact ((pairExtends_congr_lt hlt_eq₁ (mem_pool.mp hvδ)).mpr h2.2.2.2.2.2).2 l hl⟩⟩⟩
    · have ht_eq : t = restrict t δ := by
        refine ZFSet.ext fun z ↦ ⟨fun hz ↦ ?_, fun hz ↦ (mem_restrict.mp hz).1⟩
        obtain ⟨l, η, rfl⟩ := (mem_pool.mp ht).fn.1 z hz
        rcases ZFSet.mem_insert_iff.mp ((mem_pool.mp ht).bound (mem_dom.mpr ⟨η, hz⟩)) with hl | hl
        · exact (hδt (hl ▸ mem_dom.mpr ⟨η, hz⟩)).elim
        · exact pair_mem_restrict.mpr ⟨hz, hl⟩
      have hwf : w₁ ∈ C.pool (insert δ δ) :=
        mem_pool.mpr ((mem_pool.mp hw₁).mono fun _ h ↦ ZFSet.mem_insert_of_mem _ h)
      have hrt_eq : remapCondAt P_tag kinds' m t = remapCondAt P_tag kinds m (restrict t δ) := by
        conv_lhs => rw [ht_eq]
        exact RemapStageData.remapCondAt_insert_lt P_tag hkind_fn (mem_pool.mp htδ) kd m
      exact ⟨ZFSet.pair c₁ w₁, ZFSet.pair_mem_prod.mpr ⟨hc₁, hwf⟩,
        I₁'.le_iff.mpr ⟨hc₁, hwf, emb.apply_mem_P he,
          mem_pool.mpr (hrt_eq ▸ (mem_pool.mp (mem_pool.mpr
            (valid_remapCondAt P_tag hkm m (mem_pool.mp htδ) I₀.mem))).mono
            fun _ h ↦ ZFSet.mem_insert_of_mem _ h),
          h1t.2.2.2.2.1,
          hrt_eq ▸ (pairExtends_congr_lt hlt_eq₁
            (valid_remapCondAt P_tag hkm m (mem_pool.mp htδ) I₀.mem)).mpr h1t.2.2.2.2.2⟩,
        I₁'.le_iff.mpr ⟨hc₁, hwf, hb, hv, h2.2.2.2.2.1,
          hv_eq ▸ (pairExtends_congr_lt hlt_eq₁ (mem_pool.mp hvδ)).mpr h2.2.2.2.2.2⟩⟩

end TopologyByExample.Forcing.CaptureWideModels
