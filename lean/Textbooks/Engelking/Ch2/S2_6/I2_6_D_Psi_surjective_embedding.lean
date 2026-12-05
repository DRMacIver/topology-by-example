import Engelking.Glossary.Ch2

open Set Topology

namespace Engelking

universe u

/-! Auxiliary facts. A surjection `h : T → X` has a section `Function.surjInv`, which gives a
left inverse of `Ψ_h` (precomposition with the section). Both maps are continuous for the
relevant topologies, so `Ψ_h` is an embedding. -/

/-- Precomposition with any map `h` is continuous for the product topologies. -/
private theorem precomp_pi_continuous {X Y T : Type*} [TopologicalSpace Y] (h : T → X) :
    Continuous (fun φ : X → Y => φ ∘ h) :=
  continuous_pi fun t => continuous_apply (h t)

/-- For a surjection `h`, precomposition with `h` is an embedding for the product topologies. -/
private theorem precomp_pi_isEmbedding {X Y T : Type*} [TopologicalSpace Y] (h : T → X)
    (hs : Function.Surjective h) : IsEmbedding (fun φ : X → Y => φ ∘ h) := by
  have hc : Continuous (fun ψ : T → Y => fun x => ψ (Function.surjInv hs x)) :=
    continuous_pi fun x => continuous_apply _
  refine IsEmbedding.of_leftInverse (f := fun ψ : T → Y => fun x => ψ (Function.surjInv hs x))
    ?_ hc (precomp_pi_continuous h)
  intro φ
  funext x
  simp only [Function.comp_apply, Function.surjInv_eq hs x]

/-- Precomposition maps uniform limits to uniform limits. -/
private theorem precomp_uniformClosureFun_subset {A B : Type u} (s : A → B) (S : Set (B → ℝ))
    (φ : B → ℝ) (hφ : φ ∈ uniformClosureFun S) :
    φ ∘ s ∈ uniformClosureFun ((fun ψ : B → ℝ => ψ ∘ s) '' S) := by
  rw [mem_uniformClosureFun_iff] at hφ ⊢
  intro ε hε
  obtain ⟨g, hg, hgε⟩ := hφ ε hε
  exact ⟨g ∘ s, ⟨g, hg, rfl⟩, fun a => hgε (s a)⟩

