import Engelking.Glossary.Ch2
import Engelking.Ch2.S2_5.I2_5_11

open Set Topology

namespace Engelking

universe u v

/-- Engelking 2.5.12 (local helper): for a point `z` of the space at a greatest index `σ₀`, the family
`σ ↦ π^{σ₀}_σ z` is a thread. This is the thread-property of the inverse map. -/
private theorem isThread_bond_of_greatest
    {Idx : Type v} [Preorder Idx] {X : Idx → Type u} [∀ σ, TopologicalSpace (X σ)]
    (S : InverseSystem Idx X) (σ₀ : Idx) (hmax : ∀ σ : Idx, σ ≤ σ₀) (z : X σ₀) :
    S.IsThread (fun σ => S.bond σ₀ σ z) := by
  intro σ ρ h
  exact congrFun (S.bond_comp σ₀ σ ρ h (hmax σ)) z

/-- Engelking 2.5.12. If an inverse system has an index `σ₀` that is greatest in the index set,
then its limit is homeomorphic to the space at `σ₀`. -/
theorem nonempty_homeomorph_limit_of_greatest_index
    {Idx : Type v} [Preorder Idx] {X : Idx → Type u} [∀ σ, TopologicalSpace (X σ)]
    (S : InverseSystem Idx X) (σ₀ : Idx) (hmax : ∀ σ : Idx, σ ≤ σ₀) :
    Nonempty (S.Limit ≃ₜ X σ₀) := by
  refine ⟨{ toFun := fun x => x.1 σ₀
            invFun := fun z => ⟨fun σ => S.bond σ₀ σ z, isThread_bond_of_greatest S σ₀ hmax z⟩
            left_inv := ?_
            right_inv := ?_
            continuous_toFun := S.continuous_limProj σ₀
            continuous_invFun := Continuous.subtype_mk
              (continuous_pi fun σ => S.continuous_bond σ₀ σ (hmax σ))
              (fun z => isThread_bond_of_greatest S σ₀ hmax z) }⟩
  · -- a thread is recovered from its σ₀-coordinate, since it is constant along bonds
    intro x
    apply Subtype.ext
    funext σ
    show S.bond σ₀ σ (x.1 σ₀) = x.1 σ
    exact x.2 σ₀ σ (hmax σ)
  · -- the σ₀-coordinate of the constructed thread is `z`, as `π^{σ₀}_{σ₀} = id`
    intro z
    exact congrFun (S.bond_self σ₀) z

end Engelking
