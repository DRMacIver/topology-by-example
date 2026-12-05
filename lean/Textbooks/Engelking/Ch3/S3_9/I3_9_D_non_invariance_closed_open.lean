import Engelking.Glossary.Ch3
open Set Topology
namespace Engelking

universe u

/-- Engelking 3.9.D.non-invariance-closed-open. Čech-completeness is not an invariant of closed
mappings onto Tychonoff spaces: some Čech-complete space is mapped by a closed mapping onto a
Tychonoff space that is not Čech-complete. The book cites this from Exercise 3.9.D(b) and
Problems 3.12.19(d) and 5.5.8(b), which come later, so the claim is a `Cited` hypothesis. -/
def Cited.exists_cechComplete_closedMapping_surjection_onto_non_cechComplete : Prop :=
  ∃ (X : Type u) (_ : TopologicalSpace X) (Y : Type u) (_ : TopologicalSpace Y)
    (f : X → Y),
    IsCechComplete X ∧ IsTychonoff Y ∧ ¬ IsCechComplete Y ∧
      Function.Surjective f ∧ IsClosedMapping f

/-- Engelking 3.9.D.non-invariance-closed-open. Čech-completeness is not an invariant of open
mappings onto Tychonoff spaces: some Čech-complete space is mapped by an open mapping onto a
Tychonoff space that is not Čech-complete. The book cites this from Exercise 3.9.D(b) and
Problems 3.12.19(d) and 5.5.8(b), which come later, so the claim is a `Cited` hypothesis. -/
def Cited.exists_cechComplete_openMapping_surjection_onto_non_cechComplete : Prop :=
  ∃ (X : Type u) (_ : TopologicalSpace X) (Y : Type u) (_ : TopologicalSpace Y)
    (f : X → Y),
    IsCechComplete X ∧ IsTychonoff Y ∧ ¬ IsCechComplete Y ∧
      Function.Surjective f ∧ IsOpenMapping f

end Engelking
