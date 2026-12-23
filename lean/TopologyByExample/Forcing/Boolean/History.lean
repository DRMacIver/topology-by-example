/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Extension
public import TopologyByExample.Forcing.Boolean.Canonical

/-!
# Forcing steps and finite histories

A step retains its ground, poset and generic, with the endpoint as a separate
index. We can therefore replace a step by its Boolean presentation without
transporting the rest of a history through the definition of an extension.

A finite history can change the ground at each stage. It makes no assertion that
its choices of subsequent forcings are represented by names in the first
ground. A fixed-ground iteration requires that additional information.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing

universe u

namespace CTM

/-- Evidence for one particular extension, including the original generic. -/
structure Step (M N : CTM.{u}) where
  /-- The forcing in the ground. -/
  poset : ForcingPoset M.carrier
  /-- The actual filter used in this step. -/
  filter : Set ZFSet.{u}
  /-- The filter meets every dense set in the ground. -/
  generic : IsGeneric poset filter
  /-- Which endpoint this step presents. -/
  endpoint : M.extend poset generic = N

variable {M N K L : CTM.{u}}

namespace Step

/-- A step from a forcing and a generic. -/
def ofGeneric (M : CTM.{u}) (P : ForcingPoset M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric P G) : Step M (M.extend P hG) :=
  ⟨P, G, hG, rfl⟩

/-- Change a presentation without changing either endpoint. -/
def push (s : Step M N) {Q : ForcingPoset M.carrier}
    {i : CompleteEmbedding s.poset Q} (hi : i.Dense) : Step M N :=
  ⟨Q, i.push s.filter, hi.push_isGeneric s.generic, (hi.extend_push s.generic).trans s.endpoint⟩

/-- Use the internal positive cone of the canonical completion. -/
def boolean (s : Step M N) : Step M N := s.push s.poset.booleanEmbedding_dense

/-- No information about the original generic is lost. -/
theorem preimage_boolean (s : Step M N) :
    s.poset.booleanEmbedding.preimage s.boolean.filter = s.filter :=
  s.poset.booleanEmbedding_dense.preimage_push s.generic

theorem subset (s : Step M N) : M.carrier ⊆ N.carrier := by
  rw [← s.endpoint]
  exact subset_genericExtension s.poset s.generic.one_mem

end Step

/-- A composable list of witnessed steps with specified endpoints. -/
inductive History : CTM.{u} → CTM.{u} → Type (u + 1) where
  /-- Empty history at the chosen ground. -/
  | nil (M : CTM.{u}) : History M M
  /-- Record a stage and keep the subsequent history. -/
  | cons {M N K : CTM.{u}} (s : Step M N) (tail : History N K) : History M K

namespace History

/-- Concatenate two histories sharing their middle model. -/
def append {M N : CTM.{u}} : History M N → History N K → History M K
  | .nil _, t => t
  | .cons s rest, t => .cons s (rest.append t)

/-- Number of steps, including possibly trivial ones. -/
def length {M N : CTM.{u}} : History M N → ℕ
  | .nil _ => 0
  | .cons _ t => t.length + 1

/-- Use the canonical Boolean completion at every step. -/
def boolean {M N : CTM.{u}} : History M N → History M N
  | .nil _ => .nil _
  | .cons s t => .cons s.boolean t.boolean

@[simp]
theorem append_nil (t : History M N) : t.append (.nil N) = t := by
  induction t <;> simp [append, *]

theorem append_assoc (s : History M N) (t : History N K) (u : History K L) :
    (s.append t).append u = s.append (t.append u) := by
  induction s <;> simp [append, *]

theorem boolean_append (s : History M N) (t : History N K) :
    (s.append t).boolean = s.boolean.append t.boolean := by
  induction s <;> simp [boolean, append, *]

@[simp]
theorem length_boolean (t : History M N) : t.boolean.length = t.length := by
  induction t <;> simp [boolean, length, *]

theorem subset (t : History M N) : M.carrier ⊆ N.carrier := by
  induction t with
  | nil => exact Set.Subset.rfl
  | cons s _ ih => exact s.subset.trans ih

end History

end CTM

end TopologyByExample.Forcing
