import Engelking.Glossary.Ch4
import Engelking.Ch3.S3_7.I3_7_19
import Engelking.Ch3.S3_7.I3_7_20
import Engelking.Ch4.S4_2.I4_2_9
open Set Topology
namespace Engelking

universe u

/-- The natural mapping `X → X/E` of a closed equivalence relation with compact classes is a
perfect mapping: its domain is Hausdorff, it is closed, and its fibres are the classes of `E`. -/
private lemma isPerfectMapping_quotient_mk {X : Type u} [TopologicalSpace X] [T2Space X]
    (E : Setoid X) (hE : IsClosedEquivalence E)
    (hCompact : ∀ x : X, IsCompact {y : X | E x y}) :
    IsPerfectMapping (Quotient.mk E) := by
  refine ⟨inferInstance, hE, ?_⟩
  intro y
  obtain ⟨x, rfl⟩ := Quotient.mk_surjective y
  have hfib : Quotient.mk E ⁻¹' {Quotient.mk E x} = {y : X | E x y} := by
    ext z
    simp only [Set.mem_preimage, Set.mem_singleton_iff, Set.mem_ofPred_eq]
    exact ⟨fun h => Setoid.symm (Quotient.exact h), fun h => Quotient.sound (Setoid.symm h)⟩
  rw [hfib]
  exact hCompact x

/-- Engelking 4.2.13. Let `X` be a separable metrizable space and `E` a closed equivalence
relation on `X` all of whose equivalence classes are compact. Then the quotient space `X/E`
is metrizable. -/
theorem isMetrizable_quotient_of_isClosedEquivalence_of_compact_classes {X : Type u}
    [TopologicalSpace X] (hX : IsMetrizable X) (hSep : Separable X)
    (E : Setoid X) (hE : IsClosedEquivalence E)
    (hCompact : ∀ x : X, IsCompact {y : X | E x y}) :
    IsMetrizable (Quotient E) := by
  -- `X` is metrizable, hence Hausdorff, and separable and metrizable, hence second countable
  have hMet : TopologicalSpace.MetrizableSpace X := isMetrizable_iff_metrizableSpace.1 hX
  have hT2X : T2Space X := inferInstance
  have hSepX : TopologicalSpace.SeparableSpace X := separable_iff.1 hSep
  have hSCX : SecondCountableTopology X := by
    let := TopologicalSpace.pseudoMetrizableSpaceUniformity X
    have := TopologicalSpace.pseudoMetrizableSpaceUniformity_countably_generated X
    have := hSepX
    exact UniformSpace.secondCountable_of_separable X
  -- the natural mapping is perfect, hence surjective and continuous
  have hP : IsPerfectMapping (Quotient.mk E) := isPerfectMapping_quotient_mk E hE hCompact
  have hs : Function.Surjective (Quotient.mk E) := Quotient.mk_surjective
  have hc : Continuous (Quotient.mk E) := continuous_quotient_mk'
  -- the quotient is Hausdorff and regular (3.7.20, the cases `i = 2` and `i = 3`)
  have hT2Y : T2Space (Quotient E) :=
    t2Space_isInvariantOf_perfectMapping X (Quotient E) (Quotient.mk E) hP hc hs hT2X
  have hRegX : IsRegularSpace X := isRegularSpace_iff.2 ⟨inferInstance, inferInstance⟩
  have hRegY : IsRegularSpace (Quotient E) :=
    t3Space_isInvariantOf_perfectMapping X (Quotient E) (Quotient.mk E) hP hc hs hRegX
  -- the quotient is second countable: its weight is at most the weight of `X` (3.7.19)
  have hWY : weight (Quotient E) ≤ weight X :=
    weight_le_weight_of_isPerfectMapping_surjective hP hs
  have hXsc : SecondCountable X := secondCountable_iff.2 hSCX
  have hYsc : SecondCountable (Quotient E) := le_trans hWY hXsc
  have : SecondCountableTopology (Quotient E) := secondCountable_iff.1 hYsc
  have hT3Y : T3Space (Quotient E) := isRegularSpace_iff_t3Space.1 hRegY
  have : T3Space (Quotient E) := hT3Y
  -- a regular second countable space is metrizable (Urysohn's metrization theorem)
  exact isMetrizable_iff_metrizableSpace.2 inferInstance

end Engelking
