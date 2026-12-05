import Engelking.Glossary.Ch4
open Set Topology
namespace Engelking

universe u

/-- Helper (Mathlib language): a uniformly continuous map from a dense subset of a pseudometric space into a
complete metric space extends to a uniformly continuous map on the whole space. This is the book's
argument with the oscillation step replaced by Mathlib's extension along a dense subset. -/
private theorem exists_dist_extension_aux {X Y : Type u} [PseudoMetricSpace X] [MetricSpace Y]
    [CompleteSpace Y] (A : Set X) (hA : Dense A) (f : A → Y)
    (hf : ∀ ε > 0, ∃ δ > 0, ∀ x x' : A, dist x x' < δ → dist (f x) (f x') < ε) :
    ∃ F : X → Y, (∀ ε > 0, ∃ δ > 0, ∀ x x' : X, dist x x' < δ → dist (F x) (F x') < ε) ∧
      ∀ a : A, F a = f a := by
  have hf' : UniformContinuous f := Metric.uniformContinuous_iff.2 hf
  exact ⟨hA.extend f, Metric.uniformContinuous_iff.1 (hA.uniformContinuous_extend hf'),
    fun a => hA.extend_of_ind hf' a⟩

/-- Engelking 4.3.17. Let `(X, ρ)` be a metric space and `(Y, σ)` a complete metric space. If `A` is a dense
subset of `X` and `f : A → Y` is uniformly continuous with respect to the restriction `ρ_A` of `ρ` to `A` and
to `σ`, then `f` extends to a map `F : X → Y` which is uniformly continuous with respect to `ρ` and `σ`. -/
theorem exists_uniformlyContinuous_extension_of_dense {X Y : Type u}
    [TopologicalSpace X] [TopologicalSpace Y] {ρ : X → X → ℝ} {σ : Y → Y → ℝ}
    (hρ : IsMetricOn ρ) (hσ : IsMetricOn σ) (hc : IsCompleteMetric σ)
    {A : Set X} (hA : Dense A) (f : A → Y)
    (hf : UniformlyContinuousWrt (restrictMetric ρ A) σ f) :
    ∃ F : X → Y, UniformlyContinuousWrt ρ σ F ∧ ∀ a : A, F (a : X) = f a := by
  -- Bridge to Mathlib: the metric `ρ` gives a Mathlib pseudometric whose topology is the given one,
  -- and `σ` gives a complete Mathlib metric on `Y`. The extension itself is done in `aux` below.
  have htop : hρ.1.toMetricSpace.toUniformSpace.toTopologicalSpace = ‹TopologicalSpace X› :=
    (IsMetric.toMetricSpace_topology hρ.1).trans hρ.2
  have hA' : @Dense X hρ.1.toMetricSpace.toUniformSpace.toTopologicalSpace A := by
    rw [htop]
    exact hA
  have hcY : @CompleteSpace Y hσ.1.toMetricSpace.toPseudoMetricSpace.toUniformSpace :=
    (@isCompleteMetric_dist_iff Y hσ.1.toMetricSpace.toPseudoMetricSpace).1 hc
  obtain ⟨F, hF1, hF2⟩ := @exists_dist_extension_aux X Y hρ.1.toMetricSpace.toPseudoMetricSpace
    hσ.1.toMetricSpace hcY A hA' f hf
  exact ⟨F, hF1, hF2⟩

end Engelking
