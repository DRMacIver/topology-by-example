import Engelking.Glossary.Ch1
open Set Topology
namespace Engelking

universe u

/-- Engelking 1.4.D.invariant-inverse-invariant-relations. A property `P` is an inverse invariant of
a class `M` of mappings exactly when its negation is an invariant of `M`. -/
theorem isInverseInvariantOf_iff_isInvariantOf_not (P : SpaceProperty.{u}) (M : MapClass.{u}) :
    IsInverseInvariantOf P M ↔ IsInvariantOf (fun (X : Type u) [TopologicalSpace X] => ¬ P X) M := by
  unfold IsInverseInvariantOf IsInvariantOf
  constructor
  · -- Given `¬P X` and `P Y` for `f : X → Y`, the inverse invariance gives `P X`: contradiction.
    intro h X Y _ _ f hM hc hs hX hY
    exact hX (h X Y f hM hc hs hY)
  · -- The contrapositive of "`¬P X` implies `¬P Y`" is "`P Y` implies `P X`".
    intro h X Y _ _ f hM hc hs hY
    by_contra hX
    exact h X Y f hM hc hs hX hY

/-- Engelking 1.4.D.invariant-inverse-invariant-relations. If `M₁` is contained in `M₂`, then every
invariant of `M₂` is an invariant of `M₁`. -/
theorem isInvariantOf_of_subclass (P : SpaceProperty.{u}) (M₁ M₂ : MapClass.{u})
    (hM : ∀ (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] (f : X → Y),
      M₁ X Y f → M₂ X Y f)
    (h : IsInvariantOf P M₂) : IsInvariantOf P M₁ := by
  unfold IsInvariantOf at *
  intro X Y _ _ f hf hc hs hP
  exact h X Y f (hM X Y f hf) hc hs hP

/-- Engelking 1.4.D.invariant-inverse-invariant-relations. If `M₁` is contained in `M₂`, then every
inverse invariant of `M₂` is an inverse invariant of `M₁`. -/
theorem isInverseInvariantOf_of_subclass (P : SpaceProperty.{u}) (M₁ M₂ : MapClass.{u})
    (hM : ∀ (X Y : Type u) [TopologicalSpace X] [TopologicalSpace Y] (f : X → Y),
      M₁ X Y f → M₂ X Y f)
    (h : IsInverseInvariantOf P M₂) : IsInverseInvariantOf P M₁ := by
  unfold IsInverseInvariantOf at *
  intro X Y _ _ f hf hc hs hY
  exact h X Y f (hM X Y f hf) hc hs hY

end Engelking
