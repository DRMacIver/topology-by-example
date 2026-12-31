/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.VanDouwen.Box
public import TopologyByExample.OpenProblems.Resolved.VanDouwen.Cut

/-!
# Adjoining a sequence with fresh coordinates

Choose one high coordinate in each new term that is absent from all
the others. Subtract the indicated terms on the first finitely many
of these coordinates. On the new sequence the corrected values are
eventually zero. On each old sequence only finitely many terms are
changed. Thus every new compact expression meets the first array
inside an old compact expression.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.VanDouwen

open TopologicalSpace
open Cardinal hiding univ

variable {S : Seqs} {f : ℕ → ℕ} {z : ℕ → G}

/-- A high coordinate distinguishing each term from every other term. -/
structure Marks (f : ℕ → ℕ) (z : ℕ → G) where
  /-- Row of the distinguishing coordinate of each term. -/
  row : ℕ → ℕ
  /-- Column of the distinguishing coordinate of each term. -/
  col : ℕ → ℕ
  grows : ∀ i, i ≤ row i
  high : ∀ i, f (row i) ≤ col i
  hits : ∀ i j, (z j).val.2 (row i) (col i) ≠ 0 ↔ i = j

private def pick (a : G) (v : F) : G := if v = 0 then 0 else a

private theorem pick_add (a : G) (x y : F) : pick a (x+y) = pick a x + pick a y := by
  have one : ∀ v : F, v ≠ 0 → v = 1 := by decide
  by_cases hx : x = 0
  · simp [pick,hx]
  by_cases hy : y = 0
  · simp [pick,hy]
  rw [one x hx,one y hy,show (1 : F) + 1 = 0 by decide]
  simp [pick,twice]

namespace Marks

variable (m : Marks f z)

private def correct (n : ℕ) (x : G) :=
  x + ∑ i ∈ Finset.range n, pick (z i) (x.val.2 (m.row i) (m.col i))

private theorem add (n : ℕ) (x y : G) :
    m.correct n (x+y) = m.correct n x + m.correct n y := by
  simp only [correct,AddSubgroup.coe_add,Prod.snd_add,Pi.add_apply,Finsupp.add_apply,pick_add,
    Finset.sum_add_distrib]
  exact add_add_add_comm ..

private theorem fixed (n : ℕ) {x : G} (h : Short f x) : m.correct n x = x := by
  unfold correct
  rw [Finset.sum_eq_zero fun i _ ↦ show pick _ _ = 0 from
    ite_eq_left (h _ _ (m.high i)),add_zero]

private theorem zero (i n : ℕ) (hi : i < n) : m.correct n (z i) = 0 := by
  unfold correct
  rw [Finset.sum_eq_single_of_mem i (Finset.mem_range.mpr hi)]
  · rw [pick,ite_eq_right ((m.hits _ _).mpr rfl),twice]
  · intro j _ hj
    exact ite_eq_left (not_ne_iff.mp (mt (m.hits j i).mp hj))

private theorem stable (x : G) : ∃ y, ∀ᶠ n in atTop, m.correct n x = y := by
  obtain ⟨N,hN⟩ := eventual_row_bound x
  refine ⟨m.correct N x,?_⟩
  filter_upwards [eventually_ge_atTop N] with n hn
  unfold correct
  congr 1
  refine (Finset.sum_subset (Finset.range_mono hn) ?_).symm
  intro i _ hi
  have he := hN (m.row i) ((not_lt.mp (mt Finset.mem_range.mpr hi)).trans (m.grows i))
  simp [pick,he]

private theorem old (w : S) (hw : ∀ᶠ i in atTop, Short f (w.val i)) :
    ∃ c : Box S, ∀ x ∈ insert 0 (range w.val), ∀ᶠ n in atTop, m.correct n x ∈ c.val := by
  obtain ⟨N,hN⟩ := eventually_atTop.mp hw
  have h (k : ℕ) : ∃ c : Box S, (Expr.val (.seq w)) ⊆ c.val ∧
      ∀ i < k, ∀ᶠ n in atTop, m.correct n (w.val i) ∈ c.val := by
    induction k with
    | zero => exact ⟨.seq w,subset_rfl,fun _ hi ↦ (Nat.not_lt_zero _ hi).elim⟩
    | succ k ih =>
      obtain ⟨a,ha,hk⟩ := ih
      obtain ⟨y,hy⟩ := m.stable (w.val k)
      refine ⟨.pair a (.pt y),ha.trans subset_union_left,fun i hi ↦ ?_⟩
      rcases (Nat.le_of_lt_succ hi).eq_or_lt with rfl | h
      · exact hy.mono fun _ he ↦ Or.inr he
      exact (hk i h).mono fun _ he ↦ Or.inl he
  obtain ⟨c,hc,hk⟩ := h N
  refine ⟨c,fun x hx ↦ ?_⟩
  rcases hx with rfl | ⟨i,rfl⟩
  · exact Eventually.of_forall fun n ↦ by
      rw [m.fixed n (show Short f 0 from fun _ _ _ ↦ rfl)]
      exact hc (Or.inl rfl)
  rcases lt_or_ge i N with h | h
  · exact hk i h
  · exact Eventually.of_forall fun n ↦ by
      rw [m.fixed n (hN i h)]
      exact hc (Or.inr (mem_range_self i))

private theorem retract (hs : ∀ w ∈ S, ∀ᶠ n in atTop, Short f (w n))
    (b : Box (insert z S)) :
    ∃ c : Box S, ∀ x ∈ b.val, ∀ᶠ n in atTop, m.correct n x ∈ c.val := by
  induction b with
  | pt x =>
    obtain ⟨y,hy⟩ := m.stable x
    refine ⟨.pt y,?_⟩
    rintro _ (rfl : _ = x)
    exact hy
  | seq w =>
    rcases w with ⟨w,rfl|hw⟩
    · refine ⟨.pt 0,?_⟩
      rintro _ (rfl | ⟨i,rfl⟩)
      · exact Eventually.of_forall fun n ↦ m.fixed n (show Short f 0 from fun _ _ _ ↦ rfl)
      exact (eventually_gt_atTop i).mono (fun n hn ↦ m.zero i n hn)
    exact m.old ⟨w,hw⟩ (hs w hw)
  | pair a b ha hb =>
    obtain ⟨c,hc⟩ := ha
    obtain ⟨d,hd⟩ := hb
    refine ⟨.pair c d,?_⟩
    rintro x (hx|hx)
    · exact (hc x hx).mono fun _ h ↦ Or.inl h
    exact (hd x hx).mono fun _ h ↦ Or.inr h
  | sum a b ha hb =>
    obtain ⟨c,hc⟩ := ha
    obtain ⟨d,hd⟩ := hb
    refine ⟨.sum c d,?_⟩
    rintro _ ⟨x,hx,y,hy,rfl⟩
    filter_upwards [hc x hx,hd y hy] with n hn hk
    exact ⟨_,hn,_,hk,(m.add n x y).symm⟩

include m in
theorem preserve (hb : Bounded S) (hs : ∀ w ∈ S, ∀ᶠ n in atTop, Short f (w n)) :
    Bounded (insert z S) := by
  intro b
  obtain ⟨c,hc⟩ := m.retract hs b
  obtain ⟨N,hN⟩ := hb c
  refine ⟨N,fun r hr k hk ↦ hN r hr k ?_⟩
  obtain ⟨n,hn⟩ := (hc _ hk).exists
  rwa [m.fixed n (show Short f (u r k) from fun _ _ _ ↦ rfl)] at hn

end Marks

end TopologyByExample.OpenProblems.Resolved.VanDouwen
