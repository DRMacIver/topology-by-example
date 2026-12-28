/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.NormalCodeCode
public import Mathlib.Topology.Separation.PerfectlyNormal

/-!
# Finite coordinate tests

A basic set remembers a rational interval and a discrete value at each tested coordinate.
Allowing more than one test at a coordinate makes intersection simply union of conditions.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Topology
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Resolved.CodedSpaces

/-- A rational interval and a discrete value. -/
abbrev Test := (ℚ × ℚ) × Option Pt

/-- Sets of coordinate conditions. -/
abbrev Box := Set (Idx × Test)

/-- The support of a box. -/
def dom (s : Box) : Set Idx := Prod.fst '' s

/-- Satisfaction of a single condition. -/
def Pass (v : Value) (t : Test) : Prop :=
  v.1 ∈ Ioo (t.1.1 : ℝ) t.1.2 ∧ v.2 = t.2

/-- Simultaneous satisfaction. -/
def Fits (p : Idx → Value) (s : Box) : Prop := ∀ i t, (i, t) ∈ s → Pass (p i) t

/-- A coordinate system. -/
abbrev MatrixX := Idx → Pt → Value

/-- Realization of a box. -/
def cell (k : MatrixX) (s : Box) : Set Pt := {x | Fits (fun i => k i x) s}

/-- A tested index belongs to the support. -/
theorem mem_dom {s : Box} {i : Idx} {t : Test} (h : (i, t) ∈ s) : i ∈ dom s :=
  ⟨_, h, rfl⟩

/-- Combining tests intersects the corresponding sets. -/
theorem cell_union (k : MatrixX) (s t : Box) : cell k (s ∪ t) = cell k s ∩ cell k t := by
  ext x
  exact ⟨fun h => ⟨fun i j m => h i j (.inl m), fun i j m => h i j (.inr m)⟩,
    fun h i j m => m.elim (h.1 i j) (h.2 i j)⟩

/-- Topology using just the coordinates in D. -/
@[instance_reducible] def top (k : MatrixX) (D : Set Idx := univ) : TopologicalSpace Pt where
  IsOpen U := ∀ x ∈ U, ∃ s : Box, s.Finite ∧ dom s ⊆ D ∧ x ∈ cell k s ∧ cell k s ⊆ U
  isOpen_univ x _ := ⟨∅, finite_empty, by simp [dom], fun _ _ h => h.elim, subset_univ _⟩
  isOpen_inter U V hu hv x hx := by
    obtain ⟨s, hs, hd, hm, h⟩ := hu x hx.1
    obtain ⟨t, ht, he, hn, h'⟩ := hv x hx.2
    refine ⟨s ∪ t, hs.union ht, ?_, ?_⟩
    · rw [dom, image_union]
      exact union_subset hd he
    · rw [cell_union]
      exact ⟨⟨hm, hn⟩, inter_subset_inter h h'⟩
  isOpen_sUnion F hF x hx := by
    obtain ⟨U, hu, hx⟩ := mem_sUnion.mp hx
    obtain ⟨s, hs, hd, hm, h⟩ := hF U hu x hx
    exact ⟨s, hs, hd, hm, h.trans (subset_sUnion_of_mem hu)⟩

/-- A finite box is open as soon as its coordinates are present. -/
theorem box_open {k : MatrixX} {D : Set Idx} {s : Box} (hs : s.Finite) (hd : dom s ⊆ D) :
    IsOpen[top k D] (cell k s) :=
  fun _ hx => ⟨s, hs, hd, hx, Subset.rfl⟩

/-- The topology depends only on the coordinates used. -/
theorem top_eq {k l : MatrixX} {D : Set Idx} (h : ∀ i ∈ D, k i = l i) :
    top k D = top l D := by
  have he (s : Box) (hs : dom s ⊆ D) : cell k s = cell l s := by
    ext x
    constructor <;> intro hx i t m <;> dsimp only
    · rw [← h i (hs (mem_dom m))]
      exact hx i t m
    · rw [h i (hs (mem_dom m))]
      exact hx i t m
  apply TopologicalSpace.ext
  funext U
  apply propext
  constructor <;> intro hu x hx <;> obtain ⟨s, hs, hd, hm, hh⟩ := hu x hx
  · exact ⟨s, hs, hd, he s hd ▸ hm, (he s hd).symm ▸ hh⟩
  · exact ⟨s, hs, hd, (he s hd).symm ▸ hm, he s hd ▸ hh⟩

/-- A real open condition and an arbitrary discrete condition define an open set. -/
theorem coord_open (k : MatrixX) (i : Idx) (U : Set ℝ) (hu : IsOpen U) (L : Set (Option Pt)) :
    IsOpen[top k univ] {x | (k i x).1 ∈ U ∧ (k i x).2 ∈ L} := by
  intro x hx
  obtain ⟨a, d, ⟨ha, hd⟩, h⟩ := mem_nhds_iff_exists_Ioo_subset.mp (hu.mem_nhds hx.1)
  obtain ⟨q, haq, hq⟩ := exists_rat_btwn ha
  obtain ⟨r, hr, hrd⟩ := exists_rat_btwn hd
  let t : Test := ((q, r), (k i x).2)
  refine ⟨{(i, t)}, finite_singleton _, subset_univ _, ?_, ?_⟩
  · rintro j u hj
    obtain ⟨rfl, rfl⟩ := Prod.mk.inj (mem_singleton_iff.mp hj)
    exact ⟨⟨hq, hr⟩, rfl⟩
  · intro y hy
    have hp := hy i t rfl
    exact ⟨h ⟨haq.trans hp.1.1, hp.1.2.trans hrd⟩, hp.2.symm ▸ hx.2⟩

/-- The real part of every coordinate is continuous. -/
theorem coord_cont (k : MatrixX) (i : Idx) :
    Continuous[top k univ, inferInstance] (fun x => (k i x).1) := by
  rw [continuous_def]
  intro U hU
  simpa only [mem_univ, and_true, preimage] using coord_open k i U hU univ

/-- Every fibre of the discrete part is open. -/
theorem discrete_open (k : MatrixX) (i : Idx) (v : Option Pt) :
    IsOpen[top k univ] {x | (k i x).2 = v} := by
  simpa only [mem_univ, true_and, mem_singleton_iff] using coord_open k i univ isOpen_univ {v}

/-- Simultaneously capture one neighbourhood at every point before a specified task. -/
theorem capture (k : MatrixX) (U : Pt → Set Pt) (ho : ∀ x, IsOpen[top k univ] (U x))
    (hx : ∀ x, x ∈ U x) (t : Task) :
    ∃ i j, listing i = .inr (j, t) ∧ ∀ x, ∃ W, IsOpen[top k (Iio i)] W ∧ x ∈ W ∧ W ⊆ U x := by
  choose s hs _hd hm hh using fun x => ho x x (hx x)
  have hcard (x : Pt) : #(dom (s x)) ≤ 𝔠 :=
    (le_aleph0_iff_set_countable.mpr ((hs x).image _).countable).trans aleph0_le_continuum
  obtain ⟨i, j, e, hi⟩ := later (⋃ x, dom (s x))
    ((mk_iUnion_le _).trans ((mul_le_mul' sizePt.le (ciSup_le' hcard)).trans_eq
      continuum_mul_self)) t
  exact ⟨i, j, e, fun x => ⟨cell k (s x), box_open (hs x)
    (fun a ha => hi a (mem_iUnion.mpr ⟨x, ha⟩)), hm x, hh x⟩⟩

end TopologyByExample.OpenProblems.Resolved.CodedSpaces
