import Engelking.Glossary.Ch2
import Engelking.Ch2.S2_1.I2_1_6
import Engelking.Ch2.S2_3.I2_3_11
import Engelking.Ch2.S2_6.I2_6_3

open Set Topology

namespace Engelking

universe u

/-- The map `f ↦ (f : X → Y)` from `Y^X` (with the topology of pointwise convergence) into the
product `∏_{x ∈ X} Y` is an embedding: the pointwise topology is by definition the topology
induced from the product, and the map is injective. (This is the content of Proposition 2.6.3.) -/
private theorem isEmbedding_coe_pointwise {X Y : Type u} [TopologicalSpace X]
    [TopologicalSpace Y] :
    @Topology.IsEmbedding C(X, Y) (X → Y) (pointwiseTopology X Y) _
      (fun f : C(X, Y) => (f : X → Y)) :=
  by
    let : TopologicalSpace C(X, Y) := pointwiseTopology X Y
    exact ⟨⟨rfl⟩, ContinuousMap.coe_injective⟩

/-- Engelking 2.6.4. If `Y` is a `T₀`-space, then `Y^X` (the continuous maps `X → Y`) with the
topology of pointwise convergence is a `T₀`-space. Erratum (docs/DECISIONS.md D3): the book's
hypothesis is written as `T₁` for all levels `i ≤ 3½`; that reading is false for `i ≥ 2` (take `X`
a point, so `Y^X ≅ Y`), so each level is stated with its own hypothesis `T_i`. -/
theorem t0Space_pointwiseTopology_of_t0Space {X Y : Type u} [TopologicalSpace X]
    [TopologicalSpace Y] (hY : T0Space Y) :
    @T0Space C(X, Y) (pointwiseTopology X Y) := by
  have h : T0Space (X → Y) := t0Space_pi (fun _ => hY)
  let : TopologicalSpace C(X, Y) := pointwiseTopology X Y
  exact isEmbedding_coe_pointwise.t0Space

/-- Engelking 2.6.4. If `Y` is a `T₁`-space, then `Y^X` with the topology of pointwise convergence is
a `T₁`-space. (Here the book's hypothesis and conclusion agree; no erratum applies.) -/
theorem t1Space_pointwiseTopology_of_t1Space {X Y : Type u} [TopologicalSpace X]
    [TopologicalSpace Y] (hY : T1Space Y) :
    @T1Space C(X, Y) (pointwiseTopology X Y) := by
  have h : T1Space (X → Y) := t1Space_pi (fun _ => hY)
  let : TopologicalSpace C(X, Y) := pointwiseTopology X Y
  exact isEmbedding_coe_pointwise.t1Space

/-- Engelking 2.6.4. If `Y` is a `T₂`-space, then `Y^X` with the topology of pointwise convergence is
a `T₂`-space. Erratum (docs/DECISIONS.md D3): the hypothesis is `T₂` rather than the book's `T₁`,
since the `T₁` reading is false (take `X` a point, so `Y^X ≅ Y`). -/
theorem t2Space_pointwiseTopology_of_t2Space {X Y : Type u} [TopologicalSpace X]
    [TopologicalSpace Y] (hY : T2Space Y) :
    @T2Space C(X, Y) (pointwiseTopology X Y) := by
  have h : T2Space (X → Y) := t2Space_pi (fun _ => hY)
  let : TopologicalSpace C(X, Y) := pointwiseTopology X Y
  exact isEmbedding_coe_pointwise.t2Space

/-- Engelking 2.6.4. If `Y` is a regular (`T₃`) space, then `Y^X` with the topology of pointwise
convergence is a regular (`T₃`) space. Erratum (docs/DECISIONS.md D3): the hypothesis is regularity
rather than the book's `T₁`, since the `T₁` reading is false (take `X` a point, so `Y^X ≅ Y`). -/
theorem isRegularSpace_pointwiseTopology_of_isRegularSpace {X Y : Type u} [TopologicalSpace X]
    [TopologicalSpace Y] (hY : Engelking.IsRegularSpace Y) :
    @Engelking.IsRegularSpace C(X, Y) (pointwiseTopology X Y) := by
  have h : T3Space (X → Y) := isRegularSpace_iff_t3Space.1 (isRegularSpace_pi (fun _ => hY))
  let : TopologicalSpace C(X, Y) := pointwiseTopology X Y
  exact isRegularSpace_iff_t3Space.2 isEmbedding_coe_pointwise.t3Space

/-- Engelking 2.6.4. If `Y` is a Tychonoff (`T₃½`) space, then `Y^X` with the topology of pointwise
convergence is a Tychonoff (`T₃½`) space. Erratum (docs/DECISIONS.md D3): the hypothesis is
Tychonoff rather than the book's `T₁`, since the `T₁` reading is false (take `X` a point, so
`Y^X ≅ Y`). -/
theorem isTychonoff_pointwiseTopology_of_isTychonoff {X Y : Type u} [TopologicalSpace X]
    [TopologicalSpace Y] (hY : Engelking.IsTychonoff Y) :
    @Engelking.IsTychonoff C(X, Y) (pointwiseTopology X Y) := by
  have h : T35Space (X → Y) := isTychonoff_iff_t35Space.1 (isTychonoff_pi (fun _ => hY))
  let : TopologicalSpace C(X, Y) := pointwiseTopology X Y
  exact isTychonoff_iff_t35Space.2 isEmbedding_coe_pointwise.t35Space

end Engelking
