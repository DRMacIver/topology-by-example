import Engelking.Glossary.Ch2

open Set Topology

namespace Engelking

universe u

-- Inverse of `∇`: restrict a map on the sum to each summand.
private def nablaInv {S : Type u} {X : S → Type u} [∀ s, TopologicalSpace (X s)] {Y : Type u}
    [TopologicalSpace Y] (g : C(Σ s, X s, Y)) : ∀ s, C(X s, Y) :=
  fun s => g.comp ⟨Sigma.mk s, continuous_sigmaMk⟩

-- Evaluation at a point is continuous for the topology of pointwise convergence.
private theorem continuous_eval_pointwise {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    (x : X) : @Continuous C(X, Y) Y (pointwiseTopology X Y) _ (fun f => (f : X → Y) x) :=
  @Continuous.comp C(X, Y) (X → Y) Y (pointwiseTopology X Y) Pi.topologicalSpace _ _ _
    (continuous_apply x)
    (@continuous_induced_dom C(X, Y) (X → Y) (fun f => (f : X → Y)) Pi.topologicalSpace)

-- Evaluation at `x` of the `s`-th factor is continuous on the product of the pointwise spaces.
private theorem continuous_eval_pointwise_pi {S : Type u} {X : S → Type u}
    [∀ s, TopologicalSpace (X s)] {Y : Type u} [TopologicalSpace Y] (s : S) (x : X s) :
    @Continuous (∀ s, C(X s, Y)) Y
      (@Pi.topologicalSpace S (fun s => C(X s, Y)) (fun s => pointwiseTopology (X s) Y)) _
      (fun f => (f s : X s → Y) x) :=
  @Continuous.comp (∀ s, C(X s, Y)) C(X s, Y) Y
    (@Pi.topologicalSpace S (fun s => C(X s, Y)) (fun s => pointwiseTopology (X s) Y))
    (pointwiseTopology (X s) Y) _ _ _
    (continuous_eval_pointwise x)
    (@continuous_apply S (fun s => C(X s, Y)) (fun s => pointwiseTopology (X s) Y) s)

private theorem nablaInv_nablaMap {S : Type u} {X : S → Type u} [∀ s, TopologicalSpace (X s)]
    {Y : Type u} [TopologicalSpace Y] (f : ∀ s, C(X s, Y)) : nablaInv (nablaMap f) = f :=
  funext fun _ => ContinuousMap.ext fun _ => rfl

private theorem nablaMap_nablaInv {S : Type u} {X : S → Type u} [∀ s, TopologicalSpace (X s)]
    {Y : Type u} [TopologicalSpace Y] (g : C(Σ s, X s, Y)) : nablaMap (nablaInv g) = g :=
  ContinuousMap.ext fun p => by
    obtain ⟨s, x⟩ := p
    rfl

/-- Engelking 2.6.9. For a family `{X_s}` of non-empty spaces and a space `Y`, the combination
map `∇ : ∏_s Y^{X_s} → Y^{⊕_s X_s}` is a homeomorphism, where each `Y^{X_s}` and `Y^{⊕_s X_s}`
carries the topology of pointwise convergence and the product carries the product topology. -/
theorem nablaMap_isHomeomorph {S : Type u} {X : S → Type u} [∀ s, TopologicalSpace (X s)]
    (hX : ∀ s, Nonempty (X s)) {Y : Type u} [TopologicalSpace Y] :
    @IsHomeomorphism (∀ s, C(X s, Y)) C(Σ s, X s, Y)
      (@Pi.topologicalSpace S (fun s => C(X s, Y)) (fun s => pointwiseTopology (X s) Y))
      (pointwiseTopology (Σ s, X s) Y)
      nablaMap := by
  -- Name the function-space topologies as instances, so that instance search agrees with the statement.
  let _ : ∀ s, TopologicalSpace C(X s, Y) := fun s => pointwiseTopology (X s) Y
  let _ : TopologicalSpace C(Σ s, X s, Y) := pointwiseTopology (Σ s, X s) Y
  -- The hypothesis `hX` is not needed: the inverse below also works when some summand is empty.
  have _unused := hX
  clear _unused
  unfold IsHomeomorphism
  refine ⟨?_, ⟨fun f g h => ?_, fun g => ⟨nablaInv g, nablaMap_nablaInv g⟩⟩,
    nablaInv, fun f => nablaInv_nablaMap f, ?_⟩
  · -- `∇` is continuous: each coordinate `f ↦ f_s(x)` is continuous.
    refine continuous_induced_rng.2 (continuous_pi fun p => ?_)
    obtain ⟨s, x⟩ := p
    exact continuous_eval_pointwise_pi s x
  · rw [← nablaInv_nablaMap f, ← nablaInv_nablaMap g, h]
  · -- the inverse is continuous: each coordinate `g ↦ g ∘ ι_s` is continuous.
    refine continuous_pi fun s => continuous_induced_rng.2 (continuous_pi fun x => ?_)
    exact (continuous_apply (⟨s, x⟩ : Σ s, X s)).comp continuous_induced_dom

end Engelking
