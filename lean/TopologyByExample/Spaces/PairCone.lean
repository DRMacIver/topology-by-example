/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AnchorSections
public import TopologyByExample.Theorems.PairSections
public import TopologyByExample.Theorems.PatchCompress
public import TopologyByExample.Theorems.PatchDimension
public import TopologyByExample.Theorems.PatchHigher
public import TopologyByExample.Theorems.PatchLocal
public import TopologyByExample.Theorems.PatchTorsion
public import TopologyByExample.Spaces.AnchoredPairs
import Mathlib.Topology.Metrizable.Urysohn

/-!
# The cone on the map of extended configuration spaces

The map admits local sections by sorting countably many pairs at once.
It gives semilocal contractions in the cone. Maps of metrizable spaces
into the extended ordered pairs contract, allowing compression into
the base and preserving torsion in the fundamental group.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open TopologicalSpace

namespace TopologyByExample.PairCone

open HilbertPairs

/-- A fixed ordered pair giving the two anchors. -/
def point : Total := (quotient_covering.surjective AnchoredPairs.anchor).choose

/-- Forget the ordering and take the direct image on countable subsets. -/
def forget : C(Anchor.Space point, Anchor.Space (project point)) :=
  Anchor.push ⟨project, quotient_covering.continuous⟩ point project_countable

/-- The cone of the extended map from ordered to unordered pairs. -/
abbrev Space := PatchCone.Space forget

theorem nonempty : Nonempty Space := ⟨PatchCone.apex forget⟩

attribute [local instance] hausdorff locallyCompact secondCountable HilbertPairs.aspherical

theorem dimension : FiniteDimensionalSpace Space := by
  have := Anchor.dimension_le_one (project point)
  exact PatchCone.dimension forget

theorem countablyMetacompact : CountablyMetacompactSpace Space := by
  have := Anchor.countablyMetacompact (project point)
  exact PatchCone.countablyMetacompact forget

theorem semiContractible : LocalHomotopy.SemiContractible Space :=
  PatchCone.semiContractible forget (Anchor.push_sections ⟨project, quotient_covering.continuous⟩
    point project_countable project_closed (project_sections point))

private theorem compress : PatchCone.Compress forget := by
  apply PatchCone.compress
  intro M _ _ p
  let r : C(M, Total) := ⟨_, Anchor.continuous_down point p.continuous⟩
  let i : C(Total, Anchor.Space point) := ⟨_, (Anchor.old_embedding point).continuous⟩
  have hs : (i.comp r).Homotopic p :=
    SpecializationContractions.homotopic_of_specializes fun z ↦ Anchor.specializes point (p z)
  obtain ⟨y, hy⟩ := (((contractible_iff_id_nullhomotopic Total).mp contractible).comp_left
    r).comp_right i
  exact ⟨y, hs.symm.trans hy⟩

theorem aspherical : AsphericalSpace Space := by
  have := Anchor.aspherical (project point)
  exact PatchCone.aspherical forget compress

theorem not_torsionFreeFundamentalGroup : ¬TorsionFreeFundamentalGroupSpace Space := by
  intro h
  have := PatchCone.torsionFree forget compress
  exact HilbertPairs.not_torsionFreeFundamentalGroup (Anchor.torsionFree (project point))

end TopologyByExample.PairCone
