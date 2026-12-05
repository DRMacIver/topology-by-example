import Engelking.Glossary.Ch2
import Engelking.Ch1.S1_4.I1_4_1

open Set Topology

namespace Engelking

universe u

/-- A set of `ℝ^X` that is open in the topology of pointwise convergence is open in the topology of
uniform convergence. Equivalently, a pointwise-closed set is closed under uniform limits: a
pointwise neighbourhood of `f` contains a basic box constraining finitely many coordinates, and
a single `ε` works for all of them, so a function uniformly `ε`-close to `f` lies in the box. -/
private theorem isOpen_uniformTopologyFun_of_isOpen_pi {X : Type u} [TopologicalSpace X]
    {W : Set (X → ℝ)} (hW : IsOpen W) : IsOpen[uniformTopologyFun X] W := by
  rw [isOpen_uniformTopologyFun_iff]
  refine subset_antisymm ?_ subset_uniformClosureFun
  intro f hf hfW
  -- `W` is a pointwise neighbourhood of `f`: it contains a basic box around `f`.
  have hWn : W ∈ nhds f := hW.mem_nhds hfW
  rw [nhds_pi, Filter.mem_pi] at hWn
  obtain ⟨I, hI, t, ht, hsub⟩ := hWn
  -- For each coordinate, a radius `δ a` such that the `δ a`-ball around `f a` lies in `t a`.
  choose δ hδpos hδ using fun a => Metric.mem_nhds_iff.1 (ht a)
  -- A single radius works for all finitely many constrained coordinates.
  have hε : ∀ᶠ ε in nhdsWithin (0 : ℝ) (Ioi 0), ∀ a ∈ I, ε < δ a := by
    rw [Filter.eventually_all_finite hI]
    intro a _
    exact nhdsWithin_le_nhds (Iio_mem_nhds (hδpos a))
  obtain ⟨ε, hεpos, hεδ⟩ := (eventually_mem_nhdsWithin.and hε).exists
  -- `f` is a uniform limit of functions in the complement of `W`.
  obtain ⟨g, hgF, hfg⟩ := mem_uniformClosureFun_iff.1 hf ε hεpos
  have hgI : g ∈ I.pi t := by
    intro a ha
    refine hδ a (Metric.mem_ball.2 ?_)
    rw [Real.dist_eq, abs_sub_comm]
    exact (hfg a).trans (hεδ a ha)
  exact hgF (hsub hgI)

/-- Engelking 2.6.6. For every topological space `X`, the topology of uniform convergence on `ℝ^X`
is finer than the topology of pointwise convergence on `ℝ^X`. -/
theorem finer_uniformTopology_pointwiseTopology (X : Type u) [TopologicalSpace X] :
    Finer (uniformTopology X) (pointwiseTopology X ℝ) := by
  unfold Finer
  intro U hU
  change IsOpen[TopologicalSpace.induced (fun f : C(X, ℝ) => (f : X → ℝ)) Pi.topologicalSpace] U
    at hU
  obtain ⟨W, hW, rfl⟩ := isOpen_induced_iff.1 hU
  exact (isOpen_induced_iff (t := uniformTopologyFun X)).2
    ⟨W, isOpen_uniformTopologyFun_of_isOpen_pi hW, rfl⟩

end Engelking