/-- Precomposition is continuous for the topologies of uniform convergence. -/
private theorem precomp_uniform_continuous {A B : Type u} (s : A → B) :
    @Continuous (B → ℝ) (A → ℝ) (uniformTopologyFun B) (uniformTopologyFun A)
      (fun φ => φ ∘ s) := by
  refine (@continuous_iff_isClosed (B → ℝ) (A → ℝ) (uniformTopologyFun B) (uniformTopologyFun A)
    (fun φ => φ ∘ s)).2 fun F hF => ?_
  have hF' : uniformClosureFun F = F := isClosed_uniformTopologyFun_iff.1 hF
  refine isClosed_uniformTopologyFun_iff.2 ?_
  refine subset_antisymm ?_ subset_uniformClosureFun
  intro φ hφ
  have h1 := precomp_uniformClosureFun_subset s _ φ hφ
  have h2 : uniformClosureFun ((fun ψ : B → ℝ => ψ ∘ s) '' ((fun ψ : B → ℝ => ψ ∘ s) ⁻¹' F))
      ⊆ uniformClosureFun F :=
    uniformClosureFun_mono (image_preimage_subset _ _)
  rw [hF'] at h2
  exact h2 h1

/-- For a surjection `h`, precomposition with `h` is an embedding for the topologies of uniform
convergence on all functions. -/
private theorem precomp_uniform_isEmbedding {X T : Type u} (h : T → X)
    (hs : Function.Surjective h) :
    @IsEmbedding (X → ℝ) (T → ℝ) (uniformTopologyFun X) (uniformTopologyFun T)
      (fun φ => φ ∘ h) := by
  refine @IsEmbedding.of_leftInverse (T → ℝ) (X → ℝ) (uniformTopologyFun T)
    (uniformTopologyFun X) (fun ψ : T → ℝ => fun x => ψ (Function.surjInv hs x))
    (fun φ => φ ∘ h) ?_ (precomp_uniform_continuous (Function.surjInv hs))
    (precomp_uniform_continuous h)
  intro φ
  funext x
  simp only [Function.comp_apply, Function.surjInv_eq hs x]

/-- Engelking 2.6.D.Psi-surjective-embedding. If `h : T → X` is a continuous surjection, then the map
`Ψ_h : Y^X → Y^T`, `f ↦ f ∘ h`, is a homeomorphic embedding when both `Y^X` and `Y^T` carry the
topology of pointwise convergence. -/
theorem psi_isEmbedding_pointwiseTopology {X Y T : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    [TopologicalSpace T] (h : C(T, X)) (hs : Function.Surjective h) :
    @IsEmbedding C(X, Y) C(T, Y) (pointwiseTopology X Y) (pointwiseTopology T Y) (Psi h) := by
  have hX : @IsEmbedding C(X, Y) (X → Y) (pointwiseTopology X Y) Pi.topologicalSpace
      (fun f : C(X, Y) => (f : X → Y)) :=
    IsEmbedding.induced (t := Pi.topologicalSpace) (f := fun f : C(X, Y) => (f : X → Y))
      DFunLike.coe_injective
  have hT : @IsEmbedding C(T, Y) (T → Y) (pointwiseTopology T Y) Pi.topologicalSpace
      (fun f : C(T, Y) => (f : T → Y)) :=
    IsEmbedding.induced (t := Pi.topologicalSpace) (f := fun f : C(T, Y) => (f : T → Y))
      DFunLike.coe_injective
  have hΨ := precomp_pi_isEmbedding (Y := Y) (h : T → X) hs
  have hc := @Topology.IsEmbedding.comp C(X, Y) (X → Y) (T → Y) (fun f : C(X, Y) => (f : X → Y))
    (fun φ : X → Y => φ ∘ (h : T → X)) (pointwiseTopology X Y) Pi.topologicalSpace
    Pi.topologicalSpace hΨ hX
  exact (@Topology.IsEmbedding.of_comp_iff C(X, Y) C(T, Y) (T → Y) (Psi h)
    (fun f : C(T, Y) => (f : T → Y)) (pointwiseTopology X Y) (pointwiseTopology T Y)
    Pi.topologicalSpace hT).1 hc

/-- Engelking 2.6.D.Psi-surjective-embedding. If `h : T → X` is a continuous surjection, then the map
`Ψ_h : ℝ^X → ℝ^T`, `f ↦ f ∘ h`, is a homeomorphic embedding when both `ℝ^X` and `ℝ^T` carry the
topology of uniform convergence. -/
theorem psi_isEmbedding_uniformTopology {X T : Type u} [TopologicalSpace X] [TopologicalSpace T]
    (h : C(T, X)) (hs : Function.Surjective h) :
    @IsEmbedding C(X, ℝ) C(T, ℝ) (uniformTopology X) (uniformTopology T) (Psi h) := by
  have hX : @IsEmbedding C(X, ℝ) (X → ℝ) (uniformTopology X) (uniformTopologyFun X)
      (fun f : C(X, ℝ) => (f : X → ℝ)) :=
    IsEmbedding.induced (t := uniformTopologyFun X) (f := fun f : C(X, ℝ) => (f : X → ℝ))
      DFunLike.coe_injective
  have hT : @IsEmbedding C(T, ℝ) (T → ℝ) (uniformTopology T) (uniformTopologyFun T)
      (fun f : C(T, ℝ) => (f : T → ℝ)) :=
    IsEmbedding.induced (t := uniformTopologyFun T) (f := fun f : C(T, ℝ) => (f : T → ℝ))
      DFunLike.coe_injective
  have hΨ := precomp_uniform_isEmbedding (X := X) (T := T) (h : T → X) hs
  have hc := @Topology.IsEmbedding.comp C(X, ℝ) (X → ℝ) (T → ℝ) (fun f : C(X, ℝ) => (f : X → ℝ))
    (fun φ : X → ℝ => φ ∘ (h : T → X)) (uniformTopology X) (uniformTopologyFun X)
    (uniformTopologyFun T) hΨ hX
  exact (@Topology.IsEmbedding.of_comp_iff C(X, ℝ) C(T, ℝ) (T → ℝ) (Psi h)
    (fun f : C(T, ℝ) => (f : T → ℝ)) (uniformTopology X) (uniformTopology T)
    (uniformTopologyFun T) hT).1 hc

end Engelking
