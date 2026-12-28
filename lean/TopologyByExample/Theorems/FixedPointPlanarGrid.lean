/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointStripPlane
public import TopologyByExample.Theorems.FixedPointGridLines
public import TopologyByExample.Theorems.FixedPointSmallGraph
import TopologyByExample.Theorems.FixedPointMoveOffPlane

/-!
# Breaking up intersections of two planar sets

One planar set is fixed, and the other can move by an ambient
isotopy. Make the intersection miss a countable sequence of grids
in the fixed plane. Each step uses the inverse of a motion of grid
lines off the other planar set.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Metric Topology

namespace TopologyByExample.FixedPointIndex.ChartStrip

variable {n : ℕ} {X : Type} [MetricSpace X] [CompactSpace X]
  {e : Space n → X} {K O : Set X}
local notation "D" => (Fin 2 → ℝ)

private theorem planar_grid_step (hm : 4 ≤ 2 + n) (he : IsOpenEmbedding e) (g : X ≃ₜ X)
    (hk : IsCompact K) (hs : K ⊆ range (plane e)) (ho : IsOpen O)
    {B : Set D} (hb : IsCompact B) (hl : OnLines B) (hu : B ⊆ plane e ⁻¹' O)
    {ε : ℝ} (hε : 0 < ε) :
    ∃ H ∈ Isotopy.supportedIn O, (∀ t x, dist (H.map t x) x < ε) ∧
      ∀ x ∈ K, H.map 1 (g x) ∉ plane e '' B := by
  have hf := g.isOpenEmbedding.comp he
  have hsub : g '' K ⊆ range (plane (g ∘ e)) := by
    rintro _ ⟨x, hx, rfl⟩
    obtain ⟨p, rfl⟩ := hs hx
    exact mem_range_self p
  obtain ⟨L, hL, hp, hL'⟩ := plane_compact hf (hk.image g.continuous) hsub
  let := isCompact_iff_compactSpace.mp hb
  have hb' := plane_lines he hb hl
  have hB : range (plane e ∘ ((↑) : B → D)) ⊆ O := range_subset_iff.mpr fun p ↦ hu p.property
  obtain ⟨H, hH, hsmall, hmiss⟩ := hb'.move_off_plane hm
    (hf.comp (splitAxes n).toHomeomorph.isOpenEmbedding) hL hp ho
    (inter_subset_left.trans hB) hε
  refine ⟨H.inverse, Isotopy.inverse_mem_supportedIn hH, fun t x ↦ ?_, fun x hx ↦ ?_⟩
  · change dist ((H.map t).symm x) x < ε
    rw [dist_comm]
    simpa only [Homeomorph.apply_symm_apply] using hsmall t ((H.map t).symm x)
  · rintro ⟨p, hp', heq⟩
    have heq' : H.map 1 (plane e p) = g x := (H.map 1).eq_symm_apply.mp heq
    apply hmiss ⟨p, hp'⟩
    exact hL'.ge (mem_of_eq_of_mem heq' (mem_image_of_mem _ hx))

/-- On a compact patch of the target plane, arrange arbitrarily fine
disjoint square covers for the intersection with the image of K. -/
theorem planar_grid (hm : 4 ≤ 2 + n) (he : IsOpenEmbedding e) (g : X ≃ₜ X)
    (hk : IsCompact K) (hs : K ⊆ range (plane e)) (ho : IsOpen O)
    {Q : Set D} (hq : IsCompact Q) (hu : Q ⊆ plane e ⁻¹' O)
    {ε : ℝ} (hε : 0 < ε) :
    ∃ H ∈ Isotopy.supportedIn O, (∀ t x, dist (H.map t x) x < ε) ∧
      FineSquares (Q ∩ plane e ⁻¹' ((H.map 1 ∘ g) '' K)) := by
  obtain ⟨B, hb, hcover⟩ := planar_grid_lines hq (ho.preimage (plane_continuous he)) hu
  let R (i) := K ×ˢ (plane e '' B i)
  have hr (i) : IsClosed (R i) :=
    hk.isClosed.prod (((hb i).1.image (plane_continuous he)).isClosed)
  have step (F : Isotopy X) (_ : F ∈ Isotopy.supportedIn O) (i) (δ : ℝ) (hδ : 0 < δ) :
      ∃ G ∈ Isotopy.supportedIn O, (∀ t x, dist (G.map t x) x < δ) ∧
        ∀ x, (x, G.map 1 (F.map 1 (g x))) ∉ R i := by
    obtain ⟨G, hG, hd, hg⟩ := planar_grid_step hm he (g.trans (F.map 1)) hk hs ho
      (hb i).1 (hb i).2.2 (hb i).2.1 hδ
    exact ⟨G, hG, hd, fun x h ↦ hg x h.1 h.2⟩
  obtain ⟨H, hH, hsmall, hmiss⟩ :=
    Isotopy.small_graph_avoidance g.continuous O hr step hε
  refine ⟨H, hH, hsmall, hcover _ inter_subset_left fun i ↦ disjoint_left.mpr ?_⟩
  rintro p ⟨-, x, hx, heq⟩ hp
  exact hmiss i x ⟨hx, p, hp, heq.symm⟩

end TopologyByExample.FixedPointIndex.ChartStrip
