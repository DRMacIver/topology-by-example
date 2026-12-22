/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianMinMarks
public import TopologyByExample.Theorems.ArtinianBranches
import all TopologyByExample.Theorems.ArtinianAttachmentDimension
import all TopologyByExample.Theorems.ArtinianBranchDimension
import Mathlib.Tactic.TypeStar

/-!
# Covering dimension with several marks on each vertical line

The closures of marks on the same line can overlap. A single member
of the refinement covers that entire line by ultraconnectedness.
Thus all the marked points on it can use the same member.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.MultiMarks

variable {F Y T : Type*} [TopologicalSpace F] [TopologicalSpace Y] [TopologicalSpace T]
  [Finite F] [Nonempty Y] [UltraconnectedSpace Y] {d : ℕ}

private theorem refine_lines (h : CoveringDimLe (F × Y) d)
    {k : ℕ} (U : Fin k → Set (F × Y)) (ho : ∀ l, IsOpen (U l)) (hc : ⋃ l, U l = univ) :
    ∃ (W : Fin k → Set (F × Y)) (c : Indices F Y → Fin k), (∀ l, IsOpen (W l)) ∧
      (∀ l, W l ⊆ U l) ∧ (⋃ l, W l = univ) ∧
      (∀ x : F × Y, {l | x ∈ W l}.ncard ≤ d + 1) ∧ ∀ i l, point i ∈ W l → c i = l := by
  obtain ⟨V, hv, hs, hu, hb⟩ := h k U ho hc
  have aux (x : closedPoints F) : ∃ l, ∀ y, (x.val, y) ∈ V l :=
    UltraconnectedProduct.one_member (fun l ↦ Prod.mk x.val ⁻¹' V l)
      (fun l ↦ (hv l).preimage (continuous_const.prodMk continuous_id))
      (fun y ↦ mem_iUnion.mp (hu.symm ▸ mem_univ (x.val, y)) : ∀ y, ∃ l, (x.val, y) ∈ V l)
  choose b he using aux
  let D (x : closedPoints F) : Set (F × Y) := Prod.fst ⁻¹' {x.val}
  let W (l) := V l \ ⋃ x ∈ {x | b x ≠ l}, D x
  refine ⟨W, fun i ↦ b i.1, fun l ↦ (hv l).sdiff ((toFinite _).isClosed_biUnion
    fun x _ ↦ (show IsClosed ({x.val} : Set F) from x.property).preimage continuous_fst),
    fun l ↦ sdiff_subset.trans (hs l), ?_, fun p ↦
      (ncard_le_ncard (fun l hl ↦ (show p ∈ W l from hl).1)).trans (hb p), ?_⟩
  · refine eq_univ_of_forall fun ⟨x, y⟩ ↦ mem_iUnion.mpr ?_
    by_cases hx : IsClosed ({x} : Set F)
    · let z : closedPoints F := ⟨x, hx⟩
      refine ⟨b z, he _ _, fun ht ↦ ?_⟩
      obtain ⟨j, hj, hj'⟩ := mem_iUnion₂.mp ht
      exact hj (congrArg b (Subtype.ext (show x = j.val from hj').symm : j = z))
    obtain ⟨l, hl⟩ := mem_iUnion.mp (hu.symm ▸ mem_univ (x, y))
    refine ⟨l, hl, fun ht ↦ ?_⟩
    obtain ⟨j, _, hj⟩ := mem_iUnion₂.mp ht
    exact hx ((show x = j.val from hj).symm ▸ j.property)
  exact fun i l hi ↦ by_contra fun hn ↦ hi.2 (mem_iUnion₂.mpr ⟨i.1, hn, mem_singleton _⟩)

open ChainAttachment in
/-- Finite arms at all the marks preserve any positive dimension bound. -/
theorem terminal_dimension {n : ℕ} {m : Fin (n + 1)} (hd : 1 ≤ d) :
    CoveringDimLe (ChainAttachment (point (F := F) (Y := Y)) m) d ↔
      CoveringDimLe (F × Y) d := by
  refine ⟨dimension_restrict, fun h k U ho hc ↦ ?_⟩
  obtain ⟨V, c, hv, hs, hu, hb, hm⟩ := refine_lines h (fun l ↦ old ⁻¹' U l)
    (fun l ↦ (ho l).preimage old_closed.continuous)
    (by rw [← preimage_iUnion, hc, preimage_univ])
  have aux (i) : ∃ l, arm i ⊤ ∈ U l := mem_iUnion.mp (hc.symm ▸ mem_univ (arm i ⊤))
  choose b he using aux
  refine ⟨fun l ↦ extend (V l) (fun i ↦ b i = l), fun l ↦ open_extend (hv l) _, ?_, ?_, ?_⟩
  · rintro l (x | ⟨i, j⟩) hx
    · exact hs l hx
    rcases hx with ⟨hj, ha⟩ | rfl
    · exact (below i hj).mem_open (ho l) (hs l ha)
    exact (ho _).2.1 _ _ _ le_top (he i)
  · refine eq_univ_of_forall fun z ↦ mem_iUnion.mpr ?_
    cases z with
    | old x => change ∃ l, x ∈ V l; exact mem_iUnion.mp (hu.symm ▸ mem_univ x)
    | arm i j => exact ⟨b i, Or.inr rfl⟩
  rintro (x | ⟨i, j⟩)
  · exact hb x
  refine (ncard_le_ncard (t := ({b i, c i} : Set (Fin k))) ?_).trans ?_
  · rintro l (⟨_, hx⟩ | he)
    · exact Or.inr (hm _ _ hx).symm
    exact Or.inl he.symm
  exact (ncard_insert_le _ _).trans (by rw [ncard_singleton]; exact Nat.add_le_add_right hd 1)

open Branches in
/-- Ultraconnected branches at all the marks preserve any positive dimension bound. -/
theorem branch_dimension [Nonempty T] [UltraconnectedSpace T] (hd : 1 ≤ d) :
    CoveringDimLe (Branches (point (F := F) (Y := Y)) T) d ↔ CoveringDimLe (F × Y) d := by
  refine ⟨dimension_restrict, fun h k U ho hc ↦ ?_⟩
  obtain ⟨V, c, hv, hs, hu, hb, hm⟩ := refine_lines h (fun l ↦ old ⁻¹' U l)
    (fun l ↦ (ho l).preimage old_closed.continuous)
    (by rw [← preimage_iUnion, hc, preimage_univ])
  have aux (i) : ∃ l, ∀ t, tip i t ∈ U l := UltraconnectedProduct.one_member
    (fun l ↦ tip i ⁻¹' U l) (fun l ↦ (ho l).2.1 _)
    (fun t ↦ mem_iUnion.mp (hc.symm ▸ mem_univ (tip i t)) : ∀ t, ∃ l, tip i t ∈ U l)
  choose b he using aux
  refine ⟨fun l ↦ extend (V l) (fun i ↦ b i = l), fun l ↦ open_extend (hv l) _, ?_, ?_, ?_⟩
  · rintro l (x | i | ⟨i, t⟩) hx
    · exact hs l hx
    · rcases hx with hx | rfl
      · exact (to_mark _).mem_open (ho l) (hs l hx)
      exact (to_tip _ _).mem_open (ho _) (he i (Classical.arbitrary T))
    exact (show b i = l from hx) ▸ he i t
  · refine eq_univ_of_forall fun z ↦ mem_iUnion.mpr ?_
    cases z with
    | old x => change ∃ l, x ∈ V l; exact mem_iUnion.mp (hu.symm ▸ mem_univ x)
    | joint i => exact ⟨b i, Or.inr rfl⟩
    | tip i t => exact ⟨b i, rfl⟩
  rintro (x | i | ⟨i, t⟩)
  · exact hb x
  · refine (ncard_le_ncard (t := ({b i, c i} : Set (Fin k))) ?_).trans ?_
    · rintro l (hx | he)
      · exact Or.inr (hm _ _ hx).symm
      exact Or.inl he.symm
    exact (ncard_insert_le _ _).trans (by rw [ncard_singleton]; exact Nat.add_le_add_right hd 1)
  refine (ncard_le_ncard (t := ({b i} : Set (Fin k))) ?_).trans ?_
  · intro l hl
    exact (show b i = l from hl).symm
  rw [ncard_singleton]
  exact Nat.le.step hd

/-- Chains and ultraconnected branches at all the marks preserve every
positive upper bound on covering dimension. -/
theorem dimension_tests [Nonempty T] [UltraconnectedSpace T]
    {n : ℕ} (m : Fin (n + 1)) (hd : 1 ≤ d) :
    (CoveringDimLe (ChainAttachment (point (F := F) (Y := Y)) m) d ↔
      CoveringDimLe (F × Y) d) ∧
    (CoveringDimLe (Branches (point (F := F) (Y := Y)) T) d ↔ CoveringDimLe (F × Y) d) :=
  ⟨terminal_dimension hd, branch_dimension hd⟩

end TopologyByExample.MultiMarks
