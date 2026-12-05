import Engelking.Glossary.Ch2

open Set Topology

namespace Engelking

universe u

variable {X : Type u} [TopologicalSpace X]

/-- Engelking 2.1.D.closed-open-dense-subspace-facts. If a subspace `M` is closed in `X`, then a
subset of `M` is closed in `M` exactly when it is closed in `X`, as a subset of `X`. -/
theorem isClosed_iff_isClosed_image_val_of_isClosed {M : Set X} (hM : IsClosed M) (A : Set M) :
    IsClosed A ↔ IsClosed (Subtype.val '' A) :=
  -- the inclusion of a closed subspace is a closed embedding, and those preserve closedness of sets
  hM.isClosedEmbedding_subtypeVal.isClosed_iff_image_isClosed

/-- Engelking 2.1.D.closed-open-dense-subspace-facts. If a subspace `M` is closed in `X`, then for
every subset `A` of `M` the closure of `A` in `M`, viewed inside `X`, equals the closure of `A` in
`X`. -/
theorem image_val_closure_eq_closure_image_val_of_isClosed {M : Set X} (hM : IsClosed M)
    (A : Set M) :
    Subtype.val '' closure A = closure (Subtype.val '' A) :=
  -- closed embeddings commute with closure of images
  (hM.isClosedEmbedding_subtypeVal.closure_image_eq A).symm

/-- Engelking 2.1.D.closed-open-dense-subspace-facts. If a subspace `M` is open in `X`, then a
subset of `M` is open in `M` exactly when it is open in `X`, as a subset of `X`. -/
theorem isOpen_iff_isOpen_image_val_of_isOpen {M : Set X} (hM : IsOpen M) (A : Set M) :
    IsOpen A ↔ IsOpen (Subtype.val '' A) :=
  -- the inclusion of an open subspace is an open embedding, and those preserve openness of sets
  hM.isOpenEmbedding_subtypeVal.isOpen_iff_image_isOpen

/-- Engelking 2.1.D.closed-open-dense-subspace-facts. If a subspace `M` is dense in `X`, then a
subset of `M` is dense in `M` exactly when it is dense in `X`. -/
theorem dense_iff_dense_image_val_of_dense {M : Set X} (hM : Dense M) (A : Set M) :
    Dense A ↔ Dense (Subtype.val '' A) := by
  -- `A` is dense in `M` iff `M ⊆ closure (val '' A)`
  rw [Subtype.dense_iff]
  constructor
  · -- `M` is dense in `X`, so anything whose closure contains `M` is dense in `X`
    intro h
    exact dense_closure.1 (hM.mono h)
  · intro h x _
    -- `val '' A` is dense in `X`, so its closure is all of `X`
    rw [h.closure_eq]
    trivial

end Engelking
