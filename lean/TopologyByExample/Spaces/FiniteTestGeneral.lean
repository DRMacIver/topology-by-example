/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FiniteTestSquare
public import TopologyByExample.Spaces.FiniteTestNormal
public import TopologyByExample.Spaces.FiniteTestInfinite
public import TopologyByExample.Theorems.DenseSets
public import TopologyByExample.Theorems.EverySubsetGDelta
public import TopologyByExample.Theorems.DiscreteCovers

/-!
# Basic properties of the levels of a test space

The isolated rows are dense. The levels give a decomposition into
closed discrete subsets. Normality is sufficient for perfect normality.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FiniteTests.Data

open Set Topology TopologicalSpace

variable (D : Data)

open Space

theorem dense_isolated : DenseIsolatedPoints D.Space := by
  apply D.dense.mono
  rintro _ ⟨r, rfl⟩
  exact D.row_open r

theorem every_gdelta : EverySubsetGDelta D.Space := D.subset_gdelta

theorem sigma_closed_discrete : SigmaClosedDiscreteSpace D.Space :=
  ⟨fun n ↦ {x | D.level x = n},
    eq_univ_of_forall fun x ↦ mem_iUnion.mpr ⟨D.level x, rfl⟩,
    fun n ↦ ⟨D.level_closed n, D.level_discrete n⟩⟩

theorem perfectlyNormal (h : NormalSpace D.Space) : PerfectlyNormalSpace D.Space :=
  { toNormalSpace := h, closed_gdelta := fun {_} _ ↦ D.subset_gdelta _ }

variable [Nonempty D.Y]

theorem nonempty : Nonempty D.Space := ⟨tip (Classical.arbitrary D.Y)⟩

theorem not_discrete : ¬ DiscreteTopology D.Space := by
  intro hd
  obtain ⟨y⟩ := ‹Nonempty D.Y›
  obtain ⟨J, k, h⟩ := D.open_iff.mp (isOpen_discrete ({tip y} : Set D.Space)) y rfl
  have e := h (D.realized y J k)
  cases e

theorem not_weakLocallyCompact (h : Infinite D.I) : ¬ WeaklyLocallyCompactSpace D.Space := by
  intro hw
  obtain ⟨y⟩ := ‹Nonempty D.Y›
  obtain ⟨K, hk, he⟩ := exists_compact_mem_nhds (tip y : D.Space)
  exact D.no_compact_neighbourhood y he hk

end TopologyByExample.FiniteTests.Data
