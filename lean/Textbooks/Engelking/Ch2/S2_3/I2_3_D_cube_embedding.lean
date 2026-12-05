import Engelking.Glossary.Ch2

open Set Topology

namespace Engelking

/-- Engelking 2.3.D.cube-embedding. For `n ≤ m`, the unit `n`-cube `I^n` is embeddable in the
unit `m`-cube `I^m`. -/
theorem isEmbeddableIn_unitCube_of_le (n m : ℕ) (h : n ≤ m) :
    IsEmbeddableIn (Fin n → unitInterval) (Fin m → unitInterval) := by
  -- Pad a point of `I^n` with zeros to get a point of `I^m`. Restricting to the first `n`
  -- coordinates is a continuous left inverse, so the padding map is an embedding.
  refine ⟨fun x i => if hi : (i : ℕ) < n then x ⟨i, hi⟩ else 0, ?_⟩
  refine Function.LeftInverse.isEmbedding
    (f := fun z : Fin m → unitInterval => fun j => z (Fin.castLE h j)) ?_ ?_ ?_
  · intro x
    funext j
    simp [Fin.castLE]
  · refine continuous_pi fun j => ?_
    exact continuous_apply _
  · refine continuous_pi fun i => ?_
    split_ifs with hi
    · exact continuous_apply _
    · exact continuous_const

end Engelking
