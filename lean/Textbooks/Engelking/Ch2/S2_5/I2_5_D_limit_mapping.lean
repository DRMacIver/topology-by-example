import Engelking.Glossary.Ch2
import Engelking.Ch2.S2_5.I2_5_5

open Set Topology

namespace Engelking

universe u v w t

variable {Idx : Type v} [Preorder Idx] {X : Idx → Type u} [∀ σ, TopologicalSpace (X σ)]
    {Idx' : Type t} [Preorder Idx'] {Y : Idx' → Type w} [∀ σ', TopologicalSpace (Y σ')]
    {S : InverseSystem Idx X} {T : InverseSystem Idx' Y}

/-- Engelking 2.5.D.limit-mapping. For a mapping of inverse systems `F` and a thread `x` of `S`,
the family obtained by applying each `f σ'` to the coordinate `x_{φ σ'}` is a thread of `T`. -/
theorem limitMapping_family_isThread (F : InverseSystem.Mapping S T) (x : S.Limit) :
    T.IsThread (fun σ' => F.f σ' (x.1 (F.phi σ'))) :=
  -- The thread property is proved in the glossary as `Mapping.isThread_map`.
  F.isThread_map x

/-- Engelking 2.5.D.limit-mapping. The limit mapping induced by a mapping of inverse systems sends a
thread `x` of `S` to the thread whose `σ'`-coordinate is `f σ' (x_{φ σ'})`. -/
theorem limitMapping_apply_coord (F : InverseSystem.Mapping S T) (x : S.Limit) (σ' : Idx') :
    (F.limitMap x).1 σ' = F.f σ' (x.1 (F.phi σ')) :=
  -- Unfolding the definition of the limit mapping gives this directly.
  rfl

/-- Engelking 2.5.D.limit-mapping. The limit mapping induced by a mapping of inverse systems is
continuous from `lim S` to `lim T`. -/
theorem continuous_limitMapping (F : InverseSystem.Mapping S T) :
    Continuous F.limitMap :=
  F.continuous_limitMap

/-- Engelking 2.5.D.limit-mapping (equation (6)). Composing the limit mapping with the projection
onto the `σ'`-th coordinate of `lim T` gives `f σ'` composed with the projection of `lim S` onto the
`φ σ'`-th coordinate. -/
theorem limProj_comp_limitMapping (F : InverseSystem.Mapping S T) (σ' : Idx') :
    T.limProj σ' ∘ F.limitMap = F.f σ' ∘ S.limProj (F.phi σ') :=
  F.limProj_limitMap σ'

end Engelking
