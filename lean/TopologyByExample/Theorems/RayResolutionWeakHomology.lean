/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.RayResolutionCircles
public import TopologyByExample.Theorems.WeakNoCircle

/-!
# Homotopy and homology on weak Hausdorff subspaces of ray spaces

Positive homotopy and singular homology vanish on every weak Hausdorff
subspace of a ray space. Thus a nonzero positive homology class cannot
be represented by a map with weak Hausdorff image.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology CategoryTheory

namespace TopologyByExample.RayResolution

section Embedded

variable {P X : Type*} [PartialOrder P] [TopologicalSpace X] [WeakHausdorffSpace X]
  {e : X → Space P} (he : IsEmbedding e)

include he

/-- A weak Hausdorff subspace of a ray space has no injective circle. -/
theorem noSimpleClosedCurve_of_embedding : NoSimpleClosedCurve X := by
  intro f hf
  have h := IsClosedEmbedding.of_continuous_injective_isClosedMap f.continuous hf
    (WeakHausdorffSpace.isClosedMap f.continuous)
  exact not_isEmbedding_circle (e ∘ f) (he.comp h.isEmbedding)

/-- All positive homotopy groups of a weak Hausdorff subspace vanish. -/
theorem homotopy_of_embedding (x : X) (n : ℕ) (hn : 0 < n) :
    Subsingleton (HomotopyGroup.Pi n X x) :=
  DendriteCriteria.homotopy_of_weak_no_circle (noSimpleClosedCurve_of_embedding he) x n hn

/-- All positive singular homology groups of a weak Hausdorff subspace vanish. -/
theorem homology_of_embedding (R : Type) [CommRing R] (n : ℕ) :
    Subsingleton (SingularHomology R X (n + 1)) :=
  ComponentHomology.vanishing (homotopy_of_embedding he) R n

end Embedded

universe u

/-- A map with weak Hausdorff image in a ray space induces zero on positive
singular homology, even if the entire ray space has nontrivial homology. -/
theorem homologyMap_eq_zero_of_weakHausdorff_range {P X : Type u} [PartialOrder P]
    [TopologicalSpace X] (f : C(X, Space P)) [WeakHausdorffSpace (range f)]
    (R : Type) [CommRing R] (n : ℕ) : singularHomologyMap R f (n + 1) = 0 := by
  let g : C(X, range f) := ⟨_, f.continuous.rangeFactorization⟩
  let i := ContinuousMap.subtypeVal (range f)
  have : Subsingleton (SingularHomology R (range f) (n + 1)) :=
    homology_of_embedding IsEmbedding.subtypeVal R n
  have hg : singularHomologyMap R g (n + 1) = 0 := by
    ext x
    exact Subsingleton.elim _ _
  have he : f = i.comp g := rfl
  rw [he, singularHomologyMap_comp, hg, Limits.zero_comp]

end TopologyByExample.RayResolution
