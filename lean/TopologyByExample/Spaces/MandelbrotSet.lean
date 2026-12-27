/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ComplexDynamics.MandelbrotReal

/-!
# The Mandelbrot set and its associated subspaces

All four spaces have the metric induced from the parameter plane. Their definitions
and the elementary separation and compactness results here are independent of the
local connectivity theorem.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Metric TopologicalSpace

namespace TopologyByExample

/-- The parameters of bounded critical orbit, with the subspace topology. -/
abbrev MandelbrotSet := ↥mandelbrotSet

/-- The boundary of the Mandelbrot set in the parameter plane. -/
abbrev MandelbrotBoundary := ↥(frontier mandelbrotSet)

/-- The escaping parameters. -/
abbrev MandelbrotExterior := ↥(mandelbrotSetᶜ)

/-- The interior in the parameter plane. -/
abbrev MandelbrotInterior := ↥(interior mandelbrotSet)

namespace MandelbrotSet

/-- The parameter zero has constant critical orbit. -/
theorem nonempty : Nonempty MandelbrotSet :=
  ⟨⟨0, interior_subset zero_mem_interior_mandelbrotSet⟩⟩

/-- The two endpoints of the real trace are distinct. -/
theorem nontrivial : Nontrivial MandelbrotSet := by
  obtain ⟨hl, hr⟩ := real_endpoints_mem_frontier_mandelbrotSet
  have h := isCompact_mandelbrotSet.isClosed.frontier_subset
  refine ⟨⟨⟨-2, h hl⟩, ⟨1 / 4, h hr⟩, ?_⟩⟩
  exact fun e ↦ (by norm_num : (-2 : ℂ) ≠ 1 / 4) (congrArg Subtype.val e)

/-- The bounded critical orbit locus is compact. -/
theorem compactSpace : CompactSpace MandelbrotSet :=
  isCompact_iff_compactSpace.mp isCompact_mandelbrotSet

/-- The parameter locus inherits the Euclidean metric. -/
theorem metrizableSpace : MetrizableSpace MandelbrotSet := inferInstance

end MandelbrotSet

namespace MandelbrotBoundary

/-- The left endpoint of the real trace lies on the boundary. -/
theorem nonempty : Nonempty MandelbrotBoundary :=
  ⟨⟨-2, real_endpoints_mem_frontier_mandelbrotSet.1⟩⟩

/-- Both endpoints of the real trace are boundary points. -/
theorem nontrivial : Nontrivial MandelbrotBoundary := by
  obtain ⟨hl, hr⟩ := real_endpoints_mem_frontier_mandelbrotSet
  refine ⟨⟨⟨-2, hl⟩, ⟨1 / 4, hr⟩, ?_⟩⟩
  exact fun e ↦ (by norm_num : (-2 : ℂ) ≠ 1 / 4) (congrArg Subtype.val e)

/-- The boundary is closed in a compact set. -/
theorem compactSpace : CompactSpace MandelbrotBoundary :=
  isCompact_iff_compactSpace.mp (isCompact_mandelbrotSet.of_isClosed_subset
    isClosed_frontier isCompact_mandelbrotSet.isClosed.frontier_subset)

/-- The boundary inherits the Euclidean metric. -/
theorem metrizableSpace : MetrizableSpace MandelbrotBoundary := inferInstance

end MandelbrotBoundary

namespace MandelbrotExterior

/-- A positive real parameter outside the escape disc. -/
theorem three_mem : (3 : ℂ) ∈ mandelbrotSetᶜ := by
  intro h
  have := mandelbrotSet_subset h
  norm_num [mem_closedBall, Complex.norm_ofNat] at this

/-- The exterior contains three. -/
theorem nonempty : Nonempty MandelbrotExterior := ⟨⟨3, three_mem⟩⟩

/-- Large parameters of opposite signs are distinct points of the exterior. -/
theorem nontrivial : Nontrivial MandelbrotExterior := by
  have hn : (-3 : ℂ) ∈ mandelbrotSetᶜ := by
    intro h
    have := mandelbrotSet_subset h
    norm_num [mem_closedBall, Complex.norm_ofNat] at this
  refine ⟨⟨⟨3, three_mem⟩, ⟨-3, hn⟩, ?_⟩⟩
  exact fun e ↦ (by norm_num : (3 : ℂ) ≠ -3) (congrArg Subtype.val e)

/-- The escaping parameters form an open subset of the plane. -/
theorem isOpen : IsOpen mandelbrotSetᶜ := isCompact_mandelbrotSet.isClosed.isOpen_compl

/-- The exterior inherits the Euclidean metric. -/
theorem metrizableSpace : MetrizableSpace MandelbrotExterior := inferInstance

/-- The exterior is a proper nonempty open subset of the plane. -/
theorem not_compactSpace : ¬CompactSpace MandelbrotExterior := by
  intro h
  have hcl := (isCompact_iff_compactSpace.mpr h).isClosed
  have hfull := (show IsClopen mandelbrotSetᶜ from ⟨hcl, isOpen⟩).eq_univ ⟨3, three_mem⟩
  have h₀ : (0 : ℂ) ∈ mandelbrotSetᶜ := hfull.symm ▸ mem_univ _
  exact h₀ (interior_subset zero_mem_interior_mandelbrotSet)

end MandelbrotExterior

namespace MandelbrotInterior

/-- The interior contains the origin. -/
theorem nonempty : Nonempty MandelbrotInterior := ⟨⟨0, zero_mem_interior_mandelbrotSet⟩⟩

/-- Two distinct points in the central disc. -/
theorem nontrivial : Nontrivial MandelbrotInterior := by
  have h : (1 / 8 : ℂ) ∈ interior mandelbrotSet := by
    apply interior_maximal (ball_subset_closedBall.trans closedBall_quarter_subset_mandelbrotSet)
      isOpen_ball
    norm_num [mem_ball]
  refine ⟨⟨⟨0, zero_mem_interior_mandelbrotSet⟩, ⟨1 / 8, h⟩, ?_⟩⟩
  exact fun e ↦ (by norm_num : (0 : ℂ) ≠ 1 / 8) (congrArg Subtype.val e)

/-- The interior inherits the Euclidean metric. -/
theorem metrizableSpace : MetrizableSpace MandelbrotInterior := inferInstance

/-- The interior is a proper nonempty open subset of the plane. -/
theorem not_compactSpace : ¬CompactSpace MandelbrotInterior := by
  intro h
  have hcl := (isCompact_iff_compactSpace.mpr h).isClosed
  have hfull := (show IsClopen (interior mandelbrotSet) from ⟨hcl, isOpen_interior⟩).eq_univ
    ⟨0, zero_mem_interior_mandelbrotSet⟩
  exact MandelbrotExterior.three_mem (interior_subset (hfull.symm ▸ mem_univ _))

end MandelbrotInterior

end TopologyByExample
