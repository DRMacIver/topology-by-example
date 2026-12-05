import Engelking.Glossary.Ch8
import Engelking.Ch8.S8_1.I8_1_12
import Engelking.Ch8.S8_2.I8_2_5
open Set Topology
namespace Engelking

universe u v

/-- Engelking 8.2.6. Let `X` be a Hausdorff space and let `Y` carry the topology induced by a uniformity `𝒰`.
The topology on `Y^X = C(X, Y)` induced by the uniformity of uniform convergence on compacta coincides with the
compact-open topology. -/
theorem topOfUniformity_compactConvergence_eq_compactOpen {X : Type u} [TopologicalSpace X] [T2Space X]
    {Y : Type v} [TopologicalSpace Y] {U : Set (Set (Y × Y))} (hU : IsUniformity U)
    (hY : InducedBy U (inferInstance : TopologicalSpace Y)) :
    topOfUniformity (uniformityOfCompactConvergence (X := X) U)
        (isUniformity_uniformityOfCompactConvergence (X := X) hU) =
      (ContinuousMap.compactOpen : TopologicalSpace C(X, Y)) := by
  -- The topology of `Y` is the one induced by `𝒰`, so we may identify it with that of the uniform space `(Y, 𝒰)`.
  have hYt : (inferInstance : TopologicalSpace Y) = hU.uniformSpace.toTopologicalSpace :=
    TopologicalSpace.ext_iff.2 fun G => (hY G).trans (inducedBy_topOfUniformity hU G).symm
  subst hYt
  -- Both uniformities on `C(X, Y)` have the same entourage filter (the book's uniform convergence on compacta).
  have hcore : (@isUniformity_uniformityOfCompactConvergence X _ Y hU.uniformSpace.toTopologicalSpace U hU).core =
      (@ContinuousMap.compactConvergenceUniformSpace X Y _ hU.uniformSpace).toCore := by
    apply UniformSpace.Core.ext
    exact (uniformity_compactConvergence_eq hU).symm
  rw [(@isUniformity_uniformityOfCompactConvergence X _ Y hU.uniformSpace.toTopologicalSpace U hU).topOfUniformity_eq,
    hcore]
  exact (UniformSpace.toCore_toTopologicalSpace _).trans rfl

end Engelking
