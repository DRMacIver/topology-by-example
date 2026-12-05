import Engelking.Glossary.Ch4
import Engelking.Ch3.S3_10.I3_10_20
import Engelking.Ch3.S3_10.I3_10_21
import Engelking.Ch4.S4_1.I4_1_17
open Set Topology
namespace Engelking

universe u

/-- Auxiliary step: a metrizable space is Tychonoff and normal, so 3.10.20 and 3.10.21 apply to it. -/
private theorem pseudocompact_iff_countablyCompact_aux {X : Type u} [TopologicalSpace X]
    (hX : IsMetrizable X) :
    IsPseudocompactSpace X ↔ IsCountablyCompactSpace X := by
  have hM : TopologicalSpace.MetrizableSpace X := isMetrizable_iff_metrizableSpace.1 hX
  have hT : IsTychonoff X := isTychonoff_iff.2 ⟨inferInstance, inferInstance⟩
  have hN : IsNormalSpace X := isNormalSpace_iff.2 ⟨inferInstance, inferInstance⟩
  exact ⟨fun hP => isCountablyCompactSpace_of_isPseudocompactSpace_of_isNormalSpace hN hP,
    fun hc => isPseudocompactSpace_of_isTychonoff_and_isCountablyCompactSpace hT hc⟩

/-- Engelking 4.1.P.pseudocompactness-adjoin. For a metrizable space, pseudocompactness is equivalent
to compactness, so it can be added to the list of equivalent conditions of 4.1.17. -/
theorem isPseudocompactSpace_iff_isCompactSpace_of_isMetrizable {X : Type u} [TopologicalSpace X]
    (hX : IsMetrizable X) :
    IsPseudocompactSpace X ↔ IsCompactSpace X := by
  rw [pseudocompact_iff_countablyCompact_aux hX]
  exact (isCompactSpace_iff_isCountablyCompactSpace_iff_isSequentiallyCompactSpace_of_isMetrizable
    hX).1.symm

/-- Engelking 4.1.P.pseudocompactness-adjoin. For a metrizable space, pseudocompactness is equivalent
to countable compactness, which is one of the conditions of 4.1.17. -/
theorem isPseudocompactSpace_iff_isCountablyCompactSpace_of_isMetrizable {X : Type u}
    [TopologicalSpace X] (hX : IsMetrizable X) :
    IsPseudocompactSpace X ↔ IsCountablyCompactSpace X :=
  pseudocompact_iff_countablyCompact_aux hX

/-- Engelking 4.1.P.pseudocompactness-adjoin. For a metrizable space, pseudocompactness is equivalent
to sequential compactness, which is one of the conditions of 4.1.17. -/
theorem isPseudocompactSpace_iff_isSequentiallyCompactSpace_of_isMetrizable {X : Type u}
    [TopologicalSpace X] (hX : IsMetrizable X) :
    IsPseudocompactSpace X ↔ IsSequentiallyCompactSpace X := by
  rw [pseudocompact_iff_countablyCompact_aux hX]
  exact (isCompactSpace_iff_isCountablyCompactSpace_iff_isSequentiallyCompactSpace_of_isMetrizable
    hX).2

end Engelking
