import Engelking.Glossary.Ch8
open Set Topology
namespace Engelking

universe u

/-- Engelking 8.4.D.SI1. If `A` is strongly contained in `B` with respect to a proximity `δ`, then
the complement of `B` is strongly contained in the complement of `A`. -/
theorem stronglyContained_compl_of_stronglyContained {X : Type u} {δ : Set X → Set X → Prop}
    (hδ : IsProximity δ) {A B : Set X} (h : StronglyContained δ A B) :
    StronglyContained δ Bᶜ Aᶜ := by
  exact StronglyContained.compl hδ h

end Engelking
