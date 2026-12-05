import Engelking.Glossary.Ch5
import Engelking.Ch5.S5_1.I5_1_21
import Engelking.Ch5.S5_3.I5_3_2
open Set Topology
namespace Engelking

universe u

/-- Engelking 5.3.D.remark-cwn-not-weakly-paracompact. The space `W₀` of countable ordinals is collectionwise
normal (the claim is the one of Example 5.1.21, used here as the first ingredient). -/
theorem ordinalW0_collectionwiseNormal_example :
    IsCollectionwiseNormal ↥ordinalW0 :=
  -- `W₀` is countably compact and normal, hence collectionwise normal (Example 5.1.21).
  ordinalW0_isCollectionwiseNormal

/-- Engelking 5.3.D.remark-cwn-not-weakly-paracompact. The space `W₀` of countable ordinals is not weakly
paracompact (the second ingredient is Theorem 5.3.2 together with the non-compactness of `W₀`). -/
theorem ordinalW0_not_isWeaklyParacompact :
    ¬ IsWeaklyParacompact ↥ordinalW0 := by
  -- A weakly paracompact countably compact space is compact (5.3.2), but `W₀` is not compact.
  intro h
  exact not_isCompactSpace_ordinalW0
    (isCompactSpace_of_isCountablyCompactSpace_of_isWeaklyParacompact isCountablyCompactSpace_ordinalW0 h)

/-- Engelking 5.3.D.remark-cwn-not-weakly-paracompact. There exists a collectionwise normal space which is not
weakly paracompact; the witness is the space `W₀` of countable ordinals, placed in the universe where the
ordinal space `W` lives. -/
theorem exists_collectionwiseNormal_not_isWeaklyParacompact :
    ∃ (X : Type 1) (_ : TopologicalSpace X), IsCollectionwiseNormal X ∧ ¬ IsWeaklyParacompact X :=
  ⟨↥ordinalW0, inferInstance, ordinalW0_collectionwiseNormal_example, ordinalW0_not_isWeaklyParacompact⟩

end Engelking
