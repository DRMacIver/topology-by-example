import Engelking.Glossary.Ch2

open Set Topology

namespace Engelking

universe u

/-- Engelking 2.3.D.projections-open. For a nonempty box `∏_{s∈S} W_s` in a Cartesian product, the
image of the box under the projection onto a fixed coordinate `s₀` is the factor `W_{s₀}`. -/
theorem image_projection_pi_eq {S : Type*} {X : S → Type*} (W : ∀ s, Set (X s)) (s₀ : S)
    (hne : (Set.pi univ W).Nonempty) :
    (fun x : ∀ s, X s => x s₀) '' Set.pi univ W = W s₀ :=
  -- Evaluation at `s₀` maps the box onto its `s₀`-th factor, because the box is nonempty.
  Set.eval_image_pi (Set.mem_univ s₀) hne

/-- Engelking 2.3.D.projections-open. Each projection of a Cartesian product onto a coordinate
factor is an open mapping (continuous and sending open sets to open sets). -/
theorem isOpenMapping_projection {S : Type*} {X : S → Type*} [∀ s, TopologicalSpace (X s)] (s : S) :
    IsOpenMapping (fun x : ∀ s, X s => x s) :=
  -- Continuity is `continuous_apply`; openness of the projection is Mathlib's `isOpenMap_eval`.
  isOpenMapping_iff.2 ⟨continuous_apply s, isOpenMap_eval s⟩

end Engelking
