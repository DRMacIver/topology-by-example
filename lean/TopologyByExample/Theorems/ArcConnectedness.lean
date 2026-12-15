/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Connectedness
public import Mathlib.Topology.Homeomorph.Lemmas
public import Mathlib.Topology.Separation.Hausdorff

/-!
# Arc connectedness and injective path connectedness

An *arc* is a path `[0, 1] → X` that is a topological embedding, that is, a homeomorphism onto
its image. A space is `ArcConnectedSpace` if any two distinct points are the endpoints of an arc,
and `LocallyArcConnectedSpace` if open arc-connected sets form a base.

The weaker `InjectivelyPathConnectedSpace` asks only for an injective path between any two
distinct points, and `LocallyInjectivelyPathConnectedSpace` is its local form. These are the
notions that Steen and Seebach call arc connectedness and local arc connectedness, and the ones
π-Base calls injectively path connected (P38, P43). An injective continuous map from the compact
space `[0, 1]` into a Hausdorff space is a closed embedding, so the two notions agree for
Hausdorff spaces (`arcConnectedSpace_iff_injectivelyPathConnectedSpace`); they differ in general:
a subspace homeomorphic to `[0, 1]` is Hausdorff, while a product with a nontrivial indiscrete
factor can have injective paths between any two of its points.

