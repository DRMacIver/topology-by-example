/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BlowUp.BlowInvariant
public import TopologyByExample.Theorems.AsphericalImage
public import TopologyByExample.Theorems.ManifoldLocalDegree

/-!
# The side projection of a blow-up

The exceptional divisor maps to the standard hyperplane. Its positive
homology detects nonasphericity and supplies all projective classes below
top degree. The top class maps isomorphically by local degree if the
source is a connected manifold with nontrivial top homology.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.BlowUp

open CWComplexes LocalModels

variable {M : Type} [TopologicalSpace M] [CompactSpace M] {m : ℕ}
  (b : Ball M (m + 1))

/-- The side projection identifies the open preimage of punctured projective
space with punctured projective space. -/
theorem side_over : HomeomorphicOver (side b) ({origin (m + 1)}ᶜ : Set (CP (m + 1))) :=
  ⟨sideHomeo b, fun _ ↦ rfl⟩

/-- Include the exceptional projective hyperplane into the blow-up. -/
def divisor : C(CP m, Space b) :=
  (mvInclUToX _).comp ((sideHomeo b).symm.toContinuousMap.comp (hyperplaneEquiv m).invFun)

/-- The side projection is the coordinate inclusion on the divisor. -/
theorem side_divisor : (side b).comp (divisor b) = CP.hyperplane m := by
  apply ContinuousMap.ext
  intro y
  exact congrArg Subtype.val ((sideHomeo b).apply_symm_apply ((hyperplaneEquiv m).invFun y))

/-- Below the top degree the divisor already maps onto each projective
generator with arbitrary coefficients. -/
theorem side_below (R : Type) [CommRing R] (j : ℕ) (hj : 1 ≤ j) (he : j ≤ 2 * m) :
    Surjective (singularHomologyMap R (side b) j) := by
  have hs := (CP.hyperplane_bijective R m j hj he).surjective
  rw [← side_divisor b, singularHomologyMap_comp] at hs
  exact Surjective.of_comp hs

/-- The exceptional divisor in positive dimension obstructs asphericity. -/
theorem not_aspherical (hm : 1 ≤ m) [CWComplexSpace (Space b)] : ¬AsphericalSpace (Space b) := by
  intro h
  have := CP.cw m
  have := CP.simplyConnected m
  have : LocallyPathConnectedSpace (CP m) := cw_locallyPathConnected
  have hi := (CP.hyperplane_bijective ℤ m 2 (by decide) (by omega)).injective
  rw [← side_divisor b, singularHomologyMap_comp] at hi
  have zero (z : SingularHomology ℤ (CP m) 2) : z = 0 := by
    apply hi
    rw [CategoryTheory.ConcreteCategory.comp_apply,
      AsphericalCW.homology_zero_of_simplyConnected (divisor b) ℤ (by decide), map_zero,
      map_zero]
  obtain ⟨e⟩ := (homology_projective ℤ m).2 1 le_rfl hm
  apply (one_ne_zero : (1 : ℤ) ≠ 0)
  exact (e.apply_symm_apply 1).symm.trans ((congrArg e (zero _)).trans (map_zero e))

variable [T2Space M] (hM : ∀ x : M, At x (Fin (2 * (m + 1)) → ℝ))
include hM

/-- Charts retain the dimension under blowing up. -/
theorem real_chart (z : Space b) : At z (Fin (2 * (m + 1)) → ℝ) :=
  (chart_space b (fun w ↦ (hM w).change (realCoordinates _).symm.toHomeomorph) z).change
    (realCoordinates _).toHomeomorph

/-- Over every field for which the blow-up has a top class, the side
projection induces an isomorphism in top homology. -/
theorem side_top [ConnectedSpace (Space b)] (F : Type) [Field F]
    [Nontrivial (SingularHomology F (Space b) (2 * (m + 1)))] :
    Bijective (singularHomologyMap F (side b) (2 * (m + 1))) := by
  have hy := ((homology_projective F (m + 1)).2 (m + 1) (by omega) le_rfl).some.finrank_eq
  exact (side_over b).bijective_top isClosed_singleton.isOpen_compl
    ⟨_, (flat (origin m)).property⟩ (n := 2 * m + 1) (by omega)
    (real_chart b hM) F (hy.trans (Module.finrank_self F))

/-- All positive projective generators lift, including the top class. -/
theorem side_surjective [ConnectedSpace (Space b)] (F : Type) [Field F]
    [Nontrivial (SingularHomology F (Space b) (2 * (m + 1)))]
    (k : ℕ) (hk : 1 ≤ k) (he : k ≤ m + 1) :
    Surjective (singularHomologyMap F (side b) (2 * k)) := by
  rcases he.lt_or_eq with he | rfl
  · exact side_below b F _ (by omega) (by omega)
  exact (side_top b hM F).surjective

end TopologyByExample.BlowUp
