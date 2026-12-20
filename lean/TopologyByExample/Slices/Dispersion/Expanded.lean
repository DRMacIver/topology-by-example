/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.Dispersion.MixChoices
public import TopologyByExample.Slices.Dispersion.Recognize

/-!
# Counting the enlarged families

The two negative arc signs leave five independent choices and an ordered pair
of cover signs. Count the remaining six choices separately for each dispersion
sign. Retain only positive local arc signs from the old corner and square families.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.Pilot.Expanded

/-- Conditions on the six algebraic and connectedness choices. -/
abbrev allowed (D g m t h F C : Prop) : Prop :=
  (¬t → ¬D ∧ ¬h) ∧ (¬h → ¬t ∨ ¬F) ∧ (¬g → ¬m ∨ (¬C ∧ ¬F)) ∧ (¬C → ¬D ∨ ¬F)

/-- Sufficient condition for the two negative arc signs. -/
abbrev broad (r : Signs) : Prop :=
  r.l = false ∧ r.A = false ∧ (r.c → r.s) ∧ allowed r.D r.g r.m r.t r.h r.F r.C

/-- With neither cuts nor fixed points, disjoint sums also allow infinitely
many contractible components while retaining semilocal contractibility. -/
theorem witnessBroad {r : Signs} (u : broad r) :
    ∃ (X : Type) (_ : TopologicalSpace X), r.Matches X := by
  obtain ⟨hl, ha, hc, ht, hh, hg, hd⟩ := u
  by_cases k : r.C
  · have hm : r.m → r.g := fun hm ↦ by_contra fun hn ↦
      ((hg hn).resolve_left (not_not.mpr hm)).1 k
    exact (mixChoices hc hm ht hh).cut (r := r) hl ha k
  by_cases f : r.F
  · have hm : r.m → r.g := fun hm ↦ by_contra fun hn ↦
      ((hg hn).resolve_left (not_not.mpr hm)).2 f
    have d := (hd k).resolve_right (not_not.mpr f)
    exact (mixChoices hc hm (fun e ↦ ⟨id, (ht e).2⟩) hh).noCut (r := r)
      (Bool.eq_false_iff.mpr d) hl ha (Bool.eq_false_iff.mpr k)
  apply Pilot.realize_of_accepts
  refine .inl ⟨hl, ha, hc, .inr ?_⟩
  by_cases e : r.t
  · exact .inl ⟨e, Bool.eq_false_iff.mpr f, Bool.eq_false_iff.mpr k⟩
  exact .inr ⟨Bool.eq_false_iff.mpr e, Bool.eq_false_iff.mpr (ht e).2,
    Bool.eq_false_iff.mpr (ht e).1, .inr ⟨Bool.eq_false_iff.mpr k, Bool.eq_false_iff.mpr f⟩⟩

/-- Membership in the enlarged collection. -/
abbrev accepts (r : Signs) : Prop := broad r ∨ (r.l ∧ Pilot.accepts r)

/-- Construct a space for every accepted assignment. -/
theorem realize_of_accepts {r : Signs} (h : accepts r) :
    ∃ (X : Type) (_ : TopologicalSpace X), r.Matches X :=
  h.elim witnessBroad (fun v ↦ Pilot.realize_of_accepts v.2)

/-- The six dependent choices at a fixed value of D. -/
abbrev Choices (D : Bool) := {q : Bool × Bool × Bool × Bool × Bool × Bool //
  allowed D q.1 q.2.1 q.2.2.1 q.2.2.2.1 q.2.2.2.2.1 q.2.2.2.2.2}

/-- The choices for the corner and square constructions with local arcs. -/
abbrev Extras := {q : Bool × Bool × Bool × Bool × Bool //
  supported q.1 (true = true) q.2.1 q.2.2.1 q.2.2.2.1 q.2.2.2.2}

/-- The five free signs and the covering pair. -/
abbrev Common := Bool × Bool × Bool × Bool × Bool × OrderedBits

/-- All construction indices. -/
abbrev Index := Common × (Choices true ⊕ Choices false) ⊕ Extras

/-- Read the signs with both arc signs negative. -/
def decode (v : Common) (D : Bool) (i : Choices D) : Signs :=
  let (a, b, z, p, w, k) := v
  let (g, m, t, h, F, C) := i.val
  ⟨a, b, z, p, g, D, false, m, k.val.2, k.val.1, t, h, w, false, F, C⟩

/-- Read the signs of an arbitrary assignment. -/
def signs : Index → Signs
  | .inl (v, .inl i) => decode v true i
  | .inl (v, .inr i) => decode v false i
  | .inr i =>
    let (b, m, c, A, C) := i.val
    ⟨true, b, true, true, true, false, true, m, true, c, true, true, true, A, true, C⟩

