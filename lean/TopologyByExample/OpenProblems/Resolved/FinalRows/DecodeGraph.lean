/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.FinalRows.Hypothesis
public import TopologyByExample.Forcing.Principles.CantorTrees
public import TopologyByExample.OpenProblems.Resolved.FinalRows.Matrix

/-!
# Graphs of bit patterns and finite assignments

The same graph construction codes finite constraints on bits, countable
vertical patterns and finite assignments of tests to rows. A complete
matrix has an ordinary graph on triples of coordinates.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.FinalRows

open Set Function Filter TransitiveModel FarRelationRows CantorTree UniverseCode

namespace Decode

/-- The ambient universe in which the matrix principle is decoded. -/
abbrev V := (univ : Set ZFSet.{0})

/-- Coding of the row indices by members of the first uncountable ordinal. -/
abbrev rows : UniverseCode OmegaOne (aleph1In V) := UniverseCode.ord aleph1In_univ

variable {I : Type} {X Y : ZFSet.{0}} (c : UniverseCode I X)

theorem countable_range_mem {ι : Type} [Countable ι] {f : ι → ZFSet.{0}}
    (hf : ∀ i, f i ∈ Y) : ZFSet.range f ∈ cntSubsetsIn V Y := by
  refine (mem_cntSubsetsIn (mem_univ _)).mpr ⟨mem_univ _, ?_, isCountableIn_univ_iff.mpr ?_⟩
  · intro x hx
    obtain ⟨i, rfl⟩ := ZFSet.mem_range.mp hx
    exact hf i
  · have hle : ZFSet.card (ZFSet.range f) ≤ Cardinal.mk ι := by
      simpa using ZFSet.lift_card_range_le (f := f)
    exact hle.trans (Cardinal.mk_le_aleph0_iff.mpr inferInstance)

theorem countable_mem {S : Set I} (hS : S.Countable) :
    c.subsetCode S ∈ cntSubsetsIn V X :=
  (mem_cntSubsetsIn (mem_univ _)).mpr ⟨mem_univ _, c.subsetCode_subset S,
    c.countable_iff.mpr hS⟩

theorem decode_countable {Z : ZFSet.{0}} (hZ : Z ∈ cntSubsetsIn V X) :
    ∃ S : Set I, S.Countable ∧ c.subsetCode S = Z := by
  obtain ⟨-, sub, hc⟩ := (mem_cntSubsetsIn (mem_univ X)).mp hZ
  exact ⟨c.preim Z, c.countable_iff.mp (by rwa [c.subsetCode_preim sub]),
    c.subsetCode_preim sub⟩

/-- Code the graph on the specified subset of its domain. -/
def part (S : Set I) (f : I → ZFSet.{0}) :=
  ZFSet.range fun i : S ↦ ZFSet.pair (c.enc i) (f i)

theorem mem_part {S : Set I} {f : I → ZFSet.{0}} {a : ZFSet.{0}} :
    a ∈ part c S f ↔ ∃ i ∈ S, ZFSet.pair (c.enc i) (f i) = a := by
  rw [part, ZFSet.mem_range]
  exact ⟨fun ⟨i, h⟩ ↦ ⟨i, i.property, h⟩, fun ⟨i, hi, h⟩ ↦ ⟨⟨i, hi⟩, h⟩⟩

theorem part_func {S : Set I} {f : I → ZFSet.{0}} (hf : ∀ i, f i ∈ Y) :
    ZFSet.IsFunc (c.subsetCode S) Y (part c S f) := by
  refine ⟨fun a ha ↦ ?_, fun x hx ↦ ?_⟩
  · obtain ⟨i, hi, rfl⟩ := (mem_part c).mp ha
    exact ZFSet.pair_mem_prod.mpr ⟨c.enc_mem.mpr hi, hf i⟩
  · obtain ⟨i, hi, rfl⟩ := c.mem_subsetCode.mp hx
    refine ⟨f i, (mem_part c).mpr ⟨i, hi, rfl⟩, fun y hy ↦ ?_⟩
    obtain ⟨j, -, he⟩ := (mem_part c).mp hy
    obtain ⟨h, rfl⟩ := ZFSet.pair_inj.mp he
    exact congrArg f (c.inj h)

theorem part_mem {S : Set I} {f : I → ZFSet.{0}} (hs : S.Finite) (hf : ∀ i, f i ∈ Y) :
    part c S f ∈ finPartialFunsIn V X Y := by
  have h := part_func c (S := S) hf
  refine (mem_finPartialFunsIn (mem_univ _) (mem_univ _)).mpr
    ⟨mem_univ _, ?_, isFunction_of_isFunc h, ?_⟩
  · intro a ha
    obtain ⟨i, -, rfl⟩ := (mem_part c).mp ha
    exact ZFSet.pair_mem_prod.mpr ⟨c.mem i, hf i⟩
  · rw [dom_eq_of_isFunc h]
    exact isFiniteIn_of_finite (mem_univ _)
      ((hs.image c.enc).subset fun _ h ↦ c.mem_subsetCode.mp h)

/-- The complete graph of a single row. -/
def point (x : I → ℕ → Bool) := (c.pairs nat).graph alphabet (uncurry x)

/-- The cylinder determined by a finite graph of bits. -/
def box (s : ZFSet.{0}) : Set (I → ℕ → Bool) := {x | s ⊆ point c x}

theorem point_mem {p : I × ℕ} {b : Bool} {x : I → ℕ → Bool} :
    ZFSet.pair ((c.pairs nat).enc p) (alphabet.enc b) ∈ point c x ↔ x p.1 p.2 = b :=
  (c.pairs nat).pair_mem_graph alphabet

/-- Codes for homogeneous rows of a binary matrix. -/
def matrix (x : OmegaOne → I → ℕ → Bool) :=
  (rows.pairs (c.pairs nat)).graph alphabet fun p ↦ x p.1 p.2.1 p.2.2

theorem entry {i : OmegaOne} {p : I × ℕ} {b : Bool} {x : OmegaOne → I → ℕ → Bool} :
    ZFSet.pair (ZFSet.pair (rows.enc i) ((c.pairs nat).enc p)) (alphabet.enc b) ∈
      matrix c x ↔ x i p.1 p.2 = b :=
  (rows.pairs (c.pairs nat)).pair_mem_graph alphabet (a := (i, p))

theorem contains {x : OmegaOne → I → ℕ → Bool} {s : ZFSet.{0}}
    (hs : s ∈ patterns V (ZFSet.prod X ZFSet.omega)) {i : OmegaOne}
    (h : Contains (matrix c x) (rows.enc i) s) : x i ∈ box c s := by
  intro a ha
  have sub := ((mem_patterns (mem_univ _)).mp hs).2.1
  obtain ⟨y, hy, b, hb, rfl⟩ := ZFSet.mem_prod.mp (sub ha)
  obtain ⟨p, rfl⟩ := ((c.pairs nat).mem_iff _).mp hy
  obtain ⟨v, rfl⟩ := (alphabet.mem_iff _).mp hb
  apply (point_mem c).mpr
  apply (entry c).mp
  simpa only [fst_pair, snd_pair] using h _ ha

end Decode

end TopologyByExample.Forcing.FinalRows
