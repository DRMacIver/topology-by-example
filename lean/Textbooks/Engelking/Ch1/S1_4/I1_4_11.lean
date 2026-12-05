import Engelking.Glossary.Ch1
import Engelking.Ch1.S1_4.I1_4_10

open Set Topology

namespace Engelking

universe u

/-- Engelking 1.4.11. If `Y` is a continuous image of a separable space `X`, then `Y` is
separable. -/
theorem separable_of_isContinuousImage {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    (hXY : IsContinuousImage X Y) (hX : Separable X) : Separable Y := by
  -- Unpack the continuous surjection `f : X → Y`.
  obtain ⟨f, hf, hsurj⟩ := hXY
  -- By 1.4.10, `d(Y) ≤ d(X)`.
  have hdens := density_le_density_of_continuous_surjection f hf hsurj
  -- Separability means `d(·) ≤ ℵ₀`, so this bound transfers from `X` to `Y`.
  unfold Separable at hX ⊢
  exact hdens.trans hX

end Engelking
