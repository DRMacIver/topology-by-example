/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.WeaklyUniformL.Join
public import Mathlib.Data.Nat.Pairing

/-!
# A schedule for building one row

Visit each cut repeatedly. The finite list of prohibitions grows at every
step. For a visit to a cut, its own sparse set is exempt.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.WeaklyUniformL

open Set
open SpecialAronszajn DiamondMetaLindelof

namespace Rules

/-- A fair sequence of visits and a numbering for imposing restrictions. -/
structure Agenda (b : Stage) where
  /-- Cut to be visited at the specified step. -/
  visit : ℕ → Stage
  bound : ∀ n, visit n ≤ b
  late : ∀ a ≤ b, ∀ i : ℕ, ∃ n ≥ i, visit n = a
  /-- Step at which a restriction enters the list. -/
  number : Stage → ℕ
  few : ∀ n, {a ∈ Iic b | number a ≤ n}.Finite

theorem agenda (b : Stage) : Nonempty (Agenda b) := by
  have := (countable_Iic b).to_subtype
  have : Nonempty (Iic b) := ⟨⟨b, mem_Iic.mpr le_rfl⟩⟩
  obtain ⟨f, hf⟩ := exists_surjective_nat (Iic b)
  obtain ⟨e, he⟩ := numbering _ (countable_Iic b)
  refine ⟨⟨fun n ↦ (f n.unpair.2).val, fun n ↦ (f n.unpair.2).property, ?_, e, he⟩⟩
  intro a ha i
  obtain ⟨j, hj⟩ := hf ⟨a, ha⟩
  refine ⟨Nat.pair i j, Nat.left_le_pair _ _, ?_⟩
  simp only [Nat.unpair_pair, hj]

variable {u : Rules} {r : Rows} {a b : Stage} {s t : Set Label}

/-- A successful visit has already included a nonempty answer. -/
def Hit (u : Rules) (a : Stage) (s : Set Label) : Prop :=
  ∃ t ∈ (u.guide a).answers, t.Nonempty ∧ t ⊆ s

theorem Hit.mono (h : u.Hit a s) (hst : s ⊆ t) : u.Hit a t := by
  obtain ⟨p, hp, hne, h⟩ := h
  exact ⟨p, hp, hne, h.trans hst⟩

/-- Requirements on a nonempty answer to be added at a visit. -/
structure Candidate (u : Rules) (r : Rows) (a : Stage) (s t : Set Label) : Prop where
  answer : t ∈ (u.guide a).answers
  nonempty : t.Nonempty
  finite : t.Finite
  small : t ⊆ below a
  valid : u.Valid r (s ∪ t)
  sparse : t \ s ⊆ (u.guide a).extra

theorem Candidate.changeRows (h : u.Candidate r a s t) {r' : Rows} (ha : a ≤ b)
    (hs : s ⊆ below b) (he : ∀ i < b, r i = r' i) :
    u.Candidate r' a s t :=
  { h with
    valid := h.valid.changeRows fun p hp ↦
      he p.1 ((union_subset hs (h.small.trans (below_mono ha))) hp) }

namespace Agenda

variable (l : Agenda b) (u : Rules) (r : Rows)

/-- After an index is reached, no new member of the corresponding row
or sparse set is allowed. Only the current sparse set is exempted. -/
def ban (n : ℕ) : Set Label :=
  (⋃ i ∈ {i ∈ Iio b | l.number i ≤ n}, r i) ∪
  ⋃ i ∈ {i ∈ Iic b | l.number i ≤ n ∧ i ≠ l.visit n}, (u.guide i).extra

theorem ban_row (n : ℕ) (ha : a < b) (hn : l.number a ≤ n) :
    r a ⊆ l.ban u r n :=
  fun _ h ↦ Or.inl (mem_iUnion₂.mpr ⟨a, ⟨ha, hn⟩, h⟩)

theorem ban_extra (n : ℕ) (ha : a ≤ b) (hn : l.number a ≤ n) (hne : a ≠ l.visit n) :
    (u.guide a).extra ⊆ l.ban u r n :=
  fun _ h ↦ Or.inr (mem_iUnion₂.mpr ⟨a, ⟨ha, hn, hne⟩, h⟩)

theorem finite_ban (n : ℕ) (ha : l.visit n = a)
    (hr : ∀ i < b, (r i ∩ (u.guide a).extra).Finite) :
    (l.ban u r n ∩ (u.guide a).extra).Finite := by
  have h₁ : {i ∈ Iio b | l.number i ≤ n}.Finite :=
    (l.few n).subset fun i hi ↦ ⟨(show i < b from hi.1).le, hi.2⟩
  have h₂ : {i ∈ Iic b | l.number i ≤ n ∧ i ≠ l.visit n}.Finite :=
    (l.few n).subset fun i hi ↦ ⟨hi.1, hi.2.1⟩
  refine ((h₁.biUnion fun i hi ↦ hr i hi.1).union (h₂.biUnion
    fun i hi ↦ (u.guide i).sparse.inter (u.guide a).sparse
      (fun he ↦ hi.2.2 (he.trans ha.symm)))).subset ?_
  rintro p ⟨hp | hp, h⟩
  · obtain ⟨i, hi, hip⟩ := mem_iUnion₂.mp hp
    exact Or.inl (mem_iUnion₂.mpr ⟨i, hi, hip, h⟩)
  obtain ⟨i, hi, hip⟩ := mem_iUnion₂.mp hp
  exact Or.inr (mem_iUnion₂.mpr ⟨i, hi, hip, h⟩)

end Agenda

end Rules

end TopologyByExample.WeaklyUniformL
