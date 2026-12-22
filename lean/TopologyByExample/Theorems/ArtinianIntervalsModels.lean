/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianIntervalsActions
public import TopologyByExample.Theorems.ArtinianIntervalsCoherence
public import TopologyByExample.Theorems.ArtinianOrdinalModels
public import TopologyByExample.Theorems.CutPoints
import Mathlib.Tactic.TypeStar

/-!
# Interval spaces of limit ordinals

Two sheets give a fixed-point-free involution and no further nonidentity
homeomorphisms. The local and covering properties are those of the ordinal
with its lower topology. Coherence singles out the first infinite ordinal.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology
open Cardinal hiding univ
open Ordinal hiding univ

namespace TopologyByExample.PairedInterval

variable {A : Type*} [LinearOrder A] [NoMaxOrder A]

/-- There is still a common specialisation of any two points after removing a point. -/
theorem no_cut : ¬HasCutPoint (PairedInterval A) := by
  intro h
  obtain ⟨p, hp⟩ := h.exists_point
  apply hp
  rintro U V hu hv hc ⟨x, hx, hx'⟩ ⟨y, hy, hy'⟩
  obtain ⟨t, ht⟩ := exists_gt (max (max x.hi y.hi) p.hi)
  have ht' : max x.hi y.hi < t := (le_max_left _ _).trans_lt ht
  have hz : diagonal false t ∈ ({p}ᶜ : Set (PairedInterval A)) :=
    fun he ↦ ((le_max_right _ _).trans_lt ht).ne (congrArg hi he).symm
  rcases hc hz with hU | hV
  · have hs : y ⤳ diagonal false t := spec.mpr (le_of_gap ((le_max_right _ _).trans_lt ht'))
    exact ⟨y, hy, hs.mem_open hu hU, hy'⟩
  have hs : x ⤳ diagonal false t := spec.mpr (le_of_gap ((le_max_left _ _).trans_lt ht'))
  exact ⟨x, hx, hx', hs.mem_open hv hV⟩

/-- The existence of a nonempty countable closed set is the same for the
intervals as for their underlying linear order. -/
theorem uncountableClosed_iff [TopologicalSpace A] [Topology.IsLowerSet A] :
    (∀ S : Set (PairedInterval A), IsClosed S → S.Nonempty → ¬S.Countable) ↔
      ∀ S : Set A, IsClosed S → S.Nonempty → ¬S.Countable := by
  constructor
  · rintro h S hs ⟨t, ht⟩ hc
    have hl : Continuous (lo : PairedInterval A → A) :=
      Topology.IsLowerSet.monotone_iff_continuous.mp fun _ _ he ↦ (le_iff.mp he).1
    refine h _ (hs.preimage hl) ⟨diagonal false t, ht⟩
      (((countable_univ (α := Bool)).prod (hc.prod hc)).preimage injective |>.mono ?_)
    intro x hx
    exact ⟨mem_univ _, hx, (Topology.IsLowerSet.specializes_iff_le.mpr x.valid).mem_closed hs hx⟩
  rintro h S hs ⟨x, hx⟩ hc
  obtain ⟨t, ht⟩ := cofinal false x
  exact h _ (hs.preimage (continuous_diagonal false)) ⟨t, (spec.mpr ht).mem_closed hs hx⟩
    (hc.preimage (show Function.Injective (diagonal (A := A) false) from
      fun _ _ he ↦ congrArg hi he))

universe u

/-- Paired intervals on the ordinal with its lower set topology. -/
abbrev Model (a : Ordinal.{u}) := PairedInterval (LowerOrdinal a)

/-- Simultaneous properties of the interval space over an infinite limit ordinal. -/
theorem properties {a : Ordinal.{u}} (ha : Order.IsSuccLimit a) :
    ArtinianSpace (Model a) ∧ T0Space (Model a) ∧ UltraconnectedSpace (Model a) ∧
    #(Model a) = a.card ∧ ¬HasClosedPoint (Model a) ∧ ¬HasCutPoint (Model a) ∧
    ¬CompactSpace (Model a) ∧
    (LocallyFiniteSpace (Model a) ↔ a = ω) ∧
    (LocallyCountableSpace (Model a) ↔ a ≤ ω₁) ∧
    (CoherentSpace (Model a) ↔ a = ω) ∧
    (LindelofSpace (Model a) ↔ LindelofSpace (LowerOrdinal a)) ∧
    (CountablyCompactSpace (Model a) ↔ CountablyCompactSpace (LowerOrdinal a)) ∧
    ((∀ S : Set (Model a), IsClosed S → S.Nonempty → ¬S.Countable) ↔
      ∀ S : Set (LowerOrdinal a), IsClosed S → S.Nonempty → ¬S.Countable) ∧
    FiniteHomeomorphismGroup (Model a) ∧ AbelianHomeomorphismGroup (Model a) ∧
    ¬HomeomorphismFixedPointProperty (Model a) ∧
    Nonempty (Bool ≃ (Model a ≃ₜ Model a)) ∧
    ∀ e : Model a ≃ₜ Model a, ∀ x, e x = x → e = Homeomorph.refl _ := by
  have hw := omega0_le_of_isSuccLimit ha
  have : Infinite (LowerOrdinal a) := by
    rw [Cardinal.infinite_iff, LowerOrdinal.cardinality, aleph0_le_card]
    exact hw
  let := WellFoundedLT.toOrderBot (LowerOrdinal a)
  have : NoMaxOrder (LowerOrdinal a) := by
    rw [← isSuccPrelimit_type_lt_iff, LowerOrdinal.type_eq]
    exact ha.isSuccPrelimit
  have he : LocallyFiniteSpace (LowerOrdinal a) ↔ a = ω :=
    (LowerOrdinal.locallyFinite_iff _).trans ⟨fun h ↦ h.antisymm hw, Eq.le⟩
  obtain ⟨hf, hab, hn⟩ := actions (A := LowerOrdinal a)
  exact ⟨inferInstance, inferInstance, ultraconnected,
    cardinality.trans (LowerOrdinal.cardinality _), no_closed, no_cut,
    fun _ ↦ no_closed (A := LowerOrdinal a) hasClosedPoint_of_compactSpace_t0Space,
    locallyFinite_iff.trans he, locallyCountable_iff.trans (LowerOrdinal.locallyCountable_iff _),
    coherent_iff.trans he, lindelof_iff, countablyCompact_iff, uncountableClosed_iff, hf, hab, hn,
    two, free⟩

end TopologyByExample.PairedInterval
