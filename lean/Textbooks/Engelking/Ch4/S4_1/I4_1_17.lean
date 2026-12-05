import Engelking.Glossary.Ch4
import Engelking.Ch3.S3_10.I3_10_1
import Engelking.Ch3.S3_10.I3_10_31
import Engelking.Ch4.S4_1.I4_1_P_countably_compact_lindelof

open Set Topology

namespace Engelking

universe u

/-- Engelking 4.1.17. For a metrizable space `X`, the following are equivalent: `X` is compact,
`X` is countably compact, and `X` is sequentially compact. -/
theorem isCompactSpace_iff_isCountablyCompactSpace_iff_isSequentiallyCompactSpace_of_isMetrizable
    {X : Type u} [TopologicalSpace X] (hX : IsMetrizable X) :
    (IsCompactSpace X ↔ IsCountablyCompactSpace X) ∧
      (IsCountablyCompactSpace X ↔ IsSequentiallyCompactSpace X) := by
  -- A metrizable space is first countable, hence sequential.
  have hM : TopologicalSpace.MetrizableSpace X := isMetrizable_iff_metrizableSpace.1 hX
  have hFC : FirstCountable X := firstCountable_iff.2 inferInstance
  constructor
  · constructor
    · -- Compact implies countably compact.
      intro h
      exact h.isCountablyCompactSpace
    · -- Countably compact metrizable spaces are Lindelöf, and Lindelöf plus countably compact
      -- gives compact (3.10.1).
      intro h
      exact isCompactSpace_iff_countablyCompact_and_lindelof.2
        ⟨h, isLindelofSpace_of_isCountablyCompactSpace_of_isMetrizable hX h⟩
  · -- Sequentially compact and countably compact coincide for first-countable spaces (3.10.31).
    exact (isSequentiallyCompactSpace_iff_isCountablyCompactSpace_of_firstCountable hFC).symm

