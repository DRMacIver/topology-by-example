/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaUnderPsiTest
public import TopologyByExample.Theorems.UnderSetCovers
public import TopologyByExample.Theorems.CantorBendixsonRank
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Spaces.ColumnLimitProfile

/-!
# Separation, covers and rank for the weakly first countable test

Deleting the new point leaves a totally disconnected space. The
remaining two layers have open singleton neighbourhoods in succession.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.Alpha.UnderPsi

open PsiSpace UnderSet UnderSet.Point

variable {A : Set (Set ℕ)}

theorem off : ∀ x ∉ addedPoints (𝒜 := A), IsOpen ({x} : Set (PsiSpace A)) := by
  rintro (n | a) h
  · exact isOpen_singleton_nat n
  exact (h (mem_range_self _)).elim

theorem ultra : UltraparacompactSpace (Model A) := UnderSet.ultra off

theorem coherent (ha : IsAlmostDisjointFamily A) : CoherentSpace (Model A) := by
  have : T2Space (PsiSpace A) := PsiSpace.t2Space ha.finite_inter
  exact UnderSet.coherent off

theorem dispersion : HasCountableDispersionSet (Model A) := UnderSet.dispersion

theorem weak : RadialMore.Weak (Model A) := by
  have : RadialMore.Weak (PsiSpace A) := RadialMore.weak_first
  exact UnderSet.weak

theorem frechet : FrechetUrysohnSpace (Model A) := UnderSet.frechet

theorem third : cbDerivedSetIter 3 (univ : Set (Model A)) = ∅ := by
  let e : PsiSpace A → Model A := old
  have he : IsOpenEmbedding e := embedding
  have hn (n : ℕ) : e (nat n) ∉ cbDerivedSet (univ : Set (Model A)) := by
    intro h
    obtain ⟨_, ⟨z, hz, rfl⟩, _, h'⟩ := mem_closure_iff.mp h.2 _
      (he.isOpenMap _ (isOpen_singleton_nat n)) (mem_image_of_mem _ (mem_singleton _))
    exact h' (congrArg e (mem_singleton_iff.mp hz))
  have hp (y : Model A) (hy : y ∈ cbDerivedSetIter 2 univ) : y = root := by
    cases y with
    | root => rfl
    | old z =>
      cases z with
      | nat n => exact (hn n hy.1).elim
      | point a =>
        obtain ⟨_, ⟨z, hz, rfl⟩, hk, h'⟩ := mem_closure_iff.mp hy.2 _
          (he.isOpenMap _ (isOpen_basic a ∅)) (mem_image_of_mem _ (mem_basic a ∅))
        cases z with
        | nat n => exact (hn n hk).elim
        | point b =>
          exact (h' (congrArg (fun i ↦ e (point i)) (inr_mem_basic_iff.mp hz))).elim
  refine eq_empty_iff_forall_notMem.mpr fun y hy ↦ ?_
  obtain ⟨z, _, hz, h'⟩ := mem_closure_iff.mp hy.2 _ isOpen_univ (mem_univ _)
  exact h' ((hp z hz).trans (hp y hy.1).symm)

theorem rank : FiniteCantorBendixsonRankSpace (Model A) := ⟨3, third⟩

theorem sober : SoberSpace (Model A) := by
  have : FiniteCantorBendixsonRankSpace (Model A) := rank
  have : ScatteredSpace (Model A) := scatteredSpace_of_finiteCantorBendixsonRankSpace
  exact soberSpace_of_scatteredSpace

end TopologyByExample.Alpha.UnderPsi
