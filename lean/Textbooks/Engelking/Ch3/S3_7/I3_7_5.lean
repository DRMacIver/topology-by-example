import Engelking.Glossary.Ch3
import Engelking.Ch2.S2_1.I2_1_3
import Engelking.Ch3.S3_7.I3_7_4
open Set Topology
namespace Engelking

/-- Fibres of `g` restricted to `f(X)` are compact: the fibre over `z` is the image under `f` of
the compact fibre of `g ∘ f` over `z`, viewed inside the subspace `f(X)`. -/
private theorem isCompact_fiber_restrict_range {X Y Z : Type*}
    [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z]
    {f : X → Y} {g : Y → Z} (hf : Continuous f) (h : IsPerfectMapping (g ∘ f)) (z : Z) :
    IsCompact ((g ∘ Subtype.val : Set.range f → Z) ⁻¹' {z}) := by
  have hK' : IsCompact (f '' ((g ∘ f) ⁻¹' {z})) := (h.2.2 z).image hf
  have hset : ((g ∘ Subtype.val : Set.range f → Z) ⁻¹' {z})
      = Subtype.val ⁻¹' (f '' ((g ∘ f) ⁻¹' {z})) := by
    ext w
    constructor
    · intro hw
      have hgw : g w.1 = z := hw
      obtain ⟨x, hx⟩ := w.2
      refine ⟨x, ?_, hx⟩
      show g (f x) = z
      rw [hx]
      exact hgw
    · rintro ⟨x, hx, hfx⟩
      show g w.1 = z
      rw [← hfx]
      exact hx
  rw [hset, Topology.IsInducing.subtypeVal.isCompact_iff, Subtype.image_preimage_coe,
    Set.inter_eq_right.mpr (Set.image_subset_range _ _)]
  exact hK'

/-- Engelking 3.7.5. Let `f : X → Y` and `g : Y → Z` be continuous, with `Y` Hausdorff. If the
composition `g ∘ f` is perfect, then the restriction of `g` to the image `f(X)` (as a map from the
subspace `f(X)`) is perfect. -/
theorem isPerfectMapping_restrict_range_of_comp_isPerfectMapping {X Y Z : Type*}
    [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z] [T2Space Y]
    {f : X → Y} {g : Y → Z} (hf : Continuous f) (hg : Continuous g)
    (h : IsPerfectMapping (g ∘ f)) :
    IsPerfectMapping (g ∘ Subtype.val : Set.range f → Z) := by
  refine ⟨inferInstance, isClosedMapping_domRestrict_range_of_comp hf hg h.2.1, ?_⟩
  intro z
  exact isCompact_fiber_restrict_range hf h z

/-- Engelking 3.7.5. Let `f : X → Y` and `g : Y → Z` be continuous, with `Y` Hausdorff. If the
composition `g ∘ f` is perfect, then `f` itself is perfect. -/
theorem isPerfectMapping_of_comp_isPerfectMapping {X Y Z : Type*}
    [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z] [T2Space Y]
    {f : X → Y} {g : Y → Z} (hf : Continuous f) (hg : Continuous g)
    (h : IsPerfectMapping (g ∘ f)) :
    IsPerfectMapping f := by
  refine ⟨h.1, ⟨hf, ?_⟩, ?_⟩
  · -- Closedness of `f`: a closed set `F` has image closed in `Y`.
    intro F hF
    rw [← closure_subset_iff_isClosed]
    intro y hy
    -- The compact fibre of `g ∘ f` over `g y`, intersected with `F`.
    have hLc : IsCompact (F ∩ (g ∘ f) ⁻¹' {g y}) := (h.2.2 (g y)).inter_left hF
    have key : y ∈ f '' (F ∩ (g ∘ f) ⁻¹' {g y}) := by
      by_contra hyL
      obtain ⟨V, U, hV, hU, hLV, hyU, hd⟩ :=
        (hLc.image hf).separation_of_notMem hyL
      -- The closed set of points of `F` whose images avoid `V`.
      have hM : IsClosed (F ∩ f ⁻¹' Vᶜ) := hF.inter (hV.isClosed_compl.preimage hf)
      have hzcl : g y ∈ closure ((g ∘ f) '' (F ∩ f ⁻¹' Vᶜ)) := by
        rw [mem_closure_iff]
        intro N hN hzN
        obtain ⟨w, ⟨hwU, hwN⟩, x, hxF, rfl⟩ :=
          mem_closure_iff.1 hy (U ∩ g ⁻¹' N) (hU.inter (hN.preimage hg)) ⟨hyU, hzN⟩
        refine ⟨g (f x), hwN, x, ⟨hxF, ?_⟩, rfl⟩
        exact fun hfxV => Set.disjoint_left.1 hd hfxV hwU
      have hcl := (h.2.1.2 _ hM).closure_eq
      rw [hcl] at hzcl
      obtain ⟨x, hxM, hgfx⟩ := hzcl
      have hxK : x ∈ F ∩ (g ∘ f) ⁻¹' {g y} := ⟨hxM.1, hgfx⟩
      exact hxM.2 (hLV ⟨x, hxK, rfl⟩)
    exact Set.image_mono Set.inter_subset_left key
  · -- Fibres of `f`: closed subsets of compact fibres of `g ∘ f`.
    intro y
    have hcl : IsClosed (f ⁻¹' {y}) := isClosed_singleton.preimage hf
    refine IsCompact.of_isClosed_subset (h.2.2 (g y)) hcl ?_
    intro x hx
    have hfx : f x = y := hx
    show g (f x) = g y
    rw [hfx]

end Engelking
