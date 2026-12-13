/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0917.Arms

/-!
# The local branch count recovers each mark

Choose one point besides the center in each subcontinuum, then the first
coordinate where it differs from the center. These coordinates are distinct.
At every chosen coordinate except the least, the corresponding sheet must
attach precisely at the center. This also rules out unmarked centers.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace
open TopologyByExample.RigidPseudoArcTree TopologyByExample.RigidPseudoArcTree.Schedule

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0917

noncomputable section

variable {p x y : Space} {i j : ℕ}

private theorem diff_at_later (h : x.val i ≠ p.val i) (hij : i ≤ j) (hp : p.val j ≠ base) :
    x.val j ≠ p.val j := by
  intro he
  rcases hij.eq_or_lt with rfl | hlt
  · exact h he
  exact h (active_eq (he.symm ▸ hp) hp hlt)

/-- If the first differences of two points from `p` are ordered and no coordinate
witnesses both differences, the later sheet is attached at `p`. -/
theorem later_attaches (hij : i < j) (hx : x.val i ≠ p.val i)
    (hy : y.val j ≠ p.val j) (hmin : ∀ m < j, y.val m = p.val m)
    (hd : ∀ m, x.val m ≠ p.val m → y.val m ≠ p.val m → False) : sheet j base = p := by
  have hs : p ∈ finiteStage j := by
    intro m hm
    by_contra hne
    exact hd m (diff_at_later hx (hij.le.trans hm) hne) (diff_at_later hy hm hne)
  have hj : y.val j ≠ base := hy.trans_eq (hs j le_rfl)
  rw [← active_trunc hj]
  refine Eq.trans ?_ (trunc_eq_self parent_lt hs)
  apply Subtype.ext
  funext m
  by_cases hm : m < j
  · simp [trunc, hm, hmin m hm]
  · simp [trunc, hm]

variable {U : Set Space} {n : ℕ}

/-- First differences give an injection, with at most one index that is not
a child attached at the center. -/
theorem Arms.directions (ha : Arms p U n) :
    ∃ (d : Branches n → ℕ) (a : Branches n), Injective d ∧
      ∀ b ≠ a, d b ≠ 0 ∧ sheet (d b) base = p := by
  classical
  obtain ⟨K, hK, hd⟩ := ha
  choose x hx hne using fun a ↦ (hK a).2.2.2.1.exists_ne p
  have diff (a) : ∃ i, (x a).val i ≠ p.val i := by
    by_contra! h
    exact hne a (Subtype.ext (funext h))
  let d (a) := Nat.find (diff a)
  have hsep (a b) (hab : a ≠ b) (m : ℕ) (h : (x a).val m ≠ p.val m)
      (h' : (x b).val m ≠ p.val m) : False := by
    obtain ⟨-, hc, hp, -, hm⟩ := hK a
    obtain ⟨-, hc', hp', -, hm'⟩ := hK b
    exact separate_variation hc hp hc' hp' hm hm' (hd a b hab)
      (Varies.of_ne (hx a) hm h) (Varies.of_ne (hx b) hm' h')
  have hi : Injective d := by
    intro a b he
    by_contra hn
    exact hsep a b hn (d a) (Nat.find_spec (diff a)) (by rw [he]; exact Nat.find_spec (diff b))
  obtain ⟨a, -, hmin⟩ := Finset.exists_min_image Finset.univ d Finset.univ_nonempty
  refine ⟨d, a, hi, fun b hb ↦ ?_⟩
  have hlt : d a < d b := lt_of_le_of_ne (hmin b (Finset.mem_univ _)) (hi.ne hb.symm)
  refine ⟨by omega, later_attaches hlt (Nat.find_spec (diff a))
    (Nat.find_spec (diff b)) ?_ (hsep a b hb.symm)⟩
  exact fun m hm ↦ not_not.mp (Nat.find_min (diff b) hm)

/-- Any two nondegenerate subcontinua meeting only at the center force
the center to be a mark. -/
theorem Arms.is_mark (ha : Arms p U n) : ∃ i k, markPoint i k = p := by
  obtain ⟨d, a, -, hd⟩ := ha.directions
  obtain ⟨b, hb⟩ := exists_ne a
  obtain ⟨h0, he⟩ := hd b hb
  refine ⟨parent (d b), markIndex (d b), ?_⟩
  exact (stagePiece_base parent_lt h0).symm.trans he

/-- At a mark, the schedule bounds the size of every such family. -/
theorem arms_bound {i k : ℕ} (ha : Arms (markPoint i k) U n) : n ≤ Nat.pair i k := by
  classical
  obtain ⟨d, a, hi, hd⟩ := ha.directions
  let g (b : Branches n) : Branches (Nat.pair i k) :=
    if h : b = a then none
    else some ((childEquiv i k).symm ⟨d b, (hd b h).1,
      (stagePieceBase_eq_mark_iff (hd b h).1).mp (hd b h).2⟩)
  let r (u : Branches (Nat.pair i k)) := u.elim (d a) fun j ↦ (childEquiv i k j).val
  have hrg (b) : r (g b) = d b := by
    by_cases h : b = a
    · subst b
      simp [g, r]
    · simp [g, r, h]
  have hgi : Injective g := fun b c he ↦
    hi ((hrg b).symm.trans ((congrArg r he).trans (hrg c)))
  simpa [Branches] using Fintype.card_le_of_injective g hgi

end

end TopologyByExample.OpenProblems.Solutions.TbeOp0917
