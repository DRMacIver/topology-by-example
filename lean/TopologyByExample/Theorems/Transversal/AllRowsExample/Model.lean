/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.AllRowsExample.Diagonal
public import TopologyByExample.Theorems.Transversal.AllRowsExample.Realize
public import TopologyByExample.Theorems.Transversal.AllRowsExample.Recurrence
public import TopologyByExample.Theorems.Transversal.Product.Unrestricted
public import TopologyByExample.Theorems.AlphaTimingTests.Dual
import TopologyByExample.Theorems.FrechetAlpha
import all TopologyByExample.Theorems.Transversal.Product.Unrestricted
import all TopologyByExample.Theorems.Transversal.Tests
import all TopologyByExample.Theorems.AlphaInjection
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaRowIdeals
import all TopologyByExample.Spaces.LeafBundle013

/-!
# The unrestricted full dichotomy need not capture all rows

Under 𝔭 = 𝔠 we realise a matrix in which a full transversal exists
after every thinning of the standard columns, while no converging set
meets every column infinitely. A P-point on the columns gives both
α₃ and the unrestricted full dichotomy.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter
open scoped Cardinal

namespace TopologyByExample.Alpha.Transversal.AllRowsExample

open TopologyByExample.Alpha.Matrix SetTheory Triple Timing PowerMatrices CardinalCharacteristics

variable {m : Data} {q : Ultrafilter ℕ}

/-- The two capture ideals are maximal proper ideals, while every set
of standard columns can be hit. -/
theorem Witness.standard (w : Witness q m) :
    rowIdeal .cofinite (corner m) row = Ultra.dual q ∧
    rowIdeal .infinite (corner m) row = Ultra.dual q ∧
    rowIdeal .hit (corner m) row = univ := by
  have hc : Ultra.dual q ⊆ rowIdeal .cofinite (corner m) row :=
    fun _ hl ↦ w.merge.fibres ((w.bound _).mpr (Small.columns hl))
  have hi : rowIdeal .infinite (corner m) row ⊆ Ultra.dual q := by
    rintro L ⟨A, ha, ht⟩ hL
    exact (w.small ha).few_infinite (mem_of_superset hL fun i hn ↦ mem_many.mpr (ht i hn))
  have h := rowIdeal.cofinite_subset (rows m)
  have hu := w.hits row (fun _ ↦ Subset.rfl) row_infinite
  exact ⟨Subset.antisymm (h.trans hi) hc, Subset.antisymm hi (hc.trans h),
    eq_univ_of_forall fun _ ↦ rowIdeal.lower (subset_univ _) hu⟩

/-- The standard columns witness failure of cofinite capture on all rows. -/
theorem Witness.no_all (w : Witness q m) :
    ¬∃ A, Converges (corner m) A ∧ Captures row A .one := by
  rintro ⟨A, ha, hc⟩
  have ht : univ ∈ rowIdeal .cofinite (corner m) row := ⟨A, ha, fun i _ ↦ hc i⟩
  exact w.standard.1.subset ht univ_mem

/-- Even infinite intersection on every column is impossible. -/
theorem Witness.not_two (w : Witness q m) : ¬Selects .two (corner m) := by
  intro h
  obtain ⟨A, ha, hc⟩ := selects_iff_disjoint.mp h row (rows m) disjoint_rows
  exact (w.small ha).not_two hc

private theorem Witness.half (w : Witness q m) (hq : IsPPointUltrafilter q)
    {s : ℕ → Set D} (hs : Rows (corner m) s) (hr : Third.recurring s ∉ q) :
    ∃ A, Converges (corner m) A ∧ Captures s A .half := by
  obtain ⟨G, hg, hi⟩ := capture hq (fun i ↦ w.small (hs i).2.2) hr
  have he : {i | (s i \ G).Finite} ∈ rowIdeal .cofinite (corner m) s :=
    (w.merge.row_iff hs (by nofun)).mpr ⟨G, (w.bound _).mpr hg, fun _ hn ↦ hn⟩
  obtain ⟨A, ha, hm⟩ := he
  change {i | (s i \ G).Finite}.Infinite at hi
  exact ⟨A, ha, hi.mono fun i hn ↦ hm i hn⟩

