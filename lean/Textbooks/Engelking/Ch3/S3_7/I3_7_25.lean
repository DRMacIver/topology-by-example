import Engelking.Glossary.Ch3
import Engelking.Ch3.S3_3.I3_3_23
import Engelking.Ch3.S3_3.I3_3_D_kX_properties
import Engelking.Ch3.S3_7.I3_7_2
import Engelking.Ch3.S3_7.I3_7_5
import Engelking.Ch3.S3_7.I3_7_18
open Set Topology
namespace Engelking

universe u

/-- Engelking 3.7.25. The property of being a k-space is inherited along perfect mappings, from
the target back to the domain: if a perfect mapping `f : X → Y` is onto a k-space `Y`, then `X` is a
k-space. The domain is Hausdorff, as part of `IsPerfectMapping`. Both spaces live in one universe
(D6). -/
theorem isKSpace_of_isPerfectMapping_surjective
    {X : Type u} [TopologicalSpace X] {Y : Type u} [TopologicalSpace Y]
    {f : X → Y} (hf : IsPerfectMapping f) (hsurj : Function.Surjective f) (hY : IsKSpace Y) :
    IsKSpace X := by
  -- Surjectivity is not needed for the argument below; it is only part of the statement.
  have _ := hsurj
  have : T2Space X := hf.t2Space
  have : T2Space Y := hY.1
  have hfc : Continuous f := hf.continuous
  -- Step 1: the composite `f ∘ κ_X : kX → Y` (with `κ_X` the identity `kX → X`) is perfect.
  -- It is continuous, its domain is Hausdorff and `Y` is a k-space, so by 3.7.18 it suffices
  -- that preimages of compact sets are compact.
  have hcompact : ∀ Z : Set Y, IsCompact Z → IsCompact ((f ∘ KX.toX) ⁻¹' Z) := by
    intro Z hZ
    have hZs : IsCompactSpace ↥Z :=
      isCompactSpace_iff.2 ⟨inferInstance, isCompact_iff_compactSpace.1 hZ⟩
    -- The preimage in `X` is compact by 3.7.2.
    have hpre : IsCompactSpace ↥(f ⁻¹' Z) := isCompactSpace_preimage_of_isPerfectMapping hf hZs
    have hK : IsCompact (f ⁻¹' Z) := isCompact_iff_compactSpace.2 (isCompactSpace_iff.1 hpre).2
    -- A compact subset of `X` is compact in `kX`, since the two topologies agree on it.
    have hS : ((f ∘ KX.toX) ⁻¹' Z : Set (KX X)) = KX.mk '' (f ⁻¹' Z) := by
      ext y
      exact ⟨fun h => ⟨KX.toX y, h, rfl⟩, fun ⟨x, hx, hxy⟩ => by subst hxy; exact hx⟩
    rw [hS]
    exact isCompact_iff_compactSpace.2 (isCompactSpace_iff.1 (KX.isCompactSpace_mk_image hpre)).2
  have hg : IsPerfectMapping (f ∘ KX.toX) :=
    isPerfectMapping_of_isCompact_preimage (hfc.comp KX.continuous_toX) KX.t2Space hY hcompact
  -- Step 2: since `f ∘ κ_X` is perfect, so is `κ_X` (Proposition 3.7.5).
  have hκ : IsPerfectMapping (KX.toX : KX X → X) :=
    isPerfectMapping_of_comp_isPerfectMapping KX.continuous_toX hfc hg
  -- Step 3: `κ_X` is a closed continuous surjection, hence a quotient mapping. Composing with
  -- the quotient from `kX` (a k-space) shows that `X` is a k-space.
  have hcl : IsClosedMap (KX.toX : KX X → X) := (isClosedMapping_iff.1 hκ.2.1).2
  have hq : IsQuotientMapping (KX.toX : KX X → X) :=
    isQuotientMapping_iff.2 ⟨KX.continuous_toX, hcl.isQuotientMap KX.continuous_toX fun x => ⟨x, rfl⟩⟩
  exact isKSpace_of_quotient_image_of_isKSpace KX.isKSpace KX.toX hq

end Engelking
