/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HalfLineBridges.Peel

/-!
# The disjoint tails form a neighbourhood basis

The numbers of the marked points chosen at successive steps strictly increase.
Eventually every other point has been removed. Compactness then gives a basis.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.HalfLineBridges

namespace Roots

variable {X : Type} [TopologicalSpace X] {R : Roots X} {x : X}

variable [T2Space X] (h : x ∉ leaves X) (E : R.Earlier x)

/-- The finite-stage remainders. -/
def rests (h : x ∉ leaves X) (E : R.Earlier x) : ℕ → R.Remainder x
  | 0 => ⟨R.patch x, R.mem x, R.open_patch x, R.compact x, Subset.rfl⟩
  | n + 1 => (rests h E n).next h E

/-- The neighbourhood removed at step n. -/
abbrev piece (h : x ∉ leaves X) (E : R.Earlier x) (n : ℕ) : Set X :=
  (rests h E n).part h E

theorem rest_succ (n : ℕ) : (rests h E (n + 1)).set = (rests h E n).set \ piece h E n :=
  rfl

theorem decreasing : Antitone (fun n ↦ (rests h E n).set) :=
  antitone_nat_of_succ_le fun _ ↦ sdiff_subset

theorem apart {i j : ℕ} (hne : i ≠ j) : Disjoint (piece h E i) (piece h E j) := by
  wlog hij : i < j generalizing i j
  · exact (this hne.symm (lt_of_le_of_ne (not_lt.mp hij) hne.symm)).symm
  rw [disjoint_left]
  intro y hi hj
  have hy : y ∈ (rests h E j).set := ((rests h E j).part_subset h E hj).1
  exact (decreasing h E (show i + 1 ≤ j from hij) hy).2 hi

theorem small_eventually (y : X) (hy : y ≠ x) : ∃ n, y ∉ (rests h E n).set := by
  have hi : StrictMono (fun n ↦ R.number x ((rests h E n).first h)) :=
    strictMono_nat_of_lt_succ fun n ↦ (rests h E n).first_lt h E
  let n := R.number x y + 1
  exact ⟨n, fun hn ↦ Nat.not_succ_le_self _ ((hi.id_le n).trans
    ((rests h E n).first_min h hn hy))⟩

theorem rest_tail (k : ℕ) (y : X) :
    y ∈ (rests h E k).set ↔ y = x ∨ ∃ n ≥ k, y ∈ piece h E n := by
  constructor
  · intro hy
    by_cases he : y = x
    · exact Or.inl he
    right
    by_contra hn
    have keep (m : ℕ) : y ∈ (rests h E (k + m)).set := by
      induction m with
      | zero => exact hy
      | succ m ih => exact ⟨ih, fun hu ↦ hn ⟨_, Nat.le_add_right k m, hu⟩⟩
    obtain ⟨n, hny⟩ := small_eventually h E y he
    exact hny (decreasing h E (Nat.le_add_left n k) (keep n))
  rintro (rfl | ⟨n, hn, hu⟩)
  · exact (rests h E k).mem
  exact decreasing h E hn ((rests h E n).part_subset h E hu).1

/-- A new row made up of earlier rows and the centre point. -/
def fresh (h : x ∉ leaves X) (E : R.Earlier x) : Row x where
  K n := (rests h E n).set
  mem n := (rests h E n).mem
  opened n := (rests h E n).opened
  compact n := (rests h E n).compact
  refine U hu := by
    obtain ⟨V, hv, ho, hx⟩ := mem_nhds_iff.mp hu
    have hc := (rests h E 0).compact.diff ho
    let W (n : ℕ) := (rests h E n).setᶜ
    have hw : (rests h E 0).set \ V ⊆ ⋃ n, W n := by
      intro y hy
      obtain ⟨n, hn⟩ := small_eventually h E y (fun he ↦ hy.2 (he.symm ▸ hx))
      exact mem_iUnion.mpr ⟨n, hn⟩
    obtain ⟨F, hF⟩ := hc.elim_finite_subcover W
      (fun n ↦ (rests h E n).compact.isClosed.isOpen_compl) hw
    refine ⟨F.sup id, fun y hy ↦ hv ?_⟩
    by_contra hn
    obtain ⟨m, hm, hu⟩ := mem_iUnion₂.mp (hF ⟨decreasing h E (Nat.zero_le _) hy, hn⟩)
    exact hu (decreasing h E (Finset.le_sup (f := id) hm) hy)

/-- A singleton row at an isolated point. -/
def singletonRow (x : X) (hx : x ∈ leaves X) : Row x where
  K _ := {x}
  mem _ := rfl
  opened _ := hx
  compact _ := isCompact_singleton
  refine _ hu := ⟨0, singleton_subset_iff.mpr (mem_of_mem_nhds hu)⟩

open Classical in
/-- The inductive step for a row of neighbourhoods. -/
def chooseRow (R : Roots X) (x : X) (E : R.Earlier x) : Row x :=
  if hx : x ∈ leaves X then singletonRow x hx else fresh hx E

/-- Construct every row by well-founded recursion. -/
def rows (R : Roots X) : ∀ x : X, Row x := R.wf.fix R.chooseRow

/-- Reference to the earlier rows. -/
abbrev earlier (R : Roots X) (x : X) : R.Earlier x := fun y _ ↦ R.rows y

theorem rows_eq (R : Roots X) (x : X) : R.rows x = R.chooseRow x (R.earlier x) := by
  unfold earlier rows
  rw [WellFounded.fix_eq]

theorem rows_nonleaf (R : Roots X) (h : x ∉ leaves X) :
    R.rows x = fresh h (R.earlier x) := by
  rw [R.rows_eq x, chooseRow, dite_eq_right h]

end Roots

end TopologyByExample.HalfLineBridges
