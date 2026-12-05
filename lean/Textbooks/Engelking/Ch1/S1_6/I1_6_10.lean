import Engelking.Glossary.Ch1
open Set Topology
namespace Engelking

universe u v

/-- Engelking 1.6.10. If `𝓖` is a filter-base in `X` and `f : X → Y`, then the family
`f(𝓖) = {f(A) : A ∈ 𝓖}` is again a filter-base, now in `Y`. -/
theorem isEFilterBase_image_of_isEFilterBase {X : Type u} {Y : Type v}
    [TopologicalSpace X] [TopologicalSpace Y] (f : X → Y) {G : Set (Set X)}
    (hG : IsEFilterBase G) : IsEFilterBase ((Set.image f) '' G) := by
  -- Images of the members of a filter-base form a filter-base: the inclusion
  -- `A₃ ⊆ A₁ ∩ A₂` in `X` gives `f(A₃) ⊆ f(A₁) ∩ f(A₂)` in `Y`.
  have hG' : IsFilterBaseIn univ G := hG
  show IsFilterBaseIn univ _
  refine ⟨fun _ _ => mem_univ _, ?_, ?_, ?_⟩
  · obtain ⟨A, hA⟩ := hG'.nonempty
    exact ⟨_, A, hA, rfl⟩
  · intro h
    obtain ⟨A, hA, hfA⟩ := h
    apply hG'.empty_notMem
    rw [image_eq_empty.1 hfA] at hA
    exact hA
  · rintro _ ⟨B₁, hB₁, rfl⟩ _ ⟨B₂, hB₂, rfl⟩
    obtain ⟨B₃, hB₃, hB₃s⟩ := hG'.fb B₁ hB₁ B₂ hB₂
    exact ⟨_, ⟨B₃, hB₃, rfl⟩,
      subset_inter (image_mono (hB₃s.trans inter_subset_left))
        (image_mono (hB₃s.trans inter_subset_right))⟩

/-- Engelking 1.6.10. A mapping `f : X → Y` is continuous if and only if for every filter-base
`𝓖` in `X` the image of the limit set of `𝓖` lies in the limit set of the filter-base `f(𝓖)`. -/
theorem continuous_iff_image_baseLim_subset {X : Type u} {Y : Type v}
    [TopologicalSpace X] [TopologicalSpace Y] (f : X → Y) :
    Continuous f ↔
      ∀ G : Set (Set X), IsEFilterBase G → f '' baseLim G ⊆ baseLim ((Set.image f) '' G) := by
  constructor
  · -- Continuity: preimages of neighbourhoods of `f x` are neighbourhoods of `x`.
    intro hf G _
    rintro _ ⟨x, hx, rfl⟩
    have hx' : IsBaseLimit G x := hx
    refine isBaseLimit_iff.2 fun V hV => ?_
    -- `f⁻¹(V)` is a neighbourhood of `x`, so it contains some member of `G`.
    obtain ⟨B, hB, hBs⟩ := isBaseLimit_iff.1 hx' (f ⁻¹' V) ⟨hf.isOpen_preimage V hV.1, hV.2⟩
    exact ⟨f '' B, ⟨B, hB, rfl⟩, image_subset_iff.2 hBs⟩
  · intro H
    rw [continuous_iff_continuousAt]
    intro x
    refine tendsto_nhds.2 fun V hV hfx => ?_
    -- The neighbourhood filter of `x` is a filter-base converging to `x`.
    have hG : IsEFilterBase {U | IsNbhd x U} := by
      refine ⟨fun _ _ => mem_univ _, ⟨univ, isOpen_univ, mem_univ x⟩, ?_, ?_⟩
      · intro h
        exact (show IsNbhd x ∅ from h).2
      · rintro U₁ ⟨h₁o, h₁x⟩ U₂ ⟨h₂o, h₂x⟩
        exact ⟨U₁ ∩ U₂, ⟨h₁o.inter h₂o, h₁x, h₂x⟩, subset_rfl⟩
    have hxG : IsBaseLimit {U | IsNbhd x U} x :=
      isBaseLimit_iff.2 fun U hU => ⟨U, hU, subset_rfl⟩
    have hfx' : IsBaseLimit (Set.image f '' {U | IsNbhd x U}) (f x) :=
      H _ hG ⟨x, hxG, rfl⟩
    obtain ⟨B', ⟨B, hB, rfl⟩, hsub⟩ := isBaseLimit_iff.1 hfx' V ⟨hV, hfx⟩
    have hBx : IsNbhd x B := hB
    filter_upwards [hBx.mem_nhds] with y hy using hsub (mem_image_of_mem f hy)

end Engelking
