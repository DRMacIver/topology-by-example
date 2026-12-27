/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Base.Limits
public import TopologyByExample.Forcing.Capture.Frame.Configurations.Algebra
public import TopologyByExample.Forcing.Capture.Frame.Configurations.TupleTests
public import TopologyByExample.Forcing.Capture.Frame.Rank.Borel

/-!
# Passing from configuration limits to limits on tuples

Write a table with Borel columns as one configuration test on the pairs
of a tuple and a letter. The filter requirement on all configuration
tests therefore supplies exactly the limits needed by the rank proof.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureRank

open TransitiveModel CaptureVertices CaptureTraces

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {I X m n l f g t A B C D σ α β γ : ZFSet.{u}}
  {R : ZFSet.{u} → ZFSet.{u} → Prop}

open CaptureFan CaptureFrame
open Capture.Trace (Large Measurable)

variable {S U : ZFSet.{u}} {G : System V}

namespace Table

/-- The set of pairs with the requested entry. -/
def pairs (T : ZFSet.{u}) (R : ZFSet.{u} → ZFSet.{u} → Prop) (k z : ZFSet.{u}) : Prop :=
  ∃ t ∈ T, z = ZFSet.pair t k ∧ R k t

/-- Each column is a configuration test. -/
theorem column (h : Base V X S) (hx : Sections V X) (hm : m ∈ ZFSet.omega)
    {k : ZFSet.{u}} (hk : k ∈ ZFSet.omega) (hr : Test V X m (R k)) :
    Capture.Trace.Test S (tests V X S) (pairs (tuples V X m) R k) := by
  have ha := h.algebra hx
  have ht := h.lift_tuples hx hm hr
  have hks := ha.toDomain.nat hk
  have hh : Capture.Trace.Unary S (tests V X S) fun z ↦ ∃ t ∈ S,
      t ∈ ZFSet.sep (R k) (tuples V X m) ∧ z = ZFSet.pair t k := by trace_def ha
  refine hh.test.of_iff fun z _ ↦ ?_
  constructor
  · rintro ⟨t, _, he, rfl⟩
    obtain ⟨ht, hr⟩ := ZFSet.mem_sep.mp he
    exact ⟨t, ht, rfl, hr⟩
  · rintro ⟨t, ht, rfl, hr⟩
    exact ⟨t, h.tuples_sub hm ht, ZFSet.mem_sep.mpr ⟨ht, hr⟩, rfl⟩

/-- The entire table is an internal configuration test. -/
theorem code (h : Base V X S) (hx : Sections V X) (hm : m ∈ ZFSet.omega)
    (hd : Definable2 V R) (hr : ∀ k ∈ ZFSet.omega, Test V X m (R k)) :
    ∃ A ∈ tests V X S, ∀ t ∈ tuples V X m, ∀ k ∈ ZFSet.omega,
      ZFSet.pair t k ∈ A ↔ R k t := by
  have ht := tuples_mem _ h.mem_X _ (trans omega_mem hm)
  have hp : Definable2 V (pairs (tuples V X m) R) := by unfold pairs; zfdef [hd]
  refine ⟨_, h.closed.indexed h.mem_S omega_mem isCountableIn_omega hp
    (fun _ hk ↦ column h hx hm hk (hr _ hk)), fun t ht k hk ↦ ?_⟩
  have ha := (h.algebra hx).toDomain
  rw [ZFSet.mem_sep, and_iff_right (ha.pair (h.tuples_sub hm ht) (ha.nat hk))]
  constructor
  · rintro ⟨l, _, u, _, he, h⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact h
  · exact fun h ↦ ⟨_, hk, t, ht, rfl, h⟩

end Table

/-- Measurable configuration limits imply the tuple requirement. -/
theorem limits (h : Base V X S) (hx : Sections V X) (hm : m ∈ ZFSet.omega)
    (hg : ∀ s ∈ finSeqs ZFSet.omega, Measurable S (tests V X S) (G.fan s)) :
    Limits G X m := by
  intro s hs E hd he
  obtain ⟨A, ha, hh⟩ := Table.code h hx hm hd he
  have ht := (hg s hs _ (Capture.Trace.binary_row (h.algebra hx) ha)).test
  refine (h.read_tuples hm ht).of_iff fun t ht ↦ ?_
  rw [ZFSet.mem_sep, and_iff_right (h.tuples_sub hm ht)]
  exact exists_congr fun B ↦ and_congr_right fun hb ↦ forall_congr' fun k ↦
    forall_congr' fun hk ↦ hh _ ht k (sub_omega (G.ultra s hs) hb hk)

end TopologyByExample.Forcing.CaptureRank
