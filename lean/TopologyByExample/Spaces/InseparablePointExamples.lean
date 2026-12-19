/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.InseparablePoint
public import TopologyByExample.Operators.CofinitePointHomeoTransfers
public import TopologyByExample.Spaces.RefinedTreeApex
import all TopologyByExample.Spaces.RigidTreeProperties
public import TopologyByExample.Spaces.RigidAttachments
public import TopologyByExample.Spaces.RigidCubeQuotient.Properties

/-!
# Rigid spaces with a point inseparable from all other points

Dense traces on a tree and cofinite traces on a crowded continuum both
give an extra point with dense open neighbourhoods.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set TopologicalSpace

namespace TopologyByExample

open Spaces.Dispersion

/-- A point with dense open traces is inseparable from the whole space. -/
theorem densePoint_inseparable {X : Type} [TopologicalSpace X] :
    HasInseparablePoint (Y X true) := by
  refine ⟨apex X true, fun U V hu hv hp ne ↦ ?_⟩
  by_cases h : apex X true ∈ V
  · exact ⟨apex X true, hp, h⟩
  have hne : (incl true ⁻¹' V).Nonempty := by
    obtain ⟨a, ha⟩ := ne
    obtain ⟨x, rfl⟩ := (range_incl (X := X) true).symm ▸
      (show a ∈ ({apex X true} : Set (Y X true))ᶜ from fun e ↦ h (e ▸ ha))
    exact ⟨x, ha⟩
  have small : IsNowhereDense (incl true ⁻¹' U)ᶜ := hu.2 hp
  have d : Dense (incl true ⁻¹' U) := by
    rw [IsNowhereDense, hu.1.isClosed_compl.closure_eq] at small
    simpa only [compl_compl] using interior_eq_empty_iff_dense_compl.mp small
  obtain ⟨x, hx, hx'⟩ := d.inter_open_nonempty _ hv.1 hne
  exact ⟨incl true x, hx', hx⟩

/-- Adding a cofinite point to a crowded T₁ space gives an inseparable point. -/
theorem cofinitePoint_inseparable {X : Type} [TopologicalSpace X] [T1Space X]
    (h : ¬HasIsolatedPoint X) : HasInseparablePoint (CofinitePoint X) := by
  refine ⟨CofinitePoint.point, fun U V hu hv hp ne ↦ ?_⟩
  obtain ⟨x, hx⟩ := ne
  exact CofinitePoint.unseparated_point h x U V hu hv hp hx

/-- The cofinite point added to the rigid square is inseparable from it. -/
theorem rigidSquare_inseparable : HasInseparablePoint (CofinitePoint RigidSquare) := by
  let := RigidSquare.t2Space
  exact cofinitePoint_inseparable RigidSquare.not_hasIsolatedPoint

open RigidCubeQuotient

/-- The cofinite point added to the large rigid continuum is inseparable from it. -/
theorem rigidCube_inseparable : HasInseparablePoint (CofinitePoint Continuum) := by
  let := Continuum.pathConnected
  refine cofinitePoint_inseparable ?_
  rintro ⟨x, hx⟩
  have hc : IsClopen ({x} : Set Continuum) := ⟨isClosed_singleton, hx⟩
  exact Continuum.not_separableSpace ⟨{x}, countable_singleton x, by
    rw [hc.eq_univ (singleton_nonempty x)]
    exact dense_univ⟩

end TopologyByExample
