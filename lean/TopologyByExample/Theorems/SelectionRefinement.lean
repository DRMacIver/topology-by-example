/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.CoverSelection

/-!
# Refining an ω-cover by preimages

A γ-subcover or membership in the lower-limit closure passes from a test
cover to the original cover. Continuity of the testing map is unnecessary.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Filter

namespace TopologyByExample.SelectionPrinciples

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A γ-space can be used to extract a γ-subcover by pulling sets back
along an arbitrary function and then enlarging them. -/
theorem OmegaGamma.of_refinement (h : OmegaGamma Y)
    {U : Set (Set X)} (hu : U ∈ omegaCovers X) {q : X → Y}
    (hv : {V | IsOpen V ∧ ∃ W ∈ U, q ⁻¹' V ⊆ W} ∈ omegaCovers Y) :
    ∃ V ⊆ U, V ∈ gammaCovers X := by
  obtain ⟨V, hs, hg⟩ := h _ hv
  obtain ⟨A, ha, hi⟩ := hg.2.exists_injective_seq
  choose W hw he using fun n ↦ (hs (ha n)).2
  refine ⟨_, range_subset_iff.mpr hw, range_mem_gammaCovers_of_eventually W
    (fun n ↦ hu.1.isOpen _ (hw n)) (fun n h ↦ hu.1.not_univ (h ▸ hw n)) fun x ↦ ?_⟩
  filter_upwards [hg.2.eventually_mem_of_injective ha hi (q x)] with n hn
  exact he n hn

omit [TopologicalSpace X] in
/-- Pull sets back along the test function, allowing enlargement at every stage
of the lower-limit closure. -/
theorem GerlitsNagyDelta.of_refinement (h : GerlitsNagyDelta Y)
    {U : Set (Set X)} {q : X → Y}
    (hv : {V | IsOpen V ∧ ∃ W ∈ U, q ⁻¹' V ⊆ W} ∈ omegaCovers Y)
    (L : Set (Set X)) (hl : U ⊆ L)
    (hlim : ∀ A : ℕ → Set X, (∀ n, A n ∈ L) →
      (⋃ n : ℕ, ⋂ k : {m : ℕ // n ≤ m}, A k.val) ∈ L) :
    (univ : Set X) ∈ L := by
  have he : ∀ V, (IsOpen V ∧ ∃ W ∈ U, q ⁻¹' V ⊆ W) → ∃ W ∈ L, q ⁻¹' V ⊆ W := by
    rintro V ⟨_, W, hw, hs⟩
    exact ⟨W, hl hw, hs⟩
  obtain ⟨W, hw, hs⟩ := h _ hv {V | ∃ W ∈ L, q ⁻¹' V ⊆ W}
    (fun V hv ↦ he V hv) (by
      intro A ha
      choose B hb hB using ha
      refine ⟨_, hlim B hb, fun x hx ↦ ?_⟩
      obtain ⟨m, hm⟩ := mem_iUnion.mp hx
      exact mem_iUnion.mpr ⟨m, mem_iInter.mpr fun k ↦ hB k.val (mem_iInter.mp hm k)⟩)
  exact univ_subset_iff.mp hs ▸ hw

end TopologyByExample.SelectionPrinciples
