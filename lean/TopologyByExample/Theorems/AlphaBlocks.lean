/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Vendor.TallIdealPart01
import TopologyByExample.Theorems.LeafBundle030
import Mathlib.Tactic.TypeStar

/-!
# Whole finite blocks and nonmeagreness

For a hereditary family of sets of natural numbers, nonmeagreness
in Cantor space means that given any sequence of disjoint nonempty
finite sets, one member of the family contains infinitely many of them.
In the other case consecutive finite intervals already witness failure.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter TallIdeal

namespace TopologyByExample.Alpha

open RearrangementNumber

/-- Each sequence of disjoint nonempty finite sets has infinitely many
whole blocks in some member of the family. -/
def CoversBlocks (J : Set (Set ℕ)) : Prop :=
  ∀ F : ℕ → Set ℕ, (∀ i, (F i).Finite ∧ (F i).Nonempty) → Pairwise (Disjoint on F) →
    ∃ I ∈ J, {i | F i ⊆ I}.Infinite

variable {J : Set (Set ℕ)}

/-- A nonmeagre family contains whole blocks infinitely often.
This direction needs no closure assumptions. -/
theorem coversBlocks_of_not_isMeagre (h : ¬ IsMeagre (codes J)) : CoversBlocks J := by
  intro F hf hd
  have hex (n : ℕ) : ∃ j, n ≤ j ∧ ∀ i ∈ F j, n ≤ i := by
    have hfin (i : ℕ) : {k | i ∈ F k}.Finite := by
      apply Set.Subsingleton.finite
      exact fun _ hk _ hl ↦ by_contra fun hne ↦ disjoint_left.mp (hd hne) hk hl
    obtain ⟨j, hj, hm⟩ := (Ici_infinite n).exists_notMem_finite
      ((finite_Iio n).biUnion (t := fun i ↦ {k | i ∈ F k}) fun i _ ↦ hfin i)
    exact ⟨j, hj, fun i hi ↦ not_lt.mp fun h ↦ hm (mem_iUnion₂.mpr ⟨i, h, hi⟩)⟩
  choose j hj hu using hex
  choose g hg using fun n ↦ (hf (j n)).1.bddAbove
  by_contra! hn
  apply h
  refine IsMeagre.mono ?_
    (isMeagre_eventually_misses_blocks (fun n ↦ g n + 1) (fun _ _ ↦ true))
  intro z hz
  obtain ⟨m, hm⟩ := (hn (decode z) hz).bddAbove
  filter_upwards [eventually_gt_atTop m] with n hmn hall
  have hs : F (j n) ⊆ decode z :=
    fun i hi ↦ hall i (hu n i hi) (Nat.lt_succ_of_le (hg n hi))
  exact (hmn.trans_le (hj n)).not_ge (hm hs)

/-- In the meagre case, each member contains at most finitely many
whole intervals of some partition into successive finite intervals. -/
theorem intervals_of_isMeagre (hl : ∀ ⦃I K⦄, I ⊆ K → K ∈ J → I ∈ J)
    (hm : IsMeagre (codes J)) :
    ∃ t : ℕ → ℕ, t 0 = 0 ∧ StrictMono t ∧
      ∀ I ∈ J, {k | Ico (t k) (t (k + 1)) ⊆ I}.Finite := by
  classical
  obtain ⟨g, a, hg, ha⟩ := meagre_subset_eventually_misses_blocks hm
  let t : ℕ → ℕ := Nat.rec 0 fun _ n ↦ g n + 1
  have hgap (n) : g (t n) < t (n + 1) := Nat.lt_succ_self _
  have ht : StrictMono t := strictMono_nat_of_lt_succ fun n ↦ (hg _).trans (hgap n)
  obtain ⟨y, hy⟩ := exists_pasted_blocks t ht g a
  refine ⟨t, rfl, ht, fun I hi ↦ ?_⟩
  let z (i) := if i ∈ I then y i else false
  have hz : z ∈ codes J := by
    refine hl (I := decode z) ?_ hi
    intro i h
    by_contra hn
    simp only [decode, mem_ofPred, z, ite_eq_right hn, Bool.false_eq_true] at h
  obtain ⟨N, hN⟩ := eventually_atTop.mp (ha z hz)
  refine (finite_Iio N).subset fun k hk ↦ mem_Iio.mpr <| lt_of_not_ge fun hnk ↦ ?_
  apply hN (t k) (hnk.trans (ht.id_le k))
  intro i hki hi
  have him : i ∈ I := hk ⟨hki, hi.trans (hgap k)⟩
  simpa only [z, ite_eq_left him] using hy k (hgap k) i hki hi

/-- The finite-block characterization for hereditary families. -/
theorem coversBlocks_iff (hl : ∀ ⦃I K⦄, I ⊆ K → K ∈ J → I ∈ J) :
    CoversBlocks J ↔ ¬ IsMeagre (codes J) := by
  refine ⟨fun h hm ↦ ?_, coversBlocks_of_not_isMeagre⟩
  obtain ⟨t, _, ht, hb⟩ := intervals_of_isMeagre hl hm
  let F (i) := Ico (t i) (t (i + 1))
  have hd : Pairwise (Disjoint on F) := by
    intro i j hij
    refine disjoint_left.mpr fun k hi hj ↦ ?_
    rcases lt_or_gt_of_ne hij with h | h
    · exact hi.2.not_ge ((ht.monotone h).trans hj.1)
    exact hj.2.not_ge ((ht.monotone h).trans hi.1)
  obtain ⟨I, hi, hhit⟩ := h F (fun i ↦
    ⟨finite_Ico _ _, ⟨_, left_mem_Ico.mpr (ht (Nat.lt_succ_self i))⟩⟩) hd
  exact hhit (hb I hi)

end TopologyByExample.Alpha
