/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.WideStageFan

/-!
# Concrete `hmono_new` and `hcompat_new` for Laver-fan (`L`) steps

Mirroring `WideStageTreeCompat.lean` for `CaptureIteration.Table` (zero
`sorry`, zero `GuideFixed`):

1. `PairStageData.fan_mono`: forward monotonicity of `CaptureIteration.Table`
   comparison rows along `S.emb n k` whenever evaluations agree along the
   preimage generic filter.
2. `PairStageData.fan_compat_meet`: inter-guide compatibility absoluteness
   for two Laver trees via `CaptureFan.Stem.restrict`, `CaptureFan.Stem.inter`,
   `Table.entry`, and `Table.row_truth`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CaptureVertices CapturePatterns CaptureEvents CaptureStart
open CaptureIteration CaptureIteration.Plan CaptureTheta CaptureFan CaptureWide

variable {s : WideSource.{u}} {c : Construction s.ground.carrier} {δ : ZFSet.{u}}

namespace PairStageData

/-- Helper: `apply (S.emb n k).fn (pair a u) = pair (apply (padRightEmbedLift n k).fn a) u`. -/
private theorem apply_emb_pair_fan (S : PairStageData s c δ) (n k : ℕ)
    {a u : ZFSet.{u}} (ha : a ∈ (extraZeroLift s c n).P) (hu : u ∈ s.base.pool δ) :
    apply (S.emb n k).fn (ZFSet.pair a u) =
      ZFSet.pair (apply (padRightEmbedLift s c n k).fn a) u :=
  PairIter.apply_padGraph (S.iters n) (S.iters (n + k)) (padRightEmbedLift s c n k) ha hu

