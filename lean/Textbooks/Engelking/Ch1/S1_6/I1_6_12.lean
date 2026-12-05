import Engelking.Glossary.Ch1
open Set Topology
namespace Engelking

universe u v w

/-- Engelking 1.6.12. For a net `S` in a topological space `X`, the family `𝓕(S)` of sets that
eventually contain every point of the net is a filter in `X`. -/
theorem Net.isEFilter_filterOf {X : Type u} [TopologicalSpace X] (S : Net.{u, v} X) :
    IsEFilter S.filterOf := by
  -- Members of `𝓕(S)` are the sets eventually containing the net. `univ` is one, the
  -- empty set is not, and two members are intersected using a common upper bound
  -- of the two tails (the index set is directed). Supersets are trivially members.
  have key : ∀ A : Set X, A ∈ S.filterOf ↔ ∃ σ₀ : S.Idx, ∀ σ : S.Idx, σ₀ ≤ σ → S.pt σ ∈ A :=
    fun A => Iff.rfl
  refine ⟨fun _ _ => mem_univ _, ⟨univ, (key univ).2 ⟨Classical.arbitrary S.Idx, fun _ _ => mem_univ _⟩⟩, ?_, ?_, ?_⟩
  · intro hempty
    obtain ⟨σ₀, h⟩ := (key ∅).1 hempty
    exact (notMem_empty _ (h σ₀ le_rfl))
  · intro A₁ hA₁ A₂ hA₂
    obtain ⟨σ₁, h₁⟩ := (key A₁).1 hA₁
    obtain ⟨σ₂, h₂⟩ := (key A₂).1 hA₂
    obtain ⟨σ₃, h13, h23⟩ := exists_ge_ge σ₁ σ₂
    exact (key _).2 ⟨σ₃, fun σ hσ => ⟨h₁ σ (h13.trans hσ), h₂ σ (h23.trans hσ)⟩⟩
  · intro A hA A₁ _ hsub
    obtain ⟨σ₀, h⟩ := (key A).1 hA
    exact (key A₁).2 ⟨σ₀, fun σ hσ => hsub (h σ hσ)⟩

/-- Engelking 1.6.12. For a net `S` in a topological space `X`, the limits of the filter `𝓕(S)`
are exactly the limits of the net `S`. -/
theorem Net.filterLim_filterOf {X : Type u} [TopologicalSpace X] (S : Net.{u, v} X) :
    filterLim S.filterOf = S.lim := by
  -- Both sides unfold to "every neighbourhood of `x` is eventually hit by the net".
  ext x
  exact Iff.rfl

/-- Engelking 1.6.12. If a net `S'` is finer than a net `S` in a topological space `X`, then
the filter `𝓕(S')` is finer than the filter `𝓕(S)`, i.e. `𝓕(S)` is contained in `𝓕(S')`. -/
theorem Net.isFinerFilter_filterOf_of_isFiner {X : Type u} [TopologicalSpace X]
    (S : Net.{u, v} X) (S' : Net.{u, w} X) (h : S'.IsFiner S) :
    IsFinerFilter S'.filterOf S.filterOf := by
  -- Take `σ₀'` from (FN1) applied to the tail index `σ₀` of `A` in `S`. For `σ' ≥ σ₀'`,
  -- `φ σ' ≥ σ₀`, so `x_{φ σ'} ∈ A` and by (FN2) `x_{σ'} = x_{φ σ'} ∈ A`.
  obtain ⟨φ, hFN1, hFN2⟩ := h
  intro A hA
  change ∃ σ₀ : S.Idx, ∀ σ : S.Idx, σ₀ ≤ σ → S.pt σ ∈ A at hA
  change ∃ τ₀ : S'.Idx, ∀ τ : S'.Idx, τ₀ ≤ τ → S'.pt τ ∈ A
  obtain ⟨σ₀, hσ⟩ := hA
  obtain ⟨τ₀, hτ⟩ := hFN1 σ₀
  refine ⟨τ₀, fun τ hτ' => ?_⟩
  have h1 : S.pt (φ τ) ∈ A := hσ (φ τ) (hτ τ hτ')
  rwa [hFN2 τ] at h1

end Engelking
