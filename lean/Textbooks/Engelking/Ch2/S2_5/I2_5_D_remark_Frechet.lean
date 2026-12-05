import Engelking.Glossary.Ch2

open Set Topology

namespace Engelking

universe u

/-- Engelking 2.5.D.remark-Frechet (cited from Exercise 3.3.E(b), not proved here). The limit of an
inverse sequence of Fréchet spaces need not be a sequential space: there is an inverse sequence of
Fréchet spaces whose limit is not sequential. -/
def Cited.not_sequential_limit_of_frechet_inverseSequence : Prop :=
  ¬ ∀ (X : ℕ+ → Type u) [∀ i, TopologicalSpace (X i)] (S : InverseSequence X),
    (∀ i, IsFrechetSpace (X i)) → IsSequentialSpace S.Limit

end Engelking
