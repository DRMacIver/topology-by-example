import Engelking.Glossary.Ch1
open Set Topology
namespace Engelking

universe u

variable {X : Type u} [TopologicalSpace X]

/-- Engelking 1.3.5. Density of a set, characterised by meeting every non-empty open set. -/
theorem dense_iff_forall_isOpen_nonempty_exists_mem_mem (A : Set X) :
    Dense A ↔ ∀ U : Set X, IsOpen U → U.Nonempty → ∃ x, x ∈ U ∧ x ∈ A := by
  -- Mathlib's `dense_iff_inter_open` is exactly this, with the intersection written as a set.
  rw [dense_iff_inter_open]
  rfl

/-- Engelking 1.3.5. Co-density of a set, characterised by every non-empty open set
containing a point outside the set. -/
theorem coDense_iff_forall_isOpen_nonempty_exists_mem_compl (A : Set X) :
    Engelking.CoDense A ↔ ∀ U : Set X, IsOpen U → U.Nonempty → ∃ x, x ∈ U ∧ x ∈ Aᶜ := by
  -- Co-dense means the complement is dense; then apply the density case.
  rw [coDense_iff_dense_compl, dense_iff_inter_open]
  rfl

/-- Engelking 1.3.5. Nowhere density of a set, characterised by every non-empty open set
containing a non-empty open subset disjoint from the set. -/
theorem nowhereDense_iff_forall_isOpen_nonempty_exists_open_subset_disjoint (A : Set X) :
    Engelking.NowhereDense A ↔
      ∀ U : Set X, IsOpen U → U.Nonempty →
        ∃ V : Set X, IsOpen V ∧ V.Nonempty ∧ V ⊆ U ∧ Disjoint V A := by
  constructor
  · intro h U hU hne
    -- Nowhere dense: `(closure A)ᶜ` is dense, so `U` meets it.
    have hd : Dense (closure A)ᶜ := coDense_iff_dense_compl.1 h
    obtain ⟨x, hxU, hxc⟩ := dense_iff_inter_open.1 hd U hU hne
    -- Take `V = U \ closure A`: open, non-empty, inside `U`, and missing `A`.
    refine ⟨U ∩ (closure A)ᶜ, hU.inter isClosed_closure.isOpen_compl, ⟨x, hxU, hxc⟩,
      inter_subset_left, ?_⟩
    exact Set.disjoint_left.2 fun y hy hyA => hy.2 (subset_closure hyA)
  · intro H
    -- Show `(closure A)ᶜ` is dense by checking it meets every non-empty open `U`.
    have hd : Dense (closure A)ᶜ := by
      refine dense_iff_inter_open.2 fun U hU hne => ?_
      obtain ⟨V, hV, ⟨x, hxV⟩, hVU, hVA⟩ := H U hU hne
      have hxc : x ∉ closure A := fun hc => by
        obtain ⟨y, hyV, hyA⟩ := mem_closure_iff.1 hc V hV hxV
        exact Set.disjoint_left.1 hVA hyV hyA
      exact ⟨x, hVU hxV, hxc⟩
    exact coDense_iff_dense_compl.2 hd

end Engelking
