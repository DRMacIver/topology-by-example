/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BlowUp.CPMultiply
public import TopologyByExample.Spaces.BlowUp.BlowProjHom
import all TopologyByExample.Theorems.Consolidated.ComplexPlane

/-!
# Homology through the dimension of a projective subspace

The inclusion of a projective hyperplane is an isomorphism on
homology through its top degree. This follows from the cover by
an affine chart and the complement of its origin. Iterating gives
the analogous result for every coordinate projective subspace.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Function

namespace TopologyByExample.BlowUp.CP

variable (R : Type) [CommRing R]

/-- Removing a point does not change homology through the dimension
of the opposite hyperplane. -/
theorem punctured_bijective (m : ℕ) (j : ℕ) (hj : 1 ≤ j) (hd : j ≤ 2 * m) :
    Bijective (singularHomologyMap R (mvInclUToX ({origin (m + 1)}ᶜ : Set (CP (m + 1)))) j) := by
  let U := ({origin (m + 1)}ᶜ : Set (CP (m + 1)))
  let V := (affineSet 0 : Set (CP (m + 1)))
  have hu : IsOpen U := isClosed_singleton.isOpen_compl
  have hv : IsOpen V := isOpen_affineSet 0
  have hi (k : ℕ) (hk : 0 < k) (he : k ≤ 2 * m) :
      Subsingleton (SingularHomology R (U ∩ V : Set (CP (m + 1))) k) := by
    have := singularHomology_euclSphere_subsingleton R (2 * m + 1) (by omega) k
      (by omega) (by omega)
    exact (homotopyEquivSingularHomologyEquiv R (interEquiv m) k).toEquiv.subsingleton
  have : PathConnectedSpace (U ∩ V : Set (CP (m + 1))) := by
    have := euclSphere_pathConnected (2 * m)
    exact pathConnectedSpace_of_homotopyEquiv (interEquiv m)
  have : Subsingleton (SingularHomology R V j) :=
    contractible_singularHomology_subsingleton R hj
  have := hi j hj hd
  refine ComplexPlane.mv_inclusion_bijective R hu hv (cover_projective m) j ?_
  obtain ⟨n, rfl⟩ := Nat.exists_eq_add_of_le' hj
  exact ComplexPlane.mv_surjective R hu hv (cover_projective m) n
    (fun h ↦ hi n (by omega) (by omega))

/-- A hyperplane inclusion induces an isomorphism in positive degrees
through twice its complex dimension. -/
theorem hyperplane_bijective (m : ℕ) (j : ℕ) (hj : 1 ≤ j) (hd : j ≤ 2 * m) :
    Bijective (singularHomologyMap R (hyperplane m) j) := by
  rw [hyperplane, singularHomologyMap_comp]
  exact (punctured_bijective R m j hj hd).comp
    (homotopyEquivSingularHomologyEquiv R (hyperplaneEquiv m) j).symm.bijective

/-- Coordinate inclusions preserve the homology of the smaller space. -/
theorem pad_bijective (m n : ℕ) (j : ℕ) (hj : 1 ≤ j) (hd : j ≤ 2 * m) :
    Bijective (singularHomologyMap R (pad m n) j) := by
  induction n with
  | zero =>
    rw [pad, singularHomologyMap_id]
    exact Function.bijective_id
  | succ n ih =>
    rw [pad, singularHomologyMap_comp]
    exact (hyperplane_bijective R _ j hj (by omega)).comp ih

/-- Include into any larger projective space with control of homology. -/
theorem exists_inclusion {m n : ℕ} (h : m ≤ n) :
    ∃ p : C(CP m, CP n), ∀ j, 1 ≤ j → j ≤ 2 * m → Bijective (singularHomologyMap R p j) := by
  obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le h
  exact ⟨pad m d, pad_bijective R m d⟩

end TopologyByExample.BlowUp.CP
