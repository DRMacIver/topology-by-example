/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SmallCircleMaps
public import TopologyByExample.Theorems.LeafBundle027
import TopologyByExample.Theorems.DendriteContraction
import TopologyByExample.Theorems.TinyBundle020

/-!
# Preimages of sets without circles under homotopy retractions

A map from a Peano continuum to a weak Hausdorff space has
contractible image if the image contains no circle. On the other
hand, in dimension at most one a simple closed curve retracts.
Consequently, a map with a homotopy left inverse must send each
embedded circle onto a set containing a circle.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Function Set TopologicalSpace Topology

namespace TopologyByExample

variable {A X Y : Type*} [TopologicalSpace A] [TopologicalSpace X]
  [TopologicalSpace Y] [WeakHausdorffSpace Y]

/-- A Peano image without simple closed curves in a weak Hausdorff
space is contractible. -/
theorem contractibleSpace_range_of_noSimpleClosedCurve
    [T2Space A] [CompactSpace A] [SecondCountableTopology A]
    [ConnectedSpace A] [LocallyConnectedSpace A] {f : C(A, Y)}
    (h : NoSimpleClosedCurve (range f)) : ContractibleSpace (range f) := by
  have : T2Space (range f) := CompactTests.t2_range_of_weakHausdorff f.continuous
  let g : C(A, range f) := ⟨_, f.continuous.rangeFactorization⟩
  have hs : Surjective g := rangeFactorization_surjective
  have : CompactSpace (range f) := hs.compactSpace g.continuous
  have : ConnectedSpace (range f) := hs.connectedSpace g.continuous
  have : LocallyConnectedSpace (range f) :=
    (IsQuotientMap.of_surjective_continuous hs g.continuous).isCoinducing.locallyConnectedSpace
  have : SecondCountableTopology (range f) := secondCountable_of_compact_surjection g.continuous hs
  let := metrizableSpaceMetric (range f)
  have : LocallyPathConnectedSpace (range f) :=
    locallyPathConnectedSpace_of_completelyMetrizable_locallyConnected
  exact h.contractibleSpace

/-- A map from a circle into a weak Hausdorff space is nullhomotopic
if its image is contained in a subspace without circles. -/
theorem nullhomotopic_of_circle_range_subset {f : C(Circle, Y)}
    {S : Set Y} (hn : NoSimpleClosedCurve S) (hs : range f ⊆ S) : f.Nullhomotopic := by
  have : LocallyConnectedSpace Circle :=
    (Circle.isCoveringMap_exp.isQuotientMap Circle.exp_surjective).locallyConnectedSpace
  have : ContractibleSpace (range f) := contractibleSpace_range_of_noSimpleClosedCurve
    (f := f) fun e he ↦ hn ((ContinuousMap.inclusion hs).comp e) ((inclusion_injective hs).comp he)
  let g : C(Circle, range f) := ⟨_, f.continuous.rangeFactorization⟩
  exact ((id_nullhomotopic (range f)).comp_left g).comp_right (ContinuousMap.subtypeVal _)

variable [T2Space X] [NormalSpace X] [DimAtMostOneSpace X]

/-- No embedded circle in a normal Hausdorff space of dimension
at most one is nullhomotopic. -/
theorem not_nullhomotopic_of_injective_circle {e : C(Circle, X)}
    (he : Injective e) : ¬e.Nullhomotopic := by
  intro hn
  obtain ⟨r, hr⟩ := PolishSpaces.circle_extension
    (e.continuous.isClosedEmbedding he) (ContinuousMap.id Circle)
  have hi : r.comp e = ContinuousMap.id Circle := ContinuousMap.ext hr
  exact id_notMem_argumentSubgroup (hi ▸ mem_argumentSubgroup_iff_nullhomotopic.mpr
    (hn.comp_right r))

/-- A map admitting a homotopy left inverse pulls sets without simple
closed curves back to sets without simple closed curves. -/
theorem noSimpleClosedCurve_preimage_of_homotopic {f : C(X, Y)} {g : C(Y, X)}
    (h : (g.comp f).Homotopic (ContinuousMap.id X))
    {S : Set Y} (hn : NoSimpleClosedCurve S) : NoSimpleClosedCurve (f ⁻¹' S) := by
  intro e he
  let i := (ContinuousMap.subtypeVal (f ⁻¹' S)).comp e
  apply not_nullhomotopic_of_injective_circle (e := i) (Subtype.val_injective.comp he)
  have hi : (f.comp i).Nullhomotopic :=
    nullhomotopic_of_circle_range_subset hn (range_subset_iff.mpr fun z ↦ (e z).property)
  obtain ⟨x, hx⟩ := hi.comp_right g
  exact ⟨x, (h.symm.comp (.refl i)).trans hx⟩

end TopologyByExample
