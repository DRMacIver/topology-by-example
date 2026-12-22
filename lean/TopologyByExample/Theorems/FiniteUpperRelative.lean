/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.UpperVietorisFiniteCompact
public import TopologyByExample.Theorems.CoverGames
import all TopologyByExample.Theorems.CoverPairs

/-!
# Relative compactness of the finite upper Vietoris hyperspace

Given a relatively compact piece, the nonempty subsets of that piece of
size at most a fixed bound form a relatively compact family. Indeed, a
proper cover by boxes amounts to an ω-cover of the underlying space.
In the other direction the union of each compact family is compact.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.FiniteUpper

open CoverGames

variable {X : Type*} [TopologicalSpace X]

/-- A compact exhaustion of the hyperspace gives one of the underlying space. -/
theorem sigmaCompact_of_upper [SigmaCompactSpace (FiniteUpper X)] : SigmaCompactSpace X := by
  obtain ⟨K, hk, he⟩ := SigmaCompactSpace.exists_compact_covering (X := FiniteUpper X)
  refine ⟨⟨_, fun i ↦ compact_union (hk i), eq_univ_of_forall fun x ↦ ?_⟩⟩
  obtain ⟨i, hi⟩ := iUnion_eq_univ_iff.mp he (one x)
  exact mem_iUnion.mpr ⟨i, mem_iUnion₂.mpr ⟨_, hi, by simp [one]⟩⟩

/-- A countable relatively compact cover passes to the finite upper hyperspace. -/
theorem sigmaRelative [h : SigmaRelative X] : SigmaRelative (FiniteUpper X) := by
  classical
  obtain ⟨s, he, hs⟩ := h.out
  let p (I : Finset ℕ) := ⋃ i ∈ I, s i
  obtain ⟨g, hg⟩ := exists_surjective_nat (Finset ℕ × ℕ)
  let T n := {A : FiniteUpper X | A.val.card ≤ (g n).2 ∧ A ∈ box (p (g n).1)}
  refine ⟨T, eq_univ_of_forall ?_, fun n U hu ↦ ?_⟩
  · intro A
    choose i hi using iUnion_eq_univ_iff.mp he
    obtain ⟨n, hn⟩ := hg (A.val.image i, A.val.card)
    refine mem_iUnion.mpr ⟨n, ?_⟩
    unfold T
    rw [hn]
    exact ⟨le_rfl, fun x hx ↦ mem_iUnion₂.mpr
      ⟨i x, Finset.mem_image_of_mem i hx, hi x⟩⟩
  by_cases hall : univ ∈ U
  · exact ⟨{univ}, singleton_subset_iff.mpr hall, finite_singleton _, by simp⟩
  let W := {u : Set X | IsOpen u ∧ ∃ V ∈ U, box u ⊆ V}
  have hcov : Covers .omega W := by
    intro a ha
    change a.Finite at ha
    rcases a.eq_empty_or_nonempty with rfl | hn
    · obtain ⟨v, hv⟩ := hu.1
      refine ⟨∅, ⟨isOpen_empty, v, hv, ?_⟩, Subset.rfl⟩
      intro B hb
      obtain ⟨x, hx⟩ := B.nonempty
      exact (hb hx).elim
    let A : FiniteUpper X := ⟨ha.toFinset, ha.toFinset_nonempty.mpr hn⟩
    obtain ⟨V, hv, hm⟩ := hu.2.2.2 {A} ⟨A, rfl⟩
    obtain ⟨u, ho, ha', hs'⟩ := hu.2.1 _ hv A (hm rfl)
    exact ⟨u, ⟨ho, V, hv, hs'⟩, by simpa [box, A] using ha'⟩
  have hl : Legal .omega W := by
    obtain ⟨u, hm, _⟩ := hcov ∅ finite_empty
    refine ⟨⟨u, hm⟩, fun _ h ↦ h.1, fun _ h ↦ ?_, hcov⟩
    obtain ⟨V, hv, hs'⟩ := h.2
    exact hall ((eq_univ_of_forall fun A ↦ hs' (show A ∈ box univ from subset_univ _)) ▸ hv)
  obtain ⟨F, hf, hfin, hc⟩ := capture (pick_piece hs (g n).1) (g n).2 W hl
  choose! k hk hsub using fun u (hu : u ∈ F) ↦ (hf hu).2
  refine ⟨k '' F, image_subset_iff.mpr hk, hfin.image _, fun A ha ↦ ?_⟩
  obtain ⟨u, hm, hAu⟩ := hc A.val ha.1 ha.2
  exact ⟨k u, mem_image_of_mem k hm, hsub u hm (subset_union_right.trans hAu)⟩

end TopologyByExample.FiniteUpper
