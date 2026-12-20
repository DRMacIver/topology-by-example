/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.PearlTopologyProceedings2
import all TopologyByExample.OpenProblems.Resolved.CharacterBoundsCH
import all TopologyByExample.Spaces.AbsolutePairs
import TopologyByExample.OpenProblems.Resolved.Helpers.GeneralLayer008
import TopologyByExample.Theorems.Disconnectedness
import TopologyByExample.Theorems.CompactHausdorffCore

/-!
# Constant character on the absolute of Cantor space under CH

The absolute is separable with no isolated point. A countable local base would
give a nontrivial convergent sequence, impossible by extremal disconnectedness.
The weight bound from separability is therefore sharp at every point under CH.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Set Filter Cardinal Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.AbsoluteConstantCharacter

open AbsolutePairs

private theorem two_points {U : Set C} (ho : IsOpen U) (hu : U.Nonempty) :
    ∃ n, endpoint false n ∈ U ∧ endpoint true n ∈ U := by
  obtain ⟨x, hx⟩ := hu
  obtain ⟨n, _, hn⟩ := many_pairs (open_basic ho) ⟨_, mem_single.mpr hx⟩ 0
  exact ⟨n, mem_pair.mp hn⟩

private theorem crowded (x : C) : NeBot (𝓝[≠] x) := by
  refine ⟨fun h ↦ ?_⟩
  obtain ⟨n, ha, hb⟩ := two_points ((isOpen_singleton_iff_punctured_nhds x).mpr h)
    (singleton_nonempty x)
  have he : endpoint false n = endpoint true n :=
    (mem_singleton_iff.mp ha).trans (mem_singleton_iff.mp hb).symm
  have hp := congrArg IliadisAbsolute.proj he
  rw [proj_endpoint, proj_endpoint] at hp
  exact Bool.false_ne_true (code_eq hp).1

/-- The positive consistency direction of TBE-OP-2194. -/
public theorem op2194 (ch : (𝔠 : Cardinal.{0}) = ℵ₁) :
    PearlTopologyProceedings2.ArhangelskiiS33InfiniteCompactEdConstantCharacter := by
  have : CompactSpace C := by
    constructor
    simpa only [preimage_univ] using
      (IliadisAbsolute.isCompact_preimage_proj (Y := K) isCompact_univ)
  have : ExtremallyDisconnected C := IliadisAbsolute.extremallyDisconnected
  have : SequentiallyDiscreteSpace C := SequentiallyDiscreteSpace.of_extremallyDisconnected
  have : Infinite C := Infinite.of_surjective _ (IliadisAbsolute.proj_surjective (Y := K))
  have : SeparableSpace C := by
    refine ⟨range (endpoint false), countable_range _, dense_iff_inter_open.mpr ?_⟩
    intro U ho hu
    obtain ⟨n, hn, _⟩ := two_points ho hu
    exact ⟨_, hn, mem_range_self n⟩
  have eq (x : C) : topCharacterAt C x = ℵ₁ := by
    refine le_antisymm ((CharacterBoundsCH.character_bound x
      CompactHausdorff.separable_regular_weightAtMostContinuum).trans_eq ch) ?_
    apply aleph_one_le_iff.mpr
    by_contra! hn
    have := Solutions.TbeOp4634.topCharacterAt_le_aleph0_iff.mp hn
    have := crowded x
    obtain ⟨f, hf⟩ := exists_seq_tendsto (𝓝[≠] x)
    have he := SequentiallyDiscreteSpace.eventually_eq_of_tendsto f x
      (hf.mono_right nhdsWithin_le_nhds)
    obtain ⟨n, hne, hn⟩ := (hf.eventually self_mem_nhdsWithin |>.and he).exists
    exact hne hn
  exact ⟨C, inferInstance, inferInstance, inferInstance, inferInstance, inferInstance,
    fun x y ↦ (eq x).trans (eq y).symm⟩

end TopologyByExample.OpenProblems.Resolved.AbsoluteConstantCharacter
