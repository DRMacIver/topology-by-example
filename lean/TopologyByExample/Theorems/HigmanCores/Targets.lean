/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HigmanCores.Domains

/-!
# Comparison and incomparability in the projected diagram

Every ambient comparison projects to each of the two comparison
tables, with the appropriate orientation. The two tables can therefore be used
for domain restrictions without losing any monotone map.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.HigmanCores

open MapSearch Arc

/-- Check a relation only on ordered pairs that are comparable
in the specified direction in the ambient order. -/
def onPairs (p : ℕ → ℕ → Bool) : Bool :=
  natAll (fun y ↦ natAll (fun x ↦ !MapSearch.bit (ambient.row y) x || p x y) ambient.n) ambient.n

theorem onPairs_sound {p : ℕ → ℕ → Bool} (hp : onPairs p = true)
    {x y : ambient.Space} (h : x ≤ y) : p x.val y.val = true := by
  have t := natAll_sound (natAll_sound hp y.val y.lt) x.val x.lt
  rw [MapSearch.bit_eq, Code.le_iff_testBit.mp h, Bool.not_true, Bool.false_or] at t
  exact t

theorem tag_lt (x : ambient.Space) : tag x < 125 := by
  have h : natAll (fun i ↦ Nat.blt (blk 7 labels i) 125) ambient.n = true := by
    decide +kernel
  exact Nat.blt_eq.mp (natAll_sound h x.val x.lt)

private def pairOK (x y : ℕ) : Bool :=
  MapSearch.bit (blk 127 lower (blk 7 labels y)) (blk 7 labels x) &&
    MapSearch.bit (blk 127 upper (blk 7 labels x)) (blk 7 labels y)

set_option maxRecDepth 6000 in
-- Verify the projected relation on the 338-point diagram.
private theorem pairs : onPairs pairOK = true := by decide +kernel

theorem project_valid {g : base.Space → ambient.Space} (hg : Monotone g) :
    diagram.Valid (assign (tag ∘ g)) := by
  apply valid (fun x ↦ tag_lt (g x))
  intro x y h
  have e := onPairs_sound pairs (hg h)
  rw [pairOK, Bool.and_eq_true, MapSearch.bit_eq, MapSearch.bit_eq] at e
  exact e

end TopologyByExample.FinitePoset.HigmanCores
