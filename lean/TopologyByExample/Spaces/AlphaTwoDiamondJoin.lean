/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.AlphaTwoDiamondState

/-!
# Taking unions of directed systems of charts

At a limit each finite block and each recorded sequence have already
appeared together. For the preservation of an old equality it suffices
to test each new coordinate separately in a common later state.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Topology

namespace TopologyByExample.Alpha.DiamondGroup

open OrdinalCombinatorics

/-- Take the value of a cell from any state in which it is active. -/
def unionCell (S : Set State) (r : R) (j : J) : P →ₜ+ F := by
  classical
  exact if h : ∃ s ∈ S, r ∈ s.rows ∧ j ∈ s.cols then h.choose.M r j else 0

/-- Union of a system of states. -/
def merged (S : Set State) : State where
  rows := {r | ∃ s ∈ S, r ∈ s.rows}
  cols := {j | ∃ s ∈ S, j ∈ s.cols}
  req := {o | ∃ s ∈ S, o ∈ s.req}
  M := unionCell S

variable {S : Set State} {s : State}

theorem rows_merged (hs : s ∈ S) : s.rows ⊆ (merged S).rows :=
  fun _ hr ↦ ⟨s,hs,hr⟩

theorem cols_merged (hs : s ∈ S) : s.cols ⊆ (merged S).cols :=
  fun _ hj ↦ ⟨s,hs,hj⟩

theorem merged_pad (S : Set State) (r : R) (j : J) (hj : j ∉ (merged S).cols) (p : P) :
    (merged S).M r j p = 0 := by
  change unionCell S r j p = _
  have h : ¬∃ s ∈ S, r ∈ s.rows ∧ j ∈ s.cols := by
    rintro ⟨s, hs, _, hc⟩
    exact hj ⟨s,hs,hc⟩
  rw [unionCell, dite_eq_right h]
  rfl

theorem merged_same (hd : DirectedOn (· ≤ ·) S) (hs : s ∈ S)
    (r : R) (hr : r ∈ s.rows) (j : J) (hj : j ∈ s.cols) (p : P) :
    s.M r j p = (merged S).M r j p := by
  have h : ∃ t ∈ S, r ∈ t.rows ∧ j ∈ t.cols := ⟨s,hs,hr,hj⟩
  change _ = unionCell S r j p
  rw [unionCell, dite_eq_left h]
  obtain ⟨_,_,hsu,htu⟩ := hd _ hs _ h.choose_spec.1
  exact ((ext_of_le hsu).same r hr j hj p).trans
    ((ext_of_le htu).same _ h.choose_spec.2.1 _ h.choose_spec.2.2 p).symm

theorem merged_ext (hd : DirectedOn (· ≤ ·) S) (hs : s ∈ S) : Ext s (merged S) := by
  refine ⟨rows_merged hs, cols_merged hs, fun _ ho ↦ ⟨s,hs,ho⟩, merged_same hd hs, ?_⟩
  intro c d hc hh he
  ext j
  by_cases hj : j ∈ (merged S).cols
  · obtain ⟨t,ht,hj⟩ := hj
    obtain ⟨u,hu,hsu,htu⟩ := hd _ hs _ ht
    have q := (ext_of_le htu).cols hj
    have same : ∀ r ∈ s.rows, ∀ p, u.M r j p = (merged S).M r j p :=
      fun _ hr ↦ merged_same hd hu _ ((ext_of_le hsu).rows hr) _ q
    rw [← val_congr same hc, ← val_congr same hh, (ext_of_le hsu).rel _ _ hc hh he]
  · have z : ∀ r ∈ s.rows, ∀ p, (merged S).M r j p = 0 :=
      fun r _ ↦ merged_pad S r j hj
    rw [val_zero z hc, val_zero z hh]

theorem merged_finite (hd : DirectedOn (· ≤ ·) S) (hs : s ∈ S) (d : Finset R)
    (h : ↑d ⊆ (merged S).rows) :
    ∃ u ∈ S, s ≤ u ∧ ↑d ⊆ u.rows := by
  classical
  induction d using Finset.induction_on with
  | empty => exact ⟨s,hs,le_rfl, by simp⟩
  | @insert r d _ ih =>
    rw [Finset.coe_insert, insert_subset_iff] at h
    obtain ⟨t,ht,hst,hdt⟩ := ih h.2
    obtain ⟨v,hv,hr⟩ := h.1
    obtain ⟨u,hu,htu,hvu⟩ := hd _ ht _ hv
    rw [Finset.coe_insert]
    exact ⟨u,hu,hst.trans htu,insert_subset ((ext_of_le hvu).rows hr)
      (hdt.trans (ext_of_le htu).rows)⟩

theorem merged_good (hne : S.Nonempty) (hd : DirectedOn (· ≤ ·) S) (hg : ∀ s ∈ S, Good s) :
    Good (merged S) := by
  obtain ⟨s,hs⟩ := hne
  have g := hg _ hs
  have e := merged_ext hd hs
  refine ⟨fun n ↦ e.rows (g.baseR n), fun n k ↦ e.cols (g.baseC n k), ?_,
    fun r _ ↦ merged_pad S r, ?_, ?_, ?_⟩
  · intro n k i j
    exact ((e.spikes g n k) (g.baseC i j)).symm.trans (g.basis ..)
  · intro d hh
    obtain ⟨u,hu,_,hd'⟩ := merged_finite hd hs _ hh
    exact (hg _ hu).rich d hd' |>.mono fun _ hr ↦ (merged_ext hd hu).rich (hg _ hu) hd' hr
  · rintro o ⟨t,ht,ho⟩ i
    exact ((hg _ ht).supp _ ho i).trans (cols_merged ht)
  · rintro o ⟨t,ht,ho⟩ d hh
    obtain ⟨u,hu,htu,hd'⟩ := merged_finite hd ht _ hh
    have ho' := (ext_of_le htu).req ho
    exact (merged_ext hd hu).cover ((hg _ hu).supp _ ho') hd' ((hg _ hu).cover _ ho' _ hd')

end TopologyByExample.Alpha.DiamondGroup
