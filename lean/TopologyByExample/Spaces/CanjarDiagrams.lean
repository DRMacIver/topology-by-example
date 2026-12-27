/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CanjarPartition
import all TopologyByExample.Theorems.ReznichenkoUltrafilter

/-!
# A countable closed subspace from bad rows

Following Kunen, Medini and Zdomskyy, restrict to a closed family of
diagrams. The natural order on the positions serves as a common column
order, without requiring all rows of the partition to be infinite.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.Canjar

open ReznichenkoUltrafilter

/-- Membership forces all earlier positions of the same or higher row. -/
def diagrams (p : Ultrafilter ℕ) (r : ℕ → ℕ) : Set (Space p) :=
  {x | ∀ k ∈ ones x.val, ∀ j ≤ k, r k ≤ r j → j ∈ ones x.val}

variable {p : Ultrafilter ℕ} {r : ℕ → ℕ}

/-- Each individual condition is clopen. -/
theorem isClosed_diagrams : IsClosed (diagrams p r) := by
  have he : diagrams p r = ⋂ k, ⋂ j ≤ k, ⋂ (_ : r k ≤ r j),
      (coordinate p k)ᶜ ∪ coordinate p j := by
    ext x
    simp only [diagrams, mem_ofPred_eq, mem_iInter, mem_union, mem_compl_iff]
    constructor
    · exact fun h k j hj hr ↦ or_iff_not_imp_left.mpr fun hk ↦ h k (not_not.mp hk) j hj hr
    · exact fun h k hk j hj hr ↦ (h k j hj hr).resolve_left (not_not.mpr hk)
  rw [he]
  exact isClosed_iInter fun k ↦ isClosed_iInter fun j ↦ isClosed_iInter fun _ ↦
    isClosed_iInter fun _ ↦ (isClopen_coordinate p k).isOpen.isClosed_compl.union
      (isClopen_coordinate p j).isClosed

namespace BadRows

/-- A diagram consists of an entire tail of rows plus finitely many positions. -/
theorem describe (h : BadRows p r) (x : diagrams p r) :
    ∃ i, tail r i ⊆ ones x.val.val ∧ (ones x.val.val \ tail r i).Finite ∧
      {k ∈ ones x.val.val | r k = i}.Infinite := by
  classical
  let i := Nat.find (h.large x.val)
  have hi : {k ∈ ones x.val.val | r k = i}.Infinite := Nat.find_spec (h.large x.val)
  refine ⟨i, fun j hj ↦ ?_, ?_, hi⟩
  · obtain ⟨k, ⟨hk, he⟩, hjk⟩ := hi.exists_gt j
    exact x.property k hk j hjk.le (he.trans_le hj)
  · have hf (n) (hn : n < i) : {k ∈ ones x.val.val | r k = n}.Finite :=
      not_infinite.mp (Nat.find_min (h.large x.val) hn)
    apply ((finite_Iio i).biUnion hf).subset
    rintro k ⟨hk, h'⟩
    exact mem_iUnion₂.mpr ⟨r k, show r k < i from lt_of_not_ge h', hk, rfl⟩

/-- There are only countably many diagrams. -/
theorem countable (h : BadRows p r) : (diagrams p r).Countable := by
  let code (a : ℕ × Finset ℕ) := tail r a.1 ∪ (a.2 : Set ℕ)
  let f (x : Space p) := ones x.val
  have hi : Injective f := ones_injective.comp Subtype.val_injective
  apply countable_of_injective_of_countable_image hi.injOn
  apply (countable_range code).mono
  rintro _ ⟨x, hx, rfl⟩
  obtain ⟨i, h₁, h₂, -⟩ := h.describe ⟨x, hx⟩
  refine ⟨(i, h₂.toFinset), ?_⟩
  change tail r i ∪ ↑h₂.toFinset = ones x.val
  rw [h₂.coe_toFinset]
  exact union_sdiff_cancel h₁

/-- In particular the all-one point is a diagram. -/
theorem nonempty (h : BadRows p r) : (diagrams p r).Nonempty := by
  obtain ⟨x, hx⟩ := point (p := p) (h.high 0)
  refine ⟨x, fun k _ j _ _ ↦ ?_⟩
  rw [hx]
  exact Nat.zero_le _

end BadRows

end TopologyByExample.Canjar
