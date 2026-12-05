import Engelking.Glossary.Ch3
import Engelking.Ch3.S3_1.I3_1_1
open Set Topology
namespace Engelking

universe u

/-- Engelking 3.8.3. For a regular space `X`: `X` is a Lindelöf space if and only if every family of
closed subsets of `X` with the countable intersection property has nonempty intersection. The family is
indexed (D1), and the intersection is taken over all indices. -/
theorem isLindelofSpace_iff_closed_countable_intersection_property {X : Type u} [TopologicalSpace X]
    (hX : IsRegularSpace X) :
    IsLindelofSpace X ↔
      ∀ {S : Type u} (F : S → Set X), (∀ s, IsClosed (F s)) →
        HasCountableIntersectionProperty F → (⋂ s, F s).Nonempty := by
  constructor
  · -- If the intersection were empty, the complements would form an open cover, and a countable
    -- subcover would give a countable subfamily with empty intersection.
    rintro ⟨-, hL⟩ S F hF hCIP
    by_contra hne
    rw [Set.not_nonempty_iff_eq_empty] at hne
    have hcov : ⋃ s, (F s)ᶜ = univ := by
      rw [← compl_iInter, hne, compl_empty]
    obtain ⟨T, hTc, hT⟩ := hL (fun s => (F s)ᶜ) ⟨hcov, fun s => (hF s).isOpen_compl⟩
    obtain ⟨x, hx⟩ := hCIP.2 T hTc
    have hxU : x ∈ ⋃ s ∈ T, (F s)ᶜ := by
      rw [hT]
      trivial
    obtain ⟨s, hs, hxs⟩ := mem_iUnion₂.1 hxU
    exact hxs (mem_iInter₂.1 hx s hs)
  · -- Conversely, an open cover without countable subcover gives a closed family with the countable
    -- intersection property and empty intersection.
    intro h
    refine ⟨hX, ?_⟩
    intro S U hU
    by_contra hno
    have hSne : Nonempty S := by
      by_contra hE
      rw [not_nonempty_iff] at hE
      refine hno ⟨∅, countable_empty, ?_⟩
      have h1 : (⋃ s, U s) = ∅ := iUnion_of_empty U
      rw [hU.1] at h1
      rw [biUnion_empty]
      exact h1.symm
    have hCIP : HasCountableIntersectionProperty (fun s => (U s)ᶜ) := by
      refine ⟨hSne, fun S₀ hS₀ => ?_⟩
      by_contra hne
      rw [Set.not_nonempty_iff_eq_empty] at hne
      refine hno ⟨S₀, hS₀, ?_⟩
      ext x
      simp only [mem_iUnion, exists_prop, mem_univ, iff_true]
      by_contra hx
      push Not at hx
      have hxI : x ∈ ⋂ s ∈ S₀, (U s)ᶜ := mem_iInter₂.2 fun s hs => hx s hs
      rw [hne] at hxI
      exact hxI
    obtain ⟨x, hx⟩ := h (fun s => (U s)ᶜ) (fun s => (hU.2 s).isClosed_compl) hCIP
    have hxU : x ∈ ⋃ s, U s := by
      rw [hU.1]
      trivial
    obtain ⟨s, hs⟩ := mem_iUnion.1 hxU
    exact (mem_iInter.1 hx s) hs

end Engelking
