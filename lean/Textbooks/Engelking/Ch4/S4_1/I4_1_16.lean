import Engelking.Glossary.Ch4
import Engelking.Ch3.S3_10.I3_10_3
import Engelking.Ch4.S4_1.I4_1_15
open Set Topology
namespace Engelking

universe u

section Helpers

/-- For a metrizable space, Engelking's Lindelöf property is the countable-subcover property
(regularity is automatic). -/
private theorem isLindelofSpace_iff_of_isMetrizable {X : Type u} [TopologicalSpace X]
    (hX : IsMetrizable X) : IsLindelofSpace X ↔ HasCountableOpenSubcovers X := by
  have : TopologicalSpace.MetrizableSpace X := isMetrizable_iff_metrizableSpace.1 hX
  exact ⟨fun h => h.2, fun h => ⟨isRegularSpace_iff_t3Space.2 inferInstance, h⟩⟩

/-- The indexed subcover statement with bound `ℵ₀` is the countable-subcover property. -/
private theorem countable_subcover_iff_hasCountable {X : Type u} [TopologicalSpace X] :
    (∀ (S : Type u) (A : S → Set X), IsOpenCover A →
        ∃ T : Set S, IsSubcover A T ∧ Cardinal.mk T ≤ Cardinal.aleph0) ↔
      HasCountableOpenSubcovers X := by
  constructor
  · intro h S U hU
    obtain ⟨T, hT, hTm⟩ := h S U hU
    exact ⟨T, Set.countable_coe_iff.1 (Cardinal.mk_le_aleph0_iff.1 hTm), isSubcover_iff.1 hT⟩
  · intro h S U hU
    obtain ⟨T, hTc, hT⟩ := h U hU
    exact ⟨T, isSubcover_iff.2 hT, Cardinal.mk_le_aleph0_iff.2 (Set.countable_coe_iff.2 hTc)⟩

/-- The indexed pairwise-disjoint statement with bound `ℵ₀` is the countable-family statement
for sets of open sets. -/
private theorem countable_family_iff {X : Type u} [TopologicalSpace X] :
    (∀ (S : Type u) (A : S → Set X), (∀ s, IsOpen (A s) ∧ (A s).Nonempty) →
        Pairwise (fun s t => Disjoint (A s) (A t)) → Cardinal.mk S ≤ Cardinal.aleph0) ↔
      (∀ 𝓐 : Set (Set X), (∀ A ∈ 𝓐, IsOpen A ∧ A.Nonempty) → 𝓐.PairwiseDisjoint id →
        𝓐.Countable) := by
  constructor
  · intro h 𝓐 h𝓐 hdisj
    have hle := h 𝓐 (fun A : 𝓐 => (A : Set X)) (fun s => h𝓐 s.1 s.2)
      (fun s t hst => hdisj s.2 t.2 (fun e => hst (Subtype.ext e)))
    exact Set.countable_coe_iff.1 (Cardinal.mk_le_aleph0_iff.1 hle)
  · intro h S A hA hdisj
    have hinj : Function.Injective A := by
      intro s t hst
      by_contra hne
      obtain ⟨x, hx⟩ := (hA s).2
      have hx' : x ∈ A t := by rw [← hst]; exact hx
      exact Set.disjoint_left.1 (hdisj hne) hx hx'
    have hcount : (Set.range A).Countable := by
      refine h (Set.range A) ?_ ?_
      · rintro _ ⟨s, rfl⟩
        exact hA s
      · rintro _ ⟨s, rfl⟩ _ ⟨t, rfl⟩ hne
        have hst : s ≠ t := fun e => hne (by rw [e])
        exact hdisj hst
    have hle : Cardinal.mk S ≤ Cardinal.mk (Set.range A) :=
      Cardinal.mk_le_of_injective (f := fun s => (⟨A s, s, rfl⟩ : Set.range A))
        (fun s t hst => hinj (congrArg Subtype.val hst))
    exact hle.trans (Cardinal.mk_le_aleph0_iff.2 (Set.countable_coe_iff.2 hcount))

end Helpers

/-- Engelking 4.1.16. For a metrizable space, second countability is equivalent to the
Lindelöf property (first link of the four-way equivalence). -/
theorem secondCountable_iff_isLindelofSpace_of_isMetrizable {X : Type u} [TopologicalSpace X]
    (hX : IsMetrizable X) :
    SecondCountable X ↔ IsLindelofSpace X := by
  have h := (isMetrizable_tfae_card_le hX Cardinal.aleph0).out 1 3
  rw [isLindelofSpace_iff_of_isMetrizable hX, ← countable_subcover_iff_hasCountable]
  unfold SecondCountable
  rw [weight_le_iff]
  exact h

/-- Engelking 4.1.16. For a metrizable space, the Lindelöf property is equivalent to
separability (second link of the four-way equivalence). -/
theorem isLindelofSpace_iff_separable_of_isMetrizable {X : Type u} [TopologicalSpace X]
    (hX : IsMetrizable X) :
    IsLindelofSpace X ↔ Separable X := by
  have h := (isMetrizable_tfae_card_le hX Cardinal.aleph0).out 3 7
  rw [isLindelofSpace_iff_of_isMetrizable hX, ← countable_subcover_iff_hasCountable]
  unfold Separable
  rw [density_le_iff]
  exact h

/-- Engelking 4.1.16. For a metrizable space, separability is equivalent to the condition that
every family of pairwise disjoint non-empty open subsets is countable (third link of the
four-way equivalence). The family is taken as an unindexed set of open sets (D1). -/
theorem separable_iff_countable_pairwiseDisjoint_open_of_isMetrizable {X : Type u}
    [TopologicalSpace X] (hX : IsMetrizable X) :
    Separable X ↔
      ∀ 𝓐 : Set (Set X), (∀ A ∈ 𝓐, IsOpen A ∧ A.Nonempty) → 𝓐.PairwiseDisjoint id →
        𝓐.Countable := by
  have h := (isMetrizable_tfae_card_le hX Cardinal.aleph0).out 6 7
  unfold Separable
  rw [density_le_iff]
  exact h.symm.trans countable_family_iff

end Engelking
