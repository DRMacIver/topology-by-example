/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomSampling.Reading
public import TopologyByExample.Forcing.RandomSampling.Sample

/-!
# Sampling while retaining specified events

A subrepresentation need only contain a chosen condition and read the events
which will be used to test the limiting law. The relation being sampled can be
different, for instance a reindexing of the relation defining the test events.
The proof applies to any measure representation with enough independent thresholds.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u v

namespace TopologyByExample.Forcing

open TransitiveModel MeasureTheory Filter

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {m : MeasureRep.{u, v} M.carrier P}
  {p X E : ZFSet.{u}}

/-- Any small family of antichains and one condition can be included in a
subrepresentation admitting an independent sequence of random thresholds. -/
@[expose] def MeasureRep.HasFreshThresholds (m : MeasureRep.{u, v} M.carrier P) : Prop :=
  ∀ p ∈ P.P, ∀ X ∈ M.carrier, SmallIn M.carrier X →
    ∀ F ∈ funsIn M.carrier X (antichainsIn M.carrier P),
      ∃ Q, ∃ hQ : IsSubRep m Q, p ∈ Q.P ∧ (∀ z ∈ X, apply F z ⊆ Q.P) ∧
        ∃ D, IsThreshold m hQ D

/-- A support containing `p` and reading the `X`-indexed events of `E`, with
independent thresholds available for sampling. -/
structure SamplingContext (m : MeasureRep.{u, v} M.carrier P) (p X E : ZFSet.{u}) where
  /-- The poset on the chosen support. -/
  Q : ForcingPoset M.carrier
  /-- The original measure representation restricted to this poset. -/
  sub : IsSubRep m Q
  /-- The distinguished condition belongs to the support. -/
  mem : p ∈ Q.P
  /-- The events to retain have measurable representatives on this support. -/
  readable : ∀ z ∈ X, ∃ C, MeasurableSet[sub.rep.sigma] C ∧
    ∀ᵐ x ∂m.μ, x ∈ m.event (fun q ↦ ZFSet.pair q z ∈ E) ↔ x ∈ C
  /-- The thresholds are independent of the support. -/
  thresholds : ∃ D, IsThreshold m sub D

/-- Reserve thresholds while keeping a condition and at most `ℵ₁` specified events. -/
theorem MeasureRep.HasFreshThresholds.support (ht : m.HasFreshThresholds) (hp : p ∈ P.P)
    (hX : X ∈ M.carrier) (hx : SmallIn M.carrier X) (hE : E ∈ M.carrier) :
    Nonempty (SamplingContext m p X E) := by
  obtain ⟨F, hF, hr⟩ := m.exists_event_reading hX hE
  obtain ⟨Q, hQ, hpQ, hs, hd⟩ := ht p hp X hX hx F hF
  exact ⟨Q, hQ, hpQ, fun z hz ↦ ⟨_, hQ.measurableSet_event (hs z hz), hr z hz⟩, hd⟩

/-- Sample the limit of a regular relation along a ground uniform ultrafilter.
The resulting law can be tested against all events measurable on the support. -/
theorem SamplingContext.sample (ctx : SamplingContext m p X E) {F U : ZFSet.{u}}
    (hF : F ∈ M.carrier) (hr : ∀ z, IsRegularSet P fun q ↦ ZFSet.pair q z ∈ F)
    (hU : IsUniformUltrafilterIn M.carrier U) :
    ∃ 𝒰 : Ultrafilter ZFSet.{u}, (∀ V ∈ U, ∀ᶠ η in 𝒰, η ∈ V) ∧
      ∃ A, IsSample m ctx.sub F 𝒰 A := by
  obtain ⟨𝒰, h𝒰⟩ := hU.exists_ultrafilter
  obtain ⟨D, hd⟩ := ctx.thresholds
  exact ⟨𝒰, h𝒰, exists_sample m ctx.sub hF hr hU h𝒰 hd⟩

end TopologyByExample.Forcing
