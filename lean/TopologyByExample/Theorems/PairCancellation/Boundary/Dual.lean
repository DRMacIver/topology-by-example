/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PairCancellation.Boundary.Second
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Separating the inverse images as well

The image of the raised edge can be included among the
protected axes for the inverse correction. Inverting the
result then keeps the forward values on both sides of the
disk exactly as they were.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.FixedPointIndex.Cancellation.Three

open Tent Crossing Boundary

variable {X : Type} [MetricSpace X] {e : Space → X} {f g : X ≃ₜ X}
  {a b : ℝ} {l : ℝ → ℝ} {O : Set X} {P Q : Isotopy X}

theorem Change.backward (h : Change f g O) (hi : MapsTo f.symm O O) :
    MapsTo g.symm O O := by
  obtain ⟨J, hJ, rfl⟩ := h
  exact hi.comp (Isotopy.mapsTo_supportedIn (Isotopy.inverse_mem_supportedIn hJ.support) 1)

theorem Patch.reverse_pair (h : Patch f e O) (hp : Supported P (offEnds e O))
    (hq : Supported Q (offEnds e O))
    (heq : ∀ x, Q.map 1 (f.symm (P.map 1 x)) = x ↔ f.symm x = x) :
    Change f (((P.map 1).trans f.symm).trans (Q.map 1)).symm O := by
  let k := ((P.map 1).trans f.symm).trans (Q.map 1)
  have hk (x : X) : k.symm x = x ↔ f x = x := by
    rw [k.symm_apply_eq, eq_comm, show k x = x ↔ f.symm x = x from heq x,
      f.symm_apply_eq, eq_comm]
  exact h.pair hq.inverse hp.inverse hk

namespace Tent

/-- Keep the forward values on the axis and the raised edge,
and separate all inverse images of the loop from the disk. -/
theorem clear_backward [CompactSpace X] (T : Tent f e O a b l) (h : Patch f e O)
    (hi : MapsTo f.symm O O) (hfast : Fast f e a b)
    (hd : Disjoint (f '' loop e a b l) (disk e a b l))
    (hg : Disjoint (f '' (f '' edge e a b l)) (loop e a b l)) :
    ∃ g, Change f g O ∧ EqOn g f (source e ∪ edge e a b l) ∧
      Disjoint (g.symm '' loop e a b l) (disk e a b l) := by
  let W := f '' edge e a b l
  have hw : Disjoint W (disk e a b l) := hd.mono_left (image_mono subset_union_right)
  have hs : Disjoint (f.symm '' loop e a b l) (loop e a b l ∪ W) := by
    apply disjoint_left.mpr
    rintro _ ⟨x, hx, rfl⟩ (hy | hy)
    · exact disjoint_left.mp hd ⟨_, hy, f.apply_symm_apply x⟩ (loop_sub T.heights hx)
    exact disjoint_left.mp hg ⟨_, hy, f.apply_symm_apply x⟩ hx
  obtain ⟨P, Q, hP, hQ, hfix, heq, hgap⟩ := off_disk h.chart T.lt T.cont T.heights T.pos
    (open_offEnds e h.region) (fun x hx he ↦ h.free x hx (f.symm_apply_eq.mp he).symm)
    ((h.off_symm hi).mono_left (T.disk_offEnds h.chart)) (T.tails_backward h) hs
    (T.fast_backward h hfast) (T.image_axes h.chart) hw
  let k := ((P.map 1).trans f.symm).trans (Q.map 1)
  refine ⟨k.symm, h.reverse_pair hP hQ hfix, ?_, hgap⟩
  intro x hx
  have hmem : f x ∈ edge e 0 1 l ∪ W := by
    rw [← T.image_source h]
    exact hx.imp (fun h' ↦ mem_image_of_mem _ h') fun h' ↦ mem_image_of_mem _ h'
  exact k.symm_apply_eq.mpr ((heq hmem).trans (f.symm_apply_apply x)).symm

assert_standard_axioms clear_backward

end Tent

end TopologyByExample.FixedPointIndex.Cancellation.Three
