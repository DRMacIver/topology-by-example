/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Category.Samples
public import TopologyByExample.Forcing.Cichon.Localization.Represented

/-!
# Operations on discrete variables

Countable-valued quantities can be paired, compared and substituted into
represented predicates. We also use existential tests whose index is a
proof, as in reading a dependent entry of a list.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u v w z

namespace TopologyByExample.Forcing.Point

open Filter

variable {B : Type u} [CompleteBooleanAlgebra B] {p q : Point B → Prop}
variable {α : Type v} {β : Type w} {γ : Type z}

namespace Represented

/-- The truth value of a represented predicate. -/
def value (h : Represented p) : B := h.choose

theorem rep (h : Represented p) : Rep h.value p := h.choose_spec

theorem eventually_congr (h : Represented p) (he : ∀ᶠ w in evaluations B, p w ↔ q w) :
    Represented q := ⟨_, h.rep.congr he⟩

theorem imp (h : Represented p) (k : Represented q) : Represented (fun w => p w → q w) :=
  (h.neg.disj k).congr fun _ => or_iff_not_imp_left.trans (by simp)

/-- A countable union, also when the indices are proofs. -/
theorem ex {ι : Sort v} [Countable ι] {P : ι → Point B → Prop} (h : ∀ i, Represented (P i)) :
    Represented (fun w => ∃ i, P i w) :=
  ⟨_, Rep.iSup fun i => (h i).rep⟩

end Represented

namespace Readable

variable {x : Point B → α} {y : Point B → β}

theorem eventually_congr (h : Readable x) {y : Point B → α}
    (he : ∀ᶠ w in evaluations B, x w = y w) : Readable y := by
  intro i
  refine (h i).eventually_congr ?_
  filter_upwards [he] with w hw using by rw [hw]

theorem map₂ [Countable α] [Countable β] (h : Readable x) (k : Readable y) (f : α → β → γ) :
    Readable (fun w => f (x w) (y w)) := h.bind _ fun i => k.map (f i)

theorem pair (h : Readable x) (k : Readable y) :
    Readable (fun w => (x w, y w)) := by
  rintro ⟨i, j⟩
  exact ((h i).conj (k j)).congr fun _ => by simp

theorem eq [Countable α] {y : Point B → α} (h : Readable x) (k : Readable y) :
    Represented (fun w => x w = y w) := Represented.along k _ fun i => h i

end Readable

end TopologyByExample.Forcing.Point
