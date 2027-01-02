/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Foundations.Families
public import TopologyByExample.Forcing.Logic.CountableCube

/-!
# Sequences and diagonalisation over the naturals of the model

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

open TopologyByExample.Forcing
open MembershipModel

namespace TopologyByExample.Foundations

open MembershipModel.Topology

variable {M : MembershipModel.{u}} {w I : M.Domain}

/-- A subsequence is specified by its cofinal internal set of indices. -/
structure Indices (w : M.Domain) extends Part w where
  /-- There is a selected index above each index in the model. -/
  cofinal : Cofinal M w val

/-- Eventual truth, expressed without assuming that ω is standard. -/
def Indices.Eventually (a : Indices w) (P : Elem w → Prop) : Prop :=
  ∃ k : Elem w, ∀ n : Elem w, n ∈ a.toPart → k.val ∈ n.val → P n

theorem Indices.Eventually.weaken {a : Indices w} {P Q : Elem w → Prop}
    (h : a.Eventually P) (k : ∀ n, P n → Q n) : a.Eventually Q := by
  obtain ⟨i, e⟩ := h
  exact ⟨i, fun n hn hi => k n (e n hn hi)⟩

theorem Indices.eventually_iff (a : Indices w) {P : M.Domain → Prop} {Q : Elem w → Prop}
    (e : ∀ n : Elem w, P n.val ↔ Q n) : OnTail M w a.val P ↔ a.Eventually Q := by
  constructor
  · rintro ⟨k, hk, h⟩
    exact ⟨⟨k, hk⟩, fun n hn hkn => (e n).mp (h _ hn hkn)⟩
  · rintro ⟨k, h⟩
    exact ⟨_, k.property, fun n hn hkn =>
      (e ⟨n, a.sub n hn⟩).mpr (h ⟨n, a.sub n hn⟩ hn hkn)⟩

variable [M.Has .extensionality] [M.Has .powerset]

/-- Every column settles to a fixed bit along a. -/
def Parts.Settles (s : Parts w I) (a : Indices w) : Prop :=
  ∀ i : Elem I, (a.Eventually fun n => i ∈ s n) ∨ a.Eventually fun n => i ∉ s n

variable [M.Has .pairing]

theorem Parts.bit (s : Parts w I) (i : Elem I) (n : Elem w) :
    Cube.Bit M s.graph n.val i.val ↔ i ∈ s n :=
  Cube.bit_iff s.valid.maps (s.edge n)

theorem Parts.settles_iff (s : Parts w I) (a : Indices w) :
    s.Settles a ↔ Cube.Stable M w I s.graph a.val := by
  have step (i : Elem I) := or_congr
    (a.eventually_iff (P := fun n => Cube.Bit M s.graph n i.val)
      (Q := fun n => i ∈ s n) (s.bit i))
    (a.eventually_iff (P := fun n => ¬ Cube.Bit M s.graph n i.val)
      (Q := fun n => i ∉ s n) fun n => not_congr (s.bit i n))
  exact ⟨fun h i hi => (step ⟨i, hi⟩).mpr (h ⟨i, hi⟩),
    fun h i => (step i).mp (h _ i.property)⟩

variable [M.Has .union] [M.Has .separation]

/-- Deterministic thinning and diagonalisation, allowing repeated columns. -/
theorem diagonal (hw : M.Naturals w) (s : Parts w w) : ∃ a : Indices w, s.Settles a := by
  obtain ⟨A, ha, hc, hs⟩ := constant_diagonal hw (fun k n => Cube.Bit M s.graph n k)
  exact ⟨⟨⟨A, ha⟩, hc⟩, (s.settles_iff _).mpr hs⟩

/-- The limit is the internal set of coordinates eventually equal to one. -/
theorem Parts.Settles.converges {s : Parts w I} {a : Indices w}
    (h : s.Settles a) (hw : M.Naturals w) :
    ∃ y : Part I, Along M w (Cube.opens w I) s.graph a.val y.val ∧
      ∀ i : Elem I, i ∈ y ↔ a.Eventually fun n => i ∈ s n := by
  let y : Part I := ⟨Cube.limit w I s.graph a.val, fun _ hi => (Cube.mem_limit.mp hi).1⟩
  have stable := (s.settles_iff a).mp h
  refine ⟨y, (Cube.along_iff hw s.valid.maps a.sub (mem_power.mpr y.sub)).mpr
    (stable.coordinatewise hw a.sub a.cofinal), fun i => ?_⟩
  change i.val ∈ Cube.limit w I s.graph a.val ↔ _
  rw [Cube.mem_limit, a.eventually_iff (s.bit i)]
  exact ⟨And.right, fun e => ⟨i.property, e⟩⟩

omit [M.Has .union] [M.Has .powerset] in
theorem Map.Injective.mem_image_iff {e : Map I w} (h : e.Injective)
    (U : Part I) (i : Elem I) : e i ∈ e.image U ↔ i ∈ U := by
  rw [Map.mem_image]
  constructor
  · rintro ⟨j, hj, he⟩
    exact h he ▸ hj
  · exact fun hi => ⟨i, hi, rfl⟩

end TopologyByExample.Foundations
