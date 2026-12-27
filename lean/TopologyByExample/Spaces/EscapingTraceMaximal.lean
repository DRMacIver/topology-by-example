/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.EscapingTraceBasic
public import Mathlib.Order.Zorn

/-!
# Maximal almost disjoint families agreeing with traces

Whenever every infinite set contains one following all decisions of
an ultrafilter, a maximal almost disjoint family supplies all the
required supports.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.EscapingTraces

open Set Filter

variable {X : Type} [TopologicalSpace X] (M : MooreTraces.Data X)

/-- Infinite sets of integers along which all basic traces follow an ultrafilter. -/
def Eligible (E : Set ℕ) : Prop :=
  E.Infinite ∧ ∃ p : Ultrafilter X, ∀ i : M.base,
    ∀ᶠ n in atTop, n ∈ E → (n ∈ M.trace i ↔ i.val ∈ p)

theorem eligible_maximal (h : ∀ S : Set ℕ, S.Infinite → ∃ E ⊆ S, Eligible M E) :
    ∃ C : Set (Set ℕ), (∀ E ∈ C, Eligible M E) ∧
      C.Pairwise (fun E F ↦ (E ∩ F).Finite) ∧
      ∀ S : Set ℕ, S.Infinite → ∃ E ∈ C, (E ∩ S).Infinite := by
  let good (C : Set (Set ℕ)) :=
    (∀ E ∈ C, Eligible M E) ∧ C.Pairwise (fun E F ↦ (E ∩ F).Finite)
  obtain ⟨C, hc, hm⟩ := zorn_subset {C | good C} (by
    intro c hc ht
    have ha {G} (hg : G ∈ c) : good G := hc hg
    refine ⟨⋃₀ c, ⟨?_, ?_⟩, fun _ hg ↦ subset_sUnion_of_mem hg⟩
    · rintro E ⟨G, hg, he⟩
      exact (ha hg).1 E he
    rintro E ⟨G, hg, he⟩ F ⟨H, hh, hf⟩ hne
    rcases ht.total hg hh with hs | hs
    · exact (ha hh).2 (hs he) hf hne
    exact (ha hg).2 he (hs hf) hne)
  have hg : good C := hc
  refine ⟨C, hg.1, hg.2, fun S hs ↦ ?_⟩
  obtain ⟨E, he, hev⟩ := h S hs
  by_contra! hn
  have hi : good (insert E C) := by
    constructor
    · rintro F (rfl | hf)
      · exact hev
      exact hg.1 F hf
    rintro F (rfl | hf) G (rfl | hh) hne
    · exact (hne rfl).elim
    · rw [inter_comm]
      exact (hn G hh).subset (inter_subset_inter_right _ he)
    · exact (hn F hf).subset (inter_subset_inter_right _ he)
    exact hg.2 hf hh hne
  have hc' : E ∈ C := (hm hi (subset_insert _ _)) (mem_insert _ _)
  exact hev.1 ((hn E hc').subset fun n hn ↦ ⟨hn, he hn⟩)

theorem of_eligible (h : ∀ S : Set ℕ, S.Infinite → ∃ E ⊆ S, Eligible M E) :
    ∃ N : Data X, N.core = M := by
  obtain ⟨C, hc, hd, hm⟩ := eligible_maximal M h
  choose p hp using fun i : C ↦ (hc i.val i.property).2
  refine ⟨⟨M, C, Subtype.val, p, ?_, hp, ?_⟩, rfl⟩
  · intro i j hij
    have hf := hd i.property j.property (fun he ↦ hij (Subtype.ext he))
    rw [← Nat.cofinite_eq_atTop]
    exact hf.eventually_cofinite_notMem.mono fun _ hn hi hj ↦ hn ⟨hi, hj⟩
  intro S hs
  obtain ⟨E, he, hi⟩ := hm _ hs
  exact ⟨⟨E, he⟩, hi⟩

end TopologyByExample.EscapingTraces
