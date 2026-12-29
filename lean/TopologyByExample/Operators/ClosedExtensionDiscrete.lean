/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.SparseTwin001
public import TopologyByExample.Theorems.DiscreteCovers

/-!
# σ-discreteness of one-point extensions

An embedding missing one point transports a countable cover by discrete
subspaces. The remaining point forms one more discrete subspace.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Deleting a point preserves and reflects σ-discreteness. -/
theorem SigmaDiscreteSpace.iff_of_compl_singleton {i : X → Y} (hi : IsEmbedding i)
    {p : Y} (hp : range i = {p}ᶜ) : SigmaDiscreteSpace Y ↔ SigmaDiscreteSpace X := by
  refine ⟨fun _ ↦ of_injective hi.continuous hi.injective, fun h ↦ ?_⟩
  obtain ⟨D, hc, hd⟩ := h.out
  let E : ℕ → Set Y
    | 0 => {p}
    | n + 1 => i '' D n
  refine ⟨E, ?_, ?_⟩
  · rw [← union_iUnion_nat_succ]
    change {p} ∪ (⋃ n, i '' D n) = univ
    rw [← image_iUnion, hc, image_univ, hp, union_compl_self]
  rintro (_ | n)
  · exact subsingleton_singleton.isDiscrete
  exact (hd n).image hi.isInducing

/-- The closed extension preserves and reflects σ-discreteness. -/
theorem ClosedExtension.sigmaDiscrete_iff :
    SigmaDiscreteSpace (ClosedExtension X) ↔ SigmaDiscreteSpace X :=
  SigmaDiscreteSpace.iff_of_compl_singleton isEmbedding_some range_some

/-- The open extension preserves and reflects σ-discreteness. -/
theorem OpenExtension.sigmaDiscrete_iff :
    SigmaDiscreteSpace (OpenExtension X) ↔ SigmaDiscreteSpace X :=
  SigmaDiscreteSpace.iff_of_compl_singleton isEmbedding_some range_some

end TopologyByExample
