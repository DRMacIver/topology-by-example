import Engelking.Glossary.Ch2

open Set Topology

namespace Engelking

universe u v

/-- Engelking 2.5.D.projection-of-limit. For an inverse system `S` of topological spaces, every projection
`π_σ : lim S → X_σ` of the limit to a coordinate space is continuous. -/
theorem forall_continuous_limProj {Idx : Type v} [Preorder Idx] {X : Idx → Type u}
    [∀ σ, TopologicalSpace (X σ)] (S : InverseSystem Idx X) :
    ∀ σ : Idx, Continuous (S.limProj σ) :=
  fun σ => InverseSystem.continuous_limProj S σ

/-- Engelking 2.5.D.projection-of-limit. For an inverse system `S` and indices `ρ ≤ σ`, the projections of
the limit satisfy `π_ρ = π^σ_ρ ∘ π_σ`, where `π^σ_ρ` is the bonding mapping. -/
theorem bond_comp_limProj_of_le {Idx : Type v} [Preorder Idx] {X : Idx → Type u}
    [∀ σ, TopologicalSpace (X σ)] (S : InverseSystem Idx X) :
    ∀ σ ρ : Idx, ρ ≤ σ → S.bond σ ρ ∘ S.limProj σ = S.limProj ρ :=
  fun _ _ h => InverseSystem.bond_comp_limProj S h

end Engelking
