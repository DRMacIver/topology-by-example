/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.RecentProgress3Part2
public import TopologyByExample.OpenProblems.Resolved.Core

/-!
# TBE-OP-3979 and TBE-OP-3980: countably complete semitopological groups

On the group of integer sequences take as basic neighbourhoods of zero the sets `U k` consisting
of zero and all sequences whose first non-zero coordinate has index at least `k` and value `1` or
`-1`. This gives a zero-dimensional, first-countable, separable quasitopological group that is
countably complete in the sense of Frolík, but addition is not jointly continuous: twice a unit
vector never belongs to `U 0`. Hence a regular countably complete semitopological group need not
be a paratopological group, even when it is countably tight (TBE-OP-3979) or separable
(TBE-OP-3980).

The questions are from M. G. Tkachenko, *Paratopological and semitopological groups versus
topological groups*, Recent Progress in General Topology III, Problem 3.20.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Function Topology TopologicalSpace Filter
open TopologyByExample.OpenProblems.RecentProgress3Part2

namespace TopologyByExample.OpenProblems.Resolved.LeadingUnit

/-- The first non-zero coordinate of `g` is `n`, and its value is `1` or `-1`. -/
private def Lead (g : ℕ → ℤ) (n : ℕ) : Prop := (∀ m < n, g m = 0) ∧ (g n = 1 ∨ g n = -1)

/-- The basic neighbourhoods of zero. -/
private def U (k : ℕ) : Set (ℕ → ℤ) := {g | g = 0 ∨ ∃ n ≥ k, Lead g n}

private theorem zero_of_mem {k : ℕ} {g : ℕ → ℤ} (h : g ∈ U k) {m : ℕ} (hm : m < k) : g m = 0 := by
  rcases h with rfl | ⟨n, hn, hl⟩
  · rfl
  · exact hl.1 m (hm.trans_le hn)

private theorem U_anti {k l : ℕ} (h : k ≤ l) : U l ⊆ U k := by
  rintro g (rfl | ⟨n, hn, hl⟩)
  · exact Or.inl rfl
  · exact Or.inr ⟨n, h.trans hn, hl⟩

private theorem lead_congr {g h : ℕ → ℤ} {n : ℕ} (e : ∀ m ≤ n, g m = h m) :
    Lead g n → Lead h n := by
  rintro ⟨h1, h2⟩
  exact ⟨fun m hm ↦ (e m hm.le).symm.trans (h1 m hm), by rwa [← e n le_rfl]⟩

private theorem add_lead {k n : ℕ} {p : ℕ → ℤ} (h : Lead p n) {u : ℕ → ℤ} (hu : u ∈ U k)
    (hk : n < k) : Lead (p + u) n :=
  lead_congr (fun m hm ↦ by simp [zero_of_mem hu (hm.trans_lt hk)]) h

/-- The system of basic neighbourhoods. -/
private def S : ZeroNhds.System (ℕ → ℤ) ℕ where
  U := U
  ne := ⟨0⟩
  zero_mem _ := Or.inl rfl
  dir i j := ⟨max i j, fun _ h ↦ ⟨U_anti (le_max_left _ _) h, U_anti (le_max_right _ _) h⟩⟩
  opn k p hp := by
    rcases hp with rfl | ⟨n, hn, hl⟩
    · exact ⟨k, fun u hu ↦ by rwa [zero_add]⟩
    · exact ⟨n + 1, fun u hu ↦ Or.inr ⟨n, hn, add_lead hl hu n.lt_succ_self⟩⟩

private theorem compl (i : ℕ) (g : ℕ → ℤ) (hg : g ∉ S.U i) : ∃ j, ∀ u ∈ S.U j, g + u ∉ S.U i := by
  classical
  have h0 : ∃ n, g n ≠ 0 := by
    by_contra! h
    exact hg (Or.inl (funext h))
  refine ⟨Nat.find h0 + 1, fun u hu hs ↦ hg ?_⟩
  have e (m) (hm : m ≤ Nat.find h0) : (g + u) m = g m := by
    simp [zero_of_mem hu (Nat.lt_succ_of_le hm)]
  rcases hs with h | ⟨n, hn, hl⟩
  · exact absurd ((e _ le_rfl).symm.trans (congrFun h _)) (Nat.find_spec h0)
  · refine Or.inr ⟨n, hn, lead_congr (fun m hm ↦ e m (hm.trans ?_)) hl⟩
    by_contra! hlt
    exact Nat.find_spec h0 ((e _ le_rfl).symm.trans (hl.1 _ hlt))

private theorem not_para (h : letI := S.top; IsParatopologicalGroup (Multiplicative (ℕ → ℤ))) :
    False := by
  obtain ⟨k, hk⟩ := S.exists_add_mem h 0
  have he : Pi.single k (1 : ℤ) ∈ S.U k :=
    Or.inr ⟨k, le_rfl, fun m hm ↦ Pi.single_eq_of_ne hm.ne _, Or.inl (Pi.single_eq_same _ _)⟩
  have hm := hk _ he _ he
  have h2 : (Pi.single k 1 + Pi.single k 1 : ℕ → ℤ) k = 2 := by
    simp [one_add_one_eq_two]
  rcases hm with h0 | ⟨n, -, hl⟩
  · rw [h0] at h2
    simp at h2
  · rcases lt_trichotomy n k with hlt | rfl | hlt
    · have : (Pi.single k 1 + Pi.single k 1 : ℕ → ℤ) n = 0 := by simp [Pi.single_eq_of_ne hlt.ne]
      rcases hl.2 with h | h <;> rw [this] at h <;> norm_num at h
    · rcases hl.2 with h | h <;> rw [h2] at h <;> norm_num at h
    · rw [hl.1 k hlt] at h2
      norm_num at h2

