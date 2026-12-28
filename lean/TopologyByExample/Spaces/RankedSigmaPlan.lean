/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RankedSigmaProjection

/-!
# Retaining negative coordinates for a countable test

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.RankedSigma

open RankedP

variable {A I ι : Type} {E : Set (Set I)} (π : I → Label A) (U : ι → Set (Row E))

/-- All assignments passing the two tests lie in one specified member. -/
def Fits (P N : Set I) (i : ι) : Prop :=
  ∀ x : Row E, P ⊆ x.val → Disjoint N x.val → x ∈ U i

/-- Sequences of extra negatives completing the test. -/
def Completions (P N : Set I) : Set (ℕ → I) :=
  {t | (∀ j, Eligible (π (t j))) ∧ ∃ i, Fits U P (N ∪ range t) i}

theorem completion_hull (hs : SmallFibres π) :
    ∃ M : Set (Label A), #M ≤ 𝔠 ∧
      ∀ P ∈ parts (π ⁻¹' M), ∀ N ∈ parts (π ⁻¹' M),
      ∀ t ∈ Completions π U P N, (∀ j, π (t j) ∉ M) →
      ∀ S ∈ supports A, ∃ u ∈ Completions π U P N, range u ⊆ π ⁻¹' M ∧
        ∀ i, π (u i) ∉ S := by
  choose f hf ha using fun P N ↦
    project_avoid π (Completions π U P N) (fun _ h ↦ h.1)
  obtain ⟨M, hm, hcl⟩ := pair_hull π hs f hf
  refine ⟨M, hm, fun P hp N hn t ht hmiss S hS ↦ ?_⟩
  have hsub := hcl P hp N hn
  obtain ⟨u, hu, huM, ha'⟩ := ha P N t ht (fun j h ↦ hmiss j (hsub h)) S hS
  exact ⟨u, hu, huM.trans (preimage_mono hsub), ha'⟩

/-- One truncation at the coordinate set suffices in place of a choice of ranks. -/
theorem initial_test (he : ∀ S ∈ E, π '' S ∈ supports A)
    (ho : ∀ i, IsOpen (U i)) (hc : ∀ x, ∃ i, x ∈ U i) (M : Set I)
    (x : Row E) (hm : x.val ∩ M ∈ E) :
    ∃ P ∈ parts M, ∃ N : Set I, N.Countable ∧ (∀ j ∈ N, Eligible (π j)) ∧
      P ⊆ x.val ∧ Disjoint (N ∩ M) x.val ∧ ∃ i, Fits U P N i := by
  let y : Row E := ⟨x.val ∩ M, hm⟩
  obtain ⟨i, hi⟩ := hc y
  obtain ⟨K, hk, ht⟩ := RankedP.isOpen_iff.mp (ho i) _ hi
  let P := K ∩ y.val
  let N := {j ∈ K | j ∉ y.val ∧ Eligible (π j)}
  refine ⟨P, ⟨hk.mono inter_subset_left, fun _ h ↦ h.2.2⟩, N, hk.mono (sep_subset _ _),
    fun _ h ↦ h.2.2, fun _ h ↦ h.2.1, Set.disjoint_left.mpr (fun _ h hx ↦ h.1.2.1 ⟨hx, h.2⟩),
    i, fun z hp hn ↦ ht fun j hj ↦ ⟨?_, fun hy ↦ hp ⟨hj, hy⟩⟩⟩
  intro hz
  by_contra hy
  have hv := (cover_of_mem (he _ z.mem)).2.1 (mem_image_of_mem π hz)
  exact Set.disjoint_left.mp hn ⟨hj, hy, hv⟩ hz

end TopologyByExample.RankedSigma
