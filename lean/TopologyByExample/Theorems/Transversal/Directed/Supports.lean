/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Directed.Tests
public import TopologyByExample.Theorems.Transversal.AllRowsExample.Recurrence
public import TopologyByExample.Theorems.Transversal.Groupwise.Ideals
import TopologyByExample.Theorems.AlphaOverlap.Thin
import all TopologyByExample.Theorems.AlphaTriple.Bound
import all TopologyByExample.Theorems.AlphaMultiplicity
import all TopologyByExample.Theorems.AlphaBlocks
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaBreaks
import all TopologyByExample.Spaces.LeafBundle013

/-!
# Cofinite capture when the recurring columns are small

First control the columns that carry an infinite section of some
selected row. Where all selected sections are finite, cut back to
the first few rows in each column. This loses only finitely many
points per row and makes the whole union finite in that column.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.Alpha.Transversal.DirectedIdeals

open Cardinal hiding univ
open CardinalCharacteristics

open TopologyByExample.Alpha.Matrix Triple Third TallIdeal

variable {J : Set (Set ℕ)}

/-- The infinite block condition also works on point-finite collections
of finite sets, including empty sets. -/
theorem Good.point_finite (h : Good J) {F : ℕ → Set ℕ}
    (hf : ∀ r, (F r).Finite) (hp : PointFinite F) :
    ∃ E ∈ J, {r | F r ⊆ E}.Infinite := by
  have hnm : ¬IsMeagre (TallIdeal.codes J) := by
    intro hm
    obtain ⟨t, -, ht, hw⟩ := intervals_of_isMeagre (fun {_ _} ↦ h.lower) hm
    obtain ⟨I, hi, -, hI⟩ := h.blocks.2.2 t ht
    exact hi ((hw _ hI).subset fun n hn _ hx ↦ mem_iUnion₂.mpr ⟨n, hn, hx⟩)
  let G (r) := insert r (F r)
  have hp' : PointFinite G := by
    intro n
    refine ((hp n).insert n).subset fun r hr ↦ ?_
    exact (mem_insert_iff.mp hr).elim (fun he ↦ .inl he.symm) .inr
  obtain ⟨I, -, hi, hd⟩ := Overlap.disjoint_subsequence hp' infinite_univ
    (fun r ↦ (hf r).insert r)
  let e := hi.natEmbedding _
  let b (n : ℕ) : ℕ := e n
  have hb : Injective b := Subtype.val_injective.comp e.injective
  obtain ⟨E, he, hm⟩ := coversBlocks_of_not_isMeagre hnm (G ∘ b)
    (fun n ↦ ⟨(hf _).insert _, ⟨_, mem_insert _ _⟩⟩)
    (fun {i j} hij ↦ hd (e i).property (e j).property (hb.ne hij))
  refine ⟨E, he, (hm.image hb.injOn).mono ?_⟩
  rintro _ ⟨i, hi, rfl⟩
  exact (subset_insert (b i) _).trans hi

variable {s : ℕ → Set D}

/-- A countable upper bound modulo finite and a point-finite remainder
give a single small set of columns for infinitely many rows. -/
theorem Good.subfamily (h : Good J) (hs : ∀ r, many (s r) ∈ J) (hr : recurring s ∈ J) :
    ∃ K ∈ J, {r | many (s r) ⊆ K}.Infinite := by
  obtain ⟨L, hl, hu⟩ := h.bound (range fun r ↦ many (s r)) (range_subset_iff.mpr hs)
    (mk_range_le.trans_lt (mk_nat.trans_lt aleph0_lt_boundingNumber))
  let F (r) := many (s r) \ (L ∪ recurring s)
  have hf (r) : (F r).Finite :=
    (hu _ (mem_range_self r)).subset (sdiff_subset_sdiff Subset.rfl subset_union_left)
  have hp : PointFinite F := by
    intro i
    by_cases h : i ∈ recurring s
    · exact finite_empty.subset fun _ he ↦ he.2 (.inr h)
    have h' : {r | i ∈ many (s r)}.Finite := not_infinite.mp h
    exact h'.subset fun _ he ↦ he.1
  obtain ⟨E, he, hm⟩ := h.point_finite hf hp
  refine ⟨L ∪ recurring s ∪ E, h.union (h.union hl hr) he, hm.mono fun r hsub n hn ↦ ?_⟩
  exact or_iff_not_imp_left.mpr fun h ↦ hsub ⟨hn, h⟩

/-- Keep finitely many rows at each column outside K, ignoring all
rows which have infinite sections outside K. -/
private def trim (s : ℕ → Set D) (K : Set ℕ) (r : ℕ) :=
  {d ∈ s r | many (s r) ⊆ K ∧ (d.1 ∈ K ∨ r ≤ d.1)}

private theorem trim_loss {K : Set ℕ} {r : ℕ} (h : many (s r) ⊆ K) :
    (s r \ trim s K r).Finite := by
  have hf (n) (hn : n ∈ Iio r \ K) : (row n ∩ s r).Finite :=
    not_infinite.mp fun hi ↦ hn.2 (h (mem_many.mpr hi))
  refine ((finite_Iio r).sdiff.biUnion hf).subset fun d hd ↦ ?_
  have hn : ¬(d.1 ∈ K ∨ r ≤ d.1) := fun he ↦ hd.2 ⟨hd.1, h, he⟩
  exact mem_iUnion₂.mpr ⟨d.1, ⟨lt_of_not_ge fun he ↦ hn (.inr he), fun he ↦ hn (.inl he)⟩,
    rfl, hd.1⟩

private theorem trim_many (s : ℕ → Set D) (K : Set ℕ) :
    many (⋃ r, trim s K r) ⊆ K := by
  intro n hn
  by_contra he
  let R := {r ∈ Iic n | many (s r) ⊆ K}
  have hf (r) (hr : r ∈ R) : (row n ∩ s r).Finite :=
    not_infinite.mp fun hi ↦ he (hr.2 (mem_many.mpr hi))
  apply mem_many.mp hn
  refine (((finite_Iic n).subset (show R ⊆ Iic n from sep_subset _ _)).biUnion hf).subset ?_
  rintro d ⟨hd : d.1 = n, hu⟩
  obtain ⟨r, hr, hs, hm⟩ := mem_iUnion.mp hu
  subst n
  exact mem_iUnion₂.mpr ⟨r, ⟨hm.resolve_left he, hs⟩, rfl, hr⟩

theorem Bounds.capture (B : Bounds J) (P : Supply) (h : Good J)
    (hs : Rows (B.apex P) s) (hr : recurring s ∈ J) :
    ∃ A, Converges (B.apex P) A ∧ {r | (s r \ A).Finite}.Infinite := by
  obtain ⟨K, hk, hi⟩ := h.subfamily (fun r ↦ B.many_small P h (hs r).2.2) hr
  obtain ⟨A, ha, hm⟩ := B.merge P (trim s K) (fun r ↦ (hs r).2.2.subset (sep_subset _ _))
    (h.lower (trim_many s K) hk)
  refine ⟨A, ha, hi.mono fun r he ↦ ((trim_loss he).union (hm r)).subset ?_⟩
  exact fun _ hd ↦ or_iff_not_imp_left.mpr fun hu ↦ ⟨not_not.mp fun ht ↦ hu ⟨hd.1, ht⟩, hd.2⟩

end TopologyByExample.Alpha.Transversal.DirectedIdeals
