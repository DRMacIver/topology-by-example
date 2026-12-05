import Engelking.Glossary.Ch1
open Set Topology
namespace Engelking

universe u

/-- Engelking 1.6.14. Every first-countable space is a Fréchet space: whenever a point lies in
the closure of a set, some sequence of points of the set converges to it. -/
theorem isFrechetSpace_of_firstCountable {X : Type u} [TopologicalSpace X]
    (hX : FirstCountable X) : IsFrechetSpace X := by
  -- With a countable base at `x`, pick `x_i` in `A ∩ U₁ ∩ … ∩ U_i`; this gives the sequence
  -- (Mathlib: first-countable spaces are Fréchet–Urysohn).
  have : FirstCountableTopology X := firstCountable_iff.1 hX
  exact isFrechetSpace_iff.2 inferInstance

/-- Engelking 1.6.14. Every Fréchet space is a sequential space: a set is closed exactly when it
contains the limits of all sequences of its points. -/
theorem isSequentialSpace_of_isFrechetSpace {X : Type u} [TopologicalSpace X]
    (hX : IsFrechetSpace X) : IsSequentialSpace X := by
  -- A set is closed iff it is sequentially closed; this follows from the Fréchet property
  -- (Mathlib: Fréchet–Urysohn spaces are sequential).
  have : FrechetUrysohnSpace X := isFrechetSpace_iff.1 hX
  exact isSequentialSpace_iff.2 inferInstance

end Engelking
