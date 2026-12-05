import Engelking.Glossary.Ch4
import Engelking.Ch1.S1_4.I1_4_1
import Engelking.Ch1.S1_6.I1_6_15
import Engelking.Ch4.S4_1.I4_1_1

open Set Topology

namespace Engelking

universe u

/-- Engelking 4.1.P.sequential-continuity. Between metrizable spaces, a map is continuous exactly
when it preserves limits of sequences: whenever a sequence converges to `x`, its image sequence
converges to `f x`. Limits are taken in the topologies of `X` and `Y`, which agree with the
metric notion of convergence for metrizable spaces. -/
theorem continuous_iff_tendsto_comp_of_isMetrizable {X Y : Type u}
    [TopologicalSpace X] [TopologicalSpace Y]
    (hX : IsMetrizable X) (hY : IsMetrizable Y) (f : X → Y) :
    Continuous f ↔
      ∀ (x : X) (s : ℕ → X), Filter.Tendsto s Filter.atTop (𝓝 x) →
        Filter.Tendsto (f ∘ s) Filter.atTop (𝓝 (f x)) := by
  -- The metrizable domain is first countable, hence sequential, so sequential continuity
  -- is the same as continuity. The codomain's metrizability is not needed.
  have _ : TopologicalSpace.MetrizableSpace Y := isMetrizable_iff_metrizableSpace.1 hY
  have hXm : TopologicalSpace.MetrizableSpace X := isMetrizable_iff_metrizableSpace.1 hX
  have : SequentialSpace X := inferInstance
  refine continuous_iff_seqContinuous.trans ⟨fun h x s hs => h hs, fun h => ?_⟩
  intro s x hs
  exact h x s hs

end Engelking
