/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PermutationLabels
public import TopologyByExample.Theorems.DualContraction
public import TopologyByExample.Theorems.DualLocal

/-!
# Permutation labels with the topology of restrictions

The least neighbourhoods are finite. As in the extension topology,
the quotient by the action is an acyclic classifying space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.DualPermutationLabels

open CountablePermutations DualLabels

/-- Finite partial labellings modulo left translation, with restriction opens. -/
abbrev Space := DualLabels.Space G

/-- The orbit of a single identity label gives a point. -/
theorem nonempty : Nonempty Space := ⟨project (first G)⟩

/-- Coordinate labels determine the lift. -/
theorem size : Cardinal.mk Space ≤ Cardinal.continuum :=
  LabelCover.size_of_labels quotient_covering.surjective (v := Total.val)
    (fun _ _ h ↦ Total.ext h) CountablePermutations.size

/-- Restriction is antisymmetric. -/
theorem t0 : T0Space Space := DualLabels.t0

/-- Every finite labelling has only finitely many restrictions. -/
theorem locallyFinite : LocallyFiniteSpace Space := DualLabels.locallyFinite

/-- The total space contracts by shifting on closed time intervals. -/
theorem aspherical : AsphericalSpace Space :=
  LabelCover.aspherical_of_cover quotient_covering contractible

/-- Lifting loops identifies the fundamental group with the acting group. -/
theorem fundamentalGroup (x : Space) : Nonempty (G ≃* FundamentalGroup Space x) :=
  LabelCover.group_of_cover quotient_covering contractible x

/-- Transpositions give elements of order two. -/
theorem not_torsionFreeFundamentalGroup : ¬TorsionFreeFundamentalGroupSpace Space :=
  PermutationLabels.torsion_of_cover quotient_covering contractible

/-- Commuting copies cancel positive integral homology. -/
theorem acyclic : AcyclicSpace Space :=
  PermutationLabels.acyclic_of_cover quotient_covering contractible

end TopologyByExample.DualPermutationLabels
