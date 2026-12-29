/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.NormalRanks.Summit
import Mathlib.Tactic

/-!
# Persistent prefixes of disjoint closed sets are disjoint

At a shared persistent prefix construct simultaneous windows for the
two sets. Adjoin the coordinatewise suprema to the prefix, filling the
intermediate positions by endpoints. This gives a point of the scale
lying in the closures of both sets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter TopologicalSpace Topology
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Resolved.NormalRanks

namespace Scale

variable (s : Scale)

theorem reach_peak {A m l} {p : s.Front m} (hl : m ≤ l) {g b : s.Stage → s.Cut}
    {z} (hz : s.Peak g z) (hg : ∀ n, StrictMono fun i ↦ (g i).val n)
    (hbg : ∀ i j, i < j → ∀ n, (b i).val n < (g j).val n)
    {x : s.Pt} (hp : s.pre m x = p)
    (he : ∀ n ≥ m, (x.seq n).val = if n < l then (s.κ n).ord else z n)
    (hw : ∀ i, s.Window A p l (g i) (b i)) : x ∈ closure A := by
  apply s.closure_test (m := m)
  · intro n hn
    rw [he n hn]
    split
    · exact s.highLast n
    exact (hz n).2.1
  intro V hv u hu
  rw [hp] at hv
  have hu' (n) (hn : l ≤ n) : u n < z n := by
    simpa only [he _ (hl.trans hn), not_lt.mpr hn, ↓reduceIte] using hu n (hl.trans hn)
  obtain ⟨i, hi⟩ := hz.bound hg hu'
  obtain ⟨j, hj⟩ := s.later i
  obtain ⟨y, hy, hvy, hty, hby⟩ := hw i V hv u
    (fun n hn _ ↦ (hu n hn).trans_le (x.seq n).le) (fun n hn ↦ (hi n hn).le)
  refine ⟨y, hy, hvy, hty, fun n hn ↦ ?_⟩
  rw [he _ hn]
  split
  · exact (y.seq n).le
  next h => exact ((hby n (not_lt.mp h)).trans_lt ((hbg i j hj n).trans
    ((hz n).2.2.1 j))).le

theorem collide {A B m} {p : s.Front m} (ha : p ∈ s.core A m) (hb : p ∈ s.core B m) :
    (closure A ∩ closure B).Nonempty := by
  classical
  obtain ⟨a, hA⟩ := s.avoid_of_core ha
  obtain ⟨b, hB⟩ := s.avoid_of_core hb
  let l := max m (max a b)
  have hl : m ≤ l := le_max_left _ _
  let Q (g c : s.Cut) := s.Window A p l g c ∧ s.Window B p l g c
  have h (g : s.Cut) : ∃ c, Q g c ∧ ∀ n, g.val n ≤ c.val n := by
    obtain ⟨u, hu⟩ := s.window (hA.mono ((le_max_left a b).trans (le_max_right _ _))) hl g
    obtain ⟨v, hv⟩ := s.window (hB.mono ((le_max_right a b).trans (le_max_right _ _))) hl g
    let c : s.Cut := ⟨fun n ↦ max (g.val n) (max (u.val n) (v.val n)),
      fun n ↦ max_lt (g.property n) (max_lt (u.property n) (v.property n))⟩
    exact ⟨c, ⟨hu.mono fun n ↦ (le_max_left _ _).trans (le_max_right _ _),
      hv.mono fun n ↦ (le_max_right _ _).trans (le_max_right _ _)⟩,
      fun _ ↦ le_max_left _ _⟩
  obtain ⟨g, c, hw, he, hlt⟩ := s.ladder Q h
  have hg (n : ℕ) : StrictMono fun i ↦ (g i).val n :=
    fun i j hij ↦ (he i n).trans_lt (hlt i j hij n)
  obtain ⟨z, hz⟩ := s.peak hg
  choose y _ ht hy using fun i ↦ (hw i).1.point
  obtain ⟨δ, hd, hz'⟩ := s.peak_rank he hlt hz y (fun i ↦ by
    filter_upwards [eventually_ge_atTop l] with n hn
    exact ⟨ht i n (hl.trans hn), hy i n hn⟩)
  let x : s.Pt :=
    { seq := fun n ↦ if h : n < m then p ⟨n, h⟩ else
        if n < l then s.last n else ⟨z n, (hz n).1⟩
      rank := δ
      lt := hd
      agrees := by
        filter_upwards [hz', eventually_ge_atTop l] with n hn hnl
        simp [not_lt.mpr (hl.trans hnl), not_lt.mpr hnl, hn] }
  have hp : s.pre m x = p := by
    funext i
    simp [pre, x, i.isLt]
  have hx (n) (hn : m ≤ n) :
      (x.seq n).val = if n < l then (s.κ n).ord else z n := by
    simp only [x, not_lt.mpr hn, ↓reduceDIte]
    split <;> rfl
  exact ⟨x, s.reach_peak hl hz hg hlt hp hx (fun i ↦ (hw i).1),
    s.reach_peak hl hz hg hlt hp hx (fun i ↦ (hw i).2)⟩

theorem core_disjoint {A B : Set s.Pt} (ha : IsClosed A) (hb : IsClosed B)
    (hd : Disjoint A B) (m : ℕ) : Disjoint (s.core A m) (s.core B m) := by
  refine disjoint_left.mpr fun _ h₁ h₂ ↦ ?_
  have h := s.collide h₁ h₂
  rw [ha.closure_eq, hb.closure_eq, disjoint_iff_inter_eq_empty.mp hd] at h
  exact not_nonempty_empty h

end Scale

end TopologyByExample.OpenProblems.Resolved.NormalRanks
