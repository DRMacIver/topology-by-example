/-
Adapted from DifferentialGeometry v1.0.0 for Topology by Example.
Keep only the vertex criterion for a subcomplex.
Modified by Codex (OpenAI) under the direction of David R. MacIver.
-/
module

public import Mathlib.Analysis.Convex.SimplicialComplex.Basic
public import Mathlib.Analysis.Normed.Module.Basic

public section

set_option autoImplicit false
noncomputable section
open Set
namespace DifferentialGeometry.Topology.SimplicialComplex
variable {E : Type} [NormedAddCommGroup E] [NormedSpace ℝ E]
  {K L : Geometry.SimplicialComplex ℝ E} (hLK : L ≤ K)
include hLK

theorem singleton_mem_subcomplex_iff_mem_space {p : E} (hp : {p} ∈ K.faces) :
    {p} ∈ L.faces ↔ p ∈ L.space := by
  constructor
  · intro h
    exact Geometry.SimplicialComplex.vertices_subset_space (K := L) h
  · intro h
    obtain ⟨s, hs, hpS⟩ := Geometry.SimplicialComplex.mem_space_iff.mp h
    exact L.down_closed hs
      (Finset.singleton_subset_iff.mpr ((K.vertex_mem_convexHull_iff hp (hLK hs)).mp hpS))
      (Finset.singleton_nonempty p)

end DifferentialGeometry.Topology.SimplicialComplex
