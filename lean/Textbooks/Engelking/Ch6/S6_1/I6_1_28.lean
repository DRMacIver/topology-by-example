import Engelking.Glossary.Ch6
import Engelking.Ch2.S2_4.I2_4_15
open Set Topology
namespace Engelking

universe u v

/-- Helper for 6.1.28 (the case of the book's proof where the target is connected): if a quotient
mapping has all fibres connected and its target is connected, then its domain is connected.
The argument: a clopen subset of the domain is a union of fibres, so its image is clopen in the
target. -/
private theorem preconnectedSpace_of_quotient_fibres {X : Type u} {Y : Type v}
    [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y} (hq : IsQuotientMap f)
    (hfib : ∀ y : Y, IsPreconnected (f ⁻¹' {y})) (hY : PreconnectedSpace Y) :
    PreconnectedSpace X := by
  rw [preconnectedSpace_iff_clopen]
  intro U hU
  -- `U` is saturated: each fibre meeting `U` is connected and clopen in `X`, so lies in `U`.
  have hsat : f ⁻¹' (f '' U) = U := by
    ext x
    constructor
    · rintro ⟨y, hy, hyx⟩
      have hyfib : y ∈ f ⁻¹' {f x} := Set.mem_preimage.2 (Set.mem_singleton_iff.2 hyx)
      have hsub := (hfib (f x)).subset_isClopen hU ⟨y, hyfib, hy⟩
      exact hsub (Set.mem_preimage.2 (Set.mem_singleton (f x)))
    · intro hx
      exact ⟨x, hx, rfl⟩
  have hopen : IsOpen (f '' U) :=
    hq.isCoinducing.isOpen_preimage.1 (by rw [hsat]; exact hU.isOpen)
  have hclosed : IsClosed (f '' U) :=
    hq.isCoinducing.isClosed_preimage.1 (by rw [hsat]; exact hU.isClosed)
  rcases (preconnectedSpace_iff_clopen.1 hY) (f '' U) ⟨hclosed, hopen⟩ with h | h
  · left
    rw [← hsat, h, Set.preimage_empty]
  · right
    rw [← hsat, h, Set.preimage_univ]

/-- Engelking 6.1.28. Let `f` be a monotone quotient mapping. If `C` is a connected subset of the
target which is closed or open, then the preimage `f ⁻¹' C` is connected. -/
theorem isPreconnected_preimage_of_isMonotoneQuotientMapping
    {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]
    {f : X → Y} (hf : IsMonotoneQuotientMapping f)
    {C : Set Y} (hC : IsPreconnected C) (hCcl : IsClosed C ∨ IsOpen C) :
    IsPreconnected (f ⁻¹' C) := by
  obtain ⟨⟨_, hfib⟩, hq⟩ := hf
  -- By 2.4.15, the restriction `f⁻¹(C) → C` is again a quotient mapping. Its fibres are fibres
  -- of `f` (viewed inside `f⁻¹(C)`), hence connected.
  have hg : IsQuotientMapping (C.restrictPreimage f) :=
    isQuotientMapping_restrictPreimage_of_isClosed_or_isOpen f hq C hCcl
  have hgq : IsQuotientMap (C.restrictPreimage f) := (isQuotientMapping_iff.1 hg).2
  have hgfib : ∀ b : ↥C, IsPreconnected ((C.restrictPreimage f) ⁻¹' {b}) := by
    intro b
    rw [← IsInducing.subtypeVal.isPreconnected_image]
    have himg : Subtype.val '' ((C.restrictPreimage f) ⁻¹' {b}) = f ⁻¹' {(b : Y)} := by
      ext x
      constructor
      · rintro ⟨⟨x', hx'⟩, hmem, rfl⟩
        have h1 : f x' = b.1 := congrArg Subtype.val (Set.mem_singleton_iff.1 hmem)
        exact Set.mem_preimage.2 (Set.mem_singleton_iff.2 h1)
      · intro hx
        have hfx : f x = b.1 := hx
        have hxC : x ∈ f ⁻¹' C := by
          rw [Set.mem_preimage, hfx]
          exact b.2
        refine ⟨⟨x, hxC⟩, ?_, rfl⟩
        exact Set.mem_preimage.2 (Set.mem_singleton_iff.2 (Subtype.ext hfx))
    rw [himg]
    exact hfib b.1
  have hYc : PreconnectedSpace ↥C := isPreconnected_iff_preconnectedSpace.1 hC
  have hX : PreconnectedSpace ↥(f ⁻¹' C) :=
    preconnectedSpace_of_quotient_fibres hgq hgfib hYc
  exact isPreconnected_iff_preconnectedSpace.2 hX

end Engelking
