/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SparseTwin013
public import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.CoveringDimCountableSum
import TopologyByExample.Theorems.StripDimension

/-!
# Uniform cones over zero-dimensional spaces

Slabs bounded away from height zero are closed in the cone and embed into the
product of the base with the real line. Together with the apex they provide a
countable closed cover by subspaces of dimension at most one.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

open Set Topology TopologicalSpace

namespace TopologyByExample.UniformCone

variable {X : Type*} [TopologicalSpace X]

/-- The uniform cone over a second-countable zero-dimensional metrizable space
has covering dimension at most one. -/
public theorem dimAtMostOne [MetrizableSpace X] [SecondCountableTopology X]
    [ZeroDimensionalSpace X] : DimAtMostOneSpace (UniformCone X) := by
  have : LindelofSpace (UniformCone X) := by
    have h : insert apex (range (of : X × ConeHeight → UniformCone X)) = univ := by
      apply eq_univ_of_forall
      rintro (_ | p)
      · exact Or.inl rfl
      · exact Or.inr ⟨p, rfl⟩
    exact ⟨h ▸ (isLindelof_range continuous_of).insert apex⟩
  let slab (n : ℕ) := {p : X × ConeHeight | 1 / (n + 1 : ℝ) ≤ p.2.val}
  let F : ℕ → Set (UniformCone X)
    | 0 => {apex}
    | n + 1 => of '' slab n
  refine ⟨PolishSpaces.coveringDimLe_of_iUnion_isClosed F ?_ ?_ ?_⟩
  · rintro (_ | n)
    · exact isClosed_singleton
    have hc : IsClosed (slab n) :=
      isClosed_le continuous_const (continuous_subtypeVal.comp continuous_snd)
    exact isClosed_image_of hc (show 0 < 1 / (n + 1 : ℝ) by positivity) fun _ h ↦ h
  · apply eq_univ_of_forall
    rintro (_ | p)
    · exact mem_iUnion.mpr ⟨0, rfl⟩
    obtain ⟨n, hn⟩ := exists_nat_one_div_lt p.2.property.1
    exact mem_iUnion.mpr ⟨n + 1, p, hn.le, rfl⟩
  · rintro (_ | n)
    · exact PolishSpaces.coveringDimLe_of_subsingleton (X := ({apex} : Set (UniformCone X))) 1
    have hd : DimAtMostOneSpace (slab n) :=
      PolishSpaces.dimAtMostOne_of_strip
        ((IsInducing.id.prodMap IsInducing.subtypeVal).comp IsInducing.subtypeVal)
    exact ((Homeomorph.dimAtMostOneSpace_iff
      (isOpenEmbedding_of.isEmbedding.homeomorphImage (slab n))).mp hd).out

end TopologyByExample.UniformCone
