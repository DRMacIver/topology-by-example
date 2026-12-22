/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.EscapeSheets
public import TopologyByExample.Theorems.EscapeCover
import TopologyByExample.Theorems.EscapeBound
import TopologyByExample.Theorems.EscapeLayers
import all TopologyByExample.Theorems.DimensionSheets
import all TopologyByExample.Theorems.PeanoRecognitionLocal

/-!
# Torsion over finite-dimensional countably metacompact meta-Lindelöf spaces

On an image of a compact second countable space we need only a uniform
bound for multiplicity. The derivative of a closed subset in the source
terminates in boundedly many steps. Each step costs at most the dimension
plus one in the refinement.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set TopologicalSpace

namespace TopologyByExample.Escape

open CWComplexes CoverSheetColour

variable {X : Type*} [TopologicalSpace X] [CountablyMetacompactSpace X] [MetaLindelofSpace X]

/-- Every open neighbourhood assignment has a finite refinement covering
the image with multiplicity at most `(d + 1) * (d + 2)` throughout the target. -/
theorem compact_image {d : ℕ} (hd : CoveringDimLe X d)
    {M : Type*} [TopologicalSpace M] [CompactSpace M] [SecondCountableTopology M]
    {f : M → X} (hf : Continuous f) :
    BoundedRefinements (range f) ((d + 1) * (d + 2) - 1) := by
  intro W ho hw
  obtain ⟨D, ha, hc, he, hp, hs⟩ := tails hf W ho hw
  have h := layers hd hf W ho D ha hs _ isCompact_univ (empty_iterate hd hf D ha hc he hp)
  rw [image_univ] at h
  rw [Nat.sub_add_cancel (show 1 ≤ (d + 1) * (d + 2) from Nat.mul_pos (by omega) (by omega))]
  exact h

/-- Local control of paths rules out torsion in an aspherical space under
the finite dimension and covering hypotheses. -/
theorem of_paths [FiniteDimensionalSpace X] [AsphericalSpace X] (h : SemilocallySimple X) :
    TorsionFreeFundamentalGroupSpace X := by
  obtain ⟨d, hd⟩ := FiniteDimensionalSpace.out (X := X)
  exact torsionFree (n := (d + 1) * (d + 2) - 1) h fun _ _ _ _ _ hf ↦ compact_image hd hf

/-- On a locally path connected space it is enough to control loops
based at the centre of each neighbourhood. -/
theorem of_loops [FiniteDimensionalSpace X] [AsphericalSpace X] [LocallyPathConnectedSpace X]
    (h : LocalHomotopy.SemiSimple X) : TorsionFreeFundamentalGroupSpace X :=
  of_paths (PolishSpaces.trivial_paths h)

end TopologyByExample.Escape
