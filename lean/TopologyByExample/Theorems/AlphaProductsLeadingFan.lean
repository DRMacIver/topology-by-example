/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaProductsLeadingCoordinates
public import TopologyByExample.Theorems.AlphaProductsLeadingPower
public import TopologyByExample.Theorems.AlphaCrossedFan
public import TopologyByExample.Theorems.CompactTestConstraints
import TopologyByExample.Theorems.Subspaces.CompactTests

/-!
# Countable strong fan tightness with no dense k-subspace

The labelled construction gives a choice of leading-index group whose
countable powers have countable strong fan tightness. In every countable
power with at least two coordinates, not even a dense subspace can be
a k-space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.Alpha

namespace Leading

variable {X : Type*} [TopologicalSpace X] [T1Space X] {r : X}

/-- The four unrestricted α-conditions agree on any corresponding powers. -/
theorem power_alpha_iff (I : Type*) (ho : ∀ z : X, z ≠ r → IsOpen {z})
    (e : ℕ ≃ {x : X // x ≠ r}) {k : Kind} (hk : k ≠ .half) :
    Space k (I → Group e) ↔ Space k (I → X) := by
  obtain ⟨f, hf⟩ := dense_embedding (e := e) ho dense_univ
  exact ⟨fun _ ↦ of_embedding
    (IsEmbedding.piMap fun _ : I ↦ IsEmbedding.subtypeVal.comp hf), fun h ↦ power_alpha hk h e⟩

/-- Both fan tightness conditions agree on any corresponding powers. -/
theorem power_fan_iff (I : Type*) (ho : ∀ z : X, z ≠ r → IsOpen {z})
    (e : ℕ ≃ {x : X // x ≠ r}) (k : CoverGames.Size) :
    FanTightness k (I → Group e) ↔ FanTightness k (I → X) := by
  obtain ⟨f, hf⟩ := dense_embedding (e := e) ho dense_univ
  exact ⟨FanTightness.of_isEmbedding
    (IsEmbedding.piMap fun _ : I ↦ IsEmbedding.subtypeVal.comp hf), fun h ↦ power_fan h e⟩

end Leading

namespace Crossed

/-- The paired diagonal is countable and Hausdorff, so k-space testing
would force it to be sequential. -/
theorem dense_power_not_k (p : Pair) {I : Type} [Countable I] [Nontrivial I]
    {A : Set (I → MatrixGroup p)} (hd : Dense A) : ¬CompactlyCoherentSpace A := by
  intro h
  have := t1_joined p
  obtain ⟨x, hx⟩ := hd.nonempty
  obtain ⟨s, q, hs, hq, _, he⟩ := power_retract p hd ⟨x, hx⟩
  have := Subspaces.kOne (he.isClosedEmbedding hq hs)
  have := (he.isEmbedding hq hs).t2Space
  have : KCSpace (paired p) := ⟨fun _ hk ↦ hk.isClosed⟩
  exact paired_not_sequential p
    (CompactRadialLayers.sequential_kc_of_compactCountable fun _ _ ↦ to_countable _)

namespace Labels

/-- For a ZFC choice of labels, all countable powers of the group have
countable strong fan tightness. -/
theorem group_power_fan (I : Type) [Countable I] :
    FanTightness .one (I → MatrixGroup incompatible) := by
  have := t1_joined incompatible
  apply Leading.power_fan
  obtain ⟨f, hf⟩ := embeds
  have := t2 false
  have := t2 true
  have := frechet false
  have := frechet true
  have : SequentialSpace Container := CompactProducts.sequential
  have : CoreCompactSpace Container := coreCompactSpace_of_locallyCompactSpace
  have : CountablyTightSpace Container := CompactHausdorff.sequential_countablyTight
  exact FanTightness.of_isEmbedding (IsEmbedding.piMap (fun _ : I ↦ hf))
    (CompactProducts.fan_pi fun _ ↦ CompactProducts.filter_core)

/-- A simultaneous choice for strong fan tightness and the three failures. -/
theorem group_fan_choice :
    ∃ p : Pair, FanTightness .one (MatrixGroup p × MatrixGroup p) ∧
      (∀ (I : Type) [Countable I], FanTightness .one (I → MatrixGroup p)) ∧
      ∀ (I : Type) [Countable I] [Nontrivial I] (A : Set (I → MatrixGroup p)), Dense A →
        FanTightness .one A ∧ ¬CompactlyCoherentSpace A ∧ ¬Space .four A ∧
        ¬SequentialSpace A := by
  refine ⟨incompatible, (FanTightness.invariant Homeomorph.finTwoArrow).mp
    (group_power_fan (Fin 2)), fun I _ ↦ group_power_fan I, ?_⟩
  intro I _ _ A hd
  exact ⟨FanTightness.of_isEmbedding IsEmbedding.subtypeVal (group_power_fan I),
    dense_power_not_k incompatible hd, dense_power_failure incompatible hd⟩

end Labels

end Crossed

end TopologyByExample.Alpha
