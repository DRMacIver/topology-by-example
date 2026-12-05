import Engelking.Glossary.Ch2
import Engelking.Ch1.S1_5.I1_5_20
import Engelking.Ch2.S2_1.I2_1_4
open Set Topology
namespace Engelking

universe u v

/-- Engelking 2.1.D.hereditarily-normal-closed-mappings.
Hereditary normality is invariant under closed mappings: if `X` is hereditarily normal and
`f : X → Y` is a closed mapping onto `Y`, then `Y` is hereditarily normal. -/
theorem isHereditarilyNormal_of_isClosedMapping_surjective (X : Type u) (Y : Type v)
    [TopologicalSpace X] [TopologicalSpace Y] (f : X → Y)
    (hf : IsClosedMapping f) (hsurj : Function.Surjective f) (hX : IsHereditarilyNormal X) :
    IsHereditarilyNormal Y := by
  -- Every subspace `M` of `Y` is normal: restrict `f` to `f⁻¹(M)`. By 2.1.4 this is a closed
  -- map onto `M`, and `f⁻¹(M)` is normal because it is a subspace of `X`. Then 1.5.20 applies.
  intro M
  have hc := isClosedMapping_restrict_preimage_of_isClosedMapping hf M
  have hs : Function.Surjective (Set.MapsTo.restrict f (f ⁻¹' M) M (Set.mapsTo_preimage f M)) := by
    intro y
    obtain ⟨x, hx⟩ := hsurj y.1
    exact ⟨⟨x, by show f x ∈ M; rw [hx]; exact y.2⟩, Subtype.ext hx⟩
  exact isNormalSpace_of_isClosedMapping_surjective (f ⁻¹' M) M _ hc hs (hX (f ⁻¹' M))

end Engelking
