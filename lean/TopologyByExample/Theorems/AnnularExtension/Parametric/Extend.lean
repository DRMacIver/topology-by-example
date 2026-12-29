/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AnnularExtension.Parametric.Pasting
public import TopologyByExample.Theorems.AnnularExtension.Parametric.Shrink
public import Mathlib.Topology.OpenPartialHomeomorph.Constructions
import TopologyByExample.Theorems.AnnularExtension.Extension

/-!
# Parametric filling of a single annulus

The pointwise open embeddings provided by the contraction formulas
assemble to a jointly continuous family.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology Metric

namespace TopologyByExample.FixedPointIndex.CollarFill

variable {T : Type*} [TopologicalSpace T] {V : Type*} [NormedAddCommGroup V]
    {h : T → OpenPartialHomeomorph V V}

/-- Pull back a family by a single change of coordinates. -/
def transfer (e : V ≃ₜ V) (h : T → OpenPartialHomeomorph V V) (t : T) :
    OpenPartialHomeomorph V V :=
  (e.transOpenPartialHomeomorph (h t)).transHomeomorph e.symm

omit [TopologicalSpace T] in
theorem transfer_apply (e : V ≃ₜ V) (h : T → OpenPartialHomeomorph V V) (t : T) (x : V) :
    transfer e h t x = e.symm (h t (e x)) := rfl

theorem Varies.transfer {S U : Set V} (hv : Varies h S) (e : V ≃ₜ V) (he : MapsTo e U S) :
    Varies (transfer e h) U := by
  intro t x hx
  have hc : ContinuousAt (fun p : T × V ↦ (p.1, e p.2)) (t, x) :=
    continuousAt_fst.prodMk (e.continuous.continuousAt.comp continuousAt_snd)
  have ht : ContinuousAt (fun p : T × V ↦ h p.1 (e p.2)) (t, x) := by
    exact (hv t (e x) (he hx)).comp (f := fun p : T × V ↦ (p.1, e p.2)) hc
  exact e.symm.continuous.continuousAt.comp ht

variable [NormedSpace ℝ V] [ProperSpace V] [T2Space T] [CompactSpace T]

/-- Extend a compact family through the hole, varying continuously and
retaining the whole outer collar. -/
theorem Family.extend (hh : Family h) :
    ∃ H : T → OpenPartialHomeomorph V V, Varies H (ball 0 10) ∧
      ∀ t, (H t).source = ball 0 10 ∧ H t 0 = 0 ∧
        (∀ x, 6 ≤ ‖x‖ → ‖x‖ < 10 → H t x = h t x) ∧
        MapsTo (H t) (ball 0 8) (ball 0 9) ∧ ball 0 7 ⊆ H t '' ball 0 8 := by
  obtain ⟨k, hk, hc⟩ := hh.contractions
  let p (t : T) := ((hk t).injOn (hh.small t)).toPartialEquiv (fill (h t) (k t)) (ball 0 10)
  let H (t : T) := OpenPartialHomeomorph.ofContinuousOpenRestrict (p t)
    ((hk t).continuousOn (hh.small t)) (open_restrict_fill (hk t) (hh.small t)) isOpen_ball
  exact ⟨H, fun t _ hx ↦ hh.fill_at hk hc t (mem_ball_zero_iff.mp hx), fun t ↦
    ⟨rfl, fill_zero _ _, fun _ hx _ ↦ fill_collar _ _ hx,
      (hk t).mapsTo (hh.small t), (hk t).covers (hh.small t)⟩⟩

end TopologyByExample.FixedPointIndex.CollarFill
