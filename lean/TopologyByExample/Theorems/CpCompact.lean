/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CpCompactScattered
public import TopologyByExample.Theorems.CpMeasureSupport
public import TopologyByExample.Theorems.ScatteredDyadic

/-!
# Sequentiality of pointwise convergence on compacta

For a compact Hausdorff domain and a metrizable target admitting a
nonconstant path, sequentiality and the Fréchet–Urysohn property are
both equivalent to scatteredness of the domain.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open TopologicalSpace

namespace TopologyByExample.PointwiseFunctionSpace

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- The forward implication requires no separation assumption on the domain. -/
theorem frechet_of_scattered (hc : CompactSpace X) (hs : ScatteredSpace X)
    (hm : MetrizableSpace Y) : FrechetUrysohnSpace (PointwiseFunctionSpace X Y) :=
  frechet_of_compact_scattered

/-- Sequentiality on a compact Hausdorff domain with a T₁ target forces the
domain to be scattered or the target to contain no nonconstant paths. -/
theorem scattered_or_totallyPathDisconnected (hc : CompactSpace X) (ht : T2Space X)
    (hy : T1Space Y) (hs : SequentialSpace (PointwiseFunctionSpace X Y)) :
    ScatteredSpace X ∨ TotallyPathDisconnectedSpace Y := by
  by_cases h : ScatteredSpace X
  · exact Or.inl h
  obtain ⟨q, hq, hsur⟩ := exists_surjective_unitInterval_of_not_scattered h
  exact Or.inr (by_contra fun hp ↦ not_sequential_of_surjective_interval hq hsur hp hs)

/-- The compact case of the Gerlits–Nagy characterisation. -/
theorem sequential_iff_frechet_iff_scattered [CompactSpace X] [T2Space X]
    [MetrizableSpace Y] (hp : ¬TotallyPathDisconnectedSpace Y) :
    (SequentialSpace (PointwiseFunctionSpace X Y) ↔ ScatteredSpace X) ∧
      (FrechetUrysohnSpace (PointwiseFunctionSpace X Y) ↔ ScatteredSpace X) := by
  have h : SequentialSpace (PointwiseFunctionSpace X Y) → ScatteredSpace X :=
    fun hs ↦ (scattered_or_totallyPathDisconnected ‹_› ‹_› inferInstance hs).resolve_right hp
  exact ⟨⟨h, fun _ ↦ by
    have := frechet_of_compact_scattered (X := X) (Y := Y)
    infer_instance⟩, ⟨fun _ ↦ h inferInstance, fun _ ↦ frechet_of_compact_scattered⟩⟩

end TopologyByExample.PointwiseFunctionSpace
