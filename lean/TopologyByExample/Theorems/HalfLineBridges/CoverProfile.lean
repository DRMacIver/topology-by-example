/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HalfLineBridges.Trace
public import TopologyByExample.Theorems.HalfLineBridges.Envelope
public import TopologyByExample.Theorems.DimensionPairs
import TopologyByExample.Theorems.PiCharts

/-!
# Two circles and a zero-dimensional set of centres

The dense compact complement gives finite selections whose closures cover
the whole space. Two circles contribute only countably many zero-dimensional
pieces to a decomposition of the centre space.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.HalfLineBridges

open Circles

/-- The complement of a finite union of open sets cannot meet its closure
in a nonempty open set. Apply this to a finite cover of a dense compact set. -/
theorem dense_compact {Y : Type*} [TopologicalSpace Y] {K : Set Y}
    (hk : IsCompact K) (hd : Dense K) : QuasiHClosedSpace Y := by
  refine QuasiHClosedSpace.iff_dense.mpr fun U ho hu ↦ ?_
  obtain ⟨s, hs, hf, hc⟩ := hk.elim_finite_subcover_image (c := id) ho
    (by simp only [id, ← sUnion_eq_biUnion, hu, subset_univ])
  refine ⟨hf.toFinset, fun u h ↦ hs (hf.mem_toFinset.mp h), hd.mono ?_⟩
  simpa only [id, hf.mem_toFinset] using hc

theorem loop_countable_dimensional : CountableDimensionalSpace Loop := by
  have := Circles.compact
  have h := ChartAt.charts Circles.charts
  have he := TopologicalSpace.ext_nhds (ChartAt.nhds_eq Circles.charts)
  change @LocalModels.Charts Loop ℝ (.mkOfNhds nhds) _ at h
  rw [he] at h
  exact LocalModels.countableDimensional_of_half (LocalModels.real_fixed h).variable.withBoundary

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

theorem Representation.countable_dimensional {f : X → Y} (hf : Representation f)
    [ZeroDimensionalSpace X] : CountableDimensionalSpace Y := by
  obtain ⟨a, b, ha, hb, he⟩ := hf.circles
  let U : ℕ → Set Y
    | 0 => range f
    | 1 => range a
    | _ + 2 => range b
  refine CountableDimensionalSpace.of_cover U ?_ ?_
  · intro y _
    by_cases h : y ∈ range f
    · exact mem_iUnion.mpr ⟨0, h⟩
    rcases he.subset h with h | h
    · exact mem_iUnion.mpr ⟨1, h⟩
    exact mem_iUnion.mpr ⟨2, h⟩
  rintro (_ | _ | n)
  · exact (Homeomorph.countableDimensionalSpace_iff hf.closed.isEmbedding.toHomeomorph).mp
      PolishSpaces.zeroDimensional_countableDimensional
  · exact (Homeomorph.countableDimensionalSpace_iff ha.isEmbedding.toHomeomorph).mp
      loop_countable_dimensional
  exact (Homeomorph.countableDimensionalSpace_iff hb.isEmbedding.toHomeomorph).mp
    loop_countable_dimensional

end TopologyByExample.HalfLineBridges
