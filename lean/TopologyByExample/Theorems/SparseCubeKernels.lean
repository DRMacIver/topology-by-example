/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SparseCubeCountability
public import Mathlib.Topology.Compactness.Lindelof

/-!
# Closed second countable kernels for neighbourhood assignments

The closed-kernel observation in §7 of Tsaban, arXiv:2609.08039v4,
uses only Lindelöfness and the common countable support of the closure
of each countable set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function

namespace TopologyByExample.SparseCube

namespace Model

variable {X D Y : Type} [TopologicalSpace X] [TopologicalSpace Y] [Zero Y]
    (M : Model X D Y)

include M in
/-- Countably many centres suffice, and one may take their closure. -/
theorem kernel [SecondCountableTopology Y] [T1Space Y] [LindelofSpace X]
    (U : X → Set X) (hu : ∀ x, U x ∈ 𝓝 x) :
    ∃ K : Set X, IsClosed K ∧ SecondCountableTopology K ∧ ⋃ x ∈ K, U x = univ := by
  obtain ⟨A, ha, he⟩ := countable_cover_nhds hu
  have : Countable A := ha.to_subtype
  have : SeparableSpace (closure A) :=
    SeparableSpace.of_denseRange (inclusion (subset_closure (s := A)))
      ((denseRange_inclusion_iff _).mpr subset_rfl)
  exact ⟨closure A, isClosed_closure, M.second _,
    univ_subset_iff.mp (he.symm.subset.trans (iUnion₂_mono' fun x hx ↦
      ⟨x, subset_closure hx, subset_rfl⟩))⟩

end Model

end TopologyByExample.SparseCube
