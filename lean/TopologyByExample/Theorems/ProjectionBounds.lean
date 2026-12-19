/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProjectionSums
import TopologyByExample.ForbiddenTriples.Games
import TopologyByExample.ForbiddenTriples.LocalPaths
import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.ClosedRetracts
import TopologyByExample.Theorems.HomeomorphismGroupCore
import TopologyByExample.Theorems.OrbitCoverBounds
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.Refinements
import TopologyByExample.Theorems.TinyBundle009

/-!
# Necessary conditions on the 32 properties

We collect the obstructions in order of increasing number of coordinates.
The cardinal bounds use either open orbits or radiality, with the latter
allowing a finite dimension bound in place of Hausdorffness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Cardinal TopologicalSpace

namespace TopologyByExample.IndependentProjection

/-- Necessary conditions on a profile in the original signs and zero-based indexing
of `property`. Each implication forbids the simultaneous truth of its premises and
the failure of its conclusion. -/
structure Restrictions (p : Fin 32 → Prop) : Prop where
  /-- Three-coordinate restrictions. -/
  smallExtent : p 0 → p 15 → p 25 → False
  eulerOrbits : p 12 → p 17 → p 23
  homologyOrbits : p 17 → p 29 → p 23
  /-- Four-coordinate restrictions. -/
  shrinkingRetracts : p 6 → p 9 → p 17 → p 4
  completelyNormalRetracts : p 6 → p 17 → p 26 → p 4
  localPaths : p 3 → p 8 → p 21 → p 2
  localContractions : p 8 → p 19 → p 21 → p 2
  metaLindelof : p 0 → p 6 → p 25 → p 5
  collectionwiseRetracts : p 0 → p 6 → p 17 → p 4
  shrinkingExtent : p 9 → p 15 → p 16 → p 25 → False
  completelyNormalExtent : p 15 → p 16 → p 25 → p 26 → False
  /-- Five-coordinate restrictions. -/
  metaShrinking : p 0 → p 4 → p 5 → p 25 → p 9
  kernelShrinking : p 0 → p 4 → p 6 → p 25 → p 9
  orbitShrinking : p 0 → p 6 → p 17 → p 25 → p 9
  /-- Six-coordinate restrictions. -/
  collectionwiseOrbits : p 0 → p 4 → p 16 → p 17 → p 20 → p 14
  collectionwiseRadial : p 0 → p 4 → p 7 → p 16 → p 20 → p 14
  collectionwiseDOrbits : p 0 → p 6 → p 16 → p 17 → p 20 → p 14
  dimensionalRadial : p 1 → p 4 → p 7 → p 16 → p 20 → p 14
  completelyNormalOrbits : p 4 → p 16 → p 17 → p 20 → p 26 → p 14
  completelyNormalRadial : p 4 → p 7 → p 16 → p 20 → p 26 → p 14
  shrinkingRadial : p 4 → p 7 → p 9 → p 16 → p 20 → p 14
  shrinkingOrbits : p 4 → p 9 → p 16 → p 17 → p 20 → p 14
  completelyNormalDOrbits : p 6 → p 16 → p 17 → p 20 → p 26 → p 14
  shrinkingDOrbits : p 6 → p 9 → p 16 → p 17 → p 20 → p 14
  /-- Seven coordinates suffice when neither separation hypothesis is given
  directly. -/
  dimensionalDRadial : p 1 → p 6 → p 7 → p 16 → p 17 → p 20 → p 14

variable {X : Type} [TopologicalSpace X]

private theorem orbitT1 (hd : VanDouwenDSpace X) (_ : StronglyLocallyHomogeneousSpace X) :
    T1Space X := by
  have := HomeoGroups.slh_openOrbits (X := X)
  exact OpenOrbitsSpace.t1_of_vanDouwen hd

private theorem orbitRetracts (hd : VanDouwenDSpace X) (hs : StronglyLocallyHomogeneousSpace X)
    (_ : NormalSpace X) : ClosedRetracts X := by
  have := orbitT1 hd hs
  exact closedRetracts_of_t2

private theorem lindelofOfKernel (_ : CollectionwiseNormalSpace X) (hd : VanDouwenDSpace X)
    (_ : WeaklyLindelofSpace X) : LindelofSpace X :=
  Classical.byContradiction (ForbiddenTriples.k5_1 X WeaklyLindelofSpace.countable_extent hd)

private theorem shrinkingOfCover (_ : CollectionwiseNormalSpace X) (_ : T1Space X)
    (_ : LindelofSpace X) : ShrinkingSpace X :=
  shrinking_of_normal_paracompact

private theorem orbitBound (_ : NormalSpace X) (_ : T1Space X) (_ : WeightAtMostContinuum X)
    (_ : StronglyLocallyHomogeneousSpace X) (_ : CountablePiCharacter X) : #X < 2 ^ 𝔠 := by
  have := HomeoGroups.slh_openOrbits (X := X)
  exact (OpenOrbitsSpace.card_bound (X := X)).trans_lt (cantor 𝔠)

