/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaMemory.Dense
public import TopologyByExample.Theorems.AlphaCwhTypeSupport

/-!
# Detecting W on closed subspaces at infinity

For a first countable locally compact Hausdorff space, the W-property on
any set containing infinity can be tested on the compactification of
the closure of its ordinary part.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace OnePoint

namespace TopologyByExample.WSpace

variable {X : Type*} [TopologicalSpace X]

/-- Closing a subspace in a regular space preserves W if all the added
points have countable character in the ambient space. -/
theorem closure_iff [RegularSpace X] {A : Set X}
    (h : ∀ x ∈ closure A \ A, (𝓝 x).IsCountablyGenerated) :
    WSpace A ↔ WSpace (closure A) := by
  have he := (IsEmbedding.inclusion (subset_closure (s := A))).isInducing
  refine ⟨fun _ ↦ dense_extension he
    ((denseRange_inclusion_iff subset_closure).mpr Subset.rfl) ?_, fun _ ↦ of_inducing he⟩
  intro y hy
  have := h y ⟨y.property, fun h' ↦ hy ⟨⟨y, h'⟩, rfl⟩⟩
  rw [nhds_subtype_eq_comap]
  infer_instance

/-- Close the ordinary part of any set containing infinity. -/
theorem closure_onePoint {P : Set (OnePoint X)} (h : ∞ ∈ P) :
    closure P = range (OnePoint.map
      (Subtype.val : closure (((↑) : X → OnePoint X) ⁻¹' P) → X)) := by
  let A := ((↑) : X → OnePoint X) ⁻¹' P
  have he := OnePointTests.map_closed_embedding
    (isClosed_closure (s := A)).isClosedEmbedding_subtypeVal
  refine Subset.antisymm (closure_minimal ?_ he.isClosed_range) ?_
  · rintro (_ | x) hx
    · exact ⟨∞, rfl⟩
    exact ⟨↑(⟨x, subset_closure hx⟩ : closure A), rfl⟩
  rintro _ ⟨(_ | x), rfl⟩
  · exact subset_closure h
  change (↑x.val : OnePoint X) ∈ closure P
  exact map_mem_closure continuous_coe (show x.val ∈ closure A from x.property) (fun _ hx ↦ hx)

/-- At the added point it suffices to consider compactifications of
closed subspaces. -/
theorem onePoint_subspace [T2Space X] [LocallyCompactSpace X] [FirstCountableTopology X]
    {P : Set (OnePoint X)} (h : ∞ ∈ P) :
    WSpace P ↔ WSpace (OnePoint (closure (((↑) : X → OnePoint X) ⁻¹' P))) := by
  have hc : ∀ z ∈ closure P \ P, (𝓝 z).IsCountablyGenerated := by
    rintro (_ | x) hx
    · exact (hx.2 h).elim
    change (𝓝 (↑x : OnePoint X)).IsCountablyGenerated
    rw [nhds_coe_eq]
    infer_instance
  rw [closure_iff hc, closure_onePoint h]
  exact (invariant (OnePointTests.map_closed_embedding
    isClosed_closure.isClosedEmbedding_subtypeVal).isEmbedding.toHomeomorph).symm

end TopologyByExample.WSpace
