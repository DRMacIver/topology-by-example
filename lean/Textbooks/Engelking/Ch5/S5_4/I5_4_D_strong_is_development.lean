import Engelking.Glossary.Ch5
open Set Topology
namespace Engelking

universe u

/-- Engelking 5.4.D.strong-is-development. Every strong development of a space `X` is a development of `X`.
The sequence of covers is the same in both notions; only the neighbourhood condition is weaker for a development. -/
theorem isDevelopment_of_isStrongDevelopment {X : Type u} [TopologicalSpace X]
    {W : ℕ → Set (Set X)} (h : IsStrongDevelopment W) :
    IsDevelopment W :=
  h.isDevelopment

end Engelking
