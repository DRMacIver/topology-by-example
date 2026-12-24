/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.WideStage
public import TopologyByExample.Forcing.CaptureWideModels.WideStepTree
public import TopologyByExample.Forcing.CaptureWideModels.WideStepFan
public import TopologyByExample.Forcing.CaptureWideModels.PairPush

/-!
# Successor transitions for `PairStageData`

We prove the generic successor-step preservation theorems for
`PairStageData s c δ` along `δ → insert δ δ`:

1. `incompat_push`: incompatibility preservation along `padGraph` is preserved
   across **every** successor step (`L` fan, Case 1 `S` tree, and Case 2
   `C_l ↾ B` Borel) purely from `S.incompat_pres`, `GuideFixed`, and
   `PairLaw.meet` — zero case analysis needed!
2. `PairStageData.push_row`: packages the full `PairStageData s c (insert δ δ)`
   transition from a coherent family of new rows `y n ∈ s.middle.carrier`.
3. `PairStageData.push_tree_step`: specializes `push_row` directly to
   `WideStepTree.pushTree` (Case 1 Souslin-tree step), discharging
   `mix_new` via `PairMixes.of_tree` and `guide_new` automatically.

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

/-! ### 1. Helper: extending a `Valid δ` condition by a single entry at `δ` -/

/-- Insert a single coordinate `(δ, e)` into a `Valid δ` pattern `w`, obtaining
a `Valid (insert δ δ)` pattern extending `w` at every coordinate in `δ`. -/
private theorem valid_insert_entry {M : CTM.{u}} {C : Plan M.carrier true}
    {δ w e : ZFSet.{u}} (hδ : δ ∈ C.κ) (hw : C.Valid δ w)
    (he : e ∈ entries M.carrier true) :
    C.Valid (insert δ δ) (insert (ZFSet.pair δ e) w) := by
  have hδM : δ ∈ M.carrier := TransitiveModel.trans C.sys.coords hδ
  have hnot_dom : δ ∉ dom w := fun hd ↦ ZFSet.mem_irrefl δ (hw.bound hd)
  obtain ⟨m, hm, ξ, hξ, rfl⟩ := ZFSet.mem_prod.mp he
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
      obtain ⟨k, hkd, n, hn, rfl, η, hkη⟩ := ZFSet.mem_pairSep.mp hz
      rcases ZFSet.mem_insert_iff.mp hkη with h | h
      · obtain ⟨rfl, hp⟩ := ZFSet.pair_inj.mp h
        obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp hp
        exact ZFSet.mem_insert _ _
      · exact ZFSet.mem_insert_of_mem _
          (pair_mem_guide.mpr ⟨hn, η, h⟩)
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
    · have hiδ : i = δ := (ZFSet.pair_inj.mp h).1
      exact (hni (hiδ ▸ ZFSet.mem_insert δ E)).elim
    · exact hcond i hi (fun hE_mem ↦ hni (ZFSet.mem_insert_of_mem _ hE_mem)) j hj k hk h hir
  exact ⟨insert_mem (pair_mem hδM (TransitiveModel.trans (entries_mem true) he)) hw.mem,
    hsub, hfn, hdom, hpat_eq ▸ hpat_mem⟩

/-! ### 2. Universal `incompat_pres` preservation across any successor step -/

