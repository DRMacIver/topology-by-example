/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Marks.Offers
public import TopologyByExample.Forcing.Capture.Mixed.Marks.Schedule

/-!
# Reserving the promised tuples along a run

Each table and promise is attended to cofinally. Once a condition
has acquired the promise, that duty adds the table's chosen tuple
to the protections.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureMarks

open TransitiveModel PPointLimit TreePoset CaptureEvents

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W] {P : ForcingPoset V}
  {A B C D E F H I J K L R S T U X Y Z : ZFSet.{u}}
  {a b c d e f g h i j k l m n p q r s t u v w x y z α β γ δ η θ ξ : ZFSet.{u}}
  {G : Set ZFSet.{u}}

open CaptureVertices (app_mem def_app)
variable {N Q : ZFSet.{u}}

/-- The run protects a tuple from every table for each promise acquired. -/
def Booked (K U Q : ZFSet.{u}) :=
  ∀ f ∈ U, ∀ Z ∈ K, ∀ p ∈ Q, Holds p Z →
    ∃ q ∈ Q, Holds q Z ∧ ∀ r ∈ Q, Clear r (apply f (ZFSet.pair q Z))

/-- Two finite sets of protections may be combined. -/
theorem Clear.union (h : Clear p B) (h' : Clear p C) : Clear p (B ∪ C) := by
  obtain ⟨_, _, rfl, _, _, rfl, h⟩ := h
  obtain ⟨_, _, e, _, _, e', h'⟩ := h'
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e'
  exact ⟨_, _, rfl, _, _, rfl, fun d hd ↦ (ZFSet.mem_union.mp hd).elim (h d) (h' d)⟩

/-- The union of two finite sets from the pool still lies in it. -/
theorem finite_union (hx : X ∈ V) (hb : B ∈ b3FinSubsetsIn V X)
    (hc : C ∈ b3FinSubsetsIn V X) : B ∪ C ∈ b3FinSubsetsIn V X := by
  obtain ⟨hs, hf⟩ := (mem_finSubsetsIn_iff hx).mp hb
  obtain ⟨hs', hf'⟩ := (mem_finSubsetsIn_iff hx).mp hc
  exact (mem_finSubsetsIn_iff hx).mpr
    ⟨fun _ h ↦ (ZFSet.mem_union.mp h).elim (fun h ↦ hs h) (fun h ↦ hs' h),
      (hf.union hf').subset fun _ h ↦ ZFSet.mem_union.mp h⟩

/-- Execute arbitrary countably many tables of admissible protections. -/
theorem bookings (hn : N ∈ V) (hx : X ∈ V) (hk : K ∈ V) (hc : IsCountableIn V K)
    (hu : U ∈ V) (huc : IsCountableIn V U)
    (h : ∀ f ∈ U, ∀ p ∈ N, ∀ Z ∈ K, Holds p Z →
      apply f (ZFSet.pair p Z) ∈ b3FinSubsetsIn V X ∧ Clear p (apply f (ZFSet.pair p Z))) :
    ∃ D, Schedule V N X D ∧ ∀ ⦃p B Q⦄, Run V N X D p B Q → Booked K U Q := by
  let R i p C := ∃ f ∈ U, ∃ Z ∈ K,
    i = ZFSet.pair f Z ∧ (Holds p Z → apply f (ZFSet.pair p Z) ⊆ C)
  have hr : Definable3 V R := by unfold R; zfdef [def_holds, def_app, app_mem]
  obtain ⟨D, hd, hh⟩ := schedule hn hx (prod_mem hu hk) (isCountableIn_prod hu hk huc hc)
      hr fun i hi p hp B hb hh ↦ by
    obtain ⟨f, hf, Z, hz, rfl⟩ := ZFSet.mem_prod.mp hi
    by_cases hZ : Holds p Z
    · obtain ⟨ht, ht'⟩ := h f hf p hp Z hz hZ
      exact ⟨p, hp, hh.refl, _, finite_union hx hb ht,
        fun _ h ↦ ZFSet.mem_union.mpr (.inl h), hh.union ht', _, hf, _, hz, rfl,
        fun _ _ h ↦ ZFSet.mem_union.mpr (.inr h)⟩
    exact ⟨p, hp, hh.refl, _, hb, fun _ h ↦ h, hh, _, hf, _, hz, rfl,
      fun h ↦ (hZ h).elim⟩
  refine ⟨_, hd, fun _ _ Q hQ f hf Z hz a ha hZ ↦ ?_⟩
  obtain ⟨q, hq, hqa, C, -, ⟨_, -, _, -, he, h⟩, h'⟩ :=
    hh hQ _ (ZFSet.pair_mem_prod.mpr ⟨hf, hz⟩) a ha
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  have hz' := hZ.further hqa
  exact ⟨_, hq, hz', fun _ hr ↦ (h' _ hr).mono (h hz')⟩

/-- Embed the offers in any larger path pool and reserve them there. -/
theorem Offers.book (h : Offers P A K N δ U) (hn : Pool P A K N δ)
    (hx : X ∈ V) (hs : canopy V A K δ ⊆ X) :
    ∃ D, Schedule V N X D ∧ ∀ ⦃p B Q⦄, Run V N X D p B Q → Booked K U Q := by
  apply bookings hn.mem hx hn.models hn.small h.mem h.count
  intro f hf p hp Z hz hh
  obtain ⟨ht, ht'⟩ := h.valid f hf p hp Z hz hh
  obtain ⟨hs', hf'⟩ := (mem_finSubsetsIn_iff (canopy_mem hn.family hn.models hn.height)).mp ht
  exact ⟨(mem_finSubsetsIn_iff hx).mpr ⟨fun _ h ↦ hs (hs' h), hf'⟩, ht'⟩

end TopologyByExample.Forcing.CaptureMarks
