/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaOverlap.Nerve

/-!
# Hereditary families of finite sets of labels

The faces of such a family are themselves points of a canonical
incidence array. This lets us read ranks both from its sections at
individual labels and from its infinite restrictions.

This file was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter
open scoped Ordinal

namespace TopologyByExample.Alpha.Overlap

/-- A prescription for which finite sets of row indices may
have a point in common. -/
abbrev Family := Finset ℕ → Prop

/-- Restrict the allowed faces to a given set of labels. -/
def within (R : Family) (M : Set ℕ) : Family := fun F ↦ (↑F : Set ℕ) ⊆ M ∧ R F

/-- The family of extensions of a prescribed face. -/
def link (R : Family) (F : Finset ℕ) : Family := fun G ↦ R (F ∪ G)

/-- The rank stays at least κ on every infinite subset of M. -/
def Lower (R : Family) (M : Set ℕ) (κ : Ordinal.{0}) : Prop :=
  ∀ N ⊆ M, N.Infinite → ∀ β < κ, ¬ NerveRank β (within R N)

/-- Some infinite set of labels witnesses the lower bound persistently. -/
def Persistent (R : Family) (κ : Ordinal.{0}) : Prop :=
  ∃ M : Set ℕ, M.Infinite ∧ Lower R M κ

/-- All finite subsets of some infinite set of labels are allowed. -/
def HasClique (R : Family) : Prop :=
  ∃ M : Set ℕ, M.Infinite ∧ ∀ F : Finset ℕ, (↑F : Set ℕ) ⊆ M → R F

variable {R : Family} {M N : Set ℕ} {α β : Ordinal.{0}}

/-- Shrinking the reservoir preserves a lower bound. -/
theorem Lower.subset (h : Lower R M β) (hn : N ⊆ M) : Lower R N β :=
  fun _ he ↦ h _ (he.trans hn)

/-- A lower bound may be decreased. -/
theorem Lower.mono (h : Lower R M β) (ha : α ≤ β) : Lower R M α :=
  fun _ he hi _ hl ↦ h _ he hi _ (hl.trans_le ha)

/-- Restricting a family ranked on M keeps the same upper bound. -/
theorem within_subset (h : NerveRank β (within R M)) (hn : N ⊆ M) :
    NerveRank β (within R N) :=
  nerveRank_antitone β (fun _ hf ↦ ⟨hf.1.trans hn, hf.2⟩) h

/-- The incidence array with faces as points. -/
def members (R : Family) (n : ℕ) : Set (Finset ℕ) := {F | n ∈ F ∧ R F}

/-- This incidence array has the original nerve. -/
theorem common_members (hr : Antitone R) (h0 : R ∅) (F : Finset ℕ) :
    (commonRows (members R) F).Nonempty ↔ R F := by
  refine ⟨?_, fun hf ↦ ⟨F, fun _ hi ↦ ⟨hi, hf⟩⟩⟩
  rintro ⟨G, hg⟩
  rcases F.eq_empty_or_nonempty with rfl | ⟨n, hn⟩
  · exact h0
  exact hr (show F ⊆ G from fun i hi ↦ (hg i hi).1) (hg n hn).2

/-- The compact families are precisely those with countable rank. -/
theorem no_clique_iff (hr : Antitone R) (h0 : R ∅) :
    ¬ HasClique R ↔ ∃ β < ω₁, NerveRank β R := by
  have he : ¬ HasClique R ↔ CompactIncidence (members R) := by
    rw [compactIncidence_iff_centered]
    refine ⟨fun h M hi ↦ by_contra fun hn ↦ h ⟨M, hn,
      fun F hf ↦ (common_members hr h0 F).mp (hi F hf)⟩, ?_⟩
    rintro h ⟨M, hi, hm⟩
    exact hi (h M fun F hf ↦ (common_members hr h0 F).mpr (hm F hf))
  have hR : (fun F ↦ (commonRows (members R) F).Nonempty) = R :=
    funext fun F ↦ propext (common_members hr h0 F)
  simp only [he, compact_iff_ranked, ranked_iff_nerve, hR]

/-- An infinite clique is equivalent to persistence up to ω₁. -/
theorem persistent_omega_one (hr : Antitone R) (h0 : R ∅) :
    Persistent R ω₁ ↔ HasClique R := by
  constructor
  · rintro ⟨M, hi, hm⟩
    by_contra hh
    obtain ⟨β, hb, he⟩ := (no_clique_iff hr h0).mp hh
    exact hm _ Subset.rfl hi _ hb (nerveRank_antitone β (fun _ h ↦ h.2) he)
  rintro ⟨M, hi, hm⟩
  refine ⟨M, hi, fun N hn hN β hb he ↦ ?_⟩
  have ha : Antitone (within R N) := fun _ _ h hR ↦
    ⟨fun _ hi ↦ hR.1 (h hi), hr h hR.2⟩
  have hh := (no_clique_iff ha ⟨by simp, h0⟩).mpr ⟨β, hb, he⟩
  exact hh ⟨N, hN, fun F hf ↦ ⟨hf, hm F (hf.trans hn)⟩⟩

end TopologyByExample.Alpha.Overlap
