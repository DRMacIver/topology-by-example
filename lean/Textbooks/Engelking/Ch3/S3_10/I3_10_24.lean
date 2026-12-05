import Engelking.Glossary.Ch3

open Set Topology

namespace Engelking

universe u

/-- Engelking 3.10.24. If a pseudocompact space maps continuously onto a Tychonoff space, then the
target is pseudocompact. -/
theorem isPseudocompactSpace_of_continuous_surjection {X Y : Type u} [TopologicalSpace X]
    [TopologicalSpace Y] (hX : IsPseudocompactSpace X) (hY : IsTychonoff Y)
    (hf : ∃ f : X → Y, Continuous f ∧ Function.Surjective f) :
    IsPseudocompactSpace Y := by
  -- Unfold the definition: we need the Tychonoff property (given) and boundedness of every real
  -- continuous function on `Y`.
  unfold IsPseudocompactSpace
  refine ⟨hY, fun g hg => ?_⟩
  obtain ⟨f, hfc, hfs⟩ := hf
  -- Composing with the surjection gives a continuous real function on `X`, which is bounded.
  have hgf : IsBoundedFunction (g ∘ f) := by
    unfold IsPseudocompactSpace at hX
    exact hX.2 (g ∘ f) (hg.comp hfc)
  -- Surjectivity means the range of `g ∘ f` is exactly the range of `g`.
  have hr : range (g ∘ f) = range g := by
    rw [range_comp, hfs.range_eq, image_univ]
  unfold IsBoundedFunction at hgf ⊢
  rw [hr] at hgf
  exact hgf

end Engelking
