/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.WeaklySigmaDiscrete
public import TopologyByExample.Theorems.NoInfiniteDiscreteSubspace
public import TopologyByExample.Theorems.DeltaSetSpaceCover
import TopologyByExample.Theorems.DiscreteCoversCompactSets

/-!
# Finite initial segments of weakly σ-discrete covers

The closed initial segments give a countable closed cover by finite spaces
whenever all discrete subspaces are finite.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.WeaklySigmaDiscreteSpace

variable {X : Type*} [TopologicalSpace X]

/-- Without infinite discrete subspaces the initial segments are finite Δ-spaces. -/
theorem delta_of_noInfiniteDiscrete [WeaklySigmaDiscreteSpace X]
    [h : NoInfiniteDiscreteSubspace X] : DeltaSetSpace X := by
  obtain ⟨D, hd, hc, he⟩ := out (X := X)
  refine DeltaSetSpace.of_closed_iUnion (fun n ↦ ⋃ i < n, D i) hc
    (fun n ↦ ?_) (eq_univ_of_forall fun x ↦ ?_)
  · have : Finite (↥(⋃ i < n, D i)) :=
      ((finite_Iio n).biUnion (fun i _ ↦ h.out _ (hd i))).to_subtype
    exact .of_finite
  obtain ⟨i, hi⟩ := mem_iUnion.mp (he.symm.subset (mem_univ x))
  exact mem_iUnion.mpr ⟨i + 1, mem_iUnion₂.mpr ⟨i, i.lt_succ_self, hi⟩⟩

end TopologyByExample.WeaklySigmaDiscreteSpace
