import Engelking.Glossary.Ch8
open Set Topology
namespace Engelking

universe u

/-- Engelking 8.4.D.SI6. For a proximity `δ` on `X`, the empty set is strongly contained in itself. -/
theorem stronglyContained_empty_empty {X : Type u} {δ : Set X → Set X → Prop}
    (hδ : IsProximity δ) :
    StronglyContained δ (∅ : Set X) ∅ := by
  -- Unfolding, we need `¬ δ ∅ ∅ᶜ`, and `∅ᶜ = X`, which is exactly (P4).
  unfold StronglyContained
  rw [Set.compl_empty]
  exact hδ.empty_remote

end Engelking
