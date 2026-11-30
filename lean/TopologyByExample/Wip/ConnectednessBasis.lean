/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.AlexandrovDiscrete
public import Mathlib.Topology.Connected.LocallyPathConnected
public import Mathlib.Topology.Connected.Separation
public import Mathlib.Topology.InductiveDimension.Classes
public import TopologyByExample.Operators.Sum

/-!
# Implications between the connectedness properties

This file collects the implications between connectedness, path connectedness, local connectedness,
local path connectedness, total disconnectedness, total separatedness and zero-dimensionality
that Mathlib does not state, together with the predicate `PathPreconnectedSpace`.

Mathlib's `PathConnectedSpace` requires the space to be nonempty, while `PreconnectedSpace`,
`LocallyConnectedSpace`, `LocallyPathConnectedSpace`, `TotallyDisconnectedSpace`,
`TotallySeparatedSpace` and `ZeroDimensionalSpace` all hold of the empty space. The class
`PathPreconnectedSpace` (any two points are joined by a path) is path connectedness without the
nonemptiness condition, related to `PathConnectedSpace` as `PreconnectedSpace` is to
`ConnectedSpace`.

None of the statements here assumes a separation axiom. In particular zero-dimensional means
having a base of clopen sets, with no T₀ condition, so an indiscrete space is zero-dimensional
and connected.

## Main definitions

* `TopologyByExample.PathPreconnectedSpace`: any two points are joined by a path.

## Main statements

* `TopologyByExample.PathPreconnectedSpace.preconnectedSpace`: a path preconnected space is
  preconnected (an instance).
* `TopologyByExample.pathPreconnectedSpace_of_locallyPathConnectedSpace`: a preconnected, locally
  path connected space is path preconnected.
* `TopologyByExample.pathPreconnectedSpace_of_forall_specializes`,
  `TopologyByExample.locallyPathConnectedSpace_of_forall_specializes`: a space with a point whose
  closure is the whole space is path preconnected and locally path connected.
* `TopologyByExample.TotallyDisconnectedSpace.t1Space`: a totally disconnected space is T₁
  (an instance).
* `TopologyByExample.TotallySeparatedSpace.t25Space`: a totally separated space is T₂½ (Urysohn)
  (an instance).
* `TopologyByExample.discreteTopology_of_preconnectedSpace`: a preconnected totally disconnected
  space is discrete (it has at most one point).
* `TopologyByExample.discreteTopology_of_locallyConnectedSpace`: a locally connected totally
  disconnected space is discrete.
* `TopologyByExample.indiscreteTopology_of_preconnectedSpace`: a preconnected zero-dimensional
  space is indiscrete.
* `TopologyByExample.alexandrovDiscrete_of_locallyConnectedSpace`: a locally connected
  zero-dimensional space is Alexandrov-discrete, its components being its minimal open sets.
* `TopologyByExample.locallyPathConnectedSpace_of_locallyConnectedSpace_of_zeroDimensionalSpace`:
  a locally connected zero-dimensional space is locally path connected.

## Tags

connected, path connected, locally connected, totally disconnected, totally separated,
zero-dimensional

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-! ### Path connectedness without nonemptiness -/

/-- A space is *path preconnected* if any two of its points are joined by a path. Unlike
`PathConnectedSpace`, this does not ask the space to be nonempty: the empty space is path
preconnected. It is to `PathConnectedSpace` what `PreconnectedSpace` is to `ConnectedSpace`. -/
@[mk_iff]
class PathPreconnectedSpace (X : Type*) [TopologicalSpace X] : Prop where
  /-- Any two points are joined by a path. -/
  joined : ∀ x y : X, Joined x y

namespace PathPreconnectedSpace

/-- A path connected space is path preconnected. -/
instance (priority := 100) of_pathConnectedSpace [PathConnectedSpace X] :
    PathPreconnectedSpace X :=
  ⟨PathConnectedSpace.joined⟩

/-- A space with at most one point is path preconnected. -/
instance (priority := 100) of_subsingleton [Subsingleton X] : PathPreconnectedSpace X :=
  ⟨fun x y ↦ by obtain rfl := Subsingleton.elim x y; exact .refl x⟩

/-- A nonempty path preconnected space is path connected. -/
theorem pathConnectedSpace [PathPreconnectedSpace X] [Nonempty X] : PathConnectedSpace X :=
  ⟨inferInstance, joined⟩

/-- A path preconnected space is preconnected. -/
instance (priority := 100) preconnectedSpace [PathPreconnectedSpace X] : PreconnectedSpace X := by
  rcases isEmpty_or_nonempty X with _ | _
  · exact ⟨(Set.subsingleton_of_subsingleton (s := univ)).isPreconnected⟩
  · have := pathConnectedSpace (X := X)
    infer_instance

end PathPreconnectedSpace

