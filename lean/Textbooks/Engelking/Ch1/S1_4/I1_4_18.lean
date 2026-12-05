import Engelking.Glossary.Ch1

open Set Topology

namespace Engelking

/-- Engelking 1.4.18. For a bijection `f` from `X` onto `Y`, the following are equivalent:
`f` is a homeomorphism; `f` is closed; `f` is open; images of closed sets are exactly the closed
sets; preimages of closed sets are exactly the closed sets; images of open sets are exactly the open
sets; preimages of open sets are exactly the open sets. -/
theorem bijective_tfae_isHomeomorphism {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    (f : X → Y) (hf : Function.Bijective f) :
    List.TFAE [IsHomeomorphism f,
      IsClosedMapping f,
      IsOpenMapping f,
      (∀ A : Set X, (IsClosed (f '' A) ↔ IsClosed A)),
      (∀ B : Set Y, (IsClosed (f ⁻¹' B) ↔ IsClosed B)),
      (∀ A : Set X, (IsOpen (f '' A) ↔ IsOpen A)),
      (∀ B : Set Y, (IsOpen (f ⁻¹' B) ↔ IsOpen B))] := by
  -- For a bijection, being a homeomorphism is the same as being continuous and closed
  -- (equivalently continuous and open).
  have hHc : IsHomeomorph f ↔ Continuous f ∧ IsClosedMap f := by
    rw [isHomeomorph_iff_continuous_isClosedMap_bijective]
    exact ⟨fun h => ⟨h.1, h.2.1⟩, fun h => ⟨h.1, h.2, hf⟩⟩
  have hHo : IsHomeomorph f ↔ Continuous f ∧ IsOpenMap f :=
    ⟨fun h => ⟨h.continuous, h.isOpenMap⟩, fun h => ⟨h.1, h.2, hf⟩⟩
  -- (iv): images of closed sets are closed iff the sets are; this is `f` being closed
  -- (the book's `f(A) = f(f⁻¹ f(A))` step), and continuity comes from applying it to `f⁻¹(C)`.
  have hA : (∀ A : Set X, (IsClosed (f '' A) ↔ IsClosed A)) ↔ IsHomeomorph f := by
    rw [hHc]
    constructor
    · intro h
      refine ⟨?_, ?_⟩
      · rw [continuous_iff_isClosed]
        intro C hC
        have h2 := (h (f ⁻¹' C)).1
        rw [Set.image_preimage_eq C hf.2] at h2
        exact h2 hC
      · intro A hA
        exact (h A).2 hA
    · rintro ⟨hc, hcm⟩ A
      constructor
      · intro hA
        have := hA.preimage hc
        rwa [Set.preimage_image_eq A hf.1] at this
      · intro hA
        exact hcm _ hA
  -- (iv'): the dual statement with preimages.
  have hB : (∀ B : Set Y, (IsClosed (f ⁻¹' B) ↔ IsClosed B)) ↔ IsHomeomorph f := by
    rw [hHc]
    constructor
    · intro h
      refine ⟨?_, ?_⟩
      · rw [continuous_iff_isClosed]
        intro B hB
        exact (h B).2 hB
      · intro A hA
        have h2 := h (f '' A)
        rw [Set.preimage_image_eq A hf.1] at h2
        exact h2.1 hA
    · rintro ⟨hc, hcm⟩ B
      constructor
      · intro hB
        have := hcm _ hB
        rwa [Set.image_preimage_eq B hf.2] at this
      · intro hB
        exact hB.preimage hc
  -- (v): the open analogue of (iv).
  have hC : (∀ A : Set X, (IsOpen (f '' A) ↔ IsOpen A)) ↔ IsHomeomorph f := by
    rw [hHo]
    constructor
    · intro h
      refine ⟨?_, ?_⟩
      · rw [continuous_def]
        intro C hC
        have h2 := (h (f ⁻¹' C)).1
        rw [Set.image_preimage_eq C hf.2] at h2
        exact h2 hC
      · intro A hA
        exact (h A).2 hA
    · rintro ⟨hc, hom⟩ A
      constructor
      · intro hA
        have := hA.preimage hc
        rwa [Set.preimage_image_eq A hf.1] at this
      · intro hA
        exact hom A hA
  -- (v'): the open analogue of (iv').
  have hD : (∀ B : Set Y, (IsOpen (f ⁻¹' B) ↔ IsOpen B)) ↔ IsHomeomorph f := by
    rw [hHo]
    constructor
    · intro h
      refine ⟨?_, ?_⟩
      · rw [continuous_def]
        intro B hB
        exact (h B).2 hB
      · intro A hA
        have h2 := h (f '' A)
        rw [Set.preimage_image_eq A hf.1] at h2
        exact h2.1 hA
    · rintro ⟨hc, hom⟩ B
      constructor
      · intro hB
        have := hom _ hB
        rwa [Set.image_preimage_eq B hf.2] at this
      · intro hB
        exact hB.preimage hc
  have hi : IsHomeomorphism f ↔ IsHomeomorph f := isHomeomorphism_iff
  have hii : IsClosedMapping f ↔ IsHomeomorph f := by
    rw [isClosedMapping_iff, hHc]
  have hiii : IsOpenMapping f ↔ IsHomeomorph f := by
    rw [isOpenMapping_iff, hHo]
  refine List.tfae_of_forall (b := IsHomeomorph f) ?_
  intro a ha
  simp only [List.mem_cons, List.mem_nil_iff, or_false] at ha
  rcases ha with rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · exact hi
  · exact hii
  · exact hiii
  · exact hA
  · exact hB
  · exact hC
  · exact hD

end Engelking
