/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RankedSupportProducts
import all TopologyByExample.Spaces.RankedSupports

/-!
# The ideal of ranked supports is not a D-space

Lindelöfness makes a closed discrete set countable. Its chosen
labels form a single sparse piece, so their characteristic function
belongs to the ideal and escapes the corresponding assigned open sets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set TopologicalSpace

namespace TopologyByExample.RankedIdeal

open RankedSupports

/-- In particular the ideal itself is Lindelöf. -/
theorem lindelof : LindelofSpace Space := by
  have : LindelofSpace (Unit → Space) := Power.lindelof (fun _ ↦ Valid) fun _ ↦ rules
  have he : (fun x : Unit → Space ↦ x ()) '' univ = univ :=
    univ_subset_iff.mp fun x _ ↦ ⟨fun _ ↦ x, trivial, rfl⟩
  rw [← isLindelof_univ_iff, ← he]
  exact isLindelof_univ.image (continuous_apply ())

variable {r : Space → Label}

private theorem sparse {D : Set Space} (hc : IsClosed D) (hd : IsDiscrete D)
    (he : ∀ x, code (r x) = x.val) {b : Label} (hb : Valid b) :
    SparseAt (r '' D) b := by
  let z : Space := ⟨code b, b, hb, rfl⟩
  have h : IsClosed (D \ {z}) := isClosed_of_subset_discrete_closed sdiff_subset hd hc
  obtain ⟨W, hw, hW⟩ := isOpen_induced_iff.mp h.isOpen_compl
  have hz : z ∈ (D \ {z})ᶜ := fun hz ↦ hz.2 rfl
  rw [← hW] at hz
  obtain ⟨K, hk, hp⟩ := finite_pattern hw (b := b) hz
  refine ⟨insert (r z) K, hk.insert _, ?_⟩
  rintro _ ⟨x, hx, rfl⟩ hx'
  have hmem := hp _ (hx'.mono (subset_insert _ _))
  rw [he] at hmem
  change x ∈ Subtype.val ⁻¹' W at hmem
  rw [hW] at hmem
  exact Or.inl (congrArg r (Classical.byContradiction fun hn ↦ hmem ⟨hx, hn⟩))

/-- The representatives of every closed discrete subspace give the
entire support of an admitted point. -/
theorem realize_closed_discrete (hr : ∀ x, Valid (r x)) (he : ∀ x, code (r x) = x.val)
    {D : Set Space} (hc : IsClosed D) (hd : IsDiscrete D) :
    ∃ a, Valid a ∧ supp a = r '' D := by
  have : LindelofSpace Space := lindelof
  have hs := (hc.isLindelof.countable_of_isDiscrete hd).image r
  obtain ⟨s, h⟩ := OmegaOne.bddAbove_of_countable (hs.image rank)
  obtain ⟨t, ht⟩ := exists_gt s
  obtain ⟨a, ha, ha'⟩ := realize _ hs t
  refine ⟨a, valid_single ?_ ?_, ha'⟩
  · rw [ha, ha']
    rintro _ ⟨x, hx, rfl⟩
    exact ⟨(h (mem_image_of_mem _ (mem_image_of_mem r hx))).trans_lt ht, hr x⟩
  rw [ha']
  exact fun _ _ hb ↦ sparse hc hd he hb

/-- The clopen assignment omitting the point's own label has no
closed discrete kernel. -/
theorem not_vanDouwenDSpace : ¬VanDouwenDSpace Space := by
  intro h
  choose r hr he using fun x : Space ↦ x.property
  let N (x : Space) := {y : Space | y.val (r x) ≠ true}
  have hn (x) : x ∈ N x ∧ IsOpen (N x) := by
    have hf : Continuous (fun y : Space ↦ y.val (r x)) :=
      (continuous_apply (r x)).comp continuous_subtypeVal
    refine ⟨fun hx ↦ ?_, (isOpen_discrete ({true}ᶜ : Set Bool)).preimage hf⟩
    have hm : r x ∈ supp (r x) := (code_true _ _).mp (by rw [he]; exact hx)
    exact (lt_irrefl _) (((valid_iff _).mp (hr x)).1 _ hm).1
  obtain ⟨D, hc, hd, hcov⟩ := h N hn
  obtain ⟨a, ha, hs⟩ := realize_closed_discrete hr he hc hd
  let y : Space := ⟨code a, a, ha, rfl⟩
  obtain ⟨x, hx, hxy⟩ := mem_iUnion₂.mp (show y ∈ ⋃ x ∈ D, N x by rw [hcov]; trivial)
  exact hxy ((code_true a (r x)).mpr (hs.symm ▸ mem_image_of_mem r hx))

end TopologyByExample.RankedIdeal
