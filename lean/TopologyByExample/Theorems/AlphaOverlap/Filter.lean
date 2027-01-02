/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaOverlap.Dense

/-!
# Extending a family with rich finite intersections

Before processing a short array, put the old family inside a
temporary ultrafilter of rich sets. Delete the finitely many array
members in this ultrafilter. Finite subunions of the remaining members
can now safely be removed from each old intersection.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Cardinal

namespace TopologyByExample.Alpha.Overlap

open TopologyByExample.Alpha.Matrix CardinalCharacteristics

variable {ι : Type} {s t : ℕ → Set D} {δ : Scale} {U : ι → Set D}

/-- The cells present in all members of a finite subfamily. -/
def joint (U : ι → Set D) (F : Finset ι) := {z | ∀ i ∈ F, z ∈ U i}

/-- Each finite intersection, including the empty intersection, is rich. -/
def Centered (δ : Scale) (s : ℕ → Set D) (U : ι → Set D) : Prop := ∀ F, Rich δ s (joint U F)

/-- Extend the family to an ultrafilter consisting entirely of rich sets. -/
theorem Centered.extend (h : Centered δ s U) :
    ∃ u : Ultrafilter D, (∀ i, U i ∈ u) ∧ ∀ C ∈ u, Rich δ s C := by
  classical
  let G : Filter D :=
    { sets := {A | ∃ F, ¬ Rich δ s (joint U F \ A)}
      univ_sets := ⟨∅, fun hh ↦ by simpa using hh.nonempty⟩
      sets_of_superset := fun ⟨F, hf⟩ hs ↦
        ⟨F, fun h ↦ hf (h.mono (sdiff_subset_sdiff Subset.rfl hs))⟩
      inter_sets := by
        rintro A B ⟨F, hf⟩ ⟨E, he⟩
        refine ⟨F ∪ E, fun h ↦ Rich.union hf he (h.mono ?_)⟩
        intro z hz
        by_cases ha : z ∈ A
        · exact .inr ⟨fun i hi ↦ hz.1 i (Finset.mem_union_right _ hi),
            fun hb ↦ hz.2 ⟨ha, hb⟩⟩
        exact .inl ⟨fun i hi ↦ hz.1 i (Finset.mem_union_left _ hi), ha⟩ }
  have : G.NeBot := by
    constructor
    intro he
    have hn : ∅ ∈ G := by rw [he]; simp
    obtain ⟨F, hf⟩ := hn
    exact hf ((h F).mono fun _ hz ↦ ⟨hz, notMem_empty _⟩)
  refine ⟨Ultrafilter.of G, fun i ↦ Ultrafilter.of_le G ?_, ?_⟩
  · refine ⟨{i}, fun h ↦ ?_⟩
    obtain ⟨z, hz, hn⟩ := h.nonempty
    exact hn (hz i (Finset.mem_singleton_self _))
  intro C hc
  by_contra hn
  have hm : Cᶜ ∈ G :=
    ⟨∅, fun h ↦ hn (h.mono fun _ hz ↦ not_not.mp hz.2)⟩
  exact Ultrafilter.compl_mem_iff_notMem.mp (Ultrafilter.of_le G hm) hc

/-- Every short array has an infinite subunion whose complement
can be added to the family without losing rich finite intersections. -/
theorem Centered.add (h : Centered δ s U) (hi : #ι < distributivityNumber)
    (ht : Short δ t) :
    ∃ J : Set ℕ, J.Infinite ∧ ∀ F, Rich δ s (joint U F \ portion t J) := by
  classical
  obtain ⟨u, hu, hr⟩ := h.extend
  let a n := if t n ∈ u then ∅ else t n
  have ha (n) : a n ⊆ t n := by simp [a]; split <;> simp
  have hn (n) : a n ∉ u := by
    unfold a
    split
    · exact u.empty_notMem
    assumption
  have hb : Short δ a := ht.subset ha
  have hj (F : Finset ι) : joint U F ∈ u := by
    have he : joint U F = ⋂ i ∈ (F : Set ι), U i := by
      ext z
      exact mem_iInter₂.symm
    rw [he]
    exact (biInter_mem F.finite_toSet).mpr fun i _ ↦ hu i
  have hf (F : Finset ι) (E : Set ℕ) (he : E.Finite) : Rich δ s (joint U F \ portion a E) := by
    apply hr
    have hm : portion a E ∉ u := by
      rw [portion, Ultrafilter.finite_biUnion_mem_iff he]
      exact fun ⟨i, _, hi⟩ ↦ hn i hi
    exact inter_mem (hj F) (Ultrafilter.compl_mem_iff_notMem.mpr hm)
  have hc : #(Finset ι) < distributivityNumber := by
    rcases finite_or_infinite ι with h | h
    · exact (show #(Finset ι) ≤ ℵ₀ from mk_le_aleph0).trans_lt aleph0_lt_distributivityNumber
    rwa [mk_finset_of_infinite]
  obtain ⟨J, hJ, hh⟩ := common_subunion hc (joint U) hb hf
  refine ⟨_, hJ.sdiff (ht.compactIncidence u), fun F ↦ (hh F).mono
    (sdiff_subset_sdiff Subset.rfl ?_)⟩
  intro z hz
  obtain ⟨n, hn, hx⟩ := mem_iUnion₂.mp hz
  have hnu : t n ∉ u := hn.2
  exact mem_iUnion₂.mpr ⟨n, hn.1, by simpa [a, hnu] using hx⟩

end TopologyByExample.Alpha.Overlap
