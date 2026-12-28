/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SequenceIncidenceFan
public import TopologyByExample.Theorems.LocalCountability
import Mathlib.Analysis.Real.Cardinality

/-!
# Covers of the incidence space with a fan vertex

Select one ground point from each row. The vertex has a neighbourhood
missing these points and the remaining cover members are countable.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

noncomputable section

open Set Filter Topology

namespace TopologyByExample.SequenceIncidenceFan

open Space SequenceIncidence.Space

private def cover (g : ℝ → ℕ) : Option (ℕ → ℝ) → Set Space
  | none => tails g
  | some s => old '' SequenceIncidence.basic s

private theorem open_cover (g : ℝ → ℕ) : ∀ i, IsOpen (cover g i)
  | none => open_tails g
  | some s => embedding.isOpenMap _ (SequenceIncidence.open_basic s)

private theorem covered (g : ℝ → ℕ) : ∀ x, ∃ i, x ∈ cover g i
  | vertex => ⟨none, mem_insert _ _⟩
  | old (num r) => ⟨some (fun _ ↦ r), mem_image_of_mem old
      (SequenceIncidence.num_mem_basic (fun _ ↦ r) 0)⟩
  | old (tip s) => ⟨some s, mem_image_of_mem old (SequenceIncidence.mem_basic _)⟩

private theorem misses_row (g : ℝ → ℕ) {S : Set (Option (ℕ → ℝ))} (hc : S.Countable)
    (h : ∀ r, ∃ i ∈ S, point r (g r) ∈ cover g i) : False := by
  let f (r : ℝ) := point r (g r)
  have hi : Function.Injective f := fun _ _ e ↦ (point_inj e).1
  have hm (i) : (cover g i \ tails g).Countable := by
    cases i with
    | none => simp [cover]
    | some s => exact ((SequenceIncidence.countable_basic s).image old).mono sdiff_subset
  have hs : range f ⊆ ⋃ i ∈ S, cover g i \ tails g := by
    rintro _ ⟨r, rfl⟩
    obtain ⟨i, hi, hx⟩ := h r
    exact mem_iUnion₂.mpr ⟨i, hi, hx, misses g r⟩
  apply Cardinal.not_countable_real
  simpa only [preimage_range] using ((hc.biUnion fun i _ ↦ hm i).mono hs).preimage hi

/-- No neighbourhood of the fan vertex is Lindelöf. -/
public theorem not_locallyLindelof : ¬ LocallyLindelofSpace Space := by
  intro h
  obtain ⟨A, ha, hl⟩ := h.out vertex
  obtain ⟨V, hs, ho, hx⟩ := mem_nhds_iff.mp ha
  choose g hg using fun r ↦ (ho.2 hx r).exists
  obtain ⟨S, hc, he⟩ := hl.elim_countable_subcover (cover g) (open_cover g)
    (fun x _ ↦ mem_iUnion.mpr (covered g x))
  refine misses_row g hc fun r ↦ ?_
  obtain ⟨i, hi, hx⟩ := mem_iUnion₂.mp (he (hs (hg r)))
  exact ⟨i, hi, hx⟩

/-- The constant sequences at the first points of the rows obstruct a countable star. -/
public theorem not_starLindelof : ¬ StarCover.StarLindelof Space := by
  intro h
  let g : ℝ → ℕ := fun _ ↦ 0
  obtain ⟨S, hc, he⟩ := StarCover.FamilyStar.elim h (cover g) (open_cover g) (covered g)
  refine misses_row g hc fun r ↦ ?_
  let c : ℕ → ℝ := fun _ ↦ code (r, 0)
  obtain ⟨i, hi, j, hj, x, hx, hy⟩ := he (old (tip c))
  refine ⟨j, hj, ?_⟩
  cases i with
  | none =>
    rcases hi with he | ⟨s, n, _, he⟩
    · cases he
    cases old.inj he
  | some t =>
    have ht : tip c ∈ SequenceIncidence.basic t :=
      embedding.injective.mem_set_image.mp hi
    have heq : c = t := by
      rcases ht with h | ⟨n, h⟩
      · exact tip.inj h
      cases h
    subst t
    obtain ⟨y, hy', rfl⟩ := hx
    rcases hy' with rfl | ⟨n, rfl⟩
    · exact (open_cover g j).1 c hy 0
    exact hy

end TopologyByExample.SequenceIncidenceFan
