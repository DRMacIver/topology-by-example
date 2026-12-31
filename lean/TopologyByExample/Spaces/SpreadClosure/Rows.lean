/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SpreadClosure.Accumulation
public import TopologyByExample.Theorems.SpreadClosure.Unbounded

/-!
# The colour classes force infinite dimension

Every neighbourhood of any one colour contains all but
finitely many uncoloured points. Arbitrarily large finite
families of the closed colour classes therefore obstruct
bounded multiplicity.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.SpreadClosure

open Cardinal hiding univ

namespace Ranked

/-- A neighbourhood of a colour contains all but finitely many uncoloured points. -/
theorem cofinite_trace (i : ℕ) (U : Set Space) (hu : IsOpen U)
    (h : point '' row i ⊆ U) : (point '' clear \ U).Finite := by
  have hf : (clear \ point ⁻¹' U).Finite := by
    by_contra hi
    have he (j : ℕ) (_ : j ≠ i) : ((clear \ point ⁻¹' U) ∩ row j).Finite := by
      refine finite_empty.subset fun y hy ↦ ?_
      have hn : (none : Option ℕ) = some j := (show colour y = none from hy.1.1).symm.trans hy.2
      cases hn
    obtain ⟨x,hx,ha⟩ := acc_of_finite hi i he
    obtain ⟨_,⟨hy,z,hz,rfl⟩,-⟩ := accPt_iff_nhds.mp ha U (hu.mem_nhds (h hx))
    exact hz.2 hy
  apply (hf.image point).subset
  rintro _ ⟨⟨x,hx,rfl⟩,hu⟩
  exact ⟨x,⟨hx,hu⟩,rfl⟩

/-- There are infinitely many uncoloured points. -/
theorem clear_infinite : clear.Infinite := by
  rw [← infinite_coe_iff]
  exact aleph0_le_mk_iff.mp (aleph0_le_continuum.trans many_clear)

/-- No finite bound is possible on covering dimension. -/
theorem not_finiteDimensional : ¬ FiniteDimensionalSpace Space := by
  refine unbounded_of_cofinite _ row_closed ?_ (clear_infinite.image point.injective.injOn)
    cofinite_trace
  intro i j hij
  exact disjoint_image_of_injective point.injective (rows_disjoint hij)

/-- Even two of the colour classes cannot be separated by disjoint open sets. -/
theorem not_normal : ¬ NormalSpace Space := by
  intro h
  have hd := disjoint_image_of_injective point.injective (rows_disjoint (show 0 ≠ 1 by decide))
  obtain ⟨U,V,hu,hv,hU,hV,he⟩ := normal_separation (row_closed 0) (row_closed 1) hd
  obtain ⟨x,hx,h⟩ := (clear_infinite.image point.injective.injOn).exists_notMem_finite
    ((cofinite_trace _ _ hu hU).union (cofinite_trace _ _ hv hV))
  exact disjoint_left.mp he (by_contra fun hn ↦ h (Or.inl ⟨hx,hn⟩))
    (by_contra fun hn ↦ h (Or.inr ⟨hx,hn⟩))

/-- The colour classes are disjoint closed sets, their neighbourhoods contain all but
finitely many uncoloured points, and the space is not normal. -/
theorem closed_colours :
    (∀ i, IsClosed (point '' row i)) ∧
      (Pairwise fun i j ↦ Disjoint (point '' row i) (point '' row j)) ∧
      (∀ i, ∀ U : Set Space, IsOpen U → point '' row i ⊆ U → (point '' clear \ U).Finite) ∧
      ¬ NormalSpace Space :=
  ⟨row_closed,fun _ _ h ↦ disjoint_image_of_injective point.injective (rows_disjoint h),
    cofinite_trace,not_normal⟩

end Ranked

end TopologyByExample.SpreadClosure
