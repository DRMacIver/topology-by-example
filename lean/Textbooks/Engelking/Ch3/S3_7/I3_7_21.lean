import Engelking.Glossary.Ch3
open Set Topology
namespace Engelking

universe u

/-- If `f` is a perfect mapping onto `Y` (closed, with compact fibres, from a Hausdorff space), then
`Y` is Hausdorff: fibres over distinct points are disjoint compact sets, and their preimages under
the closed map `f` can be separated by open sets whose complements' images are open. -/
private theorem t2Space_of_closed_compact_fibres {X Y : Type u} [TopologicalSpace X]
    [TopologicalSpace Y] [T2Space X] {f : X → Y} (hsurj : Function.Surjective f)
    (hcl : IsClosedMap f) (hfib : ∀ y : Y, IsCompact (f ⁻¹' {y})) : T2Space Y := by
  refine ⟨fun y₁ y₂ hne => ?_⟩
  have hdisj : Disjoint (f ⁻¹' {y₁}) (f ⁻¹' {y₂}) := by
    refine Set.disjoint_left.2 fun x h₁ h₂ => hne ?_
    have e₁ : f x = y₁ := h₁
    have e₂ : f x = y₂ := h₂
    exact e₁.symm.trans e₂
  obtain ⟨A, B, hA, hB, hF₁, hF₂, hAB⟩ := SeparatedNhds.of_isCompact_isCompact (hfib y₁) (hfib y₂)
    hdisj
  refine ⟨(f '' Aᶜ)ᶜ, (f '' Bᶜ)ᶜ, (hcl _ hA.isClosed_compl).isOpen_compl,
    (hcl _ hB.isClosed_compl).isOpen_compl, ?_, ?_, ?_⟩
  · rintro ⟨x, hx, hfx⟩
    exact hx (hF₁ (show f x = y₁ from hfx))
  · rintro ⟨x, hx, hfx⟩
    exact hx (hF₂ (show f x = y₂ from hfx))
  · refine Set.disjoint_left.2 fun z hz₁ hz₂ => ?_
    obtain ⟨x, hx⟩ := hsurj z
    have hxA : x ∈ A := by
      by_contra h
      exact hz₁ ⟨x, h, hx⟩
    have hxB : x ∈ B := by
      by_contra h
      exact hz₂ ⟨x, h, hx⟩
    exact Set.disjoint_left.1 hAB hxA hxB

/-- Engelking 3.7.21. Local compactness is an invariant of perfect mappings: if `f` is a perfect
mapping of `X` onto `Y` and `X` is locally compact, then `Y` is locally compact. -/
theorem isLocallyCompactSpace_isInvariantOf_perfectMapping :
    IsInvariantOf (IsLocallyCompactSpace : SpaceProperty.{u}) perfectMappingClass := by
  intro X Y _ _ f hM hf hsurj hXl
  have hM' : IsPerfectMapping f := hM
  obtain ⟨hT2X, hcl, hfib⟩ := hM'
  have : LocallyCompactSpace X := isLocallyCompactSpace_iff_locallyCompactSpace.1 hXl
  have : T2Space Y := t2Space_of_closed_compact_fibres hsurj hcl.2 hfib
  intro y
  -- A compact fibre has an open neighbourhood `V` with compact closure.
  obtain ⟨V, hVo, hfV, -, hVc⟩ :=
    exists_open_between_and_isCompact_closure (hfib y) isOpen_univ (subset_univ _)
  -- The complement of the image of `Vᶜ` is an open neighbourhood of `y`.
  set W : Set Y := (f '' Vᶜ)ᶜ with hWdef
  have hWo : IsOpen W := (hcl.2 _ hVo.isClosed_compl).isOpen_compl
  have hyW : y ∈ W := by
    rintro ⟨x, hx, hfx⟩
    exact hx (hfV (show f x = y from hfx))
  -- Every point of `W` has a preimage in `V`, so `W` lies in the image of `closure V`.
  have hsub : W ⊆ f '' closure V := by
    intro z hz
    obtain ⟨x, hx⟩ := hsurj z
    have hxV : x ∈ V := by
      by_contra h
      exact hz ⟨x, h, hx⟩
    exact ⟨x, subset_closure hxV, hx⟩
  have hKc : IsCompact (f '' closure V) := hVc.image hf
  have hclosedW : closure W ⊆ f '' closure V :=
    closure_minimal hsub (hcl.2 _ isClosed_closure)
  have hCW : IsCompact (closure W) := hKc.of_isClosed_subset isClosed_closure hclosedW
  exact ⟨W, ⟨hWo, hyW⟩, ⟨inferInstance, isCompact_iff_compactSpace.1 hCW⟩⟩

end Engelking
