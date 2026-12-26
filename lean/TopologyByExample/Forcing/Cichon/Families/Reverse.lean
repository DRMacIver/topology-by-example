/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Families.Forward
public import TopologyByExample.Forcing.Cichon.Families.Recover
public import TopologyByExample.Forcing.Cichon.Families.Decode
public import TopologyByExample.Forcing.Cichon.Families.Sections

/-!
# Recovering every internal sequence from one visible code

A family of reals in the extension has one visible ground code for the
entire graph. In particular its entries are read by canonical names
determined by that code and the index. Taking singleton families in both
directions identifies the internal reals with the visible names.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Reflection

open Preparation Filter Point

variable {B : Type u} [CompleteBooleanAlgebra B] [Nontrivial B]

/-- Recover all members of an internal family using a single visible code. -/
theorem eventually_reverse (hc : BooleanCCC B) :
    ∀ᶠ t in frames B, ∀ I ∈ t.s.carrier, ∀ T, Family t.N (t.s.π I) T →
      ∃ A ∈ t.s.carrier, ∀ i ∈ I, i ∈ t.s.carrier →
        Reads T (t.s.π i) (real t.w (decode B A i)) := by
  filter_upwards [eventually_recover hc, eventually_decode (B := B)] with t hr hd I hI T hT
  obtain ⟨A, hA, h⟩ := hr _ (table_mem (t.s.mem_model hI)) T hT.1
  refine ⟨A, hA, fun i hi hi' => ?_⟩
  have hπ := (t.s.mem_iff hi').mpr hi
  obtain ⟨x, hx⟩ := hT.reads hπ
  have he (n k : ℕ) : t.w (cell B A (entry i n k)) ↔ x n = k := by
    have hv : t.s.π (entry i n k) ∈ table (t.s.π I) := by
      rw [t.s.entry_eq hi']
      exact entry_mem hπ
    rw [← h _ (t.s.entry_mem hi' n k) hv, t.s.entry_eq hi', hx]
  rw [(hd _ hA _ hi').2, readout_eq t.w he]
  exact hx

/-- The two presentations of internal Baire reals coincide on every sufficiently
closed frame. -/
theorem eventually_inside (hc : BooleanCCC B) :
    ∀ᶠ t in frames B, ∀ x, Inside t.N x ↔ ∃ y, t.visible y ∧ real t.w y = x := by
  filter_upwards [eventually_reverse hc, eventually_decode (B := B),
    eventually_name_inside (B := B)] with t hr hd hi x
  constructor
  · rintro ⟨T, hT, hx⟩
    have h := hr _ (t.s.nat_mem 1) T
    rw [t.s.nat] at h
    obtain ⟨A, hA, he⟩ := h hT
    have h₀ := he (zfNat 0) (zfNat_mem_iff.mpr (by decide)) (t.s.nat_mem 0)
    rw [t.s.nat] at h₀
    exact ⟨_, (hd A hA _ (t.s.nat_mem 0)).1, h₀.unique hx⟩
  · rintro ⟨y, hy, rfl⟩
    exact hi y hy

end TopologyByExample.Forcing.Reflection
