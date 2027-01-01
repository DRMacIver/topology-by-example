/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Readings.Combine
public import TopologyByExample.Theorems.AlphaTriple.Raw
public import TopologyByExample.Theorems.AlphaDisjoint
public import TopologyByExample.Theorems.AlphaProfile
public import TopologyByExample.Spaces.WideDiscreteBounds
import TopologyByExample.Theorems.FrechetAlpha
import all TopologyByExample.Theorems.AlphaInjection
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaBreaks
import all TopologyByExample.Theorems.AlphaRowIdeals
import all TopologyByExample.Spaces.LeafBundle013
import all TopologyByExample.Theorems.SparseTwin009

/-!
# A first gap from reading by random reals

Convergence to the corner is orthogonality to the scheduled graphs.
Their heights prevent cofinite capture of all columns. The selection
lemma gives infinitely many rows whose union meets only a small
initial segment of the graphs infinitely. A final trimming handles
that initial segment.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter MeasureTheory
open scoped ENNReal

namespace TopologyByExample.Alpha.Transversal.Readings

open Forcing PartitionTight FairBits OldReals

open Cardinal hiding univ
open CardinalCharacteristics Triple

namespace Schedule

variable {D : Set (Set ℕ)} (S : Schedule D)

/-- The corner topology with the given tests. -/
abbrev X := Raw.Point (range fun a ↦ range (S.T a).t)

/-- Its distinguished point. -/
abbrev apex : S.X := Raw.origin _

theorem converges {A : Set (ℕ × ℕ)} : Converges S.apex A ↔
    ∀ a, (A ∩ range (S.T a).t).Finite := by
  rw [apex, Raw.converges]
  exact forall_mem_range

theorem rows : Rows S.apex Matrix.row := by
  refine Raw.rows _ (fun n ↦ (Raw.converges _ _).mp (S.converges.mpr fun a ↦ ?_))
  refine ((finite_Iic n).image (S.T a).t).subset ?_
  rintro _ ⟨hn, i, rfl⟩
  exact ⟨i, ((S.T a).strict.id_le i).trans_eq hn, rfl⟩

theorem ground : Ground S.apex :=
  Raw.ground _ fun n ↦ (Raw.converges _ _).mp (S.rows n).2.2

theorem not_one : ¬Selects .one S.apex := by
  intro h
  obtain ⟨A, -, -, -, ha, hc⟩ := h Matrix.row S.rows (by simp)
  change ∀ n, (Matrix.row n \ A).Finite at hc
  choose f hf using fun n ↦ ((hc n).image Prod.snd).bddAbove
  obtain ⟨a, hh⟩ := S.high (fun n ↦ f n + 1)
  have hsub : range (S.T a).t ⊆ A := by
    rintro _ ⟨i, rfl⟩
    by_contra hn
    exact (Nat.not_le_of_gt (hh i)) (hf ((S.T a).t i).1 (mem_image_of_mem _
      (show (S.T a).t i ∈ Matrix.row ((S.T a).t i).1 \ A from ⟨rfl, hn⟩)))
  exact infinite_range_of_injective (S.T a).injective
    ((S.converges.mp ha a).subset (subset_inter hsub Subset.rfl))

theorem half (hD : ArithClosed D) (hd : Dominates D) (hr : Reads D univ) :
    Selects .half S.apex := by
  apply selects_iff_disjoint.mpr
  intro s hs hp
  have hs' (r a) := S.converges.mp (hs r).2.2 a
  obtain ⟨L, hl, a, ha⟩ := S.combine hD hd hr (s := s) hp hs'
  have hk : #(Iic a) < boundingNumber := by
    rw [← insert_Iio]
    exact mk_insert_le.trans_lt (add_lt_of_lt aleph0_lt_boundingNumber.le
      (cardinal_initial_boundingIndex a) (one_lt_aleph0.trans aleph0_lt_boundingNumber))
  obtain ⟨A, -, hA, ht⟩ := WideDiscrete.thin (s := s) (fun _ ↦ to_countable _)
    (fun b : Iic a ↦ (range (S.T b).t)ᶜ) (fun b r ↦ by
      rw [Set.sdiff_compl]
      exact hs' r b) hk
  let B := ⋃ r ∈ L, s r
  refine ⟨A ∩ B, S.converges.mpr fun b ↦ ?_, hl.mono fun r hr ↦ ?_⟩
  · rcases le_or_gt b a with h | h
    · have ht' := ht ⟨b, h⟩
      rw [Set.sdiff_compl] at ht'
      exact ht'.subset (inter_subset_inter inter_subset_left Subset.rfl)
    exact (ha b h).subset (inter_subset_inter inter_subset_right Subset.rfl)
  exact (hA r).subset fun d h ↦ ⟨h.1, fun hd ↦ h.2 ⟨hd, mem_iUnion₂.mpr ⟨r, hr, h.1⟩⟩⟩

end Schedule

/-- The first gap in a countable space with just one nonisolated point. -/
theorem example_half (hr : Readable) (hc : boundingNumber = 𝔠) :
    ∃ (X : Type) (_ : TopologicalSpace X) (x : X), Ground x ∧
      StronglyFrechetUrysohn X ∧ Space .half X ∧ ¬Space .one X := by
  obtain ⟨D, hD, hd, hr⟩ := hr
  obtain ⟨S⟩ := schedule hD hd hc
  have hg := S.ground
  have hh := (space_iff_at hg.isolated .half).mpr (S.half hD hd hr)
  have := hg.frechet
  have := three_four (two_three (half_two hh))
  exact ⟨S.X, inferInstance, S.apex, hg, StronglyFrechetUrysohn.of_alphaFour, hh,
    mt (space_iff_at hg.isolated .one).mp S.not_one⟩

end TopologyByExample.Alpha.Transversal.Readings