private theorem radialBound (_ : NormalSpace X) (_ : ClosedRetracts X) (_ : RadialSpace X)
    (_ : WeightAtMostContinuum X) (_ : CountablePiCharacter X) : #X < 2 ^ 𝔠 := by
  have := t1_of_closedRetracts (X := X)
  exact (RadialSpace.card_bound_hausdorff (X := X)).trans_lt (cantor 𝔠)

private theorem dimensionBound (_ : FiniteDimensionalSpace X) (_ : T1Space X)
    (_ : RadialSpace X) (_ : WeightAtMostContinuum X) (_ : CountablePiCharacter X) :
    #X < 2 ^ 𝔠 :=
  (RadialSpace.card_bound_dim (X := X)).trans_lt (cantor 𝔠)

/-- Every space satisfies all twenty-five restrictions simultaneously. -/
theorem restrictions (X : Type) [TopologicalSpace X] : Restrictions (property X) where
  smallExtent cw d w :=
    not_countableExtent_of_exists_closed_discrete_continuum_le (X := X) d
      (@WeaklyLindelofSpace.countable_extent X _ w cw)
  eulerOrbits e s := @OpenOrbitsSpace.finite_of_euler X _ (@HomeoGroups.slh_openOrbits X _ s) e
  homologyOrbits s f := @OpenOrbitsSpace.finite_of_fg X _ (@HomeoGroups.slh_openOrbits X _ s) f
  shrinkingRetracts d sh s := orbitRetracts d s (@normal_of_shrinking X _ sh)
  completelyNormalRetracts d s cn := orbitRetracts d s (@CompletelyNormalSpace.toNormalSpace X _ cn)
  localPaths l a t := @LocalHomotopy.weak_of_open_paths_abelian_trivial X _ a t
    (@LocalHomotopy.paths_of_local X _
      (@LocallyInjectivelyPathConnectedSpace.locallyPathConnectedSpace X _ l))
  localContractions a c t := @LocalHomotopy.weak_of_open_paths_abelian_trivial X _ a t
    (Classical.byContradiction (ForbiddenTriples.a2_4 X c))
  metaLindelof cw d w := @meta_of_para X _ (@para_of_lindelof X _ (lindelofOfKernel cw d w))
  collectionwiseRetracts cw d s := orbitRetracts d s (@CollectionwiseNormalSpace.normalSpace X _ cw)
  shrinkingExtent sh d b w := @WeaklyLindelofSpace.no_large_discrete X _ w
    (@normal_of_shrinking X _ sh) b d
  completelyNormalExtent d b w cn := @WeaklyLindelofSpace.no_large_discrete X _ w
    (@CompletelyNormalSpace.toNormalSpace X _ cn) b d
  metaShrinking cw r m w := shrinkingOfCover cw (@t1_of_closedRetracts X _ r)
    (@WeaklyLindelofSpace.lindelof_of_collectionwise_meta X _ w cw m)
  kernelShrinking cw r d w := shrinkingOfCover cw (@t1_of_closedRetracts X _ r)
    (lindelofOfKernel cw d w)
  orbitShrinking cw d s w := shrinkingOfCover cw (orbitT1 d s) (lindelofOfKernel cw d w)
  collectionwiseOrbits cw r b s p := orbitBound (@CollectionwiseNormalSpace.normalSpace X _ cw)
    (@t1_of_closedRetracts X _ r) b s p
  collectionwiseRadial cw r a b p := radialBound (@CollectionwiseNormalSpace.normalSpace X _ cw)
    r a b p
  collectionwiseDOrbits cw d b s p := orbitBound (@CollectionwiseNormalSpace.normalSpace X _ cw)
    (orbitT1 d s) b s p
  dimensionalRadial f r a b p := dimensionBound f (@t1_of_closedRetracts X _ r) a b p
  completelyNormalOrbits r b s p cn := orbitBound (@CompletelyNormalSpace.toNormalSpace X _ cn)
    (@t1_of_closedRetracts X _ r) b s p
  completelyNormalRadial r a b p cn := radialBound (@CompletelyNormalSpace.toNormalSpace X _ cn)
    r a b p
  shrinkingRadial r a sh b p := radialBound (@normal_of_shrinking X _ sh) r a b p
  shrinkingOrbits r sh b s p := orbitBound (@normal_of_shrinking X _ sh)
    (@t1_of_closedRetracts X _ r) b s p
  completelyNormalDOrbits d b s p cn := orbitBound (@CompletelyNormalSpace.toNormalSpace X _ cn)
    (orbitT1 d s) b s p
  shrinkingDOrbits d sh b s p := orbitBound (@normal_of_shrinking X _ sh) (orbitT1 d s) b s p
  dimensionalDRadial f d a b s p := dimensionBound f (orbitT1 d s) a b p

end TopologyByExample.IndependentProjection
