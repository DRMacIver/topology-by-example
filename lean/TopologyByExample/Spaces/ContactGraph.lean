/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Spaces.IncidenceExamples

/-!
# A graph with an action of an incidence group

Attach a private leaf to each point of a point-block incidence graph.
The optional apex, indexed by a subsingleton type, is adjacent to every vertex.
The leaves distinguish points from blocks even if the incidence graph admits dualities.

This file was written by Codex (OpenAI GPT-6.3 Astra) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set

namespace TopologyByExample.Spaces.ContactGraph

open Incidence (Model)

/-- The four kinds of vertices. Use Empty or Unit for the apex index. -/
inductive V (M : Model) (A : Type) where
  | pt (x : M.G)
  | block (i : M.G)
  | leaf (x : M.G)
  | apex (a : A)

open V

variable {M : Model} {A : Type}

/-- The contact relation includes the diagonal. -/
def Touch : V M A → V M A → Prop
  | apex _, _ | _, apex _ => True
  | pt x, pt y | block x, block y | leaf x, leaf y => x = y
  | pt x, block i | block i, pt x => i⁻¹ * x ∈ M.S
  | pt x, leaf y | leaf y, pt x => x = y
  | _, _ => False

/-- Left translation acts on all three ordinary layers. -/
def shift (g : M.G) : V M A → V M A
  | pt x => pt (g * x)
  | block x => block (g * x)
  | leaf x => leaf (g * x)
  | apex a => apex a

@[simp] theorem shift_one (x : V M A) : shift 1 x = x := by cases x <;> simp [shift]

theorem shift_mul (g h : M.G) (x : V M A) : shift (g * h) x = shift g (shift h x) := by
  cases x <;> simp [shift, mul_assoc]

theorem symm {x y : V M A} (h : Touch x y) : Touch y x := by
  cases x <;> cases y <;> simp_all [Touch, eq_comm]

theorem touch_shift (g : M.G) (x y : V M A) :
    Touch (shift g x) (shift g y) ↔ Touch x y := by
  cases x <;> cases y <;> simp [Touch, shift, mul_assoc]

/-- A state is a nonempty set of colours avoiding the two opposite colours together. -/
def Legal (s : Set (Fin 4)) : Prop := s.Nonempty ∧ ¬ (0 ∈ s ∧ 2 ∈ s)

/-- The local constraints on a colouring. The fourth colour marks the point at the
identity among point vertices. Leaves have no such restriction. -/
structure Valid (c : V M A → Set (Fin 4)) : Prop where
  legal : ∀ x, Legal (c x)
  compatible : ∀ x y, Touch x y → 0 ∈ c x → 2 ∉ c y
  marker : ∀ g, 3 ∈ c (.pt g) ↔ g = 1
  root : c (.pt 1) = {3}
  apex : ∀ a, c (.apex a) = {1}

/-- Finite shift tests will generate the topology. The leaf orbit realizes all finite
patterns, and the two separation requirements recover exactly the contact relation. -/
structure Paint (M : Model) (A : Type) where
  /-- The nonempty set of colours carried by each vertex. -/
  c : V M A → Set (Fin 4)
  valid : Valid c
  sep : ∀ x y, x ≠ y → ∃ g : M.G, Disjoint (c (shift g x)) (c (shift g y))
  apart : ∀ x y, ¬Touch x y → ∃ g : M.G, c (shift g x) = {0} ∧ c (shift g y) = {2}
  rich : ∀ (T : Set M.G), T.Finite → ∀ d : M.G → Set (Fin 4),
    (∀ t ∈ T, Legal (d t)) → ∃ b : M.G, ∀ t ∈ T, c (.leaf (t * b)) = d t

end TopologyByExample.Spaces.ContactGraph
