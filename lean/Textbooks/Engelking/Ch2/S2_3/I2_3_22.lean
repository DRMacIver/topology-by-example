import Engelking.Glossary.Ch2
import Engelking.Ch2.S2_3.I2_3_20

open Set Topology

namespace Engelking

/-- Engelking 2.3.22. For a continuous map `f : X → Y`, the graph `G(f)` is the image of `X`
under the map `x ↦ (x, f x)` into `X × Y`. -/
theorem graphOf_eq_image_univ_of_continuous {X Y : Type*} [TopologicalSpace X]
    [TopologicalSpace Y] {f : X → Y} (hf : Continuous f) :
    graphOf f = (fun x : X => (x, f x)) '' univ := by
  -- Continuity is not needed for the set-theoretic identity.
  have _unused := hf
  rw [graphOf_eq_range, Set.image_univ]

/-- Engelking 2.3.22. For a continuous map `f : X → Y`, the map `x ↦ (x, f x)` is a homeomorphic
embedding of `X` into `X × Y`. -/
theorem isEmbedding_graph_map_of_continuous {X Y : Type*} [TopologicalSpace X]
    [TopologicalSpace Y] {f : X → Y} (hf : Continuous f) :
    IsEmbedding (fun x : X => (x, f x)) := by
  exact isEmbedding_graph hf

/-- Engelking 2.3.22. For a continuous map `f : X → Y`, the restriction of the projection
`X × Y → X` to the graph `G(f)` is a homeomorphism of `G(f)` onto `X`. -/
theorem isHomeomorph_graphOf_restrict_fst_of_continuous {X Y : Type*} [TopologicalSpace X]
    [TopologicalSpace Y] {f : X → Y} (hf : Continuous f) :
    IsHomeomorph (fun p : graphOf f => (p : X × Y).1) := by
  have hmem : ∀ x : X, (x, f x) ∈ graphOf f := fun x => mem_graphOf.2 rfl
  let h : graphOf f ≃ₜ X :=
    { toFun := fun p => (p : X × Y).1
      invFun := fun x => ⟨(x, f x), hmem x⟩
      left_inv := by
        rintro ⟨⟨x, y⟩, hp⟩
        have hy : y = f x := mem_graphOf.1 hp
        subst hy
        rfl
      right_inv := fun x => rfl
      continuous_toFun := continuous_fst.comp continuous_subtype_val
      continuous_invFun := (continuous_id.prodMk hf).subtype_mk _ }
  exact h.isHomeomorph

/-- Engelking 2.3.22. For a continuous map `f : X → Y` into a Hausdorff space `Y`, the graph
`G(f)` is a closed subset of `X × Y`. -/
theorem isClosed_graphOf_of_continuous_of_t2Space {X Y : Type*} [TopologicalSpace X]
    [TopologicalSpace Y] [T2Space Y] {f : X → Y} (hf : Continuous f) :
    IsClosed (graphOf f) := by
  have hclosed : IsClosed (Function.graph f) := hf.isClosed_graph
  convert hclosed using 1
  ext ⟨x, y⟩
  simp [mem_graphOf, Function.graph, eq_comm]

end Engelking
