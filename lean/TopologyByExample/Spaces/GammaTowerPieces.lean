/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.GammaTowerChain
public import TopologyByExample.Spaces.CompactTraceOrdinary

/-!
# Ordinal intervals and the corresponding differences of traces

Use the usual compact ordinal patches. The second parameter cuts away
an initial segment if and only if it is smaller than the apex.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.GammaTowers.Chain

open Set Topology CompactTraces OrdinalPatches OrdinalPatches.System

/-- A compact open interval of countable ordinals. -/
def interval (p : OmegaOne × OmegaOne) : Set OmegaOne :=
  {x | x ≤ p.1 ∧ (p.2 < p.1 → p.2 < x)}

theorem interval_diag (a : OmegaOne) : interval (a, a) = Iic a := by
  ext x
  simp [interval]

theorem apex (p : OmegaOne × OmegaOne) : p.1 ∈ interval p :=
  ⟨le_rfl, id⟩

theorem between {p : OmegaOne × OmegaOne} {x y : OmegaOne}
    (hx : x ∈ interval p) (h : x ≤ y) (hy : y ≤ p.1) : y ∈ interval p :=
  ⟨hy, fun hl ↦ (hx.2 hl).trans_le h⟩

theorem piece_test (p : OmegaOne × OmegaOne) (x : OmegaOne) :
    usual.point x ∈ usual.piece p ↔ x ∈ interval p := by
  have hpatch : usual.patch p.1 = Iic p.1 := by
    simp [usual, isolate]
  rw [piece, hpatch, usual.point.injective.mem_set_image]
  by_cases h : p.2 < p.1 <;> simp [cut, h, interval]

theorem piece_image (p : OmegaOne × OmegaOne) :
    usual.piece p = usual.point '' interval p := by
  ext y
  obtain ⟨x, rfl⟩ := usual.point.surjective y
  rw [piece_test, usual.point.injective.mem_set_image]

theorem apex_unique {p q : OmegaOne × OmegaOne} (h : usual.piece p = usual.piece q) :
    p.1 = q.1 := by
  have he (x : OmegaOne) : x ∈ interval p ↔ x ∈ interval q := by
    rw [← piece_test, ← piece_test, h]
  exact le_antisymm ((he _).mp (apex p)).1 ((he _).mpr (apex q)).1

variable (C : Chain)

/-- Integer trace for an interval. -/
def label (p : OmegaOne × OmegaOne) : Set ℕ :=
  {n | n ∈ C.part p.1 ∧ (p.2 < p.1 → n ∉ C.part p.2)}

theorem label_diag (a : OmegaOne) : C.label (a, a) = C.part a := by
  ext n
  simp [label]

theorem label_lt {a b : OmegaOne} (h : b < a) : C.label (a, b) = C.part a \ C.part b := by
  ext n
  simp [label, h]

theorem label_infinite (p : OmegaOne × OmegaOne) : (C.label p).Infinite := by
  obtain ⟨a, b⟩ := p
  by_cases h : b < a
  · rw [label_lt _ h]
    exact C.strict h
  simpa [label, h] using C.infinite a

theorem label_unique {p q : OmegaOne × OmegaOne} (h : usual.piece p = usual.piece q) :
    C.label p = C.label q := by
  obtain ⟨a, b⟩ := p
  obtain ⟨c, d⟩ := q
  obtain rfl : a = c := apex_unique h
  have he (x : OmegaOne) (hx : x ≤ a) : (b < a → b < x) ↔ (d < a → d < x) := by
    have hh : x ∈ interval (a, b) ↔ x ∈ interval (a, d) := by
      rw [← piece_test, ← piece_test, h]
    simpa [interval, hx] using hh
  by_cases hb : b < a
  · obtain ⟨hd, hbd⟩ : d < a ∧ b ≤ d := by
      simpa [hb] using (show ¬(d < a → d < b) from fun hh ↦ lt_irrefl b ((he b hb.le).mpr hh hb))
    have hdb := le_of_not_gt fun hh ↦ lt_irrefl d ((he d hd.le).mp (fun _ ↦ hh) hd)
    rw [le_antisymm hbd hdb]
  have hd : ¬d < a := fun hd ↦ lt_irrefl d ((he d hd.le).mp (fun hh ↦ (hb hh).elim) hd)
  simp [label, hb, hd]

end TopologyByExample.GammaTowers.Chain
