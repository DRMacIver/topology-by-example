/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.Dispersion.With
public import TopologyByExample.Slices.Dispersion.Without
public import TopologyByExample.Slices.Dispersion.Recognize
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Counting the enlarged families

Six signs are independent in both families. For the remaining ten, separate
the two dispersion signs and split the positive side by subparacompactness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.Pilot.Expanded

/-- Membership in the two main construction families. -/
abbrev accepts (r : Signs) : Prop :=
  (r.D = false ∧ (r.l → r.m → r.F → r.A)) ∨
  (r.D = true ∧ r.l = false ∧ r.A = false ∧ permits r.g r.m r.c r.t r.h r.F r.C)

/-- A space with the specified assignment for every accepted row. -/
theorem realize_of_accepts {r : Signs} (h : accepts r) :
    ∃ (X : Type) (_ : TopologicalSpace X), r.Matches X := by
  rcases h with ⟨hd, hf⟩ | ⟨hd, hl, ha, v⟩
  · exact withoutDispersion hd hf
  · exact withDispersion hd hl ha v

/-- Construct a witness in the standard slice notation. -/
theorem realize_row {r : Slices.Row 16} (h : accepts (fromRow r)) :
    ∃ X : TopCat.{0}, Slices.Realises prop X r := by
  obtain ⟨X, t, hx⟩ := realize_of_accepts h
  have he : (fromRow r).toRow = r := rowEquiv.apply_symm_apply r
  refine ⟨TopCat.of X, ?_⟩
  rw [← he]
  exact matches_iff.mp hx

