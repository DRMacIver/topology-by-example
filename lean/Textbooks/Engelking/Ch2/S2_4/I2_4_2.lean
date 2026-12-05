import Engelking.Glossary.Ch2

open Set Topology

namespace Engelking

universe u v

/-- Engelking 2.4.2. A mapping `f` defined on a quotient space `X/E` is continuous if and only if
its composition `f ∘ q` with the natural mapping `q : X → X/E` is continuous. -/
theorem continuous_iff_continuous_comp_quotient_mk {X : Type u} [TopologicalSpace X]
    {Y : Type v} [TopologicalSpace Y] (E : Setoid X) (f : Quotient E → Y) :
    Continuous f ↔ Continuous (f ∘ Quotient.mk E) :=
  -- The natural mapping is a quotient map, and for quotient maps continuity of `f` is
  -- equivalent to continuity of `f ∘ q`.
  (isQuotientMap_quotient_mk' (s := E)).continuous_iff

end Engelking
