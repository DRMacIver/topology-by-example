/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BlockTip
public import TopologyByExample.Theorems.TipGroup
public import TopologyByExample.Theorems.ProjectionEuler
import all TopologyByExample.Theorems.DispersionHomotopy
import all TopologyByExample.Theorems.TipRational
import TopologyByExample.Theorems.CWComplexExclusionsBase

/-!
# Fundamental groups and homology of the one-point colour extension

If no path joins the new point to the original space, each singular simplex
lies on one side. The new point contributes a free summand in degree zero,
and all fundamental groups at old points are unchanged.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set CategoryTheory

namespace TopologyByExample.BlockTip

open CWComplexes IndependentProjection

variable {X B : Type} [TopologicalSpace X] (c : X → B)
  (hp : ∀ {a b : Space c}, Joined a b → (a ∈ range (old c) ↔ b ∈ range (old c)))

include hp

/-- The isomorphism induced by including the original space. -/
noncomputable def oldFundamentalGroupEquiv (x : X) :
    FundamentalGroup X x ≃* FundamentalGroup (Space c) (old c x) :=
  (Homeomorph.fundamentalGroupMulEquiv (old_embedding c).isEmbedding.toHomeomorph x).trans
    (PathPieces.fundamentalGroupEquiv (fun _ _ ↦ hp) _)

/-- The new point has trivial fundamental group. -/
theorem subsingleton_tip : Subsingleton (FundamentalGroup (Space c) (tip c)) := by
  let S : Set (Space c) := (range (old c))ᶜ
  have : ContractibleSpace S := contractible c
  have ht : tip c ∈ S := by rintro ⟨x, hx⟩; exact old_ne_tip c x hx
  let e := PathPieces.fundamentalGroupEquiv (S := S) (fun _ _ h ↦ not_congr (hp h)) ⟨tip c, ht⟩
  exact e.symm.injective.subsingleton

/-- Each old fundamental group remains finitely generated and the new group is trivial. -/
theorem fgFundamentalGroup [h : FinitelyGeneratedFundamentalGroupSpace X] :
    FinitelyGeneratedFundamentalGroupSpace (Space c) := by
  constructor
  intro z
  cases z with
  | none =>
    have := subsingleton_tip c hp
    exact inferInstanceAs (Group.FG (FundamentalGroup (Space c) (tip c)))
  | some x =>
    have := h.out x
    let e := oldFundamentalGroupEquiv c hp x
    exact Group.fg_of_surjective (f := e.toMonoidHom) e.surjective

/-- Adding a singleton path component introduces no fundamental group torsion. -/
theorem torsionFreeFundamentalGroup [h : TorsionFreeFundamentalGroupSpace X] :
    TorsionFreeFundamentalGroupSpace (Space c) := by
  constructor
  intro z
  cases z with
  | none => exact fun _ _ _ _ ↦ (subsingleton_tip c hp).elim _ _
  | some x =>
    change ∀ (g : FundamentalGroup (Space c) (old c x)) (n : ℕ), n ≠ 0 → g ^ n = 1 → g = 1
    intro g n hn hg
    let e := (oldFundamentalGroupEquiv c hp x).symm
    apply e.injective
    rw [map_one]
    exact h.out _ _ n hn (by rw [← map_pow, hg, map_one])

/-- The new point is its own path component. -/
theorem pathComponent_tip : pathComponent (tip c) = {tip c} := by
  refine Subset.antisymm (fun z hz ↦ ?_) (singleton_subset_iff.mpr (mem_pathComponent_self _))
  rw [← compl_range_old c]
  intro hz'
  obtain ⟨x, hx⟩ := (hp (mem_pathComponent_iff.mp hz)).mpr hz'
  exact old_ne_tip c x hx

