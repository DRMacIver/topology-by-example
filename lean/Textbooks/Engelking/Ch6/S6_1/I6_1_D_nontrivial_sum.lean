import Engelking.Glossary.Ch6
open Set Topology
namespace Engelking

universe u

/-- Engelking 6.1.D.nontrivial-sum. A sum of topological spaces in which at least two summands are
non-empty is not connected. The hypothesis is that two distinct indices `s ≠ t` have non-empty spaces
`X s` and `X t`; the book's "non-trivial" is read this way. This is weaker than assuming every summand is
non-empty and that the index set has two elements, so it covers both readings. The sum is Mathlib's
`Sigma` type (the sum topology, glossary 2.2), and connected is `PreconnectedSpace`. -/
theorem not_preconnectedSpace_sigma_of_nontrivial {S : Type u} {X : S → Type u}
    [∀ s, TopologicalSpace (X s)] (s t : S) (hst : s ≠ t) (hs : Nonempty (X s))
    (ht : Nonempty (X t)) :
    ¬ PreconnectedSpace (Σ s, X s) := by
  intro h
  obtain ⟨x⟩ := hs
  obtain ⟨y⟩ := ht
  -- The image of the inclusion of the summand `s` is clopen in the sum.
  rcases isClopen_iff.mp (isClopen_range_sigmaMk (X := X) (i := s)) with h1 | h1
  · -- It cannot be empty, since it contains the point `⟨s, x⟩`.
    have hmem : (⟨s, x⟩ : Σ s, X s) ∈ range (Sigma.mk s) := ⟨x, rfl⟩
    rw [h1] at hmem
    exact hmem
  · -- Otherwise it is everything, so the point `⟨t, y⟩` lies in the image of summand `s`.
    have hmem : (⟨t, y⟩ : Σ s, X s) ∈ range (Sigma.mk s) := by
      rw [h1]
      exact Set.mem_univ _
    obtain ⟨z, hz⟩ := hmem
    exact hst (congrArg Sigma.fst hz)

end Engelking
