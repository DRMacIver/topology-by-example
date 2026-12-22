/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianMinLevels
import TopologyByExample.Theorems.HomeomorphismGroupCore
import TopologyByExample.Theorems.DistinguishedPoints
import TopologyByExample.Theorems.ArtinianOrdinalTails
import TopologyByExample.Theorems.ArtinianOrdinal
import Mathlib.SetTheory.Cardinal.Arithmetic

/-!
# Infinite homeomorphism groups with a fixed-point-free element

Rotating the levels and exchanging the sheets of a paired interval
space moves every point of their ordinal sum. Extending each minimum
preserves the action and supplies initial chains of an arbitrary length.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology
open Cardinal hiding univ
open Ordinal hiding univ

namespace TopologyByExample.MinChains

open ArtinianEnds ChainCycle
open MarkedFibres.InfiniteBase (Controlled)
open PairedInterval (Model)

universe u

/-- Extend the minimal points of the ordered sum of finite levels. -/
abbrev LocalLevels (k : ℕ) (a t : Bool) := Extension (Levels (blocks a t)) k

/-- Countable, locally finite examples with infinite homeomorphism group,
fixed-point-free homeomorphisms and initial chains. -/
theorem local_levels (k : ℕ) (a t : Bool) :
    ArtinianSpace (LocalLevels k a t) ∧ T0Space (LocalLevels k a t) ∧
    InitialChains (LocalLevels k a t) k ∧ UltraconnectedSpace (LocalLevels k a t) ∧
    PreconnectedSpace (LocalLevels k a t) ∧ #(LocalLevels k a t) = ℵ₀ ∧
    ¬HasClosedPoint (LocalLevels k a t) ∧ ¬HasCutPoint (LocalLevels k a t) ∧
    LocallyFiniteSpace (LocalLevels k a t) ∧
    ¬FiniteHomeomorphismGroup (LocalLevels k a t) ∧
    (AbelianHomeomorphismGroup (LocalLevels k a t) ↔ a = true) ∧
    (TorsionHomeomorphismGroup (LocalLevels k a t) ↔ t = true) ∧
    ¬HomeomorphismFixedPointProperty (LocalLevels k a t) ∧
    Controlled (univ : Set (LocalLevels k a t)) := by
  let Z := Levels (blocks a t)
  have hn : ¬HasClosedPoint Z := fun _ ↦
    not_homeoFixed a t HasClosedPoint.fixedPoint_of_ultraconnected
  have : Infinite (Z ≃ₜ Z) := infinite_actions a t
  obtain ⟨H, hi, hu, hp, hc, hct, hctrl, _, _⟩ := properties hn k
  exact ⟨H.artinian, H.t0, hi, hu, hp, H.size.trans (mk_eq_aleph0 Z), hc, hct,
    H.locallyFinite.mpr inferInstance, fun h ↦ by
      have := (H.finite.mp h).out
      exact not_finite (Z ≃ₜ Z),
    H.abelian.trans (abelian a t), H.torsion.trans (torsion a t),
    mt H.homeoFixed.mp (not_homeoFixed a t), hctrl⟩

/-- Add a paired interval space above the rotating levels, then lengthen
the initial chains. -/
abbrev Levelled (α : Ordinal.{u}) (k : ℕ) (a t : Bool) :=
  Extension (End (Levels (blocks a t)) (Model α)) k

