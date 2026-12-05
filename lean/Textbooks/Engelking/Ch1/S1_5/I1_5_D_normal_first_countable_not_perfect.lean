import Engelking.Glossary.Ch1
open Set Topology
namespace Engelking

universe u

/-- Engelking 1.5.D.normal-first-countable-not-perfect (cited from Example 3.1.26, not proved
here). There is a normal space in which every one-point set is a `G_δ`-set, and which is not
perfectly normal. -/
def Cited.exists_normal_pointGδ_not_perfectlyNormal : Prop :=
  ∃ (X : Type u) (_ : TopologicalSpace X),
    IsNormalSpace X ∧ (∀ x : X, IsGδ ({x} : Set X)) ∧ ¬ IsPerfectlyNormal X

/-- Engelking 1.5.D.normal-first-countable-not-perfect (cited from Example 3.1.26, not proved
here; the strengthening noted in the parenthesis of the remark). There is a normal first-countable
space which is not perfectly normal. -/
def Cited.exists_normal_firstCountable_not_perfectlyNormal : Prop :=
  ∃ (X : Type u) (_ : TopologicalSpace X),
    IsNormalSpace X ∧ FirstCountable X ∧ ¬ IsPerfectlyNormal X

end Engelking
