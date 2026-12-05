import Engelking.Glossary.Ch3
open Set Topology
namespace Engelking

/-- Engelking 3.7.2. If `f` is a perfect mapping, then the preimage under `f` of every compact
subspace of the codomain is a compact subspace of the domain. -/
theorem isCompactSpace_preimage_of_isPerfectMapping {X Y : Type*}
    [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y} (hf : IsPerfectMapping f)
    {Z : Set Y} (hZ : IsCompactSpace Z) :
    IsCompactSpace (f ⁻¹' Z) := by
  classical
  have hZc : IsCompact Z := isCompact_iff_compactSpace.2 (isCompactSpace_iff.1 hZ).2
  -- The preimage is Hausdorff, since `X` is.
  have : T2Space X := hf.t2Space
  rw [isCompactSpace_iff]
  refine ⟨inferInstance, ?_⟩
  rw [← isCompact_iff_compactSpace]
  -- It suffices to handle an arbitrary open cover `{U i}` of `f⁻¹(Z)`.
  refine isCompact_of_finite_subcover fun {ι} U hUo hcov => ?_
  -- `UT T` is the union of the sets `U i` over a finite set `T` of indices.
  let UT : Finset ι → Set X := fun T => ⋃ i ∈ T, U i
  have hUTo : ∀ T, IsOpen (UT T) := fun T => isOpen_biUnion fun i _ => hUo i
  -- Each fiber over a point of `Z` lies in some `UT T`, by compactness of the fiber.
  have hfiber : ∀ z ∈ Z, ∃ T : Finset ι, f ⁻¹' {z} ⊆ UT T := by
    intro z hz
    have hsub : f ⁻¹' {z} ⊆ ⋃ i, U i := fun x hx =>
      hcov (show f x ∈ Z from (show f x = z from hx) ▸ hz)
    exact (hf.2.2 z).elim_finite_subcover U hUo hsub
  choose! Tf hTf using hfiber
  -- The sets `Y \ f(X \ UT T)` are open and cover `Z`.
  let V : Finset ι → Set Y := fun T => (f '' (UT T)ᶜ)ᶜ
  have hVo : ∀ T, IsOpen (V T) := by
    intro T
    exact isOpen_compl_iff.mpr (hf.2.1.2 _ (hUTo T).isClosed_compl)
  have hZcov : Z ⊆ ⋃ T, V T := by
    intro z hz
    refine mem_iUnion.mpr ⟨Tf z, ?_⟩
    rintro ⟨x, hxT, hfx⟩
    exact hxT (hTf z hz (show x ∈ f ⁻¹' {z} from hfx))
  obtain ⟨𝒯, h𝒯⟩ := hZc.elim_finite_subcover V hVo hZcov
  refine ⟨𝒯.biUnion id, ?_⟩
  intro x hx
  have hfxZ : f x ∈ Z := hx
  obtain ⟨T, hT𝒯, hfxV⟩ := mem_iUnion₂.mp (h𝒯 hfxZ)
  have hxT : x ∈ UT T := by
    by_contra hxT
    exact hfxV (mem_image_of_mem f hxT)
  obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp hxT
  exact mem_iUnion₂.mpr ⟨i, Finset.mem_biUnion.mpr ⟨T, hT𝒯, hi⟩, hxi⟩

end Engelking
