import Engelking.Glossary.Ch2

open Set Topology

namespace Engelking

universe u

variable {X : Type u} [TopologicalSpace X]

/-- The coordinate exchange `(∀ s, X → Y s) ≃ₜ (X → ∀ s, Y s)`, as a homeomorphism of product spaces. -/
private def piCommHomeo {S : Type u} (X : Type u) (Y : S → Type u) [∀ s, TopologicalSpace (Y s)] :
    (∀ s, X → Y s) ≃ₜ (X → ∀ s, Y s) where
  toEquiv := Equiv.piComm (fun s (_ : X) => Y s)
  continuous_toFun := continuous_pi fun x => continuous_pi fun s =>
    (continuous_apply x).comp (continuous_apply s)
  continuous_invFun := continuous_pi fun s => continuous_pi fun x =>
    (continuous_apply s).comp (continuous_apply x)

/-- Engelking 2.6.10. For a space `X` and a family `(Y_s)_{s ∈ S}` of spaces, the diagonal map
`Δ`, which sends a family of continuous maps `f_s : X → Y_s` to the map `x ↦ (f_s x)_s`, is a
homeomorphism from `∏_s Y_s^X` (each factor with the topology of pointwise convergence) onto
`(∏_s Y_s)^X` (with the topology of pointwise convergence). -/
theorem isHomeomorph_diagonal_pointwise {S : Type u} {Y : S → Type u} [∀ s, TopologicalSpace (Y s)] :
    @IsHomeomorph (∀ s, C(X, Y s)) C(X, ∀ s, Y s)
      (@Pi.topologicalSpace S (fun s => C(X, Y s)) (fun s => pointwiseTopology X (Y s)))
      (pointwiseTopology X (∀ s, Y s))
      (fun f => ContinuousMap.pi f) := by
  -- Work with the topologies of pointwise convergence as the instances on `C(·,·)`,
  -- so that all instance arguments below agree with the statement.
  let : ∀ s, TopologicalSpace C(X, Y s) := fun s => pointwiseTopology X (Y s)
  let : TopologicalSpace C(X, ∀ s, Y s) := pointwiseTopology X (∀ s, Y s)
  -- each coordinate map `C(X, Y s) → (X → Y s)` is inducing by definition
  have hcoe : ∀ s, IsInducing (fun f : C(X, Y s) => (f : X → Y s)) :=
    fun s => IsInducing.induced _
  -- the map `(f_s) ↦ (x ↦ (f_s x)_s)` is inducing, as a coordinate exchange of a product of inducing maps
  have h1 : IsInducing (fun (f : ∀ s, C(X, Y s)) (s : S) => (f s : X → Y s)) :=
    IsInducing.piMap hcoe
  have h2 : IsInducing ((fun f : C(X, ∀ s, Y s) => (f : X → ∀ s, Y s)) ∘
      (fun f : ∀ s, C(X, Y s) => ContinuousMap.pi f)) :=
    (piCommHomeo X Y).isEmbedding.isInducing.comp h1
  have hcoeT : IsInducing (fun f : C(X, ∀ s, Y s) => (f : X → ∀ s, Y s)) :=
    IsInducing.induced _
  have h3 : IsInducing (fun f : ∀ s, C(X, Y s) => ContinuousMap.pi f) :=
    (IsInducing.of_comp_iff hcoeT).1 h2
  refine isHomeomorph_iff_isEmbedding_surjective.2 ⟨⟨h3, fun f g h => ?_⟩, fun g => ?_⟩
  · funext s
    ext x
    have hx := congrArg (fun k : C(X, ∀ s, Y s) => k x s) h
    exact hx
  · exact ⟨fun s => ⟨fun x => g x s, (continuous_apply s).comp g.continuous⟩,
      ContinuousMap.ext fun x => funext fun s => rfl⟩

end Engelking
