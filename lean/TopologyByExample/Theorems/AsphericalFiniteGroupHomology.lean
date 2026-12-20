/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MarkedSingularChains
import TopologyByExample.Theorems.CyclicDiskComparison
import all TopologyByExample.Theorems.PathComponentTorsion
import all TopologyByExample.Theorems.AsphericalOddHomology
import all TopologyByExample.Theorems.DispersionHomotopy

/-!
# Integral homology of an aspherical space with finite fundamental groups

The tensor action associated with a subgroup of prime order detects
homology in one of two consecutive degrees. Using more copies of the coset
space makes the degrees arbitrarily large. This requires no covering space
or local hypotheses on the original space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open CategoryTheory

namespace TopologyByExample.AveragedCones

open CWComplexes CWComplexes.CyclicChains

variable {X : Type*} [TopologicalSpace X] [AsphericalSpace X]

private theorem no_bound [PathConnectedSpace X] (x : X)
    [Finite (FundamentalGroup X x)] [Nontrivial (FundamentalGroup X x)]
    (N : ℕ) (hN : ∀ n ≥ N, Subsingleton (SingularHomology ℤ X (n + 1))) : False := by
  classical
  apply of_marked_chains x (MulEquiv.refl _)
  intro A _ _ d dd de h0 hp π onto orb proj
  apply Disk.with_cosets (G := FundamentalGroup X x) (N + 1)
  intro I H _ _ _ _ _ _ T hT
  obtain ⟨m, hm, htop⟩ : ∃ m, N ≤ m ∧ m + 2 = T.top :=
    ⟨T.J.card * 2 - 2, by omega, by unfold Disk.FixedData.top; omega⟩
  obtain ⟨a, -⟩ := onto 0 (ContinuousMap.const _ x)
  obtain ⟨f, y, z, hy, hf, hn⟩ :=
    T.detect A d dd de h0 hp a htop (π (m + 2)) (π (m + 1)) (onto _) (orb _) (orb _)
  have hc : concreteBoundary ℤ X m (project (π (m + 1)) z) = 0 := by
    apply nsmul_right_injective (Fintype.card_ne_zero (α := H))
    change Fintype.card H • concreteBoundary ℤ X m (project (π (m + 1)) z) =
      Fintype.card H • (0 : ConcreteChain ℤ X m)
    rw [← map_nsmul, ← hy, ← proj, smul_zero]
    exact LinearMap.congr_fun (concreteBoundary_comp_concreteBoundary _ _ _) _
  have := hN m hm
  obtain ⟨v, hv⟩ := concrete_boundary_exists _ hc
  have hc' : concreteBoundary ℤ X (m + 1) (project (π (m + 2)) y - Fintype.card H • v) = 0 := by
    rw [map_sub, proj, hy, map_nsmul, hv, sub_self]
  have := hN (m + 1) (by omega)
  obtain ⟨w, hw⟩ := concrete_boundary_exists _ hc'
  obtain ⟨b, hb⟩ := project_surjective _ (onto (m + 3)) w
  have he := hf b
  rw [← proj, hb, hw, map_sub, map_nsmul, sub_eq_zero] at he
  exact hn ⟨f v, he.trans (nsmul_eq_mul _ _)⟩

/-- A finite nontrivial fundamental group at even one basepoint forces
nonzero integral homology in arbitrarily high degrees. -/
theorem unbounded_of_finite_fundamentalGroup (x : X)
    [Finite (FundamentalGroup X x)] [Nontrivial (FundamentalGroup X x)] (N : ℕ) :
    ∃ n ≥ N, ¬ Subsingleton (SingularHomology ℤ X (n + 1)) := by
  let p : pathComponent x := ⟨x, mem_pathComponent_self x⟩
  have : PathConnectedSpace (pathComponent x) :=
    isPathConnected_iff_pathConnectedSpace.mp isPathConnected_pathComponent
  have := asphericalSpace_pathComponent x
  let e : FundamentalGroup (pathComponent x) p ≃* FundamentalGroup X x :=
    pathComponentEquiv x p
  have : Finite (FundamentalGroup (pathComponent x) p) := Finite.of_injective _ e.injective
  have : Nontrivial (FundamentalGroup (pathComponent x) p) := e.surjective.nontrivial
  by_contra! hv
  exact no_bound p N fun n hn ↦ by
    have := hv n hn
    exact component_vanishing x

variable [h : FiniteFundamentalGroupSpace X]

/-- Finite generation of total homology forces the finite fundamental
groups of an aspherical space to be trivial. -/
theorem torsionFree_of_finite_fg [hf : FinitelyGeneratedHomologySpace X] :
    TorsionFreeFundamentalGroupSpace X := by
  obtain ⟨N, hN⟩ := hf.bounded
  constructor
  intro x g _ _ _
  by_contra hg
  have := h.out x
  have : Nontrivial (FundamentalGroup X x) := ⟨g, 1, hg⟩
  obtain ⟨n, hn, hv⟩ := unbounded_of_finite_fundamentalGroup x N
  exact hv (hN _ (by omega))

omit [AsphericalSpace X] [FiniteFundamentalGroupSpace X] in
private theorem component_torsionFree [ht : TorsionFreeHomologySpace X] (x : X) :
    TorsionFreeHomologySpace (pathComponent x) := by
  have hs : TorsionFreeHomologySpace (pathComponent x ⊕ ((pathComponent x)ᶜ : Set X)) := by
    refine ⟨fun n z k hk hz ↦ ?_⟩
    let e := (BiconnectedSpace.sumIso x ℤ n).toLinearEquiv
    apply e.injective
    rw [map_zero]
    exact ht.out n _ k hk (by rw [← map_nsmul, hz, map_zero])
  exact (sum_torsionFreeHomology_iff.mp hs).1

/-- Torsion-free integral homology also forces the finite fundamental
groups of an aspherical space to be trivial. -/
theorem torsionFree_of_finite_homology [TorsionFreeHomologySpace X] :
    TorsionFreeFundamentalGroupSpace X := by
  constructor
  intro x g _ _ _
  let p : pathComponent x := ⟨x, mem_pathComponent_self x⟩
  have : PathConnectedSpace (pathComponent x) :=
    isPathConnected_iff_pathConnectedSpace.mp isPathConnected_pathComponent
  have := asphericalSpace_pathComponent x
  have := h.out x
  have : FiniteFundamentalGroupSpace (pathComponent x) :=
    ⟨fun y ↦ Finite.of_injective _ (pathComponentEquiv x y).injective⟩
  have : RationallyAcyclicSpace (pathComponent x) := rationallyAcyclic
  have := component_torsionFree x
  have ha : AcyclicSpace (pathComponent x) := rationallyAcyclic_torsionFreeHomology_acyclic
  by_contra hne
  let e := pathComponentEquiv x p
  have : Finite (FundamentalGroup (pathComponent x) p) := FiniteFundamentalGroupSpace.out p
  have : Nontrivial (FundamentalGroup (pathComponent x) p) :=
    ⟨e.symm g, e.symm 1, e.symm.injective.ne hne⟩
  exact no_bound p 0 fun _ _ ↦ ha.vanish _ (by omega)

end TopologyByExample.AveragedCones
