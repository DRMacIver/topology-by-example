/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RudinDiagonal.Example
public import TopologyByExample.Theorems.RudinDiagonal.Discrete
import all TopologyByExample.Spaces.RudinDiagonal.Atlas

/-!
# Extent differs from spread in the translated Rudin surface

There is a discrete subspace of size continuum, although every closed
discrete subspace is countable.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.RudinDiagonal

open RudinManifold RudinManifold.Panel
open scoped Cardinal

private theorem inherited : Inherited (fun a ↦ (panel a).p) := by
  intro a x hx hn
  obtain ⟨b, hb, _, _, he⟩ := (spec a).2 x hx hn
  refine ⟨b, hb, ?_⟩
  change ((panel a).p x).1 = true at hx
  rw [he.eq_of_nhds] at hx
  exact hx

/-- A discrete subset of size continuum in the translated atlas. -/
theorem discrete_subset : ∃ A : Set Surface, IsDiscrete A ∧ 𝔠 ≤ Cardinal.mk A := by
  refine large_discrete inherited (fun x ↦ point true (x, mid))
    (fun _ _ h ↦ congrArg Prod.fst (injective_lower h)) fun a ↦ ?_
  exact ⟨_, (embedding (some a)).isOpen_range, ⟨_, anchor a mid⟩, fun _ h ↦ supports_mid h⟩

theorem not_countable_spread : ¬ CountableSpread Surface := no_spread discrete_subset

theorem not_completely_normal : ¬ CompletelyNormalSpace Surface := no_complete discrete_subset

end TopologyByExample.RudinDiagonal
