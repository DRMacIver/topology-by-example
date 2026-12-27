/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RankedTraceEnvelope
public import TopologyByExample.Theorems.PiBases

/-!
# Category and countable π-weight

The ordinary open parts are enough for the Baire theorem and give a countable π-base.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.RankedTrace

variable {X : Type} [TopologicalSpace X] {r : X ≃ Branch}

theorem pi_countable : CountablePiWeight (Space r) := by
  obtain ⟨B, ⟨hb, hr⟩, hn⟩ := (CountablePiWeight.of_second (X := ℝ)).out
  refine ⟨_, ⟨?_, ?_⟩, hn.image (preimage out)⟩
  · rintro _ ⟨U, hu, rfl⟩
    exact ⟨(hb _ hu).1.preimage continuous_out, (hb _ hu).2.preimage out.surjective⟩
  · intro W hw hn
    obtain ⟨U, hu, hn, hs⟩ := inside hw hn
    obtain ⟨V, hv, hsub⟩ := hr U hu hn
    exact ⟨_, mem_image_of_mem _ hv, (preimage_mono hsub).trans hs⟩

theorem dense_preimage {D : Set ℝ} :
    Dense (out (r := r) ⁻¹' D) ↔ Dense D := by
  rw [dense_iff, image_preimage_eq _ out.surjective]

theorem baire : BaireSpace (Space r) := by
  refine ⟨fun D ho hd ↦ ?_⟩
  have hi (i : ℕ) : Dense (interior (out.symm ⁻¹' D i)) :=
    NowhereDenseRefinement.dense_interior ((ho i).preimage (upper_continuous r))
      (NowhereDenseRefinement.dense_iff.mpr (by
        rw [← Equiv.image_eq_preimage_symm]
        exact dense_iff.mp (hd i)))
  have hg := dense_iInter_of_isOpen (fun _ ↦ isOpen_interior) hi
  refine (dense_preimage (r := r) |>.mpr hg).mono ?_
  intro x hx
  exact mem_iInter.mpr fun i ↦ interior_subset (s := out.symm ⁻¹' D i) (mem_iInter.mp hx i)

end TopologyByExample.RankedTrace
