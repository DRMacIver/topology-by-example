import Engelking.Glossary.Ch4
import Engelking.Ch3.S3_7.I3_7_22
import Engelking.Ch4.S4_2.I4_2_1
import Engelking.Ch4.S4_4.I4_4_15
open Set Topology
namespace Engelking

universe u

/-- A homeomorphism onto a metrizable space: the domain is metrizable, so Hausdorff, and the
homeomorphism is a perfect mapping, since it is closed with singleton fibres. -/
private theorem isMetrizable_isTopologicalProperty :
    IsTopologicalProperty (IsMetrizable : SpaceProperty.{u}) := by
  intro X Y _ _ f hf _ hsurj hX
  obtain ⟨hcont, _, g, hgl, hgc⟩ := hf
  -- `f ∘ g = id`, obtained from surjectivity and the left inverse `g`.
  have hfg : ∀ y, f (g y) = y := by
    intro y
    obtain ⟨x, rfl⟩ := hsurj y
    rw [hgl x]
  have hT2 : T2Space X := by
    have := isMetrizable_iff_metrizableSpace.1 hX
    infer_instance
  have hclosed : IsClosedMap f := by
    intro A hA
    have : f '' A = g ⁻¹' A := by
      ext y
      constructor
      · rintro ⟨x, hx, rfl⟩
        show g (f x) ∈ A
        rw [hgl x]
        exact hx
      · intro hy
        exact ⟨g y, hy, hfg y⟩
    rw [this]
    exact hA.preimage hgc
  have hfib : ∀ y, IsCompact (f ⁻¹' {y}) := by
    intro y
    have : f ⁻¹' {y} = {g y} := by
      ext x
      simp only [Set.mem_preimage, Set.mem_singleton_iff]
      constructor
      · intro h
        rw [← h]
        exact (hgl x).symm
      · intro h
        rw [h, hfg]
    rw [this]
    exact isCompact_singleton
  exact isMetrizable_isInvariantOf_perfectMapping X Y f ⟨hT2, ⟨hcont, hclosed⟩, hfib⟩ hcont
    hsurj hX

/-- Metrizability is additive, by 4.2.1. -/
private theorem isMetrizable_isAdditive : IsAdditive (IsMetrizable : SpaceProperty.{u}) := by
  intro S X _ hX
  exact (isMetrizable_sigma_iff X).2 hX

/-- Engelking 4.4.19. If a topological space `X` has a locally finite closed cover by metrizable
subspaces, then `X` is metrizable. The cover is an indexed family `A : S → Set X` (D1) that is a
closed cover (`IsClosedCover`), is locally finite (`LocallyFiniteFamily`), and whose members
`A s` are each metrizable as subspaces of `X`. -/
theorem isMetrizable_of_exists_locallyFinite_closed_cover_metrizable
    {X : Type u} [TopologicalSpace X]
    (h : ∃ (S : Type u) (A : S → Set X),
      IsClosedCover A ∧ LocallyFiniteFamily A ∧ ∀ s, IsMetrizable (A s)) :
    IsMetrizable X := by
  obtain ⟨S, A, hcov, hLF, hM⟩ := h
  have hT2 : ∀ s, T2Space ↥(A s) := fun s => by
    have := isMetrizable_iff_metrizableSpace.1 (hM s)
    infer_instance
  exact additive_invariant_perfect_of_locallyFinite_closed_cover (P := IsMetrizable)
    isMetrizable_isTopologicalProperty isMetrizable_isAdditive
    isMetrizable_isInvariantOf_perfectMapping X A hcov.2 hLF hcov.1 hT2 hM

end Engelking
