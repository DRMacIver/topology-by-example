import Engelking.Glossary.Ch3
import Engelking.Ch3.S3_7.I3_7_2

open Set Topology

namespace Engelking

universe u

/-- Engelking 3.10.9. Let `f : X → Y` be a closed mapping from a Hausdorff space `X` whose fibres
are all countably compact. Then the preimage of every countable compact subspace of `Y` is
countably compact. -/
theorem isCountablyCompactSpace_preimage_of_isClosedMapping
    {X : Type u} {Y : Type u} [TopologicalSpace X] [TopologicalSpace Y] [T2Space X]
    {f : X → Y} (hf : IsClosedMapping f)
    (hfib : ∀ y : Y, IsCountablyCompactSpace ↥(f ⁻¹' {y}))
    {Z : Set Y} (hZc : Z.Countable) (hZ : IsCompactSpace ↥Z) :
    IsCountablyCompactSpace ↥(f ⁻¹' Z) := by
  classical
  -- Countability of `Z` is not needed: compactness of `Z` alone suffices below.
  have _ := hZc
  -- Mathlib form of the fibre hypothesis.
  have hfibC : ∀ y : Y, IsCountablyCompact (f ⁻¹' {y}) := fun y =>
    isCountablyCompact_iff_countablyCompactSpace.2 (isCountablyCompactSpace_iff.1 (hfib y)).2
  -- Mathlib form of the compactness of `Z`.
  have hZc : IsCompact Z := isCompact_iff_compactSpace.2 (isCompactSpace_iff.1 hZ).2
  rw [isCountablyCompactSpace_iff]
  refine ⟨inferInstance, isCountablyCompact_iff_countablyCompactSpace.1 ?_⟩
  -- It suffices to handle an arbitrary countable open cover `U` of `f⁻¹(Z)`.
  refine isCountablyCompact_iff_countable_open_cover.2 fun U hUo hcov => ?_
  -- `UT T` is the union of the sets `U i` over a finite set `T` of indices.
  let UT : Finset ℕ → Set X := fun T => ⋃ i ∈ T, U i
  have hUTo : ∀ T, IsOpen (UT T) := fun T => isOpen_biUnion fun i _ => hUo i
  -- Each fibre over a point of `Z` lies in some `UT T`, by countable compactness of the fibre.
  have hfiber : ∀ z ∈ Z, ∃ T : Finset ℕ, f ⁻¹' {z} ⊆ UT T := by
    intro z hz
    have hsub : f ⁻¹' {z} ⊆ ⋃ i, U i := fun x hx =>
      hcov (show f x ∈ Z from (show f x = z from hx) ▸ hz)
    exact (hfibC z).elim_finite_subcover hUo hsub
  choose! Tf hTf using hfiber
  -- The sets `Y \ f(X \ UT T)` are open and cover `Z`.
  let V : Finset ℕ → Set Y := fun T => (f '' (UT T)ᶜ)ᶜ
  have hVo : ∀ T, IsOpen (V T) := by
    intro T
    exact isOpen_compl_iff.mpr (hf.2 _ (hUTo T).isClosed_compl)
  have hZcov : Z ⊆ ⋃ T, V T := by
    intro z hz
    refine mem_iUnion.mpr ⟨Tf z, ?_⟩
    rintro ⟨x, hxT, hfx⟩
    exact hxT (hTf z hz (show x ∈ f ⁻¹' {z} from hfx))
  -- Compactness of `Z` gives finitely many `T`, and their union `S` works for `f⁻¹(Z)`.
  obtain ⟨𝒯, h𝒯⟩ := hZc.elim_finite_subcover V hVo hZcov
  refine ⟨𝒯.sup id, ?_⟩
  have hTS : ∀ T ∈ 𝒯, T ⊆ 𝒯.sup id := fun T hT => Finset.le_sup (f := id) hT
  intro x hx
  have hfxZ : f x ∈ Z := hx
  obtain ⟨T, hT𝒯, hfxV⟩ := mem_iUnion₂.mp (h𝒯 hfxZ)
  have hxT : x ∈ UT T := by
    by_contra hxT
    exact hfxV (mem_image_of_mem f hxT)
  obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp hxT
  exact mem_iUnion₂.mpr ⟨i, hTS T hT𝒯 hi, hxi⟩

end Engelking
