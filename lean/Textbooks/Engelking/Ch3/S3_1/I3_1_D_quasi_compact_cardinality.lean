import Engelking.Glossary.Ch3
open Set Topology
namespace Engelking

universe u

/-- Engelking 3.1.D.quasi-compact-cardinality (cited from Exercise 3.1.F(a), not proved here). For
every infinite quasi-compact `T₁`-space `X`, the cardinality of `X` is at most `exp ψ(X)`, where
`exp κ = 2 ^ κ` and `ψ(X)` is the pseudocharacter of `X` (`pseudocharacter`, from 3.1.F(a)-def). -/
def Cited.card_le_exp_pseudocharacter : Prop :=
  ∀ (X : Type u) [TopologicalSpace X], Infinite X → CompactSpace X → T1Space X →
    Cardinal.mk X ≤ (2 : Cardinal.{u}) ^ pseudocharacter X

end Engelking
