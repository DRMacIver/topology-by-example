import Engelking.Glossary.Ch4
import Engelking.Ch4.S4_3.I4_3_8
import Engelking.Ch4.S4_3.I4_3_11
import Engelking.Ch4.S4_3.I4_3_12
import Engelking.Ch4.S4_3.I4_3_22
open Set Topology
namespace Engelking

universe u

/-- Engelking 4.3.23. A `G_δ`-subset of a completely metrizable space is completely metrizable
(with its subspace topology). -/
theorem isCompletelyMetrizableSpace_of_isGδ {X : Type u} [TopologicalSpace X]
    (hX : TopologicalSpace.IsCompletelyMetrizableSpace X) {M : Set X} (hM : IsGδ M) :
    TopologicalSpace.IsCompletelyMetrizableSpace M := by
  -- A completely metrizable space is metrizable in Engelking's sense (4.1 bridge).
  have hXm : IsMetrizable X := isMetrizable_iff_metrizableSpace.2 inferInstance
  -- Lemma 4.3.22: `M` is homeomorphic to a closed subspace `C` of `X × ℝ^ℕ₀`.
  obtain ⟨C, hC, ⟨e⟩⟩ := nonempty_homeomorph_closed_subspace_prod_RN0_of_isGδ hXm hM
  -- `ℝ^ℕ₀` is completely metrizable (a countable product of complete metric spaces, cf. 4.3.12),
  -- hence so is `X × ℝ^ℕ₀`.
  have : TopologicalSpace.IsCompletelyMetrizableSpace (X × (ℕ → ℝ)) := inferInstance
  -- A closed subspace of a completely metrizable space is completely metrizable (cf. 4.3.11).
  have : TopologicalSpace.IsCompletelyMetrizableSpace C := hC.isCompletelyMetrizableSpace
  -- Transport along the homeomorphism `M ≃ₜ C`.
  exact e.isClosedEmbedding.IsCompletelyMetrizableSpace

end Engelking
