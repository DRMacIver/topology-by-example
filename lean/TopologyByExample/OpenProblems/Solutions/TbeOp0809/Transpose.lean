/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0809.Cover

/-!
# Transposing the incidence between probes and points

For all but countably many points of any prescribed set C, the union of all open
ball traces in C that contain that point and are individually countable is itself
countable. To prove this, first fix rational margins. An uncountable counterexample
then yields a separated set of centres, to which we apply the countable hitting
theorem in the reverse direction.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0809

open Set Metric Topology TopologicalSpace Function

noncomputable section


variable {X : Type} [MetricSpace X] {f : Spaced O X}

/-- Points that can occur with i in a countable outer trace on C. -/
@[expose] def together (f : Spaced O X) (C : Set O) (i : O) : Set O :=
  {j | j ∈ C ∧ ∃ p, (trace f p ∩ C).Countable ∧ i ∈ trace f p ∧ j ∈ trace f p}

private def same_margin (f : Spaced O X) (C : Set O) (r s : ℚ) (i : O) : Set O :=
  {j | j ∈ C ∧ ∃ p, (trace f p ∩ C).Countable ∧ i ∈ near f p ∧ j ∈ near f p ∧
    p.r = r ∧ p.s = s}

private theorem bounded_gap {p q : Probe X} {r s : ℚ} {i : O}
    (hi : i ∈ near f p) (hj : i ∉ trace f q) (hr : p.r = r) (hs : q.s = s) :
    (s : ℝ) - r ≤ dist p.x q.x := by
  have ha : dist p.x (f.pt i) ≤ r := hr ▸ (show dist _ _ ≤ _ from hi)
  have hb : (s : ℝ) ≤ dist q.x (f.pt i) :=
    hs ▸ le_of_not_gt (show ¬dist q.x (f.pt i) < q.s from hj)
  linarith [dist_triangle q.x p.x (f.pt i), dist_comm q.x p.x]

