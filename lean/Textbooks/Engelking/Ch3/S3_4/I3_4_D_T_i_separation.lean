import Engelking.Glossary.Ch3
import Engelking.Ch2.S2_6.I2_6_4
open Set Topology
namespace Engelking

universe u v

/-- The evaluation-at-all-points map `f ↦ (f : X → Y)`. It is injective, and continuous from the
compact-open topology to the product topology, because each evaluation `f ↦ f x` is continuous for
the compact-open topology (the singleton `{x}` is compact). -/
private theorem coe_injective_compactOpen_continuous (X : Type u) (Y : Type v)
    [TopologicalSpace X] [TopologicalSpace Y] :
    Function.Injective (fun f : C(X, Y) => (f : X → Y)) ∧
      Continuous (fun f : C(X, Y) => (f : X → Y)) :=
  ⟨fun _ _ h => ContinuousMap.ext (fun x => congrFun h x),
    continuous_pi fun x => continuous_eval_const x⟩

/-- Engelking 3.4.D.T-i-separation, case `i = 0`. If `Y` is `T₀`, then `Y^X` with the
compact-open topology is `T₀`. -/
theorem t0Space_compactOpen (X : Type u) (Y : Type v) [TopologicalSpace X] [TopologicalSpace Y]
    [T0Space Y] :
    @T0Space C(X, Y) ContinuousMap.compactOpen := by
  obtain ⟨hi, hc⟩ := coe_injective_compactOpen_continuous X Y
  exact t0Space_of_injective_of_continuous hi hc

/-- Engelking 3.4.D.T-i-separation, case `i = 1`. If `Y` is `T₁`, then `Y^X` with the
compact-open topology is `T₁`. -/
theorem t1Space_compactOpen (X : Type u) (Y : Type v) [TopologicalSpace X] [TopologicalSpace Y]
    [T1Space Y] :
    @T1Space C(X, Y) ContinuousMap.compactOpen := by
  obtain ⟨hi, hc⟩ := coe_injective_compactOpen_continuous X Y
  exact t1Space_of_injective_of_continuous hi hc

/-- Engelking 3.4.D.T-i-separation, case `i = 2`. If `Y` is Hausdorff (`T₂`), then `Y^X` with the
compact-open topology is Hausdorff. -/
theorem t2Space_compactOpen (X : Type u) (Y : Type v) [TopologicalSpace X] [TopologicalSpace Y]
    [T2Space Y] :
    @T2Space C(X, Y) ContinuousMap.compactOpen := by
  obtain ⟨hi, hc⟩ := coe_injective_compactOpen_continuous X Y
  exact T2Space.of_injective_continuous hi hc

end Engelking