set_option linter.longDeclaration false in
/-- Preservation of incompatibility along `padGraph` across **any** successor
step `δ → insert δ δ` (`L` fan, Case 1 `S` tree, or Case 2 `C_l ↾ B` Borel):
purely follows from `S.incompat_pres` and `hcompat_new` (absoluteness of
compatibility of two entries at `δ`, with **no** `GuideFixed` assumption!). -/
theorem incompat_push (S : PairStageData s c δ)
    (hδ : δ ∈ s.base.κ)
    (books' : ℕ → ZFSet.{u})
    (iters' : ∀ n, PairIter s.base (extraZeroLift s c n) (books' n) (insert δ δ))
    (hres : ∀ n, restrict (books' n) δ = restrict (S.books n) δ)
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
    (n k : ℕ) :
    ∀ x ∈ (iters' n).poset.P, ∀ y ∈ (iters' n).poset.P,
      ¬ (iters' n).poset.Compat x y →
      ¬ (iters' (n + k)).poset.Compat
        (apply (PairIter.padGraph (iters' n) (iters' (n + k))
          (padRightEmbedLift s c n k).fn) x)
        (apply (PairIter.padGraph (iters' n) (iters' (n + k))
          (padRightEmbedLift s c n k).fn) y) := by
  intro x hx y hy hnc hcomp₁
  obtain ⟨a, ha, u, hu, rfl⟩ := ZFSet.mem_prod.mp hx
  obtain ⟨b, hb, v, hv, rfl⟩ := ZFSet.mem_prod.mp hy
  have huv := mem_pool.mp hu
  have hvv := mem_pool.mp hv
  have hδM : δ ∈ s.middle.carrier := TransitiveModel.trans s.base.sys.coords hδ
  have huδ : restrict u δ ∈ s.base.pool δ := mem_pool.mpr (huv.cut hδM)
  have hvδ : restrict v δ ∈ s.base.pool δ := mem_pool.mpr (hvv.cut hδM)
  rw [PairIter.apply_padGraph (iters' n) (iters' (n + k)) (padRightEmbedLift s c n k) ha hu,
    PairIter.apply_padGraph (iters' n) (iters' (n + k)) (padRightEmbedLift s c n k) hb hv]
    at hcomp₁
  obtain ⟨z₁, hz₁, hz₁x, hz₁y⟩ := hcomp₁
  obtain ⟨c₁, hc₁, w₁, hw₁, rfl⟩ := ZFSet.mem_prod.mp hz₁
  have h1 := (iters' (n + k)).le_iff.mp hz₁x
  have h2 := (iters' (n + k)).le_iff.mp hz₁y
  have hcomp_δ₁ : (S.iters (n + k)).poset.Compat
      (apply (PairIter.padGraph (S.iters n) (S.iters (n + k))
        (padRightEmbedLift s c n k).fn) (ZFSet.pair a (restrict u δ)))
      (apply (PairIter.padGraph (S.iters n) (S.iters (n + k))
        (padRightEmbedLift s c n k).fn) (ZFSet.pair b (restrict v δ))) := by
    rw [PairIter.apply_padGraph (S.iters n) (S.iters (n + k)) (padRightEmbedLift s c n k) ha huδ,
      PairIter.apply_padGraph (S.iters n) (S.iters (n + k)) (padRightEmbedLift s c n k) hb hvδ]
    have hw₁δ : restrict w₁ δ ∈ s.base.pool δ := mem_pool.mpr ((mem_pool.mp hw₁).cut hδM)
    have hres_app : ∀ {f g l : ZFSet.{u}}, IsFunction f → IsFunction g →
        restrict f δ = restrict g δ → l ∈ δ → apply f l = apply g l := by
      intro f g l hf hg hfg hl
      have hl' : l ∈ dom f ↔ l ∈ dom g := by
        constructor <;> intro h
        · obtain ⟨y, hy⟩ := mem_dom.mp h
          have hm : ZFSet.pair l y ∈ restrict g δ :=
            hfg ▸ mem_restrict.mpr ⟨hy, ⟨l, hl, y, rfl⟩⟩
          exact mem_dom.mpr ⟨y, (mem_restrict.mp hm).1⟩
        · obtain ⟨y, hy⟩ := mem_dom.mp h
          have hm : ZFSet.pair l y ∈ restrict f δ :=
            hfg.symm ▸ mem_restrict.mpr ⟨hy, ⟨l, hl, y, rfl⟩⟩
          exact mem_dom.mpr ⟨y, (mem_restrict.mp hm).1⟩
      by_cases hlf : l ∈ dom f
      · have hm : ZFSet.pair l (apply f l) ∈ restrict g δ :=
          hfg ▸ mem_restrict.mpr ⟨pair_apply_mem hf hlf, ⟨l, hl, apply f l, rfl⟩⟩
        exact (apply_eq_of_mem hg (mem_restrict.mp hm).1).symm
      · have hlg : l ∉ dom g := mt hl'.mpr hlf
        have h1 : apply f l = ∅ := ZFSet.ext fun z ↦
          ⟨fun hz ↦ by
              obtain ⟨y, hy, _⟩ := ZFSet.mem_sUnion.mp hz
              exact (hlf (mem_dom.mpr ⟨y, (ZFSet.mem_sep.mp hy).2⟩)).elim,
           fun hz ↦ (ZFSet.notMem_empty z hz).elim⟩
        have h2 : apply g l = ∅ := ZFSet.ext fun z ↦
          ⟨fun hz ↦ by
              obtain ⟨y, hy, _⟩ := ZFSet.mem_sUnion.mp hz
              exact (hlg (mem_dom.mpr ⟨y, (ZFSet.mem_sep.mp hy).2⟩)).elim,
           fun hz ↦ (ZFSet.notMem_empty z hz).elim⟩
        exact h1.trans h2.symm
    have hlt_eq : ∀ l ∈ δ, apply (books' (n + k)) l = apply (S.books (n + k)) l :=
      fun l hl ↦ hres_app (iters' (n + k)).fn (S.iters (n + k)).fn (hres (n + k)) hl
    refine ⟨ZFSet.pair c₁ (restrict w₁ δ), ZFSet.pair_mem_prod.mpr ⟨hc₁, hw₁δ⟩,
      (S.iters (n + k)).le_iff.mpr ⟨hc₁, hw₁δ,
        apply_mem_codomain (padRightEmbedLift s c n k).isFunc ha, huδ, h1.2.2.2.2.1,
        (pairExtends_congr_lt hlt_eq (mem_pool.mp huδ)).mp
          (h1.2.2.2.2.2.cut (mem_pool.mp hw₁).fn huv.fn (S.iters (n + k)).ord)⟩,
      (S.iters (n + k)).le_iff.mpr ⟨hc₁, hw₁δ,
        apply_mem_codomain (padRightEmbedLift s c n k).isFunc hb, hvδ, h2.2.2.2.2.1,
        (pairExtends_congr_lt hlt_eq (mem_pool.mp hvδ)).mp
          (h2.2.2.2.2.2.cut (mem_pool.mp hw₁).fn hvv.fn (S.iters (n + k)).ord)⟩⟩
  have hcomp_δ₀ : (S.iters n).poset.Compat
      (ZFSet.pair a (restrict u δ)) (ZFSet.pair b (restrict v δ)) := by
    by_contra hnc_δ
    exact S.incompat_pres n k _ (ZFSet.pair_mem_prod.mpr ⟨ha, huδ⟩)
      _ (ZFSet.pair_mem_prod.mpr ⟨hb, hvδ⟩) hnc_δ hcomp_δ₁
  obtain ⟨z₀, hz₀, hz₀x, hz₀y⟩ := hcomp_δ₀
  obtain ⟨c₀, hc₀, w₀, hw₀, rfl⟩ := ZFSet.mem_prod.mp hz₀
  have h0x := (S.iters n).le_iff.mp hz₀x
  have h0y := (S.iters n).le_iff.mp hz₀y
  have hlt_n : ∀ l ∈ δ, apply (S.books n) l = apply (books' n) l := by
    intro l hl
    have hfn₁ := (S.iters n).fn
    have hfn₂ := (iters' n).fn
    by_cases h1l : l ∈ dom (S.books n)
    · have hm : ZFSet.pair l (apply (S.books n) l) ∈ restrict (books' n) δ :=
        (hres n).symm ▸ mem_restrict.mpr ⟨pair_apply_mem hfn₁ h1l, ⟨l, hl, _, rfl⟩⟩
      exact (apply_eq_of_mem hfn₂ (mem_restrict.mp hm).1).symm
    · have h2l : l ∉ dom (books' n) := fun hd ↦ by
        obtain ⟨y, hy⟩ := mem_dom.mp hd
        have hm : ZFSet.pair l y ∈ restrict (S.books n) δ :=
          (hres n) ▸ mem_restrict.mpr ⟨hy, ⟨l, hl, _, rfl⟩⟩
        exact h1l (mem_dom.mpr ⟨y, (mem_restrict.mp hm).1⟩)
      have ha₁ : apply (S.books n) l = ∅ := ZFSet.ext fun z ↦
        ⟨fun hz ↦ by
            obtain ⟨y, hy, _⟩ := ZFSet.mem_sUnion.mp hz
            exact (h1l (mem_dom.mpr ⟨y, (ZFSet.mem_sep.mp hy).2⟩)).elim,
         fun hz ↦ (ZFSet.notMem_empty z hz).elim⟩
      have ha₂ : apply (books' n) l = ∅ := ZFSet.ext fun z ↦
        ⟨fun hz ↦ by
            obtain ⟨y, hy, _⟩ := ZFSet.mem_sUnion.mp hz
            exact (h2l (mem_dom.mpr ⟨y, (ZFSet.mem_sep.mp hy).2⟩)).elim,
         fun hz ↦ (ZFSet.notMem_empty z hz).elim⟩
      exact ha₁.trans ha₂.symm
  have hmk_le : ∀ {p₁ p₂ a₂ : ZFSet.{u}},
      s.base.Valid (insert δ δ) p₁ → s.base.Valid δ w₀ →
      (∀ z ∈ w₀, z ∈ p₁) →
      (∀ l ∈ δ, restrict p₁ l = restrict w₀ l) →
      PairExtends (S.books n) c₀ w₀ (restrict p₂ δ) →
      (extraZeroLift s c n).Le c₀ a₂ → a₂ ∈ (extraZeroLift s c n).P →
      s.base.Valid (insert δ δ) p₂ →
      (δ ∈ dom p₂ → ∃ e, ZFSet.pair δ e ∈ p₁ ∧
        PairTest (books' n) δ c₀ (restrict p₁ δ) e (apply p₂ δ)) →
      (iters' n).poset.Le (ZFSet.pair c₀ p₁) (ZFSet.pair a₂ p₂) := by
    intro p₁ p₂ a₂ hp₁ hw₀v hsub_w hres_eq hext hcle ha₂ hp₂ htop
    refine (iters' n).le_iff.mpr ⟨hc₀, mem_pool.mpr hp₁, ha₂, mem_pool.mpr hp₂, hcle, ?_, ?_⟩
    · intro l hl
      rcases ZFSet.mem_insert_iff.mp (hp₂.bound hl) with rfl | hlδ
      · obtain ⟨e, he, _⟩ := htop hl; exact mem_dom.mpr ⟨e, he⟩
      · have hld := hext.1 (mem_dom.mpr ⟨apply p₂ l,
          pair_mem_restrict.mpr ⟨pair_apply_mem hp₂.fn hl, hlδ⟩⟩)
        exact mem_dom.mpr ⟨apply w₀ l, hsub_w _ (pair_apply_mem hw₀v.fn hld)⟩
    · intro l hl
      rcases ZFSet.mem_insert_iff.mp (hp₂.bound hl) with rfl | hlδ
      · obtain ⟨e, he, hpt⟩ := htop hl
        have heq := apply_eq_of_mem hp₁.fn he
        rwa [heq]
      · have hld := hext.1 (mem_dom.mpr ⟨apply p₂ l,
          pair_mem_restrict.mpr ⟨pair_apply_mem hp₂.fn hl, hlδ⟩⟩)
        have hpt := hext.2 l (mem_dom.mpr ⟨apply p₂ l,
          pair_mem_restrict.mpr ⟨pair_apply_mem hp₂.fn hl, hlδ⟩⟩)
        rw [PairTest, hlt_n l hlδ] at hpt
        rw [PairTest, hres_eq l hlδ,
          apply_eq_of_mem hp₁.fn (hsub_w _ (pair_apply_mem hw₀v.fn hld))]
        rwa [apply_eq_of_mem (isFunction_restrict hp₂.fn)
          (pair_mem_restrict.mpr ⟨pair_apply_mem hp₂.fn hl, hlδ⟩)] at hpt
  have hres_ins : ∀ {e}, restrict (insert (ZFSet.pair δ e) w₀) δ = w₀ := by
    intro e
    ext z; simp only [mem_restrict, ZFSet.mem_insert_iff]
    constructor
    · rintro ⟨hz | hz, k', hk', y', rfl⟩
      · exact (ZFSet.mem_irrefl δ ((ZFSet.pair_inj.mp hz).1 ▸ hk')).elim
      · exact hz
    · intro hz
      obtain ⟨k', y', rfl⟩ := (mem_pool.mp hw₀).fn.1 z hz
      exact ⟨.inr hz, k', (mem_pool.mp hw₀).bound (mem_dom.mpr ⟨y', hz⟩), y', rfl⟩
  have hres_ins_lt : ∀ {e l}, l ∈ δ → restrict (insert (ZFSet.pair δ e) w₀) l = restrict w₀ l := by
    intro e l hl
    ext z; simp only [mem_restrict, ZFSet.mem_insert_iff]
    constructor
    · rintro ⟨hz | hz, k', hk', y', rfl⟩
      · exact (ZFSet.mem_irrefl δ ((ZFSet.pair_inj.mp hz).1 ▸
          (S.iters n).ord.isTransitive l hl hk')).elim
      · exact ⟨hz, k', hk', y', rfl⟩
    · rintro ⟨hz, hrest⟩; exact ⟨.inr hz, hrest⟩
  have hres_w₀_lt : ∀ {l}, l ∈ δ → restrict w₀ l = restrict w₀ l := fun _ ↦ rfl
  exact hnc (by
    by_cases hdu : δ ∈ dom u <;> by_cases hdv : δ ∈ dom v
    · have hpt₁ := h1.2.2.2.2.2.2 δ hdu
      have hpt₂ := h2.2.2.2.2.2.2 δ hdv
      have hw₁δ : restrict w₁ δ ∈ s.base.pool δ := mem_pool.mpr ((mem_pool.mp hw₁).cut hδM)
      have hlt_nk : ∀ l ∈ δ, apply (books' (n + k)) l = apply (S.books (n + k)) l := by
        intro l hl
        have hm := pair_apply_mem (S.iters (n + k)).fn ((S.iters (n + k)).domain hl)
        have h2' : ZFSet.pair l (apply (S.books (n + k)) l) ∈ restrict (books' (n + k)) δ := by
          rw [hres (n + k)]; exact pair_mem_restrict.mpr ⟨hm, hl⟩
        exact apply_eq_of_mem (iters' (n + k)).fn (mem_restrict.mp h2').1
      have hle_a₁ : (S.iters (n + k)).poset.Le (ZFSet.pair c₁ (restrict w₁ δ))
          (ZFSet.pair (apply (padRightEmbedLift s c n k).fn a) (restrict u δ)) :=
        (S.iters (n + k)).le_iff.mpr ⟨hc₁, hw₁δ,
          apply_mem_codomain (padRightEmbedLift s c n k).isFunc ha, huδ, h1.2.2.2.2.1,
          (pairExtends_congr_lt hlt_nk (mem_pool.mp huδ)).mp
            (h1.2.2.2.2.2.cut (mem_pool.mp hw₁).fn huv.fn (S.iters (n + k)).ord)⟩
      have hle_b₁ : (S.iters (n + k)).poset.Le (ZFSet.pair c₁ (restrict w₁ δ))
          (ZFSet.pair (apply (padRightEmbedLift s c n k).fn b) (restrict v δ)) :=
        (S.iters (n + k)).le_iff.mpr ⟨hc₁, hw₁δ,
          apply_mem_codomain (padRightEmbedLift s c n k).isFunc hb, hvδ, h2.2.2.2.2.1,
          (pairExtends_congr_lt hlt_nk (mem_pool.mp hvδ)).mp
            (h2.2.2.2.2.2.cut (mem_pool.mp hw₁).fn hvv.fn (S.iters (n + k)).ord)⟩
      obtain ⟨c₀', hc₀', w₀', hw₀', e₃, he₃, hle_a₀, hle_b₀, ht₁, ht₂⟩ :=
        hcompat_new n k a ha (restrict u δ) huδ b hb (restrict v δ) hvδ
          (apply u δ) (huv.entry hdu) (apply v δ) (hvv.entry hdv)
          c₁ hc₁ (restrict w₁ δ) hw₁δ (apply w₁ δ) hle_a₁ hle_b₁ hpt₁ hpt₂
      have h0x' := (S.iters n).le_iff.mp hle_a₀
      have h0y' := (S.iters n).le_iff.mp hle_b₀
      have hres_ins' : restrict (insert (ZFSet.pair δ e₃) w₀') δ = w₀' := by
        ext z; simp only [mem_restrict, ZFSet.mem_insert_iff]
        constructor
        · rintro ⟨hz | hz, k', hk', y', rfl⟩
          · exact (ZFSet.mem_irrefl δ ((ZFSet.pair_inj.mp hz).1 ▸ hk')).elim
          · exact hz
        · intro hz
          obtain ⟨k', y', rfl⟩ := (mem_pool.mp hw₀').fn.1 z hz
          exact ⟨.inr hz, k', (mem_pool.mp hw₀').bound (mem_dom.mpr ⟨y', hz⟩), y', rfl⟩
      have hres_ins_lt' : ∀ {l}, l ∈ δ →
          restrict (insert (ZFSet.pair δ e₃) w₀') l = restrict w₀' l := by
        intro l hl
        ext z; simp only [mem_restrict, ZFSet.mem_insert_iff]
        constructor
        · rintro ⟨hz | hz, k', hk', y', rfl⟩
          · exact (ZFSet.mem_irrefl δ ((ZFSet.pair_inj.mp hz).1 ▸
              (S.iters n).ord.isTransitive l hl hk')).elim
          · exact ⟨hz, k', hk', y', rfl⟩
        · rintro ⟨hz, hrest⟩; exact ⟨.inr hz, hrest⟩
      let w := insert (ZFSet.pair δ e₃) w₀'
      have hwv := valid_insert_entry hδ (mem_pool.mp hw₀') he₃
      have hmk' : ∀ {p₂ a₂ : ZFSet.{u}},
          PairExtends (S.books n) c₀' w₀' (restrict p₂ δ) →
          (extraZeroLift s c n).Le c₀' a₂ → a₂ ∈ (extraZeroLift s c n).P →
          s.base.Valid (insert δ δ) p₂ →
          PairTest (books' n) δ c₀' w₀' e₃ (apply p₂ δ) →
          (iters' n).poset.Le (ZFSet.pair c₀' w) (ZFSet.pair a₂ p₂) := by
        intro p₂ a₂ hext hcle ha₂ hp₂ htop
        refine (iters' n).le_iff.mpr ⟨hc₀', mem_pool.mpr hwv, ha₂, mem_pool.mpr hp₂, hcle, ?_, ?_⟩
        · intro l hl
          rcases ZFSet.mem_insert_iff.mp (hp₂.bound hl) with rfl | hlδ
          · exact mem_dom.mpr ⟨e₃, ZFSet.mem_insert _ _⟩
          · have hld := hext.1 (mem_dom.mpr ⟨apply p₂ l,
              pair_mem_restrict.mpr ⟨pair_apply_mem hp₂.fn hl, hlδ⟩⟩)
            exact mem_dom.mpr ⟨apply w₀' l,
              ZFSet.mem_insert_of_mem _ (pair_apply_mem (mem_pool.mp hw₀').fn hld)⟩
        · intro l hl
          rcases ZFSet.mem_insert_iff.mp (hp₂.bound hl) with rfl | hlδ
          · rw [apply_eq_of_mem hwv.fn (ZFSet.mem_insert _ _), hres_ins']; exact htop
          · have hld := hext.1 (mem_dom.mpr ⟨apply p₂ l,
              pair_mem_restrict.mpr ⟨pair_apply_mem hp₂.fn hl, hlδ⟩⟩)
            have hpt := hext.2 l (mem_dom.mpr ⟨apply p₂ l,
              pair_mem_restrict.mpr ⟨pair_apply_mem hp₂.fn hl, hlδ⟩⟩)
            rw [PairTest, hlt_n l hlδ] at hpt
            rw [PairTest, hres_ins_lt' hlδ,
              apply_eq_of_mem hwv.fn
                (ZFSet.mem_insert_of_mem _ (pair_apply_mem (mem_pool.mp hw₀').fn hld))]
            rwa [apply_eq_of_mem (isFunction_restrict hp₂.fn)
              (pair_mem_restrict.mpr ⟨pair_apply_mem hp₂.fn hl, hlδ⟩)] at hpt
      exact ⟨ZFSet.pair c₀' w, ZFSet.pair_mem_prod.mpr ⟨hc₀', mem_pool.mpr hwv⟩,
        hmk' h0x'.2.2.2.2.2 h0x'.2.2.2.2.1 ha huv ht₁,
        hmk' h0y'.2.2.2.2.2 h0y'.2.2.2.2.1 hb hvv ht₂⟩
    · have he_mem := huv.entry hdu
      let w := insert (ZFSet.pair δ (apply u δ)) w₀
      have hwv := valid_insert_entry hδ (mem_pool.mp hw₀) he_mem
      refine ⟨ZFSet.pair c₀ w, ZFSet.pair_mem_prod.mpr ⟨hc₀, mem_pool.mpr hwv⟩,
        hmk_le hwv (mem_pool.mp hw₀) (fun _ h ↦ ZFSet.mem_insert_of_mem _ h)
          (fun _ hl ↦ hres_ins_lt hl) h0x.2.2.2.2.2 h0x.2.2.2.2.1 ha huv
          (fun _ ↦ ⟨apply u δ, ZFSet.mem_insert _ _, by
            rw [hres_ins]
            exact ((iters' n).laws δ (ZFSet.mem_insert _ _)).refl hc₀ (mem_pool.mp hw₀) he_mem⟩),
        hmk_le hwv (mem_pool.mp hw₀) (fun _ h ↦ ZFSet.mem_insert_of_mem _ h)
          (fun _ hl ↦ hres_ins_lt hl) h0y.2.2.2.2.2 h0y.2.2.2.2.1 hb hvv
          (fun h ↦ (hdv h).elim)⟩
    · have he_mem := hvv.entry hdv
      let w := insert (ZFSet.pair δ (apply v δ)) w₀
      have hwv := valid_insert_entry hδ (mem_pool.mp hw₀) he_mem
      refine ⟨ZFSet.pair c₀ w, ZFSet.pair_mem_prod.mpr ⟨hc₀, mem_pool.mpr hwv⟩,
        hmk_le hwv (mem_pool.mp hw₀) (fun _ h ↦ ZFSet.mem_insert_of_mem _ h)
          (fun _ hl ↦ hres_ins_lt hl) h0x.2.2.2.2.2 h0x.2.2.2.2.1 ha huv
          (fun h ↦ (hdu h).elim),
        hmk_le hwv (mem_pool.mp hw₀) (fun _ h ↦ ZFSet.mem_insert_of_mem _ h)
          (fun _ hl ↦ hres_ins_lt hl) h0y.2.2.2.2.2 h0y.2.2.2.2.1 hb hvv
          (fun _ ↦ ⟨apply v δ, ZFSet.mem_insert _ _, by
            rw [hres_ins]
            exact ((iters' n).laws δ (ZFSet.mem_insert _ _)).refl hc₀ (mem_pool.mp hw₀) he_mem⟩)⟩
    · have hwv := (mem_pool.mp hw₀).mono fun x hx ↦ ZFSet.mem_insert_of_mem δ hx
      refine ⟨ZFSet.pair c₀ w₀, ZFSet.pair_mem_prod.mpr ⟨hc₀, mem_pool.mpr hwv⟩,
        hmk_le hwv (mem_pool.mp hw₀) (fun _ h ↦ h) (fun _ _ ↦ hres_w₀_lt (by assumption))
          h0x.2.2.2.2.2 h0x.2.2.2.2.1 ha huv (fun h ↦ (hdu h).elim),
        hmk_le hwv (mem_pool.mp hw₀) (fun _ h ↦ h) (fun _ _ ↦ hres_w₀_lt (by assumption))
          h0y.2.2.2.2.2 h0y.2.2.2.2.1 hb hvv (fun h ↦ (hdv h).elim)⟩)

end PairStageData

end TopologyByExample.Forcing.CaptureWideModels
