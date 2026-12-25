/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.RemapStageData
public import TopologyByExample.Forcing.CaptureWideModels.WideStageStepDecide

/-!
# Generic successor push on `RemapStageData`

Packages the universal successor-step transition
`RemapStageData s c P_tag δ → RemapStageData s c P_tag (insert δ δ)`
for any coordinate kind `kd : CoordKind` (`tree = 0`, `fan = 1`, `borel = 2`)
by combining:

- `incompat_push_remap` (`RemapSucc.lean`),
- `reduction_of_predense_max_antichain` (`WideStageRemap.lean`),
- `PairIter.answers_succ_of_decide` (`WideStageStepDecide.lean`),
- prefix `books_earlier` / `hbook_δ` invariance.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CaptureVertices CapturePatterns CaptureWide
open CaptureIteration CaptureIteration.Plan CaptureTheta TagPartition

variable {s : WideSource.{u}} {c : Construction s.ground.carrier}
  {P_tag : TagPartition s.middle} {δ : ZFSet.{u}}

namespace RemapStageData

/-- Extending `kinds` by `δ ↦ kd.toZF` preserves membership in `M.carrier`. -/
theorem insert_kind_mem {M : CTM.{u}} {kinds δ : ZFSet.{u}}
    (hkm : kinds ∈ M.carrier) (hδM : δ ∈ M.carrier) (kd : CoordKind) :
    insert (ZFSet.pair δ kd.toZF) (restrict kinds δ) ∈ M.carrier := by
  have hkM : kd.toZF ∈ M.carrier := by
    cases kd <;> exact TransitiveModel.trans omega_mem (zfNat_mem_omega _)
  exact insert_mem (pair_mem hδM hkM) (restrict_mem hkm hδM)

/-- Evaluating `insert (pair δ kd.toZF) (restrict kinds δ)` at `δ` yields `kd.toZF`. -/
theorem apply_insert_kind_self {kinds δ : ZFSet.{u}} (hfn : IsFunction kinds) (kd : CoordKind) :
    apply (insert (ZFSet.pair δ kd.toZF) (restrict kinds δ)) δ = kd.toZF := by
  have hfn' : IsFunction (insert (ZFSet.pair δ kd.toZF) (restrict kinds δ)) := by
    refine ⟨fun z hz ↦ (ZFSet.mem_insert_iff.mp hz).elim
        (fun h ↦ ⟨δ, kd.toZF, h⟩) (fun h ↦ hfn.1 z (mem_restrict.mp h).1),
      fun x y₁ y₂ h1 h2 ↦ ?_⟩
    rcases ZFSet.mem_insert_iff.mp h1 with h1 | h1 <;>
    rcases ZFSet.mem_insert_iff.mp h2 with h2 | h2
    · exact (ZFSet.pair_inj.mp (h1.trans h2.symm)).2
    · exact (ZFSet.mem_irrefl δ ((ZFSet.pair_inj.mp h1).1 ▸ (pair_mem_restrict.mp h2).2)).elim
    · exact (ZFSet.mem_irrefl δ ((ZFSet.pair_inj.mp h2).1 ▸ (pair_mem_restrict.mp h1).2)).elim
    · exact hfn.2 x y₁ y₂ (mem_restrict.mp h1).1 (mem_restrict.mp h2).1
  exact apply_eq_of_mem hfn' (ZFSet.mem_insert _ _)

