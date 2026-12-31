/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.Theorems.CoherentDispersion
public import TopologyByExample.Theorems.RadialMore
import all TopologyByExample.Theorems.CoherentDispersion
import all TopologyByExample.Theorems.RadialMore
import TopologyByExample.Theorems.CoherentTotallyDisconnected
import Mathlib.Topology.Compactification.OnePoint.Basic
import Mathlib.Tactic.TypeStar

/-!
# Countable compact sets off one exceptional point

In a coherent T₁ space, a compact set whose complement of one point
is totally disconnected is closed under compact Hausdorff tests.
For countable sets these tests suffice in a pseudoradial space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.DispersionFan

universe u

variable {X : Type u} [TopologicalSpace X]

/-- The compact sets needed for the fan argument. -/
@[expose] def ClosedOff (X : Type*) [TopologicalSpace X] : Prop :=
  ∀ (A : Set X) (x : X), IsCompact A → A.Countable →
    IsTotallyDisconnected (A \ {x}) → IsClosed A

variable [T1Space X] [CoherentSpace X]

private theorem test {K : Type*} [TopologicalSpace K] [CompactSpace K] [T2Space K]
    {A : Set X} {x : X} (ha : IsCompact A) (hd : IsTotallyDisconnected (A \ {x}))
    {g : K → X} (hg : Continuous g) : IsClosed (g ⁻¹' A) := by
  refine isClosed_of_closure_subset fun t ht ↦ ?_
  by_cases h : g t = x
  · by_cases hx : x ∈ A
    · exact show g t ∈ A from h.symm ▸ hx
    obtain ⟨a, ha, hat⟩ := CoherentDispersion.specialisation hg ht ha
      (show A ⊆ A \ {x} from fun _ hy ↦ ⟨hy, fun he ↦ hx (he ▸ hy)⟩) hd
      (fun _ _ _ _ hp ↦ specializes_iff_eq.mp hp)
    exact show g t ∈ A from specializes_iff_eq.mp hat ▸ ha
  obtain ⟨C, htC, hc, hs⟩ := exists_mem_nhds_isClosed_subset
    ((isClosed_singleton.isOpen_compl.preimage hg).mem_nhds
      (show t ∈ g ⁻¹' ({x}ᶜ : Set X) from h))
  have hk : IsCompact (A ∩ g '' C) :=
    CoherentSpace.isCompact_inter _ _ ha (CoherentTotallyDisconnected.isSaturated_of_t1 _)
      (hc.isCompact.image hg) (CoherentTotallyDisconnected.isSaturated_of_t1 _)
  have ht' : t ∈ closure (g ⁻¹' (A ∩ g '' C)) := by
    apply mem_closure_iff_nhds.mpr
    intro U hu
    obtain ⟨z, hz, hz'⟩ := mem_closure_iff_nhds.mp ht _ (inter_mem hu htC)
    exact ⟨z, hz.1, hz', mem_image_of_mem _ hz.2⟩
  have hsub : A ∩ g '' C ⊆ A \ {x} := by
    rintro _ ⟨hy, z, hz, rfl⟩
    exact ⟨hy, hs hz⟩
  obtain ⟨a, ham, hat⟩ := CoherentDispersion.specialisation hg ht' hk hsub hd
    (fun _ _ _ _ hp ↦ specializes_iff_eq.mp hp)
  exact show g t ∈ A from specializes_iff_eq.mp hat ▸ ham.1

/-- In the compactly generated case use the compact Hausdorff test directly. -/
theorem closedOff_of_compactlyGenerated [CompactlyGeneratedSpace X] : ClosedOff X :=
  fun _ _ ha _ hd ↦ CompactlyGeneratedSpace.isClosed' fun _ _ _ _ _ hg ↦ test ha hd hg

open scoped _root_.OnePoint

/-- A countable sequentially closed subset of a pseudoradial space is closed. -/
theorem closedOff_of_pseudoradial [RadialMore.Pseudo X] : ClosedOff X := by
  intro A x ha hc hd
  apply RadialMore.Pseudo.out
  apply RadialMore.countable_closed hc
  intro f y hf hy
  let g (z : OnePoint ℕ) := OnePoint.elim z y f
  have hg : Continuous g := (OnePoint.continuous_iff_from_nat _).mpr hy
  exact (test ha hd hg).closure_subset_iff.mpr (show range ((↑) : ℕ → OnePoint ℕ) ⊆ _ from by
    rintro _ ⟨n, rfl⟩; exact hf n) (OnePoint.denseRange_coe ∞)

end TopologyByExample.DispersionFan
