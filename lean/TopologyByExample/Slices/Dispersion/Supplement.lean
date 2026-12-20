/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.Dispersion.Expanded

/-!
# Additional assignments with countable dispersion

The two arc signs, the cut point sign and the fixed-point sign distinguish
the main cases. For the examples without a cut and with fixed points and
neither arc sign, use finite generation and subparacompactness to distinguish
the open extensions, closed extensions and two countable examples.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.Pilot.Supplement

/-- The six interdependent signs in locally arc connected disjoint sums. -/
abbrev Sums := {v : Bool × Bool × Bool × Bool × Bool × Bool //
  (v.2.1 → v.1) ∧ (¬v.2.2.1 → ¬v.2.1 ∧ ¬v.2.2.2.2.1) ∧
  (v.1 → v.2.2.2.1 → v.2.2.2.2.2)}

/-- Local arcs alone allow the combination of the three algebraic and
semilocal choices with the covering and weight pair. -/
abbrev Local := {v : Bool × Bool × Bool × Bool × Bool //
  (v.2.2.2.1 → v.1) ∧ (v.1 → v.2.1) ∧ (v.2.2.1 → v.2.2.2.2)}

/-- With both arc signs positive, fixed points constrain Baireness. -/
abbrev Both := {v : Bool × Bool × Bool × Bool × Bool //
  (v.2.2.2.2 → v.2.2.2.1 ∧ v.1) ∧ (v.2.2.2.1 → v.2.1) ∧ (v.2.1 → v.2.2.1)}

/-- Global arcs alone leave an ordered sequence of four bits. -/
abbrev Global := {v : Bool × Bool × Bool × Bool //
  (v.2.2.2 → v.2.2.1) ∧ (v.2.2.1 → v.1) ∧ (v.1 → v.2.1)}

/-- Five free signs for the open extensions. -/
abbrev OpenBits := Bool × Bool × Bool × Bool × Bool

/-- The three bridge cases, the sums, and four groups of direct examples. -/
abbrev Index :=
  (Bool × Bool × Local) ⊕ (Bool × Bool × Both) ⊕ (Bool × Bool × Bool × Global) ⊕
  (Bool × Bool × Sums) ⊕ OpenBits ⊕ Bool ⊕ Bool ⊕ OrderedBits

/-- Decode the parameters in the property order of the experiment. -/
def signs : Index → Signs
  | .inl (a, b, i) =>
    let (g, m, s, h, w) := i.val
    ⟨a, b, true, true, g, true, true, m, s, true, true, h, w, false, false, true⟩
  | .inr (.inl (a, s, i)) =>
    let (b, g, m, h, F) := i.val
    ⟨a, b, true, true, g, true, true, m, s, true, true, h, true, true, F, true⟩
  | .inr (.inr (.inl (a, b, s, i))) =>
    let (g, m, h, F) := i.val
    ⟨a, b, true, true, g, true, false, m, s, true, true, h, true, true, F, true⟩
  | .inr (.inr (.inr (.inl (a, b, i)))) =>
    let (p, g, m, s, h, w) := i.val
    ⟨a, b, true, p, g, true, true, m, s, true, true, h, w, false, false, false⟩
  | .inr (.inr (.inr (.inr (.inl (a, b, z, p, w))))) =>
    ⟨a, b, z, p, true, true, false, true, true, true, true, true, w, false, true, false⟩
  | .inr (.inr (.inr (.inr (.inr (.inl s))))) =>
    ⟨true, true, true, true, true, true, false, true, s, false, true, true, true, false,
      true, false⟩
  | .inr (.inr (.inr (.inr (.inr (.inr (.inl s)))))) =>
    ⟨!s, false, true, s, false, true, false, false, s, true, true, true, true, false, true, false⟩
  | .inr (.inr (.inr (.inr (.inr (.inr (.inr i)))))) =>
    ⟨true, true, true, true, true, true, true, true, true, true, true, i.val.2, true,
      true, i.val.1, false⟩

