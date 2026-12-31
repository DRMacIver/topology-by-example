/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.MetricSpace.Bounded
public import Mathlib.Topology.Connected.Clopen
import Mathlib.Topology.Maps.Proper.CompactlyGenerated

/-!
# Open embeddings with bounded displacement

On a connected proper metric space a continuous self-map with bounded
displacement is proper. Its image is the whole space whenever the map is
also open.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Function Set Topology Metric Filter

namespace TopologyByExample.FixedPointIndex.CollarFill

variable {X : Type*} [MetricSpace X] [ConnectedSpace X] [ProperSpace X]

/-- An injective map preserving neighbourhood filters and having bounded
displacement is a homeomorphism of the entire connected proper space. -/
theorem homeomorph_of_bounded {f : X → X} (hi : Injective f)
    (hf : ∀ x, map f (𝓝 x) = 𝓝 (f x)) {R : ℝ} (hb : ∀ x, dist (f x) x < R) :
    ∃ H : X ≃ₜ X, ∀ x, H x = f x := by
  have hc : Continuous f := continuous_iff_continuousAt.mpr fun x ↦ (hf x).le
  have ho : IsOpenMap f := isOpenMap_iff_nhds_le.mpr fun x ↦ (hf x).ge
  have hp : IsProperMap f := by
    apply isProperMap_iff_isCompact_preimage.mpr
    refine ⟨hc, fun K hK ↦ ?_⟩
    obtain ⟨x⟩ := (inferInstance : Nonempty X)
    obtain ⟨r, hr⟩ := hK.isBounded.subset_closedBall x
    apply (isCompact_closedBall x (R + r)).of_isClosed_subset (hK.isClosed.preimage hc)
    intro y hy
    exact mem_closedBall.mpr ((dist_triangle_left y x (f y)).trans
      (add_le_add (hb y).le (mem_closedBall.mp (hr hy))))
  have hu : range f = univ :=
    IsClopen.eq_univ ⟨hp.isClosedMap.isClosed_range, ho.isOpen_range⟩ (range_nonempty f)
  have hs : Surjective f := range_eq_univ.mp hu
  exact ⟨(Equiv.ofBijective f ⟨hi, hs⟩).toHomeomorphOfContinuousOpen hc ho, fun _ ↦ rfl⟩

end TopologyByExample.FixedPointIndex.CollarFill
