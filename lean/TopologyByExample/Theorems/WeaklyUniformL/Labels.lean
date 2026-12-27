/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DiamondCovers.Levels

/-!
# Finite sets of neighbourhood labels on the first uncountable ordinal

A label consists of a point and a natural number. We use the first
coordinate as the height of the label.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.WeaklyUniformL

open Set
open SpecialAronszajn DiamondMetaLindelof

/-- A neighbourhood label. -/
abbrev Label := Stage × ℕ

/-- A finite set of labels. -/
abbrev Packet := {s : Set Label // s.Finite}

/-- The labels strictly below a height. -/
def below (a : Stage) := {p : Label | p.1 < a}

/-- The labels up to and including the indicated height. -/
def through (a : Stage) := {p : Label | p.1 ≤ a}

/-- All labels at a given point. -/
def level (a : Stage) := {p : Label | p.1 = a}

theorem below_mono : Monotone below := fun _ _ h _ hp ↦ lt_of_lt_of_le hp h

theorem through_mono : Monotone through := fun _ _ h _ hp ↦ le_trans hp h

theorem before {a b : Stage} (h : a < b) : through a ⊆ below b :=
  fun _ hp ↦ lt_of_le_of_lt hp h

theorem countable_Iic (a : Stage) : (Iic a).Countable := by
  obtain ⟨b, hb⟩ := exists_gt a
  exact (countable_Iio b).mono (fun _ h ↦ lt_of_le_of_lt h hb)

theorem below_countable (a : Stage) : (below a).Countable := by
  apply ((countable_Iio a).prod (Set.countable_univ (α := ℕ))).mono
  exact fun _ h ↦ ⟨h, mem_univ _⟩

theorem through_countable (a : Stage) : (through a).Countable := by
  apply ((countable_Iic a).prod (Set.countable_univ (α := ℕ))).mono
  exact fun _ h ↦ ⟨h, mem_univ _⟩

theorem packets_countable {S : Set Label} (h : S.Countable) :
    {P : Packet | P.val ⊆ S}.Countable := by
  have hf := (countable_ofPred_finite_subset h).preimage
    (show Function.Injective (Subtype.val : Packet → Set Label) from Subtype.val_injective)
  apply hf.mono
  exact fun p hp ↦ ⟨p.property, hp⟩

theorem finite_bound {s : Set Label} (hs : s.Finite) {a : Stage} (h : s ⊆ below a)
    (ha : (Iio a).Nonempty) : ∃ i < a, s ⊆ through i := by
  obtain ⟨j, hj⟩ := ha
  have hf := (hs.image Prod.fst).insert j
  obtain ⟨i, hi, hm⟩ := hf.exists_maximal ⟨j, mem_insert _ _⟩
  refine ⟨i, ?_, fun p hp ↦ show p.1 ≤ i from le_of_not_gt fun he ↦ ?_⟩
  · rcases hi with h | ⟨p, hp, rfl⟩
    · exact h.symm ▸ hj
    · exact h hp
  exact he.not_ge (hm (Or.inr (mem_image_of_mem _ hp)) he.le)

/-- An index for each member of a countable set, with finite initial parts. -/
theorem numbering {X : Type} (s : Set X) (h : s.Countable) :
    ∃ e : X → ℕ, ∀ i, {x ∈ s | e x ≤ i}.Finite := by
  classical
  have := h.to_subtype
  obtain ⟨f, hf⟩ := Countable.exists_injective_nat s
  let e (x : X) := if h : x ∈ s then f ⟨x, h⟩ else 0
  refine ⟨e, fun i ↦ ?_⟩
  refine (((Set.finite_Iic i).preimage hf.injOn).image Subtype.val).subset ?_
  rintro x ⟨hx, h⟩
  refine ⟨⟨x, hx⟩, ?_, rfl⟩
  simpa only [mem_preimage, mem_Iic, e, dite_eq_left hx] using h

end TopologyByExample.WeaklyUniformL
