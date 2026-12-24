/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.RemapPredense
public import TopologyByExample.Forcing.CaptureWideModels.RemapFibers
public import TopologyByExample.Forcing.CaptureWideModels.WideStageTree
public import TopologyByExample.Forcing.CaptureWideModels.WideStageTreeCompat
public import TopologyByExample.Forcing.CaptureWideModels.WideStageReflect

/-!
# Case 1 Souslin-tree (`S`) successor step on `RemapStageData`

Packages the complete Case 1 `S` successor transition
`RemapStageData s c P_tag δ → RemapStageData s c P_tag (insert δ δ)`
(with `kd := .tree`, so `remapEntryAt` fixes `δ` verbatim!):

1. `RemapStageData.branch_mono_remap`: forward monotonicity of
   `CaptureBranch.Table` comparison rows along `S.emb n (k + 1)`.
2. `RemapStageData.branch_compat_meet_remap`: inter-guide compatibility
   absoluteness via `CaptureBranch.inter_mem`, `Table.entry`, and
   `Table.row_truth`.
3. `RemapStageData.branch_predense_remap`: maximal-antichain predensity via
   `predense_push_remap_of_fiber`, `predense_stays_predense_of_max_antichain`,
   and `tree_max_antichain_stays_max`.
4. `RemapStageData.push_tree_remap`: full Case 1 `S` successor transition.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CaptureVertices CapturePatterns CaptureEvents CaptureStart
open CaptureIteration CaptureIteration.Plan CaptureTheta CaptureBranch CaptureWide
open TagPartition

variable {s : WideSource.{u}} {c : Construction s.ground.carrier}
  {P_tag : TagPartition s.middle} {δ : ZFSet.{u}}

namespace RemapStageData

/-- Helper: `S.emb n (k + 1)` sends `(a, u)` to `(pad a, remapCondAt P_tag S.kinds (n + 1) u)`. -/
private theorem apply_emb_succ_pair (S : RemapStageData s c P_tag δ) (n k : ℕ)
    {a u : ZFSet.{u}} (ha : a ∈ (extraZeroLift s c n).P) (hu : u ∈ s.base.pool δ) :
    apply (S.emb n (k + 1)).fn (ZFSet.pair a u) =
      ZFSet.pair (apply (padRightEmbedLift s c n (k + 1)).fn a)
        (remapCondAt P_tag S.kinds (n + 1) u) := by
  rw [S.apply_emb_succ n k (ZFSet.pair_mem_prod.mpr ⟨ha, hu⟩)]
  exact apply_remapGraph P_tag S.kinds_mem (n + 1) (S.iters n) (S.iters (n + (k + 1)))
    (padRightEmbedLift s c n (k + 1)) ha hu

/-- Helper: `def_normElem_eq` inside `s.middle.carrier`. -/
private theorem def_normElem_rst (one : ZFSet.{u}) (hone : one ∈ s.middle.carrier) :
    Definable2 s.middle.carrier fun x p ↦ x = normElem one p := by
  have _ : (∅ : ZFSet.{u}) ∈ s.middle.carrier := empty_mem _
  have hsing : Definable2 s.middle.carrier fun x p ↦
      ∀ z ∈ s.middle.carrier, z ∈ x ↔ z = p := by zfdef
  have hd : Definable2 s.middle.carrier fun x p ↦
      (p = one ∧ x = ∅) ∨ (p ≠ one ∧ ∀ z ∈ s.middle.carrier, z ∈ x ↔ z = p) := by
    zfdef [hsing]
  exact hd.of_iff fun ρ hρ ↦ by
    have hs_iff : (∀ z ∈ s.middle.carrier, z ∈ ρ 0 ↔ z = ρ 1) ↔ ρ 0 = {ρ 1} := by
      constructor
      · intro h; refine ZFSet.ext fun z ↦ ?_
        by_cases hz : z ∈ s.middle.carrier
        · rw [ZFSet.mem_singleton]; exact h z hz
        · exact ⟨fun hm ↦ (hz (TransitiveModel.trans (hρ 0) hm)).elim,
            fun hm ↦ (hz ((ZFSet.mem_singleton.mp hm) ▸ hρ 1)).elim⟩
      · intro he z _; rw [he, ZFSet.mem_singleton]
    change (_ ∨ _) ↔ ρ 0 = normElem one (ρ 1)
    unfold normElem
    by_cases h1 : ρ 1 = one
    · simp [h1]
    · simp [h1, hs_iff]

