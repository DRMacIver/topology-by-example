import Engelking.Glossary.Ch1
open Set Topology
namespace Engelking

universe u

/-- Engelking 1.6.13. For a filter `𝓕` in a space `X`, the index set `Σ` of pairs `(x, A)`
with `x ∈ A ∈ 𝓕`, ordered by reverse inclusion of the second coordinate, is directed. -/
theorem filterIndex_isDirected {X : Type u} [TopologicalSpace X] {F : Set (Set X)}
    (h : IsEFilter F) :
    IsDirected (FilterIndex F) (· ≤ ·) := by
  -- The glossary already proves directedness from the filter properties.
  exact h.filterIndex_directed

/-- Engelking 1.6.13. For a filter `𝓕` in a space `X`, the net `S(𝓕)` has as its
family of eventually-contained sets exactly `𝓕`, i.e. `𝓕(S(𝓕)) = 𝓕`. -/
theorem filterOf_ofFilter_eq {X : Type u} [TopologicalSpace X] {F : Set (Set X)}
    (h : IsEFilter F) :
    (Net.ofFilter F h).filterOf = F := by
  ext A
  constructor
  · -- If `A` contains the tail of the net from `(x, B)`, then every `z ∈ B` lies in `A`,
    -- so `B ⊆ A` and `A ∈ 𝓕` by upward closure.
    rintro ⟨⟨⟨x, B⟩, hB, hx⟩, hσ⟩
    have key : B ⊆ A := fun z hz => hσ ⟨(z, B), hB, hz⟩ (show B ⊆ B from subset_rfl)
    exact IsFilterIn.superset_mem h B hB A (mem_univ _) key
  · -- If `A ∈ 𝓕`, pick `y ∈ A`; the index `(y, A)` bounds the tail inside `A`.
    intro hA
    have hne : A.Nonempty := by
      by_contra hne
      rw [not_nonempty_iff_eq_empty] at hne
      exact IsFilterIn.empty_notMem h (hne ▸ hA)
    obtain ⟨y, hy⟩ := hne
    refine ⟨⟨(y, A), hA, hy⟩, fun σ hσ => ?_⟩
    have hsub : σ.1.2 ⊆ A := hσ
    exact hsub σ.2.2

/-- Engelking 1.6.13. For a filter `𝓕` in a space `X`, the limit set of the net `S(𝓕)`
coincides with the limit set `lim 𝓕` of the filter. -/
theorem lim_ofFilter_eq_filterLim {X : Type u} [TopologicalSpace X] {F : Set (Set X)}
    (h : IsEFilter F) :
    (Net.ofFilter F h).lim = filterLim F := by
  ext x
  constructor
  · intro hx
    have hx' : ∀ U : Set X, IsNbhd x U →
        ∃ σ₀ : FilterIndex F, ∀ σ : FilterIndex F, σ₀ ≤ σ → σ.1.1 ∈ U := hx
    show ∀ U : Set X, IsNbhd x U → U ∈ F
    intro U hU
    obtain ⟨⟨⟨y, B⟩, hB, hy⟩, hσ⟩ := hx' U hU
    -- Every point of `B` is a net value beyond `(y, B)`, so it lies in `U`.
    have hBU : B ⊆ U := fun z hz => hσ ⟨(z, B), hB, hz⟩ (show B ⊆ B from subset_rfl)
    exact IsFilterIn.superset_mem h B hB U (mem_univ _) hBU
  · intro hx
    have hx' : ∀ U : Set X, IsNbhd x U → U ∈ F := hx
    show ∀ U : Set X, IsNbhd x U → ∃ σ₀ : FilterIndex F, ∀ σ : FilterIndex F, σ₀ ≤ σ → σ.1.1 ∈ U
    intro U hU
    refine ⟨⟨(x, U), hx' U hU, hU.2⟩, fun σ hσ => ?_⟩
    have hsub : σ.1.2 ⊆ U := hσ
    exact hsub σ.2.2

end Engelking
