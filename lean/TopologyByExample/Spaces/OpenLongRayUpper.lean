/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Order.UpperLowerSetTopology
public import TopologyByExample.Theorems.SpaceProperties.OpenLongRayHomeo
public import TopologyByExample.Spaces.LongCircle

/-!
# The upper set topology on the open long ray

For the upper set topology, homeomorphisms are exactly the order automorphisms.
On the open long ray these also coincide with the homeomorphisms for the usual
order topology, so the two spaces share homogeneity and the homeomorphism fixed-point
property. Only the upper set topology fails to be T₁.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample

open Topology Set SpaceProperties.OpenLongRayHomeo

/-- The open long ray with the Alexandrov topology of all upper sets. -/
abbrev OpenLongRayUpper := WithUpperSet OpenLongRay

namespace OpenLongRayUpper

/-- There are two distinct points in the open long ray with its upper set topology. -/
theorem nontrivial : Nontrivial OpenLongRayUpper := inferInstanceAs (Nontrivial OpenLongRay)

/-- The original order on the open long ray is antisymmetric. -/
theorem t0 : T0Space OpenLongRayUpper := by
  constructor
  intro a b hab
  apply WithUpperSet.ofUpperSet.injective
  apply le_antisymm
  · change a ≤ b
    exact Topology.IsUpperSet.specializes_iff_le.mp hab.symm.specializes
  · change b ≤ a
    exact Topology.IsUpperSet.specializes_iff_le.mp hab.specializes

/-- Every point above a given point specializes to it. -/
theorem not_t1 : ¬ T1Space OpenLongRayUpper := by
  intro ht
  obtain ⟨a, b, hab⟩ := exists_pair_lt OpenLongRay
  have h : WithUpperSet.toUpperSet b ⤳ WithUpperSet.toUpperSet a :=
    Topology.IsUpperSet.specializes_iff_le.mpr hab.le
  exact hab.ne (WithUpperSet.toUpperSet.injective h.eq.symm)

private def toOrderIso (h : OpenLongRayUpper ≃ₜ OpenLongRayUpper) :
    OpenLongRay ≃o OpenLongRay where
  toEquiv := (WithUpperSet.toUpperSet.trans h.toEquiv).trans WithUpperSet.ofUpperSet
  map_rel_iff' := by
    intro a b
    change h (WithUpperSet.toUpperSet a) ≤ h (WithUpperSet.toUpperSet b) ↔
      WithUpperSet.toUpperSet a ≤ WithUpperSet.toUpperSet b
    rw [← Topology.IsUpperSet.specializes_iff_le, ← Topology.IsUpperSet.specializes_iff_le]
    exact h.isInducing.specializes_iff

/-- Each homeomorphism fixes a point, since it also acts on the usual open long ray. -/
theorem hfpp : HomeomorphismFixedPointProperty OpenLongRayUpper := by
  constructor
  intro h
  obtain ⟨a, ha⟩ := hfpp_openLongRay.out (toOrderIso h).toHomeomorph
  exact ⟨WithUpperSet.toUpperSet a, ha⟩

/-- Interchanging two distinct points would reverse their order. -/
theorem not_bihomogeneous : ¬ BihomogeneousSpace OpenLongRayUpper := by
  intro hb
  apply not_bihomogeneous_openLongRay
  constructor
  intro a b
  obtain ⟨h, ha, hb⟩ := hb.out (WithUpperSet.toUpperSet a) (WithUpperSet.toUpperSet b)
  exact ⟨(toOrderIso h).toHomeomorph, ha, hb⟩

/-- The homeomorphisms moving points in the usual open long ray preserve all upper sets
under preimage, giving homogeneity for the upper set topology. -/
theorem homogeneous : HomogeneousSpace OpenLongRayUpper := by
  constructor
  intro a b
  obtain ⟨h, hab⟩ := homogeneous_openLongRay.out
    (WithUpperSet.ofUpperSet a) (WithUpperSet.ofUpperSet b)
  have hm : StrictMono h := by
    rcases h.continuous.strictMono_of_inj h.injective with hm | hr
    · exact hm
    exfalso
    obtain ⟨u, hu⟩ := OpenLongRay.bddAbove_of_countable (countable_range (h ∘ OpenLongRay.r))
    obtain ⟨n, hn⟩ := OpenLongRay.exists_r_lt (h.symm u)
    exact ((h.apply_symm_apply u) ▸ hr hn : u < h (OpenLongRay.r n)).not_ge
      (hu (mem_range_self n))
  let e : OpenLongRay ≃o OpenLongRay := ⟨h.toEquiv, hm.le_iff_le⟩
  let g := (WithUpperSet.ofUpperSetOrderIso.trans e).trans WithUpperSet.toUpperSetOrderIso
  exact ⟨⟨g.toEquiv, Topology.IsUpperSet.monotone_iff_continuous.mp g.monotone,
    Topology.IsUpperSet.monotone_iff_continuous.mp g.symm.monotone⟩, hab⟩

end OpenLongRayUpper

end TopologyByExample
