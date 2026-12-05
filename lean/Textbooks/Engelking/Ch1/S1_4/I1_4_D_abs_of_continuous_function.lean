import Engelking.Glossary.Ch1
import Engelking.Ch1.S1_4.I1_4_D_composition_continuous

open Set Topology

namespace Engelking

universe u

/-- Engelking 1.4.D.abs-of-continuous-function. If `f : X → ℝ` is a continuous function on a
topological space `X`, then the function `x ↦ |f x|` is also continuous. -/
theorem continuous_abs_comp {X : Type u} [TopologicalSpace X] (f : X → ℝ) (hf : Continuous f) :
    Continuous (fun x => |f x|) := by
  -- `|f|` is the composite of `f` with the absolute value, which is continuous on `ℝ`.
  exact continuous_comp_of_continuous f (fun y : ℝ => |y|) hf continuous_abs

end Engelking
