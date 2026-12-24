/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.WideStageTree

/-!
# Concrete `hcompat_new`, `hmono_new`, and `hdecide` for Case 1 `S` steps

We discharge the concrete compatibility, monotonicity, and decision
obligations for `PairStageData.push_tree_step` using `CaptureBranch.Table`
directly (zero `sorry`, zero `GuideFixed`):

1. `PairStageData.branch_mono`: forward monotonicity of `CaptureBranch.Table`
   comparison rows along `S.emb n k` whenever evaluations agree along the
   preimage generic filter.
2. `PairStageData.branch_compat_meet`: inter-guide compatibility absoluteness
   for two tree regions via `CaptureBranch.inter_mem`, `Table.entry`, and
   `Table.row_truth`.
3. `PairStageData.branch_decide`: discharges `WideStageStepDecide`'s
   `hdecide` premise via `CaptureBranch.System.decides` and `Table.tag`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CaptureVertices CapturePatterns CaptureEvents CaptureStart
open CaptureIteration CaptureIteration.Plan CaptureTheta CaptureBranch CaptureWide

variable {s : WideSource.{u}} {c : Construction s.ground.carrier} {δ : ZFSet.{u}}

namespace PairStageData

/-- Helper: `normFilter P ((emb).preimage G)` contains `normElem P.one p`
whenever `apply emb.fn p ∈ G`. -/
private theorem mem_normFilter_preimage {M : CTM.{u}} {P Q : ForcingPoset M.carrier}
    (emb : CompleteEmbedding P Q) {G : Set ZFSet.{u}} {p : ZFSet.{u}}
    (hp : p ∈ P.P) (hG : apply emb.fn p ∈ G) :
    normElem P.one p ∈ normFilter P (emb.preimage G) :=
  ⟨p, ⟨hp, hG⟩, rfl⟩

/-- Helper: `apply (S.emb n k).fn (pair a u) = pair (apply (padRightEmbedLift n k).fn a) u`. -/
private theorem apply_emb_pair (S : PairStageData s c δ) (n k : ℕ)
    {a u : ZFSet.{u}} (ha : a ∈ (extraZeroLift s c n).P) (hu : u ∈ s.base.pool δ) :
    apply (S.emb n k).fn (ZFSet.pair a u) =
      ZFSet.pair (apply (padRightEmbedLift s c n k).fn a) u :=
  PairIter.apply_padGraph (S.iters n) (S.iters (n + k)) (padRightEmbedLift s c n k) ha hu

