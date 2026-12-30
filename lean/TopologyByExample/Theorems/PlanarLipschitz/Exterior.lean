/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlaneFixed.PlaneLift
public import Mathlib.Analysis.Normed.Module.Connected
public import Mathlib.LinearAlgebra.Complex.FiniteDimensional
public import Mathlib.Topology.MetricSpace.HausdorffDistance
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum

/-!
# The exterior of a neighbourhood of a plane continuum

Only the connected exterior of a bounded open neighbourhood matters.
The boundary need not have a parametrisation.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Metric Function
open TopologyByExample.PlaneFixed

namespace TopologyByExample.PlanarLipschitz

/-- A plane continuum with a base point and a bound on its size. -/
structure Carrier (K : Set ℂ) where
  /-- Compactness of the continuum. -/
  compact : IsCompact K
  /-- Connectedness of the continuum. -/
  conn : IsConnected K
  /-- A base point in the continuum. -/
  q : ℂ
  /-- The base point belongs to the continuum. -/
  base : q ∈ K
  /-- Radius of a large disc containing the continuum. -/
  radius : ℝ
  /-- The radius leaves room for unit neighbourhoods. -/
  large : 4 < radius
  /-- Containment in the disc. -/
  bounded : K ⊆ ball 0 radius

/-- Connectedness of the complement is used to produce the argument
of the displacement. Once available, the argument can be restricted to
an invariant subcontinuum which may itself separate the plane. -/
structure Nonseparating (K : Set ℂ) extends Carrier K where
  /-- The continuum does not separate the plane. -/
  outside : IsConnected Kᶜ

variable {K W : Set ℂ}

/-- Add a base point and a radius to a nonseparating plane continuum. -/
theorem carrier (hk : IsCompact K) (hc : IsConnected K) (ho : IsConnected Kᶜ) :
    Nonempty (Nonseparating K) := by
  obtain ⟨q, hq⟩ := hc.nonempty
  obtain ⟨R, hr, h⟩ := hk.isBounded.subset_ball_lt 4 0
  exact ⟨⟨⟨hk, hc, q, hq, R, hr, h⟩, ho⟩⟩

theorem plane_rank : 1 < Module.rank ℝ ℂ := by
  rw [Complex.rank_real_complex]
  norm_num

namespace Carrier

variable (C : Carrier K)

/-- A point far outside the continuum. -/
def o : ℂ := ↑(4 * C.radius)

theorem norm_o : ‖C.o‖ = 4 * C.radius := by
  rw [o, Complex.norm_real, Real.norm_of_nonneg (by linarith [C.large])]

theorem far {x : ℂ} (hx : x ∈ K) : 3 * C.radius < dist x C.o := by
  have h' := dist_triangle 0 x C.o
  rw [dist_zero_left, C.norm_o, dist_comm 0 x] at h'
  linarith [mem_ball.mp (C.bounded hx)]

theorem farther {x y : ℂ} (hx : x ∈ K) (hy : y ∈ K) : dist x y ≤ dist x C.o := by
  linarith [C.far hx, C.large, dist_triangle_right x y 0,
    mem_ball.mp (C.bounded hx), mem_ball.mp (C.bounded hy)]

theorem outside_o : C.o ∉ K := by
  intro h
  have := C.far h
  rw [dist_self] at this
  linarith [C.large]

theorem away {W : Set ℂ} (hw : W ⊆ thickening 1 K) {z : ℂ}
    (hz : 4 * C.radius ≤ ‖z‖) : z ∉ W := by
  intro h
  obtain ⟨x, hx, hzx⟩ := mem_thickening_iff.mp (hw h)
  have hd := dist_triangle z x 0
  rw [dist_zero_right] at hd
  linarith [mem_ball.mp (C.bounded hx), C.large]

/-- The component of the complement containing the distant point. -/
def exterior (W : Set ℂ) : Set ℂ := connectedComponentIn Wᶜ C.o

