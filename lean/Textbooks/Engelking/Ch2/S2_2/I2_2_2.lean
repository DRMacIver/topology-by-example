import Engelking.Glossary.Ch2

open Set Topology

namespace Engelking

universe u

/-- Engelking 2.2.2. In a sum of spaces, the image of each summand under the canonical
embedding is both open and closed in the sum. -/
theorem isClopen_range_sigmaMk {S : Type u} {X : S → Type u} [∀ s, TopologicalSpace (X s)]
    (s : S) :
    IsClopen (Set.range (Sigma.mk s : X s → Σ s, X s)) := by
  -- Each summand is open, and its complement is a union of the other summands, which
  -- is open too. Mathlib has this as a single lemma about sigma types.
  exact _root_.isClopen_range_sigmaMk

end Engelking
