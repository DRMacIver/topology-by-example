/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.SetTheoryFoundation
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.CountableSpread
import TopologyByExample.Theorems.CompactHausdorffBatch7LitTheorems
import TopologyByExample.Theorems.MartinsAxiomSpread
import TopologyByExample.Theorems.Separation

/-!
# Compact spaces of countable spread under Martin's axiom

Under Martin's axiom for `ℵ₁` dense sets, a countably tight compact Hausdorff space of countable
spread is hereditarily Lindelöf. This is a theorem of Z. Szentmiklóssy. Such a space is hereditarily
separable, because its closed subspaces satisfy the countable chain condition. Under the axiom, a
hereditarily separable compact Hausdorff space is perfectly normal, and a perfectly normal compact
space is hereditarily Lindelöf.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Cardinal

namespace TopologyByExample.CompactHausdorff

/-- **Szentmiklóssy's theorem.** Under `MA(ℵ₁)`, every countably tight compact Hausdorff space of
countable spread is hereditarily Lindelöf. -/
theorem hereditarilyLindelofSpace_of_countableSpread_of_maAlephOne {X : Type*}
    [TopologicalSpace X] [CompactSpace X] [T2Space X] [CountablyTightSpace X] [CountableSpread X]
    (hMA : SetTheory.MartinsAxiomKappa ℵ₁) : HereditarilyLindelofSpace X := by
  have := maAlephOne_compact_t2_countableSpread_hereditarilySeparable (X := X) hMA
  have := maAlephOne_compact_t2_hereditarilySeparable_perfectlyNormal (X := X) hMA
  exact hereditarilyLindelofSpace_of_lindelofSpace_of_perfectlyNormalSpace

end TopologyByExample.CompactHausdorff
