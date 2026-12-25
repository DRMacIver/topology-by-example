/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.System.Strict

/-!
# Running finite chains in a forcing diagram

A path can be followed in either direction. Starting with any
generic at the first vertex, successive quotients preserve its filter.
Starting with the ambient generic, the restrictions give a history
through the very same intermediate models.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing

universe u

universe v

namespace ForcingDiagram

variable {I : Type v} [Preorder I] {M : CTM.{u}} {D : ForcingDiagram M I}

/-- A chain with specified endpoints and number of strict comparisons. -/
inductive Route : I → I → ℕ → Type v where
  /-- Stop at this vertex. -/
  | stop (i : I) : Route i i 0
  /-- Move to a strictly higher vertex before following the tail. -/
  | more {i j k : I} {n : ℕ} (e : i < j) (tail : Route j k n) : Route i k (n + 1)

namespace Route

variable {i j : I} {n : ℕ} {G : Set ZFSet.{u}}

/-- Continue from the caller's filter, using it to form the quotient at the next step. -/
def resume (r : Route i j n) (h : D.Strict) :
    ∀ {H}, ∀ hh : IsGeneric (D.obj i) H, CTM.Recipe (D.Reachable j) n (M.extend _ hh) := by
  induction r with
  | stop i => exact fun {H} hh => .done ⟨H, hh, rfl⟩
  | more e _ ih =>
    intro H hh
    refine .step ((D.map e.le).quotient hh) (fun _ hk => (h.quotient e hh _ hk).1) ?_
    intro K hk
    rw [(D.map e.le).extend_generic_of_quotient hh hk]
    exact ih ((D.map e.le).generic_of_quotient hh hk)

/-- Begin at the ground, force at the first vertex and follow the chain. -/
def recipe (r : Route i j n) (h : D.Strict) : CTM.Recipe (D.Reachable j) (n + 1) M :=
  .step (D.obj i) (fun _ hh => (h.start i _ hh).1) fun _ hh => r.resume h hh

/-- Factor a particular run through the chain. -/
def history (r : Route i j n) (hg : IsGeneric D.full G) :
    CTM.History (D.model hg i) (D.model hg j) := by
  induction r with
  | stop i => exact .nil _
  | more e _ ih => exact .cons (D.step hg e.le) ih

theorem length_history (r : Route i j n) (hg : IsGeneric D.full G) :
    (r.history hg).length = n := by
  induction r with
  | stop => rfl
  | more _ _ ih => exact congrArg Nat.succ ih

end Route

end ForcingDiagram

end TopologyByExample.Forcing
