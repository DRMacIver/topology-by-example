import Engelking.Glossary.Ch1
open Set Topology
namespace Engelking

universe u

/-- Engelking 1.5.D.hausdorff-not-closed-open-invariant (cited from Alster's example, via
Chaber [1972]; not proved here). The class of Hausdorff spaces is not invariant under
closed-and-open mappings: there is a Hausdorff space mapped onto a non-Hausdorff space by a
closed-and-open mapping. -/
def Cited.exists_hausdorff_closedAndOpen_surjection_onto_non_hausdorff : Prop :=
  ∃ (X : Type u) (_ : TopologicalSpace X) (Y : Type u) (_ : TopologicalSpace Y)
    (f : X → Y),
    T2Space X ∧ ¬ T2Space Y ∧ Function.Surjective f ∧ IsClosedAndOpenMapping f

end Engelking
