/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IdealPointCompactTransfers

/-!
# The row criterion in the two ranked support spaces

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter Function Order

namespace TopologyByExample.IdealPoint

namespace Ranked.Tree

open RankedSupports Copies

namespace Panel

variable (P : Panel)

/-- The same compact transversal criterion in both spaces of characteristic functions. -/
theorem hits_iff (A : Set OmegaOne) :
    ((∃ K : Set family.bits, IsCompact K ∧ ∀ a ∈ A, ∃ n, P.bits a n ∈ K) ↔ A.Countable) ∧
    ((∃ K : Set RankedSupports.Space, IsCompact K ∧ ∀ a ∈ A, ∃ n, P.original a n ∈ K) ↔
      A.Countable) := by
  refine ⟨⟨?_, P.compact_transversal⟩, ⟨?_, P.original_transversal⟩⟩
  · rintro ⟨K, hk, hh⟩
    exact (P.countable_rows hk).mono fun _ ha ↦ hh _ ha
  rintro ⟨K, hk, hh⟩
  refine (P.countable_rows (hk.image continuous_inspect)).mono fun a ha ↦ ?_
  obtain ⟨n, hn⟩ := hh a ha
  exact ⟨n, _, hn, P.inspect_original a n⟩

/-- The two admission rules agree on all supports used in the panel. -/
theorem comparison :
    Continuous inspect ∧ (∀ a n, Valid (P.x a n).val) ∧
    ∀ a n, inspect (P.original a n) = P.bits a n :=
  ⟨continuous_inspect, P.original_valid, P.inspect_original⟩

end Panel

end Ranked.Tree

end TopologyByExample.IdealPoint
