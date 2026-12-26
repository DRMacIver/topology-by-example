/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ServingBranchRequirements
public import TopologyByExample.Spaces.OmegaOne

/-!
# Countable tests for simultaneous coverage of supports

If a sequence serves each finite list from some initial segment of a family
and all later stages preserve service, the sequence serves every finite list.
The corresponding local statement for sublists is useful when each member
of a sequence of choices has its own threshold.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set

namespace TopologyByExample.ServingBranch

open SplitBranch

variable {X : Type} [Levels X] {S T U : Set (Branch X)} {V : ℕ → Set X}

/-- A list of branches need only be tested on its sublists drawn from the
controlling family. -/
def Controls (S T : Set (Branch X)) (V : ℕ → Set X) : Prop :=
  ∀ s : Finset (Branch X), ↑s ⊆ S →
    (∀ u : Finset (Branch X), u ⊆ s → ↑u ⊆ T → Serves V u) → Serves V s

theorem Controls.mono (h : Controls S T V) (ht : T ⊆ U) : Controls S U V :=
  fun s hs hu ↦ h s hs fun f hf ht' ↦ hu f hf (ht'.trans ht)

/-- Countably many of the branches suffice for availability. -/
theorem Available.countable [Countable X] (h : Available S V) :
    ∃ T ⊆ S, T.Countable ∧ Available T V := by
  have hh (n : ℕ) (x : V n) :
      ∃ s : Finset (Branch X), ↑s ⊆ S ∧ Room (↑s) (height x.val) (V n) := by
    obtain ⟨a, ha, s, hs, F, hF⟩ := h n x x.property
    exact ⟨s, hs, a, ha, s, subset_rfl, F, hF⟩
  choose s hs hr using hh
  refine ⟨⋃ n, ⋃ x, (↑(s n x) : Set (Branch X)),
    iUnion_subset fun n ↦ iUnion_subset (hs n), ?_, ?_⟩
  · exact countable_iUnion fun n ↦ countable_iUnion fun x ↦ (s n x).finite_toSet.countable
  intro n x hx
  exact (hr n ⟨x, hx⟩).mono
    (subset_iUnion₂ (s := fun n x ↦ (↑(s n x) : Set (Branch X))) n ⟨x, hx⟩) le_rfl

/-- All branches born before the specified ordinal. -/
def before (s : OmegaOne → Branch X) (a : OmegaOne) : Set (Branch X) :=
  range fun b : Iio a ↦ s b

theorem countable_before (s : OmegaOne → Branch X) (a : OmegaOne) :
    (before s a).Countable := by
  let := (OmegaOne.countable_Iio a).to_subtype
  exact countable_range _

theorem before_subset (s : OmegaOne → Branch X) (a : OmegaOne) : before s a ⊆ range s := by
  rintro _ ⟨b, rfl⟩
  exact ⟨b.val, rfl⟩

open Classical in
/-- To test a finite list, remove a branch with latest index, apply induction
to the remaining list, and restore the removed branch by preservation. -/
theorem controls_of_preserves (s : OmegaOne → Branch X) (δ : OmegaOne)
    (h : ∀ a ≥ δ, ∀ u : Finset (Branch X), ↑u ⊆ before s a →
      Serves V u → Serves V (insert (s a) u)) :
    Controls (range s) (before s δ) V := by
  choose! i hi using fun B (hB : B ∈ range s) ↦ hB
  intro F
  induction F using Finset.strongInductionOn with
  | _ F ih =>
    intro hF hf
    by_cases he : ↑F ⊆ before s δ
    · exact hf F Finset.Subset.rfl he
    have hne : F.Nonempty := by
      by_contra hn
      exact he (by simp [Finset.not_nonempty_iff_eq_empty.mp hn])
    obtain ⟨B, hB, hm⟩ := F.exists_max_image i hne
    have hδ : δ ≤ i B := by
      by_contra! hc
      exact he fun C hC ↦ ⟨⟨i C, (hm C hC).trans_lt hc⟩, hi C (hF hC)⟩
    have hu : ↑(F.erase B) ⊆ before s (i B) := by
      intro C hC
      obtain ⟨hne, hC⟩ := Finset.mem_erase.mp hC
      refine ⟨⟨i C, lt_of_le_of_ne (hm C hC) ?_⟩, hi C (hF hC)⟩
      intro heq
      exact hne ((hi C (hF hC)).symm.trans ((congrArg s heq).trans (hi B (hF hB))))
    have hv := ih _ (Finset.erase_ssubset hB) (hu.trans (before_subset s _))
      (fun u hu ↦ hf u (hu.trans (Finset.erase_subset _ _)))
    have hr := h _ hδ _ hu hv
    rw [hi B (hF hB), Finset.insert_erase hB] at hr
    exact hr

end TopologyByExample.ServingBranch
