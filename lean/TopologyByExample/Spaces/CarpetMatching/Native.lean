/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CarpetMatching.Walk
public import TopologyByExample.Spaces.CarpetHoles.Density
public import TopologyByExample.Spaces.CarpetHoles.Triadic
public import TopologyByExample.Spaces.CarpetPolygon.Regions

/-!
# Finite allocations of the standard carpet holes

Keep a finite record of allocated native holes and a closed set of fixed
nonperipheral markers. The remaining closed holes lie inside the movable open
region. Their interiors meet every nonempty open subset of that region.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.CarpetMatching

open Metric CarpetPlane CarpetPolygon CarpetHoles

/-- Native data prior to any change of coordinates. -/
structure Native (M : Set P) where
  /-- Already allocated native holes. -/
  I : Set Square
  finite : I.Finite
  legal : I ⊆ holes
  closed : IsClosed M
  ordinary : ∀ x ∈ M, x ∈ carpet ∧ ¬peripheral x

namespace Native

variable {M : Set P} (A : Native M)

/-- The residual native domain at this step. -/
def base : Set P := domain outer A.I

/-- The region in which supported changes are allowed. -/
def region : Set P := interior A.base \ M

/-- The native holes still to be allocated. -/
def todo : Set Square := holes \ A.I

/-- A uniform upper bound on the remaining diameters in the new coordinates. -/
def Small (H : P ≃ₜ P) (ε : ℝ) : Prop :=
  ∀ D ∈ A.todo, ∀ x ∈ D.disk, ∀ y ∈ D.disk, dist (H x) (H y) ≤ ε

theorem configuration : Configuration outer A.I := valid.mono A.legal

theorem compact : IsCompact A.base := compact_domain _ _

theorem subset : A.base ⊆ outer.disk := subset_disk

theorem contains : carpet ⊆ A.base := by
  rw [carpet_eq]
  exact domain_anti A.legal

theorem open_region : IsOpen A.region := isOpen_interior.sdiff A.closed

theorem region_subset : A.region ⊆ A.base := fun _ hx ↦ interior_subset hx.1

theorem markers : M ⊆ interior A.base := by
  intro x hx
  obtain ⟨h, h'⟩ := A.ordinary x hx
  exact (interiors A.finite).mpr
    ⟨ordinary_inside h h', fun _ hd ↦ ordinary_avoids h h' (A.legal hd)⟩

variable {D : Square} {U : Set P}

theorem free (hd : D ∈ A.todo) : D.disk ⊆ A.region := by
  intro x hx
  refine ⟨valid.reserved_interior A.finite hd.1 A.legal hd.2 hx, ?_⟩
  intro h
  exact ordinary_avoids (A.ordinary _ h).1 (A.ordinary _ h).2 hd.1 hx

theorem meets (hu : IsOpen U) (hn : U.Nonempty) (hs : U ⊆ A.region) :
    ∃ D ∈ A.todo, (D.hole ∩ U).Nonempty := by
  have h : U ⊆ outer.hole := by
    rw [← outer.interior_disk]
    exact hs.trans (sdiff_subset.trans (interior_mono A.subset))
  obtain ⟨D, hd, x, hx, hx'⟩ := dense_holes hu hn h
  exact ⟨D, ⟨hd, fun hD ↦ (A.region_subset (hs hx')).2 D hD hx⟩, x, hx, hx'⟩

theorem remaining : A.todo.Nonempty := by
  have hp : p ∈ interior A.base := (interiors A.finite).mpr
    ⟨ordinary_inside p_mem p_ordinary,
      fun _ hd ↦ ordinary_avoids p_mem p_ordinary (A.legal hd)⟩
  have hs : interior A.base ⊆ outer.hole :=
    outer.interior_disk ▸ interior_mono A.subset
  obtain ⟨D, hd, x, hx, hx'⟩ := dense_holes isOpen_interior ⟨p, hp⟩ hs
  exact ⟨D, hd, fun hD ↦ (interior_subset hx').2 D hD hx⟩

/-- Allocate a further hole. -/
def add (hd : D ∈ A.todo) : Native M where
  I := insert D A.I
  finite := A.finite.insert _
  legal := insert_subset hd.1 A.legal
  closed := A.closed
  ordinary := A.ordinary

theorem add_base (hd : D ∈ A.todo) : (A.add hd).base = A.base \ D.hole :=
  domain_insert _ _ _

theorem add_region (hd : D ∈ A.todo) : (A.add hd).region ⊆ A.region := by
  have hs : (A.add hd).base ⊆ A.base := by rw [A.add_base hd]; exact sdiff_subset
  exact fun _ hx ↦ ⟨interior_mono hs hx.1, hx.2⟩

theorem add_todo (hd : D ∈ A.todo) : (A.add hd).todo ⊆ A.todo :=
  fun _ h ↦ ⟨h.1, fun h' ↦ h.2 (mem_insert_of_mem _ h')⟩

theorem add_fixed (hd : D ∈ A.todo) : Disjoint D.disk (A.add hd).region :=
  disjoint_left.mpr fun _ hx h ↦
    misses_disk h.1 (show D ∈ (A.add hd).I from mem_insert _ _) hx

end Native

end TopologyByExample.CarpetMatching
