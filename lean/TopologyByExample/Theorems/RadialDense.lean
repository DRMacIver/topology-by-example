/-
Copyright (c) 2026 Evgenii Pavlov and David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov, David R. MacIver
-/
module

public import TopologyByExample.Theorems.TupleCardinality

/-!
# Dense sets in radial spaces of countable π-character

This adapts David R. MacIver's radial cardinality argument from PR #1017,
TopologyByExample/Theorems/OrbitCoverBounds.lean at f890d577d. Using a countable
well-ordered subset directly avoids the separation hypothesis for approximation.
The cardinal estimate uses density and a bound on the number of sequential limits.

Written with OpenAI Codex (GPT-6) under the direction of Evgenii Pavlov.
-/

open Set Filter Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.RadialDense

variable {X : Type*} [TopologicalSpace X] [RadialSpace X] [CountablePiCharacter X]

/-- Every point is a sequential limit from every dense subset, without separation axioms. -/
public theorem approximate {D : Set X} (hd : Dense D) (x : X) :
    ∃ u : ℕ → D, Tendsto (fun n ↦ (u n).val) atTop (𝓝 x) := by
  obtain ⟨C, hC, hc, hx⟩ := TupleCardinality.pi_approx hd x
  obtain ⟨S, hne, ord, hw, hs, ht⟩ := RadialSpace.out C x hx
  have := (hc.mono hs).to_subtype
  obtain ⟨s, h⟩ := exists_seq_tendsto (atTop : Filter S)
  exact ⟨fun n ↦ ⟨(s n).val, hC (hs (s n).property)⟩, ht.comp h⟩

/-- Countably many limits per sequence suffice for the cardinal bound. -/
public theorem count_limits (hd : Cardinals.density X ≤ 𝔠)
    (hl : ∀ u : ℕ → X, {x | Tendsto u atTop (𝓝 x)}.Countable) : #X ≤ 𝔠 := by
  obtain ⟨D, hD, hc⟩ := Cardinals.exists_dense_mk_le_density X
  let L (u : ℕ → D) := {x | Tendsto (fun n ↦ (u n).val) atTop (𝓝 x)}
  have hu : (⋃ u, L u) = univ := eq_univ_of_forall fun x ↦ mem_iUnion.mpr (approximate hD x)
  have hle := mk_iUnion_le L
  rw [hu, mk_univ] at hle
  refine hle.trans ((mul_le_mul' (PiBounds.seq_size (hc.trans hd)) ?_).trans_eq continuum_mul_self)
  exact ciSup_le' fun u ↦ (le_aleph0_iff_set_countable.mpr (hl _)).trans aleph0_le_continuum

/-- Unique sequential limits suffice for the density estimate. -/
public theorem unique [UniqueSequentialLimitsSpace X] (hd : Cardinals.density X ≤ 𝔠) :
    #X ≤ 𝔠 :=
  count_limits hd fun _ ↦ Set.Subsingleton.countable fun _ hx _ hy ↦
    UniqueSequentialLimitsSpace.eq_of_tendsto hx hy

/-- Finite dimension bounds sequential limits in T₁ spaces. -/
public theorem dimension [T1Space X] [FiniteDimensionalSpace X] (hd : Cardinals.density X ≤ 𝔠) :
    #X ≤ 𝔠 := by
  obtain ⟨_, hn⟩ := FiniteDimensionalSpace.out (X := X)
  exact count_limits hd fun u ↦
    (TupleCardinality.finite_limits (OrbitIntersections.dimension hn) u).countable

end TopologyByExample.RadialDense