/-- All four combinations of commutativity and periodicity for an infinite
homeomorphism group occur over every nonzero limit ordinal. The ordinal controls
the covering properties of the space. -/
theorem levelled_properties {α : Ordinal.{u}} (hα : Order.IsSuccLimit α) (k : ℕ) (a t : Bool) :
    ArtinianSpace (Levelled α k a t) ∧ T0Space (Levelled α k a t) ∧
    InitialChains (Levelled α k a t) k ∧ UltraconnectedSpace (Levelled α k a t) ∧
    PreconnectedSpace (Levelled α k a t) ∧ #(Levelled α k a t) = α.card ∧
    ¬HasClosedPoint (Levelled α k a t) ∧ ¬HasCutPoint (Levelled α k a t) ∧
    ¬CompactSpace (Levelled α k a t) ∧ ¬LocallyFiniteSpace (Levelled α k a t) ∧
    (LocallyCountableSpace (Levelled α k a t) ↔ α ≤ ω₁) ∧
    ¬CoherentSpace (Levelled α k a t) ∧
    (LindelofSpace (Levelled α k a t) ↔ LindelofSpace (LowerOrdinal α)) ∧
    (CountablyCompactSpace (Levelled α k a t) ↔ CountablyCompactSpace (LowerOrdinal α)) ∧
    ((∀ S : Set (Levelled α k a t), IsClosed S → S.Nonempty → ¬S.Countable) ↔
      ∀ S : Set (LowerOrdinal α), IsClosed S → S.Nonempty → ¬S.Countable) ∧
    ¬FiniteHomeomorphismGroup (Levelled α k a t) ∧
    (AbelianHomeomorphismGroup (Levelled α k a t) ↔ a = true) ∧
    (TorsionHomeomorphismGroup (Levelled α k a t) ↔ t = true) ∧
    ¬HomeomorphismFixedPointProperty (Levelled α k a t) ∧
    Controlled (univ : Set (Levelled α k a t)) := by
  let Z := Levels (blocks a t)
  obtain ⟨_, _, _, he, hc, _, hnc, _, hl, _, hll, hcc, hs, hf, hb, hh, _, _⟩ :=
    PairedInterval.properties hα
  have : Infinite (Model α) := by
    rw [Cardinal.infinite_iff, he, aleph0_le_card]
    exact omega0_le_of_isSuccLimit hα
  have : UltraconnectedSpace (End Z (Model α)) := End.ultra_iff.mpr inferInstance
  have hn : ¬HasClosedPoint (End Z (Model α)) := mt End.closedPoint_iff.mp hc
  have hmov : ¬HomeomorphismFixedPointProperty (End Z (Model α)) :=
    fun h ↦ (End.homeoFixed_iff.mp h).elim (not_homeoFixed a t) hh
  have hco : ¬CoherentSpace (End Z (Model α)) := fun _ ↦ hmov End.homeoFixed_of_coherent
  have ht : TorsionHomeomorphismGroup (Model α) :=
    HomeoGroups.finiteHomeomorphismGroup_torsionHomeomorphismGroup
  have : Infinite (Z ≃ₜ Z) := infinite_actions a t
  obtain ⟨H, hi, hu, hp, hcl, hct, hctrl, hU, _⟩ := properties hn k
  refine ⟨H.artinian, H.t0, hi, hu, hp, H.size.trans ?_, hcl, hct,
    mt (H.compact.trans End.compact_iff).mp hnc,
    fun h ↦ by
      have := (End.locallyFinite_iff.mp (H.locallyFinite.mp h)).1
      exact not_finite Z,
    H.locallyCountable.trans (End.locallyCountable_iff.trans ?_),
    mt H.coherent.mp hco, H.lindelof.trans (End.lindelof_iff.trans hll),
    H.countablyCompact.trans (End.countablyCompact_iff.trans hcc),
    hU.trans (End.uncountableClosed_iff.trans hs),
    fun h ↦ by
      have := (End.finite_iff.mp (H.finite.mp h)).1.out
      exact not_finite (Z ≃ₜ Z),
    H.abelian.trans (End.abelian_iff.trans ?_), H.torsion.trans (End.torsion_iff.trans ?_),
    mt H.homeoFixed.mp hmov, hctrl⟩
  · rw [End.size, he, Cardinal.lift_uzero]
  · exact ⟨fun h ↦ hl.mp h.2, fun h ↦ ⟨inferInstance, hl.mpr h⟩⟩
  · exact ⟨fun h ↦ (abelian a t).mp h.1, fun h ↦ ⟨(abelian a t).mpr h, hb⟩⟩
  exact ⟨fun h ↦ (torsion a t).mp h.1, fun h ↦ ⟨(torsion a t).mpr h, ht⟩⟩

/-- At the first uncountable ordinal the examples are locally countable,
countably compact and non-Lindelöf. Every nonempty closed subset is uncountable. -/
theorem uncountable_examples (k : ℕ) (a t : Bool) :
    ∃ X : Type, ∃ _ : TopologicalSpace X,
      ArtinianSpace X ∧ T0Space X ∧ InitialChains X k ∧ UltraconnectedSpace X ∧
      PreconnectedSpace X ∧ #X = ℵ₁ ∧ ¬HasClosedPoint X ∧ ¬HasCutPoint X ∧
      ¬CompactSpace X ∧ ¬LocallyFiniteSpace X ∧ LocallyCountableSpace X ∧
      ¬CoherentSpace X ∧ ¬LindelofSpace X ∧ CountablyCompactSpace X ∧
      (∀ S : Set X, IsClosed S → S.Nonempty → ¬S.Countable) ∧
      ¬FiniteHomeomorphismGroup X ∧ (AbelianHomeomorphismGroup X ↔ a = true) ∧
      (TorsionHomeomorphismGroup X ↔ t = true) ∧ ¬HomeomorphismFixedPointProperty X ∧
      Controlled (univ : Set X) ∧ (∀ x : X, ∃ e : X ≃ₜ X, e x = x ∧ e ≠ Homeomorph.refl X) := by
  have hn : ¬LindelofSpace (LowerOrdinal (ω₁ : Ordinal.{0})) := by
    rw [LowerOrdinal.lindelof_iff, cof_omega_one]
    exact aleph0_lt_aleph_one.not_ge
  obtain ⟨ha, h₀, hi, hu, hp, he, hc, hct, hnc, hnlf, hl, hco, hll, hcc, hs, hf, hb, ht,
    hh, hctrl⟩ := levelled_properties (α := (ω₁ : Ordinal.{0})) (isSuccLimit_omega 1) k a t
  exact ⟨Levelled ω₁ k a t, inferInstance, ha, h₀, hi, hu, hp, he.trans (card_omega 1),
    hc, hct, hnc, hnlf, hl.mpr le_rfl, hco, mt hll.mp hn,
    hcc.mpr (HereditarilyConnectedSpace.countablyCompact_of_not_lindelof hn),
    hs.mpr (LowerOrdinal.uncountableClosed_of_not_lindelof _ hn),
    hf, hb, ht, hh, hctrl, ArtinianSpace.nontrivial_stabilizers hf⟩

end TopologyByExample.MinChains
