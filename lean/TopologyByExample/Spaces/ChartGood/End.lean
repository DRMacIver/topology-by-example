/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ChartGood.Longitude
public import TopologyByExample.Spaces.ChartGood.Factor
public import TopologyByExample.Spaces.LongCircle

/-!
# Homeomorphisms preserve the strip far out

Images of bounded initial regions are bounded by separability.
If a late horizontal point moved to the edge, stabilization would
send a connected final horizontal segment into the ordinal cuts.
Its image would have bounded longitude, a contradiction.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.ChartGood

open GoodManifold OrdinalCombinatorics TopologicalSpace

variable {D : StageData} (H : Model D)

variable (e : D.Space ≃ₜ D.Space)

private theorem edge_base {p : D.Space} (hp : alt p = 1) :
    ∃ a : PositiveIndex, base p = cut a.val := by
  cases p with
  | inl p => exact (p.2.property.2.ne hp).elim
  | inr p => exact ⟨p.1, rfl⟩

include H

/-- A homeomorphism eventually moves every point beyond any prescribed
longitude. -/
theorem Model.escape (b : OpenLongRay) :
    ∃ a : OpenLongRay, ∀ x, a ≤ proj x → b < proj (e x) := by
  obtain ⟨A, hc, hs⟩ := prefix_countable D b
  let u := proj ∘ e.symm
  have hu : Continuous u := H.proj_continuous.comp e.symm.continuous
  obtain ⟨c, h⟩ := OpenLongRay.bddAbove_of_countable (hc.image u)
  obtain ⟨a, hca⟩ := exists_gt c
  refine ⟨a, fun x hx ↦ lt_of_not_ge fun hn ↦ ?_⟩
  have hl : u (e x) ∈ Iic c := closure_minimal (show u '' A ⊆ Iic c from h)
    isClosed_Iic (image_closure_subset_closure_image hu ⟨e x, hs hn, rfl⟩)
  simp only [u, comp_apply, Homeomorph.symm_apply_apply] at hl
  exact hca.not_ge (hx.trans hl)

/-- On every horizontal line the image tends to the long end. -/
theorem Model.row_escape (t : Ioo (0 : ℝ) 1) :
    Tendsto (proj ∘ e ∘ row D t) atTop atTop := by
  apply tendsto_atTop.2
  intro b
  obtain ⟨a, ha⟩ := H.escape e b
  exact (eventually_ge_atTop a).mono fun x hx ↦ (ha (row D t x) hx).le

/-- On a uniform final strip no interior point moves to the upper edge. -/
theorem Model.keep_strip :
    ∃ a : OpenLongRay, ∀ x ≥ a, ∀ t : Ioo (0 : ℝ) 1, alt (e (row D t x)) < 1 := by
  obtain ⟨a, ha⟩ := H.stable (H.vertical.comp e.continuous) isClosed_diagonal.isGδ
  refine ⟨a, fun x hx t ↦ (alt_mem _).2.lt_of_ne fun he ↦ ?_⟩
  let g := base ∘ e ∘ row D t
  have hg : Continuous g := H.horizontal.comp (e.continuous.comp (H.row_continuous t))
  have ht := (isPreconnected_Ici (a := a)).image g hg.continuousOn
  obtain ⟨B, hb⟩ := Band.beyond (proj (e (row D t x)))
  obtain ⟨y, hy, hy'⟩ := ((eventually_ge_atTop a).and
    ((H.row_escape e t).eventually (eventually_ge_atTop (positiveCut B.stop)))).exists
  have hleft : B.left ∈ Icc (g x) (g y) :=
    ⟨hb.le, ((B.ordered.trans B.after).le.trans hy')⟩
  obtain ⟨z, hz, hze⟩ := ht.Icc_subset (mem_image_of_mem g hx) (mem_image_of_mem g hy) hleft
  obtain ⟨c, hc⟩ := edge_base (p := e (row D t z)) ((ha z x hz hx t).trans he)
  exact B.no_cut c ((hc.symm.trans hze).symm ▸ (left_mem_Icc.mpr B.ordered.le))

/-- Conversely an upper-edge point sufficiently far out stays on the edge. -/
theorem Model.keep_edge :
    ∃ a : OpenLongRay, ∀ x, a ≤ proj x → alt x = 1 → alt (e x) = 1 := by
  obtain ⟨b, hb⟩ := H.keep_strip e.symm
  obtain ⟨a, ha⟩ := H.escape e b
  refine ⟨a, fun x hx he ↦ (alt_mem _).2.eq_or_lt.resolve_right fun h ↦ ?_⟩
  obtain ⟨p, hp⟩ := (height_lt_one_iff (e x)).mp h
  have he' : inside D p = e x := hp
  have hp' : b ≤ p.1 := (ha x hx).le.trans_eq (congrArg proj he'.symm)
  have hl := hb p.1 hp' p.2
  change alt (e.symm (inside D p)) < 1 at hl
  rw [he', Homeomorph.symm_apply_apply, he] at hl
  exact lt_irrefl _ hl

end TopologyByExample.ChartGood
