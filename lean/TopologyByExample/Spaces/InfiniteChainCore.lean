/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.InfiniteChainProjection
public import TopologyByExample.Theorems.TinyBundle048

/-!
# Core compactness of infinite-chain extensions

Every open set defined by a level restriction comes with a section
of the projection choosing the least available point in each fibre.
Such sections lift way-below relations to the extension.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.InfiniteChain

open OpenProblems.SpmAndArxivSurveys OpenProblems.Solutions.CoSober
open ChainExt

variable {Z : Type*} [TopologicalSpace Z] [PreirreducibleSpace Z] (o : Z)

/-- Select the least point available in each fibre after the level restriction. -/
theorem exists_least_section (y : Space o) :
    ∃ s : Z → Space o, Function.RightInverse s (proj o) ∧
      (∀ z, s z ∈ window o y) ∧ ∀ x ∈ window o y, SpecLe (s (proj o x)) x := by
  classical
  rcases y with w | n
  · exact ⟨mu o, fun _ ↦ rfl, fun _ ↦ mem_univ _, fun x _ ↦ specLe_kernel o x⟩
  let s : Z → Space o := fun z ↦ if z = o then pt o n else mu o z
  refine ⟨s, ?_, ?_, ?_⟩
  · intro z
    dsimp only [s]
    split_ifs with he
    · exact he.symm
    exact rfl
  · intro z
    dsimp only [s]
    split_ifs with he
    · exact le_refl n
    exact he
  rintro (z | m) hx
  · change SpecLe (s z) (mu o z)
    rw [show s z = mu o z from ite_eq_right hx]
    exact specLe_refl _
  change SpecLe (s o) (pt o m)
  rw [show s o = pt o n from ite_eq_left rfl]
  exact specLe_pt_pt o hx

/-- Intersecting pullbacks with a common level restriction preserves
the way-below relation. -/
theorem wayBelow_window (h : ClosedResiduals o) (y : Space o) {V U : Set Z}
    (hw : WayBelowOpen V U) :
    WayBelowOpen (proj o ⁻¹' V ∩ window o y) (proj o ⁻¹' U ∩ window o y) := by
  obtain ⟨s, hs, he, hl⟩ := exists_least_section o y
  have hi := hw.image (continuous_section o h hs)
  refine ⟨inter_subset_inter_left _ (preimage_mono hw.1), ?_⟩
  intro 𝒰 ho hc
  have hu : s '' U ⊆ proj o ⁻¹' U ∩ window o y := by
    rintro _ ⟨z, hz, rfl⟩
    exact ⟨show proj o (s z) ∈ U from (hs z).symm ▸ hz, he z⟩
  obtain ⟨F, hf, hfin, hcov⟩ := hi.2 𝒰 ho (hu.trans hc)
  refine ⟨F, hf, hfin, ?_⟩
  rintro x ⟨hx, hy⟩
  obtain ⟨W, hwF, hwx⟩ := hcov (mem_image_of_mem s hx)
  exact ⟨W, hwF, (specLe_iff_specializes.mp (hl x hy)).mem_open (ho _ (hf hwF)) hwx⟩

variable [CompactSpace Z] [T1Space Z] [Nontrivial Z]

/-- Core compactness is preserved and reflected by the extension. -/
theorem coreCompact_iff (h : ClosedResiduals o) :
    CoreCompactSpace (Space o) ↔ CoreCompactSpace Z := by
  refine ⟨fun _ ↦ coreCompactSpace_of_retract (mu o) (proj o) (continuous_mu o)
    (continuous_proj o) (fun _ ↦ rfl), fun hc ↦ ⟨?_⟩⟩
  intro U hu y hy
  obtain ⟨A, ha, hx, hs⟩ := refine_open o h hu hy
  obtain ⟨V, hv, hp, hw⟩ := hc.exists_wayBelowOpen _ ha _ hx
  exact ⟨proj o ⁻¹' V ∩ window o y, (hv.preimage (continuous_proj o)).inter (isOpen_window o y),
    ⟨hp, mem_window o y⟩, WayBelowOpen.mono subset_rfl (wayBelow_window o h y hw) hs⟩

end TopologyByExample.InfiniteChain
