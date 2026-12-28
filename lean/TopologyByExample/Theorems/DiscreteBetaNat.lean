/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactHausdorffClasses
public import TopologyByExample.Theorems.DeltaSetSpaceCompact
public import TopologyByExample.Theorems.DiscreteCovers
import TopologyByExample.Spaces.StoneCechNaturals
import Mathlib.Tactic.TypeStar

/-!
# Two obstructions from the Stone–Čech compactification of the naturals

Its weight bounds the size of every discrete subspace, while its
non-scatteredness rules out the Δ property.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Cardinal Topology TopologicalSpace

namespace TopologyByExample

open CompactHausdorff

variable {X : Type*} [TopologicalSpace X]

/-- A small basis bounds the size of every layer of a σ-discrete space. -/
theorem SigmaDiscreteSpace.cardinality_le_continuum [SigmaDiscreteSpace X]
    [h : WeightAtMostContinuum X] : #X ≤ 𝔠 := by
  obtain ⟨D, he, hd⟩ := SigmaDiscreteSpace.out (X := X)
  obtain ⟨B, hb, hB⟩ := h.out
  have size (n : ℕ) : #(D n) ≤ 𝔠 := by
    have pick (x : D n) : ∃ U : B, x.val ∈ U.val ∧ U.val ∩ D n ⊆ {x.val} := by
      obtain ⟨V, hv, hv'⟩ := isDiscrete_iff_forall_mem_exists_isOpen.mp (hd n) _ x.property
      have hx := (hv'.symm.subset (mem_singleton _)).1
      obtain ⟨U, hu, hx', hs⟩ := hb.exists_subset_of_mem_open hx hv
      exact ⟨⟨U, hu⟩, hx', (inter_subset_inter_left _ hs).trans hv'.subset⟩
    choose U hu hi using pick
    refine (mk_le_of_injective (f := U) ?_).trans hB
    intro x y hxy
    have hx := hu x
    rw [hxy] at hx
    exact Subtype.ext (hi y ⟨hx, x.property⟩)
  have hle := mk_iUnion_le_lift D
  simp only [lift_uzero, mk_denumerable, lift_aleph0, he, mk_univ] at hle
  exact hle.trans ((mul_le_mul' aleph0_le_continuum (ciSup_le size)).trans_eq
    (mul_eq_self aleph0_le_continuum))

/-- A copy of βℕ cannot occur in a σ-discrete space. -/
theorem ContainsBetaNat.not_sigmaDiscrete [h : ContainsBetaNat X] : ¬SigmaDiscreteSpace X := by
  intro _
  obtain ⟨_, hf⟩ := h.out
  have : SigmaDiscreteSpace (Ultrafilter ℕ) :=
    SigmaDiscreteSpace.of_injective hf.continuous hf.injective
  have : ContainsBetaNat (Ultrafilter ℕ) := ⟨id, IsEmbedding.id⟩
  have : SeparableSpace (Ultrafilter ℕ) := StoneCechNaturals.separableSpace
  have : WeightAtMostContinuum (Ultrafilter ℕ) := separable_regular_weightAtMostContinuum
  exact containsBetaNat_not_cardinalityAtMostContinuum (X := Ultrafilter ℕ)
    SigmaDiscreteSpace.cardinality_le_continuum

/-- The Stone–Čech compactification of the naturals is compact Hausdorff and non-scattered. -/
theorem ContainsBetaNat.not_deltaSet [h : ContainsBetaNat X] : ¬DeltaSetSpace X := by
  intro hd
  obtain ⟨_, hf⟩ := h.out
  exact StoneCechNaturals.not_scatteredSpace (hd.of_injective hf.continuous hf.injective).scattered

end TopologyByExample
