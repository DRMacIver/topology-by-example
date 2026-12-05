import Engelking.Glossary.Ch4
import Engelking.Ch4.S4_2.I4_2_3
open Set Topology
namespace Engelking

/-- A compact metrizable space is separable. Compactness and metrizability give second
countability, which gives a countable dense set. -/
private theorem separable_of_compact_metrizable (Y : Type) [TopologicalSpace Y]
    (hK : IsCompactSpace Y) (hM : IsMetrizable Y) : Separable Y := by
  have : CompactSpace Y := hK.2
  have : TopologicalSpace.MetrizableSpace Y := (Engelking.isMetrizable_iff_metrizableSpace).1 hM
  have : SecondCountableTopology Y := inferInstance
  exact (Engelking.separable_iff).2 inferInstance

/-- A separable metrizable space embeds in the Hilbert cube `ℕ → I`. We take the metric `ρ`
inducing the topology, and apply the embedding of a separable metric space into `ℕ → I` by
distances to a countable dense set. -/
private theorem isEmbeddable_hilbertCube_of_separable_metrizable (Y : Type) [TopologicalSpace Y]
    (hsep : Separable Y) (hmet : IsMetrizable Y) : IsEmbeddableIn Y HilbertCube := by
  obtain ⟨ρ, hρ, hτ⟩ := hmet
  let m : MetricSpace Y := hρ.toMetricSpace
  have key : m.toUniformSpace.toTopologicalSpace = ‹TopologicalSpace Y› :=
    (IsMetric.toMetricSpace_topology hρ).trans hτ
  have hsepm : @TopologicalSpace.SeparableSpace Y m.toUniformSpace.toTopologicalSpace := by
    rw [key]
    exact (Engelking.separable_iff).1 hsep
  obtain ⟨F, hF⟩ := @Metric.PiNatEmbed.exists_embedding_to_hilbert_cube Y m hsepm
  refine ⟨F, ?_⟩
  rw [← key]
  exact hF

/-- Engelking 4.2.10. The Hilbert cube `I^{ℵ₀}` is universal (in the sense of 2.3.D) for the class of
compact metrizable spaces: it is itself compact metrizable, and every compact metrizable space embeds
in it. Spaces are taken in universe `0`, as in the glossary's convention for `HilbertCube`. -/
theorem hilbertCube_isUniversalFor_compact_metrizable :
    IsUniversalFor.{0} (fun (Y : Type) [TopologicalSpace Y] => IsCompactSpace Y ∧ IsMetrizable Y)
      HilbertCube := by
  refine ⟨⟨Engelking.isCompactSpace_iff.2 ⟨inferInstance, inferInstance⟩,
    Engelking.isMetrizable_hilbertCube⟩, fun Y _ hY => ?_⟩
  obtain ⟨hK, hM⟩ := hY
  exact isEmbeddable_hilbertCube_of_separable_metrizable Y
    (separable_of_compact_metrizable Y hK hM) hM

/-- Engelking 4.2.10. The Hilbert cube `I^{ℵ₀}` is universal (in the sense of 2.3.D) for the class of
separable metrizable spaces: it is itself separable metrizable, and every separable metrizable space
embeds in it. Spaces are taken in universe `0`, as in the glossary's convention for `HilbertCube`. -/
theorem hilbertCube_isUniversalFor_separable_metrizable :
    IsUniversalFor.{0} (fun (Y : Type) [TopologicalSpace Y] => Separable Y ∧ IsMetrizable Y)
      HilbertCube := by
  refine ⟨⟨Engelking.separable_iff.2 inferInstance, Engelking.isMetrizable_hilbertCube⟩,
    fun Y _ hY => ?_⟩
  obtain ⟨hS, hM⟩ := hY
  exact isEmbeddable_hilbertCube_of_separable_metrizable Y hS hM

end Engelking
