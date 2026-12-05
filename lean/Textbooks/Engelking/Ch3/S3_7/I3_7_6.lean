import Engelking.Glossary.Ch3
import Engelking.Ch2.S2_1.I2_1_4
open Set Topology
namespace Engelking

/-- Engelking 3.7.6. If `f` is a perfect mapping, then for every closed set `A` of the domain, the
restriction of `f` to `A`, regarded as a map `A → Y`, is a perfect mapping. -/
theorem isPerfectMapping_restrict_of_isClosed {X Y : Type*}
    [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y} (hf : IsPerfectMapping f)
    {A : Set X} (hA : IsClosed A) :
    IsPerfectMapping (A.domRestrict f : A → Y) := by
  -- The domain `A` is Hausdorff as a subspace of the Hausdorff space `X`.
  have : T2Space X := hf.t2Space
  -- Closed subsets of `A` are traces of closed subsets of `X`; the map sends them to
  -- images of closed sets under the closed mapping `f`.
  have hcl : ∀ C : Set A, IsClosed C → IsClosed ((A.domRestrict f) '' C) := by
    intro C hC
    have h1 : IsClosed (Subtype.val '' C) := hA.isClosedEmbedding_subtypeVal.isClosedMap C hC
    have h2 : IsClosed (f '' (Subtype.val '' C)) := hf.2.1.2 _ h1
    rw [Set.image_image] at h2
    exact h2
  refine ⟨inferInstance, ⟨?_, hcl⟩, fun y => ?_⟩
  · -- Continuity: composition of the inclusion of `A` with `f`.
    exact hf.2.1.1.comp continuous_subtype_val
  · -- Fibres are closed subsets of the compact fibres of `f`, hence compact.
    exact hA.isClosedEmbedding_subtypeVal.isProperMap.isCompact_preimage (hf.2.2 y)

/-- Engelking 3.7.6. If `f` is a perfect mapping, then for every subset `B` of the codomain, the
restriction of `f` to the preimage `f⁻¹(B)`, regarded as a map `f⁻¹(B) → B`, is a perfect mapping. -/
theorem isPerfectMapping_mapsTo_restrict_preimage {X Y : Type*}
    [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y} (hf : IsPerfectMapping f)
    (B : Set Y) :
    IsPerfectMapping (Set.MapsTo.restrict f (f ⁻¹' B) B (fun _ hx => hx)) := by
  -- The domain `f⁻¹(B)` is Hausdorff as a subspace of the Hausdorff space `X`.
  have : T2Space X := hf.t2Space
  -- Closedness of the restriction is the statement of Proposition 2.1.4.
  refine ⟨inferInstance, isClosedMapping_restrict_preimage_of_isClosedMapping hf.2.1 B, fun y => ?_⟩
  -- Each fibre over `y ∈ B` is the trace on `f⁻¹(B)` of the compact fibre `f⁻¹{y}`,
  -- which lies inside `f⁻¹(B)`, so it is compact.
  have hK : IsCompact (f ⁻¹' {y.1}) := hf.2.2 y.1
  have hsub : f ⁻¹' {y.1} ⊆ f ⁻¹' B := fun x hx => by
    have hfx : f x = y.1 := hx
    show f x ∈ B
    rw [hfx]
    exact y.2
  have hfib : (Set.MapsTo.restrict f (f ⁻¹' B) B (fun _ hx => hx)) ⁻¹' {y}
      = Subtype.val ⁻¹' (f ⁻¹' {y.1}) := by
    ext x
    exact ⟨fun h => congrArg Subtype.val h, fun h => Subtype.ext h⟩
  rw [hfib]
  refine (Topology.IsEmbedding.subtypeVal.isCompact_iff).2 ?_
  rw [Subtype.image_preimage_coe, inter_eq_right.2 hsub]
  exact hK

end Engelking