The empty space is admitted throughout.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it. The embedding-based definitions and
the comparison with injective paths were added by Claude Opus 5.5 (Anthropic's AI model) working
under the direction of David R. MacIver.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample

/-- Distinct points are endpoints of injective paths (not necessarily embeddings). This is
arc connectedness in the sense of Steen and Seebach; compare `ArcConnectedSpace`. -/
class InjectivelyPathConnectedSpace (X : Type*) [TopologicalSpace X] : Prop where
  /-- Existence of an injective path. -/
  exists_injective_path : ∀ x y : X, x ≠ y → ∃ p : Path x y, Function.Injective p

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Spaces with at most one point are injectively path connected. -/
instance (priority := 100) InjectivelyPathConnectedSpace.of_subsingleton [Subsingleton X] :
    InjectivelyPathConnectedSpace X :=
  ⟨fun x y h ↦ (h (Subsingleton.elim x y)).elim⟩

/-- Injective path connectedness implies path connectedness, allowing the empty space. -/
instance (priority := 100) InjectivelyPathConnectedSpace.pathPreconnectedSpace
    [InjectivelyPathConnectedSpace X] :
    PathPreconnectedSpace X := by
  refine ⟨fun x y ↦ ?_⟩
  by_cases h : x = y
  · subst y; exact Joined.refl x
  · obtain ⟨p, _⟩ := exists_injective_path x y h
    exact ⟨p⟩

/-- A homeomorphism transports injective path connectedness. -/
theorem injectivelyPathConnectedSpace_of_homeomorph (f : X ≃ₜ Y)
    (h : InjectivelyPathConnectedSpace X) :
    InjectivelyPathConnectedSpace Y := by
  refine ⟨fun x y hxy ↦ ?_⟩
  obtain ⟨p, hp⟩ := h.exists_injective_path (f.symm x) (f.symm y)
    (fun h ↦ hxy (f.symm.injective h))
  let q := p.map f.continuous
  have hq : Function.Injective q := f.injective.comp hp
  simpa using (show ∃ q : Path (f (f.symm x)) (f (f.symm y)), Function.Injective q from ⟨q, hq⟩)

/-- Injective path connectedness is invariant under homeomorphisms. -/
theorem Homeomorph.injectivelyPathConnectedSpace_iff (e : X ≃ₜ Y) :
    InjectivelyPathConnectedSpace X ↔ InjectivelyPathConnectedSpace Y :=
  ⟨injectivelyPathConnectedSpace_of_homeomorph e,
      injectivelyPathConnectedSpace_of_homeomorph e.symm⟩

/-- Open injectively path-connected neighborhoods form a basis. This is local arc connectedness
in the sense of Steen and Seebach; compare `LocallyArcConnectedSpace`. -/
class LocallyInjectivelyPathConnectedSpace (X : Type*) [TopologicalSpace X] : Prop where
  /-- Every open neighborhood contains an open injectively path-connected neighborhood. -/
  exists_open : ∀ x : X, ∀ U : Set X, IsOpen U → x ∈ U →
    ∃ V : Set X, IsOpen V ∧ x ∈ V ∧ V ⊆ U ∧ InjectivelyPathConnectedSpace V

/-- Discrete spaces are locally injectively path connected. -/
instance (priority := 100) LocallyInjectivelyPathConnectedSpace.of_discreteTopology
    [DiscreteTopology X] :
    LocallyInjectivelyPathConnectedSpace X := by
  refine ⟨fun x U _ hx ↦ ⟨{x}, isOpen_discrete _, mem_singleton x, ?_, inferInstance⟩⟩
  exact singleton_subset_iff.mpr hx

/-- Local injective path connectedness implies local path connectedness. -/
instance (priority := 100) LocallyInjectivelyPathConnectedSpace.locallyPathConnectedSpace
    [LocallyInjectivelyPathConnectedSpace X] : LocallyPathConnectedSpace X := by
  constructor
  intro x
  rw [hasBasis_self]
  intro U hU
  obtain ⟨W, hWU, hW, hxW⟩ := mem_nhds_iff.mp hU
  obtain ⟨V, hV, hxV, hVW, hArc⟩ := LocallyInjectivelyPathConnectedSpace.exists_open x W hW hxW
  let := hArc
  let : Nonempty V := ⟨⟨x, hxV⟩⟩
  let : PathConnectedSpace V := PathPreconnectedSpace.pathConnectedSpace
  exact ⟨V, hV.mem_nhds hxV, isPathConnected_iff_pathConnectedSpace.mpr inferInstance,
    hVW.trans hWU⟩

/-- A homeomorphism transports local injective path connectedness. -/
theorem locallyInjectivelyPathConnectedSpace_of_homeomorph (f : X ≃ₜ Y)
    (h : LocallyInjectivelyPathConnectedSpace X) : LocallyInjectivelyPathConnectedSpace Y := by
  refine ⟨fun y U hU hy ↦ ?_⟩
  obtain ⟨V, hV, hxV, hVU, hArc⟩ := h.exists_open (f.symm y) (f ⁻¹' U)
    (hU.preimage f.continuous) (by simpa using hy)
  refine ⟨f '' V, f.isOpenMap _ hV, ?_, ?_, ?_⟩
  · exact ⟨f.symm y, hxV, f.apply_symm_apply y⟩
  · rintro _ ⟨x, hx, rfl⟩; exact hVU hx
  · exact (Homeomorph.injectivelyPathConnectedSpace_iff (f.image V)).mp hArc

/-- Local injective path connectedness is invariant under homeomorphisms. -/
theorem Homeomorph.locallyInjectivelyPathConnectedSpace_iff (e : X ≃ₜ Y) :
    LocallyInjectivelyPathConnectedSpace X ↔ LocallyInjectivelyPathConnectedSpace Y :=
  ⟨locallyInjectivelyPathConnectedSpace_of_homeomorph e,
      locallyInjectivelyPathConnectedSpace_of_homeomorph e.symm⟩

/-! ### Arcs as embeddings -/

/-- Any two distinct points are the endpoints of an arc: a path that is a topological embedding,
that is, a homeomorphism from `[0, 1]` onto its image. -/
class ArcConnectedSpace (X : Type*) [TopologicalSpace X] : Prop where
  /-- Existence of an arc between distinct points. -/
  exists_arc : ∀ x y : X, x ≠ y → ∃ p : Path x y, IsEmbedding p

/-- Open arc-connected neighborhoods form a basis. -/
class LocallyArcConnectedSpace (X : Type*) [TopologicalSpace X] : Prop where
  /-- Every open neighborhood contains an open arc-connected neighborhood. -/
  exists_open : ∀ x : X, ∀ U : Set X, IsOpen U → x ∈ U →
    ∃ V : Set X, IsOpen V ∧ x ∈ V ∧ V ⊆ U ∧ ArcConnectedSpace V

/-- An arc is an injective path. -/
instance (priority := 100) ArcConnectedSpace.injectivelyPathConnectedSpace
    [ArcConnectedSpace X] : InjectivelyPathConnectedSpace X := by
  refine ⟨fun x y hxy ↦ ?_⟩
  obtain ⟨p, hp⟩ := ArcConnectedSpace.exists_arc x y hxy
  exact ⟨p, hp.injective⟩

/-- The same open neighbourhoods work with injective paths. -/
instance (priority := 100) LocallyArcConnectedSpace.locallyInjectivelyPathConnectedSpace
    [LocallyArcConnectedSpace X] : LocallyInjectivelyPathConnectedSpace X := by
  refine ⟨fun x U hu hx ↦ ?_⟩
  obtain ⟨V, hv, hxv, hs, hc⟩ := LocallyArcConnectedSpace.exists_open x U hu hx
  exact ⟨V, hv, hxv, hs, inferInstance⟩

/-- In a Hausdorff space an injective path is a closed embedding, hence an arc. -/
theorem ArcConnectedSpace.of_injectivelyPathConnectedSpace [InjectivelyPathConnectedSpace X]
    [T2Space X] : ArcConnectedSpace X := by
  refine ⟨fun x y hxy ↦ ?_⟩
  obtain ⟨p, hp⟩ := InjectivelyPathConnectedSpace.exists_injective_path x y hxy
  exact ⟨p, (p.continuous.isClosedEmbedding hp).isEmbedding⟩

/-- In a Hausdorff space arc connectedness and injective path connectedness agree. -/
theorem arcConnectedSpace_iff_injectivelyPathConnectedSpace [T2Space X] :
    ArcConnectedSpace X ↔ InjectivelyPathConnectedSpace X :=
  ⟨fun _ ↦ inferInstance, fun _ ↦ .of_injectivelyPathConnectedSpace⟩

/-- Hausdorff injectively path-connected spaces are arc connected. -/
instance (priority := 50) ArcConnectedSpace.of_t2Space [T2Space X]
    [InjectivelyPathConnectedSpace X] : ArcConnectedSpace X :=
  .of_injectivelyPathConnectedSpace

/-- In a Hausdorff space, local injective path connectedness gives local arc connectedness:
open subspaces are again Hausdorff. -/
theorem LocallyArcConnectedSpace.of_locallyInjectivelyPathConnectedSpace
    [LocallyInjectivelyPathConnectedSpace X] [T2Space X] : LocallyArcConnectedSpace X := by
  refine ⟨fun x U hu hx ↦ ?_⟩
  obtain ⟨V, hv, hxv, hs, hc⟩ := LocallyInjectivelyPathConnectedSpace.exists_open x U hu hx
  exact ⟨V, hv, hxv, hs, .of_injectivelyPathConnectedSpace⟩

/-- In a Hausdorff space the two local notions agree. -/
theorem locallyArcConnectedSpace_iff_locallyInjectivelyPathConnectedSpace [T2Space X] :
    LocallyArcConnectedSpace X ↔ LocallyInjectivelyPathConnectedSpace X :=
  ⟨fun _ ↦ inferInstance, fun _ ↦ .of_locallyInjectivelyPathConnectedSpace⟩

/-- Hausdorff locally injectively path-connected spaces are locally arc connected. -/
instance (priority := 50) LocallyArcConnectedSpace.of_t2Space [T2Space X]
    [LocallyInjectivelyPathConnectedSpace X] : LocallyArcConnectedSpace X :=
  .of_locallyInjectivelyPathConnectedSpace

/-- A homeomorphism transports arc connectedness. -/
theorem arcConnectedSpace_of_homeomorph (f : X ≃ₜ Y) (h : ArcConnectedSpace X) :
    ArcConnectedSpace Y := by
  refine ⟨fun x y hxy ↦ ?_⟩
  obtain ⟨p, hp⟩ := h.exists_arc (f.symm x) (f.symm y) (f.symm.injective.ne hxy)
  simpa using (show ∃ q : Path (f (f.symm x)) (f (f.symm y)), IsEmbedding q from
    ⟨p.map f.continuous, f.isEmbedding.comp hp⟩)

/-- Arc connectedness is invariant under homeomorphisms. -/
theorem Homeomorph.arcConnectedSpace_iff (e : X ≃ₜ Y) :
    ArcConnectedSpace X ↔ ArcConnectedSpace Y :=
  ⟨arcConnectedSpace_of_homeomorph e, arcConnectedSpace_of_homeomorph e.symm⟩

/-- A homeomorphism transports local arc connectedness. -/
theorem locallyArcConnectedSpace_of_homeomorph (f : X ≃ₜ Y)
    (h : LocallyArcConnectedSpace X) : LocallyArcConnectedSpace Y := by
  refine ⟨fun y U hU hy ↦ ?_⟩
  obtain ⟨V, hV, hxV, hVU, hArc⟩ := h.exists_open (f.symm y) (f ⁻¹' U)
    (hU.preimage f.continuous) (by simpa using hy)
  refine ⟨f '' V, f.isOpenMap _ hV, ⟨f.symm y, hxV, f.apply_symm_apply y⟩, ?_, ?_⟩
  · rintro _ ⟨x, hx, rfl⟩; exact hVU hx
  · exact arcConnectedSpace_of_homeomorph (f.image V) hArc

/-- Local arc connectedness is invariant under homeomorphisms. -/
theorem Homeomorph.locallyArcConnectedSpace_iff (e : X ≃ₜ Y) :
    LocallyArcConnectedSpace X ↔ LocallyArcConnectedSpace Y :=
  ⟨locallyArcConnectedSpace_of_homeomorph e, locallyArcConnectedSpace_of_homeomorph e.symm⟩

end TopologyByExample
