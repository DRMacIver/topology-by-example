import Engelking.Glossary.Ch8
import Engelking.Ch8.S8_1.I8_1_13
import Engelking.Ch8.S8_1.I8_1_19
open Set Topology
namespace Engelking

universe u

/-- Engelking 8.1.20. A topological space is uniformizable, meaning its topology is induced by some
uniformity on the underlying set, if and only if it is a Tychonoff space. -/
theorem isUniformizable_iff_isTychonoff (X : Type u) [TopologicalSpace X] :
    IsUniformizable X ↔ IsTychonoff X := by
  constructor
  · -- A space whose topology is induced by a uniformity `U` is the topology of `U`, which is
    -- Tychonoff by Corollary 8.1.13.
    rintro ⟨U, hU, hInd⟩
    have heq : (inferInstance : TopologicalSpace X) = topOfUniformity U hU := by
      refine TopologicalSpace.ext (funext fun G => propext ?_)
      exact (hInd G).trans (inducedBy_topOfUniformity hU G).symm
    have h := isTychonoff_topOfUniformity U hU
    rw [← heq] at h
    exact h
  · -- For a Tychonoff space, the uniformity `𝒞` of Example 8.1.19 induces the topology.
    intro hX
    exact ⟨uniformityC X, isUniformity_uniformityC hX, inducedBy_uniformityC hX⟩

end Engelking
