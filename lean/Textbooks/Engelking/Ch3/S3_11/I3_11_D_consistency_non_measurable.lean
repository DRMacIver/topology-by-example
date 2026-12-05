import Engelking.Glossary.Ch3

open Set Topology

namespace Engelking

universe u

/-- Engelking 3.11.D.consistency-non-measurable (cited, from the Remark to Exercise 3.1.H(a)). The assumption
that every cardinal number is non-measurable is consistent with set theory. Lean cannot express consistency
(provability in ZFC is not formalized in Mathlib), so the Prop records the assumption whose consistency is
claimed. The consistency itself is a metamathematical claim and is not checked here. -/
def Cited.consistency_all_cardinals_non_measurable : Prop :=
  ∀ m : Cardinal.{u}, IsNonMeasurableCardinal m

/-- Engelking 3.11.D.consistency-non-measurable (cited, from the Remark to Exercise 3.1.H(a)). The stronger
assumption that no cardinal number is strongly inaccessible is consistent with set theory. As above, the Prop
records the assumption, and its consistency is not expressible in Mathlib. -/
def Cited.consistency_no_cardinal_strongly_inaccessible : Prop :=
  ∀ α : Ordinal.{u}, ¬ IsStronglyInaccessibleAleph α

end Engelking
