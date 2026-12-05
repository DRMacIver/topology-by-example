import Engelking.Glossary.Ch3

open Set Topology

namespace Engelking

universe u v

/-- Engelking 3.1.1. A Hausdorff space is compact exactly when every indexed family of closed
sets with the finite intersection property has nonempty intersection. -/
theorem isCompactSpace_iff_closed_fip_iInter_nonempty {X : Type u} [TopologicalSpace X] [T2Space X] :
    IsCompactSpace X ↔ ∀ {S : Type u} (F : S → Set X), (∀ s, IsClosed (F s)) →
      FiniteIntersectionProperty F → (⋂ s, F s).Nonempty := by
  classical
  unfold IsCompactSpace
  constructor
  · -- Compact to FIP: if the intersection were empty, the complements would cover `X`,
    -- a finite subcover would make some finite intersection empty, contradicting the FIP.
    intro h S F hF hfip
    obtain ⟨-, hC⟩ := h
    obtain ⟨⟨s0⟩, hfip'⟩ := hfip
    by_contra hne
    rw [Set.not_nonempty_iff_eq_empty] at hne
    have hcov : univ ⊆ ⋃ s, (F s)ᶜ := by
      intro x _
      have hx : ¬ ∀ s, x ∈ F s := fun h' => by
        have hmem : x ∈ ⋂ s, F s := mem_iInter.2 h'
        simp [hne] at hmem
      simpa using hx
    obtain ⟨t, ht⟩ := isCompact_univ.elim_finite_subcover (fun s => (F s)ᶜ)
      (fun s => (hF s).isOpen_compl) hcov
    obtain ⟨x, hx⟩ := hfip' (insert s0 t) (Finset.insert_nonempty _ _)
    obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.1 (ht (mem_univ x))
    exact hxi (mem_iInter₂.1 hx i (Finset.mem_insert_of_mem hi))
  · -- FIP to compact: given an open cover with no finite subcover, the complements form a
    -- family of closed sets with the FIP and empty intersection, a contradiction.
    intro h
    refine ⟨inferInstance, ⟨?_⟩⟩
    refine isCompact_of_finite_subcover fun U hU hcov => ?_
    by_contra hne
    simp only [not_exists] at hne
    have hfip : FiniteIntersectionProperty (fun i => (U i)ᶜ) := by
      refine ⟨?_, fun T _ => ?_⟩
      · obtain ⟨x, -, -⟩ := Set.not_subset.1 (hne ∅)
        obtain ⟨i, -⟩ := mem_iUnion.1 (hcov (mem_univ x))
        exact ⟨i⟩
      · by_contra hne'
        apply hne T
        intro x _
        by_contra hxn
        apply hne'
        have key : ∀ i ∈ T, x ∉ U i := fun i hi hUi => hxn (mem_iUnion₂.2 ⟨i, hi, hUi⟩)
        exact ⟨x, mem_iInter₂.2 fun i hi => key i hi⟩
    obtain ⟨x, hx⟩ := h (fun i => (U i)ᶜ) (fun i => (hU i).isClosed_compl) hfip
    obtain ⟨i, hi⟩ := mem_iUnion.1 (hcov (mem_univ x))
    exact mem_iInter.1 hx i hi

end Engelking
