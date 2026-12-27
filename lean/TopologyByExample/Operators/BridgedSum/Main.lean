/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.BridgedSum.Transfer
public import TopologyByExample.Operators.BridgedSum.Endpoint
public import TopologyByExample.Operators.BridgedSum.Swap

/-!
# Ten connectedness and separation properties of a bridged sum

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

namespace TopologyByExample.BridgedSum

open Set Topology Function

universe u v
variable {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]
  {x₀ : X} {y₀ : Y}

theorem nonempty_homeomorph_exchange : Nonempty (BridgedSum X Y ≃ₜ BridgedSum Y X) :=
  ⟨BridgeAt.exchange (endpoint X).base (endpoint Y).base⟩

theorem preconnected_iff :
    PreconnectedSpace (BridgedSum X Y) ↔ PreconnectedSpace X ∧ PreconnectedSpace Y := by
  exact (BridgeAt.preconnected_iff).trans
    (and_congr endpoint_preconnected endpoint_preconnected)

theorem pathPreconnected_iff :
    PathPreconnectedSpace (BridgedSum X Y) ↔ PathPreconnectedSpace X ∧ PathPreconnectedSpace Y := by
  exact (BridgeAt.pathPreconnected_iff).trans
    (and_congr endpoint_pathPreconnected endpoint_pathPreconnected)

theorem locallyConnected_iff :
    LocallyConnectedSpace (BridgedSum X Y) ↔ LocallyConnectedSpace X ∧ LocallyConnectedSpace Y := by
  exact (BridgeAt.locallyConnected_iff).trans
    (and_congr endpoint_locallyConnected endpoint_locallyConnected)

theorem locallyPathConnected_iff :
    LocallyPathConnectedSpace (BridgedSum X Y) ↔
      LocallyPathConnectedSpace X ∧ LocallyPathConnectedSpace Y := by
  exact (BridgeAt.locallyPathConnected_iff).trans
    (and_congr endpoint_locallyPathConnected endpoint_locallyPathConnected)

theorem t0_iff :
    T0Space (BridgedSum X Y) ↔ T0Space X ∧ T0Space Y := by
  exact (BridgeAt.t0_iff).trans
    (and_congr endpoint_t0 endpoint_t0)

theorem t1_iff :
    T1Space (BridgedSum X Y) ↔ T1Space X ∧ T1Space Y := by
  exact (BridgeAt.t1_iff).trans
    (and_congr endpoint_t1 endpoint_t1)

theorem t2_iff :
    T2Space (BridgedSum X Y) ↔ T2Space X ∧ T2Space Y := by
  exact (BridgeAt.t2_iff).trans
    (and_congr endpoint_t2 endpoint_t2)

theorem not_totallyDisconnected : ¬TotallyDisconnectedSpace (BridgedSum X Y) :=
  BridgeAt.not_totallyDisconnected

theorem not_totallySeparated : ¬TotallySeparatedSpace (BridgedSum X Y) :=
  BridgeAt.not_totallySeparated

theorem not_zeroDimensional : ¬ZeroDimensionalSpace (BridgedSum X Y) :=
  BridgeAt.not_zeroDimensional

end TopologyByExample.BridgedSum
