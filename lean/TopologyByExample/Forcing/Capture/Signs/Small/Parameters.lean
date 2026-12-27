/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Small.Envelope
public import TopologyByExample.Forcing.Capture.Signs.Small.Basis
public import TopologyByExample.Forcing.Capture.Signs.Small.Device
public import TopologyByExample.Forcing.Capture.Signs.Small.Ranked
public import TopologyByExample.Forcing.Capture.Signs.Small.Relations

/-!
# The finite parameters of a simultaneous request

The parameter not chosen in advance is a single configuration.
All other parts of a finite test are collected from earlier
countable stages.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

universe u

open TransitiveModel PartitionForcing Capture.Trace

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S X B : ZFSet.{u}}

namespace Check

open Germ Program CaptureFrame CaptureVertices Filter

variable {E W g v e A H c t f l a b n m r d k Z α δ ξ q I u : ZFSet.{u}}
  {P J : Size.{u}} {K : Columns.{u}} {D : Device.{u}}

/-- The code contains a pool, an old test, two collections of names,
a collection of fields, three bounds and the low columns. -/
def key (W g A c H a d n k : ZFSet.{u}) :=
  ZFSet.pair (ZFSet.pair (ZFSet.pair W g) (ZFSet.pair A c))
    (ZFSet.pair (ZFSet.pair H a) (ZFSet.pair d (ZFSet.pair n k)))

/-- Finite parameter templates at stage `δ`. -/
def templates (B r δ : ZFSet.{u}) :=
  let E := early B r δ
  ZFSet.prod (ZFSet.prod (ZFSet.prod E E) (ZFSet.prod (pool E) (pool E)))
    (ZFSet.prod (ZFSet.prod (pool (ZFSet.prod E E)) (pool δ))
      (ZFSet.prod ZFSet.omega (ZFSet.prod ZFSet.omega ZFSet.omega)))

theorem growth (hr : Ranked V B r) : Growth V (templates B r) := by
  have h := hr.growth
  have w := Growth.nat V
  exact ((h.product h).product (h.finite.product h.finite)).product
    (((h.product h).finite.product (Growth.ord V).finite).product (w.product (w.product w)))

theorem mem_templates :
    key W g A c H a d n k ∈ templates B r δ ↔
      ((W ∈ early B r δ ∧ g ∈ early B r δ) ∧
        Small (early B r δ) A ∧ Small (early B r δ) c) ∧
      (Small (ZFSet.prod (early B r δ) (early B r δ)) H ∧ Small δ a) ∧
      d ∈ ZFSet.omega ∧ n ∈ ZFSet.omega ∧ k ∈ ZFSet.omega := by
  simp only [key, templates, ZFSet.pair_mem_prod, mem_pool]

theorem cases_template (hu : u ∈ templates B r δ) :
    ∃ W g A c H a d n k, u = key W g A c H a d n k := by
  obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp hu
  obtain ⟨z, hz, z', hz', rfl⟩ := ZFSet.mem_prod.mp hx
  obtain ⟨W, -, g, -, rfl⟩ := ZFSet.mem_prod.mp hz
  obtain ⟨A, -, c, -, rfl⟩ := ZFSet.mem_prod.mp hz'
  obtain ⟨z, hz, z', hz', rfl⟩ := ZFSet.mem_prod.mp hy
  obtain ⟨H, -, a, -, rfl⟩ := ZFSet.mem_prod.mp hz
  obtain ⟨d, -, z, hz, rfl⟩ := ZFSet.mem_prod.mp hz'
  obtain ⟨n, -, k, -, rfl⟩ := ZFSet.mem_prod.mp hz
  exact ⟨W, g, A, c, H, a, d, n, k, rfl⟩

/-- A basis, expressed entirely with first-order quantifiers. -/
def BasisAt (S B W v : ZFSet.{u}) :=
  v ∈ arrays S B ∧ ∀ t ∈ S,
    (∀ i ∈ ZFSet.omega, ∀ j ∈ ZFSet.omega, atLetter v t i = atLetter v t j → i = j) ∧
    ∀ i ∈ ZFSet.omega, atLetter v t i ∈ W

theorem basis_iff : BasisAt S B W v ↔ Basis S B W v := by
  constructor
  · rintro ⟨h, he⟩
    refine ⟨mem_arrays.mp h, fun _ ht i j hij ↦ ?_,
      fun _ ht i ↦ (he _ ht).2 _ (zfNat_mem_omega i)⟩
    exact zfNat_injective
      ((he _ ht).1 _ (zfNat_mem_omega i) _ (zfNat_mem_omega j) hij)
  intro h
  refine ⟨mem_arrays.mpr h.toArray, fun t ht ↦ ⟨?_, ?_⟩⟩
  · intro i hi j hj hij
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
    obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
    exact congrArg zfNat (@h.inj t ht i j hij)
  intro i hi
  obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
  exact h.pool ht i

theorem basis_def (hs : Stored V S B) : Definable2 V (BasisAt S B) := by
  have hS := hs.domain
  have hA := arrays_mem hs
  have hω := omega_mem (M := V)
  unfold BasisAt atLetter
  zfdef [def_app, app_mem]

/-- All the earlier tests on the pool are met. -/
def Graded (S B E W Z : ZFSet.{u}) :=
  ∀ v ∈ E, Basis S B W v → ∀ e ∈ E, ∀ t ∈ S, Grade e t v Z

theorem Graded.sub {E' : ZFSet.{u}} (h : Graded S B E W Z) (hs : E' ⊆ E) :
    Graded S B E' W Z := fun v hv he e hf ↦ h v (hs hv) he e (hs hf)

theorem graded_def (F : Frame V S X B) (hs : Stored V S B) : Definable3 V (Graded S B) := by
  obtain ⟨D, k, hk, hd⟩ := Device.prepare F hs
  have hS := hs.domain
  unfold Graded
  simp only [← basis_iff, ← hd.accepts, Device.accepts, input]
  zfdef [basis_def hs, D.fourth.defn (V := V), internal_left.mem, internal_left.defn,
    internal_right.mem, internal_right.defn]

end Check

end TopologyByExample.Forcing.CaptureSmall
