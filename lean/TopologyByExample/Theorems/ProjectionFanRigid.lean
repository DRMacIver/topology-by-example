/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProjectionFanArms
public import TopologyByExample.Theorems.ProjectionFanGroup
public import TopologyByExample.Theorems.ProjectionFanSize
public import TopologyByExample.Theorems.ProjectionMeagreTree
public import TopologyByExample.Theorems.ProjectionGenerators
public import TopologyByExample.Theorems.ProjectionTagGroups
import all TopologyByExample.Spaces.RigidDendrite
import TopologyByExample.Spaces.OmegaOne
import TopologyByExample.Theorems.PolishSpacesDimDecomp
import TopologyByExample.Theorems.PolishSpacesCore
import TopologyByExample.Theorems.SparseTwin032
import TopologyByExample.Theorems.OrbitCoverBounds
import TopologyByExample.Theorems.SparseTwin013

/-!
# Stars of rooted rigid dendrites

Rooting the geodesic contraction at the distinguished endpoint makes it
compatible with the identification of the roots. The compact-open topology
on the resulting permutation group is pointwise convergence whenever
every infinite set of indices admits an infinite exceptional subset.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Topology Filter TopologicalSpace
open Cardinal hiding univ
open scoped unitInterval

namespace TopologyByExample.IndependentProjection.Fan

open RigidDendriteConstruction RigidDendrite PolishSpaces Space

/-- The stationary contraction of a single arm. -/
def radial : Tag.Contraction root where
  toFun p := geodesic ((p.1 : ℝ) * totalLen p.2) p.2
  continuous_toFun := continuous_geodesic.comp
    (((continuous_subtypeVal.comp continuous_fst).mul
      (continuous_totalLen.comp continuous_snd)).prodMk continuous_snd)
  map_zero_left x := by
    change geodesic ((0 : I) * totalLen x) x = rootPt
    rw [Icc.coe_zero, zero_mul, geodesic_zero]
  map_one_left x := by
    change geodesic ((1 : I) * totalLen x) x = x
    rw [Icc.coe_one, one_mul, geodesic_totalLen]
  prop' t x hx := by
    change x = root at hx
    subst x
    apply ext_coord
    intro e
    change coord (geodesic (t * totalLen rootPt) rootPt) e = coord rootPt e
    exact le_antisymm (coord_geodesic_le _ _ e) (coord_nonneg _ _)

variable {ι : Type} {F : Filter ι} {P : Set RigidDendrite}

/-- The rooted tree with one copy of the rigid dendrite per index. -/
abbrev Tree (F : Filter ι) (P : Set RigidDendrite) := Space F P root

theorem tree_dim : FiniteDimensionalSpace (Tree F P) := by
  have := OpenRigidDendrite.dimAtMostOneSpace
  have : FiniteDimensionalSpace OpenRigidDendrite := dimAtMostOne_finiteDimensional
  exact dim

theorem tree_countable : CountableDimensionalSpace (Tree F P) := by
  have := OpenRigidDendrite.dimAtMostOneSpace
  have := OpenRigidDendrite.secondCountableTopology
  have : FiniteDimensionalSpace OpenRigidDendrite := dimAtMostOne_finiteDimensional
  have : CountableDimensionalSpace OpenRigidDendrite :=
    finiteDimensional_secondCountable_regular_countableDimensional
  exact countableDim

theorem tree_group [Infinite ι] (hF : F ≤ cofinite)
    (hsmall : ∀ D : Set ι, D.Infinite → ∃ B ∈ F, (D \ B).Infinite) :
    CompactOpenHomeoGroup (Tree F P) := by
  have := RigidDendrite.nontrivial
  have := RigidDendrite.connectedSpace
  have := RigidDendrite.compactSpace
  have := RigidDendrite.rigidSpace
  have := OpenRigidDendrite.connectedSpace
  exact compactOpenHomeoGroup hF hsmall

theorem mk_omega : #OmegaOne = aleph 1 := by
  change #(Ordinal.omega 1).ToType = _
  rw [mk_toType, Ordinal.card_omega]

theorem not_weak {Y : Type} [TopologicalSpace Y] [CollectionwiseNormalSpace Y]
    {D : Set Y} (hc : IsClosed D) (hd : IsDiscrete D) (h : ℵ₀ < #D) :
    ¬ WeaklyLindelofSpace Y := by
  intro _
  have := countable_coe_iff.mpr
    (countableExtent_iff.mp WeaklyLindelofSpace.countable_extent D hc hd)
  exact h.not_ge mk_le_aleph0

end TopologyByExample.IndependentProjection.Fan
