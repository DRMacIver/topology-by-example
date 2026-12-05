import Engelking.Glossary.Ch2

open Set Topology

namespace Engelking

universe u

/-- Engelking 2.2.8. A discrete space of cardinality `m` is homeomorphic to the sum of `m`
one-point spaces, whichever index type of cardinality `m` is used for the sum. -/
theorem discrete_homeomorph_sum_onePoint (m : Cardinal.{u}) (D : Type u) [TopologicalSpace D]
    [DiscreteTopology D] (hD : Cardinal.mk D = m) (S : Type u) (hS : Cardinal.mk S = m) :
    Nonempty (D ≃ₜ Σ _ : S, PUnit.{u + 1}) := by
  -- Equal cardinalities give a bijection `D ≃ S`; the sum of one-point spaces over `S`
  -- is discrete (as is `D`), so every map out of either side is continuous.
  obtain ⟨e⟩ : Nonempty (D ≃ S) := Cardinal.eq.1 (hD.trans hS.symm)
  exact ⟨{ toEquiv := e.trans (Equiv.sigmaPUnit S).symm
           continuous_toFun := continuous_of_discreteTopology
           continuous_invFun := continuous_of_discreteTopology }⟩

end Engelking
