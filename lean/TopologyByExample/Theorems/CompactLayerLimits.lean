/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactClusterSelection
public import TopologyByExample.Theorems.CompactRefinementSequences
public import TopologyByExample.Theorems.CompactSequenceTests
public import TopologyByExample.Theorems.UniqueLimits
import TopologyByExample.Theorems.DeltaSetSpaceLocal
import all TopologyByExample.Theorems.DeltaSetSpace

/-!
# Compact sets in spaces with discrete layers or decreasing set expansions

Here compactness is equivalent to sequential compactness on every
subspace. Unique sequential limits then imply coherence and in the
Δ case also give well-filteredness by the intersection criterion.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set TopologicalSpace Topology

namespace TopologyByExample.CompactRefinements

variable {X : Type*} [TopologicalSpace X]


/-- The two compactness notions agree on all subsets. -/
theorem compact_iff_seq (h : DeltaSetSpace X ∨ SigmaDiscreteSpace X) (K : Set X) :
    IsCompact K ↔ IsSeqCompact K := by
  rw [isCompact_iff_compactSpace, isSeqCompact_iff_seqCompactSpace]
  have hk : DeltaSetSpace K ∨ SigmaDiscreteSpace K := by
    rcases h with h | h
    · exact .inl (h.subtype K)
    exact .inr (SigmaDiscreteSpace.of_injective continuous_subtypeVal Subtype.val_injective)
  constructor
  · intro hc
    exact seqCompact hk
  intro hs
  rcases hk with hd | hd
  · exact hd.compact_of_countablyCompact
  exact SigmaDiscreteSpace.compact_of_countablyCompact

variable [UniqueSequentialLimitsSpace X]

/-- A compact intersection follows by taking two successive subsequences. -/
theorem coherent (h : DeltaSetSpace X ∨ SigmaDiscreteSpace X) : CoherentSpace X :=
  ⟨fun _ _ ha _ hb _ ↦ CompactSequenceTests.compact_inter_of_unique
    (compact_iff_seq h) ha hb⟩

/-- The Δ property precludes a nontrivial subspace whose nonempty open sets
are centred even under countable intersections. -/
theorem filtered (h : DeltaSetSpace X) : WellFilteredSpace X := by
  have := t1Space_of_uniqueSequentialLimitsSpace (X := X)
  refine UniqueLimits.sufficient fun F _ hh ↦ ?_
  rcases F.finite_or_infinite with hf | hi
  · intro x hx y hy
    obtain ⟨w, hw, hw'⟩ := hh (fun n ↦ (F \ {if n = 0 then x else y})ᶜ)
      (fun _ ↦ (hf.subset sdiff_subset).isClosed.isOpen_compl) (by
        intro n
        refine ⟨if n = 0 then x else y, fun h ↦ h.2 rfl, ?_⟩
        split <;> assumption)
    · have hwx : w = x := Classical.byContradiction fun he ↦ hw' 0 ⟨hw, he⟩
      have hwy : w = y := Classical.byContradiction fun he ↦ hw' 1 ⟨hw, he⟩
      exact hwx.symm.trans hwy
  let e := hi.natEmbedding _
  let H (n) := (fun k ↦ (e k).val) '' Ici n
  have hm : Antitone H := fun _ _ h ↦ image_mono (Ici_subset_Ici.mpr h)
  have he : (⋂ n, H n) = ∅ := by
    refine eq_empty_iff_forall_notMem.mpr fun x hx ↦ ?_
    obtain ⟨j, _, rfl⟩ := mem_iInter.mp hx 0
    obtain ⟨k, hk, he⟩ := mem_iInter.mp hx (j + 1)
    obtain rfl := e.injective (Subtype.ext he)
    exact (Nat.not_succ_le_self k) hk
  obtain ⟨V, hv, he'⟩ := h H hm he
  obtain ⟨x, _, hx⟩ := hh V (fun n ↦ (hv n).1)
    (fun n ↦ ⟨_, (hv n).2 (mem_image_of_mem _ (le_refl n)), (e n).property⟩)
  have hmem := mem_iInter.mpr hx
  rw [he'] at hmem
  exact hmem.elim

end TopologyByExample.CompactRefinements
