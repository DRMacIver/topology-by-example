/-
Adapted from DifferentialGeometry v1.0.0 for Topology by Example.
Keep only the identification of the plane unit sphere with the circle.
Modified by Codex (OpenAI) under the direction of David R. MacIver.
-/
module

public import Mathlib.Analysis.InnerProductSpace.PiL2
public import Mathlib.Analysis.Complex.Circle

@[expose] public section

namespace DifferentialGeometry.Topology.Surface

open Metric

noncomputable def sphereTwoCircleHomeomorph :
    Metric.sphere (0 : EuclideanSpace ℝ (Fin 2)) 1 ≃ₜ Circle :=
  (Complex.orthonormalBasisOneI.repr.toHomeomorph.subtype fun z => by
    change z ∈ Metric.sphere (0 : ℂ) 1 ↔ Complex.orthonormalBasisOneI.repr z ∈ Metric.sphere 0 1
    rw [mem_sphere_zero_iff_norm, mem_sphere_zero_iff_norm,
      Complex.orthonormalBasisOneI.repr.norm_map]).symm


end DifferentialGeometry.Topology.Surface
