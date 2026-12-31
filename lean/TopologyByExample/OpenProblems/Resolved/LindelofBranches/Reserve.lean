/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.LindelofBranches.MatchingLabels

/-!
# Reserving branches for the diagonal argument

Visit the closed subsets of the label square. For each nonthin relation compatible with a
graph choose a pair in it, on two fresh branches or just one. At each stage also reserve a
different fresh branch for the obstruction to a weak order.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/


@[expose] public noncomputable section

open Set Filter Topology Function
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Resolved.LindelofBranches

open TopologicalSpace

/-- The two labels give consistent instructions for a graph over the first coordinate. -/
def Compatible (p : Frame) : Prop := p.1.1 = p.2.1 → p.1 = p.2

/-- The initial ordinal of the continuum. -/
abbrev Stage := (𝔠 : Cardinal.{0}).ord.ToType

/-- The graph labels and the branch kept out of the graph in one step. -/
structure Entry where
  /-- Two labels in the graph. -/
  pair : Frame
  /-- The reserved branch. -/
  spare : Bits

/-- The two labels of an entry. -/
def Entry.side (s : Entry) : Bool → Label
  | false => s.pair.1
  | true => s.pair.2

/-- Three branches used at this step, allowing the two graph branches to coincide. -/
def Entry.key (s : Entry) : Option Bool → Bits
  | none => s.spare
  | some b => (s.side b).1

/-- Conditions imposed by the scheduled closed set. -/
def Entry.Meets (s : Entry) (F : Closeds Frame) : Prop :=
  Compatible s.pair ∧ (∀ b, (s.side b).1 ≠ s.spare) ∧
    (¬Thin F → (∀ p ∈ F, Compatible p) → s.pair ∈ F)

private theorem new_entry (F : Closeds Frame) (D : Set Bits) (hd : #D < 𝔠) :
    ∃ s : Entry, s.Meets F ∧ ∀ a, s.key a ∉ D := by
  classical
  obtain ⟨x, hx⟩ := fresh D hd
  have hdx : #(insert x D : Set Bits) < 𝔠 :=
    mk_insert_le.trans_lt (add_lt_of_lt aleph0_le_continuum hd
      (one_lt_aleph0.trans aleph0_lt_continuum))
  by_cases h : ¬Thin F ∧ ∀ p ∈ F, Compatible p
  · let W : Thick := ⟨F, h.1⟩
    obtain ⟨p, hp, ha, hb⟩ := W.fresh_pair _ hdx
    refine ⟨⟨p, x⟩, ⟨h.2 _ hp, ?_, fun _ _ => hp⟩, ?_⟩
    · rintro (_ | _)
      · exact fun e => ha (Or.inl e)
      · exact fun e => hb (Or.inl e)
    · rintro (_ | (_ | _))
      · exact hx
      · exact fun h => ha (Or.inr h)
      · exact fun h => hb (Or.inr h)
  · obtain ⟨y, hy⟩ := fresh _ hdx
    let q := (y, y)
    refine ⟨⟨(q, q), x⟩,
      ⟨fun _ => rfl, ?_, fun hn hc => (h ⟨hn, hc⟩).elim⟩, ?_⟩
    · intro b
      cases b <;> exact fun e => hy (Or.inl e)
    · rintro (_ | (_ | _))
      · exact hx
      · exact fun h => hy (Or.inr h)
      · exact fun h => hy (Or.inr h)

private theorem old_small (i : Stage) (g : ∀ j : Stage, j < i → Entry) :
    #(range fun z : Iio i × Option Bool => (g z.1 z.1.property).key z.2) < 𝔠 := by
  refine mk_range_le.trans_lt ?_
  rw [mk_prod, lift_id, lift_id]
  exact mul_lt_of_lt aleph0_le_continuum
    ((mk_Iio_lt i (by simp [Stage])).trans_eq (mk_ord_toType _))
    (mk_le_aleph0.trans_lt aleph0_lt_continuum)

/-- Carry out all scheduled choices while keeping their branch supports disjoint. -/
theorem reserve (F : Stage → Closeds Frame) :
    ∃ g : Stage → Entry, (∀ i, (g i).Meets (F i)) ∧
      ∀ ⦃i j⦄, i < j → ∀ a b, (g i).key a ≠ (g j).key b := by
  let step (i : Stage) (h : ∀ j : Stage, j < i → Entry) :=
    (new_entry (F i) _ (old_small i h)).choose
  let f := wellFounded_lt.fix step
  have h (i : Stage) : (f i).Meets (F i) ∧
      ∀ b, (f i).key b ∉ range fun z : Iio i × Option Bool => (f z.1).key z.2 := by
    have he : f i = step i (fun j _ => f j) := WellFounded.fix_eq _ _ _
    rw [he]
    exact (new_entry (F i) _ (old_small i (fun j _ => f j))).choose_spec
  exact ⟨f, fun i => (h i).1, fun i j hij a b e =>
    (h j).2 b ⟨(⟨i, hij⟩, a), e⟩⟩

/-- There are at most continuum many closed sets to visit. -/
theorem schedule : ∃ F : Stage → Closeds Frame, Surjective F := by
  have h : #(Closeds Frame) ≤ #Stage := (EntangledSet.mk_closeds_le _).trans (mk_ord_toType _).ge
  obtain ⟨e⟩ := h
  exact ⟨invFun e, fun x => ⟨e x, leftInverse_invFun e.injective x⟩⟩

end TopologyByExample.OpenProblems.Resolved.LindelofBranches
