/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianMinActions
public import TopologyByExample.Theorems.ArtinianIntervalsModels
import TopologyByExample.Theorems.LeafBundle025

/-!
# Paired intervals with arbitrarily long initial chains

Attach equal finite chains at the two minimal intervals. The sheet
exchange still acts freely, and the original local, covering and
coherence tests apply without modification.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology
open Cardinal hiding univ
open Ordinal hiding univ

namespace TopologyByExample.MinChains

open ChainAttachment (Agreement)
open MarkedFibres.InfiniteBase (Controlled)
open PairedInterval (Model)

universe u

variable {X : Type u} [TopologicalSpace X]

/-- Simultaneous properties retained by extending the minimal points
of an infinite ultraconnected Artinian T₀ space without closed points. -/
theorem properties [Infinite X] [ArtinianSpace X] [T0Space X]
    [UltraconnectedSpace X] (hn : ¬HasClosedPoint X) (k : ℕ) :
    Agreement (Extension X k) X ∧ InitialChains (Extension X k) k ∧
    UltraconnectedSpace (Extension X k) ∧ PreconnectedSpace (Extension X k) ∧
    ¬HasClosedPoint (Extension X k) ∧ ¬HasCutPoint (Extension X k) ∧
    Controlled (univ : Set (Extension X k)) ∧
    ((∀ S : Set (Extension X k), IsClosed S → S.Nonempty → ¬S.Countable) ↔
      ∀ S : Set X, IsClosed S → S.Nonempty → ¬S.Countable) ∧
    ((∀ f : X ≃ₜ X, ∀ x, f x = x → f = Homeomorph.refl _) →
      ∀ e : Extension X k ≃ₜ Extension X k, ∀ z, e z = z → e = Homeomorph.refl _) := by
  have : UltraconnectedSpace (Extension X k) := ultra_iff.mpr inferInstance
  have hc : ¬HasClosedPoint (Extension X k) := mt (ChainAttachment.closedPoint_iff rfl).mp hn
  exact ⟨agreement, initial, inferInstance, inferInstance, hc,
    fun _ ↦ hc HasCutPoint.closed_of_ultraconnected, controlled hn, uncountableClosed_iff,
    free⟩

/-- The paired interval model with a chain of length $k+2$ at each minimum. -/
abbrev Intervals (a : Ordinal.{u}) (k : ℕ) := Extension (Model a) k

/-- All the covering, local, size and action conclusions for the extended
paired interval model, with arbitrary initial chain length. -/
theorem interval_properties {a : Ordinal.{u}} (ha : Order.IsSuccLimit a) (k : ℕ) :
    ArtinianSpace (Intervals a k) ∧ T0Space (Intervals a k) ∧
    InitialChains (Intervals a k) k ∧ UltraconnectedSpace (Intervals a k) ∧
    PreconnectedSpace (Intervals a k) ∧ #(Intervals a k) = a.card ∧
    ¬HasClosedPoint (Intervals a k) ∧ ¬HasCutPoint (Intervals a k) ∧
    ¬CompactSpace (Intervals a k) ∧
    (LocallyFiniteSpace (Intervals a k) ↔ a = ω) ∧
    (LocallyCountableSpace (Intervals a k) ↔ a ≤ ω₁) ∧
    (CoherentSpace (Intervals a k) ↔ a = ω) ∧
    (LindelofSpace (Intervals a k) ↔ LindelofSpace (LowerOrdinal a)) ∧
    (CountablyCompactSpace (Intervals a k) ↔ CountablyCompactSpace (LowerOrdinal a)) ∧
    ((∀ S : Set (Intervals a k), IsClosed S → S.Nonempty → ¬S.Countable) ↔
      ∀ S : Set (LowerOrdinal a), IsClosed S → S.Nonempty → ¬S.Countable) ∧
    FiniteHomeomorphismGroup (Intervals a k) ∧ AbelianHomeomorphismGroup (Intervals a k) ∧
    ¬HomeomorphismFixedPointProperty (Intervals a k) ∧
    Nonempty (Bool ≃ (Intervals a k ≃ₜ Intervals a k)) ∧
    Controlled (univ : Set (Intervals a k)) ∧
    ∀ e : Intervals a k ≃ₜ Intervals a k, ∀ x, e x = x → e = Homeomorph.refl _ := by
  obtain ⟨_, _, hu, he, hc, _, hn, hf, hl, hco, hll, hcc, hs, hg, hb, hh, ⟨G⟩, hr⟩ :=
    PairedInterval.properties ha
  have : Infinite (Model a) := by
    rw [Cardinal.infinite_iff, he, aleph0_le_card]
    exact omega0_le_of_isSuccLimit ha
  obtain ⟨H, hi, ht, hp, hcl, hct, hctrl, hU, hfree⟩ := properties hc k
  obtain ⟨F⟩ := H.groups
  exact ⟨H.artinian, H.t0, hi, ht, hp, H.size.trans he, hcl, hct, mt H.compact.mp hn,
    H.locallyFinite.trans hf, H.locallyCountable.trans hl, H.coherent.trans hco,
    H.lindelof.trans hll, H.countablyCompact.trans hcc, hU.trans hs, H.finite.mpr hg,
    H.abelian.mpr hb, mt H.homeoFixed.mp hh, ⟨G.trans F.toEquiv⟩, hctrl,
    hfree hr⟩

end TopologyByExample.MinChains
