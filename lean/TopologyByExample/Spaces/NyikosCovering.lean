/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.NyikosClosure
public import TopologyByExample.Theorems.CountablyMetacompactDecreasing

/-!
# The ascending-height cover obstruction

Every uncountable set has an uncountable horizontal trace. A guessed ladder in
that trace forces its closure to contain an upper-right rectangle. Consequently
every closed subset of a finite-height strip is countable. A closed shrinking
of the ascending height cover would cover the uncountable carrier by countably
many countable sets, so the constructed space is not countably metacompact.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology
open scoped Cardinal

namespace TopologyByExample.NyikosDowker

open OrdinalCombinatorics

variable (E : StripEnumeration) (G : GuessingLadderSystem)

/-- The point with specified original ordinal coordinate and vertical height. -/
def rowPoint (k : ℕ) (b : OmegaOne) : BlockSpace E G := physicalEquiv.symm (b, k)

/-- The physical coordinates of a horizontal-row point are the specified ones. -/
@[simp]
theorem physicalEquiv_rowPoint (k : ℕ) (b : OmegaOne) :
    physicalEquiv (rowPoint E G k b) = (b, k) := physicalEquiv.apply_symm_apply _

/-- A horizontal-row point has its specified height. -/
theorem rowPoint_height (k : ℕ) (b : OmegaOne) : (rowPoint E G k b).2.2 = k :=
  congrArg Prod.snd (physicalEquiv_rowPoint E G k b)

/-- A guessed ladder row is contained in every uncountable subset of one horizontal row. -/
theorem exists_ladderRow_subset (S : Set (BlockSpace E G)) (k : ℕ)
    (hrow : S ⊆ {x | x.2.2 = k}) (hS : ¬ S.Countable) :
    ∃ a : OmegaOne, ∃ ha : 0 < a.toOrd.val, ladderRow E G a ha k ⊆ S := by
  let A : Set OmegaOne := {b | rowPoint E G k b ∈ S}
  have hA : ¬ A.Countable := by
    intro h
    apply hS
    apply (h.image (rowPoint E G k)).mono
    intro x hx
    refine ⟨(physicalEquiv x).1, ?_, ?_⟩
    · have he : rowPoint E G k (physicalEquiv x).1 = x := by
        apply physicalEquiv.injective
        rw [physicalEquiv_rowPoint]
        exact Prod.ext rfl (hrow hx).symm
      change rowPoint E G k (physicalEquiv x).1 ∈ S
      rw [he]
      exact hx
    · apply physicalEquiv.injective
      rw [physicalEquiv_rowPoint]
      exact Prod.ext rfl (hrow hx).symm
  obtain ⟨c, hc⟩ := G.guesses A hA
  obtain ⟨a, ha, hac⟩ := exists_blockStart c
  have hladder : ladderRow E G a ha k ⊆ S := by
    rintro x ⟨n, rfl⟩
    have h := hc (mem_range_self n)
    rw [← hac] at h
    exact h
  exact ⟨a, ha, hladder⟩

/-- An uncountable set confined to one row closes over a full upper-right rectangle. -/
theorem uncountable_row_closure (S : Set (BlockSpace E G)) (k : ℕ)
    (hrow : S ⊆ {x | x.2.2 = k}) (hS : ¬ S.Countable) :
    ∃ a : OmegaOne, ∃ _ha : 0 < a.toOrd.val,
      {x : BlockSpace E G | blockCoordinate a 0 ≤ (physicalEquiv x).1 ∧ k ≤ x.2.2} ⊆
        closure S := by
  obtain ⟨a, ha, hladder⟩ := exists_ladderRow_subset E G S k hrow hS
  exact ⟨a, ha, (upper_rectangle_subset_closure_ladderRow E G a ha k).trans
    (closure_mono hladder)⟩

/-- Any uncountable subset has an uncountable horizontal trace. -/
theorem exists_uncountable_row (S : Set (BlockSpace E G)) (hS : ¬ S.Countable) :
    ∃ k : ℕ, ¬ {x : BlockSpace E G | x ∈ S ∧ x.2.2 = k}.Countable := by
  by_contra h
  push Not at h
  apply hS
  apply (countable_iUnion h).mono
  intro x hx
  exact mem_iUnion.2 ⟨x.2.2, hx, rfl⟩

