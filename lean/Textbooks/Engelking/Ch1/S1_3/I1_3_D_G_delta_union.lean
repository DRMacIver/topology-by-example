import Engelking.Glossary.Ch1
open Set Topology
namespace Engelking

universe u

/-- Engelking 1.3.D.G-delta-union. The union of two `G_δ`-sets is again a `G_δ`-set. -/
theorem isGδ_union_of_isGδ {X : Type u} [TopologicalSpace X] {A B : Set X}
    (hA : IsGδ A) (hB : IsGδ B) : IsGδ (A ∪ B) :=
  -- Mathlib's `IsGδ.union`: if A = ⋂ U_n and B = ⋂ V_m, then A ∪ B = ⋂ (n, m) (U_n ∪ V_m).
  hA.union hB

end Engelking
