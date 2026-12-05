import Engelking.Glossary.Ch5
import Engelking.Ch5.S5_2.I5_2_6
open Set Topology
namespace Engelking

universe u

/-- Engelking 5.3.D.remark-weakly-normal-countably-paracompact (cited: Theorem 5.2.6). Every weakly
paracompact normal space is countably paracompact. -/
def Cited.weaklyParacompact_normal_countablyParacompact : Prop :=
  ∀ (X : Type u) [TopologicalSpace X], IsWeaklyParacompact X → IsNormalSpace X →
    IsCountablyParacompact X

/-- Engelking 5.3.D.remark-weakly-normal-countably-paracompact (cited: Exercises 5.2.C(a) and 5.3.B(b)).
Normality cannot be dropped from the previous statement: some weakly paracompact space is not
countably paracompact. -/
def Cited.exists_weaklyParacompact_not_countablyParacompact : Prop :=
  ∃ (X : Type u) (_ : TopologicalSpace X), IsWeaklyParacompact X ∧ ¬ IsCountablyParacompact X

end Engelking
