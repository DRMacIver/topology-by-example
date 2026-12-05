import Engelking.Glossary.Ch6
import Engelking.Ch6.S6_2.I6_2_12
open Set Topology
namespace Engelking

universe u

/-- Engelking 6.2.D.counterparts-6.2.12. The analogue of Theorem 6.2.12 for hereditary disconnectedness
fails: it is not true that for every Tychonoff space `X` the Čech–Stone compactification `βX` is
hereditarily disconnected exactly when `X` is. (The book defers the witness to the final part of Example 6.2.20.) -/
def Cited.not_counterpart_hereditarilyDisconnected_stoneCech : Prop :=
  ¬ ∀ (X : Type u) [TopologicalSpace X], IsTychonoff X →
    (TotallyDisconnectedSpace (StoneCech X) ↔ TotallyDisconnectedSpace X)

/-- Engelking 6.2.D.counterparts-6.2.12: the statement above, which the book establishes only in Example 6.2.20,
later in this section, so it is a `Cited` hypothesis here (D2). -/
theorem not_counterpart_hereditarilyDisconnected_stoneCech (h : Cited.not_counterpart_hereditarilyDisconnected_stoneCech.{u}) :
    ¬ ∀ (X : Type u) [TopologicalSpace X], IsTychonoff X →
      (TotallyDisconnectedSpace (StoneCech X) ↔ TotallyDisconnectedSpace X) :=
  h

/-- Engelking 6.2.D.counterparts-6.2.12. The analogue of Theorem 6.2.12 for zero-dimensionality fails:
it is not true that for every Tychonoff space `X` the Čech–Stone compactification `βX` is zero-dimensional
exactly when `X` is. (The book defers the witness to the final part of Example 6.2.20.) -/
def Cited.not_counterpart_isZeroDimensional_stoneCech : Prop :=
  ¬ ∀ (X : Type u) [TopologicalSpace X], IsTychonoff X →
    (IsZeroDimensional (StoneCech X) ↔ IsZeroDimensional X)

/-- Engelking 6.2.D.counterparts-6.2.12: the statement above, which the book establishes only in Example 6.2.20,
later in this section, so it is a `Cited` hypothesis here (D2). -/
theorem not_counterpart_isZeroDimensional_stoneCech (h : Cited.not_counterpart_isZeroDimensional_stoneCech.{u}) :
    ¬ ∀ (X : Type u) [TopologicalSpace X], IsTychonoff X →
      (IsZeroDimensional (StoneCech X) ↔ IsZeroDimensional X) :=
  h

end Engelking
