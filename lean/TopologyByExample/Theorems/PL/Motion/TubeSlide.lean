/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PL.Motion.Tube
public import TopologyByExample.Theorems.PL.Motion.Compact
public import TopologyByExample.Theorems.PL.Motion.Extension
import Mathlib.Tactic.Linarith

/-!
# The isotopy along a matched edge

Transfer the band motion to the closed tube and extend it by the identity.
In the interior of the tube the position increases at a speed depending
only on the initial mass on the edge.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology
open TopologyByExample TopologyByExample.PL.Directions TopologyByExample.FixedPointIndex

namespace TopologyByExample.PL.Edge.Chart

open scoped unitInterval

variable {P : Type*} [PartialOrder P] [Fintype P] {p q : P} (e : Chart p q)

local notation "R" => McCord.Realization P

attribute [local instance] McCord.compactSpace_realization McCord.Realization.t2Space

/-- The isotopy restricted to the tube. -/
def tubeSlide : Isotopy (tube p q) := by
  let f (t : I) (x : tube p q) := e.homeomorph.symm (slideBand t (e.homeomorph x))
  exact Isotopy.ofCompact f
    (e.homeomorph.symm.continuous.comp (continuous_slideBand.comp
      (continuous_fst.prodMk (e.homeomorph.continuous.comp continuous_snd))))
    (fun x ↦ by simp only [f, slideBand_start, Homeomorph.symm_apply_apply])
    (fun t ↦ e.homeomorph.symm.bijective.comp
      ((slideBand_bijective t).comp e.homeomorph.bijective))

theorem coords_slide (t : I) (x : tube p q) :
    e.coords (e.tubeSlide.map t x) = slideBand t (e.coords x) :=
  e.homeomorph.apply_symm_apply (slideBand t (e.coords x))

theorem slide_transverse (t : I) (x : tube p q) :
    e.transverse (e.tubeSlide.map t x).val = e.transverse x.val :=
  congrArg (fun z ↦ z.val.1) (e.coords_slide t x)

theorem slide_position (t : I) (x : tube p q) :
    e.position (e.tubeSlide.map t x).val =
      e.position x.val + t.val / 2 * (x.val.weight p + x.val.weight q - threshold) := by
  have h := congrArg (fun z ↦ z.val.2) (e.coords_slide t x)
  change e.position (e.tubeSlide.map t x).val = (slideBand t (e.coords x)).val.2 at h
  rw [h, slideBand_snd]
  exact congrArg (fun a ↦ e.position x.val + t.val / 2 * (a - threshold)) (e.read x.property).1

theorem slide_fixed (t : I) (x : tube p q)
    (hx : x.val.weight p + x.val.weight q ≤ threshold) : e.tubeSlide.map t x = x := by
  apply e.coords_injective
  refine Subtype.ext (Prod.ext (e.slide_transverse t x) ?_)
  change e.position (e.tubeSlide.map t x).val = e.position x.val
  rw [e.slide_position, le_antisymm hx x.property, sub_self, mul_zero, add_zero]

/-- Realize the position change by an ambient isotopy. -/
theorem slide_exists :
    ∃ H : Isotopy R, (∀ t x, x.weight p + x.weight q ≤ threshold → H.map t x = x) ∧
      ∀ t x, x ∈ tube p q → e.transverse (H.map t x) = e.transverse x ∧
        e.position (H.map t x) =
          e.position x + t.val / 2 * (x.weight p + x.weight q - threshold) := by
  let T : Set R := {x | x.weight p + x.weight q ≤ threshold}
  have hc : IsClosed T := isClosed_le
    ((McCord.Realization.continuous_weight p).add (McCord.Realization.continuous_weight q))
    continuous_const
  have hu : tube p q ∪ T = univ := eq_univ_of_forall fun x ↦
    le_total threshold (x.weight p + x.weight q)
  obtain ⟨H, ht, ho⟩ := Isotopy.extend_closed (isClosed_tube p q) hc hu e.tubeSlide e.slide_fixed
  refine ⟨H, ho, fun t x hx ↦ ?_⟩
  rw [ht t ⟨x, hx⟩]
  exact ⟨e.slide_transverse _ _, e.slide_position _ _⟩

end TopologyByExample.PL.Edge.Chart
