import Engelking.Glossary.Ch4
import Engelking.Ch4.S4_1.I4_1_15
open Set Topology
namespace Engelking

universe u

/-- Engelking 4.1.18. A compact metrizable space has a countable dense subset
(it is separable). Stated with `IsCompactSpace`, `IsMetrizable` and `Separable` from the glossary. -/
theorem separable_of_isCompactSpace_of_isMetrizable {X : Type u} [TopologicalSpace X]
    (hK : IsCompactSpace X) (hM : IsMetrizable X) : Separable X := by
  -- Every open cover of a compact space has a finite, hence countable, subcover.
  have hcov : ∀ (S : Type u) (A : S → Set X), IsOpenCover A →
      ∃ T : Set S, IsSubcover A T ∧ Cardinal.mk T ≤ Cardinal.aleph0 := by
    intro S A hA
    obtain ⟨T, hT⟩ := compactSpace_iff_finite_subcover.1 hK.2 A hA.2 hA.1
    refine ⟨(T : Set S), isSubcover_iff.2 ?_, ?_⟩
    · simpa using hT
    · exact Cardinal.mk_le_aleph0_iff.2 T.finite_toSet.countable.to_subtype
  -- By 4.1.15 (iii) gives (vii) for `m = ℵ₀`: a dense set of cardinality at most `ℵ₀`.
  obtain ⟨D, hD, hDm⟩ := ((isMetrizable_tfae_card_le hM Cardinal.aleph0).out 3 7).1 hcov
  exact separable_iff.2 ⟨D, Cardinal.mk_le_aleph0_iff.1 hDm, hD⟩

end Engelking
