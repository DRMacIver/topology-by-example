/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SingularHomologyBase
public import Mathlib.RingTheory.Noetherian.Basic
import Mathlib.LinearAlgebra.DFinsupp

/-!
# Independent retracts in positive homology

Suppose each retraction up to homotopy is nullhomotopic on the other copies.
The induced maps into the ambient space give independent summands in each
positive degree. If the ambient homology module is Noetherian, only finitely
many of the summands can be nonzero.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open CategoryTheory Function

namespace TopologyByExample.IndependentRetracts

universe u

variable {J : Type*} {Y : Type u} [TopologicalSpace Y]

section Family

variable {A : J → Type u} [∀ j, TopologicalSpace (A j)]
  (i : ∀ j, C(A j, Y)) (p : ∀ j, C(Y, A j))
  (h : ∀ j, ((p j).comp (i j)).Homotopic (.id _))
  (h' : ∀ j k, j ≠ k → ((p j).comp (i k)).Nullhomotopic)
  (R : Type) [CommRing R]

include h in
/-- The projection onto a homotopy retract recovers every class of the retract. -/
theorem leftInverse (n : ℕ) (j : J) :
    LeftInverse (singularHomologyMap R (p j) n).hom (singularHomologyMap R (i j) n).hom := by
  intro x
  change (singularHomologyMap R (i j) n ≫ singularHomologyMap R (p j) n) x = x
  rw [← singularHomologyMap_comp, singularHomologyMap_congr_homotopic R (h j),
    singularHomologyMap_id]
  rfl

include h' in
private theorem range_le_ker {n : ℕ} (hn : 1 ≤ n) {j k : J} (hne : j ≠ k) :
    LinearMap.range (singularHomologyMap R (i k) n).hom ≤
      LinearMap.ker (singularHomologyMap R (p j) n).hom := by
  rintro _ ⟨x, rfl⟩
  obtain ⟨a, ha⟩ := h' j k hne
  let f := ContinuousMap.const (A k) (PUnit.unit : PUnit.{u + 1})
  let g := ContinuousMap.const PUnit.{u + 1} a
  change (singularHomologyMap R (i k) n ≫ singularHomologyMap R (p j) n) x = 0
  rw [← singularHomologyMap_comp, singularHomologyMap_congr_homotopic R ha,
    show ContinuousMap.const (A k) a = g.comp f from rfl, singularHomologyMap_comp,
    ConcreteCategory.comp_apply, (totallyDisconnected_singularHomology_subsingleton R hn).elim
      (singularHomologyMap R f n x) 0, map_zero]

include h h'

/-- Each homology image meets the sum of all the others only in zero. -/
theorem independent {n : ℕ} (hn : 1 ≤ n) :
    iSupIndep fun j ↦ LinearMap.range (singularHomologyMap R (i j) n).hom := by
  intro j
  refine Disjoint.mono_right (iSup₂_le fun k hk ↦ range_le_ker i p h' R hn hk.symm) ?_
  rw [Submodule.disjoint_def]
  rintro _ ⟨x, rfl⟩ hx
  have he : x = 0 := (leftInverse i p h R n j x).symm.trans hx
  rw [he, map_zero]

/-- A finite sum of classes from the retracts vanishes exactly when every class vanishes. -/
theorem sum_eq_zero_iff {n : ℕ} (hn : 1 ≤ n) (s : Finset J)
    (x : ∀ j, SingularHomology R (A j) n) :
    (∑ j ∈ s, singularHomologyMap R (i j) n (x j)) = 0 ↔ ∀ j ∈ s, x j = 0 := by
  constructor
  · intro hz j hj
    have he := (iSupIndep_iff_finsetSum_eq_zero_imp_eq_zero _).mp
      (independent i p h h' R hn) s (fun k ↦ singularHomologyMap R (i k) n (x k))
      (fun k _ ↦ ⟨x k, rfl⟩) hz j hj
    exact (leftInverse i p h R n j).injective (he.trans (map_zero _).symm)
  · exact fun hx ↦ Finset.sum_eq_zero fun j hj ↦ by rw [hx j hj, map_zero]

/-- In a Noetherian ambient homology module only finitely many retracts can have
nonzero homology in the given positive degree. -/
theorem finite_nontrivial {n : ℕ} (hn : 1 ≤ n) [IsNoetherian R (SingularHomology R Y n)] :
    {j | Nontrivial (SingularHomology R (A j) n)}.Finite := by
  apply (Submodule.finite_ne_bot_of_iSupIndep (independent i p h h' R hn)).subset
  intro j hj he
  obtain ⟨x, hx⟩ := @exists_ne _ hj 0
  have hz : (singularHomologyMap R (i j) n).hom x ∈
      LinearMap.range (singularHomologyMap R (i j) n).hom := ⟨x, rfl⟩
  rw [he, Submodule.mem_bot] at hz
  exact hx ((leftInverse i p h R n j).injective (hz.trans (map_zero _).symm))

end Family

/-- If infinitely many independent copies of one space occur as homotopy retracts,
its homology vanishes in every positive degree where the ambient module is Noetherian. -/
theorem positive [Infinite J] {A : Type u} [TopologicalSpace A]
    (i : J → C(A, Y)) (p : J → C(Y, A))
    (h : ∀ j, ((p j).comp (i j)).Homotopic (.id _))
    (h' : ∀ j k, j ≠ k → ((p j).comp (i k)).Nullhomotopic)
    (R : Type) [CommRing R] {n : ℕ} (hn : 1 ≤ n)
    [IsNoetherian R (SingularHomology R Y n)] : Subsingleton (SingularHomology R A n) := by
  refine (subsingleton_or_nontrivial _).resolve_right fun ha ↦ ?_
  exact Set.infinite_univ ((finite_nontrivial (A := fun _ ↦ A) i p h h' R hn).subset
    fun _ _ ↦ ha)

end TopologyByExample.IndependentRetracts