/-- On singular homology the new point has the same effect as an isolated point. -/
noncomputable def homologyEquiv (R : Type) [CommRing R] (n : ℕ) :
    SingularHomology R (({tip c} : Set (Space c)) ⊕ X) n ≃ₗ[R]
      SingularHomology R (Space c) n := by
  let e := (BiconnectedSpace.sumIso (tip c) R n).toLinearEquiv
  refine (Homeomorph.singularHomologyEquiv R ?_ n).trans e
  rw [pathComponent_tip c hp, show ({tip c}ᶜ : Set (Space c)) = range (old c) from
    by rw [← compl_range_old c, compl_compl]]
  exact Homeomorph.sumCongr (Homeomorph.refl _) (old_embedding c).isEmbedding.toHomeomorph

/-- Adjoining a point as a separate path component preserves finite generation. -/
theorem fgHomology [FinitelyGeneratedHomologySpace X] :
    FinitelyGeneratedHomologySpace (Space c) := by
  have hs : FinitelyGeneratedHomologySpace (({tip c} : Set (Space c)) ⊕ X) :=
    sum_finitelyGeneratedHomology_iff.mpr ⟨subsingleton_finitelyGeneratedHomology, inferInstance⟩
  obtain ⟨N, hN⟩ := hs.bounded
  refine ⟨⟨N, fun n hn ↦ ?_⟩, fun n ↦ ?_⟩
  · have := hN n hn
    exact (homologyEquiv c hp ℤ n).toEquiv.symm.subsingleton
  · have := hs.fg n
    exact Module.Finite.equiv (homologyEquiv c hp ℤ n)

/-- The original integral homology is a summand of that of the extension. -/
theorem not_fgHomology (h : ¬ FinitelyGeneratedHomologySpace X) :
    ¬ FinitelyGeneratedHomologySpace (Space c) := by
  intro hs
  obtain ⟨N, hN⟩ := hs.bounded
  suffices hg : FinitelyGeneratedHomologySpace (({tip c} : Set (Space c)) ⊕ X) from
    h (sum_finitelyGeneratedHomology_iff.mp hg).2
  refine ⟨⟨N, fun n hn ↦ ?_⟩, fun n ↦ ?_⟩
  · have := hN n hn
    exact (homologyEquiv c hp ℤ n).toEquiv.subsingleton
  · have := hs.fg n
    exact Module.Finite.equiv (homologyEquiv c hp ℤ n).symm

/-- The singleton contributes no first homology. -/
theorem trivialFirst [TrivialFirstHomologySpace X] : TrivialFirstHomologySpace (Space c) := by
  have hs : TrivialFirstHomologySpace (({tip c} : Set (Space c)) ⊕ X) :=
    sum_trivialFirstHomology_iff.mpr ⟨subsingleton_trivialFirstHomology, inferInstance⟩
  have := hs.out
  exact ⟨(homologyEquiv c hp ℤ 1).toEquiv.symm.subsingleton⟩

/-- The new degree-zero summand is torsion free. -/
theorem torsionFreeHomology [TorsionFreeHomologySpace X] :
    TorsionFreeHomologySpace (Space c) := by
  have hs : TorsionFreeHomologySpace (({tip c} : Set (Space c)) ⊕ X) :=
    sum_torsionFreeHomology_iff.mpr ⟨subsingleton_torsionFreeHomology, inferInstance⟩
  refine ⟨fun n x k hk hx ↦ ?_⟩
  let e := (homologyEquiv c hp ℤ n).symm
  apply e.injective
  rw [map_zero]
  exact hs.out n _ k hk (by rw [← map_nsmul, hx, map_zero])

/-- The new singleton path component contributes one to the Euler characteristic. -/
theorem euler_add_one {z : ℤ} (h : HasEuler X z) : HasEuler (Space c) (z + 1) := by
  rw [add_comm]
  obtain ⟨N, hv, hf, he⟩ := (CountableTip.point_euler ({tip c} : Set (Space c))).sum h
  refine ⟨N, fun n hn ↦ ?_, fun n ↦ ?_, ?_⟩
  · have := hv n hn
    exact (homologyEquiv c hp ℚ n).toEquiv.symm.subsingleton
  · have := hf n
    exact Module.Finite.equiv (homologyEquiv c hp ℚ n)
  · rw [← he]
    apply Finset.sum_congr rfl
    intro n _
    rw [(homologyEquiv c hp ℚ n).finrank_eq]

end TopologyByExample.BlockTip
