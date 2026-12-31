/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaProperties

/-!
# Transferring a failure from an almost discrete space

An injection preserving and reflecting convergence of sets at one point
suffices. The chosen limit in the target need not be the image of the
exceptional point in the source.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Topology

namespace TopologyByExample.Alpha

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Transfer all five properties along an injection matching convergence
at the only potentially nonisolated point. -/
theorem of_convergence_test {k : Kind} (h : Space k Y) {x : X} {y : Y}
    (ho : ∀ z : X, z ≠ x → IsOpen {z}) {f : X → Y} (hi : Injective f)
    (hc : ∀ A, Converges x A ↔ Converges y (f '' A)) : Space k X := by
  constructor
  intro z s hs hd
  by_cases he : z = x
  · subst z
    obtain ⟨B, hb, hb', hinf, ht, hk⟩ := h.out y (fun n ↦ f '' s n)
      (fun n ↦ ⟨(hs n).1.image _, (hs n).2.1.image hi.injOn, (hc _).mp (hs n).2.2⟩)
      (fun h' i j hij ↦ disjoint_image_of_injective hi (hd h' hij))
    rw [← image_iUnion] at hb
    have he' := image_preimage_eq_of_subset (hb.trans (image_subset_range _ _))
    exact ⟨f ⁻¹' B, (image_subset_image_iff hi).mp (by rwa [he']),
      hb'.preimage hi, .of_image f (by rwa [he']), (hc _).mpr (by rwa [he']),
      captures_image hi (by rwa [he'])⟩
  exact ((hs 0).2.1 (((hs 0).2.2 _ ((ho z he).mem_nhds rfl)).of_sdiff
    (finite_singleton z))).elim

end TopologyByExample.Alpha
