import Engelking.Glossary.Ch1

open Set Topology

namespace Engelking

variable {X : Type*} [TopologicalSpace X]

/-- Engelking 1.1.D.O1'-O3'. The empty set is open. -/
theorem isOpen_empty_space : IsOpen (∅ : Set X) :=
  isOpen_empty

/-- Engelking 1.1.D.O1'-O3'. The whole space is open. -/
theorem isOpen_univ_space : IsOpen (univ : Set X) :=
  isOpen_univ

/-- Engelking 1.1.D.O1'-O3'. The intersection of two open sets is open. -/
theorem isOpen_inter_of_isOpen {U V : Set X} (hU : IsOpen U) (hV : IsOpen V) :
    IsOpen (U ∩ V) :=
  hU.inter hV

/-- Engelking 1.1.D.O1'-O3'. The union of any indexed family of open sets is open. -/
theorem isOpen_iUnion_of_isOpen {ι : Type*} (U : ι → Set X) (h : ∀ i, IsOpen (U i)) :
    IsOpen (⋃ i, U i) :=
  isOpen_iUnion h

end Engelking
