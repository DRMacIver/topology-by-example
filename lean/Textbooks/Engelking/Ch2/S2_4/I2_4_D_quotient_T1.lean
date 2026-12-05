import Engelking.Glossary.Ch2

open Set Topology

namespace Engelking

universe u

/-- Engelking 2.4.D.quotient-T1. The quotient space of a topological space by an equivalence
relation is a `T₁`-space exactly when every equivalence class is a closed subset of the original
space. -/
theorem t1Space_quotient_iff_isClosed_classes {X : Type u} [TopologicalSpace X] (E : Setoid X) :
    T1Space (Quotient E) ↔ ∀ x : X, IsClosed {y : X | E x y} := by
  -- The class of `x` is the preimage of the point `[x]` under the quotient map `q`.
  have hpre : ∀ x : X, (Quotient.mk E) ⁻¹' {Quotient.mk E x} = {y : X | E x y} := by
    intro x
    ext y
    simp only [mem_preimage, mem_singleton_iff, Quotient.eq]
    exact ⟨fun h => Setoid.symm h, fun h => Setoid.symm h⟩
  constructor
  · -- `T₁` makes each point closed; pull back along the continuous map `q`.
    intro h x
    rw [← hpre x]
    exact (isClosed_singleton (x := Quotient.mk E x)).preimage continuous_quotient_mk'
  · -- Points are closed in the quotient iff their preimages (classes) are closed.
    intro h
    refine ⟨fun q => ?_⟩
    obtain ⟨x, rfl⟩ := Quotient.exists_rep q
    have hc : IsClosed ((Quotient.mk E) ⁻¹' {Quotient.mk E x}) := by
      rw [hpre x]
      exact h x
    exact isQuotientMap_quotient_mk'.isClosed_preimage.1 hc

end Engelking
