import Engelking.Glossary.Ch2

open Set Topology

namespace Engelking

/-- Engelking 2.6.D.Phi-Psi-continuous. For continuous `g : Y → Z`, the preimage under `Φ_g` of the
set `M(A, B)` of maps in `Z^X` (with `A ⊂ X`, `B ⊂ Z`) is `M(A, g⁻¹(B))`. -/
theorem preimage_Phi_Mset {X Y Z : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    [TopologicalSpace Z] (g : C(Y, Z)) (A : Set X) (B : Set Z) :
    Phi g ⁻¹' Mset A B = Mset A (g ⁻¹' B) := by
  ext f
  simp only [Set.mem_preimage, mem_Mset_iff, Phi, ContinuousMap.comp_apply]

/-- Engelking 2.6.D.Phi-Psi-continuous. For continuous `h : T → X`, the preimage under `Ψ_h` of the
set `M(A, B)` of maps in `Y^T` (with `A ⊂ T`, `B ⊂ Y`) is `M(h(A), B)`. -/
theorem preimage_Psi_Mset {X Y T : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    [TopologicalSpace T] (h : C(T, X)) (A : Set T) (B : Set Y) :
    Psi h ⁻¹' Mset A B = Mset ((h : T → X) '' A) B := by
  ext f
  simp only [Set.mem_preimage, mem_Mset_iff, Psi, ContinuousMap.comp_apply]
  constructor
  · rintro H _ ⟨a, ha, rfl⟩
    exact H a ha
  · intro H a ha
    exact H _ ⟨a, ha, rfl⟩

/-- Engelking 2.6.D.Phi-Psi-continuous. The map `Φ_g : Y^X → Z^X` is continuous for the topologies
of pointwise convergence, for every continuous `g : Y → Z`. -/
theorem continuous_Phi_pointwise {X Y Z : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    [TopologicalSpace Z] (g : C(Y, Z)) :
    @Continuous C(X, Y) C(X, Z) (pointwiseTopology X Y) (pointwiseTopology X Z) (Phi g) := by
  let _ : TopologicalSpace C(X, Y) := pointwiseTopology X Y
  let _ : TopologicalSpace C(X, Z) := pointwiseTopology X Z
  refine continuous_induced_rng.2 ?_
  refine continuous_pi fun x => ?_
  exact g.continuous.comp ((continuous_apply x).comp continuous_induced_dom)

/-- Engelking 2.6.D.Phi-Psi-continuous. The map `Ψ_h : Y^X → Y^T` is continuous for the topologies
of pointwise convergence, for every continuous `h : T → X`. -/
theorem continuous_Psi_pointwise {X Y T : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    [TopologicalSpace T] (h : C(T, X)) :
    @Continuous C(X, Y) C(T, Y) (pointwiseTopology X Y) (pointwiseTopology T Y) (Psi h) := by
  let _ : TopologicalSpace C(X, Y) := pointwiseTopology X Y
  let _ : TopologicalSpace C(T, Y) := pointwiseTopology T Y
  refine continuous_induced_rng.2 ?_
  refine continuous_pi fun t => ?_
  exact (continuous_apply (h t)).comp continuous_induced_dom

end Engelking
