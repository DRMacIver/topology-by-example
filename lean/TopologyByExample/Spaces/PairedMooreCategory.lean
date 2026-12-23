/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PairedMooreSeparation
public import TopologyByExample.Spaces.MooreLSpace.Category
public import TopologyByExample.Theorems.GridProperties

/-!
# Convergence and category in the paired Moore space

The sum of the two Moore spaces is Fréchet–Urysohn, since both summands are. It has an
isolated point, and it is not Baire.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Order
open TopologyByExample.OpenProblems.Solutions.MooreLSpace

namespace TopologyByExample.PairedMoore

/-- The sum is Fréchet–Urysohn. -/
theorem frechetUrysohnSpace : FrechetUrysohnSpace Space := by
  have (b : Bool) : FrechetUrysohnSpace (Copy b) :=
    OpenProblems.Solutions.MooreLSpace.frechetUrysohnSpace z (colour b)
  refine ⟨?_⟩
  rintro A ⟨b, x⟩ hx
  have hx' : x ∈ closure (Sigma.mk b ⁻¹' A : Set (Copy b)) := by
    rw [mem_closure_iff] at hx ⊢
    intro U hU hxU
    obtain ⟨_, ⟨y, hy, rfl⟩, hA⟩ := hx _ (isOpenMap_sigmaMk (i := b) U hU) ⟨x, hxU, rfl⟩
    exact ⟨y, hy, hA⟩
  obtain ⟨u, hu, ht⟩ := FrechetUrysohnSpace.closure_subset_seqClosure _ hx'
  exact ⟨fun n ↦ ⟨b, u n⟩, hu, (continuous_sigmaMk.tendsto x).comp ht⟩

/-- The first point of the first summand is isolated. -/
theorem hasIsolatedPoint : HasIsolatedPoint Space := by
  refine ⟨atIndex false ⊥, ?_⟩
  have h : IsOpen ({⟨⊥⟩} : Set (Copy false)) :=
    isOpen_singleton_bot z (colour false) exists_linearIndependent_omegaOne.choose_spec
      (k := 0) fun β ↦ osc_succ_bot lowerTraceAxioms β
  have h' := isOpenMap_sigmaMk (i := false) _ h
  rwa [image_singleton] at h'

/-- The sum is not Baire, since the first summand is open and not Baire. -/
theorem not_baireSpace : ¬BaireSpace Space := fun _ ↦
  OpenProblems.Solutions.MooreLSpace.not_baireSpace z (colour false)
    exists_linearIndependent_omegaOne.choose_spec (shifted false) uniformKronecker
    (IsOpenEmbedding.sigmaMk (σ := Copy) (i := false)).baireSpace

end TopologyByExample.PairedMoore
