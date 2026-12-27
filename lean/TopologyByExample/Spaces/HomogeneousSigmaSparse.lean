/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.HomogeneousSigmaSupports
public import TopologyByExample.Spaces.HomogeneousSigmaLines
public import Mathlib.Topology.Compactness.Lindelof
public import Mathlib.Topology.GDelta.Basic

/-!
# Countability obstructions in Σ-products

A countable set of coordinates leaves room to change an entry.
This rules out countable pseudocharacter, separability and the
Lindelöf property over uncountable index sets.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.HomogeneousSigma

variable {A X : Type*} [TopologicalSpace X] [Nontrivial X] [Uncountable A] {b : A → X}

/-- No singleton is a countable intersection of open sets. -/
theorem not_singleton_gdelta (x : sigmaSet b) : ¬IsGδ ({x} : Set (sigmaSet b)) := by
  intro h
  obtain ⟨U, hu, he⟩ := h.eq_iInter_nat
  have hx : x ∈ ⋂ n, U n := he ▸ mem_singleton x
  choose F hf using fun n ↦ finite_control x ((hu n).mem_nhds (mem_iInter.mp hx n))
  obtain ⟨i, hi⟩ := outside_countable (countable_iUnion fun n ↦ (F n).countable_toSet)
  obtain ⟨z, hz⟩ := exists_ne (project i x)
  have hy : line x i z ∈ ({x} : Set (sigmaSet b)) := by
    rw [he]
    exact mem_iInter.mpr fun n ↦ hf n _ fun j hj ↦
      line_away x i z (fun hji ↦ hi (mem_iUnion.mpr ⟨n, show i ∈ F n from hji ▸ hj⟩))
  exact hz ((project_line x i z).symm.trans (congrArg (project i) (mem_singleton_iff.mp hy)))

theorem not_gdelta : ¬∀ x : sigmaSet b, IsGδ ({x} : Set (sigmaSet b)) :=
  fun h ↦ not_singleton_gdelta (base b) (h _)

variable [T1Space X]

/-- A countable dense set would be contained in a proper closed sector. -/
theorem not_separable : ¬SeparableSpace (sigmaSet b) := by
  intro h
  obtain ⟨s, hs, hd⟩ := exists_countable_dense (sigmaSet b)
  obtain ⟨C, hc, he⟩ := countable_support hs
  obtain ⟨i, hi⟩ := outside_countable hc
  obtain ⟨z, hz⟩ := exists_ne (b i)
  have hl := closure_minimal he (closed_sector b C) (hd (line (base b) i z))
  exact hz ((project_line (base b) i z).symm.trans (hl i hi))

/-- Coordinate inequalities with a tuple outside the Σ-product form an
open cover without a countable subcover. -/
theorem not_lindelof : ¬LindelofSpace (sigmaSet b) := by
  intro h
  choose y hy using fun i ↦ exists_ne (b i)
  let U (i : A) := project (b := b) i ⁻¹' {y i}ᶜ
  have hu (i) : IsOpen (U i) := isClosed_singleton.isOpen_compl.preimage (continuous_project _)
  have hs : univ ⊆ ⋃ i, U i := by
    intro x _
    obtain ⟨i, hi⟩ := outside_countable (show (support b x.val).Countable from x.property)
    exact mem_iUnion.mpr ⟨i, fun h' ↦ hi
      (fun he ↦ hy i ((show x.val i = y i from h').symm.trans he))⟩
  obtain ⟨C, hc, he⟩ := isLindelof_univ.elim_countable_subcover U hu hs
  let z := fill b hc (fun i ↦ y i)
  obtain ⟨i, hi, h'⟩ := mem_iUnion₂.mp (he (mem_univ z))
  exact h' (fill_inside hc (fun j ↦ y j) hi)

end TopologyByExample.HomogeneousSigma
