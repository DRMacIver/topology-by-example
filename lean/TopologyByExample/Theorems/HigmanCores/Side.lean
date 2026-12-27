/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HigmanCores.Carriers

/-!
# The retraction regions of the two wings

On one side, the inner region consists of the Higman order and the
adjacent circle. The larger region also contains the near torus and
the common torus. On this region, project from the common torus to the
near torus, from the latter to its first circle factor, and then to
the attaching loop in the Higman order.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.HigmanCores

open MapSearch Arc

/-- Data specifying a wing and the associated projection in the diagram. -/
structure Side where
  /-- The Higman part, including any new minima on this side. -/
  piece : ℕ
  /-- The four attaching vertices. -/
  loop : ℕ
  /-- The piece together with its adjacent circle. -/
  inner : ℕ
  /-- The domain of the projection. -/
  region : ℕ
  /-- The projection table, nine bits per vertex. -/
  table : ℕ
  /-- Target labels representing the inner region. -/
  nearTags : ℕ
  /-- Target labels representing the full region. -/
  farTags : ℕ

/-- The wing where a merger can occur. -/
def first : Side where
  piece := pack 256 [
    0x3fffffffffc000000000000000ffffffffffffffffffff, 0xc0fc10f00000000470]
  loop := pack 256 [
    0x0, 0xc00010000000000400]
  inner := pack 256 [
    0x300000000003fffffffffc000030000000000ffffffffffffffffffff, 0xc0fc10f00000000470]
  region := pack 256 [
    0xfffffff300000000003ffffffffffffff30000000000ffffffffffffffffffff, 0xccc0fcd0f33ffff3347f]
  table := pack 256 [
    0xc0d86832180b8582a14098482210078381a0c058281208038180a04018080200,
    0x381b8d86a34198c86230178b85a2c158a85228138984a241188842200f8783a1,
    0x279389a4c259289248239188a442190882401f8f87a3c1d8e872, 0x0,
    0xa15348542a150a9a4d269348542a150a9a4d2693400002153400000000000000,
    0xa952a853a994aa451a8942a04fa793a9c4da6932984ba592a9449a49229047a3,
    0x16ab459ac962b057ab95aac55a,
    0x28f4600000000000000000000000000000000000000000000000000000000,
    0xa351a8d46a3d1e8f47a351a8d468542a150a9a4d269348542a150a9a4d269340,
    0x6a3d1e8f47a351a8d46000028f460000215340042800000041a0b04a3d1e8f47,
    0xa3d18013400000000097cba5b2c000021534000021534a3d1e8f47a351a8d4,
    0xa3d180000a3d180000a3d1800000000000009fcfa7b3c9dce800]
  nearTags := 0x10034100000000400000000c300000c7
  farTags := 0x13334d33ffff337fffffffcc3ffffcc7

/-- The unmodified wing. -/
def second : Side where
  piece := pack 256 [
    0xffffffffff0000000000000000ffffffffff00000000000000000000, 0x33f002f000000000b80]
  loop := pack 256 [
    0x0, 0x3000020000000000800]
  inner := pack 256 [
    0xcffffffffff000000000000000cffffffffff00000000000000000000, 0x33f002f000000000b80]
  region := pack 256 [
    0xfffffffcffffffffffc0000000000ffffcffffffffff00000000000000000000, 0x3333f032f0ccffffccb8f]
  table := pack 256 [
    0x0, 0x0, 0xa5429948a2500000000000000000000000000000000000000000000000000000,
    0xe270379b8da6c359a8d26833998ca6431988c2602f978ba5c2d968b2582b958a,
    0x85cd6173585cd6173585cd6173585cd6173585cd400003b9d8ea74399c8, 0x0,
    0xb198ac461b0982c05faf97abc5dae972b885cd40000000000000000000000000,
    0x4d2000006fb79badc6db69b2d86bb59aad469b49a2d067b399acc65b2992c863,
    0x85cd6173585cd6173585cd61735a4d229348a4d229348a4d229348a4d229348a,
    0x8a4d229348a4d229348a4d20000085cd4000085802130883800000085cd61735,
    0x48000026a0099cca633000000000085cd4000085cd40000a4d229348a4d22934,
    0x29348000029348000029348000028b44a1d0a83400000000000000293]
  nearTags := 0xc8200000000800000003300000338
  farTags := 0xcccb2ccffffccbffffffff3c3ffff38

variable (i : Fin 40)

/-- An old point with the given original label. -/
def endpoint : base.Space := ⟨i.val, by rw [base_n]; omega⟩

theorem gate_endpoint : (gate i (endpoint i)).val = merged i := by
  have h : ∀ j : Fin 40, (keep j.val).testBit (j.val + 40) = false := by decide +kernel
  rw [gate, dite_eq_right]
  exact Bool.eq_false_iff.mp (h i)

theorem exists_old (x : ambient.Space) (h : 40 ≤ x.val) : ∃ y, old y = x := by
  have h' := x.lt
  rw [ambient_n] at h'
  refine ⟨⟨x.val - 40, by rw [base_n]; omega⟩, Code.Space.ext ?_⟩
  exact Nat.sub_add_cancel h

set_option exponentiation.threshold 338 in
-- Unfold the mask of the original 298 vertices.
theorem old_or_merged (x : Core i) : 40 ≤ x.val.val ∨ x.val = merged i := by
  have h : (keep i.val).testBit x.val.val = true := x.property
  unfold keep at h
  change ((1 <<< i.val) ||| diff (full 298 <<< 40) _).testBit x.val.val = true at h
  rw [Nat.testBit_lor, Bool.or_eq_true, Nat.one_shiftLeft, Nat.testBit_two_pow,
    decide_eq_true_eq, testBit_diff, Bool.and_eq_true, Nat.testBit_shiftLeft] at h
  rcases h with he | ⟨he, _⟩
  · exact Or.inr (Code.Space.ext he.symm)
  left
  rw [Bool.and_eq_true, decide_eq_true_eq] at he
  exact he.1

/-- Every point of a core comes from an original point of the same wing
if the new minimum is retained on that wing. -/
theorem lift_piece (s : Side) (ht : s = first ∨ s = second)
    (x : Core i) (hx : x.val ∈ carrier s.piece) :
    ∃ y, old y ∈ carrier s.piece ∧ gate i y = x := by
  rcases old_or_merged i x with h | h
  · obtain ⟨y, hy⟩ := exists_old x.val h
    refine ⟨y, hy.symm ▸ hx, Subtype.ext ?_⟩
    exact (gate_old i (hy.symm ▸ x.property)).trans hy
  rw [h] at hx
  refine ⟨endpoint i, ?_, Subtype.ext ((gate_endpoint i).trans h.symm)⟩
  rcases ht with rfl | rfl
  · have e : ∀ j : Fin 40, first.piece.testBit (j.val + 40) = true := by decide +kernel
    exact e i
  have e : ∀ j : Fin 40, second.piece.testBit j.val = false := by decide +kernel
  exact False.elim (Bool.eq_false_iff.mp (e i) hx)

end TopologyByExample.FinitePoset.HigmanCores
