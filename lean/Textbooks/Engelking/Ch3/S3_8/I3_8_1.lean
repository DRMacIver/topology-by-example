import Engelking.Glossary.Ch3
import Engelking.Ch1.S1_1.I1_1_14
open Set Topology
namespace Engelking

universe u

/-- Engelking 3.8.1. Every regular space with a countable base (second-countable) is a Lindelöf
space. Regularity is taken in Engelking's sense, which includes the `T₁` axiom. -/
theorem isLindelofSpace_of_isRegularSpace_of_secondCountable {X : Type u} [TopologicalSpace X]
    (hreg : IsRegularSpace X) (hsc : SecondCountable X) :
    IsLindelofSpace X := by
  unfold IsLindelofSpace HasCountableOpenSubcovers
  refine ⟨hreg, fun {S} U hU => ?_⟩
  -- A countable base gives weight at most `ℵ₀`, so by Theorem 1.1.14 the cover can be cut
  -- down to a subfamily indexed by a countable set with the same union.
  obtain ⟨S₀, hS₀, hcov⟩ :=
    exists_subset_card_le_iUnion_eq_iUnion_of_weight_le (m := Cardinal.aleph0) hsc U hU.2
  have hcount : S₀.Countable := Set.countable_coe_iff.1 (Cardinal.mk_le_aleph0_iff.1 hS₀)
  exact ⟨S₀, hcount, hcov.trans hU.1⟩

end Engelking
