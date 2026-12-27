/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OpenFamilyCriteria
public import TopologyByExample.Theorems.FiniteCellularity
import Mathlib.Tactic.TypeStar

/-!
# Open families and finite sums

An open set of a sum is determined by two open sets, one in each
summand. Similar restrictions work for clopen sets and for discrete
subspaces.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace Sum Function

namespace TopologyByExample

variable {X Y : Type*}

private theorem restrict_sum_injective :
    Injective (fun U : Set (X ⊕ Y) ↦ (inl ⁻¹' U, inr ⁻¹' U)) := by
  intro U V h
  obtain ⟨hl, hr⟩ := Prod.mk.inj h
  ext x
  cases x with
  | inl a => exact Set.ext_iff.mp hl a
  | inr b => exact Set.ext_iff.mp hr b

variable [TopologicalSpace X] [TopologicalSpace Y]

/-- A sum has a countable topology exactly when both summands do. -/
theorem CountablyManyOpenSets.sum_iff :
    CountablyManyOpenSets (X ⊕ Y) ↔ CountablyManyOpenSets X ∧ CountablyManyOpenSets Y := by
  refine ⟨fun _ ↦ ⟨of_inducing (IsEmbedding.inl (Y := Y)).isInducing,
    of_inducing (IsEmbedding.inr (X := X)).isInducing⟩, ?_⟩
  rintro ⟨hx, hy⟩
  let p : Opens (X ⊕ Y) → Opens X × Opens Y := fun U ↦
    (⟨_, U.isOpen.preimage continuous_inl⟩, ⟨_, U.isOpen.preimage continuous_inr⟩)
  refine Injective.countable (f := p) fun _ _ h ↦ SetLike.coe_injective
    (restrict_sum_injective ?_)
  exact congrArg (fun w : Opens X × Opens Y ↦ ((w.1 : Set X), (w.2 : Set Y))) h

namespace CountablyManyClopenSets

/-- Clopen sets of an open and closed subspace are clopen in the ambient space. -/
theorem of_clopen {f : X → Y} (ho : IsOpenEmbedding f) (hc : IsClosedMap f)
    [CountablyManyClopenSets Y] : CountablyManyClopenSets X := by
  let p : {U : Set X | IsClopen U} → {V : Set Y | IsClopen V} := fun U ↦
    ⟨f '' U.val, hc _ (IsClopen.isClosed U.property), ho.isOpenMap _ (IsClopen.isOpen U.property)⟩
  refine Injective.countable (f := p) fun U V h ↦ Subtype.ext ?_
  exact image_injective.mpr ho.injective (congrArg Subtype.val h)

/-- The clopen count of a finite sum is countable exactly when each clopen count is. -/
theorem sum_iff :
    CountablyManyClopenSets (X ⊕ Y) ↔ CountablyManyClopenSets X ∧ CountablyManyClopenSets Y := by
  refine ⟨fun _ ↦ ⟨of_clopen (IsOpenEmbedding.inl (Y := Y)) IsClosedEmbedding.inl.isClosedMap,
    of_clopen (IsOpenEmbedding.inr (X := X)) IsClosedEmbedding.inr.isClosedMap⟩, ?_⟩
  rintro ⟨hx, hy⟩
  let p : {U : Set (X ⊕ Y) | IsClopen U} →
      {U : Set X | IsClopen U} × {V : Set Y | IsClopen V} := fun U ↦
    (⟨_, IsClopen.preimage U.property continuous_inl⟩,
      ⟨_, IsClopen.preimage U.property continuous_inr⟩)
  refine Injective.countable (f := p) fun _ _ h ↦ Subtype.ext (restrict_sum_injective ?_)
  exact congrArg (fun w : {U : Set X | IsClopen U} × {V : Set Y | IsClopen V} ↦
    (w.1.val, w.2.val)) h

end CountablyManyClopenSets

/-- A discrete subspace of a sum splits into discrete subspaces of the summands. -/
theorem NoInfiniteDiscreteSubspace.sum_iff :
    NoInfiniteDiscreteSubspace (X ⊕ Y) ↔ NoInfiniteDiscreteSubspace X ∧
      NoInfiniteDiscreteSubspace Y := by
  refine ⟨fun _ ↦ ⟨of_embedding (IsEmbedding.inl (Y := Y)),
    of_embedding (IsEmbedding.inr (X := X))⟩, ?_⟩
  rintro ⟨hx, hy⟩
  constructor
  intro D hd
  have hl := hx.out _ (hd.preimage continuous_inl.continuousOn inl_injective)
  have hr := hy.out _ (hd.preimage continuous_inr.continuousOn inr_injective)
  refine ((hl.image inl).union (hr.image inr)).subset ?_
  rintro (x | y) h
  · exact .inl ⟨x, h, rfl⟩
  · exact .inr ⟨y, h, rfl⟩

end TopologyByExample
