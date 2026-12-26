/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Steps.Branch.Flat
public import TopologyByExample.Forcing.Capture.Steps.Wide.Safe

/-!
# Coding a tree with a subset of a fixed set

The slot contains the graph of all the projections as one relation.
Decoding uses the default system when the projections fail the tree
tests. The slot and the tree obtained from it are absolute in extensions
preserving countable data and the chain condition.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureBranch

open TransitiveModel

open CaptureGuides

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
variable {Ω π α β γ k l a b n B C D E X Y U R S T p q r : ZFSet.{u}}

open CaptureWide CaptureStart

/-- Pairs of node numbers. -/
def square : ZFSet.{u} := ZFSet.prod ZFSet.omega ZFSet.omega

/-- Pairs of node numbers belong to the model. -/
theorem square_mem : square.{u} ∈ V := prod_mem omega_mem omega_mem

/-- The domain of a tree slot. -/
def slots (Ω : ZFSet.{u}) := ZFSet.prod (ZFSet.prod Ω Ω) square

/-- The slot domain belongs to the model. -/
theorem slots_mem (ho : Ω ∈ V) : slots Ω ∈ V := prod_mem (prod_mem ho ho) square_mem

/-- One projection graph, read from the slot. -/
def projection (X i : ZFSet.{u}) := ZFSet.sep (fun z ↦ ZFSet.pair i z ∈ X) square

/-- A projection forms a subset of the square. -/
theorem projection_mem (hx : X ∈ V) (hi : a ∈ V) : projection X a ∈ powersetIn V square :=
  (mem_powersetIn square_mem).mpr
    ⟨sep_mem_of_definable (by zfdef) square_mem, ZFSet.sep_subset⟩

/-- Read the table of all projection graphs. -/
def decode (V : Set ZFSet.{u}) [TransitiveModel V] (Ω X : ZFSet.{u}) :=
  ZFSet.pairSep (fun i g ↦ ∀ z ∈ square, z ∈ g ↔ ZFSet.pair i z ∈ X)
    (ZFSet.prod Ω Ω) (powersetIn V square)

/-- The decoded table belongs to the model. -/
theorem decode_mem (ho : Ω ∈ V) (hx : X ∈ V) : decode V Ω X ∈ V := by
  have h := square_mem (V := V)
  exact pairSep_mem (by zfdef) (prod_mem ho ho) (powersetIn_mem h)

/-- Membership in the decoded table. -/
theorem mem_decode (ho : Ω ∈ V) (hx : X ∈ V) :
    ZFSet.pair a b ∈ decode V Ω X ↔ a ∈ ZFSet.prod Ω Ω ∧ b = projection X a := by
  rw [decode, Filling.pair_mem_pairSep]
  refine and_congr_right fun hi ↦ ?_
  constructor
  · rintro ⟨hb, hh⟩
    apply ZFSet.ext
    intro z
    rw [projection, ZFSet.mem_sep]
    exact ⟨fun h ↦ let hz := ((mem_powersetIn square_mem).mp hb).2 h
      ⟨hz, (hh _ hz).mp h⟩, fun h ↦ (hh _ h.1).mpr h.2⟩
  rintro rfl
  exact ⟨projection_mem hx (trans (prod_mem ho ho) hi),
    fun _ hz ↦ ZFSet.mem_sep.trans (and_iff_right hz)⟩

/-- Evaluation of a projection at a pair of levels. -/
theorem apply_decode (ho : Ω ∈ V) (hx : X ∈ V) (hb : β ∈ Ω) (ha : α ∈ Ω) :
    apply (decode V Ω X) (ZFSet.pair β α) = projection X (ZFSet.pair β α) := by
  have h : IsFunction (decode V Ω X) := by
    constructor
    · intro z hz
      obtain ⟨x, -, y, -, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
      exact ⟨_, _, rfl⟩
    intro _ _ _ h h'
    exact ((mem_decode ho hx).mp h).2.trans ((mem_decode ho hx).mp h').2.symm
  exact apply_eq_of_mem h ((mem_decode ho hx).mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hb, ha⟩, rfl⟩)

/-- The same slot is decoded identically in larger models. -/
theorem decode_eq (ho : Ω ∈ V) (hx : X ∈ V) (hv : V ⊆ W) :
    decode W Ω X = decode V Ω X := by
  apply ZFSet.ext
  intro z
  constructor
  · intro hz
    obtain ⟨x, -, y, -, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact (mem_decode ho hx).mpr ((mem_decode (hv ho) (hv hx)).mp hz)
  intro hz
  obtain ⟨x, -, y, -, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
  exact (mem_decode (hv ho) (hv hx)).mpr ((mem_decode ho hx).mp hz)

/-- The tree used at a slot, with the default at invalid requests. -/
def effective (V : Set ZFSet.{u}) [TransitiveModel V] (Ω X : ZFSet.{u}) : ZFSet.{u} := by
  classical
  exact if Tall V Ω (decode V Ω X) then decode V Ω X else flat Ω

/-- Effective systems pass all tests. -/
theorem effective_tall (ho : Ω = aleph1In V) : Tall V Ω (effective V Ω X) := by
  unfold effective
  split
  · assumption
  exact flat_tall ho


end TopologyByExample.Forcing.CaptureBranch
