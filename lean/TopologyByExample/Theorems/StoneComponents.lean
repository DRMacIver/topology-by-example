/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Theorems.StoneClasses
public import TopologyByExample.Theorems.LocalHomotopy
public import TopologyByExample.Theorems.SeparationMore
import TopologyByExample.Crosswalk.AssertDecl
import Mathlib.Topology.ExtremallyDisconnected

/-!
# Open components of extremally disconnected spaces

In these spaces, an open set meeting a connected component has closure
containing the whole component. Thus every nonempty open part of an
open component is connected. Under hereditary paracompactness it is
also compact, since clopen sets never split a component.

Written with OpenAI Codex (GPT-6) under the direction of Evgenii Pavlov.
-/

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.StoneComponents

open LocalHomotopy

variable {X : Type*} [TopologicalSpace X] [ExtremallyDisconnected X]

/-- Regular open separators become clopen in an extremally disconnected space. -/
public theorem hausdorff [SemiHausdorffSpace X] : T2Space X := by
  constructor
  intro x y hxy
  obtain ⟨U, hu, hx, hy⟩ := SemiHausdorffSpace.out hxy
  have he : closure U = U :=
    (ExtremallyDisconnected.open_closure U hu.isOpen).interior_eq.symm.trans
      (isRegularOpen_iff.mp hu)
  exact ⟨U, Uᶜ, hu.isOpen, (closure_eq_iff_isClosed.mp he).isOpen_compl, hx, hy,
    disjoint_compl_right⟩

omit [ExtremallyDisconnected X] in
private theorem same {x y z : X} (hy : y ∈ connectedComponent x)
    (hz : z ∈ connectedComponent x) {U : Set X} (hu : IsClopen U) (h : y ∈ U) :
    z ∈ U :=
  isPreconnected_connectedComponent.subset_isClopen hu ⟨y, hy, h⟩ hz

/-- Open components supply connected open neighbourhoods inside arbitrary
neighbourhoods in an extremally disconnected space. -/
public theorem locally_connected (h : OpenComponents X) : LocallyConnectedSpace X := by
  refine locallyConnectedSpace_iff_subsets_isOpen_isConnected.mpr fun x U hu ↦ ?_
  obtain ⟨V, hv, ho, hx⟩ := mem_nhds_iff.mp hu
  let A := connectedComponent x ∩ V
  have hA : IsOpen A := (components_iff.mp h x).inter ho
  have hxA : x ∈ A := ⟨mem_connectedComponent, hx⟩
  refine ⟨A, inter_subset_right.trans hv, hA, hxA, ⟨⟨x, hxA⟩, ?_⟩⟩
  rintro B C hB hC - ⟨y, hy, hyB⟩ ⟨z, hz, hzC⟩
  have hcl : IsClopen (closure B) := ⟨isClosed_closure, ExtremallyDisconnected.open_closure _ hB⟩
  have hzc := same hy.1 hz.1 hcl (subset_closure hyB)
  obtain ⟨w, ⟨hw, hwC⟩, hwB⟩ := mem_closure_iff.mp hzc _ (hA.inter hC) ⟨hz, hzC⟩
  exact ⟨w, hw, hwB, hwC⟩

/-- Each open subset of an open component is compact under hereditary paracompactness. -/
public theorem compact_open [HereditarilyParacompactSpace X] (h : OpenComponents X) :
    PrespectralSpace X := by
  refine ⟨isTopologicalBasis_of_isOpen_of_nhds (fun _ hu ↦ hu.1) ?_⟩
  intro x U hx hu
  refine ⟨connectedComponent x ∩ U, ⟨(components_iff.mp h x).inter hu,
    StoneClasses.compact_class ?_⟩, ⟨mem_connectedComponent, hx⟩, inter_subset_right⟩
  exact fun _ hy _ hz _ ho h ↦ same hy.1 hz.1 ho h

assert_standard_axioms hausdorff
assert_standard_axioms locally_connected
assert_standard_axioms compact_open

end TopologyByExample.StoneComponents
