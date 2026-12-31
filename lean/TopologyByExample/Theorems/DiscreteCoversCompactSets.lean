/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CountableCompactSubsets
public import TopologyByExample.Theorems.DeltaSetSpaceRank
public import TopologyByExample.Theorems.DiscreteCovers
public import TopologyByExample.Theorems.LocalProperties
import TopologyByExample.Theorems.TightnessNetworkBounds
import TopologyByExample.Theorems.DiscreteCoversDimension
import Mathlib.Tactic.TypeStar

/-!
# Discrete layers, compact sets and the Δ property

Least neighbourhoods in locally finite spaces give a discrete decomposition.
Closed discrete layers have finite intersection with every compact subspace.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- Finite spaces are Alexandrov and their point closures are finite. -/
theorem DeltaSetSpace.of_finite [Finite X] : DeltaSetSpace X :=
  of_finite_closure fun _ ↦ toFinite _

/-- Once a decreasing sequence misses the unique nonisolated point,
its terms are already open. -/
theorem DeltaSetSpace.of_almostDiscrete [AlmostDiscreteSpace X] : DeltaSetSpace X := by
  classical
  obtain ⟨p, -, hi⟩ := AlmostDiscreteSpace.exists_not_isOpen_singleton (X := X)
  intro H hm he
  have hex : ∃ n, p ∉ H n := by
    by_contra! h
    exact (he.subset (mem_iInter.mpr h) : p ∈ (∅ : Set X))
  obtain ⟨n, hn⟩ := hex
  refine ⟨fun i ↦ if n ≤ i then H i else univ, fun i ↦ ?_,
    eq_empty_of_forall_notMem fun x hx ↦ ?_⟩
  · dsimp only
    split
    · rename_i h
      refine ⟨?_, Subset.rfl⟩
      rw [← biUnion_of_singleton (H i)]
      exact isOpen_biUnion fun y hy ↦ hi y fun e ↦ hn (hm h (e ▸ hy))
    exact ⟨isOpen_univ, subset_univ _⟩
  apply show x ∉ ⋂ i, H i by rw [he]; exact notMem_empty _
  refine mem_iInter.mpr fun i ↦ hm (le_max_right n i) ?_
  simpa only [ite_eq_left (le_max_left n i)] using mem_iInter.mp hx (max n i)

/-- Countable neighbourhoods give a finite cover of each compact set by countable sets. -/
theorem CompactSetsCountable.of_locallyCountable [LocallyCountableSpace X] :
    CompactSetsCountable X :=
  fun _ hk ↦ SatN.LocallyCountableSpace.countable_of_isCompact hk

/-- A compact set meets each closed discrete layer in a finite set. -/
theorem CompactSetsCountable.of_sigmaClosedDiscrete [SigmaClosedDiscreteSpace X] :
    CompactSetsCountable X := by
  intro K hk
  obtain ⟨D, he, hd⟩ := SigmaClosedDiscreteSpace.out (X := X)
  have hf (n : ℕ) : (K ∩ D n).Finite := by
    have := isCompact_iff_compactSpace.mp (hk.inter_right (hd n).1)
    have := ((hd n).2.mono (inter_subset_right (s := K))).to_subtype
    exact finite_coe_iff.mp finite_of_compact_of_discrete
  have hc := countable_iUnion fun n ↦ (hf n).countable
  rwa [← inter_iUnion, he, inter_univ] at hc

/-- A locally finite space is σ-discrete, since its least neighbourhoods are finite. -/
theorem SigmaDiscreteSpace.of_locallyFinite [h : LocallyFiniteSpace X] :
    SigmaDiscreteSpace X := by
  have : AlexandrovDiscrete X := LocallyFiniteSpace.alexandrov
  refine of_finite_nhdsKer fun x ↦ ?_
  obtain ⟨V, hv, hfin⟩ := h.out x
  exact hfin.subset fun _ hy ↦ (mem_nhdsKer_singleton.mp hy).pure_le_nhds hv

end TopologyByExample
