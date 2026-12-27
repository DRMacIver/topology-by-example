/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Configurations.Expressions
public import TopologyByExample.Forcing.Capture.Frame.Configurations.Move

/-!
# Coding transposition by tuples

Exchange two vertices in the input tuple of a chart. Its new value is the
corresponding transposition of its previous value. This allows the graph
of transposition to be defined without referring to recursion on membership.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureFrame

open TransitiveModel CaptureVertices CaptureTraces
open Capture.Trace (Domain Small)

open Capture.Trace (unpack)

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {X S m t u y d z x w f : ZFSet.{u}}

/-- Transpose two vertices. Act trivially if one of the parameters is not a vertex. -/
def swap (X y d z : ZFSet.{u}) : ZFSet.{u} := by
  classical
  exact if y ∈ X ∧ d ∈ X then move X y d z else z

/-- At two vertices this is the pointwise action. -/
theorem swap_eq (hy : y ∈ X) (hd : d ∈ X) : swap X y d z = move X y d z :=
  ite_eq_left ⟨hy, hd⟩

/-- A nonvertex argument acts trivially. -/
theorem swap_id (h : ¬ (y ∈ X ∧ d ∈ X)) : swap X y d z = z := ite_eq_right h

/-- First-order description of exchange. -/
def Exchanged (y d x w : ZFSet.{u}) : Prop :=
  (x = y ∧ w = d) ∨ (x ≠ y ∧ x = d ∧ w = y) ∨ (x ≠ y ∧ x ≠ d ∧ w = x)

/-- Exchange is described by the three cases. -/
theorem exchanged_iff : Exchanged y d x w ↔ w = exchange y d x := by
  unfold exchange Exchanged
  split_ifs <;> grind

/-- Transposing the vertices in a tuple. -/
def Moves (m y d t u : ZFSet.{u}) : Prop :=
  ∀ i ∈ m, Exchanged y d (apply t i) (apply u i)

/-- Each tuple can be transposed. -/
theorem moves_exists (hx : X ∈ V) (hm : m ∈ ZFSet.omega) (hy : y ∈ X)
    (hd : d ∈ X) (ht : t ∈ tuples V X m) : ∃ u ∈ tuples V X m, Moves m y d t u := by
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hm
  obtain ⟨g, hg, rfl⟩ := tuple_cases ((mem_tuples hx hm).mp ht)
  refine ⟨_, (mem_tuples hx hm).mpr (tuple_func fun i ↦ exchange_mem hy hd (hg i)),
    fun i hi ↦ ?_⟩
  obtain ⟨i, rfl⟩ := index_cases hi
  rw [exchanged_iff, tuple_apply, tuple_apply]

namespace Base

variable (h : Base V X S)
include h

/-- Transposition preserves the domain. -/
theorem swap_mem (hy : y ∈ S) (hd : d ∈ S) (hz : z ∈ S) : swap X y d z ∈ S := by
  unfold swap
  split
  · exact h.moved hy hd hz
  exact hz

/-- On a chart the transposition is computed on the input. -/
theorem move_chart (hm : m ∈ ZFSet.omega) (hf : f ∈ charts V X S m)
    (ht : t ∈ tuples V X m) (hu : u ∈ tuples V X m) (he : Moves m y d t u) :
    move X y d (apply f t) = apply f u := by
  obtain ⟨e, hh⟩ := h.expression hm hf
  rw [hh _ ht, hh _ hu, CaptureFrame.value, CaptureFrame.value,
    h.move_eval e _ _ (h.entry_mem hm ht)]
  exact e.congr fun i _ ↦ (exchanged_iff.mp (he _ i.property)).symm

/-- The pairs of configurations related by transposition are definable
uniformly in the two vertices. -/
theorem def_move_pairs : Definable3 V fun y d p ↦ y ∈ X ∧ d ∈ X ∧
    ∃ z ∈ S, p = ZFSet.pair z (move X y d z) := by
  have hs := h.mem_S
  have hx := h.mem_X
  have hd : Definable3 V fun y d p ↦ y ∈ X ∧ d ∈ X ∧ ∃ m ∈ ZFSet.omega.{u},
      ∃ f ∈ charts V X S m, ∃ t ∈ tuples V X m, ∃ u ∈ tuples V X m,
        Moves m y d t u ∧ p = ZFSet.pair (apply f t) (apply f u) := by
    unfold Moves Exchanged
    zfdef [def_charts hx hs, charts_mem hx hs, def_tuples, tuples_mem, def_app, app_mem]
  refine hd.of_iff fun _ _ ↦ and_congr_right fun hy ↦ and_congr_right fun hd ↦ ?_
  constructor
  · rintro ⟨m, hm, f, hf, t, ht, u, hu, he, ep⟩
    exact ⟨_, h.value (trans omega_mem hm) hf ht, by rw [h.move_chart hm hf ht hu he]; exact ep⟩
  rintro ⟨z, hz, ep⟩
  obtain ⟨m, hm, f, hf, t, ht, rfl⟩ := h.cover hz
  obtain ⟨u, hu, he⟩ := moves_exists hx hm hy hd ht
  exact ⟨_, hm, _, hf, _, ht, _, hu, he, by rw [← h.move_chart hm hf ht hu he]; exact ep⟩

/-- First-order graph of transposition on configuration parameters. -/
theorem def_graph : Definable3 V fun y d z ↦ z ∈ S ∧
    (unpack z).2 = swap X y d (unpack z).1 := by
  have hs := h.mem_S
  have hx := h.mem_X
  let R y d p := y ∈ X ∧ d ∈ X ∧ ∃ z ∈ S, p = ZFSet.pair z (move X y d z)
  have hr : Definable3 V R := h.def_move_pairs
  have hd : Definable3 V fun y d z ↦ z ∈ S ∧ ∃ a ∈ S, ∃ b ∈ S, unpack z = (a, b) ∧
      (R y d (ZFSet.pair a b) ∨ (¬ (y ∈ X ∧ d ∈ X) ∧ b = a)) := by
    zfdef [hr, def_unpack]
  refine hd.of_iff fun ρ _ ↦ and_congr_right fun hz ↦ ?_
  constructor
  · rintro ⟨a, ha, b, hb, he, ⟨hy, hd, u, hu, hp⟩ | ⟨hno, hb⟩⟩
    · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      rw [he, swap_eq hy hd]
    rw [he, swap_id hno]
    exact hb
  intro he
  obtain ⟨ha, hb⟩ := h.domain.projections hz
  refine ⟨_, ha, _, hb, rfl, ?_⟩
  by_cases hy : ρ 0 ∈ X ∧ ρ 1 ∈ X
  · rw [swap_eq hy.1 hy.2] at he
    exact .inl ⟨hy.1, hy.2, _, ha, congrArg (ZFSet.pair _) he⟩
  rw [swap_id hy] at he
  exact .inr ⟨hy, he⟩

end Base

end TopologyByExample.Forcing.CaptureFrame
