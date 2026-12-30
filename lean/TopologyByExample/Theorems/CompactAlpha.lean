/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaProperties

/-!
# Compact tests and amalgamation of convergent sets

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.Alpha

noncomputable section

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

/-- Compact tests suffice for taking converging sets to converging sets. -/
theorem Converges.compact_image {x : X} {A : Set X} (hA : Converges x A)
    {f : X → Y} (h : ∀ K : Set X, IsCompact K → ContinuousOn f K) :
    Converges (f x) (f '' A) := by
  have ht : Tendsto (Subtype.val : A → X) cofinite (𝓝 x) := by
    intro V hv
    exact mem_cofinite.mpr (((hA V hv).preimage Subtype.val_injective.injOn).subset
      fun z hz ↦ ⟨z.property, hz⟩)
  have hk := ht.isCompact_insert_range_of_cofinite
  intro V hv
  obtain ⟨U, hu, he⟩ := mem_nhdsWithin_iff_exists_mem_nhds_inter.mp
    ((h _ hk x (mem_insert _ _)).preimage_mem_nhdsWithin hv)
  refine ((hA U hu).image f).subset ?_
  rintro _ ⟨⟨z, hz, rfl⟩, h'⟩
  exact ⟨z, ⟨hz, fun h₁ ↦ h' (he ⟨h₁, Or.inr ⟨⟨z, hz⟩, rfl⟩⟩)⟩, rfl⟩

/-- In particular every compact-test preserving coarsening of a first
countable topology has Arhangel'skiĭ's property α₁. -/
theorem one_of_compact_tests [h : Space .one Y] (e : X ≃ Y)
    (hf : ∀ K : Set X, IsCompact K → ContinuousOn e K)
    (hg : ∀ K : Set Y, IsCompact K → ContinuousOn e.symm K) :
    Space .one X := by
  refine ⟨fun x s hs _ ↦ ?_⟩
  obtain ⟨B, hb, hc, hi, ht, hk⟩ := h.out (e x) (fun n ↦ e '' s n)
    (fun n ↦ ⟨(hs n).1.image e, (hs n).2.1.image e.injective.injOn,
      (hs n).2.2.compact_image hf⟩) (by simp)
  rw [← image_iUnion] at hb
  refine ⟨e.symm '' B, ?_, hc.image _, hi.image e.symm.injective.injOn, ?_, ?_⟩
  · simpa using image_mono (f := e.symm) hb
  · simpa using ht.compact_image hg
  · intro n
    simpa [image_sdiff e.symm.injective] using (hk n).image e.symm

/-- Countable products of spaces admitting a compatible first countable
topology on compact subsets are again α₁. -/
theorem one_power_of_compact_tests [FirstCountableTopology Y] (e : X ≃ Y)
    (hf : ∀ K : Set X, IsCompact K → ContinuousOn e K) (hg : Continuous e.symm) :
    Space .one (ℕ → X) := by
  let d : (ℕ → X) ≃ (ℕ → Y) := Equiv.arrowCongr (Equiv.refl _) e
  have : Space .one (ℕ → Y) := firstCountable
  refine one_of_compact_tests d (fun K hk ↦ ?_) fun _ _ ↦ ?_
  · refine continuousOn_pi.mpr fun i ↦ ?_
    exact (hf _ (hk.image (continuous_apply i))).comp (continuous_apply i).continuousOn
      (mapsTo_image _ _)
  · exact (continuous_pi fun i ↦ hg.comp (continuous_apply i)).continuousOn

end

end TopologyByExample.Alpha
