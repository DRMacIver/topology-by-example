/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.InjectiveGroup.EventGroup

/-!
# Flipping specified stream bits

Any simultaneous family of flips preserves averages of functions depending
on finite prefixes. The flips compose by symmetric difference.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Filter Set Topology

namespace TopologyByExample.InjectiveGroup

/-- Flip the bit of a seed conditionally. -/
def changeBit (b : Bool) (s : Seed) := if b then flipBit s else s

theorem changeBit_add (a b : Bool) (s : Seed) :
    changeBit (a ^^ b) s = changeBit b (changeBit a s) := by
  cases a <;> cases b <;> simp [changeBit, flipBit_flipBit]

/-- Flip the indicated stream bits. -/
def twist (b : ℕ → Bool) (v : Stream) : Stream := fun i ↦ changeBit (b i) (v i)

theorem twist_add (a b : ℕ → Bool) (v : Stream) :
    twist (fun i ↦ a i ^^ b i) v = twist b (twist a v) :=
  funext fun i ↦ changeBit_add (a i) (b i) (v i)

theorem twist_push (b : ℕ → Bool) (s : Seed) (v : Stream) :
    twist b (push s v) =
      push (changeBit (b 0) s) (twist (fun i ↦ b (i + 1)) v) := by
  funext i
  cases i <;> rfl

theorem Prefix.twisted {α : Type*} {n : ℕ} {f : Stream → α} (hf : Prefix n f)
    (b : ℕ → Bool) : Prefix n (fun v ↦ f (twist b v)) :=
  fun _ _ h ↦ hf _ _ fun i hi ↦ congrArg (changeBit (b i)) (h i hi)

theorem avg_twist {n : ℕ} {f : Stream → ℝ} (hf : Prefix n f) (b : ℕ → Bool) :
    avg (fun v ↦ f (twist b v)) = avg f := by
  induction n generalizing b f with
  | zero =>
    rw [hf.zero default]
  | succ n ih =>
    rw [avg_push (hf.twisted b), avg_push hf]
    have he (s : Seed) : avg (fun v ↦ f (twist b (push s v))) =
        avg (fun v ↦ f (push (changeBit (b 0) s) v)) := by
      simp only [twist_push]
      exact ih (hf.tail _) _
    simp_rw [he]
    cases h : b 0
    · rfl
    · exact seed_flip (fun s ↦ avg (fun v ↦ f (push s v)))

end TopologyByExample.InjectiveGroup
