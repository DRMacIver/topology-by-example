/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PermutationLabels
public import TopologyByExample.Theorems.LabelCovers

/-!
# Permutation labels on nonempty finite supports

Every point lies in only finitely many open principal upper sets. The
orbit space is metacompact and countable-dimensional.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.FinitePermutationLabels

open CountablePermutations FiniteLabels

/-- Nonempty finite labellings up to simultaneous translation. -/
abbrev Space := FiniteLabels.Space G

/-- The orbit of a single identity label gives a point. -/
theorem nonempty : Nonempty Space := ⟨project (first G)⟩

/-- The entries determine a lift. -/
theorem size : Cardinal.mk Space ≤ Cardinal.continuum :=
  LabelCover.size_of_labels quotient_covering.surjective (v := fun x ↦ x.val.val)
    (fun _ _ h ↦ Subtype.ext (PartialLabels.Total.ext h)) CountablePermutations.size

/-- Finite prescriptions separate lifts inside a sheet. -/
theorem t0 : T0Space Space := FiniteLabels.t0

/-- The prescribed entries give a least open neighbourhood at every point. -/
theorem alexandrov : AlexandrovDiscrete Space := FiniteLabels.alexandrov

/-- The points with a given closure size form a discrete subspace. -/
theorem countableDimensional : CountableDimensionalSpace Space := FiniteLabels.countableDimensional

/-- Finite closures suffice for continuity of inverse evaluation. -/
theorem compactOpen : CompactOpenHomeoGroup Space := FiniteLabels.compactOpen

/-- Countably many one-coordinate orbits suffice to select a subcover. -/
theorem lindelof : LindelofSpace Space := FiniteLabels.lindelof

/-- The least neighbourhoods of the one-coordinate orbits are point finite. -/
theorem metacompact : MetacompactSpace Space := FiniteLabels.metacompact

/-- The shift contraction preserves finiteness of the support. -/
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

end TopologyByExample.FinitePermutationLabels
