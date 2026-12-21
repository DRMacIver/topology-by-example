/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.UpperLabels
public import TopologyByExample.Theorems.QuotientWeakCover
import Mathlib.Topology.LocalAtTarget

/-!
# Restricting a quotient covering to a subspace of orbits

The full preimage of a subspace is invariant under the group. Restricting
the action preserves transitivity on fibres and the disjointness of
translates of covering neighbourhoods. This computes the homotopy groups
of subspaces of upper labellings when compact inclusions contract upstairs.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample

variable {G : Type*} [Group G]

/-- The preimage of any subspace of the base carries a restricted action giving
a quotient covering of the subspace. -/
theorem restrict_quotient_cover {E X : Type*} [TopologicalSpace E] [TopologicalSpace X]
    [MulAction G E] {p : E → X} (hp : IsQuotientCoveringMap p G) (S : Set X) :
    ∃ _ : MulAction G ↥(p ⁻¹' S), IsQuotientCoveringMap (S.restrictPreimage p) G := by
  let act : MulAction G ↥(p ⁻¹' S) := {
    smul g y := ⟨g • y.val, by
      change p (g • y.val) ∈ S
      rw [hp.map_smul]
      exact y.property⟩
    one_smul y := Subtype.ext (one_smul G y.val)
    mul_smul g k y := Subtype.ext (mul_smul g k y.val) }
  refine ⟨act, {
    toIsQuotientMap := (hp.isOpenQuotientMap.restrictPreimage S).isQuotientMap
    continuous_const_smul := ?_
    apply_eq_iff_mem_orbit := ?_
    disjoint := ?_ }⟩
  · intro g
    exact ((hp.continuous_const_smul g).comp continuous_subtypeVal).subtype_mk
      (fun y : ↥(p ⁻¹' S) ↦ (g • y).property)
  · intro x y
    constructor
    · intro he
      obtain ⟨g, hg⟩ := hp.apply_eq_iff_mem_orbit.mp
        (show p x.val = p y.val from congrArg Subtype.val he)
      exact ⟨g, Subtype.ext hg⟩
    · rintro ⟨g, rfl⟩
      exact Subtype.ext (show p (g • y.val) = p y.val from hp.map_smul g)
  · intro x
    obtain ⟨U, hu, hd⟩ := hp.disjoint x.val
    refine ⟨Subtype.val ⁻¹' U, continuous_subtypeVal.continuousAt.preimage_mem_nhds hu, ?_⟩
    rintro g ⟨_, ⟨y, hy, rfl⟩, hg⟩
    exact hd g ⟨_, ⟨y.val, hy, rfl⟩, hg⟩

namespace UpperLabels

/-- Contracting the compact inclusions over a family of orbits yields an
aspherical subspace with the original group as its fundamental group. -/
theorem small_cover (S : Set (Space G))
    (h : ∀ K : Set ↥(project ⁻¹' S), IsCompact K → (ContinuousMap.subtypeVal K).Nullhomotopic) :
    PathConnectedSpace S ∧ AsphericalSpace S ∧
      ∀ x : S, Nonempty (G ≃* FundamentalGroup S x) := by
  obtain ⟨act, hp⟩ := restrict_quotient_cover quotient_covering S
  obtain ⟨hc, ha, hf⟩ := homotopy_of_quotient_cover hp (fun {_} ↦ h _)
  exact ⟨hc, ha, fun x ↦ (hf x).map MulEquiv.symm⟩

end UpperLabels

end TopologyByExample
