import Engelking.Glossary.Ch4
import Engelking.Ch4.S4_4.I4_4_3
import Engelking.Ch4.S4_4.I4_4_7
open Set Topology
namespace Engelking

universe u

/-- Engelking 4.4.8 (Bing metrization theorem). A topological space is metrizable if and only if it is
regular and has a base that is σ-discrete. -/
theorem isMetrizable_iff_isRegularSpace_and_exists_isBase_isSigmaDiscreteSet
    {X : Type u} [TopologicalSpace X] :
    IsMetrizable X ↔
      IsRegularSpace X ∧ ∃ B : Set (Set X), IsBase B ∧ IsSigmaDiscreteSet B := by
  constructor
  · intro hX
    -- A metrizable space is regular, and has a σ-discrete base by 4.4.3.
    have hM : TopologicalSpace.MetrizableSpace X := isMetrizable_iff_metrizableSpace.1 hX
    exact ⟨isRegularSpace_iff.2 ⟨inferInstance, inferInstance⟩,
      exists_isBase_isSigmaDiscreteSet_of_isMetrizable X hX⟩
  · rintro ⟨hreg, B, hB, hσ⟩
    -- A σ-discrete family is σ-locally finite, so Nagata–Smirnov (4.4.7) applies.
    exact (isMetrizable_iff_isRegularSpace_and_exists_isBase_isSigmaLocallyFiniteSet X).2
      ⟨hreg, B, hB, isSigmaLocallyFiniteSet_of_isSigmaDiscreteSet hσ⟩

end Engelking
