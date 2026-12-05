import Engelking.Glossary.Ch2

open Set Topology

namespace Engelking

universe u

/-- A termwise homeomorphism between two families induces a homeomorphism of their sums:
each copy is mapped to the corresponding copy, so the summands stay disjoint. -/
private def sigmaHomeoOfTermwise {S : Type u} {A B : S → Type u}
    [∀ s, TopologicalSpace (A s)] [∀ s, TopologicalSpace (B s)]
    (F : ∀ s, Homeomorph (A s) (B s)) : (Σ s, A s) ≃ₜ (Σ s, B s) where
  toEquiv := Equiv.sigmaCongrRight fun s => (F s).toEquiv
  continuous_toFun :=
    continuous_sigma fun s => continuous_sigmaMk.comp (F s).continuous
  continuous_invFun :=
    continuous_sigma fun s => continuous_sigmaMk.comp (F s).symm.continuous

/-- Engelking 2.2.D.well-defined-sum. The sum of a family of spaces is well defined up to
homeomorphism: if two families of spaces are each termwise homeomorphic to the same family
`{X_s}`, then their sums are homeomorphic. The sums are the Mathlib `Sigma` types, so the
pairwise disjointness of the copies is built into the type. -/
theorem nonempty_homeomorph_sigma_of_termwise_homeomorph {S : Type u} {X : S → Type u}
    [∀ s, TopologicalSpace (X s)] {Y Z : S → Type u} [∀ s, TopologicalSpace (Y s)]
    [∀ s, TopologicalSpace (Z s)] (hY : ∀ s, Homeomorph (Y s) (X s))
    (hZ : ∀ s, Homeomorph (Z s) (X s)) :
    Nonempty ((Σ s, Y s) ≃ₜ (Σ s, Z s)) := by
  -- Both sums are termwise homeomorphic to the sum of `X`, so composing the two
  -- termwise identifications gives the required homeomorphism.
  exact ⟨(sigmaHomeoOfTermwise hY).trans (sigmaHomeoOfTermwise fun s => (hZ s).symm)⟩

end Engelking
