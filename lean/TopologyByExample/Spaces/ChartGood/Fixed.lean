/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ChartGood.End
public import TopologyByExample.Theorems.ChartGood.FixedLong
public import TopologyByExample.Theorems.HomeomorphismGroupProperties

/-!
# A club of common fixed origins on Good’s surface

A countable collection of homeomorphisms preserves longitude along
every vertical over a common club. Far enough out they also preserve
the upper edge and the interior. Continuity then fixes the origin
at the top of each of these verticals.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.ChartGood

open GoodManifold OrdinalCombinatorics TopologicalSpace

variable {D : StageData} (H : Model D)

open Order

private theorem line_eq {a : PositiveIndex} {x : D.Space}
    (h : proj x = positiveCut a) (hx : alt x < 1) : line D a (alt x) = x := by
  cases x with
  | inl p =>
    have he : p.1 = positiveCut a := h
    change line D a p.2.val = inside D (p.1, p.2)
    rw [he, line_inside]
  | inr p => exact (lt_irrefl (1 : ℝ) hx).elim

include H

private theorem fix_origin {a : PositiveIndex} {e : D.Space ≃ₜ D.Space}
    (ht : ∀ t, alt (e (row D t (positiveCut a))) < 1)
    (hu : alt (e (edge D a icoZero)) = 1)
    (h : ∀ t, proj (e (row D t (positiveCut a))) = positiveCut a) :
    e (edge D a icoZero) = edge D a icoZero := by
  let f (t : Ioo (0 : ℝ) 1) := e (row D t (positiveCut a))
  have hf : Tendsto f atTop (𝓝 (e (edge D a icoZero))) :=
    (e.continuous.tendsto _).comp (H.limit a)
  have hg : Tendsto (alt ∘ f) atTop (𝓝[Ioc (0 : ℝ) 1] 1) := by
    have hg := (H.vertical.tendsto _).comp hf
    rw [hu] at hg
    exact tendsto_nhdsWithin_iff.mpr ⟨hg, Eventually.of_forall fun t ↦ alt_mem (f t)⟩
  have hl : Tendsto (line D a ∘ alt ∘ f) atTop (𝓝 (line D a 1)) :=
    (H.line_continuous a 1 ⟨zero_lt_one, le_rfl⟩).tendsto.comp hg
  have he : line D a ∘ alt ∘ f = f := funext fun t ↦ line_eq (h t) (ht t)
  rw [he, line, dite_eq_right (by simp)] at hl
  have : Nonempty (Ioo (0 : ℝ) 1) := (nonempty_Ioo.mpr zero_lt_one).to_subtype
  exact tendsto_nhds_unique hf hl

/-- Countably many homeomorphisms fix the origins over a common club. -/
theorem Model.fixed_club {ι : Type*} [Countable ι] (e : ι → D.Space ≃ₜ D.Space) :
    ∃ C : Set Index, IsClub C ∧ ∀ a : PositiveIndex, a.val ∈ C →
      ∀ i, e i (edge D a icoZero) = edge D a icoZero := by
  choose s hs using fun i ↦ H.keep_strip (e i)
  choose t ht using fun i ↦ H.keep_edge (e i)
  obtain ⟨b, hb⟩ := OpenLongRay.bddAbove_of_countable ((countable_range s).union
    (countable_range t))
  let f (i : ι) := proj ∘ e i ∘ inside D
  have hf (i) : Continuous (f i) :=
    H.proj_continuous.comp ((e i).continuous.comp H.strip.continuous)
  let A := Ici b ∩ ⋂ i, ⋂ v, {x | f i (x, v) = x}
  have ha : IsClosed A := isClosed_Ici.inter (isClosed_iInter fun i ↦
    isClosed_iInter fun v ↦ isClosed_eq ((hf i).comp (continuous_id.prodMk continuous_const))
      continuous_id)
  let U := closure ((Subtype.val : OpenLongRay → LongRay) '' A)
  have hu : ¬ BddAbove U := by
    rintro ⟨d, hd⟩
    obtain ⟨c, hdc⟩ := exists_gt d
    let c' : OpenLongRay := ⟨c, bot_le.trans_lt hdc⟩
    obtain ⟨x, hx, hx'⟩ := family_fixed (fun _ ↦ OpenLongRay.bddAbove_of_countable)
      f hf (fun i v ↦ H.row_escape (e i) v) (max b c')
    have hxa : x ∈ A := ⟨(le_max_left _ _).trans hx, mem_iInter₂.mpr hx'⟩
    have he : x.val ≤ d := hd (subset_closure (mem_image_of_mem _ hxa))
    exact hdc.not_ge (le_trans (show c' ≤ x from (le_max_right _ _).trans hx) he)
  refine ⟨_, isClub_cut_preimage isClosed_closure hu, fun a h i ↦ ?_⟩
  have ha' : positiveCut a ∈ closure A := by
    rw [IsInducing.subtypeVal.closure_eq_preimage_closure_image]
    exact h
  obtain ⟨hba, he⟩ := ha.closure_subset ha'
  exact fix_origin H (hs i _ ((hb (.inl (mem_range_self i))).trans hba))
    (ht i _ ((hb (.inr (mem_range_self i))).trans hba) rfl) (mem_iInter₂.mp he i)

/-- Each self-homeomorphism has a fixed point. -/
theorem Model.homeomorphism_fixed : HomeomorphismFixedPointProperty D.Space := by
  constructor
  intro e
  obtain ⟨C, hc, he⟩ := H.fixed_club (fun _ : Unit ↦ e)
  obtain ⟨a, ha, ha'⟩ := hc.isCofinal (next zero)
  exact ⟨_, he ⟨a, (lt_next _).trans_le ha'⟩ ha ()⟩

end TopologyByExample.ChartGood
