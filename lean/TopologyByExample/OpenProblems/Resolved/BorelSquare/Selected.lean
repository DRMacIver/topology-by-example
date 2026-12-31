/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.BorelSquare.Blocks
public import TopologyByExample.OpenProblems.Resolved.BorelPowers.Blocks

/-!
# The translated set has single Borel ω-selection

Express the countable Borel covers as rows of ambient Borel sets.
The selection for tuples then descends to the original relative covers.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/


@[expose] public noncomputable section

open Set Filter Topology Function
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Resolved.TranslatedGamma

open TopologicalSpace

open SelectionPrinciples
open scoped MeasureTheory

/-- The countable Borel ω-covers, in the catalogue convention. -/
abbrev Rows (X : Type) [TopologicalSpace X] :=
  SpmAndArxivSurveys.borelOmegaCovers X

/-- A γ-set of parameters gives single selection on the set of translates. -/
theorem Arrangement.selected {R : Set ℝ} (A : Arrangement R) (hg : OmegaGamma R) :
    SelectionS1 (Rows A.points) (Rows A.points) := by
  classical
  intro U hu
  choose V hv using fun n ↦ (hu n).2.1.exists_eq_range (hu n).1.nonempty
  have hm (n k) : V n k ∈ U n := by rw [hv]; exact mem_range_self k
  have he : borel A.points = (borel ℝ).comap (Subtype.val : A.points → ℝ) :=
    borel_comap (f := Subtype.val)
  have hb (n k) : MeasurableSet[(borel ℝ).comap (Subtype.val : A.points → ℝ)] (V n k) :=
    he ▸ BorelPowers.borel_iff.mp ((hu n).2.2 _ (hm n k))
  choose W hw hwv using fun n k ↦ MeasurableSpace.measurableSet_comap.mp (hb n k)
  have hc (n) : LuzinGeneric.OmegaCovers (W n) A.points := by
    intro S hs
    let F : Finset A.points := S.attach.image fun a ↦ ⟨a.val, hs a.property⟩
    obtain ⟨v, hv', hf⟩ := (hu n).1.finite_subset F
    rw [hv] at hv'
    obtain ⟨k, rfl⟩ := hv'
    rw [← hwv] at hf
    refine ⟨k, fun y hy ↦ @hf ⟨y, hs hy⟩ ?_⟩
    exact Finset.mem_image.mpr ⟨⟨y, hy⟩, Finset.mem_attach _ _, rfl⟩
  obtain ⟨f, hf⟩ := A.select_borel hg W hw hc
  let G (n : ℕ) := V n (f n)
  have hcov (S : Finset A.points) : ∃ u ∈ range G, (S : Set A.points) ⊆ u := by
    obtain ⟨n, hn⟩ := hf (S.image Subtype.val) (by
      intro y hy
      obtain ⟨z, _, rfl⟩ := Finset.mem_image.mp hy
      exact z.property)
    refine ⟨G n, mem_range_self n, ?_⟩
    change (S : Set A.points) ⊆ V n (f n)
    rw [← hwv]
    exact fun y hy ↦ hn (Finset.mem_image_of_mem _ hy)
  have hne : univ ∉ range G := by
    rintro ⟨n, hn⟩
    exact (hu n).1.not_univ (hn ▸ (show G n ∈ U n from hm n (f n)))
  refine ⟨G, fun n ↦ hm n (f n), ⟨⟨range_nonempty G, ?_, hne⟩, hcov⟩, countable_range _, ?_⟩
  · intro y
    obtain ⟨u, hu', hsub⟩ := hcov {y}
    exact ⟨u, hu', hsub (Finset.mem_singleton_self y)⟩
  rintro _ ⟨n, rfl⟩
  exact (hu n).2.2 _ (hm n (f n))

/-- Single selection in particular gives finite selection. -/
theorem finite_of_one {X : Type} {A B : Set (Set (Set X))} (h : SelectionS1 A B) :
    SelectionSfin A B := by
  intro U hu
  obtain ⟨V, hv, hs⟩ := h U hu
  refine ⟨fun n ↦ {V n}, fun n ↦ ⟨finite_singleton _, singleton_subset_iff.mpr (hv n)⟩, ?_⟩
  simpa using hs

end TopologyByExample.OpenProblems.Resolved.TranslatedGamma
