/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DiamondRowsSchedule
public import TopologyByExample.Spaces.DiamondRowsSlots
public import TopologyByExample.Spaces.DiamondRowsRequests

/-!
# Preserving the earlier tests when adjoining a block of rows

Each pattern mentions only finitely many rows. The old
blocks supply countably many rows to which the extension lemma applies.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter

namespace TopologyByExample.DiamondRows

open Tsaban

/-- The rows added at one stage and the optional test imposed on future stages. -/
structure Block where
  /-- The rows, with repetitions allowed. -/
  row : ℕ → Cantor
  /-- A test applies only to strictly later blocks. -/
  test : Option Test
  deriving Inhabited

/-- The row attached to one label. -/
def Slots.x (S : Slots) (d : Ω → Block) (i : Ω) : Cantor :=
  (d (S.slot i).1).row (S.slot i).2

/-- Every row in a block has a label. -/
theorem Slots.mem (S : Slots) (d : Ω → Block) (a : Ω) (n : ℕ) :
    (d a).row n ∈ range (S.x d) := by
  obtain ⟨i, hi⟩ := S.onto (a, n)
  exact ⟨i, by simp only [x, hi]⟩

/-- The old rows subject to the test at stage `b` when constructing stage `a`. -/
def window (d : Ω → Block) (b a : Ω) : Set Cantor :=
  ⋃ c ∈ Ioo b a, range (d c).row

/-- The old rows under consideration are countable. -/
theorem countable_window (d : Ω → Block) (b a : Ω) : (window d b a).Countable :=
  ((OmegaOne.countable_Iio a).mono Ioo_subset_Iio_self).biUnion fun _ _ ↦ countable_range _

/-- A proposed new block respects all the earlier tests. -/
def Admits (D : Schedule) (d : Ω → Block) (a : Ω) (u : ℕ → Cantor) : Prop :=
  (∀ n, u n ∈ PowBelow a) ∧ ∀ b < a, ∀ T, (d b).test = some T →
    T.Full ((window d b a ∪ range u) \ D.exempt b)

/-- The active tests before the given stage. -/
def prior (d : Ω → Block) (a : Ω) : Set (Ω × Test) :=
  {p | p.1 < a ∧ (d p.1).test = some p.2}

/-- There is at most one active test per stage. -/
theorem countable_prior (d : Ω → Block) (a : Ω) : (prior d a).Countable := by
  have hi : InjOn Prod.fst (prior d a) := by
    rintro ⟨b, T⟩ hb ⟨c, P⟩ hc (h : b = c)
    subst c
    have : T = P := Option.some.inj (hb.2.symm.trans hc.2)
    rw [this]
  exact MapsTo.countable_of_injOn (fun _ h ↦ h.1) hi (OmegaOne.countable_Iio a)

/-- A block consisting of a single repeated row can realize any prescribed
support which misses all but finitely many tuples in each earlier test. -/
theorem admits_of_avoids {D : Schedule} {d : Ω → Block} {a : Ω}
    (hp : ∀ b < a, ∀ T, (d b).test = some T → T.Below b ∧ T.Full (window d b a \ D.exempt b))
    {I : Set Ω} (hi : I ⊆ Iio a)
    (ha : ∀ b < a, ∀ T, (d b).test = some T → T.Avoids I) :
    ∃ u, Admits D d a u ∧ I ⊆ support (u 0) := by
  have : Countable (prior d a) := (countable_prior d a).to_subtype
  obtain ⟨x, hx, hm, hf⟩ := exists_extra
    (fun p : prior d a ↦ p.val.2) (fun p ↦ window d p.val.1 a \ D.exempt p.val.1) a I hi
    (fun _ ↦ (countable_window _ _ _).mono sdiff_subset)
    (fun p ↦ (hp _ p.property.1 _ p.property.2).2)
    (fun p s hs i ↦ ((hp _ p.property.1 _ p.property.2).1 s hs i).trans p.property.1)
    (fun p ↦ ha _ p.property.1 _ p.property.2)
  refine ⟨fun _ ↦ x, ⟨fun _ ↦ hx, fun b hb T ht ↦ ?_⟩, hm⟩
  have h := hf ⟨(b, T), hb, ht⟩
  refine h.mono ?_
  rintro y ⟨hy | ⟨_, rfl⟩, hn⟩
  · exact Or.inr ⟨hy, hn⟩
  · exact Or.inl rfl

end TopologyByExample.DiamondRows
