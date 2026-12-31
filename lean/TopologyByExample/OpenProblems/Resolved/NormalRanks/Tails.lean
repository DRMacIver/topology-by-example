/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.NormalRanks.Boxes
import Mathlib.Tactic

/-!
# Initial ranks and tests for closure

Above a fixed rank, the points form a countable union of clopen sets.
At a point of high cofinalities we can test for adherence by approaching
the coordinates from below on an entire tail at once.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter TopologicalSpace Topology
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Resolved.NormalRanks

namespace Scale

variable (s : Scale)

/-- The strict tail inequality with threshold function g. -/
def tail (m : ℕ) (g : ℕ → Ordinal.{0}) : Set s.Pt :=
  {x | ∀ n ≥ m, g n < (x.seq n).val}

/-- Points of rank at most β. -/
def initial (β : Ordinal.{0}) : Set s.Pt := {x | x.rank ≤ β}

theorem tail_clopen {g : ℕ → Ordinal.{0}} (hg : ∀ n, g n < (s.κ n).ord) (m : ℕ) :
    IsClopen (s.tail m g) := by
  let R : ∀ n, Set (s.Level n) := fun n ↦
    if m ≤ n then {a | a.val ≤ g n}ᶜ else univ
  have hr : s.Good R := by
    constructor
    · intro n
      dsimp [R]
      split
      · exact (Step.initial _).compl
      exact isClopen_univ
    filter_upwards [eventually_ge_atTop m] with n hn
    rw [show R n = _ from ite_eq_left hn]
    exact not_le.mpr (hg n)
  have he : s.tail m g = s.box R := by
    ext x
    simp [tail, box, R, imp_iff_not_or]
  rw [he]
  exact ⟨s.closed_box hr, s.open_box hr⟩

theorem tail_iff (x : s.Pt) {β : Ordinal.{0}} (hb : β < s.lam.ord) :
    β < x.rank ↔ ∃ m, x ∈ s.tail m (s.f β) := by
  constructor
  · intro he
    apply eventually_atTop.1
    filter_upwards [x.agrees, s.strict _ _ he x.lt] with n hn h
    rwa [hn]
  rintro ⟨m, hm⟩
  by_contra! hn
  obtain ⟨n, ha, hc, hd⟩ :=
    (x.agrees.and ((s.f_mono _ _ hn hb).and (eventually_ge_atTop m))).exists
  exact (hm n hd).not_ge (ha.le.trans hc)

theorem closed_initial {β : Ordinal.{0}} (hb : β < s.lam.ord) :
    IsClosed (s.initial β) := by
  have he : (s.initial β)ᶜ = ⋃ m, s.tail m (s.f β) := by
    ext x
    exact (not_le.trans (s.tail_iff x hb)).trans mem_iUnion.symm
  exact isOpen_compl_iff.mp (he.symm ▸ isOpen_iUnion fun m ↦
    (s.tail_clopen (s.f_lt _ hb) m).isOpen)

theorem take_tail {R} (hr : s.Good R) :
    ∃ (g : ℕ → Ordinal.{0}), (∀ n, g n < (s.κ n).ord) ∧
      ∀ᶠ n in atTop, ∀ y : s.Level n, g n < y.val → y ∈ R n := by
  have h : ∀ n, ∃ b < (s.κ n).ord, s.last n ∈ R n →
      ∀ y : s.Level n, b < y.val → y ∈ R n := by
    intro n
    by_cases hn : s.last n ∈ R n
    · obtain ⟨c, hc, hh⟩ := (hr.1 n).isOpen _ hn (s.highLast n)
      exact ⟨_, hc, fun _ y hy ↦ hh y hy y.le⟩
    exact ⟨0, (s.highLast n).1, fun ht ↦ (hn ht).elim⟩
  choose g hg hg' using h
  exact ⟨g, hg, hr.2.mono fun n hn ↦ hg' n hn⟩

/-- A point with the given prefix and an exact scale function on the tail. -/
def join (m : ℕ) (p : s.Front m) (α : Ordinal.{0}) (ha : α < s.lam.ord) : s.Pt where
  seq n := if h : n < m then p ⟨n, h⟩ else ⟨s.f α n, (s.f_lt _ ha n).le⟩
  rank := α
  lt := ha
  agrees := by
    filter_upwards [eventually_ge_atTop m] with n hn
    simp [not_lt.mpr hn]

theorem join_tail {m p α ha n} (hn : m ≤ n) :
    ((s.join m p α ha).seq n).val = s.f α n := by simp [join, not_lt.mpr hn]

theorem pre_join {m p α ha} : s.pre m (s.join m p α ha) = p := by
  funext i
  simp [pre, join, i.isLt]

theorem front_open (m : ℕ) {R} (hr : s.Good R) :
    IsOpen {p : s.Front m | ∀ i : Fin m, p i ∈ R i} := by
  simp only [Set.ofPred_forall]
  exact isOpen_iInter_of_finite fun i ↦ (hr.1 _).isOpen.preimage (continuous_apply i)

theorem continuous_join (m : ℕ) {α : Ordinal.{0}} (ha : α < s.lam.ord) :
    Continuous (fun p ↦ s.join m p α ha) := by
  refine continuous_def.mpr fun U hu ↦ isOpen_iff_mem_nhds.mpr fun p hp ↦ ?_
  obtain ⟨R, hr, hx, hs⟩ := hu _ hp
  refine mem_of_superset ((s.front_open m hr).mem_nhds (x := p) ?_) ?_
  · rw [← s.pre_join (m := m) (p := p) (α := α) (ha := ha)]
    exact fun i ↦ hx i
  intro y hy
  apply hs
  intro n
  by_cases h : n < m
  · simpa [join, h] using hy ⟨n,h⟩
  simpa [join, h] using hx n

theorem closure_test {m : ℕ} {x : s.Pt} {A : Set s.Pt}
    (hx : ∀ n ≥ m, High (x.seq n).val)
    (ht : ∀ V ∈ 𝓝 (s.pre m x), ∀ g : ℕ → Ordinal.{0}, (∀ n ≥ m, g n < (x.seq n).val) →
      ∃ y ∈ A, s.pre m y ∈ V ∧ y ∈ s.tail m g ∧ ∀ n ≥ m, (y.seq n).val ≤ (x.seq n).val) :
    x ∈ closure A := by
  rw [mem_closure_iff]
  intro U hu hU
  obtain ⟨R, hr, hxr, hs⟩ := hu x hU
  have h : ∀ n, ∃ b : Ordinal.{0}, m ≤ n → b < (x.seq n).val ∧
      ∀ y : s.Level n, b < y.val → y.val ≤ (x.seq n).val → y ∈ R n := by
    intro n
    by_cases hn : m ≤ n
    · obtain ⟨b, hb, h'⟩ := (hr.1 n).isOpen _ (hxr n) (hx n hn)
      exact ⟨b, fun _ ↦ ⟨hb, h'⟩⟩
    exact ⟨0, fun h ↦ (hn h).elim⟩
  choose g hg using h
  obtain ⟨y, ha, hv, ht', he⟩ := ht _ ((s.front_open m hr).mem_nhds
    (fun i ↦ hxr i)) g (fun n hn ↦ (hg n hn).1)
  refine ⟨y, hs ?_, ha⟩
  intro n
  rcases lt_or_ge n m with hn | hn
  · exact hv ⟨n, hn⟩
  exact (hg n hn).2 _ (ht' n hn) (he n hn)

end Scale

end TopologyByExample.OpenProblems.Resolved.NormalRanks
