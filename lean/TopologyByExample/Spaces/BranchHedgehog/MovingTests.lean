/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BranchHedgehog.Reindexing
public import TopologyByExample.Theorems.HomeomorphismGroupProperties

/-!
# Compact-open tests on permutations of arms

A neighbourhood of the identity permits arbitrary homeomorphic
reindexings on arms meeting one compact set only at small heights.
Take the union of finitely many test sets and the intersection
of the corresponding height neighbourhoods.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.BranchHedgehog

open scoped unitInterval

/-- The compact-open topology on the homeomorphism group. -/
local instance movingTestsTopology : TopologicalSpace (Space ≃ₜ Space) :=
  compactOpenHomeoTopology Space

theorem moving_tests {W : Set (Space ≃ₜ Space)} (hw : W ∈ 𝓝 (Homeomorph.refl Space)) :
    ∃ K : Set Space, IsCompact K ∧ ∃ V ∈ 𝓝 (0 : ℝ), ∀ (p : Word → Word)
      (hi : Involutive p) (hc : Controlled p),
      (∀ w, p w ≠ w → ∀ t, arm w t ∈ K → t.val ∈ V) → armInvolution hi hc ∈ W := by
  obtain ⟨O, ho, hw'⟩ := (mem_nhds_induced Homeomorph.toContinuousMap _ _).mp hw
  obtain ⟨S, hf, hs, hsub⟩ := ContinuousMap.mem_nhds_iff.mp ho
  have h (s : S) : ∃ V ∈ 𝓝 (0 : ℝ), ∀ w v (t : I),
      t.val ∈ V → arm w t ∈ s.val.1 → arm v t ∈ s.val.2 := by
    obtain ⟨hk, hu, hm⟩ := hs _ _ s.property
    exact small_transfer hk hu (fun _ h ↦ hm h)
  choose V hv ht using h
  have : Finite S := hf.to_subtype
  have hk : IsCompact (⋃ s : S, s.val.1) := isCompact_iUnion fun s ↦ (hs _ _ s.property).1
  refine ⟨_, hk, ⋂ s, V s, iInter_mem.mpr hv, fun p hi hc hm ↦ hw' (hsub ?_)⟩
  intro K U hku x hx
  obtain ⟨w, t, rfl⟩ := exists_arm x
  change armInvolution hi hc (arm w t) ∈ U
  rw [involution_arm]
  by_cases he : p w = w
  · rw [he]
    exact (hs K U hku).2.2 hx
  let s : S := ⟨(K, U), hku⟩
  exact ht s w (p w) t (mem_iInter.mp (hm w he t (mem_iUnion.mpr ⟨s, hx⟩)) s) hx

end TopologyByExample.BranchHedgehog
