/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SignLimitsBasic
public import Mathlib.Topology.UnitInterval
import Mathlib.Topology.Connected.TotallyDisconnected
import Mathlib.Topology.Sequences

/-!
# The interval as a source of limits

The usual ultrafilter limit on the unit interval detects discontinuity
whenever some natural-number-valued function tends to infinity. Consequently
a binary function preserving these limits is constant, also after restriction
to any path that preserves limits.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Filter Topology unitInterval

namespace TopologyByExample.SignLimits

variable {ι : Type} (D : Ultrafilter ι)

/-- The usual ultrafilter limit on the compact unit interval. -/
def intervalLimit (u : ι → I) : I := (D.map u).lim

theorem tendsto_intervalLimit (u : ι → I) :
    Tendsto u D (𝓝 (intervalLimit D u)) :=
  (D.map u).le_nhds_lim

theorem intervalLimit_eq {u : ι → I} {x : I} (h : Tendsto u D (𝓝 x)) :
    intervalLimit D u = x :=
  tendsto_nhds_unique (tendsto_intervalLimit D u) h

theorem intervalLimit_congr {u v : ι → I} (h : u =ᶠ[(D : Filter ι)] v) :
    intervalLimit D u = intervalLimit D v :=
  tendsto_nhds_unique_of_eventuallyEq (tendsto_intervalLimit D u) (tendsto_intervalLimit D v) h

/-- A countably incomplete ultrafilter detects continuity on the interval. -/
theorem continuous_of_preserves_interval {Y : Type} [TopologicalSpace Y]
    {m : ι → ℕ} (hm : Tendsto m D atTop) {f : I → Y}
    (hf : Preserves D (intervalLimit D) f) : Continuous f := by
  rw [continuous_iff_isClosed]
  intro s hs
  rw [← closure_subset_iff_isClosed]
  intro x hx
  obtain ⟨u, hu, ht⟩ := mem_closure_iff_seq_limit.mp hx
  have h := hf (u ∘ m)
  rw [intervalLimit_eq D (ht.comp hm)] at h
  exact hs.mem_of_tendsto h (Eventually.of_forall fun i ↦ hu (m i))

/-- Binary labels preserving the interval limits are constant. -/
theorem constant_of_preserves_interval {m : ι → ℕ} (hm : Tendsto m D atTop)
    {f : I → Bool} (hf : Preserves D (intervalLimit D) f) (s t : I) : f s = f t :=
  (continuous_of_preserves_interval D hm hf).isConst_of_preconnectedSpace s t

end TopologyByExample.SignLimits
