import Engelking.Glossary.Ch8
open Set Topology
namespace Engelking

universe u

/-- Engelking 8.4.D.SI7. Let `δ` be a proximity on a topological space `X` that induces its topology. For every
point `x` of `X` and every neighbourhood `A` of `x`, the singleton `{x}` is strongly contained in `A`. -/
theorem stronglyContained_singleton_of_isNbhd {X : Type u} [TopologicalSpace X] {δ : Set X → Set X → Prop}
    (hδ : IsProximityOnSpace X δ) (x : X) (A : Set X) (hA : IsNbhd x A) :
    StronglyContained δ {x} A := by
  obtain ⟨hδ', hind⟩ := hδ
  -- The neighbourhood `A` is open in the topology of `X`, hence open for the topology induced by `δ`.
  exact StronglyContained.singleton_of_isOpen hδ' ((hind A).2 hA.1) hA.2

end Engelking
