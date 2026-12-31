/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Homeomorph.Lemmas
public import Mathlib.Topology.Constructions
import Mathlib.Topology.Clopen
import Mathlib.Topology.Piecewise

/-!
# A prefix replacement on Cantor space

Code the cylinders beginning 1, 01, 00 by 11, 10, 0 respectively.
The resulting homeomorphism maps the first cylinder into a strict
subset of itself and fixes the all-zero sequence.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.Independence

namespace CantorPrefix

/-- Sequences of bits, with the product topology. -/
abbrev Bits := ℕ → Bool

/-- A first bit together with the remaining sequence. -/
abbrev Pair := Bool × Bits

/-- Prepend a bit. -/
def push (b : Bool) (t : Bits) : Bits
  | 0 => b
  | n + 1 => t n

/-- Remove the first bit. -/
def pop (t : Bits) : Bits := fun n ↦ t (n + 1)

@[simp] theorem first_push (b : Bool) (t : Bits) : push b t 0 = b := rfl

@[simp] theorem pop_push (b : Bool) (t : Bits) : pop (push b t) = t := rfl

theorem push_pop {b : Bool} {t : Bits} (h : t 0 = b) : push b (pop t) = t := by
  funext n
  cases n with
  | zero => exact h.symm
  | succ n => rfl

theorem continuous_push {X : Type*} [TopologicalSpace X] {b : X → Bool} {t : X → Bits}
    (hb : Continuous b) (ht : Continuous t) : Continuous fun x ↦ push (b x) (t x) :=
  continuous_pi fun
    | 0 => hb
    | n + 1 => (continuous_apply n).comp ht

theorem continuous_pop : Continuous pop :=
  continuous_pi fun n ↦ continuous_apply (n + 1)

/-- Separate the first bit from the rest. -/
def splitBits : Bits ≃ₜ Pair where
  toFun t := (t 0, pop t)
  invFun p := push p.1 p.2
  left_inv _ := push_pop rfl
  right_inv _ := rfl
  continuous_toFun := (continuous_apply 0).prodMk continuous_pop
  continuous_invFun := continuous_push continuous_fst continuous_snd

/-- The forward prefix replacement. -/
def forward (p : Pair) : Pair :=
  if p.1 then (true, push true p.2)
  else if p.2 0 then (true, push false (pop p.2))
  else (false, pop p.2)

/-- The inverse prefix replacement. -/
def backward (p : Pair) : Pair :=
  if p.1 then
    if p.2 0 then (true, pop p.2) else (false, push true (pop p.2))
  else (false, push false p.2)

theorem continuous_choice {a : Pair → Bool} {f g : Pair → Pair}
    (ha : Continuous a) (hf : Continuous f) (hg : Continuous g) :
    Continuous fun x ↦ if a x then f x else g x := by
  have hc : IsClopen {x | a x = true} := (isClopen_discrete ({true} : Set Bool)).preimage ha
  exact Continuous.if (by rw [hc.frontier_eq]; simp) hf hg

/-- A Cantor homeomorphism compressing the cylinder with first bit true. -/
def prefixChange : Pair ≃ₜ Pair where
  toFun := forward
  invFun := backward
  left_inv := by
    rintro ⟨b, t⟩
    cases b <;> cases ht : t 0 <;> simp [forward, backward, ht, push_pop ht]
  right_inv := by
    rintro ⟨b, t⟩
    cases b <;> cases ht : t 0 <;> simp [forward, backward, ht, push_pop ht]
  continuous_toFun := continuous_choice continuous_fst
    (continuous_const.prodMk (continuous_push continuous_const continuous_snd))
    (continuous_choice ((continuous_apply 0).comp continuous_snd)
      (continuous_const.prodMk
        (continuous_push continuous_const (continuous_pop.comp continuous_snd)))
      (continuous_const.prodMk (continuous_pop.comp continuous_snd)))
  continuous_invFun := continuous_choice continuous_fst
    (continuous_choice ((continuous_apply 0).comp continuous_snd)
      (continuous_const.prodMk (continuous_pop.comp continuous_snd))
      (continuous_const.prodMk
        (continuous_push continuous_const (continuous_pop.comp continuous_snd))))
    (continuous_const.prodMk (continuous_push continuous_const continuous_snd))

end CantorPrefix

end TopologyByExample.Independence
