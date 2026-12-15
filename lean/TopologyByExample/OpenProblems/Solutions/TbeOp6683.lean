/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard01
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard02
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
import Mathlib.Topology.Baire.LocallyCompactRegular
import TopologyByExample.Theorems.DomainTheoryCore
import TopologyByExample.Theorems.KCSquareLocal
import TopologyByExample.Theorems.UniqueSequentialPaths

/-!
# TBE-OP-6683 and related questions about weak separation

A compact neighbourhood supplies enough of the diagonal to separate two points when
the square is KC. For paths, uniqueness of sequential limits already allows the
extraction of an arc.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp6683

open FrontierMined

/-! ### Injective paths in KC spaces -/

/-- In a KC space an injective path is a closed map, hence an arc. -/
private theorem arc_of_kc {X : Type*} [TopologicalSpace X] [KCSpace X]
    (h : InjectivelyPathConnectedSpace X) : ArcConnectedSpace X := by
  refine ⟨fun x y hxy ↦ ?_⟩
  obtain ⟨p, hp⟩ := h.exists_injective_path x y hxy
  refine ⟨p, (Topology.IsClosedEmbedding.of_continuous_injective_isClosedMap p.continuous hp
    fun C hC ↦ ?_).isEmbedding⟩
  exact KCSpace.isClosed_of_isCompact _ (hC.isCompact.image p.continuous)

