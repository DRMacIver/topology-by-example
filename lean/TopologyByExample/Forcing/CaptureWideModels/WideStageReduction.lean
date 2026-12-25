/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.WideStageSucc

/-!
# Reduction preservation and full `PairStageData` successor transition

We complete the successor-step transition for `PairStageData s c δ`:

1. `valid_insert_entry_pub`: public helper inserting a single entry `(δ, e)`
   into a `Valid δ` pattern.
2. `reduction_push_of_not_mem`: **unconditional** reduction preservation along
   `padGraph` for every condition `(b, v) ∈ (iters' (n + k)).poset.P` with
   `δ ∉ dom v`, directly from `S.reduction_pres`.
3. `reduction_push`: full reduction preservation at `insert δ δ` combining
   `reduction_push_of_not_mem` (when `δ ∉ dom v`) with the single-coordinate
   reduction condition at `δ` (when `δ ∈ dom v`).
4. `PairStageData.push_row`: assembles the complete
   `PairStageData s c (insert δ δ)` using `incompat_push` and `reduction_push`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CaptureVertices CapturePatterns CaptureWide
open CaptureIteration CaptureIteration.Plan CaptureTheta

variable {s : WideSource.{u}} {c : Construction s.ground.carrier} {δ : ZFSet.{u}}

namespace PairStageData

/-! ### 1. Helper: extending a `Valid δ` pattern by `(δ, e)` -/

