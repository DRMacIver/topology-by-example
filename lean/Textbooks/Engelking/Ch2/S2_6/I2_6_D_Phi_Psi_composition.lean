import Engelking.Glossary.Ch2

open Set Topology

namespace Engelking

universe u

/-- Engelking 2.6.D.Phi-Psi-composition. For continuous `g : Y → Z` and any `f ∈ Y^X`, the induced
map `Φ_g` sends `f` to the composite `g ∘ f`, which is the composition operation `Σ(g, f)`. -/
theorem Phi_eq_comp {X : Type u} {Y : Type u} {Z : Type u}
    [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z]
    (g : C(Y, Z)) (f : C(X, Y)) :
    ⇑(Phi g f) = ⇑g ∘ ⇑f := by
  -- `Phi g` is post-composition with `g`, which is exactly `ContinuousMap.comp`.
  rfl

/-- Engelking 2.6.D.Phi-Psi-composition. For continuous `h : T → X` and any `f ∈ Y^X`, the induced
map `Ψ_h` sends `f` to the composite `f ∘ h`, which is the composition operation `Σ(f, h)`. -/
theorem Psi_eq_comp {X : Type u} {Y : Type u} {T : Type u}
    [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace T]
    (h : C(T, X)) (f : C(X, Y)) :
    ⇑(Psi h f) = ⇑f ∘ ⇑h := by
  -- `Psi h` is pre-composition with `h`, which is exactly `ContinuousMap.comp`.
  rfl

end Engelking
