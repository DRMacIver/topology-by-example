/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.OpenAlgebras
public import TopologyByExample.Theorems.QuasiRegular
public import TopologyByExample.Theorems.DenseSets
public import TopologyByExample.Theorems.PiBases

/-!
# Dense isolated points and the clopen algebra

Open singletons are closed under either the R₀ or the quasi-regularity
hypothesis. If they form a π-base, its size is bounded by that of the
clopen algebra.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.DenseIsolatedPoints

variable {X : Type*} [TopologicalSpace X]

/-- In an R₀ space every open singleton is closed. Dense isolated points
then provide the required shrinkings of nonempty open sets. -/
theorem quasiRegular [R0Space X] (h : DenseIsolatedPoints X) : QuasiRegularSpace X := by
  apply QuasiRegularSpace.of_dense_clopen
  refine Dense.mono (s₁ := {x : X | IsOpen ({x} : Set X)}) ?_ h
  intro x hx
  refine ⟨isClosed_of_closure_subset fun y hy ↦ ?_, hx⟩
  exact specializes_iff_forall_open.mp (specializes_iff_mem_closure.mpr hy).symm _ hx rfl

/-- Nonempty clopen sets form a countable π-base under the stated hypotheses. -/
theorem countablePiWeight (h : DenseIsolatedPoints X) (hq : QuasiRegularSpace X)
    [hc : CountablyManyClopenSets X] : CountablePiWeight X := by
  let B := {U : Set X | IsClopen U ∧ U.Nonempty}
  have hB : B.Countable := (countable_coe_iff.mp hc).mono fun _ hu ↦ hu.1
  refine ⟨B, ⟨fun U hu ↦ ⟨hu.1.isOpen, hu.2⟩, ?_⟩, hB⟩
  intro U hu hn
  obtain ⟨x, hx, ho⟩ := Dense.inter_open_nonempty h U hu hn
  exact ⟨{x}, ⟨⟨hq.isClosed_singleton ho, ho⟩, singleton_nonempty x⟩,
    singleton_subset_iff.mpr hx⟩

end TopologyByExample.DenseIsolatedPoints
