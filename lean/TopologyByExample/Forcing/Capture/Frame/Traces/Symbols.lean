/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Vertices.Closure

/-!
# Patterns of coordinate substitutions

A pattern is a finite list of variable slots and constants. Tag the slots and
constants separately, so the syntax works for any vertex set. Patterns with
constants from a fixed countable set form a countable set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureTraces

open TransitiveModel CaptureVertices

variable {V : Set ZFSet.{u}} [TransitiveModel V] {m n i H a x t σ u : ZFSet.{u}}

/-- A variable symbol. -/
def slot (i : ZFSet.{u}) : ZFSet.{u} := ZFSet.pair ∅ i

/-- A constant symbol. -/
def literal (x : ZFSet.{u}) : ZFSet.{u} := ZFSet.pair (zfNat 1) x

/-- Allowed symbols, with `n` variables and constants from `H`. -/
def symbols (n H : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.prod {∅} n ∪ ZFSet.prod {zfNat 1} H

/-- The two kinds of symbols. -/
theorem mem_symbols : a ∈ symbols n H ↔ (∃ i ∈ n, a = slot i) ∨ (∃ x ∈ H, a = literal x) := by
  rw [symbols, ZFSet.mem_union, ZFSet.mem_prod, ZFSet.mem_prod]
  simp only [ZFSet.mem_singleton, exists_eq_left, slot, literal]

/-- A slot is an allowed symbol. -/
theorem slot_mem (hi : i ∈ n) : slot i ∈ symbols n H :=
  mem_symbols.mpr (.inl ⟨_, hi, rfl⟩)

/-- A literal is an allowed symbol. -/
theorem literal_mem (hx : x ∈ H) : literal x ∈ symbols n H :=
  mem_symbols.mpr (.inr ⟨_, hx, rfl⟩)

/-- More variables and more constants permit all previous symbols. -/
theorem symbols_mono {n' H' : ZFSet.{u}} (hn : n ⊆ n') (hh : H ⊆ H') :
    symbols n H ⊆ symbols n' H' := by
  intro a ha
  rcases mem_symbols.mp ha with ⟨_, hi, rfl⟩ | ⟨_, hx, rfl⟩
  · exact slot_mem (hn hi)
  exact literal_mem (hh hx)

/-- Allowed symbols form an internal set. -/
theorem symbols_mem (hn : n ∈ V) (hh : H ∈ V) : symbols n H ∈ V :=
  union_mem (prod_mem (singleton_mem (empty_mem V)) hn)
    (prod_mem (singleton_mem (trans omega_mem (zfNat_mem_omega 1))) hh)

/-- Allowed symbols form a countable set when the constants are countable. -/
theorem symbols_count (hn : n ∈ ZFSet.omega) (hh : H ∈ V) (hc : IsCountableIn V H) :
    IsCountableIn V (symbols n H) := by
  have h₀ := empty_mem V
  have h₁ := trans (omega_mem (M := V)) (zfNat_mem_omega 1)
  have hv := trans (omega_mem (M := V)) hn
  exact isCountableIn_union (prod_mem (singleton_mem h₀) hv) (prod_mem (singleton_mem h₁) hh)
    (isCountableIn_prod (singleton_mem h₀) hv (isCountableIn_singleton h₀) (countable_index hn))
    (isCountableIn_prod (singleton_mem h₁) hh (isCountableIn_singleton h₁) hc)

/-- Patterns with a fixed finite source and target arity. -/
abbrev patterns (m n H : ZFSet.{u}) := ZFSet.funs m (symbols n H)

/-- The set of patterns belongs to the model. -/
theorem patterns_mem (hm : m ∈ ZFSet.omega) (hn : n ∈ ZFSet.omega) (hh : H ∈ V) :
    patterns m n H ∈ V := funs_mem hm (symbols_mem (trans omega_mem hn) hh)

/-- There are countably many patterns with constants in a countable set. -/
theorem patterns_count (hm : m ∈ ZFSet.omega) (hn : n ∈ ZFSet.omega)
    (hh : H ∈ V) (hc : IsCountableIn V H) : IsCountableIn V (patterns m n H) :=
  countable_power hm (symbols_mem (trans omega_mem hn) hh) (symbols_count hn hh hc)

/-- Interpretation of a symbol at a tuple of arguments. -/
def Reads (V : Set ZFSet.{u}) (a t x : ZFSet.{u}) : Prop :=
  (∃ i ∈ V, a = slot i ∧ x = apply t i) ∨ a = literal x

omit [TransitiveModel V] in
/-- Reading a slot is application. -/
theorem reads_slot (hi : i ∈ V) : Reads V (slot i) t x ↔ x = apply t i := by
  refine ⟨fun h ↦ ?_, fun e ↦ .inl ⟨_, hi, rfl, e⟩⟩
  rcases h with ⟨j, -, h, e⟩ | h
  · exact (ZFSet.pair_inj.mp h).2.symm ▸ e
  exact (empty_ne_zfNat_one (ZFSet.pair_inj.mp h).1).elim

omit [TransitiveModel V] in
/-- Reading a literal returns the same value at all inputs. -/
theorem reads_literal {y : ZFSet.{u}} : Reads V (literal y) t x ↔ x = y := by
  refine ⟨fun h ↦ ?_, fun e ↦ .inr (e ▸ rfl)⟩
  rcases h with ⟨j, -, h, -⟩ | h
  · exact (empty_ne_zfNat_one (ZFSet.pair_inj.mp h).1.symm).elim
  exact (ZFSet.pair_inj.mp h).2.symm

/-- Symbol interpretation is first-order. -/
theorem def_reads : Definable3 V (Reads V) := by
  have h₀ := empty_mem V
  have h₁ := trans (omega_mem (M := V)) (zfNat_mem_omega 1)
  unfold Reads slot literal
  zfdef [def_app, app_mem]

/-- Simultaneously evaluate all entries of a pattern. -/
def Fills (V : Set ZFSet.{u}) (m σ t u : ZFSet.{u}) : Prop :=
  ∀ i ∈ m, Reads V (apply σ i) t (apply u i)

/-- Pattern interpretation at a fixed target arity is first-order. -/
theorem def_fills (hm : m ∈ V) : Definable3 V (Fills V m) := by
  unfold Fills
  zfdef [def_reads, def_app, app_mem]

end TopologyByExample.Forcing.CaptureTraces
