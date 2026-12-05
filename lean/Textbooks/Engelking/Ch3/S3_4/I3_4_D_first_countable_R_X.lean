import Engelking.Glossary.Ch3
open Set Topology
namespace Engelking

/-- Engelking 3.4.D.first-countable-R-X (cited from Exercise 3.4.E, which comes later in the book,
so not proved here). If the function space `ℝ^X = C(X, ℝ)` with the compact-open topology is
first-countable, and `X` is a first-countable Tychonoff space, then `X` is locally compact.
The Tychonoff and first-countability hypotheses on `X` are part of the claim.

Universe note: `ℝ` lives in `Type`, so the quantified spaces `X` are taken in `Type` (see D6), as in
the neighbouring item 3.4.D.local-compactness-crucial. -/
def Cited.locallyCompact_of_firstCountable_R_X : Prop :=
  ∀ (X : Type) [TopologicalSpace X], IsTychonoff X → FirstCountable X →
    FirstCountable C(X, ℝ) → IsLocallyCompactSpace X

end Engelking
