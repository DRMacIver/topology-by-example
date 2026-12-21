/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CountableTipPaths
import TopologyByExample.Theorems.CWComplexExclusionsBase
import all TopologyByExample.Theorems.DispersionHomotopy

/-!
# Homology after adjoining a cocountable point

Every singular simplex meeting the new point is constant there. The singular homology
is therefore that of the sum of a singleton and the original space, even when the
singleton is not open.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set CategoryTheory

namespace TopologyByExample.CountableTip

open CWComplexes

variable {X : Type} [TopologicalSpace X] [T2Space X] [SequentialSpace X]

/-- The new point forms its own path component. -/
theorem pathComponent_tip : pathComponent (tip : Space X) = {tip} := by
  refine Subset.antisymm (fun z hz ↦ ?_) (singleton_subset_iff.mpr (mem_pathComponent_self _))
  rw [← compl_range_old]
  intro hz'
  obtain ⟨x, hx⟩ := (path_mem (mem_pathComponent_iff.mp hz)).mpr hz'
  exact old_ne_tip x hx

/-- Adjoining the point has the same effect on homology as adding an isolated point. -/
noncomputable def homologyEquiv (R : Type) [CommRing R] (n : ℕ) :
    SingularHomology R (({tip} : Set (Space X)) ⊕ X) n ≃ₗ[R] SingularHomology R (Space X) n := by
  let e := (BiconnectedSpace.sumIso (tip : Space X) R n).toLinearEquiv
  refine (Homeomorph.singularHomologyEquiv R ?_ n).trans e
  rw [pathComponent_tip, show ({tip}ᶜ : Set (Space X)) = range old from
    by rw [← compl_range_old, compl_compl]]
  exact Homeomorph.sumCongr (Homeomorph.refl _) old_embedding.isEmbedding.toHomeomorph

/-- Finite generation of total integral homology survives the extension. -/
theorem fgHomology [FinitelyGeneratedHomologySpace X] :
    FinitelyGeneratedHomologySpace (Space X) := by
  have hs : FinitelyGeneratedHomologySpace (({tip} : Set (Space X)) ⊕ X) :=
    sum_finitelyGeneratedHomology_iff.mpr ⟨subsingleton_finitelyGeneratedHomology, inferInstance⟩
  obtain ⟨N, hN⟩ := hs.bounded
  refine ⟨⟨N, fun n hn ↦ ?_⟩, fun n ↦ ?_⟩
  · have := hN n hn
    exact (homologyEquiv ℤ n).toEquiv.symm.subsingleton
  · have := hs.fg n
    exact Module.Finite.equiv (homologyEquiv ℤ n)

/-- The new point contributes no first homology. -/
theorem trivialFirst [TrivialFirstHomologySpace X] : TrivialFirstHomologySpace (Space X) := by
  have hs : TrivialFirstHomologySpace (({tip} : Set (Space X)) ⊕ X) :=
    sum_trivialFirstHomology_iff.mpr ⟨subsingleton_trivialFirstHomology, inferInstance⟩
  have := hs.out
  exact ⟨(homologyEquiv ℤ 1).toEquiv.symm.subsingleton⟩

/-- The new point introduces no torsion in integral homology. -/
theorem torsionFreeHomology [TorsionFreeHomologySpace X] :
    TorsionFreeHomologySpace (Space X) := by
  have hs : TorsionFreeHomologySpace (({tip} : Set (Space X)) ⊕ X) :=
    sum_torsionFreeHomology_iff.mpr ⟨subsingleton_torsionFreeHomology, inferInstance⟩
  refine ⟨fun n x k hk hx ↦ ?_⟩
  let e := (homologyEquiv (X := X) ℤ n).symm
  apply e.injective
  rw [map_zero]
  exact hs.out n _ k hk (by rw [← map_nsmul, hx, map_zero])

end TopologyByExample.CountableTip
