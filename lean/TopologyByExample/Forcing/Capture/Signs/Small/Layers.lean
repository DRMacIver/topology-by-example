/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Small.RuleStamp

/-!
# Finite levels of the iterated power set

Only a bounded number of power set operations are needed to contain
the guide and its auxiliary data. Record the cost of forming pairs,
products and sets of functions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

universe u

open TransitiveModel PartitionForcing Capture.Trace

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S X B : ZFSet.{u}}

namespace Rule

variable {I : ℕ → ZFSet.{u}} {K x y a b c d : ZFSet.{u}} {n m : ℕ}

/-- A sequence of internal power sets over a transitive set. -/
structure Layers (V : Set ZFSet.{u}) [TransitiveModel V] (I : ℕ → ZFSet.{u}) : Prop where
  /-- The base is in the model. -/
  base : I 0 ∈ V
  /-- The base is transitive. -/
  transitive : (I 0).IsTransitive
  /-- The step is the internal power set. -/
  succ : ∀ n, I (n + 1) = powersetIn V (I n)

namespace Layers

variable (h : Layers V I)
include h

theorem mem (n : ℕ) : I n ∈ V := by
  induction n with
  | zero => exact h.base
  | succ n ih => rw [h.succ]; exact powersetIn_mem ih

theorem power (hx : x ∈ V) (hs : x ⊆ I n) : x ∈ I (n + 1) :=
  (h.succ n).symm ▸ (mem_powersetIn (h.mem n)).mpr ⟨hx, hs⟩

theorem closed (n : ℕ) : (I n).IsTransitive := by
  induction n with
  | zero => exact h.transitive
  | succ n ih =>
    intro y hy x hx
    rw [h.succ] at hy
    have h' := ((mem_powersetIn (h.mem n)).mp hy).2 hx
    exact h.power (trans (h.mem n) h') (ih _ h')

theorem raise (hx : x ∈ I n) (hle : n ≤ m) : x ∈ I m := by
  induction m, hle using Nat.le_induction with
  | base => exact hx
  | succ n _ ih => exact h.power (trans (h.mem n) ih) (h.closed n _ ih)

theorem unordered (hx : x ∈ I n) (hy : y ∈ I n) : ({x,y} : ZFSet.{u}) ∈ I (n + 1) := by
  refine h.power (insert_mem (trans (h.mem n) hx) (singleton_mem (trans (h.mem n) hy))) ?_
  intro a ha
  rcases ZFSet.mem_pair.mp ha with rfl | rfl
  · exact hx
  exact hy

theorem pair (hx : x ∈ I n) (hy : y ∈ I n) : ZFSet.pair x y ∈ I (n + 2) :=
  h.unordered (by simpa using h.unordered hx hx) (h.unordered hx hy)

theorem pack (ha : a ∈ I n) (hb : b ∈ I n) (hc : c ∈ I n) (hd : d ∈ I n) :
    CaptureFormula.pack a b c d ∈ I (n + 4) :=
  h.pair (h.pair ha hb) (h.pair hc hd)

theorem prod_sub (hx : x ∈ I n) (hy : y ∈ I n) (ha : a ∈ V) (hs : a ⊆ ZFSet.prod x y) :
    a ∈ I (n + 3) := by
  refine h.power ha fun p hp ↦ ?_
  obtain ⟨u, hu, v, hv, rfl⟩ := ZFSet.mem_prod.mp (hs hp)
  exact h.pair (h.closed n _ hx hu) (h.closed n _ hy hv)

theorem prod (hx : x ∈ I n) (hy : y ∈ I n) : ZFSet.prod x y ∈ I (n + 3) :=
  h.prod_sub hx hy (prod_mem (trans (h.mem n) hx) (trans (h.mem n) hy)) fun _ hv ↦ hv

end Layers

end Rule

end TopologyByExample.Forcing.CaptureSmall
