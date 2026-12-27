/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlaneTopology.FrontierArcs
public import TopologyByExample.Theorems.PlaneTopology.FrontierInfinity
import TauCetiPlane.Analysis.Complex.Conformal.LengthArea
import TauCetiPlane.Analysis.Complex.Conformal.ImageSimplyConnected
import Mathlib.LinearAlgebra.Complex.FiniteDimensional

/-!
# Short image crosscuts for an exterior map

A conformal map of an exterior domain fixing infinity may have infinite
area, but on a bounded neighbourhood of any finite boundary point the area
is finite. We apply the Tau Ceti length–area inequality there. The circular
arcs in the exterior allow us to turn a short length into a small diameter.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Bornology Filter Metric Set TauCeti
open scoped ENNReal

namespace TopologyByExample

variable {c ζ : ℂ} {r : ℝ} {φ : ℂ → ℂ}

/-- If a conformal map of an exterior domain has bounded image on a given
neighbourhood of a boundary point, there is a circular crosscut in that
neighbourhood with arbitrarily small image diameter. -/
theorem exists_small_image_exterior_crosscut_of_isBounded
    (hd : DifferentiableOn ℂ φ (closedBall c r)ᶜ)
    (hi : InjOn φ (closedBall c r)ᶜ)
    (hζ : ζ ∈ sphere c r) {ε R : ℝ} (hε : 0 < ε) (hR : 0 < R)
    (hb : IsBounded (φ '' ((closedBall c r)ᶜ ∩ ball ζ R))) :
    ∃ ρ ∈ Ioo 0 R, IsBounded (φ '' ((closedBall c r)ᶜ ∩ sphere ζ ρ)) ∧
      diam (φ '' ((closedBall c r)ᶜ ∩ sphere ζ ρ)) ≤ ε := by
  let V := (closedBall c r)ᶜ ∩ ball ζ R
  have ho : IsOpen V := isClosed_closedBall.isOpen_compl.inter isOpen_ball
  have hdV : DifferentiableOn ℂ φ V := hd.mono inter_subset_left
  have hfin := lintegral_enorm_deriv_sq_ne_top_of_isBounded
    (fun _ hz ↦ hdV.differentiableAt (ho.mem_nhds hz)) ho.measurableSet.nullMeasurableSet
    (hi.mono inter_subset_left) hb
  obtain ⟨ρ, hρ, hshort⟩ := exists_circleImageLength_lt_of_lintegral_ne_top φ ζ hfin
    (ENNReal.ofReal_pos.mpr hε).ne' hR
  have hsub : (closedBall c r)ᶜ ∩ sphere ζ ρ ⊆ V :=
    fun _ h ↦ ⟨h.1, mem_ball.mpr ((mem_sphere.mp h.2).trans_lt hρ.2)⟩
  refine ⟨ρ, hρ, hb.subset (image_mono hsub), diam_le_of_forall_dist_le hε.le ?_⟩
  rintro _ ⟨z, hz, rfl⟩ _ ⟨w, hw, rfl⟩
  obtain ⟨a, b, hab, harc, hor⟩ := exists_arc_in_compl_closedBall_inter_sphere hζ hz hw
  have hmem : MapsTo (circleMap ζ ρ) (Icc a b) V := harc.mono_right hsub
  have hchord := ofReal_dist_le_circleImageLength (s := V) ho hdV ζ hρ.1 hab
    (fun _ h ↦ hmem h) (fun _ h ↦ hmem h)
  have hle := (ENNReal.ofReal_le_ofReal_iff hε.le).mp (hchord.trans hshort.le)
  rcases hor with ⟨haz, hbw⟩ | ⟨haw, hbz⟩
  · rwa [haz, hbw] at hle
  · rwa [haw, hbz, dist_comm] at hle

/-- A conformal map of the exterior fixing infinity has arbitrarily small
image crosscuts at every finite boundary point. -/
theorem exists_small_image_exterior_crosscut
    (hd : DifferentiableOn ℂ φ (closedBall c r)ᶜ)
    (hi : InjOn φ (closedBall c r)ᶜ)
    (ht : Tendsto φ (cobounded ℂ) (cobounded ℂ))
    (hζ : ζ ∈ sphere c r) {ε R : ℝ} (hε : 0 < ε) (hR : 0 < R) :
    ∃ ρ ∈ Ioo 0 R, IsBounded (φ '' ((closedBall c r)ᶜ ∩ sphere ζ ρ)) ∧
      diam (φ '' ((closedBall c r)ᶜ ∩ sphere ζ ρ)) ≤ ε :=
  exists_small_image_exterior_crosscut_of_isBounded hd hi hζ hε hR
    (isBounded_image_of_open_injection_of_tendsto_cobounded
      (by rw [Complex.rank_real_complex]; exact Cardinal.one_lt_two)
      (by rw [compl_compl]; exact isBounded_closedBall) hd.continuousOn hi
      (fun _ hs ho ↦ isOpen_image_of_differentiableOn_of_injOn ho (hd.mono hs) (hi.mono hs))
      ht inter_subset_left (isBounded_ball.subset inter_subset_right))

end TopologyByExample
