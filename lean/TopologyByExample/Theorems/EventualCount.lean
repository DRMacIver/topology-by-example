/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.EventualLabels
import TopologyByExample.Theorems.LabelLocal
import Mathlib.Tactic.TypeStar

/-!
# Countable bases for eventually alternating labels

Single-coordinate label tests restrict to a subbasis on the eventual
sequences. At each lift there are only countably many such tests to use.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open TopologicalSpace

namespace TopologyByExample.EventualLabels

variable {G : Type*} [Group G]

/-- Each coordinate contributes at most one subbasic neighbourhood of a lift. -/
theorem firstCountable : FirstCountableTopology (Space G) := by
  apply LabelCover.firstCountable_of_labels quotient_covering (fun x ↦ x.val.val)
  change induced (Subtype.val : Total G → LabelCover.Total G)
    (generateFrom {U | ∃ n a, U = LabelCover.slice n a}) = _
  rw [induced_generateFrom_eq]
  congr 1
  ext U
  constructor
  · rintro ⟨_, ⟨n, a, rfl⟩, rfl⟩
    exact ⟨n, a, rfl⟩
  · rintro ⟨n, a, rfl⟩
    exact ⟨_, ⟨n, a, rfl⟩, rfl⟩

/-- For a countable group the union of all the local bases is countable. -/
theorem secondCountable [Countable G] : SecondCountableTopology (Space G) := by
  have := firstCountable (G := G)
  have := countable (G := G)
  infer_instance

end TopologyByExample.EventualLabels