/-- In the absence of countable dispersion, only one quadruple is omitted. -/
abbrev Arcs := {q : Bool × Bool × Bool × Bool // q.1 → q.2.1 → q.2.2.1 → q.2.2.2}

/-- Choices of g, m, t, h, F, C for the positive dispersion sign. -/
abbrev Choices (c : Bool) := {q : Bool × Bool × Bool × Bool × Bool × Bool //
  permits q.1 q.2.1 c q.2.2.1 q.2.2.2.1 q.2.2.2.2.1 q.2.2.2.2.2}

/-- Six free signs shared by the two constructions. -/
abbrev Common := Bool × Bool × Bool × Bool × Bool × Bool

/-- Five further free signs and the four arc constraints. -/
abbrev Wide := (Bool × Bool × Bool × Bool × Bool) × Arcs

/-- Parameters for the two disjoint families. -/
abbrev Index := Common × (Wide ⊕ Choices true ⊕ Choices false)

/-- With countable dispersion both arc signs are fixed. -/
def decode (v : Common) (c : Bool) (i : Choices c) : Signs :=
  let (a, b, z, p, s, w) := v
  let (g, m, t, h, F, C) := i.val
  ⟨a, b, z, p, g, true, false, m, s, c, t, h, w, false, F, C⟩

/-- Read all sixteen signs of the construction. -/
def signs : Index → Signs
  | ((a, b, z, p, s, w), .inl ((g, c, t, h, C), i)) =>
    let (l, m, F, A) := i.val
    ⟨a, b, z, p, g, false, l, m, s, c, t, h, w, A, F, C⟩
  | (v, .inr (.inl i)) => decode v true i
  | (v, .inr (.inr i)) => decode v false i

/-- Reading an index never produces a rejected row. -/
theorem accepts_signs (i : Index) : accepts (signs i) := by
  rcases i with ⟨v, ⟨_, i⟩ | i | i⟩
  · exact .inl ⟨rfl, i.property⟩
  · exact .inr ⟨rfl, rfl, rfl, i.property⟩
  · exact .inr ⟨rfl, rfl, rfl, i.property⟩

/-- Conversely every accepted row can be decoded from an index. -/
theorem accepts_iff (r : Signs) : accepts r ↔ ∃ i, signs i = r := by
  refine ⟨?_, by rintro ⟨i, rfl⟩; exact accepts_signs i⟩
  obtain ⟨a, b, z, p, g, D, l, m, s, c, t, h, w, A, F, C⟩ := r
  let v : Common := (a, b, z, p, s, w)
  simp only [accepts]
  rintro (⟨rfl, hf⟩ | ⟨rfl, rfl, rfl, hp⟩)
  · exact ⟨(v, .inl ((g, c, t, h, C), ⟨(l, m, F, A), hf⟩)), rfl⟩
  cases c
  · exact ⟨(v, .inr (.inr ⟨(g, m, t, h, F, C), hp⟩)), rfl⟩
  · exact ⟨(v, .inr (.inl ⟨(g, m, t, h, F, C), hp⟩)), rfl⟩

/-- The dispersion sign selects a family and each parameter is recoverable. -/
theorem signs_injective : Function.Injective signs := by
  rintro ⟨⟨_, _, _, _, _, _⟩, ⟨⟨_, _, _, _, _⟩, ⟨⟨_, _, _, _⟩, _⟩⟩ |
      ⟨⟨_, _, _, _, _, _⟩, _⟩ | ⟨⟨_, _, _, _, _, _⟩, _⟩⟩
    ⟨⟨_, _, _, _, _, _⟩, ⟨⟨_, _, _, _, _⟩, ⟨⟨_, _, _, _⟩, _⟩⟩ |
      ⟨⟨_, _, _, _, _, _⟩, _⟩ | ⟨⟨_, _, _, _, _, _⟩, _⟩⟩ e <;> cases e <;> rfl

/-- Enumerate admissible sextuples at this subparacompactness sign. -/
local instance (c : Bool) : Fintype (Choices c) := by unfold Choices permits; infer_instance
/-- Enumerate the disjoint construction indices. -/
local instance : Fintype Index :=
  inferInstanceAs (Fintype (Common × (Wide ⊕ Choices true ⊕ Choices false)))

/-- The summands contribute 30,720 and 3,968 respectively. -/
theorem card : Fintype.card Index = 34688 := by
  have ha : Fintype.card Arcs = 15 := by decide
  have hc : Fintype.card (Choices true) = 18 := by decide
  have hn : Fintype.card (Choices false) = 44 := by decide
  simp only [Index, Common, Wide, Fintype.card_prod, Fintype.card_sum,
    Fintype.card_bool, ha, hc, hn]

private theorem count {ι : Type} [Fintype ι] {n : ℕ} (hc : Fintype.card ι = n)
    (f : ι → Signs) (hi : Function.Injective f) (hf : ∀ i, accepts (f i)) :
    ∃ S : Finset Signs, S.card = n ∧ ∀ r ∈ S, accepts r := by
  let e : ι ↪ Signs := ⟨f, hi⟩
  refine ⟨Finset.univ.map e, by rw [Finset.card_map, Finset.card_univ, hc], ?_⟩
  intro r hr
  obtain ⟨i, _, rfl⟩ := Finset.mem_map.mp hr
  exact hf i

/-- Obtain a finite set of accepted assignments with the stated size. -/
theorem chosen : ∃ S : Finset Signs, S.card = 34688 ∧ ∀ r ∈ S, accepts r :=
  count card signs signs_injective accepts_signs

/-- The lower bound counts distinct complete assignments. -/
theorem coverage :
    ∃ S : Finset Signs, S.card = 34688 ∧
      ∀ r ∈ S, ∃ (X : Type) (_ : TopologicalSpace X), r.Matches X := by
  obtain ⟨S, hS, h⟩ := chosen
  exact ⟨S, hS, fun r hr ↦ realize_of_accepts (h r hr)⟩

/-- Bound in the common slice notation. -/
theorem slice_card :
    34688 ≤ {r : Slices.Row 16 | ∃ X : TopCat.{0}, Slices.Realises prop X r}.ncard :=
  le_slice_card coverage

assert_standard_axioms slice_card
assert_standard_axioms realize_row

end TopologyByExample.Pilot.Expanded
