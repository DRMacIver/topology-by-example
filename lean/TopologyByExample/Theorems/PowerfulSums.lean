/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.Theorems.LindelofReindex

/-!
# Countable powers of sums

Each summand is closed. A compact summand can be added without
changing whether the countable power of the other is Lindelöf.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Topology

namespace TopologyByExample.PowerfullyLindelof

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A summand of a powerfully Lindelöf space is powerfully Lindelöf. -/
theorem of_sum (h : PowerfullyLindelof (X ⊕ Y)) : PowerfullyLindelof X :=
  preimage h IsClosedEmbedding.inl.isProperMap

/-- Adding a compact summand preserves powerful Lindelöfness. -/
theorem sum_compact (h : PowerfullyLindelof X) [CompactSpace Y] :
    PowerfullyLindelof (X ⊕ Y) := by
  cases isEmpty_or_nonempty X with
  | inl hX => exact inferInstanceAs (LindelofSpace (ℕ → X ⊕ Y))
  | inr hX =>
    cases isEmpty_or_nonempty Y with
    | inl hY =>
      refine image h continuous_inl ?_
      rintro (x | y)
      · exact ⟨x, rfl⟩
      exact isEmptyElim y
    | inr hY => exact prod_iff_sum.mp (prod_compact h)

end TopologyByExample.PowerfullyLindelof
