import Engelking.Glossary.Ch3
import Engelking.Ch3.S3_9.I3_9_3
open Set Topology
namespace Engelking

universe u

/-- Engelking 3.9.4. In a Čech-complete space, the intersection of a sequence of dense open
subsets is dense. A corollary of the Baire category property of Čech-complete spaces (3.9.3). -/
theorem dense_iInter_of_isOpen_of_isDense_of_isCechComplete {X : Type u} [TopologicalSpace X]
    (hX : IsCechComplete X) (G : ℕ → Set X) (hopen : ∀ n, IsOpen (G n))
    (hdense : ∀ n, Dense (G n)) :
    Dense (⋂ n, G n) := by
  -- The complements `(G n)ᶜ` are nowhere dense: they are closed, and their interior is
  -- the complement of the closure of the dense set `G n`, which is empty.
  have hnd : ∀ n, NowhereDense ((G n)ᶜ) := by
    intro n
    rw [NowhereDense, coDense_iff_interior_eq_empty, (hopen n).isClosed_compl.closure_eq,
      interior_compl, (hdense n).closure_eq, compl_univ]
  -- By the Baire category theorem (3.9.3), the union of the complements is co-dense.
  have h := cechComplete_coDense_iUnion_nowhereDense hX (fun n => (G n)ᶜ) hnd
  rw [coDense_iff_dense_compl, compl_iUnion] at h
  simpa only [compl_compl] using h

end Engelking
