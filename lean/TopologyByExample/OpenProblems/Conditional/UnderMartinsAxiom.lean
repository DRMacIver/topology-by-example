/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined
public import TopologyByExample.Theorems.CompactPerfectlyNormalSeparable
public import TopologyByExample.Theorems.WeissCountablyCompact

/-!
# Twelve perfectly normal frontier problems fail under `MA(ℵ₁)`

The twelve frontier problems of `TopologyByExample.OpenProblems.Conditional.UnderDiamond` hold
under diamond. This file proves that each of them fails under Martin's axiom for `ℵ₁`.

* TBE-OP-4862 to TBE-OP-4867, TBE-OP-4871 and TBE-OP-4872: under `MA(ℵ₁)` every countably compact
  perfectly normal space is compact (Weiss's theorem, in the form for regular spaces whose closed
  sets are `G_δ`; it needs only `ℵ₁ < 𝔭`). A compact space is Lindelöf, σ-compact and weakly
  locally compact, and a sequentially compact space is countably compact.
* TBE-OP-4829 (perfectly normal, compact, not separable): under `MA(ℵ₁)` every compact perfectly
  normal space is separable (Szentmiklóssy; Juhász, here without a separation axiom).
* TBE-OP-4827 and TBE-OP-4828 (perfectly normal, countably or sequentially compact, not
  separable): both results together.
* TBE-OP-4826 (perfectly normal, σ-compact, not separable): a σ-compact perfectly normal space is
  a countable union of compact perfectly normal subspaces, each separable under `MA(ℵ₁)`.

## Main statements

* `not_frontier08_of_maAlephOne` to `not_frontier13_of_maAlephOne`,
  `not_frontier20_of_maAlephOne`, `not_frontier21_of_maAlephOne`: from Weiss's theorem.
* `not_frontier23_of_maAlephOne`, `not_frontier14_of_maAlephOne`: from separability alone.
* `not_frontier18_of_maAlephOne`, `not_frontier19_of_maAlephOne`: from both.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Conditional

open TopologyByExample.OpenProblems.FrontierMined

variable (hMA : SetTheory.MartinsAxiomKappa (Cardinal.aleph 1))
include hMA

/-- TBE-OP-4862 fails under `MA(ℵ₁)`: a countably compact perfectly normal space is compact (Weiss),
hence Lindelöf. -/
theorem not_frontier08_of_maAlephOne :
    ¬ OtherPropsFrontier08T6AndNotLindelofAndCountCompact := by
  rintro ⟨X, _, _, hL, _⟩
  have := compactSpace_of_countablyCompact_perfectlyNormal_of_maAlephOne (X := X) hMA
  exact hL inferInstance

/-- TBE-OP-4863 fails under `MA(ℵ₁)`: a sequentially compact perfectly normal space is compact
(Weiss), hence Lindelöf. -/
theorem not_frontier09_of_maAlephOne :
    ¬ OtherPropsFrontier09T6AndNotLindelofAndSeqCompact := by
  rintro ⟨X, _, _, hL, _⟩
  have := compactSpace_of_countablyCompact_perfectlyNormal_of_maAlephOne (X := X) hMA
  exact hL inferInstance

/-- TBE-OP-4864 fails under `MA(ℵ₁)`: a countably compact perfectly normal space is compact
(Weiss). -/
theorem not_frontier10_of_maAlephOne :
    ¬ OtherPropsFrontier10T6AndNotCompactAndCountCompact := by
  rintro ⟨X, _, _, hC, _⟩
  exact hC (compactSpace_of_countablyCompact_perfectlyNormal_of_maAlephOne hMA)

/-- TBE-OP-4865 fails under `MA(ℵ₁)`: a sequentially compact perfectly normal space is compact
(Weiss). -/
theorem not_frontier11_of_maAlephOne :
    ¬ OtherPropsFrontier11T6AndNotCompactAndSeqCompact := by
  rintro ⟨X, _, _, hC, _⟩
  exact hC (compactSpace_of_countablyCompact_perfectlyNormal_of_maAlephOne hMA)