set_option linter.longDeclaration false in
/-- Concrete forward monotonicity of `CaptureIteration.Table` comparison rows
along `S.emb n k` whenever evaluations agree along the preimage filter. -/
theorem fan_mono (S : PairStageData s c δ) (m : ZFSet.{u}) (U X : ℕ → ZFSet.{u})
    (L : ∀ n, CaptureIteration.Table (normPoset (S.iters n).poset) m (U n) (X n) true)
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
  refine ((L (n + k)).row_iff hnpp he he').mpr fun G' hG' hmem ↦ ?_
  let G := unnormFilter (S.iters (n + k)).poset G'
  have hG : IsGeneric (S.iters (n + k)).poset G := unnormFilter_generic hG'
  have hG'_eq : normFilter (S.iters (n + k)).poset G = G' := normFilter_unnormFilter hG'
  have hemb_in : apply (S.emb n k).fn (ZFSet.pair a u) ∈ G := by
    rw [apply_emb_pair_fan S n k ha hu]
    exact ⟨hpp, hmem⟩
  have hG₀ : IsGeneric (S.iters n).poset ((S.emb n k).preimage G) :=
    (S.emb n k).preimage_isGeneric hG
  have hG₀' : IsGeneric (normPoset (S.iters n).poset)
      (normFilter (S.iters n).poset ((S.emb n k).preimage G)) :=
    normFilter_generic hG₀
  have hsub := ((L n).row_iff hnp he he').mp hr _ hG₀'
    ⟨ZFSet.pair a u, ⟨hp, hemb_in⟩, rfl⟩
  rw [← hG'_eq, hval n k G hG e he, hval n k G hG e' he']
  exact hsub

set_option linter.longDeclaration false in
/-- Concrete inter-guide compatibility absoluteness for `CaptureIteration.Table`:
if two Laver trees `T₁, T₂` in `M[G_n]` share a common sub-tree `T_w` in
`M[G_{n+k}]`, restricting `T₁` and `T₂` above `stem T_w` and intersecting
via `CaptureFan.Stem.inter` yields a common sub-tree tagged by some
`e₃ ∈ entries` in `M[G_n]`. -/
theorem fan_compat_meet (S : PairStageData s c δ) (m : ZFSet.{u}) (U X : ℕ → ZFSet.{u})
    (L : ∀ n, CaptureIteration.Table (normPoset (S.iters n).poset) m (U n) (X n) true)
    (hval : ∀ n k, ∀ G, ∀ _hG : IsGeneric (S.iters (n + k)).poset G,
      ∀ e ∈ entries s.middle.carrier true,
        val (normFilter (S.iters (n + k)).poset G) (apply (X (n + k)) e) =
        val (normFilter (S.iters n).poset ((S.emb n k).preimage G)) (apply (X n) e))
    (hstem_sub : ∀ n k, ∀ G, ∀ hG : IsGeneric (S.iters (n + k)).poset G,
      ∀ T₁ ∈ ((L n).fan.system (normFilter_generic ((S.emb n k).preimage_isGeneric hG))).poset.P,
      ∀ T₂ ∈ ((L n).fan.system (normFilter_generic ((S.emb n k).preimage_isGeneric hG))).poset.P,
      ∀ Tw ∈ ((L (n + k)).fan.system (normFilter_generic hG)).poset.P,
        Tw ⊆ T₁ → Tw ⊆ T₂ →
        ∃ T₃ ∈ ((L n).fan.system (normFilter_generic ((S.emb n k).preimage_isGeneric hG))).poset.P,
          T₃ ⊆ T₁ ∧ T₃ ⊆ T₂)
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
  have hew : e_w ∈ entries s.middle.carrier true :=
    (ZFSet.pair_mem_prod.mp (ZFSet.pair_mem_prod.mp (ZFSet.sep_subset hr1)).2).1
  obtain ⟨G₁, hG₁, hc₁G⟩ := exists_generic s.middle (S.iters (n + k)).poset hp_c
  have hG₁' := normFilter_generic hG₁
  let G₀ := (S.emb n k).preimage G₁
  have hG₀ : IsGeneric (S.iters n).poset G₀ := (S.emb n k).preimage_isGeneric hG₁
  have hG₀' := normFilter_generic hG₀
  have ha_G₀ : ZFSet.pair a u ∈ G₀ := ⟨hp_a, by
    rw [apply_emb_pair_fan S n k ha hu]
    exact hG₁.upward hc₁G hle1.mem_right hle1⟩
  have hb_G₀ : ZFSet.pair b v ∈ G₀ := ⟨hp_b, by
    rw [apply_emb_pair_fan S n k hb hv]
    exact hG₁.upward hc₁G hle2.mem_right hle2⟩
  have hc₁_G₁' : normElem (S.iters (n + k)).poset.one (ZFSet.pair c₁ w₁) ∈
      normFilter (S.iters (n + k)).poset G₁ := ⟨ZFSet.pair c₁ w₁, hc₁G, rfl⟩
  have hnc : normElem (S.iters (n + k)).poset.one (ZFSet.pair c₁ w₁) ∈
      (normPoset (S.iters (n + k)).poset).P := mem_normDom.mpr ⟨ZFSet.pair c₁ w₁, hp_c, rfl⟩
  have hsub₁ := ((L (n + k)).row_iff hnc hew he₁).mp hr1 _ hG₁' hc₁_G₁'
  have hsub₂ := ((L (n + k)).row_iff hnc hew he₂).mp hr2 _ hG₁' hc₁_G₁'
  rw [hval n k G₁ hG₁ e₁ he₁] at hsub₁
  rw [hval n k G₁ hG₁ e₂ he₂] at hsub₂
  have hT₁ := (L n).condition hG₀' he₁
  have hT₂ := (L n).condition hG₀' he₂
  have hTw := (L (n + k)).condition hG₁' hew
  obtain ⟨T₃, hT₃, hT₃1, hT₃2⟩ := hstem_sub n k G₁ hG₁ _ hT₁ _ hT₂ _ hTw hsub₁ hsub₂
  obtain ⟨e₃, he₃, he₃_eq⟩ := (L n).entry hG₀' hT₃
  have h1' : val (normFilter (S.iters n).poset G₀) (apply (X n) e₃) ⊆
      val (normFilter (S.iters n).poset G₀) (apply (X n) e₁) := he₃_eq ▸ hT₃1
  have h2' : val (normFilter (S.iters n).poset G₀) (apply (X n) e₃) ⊆
      val (normFilter (S.iters n).poset G₀) (apply (X n) e₂) := he₃_eq ▸ hT₃2
  obtain ⟨x₁, hx₁G, hxr₁⟩ := ((L n).row_truth hG₀' he₃ he₁).mp h1'
  obtain ⟨x₂, hx₂G, hxr₂⟩ := ((L n).row_truth hG₀' he₃ he₂).mp h2'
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
    refine ((L n).row_iff hq₀_norm hea heb).mpr fun G' hG' hm ↦
      ((L n).row_iff hnp hea heb).mp hrow G' hG'
        (hG'.upward hm hnp ((normPoset_le (hG₀.subset hq₀G) hp).mpr hle))
  exact ⟨c₀, hc₀, w₀, hw₀, e₃, he₃,
    hq₀a.trans hq₁a, hq₀a.trans hq₁b,
    hmono_row (hG₀.subset hp₁) (hq₀b.trans hq₂1) he₃ he₁ hxr₁,
    hmono_row (hG₀.subset hp₂) (hq₀b.trans hq₂2) he₃ he₂ hxr₂⟩

/-- Unconditional proof of the `hstem_sub` premise of `fan_compat_meet`:
if two Laver trees `T₁, T₂` in `F₀` share a common sub-tree `T_w` in `F₁`,
restricting `T₁` and `T₂` above `stem T_w` via `Stem.cone` and intersecting
via `Stem.inter` produces a common sub-tree `T₃ ∈ F₀.poset.P`. -/
theorem fan_stem_sub {V₀ V₁ : Set ZFSet.{u}} [TransitiveModel V₀] [TransitiveModel V₁]
    (F₀ : CaptureFan.System V₀) (F₁ : CaptureFan.System V₁)
    {T₁ T₂ Tw : ZFSet.{u}} (hT₁ : T₁ ∈ F₀.poset.P) (hT₂ : T₂ ∈ F₀.poset.P)
    (hTw : Tw ∈ F₁.poset.P) (h1 : Tw ⊆ T₁) (h2 : Tw ⊆ T₂) :
    ∃ T₃ ∈ F₀.poset.P, T₃ ⊆ T₁ ∧ T₃ ⊆ T₂ := by
  obtain ⟨hL₁, s₁, hs₁⟩ := F₀.mem_poset.mp hT₁
  obtain ⟨hL₂, s₂, hs₂⟩ := F₀.mem_poset.mp hT₂
  obtain ⟨hLw, sw, hsw⟩ := F₁.mem_poset.mp hTw
  have hsub₁ := (hsw.laver hLw.2.1).subset_of_tree_subset hL₁.2.1 h1 (hs₁.laver hL₁.2.1)
  have hsub₂ := (hsw.laver hLw.2.1).subset_of_tree_subset hL₂.2.1 h2 (hs₂.laver hL₂.2.1)
  obtain ⟨hle₁, hc₁⟩ := hs₁.cone hT₁ (h1 hsw.1) hsub₁
  obtain ⟨hle₂, hc₂⟩ := hs₂.cone hT₂ (h2 hsw.1) hsub₂
  obtain ⟨hT₃, -⟩ := hc₁.inter (F₀.le_iff.mp hle₁).1 hc₂ (F₀.le_iff.mp hle₂).1
  exact ⟨laverSubtree T₁ sw ∩ laverSubtree T₂ sw, hT₃,
    fun _ hx ↦ laverSubtree_subset _ _ (ZFSet.mem_inter.mp hx).1,
    fun _ hx ↦ laverSubtree_subset _ _ (ZFSet.mem_inter.mp hx).2⟩

end PairStageData

end TopologyByExample.Forcing.CaptureWideModels
