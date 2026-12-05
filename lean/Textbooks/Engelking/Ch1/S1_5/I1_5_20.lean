import Engelking.Glossary.Ch1
open Set Topology
namespace Engelking

universe u v

/-- Engelking 1.5.20. The class of `T₁`-spaces is invariant under closed mappings: if `X` is `T₁`
and `f : X → Y` is a closed mapping onto `Y`, then `Y` is `T₁`. -/
theorem t1Space_of_isClosedMapping_surjective (X : Type u) (Y : Type v)
    [TopologicalSpace X] [TopologicalSpace Y] (f : X → Y)
    (hf : IsClosedMapping f) (hsurj : Function.Surjective f) (hX : T1Space X) :
    T1Space Y := by
  -- Points are closed: `{f x} = f '' {x}` is the image of a closed set.
  refine ⟨fun y => ?_⟩
  obtain ⟨x, rfl⟩ := hsurj y
  have h := hf.2 {x} isClosed_singleton
  rwa [Set.image_singleton] at h

/-- Engelking 1.5.20. The class of normal spaces is invariant under closed mappings: if `X` is
normal and `f : X → Y` is a closed mapping onto `Y`, then `Y` is normal. -/
theorem isNormalSpace_of_isClosedMapping_surjective (X : Type u) (Y : Type v)
    [TopologicalSpace X] [TopologicalSpace Y] (f : X → Y)
    (hf : IsClosedMapping f) (hsurj : Function.Surjective f) (hX : IsNormalSpace X) :
    IsNormalSpace Y := by
  unfold IsNormalSpace at hX ⊢
  obtain ⟨hX1, hXn⟩ := hX
  refine ⟨t1Space_of_isClosedMapping_surjective X Y f hf hsurj hX1, ?_⟩
  intro A B hA hB hAB
  -- Separate the closed preimages in `X`, then push the complements of the complements down.
  have hpre : f ⁻¹' A ∩ f ⁻¹' B = ∅ := by
    rw [← Set.preimage_inter, hAB, Set.preimage_empty]
  obtain ⟨U', V', hU', hV', hAU', hBV', hUV'⟩ :=
    hXn (f ⁻¹' A) (f ⁻¹' B) (IsClosed.preimage hf.1 hA) (IsClosed.preimage hf.1 hB) hpre
  refine ⟨(f '' U'ᶜ)ᶜ, (f '' V'ᶜ)ᶜ, ?_, ?_, ?_, ?_, ?_⟩
  · exact (hf.2 _ hU'.isClosed_compl).isOpen_compl
  · exact (hf.2 _ hV'.isClosed_compl).isOpen_compl
  · intro y hy hyf
    rcases hyf with ⟨x, hx, hxy⟩
    have hxA : x ∈ f ⁻¹' A := by rw [Set.mem_preimage, hxy]; exact hy
    exact hx (hAU' hxA)
  · intro y hy hyf
    rcases hyf with ⟨x, hx, hxy⟩
    have hxB : x ∈ f ⁻¹' B := by rw [Set.mem_preimage, hxy]; exact hy
    exact hx (hBV' hxB)
  · rw [Set.eq_empty_iff_forall_notMem]
    rintro y ⟨hy1, hy2⟩
    obtain ⟨x, rfl⟩ := hsurj y
    have h1 : x ∈ U' := by
      by_contra h
      exact hy1 ⟨x, h, rfl⟩
    have h2 : x ∈ V' := by
      by_contra h
      exact hy2 ⟨x, h, rfl⟩
    exact (Set.eq_empty_iff_forall_notMem.1 hUV') x ⟨h1, h2⟩

/-- Engelking 1.5.20. The class of perfectly normal spaces is invariant under closed mappings: if
`X` is perfectly normal and `f : X → Y` is a closed mapping onto `Y`, then `Y` is perfectly normal. -/
theorem isPerfectlyNormal_of_isClosedMapping_surjective (X : Type u) (Y : Type v)
    [TopologicalSpace X] [TopologicalSpace Y] (f : X → Y)
    (hf : IsClosedMapping f) (hsurj : Function.Surjective f) (hX : IsPerfectlyNormal X) :
    IsPerfectlyNormal Y := by
  unfold IsPerfectlyNormal at hX ⊢
  obtain ⟨hXn, hXg⟩ := hX
  refine ⟨isNormalSpace_of_isClosedMapping_surjective X Y f hf hsurj hXn, ?_⟩
  intro F hF
  -- For closed `F ⊆ Y`, write `f⁻¹ F = ⋂ T` with `T` countable and open in `X`.
  -- Then `F = ⋂ {Y \ f '' tᶜ : t ∈ T}`, a countable intersection of open sets.
  have hC : IsClosed (f ⁻¹' F) := IsClosed.preimage hf.1 hF
  obtain ⟨T, hTo, hTc, hTeq⟩ := hXg _ hC
  refine ⟨(fun t => (f '' tᶜ)ᶜ) '' T, ?_, hTc.image _, ?_⟩
  · rintro _ ⟨t, ht, rfl⟩
    exact (hf.2 _ (hTo t ht).isClosed_compl).isOpen_compl
  · ext y
    constructor
    · intro hy
      rw [Set.mem_sInter]
      rintro _ ⟨t, ht, rfl⟩ hyt
      rcases hyt with ⟨x, hx, rfl⟩
      have hxC : x ∈ ⋂₀ T := by
        rw [← hTeq]
        exact hy
      exact hx (hxC t ht)
    · intro hy
      rw [Set.mem_sInter] at hy
      by_contra hF'
      obtain ⟨x, rfl⟩ := hsurj y
      have hxn : x ∉ ⋂₀ T := by
        rw [← hTeq]
        exact hF'
      rw [Set.mem_sInter] at hxn
      push Not at hxn
      obtain ⟨t, ht, hxt⟩ := hxn
      exact hy _ ⟨t, ht, rfl⟩ ⟨x, hxt, rfl⟩

end Engelking
