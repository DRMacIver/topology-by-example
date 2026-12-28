/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IncidentTwinComponents

/-!
# Refining the incident cutoffs

Suppose only a countable family of neighbours of each vertex
survives an initial choice of thresholds. Raise the thresholds
against the finitely many earlier neighbours in each component.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.IncidentTwins.Graph

open Set PiNat

variable (G : Graph)

/-- A common edge whose level exceeds or equals both thresholds. -/
def Shared (n : G.base.extra → ℕ) (a b : G.base.extra) : Prop :=
  ∃ e : G.Edge, G.Incident e a ∧ G.Incident e b ∧ n a ≤ G.level e ∧ n b ≤ G.level e

theorem shared_symm (n : G.base.extra → ℕ) (a b : G.base.extra) :
    G.Shared n a b → G.Shared n b a := by
  rintro ⟨e, ha, hb, h₁, h₂⟩
  exact ⟨e, hb, ha, h₂, h₁⟩

theorem cutoffs_of_countable (n : G.base.extra → ℕ)
    (hc : ∀ a, {b | G.Shared n a b}.Countable) : G.Cutoffs := by
  obtain ⟨j, hj⟩ := component_numbering (G.Shared n) (G.shared_symm n) hc
  have choose_level (a : G.base.extra) : ∃ m : ℕ,
      n a ≤ m ∧ ∀ b, G.Shared n a b → j b ≤ j a → firstDiff a.val b.val < m := by
    let S := {b | G.Shared n a b ∧ j b ≤ j a}
    have hs : S.Finite := (finite_Iic (j a)).of_injOn
      (f := j) (fun _ h ↦ h.2) (fun x hx y hy ↦ hj a x y hx.1 hy.1)
    obtain ⟨k, hk⟩ := (hs.image fun b ↦ firstDiff a.val b.val).bddAbove
    exact ⟨max (n a) (k + 1), le_max_left _ _, fun b hb h ↦
      lt_of_lt_of_le (Nat.lt_succ_of_le (hk (mem_image_of_mem _ (show b ∈ S from ⟨hb, h⟩))))
        (le_max_right _ _)⟩
  choose m hm he using choose_level
  refine ⟨m, fun e ↦ ?_⟩
  by_contra! h
  have h' := max_le_iff.mp h
  have hb : G.Shared n e.val.1 e.val.2 :=
    ⟨e, Or.inl rfl, Or.inr rfl, (hm _).trans h'.1, (hm _).trans h'.2⟩
  rcases le_total (j e.val.2) (j e.val.1) with h | h
  · exact (he _ _ hb h).not_ge h'.1
  have hh := he _ _ (G.shared_symm n _ _ hb) h
  rw [firstDiff_comm] at hh
  exact hh.not_ge h'.2

theorem countable_cutoffs (h : G.base.extra.Countable) : G.Cutoffs := by
  have := h.to_subtype
  exact G.cutoffs_of_countable (fun _ ↦ 0) (fun _ ↦ to_countable _)

end TopologyByExample.IncidentTwins.Graph