private theorem t35 : @T35Space (ℕ → ℤ) S.top := by
  refine S.t35 compl fun g h ↦ funext fun n ↦ ?_
  exact zero_of_mem (h (n + 1)) n.lt_succ_self

private theorem countablyComplete :
    letI := S.top
    IsCountablyCompleteSpace (ℕ → ℤ) := by
  let := S.top
  refine ⟨fun n ↦ {s | ∃ a j, n ≤ j ∧ s = {x | x - a ∈ S.U j}}, fun n ↦
    S.isTopologicalBasis (fun j ↦ n ≤ j) fun i ↦ ⟨max n i, le_max_left _ _,
      U_anti (le_max_right _ _)⟩, ?_⟩
  intro k V hk hV hF
  choose g j hj hVe using hV
  have hjn (n) : n ≤ j n := (hk.id_le n).trans (hj n)
  have hagree (n) {y : ℕ → ℤ} (hy : y ∈ V n) {t : ℕ} (ht : t < j n) : y t = g n t := by
    rw [hVe] at hy
    exact sub_eq_zero.1 (zero_of_mem hy ht)
  have hpair (n m) : ∃ y, y ∈ V n ∧ y ∈ V m := by
    obtain ⟨y, hy⟩ := hF {n, m}
    simp only [Finset.mem_insert, Finset.mem_singleton, iInter_iInter_eq_or_left,
      iInter_iInter_eq_left, mem_inter_iff] at hy
    exact ⟨y, hy⟩
  let x : ℕ → ℤ := fun t ↦ g (t + 1) t
  have hx (n) {t : ℕ} (ht : t < j n) : x t = g n t := by
    obtain ⟨y, h1, h2⟩ := hpair (t + 1) n
    rw [← hagree n h2 ht]
    exact (hagree (t + 1) h1 (hjn (t + 1))).symm
  refine ⟨x, mem_iInter.2 fun n ↦ subset_closure ?_⟩
  rw [hVe]
  change x - g n ∈ U (j n)
  by_cases hxn : x - g n = 0
  · exact Or.inl hxn
  classical
  have h0 : ∃ s, (x - g n) s ≠ 0 := by
    by_contra! h
    exact hxn (funext h)
  set s := Nat.find h0 with hs
  obtain ⟨y, h1, h2⟩ := hpair n (s + 1)
  have hsm : s < j (s + 1) := hjn (s + 1)
  have e (t) (ht : t ≤ s) : (y - g n) t = (x - g n) t := by
    simp only [Pi.sub_apply]
    rw [hagree _ h2 (ht.trans_lt hsm), hx _ (ht.trans_lt hsm)]
  have hy : y - g n ∈ U (j n) := by rw [hVe] at h1; exact h1
  rcases hy with h | ⟨t, ht, hl⟩
  · exact absurd ((e s le_rfl).symm.trans (congrFun h s)) (Nat.find_spec h0)
  · refine Or.inr ⟨t, ht, lead_congr (fun m hm ↦ e m (hm.trans ?_)) hl⟩
    by_contra! hlt
    exact Nat.find_spec h0 ((e s le_rfl).symm.trans (hl.1 s hlt))

private theorem separable : @SeparableSpace (ℕ → ℤ) S.top := by
  let := S.top
  refine ⟨range (fun p : List ℤ ↦ fun n ↦ p.getD n 0), countable_range _, fun x ↦ ?_⟩
  refine S.mem_closure_iff.2 fun k ↦ ?_
  let d : ℕ → ℤ := fun n ↦ if n < k then x n else if n = k then x k + 1 else 0
  refine ⟨d - x, Or.inr ⟨k, le_rfl, fun m hm ↦ by simp [d, hm], Or.inl (by simp [d])⟩, ?_⟩
  refine ⟨(List.range (k + 1)).map d, funext fun n ↦ ?_⟩
  rw [add_sub_cancel]
  by_cases hn : n < k + 1
  · simp [List.getD, hn]
  · have h1 : ¬ n < k := by omega
    have h2 : n ≠ k := by omega
    simp [List.getD, hn, d, h1, h2]

/-- **TBE-OP-3979** is refuted: a regular countably complete countably tight semitopological group
need not be a paratopological group. -/
theorem op3979 : ¬ TkachenkoCountablyCompleteCountablyTightSemitopIsParatop := by
  intro h
  let := S.top
  have : T35Space (ℕ → ℤ) := t35
  have : FirstCountableTopology (ℕ → ℤ) := S.firstCountable
  refine not_para (h (Multiplicative (ℕ → ℤ)) S.isSemitopologicalGroup
    (inferInstanceAs (RegularSpace (ℕ → ℤ))) (inferInstanceAs (T1Space (ℕ → ℤ)))
    countablyComplete ⟨fun A x hx ↦ ?_⟩)
  obtain ⟨a, ha, hl⟩ := (mem_closure_iff_seq_limit (X := ℕ → ℤ)).1 hx
  exact ⟨range a, range_subset_iff.2 ha, countable_range a,
    mem_closure_of_tendsto hl (Eventually.of_forall fun n ↦ mem_range_self n)⟩

/-- **TBE-OP-3980** is refuted: a regular countably complete separable semitopological group need
not be a paratopological group. -/
theorem op3980 : ¬ TkachenkoCountablyCompleteSeparableSemitopIsParatop := by
  intro h
  let := S.top
  have : T35Space (ℕ → ℤ) := t35
  exact not_para (h (Multiplicative (ℕ → ℤ)) S.isSemitopologicalGroup
    (inferInstanceAs (RegularSpace (ℕ → ℤ))) (inferInstanceAs (T1Space (ℕ → ℤ)))
    countablyComplete separable)

end TopologyByExample.OpenProblems.Resolved.LeadingUnit
