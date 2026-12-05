import Engelking.Glossary.Ch3
import Engelking.Ch3.S3_1.I3_1_13

open Set Topology

namespace Engelking

universe u

/-- Engelking 3.1.14. Let `O₁` be finer than `O₂` on a set `X`. If `(X, O₁)` is compact and
`(X, O₂)` is Hausdorff, then `O₁ = O₂`. So among Hausdorff topologies, compact ones are minimal.
Compactness and the Hausdorff property are the glossary's `IsCompactSpace` (which includes Hausdorff)
and `T2Space`, given with explicit topologies. -/
theorem eq_of_finer_isCompactSpace_of_t2Space {X : Type u} (O₁ O₂ : TopologicalSpace X)
    (hfin : Finer O₁ O₂) (hcompact : @IsCompactSpace X O₁) (hhaus : @T2Space X O₂) :
    O₁ = O₂ := by
  -- The identity is a continuous bijection from `(X, O₁)` onto `(X, O₂)`, hence a homeomorphism
  -- by 3.1.13.
  have hcont : @Continuous X X O₁ O₂ id := continuous_def.2 fun U hU => hfin U hU
  have hH := @isHomeomorphism_of_isCompactSpace_of_t2Space X X O₁ O₂ hcompact hhaus id hcont
    Function.injective_id Function.surjective_id
  obtain ⟨_, _, g, hl, hg⟩ := hH
  have hgid : g = id := funext fun x => hl x
  -- The inverse of the identity is continuous, so `O₂` is finer than `O₁`.
  have hback : Finer O₂ O₁ := by
    intro U hU
    have h : IsOpen[O₂] (g ⁻¹' U) := @Continuous.isOpen_preimage X X O₂ O₁ g hg U hU
    rw [hgid, Set.preimage_id] at h
    exact h
  exact le_antisymm (finer_iff_le.1 hfin) (finer_iff_le.1 hback)

end Engelking
