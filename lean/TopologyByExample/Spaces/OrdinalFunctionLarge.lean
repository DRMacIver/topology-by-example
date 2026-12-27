/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrdinalFunctionBasic
public import TopologyByExample.Spaces.OrdinalFunctionObstruction

/-!
# The obstruction on large closed ordinals

All ordinal intervals open at the lower end and closed at the upper
end support continuous step functions. At size ℵ₂ and above these
already rule out every countably supported embedding.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OrdinalFunction

open Cardinal

variable {α : Ordinal.{0}} {G : Type} [TopologicalSpace G] [Zero G]

/-- A step function supported by a clopen interval. -/
def step (y : G) (a b : Index α) : Space α G :=
  ⟨⟨_, (clopen_interval a b).continuous_indicator (continuous_const (y := y))⟩⟩

/-- The zero function. -/
def origin (α : Ordinal.{0}) (G : Type) [TopologicalSpace G] [Zero G] : Space α G :=
  ⟨ContinuousMap.const _ 0⟩

theorem step_on (y : G) (a b i : Index α) (hi : i ∈ Ioc a b) :
    (step y a b).toFun i = y :=
  indicator_of_mem (mem_image_of_mem ((↑) : Index α → Domain α) hi) (fun _ ↦ y)

theorem step_off (y : G) (a b : Index α) (i : Domain α)
    (hi : i ∉ (↑) '' Ioc a b) : (step y a b).toFun i = 0 :=
  indicator_of_notMem hi (fun _ ↦ y)

/-- Every subspace containing the origin and the step functions for
a fixed nonzero value fails the embedding test. -/
theorem steps_obstruct [T1Space G] (h : 1 < α) {y : G} (hy : y ≠ 0)
    {S : Set (Space α G)} (hp : origin α G ∈ S) (hs : ∀ a b, step y a b ∈ S) :
    ¬ SigmaEmbedding S := by
  have hc : ℵ₁ < #(Index α) := by
    rw [Index, InitialOrdinal.cardinality]
    exact aleph_lt_aleph.mpr h
  exact not_sigma_of_intervals hy hc ((↑) : Index α → Domain α) OnePoint.coe_injective
    (PointwiseFunctionSpace.isEmbedding_toFun.isInducing.comp IsInducing.subtypeVal)
    ⟨_, hp⟩ (fun _ ↦ rfl) fun a b ↦ ⟨⟨_, hs a b⟩, step_on y a b, step_off y a b⟩

/-- The function space of a closed initial ordinal of size greater
than ℵ₁ has no embedding in a Σ-product of first-countable factors. -/
theorem not_sigma (G : Type) [TopologicalSpace G] [Zero G] [T1Space G] [Nontrivial G]
    (h : 1 < α) : ¬ SigmaEmbedding (Space α G) := by
  obtain ⟨y, hy⟩ := exists_ne (0 : G)
  have hc : ℵ₁ < #(Index α) := by
    rw [Index, InitialOrdinal.cardinality]
    exact aleph_lt_aleph.mpr h
  exact not_sigma_of_intervals hy hc ((↑) : Index α → Domain α) OnePoint.coe_injective
    PointwiseFunctionSpace.isEmbedding_toFun.isInducing
    (origin α G) (fun _ ↦ rfl) fun a b ↦ ⟨step y a b, step_on y a b, step_off y a b⟩

end TopologyByExample.OrdinalFunction