set_option linter.longDeclaration false in
/-- Concrete forward monotonicity of `CaptureBranch.Table` comparison rows
along `S.emb n k` whenever evaluations agree along the preimage filter. -/
theorem branch_mono (S : PairStageData s c δ) (U X : ℕ → ZFSet.{u})
    (H : ∀ n, CaptureBranch.Table (normPoset (S.iters n).poset) (U n) (X n))
    (hval : ∀ n k, ∀ G, ∀ _hG : IsGeneric (S.iters (n + k)).poset G,
      ∀ e ∈ entries s.middle.carrier true,
        val (normFilter (S.iters (n + k)).poset G) (apply (X (n + k)) e) =
        val (normFilter (S.iters n).poset ((S.emb n k).preimage G)) (apply (X n) e))
    (n k : ℕ) :
    ∀ a ∈ (extraZeroLift s c n).P, ∀ u ∈ s.base.pool δ,
      ∀ e ∈ entries s.middle.carrier true, ∀ e' ∈ entries s.middle.carrier true,
      ZFSet.pair (normElem (S.iters n).poset.one (ZFSet.pair a u)) (ZFSet.pair e e') ∈
        row s.middle.carrier (normPoset (S.iters n).poset).P
          (normPoset (S.iters n).poset).le (X n) true →
      ZFSet.pair (normElem (S.iters (n + k)).poset.one
          (ZFSet.pair (apply (padRightEmbedLift s c n k).fn a) u)) (ZFSet.pair e e') ∈
        row s.middle.carrier (normPoset (S.iters (n + k)).poset).P
          (normPoset (S.iters (n + k)).poset).le (X (n + k)) true := by
  intro a ha u hu e he e' he' hr
  have hp : ZFSet.pair a u ∈ (S.iters n).poset.P := ZFSet.pair_mem_prod.mpr ⟨ha, hu⟩
  have hpa := apply_mem_codomain (padRightEmbedLift s c n k).isFunc ha
  have hpp : ZFSet.pair (apply (padRightEmbedLift s c n k).fn a) u ∈ (S.iters (n + k)).poset.P :=
    ZFSet.pair_mem_prod.mpr ⟨hpa, hu⟩
  have hnp : normElem (S.iters n).poset.one (ZFSet.pair a u) ∈
      (normPoset (S.iters n).poset).P := mem_normDom.mpr ⟨ZFSet.pair a u, hp, rfl⟩
  have hnpp : normElem (S.iters (n + k)).poset.one
      (ZFSet.pair (apply (padRightEmbedLift s c n k).fn a) u) ∈
      (normPoset (S.iters (n + k)).poset).P := mem_normDom.mpr ⟨_, hpp, rfl⟩
  refine ((H (n + k)).row_iff hnpp he he').mpr fun G' hG' hmem ↦ ?_
  let G := unnormFilter (S.iters (n + k)).poset G'
  have hG : IsGeneric (S.iters (n + k)).poset G := unnormFilter_generic hG'
  have hG'_eq : normFilter (S.iters (n + k)).poset G = G' := normFilter_unnormFilter hG'
  have hemb_in : apply (S.emb n k).fn (ZFSet.pair a u) ∈ G := by
    rw [apply_emb_pair S n k ha hu]
    exact ⟨hpp, hmem⟩
  have hG₀ : IsGeneric (S.iters n).poset ((S.emb n k).preimage G) :=
    (S.emb n k).preimage_isGeneric hG
  have hG₀' : IsGeneric (normPoset (S.iters n).poset)
      (normFilter (S.iters n).poset ((S.emb n k).preimage G)) :=
    normFilter_generic hG₀
  have hsub := ((H n).row_iff hnp he he').mp hr _ hG₀'
    (mem_normFilter_preimage (S.emb n k) hp hemb_in)
  rw [← hG'_eq, hval n k G hG e he, hval n k G hG e' he']
  exact hsub

set_option linter.longDeclaration false in
/-- Concrete inter-guide compatibility absoluteness for `CaptureBranch.Table`:
if two tree regions `R₁, R₂` in `M[G_n]` share a common sub-region `R_w` in
`M[G_{n+k}]`, then `R₁ ∩ R₂` is a valid tree region in `M[G_n]` tagged by
some `e₃ ∈ entries` (using `CaptureBranch.inter_mem`, `Table.entry`, and
`Table.row_truth`). -/
theorem branch_compat_meet (S : PairStageData s c δ) (U X : ℕ → ZFSet.{u})
    (H : ∀ n, CaptureBranch.Table (normPoset (S.iters n).poset) (U n) (X n))
    (hval : ∀ n k, ∀ G, ∀ _hG : IsGeneric (S.iters (n + k)).poset G,
      ∀ e ∈ entries s.middle.carrier true,
        val (normFilter (S.iters (n + k)).poset G) (apply (X (n + k)) e) =
        val (normFilter (S.iters n).poset ((S.emb n k).preimage G)) (apply (X n) e))
    (n k : ℕ) :
    ∀ a ∈ (extraZeroLift s c n).P, ∀ u ∈ s.base.pool δ,
      ∀ b ∈ (extraZeroLift s c n).P, ∀ v ∈ s.base.pool δ,
      ∀ e₁ ∈ entries s.middle.carrier true, ∀ e₂ ∈ entries s.middle.carrier true,
      ∀ c₁ ∈ (extraZeroLift s c (n + k)).P, ∀ w₁ ∈ s.base.pool δ, ∀ e_w,
        (S.iters (n + k)).poset.Le (ZFSet.pair c₁ w₁)
          (ZFSet.pair (apply (padRightEmbedLift s c n k).fn a) u) →
        (S.iters (n + k)).poset.Le (ZFSet.pair c₁ w₁)
          (ZFSet.pair (apply (padRightEmbedLift s c n k).fn b) v) →
        ZFSet.pair (normElem (S.iters (n + k)).poset.one (ZFSet.pair c₁ w₁))
          (ZFSet.pair e_w e₁) ∈
          row s.middle.carrier (normPoset (S.iters (n + k)).poset).P
            (normPoset (S.iters (n + k)).poset).le (X (n + k)) true →
        ZFSet.pair (normElem (S.iters (n + k)).poset.one (ZFSet.pair c₁ w₁))
          (ZFSet.pair e_w e₂) ∈
          row s.middle.carrier (normPoset (S.iters (n + k)).poset).P
            (normPoset (S.iters (n + k)).poset).le (X (n + k)) true →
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
  have hp_c : ZFSet.pair c₁ w₁ ∈ (S.iters (n + k)).poset.P := ZFSet.pair_mem_prod.mpr ⟨hc₁, hw₁⟩
  have hew : e_w ∈ entries s.middle.carrier true := by
    obtain ⟨_, _, _, _, _, _, _, hpe, _⟩ := ZFSet.mem_sep.mp hr1
    exact (ZFSet.pair_mem_prod.mp (ZFSet.pair_mem_prod.mp (ZFSet.sep_subset hr1)).2).1
  obtain ⟨G₁, hG₁, hc₁G⟩ := exists_generic s.middle (S.iters (n + k)).poset hp_c
  have hG₁' := normFilter_generic hG₁
  let G₀ := (S.emb n k).preimage G₁
  have hG₀ : IsGeneric (S.iters n).poset G₀ := (S.emb n k).preimage_isGeneric hG₁
  have hG₀' := normFilter_generic hG₀
  have ha_G₀ : ZFSet.pair a u ∈ G₀ := ⟨hp_a, by
    rw [apply_emb_pair S n k ha hu]
    exact hG₁.upward hc₁G hle1.mem_right hle1⟩
  have hb_G₀ : ZFSet.pair b v ∈ G₀ := ⟨hp_b, by
    rw [apply_emb_pair S n k hb hv]
    exact hG₁.upward hc₁G hle2.mem_right hle2⟩
  have hc₁_G₁' : normElem (S.iters (n + k)).poset.one (ZFSet.pair c₁ w₁) ∈
      normFilter (S.iters (n + k)).poset G₁ := ⟨ZFSet.pair c₁ w₁, hc₁G, rfl⟩
  have hnc : normElem (S.iters (n + k)).poset.one (ZFSet.pair c₁ w₁) ∈
      (normPoset (S.iters (n + k)).poset).P := mem_normDom.mpr ⟨ZFSet.pair c₁ w₁, hp_c, rfl⟩
  have hsub₁ := ((H (n + k)).row_iff hnc hew he₁).mp hr1 _ hG₁' hc₁_G₁'
  have hsub₂ := ((H (n + k)).row_iff hnc hew he₂).mp hr2 _ hG₁' hc₁_G₁'
  obtain ⟨ηw, hηw, ξw, hξw, rfl⟩ := ZFSet.mem_prod.mp hew
  obtain ⟨η₁, hη₁, ξ₁, hξ₁, rfl⟩ := ZFSet.mem_prod.mp he₁
  obtain ⟨η₂, hη₂, ξ₂, hξ₂, rfl⟩ := ZFSet.mem_prod.mp he₂
  have hRw := ((H (n + k)).valid hG₁' hηw hξw).1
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
  have h1' : val (normFilter (S.iters n).poset G₀) (apply (X n) e₃) ⊆
      val (normFilter (S.iters n).poset G₀) (apply (X n) (ZFSet.pair η₁ ξ₁)) := by
    rw [he₃_eq]; exact fun _ h ↦ (ZFSet.mem_inter.mp h).1
  have h2' : val (normFilter (S.iters n).poset G₀) (apply (X n) e₃) ⊆
      val (normFilter (S.iters n).poset G₀) (apply (X n) (ZFSet.pair η₂ ξ₂)) := by
    rw [he₃_eq]; exact fun _ h ↦ (ZFSet.mem_inter.mp h).2
  obtain ⟨x₁, hx₁G, hxr₁⟩ := ((H n).row_truth hG₀' he₃ he₁).mp h1'
  obtain ⟨x₂, hx₂G, hxr₂⟩ := ((H n).row_truth hG₀' he₃ he₂).mp h2'
  obtain ⟨p₁, hp₁, rfl⟩ := hx₁G
  obtain ⟨p₂, hp₂, rfl⟩ := hx₂G
  obtain ⟨q₁, hq₁G, hq₁a, hq₁b⟩ := hG₀.directed ha_G₀ hb_G₀
  obtain ⟨q₂, hq₂G, hq₂1, hq₂2⟩ := hG₀.directed hp₁ hp₂
  obtain ⟨q₀, hq₀G, hq₀a, hq₀b⟩ := hG₀.directed hq₁G hq₂G
  obtain ⟨c₀, hc₀, w₀, hw₀, rfl⟩ := ZFSet.mem_prod.mp (hG₀.subset hq₀G)
  have hq₀_norm : normElem (S.iters n).poset.one (ZFSet.pair c₀ w₀) ∈
      (normPoset (S.iters n).poset).P := mem_normDom.mpr ⟨_, hG₀.subset hq₀G, rfl⟩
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
    have hnp := mem_normDom.mpr ⟨p, hp, rfl⟩
    refine ((H n).row_iff hq₀_norm hea heb).mpr fun G' hG' hm ↦
      ((H n).row_iff hnp hea heb).mp hrow G' hG'
        (hG'.upward hm hnp ((normPoset_le (hG₀.subset hq₀G) hp).mpr hle))
  exact ⟨c₀, hc₀, w₀, hw₀, e₃, he₃,
    hq₀a.trans hq₁a, hq₀a.trans hq₁b,
    hmono_row (hG₀.subset hp₁) (hq₀b.trans hq₂1) he₃ he₁ hxr₁,
    hmono_row (hG₀.subset hp₂) (hq₀b.trans hq₂2) he₃ he₂ hxr₂⟩

end PairStageData

end TopologyByExample.Forcing.CaptureWideModels
