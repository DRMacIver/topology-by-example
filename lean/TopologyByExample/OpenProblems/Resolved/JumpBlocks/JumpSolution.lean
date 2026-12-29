/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.JumpBlocks.BlockOrder
public import TopologyByExample.OpenProblems.RecentProgress3Part2

/-!
# A convex weak order for countably many jumps

Include the first endpoint of each jump in the dense sequence. Every nontrivial block then
has a pivot, so the lexicographic order with the tournament as tie breaker has open rays
and preserves all jumps.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/


@[expose] public noncomputable section

open Set Filter Topology Function
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Resolved.JumpBlocks



open TopologicalSpace Solutions.WeakSelections RecentProgress3Part2

/-- A separable tournament with open rays and countably many jumps admits a linear order
with open rays in which each jump is adjacent. -/
theorem Board.linearize {X : Type} [TopologicalSpace X] [SeparableSpace X] (B : Board X)
    (hc : {p : X × X | B.Jump p.1 p.2}.Countable) :
    ∃ o : LinearOrder X, (∀ a : X, IsOpen {y : X | o.lt y a} ∧ IsOpen {y : X | o.lt a y}) ∧
      ∀ x y : X, B.Jump x y → ∀ z : X, ¬(o.lt x z ∧ o.lt z y) ∧ ¬(o.lt y z ∧ o.lt z x) := by
  cases isEmpty_or_nonempty X with
  | inl h =>
    exact ⟨LinearOrder.lift' (fun _ : X => 0) (fun x => isEmptyElim x),
      fun a => isEmptyElim a, fun x => isEmptyElim x⟩
  | inr h =>
    obtain ⟨D, hD, hd⟩ := exists_countable_dense X
    obtain ⟨d, e⟩ :=
      (hD.union (hc.image Prod.fst)).exists_eq_range (hd.nonempty.mono subset_union_left)
    have hdd : DenseRange d := hd.mono (e ▸ subset_union_left)
    have hj : ∀ ⦃x y⦄, B.Jump x y → x ∈ range d := by
      intro x y hj
      rw [← e]
      exact Or.inr ⟨(x, y), hj, rfl⟩
    obtain ⟨T, S⟩ := B.exists_system d
    exact ⟨S.order hdd, fun a => ⟨S.lower_open hdd hj a, S.upper_open hdd hj a⟩,
      fun _ _ h => S.adjacent hdd h⟩

/-- A continuous weak selection with countably many jumps on a separable Hausdorff space
admits a weak order preserving the convexity of every jump. -/
theorem op4516 : GutevNoguraCountableJumpsConvexWeakOrderable := by
  intro X _ f hX hsep hf hcont
  let R (x y : X) : Prop := f (x, y) = x
  have hR : IsTourn R := isTourn_of_selection hf.1 hf.2
  have hS : Sep R := sep_of_selection hcont hf.2
  let B : Board X :=
    { lt := fun x y => R x y ∧ x ≠ y
      compare := fun h => (hR.total _ _).imp (fun t => ⟨t, h⟩) fun t => ⟨t, h.symm⟩
      asymm := fun h h' => h.2 (hR.antisymm _ _ h.1 h'.1)
      lower := fun _ => isOpen_iff_mem_nhds.mpr fun _ h => hS.lt_mem_nhds h.1 h.2
      upper := fun _ => isOpen_iff_mem_nhds.mpr fun _ h => by
        filter_upwards [hS.flip.lt_mem_nhds h.1 h.2.symm] with z hz using ⟨hz.1, hz.2.symm⟩ }
  intro J hj
  have he : ∀ x y : X, J x y ↔ B.Jump x y := by
    intro x y
    constructor
    · rintro ⟨hne, h, hh⟩
      exact ⟨⟨h, hne⟩, fun z =>
        ⟨fun ht => (hh z ht.1.2.symm ht.2.2).1 ⟨ht.1.1, ht.2.1⟩,
          fun ht => (hh z ht.2.2 ht.1.2.symm).2 ⟨ht.1.1, ht.2.1⟩⟩⟩
    · rintro ⟨⟨h, hne⟩, hh⟩
      exact ⟨hne, h, fun z hx hy =>
        ⟨fun ht => (hh z).1 ⟨⟨ht.1, hx.symm⟩, ht.2, hy⟩,
          fun ht => (hh z).2 ⟨⟨ht.1, hy.symm⟩, ht.2, hx⟩⟩⟩
  obtain ⟨o, ho, h⟩ := B.linearize (hj.mono fun p hp => (he p.1 p.2).mpr hp)
  exact ⟨o, ho, fun x y hxy => h x y ((he x y).mp hxy)⟩

end TopologyByExample.OpenProblems.Resolved.JumpBlocks
