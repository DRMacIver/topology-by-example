/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MetrizableLifts
public import TopologyByExample.Theorems.FiniteHomologyKernel
import Mathlib.Topology.Instances.Shrink

/-!
# Singular homology under relative lifting

A surjection lifting metrizable pairs satisfies the compact metrizable tests
for an isomorphism on singular homology. Maps lift by starting with the empty
prescription. Homotopies lift with both ends prescribed.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Function CategoryTheory

namespace TopologyByExample.LiftsMetrizablePairs

universe u

section Small

variable {X Y Z : Type*} [TopologicalSpace X] [TopologicalSpace Y]
  [TopologicalSpace Z] [Small.{0} Z] [MetrizableSpace Z]
  {f : C(X, Y)} (hf : LiftsMetrizablePairs f)

include hf

/-- Every map from a small metrizable domain lifts through a surjection
with relative lifting. -/
theorem liftMap (hs : Surjective f) (g : C(Z, Y)) :
    ∃ h : C(Z, X), f.comp h = g := by
  let e := Shrink.homeomorph.{0} Z
  have : MetrizableSpace (Shrink.{0} Z) := e.symm.isEmbedding.metrizableSpace
  choose v hv using hs
  let g' := g.comp e.symm.toContinuousMap
  obtain ⟨h, hh, he, -⟩ := hf isClosed_empty g'.continuous (continuousOn_empty (v ∘ g'))
    fun _ h ↦ h.elim
  refine ⟨⟨h ∘ e, hh.comp e.continuous⟩, ContinuousMap.ext fun z ↦ ?_⟩
  change f (h (e z)) = g z
  simpa [g'] using he (e z)

/-- Postcomposition reflects homotopies on small metrizable domains. -/
theorem homotopic {g h : C(Z, X)} (H : (f.comp g).Homotopic (f.comp h)) :
    g.Homotopic h := by
  let e := Shrink.homeomorph.{0} Z
  have : MetrizableSpace (Shrink.{0} Z) := e.symm.isEmbedding.metrizableSpace
  have ht : (f.comp (g.comp e.symm.toContinuousMap)).HomotopicRel
      (f.comp (h.comp e.symm.toContinuousMap)) ∅ :=
    ContinuousMap.homotopicRel_empty.mpr (H.comp (.refl _))
  have hu := (hf.homotopicRel isClosed_empty (fun _ h ↦ h.elim) ht).homotopic
  have he (k : C(Z, X)) : (k.comp e.symm.toContinuousMap).comp e.toContinuousMap = k :=
    ContinuousMap.ext fun z ↦ congrArg k (e.symm_apply_apply z)
  simpa only [he] using hu.comp (.refl e.toContinuousMap)

end Small

/-- A surjection lifting all metrizable pairs induces an isomorphism in every
degree of singular homology, with coefficients in any commutative ring. -/
theorem isIso_singularHomologyMap {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    {f : C(X, Y)} (hf : LiftsMetrizablePairs f) (hs : Surjective f)
    (R : Type) [CommRing R] (n : ℕ) : IsIso (singularHomologyMap R f n) := by
  apply singularHomologyMap_isIso_of_metrizable_tests f
  · intro A _ _ _ _ g
    obtain ⟨h, rfl⟩ := hf.liftMap hs g
    exact ⟨h, .refl _⟩
  intro A _ _ _ _ g h H
  exact hf.homotopic H

end TopologyByExample.LiftsMetrizablePairs
