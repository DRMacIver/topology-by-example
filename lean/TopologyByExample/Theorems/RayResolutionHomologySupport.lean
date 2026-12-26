/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HomologySupportTest
public import TopologyByExample.Theorems.RayResolutionLabelSupport
public import TopologyByExample.Theorems.RaySpaceAlgebra

/-!
# Countable supports in singular homology

Every singular homology class of a ray space is supported on a countable
collection of rays. An equality between classes of a subspace is witnessed
by adjoining points on at most countably many further rays. For Alexandrov
T₀ spaces the analogous results hold with countably many points.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set TopologicalSpace CategoryTheory

namespace TopologyByExample

universe u

variable {R : Type} [CommRing R] {n : ℕ}

namespace RayResolution

open Space

variable {P : Type u} [PartialOrder P]

/-- Each singular class comes from the rays of a countable suborder. -/
theorem countable_homology_support (v : SingularHomology R (Space P) n) :
    ∃ A : Set P, A.Countable ∧ ∃ w : SingularHomology R (Space A) n,
      singularHomologyMap R (inclusion A) n w = v := by
  obtain ⟨Z, t, hs, hc, hm, f, w, hw⟩ := compact_metrizable_homology_support n v
  obtain ⟨A, ha, g, rfl⟩ := factor_countable f
  refine ⟨A, ha, singularHomologyMap R g n w, ?_⟩
  rw [← ConcreteCategory.comp_apply, ← singularHomologyMap_comp, hw]

/-- Equality in a ray space is detected by adding a set with countable
label image to the given subspace. -/
theorem homology_equal_iff {S : Set (Space P)} (v w : SingularHomology R S n) :
    singularHomologyMap R (ContinuousMap.subtypeVal S) n v =
      singularHomologyMap R (ContinuousMap.subtypeVal S) n w ↔
      ∃ D : Set (Space P), (label '' D).Countable ∧ singularHomologyMap R
        (ContinuousMap.inclusion (show S ⊆ S ∪ D from subset_union_left)) n v =
          singularHomologyMap R
            (ContinuousMap.inclusion (show S ⊆ S ∪ D from subset_union_left)) n w :=
  HomologySupportTest.equal_iff
    (fun _ _ _ _ _ f ↦ countable_labels (isLindelof_range f.continuous)) v w

end RayResolution

namespace RaySpace

variable {X : Type u} [TopologicalSpace X]

/-- When the ray projection lifts metrizable pairs, maps from separable
metrizable domains have countable range. -/
theorem countable_range_of_lifts (h : LiftsMetrizablePairs (projection (X := X)))
    {Z : Type*} [TopologicalSpace Z] [Small.{0} Z] [MetrizableSpace Z] [LindelofSpace Z]
    (f : C(Z, X)) : (range f).Countable := by
  let := rayOrder X
  obtain ⟨g, rfl⟩ := h.liftMap projection_surjective f
  have hg : Continuous (g : Z → RayResolution.Space X) := g.continuous
  have hc := RayResolution.countable_labels (isLindelof_range hg)
  exact hc.mono (by rintro _ ⟨z, rfl⟩; exact ⟨_, mem_range_self z, rfl⟩)

end RaySpace

section Alexandrov

variable {X : Type u} [TopologicalSpace X] [T0Space X] [AlexandrovDiscrete X]

/-- Each singular homology class on an Alexandrov T₀ space is supported
on a countable subspace. -/
theorem countable_homology_support_of_alexandrov (v : SingularHomology R X n) :
    ∃ S : Set X, S.Countable ∧ ∃ w : SingularHomology R S n,
      singularHomologyMap R (ContinuousMap.subtypeVal S) n w = v :=
  HomologySupportTest.support (fun _ _ _ _ _ ↦ RaySpace.countable_range_of_lifts RaySpace.lifts) v

/-- On an Alexandrov T₀ space, equality of homology classes from a subspace
is witnessed by adding countably many points. -/
theorem homology_equal_iff_of_alexandrov {S : Set X} (v w : SingularHomology R S n) :
    singularHomologyMap R (ContinuousMap.subtypeVal S) n v =
      singularHomologyMap R (ContinuousMap.subtypeVal S) n w ↔
      ∃ D : Set X, D.Countable ∧ singularHomologyMap R
        (ContinuousMap.inclusion (show S ⊆ S ∪ D from subset_union_left)) n v =
          singularHomologyMap R
            (ContinuousMap.inclusion (show S ⊆ S ∪ D from subset_union_left)) n w :=
  HomologySupportTest.equal_iff
    (fun _ _ _ _ _ ↦ RaySpace.countable_range_of_lifts RaySpace.lifts) v w

end Alexandrov

end TopologyByExample
