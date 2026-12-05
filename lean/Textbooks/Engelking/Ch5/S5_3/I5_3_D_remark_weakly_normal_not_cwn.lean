import Engelking.Glossary.Ch5
open Set Topology
namespace Engelking

universe u

/-- Engelking 5.3.D.remark-weakly-normal-not-cwn (cited: Problem 5.5.3(c)). There exist weakly paracompact normal
spaces which are not collectionwise normal. The book does not prove this in the text; it relies on the problem. -/
def Cited.exists_isWeaklyParacompact_isNormal_not_isCollectionwiseNormal.{w} : Prop :=
  ∃ (X : Type w) (_ : TopologicalSpace X), IsWeaklyParacompact X ∧ IsNormalSpace X ∧ ¬ IsCollectionwiseNormal X

end Engelking
