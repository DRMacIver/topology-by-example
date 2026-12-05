import Engelking.Glossary.Ch8
import Engelking.Ch8.S8_1.I8_1_20
import Engelking.Ch8.S8_4.I8_4_4
import Engelking.Ch8.S8_4.I8_4_8
open Set Topology
namespace Engelking

universe u

/-- Engelking 8.4.9. A topological space `X` has its topology induced by some proximity on the
underlying set if and only if `X` is a Tychonoff space. -/
theorem exists_isProximityOnSpace_iff_isTychonoff (X : Type u) [TopologicalSpace X] :
    (∃ δ : Set X → Set X → Prop, IsProximityOnSpace X δ) ↔ IsTychonoff X := by
  constructor
  · -- A proximity inducing the topology gives a uniformity inducing it (8.4.8), so `X` is
    -- uniformizable and hence Tychonoff (8.1.20).
    rintro ⟨δ, hδ, hopen⟩
    have hInd := proximityUniformity_inducedBy_proxTopology hδ
    refine (isUniformizable_iff_isTychonoff X).1
      ⟨proximityUniformity δ, proximityUniformity_isUniformity hδ, fun G => ?_⟩
    exact (hopen G).symm.trans (hInd G)
  · -- A Tychonoff space carries the proximity of non-complete-separation (8.4.4),
    -- which induces its topology.
    intro hX
    have hδ := isProximity_proxNotCompletelySeparated_of_tychonoff hX
    exact ⟨_, hδ, proxTopology_proxNotCompletelySeparated_isOpen_iff hX hδ⟩

end Engelking