/-- Evaluating `insert (pair δ kd.toZF) (restrict kinds δ)` below `δ` agrees with `kinds`. -/
theorem apply_insert_kind_lt {kinds δ j : ZFSet.{u}} (hfn : IsFunction kinds)
    (hjδ : j ∈ δ) (kd : CoordKind) :
    apply (insert (ZFSet.pair δ kd.toZF) (restrict kinds δ)) j = apply kinds j := by
  have hfn' : IsFunction (insert (ZFSet.pair δ kd.toZF) (restrict kinds δ)) := by
    refine ⟨fun z hz ↦ (ZFSet.mem_insert_iff.mp hz).elim
        (fun h ↦ ⟨δ, kd.toZF, h⟩) (fun h ↦ hfn.1 z (mem_restrict.mp h).1),
      fun x y₁ y₂ h1 h2 ↦ ?_⟩
    rcases ZFSet.mem_insert_iff.mp h1 with h1 | h1 <;>
    rcases ZFSet.mem_insert_iff.mp h2 with h2 | h2
    · exact (ZFSet.pair_inj.mp (h1.trans h2.symm)).2
    · exact (ZFSet.mem_irrefl δ ((ZFSet.pair_inj.mp h1).1 ▸ (pair_mem_restrict.mp h2).2)).elim
    · exact (ZFSet.mem_irrefl δ ((ZFSet.pair_inj.mp h2).1 ▸ (pair_mem_restrict.mp h1).2)).elim
    · exact hfn.2 x y₁ y₂ (mem_restrict.mp h1).1 (mem_restrict.mp h2).1
  by_cases hjd : j ∈ dom kinds
  · exact apply_eq_of_mem hfn'
      (ZFSet.mem_insert_of_mem _ (pair_mem_restrict.mpr ⟨pair_apply_mem hfn hjd, hjδ⟩))
  · have hjnd : j ∉ dom (insert (ZFSet.pair δ kd.toZF) (restrict kinds δ)) := by
      intro hm; obtain ⟨y, hy⟩ := mem_dom.mp hm
      rcases ZFSet.mem_insert_iff.mp hy with h | h
      · exact ZFSet.mem_irrefl δ ((ZFSet.pair_inj.mp h).1 ▸ hjδ)
      · exact hjd (mem_dom.mpr ⟨y, (mem_restrict.mp h).1⟩)
    exact (ZFSet.ext fun z ↦ ⟨fun hz ↦ by
        obtain ⟨y, hy, _⟩ := ZFSet.mem_sUnion.mp hz
        exact (hjnd (mem_dom.mpr ⟨y, (ZFSet.mem_sep.mp hy).2⟩)).elim,
      fun hz ↦ (ZFSet.notMem_empty z hz).elim⟩).trans
      (ZFSet.ext fun z ↦ ⟨fun hz ↦ (ZFSet.notMem_empty z hz).elim, fun hz ↦ by
        obtain ⟨y, hy, _⟩ := ZFSet.mem_sUnion.mp hz
        exact (hjd (mem_dom.mpr ⟨y, (ZFSet.mem_sep.mp hy).2⟩)).elim⟩)

/-- `remapEntryAt` at `j ∈ δ` agrees between `kinds` and
`insert (pair δ kd.toZF) (restrict kinds δ)`. -/
theorem remapEntryAt_insert_lt {M : CTM.{u}} (P : TagPartition M) {kinds δ j : ZFSet.{u}}
    (hfn : IsFunction kinds) (hjδ : j ∈ δ) (kd : CoordKind) (m : ℕ) (e : ZFSet.{u}) :
    remapEntryAt P (insert (ZFSet.pair δ kd.toZF) (restrict kinds δ)) m j e =
      remapEntryAt P kinds m j e := by
  unfold remapEntryAt
  rw [apply_insert_kind_lt hfn hjδ kd]

/-- `remapCondAt` on `u ∈ C.pool δ` agrees between `kinds` and
`insert (pair δ kd.toZF) (restrict kinds δ)`. -/
theorem remapCondAt_insert_lt {M : CTM.{u}} {C : Plan M.carrier true}
    (P : TagPartition M) {kinds δ u : ZFSet.{u}}
    (hfn : IsFunction kinds) (hu : C.Valid δ u) (kd : CoordKind) (m : ℕ) :
    remapCondAt P (insert (ZFSet.pair δ kd.toZF) (restrict kinds δ)) m u =
      remapCondAt P kinds m u := by
  ext z
  rw [mem_remapCondAt hu.fn, mem_remapCondAt hu.fn]
  refine exists_congr fun j ↦ exists_congr fun e ↦ and_congr_right fun hje ↦ ?_
  rw [remapEntryAt_insert_lt P hfn (hu.bound (mem_dom.mpr ⟨e, hje⟩)) kd m e]

