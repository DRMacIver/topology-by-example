/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FiniteHomologyKernel

/-!
# Supporting and comparing homology classes in subspaces

Let a family of subspaces contain the range of every map from a compact
metrizable domain. Every singular homology class is then supported in a
member of the family. Equality in the ambient space of two classes in
a subspace can already be seen by adjoining one member of the family.
No separation hypothesis is required.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set TopologicalSpace CategoryTheory

namespace TopologyByExample.HomologySupportTest

universe u

variable {X : Type u} [TopologicalSpace X] {R : Type} [CommRing R] {n : ℕ}
  {Q : Set X → Prop} (test : ∀ (A : Type u) [TopologicalSpace A] [Small.{0} A]
    [CompactSpace A] [MetrizableSpace A] (f : C(A, X)), Q (range f))

include test

/-- A homology class is supported on a subspace satisfying any property
of the ranges of compact metrizable test maps. -/
theorem support (v : SingularHomology R X n) :
    ∃ S : Set X, Q S ∧ ∃ w : SingularHomology R S n,
      singularHomologyMap R (ContinuousMap.subtypeVal S) n w = v := by
  obtain ⟨A, t, hs, hc, hm, f, w, hw⟩ := compact_metrizable_homology_support n v
  let g : C(A, range f) := ⟨_, f.continuous.rangeFactorization⟩
  refine ⟨range f, test A f, singularHomologyMap R g n w, ?_⟩
  rw [← ConcreteCategory.comp_apply, ← singularHomologyMap_comp]
  exact hw

/-- Vanishing in the ambient space is witnessed after adjoining one
subspace satisfying the test property. -/
theorem vanishes_iff {S : Set X} (v : SingularHomology R S n) :
    singularHomologyMap R (ContinuousMap.subtypeVal S) n v = 0 ↔
      ∃ D : Set X, Q D ∧ singularHomologyMap R
        (ContinuousMap.inclusion (show S ⊆ S ∪ D from subset_union_left)) n v = 0 := by
  constructor
  · intro h
    obtain ⟨A, B, tA, tB, hAs, hBs, hAc, hBc, hAm, hBm, i, j, r, w, he, hw, hz⟩ :=
      finite_homology_diagram (ContinuousMap.subtypeVal S) n v
    let k : C(B, ↥(S ∪ range j)) :=
      ⟨fun b ↦ ⟨j b, .inr (mem_range_self b)⟩, j.continuous.subtype_mk _⟩
    let e := ContinuousMap.inclusion (show S ⊆ S ∪ range j from subset_union_left)
    have hk : e.comp i = k.comp r := by
      apply ContinuousMap.ext
      intro x
      exact Subtype.ext (DFunLike.congr_fun he x).symm
    refine ⟨range j, test B j, ?_⟩
    change singularHomologyMap R e n v = 0
    rw [← hw, ← ConcreteCategory.comp_apply, ← singularHomologyMap_comp, hk,
      singularHomologyMap_comp, ConcreteCategory.comp_apply, hz.mp h, map_zero]
  rintro ⟨D, -, h⟩
  let e := ContinuousMap.inclusion (show S ⊆ S ∪ D from subset_union_left)
  rw [← show (ContinuousMap.subtypeVal (S ∪ D)).comp e = ContinuousMap.subtypeVal S from rfl,
    singularHomologyMap_comp, ConcreteCategory.comp_apply, h, map_zero]

/-- The same test detects equality of homology classes from a subspace. -/
theorem equal_iff {S : Set X} (v w : SingularHomology R S n) :
    singularHomologyMap R (ContinuousMap.subtypeVal S) n v =
      singularHomologyMap R (ContinuousMap.subtypeVal S) n w ↔
      ∃ D : Set X, Q D ∧ singularHomologyMap R
        (ContinuousMap.inclusion (show S ⊆ S ∪ D from subset_union_left)) n v =
          singularHomologyMap R
            (ContinuousMap.inclusion (show S ⊆ S ∪ D from subset_union_left)) n w := by
  simpa only [map_sub, sub_eq_zero] using vanishes_iff test (v - w)

end TopologyByExample.HomologySupportTest
