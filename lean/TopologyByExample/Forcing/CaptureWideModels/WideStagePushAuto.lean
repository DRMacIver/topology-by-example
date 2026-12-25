/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.WideStageAnswers

/-!
# Universal `reduction_pres` and `push_row_auto` for `PairStageData`

We prove `reduction_push_of_mono`, showing that `reduction_pres` holds
across **every** single successor step `δ → insert δ δ` (`L` fan, Case 1
`S` tree, or Case 2 `C_l ↾ B` Borel) purely from `S.reduction_pres`,
`hmono_new`, `PairLaw.mono`, and `PairLaw.refl` — with zero case analysis!

Combining `incompat_push`, `reduction_push_of_mono`, and
`PairIter.answers_succ`, we package `PairStageData.push_row_auto`, leaving
only `hcccs'`, `hmix_new`, `hguide_new`, `hmono_new`, and `hbooks_earlier'`
to each concrete successor transition.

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

/-- Helper: reconstruct a `Valid (insert δ δ)` condition `v` containing `δ`
as `insert (ZFSet.pair δ (apply v δ)) (restrict v δ)`. -/
private theorem eq_insert_apply_restrict {M : CTM.{u}} {C : Plan M.carrier true}
    {δ v : ZFSet.{u}} (hv : C.Valid (insert δ δ) v) (hδv : δ ∈ dom v) :
    v = insert (ZFSet.pair δ (apply v δ)) (restrict v δ) := by
  refine ZFSet.ext fun z ↦ ⟨fun hz ↦ ?_, fun hz ↦ ?_⟩
  · obtain ⟨l, y, rfl⟩ := hv.fn.1 z hz
    rcases ZFSet.mem_insert_iff.mp (hv.bound (mem_dom.mpr ⟨y, hz⟩)) with hl | hl
    · rw [hl] at hz ⊢
      have hy : y = apply v δ := (hv.fn.2 δ y (apply v δ) hz (pair_apply_mem hv.fn hδv))
      rw [hy]; exact ZFSet.mem_insert _ _
    · exact ZFSet.mem_insert_of_mem _ (pair_mem_restrict.mpr ⟨hz, hl⟩)
  · rcases ZFSet.mem_insert_iff.mp hz with rfl | hz
    · exact pair_apply_mem hv.fn hδv
    · exact (mem_restrict.mp hz).1

/-- Helper: `restrict (insert (pair δ e) u) δ = u` for `Valid δ u`. -/
private theorem restrict_insert_eq {M : CTM.{u}} {C : Plan M.carrier true}
    {δ u e : ZFSet.{u}} (hu : C.Valid δ u) :
    restrict (insert (ZFSet.pair δ e) u) δ = u := by
  refine ZFSet.ext fun z ↦ ⟨fun hz ↦ ?_, fun hz ↦ ?_⟩
  · obtain ⟨hz1, l, hl, y, heq⟩ := mem_restrict.mp hz
    rcases ZFSet.mem_insert_iff.mp hz1 with h | h
    · exact (ZFSet.mem_irrefl δ (((ZFSet.pair_inj.mp (heq.symm.trans h)).1) ▸ hl)).elim
    · exact h
  · obtain ⟨l, y, rfl⟩ := hu.fn.1 z hz
    exact pair_mem_restrict.mpr ⟨ZFSet.mem_insert_of_mem _ hz, hu.bound (mem_dom.mpr ⟨y, hz⟩)⟩

/-- Helper: `restrict (insert (pair δ e) u) l = restrict u l` for `l ∈ δ`. -/
private theorem restrict_insert_lt {δ u e l : ZFSet.{u}}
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

/-- Helper: `PairExtends` for `insert (pair δ e₁) u₁` over `insert (pair δ e₂) u₂`
from prefix `PairExtends` and `PairTest` at `δ`. -/
private theorem pairExtends_insert {M : CTM.{u}} {C : Plan M.carrier true}
    {B : ForcingPoset M.carrier} {f δ a u₁ u₂ e₁ e₂ : ZFSet.{u}}
    (I : PairIter C B f (insert δ δ))
    (hu₁ : C.Valid δ u₁) (hu₂ : C.Valid δ u₂)
    (he₁ : e₁ ∈ entries M.carrier true) (he₂ : e₂ ∈ entries M.carrier true)
    (hpre : PairExtends f a u₁ u₂) (htop : PairTest f δ a u₁ e₁ e₂) :
    PairExtends f a (insert (ZFSet.pair δ e₁) u₁) (insert (ZFSet.pair δ e₂) u₂) := by
  have hδK : δ ∈ C.κ := I.sub (ZFSet.mem_insert δ δ)
  have hv₁ := valid_insert_entry_pub hδK hu₁ he₁
  have hv₂ := valid_insert_entry_pub hδK hu₂ he₂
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
      rw [hlδ, restrict_insert_eq hu₁,
        apply_eq_of_mem hv₁.fn (ZFSet.mem_insert _ _),
        apply_eq_of_mem hv₂.fn (ZFSet.mem_insert _ _)]
      exact htop
    · have hlu : l ∈ dom u₂ := mem_dom.mpr ⟨y, h⟩
      have hlδ : l ∈ δ := hu₂.bound hlu
      rw [restrict_insert_lt hord_δ hlδ,
        apply_eq_of_mem hv₁.fn (ZFSet.mem_insert_of_mem _ (pair_apply_mem hu₁.fn (hpre.1 hlu))),
        apply_eq_of_mem hv₂.fn (ZFSet.mem_insert_of_mem _ (pair_apply_mem hu₂.fn hlu))]
      exact hpre.2 l hlu

