/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Elementary.GoodHeights
public import TopologyByExample.Forcing.Capture.Signs.SignedGuides.RowHeights
public import TopologyByExample.Forcing.Capture.Iteration.Wide.Present

/-!
# Applying the grade inequality at models with a generic pattern

At the common height the initial signs pass all tests from the
prepared model on the old test algebra. To obtain splitting after a
ccc prefix it suffices to transfer that assertion to the lifted
model, even with a smaller pool. The iteration and the proof of
transfer may require any parameters from the two extensions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CaptureSmall

open TransitiveModel Elementary GuidedIter CapturePatterns CaptureFrame Capture.Trace Check Filter

variable {M : CTM.{u}} {D θ A B S X Z r s T σ : ZFSet.{u}} {hD : D ∈ M.carrier}
  {G H : Set ZFSet.{u}} {hg : IsGeneric (prep hD true) G}
  {P : ForcingPoset (M.extend _ hg).carrier}

/-- At the start, the original choice of signs supplies the entire
model trace of the grade inequality. -/
theorem Origin.Rows.initial (h : Origin.Rows M.carrier S B r Z)
    (a : GoodModel M hD hg θ) (hr : r ∈ a.K) :
    Graded S B (a.K ∩ B) S (apply Z a.height) := by
  rw [a.trace h.ranked.mem]
  exact h.in_model a.hK₀ ((a.inter_ground _).mp ⟨hr, h.ranked.graph⟩)

/-- Heights of models carrying generic patterns are stationary even
after the ccc forcing and with parameters from both extensions. -/
theorem frequent_markers (hc : HasCCC (M.extend _ hg).carrier P) (hh : IsGeneric P H)
    (hσ : σ ∈ M.carrier) (hst : IsStationaryIn M.carrier σ)
    (ha : A ∈ (M.extend _ hg).carrier) (ht : T ∈ ((M.extend _ hg).extend _ hh).carrier) :
    ∃ᶠ δ in clubs ((M.extend _ hg).extend _ hh).carrier,
      ∃ θ, ∃ a : GoodModel M hD hg θ, a.height ∈ σ ∧ ForcingModel P θ a.K ∧
        A ∈ a.K ∧
        T ∈ genericSubmodel P a.K H ∧ a.height = δ := by
  rintro ⟨C, hC, hc', he⟩
  obtain ⟨θ, a, hδ, hm, ha', ht', hd⟩ := exists_goodModel_club hc hh hσ hst ha ht hC hc'
  exact he _ hd ⟨θ, a, hδ, hm, ha', ht', rfl⟩

/-- Test the grades only on models with generic patterns. -/
theorem PointRows.of_markers (hc : HasCCC (M.extend _ hg).carrier P) (hh : IsGeneric P H)
    (hσ : σ ∈ M.carrier) (hst : IsStationaryIn M.carrier σ)
    (hr : Ranked ((M.extend _ hg).extend _ hh).carrier B s)
    (ha : A ∈ (M.extend _ hg).carrier) (ht : T ∈ ((M.extend _ hg).extend _ hh).carrier)
    (h : ∀ θ, ∀ a : GoodModel M hD hg θ, a.height ∈ σ → ForcingModel P θ a.K →
      A ∈ a.K →
      T ∈ genericSubmodel P a.K H → ∃ Y, ZFSet.omega ⊆ Y ∧
        Graded S B (genericSubmodel P a.K H ∩ B) Y (apply Z a.height)) :
    PointRows S B (aleph1In ((M.extend _ hg).extend _ hh).carrier) Z := by
  apply of_models hr
  refine (frequent_markers hc hh hσ hst ha (pair_mem ht hr.graph)).mono ?_
  rintro δ ⟨θ, a, hδ, hm, ha', hts, rfl⟩
  have hk := hm.lift_countable hc hh a.hK.countable
  obtain ⟨ht', hs⟩ := hk.unpair hts
  obtain ⟨Y, hy, he⟩ := h θ a hδ hm ha' ht'
  exact ⟨θ, _, Y, hk, hs, a.height_after hm hc hh, hy, he⟩

/-- Once the grades for model tests transfer from the start to this
prefix, the fixed rows split every infinite subset of the naturals
in its extension. -/
theorem Origin.Rows.splitsAt (h : Origin.Rows M.carrier S (tests M.carrier X S) r Z)
    (hσ : σ ∈ M.carrier) (hst : IsStationaryIn M.carrier σ)
    (hc : HasCCC (M.extend _ hg).carrier P) (hh : IsGeneric P H)
    (hp : CaptureModels.Present M.carrier ((M.extend _ hg).extend _ hh).carrier X S)
    (ha : A ∈ (M.extend _ hg).carrier) (ht : T ∈ ((M.extend _ hg).extend _ hh).carrier)
    (transfer : ∀ θ, ∀ a : GoodModel M hD hg θ, a.height ∈ σ → ForcingModel P θ a.K →
      A ∈ a.K →
      r ∈ a.K → T ∈ genericSubmodel P a.K H →
      Graded S (tests M.carrier X S) (a.K ∩ tests M.carrier X S) S (apply Z a.height) →
      let B := tests ((M.extend _ hg).extend _ hh).carrier X S
      ∃ Y, ZFSet.omega ⊆ Y ∧ Graded S B (genericSubmodel P a.K H ∩ B) Y (apply Z a.height)) :
    SplitsAt ((M.extend _ hg).extend _ hh).carrier Z := by
  have hs := hp.base.stored hp.ch
  obtain ⟨s, hs', hi⟩ := hs.size
  apply PointRows.splits_ch _ hp.base hp.sections hp.ch
  have hr := subset_genericExtension _ hg.one_mem h.ranked.graph
  refine PointRows.of_markers hc hh hσ hst ⟨hs.tests, hs', hi⟩ (pair_mem ha hr) ht ?_
  intro θ a hδ hm har ht'
  obtain ⟨ha', hr'⟩ := a.hK.unpair har
  exact transfer θ a hδ hm ha' hr' ht' (h.initial a hr')

end TopologyByExample.Forcing.CaptureSmall
