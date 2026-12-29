/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PairCancellation.TentReturns
public import TopologyByExample.Theorems.PairCancellation.Preserve
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Sparse orbits on a prepared spanning disk

The available small changes can be confined to a neighbourhood
of the disk off the image of the axis. The displacement on that
neighbourhood and the gap between the boundary loop and its image
supply the margins for the perturbation.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology Metric Filter

namespace TopologyByExample.FixedPointIndex.Cancellation.Three

namespace Tent

open Crossing

variable {X : Type} [MetricSpace X] {e : Space → X} {f : X ≃ₜ X}
  {O : Set X} {a b : ℝ} {l : ℝ → ℝ}

variable [CompactSpace X]

/-- After acceleration and separation of the boundary, impose a bound
on the number of visits while keeping both sides in position. -/
theorem sparsify (h : Tent f e O a b l) (he : IsOpenEmbedding e)
    (ho : IsOpen O) (hf : ∀ x ∈ O, f x = x → x = e 0 ∨ x = e (1, 0))
    (hr : Radial f e) (hfast : Fast f e a b)
    (hd : Disjoint (f '' loop e a b l) (loop e a b l)) (N : ℕ) :
    ∃ J : Isotopy X, Supported J (offEnds e O \ f '' source e) ∧
      (∀ x, J.map 1 (f x) = x ↔ f x = x) ∧
      let g := f.trans (J.map 1)
      Tent g e O a b l ∧ Fast g e a b ∧ Disjoint (g '' loop e a b l) (loop e a b l) ∧
        PlaneReturns.Sparse g (disk e a b l) N := by
  obtain ⟨W, hw, hs, hs', hk⟩ := exists_open_between_and_isCompact_closure
    (h.compact_disk he) (open_offEnds e ho) (h.disk_offEnds he)
  have hfree (x : X) (hx : x ∈ closure W) (hy : f.symm x = x) : False :=
    (hs' hx).2 (hf x (hs' hx).1 (f.symm_apply_eq.mp hy).symm)
  obtain ⟨δ, hδ, hgap⟩ := displacement_gap hk f.symm.continuous hfree
  have hL := compact_loop (a := a) (b := b) he h.cont
  obtain ⟨ε, hε, hsep⟩ := (hL.image f.continuous).exists_thickening_subset_open
    hL.isClosed.isOpen_compl hd.subset_compl_right
  have hr' : PlaneReturns.ReturnsIn f (disk e a b l) (W \ f '' source e) N :=
    fun n hn hn' x hx hy ↦ ⟨hs hy, (h.returns he hr hfast N n hn hn' x hx hy).2⟩
  obtain ⟨J, hj, hsmall, hsp⟩ := PlaneReturns.sparse_returns (h.compact_disk he)
    (planar_disk he) (hw.sdiff ((compact_source he).image f.continuous).isClosed)
    hr' (lt_min hδ hε)
  have hax (x) (hx : x ∈ source e) : J.map 1 (f x) = f x :=
    hj.fixed fun hm ↦ hm.2 (mem_image_of_mem f hx)
  refine ⟨J, hj.mono (fun _ hx ↦ ⟨hs' (subset_closure hx.1), hx.2⟩), fun x ↦ ?_,
    h.post hax, hfast.post h.left.le hax, ?_, hsp⟩
  · by_cases hx : f x ∈ W
    · refine iff_of_false (fun heq ↦ ?_) fun heq ↦ hfree _ (subset_closure hx)
        ((f.symm_apply_apply x).trans heq.symm)
      have h' := (lt_min_iff.mp (hsmall 1 (f x))).1
      rw [heq] at h'
      exact h'.not_ge (by simpa using hgap _ (subset_closure hx))
    rw [hj.fixed (fun h ↦ hx h.1)]
  apply disjoint_left.mpr
  rintro _ ⟨x, hx, rfl⟩ hy
  exact hsep (mem_thickening_iff.mpr ⟨f x, mem_image_of_mem f hx,
    (lt_min_iff.mp (hsmall 1 (f x))).2⟩) hy

assert_standard_axioms sparsify

end Tent

end TopologyByExample.FixedPointIndex.Cancellation.Three
