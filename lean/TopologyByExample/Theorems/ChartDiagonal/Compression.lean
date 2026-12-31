/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ChartDiagonal.Gluing
public import TopologyByExample.Theorems.ChartDiagonal.Development
public import TopologyByExample.Theorems.ChartDiagonal.Models
public import TopologyByExample.Theorems.SubmetrizableMaps
public import TopologyByExample.Theorems.RegularDiagonalCriteria

/-!
# Submetrizability from closed sections

Compact neighbourhoods and local connectedness turn the diagonal
condition into a development. Normality then provides enough real
coordinates on every connected component.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.ChartDiagonal

open TopologicalSpace Cardinal

variable {X : Type*} [TopologicalSpace X] [NormalSpace X]

/-- A normal developable T₁ space of size at most the continuum
admits a coarser metrizable topology. -/
theorem small_submetrizable [T1Space X] [Develop.Developable X] (hc : #X ≤ 𝔠) :
    SubmetrizableSpace X := by
  obtain ⟨f, hf, hi⟩ := separating_functions hc
  exact SubmetrizableSpace.of_injection hf hi

section LocallyConnected

variable [LocallyConnectedSpace X] [WeaklyLocallyCompactSpace X]

/-- For a locally connected, weakly locally compact space the size
bound can be imposed one component at a time. -/
theorem local_submetrizable [T1Space X] [Develop.Developable X] :
    SubmetrizableSpace X := by
  obtain ⟨f, hf, hi⟩ := compression (X := X)
  exact SubmetrizableSpace.of_injection hf hi

/-- Isolating points by closures of sections suffices in a locally
connected normal space with compact neighbourhoods. -/
theorem ClosedSections.submetrizable (h : ClosedSections X) : SubmetrizableSpace X := by
  have := h.hausdorff
  have := h.development
  exact local_submetrizable

/-- A regular Gδ diagonal suffices as well. -/
theorem regular_submetrizable (h : RegularGDeltaDiagonal X) : SubmetrizableSpace X :=
  (closedSections h).submetrizable

end LocallyConnected

/-- In particular every normal manifold with boundary in variable
dimension and with a regular Gδ diagonal is submetrizable. -/
theorem charts_submetrizable (hc : LocalModels.Variable true X)
    (h : RegularGDeltaDiagonal X) : SubmetrizableSpace X := by
  have := hc.locally_compact
  have := connected_models hc
  exact regular_submetrizable h

/-- With normality and compact connected neighbourhoods the three
diagonal conditions coincide. -/
theorem diagonal_equivalences {X : Type*} [TopologicalSpace X] [NormalSpace X]
    [LocallyConnectedSpace X] [WeaklyLocallyCompactSpace X] :
    (SubmetrizableSpace X ↔ RegularGDeltaDiagonal X) ∧
      (RegularGDeltaDiagonal X ↔ ClosedSections X) :=
  ⟨⟨fun _ ↦ RegularGDeltaDiagonal.of_submetrizable, regular_submetrizable⟩,
    ⟨closedSections, fun h ↦ by
      have := h.submetrizable
      exact RegularGDeltaDiagonal.of_submetrizable⟩⟩

end TopologyByExample.ChartDiagonal
