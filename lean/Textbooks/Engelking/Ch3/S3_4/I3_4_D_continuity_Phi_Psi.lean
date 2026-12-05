import Engelking.Glossary.Ch3
open Set Topology
namespace Engelking

universe u

/-- Engelking 3.4.D.continuity-Phi-Psi, part (1). For a continuous map `g : Y → Z`, the map
`Φ_g : Y^X → Z^X` (post-composition with `g`) is continuous, where both function spaces carry
the compact-open topology (the default instance on `C(·, ·)`). -/
theorem continuous_Phi_compactOpen {X Y Z : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    [TopologicalSpace Z] (g : C(Y, Z)) :
    Continuous (Phi (X := X) g) :=
  -- Post-composition with a continuous map is continuous for the compact-open topology.
  ContinuousMap.continuous_postcomp g

/-- Engelking 3.4.D.continuity-Phi-Psi, part (2). For a continuous map `h : T → X` into a
`T₂`-space `X`, the map `Ψ_h : Y^X → Y^T` (pre-composition with `h`) is continuous, where both
function spaces carry the compact-open topology. -/
theorem continuous_Psi_compactOpen {X Y T : Type u} [TopologicalSpace X] [T2Space X]
    [TopologicalSpace Y] [TopologicalSpace T] (h : C(T, X)) :
    Continuous (Psi (Y := Y) h) :=
  -- Pre-composition with a continuous map is continuous for the compact-open topology.
  ContinuousMap.continuous_precomp (Z := Y) h

end Engelking
