/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HigmanCores.Side
public import TopologyByExample.Theorems.HigmanCores.Targets

/-!
# Order properties of the two retractions

Check that on the region associated to either wing the indicated
projection is monotone, fixes the wing, and takes its complement into
the attaching loop. On the inner region each point lies below its
projection. The attaching loop is common to all the cores.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.HigmanCores

open MapSearch

namespace Side

/-- The indicated side of the diagram. -/
def Present (s : Side) : Prop := s = first ∨ s = second

/-- The specified value of the projection. -/
def target (s : Side) (x : ℕ) : ℕ := blk 9 s.table x

private def checkVertex (s : Side) (x : ℕ) : Bool :=
  Nat.blt (s.target x) ambient.n &&
    (!MapSearch.bit s.loop x ||
      (MapSearch.bit s.piece x && Nat.ble 40 x && natAll (fun i ↦ MapSearch.bit (keep i) x) 40)) &&
    (!MapSearch.bit s.piece x || Nat.beq (s.target x) x) &&
    (!MapSearch.bit s.region x || MapSearch.bit s.piece x || MapSearch.bit s.loop (s.target x)) &&
    (!MapSearch.bit s.inner x || MapSearch.bit (ambient.row (s.target x)) x)

private def checkPair (s : Side) (x y : ℕ) : Bool :=
  !MapSearch.bit s.region x || !MapSearch.bit s.region y ||
    MapSearch.bit (ambient.row (s.target y)) (s.target x)

variable {s : Side} (hs : s.Present)

include hs in
theorem spec (x : ambient.Space) :
    s.target x.val < ambient.n ∧
    (x ∈ carrier s.loop → x ∈ carrier s.piece ∧ 40 ≤ x.val ∧
      ∀ i : Fin 40, x ∈ carrier (keep i.val)) ∧
    (x ∈ carrier s.piece → s.target x.val = x.val) ∧
    (x ∈ carrier s.region → x ∉ carrier s.piece → s.loop.testBit (s.target x.val) = true) ∧
    (x ∈ carrier s.inner → (ambient.row (s.target x.val)).testBit x.val = true) := by
  have h : natAll (checkVertex s) ambient.n = true := by
    rcases hs with rfl | rfl <;> decide +kernel
  have t := natAll_sound h x.val x.lt
  simp only [checkVertex, MapSearch.bit_eq, Bool.and_eq_true, Bool.or_eq_true, Bool.not_eq_true',
    Nat.blt_eq, Nat.ble_eq, Nat.beq_eq] at t
  obtain ⟨⟨⟨⟨h₀, h₁⟩, h₂⟩, h₃⟩, h₄⟩ := t
  refine ⟨h₀, fun h ↦ ?_, fun h ↦ ?_, fun h h' ↦ ?_, fun h ↦ ?_⟩
  · obtain ⟨⟨ha, hb⟩, hc⟩ := h₁.resolve_left (fun he ↦ Bool.eq_false_iff.mp he h)
    exact ⟨ha, hb, fun i ↦ natAll_sound hc i.val i.isLt⟩
  · exact h₂.resolve_left (fun he ↦ Bool.eq_false_iff.mp he h)
  · exact h₃.resolve_left fun he ↦ he.elim (fun he ↦ Bool.eq_false_iff.mp he h) h'
  exact h₄.resolve_left (fun he ↦ Bool.eq_false_iff.mp he h)

/-- The retraction, extended by any value on the rest of the diagram. -/
def proj (hs : s.Present) (x : ambient.Space) : ambient.Space :=
  ⟨s.target x.val, (spec hs x).1⟩

include hs

theorem loop_properties {x : ambient.Space} (h : x ∈ carrier s.loop) :
    x ∈ carrier s.piece ∧ 40 ≤ x.val ∧ ∀ i : Fin 40, x ∈ carrier (keep i.val) :=
  (spec hs x).2.1 h

theorem proj_eq {x : ambient.Space} (h : x ∈ carrier s.piece) : proj hs x = x :=
  Code.Space.ext ((spec hs x).2.2.1 h)

theorem proj_into {x : ambient.Space} (h : x ∈ carrier s.region)
    (h' : x ∉ carrier s.piece) : proj hs x ∈ carrier s.loop :=
  (spec hs x).2.2.2.1 h h'

theorem le_proj {x : ambient.Space} (h : x ∈ carrier s.inner) : x ≤ proj hs x :=
  Code.le_iff_testBit.mpr ((spec hs x).2.2.2.2 h)

set_option maxRecDepth 6000 in
-- Check monotonicity on the comparable pairs in each region.
theorem proj_mono : MonotoneOn (proj hs) (carrier s.region) := by
  have h : onPairs (checkPair s) = true := by
    rcases hs with rfl | rfl <;> decide +kernel
  intro x hx y hy hxy
  have t := onPairs_sound h hxy
  change s.region.testBit x.val = true at hx
  change s.region.testBit y.val = true at hy
  simp only [checkPair, MapSearch.bit_eq, hx, hy, Bool.not_true, Bool.false_or] at t
  exact Code.le_iff_testBit.mpr t

end Side

end TopologyByExample.FinitePoset.HigmanCores
