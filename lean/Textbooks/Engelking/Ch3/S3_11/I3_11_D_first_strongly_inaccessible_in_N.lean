import Engelking.Glossary.Ch3

open Set Topology

namespace Engelking

universe u

/-- Engelking 3.11.D.first-strongly-inaccessible-in-N (cited, not proved in the book). The first strongly
inaccessible cardinal belongs to the class `𝒩` of non-measurable cardinals. Read as: for every ordinal `α` such
that `ℵ_α` is strongly inaccessible and no smaller `ℵ_β` is, the cardinal `ℵ_α` is non-measurable. The
book gives no reference beyond "one can also prove". -/
def Cited.first_strongly_inaccessible_mem_nonMeasurableCardinals : Prop :=
  ∀ α : Ordinal.{u}, IsStronglyInaccessibleAleph α →
    (∀ β : Ordinal.{u}, β < α → ¬ IsStronglyInaccessibleAleph β) →
      Cardinal.aleph α ∈ nonMeasurableCardinals.{u}

end Engelking
