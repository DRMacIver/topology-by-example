import Engelking.Glossary.Ch8
open Set Topology
namespace Engelking

universe u

/-- Engelking 8.4.D.SI3. Let `δ` be a proximity on `X`. If `A₁ ⊆ A`, `A ≪ B` and `B ⊆ B₁`, then `A₁ ≪ B₁`
(strong inclusion is monotone: it survives shrinking the left set and enlarging the right set). -/
theorem stronglyContained_of_subset_of_subset {X : Type u} {δ : Set X → Set X → Prop} (hδ : IsProximity δ)
    {A A₁ B B₁ : Set X} (hA₁ : A₁ ⊆ A) (h : StronglyContained δ A B) (hB₁ : B ⊆ B₁) :
    StronglyContained δ A₁ B₁ :=
  -- The glossary lemma `StronglyContained.mono` is exactly this monotonicity statement.
  StronglyContained.mono hδ h hA₁ hB₁

end Engelking
