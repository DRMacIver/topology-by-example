/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ScottGames.WAnchors.Patterns

/-!
# Nonunique certificates for the tests

A label either certifies the absence of distinguished tokens on some
tail or witnesses a single occurrence below height one. These alternatives
can overlap. We can record either by a natural number, and at fixed
certificate the condition is closed under membership limits.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.WAnchors

open PacketScott

-- This class expresses a set-theoretic hypothesis. The positive
-- theorem under MA(ℵ₁) precludes an unconditional instance.
set_option linter.concreteInstances false

variable [Resources]

/-- A certificate, with no minimality requirement on the index. -/
def Describes (k : Option ℕ) (b : ℕ) (E : Board Level) :=
  match k with
  | some n => ∀ m ≥ n, (cell m, (sw m).last) ∉ E
  | none => q b < 1 ∧ (cell b, (sw b).last) ∈ E

theorem describes (E : Board Level) : ∃ k b, Describes k b E := by
  by_cases h : ∃ b, q b < 1 ∧ (cell b, (sw b).last) ∈ E
  · obtain ⟨b, hb⟩ := h
    exact ⟨none, b, hb⟩
  obtain ⟨N, hn⟩ := eventually_atTop.mp (small (show (0 : ℚ) < 1 by decide))
  exact ⟨some N, 0, fun m hm he ↦ h ⟨m, hn m hm, he⟩⟩

theorem describes_lim {ι : Type} (f : Ultrafilter ι) (E : ι → Board Level)
    {k : Option ℕ} {b : ℕ} (h : ∀ᶠ i in (f : Filter ι), Describes k b (E i)) :
    Describes k b (limSet f E) := by
  cases k with
  | none =>
    obtain ⟨_, hi⟩ := h.exists
    exact ⟨hi.1, h.mono fun _ hh ↦ hh.2⟩
  | some n =>
    intro m hm he
    obtain ⟨_, hi, hi'⟩ := (h.and he).exists
    exact hi m hm hi'

/-- All the labels in the principal ideal of this old point will be
available for the compact pieces. -/
def topPoint : Space := peak grid 1

/-- Properties required of the strict part of each label. -/
def Good (E : Board Level) := Strict grid 0 E ∧ clean E ∧ topPoint.E ⊆ E

/-- Require the first component of each entry to be below a. -/
def earlier (E : Board Level) (a : OmegaOne) := ∀ z ∈ E, (ofLex z.2.1).1 < a

/-- A profile, an ordinal bound and a certificate. -/
structure Datum where
  /-- The strict part of the label. -/
  val : Board Level
  property : Good val
  /-- An ordinal strictly above the stages of all entries. -/
  stage : OmegaOne
  /-- A single witness for a negative label. -/
  witness : ℕ
  /-- A certified starting point for a tail, when given. -/
  cut : Option ℕ
  prev : earlier val stage
  cert : Describes cut witness val

/-- Choose an ordinal bound for the profile with the specified certificate. -/
def recording {E} (h : Good E) {k b} (hd : Describes k b E) : Datum := by
  have hc := countable_board h.1.wide
  let F := (fun z : Token Level ↦ (ofLex z.2.1).1) '' E
  have hb : ∃ a, earlier E a := by
    obtain ⟨c, hc'⟩ := OmegaOne.bddAbove_of_countable (show F.Countable from hc.image _)
    obtain ⟨a, ha⟩ := exists_gt c
    exact ⟨a, fun _ he ↦ (hc' (mem_image_of_mem _ he)).trans_lt ha⟩
  exact ⟨E, h, hb.choose, b, k, hb.choose_spec, hd⟩

/-- Every eligible profile admits at least one certificate. -/
def dataOf {E} (h : Good E) : Datum :=
  recording h (describes E).choose_spec.choose_spec

instance : Nonempty Datum :=
  ⟨dataOf (show Good topPoint.E from
    ⟨topPoint.strict zero_lt_one, clean_above topPoint zero_lt_one, Subset.rfl⟩)⟩

end TopologyByExample.WAnchors
