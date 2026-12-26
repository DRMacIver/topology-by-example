/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWConnectedSumSplitting
public import TopologyByExample.Spaces.CWConnectedSumModel

/-!
# Homology of the connected sum over any commutative ring

The cover intersection has the homotopy type of the three-sphere.
In degree three the inclusion of the vertical sphere generates the
homology of the right open set and is split injective in the whole
space. Thus the sum map is injective even in this degree, and the
connecting map is an isomorphism in degree four.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Function CategoryTheory

namespace TopologyByExample

variable (R : Type) [CommRing R]

/-- If the left set has trivial homology in degree `n`, and a subspace of the
right set surjects on its homology and is a retract of the whole space,
the Mayer–Vietoris sum is injective in that degree. -/
theorem mayerVietorisOut_injective_of_section {X Y : Type} [TopologicalSpace X]
    [TopologicalSpace Y] {U V : Set X} {n : ℕ} [Subsingleton (SingularHomology R U n)]
    (s : C(Y, V)) (r : C(X, Y)) (hs : Surjective (singularHomologyMap R s n))
    (h : (r.comp (mvInclVToX V)).comp s = ContinuousMap.id Y) :
    Injective (mayerVietorisOut R U V n) := by
  have hi (a : SingularHomology R Y n) :
      singularHomologyMap R r n
        (mayerVietorisOut R U V n (0, singularHomologyMap R s n a)) = a := by
    rw [mayerVietorisOut_apply, map_zero, zero_add, ← ConcreteCategory.comp_apply,
      ← singularHomologyMap_comp, ← ConcreteCategory.comp_apply, ← singularHomologyMap_comp,
      h, singularHomologyMap_id]
    rfl
  rintro ⟨u, v⟩ ⟨x, y⟩ he
  obtain ⟨a, rfl⟩ := hs v
  obtain ⟨b, rfl⟩ := hs y
  rw [Subsingleton.elim u 0, Subsingleton.elim x 0] at he ⊢
  have hab := (hi a).symm.trans ((congrArg (singularHomologyMap R r n) he).trans (hi b))
  rw [hab]

namespace CWConnectedSum.Projective

open CWManifolds

/-- The positive homology of the right side is that of the two coordinate spheres. -/
def homologyV (k : ℕ) :
    SingularHomology R V (k + 1) ≃ₗ[R]
      (SingularHomology R (EuclSphere 3) (k + 1) × SingularHomology R (EuclSphere 1) (k + 1)) :=
  (homotopyEquivSingularHomologyEquiv R eV (k + 1)).trans (axesHomology 1 3 R k).symm

private theorem vanishU (k : ℕ) (hk : k ≠ 0) (h : k ≠ 2) :
    Subsingleton (SingularHomology R U k) := by
  have := singularHomology_euclSphere_subsingleton R 2 (by decide) k hk h
  exact (homotopyEquivSingularHomologyEquiv R eU k).injective.subsingleton

