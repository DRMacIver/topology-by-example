/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.CohenOrder
public import TopologyByExample.Forcing.Logic.Symmetries

/-!
# The finite support filter on Cohen forcing

All permutations of the columns are allowed. The pointwise
stabilizers of initial segments suffice since every finite
support lies in an initial segment. Conjugation needs a bound
on the image of the segment, not invariance of the segment.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u v

namespace TopologyByExample.Forcing

open ZFFormula

namespace BinaryCohen

/-- A permutation of the columns. -/
structure Permutation where
  /-- Forward action. -/
  send : Nat → Nat
  /-- Inverse action. -/
  back : Nat → Nat
  /-- Left inverse. -/
  left : ∀ i, back (send i) = i
  /-- Right inverse. -/
  right : ∀ i, send (back i) = i

namespace Permutation

variable (σ τ : Permutation)

/-- Identity on columns. -/
def one : Permutation := ⟨id, id, fun _ => rfl, fun _ => rfl⟩

/-- Reversing a permutation. -/
def inv : Permutation := ⟨σ.back, σ.send, σ.right, σ.left⟩

/-- First apply τ, then σ. -/
def comp : Permutation where
  send i := σ.send (τ.send i)
  back i := τ.back (σ.back i)
  left i := by rw [σ.left, τ.left]
  right i := by rw [τ.right, σ.right]

theorem bounded (n : Nat) : ∃ m, ∀ i < n, σ.send i < m := by
  induction n with
  | zero => exact ⟨0, by omega⟩
  | succ n ih =>
    obtain ⟨m, hm⟩ := ih
    refine ⟨max m (σ.send n + 1), fun i hi => ?_⟩
    by_cases h : i = n
    · subst i
      omega
    have := hm i (by omega)
    omega

/-- Permute the columns, leaving the bit indices unchanged. -/
def act (p : Condition) : Condition where
  bit i k := p.bit (σ.back i) k
  finite := by
    obtain ⟨b, hb⟩ := p.finite
    obtain ⟨m, hm⟩ := σ.bounded b
    refine ⟨max b m, fun i k h => hb _ _ ?_⟩
    by_cases e : σ.back i < b
    · have he := hm _ e
      rw [σ.right] at he
      omega
    omega

theorem at_send (p : Condition) (i k : Nat) : (σ.act p).bit (σ.send i) k = p.bit i k := by
  change p.bit (σ.back (σ.send i)) k = _
  rw [σ.left]

/-- The resulting automorphism of the forcing order. -/
def aut : order.Aut where
  act := σ.act
  back := σ.inv.act
  left p := Condition.ext fun i k => σ.at_send p i k
  right p := Condition.ext fun i k => σ.inv.at_send p i k
  le q p := by
    constructor
    · intro h i k b e
      have := h (σ.send i) k b
      rw [at_send, at_send] at this
      exact this e
    exact fun h i k b e => h _ _ _ e

theorem one_aut : one.aut = ForcingOrder.Aut.identity order :=
  ForcingOrder.Aut.ext fun _ => rfl

theorem inv_aut : σ.inv.aut = σ.aut.inv := ForcingOrder.Aut.ext fun _ => rfl

theorem comp_aut : (σ.comp τ).aut = σ.aut.comp τ.aut := ForcingOrder.Aut.ext fun _ => rfl

/-- Pointwise stabilization of the first n columns. -/
def Fixes (n : Nat) : Prop := ∀ i < n, σ.send i = i

end Permutation

/-- The basic Cohen symmetric system. -/
def system : order.Symmetries where
  group g := ∃ σ : Permutation, σ.aut = g
  one := ⟨_, Permutation.one_aut⟩
  inverse := by
    rintro _ ⟨σ, rfl⟩
    exact ⟨_, σ.inv_aut⟩
  product := by
    rintro _ _ ⟨σ, rfl⟩ ⟨τ, rfl⟩
    exact ⟨_, σ.comp_aut τ⟩
  large U := ∃ n, ∀ σ : Permutation, σ.Fixes n → U σ.aut
  full := ⟨0, fun σ _ => ⟨σ, rfl⟩⟩
  proper := by
    rintro U ⟨n, h⟩
    rw [← Permutation.one_aut]
    exact h _ (fun _ _ => rfl)
  upward := by
    rintro _ _ ⟨n, h⟩ e
    exact ⟨n, fun σ k => e _ ⟨σ, rfl⟩ (h σ k)⟩
  inter := by
    rintro _ _ ⟨n, h⟩ ⟨m, k⟩
    exact ⟨max n m, fun σ hs =>
      ⟨h σ (fun i hi => hs i (by omega)), k σ (fun i hi => hs i (by omega))⟩⟩
  normal := by
    rintro _ U ⟨σ, rfl⟩ ⟨n, h⟩
    obtain ⟨m, hm⟩ := σ.bounded n
    refine ⟨m, fun τ hτ => ?_⟩
    change U (σ.aut.inv.comp (τ.aut.comp σ.aut))
    rw [← σ.inv_aut, ← τ.comp_aut, ← Permutation.comp_aut]
    apply h
    intro i hi
    change σ.back (τ.send (σ.send i)) = i
    rw [hτ _ (hm _ hi), σ.left]

theorem Permutation.admitted (σ : Permutation) : system.group σ.aut :=
  ⟨σ, rfl⟩

end BinaryCohen

end TopologyByExample.Forcing
