/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Small.JointTables
public import TopologyByExample.Forcing.Capture.Signs.Small.Preserves

/-!
# Codes of finite sign requests on a configuration alphabet

A moving variable is specified by a pair consisting of a joint array
and a countable support list. Each field likewise has two codes, its
basis and its table of coefficients. The resulting finite requests
form countable stages, continuous at limit ordinals.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureSmall.JointCheck

open TransitiveModel PartitionForcing Capture.Trace CaptureFrame CaptureVertices Germ Program
open Check (scope older atoms yes BasisAt basis_def)

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {S B W g A c H d n r δ u q : ZFSet.{u}}

/-- The pool, prior, name and sign lists, fields and two bounds. -/
def key (W g A c H d n : ZFSet.{u}) :=
  ZFSet.pair (ZFSet.pair (ZFSet.pair W g) (ZFSet.pair A c)) (ZFSet.pair H (ZFSet.pair d n))

/-- Requests available below a rank bound. -/
def templates (B r δ : ZFSet.{u}) :=
  let E := early B r δ
  let P := pool (ZFSet.prod E E)
  ZFSet.prod (ZFSet.prod (ZFSet.prod E E) (ZFSet.prod P P))
    (ZFSet.prod P (ZFSet.prod ZFSet.omega ZFSet.omega))

theorem growth (hr : Ranked V B r) : Growth V (templates B r) := by
  have h := hr.growth.product hr.growth
  have w := Growth.nat V
  exact (h.product (h.finite.product h.finite)).product (h.finite.product (w.product w))

theorem mem_templates :
    key W g A c H d n ∈ templates B r δ ↔
      ((W ∈ early B r δ ∧ g ∈ early B r δ) ∧
        Small (ZFSet.prod (early B r δ) (early B r δ)) A ∧
        Small (ZFSet.prod (early B r δ) (early B r δ)) c) ∧
      Small (ZFSet.prod (early B r δ) (early B r δ)) H ∧
      d ∈ ZFSet.omega ∧ n ∈ ZFSet.omega := by
  simp only [key, templates, ZFSet.pair_mem_prod, mem_pool]

theorem cases_template (hu : u ∈ templates B r δ) :
    ∃ W g A c H d n, u = key W g A c H d n := by
  obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp hu
  obtain ⟨z, hz, z', hz', rfl⟩ := ZFSet.mem_prod.mp hx
  obtain ⟨W, -, g, -, rfl⟩ := ZFSet.mem_prod.mp hz
  obtain ⟨A, -, c, -, rfl⟩ := ZFSet.mem_prod.mp hz'
  obtain ⟨H, -, z, hz, rfl⟩ := ZFSet.mem_prod.mp hy
  obtain ⟨d, -, n, -, rfl⟩ := ZFSet.mem_prod.mp hz
  exact ⟨_, _, _, _, _, _, _, rfl⟩

/-- Pairs of a basis and a field table. -/
def fields (u : ZFSet.{u}) := (unpack (unpack u).2).1

/-- Common degree and weight bound. -/
def bound (u : ZFSet.{u}) := (unpack (unpack (unpack u).2).2).1

/-- Required level of accuracy. -/
def tolerance (u : ZFSet.{u}) := (unpack (unpack (unpack u).2).2).2

/-- The pool and the lists have the required form. -/
def Suitable (S B u : ZFSet.{u}) :=
  ZFSet.omega ⊆ scope u ∧
    (∀ a ∈ atoms u, (unpack a).1 ∈ arraysOn S B S ∧ BasisAt S B (scope u) (unpack a).2) ∧
    ∀ a ∈ fields u, BasisAt S B (scope u) (unpack a).1

/-- Earlier restrictions, variable and field requirements on the filter. -/
def Ready (S : ZFSet.{u}) (N : Device.{u}) (q u t U : ZFSet.{u}) :=
  Large U (row (older u) t) ∧
    (∀ a ∈ atoms u, ∀ z ∈ S, ∃ i ∈ ZFSet.omega,
      atLetter (unpack a).2 t i = atLetter (unpack a).1 t z) ∧
    (Large U fun z ↦ ∀ a ∈ atoms u, ∀ b ∈ atoms u,
      atLetter (unpack a).1 t z = atLetter (unpack b).1 t z → a = b) ∧
    (∀ a ∈ atoms u, ∀ x ∈ S, Large U fun z ↦ atLetter (unpack a).1 t z ≠ x) ∧
    (Large U fun z ↦ ∀ a ∈ fields u, N.bounded q (unpack a).2 t z (bound u)) ∧
    ∀ k ∈ ZFSet.omega, Large U fun z ↦ ∀ a ∈ fields u, N.faint q (unpack a).2 t z k

/-- All the requirements hold at the designated letter. -/
def Works (N : Device.{u}) (q u t Z z : ZFSet.{u}) :=
  row (older u) t z ∧
    (∀ a ∈ atoms u, atLetter (unpack a).1 t z ∈ Z ↔ a ∈ yes u) ∧
    ∀ a ∈ fields u, N.pass q (unpack a).2 t (unpack a).1 Z z (tolerance u)

theorem suitable_def (hs : Stored V S B) : Definable1 V (Suitable S B) := by
  have hω := omega_mem (M := V)
  have ha := arraysOn_mem hs hs.domain
  unfold Suitable scope atoms fields
  zfdef [basis_def hs, internal_left.mem, internal_left.defn,
    internal_right.mem, internal_right.defn]

theorem ready_def (hs : S ∈ V) (N : Device.{u}) (hq : q ∈ V) :
    Definable3 V (Ready S N q) := by
  have hω := omega_mem (M := V)
  unfold Ready Large older row atoms fields atLetter Device.bounded Device.faint bound input
  zfdef [N.first.defn (V := V), N.second.defn (V := V), def_app, app_mem,
    internal_left.mem, internal_left.defn, internal_right.mem, internal_right.defn]

theorem works_def (N : Device.{u}) (hq : q ∈ V) :
    Definable2 V fun x ↦ Works N q (unpack x).1 (unpack (unpack x).2).1
      (unpack (unpack x).2).2 := by
  unfold Works older row atoms atLetter yes fields Device.pass tolerance input
  zfdef [N.third.defn (V := V), def_app, app_mem,
    internal_left.mem, internal_left.defn, internal_right.mem, internal_right.defn]

end TopologyByExample.Forcing.CaptureSmall.JointCheck
