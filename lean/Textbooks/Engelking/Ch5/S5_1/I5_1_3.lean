import Engelking.Glossary.Ch5
import Engelking.Ch4.S4_4.I4_4_1
open Set Topology
namespace Engelking

universe u

/-- Engelking 5.1.3. A metrizable space is paracompact (in the sense of 5.1.D.paracompact,
Hausdorff clause included). -/
theorem isParacompact_of_isMetrizable {X : Type u} [TopologicalSpace X]
    (h : IsMetrizable X) : IsParacompact X := by
  -- Hausdorffness of a metrizable space comes from the metrizable-space bridge.
  have hM : TopologicalSpace.MetrizableSpace X := isMetrizable_iff_metrizableSpace.1 h
  refine ⟨inferInstance, fun S A hA => ?_⟩
  -- The book's argument: Stone's theorem (4.4.1) gives a locally finite open refinement.
  obtain ⟨T, V, hVcov, hVref, hVlf, _⟩ :=
    exists_openRefinement_locallyFinite_sigmaDiscrete h A hA
  exact ⟨T, V, hVcov, hVref, hVlf⟩

end Engelking
