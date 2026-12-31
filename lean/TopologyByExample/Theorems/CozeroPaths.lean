/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CantorCopies
public import TopologyByExample.Theorems.CozeroComplements
public import TopologyByExample.Theorems.LocalHomotopy
import Mathlib.Topology.MetricSpace.Polish
import Mathlib.Topology.Order.Compact
import Mathlib.Topology.Separation.CompletelyRegular

/-!
# Real functions along paths and Cantor copies

For a continuous real function on the unit interval the first occurrences
of its values form a Gδ set. This gives a Cantor copy on a path whenever a
continuous real function separates the endpoints, even in spaces without
separation axioms. In the absence of Cantor copies, open path components
thus make every cozero set clopen.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace
open scoped unitInterval

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

namespace ContainsCantorSet

private def firstTimes (g : I → ℝ) : Set I :=
  {t | ∀ s, g s = g t → t ≤ s}

private theorem firstTimes_isGδ {g : I → ℝ} (hg : Continuous g) : IsGδ (firstTimes g) := by
  obtain ⟨D, hD, hd⟩ := exists_countable_dense I
  have he : firstTimes g = ⋂ d ∈ D, (Iic d ∪ (g ⁻¹' (g '' Iic d))ᶜ) := by
    ext t
    simp only [firstTimes, mem_ofPred_eq, mem_iInter, mem_union, mem_Iic, mem_compl_iff,
      mem_preimage]
    constructor
    · intro ht d _
      by_cases h : t ≤ d
      · exact .inl h
      right
      rintro ⟨s, hs, he⟩
      exact h ((ht s he).trans hs)
    intro ht s he
    by_contra! h
    obtain ⟨d, hdD, hsd, hdt⟩ := hd.exists_between h
    exact (ht d hdD).elim hdt.not_ge (fun hn ↦ hn ⟨s, hsd.le, he⟩)
  rw [he]
  refine IsGδ.biInter hD fun d _ ↦ isClosed_Iic.isGδ.union ?_
  exact ((isClosed_Iic.isCompact.image hg).isClosed.preimage hg).isOpen_compl.isGδ

private theorem range_subset_firstTimes {g : I → ℝ} (hg : Continuous g) :
    range g ⊆ range (fun t : firstTimes g ↦ g t) := by
  rintro _ ⟨t, rfl⟩
  obtain ⟨s, hs⟩ := (isClosed_singleton.preimage hg).isCompact.exists_isLeast
    (show (g ⁻¹' {g t}).Nonempty from ⟨t, rfl⟩)
  have he : g s = g t := hs.1
  exact ⟨⟨s, fun _ hu ↦ hs.2 (hu.trans he)⟩, he⟩

/-- Distinguishing two points on a path by a continuous real function gives a Cantor copy. -/
theorem of_joined {x y : X} (h : Joined x y) {f : X → ℝ} (hf : Continuous f)
    (hne : f x ≠ f y) : ContainsCantorSet X := by
  obtain ⟨p⟩ := h
  let g : I → ℝ := f ∘ p
  have hg : Continuous g := hf.comp p.continuous
  have : PolishSpace (firstTimes g) := (firstTimes_isGδ hg).polishSpace
  have hu : ¬ Countable (firstTimes g) := by
    intro hc
    have hcnt : (range g).Countable := (countable_range _).mono (range_subset_firstTimes hg)
    exact hne (hcnt.isTotallyDisconnected _ subset_rfl (isPreconnected_range hg)
      ⟨0, congrArg f p.source⟩ ⟨1, congrArg f p.target⟩)
  obtain ⟨e, he⟩ := of_polish hu
  let k : (ℕ → Bool) → X := fun a ↦ p (e a)
  have hk : Continuous k := p.continuous.comp (continuous_subtypeVal.comp he.continuous)
  refine ⟨k, IsEmbedding.of_comp hk hf ((hf.comp hk).isClosedEmbedding ?_).isEmbedding⟩
  intro a b hab
  apply he.injective
  exact Subtype.ext (le_antisymm ((e a).property _ hab.symm) ((e b).property _ hab))

end ContainsCantorSet

/-- Without Cantor copies, zero sets are unions of path components. If those components
are open, cozero sets are closed and hence have open closure. -/
theorem LocalHomotopy.OpenPathComponents.basicallyDisconnected
    (hp : LocalHomotopy.OpenPathComponents X) (hn : ¬ ContainsCantorSet X) :
    BasicallyDisconnectedSpace X := by
  constructor
  intro U hu
  have ho := hu.isOpen
  obtain ⟨f, hf, he⟩ := hu
  have hc : IsClosed U := by
    rw [← isOpen_compl_iff, ← he]
    refine isOpen_iff_mem_nhds.mpr fun x hx ↦ ?_
    refine Filter.mem_of_superset ((LocalHomotopy.paths_iff.mp hp x).mem_nhds
      (mem_pathComponent_self _)) ?_
    intro y hy
    have hxy : f x = f y := by
      by_contra hne
      exact hn (ContainsCantorSet.of_joined hy hf hne)
    exact hxy.symm.trans hx
  rwa [hc.closure_eq]

end TopologyByExample
