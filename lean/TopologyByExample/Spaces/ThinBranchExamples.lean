/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ThinBranchProfiles

/-!
# Examples of groups of initial chains

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.ThinBranch

open RankedP Cardinals CoverGames

/-- A large alphabet for the fourth example. -/
def Large : Type := Set ℝ

theorem size_large : #Large = 2 ^ 𝔠 := by rw [Large, mk_set, mk_real]

instance : Uncountable Large :=
  aleph0_lt_mk_iff.mp ((aleph0_lt_continuum.trans (cantor 𝔠)).trans_eq size_large.symm)

theorem ordinal_case : Thin ordinals ∧ ¬Listed ordinals :=
  ⟨ordinals_thin, ordinals_unlisted⟩

theorem sparse_groups (h : Principle) :
    ∃ (I : Type) (_ : Uncountable I) (B : Set (ℕ → I)), Thin B ∧ #I < #B ∧
      LindelofSpace (Space B) ∧ Stable (Space B) ℵ₀ ∧ Light (Space B) #I ∧
        #I < networkWeight (Space B) := by
  obtain ⟨I, _, B, hb, hl⟩ := large_thin h
  have hi : Uncountable I := by
    apply aleph0_lt_mk_iff.mp
    by_contra! hn
    have := mk_le_aleph0_iff.mp hn
    have hc : B.Countable := by
      apply (hb Set.univ countable_univ).mono
      exact fun _ hx ↦ ⟨hx, subset_univ _⟩
    exact hl.not_ge (hc.le_aleph0.trans (aleph0_le_mk _))
  exact ⟨I, hi, B, hb, hl, obstruction hb hl⟩

variable {I : Type} [Uncountable I] {B : Set (ℕ → I)}

theorem full_thick (h : B = Set.univ) : ¬Thin B := h.symm ▸ all_not_thin I

omit [Uncountable I] in
theorem thick_unlisted (h : ¬Thin B) : ¬Listed B := fun hl ↦ h hl.thin

theorem strategy (h : Listed B) : ∀ k : Kind, Wins k .one .history (Space B) :=
  h.win

theorem degree_profile (B : Set (ℕ → I)) :
    Cardinals.extent (Space B) = lindelofDegree (Space B) ∧
      cellularity (Space B) = max ℵ₁ (lindelofDegree (Space B)) :=
  ⟨extent_eq B, cellularity_eq B⟩

theorem listed_bound (h : Listed B) : Thin B ∧ #B ≤ #I := ⟨h.thin, h.size⟩

end TopologyByExample.ThinBranch