/-- Insert a single coordinate `(δ, e)` into a `Valid δ` pattern `w`, obtaining
a `Valid (insert δ δ)` pattern. -/
theorem valid_insert_entry_pub {M : CTM.{u}} {C : Plan M.carrier true}
    {δ w e : ZFSet.{u}} (hδ : δ ∈ C.κ) (hw : C.Valid δ w)
    (he : e ∈ entries M.carrier true) :
    C.Valid (insert δ δ) (insert (ZFSet.pair δ e) w) := by
  have hδM : δ ∈ M.carrier := TransitiveModel.trans C.sys.coords hδ
  have hnot_dom : δ ∉ dom w := fun hd ↦ ZFSet.mem_irrefl δ (hw.bound hd)
  obtain ⟨m, hm, ξ, _, rfl⟩ := ZFSet.mem_prod.mp he
  have hm_idx : m ∈ C.indices := hm
  have hsub : insert (ZFSet.pair δ (ZFSet.pair m ξ)) w ⊆
      ZFSet.prod C.κ (entries M.carrier true) := fun z hz ↦
    (ZFSet.mem_insert_iff.mp hz).elim
      (fun h ↦ h ▸ ZFSet.pair_mem_prod.mpr ⟨hδ, he⟩) (fun h ↦ hw.sub h)
  have hfn : IsFunction (insert (ZFSet.pair δ (ZFSet.pair m ξ)) w) :=
    ⟨fun z hz ↦ (ZFSet.mem_insert_iff.mp hz).elim
        (fun h ↦ ⟨δ, ZFSet.pair m ξ, h⟩) (hw.fn.1 z),
      fun k y₁ y₂ h1 h2 ↦ by
        rcases ZFSet.mem_insert_iff.mp h1 with h1 | h1 <;>
        rcases ZFSet.mem_insert_iff.mp h2 with h2 | h2
        · exact (ZFSet.pair_inj.mp (h1.trans h2.symm)).2
        · exact (hnot_dom (mem_dom.mpr ⟨y₂, (ZFSet.pair_inj.mp h1).1 ▸ h2⟩)).elim
        · exact (hnot_dom (mem_dom.mpr ⟨y₁, (ZFSet.pair_inj.mp h2).1 ▸ h1⟩)).elim
        · exact hw.fn.2 k y₁ y₂ h1 h2⟩
  have hdom : dom (insert (ZFSet.pair δ (ZFSet.pair m ξ)) w) ⊆ insert δ δ := fun k hk ↦ by
    obtain ⟨y, hy⟩ := mem_dom.mp hk
    rcases ZFSet.mem_insert_iff.mp hy with h | h
    · rw [(ZFSet.pair_inj.mp h).1]; exact ZFSet.mem_insert _ _
    · exact ZFSet.mem_insert_of_mem _ (hw.bound (mem_dom.mpr ⟨y, h⟩))
  have hpat_eq : guide (insert (ZFSet.pair δ (ZFSet.pair m ξ)) w) C.indices =
      insert (ZFSet.pair δ m) (guide w C.indices) := by
    ext z; constructor
    · intro hz
      obtain ⟨k, _, n, hn, rfl, η, hkη⟩ := ZFSet.mem_pairSep.mp hz
      rcases ZFSet.mem_insert_iff.mp hkη with h | h
      · obtain ⟨rfl, hp⟩ := ZFSet.pair_inj.mp h
        obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp hp
        exact ZFSet.mem_insert _ _
      · exact ZFSet.mem_insert_of_mem _ (pair_mem_guide.mpr ⟨hn, η, h⟩)
    · intro hz
      rcases ZFSet.mem_insert_iff.mp hz with rfl | hz
      · exact pair_mem_guide.mpr ⟨hm_idx, ξ, ZFSet.mem_insert _ _⟩
      · obtain ⟨k, _, n, hn, rfl, η, hkη⟩ := ZFSet.mem_pairSep.mp hz
        exact pair_mem_guide.mpr ⟨hn, η, ZFSet.mem_insert_of_mem _ hkη⟩
  have hpat_mem : insert (ZFSet.pair δ m) (guide w C.indices) ∈
      patterns M.carrier C.κ C.B true := by
    have hgw := hw.pattern
    obtain ⟨hgm, hgs, hgf, hgc⟩ := (mem_assignments C.sys.coords).mp (ZFSet.mem_sep.mp hgw).1
    have hg_not : δ ∉ dom (guide w C.indices) := fun hd ↦ by
      obtain ⟨n, hn⟩ := mem_dom.mp hd
      obtain ⟨k, hkw, _, _, heq, _⟩ := ZFSet.mem_pairSep.mp hn
      exact hnot_dom ((ZFSet.pair_inj.mp heq).1 ▸ hkw)
    have hdom_ins : dom (insert (ZFSet.pair δ m) (guide w C.indices)) =
        insert δ (dom (guide w C.indices)) := by
      ext k; simp only [mem_dom, ZFSet.mem_insert_iff]
      exact ⟨fun ⟨y, hy⟩ ↦ hy.elim (fun h ↦ .inl (ZFSet.pair_inj.mp h).1)
          (fun h ↦ .inr ⟨y, h⟩),
        fun h ↦ h.elim (fun hk ↦ ⟨m, .inl (by rw [hk])⟩)
          (fun ⟨y, hy⟩ ↦ ⟨y, .inr hy⟩)⟩
    have hass : insert (ZFSet.pair δ m) (guide w C.indices) ∈
        assignments M.carrier C.κ true :=
      (mem_assignments C.sys.coords).mpr
        ⟨insert_mem (pair_mem hδM (TransitiveModel.trans C.indices_mem hm_idx)) hgm,
         fun z hz ↦ (ZFSet.mem_insert_iff.mp hz).elim
           (fun h ↦ h ▸ ZFSet.pair_mem_prod.mpr ⟨hδ, hm_idx⟩) (fun h ↦ hgs h),
         ⟨fun z hz ↦ (ZFSet.mem_insert_iff.mp hz).elim
             (fun h ↦ ⟨δ, m, h⟩) (hgf.1 z),
           fun k y₁ y₂ h1 h2 ↦ by
             rcases ZFSet.mem_insert_iff.mp h1 with h1 | h1 <;>
             rcases ZFSet.mem_insert_iff.mp h2 with h2 | h2
             · exact (ZFSet.pair_inj.mp (h1.trans h2.symm)).2
             · exact (hg_not (mem_dom.mpr ⟨y₂, (ZFSet.pair_inj.mp h1).1 ▸ h2⟩)).elim
             · exact (hg_not (mem_dom.mpr ⟨y₁, (ZFSet.pair_inj.mp h2).1 ▸ h1⟩)).elim
             · exact hgf.2 k y₁ y₂ h1 h2⟩,
         by
           rw [hdom_ins]
           have heq_u : insert δ (dom (guide w C.indices)) = {δ} ∪ dom (guide w C.indices) :=
             ZFSet.ext fun x ↦ by simp [ZFSet.mem_insert_iff, ZFSet.mem_union, ZFSet.mem_singleton]
           rw [heq_u]
           exact isCountableIn_union (singleton_mem hδM) (dom_mem hgm)
             (isCountableIn_of_hasInjectionIn (singleton_mem hδM) omega_mem
               ⟨ZFSet.pairSep (fun _ y ↦ y = zfNat 0) {δ} ZFSet.omega.{u},
                 pairSep_mem (by
                   have _ : zfNat.{u} 0 ∈ M.carrier :=
                     TransitiveModel.trans omega_mem (zfNat_mem_omega 0)
                   zfdef) (singleton_mem hδM) omega_mem,
                 ⟨Filling.pairSep_subset, fun x hx ↦ ⟨zfNat 0,
                   Filling.pair_mem_pairSep.mpr ⟨hx, zfNat_mem_omega 0, rfl⟩,
                   fun _ hy ↦ (Filling.pair_mem_pairSep.mp hy).2.2⟩⟩,
                 fun x₁ hx₁ x₂ hx₂ _ _ _ _ ↦
                   (ZFSet.mem_singleton.mp hx₁).trans (ZFSet.mem_singleton.mp hx₂).symm⟩
               isCountableIn_omega)
             hgc⟩
    refine ZFSet.mem_sep.mpr ⟨hass, fun r hr ↦ ?_⟩
    obtain ⟨E, hE, hcond⟩ := (ZFSet.mem_sep.mp hgw).2 r hr
    have hE' := (mem_finSubsetsIn_iff C.sys.coords).mp hE
    refine ⟨insert δ E, (mem_finSubsetsIn_iff C.sys.coords).mpr
      ⟨fun x hx ↦ (ZFSet.mem_insert_iff.mp hx).elim (fun h ↦ h ▸ hδ) (fun h ↦ hE'.1 h),
        (hE'.2.insert δ).subset fun x hx ↦ ZFSet.mem_insert_iff.mp hx⟩,
      fun i hi hni j hj k hk hiu hir ↦ ?_⟩
    rcases ZFSet.mem_insert_iff.mp hiu with h | h
    · exact (hni ((ZFSet.pair_inj.mp h).1 ▸ ZFSet.mem_insert δ E)).elim
    · exact hcond i hi (fun hE_mem ↦ hni (ZFSet.mem_insert_of_mem _ hE_mem)) j hj k hk h hir
  exact ⟨insert_mem (pair_mem hδM (TransitiveModel.trans (entries_mem true) he)) hw.mem,
    hsub, hfn, hdom, hpat_eq ▸ hpat_mem⟩

/-! ### 2. Unconditional `reduction_push` when `δ ∉ dom v` -/

/-- Helper: agreement of `apply` on `δ` when `restrict f δ = restrict g δ`. -/
private theorem apply_eq_of_restrict_eq {f g l : ZFSet.{u}}
    (hf : IsFunction f) (hg : IsFunction g) (hfg : restrict f δ = restrict g δ) (hl : l ∈ δ) :
    apply f l = apply g l := by
  by_cases h1l : l ∈ dom f
  · have hm : ZFSet.pair l (apply f l) ∈ restrict g δ :=
      hfg ▸ mem_restrict.mpr ⟨pair_apply_mem hf h1l, ⟨l, hl, _, rfl⟩⟩
    exact (apply_eq_of_mem hg (mem_restrict.mp hm).1).symm
  · have h2l : l ∉ dom g := fun hd ↦ by
      obtain ⟨y, hy⟩ := mem_dom.mp hd
      have hm : ZFSet.pair l y ∈ restrict f δ :=
        hfg.symm ▸ mem_restrict.mpr ⟨hy, ⟨l, hl, _, rfl⟩⟩
      exact h1l (mem_dom.mpr ⟨y, (mem_restrict.mp hm).1⟩)
    have ha₁ : apply f l = ∅ := ZFSet.ext fun z ↦
      ⟨fun hz ↦ by
          obtain ⟨y, hy, _⟩ := ZFSet.mem_sUnion.mp hz
          exact (h1l (mem_dom.mpr ⟨y, (ZFSet.mem_sep.mp hy).2⟩)).elim,
       fun hz ↦ (ZFSet.notMem_empty z hz).elim⟩
    have ha₂ : apply g l = ∅ := ZFSet.ext fun z ↦
      ⟨fun hz ↦ by
          obtain ⟨y, hy, _⟩ := ZFSet.mem_sUnion.mp hz
          exact (h2l (mem_dom.mpr ⟨y, (ZFSet.mem_sep.mp hy).2⟩)).elim,
       fun hz ↦ (ZFSet.notMem_empty z hz).elim⟩
    exact ha₁.trans ha₂.symm

/-- Unconditional reduction preservation at `insert δ δ` for any target
condition `(b, v)` with `δ ∉ dom v`, directly from `S.reduction_pres`. -/
theorem reduction_push_of_not_mem (S : PairStageData s c δ)
    (hδ : δ ∈ s.base.κ)
    (books' : ℕ → ZFSet.{u})
    (iters' : ∀ n, PairIter s.base (extraZeroLift s c n) (books' n) (insert δ δ))
    (hres : ∀ n, restrict (books' n) δ = restrict (S.books n) δ)
    (n k : ℕ) {b v : ZFSet.{u}}
    (hb : b ∈ (extraZeroLift s c (n + k)).P)
    (hv : v ∈ s.base.pool (insert δ δ)) (hnd : δ ∉ dom v) :
    ∃ x ∈ (iters' n).poset.P,
      ∀ z ∈ (iters' n).poset.P, (iters' n).poset.Le z x →
        (iters' (n + k)).poset.Compat
          (apply (PairIter.padGraph (iters' n) (iters' (n + k))
            (padRightEmbedLift s c n k).fn) z)
          (ZFSet.pair b v) := by
  have hδM : δ ∈ s.middle.carrier := TransitiveModel.trans s.base.sys.coords hδ
  have hvv := mem_pool.mp hv
  have hv_δ : v ∈ s.base.pool δ :=
    mem_pool.mpr ⟨hvv.mem, hvv.sub, hvv.fn, fun l hl ↦
      (ZFSet.mem_insert_iff.mp (hvv.bound hl)).resolve_left fun h ↦ hnd (h ▸ hl), hvv.pattern⟩
  obtain ⟨x, hx, hred⟩ :=
    S.reduction_pres n k (ZFSet.pair b v) (ZFSet.pair_mem_prod.mpr ⟨hb, hv_δ⟩)
  obtain ⟨a, ha, u, hu, rfl⟩ := ZFSet.mem_prod.mp hx
  have hu' : u ∈ s.base.pool (insert δ δ) :=
    mem_pool.mpr ((mem_pool.mp hu).mono fun l hl ↦ ZFSet.mem_insert_of_mem _ hl)
  have hlt_n : ∀ l ∈ δ, apply (books' n) l = apply (S.books n) l :=
    fun l hl ↦ apply_eq_of_restrict_eq (iters' n).fn (S.iters n).fn (hres n) hl
  have hlt_nk : ∀ l ∈ δ, apply (S.books (n + k)) l = apply (books' (n + k)) l :=
    fun l hl ↦ (apply_eq_of_restrict_eq (iters' (n + k)).fn (S.iters (n + k)).fn
      (hres (n + k)) hl).symm
  refine ⟨ZFSet.pair a u, ZFSet.pair_mem_prod.mpr ⟨ha, hu'⟩, fun z hz hzx ↦ ?_⟩
  obtain ⟨d, hd, w, hw, rfl⟩ := ZFSet.mem_prod.mp hz
  have hle_z := (iters' n).le_iff.mp hzx
  have hwδ : restrict w δ ∈ s.base.pool δ := mem_pool.mpr ((mem_pool.mp hw).cut hδM)
  have hle_δ : (S.iters n).poset.Le (ZFSet.pair d (restrict w δ)) (ZFSet.pair a u) := by
    have hcu : restrict u δ = u := (mem_pool.mp hu).cut_eq fun _ h ↦ h
    refine (S.iters n).le_iff.mpr ⟨hd, hwδ, ha, hu, hle_z.2.2.2.2.1, ?_⟩
    exact (pairExtends_congr_lt hlt_n (mem_pool.mp hu)).mp
      (hcu ▸ hle_z.2.2.2.2.2.cut (mem_pool.mp hw).fn (mem_pool.mp hu).fn (S.iters n).ord)
  obtain ⟨z₁, hz₁, hz₁w, hz₁v⟩ :=
    hred (ZFSet.pair d (restrict w δ)) (ZFSet.pair_mem_prod.mpr ⟨hd, hwδ⟩) hle_δ
  rw [PairIter.apply_padGraph (S.iters n) (S.iters (n + k)) (padRightEmbedLift s c n k) hd hwδ]
    at hz₁w
  obtain ⟨e, he, q, hq, rfl⟩ := ZFSet.mem_prod.mp hz₁
  have hw₁ := (S.iters (n + k)).le_iff.mp hz₁w
  have hv₁ := (S.iters (n + k)).le_iff.mp hz₁v
  rw [PairIter.apply_padGraph (iters' n) (iters' (n + k)) (padRightEmbedLift s c n k) hd hw]
  have hmk_le : ∀ {p₁ p₂ a₂ : ZFSet.{u}},
      s.base.Valid (insert δ δ) p₁ →
      (∀ z ∈ q, z ∈ p₁) →
      (∀ l ∈ δ, restrict p₁ l = restrict q l) →
      PairExtends (S.books (n + k)) e q (restrict p₂ δ) →
      (extraZeroLift s c (n + k)).Le e a₂ → a₂ ∈ (extraZeroLift s c (n + k)).P →
      s.base.Valid (insert δ δ) p₂ →
      (δ ∈ dom p₂ → ∃ e', ZFSet.pair δ e' ∈ p₁ ∧
        PairTest (books' (n + k)) δ e (restrict p₁ δ) e' (apply p₂ δ)) →
      (iters' (n + k)).poset.Le (ZFSet.pair e p₁) (ZFSet.pair a₂ p₂) := by
    intro p₁ p₂ a₂ hp₁ hsub hreq hext hele ha₂ hp₂ htop
    refine (iters' (n + k)).le_iff.mpr ⟨he, mem_pool.mpr hp₁, ha₂, mem_pool.mpr hp₂, hele, ?_, ?_⟩
    · intro l hl
      rcases ZFSet.mem_insert_iff.mp (hp₂.bound hl) with rfl | hlδ
      · obtain ⟨e', he', _⟩ := htop hl; exact mem_dom.mpr ⟨e', he'⟩
      · have hld := hext.1 (mem_dom.mpr ⟨apply p₂ l,
          pair_mem_restrict.mpr ⟨pair_apply_mem hp₂.fn hl, hlδ⟩⟩)
        exact mem_dom.mpr ⟨apply q l, hsub _ (pair_apply_mem (mem_pool.mp hq).fn hld)⟩
    · intro l hl
      rcases ZFSet.mem_insert_iff.mp (hp₂.bound hl) with rfl | hlδ
      · obtain ⟨e', he', hpt⟩ := htop hl
        rwa [apply_eq_of_mem hp₁.fn he']
      · have hld := hext.1 (mem_dom.mpr ⟨apply p₂ l,
          pair_mem_restrict.mpr ⟨pair_apply_mem hp₂.fn hl, hlδ⟩⟩)
        have hpt := hext.2 l (mem_dom.mpr ⟨apply p₂ l,
          pair_mem_restrict.mpr ⟨pair_apply_mem hp₂.fn hl, hlδ⟩⟩)
        rw [PairTest, hlt_nk l hlδ] at hpt
        rw [PairTest, hreq l hlδ,
          apply_eq_of_mem hp₁.fn (hsub _ (pair_apply_mem (mem_pool.mp hq).fn hld))]
        rwa [apply_eq_of_mem (isFunction_restrict hp₂.fn)
          (pair_mem_restrict.mpr ⟨pair_apply_mem hp₂.fn hl, hlδ⟩)] at hpt
  have hcv : restrict v δ = v := (mem_pool.mp hv_δ).cut_eq fun _ h ↦ h
  by_cases hdw : δ ∈ dom w
  · let q' := insert (ZFSet.pair δ (apply w δ)) q
    have hq'v := valid_insert_entry_pub hδ (mem_pool.mp hq) ((mem_pool.mp hw).entry hdw)
    have hres_q' : restrict q' δ = q := by
      ext z; simp only [mem_restrict, q', ZFSet.mem_insert_iff]
      constructor
      · rintro ⟨hz | hz, k', hk', y', rfl⟩
        · exact (ZFSet.mem_irrefl δ ((ZFSet.pair_inj.mp hz).1 ▸ hk')).elim
        · exact hz
      · intro hz
        obtain ⟨k', y', rfl⟩ := (mem_pool.mp hq).fn.1 z hz
        exact ⟨.inr hz, k', (mem_pool.mp hq).bound (mem_dom.mpr ⟨y', hz⟩), y', rfl⟩
    have hres_q'_lt : ∀ l ∈ δ, restrict q' l = restrict q l := by
      intro l hl; ext z; simp only [mem_restrict, q', ZFSet.mem_insert_iff]
      constructor
      · rintro ⟨hz | hz, k', hk', y', rfl⟩
        · exact (ZFSet.mem_irrefl δ ((ZFSet.pair_inj.mp hz).1 ▸
            (S.iters (n + k)).ord.isTransitive l hl hk')).elim
        · exact ⟨hz, k', hk', y', rfl⟩
      · rintro ⟨hz, hrest⟩; exact ⟨.inr hz, hrest⟩
    refine ⟨ZFSet.pair e q', ZFSet.pair_mem_prod.mpr ⟨he, mem_pool.mpr hq'v⟩,
      hmk_le hq'v (fun _ h ↦ ZFSet.mem_insert_of_mem _ h) hres_q'_lt hw₁.2.2.2.2.2
        hw₁.2.2.2.2.1 (apply_mem_codomain (padRightEmbedLift s c n k).isFunc hd) (mem_pool.mp hw)
        (fun _ ↦ ⟨apply w δ, ZFSet.mem_insert _ _, by
          rw [hres_q']
          exact ((iters' (n + k)).laws δ (ZFSet.mem_insert _ _)).refl he (mem_pool.mp hq)
            ((mem_pool.mp hw).entry hdw)⟩),
      hmk_le hq'v (fun _ h ↦ ZFSet.mem_insert_of_mem _ h) hres_q'_lt
        (hcv.symm ▸ hv₁.2.2.2.2.2) hv₁.2.2.2.2.1 hb hvv (fun h ↦ (hnd h).elim)⟩
  · have hq'v := (mem_pool.mp hq).mono fun l hl ↦ ZFSet.mem_insert_of_mem δ hl
    refine ⟨ZFSet.pair e q, ZFSet.pair_mem_prod.mpr ⟨he, mem_pool.mpr hq'v⟩,
      hmk_le hq'v (fun _ h ↦ h) (fun _ _ ↦ rfl) hw₁.2.2.2.2.2
        hw₁.2.2.2.2.1 (apply_mem_codomain (padRightEmbedLift s c n k).isFunc hd) (mem_pool.mp hw)
        (fun h ↦ (hdw h).elim),
      hmk_le hq'v (fun _ h ↦ h) (fun _ _ ↦ rfl)
        (hcv.symm ▸ hv₁.2.2.2.2.2) hv₁.2.2.2.2.1 hb hvv (fun h ↦ (hnd h).elim)⟩

/-! ### 3. Full successor transition `PairStageData.push_row` -/

set_option linter.longDeclaration false in
/-- Assemble `PairStageData s c (insert δ δ)` from a coherent extension
`books'` of `S.books` by a single coordinate `δ`. -/
@[nolint defsWithUnderscore]
def push_row (S : PairStageData s c δ)
    (hδ : δ ∈ s.base.κ)
    (books' : ℕ → ZFSet.{u})
    (iters' : ∀ n, PairIter s.base (extraZeroLift s c n) (books' n) (insert δ δ))
    (hres : ∀ n, restrict (books' n) δ = restrict (S.books n) δ)
    (hbooks_earlier' : ∀ n, ∀ j, ∀ _hj : j ∈ insert δ δ, ∀ hj₀ : j ∈ s.ground.carrier,
      restrict (books' n) j ∈
        (Division.cut (hD := aleph2In_mem) hj₀
          (fun _ h ↦ (iters' n).sub ((iters' n).ord.isTransitive j ‹j ∈ insert δ δ› h))
          |>.earlier s.generic).carrier)
    (hcccs' : ∀ n, HasCCC s.middle.carrier (iters' n).poset)
    (hmix_new : ∀ n, PairMixes ((iters' n).stage δ (ZFSet.mem_insert _ _)))
    (hcompat_new : ∀ n k, ∀ a ∈ (extraZeroLift s c n).P, ∀ u ∈ s.base.pool δ,
      ∀ b ∈ (extraZeroLift s c n).P, ∀ v ∈ s.base.pool δ,
      ∀ e₁ ∈ entries s.middle.carrier true, ∀ e₂ ∈ entries s.middle.carrier true,
      ∀ c₁ ∈ (extraZeroLift s c (n + k)).P, ∀ w₁ ∈ s.base.pool δ, ∀ e_w,
        (S.iters (n + k)).poset.Le (ZFSet.pair c₁ w₁)
          (ZFSet.pair (apply (padRightEmbedLift s c n k).fn a) u) →
        (S.iters (n + k)).poset.Le (ZFSet.pair c₁ w₁)
          (ZFSet.pair (apply (padRightEmbedLift s c n k).fn b) v) →
        PairTest (books' (n + k)) δ c₁ w₁ e_w e₁ →
        PairTest (books' (n + k)) δ c₁ w₁ e_w e₂ →
        ∃ c₀ ∈ (extraZeroLift s c n).P, ∃ w₀ ∈ s.base.pool δ,
          ∃ e₃ ∈ entries s.middle.carrier true,
          (S.iters n).poset.Le (ZFSet.pair c₀ w₀) (ZFSet.pair a u) ∧
          (S.iters n).poset.Le (ZFSet.pair c₀ w₀) (ZFSet.pair b v) ∧
          PairTest (books' n) δ c₀ w₀ e₃ e₁ ∧
          PairTest (books' n) δ c₀ w₀ e₃ e₂)
    (hmono_new : ∀ n k, ∀ a ∈ (extraZeroLift s c n).P, ∀ u e e',
      PairTest (books' n) δ a u e e' →
      PairTest (books' (n + k)) δ (apply (padRightEmbedLift s c n k).fn a) u e e')
    (hred_top : ∀ n k, ∀ b ∈ (extraZeroLift s c (n + k)).P,
      ∀ v ∈ s.base.pool (insert δ δ), δ ∈ dom v →
      ∃ x ∈ (iters' n).poset.P,
        ∀ z ∈ (iters' n).poset.P, (iters' n).poset.Le z x →
          (iters' (n + k)).poset.Compat
            (apply (PairIter.padGraph (iters' n) (iters' (n + k))
              (padRightEmbedLift s c n k).fn) z)
            (ZFSet.pair b v))
    (hanswers_new : ∀ n, ∀ m, ∀ J : PairIter s.base (extraZeroLift s c n) (books' n) m,
      m ⊆ δ → PairIter.Answers J ((iters' n).stage δ (ZFSet.mem_insert _ _))) :
    PairStageData s c (insert δ δ) where
  books := books'
  iters := iters'
  books_earlier := hbooks_earlier'
  cccs := hcccs'
  mix := fun n j hj ↦ by
    rcases ZFSet.mem_insert_iff.mp hj with rfl | hjδ
    · exact hmix_new n
    · have hlt_eq : ∀ l ∈ j, apply (books' n) l = apply (S.books n) l :=
        fun l hl ↦ apply_eq_of_restrict_eq (iters' n).fn (S.iters n).fn (hres n)
          ((S.iters n).ord.isTransitive j hjδ hl)
      have hself : apply (books' n) j = apply (S.books n) j :=
        apply_eq_of_restrict_eq (iters' n).fn (S.iters n).fn (hres n) hjδ
      intro idx hidx A hA hnum huniq
      obtain ⟨ξ, hξ, h⟩ := S.mix n j hjδ idx hidx A hA hnum
        (fun a ha u hu b hb v hv hcomp e he e' he' h1 h2 ↦
          huniq a ha u hu b hb v hv (by
            obtain ⟨z, hz, hza, hzb⟩ := hcomp
            obtain ⟨d, hd, w, hw, rfl⟩ := ZFSet.mem_prod.mp hz
            have hza' := ((S.iters n).stage j hjδ).le_iff.mp hza
            have hzb' := ((S.iters n).stage j hjδ).le_iff.mp hzb
            exact ⟨ZFSet.pair d w, ZFSet.pair_mem_prod.mpr ⟨hd, hw⟩,
              ((iters' n).stage j hj).le_iff.mpr ⟨hd, hw, ha, hu, hza'.2.2.2.2.1,
                (pairExtends_congr_lt hlt_eq (mem_pool.mp hu)).mpr hza'.2.2.2.2.2⟩,
              ((iters' n).stage j hj).le_iff.mpr ⟨hd, hw, hb, hv, hzb'.2.2.2.2.1,
                (pairExtends_congr_lt hlt_eq (mem_pool.mp hv)).mpr hzb'.2.2.2.2.2⟩⟩)
            e he e' he' h1 h2)
      refine ⟨ξ, hξ, fun a ha u hu e he hAU ↦ ?_⟩
      obtain ⟨h1, h2⟩ := h a ha u hu e he hAU
      exact ⟨by unfold PairTest at h1 ⊢; rwa [hself],
        by unfold PairTest at h2 ⊢; rwa [hself]⟩
  test_mono := fun n k j hj a ha u e e' hpt ↦ by
    rcases ZFSet.mem_insert_iff.mp hj with rfl | hjδ
    · exact hmono_new n k a ha u e e' hpt
    · have h1 := apply_eq_of_restrict_eq (iters' n).fn (S.iters n).fn (hres n) hjδ
      have h2 := apply_eq_of_restrict_eq (iters' (n + k)).fn (S.iters (n + k)).fn
        (hres (n + k)) hjδ
      unfold PairTest at hpt ⊢
      rw [h2]; exact S.test_mono n k j hjδ a ha u e e' (by unfold PairTest; rwa [← h1])
  incompat_pres := incompat_push S hδ books' iters' hres hcompat_new
  reduction_pres := fun n k y hy ↦ by
    obtain ⟨b, hb, v, hv, rfl⟩ := ZFSet.mem_prod.mp hy
    by_cases hdv : δ ∈ dom v
    · exact hred_top n k b hb v hv hdv
    · exact reduction_push_of_not_mem S hδ books' iters' hres n k hb hv hdv
  answers := fun n j hj m J hmj ↦ by
    rcases ZFSet.mem_insert_iff.mp hj with rfl | hjδ
    · exact hanswers_new n m J hmj
    · have hlt_eq : ∀ l ∈ j, apply (books' n) l = apply (S.books n) l :=
        fun l hl ↦ apply_eq_of_restrict_eq (iters' n).fn (S.iters n).fn (hres n)
          ((S.iters n).ord.isTransitive j hjδ hl)
      have hm_lt : m ⊆ δ := hmj.trans fun _ h ↦ (S.iters n).ord.isTransitive j hjδ h
      let J₀ : PairIter s.base (extraZeroLift s c n) (S.books n) m :=
        ⟨J.mem, J.ord, J.sub, (S.iters n).book, (S.iters n).fn,
          fun l hl ↦ (S.iters n).domain (hm_lt hl),
          fun l hl ↦ (S.iters n).laws l (hm_lt hl)⟩
      have hpos_eq : ((iters' n).stage j hj).poset = ((S.iters n).stage j hjδ).poset := by
        have hle_eq : ((iters' n).stage j hj).poset.le =
            ((S.iters n).stage j hjδ).poset.le := by
          refine ZFSet.ext fun z ↦ ?_
          change z ∈ ((iters' n).stage j hj).rel ↔ z ∈ ((S.iters n).stage j hjδ).rel
          unfold PairIter.rel
          simp only [ZFSet.mem_pairSep]
          refine exists_congr fun _ ↦ and_congr_right fun _ ↦
            exists_congr fun _ ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦
            exists_congr fun _ ↦ and_congr_right fun _ ↦
            exists_congr fun _ ↦ and_congr_right fun _ ↦
            exists_congr fun _ ↦ and_congr_right fun _ ↦
            exists_congr fun _ ↦ and_congr_right fun hv ↦ and_congr_right fun _ ↦
            and_congr_right fun _ ↦ and_congr_right fun _ ↦
              pairExtends_congr_lt hlt_eq (mem_pool.mp hv)
        have hP_eq : ((iters' n).stage j hj).poset.P = ((S.iters n).stage j hjδ).poset.P := rfl
        have hone_eq : ((iters' n).stage j hj).poset.one = ((S.iters n).stage j hjδ).poset.one :=
          rfl
        cases h1 : ((iters' n).stage j hj).poset
        cases h2 : ((S.iters n).stage j hjδ).poset
        rw [h1, h2] at hP_eq hle_eq hone_eq
        cases hP_eq; cases hle_eq; cases hone_eq; rfl
      have hJ_eq : J.poset = J₀.poset := by
        have hres_m : ∀ l ∈ m, apply (books' n) l = apply (S.books n) l :=
          fun l hl ↦ hlt_eq l (hmj hl)
        have hle_eq : J.poset.le = J₀.poset.le := by
          refine ZFSet.ext fun z ↦ ?_
          change z ∈ J.rel ↔ z ∈ J₀.rel
          unfold PairIter.rel
          simp only [ZFSet.mem_pairSep]
          refine exists_congr fun _ ↦ and_congr_right fun _ ↦
            exists_congr fun _ ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦
            exists_congr fun _ ↦ and_congr_right fun _ ↦
            exists_congr fun _ ↦ and_congr_right fun _ ↦
            exists_congr fun _ ↦ and_congr_right fun _ ↦
            exists_congr fun _ ↦ and_congr_right fun hv ↦ and_congr_right fun _ ↦
            and_congr_right fun _ ↦ and_congr_right fun _ ↦
              pairExtends_congr_lt hres_m (mem_pool.mp hv)
        have hP_eq : J.poset.P = J₀.poset.P := rfl
        have hone_eq : J.poset.one = J₀.poset.one := rfl
        cases h1 : J.poset
        cases h2 : J₀.poset
        rw [h1, h2] at hP_eq hle_eq hone_eq
        cases hP_eq; cases hle_eq; cases hone_eq; rfl
      have haug_eq : ((iters' n).stage j hj).augmented = ((S.iters n).stage j hjδ).augmented := by
        unfold PairIter.augmented
        rw [hpos_eq]
      intro s' hs' G hG T E t hT ht hE
      have hG₀ : IsGeneric J₀.poset G := hJ_eq ▸ hG
      have hE₀ : CaptureEvents.Code ((S.iters n).stage j hjδ).augmented T E := haug_eq ▸ hE
      have h := S.answers n j hjδ m J₀ hmj hs' hG₀ hT ht hE₀
      have hcast_w : ∀ {E' : ZFSet.{u}},
          PairIter.Witness ((S.iters n).stage j hjδ) m G s' E' t →
          PairIter.Witness ((iters' n).stage j hj) m G s' E' t := by
        rintro E' ⟨a, ha, u, hu, hgu, hm, w, hw, hws, hf⟩
        refine ⟨a, ha, u, hu, hgu, hm, w, hw, hws, ?_⟩
        rwa [haug_eq]
      have hcast_opp :
          CaptureEvents.opposite ((S.iters n).stage j hjδ).augmented T E =
          CaptureEvents.opposite ((iters' n).stage j hj).augmented T E := by
        rw [haug_eq]
      exact h.imp hcast_w fun hneg ↦ hcast_opp ▸ hcast_w hneg

end PairStageData

end TopologyByExample.Forcing.CaptureWideModels
