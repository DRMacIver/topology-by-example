import Engelking.Glossary.Ch3
open Set Topology
namespace Engelking

universe u

/-- Engelking 3.4.D.metrizable-R-X. If `ℝ^X = C(X, ℝ)` with the compact-open topology is first
countable and `X` is metrizable, then `X` is locally compact and second countable. The book proves
this by appeal to Exercise 5.1.H, which comes later, so the claim is a `Cited` hypothesis. -/
def Cited.isLocallyCompactSpace_and_secondCountable_of_metrizable_of_firstCountable_R_X : Prop :=
  ∀ (X : Type u) [TopologicalSpace X], TopologicalSpace.MetrizableSpace X →
    @FirstCountable C(X, ℝ) ContinuousMap.compactOpen →
      IsLocallyCompactSpace X ∧ SecondCountable X

end Engelking
