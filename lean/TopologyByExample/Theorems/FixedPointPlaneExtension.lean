/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointStripPlane
public import TopologyByExample.Theorems.FixedPointCompactExtension
public import TopologyByExample.Theorems.FixedPointIsotopyProduct

/-!
# Extending a motion of the coordinate plane

The image of the support has a compact product neighbourhood in
the given open patch. Taper the planar motion in the transverse
directions and extend across the complement of the chart.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Metric Topology

namespace TopologyByExample.FixedPointIndex.ChartStrip

variable {n : ℕ} {X : Type} [MetricSpace X] {e : Space n → X}
local notation "D" => (Fin 2 → ℝ)
local notation "W" => (Fin n → ℝ)

/-- Sufficiently small motions on a compact part of the plane extend to
small motions of the ambient space in any prescribed open neighbourhood. -/
theorem extend_planar_motion (he : IsOpenEmbedding e)
    {Q : Set D} (hq : IsCompact Q) {O : Set X} (ho : IsOpen O) (hu : Q ⊆ plane e ⁻¹' O)
    {ε : ℝ} (hε : 0 < ε) :
    ∃ δ : ℝ, 0 < δ ∧ ∀ F ∈ Isotopy.supportedIn Q, (∀ t x, dist (F.map t x) x < δ) →
      ∃ H ∈ Isotopy.supportedIn O, (∀ t y, dist (H.map t y) y < ε) ∧
        ∀ t p, H.map t (plane e p) = plane e (F.map t p) := by
  let d : (D × W) ≃ₜ Space n :=
    ((Homeomorph.finTwoArrow (X := ℝ)).prodCongr (Homeomorph.refl W)).trans
      (Homeomorph.prodAssoc ℝ ℝ W)
  let a := e ∘ d
  have ha : IsOpenEmbedding a := he.comp d.isOpenEmbedding
  have hsub : Q ×ˢ ({0} : Set W) ⊆ a ⁻¹' O := by
    rintro ⟨p, w⟩ ⟨hp, hw⟩
    change w = 0 at hw
    subst w
    exact hu hp
  obtain ⟨r, hr, hnear⟩ := (hq.prod isCompact_singleton).exists_cthickening_subset_open
    (ho.preimage ha.continuous) hsub
  have hbox : a '' (Q ×ˢ closedBall 0 r) ⊆ O := by
    rintro _ ⟨⟨p, w⟩, ⟨hp, hw⟩, rfl⟩
    apply hnear
    refine mem_cthickening_of_dist_le _ (p, 0) _ _ ⟨hp, rfl⟩ ?_
    rw [Prod.dist_eq, dist_self]
    exact max_le hr.le (mem_closedBall.mp hw)
  obtain ⟨δ, hδ, hg⟩ := extend_small_isotopy ha (hq.prod (isCompact_closedBall 0 r)) hε
  refine ⟨δ, hδ, fun F hf hsmall ↦ ?_⟩
  obtain ⟨G, hG, hG', hGeq⟩ := Isotopy.product_extension hf hsmall (0 : W) hr
  obtain ⟨H, hH, hH', hHeq⟩ := hg G hG hG'
  refine ⟨H, fun t x hx ↦ hH t x (mt (@hbox x) hx), hH', fun t p ↦ ?_⟩
  exact (hHeq t (p, 0)).trans (congrArg a (hGeq t p))

end TopologyByExample.FixedPointIndex.ChartStrip