/-- Every sign vector identifies its construction and parameters. -/
theorem signs_injective : Function.Injective signs := by
  rintro (⟨_, _, ⟨⟨_, _, _, _, _⟩, _⟩⟩ | ⟨_, _, ⟨⟨_, _, _, _, _⟩, _⟩⟩ |
      ⟨_, _, _, ⟨⟨_, _, _, _⟩, _⟩⟩ | ⟨_, _, ⟨⟨_, _, _, _, _, _⟩, _⟩⟩ |
      ⟨_, _, _, _, _⟩ | _ | (⟨⟩ | ⟨⟩) | ⟨⟨_, _⟩, _⟩)
    (⟨_, _, ⟨⟨_, _, _, _, _⟩, _⟩⟩ | ⟨_, _, ⟨⟨_, _, _, _, _⟩, _⟩⟩ |
      ⟨_, _, _, ⟨⟨_, _, _, _⟩, _⟩⟩ | ⟨_, _, ⟨⟨_, _, _, _, _, _⟩, _⟩⟩ |
      ⟨_, _, _, _, _⟩ | _ | (⟨⟩ | ⟨⟩) | ⟨⟨_, _⟩, _⟩) e <;> cases e <;> rfl

/-- The new assignments are disjoint from the two main families. -/
theorem outside (i : Index) : ¬ Expanded.accepts (signs i) := by
  rcases i with i | i | i | i | i | i | i | i <;>
    simp [Expanded.accepts, signs, permits]

/-- Enumerate the algebraic and weight choices for local arcs. -/
local instance : Fintype Local := by unfold Local; infer_instance
/-- Enumerate the choices when both arc signs hold. -/
local instance : Fintype Both := by unfold Both; infer_instance
/-- Enumerate the dependent choices for global arcs alone. -/
local instance : Fintype Global := by unfold Global; infer_instance
/-- Enumerate the six interdependent signs of the sums. -/
local instance : Fintype Sums := by unfold Sums; infer_instance

/-- The three bridge counts are 48, 36 and 40. The sums give 108 and
the direct examples contribute 39. -/
theorem card : Fintype.card Index = 271 := by
  have h₁ : Fintype.card Local = 12 := by decide
  have h₂ : Fintype.card Both = 9 := by decide
  have h₃ : Fintype.card Global = 5 := by decide
  have h₄ : Fintype.card Sums = 27 := by decide
  have h₅ : Fintype.card OrderedBits = 3 := by decide
  simp only [Index, OpenBits, Fintype.card_sum, Fintype.card_prod, Fintype.card_bool,
    h₁, h₂, h₃, h₄, h₅]

/-- The full list consists of the two main constructions and the supplement. -/
def accepts (r : Signs) : Prop := Expanded.accepts r ∨ ∃ i, signs i = r

/-- Count all distinct assignments in the combined list. -/
theorem chosen : ∃ S : Finset Signs, S.card = 34959 ∧ ∀ r ∈ S, accepts r := by
  classical
  obtain ⟨S, hS, h⟩ := Expanded.chosen
  let e : Index ↪ Signs := ⟨signs, signs_injective⟩
  have hd : Disjoint S (Finset.univ.map e) := by
    rw [Finset.disjoint_left]
    intro r hr hi
    obtain ⟨i, _, rfl⟩ := Finset.mem_map.mp hi
    exact outside i (h _ hr)
  refine ⟨S ∪ Finset.univ.map e, ?_, ?_⟩
  · rw [Finset.card_union_of_disjoint hd, Finset.card_map, Finset.card_univ, card, hS]
  intro r hr
  rcases Finset.mem_union.mp hr with u | u
  · exact .inl (h r u)
  obtain ⟨i, _, hi⟩ := Finset.mem_map.mp u
  exact .inr ⟨i, hi⟩

end TopologyByExample.Pilot.Supplement
