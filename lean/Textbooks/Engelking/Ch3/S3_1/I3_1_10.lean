import Engelking.Glossary.Ch3

open Set Topology

namespace Engelking

universe u v

/-- Engelking 3.1.10. A continuous surjective image of a compact space is compact, provided the
target is Hausdorff. -/
theorem isCompactSpace_of_continuous_surjective_image {X : Type u} {Y : Type v}
    [TopologicalSpace X] [TopologicalSpace Y] (hX : IsCompactSpace X) [T2Space Y]
    (f : X → Y) (hf : Continuous f) (hsurj : Function.Surjective f) :
    IsCompactSpace Y := by
  -- The Hausdorff part is the instance `T2Space Y`; compactness is the cover argument below.
  refine isCompactSpace_iff.mpr ⟨inferInstance, ⟨?_⟩⟩
  -- Take an arbitrary open cover `{U i}` of `Y`, with index type in the universe of `Y`.
  rw [isCompact_iff_finite_subcover]
  intro ι U hU hcov
  -- Pull the cover back along `f`: the sets `f⁻¹(U i)` are open and cover `X`.
  have hcovX : (univ : Set X) ⊆ ⋃ i, f ⁻¹' (U i) := by
    intro x _
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov (mem_univ (f x)))
    exact mem_iUnion.mpr ⟨i, hi⟩
  have hUX : ∀ i, IsOpen (f ⁻¹' (U i)) := fun i => (hU i).preimage hf
  -- Compactness of `X` gives a finite subfamily covering `X`.
  have : CompactSpace X := (isCompactSpace_iff.mp hX).2
  obtain ⟨t, ht⟩ := (isCompact_univ : IsCompact (univ : Set X)).elim_finite_subcover
    (fun i => f ⁻¹' (U i)) hUX hcovX
  refine ⟨t, ?_⟩
  -- Surjectivity transfers the finite subcover back down to `Y`.
  intro y _
  obtain ⟨x, rfl⟩ := hsurj y
  obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp (ht (mem_univ x))
  exact mem_iUnion₂.mpr ⟨i, hi, hxi⟩

end Engelking
