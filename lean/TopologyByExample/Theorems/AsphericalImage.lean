/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Consolidated.AsphericalCW

/-!
# Maps with trivial fundamental group image into aspherical compact CW complexes

The path-class cover is contractible. Maps which lift to it are
nullhomotopic and induce zero on positive singular homology.
In particular, a positive homology class detected by a map from
a simply connected locally path-connected space obstructs asphericity.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Topology

namespace TopologyByExample.AsphericalCW

universe u

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
  [LocallyPathConnectedSpace X] [CompactSpace Y] [CWComplexSpace Y]
  (f : C(X, Y)) (x : X)

section Trivial

variable [PathConnectedSpace X] (h : FundamentalGroup.map f x = 1)
include h

/-- A trivial induced map on the fundamental group gives a lift to the
path-class cover. -/
theorem lift_of_trivial :
    ∃ g : C(X, PathCover (f x)), PathCover.proj ∘ g = f := by
  have : LocallyPathConnectedSpace Y := CWComplexes.cw_locallyPathConnected
  have hp := PathCover.covering (cw_semilocal Y) (f x)
  let e : PathCover (f x) := ⟨f x, .refl _⟩
  have he : PathCover.proj e = f x := rfl
  obtain ⟨g, ⟨_, hg⟩, _⟩ := hp.existsUnique_continuousMap_lifts_of_range_le (f := f) he (by
    rw [h]
    rintro _ ⟨a, rfl⟩
    exact ⟨1, map_one _⟩)
  exact ⟨g, hg⟩

variable [AsphericalSpace Y]

/-- A map to an aspherical compact CW complex with trivial fundamental
group image is nullhomotopic. -/
theorem nullhomotopic_of_trivial : f.Nullhomotopic := by
  obtain ⟨g, hg⟩ := lift_of_trivial f x h
  have := contractible_pathCover (f x)
  let p : C(PathCover (f x), Y) := ⟨PathCover.proj, PathCover.continuous_proj⟩
  have eq : p.comp g = f := ContinuousMap.ext (congrFun hg)
  rw [← eq]
  exact ((id_nullhomotopic _).comp_left g).comp_right p

/-- The induced map on positive homology then vanishes with all coefficients. -/
theorem homology_zero_of_trivial (R : Type) [CommRing R] {j : ℕ} (hj : 1 ≤ j)
    (z : SingularHomology R X j) : singularHomologyMap R f j z = 0 := by
  obtain ⟨g, hg⟩ := lift_of_trivial f x h
  have := contractible_pathCover (f x)
  let p : C(PathCover (f x), Y) := ⟨PathCover.proj, PathCover.continuous_proj⟩
  have eq : p.comp g = f := ContinuousMap.ext (congrFun hg)
  rw [← eq, singularHomologyMap_comp, CategoryTheory.ConcreteCategory.comp_apply,
    (contractible_singularHomology_subsingleton R hj).elim
      (singularHomologyMap R g j z) 0, map_zero]

end Trivial

/-- Maps from simply connected locally path-connected spaces into
aspherical compact CW complexes kill all positive homology. -/
theorem homology_zero_of_simplyConnected [SimplyConnectedSpace X] [AsphericalSpace Y]
    (R : Type) [CommRing R] {j : ℕ} (hj : 1 ≤ j) (z : SingularHomology R X j) :
    singularHomologyMap R f j z = 0 := by
  obtain ⟨x⟩ := (inferInstance : Nonempty X)
  apply homology_zero_of_trivial f x _ R hj z
  ext g
  rw [Subsingleton.elim g 1, map_one, map_one]

end TopologyByExample.AsphericalCW
