import Engelking.Glossary.Ch2
import Engelking.Ch1.S1_5.I1_5_4

open Set Topology

namespace Engelking

universe u v

/-- Engelking 2.5.1. The limit of an inverse system of Hausdorff spaces, realised as the set of its
threads inside the Cartesian product of the spaces, is a closed subset of that product. -/
theorem isClosed_threads_of_t2 {Idx : Type v} [Preorder Idx] {X : Idx → Type u}
    [∀ σ, TopologicalSpace (X σ)] [∀ σ, T2Space (X σ)] (S : InverseSystem Idx X) :
    IsClosed {x : ∀ σ, X σ | S.IsThread x} := by
  -- A point is a thread when, for every pair `ρ ≤ σ`, the bonding map sends its `σ`-coordinate
  -- to its `ρ`-coordinate. Each such condition is the agreement set of two continuous maps into a
  -- Hausdorff space, hence closed; the thread set is an intersection of these closed sets.
  have hset : {x : ∀ σ, X σ | S.IsThread x} =
      ⋂ σ, ⋂ ρ, ⋂ (_ : ρ ≤ σ), {x : ∀ σ, X σ | S.bond σ ρ (x σ) = x ρ} := by
    ext x
    simp only [mem_ofPred_eq, mem_iInter]
    exact Iff.rfl
  rw [hset]
  refine isClosed_iInter fun σ => isClosed_iInter fun ρ => isClosed_iInter fun hρ => ?_
  exact isClosed_eq ((S.continuous_bond σ ρ hρ).comp (continuous_apply σ))
    (continuous_apply ρ)

end Engelking
