/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Localize.Recurrence.Orders
public import TopologyByExample.Forcing.Capture.Frame.Rank.Approximate

/-!
# A simultaneous iteration of the event operator

The operator uses the whole array of current events as its input and
returns one new event at each cut. Iterate it by taking literal unions
of the preceding conclusions, including at limit stages.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureRecurrence

open TransitiveModel CaptureVertices CaptureTraces CaptureEvents CaptureRank

variable {M : CTM.{u}} {V : Set ZFSet.{u}} [TransitiveModel V]
  {I X T A B C D E F H K x y z p q r t m n l s f α β γ : ZFSet.{u}}
  {G : Set ZFSet.{u}}

/-- A first-order family of operators on event arrays. -/
structure Step (V : Set ZFSet.{u}) where
  /-- The new event at an index, from the previous state. -/
  out : ZFSet.{u} → ZFSet.{u} → ZFSet.{u}
  /-- The value belongs to the model. -/
  mem : ∀ A ∈ V, ∀ n ∈ V, out A n ∈ V
  /-- Definition of the graph. -/
  defn : Definable3 V fun Y A n ↦ Y = out A n

variable {L : Orders V} {R : Step V}

/-- A sequence of simultaneous approximations. -/
structure Approx (L : Orders V) (T : ZFSet.{u}) (R : Step V) (H : ZFSet.{u}) : Prop where
  /-- The domain is internal. -/
  params : T ∈ V
  /-- The sequence is internal. -/
  mem : H ∈ V
  /-- Read the approximation at any one cut and tuple. -/
  iff : ∀ α ∈ aleph1In V, ∀ n, ∀ hn : n ∈ ZFSet.omega, ∀ p ∈ (L.poset n hn).P,
    ∀ t ∈ T, At (L.layer T (apply H α) n) p t ↔ ∃ β ∈ α, At (R.out (apply H β) n) p t

/-- Existence of a simultaneous approximation sequence. -/
theorem approximate (L : Orders V) (ht : T ∈ V) (R : Step V) :
    ∃ H, Approx L T R H := by
  let add (A s t : ZFSet.{u}) := ∃ n ∈ ZFSet.omega, ∃ p ∈ L.pool n, s = ZFSet.pair n p ∧
    At (R.out A n) p t
  have hd : Definable3 V add := by
    unfold add
    zfdef [L.def_pool, L.mem, R.defn, R.mem, def_at]
  obtain ⟨I, hi, hall⟩ := L.indices
  obtain ⟨H, hh⟩ := chain hi ht hd
  refine ⟨H, ht, hh.mem, fun α hα n hn p hp t ht ↦ ?_⟩
  have h : p ∈ L.pool n := by rw [L.eq _ hn]; exact hp
  rw [L.at_layer hn, and_iff_right hp, and_iff_right ht, hh.iff _ hα _ (hall _ hn _ h) _ ht]
  refine exists_congr fun β ↦ and_congr_right fun _ ↦ ?_
  constructor
  · rintro ⟨_, _, _, _, he, ha⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ha
  · exact fun ha ↦ ⟨_, hn, _, h, rfl, ha⟩

namespace Approx

variable (h : Approx L T R H)
include h

/-- The step output indexed by ordinal and cut is defined in the model. -/
theorem def_step : Definable3 V fun Y α n ↦ Y = R.out (apply H α) n := by
  have hh := h.mem
  zfdef [R.defn, def_app, app_mem]

/-- The relation at a later stage contains all earlier step outputs. -/
theorem add (hα : α ∈ aleph1In V) (hβ : β ∈ α) (hn : n ∈ ZFSet.omega)
    (he : Code (L.poset n hn) T (R.out (apply H β) n)) :
    R.out (apply H β) n ⊆ L.layer T (apply H α) n := by
  intro z hz
  obtain ⟨p, hp, t, ht, rfl⟩ := ZFSet.mem_prod.mp (he.sub hz)
  exact (h.iff α hα n hn p hp t ht).mpr ⟨_, hβ, hz⟩

/-- Interpret the recursion at an arbitrary filter. -/
theorem happens (hα : α ∈ aleph1In V) (hn : n ∈ ZFSet.omega)
    (he : ∀ β ∈ α, Code (L.poset n hn) T (R.out (apply H β) n)) :
    Happens (L.layer T (apply H α) n) G t ↔ ∃ β ∈ α, Happens (R.out (apply H β) n) G t := by
  constructor
  · rintro ⟨p, hp, ha⟩
    have hh := (L.at_layer hn).mp ha
    obtain ⟨β, hβ, he⟩ := (h.iff _ hα _ hn _ hh.1 _ hh.2.1).mp ha
    exact ⟨_, hβ, _, hp, he⟩
  · rintro ⟨β, hβ, p, hp, ha⟩
    exact ⟨_, hp, h.add hα hβ hn (he _ hβ) ha⟩

end Approx

end TopologyByExample.Forcing.CaptureRecurrence
