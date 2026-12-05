import Engelking.Glossary.Ch4
import Engelking.Ch4.S4_3.I4_3_16
import Engelking.Ch4.S4_3.I4_3_D_oscillation_zero_Gdelta

open Set Topology

namespace Engelking

universe u

/-- Engelking 4.3.20. Extension theorem: if `Y` is completely metrizable, then every continuous map `f : A → Y`
from a dense subset `A` of a topological space `X` extends to a continuous map `F : B → Y` defined on a `G_δ`-set
`B ⊆ X` that contains `A`. Here the extension condition says `F` agrees with `f` at every point of `A`. -/
theorem exists_gdelta_extension_of_continuous_on_dense (X : Type u) [TopologicalSpace X]
    (Y : Type u) [TopologicalSpace Y] (hY : TopologicalSpace.IsCompletelyMetrizableSpace Y)
    (A : Set X) (hA : Dense A) (f : A → Y) (hf : Continuous f) :
    ∃ B : Set X, IsGδ B ∧ A ⊆ B ∧
      ∃ F : B → Y, Continuous F ∧ ∀ (a : A) (h : (a : X) ∈ B), F ⟨a, h⟩ = f a := by
  -- Pick a complete metric `σ` inducing the topology of `Y`. The set `B` of points of zero oscillation
  -- of `f` is a `G_δ` containing `A`, and Lemma 4.3.16 extends `f` continuously to `B`.
  obtain ⟨σ, hσ, hcomp⟩ := (isCompletelyMetrizableSpace_iff_exists_complete (X := Y)).1 hY
  obtain ⟨F, hFc, hFext⟩ := exists_continuous_extension_on_oscillationZeroSet σ hσ hcomp A hA f hf
  exact ⟨oscillationZeroSet σ A f, isGδ_oscillationZeroSet σ hσ A hA f hf,
    subset_oscillationZeroSet σ hσ A hA f hf, F, hFc, hFext⟩

end Engelking
