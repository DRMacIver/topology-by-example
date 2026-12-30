/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BoundaryGerms.Tails
public import TopologyByExample.Theorems.UltrafilterRows.Closure
public import Mathlib.Topology.Compactness.CountablyCompact
import Mathlib.Tactic.TypeStar

/-!
# Countably compact subsets and the common closure condition on the rest

A decreasing family of closed sets with empty intersection
eventually misses a countably compact set. The common closure
condition for an injective coordinate on the remaining points
then yields countable metacompactness of the whole space.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.BoundaryGerms

namespace Tails

open UltrafilterRows

variable {X P Y Z : Type*} [TopologicalSpace X] [TopologicalSpace P]
    [TopologicalSpace Y] [TopologicalSpace Z]

theorem compose {e : P → Y} {g : Y → Z} (h : CommonClosure e)
    (hg : IsClosedMap g) (hi : Injective g) : CommonClosure (g ∘ e) := by
  intro A hc hu
  refine h A hc fun hn ↦ hu ((hn.image g).mono ?_)
  intro z hz
  have ht (n : ℕ) : z ∈ g '' closure (e '' A n) := by
    apply hg.closure_image_subset
    rw [← Set.image_comp]
    exact mem_iInter.mp hz n
  obtain ⟨y, _, rfl⟩ := ht 0
  refine ⟨y, mem_iInter.mpr fun n ↦ ?_, rfl⟩
  obtain ⟨w, hw, he⟩ := ht n
  exact hi he ▸ hw

theorem covers [T1Space X] [GDeltaSpace Y] [SecondCountableTopology Y]
    {f : X → Y} (hf : Continuous f) (hc : ∀ y, (f ⁻¹' {y}).Countable)
    {K : Set X} (hk : IsCountablyCompact K) {j : P → X} (hj : Continuous j)
    (hs : Kᶜ ⊆ range j) (hi : Injective (f ∘ j)) (hr : CommonClosure (f ∘ j)) :
    CountablyMetacompactSpace X := by
  apply countably_metacompact hf hc
  intro F hF ha he
  have hu : K ⊆ ⋃ n, (F n)ᶜ := by rw [← compl_iInter, he, compl_empty]; exact subset_univ _
  obtain ⟨s, h⟩ := hk.elim_finite_subcover (fun n ↦ (hF n).isOpen_compl) hu
  let k := s.sup id
  have hmiss : F k ⊆ Kᶜ := by
    intro x hx hm
    obtain ⟨i, hi, ht⟩ := mem_iUnion₂.mp (h hm)
    exact ht (ha (show i ≤ k from Finset.le_sup (f := id) hi) hx)
  have hh := hr.residual hi (fun n ↦ j ⁻¹' F n) (fun n ↦ (hF n).preimage hj)
    (by rw [← preimage_iInter, he, preimage_empty])
  refine hh.mono fun y hy ↦ mem_iInter.mpr fun n ↦ ?_
  refine closure_mono ?_ (mem_iInter.mp hy (max k n))
  rintro _ ⟨x, hx, rfl⟩
  obtain ⟨p, rfl⟩ := hs (hmiss (ha (le_max_left _ _) hx))
  exact ⟨p, ha (le_max_right _ _) hx, rfl⟩

end Tails

end TopologyByExample.BoundaryGerms