theorem remote (hw : W ⊆ thickening 1 K) : C.o ∈ C.exterior W :=
  mem_connectedComponentIn (C.away hw C.norm_o.ge)

theorem preconnected : IsPreconnected (C.exterior W) :=
  isPreconnected_connectedComponentIn

theorem sub : C.exterior W ⊆ Wᶜ := connectedComponentIn_subset _ _

theorem closed (hw : W ⊆ thickening 1 K) (ho : IsOpen W) : IsClosed (C.exterior W) :=
  isClosed_of_closure_subset
    (C.preconnected.closure.subset_connectedComponentIn
      (subset_closure (C.remote hw)) (closure_minimal C.sub ho.isClosed_compl))

/-- A point far from the origin connects to the reference point along a
circle and a radial half-line, avoiding the entire neighbourhood. -/
theorem cobounded (hw : W ⊆ thickening 1 K) :
    Bornology.IsBounded (C.exterior W)ᶜ := by
  refine (isBounded_ball (x := (0 : ℂ)) (r := 4 * C.radius)).subset fun z hz ↦ ?_
  rw [mem_ball, dist_zero_right]
  by_contra! h
  let S := sphere (0 : ℂ) ‖z‖
  let T := Complex.ofReal '' Ici (4 * C.radius)
  have hz' : z ∈ S := mem_sphere.mpr (dist_zero_right z)
  have ht : (↑‖z‖ : ℂ) ∈ T := mem_image_of_mem _ h
  have hs : (↑‖z‖ : ℂ) ∈ S := by
    simp [S]
  have ho : C.o ∈ T := mem_image_of_mem _ (show 4 * C.radius ∈ Ici (4 * C.radius) from le_rfl)
  have hc : IsPreconnected (S ∪ T) :=
    (isPreconnected_sphere plane_rank _ _).union _ hs ht
      (isPreconnected_Ici.image _ Complex.continuous_ofReal.continuousOn)
  refine hz (hc.subset_connectedComponentIn (Or.inr ho) ?_ (Or.inl hz'))
  rintro w (hs | ⟨r, hr, rfl⟩)
  · have hd := mem_sphere.mp hs
    rw [dist_zero_right] at hd
    exact C.away hw (h.trans hd.ge)
  · exact C.away hw (by
      rw [Complex.norm_real, Real.norm_eq_abs]
      exact le_trans hr (le_abs_self _))

/-- The frontier of the exterior is contained in the closure of the
original neighbourhood, regardless of the number of bounded holes. -/
theorem frontier_subset (hw : W ⊆ thickening 1 K) (ho : IsOpen W) :
    frontier (C.exterior W) ⊆ closure W := by
  intro z hz
  have he : z ∈ C.exterior W := (C.closed hw ho).frontier_subset hz
  by_contra h
  obtain ⟨r, hr, hsub⟩ := Metric.isOpen_iff.mp isClosed_closure.isOpen_compl z h
  have hv : IsPreconnected (C.exterior W ∪ ball z r) :=
    C.preconnected.union _ he (mem_ball_self hr) isPreconnected_ball
  have hs : C.exterior W ∪ ball z r ⊆ Wᶜ :=
    union_subset C.sub (hsub.trans (compl_subset_compl.mpr subset_closure))
  have hb : ball z r ⊆ C.exterior W :=
    subset_union_right.trans (hv.subset_connectedComponentIn (Or.inl (C.remote hw)) hs)
  exact hz.2 (mem_interior_iff_mem_nhds.mpr (mem_of_superset (ball_mem_nhds _ hr) hb))

/-- All exterior properties needed for the frontier argument. -/
theorem exterior_properties (hw : W ⊆ thickening 1 K) (ho : IsOpen W) :
    IsClosed (C.exterior W) ∧ Bornology.IsBounded (C.exterior W)ᶜ ∧
      frontier (C.exterior W) ⊆ closure W :=
  ⟨C.closed hw ho, C.cobounded hw, C.frontier_subset hw ho⟩

end Carrier

end TopologyByExample.PlanarLipschitz
