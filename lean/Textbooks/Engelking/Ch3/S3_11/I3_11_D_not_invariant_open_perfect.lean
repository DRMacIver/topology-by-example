import Engelking.Glossary.Ch3

open Set Topology

namespace Engelking

universe u

/-- Engelking 3.11.D.not-invariant-open-perfect. Realcompactness is not an invariant of open
mappings: some realcompact space is mapped by an open mapping onto a Tychonoff space that is not
realcompact. The book relies on Exercise 3.11.E, which comes later, so the claim is a `Cited`
hypothesis. -/
def Cited.exists_realcompact_openMapping_surjection_onto_non_realcompact : Prop :=
  ∃ (X : Type u) (_ : TopologicalSpace X) (Y : Type u) (_ : TopologicalSpace Y)
    (f : X → Y),
    IsRealcompactSpace X ∧ IsTychonoff Y ∧ ¬ IsRealcompactSpace Y ∧
      Function.Surjective f ∧ IsOpenMapping f

/-- Engelking 3.11.D.not-invariant-open-perfect. Realcompactness is not an invariant of perfect
mappings: some realcompact space is mapped by a perfect mapping onto a Tychonoff space that is not
realcompact. The book relies on Exercise 3.11.G, which comes later, so the claim is a `Cited`
hypothesis. -/
def Cited.exists_realcompact_perfectMapping_surjection_onto_non_realcompact : Prop :=
  ∃ (X : Type u) (_ : TopologicalSpace X) (Y : Type u) (_ : TopologicalSpace Y)
    (f : X → Y),
    IsRealcompactSpace X ∧ IsTychonoff Y ∧ ¬ IsRealcompactSpace Y ∧
      Function.Surjective f ∧ IsPerfectMapping f

end Engelking
