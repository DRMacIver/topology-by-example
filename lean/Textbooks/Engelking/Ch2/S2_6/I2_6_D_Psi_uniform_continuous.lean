import Engelking.Glossary.Ch2

open Set Topology

namespace Engelking

/-- Auxiliary: `Ψ_h` carries the closure of `A` into the closure of `Ψ_h(A)`. Both closures are
taken in the topology of uniform convergence. Composition with `h` preserves uniform limits, so a
uniform limit `f` of `f_i ∈ A` is sent to the uniform limit `f ∘ h` of `f_i ∘ h ∈ Ψ_h(A)`. -/
private theorem Psi_image_closure_subset_uniform {X T : Type*} [TopologicalSpace X]
    [TopologicalSpace T] (h : C(T, X)) (A : Set C(X, ℝ)) :
    Psi (Y := ℝ) h '' (@closure _ (uniformTopology X) A) ⊆
      @closure _ (uniformTopology T) (Psi (Y := ℝ) h '' A) := by
  rintro _ ⟨f, hf, rfl⟩
  rw [closure_uniformTopology] at hf
  obtain ⟨fi, hfi, hlim⟩ := hf
  rw [closure_uniformTopology]
  refine ⟨fun i => Psi (Y := ℝ) h (fi i), fun i => ⟨fi i, hfi i, rfl⟩, ?_⟩
  intro ε hε
  obtain ⟨k, hk⟩ := hlim ε hε
  exact ⟨k, fun t i hi => by simpa [Psi] using hk (h t) i hi⟩

/-- Engelking 2.6.D.Psi-uniform-continuous. For a continuous map `h : T → X`, the map
`Ψ_h : ℝ^X → ℝ^T`, `f ↦ f ∘ h`, is continuous when `ℝ^X` and `ℝ^T` carry the topologies of
uniform convergence. -/
theorem continuous_Psi_uniformTopology {X T : Type*} [TopologicalSpace X] [TopologicalSpace T]
    (h : C(T, X)) :
    @Continuous C(X, ℝ) C(T, ℝ) (uniformTopology X) (uniformTopology T) (Psi (Y := ℝ) h) := by
  refine (@continuous_iff_isClosed C(X, ℝ) C(T, ℝ) (uniformTopology X) (uniformTopology T)
    (Psi (Y := ℝ) h)).2 ?_
  intro F hF
  refine @isClosed_of_closure_subset C(X, ℝ) (uniformTopology X) _ ?_
  intro f hf
  have h1 : Psi (Y := ℝ) h f ∈
      @closure _ (uniformTopology T) (Psi (Y := ℝ) h '' (Psi (Y := ℝ) h ⁻¹' F)) :=
    Psi_image_closure_subset_uniform h _ ⟨f, hf, rfl⟩
  have h2 : @closure _ (uniformTopology T) (Psi (Y := ℝ) h '' (Psi (Y := ℝ) h ⁻¹' F)) ⊆ F :=
    @closure_minimal _ (uniformTopology T) _ _ (image_preimage_subset _ _) hF
  exact h2 h1

end Engelking
