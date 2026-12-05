import Engelking.Glossary.Ch2

open Set Topology

namespace Engelking

universe u

/-- Engelking 2.2.1. A subset of a sum of spaces is closed exactly when its trace on each
summand is closed in that summand. The trace on the summand `s` is the preimage of `A` under the
embedding `Sigma.mk s`. -/
theorem isClosed_sum_iff {S : Type u} {X : S → Type u} [∀ s, TopologicalSpace (X s)]
    (A : Set (Σ s, X s)) :
    IsClosed A ↔ ∀ s, IsClosed (Sigma.mk s ⁻¹' A : Set (X s)) := by
  -- Closed sets are complements of open sets, and the trace of a complement is the complement
  -- of the trace, so the claim is the open-set characterisation applied to `Aᶜ`.
  rw [← isOpen_compl_iff, isOpen_sum_iff]
  simp only [Set.preimage_compl, isOpen_compl_iff]

end Engelking
