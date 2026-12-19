/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProjectionLoopEnds
public import TopologyByExample.Theorems.ProjectionEuler
import all TopologyByExample.Theorems.DispersionHomotopy
import all TopologyByExample.Theorems.HighLeverageImplications
import TopologyByExample.Theorems.LeafBundle021
import TopologyByExample.Theorems.HomologyPairs
import TopologyByExample.Theorems.WeakSphere
import all TopologyByExample.Theorems.ProjectionLong

/-!
# Homology of the compactified long line

The long line and the singleton at infinity are weakly contractible.
Although they do not give a topological sum decomposition, separating
them leaves the singular simplicial set unchanged.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Topology
open scoped OnePoint

namespace TopologyByExample.IndependentProjection.LoopEnds

open CWComplexes

private abbrev Point := pathComponent (∞ : Space)

private abbrev Main := (Pointᶜ : Set Space)

private theorem main_eq : Main = range (OnePoint.some : LongLine → Space) := by
  unfold Main Point
  rw [component, OnePoint.compl_infty]

private def line : LongLine ≃ₜ Main :=
  OnePoint.isOpenEmbedding_coe.isEmbedding.toHomeomorph.trans (Homeomorph.setCongr main_eq.symm)

private theorem point_contractible : ContractibleSpace Point := by
  unfold Point
  rw [component]
  infer_instance

private theorem simple (x : Space) : SimplyConnectedSpace (pathComponent x) := by
  cases x using OnePoint.rec with
  | infty =>
    have := point_contractible
    exact contractible_simplyConnected
  | coe x =>
    have eq : pathComponent (x : Space) = Main := by
      rw [main_eq]
      refine Subset.antisymm (fun _ h ↦ stays h ⟨x, rfl⟩) ?_
      rintro _ ⟨y, rfl⟩
      exact (PathPreconnectedSpace.joined x y).map OnePoint.continuous_coe
    rw [eq]
    exact (Homeomorph.simplyConnectedSpace_iff line).mp
      (LocalHomotopy.simplyConnected_of_weak LongLineMultiplication.weak)

/-- Both path components have trivial, hence abelian, fundamental groups. -/
theorem abelian : AbelianFundamentalGroupSpace Space := by
  refine ⟨fun x a b ↦ ?_⟩
  have := simple x
  let e := (HighLeverage.fundamentalGroupPathComponentEquiv x).symm
  apply e.injective
  rw [map_mul, map_mul]
  exact simplyConnected_abelianFundamentalGroup.out _ _ _

private abbrev Pieces := Point ⊕ Main

private def split (R : Type) [CommRing R] (n : ℕ) :
    SingularHomology R Pieces n ≃ₗ[R] SingularHomology R Space n :=
  (BiconnectedSpace.sumIso (∞ : Space) R n).toLinearEquiv

private theorem acyclic_main : AcyclicSpace Main :=
  (Homeomorph.acyclicSpace_iff line).mp (LocalHomotopy.acyclic_of_weak LongLineMultiplication.weak)

private theorem acyclic_point : AcyclicSpace Point := by
  have := point_contractible
  exact contractible_acyclic

theorem trivial_first : TrivialFirstHomologySpace Space := by
  have := acyclic_main
  have := acyclic_point
  have h : TrivialFirstHomologySpace Pieces :=
    sum_trivialFirstHomology_iff.mpr ⟨acyclic_trivialFirstHomology, acyclic_trivialFirstHomology⟩
  have := h.out
  exact ⟨(split ℤ 1).symm.injective.subsingleton⟩

theorem torsion_free : TorsionFreeHomologySpace Space := by
  have := acyclic_main
  have := acyclic_point
  have h : TorsionFreeHomologySpace Pieces :=
    sum_torsionFreeHomology_iff.mpr ⟨acyclic_torsionFreeHomology, acyclic_torsionFreeHomology⟩
  refine ⟨fun n x k hk hx ↦ ?_⟩
  apply (split ℤ n).symm.injective
  rw [map_zero]
  exact h.out n _ k hk (by rw [← map_nsmul, hx, map_zero])

theorem finitely_generated : FinitelyGeneratedHomologySpace Space := by
  have := acyclic_main
  have := acyclic_point
  have h : FinitelyGeneratedHomologySpace Pieces :=
    sum_finitelyGeneratedHomology_iff.mpr
      ⟨acyclic_finitelyGeneratedHomology, acyclic_finitelyGeneratedHomology⟩
  obtain ⟨N, hn⟩ := h.bounded
  refine ⟨⟨N, fun n h' ↦ ?_⟩, fun n ↦ ?_⟩
  · have := hn n h'
    exact (split ℤ n).symm.injective.subsingleton
  have := h.fg n
  exact Module.Finite.equiv (split ℤ n)

theorem finite_rational : FiniteRationalHomology Space := by
  have := acyclic_main
  have := acyclic_point
  have h : FiniteRationalHomology Pieces :=
    sum_finiteRationalHomology_iff.mpr
      ⟨finite_rational_of_acyclic Point, finite_rational_of_acyclic Main⟩
  obtain ⟨N, hn⟩ := h.1
  refine ⟨⟨N, fun n h' ↦ ?_⟩, fun n ↦ ?_⟩
  · have := hn n h'
    exact (split ℚ n).symm.injective.subsingleton
  have := h.2 n
  exact Module.Finite.equiv (split ℚ n)

end TopologyByExample.IndependentProjection.LoopEnds
