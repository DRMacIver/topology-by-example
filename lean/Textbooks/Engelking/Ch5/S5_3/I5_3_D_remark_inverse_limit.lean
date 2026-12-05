import Engelking.Glossary.Ch5
open Set Topology
namespace Engelking

universe u

/-- Engelking 5.3.D.remark-inverse-limit (cited: Problem 5.5.4(c)). The limit of an inverse sequence of
weakly paracompact spaces need not be weakly paracompact: there is an inverse sequence `S` indexed by the
positive integers, with every term weakly paracompact, whose limit `S.Limit` is not weakly paracompact. -/
def Cited.exists_inverseSequence_limit_not_isWeaklyParacompact : Prop :=
  ∃ (X : ℕ+ → Type u) (_ : ∀ i, TopologicalSpace (X i)) (S : InverseSequence X),
    (∀ i, IsWeaklyParacompact (X i)) ∧ ¬ IsWeaklyParacompact S.Limit

end Engelking
