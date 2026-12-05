import Engelking.Glossary.Ch3
open Set Topology
namespace Engelking

universe u

/-- Engelking 3.6.D.remark-separable (cited from Problem 3.12.20(c) or 3.12.21(c), not proved here).
The separability hypothesis in 3.6.D(c) can be dropped. The statement is the version of 3.6.D(c)
for an arbitrary compact space `X`: the product `W × X` of the ordinal space `W` (glossary
`OrdinalW`) with `X` is a compactification of `W₀ × X` (glossary `ordinalW0`, embedded as a dense
subset), and it is the Čech–Stone compactification there. The last part is expressed by the
extension property, which the book characterises in 3.6.1: every continuous map from `W₀ × X` to
a compact space extends continuously over `W × X`. The product `X` is taken in the universe of the
quantified spaces (D6), and the test spaces `Z` are taken in that same universe. -/
def Cited.ordinalW_prod_isCechStone_compact : Prop :=
  ∀ (X : Type u) [TopologicalSpace X], IsCompactSpace X →
    IsCompactSpace (OrdinalW × X) ∧ Dense (ordinalW0 ×ˢ (univ : Set X)) ∧
      ∀ (Z : Type u) [TopologicalSpace Z], IsCompactSpace Z →
        ∀ f : ↥ordinalW0 × X → Z, Continuous f →
          ∃ F : OrdinalW × X → Z, Continuous F ∧ ∀ p : ↥ordinalW0 × X, F (p.1.1, p.2) = f p

end Engelking
