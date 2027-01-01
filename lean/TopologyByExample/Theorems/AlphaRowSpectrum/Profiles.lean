/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaRowSpectrum.Columns
public import TopologyByExample.Theorems.AlphaTriple.Profiles
import all TopologyByExample.Theorems.AlphaProfile
import all TopologyByExample.Theorems.AlphaReflection

/-!
# Prescribing profiles on whole columns

The ideal at a successful position is full. At a failed position
we can use the finite sets, with one exception. When only the first
property fails use the dual of a free ultrafilter there to meet
the disjoint subunion law.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function

namespace TopologyByExample.Alpha.RowSpectrum

open Triple

variable {D : Set (Set ℕ)} {P : Kind → Prop}

private def single (D : Set (Set ℕ)) (P : Kind → Prop) (k : Kind) : Set (Set ℕ) :=
  {L | L.Finite ∨ P k ∨ (k = .one ∧ P .half ∧ L ∈ D)}

private theorem single_law (hd : WeakLaw D) (k : Kind) : WeakLaw (single D P k) := by
  refine ⟨?_, ?_, fun hf ↦ .inl hf⟩
  · rintro s t hs (hf | hp | ⟨he, hh, ht⟩)
    · exact .inl (hf.subset hs)
    · exact .inr (.inl hp)
    exact .inr (.inr ⟨he, hh, hd.lower hs ht⟩)
  rintro s t (hs | hs | ⟨he, hh, hs⟩) (ht | ht | ⟨he', hh', ht⟩)
  · exact .inl (hs.union ht)
  · exact .inr (.inl ht)
  · exact .inr (.inr ⟨he', hh', hd.union (hd.finite hs) ht⟩)
  · exact .inr (.inl hs)
  · exact .inr (.inl hs)
  · exact .inr (.inl hs)
  · exact .inr (.inr ⟨he, hh, hd.union hs (hd.finite ht)⟩)
  · exact .inr (.inl ht)
  exact .inr (.inr ⟨he, hh, hd.union hs ht⟩)

private theorem single_frechet {k : Kind} (he : k ≠ .one) : Frechet (single D P k) := by
  intro L hn
  refine ⟨L, Subset.rfl, fun hf ↦ hn (.inl hf), ?_⟩
  rintro S (hf | hp | h)
  · exact hf.inter_of_left _
  · exact (hn (.inr (.inl hp))).elim
  exact (he h.1).elim

theorem exists_laws (hp : FinalSegment P) :
    ∃ W, Laws W ∧ ∀ k, univ ∈ W k ↔ P k := by
  obtain ⟨D, hd, hn, _, hu⟩ := proper_subunions
  refine ⟨single D P, ⟨single_law hd, ?_, ?_, single_frechet (by rintro ⟨⟩),
    single_frechet (by rintro ⟨⟩)⟩, fun k ↦ ⟨?_, fun h ↦ .inr (.inl h)⟩⟩
  · rintro k l hl L (hf | h | ⟨rfl, h, hm⟩)
    · exact .inl hf
    · exact .inr (.inl (hp k l hl h))
    by_cases he : l = .one
    · exact .inr (.inr ⟨he, h, hm⟩)
    exact .inr (.inl (hp _ _ (by cases l <;> first | contradiction | decide) h))
  · rintro L (hf | hh | h) a ha hm he
    · exact ⟨_, infinite_univ, .inl (hf.subset (iUnion₂_subset fun n _ ↦ ha n))⟩
    · by_cases ho : P .one
      · exact ⟨_, infinite_univ, .inr (.inl ho)⟩
      have h (n) : a n ∈ D := by
        rcases hm n with hf | hp | h
        · exact hd.finite hf
        · exact (ho hp).elim
        exact h.2.2
      obtain ⟨S, hs, hw⟩ := hu a h he
      exact ⟨S, hs, .inr (.inr ⟨rfl, hh, hw⟩)⟩
    exact (Kind.noConfusion h.1)
  rintro (hf | hp | h)
  · exact (infinite_univ hf).elim
  · exact hp
  exact (hn (eq_univ_of_forall fun _ ↦ hd.lower (subset_univ _) h.2.2)).elim

end TopologyByExample.Alpha.RowSpectrum
