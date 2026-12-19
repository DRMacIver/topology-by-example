/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LuzinBorelTuples
public import TopologyByExample.Theorems.MillerConsequencesBorel

/-!
# Borel ω-selection on ranges of sequences avoiding meagre sets in powers

Pass between Borel sets in the subspace and their ambient representatives
to apply selection for families covering all finite subsets of the range.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.LuzinPair

open Set Filter TopologicalSpace
open scoped MeasureTheory
open SelectionPrinciples

variable {X : Type} [TopologicalSpace X] [SecondCountableTopology X] {x : OmegaOne → X}

/-- The range of a sequence whose increasing tuples are eventually in
every residual set admits single selection from countable Borel ω-covers. -/
theorem TailGeneric.sOne_borelOmega (h : TailGeneric x) :
    SOne (borelOmegaCovers (range x)) (borelOmegaCovers (range x)) := by
  classical
  intro U hu
  choose V hv using fun n ↦ (hu n).2.1.exists_eq_range (hu n).1.nonempty
  have hm (n k) : V n k ∈ U n := by rw [hv]; exact mem_range_self k
  have he : borel (range x) = (borel X).comap (Subtype.val : range x → X) :=
    borel_comap (f := Subtype.val)
  have hb (n k) : MeasurableSet[(borel X).comap (Subtype.val : range x → X)] (V n k) :=
    he ▸ (hu n).2.2 _ (hm n k)
  choose W hw hwv using fun n k ↦ MeasurableSpace.measurableSet_comap.mp (hb n k)
  have hc (n) : LuzinGeneric.OmegaCovers (W n) (range x) := by
    intro S hs
    let F : Finset (range x) := S.attach.image fun a ↦ ⟨a.val, hs a.property⟩
    obtain ⟨v, hv', hf⟩ := (hu n).1.finite_subset F
    rw [hv] at hv'
    obtain ⟨k, rfl⟩ := hv'
    rw [← hwv] at hf
    refine ⟨k, fun y hy ↦ @hf ⟨y, hs hy⟩ ?_⟩
    exact Finset.mem_image.mpr ⟨⟨y, hy⟩, Finset.mem_attach _ _, rfl⟩
  obtain ⟨f, hf⟩ := h.select_borel W hw hc
  let A (n : ℕ) := V n (f n)
  have hcov (S : Finset (range x)) : ∃ u ∈ range A, (S : Set (range x)) ⊆ u := by
    obtain ⟨n, hn⟩ := hf (S.image Subtype.val) (by
      intro y hy
      obtain ⟨z, _, rfl⟩ := Finset.mem_image.mp hy
      exact z.property)
    refine ⟨A n, mem_range_self n, ?_⟩
    change (S : Set (range x)) ⊆ V n (f n)
    rw [← hwv]
    exact fun y hy ↦ hn (Finset.mem_image_of_mem _ hy)
  have hne : univ ∉ range A := by
    rintro ⟨n, hn⟩
    exact (hu n).1.not_univ (hn ▸ (show A n ∈ U n from hm n (f n)))
  refine ⟨A, fun n ↦ hm n (f n), ⟨⟨range_nonempty A, ?_, hne⟩, hcov⟩, countable_range _, ?_⟩
  · intro y
    obtain ⟨u, hu', hsub⟩ := hcov {y}
    exact ⟨u, hu', hsub (Finset.mem_singleton_self y)⟩
  rintro _ ⟨n, rfl⟩
  exact (hu n).2.2 _ (hm n (f n))

/-- In particular, finite selection from countable Borel ω-covers holds
on the range of such a sequence. -/
theorem TailGeneric.sFinite_borelOmega (h : TailGeneric x) :
    SFinite (borelOmegaCovers (range x)) (borelOmegaCovers (range x)) :=
  h.sOne_borelOmega.sFinite

end TopologyByExample.LuzinPair
