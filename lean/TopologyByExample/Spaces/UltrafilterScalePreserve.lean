/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.UltrafilterScaleExceptions

/-!
# Michael spaces preserving selections along a filter

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.MichaelScale

open ScaleSets MichaelModification

namespace Family

variable (A : Family) {U : Filter ℕ}

/-- For each bound only countably many enumerations fail to exceed the
bound on a member of the filter. -/
def FastAlong (U : Filter ℕ) : Prop :=
  ∀ g : ℕ → ℕ, {f ∈ A.members | ¬∀ᶠ n in U, g n < f n}.Countable

variable {A} {Y : Type*} [TopologicalSpace Y]

/-- Use compact sets of size-bounded finite subsets to select on Y, then
absorb the countably many exceptions. -/
theorem FastAlong.preserves (ha : A.FastAlong U) (hu : U ≤ atTop)
    (hy : Chooses U Y) : Chooses U (A.space × Y) := by
  classical
  intro ι V ho hc
  choose B m W hw hy' hs using fun n y ↦ patch (A := A)
    (ho n) (fun p _ z ↦ hc n (p, z)) n y
  obtain ⟨T, ht⟩ := hy.select W hw (fun n y ↦ ⟨y, hy' n y⟩)
  let g n := (T n).sup (m n)
  let D := {f ∈ A.members | ¬∀ᶠ n in U, g n < f n}
  let E := (out : A.space → _) ⁻¹' (finiteSupport ∪ rangeCode '' D)
  have he : E.Countable :=
    (countable_finiteSupport.union ((ha g).image rangeCode)).preimage injective_out
  refine hy.except hu V ho hc he (fun n ↦ (T n).biUnion (B n)) ?_
  intro p hp y
  rcases MichaelModification.mem p with h | ⟨f, hf, heq⟩
  · exact (hp (.inl h)).elim
  have hg : ∀ᶠ n in U, g n < f n :=
    Classical.byContradiction fun h ↦ hp (.inr ⟨f, ⟨hf, h⟩, heq⟩)
  filter_upwards [ht y, hg] with n ⟨z, hz, hyz⟩ hn
  have hle : m n z < f n := (Finset.le_sup (f := m n) hz).trans_lt hn
  have hk : truncate (out p) (m n z) ∈ supportBound n := by
    rw [← heq]
    exact truncate_mem_supportBound (rangeCode_sparse_prefix (A.increasing f hf) hle)
  obtain ⟨i, hi, hx⟩ := hs n z y hyz p hk
  exact ⟨i, Finset.mem_biUnion.mpr ⟨z, hz, hi⟩, hx⟩

end Family

end TopologyByExample.MichaelScale
