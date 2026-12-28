/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.Operators.UncountableDuplicate
public import TopologyByExample.Theorems.FeebleCompactness

/-!
# Quasi-regularity of duplicates with uncountable fibres

The clopen singletons of the leaves suffice for quasi-regularity,
while symmetry of specialisation is equivalent to that of the roots.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.UncountableDuplicate

variable {X : Type*} [TopologicalSpace X]

/-- Every nonempty open set contains a clopen leaf. -/
theorem quasiRegular : QuasiRegularSpace (Space X) := by
  intro U hu hn
  obtain ⟨_, hx, d, rfl⟩ := dense_leaves.inter_open_nonempty U hu hn
  refine ⟨{leaf d}, (clopen_leaf d).isOpen, singleton_nonempty _, ?_⟩
  rw [(clopen_leaf d).isClosed.closure_eq]
  exact singleton_subset_iff.mpr hx

/-- Specialisation is symmetric in the duplicate exactly when it is symmetric on the roots. -/
theorem r0_iff : R0Space (Space X) ↔ R0Space X :=
  ⟨fun _ ↦ embedding.isEmbedding.isInducing.r0Space, fun _ ↦ inferInstance⟩

end TopologyByExample.UncountableDuplicate
