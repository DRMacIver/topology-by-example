import Engelking.Glossary.Ch1

open Set Topology

namespace Engelking

universe u

/-- Engelking 1.5.D.discrete-and-A-normal. Every discrete space (in particular each `D(𝔪)`) is
a normal space. -/
theorem isNormalSpace_of_discreteTopology (X : Type u) [TopologicalSpace X]
    [DiscreteTopology X] : IsNormalSpace X := by
  -- Every set is open and closed, so any two disjoint closed sets are already disjoint open sets.
  refine ⟨⟨fun x => isClosed_discrete _⟩, fun A B _ _ hAB => ?_⟩
  exact ⟨A, B, isOpen_discrete A, isOpen_discrete B, subset_rfl, subset_rfl, hAB⟩

/-- Engelking 1.5.D.discrete-and-A-normal. For an infinite set `X` with a distinguished point `x₀`,
the space carrying the topology `cofiniteAtPoint x₀` (the space `A(𝔪)` of 1.1.8, with `𝔪` the
cardinality of `X`) is a normal space. -/
theorem isNormalSpace_cofiniteAtPoint (X : Type u) [Infinite X] (x₀ : X) :
    @IsNormalSpace X (cofiniteAtPoint x₀) := by
  let _ : TopologicalSpace X := cofiniteAtPoint x₀
  -- A set is closed iff its complement is open, iff it contains `x₀` or is finite.
  have hclosed : ∀ F : Set X, IsClosed F ↔ x₀ ∈ F ∨ F.Finite := by
    intro F
    rw [← isOpen_compl_iff, isOpen_cofiniteAtPoint_iff]
    simp
  -- Singletons are finite, hence closed.
  have hT1 : T1Space X :=
    ⟨fun x => (hclosed {x}).2 (Or.inr (finite_singleton x))⟩
  refine ⟨hT1, fun A B hA hB hAB => ?_⟩
  have hdis : Disjoint A B := disjoint_iff_inter_eq_empty.2 hAB
  rcases (hclosed A).1 hA with ha | haFin
  · -- `x₀ ∈ A`, so `x₀ ∉ B` and `B` is finite.
    have hx0B : x₀ ∉ B := Set.disjoint_left.1 hdis ha
    have hBfin : B.Finite := ((hclosed B).1 hB).resolve_left hx0B
    refine ⟨Bᶜ, B, ?_, ?_, fun a ha' hb => Set.disjoint_left.1 hdis ha' hb, subset_rfl,
      compl_inter_self B⟩
    · exact (isOpen_cofiniteAtPoint_iff x₀ _).2 (Or.inr (by rw [compl_compl]; exact hBfin))
    · exact (isOpen_cofiniteAtPoint_iff x₀ _).2 (Or.inl hx0B)
  · -- `A` is finite, so `A` is open or `x₀ ∉ A`; in either case `Aᶜ` is open.
    by_cases hx0A : x₀ ∈ A
    · -- Same as above with the roles of the two cases in mind: `x₀ ∈ A`.
      have hx0B : x₀ ∉ B := Set.disjoint_left.1 hdis hx0A
      have hBfin : B.Finite := ((hclosed B).1 hB).resolve_left hx0B
      refine ⟨Bᶜ, B, ?_, ?_, fun a ha' hb => Set.disjoint_left.1 hdis ha' hb, subset_rfl,
        compl_inter_self B⟩
      · exact (isOpen_cofiniteAtPoint_iff x₀ _).2 (Or.inr (by rw [compl_compl]; exact hBfin))
      · exact (isOpen_cofiniteAtPoint_iff x₀ _).2 (Or.inl hx0B)
    · refine ⟨A, Aᶜ, ?_, ?_, subset_rfl, fun b hb hbA => Set.disjoint_left.1 hdis hbA hb,
        inter_compl_self A⟩
      · exact (isOpen_cofiniteAtPoint_iff x₀ _).2 (Or.inl hx0A)
      · exact (isOpen_cofiniteAtPoint_iff x₀ _).2 (Or.inr (by rw [compl_compl]; exact haFin))

end Engelking