private theorem vanishV (k : ℕ) (h : k + 1 ≠ 1) (h' : k + 1 ≠ 3) :
    Subsingleton (SingularHomology R V (k + 1)) := by
  have := singularHomology_euclSphere_subsingleton R 1 le_rfl (k + 1) k.succ_ne_zero h
  have := singularHomology_euclSphere_subsingleton R 3 (by decide) (k + 1) k.succ_ne_zero h'
  exact (homologyV R k).injective.subsingleton

private theorem vanishI (k : ℕ) (hk : k ≠ 0) (h : k ≠ 3) :
    Subsingleton (SingularHomology R (U ∩ V : Set M) k) := by
  have := singularHomology_euclSphere_subsingleton R 3 (by decide) k hk h
  exact (homotopyEquivSingularHomologyEquiv R eI k).injective.subsingleton

/-- The retraction onto the three-sphere detects the full homology of the
right set in degree three. -/
theorem injective_three : Injective (mayerVietorisOut R U V 3) := by
  have := vanishU R 3 (by decide) (by decide)
  have := singularHomology_euclSphere_subsingleton R 1 le_rfl 3 (by decide) (by decide)
  apply mayerVietorisOut_injective_of_section R (eV.invFun.comp (vertical 1 3)) toThree
  · rw [singularHomologyMap_comp]
    exact (homotopyEquivSingularHomologyEquiv R eV.symm 3).surjective.comp
      (vertical_bijective 1 3 R 2).surjective
  · refine ContinuousMap.ext fun x ↦ ?_
    exact (congrArg toThree (incV_three x)).trans (toThree_three x)

/-- Below the top degree, and in degrees above it, positive homology splits
under the inclusions of the two open sets. -/
theorem bijective_out (k : ℕ) (h : k + 1 ≠ 4) : Bijective (mayerVietorisOut R U V (k + 1)) := by
  constructor
  · by_cases hk : k + 1 = 3
    · rw [hk]
      exact injective_three R
    have := vanishI R (k + 1) k.succ_ne_zero hk
    exact mayerVietorisOut_injective_of_subsingleton_inter R openU openV union_eq _
  · by_cases hk : k = 0
    · subst k
      have := pathInter
      exact mayerVietorisOut_one_surjective_of_pathConnected_inter R openU openV union_eq
    have := vanishI R k hk (by omega)
    exact mayerVietorisOut_surjective_of_subsingleton_inter R openU openV union_eq _

/-- The connecting map carries degree four isomorphically to degree three
on the overlap. -/
theorem boundary_bijective :
    Bijective (mayerVietorisBoundary R openU openV union_eq 3) := by
  have := vanishU R 4 (by decide) (by decide)
  have := vanishV R 3 (by decide) (by decide)
  exact mayerVietorisBoundary_bijective_of_injective_out R openU openV union_eq 3
    (injective_three R)

/-- The connected sum has one copy of the coefficient ring in each degree
from zero to four. -/
def homologyEquiv (k : ℕ) (hk : k ≤ 4) : SingularHomology R M k ≃ₗ[R] R := by
  interval_cases k
  · have := path
    exact pathConnectedSingularHomologyZeroEquiv R
  · have := vanishU R 1 (by decide) (by decide)
    have := singularHomology_euclSphere_subsingleton R 3 (by decide) 1 (by decide) (by decide)
    let : Unique (SingularHomology R U 1) := uniqueOfSubsingleton 0
    let : Unique (SingularHomology R (EuclSphere 3) 1) := uniqueOfSubsingleton 0
    exact (LinearEquiv.ofBijective _ (bijective_out R 0 (by decide))).symm.trans
      (LinearEquiv.uniqueProd.trans ((homologyV R 0).trans (LinearEquiv.uniqueProd.trans
        (singularHomologyEuclSphereTopEquiv R 1 le_rfl))))
  · have := vanishV R 1 (by decide) (by decide)
    let : Unique (SingularHomology R V 2) := uniqueOfSubsingleton 0
    exact (LinearEquiv.ofBijective _ (bijective_out R 1 (by decide))).symm.trans
      (LinearEquiv.prodUnique.trans ((homotopyEquivSingularHomologyEquiv R eU 2).trans
        (singularHomologyEuclSphereTopEquiv R 2 (by decide))))
  · have := vanishU R 3 (by decide) (by decide)
    have := singularHomology_euclSphere_subsingleton R 1 le_rfl 3 (by decide) (by decide)
    let : Unique (SingularHomology R U 3) := uniqueOfSubsingleton 0
    let : Unique (SingularHomology R (EuclSphere 1) 3) := uniqueOfSubsingleton 0
    exact (LinearEquiv.ofBijective _ (bijective_out R 2 (by decide))).symm.trans
      (LinearEquiv.uniqueProd.trans ((homologyV R 2).trans (LinearEquiv.prodUnique.trans
        (singularHomologyEuclSphereTopEquiv R 3 (by decide)))))
  · exact (LinearEquiv.ofBijective _ (boundary_bijective R)).trans
      ((homotopyEquivSingularHomologyEquiv R eI 3).trans
        (singularHomologyEuclSphereTopEquiv R 3 (by decide)))

/-- Homology vanishes above degree four. -/
theorem vanish (k : ℕ) (h : 4 < k) : Subsingleton (SingularHomology R M k) := by
  obtain ⟨m, rfl⟩ := Nat.exists_eq_succ_of_ne_zero (show k ≠ 0 by omega)
  have := vanishU R (m + 1) (by omega) (by omega)
  have := vanishV R m (by omega) (by omega)
  exact (bijective_out R m (by omega)).surjective.subsingleton

end CWConnectedSum.Projective

end TopologyByExample
