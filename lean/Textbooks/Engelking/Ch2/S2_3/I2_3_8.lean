import Engelking.Glossary.Ch2

open Set Topology

namespace Engelking

/-- Engelking 2.3.8. Reindexing a Cartesian product along a bijection `φ` of the index set
`S` onto itself gives a homeomorphic space: `∏_{s∈S} X_s` is homeomorphic to
`∏_{s∈S} X_{φ(s)}`. This is the commutativity of the Cartesian product. -/
theorem nonempty_homeomorph_pi_comp_bijective {S : Type*} (X : S → Type*)
    [∀ s, TopologicalSpace (X s)] (φ : S → S) (hφ : Function.Bijective φ) :
    Nonempty ((∀ s, X s) ≃ₜ (∀ s, X (φ s))) := by
  -- The bijection `φ` gives an equivalence of the index set; reindexing the product along it
  -- is a homeomorphism (Mathlib's `Homeomorph.piCongrLeft`, inverted to point the right way).
  exact ⟨(Homeomorph.piCongrLeft (Equiv.ofBijective φ hφ)).symm⟩

end Engelking
