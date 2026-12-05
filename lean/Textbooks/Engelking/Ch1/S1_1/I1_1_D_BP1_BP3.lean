import Engelking.Glossary.Ch1

open Set Topology

namespace Engelking

universe u

variable {X : Type u} [TopologicalSpace X]

/-- Engelking 1.1.D.BP1-BP3. (BP1) In a neighbourhood system, each `B x` is non-empty and each of
its members contains `x`. -/
theorem isNbhdSystem_BP1 {B : X → Set (Set X)} (hB : IsNbhdSystem B) (x : X) :
    (B x).Nonempty ∧ ∀ U ∈ B x, x ∈ U := by
  -- Glossary bridge: `IsNbhdSystem.BP1`.
  exact hB.BP1 x

/-- Engelking 1.1.D.BP1-BP3. (BP2) In a neighbourhood system, if `x ∈ U` and `U ∈ B y`, then some
member of `B x` is contained in `U`. -/
theorem isNbhdSystem_BP2 {B : X → Set (Set X)} (hB : IsNbhdSystem B) {x y : X} {U : Set X}
    (hxU : x ∈ U) (hU : U ∈ B y) : ∃ V ∈ B x, V ⊆ U := by
  -- Glossary bridge: `IsNbhdSystem.BP2`.
  exact hB.BP2 hxU hU

/-- Engelking 1.1.D.BP1-BP3. (BP3) In a neighbourhood system, any two members of `B x` have a
common refinement in `B x`: some member of `B x` is contained in their intersection. -/
theorem isNbhdSystem_BP3 {B : X → Set (Set X)} (hB : IsNbhdSystem B) {x : X} {U₁ U₂ : Set X}
    (h₁ : U₁ ∈ B x) (h₂ : U₂ ∈ B x) : ∃ U ∈ B x, U ⊆ U₁ ∩ U₂ := by
  -- Glossary bridge: `IsNbhdSystem.BP3`.
  exact hB.BP3 h₁ h₂

end Engelking
