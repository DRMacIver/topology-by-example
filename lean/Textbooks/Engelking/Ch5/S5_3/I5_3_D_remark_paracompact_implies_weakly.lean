import Engelking.Glossary.Ch5
open Set Topology
namespace Engelking

universe u

/-- Engelking 5.3.D.remark-paracompact-implies-weakly. Every paracompact space is weakly paracompact. -/
theorem isWeaklyParacompact_of_isParacompact {X : Type u} [TopologicalSpace X]
    (h : IsParacompact X) : IsWeaklyParacompact X := by
  -- Same Hausdorff property and refinements; a locally finite refinement is point-finite,
  -- which is the glossary bridge `IsParacompact.isWeaklyParacompact`.
  exact IsParacompact.isWeaklyParacompact h

/-- Engelking 5.3.D.remark-paracompact-implies-weakly (cited: Example 5.3.4 and Problem 5.5.3(c)).
The converse fails: some weakly paracompact space is not paracompact. -/
def Cited.exists_isWeaklyParacompact_not_isParacompact.{w} : Prop :=
  ∃ (X : Type w) (_ : TopologicalSpace X), IsWeaklyParacompact X ∧ ¬ IsParacompact X

end Engelking
