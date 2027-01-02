/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Directed.Strips
public import TopologyByExample.Spaces.WideDiscreteBounds
import all TopologyByExample.Spaces.LeafBundle013
import all TopologyByExample.Theorems.AlphaTriple.Bound
import all TopologyByExample.Theorems.AlphaBreaks
import all TopologyByExample.Theorems.AlphaProperties

/-!
# Testing convergence outside small sets of columns

Restrict each test to the complement of a prescribed set. Every
small set of columns is eventually almost included in these prescribed
sets. Thus a union with a small set of infinite sections automatically
passes all sufficiently late tests.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.Alpha.Transversal.DirectedIdeals

open Cardinal hiding univ
open CardinalCharacteristics

open TopologyByExample.Alpha.Matrix Triple

variable {J : Set (Set ℕ)}

/-- Every member of the ideal is eventually covered modulo finite. -/
structure Bounds (J : Set (Set ℕ)) where
  /-- The permitted exceptional columns for each strip. -/
  L : BoundingIndex → Set ℕ
  /-- Only small exceptions are permitted. -/
  small : ∀ a, L a ∈ J
  /-- Every small set of columns is eventually permitted modulo finite. -/
  covers : ∀ E ∈ J, ∃ a, ∀ b ≥ a, (E \ L b).Finite

theorem Good.bounds (h : Good J) (hc : boundingNumber = 𝔠) : Nonempty (Bounds J) := by
  have he : #J ≤ #BoundingIndex := by
    rw [cardinal_boundingIndex, hc]
    exact (mk_set_le J).trans (by simp)
  let e := he.some
  let F (a) := Subtype.val '' (e ⁻¹' Iic a)
  have ex (a) : ∃ U ∈ J, ∀ A ∈ F a, (A \ U).Finite := by
    refine h.bound _ (image_subset_iff.mpr fun j _ ↦ j.property) (mk_image_le.trans_lt ?_)
    rw [← mk_image_eq (s := e ⁻¹' Iic a) e.injective]
    refine (mk_le_mk_of_subset (image_preimage_subset _ _)).trans_lt ?_
    rw [← insert_Iio]
    exact mk_insert_le.trans_lt (add_lt_of_lt aleph0_lt_boundingNumber.le
      (cardinal_initial_boundingIndex a) (one_lt_aleph0.trans aleph0_lt_boundingNumber))
  choose L hs hl using ex
  refine ⟨L, hs, fun E hE ↦ ?_⟩
  exact ⟨e ⟨E, hE⟩, fun b hb ↦ hl b E ⟨⟨E, hE⟩, hb, rfl⟩⟩

namespace Bounds

variable (B : Bounds J) (P : Supply)

/-- The strip at a test stage, except for the permitted columns. -/
def test (a : BoundingIndex) := {d ∈ P.band a | d.1 ∉ B.L a}

/-- Only the first cofinal family of strips is tested. -/
def tests := B.test P '' P.T

/-- The grid with its corner topology. -/
abbrev X := Raw.Point (B.tests P)

/-- The origin of this grid. -/
abbrev apex : B.X P := Raw.origin (B.tests P)

theorem converges {A : Set D} : Converges (B.apex P) A ↔
    ∀ a ∈ P.T, (A ∩ B.test P a).Finite := by
  rw [apex, Raw.converges]
  exact forall_mem_image

theorem rows : Rows (B.apex P) row :=
  Raw.rows _ fun n ↦ (Raw.converges _ _).mp ((B.converges P).mpr fun a _ ↦
    (P.finite_rows a n).subset (inter_subset_inter Subset.rfl (sep_subset _ _)))

theorem ground : Ground (B.apex P) :=
  Raw.ground _ fun n ↦ (Raw.converges _ _).mp ((B.rows P) n).2.2

/-- One test beyond the catching stage bounds the infinite sections. -/
theorem many_small (h : Good J) {A : Set D} (ha : Converges (B.apex P) A) : many A ∈ J := by
  obtain ⟨a, hf⟩ := P.catches A
  obtain ⟨b, hb, ht⟩ := P.tests a
  obtain ⟨N, hn⟩ := eventually_atTop.mp (hf b hb)
  have hi := ((B.converges P).mp ha b ht).image Prod.fst
  refine h.lower ?_ (h.union (B.small b) (h.finite ((finite_Iio N).union hi)))
  intro n he
  apply or_iff_not_imp_left.mpr
  intro hl
  rcases lt_or_ge n N with h | h
  · exact .inl h
  obtain ⟨m, hm, hs⟩ := hn n h he
  exact .inr ⟨(n, m), ⟨hm, hs, hl⟩, rfl⟩

/-- A small set of infinite columns leaves fewer than the bounding number
of tests which might still require attention. -/
theorem late {A : Set D} (h : many A ∈ J) :
    ∃ a, ∀ b ≥ a, (A ∩ B.test P b).Finite := by
  obtain ⟨i, hi⟩ := P.above A
  obtain ⟨j, hj⟩ := B.covers _ h
  refine ⟨max i j, fun b hb ↦ ?_⟩
  obtain ⟨N, hn⟩ := eventually_atTop.mp (hi b ((le_max_left _ _).trans hb))
  have hf := (finite_Iio N).union (hj b ((le_max_right _ _).trans hb))
  refine (hf.biUnion fun n _ ↦ P.finite_rows b n).subset ?_
  rintro ⟨n, m⟩ ⟨ha, hs, hl⟩
  refine mem_iUnion₂.mpr ⟨n, ?_, rfl, hs⟩
  rcases lt_or_ge n N with he | he
  · exact .inl he
  exact .inr ⟨hn n he m ⟨ha, hs⟩, hl⟩

/-- With few infinite sections in the union, a single converging
set captures all the rows cofinitely. -/
theorem merge (s : ℕ → Set D) (hs : ∀ r, Converges (B.apex P) (s r))
    (hu : many (⋃ r, s r) ∈ J) :
    ∃ A, Converges (B.apex P) A ∧ ∀ r, (s r \ A).Finite := by
  obtain ⟨a, ha⟩ := B.late P hu
  let K := Iio a ∩ P.T
  have hk : #K < boundingNumber :=
    (mk_le_mk_of_subset inter_subset_left).trans_lt (cardinal_initial_boundingIndex a)
  obtain ⟨A, hA, hr, ht⟩ := WideDiscrete.thin (s := s) (fun _ ↦ to_countable _)
    (fun b : K ↦ (B.test P b)ᶜ) (fun b n ↦ by
      simpa only [sdiff_compl] using (B.converges P).mp (hs n) b b.property.2) hk
  refine ⟨A, (B.converges P).mpr fun b hb ↦ ?_, hr⟩
  rcases lt_or_ge b a with hl | hl
  · simpa only [sdiff_compl] using ht ⟨b, hl, hb⟩
  exact (ha b hl).subset (inter_subset_inter hA Subset.rfl)

end Bounds

end TopologyByExample.Alpha.Transversal.DirectedIdeals
