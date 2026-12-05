import Engelking.Glossary.Ch3
open Set Topology
namespace Engelking

universe u

/-- Engelking 3.9.D.countability-essential-remark (cited from Exercise 3.9.D(a), not proved here). Countability
cannot be dropped from Theorem 3.9.8: there is an uncountable family of Čech-complete spaces whose Cartesian
product is not Čech-complete. -/
def Cited.countability_essential_in_pi_theorem : Prop :=
  ∃ (ι : Type u) (_ : ¬ Countable ι) (X : ι → Type u) (_ : ∀ i, TopologicalSpace (X i)),
    (∀ i, IsCechComplete (X i)) ∧ ¬ IsCechComplete (∀ i, X i)

/-- Engelking 3.9.D.countability-essential-remark (cited from Exercise 3.9.D(a), not proved here). The conclusion
of Corollary 3.9.9 (limits of inverse sequences of Čech-complete spaces are Čech-complete) does not extend to
arbitrary inverse systems: there is an inverse system of Čech-complete spaces, over some directed set, whose limit
is not Čech-complete. The systems are those of §2.5, as formalized by `Engelking.InverseSystem`. -/
def Cited.corollary_fails_for_arbitrary_inverse_systems : Prop :=
  ∃ (Idx : Type u) (_ : Preorder Idx) (X : Idx → Type u) (_ : ∀ σ, TopologicalSpace (X σ))
    (S : InverseSystem Idx X),
    (∀ σ, IsCechComplete (X σ)) ∧ ¬ IsCechComplete S.Limit

end Engelking
