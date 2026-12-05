import Engelking.Glossary.Ch6
import Engelking.Ch2.S2_1.I2_1_4
import Engelking.Ch6.S6_1.I6_1_28
open Set Topology
namespace Engelking

universe u v

/-- Engelking 6.1.29. A monotone surjection that is either a closed or an open mapping pulls back every
connected subset of the target to a connected subset of the source. -/
theorem isPreconnected_preimage_of_isMonotoneMapping_surjective_closed_or_open
    {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]
    {f : X → Y} (hf : IsMonotoneMapping f) (hsurj : Function.Surjective f)
    (hcl : IsClosedMapping f ∨ IsOpenMapping f)
    {C : Set Y} (hC : IsPreconnected C) :
    IsPreconnected (f ⁻¹' C) := by
  -- Following the book: restrict `f` to `f⁻¹(C) → C`. This restriction is again closed or open
  -- (2.1.4), monotone and onto, hence a monotone quotient mapping. Its target `C` is connected,
  -- so 6.1.28 with the whole target gives connectedness of its domain `f⁻¹(C)`.
  obtain ⟨hcont, hfib⟩ := hf
  set g : f ⁻¹' C → C := Set.MapsTo.restrict f (f ⁻¹' C) C (Set.mapsTo_preimage f C)
  -- The restriction is closed or open, and continuous.
  have hgcl : IsClosedMapping g ∨ IsOpenMapping g := by
    rcases hcl with h | h
    · exact Or.inl (isClosedMapping_restrict_preimage_of_isClosedMapping h C)
    · exact Or.inr (isOpenMapping_restrict_preimage_of_isOpenMapping h C)
  have hgcont : Continuous g := by
    rcases hgcl with h | h <;> exact h.1
  -- Surjectivity of the restriction.
  have hgsurj : Function.Surjective g := by
    intro b
    obtain ⟨x, hfx⟩ := hsurj (b : Y)
    have hxC : x ∈ f ⁻¹' C := by
      rw [Set.mem_preimage, hfx]
      exact b.2
    exact ⟨⟨x, hxC⟩, Subtype.ext hfx⟩
  -- The restriction is a quotient mapping.
  have hgq : IsQuotientMap g := by
    rcases hgcl with h | h
    · exact IsClosedMap.isQuotientMap h.2 hgcont hgsurj
    · exact IsOpenMap.isQuotientMap h.2 hgcont hgsurj
  -- Its fibres are fibres of `f`, hence connected.
  have hgfib : ∀ b : ↥C, IsPreconnected (g ⁻¹' {b}) := by
    intro b
    rw [← IsInducing.subtypeVal.isPreconnected_image]
    have himg : Subtype.val '' (g ⁻¹' {b}) = f ⁻¹' {(b : Y)} := by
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
  have hgmq : IsMonotoneQuotientMapping g :=
    ⟨⟨hgcont, hgfib⟩, isQuotientMapping_iff.2 ⟨hgcont, hgq⟩⟩
  -- The target `C` is connected, so `univ` is a connected subset of it.
  have hYc : PreconnectedSpace ↥C := isPreconnected_iff_preconnectedSpace.1 hC
  have hu : IsPreconnected (univ : Set ↥C) := isPreconnected_univ
  have hpre : IsPreconnected (g ⁻¹' (univ : Set ↥C)) :=
    isPreconnected_preimage_of_isMonotoneQuotientMapping hgmq hu (Or.inl isClosed_univ)
  rw [Set.preimage_univ] at hpre
  have hX : PreconnectedSpace ↥(f ⁻¹' C) := preconnectedSpace_iff_univ.2 hpre
  exact isPreconnected_iff_preconnectedSpace.2 hX

end Engelking