/-- A space is path preconnected if and only if it is empty or path connected. -/
theorem pathPreconnectedSpace_iff_isEmpty_or_pathConnectedSpace :
    PathPreconnectedSpace X ↔ IsEmpty X ∨ PathConnectedSpace X := by
  refine ⟨fun _ ↦ ?_, ?_⟩
  · rcases isEmpty_or_nonempty X with _ | _
    · exact .inl ‹_›
    · exact .inr PathPreconnectedSpace.pathConnectedSpace
  · rintro (_ | _) <;> infer_instance

/-- A nonempty space is path preconnected if and only if it is path connected. -/
theorem pathPreconnectedSpace_iff_pathConnectedSpace [Nonempty X] :
    PathPreconnectedSpace X ↔ PathConnectedSpace X :=
  ⟨fun _ ↦ PathPreconnectedSpace.pathConnectedSpace, fun _ ↦ inferInstance⟩

/-- The image of a path preconnected space under a continuous surjection is path
preconnected. -/
theorem pathPreconnectedSpace_of_surjective [PathPreconnectedSpace X] {f : X → Y}
    (hf : Function.Surjective f) (hf' : Continuous f) : PathPreconnectedSpace Y :=
  ⟨fun y y' ↦ by
    obtain ⟨x, rfl⟩ := hf y
    obtain ⟨x', rfl⟩ := hf y'
    exact (PathPreconnectedSpace.joined x x').map hf'⟩

/-- Path preconnectedness is invariant under homeomorphisms. -/
theorem pathPreconnectedSpace_congr (e : X ≃ₜ Y) :
    PathPreconnectedSpace X ↔ PathPreconnectedSpace Y :=
  ⟨fun _ ↦ pathPreconnectedSpace_of_surjective e.surjective e.continuous,
    fun _ ↦ pathPreconnectedSpace_of_surjective e.symm.surjective e.symm.continuous⟩

/-- A preconnected, locally path connected space is path preconnected. -/
theorem pathPreconnectedSpace_of_locallyPathConnectedSpace [PreconnectedSpace X]
    [LocallyPathConnectedSpace X] : PathPreconnectedSpace X := by
  rcases isEmpty_or_nonempty X with _ | _
  · infer_instance
  · have : ConnectedSpace X := { toPreconnectedSpace := ‹_›, toNonempty := ‹_› }
    have := PathConnectedSpace.of_locallyPathConnectedSpace (X := X)
    infer_instance

/-- A locally path connected space is path preconnected if and only if it is preconnected. -/
theorem pathPreconnectedSpace_iff_preconnectedSpace [LocallyPathConnectedSpace X] :
    PathPreconnectedSpace X ↔ PreconnectedSpace X :=
  ⟨fun _ ↦ inferInstance, fun _ ↦ pathPreconnectedSpace_of_locallyPathConnectedSpace⟩

/-- If some point `p` specializes to every point (that is, its closure is the whole space), then
the space is path preconnected: every point is joined to `p` by a path. -/
theorem pathPreconnectedSpace_of_forall_specializes (p : X) (h : ∀ x, p ⤳ x) :
    PathPreconnectedSpace X :=
  ⟨fun x y ↦ ((h x).joinedIn (F := univ) (mem_univ _) (mem_univ _)).joined.symm.trans
    ((h y).joinedIn (F := univ) (mem_univ _) (mem_univ _)).joined⟩

/-- If some point `p` specializes to every point (that is, its closure is the whole space), then
the space is locally path connected: every neighbourhood of a point contains `p` and is path
connected. -/
theorem locallyPathConnectedSpace_of_forall_specializes (p : X) (h : ∀ x, p ⤳ x) :
    LocallyPathConnectedSpace X :=
  .of_bases (fun x ↦ (𝓝 x).basis_sets) fun x U hU ↦ by
    have hp : p ∈ U := mem_of_mem_nhds ((h x).nhds_le_nhds hU)
    exact ⟨p, hp, fun y hy ↦ (h y).joinedIn hp hy⟩

/-- An indiscrete space is path preconnected. -/
instance (priority := 100) IndiscreteTopology.pathPreconnectedSpace [IndiscreteTopology X] :
    PathPreconnectedSpace X :=
  ⟨fun x y ↦ ((Inseparable.all x y).specializes.joinedIn (F := univ) (mem_univ _)
    (mem_univ _)).joined⟩

/-! ### Total disconnectedness and total separatedness -/

/-- A totally disconnected space is T₁: its points are its components, which are closed. -/
instance (priority := 100) TotallyDisconnectedSpace.t1Space [TotallyDisconnectedSpace X] :
    T1Space X :=
  ⟨fun x ↦ connectedComponent_eq_singleton x ▸ isClosed_connectedComponent⟩

/-- A totally separated space is T₂½ (Urysohn): two distinct points lie in complementary clopen
sets, which are neighbourhoods of the points with disjoint closures. -/
instance (priority := 100) TotallySeparatedSpace.t25Space [TotallySeparatedSpace X] :
    T25Space X :=
  t25Space_of_exists_nhds_disjoint_closure fun _ _ hxy ↦ by
    obtain ⟨U, hU, hxU, hyU⟩ := exists_isClopen_of_totally_separated hxy
    refine ⟨U, hU.isOpen.mem_nhds hxU, Uᶜ, hU.compl.isOpen.mem_nhds hyU, ?_⟩
    rw [hU.isClosed.closure_eq, hU.compl.isClosed.closure_eq]
    exact disjoint_compl_right

/-- A preconnected totally disconnected space has at most one point, so it is discrete. -/
theorem discreteTopology_of_preconnectedSpace [PreconnectedSpace X]
    [TotallyDisconnectedSpace X] : DiscreteTopology X :=
  have := subsingleton_of_preconnected_totallyDisconnected (α := X)
  inferInstance

/-- A locally connected totally disconnected space is discrete: its components are open, and
they are points. -/
theorem discreteTopology_of_locallyConnectedSpace [LocallyConnectedSpace X]
    [TotallyDisconnectedSpace X] : DiscreteTopology X :=
  discreteTopology_iff_isOpen_singleton.2 fun x ↦
    connectedComponent_eq_singleton x ▸ isOpen_connectedComponent

/-- A totally disconnected space that is not discrete is not preconnected. -/
theorem not_preconnectedSpace_of_not_discreteTopology [TotallyDisconnectedSpace X]
    (h : ¬DiscreteTopology X) : ¬PreconnectedSpace X :=
  fun _ ↦ h discreteTopology_of_preconnectedSpace

/-- A totally disconnected space that is not discrete is not locally connected. -/
theorem not_locallyConnectedSpace_of_not_discreteTopology [TotallyDisconnectedSpace X]
    (h : ¬DiscreteTopology X) : ¬LocallyConnectedSpace X :=
  fun _ ↦ h discreteTopology_of_locallyConnectedSpace

/-! ### Zero-dimensional spaces -/

/-- In a zero-dimensional space, the component of a point lies in every open set containing the
point. -/
theorem connectedComponent_subset_of_isOpen [ZeroDimensionalSpace X] {U : Set X} (hU : IsOpen U)
    {x : X} (hx : x ∈ U) : connectedComponent x ⊆ U :=
  let ⟨_, hV, hxV, hVU⟩ := exists_isClopen_mem_of_isOpen hU hx
  (hV.connectedComponent_subset hxV).trans hVU

/-- A preconnected zero-dimensional space is indiscrete: a nonempty open set contains a nonempty
clopen set, which is the whole space. -/
theorem indiscreteTopology_of_preconnectedSpace [PreconnectedSpace X] [ZeroDimensionalSpace X] :
    IndiscreteTopology X := by
  have key (U : Set X) (hU : IsOpen U) (x y : X) (hx : x ∈ U) : y ∈ U := by
    obtain ⟨V, hV, hxV, hVU⟩ := exists_isClopen_mem_of_isOpen hU hx
    exact hVU (hV.eq_univ ⟨x, hxV⟩ ▸ mem_univ y)
  exact .of_forall_inseparable fun x y ↦ inseparable_iff_forall_isOpen.2 fun U hU ↦
    ⟨key U hU x y, key U hU y x⟩

/-- A preconnected zero-dimensional space is locally path connected (it is indiscrete). -/
theorem locallyPathConnectedSpace_of_preconnectedSpace_of_zeroDimensionalSpace
    [PreconnectedSpace X] [ZeroDimensionalSpace X] : LocallyPathConnectedSpace X :=
  have := indiscreteTopology_of_preconnectedSpace (X := X)
  inferInstance

/-- A locally connected zero-dimensional space is Alexandrov-discrete: the component of a point is
open and lies in every open set containing the point, so an intersection of open sets contains
the component of each of its points. -/
theorem alexandrovDiscrete_of_locallyConnectedSpace [LocallyConnectedSpace X]
    [ZeroDimensionalSpace X] : AlexandrovDiscrete X where
  isOpen_sInter _ hS := isOpen_iff_forall_mem_open.2 fun x hx ↦
    ⟨connectedComponent x, subset_sInter fun U hU ↦
      connectedComponent_subset_of_isOpen (hS U hU) (hx U hU), isOpen_connectedComponent,
      mem_connectedComponent⟩

/-- A locally connected zero-dimensional space is locally path connected: it is
Alexandrov-discrete. -/
theorem locallyPathConnectedSpace_of_locallyConnectedSpace_of_zeroDimensionalSpace
    [LocallyConnectedSpace X] [ZeroDimensionalSpace X] : LocallyPathConnectedSpace X :=
  have := alexandrovDiscrete_of_locallyConnectedSpace (X := X)
  inferInstance

end TopologyByExample
