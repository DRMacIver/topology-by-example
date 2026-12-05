import Engelking.Glossary.Ch8
open Set Topology
namespace Engelking

universe u

/-- Engelking 8.4.D.SI2. For a proximity `δ` on `X`, if `A` is strongly contained in `B` (`A ≪ B`),
then `A` is a subset of `B`. -/
theorem stronglyContained_imp_subset {X : Type u} {δ : Set X → Set X → Prop} (hδ : IsProximity δ)
    {A B : Set X} (h : StronglyContained δ A B) :
    A ⊆ B := by
  -- If a point `x ∈ A` lay outside `B`, then `{x}` would meet both `A` and `Bᶜ`,
  -- so `A` would be close to `Bᶜ`, contradicting `A ≪ B`. The glossary has this argument.
  exact StronglyContained.subset hδ h

end Engelking