/-- TBE-OP-4866 fails under `MA(ℵ₁)`: a countably compact perfectly normal space is compact
(Weiss), hence σ-compact. -/
theorem not_frontier12_of_maAlephOne :
    ¬ OtherPropsFrontier12T6AndNotSigmaCompactAndCountCompact := by
  rintro ⟨X, _, _, hS, _⟩
  have := compactSpace_of_countablyCompact_perfectlyNormal_of_maAlephOne (X := X) hMA
  exact hS inferInstance

/-- TBE-OP-4867 fails under `MA(ℵ₁)`: a sequentially compact perfectly normal space is compact
(Weiss), hence σ-compact. -/
theorem not_frontier13_of_maAlephOne :
    ¬ OtherPropsFrontier13T6AndNotSigmaCompactAndSeqCompact := by
  rintro ⟨X, _, _, hS, _⟩
  have := compactSpace_of_countablyCompact_perfectlyNormal_of_maAlephOne (X := X) hMA
  exact hS inferInstance

/-- TBE-OP-4871 fails under `MA(ℵ₁)`: a countably compact perfectly normal space is compact
(Weiss), hence weakly locally compact. -/
theorem not_frontier20_of_maAlephOne : ¬ OtherPropsFrontier20T6AndCountCompactAndNotWlc := by
  rintro ⟨X, _, _, _, hW⟩
  have := compactSpace_of_countablyCompact_perfectlyNormal_of_maAlephOne (X := X) hMA
  exact hW inferInstance

/-- TBE-OP-4872 fails under `MA(ℵ₁)`: a sequentially compact perfectly normal space is compact
(Weiss), hence weakly locally compact. -/
theorem not_frontier21_of_maAlephOne : ¬ OtherPropsFrontier21T6AndSeqCompactAndNotWlc := by
  rintro ⟨X, _, _, _, hW⟩
  have := compactSpace_of_countablyCompact_perfectlyNormal_of_maAlephOne (X := X) hMA
  exact hW inferInstance

/-- TBE-OP-4827 fails under `MA(ℵ₁)`: a countably compact perfectly normal space is compact
(Weiss), and a compact perfectly normal space is separable. -/
theorem not_frontier18_of_maAlephOne :
    ¬ OtherPropsFrontier18T6AndNotSeparableAndCountCompact := by
  rintro ⟨X, _, _, hS, _⟩
  have := compactSpace_of_countablyCompact_perfectlyNormal_of_maAlephOne (X := X) hMA
  exact hS (separableSpace_of_compact_perfectlyNormal_of_maAlephOne hMA)

/-- TBE-OP-4828 fails under `MA(ℵ₁)`: a sequentially compact perfectly normal space is compact
(Weiss), and a compact perfectly normal space is separable. -/
theorem not_frontier19_of_maAlephOne :
    ¬ OtherPropsFrontier19T6AndNotSeparableAndSeqCompact := by
  rintro ⟨X, _, _, hS, _⟩
  have := compactSpace_of_countablyCompact_perfectlyNormal_of_maAlephOne (X := X) hMA
  exact hS (separableSpace_of_compact_perfectlyNormal_of_maAlephOne hMA)


/-- TBE-OP-4829 fails under `MA(ℵ₁)`: every compact perfectly normal space is separable. -/
theorem not_frontier23_of_maAlephOne : ¬ OtherPropsFrontier23T6AndNotSeparableAndCompact := by
  rintro ⟨X, _, _, hS, _⟩
  exact hS (separableSpace_of_compact_perfectlyNormal_of_maAlephOne hMA)

/-- TBE-OP-4826 fails under `MA(ℵ₁)`: every σ-compact perfectly normal space is separable. -/
theorem not_frontier14_of_maAlephOne :
    ¬ OtherPropsFrontier14T6AndNotSeparableAndSigmaCompact := by
  rintro ⟨X, _, _, hS, _⟩
  exact hS (separableSpace_of_sigmaCompact_perfectlyNormal_of_maAlephOne hMA)

end TopologyByExample.OpenProblems.Conditional
