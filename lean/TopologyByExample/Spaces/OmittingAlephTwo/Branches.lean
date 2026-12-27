/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OmittingAlephTwo.NewColumns

/-!
# Reading the final Boolean coordinates

Read each coordinate at any sufficiently late active restriction of a branch.
Coherence makes the result independent of this choice. Both separation from
countable sets and the finite approximation property pass to these final values.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Cardinal hiding univ
open Set Function

namespace TopologyByExample.OmittingAlephTwo

namespace Coding

/-- The values can be read at any active stage at least as late as their column. -/
theorem read_tables (C : Coding) (A : Stage → Table) (h : ∀ d, C.Rules d A (A d)) :
    ∃ L : Table, ∀ (d : Stage) (x : Branch), C.Active d x →
      ∀ p : Column, p.1 ≤ d → L x p = A d (cut d x) p := by
  have hl (x : Branch) (p : Column) : ∃ d, p.1 < d ∧ C.Active d x := by
    obtain ⟨d, hd, hx⟩ := C.simultaneous (s := {x})
      (mk_le_aleph0.trans (aleph0_le_aleph _)) p.1
    exact ⟨d, hd, hx x rfl⟩
  choose e he ha using hl
  have hu (a b : Stage) (x : Branch) (hab : a < b) (hx : C.Active a x)
      (p : Column) (hp : p.1 ≤ a) : A b (cut b x) p = A a (cut a x) p := by
    have hc := cut_cut hab.le x
    exact ((h b).inherits _ a hab (hx.congr hc.symm) p hp).trans
      (congrArg (fun t ↦ A a t p) hc)
  refine ⟨fun x p ↦ A (e x p) (cut (e x p) x) p, fun d x hx p hp ↦ ?_⟩
  rcases lt_trichotomy d (e x p) with hd | hd | hd
  · exact hu d _ x hd hx p hp
  · rw [hd]
  · exact (hu _ d x hd (ha x p) p (he x p).le).symm

/-- The final coordinates separate each point from a countable set of other points.
At a candidate limit, every finite pattern is realised by uncountably many members
of its source. -/
theorem exists_coordinates (C : Coding) (hch : (𝔠 : Cardinal.{0}) = ℵ₁) :
    ∃ L : Table,
      (∀ x (s : Set Branch), s.Countable → x ∉ s → ∃ p, ∀ y ∈ s, L y p ≠ L x p) ∧
      ∀ x F, C.Candidate x F → ∀ s : Finset Column,
        ¬{i | ∀ p ∈ s, L (F i) p = L x p}.Countable := by
  obtain ⟨A, h⟩ := C.exists_tables hch
  obtain ⟨L, hl⟩ := C.read_tables A h
  refine ⟨L, ?_, ?_⟩
  · intro x s hc hx
    choose b hb using eventually_eq x
    obtain ⟨a, ha⟩ := stage_bound
      ((le_aleph0_iff_set_countable.mpr hc).trans (aleph0_le_aleph _)) fun y ↦ b y
    obtain ⟨d, hd, hu⟩ := C.simultaneous
      ((le_aleph0_iff_set_countable.mpr (hc.insert x)).trans (aleph0_le_aleph _)) a
    have hu' := hu x (mem_insert _ _)
    have hv (y) (hy : y ∈ s) := hu y (mem_insert_of_mem _ hy)
    have hn : cut d x ∉ cut d '' s := by
      rintro ⟨y, hy, he⟩
      exact hx ((hb y d ((ha ⟨y, hy⟩).trans hd) he.symm) ▸ hy)
    have hm : cut d '' s ⊆ C.rows d := image_subset_iff.mpr fun y hy ↦ (hv y hy).mem_rows
    obtain ⟨q, hq⟩ := (h d).separates _ hu'.mem_rows _ hm (hc.image _) hn
    refine ⟨(d, q), fun y hy ↦ ?_⟩
    rw [hl d y (hv y hy) _ le_rfl, hl d x hu' _ le_rfl]
    exact hq _ (mem_image_of_mem _ hy)
  · intro x F hf s hc
    obtain ⟨a, ha⟩ := stage_bound (X := s) (mk_le_aleph0.trans (aleph0_le_aleph _))
      fun p ↦ p.val.1
    obtain ⟨d, hd, hu⟩ := C.simultaneous (s := {x})
      (mk_le_aleph0.trans (aleph0_le_aleph _)) a
    have hx := hu x rfl
    apply (h d).frequent (cut d x) F ⟨x, hf, hx, rfl⟩ s
    apply hc.mono
    intro i hi p hp
    have ht := ((ha ⟨p, hp⟩).trans hd).le
    rw [hl d _ (hf.active hx i) p ht, hl d _ hx p ht]
    exact hi p hp

end Coding

end TopologyByExample.OmittingAlephTwo