private theorem margin_small (hn : WNormal X) (f : Spaced O X) (C : Set O) (r s : ℚ) :
    {i | i ∈ C ∧ ¬(same_margin f C r s i).Countable}.Countable := by
  classical
  by_contra h
  obtain ⟨u, hu, hm⟩ := many h
  obtain ⟨e⟩ := repeat_requests
  let task (t : O) := u (e t).1
  let J := {p : Probe X // (trace f p ∩ C).Countable ∧ p.r = r ∧ p.s = s}
  let P (t : O) (N : Set O) (z : J) :=
    task t ∈ near f z.val ∧ ∃ j ∈ near f z.val, j ∈ C ∧ j ∉ N
  have step (t : O) (N : Set O) (hN : N.Countable) : ∃ z, P t N z := by
    obtain ⟨j, ⟨hj, p, hc, hi, hj', hr, hs⟩, h⟩ := fresh (hm (e t).1).2 hN
    exact ⟨⟨p, hc, hr, hs⟩, hi, j, hj', hj, h⟩
  obtain ⟨z, hz⟩ := select (fun a : J ↦ trace f a.val ∩ C)
    (fun a ↦ a.property.1) P step
  let c (i : O) := (z i).val.x
  have gap : (r : ℝ) < s := by
    simpa only [(z ⊥).property.2.1, (z ⊥).property.2.2] using (z ⊥).val.gap
  have sep {i j : O} (hij : i < j) : (s : ℝ) - r ≤ dist (c j) (c i) := by
    obtain ⟨k, hk, hkC, hno⟩ := (hz j).2
    apply bounded_gap (q := (z i).val) hk _ (z j).property.2.1 (z i).property.2.2
    intro hy
    exact hno (mem_iUnion.mpr ⟨i, mem_iUnion.mpr ⟨hij, hy, hkC⟩⟩)
  have pair : Pairwise fun i j ↦ (s : ℝ) - r ≤ dist (c i) (c j) := by
    intro i j hij
    rcases lt_or_gt_of_ne hij with hlt | hlt
    · rw [dist_comm]; exact sep hlt
    · exact sep hlt
  let g : Spaced O X := ⟨c, _, sub_pos.mpr gap, pair⟩
  let q (i : O) : Probe X := ⟨f.pt (u i), r, s, gap⟩
  have hits (i : O) : ¬(near g (q i)).Countable := by
    intro hc
    let a (j : O) := e.symm (i, j)
    have ha : Injective a := fun _ _ he ↦ (Prod.mk.inj (e.symm.injective he)).2
    apply many_range ha
    apply Countable.mono _ hc
    rintro _ ⟨j, rfl⟩
    change dist (f.pt (u i)) (c (a j)) ≤ r
    rw [dist_comm, ← (z (a j)).property.2.1]
    have he : task (a j) = u i := by simp [task, a]
    exact he ▸ (hz (a j)).1
  obtain ⟨N, hN, hcover⟩ := cover hn q hits
  have small : (⋃ k ∈ N, trace f (z k).val ∩ C).Countable :=
    hN.biUnion fun k _ ↦ (z k).property.1
  apply many_range hu
  apply Countable.mono _ small
  rintro _ ⟨i, rfl⟩
  obtain ⟨k, hk, htrace⟩ := hcover i
  refine mem_biUnion hk ⟨?_, (hm i).1⟩
  change dist (z k).val.x (f.pt (u i)) < (z k).val.s
  rw [(z k).property.2.2, dist_comm]
  exact htrace

/-- Only countably many points have uncountable unions of countable traces. -/
theorem together_small (hn : WNormal X) (f : Spaced O X) (C : Set O) :
    {i | i ∈ C ∧ ¬(together f C i).Countable}.Countable := by
  let E (r s : ℚ) := {i | i ∈ C ∧ ¬(same_margin f C r s i).Countable}
  have hc : (⋃ r, ⋃ s, E r s).Countable :=
    countable_iUnion fun r ↦ countable_iUnion fun s ↦ margin_small hn f C r s
  apply Countable.mono _ hc
  rintro i ⟨hi, hn⟩
  by_contra he
  have small (r s) : (same_margin f C r s i).Countable := by
    by_contra h
    exact he (mem_iUnion.mpr ⟨r, mem_iUnion.mpr ⟨s, hi, h⟩⟩)
  apply hn
  apply Countable.mono _ (countable_iUnion fun r ↦ countable_iUnion (small r))
  rintro j ⟨hj, p, hp, hi', hj'⟩
  obtain ⟨r, hr, hgap⟩ := exists_rat_btwn
    (show max (dist p.x (f.pt i)) (dist p.x (f.pt j)) < p.s from max_lt hi' hj')
  obtain ⟨h₁, h₂⟩ := max_lt_iff.mp hr
  exact mem_iUnion.mpr ⟨r, mem_iUnion.mpr
    ⟨p.s, hj, ⟨p.x, r, p.s, hgap⟩, hp, h₁.le, h₂.le, rfl, rfl⟩⟩

private theorem avoid_blocks (hn : WNormal X) (b : O → Block f)
    (hd : Pairwise fun i j ↦ Disjoint (b i).B (b j).B)
    (hs : ∀ i, (trace f (b i).p ∩ (⋃ j, (b j).B)).Countable) : False := by
  classical
  let C := ⋃ j, (b j).B
  let E := {i | i ∈ C ∧ ¬(together f C i).Countable}
  have he : E.Countable := together_small hn f C
  have avoid (N : Set O) (hc : N.Countable) : ∃ i, Disjoint (b i).B N := by
    by_contra h
    have hh (i : O) : ∃ y ∈ (b i).B, y ∈ N := by
      by_contra! h'
      exact h ⟨i, disjoint_left.mpr (fun _ hy ↦ h' _ hy)⟩
    choose y hy hy' using hh
    have hinj : Injective y :=
      fun i j eq ↦ by
        by_contra hne
        exact disjoint_left.mp (hd hne) (hy i) (eq.symm ▸ hy j)
    exact many_range hinj (Countable.mono (range_subset_iff.mpr hy') hc)
  let J := {i | Disjoint (b i).B E}
  let D (i : ↥J) := ⋃ k ∈ (b i.val).B, together f C k
  have sub (i : O) : (b i).B ⊆ C := subset_iUnion (fun i ↦ (b i).B) i
  have small (i : ↥J) : (D i).Countable := by
    apply (b i.val).small.biUnion
    intro k hk
    by_contra he'
    exact disjoint_left.mp i.property hk ⟨sub _ hk, he'⟩
  let P (_ : O) (N : Set O) (i : ↥J) := Disjoint (b i.val).B N
  have step (i N) (hc : N.Countable) : ∃ j, P i N j := by
    obtain ⟨k, hk⟩ := avoid (E ∪ N) (he.union hc)
    exact ⟨⟨k, hk.mono_right subset_union_left⟩, hk.mono_right subset_union_right⟩
  obtain ⟨a, ha⟩ := select D small P step
  let t (i : O) := (a i).val
  have apart {i j} (hij : i < j) {x y : O} (hx : x ∈ (b (t i)).B) (hy : y ∈ (b (t j)).B)
      {p : Probe X} (hp : (trace f p ∩ C).Countable)
      (hx' : x ∈ trace f p) (hy' : y ∈ trace f p) : False := by
    apply disjoint_left.mp (ha j) hy
    exact mem_iUnion.mpr ⟨i, mem_iUnion.mpr ⟨hij, mem_biUnion hx
      ⟨sub _ hy, p, hp, hx', hy'⟩⟩⟩
  apply no_blocks hn (fun i ↦ b (t i))
  intro i j hij
  refine disjoint_left.mpr fun y hy' hy ↦ ?_
  obtain ⟨x, hx⟩ := (b (t i)).inf.nonempty
  have hx' := near_sub _ _ ((b _).hit hx)
  rcases lt_or_gt_of_ne hij with h | h
  · exact apart h hx hy (hs _) hx' hy'
  · exact apart h hy hx (hs _) hy' hx'

/-- The transposition argument eliminates both tail alternatives. -/
theorem no_net (hn : WNormal X) (f : Spaced O X) : False := by
  classical
  obtain ⟨S, hd, hlarge⟩ := split_many (fun _ ↦ univ) (fun _ ↦ not_countable_univ)
  have hs (i) : ¬(S i).Countable := by simpa using hlarge i i
  have hprobe (i) : LargeProbe f ∅ (S i) := by
    by_contra hl
    obtain ⟨j, hj⟩ := exists_ne i
    have split : Split f ∅ (S i) := by
      refine ⟨hs i, disjoint_empty _, ?_, Or.inl rfl⟩
      simp only [empty_union]
      exact fun hc ↦ hs j (Countable.mono (fun _ hy ↦ disjoint_left.mp (hd hj) hy) hc)
    let E := {k | k ∈ (univ : Set O) ∧ ¬(together f univ k).Countable}
    have he : E.Countable := together_small hn f _
    let bad (k : O) := if k ∈ E then (∅ : Set O) else together f univ k
    have small (k : O) : (bad k).Countable := by
      unfold bad
      split
      · exact countable_empty
      · rename_i h
        exact of_not_not fun h' ↦ h ⟨mem_univ _, h'⟩
    obtain ⟨p, _, hc, _, x, hx, hn, y, hy, h⟩ := tails_test hn split hl E he bad small
    apply h
    simp only [bad, ite_eq_right hn]
    exact ⟨mem_univ _, p, Countable.mono inter_subset_left hc,
      near_sub _ _ hx, near_sub _ _ hy⟩
  have blocks (i) : ∃ b : Block f, b.B ⊆ S i ∧ (trace f b.p \ S i).Countable := by
    obtain ⟨p, _, hc, h⟩ := hprobe i
    have inf : (near f p ∩ S i).Infinite := by
      intro hfin
      apply h
      apply Countable.mono _ (hc.union hfin.countable)
      intro j hj
      by_cases hk : j ∈ S i
      · exact Or.inr ⟨hj, hk⟩
      · exact Or.inl ⟨near_sub _ _ hj, hk⟩
    obtain ⟨b, rfl, hb⟩ := choose_block p _ inf
    exact ⟨b, hb, hc⟩
  choose b hb hc using blocks
  apply avoid_blocks hn b (fun i j h ↦ (hd h).mono (hb i) (hb j))
  intro i
  apply Countable.mono _ ((hc i).union (b i).small)
  rintro x ⟨hx, hy⟩
  obtain ⟨j, hj⟩ := mem_iUnion.mp hy
  by_cases h : i = j
  · exact Or.inr (h.symm ▸ hj)
  · exact Or.inl ⟨hx, fun hk ↦ disjoint_left.mp (hd h) hk (hb j hj)⟩

end

end TopologyByExample.OpenProblems.Solutions.TbeOp0809