/-- Reading an index never produces a rejected row. -/
theorem accepts_signs (i : Index) : accepts (signs i) := by
  rcases i with ⟨⟨a, b, z, p, w, k⟩, i | i⟩ | i
  · exact .inl ⟨rfl, rfl, k.property, i.property⟩
  · exact .inl ⟨rfl, rfl, k.property, i.property⟩
  · exact .inr ⟨rfl, .inr ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl,
      i.property, .inl rfl⟩⟩

/-- Conversely an accepted row can be decoded from an index. -/
theorem accepts_iff (r : Signs) : accepts r ↔ ∃ i, signs i = r := by
  refine ⟨?_, by rintro ⟨i, rfl⟩; exact accepts_signs i⟩
  obtain ⟨a, b, z, p, g, D, l, m, s, c, t, h, w, A, F, C⟩ := r
  simp only [accepts, broad, Pilot.accepts]
  rintro (⟨rfl, rfl, hc, hv⟩ | ⟨rfl, he⟩)
  · let u : Common := (a, b, z, p, w, ⟨(c, s), hc⟩)
    cases D
    · exact ⟨.inl (u, .inr ⟨(g, m, t, h, F, C), hv⟩), rfl⟩
    · exact ⟨.inl (u, .inl ⟨(g, m, t, h, F, C), hv⟩), rfl⟩
  rcases he with ⟨he, -⟩ | ⟨rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, hv, -⟩
  · contradiction
  exact ⟨.inr ⟨(b, m, c, A, C), hv⟩, rfl⟩

/-- The signs recover the two summands and all their parameters. -/
theorem signs_injective : Function.Injective signs := by
  rintro (⟨⟨_, _, _, _, _, ⟨⟨_, _⟩, _⟩⟩, ⟨⟨_, _, _, _, _, _⟩, _⟩ |
      ⟨⟨_, _, _, _, _, _⟩, _⟩⟩ | ⟨⟨_, _, _, _, _⟩, _⟩)
    (⟨⟨_, _, _, _, _, ⟨⟨_, _⟩, _⟩⟩, ⟨⟨_, _, _, _, _, _⟩, _⟩ |
      ⟨⟨_, _, _, _, _, _⟩, _⟩⟩ | ⟨⟨_, _, _, _, _⟩, _⟩) e <;> cases e <;> rfl

local instance (D : Bool) : Fintype (Choices D) := by unfold Choices allowed; infer_instance
local instance : Fintype Common :=
  inferInstanceAs (Fintype (Bool × Bool × Bool × Bool × Bool × OrderedBits))
local instance : Fintype Index :=
  inferInstanceAs (Fintype (Common × (Choices true ⊕ Choices false) ⊕ Extras))

/-- Exact size, counting the two dispersion classes separately. -/
theorem card : Fintype.card Index = 4815 := by
  have hc : Fintype.card OrderedBits = 3 := by decide
  have hd : Fintype.card (Choices true) = 17 := by decide
  have hn : Fintype.card (Choices false) = 33 := by decide
  have he : Fintype.card Extras = 15 := by decide
  simp only [Index, Common, Fintype.card_prod, Fintype.card_sum, Fintype.card_bool, hc, hd, hn, he]

private theorem count {ι : Type} [Fintype ι] {n : ℕ} (hc : Fintype.card ι = n)
    (f : ι → Signs) (hi : Function.Injective f) (hf : ∀ i, accepts (f i)) :
    ∃ S : Finset Signs, S.card = n ∧
      ∀ r ∈ S, ∃ (X : Type) (_ : TopologicalSpace X), r.Matches X := by
  let e : ι ↪ Signs := ⟨f, hi⟩
  refine ⟨Finset.univ.map e, by rw [Finset.card_map, Finset.card_univ, hc], ?_⟩
  intro r hr
  obtain ⟨i, _, rfl⟩ := Finset.mem_map.mp hr
  exact realize_of_accepts (hf i)

/-- The lower bound counts distinct complete assignments. -/
theorem coverage :
    ∃ S : Finset Signs, S.card = 4815 ∧
      ∀ r ∈ S, ∃ (X : Type) (_ : TopologicalSpace X), r.Matches X :=
  count card signs signs_injective accepts_signs

/-- Bound in the common slice notation. -/
theorem slice_card :
    4815 ≤ {r : Slices.Row 16 | ∃ X : TopCat.{0}, Slices.Realises prop X r}.ncard :=
  le_slice_card coverage

end TopologyByExample.Pilot.Expanded
