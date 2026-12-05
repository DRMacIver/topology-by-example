import Engelking.Glossary.Ch1
import Engelking.Ch1.S1_1.I1_1_11
open Set Topology
namespace Engelking

variable {X : Type*} [TopologicalSpace X]

/-- Engelking 1.1.12. The union of a locally finite indexed family of closed sets is closed. -/
theorem isClosed_iUnion_of_locallyFiniteFamily {S : Type*} {A : S → Set X}
    (hA : LocallyFiniteFamily A) (hclosed : ∀ s, IsClosed (A s)) :
    IsClosed (⋃ s, A s) := by
  -- By 1.1.11 the closure of the union is the union of the closures, which are the sets themselves.
  rw [← closure_eq_iff_isClosed, closure_iUnion_eq_iUnion_closure_of_locallyFiniteFamily A hA]
  exact Set.iUnion_congr fun s => (hclosed s).closure_eq

/-- Engelking 1.1.12. The union of a locally finite indexed family of clopen sets is clopen. -/
theorem isClopen_iUnion_of_locallyFiniteFamily {S : Type*} {A : S → Set X}
    (hA : LocallyFiniteFamily A) (hclopen : ∀ s, IsClopen (A s)) :
    IsClopen (⋃ s, A s) := by
  -- Closedness follows from the closed case, since each clopen set is closed.
  -- Openness holds because an arbitrary union of open sets is open.
  exact ⟨isClosed_iUnion_of_locallyFiniteFamily hA fun s => (hclopen s).isClosed,
    isOpen_iUnion fun s => (hclopen s).isOpen⟩

end Engelking