/-- Helper: generic `CaptureBranch.Table` row monotonicity along `S.emb n (k + 1)`. -/
theorem branch_mono_remap (S : RemapStageData s c P_tag δ) (U X : ℕ → ZFSet.{u})
    (H : ∀ n, CaptureBranch.Table (normPoset (S.iters n).poset) (U n) (X n))
    (hval : ∀ n k, ∀ G, ∀ _hG : IsGeneric (S.iters (n + (k + 1))).poset G,
      ∀ e ∈ entries s.middle.carrier true,
        val (normFilter (S.iters (n + (k + 1))).poset G) (apply (X (n + (k + 1))) e) =
        val (normFilter (S.iters n).poset ((S.emb n (k + 1)).preimage G)) (apply (X n) e))
    (n k : ℕ) :
    ∀ a ∈ (extraZeroLift s c n).P, ∀ u ∈ s.base.pool δ,
      ∀ e ∈ entries s.middle.carrier true, ∀ e' ∈ entries s.middle.carrier true,
      ZFSet.pair (normElem (S.iters n).poset.one (ZFSet.pair a u)) (ZFSet.pair e e') ∈
        row s.middle.carrier (normPoset (S.iters n).poset).P
          (normPoset (S.iters n).poset).le (X n) true →
      ZFSet.pair (normElem (S.iters (n + (k + 1))).poset.one
          (ZFSet.pair (apply (padRightEmbedLift s c n (k + 1)).fn a)
            (remapCondAt P_tag S.kinds (n + 1) u))) (ZFSet.pair e e') ∈
        row s.middle.carrier (normPoset (S.iters (n + (k + 1))).poset).P
          (normPoset (S.iters (n + (k + 1))).poset).le (X (n + (k + 1))) true := by
  intro a ha u hu e he e' he' hr
  have hp : ZFSet.pair a u ∈ (S.iters n).poset.P := ZFSet.pair_mem_prod.mpr ⟨ha, hu⟩
  have hpp : ZFSet.pair (apply (padRightEmbedLift s c n (k + 1)).fn a)
      (remapCondAt P_tag S.kinds (n + 1) u) ∈ (S.iters (n + (k + 1))).poset.P :=
    ZFSet.pair_mem_prod.mpr ⟨apply_mem_codomain (padRightEmbedLift s c n (k + 1)).isFunc ha,
      mem_pool.mpr (valid_remapCondAt P_tag S.kinds_mem (n + 1) (mem_pool.mp hu) (S.iters n).mem)⟩
  have hnp : normElem (S.iters n).poset.one (ZFSet.pair a u) ∈
      (normPoset (S.iters n).poset).P :=
    mem_normDom.mpr ⟨ZFSet.pair a u, ZFSet.pair_mem_prod.mpr ⟨ha, hu⟩, rfl⟩
  have hnpp := mem_normDom (P := (S.iters (n + (k + 1))).poset) |>.mpr ⟨_, hpp, rfl⟩
  refine ((H (n + (k + 1))).row_iff hnpp he he').mpr fun G' hG' hmem ↦ ?_
  let G := unnormFilter (S.iters (n + (k + 1))).poset G'
  have hG := unnormFilter_generic hG'
  have hG'_eq := normFilter_unnormFilter hG'
  have hemb_in : apply (S.emb n (k + 1)).fn (ZFSet.pair a u) ∈ G := by
    rw [S.apply_emb_succ_pair n k ha hu]; exact ⟨hpp, hmem⟩
  have hG₀' := normFilter_generic ((S.emb n (k + 1)).preimage_isGeneric hG)
  have hsub := ((H n).row_iff hnp he he').mp hr _ hG₀' ⟨ZFSet.pair a u, ⟨hp, hemb_in⟩, rfl⟩
  rw [← hG'_eq, hval n k G hG e he, hval n k G hG e' he']
  exact hsub

set_option linter.longDeclaration false in
/-- Inter-guide compatibility absoluteness for `CaptureBranch.Table` along
`S.emb n (k + 1)`. -/
theorem branch_compat_meet_remap (S : RemapStageData s c P_tag δ) (U X : ℕ → ZFSet.{u})
    (H : ∀ n, CaptureBranch.Table (normPoset (S.iters n).poset) (U n) (X n))
    (hval : ∀ n k, ∀ G, ∀ _hG : IsGeneric (S.iters (n + (k + 1))).poset G,
      ∀ e ∈ entries s.middle.carrier true,
        val (normFilter (S.iters (n + (k + 1))).poset G) (apply (X (n + (k + 1))) e) =
        val (normFilter (S.iters n).poset ((S.emb n (k + 1)).preimage G)) (apply (X n) e))
    (n k : ℕ) :
    ∀ a ∈ (extraZeroLift s c n).P, ∀ u ∈ s.base.pool δ,
      ∀ b ∈ (extraZeroLift s c n).P, ∀ v ∈ s.base.pool δ,
      ∀ e₁ ∈ entries s.middle.carrier true, ∀ e₂ ∈ entries s.middle.carrier true,
      ∀ c₁ ∈ (extraZeroLift s c (n + (k + 1))).P, ∀ w₁ ∈ s.base.pool δ, ∀ e_w,
        (S.iters (n + (k + 1))).poset.Le (ZFSet.pair c₁ w₁)
          (ZFSet.pair (apply (padRightEmbedLift s c n (k + 1)).fn a)
            (remapCondAt P_tag S.kinds (n + 1) u)) →
        (S.iters (n + (k + 1))).poset.Le (ZFSet.pair c₁ w₁)
          (ZFSet.pair (apply (padRightEmbedLift s c n (k + 1)).fn b)
            (remapCondAt P_tag S.kinds (n + 1) v)) →
        ZFSet.pair (normElem (S.iters (n + (k + 1))).poset.one (ZFSet.pair c₁ w₁))
          (ZFSet.pair e_w e₁) ∈
          row s.middle.carrier (normPoset (S.iters (n + (k + 1))).poset).P
            (normPoset (S.iters (n + (k + 1))).poset).le (X (n + (k + 1))) true →
        ZFSet.pair (normElem (S.iters (n + (k + 1))).poset.one (ZFSet.pair c₁ w₁))
          (ZFSet.pair e_w e₂) ∈
          row s.middle.carrier (normPoset (S.iters (n + (k + 1))).poset).P
            (normPoset (S.iters (n + (k + 1))).poset).le (X (n + (k + 1))) true →
        ∃ c₀ ∈ (extraZeroLift s c n).P, ∃ w₀ ∈ s.base.pool δ,
          ∃ e₃ ∈ entries s.middle.carrier true,
          (S.iters n).poset.Le (ZFSet.pair c₀ w₀) (ZFSet.pair a u) ∧
          (S.iters n).poset.Le (ZFSet.pair c₀ w₀) (ZFSet.pair b v) ∧
          ZFSet.pair (normElem (S.iters n).poset.one (ZFSet.pair c₀ w₀))
            (ZFSet.pair e₃ e₁) ∈
            row s.middle.carrier (normPoset (S.iters n).poset).P
              (normPoset (S.iters n).poset).le (X n) true ∧
          ZFSet.pair (normElem (S.iters n).poset.one (ZFSet.pair c₀ w₀))
            (ZFSet.pair e₃ e₂) ∈
            row s.middle.carrier (normPoset (S.iters n).poset).P
              (normPoset (S.iters n).poset).le (X n) true := by
  intro a ha u hu b hb v hv e₁ he₁ e₂ he₂ c₁ hc₁ w₁ hw₁ e_w hle1 hle2 hr1 hr2
  have hp_a : ZFSet.pair a u ∈ (S.iters n).poset.P := ZFSet.pair_mem_prod.mpr ⟨ha, hu⟩
  have hp_b : ZFSet.pair b v ∈ (S.iters n).poset.P := ZFSet.pair_mem_prod.mpr ⟨hb, hv⟩
  have hp_c : ZFSet.pair c₁ w₁ ∈ (S.iters (n + (k + 1))).poset.P :=
    ZFSet.pair_mem_prod.mpr ⟨hc₁, hw₁⟩
  have hew : e_w ∈ entries s.middle.carrier true :=
    (ZFSet.pair_mem_prod.mp (ZFSet.pair_mem_prod.mp (ZFSet.sep_subset hr1)).2).1
  obtain ⟨G₁, hG₁, hc₁G⟩ := exists_generic s.middle (S.iters (n + (k + 1))).poset hp_c
  have hG₁' := normFilter_generic hG₁
  let G₀ := (S.emb n (k + 1)).preimage G₁
  have hG₀ : IsGeneric (S.iters n).poset G₀ := (S.emb n (k + 1)).preimage_isGeneric hG₁
  have hG₀' := normFilter_generic hG₀
  have ha_G₀ : ZFSet.pair a u ∈ G₀ := ⟨hp_a, by
    rw [S.apply_emb_succ_pair n k ha hu]; exact hG₁.upward hc₁G hle1.mem_right hle1⟩
  have hb_G₀ : ZFSet.pair b v ∈ G₀ := ⟨hp_b, by
    rw [S.apply_emb_succ_pair n k hb hv]; exact hG₁.upward hc₁G hle2.mem_right hle2⟩
  have hnc := mem_normDom.mpr ⟨ZFSet.pair c₁ w₁, hp_c, rfl⟩
  have hsub₁ := ((H (n + (k + 1))).row_iff hnc hew he₁).mp hr1 _ hG₁' ⟨_, hc₁G, rfl⟩
  have hsub₂ := ((H (n + (k + 1))).row_iff hnc hew he₂).mp hr2 _ hG₁' ⟨_, hc₁G, rfl⟩
  obtain ⟨ηw, hηw, ξw, hξw, rfl⟩ := ZFSet.mem_prod.mp hew
  obtain ⟨η₁, hη₁, ξ₁, hξ₁, rfl⟩ := ZFSet.mem_prod.mp he₁
  obtain ⟨η₂, hη₂, ξ₂, hξ₂, rfl⟩ := ZFSet.mem_prod.mp he₂
  have hRw := ((H (n + (k + 1))).valid hG₁' hηw hξw).1
  have hΩ₁ : aleph1In s.middle.carrier ∈ (s.middle.extend _ hG₁').carrier :=
    subset_genericExtension _ hG₁'.one_mem aleph1In_mem
  have hmem_Rw :=
    (@mem_regions (s.middle.extend _ hG₁').carrier (s.middle.extend _ hG₁').model _ _ _ hΩ₁).mp hRw
  obtain ⟨_, _, lvl, _, ⟨node, -, hnode⟩, _⟩ := hmem_Rw
  have hn1 : ZFSet.pair lvl node ∈
      val (normFilter (S.iters n).poset G₀) (apply (X n) (ZFSet.pair η₁ ξ₁)) := by
    rw [← hval n k G₁ hG₁ (ZFSet.pair η₁ ξ₁) he₁]; exact hsub₁ hnode
  have hn2 : ZFSet.pair lvl node ∈
      val (normFilter (S.iters n).poset G₀) (apply (X n) (ZFSet.pair η₂ ξ₂)) := by
    rw [← hval n k G₁ hG₁ (ZFSet.pair η₂ ξ₂) he₂]; exact hsub₂ hnode
  have hR₁ := ((H n).valid hG₀' hη₁ hξ₁).1
  have hR₂ := ((H n).valid hG₀' hη₂ hξ₂).1
  have hRinter := CaptureBranch.inter_mem ((H n).tree.data _ hG₀').system.levels hR₁ hR₂ hn1 hn2
  obtain ⟨e₃, he₃, he₃_eq⟩ := (H n).entry hG₀' hRinter
  obtain ⟨x₁, hx₁G, hxr₁⟩ := ((H n).row_truth hG₀' he₃ he₁).mp
    (by rw [he₃_eq]; exact fun _ h ↦ (ZFSet.mem_inter.mp h).1)
  obtain ⟨x₂, hx₂G, hxr₂⟩ := ((H n).row_truth hG₀' he₃ he₂).mp
    (by rw [he₃_eq]; exact fun _ h ↦ (ZFSet.mem_inter.mp h).2)
  obtain ⟨p₁, hp₁, rfl⟩ := hx₁G
  obtain ⟨p₂, hp₂, rfl⟩ := hx₂G
  obtain ⟨q₁, hq₁G, hq₁a, hq₁b⟩ := hG₀.directed ha_G₀ hb_G₀
  obtain ⟨q₂, hq₂G, hq₂1, hq₂2⟩ := hG₀.directed hp₁ hp₂
  obtain ⟨q₀, hq₀G, hq₀a, hq₀b⟩ := hG₀.directed hq₁G hq₂G
  obtain ⟨c₀, hc₀, w₀, hw₀, rfl⟩ := ZFSet.mem_prod.mp (hG₀.subset hq₀G)
  have hq₀_norm := mem_normDom (P := (S.iters n).poset) |>.mpr
    ⟨ZFSet.pair c₀ w₀, hG₀.subset hq₀G, rfl⟩
  have hmono_row : ∀ {p e_a e_b}, p ∈ (S.iters n).poset.P →
      (S.iters n).poset.Le (ZFSet.pair c₀ w₀) p →
      e_a ∈ entries s.middle.carrier true → e_b ∈ entries s.middle.carrier true →
      ZFSet.pair (normElem (S.iters n).poset.one p) (ZFSet.pair e_a e_b) ∈
        row s.middle.carrier (normPoset (S.iters n).poset).P
          (normPoset (S.iters n).poset).le (X n) true →
      ZFSet.pair (normElem (S.iters n).poset.one (ZFSet.pair c₀ w₀)) (ZFSet.pair e_a e_b) ∈
        row s.middle.carrier (normPoset (S.iters n).poset).P
          (normPoset (S.iters n).poset).le (X n) true := by
    intro p e_a e_b hp hle hea heb hrow
    have hnp := mem_normDom (P := (S.iters n).poset) |>.mpr ⟨p, hp, rfl⟩
    refine ((H n).row_iff hq₀_norm hea heb).mpr fun G' hG' hm ↦
      ((H n).row_iff hnp hea heb).mp hrow G' hG'
        (hG'.upward hm hnp ((normPoset_le (hG₀.subset hq₀G) hp).mpr hle))
  exact ⟨c₀, hc₀, w₀, hw₀, e₃, he₃,
    hq₀a.trans hq₁a, hq₀a.trans hq₁b,
    hmono_row (hG₀.subset hp₁) (hq₀b.trans hq₂1) he₃ he₁ hxr₁,
    hmono_row (hG₀.subset hp₂) (hq₀b.trans hq₂2) he₃ he₂ hxr₂⟩

set_option linter.longDeclaration false in
/-- Complete Case 1 Souslin-tree (`S`) successor transition on
`RemapStageData`, extending `S` to `insert δ δ` with `kd := .tree`
(zero `GuideFixed`!). -/
theorem push_tree_remap (S : RemapStageData s c P_tag δ)
    (hδ : δ ∈ s.base.κ) (hδ0 : δ ∈ s.ground.carrier) (hkind_fn : IsFunction S.kinds)
    (U X : ℕ → ZFSet.{u})
    (H : ∀ n, CaptureBranch.Table (normPoset (S.iters n).poset) (U n) (X n))
    (hval : ∀ n k, ∀ G, ∀ _hG : IsGeneric (S.iters (n + (k + 1))).poset G,
      ∀ e ∈ entries s.middle.carrier true,
        val (normFilter (S.iters (n + (k + 1))).poset G) (apply (X (n + (k + 1))) e) =
        val (normFilter (S.iters n).poset ((S.emb n (k + 1)).preimage G)) (apply (X n) e))
    (hW₀W₁ : ∀ n k, ∀ G, ∀ hG : IsGeneric (S.iters (n + (k + 1))).poset G,
      (s.middle.extend (normPoset (S.iters n).poset)
        (normFilter_generic ((S.emb n (k + 1)).preimage_isGeneric hG))).carrier ⊆
      (s.middle.extend (normPoset (S.iters (n + (k + 1))).poset) (normFilter_generic hG)).carrier)
    (horder_eq : ∀ n k, ∀ G, ∀ _hG : IsGeneric (S.iters (n + (k + 1))).poset G,
      val (normFilter (S.iters (n + (k + 1))).poset G) (U (n + (k + 1))) =
      val (normFilter (S.iters n).poset ((S.emb n (k + 1)).preimage G)) (U n))
    (hanswers_top : ∀ n, ∀ m, ∀ J : PairIter s.base (extraZeroLift s c n) (S.books n) m,
      m ⊆ δ → PairIter.Answers J (S.iters n))
    (hbook_δ : ∀ n, restrict (S.books n) δ ∈
      (Division.cut (hD := aleph2In_mem) hδ0 (S.iters n).sub |>.earlier s.generic).carrier)
    (hcccs' : ∀ n, ∀ y,
      (∀ a ∈ (extraZeroLift s c n).P, ∀ u ∈ s.base.pool δ,
        ∀ e ∈ entries s.middle.carrier true, ∀ e' ∈ entries s.middle.carrier true,
        PairTest (insert (ZFSet.pair δ y) (restrict (S.books n) δ)) δ a u e e' ↔
          ZFSet.pair (normElem (S.iters n).poset.one (ZFSet.pair a u)) (ZFSet.pair e e') ∈
            row s.middle.carrier (normPoset (S.iters n).poset).P
              (normPoset (S.iters n).poset).le (X n) true) →
      ∀ (I' : PairIter s.base (extraZeroLift s c n)
        (insert (ZFSet.pair δ y) (restrict (S.books n) δ)) (insert δ δ)),
      HasCCC s.middle.carrier I'.poset) :
    ∃ (S' : RemapStageData s c P_tag (insert δ δ)),
      S'.kinds = insert (ZFSet.pair δ CoordKind.tree.toZF) (restrict S.kinds δ) ∧
      ∀ n, restrict (S'.books n) δ = restrict (S.books n) δ := by
  classical
  have hmk : ∀ n, _ := fun n ↦ (S.iters n).pushBranch hδ (H n)
  let y : ℕ → ZFSet.{u} := fun n ↦ (hmk n).choose
  let books' : ℕ → ZFSet.{u} := fun n ↦ insert (ZFSet.pair δ (y n)) (restrict (S.books n) δ)
  let iters' : ∀ n, PairIter s.base (extraZeroLift s c n) (books' n) (insert δ δ) :=
    fun n ↦ (hmk n).choose_spec.2.1
  have htest_sub : ∀ n, ∀ {a u e e'}, PairTest (books' n) δ a u e e' →
      u ∈ s.base.pool δ ∧ e ∈ entries s.middle.carrier true ∧
        e' ∈ entries s.middle.carrier true :=
    fun n ↦ (hmk n).choose_spec.2.2.1
  have htest_iff := fun n ↦ (hmk n).choose_spec.2.2.2
  have hres : ∀ n, restrict (books' n) δ = restrict (S.books n) δ := fun n ↦
    ZFSet.ext fun z ↦ ⟨fun hz ↦ by
        obtain ⟨hz1, l, hl, v, heq⟩ := mem_restrict.mp hz
        rcases ZFSet.mem_insert_iff.mp hz1 with h | h
        · exact (ZFSet.mem_irrefl δ (((ZFSet.pair_inj.mp (heq.symm.trans h)).1) ▸ hl)).elim
        · exact h,
      fun hz ↦ by
        obtain ⟨_, l, hl, v, heq⟩ := mem_restrict.mp hz
        exact mem_restrict.mpr ⟨ZFSet.mem_insert_of_mem _ hz, l, hl, v, heq⟩⟩
  have hlt_eq : ∀ n, ∀ l ∈ δ, apply (books' n) l = apply (S.books n) l := fun n l hl ↦ by
    have hm := pair_apply_mem (S.iters n).fn ((S.iters n).domain hl)
    have h2' : ZFSet.pair l (apply (S.books n) l) ∈ restrict (books' n) δ := by
      rw [hres n]; exact pair_mem_restrict.mpr ⟨hm, hl⟩
    exact apply_eq_of_mem (iters' n).fn (mem_restrict.mp h2').1
  have hpos_eq : ∀ n, ((iters' n).stage δ (ZFSet.mem_insert _ _)).poset = (S.iters n).poset := by
    intro n
    have hle_eq : ((iters' n).stage δ (ZFSet.mem_insert _ _)).poset.le =
        (S.iters n).poset.le := by
      refine ZFSet.ext fun z ↦ ?_
      change z ∈ ((iters' n).stage δ (ZFSet.mem_insert _ _)).rel ↔ z ∈ (S.iters n).rel
      unfold PairIter.rel; simp only [ZFSet.mem_pairSep]
      refine exists_congr fun _ ↦ and_congr_right fun _ ↦
        exists_congr fun _ ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦
        exists_congr fun _ ↦ and_congr_right fun _ ↦
        exists_congr fun _ ↦ and_congr_right fun _ ↦
        exists_congr fun _ ↦ and_congr_right fun _ ↦
        exists_congr fun _ ↦ and_congr_right fun hv ↦ and_congr_right fun _ ↦
        and_congr_right fun _ ↦ and_congr_right fun _ ↦
          pairExtends_congr_lt (hlt_eq n) (mem_pool.mp hv)
    have hP : ((iters' n).stage δ (ZFSet.mem_insert _ _)).poset.P = (S.iters n).poset.P := rfl
    have h1 : ((iters' n).stage δ (ZFSet.mem_insert _ _)).poset.one = (S.iters n).poset.one := rfl
    cases a : ((iters' n).stage δ (ZFSet.mem_insert _ _)).poset
    cases b : (S.iters n).poset
    rw [a, b] at hP hle_eq h1; cases hP; cases hle_eq; cases h1; rfl
  let kinds' := insert (ZFSet.pair δ CoordKind.tree.toZF) (restrict S.kinds δ)
  have htree_fix : ∀ (m : ℕ) (e : ZFSet.{u}), remapEntryAt P_tag kinds' m δ e = e := fun m e ↦
    remapEntryAt_tree P_tag kinds' m (apply_insert_kind_self hkind_fn .tree) e
  have hmix_new : ∀ n, PairMixes ((iters' n).stage δ (ZFSet.mem_insert _ _)) := fun n ↦ by
    intro idx hidx A hA hnum huniq
    let R (x e : ZFSet.{u}) : Prop :=
      ∃ a ∈ (extraZeroLift s c n).P, ∃ u ∈ s.base.pool δ,
        x = normElem (S.iters n).poset.one (ZFSet.pair a u) ∧ A a u e
    have hR : Definable2 s.middle.carrier R := by
      have _ := (extraZeroLift s c n).P_mem; have _ := s.base.pool_mem (S.iters n).mem
      have hne := def_normElem_rst (S.iters n).poset.one (S.iters n).poset.one_mem
      unfold R; zfdef [hne, hA]
    obtain ⟨ξ, hξ, hmix⟩ := (H n).mix hidx hR
      (by rintro x _ e he ⟨a, ha, u, hu, _, h⟩; exact hnum a ha u hu e he h)
      (by rintro x _ y _ ⟨z, hz, hzx, hzy⟩ e he e' he'
            ⟨a, ha, u, hu, rfl, h1⟩ ⟨b, hb, v, hv, rfl, h2⟩
          obtain ⟨w, hw, rfl⟩ := mem_normDom.mp hz
          have hp₁ : ZFSet.pair a u ∈ (S.iters n).poset.P := ZFSet.pair_mem_prod.mpr ⟨ha, hu⟩
          have hp₂ : ZFSet.pair b v ∈ (S.iters n).poset.P := ZFSet.pair_mem_prod.mpr ⟨hb, hv⟩
          have hcomp : ((iters' n).stage δ (ZFSet.mem_insert _ _)).poset.Compat
              (ZFSet.pair a u) (ZFSet.pair b v) := by
            rw [hpos_eq n]
            exact ⟨w, hw, (normPoset_le hw hp₁).mp hzx, (normPoset_le hw hp₂).mp hzy⟩
          exact huniq a ha u hu b hb v hv hcomp e he e' he' h1 h2)
    have hξe : ZFSet.pair idx ξ ∈ entries s.middle.carrier true :=
      ZFSet.pair_mem_prod.mpr ⟨hidx, hξ⟩
    refine ⟨ξ, hξ, fun a ha u hu e he hAU ↦ ?_⟩
    have hx : normElem (S.iters n).poset.one (ZFSet.pair a u) ∈
        (normPoset (S.iters n).poset).P :=
      mem_normDom.mpr ⟨ZFSet.pair a u, ZFSet.pair_mem_prod.mpr ⟨ha, hu⟩, rfl⟩
    have hRx : R (normElem (S.iters n).poset.one (ZFSet.pair a u)) e := ⟨a, ha, u, hu, rfl, hAU⟩
    rw [htest_iff n a ha u hu (ZFSet.pair idx ξ) hξe e he,
        htest_iff n a ha u hu e he (ZFSet.pair idx ξ) hξe]
    exact ⟨((H n).row_iff hx hξe he).mpr fun G hG hGm ↦ by rw [hmix _ hx e he hRx G hG hGm],
      ((H n).row_iff hx he hξe).mpr fun G hG hGm ↦ by rw [hmix _ hx e he hRx G hG hGm]⟩
  have hmono_new : ∀ n k, ∀ a ∈ (extraZeroLift s c n).P, ∀ u ∈ s.base.pool δ,
      ∀ e ∈ entries s.middle.carrier true, ∀ e' ∈ entries s.middle.carrier true,
      PairTest (books' n) δ a u e e' →
      PairTest (books' (n + (k + 1))) δ
        (apply (padRightEmbedLift s c n (k + 1)).fn a)
        (remapCondAt P_tag S.kinds (n + 1) u)
        (remapEntryAt P_tag kinds' (n + 1) δ e)
        (remapEntryAt P_tag kinds' (n + 1) δ e') := by
    intro n k a ha u hu e he e' he' hpt
    rw [htree_fix, htree_fix]
    have hpa := apply_mem_codomain (padRightEmbedLift s c n (k + 1)).isFunc ha
    have hru := mem_pool.mpr
      (valid_remapCondAt P_tag S.kinds_mem (n + 1) (mem_pool.mp hu) (S.iters n).mem)
    exact (htest_iff (n + (k + 1)) _ hpa _ hru e he e' he').mpr
      (S.branch_mono_remap U X H hval n k a ha u hu e he e' he'
        ((htest_iff n a ha u hu e he e' he').mp hpt))
  have hcompat_new : ∀ n k, ∀ a ∈ (extraZeroLift s c n).P, ∀ u ∈ s.base.pool δ,
      ∀ b ∈ (extraZeroLift s c n).P, ∀ v ∈ s.base.pool δ,
      ∀ e₁ ∈ entries s.middle.carrier true, ∀ e₂ ∈ entries s.middle.carrier true,
      ∀ c₁ ∈ (extraZeroLift s c (n + (k + 1))).P, ∀ w₁ ∈ s.base.pool δ, ∀ e_w,
        (S.iters (n + (k + 1))).poset.Le (ZFSet.pair c₁ w₁)
          (ZFSet.pair (apply (padRightEmbedLift s c n (k + 1)).fn a)
            (remapCondAt P_tag S.kinds (n + 1) u)) →
        (S.iters (n + (k + 1))).poset.Le (ZFSet.pair c₁ w₁)
          (ZFSet.pair (apply (padRightEmbedLift s c n (k + 1)).fn b)
            (remapCondAt P_tag S.kinds (n + 1) v)) →
        PairTest (books' (n + (k + 1))) δ c₁ w₁ e_w (remapEntryAt P_tag kinds' (n + 1) δ e₁) →
        PairTest (books' (n + (k + 1))) δ c₁ w₁ e_w (remapEntryAt P_tag kinds' (n + 1) δ e₂) →
        ∃ c₀ ∈ (extraZeroLift s c n).P, ∃ w₀ ∈ s.base.pool δ,
          ∃ e₃ ∈ entries s.middle.carrier true,
          (S.iters n).poset.Le (ZFSet.pair c₀ w₀) (ZFSet.pair a u) ∧
          (S.iters n).poset.Le (ZFSet.pair c₀ w₀) (ZFSet.pair b v) ∧
          PairTest (books' n) δ c₀ w₀ e₃ e₁ ∧
          PairTest (books' n) δ c₀ w₀ e₃ e₂ := by
    intro n k a ha u hu b hb v hv e₁ he₁ e₂ he₂ c₁ hc₁ w₁ hw₁ e_w h1 h2 ht1 ht2
    rw [htree_fix] at ht1 ht2
    have hew := (htest_sub (n + (k + 1)) ht1).2.1
    obtain ⟨c₀, hc₀, w₀, hw₀, e₃, he₃, hla, hlb, hr1, hr2⟩ :=
      S.branch_compat_meet_remap U X H hval n k a ha u hu b hb v hv e₁ he₁ e₂ he₂
        c₁ hc₁ w₁ hw₁ e_w h1 h2
        ((htest_iff (n + (k + 1)) c₁ hc₁ w₁ hw₁ e_w hew e₁ he₁).mp ht1)
        ((htest_iff (n + (k + 1)) c₁ hc₁ w₁ hw₁ e_w hew e₂ he₂).mp ht2)
    exact ⟨c₀, hc₀, w₀, hw₀, e₃, he₃, hla, hlb,
      (htest_iff n c₀ hc₀ w₀ hw₀ e₃ he₃ e₁ he₁).mpr hr1,
      (htest_iff n c₀ hc₀ w₀ hw₀ e₃ he₃ e₂ he₂).mpr hr2⟩
  have hpred_new : ∀ n k, ∀ 𝒜 ∈ s.middle.carrier, (iters' n).poset.IsAntichain 𝒜 →
      (∀ x ∈ (iters' n).poset.P, ∃ d ∈ 𝒜, (iters' n).poset.Compat x d) →
      ∀ y ∈ (iters' (n + (k + 1))).poset.P, ∃ d ∈ 𝒜,
        (iters' (n + (k + 1))).poset.Compat
          (apply (remapGraph P_tag kinds' (n + 1) (iters' n) (iters' (n + (k + 1)))
            (padRightEmbedLift s c n (k + 1)).fn) d) y := by
    intro n k
    refine predense_push_remap_of_fiber P_tag S.kinds_mem (n + 1)
      (padRightEmbedLift s c n (k + 1)) (S.iters n) (S.iters (n + (k + 1)))
      (iters' n) (iters' (n + (k + 1))) hkind_fn .tree (hres n) (hres (n + (k + 1)))
      (S.reduction_pres n k) (S.emb n (k + 1)) rfl
      (hmono_new n k) (fun a ha u hu e e' hpt ↦ (htest_sub n hpt).2) ?_
    intro 𝒜 h𝒜m h𝒜ac h𝒜max G₁ hG₁ _G₀ hnoδ e_tgt he_tgt
    let G₀ := (S.emb n (k + 1)).preimage G₁
    have hG₀ : IsGeneric (S.iters n).poset G₀ := (S.emb n (k + 1)).preimage_isGeneric hG₁
    let G₀' := normFilter (S.iters n).poset G₀
    let G₁' := normFilter (S.iters (n + (k + 1))).poset G₁
    have hG₀' := normFilter_generic hG₀
    have hG₁' := normFilter_generic hG₁
    let W₀ := (s.middle.extend _ hG₀').carrier
    let W₁ := (s.middle.extend _ hG₁').carrier
    have hsubW := hW₀W₁ n k G₁ hG₁
    have hδM : δ ∈ s.middle.carrier := s.middle.model.trans s.base.sys.coords hδ
    let D_fib : ZFSet.{u} := ZFSet.sep (fun r ↦
      ∃ a ∈ (extraZeroLift s c n).P, ∃ u ∈ s.base.pool (insert δ δ),
        ZFSet.pair a u ∈ 𝒜 ∧ δ ∈ dom u ∧ ZFSet.pair a (restrict u δ) ∈ G₀ ∧
        r = val G₀' (apply (X n) (apply u δ))) ((H n).tree.poset hG₀').P
    have hD_m : D_fib ∈ W₀ := by
      have hG₀_in : ZFSet.sep (fun p ↦ p ∈ G₀) (S.iters n).poset.P ∈ W₀ :=
        generic_sub_mem_ext (S.iters n).poset hG₀
      obtain ⟨ev, hev_m, hev_fn, hev_pair⟩ := exists_val_map_in_ext (S.iters n).poset hG₀
        (entries_mem true) (H n).mem (fun _ he ↦ (H n).name he)
      have _ := subset_genericExtension _ hG₀'.one_mem (extraZeroLift s c n).P_mem
      have _ := subset_genericExtension _ hG₀'.one_mem (s.base.pool_mem (iters' n).mem)
      have _ := subset_genericExtension _ hG₀'.one_mem h𝒜m
      have _ := subset_genericExtension _ hG₀'.one_mem hδM
      have _ := subset_genericExtension _ hG₀'.one_mem (entries_mem (V := s.middle.carrier) true)
      have _ : ZFSet.sep (fun _ ↦ True) (entries s.middle.carrier true) =
          entries s.middle.carrier true := by ext z; simp
      have hdom_d : Definable2 W₀ fun x y ↦ x ∈ dom y := by
        have h : Definable2 W₀ fun x y ↦ ∃ z ∈ W₀, ZFSet.pair x z ∈ y := by zfdef
        exact h.of_iff fun ρ hρ ↦
          ⟨fun ⟨z, _, hz⟩ ↦ mem_dom.mpr ⟨z, hz⟩,
           fun h ↦ by
             obtain ⟨z, hz⟩ := mem_dom.mp h
             exact ⟨z, (s.middle.extend _ hG₀').model.trans (ran_mem (hρ 1))
               (mem_ran.mpr ⟨ρ 0, hz⟩), hz⟩⟩
      have hres_d : Definable2 W₀ fun ur u ↦ ur = restrict u δ := by
        let : TransitiveModel W₀ := (s.middle.extend _ hG₀').model
        have _ : δ ∈ W₀ := subset_genericExtension _ hG₀'.one_mem hδM
        have h : Definable2 W₀ fun ur u ↦ ∀ z ∈ W₀,
            z ∈ ur ↔ z ∈ u ∧ ∃ l ∈ δ, ∃ y ∈ W₀, z = ZFSet.pair l y := by zfdef
        refine h.of_iff fun ρ hρ ↦ ?_
        have hrm := restrict_mem (hρ 1) (subset_genericExtension _ hG₀'.one_mem hδM)
        dsimp only
        rw [internal_ext (hρ 0) hrm]
        exact forall₂_congr fun z _ ↦ iff_congr Iff.rfl (by
          rw [mem_restrict]
          exact and_congr_right fun hzu ↦ exists_congr fun l ↦ and_congr_right fun _ ↦
            exists_congr fun y ↦ ⟨fun ⟨_, he⟩ ↦ he, fun he ↦
              ⟨(s.middle.extend _ hG₀').model.trans (ran_mem (hρ 1))
                (mem_ran.mpr ⟨l, he ▸ hzu⟩), he⟩⟩)
      have hG₀_in' : ZFSet.sep (fun p ↦ p ∈ G₀) (S.iters n).poset.P ∈ W₀ := hG₀_in
      have _ : s.base.pool δ ∈ W₀ :=
        subset_genericExtension _ hG₀'.one_mem (s.base.pool_mem (S.iters n).mem)
      have _ : (extraZeroLift s c n).P ∈ W₀ :=
        subset_genericExtension _ hG₀'.one_mem (extraZeroLift s c n).P_mem
      have _ : s.base.pool (insert δ δ) ∈ W₀ :=
        subset_genericExtension _ hG₀'.one_mem (s.base.pool_mem (iters' n).mem)
      have _ : 𝒜 ∈ W₀ := subset_genericExtension _ hG₀'.one_mem h𝒜m
      have _ : δ ∈ W₀ := subset_genericExtension _ hG₀'.one_mem hδM
      have _ : entries s.middle.carrier true ∈ W₀ :=
        subset_genericExtension _ hG₀'.one_mem (entries_mem (V := s.middle.carrier) true)
      have hd_raw : Definable1 W₀ fun r ↦
          ∃ a ∈ (extraZeroLift s c n).P, ∃ u ∈ s.base.pool (insert δ δ),
            ZFSet.pair a u ∈ 𝒜 ∧ δ ∈ dom u ∧
            (∃ ur ∈ s.base.pool δ, ur = restrict u δ ∧
              ZFSet.pair a ur ∈ ZFSet.sep (fun p ↦ p ∈ G₀) (S.iters n).poset.P) ∧
            ∃ e ∈ entries s.middle.carrier true, ZFSet.pair δ e ∈ u ∧
              ZFSet.pair e r ∈ ev := by
        let : TransitiveModel W₀ := (s.middle.extend _ hG₀').model
        zfdef [hdom_d, hres_d]
      refine sep_mem_of_definable (hd_raw.of_iff fun ρ _ ↦
        exists_congr fun a ↦ and_congr_right fun ha ↦
        exists_congr fun u ↦ and_congr_right fun hu ↦
        and_congr_right fun _ ↦ and_congr_right fun hδu ↦ by
          have huv := mem_pool.mp hu
          have hur_p : restrict u δ ∈ s.base.pool δ := mem_pool.mpr (huv.cut (S.iters n).mem)
          have hpair_u := pair_apply_mem huv.fn hδu
          have heu_m : apply u δ ∈ entries s.middle.carrier true :=
            (ZFSet.pair_mem_prod.mp (huv.sub hpair_u)).2
          exact and_congr
            ⟨fun ⟨ur, _, hreq, hm⟩ ↦ hreq ▸ (ZFSet.mem_sep.mp hm).2,
             fun hm ↦ ⟨restrict u δ, hur_p, rfl,
               ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨ha, hur_p⟩, hm⟩⟩⟩
            ⟨fun ⟨e, he, hpe, hrev⟩ ↦ by
                have hee : e = apply u δ := (apply_eq_of_mem huv.fn hpe).symm
                have huniq := hev_fn.2 e (val G₀' (apply (X n) e)) (ρ 0)
                  (hev_pair e he) hrev
                rw [hee] at huniq; exact huniq.symm,
             fun hr ↦ ⟨apply u δ, heu_m, hpair_u, hr ▸ hev_pair _ heu_m⟩⟩)
        ((H n).tree.poset hG₀').P_mem
    have hD_pred : ∀ q ∈ ((H n).tree.poset hG₀').P,
        ∃ r ∈ D_fib, ((H n).tree.poset hG₀').Compat q r := by
      intro q hq
      obtain ⟨e_q, he_q, he_q_val⟩ := (H n).entry hG₀' hq
      by_contra hno; push Not at hno
      have hcontra := exists_disjoint_fiber_force (S.iters n) (iters' n) (hres n) hG₀
        h𝒜m h𝒜ac.1 he_q hnoδ
        fun a ha u hu hdu𝒜 hδu hauG ⟨e₃, he₃, a', ha', u', hu', hpG, ht1, ht2⟩ ↦ by
          have he_u : apply u δ ∈ entries s.middle.carrier true :=
            (ZFSet.pair_mem_prod.mp ((mem_pool.mp hu).sub
              (pair_apply_mem (mem_pool.mp hu).fn hδu))).2
          have hnp : normElem (S.iters n).poset.one (ZFSet.pair a' u') ∈
              (normPoset (S.iters n).poset).P :=
            mem_normDom.mpr ⟨ZFSet.pair a' u', ZFSet.pair_mem_prod.mpr ⟨ha', hu'⟩, rfl⟩
          have hr1 := (htest_iff n a' ha' u' hu' e₃ he₃ _ he_u).mp ht1
          have hr2 := (htest_iff n a' ha' u' hu' e₃ he₃ e_q he_q).mp ht2
          have hs1 := ((H n).row_iff hnp he₃ he_u).mp hr1 _ hG₀' ⟨ZFSet.pair a' u', hpG, rfl⟩
          have hs2 := ((H n).row_iff hnp he₃ he_q).mp hr2 _ hG₀' ⟨ZFSet.pair a' u', hpG, rfl⟩
          have hq_u : val G₀' (apply (X n) (apply u δ)) ∈ ((H n).tree.poset hG₀').P := by
            obtain ⟨r, hr, ξ, hξ, heq⟩ := ZFSet.mem_prod.mp he_u
            rw [heq]; exact ((H n).valid hG₀' hr hξ).1
          have hq_3 : val G₀' (apply (X n) e₃) ∈ ((H n).tree.poset hG₀').P := by
            obtain ⟨r, hr, ξ, hξ, heq⟩ := ZFSet.mem_prod.mp he₃
            rw [heq]; exact ((H n).valid hG₀' hr hξ).1
          refine hno _ (ZFSet.mem_sep.mpr ⟨hq_u, a, ha, u, hu, hdu𝒜, hδu, hauG, rfl⟩)
            ⟨val G₀' (apply (X n) e₃), hq_3,
              (CaptureBranch.le_order ((H n).tree.data _ hG₀').system.levels).mpr
                ⟨hq_3, hq, he_q_val ▸ hs2⟩,
              (CaptureBranch.le_order ((H n).tree.data _ hG₀').system.levels).mpr
                ⟨hq_3, hq_u, hs1⟩⟩
      obtain ⟨a, ha, u, hu, _, hinc⟩ := hcontra
      have hwf := PairStageData.valid_insert_entry_pub hδ (mem_pool.mp hu) he_q
      obtain ⟨d, hd𝒜, hcomp⟩ := h𝒜max _ (ZFSet.pair_mem_prod.mpr ⟨ha, mem_pool.mpr hwf⟩)
      exact hinc d hd𝒜 hcomp
    have hΩ₀_m : aleph1In s.middle.carrier ∈ W₀ :=
      subset_genericExtension _ hG₀'.one_mem aleph1In_mem
    let π₀ := apply (val G₀' (U n)) (aleph1In s.middle.carrier)
    let π₁ := apply (val G₁' (U (n + (k + 1)))) (aleph1In s.middle.carrier)
    have hlev₀ := ((H n).tree.data _ hG₀').system.levels
    have hπ₀_m : π₀ ∈ W₀ := hlev₀.mem
    have hord_eq' : π₁ = π₀ := congrArg (fun x ↦ apply x (aleph1In s.middle.carrier))
      (horder_eq n k G₁ hG₁)
    have hP₀_eq : ∀ q, q ∈ ((H n).tree.poset hG₀').P ↔
        q ∈ regions W₀ (aleph1In s.middle.carrier) π₀ := fun _ ↦ Iff.rfl
    have hP₁_eq : ∀ q, q ∈ ((H (n + (k + 1))).tree.poset hG₁').P ↔
        q ∈ regions W₁ (aleph1In s.middle.carrier) π₁ := fun _ ↦ Iff.rfl
    have hreg_up : ∀ q ∈ ((H n).tree.poset hG₀').P,
        q ∈ ((H (n + (k + 1))).tree.poset hG₁').P := fun q hq ↦ by
      rw [hP₁_eq, hord_eq']
      obtain ⟨hm, hs, hreg⟩ := (mem_regions hΩ₀_m).mp ((hP₀_eq q).mp hq)
      exact (mem_regions (hsubW hΩ₀_m)).mpr ⟨hsubW hm, hs, hreg⟩
    have hstay := predense_stays_predense_of_max_antichain
      (Q₀ := (H n).tree.poset hG₀') (Q₁ := (H (n + (k + 1))).tree.poset hG₁')
      hreg_up
      (fun q hq r hr hle ↦
        (CaptureBranch.le_order ((H (n + (k + 1))).tree.data _ hG₁').system.levels).mpr
          ⟨hreg_up q hq, hreg_up r hr, ((CaptureBranch.le_order hlev₀).mp hle).2.2⟩)
      (fun 𝒜' _ h𝒜'ac h𝒜'max p hp ↦ by
        have hmax₀ : ∀ C ∈ regions W₀ (aleph1In s.middle.carrier) π₀,
            ∃ D ∈ 𝒜', ∃ E ∈ regions W₀ (aleph1In s.middle.carrier) π₀,
              E ⊆ C ∧ E ⊆ D := fun C hC ↦ by
          obtain ⟨D, hD, E, hE, hEC, hED⟩ := h𝒜'max C ((hP₀_eq C).mpr hC)
          exact ⟨D, hD, E, (hP₀_eq E).mp hE,
            ((CaptureBranch.le_order hlev₀).mp hEC).2.2,
            ((CaptureBranch.le_order hlev₀).mp hED).2.2⟩
        have hp₁ : p ∈ regions W₁ (aleph1In s.middle.carrier) π₀ := by
          rw [← hord_eq']; exact (hP₁_eq p).mp hp
        obtain ⟨D, hD, E, hE, hEp, hED⟩ :=
          tree_max_antichain_stays_max hsubW hΩ₀_m hπ₀_m hlev₀ hmax₀ p hp₁
        have hD₁ : D ∈ ((H (n + (k + 1))).tree.poset hG₁').P := hreg_up D (h𝒜'ac.1 hD)
        have hE₁ : E ∈ ((H (n + (k + 1))).tree.poset hG₁').P := (hP₁_eq E).mpr (by rwa [hord_eq'])
        exact ⟨D, hD, E, hE₁,
          (CaptureBranch.le_order ((H (n + (k + 1))).tree.data _ hG₁').system.levels).mpr
            ⟨hE₁, hD₁, hED⟩,
          (CaptureBranch.le_order ((H (n + (k + 1))).tree.data _ hG₁').system.levels).mpr
            ⟨hE₁, hp, hEp⟩⟩)
      hD_m hD_pred
    have ht_P : val G₁' (apply (X (n + (k + 1))) e_tgt) ∈
        ((H (n + (k + 1))).tree.poset hG₁').P := by
      obtain ⟨η, hη, ξ, hξ, heq⟩ := ZFSet.mem_prod.mp he_tgt
      rw [heq]; exact ((H (n + (k + 1))).valid hG₁' hη hξ).1
    obtain ⟨r_d, hr_d, w, hw, hwd, hwt⟩ := hstay _ ht_P
    obtain ⟨_, a, ha, u, hu, hdu𝒜, hδu, hauG, hr_eq'⟩ := ZFSet.mem_sep.mp hr_d
    have he_u : apply u δ ∈ entries s.middle.carrier true :=
      (ZFSet.pair_mem_prod.mp ((mem_pool.mp hu).sub (pair_apply_mem (mem_pool.mp hu).fn hδu))).2
    obtain ⟨e₃, he₃, he₃_eq⟩ := (H (n + (k + 1))).entry hG₁' hw
    have hlev₁ := ((H (n + (k + 1))).tree.data _ hG₁').system.levels
    have hw_sub_u : val G₁' (apply (X (n + (k + 1))) e₃) ⊆
        val G₁' (apply (X (n + (k + 1))) (apply u δ)) := by
      rw [he₃_eq, hval n k G₁ hG₁ _ he_u, ← hr_eq']
      exact ((CaptureBranch.le_order hlev₁).mp hwd).2.2
    have hw_sub_t : val G₁' (apply (X (n + (k + 1))) e₃) ⊆
        val G₁' (apply (X (n + (k + 1))) e_tgt) := by
      rw [he₃_eq]; exact ((CaptureBranch.le_order hlev₁).mp hwt).2.2
    obtain ⟨x₁, hx₁G, hxr₁⟩ := ((H (n + (k + 1))).row_truth hG₁' he₃ he_u).mp hw_sub_u
    obtain ⟨x₂, hx₂G, hxr₂⟩ := ((H (n + (k + 1))).row_truth hG₁' he₃ he_tgt).mp hw_sub_t
    obtain ⟨p₁, hp₁, rfl⟩ := hx₁G
    obtain ⟨p₂, hp₂, rfl⟩ := hx₂G
    obtain ⟨q, hqG, hq1, hq2⟩ := hG₁.directed hp₁ hp₂
    obtain ⟨c₁, hc₁, w₁, hw₁, rfl⟩ := ZFSet.mem_prod.mp (hG₁.subset hqG)
    have hq_norm := mem_normDom.mpr ⟨ZFSet.pair c₁ w₁, hG₁.subset hqG, rfl⟩
    have hmono_r : ∀ {p e_b}, p ∈ (S.iters (n + (k + 1))).poset.P →
        (S.iters (n + (k + 1))).poset.Le (ZFSet.pair c₁ w₁) p →
        e_b ∈ entries s.middle.carrier true →
        ZFSet.pair (normElem (S.iters (n + (k + 1))).poset.one p) (ZFSet.pair e₃ e_b) ∈
          row s.middle.carrier (normPoset (S.iters (n + (k + 1))).poset).P
            (normPoset (S.iters (n + (k + 1))).poset).le (X (n + (k + 1))) true →
        ZFSet.pair (normElem (S.iters (n + (k + 1))).poset.one (ZFSet.pair c₁ w₁))
          (ZFSet.pair e₃ e_b) ∈
          row s.middle.carrier (normPoset (S.iters (n + (k + 1))).poset).P
            (normPoset (S.iters (n + (k + 1))).poset).le (X (n + (k + 1))) true := by
      intro p e_b hp hle heb hr
      have hnp : normElem (S.iters (n + (k + 1))).poset.one p ∈
          (normPoset (S.iters (n + (k + 1))).poset).P :=
        mem_normDom.mpr ⟨p, hp, rfl⟩
      exact ((H (n + (k + 1))).row_iff hq_norm he₃ heb).mpr fun G' hG' hm ↦
        ((H (n + (k + 1))).row_iff hnp he₃ heb).mp hr G' hG'
          (hG'.upward hm hnp ((normPoset_le (hG₁.subset hqG) hp).mpr hle))
    refine ⟨a, ha, u, hu, hdu𝒜, hδu, hauG, c₁, hc₁, w₁, hw₁, hqG, e₃, he₃, ?_,
      (htest_iff (n + (k + 1)) c₁ hc₁ w₁ hw₁ e₃ he₃ _ he_tgt).mpr
        (hmono_r (hG₁.subset hp₂) hq2 he_tgt hxr₂)⟩
    rw [htree_fix]
    exact (htest_iff (n + (k + 1)) c₁ hc₁ w₁ hw₁ e₃ he₃ _ he_u).mpr
      (hmono_r (hG₁.subset hp₁) hq1 he_u hxr₁)
  have hanswers_top' : ∀ n, ∀ m, ∀ J : PairIter s.base (extraZeroLift s c n) (books' n) m,
      m ⊆ δ → PairIter.Answers J ((iters' n).stage δ (ZFSet.mem_insert _ _)) := by
    intro n m J hmj
    let J₀ : PairIter s.base (extraZeroLift s c n) (S.books n) m :=
      ⟨J.mem, J.ord, J.sub, (S.iters n).book, (S.iters n).fn,
        fun l hl ↦ (S.iters n).domain (hmj hl), fun l hl ↦ (S.iters n).laws l (hmj hl)⟩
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
            pairExtends_congr_lt (fun l hl ↦ hlt_eq n l (hmj hl)) (mem_pool.mp hv)
      have hP : J.poset.P = J₀.poset.P := rfl
      have h1 : J.poset.one = J₀.poset.one := rfl
      cases a : J.poset; cases b : J₀.poset
      rw [a, b] at hP hle_eq h1; cases hP; cases hle_eq; cases h1; rfl
    have haug_eq : ((iters' n).stage δ (ZFSet.mem_insert _ _)).augmented =
        (S.iters n).augmented := by unfold PairIter.augmented; rw [hpos_eq n]
    intro s' hs' G hG T E t hT ht hE
    have h := hanswers_top n m J₀ hmj hs' (hJ_eq ▸ hG) hT ht (haug_eq ▸ hE)
    have hcw : ∀ {E' : ZFSet.{u}},
        PairIter.Witness (S.iters n) m G s' E' t →
        PairIter.Witness ((iters' n).stage δ (ZFSet.mem_insert _ _)) m G s' E' t := by
      rintro E' ⟨a, ha, u, hu, hgu, hm', w, hw, hws, hf⟩
      exact ⟨a, ha, u, hu, hgu, hm', w, hw, hws, by rwa [haug_eq]⟩
    exact h.imp hcw fun hn ↦ haug_eq ▸ hcw hn
  exact ⟨S.push_row_remap hδ hδ0 hkind_fn .tree books' iters' hres hbook_δ
    (fun n ↦ hcccs' n (y n) (htest_iff n) (iters' n))
    hmix_new (fun n a ha u hu e e' hpt ↦ (htest_sub n hpt).2)
    hmono_new hcompat_new hpred_new hanswers_top', rfl, hres⟩

end RemapStageData

end TopologyByExample.Forcing.CaptureWideModels
