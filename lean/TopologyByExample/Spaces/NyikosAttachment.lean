/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.NyikosEarlier

/-!
# One simultaneous successor attachment

The earlier countable family of records and the newly chosen `Z` and `W` sets
are listed together. One family of compact pieces preserves every member of
that list. This packages the actual choices used at a nonzero recursive step.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample.NyikosDowker

open OrdinalCombinatorics

/-- The earlier records together with the current `Z` and `W` records. -/
def attachmentRecord {a : OmegaOne} [TopologicalSpace (InitialStrip a)] {ι : Type*}
    (old : ι → SeparationSet a) {A : Set (InitialStrip a)} (s : NewSeparators A) :
    ι ⊕ Option ℕ → SeparationSet a :=
  Sum.elim old (Option.elim · s.z s.w)

/-- The simultaneous choices for adjoining a complete new block. -/
structure Attachment {a : OmegaOne} [TopologicalSpace (InitialStrip a)] {ι : Type*}
    (L : Ladder a) (A : Set (InitialStrip a)) (old : ι → SeparationSet a) where
  /-- Actual bounded separation sets chosen for the current scheduled set. -/
  separators : NewSeparators A
  /-- One list containing all earlier and newly chosen separation records. -/
  enumerate : ℕ → (ι ⊕ Option ℕ)
  surjective : Function.Surjective enumerate
  /-- The actual compact clopen pieces preserving every listed record. -/
  pieces : SuccessorPieces L (attachmentRecord old separators ∘ enumerate)

/-- A single concrete attachment preserves all countably many earlier and current records. -/
theorem exists_attachment {a : OmegaOne} [TopologicalSpace (InitialStrip a)]
    [T2Space (InitialStrip a)] [WeaklyLocallyCompactSpace (InitialStrip a)]
    [ZeroDimensionalSpace (InitialStrip a)]
    (hrect : ∀ b k, IsOpen {x : InitialStrip a | x.val.1 < b ∧ x.val.2 < k})
    {ι : Type*} [Countable ι] (L : Ladder a) (A : Set (InitialStrip a))
    (old : ι → SeparationSet a) (b : OmegaOne) (hb : b < a)
    (hAb : A ⊆ {x | x.val.1 < b}) : Nonempty (Attachment L A old) := by
  let := collectionwiseNormalSpace_of_countable_locallyCompact (X := InitialStrip a)
  obtain ⟨s⟩ := exists_newSeparators hrect A b hb hAb
  obtain ⟨e, he⟩ := exists_surjective_nat (ι ⊕ Option ℕ)
  obtain ⟨P⟩ := exists_preserving_successor_pieces L hrect (attachmentRecord old s ∘ e)
  exact ⟨⟨s, e, he, P⟩⟩

namespace Attachment

variable {a : OmegaOne} [TopologicalSpace (InitialStrip a)] {ι : Type*}
variable {L : Ladder a} {A : Set (InitialStrip a)} {old : ι → SeparationSet a}
variable (T : Attachment L A old)

/-- Every earlier record occurs in the actual finite-avoidance list. -/
theorem old_occurs (i : ι) :
    ∃ n, (attachmentRecord old T.separators ∘ T.enumerate) n = old i := by
  obtain ⟨n, hn⟩ := T.surjective (.inl i)
  exact ⟨n, by simp only [Function.comp_apply, hn, attachmentRecord, Sum.elim_inl]⟩

/-- The new globally clopen record occurs in the actual finite-avoidance list. -/
theorem z_occurs :
    ∃ n, (attachmentRecord old T.separators ∘ T.enumerate) n = T.separators.z := by
  obtain ⟨n, hn⟩ := T.surjective (.inr none)
  exact ⟨n, by
    simp only [Function.comp_apply, hn, attachmentRecord, Sum.elim_inr, Option.elim_none]⟩

/-- Every new finite-height record occurs in the actual finite-avoidance list. -/
theorem w_occurs (k : ℕ) :
    ∃ n, (attachmentRecord old T.separators ∘ T.enumerate) n = T.separators.w k := by
  obtain ⟨n, hn⟩ := T.surjective (.inr (some k))
  exact ⟨n, by
    simp only [Function.comp_apply, hn, attachmentRecord, Sum.elim_inr, Option.elim_some]⟩

end Attachment

end TopologyByExample.NyikosDowker
