/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BoundaryGerms.Homotopy
public import Mathlib.Topology.Instances.Real.Lemmas
import Mathlib.Tactic.TypeStar

/-!
# Consequences of an instantaneous deformation

A deformation missing the added points at all positive times
ensures that the ordinary sheet is dense. The enlarged space
inherits contractibility from a contractible base.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.BoundaryGerms

namespace Attachment

variable {P M : Type*} [TopologicalSpace P] [TopologicalSpace M] (D : Attachment P M)

open scoped unitInterval

variable {H : I × M → M} (hc : Continuous H) (hs : ∀ m, H (0, m) = m)
    (ho : ∀ t, t ≠ 0 → ∀ m, H (t, m) ∉ range D.place)

include hc hs ho

theorem dense_complement : Dense (range D.place)ᶜ := by
  intro m
  have ht : Tendsto (fun t : I ↦ H (t, m)) (𝓝[≠] 0) (𝓝 m) := by
    have ct := (hc.comp (continuous_id.prodMk (continuous_const (y := m)))).tendsto 0
    change Tendsto (fun t : I ↦ H (t, m)) (𝓝 0) (𝓝 (H (0, m))) at ct
    rw [hs] at ct
    exact ct.mono_left nhdsWithin_le_nhds
  exact mem_closure_of_tendsto ht (eventually_mem_nhdsWithin.mono fun t h ↦ ho t h m)

theorem contractible [T2Space M] [ContractibleSpace M] : ContractibleSpace D.Space := by
  obtain ⟨e, -⟩ := D.equivalence _ hc hs ho
  exact e.contractibleSpace

end Attachment

end TopologyByExample.BoundaryGerms
