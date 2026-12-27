/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DowkerBounded.Chain

/-!
# Reflection of a finite initial segment of a Moore chain

A sufficiently late point below the limit with the prescribed restriction of the lower
function contributes a common suffix at every stage. We separate this calculation from
the selection of such a point in an unbounded set.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Order

namespace TopologyByExample.DowkerBounded

open OpenProblems.Solutions.MooreLSpace

namespace Run

variable {e : Ω → Ω → ℕ} {L : Ω → Ω → Finset Ω} {U B : Set Ω} {d : Ω}
    (R : Run e L U B d)

/-- Data fixed at one lower ordinal through all stages up to `N`. -/
def Realizes (N : ℕ) (a : Ω) : Prop :=
  (∀ y ≤ R.x, e a y = e (R.a 0 0) y) ∧
    ∃ n : ℕ, ∀ m ≤ N, first (L a (R.b m)) = R.x ∧ osc e L a (R.b m) = n + m

private theorem join (hL : LowerTraceAxioms L) (m : ℕ) {a : Ω} (ha : a < d)
    (hs : ∀ x ∈ L d (R.b m), ∀ y ∈ L a d, x < y)
    (hf : ∀ x ∈ L d (R.b m), e a x = e (R.a m 0) x)
    (hg : ∀ y ∈ L a d, e (R.b m) y = e d y) :
    first (L a (R.b m)) = R.x ∧
      osc e L a (R.b m) =
        oscList (e (R.a 0 0)) (e (R.b 0)) ((L d (R.b 0)).sort (· ≤ ·)) +
        oscList (e a) (e d) ((L a d).sort (· ≤ ·)) + m := by
  have hc : L a (R.b m) = L d (R.b m) ∪ L a d := by
    rw [hL.concat a d _ ha.le (R.above hL m).le hs, Finset.union_comm]
  refine ⟨by rw [hc, first_union (R.trace_nonempty m) hs, R.first_eq], ?_⟩
  have ht : ∀ x, ((L d (R.b m)).sort (· ≤ ·)).getLast? = some x → e (R.b m) x < e a x := by
    intro x hx
    obtain ⟨hm, hmax⟩ := getLast?_sort hx
    obtain ⟨y, hy, hmy, hgt⟩ := (R.good m).2.2.2.2 0
    rw [hf x hm, le_antisymm (hmy x hm) (hmax y hy)]
    exact hgt
  unfold osc
  rw [hc, sort_union_of_lt _ _ hs, oscList_append_of_last_gt _ ht,
    oscList_congr (s := e (R.a m 0)) (t := e (R.b m))
      (fun x hx ↦ hf x (by simpa using hx)) (fun _ _ ↦ rfl), R.count,
    oscList_congr (l := (L a d).sort (· ≤ ·)) (s := e a) (t := e d)
      (fun _ _ ↦ rfl) (fun y hy ↦ hg y (by simpa using hy)), Nat.add_right_comm]

/-- A common restriction and a cutoff suffice to realize the whole finite run. -/
theorem patch (he : CoherentFTO e) (hL : LowerTraceAxioms L) (hd : IsSuccLimit d) (N : ℕ) :
    ∃ r < d, ∃ q < d, ∀ a, q < a → a < d → (∀ y < r, e a y = e (R.a N 0) y) →
      R.Realizes N a := by
  obtain ⟨r, hrd, hr⟩ := exists_gt_of_finite hd
    (S := (⋃ m : Fin (N + 1), {y | y < d ∧ e (R.b m) y ≠ e d y}) ∪ ↑(L d (R.b N)))
    ((finite_iUnion fun m : Fin (N + 1) ↦ he.finite_ne' (R.above hL m).le).union
      (L d _).finite_toSet)
    (by
      rintro y (hy | hy)
      · obtain ⟨m, hm⟩ := mem_iUnion.mp hy
        exact hm.1
      exact hL.lt_of_mem hd.bot_lt hy)
  obtain ⟨q, hqd, hq⟩ := hL.limit d hd r hrd
  refine ⟨r, hrd, q, hqd, fun a hqa had ha ↦ ⟨?_, ?_⟩⟩
  · intro y hy
    exact (ha y (hy.trans_lt (hr _ (Or.inr (R.x_mem N))))).trans (R.lower_fixed N y hy)
  refine ⟨_, fun m hm ↦ R.join hL m had ?_ ?_ ?_⟩
  · intro x hx y hy
    exact (hr x (Or.inr ((R.rel m N hm).1 hx))).trans (hq a hqa had y hy)
  · intro x hx
    exact (ha x (hr x (Or.inr ((R.rel m N hm).1 hx)))).trans
      (((R.rel m N hm).2.2.1 0).of_mem hx)
  intro y hy
  by_contra hn
  have h := hL.lt_of_mem (bot_le.trans_lt hqa) hy
  exact lt_asymm (hq a hqa had y hy)
    (hr y (Or.inl (mem_iUnion.mpr ⟨⟨m, Nat.lt_succ_of_le hm⟩, h.trans had, hn⟩)))

/-- The initial data can be fixed before choosing the finite length of the progression. -/
theorem realize (he : CoherentFTO e) (hL : LowerTraceAxioms L) (hd : IsSuccLimit d)
    (hp : PickBelow e (singles U) d) {q : Ω} (hq : q < d) (N : ℕ) :
    ∃ a ∈ U, q < a ∧ a < d ∧ R.Realizes N a := by
  obtain ⟨r, hr, b, hb, h⟩ := R.patch he hL hd N
  obtain ⟨u, hu, hw, hf⟩ :=
    hp (R.a N) (R.good N).1 (R.good N).2.1 (max q b) (max_lt hq hb) r hr
  exact ⟨u 0, hu, (le_max_left _ _).trans_lt (hw 0).1, (hw 0).2,
    h _ ((le_max_right _ _).trans_lt (hw 0).1) (hw 0).2 (hf 0)⟩

end Run

end TopologyByExample.DowkerBounded
