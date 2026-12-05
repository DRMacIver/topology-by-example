import Engelking.Glossary.Ch3
import Engelking.Ch3.S3_3.I3_3_1
import Engelking.Ch3.S3_3.I3_3_17
open Set Topology
namespace Engelking

universe u

/-- A locally compact space is Hausdorff. This is the Hausdorff part of the book's Tychonoff
theorem (3.3.1), read off from the `T₁` and completely regular parts. -/
private theorem t2Space_of_lc_27 {X : Type u} [TopologicalSpace X]
    (h : IsLocallyCompactSpace X) : T2Space X := by
  obtain ⟨h1, h2⟩ := isTychonoff_iff.1 (isTychonoff_of_isLocallyCompactSpace h)
  have := h1
  have := h2
  infer_instance

/-- The product of two locally compact spaces is locally compact: a product of neighbourhoods
with compact closures has compact closure, since the closure of a product is the product of the
closures. -/
private theorem isLocallyCompactSpace_prod_27 {X : Type u} [TopologicalSpace X]
    {Z : Type u} [TopologicalSpace Z] (hX : IsLocallyCompactSpace X)
    (hZ : IsLocallyCompactSpace Z) : IsLocallyCompactSpace (X × Z) := by
  rintro ⟨x, z⟩
  obtain ⟨U, ⟨hUo, hxU⟩, hc⟩ := hX x
  obtain ⟨V, ⟨hVo, hzV⟩, hd⟩ := hZ z
  have : T2Space X := t2Space_of_lc_27 hX
  have : T2Space Z := t2Space_of_lc_27 hZ
  have hcU : IsCompact (closure U) := isCompact_iff_compactSpace.2 (isCompactSpace_iff.1 hc).2
  have hdV : IsCompact (closure V) := isCompact_iff_compactSpace.2 (isCompactSpace_iff.1 hd).2
  refine ⟨U ×ˢ V, ⟨hUo.prod hVo, ⟨hxU, hzV⟩⟩, ?_⟩
  rw [closure_prod_eq]
  exact isCompactSpace_iff.2 ⟨inferInstance, isCompact_iff_compactSpace.1 (hcU.prod hdV)⟩

/-- Engelking 3.3.27. The Cartesian product of a locally compact space and a k-space is a k-space.
Write the k-space `Y` as the image of a locally compact `Z` under a quotient map `g`. By 3.3.17
the map `id × g : X × Z → X × Y` is a quotient map, and `X × Z` is locally compact. The Hausdorff
clause for `X × Y` follows from the Hausdorff property of `X` (3.3.1) and of `Y`. -/
theorem isKSpace_prod_of_isLocallyCompactSpace_isKSpace {X Y : Type u} [TopologicalSpace X]
    [TopologicalSpace Y] (hX : IsLocallyCompactSpace X) (hY : IsKSpace Y) :
    IsKSpace (X × Y) := by
  obtain ⟨hT2Y, Z, tZ, g, hZlc, hg⟩ := hY
  have : T2Space X := t2Space_of_lc_27 hX
  have : T2Space Y := hT2Y
  exact ⟨inferInstance, X × Z, inferInstance, Prod.map (id : X → X) g,
    isLocallyCompactSpace_prod_27 hX hZlc,
    isQuotientMapping_prodMap_id_of_isLocallyCompactSpace hX hg⟩

end Engelking
