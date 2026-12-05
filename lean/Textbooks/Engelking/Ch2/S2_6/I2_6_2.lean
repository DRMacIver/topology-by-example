import Engelking.Glossary.Ch2
import Engelking.Ch1.S1_4.I1_4_7
open Set Topology
namespace Engelking

universe u

/-- Engelking 2.6.2. For every topological space `X`, the set of maps `f : X → ℝ` with values in
the closed unit interval (the set `I^X` inside `ℝ^X = C(X, ℝ)`) is closed in `ℝ^X` with the
topology of uniform convergence. -/
theorem isClosed_unitInterval_maps_uniformTopology {X : Type u} [TopologicalSpace X] :
    IsClosed[uniformTopology X] {f : C(X, ℝ) | ∀ x, f x ∈ Icc (0 : ℝ) 1} := by
  -- A set is closed iff it contains the closure; the closure is the set of uniform limits
  -- of sequences in it (formula (1)).
  refine @isClosed_of_closure_subset C(X, ℝ) (uniformTopology X) _ ?_
  intro f hf
  rw [closure_uniformTopology] at hf
  obtain ⟨fi, hfi, hlim⟩ := hf
  -- The approximating maps are `I`-valued, so the uniform limit is `I`-valued by 1.4.7.
  let F : ℕ → X → unitInterval := fun i x => ⟨fi i x, hfi i x⟩
  have hF : ∀ i, Continuous (F i) := fun i =>
    Continuous.subtype_mk (fi i).continuous (fun x => hfi i x)
  obtain ⟨h, _, hh⟩ := exists_continuous_unitInterval_of_isUniformLimitI (g := ⇑f) hF hlim
  show ∀ x, f x ∈ Icc (0 : ℝ) 1
  intro x
  rw [← hh x]
  exact (h x).2

end Engelking
