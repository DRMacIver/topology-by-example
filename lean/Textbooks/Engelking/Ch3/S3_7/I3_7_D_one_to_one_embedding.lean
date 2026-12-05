import Engelking.Glossary.Ch3
open Set Topology
namespace Engelking

/-- Engelking 3.7.D.one-to-one-embedding. For an injective map `f` defined on a Hausdorff space,
being perfect is equivalent to being a homeomorphic embedding with closed range. -/
theorem isPerfectMapping_iff_isEmbedding_and_isClosed_range {X Y : Type*}
    [TopologicalSpace X] [TopologicalSpace Y] [T2Space X] {f : X → Y}
    (hf : Function.Injective f) :
    IsPerfectMapping f ↔ Topology.IsEmbedding f ∧ IsClosed (Set.range f) := by
  -- With a Hausdorff domain, perfectness is the same as properness.
  have key : IsPerfectMapping f ↔ IsProperMap f := by
    rw [isPerfectMapping_iff_isProperMap]
    exact ⟨fun h => h.2, fun h => ⟨inferInstance, h⟩⟩
  rw [key]
  constructor
  · intro hp
    -- An injective continuous closed map is a closed embedding.
    have hce : Topology.IsClosedEmbedding f :=
      Topology.IsClosedEmbedding.of_continuous_injective_isClosedMap hp.continuous hf hp.isClosedMap
    exact ⟨hce.isEmbedding, hce.isClosed_range⟩
  · rintro ⟨hemb, hcl⟩
    -- A closed embedding is proper.
    exact (⟨hemb, hcl⟩ : Topology.IsClosedEmbedding f).isProperMap

/-- Engelking 3.7.D.one-to-one-embedding. For a subspace `M` of a Hausdorff space `X`, the inclusion
`i_M : M → X` is a perfect mapping exactly when `M` is Hausdorff and `M` is closed in `X`
(`closure M = M`). -/
theorem isPerfectMapping_subtypeVal_iff {X : Type*} [TopologicalSpace X] [T2Space X] (M : Set X) :
    IsPerfectMapping (Subtype.val : M → X) ↔ T2Space M ∧ closure M = M := by
  rw [isPerfectMapping_iff_isProperMap, closure_eq_iff_isClosed]
  refine and_congr_right fun _ => ⟨fun hP => ?_, fun hC => hC.isProperMap_subtypeVal⟩
  -- The range of the inclusion is `M`, and proper maps have closed range.
  have hr := hP.isClosed_range
  rwa [Subtype.range_coe] at hr

end Engelking
