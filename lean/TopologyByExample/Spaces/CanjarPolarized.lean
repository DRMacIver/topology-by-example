/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CanjarPowers
public import TopologyByExample.Theorems.PolarizedObstruction
import all TopologyByExample.Theorems.ReznichenkoUltrafilter

/-!
# Failure of the polarized partition relation

Testing membership at the coordinates in one row exhibits the whole
ultrafilter as a base indexed continuously by the power.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.Canjar

open ReznichenkoUltrafilter PolarizedCovers

variable {p : Ultrafilter ℕ} {J : Type} [Nonempty J]

/-- A free ultrafilter is a base for itself. -/
theorem free_base (hp : p.toFilter ≤ cofinite) : FreeBase p p.toFilter.sets :=
  ⟨hp, fun _ hs ↦ hs, fun s hs ↦ ⟨s, hs, Subset.rfl⟩⟩

/-- The positive coordinates on any row give the free base obstruction. -/
theorem not_polarized (hp : p.toFilter ≤ cofinite) : ¬ Polarized (Power p J) := by
  obtain ⟨j⟩ := ‹Nonempty J›
  apply (free_base hp).not_polarized (fun x : Power p J ↦ ones (x j).val)
  · refine Subset.antisymm (range_subset_iff.mpr fun x ↦ (x j).property) (fun s hs ↦ ?_)
    obtain ⟨x, hx⟩ := point (p := p) hs
    exact ⟨fun _ ↦ x, hx⟩
  · intro n
    have hc : Continuous (fun x : Power p J ↦ x j) := continuous_apply j
    exact (isClopen_coordinate p n).isOpen.preimage hc

end TopologyByExample.Canjar