/-- The closure of every uncountable set contains an upper-right rectangle. -/
theorem uncountable_closure (S : Set (BlockSpace E G)) (hS : ¬ S.Countable) :
    ∃ a : OmegaOne, ∃ k : ℕ,
      {x : BlockSpace E G | blockCoordinate a 0 ≤ (physicalEquiv x).1 ∧ k ≤ x.2.2} ⊆
        closure S := by
  obtain ⟨k, hk⟩ := exists_uncountable_row E G S hS
  obtain ⟨a, _, ha⟩ := uncountable_row_closure E G
    {x | x ∈ S ∧ x.2.2 = k} k (fun _ hx ↦ hx.2) hk
  exact ⟨a, k, ha.trans (closure_mono (fun _ hx ↦ hx.1))⟩

/-- A closed subset of a finite-height strip must be countable. -/
theorem countable_closed_subset_height {F : Set (BlockSpace E G)} (hF : IsClosed F)
    (n : ℕ) (hFn : F ⊆ {x | x.2.2 < n}) : F.Countable := by
  by_contra hcount
  obtain ⟨a, k, hrect⟩ := uncountable_closure E G F hcount
  let x := rowPoint E G (max k n) (blockCoordinate a 0)
  have hx : x ∈ closure F := hrect ⟨by rw [physicalEquiv_rowPoint],
    by rw [rowPoint_height]; exact le_max_left k n⟩
  rw [hF.closure_eq] at hx
  have hn := hFn hx
  have hheight : x.2.2 = max k n := rowPoint_height E G _ _
  change x.2.2 < n at hn
  rw [hheight] at hn
  exact (not_lt_of_ge (le_max_right k n)) hn

/-- The block-coordinate carrier has cardinality exactly `ℵ₁`. -/
theorem cardinal_blockSpace : Cardinal.mk (BlockSpace E G) = ℵ₁ :=
  (Cardinal.mk_congr (show BlockSpace E G ≃ OrdinalStrip from physicalEquiv)).trans
    cardinal_ordinalStrip

/-- The constructed carrier is uncountable. -/
theorem not_countable_blockSpace : ¬ Countable (BlockSpace E G) := by
  intro hc
  let := hc
  have h := Cardinal.mk_le_aleph0 (α := BlockSpace E G)
  rw [cardinal_blockSpace E G] at h
  exact Cardinal.aleph0_lt_aleph_one.not_ge h

/-- The ascending finite-height cover has no countable closed shrinking. -/
theorem not_countablyMetacompactSpace : ¬ CountablyMetacompactSpace (BlockSpace E G) := by
  intro hc
  let := hc
  let F (n : ℕ) : Set (BlockSpace E G) := {x | n ≤ x.2.2}
  have hFclosed (n : ℕ) : IsClosed (F n) := by
    convert (isOpen_global_height_lt E G n).isClosed_compl using 1
    ext x
    change n ≤ x.2.2 ↔ ¬ x.2.2 < n
    exact ⟨not_lt_of_ge, le_of_not_gt⟩
  have hFmono : Antitone F := fun _ _ h _ hx ↦ h.trans hx
  have hFempty : ⋂ n, F n = ∅ := by
    apply eq_empty_iff_forall_notMem.2
    intro x hx
    exact (Nat.not_succ_le_self x.2.2) (mem_iInter.1 hx (x.2.2 + 1))
  obtain ⟨U, hUo, hFU, hUempty⟩ :=
    exists_open_supersets_of_countablyMetacompactSpace F hFclosed hFmono hFempty
  have hcount (n : ℕ) : (U n)ᶜ.Countable := by
    apply countable_closed_subset_height E G (hUo n).isClosed_compl n
    intro x hx
    change x.2.2 < n
    exact lt_of_not_ge (fun hn ↦ hx (hFU n hn))
  have hcUnion := countable_iUnion hcount
  have he : ⋃ n, (U n)ᶜ = univ := by rw [← compl_iInter, hUempty, compl_empty]
  rw [he, countable_univ_iff] at hcUnion
  exact not_countable_blockSpace E G hcUnion

end TopologyByExample.NyikosDowker
