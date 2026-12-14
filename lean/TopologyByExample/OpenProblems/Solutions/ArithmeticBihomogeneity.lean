/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.NamedGHI
public import TopologyByExample.OpenProblems.FrontierMined.NamedJKLM
public import TopologyByExample.Theorems.HomogeneousMoreArithmetic
public import TopologyByExample.Theorems.PolishSpacesCore

/-!
# Bihomogeneity of the Golomb and Kirch spaces

A homeomorphism interchanging two points sends the first to the second. Thus the existing
obstructions to homogeneity in these two spaces also rule out bihomogeneity.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

namespace TopologyByExample.OpenProblems.Solutions.ArithmeticBihomogeneity

/-- TBE-OP-5614. The Golomb space is not bihomogeneous. -/
public theorem golomb : ¬ FrontierMined.PartialMatchGolombSpaceHasBihomogeneous := by
  intro h
  let : BihomogeneousSpace GolombSpace := h
  exact GolombSpace.not_homogeneous PolishSpaces.bihomogeneous_homogeneous

/-- TBE-OP-5647. The Kirch space is not bihomogeneous. -/
public theorem kirch : ¬ FrontierMined.PartialMatchKirchSpaceHasBihomogeneous := by
  intro h
  let : BihomogeneousSpace KirchSpace := h
  exact KirchSpace.not_homogeneous PolishSpaces.bihomogeneous_homogeneous

end TopologyByExample.OpenProblems.Solutions.ArithmeticBihomogeneity
