/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TransversalFanMonolithic
public import TopologyByExample.Spaces.TransversalFanRequirements

/-!
# Removing the first isolated point

Order the isolated points like a subset of the first uncountable ordinal.
Removing just the first isolated point of each basis element makes the
remaining incidence countable at every point.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TransversalFans

open Set Cardinal TopologicalSpace Topology Thinning

variable {X : Type} [TopologicalSpace X] {B : Set (Set X)}

/-- A nonisolated point needs only countably many pairs to witness every
member of the basis containing it. -/
theorem CountablePairs.nonisolated [FirstCountableTopology X] (h : CountablePairs B)
    (hb : IsTopologicalBasis B) {x : X} (hx : ¬ IsOpen ({x} : Set X)) :
    {U ∈ B | x ∈ U}.Countable := by
  obtain ⟨L, hl, hd⟩ := (nhds_basis_opens x).exists_antitone_subbasis
  have aux (n : ℕ) : ∃ y ∈ L n, y ∉ ({x} : Set X) := by
    apply not_subset.mp
    intro hs
    exact hx ((Subset.antisymm hs (singleton_subset_iff.mpr (hl n).1)) ▸ (hl n).2)
  choose y hy he using aux
  refine (countable_iUnion fun i ↦ h (y i) x (he i)).mono ?_
  rintro U ⟨hu, hxu⟩
  obtain ⟨i, hs⟩ := hd.mem_iff.mp ((hb.isOpen hu).mem_nhds hxu)
  exact mem_iUnion.mpr ⟨i, hu, hs (hy i), hxu⟩

variable {S : Set X}

omit [TopologicalSpace X] in
/-- Removing the first member of S leaves each remaining point of S with
a strictly earlier companion in the original set. -/
theorem remove_first (e : S ↪ First) (U : Set X) :
    ∃ D : Set X, D.Subsingleton ∧ D ⊆ S ∧
      ∀ x : S, x.val ∈ U \ D → ∃ y : S, e y < e x ∧ y.val ∈ U := by
  let T := e '' (Subtype.val ⁻¹' U)
  rcases T.eq_empty_or_nonempty with h | h
  · refine ⟨∅, subsingleton_empty, empty_subset _, fun x hx ↦ ?_⟩
    have hm : e x ∈ T := mem_image_of_mem e hx.1
    exact (h ▸ hm : e x ∈ (∅ : Set First)).elim
  obtain ⟨_, ⟨y, hy, rfl⟩, hmin⟩ := wellFounded_lt.has_min T h
  refine ⟨{y.val}, subsingleton_singleton, singleton_subset_iff.mpr y.property,
    fun x hx ↦ ⟨y, ?_, hy⟩⟩
  exact lt_of_le_of_ne (le_of_not_gt (hmin _ (mem_image_of_mem e hx.1))) fun he ↦
    hx.2 (congrArg Subtype.val (e.injective he.symm))

end TopologyByExample.TransversalFans
