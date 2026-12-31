/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PairCancellation.Boundary.Both
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Sparse returns through the interior

In imposing the visit bound, keep the image of the whole
boundary fixed. Take the new postcomposition small enough
that the image of the disk still misses the boundary.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.FixedPointIndex.Cancellation.Three

open Crossing Tent Boundary Metric

variable {X : Type} [MetricSpace X] [CompactSpace X] {e : Space → X}
  {f : X ≃ₜ X} {a b : ℝ} {l : ℝ → ℝ} {O : Set X} {N : ℕ}

omit [CompactSpace X] in
private theorem small_post {K V : Set X} {J : Isotopy X} {δ : ℝ}
    (hv : V ⊆ K) (hj : Supported J V)
    (hg : ∀ x ∈ K, δ ≤ dist (f.symm x) x)
    (hd : 0 < δ) (hs : ∀ x, dist (J.map 1 x) x < δ) (x : X) :
    J.map 1 (f x) = x ↔ f x = x := by
  by_cases hx : f x ∈ V
  · have hgap : δ ≤ dist x (f x) := by simpa using hg _ (hv hx)
    refine iff_of_false (fun he ↦ ?_) (fun he ↦ ?_)
    · have h' := hs (f x)
      rw [he] at h'
      exact h'.not_ge hgap
    rw [he, dist_self] at hgap
    exact hd.not_ge hgap
  rw [hj.fixed hx]

/-- Restore the sparse visit bound with both boundary separations.
The initial values on the boundary and the full axis are fixed. -/
theorem Tent.sparse_edges (T : Tent f e O a b l) (h : Patch f e O)
    (hfast : Fast f e a b) (hl : Disjoint (f '' loop e a b l) (disk e a b l))
    (hd : Disjoint (f '' disk e a b l) (loop e a b l)) (N : ℕ) :
    ∃ g, Change f g O ∧ EqOn g f (source e ∪ loop e a b l) ∧ Prepared g e O a b l N ∧
      Disjoint (g '' loop e a b l) (disk e a b l) ∧
      Disjoint (g '' disk e a b l) (loop e a b l) := by
  let D := disk e a b l
  let L := loop e a b l
  have hk : IsCompact D := T.compact_disk h.chart
  have hL : IsCompact L := compact_loop h.chart T.cont
  have ho := (open_offEnds e h.region).sdiff (hL.image f.continuous).isClosed
  have hu : D ⊆ offEnds e O \ f '' L :=
    subset_inter (T.disk_offEnds h.chart) hl.symm.subset_compl_right
  obtain ⟨W, hw, hs, hs', hW⟩ := exists_open_between_and_isCompact_closure hk ho hu
  obtain ⟨δ, hδ, hgap⟩ := displacement_gap hW f.symm.continuous
    fun x hx h' ↦ h.free x (hs' hx).1 (f.symm_apply_eq.mp h').symm
  obtain ⟨ε, hε, hsep⟩ := (hk.image f.continuous).exists_thickening_subset_open
    hL.isClosed.isOpen_compl hd.subset_compl_right
  have hr : PlaneReturns.ReturnsIn f D (W \ f '' source e) N :=
    fun n hn hm x hx hy ↦ ⟨hs hy, (T.returns h.chart h.radial hfast N n hn hm x hx hy).2⟩
  obtain ⟨J, hj, hsmall, hsp⟩ := PlaneReturns.sparse_returns hk
    (planar_disk h.chart) (hw.sdiff ((compact_source h.chart).image f.continuous).isClosed)
    hr (lt_min hδ hε)
  have hx : W \ f '' source e ⊆ closure W := fun _ hv ↦ subset_closure hv.1
  have hfix := small_post hx hj hgap hδ fun x ↦ (lt_min_iff.mp (hsmall 1 x)).1
  have hsupp : Supported J (offEnds e O) := hj.mono fun _ hv ↦ (hs' (hx hv)).1
  have hc : Change f (f.trans (J.map 1)) O :=
    ⟨J, Preserves.of_post hsupp sdiff_subset h.free hfix, rfl⟩
  have heq : EqOn (f.trans (J.map 1)) f (source e ∪ L) := by
    rintro x (hx' | hx')
    · exact hj.fixed fun h' ↦ h'.2 (mem_image_of_mem _ hx')
    exact hj.fixed fun h' ↦ (hs' (hx h')).2 (mem_image_of_mem _ hx')
  have hg : Disjoint ((f.trans (J.map 1)) '' L) D := by
    rwa [image_congr (heq.mono subset_union_right)]
  have hax := heq.mono subset_union_left
  refine ⟨_, hc, heq, ⟨h.change hc, T.of_agree hax, hfast.of_agree T.left.le hax,
    hg.mono_right (loop_sub T.heights), hsp⟩, hg, disjoint_left.mpr ?_⟩
  rintro _ ⟨x, hx', rfl⟩ hy
  exact hsep (mem_thickening_iff.mpr ⟨f x, mem_image_of_mem f hx',
    (lt_min_iff.mp (hsmall 1 (f x))).2⟩) hy

/-- Given a prepared map, clear both edges and restore the visit
bound for any desired time window, preserving the map on the axis. -/
theorem Prepared.boundary (h : Prepared f e O a b l N) (hi : MapsTo f.symm O O)
    (M : ℕ) : ∃ g, Change f g O ∧ EqOn g f (source e) ∧ Prepared g e O a b l M ∧
      Disjoint (g '' loop e a b l) (disk e a b l) ∧
      Disjoint (g '' disk e a b l) (loop e a b l) := by
  obtain ⟨k, hk, heq, hd, hl⟩ := h.toTent.clear_both h.toPatch hi h.fast h.separate
  obtain ⟨g, hg, heq', hp, h₁, h₂⟩ := (h.toTent.of_agree heq).sparse_edges
    (h.toPatch.change hk) (h.fast.of_agree h.left.le heq) hd hl M
  exact ⟨g, hk.trans hg, (heq'.mono subset_union_left).trans heq, hp, h₁, h₂⟩

assert_standard_axioms Tent.sparse_edges
assert_standard_axioms Prepared.boundary

end TopologyByExample.FixedPointIndex.Cancellation.Three
