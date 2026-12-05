import Engelking.Glossary.Ch4
open Set Topology
namespace Engelking

universe u

/-- A countable product of metrizable spaces is metrizable: the product is pseudometrizable because
its uniformity is a countable intersection of countably generated filters, and it is `T0` as a product
of `T0` spaces. -/
private theorem metrizable_pi_countable {ι : Type*} [Countable ι] {Y : ι → Type u}
    [∀ i, TopologicalSpace (Y i)] [∀ i, TopologicalSpace.MetrizableSpace (Y i)] :
    TopologicalSpace.MetrizableSpace (∀ i, Y i) := by
  have h : ∀ i, ∃ w : UniformSpace (Y i), w.toTopologicalSpace = (inferInstance : TopologicalSpace (Y i)) ∧
      (uniformity (Y i)).IsCountablyGenerated := fun i =>
    (inferInstance : TopologicalSpace.PseudoMetrizableSpace (Y i)).exists_countably_generated
  choose w hw hcg using h
  let _ : ∀ i, UniformSpace (Y i) := w
  have _ : ∀ i, (uniformity (Y i)).IsCountablyGenerated := hcg
  have htop : (Pi.uniformSpace Y).toTopologicalSpace = (inferInstance : TopologicalSpace (∀ i, Y i)) := by
    rw [Pi.uniformSpace_eq, UniformSpace.toTopologicalSpace_iInf]
    simp only [UniformSpace.toTopologicalSpace_comap, hw]
    rfl
  have : TopologicalSpace.PseudoMetrizableSpace (∀ i, Y i) :=
    ⟨⟨Pi.uniformSpace Y, htop, inferInstance⟩⟩
  infer_instance

/-- Engelking 4.2.5. The limit of an inverse sequence `S` of metrizable spaces `X i` (indexed by the
positive integers) is metrizable. The limit `S.Limit` is the subspace of threads in the product, as in
`Engelking.InverseSystem`. -/
theorem isMetrizable_limit_of_inverseSequence {X : ℕ+ → Type u} [∀ i, TopologicalSpace (X i)]
    (S : InverseSequence X) (hX : ∀ i, IsMetrizable (X i)) :
    IsMetrizable S.Limit := by
  -- A countable product of metrizable spaces is metrizable (private lemma below), and the limit is
  -- a subspace of that product, hence metrizable.
  have hM : ∀ i, TopologicalSpace.MetrizableSpace (X i) :=
    fun i => isMetrizable_iff_metrizableSpace.mp (hX i)
  rw [isMetrizable_iff_metrizableSpace]
  have hP : TopologicalSpace.MetrizableSpace (∀ i, X i) := metrizable_pi_countable
  exact Topology.IsEmbedding.subtypeVal.metrizableSpace

end Engelking
