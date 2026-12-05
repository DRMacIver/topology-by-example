import Engelking.Glossary.Ch1
import Engelking.Ch1.S1_5.I1_5_20
open Set Topology
namespace Engelking

universe u

/-- Engelking 1.5.D.closed-mapping-invariant-axioms. The property of being `T₁` is preserved by
closed mappings onto. -/
theorem t1Space_of_isClosedMapping_surjective' {X Y : Type u} [TopologicalSpace X]
    [TopologicalSpace Y] (f : X → Y) (hf : IsClosedMapping f) (hsurj : Function.Surjective f)
    (hX : T1Space X) : T1Space Y :=
  -- Same argument as 1.5.20: singletons are images of closed singletons.
  t1Space_of_isClosedMapping_surjective X Y f hf hsurj hX

/-- Engelking 1.5.D.closed-mapping-invariant-axioms. The property of being normal (`T₄`, including
`T₁`) is preserved by closed mappings onto. -/
theorem isNormalSpace_of_isClosedMapping_surjective' {X Y : Type u} [TopologicalSpace X]
    [TopologicalSpace Y] (f : X → Y) (hf : IsClosedMapping f) (hsurj : Function.Surjective f)
    (hX : IsNormalSpace X) : IsNormalSpace Y :=
  -- Pull back the disjoint closed sets, separate them, and push the separating sets down.
  isNormalSpace_of_isClosedMapping_surjective X Y f hf hsurj hX

/-- Engelking 1.5.D.closed-mapping-invariant-axioms. The property of being perfectly normal is
preserved by closed mappings onto. -/
theorem isPerfectlyNormal_of_isClosedMapping_surjective' {X Y : Type u} [TopologicalSpace X]
    [TopologicalSpace Y] (f : X → Y) (hf : IsClosedMapping f) (hsurj : Function.Surjective f)
    (hX : IsPerfectlyNormal X) : IsPerfectlyNormal Y :=
  -- Normality transfers as above, and each closed set is an intersection of countably many
  -- open sets obtained by pushing down the open sets that cut out its preimage.
  isPerfectlyNormal_of_isClosedMapping_surjective X Y f hf hsurj hX

/-- Engelking 1.5.D.closed-mapping-invariant-axioms (the "only" part, cited, not proved here). The
property of being `T₀` is not preserved by closed mappings onto: some `T₀` space is mapped onto a
non-`T₀` space by a closed mapping. -/
def Cited.exists_T0_closedMapping_surjection_onto_non_T0 : Prop :=
  ∃ (X : Type u) (_ : TopologicalSpace X) (Y : Type u) (_ : TopologicalSpace Y)
    (f : X → Y),
    T0Space X ∧ ¬ T0Space Y ∧ Function.Surjective f ∧ IsClosedMapping f

/-- Engelking 1.5.D.closed-mapping-invariant-axioms (the "only" part, cited, not proved here). The
property of being Hausdorff (`T₂`) is not preserved by closed mappings onto: some Hausdorff space is
mapped onto a non-Hausdorff space by a closed mapping. -/
def Cited.exists_T2_closedMapping_surjection_onto_non_T2 : Prop :=
  ∃ (X : Type u) (_ : TopologicalSpace X) (Y : Type u) (_ : TopologicalSpace Y)
    (f : X → Y),
    T2Space X ∧ ¬ T2Space Y ∧ Function.Surjective f ∧ IsClosedMapping f

/-- Engelking 1.5.D.closed-mapping-invariant-axioms (the "only" part, cited, not proved here). The
property of being regular (`T₃`) is not preserved by closed mappings onto. -/
def Cited.exists_regular_closedMapping_surjection_onto_non_regular : Prop :=
  ∃ (X : Type u) (_ : TopologicalSpace X) (Y : Type u) (_ : TopologicalSpace Y)
    (f : X → Y),
    IsRegularSpace X ∧ ¬ IsRegularSpace Y ∧ Function.Surjective f ∧ IsClosedMapping f

/-- Engelking 1.5.D.closed-mapping-invariant-axioms (the "only" part, cited, not proved here). The
property of being Tychonoff (`T₃½`) is not preserved by closed mappings onto. -/
def Cited.exists_tychonoff_closedMapping_surjection_onto_non_tychonoff : Prop :=
  ∃ (X : Type u) (_ : TopologicalSpace X) (Y : Type u) (_ : TopologicalSpace Y)
    (f : X → Y),
    IsTychonoff X ∧ ¬ IsTychonoff Y ∧ Function.Surjective f ∧ IsClosedMapping f

end Engelking
