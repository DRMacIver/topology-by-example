/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PairedFan
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.GenericPoints

/-!
# Regular open neighbourhoods in the paired fan

A tip in the closure of an open set belongs to that set, since its pair
must meet the set. The tips in a least open neighbourhood determine which
other least open neighbourhoods contain it.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.PairedFan

open Space

/-- Each least neighbourhood is regular open. -/
theorem near_regular (z : Space) : IsRegularOpen (near z) := by
  refine Subset.antisymm ?_ (interior_maximal subset_closure (near_open z))
  intro y hy
  have tips (x : ℝ) (b : Bool) (h : tip x b false ∈ near y) : tip x b false ∈ near z := by
    have hc : tip x b false ∈ closure (near z) := interior_subset (near_sub isOpen_interior hy h)
    obtain ⟨_, ⟨i, rfl⟩, hi⟩ := mem_closure_iff.mp hc _ (near_open _) (mem_near _)
    exact near_sub (near_open z) hi (by simp)
  cases y with
  | hub i =>
    have h₀ := tips 0 false (by simp)
    have h₁ := tips 1 false (by simp)
    cases z with
    | hub _ => simp
    | endpoint _ =>
      exact (zero_ne_one ((tip_endpoint.mp h₀).trans (tip_endpoint.mp h₁).symm)).elim
    | tip _ _ _ =>
      exact (zero_ne_one ((tip_tip.mp h₀).1.trans (tip_tip.mp h₁).1.symm)).elim
  | endpoint x =>
    have hi := tips x false (by simp)
    have ho := tips x true (by simp)
    cases z with
    | hub _ => simp at ho
    | endpoint _ => simp [tip_endpoint.mp hi]
    | tip _ _ _ => exact (Bool.false_ne_true
        ((tip_tip.mp hi).2.trans (tip_tip.mp ho).2.symm)).elim
  | tip x b i =>
    exact near_sub (near_open z) (tips x b (by simp)) (by simp)

/-- The regular open least neighbourhoods form a basis. -/
theorem semiregular : SemiregularSpace Space := by
  refine semiregularSpace_iff_isRegularOpen.mpr
    (isTopologicalBasis_of_isOpen_of_nhds (fun _ hr ↦ hr.isOpen) ?_)
  exact fun z _ hz hu ↦ ⟨near z, near_regular z, mem_near z, near_sub hu hz⟩

/-- A least neighbourhood contains at most one endpoint. -/
theorem not_focal : ¬HasFocalPoint Space := by
  rintro ⟨⟨z, h⟩⟩
  have h₀ := (near_endpoint z).mp (spec.mp (h (endpoint 0)))
  have h₁ := (near_endpoint z).mp (spec.mp (h (endpoint 1)))
  exact zero_ne_one (endpoint.inj (h₀.symm.trans h₁))

/-- Every least neighbourhood contains two distinct tips. -/
theorem noIsolated : ¬HasIsolatedPoint Space := by
  rintro ⟨⟨z, hz⟩⟩
  have hp : ∃ x b, ∀ i, tip x b i ∈ near z := by
    cases z with
    | hub _ => exact ⟨0, false, by simp⟩
    | endpoint x => exact ⟨x, false, by simp⟩
    | tip x b _ => exact ⟨x, b, by simp⟩
  obtain ⟨x, b, h⟩ := hp
  have he (i : Bool) : tip x b i = z := near_sub hz rfl (h i)
  cases (he false).trans (he true).symm

end TopologyByExample.PairedFan