set_option linter.longDeclaration false in
/-- Universal `reduction_pres` preservation across the new top coordinate `δ`:
holds for **every** successor step (`L`, Case 1 `S`, Case 2 `C_l ↾ B`) purely
from `S.reduction_pres`, `hmono_new`, `PairLaw.mono`, and `PairLaw.refl`. -/
theorem reduction_push_of_mono (S : PairStageData s c δ)
    (hδ : δ ∈ s.base.κ)
    (books' : ℕ → ZFSet.{u})
    (iters' : ∀ n, PairIter s.base (extraZeroLift s c n) (books' n) (insert δ δ))
    (hres : ∀ n, restrict (books' n) δ = restrict (S.books n) δ)
    (hmono_new : ∀ n k, ∀ a ∈ (extraZeroLift s c n).P, ∀ u e e',
      PairTest (books' n) δ a u e e' →
      PairTest (books' (n + k)) δ (apply (padRightEmbedLift s c n k).fn a) u e e') :
    ∀ n k, ∀ b ∈ (extraZeroLift s c (n + k)).P,
      ∀ v ∈ s.base.pool (insert δ δ), δ ∈ dom v →
      ∃ x ∈ (iters' n).poset.P,
        ∀ z ∈ (iters' n).poset.P, (iters' n).poset.Le z x →
          (iters' (n + k)).poset.Compat
            (apply (PairIter.padGraph (iters' n) (iters' (n + k))
              (padRightEmbedLift s c n k).fn) z)
            (ZFSet.pair b v) := by
  intro n k b hb v hv hδv
  have hlt_n : ∀ l ∈ δ, apply (books' n) l = apply (S.books n) l := fun l hl ↦ by
    have h1 := pair_apply_mem (S.iters n).fn ((S.iters n).domain hl)
    have h2 : ZFSet.pair l (apply (S.books n) l) ∈ restrict (books' n) δ := by
      rw [hres n]; exact pair_mem_restrict.mpr ⟨h1, hl⟩
    exact apply_eq_of_mem (iters' n).fn (mem_restrict.mp h2).1
  have hlt_nk : ∀ l ∈ δ, apply (books' (n + k)) l = apply (S.books (n + k)) l := fun l hl ↦ by
    have h1 := pair_apply_mem (S.iters (n + k)).fn ((S.iters (n + k)).domain hl)
    have h2 : ZFSet.pair l (apply (S.books (n + k)) l) ∈ restrict (books' (n + k)) δ := by
      rw [hres (n + k)]; exact pair_mem_restrict.mpr ⟨h1, hl⟩
    exact apply_eq_of_mem (iters' (n + k)).fn (mem_restrict.mp h2).1
  have hvv := mem_pool.mp hv
  let u := restrict v δ
  let e := apply v δ
  have huv : s.base.Valid δ u := hvv.cut (S.iters n).mem
  have he : e ∈ entries s.middle.carrier true := hvv.entry hδv
  have hv_eq : v = insert (ZFSet.pair δ e) u := eq_insert_apply_restrict hvv hδv
  obtain ⟨x₀, hx₀, hred₀⟩ := S.reduction_pres n k (ZFSet.pair b u)
    (ZFSet.pair_mem_prod.mpr ⟨hb, mem_pool.mpr huv⟩)
  obtain ⟨a, ha, u₁, hu₁, rfl⟩ := ZFSet.mem_prod.mp hx₀
  have hu₁v := mem_pool.mp hu₁
  let x := ZFSet.pair a (insert (ZFSet.pair δ e) u₁)
  have hx_mem : x ∈ (iters' n).poset.P :=
    ZFSet.pair_mem_prod.mpr ⟨ha, mem_pool.mpr (valid_insert_entry_pub hδ hu₁v he)⟩
  refine ⟨x, hx_mem, fun z hz hzx ↦ ?_⟩
  obtain ⟨d, hd, w, hw, rfl⟩ := ZFSet.mem_prod.mp hz
  have hwv := mem_pool.mp hw
  have hzx' := (iters' n).le_iff.mp hzx
  have hδw : δ ∈ dom w := hzx'.2.2.2.2.2.1 (mem_dom.mpr ⟨e, ZFSet.mem_insert _ _⟩)
  let w₀ := restrict w δ
  let e_z := apply w δ
  have hw₀v : s.base.Valid δ w₀ := hwv.cut (S.iters n).mem
  have he_z : e_z ∈ entries s.middle.carrier true := hwv.entry hδw
  have hw_eq : w = insert (ZFSet.pair δ e_z) w₀ := eq_insert_apply_restrict hwv hδw
  have hzw₀_le : (S.iters n).poset.Le (ZFSet.pair d w₀) (ZFSet.pair a u₁) := by
    refine (S.iters n).le_iff.mpr ⟨hd, mem_pool.mpr hw₀v, ha, hu₁, hzx'.2.2.2.2.1, ?_⟩
    have hc := hzx'.2.2.2.2.2.cut hwv.fn (valid_insert_entry_pub hδ hu₁v he).fn (S.iters n).ord
    rw [restrict_insert_eq hu₁v] at hc
    exact (pairExtends_congr_lt hlt_n hu₁v).mp hc
  have hpt_z : PairTest (books' n) δ d w₀ e_z e := by
    have h := hzx'.2.2.2.2.2.2 δ (mem_dom.mpr ⟨e, ZFSet.mem_insert _ _⟩)
    rw [apply_eq_of_mem (valid_insert_entry_pub hδ hu₁v he).fn (ZFSet.mem_insert _ _)] at h
    exact h
  have hpt_nk : PairTest (books' (n + k)) δ (apply (padRightEmbedLift s c n k).fn d) w₀ e_z e :=
    hmono_new n k d hd w₀ e_z e hpt_z
  obtain ⟨q₀, hq₀, hq₀1, hq₀2⟩ := hred₀ (ZFSet.pair d w₀)
    (ZFSet.pair_mem_prod.mpr ⟨hd, mem_pool.mpr hw₀v⟩) hzw₀_le
  rw [PairIter.apply_padGraph (S.iters n) (S.iters (n + k)) (padRightEmbedLift s c n k)
    hd (mem_pool.mpr hw₀v)] at hq₀1
  obtain ⟨b', hb', u', hu', rfl⟩ := ZFSet.mem_prod.mp hq₀
  have hu'v := mem_pool.mp hu'
  have hq1' := (S.iters (n + k)).le_iff.mp hq₀1
  have hq2' := (S.iters (n + k)).le_iff.mp hq₀2
  have hpd_mem := apply_mem_codomain (padRightEmbedLift s c n k).isFunc hd
  let v' := insert (ZFSet.pair δ e_z) u'
  have hv'_mem : v' ∈ s.base.pool (insert δ δ) :=
    mem_pool.mpr (valid_insert_entry_pub hδ hu'v he_z)
  rw [PairIter.apply_padGraph (iters' n) (iters' (n + k)) (padRightEmbedLift s c n k) hd hw]
  refine ⟨ZFSet.pair b' v', ZFSet.pair_mem_prod.mpr ⟨hb', hv'_mem⟩, ?_, ?_⟩
  · refine (iters' (n + k)).le_iff.mpr ⟨hb', hv'_mem, hpd_mem, hw, hq1'.2.2.2.2.1, ?_⟩
    rw [hw_eq]
    exact pairExtends_insert (iters' (n + k)) hu'v hw₀v he_z he_z
      ((pairExtends_congr_lt hlt_nk hw₀v).mpr hq1'.2.2.2.2.2)
      (((iters' (n + k)).laws δ (ZFSet.mem_insert δ δ)).refl hb' hu'v he_z)
  · refine (iters' (n + k)).le_iff.mpr ⟨hb', hv'_mem, hb, hv, hq2'.2.2.2.2.1, ?_⟩
    rw [hv_eq]
    exact pairExtends_insert (iters' (n + k)) hu'v huv he_z he
      ((pairExtends_congr_lt hlt_nk huv).mpr hq2'.2.2.2.2.2)
      (((iters' (n + k)).laws δ (ZFSet.mem_insert δ δ)).mono hq1'.2.2.2.2.1 hu'v hw₀v
        ((pairExtends_congr_lt hlt_nk hw₀v).mpr hq1'.2.2.2.2.2) he_z he hpt_nk)

set_option linter.longDeclaration false in
/-- Streamlined successor transition for `PairStageData`: automatically
discharges `incompat_pres`, `reduction_pres`, and `answers` (using
`incompat_push`, `reduction_push_of_mono`, and `PairIter.answers_succ`). -/
@[nolint defsWithUnderscore]
def push_row_auto (S : PairStageData s c δ)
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
    (hanswers_top : ∀ n, ∀ m, ∀ J : PairIter s.base (extraZeroLift s c n) (books' n) m,
      m ⊆ δ → PairIter.Answers J ((iters' n).stage δ (ZFSet.mem_insert _ _))) :
    PairStageData s c (insert δ δ) :=
  S.push_row hδ books' iters' hres hbooks_earlier' hcccs' hmix_new hcompat_new hmono_new
    (reduction_push_of_mono S hδ books' iters' hres hmono_new) hanswers_top

end PairStageData

end TopologyByExample.Forcing.CaptureWideModels
