import Engelking.Glossary.Ch2

open Set Topology

namespace Engelking

/-- Engelking 2.3.9. For positive `n < m`, the subspace of Euclidean `m`-space consisting of the
points whose last `m - n` coordinates vanish is homeomorphic to Euclidean `n`-space. -/
theorem nonempty_homeomorph_subtype_lastCoordinatesZero (n m : ℕ) (hn : 0 < n) (hnm : n < m) :
    Nonempty (↥{x : Fin m → ℝ | ∀ i : Fin m, n ≤ (i : ℕ) → x i = 0} ≃ₜ (Fin n → ℝ)) := by
  -- Read off the first `n` coordinates to go from the subspace to `ℝⁿ`, and extend by zeros to
  -- go back. Both maps are coordinatewise, hence continuous. The hypothesis `0 < n` is not needed.
  have _hn0 : 0 < n := hn
  refine ⟨{
    toFun := fun x j => (x : Fin m → ℝ) (Fin.castLE hnm.le j)
    invFun := fun y => ⟨fun i => if h : (i : ℕ) < n then y ⟨i, h⟩ else 0, by
      intro i hi
      have : ¬ (i : ℕ) < n := by omega
      simp [this]⟩
    left_inv := fun x => by
      apply Subtype.ext
      funext i
      by_cases h : (i : ℕ) < n
      · simp [h, Fin.castLE]
      · have := x.2 i (by omega)
        simp only [h, dite_false]
        exact this.symm
    right_inv := fun y => by
      funext j
      simp [Fin.castLE]
    continuous_toFun := by
      refine continuous_pi fun j => ?_
      exact (continuous_apply _).comp continuous_subtype_val
    continuous_invFun := by
      refine Continuous.subtype_mk (continuous_pi fun i => ?_) _
      split_ifs with h
      · exact continuous_apply _
      · exact continuous_const }⟩

/-- Engelking 2.3.9. For positive `n < m`, Euclidean `n`-space embeds in Euclidean `m`-space.
This follows from the previous statement by composing with the inclusion of that subspace. -/
theorem isEmbeddableIn_euclidean_of_lt (n m : ℕ) (hn : 0 < n) (hnm : n < m) :
    IsEmbeddableIn (Fin n → ℝ) (Fin m → ℝ) := by
  obtain ⟨e⟩ := nonempty_homeomorph_subtype_lastCoordinatesZero n m hn hnm
  exact ⟨fun y => ((e.symm y : _) : Fin m → ℝ), Topology.IsEmbedding.subtypeVal.comp e.symm.isEmbedding⟩

end Engelking
