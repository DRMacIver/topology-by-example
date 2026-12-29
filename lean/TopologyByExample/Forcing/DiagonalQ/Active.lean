/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.DiagonalQ.Rows
public import TopologyByExample.Forcing.Orbit.Action
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Scope of a negative promise

Using the scheduled table, test the coded point against all changes belonging to
a given row. Translating the filter permutes these tests by translating the rows.
The definition by universal quantification also treats rows with no changes.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.DiagonalQ

open TransitiveModel Orbit

local notation "ω" => ZFSet.omega

/-- Every change whose first `m` coordinates have pattern `s` gives a positive answer. -/
@[expose] def Active (Γ c a A F G k x : ZFSet.{u}) : Prop :=
  ∃ m ∈ ω, ∃ s ∈ Γ, k = apply c (ZFSet.pair m s) ∧
    ∀ g ∈ Γ, g ∩ m = s → ∃ p ∈ G, apply (apply A g) p ∈ apply F (ZFSet.pair ∅ (apply a x))

/-- Pairs of a row and a point which will count as negative promises. -/
@[expose] def mask (Γ c a A F G X : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pairSep (Active Γ c a A F G) ω X

variable {V : Set ZFSet.{u}} [TransitiveModel V] {Γ c a π A F G X k x : ZFSet.{u}}

theorem mask_mem (hΓ : Γ ∈ V) (hc : c ∈ V) (ha : a ∈ V) (hA : A ∈ V)
    (hf : F ∈ V) (hg : G ∈ V) (hx : X ∈ V) : mask Γ c a A F G X ∈ V := by
  exact pairSep_mem (by unfold Active; zfdef) omega_mem hx

theorem mem_mask : ZFSet.pair k x ∈ mask Γ c a A F G X ↔ k ∈ ω ∧ x ∈ X ∧
    Active Γ c a A F G k x := pair_mem_pairSep

theorem Rows.active (hr : Rows Γ c π) {m s : ZFSet.{u}} (hm : m ∈ ω) (hs : s ∈ Γ) :
    Active Γ c a A F G (apply c (ZFSet.pair m s)) x ↔
      ∀ g ∈ Γ, g ∩ m = s → ∃ p ∈ G, apply (apply A g) p ∈ apply F (ZFSet.pair ∅ (apply a x)) := by
  refine ⟨?_, fun h ↦ ⟨m, hm, s, hs, rfl, h⟩⟩
  rintro ⟨m', hm', s', hs', he, h⟩
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp
    (hr.bij.1.apply_inj (ZFSet.pair_mem_prod.mpr ⟨hm, hs⟩)
      (ZFSet.pair_mem_prod.mpr ⟨hm', hs'⟩) he)
  exact h

variable {P : ForcingPoset V} {g : ZFSet.{u}} {H : Set ZFSet.{u}}

local notation "Δ" => finSubsetsIn V ω

theorem Active.move (hr : Rows Δ c π) (hA : Action P ω A) (hH : IsGeneric P H)
    (hg : g ∈ Δ) (h : Active Δ c a A F (genericSet P H) k x) :
    Active Δ c a A F (genericSet P (Orbit.move P A g H)) (apply (apply π g) k) x := by
  obtain ⟨m, hm, s, hs, rfl, ht⟩ := h
  refine ⟨_, hm, _, add_fin omega_mem (slice_mem hg m) hs, hr.act _ hg _ hm _ hs,
    fun f hf he ↦ ?_⟩
  have e : add g f ∩ m = s := by rw [add_inter, he, add_left_cancel]
  obtain ⟨p, hp, hpf⟩ := ht _ (add_fin omega_mem hg hf) e
  have hp' := (mem_genericSet hH.subset).mp hp
  have hmem := hH.subset hp'
  refine ⟨_, (mem_genericSet (hA.generic hg hH).subset).mpr ((hA.back hg hmem).mpr hp'), ?_⟩
  rwa [hA.mul _ hf _ hg _ hmem, Orbit.add_comm f g]

theorem Active.back (hr : Rows Δ c π) (hA : Action P ω A) (hH : IsGeneric P H)
    (hg : g ∈ Δ) (h : Active Δ c a A F (genericSet P (Orbit.move P A g H)) k x) :
    Active Δ c a A F (genericSet P H) (apply (apply π g) k) x := by
  have h' := h.move hr hA (hA.generic hg hH) hg
  rwa [hA.move_mul hg hg, add_self, hA.move_empty hH] at h'

end TopologyByExample.Forcing.DiagonalQ