/-- Subspaces of KC spaces are KC. -/
private theorem kc_subtype {X : Type*} [TopologicalSpace X] [KCSpace X] (V : Set X) :
    KCSpace V := by
  refine ⟨fun s hs ↦ ?_⟩
  have h := KCSpace.isClosed_of_isCompact _ (hs.image continuous_subtypeVal)
  have h2 : IsClosed ((Subtype.val : V → X) ⁻¹' (Subtype.val '' s)) :=
    h.preimage continuous_subtypeVal
  rwa [Subtype.val_injective.preimage_image] at h2

/-- In a KC space local injective path connectedness gives local arc connectedness. -/
private theorem localArc_of_kc {X : Type*} [TopologicalSpace X] [KCSpace X]
    (h : LocallyInjectivelyPathConnectedSpace X) : LocallyArcConnectedSpace X := by
  refine ⟨fun x U hU hx ↦ ?_⟩
  obtain ⟨V, hv, hxv, hs, hc⟩ := h.exists_open x U hU hx
  have := kc_subtype V
  exact ⟨V, hv, hxv, hs, arc_of_kc hc⟩

/-! ### Compact neighbourhoods -/

/-- TBE-OP-6683. A locally relatively compact space with KC square is regular. -/
theorem op6683 : ¬ Curated100Frontier6683 := by
  rintro ⟨X, t, hKC, hL, hn⟩
  have : T2Space X := t2Space_of_weaklyLocallyCompactSpace_of_kcSquare
  exact hn inferInstance

/-- TBE-OP-6776. A σ-locally compact space with KC square is Hausdorff. -/
theorem op6776 : ¬ Curated100Frontier6776 := by
  rintro ⟨X, t, hKC, ⟨_, hL⟩, hn⟩
  exact hn t2Space_of_weaklyLocallyCompactSpace_of_kcSquare

/-- TBE-OP-7276. A σ-locally compact space with KC square is paracompact. -/
theorem op7276 : ¬ Curated100Frontier7276 := by
  rintro ⟨X, t, hKC, ⟨hσ, hL⟩, hn⟩
  have : T2Space X := t2Space_of_weaklyLocallyCompactSpace_of_kcSquare
  exact hn inferInstance

/-- TBE-OP-7670. A σ-locally compact space with KC square is semiregular. -/
theorem op7670 : ¬ Curated100Frontier7670 := by
  rintro ⟨X, t, hKC, ⟨_, hL⟩, hn⟩
  have : T2Space X := t2Space_of_weaklyLocallyCompactSpace_of_kcSquare
  exact hn inferInstance

/-- TBE-OP-7739. A locally relatively compact space with KC square is semiregular. -/
theorem op7739 : ¬ Curated100Frontier7739 := by
  rintro ⟨X, t, hKC, hL, hn⟩
  have : T2Space X := t2Space_of_weaklyLocallyCompactSpace_of_kcSquare
  exact hn inferInstance

/-- TBE-OP-8286. A σ-locally compact space with KC square is sober. -/
theorem op8286 : ¬ Curated100Frontier8286 := by
  rintro ⟨X, t, hKC, ⟨_, hL⟩, hn⟩
  have : T2Space X := t2Space_of_weaklyLocallyCompactSpace_of_kcSquare
  exact hn soberSpace_of_t2Space

/-- TBE-OP-8288. A σ-locally compact space with KC square is Baire. -/
theorem op8288 : ¬ Curated100Frontier8288 := by
  rintro ⟨X, t, hKC, ⟨_, hL⟩, hn⟩
  have : T2Space X := t2Space_of_weaklyLocallyCompactSpace_of_kcSquare
  exact hn inferInstance

/-- TBE-OP-8379. A locally relatively compact space with KC square is sober. -/
theorem op8379 : ¬ Curated100Frontier8379 := by
  rintro ⟨X, t, hKC, hL, hn⟩
  have : T2Space X := t2Space_of_weaklyLocallyCompactSpace_of_kcSquare
  exact hn soberSpace_of_t2Space

/-- TBE-OP-8381. A locally relatively compact space with KC square is Baire. -/
theorem op8381 : ¬ Curated100Frontier8381 := by
  rintro ⟨X, t, hKC, hL, hn⟩
  have : T2Space X := t2Space_of_weaklyLocallyCompactSpace_of_kcSquare
  exact hn inferInstance

/-! ### Paths in spaces with unique sequential limits -/

attribute [local instance] kcSpace_of_t2Space kcSpace_of_kcSquare
  uniqueSequentialLimitsSpace_of_kcSpace

/-- TBE-OP-8675. An injective path contradicts the cardinal bound. -/
theorem op8675 : ¬ Curated100Frontier8675 := by
  rintro ⟨X, t, h, hUS, hn⟩
  exact hn (totallyPathDisconnectedSpace_of_uniqueSequentialLimitsSpace_of_mk_lt_continuum h)

/-- TBE-OP-8679. A KC space below the continuum is totally path disconnected. -/
theorem op8679 : ¬ Curated100Frontier8679 := by
  rintro ⟨X, t, h, hKC, hn⟩
  exact hn (totallyPathDisconnectedSpace_of_uniqueSequentialLimitsSpace_of_mk_lt_continuum h)

/-- TBE-OP-8689. A space with KC square below the continuum is totally path disconnected. -/
theorem op8689 : ¬ Curated100Frontier8689 := by
  rintro ⟨X, t, h, hKC, hn⟩
  exact hn (totallyPathDisconnectedSpace_of_uniqueSequentialLimitsSpace_of_mk_lt_continuum h)

/-- TBE-OP-8690. A Hausdorff space below the continuum is totally path disconnected. -/
theorem op8690 : ¬ Curated100Frontier8690 := by
  rintro ⟨X, t, h, hT, hn⟩
  exact hn (totallyPathDisconnectedSpace_of_uniqueSequentialLimitsSpace_of_mk_lt_continuum h)

/-- TBE-OP-8881. Path connectedness and uniqueness of sequential limits give arc connectedness. -/
theorem op8881 : ¬ Curated100Frontier8881 := by
  rintro ⟨X, t, hP, hUS, hn⟩
  exact hn injectivelyPathConnectedSpace_of_uniqueSequentialLimitsSpace

/-- TBE-OP-8953. A path-connected KC space is arc connected. -/
theorem op8953 : ¬ Curated100Frontier8953 := by
  rintro ⟨X, t, hKC, hP, hn⟩
  exact hn (arc_of_kc injectivelyPathConnectedSpace_of_uniqueSequentialLimitsSpace)

/-- TBE-OP-8978. A contractible space with KC square is arc connected. -/
theorem op8978 : ¬ Curated100Frontier8978 := by
  rintro ⟨X, t, hC, hKC, hn⟩
  exact hn (arc_of_kc injectivelyPathConnectedSpace_of_uniqueSequentialLimitsSpace)

/-- TBE-OP-9073. A contractible KC space is arc connected. -/
theorem op9073 : ¬ Curated100Frontier9073 := by
  rintro ⟨X, t, hC, hKC, hn⟩
  exact hn (arc_of_kc injectivelyPathConnectedSpace_of_uniqueSequentialLimitsSpace)

/-- TBE-OP-9074. A simply connected space with KC square is arc connected. -/
theorem op9074 : ¬ Curated100Frontier9074 := by
  rintro ⟨X, t, hKC, hS, hn⟩
  exact hn (arc_of_kc injectivelyPathConnectedSpace_of_uniqueSequentialLimitsSpace)

/-- TBE-OP-9192. A path-connected space with KC square is arc connected. -/
theorem op9192 : ¬ Curated100Frontier9192 := by
  rintro ⟨X, t, hKC, hP, hn⟩
  exact hn (arc_of_kc injectivelyPathConnectedSpace_of_uniqueSequentialLimitsSpace)

/-- TBE-OP-9421. A locally path-connected space with KC square is locally arc connected. -/
theorem op9421 : ¬ Curated100Frontier9421 := by
  rintro ⟨X, t, hKC, hL, hn⟩
  exact hn (localArc_of_kc locallyInjectivelyPathConnectedSpace_of_uniqueSequentialLimitsSpace)

/-- TBE-OP-9431. A simply connected KC space is arc connected. -/
theorem op9431 : ¬ Curated100Frontier9431 := by
  rintro ⟨X, t, hKC, hS, hn⟩
  exact hn (arc_of_kc injectivelyPathConnectedSpace_of_uniqueSequentialLimitsSpace)

/-- TBE-OP-9475. A locally path-connected KC space is locally arc connected. -/
theorem op9475 : ¬ Curated100Frontier9475 := by
  rintro ⟨X, t, hKC, hL, hn⟩
  exact hn (localArc_of_kc locallyInjectivelyPathConnectedSpace_of_uniqueSequentialLimitsSpace)

/-- TBE-OP-9656. Simple connectedness and unique sequential limits give arc connectedness. -/
theorem op9656 : ¬ Curated100Frontier9656 := by
  rintro ⟨X, t, hS, hUS, hn⟩
  exact hn injectivelyPathConnectedSpace_of_uniqueSequentialLimitsSpace

/-- TBE-OP-9912. Contractibility and unique sequential limits give arc connectedness. -/
theorem op9912 : ¬ Curated100Frontier9912 := by
  rintro ⟨X, t, hC, hUS, hn⟩
  exact hn injectivelyPathConnectedSpace_of_uniqueSequentialLimitsSpace

/-- TBE-OP-9962. Unique sequential limits turn local path connectedness into local
arc connectedness. -/
theorem op9962 : ¬ Curated100Frontier9962 := by
  rintro ⟨X, t, hL, hUS, hn⟩
  exact hn locallyInjectivelyPathConnectedSpace_of_uniqueSequentialLimitsSpace

end TopologyByExample.OpenProblems.Solutions.TbeOp6683
