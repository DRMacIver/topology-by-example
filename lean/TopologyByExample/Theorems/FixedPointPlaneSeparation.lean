/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointPlanarGrid
public import TopologyByExample.Theorems.FixedPointPlanarMotion
public import TopologyByExample.Theorems.FixedPointPlaneExtension
public import TopologyByExample.Theorems.FixedPointPlanarPatch
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Separating coordinates at planar intersections

First perturb the moving compactum to make its intersections with
the plane miss grids of arbitrarily small mesh. Move the plane in
itself, keeping the new intersections on the plane while breaking
all prescribed equalities in their first coordinate. Both motions
are supported inside any given patch around the contacts.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Metric Topology

namespace TopologyByExample.FixedPointIndex.ChartStrip

variable {n : ℕ} {X : Type} [MetricSpace X] [CompactSpace X]
  {e : Space n → X} {K O : Set X}
local notation "D" => (Fin 2 → ℝ)

/-- In ambient dimension at least four one may perturb the image
of a compact planar set so that each contact with a second compact
planar set avoids a prescribed continuous first coordinate. -/
theorem separate_plane (hm : 4 ≤ 2 + n) (he : IsOpenEmbedding e) (g : X ≃ₜ X)
    {C : Set D} (hc : IsCompact C) (hk : IsCompact K) (hs : K ⊆ range (plane e))
    (ho : IsOpen O) (hu : g '' K ∩ plane e '' C ⊆ O)
    {b : X → ℝ} (hb : Continuous b) {ε : ℝ} (hε : 0 < ε) :
    ∃ H ∈ Isotopy.supportedIn O, (∀ t x, dist (H.map t x) x < ε) ∧
      ∀ x ∈ K, ∀ p ∈ C, H.map 1 (g x) = plane e p → b x ≠ p 0 := by
  have ha := plane_continuous he
  obtain ⟨Q, r, hq, hsub, hr, hnear⟩ :=
    contact_patch ha (hk.image g.continuous) hc ho hu
  obtain ⟨δ, hδ, hext⟩ := extend_planar_motion he hq ho hsub (half_pos hε)
  obtain ⟨H, hH, hd, hgrid⟩ := planar_grid hm he g hk hs ho hq hsub
    (lt_min hr (half_pos hε))
  let g' := g.trans (H.map 1)
  let J := Q ∩ plane e ⁻¹' (g' '' K)
  have hj : IsCompact J := hq.inter_right ((hk.image g'.continuous).isClosed.preimage ha)
  have hint (x) (hx : x ∈ K) (p) (hp : p ∈ C) (heq : g' x = plane e p) :
      p ∈ interior Q := by
    apply hnear _ (mem_image_of_mem g hx) p hp
    rw [← heq]
    exact lt_of_lt_of_le (hd 1 (g x)) (min_le_left _ _)
  have hinside : C ∩ J ⊆ interior Q := by
    rintro p ⟨hp, -, x, hx, heq⟩
    exact hint x hx p hp heq
  obtain ⟨F, hf, hfd, hmiss⟩ := hgrid.avoid_part hj (hc.inter_right hj.isClosed)
    inter_subset_right isOpen_interior hinside (hb.comp (g'.symm.continuous.comp ha)) hδ
  have hfq : F ∈ Isotopy.supportedIn Q :=
    fun t p hp ↦ hf t p (fun h ↦ hp (interior_subset h))
  obtain ⟨G, hG, hgd, hG'⟩ := hext F hfq hfd
  refine ⟨H.trans G, Isotopy.trans_mem_supportedIn hH hG, fun t x ↦ ?_,
    fun x hx p hp heq hbx ↦ ?_⟩
  · apply lt_of_le_of_lt (dist_triangle _ (H.map t x) _)
    exact (add_lt_add (hgd _ _) ((hd t x).trans_le (min_le_right _ _))).trans_eq
      (add_halves ε)
  · let q := (F.map 1).symm p
    have hpq : F.map 1 q = p := (F.map 1).apply_symm_apply p
    have hxq : g' x = plane e q := by
      apply (G.map 1).injective
      rw [hG', hpq]
      exact heq
    have hq' : q ∈ Q := by
      by_contra h
      have hqp := (hfq 1 q h).symm.trans hpq
      exact h (interior_subset (hint _ hx _ (hqp.symm ▸ hp) hxq))
    have hqj : q ∈ J := ⟨hq', x, hx, hxq⟩
    have hval : F.map 1 q 0 = b (g'.symm (plane e q)) := by
      rw [hpq, ← hxq, g'.symm_apply_apply, hbx]
    obtain ⟨hnot, hfix⟩ := hmiss q hqj hval
    exact hnot ⟨(hfix 1).symm.trans hpq ▸ hp, hqj⟩

assert_standard_axioms separate_plane

end TopologyByExample.FixedPointIndex.ChartStrip