/-- Helper: `remapCondAt` commutes with `insert (pair δ e) u` for `Valid δ u`. -/
theorem remapCondAt_insert_eq {M : CTM.{u}} {C : Plan M.carrier true}
    (P : TagPartition M) {kinds δ u e : ZFSet.{u}}
    (hfn : IsFunction kinds) (hu : C.Valid δ u) (kd : CoordKind) (m : ℕ) :
    remapCondAt P (insert (ZFSet.pair δ kd.toZF) (restrict kinds δ)) m
      (insert (ZFSet.pair δ e) u) =
      insert (ZFSet.pair δ (remapEntryAt P (insert (ZFSet.pair δ kd.toZF)
        (restrict kinds δ)) m δ e))
        (remapCondAt P kinds m u) := by
  let kinds' := insert (ZFSet.pair δ kd.toZF) (restrict kinds δ)
  have hfn_ins : IsFunction (insert (ZFSet.pair δ e) u) := by
    refine ⟨fun z hz ↦ (ZFSet.mem_insert_iff.mp hz).elim
        (fun h ↦ ⟨δ, e, h⟩) (hu.fn.1 z),
      fun x y₁ y₂ h1 h2 ↦ ?_⟩
    rcases ZFSet.mem_insert_iff.mp h1 with h1 | h1 <;>
    rcases ZFSet.mem_insert_iff.mp h2 with h2 | h2
    · exact (ZFSet.pair_inj.mp (h1.trans h2.symm)).2
    · exact (ZFSet.mem_irrefl δ ((ZFSet.pair_inj.mp h1).1 ▸ hu.bound (mem_dom.mpr ⟨y₂, h2⟩))).elim
    · exact (ZFSet.mem_irrefl δ ((ZFSet.pair_inj.mp h2).1 ▸ hu.bound (mem_dom.mpr ⟨y₁, h1⟩))).elim
    · exact hu.fn.2 x y₁ y₂ h1 h2
  ext z
  rw [mem_remapCondAt hfn_ins, ZFSet.mem_insert_iff, mem_remapCondAt hu.fn]
  constructor
  · rintro ⟨j, e', hje', hz⟩
    rcases ZFSet.mem_insert_iff.mp hje' with h | h
    · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
      exact .inl hz
    · exact .inr ⟨j, e', h, by
        rwa [remapEntryAt_insert_lt P hfn (hu.bound (mem_dom.mpr ⟨e', h⟩)) kd m e'] at hz⟩
  · rintro (rfl | ⟨j, e', hje', hz⟩)
    · exact ⟨δ, e, ZFSet.mem_insert _ _, rfl⟩
    · exact ⟨j, e', ZFSet.mem_insert_of_mem _ hje', by
        rwa [remapEntryAt_insert_lt P hfn (hu.bound (mem_dom.mpr ⟨e', hje'⟩)) kd m e']⟩

set_option linter.longDeclaration false in
/-- Universal successor-step transition for `RemapStageData`: extends `S` at
cut `δ` to `insert δ δ` with coordinate kind `kd`, verifying `incompat_pres`,
`reduction_pres` (via `reduction_of_predense_max_antichain`), `answers` (via
`answers_succ_of_decide`), and `books_earlier`. -/
@[nolint defsWithUnderscore]
def push_row_remap (S : RemapStageData s c P_tag δ)
    (hδ : δ ∈ s.base.κ) (hδ0 : δ ∈ s.ground.carrier)
    (hkind_fn : IsFunction S.kinds)
    (kd : CoordKind)
    (books' : ℕ → ZFSet.{u})
    (iters' : ∀ n, PairIter s.base (extraZeroLift s c n) (books' n) (insert δ δ))
    (hres : ∀ n, restrict (books' n) δ = restrict (S.books n) δ)
    (hbook_δ : ∀ n, restrict (S.books n) δ ∈
      (Division.cut (hD := aleph2In_mem) hδ0 (S.iters n).sub |>.earlier s.generic).carrier)
    (hcccs' : ∀ n, HasCCC s.middle.carrier (iters' n).poset)
    (hmix_new : ∀ n, PairMixes ((iters' n).stage δ (ZFSet.mem_insert _ _)))
    (hpt_dom_new : ∀ n, ∀ a ∈ (extraZeroLift s c n).P, ∀ u ∈ s.base.pool δ, ∀ e e',
      PairTest (books' n) δ a u e e' →
        e ∈ entries s.middle.carrier true ∧ e' ∈ entries s.middle.carrier true)
    (hmono_new : ∀ n k, ∀ a ∈ (extraZeroLift s c n).P, ∀ u ∈ s.base.pool δ,
      ∀ e ∈ entries s.middle.carrier true, ∀ e' ∈ entries s.middle.carrier true,
      PairTest (books' n) δ a u e e' →
      PairTest (books' (n + (k + 1))) δ
        (apply (padRightEmbedLift s c n (k + 1)).fn a)
        (remapCondAt P_tag S.kinds (n + 1) u)
        (remapEntryAt P_tag (insert (ZFSet.pair δ kd.toZF) (restrict S.kinds δ)) (n + 1) δ e)
        (remapEntryAt P_tag (insert (ZFSet.pair δ kd.toZF) (restrict S.kinds δ)) (n + 1) δ e'))
    (hcompat_new : ∀ n k, ∀ a ∈ (extraZeroLift s c n).P, ∀ u ∈ s.base.pool δ,
      ∀ b ∈ (extraZeroLift s c n).P, ∀ v ∈ s.base.pool δ,
      ∀ e₁ ∈ entries s.middle.carrier true, ∀ e₂ ∈ entries s.middle.carrier true,
      ∀ c₁ ∈ (extraZeroLift s c (n + (k + 1))).P, ∀ w₁ ∈ s.base.pool δ, ∀ e_w,
        (S.iters (n + (k + 1))).poset.Le (ZFSet.pair c₁ w₁)
          (ZFSet.pair (apply (padRightEmbedLift s c n (k + 1)).fn a)
            (remapCondAt P_tag S.kinds (n + 1) u)) →
        (S.iters (n + (k + 1))).poset.Le (ZFSet.pair c₁ w₁)
          (ZFSet.pair (apply (padRightEmbedLift s c n (k + 1)).fn b)
            (remapCondAt P_tag S.kinds (n + 1) v)) →
        PairTest (books' (n + (k + 1))) δ c₁ w₁ e_w
          (remapEntryAt P_tag (insert (ZFSet.pair δ kd.toZF) (restrict S.kinds δ)) (n + 1) δ e₁) →
        PairTest (books' (n + (k + 1))) δ c₁ w₁ e_w
          (remapEntryAt P_tag (insert (ZFSet.pair δ kd.toZF) (restrict S.kinds δ)) (n + 1) δ e₂) →
        ∃ c₀ ∈ (extraZeroLift s c n).P, ∃ w₀ ∈ s.base.pool δ,
          ∃ e₃ ∈ entries s.middle.carrier true,
          (S.iters n).poset.Le (ZFSet.pair c₀ w₀) (ZFSet.pair a u) ∧
          (S.iters n).poset.Le (ZFSet.pair c₀ w₀) (ZFSet.pair b v) ∧
          PairTest (books' n) δ c₀ w₀ e₃ e₁ ∧
          PairTest (books' n) δ c₀ w₀ e₃ e₂)
    (hpred_new : ∀ n k, ∀ 𝒜 ∈ s.middle.carrier, (iters' n).poset.IsAntichain 𝒜 →
      (∀ x ∈ (iters' n).poset.P, ∃ d ∈ 𝒜, (iters' n).poset.Compat x d) →
      ∀ y ∈ (iters' (n + (k + 1))).poset.P, ∃ d ∈ 𝒜,
        (iters' (n + (k + 1))).poset.Compat
          (apply (remapGraph P_tag (insert (ZFSet.pair δ kd.toZF) (restrict S.kinds δ)) (n + 1)
            (iters' n) (iters' (n + (k + 1))) (padRightEmbedLift s c n (k + 1)).fn) d) y)
    (hanswers_top : ∀ n, ∀ m, ∀ J : PairIter s.base (extraZeroLift s c n) (books' n) m,
      m ⊆ δ → PairIter.Answers J ((iters' n).stage δ (ZFSet.mem_insert _ _))) :
    RemapStageData s c P_tag (insert δ δ) := by
  let kinds' := insert (ZFSet.pair δ kd.toZF) (restrict S.kinds δ)
  have hδM : δ ∈ s.middle.carrier := TransitiveModel.trans s.base.sys.coords hδ
  have hk'm : kinds' ∈ s.middle.carrier := insert_kind_mem S.kinds_mem hδM kd
  have hbooks_earlier' : ∀ n, ∀ j, ∀ _hj : j ∈ insert δ δ, ∀ hj₀ : j ∈ s.ground.carrier,
      restrict (books' n) j ∈
        (Division.cut (hD := aleph2In_mem) hj₀
          (fun _ h ↦ (iters' n).sub ((iters' n).ord.isTransitive j ‹j ∈ insert δ δ› h))
          |>.earlier s.generic).carrier := by
    intro n j hj hj₀
    rcases ZFSet.mem_insert_iff.mp hj with rfl | hjδ
    · rw [hres n]; exact hbook_δ n
    · have hreq : restrict (books' n) j = restrict (S.books n) j := by
        refine ZFSet.ext fun z ↦ ⟨fun hz ↦ ?_, fun hz ↦ ?_⟩
        · obtain ⟨hz1, l, hl, v, heq⟩ := mem_restrict.mp hz
          have h1 : z ∈ restrict (books' n) δ :=
            mem_restrict.mpr ⟨hz1, l, (S.iters n).ord.isTransitive j hjδ hl, v, heq⟩
          rw [hres n] at h1
          exact mem_restrict.mpr ⟨(mem_restrict.mp h1).1, l, hl, v, heq⟩
        · obtain ⟨hz1, l, hl, v, heq⟩ := mem_restrict.mp hz
          have h1 : z ∈ restrict (S.books n) δ :=
            mem_restrict.mpr ⟨hz1, l, (S.iters n).ord.isTransitive j hjδ hl, v, heq⟩
          rw [← hres n] at h1
          exact mem_restrict.mpr ⟨(mem_restrict.mp h1).1, l, hl, v, heq⟩
      rw [hreq]; exact S.books_earlier n j hjδ hj₀
  have hlt_eq : ∀ n, ∀ l ∈ δ, apply (books' n) l = apply (S.books n) l := fun n l hl ↦ by
    have hm := pair_apply_mem (S.iters n).fn ((S.iters n).domain hl)
    have h2' : ZFSet.pair l (apply (S.books n) l) ∈ restrict (books' n) δ := by
      rw [hres n]; exact pair_mem_restrict.mpr ⟨hm, hl⟩
    exact apply_eq_of_mem (iters' n).fn (mem_restrict.mp h2').1
  have hmix' : ∀ n, PairMixing (iters' n) := fun n j hj ↦ by
    rcases ZFSet.mem_insert_iff.mp hj with rfl | hjδ
    · exact hmix_new n
    · have h0 := S.mix n j hjδ
      intro idx hidx A hA hnum huniq
      have hpos_eq : ((iters' n).stage j hj).poset = ((S.iters n).stage j hjδ).poset := by
        have hle_eq : ((iters' n).stage j hj).poset.le =
            ((S.iters n).stage j hjδ).poset.le := by
          refine ZFSet.ext fun z ↦ ?_
          change z ∈ ((iters' n).stage j hj).rel ↔ z ∈ ((S.iters n).stage j hjδ).rel
          unfold PairIter.rel; simp only [ZFSet.mem_pairSep]
          refine exists_congr fun _ ↦ and_congr_right fun _ ↦
            exists_congr fun _ ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦
            exists_congr fun _ ↦ and_congr_right fun _ ↦
            exists_congr fun _ ↦ and_congr_right fun _ ↦
            exists_congr fun _ ↦ and_congr_right fun _ ↦
            exists_congr fun _ ↦ and_congr_right fun hv ↦ and_congr_right fun _ ↦
            and_congr_right fun _ ↦ and_congr_right fun _ ↦
              pairExtends_congr_lt
                (fun l hl ↦ hlt_eq n l ((S.iters n).ord.isTransitive j hjδ hl)) (mem_pool.mp hv)
        have hP : ((iters' n).stage j hj).poset.P = ((S.iters n).stage j hjδ).poset.P := rfl
        have h1 : ((iters' n).stage j hj).poset.one =
            ((S.iters n).stage j hjδ).poset.one := rfl
        cases a : ((iters' n).stage j hj).poset
        cases b : ((S.iters n).stage j hjδ).poset
        rw [a, b] at hP hle_eq h1; cases hP; cases hle_eq; cases h1; rfl
      obtain ⟨ξ, hξ, h⟩ := h0 idx hidx A hA hnum fun a ha u hu b hb v hv hcomp ↦
        huniq a ha u hu b hb v hv (by rwa [hpos_eq])
      refine ⟨ξ, hξ, fun a ha u hu e he hAU ↦ ?_⟩
      rw [PairTest, PairTest, hlt_eq n j hjδ]
      exact h a ha u hu e he hAU
  have hpt_dom' : ∀ n, ∀ j ∈ insert δ δ, ∀ a ∈ (extraZeroLift s c n).P,
      ∀ u ∈ s.base.pool j, ∀ e e', PairTest (books' n) j a u e e' →
        e ∈ entries s.middle.carrier true ∧ e' ∈ entries s.middle.carrier true := by
    intro n j hj a ha u hu e e' hpt
    rcases ZFSet.mem_insert_iff.mp hj with rfl | hjδ
    · exact hpt_dom_new n a ha u hu e e' hpt
    · rw [PairTest, hlt_eq n j hjδ] at hpt
      exact S.pt_dom n j hjδ a ha u hu e e' hpt
  have hmono' : ∀ n k, ∀ j ∈ insert δ δ, ∀ a ∈ (extraZeroLift s c n).P,
      ∀ u ∈ s.base.pool j, ∀ e ∈ entries s.middle.carrier true,
      ∀ e' ∈ entries s.middle.carrier true,
      PairTest (books' n) j a u e e' →
      PairTest (books' (n + (k + 1))) j
        (apply (padRightEmbedLift s c n (k + 1)).fn a)
        (remapCondAt P_tag kinds' (n + 1) u)
        (remapEntryAt P_tag kinds' (n + 1) j e)
        (remapEntryAt P_tag kinds' (n + 1) j e') := by
    intro n k j hj a ha u hu e he e' he' hpt
    rcases ZFSet.mem_insert_iff.mp hj with rfl | hjδ
    · rw [remapCondAt_insert_lt P_tag hkind_fn (mem_pool.mp hu) kd (n + 1)]
      exact hmono_new n k a ha u hu e he e' he' hpt
    · rw [PairTest, hlt_eq n j hjδ] at hpt
      rw [PairTest, hlt_eq (n + (k + 1)) j hjδ,
          remapCondAt_insert_lt P_tag hkind_fn
            ((mem_pool.mp hu).mono ((S.iters n).ord.isTransitive j hjδ)) kd (n + 1),
          remapEntryAt_insert_lt P_tag hkind_fn hjδ kd (n + 1) e,
          remapEntryAt_insert_lt P_tag hkind_fn hjδ kd (n + 1) e']
      exact S.test_mono n k j hjδ a ha u hu e he e' he' hpt
  exact
    { kinds := kinds'
      kinds_mem := hk'm
      books := books'
      iters := iters'
      books_earlier := hbooks_earlier'
      cccs := hcccs'
      mix := hmix'
      pt_dom := hpt_dom'
      test_mono := hmono'
      incompat_pres := fun n k ↦
        incompat_push_remap P_tag hk'm (n + 1) (padRightEmbedLift s c n (k + 1))
          (S.iters n) (S.iters (n + (k + 1))) (iters' n) (iters' (n + (k + 1)))
          (hres n) (hres (n + (k + 1)))
          (fun x hx y hy hnc hcomp ↦ by
            have hrem_eq : ∀ {p : ZFSet.{u}}, p ∈ (S.iters n).poset.P →
                apply (remapGraph P_tag kinds' (n + 1) (S.iters n) (S.iters (n + (k + 1)))
                  (padRightEmbedLift s c n (k + 1)).fn) p =
                apply (remapGraph P_tag S.kinds (n + 1) (S.iters n) (S.iters (n + (k + 1)))
                  (padRightEmbedLift s c n (k + 1)).fn) p := fun {p} hp ↦ by
              obtain ⟨a, ha, u, hu, rfl⟩ := ZFSet.mem_prod.mp hp
              rw [apply_remapGraph P_tag hk'm (n + 1) _ _ _ ha hu,
                  apply_remapGraph P_tag S.kinds_mem (n + 1) _ _ _ ha hu,
                  remapCondAt_insert_lt P_tag hkind_fn (mem_pool.mp hu) kd (n + 1)]
            rw [hrem_eq hx, hrem_eq hy] at hcomp
            exact S.incompat_pres n k x hx y hy hnc hcomp)
          (fun a ha u hu b hb v hv e₁ he₁ e₂ he₂ c₁ hc₁ w₁ hw₁ e_w h1 h2 ht1 ht2 ↦ by
            rw [remapCondAt_insert_lt P_tag hkind_fn (mem_pool.mp hu) kd (n + 1)] at h1
            rw [remapCondAt_insert_lt P_tag hkind_fn (mem_pool.mp hv) kd (n + 1)] at h2
            exact hcompat_new n k a ha u hu b hb v hv e₁ he₁ e₂ he₂ c₁ hc₁ w₁ hw₁ e_w h1 h2 ht1 ht2)
      reduction_pres := fun n k ↦
        reduction_of_predense_max_antichain
          (remapGraph_mem P_tag hk'm (n + 1) (iters' n) (iters' (n + (k + 1)))
            (padRightEmbedLift s c n (k + 1)))
          (hpred_new n k)
      answers := fun n j hj m J hmj ↦ by
        rcases ZFSet.mem_insert_iff.mp hj with hjeq | hjδ
        · have hjδ_eq : j = δ := hjeq
          subst hjδ_eq
          exact hanswers_top n m J hmj
        · have hsub : ∀ l ∈ j, apply (books' n) l = apply (S.books n) l :=
            fun l hl ↦ hlt_eq n l ((S.iters n).ord.isTransitive j hjδ hl)
          let J₀ : PairIter s.base (extraZeroLift s c n) (S.books n) m :=
            ⟨J.mem, J.ord, J.sub, (S.iters n).book, (S.iters n).fn,
              fun l hl ↦ (S.iters n).domain ((S.iters n).ord.isTransitive j hjδ (hmj hl)),
              fun l hl ↦ (S.iters n).laws l ((S.iters n).ord.isTransitive j hjδ (hmj hl))⟩
          have h := S.answers n j hjδ m J₀ hmj
          have hpos_j : ((iters' n).stage j hj).poset = ((S.iters n).stage j hjδ).poset := by
            have hle_eq : ((iters' n).stage j hj).poset.le =
                ((S.iters n).stage j hjδ).poset.le := by
              refine ZFSet.ext fun z ↦ ?_
              change z ∈ ((iters' n).stage j hj).rel ↔ z ∈ ((S.iters n).stage j hjδ).rel
              unfold PairIter.rel; simp only [ZFSet.mem_pairSep]
              refine exists_congr fun _ ↦ and_congr_right fun _ ↦
                exists_congr fun _ ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦
                exists_congr fun _ ↦ and_congr_right fun _ ↦
                exists_congr fun _ ↦ and_congr_right fun _ ↦
                exists_congr fun _ ↦ and_congr_right fun _ ↦
                exists_congr fun _ ↦ and_congr_right fun hv ↦ and_congr_right fun _ ↦
                and_congr_right fun _ ↦ and_congr_right fun _ ↦
                  pairExtends_congr_lt hsub (mem_pool.mp hv)
            have hP : ((iters' n).stage j hj).poset.P = ((S.iters n).stage j hjδ).poset.P := rfl
            have h1 : ((iters' n).stage j hj).poset.one =
                ((S.iters n).stage j hjδ).poset.one := rfl
            cases a : ((iters' n).stage j hj).poset
            cases b : ((S.iters n).stage j hjδ).poset
            rw [a, b] at hP hle_eq h1; cases hP; cases hle_eq; cases h1; rfl
          have hJ_eq : J.poset = J₀.poset := by
            have hle_eq : J.poset.le = J₀.poset.le := by
              refine ZFSet.ext fun z ↦ ?_
              change z ∈ J.rel ↔ z ∈ J₀.rel
              unfold PairIter.rel; simp only [ZFSet.mem_pairSep]
              refine exists_congr fun _ ↦ and_congr_right fun _ ↦
                exists_congr fun _ ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦
                exists_congr fun _ ↦ and_congr_right fun _ ↦
                exists_congr fun _ ↦ and_congr_right fun _ ↦
                exists_congr fun _ ↦ and_congr_right fun _ ↦
                exists_congr fun _ ↦ and_congr_right fun hv ↦ and_congr_right fun _ ↦
                and_congr_right fun _ ↦ and_congr_right fun _ ↦
                  pairExtends_congr_lt (fun l hl ↦ hsub l (hmj hl)) (mem_pool.mp hv)
            have hP : J.poset.P = J₀.poset.P := rfl
            have h1 : J.poset.one = J₀.poset.one := rfl
            cases a : J.poset; cases b : J₀.poset
            rw [a, b] at hP hle_eq h1; cases hP; cases hle_eq; cases h1; rfl
          have haug_j : ((iters' n).stage j hj).augmented =
              ((S.iters n).stage j hjδ).augmented := by
            unfold PairIter.augmented; rw [hpos_j]
          intro s' hs' G hG T E t hT ht hE
          have hr := h hs' (hJ_eq ▸ hG) hT ht (haug_j ▸ hE)
          have hcw : ∀ {E' : ZFSet.{u}},
              PairIter.Witness ((S.iters n).stage j hjδ) m G s' E' t →
              PairIter.Witness ((iters' n).stage j hj) m G s' E' t := by
            rintro E' ⟨a, ha, u, hu, hgu, hm', w, hw, hws, hf⟩
            exact ⟨a, ha, u, hu, hgu, hm', w, hw, hws, by rwa [haug_j]⟩
          exact hr.imp hcw fun hn ↦ haug_j ▸ hcw hn }

end RemapStageData

end TopologyByExample.Forcing.CaptureWideModels
