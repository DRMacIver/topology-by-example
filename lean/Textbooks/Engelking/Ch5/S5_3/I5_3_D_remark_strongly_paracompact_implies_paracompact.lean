import Engelking.Glossary.Ch5
open Set Topology
namespace Engelking

universe u

/-- Engelking 5.3.D.remark-strongly-paracompact-implies-paracompact (cited: Exercise 5.3.F(b) and Exercise 6.1.E).
Every strongly paracompact space is paracompact. The book does not prove this in the text. -/
def Cited.isParacompact_of_isStronglyParacompact : Prop :=
  ∀ (X : Type u) [TopologicalSpace X], IsStronglyParacompact X → IsParacompact X

/-- Engelking 5.3.D.remark-strongly-paracompact-implies-paracompact (cited: Exercise 5.3.F(b) and Exercise 6.1.E).
The converse fails: some paracompact space is not strongly paracompact. The book does not prove this in the text. -/
def Cited.exists_isParacompact_not_isStronglyParacompact : Prop :=
  ∃ (X : Type u) (_ : TopologicalSpace X), IsParacompact X ∧ ¬ IsStronglyParacompact X

/-- Engelking 5.3.D.remark-strongly-paracompact-implies-paracompact (a consequence, with the cited fact as a
hypothesis). A strongly paracompact space is normal: it is paracompact by the cited fact, and paracompact
Hausdorff spaces are normal. -/
theorem isNormalSpace_of_isStronglyParacompact
    (hcited : Cited.isParacompact_of_isStronglyParacompact.{u}) :
    ∀ (X : Type u) [TopologicalSpace X], IsStronglyParacompact X → IsNormalSpace X := by
  intro X _ hX
  -- Strongly paracompact gives paracompact by the cited fact; paracompact Hausdorff spaces are normal.
  obtain ⟨h2, hpar⟩ := (isParacompact_iff.1 (hcited X hX))
  rw [isNormalSpace_iff]
  exact ⟨inferInstance, inferInstance⟩

end Engelking
