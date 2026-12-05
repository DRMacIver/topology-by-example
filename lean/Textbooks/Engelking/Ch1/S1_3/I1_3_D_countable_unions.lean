import Engelking.Glossary.Ch1
open Set Topology
namespace Engelking

universe u

/-- Engelking 1.3.D.countable-unions. A countable union of `F_σ`-sets is again an `F_σ`-set.
Countable families are indexed by `ℕ`, as in the glossary's definition of `F_σ`. -/
theorem isFsigma_iUnion_of_isFsigma {X : Type u} [TopologicalSpace X] {A : ℕ → Set X}
    (hA : ∀ n, IsFsigma (A n)) : IsFsigma (⋃ n, A n) := by
  -- Write each `A n` as a countable union `⋃ k, F n k` of closed sets. The union of all `A n`
  -- is then the union over the pairs `(n, k)`, which we index by `ℕ` via `Nat.unpair`.
  have h : ∀ n, ∃ F : ℕ → Set X, (∀ k, IsClosed (F k)) ∧ A n = ⋃ k, F k := hA
  choose F hF hA' using h
  refine ⟨fun m => F m.unpair.1 m.unpair.2, fun m => hF _ _, ?_⟩
  ext x
  simp only [mem_iUnion]
  constructor
  · rintro ⟨n, hx⟩
    rw [hA' n] at hx
    obtain ⟨k, hk⟩ := mem_iUnion.1 hx
    exact ⟨Nat.pair n k, by simpa [Nat.unpair_pair] using hk⟩
  · rintro ⟨m, hm⟩
    exact ⟨m.unpair.1, by rw [hA' m.unpair.1]; exact mem_iUnion.2 ⟨m.unpair.2, hm⟩⟩

/-- Engelking 1.3.D.countable-unions. A countable intersection of `G_δ`-sets is again a
`G_δ`-set. Countable families are indexed by `ℕ`. -/
theorem isGδ_iInter_of_isGδ {X : Type u} [TopologicalSpace X] {A : ℕ → Set X}
    (hA : ∀ n, IsGδ (A n)) : IsGδ (⋂ n, A n) := by
  -- Countable intersections of `G_δ`-sets are `G_δ`: Mathlib's `IsGδ.iInter` over `ℕ`.
  exact IsGδ.iInter hA

end Engelking
