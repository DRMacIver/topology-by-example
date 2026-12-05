import Engelking.Glossary.Ch5
open Set Topology
namespace Engelking

universe w

/-- Engelking 5.3.D.remark-yasui (cited: Yasui [1967]). Let `X` be a regular space with a locally finite
closed cover `{F_s}` by strongly paracompact subspaces, such that the boundary (frontier) of each `F_s` in `X`
has the local Lindelöf property: every point of the boundary has a neighbourhood, within the boundary, whose
closure is a Lindelöf space. Then `X` is strongly paracompact. The book does not prove this in the text; it
relies on Yasui's result. -/
def Cited.isStronglyParacompact_of_locallyFinite_closedCover_boundary_locallyLindelof : Prop :=
  ∀ (X : Type w) [TopologicalSpace X] (S : Type w) (F : S → Set X),
    IsRegularSpace X →
    IsClosedCover F →
    LocallyFiniteFamily F →
    (∀ s, IsStronglyParacompact ↥(F s)) →
    (∀ s, ∀ x : ↥(frontier (F s)), ∃ U : Set ↥(frontier (F s)),
        IsNbhd x U ∧ IsLindelofSpace ↥(closure U)) →
    IsStronglyParacompact X

end Engelking
