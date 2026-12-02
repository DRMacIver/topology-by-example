/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TodorcevicStrongSMeetingSets

/-!
# Actual disjoint cylinder cells around the meeting points

After removing one member of a convergent meeting set, the remaining members
and limit still form a compact set in Baire space. Mathlib's shortest disjoint
prefix therefore gives an actual clopen cylinder around that member. These
cylinders are pairwise disjoint and remain in every target cylinder containing
their centre, as required for recursive compact neighbourhoods.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.TodorcevicStrongS

/-- Any subfamily of a meeting set, with the target adjoined, has compact image. -/
theorem isCompact_insert_meetingSubset_image (u g : OmegaOne → ℕ → ℕ)
    (hu : Function.Injective u) (b : OmegaOne) {S : Set OmegaOne}
    (hS : S ⊆ meetingSet u g b) : IsCompact (insert (u b) (u '' S)) := by
  let inclusion (a : S) : meetingSet u g b := ⟨a.val, hS a.property⟩
  have hi : Function.Injective inclusion := fun _ _ h ↦
    Subtype.ext (congrArg (fun z : meetingSet u g b ↦ z.val) h)
  have ht := (tendsto_meetingSet u g hu b).comp hi.tendsto_cofinite
  have hc := ht.isCompact_insert_range_of_cofinite
  convert hc using 1
  congr 1
  ext y
  constructor
  · rintro ⟨a, ha, rfl⟩
    exact ⟨⟨a, ha⟩, rfl⟩
  · rintro ⟨a, rfl⟩
    exact ⟨a.val, a.property, rfl⟩

/-- All meeting codes other than one specified centre, with the target code retained. -/
def otherCodes (u g : OmegaOne → ℕ → ℕ) (b c : OmegaOne) : Set (ℕ → ℕ) :=
  insert (u b) (u '' (meetingSet u g b \ {c}))

/-- The other codes form a closed set in ordinary Baire space. -/
theorem isClosed_otherCodes (u g : OmegaOne → ℕ → ℕ) (hu : Function.Injective u)
    (b c : OmegaOne) : IsClosed (otherCodes u g b c) :=
  (isCompact_insert_meetingSubset_image u g hu b sdiff_subset).isClosed

/-- A meeting centre is absent from its other-code set. -/
theorem notMem_otherCodes (u g : OmegaOne → ℕ → ℕ) (hu : Function.Injective u)
    {b c : OmegaOne} (hc : c ∈ meetingSet u g b) : u c ∉ otherCodes u g b c := by
  rintro (h | ⟨a, ha, he⟩)
  · exact hc.1.ne (hu h)
  · exact ha.2 (hu he)

/-- The actual least cylinder depth isolating a meeting centre from the other codes. -/
def isolationDepth (u g : OmegaOne → ℕ → ℕ) (b c : OmegaOne) : ℕ :=
  PiNat.shortestPrefixDiff (u c) (otherCodes u g b c)

/-- The actual cylinder cell of a meeting centre in ambient Baire space. -/
def ambientCell (u g : OmegaOne → ℕ → ℕ) (b c : OmegaOne) : Set (ℕ → ℕ) :=
  PiNat.cylinder (u c) (isolationDepth u g b c)

/-- Each centre lies in its own cylinder cell. -/
theorem self_mem_ambientCell (u g : OmegaOne → ℕ → ℕ) (b c : OmegaOne) :
    u c ∈ ambientCell u g b c := PiNat.self_mem_cylinder _ _

/-- Every ambient cell is clopen. -/
theorem isClopen_ambientCell (u g : OmegaOne → ℕ → ℕ) (b c : OmegaOne) :
    IsClopen (ambientCell u g b c) := by
  constructor
  · rw [ambientCell, PiNat.cylinder_eq_pi]
    exact isClosed_set_pi fun _ _ ↦ isClosed_singleton
  · exact PiNat.isOpen_cylinder _ _ _

/-- The chosen cell is disjoint from every other code and from the target. -/
theorem disjoint_otherCodes_ambientCell (u g : OmegaOne → ℕ → ℕ)
    (hu : Function.Injective u) {b c : OmegaOne} (hc : c ∈ meetingSet u g b) :
    Disjoint (otherCodes u g b c) (ambientCell u g b c) := by
  classical
  have hex := PiNat.exists_disjoint_cylinder (isClosed_otherCodes u g hu b c)
    (notMem_otherCodes u g hu hc)
  unfold ambientCell isolationDepth PiNat.shortestPrefixDiff
  rw [dite_eq_left hex]
  exact Nat.find_spec hex

/-- Distinct meeting centres do not belong to each other's cells. -/
theorem other_notMem_ambientCell (u g : OmegaOne → ℕ → ℕ) (hu : Function.Injective u)
    {b c d : OmegaOne} (hc : c ∈ meetingSet u g b) (hd : d ∈ meetingSet u g b)
    (hdc : d ≠ c) : u d ∉ ambientCell u g b c := by
  apply disjoint_left.1 (disjoint_otherCodes_ambientCell u g hu hc)
  exact Or.inr ⟨d, ⟨hd, hdc⟩, rfl⟩

/-- The cylinder cells of distinct meeting centres are disjoint. -/
theorem pairwiseDisjoint_ambientCell (u g : OmegaOne → ℕ → ℕ) (hu : Function.Injective u)
    (b : OmegaOne) : (meetingSet u g b).PairwiseDisjoint (ambientCell u g b) := by
  intro c hc d hd hcd
  change Disjoint (ambientCell u g b c) (ambientCell u g b d)
  rw [disjoint_left]
  intro z hzc hzd
  rcases le_total (isolationDepth u g b c) (isolationDepth u g b d) with h | h
  · apply other_notMem_ambientCell u g hu hc hd hcd.symm
    intro n hn
    exact (hzd n (hn.trans_le h)).symm.trans (hzc n hn)
  · apply other_notMem_ambientCell u g hu hd hc hcd
    intro n hn
    exact (hzc n (hn.trans_le h)).symm.trans (hzd n hn)

/-- The isolation depth is beyond the first disagreement with the target. -/
theorem firstDiff_target_lt_isolationDepth (u g : OmegaOne → ℕ → ℕ)
    (hu : Function.Injective u) {b c : OmegaOne} (hc : c ∈ meetingSet u g b) :
    PiNat.firstDiff (u c) (u b) < isolationDepth u g b c :=
  PiNat.firstDiff_lt_shortestPrefixDiff (isClosed_otherCodes u g hu b c)
    (notMem_otherCodes u g hu hc) (mem_insert _ _)

/-- A cell stays inside every target cylinder containing its centre. -/
theorem ambientCell_subset_target_cylinder (u g : OmegaOne → ℕ → ℕ)
    (hu : Function.Injective u) {b c : OmegaOne} (hc : c ∈ meetingSet u g b)
    {n : ℕ} (hcn : u c ∈ PiNat.cylinder (u b) n) :
    ambientCell u g b c ⊆ PiNat.cylinder (u b) n := by
  have hne : u c ≠ u b := hu.ne hc.1.ne
  have hn := (PiNat.mem_cylinder_iff_le_firstDiff hne n).1 hcn
  intro z hz i hi
  exact (hz i (hi.trans_le (hn.trans (firstDiff_target_lt_isolationDepth u g hu hc).le))).trans
    (hcn i hi)

end TopologyByExample.TodorcevicStrongS
