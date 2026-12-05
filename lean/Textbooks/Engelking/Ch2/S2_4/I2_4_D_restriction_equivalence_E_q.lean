import Engelking.Glossary.Ch2
open Set Topology
namespace Engelking

universe u

/-- Engelking 2.4.D.restriction-equivalence-E-q. For a subset `A` of a set `X` with equivalence
relation `E`, the restriction `E|A` (the relation `(A × A) ∩ E` on `A`) is an equivalence relation
on `A`; the statement is that it is `Setoid.comap` of `E` along the inclusion of `A`. -/
theorem restriction_comap_val_rel_iff {X : Type u} (E : Setoid X) (A : Set X) (a b : A) :
    Setoid.comap (Subtype.val : A → X) E a b ↔ E (a : X) (b : X) :=
  -- Unfolding the comap relation gives exactly the relation `E` evaluated at the underlying points.
  Iff.rfl

/-- Engelking 2.4.D.restriction-equivalence-E-q. The restriction `E|A` of the equivalence relation
`E` to a subset `A` coincides with the equivalence relation `E(q|A)` determined by the natural
mapping `q : X → X/E` restricted to `A`. -/
theorem restriction_comap_val_eq_ker_natural {X : Type u} (E : Setoid X) (A : Set X) :
    Setoid.comap (Subtype.val : A → X) E =
      Setoid.ker (fun a : A => (Quotient.mk E (a : X) : Quotient E)) := by
  -- Two points of `A` are `E`-related exactly when they have the same class in `X/E`.
  ext a b
  show E (a : X) (b : X) ↔ (Quotient.mk E (a : X) : Quotient E) = Quotient.mk E (b : X)
  exact Quotient.eq.symm

end Engelking