/-- Full transversals for all thinnings force the recurring columns
outside the ultrafilter, giving cofinite capture on infinitely many rows. -/
theorem Witness.unrestricted (w : Witness q m) (hq : IsPPointUltrafilter q) :
    UnrestrictedFullAt (corner m) := by
  intro s hs ht
  obtain ⟨A, ha, he⟩ := ht.recurring_subset hs
  exact w.half hq hs fun h ↦ (w.small ha).few_infinite (mem_of_superset h he)

/-- A recurring column already gives the infinite intersections in α₃.
Without one, even cofinite capture of infinitely many rows is possible. -/
theorem Witness.three (w : Witness q m) (hq : IsPPointUltrafilter q) :
    Selects .three (corner m) := by
  apply selects_iff_disjoint.mpr
  intro s hs _
  by_cases hr : Third.recurring s ∈ q
  · obtain ⟨n, hn⟩ := Ultrafilter.nonempty_of_mem hr
    refine ⟨row n, (rows m n).2.2, ?_⟩
    change {i | n ∈ many (s i)}.Infinite at hn
    apply hn.mono
    intro i hi
    let T : Set D := s i
    have ht : (row n ∩ T).Infinite := mem_many.mp hi
    rw [inter_comm] at ht
    exact ht
  obtain ⟨A, ha, hi⟩ := w.half hq hs hr
  refine ⟨A, ha, ?_⟩
  change {i | (s i \ A).Finite}.Infinite at hi
  apply hi.mono
  intro i he
  simpa only [mem_ofPred_eq, _root_.sdiff_sdiff_right_self] using (hs i).2.1.sdiff he

/-- Under 𝔭 = 𝔠 the failure at one point can be witnessed on disjoint rows. -/
theorem exists_point (h : pseudoIntersectionNumber = 𝔠) :
    ∃ (X : Type) (_ : TopologicalSpace X) (x : X), Model x ∧
      UnrestrictedFullAt x ∧ Selects .three x ∧ ¬Selects .two x ∧
      ∃ s, Rows x s ∧ Pairwise (Disjoint on s) ∧ HasFull x s ∧
        ¬∃ A, Converges x A ∧ Captures s A .one := by
  obtain ⟨_, hq⟩ := exists_filter h
  obtain ⟨m, w⟩ := exists_witness h hq.1
  exact ⟨_, _, _, model m, w.unrestricted hq, w.three hq, w.not_two, row,
    rows m, disjoint_rows, w.hits, w.no_all⟩

/-- Both dichotomies, even the unrestricted full one, can hold alongside
α₃ while one array with full transversals after every thinning admits
no cofinite capture on every row. -/
theorem exists_space (h : pseudoIntersectionNumber = 𝔠) :
    ∃ (X : Type) (_ : TopologicalSpace X), Countable X ∧ T2Space X ∧ AlmostDiscreteSpace X ∧
      StronglyFrechetUrysohn X ∧ StronglyFrechetUrysohn (ℕ → X) ∧
      UnrestrictedFullTransversalDichotomy X ∧ PartialTransversalDichotomy X ∧
      Space .three X ∧ ¬Space .two X ∧
      ∃ (x : X) (s : ℕ → Set X), Rows x s ∧ HasFull x s ∧
        ¬∃ A, Converges x A ∧ Captures s A .one := by
  obtain ⟨X, t, x, hm, hu, h₃, h₂, s, hs, -, ht, hn⟩ := exists_point h
  have hthree := (space_iff_at hm.isolated .three).mpr h₃
  have := hm.frechet
  have := three_four hthree
  refine ⟨X, t, hm.countable, hm.hausdorff, hm.almostDiscrete,
    StronglyFrechetUrysohn.of_alphaFour, hm.power, ⟨?_⟩, partial_of_three hthree,
    hthree, fun hh ↦ h₂ (hh.out x), x, s, hs, ht, hn⟩
  intro y
  by_cases hy : y = x
  · exact hy.symm ▸ hu
  intro r hr
  exact ((hr 0).2.1 (((hr 0).2.2 _ ((hm.isolated y hy).mem_nhds rfl)).of_sdiff
    (finite_singleton y))).elim

end TopologyByExample.Alpha.Transversal.AllRowsExample
